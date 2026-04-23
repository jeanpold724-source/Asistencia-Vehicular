from pydantic import BaseModel

class AnalisisTextoRequest(BaseModel):
    descripcion: str

class AnalisisSolicitudResponse(BaseModel):
    solicitud_id: int | None = None
    categoria_sugerida: str
    id_categoria: int
    prioridad_sugerida: str
    id_prioridad: int
    resumen: str