# Distribución pública en GitHub

Repositorio público de distribución: [andressoftlab/AndresSpeech](https://github.com/andressoftlab/AndresSpeech). La cuenta propietaria eligió acceso público para permitir la descarga sin invitaciones. Consultar la pestaña Releases para comprobar versiones y archivos disponibles. La carpeta original de desarrollo no tiene metadatos `.git`; no se ha acreditado una correspondencia reproducible entre el binario preexistente y un commit de código fuente.

## Forma de entrega

La entrega se identifica como piloto preliminar para evaluación, sin aprobación corporativa. TI puede preferir copiar el paquete a un canal interno. Este repositorio aloja documentación de distribución; los archivos de código que GitHub genera a partir de él no contienen el código completo de la aplicación ni son instaladores.

El EXE pesa 1.773.801.926 bytes y cabe como asset de Release: GitHub indica que cada archivo debe estar por debajo de 2 GiB. Adjuntar el EXE a una Release, en lugar de incorporarlo al historial Git. Los ZIP automáticos de «Source code» no son instaladores. Fuente: [GitHub, About releases](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases), consultada el 16/12/2026.

## Archivos de una Release propuesta

- `AndresSpeech-1.0.1-Setup-x64.exe`.
- `AndresSpeech-1.0.1-Setup-x64.exe.sha256`.
- `AndresSpeech-1.0.1-Documentacion-TI.zip` y su SHA-256: contiene documentos genéricos con campos vacíos. Si se diligencian con datos internos, generar una copia pública saneada o entregar este ZIP solo a TI.
- `AndresSpeech-1.0.1-INFORMACION-TECNICA.json`.
- `AndresSpeech-1.0.1-VALIDACION.json`, como evidencia histórica, sin confundirla con una validación corporativa actual.
- Avisos/licencias y código fuente revisado de las adaptaciones, o referencia verificable al código correspondiente. La correspondencia exacta entre binario y código aún debe establecerse antes de afirmarla.

Usar [las notas públicas preparadas](06-NOTAS-VERSION.md). Antes de publicar un repositorio o una contribución, revisar las plantillas y requisitos aplicables. No se propone abrir una PR en el proyecto upstream para distribuir esta personalización.

## Checklist de distribución y mantenimiento

1. Cuenta y repositorio confirmados: `andressoftlab/AndresSpeech`, público. Responsable operativo y compromisos de mantenimiento pendientes. No usar nombres o logos que sugieran patrocinio de Falabella.
2. Revisar secretos y datos personales en código, historial, archivos generados y anexos. No subir toda la carpeta de trabajo.
3. Excluir `Data` de pruebas, `history.db`, grabaciones, muestras, logs, claves, `.env`, caches y configuraciones personales. El portable observado contiene un log y configuración de uso: no adjuntar ese directorio tal cual.
4. Revisar licencias y derechos de redistribución de todos los binarios y runtimes. El inventario disponible no sustituye ese paso.
5. Identificar fuente/tag/commit y receta de compilación correspondiente; no presentar un ZIP sin Git como si ya tuviera procedencia verificable por commit. La publicación de documentación no resuelve esta trazabilidad pendiente.
6. Antes del uso corporativo, analizar el paquete y validar instalación y retiro de 1.0.1 en Windows limpio y entorno corporativo. Si se cambia o firma el EXE, recalcular hashes y actualizar toda la evidencia.
7. Definir contacto de seguridad y soporte real; no inventar datos del mantenedor ni compromisos de atención.
8. Crear borrador de Release, revisar archivos y notas, y publicar cuando el responsable confirme la entrega. Guardar URL estable, fecha y hashes en el expediente de TI.

## Datos aún necesarios

Contacto público del mantenedor y compromisos de soporte; decisión de TI sobre el canal; revisión de redistribución y procedencia del binario. Publicar un piloto no resuelve estas evaluaciones ni sustituye autorización de TI.
