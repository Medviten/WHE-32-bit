-- Written by hand (2026-12-04), as F-155/F-156's terrain-only continents.

-- Zephras Isle (WoW Forever's map 2991, Forever's directory "2991", here `ZephrasIsle`).
-- Expansion 2, which a 3.3.5 account may enter; Forever's loading screen 687 ([F-157]_loadingscreens.sql)
DELETE FROM `map` WHERE `id` = 2991;
INSERT INTO `map` SET
  `id` = 2991,
  `directory` = 'ZephrasIsle',
  `instance_type` = 0,
  `flags` = 0,
  `pvp` = 0,
  `name_enus` = 'Zephras Isle',
  `name_flags` = 16712190,
  `area_table_id` = 0,
  `desc_0_enus` = '',
  `desc_0_flags` = 16712188,
  `desc_1_enus` = '',
  `desc_1_flags` = 16712188,
  `loading_screen_id` = 687,
  `minimap_icon_scale` = 1,
  `corpse_map_id` = -1,
  `corpse_x` = 0,
  `corpse_y` = 0,
  `time_override` = -1,
  `expansion` = 2,
  `raid_offset` = 0,
  `max_players` = 0;

