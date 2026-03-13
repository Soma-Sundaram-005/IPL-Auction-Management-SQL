# Total number of players registered---

SELECT COUNT(*) AS total_players FROM playerlist;


# Total sold players in 2025---

SELECT COUNT(DISTINCT player_id) AS sold_players FROM auctions
WHERE auction_year = 2025;

#Total sold players in 2024
SELECT COUNT(DISTINCT player_id) AS sold_players
FROM auctions
WHERE auction_year = 2024;

#Total sold players in 2026
SELECT COUNT(DISTINCT player_id) AS sold_players
FROM auctions
WHERE auction_year = 2026;

# Unsold players---

SELECT player_name
FROM playerlist
WHERE player_id NOT IN
(
SELECT player_id FROM auctions WHERE auction_year = 2025
);
SELECT player_name
FROM playerlist
WHERE player_id NOT IN
(
SELECT player_id FROM auctions WHERE auction_year = 2024
);
