-- F-137 Darkmaul Citadel: Kalecgos (156501) appears once the player's "Dungeon: Darkmaul Citadel" (55992 Alliance,
-- 59984 Horde) is complete or rewarded, as on retail where he arrives after Gor'groth falls. The generator gave him
-- no condition, so he stood there from the start. Hand-written; runs after zz_[AUTO,F-137]_world_60_conditions.sql.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 30 AND `SourceEntry` = 156501 AND `SourceId` = 13700865;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
  (30, 0, 156501, 13700865, 0, 47, 0, 55992, 66, 0, 0, 0, 0, '', 'Kalecgos: Alliance dungeon quest complete or rewarded'),
  (30, 0, 156501, 13700865, 1, 47, 0, 59984, 66, 0, 0, 0, 0, '', 'Kalecgos: Horde dungeon quest complete or rewarded');
