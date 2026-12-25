# Reporte Técnico (Entorno Simulado) — soporte-windows-02

## 1. Título del Incidente
* **Ticket:** #002
* **Prioridad:** Alta
* **Asunto:** Fallo en el servicio de impresión (Cola de impresión detenida / trabajos bloqueados).

## 2. Escenario
El equipo de soporte técnico recibe un mensaje urgente del área de Facturación:

> *"Buenos días Ángel, necesitamos ayuda urgente. Estamos cerrando la facturación del día y nadie puede imprimir en este equipo. Mandamos a imprimir, el sistema se queda cargando y no sale ninguna hoja."*

## 3. Overview
Para simular este caso usamos una máquina virtual con Windows 11 en VirtualBox (`PC-CORPORATIVA 1`). Se detuvo de forma controlada el servicio **`Spooler` (Cola de impresión)** para reproducir el problema y aplicar un flujo ordenado: pedir permiso, revisar, limpiar, reiniciar y verificar.

## 4. Metodología de Diagnóstico y Remediación

### 4.1. Acceso remoto con autorización
Primero pedí autorización por **Asistencia rápida** (`Ctrl + Win + Q`) para conectarme y que el usuario vea en tiempo real lo que se hace en el equipo.

![Autorización de Asistencia rápida](capturas/01-asistencia-rapida-autorizacion.png)

### 4.2. Revisión y limpieza de la carpeta PRINTERS
Entré a `C:\Windows\System32\spool\PRINTERS` para revisar si había trabajos trabados o archivos corruptos y confirmé que la carpeta quedó vacía (`0 elementos`).

![Carpeta PRINTERS limpia](capturas/02-carpeta-printers-limpia.png)

### 4.3. Reinicio del servicio desde CMD
Abrí **CMD como administrador** y ejecuté:
* `net stop spooler`: para confirmar si el servicio seguía detenido (`NET HELPMSG 3521`).
* `net start spooler`: para volver a levantar la cola de impresión.

![Reinicio de Spooler en CMD](capturas/03-reinicio-spooler-cmd.png)

## 5. Verificación Final (PowerShell)
Al final, como cierre rápido (y útil si toca revisar varios equipos), corrí un script de solo lectura (`diagnostico.ps1`) usando permiso temporal solo para esa ventana:

powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Desktop\diagnostico.ps1

Con esto confirmé en una sola vista:
* `Spooler` en **`Running`**.
* **`0`** archivos en `PRINTERS`.
* Espacio libre en disco **`C:`** para descartar saturación.

![Verificación final con PowerShell](capturas/04-verificacion-final-ps1.png)



## 6. Conclusiones
En este caso vimos cómo un bloqueo en la cola de impresión deja sin servicio a un área crítica. Primero validé con permiso del usuario, limpié `PRINTERS`, reinicié `Spooler` y cerré con una comprobación rápida en PowerShell. El usuario probó imprimir y quedó funcionando.

Para evitar que se repita, conviene revisar periódicamente el espacio del disco y tener scripts de verificación de solo lectura listos para soporte.

## 7. Seguridad y Privacidad
Esto es un laboratorio en entorno aislado. En soporte real, antes de documentar o consultar apoyo con IA, no se suben contraseñas, usuarios reales, IPs internas ni logs sin anonimizar.
