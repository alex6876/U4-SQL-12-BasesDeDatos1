# Gestion de Red Social, Publicaciones, Interacciones y Comentarios en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a una plataforma de red social que administra usuarios, seguimientos, etiquetas, publicaciones, relaciones publicacion-etiqueta, reacciones, comentarios y respuestas a comentarios.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `red_social_3fn` y de sus 8 tablas (`Usuarios`, `Seguimientos`, `Etiquetas`, `Publicaciones`, `Publicacion_Etiqueta`, `Tabla_Reacciones`, `Comentarios` y `Responde_Comentarios`), estableciendo claves primarias simples y compuestas, claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre perfiles de usuario, relaciones de seguimiento, etiquetas tematicas, publicaciones, reacciones, comentarios y respuestas.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de preferencias de notificacion en seguimientos y textos de comentarios, y eliminacion puntual de registros en `Responde_Comentarios` manteniendo la coherencia del modelo.




<img width="401" height="93" alt="12" src="https://github.com/user-attachments/assets/705a6ada-e566-4032-b6c3-ad5d31b7a36e" />
