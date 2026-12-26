# 04 · Active Directory, DNS y DHCP

[Inicio](../../README.md) · [Mapa de prácticas](../../practicas.md) · [Plantilla](../../plantillas/evidencia.md)

**Objetivo de la v1** · [Dominio y DNS](../../docs/identidad.md) con direcciones estáticas. P14 (DHCP) queda como ampliación.

## Plan de ejecución y registros técnicos

- [x] [P11 · Primer dominio de Terreta](evidencias/P11.md) · Dominio y bosque verificados. [Lectura de SYSVOL y NETLOGON verificada en DC01](evidencias/P11.md#lectura-de-sysvol-y-netlogon). Descubrimiento DNS verificado desde DC01.
- [ ] [P12 · Usuarios, OU y grupos](evidencias/P12.md) · Pertenencias directas verificadas. Falta anidar el grupo de recepción.
- [x] [P13 · Localización de dominio](evidencias/P13.md) · LDAP anunciado en DC01 por TCP 389, registros A y PTR verificados desde el servidor.
- [ ] P14 · Ámbito DHCP de oficina — crear evidencias/P14.md al realizarla.

## Entregables

Inventario de identidad, consulta SRV/A, ámbito DHCP y prueba de una concesión solo si se despliega.

**Estado:** en curso. Los procedimientos enlazados sirven como guías técnicas; cada verificación de aceptación se documentará con su resultado observado. [Requisitos del encargo](../../docs/requisitos.md).
