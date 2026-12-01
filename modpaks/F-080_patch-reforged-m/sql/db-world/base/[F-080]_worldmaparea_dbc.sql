-- AzerothCore adds WorldMapArea 1000 and 1001 (The Veiled Sea, The North Sea) in `worldmaparea_dbc`, which the server
-- loads over WorldMapArea.dbc. This modpak's dbc/ defines its own 1001, so drop AC's row to keep server and client equal.
DELETE FROM `worldmaparea_dbc` WHERE `ID` = 1001;
