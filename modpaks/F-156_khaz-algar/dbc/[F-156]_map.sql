-- Written by hand (2026-12-03), as F-145..F-148's terrain-only continents.

-- Khaz Algar (The War Within): the surface, map 2552 (retail directory "2552", here `KhazAlgar`: the Isle of Dorn),
-- and the underground, map 2601 (retail "2601", here `KhazAlgarUnderground`: the Ringing Deeps, Hallowfall,
-- Azj-Kahet). Expansion 2, which a 3.3.5 account may enter (the core refuses expansion 5+); retail's loading screen,
-- one for both ([F-156]_loadingscreens.sql)
DELETE FROM `map` WHERE `id` = 2552;
INSERT INTO `map` SET
  `id` = 2552,
  `directory` = 'KhazAlgar',
  `instance_type` = 0,
  `flags` = 0,
  `pvp` = 0,
  `name_enus` = 'Khaz Algar (Surface)',
  `name_flags` = 16712190,
  `area_table_id` = 0,
  `desc_0_enus` = '',
  `desc_0_flags` = 16712188,
  `desc_1_enus` = '',
  `desc_1_flags` = 16712188,
  `loading_screen_id` = 626,
  `minimap_icon_scale` = 1,
  `corpse_map_id` = -1,
  `corpse_x` = 0,
  `corpse_y` = 0,
  `time_override` = -1,
  `expansion` = 2,
  `raid_offset` = 0,
  `max_players` = 0;

DELETE FROM `map` WHERE `id` = 2601;
INSERT INTO `map` SET
  `id` = 2601,
  `directory` = 'KhazAlgarUnderground',
  `instance_type` = 0,
  `flags` = 0,
  `pvp` = 0,
  `name_enus` = 'Khaz Algar',
  `name_flags` = 16712190,
  `area_table_id` = 0,
  `desc_0_enus` = '',
  `desc_0_flags` = 16712188,
  `desc_1_enus` = '',
  `desc_1_flags` = 16712188,
  `loading_screen_id` = 626,
  `minimap_icon_scale` = 1,
  `corpse_map_id` = -1,
  `corpse_x` = 0,
  `corpse_y` = 0,
  `time_override` = -1,
  `expansion` = 2,
  `raid_offset` = 0,
  `max_players` = 0;

-- Both: normal difficulty
DELETE FROM `mapdifficulty` WHERE `id` IN (2552, 2601);
INSERT INTO `mapdifficulty` SET
  `id` = 2552,
  `map_id` = 2552,
  `difficulty` = 0,
  `message_enus` = '',
  `message_flags` = 16712188,
  `lockout_duration` = 0,
  `max_players` = 0,
  `difficulty_string` = '';
INSERT INTO `mapdifficulty` SET
  `id` = 2601,
  `map_id` = 2601,
  `difficulty` = 0,
  `message_enus` = '',
  `message_flags` = 16712188,
  `lockout_duration` = 0,
  `max_players` = 0,
  `difficulty_string` = '';
