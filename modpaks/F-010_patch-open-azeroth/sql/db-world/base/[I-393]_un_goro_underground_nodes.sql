-- I-393 Un'Goro Crater nodes under Open Azeroth's terrain that I-170 didn't move
-- Stock spawns 1.8-2.7 yd below OA's heightmap. X/Y kept; z = heightmap + 0.1 (as I-228).
-- The deeper spawns below the heightmap (Fire Plume Ridge and Slithering Scar) are in caves and stay.

-- Yellow Power Crystal (guid 17571)
UPDATE `gameobject` SET `position_z` = -264.999 WHERE `guid` = 17571;
-- Bloodpetal Sprout (guid 17669)
UPDATE `gameobject` SET `position_z` = -270.281 WHERE `guid` = 17669;
-- Yellow Power Crystal (guid 17716)
UPDATE `gameobject` SET `position_z` = -217.158 WHERE `guid` = 17716;
-- Yellow Power Crystal (guid 17730)
UPDATE `gameobject` SET `position_z` = -272.593 WHERE `guid` = 17730;
-- Mithril Deposit (guid 216906)
UPDATE `gameobject` SET `position_z` = -213.297 WHERE `guid` = 216906;
-- Gold Vein (guid 216916)
UPDATE `gameobject` SET `position_z` = -213.297 WHERE `guid` = 216916;
-- Truesilver Deposit (guid 216926)
UPDATE `gameobject` SET `position_z` = -213.297 WHERE `guid` = 216926;
