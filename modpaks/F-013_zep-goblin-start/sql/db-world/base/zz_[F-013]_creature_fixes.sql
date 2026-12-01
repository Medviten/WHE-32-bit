-- Zeppelin's Cataclysm creature rows the server corrects itself on every start (and logs each): family 51
-- (Cataclysm's monkeys: the Bomb-Throwing Monkeys, ...) isn't a 3.3.5a family.
UPDATE `creature_template` SET `family` = 0 WHERE `entry` IN (34699, 35812, 36383) AND `family` = 51;
