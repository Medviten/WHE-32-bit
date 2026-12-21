-- F-173 Forever world phase: the aura that puts a player in it. Phase aura (261) with phase 1 (everyone's, so the
-- world's NPCs stay visible) plus 0x10000000, the phase bit terrain_swap_phase swaps Forever's terrain for.
-- Lasts until cancelled (right-click) and is kept over logout.

DELETE FROM `spell` WHERE `id` = 14999020;
INSERT INTO `spell` SET
  `id` = 14999020,
  `attributes` = 0,
  `cast_time_index` = 1,
  `duration_index` = 21,
  `range_index` = 1,
  `spell_icon_id` = 1,
  `school_mask` = 1,
  `spell_name_enus` = 'Forever World',
  `spell_name_flags` = 16712190,
  `spell_desc_enus` = 'You see the world as WoW Forever made it.',
  `spell_desc_flags` = 16712190,
  `spell_tooltip_enus` = 'You see the world as WoW Forever made it.',
  `spell_tooltip_flags` = 16712190,
  `proc_chance` = 101,
  `equipped_item_class` = -1,
  `damage_class` = 0,
  `effect_1` = 6,
  `effect_apply_aura_name_1` = 261,
  `effect_misc_value_a_1` = 268435457,
  `effect_implicit_target_a_1` = 1;

-- The Forever Mirror's spell (item 1739000): a 2 s cast that turns the Forever World aura on or off (WHE's
-- src/magic_mirror.cpp does the toggling on its dummy effect). Hearthstone's cast visual, not in combat.
DELETE FROM `spell` WHERE `id` = 14999021;
INSERT INTO `spell` SET
  `id` = 14999021,
  `attributes` = 268435456,
  `interrupt_flags` = 15,
  `cast_time_index` = 5,
  `duration_index` = 0,
  `range_index` = 1,
  `spell_visual_1` = 220,
  `spell_icon_id` = 1739000,
  `school_mask` = 1,
  `spell_name_enus` = 'Forever Mirror',
  `spell_name_flags` = 16712190,
  `spell_desc_enus` = 'Step between Azeroth and the world WoW Forever made.',
  `spell_desc_flags` = 16712190,
  `spell_tooltip_flags` = 16712190,
  `proc_chance` = 101,
  `equipped_item_class` = -1,
  `damage_class` = 0,
  `effect_1` = 3,
  `effect_implicit_target_a_1` = 1;
