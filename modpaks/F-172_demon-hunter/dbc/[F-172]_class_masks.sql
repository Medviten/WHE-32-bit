-- [F-172] demon-hunter: opens the shared skills to Demon Hunters. Stock rows meant for every class list the stock classes
-- (1535 or 1503), so class 12 got no language, racial, profession, Cloth or Unarmed. Wherever a Rogue has access, so does a
-- Demon Hunter (its racials' Energy versions, leather engineering goggles). A mask of 0 already means every class.

-- Categories: 9 racials and secondary skills, 10 languages, 11 professions, 12 generic. Skills: 43 Swords, 95 Defense,
-- 118 Dual Wield, 162 Unarmed, 173 Daggers, 414 Leather, 415 Cloth, 473 Fist Weapons, 769 Internal, 777 Mounts,
-- 778 Companions.
UPDATE `skillraceclassinfo` SET `class_mask` = `class_mask` | @DemonHunterMask
WHERE `class_mask` & 8 AND (`skill_id` IN (43, 95, 118, 162, 173, 414, 415, 473, 769, 777, 778)
    OR `skill_id` IN (SELECT `id` FROM `skillline` WHERE `category` IN (9, 10, 11, 12)));
UPDATE `skilllineability` SET `required_classes` = `required_classes` | @DemonHunterMask
WHERE `required_classes` & 8 AND (`skill_line` IN (43, 95, 118, 162, 173, 414, 415, 473, 769, 777, 778)
    OR `skill_line` IN (SELECT `id` FROM `skillline` WHERE `category` IN (9, 10, 11, 12)));
