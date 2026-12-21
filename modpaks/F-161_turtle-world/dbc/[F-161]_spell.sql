-- F-161 Turtle World: the aura that puts a player in it. Phase aura (261) with phase 1 (everyone's, so the
-- world's NPCs stay visible) plus 0x20000000, the phase bit terrain_swap_phase swaps Turtle's terrain for and Turtle's
-- spawns are in. Lasts until cancelled (right-click) and is kept over logout.

DELETE FROM `spell` WHERE `id` = 14999017;
INSERT INTO `spell` SET
  `id` = 14999017,
  `attributes` = 0,
  `cast_time_index` = 1,
  `duration_index` = 21,
  `range_index` = 1,
  `spell_icon_id` = 1,
  `school_mask` = 1,
  `spell_name_enus` = 'Turtle World',
  `spell_name_flags` = 16712190,
  `spell_desc_enus` = 'You see the world as Turtle WoW made it.',
  `spell_desc_flags` = 16712190,
  `spell_tooltip_enus` = 'You see the world as Turtle WoW made it.',
  `spell_tooltip_flags` = 16712190,
  `proc_chance` = 101,
  `equipped_item_class` = -1,
  `damage_class` = 0,
  `effect_1` = 6,
  `effect_apply_aura_name_1` = 261,
  `effect_misc_value_a_1` = 536870913,
  `effect_implicit_target_a_1` = 1;

-- The Magic Mirror's spell (item 1619000): a 2 s cast that turns the Turtle World aura on or off (WHE's
-- src/magic_mirror.cpp does the toggling on its dummy effect). Hearthstone's cast visual, not in combat.
DELETE FROM `spell` WHERE `id` = 14999018;
INSERT INTO `spell` SET
  `id` = 14999018,
  `attributes` = 268435456,
  `interrupt_flags` = 15,
  `cast_time_index` = 5,
  `duration_index` = 0,
  `range_index` = 1,
  `spell_visual_1` = 220,
  `spell_icon_id` = 1619000,
  `school_mask` = 1,
  `spell_name_enus` = 'Magic Mirror',
  `spell_name_flags` = 16712190,
  `spell_desc_enus` = 'Step between Azeroth and the world Turtle WoW made.',
  `spell_desc_flags` = 16712190,
  `spell_tooltip_flags` = 16712190,
  `proc_chance` = 101,
  `equipped_item_class` = -1,
  `damage_class` = 0,
  `effect_1` = 3,
  `effect_implicit_target_a_1` = 1;
