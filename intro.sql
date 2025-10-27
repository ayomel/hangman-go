-- CREATE TABLE IF NOT EXISTS users (
--   id INTEGER PRIMARY KEY, 
--   name TEXT NOT NULL,
--   username TEXT NOT NULL UNIQUE,
--   email TEXT,
--   age INTEGER,
--   created_at DATETIME DEFAULT CURRENT_TIMESTAMP
-- );

-- ALTER TABLE users ADD COLUMN status TEXT;

-- DROP TABLE users

-- INSERT INTO users (name, username) VALUES ('Melverton Hunter', 'Mel')

-- SELECT * from users

-- INSERT INTO users (name, username) VALUES
-- ('Skylar Diggins', 'Skylar'),
-- ('Jaden Cole', 'JadenC'),
-- ('Maya Rivera', 'MayaR'),
-- ('Elias Novak', 'EliN'),
-- ('Tiana Brooks', 'TiaB'),
-- ('Zane Carter', 'ZCarter');

-- SELECT * FROM users
-- LIMIT 2;

-- UPDATE users SET email = 'huntermelverton@gmail.com' WHERE id = 1

-- DELETE from users WHERE id = 2

-- CREATE TABLE IF NOT EXISTS posts (
--   id INTEGER PRIMARY KEY,
--   user_id INTEGER REFERENCES users(id), -- foreign key
--   title TEXT NOT NULL,
--   body TEXT NOT NULL
-- );

-- INSERT INTO posts (user_id, title, body) VALUES
-- (1, 'Learning Go', 'Just started learning Golang today — loving the simplicity!'),
-- (2, 'Weekend Plans', 'Thinking about taking a hike and coding by the lake.'),
-- (3, 'Favorite Framework', 'Gin has been my favorite Go web framework so far.'),
-- (4, 'My first post', 'More information about myself'),
-- (5, 'Daily Routine', 'Coffee, code, walk Luna, repeat.'),
-- (6, 'Tech Stack Goals', 'Next goal: deploy a Go + React full-stack app on Render.'),
-- (7, 'Motivation', 'Keep building, even when no one’s watching.');


-- CREATE VIEW posts_info AS
--   SELECT p.body, u.username from posts p 
--   JOIN users u on p.user_id = u.id;

-- SELECT * from posts_info WHERE username = 'MayaR'