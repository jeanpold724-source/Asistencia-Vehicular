from sqlalchemy import Column, Integer, String, Boolean, Date, ForeignKey, Numeric
from app.core.database import Base

class Taller(Base):
    __tablename__ = "taller"

    id = Column(Integer, primary_key=True, index=True)
    nombre = Column(String(120), nullable=False)
    direccion = Column(String(200), nullable=True)
    telefono = Column(String(20), nullable=True)
    capacidad_vehiculos = Column(Integer, nullable=True)
    fecha_registro = Column(Date, nullable=True)
    latitud = Column(Numeric(10, 6), nullable=True)
    longitud = Column(Numeric(10, 6), nullable=True)
    radio_cobertura = Column(Integer, nullable=True)
    activo = Column(Boolean, nullable=False, default=True)
    id_usuario = Column(Integer, ForeignKey("usuario.id"), nullable=False, unique=True)