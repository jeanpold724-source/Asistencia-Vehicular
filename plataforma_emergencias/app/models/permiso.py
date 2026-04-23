from sqlalchemy import Column, Integer, String
from app.core.database import Base

class Permiso(Base):
    __tablename__ = "permiso"

    id = Column(Integer, primary_key=True, index=True)
    nombre = Column(String(100), nullable=False, unique=True)