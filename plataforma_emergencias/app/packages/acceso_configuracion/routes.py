from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.schemas.usuario import UsuarioCreate, UsuarioResponse
from app.packages.acceso_configuracion.service import registrar_usuario_service

router = APIRouter(prefix="/acceso", tags=["Acceso y Configuración"])

@router.post("/registrar-cliente", response_model=UsuarioResponse)
def registrar_cliente(usuario: UsuarioCreate, db: Session = Depends(get_db)):
    return registrar_usuario_service(db, usuario)

from app.schemas.vehiculo import VehiculoCreate, VehiculoResponse
from app.packages.acceso_configuracion.service import registrar_vehiculo_service

@router.post("/registrar-vehiculo", response_model=VehiculoResponse)
def registrar_vehiculo(vehiculo: VehiculoCreate, db: Session = Depends(get_db)):
    return registrar_vehiculo_service(db, vehiculo)

from app.schemas.usuario import UsuarioLogin
from app.packages.acceso_configuracion.service import login_usuario_service

@router.post("/login", response_model=UsuarioResponse)
def login(datos: UsuarioLogin, db: Session = Depends(get_db)):
    return login_usuario_service(db, datos)