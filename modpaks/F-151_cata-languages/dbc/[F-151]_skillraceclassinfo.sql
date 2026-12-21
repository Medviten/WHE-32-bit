DELETE FROM `skillraceclassinfo` WHERE `id` IN (962, 963, 964, 965);

-- Worgen characters speak it
INSERT INTO `skillraceclassinfo` (`id`, `skill_id`, `race_mask`, `class_mask`, `flags`, `min_level`, `skill_tier_id`, `skill_cost_id`)
SELECT 964, 791, @WorgenMask, 4294967295, 128, 0, 0, 0 FROM DUAL WHERE @WorgenMask <> 0 OR 0 <> 0;

-- races that can be taught it
INSERT INTO `skillraceclassinfo` (`id`, `skill_id`, `race_mask`, `class_mask`, `flags`, `min_level`, `skill_tier_id`, `skill_cost_id`) VALUES
  (965, 791, 2047, 4294967295, 160, 0, 0, 0);

-- Goblin characters speak it
INSERT INTO `skillraceclassinfo` (`id`, `skill_id`, `race_mask`, `class_mask`, `flags`, `min_level`, `skill_tier_id`, `skill_cost_id`)
SELECT 962, 792, @GoblinMask, 4294967295, 128, 0, 0, 0 FROM DUAL WHERE @GoblinMask <> 0 OR 0 <> 0;

-- races that can be taught it
INSERT INTO `skillraceclassinfo` (`id`, `skill_id`, `race_mask`, `class_mask`, `flags`, `min_level`, `skill_tier_id`, `skill_cost_id`) VALUES
  (963, 792, 2098943, 4294967295, 160, 0, 0, 0);

-- retail's languages, any race
DELETE FROM `skillraceclassinfo` WHERE `id` IN (1134, 2078, 2362, 2444, 2471, 2537);
INSERT INTO `skillraceclassinfo` (`id`, `skill_id`, `race_mask`, `class_mask`, `flags`, `min_level`, `skill_tier_id`, `skill_cost_id`) VALUES
  (1134, 905, 0, 4294967295, 128, 0, 0, 0),
  (2078, 2464, 0, 4294967295, 128, 0, 0, 0),
  (2362, 2776, 0, 4294967295, 128, 0, 0, 0),
  (2444, 2855, 0, 4294967295, 128, 0, 0, 0),
  (2471, 2884, 0, 4294967295, 128, 0, 0, 0),
  (2537, 2987, 0, 4294967295, 128, 0, 0, 0);

-- Dwarven: DarkIronDwarf speak it
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` | @DarkIronDwarfMask WHERE `id` = 44;
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` & ~(@DarkIronDwarfMask) WHERE `id` = 45;

-- Taurahe: HighmountainTauren speak it
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` | @HighmountainTaurenMask WHERE `id` = 50;
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` & ~(@HighmountainTaurenMask) WHERE `id` = 51;

-- Thalassian: VoidElf speak it
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` | @VoidElfMask WHERE `id` = 882;
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` & ~(@VoidElfMask) WHERE `id` = 91;

-- Gnomish: Mechagnome speak it
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` | @MechagnomeMask WHERE `id` = 46;
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` & ~(@MechagnomeMask) WHERE `id` = 47;

-- Troll: ZandalariTroll speak it
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` | @ZandalariTrollMask WHERE `id` = 52;
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` & ~(@ZandalariTrollMask) WHERE `id` = 53;

-- Draenei: LightforgedDraenei speak it
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` | @LightforgedDraeneiMask WHERE `id` = 875;
UPDATE `skillraceclassinfo` SET `race_mask` = `race_mask` & ~(@LightforgedDraeneiMask) WHERE `id` = 876;
