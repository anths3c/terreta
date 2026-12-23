# Arquitectura prevista

[Inicio](../README.md) · [Red](red.md) · [Identidad](identidad.md)

El escenario consta de una sede de supermercado y una segunda sede simulada. La primera fase utiliza una red virtual interna plana. El objetivo final es segmentar las redes de usuarios, servicios, invitados, cajas y logística. Los nombres y direcciones son propuestas de laboratorio, no inventario de una empresa.

```mermaid
flowchart TD
    FW["FW01 · firewall/router previsto"]
    SW["Switch virtual / VLAN"]
    FW --- SW
    SW --- U["VLAN 10 · PC01 y usuarios"]
    SW --- S["VLAN 20 · DC01, FS01"]
    SW --- G["VLAN 30 · invitados"]
    SW --- P["VLAN 40 · cajas simuladas"]
    SW --- L["VLAN 50 · logística"]
    SW --- M["VLAN 99 · gestión / MON01"]
    S -. logs .-> M
    U -. logs .-> M
```

## Máquina de trabajo: sobremesa de 32 GB de RAM

| VM | Sistema | RAM inicial | Función |
| --- | --- | ---: | --- |
| DC01 | Windows Server 2025 Standard Evaluation | 4 GB | AD DS, DNS, DHCP aislado |
| FS01 | Windows Server 2025 | 4 GB | Archivos SMB, NTFS |
| PC01 | Windows 11 Pro/Enterprise | 4 GB | Puesto de recepción |
| FW01 | Firewall/router virtual opcional | 2 GB | Segmentación y reglas |
| MON01 | Ubuntu Server + Wazuh, opcional | 8 GB | Monitorización de seguridad |
| LNX01 | Ubuntu Server | 2 GB | Prácticas Linux; encender según necesidad |

Asignación de las cinco primeras: 22 GB; con LNX01: 24 GB. Reservar memoria para anfitrión, hipervisor y caché; las cifras son orientativas. Comprobar espacio en disco, CPU, compatibilidad del hipervisor y requisitos de las versiones antes de instalar. No iniciar todo si el rendimiento no lo permite. Si se reutiliza el Wazuh de Anthwatch, MON01 no es obligatorio.

## Estado del despliegue

El 23 de diciembre de 2026 instalé [DC01](../fases/03-windows-server/evidencias/P09.md) en VirtualBox. Elegí Windows Server 2025 para la nueva instalación en lugar de la versión 2019 prevista al diseñar el laboratorio. FS01 sigue en planificación. El diagrama representa la segmentación futura.

## Despliegue incremental

1. Tras la preparación inicial, conectar las VM a la red interna TERRETA-LAB y retirar NAT antes de desplegar servicios. Evitar el modo puente.
2. Configurar DC01; después dominio, DNS y cliente PC01. Crear FS01 como miembro separado.
3. Diseñar y comprobar la segmentación en Packet Tracer antes de trasladarla a redes internas del hipervisor.
4. Si necesitas instalar actualizaciones, planificar salida NAT limitada y temporal, sin exponer servicios ni DHCP a la LAN física. No conectar simultáneamente redes solapadas.
5. Conectar Wazuh solo por rutas y reglas explícitas en el laboratorio; verificar si se usa MON01 o Anthwatch, no ambos por defecto.

Cada cambio debe incluir objetivo, precondiciones, comprobación y recuperación.
