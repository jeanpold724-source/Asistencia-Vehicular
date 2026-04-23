from sqlalchemy.orm import Session
from app.schemas.solicitud import SolicitudCreate
from fastapi import HTTPException, status
from app.packages.operacion_servicio.repository import (
    crear_solicitud,
    obtener_solicitud_por_id
)

def registrar_solicitud_service(db: Session, solicitud: SolicitudCreate):
    return crear_solicitud(db, solicitud)

def consultar_solicitud_service(db: Session, solicitud_id: int):
    solicitud = obtener_solicitud_por_id(db, solicitud_id)

    if not solicitud:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Solicitud no encontrada"
        )

    return solicitud

from app.packages.operacion_servicio.repository import (
    crear_solicitud,
    obtener_solicitud_por_id,
    obtener_solicitudes_por_usuario
)

def consultar_solicitudes_usuario_service(db: Session, id_usuario: int):
    return obtener_solicitudes_por_usuario(db, id_usuario)

from app.schemas.solicitud import SolicitudEstadoUpdate
from app.packages.operacion_servicio.repository import (
    crear_solicitud,
    obtener_solicitud_por_id,
    obtener_solicitudes_por_usuario,
    actualizar_estado_solicitud
)

def actualizar_estado_solicitud_service(db: Session, solicitud_id: int, datos: SolicitudEstadoUpdate):
    solicitud = actualizar_estado_solicitud(
        db,
        solicitud_id,
        datos.id_estado,
        datos.id_tecnico
    )

    if not solicitud:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Solicitud no encontrada"
        )

    return solicitud

from app.schemas.evidencia import EvidenciaCreate

from app.packages.operacion_servicio.repository import (
    crear_solicitud,
    obtener_solicitud_por_id,
    obtener_solicitudes_por_usuario,
    actualizar_estado_solicitud,
    crear_evidencia,
    obtener_evidencias_por_solicitud
)

def registrar_evidencia_service(db: Session, evidencia: EvidenciaCreate):
    return crear_evidencia(db, evidencia)

def consultar_evidencias_service(db: Session, id_solicitud: int):
    return obtener_evidencias_por_solicitud(db, id_solicitud)