CREATE SCHEMA IF NOT EXISTS `steam_example`;
USE `steam_example` ;

CREATE TABLE IF NOT EXISTS `steam_example`.`game` (
  `id_game` INT NOT NULL AUTO_INCREMENT,
  `game_name` VARCHAR(45) NOT NULL,
  `release_date` DATE NOT NULL,
  `price` INT NOT NULL,
  `review_score` INT NOT NULL,
  PRIMARY KEY (`id_game`));

CREATE TABLE IF NOT EXISTS `steam_example`.`steam_user` (
  `username` VARCHAR(45) NOT NULL,
  `user_password` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `cellphone` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`username`));

CREATE TABLE IF NOT EXISTS `steam_example`.`library` (
  `username` VARCHAR(45) NOT NULL,
  `id_game` INT NOT NULL,
  `purchase_date` DATE NOT NULL,
  `hours_played` INT NULL DEFAULT NULL,
  PRIMARY KEY (`username`, `id_game`),
  INDEX `fk_steam_user_has_game_game1_idx` (`id_game` ASC) ,
  INDEX `fk_steam_user_has_game_steam_user1_idx` (`username` ASC) ,
  CONSTRAINT `fk_steam_user_has_game_game1`
    FOREIGN KEY (`id_game`)
    REFERENCES `steam_example`.`game` (`id_game`),
  CONSTRAINT `fk_steam_user_has_game_steam_user1`
    FOREIGN KEY (`username`)
    REFERENCES `steam_example`.`steam_user` (`username`));

    INSERT INTO game (game_name, release_date, price, review_score) VALUES
('Cyberpunk 2077', '2020-12-10', 199, 85),
('The Witcher 3', '2015-05-19', 99, 96),
('Elden Ring', '2022-02-25', 249, 94),
('GTA V', '2013-09-17', 89, 97),
('Red Dead Redemption 2', '2018-10-26', 229, 96),
('Hollow Knight', '2017-02-24', 45, 92),
('Stardew Valley', '2016-02-26', 35, 91),
('Terraria', '2011-05-16', 25, 89),
('Baldur’s Gate 3', '2023-08-03', 259, 97),
('Minecraft', '2011-11-18', 120, 95),
('Among Us', '2018-11-16', 20, 80),
('Valorant', '2020-06-02', 0, 87),
('Fortnite', '2017-07-21', 0, 84),
('Overwatch 2', '2022-10-04', 0, 79),
('CS:GO', '2012-08-21', 0, 90),
('Apex Legends', '2019-02-04', 0, 89),
('PUBG', '2017-12-20', 89, 86),
('The Last of Us Part I', '2023-03-28', 249, 88),
('Resident Evil 4 Remake', '2023-03-24', 239, 93),
('Assassin’s Creed Mirage', '2023-10-05', 219, 85);

INSERT INTO steam_user (username, user_password, email, cellphone) VALUES
('gamer01', 'pass123', 'gamer01@gmail.com', '3001234567'),
('dragonSlayer', 'sword22', 'dragonslayer@gmail.com', '3019876543'),
('lunaWolf', 'moon2024', 'luna_wolf@gmail.com', '3026549871'),
('neoPlayer', 'matrix1', 'neo_player@gmail.com', '3037418529'),
('shadowX', 'darkmode', 'shadowx@hotmail.com', '3049632587'),
('pixieDream', 'sparkle99', 'pixie_dream@yahoo.com', '3058529631'),
('bravo21', 'strongpass', 'bravo21@gmail.com', '3067413698'),
('akira', 'samurai77', 'akira@gmail.com', '3072589634'),
('ironHeart', 'avenger', 'ironheart@gmail.com', '3081478523'),
('ghostNinja', 'stealth01', 'ghost_ninja@gmail.com', '3097539514');

INSERT INTO library (username, id_game, purchase_date, hours_played) VALUES
('gamer01', 1, '2021-01-10', 120),
('gamer01', 3, '2022-03-12', 90),
('gamer01', 5, '2023-04-01', 45),
('gamer01', 10, '2020-11-22', 300),

('dragonSlayer', 2, '2019-08-09', 250),
('dragonSlayer', 4, '2020-12-15', 190),
('dragonSlayer', 9, '2023-08-10', 70),
('dragonSlayer', 14, '2022-07-20', 40),

('lunaWolf', 6, '2021-06-11', 180),
('lunaWolf', 7, '2022-09-19', 150),
('lunaWolf', 11, '2020-10-05', 300),
('lunaWolf', 18, '2023-04-15', 80),

('neoPlayer', 1, '2020-12-12', 50),
('neoPlayer', 8, '2021-02-22', 200),
('neoPlayer', 13, '2023-01-05', 60),
('neoPlayer', 16, '2022-05-14', 110),

('shadowX', 5, '2021-09-09', 210),
('shadowX', 12, '2022-02-02', 95),
('shadowX', 15, '2021-12-25', 500),
('shadowX', 17, '2023-03-20', 60),

('pixieDream', 6, '2021-05-10', 85),
('pixieDream', 7, '2021-09-15', 150),
('pixieDream', 10, '2020-08-01', 340),
('pixieDream', 19, '2023-03-24', 40),

('bravo21', 4, '2022-04-10', 70),
('bravo21', 8, '2021-06-25', 100),
('bravo21', 12, '2023-05-02', 65),
('bravo21', 20, '2023-10-10', 10),

('akira', 1, '2020-02-02', 95),
('akira', 2, '2020-03-05', 85),
('akira', 14, '2022-09-09', 55),
('akira', 17, '2023-02-01', 60),

('ironHeart', 3, '2022-05-22', 140),
('ironHeart', 4, '2022-10-11', 200),
('ironHeart', 13, '2023-01-20', 75),
('ironHeart', 18, '2023-04-25', 20),

('ghostNinja', 5, '2021-06-30', 90),
('ghostNinja', 6, '2022-01-05', 100),
('ghostNinja', 8, '2022-08-10', 220),
('ghostNinja', 19, '2023-04-12', 65);
