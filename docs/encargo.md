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

El departamento de IT debe definir e implantar una solución centralizada, con Windows Server como núcleo de identidad y servicios de red. La primera entrega debe permitir administrar usuarios, unir puestos al dominio y controlar el acceso a archivos corporativos. La primera entrega incluye segmentación, detección e investigación. La conexión entre sedes se estudiará después.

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

- **v1** · DC01, PC01, una GPO, carpeta NTFS, DHCP con retransmisión, cuatro segmentos, salida centralizada por FW01 y MON01 con Wazuh propio, identidad visual, regla e incidente documentado. Evaluar el triaje local asistido y grabar la demostración final.
- **Ampliaciones** · FS01 y SMB, DC02, conectividad entre sedes, Entra ID, TPV y etiquetas VLAN en VirtualBox.
- **Excluido:** red de producción, TPV bancarios reales, pagos, clientes reales, contratación de licencias o servicios, migración de datos reales.

## Condiciones de ejecución

Entorno virtual local de 32 GB de RAM con direccionamiento privado. El nombre ad.terreta.es solo se usa en el DNS del laboratorio aislado. No se presupone control del dominio público. Se utilizarán credenciales exclusivas del laboratorio; nunca se guardarán secretos en GitHub. Ninguna fase se dará por aceptada sin verificaciones documentadas.

[Consultar criterios de aceptación](requisitos.md).
