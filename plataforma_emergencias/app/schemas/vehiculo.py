from pydantic import BaseModel
from typing import Optional

class VehiculoBase(BaseModel):
    placa: str
    marca: str
    modelo: str
    anio: Optional[int] = None
    kilometraje: Optional[int] = None
    tipo_combustible: Optional[str] = None
    color: Optional[str] = None

class VehiculoCreate(VehiculoBase):
    id_usuario: int

class VehiculoResponse(VehiculoBase):
    id_usuario: int

    class Config:
        from_attributes = True