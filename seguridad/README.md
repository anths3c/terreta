# MON01 · Seguimiento de permisos de recepción

**Estado** · Diseño y archivos para desplegar. Sin alertas observadas ni incidente cerrado.

## Servicio e identidad visual

En MON01 (10.10.99.10) instalar un Wazuh propio con gestor, indexador y dashboard. Registrar versión, agentes DC01 y PC01 y hora de cada sistema. Mantener certificados, credenciales, reglas y almacenamiento independientes de Anthwatch. Verificar un evento reciente de cada agente antes del ejercicio.

![Logotipo para el panel](logo-panel.png)

1. En gestión, publicar [logo](logo-panel.png) y [favicon](favicon.png) por HTTPS en un servidor estático interno. El ejemplo usa la consola de gestión en 10.10.99.20 con nombre marca.ad.terreta.es. Configurar resolución y confianza del certificado en MON01 y en el navegador. Comprobar respuesta 200 sin redirecciones. Limitar el acceso a gestión.
2. En la instalación por paquetes de MON01 guardar una copia de `/etc/wazuh-dashboard/opensearch_dashboards.yml`. Integrar [panel.yml](panel.yml) con la configuración existente según la [guía de la versión instalada](https://documentation.wazuh.com/current/user-manual/wazuh-dashboard/custom-branding.html). Conservar autenticación y TLS. Reiniciar `wazuh-dashboard` y comprobar acceso, carga, cabecera, título y favicon en una ventana privada.
3. En versiones con **Dashboard management → App Settings → Configuration → Custom branding**, activar personalización, cargar [imagen de informe](informe.png) en `customization.logo.reports`, definir `customization.reports.header` como «Terreta · Seguridad» y `customization.reports.footer` como «Tienda piloto · Uso interno». Si la versión cambia, registrar el mecanismo equivalente antes de marcar la prueba. Exportar un PDF de prueba y comprobar visualmente sus tres elementos. Guardar capturas del panel y una página anonimizada del informe.
4. Si el panel falla, restaurar la copia, reiniciar y revertir los ajustes de informes. No aplicar estos archivos en Anthwatch.

## Regla 110901 · Miembro inesperado de GG_Recepcion

La [política del piloto](../docs/identidad.md) permite solo a jesus.verdejo. La comprobación se ejecuta bajo demanda y detecta el estado observado, sin atribuir el cambio a una persona.

1. En DC01 crear el directorio y el archivo de registro ejecutando [revisar-grupo.ps1](revisar-grupo.ps1) con el módulo ActiveDirectory. Integrar [agente-dc01.xml](agente-dc01.xml) dentro de ossec_config del agente. Reiniciar WazuhSvc y confirmar lectura del archivo.
2. En MON01 verificar que el ID esté libre. Copiar [terreta_rules.xml](terreta_rules.xml) a `/var/ossec/etc/rules/`. Validar con `/var/ossec/bin/wazuh-analysisd -t`. En `/var/ossec/bin/wazuh-logtest` enviar por separado estas **entradas sintéticas**:

```json
{"terreta_event":"allowed_member","group_name":"GG_Recepcion","account":"jesus.verdejo"}
{"terreta_event":"unexpected_member","group_name":"GG_Recepcion","account":"marina.sierra"}
```

Solo la segunda debe disparar 110901. Tras validar, reiniciar wazuh-manager. Si falla, retirar el archivo añadido y restaurar el servicio. [Referencia de reglas](https://documentation.wazuh.com/current/user-manual/ruleset/rules/custom.html).

## Ejercicio pendiente · Acceso fuera de perfil

- Confirmar que Marina no pertenece al grupo y que la carpeta le deniega acceso. Ejecutar el script y registrar la hora UTC. Verificar que se auditan cambios correctos en grupos de seguridad.
- Con una cuenta de laboratorio autorizada, añadir temporalmente a marina.sierra al grupo global GG_Recepcion. Repetir el script. Buscar `rule.id:110901 AND agent.name:DC01`. Contrastar el miembro y la hora con el evento de seguridad 4728 de DC01. Un inicio de sesión nuevo en PC01 permite comprobar la lectura efectiva. Distinguir acceso posible de lectura observada.
- Incluso si falla la alerta, retirar de inmediato la pertenencia añadida. Revisar el evento 4729, cerrar la sesión de Marina, volver a entrar y repetir ambas pruebas de permisos y el script. Conservar evidencia positiva de la restauración.
- Abrir un registro en [incidencias](../incidencias/README.md) solo con resultados reales. Incluir cronología UTC, ID de alerta, eventos correlacionados, actor si consta, alcance, acción correctiva, resultado y limitaciones. Clasificar como ejercicio controlado. Si falta telemetría, documentar la brecha sin dar por cerrado el criterio.
