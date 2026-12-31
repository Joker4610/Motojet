# MOTOJET — arquitectura técnica v1

## Objetivo
Plataforma móvil para diagnóstico y documentación de carburación en motocicletas 2T y 4T, originales y preparadas. La aplicación no debe presentar hipótesis como hechos ni recomendar ajustes inseguros.

## Decisiones
- Cliente: PWA móvil existente (HTML/CSS/JS modular). Mantener compatibilidad con iOS Safari y Android Chrome.
- Backend: Supabase (PostgreSQL, Auth, Storage privado y Edge Functions).
- API: Edge Functions como puerta de entrada; secretos solo en variables del servidor.
- Diagnóstico: motor determinista versionado, separado de la IA.
- IA: proveedor multimodal intercambiable mediante adaptador. Ninguna clave de proveedor en el cliente.
- Documentación: datos técnicos con fuente, ubicación exacta, revisión y nivel de evidencia.
- Modo sin conexión: lectura de datos cacheados y registro local en cola; IA y sincronización requieren conexión.
- Despliegue: GitHub Pages para PWA; Supabase para backend. La rama de arquitectura no modifica producción.

## Flujo de evaluación
1. El cliente envía identificador de configuración, síntomas, condiciones y mediciones.
2. La API autentica al usuario y valida esquema, permisos y límites.
3. El motor de reglas valida completitud, compatibilidad y seguridad.
4. El recuperador documental devuelve solo referencias compatibles y trazables.
5. El motor de diagnóstico genera hallazgos y acciones permitidas.
6. La IA puede resumir, explicar y analizar imágenes; no puede cambiar reglas ni inventar valores de referencia.
7. El backend valida la salida contra un esquema y guarda la evaluación, las fuentes y las versiones usadas.
8. El cliente muestra diagnóstico, incertidumbre, evidencias y próximos pasos.

## Separación de responsabilidades
- Motor determinista: compatibilidad, unidades, límites documentados, reglas de circuito y bloqueos de seguridad.
- Recuperación documental: búsqueda de información técnica indexada con metadatos de aplicabilidad.
- IA multimodal: extracción de observaciones visuales y explicación en lenguaje natural.
- Validación: casos de prueba conocidos, revisión técnica y monitorización de errores.

## Evidencia y confianza
Cada dato técnico debe conservar valor, unidad, aplicabilidad, fuente, sección/página, fecha de revisión y estado. Estados recomendados: fabricante, documentación técnica secundaria, prueba reproducible, experiencia reportada, hipótesis.
La confianza no será un porcentaje generado libremente por el LLM. En v1 se informará como Alta/Media/Baja/No concluyente con razones visibles y reglas explícitas. No se asignará Alta sin coincidencia de configuración, evidencia suficiente y validación concordante.

## Seguridad
- RLS para todos los datos privados de usuario.
- Storage privado con URLs firmadas de corta duración.
- Validación de tipo y tamaño de imagen; eliminar metadatos EXIF cuando sea posible.
- Rate limits, cuotas por usuario y límites de coste.
- Registro de auditoría sin almacenar secretos.
- No exponer Ollama ni puertos privados directamente a Internet.
- No almacenar claves de proveedor en JavaScript, localStorage ni repositorio.

## Compatibilidad y modelo de datos
Las configuraciones deben soportar componentes conocidos y campos adicionales versionados. No inferir valores ausentes. Los componentes se guardan por referencia cuando existen en el catálogo y como texto personalizado cuando no.

## Criterios de aceptación
- Funciona desde Safari iOS y Chrome Android.
- No requiere PC del usuario.
- Sin conexión permite consultar datos guardados; no simula disponibilidad de IA.
- Cada recomendación técnica muestra sus fuentes y limitaciones.
- Una configuración incompleta o no compatible produce «No concluyente».
- Las recomendaciones críticas de seguridad pueden bloquear pruebas a plena carga.
- Las pruebas automatizadas cubren 2T, 4T, serie, preparada, datos incompletos y conflictos de evidencia.

## Fuera de alcance de la primera entrega
- Diagnóstico automático definitivo basado solo en foto de bujía.
- AFR estimado desde color de bujía.
- Recomendaciones universales de chiclé sin referencia aplicable.
- Ejecución local de modelos grandes en el teléfono.
