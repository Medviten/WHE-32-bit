-- AzerothCore cannot read the game tables from the DBC files (it expects an ID column the files lack, except in
-- gtOCTClassCombatRatingScalar) and loads them from the world database's `*_dbc` tables instead, so the gt changes in
-- dbc/ reach the server only through those tables. Copy every row from the built DBC database: the server then has
-- exactly what the client has. `auto_id` counts rows from 1, AC's `ID` from 0.
REPLACE INTO `gtoctregenhp_dbc` (`ID`, `Data`) SELECT `auto_id` - 1, `data` FROM `dbc_db`.`gtoctregenhp`;
REPLACE INTO `gtregenhpperspt_dbc` (`ID`, `Data`) SELECT `auto_id` - 1, `data` FROM `dbc_db`.`gtregenhpperspt`;
REPLACE INTO `gtregenmpperspt_dbc` (`ID`, `Data`) SELECT `auto_id` - 1, `data` FROM `dbc_db`.`gtregenmpperspt`;
