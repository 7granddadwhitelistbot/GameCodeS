local function S(id: string, weapon: string, name: string, rarity: string, a6)
    --[[
      name: S
      line: 140
    ]]
    local v7 = {crate = "frontier", id = id, weapon = weapon, name = name, rarity = rarity}
    local v8 = a6 or {}

    for v9, v10 in v8 do
        v7[v9] = v10
    end

    if v7.crate == false then
        v7.crate = nil
    end

    return v7
end

local replicatedStorage = game:GetService("ReplicatedStorage")
local v12 = {}
local color3FromRGB = Color3.fromRGB
v12.RARITIES = {
    {id = "common", name = "COMMON", chance = 0.58, refund = 10, rank = 1, color = color3FromRGB(150, 168, 188)},
    {id = "rare", name = "RARE", chance = 0.28, refund = 20, rank = 2, color = color3FromRGB(64, 148, 255)},
    {id = "legendary", name = "LEGENDARY", chance = 0.11, refund = 40, rank = 3, color = color3FromRGB(255, 186, 48)},
    {id = "mythical", name = "MYTHICAL", chance = 0.03, refund = 80, rank = 4, color = color3FromRGB(255, 64, 88)},
    {id = "exclusive", name = "LIMITED", chance = 0, refund = 0, rank = 5, color = color3FromRGB(170, 110, 255)},
    {id = "rank", name = "RANK", chance = 0, refund = 0, rank = 6, color = color3FromRGB(255, 206, 92)}
}
local v14 = {}

for _, rarity in v12.RARITIES do
    v14[rarity.id] = rarity
end

v12.SHOP = false
v12.CRATES_ON = true
v12.GUNGAME_REWARD = {wins = 5, skin = "crossbow_champion", humans = 1}
v12.CHALLENGES_ON = false
v12.CHALLENGES = {{id = "gungame", kind = "gungame", goal = 5, skin = "crossbow_champion", mode = "gungame", title = "WIN %d GUN GAMES", unit = "wins"}, {id = "elims100", kind = "elims", goal = 100, skin = "short_bow_huntsman", mode = "3v3", title = "GET %d ELIMINATIONS IN 3V3", unit = "eliminations"}, {id = "streak10", kind = "streak", goal = 10, skin = "bronze_sword_sovereign", mode = "3v3", title = "WIN %d 3V3 MATCHES IN A ROW", unit = "win streak", special = true}}
local v17 = {}
local v18 = {}

for _, challenge in v12.CHALLENGES do
    v17[challenge.id] = challenge
    v18[challenge.skin] = challenge
end

function v12.Challenge(key)
    --[[
      name: Challenge
      line: 115
      upvalues:
        v17 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v17[key]
end

function v12.ChallengeFor(key)
    --[[
      name: ChallengeFor
      line: 119
      upvalues:
        v18 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v18[key]
end

v12.DAILY_COUNT = 3
v12.DAILY_PRICE = {common = 150, rare = 300, legendary = 600}
v12.KEYS = {levelUp = 10, firstWin = 5, login = {5, 5, 5, 10, 10, 10, 25}}
v12.KEY_PACKS = {{key = "keys_100", keys = 100}, {key = "keys_250", keys = 250}, {key = "keys_550", keys = 550}, {key = "keys_1200", keys = 1200}}
local v23 = {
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
    S("musket_tanqr", "musket", "Tanqr", "mythical", {crate = "tanqr"}),
    S("flintlock_tanqr", "flintlock", "Tanqr", "legendary", {crate = "tanqr"}),
    S("blunderbuss_tanqr", "blunderbuss", "Tanqr", "legendary", {crate = "tanqr"}),
    S("crossbow_champion", "crossbow", "Champion", "exclusive", {crate = false, reward = "gungame", fx = "gold"}),
    S("bronze_sword_sovereign", "bronze_sword", "Sovereign", "exclusive", {crate = false, reward = "streak10", fx = "gold"}),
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
    (S("obsidian_dagger_flint_knife", "obsidian_dagger", "Flint Knife", "common", {crate = "longnight"})),
    S("flintlock_scrimshaw", "flintlock", "Scrimshaw", "rare", {crate = "longnight"}),
    S("crossbow_hearth", "crossbow", "Hearth", "rare", {crate = "longnight"}),
    S("bronze_sword_tundra", "bronze_sword", "Tundra", "rare", {crate = "longnight"}),
    S("katana_rime", "katana", "Rime", "legendary", {crate = "longnight", fx = "snowfall"}),
    S("blunderbuss_glacier", "blunderbuss", "Glacier", "legendary", {crate = "longnight", fx = "snowfall"}),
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
    (S("hearthfire_war_club_yule", "war_club", "Yule Log", "common", {crate = "hearthfire"})),
    S("hearthfire_spear_holly", "spear", "Holly", "rare", {crate = false, reward = "season"}),
    S("hearthfire_battle_axe_ember", "battle_axe", "Ember", "legendary", {crate = false, reward = "season", fx = "hearth"}),
    S("flintlock_polar_night", "flintlock", "Polar Night", "common", {crate = "aurora"}),
    S("twin_hatchets_fjord", "twin_hatchets", "Fjord", "common", {crate = "aurora"}),
    S("gauntlets_sealskin", "gauntlets", "Sealskin", "common", {crate = "aurora"}),
    S("short_bow_lodestar", "short_bow", "Lodestar", "rare", {crate = "aurora"}),
    S("musket_night_trail", "musket", "Night Trail", "rare", {crate = "aurora"}),
    S("katana_sky_veil", "katana", "Sky Veil", "legendary", {crate = "aurora", fx = "aurora"}),
    S("bronze_sword_starfall", "bronze_sword", "Starfall", "legendary", {crate = "aurora", fx = "starfall"}),
    S("crossbow_sky_stag", "crossbow", "Sky Stag", "mythical", {crate = "aurora", fx = "skyStag"}),
    (S("aurora_obsidian_dagger_starlight", "obsidian_dagger", "Starlight", "rare", {crate = false, reward = "season"}))
}
v12.SKINS = {}

for _, v25 in v23 do
    v12.SKINS[v25.id] = v25
end

v12.RANK_SKINS = {}
local v26 = {}

for _, v28 in v23 do
    if v28.reward == "rank" and v28.rank then
        table.insert(v12.RANK_SKINS, v28)
        v26[v28.rank] = v28
    end
end

table.sort(
    v12.RANK_SKINS,
    function(left, right)
        --[[
          line: 249
        ]]
        return (left.rank or 0) < (right.rank or 0)
    end
)

function v12.RankSkin(key)
    --[[
      name: RankSkin
      line: 252
      upvalues:
        v26 (copy, index: 1)
    ]]
    if type(key) ~= "number" then
        return nil
    end

    return v26[key]
end

v12.CRATES = {
    {id = "frontier", name = "FRONTIER CRATE", price = 100, blurb = "16 skins for the musket, flintlock, blunderbuss, katana, scythe, hatchets and gauntlets", retired = true, skins = {}, accent = color3FromRGB(255, 150, 60)},
    {id = "tanqr", name = "TANQR CRATE", price = 100, blurb = "Tanqr's signature skins for the musket, flintlock and blunderbuss", retired = true, skins = {}, accent = color3FromRGB(150, 90, 255)},
    {id = "longnight", name = "LONG NIGHT CRATE", price = 100, comingSoon = true, blurb = "Winter skins: birch, bone, rime ice and the Winter Wolf", skins = {}, accent = color3FromRGB(150, 200, 245)},
    {id = "hearthfire", name = "HEARTHFIRE CRATE", price = 100, blurb = "Yule fire skins: red wool, brass bells, ember-cracked char and the Yule Goat", skins = {}, accent = color3FromRGB(232, 128, 58)},
    {id = "aurora", name = "AURORA CRATE", price = 100, blurb = "Northern lights skins: night-blue wood, labradorite, star metal and the Sky Stag", disabled = true, skins = {}, accent = color3FromRGB(122, 206, 176)}
}
local v32 = {}

for _, crate in v12.CRATES do
    v32[crate.id] = crate
end

for _, v36 in v23 do
    if const v37 = if v36.crate then v32[v36.crate] else nil then
        table.insert(v37.skins, v36.id)
    end
end

local success, result = pcall(
    function()
        --[[
          line: 326
        ]]
        return if const skinAssets = script.Parent:FindFirstChild("SkinAssets") then (require(skinAssets)) else nil
    end
)

if success and type(result) == "table" then
    for skinKey, tex in result do
        local skin = v12.SKINS[skinKey]

        if skin and type(tex) == "string" then
            skin.tex = tex
        end
    end
end

function v12.Obtainable(a44)
    --[[
      name: Obtainable
      line: 343
      upvalues:
        v32 (copy, index: 1)
        v12 (copy, index: 2)
    ]]
    if not a44 then
        return false
    end

    if a44.reward ~= nil then
        return a44.reward == "rank" or a44.reward == "season"
    end

    local v45
    local v46 = false

    if a44.rarity == "exclusive" then
        return false
    end

    local v47 = a44.crate and v32[a44.crate]

    if v12.SHOP then
        v46 = true
    else
        v45 = v12.CRATES_ON

        if v45 then
            v46 = true
        end
    end

    if v46 then
        v45 = v47 ~= nil and not v47.retired and not v47.disabled and v12.CrateState(v47.id) ~= "off"
    end

    return v45
end

function v12.CrateWithdrawn(key)
    --[[
      name: CrateWithdrawn
      line: 358
      upvalues:
        v32 (copy, index: 1)
    ]]
    local v49

    if type(key) ~= "string" then
        v49 = nil
    else
        v49 = v32[key]
    end

    return (v49 ~= nil) and (v49.retired == true or v49.disabled == true)
end

local result2 = nil

local function season()
    --[[
      name: season
      line: 368
      upvalues:
        result2 (ref, index: 1)
    ]]
    if result2 == nil then
        local season = script.Parent:FindFirstChild("Season")
        local success = false
        local result = nil

        if season then
            success, result = pcall(require, season)
        end

        if not success or type(result) ~= "table" then
            result2 = false
        else
            result2 = result
        end
    end

    return result2 or nil
end

function v12.CrateState(key, a56)
    --[[
      name: CrateState
      line: 379
      upvalues:
        v32 (copy, index: 1)
        result2 (ref,  index: 2)
        v12 (copy, index: 3)
    ]]
    local v57

    if type(key) ~= "string" then
        v57 = nil
    else
        v57 = v32[key]
    end

    if not v57 or #v57.skins == 0 or v57.retired or v57.disabled then
        return "off", nil
    end

    if result2 == nil then
        local season = script.Parent:FindFirstChild("Season")
        local success = false
        local result = nil

        if season then
            success, result = pcall(require, season)
        end

        if not success or type(result) ~= "table" then
            result2 = false
        else
            result2 = result
        end
    end

    local result = result2 or nil

    if result and type(result.Get) == "function" and type(result.CrateState) == "function" then
        local v62
        local v63 = false
        local success, result3 = pcall(result.Get)

        if success then
            if type(result3) ~= "table" then
                v63 = true
            elseif type(result3.crates) ~= "table" then
                v63 = true
            else
                v62 = result3.crates
            end
        else
            v63 = true
        end

        if v63 then
            v62 = {}
        end

        for _, v67 in v62 do
            if type(v67) == "table" and v67.id == v57.id then
                local crateState = result.CrateState
                local id = v57.id
                local v70 = a56 or os.time()
                local v71 = false
                local success2, result4, v74 = pcall(crateState, id, v70)

                if success2 then
                    if result4 ~= "open" and result4 ~= "soon" then
                        v71 = true
                    end
                else
                    v71 = true
                end

                if v71 then
                    return "off", nil
                end

                local result5 = result4

                if type(v74) ~= "number" then
                    return result5, nil
                end

                return result5, v74
            end
        end

        local v76 = v12.SHOP and not v57.comingSoon and "open" or "off"

        return v76, nil
    end

    if not v12.CRATES_ON and not v12.SHOP or v57.comingSoon then
        return "off", nil
    end

    return "open", nil
end

function v12.Get(skinKey)
    --[[
      name: Get
      line: 405
      upvalues:
        v12 (copy, index: 1)
    ]]
    if type(skinKey) ~= "string" then
        return nil
    end

    return v12.SKINS[skinKey]
end

function v12.Rarity(key)
    --[[
      name: Rarity
      line: 409
      upvalues:
        v14 (copy, index: 1)
    ]]
    return v14[key] or v14.common
end

function v12.Crate(key)
    --[[
      name: Crate
      line: 413
      upvalues:
        v32 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v32[key]
end

function v12.ForWeapon(a80)
    --[[
      name: ForWeapon
      line: 417
      upvalues:
        v23 (copy, index: 1)
        v12 (copy, index: 2)
    ]]
    local v81 = {}

    for _, v83 in v23 do
        if v83.weapon == a80 then
            table.insert(v81, v83)
        end
    end

    table.sort(
        v81,
        function(left, right)
            --[[
              line: 424
              upvalues:
                v12 (copy, index: 1)
            ]]
            local rank = v12.Rarity(left.rarity).rank
            local rank2 = v12.Rarity(right.rarity).rank

            if rank ~= rank2 then
                return rank2 < rank
            end

            return left.name < right.name
        end
    )

    return v81
end

function v12.Odds(key)
    --[[
      name: Odds
      line: 436
      upvalues:
        v32 (copy, index: 1)
        v12 (copy, index: 2)
    ]]
    local v89 = v32[key]
    local v90 = {}

    if not v89 or #v89.skins == 0 then
        return v90
    end

    local v91
    local v92 = {}

    for _, skinKey in v89.skins do
        if const skin = v12.SKINS[skinKey] then
            v92[skin.rarity] = v92[skin.rarity] or {}
            table.insert(v92[skin.rarity], skinKey)
        end
    end

    local v96 = 0
    v91 = v96

    for _, rarity in v12.RARITIES do
        if v92[rarity.id] then
            v91 += rarity.chance
        end
    end

    for _, rarity in v12.RARITIES do
        if const v101 = v92[rarity.id] then
            for _, v103 in v101 do
                v90[v103] = rarity.chance / v91 / #v101
            end
        end
    end

    return v90
end

function v12.Roll(a104, a105)
    --[[
      name: Roll
      line: 467
      upvalues:
        v12 (copy, index: 1)
    ]]
    local v106 = v12.Odds(a104)
    local v107 = {}

    for v108 in v106 do
        table.insert(v107, v108)
    end

    table.sort(v107)
    local v109 = a105:NextNumber()
    local v110 = 0
    local v111 = v110

    for _, v113 in v107 do
        v111 += v106[v113]

        if v109 < v111 then
            return v113
        end
    end

    return v107[#v107]
end

function v12.Day(a114)
    --[[
      name: Day
      line: 485
    ]]
    return (math.floor(a114 / 86400))
end

function v12.DailyPick(a115)
    --[[
      name: DailyPick
      line: 491
      upvalues:
        v23 (copy, index: 1)
        v32 (copy, index: 2)
        v12 (copy, index: 3)
    ]]
    local v116 = {}

    for _, v118 in v23 do
        local v119 = if v118.crate then v32[v118.crate] else nil

        if v118.rarity ~= "mythical" then
            if not v119 then
                continue
            end

            if not v119.comingSoon and not v119.disabled then
                table.insert(v116, v118.id)
            end
        end
    end

    table.sort(v116)
    local random = Random.new((a115 * 7919) + 13)
    local v121 = {}

    while #v121 < v12.DAILY_COUNT and 0 < #v116 do
        table.insert(v121, (table.remove(v116, random:NextInteger(1, #v116))))
    end

    return v121
end

function v12.DailyPrice(skinKey)
    --[[
      name: DailyPrice
      line: 508
      upvalues:
        v12 (copy, index: 1)
    ]]
    return if const skin = v12.SKINS[skinKey] then v12.DAILY_PRICE[skin.rarity] or 0 else 0
end

local function assets()
    --[[
      name: assets
      line: 514
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    return replicatedStorage:FindFirstChild("Assets")
end

function v12.Source(childName: string, a126, a127)
    --[[
      name: Source
      line: 520
      upvalues:
        replicatedStorage (copy, index: 1)
        v12 (copy, index: 2)
    ]]
    local assets = replicatedStorage:FindFirstChild("Assets")
    if not assets then
        return nil
    end

    local weapons = assets:FindFirstChild("Weapons")
    local viewModels = assets:FindFirstChild("ViewModels")
    local v131 = v12.Get(a126)
    local v132 = a127 or v131 ~= nil and v131.weapon == childName and v131.base == "viewmodel"
    local instance = if v132 and viewModels then viewModels:FindFirstChild(childName) else nil

    return instance or weapons and weapons:FindFirstChild(childName)
end

local function seq(...)
    --[[
      name: seq
      line: 540
    ]]
    local v135 = {...}
    local v136 = {}

    for index = 1, #v135, 2 do
        table.insert(v136, NumberSequenceKeypoint.new(v135[index], v135[index + 1]))
    end

    return NumberSequence.new(v136)
end

v12.FX = {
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
    skyStag = {texture = "rbxassetid://120877893267841", rate = 10, accel = Vector3.new(0, 0.30000001192092896, 0), light = 0.3, rot = 20, color = {color3FromRGB(120, 214, 176), color3FromRGB(150, 120, 230)}, life = {1.6, 2.6}, size = {0, 0.22, 0.5, 0.34, 1, 0}, speed = {0.03, 0.18}, aura = color3FromRGB(100, 190, 160)}
}

local function addFx(parent, fx, a141, a142: number)
    --[[
      name: addFx
      line: 601
      upvalues:
        v12 (copy, index: 1)
        seq (copy, index: 2)
    ]]
    local v143
    local v144 = v12.FX[fx]
    if not v144 then
        return
    end

    local v145 = math.max(a142, 0.05) / 4

    if a141 then
        v143 = 0.5
    else
        v143 = 1
    end

    local v146 = v145 * v143
    local v147 = {}

    for v148, v149 in v144.size do
        v147[v148] = if v148 % 2 == 0 then v149 * v146 else v149
    end

    local skinFx = Instance.new("ParticleEmitter")
    skinFx.Name = "SkinFx"
    skinFx.Texture = v144.texture
    skinFx.Color = ColorSequence.new(v144.color[1], v144.color[2])
    skinFx.Rate = v144.rate
    skinFx.Lifetime = NumberRange.new(v144.life[1], v144.life[2])
    skinFx.Size = seq(table.unpack(v147))
    skinFx.Speed = NumberRange.new(v144.speed[1] * v146, v144.speed[2] * v146)
    skinFx.Acceleration = v144.accel * v146
    skinFx.SpreadAngle = Vector2.new(180, 180)
    skinFx.LightEmission = v144.light
    skinFx.LightInfluence = 0
    skinFx.Transparency = seq(0, 0.2, 0.7, 0.4, 1, 1)
    skinFx.Rotation = NumberRange.new(0, 360)
    skinFx.RotSpeed = NumberRange.new(-v144.rot, v144.rot)
    local lockedToPart = a141 == true
    skinFx.LockedToPart = lockedToPart
    skinFx.Shape = Enum.ParticleEmitterShape.Box
    skinFx.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
    skinFx.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    skinFx.Parent = parent

    if v144.aura then
        local skinAura = Instance.new("ParticleEmitter")
        skinAura.Name = "SkinAura"
        skinAura.Texture = "rbxassetid://120877893267841"
        skinAura.Color = ColorSequence.new(v144.aura)
        skinAura.Rate = 8
        skinAura.Lifetime = NumberRange.new(0.5, 0.8)
        skinAura.Size = seq(0, v146 * 0.9, 0.5, v146 * 1.3, 1, v146 * 0.9)
        skinAura.Transparency = seq(0, 1, 0.4, 0.82, 1, 1)
        skinAura.Speed = NumberRange.new(0)
        skinAura.LightEmission = 0.3
        skinAura.LightInfluence = 0
        skinAura.LockedToPart = true
        skinAura.Shape = Enum.ParticleEmitterShape.Box
        skinAura.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        skinAura.Parent = parent
    end
end

local function partsOf(childName: string)
    --[[
      name: partsOf
      line: 656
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
      line: 666
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinBases")

    return instance and instance:FindFirstChild(childName)
end

local function mainOf(a160)
    --[[
      name: mainOf
      line: 673
    ]]
    local descendant
    local v162 = 0

    for _, descendant2 in a160:GetDescendants() do
        if descendant2:IsA("MeshPart") then
            if not (descendant2.Transparency < 1) then
                continue
            end

            if descendant2:GetAttribute("LongAxis") ~= nil then
                continue
            end

            local v165 = descendant2.Size.X * descendant2.Size.Y * descendant2.Size.Z

            if not (v162 < v165) then
                continue
            end

            v162, descendant = v165, descendant2
        end
    end

    return descendant
end

local function wearBase(a167, child3: Instance?, textureId, a170)
    --[[
      name: wearBase
      line: 689
      upvalues:
        mainOf (copy, index: 1)
    ]]
    local part0 = mainOf(a167)
    if not part0 then
        return false
    end

    local v172 = {}

    for _, child in child3:GetChildren() do
        local rel = child:GetAttribute("Rel")
        local mainSize = child:GetAttribute("MainSize")

        if child:IsA("MeshPart") then
            if typeof(rel) ~= "CFrame" then
                continue
            end

            if typeof(mainSize) == "Vector3" and 0 < mainSize.Magnitude then
                local v177 = part0.Size.Magnitude / mainSize.Magnitude
                local child2 = child:Clone()
                child2.Size = child.Size * v177
                child2.CFrame = part0.CFrame * (CFrame.new(rel.Position * v177) * rel.Rotation)
                child2.TextureID = textureId
                child2.Transparency = 0
                child2.Anchored = part0.Anchored
                child2.CanCollide = false
                child2.CanQuery = false
                child2.CanTouch = false
                child2.Massless = true
                child2.CastShadow = not a170
                child2:SetAttribute("SkinBase", true)
                local weldConstraint = Instance.new("WeldConstraint")
                weldConstraint.Part0 = part0
                weldConstraint.Part1 = child2
                weldConstraint.Parent = child2
                table.insert(v172, child2)
            end
        end
    end

    if #v172 == 0 then
        return false
    end

    for _, descendant in a167:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            descendant.Transparency = 1
            descendant:SetAttribute("SkinHidden", true)
        end
    end

    for _, v183 in v172 do
        v183.Parent = part0.Parent or a167
    end

    return true
end

local function ownModel(a185)
    --[[
      name: ownModel
      line: 736
    ]]
    if a185:GetAttribute("OwnModel") == true then
        return true
    end

    for _, descendant in a185:GetDescendants() do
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
      line: 754
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinLooks")

    return instance and instance:FindFirstChild(childName)
end

function v12.Apply(a193, a194, a195)
    --[[
      name: Apply
      line: 763
      upvalues:
        v12 (copy, index: 1)
        ownModel (copy, index: 2)
        replicatedStorage (copy, index: 3)
        wearBase (copy, index: 4)
        addFx (copy, index: 5)
    ]]
    local child3
    local part0
    local v198 = v12.Get(a194)
    if not v198 then
        return false
    end

    if not v198.tex or ownModel(a193) then
        child3 = nil
    else
        local v199 = v198.weapon
        local instance = replicatedStorage:FindFirstChild("Assets")
        instance = instance and instance:FindFirstChild("SkinBases")
        child3 = instance and instance:FindFirstChild(v199)
    end

    if child3 then
        wearBase(a193, child3, v198.tex, a195)
    end

    local v201 = v198.id
    local assets = replicatedStorage:FindFirstChild("Assets")
    local skinLooks = assets and assets:FindFirstChild("SkinLooks")
    local child4 = skinLooks and skinLooks:FindFirstChild(v201)
    local v205 = 0
    part0 = nil

    for _, parent in a193:GetDescendants() do
        if parent:IsA("MeshPart") then
            if not (parent.Transparency < 1) then
                continue
            end

            if const surfaceAppearance = parent:FindFirstChildOfClass("SurfaceAppearance") then
                local instance

                if child4 and child4:IsA("SurfaceAppearance") then
                    instance = child4
                else
                    instance = if child4 then child4:FindFirstChild(parent.Name) else nil
                end

                if instance and instance:IsA("SurfaceAppearance") then
                    local instance2 = instance:Clone()
                    instance2.Name = surfaceAppearance.Name
                    surfaceAppearance:Destroy()
                    instance2.Parent = parent
                end
            elseif v198.tex and parent.TextureID ~= "" then
                parent.TextureID = v198.tex
            end

            local v211 = parent:GetAttribute("LongAxis") ~= nil and 0
                or parent.Size.X * parent.Size.Y * parent.Size.Z

            if not (v205 < v211) then
                continue
            end

            v205, part0 = v211, parent
        end
    end

    if v198.fx and part0 then
        local size = part0.Size
        addFx(part0, v198.fx, a195, (math.max(size.X, size.Y, size.Z)))
    end

    local v213 = v198.id
    local assets2 = replicatedStorage:FindFirstChild("Assets")
    local skinParts = assets2 and assets2:FindFirstChild("SkinParts")
    local child5 = skinParts and skinParts:FindFirstChild(v213)

    if child5 and part0 then
        for _, child in child5:GetChildren() do
            local rel = child:GetAttribute("Rel")
            local mainSize = child:GetAttribute("MainSize")

            if child:IsA("BasePart") then
                if typeof(rel) ~= "CFrame" then
                    continue
                end

                if typeof(mainSize) == "Vector3" and 0 < mainSize.Magnitude then
                    local v221 = part0.Size.Magnitude / mainSize.Magnitude
                    local child2 = child:Clone()
                    child2.Size = child.Size * v221
                    child2.CFrame = part0.CFrame * (CFrame.new(rel.Position * v221) * rel.Rotation)
                    child2.Anchored = false
                    child2.CanCollide = false
                    child2.CanQuery = false
                    child2.CanTouch = false
                    child2.Massless = true
                    child2.CastShadow = not a195

                    local weldConstraint = Instance.new("WeldConstraint")
                    weldConstraint.Part0 = part0
                    weldConstraint.Part1 = child2
                    weldConstraint.Parent = child2
                    child2.Parent = part0.Parent or a193

                    for _, descendant in child2:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            local v226 = {}

                            for _, keypoint in descendant.Size.Keypoints do
                                table.insert(v226, NumberSequenceKeypoint.new(keypoint.Time, keypoint.Value * v221, keypoint.Envelope * v221))
                            end

                            descendant.Size = NumberSequence.new(v226)
                        end
                    end
                end
            end
        end
    end

    a193:SetAttribute("SkinId", v198.id)

    return true
end

return v12