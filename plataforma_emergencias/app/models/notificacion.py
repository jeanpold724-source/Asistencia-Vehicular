from sqlalchemy import Column, Integer, String, Boolean, Text, DateTime, ForeignKey
from app.core.database import Base

class Notificacion(Base):
    __tablename__ = "notificacion"

    id = Column(Integer, primary_key=True, index=True)
    titulo = Column(String(120), nullable=False)
    mensaje = Column(Text, nullable=False)
    fecha_hora = Column(DateTime, nullable=False)
    leido = Column(Boolean, nullable=False, default=False)
    fcm_token = Column(String(255), nullable=True)
    id_usuario = Column(Integer, ForeignKey("usuario.id"), nullable=False)
    id_tipo = Column(Integer, ForeignKey("tipo_notificacion.id"), nullable=False)