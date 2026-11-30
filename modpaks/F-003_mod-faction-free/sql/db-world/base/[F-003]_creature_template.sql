-- Quest targets whose Alliance or Horde faction template Faction Free makes friendly to every player, so nobody could
-- attack them. Faction 14 (Monster) keeps them hostile to everyone. Entries from modpaks that are off do not exist,
-- so their updates do nothing.

-- F-013, the Lost Isles: SI:7 Assassins (Stormwind, template 123) for "Infrared = Infradead" (14238)
UPDATE `creature_template` SET `faction` = 14 WHERE `entry` = 36092;
