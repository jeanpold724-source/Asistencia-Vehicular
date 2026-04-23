from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.schemas.solicitud import SolicitudCreate, SolicitudResponse
from app.packages.operacion_servicio.service import (
    registrar_solicitud_service,
    consultar_solicitud_service,
    consultar_solicitudes_usuario_service,
    actualizar_estado_solicitud_service,
    consultar_evidencias_service
)

router = APIRouter(prefix="/servicio", tags=["Gestión Operativa del Servicio"])

@router.post("/registrar-solicitud", response_model=SolicitudResponse)
def registrar_solicitud(solicitud: SolicitudCreate, db: Session = Depends(get_db)):
    return registrar_solicitud_service(db, solicitud)

from typing import List


@router.get("/solicitudes/usuario/{id_usuario}", response_model=List[SolicitudResponse])
def consultar_solicitudes_usuario(id_usuario: int, db: Session = Depends(get_db)):
    return consultar_solicitudes_usuario_service(db, id_usuario)

@router.get("/solicitud/{solicitud_id}", response_model=SolicitudResponse)
def consultar_solicitud(solicitud_id: int, db: Session = Depends(get_db)):
    return consultar_solicitud_service(db, solicitud_id)

from app.schemas.solicitud import (
    SolicitudCreate,
    SolicitudResponse,
    SolicitudEstadoUpdate
)

@router.patch("/solicitud/{solicitud_id}/estado", response_model=SolicitudResponse)
def actualizar_estado_solicitud(solicitud_id: int, datos: SolicitudEstadoUpdate, db: Session = Depends(get_db)):
    return actualizar_estado_solicitud_service(db, solicitud_id, datos)

from app.schemas.evidencia import EvidenciaCreate, EvidenciaResponse
from app.packages.operacion_servicio.service import registrar_evidencia_service

@router.post("/evidencia", response_model=EvidenciaResponse)
def registrar_evidencia(evidencia: EvidenciaCreate, db: Session = Depends(get_db)):
    return registrar_evidencia_service(db, evidencia)

from typing import List
from app.schemas.evidencia import EvidenciaResponse

@router.get("/evidencias/solicitud/{id_solicitud}", response_model=List[EvidenciaResponse])
def consultar_evidencias(id_solicitud: int, db: Session = Depends(get_db)):
    return consultar_evidencias_service(db, id_solicitud)