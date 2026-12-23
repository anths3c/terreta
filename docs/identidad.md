# Identidad y permisos

[Inicio](../README.md) · [Red](red.md)

- Bosque y dominio previstos: `ad.terreta.test` (nombre reservado para pruebas).
- Nombre NetBIOS previsto: TERRETA.
- Controlador de dominio DC01; FS01 miembro, PC01 cliente unido al dominio.

## Estructura inicial

| OU | Objeto de ejemplo | Finalidad |
| --- | --- | --- |
| Recepcion | ana | Usuario de recepción y objetivo de GPO de prueba |
| Grupos | GG_Recepcion, DL_Contratos_Lectura | Grupos de seguridad |
| Administracion | leo (referencia inicial sin acceso) | Pruebas posteriores de permisos |
| Cajas | usuarios ficticios | Puestos de venta |
| Logistica | usuarios ficticios | Almacén |
| Equipos | PC01 | Equipos cliente |
| TI | cuenta técnica separada | Administración autorizada |

La práctica inicial P12 solo crea Recepcion, Grupos y ana/leo; las demás OU se añaden al ampliar el escenario. No usar datos de empleados reales. Patrón de permisos: cuentas → grupos globales → grupos locales de dominio → recursos. La pertenencia de ana a GG_Recepcion, anidado en DL_Contratos_Lectura, se valida antes de otorgar lectura.

FS01 aloja la carpeta de ensayos ContratosLab. No asignar a leo acceso implícito por su departamento; comprobar permisos efectivos, herencia y permisos SMB. Solo después de validar se amplía con grupos de edición. GPO_Lab_Recepcion se vincula únicamente a la OU de prueba y se verifica desde PC01.

No publicar contraseñas, claves DSRM, SID reales de otros entornos, tokens ni capturas con datos personales.
