# Arquitectura de la v1

[Inicio](../README.md) · [Red](red.md) · [Identidad](identidad.md) · [Seguridad](../seguridad/README.md)

Ya están instalados [DC01](../fases/03-windows-server/evidencias/P09.md) y [FW01](red.md#primer-arranque). PC01 y MON01 siguen pendientes. El esquema representa el destino de la v1.

```mermaid
flowchart TD
  R["FW01 · Router y firewall"]
  R --- U["Usuarios · PC01"]
  R --- S["Servidores · DC01"]
  R --- G["Gestión · MON01"]
  R --- I["Invitados · cliente temporal"]
```

| Equipo | Función | RAM prevista |
| --- | --- | --- |
| DC01 | Windows Server 2025 Standard Evaluation, AD DS y DNS | 4 GiB |
| PC01 | Windows 11 Pro, puesto de recepción y carpeta NTFS de prueba | 4 GiB |
| MON01 | Ubuntu Server, Wazuh dedicado con gestor, indexador y panel | 8 GiB |
| FW01 | Ubuntu Server, cuatro interfaces internas, rutas y filtrado | 2 GiB |

El router es una dependencia de la segmentación. Conectar dos redes internas distintas sin enrutarlas impediría unir PC01 al dominio. Se usa una VM ligera sin WAN y una consola temporal en gestión para administrar MON01. No se conectan interfaces al entorno Anthwatch. El anfitrión dispone de 32 GiB.

## Decisiones

- Windows Server 2025 sustituye al diseño de 2019. El perfil de VirtualBox y la versión instalada se verifican por separado.
- La carpeta de prueba reside en PC01 para demostrar permisos con dos equipos Windows sin alojar documentos en el controlador.
- La v1 usa direcciones fijas. FS01 asumirá SMB en una ampliación. Las etiquetas en las interfaces virtuales se reservan para la v2.
