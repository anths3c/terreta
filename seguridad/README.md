# MON01 · Detección de cambios de acceso a contratos

**Estado** · Reglas y tarea preparadas. Sin despliegue confirmado en DC01 o MON01. R11 sigue abierto.

La [política de acceso](../docs/identidad.md) prevé dar lectura a DL_Contratos_Lectura. GG_Recepcion es una vía de entrada. Una persona también podría entrar directamente o a través de otro grupo. Por eso se vigilan tanto las altas como la composición recursiva del grupo que figurará en la ACL.

## Cobertura

| Regla | Origen | Qué revela |
| --- | --- | --- |
| 110901 | Revisión cada cinco minutos | Miembro final fuera de la lista permitida en DL_Contratos_Lectura |
| 110902 | 4728 sobre GG_Recepcion | Alta en el grupo global, con actor y SID añadido |
| 110903 | 4732 sobre DL_Contratos_Lectura | Alta directa de una cuenta o de un grupo en el grupo local de dominio |

Las altas autorizadas también generan eventos. El script recursivo no reconstruye el camino de anidamiento. Un grupo vacío añadido al grupo local genera 4732 aunque no incorpore usuarios. Una pertenencia fugaz en un tercer grupo puede escapar a la revisión. Para verificar acceso real hay que comprobar la ACL y abrir la ruta con una sesión nueva.

## Regla 110902

Se conserva la señal de alta en Recepción para investigar quién realizó el cambio. La nueva regla 110903 cubre las altas en el grupo local de dominio. Consultar los eventos de baja 4729 y 4733 para reconstruir la recuperación.

## Prueba local de los filtros

Ejecutar `python3 seguridad/probar_campos.py` desde la raíz. Los 11 casos sintéticos comprueban los patrones de campos con Python y reglas padre preseleccionadas. La decodificación, la correlación y la recepción de alertas requieren Wazuh.

## Despliegue previsto

1. En MON01 (10.10.99.10), registrar versión de Wazuh, agentes, sincronización horaria y un evento reciente de DC01 y PC01. En DC01 auditar cambios correctos de grupos de seguridad. Verificar una sola suscripción Security por EventChannel que incluya 4728, 4729, 4732 y 4733.
2. Comprobar que los tres identificadores están libres. Contrastar las reglas padre 60141 y 60144 con el [conjunto de Wazuh 4.14.0](https://github.com/wazuh/wazuh/blob/v4.14.0/ruleset/rules/0580-win-security_rules.xml#L422-L462) y con la versión instalada. Confirmar los nombres de campos y el dominio del grupo en los eventos de DC01.
3. Copiar [terreta_rules.xml](terreta_rules.xml) a /var/ossec/etc/rules/. Validar con `/var/ossec/bin/wazuh-analysisd -t`. En `/var/ossec/bin/wazuh-logtest` enviar por separado estas dos entradas sintéticas. Solo la segunda debe generar 110901.

```json
{"terreta_event":"allowed_member","group_name":"DL_Contratos_Lectura","account":"jesus.verdejo"}
{"terreta_event":"unexpected_member","group_name":"DL_Contratos_Lectura","account":"marina.sierra"}
```

4. Probar también eventos reales del canal Security antes de aceptar las reglas de Windows. Tras validar, reiniciar wazuh-manager. Si falla, retirar el archivo añadido y restaurar el servicio.

## Revisión periódica en DC01

Preparar estas rutas desde Windows PowerShell 5.1 elevado. Revisar la herencia antes de registrar la tarea. NETWORK SERVICE (S-1-5-20) necesita leer el script y los grupos, y escribir en la carpeta de auditoría. Solo administradores y SYSTEM deben poder modificar el código. Restringir los registros al servicio, al agente y a los administradores. No conceder permisos de modificación en AD.

- Copiar [revisar-grupo.ps1](revisar-grupo.ps1) a `C:\Program Files\Terreta\revisar-grupo.ps1`. Crear `C:\Terreta\Auditoria` y comprobar sus permisos con icacls.
- Ejecutar una revisión inicial. Verificar que aparece Jesús en grupos.jsonl. Integrar [agente-dc01.xml](agente-dc01.xml) en ossec_config del agente, reiniciar WazuhSvc y confirmar lectura de nuevas líneas.
- Desde la carpeta seguridad, revisar y registrar [la tarea](registrar-revision.ps1). Evitar duplicados. Si la directiva exige firma, firmar los archivos antes de ejecutarlos.

```powershell
.\registrar-revision.ps1 -WhatIf
.\registrar-revision.ps1
Get-ScheduledTaskInfo -TaskName Terreta-RevisionContratos
Get-Content 'C:\Terreta\Auditoria\grupos.jsonl' -Tail 5
```

Confirmar dos ejecuciones consecutivas con resultado 0, horas UTC distintas y próxima ejecución prevista. Repetir tras reiniciar. Una consulta fallida o un grupo vacío provocan error. Revisar el historial de la tarea si faltan registros. Cada revisión puede repetir una alerta mientras persista el desvío. Definir rotación y retención antes de dejar el servicio en marcha. Para retirar la programación usar `Unregister-ScheduledTask -TaskName Terreta-RevisionContratos` y confirmar la identidad de la tarea.

## Pruebas de R11

Ejecutar cada caso por separado, con objetos de laboratorio. Registrar el estado inicial y revertir cada alta incluso si la alerta falla.

| Cambio | Señal inmediata prevista | Revisión posterior prevista |
| --- | --- | --- |
| Solo Jesús autorizado | Ninguna alta nueva | Sin 110901 |
| Marina en GG_Recepcion | 110902 | 110901 para Marina |
| Marina directamente en DL_Contratos_Lectura | 110903 | 110901 para Marina |
| Anidar en DL_Contratos_Lectura un grupo de prueba que contiene a Marina | 110903 para el grupo | 110901 para Marina |
| Alta en un grupo ajeno sin relación con contratos | Ninguna de las dos reglas de alta | Sin cambio |
| Retirar cada alta | 4729 o 4733, sin 110902 ni 110903 | Tras restaurar la línea base, solo Jesús |

Anotar hora UTC, actor, grupo, miembro, alerta, acción y comprobación posterior. Contrastar el acceso de ambos usuarios en PC01 antes del cambio, durante la prueba y tras renovar sesiones. Guardar la evidencia en [incidencias](../incidencias/README.md) y preparar el [vídeo](../docs/demo.md). Un alta no acredita una lectura.

## Presentación final

R13 queda para después de verificar la recuperación y grabar el vídeo.

![Logotipo para el panel](logo-panel.png)

1. En gestión, publicar [logo](logo-panel.png) y [favicon](favicon.png) por HTTPS en un servidor estático interno. El ejemplo usa la consola de gestión en 10.10.99.20 con nombre marca.ad.terreta.es. Configurar resolución y confianza del certificado en MON01 y en el navegador. Comprobar respuesta 200 sin redirecciones. Limitar el acceso a gestión.
2. En la instalación por paquetes de MON01 guardar una copia de `/etc/wazuh-dashboard/opensearch_dashboards.yml`. Integrar [panel.yml](panel.yml) con la configuración existente según la [guía de la versión instalada](https://documentation.wazuh.com/current/user-manual/wazuh-dashboard/custom-branding.html). Conservar autenticación y TLS. Reiniciar `wazuh-dashboard` y comprobar acceso, carga, cabecera, título y favicon en una ventana privada.
3. En versiones con **Dashboard management → App Settings → Configuration → Custom branding**, activar personalización, cargar [imagen de informe](informe.png) en `customization.logo.reports`, definir `customization.reports.header` como «Terreta · Seguridad» y `customization.reports.footer` como «Tienda piloto · Uso interno». Si la versión cambia, registrar el mecanismo equivalente antes de marcar la prueba. Exportar un PDF de prueba y comprobar visualmente sus tres elementos. Guardar capturas del panel y una página anonimizada del informe.
4. Si el panel falla, restaurar la copia, reiniciar y revertir los ajustes de informes.
