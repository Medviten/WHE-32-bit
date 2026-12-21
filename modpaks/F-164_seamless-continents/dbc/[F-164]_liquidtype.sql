-- Liquid 2000, "Ocean (invisible)": Ocean (2) with flag 0x8000, which the wowdecomp client doesn't draw (World.cpp)
-- but swims in as any ocean. seamless_seas.py fills the Maelstrom's tiles (map 1469) with it, so retail's whirlpool
-- model shows the sea there and players swim in it as in the seas round it. A stock client draws it as ocean.
DELETE FROM `liquidtype` WHERE `id` = 2000;
CREATE TEMPORARY TABLE `_f164_liquid` SELECT * FROM `liquidtype` WHERE `id` = 2;
UPDATE `_f164_liquid` SET `id` = 2000, `name` = 'Ocean (invisible)', `flags` = `flags` | 0x8000;
INSERT INTO `liquidtype` SELECT * FROM `_f164_liquid`;
DROP TEMPORARY TABLE `_f164_liquid`;
