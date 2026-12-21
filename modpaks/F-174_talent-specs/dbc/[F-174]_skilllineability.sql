-- F-174 talent specs: spellbook rows for the spec 3-8 switch spells, cloned from 63644's (@ActivateSecondarySpec), so
-- they sit in the same spellbook tab with the same race and class masks (F-026 has widened those to every playable
-- race, so keep this modpak after F-026). New ids follow the highest one in the table.

DELETE FROM `skilllineability` WHERE `spell_id` BETWEEN 14999418 AND 14999423;
SET @F174Base = (SELECT MAX(`id`) FROM `skilllineability`);

DROP TEMPORARY TABLE IF EXISTS `_f174_spec_sla`;
CREATE TEMPORARY TABLE `_f174_spec_sla` AS SELECT * FROM `skilllineability` WHERE `id` = @ActivateSecondarySpec;
DROP TEMPORARY TABLE IF EXISTS `_f174_spec_n`;
CREATE TEMPORARY TABLE `_f174_spec_n` (`n` INT);
INSERT INTO `_f174_spec_n` VALUES (1), (2), (3), (4), (5), (6);
DROP TEMPORARY TABLE IF EXISTS `_f174_spec_rows`;
CREATE TEMPORARY TABLE `_f174_spec_rows` AS SELECT `s`.*, `n`.`n` AS `_n` FROM `_f174_spec_sla` `s` CROSS JOIN `_f174_spec_n` `n`;
UPDATE `_f174_spec_rows` SET `id` = @F174Base + `_n`, `spell_id` = 14999417 + `_n`;
ALTER TABLE `_f174_spec_rows` DROP COLUMN `_n`;
INSERT INTO `skilllineability` SELECT * FROM `_f174_spec_rows`;

DROP TEMPORARY TABLE `_f174_spec_rows`;
DROP TEMPORARY TABLE `_f174_spec_n`;
DROP TEMPORARY TABLE `_f174_spec_sla`;