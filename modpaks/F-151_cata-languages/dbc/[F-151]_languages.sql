-- Gilnean, Goblin and retail's
DELETE FROM `languages` WHERE `id` IN (39, 40, 42, 43, 44, 168, 178, 179, 180, 181, 182, 285, 303, 304, 307, 308, 309);
INSERT INTO `languages` (`id`, `name_enus`, `name_flags`) VALUES
  (39, 'Gilnean', 16712190),
  (40, 'Goblin', 16712190),
  (42, 'Pandaren', 16712190),
  (43, 'Pandaren', 16712190),
  (44, 'Pandaren', 16712190),
  (168, 'Sprite', 16712190),
  (178, 'Shath''Yar', 16712190),
  (179, 'Nerglish', 16712190),
  (180, 'Moonkin', 16712190),
  (181, 'Shalassian', 16712190),
  (182, 'Thalassian', 16712190),
  (285, 'Vulpera', 16712190),
  (303, 'Furbolg', 16712190),
  (304, 'Earthen', 16712190),
  (307, 'Nerubian', 16712190),
  (308, 'Tongues of Sanctuary', 16712190),
  (309, 'Hara''ni', 16712190);
