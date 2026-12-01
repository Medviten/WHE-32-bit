-- AzerothCore's world database ships every stock row of these game tables in `*_dbc` tables, which the server loads
-- over the DBC files. That hid the vanilla regen values (dbc/[F-076]_vanilla_regen_values.sql) from the server. The rows
-- are stock values (rounded), so emptying the tables changes nothing else.
DELETE FROM `gtoctregenhp_dbc`;
DELETE FROM `gtregenhpperspt_dbc`;
DELETE FROM `gtregenmpperspt_dbc`;
