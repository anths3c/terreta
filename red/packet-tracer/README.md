# Ensayo 802.1Q · Pendiente de ejecución

Dos switches 2960 con enlace Gi0/1 a Gi0/1. En ambos, Fa0/1–4 corresponden a usuarios, servidores, invitados y gestión. Aplicar [switch.cfg](switch.cfg) en cada consola desde modo privilegiado, en un proyecto nuevo.

1. Conectar un equipo por puerto de acceso en cada extremo. Usar los prefijos del [plan](../../docs/red.md), host .60 en SW1 y .61 en SW2, máscara /24 y sin router.
2. Verificar con `show vlan brief` y `show interfaces trunk` los puertos de acceso y la lista 10,20,30,99 activa. Esperar a que converja el árbol de expansión.
3. Probar ping entre .60 y .61 de cada VLAN. En simulación, filtrar ARP e ICMP e inspeccionar el identificador de VLAN en el enlace entre switches.
4. Como control, mover temporalmente Fa0/1 de SW2 a VLAN 30, manteniendo la IP. Repetir la prueba de usuarios y observar que la resolución ARP falla. Restaurar VLAN 10 y comprobar que vuelve a funcionar.

Guardar el .pkt, salidas y capturas con los resultados reales. El ensayo comprueba capa 2. El filtrado de capa 3 se valida en VirtualBox por separado.
