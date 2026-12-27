# Acceso a contratos · Plan de validación

[Inicio](../README.md) · [Red](red.md) · [Incidente de permisos](../seguridad/README.md)

## Dominio

El bosque de DC01 es `ad.terreta.es` (NetBIOS `TERRETA`). PC01 debe usar 10.10.20.10 para DNS. Desde PC01 comprobar:

```powershell
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.ad.terreta.es
nltest /dsgetdc:ad.terreta.es
```

[PC01 ya está unido al dominio y ubicado en Equipos](../fases/04-active-directory/evidencias/PC01.md). Se comprobó la sesión con `whoami`. Falta ejecutar `Test-ComputerSecureChannel` en PowerShell elevado de PC01.

## Una política y dos perfiles

1. [Verificado en DC01](../fases/04-active-directory/evidencias/P12.md). Jesús Verdejo Rubio (`jesus.verdejo`) pertenece a GG_Recepcion y Marina Sierra Rodríguez (`marina.sierra`) a GG_Administracion.
2. [Anidamiento verificado](../fases/04-active-directory/evidencias/P12.md#anidamiento-y-ámbitos). GG_Recepcion es miembro de DL_Contratos_Lectura. La consulta recursiva devuelve únicamente a Jesús.
3. En PC01 crear una carpeta vacía dedicada `C:\Terreta\ContratosLab` y un contrato ficticio. Revisar la herencia solo en esa carpeta. Conservar control total para SYSTEM y administradores, conceder lectura y ejecución al grupo local de dominio y retirar concesiones amplias que permitan acceso indirecto. Guardar la ACL con `icacls C:\Terreta\ContratosLab`. No usar una denegación explícita para Marina.
4. Vincular GPO_Lab_Recepcion solo a la OU Recepcion. En Configuración de usuario → Preferencias → Configuración de Windows → Accesos directos, crear «Contratos» en el escritorio apuntando a la carpeta. Activar la retirada cuando la directiva deje de aplicarse.

| Sesión nueva en PC01 | Lectura | Crear archivo | Acceso directo y gpresult /scope user /r |
| --- | --- | --- | --- |
| TERRETA\\jesus.verdejo | Permitida | Denegado | Presente, GPO aplicada |
| TERRETA\\marina.sierra | Denegada | Denegado | Ausente, GPO fuera de ámbito |

Probar siempre la ruta directa. El acceso directo facilita la navegación, la ACL decide el acceso. Registrar identidad y resultado por cuenta antes y después del ejercicio. Si hay desviaciones, revisar `whoami /groups` tras un nuevo inicio de sesión. Para revertir, desvincular la GPO y retirar únicamente los objetos de laboratorio creados para la prueba.
