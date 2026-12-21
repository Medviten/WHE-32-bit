-- [F-172] demon-hunter: creaturemodeldata, generated from the koKR Demon Hunter package by tools/races/dh_class_port.py.
-- Regenerate it with the tool rather than editing it here.

DELETE FROM `creaturemodeldata` WHERE `id` IN (90010);
INSERT INTO `creaturemodeldata` (`id`, `flags`, `model_path`, `size_class`, `model_scale`, `blood_id`, `footprint_texture_id`, `footprint_texture_length`, `footprint_texture_width`, `footprint_particle_scale`, `foley_material_id`, `footstep_shake_size`, `death_thud_shake_size`, `sound_data`, `collision_width`, `collision_height`, `mount_height`, `geo_box_min_x`, `geo_box_min_y`, `geo_box_min_z`, `geo_box_max_x`, `geo_box_max_y`, `geo_box_max_z`, `world_effect_scale`, `attached_effect_scale`, `missile_collision_radius`, `missile_collision_push`, `missile_collision_raise`) VALUES
(90010, 0, 'Spells\\RogueCustom\\felshade.mdx', 2, 1, 1, 6, 18, 12, 1, 0, 0, 0, 2397, 0.6111, 2.031, 0, -5.47341, -4.26163, -0.018075, 1.21747, 5.66018, 7.03381, 1, 1, 0, 0, 0);
