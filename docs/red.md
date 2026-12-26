# Red de la tienda piloto

[Arquitectura](arquitectura.md) · [Preparar DC01](../scripts/README.md) · [Simulación](../red/packet-tracer/README.md)

## 1. Aislar el servidor

[DC01](../fases/03-windows-server/evidencias/P09.md) pasó de NAT a la red interna TERRETA-LAB con 10.10.20.10/24 y sin puerta de enlace inicial. Este segmento se conserva como red de servidores.

## 2. Conectar los segmentos

Usar cuatro redes internas de VirtualBox independientes. Cada interfaz del router termina una sola red sin etiquetas. Deshabilitar puentes, NAT y adaptadores adicionales de los equipos finales. Las direcciones .1 se configuran al desplegar el router, antes de unir PC01.

| Red interna | Prefijo | Router | Equipo | VLAN equivalente en Packet Tracer |
| --- | --- | --- | --- | --- |
| TERRETA-USUARIOS | 10.10.10.0/24 | 10.10.10.1 | PC01 · .30 | 10 |
| TERRETA-LAB | 10.10.20.0/24 | 10.10.20.1 | DC01 · .10 | 20 |
| TERRETA-INVITADOS | 10.10.30.0/24 | 10.10.30.1 | Prueba · .50 | 30 |
| TERRETA-GESTION | 10.10.99.0/24 | 10.10.99.1 | MON01 · .10, consola · .20 | 99 |

Instalar en DC01 las rutas de retorno mediante 10.10.20.1 para usuarios y gestión, o configurar esa puerta de enlace interna cuando exista el router sin WAN. PC01 y MON01 usan la .1 de su segmento. DNS de PC01 y, tras instalar DNS, de DC01: 10.10.20.10.

## FW01 · Instalación y comprobación local

El 26/12/2026 instalé Ubuntu Server 26.04.1 LTS en VirtualBox con EFI, 2 vCPU, 2048 MB de RAM y un VDI de 30 GB. El perfil de VirtualBox indica Ubuntu 25.04. La ISO montada y el sistema en ejecución corresponden a 26.04.1.

Configuré IPv4 manualmente en las cuatro redes internas, sin salida a Internet. Para la raíz elegí 20 GiB en ext4 sobre LVM. Quedaron unos 6,95 GiB libres en el grupo para ampliar el volumen si crecen los registros. El instalador reservó particiones separadas para /boot y /boot/efi.

[Máquina virtual](../red/evidencias/49-fw01.webp) · [Interfaces del instalador](../red/evidencias/50-interfaces.png) · [Particionado](../red/evidencias/51-lvm.png)

### Primer arranque

`hostnamectl` mostró `fw01`, Ubuntu 26.04.1 LTS y el kernel `7.0.0-30-generic`. Transcripción de los campos relevantes de `ip -br a` e `ip route` para IPv4.

| Interfaz | Estado | IPv4 | Ruta conectada |
| --- | --- | --- | --- |
| enp0s3 | UP | 10.10.10.1/24 | 10.10.10.0/24 |
| enp0s8 | UP | 10.10.20.1/24 | 10.10.20.0/24 |
| enp0s9 | UP | 10.10.30.1/24 | 10.10.30.0/24 |
| enp0s10 | UP | 10.10.99.1/24 | 10.10.99.0/24 |

Las cuatro rutas aparecen con `proto kernel scope link`. No aparece ruta por defecto. Falta contrastar las MAC de los adaptadores 2 a 4 con VirtualBox y probar el tráfico entre equipos. Antes de habilitar el reenvío hay que revisar el filtrado y el acceso de gestión.

## Pruebas que deben quedar registradas

Aplicar denegación por defecto entre segmentos y permitir respuestas de conexiones autorizadas. Guardar origen, destino, servicio y registro de la decisión.

| Flujo | Política | Comprobación |
| --- | --- | --- |
| PC01 → DC01 | DNS 53 TCP/UDP, Kerberos 88 y 464 TCP/UDP, hora 123 UDP, LDAP 389 TCP/UDP, SMB 445 TCP, RPC 135 y dinámico 49152–65535 TCP, catálogo 3268 TCP | Consulta SRV, unión y GPO |
| DC01 y PC01 → MON01 | 1514 TCP para eventos y 1515 TCP solo al registrar agentes | Probar puerto y verificar evento de cada agente |
| Consola de gestión → MON01 | HTTPS 443 | Abrir panel desde gestión. Limitar también en el firewall de MON01 por compartir segmento |
| PC01 → panel | Denegar | Comparar con acceso válido de gestión |
| Invitados → resto | Denegar | Confirmar enlace a su .1 y buscar descartes al intentar DNS de DC01 y HTTPS de MON01 |

Una prueba fallida aislada no acredita filtrado. Verificar el servicio desde un origen permitido. No hay acceso a la LAN doméstica. Preparar paquetes y actualizaciones antes del aislamiento o transferirlos por medios sin conexión.

[Puertos de Active Directory](https://learn.microsoft.com/en-us/troubleshoot/windows-server/active-directory/config-firewall-for-ad-domains-and-trusts) · [Arquitectura Wazuh](https://documentation.wazuh.com/current/getting-started/architecture.html)
