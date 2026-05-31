try:
    from ai_service.config import settings
    from ai_service.storage.supabase_client import SupabaseClient
except ModuleNotFoundError:
    from config import settings
    from storage.supabase_client import SupabaseClient

class EvidenceUploader:
    def __init__(self):
        self.supabase = SupabaseClient()
        self.bucket = self.supabase.client.storage().from_(settings.supabase_bucket_name)

    def upload_image(self, image_bytes: bytes, destination_path: str):
        self.bucket.upload(destination_path, image_bytes, {'cacheControl': '3600', 'contentType': 'image/jpeg'})
        url = f"{settings.supabase_url}/storage/v1/object/public/{settings.supabase_bucket_name}/{destination_path}"
        return url
