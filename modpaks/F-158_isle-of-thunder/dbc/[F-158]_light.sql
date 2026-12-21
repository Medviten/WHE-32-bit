-- Isle of Thunder on Pandaria (map 870): MoP 5.0's mist over the island's waters goes. F-133 brings lights
-- 4011-4014 (light params 1387) around the stand-in islet the island replaces, from Townlong Steppes' coast north:
-- the blue fog that hid the Isle of Thunder until patch 5.2. Without them the island and the sea around it take
-- Pandaria's map-wide light (4139), as the island had its own map's default light on map 1064.
DELETE FROM `light` WHERE `id` IN (4011, 4012, 4013, 4014);
