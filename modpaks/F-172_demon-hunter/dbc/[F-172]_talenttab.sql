-- [F-172] demon-hunter: talenttab, generated from the koKR Demon Hunter package by tools/races/dh_class_port.py.
-- Regenerate it with the tool rather than editing it here.

DELETE FROM `talenttab` WHERE `id` IN (412, 413, 414);
INSERT INTO `talenttab` (`id`, `name_enus`, `name_kokr`, `name_frfr`, `name_dede`, `name_zhcn`, `name_zhtw`, `name_eses`, `name_esmx`, `name_ruru`, `name_jajp`, `name_ptpt`, `name_itit`, `name_unused_1`, `name_unused_2`, `name_unused_3`, `name_unused_4`, `name_flags`, `spell_icon`, `race_mask`, `class_mask`, `creature_family`, `order_index`, `background_file`) VALUES
(412, 'Path of the Gaze', '안광의 길', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 16712190, 1305156, 0, 2048, 0, 0, 'DeathKnightUnholy'),
(413, 'Path of the Blade', '칼날의 길', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 16712190, 135561, 0, 2048, 0, 1, 'RogueCombat'),
(414, 'Path of the Hunter', '사냥꾼의 길', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 16712190, 14999100, 0, 2048, 0, 2, 'RogueSubtlety');
