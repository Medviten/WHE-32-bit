-- [F-172] demon-hunter: charbaseinfo: the elf races can be Demon Hunters; with F-002_mod-arac, every race
-- (keep after the race modpaks and F-002)

DELETE FROM `charbaseinfo` WHERE `class` = @DemonHunter;

-- F-002 lets every race be every class. A Human Druid only exists with it.
SET @DemonHunterAnyRace = EXISTS (SELECT 1 FROM `charbaseinfo` WHERE `race` = @Human AND `class` = @Druid);

INSERT INTO `charbaseinfo` (`race`, `class`)
SELECT DISTINCT `race`, @DemonHunter FROM `charbaseinfo`
WHERE @DemonHunterAnyRace OR `race` IN (@NightElf, @BloodElf, @Nightborne, @VoidElf, @HighElf, @FelElf, @Darkfallen,
                                         @IllidariBloodElf, @IllidariNightElf, @EluneChosen);
