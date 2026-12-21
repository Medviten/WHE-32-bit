-- the language skills
DELETE FROM `skillline` WHERE `id` IN (791, 792, 905, 2464, 2776, 2855, 2884, 2987);
INSERT INTO `skillline` (`id`, `category`, `cost`, `name_enus`, `name_flags`, `desc_flags`, `icon_id`, `verb_flags`, `can_link`) VALUES
  (791, 10, 0, 'Language: Gilnean', 16712190, 16712190, 1, 16712190, 0),
  (792, 10, 0, 'Language: Goblin', 16712190, 16712190, 1, 16712190, 0),
  (905, 10, 0, 'Language: Pandaren', 16712190, 16712190, 1, 16712190, 0),
  (2464, 10, 0, 'Language: Shalassian', 16712190, 16712190, 1, 16712190, 0),
  (2776, 10, 0, 'Language: Vulpera', 16712190, 16712190, 1, 16712190, 0),
  (2855, 10, 0, 'Language: Furbolg', 16712190, 16712190, 1, 16712190, 0),
  (2884, 10, 0, 'Language: Earthen', 16712190, 16712190, 1, 16712190, 0),
  (2987, 10, 0, 'Language: Hara''ni', 16712190, 16712190, 1, 16712190, 0);
