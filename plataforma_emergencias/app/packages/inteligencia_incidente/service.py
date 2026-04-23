from sqlalchemy.orm import Session
from fastapi import HTTPException, status

from app.packages.operacion_servicio.repository import (
    obtener_solicitud_por_id,
    obtener_evidencias_por_solicitud,
    actualizar_categoria_prioridad_solicitud
)

def analizar_texto_incidente(texto: str):
    texto_lower = texto.lower()

    # Categoría sugerida
    if "llanta" in texto_lower or "pinchada" in texto_lower or "neumático" in texto_lower:
        id_categoria = 3
        categoria = "Neumáticos y auxilio"
        id_prioridad = 3
        prioridad = "Media (Llantas / Batería)"
    elif "batería" in texto_lower or "bateria" in texto_lower:
        id_categoria = 2
        categoria = "Sistema electrico"
        id_prioridad = 3
        prioridad = "Media (Llantas / Batería)"
    elif "choque" in texto_lower or "accidente" in texto_lower or "golpe" in texto_lower:
        id_categoria = 4
        categoria = "Choque"
        id_prioridad = 1
        prioridad = "Crítica (Accidente con heridos)"
    elif "motor" in texto_lower or "humo" in texto_lower or "sobrecalentamiento" in texto_lower:
        id_categoria = 1
        categoria = "Mecánica general"
        id_prioridad = 2
        prioridad = "Alta (Falla en motor / Humo)"
    elif "grúa" in texto_lower or "grua" in texto_lower or "remolque" in texto_lower:
        id_categoria = 5
        categoria = "Remolque y grua"
        id_prioridad = 2
        prioridad = "Alta (Falla en motor / Humo)"
    else:
        id_categoria = 1
        categoria = "Mecánica general"
        id_prioridad = 4
        prioridad = "Baja (Consulta técnica / Luces)"

    return {
        "id_categoria": id_categoria,
        "categoria_sugerida": categoria,
        "id_prioridad": id_prioridad,
        "prioridad_sugerida": prioridad
    }

def analizar_solicitud_service(db: Session, solicitud_id: int):
    solicitud = obtener_solicitud_por_id(db, solicitud_id)
    if not solicitud:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Solicitud no encontrada"
        )

    evidencias = obtener_evidencias_por_solicitud(db, solicitud_id)

    partes_texto = [solicitud.descripcion]

    for evidencia in evidencias:
        if evidencia.transcripcion:
            partes_texto.append(evidencia.transcripcion)

    texto_completo = " ".join(partes_texto).strip()

    analisis = analizar_texto_incidente(texto_completo)

    resumen = texto_completo
    if len(resumen) > 180:
        resumen = resumen[:180] + "..."

    return {
        "solicitud_id": solicitud.id,
        "categoria_sugerida": analisis["categoria_sugerida"],
        "id_categoria": analisis["id_categoria"],
        "prioridad_sugerida": analisis["prioridad_sugerida"],
        "id_prioridad": analisis["id_prioridad"],
        "resumen": resumen
    }
    
from app.packages.operacion_servicio.repository import (
    obtener_solicitud_por_id,
    obtener_evidencias_por_solicitud,
    actualizar_categoria_prioridad_solicitud
)

def analizar_y_actualizar_solicitud_service(db: Session, solicitud_id: int):
    solicitud = obtener_solicitud_por_id(db, solicitud_id)
    if not solicitud:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Solicitud no encontrada"
        )

    evidencias = obtener_evidencias_por_solicitud(db, solicitud_id)

    partes_texto = [solicitud.descripcion]

    for evidencia in evidencias:
        if evidencia.transcripcion:
            partes_texto.append(evidencia.transcripcion)

    texto_completo = " ".join(partes_texto).strip()

    analisis = analizar_texto_incidente(texto_completo)

    solicitud_actualizada = actualizar_categoria_prioridad_solicitud(
        db,
        solicitud_id,
        analisis["id_categoria"],
        analisis["id_prioridad"]
    )

    resumen = texto_completo
    if len(resumen) > 180:
        resumen = resumen[:180] + "..."

    return {
        "solicitud_id": solicitud_actualizada.id,
        "categoria_sugerida": analisis["categoria_sugerida"],
        "id_categoria": analisis["id_categoria"],
        "prioridad_sugerida": analisis["prioridad_sugerida"],
        "id_prioridad": analisis["id_prioridad"],
        "resumen": resumen
    }
    
def analizar_texto_service(descripcion: str):
    analisis = analizar_texto_incidente(descripcion)

    resumen = descripcion.strip()
    if len(resumen) > 180:
        resumen = resumen[:180] + "..."

    return {
        "solicitud_id": None,
        "categoria_sugerida": analisis["categoria_sugerida"],
        "id_categoria": analisis["id_categoria"],
        "prioridad_sugerida": analisis["prioridad_sugerida"],
        "id_prioridad": analisis["id_prioridad"],
        "resumen": resumen
    }