-- Таблица пользователей
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

-- Таблица проектов
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT
);

-- Таблица задач
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    assignee_id INTEGER NOT NULL REFERENCES users(id),
    title TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'Новая',
    created_at DATE NOT NULL DEFAULT CURRENT_DATE
);

-- Заполнение таблиц тестовыми данными
INSERT INTO users (username, email) VALUES
('ivanov', 'ivanov@example.com'),
('petrov', 'petrov@example.com'),
('smirnov', 'smirnov@example.com');

INSERT INTO projects (name, description) VALUES
('Сайт магазина', 'Разработка интернет-магазина украшений'),
('Мобильное приложение', 'Приложение для учёта расходов');

INSERT INTO tasks (project_id, assignee_id, title, status) VALUES
(1, 1, 'Сверстать главную страницу', 'В работе'),
(1, 2, 'Настроить базу данных', 'Новая'),
(2, 3, 'Разработать дизайн', 'Завершена'),
(2, 1, 'Написать API', 'Новая');