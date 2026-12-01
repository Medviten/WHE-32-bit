-- Cataclysm aura types that WotLK doesn't have. The server asserts on startup ("TOTAL_AURAS must be at least 318") when
-- Spell.dbc holds one; AC's own spell_dbc row used to cover 79058 until F-013 deleted it.

-- 79058 Arcane Brilliance (Lost Isles NPC buff): aura 317, Cata's spell power %, becomes 79 (damage done %) for every
-- magic school (126). Still 6%.
UPDATE `spell` SET `effect_apply_aura_name_2` = 79, `effect_misc_value_a_2` = 126 WHERE `id` = 79058;
