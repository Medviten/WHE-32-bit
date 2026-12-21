-- soundentries rows ported from Cataclysm 4.0.6a (build 13623) by tools/races/cata406_dbc_port.py,
-- for F-130 (see its readme). Regenerate them with it rather than editing them here.

-- 15829 Archimonde_Fire (w/fade) (sound\doodad: FlameCircleLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 15829;
INSERT INTO `soundentries` SET
  `id` = 15829,
  `sound_type` = 1,
  `name` = 'Archimonde_Fire (w/fade)',
  `file_1` = 'FlameCircleLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.4,
  `flags` = 512,
  `min_distance` = 7,
  `distance_cutoff` = 30,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 15919 Crackling_bolt (sound\doodad: silvermystlightningbolt01var1.wav)
DELETE FROM `soundentries` WHERE `id` = 15919;
INSERT INTO `soundentries` SET
  `id` = 15919,
  `sound_type` = 1,
  `name` = 'Crackling_bolt',
  `file_1` = 'silvermystlightningbolt01var1.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 15928 1HWhoosh_Miss (sound\item\weapons\missswings: misswhoosh1handed.wav)
DELETE FROM `soundentries` WHERE `id` = 15928;
INSERT INTO `soundentries` SET
  `id` = 15928,
  `sound_type` = 1,
  `name` = '1HWhoosh_Miss',
  `file_1` = 'misswhoosh1handed.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\item\\weapons\\missswings',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 15929 Goblin Shredder Saw Throw (sound\creature\goblinshredder: GoblinShredderAttackA.wav, GoblinShredderAttackB.wav, GoblinShredderAttackC.wav)
DELETE FROM `soundentries` WHERE `id` = 15929;
INSERT INTO `soundentries` SET
  `id` = 15929,
  `sound_type` = 1,
  `name` = 'Goblin Shredder Saw Throw',
  `file_1` = 'GoblinShredderAttackA.wav',
  `frequency_1` = 1,
  `file_2` = 'GoblinShredderAttackB.wav',
  `frequency_2` = 1,
  `file_3` = 'GoblinShredderAttackC.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\creature\\goblinshredder',
  `volume` = 1,
  `flags` = 0,
  `min_distance` = 1,
  `distance_cutoff` = 40,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 15939 RaptorScream (sound\creature\raptor: mraptorattackb.wav)
DELETE FROM `soundentries` WHERE `id` = 15939;
INSERT INTO `soundentries` SET
  `id` = 15939,
  `sound_type` = 1,
  `name` = 'RaptorScream',
  `file_1` = 'mraptorattackb.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\creature\\raptor',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 15975 Mortar_Tube_Launch_02 (sound\doodad: pvp_lordaeron_door_close.wav)
DELETE FROM `soundentries` WHERE `id` = 15975;
INSERT INTO `soundentries` SET
  `id` = 15975,
  `sound_type` = 1,
  `name` = 'Mortar_Tube_Launch_02',
  `file_1` = 'pvp_lordaeron_door_close.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 16381 Zeppelin Horn (sound\doodad: zeppelinhorn.wav)
DELETE FROM `soundentries` WHERE `id` = 16381;
INSERT INTO `soundentries` SET
  `id` = 16381,
  `sound_type` = 1,
  `name` = 'Zeppelin Horn',
  `file_1` = 'zeppelinhorn.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 16418 DynamiteExplode (Lost Isles) (sound\spells: smallexplosions_generic_01.wav, smallexplosions_generic_02.wav, smallexplosions_generic_03.wav)
DELETE FROM `soundentries` WHERE `id` = 16418;
INSERT INTO `soundentries` SET
  `id` = 16418,
  `sound_type` = 1,
  `name` = 'DynamiteExplode (Lost Isles)',
  `file_1` = 'smallexplosions_generic_01.wav',
  `frequency_1` = 1,
  `file_2` = 'smallexplosions_generic_02.wav',
  `frequency_2` = 1,
  `file_3` = 'smallexplosions_generic_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 1024,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 16549 Call Lightning Precast (Looping) (sound\spells: PreCastNatureMagicMedium.wav)
DELETE FROM `soundentries` WHERE `id` = 16549;
INSERT INTO `soundentries` SET
  `id` = 16549,
  `sound_type` = 1,
  `name` = 'Call Lightning Precast (Looping)',
  `file_1` = 'PreCastNatureMagicMedium.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 16556 Steam Tank Drive (looping) (sound\doodad: steamtankdrive.wav)
DELETE FROM `soundentries` WHERE `id` = 16556;
INSERT INTO `soundentries` SET
  `id` = 16556,
  `sound_type` = 1,
  `name` = 'Steam Tank Drive (looping)',
  `file_1` = 'steamtankdrive.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 17431 EarthElemental_Summon (sound\creature\elementalearth: melementalearthaggroa.wav)
DELETE FROM `soundentries` WHERE `id` = 17431;
INSERT INTO `soundentries` SET
  `id` = 17431,
  `sound_type` = 1,
  `name` = 'EarthElemental_Summon',
  `file_1` = 'melementalearthaggroa.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\creature\\elementalearth',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 17671 Wolf Howl (sound\creature\wolf: wolfstandvar4.wav, wolfstandvar4b.wav)
DELETE FROM `soundentries` WHERE `id` = 17671;
INSERT INTO `soundentries` SET
  `id` = 17671,
  `sound_type` = 1,
  `name` = 'Wolf Howl',
  `file_1` = 'wolfstandvar4.wav',
  `frequency_1` = 1,
  `file_2` = 'wolfstandvar4b.wav',
  `frequency_2` = 1,
  `base_dir` = 'sound\\creature\\wolf',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 17801 Death Impact - Colossal - Dirt and Grass (sound\effects\deathimpacts: mdeathimpactcolossalgrassa.wav, mdeathimpactcolossaldirta.wav)
DELETE FROM `soundentries` WHERE `id` = 17801;
INSERT INTO `soundentries` SET
  `id` = 17801,
  `sound_type` = 1,
  `name` = 'Death Impact - Colossal - Dirt and Grass',
  `file_1` = 'mdeathimpactcolossalgrassa.wav',
  `frequency_1` = 1,
  `file_2` = 'mdeathimpactcolossaldirta.wav',
  `frequency_2` = 1,
  `base_dir` = 'sound\\effects\\deathimpacts',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 17943 Rope (Strained) (sound\doodad: ropecreak05.wav)
DELETE FROM `soundentries` WHERE `id` = 17943;
INSERT INTO `soundentries` SET
  `id` = 17943,
  `sound_type` = 1,
  `name` = 'Rope (Strained)',
  `file_1` = 'ropecreak05.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 7,
  `distance_cutoff` = 30,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 17971 Goblin Crazy Machine 4 Loop (sound\doodad: goblin_crazymachine_04.wav)
DELETE FROM `soundentries` WHERE `id` = 17971;
INSERT INTO `soundentries` SET
  `id` = 17971,
  `sound_type` = 1,
  `name` = 'Goblin Crazy Machine 4 Loop',
  `file_1` = 'goblin_crazymachine_04.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 17980 Metal on Flesh Thud (sound\item\weapons\mace2hmetal: 2hmacemetalhitfleshcrit.wav)
DELETE FROM `soundentries` WHERE `id` = 17980;
INSERT INTO `soundentries` SET
  `id` = 17980,
  `sound_type` = 1,
  `name` = 'Metal on Flesh Thud',
  `file_1` = '2hmacemetalhitfleshcrit.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\item\\weapons\\mace2hmetal',
  `volume` = 0.9,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18172 COMBAT_Impact_2HMaceHitPlate (sound\item\weapons\mace2h: 2hmacehitplate1a.wav, 2hmacehitplate1b.wav, 2hmacehitplate1c.wav)
DELETE FROM `soundentries` WHERE `id` = 18172;
INSERT INTO `soundentries` SET
  `id` = 18172,
  `sound_type` = 4,
  `name` = 'COMBAT_Impact_2HMaceHitPlate',
  `file_1` = '2hmacehitplate1a.wav',
  `frequency_1` = 1,
  `file_2` = '2hmacehitplate1b.wav',
  `frequency_2` = 1,
  `file_3` = '2hmacehitplate1c.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\item\\weapons\\mace2h',
  `volume` = 0.6,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18173 Cage Closed (sound\doodad: g_cageclosed.wav)
DELETE FROM `soundentries` WHERE `id` = 18173;
INSERT INTO `soundentries` SET
  `id` = 18173,
  `sound_type` = 1,
  `name` = 'Cage Closed',
  `file_1` = 'g_cageclosed.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18181 SPELL_EvolutionCosmetic_Cast (sound\spells: spell_evolutioncosmeticcast_01.wav, spell_evolutioncosmeticcast_02.wav, spell_evolutioncosmeticcast_03.wav, spell_evolutioncosmeticcast_04.wav, spell_evolutioncosmeticcast_05.wav)
DELETE FROM `soundentries` WHERE `id` = 18181;
INSERT INTO `soundentries` SET
  `id` = 18181,
  `sound_type` = 1,
  `name` = 'SPELL_EvolutionCosmetic_Cast',
  `file_1` = 'spell_evolutioncosmeticcast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_evolutioncosmeticcast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_evolutioncosmeticcast_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_evolutioncosmeticcast_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_evolutioncosmeticcast_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.1,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18182 SPELL_EvolutionCosmetic_Impact (sound\spells: spell_evolutioncosmeticimpact_01.wav, spell_evolutioncosmeticimpact_02.wav, spell_evolutioncosmeticimpact_03.wav, spell_evolutioncosmeticimpact_04.wav, spell_evolutioncosmeticimpact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 18182;
INSERT INTO `soundentries` SET
  `id` = 18182,
  `sound_type` = 1,
  `name` = 'SPELL_EvolutionCosmetic_Impact',
  `file_1` = 'spell_evolutioncosmeticimpact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_evolutioncosmeticimpact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_evolutioncosmeticimpact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_evolutioncosmeticimpact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_evolutioncosmeticimpact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18183 SPELL_FrostCleave_Cast (sound\spells: spell_frostcleave_cast_01.wav, spell_frostcleave_cast_02.wav, spell_frostcleave_cast_03.wav, spell_frostcleave_cast_04.wav, spell_frostcleave_cast_05.wav, spell_frostcleave_cast_06.wav)
DELETE FROM `soundentries` WHERE `id` = 18183;
INSERT INTO `soundentries` SET
  `id` = 18183,
  `sound_type` = 1,
  `name` = 'SPELL_FrostCleave_Cast',
  `file_1` = 'spell_frostcleave_cast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_frostcleave_cast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_frostcleave_cast_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_frostcleave_cast_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_frostcleave_cast_05.wav',
  `frequency_5` = 1,
  `file_6` = 'spell_frostcleave_cast_06.wav',
  `frequency_6` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18184 SPELL_LeapingRush (sound\spells: spell_leapingrush_01.wav, spell_leapingrush_02.wav, spell_leapingrush_03.wav, spell_leapingrush_04.wav)
DELETE FROM `soundentries` WHERE `id` = 18184;
INSERT INTO `soundentries` SET
  `id` = 18184,
  `sound_type` = 1,
  `name` = 'SPELL_LeapingRush',
  `file_1` = 'spell_leapingrush_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_leapingrush_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_leapingrush_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_leapingrush_04.wav',
  `frequency_4` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18188 SPELL_Fire_Cast (sound\spells: spell_uni_firecast_01.wav, spell_uni_firecast_02.wav, spell_uni_firecast_03.wav, spell_uni_firecast_04.wav, spell_uni_firecast_05.wav, spell_uni_firecast_06.wav)
DELETE FROM `soundentries` WHERE `id` = 18188;
INSERT INTO `soundentries` SET
  `id` = 18188,
  `sound_type` = 1,
  `name` = 'SPELL_Fire_Cast',
  `file_1` = 'spell_uni_firecast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_uni_firecast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_uni_firecast_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_uni_firecast_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_uni_firecast_05.wav',
  `frequency_5` = 1,
  `file_6` = 'spell_uni_firecast_06.wav',
  `frequency_6` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18189 FX_GlassBottleThrow (sound\spells: spell_uni_glassbottlethrow_01.wav, spell_uni_glassbottlethrow_02.wav, spell_uni_glassbottlethrow_03.wav, spell_uni_glassbottlethrow_04.wav, spell_uni_glassbottlethrow_05.wav, spell_uni_glassbottlethrow_06.wav, spell_uni_glassbottlethrow_07.wav)
DELETE FROM `soundentries` WHERE `id` = 18189;
INSERT INTO `soundentries` SET
  `id` = 18189,
  `sound_type` = 1,
  `name` = 'FX_GlassBottleThrow',
  `file_1` = 'spell_uni_glassbottlethrow_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_uni_glassbottlethrow_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_uni_glassbottlethrow_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_uni_glassbottlethrow_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_uni_glassbottlethrow_05.wav',
  `frequency_5` = 1,
  `file_6` = 'spell_uni_glassbottlethrow_06.wav',
  `frequency_6` = 1,
  `file_7` = 'spell_uni_glassbottlethrow_07.wav',
  `frequency_7` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18191 FX_RopeThrow (sound\spells: spell_uni_ropethrow_01.wav, spell_uni_ropethrow_02.wav, spell_uni_ropethrow_03.wav, spell_uni_ropethrow_04.wav, spell_uni_ropethrow_05.wav)
DELETE FROM `soundentries` WHERE `id` = 18191;
INSERT INTO `soundentries` SET
  `id` = 18191,
  `sound_type` = 1,
  `name` = 'FX_RopeThrow',
  `file_1` = 'spell_uni_ropethrow_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_uni_ropethrow_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_uni_ropethrow_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_uni_ropethrow_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_uni_ropethrow_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18323 SPELL_ArcaneInfusion_Cast (sound\spells: fx_arcane_infusion_cast_01.wav, fx_arcane_infusion_cast_02.wav, fx_arcane_infusion_cast_03.wav, fx_arcane_infusion_cast_04.wav, fx_arcane_infusion_cast_05.wav)
DELETE FROM `soundentries` WHERE `id` = 18323;
INSERT INTO `soundentries` SET
  `id` = 18323,
  `sound_type` = 1,
  `name` = 'SPELL_ArcaneInfusion_Cast',
  `file_1` = 'fx_arcane_infusion_cast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_arcane_infusion_cast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_arcane_infusion_cast_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_arcane_infusion_cast_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_arcane_infusion_cast_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18333 SPELL_Shrink_Impact (sound\spells: fx_quest_shrink_impact_01.wav, fx_quest_shrink_impact_02.wav, fx_quest_shrink_impact_03.wav, fx_quest_shrink_impact_04.wav, fx_quest_shrink_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 18333;
INSERT INTO `soundentries` SET
  `id` = 18333,
  `sound_type` = 1,
  `name` = 'SPELL_Shrink_Impact',
  `file_1` = 'fx_quest_shrink_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_quest_shrink_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_quest_shrink_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_quest_shrink_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_quest_shrink_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18336 SPELL_WaterBolt_Impact (sound\spells: fx_waterbolt_impact_01.wav, fx_waterbolt_impact_02.wav, fx_waterbolt_impact_03.wav, fx_waterbolt_impact_04.wav, fx_waterbolt_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 18336;
INSERT INTO `soundentries` SET
  `id` = 18336,
  `sound_type` = 1,
  `name` = 'SPELL_WaterBolt_Impact',
  `file_1` = 'fx_waterbolt_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_waterbolt_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_waterbolt_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_waterbolt_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_waterbolt_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18337 SPELL_WaterBolt_Missile_Loop (sound\spells: fx_waterbolt_missile_lp_01.wav, fx_waterbolt_missile_lp_02.wav, fx_waterbolt_missile_lp_03.wav, fx_waterbolt_missile_lp_04.wav, fx_waterbolt_missile_lp_05.wav, fx_waterbolt_missile_lp_06.wav)
DELETE FROM `soundentries` WHERE `id` = 18337;
INSERT INTO `soundentries` SET
  `id` = 18337,
  `sound_type` = 1,
  `name` = 'SPELL_WaterBolt_Missile_Loop',
  `file_1` = 'fx_waterbolt_missile_lp_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_waterbolt_missile_lp_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_waterbolt_missile_lp_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_waterbolt_missile_lp_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_waterbolt_missile_lp_05.wav',
  `frequency_5` = 1,
  `file_6` = 'fx_waterbolt_missile_lp_06.wav',
  `frequency_6` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18338 SPELL_WaterBolt_Precast_Loop (sound\spells: fx_waterbolt_precast_lp_01.wav, fx_waterbolt_precast_lp_02.wav, fx_waterbolt_precast_lp_03.wav, fx_waterbolt_precast_lp_04.wav, fx_waterbolt_precast_lp_05.wav)
DELETE FROM `soundentries` WHERE `id` = 18338;
INSERT INTO `soundentries` SET
  `id` = 18338,
  `sound_type` = 1,
  `name` = 'SPELL_WaterBolt_Precast_Loop',
  `file_1` = 'fx_waterbolt_precast_lp_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_waterbolt_precast_lp_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_waterbolt_precast_lp_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_waterbolt_precast_lp_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_waterbolt_precast_lp_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18369 Halls of Origination - Anhuur - Searing Flames Periodic Aura (sound\doodad: twilightshammer_summoningportal_fire01_05.wav, twilightshammer_summoningportal_fire01_06.wav, twilightshammer_summoningportal_fire01_07.wav)
DELETE FROM `soundentries` WHERE `id` = 18369;
INSERT INTO `soundentries` SET
  `id` = 18369,
  `sound_type` = 1,
  `name` = 'Halls of Origination - Anhuur - Searing Flames Periodic Aura',
  `file_1` = 'twilightshammer_summoningportal_fire01_05.wav',
  `frequency_1` = 1,
  `file_2` = 'twilightshammer_summoningportal_fire01_06.wav',
  `frequency_2` = 1,
  `file_3` = 'twilightshammer_summoningportal_fire01_07.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18371 SPELL_BurningLightBeam_Impact (sound\spells: fx_burninglightbeam_impact_01.wav, fx_burninglightbeam_impact_02.wav, fx_burninglightbeam_impact_03.wav, fx_burninglightbeam_impact_04.wav)
DELETE FROM `soundentries` WHERE `id` = 18371;
INSERT INTO `soundentries` SET
  `id` = 18371,
  `sound_type` = 1,
  `name` = 'SPELL_BurningLightBeam_Impact',
  `file_1` = 'fx_burninglightbeam_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_burninglightbeam_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_burninglightbeam_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_burninglightbeam_impact_04.wav',
  `frequency_4` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18411 SPELL_FrostBurst_Impact (sound\spells: iceblastimpact.wav)
DELETE FROM `soundentries` WHERE `id` = 18411;
INSERT INTO `soundentries` SET
  `id` = 18411,
  `sound_type` = 1,
  `name` = 'SPELL_FrostBurst_Impact',
  `file_1` = 'iceblastimpact.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18445 FX_MachineGun_Cast (sound\spells: fx_uni_machineguneffect_cast_01.wav, fx_uni_machineguneffect_cast_02.wav, fx_uni_machineguneffect_cast_03.wav, fx_uni_machineguneffect_cast_04.wav, fx_uni_machineguneffect_cast_05.wav)
DELETE FROM `soundentries` WHERE `id` = 18445;
INSERT INTO `soundentries` SET
  `id` = 18445,
  `sound_type` = 1,
  `name` = 'FX_MachineGun_Cast',
  `file_1` = 'fx_uni_machineguneffect_cast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_uni_machineguneffect_cast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_uni_machineguneffect_cast_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_uni_machineguneffect_cast_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_uni_machineguneffect_cast_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 1,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18517 SPELL_CrystalShatter (sound\spells: fx_uni_crystal_shatter_01.wav)
DELETE FROM `soundentries` WHERE `id` = 18517;
INSERT INTO `soundentries` SET
  `id` = 18517,
  `sound_type` = 1,
  `name` = 'SPELL_CrystalShatter',
  `file_1` = 'fx_uni_crystal_shatter_01.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18519 Resonating Crystal (sound\spells: fx_uni_crystal_strike_01.wav)
DELETE FROM `soundentries` WHERE `id` = 18519;
INSERT INTO `soundentries` SET
  `id` = 18519,
  `sound_type` = 1,
  `name` = 'Resonating Crystal',
  `file_1` = 'fx_uni_crystal_strike_01.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 18730 FX_Explosion_ProjectileLaunchMedium (sound\doodad: fx_explosionprojectilelaunchmedium_01.wav, fx_explosionprojectilelaunchmedium_02.wav, fx_explosionprojectilelaunchmedium_03.wav, fx_explosionprojectilelaunchmedium_04.wav, fx_explosionprojectilelaunchmedium_05.wav, fx_explosionprojectilelaunchmedium_06.wav, fx_explosionprojectilelaunchmedium_07.wav, fx_explosionprojectilelaunchmedium_08.wav, fx_explosionprojectilelaunchmedium_09.wav, fx_explosionprojectilelaunchmedium_10.wav)
DELETE FROM `soundentries` WHERE `id` = 18730;
INSERT INTO `soundentries` SET
  `id` = 18730,
  `sound_type` = 1,
  `name` = 'FX_Explosion_ProjectileLaunchMedium',
  `file_1` = 'fx_explosionprojectilelaunchmedium_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_explosionprojectilelaunchmedium_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_explosionprojectilelaunchmedium_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_explosionprojectilelaunchmedium_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_explosionprojectilelaunchmedium_05.wav',
  `frequency_5` = 1,
  `file_6` = 'fx_explosionprojectilelaunchmedium_06.wav',
  `frequency_6` = 1,
  `file_7` = 'fx_explosionprojectilelaunchmedium_07.wav',
  `frequency_7` = 1,
  `file_8` = 'fx_explosionprojectilelaunchmedium_08.wav',
  `frequency_8` = 1,
  `file_9` = 'fx_explosionprojectilelaunchmedium_09.wav',
  `frequency_9` = 1,
  `file_10` = 'fx_explosionprojectilelaunchmedium_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19290 FX_Explosion_StoneMedium (sound\doodad: go_explodingstoneimpact01_01.wav, go_explodingstoneimpact01_02.wav, go_explodingstoneimpact01_03.wav, go_explodingstoneimpact01_04.wav, go_explodingstoneimpact01_05.wav, go_explodingstoneimpact01_06.wav, go_explodingstoneimpact01_07.wav, go_explodingstoneimpact01_08.wav, go_explodingstoneimpact01_09.wav, go_explodingstoneimpact01_10.wav)
DELETE FROM `soundentries` WHERE `id` = 19290;
INSERT INTO `soundentries` SET
  `id` = 19290,
  `sound_type` = 1,
  `name` = 'FX_Explosion_StoneMedium',
  `file_1` = 'go_explodingstoneimpact01_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_explodingstoneimpact01_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_explodingstoneimpact01_03.wav',
  `frequency_3` = 1,
  `file_4` = 'go_explodingstoneimpact01_04.wav',
  `frequency_4` = 1,
  `file_5` = 'go_explodingstoneimpact01_05.wav',
  `frequency_5` = 1,
  `file_6` = 'go_explodingstoneimpact01_06.wav',
  `frequency_6` = 1,
  `file_7` = 'go_explodingstoneimpact01_07.wav',
  `frequency_7` = 1,
  `file_8` = 'go_explodingstoneimpact01_08.wav',
  `frequency_8` = 1,
  `file_9` = 'go_explodingstoneimpact01_09.wav',
  `frequency_9` = 1,
  `file_10` = 'go_explodingstoneimpact01_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19365 SPELL_Evolution_PreCast (sound\spells: Ingvar_PreResPurpleBeamLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 19365;
INSERT INTO `soundentries` SET
  `id` = 19365,
  `sound_type` = 1,
  `name` = 'SPELL_Evolution_PreCast',
  `file_1` = 'Ingvar_PreResPurpleBeamLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.3,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19490 SPELL_TwilightBolt_Cast (sound\spells: FieBlast_Blue_ImpactA.wav, FieBlast_Blue_ImpactB.wav, FieBlast_Blue_ImpactC.wav)
DELETE FROM `soundentries` WHERE `id` = 19490;
INSERT INTO `soundentries` SET
  `id` = 19490,
  `sound_type` = 1,
  `name` = 'SPELL_TwilightBolt_Cast',
  `file_1` = 'FieBlast_Blue_ImpactA.wav',
  `frequency_1` = 1,
  `file_2` = 'FieBlast_Blue_ImpactB.wav',
  `frequency_2` = 1,
  `file_3` = 'FieBlast_Blue_ImpactC.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19491 SPELL_TwilightBolt_Impact (sound\spells: felfireimpact_01.wav, felfireimpact_02.wav, felfireimpact_03.wav)
DELETE FROM `soundentries` WHERE `id` = 19491;
INSERT INTO `soundentries` SET
  `id` = 19491,
  `sound_type` = 1,
  `name` = 'SPELL_TwilightBolt_Impact',
  `file_1` = 'felfireimpact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'felfireimpact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'felfireimpact_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19492 SPELL_TwilightBolt_MissileLoop (sound\spells: ChaosBoltMissile.wav)
DELETE FROM `soundentries` WHERE `id` = 19492;
INSERT INTO `soundentries` SET
  `id` = 19492,
  `sound_type` = 1,
  `name` = 'SPELL_TwilightBolt_MissileLoop',
  `file_1` = 'ChaosBoltMissile.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 19747 SPELL_EarthShards_Cast (sound\doodad: go_explodingstoneimpact01_01.wav, go_explodingstoneimpact01_02.wav, go_explodingstoneimpact01_03.wav, go_explodingstoneimpact01_04.wav, go_explodingstoneimpact01_05.wav, go_explodingstoneimpact01_06.wav, go_explodingstoneimpact01_07.wav, go_explodingstoneimpact01_08.wav, go_explodingstoneimpact01_09.wav, go_explodingstoneimpact01_10.wav)
DELETE FROM `soundentries` WHERE `id` = 19747;
INSERT INTO `soundentries` SET
  `id` = 19747,
  `sound_type` = 1,
  `name` = 'SPELL_EarthShards_Cast',
  `file_1` = 'go_explodingstoneimpact01_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_explodingstoneimpact01_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_explodingstoneimpact01_03.wav',
  `frequency_3` = 1,
  `file_4` = 'go_explodingstoneimpact01_04.wav',
  `frequency_4` = 1,
  `file_5` = 'go_explodingstoneimpact01_05.wav',
  `frequency_5` = 1,
  `file_6` = 'go_explodingstoneimpact01_06.wav',
  `frequency_6` = 1,
  `file_7` = 'go_explodingstoneimpact01_07.wav',
  `frequency_7` = 1,
  `file_8` = 'go_explodingstoneimpact01_08.wav',
  `frequency_8` = 1,
  `file_9` = 'go_explodingstoneimpact01_09.wav',
  `frequency_9` = 1,
  `file_10` = 'go_explodingstoneimpact01_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.6,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19774 SPELL_Overcharge_Channel_Loop (sound\spells: lightning_fel_precast_low_hand.wav)
DELETE FROM `soundentries` WHERE `id` = 19774;
INSERT INTO `soundentries` SET
  `id` = 19774,
  `sound_type` = 1,
  `name` = 'SPELL_Overcharge_Channel_Loop',
  `file_1` = 'lightning_fel_precast_low_hand.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19889 SPELL_LightningCharged_State_Loop (sound\spells: spell_gatheredstorms_state_loop_01.wav, spell_gatheredstorms_state_loop_02.wav, spell_gatheredstorms_state_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 19889;
INSERT INTO `soundentries` SET
  `id` = 19889,
  `sound_type` = 1,
  `name` = 'SPELL_LightningCharged_State_Loop',
  `file_1` = 'spell_gatheredstorms_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_gatheredstorms_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_gatheredstorms_state_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.1,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19892 SPELL_DeathCultistDisguise_Cast (sound\spells: Vanish.wav)
DELETE FROM `soundentries` WHERE `id` = 19892;
INSERT INTO `soundentries` SET
  `id` = 19892,
  `sound_type` = 1,
  `name` = 'SPELL_DeathCultistDisguise_Cast',
  `file_1` = 'Vanish.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 19896 FX_Explosion_NormalSmallWithDebris (sound\spells: smallexplosions_generic_01.wav, smallexplosions_generic_02.wav, smallexplosions_generic_03.wav)
DELETE FROM `soundentries` WHERE `id` = 19896;
INSERT INTO `soundentries` SET
  `id` = 19896,
  `sound_type` = 1,
  `name` = 'FX_Explosion_NormalSmallWithDebris',
  `file_1` = 'smallexplosions_generic_01.wav',
  `frequency_1` = 1,
  `file_2` = 'smallexplosions_generic_02.wav',
  `frequency_2` = 1,
  `file_3` = 'smallexplosions_generic_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 1024,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19897 SPELL_CauldronExplosion_Impact (sound\spells: smallexplosions_generic_01.wav, smallexplosions_generic_02.wav, smallexplosions_generic_03.wav)
DELETE FROM `soundentries` WHERE `id` = 19897;
INSERT INTO `soundentries` SET
  `id` = 19897,
  `sound_type` = 1,
  `name` = 'SPELL_CauldronExplosion_Impact',
  `file_1` = 'smallexplosions_generic_01.wav',
  `frequency_1` = 1,
  `file_2` = 'smallexplosions_generic_02.wav',
  `frequency_2` = 1,
  `file_3` = 'smallexplosions_generic_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 1024,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19899 SPELL_FireyBoulder_AreaImpact (sound\spells: Cannon_Impact_Dust1.wav, Cannon_Impact_Dust2.wav, Cannon_Impact_Dust3.wav)
DELETE FROM `soundentries` WHERE `id` = 19899;
INSERT INTO `soundentries` SET
  `id` = 19899,
  `sound_type` = 1,
  `name` = 'SPELL_FireyBoulder_AreaImpact',
  `file_1` = 'Cannon_Impact_Dust1.wav',
  `frequency_1` = 1,
  `file_2` = 'Cannon_Impact_Dust2.wav',
  `frequency_2` = 1,
  `file_3` = 'Cannon_Impact_Dust3.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 30,
  `distance_cutoff` = 160,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19909 SPELL_BuryBlade_ State_Loop (sound\spells: festergut_inhale_gas_loop_01.wav, festergut_inhale_gas_loop_02.wav)
DELETE FROM `soundentries` WHERE `id` = 19909;
INSERT INTO `soundentries` SET
  `id` = 19909,
  `sound_type` = 1,
  `name` = 'SPELL_BuryBlade_ State_Loop',
  `file_1` = 'festergut_inhale_gas_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'festergut_inhale_gas_loop_02.wav',
  `frequency_2` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 19910 SPELL_TwoFistedSkullBash_Impact (sound\item\weapons\mace2h: 2hMaceHitFlesh1a.wav, 2hMaceHitFlesh1b.wav, 2hMaceHitFlesh1c.wav)
DELETE FROM `soundentries` WHERE `id` = 19910;
INSERT INTO `soundentries` SET
  `id` = 19910,
  `sound_type` = 1,
  `name` = 'SPELL_TwoFistedSkullBash_Impact',
  `file_1` = '2hMaceHitFlesh1a.wav',
  `frequency_1` = 1,
  `file_2` = '2hMaceHitFlesh1b.wav',
  `frequency_2` = 1,
  `file_3` = '2hMaceHitFlesh1c.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\item\\weapons\\mace2h',
  `volume` = 0.55,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 19913 SPELL_BuryBlade_Impact (sound\spells: Blade_of_Azzinoth_Impact.wav)
DELETE FROM `soundentries` WHERE `id` = 19913;
INSERT INTO `soundentries` SET
  `id` = 19913,
  `sound_type` = 1,
  `name` = 'SPELL_BuryBlade_Impact',
  `file_1` = 'Blade_of_Azzinoth_Impact.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 15,
  `distance_cutoff` = 60,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20056 SPELL_DustExplosion_Impact (sound\doodad: go_explodingstoneimpact01_01.wav, go_explodingstoneimpact01_02.wav, go_explodingstoneimpact01_03.wav, go_explodingstoneimpact01_04.wav, go_explodingstoneimpact01_05.wav, go_explodingstoneimpact01_06.wav, go_explodingstoneimpact01_07.wav, go_explodingstoneimpact01_08.wav, go_explodingstoneimpact01_09.wav, go_explodingstoneimpact01_10.wav)
DELETE FROM `soundentries` WHERE `id` = 20056;
INSERT INTO `soundentries` SET
  `id` = 20056,
  `sound_type` = 1,
  `name` = 'SPELL_DustExplosion_Impact',
  `file_1` = 'go_explodingstoneimpact01_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_explodingstoneimpact01_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_explodingstoneimpact01_03.wav',
  `frequency_3` = 1,
  `file_4` = 'go_explodingstoneimpact01_04.wav',
  `frequency_4` = 1,
  `file_5` = 'go_explodingstoneimpact01_05.wav',
  `frequency_5` = 1,
  `file_6` = 'go_explodingstoneimpact01_06.wav',
  `frequency_6` = 1,
  `file_7` = 'go_explodingstoneimpact01_07.wav',
  `frequency_7` = 1,
  `file_8` = 'go_explodingstoneimpact01_08.wav',
  `frequency_8` = 1,
  `file_9` = 'go_explodingstoneimpact01_09.wav',
  `frequency_9` = 1,
  `file_10` = 'go_explodingstoneimpact01_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.4,
  `flags` = 0,
  `min_distance` = 30,
  `distance_cutoff` = 75,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20057 SPELL_BurnCorpse_State_Loop (sound\doodad: StratholmeFireSmokeEmberS.wav)
DELETE FROM `soundentries` WHERE `id` = 20057;
INSERT INTO `soundentries` SET
  `id` = 20057,
  `sound_type` = 1,
  `name` = 'SPELL_BurnCorpse_State_Loop',
  `file_1` = 'StratholmeFireSmokeEmberS.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.4,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20058 SPELL_BurnCorpse_Impact (sound\spells: MeltOreTarget.wav)
DELETE FROM `soundentries` WHERE `id` = 20058;
INSERT INTO `soundentries` SET
  `id` = 20058,
  `sound_type` = 1,
  `name` = 'SPELL_BurnCorpse_Impact',
  `file_1` = 'MeltOreTarget.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.4,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20062 SPELL_PortalToHighbankVisual_State_Loop (sound\doodad: MagePortals.wav)
DELETE FROM `soundentries` WHERE `id` = 20062;
INSERT INTO `soundentries` SET
  `id` = 20062,
  `sound_type` = 1,
  `name` = 'SPELL_PortalToHighbankVisual_State_Loop',
  `file_1` = 'MagePortals.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.1,
  `flags` = 512,
  `min_distance` = 5,
  `distance_cutoff` = 15,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20063 SPELL_BuryBlade_Cast (sound\spells: ColdBlood.wav)
DELETE FROM `soundentries` WHERE `id` = 20063;
INSERT INTO `soundentries` SET
  `id` = 20063,
  `sound_type` = 1,
  `name` = 'SPELL_BuryBlade_Cast',
  `file_1` = 'ColdBlood.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.5,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20152 SPELL_FlameBreath_State_Loop (sound\doodad: SunwellRaid_Gate04Loop.wav)
DELETE FROM `soundentries` WHERE `id` = 20152;
INSERT INTO `soundentries` SET
  `id` = 20152,
  `sound_type` = 1,
  `name` = 'SPELL_FlameBreath_State_Loop',
  `file_1` = 'SunwellRaid_Gate04Loop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 13,
  `distance_cutoff` = 60,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20182 SPELL_LightBarrage_Cast (sound\spells: Priest_DivinehymnStand.wav)
DELETE FROM `soundentries` WHERE `id` = 20182;
INSERT INTO `soundentries` SET
  `id` = 20182,
  `sound_type` = 1,
  `name` = 'SPELL_LightBarrage_Cast',
  `file_1` = 'Priest_DivinehymnStand.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.6,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20183 SPELL_LightBarrage_Missile_Loop (sound\doodad: Ancient_Draenei_Lamppost.wav)
DELETE FROM `soundentries` WHERE `id` = 20183;
INSERT INTO `soundentries` SET
  `id` = 20183,
  `sound_type` = 1,
  `name` = 'SPELL_LightBarrage_Missile_Loop',
  `file_1` = 'Ancient_Draenei_Lamppost.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.5,
  `flags` = 512,
  `min_distance` = 5,
  `distance_cutoff` = 30,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20185 SPELL_Shockwave_PreCast_Loop (sound\spells: RockShowerLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 20185;
INSERT INTO `soundentries` SET
  `id` = 20185,
  `sound_type` = 1,
  `name` = 'SPELL_Shockwave_PreCast_Loop',
  `file_1` = 'RockShowerLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.6,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20221 SPELL_Wallow_Impact (sound\spells: spell_wallow_impact_01.wav, spell_wallow_impact_02.wav, spell_wallow_impact_03.wav, spell_wallow_impact_04.wav, spell_wallow_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 20221;
INSERT INTO `soundentries` SET
  `id` = 20221,
  `sound_type` = 1,
  `name` = 'SPELL_Wallow_Impact',
  `file_1` = 'spell_wallow_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_wallow_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_wallow_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_wallow_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_wallow_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20222 SPELL_Wallow_Precast_Loop (sound\spells: spell_wallow_precast_loop_01.wav, spell_wallow_precast_loop_02.wav, spell_wallow_precast_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20222;
INSERT INTO `soundentries` SET
  `id` = 20222,
  `sound_type` = 1,
  `name` = 'SPELL_Wallow_Precast_Loop',
  `file_1` = 'spell_wallow_precast_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_wallow_precast_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_wallow_precast_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20223 FX_Water_SprayingMedium_Loop (sound\spells: fx_watersprayingmedium_loop_01.wav, fx_watersprayingmedium_loop_02.wav, fx_watersprayingmedium_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20223;
INSERT INTO `soundentries` SET
  `id` = 20223,
  `sound_type` = 1,
  `name` = 'FX_Water_SprayingMedium_Loop',
  `file_1` = 'fx_watersprayingmedium_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_watersprayingmedium_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_watersprayingmedium_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20225 SPELL_GasbotGasStream_Channel_Loop (sound\spells: fx_watersprayingmedium_loop_01.wav, fx_watersprayingmedium_loop_02.wav, fx_watersprayingmedium_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20225;
INSERT INTO `soundentries` SET
  `id` = 20225,
  `sound_type` = 1,
  `name` = 'SPELL_GasbotGasStream_Channel_Loop',
  `file_1` = 'fx_watersprayingmedium_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_watersprayingmedium_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_watersprayingmedium_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.5,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 40,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20255 SPELL_Strike_Impact (sound\spells: decisivestrike.wav)
DELETE FROM `soundentries` WHERE `id` = 20255;
INSERT INTO `soundentries` SET
  `id` = 20255,
  `sound_type` = 1,
  `name` = 'SPELL_Strike_Impact',
  `file_1` = 'decisivestrike.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20271 SPELL_BlessedByFire_Cast (sound\spells: ScorchImpact.wav)
DELETE FROM `soundentries` WHERE `id` = 20271;
INSERT INTO `soundentries` SET
  `id` = 20271,
  `sound_type` = 1,
  `name` = 'SPELL_BlessedByFire_Cast',
  `file_1` = 'ScorchImpact.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20295 SPELL_IntoxicatingVenom_Cast (sound\spells: RendTarget.wav)
DELETE FROM `soundentries` WHERE `id` = 20295;
INSERT INTO `soundentries` SET
  `id` = 20295,
  `sound_type` = 1,
  `name` = 'SPELL_IntoxicatingVenom_Cast',
  `file_1` = 'RendTarget.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 20296 SPELL_Firebloom_State_Loop (sound\doodad: hellfire_braizer.wav)
DELETE FROM `soundentries` WHERE `id` = 20296;
INSERT INTO `soundentries` SET
  `id` = 20296,
  `sound_type` = 1,
  `name` = 'SPELL_Firebloom_State_Loop',
  `file_1` = 'hellfire_braizer.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.4,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20320 SPELL_EarthExplosion_Cast (sound\doodad: go_explodingstoneimpact01_01.wav, go_explodingstoneimpact01_02.wav, go_explodingstoneimpact01_03.wav, go_explodingstoneimpact01_04.wav, go_explodingstoneimpact01_05.wav, go_explodingstoneimpact01_06.wav, go_explodingstoneimpact01_07.wav, go_explodingstoneimpact01_08.wav, go_explodingstoneimpact01_09.wav, go_explodingstoneimpact01_10.wav)
DELETE FROM `soundentries` WHERE `id` = 20320;
INSERT INTO `soundentries` SET
  `id` = 20320,
  `sound_type` = 1,
  `name` = 'SPELL_EarthExplosion_Cast',
  `file_1` = 'go_explodingstoneimpact01_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_explodingstoneimpact01_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_explodingstoneimpact01_03.wav',
  `frequency_3` = 1,
  `file_4` = 'go_explodingstoneimpact01_04.wav',
  `frequency_4` = 1,
  `file_5` = 'go_explodingstoneimpact01_05.wav',
  `frequency_5` = 1,
  `file_6` = 'go_explodingstoneimpact01_06.wav',
  `frequency_6` = 1,
  `file_7` = 'go_explodingstoneimpact01_07.wav',
  `frequency_7` = 1,
  `file_8` = 'go_explodingstoneimpact01_08.wav',
  `frequency_8` = 1,
  `file_9` = 'go_explodingstoneimpact01_09.wav',
  `frequency_9` = 1,
  `file_10` = 'go_explodingstoneimpact01_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20323 SPELL_CorruptedSoul_Impact (sound\spells: AntiHoly.wav)
DELETE FROM `soundentries` WHERE `id` = 20323;
INSERT INTO `soundentries` SET
  `id` = 20323,
  `sound_type` = 1,
  `name` = 'SPELL_CorruptedSoul_Impact',
  `file_1` = 'AntiHoly.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 20324 SPELL_CorruptedSoul_Cast (sound\spells: concussiveshotimpact.wav)
DELETE FROM `soundentries` WHERE `id` = 20324;
INSERT INTO `soundentries` SET
  `id` = 20324,
  `sound_type` = 1,
  `name` = 'SPELL_CorruptedSoul_Cast',
  `file_1` = 'concussiveshotimpact.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.5,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20410 SPELL_RottenStench_Impact (sound\spells: spell_rottenstench_impact_01.wav, spell_rottenstench_impact_02.wav, spell_rottenstench_impact_03.wav, spell_rottenstench_impact_04.wav, spell_rottenstench_impact_05.wav, spell_rottenstench_impact_06.wav, spell_rottenstench_impact_07.wav, spell_rottenstench_impact_08.wav, spell_rottenstench_impact_09.wav, spell_rottenstench_impact_10.wav)
DELETE FROM `soundentries` WHERE `id` = 20410;
INSERT INTO `soundentries` SET
  `id` = 20410,
  `sound_type` = 1,
  `name` = 'SPELL_RottenStench_Impact',
  `file_1` = 'spell_rottenstench_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_rottenstench_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_rottenstench_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_rottenstench_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_rottenstench_impact_05.wav',
  `frequency_5` = 1,
  `file_6` = 'spell_rottenstench_impact_06.wav',
  `frequency_6` = 1,
  `file_7` = 'spell_rottenstench_impact_07.wav',
  `frequency_7` = 1,
  `file_8` = 'spell_rottenstench_impact_08.wav',
  `frequency_8` = 1,
  `file_9` = 'spell_rottenstench_impact_09.wav',
  `frequency_9` = 1,
  `file_10` = 'spell_rottenstench_impact_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20413 SPELL_DimensionalBeam_Channel_Loop (sound\spells: spell_dimensionalbeam_channel_loop_01.wav, spell_dimensionalbeam_channel_loop_02.wav, spell_dimensionalbeam_channel_loop_03.wav, spell_dimensionalbeam_channel_loop_04.wav)
DELETE FROM `soundentries` WHERE `id` = 20413;
INSERT INTO `soundentries` SET
  `id` = 20413,
  `sound_type` = 1,
  `name` = 'SPELL_DimensionalBeam_Channel_Loop',
  `file_1` = 'spell_dimensionalbeam_channel_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_dimensionalbeam_channel_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_dimensionalbeam_channel_loop_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_dimensionalbeam_channel_loop_04.wav',
  `frequency_4` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.6,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20418 SPELL_FireCannon_Cast (sound\doodad: fx_explosionprojectilelaunchmedium_01.wav, fx_explosionprojectilelaunchmedium_02.wav, fx_explosionprojectilelaunchmedium_03.wav, fx_explosionprojectilelaunchmedium_04.wav, fx_explosionprojectilelaunchmedium_05.wav, fx_explosionprojectilelaunchmedium_06.wav, fx_explosionprojectilelaunchmedium_07.wav, fx_explosionprojectilelaunchmedium_08.wav, fx_explosionprojectilelaunchmedium_09.wav, fx_explosionprojectilelaunchmedium_10.wav)
DELETE FROM `soundentries` WHERE `id` = 20418;
INSERT INTO `soundentries` SET
  `id` = 20418,
  `sound_type` = 1,
  `name` = 'SPELL_FireCannon_Cast',
  `file_1` = 'fx_explosionprojectilelaunchmedium_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_explosionprojectilelaunchmedium_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_explosionprojectilelaunchmedium_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_explosionprojectilelaunchmedium_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_explosionprojectilelaunchmedium_05.wav',
  `frequency_5` = 1,
  `file_6` = 'fx_explosionprojectilelaunchmedium_06.wav',
  `frequency_6` = 1,
  `file_7` = 'fx_explosionprojectilelaunchmedium_07.wav',
  `frequency_7` = 1,
  `file_8` = 'fx_explosionprojectilelaunchmedium_08.wav',
  `frequency_8` = 1,
  `file_9` = 'fx_explosionprojectilelaunchmedium_09.wav',
  `frequency_9` = 1,
  `file_10` = 'fx_explosionprojectilelaunchmedium_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20419 SPELL_FireCannon_Missile_Loop (sound\creature\elementalearth: ElementalEarthLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 20419;
INSERT INTO `soundentries` SET
  `id` = 20419,
  `sound_type` = 1,
  `name` = 'SPELL_FireCannon_Missile_Loop',
  `file_1` = 'ElementalEarthLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\creature\\elementalearth',
  `volume` = 1,
  `flags` = 512,
  `min_distance` = 30,
  `distance_cutoff` = 65,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20436 SPELL_SpectreBlast_Cast (sound\spells: spell_spectreblast_cast_01.wav, spell_spectreblast_cast_02.wav, spell_spectreblast_cast_03.wav, spell_spectreblast_cast_04.wav, spell_spectreblast_cast_05.wav)
DELETE FROM `soundentries` WHERE `id` = 20436;
INSERT INTO `soundentries` SET
  `id` = 20436,
  `sound_type` = 1,
  `name` = 'SPELL_SpectreBlast_Cast',
  `file_1` = 'spell_spectreblast_cast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_spectreblast_cast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_spectreblast_cast_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_spectreblast_cast_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_spectreblast_cast_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20437 SPELL_SpectreBlast_Impact (sound\spells: spell_spectreblast_impact_01.wav, spell_spectreblast_impact_02.wav, spell_spectreblast_impact_03.wav, spell_spectreblast_impact_04.wav, spell_spectreblast_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 20437;
INSERT INTO `soundentries` SET
  `id` = 20437,
  `sound_type` = 1,
  `name` = 'SPELL_SpectreBlast_Impact',
  `file_1` = 'spell_spectreblast_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_spectreblast_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_spectreblast_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_spectreblast_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_spectreblast_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20438 SPELL_SpectreBlast_Missile_Loop (sound\spells: spell_spectreblast_missile_loop_01.wav, spell_spectreblast_missile_loop_02.wav, spell_spectreblast_missile_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20438;
INSERT INTO `soundentries` SET
  `id` = 20438,
  `sound_type` = 1,
  `name` = 'SPELL_SpectreBlast_Missile_Loop',
  `file_1` = 'spell_spectreblast_missile_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_spectreblast_missile_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_spectreblast_missile_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20566 SPELL_MortarBeingFired_Impact (sound\doodad: fx_explosionprojectilelaunchlarge_01.wav, fx_explosionprojectilelaunchlarge_02.wav, fx_explosionprojectilelaunchlarge_03.wav, fx_explosionprojectilelaunchlarge_04.wav, fx_explosionprojectilelaunchlarge_05.wav, fx_explosionprojectilelaunchlarge_06.wav, fx_explosionprojectilelaunchlarge_07.wav, fx_explosionprojectilelaunchlarge_08.wav, fx_explosionprojectilelaunchlarge_09.wav, fx_explosionprojectilelaunchlarge_10.wav)
DELETE FROM `soundentries` WHERE `id` = 20566;
INSERT INTO `soundentries` SET
  `id` = 20566,
  `sound_type` = 1,
  `name` = 'SPELL_MortarBeingFired_Impact',
  `file_1` = 'fx_explosionprojectilelaunchlarge_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_explosionprojectilelaunchlarge_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_explosionprojectilelaunchlarge_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_explosionprojectilelaunchlarge_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_explosionprojectilelaunchlarge_05.wav',
  `frequency_5` = 1,
  `file_6` = 'fx_explosionprojectilelaunchlarge_06.wav',
  `frequency_6` = 1,
  `file_7` = 'fx_explosionprojectilelaunchlarge_07.wav',
  `frequency_7` = 1,
  `file_8` = 'fx_explosionprojectilelaunchlarge_08.wav',
  `frequency_8` = 1,
  `file_9` = 'fx_explosionprojectilelaunchlarge_09.wav',
  `frequency_9` = 1,
  `file_10` = 'fx_explosionprojectilelaunchlarge_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20567 SPELL_SparkingConsoleWithSmoke_Cast (sound\spells: ChainLightning_Fel_Impact_Chest.wav)
DELETE FROM `soundentries` WHERE `id` = 20567;
INSERT INTO `soundentries` SET
  `id` = 20567,
  `sound_type` = 1,
  `name` = 'SPELL_SparkingConsoleWithSmoke_Cast',
  `file_1` = 'ChainLightning_Fel_Impact_Chest.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 0,
  `min_distance` = 5,
  `distance_cutoff` = 20,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20568 SPELL_SparkingConsoleWithSmoke_State_Loop (sound\creature\dragonskywall: dragonskywall_electricloop_01.wav, dragonskywall_electricloop_02.wav, dragonskywall_electricloop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20568;
INSERT INTO `soundentries` SET
  `id` = 20568,
  `sound_type` = 1,
  `name` = 'SPELL_SparkingConsoleWithSmoke_State_Loop',
  `file_1` = 'dragonskywall_electricloop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'dragonskywall_electricloop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'dragonskywall_electricloop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\creature\\dragonskywall',
  `volume` = 1,
  `flags` = 512,
  `min_distance` = 5,
  `distance_cutoff` = 20,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20572 SPELL_SpiritBurst_Cast (sound\spells: AntiHoly.wav)
DELETE FROM `soundentries` WHERE `id` = 20572;
INSERT INTO `soundentries` SET
  `id` = 20572,
  `sound_type` = 1,
  `name` = 'SPELL_SpiritBurst_Cast',
  `file_1` = 'AntiHoly.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 20573 SPELL_SpiritBurst_Impact (sound\spells: ArcaneMissileImpact1a.wav, ArcaneMissileImpact1b.wav, ArcaneMissileImpact1c.wav)
DELETE FROM `soundentries` WHERE `id` = 20573;
INSERT INTO `soundentries` SET
  `id` = 20573,
  `sound_type` = 1,
  `name` = 'SPELL_SpiritBurst_Impact',
  `file_1` = 'ArcaneMissileImpact1a.wav',
  `frequency_1` = 1,
  `file_2` = 'ArcaneMissileImpact1b.wav',
  `frequency_2` = 1,
  `file_3` = 'ArcaneMissileImpact1c.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.69,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 20576 SPELL_WindBlast_Cast (sound\spells: shaman_windshear_01.wav, shaman_windshear_02.wav, shaman_windshear_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20576;
INSERT INTO `soundentries` SET
  `id` = 20576,
  `sound_type` = 1,
  `name` = 'SPELL_WindBlast_Cast',
  `file_1` = 'shaman_windshear_01.wav',
  `frequency_1` = 1,
  `file_2` = 'shaman_windshear_02.wav',
  `frequency_2` = 1,
  `file_3` = 'shaman_windshear_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20579 SPELL_WitheringWinds_Channel_Loop (sound\spells: EnvelopingWindLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 20579;
INSERT INTO `soundentries` SET
  `id` = 20579,
  `sound_type` = 1,
  `name` = 'SPELL_WitheringWinds_Channel_Loop',
  `file_1` = 'EnvelopingWindLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20584 SPELL_VoidSoul_Cast (sound\spells: spell_spectreblast_impact_01.wav, spell_spectreblast_impact_02.wav, spell_spectreblast_impact_03.wav, spell_spectreblast_impact_04.wav, spell_spectreblast_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 20584;
INSERT INTO `soundentries` SET
  `id` = 20584,
  `sound_type` = 1,
  `name` = 'SPELL_VoidSoul_Cast',
  `file_1` = 'spell_spectreblast_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_spectreblast_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_spectreblast_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_spectreblast_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_spectreblast_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20594 SPELL_DeathbladeRocketBarrage_Impact (sound\spells: smallexplosions_generic_01.wav, smallexplosions_generic_02.wav, smallexplosions_generic_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20594;
INSERT INTO `soundentries` SET
  `id` = 20594,
  `sound_type` = 1,
  `name` = 'SPELL_DeathbladeRocketBarrage_Impact',
  `file_1` = 'smallexplosions_generic_01.wav',
  `frequency_1` = 1,
  `file_2` = 'smallexplosions_generic_02.wav',
  `frequency_2` = 1,
  `file_3` = 'smallexplosions_generic_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 1024,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20597 SPELL_UnleashEarth_Impact (sound\doodad: go_explodingstoneimpact01_01.wav, go_explodingstoneimpact01_02.wav, go_explodingstoneimpact01_03.wav, go_explodingstoneimpact01_04.wav, go_explodingstoneimpact01_05.wav, go_explodingstoneimpact01_06.wav, go_explodingstoneimpact01_07.wav, go_explodingstoneimpact01_08.wav, go_explodingstoneimpact01_09.wav, go_explodingstoneimpact01_10.wav)
DELETE FROM `soundentries` WHERE `id` = 20597;
INSERT INTO `soundentries` SET
  `id` = 20597,
  `sound_type` = 1,
  `name` = 'SPELL_UnleashEarth_Impact',
  `file_1` = 'go_explodingstoneimpact01_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_explodingstoneimpact01_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_explodingstoneimpact01_03.wav',
  `frequency_3` = 1,
  `file_4` = 'go_explodingstoneimpact01_04.wav',
  `frequency_4` = 1,
  `file_5` = 'go_explodingstoneimpact01_05.wav',
  `frequency_5` = 1,
  `file_6` = 'go_explodingstoneimpact01_06.wav',
  `frequency_6` = 1,
  `file_7` = 'go_explodingstoneimpact01_07.wav',
  `frequency_7` = 1,
  `file_8` = 'go_explodingstoneimpact01_08.wav',
  `frequency_8` = 1,
  `file_9` = 'go_explodingstoneimpact01_09.wav',
  `frequency_9` = 1,
  `file_10` = 'go_explodingstoneimpact01_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20606 SPELL_ThunderingStomp_Impact (sound\doodad: go_explodingstoneimpact01_01.wav, go_explodingstoneimpact01_02.wav, go_explodingstoneimpact01_03.wav, go_explodingstoneimpact01_04.wav, go_explodingstoneimpact01_05.wav, go_explodingstoneimpact01_06.wav, go_explodingstoneimpact01_07.wav, go_explodingstoneimpact01_08.wav, go_explodingstoneimpact01_09.wav, go_explodingstoneimpact01_10.wav)
DELETE FROM `soundentries` WHERE `id` = 20606;
INSERT INTO `soundentries` SET
  `id` = 20606,
  `sound_type` = 1,
  `name` = 'SPELL_ThunderingStomp_Impact',
  `file_1` = 'go_explodingstoneimpact01_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_explodingstoneimpact01_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_explodingstoneimpact01_03.wav',
  `frequency_3` = 1,
  `file_4` = 'go_explodingstoneimpact01_04.wav',
  `frequency_4` = 1,
  `file_5` = 'go_explodingstoneimpact01_05.wav',
  `frequency_5` = 1,
  `file_6` = 'go_explodingstoneimpact01_06.wav',
  `frequency_6` = 1,
  `file_7` = 'go_explodingstoneimpact01_07.wav',
  `frequency_7` = 1,
  `file_8` = 'go_explodingstoneimpact01_08.wav',
  `frequency_8` = 1,
  `file_9` = 'go_explodingstoneimpact01_09.wav',
  `frequency_9` = 1,
  `file_10` = 'go_explodingstoneimpact01_10.wav',
  `frequency_10` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20612 SPELL_WaterSplash_Impact (sound\spells: WaterElementalLow_Imapct_Base1.wav, WaterElementalLow_Imapct_Base2.wav)
DELETE FROM `soundentries` WHERE `id` = 20612;
INSERT INTO `soundentries` SET
  `id` = 20612,
  `sound_type` = 1,
  `name` = 'SPELL_WaterSplash_Impact',
  `file_1` = 'WaterElementalLow_Imapct_Base1.wav',
  `frequency_1` = 1,
  `file_2` = 'WaterElementalLow_Imapct_Base2.wav',
  `frequency_2` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20621 SPELL_BlessedByAir_Cast (sound\spells: spell_blessedbyair_cast_01.wav, spell_blessedbyair_cast_02.wav, spell_blessedbyair_cast_03.wav, spell_blessedbyair_cast_04.wav, spell_blessedbyair_cast_05.wav)
DELETE FROM `soundentries` WHERE `id` = 20621;
INSERT INTO `soundentries` SET
  `id` = 20621,
  `sound_type` = 1,
  `name` = 'SPELL_BlessedByAir_Cast',
  `file_1` = 'spell_blessedbyair_cast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_blessedbyair_cast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_blessedbyair_cast_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_blessedbyair_cast_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_blessedbyair_cast_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20625 SPELL_GatheredStorms_State_Loop (sound\spells: spell_gatheredstorms_state_loop_01.wav, spell_gatheredstorms_state_loop_02.wav, spell_gatheredstorms_state_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20625;
INSERT INTO `soundentries` SET
  `id` = 20625,
  `sound_type` = 1,
  `name` = 'SPELL_GatheredStorms_State_Loop',
  `file_1` = 'spell_gatheredstorms_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_gatheredstorms_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_gatheredstorms_state_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20669 SPELL_TwilightExplosion_AreaImpact (sound\spells: spell_spectreblast_impact_01.wav, spell_spectreblast_impact_02.wav, spell_spectreblast_impact_03.wav, spell_spectreblast_impact_04.wav, spell_spectreblast_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 20669;
INSERT INTO `soundentries` SET
  `id` = 20669,
  `sound_type` = 1,
  `name` = 'SPELL_TwilightExplosion_AreaImpact',
  `file_1` = 'spell_spectreblast_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_spectreblast_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_spectreblast_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_spectreblast_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_spectreblast_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20684 SPELL_ChokingSandsVisual_State_Loop (sound\spells: spell_chokingsandsvisual_state_loop_01.wav, spell_chokingsandsvisual_state_loop_02.wav, spell_chokingsandsvisual_state_loop_03.wav, spell_chokingsandsvisual_state_loop_04.wav, spell_chokingsandsvisual_state_loop_05.wav)
DELETE FROM `soundentries` WHERE `id` = 20684;
INSERT INTO `soundentries` SET
  `id` = 20684,
  `sound_type` = 1,
  `name` = 'SPELL_ChokingSandsVisual_State_Loop',
  `file_1` = 'spell_chokingsandsvisual_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_chokingsandsvisual_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_chokingsandsvisual_state_loop_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_chokingsandsvisual_state_loop_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_chokingsandsvisual_state_loop_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.6,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 30,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20688 SPELL_ShootTechGun_PreCast (sound\spells: spell_shoottechgun_precast_01.wav, spell_shoottechgun_precast_02.wav, spell_shoottechgun_precast_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20688;
INSERT INTO `soundentries` SET
  `id` = 20688,
  `sound_type` = 1,
  `name` = 'SPELL_ShootTechGun_PreCast',
  `file_1` = 'spell_shoottechgun_precast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_shoottechgun_precast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_shoottechgun_precast_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.4,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20705 SPELL_CommuneWithFireSpirits_State_Loop (sound\spells: spell_communewithfirespirits_state_loop_01.wav)
DELETE FROM `soundentries` WHERE `id` = 20705;
INSERT INTO `soundentries` SET
  `id` = 20705,
  `sound_type` = 1,
  `name` = 'SPELL_CommuneWithFireSpirits_State_Loop',
  `file_1` = 'spell_communewithfirespirits_state_loop_01.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.3,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20707 SPELL_CommuneWithAirSpirits_Channel_Loop (sound\spells: spell_gatheredstorms_state_loop_01.wav, spell_gatheredstorms_state_loop_02.wav, spell_gatheredstorms_state_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20707;
INSERT INTO `soundentries` SET
  `id` = 20707,
  `sound_type` = 1,
  `name` = 'SPELL_CommuneWithAirSpirits_Channel_Loop',
  `file_1` = 'spell_gatheredstorms_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_gatheredstorms_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_gatheredstorms_state_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.1,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20708 SPELL_CommuneWithAirSpirits_State_Loop (sound\spells: spell_gatheredstorms_state_loop_01.wav, spell_gatheredstorms_state_loop_02.wav, spell_gatheredstorms_state_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 20708;
INSERT INTO `soundentries` SET
  `id` = 20708,
  `sound_type` = 1,
  `name` = 'SPELL_CommuneWithAirSpirits_State_Loop',
  `file_1` = 'spell_gatheredstorms_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_gatheredstorms_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_gatheredstorms_state_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.1,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20709 SPELL_CommuneWithEarthSpirits_State_Loop (sound\spells: fx_nature_precast_low_hand_lp_01.wav, fx_nature_precast_low_hand_lp_02.wav, fx_nature_precast_low_hand_lp_03.wav, fx_nature_precast_low_hand_lp_04.wav, fx_nature_precast_low_hand_lp_05.wav)
DELETE FROM `soundentries` WHERE `id` = 20709;
INSERT INTO `soundentries` SET
  `id` = 20709,
  `sound_type` = 1,
  `name` = 'SPELL_CommuneWithEarthSpirits_State_Loop',
  `file_1` = 'fx_nature_precast_low_hand_lp_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_nature_precast_low_hand_lp_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_nature_precast_low_hand_lp_03.wav',
  `frequency_3` = 1,
  `file_4` = 'fx_nature_precast_low_hand_lp_04.wav',
  `frequency_4` = 1,
  `file_5` = 'fx_nature_precast_low_hand_lp_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.4,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20710 SPELL_CommuneWithEarthSpirits_Channel_Loop (sound\spells: LifeDrainLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 20710;
INSERT INTO `soundentries` SET
  `id` = 20710,
  `sound_type` = 1,
  `name` = 'SPELL_CommuneWithEarthSpirits_Channel_Loop',
  `file_1` = 'LifeDrainLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.3,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 20721 SPELL_WindStorm_State_Loop (sound\spells: EnvelopingWindLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 20721;
INSERT INTO `soundentries` SET
  `id` = 20721,
  `sound_type` = 1,
  `name` = 'SPELL_WindStorm_State_Loop',
  `file_1` = 'EnvelopingWindLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20722 FX_Whoosh_Large (sound\item\weapons\weaponswings: mwooshlarge1.wav, mwooshlarge2.wav, mwooshlarge3.wav)
DELETE FROM `soundentries` WHERE `id` = 20722;
INSERT INTO `soundentries` SET
  `id` = 20722,
  `sound_type` = 1,
  `name` = 'FX_Whoosh_Large',
  `file_1` = 'mwooshlarge1.wav',
  `frequency_1` = 1,
  `file_2` = 'mwooshlarge2.wav',
  `frequency_2` = 1,
  `file_3` = 'mwooshlarge3.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\item\\weapons\\weaponswings',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20818 SPELL_ExplosionFire_Impact (sound\spells: halion_fiery_explosion.wav)
DELETE FROM `soundentries` WHERE `id` = 20818;
INSERT INTO `soundentries` SET
  `id` = 20818,
  `sound_type` = 1,
  `name` = 'SPELL_ExplosionFire_Impact',
  `file_1` = 'halion_fiery_explosion.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 20884 SPELL_ChestClose_State (sound\doodad: ChestOpen.wav)
DELETE FROM `soundentries` WHERE `id` = 20884;
INSERT INTO `soundentries` SET
  `id` = 20884,
  `sound_type` = 1,
  `name` = 'SPELL_ChestClose_State',
  `file_1` = 'ChestOpen.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.5,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 21044 SPELL_RottenStench_State_Loop (sound\spells: spell_corpserot_state_loop_01.wav, spell_corpserot_state_loop_02.wav, spell_corpserot_state_loop_03.wav, spell_corpserot_state_loop_04.wav)
DELETE FROM `soundentries` WHERE `id` = 21044;
INSERT INTO `soundentries` SET
  `id` = 21044,
  `sound_type` = 1,
  `name` = 'SPELL_RottenStench_State_Loop',
  `file_1` = 'spell_corpserot_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_corpserot_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_corpserot_state_loop_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_corpserot_state_loop_04.wav',
  `frequency_4` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 21143 SPELL_DarkPlague_State_Loop (sound\spells: spell_corpserot_state_loop_01.wav, spell_corpserot_state_loop_02.wav, spell_corpserot_state_loop_03.wav, spell_corpserot_state_loop_04.wav)
DELETE FROM `soundentries` WHERE `id` = 21143;
INSERT INTO `soundentries` SET
  `id` = 21143,
  `sound_type` = 1,
  `name` = 'SPELL_DarkPlague_State_Loop',
  `file_1` = 'spell_corpserot_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_corpserot_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_corpserot_state_loop_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_corpserot_state_loop_04.wav',
  `frequency_4` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 21442 FX_Wind_WhirlingMedium_Loop (sound\doodad: go_cyclonenodebris_stand_loop_01.wav, go_cyclonenodebris_stand_loop_02.wav, go_cyclonenodebris_stand_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 21442;
INSERT INTO `soundentries` SET
  `id` = 21442,
  `sound_type` = 1,
  `name` = 'FX_Wind_WhirlingMedium_Loop',
  `file_1` = 'go_cyclonenodebris_stand_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_cyclonenodebris_stand_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_cyclonenodebris_stand_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 21444 FX_Explosion_GaseousSmall (sound\doodad: go_goblinhordeflare_stand_burst_01.wav, go_goblinhordeflare_stand_burst_02.wav, go_goblinhordeflare_stand_burst_03.wav, go_goblinhordeflare_stand_burst_04.wav, go_goblinhordeflare_stand_burst_05.wav, go_goblinhordeflare_stand_burst_06.wav, go_goblinhordeflare_stand_burst_07.wav, go_goblinhordeflare_stand_burst_08.wav)
DELETE FROM `soundentries` WHERE `id` = 21444;
INSERT INTO `soundentries` SET
  `id` = 21444,
  `sound_type` = 1,
  `name` = 'FX_Explosion_GaseousSmall',
  `file_1` = 'go_goblinhordeflare_stand_burst_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_goblinhordeflare_stand_burst_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_goblinhordeflare_stand_burst_03.wav',
  `frequency_3` = 1,
  `file_4` = 'go_goblinhordeflare_stand_burst_04.wav',
  `frequency_4` = 1,
  `file_5` = 'go_goblinhordeflare_stand_burst_05.wav',
  `frequency_5` = 1,
  `file_6` = 'go_goblinhordeflare_stand_burst_06.wav',
  `frequency_6` = 1,
  `file_7` = 'go_goblinhordeflare_stand_burst_07.wav',
  `frequency_7` = 1,
  `file_8` = 'go_goblinhordeflare_stand_burst_08.wav',
  `frequency_8` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.6,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 21454 FX_Electricity_SizzlingMedium_Loop (sound\spells: spell_gatheredstorms_state_loop_01.wav, spell_gatheredstorms_state_loop_02.wav, spell_gatheredstorms_state_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 21454;
INSERT INTO `soundentries` SET
  `id` = 21454,
  `sound_type` = 1,
  `name` = 'FX_Electricity_SizzlingMedium_Loop',
  `file_1` = 'spell_gatheredstorms_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_gatheredstorms_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_gatheredstorms_state_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 21702 SPELL_ChillingWinds_Channel_Loop (sound\spells: spell_chillingwinds_channel_loop_01.wav, spell_chillingwinds_channel_loop_02.wav, spell_chillingwinds_channel_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 21702;
INSERT INTO `soundentries` SET
  `id` = 21702,
  `sound_type` = 1,
  `name` = 'SPELL_ChillingWinds_Channel_Loop',
  `file_1` = 'spell_chillingwinds_channel_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_chillingwinds_channel_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_chillingwinds_channel_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 21703 SPELL_FlameThrower_Channel_Loop (sound\spells: spell_flamethrower_channel_loop_01.wav, spell_flamethrower_channel_loop_02.wav)
DELETE FROM `soundentries` WHERE `id` = 21703;
INSERT INTO `soundentries` SET
  `id` = 21703,
  `sound_type` = 1,
  `name` = 'SPELL_FlameThrower_Channel_Loop',
  `file_1` = 'spell_flamethrower_channel_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_flamethrower_channel_loop_02.wav',
  `frequency_2` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.5,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 21969 FX_ShadowMagic_GaseousAiry_Loop (sound\spells: Creature_SpellPortal_LargeShadow.wav)
DELETE FROM `soundentries` WHERE `id` = 21969;
INSERT INTO `soundentries` SET
  `id` = 21969,
  `sound_type` = 1,
  `name` = 'FX_ShadowMagic_GaseousAiry_Loop',
  `file_1` = 'Creature_SpellPortal_LargeShadow.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 21977 SPELL_FlameThrower_Cast (sound\spells: spell_uni_firecast_01.wav, spell_uni_firecast_02.wav, spell_uni_firecast_03.wav, spell_uni_firecast_04.wav, spell_uni_firecast_05.wav, spell_uni_firecast_06.wav)
DELETE FROM `soundentries` WHERE `id` = 21977;
INSERT INTO `soundentries` SET
  `id` = 21977,
  `sound_type` = 1,
  `name` = 'SPELL_FlameThrower_Cast',
  `file_1` = 'spell_uni_firecast_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_uni_firecast_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_uni_firecast_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_uni_firecast_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_uni_firecast_05.wav',
  `frequency_5` = 1,
  `file_6` = 'spell_uni_firecast_06.wav',
  `frequency_6` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 22003 SPELL_DarkPlague_Channel_Loop (sound\spells: spell_darkplague_channel_loop_01.wav, spell_darkplague_channel_loop_02.wav)
DELETE FROM `soundentries` WHERE `id` = 22003;
INSERT INTO `soundentries` SET
  `id` = 22003,
  `sound_type` = 1,
  `name` = 'SPELL_DarkPlague_Channel_Loop',
  `file_1` = 'spell_darkplague_channel_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_darkplague_channel_loop_02.wav',
  `frequency_2` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.5,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 30,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22007 FX_Chains_SmallClanking_Loop (sound\spells: fx_chains_smallclanking_loop_01.wav, fx_chains_smallclanking_loop_02.wav, fx_chains_smallclanking_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 22007;
INSERT INTO `soundentries` SET
  `id` = 22007,
  `sound_type` = 1,
  `name` = 'FX_Chains_SmallClanking_Loop',
  `file_1` = 'fx_chains_smallclanking_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'fx_chains_smallclanking_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'fx_chains_smallclanking_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22050 SPELL_Blackout_State_Loop (sound\doodad: go_earthen_pylon_01_01.wav, go_earthen_pylon_01_02.wav, go_earthen_pylon_01_03.wav, go_earthen_pylon_01_04.wav, go_earthen_pylon_01_05.wav)
DELETE FROM `soundentries` WHERE `id` = 22050;
INSERT INTO `soundentries` SET
  `id` = 22050,
  `sound_type` = 1,
  `name` = 'SPELL_Blackout_State_Loop',
  `file_1` = 'go_earthen_pylon_01_01.wav',
  `frequency_1` = 1,
  `file_2` = 'go_earthen_pylon_01_02.wav',
  `frequency_2` = 1,
  `file_3` = 'go_earthen_pylon_01_03.wav',
  `frequency_3` = 1,
  `file_4` = 'go_earthen_pylon_01_04.wav',
  `frequency_4` = 1,
  `file_5` = 'go_earthen_pylon_01_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.3,
  `flags` = 512,
  `min_distance` = 200,
  `distance_cutoff` = 500,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22227 SPELL_Petrify_Impact (sound\spells: bonegolem_cleave_impact_chest_01.wav, bonegolem_cleave_impact_chest_02.wav, bonegolem_cleave_impact_chest_03.wav)
DELETE FROM `soundentries` WHERE `id` = 22227;
INSERT INTO `soundentries` SET
  `id` = 22227,
  `sound_type` = 1,
  `name` = 'SPELL_Petrify_Impact',
  `file_1` = 'bonegolem_cleave_impact_chest_01.wav',
  `frequency_1` = 1,
  `file_2` = 'bonegolem_cleave_impact_chest_02.wav',
  `frequency_2` = 1,
  `file_3` = 'bonegolem_cleave_impact_chest_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.52,
  `flags` = 3072,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22461 SPELL_InvokingTheSerpent_State_Loop (sound\spells: EnvelopingWindLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 22461;
INSERT INTO `soundentries` SET
  `id` = 22461,
  `sound_type` = 1,
  `name` = 'SPELL_InvokingTheSerpent_State_Loop',
  `file_1` = 'EnvelopingWindLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22467 SPELL_BarronsCannon_State (sound\spells: precastfirehigh.wav)
DELETE FROM `soundentries` WHERE `id` = 22467;
INSERT INTO `soundentries` SET
  `id` = 22467,
  `sound_type` = 1,
  `name` = 'SPELL_BarronsCannon_State',
  `file_1` = 'precastfirehigh.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.3,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22483 SPELL_CosmeticGreenCloud_State (sound\doodad: DemonChanting.wav)
DELETE FROM `soundentries` WHERE `id` = 22483;
INSERT INTO `soundentries` SET
  `id` = 22483,
  `sound_type` = 1,
  `name` = 'SPELL_CosmeticGreenCloud_State',
  `file_1` = 'DemonChanting.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.48,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22488 SPELL_ExodarPortalState_State_Loop (sound\doodad: MagePortals.wav)
DELETE FROM `soundentries` WHERE `id` = 22488;
INSERT INTO `soundentries` SET
  `id` = 22488,
  `sound_type` = 1,
  `name` = 'SPELL_ExodarPortalState_State_Loop',
  `file_1` = 'MagePortals.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.1,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22495 SPELL_InfernoLeap_State_Loop (sound\doodad: ShadowmoonVolcanoTop.wav)
DELETE FROM `soundentries` WHERE `id` = 22495;
INSERT INTO `soundentries` SET
  `id` = 22495,
  `sound_type` = 1,
  `name` = 'SPELL_InfernoLeap_State_Loop',
  `file_1` = 'ShadowmoonVolcanoTop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22519 Feedback - Impact (sound\spells: LightningBoltImpact.wav, spell_lightningbolt_impact_01.wav, spell_lightningbolt_impact_02.wav, spell_lightningbolt_impact_03.wav, spell_lightningbolt_impact_04.wav)
DELETE FROM `soundentries` WHERE `id` = 22519;
INSERT INTO `soundentries` SET
  `id` = 22519,
  `sound_type` = 1,
  `name` = 'Feedback - Impact',
  `file_1` = 'LightningBoltImpact.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_lightningbolt_impact_01.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_lightningbolt_impact_02.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_lightningbolt_impact_03.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_lightningbolt_impact_04.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 1,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 22527 SPELL_FistsofFrost_State_Loop (sound\spells: FrostBreathLoop.wav)
DELETE FROM `soundentries` WHERE `id` = 22527;
INSERT INTO `soundentries` SET
  `id` = 22527,
  `sound_type` = 1,
  `name` = 'SPELL_FistsofFrost_State_Loop',
  `file_1` = 'FrostBreathLoop.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.05,
  `flags` = 512,
  `min_distance` = 15,
  `distance_cutoff` = 100,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22530 SPELL_CrabHoldsBottle_Cast (sound\interface\pickup: PutDownBag.wav)
DELETE FROM `soundentries` WHERE `id` = 22530;
INSERT INTO `soundentries` SET
  `id` = 22530,
  `sound_type` = 1,
  `name` = 'SPELL_CrabHoldsBottle_Cast',
  `file_1` = 'PutDownBag.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\interface\\pickup',
  `volume` = 0.18,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 22714 SPELL_DK_DarkSimulacrum_Impact (sound\spells: spell_dk_darksimulacrum_impact_01.wav, spell_dk_darksimulacrum_impact_02.wav, spell_dk_darksimulacrum_impact_03.wav, spell_dk_darksimulacrum_impact_04.wav, spell_dk_darksimulacrum_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 22714;
INSERT INTO `soundentries` SET
  `id` = 22714,
  `sound_type` = 1,
  `name` = 'SPELL_DK_DarkSimulacrum_Impact',
  `file_1` = 'spell_dk_darksimulacrum_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_dk_darksimulacrum_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_dk_darksimulacrum_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_dk_darksimulacrum_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_dk_darksimulacrum_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22717 SPELL_DK_NecroticStrike_Impact (sound\spells: spell_dk_necroticstrike_impact_01.wav, spell_dk_necroticstrike_impact_02.wav, spell_dk_necroticstrike_impact_03.wav, spell_dk_necroticstrike_impact_04.wav, spell_dk_necroticstrike_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 22717;
INSERT INTO `soundentries` SET
  `id` = 22717,
  `sound_type` = 1,
  `name` = 'SPELL_DK_NecroticStrike_Impact',
  `file_1` = 'spell_dk_necroticstrike_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_dk_necroticstrike_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_dk_necroticstrike_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_dk_necroticstrike_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_dk_necroticstrike_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22726 SPELL_FoeReaperSafetyRestrictionsOffline_State_Loop (sound\spells: PreCastFireHigh.wav)
DELETE FROM `soundentries` WHERE `id` = 22726;
INSERT INTO `soundentries` SET
  `id` = 22726,
  `sound_type` = 1,
  `name` = 'SPELL_FoeReaperSafetyRestrictionsOffline_State_Loop',
  `file_1` = 'PreCastFireHigh.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.4,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22806 SPELL_FreethePrideling_Cast (sound\spells: ThrowNet.wav)
DELETE FROM `soundentries` WHERE `id` = 22806;
INSERT INTO `soundentries` SET
  `id` = 22806,
  `sound_type` = 1,
  `name` = 'SPELL_FreethePrideling_Cast',
  `file_1` = 'ThrowNet.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.6,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 22840 SPELL_Harvest_Cast (sound\spells: Blade_of_Azzinoth_Impact.wav)
DELETE FROM `soundentries` WHERE `id` = 22840;
INSERT INTO `soundentries` SET
  `id` = 22840,
  `sound_type` = 1,
  `name` = 'SPELL_Harvest_Cast',
  `file_1` = 'Blade_of_Azzinoth_Impact.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22844 SPELL_Harvest_Impact (sound\spells: CleaveTarget.wav)
DELETE FROM `soundentries` WHERE `id` = 22844;
INSERT INTO `soundentries` SET
  `id` = 22844,
  `sound_type` = 1,
  `name` = 'SPELL_Harvest_Impact',
  `file_1` = 'CleaveTarget.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 22892 SPELL_RO_Vendetta_State (sound\spells: spell_ro_vendetta_state_01.wav, spell_ro_vendetta_state_02.wav, spell_ro_vendetta_state_03.wav, spell_ro_vendetta_state_04.wav, spell_ro_vendetta_state_05.wav)
DELETE FROM `soundentries` WHERE `id` = 22892;
INSERT INTO `soundentries` SET
  `id` = 22892,
  `sound_type` = 1,
  `name` = 'SPELL_RO_Vendetta_State',
  `file_1` = 'spell_ro_vendetta_state_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_ro_vendetta_state_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_ro_vendetta_state_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_ro_vendetta_state_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_ro_vendetta_state_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22893 SPELL_SH_HealingRain_Persistant_Loop (sound\spells: spell_sh_healingrain_persistant_loop_01.wav, spell_sh_healingrain_persistant_loop_02.wav, spell_sh_healingrain_persistant_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 22893;
INSERT INTO `soundentries` SET
  `id` = 22893,
  `sound_type` = 1,
  `name` = 'SPELL_SH_HealingRain_Persistant_Loop',
  `file_1` = 'spell_sh_healingrain_persistant_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_sh_healingrain_persistant_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_sh_healingrain_persistant_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.6,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22895 SPELL_PridelingDivingHelm_Cast (sound\spells: spell_pufferbreath_impact_01.wav, spell_pufferbreath_impact_02.wav, spell_pufferbreath_impact_03.wav, spell_pufferbreath_impact_04.wav, spell_pufferbreath_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 22895;
INSERT INTO `soundentries` SET
  `id` = 22895,
  `sound_type` = 1,
  `name` = 'SPELL_PridelingDivingHelm_Cast',
  `file_1` = 'spell_pufferbreath_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_pufferbreath_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_pufferbreath_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_pufferbreath_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_pufferbreath_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.5,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 22899 SPELL_PR_ShadowyApparition_Impact (sound\spells: spell_pr_shadowyapparition_impact_01.wav, spell_pr_shadowyapparition_impact_02.wav, spell_pr_shadowyapparition_impact_03.wav, spell_pr_shadowyapparition_impact_04.wav, spell_pr_shadowyapparition_impact_05.wav)
DELETE FROM `soundentries` WHERE `id` = 22899;
INSERT INTO `soundentries` SET
  `id` = 22899,
  `sound_type` = 1,
  `name` = 'SPELL_PR_ShadowyApparition_Impact',
  `file_1` = 'spell_pr_shadowyapparition_impact_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_pr_shadowyapparition_impact_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_pr_shadowyapparition_impact_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_pr_shadowyapparition_impact_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_pr_shadowyapparition_impact_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23054 SPELL_FrostyCircleFire_State_Loop (sound\spells: firebeam_state_base.wav)
DELETE FROM `soundentries` WHERE `id` = 23054;
INSERT INTO `soundentries` SET
  `id` = 23054,
  `sound_type` = 1,
  `name` = 'SPELL_FrostyCircleFire_State_Loop',
  `file_1` = 'firebeam_state_base.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.6,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23055 SPELL_FrostyCircleNature_State_Loop (sound\spells: Nature_Form_Precast.wav)
DELETE FROM `soundentries` WHERE `id` = 23055;
INSERT INTO `soundentries` SET
  `id` = 23055,
  `sound_type` = 1,
  `name` = 'SPELL_FrostyCircleNature_State_Loop',
  `file_1` = 'Nature_Form_Precast.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.5,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23165 SPELL_DoomstoneVisual_State (sound\doodad: DemonChanting.wav)
DELETE FROM `soundentries` WHERE `id` = 23165;
INSERT INTO `soundentries` SET
  `id` = 23165,
  `sound_type` = 1,
  `name` = 'SPELL_DoomstoneVisual_State',
  `file_1` = 'DemonChanting.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.3,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23178 SPELL_TotheWithering_Precast_Loop (sound\spells: Lightning_Fel_Precast_Low_Hand.wav)
DELETE FROM `soundentries` WHERE `id` = 23178;
INSERT INTO `soundentries` SET
  `id` = 23178,
  `sound_type` = 1,
  `name` = 'SPELL_TotheWithering_Precast_Loop',
  `file_1` = 'Lightning_Fel_Precast_Low_Hand.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.25,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23179 SPELL_Twilight'sHammerPortal_State_Loop (sound\doodad: twilightshammer_summoningportal_air01_04.wav, twilightshammer_summoningportal_air01_05.wav, twilightshammer_summoningportal_air01_06.wav)
DELETE FROM `soundentries` WHERE `id` = 23179;
INSERT INTO `soundentries` SET
  `id` = 23179,
  `sound_type` = 1,
  `name` = 'SPELL_Twilight''sHammerPortal_State_Loop',
  `file_1` = 'twilightshammer_summoningportal_air01_04.wav',
  `frequency_1` = 1,
  `file_2` = 'twilightshammer_summoningportal_air01_05.wav',
  `frequency_2` = 1,
  `file_3` = 'twilightshammer_summoningportal_air01_06.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.6,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23185 SPELL_ArcaneStorm_Cast (sound\spells: LightningBoltImpact.wav, spell_lightningbolt_impact_01.wav, spell_lightningbolt_impact_02.wav, spell_lightningbolt_impact_03.wav, spell_lightningbolt_impact_04.wav)
DELETE FROM `soundentries` WHERE `id` = 23185;
INSERT INTO `soundentries` SET
  `id` = 23185,
  `sound_type` = 1,
  `name` = 'SPELL_ArcaneStorm_Cast',
  `file_1` = 'LightningBoltImpact.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_lightningbolt_impact_01.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_lightningbolt_impact_02.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_lightningbolt_impact_03.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_lightningbolt_impact_04.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.3,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23188 SPELL_ArcaneStorm_Impact (sound\spells: IllidanShadowBlast1.wav, IllidanShadowBlast2.wav, IllidanShadowBlast3.wav)
DELETE FROM `soundentries` WHERE `id` = 23188;
INSERT INTO `soundentries` SET
  `id` = 23188,
  `sound_type` = 1,
  `name` = 'SPELL_ArcaneStorm_Impact',
  `file_1` = 'IllidanShadowBlast1.wav',
  `frequency_1` = 1,
  `file_2` = 'IllidanShadowBlast2.wav',
  `frequency_2` = 1,
  `file_3` = 'IllidanShadowBlast3.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23193 SPELL_SeaCycloneDamageEffect_Impact (sound\spells: WaterElementalLow_Imapct_Base1.wav, WaterElementalLow_Imapct_Base2.wav, WaterElementalLow_Imapct_Base3.wav)
DELETE FROM `soundentries` WHERE `id` = 23193;
INSERT INTO `soundentries` SET
  `id` = 23193,
  `sound_type` = 1,
  `name` = 'SPELL_SeaCycloneDamageEffect_Impact',
  `file_1` = 'WaterElementalLow_Imapct_Base1.wav',
  `frequency_1` = 1,
  `file_2` = 'WaterElementalLow_Imapct_Base2.wav',
  `frequency_2` = 1,
  `file_3` = 'WaterElementalLow_Imapct_Base3.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.5,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23197 SPELL_LightningRod_Impact (sound\spells: LightningBoltImpact.wav)
DELETE FROM `soundentries` WHERE `id` = 23197;
INSERT INTO `soundentries` SET
  `id` = 23197,
  `sound_type` = 1,
  `name` = 'SPELL_LightningRod_Impact',
  `file_1` = 'LightningBoltImpact.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.45,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 23213 SPELL_GroundSiegeEffect_Cast (sound\spells: Ulduar_KologarnShockWave.wav)
DELETE FROM `soundentries` WHERE `id` = 23213;
INSERT INTO `soundentries` SET
  `id` = 23213,
  `sound_type` = 1,
  `name` = 'SPELL_GroundSiegeEffect_Cast',
  `file_1` = 'Ulduar_KologarnShockWave.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23225 SPELL_SH_UnleashFrost_State (sound\spells: spell_sh_unleashfrost_state_01.wav, spell_sh_unleashfrost_state_02.wav, spell_sh_unleashfrost_state_03.wav, spell_sh_unleashfrost_state_04.wav, spell_sh_unleashfrost_state_05.wav)
DELETE FROM `soundentries` WHERE `id` = 23225;
INSERT INTO `soundentries` SET
  `id` = 23225,
  `sound_type` = 1,
  `name` = 'SPELL_SH_UnleashFrost_State',
  `file_1` = 'spell_sh_unleashfrost_state_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_sh_unleashfrost_state_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_sh_unleashfrost_state_03.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_sh_unleashfrost_state_04.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_sh_unleashfrost_state_05.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23234 SPELL_CollectSpecimenEffect(Depleted)_State_Loop (sound\spells: spell_gatheredstorms_state_loop_01.wav, spell_gatheredstorms_state_loop_02.wav, spell_gatheredstorms_state_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 23234;
INSERT INTO `soundentries` SET
  `id` = 23234,
  `sound_type` = 1,
  `name` = 'SPELL_CollectSpecimenEffect(Depleted)_State_Loop',
  `file_1` = 'spell_gatheredstorms_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_gatheredstorms_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_gatheredstorms_state_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.1,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23235 SPELL_CollectSpecimen_Channel_Loop (sound\spells: festergut_plaguecloudloop_01.wav, festergut_plaguecloudloop_02.wav, festergut_plaguecloudloop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 23235;
INSERT INTO `soundentries` SET
  `id` = 23235,
  `sound_type` = 1,
  `name` = 'SPELL_CollectSpecimen_Channel_Loop',
  `file_1` = 'festergut_plaguecloudloop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'festergut_plaguecloudloop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'festergut_plaguecloudloop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 1,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23237 SPELL_Modgud'sCurse_State_Loop (sound\doodad: DemonChanting.wav)
DELETE FROM `soundentries` WHERE `id` = 23237;
INSERT INTO `soundentries` SET
  `id` = 23237,
  `sound_type` = 1,
  `name` = 'SPELL_Modgud''sCurse_State_Loop',
  `file_1` = 'DemonChanting.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.4,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23265 SPELL_ThrowFood_Impact (sound\effects\deathimpacts: mDeathImpactMediumDirtA.wav)
DELETE FROM `soundentries` WHERE `id` = 23265;
INSERT INTO `soundentries` SET
  `id` = 23265,
  `sound_type` = 1,
  `name` = 'SPELL_ThrowFood_Impact',
  `file_1` = 'mDeathImpactMediumDirtA.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\effects\\deathimpacts',
  `volume` = 0.25,
  `flags` = 1024,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 23290 Quest - Twilight Highlands (Blast Tape) - Precast (sound\item\usesounds: usebandage.wav)
DELETE FROM `soundentries` WHERE `id` = 23290;
INSERT INTO `soundentries` SET
  `id` = 23290,
  `sound_type` = 1,
  `name` = 'Quest - Twilight Highlands (Blast Tape) - Precast',
  `file_1` = 'usebandage.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\item\\usesounds',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 30,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23399 Speedbarge Diving Helm Loop (sound\spells: Fire_Form_Precast.wav)
DELETE FROM `soundentries` WHERE `id` = 23399;
INSERT INTO `soundentries` SET
  `id` = 23399,
  `sound_type` = 1,
  `name` = 'Speedbarge Diving Helm Loop',
  `file_1` = 'Fire_Form_Precast.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.1,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23401 SPELL_PlantSpitter_Cast (sound\creature\lostisles_carnivorousplant01_creature: carnivorousplant01_wound01.wav, carnivorousplant01_wound02.wav, carnivorousplant01_wound03.wav, carnivorousplant01_wound04.wav)
DELETE FROM `soundentries` WHERE `id` = 23401;
INSERT INTO `soundentries` SET
  `id` = 23401,
  `sound_type` = 1,
  `name` = 'SPELL_PlantSpitter_Cast',
  `file_1` = 'carnivorousplant01_wound01.wav',
  `frequency_1` = 1,
  `file_2` = 'carnivorousplant01_wound02.wav',
  `frequency_2` = 1,
  `file_3` = 'carnivorousplant01_wound03.wav',
  `frequency_3` = 1,
  `file_4` = 'carnivorousplant01_wound04.wav',
  `frequency_4` = 1,
  `base_dir` = 'sound\\creature\\lostisles_carnivorousplant01_creature',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 100,
  `distance_cutoff` = 100,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23403 SPELL_VenomSpit_Impact (sound\item\weapons\bow: ArrowHitA.wav, ArrowHitB.wav, ArrowHitC.wav)
DELETE FROM `soundentries` WHERE `id` = 23403;
INSERT INTO `soundentries` SET
  `id` = 23403,
  `sound_type` = 1,
  `name` = 'SPELL_VenomSpit_Impact',
  `file_1` = 'ArrowHitA.wav',
  `frequency_1` = 1,
  `file_2` = 'ArrowHitB.wav',
  `frequency_2` = 1,
  `file_3` = 'ArrowHitC.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\item\\weapons\\bow',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 100,
  `distance_cutoff` = 100,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23560 SPELL_GodenOrbVisual_State_Loop (sound\spells: Sunwell_BeamFX.wav)
DELETE FROM `soundentries` WHERE `id` = 23560;
INSERT INTO `soundentries` SET
  `id` = 23560,
  `sound_type` = 1,
  `name` = 'SPELL_GodenOrbVisual_State_Loop',
  `file_1` = 'Sunwell_BeamFX.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.2,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23733 Spell_Spark_Impact (sound\spells: LightningBoltImpact.wav, spell_lightningbolt_impact_01.wav, spell_lightningbolt_impact_02.wav, spell_lightningbolt_impact_03.wav, spell_lightningbolt_impact_04.wav)
DELETE FROM `soundentries` WHERE `id` = 23733;
INSERT INTO `soundentries` SET
  `id` = 23733,
  `sound_type` = 1,
  `name` = 'Spell_Spark_Impact',
  `file_1` = 'LightningBoltImpact.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_lightningbolt_impact_01.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_lightningbolt_impact_02.wav',
  `frequency_3` = 1,
  `file_4` = 'spell_lightningbolt_impact_03.wav',
  `frequency_4` = 1,
  `file_5` = 'spell_lightningbolt_impact_04.wav',
  `frequency_5` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.43,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 23735 SPELL_CannonBlast_Cast (sound\spells: Cannon_Cast1.wav, Cannon_Cast2.wav, Cannon_Cast3.wav)
DELETE FROM `soundentries` WHERE `id` = 23735;
INSERT INTO `soundentries` SET
  `id` = 23735,
  `sound_type` = 1,
  `name` = 'SPELL_CannonBlast_Cast',
  `file_1` = 'Cannon_Cast1.wav',
  `frequency_1` = 1,
  `file_2` = 'Cannon_Cast2.wav',
  `frequency_2` = 1,
  `file_3` = 'Cannon_Cast3.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23802 SPELL_BombingExplosion_AreaImpact (sound\spells: Cannon_Impact_Dust1.wav, Cannon_Impact_Dust2.wav, Cannon_Impact_Dust3.wav)
DELETE FROM `soundentries` WHERE `id` = 23802;
INSERT INTO `soundentries` SET
  `id` = 23802,
  `sound_type` = 1,
  `name` = 'SPELL_BombingExplosion_AreaImpact',
  `file_1` = 'Cannon_Impact_Dust1.wav',
  `frequency_1` = 1,
  `file_2` = 'Cannon_Impact_Dust2.wav',
  `frequency_2` = 1,
  `file_3` = 'Cannon_Impact_Dust3.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 60,
  `distance_cutoff` = 200,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23838 SPELL_VineyardFire_State_Loop (sound\spells: PreCastFireLow.wav)
DELETE FROM `soundentries` WHERE `id` = 23838;
INSERT INTO `soundentries` SET
  `id` = 23838,
  `sound_type` = 1,
  `name` = 'SPELL_VineyardFire_State_Loop',
  `file_1` = 'PreCastFireLow.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.3,
  `flags` = 512,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 2,
  `advanced_id` = 0;

-- 23852 SPELL_KillCommand_Impact (sound\spells: Mangle_Impact.wav)
DELETE FROM `soundentries` WHERE `id` = 23852;
INSERT INTO `soundentries` SET
  `id` = 23852,
  `sound_type` = 1,
  `name` = 'SPELL_KillCommand_Impact',
  `file_1` = 'Mangle_Impact.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23856 SPELL_BombThrow_Persistent (sound\spells: CampFireCreatePrecast.wav)
DELETE FROM `soundentries` WHERE `id` = 23856;
INSERT INTO `soundentries` SET
  `id` = 23856,
  `sound_type` = 1,
  `name` = 'SPELL_BombThrow_Persistent',
  `file_1` = 'CampFireCreatePrecast.wav',
  `frequency_1` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.3,
  `flags` = 0,
  `min_distance` = 7,
  `distance_cutoff` = 30,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23951 FX_Electricity_SizzlingMedium_Loop (Low Volume) (sound\spells: spell_gatheredstorms_state_loop_01.wav, spell_gatheredstorms_state_loop_02.wav, spell_gatheredstorms_state_loop_03.wav)
DELETE FROM `soundentries` WHERE `id` = 23951;
INSERT INTO `soundentries` SET
  `id` = 23951,
  `sound_type` = 1,
  `name` = 'FX_Electricity_SizzlingMedium_Loop (Low Volume)',
  `file_1` = 'spell_gatheredstorms_state_loop_01.wav',
  `frequency_1` = 1,
  `file_2` = 'spell_gatheredstorms_state_loop_02.wav',
  `frequency_2` = 1,
  `file_3` = 'spell_gatheredstorms_state_loop_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\spells',
  `volume` = 0.35,
  `flags` = 512,
  `min_distance` = 10,
  `distance_cutoff` = 50,
  `eax_def` = 0,
  `advanced_id` = 0;

-- 23954 SPELL_SandBlast_Cast (sound\doodad: uldum_sandfall_close_01.wav, uldum_sandfall_close_02.wav, uldum_sandfall_close_03.wav)
DELETE FROM `soundentries` WHERE `id` = 23954;
INSERT INTO `soundentries` SET
  `id` = 23954,
  `sound_type` = 1,
  `name` = 'SPELL_SandBlast_Cast',
  `file_1` = 'uldum_sandfall_close_01.wav',
  `frequency_1` = 1,
  `file_2` = 'uldum_sandfall_close_02.wav',
  `frequency_2` = 1,
  `file_3` = 'uldum_sandfall_close_03.wav',
  `frequency_3` = 1,
  `base_dir` = 'sound\\doodad',
  `volume` = 0.8,
  `flags` = 0,
  `min_distance` = 8,
  `distance_cutoff` = 45,
  `eax_def` = 0,
  `advanced_id` = 0;
