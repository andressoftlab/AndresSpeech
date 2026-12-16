# Ficha técnica, seguridad y privacidad

## Identidad y procedencia

| Campo                              | Valor                                                                                                          |
| ---------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| Producto / versión                 | AndresSpeech 1.0.1                                                                                             |
| Identificador                      | `com.andressoft.andresspeech`                                                                                  |
| Publicador declarado en instalador | AndresSoft Lab; identidad no acreditada mediante firma digital                                                 |
| Origen                             | Personalización de Handy, Copyright (c) 2025 CJ Pais, MIT                                                      |
| Distribución                       | EXE Inno Setup, Windows x64, por usuario                                                                       |
| Tamaño del EXE                     | 1.773.801.926 bytes, aproximadamente 1,65 GiB                                                                  |
| SHA-256                            | `96d6d564be4a08275e481200b971800b9f4c64fd994f4458c0a3ef07b27c545d`                                             |
| Firma Authenticode                 | `NotSigned`, comprobado localmente el 16/12/2026                                                               |
| Ruta predeterminada                | `%LOCALAPPDATA%\Programs\AndresSpeech`                                                                         |
| Datos de la aplicación             | `Data` junto al ejecutable, mediante marcador portable incluido                                                |
| Motor de reconocimiento            | Whisper Small Q5_1 local, CPU; modelos español/multilingüe e inglés incluidos en el payload observado          |
| Revisión local de texto incluida   | Qwen2.5-1.5B-Instruct Q4_K_M con llama.cpp b12387, según metadatos                                             |
| WebView2 incluido                  | Fixed Version 157.0.4341.46, según metadatos; verificar vigencia de seguridad antes del piloto                 |
| Actualización                      | Actualizador de aplicación deshabilitado en esta distribución; runtime fijo requiere mantenimiento del paquete |

El directorio portable observado ocupa aproximadamente 2,31 GB antes de instalar; no es una medición de una instalación limpia. Reservar provisionalmente 8 GB libres para descarga, extracción temporal y datos. Propuesta de equipo para piloto: Windows 11 x64 actualizado, 8 GB de RAM, CPU x64 y micrófono. RAM y espacio propuestos son margen operativo, no mínimos certificados. Medir rendimiento y consumo en el PC real. Windows 10, ARM64 y escritorios virtuales no están validados por este expediente.

## Flujo y almacenamiento

Micrófono → detección de voz → reconocimiento local → posible revisión local del texto → resultado → portapapeles/pegado en aplicación activa. El texto puede llegar al destino que tenga el foco; probar primero en un editor con datos ficticios. El historial del portapapeles o su sincronización dependen también de Windows y las políticas de la empresa.

La configuración inicial del instalador selecciona CPU, idioma español, sin autoinicio, sin posprocesamiento externo, sin actualizaciones y retención de audio de historial `never`. Estas opciones iniciales se copian solo si no existe configuración: una actualización conserva las preferencias anteriores. Verificarlas en la interfaz tras instalar.

El historial de texto permanece habilitado. Se utiliza una base local `Data\history.db`; pueden existir `Data\recordings`, registros en `Data\logs`, ajustes, cachés y muestras de voz guardadas explícitamente. La opción de no conservar audio de historial no elimina por sí sola muestras guardadas en «Mi voz». No se ha acreditado cifrado propio de esos archivos. TI debe definir retención, permisos, copias de seguridad y protección del disco. No prometer borrado seguro con una simple eliminación de archivos.

La activación por voz es experimental, opcional y apagada de inicio. Si se activa, mantiene el micrófono en uso mientras la aplicación está abierta, incluso en la bandeja. El audio de espera se procesa en memoria; no identifica al hablante y puede activarse con voces del entorno. Mantenerla apagada durante el piloto inicial y usar el atajo o botón manual. La precisión en micrófono y oficina reales está pendiente.

## Red y procesos

El dictado local con modelos incluidos no exige conexión. Eso no acredita ausencia de tráfico de todo el conjunto. La aplicación permite descargar modelos, abrir enlaces y configurar proveedores externos. Los proveedores pueden recibir texto según la función y configuración. No configurar cuentas, claves ni proveedores durante el piloto. Las opciones de usuario no constituyen una política corporativa obligatoria.

El revisor local inicia un servidor llama.cpp en `127.0.0.1` con puerto dinámico. No requiere un puerto entrante de red corporativa; el alcance loopback no equivale a aislamiento frente a otros procesos locales. Validar procesos, puertos y comportamiento con EDR. WebView2 mantiene condiciones propias de Microsoft, incluida la posible recopilación de datos descrita en el aviso. TI debe observar el tráfico y decidir controles; no se solicita una lista amplia de dominios permitidos por defecto.

Para distribuir por GitHub, TI debe permitir el enlace final y sus redirecciones de descarga o copiar el EXE a un repositorio interno aprobado. La descarga desde GitHub no certifica seguridad ni autorización de uso.

## Riesgos y controles propuestos

| Hallazgo                                                      | Acción para el piloto                                                                        |
| ------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| Instalador y aplicación sin firma corporativamente acreditada | TI analiza y decide si admite el hash o exige firma; sin eludir bloqueos                     |
| Runtime WebView2 fijo                                         | Responsable revisa vulnerabilidades y prepara reemplazos; versión vigente no comprobada aquí |
| Historial de texto y muestras persistentes                    | Texto ficticio, sin muestras de voz, definir retención y limpieza                            |
| Pegado en ventana equivocada / errores de reconocimiento      | Revisar foco, nombres, cifras y negaciones antes de usar el texto                            |
| Funciones opcionales externas                                 | No habilitarlas; comprobar tráfico con herramientas de TI                                    |
| Ajustes modificables por usuario                              | No hay configuración corporativa inmutable demostrada                                        |
| Actualizaciones y soporte                                     | Acordar responsable y canal; no existe SLA incluido                                          |
| Binarios preexistentes                                        | Hash verificado; correspondencia reproducible con el código actual no demostrada             |

## Licencias y alcance de la evidencia

Se incluyen los avisos disponibles de Handy/MIT, Whisper, llama.cpp, Qwen, WebView2 y dependencias. `DEPENDENCIAS.json` incluye dependencias de compilación y otras plataformas; no es un SBOM certificado de todos los binarios distribuidos ni un informe de vulnerabilidades. La revisión de permisos de redistribución de Microsoft WebView2, Visual C++ y todos los componentes queda pendiente del responsable de la entrega. No se atribuye a Falabella autoría, patrocinio ni aprobación.

Se recalcularon tamaño/hash y estado Authenticode del EXE. Los registros anteriores informan compilación y pruebas de reconocimiento, pero indican que el instalador 1.0.1 no se instaló en esa validación y que la activación con micrófono real estaba pendiente. No se ejecutó ahora un análisis antivirus, una auditoría legal, una captura de red ni una instalación en un Windows limpio. No hay garantía de ausencia de vulnerabilidades.

Fuentes revisadas el 16/12/2026: código y configuración locales; anexos de versión; [distribución y mantenimiento de WebView2, Microsoft](https://learn.microsoft.com/en-us/microsoft-edge/webview2/concepts/distribution). En Fixed Version, el distribuidor controla el reemplazo del runtime.
