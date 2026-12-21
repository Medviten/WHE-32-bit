-- The Cataclysm Mirror's icon, look and Item.dbc row (item_template: sql/db-world/base/[F-153]_cataclysm_mirror.sql).
-- Icon file in WHE-common patch-A.MPQ.
DELETE FROM `spellicon` WHERE `id` = 1539000;
INSERT INTO `spellicon` (`id`, `name`) VALUES
  (1539000, 'INTERFACE\\ICONS\\rom_fat_medusa_weapon_mirror01');

DELETE FROM `itemdisplayinfo` WHERE `id` = 1539000;
INSERT INTO `itemdisplayinfo` (`id`, `left_model`, `right_model`, `left_model_texture`, `right_model_texture`, `icon_1`, `icon_2`, `geoset_group_1`, `geoset_group_2`, `geoset_group_3`, `flags`, `spell_visual_id`, `group_sound_index`, `helmet_geoset_male`, `helmet_geoset_female`, `upper_arm_texture`, `lower_arm_texture`, `hands_texture`, `upper_torso_texture`, `lower_torso_texture`, `upper_leg_texture`, `lower_leg_texture`, `foot_texture`, `item_visual`, `particle_colour_id`) VALUES
  (1539000, '', '', '', '', 'rom_fat_medusa_weapon_mirror01', '', 0, 0, 0, 0, 0, 16, 0, 0, '', '', '', '', '', '', '', '', 0, 0);

DELETE FROM `item` WHERE `id` = 1539000;
INSERT INTO `item` (`id`, `class`, `subclass`, `sound_override_subclass`, `material`, `display_id`, `inventory_type`, `sheath`) VALUES
(1539000, 0, 8, -1, -1, 1539000, 0, 0);
