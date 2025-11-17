--CREAR BASE DE DATOS 

CREATE DATABASE desafio3_carla_zuniga_123;

--TABLA USUARIOS –

CREATE TABLE usuarios ( id SERIAL PRIMARY KEY, email VARCHAR(100) UNIQUE
NOT NULL, nombre VARCHAR(50) NOT NULL, apellido VARCHAR(50) NOT NULL,
rol VARCHAR(20) NOT NULL );

--TABLA POSTS -

CREATE TABLE posts ( id SERIAL PRIMARY KEY, titulo VARCHAR(150) NOT NULL,
contenido TEXT NOT NULL, fecha_creacion TIMESTAMP NOT NULL DEFAULT
NOW(), fecha_actualizacion TIMESTAMP NOT NULL DEFAULT NOW(), destacado
BOOLEAN, usuario_id BIGINT REFERENCES usuarios(id) );

--TABLA COMENTARIOS -

CREATE TABLE comentarios ( id SERIAL PRIMARY KEY, contenido TEXT NOT
NULL, fecha_creacion TIMESTAMP NOT NULL DEFAULT NOW(), usuario_id BIGINT
REFERENCES usuarios(id), post_id BIGINT REFERENCES posts(id) );

--INSERTAR USUARIOS – 

INSERT INTO usuarios (email, nombre, apellido, rol) VALUES
('admin@mail.com', 'Ana', 'Admin', 'administrador'), ('user1@mail.com',
'Luis', 'Pérez', 'usuario'), ('user2@mail.com', 'Carla', 'Zúñiga',
'usuario'), ('user3@mail.com', 'Marco', 'Gómez', 'usuario'),
('user4@mail.com', 'Elena', 'Rojas', 'usuario');

--INSERTAR POSTS –  


INSERT INTO posts (titulo, contenido, destacado, usuario_id) VALUES ('Post
Admin 1', 'Contenido del post 1', TRUE, 1), ('Post Admin 2', 'Contenido
del post 2', FALSE, 1), ('Post User 1', 'Contenido del post 3', TRUE,
2), ('Post User 2', 'Contenido del post 4', FALSE, 3), ('Post Sin
Autor', 'Contenido del post 5', FALSE, NULL);

--INSERTAR COMENTARIOS – 

INSERT INTO comentarios (contenido, usuario_id, post_id) VALUES
('Comentario 1', 1, 1), ('Comentario 2', 2, 1), ('Comentario 3', 3, 1),
('Comentario 4', 1, 2), ('Comentario 5', 2, 2);

--CONSULTAS REQUERIDAS – 

 2. Cruce usuarios + posts 

 SELECT u.nombre, u.email, p.titulo,
 p.contenido FROM usuarios u JOIN posts p ON u.id = p.usuario_id;

 3. Posts escritos por administradores 
 
 SELECT p.id, p.titulo,
 p.contenido FROM posts p JOIN usuarios u ON p.usuario_id = u.id WHERE
 u.rol = 'administrador';

 4. Cantidad de posts por usuario 

 SELECT u.id, u.email, COUNT(p.id) AS
 cantidad_posts FROM usuarios u LEFT JOIN posts p ON u.id = p.usuario_id
 GROUP BY u.id, u.email ORDER BY cantidad_posts DESC;

 5. Usuario que ha creado más posts 
 SELECT u.email FROM usuarios u JOIN
 posts p ON u.id = p.usuario_id GROUP BY u.email ORDER BY COUNT(p.id)
 DESC LIMIT 1;

 6. Fecha del último post por usuario 
 SELECT u.id, u.email,
 MAX(p.fecha_creacion) AS ultimo_post FROM usuarios u LEFT JOIN posts p
 ON u.id = p.usuario_id GROUP BY u.id, u.email;

 7. Post con más comentarios 
 SELECT p.titulo, p.contenido FROM posts p
 JOIN comentarios c ON p.id = c.post_id GROUP BY p.id ORDER BY
 COUNT(c.id) DESC LIMIT 1;

 8. Posts + comentarios + email del autor 
 SELECT p.titulo, p.contenido
 AS contenido_post, c.contenido AS comentario, u.email FROM posts p LEFT
 JOIN comentarios c ON p.id = c.post_id LEFT JOIN usuarios u ON
 c.usuario_id = u.id ORDER BY p.id, c.id;

 9. Último comentario de cada usuario 
 SELECT u.id, u.email, (SELECT
 contenido FROM comentarios c2 WHERE c2.usuario_id = u.id ORDER BY
 fecha_creacion DESC LIMIT 1) AS ultimo_comentario FROM usuarios u;

 10. Usuarios sin comentarios 
 SELECT u.email FROM usuarios u LEFT JOIN
 comentarios c ON u.id = c.usuario_id GROUP BY u.email HAVING COUNT(c.id)
 = 0;
