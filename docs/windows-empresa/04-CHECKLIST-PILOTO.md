# Checklist y acta del piloto

Estado inicial: pendiente de ejecución en el PC corporativo. Una casilla sin marcar no representa una prueba aprobada. Registrar solo resultados observados.

## Preparación

- [ ] Solicitante, activo, Windows, CPU, RAM y espacio registrados.
- [ ] Responsable TI, ticket, duración y aplicaciones autorizadas definidos.
- [ ] Hash de referencia obtenido por canal confiable y coincidente.
- [ ] Análisis antivirus/EDR del paquete documentado: herramienta, fecha y resultado.
- [ ] Decisión sobre EXE sin firma documentada; no se han omitido controles.
- [ ] Licencias, privacidad, soporte y mantenimiento revisados por los responsables.
- [ ] Revisión de seguridad del WebView2 fijo y componentes registrada.
- [ ] Retención, respaldo, portapapeles y retiro acordados.

## Pruebas con texto ficticio

| Prueba                             | Criterio propuesto                                                          | Resultado / evidencia |
| ---------------------------------- | --------------------------------------------------------------------------- | --------------------- |
| Instalación en perfil destinatario | Instala en ruta autorizada y registra desinstalación                        | PENDIENTE             |
| Inicio y datos                     | Abre; escribe datos en la ruta esperada; sin permisos adicionales           | PENDIENTE             |
| Configuración inicial              | CPU, español, sin externos, sin autoinicio ni activación por voz            | PENDIENTE             |
| Micrófono y cancelación            | Captura manual y Escape funcionan con dispositivo corporativo               | PENDIENTE             |
| Dictado básico                     | Tres frases ficticias en editor aprobado; errores registrados               | PENDIENTE             |
| Números y negaciones               | Revisar «No confirmar el pedido 12345»; registrar errores antes de corregir | PENDIENTE             |
| Foco y portapapeles                | Pega solo en destino esperado; política de portapapeles revisada            | PENDIENTE             |
| Dictado sin salida a internet      | Con control aplicado por TI, reconoce con modelo incluido                   | PENDIENTE             |
| Red y procesos                     | TI observa destinos, proceso local y loopback; sin salidas no autorizadas   | PENDIENTE             |
| Retención                          | Revisar historial, grabaciones, muestras y logs tras las pruebas            | PENDIENTE             |
| Rendimiento                        | Registrar CPU, RAM, batería y tiempo de transcripción; usuario/TI aceptan   | PENDIENTE             |
| Cierre                             | Cierra desde bandeja y libera micrófono/procesos asociados                  | PENDIENTE             |
| Reinicio                           | No inicia automáticamente cuando autoinicio está apagado                    | PENDIENTE             |
| Retiro                             | Desinstala; revisión y tratamiento de Data residual documentados            | PENDIENTE             |

No probar la activación experimental como condición para aprobar el dictado manual. Si TI permite evaluarla, abrir una prueba separada con participantes informados y sin conversaciones reales.

## Acta de decisión

| Campo                                      | Registro                                                |
| ------------------------------------------ | ------------------------------------------------------- |
| Versión / SHA-256 / URL de origen          | PENDIENTE                                               |
| Ticket / activo / usuario autorizado       | PENDIENTE                                               |
| Fechas y ejecutor de pruebas               | PENDIENTE                                               |
| Resultado                                  | PENDIENTE: aprobado condicionado / rechazado / retirado |
| Condiciones y tipos de datos permitidos    | PENDIENTE                                               |
| Hallazgos e incidentes                     | PENDIENTE                                               |
| Responsable y frecuencia de mantenimiento  | PENDIENTE                                               |
| Canal de soporte                           | PENDIENTE                                               |
| Aprobador TI y fecha                       | PENDIENTE                                               |
| Revisión de Seguridad/Privacidad si aplica | PENDIENTE                                               |
| Fecha de revisión o fin del piloto         | PENDIENTE                                               |

Detener el piloto ante un bloqueo corporativo, pegado de información en destino indebido, tráfico no autorizado o consumo que afecte el trabajo. Registrar el caso por el canal interno acordado; no adjuntar información sensible a un repositorio público.
