from sqlalchemy import Column, Integer, String
from app.core.database import Base

class TipoServicio(Base):
    __tablename__ = "tipo_servicio"

    id = Column(Integer, primary_key=True, index=True)
    nombre = Column(String(100), nullable=False, unique=True)