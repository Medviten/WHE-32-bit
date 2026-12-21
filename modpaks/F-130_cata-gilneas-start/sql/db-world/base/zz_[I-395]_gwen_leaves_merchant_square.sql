-- F-130: Gwen Armstead (34936) leaves the Merchant Square with the civilians once Prince Liam gives Royal Orders
-- (14099), which sends the player to her in the Military District (35840). Neltharion keeps both in phase 2, so she
-- stood behind the player at the same time. 14099 needs her Salvage the Supplies (14094) rewarded, so she has nothing
-- left to give. Entry-level object visibility condition (as F-137's phased NPCs); hand-written, runs after the
-- generated conditions.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 30 AND `SourceGroup` = 0 AND `SourceEntry` = 34936 AND `SourceId` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
  (30, 0, 34936, 0, 0, 47, 0, 14099, 1, 0, 0, 0, 0, '', 'Gwen Armstead, Merchant Square: until Royal Orders is taken');
