# Terreta · Infraestructura de una tienda piloto

**El bosque y el dominio raíz de Terreta están creados.** Las [consultas de Active Directory en DC01](fases/04-active-directory/evidencias/P11.md) confirman un único dominio, `ad.terreta.es`, con nombre corto `TERRETA`. El dominio y el bosque tienen nivel funcional 2025. [El DNS interno anuncia DC01 para LDAP por TCP 389](fases/04-active-directory/evidencias/P13.md) y devuelve 10.10.20.10 como dirección adicional. [La consulta inversa de esa IP devuelve dc01.ad.terreta.es](fases/04-active-directory/evidencias/P13.md#consulta-inversa-desde-dc01) desde el propio servidor. [DCDiag confirmó la lectura de SYSVOL y NETLOGON](fases/04-active-directory/evidencias/P11.md#lectura-de-sysvol-y-netlogon) desde DC01.

![Dominio y bosque verificados en PowerShell](fases/04-active-directory/evidencias/05-dc01-dominio-bosque.webp)

[Instalación y pruebas](fases/03-windows-server/evidencias/P09.md) · [Incidencia de virtualización resuelta](incidencias/README.md) · [Estado de la v1](progreso.md)

## Qué debe demostrar la v1

En Terreta, un supermercado valenciano ficticio, Ana necesita consultar contratos desde recepción. Leo, de otro departamento, debe quedar fuera. El piloto termina cuando ambos resultados se pueden reproducir y el equipo de IT ha investigado una desviación de permisos con su propio Wazuh.

| Entrega | Estado | Prueba decisiva |
| --- | --- | --- |
| [DC01 y red](fases/03-windows-server/evidencias/P09.md) | Verificado | Instantánea, aislamiento, IP fija e inventario previo a AD DS |
| [Dominio y DNS](docs/identidad.md) | En curso | PC01 encuentra DC01 por DNS e inicia sesión en el dominio |
| [Permisos y GPO](docs/identidad.md) | Pendiente | Ana lee sin modificar, Leo recibe acceso denegado y la GPO se aplica solo a recepción |
| [Segmentación](docs/red.md) | Diseño | Cuatro redes internas y una simulación 802.1Q independiente |
| [MON01](seguridad/README.md) | Configuración preparada | Alerta propia, investigación cerrada y panel e informe con la marca de Terreta |

**Limitación de DC01.** [La máquina virtual arranca en modo heredado](fases/04-active-directory/evidencias/P11.md#estado-del-arranque-en-dc01) y carece de Secure Boot. El evento 1801 está documentado sin dar por aplicada la actualización de certificados.

## Hoja de ruta

1. Comprobar que Windows detecta el [VDI de 100 GB](fases/04-active-directory/evidencias/P11.md#disco-virtual-para-copias) y verificar una copia completa de DC01 con [Windows Server Backup](fases/04-active-directory/evidencias/P11.md#instalación-de-windows-server-backup) antes de decidir sobre UEFI. Repetir DFSREvent tras la [recuperación observada en DC01](fases/04-active-directory/evidencias/P11.md#recuperación-de-dfsr). Comprobar el enrutamiento entre usuarios y servidores.
2. Desplegar el dominio, incorporar PC01 y recoger las pruebas de acceso.
3. Integrar MON01, ejecutar el incidente controlado y comprobar la recuperación de los permisos originales.

**Ampliaciones** · FS01, DC02, DHCP, cajas, logística, segunda sede, VPN, Entra ID y etiquetado 802.1Q en VirtualBox quedan fuera del cierre inicial.

[Encargo](docs/encargo.md) · [Arquitectura](docs/arquitectura.md) · [Criterios de aceptación](docs/requisitos.md) · [Cambios](cambios.md) · [Prácticas complementarias](practicas.md)

<img src="assets/terreta.png" width="210" alt="Terreta">

Proyecto personal de [Anthony Zamora](https://github.com/anths3c). Escenario ficticio sin afiliación con marcas reales. Solo se usan datos de laboratorio.
