-- The Magic Mirror's icon: Cataclysm's Highborne Soul Mirror (file in WHE-common patch-A.MPQ; F-150 has it too)
DELETE FROM `spellicon` WHERE `id` = 1619000;
INSERT INTO `spellicon` (`id`, `name`) VALUES
  (1619000, 'INTERFACE\\ICONS\\trade_archaeology_highbornesoulmirror');
