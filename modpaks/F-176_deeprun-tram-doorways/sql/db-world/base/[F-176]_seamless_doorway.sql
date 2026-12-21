-- mod-seamless-ocean: a player on `map` inside the box around (x, y, z), lengthwise along `o`, moves to the same spot
-- around (to_x, to_y, to_z) on `to_map`, turned by to_o - o. Both maps hold the Deeprun Tram's entrance corridors; the
-- positions come from fitting Subway.wmo's corridors onto Stormwind.wmo's and Ironforge.wmo's (within 0.01 yd).
CREATE TABLE IF NOT EXISTS `seamless_doorway` (
  `map` INT UNSIGNED NOT NULL,
  `to_map` INT UNSIGNED NOT NULL,
  `x` FLOAT NOT NULL, `y` FLOAT NOT NULL, `z` FLOAT NOT NULL, `o` FLOAT NOT NULL,
  `to_x` FLOAT NOT NULL, `to_y` FLOAT NOT NULL, `to_z` FLOAT NOT NULL, `to_o` FLOAT NOT NULL,
  `half_length` FLOAT NOT NULL, `half_width` FLOAT NOT NULL, `half_height` FLOAT NOT NULL,
  `comment` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`comment`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
DELETE FROM `seamless_doorway` WHERE `comment` LIKE 'F-176 %';
INSERT INTO `seamless_doorway` (`map`, `to_map`, `x`, `y`, `z`, `o`, `to_x`, `to_y`, `to_z`, `to_o`, `half_length`, `half_width`, `half_height`, `comment`) VALUES
(0, 369, -8322.8884, 484.8883, 94.7936, 5.38434, 28.0, 2490.65, -1.3, 3.141593, 34.0, 8, 8, 'F-176 Stormwind to the tram'),
(369, 0, 105.5, 2490.65, -1.3, 3.141593, -8371.1332, 545.5405, 94.7936, 5.38434, 19.5, 8, 8, 'F-176 tram to Stormwind'),
(0, 369, -4846.9399, -1367.4826, 504.8648, 4.55095, 28.0, 10.25, -1.3, 3.141593, 34.0, 8, 8, 'F-176 Ironforge to the tram'),
(369, 0, 105.5, 10.25, -1.3, 3.141593, -4834.4824, -1290.9904, 504.8648, 4.55095, 19.5, 8, 8, 'F-176 tram to Ironforge');
