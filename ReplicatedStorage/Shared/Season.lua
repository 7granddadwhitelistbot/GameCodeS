local function BonusResetsIn(a2)
    --[[
      name: BonusResetsIn
      line: 350
    ]]
    local v3 = a2 or os.time()
    return (((v3 // 86400) + 1) * 86400) - v3
end

local function Day(a5)
    --[[
      name: Day
      line: 338
    ]]
    local v6 = a5 or os.time()
    return v6 // 86400
end

local function TimeLeftText(a8: number)
    --[[
      name: TimeLeftText
      line: 298
    ]]
    local v9 = math.max(0, (math.floor(a8)))
    local v10 = v9 // 86400
    local v11 = v9 % 86400 // 3600
    local v12 = v9 % 3600 // 60

    if 0 < v10 then
        return string.format("%dd %dh", v10, v11)
    end

    if 0 < v11 then
        return string.format("%dh %dm", v11, v12)
    end

    local stringFormat = string.format
    local v14 = not (0 < v9) and 0 or 1

    return stringFormat("%dm", (math.max(v12, v14)))
end

local function PlayedWithOthers(a16, a17)
    --[[
      name: PlayedWithOthers
      line: 90
    ]]
    local v18 = a16 or {}

    for v19 in v18 do
        if v19 ~= a17 then
            return true
        end
    end

    return false
end

local workspace = game:GetService("Workspace")
local v21 = {}
local color3FromRGB = Color3.fromRGB
v21.COLORS = {Night = color3FromRGB(14, 22, 52), NightHi = color3FromRGB(30, 46, 98), Aurora = color3FromRGB(118, 236, 196), AuroraViolet = color3FromRGB(170, 140, 255), Gold = color3FromRGB(255, 202, 84), GoldDark = color3FromRGB(150, 96, 20), Ice = color3FromRGB(200, 232, 255)}
v21.XP = {match = 15, win = 15, mvp = 5, bonus = 200, bonusMatches = 6, daily = 150, weeklyMin = 400, weeklyMax = 800, boostMult = 2}
v21.BOT_MATCH_RANKS = 2
v21.PlayedWithOthers = PlayedWithOthers
v21.BOT_MATCH_NEWBIE_MATCHES = 30

function v21.MatchPays(a23, a24, a25)
    --[[
      name: MatchPays
      line: 104
      upvalues:
        v21 (copy, index: 1)
    ]]
    if a24 then
        return true
    end

    local number = tonumber(a23) or 1

    if number ~= number then
        number = 1
    end

    local number2 = tonumber(a25) or 0

    if number2 ~= number2 then
        number2 = 0
    end

    local v28 = false
    local flooredValue = math.floor(number)

    if flooredValue <= v21.BOT_MATCH_RANKS then
        v28 = number2 < v21.BOT_MATCH_NEWBIE_MATCHES
    end

    return v28
end

v21.DUPLICATE_TICKETS = {common = 1, rare = 2, legendary = 4, mythical = 8, exclusive = 8, rank = 4}
local v30 = nil

local function cosmetics()
    --[[
      name: cosmetics
      line: 127
      upvalues:
        v30 (ref, index: 1)
    ]]
    if v30 == nil then
        local parent = script.Parent
        local cosmetics = parent and parent:FindFirstChild("Cosmetics")

        local success, Cosmetics = pcall(
            function()
                --[[
                  line: 131
                  upvalues:
                    cosmetics (copy, index: 1)
                ]]
                local cosmetics2 = cosmetics
                return require(cosmetics2)
            end
        )

        if not success or type(Cosmetics) ~= "table" then
            v30 = false
        else
            v30 = Cosmetics
        end
    end

    return v30 or nil
end

v21.BANNERS = setmetatable(
    {},
    {
        __index = (function(self, key)
            --[[
              name: __index
              line: 139
              upvalues:
                cosmetics (copy, index: 1)
            ]]
            local v39 = cosmetics()
            return if const v40 = v39 and v39.Banner(key) then {name = v40.name, color = v40.accent} else nil
        end)
    }
)

v21.TITLES = setmetatable(
    {},
    {
        __index = (function(self, key)
            --[[
              name: __index
              line: 146
              upvalues:
                cosmetics (copy, index: 1)
            ]]
            local v43 = cosmetics()
            return if const v44 = v43 and v43.Title(key) then v44.text else nil
        end)
    }
)

local function R(kind, a47, fallback)
    --[[
      name: R
      line: 155
    ]]
    if kind ~= "tickets" and kind ~= "shards" and kind ~= "xpBoost" then
        return {kind = kind, id = a47, fallback = fallback}
    end

    return {kind = kind, amount = a47}
end

local function Placeholder(id, amount)
    --[[
      name: Placeholder
      line: 162
    ]]
    return {kind = "skin", id = id, fallback = {kind = "tickets", amount = amount}}
end

local v52 = {free = {kind = "shards", amount = 5}, premium = {kind = "skin", id = "hearthfire_spear_holly", fallback = {kind = "tickets", amount = 2}}}
local v53 = {free = {kind = "shards", amount = 10}, premium = {kind = "skin", id = "hearthfire_war_club_yule", fallback = {kind = "tickets", amount = 3}}}
local v54 = {free = {kind = "shards", amount = 15}, premium = {kind = "skin", id = "aurora_obsidian_dagger_starlight", fallback = {kind = "tickets", amount = 3}}}
local v55 = {free = {kind = "shards", amount = 15}, premium = {kind = "skin", id = "hearthfire_battle_axe_ember", fallback = {kind = "tickets", amount = 5}}}
local current = {id = "s1", name = "LONG NIGHT", number = 1, startsAt = 1797008400, endsAt = 1800032400, levels = 40, xpPerLevel = 1150, premiumProduct = "pass_s1", premiumPrice = 399, premiumTickets = 79, lobbyTheme = "winter", crates = {{id = "longnight", offset = 0}, {id = "hearthfire", offset = 0}, {id = "aurora", offset = 604800}}}
current.rewards = {
    [1] = {free = {kind = "shards", amount = 5}, premium = {kind = "skin", id = "twin_hatchets_cold_iron", fallback = nil}},
    [2] = {free = {kind = "shards", amount = 5}, premium = {kind = "shards", amount = 20}},
    [3] = {free = {kind = "tickets", amount = 1}, premium = {kind = "tickets", amount = 1}},
    [4] = {free = {kind = "shards", amount = 5}, premium = {kind = "banner", id = "s1_frost", fallback = nil}},
    [5] = {free = {kind = "shards", amount = 5}, premium = {kind = "xpBoost", amount = 5}},
    [6] = {free = {kind = "tickets", amount = 1}, premium = {kind = "shards", amount = 20}},
    [7] = {free = {kind = "shards", amount = 5}, premium = {kind = "shards", amount = 20}},
    [8] = v52,
    [9] = {free = {kind = "tickets", amount = 1}, premium = {kind = "tickets", amount = 1}},
    [10] = {free = {kind = "shards", amount = 5}, premium = {kind = "skin", id = "crossbow_hearth", fallback = nil}},
    [11] = {free = {kind = "shards", amount = 5}, premium = {kind = "shards", amount = 25}},
    [12] = {free = {kind = "banner", id = "s1_longnight", fallback = nil}, premium = {kind = "title", id = "s1_nightwalker", fallback = nil}},
    [13] = {free = {kind = "shards", amount = 5}, premium = {kind = "shards", amount = 30}},
    [14] = {free = {kind = "shards", amount = 10}, premium = {kind = "tickets", amount = 1}},
    [15] = {free = {kind = "tickets", amount = 1}, premium = {kind = "skin", id = "bronze_sword_tundra", fallback = nil}},
    [16] = {free = {kind = "shards", amount = 10}, premium = {kind = "tickets", amount = 1}},
    [17] = {free = {kind = "shards", amount = 10}, premium = {kind = "xpBoost", amount = 5}},
    [18] = {free = {kind = "tickets", amount = 1}, premium = {kind = "banner", id = "s1_aurora", fallback = nil}},
    [19] = {free = {kind = "shards", amount = 10}, premium = {kind = "tickets", amount = 1}},
    [20] = {free = {kind = "shards", amount = 10}, premium = {kind = "skin", id = "katana_rime", fallback = nil}},
    [21] = {free = {kind = "skin", id = "short_bow_birch", fallback = nil}, premium = {kind = "shards", amount = 30}},
    [22] = {free = {kind = "shards", amount = 10}, premium = {kind = "shards", amount = 40}},
    [23] = v53,
    [24] = {free = {kind = "tickets", amount = 2}, premium = {kind = "tickets", amount = 1}},
    [25] = {free = {kind = "shards", amount = 10}, premium = {kind = "title", id = "s1_frostborn", fallback = nil}},
    [26] = {free = {kind = "shards", amount = 10}, premium = {kind = "shards", amount = 30}},
    [27] = {free = {kind = "tickets", amount = 2}, premium = {kind = "tickets", amount = 1}},
    [28] = v54,
    [29] = {free = {kind = "shards", amount = 15}, premium = {kind = "shards", amount = 50}},
    [30] = {free = {kind = "title", id = "s1_longnight", fallback = nil}, premium = {kind = "skin", id = "blunderbuss_glacier", fallback = nil}},
    [31] = {free = {kind = "shards", amount = 15}, premium = {kind = "shards", amount = 35}},
    [32] = {free = {kind = "shards", amount = 15}, premium = {kind = "tickets", amount = 1}},
    [33] = {free = {kind = "tickets", amount = 2}, premium = {kind = "banner", id = "s1_wolf", fallback = nil}},
    [34] = v55,
    [35] = {free = {kind = "shards", amount = 15}, premium = {kind = "tickets", amount = 1}},
    [36] = {free = {kind = "tickets", amount = 2}, premium = {kind = "tickets", amount = 1}},
    [37] = {free = {kind = "shards", amount = 15}, premium = {kind = "xpBoost", amount = 10}},
    [38] = {free = {kind = "shards", amount = 15}, premium = {kind = "tickets", amount = 2}},
    [39] = {free = {kind = "tickets", amount = 2}, premium = {kind = "title", id = "s1_legend", fallback = nil}},
    [40] = {free = {kind = "skin", id = "flintlock_scrimshaw", fallback = nil}, premium = {kind = "skin", id = "musket_winter_wolf", fallback = nil}}
}
v21.CURRENT = current
local v57 = {}
v57[v21.CURRENT.id] = v21.CURRENT

function v21.StartsAt()
    --[[
      name: StartsAt
      line: 246
      upvalues:
        workspace (copy, index: 1)
        v21 (copy, index: 2)
    ]]
    local seasonStart = workspace:GetAttribute("SeasonStart")

    if type(seasonStart) == "number" and seasonStart == seasonStart and 0 < seasonStart then
        return (math.floor(seasonStart))
    end

    return v21.CURRENT.startsAt
end

function v21.EndsAt()
    --[[
      name: EndsAt
      line: 254
      upvalues:
        v21 (copy, index: 1)
    ]]
    return v21.StartsAt() + 3024000
end

function v21.Get()
    --[[
      name: Get
      line: 259
      upvalues:
        v21 (copy, index: 1)
    ]]
    local current = v21.CURRENT
    local startsAt = v21.StartsAt()
    current.startsAt = startsAt
    current.endsAt = startsAt + 3024000

    for _, crate in current.crates do
        crate.at = startsAt + (crate.offset or 0)
    end

    return current
end

function v21.Def(key)
    --[[
      name: Def
      line: 270
      upvalues:
        v21 (copy, index: 1)
        v57 (copy, index: 2)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    if key == v21.CURRENT.id then
        return v21.Get()
    end

    return v57[key]
end

local function clock(a65)
    --[[
      name: clock
      line: 280
    ]]
    return a65 or os.time()
end

function v21.Phase(a66)
    --[[
      name: Phase
      line: 284
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v67 = a66 or os.time()

    if v67 < v21.StartsAt() then
        return "soon"
    end

    if v21.EndsAt() <= v67 then
        return "ended"
    end

    return "live"
end

function v21.TimeLeft(a68)
    --[[
      name: TimeLeft
      line: 294
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v69 = v21.EndsAt()
    local v70 = a68 or os.time()

    return (math.max(0, v69 - v70))
end

v21.TimeLeftText = TimeLeftText

function v21.LevelOf(a71: number)
    --[[
      name: LevelOf
      line: 309
      upvalues:
        v21 (copy, index: 1)
    ]]
    local current = v21.CURRENT
    return (math.clamp(math.floor(math.max(0, a71) / current.xpPerLevel) + 1, 1, current.levels))
end

function v21.XpForLevel(a73: number)
    --[[
      name: XpForLevel
      line: 314
      upvalues:
        v21 (copy, index: 1)
    ]]
    return (math.clamp(a73, 1, v21.CURRENT.levels) - 1) * v21.CURRENT.xpPerLevel
end

function v21.Progress(a74: number)
    --[[
      name: Progress
      line: 318
      upvalues:
        v21 (copy, index: 1)
    ]]
    local current = v21.CURRENT
    local v76 = v21.LevelOf(a74)

    if current.levels <= v76 then
        return 0, 0, v76
    end

    return math.max(0, a74) - v21.XpForLevel(v76), current.xpPerLevel, v76
end

function v21.CrateState(a77, a78)
    --[[
      name: CrateState
      line: 327
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v79 = v21.Get()

    for _, crate in v79.crates do
        if crate.id == a77 then
            local v82 = a78 or os.time()
            local v83 = not (crate.at <= v82) and "soon" or "open"

            return v83, crate.at
        end
    end

    return "soon", math.huge
end

v21.Day = Day

function v21.BonusLeft(a84, a85)
    --[[
      name: BonusLeft
      line: 342
      upvalues:
        v21 (copy, index: 1)
    ]]
    local bonusMatches = v21.XP.bonusMatches

    if type(a84) == "table" and a84.bonusDay == v21.Day(a85) then
        return (math.clamp(bonusMatches - (tonumber(a84.bonusN) or 0), 0, bonusMatches))
    end

    return bonusMatches
end

v21.BonusResetsIn = BonusResetsIn

function v21.TakeBonus(a87, a88)
    --[[
      name: TakeBonus
      line: 356
      upvalues:
        v21 (copy, index: 1)
    ]]
    local bonusDay = v21.Day(a88)

    if a87.bonusDay ~= bonusDay then
        a87.bonusDay = bonusDay
        a87.bonusN = 0
    end

    local bonusN = a87.bonusN

    if v21.XP.bonusMatches <= bonusN then
        return nil
    end

    a87.bonusN += 1

    return a87.bonusN
end

function v21.Reward(rewardKey, a92, a93)
    --[[
      name: Reward
      line: 368
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v94 = a93 or v21.CURRENT
    local reward = v94.rewards[rewardKey]
    if not reward then
        return nil
    end

    if a92 == "premium" then
        return reward.premium
    end

    if a92 == "free" then
        return reward.free
    end

    return nil
end

local v96 = nil

function v21.FreeLevels()
    --[[
      name: FreeLevels
      line: 378
      upvalues:
        v96 (ref,  index: 1)
        v21 (copy, index: 2)
    ]]
    if not v96 then
        local v97 = {}

        for rewardKey = 1, v21.CURRENT.levels do
            if v21.CURRENT.rewards[rewardKey] and v21.CURRENT.rewards[rewardKey].free then
                table.insert(v97, rewardKey)
            end
        end

        v96 = v97
    end

    return v96
end

local v99 = nil

local function skins()
    --[[
      name: skins
      line: 393
      upvalues:
        v99 (ref, index: 1)
    ]]
    if v99 == nil then
        local parent = script.Parent
        local skins = parent and parent:FindFirstChild("Skins")

        local success, Skins = pcall(
            function()
                --[[
                  line: 397
                  upvalues:
                    skins (copy, index: 1)
                ]]
                local skins2 = skins
                return require(skins2)
            end
        )

        if not success or type(Skins) ~= "table" then
            v99 = false
        else
            v99 = Skins
        end
    end

    return v99 or nil
end

v21.SkinsModule = skins

function v21.Resolve(a106)
    --[[
      name: Resolve
      line: 407
      upvalues:
        skins (copy, index: 1)
    ]]
    if not a106 then
        return nil
    end

    if a106.kind == "skin" then
        local v107 = skins()
        if not v107 then
            return a106.fallback or {kind = "tickets", amount = 2}
        end

        if not a106.id then
            return a106.fallback or {kind = "tickets", amount = 2}
        end

        if not v107.Get(a106.id) then
            return a106.fallback or {kind = "tickets", amount = 2}
        end
    end

    return a106
end

local function plural(flooredValue: number, a110: string, a111: string)
    --[[
      name: plural
      line: 420
    ]]
    local v112
    local stringFormat = string.format
    local text = tostring(flooredValue)

    if flooredValue ~= 1 then
        v112 = a111
    else
        v112 = a110
    end

    return stringFormat("%s %s", text, v112)
end

function v21.RewardName(a115)
    --[[
      name: RewardName
      line: 424
      upvalues:
        v21 (copy, index: 1)
        plural (copy, index: 2)
        skins (copy, index: 3)
    ]]
    local v116 = v21.Resolve(a115)
    if not v116 then
        return ""
    end

    local flooredValue = math.floor((tonumber(v116.amount) or 0))

    if v116.kind == "tickets" then
        return plural(flooredValue, "TICKET", "TICKETS")
    end

    if v116.kind == "shards" then
        return plural(flooredValue, "SHARD", "SHARDS")
    end

    if v116.kind == "xpBoost" then
        return "2X SEASON XP"
    end

    if v116.kind == "skin" then
        local v118 = skins()
        return if const v119 = v118 and v118.Get(v116.id) then (string.upper(v119.name)) else (string.upper((tostring(v116.id))))
    end

    if v116.kind ~= "banner" then
        if v116.kind == "title" then
            return v21.TITLES[v116.id or ""] or "TITLE"
        end

        return string.upper(v116.kind)
    elseif const banner = v21.BANNERS[v116.id or ""] then
        return banner.name
    end

    return "BANNER"
end

function v21.RewardSub(a121)
    --[[
      name: RewardSub
      line: 449
      upvalues:
        v21 (copy, index: 1)
        skins (copy, index: 2)
    ]]
    local v122 = v21.Resolve(a121)
    if not v122 then
        return ""
    end

    if v122.kind == "skin" then
        local v123 = skins()
        v123 = v123 and v123.Get(v122.id)
        local v124 = not v123 and "" or string.upper(string.gsub(v123.weapon, "_", " "))

        return v124 .. " SKIN"
    end

    if v122.kind == "banner" then
        return "BANNER"
    end

    if v122.kind == "title" then
        return "TITLE"
    end

    if v122.kind == "xpBoost" then
        return string.format("NEXT %d MATCHES", (math.floor(tonumber(v122.amount) or 0)))
    end

    if v122.kind == "shards" then
        return "ITEM SHARDS"
    end

    if v122.kind == "tickets" then
        return "CRATE TICKETS"
    end

    return ""
end

function v21.RewardRarity(a125)
    --[[
      name: RewardRarity
      line: 474
      upvalues:
        v21 (copy, index: 1)
        skins (copy, index: 2)
    ]]
    local v126 = v21.Resolve(a125)

    if not v126 or v126.kind ~= "skin" then
        return nil
    end

    local v127 = skins()
    v127 = v127 and v127.Get(v126.id)

    return v127 and v127.rarity
end

function v21.Fresh(a128)
    --[[
      name: Fresh
      line: 488
      upvalues:
        v21 (copy, index: 1)
    ]]
    return {xp = 0, premium = false, boost = 0, seen = 1, bonusDay = 0, bonusN = 0, id = a128 or v21.CURRENT.id, claimed = {free = {}, premium = {}}}
end

local function levelSet(a130, a131)
    --[[
      name: levelSet
      line: 492
    ]]
    local v132 = {}

    if type(a130) ~= "table" then
        return v132
    end

    for v133, v134 in a130 do
        local v135

        if type(v134) == "number" then
            v135 = v134
        else
            v135 = if v134 == true then tonumber(v133) else nil
        end

        if v135 then
            if v135 ~= v135 then
                continue
            end

            if not (1 <= v135) then
                continue
            end

            if v135 <= a131 and v135 % 1 == 0 then
                v132[v135] = true
            end
        end
    end

    return v132
end

function v21.SanitizeRecord(a136)
    --[[
      name: SanitizeRecord
      line: 508
      upvalues:
        v21 (copy, index: 1)
        levelSet (copy, index: 2)
    ]]
    if type(a136) ~= "table" or type(a136.id) ~= "string" or 16 < #a136.id then
        return v21.Fresh()
    end

    local v137
    local v139 = if const v138 = v21.Def(a136.id) then v138.levels else 100
    local number = tonumber(a136.xp) or 0
    local number2 = tonumber(a136.boost) or 0
    local number3 = tonumber(a136.seen) or 1
    local number4 = tonumber(a136.bonusDay) or 0
    local number5 = tonumber(a136.bonusN) or 0

    if type(a136.claimed) ~= "table" then
        v137 = {}
    else
        v137 = a136.claimed
    end

    local v145 = {id = a136.id, xp = if number == number then math.clamp(math.floor(number), 0, 1e+07) else 0}
    v145.premium = a136.premium == true
    v145.claimed = {free = levelSet(v137.free, v139), premium = levelSet(v137.premium, v139)}
    v145.boost = number2 ~= number2 and 0 or math.clamp(math.floor(number2), 0, 1000)
    v145.seen = number3 ~= number3 and 1 or math.clamp(math.floor(number3), 1, v139)
    v145.bonusDay = number4 ~= number4 and 0 or math.clamp(math.floor(number4), 0, 1e+06)
    v145.bonusN = number5 ~= number5 and 0 or math.clamp(math.floor(number5), 0, v21.XP.bonusMatches)
    return v145
end

local function levelList(a147)
    --[[
      name: levelList
      line: 532
    ]]
    local v148 = {}

    for v149 in a147 do
        table.insert(v148, v149)
    end

    table.sort(v148)

    return v148
end

function v21.Serialize(a150)
    --[[
      name: Serialize
      line: 542
    ]]
    local v151 = {claimed = nil, boost = nil, seen = nil, bonusDay = nil, bonusN = nil, id = a150.id, xp = a150.xp, premium = a150.premium}
    local claimed = {free = nil, premium = nil}
    local free = {}

    for v154 in a150.claimed.free do
        table.insert(free, v154)
    end

    table.sort(free)
    claimed.free = free
    local premium = {}

    for v156 in a150.claimed.premium do
        table.insert(premium, v156)
    end

    table.sort(premium)
    claimed.premium = premium
    v151.claimed = claimed
    v151.boost = a150.boost
    v151.seen = a150.seen
    v151.bonusDay = a150.bonusDay
    v151.bonusN = a150.bonusN

    return v151
end

function v21.Claimed(a157, a158, key)
    --[[
      name: Claimed
      line: 546
    ]]
    if not a157 then
        return false
    end

    local v160 = if a158 == "premium" then a157.claimed.premium else a157.claimed.free

    return v160[key] == true
end

function v21.Claimable(a161, key, key2)
    --[[
      name: Claimable
      line: 556
      upvalues:
        v21 (copy, index: 1)
    ]]
    if type(a161) ~= "table" or type(a161.claimed) ~= "table" or key ~= "free" and key ~= "premium" then
        return false
    end

    if type(key2) ~= "number" or key2 ~= key2 or key2 < 1 or v21.CURRENT.levels < key2 or key2 % 1 ~= 0 then
        return false
    end

    if v21.LevelOf((tonumber(a161.xp) or 0)) < key2 or v21.Reward(key2, key) == nil then
        return false
    end

    if key == "premium" and a161.premium ~= true then
        return false
    end

    local v164 = a161.claimed[key]
    local v165 = type(v164) == "table" and v164[key2] == true

    return not v165
end

function v21.Pending(a166)
    --[[
      name: Pending
      line: 574
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v167 = {}

    if type(a166) ~= "table" then
        return v167
    end

    for level = 1, v21.LevelOf((tonumber(a166.xp) or 0)) do
        for _, track in {"free", "premium"} do
            if v21.Claimable(a166, track, level) then
                table.insert(v167, {level = level, track = track})
            end
        end
    end

    return v167
end

v21.SHARD_STACK = 20
v21.SHARD_STACKS_MAX = 4

function v21.PlanShards(a171, a172, callback, a174)
    --[[
      name: PlanShards
      line: 596
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v175 = math.max(0, (math.floor((tonumber(a172) or 0))))
    local v176 = {}

    if v175 <= 0 then
        return v176, 0
    end

    local v177
    local v178
    local clampedValue = math.clamp(math.ceil(v175 / v21.SHARD_STACK), 1, v21.SHARD_STACKS_MAX)
    local v180 = {}

    for index = 1, clampedValue do
        local v182 = v175 // clampedValue
        local v183 = not (index <= v175 % clampedValue) and 0 or 1
        v180[index] = v182 + v183
    end

    local v184 = {}
    local v185 = 0
    local readIndex = 1

    while true do
        local v187
        local item

        if readIndex <= #v180 then
            v177 = (v180[readIndex] or 0) + v185
            v187 = 0

            for _, v190 in a171 do
                if not v184[v190.item] and 0 < callback(v190.item) then
                    v187 += v190.weight
                end
            end

            if v187 <= 0 then
                break
            end

            local v191 = a174:NextNumber() * v187
            item = nil

            for _, v193 in a171 do
                if not v184[v193.item] then
                    if not (0 < callback(v193.item)) then
                        continue
                    end

                    item = v193.item
                    v191 -= v193.weight

                    if v191 < 0 then
                        break
                    end
                end
            end

            local item2 = item
            v184[item2] = true
            local shards = math.min(v177, callback(item2))
            v185 = v177 - shards

            if 0 < shards then
                table.insert(v176, {item = item2, shards = shards})
            end

            readIndex += 1
        else
            if not (0 < v185) then
                return v176, 0
            end

            v177 = (v180[readIndex] or 0) + v185
            v187 = 0

            for _, v190 in a171 do
                if not v184[v190.item] and 0 < callback(v190.item) then
                    v187 += v190.weight
                end
            end

            if v187 <= 0 then
                break
            end

            local v191 = a174:NextNumber() * v187

            for _, v193 in a171 do
                if not v184[v193.item] then
                    if not (0 < callback(v193.item)) then
                        continue
                    end

                    item = v193.item
                    v191 -= v193.weight

                    if v191 < 0 then
                        break
                    end
                end
            end

            local item2 = item
            v184[item2] = true
            local shards = math.min(v177, callback(item2))
            v185 = v177 - shards

            if 0 < shards then
                table.insert(v176, {item = item2, shards = shards})
            end

            readIndex += 1
        end
    end

    v178 = v177

    for index = readIndex + 1, #v180 do
        v178 += v180[index]
    end

    return v176, v178
end

return v21