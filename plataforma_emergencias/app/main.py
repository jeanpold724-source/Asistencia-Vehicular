from fastapi import FastAPI
from app.core.database import Base, engine
from app.models import (
    Rol,
    Usuario,
    Vehiculo,
    Taller,
    Tecnico,
    Prioridad,
    Categoria,
    EstadoIncidente,
    SolicitudEmergencia
)
from app.packages.acceso_configuracion.routes import router as acceso_router
from app.packages.operacion_servicio.routes import router as servicio_router

from app.packages.inteligencia_incidente.routes import router as ia_router

from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(
    title="Plataforma Inteligente de Emergencias Vehiculares",
    version="1.0.0"
)

Base.metadata.create_all(bind=engine)


app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


app.include_router(acceso_router)
app.include_router(servicio_router)
app.include_router(ia_router)

@app.get("/")
def root():
    return {"message": "API funcionando correctamente"}