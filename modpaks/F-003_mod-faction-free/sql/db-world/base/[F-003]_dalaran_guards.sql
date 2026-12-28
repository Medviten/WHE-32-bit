-- Let both teams into the Silver Enclave and Sunreaver's Sanctuary in Dalaran. The Guardian Mages' script teleports
-- the other team's players out and roots them (spells 54028, 54029). Without it the guards only stand there: their
-- template is civilian and immune to players and NPCs.
UPDATE `creature_template` SET `ScriptName` = '' WHERE `entry` IN (29254, 29255) AND `ScriptName` = 'npc_mageguard_dalaran';
