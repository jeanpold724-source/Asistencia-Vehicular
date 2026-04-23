from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Numeric
from app.core.database import Base

class Pago(Base):
    __tablename__ = "pago"

    id = Column(Integer, primary_key=True, index=True)
    fecha_hora = Column(DateTime, nullable=False)
    monto_total = Column(Numeric(10, 2), nullable=False)
    comision = Column(Numeric(10, 2), nullable=False)
    monto_taller = Column(Numeric(10, 2), nullable=False)
    metodo = Column(String(30), nullable=False)
    estado = Column(String(30), nullable=False)
    transaccion_id = Column(String(60), nullable=True)
    id_solicitud = Column(Integer, ForeignKey("solicitud_emergencia.id"), nullable=False, unique=True)