-- Hunters' ranged weapon, ammo and quiver or pouch follow their race's weapon skill group (@GunHunters,
-- @CrossbowHunters, @BowHunters from config.sql and the race modpaks' variables.sql), whatever race their outfit was
-- copied from (a race modpak's Home): a Bow race with a Dwarf Home started with a gun it can't use.
-- Runs after every race modpak (F-026 is listed after them); F-002's later fix-ups follow the same groups.
-- Races above 32 have no group mask bit and keep their outfit.

DROP TEMPORARY TABLE IF EXISTS `hunter_kit`;
-- (CREATE ... AS SELECT, not INSERT INTO: build-dbc.sh takes every INSERT INTO table for a DBC to export)
CREATE TEMPORARY TABLE `hunter_kit` AS
SELECT `race`,
  IF(`grp` = 'gun', @OldBlunderbussItem, IF(`grp` = 'crossbow', @WeatheredCrossbowItem, @WornShortbowItem)) AS `weapon`,
  IF(`grp` = 'gun', @OldBlunderbussItemDisplay, IF(`grp` = 'crossbow', @WeatheredCrossbowItemDisplay, @WornShortbowItemDisplay)) AS `weapon_display`,
  IF(`grp` = 'bow', 15, 26) AS `weapon_type`, -- InventoryType: bow 15 (ranged), gun and crossbow 26 (ranged right)
  IF(`grp` = 'gun', @LightShotItem, @RoughArrowItem) AS `ammo`,
  IF(`grp` = 'gun', @LightShotItemDisplay, @RoughArrowItemDisplay) AS `ammo_display`,
  IF(`grp` = 'gun', @SmallAmmoPouchItem, @LightQuiverItem) AS `bag`,
  IF(`grp` = 'gun', @SmallAmmoPouchItemDisplay, @LightQuiverItemDisplay) AS `bag_display`
FROM (
  SELECT DISTINCT `race`,
    CASE
      WHEN (`race` BETWEEN 1 AND 32 AND (@GunHunters >> (`race` - 1)) & 1) THEN 'gun'
      WHEN (`race` BETWEEN 1 AND 32 AND (@CrossbowHunters >> (`race` - 1)) & 1) THEN 'crossbow'
      WHEN (`race` BETWEEN 1 AND 32 AND (@BowHunters >> (`race` - 1)) & 1) THEN 'bow'
    END AS `grp`
  FROM `charstartoutfit` WHERE `class` = @Hunter
) AS `g`
WHERE `grp` IS NOT NULL;

-- One statement per outfit slot. The conditions match old and new values alike, so the order MySQL applies the
-- assignments in doesn't matter.
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_1` = CASE WHEN `o`.`item_1` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_1` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_1` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_1` END,
  `o`.`inventory_type_1` = CASE WHEN `o`.`item_1` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_1` END,
  `o`.`item_1` = CASE WHEN `o`.`item_1` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_1` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_1` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_1` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_2` = CASE WHEN `o`.`item_2` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_2` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_2` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_2` END,
  `o`.`inventory_type_2` = CASE WHEN `o`.`item_2` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_2` END,
  `o`.`item_2` = CASE WHEN `o`.`item_2` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_2` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_2` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_2` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_3` = CASE WHEN `o`.`item_3` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_3` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_3` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_3` END,
  `o`.`inventory_type_3` = CASE WHEN `o`.`item_3` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_3` END,
  `o`.`item_3` = CASE WHEN `o`.`item_3` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_3` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_3` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_3` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_4` = CASE WHEN `o`.`item_4` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_4` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_4` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_4` END,
  `o`.`inventory_type_4` = CASE WHEN `o`.`item_4` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_4` END,
  `o`.`item_4` = CASE WHEN `o`.`item_4` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_4` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_4` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_4` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_5` = CASE WHEN `o`.`item_5` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_5` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_5` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_5` END,
  `o`.`inventory_type_5` = CASE WHEN `o`.`item_5` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_5` END,
  `o`.`item_5` = CASE WHEN `o`.`item_5` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_5` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_5` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_5` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_6` = CASE WHEN `o`.`item_6` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_6` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_6` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_6` END,
  `o`.`inventory_type_6` = CASE WHEN `o`.`item_6` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_6` END,
  `o`.`item_6` = CASE WHEN `o`.`item_6` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_6` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_6` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_6` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_7` = CASE WHEN `o`.`item_7` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_7` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_7` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_7` END,
  `o`.`inventory_type_7` = CASE WHEN `o`.`item_7` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_7` END,
  `o`.`item_7` = CASE WHEN `o`.`item_7` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_7` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_7` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_7` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_8` = CASE WHEN `o`.`item_8` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_8` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_8` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_8` END,
  `o`.`inventory_type_8` = CASE WHEN `o`.`item_8` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_8` END,
  `o`.`item_8` = CASE WHEN `o`.`item_8` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_8` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_8` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_8` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_9` = CASE WHEN `o`.`item_9` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_9` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_9` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_9` END,
  `o`.`inventory_type_9` = CASE WHEN `o`.`item_9` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_9` END,
  `o`.`item_9` = CASE WHEN `o`.`item_9` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_9` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_9` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_9` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_10` = CASE WHEN `o`.`item_10` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_10` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_10` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_10` END,
  `o`.`inventory_type_10` = CASE WHEN `o`.`item_10` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_10` END,
  `o`.`item_10` = CASE WHEN `o`.`item_10` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_10` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_10` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_10` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_11` = CASE WHEN `o`.`item_11` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_11` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_11` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_11` END,
  `o`.`inventory_type_11` = CASE WHEN `o`.`item_11` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_11` END,
  `o`.`item_11` = CASE WHEN `o`.`item_11` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_11` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_11` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_11` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_12` = CASE WHEN `o`.`item_12` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_12` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_12` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_12` END,
  `o`.`inventory_type_12` = CASE WHEN `o`.`item_12` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_12` END,
  `o`.`item_12` = CASE WHEN `o`.`item_12` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_12` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_12` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_12` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_13` = CASE WHEN `o`.`item_13` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_13` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_13` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_13` END,
  `o`.`inventory_type_13` = CASE WHEN `o`.`item_13` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_13` END,
  `o`.`item_13` = CASE WHEN `o`.`item_13` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_13` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_13` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_13` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_14` = CASE WHEN `o`.`item_14` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_14` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_14` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_14` END,
  `o`.`inventory_type_14` = CASE WHEN `o`.`item_14` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_14` END,
  `o`.`item_14` = CASE WHEN `o`.`item_14` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_14` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_14` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_14` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_15` = CASE WHEN `o`.`item_15` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_15` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_15` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_15` END,
  `o`.`inventory_type_15` = CASE WHEN `o`.`item_15` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_15` END,
  `o`.`item_15` = CASE WHEN `o`.`item_15` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_15` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_15` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_15` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_16` = CASE WHEN `o`.`item_16` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_16` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_16` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_16` END,
  `o`.`inventory_type_16` = CASE WHEN `o`.`item_16` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_16` END,
  `o`.`item_16` = CASE WHEN `o`.`item_16` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_16` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_16` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_16` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_17` = CASE WHEN `o`.`item_17` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_17` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_17` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_17` END,
  `o`.`inventory_type_17` = CASE WHEN `o`.`item_17` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_17` END,
  `o`.`item_17` = CASE WHEN `o`.`item_17` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_17` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_17` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_17` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_18` = CASE WHEN `o`.`item_18` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_18` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_18` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_18` END,
  `o`.`inventory_type_18` = CASE WHEN `o`.`item_18` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_18` END,
  `o`.`item_18` = CASE WHEN `o`.`item_18` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_18` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_18` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_18` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_19` = CASE WHEN `o`.`item_19` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_19` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_19` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_19` END,
  `o`.`inventory_type_19` = CASE WHEN `o`.`item_19` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_19` END,
  `o`.`item_19` = CASE WHEN `o`.`item_19` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_19` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_19` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_19` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_20` = CASE WHEN `o`.`item_20` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_20` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_20` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_20` END,
  `o`.`inventory_type_20` = CASE WHEN `o`.`item_20` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_20` END,
  `o`.`item_20` = CASE WHEN `o`.`item_20` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_20` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_20` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_20` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_21` = CASE WHEN `o`.`item_21` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_21` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_21` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_21` END,
  `o`.`inventory_type_21` = CASE WHEN `o`.`item_21` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_21` END,
  `o`.`item_21` = CASE WHEN `o`.`item_21` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_21` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_21` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_21` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_22` = CASE WHEN `o`.`item_22` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_22` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_22` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_22` END,
  `o`.`inventory_type_22` = CASE WHEN `o`.`item_22` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_22` END,
  `o`.`item_22` = CASE WHEN `o`.`item_22` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_22` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_22` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_22` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_23` = CASE WHEN `o`.`item_23` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_23` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_23` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_23` END,
  `o`.`inventory_type_23` = CASE WHEN `o`.`item_23` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_23` END,
  `o`.`item_23` = CASE WHEN `o`.`item_23` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_23` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_23` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_23` END
WHERE `o`.`class` = @Hunter;
UPDATE `charstartoutfit` AS `o` JOIN `hunter_kit` AS `k` ON `k`.`race` = `o`.`race` SET
  `o`.`display_item_24` = CASE WHEN `o`.`item_24` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_display` WHEN `o`.`item_24` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo_display` WHEN `o`.`item_24` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag_display` ELSE `o`.`display_item_24` END,
  `o`.`inventory_type_24` = CASE WHEN `o`.`item_24` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon_type` ELSE `o`.`inventory_type_24` END,
  `o`.`item_24` = CASE WHEN `o`.`item_24` IN (@WornShortbowItem, @OldBlunderbussItem, @WeatheredCrossbowItem) THEN `k`.`weapon` WHEN `o`.`item_24` IN (@RoughArrowItem, @LightShotItem) THEN `k`.`ammo` WHEN `o`.`item_24` IN (@LightQuiverItem, @SmallAmmoPouchItem) THEN `k`.`bag` ELSE `o`.`item_24` END
WHERE `o`.`class` = @Hunter;

DROP TEMPORARY TABLE `hunter_kit`;

-- Races that copied the Tauren Warrior's outfit got its two-handed mace, but of the Horde only Tauren and Goblin
-- Warriors start with that skill: the others get the Blood Elf Warrior's two-handed sword (same InventoryType)
UPDATE `charstartoutfit` SET `item_4` = @BattlewornClaymoreItem, `display_item_4` = @BattlewornClaymoreItemDisplay
WHERE `class` = @Warrior AND `race` != @Tauren AND `item_4` = @BattlewornBludgeonItem;
