-- Written by hand (2026-12-07) from TrinityCore retail TDB 1210.26091's game_tele row for map 2694 (its only one),
-- moved with the island onto the Eastern Kingdoms (2026-12-09: X + 15 tiles, Y - 25 tiles, harandar_ek.py)
DELETE FROM `game_tele` WHERE `id` = 162000 OR `map` IN (2694);
INSERT INTO `game_tele` (`id`, `position_x`, `position_y`, `position_z`, `orientation`, `map`, `name`) VALUES
(162000, 8130.34, -13631.15, 1489.65, 4.76, 0, 'Harandar');
