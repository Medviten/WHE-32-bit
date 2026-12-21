DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` IN (791, 792, 905, 2464, 2776, 2855, 2884, 2987);

-- Worgen start with Gilnean
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @WorgenMask, 0, 791, 0, 'Language: Gilnean' FROM DUAL WHERE (@WorgenMask) <> 0 OR (0) <> 0;

-- Goblin start with Goblin
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @GoblinMask, 0, 792, 0, 'Language: Goblin' FROM DUAL WHERE (@GoblinMask) <> 0 OR (0) <> 0;

-- AlliancePandaren and HordePandaren start with Pandaren
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @AlliancePandarenMask | @HordePandarenMask, 0, 905, 0, 'Language: Pandaren' FROM DUAL WHERE (@AlliancePandarenMask | @HordePandarenMask) <> 0 OR (0 | 0) <> 0;

-- Nightborne start with Shalassian
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @NightborneMask, 0, 2464, 0, 'Language: Shalassian' FROM DUAL WHERE (@NightborneMask) <> 0 OR (0) <> 0;

-- Vulpera start with Vulpera
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @VulperaMask, 0, 2776, 0, 'Language: Vulpera' FROM DUAL WHERE (@VulperaMask) <> 0 OR (0) <> 0;

-- AllianceHaranir and HordeHaranir start with Hara'ni
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @AllianceHaranirMask | @HordeHaranirMask, 0, 2987, 0, 'Language: Hara''ni' FROM DUAL WHERE (@AllianceHaranirMask | @HordeHaranirMask) <> 0 OR (0 | 0) <> 0;

DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` = 111 AND `raceMask` = (@DarkIronDwarfMask);
-- DarkIronDwarf start with Dwarven
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @DarkIronDwarfMask, 0, 111, 0, 'Language: Dwarven' FROM DUAL WHERE (@DarkIronDwarfMask) <> 0 OR (0) <> 0;

DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` = 115 AND `raceMask` = (@HighmountainTaurenMask);
-- HighmountainTauren start with Taurahe
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @HighmountainTaurenMask, 0, 115, 0, 'Language: Taurahe' FROM DUAL WHERE (@HighmountainTaurenMask) <> 0 OR (0) <> 0;

DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` = 137 AND `raceMask` = (@VoidElfMask);
-- VoidElf start with Thalassian
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @VoidElfMask, 0, 137, 0, 'Language: Thalassian' FROM DUAL WHERE (@VoidElfMask) <> 0 OR (0) <> 0;

DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` = 138 AND `raceMask` = (@AllianceDracthyrMask | @HordeDracthyrMask) AND `raceMask_2` = (0 | 0);
-- AllianceDracthyr and HordeDracthyr start with Draconic
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @AllianceDracthyrMask | @HordeDracthyrMask, 0, 138, 0, 'Language: Draconic' FROM DUAL WHERE (@AllianceDracthyrMask | @HordeDracthyrMask) <> 0 OR (0 | 0) <> 0;

DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` = 140 AND `raceMask` = (@AllianceEarthenMask | @HordeEarthenMask) AND `raceMask_2` = (0 | 0);
-- AllianceEarthen and HordeEarthen start with Titan
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @AllianceEarthenMask | @HordeEarthenMask, 0, 140, 0, 'Language: Titan' FROM DUAL WHERE (@AllianceEarthenMask | @HordeEarthenMask) <> 0 OR (0 | 0) <> 0;

DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` = 313 AND `raceMask` = (@MechagnomeMask);
-- Mechagnome start with Gnomish
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @MechagnomeMask, 0, 313, 0, 'Language: Gnomish' FROM DUAL WHERE (@MechagnomeMask) <> 0 OR (0) <> 0;

DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` = 315 AND `raceMask` = (@ZandalariTrollMask);
-- ZandalariTroll start with Troll
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @ZandalariTrollMask, 0, 315, 0, 'Language: Troll' FROM DUAL WHERE (@ZandalariTrollMask) <> 0 OR (0) <> 0;

DELETE FROM `playercreateinfo_skills` WHERE `classMask` = 0 AND `skill` = 759 AND `raceMask` = (@LightforgedDraeneiMask);
-- LightforgedDraenei start with Draenei
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`)
SELECT @LightforgedDraeneiMask, 0, 759, 0, 'Language: Draenei' FROM DUAL WHERE (@LightforgedDraeneiMask) <> 0 OR (0) <> 0;
