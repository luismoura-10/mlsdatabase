-- MLS Soccer League Database
-- Recreates the database state after the notebook example updates.
PRAGMA foreign_keys = ON;

CREATE TABLE STADIUM (
    stadium_id    INTEGER PRIMARY KEY,
    stadium_name  TEXT NOT NULL UNIQUE,
    city          TEXT NOT NULL,
    state         TEXT NOT NULL,
    capacity      INTEGER NOT NULL CHECK (capacity > 0),
    opened_year   INTEGER NOT NULL CHECK (opened_year BETWEEN 1900 AND 2100)
);

CREATE TABLE TEAM (
    team_id       INTEGER PRIMARY KEY,
    team_name     TEXT NOT NULL UNIQUE,
    city          TEXT NOT NULL,
    conference    TEXT NOT NULL CHECK (conference IN ('Eastern', 'Western')),
    coach_name    TEXT,
    stadium_id    INTEGER NOT NULL UNIQUE REFERENCES STADIUM(stadium_id)
);

CREATE TABLE PLAYER (
    player_id     INTEGER PRIMARY KEY,
    team_id       INTEGER NOT NULL REFERENCES TEAM(team_id),
    first_name    TEXT NOT NULL,
    last_name     TEXT NOT NULL,
    position      TEXT NOT NULL CHECK (position IN ('Goalkeeper', 'Defender', 'Midfielder', 'Forward')),
    jersey_number INTEGER CHECK (jersey_number BETWEEN 1 AND 99),
    nationality   TEXT,
    UNIQUE (team_id, jersey_number)
);

CREATE TABLE MATCH (
    match_id      INTEGER PRIMARY KEY,
    match_date    TEXT NOT NULL,
    home_team_id  INTEGER NOT NULL REFERENCES TEAM(team_id),
    away_team_id  INTEGER NOT NULL REFERENCES TEAM(team_id),
    home_score    INTEGER NOT NULL CHECK (home_score >= 0),
    away_score    INTEGER NOT NULL CHECK (away_score >= 0),
    venue         TEXT NOT NULL,
    CHECK (home_team_id <> away_team_id)
);

CREATE TABLE PLAYER_MATCH_STATS (
    stat_id        INTEGER PRIMARY KEY,
    match_id       INTEGER NOT NULL REFERENCES MATCH(match_id),
    player_id      INTEGER NOT NULL REFERENCES PLAYER(player_id),
    minutes_played INTEGER NOT NULL CHECK (minutes_played BETWEEN 0 AND 120),
    goals          INTEGER NOT NULL DEFAULT 0 CHECK (goals >= 0),
    assists        INTEGER NOT NULL DEFAULT 0 CHECK (assists >= 0),
    yellow_cards   INTEGER NOT NULL DEFAULT 0 CHECK (yellow_cards BETWEEN 0 AND 2),
    red_cards      INTEGER NOT NULL DEFAULT 0 CHECK (red_cards BETWEEN 0 AND 1),
    UNIQUE (match_id, player_id)
);

INSERT INTO STADIUM (stadium_id, stadium_name, city, state, capacity, opened_year) VALUES
    (1, 'Q2 Stadium', 'Austin', 'TX', 22812, 2021),
    (2, 'Toyota Stadium', 'Frisco', 'TX', 20500, 2005),
    (3, 'Shell Energy Stadium', 'Houston', 'TX', 24243, 2012),
    (4, 'Lumen Field', 'Seattle', 'WA', 37722, 2002),
    (5, 'BMO Stadium', 'Los Angeles', 'CA', 24200, 2018);

INSERT INTO TEAM (team_id, team_name, city, conference, coach_name, stadium_id) VALUES
    (1, 'Austin FC', 'Austin', 'Western', 'Nico Estévez', 1),
    (2, 'FC Dallas', 'Frisco', 'Western', 'Eric Quill', 2),
    (3, 'Houston Dynamo FC', 'Houston', 'Western', 'Ben Olsen', 3),
    (4, 'Seattle Sounders FC', 'Seattle', 'Western', 'Brian Schmetzer', 4),
    (5, 'LAFC', 'Los Angeles', 'Western', 'Steve Cherundolo', 5);

INSERT INTO PLAYER (player_id, team_id, first_name, last_name, position, jersey_number, nationality) VALUES
    (1001, 1, 'Owen', 'Wolff', 'Midfielder', 33, 'USA'),
    (1002, 1, 'Myrto', 'Uzuni', 'Forward', 10, 'Albania'),
    (1003, 1, 'Guilherme', 'Biro', 'Defender', 29, 'Brazil'),
    (1004, 1, 'Brad', 'Stuver', 'Goalkeeper', 1, 'USA'),
    (1005, 2, 'Petar', 'Musa', 'Forward', 9, 'Croatia'),
    (1006, 2, 'Luciano', 'Acosta', 'Midfielder', 10, 'Argentina'),
    (1007, 2, 'Shaq', 'Moore', 'Defender', 18, 'USA'),
    (1008, 2, 'Michael', 'Collodi', 'Goalkeeper', 30, 'USA'),
    (1009, 3, 'Jack', 'McGlynn', 'Midfielder', 21, 'USA'),
    (1010, 3, 'Griffin', 'Dorsey', 'Defender', 25, 'USA'),
    (1011, 3, 'Ezequiel', 'Ponce', 'Forward', 10, 'Argentina'),
    (1012, 3, 'Ondřej', 'Lingr', 'Midfielder', 9, 'Czechia');

INSERT INTO MATCH (match_id, match_date, home_team_id, away_team_id, home_score, away_score, venue) VALUES
    (101, '2025-02-22', 3, 2, 1, 2, 'Shell Energy Stadium'),
    (102, '2025-04-26', 3, 1, 2, 0, 'Shell Energy Stadium'),
    (103, '2025-05-17', 2, 3, 0, 2, 'Toyota Stadium'),
    (104, '2025-08-09', 1, 3, 2, 2, 'Q2 Stadium'),
    (105, '2025-08-16', 1, 2, 1, 1, 'Q2 Stadium'),
    (106, '2025-09-13', 2, 1, 2, 0, 'Toyota Stadium');

INSERT INTO PLAYER_MATCH_STATS (stat_id, match_id, player_id, minutes_played, goals, assists, yellow_cards, red_cards) VALUES
    (1, 102, 1011, 89, 1, 0, 1, 0),
    (2, 102, 1012, 67, 1, 0, 0, 0),
    (3, 102, 1010, 90, 0, 1, 1, 0),
    (4, 102, 1009, 89, 0, 0, 0, 0),
    (5, 102, 1001, 68, 0, 0, 0, 0),
    (6, 102, 1002, 90, 0, 0, 0, 0),
    (7, 102, 1003, 76, 0, 0, 1, 0),
    (8, 102, 1004, 90, 0, 0, 0, 0),
    (9, 103, 1009, 88, 1, 0, 0, 0),
    (10, 103, 1010, 90, 1, 1, 0, 0),
    (11, 103, 1012, 75, 0, 0, 0, 0),
    (12, 103, 1005, 45, 0, 0, 0, 0),
    (13, 103, 1006, 90, 0, 0, 1, 0),
    (14, 103, 1007, 81, 0, 0, 0, 0),
    (15, 103, 1008, 90, 0, 0, 0, 0);

-- Check the record totals.
