local result

local function S(id: string, weapon: string, name: string, rarity: string, a7)
    --[[
      name: S
      line: 126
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
v13.GUNGAME_REWARD = {wins = 5, skin = "crossbow_champion", humans = 1}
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
      line: 101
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
      line: 105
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
    (S("musket_rank_immortal", "musket", "Ancestor", "rank", {crate = false, reward = "rank", rank = 8, fx = "ancestor"}))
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
          line: 192
        ]]
        return (left.rank or 0) < (right.rank or 0)
    end
)

function v13.RankSkin(key)
    --[[
      name: RankSkin
      line: 195
      upvalues:
        v27 (copy, index: 1)
    ]]
    if type(key) ~= "number" then
        return nil
    end

    return v27[key]
end

v13.CRATES = {{id = "frontier", name = "FRONTIER CRATE", price = 100, blurb = "16 skins for the musket, flintlock, blunderbuss, katana, scythe, hatchets and gauntlets", skins = {}, accent = color3FromRGB(255, 150, 60)}, {id = "tanqr", name = "TANQR CRATE", price = 100, blurb = "Tanqr's signature skins for the musket, flintlock and blunderbuss", skins = {}, accent = color3FromRGB(150, 90, 255)}}
local v33 = {}

for _, crate in v13.CRATES do
    v33[crate.id] = crate
end

for _, v37 in v24 do
    if const v38 = if v37.crate then v33[v37.crate] else nil then
        table.insert(v38.skins, v37.id)
    end
end

local success

success, result = pcall(
    function()
        --[[
          line: 232
        ]]
        return if const skinAssets = script.Parent:FindFirstChild("SkinAssets") then (require(skinAssets)) else nil
    end
)

if success and type(result) == "table" then
    for skinKey, tex in result do
        local skin = v13.SKINS[skinKey]

        if skin and type(tex) == "string" then
            skin.tex = tex
        end
    end
end

function v13.Obtainable(a44)
    --[[
      name: Obtainable
      line: 246
      upvalues:
        v33 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    if not a44 then
        return false
    end

    if a44.reward ~= nil then
        return true
    end

    local v45 = a44.crate and v33[a44.crate]

    return v13.SHOP and v45 ~= nil and not v45.comingSoon
end

function v13.Get(skinKey)
    --[[
      name: Get
      line: 257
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
      line: 261
      upvalues:
        v15 (copy, index: 1)
    ]]
    return v15[key] or v15.common
end

function v13.Crate(key)
    --[[
      name: Crate
      line: 265
      upvalues:
        v33 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v33[key]
end

function v13.ForWeapon(a49)
    --[[
      name: ForWeapon
      line: 269
      upvalues:
        v24 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    local v50 = {}

    for _, v52 in v24 do
        if v52.weapon == a49 then
            table.insert(v50, v52)
        end
    end

    table.sort(
        v50,
        function(left, right)
            --[[
              line: 276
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

    return v50
end

function v13.Odds(key)
    --[[
      name: Odds
      line: 288
      upvalues:
        v33 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    local v58 = v33[key]
    local v59 = {}

    if not v58 or #v58.skins == 0 then
        return v59
    end

    local v60
    local v61 = {}

    for _, skinKey in v58.skins do
        if const skin = v13.SKINS[skinKey] then
            v61[skin.rarity] = v61[skin.rarity] or {}
            table.insert(v61[skin.rarity], skinKey)
        end
    end

    local v65 = 0
    v60 = v65

    for _, rarity in v13.RARITIES do
        if v61[rarity.id] then
            v60 += rarity.chance
        end
    end

    for _, rarity in v13.RARITIES do
        if const v70 = v61[rarity.id] then
            for _, v72 in v70 do
                v59[v72] = rarity.chance / v60 / #v70
            end
        end
    end

    return v59
end

function v13.Roll(a73, a74)
    --[[
      name: Roll
      line: 319
      upvalues:
        v13 (copy, index: 1)
    ]]
    local v75 = v13.Odds(a73)
    local v76 = {}

    for v77 in v75 do
        table.insert(v76, v77)
    end

    table.sort(v76)
    local v78 = a74:NextNumber()
    local v79 = 0
    local v80 = v79

    for _, v82 in v76 do
        v80 += v75[v82]

        if v78 < v80 then
            return v82
        end
    end

    return v76[#v76]
end

function v13.Day(a83)
    --[[
      name: Day
      line: 337
    ]]
    return (math.floor(a83 / 86400))
end

function v13.DailyPick(a84)
    --[[
      name: DailyPick
      line: 343
      upvalues:
        v24 (copy, index: 1)
        v33 (copy, index: 2)
        v13 (copy, index: 3)
    ]]
    local v85 = {}

    for _, v87 in v24 do
        local v88 = if v87.crate then v33[v87.crate] else nil

        if v87.rarity ~= "mythical" then
            if v88 and not v88.comingSoon then
                table.insert(v85, v87.id)
            end
        end
    end

    table.sort(v85)
    local random = Random.new((a84 * 7919) + 13)
    local v90 = {}

    while #v90 < v13.DAILY_COUNT and 0 < #v85 do
        table.insert(v90, (table.remove(v85, random:NextInteger(1, #v85))))
    end

    return v90
end

function v13.DailyPrice(skinKey)
    --[[
      name: DailyPrice
      line: 360
      upvalues:
        v13 (copy, index: 1)
    ]]
    return if const skin = v13.SKINS[skinKey] then v13.DAILY_PRICE[skin.rarity] or 0 else 0
end

local function assets()
    --[[
      name: assets
      line: 366
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    return replicatedStorage:FindFirstChild("Assets")
end

function v13.Source(childName: string, a95, a96)
    --[[
      name: Source
      line: 372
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
    local v100 = v13.Get(a95)
    local v101 = a96 or v100 ~= nil and v100.weapon == childName and v100.base == "viewmodel"
    local instance = if v101 and viewModels then viewModels:FindFirstChild(childName) else nil

    return instance or weapons and weapons:FindFirstChild(childName)
end

local function seq(...)
    --[[
      name: seq
      line: 392
    ]]
    local v104 = {...}
    local v105 = {}

    for index = 1, #v104, 2 do
        table.insert(v105, NumberSequenceKeypoint.new(v104[index], v104[index + 1]))
    end

    return NumberSequence.new(v105)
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
    ancestor = {texture = "rbxassetid://121298090783218", rate = 9, accel = Vector3.new(0, 0.6000000238418579, 0), light = 0.3, rot = 200, color = {color3FromRGB(255, 225, 130), color3FromRGB(190, 140, 255)}, life = {0.5, 0.9}, size = {0, 0, 0.5, 0.4, 1, 0}, speed = {0, 0.4}, aura = color3FromRGB(140, 80, 240)}
}

local function addFx(parent, fx, a110, a111: number)
    --[[
      name: addFx
      line: 431
      upvalues:
        v13 (copy, index: 1)
        seq (copy, index: 2)
    ]]
    local v112
    local v113 = v13.FX[fx]
    if not v113 then
        return
    end

    local v114 = math.max(a111, 0.05) / 4

    if a110 then
        v112 = 0.5
    else
        v112 = 1
    end

    local v115 = v114 * v112
    local v116 = {}

    for v117, v118 in v113.size do
        v116[v117] = if v117 % 2 == 0 then v118 * v115 else v118
    end

    local skinFx = Instance.new("ParticleEmitter")
    skinFx.Name = "SkinFx"
    skinFx.Texture = v113.texture
    skinFx.Color = ColorSequence.new(v113.color[1], v113.color[2])
    skinFx.Rate = v113.rate
    skinFx.Lifetime = NumberRange.new(v113.life[1], v113.life[2])
    skinFx.Size = seq(table.unpack(v116))
    skinFx.Speed = NumberRange.new(v113.speed[1] * v115, v113.speed[2] * v115)
    skinFx.Acceleration = v113.accel * v115
    skinFx.SpreadAngle = Vector2.new(180, 180)
    skinFx.LightEmission = v113.light
    skinFx.LightInfluence = 0
    skinFx.Transparency = seq(0, 0.2, 0.7, 0.4, 1, 1)
    skinFx.Rotation = NumberRange.new(0, 360)
    skinFx.RotSpeed = NumberRange.new(-v113.rot, v113.rot)
    local lockedToPart = a110 == true
    skinFx.LockedToPart = lockedToPart
    skinFx.Shape = Enum.ParticleEmitterShape.Box
    skinFx.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
    skinFx.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    skinFx.Parent = parent

    if v113.aura then
        local skinAura = Instance.new("ParticleEmitter")
        skinAura.Name = "SkinAura"
        skinAura.Texture = "rbxassetid://120877893267841"
        skinAura.Color = ColorSequence.new(v113.aura)
        skinAura.Rate = 8
        skinAura.Lifetime = NumberRange.new(0.5, 0.8)
        skinAura.Size = seq(0, v115 * 0.9, 0.5, v115 * 1.3, 1, v115 * 0.9)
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

local function lookOf(childName: string)
    --[[
      name: lookOf
      line: 485
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinLooks")

    return instance and instance:FindFirstChild(childName)
end

function v13.Apply(a125, a126, a127)
    --[[
      name: Apply
      line: 494
      upvalues:
        v13 (copy, index: 1)
        replicatedStorage (copy, index: 2)
        addFx (copy, index: 3)
    ]]
    local descendant
    local v129 = v13.Get(a126)
    if not v129 then
        return false
    end

    local v130 = v129.id
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinLooks")
    local child = instance and instance:FindFirstChild(v130)
    local v133 = 0
    descendant = nil

    for _, parent in a125:GetDescendants() do
        if parent:IsA("MeshPart") then
            if not (parent.Transparency < 1) then
                continue
            end

            if const surfaceAppearance = parent:FindFirstChildOfClass("SurfaceAppearance") then
                local instance2

                if child and child:IsA("SurfaceAppearance") then
                    instance2 = child
                else
                    instance2 = if child then child:FindFirstChild(parent.Name) else nil
                end

                if instance2 and instance2:IsA("SurfaceAppearance") then
                    local instance3 = instance2:Clone()
                    instance3.Name = surfaceAppearance.Name
                    surfaceAppearance:Destroy()
                    instance3.Parent = parent
                end
            elseif v129.tex and parent.TextureID ~= "" then
                parent.TextureID = v129.tex
            end

            local v139 = parent:GetAttribute("LongAxis") ~= nil and 0
                or parent.Size.X * parent.Size.Y * parent.Size.Z

            if not (v133 < v139) then
                continue
            end

            v133, descendant = v139, parent
        end
    end

    if v129.fx and descendant then
        local size = descendant.Size
        addFx(descendant, v129.fx, a127, (math.max(size.X, size.Y, size.Z)))
    end

    a125:SetAttribute("SkinId", v129.id)

    return true
end

return v13