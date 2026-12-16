# Instalación, uso y retiro del piloto

## Antes de instalar

1. Registrar autorización y condiciones de TI en el acta. Revisar ficha, aviso y licencias.
2. Confirmar Windows x64, espacio libre, micrófono y permiso de uso en aplicaciones de escritorio. No cambiar políticas administradas.
3. Obtener el EXE desde el canal acordado. Guardar URL, fecha y hash de referencia en el ticket.
4. Ejecutar `Verificar-Instalador.ps1` desde una consola autorizada, o usar `Get-FileHash` manualmente. El script no instala. No cambiar ExecutionPolicy para ejecutarlo si está bloqueado; TI puede realizar la comprobación por sus medios.
5. TI analiza EXE y componentes con las herramientas corporativas. No subir binarios, transcripciones ni datos corporativos a analizadores públicos sin autorización.
6. Si existe una versión anterior, cerrar desde la bandeja y acordar respaldo de `Data` según la política de la empresa. Las preferencias antiguas se conservan.

```powershell
.\Verificar-Instalador.ps1 -InstallerPath 'C:\ruta\AndresSpeech-1.0.1-Setup-x64.exe'
```

## Instalación interactiva preferida para un usuario

1. Iniciar sesión con el usuario destinatario. Ejecutar el EXE aprobado sin solicitar elevación adicional.
2. Leer el aviso y aceptar solo si corresponde; cancelar si no se acepta. La casilla no sustituye la autorización de TI.
3. Conservar la ruta aprobada; por defecto `%LOCALAPPDATA%\Programs\AndresSpeech`. No usar carpetas compartidas o sincronizadas sin revisión de TI.
4. Finalizar y abrir AndresSpeech. El instalador no inicia la app automáticamente por defecto.
5. Revisar modelo local, CPU, idioma español, autoinicio apagado, proveedores externos apagados y retención de audio «nunca». Mantener activación por voz apagada. No crear muestras en «Mi voz».
6. Verificar historial de texto y acordar con TI si debe limpiarse tras cada prueba o si la política impide continuar. No hay una política central de retención demostrada.
7. Probar botón o atajo configurado (la guía de esta entrega indica Ctrl+Espacio), finalizar dictado y comprobar Escape para cancelar. Verificar posibles conflictos de teclado.
8. Completar el acta con resultados, errores y consumo. No iniciar sesión en servicios externos.

Ante SmartScreen, EDR, AppLocker o WDAC: detener el intento, conservar el mensaje y solicitar evaluación en el ticket. No se prescribe omitir advertencias ni desactivar controles.

## Despliegue silencioso: referencia para TI

No es necesario para este piloto. El instalador define `PrivilegesRequired=lowest`, instalación por usuario y aceptación explícita en modo silencioso. Ejecutar como SYSTEM puede dirigir la instalación al perfil equivocado; no asumir compatibilidad con un despliegue corporativo masivo.

Después de que un administrador autorizado revise el aviso y las licencias, la sintaxis del instalador admite:

```text
AndresSpeech-1.0.1-Setup-x64.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /ACCEPTLICENSE=1 /LOG="C:\ruta-autorizada\AndresSpeech-install.log"
```

Es una referencia no probada ahora, no un comando ejecutado ni una autorización. El directorio del log debe existir y tener permisos. `/ACCEPTLICENSE=1` no produce constancia de aceptación individual ni una firma del usuario. TI debe validar códigos de salida y detección si elige este método. No se incluye MSI.

## Uso durante el piloto

Usar frases ficticias; comprobar la ventana activa antes de pegar y revisar todo el resultado. No dictar datos de clientes, credenciales, medios de pago, conversaciones de terceros ni información de negocio hasta que TI autorice el alcance. Cerrar desde la bandeja al terminar. No activar escucha permanente ni proveedores externos como parte de este piloto.

## Retiro y reversión

1. Cerrar AndresSpeech desde la bandeja y verificar con TI que no quedan procesos de la aplicación, revisor local o WebView2 asociados a esa ruta. No terminar procesos WebView2 de otras aplicaciones.
2. Desinstalar desde Configuración de Windows → Aplicaciones → AndresSpeech, con el mismo usuario. Registrar el resultado.
3. El instalador conserva `Data` por diseño, incluidos modelos, historial, ajustes y posiblemente muestras. Revisar con TI la carpeta real usada. Una ruta personalizada puede ser distinta de la predeterminada.
4. Tras acordar retención o respaldo, TI elimina los datos residuales conforme a su procedimiento. No se entrega una orden de borrado automático. Revisar también descargas, logs de instalación y copias aprobadas. El portapapeles y sus historiales requieren revisión independiente.
5. Si se vuelve a una versión anterior, usar solo un paquete previamente aprobado y un respaldo compatible revisado por TI. No asumir compatibilidad de la base de datos entre versiones.
6. Cerrar el ticket con el resultado; no borrar evidencias que TI deba conservar.
