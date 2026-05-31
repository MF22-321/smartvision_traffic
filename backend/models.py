from pydantic import BaseModel
from typing import Optional, List

class CameraModel(BaseModel):
    id: Optional[str]
    camera_name: str
    location_name: str
    latitude: Optional[float]
    longitude: Optional[float]
    stream_url: Optional[str]
    status: Optional[str] = 'active'

class ZoneModel(BaseModel):
    id: Optional[str]
    camera_id: str
    zone_name: str
    zone_type: str
    polygon_points: List[dict]
    violation_threshold_seconds: int
    allowed_vehicle_types: Optional[List[str]] = []

class ViolationEventModel(BaseModel):
    id: Optional[str]
    camera_id: str
    zone_id: Optional[str]
    plate_number: Optional[str]
    vehicle_type: str
    violation_type: str
    location_name: Optional[str]
    latitude: Optional[float]
    longitude: Optional[float]
    start_time: Optional[str]
    end_time: Optional[str]
    duration_seconds: Optional[int]
    evidence_image_url: Optional[str]
    vehicle_crop_url: Optional[str]
    plate_crop_url: Optional[str]
    confidence_score: Optional[float]
    status: Optional[str] = 'PENDING'
