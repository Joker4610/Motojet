# MOTOJET — contrato API v1 (borrador)

Base path: /functions/v1

## POST /evaluate
Autenticación: obligatoria.

Entrada:
- configuration_id: UUID
- operating_conditions: objeto con temperatura, altitud/presión si se conoce, combustible y condiciones de prueba.
- symptoms: lista estructurada con apertura de acelerador, carga, rpm aproximadas, comportamiento y duración.
- measurements: lista de mediciones con tipo, valor, unidad, instrumento y momento.
- user_notes: texto opcional.

Salida:
- evaluation_id
- status: supported | incomplete | unsupported | safety_block
- diagnosis: rich | lean | plausible_normal | other_fault_possible | inconclusive
- confidence: high | medium | low | inconclusive
- confidence_reasons: lista de razones
- findings: observaciones y datos que las respaldan
- recommendations: acciones seguras y ordenadas, o ninguna si faltan datos
- warnings: riesgos y condiciones de parada
- sources: referencias con identificador, versión y sección
- engine_version, knowledge_version, prompt_version

Reglas:
- No se permite devolver un número de chiclé si no hay una referencia documentada aplicable o un procedimiento de prueba seguro que lo justifique.
- No convertir síntomas aislados en diagnóstico de riqueza/pobreza.
- No recomendar pruebas prolongadas a plena carga ante sospecha de mezcla pobre, detonación o sobretemperatura.
- El campo confidence es calculado por reglas del backend, no por autovaloración del modelo.

## POST /analyze-spark-plug
Autenticación: obligatoria.
Entrada: configuration_id, image upload, optional context (tipo de bujía, combustible, uso previo y condiciones).
Salida:
- image_quality: acceptable | retake
- visible_features: lista de rasgos observables, sin interpretación no sustentada
- possible_indicators: lista con limitaciones
- confidence: high | medium | low | inconclusive
- limitations: lista
- linked_evaluation_id: opcional

Reglas:
- Si imagen borrosa, sobreexpuesta, oscura o bujía parcialmente oculta: retake.
- No estimar AFR a partir de la imagen.
- No dar una medida de chiclé directamente desde la foto.
- Distinguir observación visual de inferencia.

## GET /configurations
Devuelve configuraciones del usuario autenticado.

## POST /configurations
Crea una configuración; componentes no catalogados pueden registrarse como custom.

## GET /evaluations/{id}
Devuelve evaluación, fuentes, versiones y evidencias.

## Versionado
Las respuestas incluyen versiones del motor, conocimiento y prompt. Los cambios incompatibles requieren /v2.
