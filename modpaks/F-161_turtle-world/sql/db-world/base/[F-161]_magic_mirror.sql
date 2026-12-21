-- F-161: the Magic Mirror, which turns the Turtle World aura (14999017) on or off (spell 14999018, scripted in WHE's
-- src/magic_mirror.cpp). Narkk, Booty Bay's goblin pirate-supplies vendor, sells it for 1 gold; not bound, so it can
-- be traded or put on the auction house.
DELETE FROM `item_template` WHERE `entry` = 1619000;
INSERT INTO `item_template` SET
  `entry` = 1619000,
  `class` = 0,
  `subclass` = 8,
  `SoundOverrideSubclass` = -1,
  `name` = 'Magic Mirror',
  `displayid` = 1619000,
  `Quality` = 1,
  `ItemLevel` = 1,
  `maxcount` = 1,
  `stackable` = 1,
  `spellid_1` = 14999018,
  `spelltrigger_1` = 0,
  `spellcooldown_1` = 10000,
  `BuyPrice` = 10000,
  `SellPrice` = 2500,
  `description` = 'Gaze into it to step between Azeroth and the world Turtle WoW made.',
  `Material` = -1;

DELETE FROM `spell_script_names` WHERE `spell_id` = 14999018;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (14999018, 'spell_whe_magic_mirror');

DELETE FROM `npc_vendor` WHERE `entry` = 2663 AND `item` = 1619000;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`) VALUES (2663, 0, 1619000, 0, 0, 0, 0);
