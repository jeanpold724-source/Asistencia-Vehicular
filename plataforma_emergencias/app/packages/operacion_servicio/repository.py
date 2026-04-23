from sqlalchemy.orm import Session
from app.models.solicitud import SolicitudEmergencia
from app.schemas.solicitud import SolicitudCreate

def crear_solicitud(db: Session, solicitud: SolicitudCreate):
    nueva_solicitud = SolicitudEmergencia(
        fecha_hora=solicitud.fecha_hora,
        descripcion=solicitud.descripcion,
        ubicacion_latitud=solicitud.ubicacion_latitud,
        ubicacion_longitud=solicitud.ubicacion_longitud,
        id_prioridad=solicitud.id_prioridad,
        id_categoria=solicitud.id_categoria,
        id_estado=solicitud.id_estado,
        id_tecnico=solicitud.id_tecnico,
        id_usuario=solicitud.id_usuario,
        placa_vehiculo=solicitud.placa_vehiculo
    )
    try:
        db.add(nueva_solicitud)
        db.commit()
        db.refresh(nueva_solicitud)
        return nueva_solicitud
    except Exception:
        db.rollback()
        raise
    
def obtener_solicitud_por_id(db: Session, solicitud_id: int):
    return db.query(SolicitudEmergencia).filter(
        SolicitudEmergencia.id == solicitud_id
    ).first()
    
def obtener_solicitudes_por_usuario(db: Session, id_usuario: int):
    return db.query(SolicitudEmergencia).filter(
        SolicitudEmergencia.id_usuario == id_usuario
    ).all()
    
def actualizar_estado_solicitud(db: Session, solicitud_id: int, id_estado: int, id_tecnico: int | None = None):
    solicitud = db.query(SolicitudEmergencia).filter(
        SolicitudEmergencia.id == solicitud_id
    ).first()

    if not solicitud:
        return None

    solicitud.id_estado = id_estado

    if id_tecnico is not None:
        solicitud.id_tecnico = id_tecnico

    try:
        db.commit()
        db.refresh(solicitud)
        return solicitud
    except Exception:
        db.rollback()
        raise
    
from app.models.evidencia import Evidencia
from app.schemas.evidencia import EvidenciaCreate
 
def crear_evidencia(db: Session, evidencia: EvidenciaCreate):
    nueva_evidencia = Evidencia(
        fecha_hora=evidencia.fecha_hora,
        url_archivo=evidencia.url_archivo,
        transcripcion=evidencia.transcripcion,
        id_solicitud=evidencia.id_solicitud,
        id_tipo=evidencia.id_tipo
    )
    try:
        db.add(nueva_evidencia)
        db.commit()
        db.refresh(nueva_evidencia)
        return nueva_evidencia
    except Exception:
        db.rollback()
        raise
    
def obtener_evidencias_por_solicitud(db: Session, id_solicitud: int):
    return db.query(Evidencia).filter(
        Evidencia.id_solicitud == id_solicitud
    ).all()
    
def obtener_solicitud_por_id(db: Session, solicitud_id: int):
    return db.query(SolicitudEmergencia).filter(
        SolicitudEmergencia.id == solicitud_id
    ).first()

def obtener_evidencias_por_solicitud(db: Session, id_solicitud: int):
    return db.query(Evidencia).filter(
        Evidencia.id_solicitud == id_solicitud
    ).all()
    
def actualizar_categoria_prioridad_solicitud(db: Session, solicitud_id: int, id_categoria: int, id_prioridad: int):
    solicitud = db.query(SolicitudEmergencia).filter(
        SolicitudEmergencia.id == solicitud_id
    ).first()

    if not solicitud:
        return None

    solicitud.id_categoria = id_categoria
    solicitud.id_prioridad = id_prioridad

    try:
        db.commit()
        db.refresh(solicitud)
        return solicitud
    except Exception:
        db.rollback()
        raise