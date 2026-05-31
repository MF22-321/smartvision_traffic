from collections import Counter, defaultdict
from datetime import date, datetime, timedelta
from uuid import uuid4

from fastapi import APIRouter, HTTPException
from pydantic import BaseModel, Field
from typing import Any, Dict, List, Optional

router = APIRouter()
api_router = router

BINAMARGA_ITS_HLS_URL = "https://its.binamarga.pu.go.id:8989/play/hls/CT-02/index.m3u8"
BINAMARGA_CAMERAS = [
    ("ct-02", "CT-02 - Cikarang Barat - Jl Sultan Hasanudin", "Cikarang Barat", "https://binamarga.pu.go.id/play-hls/34/its", BINAMARGA_ITS_HLS_URL),
    ("ct-03", "CT-03 - Cikarang Utara", "Cikarang Utara", "https://binamarga.pu.go.id/play-hls/35/its", "https://its.binamarga.pu.go.id:8989/play/hls/CT-03/index.m3u8"),
    ("ct-04", "CT-04 - Cikarang Barat - Jl Raya Teuku Umar", "Cikarang Barat", "https://binamarga.pu.go.id/play-hls/36/its", "https://its.binamarga.pu.go.id:8989/play/hls/CT-04/index.m3u8"),
    ("ct-05", "CT-05 - Cakung Timur 1", "Cakung Timur", "https://binamarga.pu.go.id/play-hls/37/its", "https://its.binamarga.pu.go.id:8989/play/hls/CT-05/index.m3u8"),
    ("ct-06", "CT-06 - Cakung Timur 2", "Cakung Timur", "https://binamarga.pu.go.id/play-hls/38/its", "https://its.binamarga.pu.go.id:8989/play/hls/CT-06/index.m3u8"),
    ("ct-07", "CT-07 - Kedungwaringin", "Kedungwaringin", "https://binamarga.pu.go.id/play-hls/39/its", "https://its.binamarga.pu.go.id:8989/play/hls/CT-07/index.m3u8"),
    ("ct-09", "CT-09 - Klari", "Klari", "https://binamarga.pu.go.id/play-hls/41/its", "https://its.binamarga.pu.go.id:8989/play/hls/CT-09/index.m3u8"),
]


class CameraSchema(BaseModel):
    camera_name: str
    location_name: str
    latitude: Optional[float] = None
    longitude: Optional[float] = None
    stream_url: Optional[str] = None
    status: str = "active"


class ZoneSchema(BaseModel):
    camera_id: str
    zone_name: str
    zone_type: str
    polygon_points: List[dict]
    violation_threshold_seconds: int = 5
    allowed_vehicle_types: List[str] = Field(default_factory=list)


class ViolationSchema(BaseModel):
    camera_id: str
    zone_id: Optional[str] = None
    plate_number: str = "UNKNOWN_PLATE"
    vehicle_type: str
    violation_type: str
    location_name: Optional[str] = None
    latitude: Optional[float] = None
    longitude: Optional[float] = None
    start_time: datetime
    end_time: datetime
    duration_seconds: int
    evidence_image_url: Optional[str] = None
    vehicle_crop_url: Optional[str] = None
    plate_crop_url: Optional[str] = None
    confidence_score: float = 0.0
    status: str = "PENDING"


CAMERAS: List[Dict[str, Any]] = [
    {
        "id": camera_id,
        "camera_name": camera_name,
        "location_name": location_name,
        "latitude": -6.2725,
        "longitude": 106.8206,
        "stream_url": stream_url,
        "page_url": page_url,
        "status": "active",
        "created_at": datetime.utcnow().isoformat(),
    }
    for camera_id, camera_name, location_name, page_url, stream_url in BINAMARGA_CAMERAS
]

ZONES: List[Dict[str, Any]] = [
    {
        "id": "zone-no-parking-01",
        "camera_id": "cam-pasar-minggu-01",
        "zone_name": "No Parking Zone 1",
        "zone_type": "NO_PARKING",
        "polygon_points": [{"x": 0.1, "y": 0.2}, {"x": 0.4, "y": 0.2}, {"x": 0.4, "y": 0.5}, {"x": 0.1, "y": 0.5}],
        "violation_threshold_seconds": 10,
        "allowed_vehicle_types": [],
        "created_at": datetime.utcnow().isoformat(),
    },
    {
        "id": "zone-bus-lane-01",
        "camera_id": "cam-dukuh-atas-01",
        "zone_name": "Bus Lane Zone 1",
        "zone_type": "BUS_LANE",
        "polygon_points": [{"x": 0.5, "y": 0.1}, {"x": 0.9, "y": 0.1}, {"x": 0.9, "y": 0.3}, {"x": 0.5, "y": 0.3}],
        "violation_threshold_seconds": 3,
        "allowed_vehicle_types": ["bus"],
        "created_at": datetime.utcnow().isoformat(),
    },
    {
        "id": "zone-bicycle-lane-01",
        "camera_id": "cam-blok-m-01",
        "zone_name": "Bicycle Lane Zone 1",
        "zone_type": "BICYCLE_LANE",
        "polygon_points": [{"x": 0.2, "y": 0.6}, {"x": 0.7, "y": 0.6}, {"x": 0.7, "y": 0.8}, {"x": 0.2, "y": 0.8}],
        "violation_threshold_seconds": 3,
        "allowed_vehicle_types": ["bicycle"],
        "created_at": datetime.utcnow().isoformat(),
    },
]

now = datetime.utcnow()
VIOLATIONS: List[Dict[str, Any]] = [
    {
        "id": "vio-001",
        "camera_id": "cam-pasar-minggu-01",
        "zone_id": "zone-no-parking-01",
        "plate_number": "B 1234 XYZ",
        "vehicle_type": "car",
        "violation_type": "ILLEGAL_PARKING",
        "location_name": "Pasar Minggu",
        "latitude": -6.2725,
        "longitude": 106.8206,
        "start_time": (now - timedelta(minutes=35)).isoformat(),
        "end_time": (now - timedelta(minutes=33)).isoformat(),
        "duration_seconds": 122,
        "evidence_image_url": "https://placehold.co/960x540?text=Evidence",
        "vehicle_crop_url": "https://placehold.co/420x240?text=Vehicle",
        "plate_crop_url": "https://placehold.co/320x120?text=Plate",
        "confidence_score": 0.93,
        "status": "VERIFIED",
        "created_at": now.isoformat(),
    },
    {
        "id": "vio-002",
        "camera_id": "cam-dukuh-atas-01",
        "zone_id": "zone-bus-lane-01",
        "plate_number": "UNKNOWN_PLATE",
        "vehicle_type": "motorcycle",
        "violation_type": "BUS_LANE_VIOLATION",
        "location_name": "Dukuh Atas",
        "latitude": -6.2001,
        "longitude": 106.8223,
        "start_time": (now - timedelta(hours=1)).isoformat(),
        "end_time": (now - timedelta(hours=1, seconds=-18)).isoformat(),
        "duration_seconds": 18,
        "evidence_image_url": "https://placehold.co/960x540?text=Evidence",
        "vehicle_crop_url": "https://placehold.co/420x240?text=Vehicle",
        "plate_crop_url": None,
        "confidence_score": 0.88,
        "status": "PENDING",
        "created_at": now.isoformat(),
    },
    {
        "id": "vio-003",
        "camera_id": "cam-blok-m-01",
        "zone_id": "zone-bicycle-lane-01",
        "plate_number": "B 7788 CD",
        "vehicle_type": "truck",
        "violation_type": "BICYCLE_LANE_VIOLATION",
        "location_name": "Blok M",
        "latitude": -6.2314,
        "longitude": 106.8001,
        "start_time": (now - timedelta(hours=2)).isoformat(),
        "end_time": (now - timedelta(hours=2, seconds=-27)).isoformat(),
        "duration_seconds": 27,
        "evidence_image_url": "https://placehold.co/960x540?text=Evidence",
        "vehicle_crop_url": "https://placehold.co/420x240?text=Vehicle",
        "plate_crop_url": "https://placehold.co/320x120?text=Plate",
        "confidence_score": 0.91,
        "status": "VERIFIED",
        "created_at": now.isoformat(),
    },
]


def _find(records: List[Dict[str, Any]], record_id: str) -> Dict[str, Any]:
    for record in records:
        if record["id"] == record_id:
            return record
    raise HTTPException(status_code=404, detail="Record not found")


def _risk_level(total: int) -> str:
    if total >= 15:
        return "high"
    if total >= 7:
        return "medium"
    return "low"


@router.get("/cameras")
def list_cameras():
    return {"data": CAMERAS}


@router.post("/cameras", status_code=201)
def create_camera(payload: CameraSchema):
    camera = {"id": str(uuid4()), **payload.model_dump(), "created_at": datetime.utcnow().isoformat()}
    CAMERAS.append(camera)
    return {"status": "created", "camera": camera}


@router.get("/cameras/{camera_id}")
def get_camera(camera_id: str):
    return {"data": _find(CAMERAS, camera_id)}


@router.put("/cameras/{camera_id}")
def update_camera(camera_id: str, payload: CameraSchema):
    camera = _find(CAMERAS, camera_id)
    camera.update(payload.model_dump())
    return {"status": "updated", "camera": camera}


@router.delete("/cameras/{camera_id}")
def delete_camera(camera_id: str):
    camera = _find(CAMERAS, camera_id)
    CAMERAS.remove(camera)
    return {"status": "deleted", "id": camera_id}


@router.get("/zones")
def list_zones():
    return {"data": ZONES}


@router.post("/zones", status_code=201)
def create_zone(payload: ZoneSchema):
    zone = {"id": str(uuid4()), **payload.model_dump(), "created_at": datetime.utcnow().isoformat()}
    ZONES.append(zone)
    return {"status": "created", "zone": zone}


@router.get("/zones/camera/{camera_id}")
def get_zones_by_camera(camera_id: str):
    return {"data": [zone for zone in ZONES if zone["camera_id"] == camera_id]}


@router.put("/zones/{zone_id}")
def update_zone(zone_id: str, payload: ZoneSchema):
    zone = _find(ZONES, zone_id)
    zone.update(payload.model_dump())
    return {"status": "updated", "zone": zone}


@router.delete("/zones/{zone_id}")
def delete_zone(zone_id: str):
    zone = _find(ZONES, zone_id)
    ZONES.remove(zone)
    return {"status": "deleted", "id": zone_id}


@router.get("/violations")
def list_violations():
    return {"data": VIOLATIONS}


@router.post("/violations", status_code=201)
def create_violation(payload: ViolationSchema):
    violation = {"id": str(uuid4()), **payload.model_dump(), "created_at": datetime.utcnow().isoformat()}
    violation["start_time"] = payload.start_time.isoformat()
    violation["end_time"] = payload.end_time.isoformat()
    VIOLATIONS.append(violation)
    return {"status": "created", "violation": violation}


@router.get("/violations/today")
def violations_today():
    today = date.today().isoformat()
    return {"data": [item for item in VIOLATIONS if item["created_at"].startswith(today)]}


@router.get("/violations/by-location")
def violations_by_location():
    counts = Counter(item["location_name"] for item in VIOLATIONS)
    return {"data": [{"location_name": key, "total": value} for key, value in counts.items()]}


@router.get("/violations/by-type")
def violations_by_type():
    counts = Counter(item["violation_type"] for item in VIOLATIONS)
    return {"data": [{"violation_type": key, "total": value} for key, value in counts.items()]}


@router.get("/violations/by-hour")
def violations_by_hour():
    counts = Counter(datetime.fromisoformat(item["start_time"]).strftime("%H:00") for item in VIOLATIONS)
    return {"data": [{"hour": key, "total": value} for key, value in sorted(counts.items())]}


@router.get("/violations/{violation_id}")
def get_violation(violation_id: str):
    return {"data": _find(VIOLATIONS, violation_id)}


@router.get("/analytics/summary")
def analytics_summary():
    by_type = Counter(item["violation_type"] for item in VIOLATIONS)
    return {
        "summary": {
            "total_violation_today": len(VIOLATIONS),
            "illegal_parking_count": by_type.get("ILLEGAL_PARKING", 0),
            "bus_lane_violation_count": by_type.get("BUS_LANE_VIOLATION", 0),
            "bicycle_lane_violation_count": by_type.get("BICYCLE_LANE_VIOLATION", 0),
            "active_cameras": len([camera for camera in CAMERAS if camera["status"] == "active"]),
            "high_risk_locations": len([item for item in get_recommendations()["recommendations"] if item["risk_level"] == "high"]),
        }
    }


@router.get("/analytics/daily-trend")
def daily_trend():
    counts = Counter(item["created_at"][:10] for item in VIOLATIONS)
    return {"data": [{"date": key, "total": value} for key, value in sorted(counts.items())]}


@router.get("/analytics/hourly-trend")
def hourly_trend():
    return violations_by_hour()


@router.get("/analytics/top-hotspots")
def top_hotspots():
    return {"data": sorted(get_recommendations()["recommendations"], key=lambda item: item["total_violations"], reverse=True)}


@router.get("/analytics/vehicle-type-distribution")
def vehicle_type_distribution():
    counts = Counter(item["vehicle_type"] for item in VIOLATIONS)
    return {"data": [{"vehicle_type": key, "total": value} for key, value in counts.items()]}


@router.get("/recommendations")
def get_recommendations():
    grouped: Dict[str, List[Dict[str, Any]]] = defaultdict(list)
    for violation in VIOLATIONS:
        grouped[violation["location_name"]].append(violation)

    recommendations = []
    for location_name, records in grouped.items():
        dominant_type = Counter(item["violation_type"] for item in records).most_common(1)[0][0]
        total = len(records) * 6
        action = "Deploy officer"
        reason = "Pelanggaran terkonsentrasi pada jam tertentu sehingga penempatan petugas efektif."
        if total >= 15:
            action = "Install ETLE camera"
            reason = "Pelanggaran tinggi dan berulang, cocok untuk penindakan otomatis ETLE."
        if dominant_type == "BUS_LANE_VIOLATION":
            action = "Add lane separator"
            reason = "Dominan terjadi di jalur busway sehingga perlu pemisah jalur dan enforcement."
        if dominant_type == "ILLEGAL_PARKING":
            action = "Add traffic sign and patrol"
            reason = "Parkir liar berulang membutuhkan signboard dan patroli berkala."

        sample = records[0]
        recommendations.append(
            {
                "id": f"rec-{location_name.lower().replace(' ', '-')}",
                "location_name": location_name,
                "latitude": sample["latitude"],
                "longitude": sample["longitude"],
                "total_violations": total,
                "dominant_violation_type": dominant_type,
                "risk_level": _risk_level(total),
                "recommendation_action": action,
                "recommendation_reason": reason,
                "created_at": datetime.utcnow().isoformat(),
            }
        )
    return {"recommendations": recommendations}


@router.post("/recommendations/generate")
def generate_recommendations():
    return {"status": "generated", **get_recommendations()}


@router.get("/executive-summary/today")
def executive_summary_today():
    by_type = Counter(item["violation_type"] for item in VIOLATIONS)
    by_location = Counter(item["location_name"] for item in VIOLATIONS)
    by_hour = Counter(datetime.fromisoformat(item["start_time"]).strftime("%H:00") for item in VIOLATIONS)
    top_type = by_type.most_common(1)[0][0] if by_type else None
    top_hotspot = by_location.most_common(1)[0][0] if by_location else None
    peak_hour = by_hour.most_common(1)[0][0] if by_hour else None
    recommendation = get_recommendations()["recommendations"][0]["recommendation_action"]
    return {
        "summary": {
            "summary_date": date.today().isoformat(),
            "total_violation_today": len(VIOLATIONS),
            "top_violation_type": top_type,
            "top_hotspot": top_hotspot,
            "peak_violation_hour": peak_hour,
            "recommendation_action": recommendation,
            "generated_summary": (
                f"Hari ini SmartVision mendeteksi {len(VIOLATIONS)} pelanggaran. "
                f"Tipe paling dominan adalah {top_type} dengan hotspot utama di {top_hotspot}. "
                f"Prioritas tindakan: {recommendation}."
            ),
        }
    }


@router.post("/executive-summary/generate")
def generate_executive_summary():
    return {"status": "generated", **executive_summary_today()}


@router.get("/stream/{camera_id}")
def stream_camera(camera_id: str):
    camera = _find(CAMERAS, camera_id)
    return {"camera_id": camera_id, "stream_url": camera["stream_url"], "status": "streaming-ready"}


@router.post("/ai/detect")
def ai_detect(payload: Dict[str, Any]):
    camera_id = payload.get("camera_id", "cam-pasar-minggu-01")
    stream_url = payload.get("stream_url", BINAMARGA_ITS_HLS_URL)
    detections = [
        {
            "tracking_id": "track_12",
            "vehicle_type": "bus",
            "bounding_box": [96, 78, 342, 310],
            "center_point": [219, 194],
            "current_zone": "Bus Lane Zone",
            "duration_in_zone": 18,
            "violation_status": "CLEAR",
            "violation_type": None,
            "plate_number": None,
            "confidence_score": 0.91,
        },
        {
            "tracking_id": "track_23",
            "vehicle_type": "car",
            "bounding_box": [688, 350, 838, 510],
            "center_point": [763, 430],
            "current_zone": "No Parking Zone 1",
            "duration_in_zone": 95,
            "violation_status": "VIOLATION",
            "violation_type": "ILLEGAL_PARKING",
            "plate_number": "B 1234 ABC",
            "confidence_score": 0.92,
        },
        {
            "tracking_id": "track_30",
            "vehicle_type": "motorcycle",
            "bounding_box": [152, 484, 270, 642],
            "center_point": [211, 563],
            "current_zone": "Traffic Lane",
            "duration_in_zone": 7,
            "violation_status": "CLEAR",
            "violation_type": None,
            "plate_number": None,
            "confidence_score": 0.88,
        },
    ]
    return {
        "processed": True,
        "camera_id": camera_id,
        "camera_name": "Camera 01 - Bina Marga ITS",
        "stream_url": stream_url,
        "model": "python-yolo",
        "detections": detections,
    }


@router.post("/ai/violation-event")
def ai_violation_event(payload: ViolationSchema):
    return create_violation(payload)
