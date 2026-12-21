-- Fishing holes (gameobject type 25) whose minSuccessOpens (Data2) is above maxSuccessOpens (Data3) get the maximum
-- raised to the minimum. GameObject::Create draws MaxOpens with urand(min, max), which asserts min <= max, and the
-- worldserver aborts when such a hole is spawned. Stock 180184 "School of Fish" has 10 and 0; stock never spawns it,
-- but Turtle's Northwind does (tw guid 29288), and War went down when a creature walked into that grid (2026-12-07).
UPDATE `gameobject_template` SET `Data3` = `Data2` WHERE `type` = 25 AND `Data2` > `Data3`;
