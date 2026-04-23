from sqlalchemy import Column, Integer, Text, DateTime, ForeignKey
from app.core.database import Base

class Evidencia(Base):
    __tablename__ = "evidencia"

    id = Column(Integer, primary_key=True, index=True)
    fecha_hora = Column(DateTime, nullable=False)
    url_archivo = Column(Text, nullable=False)
    transcripcion = Column(Text, nullable=True)
    id_solicitud = Column(Integer, ForeignKey("solicitud_emergencia.id"), nullable=False)
    id_tipo = Column(Integer, ForeignKey("tipo_evidencia.id"), nullable=False)