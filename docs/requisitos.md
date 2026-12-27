# Aceptación de la v1

[Estado](../progreso.md) · [Encargo](encargo.md)

Para cerrar la v1 se requiere evidencia de **todas** las filas. Los códigos originales se mantienen para conservar la trazabilidad.

**3 de 12 cerrados** · R02, R03 y R05. Cuatro parciales (R04, R06, R08 y R14). R07, R11, R13, R15 y R16 esperan pruebas.

La prioridad es demostrar el caso completo. R06 (permisos NTFS) → R07 (GPO) → R11 (alerta, investigación y recuperación) → R16 (vídeo). R13 queda al final, después de las validaciones técnicas.

| ID | Resultado exigido | Estado |
| --- | --- | --- |
| R02 | DC01 con instantánea, NAT retirado, TERRETA-LAB, 10.10.20.10/24 e inventario previo a la promoción | [Verificado](../fases/03-windows-server/evidencias/P09.md) |
| R03 | Dominio ad.terreta.es y descubrimiento de DC01 por DNS SRV | [Verificado en DC01](../fases/04-active-directory/evidencias/P13.md) |
| R04 | PC01 unido al dominio, inicio de sesión y canal seguro verificado | [Unión y sesión verificadas](../fases/04-active-directory/evidencias/PC01.md). Falta Test-ComputerSecureChannel |
| R05 | Concesión DHCP entre segmentos con reserva, puerta de enlace y DNS | [Verificado](../fases/04-active-directory/evidencias/P14.md) |
| R06 | Usuarios y grupos, Jesús lee sin modificar y Marina queda fuera de ContratosLab en PC01 | [Usuarios y grupos verificados](../fases/04-active-directory/evidencias/P12.md). Falta probar permisos |
| R07 | GPO de recepción comprobada por usuario con gpresult y acceso directo | Pendiente |
| R08 | Cuatro redes internas con flujos permitidos y denegados, más simulación de VLAN y troncal en Packet Tracer | [FW01 instalado y filtrado inicial activo](red.md#filtrado-inicial-de-fw01). Faltan pruebas y simulación |
| R11 | MON01 propio, dos agentes, regla probada con control negativo y un incidente investigado hasta la recuperación | [Preparación](../seguridad/README.md) |
| R14 | Salida centralizada y aislamiento de la LAN doméstica | Solo [salida desde FW01](red.md#salida-de-fw01) comprobada |
| R15 | Evaluar el triaje local de solo lectura y documentar límites | [Diseño](arquitectura.md#triaje-asistido-previsto) |
| R16 | Mostrar la detección y recuperación en un vídeo breve | [Guion](demo.md) · Grabación pendiente |
| R13 | Panel con marca, nombre y favicon de Terreta e informe PDF revisado | [Última tarea](../seguridad/README.md#presentación-final) |

## Ampliaciones

R01 inventario completo del puesto, R09 continuidad entre sedes, R10 restauración cronometrada y R12 identidad en la nube quedan fuera del cierre inicial. También FS01 con SMB, DC02 y etiquetas de VLAN dentro de VirtualBox.

[Plantilla para registrar resultados](../plantillas/registro-v1.md). Cada registro identifica fecha, equipo, motivo, procedimiento, prueba y limitaciones. Los datos simulados y los resultados esperados se distinguen de las observaciones. Omitir cuentas personales, claves, tokens y direcciones del anfitrión.
