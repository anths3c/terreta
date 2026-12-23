# Encargo de implantación · Terreta

[Inicio](../README.md) · [Requisitos](requisitos.md) · [Arquitectura](arquitectura.md)

**Documento de alcance — escenario ficticio.** Describe el cliente y el contexto simulados; no es un contrato ni un encargo real.

## La empresa

Terreta es una cadena valenciana ficticia de supermercados de proximidad. La tienda piloto reúne recepción, administración, cajas, logística y personal de IT. Se prevé una segunda ubicación para validar conectividad entre establecimientos. No se usa información interna de comercios reales.

## Situación de partida (supuesto)

- Puestos de trabajo administrados de forma individual, cuentas locales y configuraciones inconsistentes.
- Documentos almacenados en distintos equipos; permisos difíciles de revisar.
- Red sin segmentación suficiente entre usuarios, cajas, logística e invitados.
- Visibilidad limitada sobre fallos de servicios, autenticaciones y disponibilidad.
- Necesidad de procedimientos reproducibles para altas, bajas, incidencias y recuperación.

## Solicitud de dirección

El departamento de IT debe definir e implantar una solución centralizada, con Windows Server como núcleo de identidad y servicios de red. La primera entrega debe permitir administrar usuarios, unir puestos al dominio y controlar el acceso a archivos corporativos. Posteriormente se ampliará a segmentación, conectividad entre sedes y monitorización.

## Departamentos y necesidades

| Área | Necesidad operativa |
| --- | --- |
| Recepción | Consultar documentación autorizada e imprimir |
| Administración | Consultar y modificar documentos internos |
| Cajas | Utilizar TPV y servicios de venta simulados sin acceso general a recursos |
| Logística | Acceder a recursos operativos de inventario y almacén ficticios |
| IT | Administrar infraestructura, registrar cambios, solucionar incidentes |
| Invitados | Acceso separado de los sistemas internos |

## Alcance

- **Incluido:** servidores virtuales, Active Directory, DNS, DHCP aislado, permisos, SMB, GPO, segmentación virtual, pruebas de recuperación, soporte y telemetría.
- **Ampliación:** Entra ID / Microsoft 365 en diseño o tenant propio autorizado, VPN entre sedes simuladas, monitorización de red y Wazuh.
- **Excluido:** red de producción, TPV bancarios reales, pagos, clientes reales, contratación de licencias o servicios, migración de datos reales.

## Condiciones de ejecución

Entorno virtual local de 32 GB de RAM; direccionamiento privado y dominio reservado para pruebas. Se utilizarán credenciales exclusivas del laboratorio; nunca se guardarán secretos en GitHub. Ninguna fase se dará por aceptada sin verificaciones documentadas.

[Consultar criterios de aceptación](requisitos.md).
