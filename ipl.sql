CREATE TABLE venue (
    venue_id INT,
    name VARCHAR(100),
    city VARCHAR(50),
    capacity INT
);
CREATE TABLE team (
    team_id INT,
    name VARCHAR(100),
    home_city VARCHAR(50)
);
CREATE TABLE match (
    match_id INT,
    match_date DATE,
    venue_id INT,
    home_team_id INT,
    away_team_id INT,
    winner_team_id INT
);
CREATE TABLE player (
    player_id INT,
    name VARCHAR(100),
    role VARCHAR(30),
    nationality VARCHAR(50),
    team_id INT
);
CREATE TABLE player_match_stats (
    stat_id INT,
    player_id INT,
    match_id INT,
    runs_scored INT,
    balls_per_player INT,
    wickets_taken INT,
    catches INT
);
CREATE TABLE umpire (
    umpire_id INT,
    name VARCHAR(100),
    nationality VARCHAR(50)
);
CREATE TABLE match_umpire (
    match_id INT,
    umpire_id  INT,
    role VARCHAR(30)
);
INSERT INTO venue VALUES (1,'Wankhede Stadium','Mumbai',33108);
INSERT INTO venue VALUES (2,'M. Chinnaswamy Stadium','Bengaluru',40000);

INSERT INTO team VALUES (1,'Mumbai Indians','Mumbai');
INSERT INTO team VALUES (2,'Royal Challengers','Bengaluru');

INSERT INTO match VALUES (1,'05-04-2026',1,1,2,1);
INSERT INTO match VALUES (2,'07-04-2026',3,3,1,3);

INSERT INTO player VALUES (3,  'Virat Kohli',     'Batsman',    'Indian',      2);
INSERT INTO player VALUES (1,  'Rohit Sharma',    'Batsman',    'Indian',      1);

INSERT INTO player_match_stats VALUES (1, 1, 1, 85, 52, 0, 1);
INSERT INTO player_match_stats VALUES (2, 2, 1,  4, 10, 3, 0);


INSERT INTO umpire VALUES (1,'Anil Chaudhary','Indian');
INSERT INTO umpire VALUES (2,'Nitin Menon','Indian');

INSERT INTO match_umpire VALUES (1, 1, 'on-field');
INSERT INTO match_umpire VALUES (1, 2, 'on-field');
