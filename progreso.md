# Estado de Terreta · v1

[Inicio](README.md) · [Criterios de aceptación](docs/requisitos.md)

## Comprobado el 23/12/2026

- [x] [SVM habilitado y arranque de la VM](incidencias/README.md#inc-001).
- [x] [Windows Server 2025, nombre DC01 y servicio de integración](fases/03-windows-server/evidencias/P09.md).

## Comprobado el 24/12/2026

- [x] [Activación temporal, Windows Update e instantánea base de DC01](fases/03-windows-server/evidencias/P09.md).
- [x] [IPv4 de DC01 verificada en Windows · 10.10.20.10/24 sin puerta de enlace](fases/03-windows-server/evidencias/P09.md).
- [x] [Inventario previo a AD DS · un rol instalado](fases/03-windows-server/evidencias/P09.md).

- [x] R02 · [Solo el adaptador 1 en TERRETA-LAB](fases/03-windows-server/evidencias/P09.md).
- [x] [Instalación del rol AD DS en DC01](fases/04-active-directory/evidencias/P11.md).
- [x] [Prueba previa de ad.terreta.es superada con aviso de delegación DNS](fases/04-active-directory/evidencias/P11.md).
- [x] [Pantalla de inicio de sesión con el prefijo TERRETA](fases/04-active-directory/evidencias/P11.md).
- [x] [Bosque y dominio raíz ad.terreta.es · niveles funcionales 2025](fases/04-active-directory/evidencias/P11.md).
- [x] [DC01 identificado como controlador de escritura y catálogo global](fases/04-active-directory/evidencias/P11.md).
- [x] [Los cinco roles FSMO pertenecen a DC01](fases/04-active-directory/evidencias/P11.md).
- [x] [Servicio DNS en ejecución y zonas de AD integradas en DC01](fases/04-active-directory/evidencias/P13.md).
- [x] R03 · [Consultas SRV y A desde DC01 · LDAP anunciado en TCP 389](fases/04-active-directory/evidencias/P13.md).
- [x] [Zona inversa de servidores integrada en AD](fases/04-active-directory/evidencias/P13.md#zona-inversa-de-servidores).
- [x] [Alta del PTR de DC01 para 10.10.20.10](fases/04-active-directory/evidencias/P13.md#alta-del-ptr-de-dc01).
- [x] [Resolución inversa de 10.10.20.10 verificada desde DC01](fases/04-active-directory/evidencias/P13.md#consulta-inversa-desde-dc01).

- [x] [SYSVOL y NETLOGON publicados en DC01](fases/04-active-directory/evidencias/P11.md#sysvol-y-netlogon).

- [x] [DC01 superó Connectivity y NetLogons](fases/04-active-directory/evidencias/P11.md#lectura-de-sysvol-y-netlogon).

## 25/12/2026

- [x] [Recuperación de DFSR documentada con los eventos 1206, 4602 y 6018](fases/04-active-directory/evidencias/P11.md#recuperación-de-dfsr).

- [x] [Evento 1801 identificado en el firmware virtual de DC01](fases/04-active-directory/evidencias/P11.md#evento-1801-en-sistema).

- [x] [BIOS heredada confirmada en DC01. Secure Boot no disponible](fases/04-active-directory/evidencias/P11.md#estado-del-arranque-en-dc01).

- [x] [Disco virtual de DC01 inventariado y MBR confirmado](fases/04-active-directory/evidencias/P11.md#inventario-del-disco-virtual).

- [x] [Windows RE habilitado en el disco 0, partición 3 (E:) de DC01](fases/04-active-directory/evidencias/P11.md#ubicación-de-windows-re).

- [x] [Windows Server Backup instalado en DC01](fases/04-active-directory/evidencias/P11.md#instalación-de-windows-server-backup).

## 26/12/2026

- [x] [VDI de copias de 100 GB seleccionado en el puerto SATA 2 de DC01](fases/04-active-directory/evidencias/P11.md#disco-virtual-para-copias).

- [x] [Windows detecta el disco 1 de 100 GB sin inicializar](fases/04-active-directory/evidencias/P11.md#detección-en-windows).

- [x] [Disco 1 inicializado y en línea con 99,98 GB sin asignar](fases/04-active-directory/evidencias/P11.md#inicialización-del-disco-1).

- [x] [Volumen BACKUP-DC01 (F:) verificado en NTFS](fases/04-active-directory/evidencias/P11.md#volumen-de-copias).

- [x] [Copia puntual iniciada en F: con Windows Server Backup](fases/04-active-directory/evidencias/P11.md#inicio-de-la-copia-puntual).

- [x] [Copia finalizada, catálogo revisado y disco 0 validado sin conversión](fases/04-active-directory/evidencias/P11.md#copia-y-validación-del-disco-0).

- [x] [Disco 0 convertido a GPT y arranque UEFI confirmado desde Windows](fases/04-active-directory/evidencias/P11.md#conversión-a-gpt-y-arranque-uefi).

- [x] [Secure Boot activo y actualización de certificados confirmada tras reiniciar](fases/04-active-directory/evidencias/P11.md#secure-boot-y-certificados-actualizados).

- [x] [Windows RE habilitado y DFSREvent sin errores en la nueva consulta](fases/04-active-directory/evidencias/P11.md#secure-boot-y-certificados-actualizados).
- [x] [OU, usuarios y pertenencias directas comprobadas](fases/04-active-directory/evidencias/P12.md).

- [x] [P12 · Tres grupos de seguridad, ámbitos y anidamiento comprobados](fases/04-active-directory/evidencias/P12.md#anidamiento-y-ámbitos).
- [x] FW01 · [Ubuntu Server instalado y cuatro rutas conectadas verificadas](docs/red.md#primer-arranque).

- [x] FW01 · [MAC contrastadas y políticas de nftables cargadas](docs/red.md#filtrado-inicial-de-fw01).

- [x] FW01 · [Reenvío IPv4 activado](docs/red.md#filtrado-inicial-de-fw01).

## 27/12/2026

- [x] [FW01 · Reenvío tras reinicio, reglas de dominio y salida propia](docs/red.md#tráfico-entre-usuarios-y-servidores).
- [x] R05 · [Reserva y concesión a través del agente DHCP](fases/04-active-directory/evidencias/P14.md).
- [x] [PC01 en Equipos y prueba de creación con cuota cero](fases/04-active-directory/evidencias/PC01.md).

## Pendiente de ejecución o evidencia

Confirmar la retirada de PC-PRUEBA. Prioridad del caso de contratos por orden de ejecución.

- [ ] R06 · [Comprobar NTFS por ruta directa](docs/identidad.md).
- [ ] R07 · Verificar la GPO en ambas sesiones.
- [ ] R11 · [Validar las tres reglas, la tarea periódica y la recuperación](seguridad/README.md).
- [ ] R16 · [Grabar el vídeo](docs/demo.md).

Otras comprobaciones pendientes

- [ ] R04 · Verificar el canal seguro de PC01.
- [ ] R08 · [Probar aislamiento](docs/red.md) y [simular 802.1Q](red/packet-tracer/README.md).
- [ ] R14 · Validar persistencia del agente y la WAN, restringir y probar salida de clientes.
- [ ] R15 · [Medir capacidad antes del triaje asistido](docs/arquitectura.md#triaje-asistido-previsto).
- [ ] Repetir SystemLog después de la ventana de 60 minutos.
- [ ] Probar la recuperación de DC01 en un entorno aislado.
- [ ] R13 · Personalización del panel y PDF al final.

## Catálogo de aprendizaje

El [mapa de prácticas](practicas.md) incluye ampliaciones. El estado del piloto se decide con los criterios anteriores.

<details>
<summary>Seguimiento de prácticas individuales</summary>

## Puestos de trabajo
- [ ] [P01 · Inventario de un puesto](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p01.md)
- [ ] [P02 · Mapa de un contrato](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p02.md)
- [ ] [P03 · Mapa de almacenamiento](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p03.md)
- [ ] [P04 · Diagnóstico de arranque](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p04.md)
- [ ] [P07 · Perfil de rendimiento](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p07.md)
- [ ] [P08 · Cronología de Windows](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p08.md)

## Redes y conectividad
- [ ] [P05 · Plan de direccionamiento](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p05.md)
- [ ] [P06 · Diagnóstico por capas](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p06.md)

## Windows Server
- [x] [P09 · Servidor aislado](fases/03-windows-server/evidencias/P09.md)
- [ ] P10 · Inventario de servicios

## Active Directory, DNS y DHCP
- [x] [P11 · Primer dominio de Terreta](fases/04-active-directory/evidencias/P11.md)
- [x] [P12 · Usuarios, OU y grupos](fases/04-active-directory/evidencias/P12.md)
- [x] [P13 · Localización de dominio](fases/04-active-directory/evidencias/P13.md)
- [x] [P14 · Ámbito DHCP de oficina](fases/04-active-directory/evidencias/P14.md)

## Archivos, permisos y GPO
- [ ] [P15 · Permisos efectivos](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p15.md)
- [ ] [P16 · Primera GPO de usuario](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p16.md)

## Identidad cloud y Microsoft 365
- [ ] [P17 · Alta de Microsoft 365](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p17.md)
- [ ] [P18 · Baja y traspaso](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p18.md)

## Operación y soporte
- [ ] [P19 · Consulta de procesos](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p19.md)
- [ ] [P20 · Informe sin cambios](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p20.md)
- [ ] [P23 · Presupuesto de virtualización](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p23.md)
- [ ] [P24 · Restauración cronometrada](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p24.md)
- [ ] [P27 · Incidencia de impresión](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p27.md)
- [ ] [P28 · Guardia de soporte](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p28.md)

## Redes empresariales y monitorización
- [ ] [P21 · Diseño de dos sedes](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p21.md)
- [ ] [P22 · Seguimiento de un puesto](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p22.md)
- [ ] [P31 · VLAN, troncal y routing en Packet Tracer](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p31.md)
- [ ] [P32 · Diagnóstico de VPN entre redes](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p32.md)
- [ ] [P33 · Monitorización de disponibilidad y errores](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p33.md)
- [ ] [P34 · Seguimiento físico y prueba de un latiguillo](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p34.md)

## Ubuntu Server
- [ ] [P25 · Estado de Ubuntu](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p25.md)
- [ ] [P26 · Servicio y registros de SSH](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p26.md)

## Seguridad y SOC
- [ ] [P29 · Revisión de accesos](https://github.com/anths3c/sysadmin-security-lab/blob/main/practicas/p29.md)
- [ ] [P30 · Investigación de una alerta de contratos](seguridad/README.md)


</details>
