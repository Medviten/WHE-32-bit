-- Written by hand (2026-12-04), as F-155's terrain-only continents.

-- Argus (Legion's map 1669, retail directory "Argus 1", here `Argus`): replaces F-010's row with expansion 2, which a
-- 3.3.5 account may enter (the core refuses expansion 5+); retail's loading screen 432 ([F-159]_loadingscreens.sql)
DELETE FROM `map` WHERE `id` = 1669;
INSERT INTO `map` SET
  `id` = 1669,
  `directory` = 'Argus',
  `instance_type` = 0,
  `flags` = 0,
  `pvp` = 0,
  `name_enus` = 'Argus',
  `name_flags` = 16712190,
  `area_table_id` = 0,
  `desc_0_enus` = '',
  `desc_0_flags` = 16712188,
  `desc_1_enus` = '',
  `desc_1_flags` = 16712188,
  `loading_screen_id` = 432,
  `minimap_icon_scale` = 1,
  `corpse_map_id` = -1,
  `corpse_x` = 0,
  `corpse_y` = 0,
  `time_override` = -1,
  `expansion` = 2,
  `raid_offset` = 0,
  `max_players` = 0;

-- Argus: normal difficulty
DELETE FROM `mapdifficulty` WHERE `id` = 1669;
INSERT INTO `mapdifficulty` SET
  `id` = 1669,
  `map_id` = 1669,
  `difficulty` = 0,
  `message_enus` = '',
  `message_flags` = 16712188,
  `lockout_duration` = 0,
  `max_players` = 0,
  `difficulty_string` = '';
