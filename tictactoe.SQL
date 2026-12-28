-- Tic Tac Toe (MySQL 8 / MariaDB)
CREATE DATABASE IF NOT EXISTS tictactoe;
USE tictactoe;

DROP TABLE IF EXISTS board, game_state;
CREATE TABLE board (pos INT PRIMARY KEY, val CHAR(1));
CREATE TABLE game_state (turn CHAR(1));  -- 'X', 'O', ya '-' (game khatam)

DROP PROCEDURE IF EXISTS show_board;
DROP PROCEDURE IF EXISTS new_game;
DROP PROCEDURE IF EXISTS play;

DELIMITER //

CREATE PROCEDURE show_board()
BEGIN
  SELECT CONCAT(' ', GROUP_CONCAT(val ORDER BY pos SEPARATOR ' | ')) AS board
  FROM board
  GROUP BY (pos - 1) DIV 3
  ORDER BY (pos - 1) DIV 3;
END //

CREATE PROCEDURE new_game()
BEGIN
  DELETE FROM board;
  DELETE FROM game_state;
  INSERT INTO board VALUES
    (1,'1'),(2,'2'),(3,'3'),(4,'4'),(5,'5'),(6,'6'),(7,'7'),(8,'8'),(9,'9');
  INSERT INTO game_state VALUES ('X');
  CALL show_board();
END //

CREATE PROCEDURE play(IN p INT)
BEGIN
  DECLARE t CHAR(1);
  DECLARE s CHAR(9);
  DECLARE msg VARCHAR(50);
  SELECT turn INTO t FROM game_state;

  IF t = '-' THEN
    SELECT 'Game khatam. CALL new_game(); chalao' AS message;
  ELSE
    UPDATE board SET val = t WHERE pos = p AND val NOT IN ('X','O');

    IF ROW_COUNT() = 0 THEN
      SELECT 'Galat position, dobara try karo' AS message;
    ELSE
      SELECT GROUP_CONCAT(val ORDER BY pos SEPARATOR '') INTO s FROM board;

      IF s REGEXP REPLACE('^(XXX|.{3}XXX|.{6}XXX|X..X..X|.X..X..X|..X..X..X|X...X...X|..X.X.X)', 'X', t) THEN
        SET msg = CONCAT('Player ', t, ' jeet gaya!');
        UPDATE game_state SET turn = '-';
      ELSEIF s NOT REGEXP '[1-9]' THEN
        SET msg = 'Draw ho gaya';
        UPDATE game_state SET turn = '-';
      ELSE
        UPDATE game_state SET turn = IF(t = 'X', 'O', 'X');
        SET msg = CONCAT('Player ', IF(t = 'X', 'O', 'X'), ' ki baari');
      END IF;

      CALL show_board();
      SELECT msg AS message;
    END IF;
  END IF;
END //

DELIMITER ;

CALL new_game();
-- Khelne ke liye ek-ek karke chalao:
-- CALL play(5);
-- CALL play(1);