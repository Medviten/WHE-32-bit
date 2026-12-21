-- F-161 Turtle World: phase 0x20000000 (spell 14999017's aura) swaps the Eastern Kingdoms' and Kalimdor's tiles Turtle WoW
-- changed for Turtle's. Needs F-152 (its table and core patch) and TerrainPhasing.Enable = 1. Priority above F-153's
-- Cataclysm world (10), so a player with both auras sees Turtle's tiles where both have one.

DELETE FROM `terrain_swap_phase` WHERE `phasemask` = 536870912 AND `terrainswapmap` IN (3161, 3162);
INSERT INTO `terrain_swap_phase` (`map_id`, `phasemask`, `terrainswapmap`, `priority`, `comment`) VALUES
(0, 536870912, 3161, 20, 'F-161 Turtle World: Eastern Kingdoms'),
(1, 536870912, 3162, 20, 'F-161 Turtle World: Kalimdor');
