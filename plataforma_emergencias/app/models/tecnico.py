from sqlalchemy import Column, Integer, String, Boolean, Numeric, ForeignKey
from app.core.database import Base

class Tecnico(Base):
    __tablename__ = "tecnico"

    id = Column(Integer, primary_key=True, index=True)
    especialidad = Column(String(100), nullable=False)
    disponibilidad = Column(Boolean, nullable=False, default=True)
    latitud_actual = Column(Numeric(10, 6), nullable=True)
    longitud_actual = Column(Numeric(10, 6), nullable=True)
    id_taller = Column(Integer, ForeignKey("taller.id"), nullable=False)