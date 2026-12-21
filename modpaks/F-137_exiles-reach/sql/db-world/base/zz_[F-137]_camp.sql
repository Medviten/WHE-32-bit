-- F-137 Enhanced Combat Tactics (59254 Alliance, 59933 Horde): the sparring partners npc_er_combat_trainer summons
-- kept retail's credit-dummy unit_flags 0x2000040 (0x2000000 not selectable), so players could neither target nor hit
-- them and never got the quest's credits. Hand-written.
UPDATE `creature_template` SET `unit_flags` = 0 WHERE `entry` IN (164577, 166916);
