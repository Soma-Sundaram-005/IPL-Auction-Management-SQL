#Total money spent by each team---
SELECT t.team_name,
SUM(a.price) AS total_spent
FROM auctions a
JOIN teams t
ON a.team_id = t.team_id
GROUP BY t.team_name
ORDER BY total_spent DESC;

# Players bought by each team---

SELECT t.team_name,
COUNT(a.player_id) AS total_players
FROM auctions a
JOIN teams t
ON a.team_id = t.team_id
GROUP BY t.team_name;

# Most expensive player---

SELECT p.player_name,
a.price
FROM auctions a
JOIN playerlist p
ON a.player_id = p.player_id
ORDER BY a.price DESC
LIMIT 1;

#7 Top run scorer (Orange Cap)---

SELECT p.player_name,
SUM(pp.runs_scored) AS total_runs
FROM player_performance pp
JOIN playerlist p
ON pp.player_id = p.player_id
GROUP BY p.player_name
ORDER BY total_runs DESC
LIMIT 1;

# Highest wicket taker (Purple Cap)---

SELECT p.player_name,
SUM(pp.wickets_taken) AS total_wickets
FROM player_performance pp
JOIN playerlist p
ON pp.player_id = p.player_id
GROUP BY p.player_name
ORDER BY total_wickets DESC
LIMIT 1;

#Player strike rate---

SELECT p.player_name,
SUM(pp.runs_scored)/SUM(pp.balls_faced)*100 AS strike_rate
FROM player_performance pp
JOIN playerlist p
ON pp.player_id = p.player_id
GROUP BY p.player_name
HAVING SUM(pp.balls_faced) > 0
ORDER BY strike_rate DESC;

#Total matches won by each team---

SELECT t.team_name,
COUNT(m.pre_winner_team_id) AS matches_won
FROM matches m
JOIN teams t
ON m.pre_winner_team_id = t.team_id
GROUP BY t.team_name
ORDER BY matches_won DESC;


 #Player with their team---
 
SELECT p.player_name,
t.team_name
FROM auctions a
JOIN playerlist p
ON a.player_id = p.player_id
JOIN teams t
ON a.team_id = t.team_id;

# Match details with team names---

SELECT m.match_id,
m.match_date,
t1.team_name AS Team1,
t2.team_name AS Team2
FROM matches m
JOIN teams t1
ON m.team1_id = t1.team_id
JOIN teams t2
ON m.team2_id = t2.team_id;

# Match winner---

SELECT m.match_id,
t.team_name AS Winner
FROM matches m
JOIN teams t
ON m.pre_winner_team_id = t.team_id;

#Player performance with match info---

SELECT p.player_name,
m.match_date,
pp.runs_scored,
pp.wickets_taken
FROM player_performance pp
JOIN playerlist p
ON pp.player_id = p.player_id
JOIN matches m
ON pp.match_id = m.match_id;

 #Team vs Team match list---
 
SELECT m.match_id,
t1.team_name AS Team1,
t2.team_name AS Team2,
tw.team_name AS Winner
FROM matches m
JOIN teams t1 ON m.team1_id = t1.team_id
JOIN teams t2 ON m.team2_id = t2.team_id
JOIN teams tw ON m.pre_winner_team_id = tw.team_id;
