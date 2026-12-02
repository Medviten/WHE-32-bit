-- I-394 Spawns Open Azeroth's terrain edits left unreachable: under ground it raised, floating where it lowered
-- the ground, or inside a doodad it added. Made by
-- python tools/races/oa_node_check.py war_nodes.tsv <patch-OA-maps folder> <squished client>/Data/patch-3.mpq OUT.sql
-- war_nodes.tsv: War's type-3 spawns on maps 0 and 1 (query in the tool's docstring), 2026-12-02.

-- Barrel of Milk (guid 35452, entry 3705) at -707.7 1585.5 17.3: 11.4 yd under OA ground (stock ground 17.3)
-- .go xyz -707.7 1585.5 28.9 0
UPDATE `gameobject` SET `position_z` = 28.894 WHERE `guid` = 35452;

-- Peacebloom (guid 201844, entry 1618) at -666.6 1533.5 7.7: 6.4 yd under OA ground (stock ground 7.7)
-- .go xyz -666.6 1533.5 14.2 0
UPDATE `gameobject` SET `position_z` = 14.165 WHERE `guid` = 201844;

-- Silverleaf (guid 201757, entry 1617) at -619.5 819.8 106.3: 2.0 yd above OA's lowered ground (stock ground 106.3)
-- .go xyz -619.5 819.8 104.4 0
UPDATE `gameobject` SET `position_z` = 104.394 WHERE `guid` = 201757;

-- Earthroot (guid 201850, entry 1619) at -606.6 899.7 108.9: 3.2 yd above OA's lowered ground (stock ground 108.9)
-- .go xyz -606.6 899.7 105.7 0
UPDATE `gameobject` SET `position_z` = 105.747 WHERE `guid` = 201850;

-- Copper Vein (guid 202051, entry 1731) at -643.3 789.9 128.1: 6.5 yd above OA's lowered ground (stock ground 128.1)
-- .go xyz -643.3 789.9 121.7 0
UPDATE `gameobject` SET `position_z` = 121.717 WHERE `guid` = 202051;

-- Tin Vein (guid 202081, entry 1732) at -596.8 896.7 99.9: 1.3 yd above OA's lowered ground (stock ground 99.9)
-- .go xyz -596.8 896.7 98.7 0
UPDATE `gameobject` SET `position_z` = 98.685 WHERE `guid` = 202081;

-- Silver Vein (guid 202124, entry 1733) at -596.8 896.7 99.9: 1.3 yd above OA's lowered ground (stock ground 99.9)
-- .go xyz -596.8 896.7 98.7 0
UPDATE `gameobject` SET `position_z` = 98.685 WHERE `guid` = 202124;

-- Firebloom (guid 205433, entry 2866) at -7096.7 -1266.5 269.4: 1.1 yd under OA ground (stock ground 269.4)
-- .go xyz -7096.7 -1266.5 270.6 0
UPDATE `gameobject` SET `position_z` = 270.601 WHERE `guid` = 205433;

-- Small Thorium Vein (guid 205465, entry 324) at -7040.1 -1185.1 255.3: 3.4 yd under OA ground (stock ground 255.3)
-- .go xyz -7040.1 -1185.1 258.8 0
UPDATE `gameobject` SET `position_z` = 258.823 WHERE `guid` = 205465;

-- Truesilver Deposit (guid 205481, entry 2047) at -7040.1 -1185.1 255.3: 3.4 yd under OA ground (stock ground 255.3)
-- .go xyz -7040.1 -1185.1 258.8 0
UPDATE `gameobject` SET `position_z` = 258.823 WHERE `guid` = 205481;

-- Dark Iron Deposit (guid 205497, entry 165658) at -7040.1 -1185.1 255.3: 3.4 yd under OA ground (stock ground 255.3)
-- .go xyz -7040.1 -1185.1 258.8 0
UPDATE `gameobject` SET `position_z` = 258.823 WHERE `guid` = 205497;

-- Mountain Silversage (guid 206125, entry 176586) at -7569.6 -1400.2 170.3: 30.5 yd under OA ground (stock ground 170.3)
-- .go xyz -7569.6 -1400.2 200.9 0
UPDATE `gameobject` SET `position_z` = 200.871 WHERE `guid` = 206125;

-- Copper Vein (guid 205392, entry 1731) at -5980.4 -2017.1 432.1: 3.5 yd under OA ground (stock ground 432.3)
-- .go xyz -5980.4 -2017.1 435.7 0
UPDATE `gameobject` SET `position_z` = 435.701 WHERE `guid` = 205392;

-- Small Thorium Vein (guid 206154, entry 324) at -8228.2 -2947.6 159.8: 9.5 yd above OA's lowered ground (stock ground 159.9)
-- .go xyz -8228.2 -2947.6 150.5 0
UPDATE `gameobject` SET `position_z` = 150.489 WHERE `guid` = 206154;

-- Truesilver Deposit (guid 206187, entry 2047) at -8228.2 -2947.6 159.8: 9.5 yd above OA's lowered ground (stock ground 159.9)
-- .go xyz -8228.2 -2947.6 150.5 0
UPDATE `gameobject` SET `position_z` = 150.489 WHERE `guid` = 206187;

-- Dark Iron Deposit (guid 206220, entry 165658) at -8228.2 -2947.6 159.8: 9.5 yd above OA's lowered ground (stock ground 159.9)
-- .go xyz -8228.2 -2947.6 150.5 0
UPDATE `gameobject` SET `position_z` = 150.489 WHERE `guid` = 206220;

-- Gromsblood (guid 208468, entry 142145) at -11496.0 -2852.5 5.0: 1.0 yd under OA ground (stock ground 5.0)
-- .go xyz -11496.0 -2852.5 6.1 0
UPDATE `gameobject` SET `position_z` = 6.096 WHERE `guid` = 208468;

-- Peacebloom (guid 204738, entry 1618) at -5000.1 -3667.1 308.4: 2.1 yd under OA ground (stock ground 308.4)
-- .go xyz -5000.1 -3667.1 310.6 0
UPDATE `gameobject` SET `position_z` = 310.600 WHERE `guid` = 204738;

-- Wild Steelbloom (guid 205681, entry 1623) at -7271.2 -3498.7 324.5: 20.6 yd under OA ground (stock ground 324.5)
-- .go xyz -7271.2 -3498.7 345.2 0
UPDATE `gameobject` SET `position_z` = 345.207 WHERE `guid` = 205681;

-- Tin Vein (guid 206966, entry 1732) at -9317.6 -3472.8 118.9: 1.7 yd under OA ground (stock ground 118.9)
-- .go xyz -9317.6 -3472.8 120.7 0
UPDATE `gameobject` SET `position_z` = 120.703 WHERE `guid` = 206966;

-- Silver Vein (guid 207018, entry 1733) at -9317.6 -3472.8 118.9: 1.7 yd under OA ground (stock ground 118.9)
-- .go xyz -9317.6 -3472.8 120.7 0
UPDATE `gameobject` SET `position_z` = 120.703 WHERE `guid` = 207018;

-- Goldthorn (guid 208300, entry 2046) at -9818.3 -3718.1 34.3: 13.2 yd under OA ground (stock ground 34.3)
-- .go xyz -9818.3 -3718.1 47.5 0
UPDATE `gameobject` SET `position_z` = 47.539 WHERE `guid` = 208300;

-- Mithril Deposit (guid 208542, entry 2040) at -11487.6 -3406.5 18.9: 11.4 yd above OA's lowered ground (stock ground 18.9)
-- .go xyz -11487.6 -3406.5 7.6 0
UPDATE `gameobject` SET `position_z` = 7.568 WHERE `guid` = 208542;

-- Gold Vein (guid 208561, entry 1734) at -11487.6 -3406.5 18.9: 11.4 yd above OA's lowered ground (stock ground 18.9)
-- .go xyz -11487.6 -3406.5 7.6 0
UPDATE `gameobject` SET `position_z` = 7.568 WHERE `guid` = 208561;

-- Truesilver Deposit (guid 208580, entry 2047) at -11487.6 -3406.5 18.9: 11.4 yd above OA's lowered ground (stock ground 18.9)
-- .go xyz -11487.6 -3406.5 7.6 0
UPDATE `gameobject` SET `position_z` = 7.568 WHERE `guid` = 208580;

-- Mithril Deposit (guid 203457, entry 2040) at 1071.2 -4067.1 137.6: 2.7 yd under OA ground (stock ground 137.6)
-- .go xyz 1071.2 -4067.1 140.3 0
UPDATE `gameobject` SET `position_z` = 140.341 WHERE `guid` = 203457;

-- Gold Vein (guid 203536, entry 1734) at 1071.2 -4067.1 137.6: 2.7 yd under OA ground (stock ground 137.6)
-- .go xyz 1071.2 -4067.1 140.3 0
UPDATE `gameobject` SET `position_z` = 140.341 WHERE `guid` = 203536;

-- Truesilver Deposit (guid 203615, entry 2047) at 1071.2 -4067.1 137.6: 2.7 yd under OA ground (stock ground 137.6)
-- .go xyz 1071.2 -4067.1 140.3 0
UPDATE `gameobject` SET `position_z` = 140.341 WHERE `guid` = 203615;

-- Peacebloom (guid 204725, entry 1618) at -5265.8 -3867.4 332.1: 3.2 yd above OA's lowered ground (stock ground 332.1)
-- .go xyz -5265.8 -3867.4 329.0 0
UPDATE `gameobject` SET `position_z` = 328.999 WHERE `guid` = 204725;

-- Briarthorn (guid 204806, entry 1621) at -5265.0 -3812.0 324.7: 4.2 yd above OA's lowered ground (stock ground 324.7)
-- .go xyz -5265.0 -3812.0 320.6 0
UPDATE `gameobject` SET `position_z` = 320.573 WHERE `guid` = 204806;

-- Briarthorn (guid 204816, entry 1621) at -5196.5 -3952.0 332.2: 1.5 yd under OA ground (stock ground 332.2)
-- .go xyz -5196.5 -3952.0 333.8 0
UPDATE `gameobject` SET `position_z` = 333.760 WHERE `guid` = 204816;

-- Bruiseweed (guid 204843, entry 1622) at -4975.7 -4140.6 311.3: 55.8 yd under OA ground (stock ground 311.3)
-- .go xyz -4975.7 -4140.6 367.1 0
UPDATE `gameobject` SET `position_z` = 367.123 WHERE `guid` = 204843;

-- Tin Vein (guid 204969, entry 1732) at -4991.6 -4149.5 312.5: 51.5 yd under OA ground (stock ground 312.5)
-- .go xyz -4991.6 -4149.5 364.1 0
UPDATE `gameobject` SET `position_z` = 364.097 WHERE `guid` = 204969;

-- Silver Vein (guid 205011, entry 1733) at -4991.6 -4149.5 312.5: 51.5 yd under OA ground (stock ground 312.5)
-- .go xyz -4991.6 -4149.5 364.1 0
UPDATE `gameobject` SET `position_z` = 364.097 WHERE `guid` = 205011;

-- Peacebloom (guid 204731, entry 1618) at -5499.9 -3748.8 318.8: 3.4 yd under OA ground (stock ground 318.8)
-- .go xyz -5499.9 -3748.8 322.3 0
UPDATE `gameobject` SET `position_z` = 322.281 WHERE `guid` = 204731;

-- Briarthorn (guid 204810, entry 1621) at -5465.1 -3792.9 316.0: 2.4 yd under OA ground (stock ground 316.0)
-- .go xyz -5465.1 -3792.9 318.5 0
UPDATE `gameobject` SET `position_z` = 318.502 WHERE `guid` = 204810;

-- Briarthorn (guid 204817, entry 1621) at -5378.5 -3833.9 328.3: 2.9 yd above OA's lowered ground (stock ground 328.3)
-- .go xyz -5378.5 -3833.9 325.5 0
UPDATE `gameobject` SET `position_z` = 325.509 WHERE `guid` = 204817;

-- Briarthorn (guid 204824, entry 1621) at -5438.9 -4059.1 346.7: 1.1 yd under OA ground (stock ground 346.7)
-- .go xyz -5438.9 -4059.1 348.0 0
UPDATE `gameobject` SET `position_z` = 347.973 WHERE `guid` = 204824;

-- Tin Vein (guid 204957, entry 1732) at -5842.3 -4205.5 417.8: 7.3 yd above OA's lowered ground (stock ground 417.8)
-- .go xyz -5842.3 -4205.5 410.6 0
UPDATE `gameobject` SET `position_z` = 410.574 WHERE `guid` = 204957;

-- Tin Vein (guid 204984, entry 1732) at -5859.1 -4164.5 392.6: 7.2 yd above OA's lowered ground (stock ground 392.6)
-- .go xyz -5859.1 -4164.5 385.5 0
UPDATE `gameobject` SET `position_z` = 385.513 WHERE `guid` = 204984;

-- Silver Vein (guid 204999, entry 1733) at -5842.3 -4205.5 417.8: 7.3 yd above OA's lowered ground (stock ground 417.8)
-- .go xyz -5842.3 -4205.5 410.6 0
UPDATE `gameobject` SET `position_z` = 410.574 WHERE `guid` = 204999;

-- Silver Vein (guid 205026, entry 1733) at -5859.1 -4164.5 392.6: 7.2 yd above OA's lowered ground (stock ground 392.6)
-- .go xyz -5859.1 -4164.5 385.5 0
UPDATE `gameobject` SET `position_z` = 385.513 WHERE `guid` = 205026;

-- Bruiseweed (guid 204841, entry 1622) at -5896.7 -4190.7 404.7: 11.8 yd above OA's lowered ground (stock ground 404.7)
-- .go xyz -5896.7 -4190.7 393.1 0
UPDATE `gameobject` SET `position_z` = 393.055 WHERE `guid` = 204841;

-- Copper Vein (guid 204909, entry 1731) at -5869.6 -4071.6 398.2: 2.5 yd above OA's lowered ground (stock ground 398.2)
-- .go xyz -5869.6 -4071.6 395.8 0
UPDATE `gameobject` SET `position_z` = 395.767 WHERE `guid` = 204909;

-- Copper Vein (guid 204911, entry 1731) at -5919.4 -4147.3 403.1: 12.5 yd above OA's lowered ground (stock ground 403.1)
-- .go xyz -5919.4 -4147.3 390.7 0
UPDATE `gameobject` SET `position_z` = 390.676 WHERE `guid` = 204911;

-- Wild Steelbloom (guid 205678, entry 1623) at -6437.2 -3771.7 296.4: 2.0 yd under OA ground (stock ground 296.4)
-- .go xyz -6437.2 -3771.7 298.5 0
UPDATE `gameobject` SET `position_z` = 298.489 WHERE `guid` = 205678;

-- Mithril Deposit (guid 205958, entry 2040) at -6550.6 -4155.0 285.5: 31.0 yd under OA ground (stock ground 285.5)
-- .go xyz -6550.6 -4155.0 316.5 0
UPDATE `gameobject` SET `position_z` = 316.544 WHERE `guid` = 205958;

-- Gold Vein (guid 205997, entry 1734) at -6550.6 -4155.0 285.5: 31.0 yd under OA ground (stock ground 285.5)
-- .go xyz -6550.6 -4155.0 316.5 0
UPDATE `gameobject` SET `position_z` = 316.544 WHERE `guid` = 205997;

-- Truesilver Deposit (guid 206036, entry 2047) at -6550.6 -4155.0 285.5: 31.0 yd under OA ground (stock ground 285.5)
-- .go xyz -6550.6 -4155.0 316.5 0
UPDATE `gameobject` SET `position_z` = 316.544 WHERE `guid` = 206036;

-- Stranglekelp (guid 208254, entry 2045) at -9575.5 -4044.6 -9.8: 17.0 yd above OA's lowered ground (stock ground -9.8)
-- .go xyz -9575.5 -4044.6 -26.7 0
UPDATE `gameobject` SET `position_z` = -26.708 WHERE `guid` = 208254;

-- Kingsblood (guid 208139, entry 1624) at -9809.9 -3791.4 23.8: 30.2 yd under OA ground (stock ground 23.8)
-- .go xyz -9809.9 -3791.4 54.0 0
UPDATE `gameobject` SET `position_z` = 54.038 WHERE `guid` = 208139;

-- Mithril Deposit (guid 208403, entry 2040) at -9771.2 -3734.7 28.7: 52.7 yd under OA ground (stock ground 28.7)
-- .go xyz -9771.2 -3734.7 81.5 0
UPDATE `gameobject` SET `position_z` = 81.542 WHERE `guid` = 208403;

-- Gold Vein (guid 208420, entry 1734) at -9771.2 -3734.7 28.7: 52.7 yd under OA ground (stock ground 28.7)
-- .go xyz -9771.2 -3734.7 81.5 0
UPDATE `gameobject` SET `position_z` = 81.542 WHERE `guid` = 208420;

-- Truesilver Deposit (guid 208437, entry 2047) at -9771.2 -3734.7 28.7: 52.7 yd under OA ground (stock ground 28.7)
-- .go xyz -9771.2 -3734.7 81.5 0
UPDATE `gameobject` SET `position_z` = 81.542 WHERE `guid` = 208437;

-- Silverleaf (guid 200006, entry 1617) at 6356.2 -4671.0 124.8: inside world\expansion01\doodads\generic\bloodelf\trees\silvermoontree10.m2
-- .go xyz 6363.8 -4677.3 120.6 0
UPDATE `gameobject` SET `position_x` = 6363.831, `position_y` = -4677.318, `position_z` = 120.618 WHERE `guid` = 200006;

-- Briarthorn (guid 200487, entry 1621) at 4492.7 -5252.2 55.2: inside world\expansion01\doodads\zulaman\trees\zulamantree01.m2
-- .go xyz 4492.7 -5247.7 54.9 0
UPDATE `gameobject` SET `position_x` = 4492.710, `position_y` = -5247.745, `position_z` = 54.925 WHERE `guid` = 200487;

-- Primitive Chest (guid 27290, entry 184793) at 5250.1 -5705.5 147.7: inside world\expansion01\doodads\zulaman\tiki\trollskulltiki.m2
-- .go xyz 5255.1 -5701.3 148.0 0
UPDATE `gameobject` SET `position_x` = 5255.096, `position_y` = -5701.330, `position_z` = 147.951 WHERE `guid` = 27290;

-- Briarthorn (guid 200499, entry 1621) at 5219.3 -5647.4 148.7: inside world\expansion01\doodads\zulaman\trees\zulamantree01.m2
-- .go xyz 5227.3 -5647.5 149.5 0
UPDATE `gameobject` SET `position_x` = 5227.307, `position_y` = -5647.450, `position_z` = 149.545 WHERE `guid` = 200499;

-- Wild Steelbloom (guid 212685, entry 1623) at 2748.6 1710.6 309.4: 2.4 yd above OA's lowered ground (stock ground 309.4)
-- .go xyz 2748.6 1710.6 307.1 1
UPDATE `gameobject` SET `position_z` = 307.103 WHERE `guid` = 212685;

-- Bruiseweed (guid 212638, entry 1622) at 2428.2 1794.9 394.0: 31.7 yd above OA's lowered ground (stock ground 394.0)
-- .go xyz 2428.2 1794.9 362.4 1
UPDATE `gameobject` SET `position_z` = 362.426 WHERE `guid` = 212638;

-- Wild Steelbloom (guid 212683, entry 1623) at 2361.3 1689.7 334.7: 22.8 yd under OA ground (stock ground 334.7)
-- .go xyz 2361.3 1689.7 357.6 1
UPDATE `gameobject` SET `position_z` = 357.590 WHERE `guid` = 212683;

-- Wild Steelbloom (guid 212693, entry 1623) at 2247.7 1630.4 326.0: 6.1 yd under OA ground (stock ground 326.0)
-- .go xyz 2247.7 1630.4 332.2 1
UPDATE `gameobject` SET `position_z` = 332.181 WHERE `guid` = 212693;

-- Kingsblood (guid 212720, entry 1624) at 2333.8 1629.2 296.5: 4.2 yd under OA ground (stock ground 296.5)
-- .go xyz 2333.8 1629.2 300.8 1
UPDATE `gameobject` SET `position_z` = 300.815 WHERE `guid` = 212720;

-- Tin Vein (guid 212813, entry 1732) at 2290.5 1648.7 326.0: 20.6 yd under OA ground (stock ground 326.0)
-- .go xyz 2290.5 1648.7 346.7 1
UPDATE `gameobject` SET `position_z` = 346.688 WHERE `guid` = 212813;

-- Silver Vein (guid 212855, entry 1733) at 2290.5 1648.7 326.0: 20.6 yd under OA ground (stock ground 326.0)
-- .go xyz 2290.5 1648.7 346.7 1
UPDATE `gameobject` SET `position_z` = 346.688 WHERE `guid` = 212855;

-- Goldthorn (guid 214995, entry 2046) at -3801.2 2052.2 74.9: 6.3 yd under OA ground (stock ground 74.9)
-- .go xyz -3801.2 2052.2 81.3 1
UPDATE `gameobject` SET `position_z` = 81.268 WHERE `guid` = 214995;

-- Khadgar's Whisker (guid 214950, entry 2043) at -5341.2 1113.7 65.2: 7.3 yd under OA ground (stock ground 65.2)
-- .go xyz -5341.2 1113.7 72.6 1
UPDATE `gameobject` SET `position_z` = 72.621 WHERE `guid` = 214950;

-- Briarthorn (guid 212581, entry 1621) at 862.3 691.8 96.6: 3.4 yd under OA ground (stock ground 96.6)
-- .go xyz 862.3 691.8 100.2 1
UPDATE `gameobject` SET `position_z` = 100.159 WHERE `guid` = 212581;

-- Wild Steelbloom (guid 212657, entry 1623) at 1207.7 407.6 84.2: 3.8 yd under OA ground (stock ground 84.2)
-- .go xyz 1207.7 407.6 88.2 1
UPDATE `gameobject` SET `position_z` = 88.180 WHERE `guid` = 212657;

-- Copper Vein (guid 212753, entry 1731) at 985.2 430.6 82.2: 51.9 yd under OA ground (stock ground 82.2)
-- .go xyz 985.2 430.6 134.2 1
UPDATE `gameobject` SET `position_z` = 134.160 WHERE `guid` = 212753;

-- Goldthorn (guid 215018, entry 2046) at -3922.9 96.8 151.3: 1.3 yd above OA's lowered ground (stock ground 151.3)
-- .go xyz -3922.9 96.8 150.1 1
UPDATE `gameobject` SET `position_z` = 150.070 WHERE `guid` = 215018;

-- Bruiseweed (guid 212600, entry 1622) at -38.2 -141.3 35.2: 8.3 yd under OA ground (stock ground 35.2)
-- .go xyz -38.2 -141.3 43.6 1
UPDATE `gameobject` SET `position_z` = 43.640 WHERE `guid` = 212600;

-- Small Thorium Vein (guid 216710, entry 324) at -7098.5 -355.7 -265.2: 1.5 yd above OA's lowered ground (stock ground -265.2)
-- .go xyz -7098.5 -355.7 -266.5 1
UPDATE `gameobject` SET `position_z` = -266.550 WHERE `guid` = 216710;

-- Rich Thorium Vein (guid 216792, entry 175404) at -7098.5 -355.7 -265.2: 1.5 yd above OA's lowered ground (stock ground -265.2)
-- .go xyz -7098.5 -355.7 -266.5 1
UPDATE `gameobject` SET `position_z` = -266.550 WHERE `guid` = 216792;

-- Sunscorched Shell (guid 16674, entry 89635) at -5053.4 -1026.1 2.7: 1.2 yd under OA ground (stock ground -2.1)
-- .go xyz -5053.4 -1026.1 4.0 1
UPDATE `gameobject` SET `position_z` = 4.027 WHERE `guid` = 16674;

-- Sunscorched Shell (guid 16713, entry 89635) at -4985.9 -810.8 -1.8: 2.8 yd under OA ground (stock ground -1.8)
-- .go xyz -4985.9 -810.8 1.1 1
UPDATE `gameobject` SET `position_z` = 1.105 WHERE `guid` = 16713;

-- Wild Steelbloom (guid 215635, entry 1623) at -5122.7 -870.5 -1.6: 3.2 yd under OA ground (stock ground -1.6)
-- .go xyz -5122.7 -870.5 1.7 1
UPDATE `gameobject` SET `position_z` = 1.677 WHERE `guid` = 215635;

-- Wild Steelbloom (guid 215653, entry 1623) at -4986.1 -805.6 1.7: 2.3 yd under OA ground (stock ground 1.7)
-- .go xyz -4986.1 -805.6 4.1 1
UPDATE `gameobject` SET `position_z` = 4.112 WHERE `guid` = 215653;

-- Iron Deposit (guid 215834, entry 1735) at -5086.6 -950.8 2.0: 3.5 yd under OA ground (stock ground 1.7)
-- .go xyz -5086.6 -950.8 5.6 1
UPDATE `gameobject` SET `position_z` = 5.580 WHERE `guid` = 215834;

-- Iron Deposit (guid 215882, entry 1735) at -5174.9 -892.0 0.1: 2.9 yd under OA ground (stock ground 0.1)
-- .go xyz -5174.9 -892.0 3.1 1
UPDATE `gameobject` SET `position_z` = 3.086 WHERE `guid` = 215882;

-- Iron Deposit (guid 215889, entry 1735) at -5090.4 -899.0 -3.7: 4.3 yd under OA ground (stock ground -3.7)
-- .go xyz -5090.4 -899.0 0.7 1
UPDATE `gameobject` SET `position_z` = 0.707 WHERE `guid` = 215889;

-- Iron Deposit (guid 215894, entry 1735) at -5031.9 -887.6 -3.0: 4.7 yd under OA ground (stock ground -3.0)
-- .go xyz -5031.9 -887.6 1.7 1
UPDATE `gameobject` SET `position_z` = 1.746 WHERE `guid` = 215894;

-- Iron Deposit (guid 215904, entry 1735) at -4936.3 -967.5 -0.2: 1.0 yd under OA ground (stock ground -3.9)
-- .go xyz -4936.3 -967.5 1.0 1
UPDATE `gameobject` SET `position_z` = 0.983 WHERE `guid` = 215904;

-- Iron Deposit (guid 215906, entry 1735) at -4929.2 -878.9 -1.5: 3.2 yd under OA ground (stock ground -1.5)
-- .go xyz -4929.2 -878.9 1.8 1
UPDATE `gameobject` SET `position_z` = 1.820 WHERE `guid` = 215906;

-- Iron Deposit (guid 215912, entry 1735) at -4870.6 -891.6 -3.8: 3.5 yd under OA ground (stock ground -3.8)
-- .go xyz -4870.6 -891.6 -0.2 1
UPDATE `gameobject` SET `position_z` = -0.238 WHERE `guid` = 215912;

-- Gold Vein (guid 215922, entry 1734) at -5086.6 -950.8 2.0: 3.5 yd under OA ground (stock ground 1.7)
-- .go xyz -5086.6 -950.8 5.6 1
UPDATE `gameobject` SET `position_z` = 5.580 WHERE `guid` = 215922;

-- Gold Vein (guid 215970, entry 1734) at -5174.9 -892.0 0.1: 2.9 yd under OA ground (stock ground 0.1)
-- .go xyz -5174.9 -892.0 3.1 1
UPDATE `gameobject` SET `position_z` = 3.086 WHERE `guid` = 215970;

-- Gold Vein (guid 215977, entry 1734) at -5090.4 -899.0 -3.7: 4.3 yd under OA ground (stock ground -3.7)
-- .go xyz -5090.4 -899.0 0.7 1
UPDATE `gameobject` SET `position_z` = 0.707 WHERE `guid` = 215977;

-- Gold Vein (guid 215982, entry 1734) at -5031.9 -887.6 -3.0: 4.7 yd under OA ground (stock ground -3.0)
-- .go xyz -5031.9 -887.6 1.7 1
UPDATE `gameobject` SET `position_z` = 1.746 WHERE `guid` = 215982;

-- Gold Vein (guid 215992, entry 1734) at -4936.3 -967.5 -0.2: 1.0 yd under OA ground (stock ground -3.9)
-- .go xyz -4936.3 -967.5 1.0 1
UPDATE `gameobject` SET `position_z` = 0.983 WHERE `guid` = 215992;

-- Gold Vein (guid 215994, entry 1734) at -4929.2 -878.9 -1.5: 3.2 yd under OA ground (stock ground -1.5)
-- .go xyz -4929.2 -878.9 1.8 1
UPDATE `gameobject` SET `position_z` = 1.820 WHERE `guid` = 215994;

-- Gold Vein (guid 216000, entry 1734) at -4870.6 -891.6 -3.8: 3.5 yd under OA ground (stock ground -3.8)
-- .go xyz -4870.6 -891.6 -0.2 1
UPDATE `gameobject` SET `position_z` = -0.238 WHERE `guid` = 216000;

-- Silver Vein (guid 216010, entry 1733) at -5086.6 -950.8 2.0: 3.5 yd under OA ground (stock ground 1.7)
-- .go xyz -5086.6 -950.8 5.6 1
UPDATE `gameobject` SET `position_z` = 5.580 WHERE `guid` = 216010;

-- Silver Vein (guid 216058, entry 1733) at -5174.9 -892.0 0.1: 2.9 yd under OA ground (stock ground 0.1)
-- .go xyz -5174.9 -892.0 3.1 1
UPDATE `gameobject` SET `position_z` = 3.086 WHERE `guid` = 216058;

-- Silver Vein (guid 216065, entry 1733) at -5090.4 -899.0 -3.7: 4.3 yd under OA ground (stock ground -3.7)
-- .go xyz -5090.4 -899.0 0.7 1
UPDATE `gameobject` SET `position_z` = 0.707 WHERE `guid` = 216065;

-- Silver Vein (guid 216070, entry 1733) at -5031.9 -887.6 -3.0: 4.7 yd under OA ground (stock ground -3.0)
-- .go xyz -5031.9 -887.6 1.7 1
UPDATE `gameobject` SET `position_z` = 1.746 WHERE `guid` = 216070;

-- Silver Vein (guid 216080, entry 1733) at -4936.3 -967.5 -0.2: 1.0 yd under OA ground (stock ground -3.9)
-- .go xyz -4936.3 -967.5 1.0 1
UPDATE `gameobject` SET `position_z` = 0.983 WHERE `guid` = 216080;

-- Silver Vein (guid 216082, entry 1733) at -4929.2 -878.9 -1.5: 3.2 yd under OA ground (stock ground -1.5)
-- .go xyz -4929.2 -878.9 1.8 1
UPDATE `gameobject` SET `position_z` = 1.820 WHERE `guid` = 216082;

-- Silver Vein (guid 216088, entry 1733) at -4870.6 -891.6 -3.8: 3.5 yd under OA ground (stock ground -3.8)
-- .go xyz -4870.6 -891.6 -0.2 1
UPDATE `gameobject` SET `position_z` = -0.238 WHERE `guid` = 216088;

-- Mithril Deposit (guid 216101, entry 2040) at -4996.6 -856.5 -4.5: 6.8 yd under OA ground (stock ground -4.5)
-- .go xyz -4996.6 -856.5 2.4 1
UPDATE `gameobject` SET `position_z` = 2.435 WHERE `guid` = 216101;

-- Gold Vein (guid 216112, entry 1734) at -4996.6 -856.5 -4.5: 6.8 yd under OA ground (stock ground -4.5)
-- .go xyz -4996.6 -856.5 2.4 1
UPDATE `gameobject` SET `position_z` = 2.435 WHERE `guid` = 216112;

-- Truesilver Deposit (guid 216123, entry 2047) at -4996.6 -856.5 -4.5: 6.8 yd under OA ground (stock ground -4.5)
-- .go xyz -4996.6 -856.5 2.4 1
UPDATE `gameobject` SET `position_z` = 2.435 WHERE `guid` = 216123;

-- Small Thorium Vein (guid 216679, entry 324) at -7994.9 -837.6 -263.8: 1.6 yd above OA's lowered ground (stock ground -263.8)
-- .go xyz -7994.9 -837.6 -265.3 1
UPDATE `gameobject` SET `position_z` = -265.295 WHERE `guid` = 216679;

-- Small Thorium Vein (guid 216681, entry 324) at -7943.8 -815.2 -266.2: 1.7 yd above OA's lowered ground (stock ground -266.2)
-- .go xyz -7943.8 -815.2 -267.8 1
UPDATE `gameobject` SET `position_z` = -267.768 WHERE `guid` = 216681;

-- Small Thorium Vein (guid 216682, entry 324) at -7932.4 -685.8 -260.5: 1.0 yd under OA ground (stock ground -260.5)
-- .go xyz -7932.4 -685.8 -259.4 1
UPDATE `gameobject` SET `position_z` = -259.424 WHERE `guid` = 216682;

-- Rich Thorium Vein (guid 216761, entry 175404) at -7994.9 -837.6 -263.8: 1.6 yd above OA's lowered ground (stock ground -263.8)
-- .go xyz -7994.9 -837.6 -265.3 1
UPDATE `gameobject` SET `position_z` = -265.295 WHERE `guid` = 216761;

-- Rich Thorium Vein (guid 216763, entry 175404) at -7943.8 -815.2 -266.2: 1.7 yd above OA's lowered ground (stock ground -266.2)
-- .go xyz -7943.8 -815.2 -267.8 1
UPDATE `gameobject` SET `position_z` = -267.768 WHERE `guid` = 216763;

-- Rich Thorium Vein (guid 216764, entry 175404) at -7932.4 -685.8 -260.5: 1.0 yd under OA ground (stock ground -260.5)
-- .go xyz -7932.4 -685.8 -259.4 1
UPDATE `gameobject` SET `position_z` = -259.424 WHERE `guid` = 216764;

-- Rich Thorium Vein (guid 216951, entry 175404) at -7960.0 -618.3 -236.5: 2.2 yd above OA's lowered ground (stock ground -236.5)
-- .go xyz -7960.0 -618.3 -238.6 1
UPDATE `gameobject` SET `position_z` = -238.641 WHERE `guid` = 216951;

-- Truesilver Deposit (guid 216962, entry 2047) at -7960.0 -618.3 -236.5: 2.2 yd above OA's lowered ground (stock ground -236.5)
-- .go xyz -7960.0 -618.3 -238.6 1
UPDATE `gameobject` SET `position_z` = -238.641 WHERE `guid` = 216962;

-- Plaguebloom (guid 211245, entry 176641) at 3817.2 -1151.5 239.4: 2.3 yd above OA's lowered ground (stock ground 239.4)
-- .go xyz 3817.2 -1151.5 237.2 1
UPDATE `gameobject` SET `position_z` = 237.198 WHERE `guid` = 211245;

-- Green Power Crystal (guid 17536, entry 164659) at -6680.4 -2385.8 -148.0: 1.4 yd under OA ground (stock ground -148.0)
-- .go xyz -6680.4 -2385.8 -146.5 1
UPDATE `gameobject` SET `position_z` = -146.510 WHERE `guid` = 17536;

-- Yellow Power Crystal (guid 17580, entry 164661) at -6843.1 -2143.1 -268.6: 1.4 yd under OA ground (stock ground -268.6)
-- .go xyz -6843.1 -2143.1 -267.2 1
UPDATE `gameobject` SET `position_z` = -267.168 WHERE `guid` = 17580;

-- Green Power Crystal (guid 17697, entry 164779) at -7030.6 -2450.5 -213.6: 69.0 yd under OA ground (stock ground -214.1)
-- .go xyz -7030.6 -2450.5 -144.5 1
UPDATE `gameobject` SET `position_z` = -144.489 WHERE `guid` = 17697;

-- Green Power Crystal (guid 17704, entry 164779) at -7418.2 -2232.6 -274.0: 1.1 yd under OA ground (stock ground -274.0)
-- .go xyz -7418.2 -2232.6 -272.8 1
UPDATE `gameobject` SET `position_z` = -272.761 WHERE `guid` = 17704;

-- Mithril Deposit (guid 216374, entry 2040) at -9038.0 -2266.8 22.5: 1.0 yd under OA ground (stock ground 22.5)
-- .go xyz -9038.0 -2266.8 23.7 1
UPDATE `gameobject` SET `position_z` = 23.656 WHERE `guid` = 216374;

-- Gold Vein (guid 216426, entry 1734) at -9038.0 -2266.8 22.5: 1.0 yd under OA ground (stock ground 22.5)
-- .go xyz -9038.0 -2266.8 23.7 1
UPDATE `gameobject` SET `position_z` = 23.656 WHERE `guid` = 216426;

-- Truesilver Deposit (guid 216478, entry 2047) at -9038.0 -2266.8 22.5: 1.0 yd under OA ground (stock ground 22.5)
-- .go xyz -9038.0 -2266.8 23.7 1
UPDATE `gameobject` SET `position_z` = 23.656 WHERE `guid` = 216478;

-- Kingsblood (guid 215181, entry 1624) at -4815.6 -3193.3 36.3: 3.8 yd above OA's lowered ground (stock ground 36.5)
-- .go xyz -4815.6 -3193.3 32.7 1
UPDATE `gameobject` SET `position_z` = 32.676 WHERE `guid` = 215181;

-- Wyrmtail (guid 13651, entry 186463) at -4858.9 -3257.3 35.8: 17.4 yd under OA ground (stock ground 35.8)
-- .go xyz -4858.9 -3257.3 53.3 1
UPDATE `gameobject` SET `position_z` = 53.303 WHERE `guid` = 13651;

-- Wyrmtail (guid 14849, entry 186463) at -4937.5 -3371.6 38.5: 16.7 yd under OA ground (stock ground 38.5)
-- .go xyz -4937.5 -3371.6 55.3 1
UPDATE `gameobject` SET `position_z` = 55.292 WHERE `guid` = 14849;

-- Wyrmtail (guid 14850, entry 186463) at -4932.9 -3433.8 36.7: 9.0 yd under OA ground (stock ground 36.7)
-- .go xyz -4932.9 -3433.8 45.8 1
UPDATE `gameobject` SET `position_z` = 45.801 WHERE `guid` = 14850;

-- Mithril Deposit (guid 215545, entry 2040) at -4914.4 -3295.9 56.8: 38.5 yd under OA ground (stock ground 56.7)
-- .go xyz -4914.4 -3295.9 95.4 1
UPDATE `gameobject` SET `position_z` = 95.369 WHERE `guid` = 215545;

-- Gold Vein (guid 215562, entry 1734) at -4914.4 -3295.9 56.8: 38.5 yd under OA ground (stock ground 56.7)
-- .go xyz -4914.4 -3295.9 95.4 1
UPDATE `gameobject` SET `position_z` = 95.369 WHERE `guid` = 215562;

-- Truesilver Deposit (guid 215579, entry 2047) at -4914.4 -3295.9 56.8: 38.5 yd under OA ground (stock ground 56.7)
-- .go xyz -4914.4 -3295.9 95.4 1
UPDATE `gameobject` SET `position_z` = 95.369 WHERE `guid` = 215579;

-- Icecap (guid 211534, entry 176588) at 5571.0 -4874.4 845.9: inside world\kalimdor\winterspring\passivedoodads\trees\newwinterspringtree02.m2
-- .go xyz 5570.9 -4891.0 845.3 1
UPDATE `gameobject` SET `position_x` = 5570.929, `position_y` = -4891.041, `position_z` = 845.314 WHERE `guid` = 211534;

-- Frostmaul Shards (guid 49140, entry 175324) at 5268.9 -4996.2 850.1: 2.2 yd under OA ground (stock ground 850.5)
-- .go xyz 5268.9 -4996.2 852.4 1
UPDATE `gameobject` SET `position_z` = 852.365 WHERE `guid` = 49140;

-- Mountain Silversage (guid 211457, entry 176586) at 5233.0 -5020.0 874.8: 2.7 yd under OA ground (stock ground 874.8)
-- .go xyz 5233.0 -5020.0 877.5 1
UPDATE `gameobject` SET `position_z` = 877.548 WHERE `guid` = 211457;

-- Small Thorium Vein (guid 211578, entry 324) at 5256.7 -5014.9 867.9: 5.7 yd under OA ground (stock ground 867.9)
-- .go xyz 5256.7 -5014.9 873.7 1
UPDATE `gameobject` SET `position_z` = 873.683 WHERE `guid` = 211578;

-- Truesilver Deposit (guid 211592, entry 2047) at 5256.7 -5014.9 867.9: 5.7 yd under OA ground (stock ground 867.9)
-- .go xyz 5256.7 -5014.9 873.7 1
UPDATE `gameobject` SET `position_z` = 873.683 WHERE `guid` = 211592;

