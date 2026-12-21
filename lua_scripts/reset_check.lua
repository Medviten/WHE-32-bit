-- .resetcheck: lists real players (not playerbots) a server restart could hurt, so a restart can wait for them.
-- Works in game (GM rank 1+) and from the worldserver console (type "resetcheck").

local COMMAND = "resetcheck"
local MIN_GM_RANK = 1
local UNIT_STATE_IN_FLIGHT = 0x00000100 -- taxi flight (UnitDefines.h)

-- Checked in this order; a player is listed under every situation that applies.
local CHECKS = {
    { "in combat",            function(p) return p:IsInCombat() end },
    { "in a dungeon or raid", function(p) local m = p:GetMap(); return m:IsDungeon() or m:IsRaid() end },
    { "in a battleground",    function(p) return p:InBattleground() or p:InArena() end },
    { "on a flight path",     function(p) return p:HasUnitState(UNIT_STATE_IN_FLIGHT) end },
    { "on a boat/zeppelin",   function(p) return p:GetTransport() ~= nil end },
    { "dead",                 function(p) return p:IsDead() end },
    { "falling",              function(p) return p:IsFalling() end },
}

local function ResetCheck(handler)
    local found = {}
    local humans = 0
    for _, player in ipairs(GetPlayersInWorld()) do
        if not player:IsBot() then
            humans = humans + 1
            for i, check in ipairs(CHECKS) do
                if check[2](player) then
                    found[i] = found[i] or {}
                    table.insert(found[i], player:GetName())
                end
            end
        end
    end

    handler:SendSysMessage(string.format("Reset check: %d real player(s) online.", humans))
    local any = false
    for i, check in ipairs(CHECKS) do
        if found[i] then
            any = true
            handler:SendSysMessage(string.format("  %s (%d): %s", check[1], #found[i], table.concat(found[i], ", ")))
        end
    end
    if not any then
        handler:SendSysMessage("  Nobody in combat, an instance, a flight, a transport, dead or falling.")
    end
end

RegisterPlayerEvent(42, function(event, player, command, handler) -- ON_COMMAND; player is nil on the console
    if command:lower():match("^%s*%.?(%S+)") ~= COMMAND then
        return
    end
    if player and player:GetGMRank() < MIN_GM_RANK then
        return -- let the core answer as for any unknown command
    end
    ResetCheck(handler)
    return false
end)
