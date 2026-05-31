try:
    from ai_service.violation.zone_manager import ZoneManager
    from ai_service.detector.vehicle_classes import MOTORIZED_VEHICLES
except ModuleNotFoundError:
    from violation.zone_manager import ZoneManager
    from detector.vehicle_classes import MOTORIZED_VEHICLES

class ViolationEngine:
    def __init__(self, zones=None):
        self.zone_manager = ZoneManager(zones)

    def evaluate(self, tracking_record):
        zone = self.zone_manager.find_zone_for_point(*tracking_record['center_point'])
        if not zone:
            return {
                'violation_status': 'NONE',
                'violation_type': None,
                'zone_id': None,
                'duration_seconds': 0,
            }

        vehicle_type = tracking_record['vehicle_type']
        duration = tracking_record.get('duration_in_zone', 0)
        zone_type = zone['zone_type']
        allowed_vehicle_types = zone.get('allowed_vehicle_types', [])

        if zone_type == 'NO_PARKING' and duration >= zone['threshold']:
            return self._violation('ILLEGAL_PARKING', zone, duration)
        if zone_type == 'BUS_LANE' and vehicle_type not in allowed_vehicle_types and duration >= zone['threshold']:
            return self._violation('BUS_LANE_VIOLATION', zone, duration)
        if zone_type == 'BICYCLE_LANE' and vehicle_type in MOTORIZED_VEHICLES and duration >= zone['threshold']:
            return self._violation('BICYCLE_LANE_VIOLATION', zone, duration)
        if duration >= zone['threshold']:
            return self._violation('LONG_STOP_VIOLATION', zone, duration)

        return {
            'violation_status': 'CLEAR',
            'violation_type': None,
            'zone_id': zone['id'],
            'zone_name': zone['zone_name'],
            'duration_seconds': duration,
        }

    def _violation(self, violation_type, zone, duration):
        return {
            'violation_status': 'VIOLATION',
            'violation_type': violation_type,
            'zone_id': zone['id'],
            'zone_name': zone['zone_name'],
            'duration_seconds': duration,
        }
