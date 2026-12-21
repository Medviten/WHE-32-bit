-- F-153 Cataclysm world phase: the terrain swap maps whose tiles replace Open Azeroth's Eastern Kingdoms (0) and
-- Kalimdor (1) tiles for players in the phase (F-152's terrain_swap_phase). Never entered themselves; rows as the
-- Lost Isles' swap maps (659, 661).

DELETE FROM `map` WHERE `id` IN (3153, 3154);
INSERT INTO `map` (`id`, `directory`, `instance_type`, `flags`, `pvp`, `name_enus`, `name_flags`, `area_table_id`, `desc_0_enus`, `desc_0_flags`, `desc_1_enus`, `desc_1_flags`, `loading_screen_id`, `minimap_icon_scale`, `corpse_map_id`, `corpse_x`, `corpse_y`, `time_override`, `expansion`, `raid_offset`, `max_players`) VALUES
(3153, 'AzerothCata', 0, 0, 0, 'Eastern Kingdoms (Cataclysm)', 16712190, 0, '', 16712188, '', 16712188, 0, '1.0000000000000000', -1, '0E-16', '0E-16', -1, 0, 0, 0),
(3154, 'KalimdorCata', 0, 0, 0, 'Kalimdor (Cataclysm)', 16712190, 0, '', 16712188, '', 16712188, 0, '1.0000000000000000', -1, '0E-16', '0E-16', -1, 0, 0, 0);
