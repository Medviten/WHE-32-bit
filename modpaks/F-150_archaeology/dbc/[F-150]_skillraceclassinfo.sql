-- Archaeology for every race and class
DELETE FROM `skillraceclassinfo` WHERE `id` IN (978);
INSERT INTO `skillraceclassinfo` (`id`, `skill_id`, `race_mask`, `class_mask`, `flags`, `min_level`, `skill_tier_id`, `skill_cost_id`) VALUES
  (978, 794, 4294967295, 4294967295, 128, 0, 224, 0);
