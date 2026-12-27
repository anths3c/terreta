# Registro de cambios

| Fecha | Cambio | Estado / validación |
| --- | --- | --- |
| 2026-12-23 | Estructura del proyecto, arquitectura y planificación inicial | Diseño documentado; despliegue pendiente |
| 2026-12-23 | Identidad visual y reformulación del caso como encargo de implantación empresarial | Documentación de alcance y aceptación; despliegue pendiente |
| 2026-12-23 | Anfitrión · Activación de SVM en UEFI | [INC-001 resuelta](incidencias/README.md#inc-001) |
| 2026-12-23 | DC01 · Instalación de Server 2025, Guest Additions y cambio de nombre | [Validación y recuperación](fases/03-windows-server/evidencias/P09.md) · R02 en curso |
| 2026-12-23 | Alcance de la v1, red, preparación de DC01, simulación y MON01 propio | [Archivos y diseño](docs/requisitos.md) pendientes de pruebas en el laboratorio |
| 2026-12-24 | DC01 · Activación y actualizaciones comprobadas. Instantánea DC01-00-Sistema-Base | [Evidencias y recuperación](fases/03-windows-server/evidencias/P09.md) · Red interna pendiente |
| 2026-12-24 | DC01 · De APIPA a IPv4 manual 10.10.20.10/24 | [Captura y comprobación local](fases/03-windows-server/evidencias/P09.md) · R02 en curso |
| 2026-12-24 | DC01 · Inventario previo a AD DS | [FileAndStorage-Services como único rol instalado](fases/03-windows-server/evidencias/P09.md) |
| 2026-12-24 | DC01 · Único adaptador habilitado en TERRETA-LAB | [R02 verificado por revisión manual e inventario](fases/03-windows-server/evidencias/P09.md) |
| 2026-12-24 | DC01 · Instalación de AD DS | [Operación correcta, sin reinicio solicitado](fases/04-active-directory/evidencias/P11.md) · Promoción pendiente |
| 2026-12-24 | DC01 · Prueba previa a la creación del bosque | [Success, aviso DNS analizado](fases/04-active-directory/evidencias/P11.md) · R03 en curso |
| 2026-12-24 | DC01 · Selección de ad.terreta.es antes de la promoción | [Segunda comprobación correcta](fases/04-active-directory/evidencias/P11.md) · R03 en curso |
| 2026-12-24 | DC01 · Pantalla de dominio tras reiniciar | [Prefijo TERRETA observado](fases/04-active-directory/evidencias/P11.md) · R03 en curso |
| 2026-12-24 | DC01 · Dominio y bosque ad.terreta.es | [Niveles funcionales 2025 verificados](fases/04-active-directory/evidencias/P11.md) · Pendiente DNS |
| 2026-12-24 | DC01 · Identidad, escritura y catálogo global | [Controlador verificado, salida FSMO parcial](fases/04-active-directory/evidencias/P11.md) |
| 2026-12-24 | DC01 · Cinco roles FSMO | [Verificación con PowerShell y Netdom](fases/04-active-directory/evidencias/P11.md) |
| 2026-12-24 | DC01 · Servicio DNS y cinco zonas | [Dos zonas integradas en AD](fases/04-active-directory/evidencias/P13.md) · Pendiente SRV y A |
| 2026-12-24 | DC01 · Consulta SRV de LDAP | [Destino, A adicional y consulta A independiente verificados en DC01](fases/04-active-directory/evidencias/P13.md) |
| 2026-12-24 | DC01 · Cierre de P13 | [Registro SRV con destino dc01.ad.terreta.es y puerto 389](fases/04-active-directory/evidencias/P13.md) |
| 2026-12-24 | DC01 · Alta de zona inversa para 10.10.20.0/24 | [Zona primaria integrada en AD](fases/04-active-directory/evidencias/P13.md#zona-inversa-de-servidores). Antes de revertir, revisar y exportar sus registros. |
| 2026-12-24 | DC01 · Alta del PTR de 10.10.20.10 | [Destino dc01.ad.terreta.es.](fases/04-active-directory/evidencias/P13.md#alta-del-ptr-de-dc01) · Para revertir, retirar solo ese PTR tras comprobar el destino. |
| 2026-12-24 | DC01 · Consulta DNS inversa | [PTR verificado desde DC01](fases/04-active-directory/evidencias/P13.md#consulta-inversa-desde-dc01) · Consulta de solo lectura. |
| 2026-12-24 | DC01 · Inventario SMB | [SYSVOL y NETLOGON publicados](fases/04-active-directory/evidencias/P11.md#sysvol-y-netlogon) · Consulta de solo lectura. |
| 2026-12-24 | DC01 · DCDiag | [Lectura de SYSVOL y NETLOGON verificada desde DC01](fases/04-active-directory/evidencias/P11.md#lectura-de-sysvol-y-netlogon) · Diagnóstico sin cambios de configuración. |
| 2026-12-24 | DC01 · Diagnóstico general | [DFSREvent y SystemLog pendientes de análisis](fases/04-active-directory/evidencias/P11.md#diagnóstico-general-de-dc01) · Sin cambios de configuración. |
| 2026-12-25 | DC01 · Análisis de DFS Replication | [Contacto y actualización de configuración recuperados](fases/04-active-directory/evidencias/P11.md#recuperación-de-dfsr) · Pendiente repetir DFSREvent. |
| 2026-12-25 | DC01 · Sistema | [Detalle de TPM-WMI 1801 revisado](fases/04-active-directory/evidencias/P11.md#evento-1801-en-sistema). Sin cambios en el firmware. |
| 2026-12-25 | DC01 · Información del sistema | [Arranque seguro indicado como no compatible](fases/04-active-directory/evidencias/P11.md#estado-del-arranque-en-dc01). Pendiente confirmar el modo de BIOS. |
| 2026-12-25 | DC01 · Firmware virtual | [Modo heredado confirmado](fases/04-active-directory/evidencias/P11.md#estado-del-arranque-en-dc01). Se documenta la limitación sin cambiar el arranque. |
| 2026-12-25 | DC01 · Disco 0 | [MBR confirmado y tres particiones inventariadas](fases/04-active-directory/evidencias/P11.md#inventario-del-disco-virtual). Consulta de solo lectura. |
| 2026-12-25 | DC01 · Windows RE | [E: identificada como ubicación de Windows RE](fases/04-active-directory/evidencias/P11.md#ubicación-de-windows-re). Sin cambios en las particiones. |
| 2026-12-25 | DC01 · Características | [Instalado Windows Server Backup](fases/04-active-directory/evidencias/P11.md#instalación-de-windows-server-backup). Copia completa pendiente. |
| 2026-12-26 | DC01 · Almacenamiento virtual | [VDI de 100 GB seleccionado en VirtualBox](fases/04-active-directory/evidencias/P11.md#disco-virtual-para-copias). Pendiente comprobar la detección en Windows. |
| 2026-12-26 | DC01 · Administración de discos | [El disco de copias no aparece en la primera comprobación](fases/04-active-directory/evidencias/P11.md#detección-en-windows). Pendiente diagnóstico. |
| 2026-12-26 | DC01 · Administración de discos | [Disco 1 de 100 GB detectado](fases/04-active-directory/evidencias/P11.md#detección-en-windows). Inicialización pendiente. |
| 2026-12-26 | DC01 · Disco 1 | [Inicialización verificada](fases/04-active-directory/evidencias/P11.md#inicialización-del-disco-1). Volumen pendiente. |
| 2026-12-26 | DC01 · Disco 1 | [Volumen F: preparado en NTFS](fases/04-active-directory/evidencias/P11.md#volumen-de-copias). Copia pendiente. |
| 2026-12-26 | DC01 · Windows Server Backup | [Inicio de la copia en F:](fases/04-active-directory/evidencias/P11.md#inicio-de-la-copia-puntual). Pendiente resultado final. |
| 2026-12-26 | DC01 · Preparación de UEFI | [Copia correcta, contenido revisado y validación del disco 0 superada](fases/04-active-directory/evidencias/P11.md#copia-y-validación-del-disco-0). Sin conversión. |
| 2026-12-26 | DC01 · Arranque | [Conversión a GPT y arranque UEFI verificado](fases/04-active-directory/evidencias/P11.md#conversión-a-gpt-y-arranque-uefi). Secure Boot sigue desactivado. |
| 2026-12-26 | DC01 · Secure Boot | [Activación y actualización de certificados verificadas](fases/04-active-directory/evidencias/P11.md#secure-boot-y-certificados-actualizados). El estado pasó de InProgress a Updated tras reiniciar. |
| 2026-12-26 | DC01 · Identidad | [OU, cuentas y pertenencias directas verificadas](fases/04-active-directory/evidencias/P12.md). Se ajustó la lista de cuentas esperadas del script de auditoría. |
| 2026-12-26 | DC01 · Grupos | [GG_Recepcion anidado en DL_Contratos_Lectura y ámbitos verificados](fases/04-active-directory/evidencias/P12.md#anidamiento-y-ámbitos). Permisos NTFS pendientes. |
| 2026-12-26 | FW01 · Red | [Instalación y cuatro interfaces estáticas](docs/red.md#primer-arranque). Para aislar FW01, apagar la VM. DC01 conserva su configuración previa. |
| 2026-12-26 | FW01 · Firewall | [Correspondencia de interfaces y políticas iniciales](docs/red.md#filtrado-inicial-de-fw01). Para revertir, aislar la VM, verificar la copia previa y restaurarla desde consola con el reenvío desactivado. |
| 2026-12-27 | FW01 y DC01 | [DHCP, rutas y filtrado](docs/red.md#tráfico-entre-usuarios-y-servidores). Para aislar la salida, desconectar el adaptador NAT. Para retirar el servicio de prueba, desactivar el ámbito y detener el agente desde consola. |
| 2026-12-27 | PC01 y AD | [Unión, traslado y cuota de 10 a 0](fases/04-active-directory/evidencias/PC01.md). Si se revierte la política, restaurar el valor registrado y revisar la delegación por separado. |

Registrar cambios futuros con equipo, alcance, evidencia y procedimiento de reversión. No introducir secretos.
