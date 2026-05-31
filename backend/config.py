import os
from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    supabase_url: str = os.getenv('SUPABASE_URL', '')
    supabase_anon_key: str = os.getenv('SUPABASE_ANON_KEY', '')
    supabase_service_role_key: str = os.getenv('SUPABASE_SERVICE_ROLE_KEY', '')
    supabase_bucket_name: str = os.getenv('SUPABASE_BUCKET_NAME', 'evidence-images')

    class Config:
        env_file = '.env'
        env_file_encoding = 'utf-8'

settings = Settings()
