from dataclasses import dataclass
from datetime import datetime
from typing import Optional, Tuple


@dataclass
class TrackState:
    tracking_id: str
    vehicle_type: str
    bounding_box: Tuple[int, int, int, int]
    center_point: Tuple[float, float]
    first_seen: datetime
    last_seen: datetime
    current_zone: Optional[str] = None
    duration_in_zone: int = 0
    violation_status: str = "CLEAR"
