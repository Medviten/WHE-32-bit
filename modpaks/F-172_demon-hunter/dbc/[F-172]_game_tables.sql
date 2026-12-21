-- [F-172] demon-hunter: the game tables end at class 11, and both the client and the core read class 12's rows. They
-- get the Rogue's values, as the core patch's GetStatTemplateClass gives a Demon Hunter the Rogue's dodge and parry.
-- Rows are 100 per class (32 per class for the rating scalars, one per class for the crit bases), in id order, so
-- class 12's go right after class 11's; `auto_id` and `id` start at 1.

DELETE FROM `gtchancetomeleecrit` WHERE `auto_id` BETWEEN 1101 AND 1200;
INSERT INTO `gtchancetomeleecrit` (`auto_id`, `data`) SELECT `auto_id` + 800, `data` FROM `gtchancetomeleecrit` WHERE `auto_id` BETWEEN 301 AND 400;
DELETE FROM `gtchancetospellcrit` WHERE `auto_id` BETWEEN 1101 AND 1200;
INSERT INTO `gtchancetospellcrit` (`auto_id`, `data`) SELECT `auto_id` + 800, `data` FROM `gtchancetospellcrit` WHERE `auto_id` BETWEEN 301 AND 400;
DELETE FROM `gtoctregenhp` WHERE `auto_id` BETWEEN 1101 AND 1200;
INSERT INTO `gtoctregenhp` (`auto_id`, `data`) SELECT `auto_id` + 800, `data` FROM `gtoctregenhp` WHERE `auto_id` BETWEEN 301 AND 400;
DELETE FROM `gtoctregenmp` WHERE `auto_id` BETWEEN 1101 AND 1200;
INSERT INTO `gtoctregenmp` (`auto_id`, `data`) SELECT `auto_id` + 800, `data` FROM `gtoctregenmp` WHERE `auto_id` BETWEEN 301 AND 400;
DELETE FROM `gtregenhpperspt` WHERE `auto_id` BETWEEN 1101 AND 1200;
INSERT INTO `gtregenhpperspt` (`auto_id`, `data`) SELECT `auto_id` + 800, `data` FROM `gtregenhpperspt` WHERE `auto_id` BETWEEN 301 AND 400;
DELETE FROM `gtregenmpperspt` WHERE `auto_id` BETWEEN 1101 AND 1200;
INSERT INTO `gtregenmpperspt` (`auto_id`, `data`) SELECT `auto_id` + 800, `data` FROM `gtregenmpperspt` WHERE `auto_id` BETWEEN 301 AND 400;

DELETE FROM `gtchancetomeleecritbase` WHERE `auto_id` = 12;
INSERT INTO `gtchancetomeleecritbase` (`auto_id`, `data`) SELECT 12, `data` FROM `gtchancetomeleecritbase` WHERE `auto_id` = 4;
DELETE FROM `gtchancetospellcritbase` WHERE `auto_id` = 12;
INSERT INTO `gtchancetospellcritbase` (`auto_id`, `data`) SELECT 12, `data` FROM `gtchancetospellcritbase` WHERE `auto_id` = 4;

DELETE FROM `gtoctclasscombatratingscalar` WHERE `id` BETWEEN 353 AND 384;
INSERT INTO `gtoctclasscombatratingscalar` (`id`, `data`) SELECT `id` + 256, `data` FROM `gtoctclasscombatratingscalar` WHERE `id` BETWEEN 97 AND 128;
