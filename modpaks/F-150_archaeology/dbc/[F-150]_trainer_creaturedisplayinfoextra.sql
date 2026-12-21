-- their NPC looks; the bakes are Textures\BakedNpcTextures\<texture> (WHE-common modpaks/F-150_archaeology)
-- 23679 (Broken) is on @NPCBroken: race 14 is the playable Broken (F-022), whose BrokenPC hair would draw over the bake
DELETE FROM `creaturedisplayinfoextra` WHERE `id` IN (22372, 23572, 23590, 23672, 23673, 23675, 23676, 23679, 23685, 24988);
INSERT INTO `creaturedisplayinfoextra` (`id`, `race`, `gender`, `skin_color`, `face_type`, `hair_style`, `hair_color`, `facial_hair`, `helm_id`, `shoulders_id`, `shirt_id`, `chest_id`, `belt_id`, `legs_id`, `boots_id`, `wrists_id`, `gloves_id`, `tabard_id`, `cape_id`, `can_equip`, `texture`) VALUES
  (22372, 1, 0, 0, 0, 1, 8, 8, 70640, 0, 70641, 59832, 0, 59834, 70642, 0, 0, 0, 0, 0, 'CreatureDisplayExtra-22372.blp'),
  (23572, 10, 1, 2, 8, 4, 6, 4, 0, 63176, 72974, 63177, 63178, 63179, 63180, 72975, 63181, 0, 0, 0, 'CreatureDisplayExtra-23572.blp'),
  (23590, 5, 0, 4, 7, 7, 8, 5, 46977, 0, 70641, 59832, 0, 59834, 70642, 0, 0, 0, 0, 0, 'CreatureDisplayExtra-23590.blp'),
  (23672, 3, 0, 2, 0, 14, 3, 6, 5659, 0, 21840, 59832, 0, 59834, 70642, 0, 0, 0, 0, 0, 'CreatureDisplayExtra-23672.blp'),
  (23673, 4, 0, 3, 0, 2, 2, 5, 0, 0, 0, 73050, 0, 73051, 15643, 8408, 0, 0, 0, 0, 'CreatureDisplayExtra-23673.blp'),
  (23675, 10, 0, 2, 7, 13, 8, 0, 73057, 0, 11307, 59822, 0, 60718, 67390, 0, 0, 0, 0, 0, 'CreatureDisplayExtra-23675.blp'),
  (23676, 6, 0, 3, 2, 4, 1, 1, 0, 0, 0, 73058, 0, 73059, 0, 63720, 0, 0, 0, 0, 'CreatureDisplayExtra-23676.blp'),
  (23679, @NPCBroken, 0, 4, 0, 1, 9, 0, 0, 0, 0, 73061, 0, 23191, 0, 25452, 0, 0, 0, 0, 'CreatureDisplayExtra-23679.blp'),
  (23685, 10, 1, 11, 0, 15, 1, 3, 0, 0, 0, 35925, 0, 35127, 16820, 0, 0, 0, 0, 0, 'CreatureDisplayExtra-23685.blp'),
  (24988, 1, 1, 0, 0, 2, 0, 0, 62452, 0, 95629, 95630, 62418, 62420, 14842, 0, 0, 0, 0, 0, 'CreatureDisplayExtra-24988.blp');
