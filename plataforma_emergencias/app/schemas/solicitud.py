from pydantic import BaseModel
from datetime import datetime
from decimal import Decimal
from typing import Optional

class SolicitudBase(BaseModel):
    fecha_hora: datetime
    descripcion: str
    ubicacion_latitud: float
    ubicacion_longitud: float
    id_prioridad: int
    id_categoria: int
    id_estado: int
    id_tecnico: Optional[int] = None
    id_usuario: int
    placa_vehiculo: str

class SolicitudCreate(SolicitudBase):
    pass

class SolicitudResponse(SolicitudBase):
    id: int

    class Config:
        from_attributes = True
        
class SolicitudEstadoUpdate(BaseModel):
    id_estado: int
    id_tecnico: Optional[int] = None