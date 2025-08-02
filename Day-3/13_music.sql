-- Total plays per song
SELECT s.song_id, s.title, COUNT(p.play_id) AS total_plays
FROM songs s
JOIN plays p ON s.song_id = p.song_id
GROUP BY s.song_id, s.title;

-- Average play duration per genre
SELECT s.genre, AVG(p.duration) AS avg_play_duration
FROM songs s
JOIN plays p ON s.song_id = p.song_id
GROUP BY s.genre;

-- Artists with songs played > 1,000 times
SELECT a.artist_id, a.name, COUNT(p.play_id) AS total_plays
FROM artists a
JOIN songs s ON a.artist_id = s.artist_id
JOIN plays p ON s.song_id = p.song_id
GROUP BY a.artist_id, a.name
HAVING COUNT(p.play_id) > 1000;

-- INNER JOIN: songs ↔ plays
SELECT s.title, p.play_id, p.duration
FROM songs s
INNER JOIN plays p ON s.song_id = p.song_id;

-- RIGHT JOIN: listeners ↔ plays
SELECT l.name AS listener_name, p.play_id, p.duration
FROM listeners l
RIGHT JOIN plays p ON l.listener_id = p.listener_id;

-- SELF JOIN to list listeners who play similar genres
SELECT l1.name AS listener1, l2.name AS listener2, s.genre
FROM plays p1
JOIN songs s ON p1.song_id = s.song_id
JOIN plays p2 ON p1.song_id = p2.song_id AND p1.listener_id <> p2.listener_id
JOIN listeners l1 ON p1.listener_id = l1.listener_id
JOIN listeners l2 ON p2.listener_id = l2.listener_id
GROUP BY l1.name, l2.name, s.genre;
