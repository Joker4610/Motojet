# MOTOJET — MVP 0.1

Aplicación web progresiva (PWA) en español, pensada para iPhone y uso sin suscripción.

## Incluye
- Ficha editable de moto y carburador.
- Asistente de diagnóstico inicial por síntoma y apertura de gas.
- Diario de pruebas con foto de bujía.
- Historial local y exportación/importación JSON.
- Biblioteca técnica y avisos de seguridad.
- Caché offline mediante Service Worker.

## Importante
Esta primera versión NO usa IA para interpretar fotografías. Guarda las fotos en el historial y permite documentarlas. Las reglas son orientación inicial, no una calibración automática ni un sustituto de mediciones AFR/EGT/CHT o documentación del fabricante. No hay valores universales de chiclé.

## Cómo probar
Abre `index.html` en un navegador de escritorio para revisar la interfaz. Para instalar como PWA en iPhone hace falta servir la carpeta desde un sitio HTTPS. No se puede instalar una PWA desde un archivo local.

## Publicación gratuita
Puedes publicar esta carpeta sin coste en GitHub Pages o Cloudflare Pages (plan gratuito sujeto a sus condiciones). No hace falta comprar dominio: utiliza la URL gratuita que te proporcionen. Después, en Safari del iPhone: Compartir → Añadir a pantalla de inicio.

## Privacidad
Los datos se guardan en el almacenamiento local del navegador del dispositivo. No se envían a ningún servidor. Exporta periódicamente el archivo JSON desde la sección Pruebas.
