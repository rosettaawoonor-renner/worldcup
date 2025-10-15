#!/bin/bash

# Run everything in one session
psql --username=freecodecamp --dbname=worldcup <<EOSQL

-- Create a temporary table to load CSV
CREATE TEMP TABLE temp_games(
    year INT,
    round VARCHAR(50),
    winner VARCHAR(50),
    opponent VARCHAR(50),
    winner_goals INT,
    opponent_goals INT
);

-- Import CSV into temp table
\copy temp_games FROM 'games.csv' DELIMITER ',' CSV HEADER;

-- Insert unique teams into teams table
INSERT INTO teams(name)
SELECT DISTINCT winner FROM temp_games
ON CONFLICT (name) DO NOTHING;

INSERT INTO teams(name)
SELECT DISTINCT opponent FROM temp_games
ON CONFLICT (name) DO NOTHING;

-- Insert all games with correct team_id references
INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
SELECT 
    tg.year,
    tg.round,
    (SELECT team_id FROM teams WHERE name = tg.winner),
    (SELECT team_id FROM teams WHERE name = tg.opponent),
    tg.winner_goals,
    tg.opponent_goals
FROM temp_games tg;

-- Drop temporary table
DROP TABLE temp_games;

EOSQL

