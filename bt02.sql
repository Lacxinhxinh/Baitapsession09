CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    email TEXT,
    username TEXT
);

--1
CREATE INDEX idx_users_email_hash
ON users
USING HASH (email);

--2
EXPLAIN
SELECT *
FROM users
WHERE email = 'example@example.com';