# MOTOJET — Beta 0.3

Aplicación web progresiva (PWA) en español para documentar y orientar el diagnóstico de carburación en motocicletas 2T y 4T.

## Funciones disponibles
- Ficha editable de moto, motor, carburador y componentes de admisión/escape.
- Asistente de diagnóstico orientativo según síntoma, apertura de gas, régimen y condiciones ambientales.
- Avisos de seguridad para detonación, sobretemperatura, ralentí colgado y posibles averías ajenas a la carburación.
- Diario de pruebas con configuración, fecha, condiciones, resultado y fotografía de bujía.
- Comparador de dos pruebas guardadas para visualizar diferencias de configuración y resultado.
- Exportación e importación de copia JSON.
- Biblioteca técnica inicial.
- Interfaz móvil y caché offline mediante Service Worker.

## Límites técnicos
El motor de diagnóstico utiliza reglas explícitas; no es un modelo de IA ni sustituye una diagnosis mecánica. No calcula automáticamente el chiclé correcto ni interpreta de forma automática fotografías. Una imagen de bujía aislada no permite determinar con rigor la relación aire/combustible. Las orientaciones no sustituyen documentación del fabricante ni mediciones instrumentales (AFR, EGT, CHT, compresión, presión/caudal de combustible, etc.).

No uses la aplicación para justificar pruebas a plena carga cuando haya detonación, sobretemperatura, sospecha de mezcla pobre, pérdida brusca de potencia o ruidos anormales. Detén la prueba e inspecciona la causa.

## Datos y privacidad
La ficha, el historial y las imágenes se almacenan localmente en el navegador mediante localStorage. No existe actualmente una cuenta ni sincronización en servidor. Exporta periódicamente el archivo JSON y guárdalo fuera del dispositivo. Borrar los datos del navegador puede eliminar el historial. El almacenamiento local del navegador tiene límites; evita guardar fotografías innecesariamente grandes.

## Publicación e instalación
La aplicación se publica como sitio estático en GitHub Pages. En iPhone, abre la URL HTTPS con Safari y usa Compartir → Añadir a pantalla de inicio. Si la PWA conserva una versión antigua, cierra la aplicación y vuelve a abrirla después de que el Service Worker actualice la caché.

## Comercialización
MOTOJET PRO y el precio objetivo de 9,99 € son una propuesta de producto. No hay checkout, cobro ni sistema de licencias activado en esta versión. No se debe aceptar ningún pago hasta completar la identidad legal del vendedor, información precontractual, política de privacidad definitiva, condiciones de venta, desistimiento/reembolsos, soporte y un sistema de licencias seguro del lado servidor.

## Desarrollo
Repositorio: https://github.com/Joker4610/Motojet
