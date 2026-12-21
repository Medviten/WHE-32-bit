-- The Magic Mirror's Item.dbc row (item_template: sql/db-world/base/[F-161]_magic_mirror.sql)
DELETE FROM `item` WHERE `id` = 1619000;
INSERT INTO `item` (`id`, `class`, `subclass`, `sound_override_subclass`, `material`, `display_id`, `inventory_type`, `sheath`) VALUES
(1619000, 0, 8, -1, -1, 1619000, 0, 0);
