CREATE DATABASE ipl_aution;
USE ipl_aution;

CREATE TABLE teams(
team_id INT PRIMARY KEY AUTO_INCREMENT,
team_name VARCHAR(200) NOT NULL,
team_coach VARCHAR(200) NOT NULL,
home_ground VARCHAR(50)
);

CREATE TABLE playerlist(
player_id INT PRIMARY KEY AUTO_INCREMENT,
player_name VARCHAR(50) NOT NULL,
age INT,
roles VARCHAR(30),
country VARCHAR(30),
base_price DECIMAL(9,2),
auction_status VARCHAR(40)
);

CREATE TABLE matches(
match_id INT PRIMARY KEY AUTO_INCREMENT,
match_date DATE,
venue VARCHAR(50),
team1_id INT,
team2_id INT,
pre_winner_team_id INT,
FOREIGN KEY (team1_id) REFERENCES teams(team_id),
FOREIGN KEY (team2_id) REFERENCES teams(team_id),
FOREIGN KEY (pre_winner_team_id) REFERENCES teams(team_id)
);

CREATE TABLE player_performance (
    performance_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT,
    player_id INT,
    runs_scored INT DEFAULT 0,
    wickets_taken INT DEFAULT 0,
    balls_faced INT DEFAULT 0,
    balls_bowled INT DEFAULT 0,
    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (player_id) REFERENCES playerlist(player_id)
);

CREATE TABLE auctions (
    auction_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    team_id INT,
    auction_year YEAR,
    price DECIMAL(10,2),
    FOREIGN KEY (player_id) REFERENCES playerlist(player_id),
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

CREATE TABLE awards(
award_id INT PRIMARY KEY AUTO_INCREMENT,

match_id INT,
player_id INT,

award_type VARCHAR(50),

FOREIGN KEY (match_id) REFERENCES matches(match_id),
FOREIGN KEY (player_id) REFERENCES playerlist(player_id)
);
