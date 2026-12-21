-- Written by hand (2026-12-03), as F-145..F-148's terrain-only continents.

-- The Dragon Isles (Dragonflight's map 2444, retail directory "2444", here `DragonIsles`): expansion 2, which a
-- 3.3.5 account may enter (the core refuses expansion 5+); retail's loading screen ([F-155]_loadingscreens.sql)
DELETE FROM `map` WHERE `id` = 2444;
INSERT INTO `map` SET
  `id` = 2444,
  `directory` = 'DragonIsles',
  `instance_type` = 0,
  `flags` = 0,
  `pvp` = 0,
  `name_enus` = 'Dragon Isles',
  `name_flags` = 16712190,
  `area_table_id` = 0,
  `desc_0_enus` = '',
  `desc_0_flags` = 16712188,
  `desc_1_enus` = '',
  `desc_1_flags` = 16712188,
  `loading_screen_id` = 603,
  `minimap_icon_scale` = 1,
  `corpse_map_id` = -1,
  `corpse_x` = 0,
  `corpse_y` = 0,
  `time_override` = -1,
  `expansion` = 2,
  `raid_offset` = 0,
  `max_players` = 0;

-- The Dragon Isles: normal difficulty
DELETE FROM `mapdifficulty` WHERE `id` = 2444;
INSERT INTO `mapdifficulty` SET
  `id` = 2444,
  `map_id` = 2444,
  `difficulty` = 0,
  `message_enus` = '',
  `message_flags` = 16712188,
  `lockout_duration` = 0,
  `max_players` = 0,
  `difficulty_string` = '';
