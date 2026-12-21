-- The server reads area triggers from the world table `areatrigger`, not from AreaTrigger.dbc (AzerothCore ships stock's
-- rows there). Modpaks add theirs to the DBC only (dbc/ SQL), so the server knew none of them: quests' exploration
-- objectives, teleports and SmartAI triggers on the ported maps never fired. Copy the built DBC's rows over, so the
-- DBC stays the one source. REPLACE, so rows a later modpak writes here still win. Stock's DBC also has triggers of
-- maps it lacks (AzerothCore leaves those out): skipped, and removed if an earlier build copied them.
DELETE FROM `areatrigger` WHERE `map` NOT IN (SELECT `id` FROM `dbc_db`.`map`);
REPLACE INTO `areatrigger` (`entry`, `map`, `x`, `y`, `z`, `radius`, `length`, `width`, `height`, `orientation`)
SELECT `id`, `map_id`, `x`, `y`, `z`, `radius`, `box_length`, `box_width`, `box_height`, `box_yaw` FROM `dbc_db`.`areatrigger`
WHERE `map_id` IN (SELECT `id` FROM `dbc_db`.`map`);
