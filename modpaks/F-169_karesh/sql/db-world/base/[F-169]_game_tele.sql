-- From TrinityCore retail TDB 1210.26091's game_tele row 2306 (its only one on map 2738).
DELETE FROM `game_tele` WHERE `map` IN (2738);
INSERT INTO `game_tele` (`id`, `position_x`, `position_y`, `position_z`, `orientation`, `map`, `name`) VALUES
(169000, -703.93, -61.03, 531.43, 0.39, 2738, 'Karesh');
