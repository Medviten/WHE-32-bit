-- Let every player use .gps (position, map, zone and area ids), handy for reporting and debugging.
-- The core grants it through RBAC 505, which the player role already has, but the `command` table
-- row (security 1 = moderator) overrides the core permission when commands load.
UPDATE `command` SET `security` = 0 WHERE `name` = 'gps';
