-- [F-172] demon-hunter: the class's start, skills, starting spells and trainers. Keep after the race modpaks and F-002.
-- [F-172]_demon_hunter_spells.sql (generated) comes after this file: its action bar rows follow playercreateinfo.

-- Every Demon Hunter starts on Shattrath's Terrace of Light (see variables.sql), whatever its race
DELETE FROM `playercreateinfo` WHERE `class` = @DemonHunter;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`)
SELECT `race`, @DemonHunter, @DemonHunterStartMap, @DemonHunterStartZone, @DemonHunterStartX, @DemonHunterStartY,
       @DemonHunterStartZ, @DemonHunterStartO
FROM `dbc_db`.`charbaseinfo` WHERE `class` = @DemonHunter;

-- The class and talent tree skill lines, and its weapons and armor (warglaives are one-handed swords). The package
-- gave them through character-database triggers, because its server refused class mask 512.
DELETE FROM `playercreateinfo_skills` WHERE `classMask` = @DemonHunterMask;
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`) VALUES
(0, @DemonHunterMask, 1848, 0, 'Demon Hunter'),
(0, @DemonHunterMask, 9001, 0, 'Demon Hunter - Path of the Gaze'),
(0, @DemonHunterMask, 9002, 0, 'Demon Hunter - Path of the Blade'),
(0, @DemonHunterMask, 9003, 0, 'Demon Hunter - Path of the Hunter'),
(0, @DemonHunterMask,   43, 0, 'Demon Hunter - Swords'),
(0, @DemonHunterMask,  173, 0, 'Demon Hunter - Daggers'),
(0, @DemonHunterMask,  473, 0, 'Demon Hunter - Fist Weapons'),
(0, @DemonHunterMask,  118, 0, 'Demon Hunter - Dual Wield'),
(0, @DemonHunterMask,  414, 0, 'Demon Hunter - Leather');

-- Its starting spells and proficiencies come with these skills (SkillLineAbility acquire method 2, see dbc/)

-- Items every stock class can use, listed class by class (1535, 2047) instead of -1
UPDATE `item_template` SET `AllowableClass` = `AllowableClass` | @DemonHunterMask
WHERE `AllowableClass` != -1 AND `AllowableClass` & 1503 = 1503;

-- The trainer: a class trainer for class 12. Its spell list is in [F-172]_demon_hunter_spells.sql.
DELETE FROM `trainer` WHERE `Id` = @DemonHunterTrainerID;
INSERT INTO `trainer` (`Id`, `Type`, `Requirement`, `Greeting`) VALUES
(@DemonHunterTrainerID, 0, @DemonHunter, 'The hunt never ends, $c. What do you need to learn?');

DELETE FROM `npc_text` WHERE `ID` = @DemonHunterTrainerID;
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `Probability0`) VALUES
(@DemonHunterTrainerID, 'You gave up your sight for the power to see what others cannot. Use it well.',
 'You gave up your sight for the power to see what others cannot. Use it well.', 1);

DELETE FROM `gossip_menu` WHERE `MenuID` = @DemonHunterTrainerID;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (@DemonHunterTrainerID, @DemonHunterTrainerID);

-- The stock class trainers' options (training, talent reset, dual specialization), without their class conditions:
-- a trainer of another class turns the player away itself.
DELETE FROM `gossip_menu_option` WHERE `MenuID` = @DemonHunterTrainerID;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcFlag`) VALUES
(@DemonHunterTrainerID, 0, 3, 'I seek training.', 35062, 5, 16),
(@DemonHunterTrainerID, 1, 0, 'I wish to unlearn my talents.', 62295, 16, 16),
(@DemonHunterTrainerID, 2, 0, 'I wish to know about Dual Talent Specialization.', 33762, 20, 1);

-- The trainer NPC: Syurna, Darnassus' rogue trainer, with its own name, menu and trainer, friendly to everyone
DELETE FROM `creature_template` WHERE `entry` = @DemonHunterTrainerCreatureID;
DROP TEMPORARY TABLE IF EXISTS `dh_trainer`;
CREATE TEMPORARY TABLE `dh_trainer` SELECT * FROM `creature_template` WHERE `entry` = 4163;
UPDATE `dh_trainer` SET `entry` = @DemonHunterTrainerCreatureID, `name` = 'Illidari Instructor',
    `subname` = 'Demon Hunter Trainer', `gossip_menu_id` = @DemonHunterTrainerID, `faction` = 35;
INSERT INTO `creature_template` SELECT * FROM `dh_trainer`;
DROP TEMPORARY TABLE `dh_trainer`;

DELETE FROM `creature_template_model` WHERE `CreatureID` = @DemonHunterTrainerCreatureID;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT @DemonHunterTrainerCreatureID, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 4163;

DELETE FROM `creature_default_trainer` WHERE `CreatureId` = @DemonHunterTrainerCreatureID;
INSERT INTO `creature_default_trainer` (`CreatureId`, `TrainerId`) VALUES (@DemonHunterTrainerCreatureID, @DemonHunterTrainerID);

-- Three trainers: at the start, and next to the rogue trainers of Darnassus (Syurna) and Silvermoon (Zelanis)
DELETE FROM `creature` WHERE `guid` BETWEEN @DemonHunterGUID + 1 AND @DemonHunterGUID + 3;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`, `Comment`) VALUES
(@DemonHunterGUID + 1, @DemonHunterTrainerCreatureID, @DemonHunterStartMap, 1, 1, 0, -1862.6, 5416.4, -10.38, 1.0, 300, 0, 0, '[F-172] Demon Hunter trainer, Shattrath'),
(@DemonHunterGUID + 2, @DemonHunterTrainerCreatureID, 1, 1, 1, 0, 10086.2, 2550.2, 1295.12, 4.36, 300, 0, 0, '[F-172] Demon Hunter trainer, Darnassus'),
(@DemonHunterGUID + 3, @DemonHunterTrainerCreatureID, 0, 1, 1, 0, 7602.6, -5229.6, 24.42, 4.7, 300, 0, 0, '[F-172] Demon Hunter trainer, Silvermoon');

-- What Metamorphosis and Demonic turn a Demon Hunter into: the package's Felshade Form (CreatureDisplayInfo 90010, in
-- dbc/). A transform only takes the creature's model, so the rest is a copy of the trainer.
DELETE FROM `creature_template` WHERE `entry` = @DemonHunterMetamorphosisCreatureID;
DROP TEMPORARY TABLE IF EXISTS `dh_morph`;
CREATE TEMPORARY TABLE `dh_morph` SELECT * FROM `creature_template` WHERE `entry` = 4163;
UPDATE `dh_morph` SET `entry` = @DemonHunterMetamorphosisCreatureID, `name` = 'Felshade Form', `subname` = NULL,
    `gossip_menu_id` = 0, `npcflag` = 0, `faction` = 35;
INSERT INTO `creature_template` SELECT * FROM `dh_morph`;
DROP TEMPORARY TABLE `dh_morph`;

DELETE FROM `creature_template_model` WHERE `CreatureID` = @DemonHunterMetamorphosisCreatureID;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`) VALUES
(@DemonHunterMetamorphosisCreatureID, 0, 90010, 1, 1);
