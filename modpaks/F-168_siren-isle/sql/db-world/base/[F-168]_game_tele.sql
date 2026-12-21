-- From TrinityCore retail TDB 1210.26091's game_tele row 2188 (its only one on map 2127), moved with the island onto
-- Khaz Algar's map (2552): X + 1600.
DELETE FROM `game_tele` WHERE `id` = 168000;
INSERT INTO `game_tele` (`id`, `position_x`, `position_y`, `position_z`, `orientation`, `map`, `name`) VALUES
(168000, 5144.88, 170.00, 88.69, 5.37, 2552, 'SirenIsle');
