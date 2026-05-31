# AI Service

This folder contains the Python-based AI service for SmartVision Traffic AI.
It is responsible for:

- Ingesting CCTV, IP camera, RTSP, or sample video streams
- Detecting vehicles with YOLO
- Tracking vehicles with ByteTrack/DeepSORT
- Evaluating polygon zone violations
- Running ANPR for license plate recognition
- Uploading evidence to Supabase Storage
- Exposing detection and event APIs via FastAPI

## Run

```bash
cd ai_service
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
uvicorn main:app --reload --host 0.0.0.0 --port 8001
```

## Folder structure

- `detector/` YOLO detection logic
- `tracker/` vehicle tracking helper
- `anpr/` plate detection and OCR
- `violation/` zone manager and rule engine
- `storage/` Supabase upload helper
- `api/` FastAPI route definitions
