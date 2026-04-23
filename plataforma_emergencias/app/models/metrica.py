from sqlalchemy import Column, Integer, Text, DateTime, ForeignKey
from app.core.database import Base

class Metrica(Base):
    __tablename__ = "metrica"

    id = Column(Integer, primary_key=True, index=True)
    puntuacion = Column(Integer, nullable=True)
    comentario = Column(Text, nullable=True)
    fecha_hora = Column(DateTime, nullable=False)
    id_solicitud = Column(Integer, ForeignKey("solicitud_emergencia.id"), nullable=False, unique=True)