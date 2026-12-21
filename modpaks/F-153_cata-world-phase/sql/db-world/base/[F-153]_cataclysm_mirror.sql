-- F-153: the Cataclysm Mirror, which turns the Cataclysm World aura (153001) on or off (spell 14999019, scripted in
-- WHE's src/magic_mirror.cpp). Narkk, Booty Bay's goblin pirate-supplies vendor, sells it for 1 gold; not bound.
DELETE FROM `item_template` WHERE `entry` = 1539000;
INSERT INTO `item_template` SET
  `entry` = 1539000,
  `class` = 0,
  `subclass` = 8,
  `SoundOverrideSubclass` = -1,
  `name` = 'Cataclysm Mirror',
  `displayid` = 1539000,
  `Quality` = 1,
  `ItemLevel` = 1,
  `maxcount` = 1,
  `stackable` = 1,
  `spellid_1` = 14999019,
  `spelltrigger_1` = 0,
  `spellcooldown_1` = 10000,
  `BuyPrice` = 10000,
  `SellPrice` = 2500,
  `description` = 'Gaze into it to step between Azeroth before and after the Cataclysm.',
  `Material` = -1;

DELETE FROM `spell_script_names` WHERE `spell_id` = 14999019;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (14999019, 'spell_whe_magic_mirror');

DELETE FROM `npc_vendor` WHERE `entry` = 2663 AND `item` = 1539000;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`) VALUES (2663, 0, 1539000, 0, 0, 0, 0);
