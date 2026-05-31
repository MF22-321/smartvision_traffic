import easyocr

class OCRReader:
    def __init__(self):
        self.reader = easyocr.Reader(['en'], gpu=False)

    def read_plate(self, plate_image):
        results = self.reader.readtext(plate_image)
        if not results:
            return {'plate_number': 'UNKNOWN_PLATE', 'confidence_score': 0.0}

        best = max(results, key=lambda item: item[2])
        text = best[1]
        score = float(best[2])
        return {'plate_number': text, 'confidence_score': score}
