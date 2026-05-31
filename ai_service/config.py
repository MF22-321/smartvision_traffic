import os
from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    environment: str = os.getenv('ENVIRONMENT', 'development')
    supabase_url: str = os.getenv('SUPABASE_URL', '')
    supabase_service_role_key: str = os.getenv('SUPABASE_SERVICE_ROLE_KEY', '')
    supabase_bucket_name: str = os.getenv('SUPABASE_BUCKET_NAME', 'evidence-images')
    yolo_model: str = os.getenv('YOLO_MODEL', 'yolov8n.pt')
    ocr_engine: str = os.getenv('OCR_ENGINE', 'easyocr')

    class Config:
        env_file = '.env'
        env_file_encoding = 'utf-8'

settings = Settings()
