# Incidencias de Terreta

Los [54 casos de estudio](https://github.com/anths3c/sysadmin-security-lab/blob/main/casos/README.md) son ficticios. Resolverlos primero en papel cuando no exista el entorno y, cuando sea viable, reproducirlos en máquinas de laboratorio propias. Cada caso trabajado tendrá un registro CXX.md usando la [plantilla](../plantillas/incidencia.md). Los incidentes reales del laboratorio se registran por separado.


## INC-001

**Virtualización desactivada en el anfitrión · Resuelta el 23/12/2026**

Antes de crear DC01, `systeminfo` confirmó que el procesador admite virtualización y que estaba deshabilitada en el firmware. Activé **SVM Mode** en la UEFI y reinicié el equipo.

```powershell
Get-CimInstance Win32_Processor | Select-Object VirtualizationFirmwareEnabled
```

El valor pasó de `False` a `True`. Después arrancó [DC01](../fases/03-windows-server/evidencias/P09.md) en VirtualBox. Para recuperar el ajuste previo habría que apagar las máquinas virtuales y desactivar SVM en la UEFI, lo que impediría usar el laboratorio en su configuración actual.
