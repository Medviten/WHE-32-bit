-- Written by hand (2026-12-09).

-- Map 2694 is retired: Harandar's island is on the Eastern Kingdoms (map 0) since 2026-12-09
-- (tools/models/harandar_ek.py), so its own map, difficulty and loading screen 660 are removed
DELETE FROM `map` WHERE `id` = 2694;
DELETE FROM `mapdifficulty` WHERE `id` = 2694;
DELETE FROM `loadingscreens` WHERE `id` = 660;

-- F-149 drew it on the World map as a continent of its own until then
DELETE FROM `worldmapcontinent` WHERE `map_id` = 2694;
DELETE FROM `worldmaparea` WHERE `id` = 22413;
