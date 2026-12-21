/* Commented out 2026-12-08. It gave every race every language's playercreateinfo_skills row, but the server only
   grants a language where SkillRaceClassInfo has a starting row for the race, so it only ever worked through F-026's
   catch-all handing the base races' languages to the custom races (Goblins started with Thalassian). */
/*This will update the playercreateinfo_skills table to have all players start with knowing all playable race languages at creation.*/
-- UPDATE `playercreateinfo_skills` SET `raceMask`=@PlayableRaceMask,
--     `raceMask_2` = @PlayableRaceMask_2 WHERE `raceMask`!=@PlayableRaceMask AND `comment` LIKE "Language%";
