-- I-392 Purple Lotus inside Open Azeroth's Uldum entrance (Valley of the Watchers, Tanaris)
-- Open Azeroth puts Cataclysm's TANARIS_ULDUM_ENTRANCE_OPEN.WMO over the valley. Stock node 216186 now sits in a
-- closed pocket of it (ceiling 1.5 yd above, walls 2-6 yd on every side), out of reach. Moved east of the building
-- onto open ground: OA terrain height there (KALIMDOR_37_49.ADT) + 0.1.
-- .go xyz -9520 -2760 8.8 1
UPDATE `gameobject` SET `position_x` = -9520.0, `position_y` = -2760.0, `position_z` = 8.79 WHERE `guid` = 216186;
