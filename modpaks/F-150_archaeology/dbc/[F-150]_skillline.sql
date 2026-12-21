-- Archaeology (secondary skill)
DELETE FROM `skillline` WHERE `id` IN (794);
INSERT INTO `skillline` (`id`, `category`, `cost`, `name_enus`, `name_flags`, `desc_enus`, `desc_flags`, `icon_id`, `verb_flags`, `can_link`) VALUES
  (794, 9, 0, 'Archaeology', 16712190, 'Higher archaeology skill allows you to complete more valuable artifacts and collect more artifact fragments. Fragments can be found in ruins and dig sites.', 16712190, 15000008, 16712190, 0);
