# Direccionamiento y segmentación

[Arquitectura](arquitectura.md) · [Prácticas](../practicas.md)

## Etapa inicial (red interna TERRETA-LAB)

Red 10.10.20.0/24, sin puerta de enlace hasta disponer de un router de laboratorio. No conectar a la red física.

| Equipo | IPv4 | DNS |
| --- | --- | --- |
| DC01 | 10.10.20.10/24 | Propio DNS tras instalar AD DS |
| FS01 | 10.10.20.20/24 | 10.10.20.10 |
| PC01 | 10.10.20.30/24 | 10.10.20.10 |
| APP01 (solo supuesto) | 10.10.20.40/24 | 10.10.20.10 |

DHCP de práctica: 10.10.20.100–199, exclusión .100–109 y reserva .150 para impresora ficticia. No activar si existen otros DHCP en el segmento. Infraestructura y cliente inicial conservan IP fija hasta la prueba de concesión.

## Objetivo final

| VLAN | Zona | Prefijo | Gateway previsto |
| --- | --- | --- | --- |
| 10 | Usuario / administración | 10.10.10.0/24 | 10.10.10.1 |
| 20 | Servidores | 10.10.20.0/24 | 10.10.20.1 |
| 30 | Invitados | 10.10.30.0/24 | 10.10.30.1 |
| 40 | Cajas (TPV ficticios) | 10.10.40.0/24 | 10.10.40.1 |
| 50 | Logística | 10.10.50.0/24 | 10.10.50.1 |
| 99 | Gestión / monitorización | 10.10.99.0/24 | 10.10.99.1 |

PC01 migrará a 10.10.10.30/24 o concesión del ámbito de usuarios. DC01 y FS01 mantienen direcciones; MON01 opcional 10.10.99.30. Antes de activar DHCP de usuarios, diseñar relay si DC01 sirve VLAN 10 y desactivar el ámbito inicial si ya no procede. Segunda sede: 10.20.X.0/24 con identificadores de VLAN equivalentes, únicamente tras comprobar ausencia de solapamiento.

## Matriz de comunicación (diseño, no configuración aplicada)

| Origen | Destino | Finalidad |
| --- | --- | --- |
| Usuarios autenticados | DC01 | DNS, autenticación, GPO y servicios AD requeridos |
| Usuarios autorizados | FS01 | SMB y permisos efectivos |
| Cajas | APP01 (simulado) | Servicio específico, no acceso general a servidores |
| Invitados | Redes internas | Denegado, salvo servicio explícito imprescindible |
| Agentes autorizados | MON01 o Anthwatch | Telemetría según configuración de Wazuh |

Concretar puertos y dependencias de AD antes de aplicar reglas. Verificar tráfico de retorno, DNS, hora, rutas y pruebas desde el cliente. No usar la tabla como lista completa de puertos de firewall.

Las prácticas de Packet Tracer usan topología independiente con direcciones representativas; no se conectan simultáneamente al dominio real del laboratorio.
