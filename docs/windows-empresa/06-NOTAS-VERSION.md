# AndresSpeech 1.0.1 para Windows x64 — piloto

Aplicación de dictado local basada en Handy (Copyright (c) 2025 CJ Pais, MIT), personalizada como AndresSpeech. Entrega gratuita, con modelos y runtimes incluidos. Los componentes de terceros conservan sus propias licencias.

## Descarga e instalación

Descargar `AndresSpeech-1.0.1-Setup-x64.exe` desde los assets de esta Release cuando esté publicada. Los archivos «Source code» de GitHub no instalan la aplicación. Verificar SHA-256 antes de ejecutar:

```text
96d6d564be4a08275e481200b971800b9f4c64fd994f4458c0a3ef07b27c545d
```

El EXE no tiene firma digital. La instalación en un equipo de trabajo depende de la autorización de TI. Ante bloqueos, solicitar revisión del paquete mediante el canal corporativo.

## Contenido y límites

Incluye dictado con Whisper en CPU, revisión local con Qwen/llama.cpp, WebView2 fijo y una función experimental de activación por frase que viene apagada. Instala por usuario; no requiere herramientas de desarrollo. Objetivo del piloto: Windows 11 x64; rendimiento y compatibilidad deben comprobarse en el equipo de destino.

El dictado local no exige internet con los modelos incluidos. Existen funciones opcionales de red; el paquete no constituye un aislamiento de red. Se conserva historial de texto, y las muestras de voz guardadas explícitamente pueden persistir. La desinstalación conserva `Data`; consultar la guía de retiro.

Revisar nombres, cifras y negaciones del texto reconocido. La activación experimental no identifica al hablante ni tiene validación completa en oficina real. No se incluye un SLA de soporte ni se afirma aprobación de ninguna empresa. WebView2 fijo y la aplicación requieren mantenimiento mediante nuevas entregas revisadas.

La documentación adjunta distingue comprobaciones locales de pruebas pendientes de instalación, seguridad y uso corporativo. Esta entrega no es una certificación de seguridad.
