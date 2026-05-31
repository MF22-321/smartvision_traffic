from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

try:
    from ai_service.api.routes import router as api_router
    from ai_service.config import Settings
except ModuleNotFoundError:
    from api.routes import router as api_router
    from config import Settings

app = FastAPI(
    title='SmartVision Traffic AI Service',
    description='AI service for real-time traffic violation detection and ANPR',
    version='0.1.0'
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=['*'],
    allow_credentials=True,
    allow_methods=['*'],
    allow_headers=['*'],
)

app.include_router(api_router, prefix='/api')

settings = Settings()

@app.get('/')
def health_check():
    return {'status': 'ok', 'service': 'ai_service', 'environment': settings.environment}
