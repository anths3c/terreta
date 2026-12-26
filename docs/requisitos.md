# Aceptación de la v1

[Estado](../progreso.md) · [Encargo](encargo.md)

Para cerrar la v1 se requiere evidencia de **todas** las filas. Los códigos originales se mantienen para conservar la trazabilidad.

| ID | Resultado exigido | Estado |
| --- | --- | --- |
| R02 | DC01 con instantánea, NAT retirado, TERRETA-LAB, 10.10.20.10/24 e inventario previo a la promoción | [Verificado](../fases/03-windows-server/evidencias/P09.md) |
| R03 | Dominio ad.terreta.es y descubrimiento de DC01 por DNS SRV | [Verificado en DC01](../fases/04-active-directory/evidencias/P13.md) |
| R04 | PC01 unido al dominio, inicio de sesión y canal seguro verificado | Pendiente |
| R06 | Usuarios y grupos, Jesús lee sin modificar y Marina queda fuera de ContratosLab en PC01 | [Usuarios y grupos verificados](../fases/04-active-directory/evidencias/P12.md). Falta probar permisos |
| R07 | GPO de recepción comprobada por usuario con gpresult y acceso directo | Pendiente |
| R08 | Cuatro redes internas con flujos permitidos y denegados, más simulación de VLAN y troncal en Packet Tracer | [FW01 instalado y filtrado inicial activo](red.md#filtrado-inicial-de-fw01). Faltan pruebas y simulación |
| R11 | MON01 propio, dos agentes, regla probada con control negativo y un incidente investigado hasta la recuperación | [Preparación](../seguridad/README.md) |
| R13 | Panel con marca, nombre y favicon de Terreta e informe PDF revisado | [Preparación](../seguridad/README.md) |

## Ampliaciones

R01 inventario completo del puesto, R05 DHCP, R09 continuidad entre sedes, R10 restauración cronometrada y R12 identidad en la nube quedan fuera del cierre inicial. También FS01 con SMB, DC02 y etiquetas de VLAN dentro de VirtualBox.

[Plantilla para registrar resultados](../plantillas/registro-v1.md). Cada registro identifica fecha, equipo, motivo, procedimiento, prueba y limitaciones. Los datos simulados y los resultados esperados se distinguen de las observaciones. Omitir cuentas personales, claves, tokens y direcciones del anfitrión.
