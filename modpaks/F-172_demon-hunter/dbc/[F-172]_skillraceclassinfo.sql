-- [F-172] demon-hunter: skillraceclassinfo, generated from the koKR Demon Hunter package by tools/races/dh_class_port.py.
-- Regenerate it with the tool rather than editing it here.

DELETE FROM `skillraceclassinfo` WHERE `id` IN (1300, 1301, 1302, 1303);
INSERT INTO `skillraceclassinfo` (`id`, `skill_id`, `race_mask`, `class_mask`, `flags`, `min_level`, `skill_tier_id`, `skill_cost_id`) VALUES
(1300, 1848, 0, 2048, 1040, 0, 0, 0),
(1301, 9001, 0, 2048, 1040, 0, 0, 0),
(1302, 9002, 0, 2048, 1040, 0, 0, 0),
(1303, 9003, 0, 2048, 1040, 0, 0, 0);
