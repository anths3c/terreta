# Terreta · Modernización de una tienda piloto

Terreta, una cadena valenciana de supermercados de proximidad, me ha pedido que modernice la informática de una de sus tiendas. En la primera reunión, la responsable de la tienda me planteó una situación concreta.

**Jesús, de Recepción, necesita consultar los contratos sin poder modificarlos. Marina, de Administración, no debe acceder a esa carpeta. Si alguien añade a Marina al grupo de Recepción por error, ¿cómo se enterará el equipo de IT?**

En la tienda, cada puesto tiene sus propias cuentas y los documentos están repartidos entre varios equipos. Para saber quién tiene acceso, el equipo tiene que revisar los permisos puesto por puesto. Antes de extender los cambios a otras tiendas, dirección quiere ver una prueba completa, desde el inicio de sesión de Jesús hasta la alerta que provocaría el cambio de grupo de Marina.

> Caso ficticio de [Anthony Zamora](https://github.com/anths3c). Tanto el encargo como los personajes son inventados. Las comprobaciones documentadas se realizan en un laboratorio de VirtualBox con datos de prueba.

## Cómo he planteado el piloto

1. **Centralizar las altas y bajas.** Crear una cuenta por persona en Active Directory y agruparlas por departamento. Así, cuando alguien cambia de puesto, IT puede revisar sus grupos en un solo sitio.
2. **Separar las redes de la tienda.** Colocar un firewall entre los puestos, los servidores, los invitados y la red de gestión. El puesto de Recepción necesita consultar el dominio. Un visitante debe quedar aislado de los sistemas internos.
3. **Probar el acceso en el mismo ordenador.** Unir PC01 al dominio y aplicar una directiva de grupo (GPO) que muestre el acceso directo solo a Recepción. Probar también la ruta de la carpeta con ambas cuentas para comprobar que los permisos NTFS protegen los archivos aunque alguien conozca la ruta.
4. **Detectar y corregir un cambio de permisos.** Añadir temporalmente a Marina al grupo de Recepción en una prueba controlada. Comprobar si Wazuh avisa, identificar quién hizo el cambio, retirar la pertenencia y verificar que Marina vuelve a quedar fuera.

## Las cuatro redes de la tienda

```mermaid
flowchart TB
    U["Usuarios · 10.10.10.0/24"] --- F["FW01 · Router y firewall"]
    I["Invitados · 10.10.30.0/24"] --- F
    F --- S["Servidores · 10.10.20.0/24"]
    F --- G["Gestión · 10.10.99.0/24"]
    U --- P["PC01 · Recepción"]
    S --- D["DC01 · Dominio y DNS"]
    G --- M["MON01 · Wazuh"]
```

Las líneas representan conexiones previstas en el diseño. FW01 decide qué tráfico puede cruzar de una red a otra. PC01 y MON01 están pendientes de despliegue.

## Estado de la primera entrega

| Trabajo | Resultado comprobado | Qué falta |
| --- | --- | --- |
| [DC01](fases/03-windows-server/evidencias/P09.md) · [Dominio](fases/04-active-directory/evidencias/P11.md) y [DNS](fases/04-active-directory/evidencias/P13.md) | Windows Server 2025 funciona como controlador de `ad.terreta.es`. El DNS local permite localizar el controlador. | Localizar el controlador desde PC01 e iniciar sesión. |
| [Usuarios y grupos](fases/04-active-directory/evidencias/P12.md) | Cuentas y grupos verificados. Jesús pertenece al grupo de lectura a través de Recepción. Marina pertenece a Administración. | Aplicar los permisos a la carpeta y probar ambas cuentas. |
| [FW01 y segmentación](docs/red.md#filtrado-inicial-de-fw01) | Ubuntu instalado, cuatro interfaces verificadas, reglas de nftables cargadas y reenvío IPv4 activado. | Comprobar la persistencia tras reiniciar, autorizar los servicios del dominio y probar tráfico permitido y bloqueado. |
| [PC01 y permisos](docs/identidad.md) | Diseño definido. | Unir el puesto al dominio, aplicar la GPO y verificar lectura, escritura y denegación. |
| [MON01 y alerta de Wazuh](seguridad/README.md) | Regla 110901 preparada para detectar miembros inesperados en Recepción. | Desplegar Wazuh, comprobar la alerta y documentar la investigación y la recuperación. |

**Siguiente paso.** Arrancar FW01 y comprobar que conserva las cuatro IP, las reglas y el reenvío IPv4. Después configurar la puerta de enlace de DC01 y probar la comunicación desde la red de usuarios.

## Documentación

[Encargo de dirección](docs/encargo.md) · [Arquitectura](docs/arquitectura.md) · [Plan de red](docs/red.md) · [Criterios de aceptación](docs/requisitos.md) · [Progreso](progreso.md) · [Incidencias y lecciones aprendidas](incidencias/README.md) · [Cambios](cambios.md) · [Prácticas complementarias](practicas.md)

<img src="assets/terreta.png" width="210" alt="Terreta">
