try:
    from backend.app import app
except ModuleNotFoundError:
    from app import app
