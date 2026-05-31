# Backend Service

This folder contains the FastAPI backend for SmartVision Traffic AI.
It provides CRUD APIs for cameras, zones, violations, analytics, recommendations, and executive summaries.

## Run

```bash
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
uvicorn app:app --reload --host 0.0.0.0 --port 8000
```

## Environment

The backend expects the following variables:

- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`
- `SUPABASE_SERVICE_ROLE_KEY`
- `SUPABASE_BUCKET_NAME`
