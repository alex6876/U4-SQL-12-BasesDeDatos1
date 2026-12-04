CREATE DATABASE IF NOT EXISTS red_social_3fn;
USE red_social_3fn;

CREATE TABLE Usuarios (
    id_username VARCHAR(40) PRIMARY KEY,
    correo_electronico VARCHAR(120) NOT NULL UNIQUE,
    contrasena VARCHAR(100) NOT NULL,
    biografia VARCHAR(180),
    fecha_alta DATE NOT NULL
);

CREATE TABLE Seguimientos (
    id_seguidor VARCHAR(40) NOT NULL,
    id_seguido VARCHAR(40) NOT NULL,
    fecha_seguimiento DATE NOT NULL,
    estado_seguimiento VARCHAR(40) NOT NULL,
    notificaciones VARCHAR(20),
    PRIMARY KEY (id_seguidor, id_seguido),
    CONSTRAINT fk_seguimiento_seguidor
        FOREIGN KEY (id_seguidor) REFERENCES Usuarios(id_username)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_seguimiento_seguido
        FOREIGN KEY (id_seguido) REFERENCES Usuarios(id_username)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Etiquetas (
    id_etiqueta VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    categoria VARCHAR(80),
    descripcion VARCHAR(180),
    fecha_creacion DATE NOT NULL
);

CREATE TABLE Publicaciones (
    id_publicacion VARCHAR(30) PRIMARY KEY,
    id_username VARCHAR(40) NOT NULL,
    url_imagen VARCHAR(180),
    descripcion VARCHAR(180),
    fecha_publicacion DATE NOT NULL,
    hora_de_publicacion TIME NOT NULL,
    CONSTRAINT fk_publicacion_usuario
        FOREIGN KEY (id_username) REFERENCES Usuarios(id_username)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Publicacion_Etiqueta (
    id_publicacion VARCHAR(30) NOT NULL,
    id_etiqueta VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_publicacion, id_etiqueta),
    CONSTRAINT fk_pub_etiq_publicacion
        FOREIGN KEY (id_publicacion) REFERENCES Publicaciones(id_publicacion)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_pub_etiq_etiqueta
        FOREIGN KEY (id_etiqueta) REFERENCES Etiquetas(id_etiqueta)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Tabla_Reacciones (
    id_username VARCHAR(40) NOT NULL,
    id_publicacion VARCHAR(30) NOT NULL,
    tipo_de_reaccion VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_username, id_publicacion),
    CONSTRAINT fk_reaccion_usuario
        FOREIGN KEY (id_username) REFERENCES Usuarios(id_username)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_reaccion_publicacion
        FOREIGN KEY (id_publicacion) REFERENCES Publicaciones(id_publicacion)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Comentarios (
    id_comentario VARCHAR(30) PRIMARY KEY,
    id_username VARCHAR(40) NOT NULL,
    id_publicacion VARCHAR(30) NOT NULL,
    texto VARCHAR(220) NOT NULL,
    fecha_hora DATETIME NOT NULL,
    CONSTRAINT fk_comentario_usuario
        FOREIGN KEY (id_username) REFERENCES Usuarios(id_username)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_comentario_publicacion
        FOREIGN KEY (id_publicacion) REFERENCES Publicaciones(id_publicacion)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Responde_Comentarios (
    id_comentario VARCHAR(30) NOT NULL,
    id_username VARCHAR(40) NOT NULL,
    PRIMARY KEY (id_comentario, id_username),
    CONSTRAINT fk_resp_com_comentario
        FOREIGN KEY (id_comentario) REFERENCES Comentarios(id_comentario)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_resp_com_usuario
        FOREIGN KEY (id_username) REFERENCES Usuarios(id_username)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Usuarios (id_username, correo_electronico, contrasena, biografia, fecha_alta) VALUES
    ('@valen_dev', 'valen@red.com', 'pass89', 'Fullstack dev', '2026-01-19'),
    ('@sofia_ux', 'sofia@red.com', 'clave77', 'UX/UI designer', '2026-01-29');

INSERT INTO Seguimientos (id_seguidor, id_seguido, fecha_seguimiento, estado_seguimiento, notificaciones) VALUES
    ('@valen_dev', '@sofia_ux', '2026-02-15', 'Activo', 'Si'),
    ('@sofia_ux', '@valen_dev', '2026-02-16', 'Activo', 'No');

INSERT INTO Etiquetas (id_etiqueta, nombre, categoria, descripcion, fecha_creacion) VALUES
    ('ET-01', '#linux', 'Sistemas', 'Entorno CLI', '2026-01-05'),
    ('ET-02', '#sql', 'Datos', 'Bases relacionales', '2026-01-12'),
    ('ET-03', '#ux', 'Diseno', 'Interfaces', '2026-02-10');

INSERT INTO Publicaciones (id_publicacion, id_username, url_imagen, descripcion, fecha_publicacion, hora_de_publicacion) VALUES
    ('PUB-101', '@valen_dev', 'https://img.red/101', 'Setup Linux', '2026-01-12', '10:30:00'),
    ('PUB-102', '@valen_dev', 'https://img.red/102', 'SQL tips', '2026-02-12', '16:00:00'),
    ('PUB-201', '@sofia_ux', 'https://img.red/201', 'Wireframe app', '2026-02-12', '17:15:00');

INSERT INTO Publicacion_Etiqueta (id_publicacion, id_etiqueta) VALUES
    ('PUB-101', 'ET-01'),
    ('PUB-102', 'ET-02'),
    ('PUB-201', 'ET-03');

INSERT INTO Tabla_Reacciones (id_username, id_publicacion, tipo_de_reaccion) VALUES
    ('@sofia_ux', 'PUB-101', 'Me gusta'),
    ('@lucas_qa', 'PUB-102', 'Me encanta'),
    ('@valen_dev', 'PUB-201', 'Me gusta');

INSERT INTO Comentarios (id_comentario, id_username, id_publicacion, texto, fecha_hora) VALUES
    ('COM-1', '@sofia_ux', 'PUB-101', 'Gran setup', '2026-02-01 11:00:00'),
    ('COM-7', '@lucas_qa', 'PUB-102', 'Buen dato', '2026-02-02 16:45:00'),
    ('COM-3', '@valen_dev', 'PUB-201', 'Muy limpio el flujo', '2026-02-02 13:00:00');

INSERT INTO Responde_Comentarios (id_comentario, id_username) VALUES
    ('COM-1', '@valen_dev');

SELECT * FROM Usuarios;

SELECT
    id_publicacion AS publicacion,
    id_username AS autor,
    descripcion,
    fecha_publicacion AS fecha
FROM Publicaciones;

SELECT DISTINCT tipo_de_reaccion
FROM Tabla_Reacciones;

SELECT id_seguidor, id_seguido, fecha_seguimiento, estado_seguimiento, notificaciones
FROM Seguimientos
WHERE estado_seguimiento = 'Activo' AND notificaciones = 'Si';

SELECT id_username, correo_electronico, biografia
FROM Usuarios
WHERE correo_electronico LIKE '%@red.com';

SELECT id_publicacion, id_username, url_imagen, descripcion
FROM Publicaciones
WHERE url_imagen IS NOT NULL;

SELECT id_publicacion, id_username, fecha_publicacion, hora_de_publicacion
FROM Publicaciones
ORDER BY fecha_publicacion DESC, hora_de_publicacion DESC;

SELECT id_comentario, id_username, id_publicacion, fecha_hora
FROM Comentarios
ORDER BY fecha_hora ASC;

UPDATE Seguimientos
SET notificaciones = 'Si'
WHERE id_seguidor = '@sofia_ux' AND id_seguido = '@valen_dev';

UPDATE Comentarios
SET texto = 'Excelente setup y flujo'
WHERE id_comentario = 'COM-1';

DELETE FROM Responde_Comentarios
WHERE id_comentario = 'COM-1' AND id_username = '@valen_dev';