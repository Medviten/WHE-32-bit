-- soundentries rows ported from Cataclysm 4.0.6a (build 13623) by tools/races/cata406_dbc_port.py,
-- for F-150 by cata_archaeology_port.py. Regenerate them with it rather than editing them here.

-- 23288 SPELL_Survey_AnimEvent (sound\effects\deathimpacts: mDeathImpactMediumDirtA.wav)
DELETE FROM `soundentries` WHERE `id` = 23288;
INSERT INTO `soundentries` SET
  `id` = 23288,
  `sound_type` = 1,
  `name` = 'SPELL_Survey_AnimEvent',
  `file_1` = 'mDeathImpactMediumDirtA.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\effects\\deathimpacts',
  `volume` = 0.2,
  `flags` = 1024,
  `min_distance` = 4,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 23314 SPELL_ArchaeologyItem_Impact (sound\interface\pickup: PutDownGems.wav)
DELETE FROM `soundentries` WHERE `id` = 23314;
INSERT INTO `soundentries` SET
  `id` = 23314,
  `sound_type` = 1,
  `name` = 'SPELL_ArchaeologyItem_Impact',
  `file_1` = 'PutDownGems.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\interface\\pickup',
  `volume` = 0.69,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;
