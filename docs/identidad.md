# Acceso a contratos · Plan de validación

[Inicio](../README.md) · [Red](red.md) · [Incidente de permisos](../seguridad/README.md)

## Dominio

Una vez cerrado el inventario previo, instalar AD DS y DNS en DC01 y crear el bosque `ad.terreta.test` (NetBIOS `TERRETA`). PC01 debe usar 10.10.20.10 para DNS. Desde PC01 comprobar:

```powershell
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.ad.terreta.test
nltest /dsgetdc:ad.terreta.test
```

Guardar el destino SRV y el controlador localizado. Unir PC01 al dominio, reiniciar y validar con `Test-ComputerSecureChannel` y `whoami` en la sesión de dominio.

## Una política y dos perfiles

1. Crear las OU Recepcion, Administracion y Grupos. Crear ana en Recepcion y leo en Administracion. Ambos son usuarios estándar.
2. En Grupos, incluir ana en el grupo global de seguridad GG_Recepcion y anidar este en el grupo local de dominio DL_Contratos_Lectura. Leo queda fuera.
3. En PC01 crear una carpeta vacía dedicada `C:\Terreta\ContratosLab` y un contrato ficticio. Revisar la herencia solo en esa carpeta. Conservar control total para SYSTEM y administradores, conceder lectura y ejecución al grupo local de dominio y retirar concesiones amplias que permitan acceso indirecto. Guardar la ACL con `icacls C:\Terreta\ContratosLab`. No usar una denegación explícita para Leo.
4. Vincular GPO_Lab_Recepcion solo a la OU Recepcion. En Configuración de usuario → Preferencias → Configuración de Windows → Accesos directos, crear «Contratos» en el escritorio apuntando a la carpeta. Activar la retirada cuando la directiva deje de aplicarse.

| Sesión nueva en PC01 | Lectura | Crear archivo | Acceso directo y gpresult /scope user /r |
| --- | --- | --- | --- |
| TERRETA\\ana | Permitida | Denegado | Presente, GPO aplicada |
| TERRETA\\leo | Denegada | Denegado | Ausente, GPO fuera de ámbito |

Probar siempre la ruta directa. El acceso directo facilita la navegación, la ACL decide el acceso. Registrar identidad y resultado por cuenta antes y después del ejercicio. Si hay desviaciones, revisar `whoami /groups` tras un nuevo inicio de sesión. Para revertir, desvincular la GPO y retirar únicamente los objetos de laboratorio creados para la prueba.
