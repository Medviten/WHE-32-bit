-- AzerothCore's world database ships every stock FactionTemplate row in `factiontemplate_dbc`, and the server loads
-- those over FactionTemplate.dbc. That hid this modpak's template changes from the server while the client had them:
-- NPCs showed friendly but still attacked (e.g. the Dalaran mages in Silverpine against Horde players). The rows are
-- stock values, the same as the DBC file's, so emptying the table changes nothing else.
DELETE FROM `factiontemplate_dbc`;
