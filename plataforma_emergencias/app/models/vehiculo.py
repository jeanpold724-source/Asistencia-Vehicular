from sqlalchemy import Column, String, Integer, ForeignKey
from app.core.database import Base

class Vehiculo(Base):
    __tablename__ = "vehiculo"

    placa = Column(String(20), primary_key=True, index=True)
    marca = Column(String(60), nullable=False)
    modelo = Column(String(60), nullable=False)
    anio = Column(Integer, nullable=True)
    kilometraje = Column(Integer, nullable=True)
    tipo_combustible = Column(String(40), nullable=True)
    color = Column(String(30), nullable=True)
    id_usuario = Column(Integer, ForeignKey("usuario.id"), nullable=False)