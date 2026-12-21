-- F-153 Cataclysm world phase: phase 0x40000000 (spell 153001's aura) swaps Open Azeroth's Eastern Kingdoms and
-- Kalimdor tiles that Cataclysm changed for Cataclysm's. Needs F-152 (its table and core patch) and
-- TerrainPhasing.Enable = 1.

DELETE FROM `terrain_swap_phase` WHERE `phasemask` = 1073741824 AND `terrainswapmap` IN (3153, 3154);
INSERT INTO `terrain_swap_phase` (`map_id`, `phasemask`, `terrainswapmap`, `priority`, `comment`) VALUES
(0, 1073741824, 3153, 10, 'F-153 Cataclysm world: Eastern Kingdoms'),
(1, 1073741824, 3154, 10, 'F-153 Cataclysm world: Kalimdor');
