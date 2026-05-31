import re

class PlateFormatter:
    @staticmethod
    def clean_plate(plate_text: str):
        normalized = re.sub(r'[^A-Za-z0-9]', '', plate_text.upper())
        if not normalized:
            return 'UNKNOWN_PLATE'
        return normalized
