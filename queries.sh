#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"

# Total goals scored in all games
echo "$($PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games;")"

# Average goals by winning teams (2 decimals)
echo "$($PSQL "SELECT ROUND(AVG(winner_goals)::numeric, 2) FROM games;")"

# Maximum goals scored in a single game by one team
echo "$($PSQL "SELECT MAX(GREATEST(winner_goals, opponent_goals)) FROM games;")"

# Number of games where the winner scored more than 2 goals
echo "$($PSQL "SELECT COUNT(*) FROM games WHERE winner_goals > 2;")"

# Winner of the 2018 final
echo "$($PSQL "SELECT t.name FROM games g JOIN teams t ON g.winner_id = t.team_id WHERE g.year = 2018 AND g.round = 'Final';")"

# Teams who played in 2014 Round of 16 (alphabetically)
echo "$($PSQL "SELECT DISTINCT t.name
FROM games g
JOIN teams t ON t.team_id = g.winner_id OR t.team_id = g.opponent_id
WHERE g.year = 2014
ORDER BY t.name;")"

# All winning teams, alphabetically
echo "$($PSQL "SELECT DISTINCT t.name
FROM games g
JOIN teams t ON g.winner_id = t.team_id
ORDER BY t.name;")"

# Year and champions
echo "$($PSQL "SELECT g.year || '|' || t.name
FROM games g
JOIN teams t ON g.winner_id = t.team_id
WHERE g.round = 'Final'
GROUP BY g.year, t.name
ORDER BY g.year;")"

