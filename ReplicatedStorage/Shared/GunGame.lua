local v1 = {
    MODE = "gungame",
    LADDER = {"musket", "crossbow", "javelins", "blunderbuss", "longbow", "throwing_knives", "flintlock", "short_bow", "sling", "spear", "battle_axe", "bare_fists"},
    MAPS = {"SunstoneTemple", "FrostfangPass", "IcefallFjord", "SakuraCitadel", "SandstoneOasis", "OchreQuarry", "HarvestHollow", "HighlandHenge", "EmberCanyon", "MirageOutpost", "AuroraGlacier", "MangroveMarsh"},
    FIGHTERS = 6,
    TIME_LIMIT = 420,
    PRE_ROUND = 5,
    RESPAWN = 2.5,
    PROTECT = 1.5,
    END_TIME = 4,
    KILL_HEAL = 100,
    SPAWN_LOS_RANGE = 90,
    POTG_WINNING_KILL = true
}
local success, result = pcall(require, script.Parent:WaitForChild("Weapons"))

if success and type(result) == "table" and type(result.Get) == "function" then
    local ladder = {}

    for _, v6 in v1.LADDER do
        if result.Get(v6) then
            table.insert(ladder, v6)
        else
            warn((`[GunGame] ladder weapon {v6} isn't in Shared/Weapons: skipped`))
        end
    end

    v1.LADDER = ladder
end

table.freeze(v1.LADDER)

function v1.Steps()
    --[[
      name: Steps
      line: 110
      upvalues:
        v1 (copy, index: 1)
    ]]
    return #v1.LADDER
end

function v1.WeaponAt(a7)
    --[[
      name: WeaponAt
      line: 114
      upvalues:
        v1 (copy, index: 1)
    ]]
    local ladderLength = #v1.LADDER
    local clampedValue = math.clamp(math.floor((tonumber(a7) or 1)), 1, (math.max(1, ladderLength)))

    return v1.LADDER[clampedValue] or "bronze_sword"
end

function v1.Loadout(a10)
    --[[
      name: Loadout
      line: 121
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v11 = v1.WeaponAt(a10)
    local ammo = {}
    local success, result = pcall(require, script.Parent:WaitForChild("Weapons"))

    if success and type(result) == "table" and type(result.AmmoOf) == "function" then
        local v15 = result.AmmoOf(v11)

        if type(v15) == "string" then
            ammo[v15] = 1
        end
    end

    return {armor = false, items = {v11}, ammo = ammo}
end

local function num(a17, a18)
    --[[
      name: num
      line: 134
    ]]
    if type(a17) == "number" and a17 == a17 then
        return a17
    end

    return a18
end

function v1.Better(a19, a20)
    --[[
      name: Better
      line: 140
    ]]
    local step
    local step2
    local kills
    local kills2
    local deaths
    local deaths2
    local stepAt
    local stepAt2
    local step3 = a19.step

    if type(step3) ~= "number" or step3 ~= step3 then
        step = 1
    else
        step = step3
    end

    local step4 = a20.step

    if type(step4) ~= "number" or step4 ~= step4 then
        step2 = 1
    else
        step2 = step4
    end

    if step ~= step2 then
        return step2 < step
    end

    local kills3 = a19.kills

    if type(kills3) ~= "number" or kills3 ~= kills3 then
        kills = 0
    else
        kills = kills3
    end

    local kills4 = a20.kills

    if type(kills4) ~= "number" or kills4 ~= kills4 then
        kills2 = 0
    else
        kills2 = kills4
    end

    if kills ~= kills2 then
        return kills2 < kills
    end

    local deaths3 = a19.deaths

    if type(deaths3) ~= "number" or deaths3 ~= deaths3 then
        deaths = 0
    else
        deaths = deaths3
    end

    local deaths4 = a20.deaths

    if type(deaths4) ~= "number" or deaths4 ~= deaths4 then
        deaths2 = 0
    else
        deaths2 = deaths4
    end

    if deaths ~= deaths2 then
        return deaths < deaths2
    end

    local stepAt3 = a19.stepAt

    if type(stepAt3) ~= "number" or stepAt3 ~= stepAt3 then
        stepAt = 0
    else
        stepAt = stepAt3
    end

    local stepAt4 = a20.stepAt

    if type(stepAt4) ~= "number" or stepAt4 ~= stepAt4 then
        stepAt2 = 0
    else
        stepAt2 = stepAt4
    end

    if stepAt ~= stepAt2 then
        return stepAt < stepAt2
    end

    return tostring(a19.id) < tostring(a20.id)
end

function v1.Standings(a37)
    --[[
      name: Standings
      line: 160
      upvalues:
        v1 (copy, index: 1)
    ]]
    local values = table.clone(a37)
    table.sort(values, v1.Better)

    return values
end

local v39 = {"1ST", "2ND", "3RD"}

function v1.Ordinal(key)
    --[[
      name: Ordinal
      line: 167
      upvalues:
        v39 (copy, index: 1)
    ]]
    return v39[key] or tostring(key) .. "TH"
end

return v1