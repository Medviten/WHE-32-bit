-- I-394 Spawns Open Azeroth's terrain edits left unreachable: under ground it raised, floating where it lowered
-- the ground, or inside a doodad it added. Made by
-- python tools/races/oa_node_check.py war_nodes.tsv <patch-OA-maps folder> <squished client>/Data/patch-3.mpq OUT.sql
-- war_nodes.tsv: War's type-3 spawns on maps 0 and 1 (query in the tool's docstring), 2026-12-02.
-- These are F-130's own spawns, so the fix runs after zz_[AUTO,F-130]_42_gameobject.sql inserts them.

-- Dustfall (guid 7000164, entry 196465) at -1867.8 2540.5 1.4: inside world\expansion03\doodads\worgen\items\worgen_barrel_01.m2
-- .go xyz -1866.4 2541.7 1.5 0
UPDATE `gameobject` SET `position_x` = -1866.407, `position_y` = 2541.702, `position_z` = 1.492 WHERE `guid` = 7000164;

-- Silverleaf (guid 7000013, entry 1617) at -2064.8 1506.7 -54.0: inside world\expansion03\doodads\gilneas\thorntrees\gilneas_treethorns_dark_04.m2
-- .go xyz -2066.5 1506.4 -54.3 0
UPDATE `gameobject` SET `position_x` = -2066.534, `position_y` = 1506.408, `position_z` = -54.254 WHERE `guid` = 7000013;

-- Moonleaf (guid 7000319, entry 201914) at -2003.8 1474.0 -50.8: inside world\expansion03\doodads\gilneas\trees\darkforesttree01.m2
-- .go xyz -2006.2 1455.2 -51.1 0
UPDATE `gameobject` SET `position_x` = -2006.238, `position_y` = 1455.160, `position_z` = -51.104 WHERE `guid` = 7000319;

-- Moonleaf (guid 7000312, entry 201914) at -2301.7 1585.7 -23.2: inside world\expansion03\doodads\gilneas\trees\darkforesttree06.m2
-- .go xyz -2306.1 1563.5 -23.6 0
UPDATE `gameobject` SET `position_x` = -2306.053, `position_y` = 1563.474, `position_z` = -23.586 WHERE `guid` = 7000312;

-- Moonleaf (guid 7000340, entry 201914) at -2140.4 1254.0 -63.7: inside world\expansion03\doodads\gilneas\trees\darkforesttree01.m2
-- .go xyz -2157.7 1277.9 -60.4 0
UPDATE `gameobject` SET `position_x` = -2157.709, `position_y` = 1277.903, `position_z` = -60.424 WHERE `guid` = 7000340;
