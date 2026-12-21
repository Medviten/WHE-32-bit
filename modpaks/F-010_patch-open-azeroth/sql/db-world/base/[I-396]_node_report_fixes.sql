-- I-396 Stock gathering nodes players reported with .node on War (256-bit realm, characters table node_report); the
-- spawns are the same here. Each is moved to where the reporter stood next to it, or dropped when its pool has other
-- spawns. Not Open Azeroth's doing; kept here because F-010 holds the other node fixes.

-- Report 1: Glowcap (guid 22442, entry 182053) in Zangarmarsh at 216.4 7674.4 23.0, inside a big mushroom
-- .go xyz 211.6 7666.8 22.6 530
UPDATE `gameobject` SET `position_x` = 211.555, `position_y` = 7666.75, `position_z` = 22.589 WHERE `guid` = 22442;

-- Report 2: Nightmare Vine (guid 102961, entry 181280) at Forge Camp: Wrath, Blade's Edge Mountains, inside a Legion
-- Flak Cannon. Pool 8209 (2 of 4) keeps its other three spawns.
DELETE FROM `pool_gameobject` WHERE `guid` = 102961;
DELETE FROM `gameobject` WHERE `guid` = 102961;
