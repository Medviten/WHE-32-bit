-- maid costumes, from Felskorn-WoW/Maid_WoW (display ids are the item ids)
DELETE FROM `itemdisplayinfo` WHERE `id` IN (970500, 970501, 970502, 970503, 970510, 970511, 970512, 970513);
INSERT INTO `itemdisplayinfo` (`id`, `left_model`, `right_model`, `left_model_texture`, `right_model_texture`, `icon_1`, `icon_2`, `geoset_group_1`, `geoset_group_2`, `geoset_group_3`, `flags`, `spell_visual_id`, `group_sound_index`, `helmet_geoset_male`, `helmet_geoset_female`, `upper_arm_texture`, `lower_arm_texture`, `hands_texture`, `upper_torso_texture`, `lower_torso_texture`, `upper_leg_texture`, `lower_leg_texture`, `foot_texture`, `item_visual`, `particle_colour_id`) VALUES
  (970500, '', '', '', '', 'INV_Chest_Cloth_17', '', 1, 0, 0, 0, 0, 0, 0, 0, 'Felskorn_Maid_Sleeve_AU', '', '', 'Felskorn_Maid_Bodice_TU', 'Felskorn_Maid_Bodice_TL', '', '', '', 0, 0),
  (970501, '', '', '', '', 'INV_Pants_Cloth_14', '', 1, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', 'Felskorn_Maid_Skirt_LU', 'Felskorn_Maid_Stocking_LL', '', 0, 0),
  (970502, '', '', '', '', 'INV_Gauntlets_05', '', 0, 0, 0, 0, 0, 0, 0, 0, '', 'Felskorn_Maid_Cuff_AL', 'Felskorn_Maid_Glove_HA', '', '', '', '', '', 0, 0),
  (970503, '', '', '', '', 'INV_Boots_05', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', 'Felskorn_Maid_Shoe_FO', 0, 0),
  (970510, '', '', '', '', 'INV_Chest_Cloth_17', '', 1, 0, 1, 0, 0, 0, 0, 0, 'Felskorn_Victorian_Sleeve_AU', 'Felskorn_Victorian_Cuff_AL', '', 'Felskorn_Victorian_Bodice_TU', 'Felskorn_Victorian_Waist_TL', 'Felskorn_Victorian_Apron_LU', 'Felskorn_Victorian_Skirt_LL', '', 0, 0),
  (970511, '', '', '', '', 'INV_Boots_05', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', 'Felskorn_Victorian_Shoe_FO', 0, 0),
  (970512, 'LShoulder_Felskorn_Maid_Ruffle.mdx', 'RShoulder_Felskorn_Maid_Ruffle.mdx', 'Felskorn_Maid_Ruffle_White', 'Felskorn_Maid_Ruffle_White', 'INV_Shoulder_08', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0),
  (970513, 'Helm_Felskorn_Maid_Headdress.mdx', '', 'Felskorn_Maid_Headdress_White', '', 'INV_Helmet_04', '', 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', '', '', '', '', 0, 0);
