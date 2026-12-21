-- F-174 talent specs: the spells that switch to talent specializations 3-8. Clones of 63644 "Activate Secondary Spec"
-- (same 5 s cast, visual and icon); only the spec number in effect 1 (SPELL_EFFECT_TALENT_SPEC_SELECT, value = spec)
-- and the texts differ. The core teaches them in Player::UpdateSpecCount, and the client's SetActiveTalentGroup casts
-- them (s_activateTalentGroupSpells), so the ids are fixed: 14999418 + spec - 3.
-- Every locale gets the English text: the clone would otherwise say "secondary" in F-001's translations.

DROP TEMPORARY TABLE IF EXISTS `_f174_spec_spell`;
-- Spec 3
CREATE TEMPORARY TABLE `_f174_spec_spell` AS SELECT * FROM `spell` WHERE `id` = 63644;
UPDATE `_f174_spec_spell` SET
    `id` = 14999418,
    `effect_base_points_1` = `effect_base_points_1` + 1,
    `spell_name_enus` = 'Activate Third Spec',
    `spell_desc_enus` = 'Switch to your third talent specialization.',
    `spell_tooltip_enus` = 'Switch to your third talent specialization.',
    `spell_name_kokr` = 'Activate Third Spec',
    `spell_desc_kokr` = 'Switch to your third talent specialization.',
    `spell_tooltip_kokr` = 'Switch to your third talent specialization.',
    `spell_name_frfr` = 'Activate Third Spec',
    `spell_desc_frfr` = 'Switch to your third talent specialization.',
    `spell_tooltip_frfr` = 'Switch to your third talent specialization.',
    `spell_name_dede` = 'Activate Third Spec',
    `spell_desc_dede` = 'Switch to your third talent specialization.',
    `spell_tooltip_dede` = 'Switch to your third talent specialization.',
    `spell_name_zhcn` = 'Activate Third Spec',
    `spell_desc_zhcn` = 'Switch to your third talent specialization.',
    `spell_tooltip_zhcn` = 'Switch to your third talent specialization.',
    `spell_name_zhtw` = 'Activate Third Spec',
    `spell_desc_zhtw` = 'Switch to your third talent specialization.',
    `spell_tooltip_zhtw` = 'Switch to your third talent specialization.',
    `spell_name_eses` = 'Activate Third Spec',
    `spell_desc_eses` = 'Switch to your third talent specialization.',
    `spell_tooltip_eses` = 'Switch to your third talent specialization.',
    `spell_name_esmx` = 'Activate Third Spec',
    `spell_desc_esmx` = 'Switch to your third talent specialization.',
    `spell_tooltip_esmx` = 'Switch to your third talent specialization.',
    `spell_name_ruru` = 'Activate Third Spec',
    `spell_desc_ruru` = 'Switch to your third talent specialization.',
    `spell_tooltip_ruru` = 'Switch to your third talent specialization.';
DELETE FROM `spell` WHERE `id` = 14999418;
INSERT INTO `spell` SELECT * FROM `_f174_spec_spell`;
DROP TEMPORARY TABLE `_f174_spec_spell`;

-- Spec 4
CREATE TEMPORARY TABLE `_f174_spec_spell` AS SELECT * FROM `spell` WHERE `id` = 63644;
UPDATE `_f174_spec_spell` SET
    `id` = 14999419,
    `effect_base_points_1` = `effect_base_points_1` + 2,
    `spell_name_enus` = 'Activate Fourth Spec',
    `spell_desc_enus` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_enus` = 'Switch to your fourth talent specialization.',
    `spell_name_kokr` = 'Activate Fourth Spec',
    `spell_desc_kokr` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_kokr` = 'Switch to your fourth talent specialization.',
    `spell_name_frfr` = 'Activate Fourth Spec',
    `spell_desc_frfr` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_frfr` = 'Switch to your fourth talent specialization.',
    `spell_name_dede` = 'Activate Fourth Spec',
    `spell_desc_dede` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_dede` = 'Switch to your fourth talent specialization.',
    `spell_name_zhcn` = 'Activate Fourth Spec',
    `spell_desc_zhcn` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_zhcn` = 'Switch to your fourth talent specialization.',
    `spell_name_zhtw` = 'Activate Fourth Spec',
    `spell_desc_zhtw` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_zhtw` = 'Switch to your fourth talent specialization.',
    `spell_name_eses` = 'Activate Fourth Spec',
    `spell_desc_eses` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_eses` = 'Switch to your fourth talent specialization.',
    `spell_name_esmx` = 'Activate Fourth Spec',
    `spell_desc_esmx` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_esmx` = 'Switch to your fourth talent specialization.',
    `spell_name_ruru` = 'Activate Fourth Spec',
    `spell_desc_ruru` = 'Switch to your fourth talent specialization.',
    `spell_tooltip_ruru` = 'Switch to your fourth talent specialization.';
DELETE FROM `spell` WHERE `id` = 14999419;
INSERT INTO `spell` SELECT * FROM `_f174_spec_spell`;
DROP TEMPORARY TABLE `_f174_spec_spell`;

-- Spec 5
CREATE TEMPORARY TABLE `_f174_spec_spell` AS SELECT * FROM `spell` WHERE `id` = 63644;
UPDATE `_f174_spec_spell` SET
    `id` = 14999420,
    `effect_base_points_1` = `effect_base_points_1` + 3,
    `spell_name_enus` = 'Activate Fifth Spec',
    `spell_desc_enus` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_enus` = 'Switch to your fifth talent specialization.',
    `spell_name_kokr` = 'Activate Fifth Spec',
    `spell_desc_kokr` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_kokr` = 'Switch to your fifth talent specialization.',
    `spell_name_frfr` = 'Activate Fifth Spec',
    `spell_desc_frfr` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_frfr` = 'Switch to your fifth talent specialization.',
    `spell_name_dede` = 'Activate Fifth Spec',
    `spell_desc_dede` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_dede` = 'Switch to your fifth talent specialization.',
    `spell_name_zhcn` = 'Activate Fifth Spec',
    `spell_desc_zhcn` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_zhcn` = 'Switch to your fifth talent specialization.',
    `spell_name_zhtw` = 'Activate Fifth Spec',
    `spell_desc_zhtw` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_zhtw` = 'Switch to your fifth talent specialization.',
    `spell_name_eses` = 'Activate Fifth Spec',
    `spell_desc_eses` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_eses` = 'Switch to your fifth talent specialization.',
    `spell_name_esmx` = 'Activate Fifth Spec',
    `spell_desc_esmx` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_esmx` = 'Switch to your fifth talent specialization.',
    `spell_name_ruru` = 'Activate Fifth Spec',
    `spell_desc_ruru` = 'Switch to your fifth talent specialization.',
    `spell_tooltip_ruru` = 'Switch to your fifth talent specialization.';
DELETE FROM `spell` WHERE `id` = 14999420;
INSERT INTO `spell` SELECT * FROM `_f174_spec_spell`;
DROP TEMPORARY TABLE `_f174_spec_spell`;

-- Spec 6
CREATE TEMPORARY TABLE `_f174_spec_spell` AS SELECT * FROM `spell` WHERE `id` = 63644;
UPDATE `_f174_spec_spell` SET
    `id` = 14999421,
    `effect_base_points_1` = `effect_base_points_1` + 4,
    `spell_name_enus` = 'Activate Sixth Spec',
    `spell_desc_enus` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_enus` = 'Switch to your sixth talent specialization.',
    `spell_name_kokr` = 'Activate Sixth Spec',
    `spell_desc_kokr` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_kokr` = 'Switch to your sixth talent specialization.',
    `spell_name_frfr` = 'Activate Sixth Spec',
    `spell_desc_frfr` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_frfr` = 'Switch to your sixth talent specialization.',
    `spell_name_dede` = 'Activate Sixth Spec',
    `spell_desc_dede` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_dede` = 'Switch to your sixth talent specialization.',
    `spell_name_zhcn` = 'Activate Sixth Spec',
    `spell_desc_zhcn` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_zhcn` = 'Switch to your sixth talent specialization.',
    `spell_name_zhtw` = 'Activate Sixth Spec',
    `spell_desc_zhtw` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_zhtw` = 'Switch to your sixth talent specialization.',
    `spell_name_eses` = 'Activate Sixth Spec',
    `spell_desc_eses` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_eses` = 'Switch to your sixth talent specialization.',
    `spell_name_esmx` = 'Activate Sixth Spec',
    `spell_desc_esmx` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_esmx` = 'Switch to your sixth talent specialization.',
    `spell_name_ruru` = 'Activate Sixth Spec',
    `spell_desc_ruru` = 'Switch to your sixth talent specialization.',
    `spell_tooltip_ruru` = 'Switch to your sixth talent specialization.';
DELETE FROM `spell` WHERE `id` = 14999421;
INSERT INTO `spell` SELECT * FROM `_f174_spec_spell`;
DROP TEMPORARY TABLE `_f174_spec_spell`;

-- Spec 7
CREATE TEMPORARY TABLE `_f174_spec_spell` AS SELECT * FROM `spell` WHERE `id` = 63644;
UPDATE `_f174_spec_spell` SET
    `id` = 14999422,
    `effect_base_points_1` = `effect_base_points_1` + 5,
    `spell_name_enus` = 'Activate Seventh Spec',
    `spell_desc_enus` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_enus` = 'Switch to your seventh talent specialization.',
    `spell_name_kokr` = 'Activate Seventh Spec',
    `spell_desc_kokr` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_kokr` = 'Switch to your seventh talent specialization.',
    `spell_name_frfr` = 'Activate Seventh Spec',
    `spell_desc_frfr` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_frfr` = 'Switch to your seventh talent specialization.',
    `spell_name_dede` = 'Activate Seventh Spec',
    `spell_desc_dede` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_dede` = 'Switch to your seventh talent specialization.',
    `spell_name_zhcn` = 'Activate Seventh Spec',
    `spell_desc_zhcn` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_zhcn` = 'Switch to your seventh talent specialization.',
    `spell_name_zhtw` = 'Activate Seventh Spec',
    `spell_desc_zhtw` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_zhtw` = 'Switch to your seventh talent specialization.',
    `spell_name_eses` = 'Activate Seventh Spec',
    `spell_desc_eses` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_eses` = 'Switch to your seventh talent specialization.',
    `spell_name_esmx` = 'Activate Seventh Spec',
    `spell_desc_esmx` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_esmx` = 'Switch to your seventh talent specialization.',
    `spell_name_ruru` = 'Activate Seventh Spec',
    `spell_desc_ruru` = 'Switch to your seventh talent specialization.',
    `spell_tooltip_ruru` = 'Switch to your seventh talent specialization.';
DELETE FROM `spell` WHERE `id` = 14999422;
INSERT INTO `spell` SELECT * FROM `_f174_spec_spell`;
DROP TEMPORARY TABLE `_f174_spec_spell`;

-- Spec 8
CREATE TEMPORARY TABLE `_f174_spec_spell` AS SELECT * FROM `spell` WHERE `id` = 63644;
UPDATE `_f174_spec_spell` SET
    `id` = 14999423,
    `effect_base_points_1` = `effect_base_points_1` + 6,
    `spell_name_enus` = 'Activate Eighth Spec',
    `spell_desc_enus` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_enus` = 'Switch to your eighth talent specialization.',
    `spell_name_kokr` = 'Activate Eighth Spec',
    `spell_desc_kokr` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_kokr` = 'Switch to your eighth talent specialization.',
    `spell_name_frfr` = 'Activate Eighth Spec',
    `spell_desc_frfr` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_frfr` = 'Switch to your eighth talent specialization.',
    `spell_name_dede` = 'Activate Eighth Spec',
    `spell_desc_dede` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_dede` = 'Switch to your eighth talent specialization.',
    `spell_name_zhcn` = 'Activate Eighth Spec',
    `spell_desc_zhcn` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_zhcn` = 'Switch to your eighth talent specialization.',
    `spell_name_zhtw` = 'Activate Eighth Spec',
    `spell_desc_zhtw` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_zhtw` = 'Switch to your eighth talent specialization.',
    `spell_name_eses` = 'Activate Eighth Spec',
    `spell_desc_eses` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_eses` = 'Switch to your eighth talent specialization.',
    `spell_name_esmx` = 'Activate Eighth Spec',
    `spell_desc_esmx` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_esmx` = 'Switch to your eighth talent specialization.',
    `spell_name_ruru` = 'Activate Eighth Spec',
    `spell_desc_ruru` = 'Switch to your eighth talent specialization.',
    `spell_tooltip_ruru` = 'Switch to your eighth talent specialization.';
DELETE FROM `spell` WHERE `id` = 14999423;
INSERT INTO `spell` SELECT * FROM `_f174_spec_spell`;
DROP TEMPORARY TABLE `_f174_spec_spell`;
