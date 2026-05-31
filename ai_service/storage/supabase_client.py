from supabase import create_client
try:
    from ai_service.config import settings
except ModuleNotFoundError:
    from config import settings

class SupabaseClient:
    def __init__(self):
        self.client = create_client(settings.supabase_url, settings.supabase_service_role_key)

    def storage(self):
        return self.client.storage()

    def db(self):
        return self.client.from_('')
