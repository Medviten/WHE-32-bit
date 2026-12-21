-- [F-015]_mod-instamount: areatable

-- Flying mounts in dungeons and raids: flag every area of a dungeon or raid map as flyable (0x400, the flag the
-- client and core check for flying, AREA_FLAG_OUTLAND in AreaTable.dbc). Dungeon WMOs map their entrances on the
-- continents to the dungeon's area too (Gnomeregan's to 721), so this also covers the way in. Battlegrounds and arenas
-- stay as they are. Areas that modpaks after this one add to dungeon maps are not covered.
UPDATE `areatable` a JOIN `map` m ON m.`id` = a.`map_id` SET a.`flags` = a.`flags` | 0x400 WHERE m.`instance_type` IN (1, 2);
