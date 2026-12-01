-- AzerothCore's `spell_dbc` has its own server-only spells under two ids this modpak defines in dbc/ (Arcane Brilliance
-- 79058, the Hobart's mook disguise 70467). The server loads `spell_dbc` over Spell.dbc, so it would use AC's spells
-- while the client shows ours. Nothing else in AC uses these ids.
DELETE FROM `spell_dbc` WHERE `ID` IN (70467, 79058);
