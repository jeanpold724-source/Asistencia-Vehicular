from sqlalchemy.orm import Session
from app.models.usuario import Usuario
from app.schemas.usuario import UsuarioCreate
from app.core.security import hash_password

def obtener_usuario_por_email(db: Session, email: str):
    return db.query(Usuario).filter(Usuario.email == email).first()

def crear_usuario(db: Session, usuario: UsuarioCreate):
    nuevo_usuario = Usuario(
        nombre=usuario.nombre,
        email=usuario.email,
        password=hash_password(usuario.password),
        telefono=usuario.telefono,
        id_rol=1,
        activo=True
    )
    try:
        db.add(nuevo_usuario)
        db.commit()
        db.refresh(nuevo_usuario)
        return nuevo_usuario
    except Exception:
        db.rollback()
        raise
    
def login_usuario(db: Session, email: str):
    return db.query(Usuario).filter(Usuario.email == email).first()

from app.models.vehiculo import Vehiculo
from app.schemas.vehiculo import VehiculoCreate

def obtener_vehiculo_por_placa(db: Session, placa: str):
    return db.query(Vehiculo).filter(Vehiculo.placa == placa).first()

def crear_vehiculo(db: Session, vehiculo: VehiculoCreate):
    nuevo_vehiculo = Vehiculo(
        placa=vehiculo.placa,
        marca=vehiculo.marca,
        modelo=vehiculo.modelo,
        anio=vehiculo.anio,
        kilometraje=vehiculo.kilometraje,
        tipo_combustible=vehiculo.tipo_combustible,
        color=vehiculo.color,
        id_usuario=vehiculo.id_usuario
    )
    try:
        db.add(nuevo_vehiculo)
        db.commit()
        db.refresh(nuevo_vehiculo)
        return nuevo_vehiculo
    except Exception:
        db.rollback()
        raise
    

