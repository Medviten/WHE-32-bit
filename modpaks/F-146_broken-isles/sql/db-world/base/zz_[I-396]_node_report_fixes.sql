-- I-396 Broken Isles gathering nodes players reported with .node on War (characters table node_report), moved to where
-- the reporter stood next to them. Sorts after zz_[AUTO,F-146]_world_42_gameobject.sql, which spawns them.

-- Report 6: Fjarnskaggl (guid 14607471, entry 244777) in Azsuna at 1964.5 1388.5 1.2: on the tile's ground, under
-- the surface players walk on there (reporter stood 7.9 yd away at z 9.1, ground under them 3.5)
-- .go xyz 1968.0 1395.6 9.1 1220
UPDATE `gameobject` SET `position_x` = 1967.98, `position_y` = 1395.62, `position_z` = 9.128 WHERE `guid` = 14607471;
