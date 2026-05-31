from shapely.geometry import Point, Polygon

class ZoneManager:
    def __init__(self, zones=None):
        self.zones = zones or []

    def load_zones(self, zone_records):
        self.zones = []
        for record in zone_records:
            polygon = Polygon([(point['x'], point['y']) for point in record['polygon_points']])
            self.zones.append({
                'id': record['id'],
                'camera_id': record['camera_id'],
                'zone_name': record['zone_name'],
                'zone_type': record['zone_type'],
                'polygon': polygon,
                'threshold': record.get('violation_threshold_seconds', 5),
                'allowed_vehicle_types': record.get('allowed_vehicle_types', [])
            })

    def find_zone_for_point(self, x, y):
        point = Point(x, y)
        for zone in self.zones:
            if zone['polygon'].contains(point):
                return zone
        return None
