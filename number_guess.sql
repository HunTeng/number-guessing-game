\set ON_ERROR_STOP on
SELECT 'CREATE DATABASE number_guess'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'number_guess') \gexec
\connect number_guess

BEGIN;
CREATE TABLE IF NOT EXISTS users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(22) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS games (
  game_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  number_of_guesses INTEGER NOT NULL CHECK (number_of_guesses > 0)
);
COMMIT;
