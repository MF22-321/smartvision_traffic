# SmartVision Traffic AI

**SmartVision Traffic AI: Intelligent Traffic Enforcement and Behaviour Analysis Platform**

This project is designed for the Open Innovation Challenge 2026 case from DISHUB DKI Jakarta.
It delivers an integrated Computer Vision system for real-time traffic violation detection, ANPR, evidence capture, hotspot mapping, and data-driven recommendations.

## Overview

The solution consists of three main components:

1. **AI Service** (`ai_service/`)
   - Real-time video ingestion with OpenCV
   - Vehicle detection with YOLOv8 / YOLOv11
   - Tracking with ByteTrack / DeepSORT
   - ANPR with EasyOCR / PaddleOCR
   - Violation zone analysis and evidence generation
   - FastAPI endpoints for AI stream and detection results

2. **Backend** (`backend/`)
   - FastAPI REST API
   - Supabase integration for database, storage, and auth
   - CRUD APIs for cameras, zones, violations, analytics, recommendations, and executive summaries

3. **Dashboard** (`flutter_dashboard/`)
   - Flutter Web + Desktop
   - Supabase Flutter client for auth and data
   - Responsive command center UI
   - Heatmap, analytics charts, live monitoring, and reports

## Stage 1 Deliverables

- System architecture and folder structure
- Supabase SQL schema for required tables
- Environment setup and configuration
- Initial README and project layout

## Getting Started

### Environment variables

Create a `.env` file for the backend and AI service with:

```bash
SUPABASE_URL=<your-supabase-url>
SUPABASE_ANON_KEY=<your-supabase-anon-key>
SUPABASE_SERVICE_ROLE_KEY=<your-supabase-service-role-key>
SUPABASE_BUCKET_NAME=evidence-images
```

### Run AI service

```bash
cd ai_service
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python main.py
```

### Run backend

```bash
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
uvicorn app:app --reload
```

### Flutter dashboard

The Flutter dashboard is scaffolded under `flutter_dashboard/` with the required folder layout.

## Supabase Schema

See `supabase_schema.sql` for the complete database schema and dummy data.

## Architecture

- AI Service ingests CCTV/RTSP/video streams
- Detection and tracking compute violation decisions using polygon zones
- Evidence images are uploaded to Supabase Storage
- Violation events and analytics are stored in Supabase PostgreSQL
- Flutter dashboard reads from the backend / Supabase for monitoring and reporting
