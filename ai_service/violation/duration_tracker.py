class DurationTracker:
    def __init__(self):
        self.active_records = {}

    def update_duration(self, tracking_id, in_zone):
        record = self.active_records.get(tracking_id, {'seconds': 0})
        if in_zone:
            record['seconds'] += 1
        else:
            record['seconds'] = 0
        self.active_records[tracking_id] = record
        return record['seconds']
