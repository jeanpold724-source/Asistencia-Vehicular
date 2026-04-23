from sqlalchemy import Column, Integer, String
from app.core.database import Base

class Prioridad(Base):
    __tablename__ = "prioridad"

    id = Column(Integer, primary_key=True, index=True)
    nombre = Column(String(120), nullable=False, unique=True)