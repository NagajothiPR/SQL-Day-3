-- Average calories burned per workout
SELECT w.workout_type, AVG(w.calories_burned) AS avg_calories
FROM workouts w
GROUP BY w.workout_type;

-- Users with > 10 sessions
SELECT u.user_id, u.name, COUNT(w.workout_id) AS session_count
FROM users u
JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id, u.name
HAVING COUNT(w.workout_id) > 10;

-- INNER JOIN users ↔ workouts
SELECT u.name, w.workout_type, w.date
FROM users u
INNER JOIN workouts w ON u.user_id = w.user_id;

-- LEFT JOIN: trainers ↔ users
SELECT t.name AS trainer_name, u.name AS user_name
FROM trainers t
LEFT JOIN users u ON t.trainer_id = u.trainer_id;

-- SELF JOIN to group users with similar goals
SELECT u1.name AS user1, u2.name AS user2, g.goal_type
FROM goals g
JOIN users u1 ON g.user_id = u1.user_id
JOIN users u2 ON g.user_id = u2.user_id AND u1.user_id <> u2.user_id;
