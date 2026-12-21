-- F-137 Emergency First Aid (54951 Alliance, 59930 Horde): the survivors are bandaged by talking to them
-- (npc_er_beach_survivor's sGossipHello credits the player). The spellclick npcflag the generator gives them never let
-- players click them, even with npc_spellclick_spells rows, so they get the gossip flag instead. Hand-written.
-- IconName gives them the interact cursor (the client reads it from its creature cache, so a cached client needs its
-- Cache\WDB cleared to see it).
UPDATE `creature_template` SET `npcflag` = 1, `IconName` = 'Interact' WHERE `entry` IN (156609, 156610, 156612, 166786, 166791, 166796);
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` IN (156609, 156610, 156612, 166786, 166791, 166796);
