# MON01 · Seguimiento de permisos de recepción

**Estado** · Diseño y archivos para desplegar. Sin alertas observadas ni incidente cerrado.

## Servicio e identidad visual

En MON01 (10.10.99.10) instalar un Wazuh propio con gestor, indexador y dashboard. Registrar versión, agentes DC01 y PC01 y hora de cada sistema. Mantener certificados, credenciales, reglas y almacenamiento independientes de Anthwatch. Verificar un evento reciente de cada agente antes del ejercicio.

![Logotipo para el panel](logo-panel.png)

1. En gestión, publicar [logo](logo-panel.png) y [favicon](favicon.png) por HTTPS en un servidor estático interno. El ejemplo usa la consola de gestión en 10.10.99.20 con nombre marca.ad.terreta.es. Configurar resolución y confianza del certificado en MON01 y en el navegador. Comprobar respuesta 200 sin redirecciones. Limitar el acceso a gestión.
2. En la instalación por paquetes de MON01 guardar una copia de `/etc/wazuh-dashboard/opensearch_dashboards.yml`. Integrar [panel.yml](panel.yml) con la configuración existente según la [guía de la versión instalada](https://documentation.wazuh.com/current/user-manual/wazuh-dashboard/custom-branding.html). Conservar autenticación y TLS. Reiniciar `wazuh-dashboard` y comprobar acceso, carga, cabecera, título y favicon en una ventana privada.
3. En versiones con **Dashboard management → App Settings → Configuration → Custom branding**, activar personalización, cargar [imagen de informe](informe.png) en `customization.logo.reports`, definir `customization.reports.header` como «Terreta · Seguridad» y `customization.reports.footer` como «Tienda piloto · Uso interno». Si la versión cambia, registrar el mecanismo equivalente antes de marcar la prueba. Exportar un PDF de prueba y comprobar visualmente sus tres elementos. Guardar capturas del panel y una página anonimizada del informe.
4. Si el panel falla, restaurar la copia, reiniciar y revertir los ajustes de informes. No aplicar estos archivos en Anthwatch.

## Regla 110902

**Alta en GG_Recepcion.** La [regla propuesta](terreta_rules.xml) busca el evento 4728 para ese grupo global de seguridad. Debe avisar de cualquier alta, incluso una autorizada. El registro aporta la hora del cambio, el SID del miembro y la cuenta que lo ejecutó. La cuenta puede ser compartida o de servicio, así que hay que verificar la atribución.

### Preparación y prueba en MON01

1. En DC01 comprobar que la auditoría de administración de grupos de seguridad registra los aciertos. Verificar que el agente recoge el canal Security por EventChannel y que su consulta incluye 4728 y 4729. Evitar duplicar la recogida. El fragmento `agente-dc01.xml` solo cubre el registro del script.
2. Confirmar que 110901 y 110902 están libres y revisar la regla padre en la versión instalada. En [Wazuh 4.14.0](https://github.com/wazuh/wazuh/blob/v4.14.0/ruleset/rules/0580-win-security_rules.xml#L422-L431), 60141 incluye el evento 4728. Verificar los campos decodificados con un evento de DC01 antes de dar por válida la integración.
3. Instalar el archivo de reglas como se indica abajo. Con el script detenido, comprobar en el ejercicio que el alta de Marina genera `rule.id:110902 AND agent.name:DC01`. Comparar la hora del evento original con la recepción de la alerta y resolver el SID del miembro en AD.
4. Como controles negativos, probar un 4728 de otro grupo y la retirada del miembro (4729). Ninguno debe disparar 110902. Registrar los resultados antes de cerrar el ejercicio.

La revisión bajo demanda complementa la alerta. Si el alta y la retirada ocurren entre dos revisiones, el script puede no observar el cambio. [Eventos de auditoría de grupos en Windows](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/plan/appendix-l--events-to-monitor).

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
- Con una cuenta de laboratorio autorizada, añadir temporalmente a marina.sierra al grupo global GG_Recepcion. Comprobar primero la alerta 110902 sin ejecutar el script. Después repetir el script y buscar `rule.id:110901 AND agent.name:DC01`. Contrastar el miembro y la hora con el evento de seguridad 4728 de DC01. Un inicio de sesión nuevo en PC01 permite comprobar la lectura efectiva. Distinguir acceso posible de lectura observada.
- Incluso si falla la alerta, retirar de inmediato la pertenencia añadida. Revisar el evento 4729, cerrar la sesión de Marina, volver a entrar y repetir ambas pruebas de permisos y el script. Conservar evidencia positiva de la restauración.
- Abrir un registro en [incidencias](../incidencias/README.md) solo con resultados reales. Incluir cronología UTC, ID de alerta, eventos correlacionados, actor si consta, alcance, acción correctiva, resultado y limitaciones. Clasificar como ejercicio controlado. Si falta telemetría, documentar la brecha sin dar por cerrado el criterio.
