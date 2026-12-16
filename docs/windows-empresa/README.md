# AndresSpeech 1.0.1: expediente para piloto en Windows

Preparado: 16 de diciembre de 2026. Alcance: un computador de trabajo del solicitante en Falabella. Estado: documentación preparada para evaluación de TI; instalación corporativa pendiente. Repositorio público de distribución: [andressoftlab/AndresSpeech](https://github.com/andressoftlab/AndresSpeech). Consultar Releases para los archivos vigentes. No representa aprobación de Falabella.

El objetivo es dictar texto en español mediante procesamiento local y pegarlo en una aplicación autorizada. Primero se propone una prueba con texto ficticio. No se han verificado las políticas internas de Falabella ni se ha intervenido el equipo corporativo.

## Documentos

1. [Solicitud editable para TI](01-SOLICITUD-TI.md).
2. [Ficha técnica, seguridad y privacidad](02-FICHA-SEGURIDAD.md).
3. [Instalación, uso y retiro](03-INSTALACION-Y-RETIRO.md).
4. [Checklist y acta de piloto](04-CHECKLIST-PILOTO.md).
5. [Plan de distribución en GitHub](05-PUBLICACION-GITHUB.md).
6. [Notas públicas de versión](06-NOTAS-VERSION.md).
7. `Verificar-Instalador.ps1`: comprueba tamaño, SHA-256 y estado de firma sin instalar ni cambiar políticas.
8. `EVIDENCIA-LOCAL.json`: resultados obtenidos al preparar el expediente; no es un análisis antivirus.
9. `anexos/`: aviso del instalador, licencias disponibles, inventario de dependencias y registros anteriores de compilación y validación.

## Todo lo necesario para solicitar la instalación

| Elemento                                          | Situación                                                          |
| ------------------------------------------------- | ------------------------------------------------------------------ |
| Instalador Windows x64 1.0.1                      | Disponible en `artifacts/AndresSpeech-1.0.1-Setup-x64.exe`         |
| Integridad del instalador                         | Hash y tamaño comprobados localmente; ver evidencia                |
| Avisos y licencias de terceros                    | Anexados; revisión de redistribución por responsable pendiente     |
| Solicitante, área, caso de uso y activo           | Completar en la solicitud                                          |
| Responsable de TI y canal de soporte              | Por definir                                                        |
| Windows, CPU, RAM, espacio y micrófono del PC     | Por comprobar en el equipo de destino                              |
| Evaluación antivirus/EDR y controles de ejecución | Pendiente de TI                                                    |
| Decisión sobre EXE sin firma                      | Pendiente de TI; si exige firma, falta generar una entrega firmada |
| Privacidad, historial, portapapeles y conexiones  | Documentados; condiciones de uso por aprobar                       |
| Prueba de instalación y retiro en destino         | Pendiente; plan y acta incluidos                                   |
| Responsable de actualizar aplicación y WebView2   | Por definir antes de uso sostenido                                 |
| Descarga GitHub o repositorio interno             | Preparación documentada; sin publicación realizada                 |

Los pendientes de TI no pueden completarse desde este repositorio. No se requiere Rust, Bun, Visual Studio ni descargar modelos para usar el instalador existente. No se entrega MSI ni gestión centralizada de políticas.

## Paquete para compartir

`artifacts/AndresSpeech-1.0.1-Documentacion-TI.zip` contiene este expediente y los anexos; el EXE se entrega por separado, para evitar duplicar una descarga de 1,77 GB. La solicitud y el acta pueden contener datos internos una vez diligenciadas: compartirlas solo por los canales corporativos autorizados.

El hash verifica integridad respecto del valor esperado; no acredita autoría ni ausencia de malware. Es preferible que TI conserve el hash recibido por un canal independiente de la descarga.
