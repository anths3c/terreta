# Vídeo de cierre · Un alta por error en Recepción

**Guion previsto · 90 segundos**  
Grabar después de validar NTFS, las sesiones de usuario y la recepción de eventos de DC01 en MON01. Usar cuentas y contratos ficticios. Ocultar contraseñas, identificadores y datos del anfitrión.

| Tiempo | Imagen | Narración prevista |
| --- | --- | --- |
| 0–12 s | Jesús abre el contrato. Marina recibe acceso denegado en la misma ruta. | «En esta tienda solo Recepción puede consultar los contratos. ¿Qué ocurre si alguien añade a Marina a ese departamento por error?» |
| 12–25 s | Añadir a Marina a GG_Recepcion en DC01. Iniciar una sesión nueva y abrir el archivo. | «La carpeta concede lectura a Recepción a través de otro grupo. Un solo cambio de pertenencia puede abrir el acceso.» |
| 25–45 s | Mostrar la alerta 110902 y el evento 4728 en Wazuh. Resaltar hora, autor del cambio, grupo y miembro añadido. | «El registro distingue quién hizo el cambio de quién recibió acceso. Ahora tengo que comprobar si estaba autorizado.» |
| 45–60 s | Mostrar la revisión programada de DL_Contratos_Lectura tras el siguiente ciclo (indicar el salto temporal) y mostrar el resultado de la regla 110901. | «Marina pertenece a Administración. Su alta en Recepción queda fuera de la lista aprobada para esta prueba.» |
| 60–75 s | Retirar la pertenencia, localizar el evento 4729 y consultar el grupo. | «Retiro únicamente el alta incorrecta y compruebo que se ha registrado la baja.» |
| 75–90 s | Cerrar sesiones, volver a entrar y repetir ambas pruebas por ruta directa. | «Marina vuelve a recibir acceso denegado. Jesús conserva la lectura y sigue sin poder modificar el contrato.» |

Antes de publicar, contrastar cada frase con el resultado grabado. Un evento de alta por sí solo no prueba que se haya leído el archivo. Enlazar el vídeo subtitulado y el informe desde el [inicio](../README.md).
