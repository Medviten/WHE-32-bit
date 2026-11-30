-- [F-002] mod-arac: charstartoutfit: 0 inserts, 3 updates, 0 deletes

-- Standard ARAC gives human and undead hunters guns instead of crossbows
SET @CharStartOutfitID = (SELECT COALESCE(MAX(id), 0) FROM `charstartoutfit`);
UPDATE `charstartoutfit` SET 
    `item_7`         = @LightQuiverItem,
    `item_8`         = @WeatheredCrossbowItem,
    `item_9`         = @RoughArrowItem,
    `display_item_7` = @LightQuiverItemDisplay,
    `display_item_8` = @WeatheredCrossbowItemDisplay,
    `display_item_9` = @RoughArrowItemDisplay
WHERE `race` IN (@Human, @Undead) AND `class` = @Hunter AND `display_item_8` = @OldBlunderbussItemDisplay;

-- Fixes night elf display weapon issue
UPDATE `charstartoutfit` SET 
    `display_item_7` = @LightQuiverItemDisplay,
    `display_item_8` = @WornShortbowItemDisplay,
    `display_item_9` = @RoughArrowItemDisplay
WHERE `race` IN (@NightElf) AND `class` = @Hunter AND `display_item_8` = @OldBlunderbussItemDisplay;
