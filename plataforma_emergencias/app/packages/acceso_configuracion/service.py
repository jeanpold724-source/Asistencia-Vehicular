from sqlalchemy.orm import Session
from fastapi import HTTPException, status

from app.schemas.usuario import UsuarioCreate, UsuarioLogin
from app.packages.acceso_configuracion.repository import (
    obtener_usuario_por_email,
    crear_usuario,
    login_usuario
)
from app.core.security import verify_password

def registrar_usuario_service(db: Session, usuario: UsuarioCreate):
    usuario_existente = obtener_usuario_por_email(db, usuario.email)

    if usuario_existente:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="El correo ya está registrado"
        )

    return crear_usuario(db, usuario)

def login_usuario_service(db: Session, datos: UsuarioLogin):
    usuario = login_usuario(db, datos.email)

    if not usuario:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Credenciales incorrectas"
        )

    if not verify_password(datos.password, usuario.password):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Credenciales incorrectas"
        )

    return usuario

from app.schemas.vehiculo import VehiculoCreate
from app.packages.acceso_configuracion.repository import (
    obtener_vehiculo_por_placa,
    crear_vehiculo
)

def registrar_vehiculo_service(db: Session, vehiculo: VehiculoCreate):
    vehiculo_existente = obtener_vehiculo_por_placa(db, vehiculo.placa)

    if vehiculo_existente:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="La placa ya está registrada"
        )

    return crear_vehiculo(db, vehiculo)

from app.schemas.usuario import UsuarioLogin
from app.packages.acceso_configuracion.repository import (
    obtener_usuario_por_email,
    crear_usuario,
    login_usuario
)

