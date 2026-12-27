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
| MON01 | Ubuntu Server, Wazuh dedicado con gestor, indexador y panel | Pendiente de medición |
| FW01 | Ubuntu Server, cuatro interfaces internas, rutas y filtrado | 2 GiB |

El router es una dependencia de la segmentación. Conectar dos redes internas distintas sin enrutarlas impediría unir PC01 al dominio. Solo FW01 tiene adaptador NAT. Se prevé una consola temporal de gestión para MON01. El anfitrión dispone de 32 GiB.

## Decisiones

- Windows Server 2025 sustituye al diseño de 2019. El perfil de VirtualBox y la versión instalada se verifican por separado.
- La carpeta de prueba reside en PC01 para demostrar permisos con dos equipos Windows sin alojar documentos en el controlador.
- DC01 y las puertas de enlace tienen IP fija. PC01 usa una reserva DHCP. FS01 asumirá SMB en una ampliación. Las etiquetas en las interfaces virtuales se reservan para la v2.


## Triaje asistido previsto

Primero se medirá Wazuh sin modelo local. DC01, PC01 y FW01 suman 10 GiB asignados. Reservar otros 14 GiB para MON01 dejaría 8 GiB nominales para el anfitrión y la virtualización. La cifra es una hipótesis de prueba.

| Escenario | Medir en cada ejecución |
| --- | --- |
| Anfitrión y tres VM actuales | RAM disponible, CPU y paginación |
| MON01 con Wazuh y dos agentes | Consumo en reposo y durante el ejercicio, retraso entre evento y alerta |
| Prueba opcional de triaje local | Mismos indicadores, latencia de respuesta y tiempos de espera agotados |

Usar la misma secuencia de eventos y registrar tres repeticiones por escenario. En el anfitrión consultar el Administrador de tareas y en Ubuntu usar `free -h` y `vmstat 1`. Si aumenta la paginación de forma sostenida, se pierden eventos o se retrasa la detección, separar las cargas. La detección debe funcionar de manera autónoma.

El asistente de solo lectura contrastaría alertas con la política de acceso. La decisión y cualquier cambio en AD corresponden al analista. Falta medir la capacidad antes de elegir modelo y asignar memoria.
