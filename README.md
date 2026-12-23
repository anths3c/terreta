<p align="center">
  <img src="assets/terreta.png" alt="Terreta · marca ficticia" width="480">
</p>

<h1 align="center">Terreta</h1>
<p align="center">Implantación de infraestructura IT para un supermercado valenciano</p>

## El encargo

Terreta es una empresa ficticia de distribución alimentaria que necesita centralizar la administración de sus sistemas informáticos y preparar la infraestructura de sus establecimientos para crecer. La dirección solicita al departamento de IT una solución que permita gestionar los puestos de trabajo, las identidades de sus empleados y el acceso a los recursos internos con seguridad.

El proyecto consiste en diseñar, desplegar y validar una infraestructura basada en Windows Server, redes empresariales y monitorización de seguridad. La implementación se realiza en máquinas virtuales aisladas y cada decisión técnica quedará documentada.

**Responsable técnico:** [Anthony Zamora · anths3c](https://github.com/anths3c)

**Situación actual:** [DC01 instalado y verificado](fases/03-windows-server/evidencias/P09.md) con Windows Server 2025 Standard Evaluation. El servidor sigue en WORKGROUP. Quedan pendientes el aislamiento de red y la promoción a controlador de dominio.

[Consultar el encargo](docs/encargo.md) · [Arquitectura de la solución](docs/arquitectura.md) · [Requisitos y aceptación](docs/requisitos.md) · [Estado del proyecto](progreso.md)

## Solución propuesta

| Servicio | Tecnología | Finalidad |
| --- | --- | --- |
| Identidad centralizada | Windows Server 2025 · AD DS | Cuentas, equipos, departamentos y grupos |
| Servicios de red | DNS · DHCP | Resolución interna y configuración de puestos |
| Ficheros corporativos | SMB · NTFS | Recursos compartidos y permisos por función |
| Administración de equipos | Windows 11 · GPO · PowerShell | Incorporación, configuración y soporte de puestos |
| Comunicaciones | VLAN · routing · firewall · VPN | Segmentación y acceso entre establecimientos |
| Seguridad y disponibilidad | Wazuh · monitorización · copias | Eventos, estado de servicios y recuperación |

## Entregables del proyecto

| Entregable | Contenido | Estado |
| --- | --- | --- |
| [Diseño](docs/encargo.md) | Alcance, requisitos de negocio y arquitectura técnica | Documentado |
| [01 · Puestos](fases/01-puestos/README.md) | Inventario, hardware y diagnóstico | Pendiente |
| [02 · Conectividad](fases/02-redes/README.md) | Direccionamiento y conectividad inicial | Pendiente |
| [03 · Servidores](fases/03-windows-server/README.md) | [Instalación de DC01](fases/03-windows-server/evidencias/P09.md) | En curso |
| [04 · Identidad y red](fases/04-active-directory/README.md) | AD DS, DNS y DHCP | Pendiente |
| [05 · Gestión de recursos](fases/05-archivos-gpo/README.md) | Servidor de archivos, permisos y directivas | Pendiente |
| [06 · Identidad cloud](fases/06-entra/README.md) | Diseño de altas y bajas en Microsoft 365 / Entra ID | Pendiente |
| [07 · Soporte y operación](fases/07-operaciones/README.md) | Inventario, automatización, restauración y tickets | Pendiente |
| [08 · Infraestructura de comunicaciones](fases/08-redes-empresariales/README.md) | VLAN, routing, VPN y monitorización | Pendiente |
| [09 · Sistemas Linux](fases/09-linux/README.md) | Administración y servicios de Ubuntu | Pendiente |
| [10 · Seguridad](fases/10-seguridad/README.md) | Bastionado, detección y análisis con Wazuh | Pendiente |

Los resultados se registran en cada fase mediante comandos, configuraciones sin secretos, pruebas y capturas propias. Los procedimientos didácticos que fundamentan la implantación se mantienen en el [mapa técnico de prácticas](practicas.md) y en [Sysadmin Security Lab](https://github.com/anths3c/sysadmin-security-lab). La integración de seguridad tomará como referencia [Anthwatch SOC Lab](https://github.com/anths3c/anthwatch-soc-lab).

## Documentación operativa

- [Plan de direccionamiento](docs/red.md) y [modelo de identidad y accesos](docs/identidad.md).
- [Registro de cambios](cambios.md), [incidencias](incidencias/README.md) y [plantillas de evidencias](plantillas/).
- [Automatización](scripts/README.md).

---

**Naturaleza del proyecto:** caso de estudio personal y ficticio, sin relación, afiliación ni representación de una empresa o marca real del mismo nombre. La identidad visual ha sido diseñada para el escenario. No se utilizan sistemas de terceros, datos de clientes o credenciales reales. Las pruebas pendientes o simuladas se identifican como tales.
