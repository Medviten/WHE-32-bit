-- Written by hand (2026-12-11), as F-160's terrain-only maps.

-- The Shadowlands (Shadowlands' map 2222, retail directory "2222", here `Shadowlands`): replaces F-010's row with expansion 2, which a
-- 3.3.5 account may enter (the core refuses expansion 5+); retail's loading screen 576 ([F-166]_loadingscreens.sql)
DELETE FROM `map` WHERE `id` = 2222;
INSERT INTO `map` SET
  `id` = 2222,
  `directory` = 'Shadowlands',
  `instance_type` = 0,
  `flags` = 0,
  `pvp` = 0,
  `name_enus` = 'The Shadowlands',
  `name_flags` = 16712190,
  `area_table_id` = 0,
  `desc_0_enus` = '',
  `desc_0_flags` = 16712188,
  `desc_1_enus` = '',
  `desc_1_flags` = 16712188,
  `loading_screen_id` = 576,
  `minimap_icon_scale` = 1,
  `corpse_map_id` = -1,
  `corpse_x` = 0,
  `corpse_y` = 0,
  `time_override` = -1,
  `expansion` = 2,
  `raid_offset` = 0,
  `max_players` = 0;

-- The Shadowlands: normal difficulty
DELETE FROM `mapdifficulty` WHERE `id` = 2222;
INSERT INTO `mapdifficulty` SET
  `id` = 2222,
  `map_id` = 2222,
  `difficulty` = 0,
  `message_enus` = '',
  `message_flags` = 16712188,
  `lockout_duration` = 0,
  `max_players` = 0,
  `difficulty_string` = '';
