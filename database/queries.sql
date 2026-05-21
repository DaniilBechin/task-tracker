-- 1. SELECT с условием
SELECT * FROM tasks WHERE status = 'Новая';

-- 2. INSERT
INSERT INTO tasks (project_id, assignee_id, title, status)
VALUES (1, 3, 'Протестировать форму заказа', 'Новая');

-- 3. UPDATE
UPDATE tasks SET status = 'В работе' WHERE id = 2;

-- 4. DELETE
DELETE FROM tasks WHERE id = 4;

-- 5. SELECT с JOIN
SELECT tasks.title, users.username, projects.name, tasks.status
FROM tasks
JOIN users ON tasks.assignee_id = users.id
JOIN projects ON tasks.project_id = projects.id;