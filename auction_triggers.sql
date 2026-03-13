#Trigger to Update Auction Status---

CREATE TRIGGER trg_player_sold
AFTER INSERT ON auctions
FOR EACH ROW
BEGIN

UPDATE playerlist
SET auction_status = 'SOLD'
WHERE player_id = NEW.player_id;

END //

DELIMITER ;

DELIMITER //

#Trigger to Prevent Auction Price Lower Than Base Price

CREATE TRIGGER trg_check_price
BEFORE INSERT ON auctions
FOR EACH ROW
BEGIN

DECLARE base DECIMAL(10,2);

SELECT base_price INTO base
FROM playerlist
WHERE player_id = NEW.player_id;

IF NEW.price < base THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Auction price cannot be lower than base price';
END IF;

END //

DELIMITER ;

DELIMITER //

#Trigger to Prevent Same Player Sold Twice in Same Year---

CREATE TRIGGER trg_prevent_duplicate_auction
BEFORE INSERT ON auctions
FOR EACH ROW
BEGIN

IF EXISTS (
SELECT *
FROM auctions
WHERE player_id = NEW.player_id
AND auction_year = NEW.auction_year
) THEN

SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Player already sold in this auction year';

END IF;

END //
