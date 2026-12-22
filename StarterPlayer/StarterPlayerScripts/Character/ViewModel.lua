local v1 = function()
    --[[
      line: 1438
    ]]
    return 0
end

local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local Camera = require(shared:WaitForChild("Camera"))
local Spring = require(shared:WaitForChild("Camera"):WaitForChild("Spring"))
local Combat = require(shared:WaitForChild("Combat"))
local Skins = require(shared:WaitForChild("Skins"))
local SkinShot = require(shared:WaitForChild("SkinShot"))
local Sfx = require(shared:WaitForChild("Sfx"))
local InputMode = require(shared:WaitForChild("InputMode"))
local BladeClips = require(script.Parent:WaitForChild("BladeClips"))
local BladeSmear = require(script.Parent:WaitForChild("BladeSmear"))
local ItemClips = require(script.Parent:WaitForChild("ItemClips"))
local ViewFx = require(script.Parent:WaitForChild("ViewFx"))
local Hands = require(script.Parent:WaitForChild("Hands"))
local v19 = {}
local localPlayer = players.LocalPlayer
local v21 = {
    fovRef = 70,
    hand = Vector3.new(0.3199999928474426, -0.28999999165534973, -0.6000000238418579),
    touchHand = Vector3.new(-0.05999999865889549, 0.05000000074505806, 0),
    poseHz = 7,
    poseDamp = 0.82,
    idleHz = 0.3,
    idlePos = 0.005,
    idleRot = 1,
    bobX = 0.03,
    bobY = 0.045,
    bobRoll = 4,
    bobPitch = 2.6,
    airK = 0.0024,
    airMax = 0.07,
    airTiltK = 0.3,
    airTiltMax = 9,
    airHz = 2.6,
    airDamp = 0.55,
    landK = 0.05,
    landMax = 1.8,
    landHz = 5,
    landDamp = 0.42,
    landDist = 0.07,
    swayK = 0.35,
    swayMax = 9,
    swayHz = 5,
    swayDamp = 0.75,
    swayShift = 0.15,
    mvX = 0.0016,
    mvZ = 8e-04,
    mvRoll = 0.2,
    mvYaw = 0.1,
    mvPitch = 0.08,
    mvMax = 1.4,
    mvRun = 21,
    mvHz = 4,
    mvDamp = 0.55,
    mvAimed = 0.35,
    kickHz = 9,
    kickDamp = 0.5,
    equipHz = 4.2,
    equipDamp = 0.52,
    equipDrop = 0.42,
    equipTilt = 55,
    dropTime = 0.14,
    slidePos = Vector3.new(-0.019999999552965164, -0.07999999821186066, 0.029999999329447746),
    slideRot = Vector3.new(8, 4, 16),
    slideShake = 0.004,
    wallMin = 0.78,
    wallMargin = 0.16,
    wallPos = Vector3.new(0.019999999552965164, -0.14000000059604645, 0.05000000074505806),
    wallRotMax = 70,
    hurtRot = 40,
    hurtPos = 0.35,
    retHz = 4.6,
    retDamp = 0.74,
    smearLen = 0.055,
    smear = {
        Sword = {{at = 0.56, width = 0.82, alpha = 0.6, color = Color3.fromRGB(200, 212, 230)}, {at = 0.9, width = 0.2, alpha = 0.28, color = Color3.fromRGB(226, 233, 243)}},
        Dagger = {{at = 0.56, width = 0.82, alpha = 0.58, color = Color3.fromRGB(176, 222, 236)}, {at = 0.9, width = 0.22, alpha = 0.26, color = Color3.fromRGB(206, 238, 246)}},
        Axe = {{at = 0.62, width = 0.6, alpha = 0.62, color = Color3.fromRGB(196, 204, 218)}, {at = 0.88, width = 0.26, alpha = 0.5, color = Color3.fromRGB(214, 196, 150)}},
        Club = {{at = 0.66, width = 0.56, alpha = 0.64, color = Color3.fromRGB(196, 182, 160)}, {at = 0.88, width = 0.26, alpha = 0.5, color = Color3.fromRGB(200, 182, 150)}},
        Knives = {{at = 0.6, width = 0.8, alpha = 0.6, color = Color3.fromRGB(170, 180, 194)}},
        Javelin = {{at = 0.85, width = 0.3, alpha = 0.55, color = Color3.fromRGB(176, 172, 160)}},
        Bomb = {{at = 0.5, width = 0.9, alpha = 0.6, color = Color3.fromRGB(196, 166, 128)}},
        Scythe = {{at = 0.34, width = 0.62, alpha = 0.62, color = Color3.fromRGB(186, 194, 210)}, {at = 0.6, width = 0.18, alpha = 0.45, color = Color3.fromRGB(210, 216, 228)}},
        Katana = {{at = 0.58, width = 0.8, alpha = 0.6, color = Color3.fromRGB(178, 204, 230)}, {at = 0.9, width = 0.2, alpha = 0.28, color = Color3.fromRGB(204, 224, 242)}}
    },
    smearAlong = {Scythe = {root = 0.97}},
    smearItem = {bolas = {{at = 0.85, width = 0.25, alpha = 0.6, color = Color3.fromRGB(150, 116, 80)}}, chakram = {{at = 0.7, width = 0.5, alpha = 0.5, color = Color3.fromRGB(170, 176, 186)}}}
}
local v22 = {
    Sword = {len = 0.62, pos = Vector3.new(0.029999999329447746, 0, 0), rot = Vector3.new(-26, 6, -4), act = "slash", blockFrame = {pos = Vector3.new(0.30000001192092896, -0.27000001072883606, -0.550000011920929), tip = Vector3.new(-0.8199999928474426, 0.3799999952316284, -0.41999998688697815), edge = Vector3.new(0.10000000149011612, 0.30000001192092896, -1)}},
    Shield = {len = 0.355, pos = Vector3.new(-0.019999999552965164, -0.05999999865889549, 0.019999999552965164), rot = Vector3.new(0, 18, 4), act = "stab", block = {Vector3.new(-0.30000001192092896, 0.052000001072883606, 0.23999999463558197), Vector3.new(2, -16, -11)}},
    Dagger = {len = 0.33, pos = Vector3.new(0.019999999552965164, 0.019999999552965164, 0.019999999552965164), rot = Vector3.new(-18, 8, 18), act = "stab"},
    Axe = {len = 0.55, pos = Vector3.new(0, 0, 0), rot = Vector3.new(-26, 14, 14), act = "chop", charge = {Vector3.new(0.05999999865889549, 0.14000000059604645, 0.019999999552965164), Vector3.new(42, -6, -30)}},
    Club = {len = 0.3, pos = Vector3.new(0.019999999552965164, -0.019999999552965164, 0), rot = Vector3.new(-26, 14, 24), act = "smash", charge = {Vector3.new(0.019999999552965164, 0.03999999910593033, 0.019999999552965164), Vector3.new(36, 0, 12)}},
    Gauntlets = {len = 0.24, pos = Vector3.new(0.009999999776482582, -0.05000000074505806, 0.019999999552965164), rot = Vector3.new(62, 14, 24), act = "stab"},
    Katana = {len = 0.68, pos = Vector3.new(0.029999999329447746, 0, 0), rot = Vector3.new(-26, 6, 4), act = "slash"},
    Hatchets = {len = 0.34, pos = Vector3.new(0.019999999552965164, -0.019999999552965164, 0.019999999552965164), rot = Vector3.new(-24, 12, 16), act = "chop"},
    Scythe = {len = 0.95, pos = Vector3.new(0.03999999910593033, -0.05999999865889549, 0.03999999910593033), rot = Vector3.new(-18, 93, -24), act = "chop", chargeIn = 0.15, charge = {Vector3.new(0.09000000357627869, 0.019999999552965164, 0.05000000074505806), Vector3.new(0, -12, -37)}},
    Spear = {len = 0.9, pos = Vector3.new(0.019999999552965164, -0.03999999910593033, 0.019999999552965164), rot = Vector3.new(-72, 4, -4), act = "thrust", charge = {Vector3.new(0.019999999552965164, 0, 0.20000000298023224), Vector3.new(-6, 0, 0)}},
    Bow = {
        len = 0.54,
        pos = Vector3.new(0, -0.019999999552965164, 0),
        rot = Vector3.new(0, 55, 18),
        act = "bow",
        aimPos = Vector3.new(-0.1599999964237213, 0.05000000074505806, 0.029999999329447746),
        aimRot = Vector3.new(0, 6, -6),
        draw = {Vector3.new(-0.12999999523162842, 0.05999999865889549, 0.05000000074505806), Vector3.new(0, 10, -24)},
        drawFrame = {pos = Vector3.new(0.1599999964237213, -0.1599999964237213, -0.5199999809265137), tip = Vector3.new(0.4699999988079071, 0.8799999952316284, 0.03999999910593033), edge = Vector3.new(-0.04500000178813934, 0.04500000178813934, -1)},
        stock = {len = 0.68, pos = Vector3.new(0, 0, 0.019999999552965164), rot = Vector3.new(-6, 6, 0), kick = 1.5, drawFrame = false, aimPos = Vector3.new(-0.18000000715255737, 0.10000000149011612, 0.03999999910593033), aimRot = Vector3.new(2, 0, -4), draw = {Vector3.new(-0.14000000059604645, 0.05999999865889549, 0.11999999731779099), Vector3.new(5, -4, -10)}}
    },
    Crossbow = {len = 0.48, pos = Vector3.new(-0.009999999776482582, 0, 0), rot = Vector3.new(8, 8, -6), act = "gun", kick = 1, aimPos = Vector3.new(-0.25999999046325684, 0.03999999910593033, 0.03999999910593033), aimRot = Vector3.new(-8, -8, 4)},
    Musket = {len = 0.82, pos = Vector3.new(-0.009999999776482582, 0, 0.019999999552965164), rot = Vector3.new(2, 6, 0), act = "gun", kick = 1.3, aimPos = Vector3.new(-0.25999999046325684, 0.07000000029802322, 0.03999999910593033), aimRot = Vector3.new(0, -6, 0)},
    Pistol = {len = 0.6, pos = Vector3.new(-0.029999999329447746, 0.029999999329447746, 0), rot = Vector3.new(2, 6, 0), act = "gun", kick = 1, aimPos = Vector3.new(-0.2800000011920929, 0.019999999552965164, 0.03999999910593033), aimRot = Vector3.new(0, -6, 0)},
    Blunderbuss = {len = 0.6, pos = Vector3.new(-0.009999999776482582, 0, 0.019999999552965164), rot = Vector3.new(2, 6, 0), act = "gun", kick = 1.4, aimPos = Vector3.new(-0.25999999046325684, 0.07000000029802322, 0.03999999910593033), aimRot = Vector3.new(0, -6, 0)},
    Knives = {len = 0.3, pos = Vector3.new(0.019999999552965164, 0, 0), rot = Vector3.new(-40, 10, -10), act = "throw", aimPos = Vector3.new(-0.11999999731779099, 0.03999999910593033, 0.03999999910593033), aimRot = Vector3.new(0, 0, 0), windup = {Vector3.new(0.05000000074505806, 0.10000000149011612, 0.1599999964237213), Vector3.new(70, 0, 16)}},
    Javelin = {len = 0.74, pos = Vector3.new(0.019999999552965164, 0.019999999552965164, 0.03999999910593033), rot = Vector3.new(-80, 6, 0), act = "throw", windup = {Vector3.new(0.10000000149011612, 0.2199999988079071, 0.10000000149011612), Vector3.new(-5, 14, 10)}},
    Sling = {len = 0.66, pos = Vector3.new(-0.03999999910593033, 0.2800000011920929, 0.019999999552965164), rot = Vector3.new(0, 14, 38), act = "throw", aimPos = Vector3.new(-0.11999999731779099, 0.03999999910593033, 0.03999999910593033), aimRot = Vector3.new(0, 0, 0), windup = {Vector3.new(0.05000000074505806, 0.10000000149011612, 0.1599999964237213), Vector3.new(40, 0, 16)}},
    Bomb = {len = 0.28, pos = Vector3.new(0.019999999552965164, 0.019999999552965164, 0), rot = Vector3.new(-10, 20, 0), act = "throw", windup = {Vector3.new(0.11999999731779099, 0.2800000011920929, 0.05000000074505806), Vector3.new(35, -10, 20)}},
    Herbs = {len = 0.25, pos = Vector3.new(0.019999999552965164, 0.019999999552965164, 0), rot = Vector3.new(-10, 25, 0), act = "eat", use = {Vector3.new(-0.2199999988079071, 0.08500000089406967, 0.17000000178813934), Vector3.new(-28, 30, 10)}},
    Trap = {len = 0.38, pos = Vector3.new(-0.019999999552965164, 0, 0), rot = Vector3.new(58, 24, 8), act = "trap"},
    Horn = {len = 0.4, pos = Vector3.new(0.019999999552965164, 0.019999999552965164, 0), rot = Vector3.new(-10, 25, 0), act = "eat", use = {Vector3.new(-0.2199999988079071, 0, 0.20000000298023224), Vector3.new(-35, -15, -30)}}
}
local v23 = {
    crossbow = {barrel = Vector3.new(0, 0, 1)},
    bare_fists = {len = 0.38, pos = Vector3.new(0, 0.019999999552965164, 0)},
    beehive = {len = 0.2, pos = Vector3.new(0.029999999329447746, -0.009999999776482582, 0), windup = {Vector3.new(0.2199999988079071, 0.30000001192092896, 0.05000000074505806), Vector3.new(35, -10, 24)}},
    flintlock = {barrel = Vector3.new(0.9272000193595886, -0.37459999322891235, 0), pan = Vector3.new(1.0478999614715576, -0.05299999937415123, 0.19140000641345978)},
    musket = {barrel = Vector3.new(0.970300018787384, 0.2418999969959259, 0), pan = Vector3.new(0.5214999914169312, 0.3522000014781952, 0.16539999842643738)},
    blunderbuss = {barrel = Vector3.new(0, 0, 1), muzzle = Vector3.new(0, -0.3034000098705292, 2.4077000617980957), pan = Vector3.new(-0.13500000536441803, -0.2669000029563904, 0.47429999709129333)},
    bolas = {len = 0.37, pos = Vector3.new(-0.029999999329447746, 0.23999999463558197, 0), rot = Vector3.new(30, 0, 0)},
    javelins = {len = 1.17, pos = Vector3.new(0, 0, 0.05000000074505806)},
    harpoon = {len = 0.8},
    healing_tonic = {pos = Vector3.new(0.029999999329447746, -0.05999999865889549, 0.029999999329447746), use = {Vector3.new(-0.2199999988079071, 0.08500000089406967, 0.20999999344348907), Vector3.new(-28, 30, 10)}},
    bandage = {use = {Vector3.new(-0.2199999988079071, 0.18000000715255737, 0.18000000715255737), Vector3.new(-35, 20, 25)}},
    war_horn = {use = {Vector3.new(-0.30000001192092896, 0, 0.23000000417232513), Vector3.new(-35, -15, -18)}},
    chakram = {pos = Vector3.new(-0.07999999821186066, -0.029999999329447746, 0.019999999552965164), rot = Vector3.new(20, 35, 18)},
    palisade = {len = 0.36, pos = Vector3.new(0, 0.05999999865889549, 0), rot = Vector3.new(-58, 0, -10)},
    smoke_bomb = {windup = {Vector3.new(0.1599999964237213, 0.2800000011920929, 0.05000000074505806), Vector3.new(35, -10, 20)}},
    healing_flask = {windup = {Vector3.new(0.11999999731779099, 0.2800000011920929, 0.05000000074505806), Vector3.new(12, -10, 20)}}
}
local v24 = {
    stab = {dur = 0.2, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.25, Vector3.new(0.009999999776482582, 0.009999999776482582, 0.05000000074505806), Vector3.new(8, 0, 0)}, {0.5, Vector3.new(-0.05000000074505806, 0.019999999552965164, -0.18000000715255737), Vector3.new(-40, 0, -6)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    chop = {dur = 0.4, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.24, Vector3.new(0.019999999552965164, 0.10000000149011612, 0.05999999865889549), Vector3.new(44, 0, 10)}, {0.52, Vector3.new(-0.05000000074505806, -0.12999999523162842, -0.09000000357627869), Vector3.new(-64, 6, -10)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    smash = {dur = 0.46, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.28, Vector3.new(0.019999999552965164, 0.11999999731779099, 0.07000000029802322), Vector3.new(52, 0, 6)}, {0.55, Vector3.new(-0.05999999865889549, -0.1599999964237213, -0.07999999821186066), Vector3.new(-74, 4, -6)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    heavy = {dur = 0.5, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.3, Vector3.new(-0.05999999865889549, -0.20000000298023224, -0.11999999731779099), Vector3.new(-90, 6, -8)}, {0.55, Vector3.new(-0.05000000074505806, -0.17000000178813934, -0.10000000149011612), Vector3.new(-80, 6, -8)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    thrust = {dur = 0.34, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.25, Vector3.new(0.009999999776482582, 0.009999999776482582, 0.10000000149011612), Vector3.new(4, 0, 0)}, {0.48, Vector3.new(-0.05999999865889549, 0.029999999329447746, -0.30000001192092896), Vector3.new(-4, 0, 0)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    lunge = {dur = 0.6, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.15, Vector3.new(-0.07999999821186066, 0.03999999910593033, -0.4000000059604645), Vector3.new(-4, 0, 0)}, {0.62, Vector3.new(-0.07999999821186066, 0.03999999910593033, -0.3799999952316284), Vector3.new(-4, 0, 0)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    throw = {dur = 0.34, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.4, Vector3.new(-0.05999999865889549, 0.019999999552965164, -0.3400000035762787), Vector3.new(-60, 0, -8)}, {1, Vector3.new(-0.05999999865889549, -0.10000000149011612, -0.30000001192092896), Vector3.new(-70, 0, -8)}}},
    place = {dur = 0.36, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.5, Vector3.new(-0.03999999910593033, -0.2199999988079071, -0.1599999964237213), Vector3.new(-40, 0, 0)}, {1, Vector3.new(-0.03999999910593033, -0.30000001192092896, -0.20000000298023224), Vector3.new(-50, 0, 0)}}}
}
local v25 = {}
local weapons = nil
local viewModels = nil

local function cfgFor(key)
    --[[
      name: cfgFor
      line: 436
      upvalues:
        v22 (copy, index: 1)
    ]]
    return v22[key]
end

local function canonical(kind, act, a33, a34, a35, a36, barrel)
    --[[
      name: canonical
      line: 453
    ]]
    if kind == "Gauntlets" then
        return CFrame.identity, nil
    end

    local function inGrip(a39)
        --[[
          name: inGrip
          line: 457
          upvalues:
            a34 (copy, index: 1)
            a33 (copy, index: 2)
        ]]
        return a34:PointToObjectSpace(a33.CFrame:PointToObjectSpace(a39))
    end

    local function axisInGrip(a41)
        --[[
          name: axisInGrip
          line: 460
          upvalues:
            a34 (copy, index: 1)
        ]]
        return a34:VectorToObjectSpace(a41)
    end

    local v42 = a33:FindFirstChild("Muzzle", true) or a33:FindFirstChild("Tip", true)
    local v43 = nil
    local v44 = nil
    local v45 = nil

    if act == "gun" and barrel and 0.05 < barrel.Magnitude then
        v44 = a34:VectorToObjectSpace(barrel.Unit)
        v43 = a34:VectorToObjectSpace(Vector3.new(0, 1, 0))
    elseif act == "gun" and v42 and v42:IsA("Attachment") then
        local worldPosition = v42.WorldPosition
        local objectSpaceWorldPosition = a34:PointToObjectSpace(a33.CFrame:PointToObjectSpace(worldPosition))

        if 0.05 < objectSpaceWorldPosition.Magnitude then
            v44 = objectSpaceWorldPosition.Unit
            v43 = a34:VectorToObjectSpace(Vector3.new(0, 1, 0))
        end
    elseif kind == "Bow" then
        local v48 = {{a35.X, Vector3.new(1, 0, 0)}, {a35.Y, Vector3.new(0, 1, 0)}, {a35.Z, Vector3.new(0, 0, 1)}}

        table.sort(
            v48,
            function(left, right)
                --[[
                  line: 480
                ]]
                local v51 = left[1]
                return right[1] < v51
            end
        )

        local vector3 = v48[1][2]
        local v53 = (a34.Position - a36.Position):Dot(vector3)
        local absoluteValue = math.abs(v53)

        if v48[1][1] * 0.12 < absoluteValue then
            v45 = "stock"
            local vector32 = if 0 < v53 then -vector3 else vector3
            v44 = a34:VectorToObjectSpace(vector32)
            local v56 = vector3 ~= Vector3.new(0, 1, 0) and Vector3.new(0, 1, 0) or v48[2][2]
            v43 = a34:VectorToObjectSpace(v56)
        else
            v43 = a34:VectorToObjectSpace(vector3)
            v44 = a34:VectorToObjectSpace(v48[2][2])

            if v43.Y < -0.01 then
                v43 = -v43
            end

            if 0.01 < v44.Z then
                v44 = -v44
            end
        end
    elseif kind ~= "Sling" and kind ~= "Trap" then
        local tip = a33:FindFirstChild("Tip", true)

        if tip and tip:IsA("Attachment") then
            local worldPosition = tip.WorldPosition
            local objectSpaceWorldPosition = a34:PointToObjectSpace(a33.CFrame:PointToObjectSpace(worldPosition))

            if 0.1 < objectSpaceWorldPosition.Magnitude and 0.2 < objectSpaceWorldPosition.Unit.Y then
                v43 = objectSpaceWorldPosition.Unit
                v44 = Vector3.new(0, 0, -1)
            end
        end
    end

    if not v43 or not v44 then
        return CFrame.identity, v45
    end

    local unit = v43.Unit
    local v61 = v44 - unit * v44:Dot(unit)

    if v61.Magnitude < 0.05 then
        return CFrame.identity, v45
    end

    local unit2 = v61.Unit

    if act == "gun" or v45 == "stock" then
        unit2 = v44.Unit
        local v63 = unit - unit2 * unit:Dot(unit2)

        if v63.Magnitude < 0.05 then
            return CFrame.identity, v45
        end

        unit = v63.Unit
    end

    return CFrame.fromMatrix(Vector3.new(0, 0, 0), unit2:Cross(unit), unit, -unit2):Inverse(), v45
end

local function withStock(a65)
    --[[
      name: withStock
      line: 530
    ]]
    local stock = a65.stock
    if not stock then
        return a65
    end

    local values = table.clone(a65)

    for valueKey, v69 in stock do
        values[valueKey] = v69
    end

    values.stock = nil

    return values
end

local function hammerOf(a71, a72, a73: string?, a74: string?, a75: string?)
    --[[
      name: hammerOf
      line: 546
    ]]
    local part = a71:FindFirstChild(a73 or "Hammer", true)
    local v77 = a72:FindFirstChild(a74 or "HammerPivot")

    if part and part:IsA("BasePart") and v77 and v77:IsA("Attachment") then
        return {part = part, rest = a72.CFrame:ToObjectSpace(part.CFrame), pivot = a72.CFrame:PointToObjectSpace(v77.WorldPosition), axis = a72.CFrame:VectorToObjectSpace(v77.WorldAxis).Unit, fired = tonumber(part:GetAttribute(a75
            or "Fired"))
            or 35}
    end

    return nil
end

local function rodOf(a79, a80, a81)
    --[[
      name: rodOf
      line: 563
    ]]
    local ramrod = a79:FindFirstChild("Ramrod", true)

    if not ramrod or not ramrod:IsA("BasePart") or not a81 then
        return nil
    end

    ramrod.Size = Vector3.new(ramrod.Size.X, ramrod.Size.Y * 1.4, ramrod.Size.Z * 1.4)

    return {part = ramrod, rest = a80.CFrame:ToObjectSpace(ramrod.CFrame), len = ramrod.Size.X, fwd = a80.CFrame:VectorToObjectSpace(ramrod.CFrame.XVector).Unit, up = a80.CFrame:VectorToObjectSpace(ramrod.CFrame.YVector).Unit, muzzle = a80.CFrame:PointToObjectSpace(a81.WorldPosition)}
end

local function evalTrack(a84, a85)
    --[[
      name: evalTrack
      line: 582
    ]]
    if a85 <= a84[1][1] then
        return a84[1][2]
    end

    local v86, v87

    for index = 2, #a84 do
        v86 = a84[index - 1]
        v87 = a84[index]

        if a85 <= v87[1] then
            local v89 = v86[2] <= 1.5

            if v89 ~= (v87[2] <= 1.5) then
                return v86[2]
            end

            local v90 = (a85 - v86[1]) / math.max(v87[1] - v86[1], 1e-04)
            local v91 = v90 * v90 * (3 - (v90 * 2))

            return v86[2] + ((v87[2] - v86[2]) * v91)
        end
    end

    return a84[#a84][2]
end

local function mirrorX(a93)
    --[[
      name: mirrorX
      line: 602
    ]]
    local components, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105 = a93:GetComponents()
    return CFrame.new(-components, v95, v96, v97, -v98, -v99, -v100, v101, v102, -v103, v104, v105)
end

local function skinColor()
    --[[
      name: skinColor
      line: 609
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local instance = localPlayer.Character
    instance = instance and (instance:FindFirstChild("RightHand") or instance:FindFirstChild("Right Arm"))

    if not instance or not instance:IsA("BasePart") then
        return nil
    end

    local v108 = instance.Color
    local v109 = (0.299 * v108.R) + (0.587 * v108.G) + 0.114 * v108.B

    if v109 < 0.2 then
        local v110 = 0.2 - v109
        v108 = Color3.new(math.min(1, v108.R + v110), math.min(1, v108.G + v110), (math.min(1, v108.B + v110)))
    end

    return v108
end

local function prepare(id, kind, skin2)
    --[[
      name: prepare
      line: 626
      upvalues:
        v25 (copy, index: 1)
        v22 (copy, index: 2)
        weapons (ref,  index: 3)
        viewModels (ref,  index: 4)
        skinColor (copy, index: 5)
        Skins (copy, index: 6)
        v23 (copy, index: 7)
        canonical (copy, index: 8)
        Hands (copy, index: 9)
        v21 (copy, index: 10)
        BladeClips (copy, index: 11)
        ItemClips (copy, index: 12)
        hammerOf (copy, index: 13)
        rodOf (copy, index: 14)
    ]]
    local key = id .. "@" .. (skin2 or "")

    if const v116 = v25[key] then
        return v116
    end

    local v117 = v22[kind]
    local weapons2 = weapons
    local child = v117 and (viewModels and viewModels:FindFirstChild(id) or weapons2 and weapons2:FindFirstChild(id))

    if not v117 or not child or not child:IsA("Model") then
        return nil
    end

    local viewStrings
    local v121 = child:Clone()

    for _, descendant in v121:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false
            descendant.Massless = true
        elseif descendant:IsA("ParticleEmitter")
            or descendant:IsA("Trail")
            or descendant:IsA("Beam")
            or descendant:IsA("Light")
        then
            descendant.Enabled = false
        elseif descendant:IsA("Script") or descendant:IsA("LocalScript") or descendant:IsA("Sound") then
            descendant:Destroy()
        end
    end

    if const v124 = skinColor() then
        for _, descendant in v121:GetDescendants() do
            local skin = descendant:GetAttribute("Skin")

            if descendant:IsA("BasePart") and type(skin) == "number" then
                descendant.Color = Color3.new(math.min(1, v124.R * skin), math.min(1, v124.G * skin), (math.min(1, v124.B * skin)))
            end
        end
    end

    if skin2 then
        Skins.Apply(v121, skin2, true)
    end

    local v128 = nil
    local viewStringA = v121:FindFirstChild("ViewStringA")
    local viewStringB = v121:FindFirstChild("ViewStringB")

    if viewStringA then
        if viewStringB then
            if viewStringA:IsA("BasePart") then
                if viewStringB:IsA("BasePart") then
                    viewStringA.Parent = nil
                    viewStringB.Parent = nil
                    viewStrings = {viewStringA, viewStringB}
                else
                    viewStrings = v128
                end
            else
                viewStrings = v128
            end
        else
            viewStrings = v128
        end
    else
        viewStrings = v128
    end

    local v131 = v121.PrimaryPart or v121:FindFirstChild("Handle")

    if not v131 or not v131:IsA("BasePart") then
        v121:Destroy()
        return nil
    end

    local part
    local leftFist
    local blockP, cfg
    local viewPan
    local blockR
    local brace3
    local v139
    local inlay
    local strip2
    v121.PrimaryPart = v131
    local v142 = v23[id]
    local rightGripAttachment = v131:FindFirstChild("RightGripAttachment", true)

    local function gripRelNow()
        --[[
          name: gripRelNow
          line: 685
          upvalues:
            rightGripAttachment (copy, index: 1)
            v131 (copy, index: 2)
        ]]
        if rightGripAttachment and rightGripAttachment:IsA("Attachment") then
            return (v131.CFrame:ToObjectSpace(rightGripAttachment.WorldCFrame))
        end

        return (CFrame.new())
    end

    local strip = v121:FindFirstChild("Strip", true)
    local v146 = if strip then strip.Parent else nil

    if strip then
        strip.Parent = nil
    end

    part = nil

    for _, child2 in v121:GetChildren() do
        if child2:IsA("BasePart") then
            if child2:GetAttribute("OffHand") ~= true then
                continue
            end

            part = child2
        end
    end

    if part then
        part.Parent = nil
    end

    local boundingBox, v150 = v121:GetBoundingBox()

    if strip then
        strip.Parent = v146
    end

    if part then
        part.Parent = v121
    end

    local act = v117.act
    local v152 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then v131.CFrame:ToObjectSpace(rightGripAttachment.WorldCFrame) else CFrame.new()
    local v153 = v131.CFrame:ToObjectSpace(boundingBox)
    local norm, v155 = canonical(kind, act, v131, v152, v150, v153, (v142 and v142.barrel))

    if v155 == "stock" then
        local v156 = v117

        if const stock = v156.stock then
            local values = table.clone(v156)

            for valueKey, v160 in stock do
                values[valueKey] = v160
            end

            values.stock = nil
            v117 = values
        else
            v117 = v156
        end
    end

    if v142 and (v142.pos or v142.use or v142.windup) then
        v117 = table.clone(v117)
        v117.pos += (v142.pos or Vector3.new(0, 0, 0))
        v117.use = v142.use or v117.use
        v117.windup = v142.windup or v117.windup
    end

    local v161 = math.max(v150.X, v150.Y, v150.Z, 0.05)
    local v162 = Hands.Len(kind, id)
    local v163 = v162 or (if v142 and v142.len then v142.len else v117.len)
    v121:ScaleTo((math.clamp(v163 / v161, 0.005, 1)))

    if part then
        local offHandGrip = part:FindFirstChild("OffHandGrip")
        local extra = {}

        for _, part2 in part:GetDescendants() do
            if part2:IsA("BasePart") then
                table.insert(extra, {part = part2, rel = part.CFrame:ToObjectSpace(part2.CFrame)})
            end
        end

        local v168 = {part = part, rel = if offHandGrip and offHandGrip:IsA("Attachment") then offHandGrip.CFrame:Inverse() else CFrame.identity}
        v168.extra = extra
        part.Parent = nil
        leftFist = v168
    else
        leftFist = nil
    end

    local v169 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then v131.CFrame:ToObjectSpace(rightGripAttachment.WorldCFrame) else CFrame.new()
    local v170 = if v142 and v142.rot then v142.rot else Vector3.new(0, 0, 0)
    local styleRot = CFrame.fromEulerAnglesYXZ(v117.rot.X * 0.017453292519943295, v117.rot.Y * 0.017453292519943295, v117.rot.Z * 0.017453292519943295) * CFrame.fromEulerAnglesYXZ(v170.X * 0.017453292519943295, v170.Y * 0.017453292519943295, v170.Z * 0.017453292519943295)
    local style = styleRot * norm
    local tip = v131:FindFirstChild("Tip", true)
    local rightGripAttachment2 = v131:FindFirstChild("RightGripAttachment", true)
    local v175 = if tip and tip:IsA("Attachment") and rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then (tip.WorldPosition - rightGripAttachment2.WorldPosition).Magnitude else v117.len * 0.8
    local boundingBox2, v177 = v121:GetBoundingBox()
    local v178 = style * v169:Inverse() * v131.CFrame:ToObjectSpace(boundingBox2)
    local v179 = 0

    for _, v181 in {-0.5, 0.5} do
        for _, v183 in {-0.5, 0.5} do
            for _, v185 in {-0.5, 0.5} do
                v179 = math.max(v179, -v178:PointToWorldSpace((Vector3.new(v181 * v177.X, v183 * v177.Y, v185 * v177.Z))).Z)
            end
        end
    end

    local v186 = norm * v169:Inverse() * v131.CFrame:ToObjectSpace(boundingBox2)
    local corners = {}
    cfg = v117

    for _, v189 in {-0.5, 0.5} do
        for _, v191 in {-0.5, 0.5} do
            for _, v193 in {-0.5, 0.5} do
                table.insert(corners, v186:PointToWorldSpace((Vector3.new(v189 * v177.X, v191 * v177.Y, v193 * v177.Z))))
            end
        end
    end

    local v194 = v131:FindFirstChild("Muzzle", true)
    local v195 = nil

    if v142 then
        if v142.pan then
            viewPan = Instance.new("Attachment")
            viewPan.Name = "ViewPan"
            viewPan.Position = v142.pan * (v163 / v161)
            viewPan.Parent = v131
        else
            viewPan = v195
        end
    else
        viewPan = v195
    end

    if v142 and v142.muzzle then
        v194 = Instance.new("Attachment")
        v194.Name = "ViewMuzzle"
        v194.Position = v142.muzzle * (v163 / v161)
        v194.Parent = v131
    end

    local v196 = -(v21.hand.Z + cfg.pos.Z)

    local function asOffsets(a198)
        --[[
          name: asOffsets
          line: 794
          upvalues:
            BladeClips (copy, index: 1)
            styleRot (copy, index: 2)
            v21 (copy, index: 3)
            cfg (ref,  index: 4)
        ]]
        if type(a198) ~= "table" then
            return nil, nil
        end

        local v199 = BladeClips.Frame(a198.pos, a198.tip, a198.edge)
        local x, y, z = (v199.Rotation * styleRot:Inverse()):ToEulerAnglesYXZ()

        return v199.Position - (v21.hand + cfg.pos), (Vector3.new(x, y, z))
    end

    blockP, blockR = asOffsets(cfg.blockFrame)
    local drawP, drawR = asOffsets(cfg.drawFrame)
    local v205 = 0
    brace3 = v205

    for _, v207 in corners do
        brace3 = math.max(brace3, v207.Z)
    end

    local v208 = {model = v121, gripInv = v169:Inverse(), pivotRel = v131.CFrame:ToObjectSpace(v121:GetPivot()), kind = kind, cfg = cfg, id = id, key = key, style = style, styleRot = styleRot, norm = norm, bladeLen = v175, blockP = blockP, blockR = blockR, drawP = drawP, drawR = drawR, brace = brace3}
    local clips = BladeClips.SETS[kind] or ItemClips.For(id, kind)
    v208.clips = clips
    local item = ItemClips.ITEMS[id]
    v208.drawFrom = item and item.drawFrom or BladeClips.DRAW[kind] or ItemClips.DRAW[kind]
    v208.corners = corners

    if v194 and v194:IsA("Attachment") then
        v139 = v194
    else
        v139 = if tip and tip:IsA("Attachment") then tip else nil
    end

    v208.muzzle = v139
    v208.tipAtt = if tip and tip:IsA("Attachment") then tip else nil
    v208.gripAtt = if rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then rightGripAttachment2 else nil
    v208.pan = viewPan
    v208.hammer = hammerOf(v121, v131)
    v208.frizzen = hammerOf(v121, v131, "Frizzen", "FrizzenPivot", "Open")
    local v211 = if v194 and v194:IsA("Attachment") then v194 else nil
    v208.rod = rodOf(v121, v131, v211)
    local v212 = if id == "longbow" then v121:FindFirstChild("Neon", true) else nil

    if not v212 or not v212:IsA("BasePart") then
        inlay = nil
    else
        local surfaceAppearance = v212:FindFirstChildOfClass("SurfaceAppearance")

        if surfaceAppearance
            and pcall(
                function()
                    --[[
                      line: 846
                      upvalues:
                        surfaceAppearance (copy, index: 1)
                    ]]
                    return surfaceAppearance.Color
                end
            )
        then
            inlay = {part = v212, rest = Color3.new(0.85, 0.85, 0.85), sa = surfaceAppearance}
        else
            inlay = {part = v212, rest = v212.Color}
        end
    end

    v208.inlay = inlay
    local v214 = v131:FindFirstChild("ArrowTip", true)
    v208.arrowTip = if v214 and v214:IsA("Attachment") then v214 else nil
    v214 = v121:FindFirstChild("Strip", true)

    if v214 and v214:IsA("BasePart") then
        v214.Transparency = 0
        strip2 = {part = v214, size = v214.Size, rest = v131.CFrame:ToObjectSpace(v214.CFrame)}
    else
        strip2 = nil
    end

    v208.strip = strip2
    local stone = v121:FindFirstChild("Stone", true)
    v208.stone = if stone and stone:IsA("BasePart") then stone else nil

    local function pt(a217)
        --[[
          name: pt
          line: 870
          upvalues:
            v131 (copy, index: 1)
            norm (copy, index: 2)
            v169 (copy, index: 3)
        ]]
        local v218 = v131:FindFirstChild(a217)

        if v218 and v218:IsA("Attachment") then
            return ((norm * v169:Inverse()):PointToWorldSpace(v218.Position))
        end

        return nil
    end

    local nockTop = v131:FindFirstChild("NockTop")
    local v220 = if nockTop and nockTop:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(nockTop.Position) else nil
    local nockBottom = v131:FindFirstChild("NockBottom")
    local v222 = if nockBottom and nockBottom:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(nockBottom.Position) else nil
    local brace = v131:FindFirstChild("Brace")
    local v224 = if brace and brace:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(brace.Position) else nil
    local nockPoint = v131:FindFirstChild("NockPoint")
    local v226 = if nockPoint and nockPoint:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(nockPoint.Position) else nil
    local rest = v131:FindFirstChild("Rest")
    local v228 = if rest and rest:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(rest.Position) else nil
    v208.bow = v220
        and v222
        and v224
        and v226
        and v228
        and {top = v220, bottom = v222, brace = v224, nock = v226, rest = v228}
        or nil

    local function pt2(a230)
        --[[
          name: pt
          line: 880
          upvalues:
            v131 (copy, index: 1)
            norm (copy, index: 2)
            v169 (copy, index: 3)
        ]]
        local v231 = v131:FindFirstChild(a230)

        if v231 and v231:IsA("Attachment") then
            return ((norm * v169:Inverse()):PointToWorldSpace(v231.Position))
        end

        return nil
    end

    local stringLeft = v131:FindFirstChild("StringLeft")
    local v233 = if stringLeft and stringLeft:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(stringLeft.Position) else nil
    local stringRight = v131:FindFirstChild("StringRight")
    local v235 = if stringRight and stringRight:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(stringRight.Position) else nil
    local nut = v131:FindFirstChild("Nut")
    local v237 = if nut and nut:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(nut.Position) else nil
    local brace2 = v131:FindFirstChild("Brace")
    local v239 = if brace2 and brace2:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(brace2.Position) else nil
    v208.xbow = kind == "Crossbow"
        and v233
        and v235
        and v237
        and v239
        and {left = v233, right = v235, nut = v237, brace = v239}
        or nil
    v208.tipCanon = if tip and tip:IsA("Attachment") then (norm * v169:Inverse()):PointToWorldSpace(tip.Position) else nil
    v208.handle = v131
    v208.leftFist = leftFist
    v208.viewStrings = viewStrings
    v208.viewStringBase = if viewStrings then viewStrings[1].Size else nil
    v208.wallDist = v196 + v179 + v21.wallMargin
    v208.wallRot = math.min(v21.wallRotMax, math.deg((math.asin((math.clamp(v179 / math.max(cfg.len, 0.05), 0, 1))))) + 12) * 0.017453292519943295
    v208.hands = v162 ~= nil
    v208.viewScale = v163 / v161
    local len = if v142 and v142.len then v142.len else cfg.len
    v208.oldScale = len / v161

    if leftFist then
        leftFist.part.Parent = v121
    end

    v121.Name = "TribesViewModel_" .. id
    v25[key] = v208

    return v208
end

local spring = Spring.new(Vector3.new(0, 0, 0), v21.poseHz, v21.poseDamp)
local spring2 = Spring.new(Vector3.new(0, 0, 0), v21.poseHz, v21.poseDamp)
local spring3 = Spring.new(0, v21.airHz, v21.airDamp)
local spring4 = Spring.new(0, v21.airHz, v21.airDamp)
local spring5 = Spring.new(0, v21.landHz, v21.landDamp)
local spring6 = Spring.new(Vector3.new(0, 0, 0), v21.swayHz, v21.swayDamp)
local spring7 = Spring.new(Vector3.new(0, 0, 0), v21.mvHz, v21.mvDamp)
local spring8 = Spring.new(Vector3.new(0, 0, 0), v21.mvHz, v21.mvDamp)
local spring9 = Spring.new(Vector3.new(0, 0, 0), v21.kickHz, v21.kickDamp)
local spring10 = Spring.new(Vector3.new(0, 0, 0), v21.kickHz, v21.kickDamp)
local spring11 = Spring.new(0, v21.equipHz, v21.equipDamp)
local v252 = {
    shown = nil,
    wantId = nil,
    dropAt = nil,
    hiddenUntil = 0,
    action = nil,
    actT0 = 0,
    actDur = 1,
    actMirror = 1,
    block = false,
    parry = false,
    charge = false,
    chargeT0 = 0,
    chargeTime = 0.6,
    draw = false,
    drawT0 = 0,
    drawTime = 1,
    wind = false,
    windT0 = 0,
    windTime = 0.5,
    windHold = 0,
    windK = 0,
    windHalf = false,
    throwN = 0,
    looseAt = nil,
    nocked = true,
    nockT0 = -10,
    shotN = 0,
    arrowTip = nil,
    inlayLvl = 0,
    inlayFrom = Color3.new(),
    inlayT0 = -10,
    bite = 0,
    spinA = 0,
    spinT0 = -10,
    stringV = 0,
    stringT0 = -10,
    stripV = 0.25,
    useOutUntil = nil,
    use = false,
    useT0 = 0,
    useTime = 1,
    reload = false,
    reloadT0 = 0,
    reloadTime = 1,
    grounded = true,
    minVy = 0,
    lastYaw = nil,
    lastPitch = nil,
    lastRootY = nil,
    vy = 0,
    step = 0,
    now = 0,
    spent = false,
    clip = nil,
    clipT0 = 0,
    clipFrom = CFrame.identity,
    clipScale = 1,
    lastFrame = nil,
    frame = nil,
    layerPos = Vector3.new(0, 0, 0),
    layerRot = Vector3.new(0, 0, 0),
    spark = false,
    wallPush = 0,
    restFrame = CFrame.identity,
    rawVel = nil,
    clipFromVel = nil,
    lastFrameT = 0,
    clipName = nil,
    clipFx = 1,
    fxQueue = {},
    pendingDraw = nil,
    vanishAt = nil,
    shakeUntil = 0,
    embers = false,
    fuse = 0,
    arrowKind = "Arrow",
    sim = false,
    release = nil,
    releaseT = 0,
    boltIn = true,
    boltT0 = -10,
    drawHold = 0,
    drawHalf = false,
    drawFull = false,
    chargeFull = false,
    hammerTarget = 0,
    frizzenTarget = 0,
    rodV = 0,
    windFull = false,
    leftLast = nil,
    leftFrom = CFrame.identity,
    leftFromVel = nil,
    leftVel = nil,
    leftFrame = nil,
    leftOut = false,
    leftVanishAt = nil,
    leftCatchT = -10,
    lastLungeT = nil,
    lastLungeName = nil,
    refreshGlintAt = nil,
    refreshFF = nil,
    leftOutAt = -10,
    leftSeenOut = false,
    handsHidden = false,
    rig = nil
}
local spring12 = Spring.new(Vector3.new(0, 0, 0), v21.retHz, v21.retDamp)
local spring13 = Spring.new(0, 16, 0.45)
local spring14 = Spring.new(0, 14, 0.4)
local spring15 = Spring.new(Vector3.new(0, 0, 0), v21.retHz, v21.retDamp)

local function resetState()
    --[[
      name: resetState
      line: 1016
      upvalues:
        spring (copy, index: 1)
        spring2 (copy, index: 2)
        spring3 (copy, index: 3)
        spring4 (copy, index: 4)
        spring5 (copy, index: 5)
        spring6 (copy, index: 6)
        spring7 (copy, index: 7)
        spring8 (copy, index: 8)
        spring9 (copy, index: 9)
        spring10 (copy, index: 10)
        spring11 (copy, index: 11)
        spring12 (copy, index: 12)
        spring15 (copy, index: 13)
        v252 (copy, index: 14)
        BladeSmear (copy, index: 15)
        ViewFx (copy, index: 16)
        Hands (copy, index: 17)
    ]]
    spring:Snap(Vector3.new(0, 0, 0))
    spring2:Snap(Vector3.new(0, 0, 0))
    spring3:Snap(0)
    spring4:Snap(0)
    spring5:Snap(0)
    spring6:Snap(Vector3.new(0, 0, 0))
    spring7:Snap(Vector3.new(0, 0, 0))
    spring8:Snap(Vector3.new(0, 0, 0))
    spring9:Snap(Vector3.new(0, 0, 0))
    spring10:Snap(Vector3.new(0, 0, 0))
    spring11:Snap(0)
    spring12:Snap(Vector3.new(0, 0, 0))
    spring15:Snap(Vector3.new(0, 0, 0))
    v252.action = nil
    v252.clip = nil
    v252.lastFrame = nil
    v252.frame = nil
    v252.spark = false
    v252.rawVel = nil
    v252.leftLast = nil
    v252.leftFromVel = nil
    v252.leftVel = nil
    v252.leftFrame = nil
    v252.leftOut = false
    v252.leftVanishAt = nil
    v252.leftCatchT = -10
    v252.leftOutAt = -10
    v252.leftSeenOut = false
    v252.lastLungeT = nil
    v252.lastLungeName = nil
    v252.refreshGlintAt = nil
    v252.refreshFF = nil
    v252.clipName = nil
    v252.pendingDraw = nil
    v252.vanishAt = nil
    v252.drawHold = 0
    v252.drawHalf = false
    v252.drawFull = false
    v252.nocked = true
    v252.nockT0 = -10
    v252.shotN = 0
    v252.looseAt = nil
    v252.windHold = 0
    v252.windK = 0
    v252.windFull = false
    v252.windHalf = false
    v252.throwN = 0
    v252.bite = 0
    v252.stringV = 0
    v252.stringT0 = -10
    v252.stripV = 0.25
    v252.useOutUntil = nil
    v252.spinA = 0
    v252.spinT0 = -10
    table.clear(v252.fxQueue)
    BladeSmear.Hide()
    ViewFx.Hide()
    v252.embers = false
    v252.fuse = 0
    v252.block = false
    v252.parry = false
    v252.charge = false
    v252.draw = false
    v252.wind = false
    v252.use = false
    v252.reload = false
    v252.dropAt = nil
    v252.hiddenUntil = 0
    v252.lastYaw = nil
    v252.lastPitch = nil
    v252.lastRootY = nil
    v252.vy = 0
    v252.minVy = 0
    v252.grounded = true
    v252.handsHidden = false
    Hands.Reset()
    Hands.Hide()
end

local function startAction(action, a260, a261)
    --[[
      name: startAction
      line: 1057
      upvalues:
        v24 (copy, index: 1)
        v252 (copy, index: 2)
    ]]
    local v262 = v24[action]
    if not v262 then
        return
    end

    v252.action = action
    v252.actT0 = v252.now
    v252.actDur = a260 or v262.dur
    v252.actMirror = a261 or 1
end

local function rise()
    --[[
      name: rise
      line: 1068
      upvalues:
        spring11 (copy, index: 1)
    ]]
    spring11.value = -1
    spring11.velocity = 0
    spring11.target = 0
end

local function startClip(clipName, a266: number?, a267, a268)
    --[[
      name: startClip
      line: 1074
      upvalues:
        v252 (copy, index: 1)
        spring12 (copy, index: 2)
        spring15 (copy, index: 3)
    ]]
    local clip = if const v269 = if v252.shown then v252.shown.clips else nil then v269[clipName] else nil

    if not clip then
        return false
    end

    v252.clip = clip
    v252.clipName = clipName
    v252.clipFx = 1
    v252.clipFrom = a267 or v252.lastFrame or v252.restFrame
    v252.clipFromVel = if a267 then nil else v252.rawVel
    v252.leftFrom = a267 or v252.leftLast or v252.restFrame
    v252.leftFromVel = if a267 then nil else v252.leftVel
    local lastFrameT = v252.lastFrameT
    v252.clipT0 = if not a267 and v252.lastFrame and 0 <= v252.now - lastFrameT and v252.now - lastFrameT < 0.1 then lastFrameT else v252.now
    v252.clipScale = a268
        or (if a266 and 0 < a266 and 0 < clip.contact then math.clamp(a266 / clip.contact, 0.6, 1.8) else 1)
    spring12:Snap(Vector3.new(0, 0, 0))
    spring15:Snap(Vector3.new(0, 0, 0))

    return true
end

local function hasClip(clipKey)
    --[[
      name: hasClip
      line: 1099
      upvalues:
        v252 (copy, index: 1)
    ]]
    local shown = v252.shown
    return shown ~= nil and shown.clips ~= nil and (shown.clips[clipKey] ~= nil)
end

local function clipTime(a276)
    --[[
      name: clipTime
      line: 1105
      upvalues:
        v252 (copy, index: 1)
    ]]
    return a276 - v252.clipT0
end

local function smooth(a278: number)
    --[[
      name: smooth
      line: 1112
    ]]
    local clampedValue = math.clamp(a278, 0, 1)
    return clampedValue * clampedValue * (3 - (clampedValue * 2))
end

local function onEvent(a281, options)
    --[[
      name: onEvent
      line: 1117
      upvalues:
        v252 (copy, index: 1)
        Hands (copy, index: 2)
        BladeClips (copy, index: 3)
        ItemClips (copy, index: 4)
        startClip (copy, index: 5)
        v24 (copy, index: 6)
        spring9 (copy, index: 7)
        spring10 (copy, index: 8)
        spring13 (copy, index: 9)
        spring14 (copy, index: 10)
        v21 (copy, index: 11)
    ]]
    local v283 = options or {}
    local shown = v252.shown
    local v285 = if shown then shown.kind else nil

    if shown and shown.hands then
        if a281 == "Fire" then
            v252.shotN += 1
            v252.stringT0 = v252.now
        end

        if a281 == "Draw" then
            v252.draw = v283.on == true
            v252.drawT0, v252.drawTime = v252.now - Hands.Lost(), math.max(0.1, (tonumber(v283.time) or 1))

            if v252.draw then
                local v286 = type(v283.arrow) ~= "string" and "Arrow" or v283.arrow
                v252.arrowKind = v286
                v252.drawHalf = false
                v252.drawFull = false
                v252.drawHold = 0

                if not v252.nocked then
                    v252.nocked, v252.nockT0 = true, v252.now
                end
            end
        elseif a281 == "Release" then
            v252.draw = false
            v252.nocked = false
            v252.drawHold = v252.now + 0.16
        end

        Hands.Event(a281, v283, v252.now)

        if a281 == "Throw" and shown.stone then
            v252.looseAt = v252.now + Hands.ReleaseIn(v252.now)
            return
        end

        if a281 == "Hurl" then
            v252.leftVanishAt = v252.now + Hands.ReleaseIn(v252.now)
        end

        return
    end

    if a281 == "Swing" then
        local v287
        local number = tonumber(v283.step) or 1
        local finisher = v283.finisher == true

        if v285 == "Sword" then
            v287 = BladeClips.Pick(v285, number, finisher)
        elseif v285 == "Dagger" then
            v287 = BladeClips.Pick(v285, number, finisher)
        elseif v285 then
            local pick = ItemClips.Pick
            local v291 = v283.oneHanded == true or v252.leftOut
            v287 = pick(v285, number, finisher, v291)
        else
            v287 = nil
        end

        if v285 == "Shield" and v287 == "bash" then
            v252.shotN += 1

            if v252.shotN % 2 == 0 then
                local shown2 = v252.shown

                if shown2 ~= nil and shown2.clips ~= nil and shown2.clips.bash2 ~= nil then
                    v287 = "bash2"
                end
            end
        end

        if v287 and startClip(v287, (tonumber(v283.hitDelay))) then
            return
        end

        if v285 == "Shield" then
            local stab = v24.stab
            if not stab then
                return
            end

            v252.action = "stab"
            v252.actT0 = v252.now
            v252.actDur = stab.dur
            v252.actMirror = 1

            return
        end

        if v285 == "Axe" then
            local chop = v24.chop
            if not chop then
                return
            end

            v252.action = "chop"
            v252.actT0 = v252.now
            v252.actDur = chop.dur
            v252.actMirror = 1

            return
        end

        if v285 == "Club" then
            local smash = v24.smash
            if not smash then
                return
            end

            v252.action = "smash"
            v252.actT0 = v252.now
            v252.actDur = smash.dur
            v252.actMirror = 1

            return
        end

        if v285 == "Spear" then
            local thrust = v24.thrust
            if not thrust then
                return
            end

            v252.action = "thrust"
            v252.actT0 = v252.now
            v252.actDur = thrust.dur
            v252.actMirror = 1
        end
    elseif a281 == "Parry" then
        local parry = v252.parry
        v252.parry = v283.on == true

        if v252.parry and not parry then
            startClip("parry_in")
            return
        end

        if parry and not v252.parry then
            startClip("parry_out")
        end
    elseif a281 == "Parried" then
        v252.parry = false

        if not startClip("parry_hit") then
            spring9:Impulse(Vector3.new(0.029999999329447746, -0.03999999910593033, 0.07999999821186066))
        end
    else
        if a281 == "Hurl" then
            local v298 = if shown and shown.clips then shown.clips.throw else nil

            if v298 and startClip("throw") then
                v252.leftVanishAt = v252.now + ((v298.vanishLeft or 0.06) * v252.clipScale)
                return
            end

            v252.leftOut, v252.leftOutAt = true, v252.now

            return
        end

        if a281 == "Catch" then
            if v252.leftOut or v252.leftVanishAt then
                v252.leftOut = false
                v252.leftVanishAt = nil
                v252.leftSeenOut = false
                v252.leftCatchT = v252.now
            end
        elseif a281 == "Block" then
            local block = v252.block
            v252.block = v283.on == true

            if v252.block and not block then
                startClip("block_in")
                return
            end

            if block and not v252.block then
                startClip("block_out")
            end
        else
            if a281 == "Charge" then
                v252.charge = v283.on == true
                v252.chargeT0, v252.chargeTime = v252.now, tonumber(v283.time) or 0.6
                v252.chargeFull = false

                return
            end

            if a281 == "Heavy" then
                v252.charge = false

                if not startClip("heavy", (tonumber(v283.hitDelay))) then
                    local heavy = v24.heavy
                    if not heavy then
                        return
                    end

                    v252.action = "heavy"
                    v252.actT0 = v252.now
                    v252.actDur = heavy.dur
                    v252.actMirror = 1
                end
            elseif a281 == "Lunge" then
                v252.charge = false
                local number = tonumber(v283.time) or 0.25
                local v302 = "lunge"
                local shown3 = v252.shown

                if shown3 ~= nil and shown3.clips ~= nil and shown3.clips.lunge_b ~= nil then
                    local v304 = v252.now - v252.clipT0
                    local v305 = not v252.lastLungeT and math.huge or v252.now - v252.lastLungeT

                    if v252.clipName == "sweep_r" and v304 < 0.45
                        or ((v252.clipName == "lunge" or v252.clipName == "lunge_c")
                            and 0.22 < v304
                            and v304 < 0.34)
                    then
                        v302 = "lunge_b"
                    elseif 0 <= v305 and v305 < 1.5 and v252.lastLungeName == "lunge" then
                        local shown4 = v252.shown

                        if shown4 ~= nil and shown4.clips ~= nil and shown4.clips.lunge_c ~= nil then
                            v302 = "lunge_c"
                        end
                    end
                end

                v252.lastLungeT = v252.now
                v252.lastLungeName = v302
                local lungeRef = v252.shown
                    and v252.shown.clips
                    and v252.shown.clips[v302]
                    and v252.shown.clips[v302].lungeRef
                    or 0.24

                if v252.refreshGlintAt or v252.refreshFF then
                    v252.refreshGlintAt = v252.now
                end

                v252.refreshFF = nil

                if not startClip(v302, nil, nil, (math.clamp(number / lungeRef, 0.6, 2))) then
                    local v308 = number + 0.3
                    local lunge = v24.lunge
                    if not lunge then
                        return
                    end

                    v252.action = "lunge"
                    v252.actT0 = v252.now
                    v252.actDur = v308 or lunge.dur
                    v252.actMirror = 1
                end
            else
                if a281 == "Refresh" then
                    local clip = v252.clip

                    if not clip
                        or not clip.refreshAt
                        or not v252.clipScale
                        or not ((v252.now - v252.clipT0) / v252.clipScale < clip.refreshAt)
                    then
                        v252.refreshGlintAt = v252.now
                        return
                    end

                    v252.refreshFF = clip.refreshAt
                    v252.refreshGlintAt = nil

                    return
                end

                if a281 == "Draw" then
                    v252.draw = v283.on == true
                    v252.drawT0, v252.drawTime = v252.now, math.max(0.1, (tonumber(v283.time) or 1))

                    if v252.draw then
                        local arrow

                        if type(v283.arrow) ~= "string" then
                            arrow = "Arrow"
                        else
                            arrow = v283.arrow
                        end

                        v252.arrowKind = arrow
                        v252.drawHalf = false
                        v252.drawFull = false
                        v252.drawHold = 0

                        if not v252.nocked then
                            v252.nocked, v252.nockT0 = true, v252.now
                        end

                        startClip("nock")
                    end
                elseif a281 == "Release" then
                    local kick
                    v252.draw = false
                    v252.nocked = false
                    v252.drawHold = v252.now + 0.16
                    local clampedValue = math.clamp((tonumber(v283.charge) or 1), 0.2, 1)

                    if not shown or not shown.cfg.kick then
                        kick = 1
                    else
                        kick = shown.cfg.kick
                    end

                    local v314 = clampedValue * kick

                    if not startClip("release") then
                        spring9:Impulse(Vector3.new(0, 0.20000000298023224, 1.2000000476837158) * v314)
                        spring10:Impulse((Vector3.new(120, 0, 0) * v314) * 0.017453292519943295)
                    end
                else
                    if a281 == "Fire" then
                        v252.boltIn = false
                        v252.stringV, v252.stringT0 = 1, v252.now
                        v252.hammerTarget = 1
                        spring13.velocity = 30
                        v252.frizzenTarget = 1
                        spring14.velocity = 22
                        local v315 = (v252.clipName == "draw" or v252.clipName == "redraw")
                            and v252.clip ~= nil
                            and v252.now - v252.clipT0 < (v252.clip.release * v252.clipScale) * 0.7
                        local kick
                        local v317 = false

                        if v315 then
                            table.insert(v252.fxQueue, "muzzle")
                        end

                        local v318 = v252
                        v318.shotN += 1

                        if not v315 and startClip("fire") then
                            local vector3 = ({Musket = Vector3.new(160, 80, 280), Blunderbuss = Vector3.new(220, 80, 260), Pistol = Vector3.new(340, 60, 220), Crossbow = Vector3.new(130, 50, 90)})[v285
                                or ""]
                                or Vector3.new(150, 60, 150)
                            local random = Random.new((v252.shotN * 7919) + 17)
                            spring10:Impulse(Vector3.new(random:NextNumber(-1, 1) * vector3.X, random:NextNumber(-1, 1) * vector3.Y, random:NextNumber(-1, 1) * vector3.Z) * 0.017453292519943295)

                            return
                        end

                        local v321 = (tonumber(v283.kick) or 2) / 3

                        if shown then
                            if shown.cfg.kick then
                                kick = shown.cfg.kick
                            else
                                v317 = true
                            end
                        else
                            v317 = true
                        end

                        if v317 then
                            kick = 1
                        end

                        local v322 = math.min(v321 * kick, 3.5)
                        spring9:Impulse(Vector3.new(0, 0.5, 3) * v322)
                        spring10:Impulse((Vector3.new(420, (math.random() - 0.5) * 40, (math.random() - 0.5) * 40) * v322) * 0.017453292519943295)

                        return
                    end

                    if a281 == "Reload" then
                        local reload
                        local reloadTime = math.max(0.2, (tonumber(v283.time) or 1.2))

                        if shown then
                            if shown.clips then
                                reload = shown.clips.reload
                            else
                                reload = nil
                            end
                        else
                            reload = nil
                        end

                        if not reload then
                            v252.reload = true
                            v252.reloadT0 = v252.now
                            v252.reloadTime = reloadTime

                            return
                        end

                        local v325 = reload.span or reload.release
                        startClip("reload", nil, nil, (math.clamp(reloadTime / v325, 0.35, 2.5)))

                        return
                    end

                    if a281 == "ReloadEnd" then
                        v252.reload = false
                        return
                    end

                    if a281 ~= "Windup" then
                        if a281 == "Throw" then
                            v252.throwN += 1
                            local clipKey = shown
                                and shown.clips
                                and shown.clips.throw2
                                and v252.throwN % 2 == 0
                                and "throw2"
                                or "throw"
                            local v327 = if shown and shown.clips then shown.clips[clipKey] else nil

                            if v252.wind then
                                local vanish
                                local clampedValue = math.clamp((v252.now - v252.windT0) / v252.windTime, 0, 1)
                                local clampedValue2 = math.clamp((v252.now - v252.windT0) / 0.12, 0, 1)
                                local v331 = clampedValue2 * clampedValue2 * (3 - (clampedValue2 * 2)) * 0.75
                                local clampedValue3 = math.clamp(clampedValue, 0, 1)
                                v252.windK = v331 + ((clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))) * 0.25)
                                local now = v252.now

                                if v327 and v327.vanish then
                                    vanish = v327.vanish
                                else
                                    vanish = 0.07
                                end

                                v252.windHold = (now + vanish) + 0.06
                            end

                            v252.wind = false

                            if v327 and startClip(clipKey) then
                                if v327.vanish then
                                    v252.vanishAt = v252.now + (v327.vanish * v252.clipScale)
                                    v252.hiddenUntil = v252.vanishAt + (ItemClips.HIDE[v285 or ""] or 0.45)

                                    return
                                end

                                if v327.loose then
                                    v252.looseAt = v252.now + (v327.loose * v252.clipScale)
                                end
                            else
                                if const throw = v24.throw then
                                    v252.action = "throw"
                                    v252.actT0 = v252.now
                                    v252.actDur = throw.dur
                                    v252.actMirror = 1
                                end

                                v252.hiddenUntil = v252.now + 0.5
                            end
                        elseif a281 ~= "Use" then
                            if a281 == "Place" then
                                local v335 = if shown and shown.clips then shown.clips.place else nil

                                if v335 and startClip("place") then
                                    v252.vanishAt = v252.now + (v335.vanish or 0.2)
                                    v252.hiddenUntil = v252.vanishAt + (ItemClips.HIDE[v285 or ""] or 0.5)

                                    return
                                elseif const place = v24.place then
                                    v252.action = "place"
                                    v252.actT0 = v252.now
                                    v252.actDur = place.dur
                                    v252.actMirror = 1
                                end

                                v252.hiddenUntil = v252.now + 0.6

                                return
                            end

                            if a281 == "Hurt" then
                                local v337

                                if v283.blocked and v252.block and shown then
                                    if shown.cfg.blockFrame then
                                        v252.spark = true
                                    else
                                        local shown5 = v252.shown

                                        if shown5 ~= nil
                                            and shown5.clips ~= nil
                                            and (shown5.clips.block_hit ~= nil)
                                        then
                                            startClip("block_hit")
                                            table.insert(v252.fxQueue, "rimspark")
                                        end
                                    end
                                end

                                local clampedValue = math.clamp((tonumber(v283.amount) or 10) / 40, 0.2, 1.2)

                                if v283.blocked then
                                    v337 = 0.5
                                else
                                    v337 = 1
                                end

                                local v340 = clampedValue * v337
                                spring10:Impulse(((Vector3.new((math.random() - 0.3) * 2, (math.random() - 0.5) * 2, (math.random() - 0.5) * 2.5) * v21.hurtRot) * v340) * 0.017453292519943295)
                                spring9:Impulse(Vector3.new(0, -v21.hurtPos, v21.hurtPos * 0.6) * v340)
                            end
                        else
                            local use = v252.use
                            v252.use = v283.on == true
                            v252.useT0, v252.useTime = v252.now, math.max(0.2, (tonumber(v283.time) or 1))

                            if v252.use and not use then
                                v252.bite = 0
                                startClip("use_in")

                                return
                            end

                            if not v252.use and use then
                                v252.useOutUntil = v252.now + 0.45

                                if not v283.done then
                                    startClip("use_out")
                                    return
                                end

                                if not startClip("use_done") then
                                    spring9:Impulse(Vector3.new(0, 0.5, 0))
                                end
                            elseif v283.done then
                                spring9:Impulse(Vector3.new(0, 0.5, 0))
                            end
                        end
                    else
                        v252.wind = v283.on == true
                        v252.windFull = false
                        v252.windHalf = false
                        v252.windHold = 0
                        v252.windT0, v252.windTime = v252.now, math.max(0.1, (tonumber(v283.time) or 0.5))

                        if v252.wind then
                            startClip("windup")
                        end
                    end
                end
            end
        end
    end
end

local function evalKeys(keys, a344)
    --[[
      name: evalKeys
      line: 1414
    ]]
    local keyKey = #keys

    if a344 <= keys[1][1] then
        return keys[1][2], keys[1][3]
    end

    local key, key2, v348, v349

    for keyKey2 = 1, keyKey - 1 do
        key = keys[keyKey2]
        key2 = keys[keyKey2 + 1]
        v348 = key[1]
        v349 = key2[1]

        if a344 <= v349 then
            local clampedValue = math.clamp((a344 - v348) / math.max(v349 - v348, 1e-04), 0, 1)
            local alpha = clampedValue * clampedValue * (3 - (clampedValue * 2))

            return key[2]:Lerp(key2[2], alpha), key[3]:Lerp(key2[3], alpha)
        end
    end

    return keys[keyKey][2], keys[keyKey][3]
end

local function wrap(a354)
    --[[
      name: wrap
      line: 1430
    ]]
    return ((a354 + math.pi) % math.tau) - math.pi
end

local v355 = v1

local function step(a357)
    --[[
      name: step
      line: 1442
      upvalues:
        v252 (copy, index: 1)
        v22 (copy, index: 2)
        v21 (copy, index: 3)
        prepare (copy, index: 4)
        spring12 (copy, index: 5)
        spring15 (copy, index: 6)
        ViewFx (copy, index: 7)
        spring13 (copy, index: 8)
        spring14 (copy, index: 9)
        Hands (copy, index: 10)
        spring11 (copy, index: 11)
        v355 (ref,  index: 12)
        spring5 (copy, index: 13)
        spring6 (copy, index: 14)
        spring9 (copy, index: 15)
        spring10 (copy, index: 16)
        spring (copy, index: 17)
        spring2 (copy, index: 18)
        spring3 (copy, index: 19)
        spring4 (copy, index: 20)
        spring7 (copy, index: 21)
        spring8 (copy, index: 22)
        v24 (copy, index: 23)
        evalKeys (copy, index: 24)
        startClip (copy, index: 25)
        BladeClips (copy, index: 26)
        evalTrack (copy, index: 27)
    ]]
    local wantId

    do
        local dt = math.clamp(a357.dt, 0.004166666666666667, 0.1)
        local now = a357.now
        v252.now = now

        if not a357.visible or not a357.id or not a357.kind or not v22[a357.kind] then
            wantId = nil
        else
            wantId = a357.id .. "@" .. (a357.skin or "")
        end

        if wantId ~= v252.wantId then
            v252.wantId = wantId

            if v252.shown and v252.shown.key ~= wantId and not v252.dropAt then
                v252.dropAt = now
            end
        end

        if v252.dropAt and v252.shown and v252.shown.key == v252.wantId then
            v252.dropAt = nil
        end

        do
            local v361 = if v252.shown then v252.shown.key else nil

            do
                local v362, v363, v364 = false, false, false

                if v361 ~= v252.wantId then
                    if v252.shown == nil then
                        v362 = true
                    elseif v252.dropAt ~= nil then
                        local v365 = now - v252.dropAt

                        if v21.dropTime <= v365 then
                            v362 = true
                        end
                    end
                end

                if v362 then
                    do
                        local shown
                        v252.dropAt = nil

                        if v252.wantId then
                            shown = prepare(a357.id, a357.kind, a357.skin)
                        else
                            shown = nil
                        end

                        v252.shown = shown
                        v252.action = nil
                        v252.clip = nil
                        v252.lastFrame = nil
                        v252.rawVel = nil
                        v252.clipName = nil
                        spring12:Snap(Vector3.new(0, 0, 0))
                        spring15:Snap(Vector3.new(0, 0, 0))
                        v252.block = false
                        v252.parry = false
                        v252.charge = false
                        v252.draw = false
                        v252.wind = false
                        v252.use = false
                        v252.reload = false
                        v252.hiddenUntil = 0
                        v252.vanishAt = nil
                        v252.drawHold = 0
                        v252.windHold = 0
                        v252.looseAt = nil
                        v252.nocked = false
                        v252.nockT0 = -10
                        v252.stringV = 0
                        v252.stringT0 = -10
                        table.clear(v252.fxQueue)

                        if v252.embers then
                            v252.embers = false
                            ViewFx.Play("embers", CFrame.identity, {on = false})
                        end
                    end

                    if 0 < v252.fuse then
                        v252.fuse = 0
                        ViewFx.Play("fuse", CFrame.identity, {on = false})
                    end

                    v252.boltIn = true
                    v252.boltT0 = -10
                    v252.hammerTarget = 0.5
                    spring13:Snap(0.5)
                    v252.frizzenTarget = 0
                    spring14:Snap(0)

                    if v252.shown then
                        if v252.shown.hands then
                            Hands.Begin(v252.shown, now)
                        else
                            v363 = true
                        end
                    else
                        v363 = true
                    end
                end

                if v363 and v252.shown then
                    Hands.Reset()

                    if v252.shown.drawFrom then
                        if v252.shown.clips then
                            if v252.shown.clips.draw then
                                spring11:Snap(0)
                                v252.pendingDraw = "draw"
                            else
                                v364 = true
                            end
                        else
                            v364 = true
                        end
                    else
                        v364 = true
                    end
                end

                if v364 then
                    spring11.value = -1
                    spring11.velocity = 0
                    spring11.target = 0
                end
            end
        end

        local shown = v252.shown
        if not shown then
            Hands.Reset()
            return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), nil
        end

        if shown.hands then
            local step = Hands.Step
            local v369 = {dt = dt, now = now, cam = a357.cam, fov = a357.fov, grounded = a357.grounded, sliding = a357.sliding, aiming = a357.aiming, bobPhase = a357.bobPhase, wall = a357.wall, vel = a357.vel, rootY = a357.rootY, dropping = v252.dropAt ~= nil, bowFull = if shown.bow then v355(shown) else nil}

            do
                local v370 = step(v369)
                if not v370 then
                    return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), nil
                end

                do
                    local v371 = a357.charges ~= nil and a357.charges <= 0 and not Hands.Throwing(now)
                    v252.frame, v252.clip, v252.handsHidden = v370.frame, nil, v370.hidden or v371
                    v252.leftFrame = v370.left

                    if a357.offHandOut ~= nil then
                        Hands.SetLeftOut(a357.offHandOut, now)
                    end
                end

                if v252.leftVanishAt and v252.leftVanishAt <= now then
                    v252.leftVanishAt = nil
                end

                if v252.draw then
                    local v372 = (now - v252.drawT0) / v252.drawTime

                    if shown.kind == "Bow" and shown.cfg.stock == nil and 0.5 <= v372 and not v252.drawHalf then
                        v252.drawHalf = true
                        table.insert(v252.fxQueue, "sfx:Gun_Cock")
                    end

                    if 1 <= v372 and not v252.drawFull then
                        v252.drawFull = true
                        table.insert(v252.fxQueue, "fullglint")
                    end
                end

                local movers = v370.movers
                spring13:Snap(movers.hammer or 0)
                spring14:Snap(movers.frizzen or 0)
                v252.rodV = movers.rod or 0
                v252.stringV = movers.string or 0

                do
                    local boltIn = 0.5 < (movers.bolt or 1)

                    if boltIn and not v252.boltIn then
                        v252.boltT0 = now
                    end

                    v252.boltIn = boltIn

                    for _, v376 in v370.fx do
                        do
                            local v377 = v376[2]

                            if v377 == "nock" then
                                v252.nocked = true
                                v252.nockT0 = now
                            end

                            if v377 ~= "beat" then
                                table.insert(v252.fxQueue, v377)
                            end
                        end

                        if type(v376[3]) == "string" then
                            local v378

                            do
                                local fxQueue = v252.fxQueue
                                local v380 = v376[3]

                                if type(v376[4]) == "number" then
                                    v378 = "@" .. v376[4]
                                else
                                    v378 = ""
                                end

                                table.insert(fxQueue, "sfx:" .. v380 .. v378)
                            end
                        end
                    end
                end
            end

            return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), shown
        end

        local lastFrame2
        local cfg = shown.cfg

        if v252.lastRootY and 0 < dt then
            local v383 = (a357.rootY - v252.lastRootY) / dt

            if 150 < math.abs(v383) then
                v383 = 0
            end

            v252.vy += ((v383 - v252.vy) * (1 - math.exp(dt * -14)))
        end

        v252.lastRootY = a357.rootY

        if a357.grounded then
            if not v252.grounded then
                do
                    local v384 = -v252.minVy

                    if 6 < v384 then
                        spring5:Impulse(-math.min(v384 * v21.landK, v21.landMax))
                    end
                end

                v252.minVy = 0
            end
        else
            v252.minVy = math.min(v252.minVy, v252.vy)
        end

        v252.grounded = a357.grounded
        local lookVector = a357.cam.LookVector
        local lastYaw = math.atan2(-lookVector.X, -lookVector.Z)
        local lastPitch = math.asin((math.clamp(lookVector.Y, -1, 1)))

        if v252.lastYaw then
            local v388 = ((lastYaw - v252.lastYaw) + math.pi) % math.tau - math.pi
            local v389 = lastPitch - v252.lastPitch

            if math.abs(v388) < 1.2 and math.abs(v389) < 1.2 then
                spring6.value += (Vector3.new(-v389, -v388, -v388 * 0.5) * v21.swayK)
            end
        end

        v252.lastYaw = lastYaw
        v252.lastPitch = lastPitch
        local v390 = a357.aiming and cfg.aimPos ~= nil
        local v391 = v21.hand + cfg.pos
        local v392 = if a357.touch and not v390 then v21.touchHand else Vector3.new(0, 0, 0)
        local target = v391 + v392
        local target2 = Vector3.new(0, 0, 0)

        if v390 then
            target += cfg.aimPos
            target2 += (cfg.aimRot or Vector3.new(0, 0, 0)) * 0.017453292519943295
        end

        if v252.block and shown.blockP and shown.blockR then
            target += shown.blockP
            target2 += shown.blockR
        elseif v252.block and cfg.block then
            target += cfg.block[1] + Vector3.new(0, math.sin(now * 3) * 0.004, 0)
            target2 += cfg.block[2] * 0.017453292519943295 + Vector3.new(0, 0, (math.sin(now * 2.3) * 0.5) * 0.017453292519943295)
        end

        local v395 = 0
        local v396 = 0

        if v252.charge and cfg.charge then
            local clampedValue = math.clamp((now - v252.chargeT0) / v252.chargeTime, 0, 1)
            local clampedValue2 = math.clamp(clampedValue, 0, 1)
            local v399 = (clampedValue2 * clampedValue2 * (3 - (clampedValue2 * 2))) * 0.15 + 0.85

            if cfg.chargeIn then
                local v400 = math.clamp((now - v252.chargeT0) / cfg.chargeIn, 0, 1) - 1
                v399 *= (((v400 * 3.6) * v400) * v400) + 1 + ((v400 * 2.6) * v400)
            end

            target += cfg.charge[1] * v399
            target2 += (cfg.charge[2] * 0.017453292519943295) * v399
            v395 += (clampedValue * 0.0028) + 0.0012

            if 1 <= clampedValue and not v252.chargeFull then
                v252.chargeFull = true
                spring9:Impulse(Vector3.new(0, 1.5, 1.2000000476837158))
                table.insert(v252.fxQueue, "headglint")
            end
        end

        do
            local v401 = now - (v252.drawHold - 0.16)
            local v402 = not v252.draw and 0 < v252.drawHold and v401 < 0.36

            if (v252.draw or v402) and (cfg.draw or shown.drawP) then
                local v403

                do
                    local v404 = not v252.draw and 1 or math.clamp((now - v252.drawT0) / v252.drawTime, 0, 1)

                    if v252.draw then
                        local clampedValue = math.clamp((now - v252.drawT0) / 0.14, 0, 1)
                        local v406 = clampedValue * clampedValue * (3 - (clampedValue * 2)) * 0.7
                        local clampedValue3 = math.clamp(v404, 0, 1)
                        v403 = v406 + (clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))) * 0.3
                    else
                        local clampedValue = math.clamp((v401 - 0.16) / 0.2, 0, 1)
                        v403 = 1 - clampedValue * clampedValue * (3 - (clampedValue * 2))
                    end

                    if shown.drawP and shown.drawR then
                        target += shown.drawP * v403
                        target2 += shown.drawR * v403
                    elseif cfg.draw then
                        target += cfg.draw[1] * v403
                        target2 += (cfg.draw[2] * 0.017453292519943295) * v403
                    end

                    if v252.draw then
                        if 1 <= v404 then
                            v396 = math.clamp((now - v252.drawT0 - v252.drawTime) / 0.5, 0.3, 1) * 7e-04
                        end

                        do
                            local v409 = shown.kind == "Bow" and cfg.stock == nil

                            if v409 and 0.5 <= v404 and not v252.drawHalf then
                                v252.drawHalf = true
                                spring9:Impulse(Vector3.new(0, -1.100000023841858, 0.8999999761581421))
                                spring10:Impulse(Vector3.new(-3.4906585216522217, 0, 0))
                                table.insert(v252.fxQueue, "sfx:Gun_Cock")
                            end
                        end

                        if 1 <= v404 and not v252.drawFull then
                            v252.drawFull = true
                            spring9:Impulse(Vector3.new(0, -0.800000011920929, 0.6000000238418579))
                            spring10:Impulse(Vector3.new(-2.268928050994873, 0, 0))
                            table.insert(v252.fxQueue, "fullglint")
                        end
                    end
                end
            end
        end

        if v252.wind and cfg.windup then
            local clampedValue = math.clamp((now - v252.windT0) / v252.windTime, 0, 1)

            do
                local clampedValue4 = math.clamp((now - v252.windT0) / 0.12, 0, 1)
                local v412 = clampedValue4 * clampedValue4 * (3 - (clampedValue4 * 2)) * 0.75
                local clampedValue5 = math.clamp(clampedValue, 0, 1)
                local v414 = v412 + (clampedValue5 * clampedValue5 * (3 - (clampedValue5 * 2))) * 0.25
                target += cfg.windup[1] * v414
                target2 += (cfg.windup[2] * 0.017453292519943295) * v414
            end

            v395 += (clampedValue * 0.003) + 0.001

            if shown.id == "harpoon" and 0.5 <= clampedValue and not v252.windHalf then
                v252.windHalf = true
                spring9:Impulse(Vector3.new(0, -0.5, 0.4000000059604645))
                table.insert(v252.fxQueue, "glint")
                table.insert(v252.fxQueue, "sfx:Crossbow_Crank")
            end

            if 1 <= clampedValue and not v252.windFull then
                v252.windFull = true
                spring9:Impulse(Vector3.new(0, -1.600000023841858, 1.2000000476837158))
                spring10:Impulse(Vector3.new(-2.7925267219543457, 0, 0))
                table.insert(v252.fxQueue, "glint")
                table.insert(v252.fxQueue, ((shown.id ~= "harpoon"
                    and (shown.kind ~= "Bomb" and "sfx:Knife_Ready" or "sfx:Equip_Item"))
                    or "sfx:Crossbow_Ready"))
            end
        elseif now < v252.windHold and cfg.windup then
            target += cfg.windup[1] * v252.windK
            target2 += cfg.windup[2] * 0.017453292519943295 * v252.windK
        end

        local v415 = 0

        if v252.use and cfg.use then
            target += cfg.use[1]
            target2 += cfg.use[2] * 0.017453292519943295

            if 0.15 < now - v252.useT0 and (not shown.clips or not shown.clips.use_loop) then
                v415 = 1
            end

            local v416 = now - v252.useT0

            if v252.useTime + 0.3 < v416 then
                v252.use = false
            end
        end

        local v417 = 0

        if v252.reload then
            local v418 = (now - v252.reloadT0) / v252.reloadTime

            if not (1.15 <= v418) then
                do
                    local clampedValue = math.clamp(v418 / 0.2, 0, 1)
                    local v420 = clampedValue * clampedValue * (3 - (clampedValue * 2))
                    local clampedValue6 = math.clamp((v418 - 0.78) / 0.22, 0, 1)
                    local v422 = v420 * (1 - (clampedValue6 * clampedValue6 * (3 - (clampedValue6 * 2))))
                    target += Vector3.new(-0.03999999910593033, -0.10000000149011612, 0.019999999552965164) * v422
                    target2 += Vector3.new(0.48869219422340393, 0.41887903213500977, 0.593411922454834) * v422
                end

                if 0.25 < v418 and v418 < 0.75 then
                    v417 = 1
                end
            else
                v252.reload = false
            end
        end

        if a357.sliding then
            target += v21.slidePos
            target2 += v21.slideRot * 0.017453292519943295
        end

        do
            local wall = a357.wall

            if wall and wall < shown.wallDist then
                local clampedValue = math.clamp((shown.wallDist - wall) / math.max(shown.wallDist - v21.wallMin, 0.1), 0, 1)
                target += v21.wallPos * clampedValue
                target2 += Vector3.new(shown.wallRot * clampedValue, 0, 0)
            end
        end

        spring.frequency = v252.useOutUntil and now < v252.useOutUntil and 3.2 or v21.poseHz
        spring2.frequency = spring.frequency
        spring.target = target
        spring2.target = target2
        spring:Update(dt)
        spring2:Update(dt)

        do
            local target3 = math.clamp(-v252.vy * v21.airK, -v21.airMax, v21.airMax)
            local target4 = math.clamp(-v252.vy * v21.airTiltK, -v21.airTiltMax, v21.airTiltMax) * 0.017453292519943295

            if a357.grounded then
                target3 = 0
                target4 = 0
            end

            spring3.target = target3
            spring4.target = target4
            spring3:Update(dt)
            spring4:Update(dt)
            spring5:Update(dt)
            spring6:Update(dt)
        end

        do
            local clampedValue = 0
            local clampedValue7 = 0

            if const vel = a357.vel then
                local rightVector = a357.cam.RightVector
                local lookVector2 = a357.cam.LookVector

                do
                    local vector3 = Vector3.new(rightVector.X, 0, rightVector.Z)
                    local vector32 = Vector3.new(lookVector2.X, 0, lookVector2.Z)

                    if 0.001 < vector3.Magnitude and 0.001 < vector32.Magnitude then
                        clampedValue = math.clamp(vel:Dot(vector3.Unit) / v21.mvRun, -v21.mvMax, v21.mvMax)
                        clampedValue7 = math.clamp(vel:Dot(vector32.Unit) / v21.mvRun, -v21.mvMax, v21.mvMax)
                    end
                end
            end

            local v434 = not a357.aiming and 1 or v21.mvAimed

            do
                local v435 = v434 * v21.mvRun
                spring7.target = Vector3.new(-clampedValue * v21.mvX, 0, math.abs(clampedValue7) * v21.mvZ) * v435
                spring8.target = (Vector3.new(-clampedValue7 * v21.mvPitch, clampedValue * v21.mvYaw, -clampedValue * v21.mvRoll) * v435) * 0.017453292519943295
            end

            spring7:Update(dt)
            spring8:Update(dt)

            do
                local value = spring6.value
                local v437 = v21.swayMax * 0.017453292519943295

                if v437 < value.Magnitude then
                    spring6.value = value.Unit * v437
                end
            end
        end

        spring9:Update(dt)
        spring10:Update(dt)
        spring11:Update(dt)
        spring13.target = v252.hammerTarget
        spring13:Update(dt)
        spring14.target = v252.frizzenTarget
        spring14:Update(dt)
        local value = spring.value
        local value2 = spring2.value
        local v440 = (now * v21.idleHz) * 2 * math.pi
        local v441 = value + Vector3.new((math.sin(v440 * 0.5) * v21.idlePos) * 0.6, math.sin(v440) * v21.idlePos, 0)
        local v442 = value2 + Vector3.new(math.sin(v440 + 0.6) * v21.idleRot, 0, (math.sin(v440 * 0.5) * v21.idleRot) * 0.5) * 0.017453292519943295

        do
            local bobAmount = a357.bobAmount

            if 0 < bobAmount then
                local bobPhase = a357.bobPhase
                local v445 = math.abs((math.cos(bobPhase))) - 0.64
                v441 += Vector3.new((math.sin(bobPhase) * v21.bobX) * bobAmount, (-v445 * v21.bobY) * bobAmount, 0)
                v442 += Vector3.new((v445 * v21.bobPitch) * bobAmount, 0, (math.sin(bobPhase) * v21.bobRoll) * bobAmount) * 0.017453292519943295
            end
        end

        local v446 = v441 + Vector3.new(0, spring3.value + (spring5.value * v21.landDist), 0)
        local v447 = v442 + Vector3.new(spring4.value + (spring5.value * 0.12), 0, 0)
        local value3 = spring6.value
        local v449 = v447 + value3
        local v450 = v446 + Vector3.new(-value3.Y * v21.swayShift, value3.X * v21.swayShift, 0) + spring7.value
        local v451 = v449 + spring8.value
        local v452 = v450 + spring9.value
        local v453 = v451 + spring10.value

        if 0 < v395 then
            v452 += Vector3.new(math.sin(now * 84) * v395, math.sin((now * 71) + 1) * v395, 0)
        end

        if 0 < v396 then
            v452 += Vector3.new(math.sin(now * 33) * v396, math.sin((now * 27) + 1) * v396, 0)
        end

        if a357.sliding then
            do
                local slideShake = v21.slideShake
                v452 += Vector3.new(math.sin(now * 53) * slideShake, math.sin((now * 71) + 2) * slideShake, 0)
            end

            v453 += Vector3.new(0, 0, (math.sin(now * 39) * 1.6) * 0.017453292519943295)
        end

        if 0 < v417 then
            v453 += Vector3.new(math.sin(now * 42) * 5, 0, math.sin((now * 33) + 1) * 7) * 0.017453292519943295
            v452 += Vector3.new(0, math.abs((math.sin(now * 21))) * 0.012, 0)
        end

        if 0 < v415 then
            local absoluteValue = math.abs((math.sin((now - v252.useT0) * 9)))
            v452 += Vector3.new(0, absoluteValue * 0.022, -absoluteValue * 0.012)
            v453 += Vector3.new(absoluteValue * 9, 0, 0) * 0.017453292519943295
        end

        do
            local v456, v457

            do
                local v458, v459 = false, false

                if v252.action then
                    local v460 = v24[v252.action]
                    local v461 = (now - v252.actT0) / v252.actDur

                    if v460 then
                        if not (1 <= v461) then
                            v456, v457 = evalKeys(v460.keys, v461)

                            if v460.mirror and v252.actMirror < 0 then
                                v456 = Vector3.new(-v456.X, v456.Y, v456.Z)
                                v457 = Vector3.new(v457.X, -v457.Y, -v457.Z)
                            end

                            v459 = true
                        else
                            v458 = true
                        end
                    else
                        v458 = true
                    end
                end

                if v458 then
                    v252.action = nil
                end

                if v459 then
                    v452 += v456
                    v453 += v457 * 0.017453292519943295
                end
            end
        end

        local value4 = spring11.value
        local v463 = v452 + Vector3.new(0, value4 * v21.equipDrop, 0)
        local v464 = v453 + Vector3.new((-value4 * v21.equipTilt) * 0.017453292519943295, 0, 0)

        if v252.dropAt then
            local clampedValue = math.clamp((now - v252.dropAt) / v21.dropTime, 0, 1)
            local v466 = clampedValue * clampedValue
            v463 += Vector3.new(0, -v21.equipDrop * v466, 0)
            v464 += Vector3.new((-v21.equipTilt * 0.017453292519943295) * v466, 0, 0)
        end

        if 0 < v252.hiddenUntil and v252.hiddenUntil <= now then
            v252.hiddenUntil = 0
            v252.vanishAt = nil

            if v252.action == "throw" or v252.action == "place" then
                v252.action = nil
            end

            if not shown.drawFrom
                or not shown.clips
                or not shown.clips.redraw and not shown.clips.draw
            then
                spring11.value = -1
                spring11.velocity = 0
                spring11.target = 0
            else
                v252.clip = nil
                v252.clipName = nil
                v252.pendingDraw = shown.clips.redraw and "redraw" or "draw"
            end
        end

        v252.frame = nil
        v252.wallPush = 0
        local value5 = spring.value
        local value6 = spring2.value
        local layerPos = v463 - value5
        local layerRot = v464 - value6
        v252.layerPos, v252.layerRot = layerPos, layerRot
        local restFrame = CFrame.new(value5) * CFrame.fromEulerAnglesYXZ(value6.X, value6.Y, value6.Z) * shown.styleRot
        v252.restFrame = restFrame

        if v252.pendingDraw then
            local pendingDraw = v252.pendingDraw
            v252.pendingDraw = nil

            if shown.drawFrom then
                startClip(pendingDraw, nil, BladeClips.StartFrame(shown.drawFrom, restFrame))
                v252.clipFromVel = {pos = Vector3.new(0, 3.5, 0), tip = Vector3.new(0, 0, 0), edge = Vector3.new(0, 0, 0)}
            end
        end

        if v252.refreshFF then
            if not v252.clip or not ((now - v252.clipT0) / v252.clipScale < v252.refreshFF) then
                v252.refreshFF = nil
                v252.refreshGlintAt = now + 0.05
            else
                v252.clipT0 -= (4 * dt)
            end
        end

        if v252.refreshGlintAt and v252.refreshGlintAt <= now then
            v252.refreshGlintAt = nil
            table.insert(v252.fxQueue, "headglint")
            spring9:Impulse(Vector3.new(0, 0.6000000238418579, 0))
        end

        do
            local clip = v252.clip
            v252.rodV = 0

            if clip then
                local v474 = now - v252.clipT0

                if clip.rod then
                    v252.rodV = evalTrack(clip.rod, v474 / v252.clipScale)
                end

                if clip.string then
                    v252.stringV = evalTrack(clip.string, v474 / v252.clipScale)
                end

                if clip.strip then
                    v252.stripV = evalTrack(clip.strip, v474 / v252.clipScale)
                end

                do
                    if const fx = clip.fx then
                        while v252.clipFx <= #fx and fx[v252.clipFx][1] * v252.clipScale <= v474 do
                            do
                                local v476 = fx[v252.clipFx]
                                local v477 = v476[2]

                                if v477 == "bolt" then
                                    v252.boltIn = true
                                    v252.boltT0 = now
                                elseif v477 == "half" then
                                    v252.hammerTarget = 0.5
                                elseif v477 == "prime" then
                                    v252.frizzenTarget = 0
                                elseif v477 == "nock" then
                                    v252.nocked = true
                                    v252.nockT0 = now
                                elseif v477 == "click" then
                                    v252.hammerTarget = 0
                                end

                                table.insert(v252.fxQueue, v477)

                                if type(v476[3]) == "string" then
                                    local v478

                                    do
                                        local fxQueue = v252.fxQueue
                                        local v480 = v476[3]

                                        if type(v476[4]) == "number" then
                                            v478 = "@" .. v476[4]
                                        else
                                            v478 = ""
                                        end

                                        table.insert(fxQueue, "sfx:" .. v480 .. v478)
                                    end
                                end
                            end

                            v252.clipFx += 1
                        end
                    end
                end

                do
                    local v481 = BladeClips.Eval(clip, v252.clipFrom, v474, v252.clipScale, restFrame, v252.clipFromVel)
                    local v482 = clip.release * v252.clipScale <= v474

                    if v482
                        and not v252.dropAt
                        and v252.use
                        and (v252.clipName == "use_in" or v252.clipName == "use_loop")
                        and startClip("use_loop", nil, v481)
                    then
                        lastFrame2 = v481
                    elseif v482
                        and not v252.dropAt
                        and v252.parry
                        and (v252.clipName == "parry_in" or v252.clipName == "parry_hold")
                        and startClip("parry_hold", nil, v481)
                    then
                        lastFrame2 = v481
                    elseif v482 or v252.dropAt then
                        spring12:Snap(v481.Position - restFrame.Position)
                        spring12.target = Vector3.new(0, 0, 0)

                        do
                            local v483, v484 = (v481.Rotation * restFrame.Rotation:Inverse()):ToAxisAngle()
                            spring15:Snap(v483 * v484)
                        end

                        spring15.target = Vector3.new(0, 0, 0)

                        if not v252.dropAt then
                            local v485 = BladeClips.Eval(clip, v252.clipFrom, math.max(0, v474 - 0.004166666666666667), v252.clipScale, restFrame, v252.clipFromVel)
                            spring12.velocity = (v481.Position - v485.Position) / 0.004166666666666667 + (clip.vel
                                or Vector3.new(0, 0, 0))
                            local v486, v487 = (v481.Rotation * v485.Rotation:Inverse()):ToAxisAngle()
                            spring15.velocity = v486 * math.min(v487 / 0.004166666666666667, 20)
                        end

                        v252.clip = nil
                        v252.clipName = nil
                        lastFrame2 = restFrame
                    else
                        lastFrame2 = v481
                    end
                end
            else
                lastFrame2 = restFrame
            end
        end

        do
            local value7, value8

            do
                local v490 = false

                if not v252.clip then
                    spring12:Update(dt)
                    spring15:Update(dt)
                    value7 = spring12.value
                    value8 = spring15.value

                    if 1e-05 < value7.Magnitude then
                        v490 = true
                    elseif 1e-05 < value8.Magnitude then
                        v490 = true
                    end
                end

                if v490 then
                    local v491

                    if not (1e-06 < value8.Magnitude) then
                        v491 = CFrame.identity
                    else
                        v491 = CFrame.fromAxisAngle(value8.Unit, value8.Magnitude)
                    end

                    lastFrame2 = CFrame.new(restFrame.Position + value7) * v491 * restFrame.Rotation
                end
            end
        end

        do
            local lastFrame = v252.lastFrame

            if lastFrame and 0 < dt then
                do
                    local function cap(a494, a495)
                        --[[
                          name: cap
                          line: 1996
                        ]]
                        if a495 < a494.Magnitude then
                            return a494.Unit * a495
                        end

                        return a494
                    end
                end

                local rawVel = {}
                local v497 = (lastFrame2.Position - lastFrame.Position) / dt
                rawVel.pos = if 25 < v497.Magnitude then v497.Unit * 25 else v497

                do
                    local v498 = (lastFrame2.UpVector - lastFrame.UpVector) / dt
                    rawVel.tip = if 40 < v498.Magnitude then v498.Unit * 40 else v498
                end

                do
                    local v499 = (lastFrame2.LookVector - lastFrame.LookVector) / dt
                    rawVel.edge = if 40 < v499.Magnitude then v499.Unit * 40 else v499
                end

                v252.rawVel = rawVel
            end
        end

        v252.lastFrame = lastFrame2
        v252.lastFrameT = now

        if shown.id == "bolas" then
            if (v252.clipName == "draw" or v252.clipName == "redraw") and v252.spinT0 ~= v252.clipT0 then
                v252.spinT0 = v252.clipT0
            end

            if v252.clipName ~= "throw" then
                v252.spinA = 12.566370614359172 * (1 - ((function(...) return (...) ^ 3 end)(((1 - math.clamp((now - v252.spinT0) / 0.7, 0, 1))))))
            else
                v252.spinA = (v252.spinA + (((dt * 2) * math.pi) * 4)) % math.tau
            end

            lastFrame2 *= CFrame.Angles(0, v252.spinA, 0)
        end

        do
            local frame = CFrame.new(lastFrame2.Position + layerPos) * CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z) * lastFrame2.Rotation

            if const wall = a357.wall then
                local v502

                do
                    local v503 = 0
                    v502 = v503

                    for _, corner in shown.corners do
                        v502 = math.max(v502, -frame:PointToWorldSpace(corner).Z)
                    end
                end

                do
                    local v506 = wall - 0.12

                    if v506 < v502 then
                        v252.wallPush = math.min(v502 - v506, (math.max(0, -frame.Position.Z - 0.28)))
                        frame += Vector3.new(0, 0, v252.wallPush)
                    end
                end
            end

            v252.frame = frame

            if v252.leftVanishAt and v252.leftVanishAt <= now then
                v252.leftOut = true
                v252.leftVanishAt = nil
                v252.leftOutAt = now
            end
        end

        if a357.offHandOut ~= true then
            if a357.offHandOut == false and v252.leftOut and (v252.leftSeenOut or 1 < now - v252.leftOutAt) then
                v252.leftOut = false
                v252.leftSeenOut = false
                v252.leftCatchT = now
            end
        else
            v252.leftSeenOut = true

            if not v252.leftOut and not v252.leftVanishAt then
                v252.leftOut = true
                v252.leftOutAt = now
            end
        end

        do
            local v507, leftLast, leftVel, v510, v511, v512
            local pos
            local leftLast2
            local v515, v516, v517, v518, v519, v520, v521, v522, v523 = false, false, false, false, false, false, false, false, false

            if shown.leftFist then
                if v252.leftOut then
                    v252.leftFrame = nil
                else
                    v515 = true
                end
            else
                v515 = true
            end

            if v515 then
                if shown.leftFist then
                    leftLast2 = restFrame

                    if const clip = v252.clip then
                        if clip.left then
                            v507 = clip.leftClip

                            if not v507 then
                                v507 = {keys = clip.left, contact = clip.contact, release = clip.release, eyeRoll = clip.eyeRoll}
                                clip.leftClip = v507
                            end

                            v516 = true
                        else
                            v517 = true
                        end
                    else
                        v517 = true
                    end
                else
                    v252.leftFrame = nil
                end
            end

            if v516 then
                leftLast2 = BladeClips.Eval(v507, v252.leftFrom, now - v252.clipT0, v252.clipScale, restFrame, v252.leftFromVel)
                v517 = true
            end

            if v517 then
                leftLast = v252.leftLast

                if leftLast then
                    if not (0 < dt) then
                        v519 = true
                    else
                        do
                            local function cap(a526, a527)
                                --[[
                                  name: cap
                                  line: 2070
                                ]]
                                if a527 < a526.Magnitude then
                                    return a526.Unit * a527
                                end

                                return a526
                            end
                        end

                        leftVel = {}
                        v510 = (leftLast2.Position - leftLast.Position) / dt

                        if not (25 < v510.Magnitude) then
                            pos = v510
                        else
                            pos = v510.Unit * 25
                        end

                        v518 = true
                    end
                else
                    v519 = true
                end
            end

            if v518 then
                do
                    local edge
                    local tip
                    leftVel.pos = pos
                    v511 = (leftLast2.UpVector - leftLast.UpVector) / dt

                    if not (40 < v511.Magnitude) then
                        tip = v511
                    else
                        tip = v511.Unit * 40
                    end

                    leftVel.tip = tip
                    v512 = (leftLast2.LookVector - leftLast.LookVector) / dt

                    if not (40 < v512.Magnitude) then
                        edge = v512
                    else
                        edge = v512.Unit * 40
                    end

                    leftVel.edge = edge
                    v252.leftVel = leftVel
                end

                v519 = true
            end

            if v519 then
                v252.leftLast = leftLast2

                do
                    local v530 = (now - v252.leftCatchT) / 0.3

                    if 0 <= v530 and v530 < 1 then
                        local v531 = v530 - 1
                        local v532 = 1 - ((((2.70158 * v531) * v531) * v531) + 1 + ((1.70158 * v531) * v531))
                        leftLast2 = CFrame.new(leftLast2.Position + (Vector3.new(0.05999999865889549, -0.41999998688697815, 0.03999999910593033) * v532)) * CFrame.fromEulerAnglesYXZ(-0.8726646259971648 * v532, 0, 0.5235987755982988 * v532) * leftLast2.Rotation
                    end
                end

                local components, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544 = leftLast2:GetComponents()
                local cframe = CFrame.new(-components, v534, v535, v536, -v537, -v538, -v539, v540, v541, -v542, v543, v544)
                v252.leftFrame = CFrame.new(cframe.Position + layerPos + Vector3.new(0, 0, v252.wallPush)) * CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z) * cframe.Rotation
            end

            do
                local v546 = if v252.vanishAt then v252.vanishAt <= now and now < v252.hiddenUntil else now < v252.hiddenUntil
                    and v252.action ~= "throw"
                    and v252.action ~= "place"
                if v546 then
                    return v463, v464, nil
                end
            end

            if a357.charges then
                if not (a357.charges <= 0) then
                    v521 = true
                else
                    v252.spent = true

                    if v252.vanishAt then
                        if not (now < v252.vanishAt) then
                            v520 = true
                        end
                    else
                        v520 = true
                    end
                end
            else
                v521 = true
            end

            if v520 then
                return v463, v464, nil
            end

            if v521 and v252.spent then
                v252.spent = false

                if shown.drawFrom then
                    if shown.clips then
                        if shown.clips.redraw then
                            v523 = true
                        elseif shown.clips.draw then
                            v523 = true
                        else
                            v522 = true
                        end
                    else
                        v522 = true
                    end
                else
                    v522 = true
                end
            end

            if v522 then
                spring11.value = -1
                spring11.velocity = 0
                spring11.target = 0
            end

            if v523 then
                local pendingDraw

                if shown.clips.redraw then
                    pendingDraw = "redraw"
                else
                    pendingDraw = "draw"
                end

                v252.pendingDraw = pendingDraw
            end

            return v463, v464, shown
        end
    end
end

local v548 = nil
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.RespectCanCollide = true
local character = nil
local v551 = {}
local v552 = {}
local v553 = {}
local v554 = {}
local v555 = {}
local v556 = {}

local function drawBlade(a558, cframe: CFrame?, a560: number?, a561)
    --[[
      name: drawBlade
      line: 2136
      upvalues:
        BladeSmear (copy, index: 1)
        v252 (copy, index: 2)
        v21 (copy, index: 3)
        BladeClips (copy, index: 4)
        v554 (copy, index: 5)
        v555 (copy, index: 6)
        v556 (copy, index: 7)
        v551 (copy, index: 8)
        v552 (copy, index: 9)
        v553 (copy, index: 10)
    ]]
    BladeSmear.Follow(cframe)
    local frame = v252.frame

    if v252.spark then
        v252.spark = false

        if frame then
            BladeSmear.Spark(a558, cframe, Vector3.new(frame.X, frame.Y, frame.Z * a560) + (frame.UpVector * (a561.bladeLen * 0.55)))
        end
    end

    local clip = v252.clip
    local v564 = if clip then clip.smear else nil

    if not clip or not v564 then
        BladeSmear.Hide()
        return
    end

    local clipScale = v252.clipScale
    local v566 = v252.now - v252.clipT0
    local v567 = v564[1] * clipScale
    local v568 = v564[2] * clipScale
    local v569 = v21.smearLen * clipScale
    local v570 = math.min(v566, v568)
    local v571 = math.max(v567, v566 - v569)

    if v570 - v571 < 0.004 then
        BladeSmear.Hide()
        return
    end

    local v572 = not (v568 < v566) and 1 or math.clamp(1 - ((v566 - v568) / v569), 0, 1)
    local segments = BladeSmear.SEGMENTS
    local v574 = v252.layerPos + Vector3.new(0, 0, v252.wallPush)
    local layerRot = v252.layerRot
    local v576 = CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z)
    local v577 = v21.smearAlong[a561.kind]

    for index = 0, segments do
        local v579 = BladeClips.Eval(clip, v252.clipFrom, v571 + (((v570 - v571) * index) / segments), clipScale, v252.restFrame, v252.clipFromVel)
        local v580 = v579.Position + v574
        v554[index + 1] = Vector3.new(v580.X, v580.Y, v580.Z * a560)

        if v577 then
            local v581 = index + 1
            v554[v581] += (v576 * v579.UpVector * (a561.bladeLen * v577.root))
            v555[index + 1] = v576 * v579.LookVector
        else
            v555[index + 1] = v576 * v579.UpVector
        end
    end

    local v582 = v21.smearItem[a561.id] or v21.smear[a561.kind] or v21.smear.Sword

    for v583, v584 in v582 do
        if BladeSmear.LAYERS < v583 then
            break
        end

        local v585 = a561.bladeLen * v584.at
        local v586 = a561.bladeLen * v584.width * (clip.smearWidth or 1)

        for index = 1, segments + 1 do
            v556[index] = v554[index] + (v555[index] * v585)
        end

        for index = 1, segments + 1 do
            local v589 = v556[math.min(segments + 1, index + 1)] - v556[math.max(1, index - 1)]
            local v590 = v555[index]
            local v591 = v589 - v590 * v589:Dot(v590)

            if v591.Magnitude < 1e-05 then
                v591 = v590:Cross(Vector3.new(0, 0, 1))
            end

            v551[index] = CFrame.fromMatrix(v556[index], v591.Unit, v590)
            local v592 = (index - 1) / segments
            v552[index] = v586 * (0.3 + (0.7 * v592))
            v553[index] = 1 - (((1 - v584.alpha) * (v592 ^ 1.4)) * v572)
        end

        BladeSmear.Draw(a558, cframe, v583, v551, v552, v553, v584.color)
    end
end

local v593 = {}

local function drawHandsSmear(a595, cframe: CFrame?, a597)
    --[[
      name: drawHandsSmear
      line: 2206
      upvalues:
        v21 (copy, index: 1)
        Hands (copy, index: 2)
        v593 (copy, index: 3)
        BladeSmear (copy, index: 4)
        v252 (copy, index: 5)
        v554 (copy, index: 6)
        v555 (copy, index: 7)
        v556 (copy, index: 8)
        v551 (copy, index: 9)
        v552 (copy, index: 10)
        v553 (copy, index: 11)
    ]]
    local v598 = v21.smearItem[a597.id] or v21.smear[a597.kind]
    local tipAtt = a597.tipAtt
    local gripAtt = a597.gripAtt
    local v601 = Hands.SwingShare()

    if v598
        and not v21.smearAlong[a597.kind]
        and tipAtt
        and gripAtt
        and v601
        and not (v601 < Hands.BLOW - 0.12)
    then
        if not (Hands.BLOW + 0.22 < v601) then
            local v602 = false
            BladeSmear.Follow(cframe)
            local t3 = v252.now - Hands.Lost()
            local objectSpaceWorldPosition = cframe:PointToObjectSpace(gripAtt.WorldPosition)
            local objectSpaceVector = cframe:VectorToObjectSpace(tipAtt.WorldPosition - gripAtt.WorldPosition)

            if const v606 = v593[#v593] then
                if not (v606.t + 1e-04 < t3) then
                    if v606 then
                        v606.g = objectSpaceWorldPosition
                        v606.d = objectSpaceVector
                    end
                else
                    v602 = true
                end
            else
                v602 = true
            end

            if v602 then
                table.insert(v593, {t = t3, g = objectSpaceWorldPosition, d = objectSpaceVector})
            end

            local v607 = v21.smearLen * 1.6

            while 2 < #v593 and v593[2].t < t3 - v607 do
                table.remove(v593, 1)
            end

            local v608 = v593[1]
            local magnitude = objectSpaceVector.Magnitude

            if #v593 < 2
                or magnitude < 0.001
                or (((v608.g + v608.d) - objectSpaceWorldPosition) - objectSpaceVector).Magnitude < magnitude * 0.08
            then
                BladeSmear.Hide()
                return
            end

            local segments = BladeSmear.SEGMENTS
            local t = v608.t
            local readIndex = 1

            for index = 0, segments do
                local v614 = t + ((t3 - t) * index) / segments

                while readIndex < #v593 - 1 and v593[readIndex + 1].t < v614 do
                    readIndex += 1
                end

                local v615 = v593[readIndex]
                local v616 = v593[readIndex + 1]
                local t2 = v616.t
                local alpha = not (v615.t < t2) and 1
                    or math.clamp((v614 - v615.t) / (v616.t - v615.t), 0, 1)
                v554[index + 1] = v615.g:Lerp(v616.g, alpha)
                v555[index + 1] = v615.d.Unit:Lerp(v616.d.Unit, alpha).Unit
            end

            local clampedValue = math.clamp(1 - ((v601 - (Hands.BLOW + 0.1)) / 0.12), 0, 1)

            for v620, v621 in v598 do
                if BladeSmear.LAYERS < v620 then
                    break
                end

                local v622 = magnitude * v621.at
                local v623 = magnitude * v621.width

                for index = 1, segments + 1 do
                    v556[index] = v554[index] + (v555[index] * v622)
                end

                for index = 1, segments + 1 do
                    local v626 = v556[math.min(segments + 1, index + 1)] - v556[math.max(1, index - 1)]
                    local v627 = v555[index]
                    local v628 = v626 - v627 * v626:Dot(v627)

                    if v628.Magnitude < 1e-05 then
                        v628 = v627:Cross(Vector3.new(0, 0, 1))
                    end

                    v551[index] = CFrame.fromMatrix(v556[index], v628.Unit, v627)
                    local v629 = (index - 1) / segments
                    v552[index] = v623 * (0.3 + (0.7 * v629))
                    v553[index] = 1 - (((1 - v621.alpha) * (v629 ^ 1.4)) * clampedValue)
                end

                BladeSmear.Draw(a595, cframe, v620, v551, v552, v553, v621.color)
            end

            return
        end
    end

    table.clear(v593)
    BladeSmear.Hide()
end

local v630 = {len = 0.36, pull = 0.12, side = -0.012, slideIn = 0.1, drop = 0.07}
local v631 = {}
local v632 = nil

local function arrowFor(childName, a635)
    --[[
      name: arrowFor
      line: 2290
      upvalues:
        v630 (copy, index: 1)
        v631 (copy, index: 2)
        replicatedStorage (copy, index: 3)
        viewModels (ref,  index: 4)
    ]]
    local v636 = a635 or v630.len
    local v637 = childName .. ":" .. tostring(v636)

    if const v638 = v631[v637] then
        return v638
    end

    local instance
    local assets = replicatedStorage:FindFirstChild("Assets")
    local vfx = assets and assets:FindFirstChild("VFX")
    local projectiles = vfx and vfx:FindFirstChild("Projectiles")

    if childName == "ViewArrow" and viewModels then
        instance = viewModels:FindFirstChild("Arrow")
    else
        instance = projectiles and (projectiles:FindFirstChild(childName) or projectiles:FindFirstChild("Arrow"))
    end

    if not instance or not instance:IsA("Model") then
        return nil
    end

    local _, v644
    local instance2 = instance:Clone()

    for _, descendant in instance2:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false

            if childName == "Bolt" then
                if not (0.5 < math.min(descendant.Color.R, descendant.Color.G, descendant.Color.B)) then
                    continue
                end

                descendant.Color = Color3.fromRGB(120, 124, 130)

                if not descendant:IsA("MeshPart") then
                    continue
                end

                descendant.TextureID = ""
            end
        elseif descendant:IsA("ParticleEmitter") then
            descendant.LockedToPart = true
        elseif descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Light") then
            descendant.Enabled = false
        elseif descendant:IsA("Script") or descendant:IsA("LocalScript") or descendant:IsA("Sound") then
            descendant:Destroy()
        end
    end

    _, v644 = instance2:GetBoundingBox()
    local v648 = a635 or v630.len
    instance2:ScaleTo((math.clamp(v648 / math.max(v644.X, v644.Y, v644.Z, 0.05), 0.005, 1)))
    instance2.Name = "TribesViewArrow_" .. childName
    v644 = instance2:GetBoundingBox()
    local v649 = {model = instance2, centre = instance2:GetPivot():ToObjectSpace(v644)}
    v631[v637] = v649

    return v649
end

local function drawBolt(parent, cframe: CFrame?, a653)
    --[[
      name: drawBolt
      line: 2342
      upvalues:
        v252 (copy, index: 1)
        arrowFor (copy, index: 2)
    ]]
    if a653.kind ~= "Crossbow" or not v252.boltIn or not v252.frame or not a653.muzzle then
        return nil
    end

    local v654 = not a653.hands and 1 or a653.viewScale / 0.175
    local v655 = 0.347 * v654
    local v656 = arrowFor("Bolt", math.floor((v655 * 1000) + 0.5) / 1000)
    if not v656 then
        return nil
    end

    local frame = v252.frame
    local lookVector = frame.LookVector
    local objectSpaceWorldPosition = cframe:PointToObjectSpace(a653.muzzle.WorldPosition)
    local clampedValue = math.clamp((v252.now - v252.boltT0) / 0.1, 0, 1)
    local v661 = 0.24 * v654 * (1 - (clampedValue * clampedValue * (3 - (clampedValue * 2))))
    local v662 = objectSpaceWorldPosition - lookVector * ((v655 * 0.5) + v661)
    v656.model:PivotTo(cframe * (CFrame.lookAt(v662, v662 + lookVector, frame.UpVector) * v656.centre:Inverse()))

    if v656.model.Parent ~= parent then
        v656.model.Parent = parent
    end

    return v656.model
end

local v663 = {thick = 0.0035, ring = 0.02, ringHz = 18, ringTime = 0.15, color = Color3.fromRGB(196, 180, 140)}
local v664 = {}

local function stringPart(key)
    --[[
      name: stringPart
      line: 2370
      upvalues:
        v664 (copy, index: 1)
        v663 (copy, index: 2)
    ]]
    local v667 = v664[key]
    if not v667 then
        v667 = Instance.new("Part")
        v667.Name = "TribesViewString"
        v667.Anchored = true
        v667.CanCollide = false
        v667.CanQuery = false
        v667.CanTouch = false
        v667.CastShadow = false
        v667.Material = Enum.Material.SmoothPlastic
        v667.Color = v663.color
        v667.Size = Vector3.new(v663.thick, v663.thick, 0.1)
        v664[key] = v667
    end

    return v667
end

local v668 = {}

local function hideStrings()
    --[[
      name: hideStrings
      line: 2389
      upvalues:
        v668 (copy, index: 1)
    ]]
    for v670 in v668 do
        v670.Parent = nil
    end

    table.clear(v668)
end

local function arrowSizes(a672)
    --[[
      name: arrowSizes
      line: 2397
      upvalues:
        v630 (copy, index: 1)
    ]]
    if not a672.hands then
        return v630
    end

    local v673 = a672.viewScale / math.max(a672.oldScale, 1e-04)

    return {len = (v630.len * v673) * 1.15, pull = (v630.pull * v673) * 2.3, side = v630.side * v673, slideIn = v630.slideIn, drop = v630.drop * v673}
end

v355 = function(a674)
    --[[
      line: 2406
      upvalues:
        arrowSizes (copy, index: 1)
    ]]
    return if const bow = a674.bow then (bow.rest - (bow.nock + Vector3.new(0, 0, arrowSizes(a674).pull))).Magnitude else 0
end

local function bowNock(a677)
    --[[
      name: bowNock
      line: 2415
      upvalues:
        arrowSizes (copy, index: 1)
        v252 (copy, index: 2)
        Hands (copy, index: 3)
        v663 (copy, index: 4)
    ]]
    local bow = a677.bow
    if not bow then
        return nil
    end

    local v679 = arrowSizes(a677)

    if not v252.draw then
        local v680 = v252.now - v252.drawHold + 0.16
        local x = if 0 <= v680 and v680 < v663.ringTime then v663.ring * math.sin(((v680 * v663.ringHz) * 2) * math.pi) * (1 - (v680 / v663.ringTime)) else 0

        return bow.brace + Vector3.new(x, 0, x * 0.3)
    end

    local v682
    local clampedValue = math.clamp(((v252.now - Hands.Lost()) - v252.drawT0) / v252.drawTime, 0, 1)
    local nock = bow.nock
    local pull = v679.pull

    if a677.hands then
        v682 = 1 - (1 - clampedValue) ^ 2.6
    else
        local clampedValue2 = math.clamp(clampedValue, 0, 1)
        v682 = clampedValue2 * clampedValue2 * (3 - (clampedValue2 * 2))
    end

    return nock + Vector3.new(0, 0, pull * v682)
end

local function drawArrow(parent, cframe: CFrame?, a690: number?, a691)
    --[[
      name: drawArrow
      line: 2434
      upvalues:
        arrowSizes (copy, index: 1)
        v252 (copy, index: 2)
        arrowFor (copy, index: 3)
        viewModels (ref,  index: 4)
        drawBolt (copy, index: 5)
        v632 (ref,  index: 6)
        v668 (copy, index: 7)
        v664 (copy, index: 8)
        v663 (copy, index: 9)
        Hands (copy, index: 10)
        bowNock (copy, index: 11)
    ]]
    local v692
    local bow = a691.bow
    local v694 = arrowSizes(a691)
    local v695 = a691.kind == "Bow" and a691.cfg.stock ~= nil and v252.nocked and v252.frame ~= nil

    if v695 then
        local v696 = viewModels and viewModels:FindFirstChild("Arrow") and "ViewArrow" or v252.arrowKind
        v692 = arrowFor(v696, v694.len)
    else
        v692 = nil
    end

    local v697 = if v692 then v692.model else drawBolt(parent, cframe, a691)

    if v697 ~= v632 then
        if v632 then
            v632.Parent = nil
        end

        v632 = v697
    end

    local frame = v252.frame
    if not frame then
        for v699 in v668 do
            v699.Parent = nil
        end

        table.clear(v668)

        return
    end

    local v700
    local viewStrings = a691.viewStrings
    local viewStringBase = a691.viewStringBase
    local v703 = {}

    local function stringHalf(viewStringKey, worldSpacePoint, a707, a708: number)
        --[[
          name: stringHalf
          line: 2457
          upvalues:
            cframe (copy, index: 1)
            viewStrings (copy, index: 2)
            viewStringBase (copy, index: 3)
            v664 (copy, index: 4)
            v663 (copy, index: 5)
            parent (copy, index: 6)
            v703 (copy, index: 7)
            v668 (copy, index: 8)
        ]]
        local v709
        local v710 = math.max((a707 - worldSpacePoint).Magnitude, 0.001)
        local cFrame = cframe * CFrame.lookAt((worldSpacePoint + a707) * 0.5, a707)

        if viewStrings and viewStringBase then
            v709 = viewStrings[viewStringKey]
            local v712 = a708 / math.max(viewStringBase.Y, 1e-04)
            v709.Size = Vector3.new(v710, a708, viewStringBase.Z * v712)
            v709.CFrame = cFrame * CFrame.Angles(0, -1.5707963267948966, 0)
        else
            local v713 = v664[viewStringKey]
            if not v713 then
                v713 = Instance.new("Part")
                v713.Name = "TribesViewString"
                v713.Anchored = true
                v713.CanCollide = false
                v713.CanQuery = false
                v713.CanTouch = false
                v713.CastShadow = false
                v713.Material = Enum.Material.SmoothPlastic
                v713.Color = v663.color
                v713.Size = Vector3.new(v663.thick, v663.thick, 0.1)
                v664[viewStringKey] = v713
            end

            v713.Size = Vector3.new(a708, a708, v710)
            v713.CFrame = cFrame
            v709 = v713
        end

        if v709.Parent ~= parent then
            v709.Parent = parent
        end

        v709.LocalTransparencyModifier = 0
        v703[v709] = true
        v668[v709] = true
    end

    local v714 = CFrame.new(frame.X, frame.Y, frame.Z * a690) * frame.Rotation
    local clampedValue = math.clamp(((v252.now - Hands.Lost()) - v252.drawT0) / v252.drawTime, 0, 1)
    local v716 = clampedValue * clampedValue * (3 - (clampedValue * 2))
    local v717 = nil

    if bow then
        v700 = bowNock(a691)
        local v718 = v714:PointToWorldSpace(v700)

        if a691.hands then
            v718 = v714:PointToWorldSpace(bow.rest) - v714.LookVector * (bow.rest - v700).Magnitude
        end

        local localTransparencyModifier = if a691.hands and v252.draw then v716 else 0

        for viewStringKey, v721 in {bow.top, bow.bottom} do
            stringHalf(viewStringKey, v714:PointToWorldSpace(v721), v718, v663.thick)
        end

        for v722 in v703 do
            v722.LocalTransparencyModifier = localTransparencyModifier
        end
    elseif a691.xbow then
        local v723
        local xbow = a691.xbow
        local clampedValue2 = math.clamp(v252.stringV, 0, 1)
        local v726 = v252.now - v252.stringT0
        local v727 = xbow.brace - xbow.nut
        local v728 = v727:Cross(xbow.right - xbow.left)

        if not (1e-06 < v728.Magnitude) then
            v723 = Vector3.new(0, 1, 0)
        else
            v723 = v728.Unit
        end

        local v729 = if 0 <= v726 and v726 < 0.15 then math.cos(((v726 * 18) * 2) * math.pi) * 0.012 * (1 - (v726 / 0.15)) else 0
        local worldSpacePoint = v714:PointToWorldSpace(xbow.nut + (v727 * clampedValue2) + (v723 * v729))

        for viewStringKey, v732 in {xbow.left, xbow.right} do
            stringHalf(viewStringKey, v714:PointToWorldSpace(v732), worldSpacePoint, v663.thick * 1.5)
        end

        v700 = v717
    else
        for v733 in v668 do
            v733.Parent = nil
        end

        table.clear(v668)
        v700 = v717
    end

    for v734 in v668 do
        if not v703[v734] then
            v734.Parent = nil
            v668[v734] = nil
        end
    end

    if not v692 or not v697 then
        return
    end

    local v735, v736
    local clampedValue3 = math.clamp((v252.now - v252.nockT0) / v694.slideIn, 0, 1)
    local v738 = 1 - clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))

    if not bow or not v700 then
        local z = a691.brace - 0.005 + v694.pull * v716
        v735 = v714 * Vector3.new(v694.side, -v694.drop * v738, z)
        v736 = frame.LookVector
    else
        v735 = v714:PointToWorldSpace(v700 + Vector3.new(0, -v694.drop * v738, 0))
        v736 = (v714:PointToWorldSpace(bow.rest) - v735).Unit

        if a691.hands then
            v736 = v714.LookVector
            v735 = v714:PointToWorldSpace(bow.rest + Vector3.new(0, -v694.drop * v738, 0)) - v736 * (bow.rest - v700).Magnitude
        end
    end

    local v740 = math.tan((math.rad(parent.FieldOfView / 2)))

    if a691.hands and bow and v252.draw and v736.Z < -0.2 then
        local v741 = v735 + v736 * v694.len
        local v742 = v735 + v736 * ((-0.1 - v735.Z) / v736.Z)
        local v743 = v742.Y + (v740 * 0.1) * 1.15

        if 0 < v743 and v741.Z < -0.2 then
            v736 = (v741 - (v742 - (Vector3.new(0, 1, 0) * v743 * math.clamp(v716 * 2, 0, 1)))).Unit
            v735 = v741 - v736 * v694.len
        end
    end

    v252.arrowTip = v735 + (v736 * v694.len)

    if not (v692.centre.Position.Z < 0) or not viewModels or not viewModels:FindFirstChild("Arrow") then
        local v744 = v735 + v736 * (v694.len * 0.5)
        v697:PivotTo(cframe * (CFrame.lookAt(v744, v744 + v736, frame.UpVector) * v692.centre:Inverse()))
    else
        v697:PivotTo(cframe * CFrame.lookAt(v735, v735 + v736, frame.UpVector))
    end

    if const meshPart = v697:FindFirstChildWhichIsA("MeshPart") then
        local v746
        local size
        local v748 = meshPart:GetAttribute("TrBase")

        if typeof(v748) ~= "Vector3" then
            v748 = meshPart.Size
            meshPart:SetAttribute("TrBase", v748)
        end

        local v749 = 0

        if a691.hands then
            if bow then
                if v252.draw then
                    if not (v736.Z < -0.2) then
                        v746 = v749
                    else
                        local v750 = -v736.Z
                        local v751 = (0.12 - v735.Z) / v750
                        local v752 = (-0.1 - v735.Z) / v750

                        if not (0 < v751) then
                            v746 = v749
                        else
                            local viewportSize = parent.ViewportSize
                            local v754 = v735.Y - v736.Y * v752
                            local v755 = v735.X - v736.X * v752
                            local v756 = math.abs(v754) < (v740 * 0.1) * 1.08
                                and math.abs(v755) < (v740 * 0.1 * (viewportSize.X / math.max(viewportSize.Y, 1))) * 1.08
                            v746 = if v756 then math.max(v752 - 0.03, 0) else math.min(v751, 0.8)
                        end
                    end
                else
                    v746 = v749
                end
            else
                v746 = v749
            end
        else
            v746 = v749
        end

        local v757 = v748
        local v758 = math.max(v757.X, v757.Y, v757.Z)
        local v759 = (v758 + v746) / v758

        if v757.X ~= v758 then
            size = if v757.Y == v758 then Vector3.new(v757.X, v757.Y * v759, v757.Z) else Vector3.new(v757.X, v757.Y, v757.Z * v759)
        else
            size = Vector3.new(v757.X * v759, v757.Y, v757.Z)
        end

        if meshPart.Size ~= size then
            meshPart.Size = size
        end

        if 0 < v746 then
            meshPart.CFrame -= (cframe:VectorToWorldSpace(v736) * (v746 * 0.5))
        end
    end

    if v697.Parent ~= parent then
        v697.Parent = parent
    end
end

local v760 = {fire_bomb = true}

local function itemPoint(cframe: CFrame?, a763, a764: string)
    --[[
      name: itemPoint
      line: 2610
      upvalues:
        v252 (copy, index: 1)
    ]]
    local v765
    local v766
    local v767 = v252.frame or CFrame.identity

    if a764 ~= "tip" then
        v765 = a763.muzzle
    else
        v765 = a763.tipAtt or a763.muzzle
    end

    local v768 = if a763.gripAtt then a763.gripAtt.WorldPosition else a763.model:GetPivot().Position
    local v769 = if v765 then v765.WorldPosition else v768
    local objectSpacePoint = cframe:PointToObjectSpace(v769)

    if a763.cfg.act == "gun" or a764 == "barrel" then
        v766 = v767.LookVector
    else
        local objectSpacePoint2 = cframe:PointToObjectSpace(v768)
        v766 = if 0.001 < (objectSpacePoint - objectSpacePoint2).Magnitude then (objectSpacePoint - objectSpacePoint2).Unit else v767.LookVector
    end

    return CFrame.lookAt(objectSpacePoint, objectSpacePoint + v766)
end

local v772 = {Spear = true, Gauntlets = true, Hatchets = true}

local function drawStreak(a774: number?, a775)
    --[[
      name: drawStreak
      line: 2631
      upvalues:
        v252 (copy, index: 1)
        v772 (copy, index: 2)
        ViewFx (copy, index: 3)
        BladeClips (copy, index: 4)
    ]]
    local clip = v252.clip
    local v777 = if clip then clip.smear else nil

    if v772[a775.kind] and clip and v777 then
        if a775.tipCanon then
            local clipScale = v252.clipScale
            local v779 = v252.now - v252.clipT0

            if v779 < v777[1] * clipScale or (v777[2] * clipScale) + 0.035 < v779 then
                ViewFx.Streak(nil, nil)
                return
            end

            local v780
            local v781
            local v782 = v252.layerPos + Vector3.new(0, 0, v252.wallPush)
            local layerRot = v252.layerRot
            local v784 = CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z)
            local leftClip = clip.leftClip
            local v786 = clip.smearLeft == true and a775.leftFist ~= nil and leftClip ~= nil

            local function tipAt(a788: number)
                --[[
                  name: tipAt
                  line: 2648
                  upvalues:
                    v786 (copy, index: 1)
                    BladeClips (copy, index: 2)
                    leftClip (copy, index: 3)
                    v252 (copy, index: 4)
                    clipScale (copy, index: 5)
                    v782 (copy, index: 6)
                    a775 (copy, index: 7)
                    a774 (copy, index: 8)
                    v784 (copy, index: 9)
                    clip (copy, index: 10)
                ]]
                if v786 then
                    local v789 = BladeClips.Eval(leftClip, v252.leftFrom, a788, clipScale, v252.restFrame, v252.leftFromVel)
                    local components, v791, v792, v793, v794, v795, v796, v797, v798, v799, v800, v801 = v789:GetComponents()
                    local cframe = CFrame.new(-components, v791, v792, v793, -v794, -v795, -v796, v797, v798, -v799, v800, v801)
                    local v803 = cframe.Position + v782
                    local tipCanon = a775.tipCanon

                    return Vector3.new(v803.X, v803.Y, v803.Z * a774) + (v784 * cframe.Rotation):VectorToWorldSpace((Vector3.new(-tipCanon.X, tipCanon.Y, tipCanon.Z)))
                end

                local v805 = BladeClips.Eval(clip, v252.clipFrom, a788, clipScale, v252.restFrame, v252.clipFromVel)
                local v806 = v805.Position + v782

                return Vector3.new(v806.X, v806.Y, v806.Z * a774) + (v784 * v805.Rotation):VectorToWorldSpace(a775.tipCanon)
            end

            local v807 = math.min(v779, v777[2] * clipScale)
            local v808 = math.max(v777[1] * clipScale, v779 - 0.035)
            local streak = ViewFx.Streak
            local v810 = tipAt(v808)
            local v811 = tipAt(v807)

            if v777[2] * clipScale < v779 then
                v780 = 1 - (v779 - (v777[2] * clipScale)) / 0.035
            else
                v780 = 1
            end

            if a775.kind ~= "Gauntlets" then
                v781 = if a775.kind == "Hatchets" then a775.cfg.len * 0.45 else nil
            else
                v781 = a775.cfg.len * 0.2
            end

            streak(v810, v811, v780, v781)

            return
        end
    end

    ViewFx.Streak(nil, nil)
end

local function viewEffects(a813, cframe: CFrame?, a815)
    --[[
      name: viewEffects
      line: 2665
      upvalues:
        ViewFx (copy, index: 1)
        v252 (copy, index: 2)
        SkinShot (copy, index: 3)
        itemPoint (copy, index: 4)
        v21 (copy, index: 5)
        v630 (copy, index: 6)
        v632 (ref,  index: 7)
        Sfx (copy, index: 8)
        v760 (copy, index: 9)
    ]]
    ViewFx.Follow(a813, cframe)
    local fxQueue = v252.fxQueue

    if 0 < #fxQueue then
        local _, _, _

        for _, text in fxQueue do
            if text == "muzzle" then
                local v822, v823 = SkinShot.ViewTint(string.match(a815.key, "@(.+)$"))
                local play = ViewFx.Play
                local cframe2 = itemPoint(cframe, a815, "barrel")
                local v826 = {style = (a815.kind ~= "Blunderbuss"
                    and (a815.kind ~= "Pistol" and "musket" or "pistol"))
                    or "blunderbuss"}
                v826.tint = v822 and v823 and {v822, v823} or nil
                play("muzzle", cframe2, v826)
            elseif text ~= "pan" then
                if text == "headglint" or text == "rimspark" then
                    local v827
                    local v828 = v252.frame or CFrame.identity
                    local v829 = if a815.gripAtt then cframe:PointToObjectSpace(a815.gripAtt.WorldPosition) else v828.Position
                    local upVector = v828.UpVector
                    local v831 = if text == "headglint" then a815.bladeLen * 0.85 else a815.cfg.len * 0.8
                    local v832 = v829 + upVector * v831
                    local v833 = v21.smearAlong[a815.kind]

                    if text == "headglint" and v833 then
                        v832 = v829 + (v828.UpVector * (a815.bladeLen * v833.root)) + v828.LookVector * (a815.bladeLen * 0.3)
                    end

                    local v834 = math.tan(math.rad(a813.FieldOfView) / 2)
                    local v835 = a813.ViewportSize.X / math.max(a813.ViewportSize.Y, 1)
                    v827 = v832

                    for _ = 1, 6 do
                        local v837 = -v827.Z

                        if 0.05 < v837
                            and math.abs(v827.X / ((v837 * v834) * v835)) < 0.9
                            and math.abs(v827.Y / (v837 * v834)) < 0.9
                        then
                            break
                        end

                        v827 = v829 + (v827 - v829) * 0.8
                    end

                    local v838 = v827.Unit * math.min(v827.Magnitude - 0.03, 0.5)
                    ViewFx.Play(((text == "headglint" and (v833 and "flare" or "glint")) or "block_spark"), CFrame.lookAt(v838, v838 + v828.UpVector))
                elseif text == "fullglint" then
                    local v839 = v252.frame or CFrame.identity
                    local v840 = if a815.gripAtt then cframe:PointToObjectSpace(a815.gripAtt.WorldPosition) else v839.Position
                    local lookVector = v839.LookVector
                    local v842 = if a815.cfg.stock == nil then a815.cfg.len * 0.5 else v630.len * 0.8 - a815.brace
                    local v843 = v840 + lookVector * v842

                    if a815.cfg.stock ~= nil and v252.arrowTip and v632 and v632.Parent then
                        v843 = v252.arrowTip
                    elseif a815.cfg.stock == nil and a815.arrowTip then
                        v843 = cframe:PointToObjectSpace(a815.arrowTip.WorldPosition)
                    end

                    ViewFx.Play("glint", CFrame.lookAt(v843, v843 + v839.LookVector))
                elseif text ~= "bolt" then
                    if string.sub(text, 1, 4) == "sfx:" then
                        if not v252.sim then
                            local v844
                            local v845, v846 = string.match(text, "^sfx:([^@]+)@?(.*)$")
                            local play = Sfx.Play
                            local v848 = v845 or string.sub(text, 5)

                            if tonumber(v846) then
                                v844 = {pitch = tonumber(v846)}
                            else
                                v844 = nil
                            end

                            play(v848, nil, v844)
                        end
                    elseif text == "click" and a815.pan then
                        local objectSpaceWorldPosition = cframe:PointToObjectSpace(a815.pan.WorldPosition)
                        ViewFx.Play("click", CFrame.lookAt(objectSpaceWorldPosition, objectSpaceWorldPosition + Vector3.new(0, 1, 0)))
                    elseif text == "twang"
                        or text == "snap"
                        or text == "powder"
                        or text == "puff"
                        or text == "click"
                        or text == "ring"
                    then
                        ViewFx.Play(text, itemPoint(cframe, a815, "muzzle"))
                    elseif text == "sparkle" then
                        local play = ViewFx.Play
                        local v851 = a815.id ~= "healing_tonic" and "sparkle" or "gold"
                        play(v851, itemPoint(cframe, a815, "tip"))
                    elseif text == "crumbs" and a815.id == "healing_tonic" then
                        ViewFx.Play("crumbs", itemPoint(cframe, a815, "tip"))
                        v252.bite += 1

                        if v252.bite % 2 == 1 then
                            ViewFx.Play("gold", itemPoint(cframe, a815, "tip"))
                        end
                    elseif text == "knock" then
                        local position = itemPoint(cframe, a815, "tip").Position
                        ViewFx.Play("flare", CFrame.new(0, position.Y, position.Z))
                    elseif text ~= "beat" then
                        ViewFx.Play(text, itemPoint(cframe, a815, "tip"))
                    end
                else
                    ViewFx.Play("glint", itemPoint(cframe, a815, "muzzle"))
                end
            else
                local v853 = v252.frame or CFrame.identity
                local v854 = if a815.gripAtt then cframe:PointToObjectSpace(a815.gripAtt.WorldPosition) else v853.Position
                local v855 = if a815.pan then cframe:PointToObjectSpace(a815.pan.WorldPosition) else v854 + (v853.UpVector * 0.035) + v853.LookVector * 0.05
                ViewFx.Play("pan", CFrame.lookAt(v855, v855 + v853.UpVector))
            end
        end

        table.clear(fxQueue)
    end

    if a815.cfg.act == "gun" then
        ViewFx.Track("muzzle", itemPoint(cframe, a815, "barrel"))
    end

    local v856 = v760[a815.id] == true

    if v856 ~= v252.embers then
        v252.embers = v856
        ViewFx.Play("embers", itemPoint(cframe, a815, "tip"), {on = v856})
    end

    if v856 then
        ViewFx.Track("embers", itemPoint(cframe, a815, "tip"))
    end

    local fuse = a815.id ~= "smoke_bomb" and 0 or v252.wind and 2 or 1

    if fuse ~= v252.fuse then
        v252.fuse = fuse
        local play = ViewFx.Play
        local cframe3 = itemPoint(cframe, a815, "tip")
        play("fuse", cframe3, {on = 0 < fuse, rate = fuse * 18})
    end

    if 0 < fuse then
        ViewFx.Track("fuse", itemPoint(cframe, a815, "tip"))
    end
end

local function place(parent, cframe: CFrame?, a863, a864, a865, a866)
    --[[
      name: place
      line: 2773
      upvalues:
        v548 (ref,  index: 1)
        Hands (copy, index: 2)
        BladeSmear (copy, index: 3)
        v668 (copy, index: 4)
        v632 (ref,  index: 5)
        v252 (copy, index: 6)
        ViewFx (copy, index: 7)
        v21 (copy, index: 8)
        spring13 (copy, index: 9)
        spring14 (copy, index: 10)
        bowNock (copy, index: 11)
        drawHandsSmear (copy, index: 12)
        drawBlade (copy, index: 13)
        drawArrow (copy, index: 14)
        viewEffects (copy, index: 15)
        drawStreak (copy, index: 16)
    ]]
    local v867 = if a866 then a866.model else nil

    if v867 ~= v548 then
        if v548 then
            v548.Parent = nil
        end

        v548 = v867
    end

    if a866 and v867 then
        local v868
        local v869 = math.tan((v21.fovRef * 0.5) * 0.017453292519943295) / math.tan((math.clamp(a863, 20, 110) * 0.5) * 0.017453292519943295)
        local frame = v252.frame

        if a866.hands then
            v868 = 1
        else
            v868 = v869
        end

        local v871 = if frame then (cframe * CFrame.new(frame.X, frame.Y, frame.Z * v868)) * frame.Rotation * a866.norm else cframe * CFrame.new(a864.X, a864.Y, a864.Z * v869) * CFrame.fromEulerAnglesYXZ(a865.X, a865.Y, a865.Z) * a866.style
        v867:PivotTo(v871 * a866.gripInv * a866.pivotRel)

        if const leftFist = a866.leftFist then
            if const leftFrame = v252.leftFrame then
                local part = leftFist.part
                local v875 = cframe * CFrame.new(leftFrame.X, leftFrame.Y, leftFrame.Z * v868) * leftFrame.Rotation
                local components, v877, v878, v879, v880, v881, v882, v883, v884, v885, v886, v887 = a866.norm:GetComponents()
                part.CFrame = v875 * CFrame.new(-components, v877, v878, v879, -v880, -v881, -v882, v883, v884, -v885, v886, v887) * leftFist.rel
                leftFist.part.LocalTransparencyModifier = 0

                for _, v889 in leftFist.extra do
                    v889.part.CFrame = leftFist.part.CFrame * v889.rel
                    v889.part.LocalTransparencyModifier = 0
                end
            else
                leftFist.part.LocalTransparencyModifier = 1

                for _, v891 in leftFist.extra do
                    v891.part.LocalTransparencyModifier = 1
                end
            end
        end

        if const inlay = a866.inlay then
            local inlayLvl = v252.draw and (v252.drawFull and 3 or v252.drawHalf and 2 or 1) or 0

            if inlayLvl ~= v252.inlayLvl then
                local color = if inlay.sa then inlay.sa.Color else inlay.part.Color
                v252.inlayFrom, v252.inlayLvl, v252.inlayT0 = color, inlayLvl, v252.now
            end

            local v895 = inlay.sa
                and {[0] = inlay.rest, Color3.new(0.42, 0.42, 0.42), Color3.new(0.68, 0.68, 0.68), Color3.new(1, 1, 1)}
                or {[0] = inlay.rest, Color3.fromRGB(60, 90, 92), Color3.fromRGB(95, 150, 152), Color3.fromRGB(140, 205, 206)}
            local color = v252.inlayFrom:Lerp(v895[inlayLvl], (math.clamp((v252.now - v252.inlayT0) / 0.05, 0, 1)))

            if inlay.sa then
                inlay.sa.Color = color
            else
                inlay.part.Color = color
            end
        end

        if const strip = a866.strip then
            local stripV = v252.stripV
            strip.part.Size = Vector3.new(strip.size.X, strip.size.Y * stripV, strip.size.Z)
            strip.part.CFrame = a866.handle.CFrame * strip.rest * CFrame.new(0, (-strip.size.Y * (stripV - 1)) / 2, 0)
        end

        if a866.stone then
            local v899 = false

            if v252.looseAt ~= nil then
                v899 = false
                local now = v252.now

                if v252.looseAt <= now then
                    v899 = v252.now < v252.looseAt + 0.38
                end
            end

            a866.stone.LocalTransparencyModifier = v899 and 1 or 0
        end

        if const hammer = a866.hammer then
            local v902 = math.clamp(spring13.value, -0.2, 1.25) * hammer.fired * 0.017453292519943295
            local cFrame = a866.handle.CFrame
            hammer.part.CFrame = (cFrame * CFrame.new(hammer.pivot)) * CFrame.fromAxisAngle(hammer.axis, v902) * CFrame.new(-hammer.pivot) * hammer.rest
        end

        if const frizzen = a866.frizzen then
            local v905 = math.clamp(spring14.value, -0.1, 1.2) * frizzen.fired * 0.017453292519943295
            local cFrame = a866.handle.CFrame
            frizzen.part.CFrame = (cFrame * CFrame.new(frizzen.pivot)) * CFrame.fromAxisAngle(frizzen.axis, v905) * CFrame.new(-frizzen.pivot) * frizzen.rest
        end

        if const rod = a866.rod then
            local rodV = v252.rodV
            local cFrame = a866.handle.CFrame

            if not (rodV <= 1.5) then
                local v910 = (rodV - 2) * rod.len
                rod.part.CFrame = cFrame * CFrame.fromMatrix(rod.muzzle + (rod.fwd * (v910 - (rod.len * 0.5))), -rod.fwd, rod.up)
            else
                rod.part.CFrame = cFrame * CFrame.new(rod.fwd * (math.min(rodV, 1) * 1.3 * rod.len)) * rod.rest
            end
        end

        local handsHidden = a866.hands and v252.handsHidden

        if handsHidden then
            v867.Parent = nil
        elseif v867.Parent ~= parent then
            v867.Parent = parent
        end

        if a866.hands then
            local draw = Hands.Draw
            local rig = v252.rig
            local v914 = if v252.draw then bowNock(a866) else nil
            draw(parent, cframe, a866, rig, v914)
        else
            Hands.Hide()
        end

        if a866.hands then
            drawHandsSmear(parent, cframe, a866)
        elseif v21.smearItem[a866.id] or v21.smear[a866.kind] then
            drawBlade(parent, cframe, v868, a866)
        else
            BladeSmear.Hide()
        end

        drawArrow(parent, cframe, v868, a866)
        viewEffects(parent, cframe, a866)
        drawStreak(v868, a866)
        local v915 = nil

        if v252.leftVanishAt and a866.leftFist and v252.leftFrame then
            v915 = a866.leftFist.part.Position
            v252.release, v252.releaseT = v915, os.clock()

            return
        end

        local y
        local z

        if v632 then
            if v632.Parent and a866.kind == "Bow" then
                local boundingBox, v919 = v632:GetBoundingBox()
                local position = boundingBox.Position
                local v921 = if v252.frame then cframe:VectorToWorldSpace(v252.frame.LookVector) else boundingBox.LookVector
                v915 = position + v921 * (v919.Z * 0.5)
            elseif a866.kind == "Bow" and a866.hands and v252.frame then
                local x = 0
                y = 0
                z = math.huge

                for _, corner in a866.corners do
                    x += corner.X / #a866.corners
                    y += corner.Y / #a866.corners
                    z = math.min(z, corner.Z)
                end

                ;(cframe * v252.frame):PointToWorldSpace((Vector3.new(x, y, z)))
            elseif a866.kind == "Sling" or a866.id == "bolas" then
                if a866.tipAtt then
                    v915 = a866.tipAtt.WorldPosition
                else
                    v915 = if a866.muzzle then a866.muzzle.WorldPosition else v867:GetBoundingBox().Position
                end
            else
                v915 = if a866.muzzle then a866.muzzle.WorldPosition else v867:GetBoundingBox().Position
            end
        elseif a866.kind == "Bow" and a866.hands and v252.frame then
            local x = 0
            y = 0
            z = math.huge

            for _, corner in a866.corners do
                x += corner.X / #a866.corners
                y += corner.Y / #a866.corners
                z = math.min(z, corner.Z)
            end

            ;(cframe * v252.frame):PointToWorldSpace((Vector3.new(x, y, z)))
        elseif a866.kind == "Sling" or a866.id == "bolas" then
            if a866.tipAtt then
                v915 = a866.tipAtt.WorldPosition
            else
                v915 = if a866.muzzle then a866.muzzle.WorldPosition else v867:GetBoundingBox().Position
            end
        else
            v915 = if a866.muzzle then a866.muzzle.WorldPosition else v867:GetBoundingBox().Position
        end

        v252.release, v252.releaseT = v915, os.clock()

        return
    end

    Hands.Hide()
    BladeSmear.Hide()

    for v925 in v668 do
        v925.Parent = nil
    end

    table.clear(v668)

    if v632 then
        v632.Parent = nil
        v632 = nil
    end

    if v252.embers then
        v252.embers = false
        ViewFx.Play("embers", CFrame.identity, {on = false})
    end

    if 0 < v252.fuse then
        v252.fuse = 0
        ViewFx.Play("fuse", CFrame.identity, {on = false})
    end
end

local function hide()
    --[[
      name: hide
      line: 2938
      upvalues:
        v548 (ref,  index: 1)
        Hands (copy, index: 2)
        v668 (copy, index: 3)
        v632 (ref,  index: 4)
        BladeSmear (copy, index: 5)
        ViewFx (copy, index: 6)
        v252 (copy, index: 7)
    ]]
    if v548 then
        v548.Parent = nil
        v548 = nil
    end

    Hands.Hide()

    for v927 in v668 do
        v927.Parent = nil
    end

    table.clear(v668)

    if v632 then
        v632.Parent = nil
        v632 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v252.embers = false
    v252.fuse = 0
end

local frozen = false
local v929 = false

local function touchPreferred()
    --[[
      name: touchPreferred
      line: 2960
      upvalues:
        InputMode (copy, index: 1)
    ]]
    return InputMode.IsTouch()
end

local function drawnRootY(a932)
    --[[
      name: drawnRootY
      line: 2964
      upvalues:
        Camera (copy, index: 1)
    ]]
    local success, result = pcall(
        function()
            --[[
              line: 2965
              upvalues:
                Camera (copy, index: 1)
            ]]
            if Camera.GetDrawnRoot then
                return (Camera.GetDrawnRoot())
            end

            return nil
        end
    )

    if success and typeof(result) == "CFrame" then
        return result.Position.Y
    end

    return a932.Position.Y
end

local function liveInput(dt: number)
    --[[
      name: liveInput
      line: 2974
      upvalues:
        workspace (copy, index: 1)
        localPlayer (copy, index: 2)
        Camera (copy, index: 3)
        Combat (copy, index: 4)
        character (ref,  index: 5)
        params (copy, index: 6)
        InputMode (copy, index: 7)
    ]]
    local camera = workspace.CurrentCamera
    local character2 = localPlayer.Character
    local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")
    local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")

    if not camera or not character2 or not humanoidRootPart or not humanoidRootPart:IsA("BasePart") or not humanoid then
        return nil, camera
    end

    local v941
    local weaponId
    local skinId
    local y
    local v945 = Camera.InFirstPerson and Camera.InFirstPerson() == true
    local tool = character2:FindFirstChildOfClass("Tool")
    local weaponId2 = tool and tool:GetAttribute("WeaponId")
    local skinId2 = tool and tool:GetAttribute("SkinId")
    local v949 = nil

    if type(weaponId2) == "string" then
        local kind = tool and tool:GetAttribute("Kind")

        if type(kind) ~= "string" then
            v949 = Combat.Kind(weaponId2)
        else
            v949 = kind
        end
    end

    local v951 = nil

    if tool then
        local number = tonumber(tool:GetAttribute("MaxCharges")) or 0

        if not (0 < number) then
            v941 = v951
        else
            v941 = tonumber(tool:GetAttribute("Charges"))
        end
    else
        v941 = v951
    end

    local cFrame = camera.CFrame
    local v954 = nil

    if v945 then
        if character ~= character2 then
            character = character2
            local filterDescendantsInstances = {character2}

            for _, childName in {"FX", "Projectiles"} do
                if const child = workspace:FindFirstChild(childName) then
                    table.insert(filterDescendantsInstances, child)
                end
            end

            params.FilterDescendantsInstances = filterDescendantsInstances
        end

        v954 = if const raycastResult = workspace:Spherecast(cFrame.Position, 0.15, cFrame.LookVector * 1.8, params) then raycastResult.Distance else nil
    end

    local bobPhase = 0
    local bobAmount = 0

    if Camera.GetViewBob then
        bobPhase, bobAmount = Camera.GetViewBob()
    end

    local v962 = {dt = dt, now = os.clock()}
    local visible = v945 and 0 < humanoid.Health and localPlayer:GetAttribute("ReplayPlaying") ~= true
    v962.visible = visible

    if type(weaponId2) ~= "string" then
        weaponId = nil
    else
        weaponId = weaponId2
    end

    v962.id = weaponId
    v962.kind = v949

    if type(skinId2) ~= "string" then
        skinId = nil
    else
        skinId = skinId2
    end

    v962.skin = skinId
    v962.charges = v941
    v962.cam = cFrame
    v962.fov = camera.FieldOfView
    v962.grounded = humanoid.FloorMaterial ~= Enum.Material.Air

    local success, result = pcall(
        function()
            --[[
              line: 2965
              upvalues:
                Camera (copy, index: 1)
            ]]
            if Camera.GetDrawnRoot then
                return (Camera.GetDrawnRoot())
            end

            return nil
        end
    )

    if success and typeof(result) == "CFrame" then
        y = result.Position.Y
    else
        y = humanoidRootPart.Position.Y
    end

    v962.rootY = y
    local sliding = character2:GetAttribute("Sliding") == true
    v962.sliding = sliding
    local aiming = Camera.IsAiming and Camera.IsAiming() == true
    v962.aiming = aiming
    v962.offHandOut = if tool then tool:GetAttribute("Thrown") == true else nil
    v962.bobPhase = bobPhase
    v962.bobAmount = bobAmount
    v962.wall = v954
    v962.touch = InputMode.IsTouch()
    v962.vel = humanoidRootPart.AssemblyLinearVelocity

    return v962, camera
end

local total = 0
local count = 0
local v970 = 0

local function renderFrame(dt: number)
    --[[
      name: renderFrame
      line: 3043
      upvalues:
        liveInput (copy, index: 1)
        v548 (ref,  index: 2)
        Hands (copy, index: 3)
        v668 (copy, index: 4)
        v632 (ref,  index: 5)
        BladeSmear (copy, index: 6)
        ViewFx (copy, index: 7)
        v252 (copy, index: 8)
        step (copy, index: 9)
        place (copy, index: 10)
    ]]
    local v973, parent = liveInput(dt)

    if v973 and parent then
        if v973.visible then
            local v975, v976, v977 = step(v973)
            place(parent, v973.cam, v973.fov, v975, v976, v977)

            return
        end

        if not v252.shown and not v548 then
            v252.lastYaw = nil
            v252.lastPitch = nil
            v252.lastRootY = nil

            return
        end

        v252.shown = nil
        v252.wantId = nil
        v252.dropAt = nil

        if v548 then
            v548.Parent = nil
            v548 = nil
        end

        Hands.Hide()

        for v978 in v668 do
            v978.Parent = nil
        end

        table.clear(v668)

        if v632 then
            v632.Parent = nil
            v632 = nil
        end

        BladeSmear.Hide()
        ViewFx.Hide()
        v252.embers = false
        v252.fuse = 0
        v252.lastYaw = nil
        v252.lastPitch = nil
        v252.lastRootY = nil

        return
    end

    if v548 then
        v548.Parent = nil
        v548 = nil
    end

    Hands.Hide()

    for v979 in v668 do
        v979.Parent = nil
    end

    table.clear(v668)

    if v632 then
        v632.Parent = nil
        v632 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v252.embers = false
    v252.fuse = 0
end

local function render(deltaTime: number)
    --[[
      name: render
      line: 3062
      upvalues:
        frozen (ref,  index: 1)
        v929 (ref,  index: 2)
        renderFrame (copy, index: 3)
        total (ref,  index: 4)
        count (ref,  index: 5)
        v970 (ref,  index: 6)
    ]]
    if frozen or v929 then
        return
    end

    local timestamp = os.clock()
    renderFrame(deltaTime)
    local elapsedTime = os.clock() - timestamp
    total += elapsedTime
    count += 1
    v970 = math.max(v970, elapsedTime)
end

function v19.SetExternal(external)
    --[[
      name: SetExternal
      line: 3085
      upvalues:
        v929 (ref,  index: 1)
        v252 (copy, index: 2)
        resetState (copy, index: 3)
        v548 (ref,  index: 4)
        Hands (copy, index: 5)
        v668 (copy, index: 6)
        v632 (ref,  index: 7)
        BladeSmear (copy, index: 8)
        ViewFx (copy, index: 9)
    ]]
    if v929 == external then
        return
    end

    v929 = external
    v252.rig = nil
    resetState()
    v252.shown = nil
    v252.wantId = nil

    if v548 then
        v548.Parent = nil
        v548 = nil
    end

    Hands.Hide()

    for v985 in v668 do
        v985.Parent = nil
    end

    table.clear(v668)

    if v632 then
        v632.Parent = nil
        v632 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v252.embers = false
    v252.fuse = 0
end

function v19.ReleasePoint()
    --[[
      name: ReleasePoint
      line: 3099
      upvalues:
        v252 (copy, index: 1)
    ]]
    if v252.release and os.clock() - v252.releaseT < 0.5 then
        return v252.release
    end

    return nil
end

function v19.MuzzlePoint()
    --[[
      name: MuzzlePoint
      line: 3107
      upvalues:
        v252 (copy, index: 1)
        v19 (copy, index: 2)
        v548 (ref,  index: 3)
    ]]
    local shown = v252.shown

    if shown and shown.kind == "Bow" then
        return v19.ReleasePoint()
    end

    if shown and shown.muzzle and v548 and v548.Parent and os.clock() - v252.releaseT < 0.5 then
        return shown.muzzle.WorldPosition
    end

    return nil
end

function v19.ReleaseDelay()
    --[[
      name: ReleaseDelay
      line: 3118
      upvalues:
        v252 (copy, index: 1)
        Hands (copy, index: 2)
    ]]
    if v252.shown and v252.shown.hands then
        return Hands.ReleaseIn(os.clock())
    elseif const v987 = v252.vanishAt or v252.looseAt or v252.leftVanishAt then
        return (math.max(0, v987 - os.clock()))
    end

    return 0
end

function v19.IsExternal()
    --[[
      name: IsExternal
      line: 3126
      upvalues:
        v929 (ref, index: 1)
    ]]
    return v929
end

function v19.ExternalFrame(a988)
    --[[
      name: ExternalFrame
      line: 3131
      upvalues:
        v929 (ref,  index: 1)
        workspace (copy, index: 2)
        v252 (copy, index: 3)
        v548 (ref,  index: 4)
        Hands (copy, index: 5)
        v668 (copy, index: 6)
        v632 (ref,  index: 7)
        BladeSmear (copy, index: 8)
        ViewFx (copy, index: 9)
        step (copy, index: 10)
        InputMode (copy, index: 11)
        place (copy, index: 12)
    ]]
    if not v929 then
        return
    end

    local camera = workspace.CurrentCamera
    if not camera then
        return
    end

    if a988.visible then
        local cFrame = camera.CFrame
        v252.rig = a988.rig
        local v991, v992, v993 = step({visible = true, dt = a988.dt, now = os.clock(), id = a988.id, kind = a988.kind, charges = a988.charges, cam = cFrame, fov = camera.FieldOfView, grounded = a988.grounded, rootY = a988.rootY, sliding = a988.sliding, aiming = a988.aiming, bobPhase = a988.bobPhase, bobAmount = a988.bobAmount, wall = a988.wall, touch = InputMode.IsTouch()})
        place(camera, cFrame, camera.FieldOfView, v991, v992, v993)

        return
    end

    if v252.shown or v548 then
        v252.shown = nil
        v252.wantId = nil
        v252.dropAt = nil

        if v548 then
            v548.Parent = nil
            v548 = nil
        end

        Hands.Hide()

        for v994 in v668 do
            v994.Parent = nil
        end

        table.clear(v668)

        if v632 then
            v632.Parent = nil
            v632 = nil
        end

        BladeSmear.Hide()
        ViewFx.Hide()
        v252.embers = false
        v252.fuse = 0
    end

    v252.lastYaw = nil
    v252.lastPitch = nil
    v252.lastRootY = nil
end

function v19.ExternalEvent(a995, options)
    --[[
      name: ExternalEvent
      line: 3159
      upvalues:
        v929 (ref,  index: 1)
        v252 (copy, index: 2)
        onEvent (copy, index: 3)
    ]]
    if v929 then
        v252.now = os.clock()
        onEvent(a995, options)
    end
end

local function simulate(options)
    --[[
      name: simulate
      line: 3174
      upvalues:
        workspace (copy, index: 1)
        frozen (ref,  index: 2)
        v252 (copy, index: 3)
        resetState (copy, index: 4)
        ViewFx (copy, index: 5)
        onEvent (copy, index: 6)
        step (copy, index: 7)
        Combat (copy, index: 8)
        place (copy, index: 9)
    ]]
    local v999
    local camera = workspace.CurrentCamera
    if not camera then
        return {err = "no camera"}
    end

    frozen = true
    v252.sim = true
    resetState()
    ViewFx.Freeze(true)
    v252.shown = nil
    v252.wantId = nil
    local id = options.id
    local cFrame = camera.CFrame
    local number = tonumber(options.t) or 0
    local v1004 = options.events or {}
    local v1005 = {}
    local number2 = tonumber(options.speed) or 0
    local bobPhase = 0
    local total = 0
    local v1009 = Vector3.new(0, 0, 0)
    local v1010 = Vector3.new(0, 0, 0)
    local v1011 = math.atan2(-cFrame.LookVector.X, -cFrame.LookVector.Z)
    local v1012 = math.asin(cFrame.LookVector.Y)
    local total2 = 0
    local clampedValue = 0
    local v1015 = -0.8
    v999 = nil

    while v1015 <= number + 0.004166666666666667 do
        local worldSpaceVector
        local cframe
        local grounded = true
        local v1019 = 0
        local v1020 = options.air or {}

        for _, v1022 in v1020 do
            if v1022[1] <= v1015 then
                v1019 = v1022[2]
                grounded = v1022[3]
            end
        end

        total += v1019 * 0.016666666666666666

        if 0 <= v1015 and grounded then
            bobPhase = (bobPhase + ((((number2 * 0.016666666666666666) / 7) * 2) * math.pi)) % 12.566370614359172
        end

        local bobAmount = if 0 <= v1015 and grounded then math.clamp((number2 - 1) / 20, 0, 1.25) else 0
        v252.now = v1015 + 1000
        local v1024 = v1015 + 0.016666666666666666

        if number + 0.004166666666666667 < v1024 then
            table.clear(v252.fxQueue)
        end

        for v1025, v1026 in v1004 do
            if not v1005[v1025] and v1026[1] <= v1015 then
                v1005[v1025] = true
                onEvent(v1026[2], v1026[3])
            end
        end

        local v1027 = options.vel or {}
        worldSpaceVector = nil

        for _, v1029 in v1027 do
            if v1029[1] <= v1015 then
                worldSpaceVector = CFrame.Angles(0, v1011 + total2, 0):VectorToWorldSpace((Vector3.new(v1029[2], v1029[3], v1029[4])))
            end
        end

        local v1030 = 0
        local v1031 = 0
        local v1032 = options.turn or {}

        for _, v1034 in v1032 do
            if v1034[1] <= v1015 then
                v1030 = math.rad(v1034[2])
                v1031 = math.rad(v1034[3])
            end
        end

        total2 += v1030 * 0.016666666666666666
        clampedValue = math.clamp(clampedValue + (v1031 * 0.016666666666666666), -1.4 - v1012, 1.4 - v1012)

        if options.turn then
            cframe = CFrame.new(cFrame.Position) * CFrame.Angles(0, v1011 + total2, 0) * CFrame.Angles(v1012 + clampedValue, 0, 0)
        else
            cframe = cFrame
        end

        local switch = options.switch
        local v1036 = if switch and switch[1] <= v1015 then switch[2] else id
        local slide = options.slide
        local sliding = slide ~= nil and slide[1] <= v1015 and v1015 < slide[2]
        local v1039 = {dt = 0.016666666666666666, visible = true, charges = nil, now = v1015 + 1000, id = v1036, kind = Combat.Kind(v1036), cam = cframe}
        local v1040 = tonumber(options.fov) or camera.FieldOfView
        v1039.fov = v1040
        v1039.grounded = grounded
        v1039.rootY = total
        v1039.vel = worldSpaceVector
        v1039.sliding = sliding
        v1039.aiming = options.aiming == true and 0 <= v1015
        v1039.bobPhase = bobPhase
        v1039.bobAmount = bobAmount
        v1039.wall = options.wall
        v1039.skin = options.skin
        local v1009, v1010, v1041 = step(v1039)
        v1015 += 0.016666666666666666
        v999 = v1041
    end

    local v1042 = tonumber(options.fov) or camera.FieldOfView
    place(camera, cFrame, v1042, v1009, v1010, v999)

    return {shown = v999 ~= nil, pos = {v1009.X, v1009.Y, v1009.Z}, rot = {v1010.X / 0.017453292519943295, v1010.Y / 0.017453292519943295, v1010.Z / 0.017453292519943295}}
end

local hasRun = false

function v19.Start()
    --[[
      name: Start
      line: 3261
      upvalues:
        hasRun (ref,  index: 1)
        ViewFx (copy, index: 2)
        Hands (copy, index: 3)
        replicatedStorage (copy, index: 4)
        weapons (ref,  index: 5)
        viewModels (ref,  index: 6)
        localPlayer (copy, index: 7)
        resetState (copy, index: 8)
        v252 (copy, index: 9)
        v548 (ref,  index: 10)
        v668 (copy, index: 11)
        v632 (ref,  index: 12)
        BladeSmear (copy, index: 13)
        v19 (copy, index: 14)
        frozen (ref,  index: 15)
        v929 (ref,  index: 16)
        onEvent (copy, index: 17)
        runService (copy, index: 18)
        render (copy, index: 19)
        simulate (copy, index: 20)
        v22 (copy, index: 21)
        v23 (copy, index: 22)
        v25 (copy, index: 23)
        BladeClips (copy, index: 24)
        v21 (copy, index: 25)
        spring12 (copy, index: 26)
        spring15 (copy, index: 27)
        ItemClips (copy, index: 28)
        count (ref,  index: 29)
        total (ref,  index: 30)
        v970 (ref,  index: 31)
    ]]
    if hasRun then
        return
    end

    hasRun = true
    ViewFx.Preload()
    Hands.Start()
    local assets = replicatedStorage:WaitForChild("Assets", 30)
    weapons = assets and assets:WaitForChild("Weapons", 30)
    viewModels = assets and assets:FindFirstChild("ViewModels")

    task.spawn(
        function()
            --[[
              line: 3272
              upvalues:
                viewModels (ref, index: 1)
                weapons (ref, index: 2)
            ]]
            local contentIdList = {}

            for _, instance in {viewModels, weapons} do
                if instance then
                    table.insert(contentIdList, instance)
                end
            end

            pcall(
                function()
                    --[[
                      line: 3279
                      upvalues:
                        contentIdList (copy, index: 1)
                    ]]
                    game:GetService("ContentProvider"):PreloadAsync(contentIdList)
                end
            )
        end
    )

    localPlayer.CharacterAdded:Connect(
        function()
            --[[
              line: 3283
              upvalues:
                resetState (copy, index: 1)
                v252 (copy, index: 2)
                v548 (ref,  index: 3)
                Hands (copy, index: 4)
                v668 (copy, index: 5)
                v632 (ref,  index: 6)
                BladeSmear (copy, index: 7)
                ViewFx (copy, index: 8)
            ]]
            resetState()
            v252.shown = nil
            v252.wantId = nil

            if v548 then
                v548.Parent = nil
                v548 = nil
            end

            Hands.Hide()

            for v1048 in v668 do
                v1048.Parent = nil
            end

            table.clear(v668)

            if v632 then
                v632.Parent = nil
                v632 = nil
            end

            BladeSmear.Hide()
            ViewFx.Hide()
            v252.embers = false
            v252.fuse = 0
        end
    )

    task.spawn(
        function()
            --[[
              line: 3290
              upvalues:
                localPlayer (copy, index: 1)
                v19 (copy, index: 2)
                frozen (ref,  index: 3)
                v929 (ref,  index: 4)
                v252 (copy, index: 5)
                onEvent (copy, index: 6)
            ]]
            local combat = localPlayer:WaitForChild("PlayerScripts"):WaitForChild("Combat", 60)
            local controller = combat and combat:WaitForChild("Controller", 30)
            local effects = combat and combat:WaitForChild("Effects", 30)

            if effects and effects:IsA("ModuleScript") then
                local success, result = pcall(require, effects)

                if success and type(result) == "table" and type(result.SetViewHandOff) == "function" then
                    result.SetViewHandOff(v19.ReleasePoint, v19.ReleaseDelay)
                end

                if success and type(result) == "table" and type(result.SetViewMuzzle) == "function" then
                    result.SetViewMuzzle(v19.MuzzlePoint)
                end
            end

            if controller and controller:IsA("ModuleScript") then
                local success, result = pcall(require, controller)

                if success and type(result) == "table" and type(result.OnViewEvent) == "function" then
                    result.OnViewEvent(
                        function(a1056, options)
                            --[[
                              line: 3307
                              upvalues:
                                frozen (ref,  index: 1)
                                v929 (ref,  index: 2)
                                v252 (copy, index: 3)
                                onEvent (copy, index: 4)
                            ]]
                            if not frozen and not v929 then
                                v252.now = os.clock()
                                onEvent(a1056, options)
                            end
                        end
                    )
                end
            end
        end
    )

    runService:BindToRenderStep("TribesViewModel", Enum.RenderPriority.Camera.Value + 2, render)

    if runService:IsStudio() then
        local viewModelDebug = Instance.new("BindableFunction")
        viewModelDebug.Name = "ViewModelDebug"

        viewModelDebug.OnInvoke = function(a1059, options)
            --[[
              line: 3320
              upvalues:
                simulate (copy, index: 1)
                Hands (copy, index: 2)
                frozen (ref,  index: 3)
                v252 (copy, index: 4)
                ViewFx (copy, index: 5)
                resetState (copy, index: 6)
                v548 (ref,  index: 7)
                v668 (copy, index: 8)
                v632 (ref,  index: 9)
                BladeSmear (copy, index: 10)
                v22 (copy, index: 11)
                v23 (copy, index: 12)
                v25 (copy, index: 13)
                BladeClips (copy, index: 14)
                v21 (copy, index: 15)
                spring12 (copy, index: 16)
                spring15 (copy, index: 17)
                ItemClips (copy, index: 18)
                v19 (copy, index: 19)
                count (ref,  index: 20)
                total (ref,  index: 21)
                v970 (ref,  index: 22)
            ]]
            if a1059 == "Sim" then
                return (simulate(options))
            end

            if a1059 == "Clock" then
                if type(options) ~= "table" then
                    Hands.SetClock((tonumber(options) or 1))
                else
                    Hands.SetClock((tonumber(options[1]) or 0), (tonumber(options[2])))
                end

                return true
            end

            if a1059 == "TryBlow" then
                Hands.TryBlow(options)
                return true
            end

            if a1059 == "Live" then
                frozen = false
                v252.sim = false
                ViewFx.Freeze(false)
                resetState()
                v252.shown = nil
                v252.wantId = nil

                if v548 then
                    v548.Parent = nil
                    v548 = nil
                end

                Hands.Hide()

                for v1061 in v668 do
                    v1061.Parent = nil
                end

                table.clear(v668)

                if v632 then
                    v632.Parent = nil
                    v632 = nil
                end

                BladeSmear.Hide()
                ViewFx.Hide()
                v252.embers = false
                v252.fuse = 0

                return true
            end

            if a1059 == "Tune" then
                local v1062 = options or {}
                local v1063 = v1062.kind and v22[v1062.kind]
                if v1063 then
                    if v1062.rot then
                        v1063.rot = Vector3.new(v1062.rot[1], v1062.rot[2], v1062.rot[3])
                    end

                    if v1062.pos then
                        v1063.pos = Vector3.new(v1062.pos[1], v1062.pos[2], v1062.pos[3])
                    end

                    if v1062.len then
                        v1063.len = v1062.len
                    end

                    if v1062.aimPos then
                        v1063.aimPos = Vector3.new(v1062.aimPos[1], v1062.aimPos[2], v1062.aimPos[3])
                    end

                    if v1062.aimRot then
                        v1063.aimRot = Vector3.new(v1062.aimRot[1], v1062.aimRot[2], v1062.aimRot[3])
                    end

                    if type(v1062.stock) == "table" then
                        local function v3(a1065)
                            --[[
                              name: v3
                              line: 3366
                            ]]
                            if type(a1065) == "table" and type(a1065[1]) == "number" then
                                return (Vector3.new(a1065[1], a1065[2], a1065[3]))
                            end

                            return a1065
                        end

                        local v1066 = v1063.stock or {}

                        for v1067, v1068 in v1062.stock do
                            local v1069

                            if type(v1068) ~= "table" or type(v1068[1]) ~= "table" then
                                if type(v1068) ~= "table" or type(v1068[1]) ~= "number" then
                                    v1069 = v1068
                                else
                                    v1069 = Vector3.new(v1068[1], v1068[2], v1068[3])
                                end
                            else
                                v1069 = {}
                                local v1070 = v1068[1]

                                if type(v1070) == "table" and type(v1070[1]) == "number" then
                                    v1070 = Vector3.new(v1070[1], v1070[2], v1070[3])
                                end

                                local v1071 = v1068[2]

                                if type(v1071) == "table" and type(v1071[1]) == "number" then
                                    v1071 = Vector3.new(v1071[1], v1071[2], v1071[3])
                                end

                                v1069[1], v1069[2] = v1070, v1071
                            end

                            v1066[v1067] = v1069
                        end

                        v1063.stock = v1066
                    end
                end

                if v1062.id then
                    local v1072 = v23[v1062.id]
                    local id = v1062.id
                    local v1074 = {rot = if v1062.fix then Vector3.new(v1062.fix[1], v1062.fix[2], v1062.fix[3]) else nil, pos = if v1062.fixPos then Vector3.new(v1062.fixPos[1], v1062.fixPos[2], v1062.fixPos[3]) else nil}
                    v1074.len = v1062.fixLen

                    if v1062.barrel then
                        v1072 = Vector3.new(v1062.barrel[1], v1062.barrel[2], v1062.barrel[3])
                    else
                        v1072 = v1072 and v1072.barrel
                    end

                    v1074.barrel = v1072
                    v23[id] = v1074
                end

                for v1075, v1076 in v25 do
                    if v1062.id and v1076.id == v1062.id or v1063 and v1076.kind == v1062.kind then
                        v1076.model:Destroy()
                        v25[v1075] = nil
                    end
                end

                return true
            end

            if a1059 == "Clips" then
                local v1077 = options or {}

                for _, bladeClipName in {"SWORD", "DAGGER"} do
                    if type(v1077[bladeClipName]) == "table" then
                        for v1080, v1081 in v1077[bladeClipName] do
                            BladeClips[bladeClipName][v1080] = v1081
                        end
                    end
                end

                if type(v1077.T) == "table" then
                    for v1082, v1083 in v1077.T do
                        v21[v1082] = v1083
                    end

                    spring12.frequency, spring12.damping = v21.retHz, v21.retDamp
                    spring15.frequency, spring15.damping = v21.retHz, v21.retDamp
                end

                return true
            end

            if a1059 == "ItemClip" then
                local v1084 = options or {}
                local set = ItemClips.SETS[v1084.kind]

                if set and type(v1084.draw) == "table" then
                    ItemClips.DRAW[v1084.kind] = v1084.draw

                    for _, v1087 in v25 do
                        if v1087.kind == v1084.kind then
                            v1087.drawFrom = v1084.draw
                        end
                    end
                end

                if set and type(v1084.name) == "string" and type(v1084.clip) == "table" then
                    set[v1084.name] = v1084.clip
                    return true
                end

                return set ~= nil
            end

            if a1059 == "Hands" then
                return Hands.State()
            end

            if a1059 == "Muzzle" then
                return {muzzle = v19.MuzzlePoint(), release = v19.ReleasePoint()}
            end

            if a1059 ~= "Hold" then
                local msPerFrame

                if a1059 ~= "State" then
                    return nil
                end

                local v1089 = {shown = v252.shown and v252.shown.id, want = v252.wantId, frozen = frozen, action = v252.action, block = v252.block, charge = v252.charge, draw = v252.draw, wind = v252.wind, use = v252.use, reload = v252.reload}
                v1089.parent = v548 and v548.Parent and v548.Parent.Name

                if not (0 < count) then
                    msPerFrame = 0
                else
                    msPerFrame = total / count * 1000
                end

                v1089.msPerFrame = msPerFrame
                v1089.maxFrameMs = v970 * 1000
                v1089.frames = count

                return v1089
            end

            local v1090 = options or {}

            if type(v1090.kind) ~= "string" or type(v1090.values) ~= "table" then
                return false
            end

            Hands.SetHold(v1090.kind, v1090.values)

            for v1091, v1092 in v25 do
                if v1092.kind == v1090.kind then
                    if v252.shown == v1092 then
                        v252.shown = nil
                        v252.wantId = nil

                        if v548 then
                            v548.Parent = nil
                            v548 = nil
                        end

                        Hands.Hide()

                        for v1093 in v668 do
                            v1093.Parent = nil
                        end

                        table.clear(v668)

                        if v632 then
                            v632.Parent = nil
                            v632 = nil
                        end

                        BladeSmear.Hide()
                        ViewFx.Hide()
                        v252.embers = false
                        v252.fuse = 0
                    end

                    v1092.model:Destroy()
                    v25[v1091] = nil
                end
            end

            return true
        end

        viewModelDebug.Parent = localPlayer
    end
end

return v19