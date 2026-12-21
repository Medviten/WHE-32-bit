-- the survey tools and finds (models: WHE-common)
DELETE FROM `gameobjectdisplayinfo` WHERE `id` IN (10101, 10102, 10103, 10487, 10488, 10489, 10490, 10491, 10492, 10493, 10494, 10495);
INSERT INTO `gameobjectdisplayinfo` (`id`, `model_name`, `sound_1`, `sound_2`, `sound_3`, `sound_4`, `sound_5`, `sound_6`, `sound_7`, `sound_8`, `sound_9`, `sound_10`, `geo_box_min_x`, `geo_box_min_y`, `geo_box_min_z`, `geo_box_max_x`, `geo_box_max_y`, `geo_box_max_z`, `object_effect_package_id`) VALUES
  (10494, 'world\\generic\\troll\\passive doodads\\trolltablets\\trolltablet_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  (10493, 'world\\generic\\nightelf\\passive doodads\\pottery\\elvenpottery01_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  (10495, 'world\\expansion02\\doodads\\azjol-nerub\\azjol_vase_01_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  (10101, 'world\\expansion03\\doodads\\archaeology\\tradeskill_archaeology_surveytool_green.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -0.7015, -1.1137, -0.2708, 0.7015, 1.1137, 2.1383, 0),
  (10487, 'world\\generic\\passivedoodads\\furniture\\containers\\titanvase02_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  (10102, 'world\\expansion03\\doodads\\archaeology\\tradeskill_archaeology_surveytool_yellow.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -0.7015, -1.1137, -0.2708, 0.7015, 1.1137, 2.1383, 0),
  (10103, 'world\\expansion03\\doodads\\archaeology\\tradeskill_archaeology_surveytool_red.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -0.7015, -1.1137, -0.2708, 0.7015, 1.1137, 2.3049, 0),
  (10490, 'world\\generic\\dwarf\\passive doodads\\museum\\fossil01_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  (10489, 'world\\generic\\orc\\passive doodads\\jars\\jarorc01_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  (10491, 'world\\expansion01\\doodads\\generic\\draenei\\graveyard\\dr_tombstone01_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  (10488, 'world\\expansion02\\doodads\\generic\\vrykul\\quest\\vr_crate_01_q_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  (10492, 'world\\expansion03\\doodads\\uldum\\urns\\uldum_urn_01_nocol.mdx', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
