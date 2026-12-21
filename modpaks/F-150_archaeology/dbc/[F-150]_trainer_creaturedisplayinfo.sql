-- the archaeology trainers' looks (4.0.6a)
DELETE FROM `creaturedisplayinfo` WHERE `id` IN (33745, 35550, 35570, 35687, 35693, 35695, 35697, 35700, 35704, 37705);
INSERT INTO `creaturedisplayinfo` (`id`, `model_id`, `sound_id`, `extended_display_info_id`, `creature_model_scale`, `creature_model_alpha`, `texture_variation_1`, `texture_variation_2`, `texture_variation_3`, `portrait_texture_name`, `blood_level`, `blood_id`, `npc_sound_id`, `praticle_color_id`, `creature_geoset_data`, `obj_effect_package_id`) VALUES
  (33745, 49, 0, 22372, 1, 255, '', '', '', '', 1, 0, 49, 0, 0, 0),
  (35550, 2209, 0, 23572, 1, 255, '', '', '', '', -1, 0, 191, 0, 0, 0),
  (35570, 57, 0, 23590, 1, 255, '', '', '', '', 0, 0, 83, 0, 0, 0),
  (35687, 53, 0, 23672, 1, 255, '', '', '', '', 1, 0, 38, 0, 0, 0),
  (35693, 55, 0, 23673, 1, 255, '', '', '', '', 1, 0, 54, 0, 0, 0),
  (35695, 2208, 0, 23675, 1, 255, '', '', '', '', -1, 0, 197, 0, 0, 0),
  (35697, 59, 0, 23676, 1, 255, '', '', '', '', 1, 0, 67, 0, 0, 0),
  (35700, 2367, 0, 23679, 1, 255, '', '', '', '', 0, 0, 214, 0, 0, 0),
  (35704, 2209, 0, 23685, 1, 255, '', '', '', '', -1, 0, 151, 0, 0, 0),
  (37705, 50, 0, 24988, 1, 255, '', '', '', '', 1, 0, 424, 0, 0, 0);
