from sqlalchemy import Column, Integer, String
from app.core.database import Base

class TipoNotificacion(Base):
    __tablename__ = "tipo_notificacion"

    id = Column(Integer, primary_key=True, index=True)
    nombre = Column(String(120), nullable=False, unique=True)