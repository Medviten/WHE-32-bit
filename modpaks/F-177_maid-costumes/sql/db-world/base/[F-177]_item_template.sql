-- maid costumes: white cloth items without stats, for any race and class
DELETE FROM `item_template` WHERE `entry` IN (970500, 970501, 970502, 970503, 970510, 970511, 970512, 970513);
INSERT INTO `item_template` (`entry`, `class`, `subclass`, `name`, `displayid`, `Quality`, `InventoryType`, `ItemLevel`, `RequiredLevel`, `stackable`, `bonding`, `Material`) VALUES
  (970500, 4, 1, 'Maid''s Satin Bodice', 970500, 1, 5, 1, 1, 1, 0, 7),
  (970501, 4, 1, 'Maid''s Apron and Stockings', 970501, 1, 7, 1, 1, 1, 0, 7),
  (970502, 4, 1, 'Maid''s Lace Gloves', 970502, 1, 10, 1, 1, 1, 0, 7),
  (970503, 4, 1, 'Maid''s Loafers', 970503, 1, 8, 1, 1, 1, 0, 7),
  (970510, 4, 1, 'Victorian Maid Dress', 970510, 1, 20, 1, 1, 1, 0, 7),
  (970511, 4, 1, 'Victorian Maid Shoes', 970511, 1, 8, 1, 1, 1, 0, 7),
  (970512, 4, 1, 'Maid Apron Ruffles', 970512, 1, 3, 1, 1, 1, 0, 7),
  (970513, 4, 1, 'Maid Headdress', 970513, 1, 1, 1, 1, 1, 0, 7);
