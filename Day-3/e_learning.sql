-- Total enrollments per course
SELECT c.course_id, c.title, COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title;

-- Average completion rate per instructor
SELECT i.instructor_id, i.name, AVG(e.completion_rate) AS avg_completion_rate
FROM instructors i
JOIN courses c ON i.instructor_id = c.instructor_id
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY i.instructor_id, i.name;

-- Courses with more than 20 completions
SELECT c.course_id, c.title, COUNT(e.enrollment_id) AS completions
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.completed = TRUE
GROUP BY c.course_id, c.title
HAVING COUNT(e.enrollment_id) > 20;

-- INNER JOIN users and courses (via enrollments)
SELECT u.name AS user_name, c.title AS course_title
FROM users u
INNER JOIN enrollments e ON u.user_id = e.user_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- LEFT JOIN to list courses without enrollments
SELECT c.course_id, c.title, e.enrollment_id
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- SELF JOIN to compare users who completed the same course
SELECT u1.name AS user1, u2.name AS user2, c.title
FROM enrollments e1
JOIN enrollments e2 ON e1.course_id = e2.course_id AND e1.user_id <> e2.user_id AND e1.completed = TRUE AND e2.completed = TRUE
JOIN users u1 ON e1.user_id = u1.user_id
JOIN users u2 ON e2.user_id = u2.user_id
JOIN courses c ON e1.course_id = c.course_id;
