from sqlalchemy import Column, Integer, ForeignKey
from app.core.database import Base

class ServicioTaller(Base):
    __tablename__ = "servicio_taller"

    id_tipo = Column(Integer, ForeignKey("tipo_servicio.id"), primary_key=True)
    id_taller = Column(Integer, ForeignKey("taller.id"), primary_key=True)