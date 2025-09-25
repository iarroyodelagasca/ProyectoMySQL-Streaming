CREATE DATABASE streaming_musical;
USE streaming_musical;
 
-- 1.Creación de la tabla de usuarios
CREATE TABLE usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nombre_usuario VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  pais VARCHAR(50),
  fecha_registro DATE
);
 
-- 2.Creación de la tabla de planes
CREATE TABLE planes (
  id_plan INT AUTO_INCREMENT PRIMARY KEY,
  nombre_plan VARCHAR(80) NOT NULL,
  precio DECIMAL(4,2) NOT NULL,
  descripcion VARCHAR(255)
);
 
-- 3.Creación de la tabla de subscripciones
CREATE TABLE suscripciones (
  id_subscripcion INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  id_plan INT NOT NULL,
  fecha_inicio_s DATE NOT NULL,
  fecha_fin_s DATE DEFAULT NULL,
  estado_s VARCHAR(20) NOT NULL,
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
  FOREIGN KEY (id_plan) REFERENCES planes(id_plan)
);
 
-- 4.Creación de la tabla de artistas
CREATE TABLE artistas (
  id_artista INT AUTO_INCREMENT PRIMARY KEY,
  nombre_artista VARCHAR(120) NOT NULL,
  pais_artista VARCHAR(50),
  genero_principal VARCHAR(50)
);
 
-- 5.Creación de la tabla de albumes
CREATE TABLE albumes (
  id_album INT AUTO_INCREMENT PRIMARY KEY,
  id_artista INT NOT NULL,
  titulo_album VARCHAR(150) NOT NULL,
  fecha_lanzamiento DATE,
  genero VARCHAR(50),
  FOREIGN KEY (id_artista) REFERENCES artistas(id_artista)
);
 
-- 6.Creación de la tabla de canciones
CREATE TABLE canciones (
  id_cancion INT AUTO_INCREMENT PRIMARY KEY,
  id_album INT NOT NULL,
  titulo_cancion VARCHAR(150) NOT NULL,
  duracion_seg INT NOT NULL,
  num_reproducciones INT DEFAULT 0,
  FOREIGN KEY (id_album) REFERENCES albumes(id_album)
);
 
-- 7.Creación de la tabla de playlists
CREATE TABLE playlists (
  id_playlist INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  nombre_playlist VARCHAR(150),
  fecha_creacion_pl DATE,
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);
 
-- 8.Creación de la tabla que relaciona playlist y canciones
CREATE TABLE playlist_canciones (
  id_playlist INT NOT NULL,
  id_cancion INT NOT NULL,
  posicion_playlist INT DEFAULT NULL,
  PRIMARY KEY (id_playlist, id_cancion),
  FOREIGN KEY (id_playlist) REFERENCES playlists(id_playlist),
  FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);
 
-- 9.Creación de la tabla historial reproduccion
CREATE TABLE historial_reproduccion (
  id_historial INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  id_cancion INT NOT NULL,
  fecha_reproduccion DATETIME NOT NULL,
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
  FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);
 
-- 10.Creación de la tabla likes
CREATE TABLE likes (
  id_like INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  id_cancion INT NOT NULL,
  fecha_like DATE,
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
  FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);
INSERT INTO usuarios (nombre_usuario, email, pais, fecha_registro) VALUES
('Alicia Martínez','alicia@email.com','España','2023-02-10'),
('Bruno García','bruno@email.com','México','2022-11-05'),
('Carla López','carla@email.com','Argentina','2021-07-20'),
('Daniel Ruiz','daniel@email.com','España','2024-01-16'),
('Elena Torres','elena@email.com','Chile','2023-12-01'),
('Fernando Silva','fernando@email.com','Portugal','2022-05-30'),
('Gabriela Soto','gabriela@email.com','Colombia','2021-09-12'),
('Héctor Jiménez','hector@email.com','España','2020-03-03'),
('Irene Navarro','irene@email.com','Perú','2024-04-22'),
('Javier Morales','javier@email.com','España','2023-06-15'),
('Karla Ríos','karla@email.com','México','2022-08-08'),
('Luis Fernández','luis@email.com','España','2021-01-10'),
('María Ortega','maria@email.com','Uruguay','2020-10-18'),
('Nicolás Vega','nicolas@email.com','Argentina','2024-02-11'),
('Olga Peña','olga@email.com','Bolivia','2023-03-05');
 
 
INSERT INTO planes (nombre_plan, precio, descripcion) VALUES

('Gratis',0.00,'Plan gratuito con anuncios limitados'),
('Básico',4.99,'Escucha ilimitada en calidad estándar'),
('Premium',9.99,'Sin anuncios, calidad alta'),
('Estudiante',4.49,'Descuento para estudiantes'),
('Familiar',14.99,'Hasta 6 cuentas familiares'),
('HiFi',14.99,'Audio en alta fidelidad'),
('Prueba 1 mes',0.00,'Prueba de 1 mes gratis'),
('Premium Plus',12.99,'Premium con contenido exclusivo'),
('Solo Podcast',3.99,'Acceso a podcasts premium'),
('Regional Básico',3.99,'Plan básico para mercados locales'),
('Ad-lite',2.99,'Menos anuncios y funciones básicas'),
('Premium Anual',99.99,'Pago anual con precio reducido'),
('Dúo',12.99,'Para 2 cuentas compartidas'),
('Premium Estudiante',5.99,'Estudiante con extras'),
('Familiar Premium',16.99,'Family con calidad HIFI');
 
INSERT INTO suscripciones (id_usuario, id_plan, fecha_inicio_s, fecha_fin_s, estado_s) VALUES

(1,3,'2024-01-01',NULL,'activa'),
(2,2,'2023-11-05','2024-11-05','expirada'),
(3,1,'2024-03-01',NULL,'gratis'),
(4,3,'2024-01-16',NULL,'activa'),
(5,2,'2023-12-01',NULL,'activa'),
(6,1,'2022-05-30',NULL,'gratis'),
(7,3,'2021-09-12',NULL,'activa'),
(8,2,'2020-03-03','2021-03-03','expirada'),
(9,3,'2024-04-22',NULL,'activa'),
(10,1,'2023-06-15',NULL,'gratis'),
(11,2,'2022-08-08','2023-08-08','expirada'),
(12,3,'2021-01-10',NULL,'activa'),
(13,1,'2020-10-18',NULL,'gratis'),
(14,2,'2024-02-11',NULL,'activa'),
(15,3,'2023-03-05','2024-03-05','cancelada');
 
INSERT INTO artistas (nombre_artista, pais_artista, genero_principal) VALUES

('The Sunrises','USA','Pop'),
('Luna Roja','España','Flamenco Fusion'),
('Ocean Beats','UK','Electronic'),
('Café Central','Argentina','Rock'),
('Monte Verde','Brasil','MPB'),
('City Lights','Canadá','Indie'),
('Desert Wind','Marruecos','World'),
('Aurora','Suecia','Synthpop'),
('Río Azul','Chile','Latin'),
('Neon Drive','Alemania','Electronic'),
('Estrella Sol','España','Pop'),
('Bosque Vivo','Brasil','Folk'),
('Cielo Gris','Argentina','Rock'),
('Mar Profundo','Chile','Jazz'),
('Llama Azul','México','Indie');
 
 
INSERT INTO albumes (id_artista, titulo_album, fecha_lanzamiento, genero) VALUES

(1,'Morning Glory','2020-03-01','Pop'),
(1,'Evening Light','2021-05-12','Pop'),
(1,'Sunset Dreams','2022-06-01','Pop'),
(1,'Nightfall','2022-11-20','Pop'),
(1,'Dawn','2023-01-15','Pop'),
(2,'Alma y Tierra','2019-06-15','Flamenco Fusion'),
(3,'Deep Waves','2021-11-20','Electronic'),
(4,'Calle y Canto','2018-09-10','Rock'),
(5,'Monte Alto','2022-02-14','MPB'),
(6,'Neon Streets','2023-05-05','Indie'),
(7,'Sands of Time','2017-07-07','World'),
(8,'Polar Lights','2024-01-01','Synthpop'),
(9,'Mar de Abril','2020-08-08','Latin'),
(10,'Circuit Breaker','2019-12-12','Electronic'),
(11,'Sol Brillante','2021-03-03','Pop'),
(12,'Folk Tales','2020-05-05','Folk'),
(13,'Sombras','2018-08-08','Rock'),
(14,'Jazz Nights','2022-02-02','Jazz'),
(15,'Indie Flow','2023-07-07','Indie');
 
 
INSERT INTO canciones (id_album, titulo_cancion, duracion_seg, num_reproducciones) VALUES

(1,'Sunrise Intro',90,1200),
(1,'Daylight',210,5400),
(1,'Evening Glow',185,3200),
(1,'Morning Run',200,4100),
(1,'First Light',180,1500),
(2,'Twilight',200,2500),
(2,'Nightfall',180,1500),
(3,'Waves 01',300,7600),
(3,'Submerge',270,4200),
(3,'Coral Reef',230,1200),
(4,'Avenida',250,2100),
(4,'Puente',220,950),
(5,'Bosque',260,1300),
(6,'Streetlight',230,4100),
(6,'Back Alley',205,900),
(7,'Dune Dance',320,500),
(7,'Caravan',310,600),
(8,'Aurora Rise',270,2900),
(8,'Polar Night',260,1200),
(9,'Olas',240,2100),
(9,'Brisa',200,600),
(10,'Overclock',210,3400),
(10,'Restart',190,800),
(10,'Circuit',220,900),
(11,'Sol Brilla',200,1500),
(12,'Folk Song 1',220,700),
(12,'Folk Song 2',210,500),
(13,'Sombra 1',230,600),
(13,'Sombra 2',220,400),
(14,'Jazz Intro',240,800),
(14,'Jazz Midnight',260,1200),
(15,'Indie Track 1',200,500),
(15,'Indie Track 2',210,600);
 
INSERT INTO playlists (id_usuario, nombre_playlist, fecha_creacion_pl) VALUES

(1,'Morning Vibes','2024-01-01'),
(2,'Workout Mix','2024-02-14'),
(3,'Chill Evening','2023-12-05'),
(4,'Road Trip','2023-07-20'),
(5,'Study Beats','2024-03-10'),
(6,'Party Time','2024-04-01'),
(7,'Acoustic','2023-11-11'),
(8,'Electronic Picks','2024-05-05'),
(9,'Latin Heat','2023-09-09'),
(10,'Indie Gems','2022-10-10'),
(11,'Regional Classics','2024-06-06'),
(12,'Country Roads','2021-08-08'),
(13,'Jazz Nights','2020-06-06'),
(14,'Metal Core','2022-02-02'),
(15,'Reggaeton Flow','2024-07-07');
 
 
INSERT INTO playlist_canciones (id_playlist, id_cancion, posicion_playlist) VALUES

(1,1,1),
(1,2,2),
(1,3,3),
(2,4,1),
(2,5,2),
(2,6,3),
(3,7,1),
(3,8,2),
(3,9,3),
(4,10,1),
(4,11,2),
(4,12,3),
(5,13,1),
(5,14,2),
(5,15,3),
(6,16,1),
(6,17,2),
(6,18,3),
(7,19,1),
(7,20,2),
(7,21,3),
(8,22,1),
(8,23,2),
(8,24,3),
(9,25,1),
(9,26,2),
(9,27,3),
(10,28,1),
(10,29,2),
(10,30,3),
(11,1,1),
(11,4,2),
(11,7,3),
(12,2,1),
(12,5,2),
(12,8,3),
(13,3,1),
(13,6,2),
(13,9,3),
(14,10,1),
(14,13,2),
(14,16,3),
(15,19,1),
(15,22,2),
(15,25,3);
 
INSERT INTO historial_reproduccion (id_usuario, id_cancion, fecha_reproduccion) VALUES
(1,1,'2025-01-01 08:00:00'), (1,2,'2025-01-23 08:05:00'), (1,3,'2025-02-14 08:10:00'),
(3,3,'2025-02-14 09:00:00'), (3,4,'2025-02-20 10:00:00'), (3,5,'2025-03-01 11:00:00'),
(4,4,'2025-03-17 09:00:00'), (4,5,'2025-04-06 09:03:00'), (4,6,'2025-04-09 09:06:00'),
(5,7,'2025-05-10 20:00:00'), (5,8,'2025-05-11 20:05:00'), (5,9,'2025-05-12 20:10:00'),
(6,8,'2025-05-15 20:03:00'), (6,9,'2025-05-16 20:08:00'), (6,10,'2025-05-17 20:12:00'),
(7,9,'2025-05-19 20:06:00'), (7,10,'2025-05-20 20:10:00'), (7,11,'2025-05-21 20:15:00'),
(9,10,'2025-06-27 12:00:00'), (9,11,'2025-06-28 12:05:00'), (9,12,'2025-06-29 12:10:00'),
(10,11,'2025-08-04 12:03:00'), (10,12,'2025-08-05 12:07:00'), (10,13,'2025-08-06 12:10:00'),
(12,12,'2025-08-02 12:06:00'), (12,13,'2025-08-03 12:10:00'), (12,14,'2025-08-04 12:15:00'),
(13,13,'2025-09-01 15:00:00'), (13,14,'2025-09-02 15:05:00'), (13,15,'2025-09-03 15:10:00'),
(14,14,'2025-09-14 15:04:00'), (14,15,'2025-09-17 15:08:00'), (14,1,'2025-09-18 15:10:00');

INSERT INTO likes (id_usuario, id_cancion, fecha_like) VALUES
(1,1,'2025-01-01'), (1,2,'2025-02-24'), (1,3,'2025-03-14'), (1,4,'2025-03-20'),
(3,3,'2025-02-14'), (3,4,'2025-02-20'), (3,5,'2025-03-01'), (3,6,'2025-03-05'),
(4,4,'2025-03-17'), (4,5,'2025-04-29'), (4,6,'2025-04-30'),
(5,6,'2025-04-30'), (5,7,'2025-05-01'), (5,8,'2025-05-02'),
(6,7,'2025-05-01'), (6,8,'2025-05-03'), (6,9,'2025-05-04'),
(7,8,'2025-05-06'), (7,9,'2025-05-07'), (7,10,'2025-05-08'),
(9,9,'2025-07-24'), (9,10,'2025-07-14'), (9,11,'2025-07-20'),
(10,11,'2025-08-04'), (10,12,'2025-08-08'), (10,13,'2025-08-10'),
(12,12,'2025-08-08'), (12,13,'2025-08-09'), (12,14,'2025-08-10'),
(13,13,'2025-08-09'), (13,14,'2025-09-05'), (13,15,'2025-09-06'),
(14,14,'2025-09-05'), (14,15,'2025-09-01'), (14,1,'2025-09-10');
 
 