-- Flying in Dalaran (Northrend): clear the no-fly flag (0x20000000) and set the flyable one (0x400) on the city and its
-- subzones. The core applies "Restricted Flight Area" (58600), which dismounts flyers, only where the no-fly flag is set.
UPDATE `areatable` SET `flags` = (`flags` | 0x400) & ~0x20000000
WHERE `id` IN (4395, 4560, 4567, 4568, 4570, 4598, 4613, 4614, 4616, 4618, 4619, 4620, 4637, 4739, 4740);
