from sqlalchemy import Column, Integer, String
from app.core.database import Base

class EstadoIncidente(Base):
    __tablename__ = "estado_incidente"

    id = Column(Integer, primary_key=True, index=True)
    nombre = Column(String(120), nullable=False, unique=True)