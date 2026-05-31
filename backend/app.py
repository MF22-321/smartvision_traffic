from fastapi import FastAPI

try:
    from backend.routes import api_router
except ModuleNotFoundError:
    from routes import api_router

app = FastAPI(
    title='SmartVision Traffic Backend',
    description='Backend API for SmartVision Traffic AI platform',
    version='0.1.0'
)

app.include_router(api_router)
app.include_router(api_router, prefix='/api')

@app.get('/')
def health_check():
    return {'status': 'ok', 'service': 'backend'}
