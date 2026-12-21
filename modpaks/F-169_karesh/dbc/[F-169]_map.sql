-- Written by hand (2026-12-11), as F-160's.

-- K'aresh (The War Within's map 2738, retail directory "2738", here `Karesh`): expansion 2, which a 3.3.5 account may
-- enter (the core refuses expansion 5+); no loading screen yet
DELETE FROM `map` WHERE `id` = 2738;
INSERT INTO `map` SET
  `id` = 2738,
  `directory` = 'Karesh',
  `instance_type` = 0,
  `flags` = 0,
  `pvp` = 0,
  `name_enus` = 'K''aresh',
  `name_flags` = 16712190,
  `area_table_id` = 0,
  `desc_0_enus` = '',
  `desc_0_flags` = 16712188,
  `desc_1_enus` = '',
  `desc_1_flags` = 16712188,
  `loading_screen_id` = 0,
  `minimap_icon_scale` = 1,
  `corpse_map_id` = -1,
  `corpse_x` = 0,
  `corpse_y` = 0,
  `time_override` = -1,
  `expansion` = 2,
  `raid_offset` = 0,
  `max_players` = 0;

-- K'aresh: normal difficulty
DELETE FROM `mapdifficulty` WHERE `id` = 2738;
INSERT INTO `mapdifficulty` SET
  `id` = 2738,
  `map_id` = 2738,
  `difficulty` = 0,
  `message_enus` = '',
  `message_flags` = 16712188,
  `lockout_duration` = 0,
  `max_players` = 0,
  `difficulty_string` = '';
