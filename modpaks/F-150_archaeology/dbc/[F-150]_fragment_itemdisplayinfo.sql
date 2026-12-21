-- fragment currency icons
DELETE FROM `itemdisplayinfo` WHERE `id` IN (190384, 190385, 190393, 190394, 190397, 190398, 190399, 190400, 190401);
INSERT INTO `itemdisplayinfo` (`id`, `left_model`, `right_model`, `left_model_texture`, `right_model_texture`, `icon_1`, `icon_2`, `geoset_group_1`, `geoset_group_2`, `geoset_group_3`, `flags`, `spell_visual_id`, `group_sound_index`, `helmet_geoset_male`, `helmet_geoset_female`, `upper_arm_texture`, `lower_arm_texture`, `hands_texture`, `upper_torso_texture`, `lower_torso_texture`, `upper_leg_texture`, `lower_leg_texture`, `foot_texture`, `item_visual`, `particle_colour_id`) VALUES
  (190384, '', '', '', '', 'trade_archaeology_dwarf_artifactfragment', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (190385, '', '', '', '', 'trade_archaeology_troll_artifactfragment', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (190393, '', '', '', '', 'trade_archaeology_fossil_fern', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (190394, '', '', '', '', 'trade_archaeology_highborne_artifactfragment', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (190397, '', '', '', '', 'trade_archaeology_orc_artifactfragment', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (190398, '', '', '', '', 'trade_archaeology_draenei_artifactfragment', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (190399, '', '', '', '', 'trade_archaeology_vrykul_artifactfragment', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (190400, '', '', '', '', 'trade_archaeology_nerubian_artifactfragment', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (190401, '', '', '', '', 'trade_archaeology_titan_fragment', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0);
