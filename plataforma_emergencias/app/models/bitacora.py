from sqlalchemy import Column, Integer, String, Text, DateTime, ForeignKey
from app.core.database import Base

class Bitacora(Base):
    __tablename__ = "bitacora"

    id = Column(Integer, primary_key=True, index=True)
    entidad = Column(String(80), nullable=False)
    accion = Column(String(20), nullable=False)
    fecha_hora = Column(DateTime, nullable=False)
    ip = Column(String(50), nullable=True)
    entidad_id = Column(Integer, nullable=False)
    id_usuario = Column(Integer, ForeignKey("usuario.id"), nullable=False)
    descripcion = Column(Text, nullable=True)