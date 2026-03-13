#procedures---

DELIMITER //

DELIMITER ;

CREATE PROCEDURE add_auction_result(
IN p_player_id INT,
IN p_team_id INT,
IN p_year YEAR,
IN p_price DECIMAL(10,2)
)

BEGIN

INSERT INTO auctions
(player_id, team_id, auction_year, price)

VALUES
(p_player_id, p_team_id, p_year, p_price)

END //

DELIMITER ;

DELIMITER //