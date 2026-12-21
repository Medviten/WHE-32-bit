-- Allow mounts in every dungeon and raid. The core refuses mount spells on maps whose
-- instance_template row has allowMount = 0 (SPELL_FAILED_NO_MOUNTS_ALLOWED); the client's own
-- indoors check still applies, so mounting works only where the area counts as outdoors.
UPDATE `instance_template` SET `allowMount` = 1;
