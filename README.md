<p align="center"><img src="assets/terreta.png" width="210" alt="Terreta"></p>

# Terreta · Sistemas y seguridad de un supermercado

**[3 de 12 criterios cerrados](docs/requisitos.md)** · R06 Permisos NTFS → R07 GPO → R11 Alerta e investigación → R16 Vídeo.

En este laboratorio doméstico he montado la red de una tienda ficticia con tres máquinas virtuales. Un PC con Windows 11 recibe su dirección de un servidor situado en otra red, encuentra el dominio e inicia sesión con una cuenta corporativa. Un firewall Ubuntu controla qué conexiones pueden cruzar entre ambas redes.

**Qué demuestra el proyecto** · Administración de Windows y Linux, diagnóstico de fallos de red y delegación de permisos. Por ejemplo, he comprobado que Soporte IT puede dar de alta una cuenta de equipo en su unidad organizativa después de retirar la cuota general del dominio.

**Tecnologías en uso** · Windows Server 2025 · Active Directory · PowerShell · Ubuntu Server · nftables · DNS · DHCP · VirtualBox  
**En preparación** · Wazuh para detectar cambios de grupo y Cisco Packet Tracer para simular VLAN y enlaces troncales.

[Configuración de FW01](red/fw01/) · [Ver la concesión DHCP](fases/04-active-directory/evidencias/P14.md) · [Ver la prueba de permisos](fases/04-active-directory/evidencias/PC01.md) · [Guion del vídeo de cierre](docs/demo.md)

## El caso de la tienda

Jesús trabaja en Recepción y necesita consultar contratos sin modificarlos. Marina trabaja en Administración y debe quedar fuera de esa carpeta. ¿Qué pasa si alguien añade a Marina al grupo de Recepción por error?

Ya comprobé el [anidamiento de los grupos](fases/04-active-directory/evidencias/P12.md#anidamiento-y-ámbitos). Falta probar el acceso al archivo con ambas cuentas. Después reproduciré el alta por error, investigaré la alerta de Wazuh y comprobaré que Marina pierde el acceso al retirar la pertenencia.

## Estado del piloto

| Área | Resultado observado | Próxima comprobación |
| --- | --- | --- |
| [Red y firewall](docs/red.md) | Cuatro redes internas. FW01 permite el tráfico de dominio de PC01 y retransmite DHCP. | Aislamiento de invitados, salida controlada a Internet y simulación 802.1Q. |
| [Dominio y DNS](fases/04-active-directory/evidencias/PC01.md) | PC01 localizó DC01 e inició sesión en el dominio. El objeto está en Equipos. | Comprobar el canal seguro por separado. |
| [Permisos](docs/identidad.md) | Soporte IT creó una cuenta de equipo de prueba con la cuota general a cero. | Probar lectura, escritura y acceso directo por usuario. |
| [Detección](seguridad/README.md) | Reglas para altas en ambos grupos y revisión recursiva preparadas. | Desplegar MON01, probar las reglas y grabar la investigación. |

## Las cuatro redes de la tienda

```mermaid
flowchart TB
    U["Usuarios · 10.10.10.0/24"] --- F["FW01 · Router y firewall"]
    I["Invitados · 10.10.30.0/24"] --- F
    F --- S["Servidores · 10.10.20.0/24"]
    F --- G["Gestión · 10.10.99.0/24"]
    U --- P["PC01 · Recepción"]
    S --- D["DC01 · Dominio, DNS y DHCP"]
    G -.- M["MON01 · Wazuh previsto"]
```

Cada segmento es una red interna de VirtualBox. Solo FW01 tiene un quinto adaptador NAT. La línea discontinua indica el servidor pendiente de despliegue.

## Documentación

[Encargo de dirección](docs/encargo.md) · [Arquitectura](docs/arquitectura.md) · [Plan de red](docs/red.md) · [Criterios de aceptación](docs/requisitos.md) · [Progreso](progreso.md) · [Incidencias y lecciones aprendidas](incidencias/README.md) · [Cambios](cambios.md) · [Prácticas complementarias](practicas.md)

Proyecto personal de [Anthony Zamora](https://github.com/anths3c) con datos de laboratorio.
