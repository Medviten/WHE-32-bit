-- Race ID
SET @Broken                          := @NextRace := @NextRace +1;
SET @BrokenMask                       = 1 << (@Broken - 1);
SET @BrokenHelmetMask                 = 1 << @Broken;

-- Important variable updates (Alliance vs. Horde)
SET @AllianceMask                     = @AllianceMask    | @BrokenMask;
SET @BarrensBros                      = @HordeMask    & ~@UndercityMask; -- important if Horde
SET @PlayableRaceMask                 = @AllianceMask    | @HordeMask;
SET @CrossbowHunters                  = @CrossbowHunters | @BrokenMask;
SET @BrokenLanguage                   = 7; -- 7 for Alliance, 1 for Horde (ChrRaces.dbc)
SET @BrokenAlliance                   = 0; -- 0 for Alliance, 1 for Horde (ChrRaces.dbc)
SET @BrokenKnowThyEnemy               = @KnowThyEnemyAlliance;

-- Miscellaneous
SET @BrokenExplorationSound           = @DraeneiExplorationSound;
SET @BrokenCinematicSequence          = @DraeneiCinematicSequence;
SET @BrokenBlood                      = 1;
SET @BrokenMaleModelPath              = 'Character\\BrokenPC\\Male\\BrokenPCMale.M2';
SET @BrokenFemaleModelPath            = 'Character\\BrokenPC\\Female\\BrokenPCFemale.M2';
SET @BrokenMaleFootprint              = @FootprintHoof;
SET @BrokenFemaleFootprint            = @FootprintHoof;

-- Strings
SET @BrokenClientPrefix               = 'Br';
SET @BrokenClientString               = 'Broken';
SET @BrokenFacialHairCustomization1   = 'NORMAL';
SET @BrokenFacialHairCustomization2   = 'HORNS';
SET @BrokenHairCustomization          = 'NORMAL';

-- Localization Strings
SET @BrokenenUS                       = 'Broken';
SET @BrokenkoKR                       = '뒤틀린 드레나이';
SET @BrokenfrFR                       = 'Roué';
SET @BrokendeDE                       = 'Zerschlagener';
SET @BrokenzhCN                       = '破碎者';
SET @BrokenzhTW                       = '破碎者';
SET @BrokenesES                       = 'Tábido';
SET @BrokenesMX                       = 'Tábido';
SET @BrokenruRU                       = 'Падший';
SET @BrokenjaJP                       = '';
SET @BrokenptPT                       = '';
SET @BrokenitIT                       = '';
SET @BrokenUnk1                       = '';
SET @BrokenUnk2                       = '';
SET @BrokenUnk3                       = '';
SET @BrokenUnk4                       = '';

SET @BrokenFemaleenUS                 = '';
SET @BrokenFemalekoKR                 = '';
SET @BrokenFemalefrFR                 = 'Rouée';
SET @BrokenFemaledeDE                 = '';
SET @BrokenFemalezhCN                 = '';
SET @BrokenFemalezhTW                 = '';
SET @BrokenFemaleesES                 = 'Tábida';
SET @BrokenFemaleesMX                 = 'Tábida';
SET @BrokenFemaleruRU                 = 'Падшая';
SET @BrokenFemalejaJP                 = '';
SET @BrokenFemaleptPT                 = '';
SET @BrokenFemaleitIT                 = '';
SET @BrokenFemaleUnk1                 = '';
SET @BrokenFemaleUnk2                 = '';
SET @BrokenFemaleUnk3                 = '';
SET @BrokenFemaleUnk4                 = '';

SET @BrokenMaleenUS                   = '';
SET @BrokenMalekoKR                   = '';
SET @BrokenMalefrFR                   = 'Roué';
SET @BrokenMaledeDE                   = 'Zerschlagener';
SET @BrokenMalezhCN                   = '';
SET @BrokenMalezhTW                   = '';
SET @BrokenMaleesES                   = 'Tábido';
SET @BrokenMaleesMX                   = 'Tábido';
SET @BrokenMaleruRU                   = 'Падший';
SET @BrokenMalejaJP                   = '';
SET @BrokenMaleptPT                   = '';
SET @BrokenMaleitIT                   = '';
SET @BrokenMaleUnk1                   = '';
SET @BrokenMaleUnk2                   = '';
SET @BrokenMaleUnk3                   = '';
SET @BrokenMaleUnk4                   = '';

SET @BrokenRacialNameenUS             = 'Racial - Broken';
SET @BrokenRacialNamekoKR             = '';
SET @BrokenRacialNamefrFR             = '';
SET @BrokenRacialNamedeDE             = '';
SET @BrokenRacialNamezhCN             = '';
SET @BrokenRacialNamezhTW             = '';
SET @BrokenRacialNameesES             = '';
SET @BrokenRacialNameesMX             = '';
SET @BrokenRacialNameruRU             = '';
SET @BrokenRacialNamejaJP             = '';
SET @BrokenRacialNameptPT             = '';
SET @BrokenRacialNameitIT             = '';
SET @BrokenRacialNameUnk1             = '';
SET @BrokenRacialNameUnk2             = '';
SET @BrokenRacialNameUnk3             = '';
SET @BrokenRacialNameUnk4             = '';

SET @BrokenPlayerenUS                 = '"PLAYER", " Broken"';
SET @BrokenPlayerkoKR                 = '';
SET @BrokenPlayerfrFR                 = '';
SET @BrokenPlayerdeDE                 = '';
SET @BrokenPlayerzhCN                 = '';
SET @BrokenPlayerzhTW                 = '';
SET @BrokenPlayeresES                 = '';
SET @BrokenPlayeresMX                 = '';
SET @BrokenPlayerruRU                 = '';
SET @BrokenPlayerjaJP                 = '';
SET @BrokenPlayerptPT                 = '';
SET @BrokenPlayeritIT                 = '';
SET @BrokenPlayerUnk1                 = '';
SET @BrokenPlayerUnk2                 = '';
SET @BrokenPlayerUnk3                 = '';
SET @BrokenPlayerUnk4                 = '';

SET @BrokenFactionNameenUS            = 'Broken of the Alliance';
SET @BrokenFactionNamekoKR            = '';
SET @BrokenFactionNamefrFR            = '';
SET @BrokenFactionNamedeDE            = '';
SET @BrokenFactionNamezhCN            = '';
SET @BrokenFactionNamezhTW            = '';
SET @BrokenFactionNameesES            = '';
SET @BrokenFactionNameesMX            = '';
SET @BrokenFactionNameruRU            = '';
SET @BrokenFactionNamejaJP            = '';
SET @BrokenFactionNameptPT            = '';
SET @BrokenFactionNameitIT            = '';
SET @BrokenFactionNameUnk1            = '';
SET @BrokenFactionNameUnk2            = '';
SET @BrokenFactionNameUnk3            = '';
SET @BrokenFactionNameUnk4            = '';

SET @BrokenFactionDescriptionenUS     = 'Broken who have joined the Alliance cause.';
SET @BrokenFactionDescriptionkoKR     = '';
SET @BrokenFactionDescriptionfrFR     = '';
SET @BrokenFactionDescriptiondeDE     = '';
SET @BrokenFactionDescriptionzhCN     = '';
SET @BrokenFactionDescriptionzhTW     = '';
SET @BrokenFactionDescriptionesES     = '';
SET @BrokenFactionDescriptionesMX     = '';
SET @BrokenFactionDescriptionruRU     = '';
SET @BrokenFactionDescriptionjaJP     = '';
SET @BrokenFactionDescriptionptPT     = '';
SET @BrokenFactionDescriptionitIT     = '';
SET @BrokenFactionDescriptionUnk1     = '';
SET @BrokenFactionDescriptionUnk2     = '';
SET @BrokenFactionDescriptionUnk3     = '';
SET @BrokenFactionDescriptionUnk4     = '';

SET @BrokenAchievementenUS            = 'Realm First! Level 80 Broken';
SET @BrokenAchievementkoKR            = '';
SET @BrokenAchievementfrFR            = '';
SET @BrokenAchievementdeDE            = '';
SET @BrokenAchievementzhCN            = '';
SET @BrokenAchievementzhTW            = '';
SET @BrokenAchievementesES            = '';
SET @BrokenAchievementesMX            = '';
SET @BrokenAchievementruRU            = '';
SET @BrokenAchievementjaJP            = '';
SET @BrokenAchievementptPT            = '';
SET @BrokenAchievementitIT            = '';
SET @BrokenAchievementUnk1            = '';
SET @BrokenAchievementUnk2            = '';
SET @BrokenAchievementUnk3            = '';
SET @BrokenAchievementUnk4            = '';

SET @BrokenAchievementDescriptionenUS = 'First Broken on the realm to achieve level 80.';
SET @BrokenAchievementDescriptionkoKR = '';
SET @BrokenAchievementDescriptionfrFR = '';
SET @BrokenAchievementDescriptiondeDE = '';
SET @BrokenAchievementDescriptionzhCN = '';
SET @BrokenAchievementDescriptionzhTW = '';
SET @BrokenAchievementDescriptionesES = '';
SET @BrokenAchievementDescriptionesMX = '';
SET @BrokenAchievementDescriptionruRU = '';
SET @BrokenAchievementDescriptionjaJP = '';
SET @BrokenAchievementDescriptionptPT = '';
SET @BrokenAchievementDescriptionitIT = '';
SET @BrokenAchievementDescriptionUnk1 = '';
SET @BrokenAchievementDescriptionUnk2 = '';
SET @BrokenAchievementDescriptionUnk3 = '';
SET @BrokenAchievementDescriptionUnk4 = '';
