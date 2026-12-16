# AndresSpeech para Windows

Dictado de voz con procesamiento local, basado en Handy (Copyright (c) 2025 CJ Pais, MIT). Personalización distribuida por AndresSoft Lab.

## Descargar

[Descargas de Windows 1.0.1 — piloto](https://github.com/andressoftlab/AndresSpeech/releases/tag/v1.0.1-piloto)

En la sección **Assets** de la versión, descarga `AndresSpeech-1.0.1-Setup-x64.exe`. No hace falta una cuenta ni invitación. Los ZIP de «Source code» generados por GitHub no son el instalador ni el código completo de la aplicación.

El instalador pesa aproximadamente 1,77 GB e incluye modelos locales y WebView2. Es un piloto preliminar para Windows x64. **El EXE no tiene firma digital.** En equipos de trabajo, entrega el expediente a TI para su evaluación antes de instalar. No desactives controles corporativos.

SHA-256 del instalador:

```text
96d6d564be4a08275e481200b971800b9f4c64fd994f4458c0a3ef07b27c545d
```

## Manual visual de usuario

Guía en español de 13 páginas, con capturas reales de Windows 1.0.1 y pasos numerados para dictar, revisar, copiar, usar atajos y resolver problemas habituales.

- [Leer o descargar el manual en PDF](https://github.com/andressoftlab/AndresSpeech/releases/download/v1.0.1-piloto/AndresSpeech-1.0.1-Manual-Usuario.pdf)
- [Descargar la versión editable en Word](https://github.com/andressoftlab/AndresSpeech/releases/download/v1.0.1-piloto/AndresSpeech-1.0.1-Manual-Usuario.docx)

## Documentación para TI

- [Expediente y requisitos](docs/windows-empresa/README.md)
- [Solicitud editable](docs/windows-empresa/01-SOLICITUD-TI.md)
- [Seguridad y privacidad](docs/windows-empresa/02-FICHA-SEGURIDAD.md)
- [Instalación y retiro](docs/windows-empresa/03-INSTALACION-Y-RETIRO.md)
- [Pruebas y acta del piloto](docs/windows-empresa/04-CHECKLIST-PILOTO.md)
- [Avisos y licencias disponibles](docs/windows-empresa/anexos)

La Release también ofrece el expediente en ZIP. Completa la solicitud localmente y envíala por el canal de tu empresa; no publiques datos de empleados, equipos o clientes aquí.

## Privacidad y límites

El dictado local funciona con los modelos incluidos sin conexión obligatoria. La aplicación permite funciones externas opcionales. El historial de texto puede permanecer guardado; las muestras de voz guardadas explícitamente también. La desinstalación conserva `Data`. Consulta la ficha antes de usar información confidencial.

La activación por voz es experimental y está apagada al inicio. Revisa siempre nombres, cifras y negaciones del texto reconocido. La actualización automática está deshabilitada en esta entrega; el runtime WebView2 fijo requiere mantenimiento mediante paquetes nuevos.

## Alcance y procedencia

Este es un repositorio de distribución y documentación del paquete preexistente 1.0.1. No contiene el código completo de las adaptaciones ni acredita que el binario se reproduzca desde un commit. La evidencia local confirma hash, tamaño y estado de firma; no constituye análisis antivirus ni aprobación corporativa. Las pruebas pendientes se detallan en el expediente.

Proyecto original: [Handy](https://github.com/cjpais/Handy). Conservamos la atribución y los avisos disponibles de sus componentes. Las licencias de modelos, bibliotecas y Microsoft WebView2 se incluyen en los anexos. No se afirma patrocinio ni aprobación de Falabella u otra organización. La entrega es gratuita y no incluye un SLA de soporte.

Documentación preparada con asistencia de IA y sujeta a revisión de los responsables de TI, seguridad y distribución.
