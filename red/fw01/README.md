# FW01 · Configuración de referencia

Reconstrucción del 27/12/2026 a partir del listado activo, las capturas del servicio y el valor observado de reenvío. Conserva las direcciones privadas del [plan de red](../../docs/red.md) y las rutas de sistema. Se omiten MAC, cuentas de consola, rutas personales y contadores acumulados. No es una exportación directa de la VM.

| Archivo | Destino en Ubuntu Server |
| --- | --- |
| [nftables.conf](nftables.conf) | /etc/nftables.conf |
| [dnsmasq-terreta.conf](dnsmasq-terreta.conf) | /etc/dnsmasq-terreta.conf |
| [terreta-dhcp-relay.service](terreta-dhcp-relay.service) | /etc/systemd/system/terreta-dhcp-relay.service |
| [99-terreta.conf](99-terreta.conf) | /etc/sysctl.d/99-terreta.conf |

## Reproducción en una VM dedicada

1. Usar la consola local. Conservar la configuración anterior fuera de los directorios de carga automática. Comprobar con `ip -br a` que enp0s3, enp0s8, enp0s9 y enp0s10 corresponden a usuarios, servidores, invitados y gestión. Adaptar los nombres en ambos archivos si difieren.
2. Instalar nftables y dnsmasq-base. Comprobar que /usr/sbin/dnsmasq existe y que ningún otro servicio ocupa UDP 67. Configurar el ámbito en [DC01](../../fases/04-active-directory/evidencias/P14.md).
3. Desde esta carpeta validar los archivos antes de copiarlos. La carga de nftables sustituye la tabla inet filter completa. La secuencia de creación y borrado inicial permite recargar sin duplicar reglas. No usar en un firewall compartido.

```bash
sudo nft -c -f ./nftables.conf
sudo /usr/sbin/dnsmasq --test -C ./dnsmasq-terreta.conf
systemd-analyze verify ./terreta-dhcp-relay.service
```

4. Si las validaciones pasan, copiar los cuatro archivos a sus destinos como root. Activar primero el filtro y verificarlo antes de permitir reenvío.

```bash
sudo nft -f /etc/nftables.conf
sudo nft list table inet filter
sudo systemctl enable nftables
sudo sysctl -p /etc/sysctl.d/99-terreta.conf
sudo systemctl daemon-reload
sudo systemctl enable --now terreta-dhcp-relay.service
systemctl status terreta-dhcp-relay.service --no-pager
```

5. Verificar la concesión de PC01, descubrimiento del dominio y restricciones de gestión. Tras reiniciar, repetir las comprobaciones. Si el filtro falla, mantener el reenvío desactivado y restaurar las copias desde la consola. No se incluye NAT para los puestos ni configuración de la WAN.
