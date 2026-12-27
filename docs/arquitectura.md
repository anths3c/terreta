# Arquitectura de la v1

[Inicio](../README.md) · [Red](red.md) · [Identidad](identidad.md) · [Seguridad](../seguridad/README.md)

Ya están instalados [DC01](../fases/03-windows-server/evidencias/P09.md) y [FW01](red.md#primer-arranque). [PC01](../fases/04-active-directory/evidencias/PC01.md) ya pertenece al dominio. MON01 sigue pendiente. El esquema representa el destino de la v1.

```mermaid
flowchart TD
  R["FW01 · Router y firewall"]
  R --- N["NAT VirtualBox · solo FW01"]
  R --- U["Usuarios · PC01"]
  R --- S["Servidores · DC01"]
  R --- G["Gestión · MON01"]
  R --- I["Invitados · cliente temporal"]
```

| Equipo | Función | RAM prevista |
| --- | --- | --- |
| DC01 | Windows Server 2025 Standard Evaluation, AD DS, DNS y DHCP | 4 GiB |
| PC01 | Windows 11 Pro, puesto de recepción y carpeta NTFS de prueba | 4 GiB |
| MON01 | Ubuntu Server, Wazuh dedicado con gestor, indexador y panel | 14 GiB estimados con IA local |
| FW01 | Ubuntu Server, cuatro interfaces internas, rutas y filtrado | 2 GiB |

El router es una dependencia de la segmentación. Conectar dos redes internas distintas sin enrutarlas impediría unir PC01 al dominio. Solo FW01 tiene adaptador NAT. Se prevé una consola temporal de gestión para MON01. No se conectan interfaces al entorno Anthwatch. El anfitrión dispone de 32 GiB.

## Decisiones

- Windows Server 2025 sustituye al diseño de 2019. El perfil de VirtualBox y la versión instalada se verifican por separado.
- La carpeta de prueba reside en PC01 para demostrar permisos con dos equipos Windows sin alojar documentos en el controlador.
- DC01 y las puertas de enlace tienen IP fija. PC01 usa una reserva DHCP. FS01 asumirá SMB en una ampliación. Las etiquetas en las interfaces virtuales se reservan para la v2.


## Triaje asistido previsto

En MON01 se evaluará un asistente local con Python, Ollama y Qwen3 4B. Recuperará fragmentos de la política de acceso para contrastarlos con la alerta. Solo tendrá acceso de lectura. El analista verificará las evidencias y decidirá cualquier cambio en AD. Medir consumo y latencia junto a Wazuh y comprobar qué responde cuando falta información.
