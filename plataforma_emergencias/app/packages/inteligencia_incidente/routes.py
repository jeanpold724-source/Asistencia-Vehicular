from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.schemas.ia import AnalisisSolicitudResponse, AnalisisTextoRequest
from app.packages.inteligencia_incidente.service import (
    analizar_solicitud_service,
    analizar_y_actualizar_solicitud_service,
    analizar_texto_service
)

router = APIRouter(prefix="/ia", tags=["Procesamiento Inteligente del Incidente"])

@router.post("/analizar-texto", response_model=AnalisisSolicitudResponse)
def analizar_texto(datos: AnalisisTextoRequest):
    return analizar_texto_service(datos.descripcion)

@router.post("/analizar-solicitud/{solicitud_id}", response_model=AnalisisSolicitudResponse)
def analizar_solicitud(solicitud_id: int, db: Session = Depends(get_db)):
    return analizar_solicitud_service(db, solicitud_id)

@router.post("/analizar-y-actualizar/{solicitud_id}", response_model=AnalisisSolicitudResponse)
def analizar_y_actualizar_solicitud(solicitud_id: int, db: Session = Depends(get_db)):
    return analizar_y_actualizar_solicitud_service(db, solicitud_id)