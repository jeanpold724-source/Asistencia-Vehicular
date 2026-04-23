from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class EvidenciaCreate(BaseModel):
    fecha_hora: datetime
    url_archivo: str
    transcripcion: Optional[str] = None
    id_solicitud: int
    id_tipo: int

class EvidenciaResponse(EvidenciaCreate):
    id: int

    class Config:
        from_attributes = True