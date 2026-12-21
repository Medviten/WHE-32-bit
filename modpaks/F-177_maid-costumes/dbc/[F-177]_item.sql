-- Item.dbc rows of the maid costumes
DELETE FROM `item` WHERE `id` IN (970500, 970501, 970502, 970503, 970510, 970511, 970512, 970513);
INSERT INTO `item` (`id`, `class`, `subclass`, `sound_override_subclass`, `material`, `display_id`, `inventory_type`, `sheath`) VALUES
  (970500, 4, 1, -1, 7, 970500, 5, 0),
  (970501, 4, 1, -1, 7, 970501, 7, 0),
  (970502, 4, 1, -1, 7, 970502, 10, 0),
  (970503, 4, 1, -1, 7, 970503, 8, 0),
  (970510, 4, 1, -1, 7, 970510, 20, 0),
  (970511, 4, 1, -1, 7, 970511, 8, 0),
  (970512, 4, 1, -1, 7, 970512, 3, 0),
  (970513, 4, 1, -1, 7, 970513, 1, 0);
