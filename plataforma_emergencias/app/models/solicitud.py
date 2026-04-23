from sqlalchemy import Column, Integer, String, Text, ForeignKey, Numeric, DateTime
from app.core.database import Base

class SolicitudEmergencia(Base):
    __tablename__ = "solicitud_emergencia"

    id = Column(Integer, primary_key=True, index=True)
    fecha_hora = Column(DateTime, nullable=False)
    descripcion = Column(Text, nullable=False)
    ubicacion_latitud = Column(Numeric(10, 6), nullable=False)
    ubicacion_longitud = Column(Numeric(10, 6), nullable=False)
    id_prioridad = Column(Integer, ForeignKey("prioridad.id"), nullable=False)
    id_categoria = Column(Integer, ForeignKey("categoria.id"), nullable=False)
    id_estado = Column(Integer, ForeignKey("estado_incidente.id"), nullable=False)
    id_tecnico = Column(Integer, ForeignKey("tecnico.id"), nullable=True)
    id_usuario = Column(Integer, ForeignKey("usuario.id"), nullable=False)
    placa_vehiculo = Column(String(20), ForeignKey("vehiculo.placa"), nullable=False)