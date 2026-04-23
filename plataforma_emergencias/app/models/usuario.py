from sqlalchemy import Column, Integer, String, Boolean, ForeignKey
from app.core.database import Base

class Usuario(Base):
    __tablename__ = "usuario"

    id = Column(Integer, primary_key=True, index=True)
    nombre = Column(String(120), nullable=False)
    email = Column(String(120), unique=True, nullable=False)
    password = Column(String(255), nullable=False)
    telefono = Column(String(20), nullable=True)
    token_fcm = Column(String(255), nullable=True)
    activo = Column(Boolean, default=True, nullable=False)
    id_rol = Column(Integer, ForeignKey("rol.id"), nullable=False)