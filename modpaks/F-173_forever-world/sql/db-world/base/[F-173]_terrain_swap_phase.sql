-- F-173 Forever world phase: phase 0x10000000 (spell 14999020's aura) swaps Open Azeroth's Eastern Kingdoms and
-- Kalimdor tiles that WoW Forever changed for Forever's. Needs F-152 (its table and core patch) and
-- TerrainPhasing.Enable = 1.

DELETE FROM `terrain_swap_phase` WHERE `phasemask` = 268435456 AND `terrainswapmap` IN (3173, 3174);
INSERT INTO `terrain_swap_phase` (`map_id`, `phasemask`, `terrainswapmap`, `priority`, `comment`) VALUES
(0, 268435456, 3173, 30, 'F-173 Forever world: Eastern Kingdoms'),
(1, 268435456, 3174, 30, 'F-173 Forever world: Kalimdor');
