local v1 = {
    WIN = 30,
    LOSS = -30,
    CLIMB_FROM = 400,
    WIN_FALL = 200,
    LOSS_RISE = 90,
    WIN_MIN = 12,
    LOSS_MAX = -60,
    GATE_TOP = 4,
    START = 1792195200,
    PER_DAY_MAX = 150,
    PARTY_UNRANKED_GAP = 1000,
    PARTY_UNRANKED_GAP_TOP = 2000,
    PARTY_CUT_FROM = 400,
    PARTY_CUT_MIN = 0.5,
    LADDER = table.freeze(
        {
            table.freeze({id = "bronze", name = "Bronze", trophies = 0, items = table.freeze({})}),
            table.freeze({id = "silver", name = "Silver", trophies = 60, items = table.freeze({"harpoon", "beehive", "longbow"})}),
            table.freeze({id = "gold", name = "Gold", trophies = 200, items = table.freeze({"twin_hatchets", "bronze_armor", "musket"})}),
            table.freeze({id = "platinum", name = "Platinum", trophies = 400, items = table.freeze({"gauntlets", "katana"})}),
            table.freeze({id = "diamond", name = "Diamond", trophies = 700, items = table.freeze({"scythe"})}),
            table.freeze({id = "master", name = "Master", trophies = 1100, items = table.freeze({})}),
            table.freeze({id = "grandmaster", name = "Grandmaster", trophies = 1600, items = table.freeze({})}),
            table.freeze({id = "immortal", name = "Immortal", trophies = 2200, items = table.freeze({})})
        }
    )
}
local v2 = {}

for v3, v4 in v1.LADDER do
    for _, item in v4.items do
        v2[item] = v3
    end
end

local function num(a8, a9)
    --[[
      name: num
      line: 97
    ]]
    if type(a8) == "number" and a8 == a8 and a8 ~= math.huge and a8 ~= -math.huge then
        return a8
    end

    return a9
end

function v1.Count()
    --[[
      name: Count
      line: 101
      upvalues:
        v1 (copy, index: 1)
    ]]
    return #v1.LADDER
end

function v1.Get(a10)
    --[[
      name: Get
      line: 105
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v11

    if type(a10) ~= "number" or a10 ~= a10 or a10 == math.huge or a10 == -math.huge then
        v11 = 1
    else
        v11 = a10
    end

    local clampedValue = math.clamp(math.floor(v11), 1, #v1.LADDER)

    return v1.LADDER[clampedValue]
end

function v1.RankOf(a13)
    --[[
      name: RankOf
      line: 110
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v14

    if type(a13) ~= "number" or a13 ~= a13 or a13 == math.huge or a13 == -math.huge then
        v14 = 0
    else
        v14 = a13
    end

    local v15 = 1

    for v16, v17 in v1.LADDER do
        if v17.trophies <= v14 then
            v15 = v16
        end
    end

    return v15
end

function v1.Floor(a18)
    --[[
      name: Floor
      line: 121
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v19
    local get = v1.Get

    if type(a18) ~= "number" or a18 ~= a18 or a18 == math.huge or a18 == -math.huge then
        v19 = 1
    else
        v19 = a18
    end

    return get((math.min(math.floor(v19), v1.GATE_TOP))).trophies
end

function v1.Steps(a21)
    --[[
      name: Steps
      line: 125
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v22

    if type(a21) ~= "number" or a21 ~= a21 or a21 == math.huge or a21 == -math.huge then
        v22 = 0
    else
        v22 = a21
    end

    local v23 = math.max(0, v22 - v1.CLIMB_FROM)

    return math.max(v1.WIN_MIN, (math.floor((v1.WIN - (v23 / v1.WIN_FALL)) + 0.5))), (math.max(v1.LOSS_MAX, -math.floor((-v1.LOSS + (v23 / v1.LOSS_RISE)) + 0.5)))
end

function v1.Apply(a24, a25, a26, a27, a28)
    --[[
      name: Apply
      line: 137
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v29
    local v30

    if type(a24) ~= "number" or a24 ~= a24 or a24 == math.huge or a24 == -math.huge then
        v29 = 0
    else
        v29 = a24
    end

    local v31 = math.max(0, (math.floor(v29)))

    if type(a25) ~= "number" or a25 ~= a25 or a25 == math.huge or a25 == -math.huge then
        v30 = 1
    else
        v30 = a25
    end

    local v32 = math.max(math.clamp(math.floor(v30), 1, #v1.LADDER), v1.RankOf(v31))

    if a26 == nil then
        return v31, 0, v32, false
    end

    local v33, v34
    local v35
    local v36
    v33, v34 = v1.Steps(v31)

    if type(a27) ~= "number" or a27 ~= a27 or a27 == math.huge or a27 == -math.huge then
        v35 = 1
    else
        v35 = a27
    end

    if v35 ~= 1 then
        v33 = math.max(1, (math.floor((v33 * v35) + 0.5)))
        v34 = math.floor((v34 * v35) + 0.5)
    end

    if type(a28) ~= "number" or a28 ~= a28 or a28 == math.huge or a28 == -math.huge then
        v36 = 1
    else
        v36 = a28
    end

    if v36 ~= 1 then
        v33 = math.max(1, (math.floor((v33 * v36) + 0.5)))
    end

    local v37 = if a26 then v33 else v34
    local v38 = v31 + v37
    local v39 = math.max(v38, v1.Floor(v32), 0)
    local v40 = math.max(v32, v1.RankOf(v39))
    local v41 = v39 - v31
    local v42 = not a26 and v38 < v39
    return v39, v41, v40, v42
end

function v1.PartyGapLimit(a43)
    --[[
      name: PartyGapLimit
      line: 163
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v44

    if type(a43) ~= "number" or a43 ~= a43 or a43 == math.huge or a43 == -math.huge then
        v44 = 0
    else
        v44 = a43
    end

    if v1.LADDER[#v1.LADDER].trophies <= v44 then
        return v1.PARTY_UNRANKED_GAP_TOP
    end

    return v1.PARTY_UNRANKED_GAP
end

function v1.PartyUnranked(a45, a46)
    --[[
      name: PartyUnranked
      line: 168
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v47

    if type(a45) ~= "number" or a45 ~= a45 or a45 == math.huge or a45 == -math.huge then
        v47 = 0
    else
        v47 = a45
    end

    return v1.PartyGapLimit(a46) <= v47
end

function v1.PartyWinMult(a48, a49)
    --[[
      name: PartyWinMult
      line: 174
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v50

    if type(a48) ~= "number" or a48 ~= a48 or a48 == math.huge or a48 == -math.huge then
        v50 = 0
    else
        v50 = a48
    end

    if v50 < v1.PARTY_CUT_FROM then
        return 1
    end

    local clampedValue = math.clamp((v50 - v1.PARTY_CUT_FROM) / (v1.PartyGapLimit(a49) - v1.PARTY_CUT_FROM), 0, 1)

    return 1 - ((1 - v1.PARTY_CUT_MIN) * clampedValue)
end

function v1.ItemRank(key)
    --[[
      name: ItemRank
      line: 183
      upvalues:
        v2 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return 1
    end

    return v2[key] or 1
end

function v1.Allows(a53, a54)
    --[[
      name: Allows
      line: 187
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v55
    local v56 = v1.ItemRank(a54)

    if type(a53) ~= "number" or a53 ~= a53 or a53 == math.huge or a53 == -math.huge then
        v55 = 1
    else
        v55 = a53
    end

    return v56 <= math.floor(v55)
end

function v1.NewItems(a57, a58)
    --[[
      name: NewItems
      line: 191
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v59
    local v60
    local v61 = {}

    if type(a57) ~= "number" or a57 ~= a57 or a57 == math.huge or a57 == -math.huge then
        v59 = 1
    else
        v59 = a57
    end

    local flooredValue = math.floor(v59)

    if type(a58) ~= "number" or a58 ~= a58 or a58 == math.huge or a58 == -math.huge then
        v60 = 1
    else
        v60 = a58
    end

    local flooredValue2 = math.floor(v60)

    for index = math.max(1, flooredValue + 1), math.min(#v1.LADDER, flooredValue2) do
        for _, item in v1.LADDER[index].items do
            table.insert(v61, item)
        end
    end

    return v61
end

function v1.Progress(a67)
    --[[
      name: Progress
      line: 203
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v68

    if type(a67) ~= "number" or a67 ~= a67 or a67 == math.huge or a67 == -math.huge then
        v68 = 0
    else
        v68 = a67
    end

    local v69 = math.max(0, v68)
    local v70 = v1.RankOf(v69)
    local v71 = v1.LADDER[v70]
    local v72 = v1.LADDER[v70 + 1]
    local v73 = v69 - v71.trophies

    if v72 then
        return v70, v73, v72.trophies - v71.trophies
    end

    return v70, v73, nil
end

function v1.PlausibleMax(a74)
    --[[
      name: PlausibleMax
      line: 211
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v75
    local start = v1.START

    if type(a74) ~= "number" or a74 ~= a74 or a74 == math.huge or a74 == -math.huge then
        v75 = start
    else
        v75 = a74
    end

    return (math.floor((math.max(0, (v75 - v1.START) / 86400) + 1) * v1.PER_DAY_MAX))
end

v1.REWARD_GOLDEN_FROM = 5
v1.LEAD = 0.2

function v1.Lead(a77: number, a78)
    --[[
      name: Lead
      line: 228
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v79 = math.max(0, (math.floor(a77)))
    return (math.max(0, (math.min(math.ceil(v79 * v1.LEAD), (v79 - math.max(0, (math.floor((a78 or 0))))) - 1))))
end

function v1.RewardKind(a80)
    --[[
      name: RewardKind
      line: 233
      upvalues:
        v1 (copy, index: 1)
    ]]
    if v1.REWARD_GOLDEN_FROM <= a80 then
        return "golden"
    end

    return "victory"
end

v1.SEASON_RESET = table.freeze({season = "s1", T0 = 700, scale = 800, target = 3500, top = 18484})

function v1.SeasonCurve(a81)
    --[[
      name: SeasonCurve
      line: 249
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v82 = a81 or v1.SEASON_RESET
    return (v82.target - v82.T0) / math.log(1 + (math.max(1, v82.top - v82.T0) / v82.scale))
end

function v1.SeasonCompress(a83, a84)
    --[[
      name: SeasonCompress
      line: 255
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v85
    local v86 = a84 or v1.SEASON_RESET

    if type(a83) ~= "number" or a83 ~= a83 or a83 == math.huge or a83 == -math.huge then
        v85 = 0
    else
        v85 = a83
    end

    local maxValue = math.max(0, (math.floor(v85)))

    if maxValue <= v86.T0 then
        return maxValue
    end

    return (math.clamp(math.floor(v86.T0 + (v1.SeasonCurve(v86) * math.log(1 + ((maxValue - v86.T0) / v86.scale)))), v86.T0, maxValue))
end

v1.SEASON_REWARD_MIN_MATCHES = 10
v1.SEASON_TITLE_FROM = 2
v1.SEASON_BANNER_FROM = 5

function v1.SeasonRewards(a88, a89)
    --[[
      name: SeasonRewards
      line: 279
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v90

    if type(a89) ~= "number" or a89 ~= a89 or a89 == math.huge or a89 == -math.huge then
        v90 = 0
    else
        v90 = a89
    end

    local clampedValue = math.clamp(math.floor(v90), 0, #v1.LADDER)
    local v92 = {}

    if clampedValue < v1.SEASON_TITLE_FROM then
        return v92
    end

    local id = a88 .. "_" .. v1.LADDER[clampedValue].id
    table.insert(v92, {kind = "title", id = id})

    if v1.SEASON_BANNER_FROM <= clampedValue then
        table.insert(v92, {kind = "banner", id = id})
    end

    if clampedValue == #v1.LADDER then
        table.insert(v92, {kind = "badge", id = id})
    end

    return v92
end

function v1.SeasonRewardName(text: string)
    --[[
      name: SeasonRewardName
      line: 297
      upvalues:
        v1 (copy, index: 1)
    ]]
    if type(text) ~= "string" then
        return ""
    end

    local text2, v96 = string.match(text, "^(%w+)_(%w+)$")
    if not text2 then
        return string.upper(text)
    end

    for _, v98 in v1.LADDER do
        if v98.id == v96 then
            return string.upper(text2) .. " " .. string.upper(v98.name)
        end
    end

    return string.upper(text2 .. " " .. v96)
end

return table.freeze(v1)