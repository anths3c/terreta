# Requisitos y criterios de aceptación

[Encargo](encargo.md) · [Arquitectura](arquitectura.md) · [Estado](../progreso.md)

Los criterios son objetivos de implantación, no resultados obtenidos. Las evidencias se enlazarán cuando se ejecuten las pruebas.

| ID | Requisito | Verificación de aceptación | Estado |
| --- | --- | --- | --- |
| R01 | Inventario de puestos | Ficha PC01, versiones, recursos, prueba de diagnóstico | Pendiente |
| R02 | Servidor Windows aislado | DC01 inicia, hostname e IP correctos; roles inventariados | [En curso](../fases/03-windows-server/evidencias/P09.md) |
| R03 | Identidad central | Dominio ad.terreta.test y descubrimiento de DC01 por DNS SRV | Pendiente |
| R04 | Incorporación de equipos | PC01 unido al dominio e inicio de sesión con cuenta de prueba | Pendiente |
| R05 | Distribución IP | Concesión DHCP de prueba, DNS correcto y exclusiones justificadas | Pendiente |
| R06 | Accesos a archivos | Ana puede leer; escritura no autorizada y cuenta sin grupo se verifican | Pendiente |
| R07 | Directivas de grupo | Aplicación de GPO de recepción comprobada con gpresult y prueba funcional | Pendiente |
| R08 | Segmentación | VLAN y rutas verificadas en simulador; aislamiento de invitados y acceso autorizado | Pendiente |
| R09 | Continuidad entre sedes | VPN en escenario de ensayo o diagnóstico simulado claramente identificado | Pendiente |
| R10 | Operación | Registro de incidentes, cambio reversible, comprobación funcional y restauración | Pendiente |
| R11 | Seguridad | Eventos de laboratorio recibidos, análisis documentado y escalado conforme a la evidencia | Pendiente |
| R12 | Identidad cloud | Diseño de alta/baja y MFA; ejercicio real solo si existe tenant autorizado | Pendiente |

## Requisitos transversales

Mínimo privilegio, separación de funciones, aislamiento, inventario, evidencia sanitizada, recuperación ante cambios y documentación del estado. Cada requisito puede estar pendiente, diseñado, simulado, en curso o verificado. La verificación requiere evidencias de todos sus criterios.
