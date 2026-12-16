local replicatedStorage = game:GetService("ReplicatedStorage")
local shared = replicatedStorage:WaitForChild("Shared")
local Shards = require(shared:WaitForChild("Shards"))
local Unlocks = require(shared:WaitForChild("Unlocks"))
local v5 = {
    TICKETS_CAP = 1e+05,
    CRATE_TICKETS = 10,
    CRATE_PACK = 3,
    DUPLICATE_TICKETS = {common = 1, rare = 2, legendary = 4, mythical = 8},
    DROP_TICKET_SHARDS = 400,
    OVERFLOW_TICKET_SHARDS = 90,
    VETERAN = {share = 0.25, perTicket = 60, cap = 50},
    LEGACY_FANGS_PER_TICKET = 60,
    WHEEL = {perWeek = 5, segments = {{id = "t1", kind = "tickets", amount = 1, chance = 0.3}, {id = "s15", kind = "shards", amount = 15, chance = 0.25}, {id = "t2", kind = "tickets", amount = 2, chance = 0.1}, {id = "t1b", kind = "tickets", amount = 1, chance = 0.1}, {id = "s30", kind = "shards", amount = 30, chance = 0.2}, {id = "t5", kind = "tickets", amount = 5, chance = 0.05}}},
    Day = (function(a6)
        --[[
          name: Day
          line: 65
        ]]
        return (math.floor(a6 / 86400))
    end)
}

function v5.DayEndsAt(a7)
    --[[
      name: DayEndsAt
      line: 68
      upvalues:
        v5 (copy, index: 1)
    ]]
    return (v5.Day(a7) + 1) * 86400
end

function v5.Week(a8)
    --[[
      name: Week
      line: 72
      upvalues:
        v5 (copy, index: 1)
    ]]
    return (math.floor((v5.Day(a8) + 3) / 7))
end

function v5.WeekEndsAt(a9)
    --[[
      name: WeekEndsAt
      line: 75
      upvalues:
        v5 (copy, index: 1)
    ]]
    return (((v5.Week(a9) + 1) * 7) - 3) * 86400
end

function v5.CrateKey(a10, a11)
    --[[
      name: CrateKey
      line: 80
      upvalues:
        v5 (copy, index: 1)
    ]]
    if 1 < (a11 or 1) then
        return "crate_" .. a10 .. "_x" .. v5.CRATE_PACK
    end

    return "crate_" .. a10
end

function v5.CrateOfKey(text: string)
    --[[
      name: CrateOfKey
      line: 83
    ]]
    if type(text) ~= "string" or string.sub(text, 1, 6) ~= "crate_" then
        return nil, 0
    end

    local substring = string.sub(text, 7)
    local v14, v15 = string.match(substring, "^([%w]+)_x(%d+)$")
    if v14 then
        return v14, tonumber(v15) or 1
    end

    local v16 = if string.match(substring, "^[%w]+$") then substring else nil

    return v16, 1
end

function v5.Invested(a17)
    --[[
      name: Invested
      line: 97
      upvalues:
        Shards (copy, index: 1)
        Unlocks (copy, index: 2)
    ]]
    local total = 0

    for _, v20 in Shards.AllIds() do
        local v21 = Shards.Level(a17, v20)

        if 1 <= v21 then
            if not Unlocks.IsStarter(v20) then
                total += Shards.UnlockCost(v20)
            end

            for index = 1, v21 - 1 do
                total += Shards.UpgradeCost(v20, index) or 0
            end
        end
    end

    return total
end

function v5.VeteranTickets(a23)
    --[[
      name: VeteranTickets
      line: 112
      upvalues:
        v5 (copy, index: 1)
    ]]
    local veteran = v5.VETERAN
    return (math.min(veteran.cap, (math.floor((veteran.share * v5.Invested(a23)) / veteran.perTicket))))
end

function v5.DropTicketChance(a25, a26)
    --[[
      name: DropTicketChance
      line: 118
      upvalues:
        v5 (copy, index: 1)
    ]]
    local v27 = math.max(0, (tonumber(a25) or 0))
    local v28 = math.max(0, (tonumber(a26) or 0))

    return v27 / v5.DROP_TICKET_SHARDS + (v28 / v5.OVERFLOW_TICKET_SHARDS)
end

function v5.TicketRoll(a29: number, a30)
    --[[
      name: TicketRoll
      line: 123
    ]]
    local v31

    if not (0 < a29) then
        return 0
    end

    local flooredValue = math.floor(a29)

    if a30:NextNumber() < a29 - flooredValue then
        v31 = 1
    else
        v31 = 0
    end

    return flooredValue + v31
end

function v5.WheelRoll(a33)
    --[[
      name: WheelRoll
      line: 132
      upvalues:
        v5 (copy, index: 1)
    ]]
    local v34 = a33:NextNumber()
    local total = 0

    for v36, segment in v5.WHEEL.segments do
        total += segment.chance

        if v34 < total then
            return v36
        end
    end

    return #v5.WHEEL.segments
end

function v5.WheelOdds()
    --[[
      name: WheelOdds
      line: 143
      upvalues:
        v5 (copy, index: 1)
    ]]
    local v38 = {}

    for _, segment in v5.WHEEL.segments do
        table.insert(v38, {segment = segment, chance = segment.chance})
    end

    return v38
end

return v5