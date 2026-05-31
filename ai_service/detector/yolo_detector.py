import cv2
from ultralytics import YOLO

try:
    from ai_service.config import settings
    from ai_service.detector.vehicle_classes import VEHICLE_CLASSES
except ModuleNotFoundError:
    from config import settings
    from detector.vehicle_classes import VEHICLE_CLASSES

class YOLODetector:
    def __init__(self):
        self.model = YOLO(settings.yolo_model)
        self.vehicle_classes = set(VEHICLE_CLASSES.keys())

    def detect_vehicles(self, frame):
        results = self.model(frame)
        detections = []
        for result in results:
            for box, cls, score in zip(result.boxes.xyxy, result.boxes.cls, result.boxes.conf):
                label = self.model.names[int(cls)]
                if label in self.vehicle_classes:
                    x1, y1, x2, y2 = box.tolist()
                    detections.append({
                        'vehicle_type': label,
                        'confidence': float(score),
                        'bbox': [int(x1), int(y1), int(x2), int(y2)]
                    })
        return detections

    def load_frame(self, source):
        capture = cv2.VideoCapture(source)
        return capture
