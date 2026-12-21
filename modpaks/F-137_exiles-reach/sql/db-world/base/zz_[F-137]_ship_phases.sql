-- F-137 Horde ship: which of Warlord Breka Grimaxe's three spawns a player sees. Retail gives them no phase
-- (TrinityCore's script clones the upper-deck one per player), so the generated conditions have none and all three
-- showed at once. Same rules as Captain Garrick's on the Alliance ship. Hand-written; runs after the generated
-- zz_[AUTO,F-137]_world_60_conditions.sql.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 30 AND `SourceId` IN (13700027, 13700028, 13700029);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
  (30, 0, 166573, 13700027, 0, 6, 0, 67, 0, 0, 0, 0, 0, '', 'Grimaxe, lower deck: Horde'),
  (30, 0, 166573, 13700027, 0, 8, 0, 59926, 0, 0, 1, 0, 0, '', 'Grimaxe, lower deck: until Warming Up is rewarded'),
  (30, 0, 166824, 13700028, 0, 6, 0, 67, 0, 0, 0, 0, 0, '', 'Grimaxe, upper deck: Horde'),
  (30, 0, 166824, 13700028, 0, 47, 0, 59926, 64, 0, 0, 0, 0, '', 'Grimaxe, upper deck: once Warming Up is rewarded'),
  (30, 0, 166824, 13700028, 0, 47, 0, 59928, 2, 0, 1, 0, 0, '', 'Grimaxe, upper deck: until Brace for Impact is complete'),
  (30, 0, 166827, 13700029, 0, 6, 0, 67, 0, 0, 0, 0, 0, '', 'Grimaxe, Brace for Impact: Horde'),
  (30, 0, 166827, 13700029, 0, 47, 0, 59928, 2, 0, 0, 0, 0, '', 'Grimaxe, Brace for Impact: once it is complete');

-- Stand Your Ground: npc_er_ship_sparring has the spawn itself spar with the player (retail summons a private copy and
-- hides the original), so the conditions hiding Private Cole and Grunt Throg while the quest is taken left an invisible
-- partner hitting the player.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 30 AND
  ((`SourceId` = 13700002 AND `ConditionTypeOrReference` = 9 AND `ConditionValue1` = 58209) OR
   (`SourceId` = 13700025 AND `ConditionTypeOrReference` = 47 AND `ConditionValue1` = 59927));
