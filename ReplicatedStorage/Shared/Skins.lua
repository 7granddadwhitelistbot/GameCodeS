local result

local function S(id: string, weapon: string, name: string, rarity: string, a7)
    --[[
      name: S
      line: 147
    ]]
    local v8 = {crate = "frontier", id = id, weapon = weapon, name = name, rarity = rarity}
    local v9 = a7 or {}

    for v10, v11 in v9 do
        v8[v10] = v11
    end

    if v8.crate == false then
        v8.crate = nil
    end

    return v8
end

local replicatedStorage = game:GetService("ReplicatedStorage")
local v13 = {}
local color3FromRGB = Color3.fromRGB
v13.RARITIES = {
    {id = "common", name = "COMMON", chance = 0.58, refund = 10, rank = 1, color = color3FromRGB(150, 168, 188)},
    {id = "rare", name = "RARE", chance = 0.28, refund = 20, rank = 2, color = color3FromRGB(64, 148, 255)},
    {id = "legendary", name = "LEGENDARY", chance = 0.11, refund = 40, rank = 3, color = color3FromRGB(255, 186, 48)},
    {id = "mythical", name = "MYTHICAL", chance = 0.03, refund = 80, rank = 4, color = color3FromRGB(255, 64, 88)},
    {id = "exclusive", name = "LIMITED", chance = 0, refund = 0, rank = 5, color = color3FromRGB(170, 110, 255)},
    {id = "rank", name = "RANK", chance = 0, refund = 0, rank = 6, color = color3FromRGB(255, 206, 92)}
}
local v15 = {}

for _, rarity in v13.RARITIES do
    v15[rarity.id] = rarity
end

v13.SHOP = false
v13.CRATES_ON = true
v13.GUNGAME_REWARD = {wins = 5, skin = "crossbow_champion", humans = 1}
v13.CHALLENGES_ON = false
v13.CHALLENGES = {{id = "gungame", kind = "gungame", goal = 5, skin = "crossbow_champion", mode = "gungame", title = "WIN %d GUN GAMES", unit = "wins"}, {id = "elims100", kind = "elims", goal = 100, skin = "short_bow_huntsman", mode = "3v3", title = "GET %d ELIMINATIONS IN 3V3", unit = "eliminations"}, {id = "streak10", kind = "streak", goal = 10, skin = "bronze_sword_sovereign", mode = "3v3", title = "WIN %d 3V3 MATCHES IN A ROW", unit = "win streak", special = true}}
local v18 = {}
local v19 = {}

for _, challenge in v13.CHALLENGES do
    v18[challenge.id] = challenge
    v19[challenge.skin] = challenge
end

function v13.Challenge(key)
    --[[
      name: Challenge
      line: 122
      upvalues:
        v18 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v18[key]
end

function v13.ChallengeFor(key)
    --[[
      name: ChallengeFor
      line: 126
      upvalues:
        v19 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v19[key]
end

v13.DAILY_COUNT = 3
v13.DAILY_PRICE = {common = 150, rare = 300, legendary = 600}
v13.KEYS = {levelUp = 10, firstWin = 5, login = {5, 5, 5, 10, 10, 10, 25}}
v13.KEY_PACKS = {{key = "keys_100", keys = 100}, {key = "keys_250", keys = 250}, {key = "keys_550", keys = 550}, {key = "keys_1200", keys = 1200}}
local v24 = {
    S("musket_royal_guard", "musket", "Royal Guard", "legendary", {fx = "gold"}),
    S("musket_frostbite", "musket", "Frostbite", "mythical", {fx = "frost"}),
    S("musket_woodland", "musket", "Woodland", "common"),
    S("flintlock_ivory", "flintlock", "Ivory", "rare"),
    S("flintlock_gunslinger", "flintlock", "Gunslinger", "common"),
    S("blunderbuss_molten", "blunderbuss", "Molten", "mythical", {fx = "embers"}),
    S("blunderbuss_rustbucket", "blunderbuss", "Rustbucket", "common"),
    S("blunderbuss_dragon_jade", "blunderbuss", "Dragon Jade", "rare"),
    S("katana_oni", "katana", "Oni", "legendary", {fx = "oni"}),
    S("katana_moonlight", "katana", "Moonlight", "rare"),
    S("scythe_reaper", "scythe", "Reaper", "legendary", {fx = "void"}),
    S("scythe_harvest", "scythe", "Harvest", "common"),
    S("twin_hatchets_tiger", "twin_hatchets", "Tiger Claw", "rare"),
    S("twin_hatchets_northman", "twin_hatchets", "Northman", "common"),
    S("gauntlets_jade_fist", "gauntlets", "Jade Fist", "legendary", {fx = "gold"}),
    (S("gauntlets_crimson", "gauntlets", "Crimson", "rare")),
    S("musket_tanqr", "musket", "Thunderbird", "mythical", {crate = "tanqr", fx = "tqStorm"}),
    S("crossbow_tanqr", "crossbow", "Stormcaller", "mythical", {crate = "tanqr", fx = "tqStorm"}),
    S("flintlock_tanqr", "flintlock", "Voltage", "legendary", {crate = "tanqr", fx = "tqArc"}),
    S("blunderbuss_tanqr", "blunderbuss", "Thunderclap", "legendary", {crate = "tanqr", fx = "tqArc"}),
    S("short_bow_tanqr", "short_bow", "Arcline", "legendary", {crate = "tanqr", fx = "tqArc"}),
    S("katana_tanqr", "katana", "Surge", "rare", {crate = "tanqr", fx = "tqSpark"}),
    S("scythe_tanqr", "scythe", "Nightcurrent", "rare", {crate = "tanqr", fx = "tqSpark"}),
    S("bronze_sword_tanqr", "bronze_sword", "Static", "rare", {crate = "tanqr", fx = "tqSpark"}),
    S("gauntlets_tanqr", "gauntlets", "Shockwave", "rare", {crate = "tanqr", fx = "tqSpark"}),
    S("twin_hatchets_tanqr", "twin_hatchets", "Ozone", "common", {crate = "tanqr"}),
    S("war_club_tanqr", "war_club", "Thunderhead", "common", {crate = "tanqr"}),
    S("battle_axe_tanqr", "battle_axe", "Overcast", "common", {crate = "tanqr"}),
    S("spear_tanqr", "spear", "Lightning Rod", "common", {crate = "tanqr"}),
    S("obsidian_dagger_tanqr", "obsidian_dagger", "Fulgurite", "common", {crate = "tanqr"}),
    S("crossbow_champion", "crossbow", "Champion", "exclusive", {crate = false, reward = "gungame", fx = "gold"}),
    (S("bronze_sword_sovereign", "bronze_sword", "Sovereign", "exclusive", {crate = false, reward = "streak10", fx = "gold"})),
    S("short_bow_huntsman", "short_bow", "Huntsman", "exclusive", {crate = false, reward = "elims100"}),
    S("bronze_sword_rank_silver", "bronze_sword", "Wolf Fang", "rank", {crate = false, reward = "rank", rank = 2}),
    S("short_bow_rank_gold", "short_bow", "Sun Totem", "rank", {crate = false, reward = "rank", rank = 3}),
    S("musket_rank_platinum", "musket", "Turquoise", "rank", {crate = false, reward = "rank", rank = 4}),
    S("blunderbuss_rank_diamond", "blunderbuss", "Lapis", "rank", {crate = false, reward = "rank", rank = 5, fx = "lapis"}),
    S("katana_rank_master", "katana", "Shaman", "rank", {crate = false, reward = "rank", rank = 6, fx = "spirit"}),
    S("flintlock_rank_grandmaster", "flintlock", "Blood Oath", "rank", {crate = false, reward = "rank", rank = 7, fx = "bloodEmber"}),
    S("musket_rank_immortal", "musket", "Ancestor", "rank", {crate = false, reward = "rank", rank = 8, fx = "ancestor"}),
    S("short_bow_birch", "short_bow", "Birchbark", "common", {crate = "longnight"}),
    S("twin_hatchets_cold_iron", "twin_hatchets", "Cold Iron", "common", {crate = "longnight"}),
    S("obsidian_dagger_flint_knife", "obsidian_dagger", "Flint Knife", "common", {crate = "longnight"}),
    S("flintlock_scrimshaw", "flintlock", "Scrimshaw", "rare", {crate = "longnight"}),
    S("crossbow_hearth", "crossbow", "Hearth", "rare", {crate = "longnight"}),
    S("bronze_sword_tundra", "bronze_sword", "Tundra", "rare", {crate = "longnight"}),
    S("katana_rime", "katana", "Rime", "legendary", {crate = "longnight", fx = "snowfall"}),
    (S("blunderbuss_glacier", "blunderbuss", "Glacier", "legendary", {crate = "longnight", fx = "snowfall"})),
    S("musket_winter_wolf", "musket", "Winter Wolf", "mythical", {crate = "longnight", fx = "winterWolf"}),
    S("short_bow_rowan", "short_bow", "Rowan", "common", {crate = "hearthfire"}),
    S("flintlock_chestnut", "flintlock", "Chestnut", "common", {crate = "hearthfire"}),
    S("twin_hatchets_kindling", "twin_hatchets", "Kindling", "common", {crate = "hearthfire"}),
    S("musket_wassail", "musket", "Wassail", "rare", {crate = "hearthfire"}),
    S("gauntlets_bellringer", "gauntlets", "Bellringer", "rare", {crate = "hearthfire"}),
    S("bronze_sword_tempered", "bronze_sword", "Tempered", "rare", {crate = "hearthfire"}),
    S("blunderbuss_bellmouth", "blunderbuss", "Bellmouth", "legendary", {crate = "hearthfire", fx = "hearth"}),
    S("crossbow_bonfire", "crossbow", "Bonfire", "legendary", {crate = "hearthfire", fx = "hearth"}),
    S("scythe_yule_goat", "scythe", "Yule Goat", "mythical", {crate = "hearthfire", fx = "yuleGoat"}),
    S("hearthfire_war_club_yule", "war_club", "Yule Log", "common", {crate = "hearthfire"}),
    S("hearthfire_spear_holly", "spear", "Holly", "rare", {crate = false, reward = "season"}),
    S("hearthfire_battle_axe_ember", "battle_axe", "Ember", "legendary", {crate = false, reward = "season", fx = "hearth"}),
    S("flintlock_polar_night", "flintlock", "Polar Night", "common", {crate = "aurora"}),
    S("twin_hatchets_fjord", "twin_hatchets", "Fjord", "common", {crate = "aurora"}),
    (S("gauntlets_sealskin", "gauntlets", "Sealskin", "common", {crate = "aurora"})),
    S("short_bow_lodestar", "short_bow", "Lodestar", "rare", {crate = "aurora"}),
    S("musket_night_trail", "musket", "Night Trail", "rare", {crate = "aurora"}),
    S("katana_sky_veil", "katana", "Sky Veil", "legendary", {crate = "aurora", fx = "aurora"}),
    S("bronze_sword_starfall", "bronze_sword", "Starfall", "legendary", {crate = "aurora", fx = "starfall"}),
    S("crossbow_sky_stag", "crossbow", "Sky Stag", "mythical", {crate = "aurora", fx = "skyStag"}),
    (S("aurora_obsidian_dagger_starlight", "obsidian_dagger", "Starlight", "rare", {crate = false, reward = "season"}))
}
v13.SKINS = {}

for _, v26 in v24 do
    v13.SKINS[v26.id] = v26
end

v13.RANK_SKINS = {}
local v27 = {}

for _, v29 in v24 do
    if v29.reward == "rank" and v29.rank then
        table.insert(v13.RANK_SKINS, v29)
        v27[v29.rank] = v29
    end
end

table.sort(
    v13.RANK_SKINS,
    function(left, right)
        --[[
          line: 271
        ]]
        return (left.rank or 0) < (right.rank or 0)
    end
)

function v13.RankSkin(key)
    --[[
      name: RankSkin
      line: 274
      upvalues:
        v27 (copy, index: 1)
    ]]
    if type(key) ~= "number" then
        return nil
    end

    return v27[key]
end

v13.CRATES = {
    {id = "frontier", name = "FRONTIER CRATE", price = 100, blurb = "16 skins for the musket, flintlock, blunderbuss, katana, scythe, hatchets and gauntlets", retired = true, skins = {}, accent = color3FromRGB(255, 150, 60)},
    {id = "tanqr", name = "TANQR CRATE", price = 100, blurb = "Tanqr's Thunderbird skins: storm-scarred wood, lightning glow and the Thunderbird", robuxOnly = true, creatorOpens = 10, creatorUserId = 84743203, creatorWeapon = "katana_tanqr", retired = true, skins = {}, accent = color3FromRGB(35, 167, 199)},
    {id = "longnight", name = "LONG NIGHT CRATE", price = 100, comingSoon = true, blurb = "Winter skins: birch, bone, rime ice and the Winter Wolf", skins = {}, accent = color3FromRGB(150, 200, 245)},
    {id = "hearthfire", name = "HEARTHFIRE CRATE", price = 100, blurb = "Yule fire skins: red wool, brass bells, ember-cracked char and the Yule Goat", skins = {}, accent = color3FromRGB(232, 128, 58)},
    {id = "aurora", name = "AURORA CRATE", price = 100, blurb = "Northern lights skins: night-blue wood, labradorite, star metal and the Sky Stag", skins = {}, accent = color3FromRGB(122, 206, 176)}
}
local v33 = {}

for _, crate in v13.CRATES do
    v33[crate.id] = crate
end

local success
success, result = pcall(
    function()
        --[[
          line: 350
        ]]
        return game.PlaceId == require((script.Parent:WaitForChild("Config"))).STAGING_PLACE_ID
    end
)
local result2 = success and result == true
v13.STAGING = result2
v13.STAGING_OPEN = {}

if v13.STAGING then
    for v38 in v13.STAGING_OPEN do
        if const v39 = v33[v38] then
            v39.retired = nil
            v39.stagingTickets = true
        end
    end
end

for _, v41 in v24 do
    if const v42 = if v41.crate then v33[v41.crate] else nil then
        table.insert(v42.skins, v41.id)
    end
end

local success2, result3 = pcall(
    function()
        --[[
          line: 376
        ]]
        return if const skinAssets = script.Parent:FindFirstChild("SkinAssets") then (require(skinAssets)) else nil
    end
)

if success2 and type(result3) == "table" then
    for skinKey, tex in result3 do
        local skin = v13.SKINS[skinKey]

        if skin and type(tex) == "string" then
            skin.tex = tex
        end
    end
end

function v13.Obtainable(a49)
    --[[
      name: Obtainable
      line: 393
      upvalues:
        v33 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    if not a49 then
        return false
    end

    if a49.reward ~= nil then
        return a49.reward == "rank" or a49.reward == "season"
    end

    local v50
    local v51 = false

    if a49.rarity == "exclusive" then
        return false
    end

    local v52 = a49.crate and v33[a49.crate]

    if v13.SHOP then
        v51 = true
    else
        v50 = v13.CRATES_ON

        if v50 then
            v51 = true
        end
    end

    if v51 then
        v50 = v52 ~= nil and not v52.retired and not v52.disabled and v13.CrateState(v52.id) ~= "off"
    end

    return v50
end

function v13.RobuxOnly(key)
    --[[
      name: RobuxOnly
      line: 409
      upvalues:
        v33 (copy, index: 1)
    ]]
    local v54

    if type(key) ~= "string" then
        v54 = nil
    else
        v54 = v33[key]
    end

    return v54 ~= nil and v54.robuxOnly == true and (v54.stagingTickets ~= true)
end

function v13.Signature(key)
    --[[
      name: Signature
      line: 414
      upvalues:
        v33 (copy, index: 1)
    ]]
    local v56

    if type(key) ~= "string" then
        v56 = nil
    else
        v56 = v33[key]
    end

    return (v56 ~= nil) and (v56.robuxOnly == true)
end

function v13.CrateWithdrawn(key)
    --[[
      name: CrateWithdrawn
      line: 420
      upvalues:
        v33 (copy, index: 1)
    ]]
    local v58

    if type(key) ~= "string" then
        v58 = nil
    else
        v58 = v33[key]
    end

    return (v58 ~= nil) and (v58.retired == true or v58.disabled == true)
end

local result4 = nil

local function season()
    --[[
      name: season
      line: 430
      upvalues:
        result4 (ref, index: 1)
    ]]
    if result4 == nil then
        local season = script.Parent:FindFirstChild("Season")
        local success = false
        local result = nil

        if season then
            success, result = pcall(require, season)
        end

        if not success or type(result) ~= "table" then
            result4 = false
        else
            result4 = result
        end
    end

    return result4 or nil
end

function v13.CrateState(key, a65)
    --[[
      name: CrateState
      line: 441
      upvalues:
        v33 (copy, index: 1)
        v13 (copy, index: 2)
        result4 (ref,  index: 3)
    ]]
    local v66

    if type(key) ~= "string" then
        v66 = nil
    else
        v66 = v33[key]
    end

    if not v66 or #v66.skins == 0 or v66.retired or v66.disabled then
        return "off", nil
    end

    if v66.robuxOnly then
        local v67

        if v66.comingSoon or not v13.CRATES_ON and not v13.SHOP then
            v67 = "off"
        else
            v67 = "open"
        end

        return v67, nil
    end

    if result4 == nil then
        local season = script.Parent:FindFirstChild("Season")
        local success = false
        local result = nil

        if season then
            success, result = pcall(require, season)
        end

        if not success or type(result) ~= "table" then
            result4 = false
        else
            result4 = result
        end
    end

    local result = result4 or nil

    if result and type(result.Get) == "function" and type(result.CrateState) == "function" then
        local v72
        local v73 = false
        local success, result2 = pcall(result.Get)

        if success then
            if type(result2) ~= "table" then
                v73 = true
            elseif type(result2.crates) ~= "table" then
                v73 = true
            else
                v72 = result2.crates
            end
        else
            v73 = true
        end

        if v73 then
            v72 = {}
        end

        for _, v77 in v72 do
            if type(v77) == "table" and v77.id == v66.id then
                local crateState = result.CrateState
                local id = v66.id
                local v80 = a65 or os.time()
                local v81 = false
                local success2, result3, v84 = pcall(crateState, id, v80)

                if success2 then
                    if result3 ~= "open" and result3 ~= "soon" then
                        v81 = true
                    end
                else
                    v81 = true
                end

                if v81 then
                    return "off", nil
                end

                local result5 = result3

                if type(v84) ~= "number" then
                    return result5, nil
                end

                return result5, v84
            end
        end

        local v86 = v13.SHOP and not v66.comingSoon and "open" or "off"

        return v86, nil
    end

    if not v13.CRATES_ON and not v13.SHOP or v66.comingSoon then
        return "off", nil
    end

    return "open", nil
end

function v13.Get(skinKey)
    --[[
      name: Get
      line: 472
      upvalues:
        v13 (copy, index: 1)
    ]]
    if type(skinKey) ~= "string" then
        return nil
    end

    return v13.SKINS[skinKey]
end

function v13.Rarity(key)
    --[[
      name: Rarity
      line: 476
      upvalues:
        v15 (copy, index: 1)
    ]]
    return v15[key] or v15.common
end

function v13.Crate(key)
    --[[
      name: Crate
      line: 480
      upvalues:
        v33 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v33[key]
end

function v13.ForWeapon(a90)
    --[[
      name: ForWeapon
      line: 484
      upvalues:
        v24 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    local v91 = {}

    for _, v93 in v24 do
        if v93.weapon == a90 then
            table.insert(v91, v93)
        end
    end

    table.sort(
        v91,
        function(left, right)
            --[[
              line: 491
              upvalues:
                v13 (copy, index: 1)
            ]]
            local rank = v13.Rarity(left.rarity).rank
            local rank2 = v13.Rarity(right.rarity).rank

            if rank ~= rank2 then
                return rank2 < rank
            end

            return left.name < right.name
        end
    )

    return v91
end

function v13.Odds(key)
    --[[
      name: Odds
      line: 503
      upvalues:
        v33 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    local v99 = v33[key]
    local v100 = {}

    if not v99 or #v99.skins == 0 then
        return v100
    end

    local v101
    local v102 = {}

    for _, skinKey in v99.skins do
        if const skin = v13.SKINS[skinKey] then
            v102[skin.rarity] = v102[skin.rarity] or {}
            table.insert(v102[skin.rarity], skinKey)
        end
    end

    local v106 = 0
    v101 = v106

    for _, rarity in v13.RARITIES do
        if v102[rarity.id] then
            v101 += rarity.chance
        end
    end

    for _, rarity in v13.RARITIES do
        if const v111 = v102[rarity.id] then
            for _, v113 in v111 do
                v100[v113] = rarity.chance / v101 / #v111
            end
        end
    end

    return v100
end

function v13.Roll(a114, a115)
    --[[
      name: Roll
      line: 534
      upvalues:
        v13 (copy, index: 1)
    ]]
    local v116 = v13.Odds(a114)
    local v117 = {}

    for v118 in v116 do
        table.insert(v117, v118)
    end

    table.sort(v117)
    local v119 = a115:NextNumber()
    local v120 = 0
    local v121 = v120

    for _, v123 in v117 do
        v121 += v116[v123]

        if v119 < v121 then
            return v123
        end
    end

    return v117[#v117]
end

function v13.Day(a124)
    --[[
      name: Day
      line: 552
    ]]
    return (math.floor(a124 / 86400))
end

function v13.DailyPick(a125)
    --[[
      name: DailyPick
      line: 558
      upvalues:
        v24 (copy, index: 1)
        v33 (copy, index: 2)
        v13 (copy, index: 3)
    ]]
    local v126 = {}

    for _, v128 in v24 do
        local v129 = if v128.crate then v33[v128.crate] else nil

        if v128.rarity ~= "mythical" then
            if not v129 then
                continue
            end

            if v129.comingSoon then
                continue
            end

            if not v129.disabled and not v129.robuxOnly then
                table.insert(v126, v128.id)
            end
        end
    end

    table.sort(v126)
    local random = Random.new((a125 * 7919) + 13)
    local v131 = {}

    while #v131 < v13.DAILY_COUNT and 0 < #v126 do
        table.insert(v131, (table.remove(v126, random:NextInteger(1, #v126))))
    end

    return v131
end

function v13.DailyPrice(skinKey)
    --[[
      name: DailyPrice
      line: 575
      upvalues:
        v13 (copy, index: 1)
    ]]
    return if const skin = v13.SKINS[skinKey] then v13.DAILY_PRICE[skin.rarity] or 0 else 0
end

local function assets()
    --[[
      name: assets
      line: 581
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    return replicatedStorage:FindFirstChild("Assets")
end

function v13.Source(childName: string, a136, a137)
    --[[
      name: Source
      line: 587
      upvalues:
        replicatedStorage (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    local assets = replicatedStorage:FindFirstChild("Assets")
    if not assets then
        return nil
    end

    local weapons = assets:FindFirstChild("Weapons")
    local viewModels = assets:FindFirstChild("ViewModels")
    local v141 = v13.Get(a136)
    local v142 = a137 or v141 ~= nil and v141.weapon == childName and v141.base == "viewmodel"
    local instance = if v142 and viewModels then viewModels:FindFirstChild(childName) else nil

    return instance or weapons and weapons:FindFirstChild(childName)
end

local function seq(...)
    --[[
      name: seq
      line: 607
    ]]
    local v145 = {...}
    local v146 = {}

    for index = 1, #v145, 2 do
        table.insert(v146, NumberSequenceKeypoint.new(v145[index], v145[index + 1]))
    end

    return NumberSequence.new(v146)
end

v13.FX = {
    frost = {texture = "rbxassetid://121298090783218", rate = 26, accel = Vector3.new(0, -1.399999976158142, 0), light = 0.35, rot = 120, color = {color3FromRGB(140, 215, 255), color3FromRGB(70, 160, 240)}, life = {0.6, 1.1}, size = {0, 0.42, 0.5, 0.62, 1, 0}, speed = {0.4, 1.4}, aura = color3FromRGB(120, 210, 255)},
    embers = {texture = "rbxassetid://112265693545203", rate = 30, accel = Vector3.new(0, 5, 0), light = 0.4, rot = 0, color = {color3FromRGB(255, 170, 60), color3FromRGB(255, 80, 20)}, life = {0.5, 1}, size = {0, 0.5, 1, 0}, speed = {0.8, 2.6}, aura = color3FromRGB(255, 110, 30)},
    gold = {texture = "rbxassetid://121298090783218", rate = 9, accel = Vector3.new(0, 0, 0), light = 0.3, rot = 200, color = {color3FromRGB(255, 225, 120), color3FromRGB(255, 190, 60)}, life = {0.4, 0.7}, size = {0, 0, 0.5, 0.6, 1, 0}, speed = {0, 0.2}},
    oni = {texture = "rbxassetid://112265693545203", rate = 22, accel = Vector3.new(0, 3, 0), light = 0.35, rot = 0, color = {color3FromRGB(255, 60, 60), color3FromRGB(150, 20, 40)}, life = {0.5, 0.9}, size = {0, 0.42, 1, 0}, speed = {0.4, 1.4}, aura = color3FromRGB(220, 30, 50)},
    void = {texture = "rbxassetid://120877893267841", rate = 16, accel = Vector3.new(0, 1.399999976158142, 0), light = 0.3, rot = 40, color = {color3FromRGB(170, 90, 255), color3FromRGB(80, 30, 160)}, life = {0.6, 1.2}, size = {0, 0.9, 1, 0}, speed = {0.2, 0.9}, aura = color3FromRGB(140, 70, 255)},
    lapis = {texture = "rbxassetid://121298090783218", rate = 10, accel = Vector3.new(0, 0, 0), light = 0.3, rot = 160, color = {color3FromRGB(150, 200, 255), color3FromRGB(70, 130, 230)}, life = {0.4, 0.8}, size = {0, 0, 0.5, 0.45, 1, 0}, speed = {0, 0.3}},
    spirit = {texture = "rbxassetid://120877893267841", rate = 12, accel = Vector3.new(0, 1.2000000476837158, 0), light = 0.3, rot = 40, color = {color3FromRGB(180, 130, 255), color3FromRGB(90, 40, 170)}, life = {0.7, 1.2}, size = {0, 0.5, 1, 0}, speed = {0.1, 0.6}, aura = color3FromRGB(130, 70, 230)},
    bloodEmber = {texture = "rbxassetid://112265693545203", rate = 10, accel = Vector3.new(0, 3, 0), light = 0.35, rot = 0, color = {color3FromRGB(255, 110, 60), color3FromRGB(150, 30, 20)}, life = {0.5, 1}, size = {0, 0.28, 1, 0}, speed = {0.3, 1}, aura = color3FromRGB(190, 40, 30)},
    ancestor = {texture = "rbxassetid://121298090783218", rate = 9, accel = Vector3.new(0, 0.6000000238418579, 0), light = 0.3, rot = 200, color = {color3FromRGB(255, 225, 130), color3FromRGB(190, 140, 255)}, life = {0.5, 0.9}, size = {0, 0, 0.5, 0.4, 1, 0}, speed = {0, 0.4}, aura = color3FromRGB(140, 80, 240)},
    snowfall = {texture = "rbxassetid://121298090783218", rate = 10, accel = Vector3.new(0, -0.800000011920929, 0), light = 0.2, rot = 60, color = {color3FromRGB(235, 242, 250), color3FromRGB(190, 215, 240)}, life = {0.8, 1.4}, size = {0, 0.14, 1, 0.06}, speed = {0.1, 0.3}},
    winterWolf = {texture = "rbxassetid://121298090783218", rate = 16, accel = Vector3.new(0, -0.6000000238418579, 0), light = 0.25, rot = 90, color = {color3FromRGB(235, 245, 255), color3FromRGB(160, 205, 245)}, life = {0.9, 1.6}, size = {0, 0.16, 1, 0.06}, speed = {0.2, 0.6}, aura = color3FromRGB(150, 200, 245)},
    hearth = {texture = "rbxassetid://112265693545203", rate = 7, accel = Vector3.new(0, 2.5999999046325684, 0), light = 0.35, rot = 0, color = {color3FromRGB(255, 160, 70), color3FromRGB(200, 70, 24)}, life = {0.6, 1.1}, size = {0, 0.22, 1, 0}, speed = {0.3, 0.9}},
    yuleGoat = {texture = "rbxassetid://112265693545203", rate = 14, accel = Vector3.new(0, 3, 0), light = 0.35, rot = 0, color = {color3FromRGB(255, 176, 80), color3FromRGB(214, 80, 30)}, life = {0.6, 1.2}, size = {0, 0.26, 1, 0}, speed = {0.3, 1.1}, aura = color3FromRGB(230, 120, 40)},
    aurora = {texture = "rbxassetid://120877893267841", rate = 9, accel = Vector3.new(0, 0.5, 0), light = 0.3, rot = 30, color = {color3FromRGB(120, 214, 176), color3FromRGB(140, 110, 220)}, life = {0.9, 1.6}, size = {0, 0.3, 0.5, 0.42, 1, 0}, speed = {0.05, 0.3}},
    starfall = {texture = "rbxassetid://121298090783218", rate = 8, accel = Vector3.new(0, -0.6000000238418579, 0), light = 0.3, rot = 180, color = {color3FromRGB(210, 222, 245), color3FromRGB(150, 175, 230)}, life = {0.4, 0.8}, size = {0, 0, 0.5, 0.32, 1, 0}, speed = {0, 0.25}},
    skyStag = {texture = "rbxassetid://120877893267841", rate = 10, accel = Vector3.new(0, 0.30000001192092896, 0), light = 0.3, rot = 20, color = {color3FromRGB(120, 214, 176), color3FromRGB(150, 120, 230)}, life = {1.6, 2.6}, size = {0, 0.22, 0.5, 0.34, 1, 0}, speed = {0.03, 0.18}, aura = color3FromRGB(100, 190, 160)},
    tqSpark = {texture = "rbxassetid://120877893267841", rate = 5, accel = Vector3.new(0, 0.4000000059604645, 0), light = 0.3, rot = 30, color = {color3FromRGB(35, 167, 199), color3FromRGB(0, 98, 143)}, life = {0.8, 1.4}, size = {0, 0.16, 0.5, 0.22, 1, 0}, speed = {0.05, 0.2}},
    tqArc = {texture = "rbxassetid://120877893267841", rate = 7, accel = Vector3.new(0, 0.5, 0), light = 0.3, rot = 40, color = {color3FromRGB(82, 194, 222), color3FromRGB(35, 167, 199)}, life = {0.7, 1.2}, size = {0, 0.18, 0.5, 0.24, 1, 0}, speed = {0.05, 0.25}, arcs = {rate = 6, color = {color3FromRGB(137, 217, 233), color3FromRGB(82, 194, 222)}}},
    tqStorm = {texture = "rbxassetid://120877893267841", rate = 10, accel = Vector3.new(0, 0.6000000238418579, 0), light = 0.3, rot = 40, color = {color3FromRGB(166, 226, 236), color3FromRGB(35, 167, 199)}, life = {0.8, 1.4}, size = {0, 0.2, 0.5, 0.28, 1, 0}, speed = {0.05, 0.3}, aura = color3FromRGB(0, 98, 143), arcs = {rate = 11, color = {color3FromRGB(137, 217, 233), color3FromRGB(82, 194, 222)}}, feathers = {rate = 3, color = {color3FromRGB(166, 226, 236), color3FromRGB(0, 98, 143)}}}
}

local function addFx(parent, fx, a151, a152: number)
    --[[
      name: addFx
      line: 682
      upvalues:
        v13 (copy, index: 1)
        seq (copy, index: 2)
    ]]
    local v153
    local v154 = v13.FX[fx]
    if not v154 then
        return
    end

    local v155 = math.max(a152, 0.05) / 4

    if a151 then
        v153 = 0.5
    else
        v153 = 1
    end

    local v156 = v155 * v153
    local v157 = {}

    for v158, v159 in v154.size do
        v157[v158] = if v158 % 2 == 0 then v159 * v156 else v159
    end

    local skinFx = Instance.new("ParticleEmitter")
    skinFx.Name = "SkinFx"
    skinFx.Texture = v154.texture
    skinFx.Color = ColorSequence.new(v154.color[1], v154.color[2])
    skinFx.Rate = v154.rate
    skinFx.Lifetime = NumberRange.new(v154.life[1], v154.life[2])
    skinFx.Size = seq(table.unpack(v157))
    skinFx.Speed = NumberRange.new(v154.speed[1] * v156, v154.speed[2] * v156)
    skinFx.Acceleration = v154.accel * v156
    skinFx.SpreadAngle = Vector2.new(180, 180)
    skinFx.LightEmission = v154.light
    skinFx.LightInfluence = 0
    skinFx.Transparency = seq(0, 0.2, 0.7, 0.4, 1, 1)
    skinFx.Rotation = NumberRange.new(0, 360)
    skinFx.RotSpeed = NumberRange.new(-v154.rot, v154.rot)
    local lockedToPart = a151 == true
    skinFx.LockedToPart = lockedToPart
    skinFx.Shape = Enum.ParticleEmitterShape.Box
    skinFx.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
    skinFx.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    skinFx.Parent = parent

    if v154.aura then
        local skinAura = Instance.new("ParticleEmitter")
        skinAura.Name = "SkinAura"
        skinAura.Texture = "rbxassetid://120877893267841"
        skinAura.Color = ColorSequence.new(v154.aura)
        skinAura.Rate = 8
        skinAura.Lifetime = NumberRange.new(0.5, 0.8)
        skinAura.Size = seq(0, v156 * 0.9, 0.5, v156 * 1.3, 1, v156 * 0.9)
        skinAura.Transparency = seq(0, 1, 0.4, 0.82, 1, 1)
        skinAura.Speed = NumberRange.new(0)
        skinAura.LightEmission = 0.3
        skinAura.LightInfluence = 0
        skinAura.LockedToPart = true
        skinAura.Shape = Enum.ParticleEmitterShape.Box
        skinAura.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        skinAura.Parent = parent
    end

    if v154.arcs then
        local skinArcs = Instance.new("ParticleEmitter")
        skinArcs.Name = "SkinArcs"
        skinArcs.Texture = "rbxassetid://106505437894279"
        skinArcs.Color = ColorSequence.new(v154.arcs.color[1], v154.arcs.color[2])
        skinArcs.Rate = v154.arcs.rate
        skinArcs.Lifetime = NumberRange.new(0.06, 0.13)
        skinArcs.Size = seq(0, v156 * 0.2, 0.4, v156 * 0.3, 1, v156 * 0.05)
        skinArcs.Squash = seq(0, 1.6, 1, 2.4)
        skinArcs.Transparency = seq(0, 0, 0.6, 0.25, 1, 1)
        skinArcs.Speed = NumberRange.new(v156 * 1.5, v156 * 3.5)
        skinArcs.SpreadAngle = Vector2.new(180, 180)
        skinArcs.Orientation = Enum.ParticleOrientation.VelocityParallel
        skinArcs.LightEmission = 0.4
        skinArcs.LightInfluence = 0
        skinArcs.Rotation = NumberRange.new(90)
        skinArcs.LockedToPart = true
        skinArcs.Shape = Enum.ParticleEmitterShape.Box
        skinArcs.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
        skinArcs.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
        skinArcs.Parent = parent
    end

    if v154.feathers then
        local skinFeathers = Instance.new("ParticleEmitter")
        skinFeathers.Name = "SkinFeathers"
        skinFeathers.Texture = "rbxassetid://106505437894279"
        skinFeathers.Color = ColorSequence.new(v154.feathers.color[1], v154.feathers.color[2])
        skinFeathers.Rate = v154.feathers.rate
        skinFeathers.Lifetime = NumberRange.new(1.1, 1.8)
        skinFeathers.Size = seq(0, 0, 0.2, v156 * 0.34, 1, v156 * 0.2)
        skinFeathers.Squash = seq(0, 0.6, 1, 0.9)
        skinFeathers.Transparency = seq(0, 1, 0.2, 0.35, 0.7, 0.55, 1, 1)
        skinFeathers.Speed = NumberRange.new(v156 * 0.2, v156 * 0.5)
        skinFeathers.Acceleration = Vector3.new(0, -0.6000000238418579, 0) * v156
        skinFeathers.Drag = 1.5
        skinFeathers.SpreadAngle = Vector2.new(180, 180)
        skinFeathers.Orientation = Enum.ParticleOrientation.VelocityParallel
        skinFeathers.LightEmission = 0.3
        skinFeathers.LightInfluence = 0
        skinFeathers.Rotation = NumberRange.new(80, 100)
        skinFeathers.RotSpeed = NumberRange.new(-20, 20)
        skinFeathers.LockedToPart = a151 == true
        skinFeathers.Shape = Enum.ParticleEmitterShape.Box
        skinFeathers.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
        skinFeathers.Parent = parent
    end
end

local function partsOf(childName: string)
    --[[
      name: partsOf
      line: 786
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinParts")

    return instance and instance:FindFirstChild(childName)
end

local function baseOf(childName: string)
    --[[
      name: baseOf
      line: 796
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinBases")

    return instance and instance:FindFirstChild(childName)
end

local function mainOf(a172)
    --[[
      name: mainOf
      line: 803
    ]]
    local descendant
    local v174 = 0

    for _, descendant2 in a172:GetDescendants() do
        if descendant2:IsA("MeshPart") then
            if not (descendant2.Transparency < 1) then
                continue
            end

            if descendant2:GetAttribute("LongAxis") ~= nil then
                continue
            end

            local v177 = descendant2.Size.X * descendant2.Size.Y * descendant2.Size.Z

            if not (v174 < v177) then
                continue
            end

            v174, descendant = v177, descendant2
        end
    end

    return descendant
end

local function wearBase(a179, child3: Instance?, textureId, a182)
    --[[
      name: wearBase
      line: 819
      upvalues:
        mainOf (copy, index: 1)
    ]]
    local part0 = mainOf(a179)
    if not part0 then
        return false
    end

    local v184 = {}

    for _, child in child3:GetChildren() do
        local rel = child:GetAttribute("Rel")
        local mainSize = child:GetAttribute("MainSize")

        if child:IsA("MeshPart") then
            if typeof(rel) ~= "CFrame" then
                continue
            end

            if typeof(mainSize) == "Vector3" and 0 < mainSize.Magnitude then
                local v189 = part0.Size.Magnitude / mainSize.Magnitude
                local child2 = child:Clone()
                child2.Size = child.Size * v189
                child2.CFrame = part0.CFrame * (CFrame.new(rel.Position * v189) * rel.Rotation)
                child2.TextureID = textureId
                child2.Transparency = 0
                child2.Anchored = part0.Anchored
                child2.CanCollide = false
                child2.CanQuery = false
                child2.CanTouch = false
                child2.Massless = true
                child2.CastShadow = not a182
                child2:SetAttribute("SkinBase", true)
                local weldConstraint = Instance.new("WeldConstraint")
                weldConstraint.Part0 = part0
                weldConstraint.Part1 = child2
                weldConstraint.Parent = child2
                table.insert(v184, child2)
            end
        end
    end

    if #v184 == 0 then
        return false
    end

    for _, descendant in a179:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            descendant.Transparency = 1
            descendant:SetAttribute("SkinHidden", true)
        end
    end

    for _, v195 in v184 do
        v195.Parent = part0.Parent or a179
    end

    return true
end

local function ownModel(a197)
    --[[
      name: ownModel
      line: 866
    ]]
    if a197:GetAttribute("OwnModel") == true then
        return true
    end

    for _, descendant in a197:GetDescendants() do
        if descendant:IsA("MeshPart") then
            if not (descendant.Transparency < 1) then
                continue
            end

            for _, child in descendant:GetChildren() do
                if child:IsA("SurfaceAppearance") and child.Name ~= "FpTint" then
                    return true
                end
            end
        end
    end

    return false
end

local function lookOf(childName: string)
    --[[
      name: lookOf
      line: 886
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinLooks")

    return instance and instance:FindFirstChild(childName)
end

local function lookFor(a206, a207)
    --[[
      name: lookFor
      line: 894
    ]]
    if not a206 then
        return nil
    end

    local v208 = if a206:IsA("SurfaceAppearance") then a206 else a206:FindFirstChild(a207.Name)

    if v208 and v208:IsA("SurfaceAppearance") then
        return v208
    end

    return nil
end

function v13.WearOf(a209, a210, a211, a212)
    --[[
      name: WearOf
      line: 908
    ]]
    if a209 then
        if a211 then
            return "swap"
        end

        return "keep"
    end

    if a210 and a211 then
        return "atlas"
    end

    if a210 and a212 then
        return "texture"
    end

    return "none"
end

function v13.Apply(a213, a214, a215)
    --[[
      name: Apply
      line: 922
      upvalues:
        v13 (copy, index: 1)
        ownModel (copy, index: 2)
        replicatedStorage (copy, index: 3)
        wearBase (copy, index: 4)
        addFx (copy, index: 5)
    ]]
    local child3
    local part0
    local v218 = v13.Get(a214)
    if not v218 then
        return false
    end

    if not v218.tex or ownModel(a213) then
        child3 = nil
    else
        local v219 = v218.weapon
        local instance = replicatedStorage:FindFirstChild("Assets")
        instance = instance and instance:FindFirstChild("SkinBases")
        child3 = instance and instance:FindFirstChild(v219)
    end

    if child3 then
        wearBase(a213, child3, v218.tex, a215)
    end

    local v221 = v218.id
    local assets = replicatedStorage:FindFirstChild("Assets")
    local skinLooks = assets and assets:FindFirstChild("SkinLooks")
    local child4 = skinLooks and skinLooks:FindFirstChild(v221)
    local v225 = 0
    part0 = nil

    for _, parent in a213:GetDescendants() do
        if parent:IsA("MeshPart") then
            local instance

            if not (parent.Transparency < 1) then
                continue
            end

            local surfaceAppearance = parent:FindFirstChildOfClass("SurfaceAppearance")

            if child4 then
                local child = if child4:IsA("SurfaceAppearance") then child4 else child4:FindFirstChild(parent.Name)
                instance = if child and child:IsA("SurfaceAppearance") then child else nil
            else
                instance = nil
            end

            local wearOf = v13.WearOf
            local v232 = surfaceAppearance ~= nil
            local v233 = parent.TextureID ~= ""
            local v234 = instance ~= nil
            local v235 = wearOf(v232, v233, v234, v218.tex ~= nil)

            if v235 == "swap" and surfaceAppearance and instance then
                local instance2 = instance:Clone()
                instance2.Name = surfaceAppearance.Name
                surfaceAppearance:Destroy()
                instance2.Parent = parent
            elseif v235 == "atlas" and instance then
                if v218.tex then
                    parent.TextureID = v218.tex
                end

                local skinLook = instance:Clone()
                skinLook.Name = "SkinLook"
                skinLook.Parent = parent
            elseif v235 == "texture" then
                parent.TextureID = v218.tex
            end

            local v238 = parent:GetAttribute("LongAxis") ~= nil and 0
                or parent.Size.X * parent.Size.Y * parent.Size.Z

            if not (v225 < v238) then
                continue
            end

            v225, part0 = v238, parent
        end
    end

    if v218.fx and part0 then
        local size = part0.Size
        addFx(part0, v218.fx, a215, (math.max(size.X, size.Y, size.Z)))
    end

    local v240 = v218.id
    local assets2 = replicatedStorage:FindFirstChild("Assets")
    local skinParts = assets2 and assets2:FindFirstChild("SkinParts")
    local child5 = skinParts and skinParts:FindFirstChild(v240)

    if child5 and part0 then
        for _, child in child5:GetChildren() do
            local rel = child:GetAttribute("Rel")
            local mainSize = child:GetAttribute("MainSize")

            if child:IsA("BasePart") then
                if typeof(rel) ~= "CFrame" then
                    continue
                end

                if typeof(mainSize) == "Vector3" and 0 < mainSize.Magnitude then
                    local v248 = part0.Size.Magnitude / mainSize.Magnitude
                    local child2 = child:Clone()
                    child2.Size = child.Size * v248
                    child2.CFrame = part0.CFrame * (CFrame.new(rel.Position * v248) * rel.Rotation)
                    child2.Anchored = false
                    child2.CanCollide = false
                    child2.CanQuery = false
                    child2.CanTouch = false
                    child2.Massless = true
                    child2.CastShadow = not a215

                    local weldConstraint = Instance.new("WeldConstraint")
                    weldConstraint.Part0 = part0
                    weldConstraint.Part1 = child2
                    weldConstraint.Parent = child2
                    child2.Parent = part0.Parent or a213

                    for _, descendant in child2:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            local v253 = {}

                            for _, keypoint in descendant.Size.Keypoints do
                                table.insert(v253, NumberSequenceKeypoint.new(keypoint.Time, keypoint.Value * v248, keypoint.Envelope * v248))
                            end

                            descendant.Size = NumberSequence.new(v253)
                        end
                    end
                end
            end
        end
    end

    a213:SetAttribute("SkinId", v218.id)

    return true
end

return v13