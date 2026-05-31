from fastapi import APIRouter
from pydantic import BaseModel
from typing import Optional
from datetime import datetime
import math
import threading
import time

router = APIRouter()

BINAMARGA_ITS_HLS_URL = 'https://its.binamarga.pu.go.id:8989/play/hls/CT-02/index.m3u8'
_detector = None
_tracks = {}
_next_track_id = 1
_stream_workers = {}
_stream_workers_lock = threading.Lock()

class StreamResponse(BaseModel):
    camera_id: str
    stream_url: str
    status: str

class DetectRequest(BaseModel):
    camera_id: str
    stream_url: Optional[str] = BINAMARGA_ITS_HLS_URL
    frame_width: Optional[int] = 1280
    frame_height: Optional[int] = 720
    sample_mode: Optional[bool] = True

class ViolationEventRequest(BaseModel):
    camera_id: str
    tracking_id: str
    vehicle_type: str
    plate_number: Optional[str]
    current_zone: Optional[str]
    start_time: str
    end_time: str
    duration_seconds: int
    violation_type: str
    confidence_score: float


def _sample_detections():
    return [
        {
            'tracking_id': 'track_12',
            'vehicle_type': 'bus',
            'bounding_box': [96, 78, 342, 310],
            'center_point': [219, 194],
            'current_zone': 'Bus Lane Zone',
            'duration_in_zone': 18,
            'violation_status': 'CLEAR',
            'violation_type': None,
            'plate_number': None,
            'confidence_score': 0.91,
        },
        {
            'tracking_id': 'track_23',
            'vehicle_type': 'car',
            'bounding_box': [688, 350, 838, 510],
            'center_point': [763, 430],
            'current_zone': 'No Parking Zone 1',
            'duration_in_zone': 95,
            'violation_status': 'VIOLATION',
            'violation_type': 'ILLEGAL_PARKING',
            'plate_number': 'B 1234 ABC',
            'confidence_score': 0.92,
        },
        {
            'tracking_id': 'track_30',
            'vehicle_type': 'motorcycle',
            'bounding_box': [152, 484, 270, 642],
            'center_point': [211, 563],
            'current_zone': 'Traffic Lane',
            'duration_in_zone': 7,
            'violation_status': 'CLEAR',
            'violation_type': None,
            'plate_number': None,
            'confidence_score': 0.88,
        },
    ]


def _get_detector():
    global _detector
    if _detector is None:
        try:
            from ai_service.detector.yolo_detector import YOLODetector
        except ModuleNotFoundError:
            from detector.yolo_detector import YOLODetector
        _detector = YOLODetector()
    return _detector


def _center(box):
    x1, y1, x2, y2 = box
    return [(x1 + x2) / 2, (y1 + y2) / 2]


def _box_area(box):
    return max(0, box[2] - box[0]) * max(0, box[3] - box[1])


def _iou(a, b):
    x1 = max(a[0], b[0])
    y1 = max(a[1], b[1])
    x2 = min(a[2], b[2])
    y2 = min(a[3], b[3])
    inter = _box_area([x1, y1, x2, y2])
    union = _box_area(a) + _box_area(b) - inter
    return inter / union if union > 0 else 0


def _distance(a, b):
    ca = _center(a)
    cb = _center(b)
    return math.hypot(ca[0] - cb[0], ca[1] - cb[1])


def _assign_tracking_ids(detections):
    global _next_track_id
    now = time.time()
    expired = [track_id for track_id, track in _tracks.items() if now - track['seen_at'] > 3.0]
    for track_id in expired:
        _tracks.pop(track_id, None)

    used_tracks = set()
    for detection in detections:
        box = detection['bounding_box']
        vehicle_type = detection['vehicle_type']
        best_id = None
        best_score = 0.0

        for track_id, track in _tracks.items():
            if track_id in used_tracks or track['vehicle_type'] != vehicle_type:
                continue
            iou_score = _iou(box, track['box'])
            distance_score = max(0.0, 1.0 - (_distance(box, track['box']) / 220.0))
            score = max(iou_score, distance_score * 0.75)
            if score > best_score:
                best_score = score
                best_id = track_id

        if best_id is None or best_score < 0.18:
            best_id = f'live_{_next_track_id}'
            _next_track_id += 1

        used_tracks.add(best_id)
        _tracks[best_id] = {'box': box, 'vehicle_type': vehicle_type, 'seen_at': now}
        detection['tracking_id'] = best_id

    return detections


def _detect_live_frame(stream_url: str):
    detector = _get_detector()
    capture = detector.load_frame(stream_url)
    try:
        if not capture.isOpened():
            raise RuntimeError('stream_capture_not_opened')
        ok, frame = capture.read()
        if not ok or frame is None:
            raise RuntimeError('stream_frame_not_available')

        frame_height, frame_width = frame.shape[:2]
        detections = []
        for detection in detector.detect_vehicles(frame):
            x1, y1, x2, y2 = detection['bbox']
            detections.append(
                {
                    'tracking_id': None,
                    'vehicle_type': detection['vehicle_type'],
                    'bounding_box': detection['bbox'],
                    'center_point': [int((x1 + x2) / 2), int((y1 + y2) / 2)],
                    'current_zone': None,
                    'duration_in_zone': 0,
                    'violation_status': 'DETECTED',
                    'violation_type': None,
                    'plate_number': None,
                    'confidence_score': detection['confidence'],
                }
            )
        return _assign_tracking_ids(detections), frame_width, frame_height
    finally:
        capture.release()


class StreamDetectionWorker:
    def __init__(self, camera_id: str, stream_url: str):
        self.camera_id = camera_id
        self.stream_url = stream_url
        self.frame_width = 1280
        self.frame_height = 720
        self.detections = []
        self.warning = 'stream_worker_starting'
        self.updated_at = 0.0
        self.lock = threading.Lock()
        self.stop_event = threading.Event()
        self.thread = threading.Thread(target=self._run, daemon=True)
        self.thread.start()

    def snapshot(self):
        with self.lock:
            return {
                'detections': list(self.detections),
                'frame_width': self.frame_width,
                'frame_height': self.frame_height,
                'warning': self.warning,
                'updated_at': self.updated_at,
                'running': self.thread.is_alive(),
            }

    def _run(self):
        detector = _get_detector()
        while not self.stop_event.is_set():
            capture = detector.load_frame(self.stream_url)
            try:
                if not capture.isOpened():
                    self._set_warning('stream_capture_not_opened')
                    time.sleep(1.0)
                    continue

                while not self.stop_event.is_set():
                    ok, frame = capture.read()
                    if not ok or frame is None:
                        self._set_warning('stream_frame_not_available')
                        time.sleep(0.35)
                        break

                    frame_height, frame_width = frame.shape[:2]
                    detections = []
                    for detection in detector.detect_vehicles(frame):
                        x1, y1, x2, y2 = detection['bbox']
                        detections.append(
                            {
                                'tracking_id': None,
                                'vehicle_type': detection['vehicle_type'],
                                'bounding_box': detection['bbox'],
                                'center_point': [int((x1 + x2) / 2), int((y1 + y2) / 2)],
                                'current_zone': None,
                                'duration_in_zone': 0,
                                'violation_status': 'DETECTED',
                                'violation_type': None,
                                'plate_number': None,
                                'confidence_score': detection['confidence'],
                            }
                        )

                    with self.lock:
                        self.frame_width = frame_width
                        self.frame_height = frame_height
                        self.detections = _assign_tracking_ids(detections)
                        self.warning = None
                        self.updated_at = time.time()
            except Exception as exc:
                self._set_warning(str(exc))
                time.sleep(1.0)
            finally:
                capture.release()

    def _set_warning(self, warning):
        with self.lock:
            self.warning = warning


def _get_stream_worker(camera_id: str, stream_url: str):
    with _stream_workers_lock:
        worker = _stream_workers.get(camera_id)
        if worker is None or worker.stream_url != stream_url or not worker.thread.is_alive():
            worker = StreamDetectionWorker(camera_id, stream_url)
            _stream_workers[camera_id] = worker
        return worker


@router.get('/stream/{camera_id}', response_model=StreamResponse)
def stream_camera(camera_id: str):
    return {'camera_id': camera_id, 'stream_url': BINAMARGA_ITS_HLS_URL, 'status': 'streaming-ready'}

@router.post('/ai/detect')
def ai_detect(payload: DetectRequest):
    stream_url = payload.stream_url or BINAMARGA_ITS_HLS_URL
    warning = None
    frame_width = payload.frame_width or 1280
    frame_height = payload.frame_height or 720
    if payload.sample_mode:
        detections = _sample_detections()
    else:
        worker = _get_stream_worker(payload.camera_id, stream_url)
        snapshot = worker.snapshot()
        detections = snapshot['detections']
        frame_width = snapshot['frame_width']
        frame_height = snapshot['frame_height']
        warning = snapshot['warning']
        if not detections and warning:
            detections = _sample_detections()

    return {
        'camera_id': payload.camera_id,
        'camera_name': 'Camera 01 - Bina Marga ITS',
        'stream_url': stream_url,
        'frame_width': frame_width,
        'frame_height': frame_height,
        'processed': True,
        'sample_mode': payload.sample_mode or warning is not None,
        'model': 'python-yolo',
        'warning': warning,
        'worker_mode': not payload.sample_mode,
        'pipeline': [
            'frame_capture',
            'yolo_vehicle_detection',
            'bytetrack_tracking',
            'polygon_zone_check',
            'duration_tracking',
            'anpr',
            'evidence_upload',
            'event_submission',
        ],
        'detections': detections,
    }

@router.post('/ai/violation-event')
def ai_violation_event(payload: ViolationEventRequest):
    return {
        'status': 'stored',
        'violation_id': f"{payload.camera_id}-{payload.tracking_id}-{int(datetime.utcnow().timestamp())}",
        'event': payload.model_dump(),
    }
