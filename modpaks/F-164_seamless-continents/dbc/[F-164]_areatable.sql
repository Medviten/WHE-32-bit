-- The two Outland seas that Open Azeroth's Eversong and Azuremyst bring to the old continents, The North Sea (3455)
-- and The Veiled Sea (3479), cover the sea maps' tiles too (3479 on over 1,700 grids). Neither is flyable (0x400), so
-- a flying mount is refused there; the core's own no-fly flag on 3479 (SpellInfoCorrections) yields to this one.
UPDATE `areatable` SET `flags` = `flags` | 0x400 WHERE `id` IN (3455, 3479);
