-- 1. Listar todas las canciones con el nombre de su álbum y artista.
SELECT c.titulo_cancion, a.titulo_album, ar.nombre_artista
FROM canciones c
JOIN albumes a ON c.id_album = a.id_album
JOIN artistas ar ON a.id_artista = ar.id_artista;

-- 2. Mostrar usuarios y el plan al que están suscritos.
SELECT u.nombre_usuario, p.id_plan, p.nombre_plan AS suscripcion
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
JOIN planes p ON s.id_plan = p.id_plan;

-- 3. Ver playlists de cada usuario junto con cuántas canciones contiene.
SELECT pl.nombre_playlist, u.nombre_usuario,
       COUNT(pc.id_cancion) AS cantidad_canciones
       FROM playlists pl
       JOIN usuarios u ON pl.id_usuario = u.id_usuario
       LEFT JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
       GROUP BY pl.id_playlist, pl.nombre_playlist, pl.id_usuario, u.nombre_usuario;
       
-- 4. Listar historial de reproducción con nombre de usuario y canción.
SELECT h.id_historial, h.fecha_reproduccion, u.nombre_usuario, c.titulo_cancion
FROM historial_reproduccion h
JOIN usuarios u ON h.id_usuario = u.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion
ORDER BY h.fecha_reproduccion;


-- 5. Mostrar canciones y si tienen “likes”, junto con el usuario que dio like.
SELECT c.titulo_cancion, l.id_like, u.nombre_usuario
FROM canciones c
LEFT JOIN likes l ON c.id_cancion = l.id_cancion
LEFT JOIN usuarios u ON l.id_usuario = u.id_usuario
ORDER BY c.id_cancion;

-- 6. Usuarios que tienen más de 1 playlist. -- NO DA NADA XQ CADA USUARIO TIENE UNA PLAYLIST
SELECT u.id_usuario, u.nombre_usuario, COUNT(pl.id_playlist) AS num_playlists
FROM usuarios u
JOIN playlists pl ON u.id_usuario = pl.id_usuario
GROUP BY u.id_usuario, u.nombre_usuario
HAVING COUNT(pl.id_playlist) > 1;

-- 7. Canciones con más reproducciones que el promedio global.
SELECT c.titulo_cancion, c.num_reproducciones
FROM canciones c
WHERE c.num_reproducciones > (
    SELECT AVG(num_reproducciones) 
    FROM canciones
)
ORDER BY c.num_reproducciones DESC;
    
-- 8. Artistas con al menos un álbum que tenga más de 3 canciones.
SELECT DISTINCT ar.nombre_artista
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
GROUP BY ar.id_artista, ar.nombre_artista, al.id_album
HAVING COUNT(c.id_cancion) > 3;

-- 9. Usuarios que dieron like a la canción más popular. 
SELECT 
  u.nombre_usuario, l.id_cancion, c.titulo_cancion
FROM likes l
JOIN usuarios u ON l.id_usuario = u.id_usuario
JOIN canciones c ON l.id_cancion = c.id_cancion
WHERE l.id_cancion = (
  SELECT id_cancion 
  FROM canciones
  ORDER BY num_reproducciones DESC 
  LIMIT 1
);

-- 10. Canciones reproducidas por más de 2 usuarios distintos.
SELECT c.titulo_cancion, COUNT(DISTINCT h.id_usuario) AS oyentes_distintos
FROM canciones c
JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
GROUP BY c.id_cancion, c.titulo_cancion
HAVING COUNT(DISTINCT h.id_usuario) > 2;

-- 11. Top 5 canciones más reproducidas.
SELECT titulo_cancion, num_reproducciones
FROM canciones
ORDER BY num_reproducciones DESC
LIMIT 5;

-- 12. Cantidad total de likes por artista.
SELECT ar.id_artista, ar.nombre_artista, COUNT(l.id_like) AS total_likes
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
LEFT JOIN likes l ON c.id_cancion = l.id_cancion
GROUP BY ar.id_artista, ar.nombre_artista;

-- 13. Promedio de duración de canciones por género.
SELECT al.genero, AVG(c.duracion_seg) AS duracion_promedio_seg
FROM canciones c
JOIN albumes al ON c.id_album = al.id_album
GROUP BY al.genero
ORDER BY duracion_promedio_seg DESC;

-- 14. Número de usuarios suscritos a cada plan.
SELECT p.nombre_plan, COUNT(s.id_subscripcion) AS num_suscriptores
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.id_plan, p.nombre_plan;

-- 15. El usuario con más reproducciones en el historial.
SELECT u.nombre_usuario, COUNT(h.id_historial) AS total_reproducciones
FROM usuarios u
JOIN historial_reproduccion h ON u.id_usuario = h.id_usuario
GROUP BY u.id_usuario, u.nombre_usuario
ORDER BY total_reproducciones DESC;

-- 16. Las 10 canciones más reproducidas.
SELECT titulo_cancion, num_reproducciones
FROM canciones
ORDER BY num_reproducciones DESC
LIMIT 10;

-- 17. Usuarios que tienen plan activo.
SELECT u.id_usuario, u.nombre_usuario, p.nombre_plan, s.estado_s, s.fecha_inicio_s, s.fecha_fin_s
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
JOIN planes p ON s.id_plan = p.id_plan
WHERE s.estado_s = 'activa';

-- 18. Listar las playlists con su cantidad respectiva de canciones.
SELECT pl.id_playlist, pl.nombre_playlist, 
	COUNT(pc.id_cancion) AS cantidad_canciones
FROM playlists pl
LEFT JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist 
GROUP BY pl.id_playlist, pl.nombre_playlist;

-- 19.Listar las canciones reproducidas el último mes
SELECT c.titulo_cancion, h.fecha_reproduccion
FROM historial_reproduccion h
JOIN canciones c ON h.id_cancion = c.id_cancion
WHERE h.fecha_reproduccion >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

SELECT fecha_reproduccion
FROM historial_reproduccion;

-- 20. Usuarios que escucharon un mismo artista más de 2 veces.
SELECT h.id_usuario, u.nombre_usuario, ar.id_artista, ar.nombre_artista, COUNT(*) AS veces
FROM historial_reproduccion h
JOIN canciones c ON h.id_cancion = c.id_cancion
JOIN albumes al ON c.id_album = al.id_album
JOIN artistas ar ON al.id_artista = ar.id_artista
JOIN usuarios u ON h.id_usuario = u.id_usuario
GROUP BY h.id_usuario, u.nombre_usuario, ar.id_artista, ar.nombre_artista
HAVING COUNT(*) > 2;

-- 21. Canciones con duración mayor al promedio.
SELECT id_cancion, titulo_cancion, duracion_seg
FROM canciones
WHERE duracion_seg > (SELECT AVG(duracion_seg) FROM canciones);

-- 22. Álbum con más reproducciones totales.
SELECT al.id_album, al.titulo_album, ar.nombre_artista,
       SUM(c.num_reproducciones) AS total_reproducciones_album
FROM albumes al
JOIN canciones c ON al.id_album = c.id_album
JOIN artistas ar ON al.id_artista = ar.id_artista
GROUP BY al.id_album, al.titulo_album, ar.nombre_artista
ORDER BY total_reproducciones_album DESC
LIMIT 1;

-- 23. Género musical más popular según reproducciones.
SELECT al.genero, SUM(c.num_reproducciones) AS reproducciones_totales
FROM albumes al
JOIN canciones c ON al.id_album = c.id_album
GROUP BY al.genero
ORDER BY reproducciones_totales DESC
LIMIT 1;

-- 24. Usuario con más likes dados.
SELECT u.id_usuario, u.nombre_usuario, COUNT(l.id_like) AS likes_dados
FROM usuarios u
JOIN likes l ON u.id_usuario = l.id_usuario
GROUP BY u.id_usuario, u.nombre_usuario
ORDER BY likes_dados DESC
LIMIT 1;

-- 25. Canciones que nunca han sido reproducidas.
SELECT c.id_cancion, c.titulo_cancion
FROM canciones c
LEFT JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
WHERE h.id_historial IS NULL;

-- 26. Playlists con canciones de más de 2 géneros diferentes.
SELECT pl.id_playlist, pl.nombre_playlist, COUNT(DISTINCT al.genero) AS num_generos
FROM playlists pl
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
JOIN canciones c ON pc.id_cancion = c.id_cancion
JOIN albumes al ON c.id_album = al.id_album
GROUP BY pl.id_playlist, pl.nombre_playlist
HAVING COUNT(DISTINCT al.genero) > 2;

-- 27. Usuarios que escucharon canciones de al menos 3 artistas distintos.
SELECT h.id_usuario, u.nombre_usuario, COUNT(DISTINCT ar.id_artista) AS artistas_distintos
FROM historial_reproduccion h
JOIN canciones c ON h.id_cancion = c.id_cancion
JOIN albumes al ON c.id_album = al.id_album
JOIN artistas ar ON al.id_artista = ar.id_artista
JOIN usuarios u ON h.id_usuario = u.id_usuario
GROUP BY h.id_usuario, u.nombre_usuario
HAVING COUNT(DISTINCT ar.id_artista) >= 3;

-- 28. Ranking de artistas por número de oyentes únicos.
SELECT ar.id_artista, ar.nombre_artista, COUNT(DISTINCT h.id_usuario) AS oyentes_unicos
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
JOIN historial_reproduccion h ON c.id_cancion = h.id_cancion
GROUP BY ar.id_artista, ar.nombre_artista
ORDER BY oyentes_unicos DESC;

-- 29. Plan con mayor ingreso generado (precio * suscriptores).
SELECT p.nombre_plan, p.precio, COUNT(s.id_subscripcion) AS suscriptores,
       (p.precio * COUNT(s.id_subscripcion)) AS ingreso_estimado
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.id_plan, p.nombre_plan, p.precio
ORDER BY ingreso_estimado DESC
LIMIT 1;

-- 30. Canciones agregadas a playlists en los últimos 7 días.
SELECT DISTINCT pl.id_playlist, pl.nombre_playlist, c.id_cancion, c.titulo_cancion
FROM playlists pl
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
JOIN canciones c ON pc.id_cancion = c.id_cancion
WHERE pl.fecha_creacion_pl >= DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY);

-- 31. Listar los 5 artistas con mayor cantidad de canciones en la plataforma.
SELECT ar.nombre_artista, COUNT(c.id_cancion) AS num_canciones
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
GROUP BY ar.id_artista, ar.nombre_artista
ORDER BY num_canciones DESC
LIMIT 5;

-- 32. Mostrar los álbumes lanzados después del año 2020 junto con su artista.
SELECT al.titulo_album, al.fecha_lanzamiento, ar.id_artista, ar.nombre_artista
FROM albumes al
JOIN artistas ar ON al.id_artista = ar.id_artista
WHERE al.fecha_lanzamiento > '2020-12-31';

-- 33. Obtener los usuarios que nunca han creado una playlist.
SELECT u.id_usuario, u.nombre_usuario
FROM usuarios u
LEFT JOIN playlists pl ON u.id_usuario = pl.id_usuario
WHERE pl.id_playlist IS NULL;

-- 34. Canciones en más de 2 playlists distintas
SELECT c.id_cancion, c.titulo_cancion, COUNT(DISTINCT pc.id_playlist) AS veces_en_playlists
FROM canciones c
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
GROUP BY c.id_cancion
HAVING COUNT(DISTINCT pc.id_playlist) >= 2;

-- 35. Artistas con canciones > 1000 reproducciones
SELECT DISTINCT ar.id_artista, ar.nombre_artista
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
WHERE c.num_reproducciones > 1000;

-- 36. Top 3 usuarios con más canciones reproducidas
SELECT u.id_usuario, u.nombre_usuario, COUNT(h.id_historial) AS reproducciones_totales
FROM usuarios u
JOIN historial_reproduccion h ON u.id_usuario = h.id_usuario
GROUP BY u.id_usuario, u.nombre_usuario
ORDER BY reproducciones_totales DESC
LIMIT 3;

-- 37. Playlists que contienen al menos una canción de cada género existente
-- (no hay ninguna playlist que cumpla la condición)
SELECT pl.id_playlist, pl.nombre_playlist
FROM playlists pl
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
JOIN canciones c ON pc.id_cancion = c.id_cancion
JOIN albumes al ON c.id_album = al.id_album
GROUP BY pl.id_playlist, pl.nombre_playlist
HAVING COUNT(DISTINCT al.genero) = (
  SELECT COUNT(DISTINCT genero) FROM albumes
);

-- 38. Usuarios con suscripción vencida
SELECT u.id_usuario, u.nombre_usuario, s.id_subscripcion, s.fecha_fin_s, s.estado_s
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
WHERE s.estado_s = 'expirada' OR (s.fecha_fin_s IS NOT NULL AND s.fecha_fin_s < CURRENT_DATE);

-- 39. Canciones con likes de más de 3 usuarios diferentes
SELECT c.id_cancion, c.titulo_cancion, COUNT(DISTINCT l.id_usuario) AS num_usuarios_like
FROM canciones c
JOIN likes l ON c.id_cancion = l.id_cancion
GROUP BY c.id_cancion, c.titulo_cancion
HAVING COUNT(DISTINCT l.id_usuario) >=3;

-- 40. Álbumes con duración promedio de sus canciones
SELECT al.id_album, al.titulo_album, ROUND(AVG(c.duracion_seg)) AS duracion_promedio_seg
FROM albumes al
JOIN canciones c ON al.id_album = c.id_album
GROUP BY al.id_album, al.titulo_album;

-- 41. Artistas sin ningún álbum
SELECT ar.id_artista, ar.nombre_artista
FROM artistas ar
LEFT JOIN albumes al ON ar.id_artista = al.id_artista
WHERE al.id_album IS NULL;

-- 42. Usuarios que nunca han dado like
SELECT u.id_usuario, u.nombre_usuario
FROM usuarios u
LEFT JOIN likes l ON u.id_usuario = l.id_usuario
WHERE l.id_like IS NULL;

-- 43. Canción más reproducida por cada usuario
SELECT t.id_usuario, u.nombre_usuario, t.id_cancion, c.titulo_cancion, t.cnt
FROM (
  SELECT h.id_usuario, h.id_cancion, COUNT(*) AS cnt,
         ROW_NUMBER() OVER (PARTITION BY h.id_usuario ORDER BY COUNT(*) DESC) AS rn
  FROM historial_reproduccion h
  GROUP BY h.id_usuario, h.id_cancion
) t
JOIN usuarios u ON t.id_usuario = u.id_usuario
JOIN canciones c ON t.id_cancion = c.id_cancion
WHERE t.rn = 1;

-- 44. Top 5 canciones más agregadas a playlists
SELECT c.id_cancion, c.titulo_cancion, COUNT(pc.id_playlist) AS veces_en_playlists
FROM canciones c
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
GROUP BY c.id_cancion, c.titulo_cancion
ORDER BY veces_en_playlists DESC
LIMIT 5;

-- 45. Plan con menor número de usuarios suscritos
SELECT p.id_plan, p.nombre_plan, COUNT(s.id_subscripcion) AS num_suscriptores
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.id_plan, p.nombre_plan
ORDER BY num_suscriptores ASC
LIMIT 1;

-- 46. Canciones reproducidas por usuarios de España 
SELECT DISTINCT c.id_cancion, c.titulo_cancion, u.pais, u.nombre_usuario, h.fecha_reproduccion
FROM historial_reproduccion h
JOIN usuarios u ON h.id_usuario = u.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion
WHERE u.pais = 'España' 
ORDER BY h.fecha_reproduccion DESC;

-- 47. Artistas cuyo género coincide con el género más popular en reproducciones
SELECT a.id_artista, a.nombre_artista, a.pais_artista, a.genero_principal, SUM(c.num_reproducciones) AS total_reproducciones
FROM artistas a
JOIN albumes al ON a.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
WHERE a.genero_principal = (
        SELECT al2.genero
    FROM canciones c2
    JOIN albumes al2 ON c2.id_album = al2.id_album
    GROUP BY al2.genero
    ORDER BY SUM(c2.num_reproducciones) DESC
    LIMIT 1
)
GROUP BY a.id_artista, a.nombre_artista, a.pais_artista, a.genero_principal
ORDER BY total_reproducciones DESC;

-- 48. Usuarios con al menos una playlist con más de 3 canciones
SELECT DISTINCT u.id_usuario, u.nombre_usuario
FROM usuarios u
JOIN playlists pl ON u.id_usuario = pl.id_usuario
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY u.id_usuario, u.nombre_usuario, pl.id_playlist
HAVING COUNT(pc.id_cancion) >= 3;

-- 49. Usuarios que comparten canciones en común en sus playlists
SELECT DISTINCT p1.usuario_id AS usuario_a, u1.nombre_usuario AS nombre_a,
       p2.usuario_id AS usuario_b, u2.nombre_usuario AS nombre_b,
       pc.id_cancion
       FROM (
  SELECT pl.id_playlist, pl.id_usuario AS usuario_id, pc.id_cancion
  FROM playlists pl
  JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
) pc
JOIN (
  SELECT pl.id_playlist, pl.id_usuario AS usuario_id, pc.id_cancion
  FROM playlists pl
  JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
) p1 ON pc.id_cancion = p1.id_cancion
JOIN (
  SELECT pl.id_playlist, pl.id_usuario AS usuario_id, pc.id_cancion
  FROM playlists pl
  JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
) p2 ON pc.id_cancion = p2.id_cancion AND p1.usuario_id < p2.usuario_id
JOIN usuarios u1 ON p1.usuario_id = u1.id_usuario
JOIN usuarios u2 ON p2.usuario_id = u2.id_usuario
LIMIT 100;

-- 50. Artistas con canciones en playlists de más de 5 usuarios diferentes
SELECT ar.id_artista, ar.nombre_artista, COUNT(DISTINCT pl.id_usuario) AS usuarios_que_tienen_canciones
FROM artistas ar
JOIN albumes al ON ar.id_artista = al.id_artista
JOIN canciones c ON al.id_album = c.id_album
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
JOIN playlists pl ON pc.id_playlist = pl.id_playlist
GROUP BY ar.id_artista, ar.nombre_artista
HAVING COUNT(DISTINCT pl.id_usuario) > 5;