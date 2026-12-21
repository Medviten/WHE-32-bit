-- the fragment currencies, each an item in the currency bag; bits after stock's
DELETE FROM `currencytypes` WHERE `id` IN (384, 385, 393, 394, 397, 398, 399, 400, 401);
INSERT INTO `currencytypes` (`id`, `item`, `category`, `bit_index`) VALUES
  (384, 190384, 82, 30),
  (385, 190385, 82, 31),
  (393, 190393, 82, 32),
  (394, 190394, 82, 33),
  (397, 190397, 82, 34),
  (398, 190398, 82, 35),
  (399, 190399, 82, 36),
  (400, 190400, 82, 37),
  (401, 190401, 82, 38);
