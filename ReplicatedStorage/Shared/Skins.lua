local success

local function S(id: string, weapon: string, name: string, rarity: string, a7)
    --[[
      name: S
      line: 121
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
    {id = "exclusive", name = "LIMITED", chance = 0, refund = 0, rank = 5, color = color3FromRGB(170, 110, 255)}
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
      line: 96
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
      line: 100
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
    (S("short_bow_huntsman", "short_bow", "Huntsman", "exclusive", {crate = false, reward = "elims100"}))
}
v13.SKINS = {}

for _, v26 in v24 do
    v13.SKINS[v26.id] = v26
end

v13.CRATES = {{id = "frontier", name = "FRONTIER CRATE", price = 100, blurb = "16 skins for the musket, flintlock, blunderbuss, katana, scythe, hatchets and gauntlets", skins = {}, accent = color3FromRGB(255, 150, 60)}, {id = "tanqr", name = "TANQR CRATE", price = 100, blurb = "Tanqr's signature skins for the musket, flintlock and blunderbuss", skins = {}, accent = color3FromRGB(150, 90, 255)}}
local v27 = {}

for _, crate in v13.CRATES do
    v27[crate.id] = crate
end

for _, v31 in v24 do
    if const v32 = if v31.crate then v27[v31.crate] else nil then
        table.insert(v32.skins, v31.id)
    end
end

local result

success, result = pcall(
    function()
        --[[
          line: 200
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

function v13.Obtainable(a38)
    --[[
      name: Obtainable
      line: 214
      upvalues:
        v27 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    if not a38 then
        return false
    end

    if a38.reward ~= nil then
        return true
    end

    local v39 = a38.crate and v27[a38.crate]

    return v13.SHOP and v39 ~= nil and not v39.comingSoon
end

function v13.Get(skinKey)
    --[[
      name: Get
      line: 225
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
      line: 229
      upvalues:
        v15 (copy, index: 1)
    ]]
    return v15[key] or v15.common
end

function v13.Crate(key)
    --[[
      name: Crate
      line: 233
      upvalues:
        v27 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v27[key]
end

function v13.ForWeapon(a43)
    --[[
      name: ForWeapon
      line: 237
      upvalues:
        v24 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    local v44 = {}

    for _, v46 in v24 do
        if v46.weapon == a43 then
            table.insert(v44, v46)
        end
    end

    table.sort(
        v44,
        function(left, right)
            --[[
              line: 244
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

    return v44
end

function v13.Odds(key)
    --[[
      name: Odds
      line: 256
      upvalues:
        v27 (copy, index: 1)
        v13 (copy, index: 2)
    ]]
    local v52 = v27[key]
    local v53 = {}

    if not v52 or #v52.skins == 0 then
        return v53
    end

    local v54
    local v55 = {}

    for _, skinKey in v52.skins do
        if const skin = v13.SKINS[skinKey] then
            v55[skin.rarity] = v55[skin.rarity] or {}
            table.insert(v55[skin.rarity], skinKey)
        end
    end

    local v59 = 0
    v54 = v59

    for _, rarity in v13.RARITIES do
        if v55[rarity.id] then
            v54 += rarity.chance
        end
    end

    for _, rarity in v13.RARITIES do
        if const v64 = v55[rarity.id] then
            for _, v66 in v64 do
                v53[v66] = rarity.chance / v54 / #v64
            end
        end
    end

    return v53
end

function v13.Roll(a67, a68)
    --[[
      name: Roll
      line: 287
      upvalues:
        v13 (copy, index: 1)
    ]]
    local v69 = v13.Odds(a67)
    local v70 = {}

    for v71 in v69 do
        table.insert(v70, v71)
    end

    table.sort(v70)
    local v72 = a68:NextNumber()
    local v73 = 0
    local v74 = v73

    for _, v76 in v70 do
        v74 += v69[v76]

        if v72 < v74 then
            return v76
        end
    end

    return v70[#v70]
end

function v13.Day(a77)
    --[[
      name: Day
      line: 305
    ]]
    return (math.floor(a77 / 86400))
end

function v13.DailyPick(a78)
    --[[
      name: DailyPick
      line: 311
      upvalues:
        v24 (copy, index: 1)
        v27 (copy, index: 2)
        v13 (copy, index: 3)
    ]]
    local v79 = {}

    for _, v81 in v24 do
        local v82 = if v81.crate then v27[v81.crate] else nil

        if v81.rarity ~= "mythical" then
            if v82 and not v82.comingSoon then
                table.insert(v79, v81.id)
            end
        end
    end

    table.sort(v79)
    local random = Random.new((a78 * 7919) + 13)
    local v84 = {}

    while #v84 < v13.DAILY_COUNT and 0 < #v79 do
        table.insert(v84, (table.remove(v79, random:NextInteger(1, #v79))))
    end

    return v84
end

function v13.DailyPrice(skinKey)
    --[[
      name: DailyPrice
      line: 328
      upvalues:
        v13 (copy, index: 1)
    ]]
    return if const skin = v13.SKINS[skinKey] then v13.DAILY_PRICE[skin.rarity] or 0 else 0
end

local function assets()
    --[[
      name: assets
      line: 334
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    return replicatedStorage:FindFirstChild("Assets")
end

function v13.Source(childName: string, a89, a90)
    --[[
      name: Source
      line: 340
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
    local v94 = v13.Get(a89)
    local v95 = a90 or v94 ~= nil and v94.weapon == childName and v94.base == "viewmodel"
    local instance = if v95 and viewModels then viewModels:FindFirstChild(childName) else nil

    return instance or weapons and weapons:FindFirstChild(childName)
end

local function seq(...)
    --[[
      name: seq
      line: 360
    ]]
    local v98 = {...}
    local v99 = {}

    for index = 1, #v98, 2 do
        table.insert(v99, NumberSequenceKeypoint.new(v98[index], v98[index + 1]))
    end

    return NumberSequence.new(v99)
end

v13.FX = {
    frost = {texture = "rbxassetid://121298090783218", rate = 26, accel = Vector3.new(0, -1.399999976158142, 0), light = 0.35, rot = 120, color = {color3FromRGB(140, 215, 255), color3FromRGB(70, 160, 240)}, life = {0.6, 1.1}, size = {0, 0.42, 0.5, 0.62, 1, 0}, speed = {0.4, 1.4}, aura = color3FromRGB(120, 210, 255)},
    embers = {texture = "rbxassetid://112265693545203", rate = 30, accel = Vector3.new(0, 5, 0), light = 0.4, rot = 0, color = {color3FromRGB(255, 170, 60), color3FromRGB(255, 80, 20)}, life = {0.5, 1}, size = {0, 0.5, 1, 0}, speed = {0.8, 2.6}, aura = color3FromRGB(255, 110, 30)},
    gold = {texture = "rbxassetid://121298090783218", rate = 9, accel = Vector3.new(0, 0, 0), light = 0.3, rot = 200, color = {color3FromRGB(255, 225, 120), color3FromRGB(255, 190, 60)}, life = {0.4, 0.7}, size = {0, 0, 0.5, 0.6, 1, 0}, speed = {0, 0.2}},
    oni = {texture = "rbxassetid://112265693545203", rate = 22, accel = Vector3.new(0, 3, 0), light = 0.35, rot = 0, color = {color3FromRGB(255, 60, 60), color3FromRGB(150, 20, 40)}, life = {0.5, 0.9}, size = {0, 0.42, 1, 0}, speed = {0.4, 1.4}, aura = color3FromRGB(220, 30, 50)},
    void = {texture = "rbxassetid://120877893267841", rate = 16, accel = Vector3.new(0, 1.399999976158142, 0), light = 0.3, rot = 40, color = {color3FromRGB(170, 90, 255), color3FromRGB(80, 30, 160)}, life = {0.6, 1.2}, size = {0, 0.9, 1, 0}, speed = {0.2, 0.9}, aura = color3FromRGB(140, 70, 255)}
}

local function addFx(parent, fx, a104, a105: number)
    --[[
      name: addFx
      line: 387
      upvalues:
        v13 (copy, index: 1)
        seq (copy, index: 2)
    ]]
    local v106
    local v107 = v13.FX[fx]
    if not v107 then
        return
    end

    local v108 = math.max(a105, 0.05) / 4

    if a104 then
        v106 = 0.5
    else
        v106 = 1
    end

    local v109 = v108 * v106
    local v110 = {}

    for v111, v112 in v107.size do
        v110[v111] = if v111 % 2 == 0 then v112 * v109 else v112
    end

    local skinFx = Instance.new("ParticleEmitter")
    skinFx.Name = "SkinFx"
    skinFx.Texture = v107.texture
    skinFx.Color = ColorSequence.new(v107.color[1], v107.color[2])
    skinFx.Rate = v107.rate
    skinFx.Lifetime = NumberRange.new(v107.life[1], v107.life[2])
    skinFx.Size = seq(table.unpack(v110))
    skinFx.Speed = NumberRange.new(v107.speed[1] * v109, v107.speed[2] * v109)
    skinFx.Acceleration = v107.accel * v109
    skinFx.SpreadAngle = Vector2.new(180, 180)
    skinFx.LightEmission = v107.light
    skinFx.LightInfluence = 0
    skinFx.Transparency = seq(0, 0.2, 0.7, 0.4, 1, 1)
    skinFx.Rotation = NumberRange.new(0, 360)
    skinFx.RotSpeed = NumberRange.new(-v107.rot, v107.rot)
    local lockedToPart = a104 == true
    skinFx.LockedToPart = lockedToPart
    skinFx.Shape = Enum.ParticleEmitterShape.Box
    skinFx.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
    skinFx.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    skinFx.Parent = parent

    if v107.aura then
        local skinAura = Instance.new("ParticleEmitter")
        skinAura.Name = "SkinAura"
        skinAura.Texture = "rbxassetid://120877893267841"
        skinAura.Color = ColorSequence.new(v107.aura)
        skinAura.Rate = 8
        skinAura.Lifetime = NumberRange.new(0.5, 0.8)
        skinAura.Size = seq(0, v109 * 0.9, 0.5, v109 * 1.3, 1, v109 * 0.9)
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
      line: 441
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinLooks")

    return instance and instance:FindFirstChild(childName)
end

function v13.Apply(a119, a120, a121)
    --[[
      name: Apply
      line: 450
      upvalues:
        v13 (copy, index: 1)
        replicatedStorage (copy, index: 2)
        addFx (copy, index: 3)
    ]]
    local descendant
    local v123 = v13.Get(a120)
    if not v123 then
        return false
    end

    local v124 = v123.id
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("SkinLooks")
    local child = instance and instance:FindFirstChild(v124)
    local v127 = 0
    descendant = nil

    for _, parent in a119:GetDescendants() do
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
            elseif v123.tex and parent.TextureID ~= "" then
                parent.TextureID = v123.tex
            end

            local v133 = parent:GetAttribute("LongAxis") ~= nil and 0
                or parent.Size.X * parent.Size.Y * parent.Size.Z

            if not (v127 < v133) then
                continue
            end

            v127, descendant = v133, parent
        end
    end

    if v123.fx and descendant then
        local size = descendant.Size
        addFx(descendant, v123.fx, a121, (math.max(size.X, size.Y, size.Z)))
    end

    a119:SetAttribute("SkinId", v123.id)

    return true
end

return v13