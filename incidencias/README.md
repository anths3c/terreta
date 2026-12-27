# Incidencias de Terreta

Los [54 casos de estudio](https://github.com/anths3c/sysadmin-security-lab/blob/main/casos/README.md) son ficticios. Resolverlos primero en papel cuando no exista el entorno y, cuando sea viable, reproducirlos en máquinas de laboratorio propias. Cada caso trabajado tendrá un registro CXX.md usando la [plantilla](../plantillas/incidencia.md). Los incidentes reales del laboratorio se registran por separado.


## INC-001

**Virtualización desactivada en el anfitrión · Resuelta el 23/12/2026**

Antes de crear DC01, `systeminfo` confirmó que el procesador admite virtualización y que estaba deshabilitada en el firmware. Activé **SVM Mode** en la UEFI y reinicié el equipo.

```powershell
Get-CimInstance Win32_Processor | Select-Object VirtualizationFirmwareEnabled
```

El valor pasó de `False` a `True`. Después arrancó [DC01](../fases/03-windows-server/evidencias/P09.md) en VirtualBox. Para recuperar el ajuste previo habría que apagar las máquinas virtuales y desactivar SVM en la UEFI, lo que impediría usar el laboratorio en su configuración actual.

## INC-002

**DC01 · Evento 1801 y arranque heredado · 26/12/2026**

**Qué hice** · Investigué el aviso de certificados pendientes durante el diagnóstico del controlador.  
**Resultado** · Secure Boot quedó activo y Windows mostró `UEFICA2023Status = Updated`.  
**Qué falta** · Repetir la prueba SystemLog fuera de la ventana de los últimos errores.

### Lección aprendida

Para una VM nueva de Windows Server que vaya a usar arranque seguro, conviene configurar UEFI y Secure Boot antes de instalar el sistema. Así se evita tener que convertir después un disco de arranque preparado para BIOS heredada. La actualización de certificados se comprueba por separado.

El piloto no exigía UEFI. El aviso apareció al revisar el registro del sistema de DC01. Tras comprobar el modo de arranque, preparé una copia de seguridad, validé el disco con MBR2GPT y lo convertí de MBR a GPT. Después cambié el firmware virtual a UEFI, activé Secure Boot y revisé el estado de los certificados tras reiniciar.

[Evento original](../fases/04-active-directory/evidencias/P11.md#evento-1801-en-sistema) · [Copia y validación](../fases/04-active-directory/evidencias/P11.md#copia-y-validación-del-disco-0) · [Conversión](../fases/04-active-directory/evidencias/P11.md#conversión-a-gpt-y-arranque-uefi) · [Comprobaciones finales](../fases/04-active-directory/evidencias/P11.md#secure-boot-y-certificados-actualizados)


## INC-003

**Síntoma** · El agente DHCP de FW01 se reiniciaba con 203/EXEC.  
**Causa** · La ruta del ejecutable en la unidad tenía una errata.  
**Resultado** · La comprobación de sintaxis terminó correctamente y el agente quedó activo.

El 27/12/2026 comparé la ruta del registro con la salida de `command -v dnsmasq`. El fallo se producía antes de leer la configuración del agente.

```bash
systemctl status terreta-dhcp-relay --no-pager -l
sudo journalctl -u terreta-dhcp-relay -n 20 --no-pager
command -v dnsmasq
```

Corregí las rutas en /etc/systemd/system/terreta-dhcp-relay.service.

```ini
ExecStartPre=/usr/sbin/dnsmasq --test -C /etc/dnsmasq-terreta.conf
ExecStart=/usr/sbin/dnsmasq -k -C /etc/dnsmasq-terreta.conf
```

Tras recargar las unidades con `sudo systemctl daemon-reload` y ejecutar `sudo systemctl enable --now terreta-dhcp-relay.service`, comprobé el proceso y después la [concesión desde PC01](../fases/04-active-directory/evidencias/P14.md). El estado activo por sí solo no habría demostrado la entrega de la IP.
