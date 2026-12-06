-- Active: 1790280629501@@127.0.0.1@5432@amazonbooks_dbt

--CREATE DATABASE amazonbooks_dbt;

\set ON_ERROR_STOP on
\encoding UTF16

BEGIN;

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.books(
    isbn            TEXT,
    title           TEXT,
    author          TEXT,
    year            TEXT,
    publisher       TEXT,
    _source_file    TEXT DEFAULT 'books.csv',
    _loaded_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS bronze.education_levels(
    education_id    TEXT,
    name            TEXT,
    _source_file    TEXT DEFAULT 'education_levels.csv',
    _loaded_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS bronze.occupations(
    occupation_id   TEXT,
    name            TEXT,
    _source_file    TEXT DEFAULT 'occupations.csv',
    _loaded_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS bronze.ratings(
    isbn            TEXT,
    user_id         TEXT,
    rating          TEXT,
    datetime        TEXT,
    _source_file    TEXT DEFAULT 'ratings.csv',
    _loaded_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS bronze.users(
    user_id         TEXT,
    first_name      TEXT,
    last_name       TEXT,
    age             TEXT,
    gender          TEXT,
    occupation_id   TEXT,
    education_id    TEXT,
    _source_file    TEXT DEFAULT 'users.csv',
    _loaded_at      TIMESTAMPTZ DEFAULT NOW()
);

TRUNCATE bronze.books,
    bronze.education_levels,
    bronze.occupations,
    bronze.ratings,
    bronze.users;

\COPY bronze.books (isbn, title, author, year, publisher)                                       FROM 'data/books.csv' WITH (FORMAT CSV, HEADER TRUE);
\COPY bronze.education_levels (education_id, name)                                              FROM 'data/education_levels.csv' WITH (FORMAT CSV, HEADER TRUE);
\COPY bronze.occupations (occupation_id, name)                                                  FROM 'data/occupations.csv' WITH (FORMAT CSV, HEADER TRUE);
\COPY bronze.ratings (isbn, user_id, rating, datetime)                                          FROM 'data/ratings.csv' WITH (FORMAT CSV, HEADER TRUE);
\COPY bronze.users (user_id, first_name, last_name, age, gender, occupation_id, education_id)   FROM 'data/users.csv' WITH (FORMAT CSV, HEADER TRUE);

COMMIT;