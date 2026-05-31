from supabase import create_client

try:
    from backend.config import Settings
except ModuleNotFoundError:
    from config import Settings

settings = Settings()

def get_supabase_client():
    return create_client(settings.supabase_url, settings.supabase_service_role_key)
