# 04 · Active Directory, DNS y DHCP

[Inicio](../../README.md) · [Mapa de prácticas](../../practicas.md) · [Plantilla](../../plantillas/evidencia.md)

**Objetivo de la v1** · [Dominio y DNS](../../docs/identidad.md) con DHCP para usuarios y direcciones fijas para infraestructura.

## Plan de ejecución y registros técnicos

- [x] [P11 · Primer dominio de Terreta](evidencias/P11.md) · Dominio y bosque verificados. [Lectura de SYSVOL y NETLOGON verificada en DC01](evidencias/P11.md#lectura-de-sysvol-y-netlogon). Descubrimiento DNS verificado desde DC01.
- [x] [P12 · Usuarios, OU y grupos](evidencias/P12.md) · Ámbitos y anidamiento verificados desde DC01.
- [x] [P13 · Localización de dominio](evidencias/P13.md) · LDAP anunciado en DC01 por TCP 389, registros A y PTR verificados desde el servidor.
- [x] [P14 · DHCP entre segmentos](evidencias/P14.md)
- [x] [PC01 · Unión y delegación](evidencias/PC01.md)

## Entregables

Inventario de identidad, consulta SRV/A, ámbito DHCP y prueba de una concesión.

**Estado:** en curso. Los procedimientos enlazados sirven como guías técnicas; cada verificación de aceptación se documentará con su resultado observado. [Requisitos del encargo](../../docs/requisitos.md).
