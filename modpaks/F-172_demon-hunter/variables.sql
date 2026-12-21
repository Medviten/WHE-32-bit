-- F-172_demon-hunter
SET @DemonHunter                                               =     12; -- retail's class id (CLASS_DEMON_HUNTER in the core patch)
SET @DemonHunterMask                                           =   2048; -- 1 << (@DemonHunter - 1)
SET @DemonHunterTrainerID                                      = 190140; -- `trainer` row of the Demon Hunter trainers
SET @DemonHunterGUID                                           = 17200000; -- creature spawns from @DemonHunterGUID + 1
-- Where every new Demon Hunter starts: Shattrath's Terrace of Light, by Khadgar (neutral, with portals to the capitals)
SET @DemonHunterStartMap                                       =    530;
SET @DemonHunterStartZone                                      =   3703; -- Shattrath City
SET @DemonHunterStartX                                         = -1857.9;
SET @DemonHunterStartY                                         =  5417.0;
SET @DemonHunterStartZ                                         =   -10.2;
SET @DemonHunterStartO                                         =    2.15;
