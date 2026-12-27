# DC01 · Antes de instalar AD DS

[Evidencia manual de R02](../fases/03-windows-server/evidencias/P09.md) · [Plan de red](../docs/red.md)

**No usados para R02.** La preparación y la verificación se hicieron manualmente. Estos scripts ilustran el proceso inicial en una máquina nueva. No ejecutar sobre el controlador de dominio ya promovido.

## 1. Anfitrión Windows con VirtualBox

Dentro de DC01 verificar `slmgr /xpr`, completar actualizaciones y apagar desde Windows. Comprobar espacio en el SSD y que no exista ya una instantánea llamada DC01-00-Sistema-Base. En el **equipo físico**, desde la carpeta scripts:

```powershell
.\01-aislar-dc01.ps1
.\01-aislar-dc01.ps1 -Aplicar
```

[El primer script](01-aislar-dc01.ps1) exige DC01 apagado y solo el adaptador 1 en NAT. Con -Aplicar crea la instantánea, verifica su nombre antes de sustituir NAT y comprueba la red interna. Si se detiene, revisar el árbol de instantáneas y el adaptador antes de repetir. Alternativa manual en VirtualBox: Instantáneas → Tomar, después Red → Adaptador 1 → Red interna → TERRETA-LAB, cable conectado. Deshabilitar los demás adaptadores. Guardar capturas del nombre de la instantánea y del adaptador.

## 2. Dentro de DC01

Arrancar desde VirtualBox. Verificar que la única interfaz de la VM está en TERRETA-LAB y que la .10 está libre. En PowerShell elevado dentro del servidor, desde la carpeta que contiene [el segundo script](02-inventario-dc01.ps1):

```powershell
.\02-inventario-dc01.ps1 -Aplicar -RedInternaConfirmada
```

Sin parámetros solo guarda el inventario y la configuración previa. El CSV incluye roles y características instaladas aunque no haya roles de servidor. Con ambos parámetros también configura 10.10.20.10/24, restablece los DNS de la interfaz y comprueba que no hay puerta de enlace. La VM no puede verificar el nombre de la red de VirtualBox. El DNS local se configura con el servicio DNS. No se instala ningún rol.

Guardar `roles-antes.csv` y `red-interna.txt` de la carpeta fechada en `C:\Terreta\Evidencias`. Revisar antes de publicar y omitir rutas personales, MAC y DNS externos. Omitir también cuentas personales y nombres de sesión. El CSV solo corresponde al procedimiento automatizado alternativo.

## Recuperación

Antes de la promoción, copiar las evidencias fuera de la VM y apagarla. Si hay que deshacer el cambio, preservar cualquier trabajo posterior y restaurar la instantánea base desde VirtualBox. Comprobar NAT y DHCP de nuevo. La instantánea comparte disco con la VM y no protege ante la pérdida del SSD.
