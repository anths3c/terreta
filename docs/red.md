# Red de la tienda piloto

[Arquitectura](arquitectura.md) · [Preparar DC01](../scripts/README.md) · [Simulación](../red/packet-tracer/README.md)

**Qué hice** · Conecté FW01 a cuatro redes internas de VirtualBox y configuré nftables.  
**Resultado** · PC01 recibe su reserva por DHCP y accede al dominio a través del firewall.  
**Qué falta** · Validar invitados, la salida de los clientes y la simulación 802.1Q.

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

DC01 usa 10.10.20.1 como puerta de enlace. PC01 recibe 10.10.10.1 como puerta de enlace y 10.10.20.10 como DNS.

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

Las cuatro rutas aparecen con `proto kernel scope link`. No aparece ruta por defecto.

## Filtrado inicial de FW01

El 26/12/2026 cotejé las MAC de [VirtualBox](../red/evidencias/52-adaptadores.webp) con [ip -br link y las reglas activas](../red/evidencias/53-nftables.png). Así identifiqué la interfaz de gestión antes de limitar SSH.

| Adaptador | MAC | Interfaz | Red |
| --- | --- | --- | --- |
| 1 | 08:00:27:ef:6c:a2 | enp0s3 | TERRETA-USUARIOS |
| 2 | 08:00:27:45:46:3f | enp0s8 | TERRETA-LAB |
| 3 | 08:00:27:7d:f4:48 | enp0s9 | TERRETA-INVITADOS |
| 4 | 08:00:27:8e:89:f2 | enp0s10 | TERRETA-GESTION |

Al inicio, `net.ipv4.ip_forward` valía 0, nftables no mostraba reglas y SSH escuchaba en el puerto 22 por IPv4 e IPv6. Edité `/etc/nftables.conf` desde la consola de VirtualBox.

| Cadena | Política | Excepciones |
| --- | --- | --- |
| input | drop | Loopback, tráfico establecido o relacionado y, desde 10.10.99.0/24 por enp0s10, TCP 22 y solicitudes de eco IPv4 |
| forward | drop | Tráfico establecido o relacionado |
| output | accept | Sin restricciones adicionales |

Las cadenas input y forward descartan paquetes con estado inválido. La tabla inet incluye IPv6 y las excepciones de gestión son IPv4.

```bash
sudo nft -c -f /etc/nftables.conf
sudo systemctl enable --now nftables
systemctl status nftables
sudo nft list ruleset
```

La validación terminó sin errores. El servicio figura como `enabled`, `active (exited)` y `0/SUCCESS`. El listado del kernel confirma las tres políticas. Después apliqué `sudo sysctl -p /etc/sysctl.d/99-terreta.conf` y obtuve `net.ipv4.ip_forward = 1`. En ese momento forward bloqueaba todas las conexiones nuevas entre segmentos.

## Tráfico entre usuarios y servidores

El 27/12 comprobé que el reenvío IPv4 seguía activo tras reiniciar. FW01 pudo hacer ping a DC01. En sentido inverso, un contador temporal registró los descartes de las solicitudes de eco de DC01 a FW01. Es una prueba de input, no de tránsito entre redes.

Añadí excepciones a las políticas iniciales. El acceso a los servicios del dominio de la tabla inferior se limita a PC01 (10.10.10.30) hacia DC01 (10.10.20.10).

| Cadena | Flujo UDP | Motivo |
| --- | --- | --- |
| input | enp0s3 · 68 → 67 | Solicitudes de clientes al agente DHCP |
| input | enp0s8 · DC01 · 67 → 67 | Respuestas al agente |
| forward | Usuarios → DC01 · 68 → 67 | Renovación directa con el servidor |

![Reglas activas de nftables en FW01](../red/evidencias/54-flujos.png)

La captura recoge las reglas antes de la prueba. Los contadores a cero no demuestran tráfico. La [concesión en PC01](../fases/04-active-directory/evidencias/P14.md) y la [sesión de dominio](../fases/04-active-directory/evidencias/PC01.md) documentan el resultado final.

## Salida de FW01

Añadí un quinto adaptador NAT de VirtualBox a FW01. enp0s16 obtuvo 10.0.6.15/24 por DHCP y puerta de enlace 10.0.6.2. Desde FW01 respondieron 1.1.1.1 y google.com. La interfaz usaba una configuración generada en /run. Falta validar su persistencia y limitar la salida de los segmentos internos antes de habilitar traducción de direcciones para clientes.

## Pruebas que deben quedar registradas

Aplicar denegación por defecto entre segmentos y permitir respuestas de conexiones autorizadas. Guardar origen, destino, servicio y registro de la decisión.

| Flujo | Política | Comprobación |
| --- | --- | --- |
| PC01 → DC01 | DNS 53 TCP/UDP, Kerberos 88 y 464 TCP/UDP, hora 123 UDP, LDAP 389 TCP/UDP, SMB 445 TCP, RPC 135 y dinámico 49152–65535 TCP, catálogo 3268 TCP | Consulta SRV, unión y GPO |
| DC01 y PC01 → MON01 | 1514 TCP para eventos y 1515 TCP solo al registrar agentes | Probar puerto y verificar evento de cada agente |
| Consola de gestión → MON01 | HTTPS 443 | Abrir panel desde gestión. Limitar también en el firewall de MON01 por compartir segmento |
| PC01 → panel | Denegar | Comparar con acceso válido de gestión |
| Invitados → resto | Denegar | Confirmar enlace a su .1 y buscar descartes al intentar DNS de DC01 y HTTPS de MON01 |

Una prueba fallida aislada no acredita filtrado. Verificar el servicio desde un origen permitido. Queda pendiente comprobar el bloqueo hacia la LAN doméstica antes de habilitar la salida de los puestos.

[Puertos de Active Directory](https://learn.microsoft.com/en-us/troubleshoot/windows-server/active-directory/config-firewall-for-ad-domains-and-trusts) · [Arquitectura Wazuh](https://documentation.wazuh.com/current/getting-started/architecture.html)
