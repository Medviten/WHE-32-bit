-- F-152 terrain phasing: map-wide terrain swaps by phase bits (read with TerrainPhasing.Enable = 1).
-- A row swaps map_id's tiles for those of terrainswapmap (where it has one, by its WDT on the client and its
-- maps/<id><y><x>.map files on the server) for anything whose phasemask has all of phasemask's bits: players with
-- a phase aura (SPELL_AURA_PHASE, misc value 1 | the bits) and creatures or objects spawned in those phases.
-- phasemask must not include 1 (everyone's). Lower priority goes first where two swaps have the same tile; a
-- zone's phase_definitions swap (F-013's) comes before all of them.

CREATE TABLE IF NOT EXISTS `terrain_swap_phase` (
  `map_id` INT UNSIGNED NOT NULL,
  `phasemask` INT UNSIGNED NOT NULL,
  `terrainswapmap` INT UNSIGNED NOT NULL,
  `priority` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `comment` VARCHAR(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`map_id`, `phasemask`, `terrainswapmap`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='WHE F-152 map-wide terrain swaps by phase';
