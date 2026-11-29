local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local Camera = require(shared:WaitForChild("Camera"))
local Spring = require(shared:WaitForChild("Camera"):WaitForChild("Spring"))
local Combat = require(shared:WaitForChild("Combat"))
local Skins = require(shared:WaitForChild("Skins"))
local Sfx = require(shared:WaitForChild("Sfx"))
local BladeClips = require(script.Parent:WaitForChild("BladeClips"))
local BladeSmear = require(script.Parent:WaitForChild("BladeSmear"))
local ItemClips = require(script.Parent:WaitForChild("ItemClips"))
local ViewFx = require(script.Parent:WaitForChild("ViewFx"))
local v15 = {}
local localPlayer = players.LocalPlayer
local v17 = {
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
local v18 = {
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
local v19 = {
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
local v20 = {
    stab = {dur = 0.2, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.25, Vector3.new(0.009999999776482582, 0.009999999776482582, 0.05000000074505806), Vector3.new(8, 0, 0)}, {0.5, Vector3.new(-0.05000000074505806, 0.019999999552965164, -0.18000000715255737), Vector3.new(-40, 0, -6)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    chop = {dur = 0.4, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.24, Vector3.new(0.019999999552965164, 0.10000000149011612, 0.05999999865889549), Vector3.new(44, 0, 10)}, {0.52, Vector3.new(-0.05000000074505806, -0.12999999523162842, -0.09000000357627869), Vector3.new(-64, 6, -10)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    smash = {dur = 0.46, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.28, Vector3.new(0.019999999552965164, 0.11999999731779099, 0.07000000029802322), Vector3.new(52, 0, 6)}, {0.55, Vector3.new(-0.05999999865889549, -0.1599999964237213, -0.07999999821186066), Vector3.new(-74, 4, -6)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    heavy = {dur = 0.5, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.3, Vector3.new(-0.05999999865889549, -0.20000000298023224, -0.11999999731779099), Vector3.new(-90, 6, -8)}, {0.55, Vector3.new(-0.05000000074505806, -0.17000000178813934, -0.10000000149011612), Vector3.new(-80, 6, -8)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    thrust = {dur = 0.34, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.25, Vector3.new(0.009999999776482582, 0.009999999776482582, 0.10000000149011612), Vector3.new(4, 0, 0)}, {0.48, Vector3.new(-0.05999999865889549, 0.029999999329447746, -0.30000001192092896), Vector3.new(-4, 0, 0)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    lunge = {dur = 0.6, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.15, Vector3.new(-0.07999999821186066, 0.03999999910593033, -0.4000000059604645), Vector3.new(-4, 0, 0)}, {0.62, Vector3.new(-0.07999999821186066, 0.03999999910593033, -0.3799999952316284), Vector3.new(-4, 0, 0)}, {1, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}}},
    throw = {dur = 0.34, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.4, Vector3.new(-0.05999999865889549, 0.019999999552965164, -0.3400000035762787), Vector3.new(-60, 0, -8)}, {1, Vector3.new(-0.05999999865889549, -0.10000000149011612, -0.30000001192092896), Vector3.new(-70, 0, -8)}}},
    place = {dur = 0.36, keys = {{0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)}, {0.5, Vector3.new(-0.03999999910593033, -0.2199999988079071, -0.1599999964237213), Vector3.new(-40, 0, 0)}, {1, Vector3.new(-0.03999999910593033, -0.30000001192092896, -0.20000000298023224), Vector3.new(-50, 0, 0)}}}
}
local v21 = {}
local weapons = nil
local viewModels = nil

local function cfgFor(key)
    --[[
      name: cfgFor
      line: 422
      upvalues:
        v18 (copy, index: 1)
    ]]
    return v18[key]
end

local function canonical(kind, act, a29, a30, a31, a32, barrel)
    --[[
      name: canonical
      line: 439
    ]]
    if kind == "Gauntlets" then
        return CFrame.identity, nil
    end

    local function inGrip(a35)
        --[[
          name: inGrip
          line: 443
          upvalues:
            a30 (copy, index: 1)
            a29 (copy, index: 2)
        ]]
        return a30:PointToObjectSpace(a29.CFrame:PointToObjectSpace(a35))
    end

    local function axisInGrip(a37)
        --[[
          name: axisInGrip
          line: 446
          upvalues:
            a30 (copy, index: 1)
        ]]
        return a30:VectorToObjectSpace(a37)
    end

    local v38 = a29:FindFirstChild("Muzzle", true) or a29:FindFirstChild("Tip", true)
    local v39 = nil
    local v40 = nil
    local v41 = nil

    if act == "gun" and barrel and 0.05 < barrel.Magnitude then
        v40 = a30:VectorToObjectSpace(barrel.Unit)
        v39 = a30:VectorToObjectSpace(Vector3.new(0, 1, 0))
    elseif act == "gun" and v38 and v38:IsA("Attachment") then
        local worldPosition = v38.WorldPosition
        local objectSpaceWorldPosition = a30:PointToObjectSpace(a29.CFrame:PointToObjectSpace(worldPosition))

        if 0.05 < objectSpaceWorldPosition.Magnitude then
            v40 = objectSpaceWorldPosition.Unit
            v39 = a30:VectorToObjectSpace(Vector3.new(0, 1, 0))
        end
    elseif kind == "Bow" then
        local v44 = {{a31.X, Vector3.new(1, 0, 0)}, {a31.Y, Vector3.new(0, 1, 0)}, {a31.Z, Vector3.new(0, 0, 1)}}

        table.sort(
            v44,
            function(left, right)
                --[[
                  line: 466
                ]]
                local v47 = left[1]
                return right[1] < v47
            end
        )

        local vector3 = v44[1][2]
        local v49 = (a30.Position - a32.Position):Dot(vector3)
        local absoluteValue = math.abs(v49)

        if v44[1][1] * 0.12 < absoluteValue then
            v41 = "stock"
            local vector32 = if 0 < v49 then -vector3 else vector3
            v40 = a30:VectorToObjectSpace(vector32)
            local v52 = vector3 ~= Vector3.new(0, 1, 0) and Vector3.new(0, 1, 0) or v44[2][2]
            v39 = a30:VectorToObjectSpace(v52)
        else
            v39 = a30:VectorToObjectSpace(vector3)
            v40 = a30:VectorToObjectSpace(v44[2][2])

            if v39.Y < -0.01 then
                v39 = -v39
            end

            if 0.01 < v40.Z then
                v40 = -v40
            end
        end
    elseif kind ~= "Sling" and kind ~= "Trap" then
        local tip = a29:FindFirstChild("Tip", true)

        if tip and tip:IsA("Attachment") then
            local worldPosition = tip.WorldPosition
            local objectSpaceWorldPosition = a30:PointToObjectSpace(a29.CFrame:PointToObjectSpace(worldPosition))

            if 0.1 < objectSpaceWorldPosition.Magnitude and 0.2 < objectSpaceWorldPosition.Unit.Y then
                v39 = objectSpaceWorldPosition.Unit
                v40 = Vector3.new(0, 0, -1)
            end
        end
    end

    if not v39 or not v40 then
        return CFrame.identity, v41
    end

    local unit = v39.Unit
    local v57 = v40 - unit * v40:Dot(unit)

    if v57.Magnitude < 0.05 then
        return CFrame.identity, v41
    end

    local unit2 = v57.Unit

    if act == "gun" or v41 == "stock" then
        unit2 = v40.Unit
        local v59 = unit - unit2 * unit:Dot(unit2)

        if v59.Magnitude < 0.05 then
            return CFrame.identity, v41
        end

        unit = v59.Unit
    end

    return CFrame.fromMatrix(Vector3.new(0, 0, 0), unit2:Cross(unit), unit, -unit2):Inverse(), v41
end

local function withStock(a61)
    --[[
      name: withStock
      line: 516
    ]]
    local stock = a61.stock
    if not stock then
        return a61
    end

    local values = table.clone(a61)

    for valueKey, v65 in stock do
        values[valueKey] = v65
    end

    values.stock = nil

    return values
end

local function hammerOf(a67, a68, a69: string?, a70: string?, a71: string?)
    --[[
      name: hammerOf
      line: 532
    ]]
    local part = a67:FindFirstChild(a69 or "Hammer", true)
    local v73 = a68:FindFirstChild(a70 or "HammerPivot")

    if part and part:IsA("BasePart") and v73 and v73:IsA("Attachment") then
        return {part = part, rest = a68.CFrame:ToObjectSpace(part.CFrame), pivot = a68.CFrame:PointToObjectSpace(v73.WorldPosition), axis = a68.CFrame:VectorToObjectSpace(v73.WorldAxis).Unit, fired = tonumber(part:GetAttribute(a71
            or "Fired"))
            or 35}
    end

    return nil
end

local function rodOf(a75, a76, a77)
    --[[
      name: rodOf
      line: 549
    ]]
    local ramrod = a75:FindFirstChild("Ramrod", true)

    if not ramrod or not ramrod:IsA("BasePart") or not a77 then
        return nil
    end

    ramrod.Size = Vector3.new(ramrod.Size.X, ramrod.Size.Y * 1.4, ramrod.Size.Z * 1.4)

    return {part = ramrod, rest = a76.CFrame:ToObjectSpace(ramrod.CFrame), len = ramrod.Size.X, fwd = a76.CFrame:VectorToObjectSpace(ramrod.CFrame.XVector).Unit, up = a76.CFrame:VectorToObjectSpace(ramrod.CFrame.YVector).Unit, muzzle = a76.CFrame:PointToObjectSpace(a77.WorldPosition)}
end

local function evalTrack(a80, a81)
    --[[
      name: evalTrack
      line: 568
    ]]
    if a81 <= a80[1][1] then
        return a80[1][2]
    end

    local v82, v83

    for index = 2, #a80 do
        v82 = a80[index - 1]
        v83 = a80[index]

        if a81 <= v83[1] then
            local v85 = v82[2] <= 1.5

            if v85 ~= (v83[2] <= 1.5) then
                return v82[2]
            end

            local v86 = (a81 - v82[1]) / math.max(v83[1] - v82[1], 1e-04)
            local v87 = v86 * v86 * (3 - (v86 * 2))

            return v82[2] + ((v83[2] - v82[2]) * v87)
        end
    end

    return a80[#a80][2]
end

local function mirrorX(a89)
    --[[
      name: mirrorX
      line: 588
    ]]
    local components, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101 = a89:GetComponents()
    return CFrame.new(-components, v91, v92, v93, -v94, -v95, -v96, v97, v98, -v99, v100, v101)
end

local function skinColor()
    --[[
      name: skinColor
      line: 595
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local instance = localPlayer.Character
    instance = instance and (instance:FindFirstChild("RightHand") or instance:FindFirstChild("Right Arm"))

    if not instance or not instance:IsA("BasePart") then
        return nil
    end

    local v104 = instance.Color
    local v105 = (0.299 * v104.R) + (0.587 * v104.G) + 0.114 * v104.B

    if v105 < 0.2 then
        local v106 = 0.2 - v105
        v104 = Color3.new(math.min(1, v104.R + v106), math.min(1, v104.G + v106), (math.min(1, v104.B + v106)))
    end

    return v104
end

local function prepare(id, kind, skin2)
    --[[
      name: prepare
      line: 612
      upvalues:
        v21 (copy, index: 1)
        v18 (copy, index: 2)
        weapons (ref,  index: 3)
        viewModels (ref,  index: 4)
        skinColor (copy, index: 5)
        Skins (copy, index: 6)
        v19 (copy, index: 7)
        canonical (copy, index: 8)
        v17 (copy, index: 9)
        BladeClips (copy, index: 10)
        ItemClips (copy, index: 11)
        hammerOf (copy, index: 12)
        rodOf (copy, index: 13)
    ]]
    local key = id .. "@" .. (skin2 or "")

    if const v112 = v21[key] then
        return v112
    end

    local cfg = v18[kind]
    local weapons2 = weapons
    local child = cfg and (viewModels and viewModels:FindFirstChild(id) or weapons2 and weapons2:FindFirstChild(id))

    if not cfg or not child or not child:IsA("Model") then
        return nil
    end

    local viewStrings
    local v117 = child:Clone()

    for _, descendant in v117:GetDescendants() do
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

    if const v120 = skinColor() then
        for _, descendant in v117:GetDescendants() do
            local skin = descendant:GetAttribute("Skin")

            if descendant:IsA("BasePart") and type(skin) == "number" then
                descendant.Color = Color3.new(math.min(1, v120.R * skin), math.min(1, v120.G * skin), (math.min(1, v120.B * skin)))
            end
        end
    end

    if skin2 then
        Skins.Apply(v117, skin2, true)
    end

    local v124 = nil
    local viewStringA = v117:FindFirstChild("ViewStringA")
    local viewStringB = v117:FindFirstChild("ViewStringB")

    if viewStringA then
        if viewStringB then
            if viewStringA:IsA("BasePart") then
                if viewStringB:IsA("BasePart") then
                    viewStringA.Parent = nil
                    viewStringB.Parent = nil
                    viewStrings = {viewStringA, viewStringB}
                else
                    viewStrings = v124
                end
            else
                viewStrings = v124
            end
        else
            viewStrings = v124
        end
    else
        viewStrings = v124
    end

    local v127 = v117.PrimaryPart or v117:FindFirstChild("Handle")

    if not v127 or not v127:IsA("BasePart") then
        v117:Destroy()
        return nil
    end

    local part
    local len
    local leftFist
    local drawP
    local pan2
    local blockP, blockR
    local drawR
    local brace3
    local v137
    local strip3
    v117.PrimaryPart = v127
    local v139 = v19[id]
    local rightGripAttachment = v127:FindFirstChild("RightGripAttachment", true)

    local function gripRelNow()
        --[[
          name: gripRelNow
          line: 671
          upvalues:
            rightGripAttachment (copy, index: 1)
            v127 (copy, index: 2)
        ]]
        if rightGripAttachment and rightGripAttachment:IsA("Attachment") then
            return (v127.CFrame:ToObjectSpace(rightGripAttachment.WorldCFrame))
        end

        return (CFrame.new())
    end

    local strip = v117:FindFirstChild("Strip", true)
    local v143 = if strip then strip.Parent else nil

    if strip then
        strip.Parent = nil
    end

    part = nil

    for _, child2 in v117:GetChildren() do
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

    local boundingBox, v147 = v117:GetBoundingBox()

    if strip then
        strip.Parent = v143
    end

    if part then
        part.Parent = v117
    end

    local act = cfg.act
    local v149 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then v127.CFrame:ToObjectSpace(rightGripAttachment.WorldCFrame) else CFrame.new()
    local v150 = v127.CFrame:ToObjectSpace(boundingBox)
    local norm, v152 = canonical(kind, act, v127, v149, v147, v150, (v139 and v139.barrel))

    if v152 == "stock" then
        local v153 = cfg

        if const stock = v153.stock then
            local values = table.clone(v153)

            for valueKey, v157 in stock do
                values[valueKey] = v157
            end

            values.stock = nil
            cfg = values
        else
            cfg = v153
        end
    end

    if v139 and (v139.pos or v139.use or v139.windup) then
        local values = table.clone(cfg)
        values.pos += (v139.pos or Vector3.new(0, 0, 0))
        values.use = v139.use or values.use
        values.windup = v139.windup or values.windup
    end

    local v159 = math.max(v147.X, v147.Y, v147.Z, 0.05)

    if v139 and v139.len then
        len = v139.len
    else
        len = cfg.len
    end

    v117:ScaleTo((math.clamp(len / v159, 0.005, 1)))

    if part then
        local offHandGrip = part:FindFirstChild("OffHandGrip")
        local extra = {}

        for _, part2 in part:GetDescendants() do
            if part2:IsA("BasePart") then
                table.insert(extra, {part = part2, rel = part.CFrame:ToObjectSpace(part2.CFrame)})
            end
        end

        local v164 = {part = part, rel = if offHandGrip and offHandGrip:IsA("Attachment") then offHandGrip.CFrame:Inverse() else CFrame.identity}
        v164.extra = extra
        part.Parent = nil
        leftFist = v164
    else
        leftFist = nil
    end

    local v165 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then v127.CFrame:ToObjectSpace(rightGripAttachment.WorldCFrame) else CFrame.new()
    local v166 = if v139 and v139.rot then v139.rot else Vector3.new(0, 0, 0)
    local styleRot = CFrame.fromEulerAnglesYXZ(cfg.rot.X * 0.017453292519943295, cfg.rot.Y * 0.017453292519943295, cfg.rot.Z * 0.017453292519943295) * CFrame.fromEulerAnglesYXZ(v166.X * 0.017453292519943295, v166.Y * 0.017453292519943295, v166.Z * 0.017453292519943295)
    local style = styleRot * norm
    local tip = v127:FindFirstChild("Tip", true)
    local rightGripAttachment2 = v127:FindFirstChild("RightGripAttachment", true)
    local v171 = if tip and tip:IsA("Attachment") and rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then (tip.WorldPosition - rightGripAttachment2.WorldPosition).Magnitude else cfg.len * 0.8
    local boundingBox2, v173 = v117:GetBoundingBox()
    local v174 = style * v165:Inverse() * v127.CFrame:ToObjectSpace(boundingBox2)
    local v175 = 0

    for _, v177 in {-0.5, 0.5} do
        for _, v179 in {-0.5, 0.5} do
            for _, v181 in {-0.5, 0.5} do
                v175 = math.max(v175, -v174:PointToWorldSpace((Vector3.new(v177 * v173.X, v179 * v173.Y, v181 * v173.Z))).Z)
            end
        end
    end

    local v182 = norm * v165:Inverse() * v127.CFrame:ToObjectSpace(boundingBox2)
    local corners = {}

    for _, v185 in {-0.5, 0.5} do
        for _, v187 in {-0.5, 0.5} do
            for _, v189 in {-0.5, 0.5} do
                table.insert(corners, v182:PointToWorldSpace((Vector3.new(v185 * v173.X, v187 * v173.Y, v189 * v173.Z))))
            end
        end
    end

    local v190 = v127:FindFirstChild("Muzzle", true)
    local v191 = nil

    if v139 then
        if v139.pan then
            local viewPan = Instance.new("Attachment")
            viewPan.Name = "ViewPan"
            local pan = v139.pan
            local len2 = if v139.len then v139.len else cfg.len
            viewPan.Position = pan * (len2 / v159)
            viewPan.Parent = v127
            pan2 = viewPan
        else
            pan2 = v191
        end
    else
        pan2 = v191
    end

    if v139 and v139.muzzle then
        local viewMuzzle = Instance.new("Attachment")
        viewMuzzle.Name = "ViewMuzzle"
        local muzzle = v139.muzzle
        local len3 = if v139.len then v139.len else cfg.len
        viewMuzzle.Position = muzzle * (len3 / v159)
        viewMuzzle.Parent = v127
        v190 = viewMuzzle
    end

    local v198 = -(v17.hand.Z + cfg.pos.Z)

    local function asOffsets(a200)
        --[[
          name: asOffsets
          line: 777
          upvalues:
            BladeClips (copy, index: 1)
            styleRot (copy, index: 2)
            v17 (copy, index: 3)
            cfg (ref,  index: 4)
        ]]
        if type(a200) ~= "table" then
            return nil, nil
        end

        local v201 = BladeClips.Frame(a200.pos, a200.tip, a200.edge)
        local x, y, z = (v201.Rotation * styleRot:Inverse()):ToEulerAnglesYXZ()

        return v201.Position - (v17.hand + cfg.pos), (Vector3.new(x, y, z))
    end

    blockP, blockR = asOffsets(cfg.blockFrame)
    drawP, drawR = asOffsets(cfg.drawFrame)
    local v205 = 0
    brace3 = v205

    for _, v207 in corners do
        brace3 = math.max(brace3, v207.Z)
    end

    local v208 = {model = v117, gripInv = v165:Inverse(), pivotRel = v127.CFrame:ToObjectSpace(v117:GetPivot()), kind = kind, cfg = cfg, id = id, key = key, style = style, styleRot = styleRot, norm = norm, bladeLen = v171, blockP = blockP, blockR = blockR, drawP = drawP, drawR = drawR, brace = brace3}
    local clips = BladeClips.SETS[kind] or ItemClips.For(id, kind)
    v208.clips = clips
    local item = ItemClips.ITEMS[id]
    v208.drawFrom = item and item.drawFrom or BladeClips.DRAW[kind] or ItemClips.DRAW[kind]
    v208.corners = corners

    if v190 and v190:IsA("Attachment") then
        v137 = v190
    else
        v137 = if tip and tip:IsA("Attachment") then tip else nil
    end

    v208.muzzle = v137
    v208.tipAtt = if tip and tip:IsA("Attachment") then tip else nil
    v208.gripAtt = if rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then rightGripAttachment2 else nil
    v208.pan = pan2
    v208.hammer = hammerOf(v117, v127)
    v208.frizzen = hammerOf(v117, v127, "Frizzen", "FrizzenPivot", "Open")
    local v211 = if v190 and v190:IsA("Attachment") then v190 else nil
    v208.rod = rodOf(v117, v127, v211)
    local v212 = if id == "longbow" then v117:FindFirstChild("Neon", true) else nil
    v208.inlay = v212 and v212:IsA("BasePart") and {part = v212, rest = v212.Color} or nil
    local strip2 = v117:FindFirstChild("Strip", true)

    if strip2 and strip2:IsA("BasePart") then
        strip2.Transparency = 0
        strip3 = {part = strip2, size = strip2.Size, rest = v127.CFrame:ToObjectSpace(strip2.CFrame)}
    else
        strip3 = nil
    end

    v208.strip = strip3
    local stone = v117:FindFirstChild("Stone", true)
    v208.stone = if stone and stone:IsA("BasePart") then stone else nil

    local function pt(a216)
        --[[
          name: pt
          line: 840
          upvalues:
            v127 (copy, index: 1)
            norm (copy, index: 2)
            v165 (copy, index: 3)
        ]]
        local v217 = v127:FindFirstChild(a216)

        if v217 and v217:IsA("Attachment") then
            return ((norm * v165:Inverse()):PointToWorldSpace(v217.Position))
        end

        return nil
    end

    local nockTop = v127:FindFirstChild("NockTop")
    local v219 = if nockTop and nockTop:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(nockTop.Position) else nil
    local nockBottom = v127:FindFirstChild("NockBottom")
    local v221 = if nockBottom and nockBottom:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(nockBottom.Position) else nil
    local brace = v127:FindFirstChild("Brace")
    local v223 = if brace and brace:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(brace.Position) else nil
    local nockPoint = v127:FindFirstChild("NockPoint")
    local v225 = if nockPoint and nockPoint:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(nockPoint.Position) else nil
    local rest = v127:FindFirstChild("Rest")
    local v227 = if rest and rest:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(rest.Position) else nil
    v208.bow = v219
        and v221
        and v223
        and v225
        and v227
        and {top = v219, bottom = v221, brace = v223, nock = v225, rest = v227}
        or nil

    local function pt2(a229)
        --[[
          name: pt
          line: 850
          upvalues:
            v127 (copy, index: 1)
            norm (copy, index: 2)
            v165 (copy, index: 3)
        ]]
        local v230 = v127:FindFirstChild(a229)

        if v230 and v230:IsA("Attachment") then
            return ((norm * v165:Inverse()):PointToWorldSpace(v230.Position))
        end

        return nil
    end

    local stringLeft = v127:FindFirstChild("StringLeft")
    local v232 = if stringLeft and stringLeft:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(stringLeft.Position) else nil
    local stringRight = v127:FindFirstChild("StringRight")
    local v234 = if stringRight and stringRight:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(stringRight.Position) else nil
    local nut = v127:FindFirstChild("Nut")
    local v236 = if nut and nut:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(nut.Position) else nil
    local brace2 = v127:FindFirstChild("Brace")
    local v238 = if brace2 and brace2:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(brace2.Position) else nil
    v208.xbow = kind == "Crossbow"
        and v232
        and v234
        and v236
        and v238
        and {left = v232, right = v234, nut = v236, brace = v238}
        or nil
    v208.tipCanon = if tip and tip:IsA("Attachment") then (norm * v165:Inverse()):PointToWorldSpace(tip.Position) else nil
    v208.handle = v127
    v208.leftFist = leftFist
    v208.viewStrings = viewStrings
    v208.viewStringBase = if viewStrings then viewStrings[1].Size else nil
    v208.wallDist = v198 + v175 + v17.wallMargin
    v208.wallRot = math.min(v17.wallRotMax, math.deg((math.asin((math.clamp(v175 / math.max(cfg.len, 0.05), 0, 1))))) + 12) * 0.017453292519943295

    if leftFist then
        leftFist.part.Parent = v117
    end

    v117.Name = "TribesViewModel_" .. id
    v21[key] = v208

    return v208
end

local spring = Spring.new(Vector3.new(0, 0, 0), v17.poseHz, v17.poseDamp)
local spring2 = Spring.new(Vector3.new(0, 0, 0), v17.poseHz, v17.poseDamp)
local spring3 = Spring.new(0, v17.airHz, v17.airDamp)
local spring4 = Spring.new(0, v17.airHz, v17.airDamp)
local spring5 = Spring.new(0, v17.landHz, v17.landDamp)
local spring6 = Spring.new(Vector3.new(0, 0, 0), v17.swayHz, v17.swayDamp)
local spring7 = Spring.new(Vector3.new(0, 0, 0), v17.mvHz, v17.mvDamp)
local spring8 = Spring.new(Vector3.new(0, 0, 0), v17.mvHz, v17.mvDamp)
local spring9 = Spring.new(Vector3.new(0, 0, 0), v17.kickHz, v17.kickDamp)
local spring10 = Spring.new(Vector3.new(0, 0, 0), v17.kickHz, v17.kickDamp)
local spring11 = Spring.new(0, v17.equipHz, v17.equipDamp)
local v250 = {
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
    leftSeenOut = false
}
local spring12 = Spring.new(Vector3.new(0, 0, 0), v17.retHz, v17.retDamp)
local spring13 = Spring.new(0, 16, 0.45)
local spring14 = Spring.new(0, 14, 0.4)
local spring15 = Spring.new(Vector3.new(0, 0, 0), v17.retHz, v17.retDamp)

local function resetState()
    --[[
      name: resetState
      line: 980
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
        v250 (copy, index: 14)
        BladeSmear (copy, index: 15)
        ViewFx (copy, index: 16)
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
    v250.action = nil
    v250.clip = nil
    v250.lastFrame = nil
    v250.frame = nil
    v250.spark = false
    v250.rawVel = nil
    v250.leftLast = nil
    v250.leftFromVel = nil
    v250.leftVel = nil
    v250.leftFrame = nil
    v250.leftOut = false
    v250.leftVanishAt = nil
    v250.leftCatchT = -10
    v250.leftOutAt = -10
    v250.leftSeenOut = false
    v250.lastLungeT = nil
    v250.lastLungeName = nil
    v250.refreshGlintAt = nil
    v250.refreshFF = nil
    v250.clipName = nil
    v250.pendingDraw = nil
    v250.vanishAt = nil
    v250.drawHold = 0
    v250.drawHalf = false
    v250.drawFull = false
    v250.nocked = true
    v250.nockT0 = -10
    v250.shotN = 0
    v250.looseAt = nil
    v250.windHold = 0
    v250.windK = 0
    v250.windFull = false
    v250.windHalf = false
    v250.throwN = 0
    v250.bite = 0
    v250.stringV = 0
    v250.stringT0 = -10
    v250.stripV = 0.25
    v250.useOutUntil = nil
    v250.spinA = 0
    v250.spinT0 = -10
    table.clear(v250.fxQueue)
    BladeSmear.Hide()
    ViewFx.Hide()
    v250.embers = false
    v250.fuse = 0
    v250.block = false
    v250.parry = false
    v250.charge = false
    v250.draw = false
    v250.wind = false
    v250.use = false
    v250.reload = false
    v250.dropAt = nil
    v250.hiddenUntil = 0
    v250.lastYaw = nil
    v250.lastPitch = nil
    v250.lastRootY = nil
    v250.vy = 0
    v250.minVy = 0
    v250.grounded = true
end

local function startAction(action, a258, a259)
    --[[
      name: startAction
      line: 1018
      upvalues:
        v20 (copy, index: 1)
        v250 (copy, index: 2)
    ]]
    local v260 = v20[action]
    if not v260 then
        return
    end

    v250.action = action
    v250.actT0 = v250.now
    v250.actDur = a258 or v260.dur
    v250.actMirror = a259 or 1
end

local function rise()
    --[[
      name: rise
      line: 1029
      upvalues:
        spring11 (copy, index: 1)
    ]]
    spring11.value = -1
    spring11.velocity = 0
    spring11.target = 0
end

local function startClip(clipName, a264: number?, a265, a266)
    --[[
      name: startClip
      line: 1035
      upvalues:
        v250 (copy, index: 1)
        spring12 (copy, index: 2)
        spring15 (copy, index: 3)
    ]]
    local clip = if const v267 = if v250.shown then v250.shown.clips else nil then v267[clipName] else nil

    if not clip then
        return false
    end

    v250.clip = clip
    v250.clipName = clipName
    v250.clipFx = 1
    v250.clipFrom = a265 or v250.lastFrame or v250.restFrame
    v250.clipFromVel = if a265 then nil else v250.rawVel
    v250.leftFrom = a265 or v250.leftLast or v250.restFrame
    v250.leftFromVel = if a265 then nil else v250.leftVel
    local lastFrameT = v250.lastFrameT
    v250.clipT0 = if not a265 and v250.lastFrame and 0 <= v250.now - lastFrameT and v250.now - lastFrameT < 0.1 then lastFrameT else v250.now
    v250.clipScale = a266
        or (if a264 and 0 < a264 and 0 < clip.contact then math.clamp(a264 / clip.contact, 0.6, 1.8) else 1)
    spring12:Snap(Vector3.new(0, 0, 0))
    spring15:Snap(Vector3.new(0, 0, 0))

    return true
end

local function hasClip(clipKey)
    --[[
      name: hasClip
      line: 1060
      upvalues:
        v250 (copy, index: 1)
    ]]
    local shown = v250.shown
    return shown ~= nil and shown.clips ~= nil and (shown.clips[clipKey] ~= nil)
end

local function clipTime(a274)
    --[[
      name: clipTime
      line: 1066
      upvalues:
        v250 (copy, index: 1)
    ]]
    return a274 - v250.clipT0
end

local function smooth(a276: number)
    --[[
      name: smooth
      line: 1073
    ]]
    local clampedValue = math.clamp(a276, 0, 1)
    return clampedValue * clampedValue * (3 - (clampedValue * 2))
end

local function onEvent(a279, options)
    --[[
      name: onEvent
      line: 1078
      upvalues:
        v250 (copy, index: 1)
        BladeClips (copy, index: 2)
        ItemClips (copy, index: 3)
        startClip (copy, index: 4)
        v20 (copy, index: 5)
        spring9 (copy, index: 6)
        spring10 (copy, index: 7)
        spring13 (copy, index: 8)
        spring14 (copy, index: 9)
        v17 (copy, index: 10)
    ]]
    local v281 = options or {}
    local shown = v250.shown
    local v283 = if shown then shown.kind else nil

    if a279 == "Swing" then
        local v284
        local number = tonumber(v281.step) or 1
        local finisher = v281.finisher == true

        if v283 == "Sword" then
            v284 = BladeClips.Pick(v283, number, finisher)
        elseif v283 == "Dagger" then
            v284 = BladeClips.Pick(v283, number, finisher)
        elseif v283 then
            local pick = ItemClips.Pick
            local v288 = v281.oneHanded == true or v250.leftOut
            v284 = pick(v283, number, finisher, v288)
        else
            v284 = nil
        end

        if v283 == "Shield" and v284 == "bash" then
            v250.shotN += 1

            if v250.shotN % 2 == 0 then
                local shown2 = v250.shown

                if shown2 ~= nil and shown2.clips ~= nil and shown2.clips.bash2 ~= nil then
                    v284 = "bash2"
                end
            end
        end

        if v284 and startClip(v284, (tonumber(v281.hitDelay))) then
            return
        end

        if v283 == "Shield" then
            local stab = v20.stab
            if not stab then
                return
            end

            v250.action = "stab"
            v250.actT0 = v250.now
            v250.actDur = stab.dur
            v250.actMirror = 1

            return
        end

        if v283 == "Axe" then
            local chop = v20.chop
            if not chop then
                return
            end

            v250.action = "chop"
            v250.actT0 = v250.now
            v250.actDur = chop.dur
            v250.actMirror = 1

            return
        end

        if v283 == "Club" then
            local smash = v20.smash
            if not smash then
                return
            end

            v250.action = "smash"
            v250.actT0 = v250.now
            v250.actDur = smash.dur
            v250.actMirror = 1

            return
        end

        if v283 == "Spear" then
            local thrust = v20.thrust
            if not thrust then
                return
            end

            v250.action = "thrust"
            v250.actT0 = v250.now
            v250.actDur = thrust.dur
            v250.actMirror = 1
        end
    elseif a279 == "Parry" then
        local parry = v250.parry
        v250.parry = v281.on == true

        if v250.parry and not parry then
            startClip("parry_in")
            return
        end

        if parry and not v250.parry then
            startClip("parry_out")
        end
    elseif a279 == "Parried" then
        v250.parry = false

        if not startClip("parry_hit") then
            spring9:Impulse(Vector3.new(0.029999999329447746, -0.03999999910593033, 0.07999999821186066))
        end
    else
        if a279 == "Hurl" then
            local v295 = if shown and shown.clips then shown.clips.throw else nil

            if v295 and startClip("throw") then
                v250.leftVanishAt = v250.now + ((v295.vanishLeft or 0.06) * v250.clipScale)
                return
            end

            v250.leftOut, v250.leftOutAt = true, v250.now

            return
        end

        if a279 == "Catch" then
            if v250.leftOut or v250.leftVanishAt then
                v250.leftOut = false
                v250.leftVanishAt = nil
                v250.leftSeenOut = false
                v250.leftCatchT = v250.now
            end
        elseif a279 == "Block" then
            local block = v250.block
            v250.block = v281.on == true

            if v250.block and not block then
                startClip("block_in")
                return
            end

            if block and not v250.block then
                startClip("block_out")
            end
        else
            if a279 == "Charge" then
                v250.charge = v281.on == true
                v250.chargeT0, v250.chargeTime = v250.now, tonumber(v281.time) or 0.6
                v250.chargeFull = false

                return
            end

            if a279 == "Heavy" then
                v250.charge = false

                if not startClip("heavy", (tonumber(v281.hitDelay))) then
                    local heavy = v20.heavy
                    if not heavy then
                        return
                    end

                    v250.action = "heavy"
                    v250.actT0 = v250.now
                    v250.actDur = heavy.dur
                    v250.actMirror = 1
                end
            elseif a279 == "Lunge" then
                v250.charge = false
                local number = tonumber(v281.time) or 0.25
                local v299 = "lunge"
                local shown3 = v250.shown

                if shown3 ~= nil and shown3.clips ~= nil and shown3.clips.lunge_b ~= nil then
                    local v301 = v250.now - v250.clipT0
                    local v302 = not v250.lastLungeT and math.huge or v250.now - v250.lastLungeT

                    if v250.clipName == "sweep_r" and v301 < 0.45
                        or ((v250.clipName == "lunge" or v250.clipName == "lunge_c")
                            and 0.22 < v301
                            and v301 < 0.34)
                    then
                        v299 = "lunge_b"
                    elseif 0 <= v302 and v302 < 1.5 and v250.lastLungeName == "lunge" then
                        local shown4 = v250.shown

                        if shown4 ~= nil and shown4.clips ~= nil and shown4.clips.lunge_c ~= nil then
                            v299 = "lunge_c"
                        end
                    end
                end

                v250.lastLungeT = v250.now
                v250.lastLungeName = v299
                local lungeRef = v250.shown
                    and v250.shown.clips
                    and v250.shown.clips[v299]
                    and v250.shown.clips[v299].lungeRef
                    or 0.24

                if v250.refreshGlintAt or v250.refreshFF then
                    v250.refreshGlintAt = v250.now
                end

                v250.refreshFF = nil

                if not startClip(v299, nil, nil, (math.clamp(number / lungeRef, 0.6, 2))) then
                    local v305 = number + 0.3
                    local lunge = v20.lunge
                    if not lunge then
                        return
                    end

                    v250.action = "lunge"
                    v250.actT0 = v250.now
                    v250.actDur = v305 or lunge.dur
                    v250.actMirror = 1
                end
            else
                if a279 == "Refresh" then
                    local clip = v250.clip

                    if not clip
                        or not clip.refreshAt
                        or not v250.clipScale
                        or not ((v250.now - v250.clipT0) / v250.clipScale < clip.refreshAt)
                    then
                        v250.refreshGlintAt = v250.now
                        return
                    end

                    v250.refreshFF = clip.refreshAt
                    v250.refreshGlintAt = nil

                    return
                end

                if a279 == "Draw" then
                    v250.draw = v281.on == true
                    v250.drawT0, v250.drawTime = v250.now, math.max(0.1, (tonumber(v281.time) or 1))

                    if v250.draw then
                        local arrow

                        if type(v281.arrow) ~= "string" then
                            arrow = "Arrow"
                        else
                            arrow = v281.arrow
                        end

                        v250.arrowKind = arrow
                        v250.drawHalf = false
                        v250.drawFull = false
                        v250.drawHold = 0

                        if not v250.nocked then
                            v250.nocked, v250.nockT0 = true, v250.now
                        end

                        startClip("nock")
                    end
                elseif a279 == "Release" then
                    local kick
                    v250.draw = false
                    v250.nocked = false
                    v250.drawHold = v250.now + 0.16
                    local clampedValue = math.clamp((tonumber(v281.charge) or 1), 0.2, 1)

                    if not shown or not shown.cfg.kick then
                        kick = 1
                    else
                        kick = shown.cfg.kick
                    end

                    local v311 = clampedValue * kick

                    if not startClip("release") then
                        spring9:Impulse(Vector3.new(0, 0.20000000298023224, 1.2000000476837158) * v311)
                        spring10:Impulse((Vector3.new(120, 0, 0) * v311) * 0.017453292519943295)
                    end
                else
                    if a279 == "Fire" then
                        v250.boltIn = false
                        v250.stringV, v250.stringT0 = 1, v250.now
                        v250.hammerTarget = 1
                        spring13.velocity = 30
                        v250.frizzenTarget = 1
                        spring14.velocity = 22
                        local v312 = (v250.clipName == "draw" or v250.clipName == "redraw")
                            and v250.clip ~= nil
                            and v250.now - v250.clipT0 < (v250.clip.release * v250.clipScale) * 0.7
                        local kick
                        local v314 = false

                        if v312 then
                            table.insert(v250.fxQueue, "muzzle")
                        end

                        local v315 = v250
                        v315.shotN += 1

                        if not v312 and startClip("fire") then
                            local vector3 = ({Musket = Vector3.new(160, 80, 280), Blunderbuss = Vector3.new(220, 80, 260), Pistol = Vector3.new(340, 60, 220), Crossbow = Vector3.new(130, 50, 90)})[v283
                                or ""]
                                or Vector3.new(150, 60, 150)
                            local random = Random.new((v250.shotN * 7919) + 17)
                            spring10:Impulse(Vector3.new(random:NextNumber(-1, 1) * vector3.X, random:NextNumber(-1, 1) * vector3.Y, random:NextNumber(-1, 1) * vector3.Z) * 0.017453292519943295)

                            return
                        end

                        local v318 = (tonumber(v281.kick) or 2) / 3

                        if shown then
                            if shown.cfg.kick then
                                kick = shown.cfg.kick
                            else
                                v314 = true
                            end
                        else
                            v314 = true
                        end

                        if v314 then
                            kick = 1
                        end

                        local v319 = math.min(v318 * kick, 3.5)
                        spring9:Impulse(Vector3.new(0, 0.5, 3) * v319)
                        spring10:Impulse((Vector3.new(420, (math.random() - 0.5) * 40, (math.random() - 0.5) * 40) * v319) * 0.017453292519943295)

                        return
                    end

                    if a279 == "Reload" then
                        local reload
                        local reloadTime = math.max(0.2, (tonumber(v281.time) or 1.2))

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
                            v250.reload = true
                            v250.reloadT0 = v250.now
                            v250.reloadTime = reloadTime

                            return
                        end

                        local v322 = reload.span or reload.release
                        startClip("reload", nil, nil, (math.clamp(reloadTime / v322, 0.35, 2.5)))

                        return
                    end

                    if a279 == "ReloadEnd" then
                        v250.reload = false
                        return
                    end

                    if a279 ~= "Windup" then
                        if a279 == "Throw" then
                            v250.throwN += 1
                            local clipKey = shown
                                and shown.clips
                                and shown.clips.throw2
                                and v250.throwN % 2 == 0
                                and "throw2"
                                or "throw"
                            local v324 = if shown and shown.clips then shown.clips[clipKey] else nil

                            if v250.wind then
                                local vanish
                                local clampedValue = math.clamp((v250.now - v250.windT0) / v250.windTime, 0, 1)
                                local clampedValue2 = math.clamp((v250.now - v250.windT0) / 0.12, 0, 1)
                                local v328 = clampedValue2 * clampedValue2 * (3 - (clampedValue2 * 2)) * 0.75
                                local clampedValue3 = math.clamp(clampedValue, 0, 1)
                                v250.windK = v328 + ((clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))) * 0.25)
                                local now = v250.now

                                if v324 and v324.vanish then
                                    vanish = v324.vanish
                                else
                                    vanish = 0.07
                                end

                                v250.windHold = (now + vanish) + 0.06
                            end

                            v250.wind = false

                            if v324 and startClip(clipKey) then
                                if v324.vanish then
                                    v250.vanishAt = v250.now + (v324.vanish * v250.clipScale)
                                    v250.hiddenUntil = v250.vanishAt + (ItemClips.HIDE[v283 or ""] or 0.45)

                                    return
                                end

                                if v324.loose then
                                    v250.looseAt = v250.now + (v324.loose * v250.clipScale)
                                end
                            else
                                if const throw = v20.throw then
                                    v250.action = "throw"
                                    v250.actT0 = v250.now
                                    v250.actDur = throw.dur
                                    v250.actMirror = 1
                                end

                                v250.hiddenUntil = v250.now + 0.5
                            end
                        elseif a279 ~= "Use" then
                            if a279 == "Place" then
                                local v332 = if shown and shown.clips then shown.clips.place else nil

                                if v332 and startClip("place") then
                                    v250.vanishAt = v250.now + (v332.vanish or 0.2)
                                    v250.hiddenUntil = v250.vanishAt + (ItemClips.HIDE[v283 or ""] or 0.5)

                                    return
                                elseif const place = v20.place then
                                    v250.action = "place"
                                    v250.actT0 = v250.now
                                    v250.actDur = place.dur
                                    v250.actMirror = 1
                                end

                                v250.hiddenUntil = v250.now + 0.6

                                return
                            end

                            if a279 == "Hurt" then
                                local v334

                                if v281.blocked and v250.block and shown then
                                    if shown.cfg.blockFrame then
                                        v250.spark = true
                                    else
                                        local shown5 = v250.shown

                                        if shown5 ~= nil
                                            and shown5.clips ~= nil
                                            and (shown5.clips.block_hit ~= nil)
                                        then
                                            startClip("block_hit")
                                            table.insert(v250.fxQueue, "rimspark")
                                        end
                                    end
                                end

                                local clampedValue = math.clamp((tonumber(v281.amount) or 10) / 40, 0.2, 1.2)

                                if v281.blocked then
                                    v334 = 0.5
                                else
                                    v334 = 1
                                end

                                local v337 = clampedValue * v334
                                spring10:Impulse(((Vector3.new((math.random() - 0.3) * 2, (math.random() - 0.5) * 2, (math.random() - 0.5) * 2.5) * v17.hurtRot) * v337) * 0.017453292519943295)
                                spring9:Impulse(Vector3.new(0, -v17.hurtPos, v17.hurtPos * 0.6) * v337)
                            end
                        else
                            local use = v250.use
                            v250.use = v281.on == true
                            v250.useT0, v250.useTime = v250.now, math.max(0.2, (tonumber(v281.time) or 1))

                            if v250.use and not use then
                                v250.bite = 0
                                startClip("use_in")

                                return
                            end

                            if not v250.use and use then
                                v250.useOutUntil = v250.now + 0.45

                                if not v281.done then
                                    startClip("use_out")
                                    return
                                end

                                if not startClip("use_done") then
                                    spring9:Impulse(Vector3.new(0, 0.5, 0))
                                end
                            elseif v281.done then
                                spring9:Impulse(Vector3.new(0, 0.5, 0))
                            end
                        end
                    else
                        v250.wind = v281.on == true
                        v250.windFull = false
                        v250.windHalf = false
                        v250.windHold = 0
                        v250.windT0, v250.windTime = v250.now, math.max(0.1, (tonumber(v281.time) or 0.5))

                        if v250.wind then
                            startClip("windup")
                        end
                    end
                end
            end
        end
    end
end

local function evalKeys(keys, a341)
    --[[
      name: evalKeys
      line: 1345
    ]]
    local keyKey = #keys

    if a341 <= keys[1][1] then
        return keys[1][2], keys[1][3]
    end

    local key, key2, v345, v346

    for keyKey2 = 1, keyKey - 1 do
        key = keys[keyKey2]
        key2 = keys[keyKey2 + 1]
        v345 = key[1]
        v346 = key2[1]

        if a341 <= v346 then
            local clampedValue = math.clamp((a341 - v345) / math.max(v346 - v345, 1e-04), 0, 1)
            local alpha = clampedValue * clampedValue * (3 - (clampedValue * 2))

            return key[2]:Lerp(key2[2], alpha), key[3]:Lerp(key2[3], alpha)
        end
    end

    return keys[keyKey][2], keys[keyKey][3]
end

local function wrap(a351)
    --[[
      name: wrap
      line: 1361
    ]]
    return ((a351 + math.pi) % math.tau) - math.pi
end

local function step(a353)
    --[[
      name: step
      line: 1367
      upvalues:
        v250 (copy, index: 1)
        v18 (copy, index: 2)
        v17 (copy, index: 3)
        prepare (copy, index: 4)
        spring12 (copy, index: 5)
        spring15 (copy, index: 6)
        ViewFx (copy, index: 7)
        spring13 (copy, index: 8)
        spring14 (copy, index: 9)
        spring11 (copy, index: 10)
        spring5 (copy, index: 11)
        spring6 (copy, index: 12)
        spring9 (copy, index: 13)
        spring10 (copy, index: 14)
        spring (copy, index: 15)
        spring2 (copy, index: 16)
        spring3 (copy, index: 17)
        spring4 (copy, index: 18)
        spring7 (copy, index: 19)
        spring8 (copy, index: 20)
        v20 (copy, index: 21)
        evalKeys (copy, index: 22)
        startClip (copy, index: 23)
        BladeClips (copy, index: 24)
        evalTrack (copy, index: 25)
    ]]
    local wantId
    local lastFrame2
    local clampedValue = math.clamp(a353.dt, 0.004166666666666667, 0.1)
    local now = a353.now
    v250.now = now

    if not a353.visible or not a353.id or not a353.kind or not v18[a353.kind] then
        wantId = nil
    else
        wantId = a353.id .. "@" .. (a353.skin or "")
    end

    if wantId ~= v250.wantId then
        v250.wantId = wantId

        if v250.shown and v250.shown.key ~= wantId and not v250.dropAt then
            v250.dropAt = now
        end
    end

    if v250.dropAt and v250.shown and v250.shown.key == v250.wantId then
        v250.dropAt = nil
    end

    do
        local v358 = if v250.shown then v250.shown.key else nil

        do
            local v359, v360 = false, false

            if v358 ~= v250.wantId then
                if v250.shown == nil then
                    v359 = true
                elseif v250.dropAt ~= nil then
                    local v361 = now - v250.dropAt

                    if v17.dropTime <= v361 then
                        v359 = true
                    end
                end
            end

            if v359 then
                do
                    local shown
                    v250.dropAt = nil

                    if v250.wantId then
                        shown = prepare(a353.id, a353.kind, a353.skin)
                    else
                        shown = nil
                    end

                    v250.shown = shown
                    v250.action = nil
                    v250.clip = nil
                    v250.lastFrame = nil
                    v250.rawVel = nil
                    v250.clipName = nil
                    spring12:Snap(Vector3.new(0, 0, 0))
                    spring15:Snap(Vector3.new(0, 0, 0))
                    v250.block = false
                    v250.parry = false
                    v250.charge = false
                    v250.draw = false
                    v250.wind = false
                    v250.use = false
                    v250.reload = false
                    v250.hiddenUntil = 0
                    v250.vanishAt = nil
                    v250.drawHold = 0
                    v250.windHold = 0
                    v250.looseAt = nil
                    v250.nocked = false
                    v250.nockT0 = -10
                    v250.stringV = 0
                    v250.stringT0 = -10
                    table.clear(v250.fxQueue)

                    if v250.embers then
                        v250.embers = false
                        ViewFx.Play("embers", CFrame.identity, {on = false})
                    end
                end

                if 0 < v250.fuse then
                    v250.fuse = 0
                    ViewFx.Play("fuse", CFrame.identity, {on = false})
                end

                v250.boltIn = true
                v250.boltT0 = -10
                v250.hammerTarget = 0.5
                spring13:Snap(0.5)
                v250.frizzenTarget = 0
                spring14:Snap(0)

                if v250.shown then
                    if v250.shown.drawFrom then
                        if v250.shown.clips then
                            if v250.shown.clips.draw then
                                spring11:Snap(0)
                                v250.pendingDraw = "draw"
                            else
                                v360 = true
                            end
                        else
                            v360 = true
                        end
                    else
                        v360 = true
                    end
                end
            end

            if v360 then
                spring11.value = -1
                spring11.velocity = 0
                spring11.target = 0
            end
        end
    end

    local shown = v250.shown
    if not shown then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), nil
    end

    local cfg = shown.cfg

    if v250.lastRootY and 0 < clampedValue then
        local v365 = (a353.rootY - v250.lastRootY) / clampedValue

        if 150 < math.abs(v365) then
            v365 = 0
        end

        do
            local v366 = v250
            v366.vy += ((v365 - v250.vy) * (1 - math.exp(clampedValue * -14)))
        end
    end

    v250.lastRootY = a353.rootY

    if a353.grounded then
        if not v250.grounded then
            do
                local v367 = -v250.minVy

                if 6 < v367 then
                    spring5:Impulse(-math.min(v367 * v17.landK, v17.landMax))
                end
            end

            v250.minVy = 0
        end
    else
        v250.minVy = math.min(v250.minVy, v250.vy)
    end

    v250.grounded = a353.grounded
    local lookVector = a353.cam.LookVector
    local lastYaw = math.atan2(-lookVector.X, -lookVector.Z)
    local lastPitch = math.asin((math.clamp(lookVector.Y, -1, 1)))

    if v250.lastYaw then
        local v371 = ((lastYaw - v250.lastYaw) + math.pi) % math.tau - math.pi
        local v372 = lastPitch - v250.lastPitch

        if math.abs(v371) < 1.2 and math.abs(v372) < 1.2 then
            spring6.value += (Vector3.new(-v372, -v371, -v371 * 0.5) * v17.swayK)
        end
    end

    v250.lastYaw = lastYaw
    v250.lastPitch = lastPitch
    local v373 = a353.aiming and cfg.aimPos ~= nil
    local v374 = v17.hand + cfg.pos
    local v375 = if a353.touch and not v373 then v17.touchHand else Vector3.new(0, 0, 0)
    local target = v374 + v375
    local target2 = Vector3.new(0, 0, 0)

    if v373 then
        target += cfg.aimPos
        target2 += (cfg.aimRot or Vector3.new(0, 0, 0)) * 0.017453292519943295
    end

    if v250.block and shown.blockP and shown.blockR then
        target += shown.blockP
        target2 += shown.blockR
    elseif v250.block and cfg.block then
        target += cfg.block[1] + Vector3.new(0, math.sin(now * 3) * 0.004, 0)
        target2 += cfg.block[2] * 0.017453292519943295 + Vector3.new(0, 0, (math.sin(now * 2.3) * 0.5) * 0.017453292519943295)
    end

    local v378 = 0
    local v379 = 0

    if v250.charge and cfg.charge then
        local clampedValue2 = math.clamp((now - v250.chargeT0) / v250.chargeTime, 0, 1)
        local clampedValue3 = math.clamp(clampedValue2, 0, 1)
        local v382 = (clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))) * 0.15 + 0.85

        if cfg.chargeIn then
            local v383 = math.clamp((now - v250.chargeT0) / cfg.chargeIn, 0, 1) - 1
            v382 *= (((v383 * 3.6) * v383) * v383) + 1 + ((v383 * 2.6) * v383)
        end

        target += cfg.charge[1] * v382
        target2 += (cfg.charge[2] * 0.017453292519943295) * v382
        v378 += (clampedValue2 * 0.0028) + 0.0012

        if 1 <= clampedValue2 and not v250.chargeFull then
            v250.chargeFull = true
            spring9:Impulse(Vector3.new(0, 1.5, 1.2000000476837158))
            table.insert(v250.fxQueue, "headglint")
        end
    end

    do
        local v384 = now - (v250.drawHold - 0.16)
        local v385 = not v250.draw and 0 < v250.drawHold and v384 < 0.36

        if (v250.draw or v385) and (cfg.draw or shown.drawP) then
            local v386

            do
                local v387 = not v250.draw and 1 or math.clamp((now - v250.drawT0) / v250.drawTime, 0, 1)

                if v250.draw then
                    local clampedValue4 = math.clamp((now - v250.drawT0) / 0.14, 0, 1)
                    local v389 = clampedValue4 * clampedValue4 * (3 - (clampedValue4 * 2)) * 0.7
                    local clampedValue5 = math.clamp(v387, 0, 1)
                    v386 = v389 + (clampedValue5 * clampedValue5 * (3 - (clampedValue5 * 2))) * 0.3
                else
                    local clampedValue6 = math.clamp((v384 - 0.16) / 0.2, 0, 1)
                    v386 = 1 - clampedValue6 * clampedValue6 * (3 - (clampedValue6 * 2))
                end

                if shown.drawP and shown.drawR then
                    target += shown.drawP * v386
                    target2 += shown.drawR * v386
                elseif cfg.draw then
                    target += cfg.draw[1] * v386
                    target2 += (cfg.draw[2] * 0.017453292519943295) * v386
                end

                if v250.draw then
                    if 1 <= v387 then
                        v379 = math.clamp((now - v250.drawT0 - v250.drawTime) / 0.5, 0.3, 1) * 7e-04
                    end

                    do
                        local v392 = shown.kind == "Bow" and cfg.stock == nil

                        if v392 and 0.5 <= v387 and not v250.drawHalf then
                            v250.drawHalf = true
                            spring9:Impulse(Vector3.new(0, -1.100000023841858, 0.8999999761581421))
                            spring10:Impulse(Vector3.new(-3.4906585216522217, 0, 0))
                            table.insert(v250.fxQueue, "sfx:Gun_Cock")
                        end
                    end

                    if 1 <= v387 and not v250.drawFull then
                        v250.drawFull = true
                        spring9:Impulse(Vector3.new(0, -0.800000011920929, 0.6000000238418579))
                        spring10:Impulse(Vector3.new(-2.268928050994873, 0, 0))
                        table.insert(v250.fxQueue, "fullglint")
                    end
                end
            end
        end
    end

    if v250.wind and cfg.windup then
        local clampedValue7 = math.clamp((now - v250.windT0) / v250.windTime, 0, 1)

        do
            local clampedValue8 = math.clamp((now - v250.windT0) / 0.12, 0, 1)
            local v395 = clampedValue8 * clampedValue8 * (3 - (clampedValue8 * 2)) * 0.75
            local clampedValue9 = math.clamp(clampedValue7, 0, 1)
            local v397 = v395 + (clampedValue9 * clampedValue9 * (3 - (clampedValue9 * 2))) * 0.25
            target += cfg.windup[1] * v397
            target2 += (cfg.windup[2] * 0.017453292519943295) * v397
        end

        v378 += (clampedValue7 * 0.003) + 0.001

        if shown.id == "harpoon" and 0.5 <= clampedValue7 and not v250.windHalf then
            v250.windHalf = true
            spring9:Impulse(Vector3.new(0, -0.5, 0.4000000059604645))
            table.insert(v250.fxQueue, "glint")
            table.insert(v250.fxQueue, "sfx:Crossbow_Crank")
        end

        if 1 <= clampedValue7 and not v250.windFull then
            v250.windFull = true
            spring9:Impulse(Vector3.new(0, -1.600000023841858, 1.2000000476837158))
            spring10:Impulse(Vector3.new(-2.7925267219543457, 0, 0))
            table.insert(v250.fxQueue, "glint")
            table.insert(v250.fxQueue, ((shown.id ~= "harpoon"
                and (shown.kind ~= "Bomb" and "sfx:Knife_Ready" or "sfx:Equip_Item"))
                or "sfx:Crossbow_Ready"))
        end
    elseif now < v250.windHold and cfg.windup then
        target += cfg.windup[1] * v250.windK
        target2 += cfg.windup[2] * 0.017453292519943295 * v250.windK
    end

    local v398 = 0

    if v250.use and cfg.use then
        target += cfg.use[1]
        target2 += cfg.use[2] * 0.017453292519943295

        if 0.15 < now - v250.useT0 and (not shown.clips or not shown.clips.use_loop) then
            v398 = 1
        end

        local v399 = now - v250.useT0

        if v250.useTime + 0.3 < v399 then
            v250.use = false
        end
    end

    local v400 = 0

    if v250.reload then
        local v401 = (now - v250.reloadT0) / v250.reloadTime

        if not (1.15 <= v401) then
            do
                local clampedValue10 = math.clamp(v401 / 0.2, 0, 1)
                local v403 = clampedValue10 * clampedValue10 * (3 - (clampedValue10 * 2))
                local clampedValue11 = math.clamp((v401 - 0.78) / 0.22, 0, 1)
                local v405 = v403 * (1 - (clampedValue11 * clampedValue11 * (3 - (clampedValue11 * 2))))
                target += Vector3.new(-0.03999999910593033, -0.10000000149011612, 0.019999999552965164) * v405
                target2 += Vector3.new(0.48869219422340393, 0.41887903213500977, 0.593411922454834) * v405
            end

            if 0.25 < v401 and v401 < 0.75 then
                v400 = 1
            end
        else
            v250.reload = false
        end
    end

    if a353.sliding then
        target += v17.slidePos
        target2 += v17.slideRot * 0.017453292519943295
    end

    do
        local wall = a353.wall

        if wall and wall < shown.wallDist then
            local clampedValue12 = math.clamp((shown.wallDist - wall) / math.max(shown.wallDist - v17.wallMin, 0.1), 0, 1)
            target += v17.wallPos * clampedValue12
            target2 += Vector3.new(shown.wallRot * clampedValue12, 0, 0)
        end
    end

    spring.frequency = v250.useOutUntil and now < v250.useOutUntil and 3.2 or v17.poseHz
    spring2.frequency = spring.frequency
    spring.target = target
    spring2.target = target2
    spring:Update(clampedValue)
    spring2:Update(clampedValue)

    do
        local target3 = math.clamp(-v250.vy * v17.airK, -v17.airMax, v17.airMax)
        local target4 = math.clamp(-v250.vy * v17.airTiltK, -v17.airTiltMax, v17.airTiltMax) * 0.017453292519943295

        if a353.grounded then
            target3 = 0
            target4 = 0
        end

        spring3.target = target3
        spring4.target = target4
        spring3:Update(clampedValue)
        spring4:Update(clampedValue)
        spring5:Update(clampedValue)
        spring6:Update(clampedValue)
    end

    do
        local clampedValue13 = 0
        local clampedValue14 = 0

        if const vel = a353.vel then
            local rightVector = a353.cam.RightVector
            local lookVector2 = a353.cam.LookVector

            do
                local vector3 = Vector3.new(rightVector.X, 0, rightVector.Z)
                local vector32 = Vector3.new(lookVector2.X, 0, lookVector2.Z)

                if 0.001 < vector3.Magnitude and 0.001 < vector32.Magnitude then
                    clampedValue13 = math.clamp(vel:Dot(vector3.Unit) / v17.mvRun, -v17.mvMax, v17.mvMax)
                    clampedValue14 = math.clamp(vel:Dot(vector32.Unit) / v17.mvRun, -v17.mvMax, v17.mvMax)
                end
            end
        end

        local v417 = not a353.aiming and 1 or v17.mvAimed

        do
            local v418 = v417 * v17.mvRun
            spring7.target = Vector3.new(-clampedValue13 * v17.mvX, 0, math.abs(clampedValue14) * v17.mvZ) * v418
            spring8.target = (Vector3.new(-clampedValue14 * v17.mvPitch, clampedValue13 * v17.mvYaw, -clampedValue13 * v17.mvRoll) * v418) * 0.017453292519943295
        end

        spring7:Update(clampedValue)
        spring8:Update(clampedValue)

        do
            local value = spring6.value
            local v420 = v17.swayMax * 0.017453292519943295

            if v420 < value.Magnitude then
                spring6.value = value.Unit * v420
            end
        end
    end

    spring9:Update(clampedValue)
    spring10:Update(clampedValue)
    spring11:Update(clampedValue)
    spring13.target = v250.hammerTarget
    spring13:Update(clampedValue)
    spring14.target = v250.frizzenTarget
    spring14:Update(clampedValue)
    local value = spring.value
    local value2 = spring2.value
    local v423 = (now * v17.idleHz) * 2 * math.pi
    local v424 = value + Vector3.new((math.sin(v423 * 0.5) * v17.idlePos) * 0.6, math.sin(v423) * v17.idlePos, 0)
    local v425 = value2 + Vector3.new(math.sin(v423 + 0.6) * v17.idleRot, 0, (math.sin(v423 * 0.5) * v17.idleRot) * 0.5) * 0.017453292519943295

    do
        local bobAmount = a353.bobAmount

        if 0 < bobAmount then
            local bobPhase = a353.bobPhase
            local v428 = math.abs((math.cos(bobPhase))) - 0.64
            v424 += Vector3.new((math.sin(bobPhase) * v17.bobX) * bobAmount, (-v428 * v17.bobY) * bobAmount, 0)
            v425 += Vector3.new((v428 * v17.bobPitch) * bobAmount, 0, (math.sin(bobPhase) * v17.bobRoll) * bobAmount) * 0.017453292519943295
        end
    end

    local v429 = v424 + Vector3.new(0, spring3.value + (spring5.value * v17.landDist), 0)
    local v430 = v425 + Vector3.new(spring4.value + (spring5.value * 0.12), 0, 0)
    local value3 = spring6.value
    local v432 = v430 + value3
    local v433 = v429 + Vector3.new(-value3.Y * v17.swayShift, value3.X * v17.swayShift, 0) + spring7.value
    local v434 = v432 + spring8.value
    local v435 = v433 + spring9.value
    local v436 = v434 + spring10.value

    if 0 < v378 then
        v435 += Vector3.new(math.sin(now * 84) * v378, math.sin((now * 71) + 1) * v378, 0)
    end

    if 0 < v379 then
        v435 += Vector3.new(math.sin(now * 33) * v379, math.sin((now * 27) + 1) * v379, 0)
    end

    if a353.sliding then
        do
            local slideShake = v17.slideShake
            v435 += Vector3.new(math.sin(now * 53) * slideShake, math.sin((now * 71) + 2) * slideShake, 0)
        end

        v436 += Vector3.new(0, 0, (math.sin(now * 39) * 1.6) * 0.017453292519943295)
    end

    if 0 < v400 then
        v436 += Vector3.new(math.sin(now * 42) * 5, 0, math.sin((now * 33) + 1) * 7) * 0.017453292519943295
        v435 += Vector3.new(0, math.abs((math.sin(now * 21))) * 0.012, 0)
    end

    if 0 < v398 then
        local absoluteValue = math.abs((math.sin((now - v250.useT0) * 9)))
        v435 += Vector3.new(0, absoluteValue * 0.022, -absoluteValue * 0.012)
        v436 += Vector3.new(absoluteValue * 9, 0, 0) * 0.017453292519943295
    end

    do
        local v439, v440

        do
            local v441, v442 = false, false

            if v250.action then
                local v443 = v20[v250.action]
                local v444 = (now - v250.actT0) / v250.actDur

                if v443 then
                    if not (1 <= v444) then
                        v439, v440 = evalKeys(v443.keys, v444)

                        if v443.mirror and v250.actMirror < 0 then
                            v439 = Vector3.new(-v439.X, v439.Y, v439.Z)
                            v440 = Vector3.new(v440.X, -v440.Y, -v440.Z)
                        end

                        v442 = true
                    else
                        v441 = true
                    end
                else
                    v441 = true
                end
            end

            if v441 then
                v250.action = nil
            end

            if v442 then
                v435 += v439
                v436 += v440 * 0.017453292519943295
            end
        end
    end

    local value4 = spring11.value
    local v446 = v435 + Vector3.new(0, value4 * v17.equipDrop, 0)
    local v447 = v436 + Vector3.new((-value4 * v17.equipTilt) * 0.017453292519943295, 0, 0)

    if v250.dropAt then
        local clampedValue15 = math.clamp((now - v250.dropAt) / v17.dropTime, 0, 1)
        local v449 = clampedValue15 * clampedValue15
        v446 += Vector3.new(0, -v17.equipDrop * v449, 0)
        v447 += Vector3.new((-v17.equipTilt * 0.017453292519943295) * v449, 0, 0)
    end

    if 0 < v250.hiddenUntil and v250.hiddenUntil <= now then
        v250.hiddenUntil = 0
        v250.vanishAt = nil

        if v250.action == "throw" or v250.action == "place" then
            v250.action = nil
        end

        if not shown.drawFrom or not shown.clips or not shown.clips.redraw and not shown.clips.draw then
            spring11.value = -1
            spring11.velocity = 0
            spring11.target = 0
        else
            v250.clip = nil
            v250.clipName = nil
            v250.pendingDraw = shown.clips.redraw and "redraw" or "draw"
        end
    end

    v250.frame = nil
    v250.wallPush = 0
    local value5 = spring.value
    local value6 = spring2.value
    local layerPos = v446 - value5
    local layerRot = v447 - value6
    v250.layerPos, v250.layerRot = layerPos, layerRot
    local restFrame = CFrame.new(value5) * CFrame.fromEulerAnglesYXZ(value6.X, value6.Y, value6.Z) * shown.styleRot
    v250.restFrame = restFrame

    if v250.pendingDraw then
        local pendingDraw = v250.pendingDraw
        v250.pendingDraw = nil

        if shown.drawFrom then
            startClip(pendingDraw, nil, BladeClips.StartFrame(shown.drawFrom, restFrame))
            v250.clipFromVel = {pos = Vector3.new(0, 3.5, 0), tip = Vector3.new(0, 0, 0), edge = Vector3.new(0, 0, 0)}
        end
    end

    if v250.refreshFF then
        if not v250.clip or not ((now - v250.clipT0) / v250.clipScale < v250.refreshFF) then
            v250.refreshFF = nil
            v250.refreshGlintAt = now + 0.05
        else
            local v456 = v250
            v456.clipT0 -= (4 * clampedValue)
        end
    end

    if v250.refreshGlintAt and v250.refreshGlintAt <= now then
        v250.refreshGlintAt = nil
        table.insert(v250.fxQueue, "headglint")
        spring9:Impulse(Vector3.new(0, 0.6000000238418579, 0))
    end

    do
        local clip = v250.clip
        v250.rodV = 0

        if clip then
            local v458 = now - v250.clipT0

            if clip.rod then
                v250.rodV = evalTrack(clip.rod, v458 / v250.clipScale)
            end

            if clip.string then
                v250.stringV = evalTrack(clip.string, v458 / v250.clipScale)
            end

            if clip.strip then
                v250.stripV = evalTrack(clip.strip, v458 / v250.clipScale)
            end

            do
                if const fx = clip.fx then
                    while v250.clipFx <= #fx and fx[v250.clipFx][1] * v250.clipScale <= v458 do
                        do
                            local v460 = fx[v250.clipFx]
                            local v461 = v460[2]

                            if v461 == "bolt" then
                                v250.boltIn = true
                                v250.boltT0 = now
                            elseif v461 == "half" then
                                v250.hammerTarget = 0.5
                            elseif v461 == "prime" then
                                v250.frizzenTarget = 0
                            elseif v461 == "nock" then
                                v250.nocked = true
                                v250.nockT0 = now
                            elseif v461 == "click" then
                                v250.hammerTarget = 0
                            end

                            table.insert(v250.fxQueue, v461)

                            if type(v460[3]) == "string" then
                                local v462

                                do
                                    local fxQueue = v250.fxQueue
                                    local v464 = v460[3]

                                    if type(v460[4]) == "number" then
                                        v462 = "@" .. v460[4]
                                    else
                                        v462 = ""
                                    end

                                    table.insert(fxQueue, "sfx:" .. v464 .. v462)
                                end
                            end
                        end

                        do
                            local v465 = v250
                            v465.clipFx += 1
                        end
                    end
                end
            end

            do
                local v466 = BladeClips.Eval(clip, v250.clipFrom, v458, v250.clipScale, restFrame, v250.clipFromVel)
                local v467 = clip.release * v250.clipScale <= v458

                if v467
                    and not v250.dropAt
                    and v250.use
                    and (v250.clipName == "use_in" or v250.clipName == "use_loop")
                    and startClip("use_loop", nil, v466)
                then
                    lastFrame2 = v466
                elseif v467
                    and not v250.dropAt
                    and v250.parry
                    and (v250.clipName == "parry_in" or v250.clipName == "parry_hold")
                    and startClip("parry_hold", nil, v466)
                then
                    lastFrame2 = v466
                elseif v467 or v250.dropAt then
                    spring12:Snap(v466.Position - restFrame.Position)
                    spring12.target = Vector3.new(0, 0, 0)

                    do
                        local v468, v469 = (v466.Rotation * restFrame.Rotation:Inverse()):ToAxisAngle()
                        spring15:Snap(v468 * v469)
                    end

                    spring15.target = Vector3.new(0, 0, 0)

                    if not v250.dropAt then
                        local v470 = BladeClips.Eval(clip, v250.clipFrom, math.max(0, v458 - 0.004166666666666667), v250.clipScale, restFrame, v250.clipFromVel)
                        spring12.velocity = (v466.Position - v470.Position) / 0.004166666666666667 + (clip.vel
                            or Vector3.new(0, 0, 0))
                        local v471, v472 = (v466.Rotation * v470.Rotation:Inverse()):ToAxisAngle()
                        spring15.velocity = v471 * math.min(v472 / 0.004166666666666667, 20)
                    end

                    v250.clip = nil
                    v250.clipName = nil
                    lastFrame2 = restFrame
                else
                    lastFrame2 = v466
                end
            end
        else
            lastFrame2 = restFrame
        end
    end

    do
        local value7, value8

        do
            local v475 = false

            if not v250.clip then
                spring12:Update(clampedValue)
                spring15:Update(clampedValue)
                value7 = spring12.value
                value8 = spring15.value

                if 1e-05 < value7.Magnitude then
                    v475 = true
                elseif 1e-05 < value8.Magnitude then
                    v475 = true
                end
            end

            if v475 then
                local v476

                if not (1e-06 < value8.Magnitude) then
                    v476 = CFrame.identity
                else
                    v476 = CFrame.fromAxisAngle(value8.Unit, value8.Magnitude)
                end

                lastFrame2 = CFrame.new(restFrame.Position + value7) * v476 * restFrame.Rotation
            end
        end
    end

    do
        local lastFrame = v250.lastFrame

        if lastFrame and 0 < clampedValue then
            do
                local function cap(a479, a480)
                    --[[
                      name: cap
                      line: 1859
                    ]]
                    if a480 < a479.Magnitude then
                        return a479.Unit * a480
                    end

                    return a479
                end
            end

            local rawVel = {}
            local v482 = (lastFrame2.Position - lastFrame.Position) / clampedValue
            rawVel.pos = if 25 < v482.Magnitude then v482.Unit * 25 else v482

            do
                local v483 = (lastFrame2.UpVector - lastFrame.UpVector) / clampedValue
                rawVel.tip = if 40 < v483.Magnitude then v483.Unit * 40 else v483
            end

            do
                local v484 = (lastFrame2.LookVector - lastFrame.LookVector) / clampedValue
                rawVel.edge = if 40 < v484.Magnitude then v484.Unit * 40 else v484
            end

            v250.rawVel = rawVel
        end
    end

    v250.lastFrame = lastFrame2
    v250.lastFrameT = now

    if shown.id == "bolas" then
        if (v250.clipName == "draw" or v250.clipName == "redraw") and v250.spinT0 ~= v250.clipT0 then
            v250.spinT0 = v250.clipT0
        end

        if v250.clipName ~= "throw" then
            v250.spinA = 12.566370614359172 * (1 - ((function(...) return (...) ^ 3 end)(((1 - math.clamp((now - v250.spinT0) / 0.7, 0, 1))))))
        else
            v250.spinA = (v250.spinA + (((clampedValue * 2) * math.pi) * 4)) % math.tau
        end

        lastFrame2 *= CFrame.Angles(0, v250.spinA, 0)
    end

    do
        local frame = CFrame.new(lastFrame2.Position + layerPos) * CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z) * lastFrame2.Rotation

        if const wall = a353.wall then
            local v487

            do
                local v488 = 0
                v487 = v488

                for _, corner in shown.corners do
                    v487 = math.max(v487, -frame:PointToWorldSpace(corner).Z)
                end
            end

            do
                local v491 = wall - 0.12

                if v491 < v487 then
                    v250.wallPush = math.min(v487 - v491, (math.max(0, -frame.Position.Z - 0.28)))
                    frame += Vector3.new(0, 0, v250.wallPush)
                end
            end
        end

        v250.frame = frame

        if v250.leftVanishAt and v250.leftVanishAt <= now then
            v250.leftOut = true
            v250.leftVanishAt = nil
            v250.leftOutAt = now
        end
    end

    if a353.offHandOut ~= true then
        if a353.offHandOut == false and v250.leftOut and (v250.leftSeenOut or 1 < now - v250.leftOutAt) then
            v250.leftOut = false
            v250.leftSeenOut = false
            v250.leftCatchT = now
        end
    else
        v250.leftSeenOut = true

        if not v250.leftOut and not v250.leftVanishAt then
            v250.leftOut = true
            v250.leftOutAt = now
        end
    end

    if shown.leftFist and v250.leftOut then
        v250.leftFrame = nil
    elseif shown.leftFist then
        do
            local leftLast2 = restFrame

            do
                local clip = v250.clip

                if clip and clip.left then
                    local v494 = clip.leftClip
                    if not v494 then
                        v494 = {keys = clip.left, contact = clip.contact, release = clip.release, eyeRoll = clip.eyeRoll}
                        clip.leftClip = v494
                    end

                    leftLast2 = BladeClips.Eval(v494, v250.leftFrom, now - v250.clipT0, v250.clipScale, restFrame, v250.leftFromVel)
                end
            end

            do
                local leftLast = v250.leftLast

                if leftLast and 0 < clampedValue then
                    do
                        local function cap(a497, a498)
                            --[[
                              name: cap
                              line: 1933
                            ]]
                            if a498 < a497.Magnitude then
                                return a497.Unit * a498
                            end

                            return a497
                        end
                    end

                    local leftVel = {}
                    local v500 = (leftLast2.Position - leftLast.Position) / clampedValue
                    leftVel.pos = if 25 < v500.Magnitude then v500.Unit * 25 else v500

                    do
                        local v501 = (leftLast2.UpVector - leftLast.UpVector) / clampedValue
                        leftVel.tip = if 40 < v501.Magnitude then v501.Unit * 40 else v501
                    end

                    do
                        local v502 = (leftLast2.LookVector - leftLast.LookVector) / clampedValue
                        leftVel.edge = if 40 < v502.Magnitude then v502.Unit * 40 else v502
                    end

                    v250.leftVel = leftVel
                end
            end

            v250.leftLast = leftLast2

            do
                local v503 = (now - v250.leftCatchT) / 0.3

                if 0 <= v503 and v503 < 1 then
                    local v504 = v503 - 1
                    local v505 = 1 - ((((2.70158 * v504) * v504) * v504) + 1 + ((1.70158 * v504) * v504))
                    leftLast2 = CFrame.new(leftLast2.Position + (Vector3.new(0.05999999865889549, -0.41999998688697815, 0.03999999910593033) * v505)) * CFrame.fromEulerAnglesYXZ(-0.8726646259971648 * v505, 0, 0.5235987755982988 * v505) * leftLast2.Rotation
                end
            end

            do
                local components, v507, v508, v509, v510, v511, v512, v513, v514, v515, v516, v517 = leftLast2:GetComponents()
                local cframe = CFrame.new(-components, v507, v508, v509, -v510, -v511, -v512, v513, v514, -v515, v516, v517)
                v250.leftFrame = CFrame.new(cframe.Position + layerPos + Vector3.new(0, 0, v250.wallPush)) * CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z) * cframe.Rotation
            end
        end
    else
        v250.leftFrame = nil
    end

    do
        local v519 = if v250.vanishAt then v250.vanishAt <= now and now < v250.hiddenUntil else now < v250.hiddenUntil
            and v250.action ~= "throw"
            and v250.action ~= "place"

        do
            local v520, v521, v522, v523 = false, false, false, false

            if v519 then
                return v446, v447, nil
            end

            if a353.charges then
                if not (a353.charges <= 0) then
                    v521 = true
                else
                    v250.spent = true

                    if v250.vanishAt then
                        if not (now < v250.vanishAt) then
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
                return v446, v447, nil
            end

            if v521 and v250.spent then
                v250.spent = false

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

                v250.pendingDraw = pendingDraw
            end
        end

        return v446, v447, shown
    end
end

local v525 = nil
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.RespectCanCollide = true
local character = nil
local v528 = {}
local v529 = {}
local v530 = {}
local v531 = {}
local v532 = {}
local v533 = {}

local function drawBlade(a535, cframe: CFrame?, a537: number, a538)
    --[[
      name: drawBlade
      line: 1999
      upvalues:
        BladeSmear (copy, index: 1)
        v250 (copy, index: 2)
        v17 (copy, index: 3)
        BladeClips (copy, index: 4)
        v531 (copy, index: 5)
        v532 (copy, index: 6)
        v533 (copy, index: 7)
        v528 (copy, index: 8)
        v529 (copy, index: 9)
        v530 (copy, index: 10)
    ]]
    BladeSmear.Follow(cframe)
    local frame = v250.frame

    if v250.spark then
        v250.spark = false

        if frame then
            BladeSmear.Spark(a535, cframe, Vector3.new(frame.X, frame.Y, frame.Z * a537) + (frame.UpVector * (a538.bladeLen * 0.55)))
        end
    end

    local clip = v250.clip
    local v541 = if clip then clip.smear else nil

    if not clip or not v541 then
        BladeSmear.Hide()
        return
    end

    local clipScale = v250.clipScale
    local v543 = v250.now - v250.clipT0
    local v544 = v541[1] * clipScale
    local v545 = v541[2] * clipScale
    local v546 = v17.smearLen * clipScale
    local v547 = math.min(v543, v545)
    local v548 = math.max(v544, v543 - v546)

    if v547 - v548 < 0.004 then
        BladeSmear.Hide()
        return
    end

    local v549 = not (v545 < v543) and 1 or math.clamp(1 - ((v543 - v545) / v546), 0, 1)
    local segments = BladeSmear.SEGMENTS
    local v551 = v250.layerPos + Vector3.new(0, 0, v250.wallPush)
    local layerRot = v250.layerRot
    local v553 = CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z)
    local v554 = v17.smearAlong[a538.kind]

    for index = 0, segments do
        local v556 = BladeClips.Eval(clip, v250.clipFrom, v548 + (((v547 - v548) * index) / segments), clipScale, v250.restFrame, v250.clipFromVel)
        local v557 = v556.Position + v551
        v531[index + 1] = Vector3.new(v557.X, v557.Y, v557.Z * a537)

        if v554 then
            local v558 = index + 1
            v531[v558] += (v553 * v556.UpVector * (a538.bladeLen * v554.root))
            v532[index + 1] = v553 * v556.LookVector
        else
            v532[index + 1] = v553 * v556.UpVector
        end
    end

    local v559 = v17.smearItem[a538.id] or v17.smear[a538.kind] or v17.smear.Sword

    for v560, v561 in v559 do
        if BladeSmear.LAYERS < v560 then
            break
        end

        local v562 = a538.bladeLen * v561.at
        local v563 = a538.bladeLen * v561.width * (clip.smearWidth or 1)

        for index = 1, segments + 1 do
            v533[index] = v531[index] + (v532[index] * v562)
        end

        for index = 1, segments + 1 do
            local v566 = v533[math.min(segments + 1, index + 1)] - v533[math.max(1, index - 1)]
            local v567 = v532[index]
            local v568 = v566 - v567 * v566:Dot(v567)

            if v568.Magnitude < 1e-05 then
                v568 = v567:Cross(Vector3.new(0, 0, 1))
            end

            v528[index] = CFrame.fromMatrix(v533[index], v568.Unit, v567)
            local v569 = (index - 1) / segments
            v529[index] = v563 * (0.3 + (0.7 * v569))
            v530[index] = 1 - (((1 - v561.alpha) * (v569 ^ 1.4)) * v549)
        end

        BladeSmear.Draw(a535, cframe, v560, v528, v529, v530, v561.color)
    end
end

local v570 = {}
local v571 = nil

local function arrowFor(childName, a574: number)
    --[[
      name: arrowFor
      line: 2073
      upvalues:
        v570 (copy, index: 1)
        replicatedStorage (copy, index: 2)
        viewModels (ref,  index: 3)
    ]]
    local v575 = childName .. ":" .. tostring((a574 or 0.36))

    if const v576 = v570[v575] then
        return v576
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

    local _, v585
    _, v585 = instance2:GetBoundingBox()
    instance2:ScaleTo((math.clamp((a574 or 0.36) / math.max(v585.X, v585.Y, v585.Z, 0.05), 0.005, 1)))
    instance2.Name = "TribesViewArrow_" .. childName
    v585 = instance2:GetBoundingBox()
    local v586 = {model = instance2, centre = instance2:GetPivot():ToObjectSpace(v585)}
    v570[v575] = v586

    return v586
end

local function drawBolt(parent, cframe: CFrame?, a590)
    --[[
      name: drawBolt
      line: 2125
      upvalues:
        v250 (copy, index: 1)
        arrowFor (copy, index: 2)
    ]]
    if a590.kind ~= "Crossbow" or not v250.boltIn or not v250.frame or not a590.muzzle then
        return nil
    end

    local v591 = arrowFor("Bolt", 0.347)
    if not v591 then
        return nil
    end

    local frame = v250.frame
    local lookVector = frame.LookVector
    local objectSpaceWorldPosition = cframe:PointToObjectSpace(a590.muzzle.WorldPosition)
    local clampedValue = math.clamp((v250.now - v250.boltT0) / 0.1, 0, 1)
    local v596 = objectSpaceWorldPosition - lookVector * (0.1735 + (0.24 * (1 - (clampedValue * clampedValue * (3 - (clampedValue * 2))))))
    v591.model:PivotTo(cframe * (CFrame.lookAt(v596, v596 + lookVector, frame.UpVector) * v591.centre:Inverse()))

    if v591.model.Parent ~= parent then
        v591.model.Parent = parent
    end

    return v591.model
end

local v597 = {thick = 0.0035, ring = 0.02, ringHz = 18, ringTime = 0.15, color = Color3.fromRGB(196, 180, 140)}
local v598 = {}

local function stringPart(key)
    --[[
      name: stringPart
      line: 2150
      upvalues:
        v598 (copy, index: 1)
        v597 (copy, index: 2)
    ]]
    local v601 = v598[key]
    if not v601 then
        v601 = Instance.new("Part")
        v601.Name = "TribesViewString"
        v601.Anchored = true
        v601.CanCollide = false
        v601.CanQuery = false
        v601.CanTouch = false
        v601.CastShadow = false
        v601.Material = Enum.Material.SmoothPlastic
        v601.Color = v597.color
        v601.Size = Vector3.new(v597.thick, v597.thick, 0.1)
        v598[key] = v601
    end

    return v601
end

local v602 = {}

local function hideStrings()
    --[[
      name: hideStrings
      line: 2169
      upvalues:
        v602 (copy, index: 1)
    ]]
    for v604 in v602 do
        v604.Parent = nil
    end

    table.clear(v602)
end

local function drawArrow(parent, cframe: CFrame?, a608: number, a609)
    --[[
      name: drawArrow
      line: 2176
      upvalues:
        v250 (copy, index: 1)
        arrowFor (copy, index: 2)
        viewModels (ref,  index: 3)
        drawBolt (copy, index: 4)
        v571 (ref,  index: 5)
        v602 (copy, index: 6)
        v598 (copy, index: 7)
        v597 (copy, index: 8)
    ]]
    local v610
    local bow = a609.bow
    local v612 = a609.kind == "Bow" and a609.cfg.stock ~= nil and v250.nocked and v250.frame ~= nil

    if v612 then
        local v613 = viewModels and viewModels:FindFirstChild("Arrow") and "ViewArrow" or v250.arrowKind
        v610 = arrowFor(v613, 0.36)
    else
        v610 = nil
    end

    local v614 = if v610 then v610.model else drawBolt(parent, cframe, a609)

    if v614 ~= v571 then
        if v571 then
            v571.Parent = nil
        end

        v571 = v614
    end

    local frame = v250.frame
    if not frame then
        for v616 in v602 do
            v616.Parent = nil
        end

        table.clear(v602)

        return
    end

    local v617
    local viewStrings = a609.viewStrings
    local viewStringBase = a609.viewStringBase
    local v620 = {}

    local function stringHalf(viewStringKey, worldSpacePoint, worldSpacePoint2, a625: number)
        --[[
          name: stringHalf
          line: 2198
          upvalues:
            cframe (copy, index: 1)
            viewStrings (copy, index: 2)
            viewStringBase (copy, index: 3)
            v598 (copy, index: 4)
            v597 (copy, index: 5)
            parent (copy, index: 6)
            v620 (copy, index: 7)
            v602 (copy, index: 8)
        ]]
        local v626
        local v627 = math.max((worldSpacePoint2 - worldSpacePoint).Magnitude, 0.001)
        local cFrame = cframe * CFrame.lookAt((worldSpacePoint + worldSpacePoint2) * 0.5, worldSpacePoint2)

        if viewStrings and viewStringBase then
            v626 = viewStrings[viewStringKey]
            local v629 = a625 / math.max(viewStringBase.Y, 1e-04)
            v626.Size = Vector3.new(v627, a625, viewStringBase.Z * v629)
            v626.CFrame = cFrame * CFrame.Angles(0, -1.5707963267948966, 0)
        else
            v626 = v598[viewStringKey]

            if not v626 then
                v626 = Instance.new("Part")
                v626.Name = "TribesViewString"
                v626.Anchored = true
                v626.CanCollide = false
                v626.CanQuery = false
                v626.CanTouch = false
                v626.CastShadow = false
                v626.Material = Enum.Material.SmoothPlastic
                v626.Color = v597.color
                v626.Size = Vector3.new(v597.thick, v597.thick, 0.1)
                v598[viewStringKey] = v626
            end

            v626.Size = Vector3.new(a625, a625, v627)
            v626.CFrame = cFrame
        end

        if v626.Parent ~= parent then
            v626.Parent = parent
        end

        v620[v626] = true
        v602[v626] = true
    end

    local v630 = CFrame.new(frame.X, frame.Y, frame.Z * a608) * frame.Rotation
    local clampedValue = math.clamp((v250.now - v250.drawT0) / v250.drawTime, 0, 1)
    local v632 = clampedValue * clampedValue * (3 - (clampedValue * 2))
    local v633 = nil

    if bow then
        if v250.draw then
            v617 = bow.nock + Vector3.new(0, 0, 0.12 * v632)
        else
            local v634 = v250.now - v250.drawHold + 0.16
            local x = if 0 <= v634 and v634 < v597.ringTime then v597.ring * math.sin(((v634 * v597.ringHz) * 2) * math.pi) * (1 - (v634 / v597.ringTime)) else 0
            v617 = bow.brace + Vector3.new(x, 0, x * 0.3)
        end

        local worldSpacePoint = v630:PointToWorldSpace(v617)

        for viewStringKey, v638 in {bow.top, bow.bottom} do
            stringHalf(viewStringKey, v630:PointToWorldSpace(v638), worldSpacePoint, v597.thick)
        end
    elseif a609.xbow then
        local v639
        local xbow = a609.xbow
        local clampedValue2 = math.clamp(v250.stringV, 0, 1)
        local v642 = v250.now - v250.stringT0
        local v643 = xbow.brace - xbow.nut
        local v644 = v643:Cross(xbow.right - xbow.left)

        if not (1e-06 < v644.Magnitude) then
            v639 = Vector3.new(0, 1, 0)
        else
            v639 = v644.Unit
        end

        local v645 = if 0 <= v642 and v642 < 0.15 then math.cos(((v642 * 18) * 2) * math.pi) * 0.012 * (1 - (v642 / 0.15)) else 0
        local worldSpacePoint = v630:PointToWorldSpace(xbow.nut + (v643 * clampedValue2) + (v639 * v645))

        for viewStringKey, v648 in {xbow.left, xbow.right} do
            stringHalf(viewStringKey, v630:PointToWorldSpace(v648), worldSpacePoint, v597.thick * 1.5)
        end

        v617 = v633
    else
        for v649 in v602 do
            v649.Parent = nil
        end

        table.clear(v602)
        v617 = v633
    end

    for v650 in v602 do
        if not v620[v650] then
            v650.Parent = nil
            v602[v650] = nil
        end
    end

    if not v610 or not v614 then
        return
    end

    local v651, v652
    local clampedValue3 = math.clamp((v250.now - v250.nockT0) / 0.1, 0, 1)
    local v654 = 1 - clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))

    if bow and v617 then
        v651 = v630:PointToWorldSpace(v617 + Vector3.new(0, -0.07 * v654, 0))
        v652 = (v630:PointToWorldSpace(bow.rest) - v651).Unit
    else
        local z = a609.brace - 0.005 + 0.12 * v632
        v651 = v630 * Vector3.new(-0.012, -0.07 * v654, z)
        v652 = frame.LookVector
    end

    v250.arrowTip = v651 + (v652 * 0.36)

    if not (v610.centre.Position.Z < 0) or not viewModels or not viewModels:FindFirstChild("Arrow") then
        local v656 = v651 + v652 * 0.18
        v614:PivotTo(cframe * (CFrame.lookAt(v656, v656 + v652, frame.UpVector) * v610.centre:Inverse()))
    else
        v614:PivotTo(cframe * CFrame.lookAt(v651, v651 + v652, frame.UpVector))
    end

    if v614.Parent ~= parent then
        v614.Parent = parent
    end
end

local v657 = {fire_bomb = true}

local function itemPoint(cframe: CFrame?, a660, a661: string)
    --[[
      name: itemPoint
      line: 2292
      upvalues:
        v250 (copy, index: 1)
    ]]
    local v662
    local v663
    local v664 = v250.frame or CFrame.identity

    if a661 ~= "tip" then
        v662 = a660.muzzle
    else
        v662 = a660.tipAtt or a660.muzzle
    end

    local v665 = if a660.gripAtt then a660.gripAtt.WorldPosition else a660.model:GetPivot().Position
    local v666 = if v662 then v662.WorldPosition else v665
    local objectSpacePoint = cframe:PointToObjectSpace(v666)

    if a660.cfg.act == "gun" or a661 == "barrel" then
        v663 = v664.LookVector
    else
        local objectSpacePoint2 = cframe:PointToObjectSpace(v665)
        v663 = if 0.001 < (objectSpacePoint - objectSpacePoint2).Magnitude then (objectSpacePoint - objectSpacePoint2).Unit else v664.LookVector
    end

    return CFrame.lookAt(objectSpacePoint, objectSpacePoint + v663)
end

local v669 = {Spear = true, Gauntlets = true, Hatchets = true}

local function drawStreak(a671: number, a672)
    --[[
      name: drawStreak
      line: 2313
      upvalues:
        v250 (copy, index: 1)
        v669 (copy, index: 2)
        ViewFx (copy, index: 3)
        BladeClips (copy, index: 4)
    ]]
    local clip = v250.clip
    local v674 = if clip then clip.smear else nil

    if v669[a672.kind] and clip and v674 then
        if a672.tipCanon then
            local clipScale = v250.clipScale
            local v676 = v250.now - v250.clipT0

            if v676 < v674[1] * clipScale or (v674[2] * clipScale) + 0.035 < v676 then
                ViewFx.Streak(nil, nil)
                return
            end

            local v677
            local v678
            local v679 = v250.layerPos + Vector3.new(0, 0, v250.wallPush)
            local layerRot = v250.layerRot
            local v681 = CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z)
            local leftClip = clip.leftClip
            local v683 = clip.smearLeft == true and a672.leftFist ~= nil and leftClip ~= nil

            local function tipAt(a685: number)
                --[[
                  name: tipAt
                  line: 2330
                  upvalues:
                    v683 (copy, index: 1)
                    BladeClips (copy, index: 2)
                    leftClip (copy, index: 3)
                    v250 (copy, index: 4)
                    clipScale (copy, index: 5)
                    v679 (copy, index: 6)
                    a672 (copy, index: 7)
                    a671 (copy, index: 8)
                    v681 (copy, index: 9)
                    clip (copy, index: 10)
                ]]
                if v683 then
                    local v686 = BladeClips.Eval(leftClip, v250.leftFrom, a685, clipScale, v250.restFrame, v250.leftFromVel)
                    local components, v688, v689, v690, v691, v692, v693, v694, v695, v696, v697, v698 = v686:GetComponents()
                    local cframe = CFrame.new(-components, v688, v689, v690, -v691, -v692, -v693, v694, v695, -v696, v697, v698)
                    local v700 = cframe.Position + v679
                    local tipCanon = a672.tipCanon

                    return Vector3.new(v700.X, v700.Y, v700.Z * a671) + (v681 * cframe.Rotation):VectorToWorldSpace((Vector3.new(-tipCanon.X, tipCanon.Y, tipCanon.Z)))
                end

                local v702 = BladeClips.Eval(clip, v250.clipFrom, a685, clipScale, v250.restFrame, v250.clipFromVel)
                local v703 = v702.Position + v679

                return Vector3.new(v703.X, v703.Y, v703.Z * a671) + (v681 * v702.Rotation):VectorToWorldSpace(a672.tipCanon)
            end

            local v704 = math.min(v676, v674[2] * clipScale)
            local v705 = math.max(v674[1] * clipScale, v676 - 0.035)
            local streak = ViewFx.Streak
            local v707 = tipAt(v705)
            local v708 = tipAt(v704)

            if v674[2] * clipScale < v676 then
                v677 = 1 - (v676 - (v674[2] * clipScale)) / 0.035
            else
                v677 = 1
            end

            if a672.kind ~= "Gauntlets" then
                v678 = if a672.kind == "Hatchets" then a672.cfg.len * 0.45 else nil
            else
                v678 = a672.cfg.len * 0.2
            end

            streak(v707, v708, v677, v678)

            return
        end
    end

    ViewFx.Streak(nil, nil)
end

local function viewEffects(a710, cframe: CFrame?, a712)
    --[[
      name: viewEffects
      line: 2347
      upvalues:
        ViewFx (copy, index: 1)
        v250 (copy, index: 2)
        itemPoint (copy, index: 3)
        v17 (copy, index: 4)
        v571 (ref,  index: 5)
        Sfx (copy, index: 6)
        v657 (copy, index: 7)
    ]]
    ViewFx.Follow(a710, cframe)
    local fxQueue = v250.fxQueue

    if 0 < #fxQueue then
        local _, _, _

        for _, text in fxQueue do
            if text == "muzzle" then
                local play = ViewFx.Play
                local cframe2 = itemPoint(cframe, a712, "barrel")
                play("muzzle", cframe2, {style = (a712.kind ~= "Blunderbuss"
                    and (a712.kind ~= "Pistol" and "musket" or "pistol"))
                    or "blunderbuss"})
            elseif text ~= "pan" then
                if text == "headglint" or text == "rimspark" then
                    local v721
                    local v722 = v250.frame or CFrame.identity
                    local v723 = if a712.gripAtt then cframe:PointToObjectSpace(a712.gripAtt.WorldPosition) else v722.Position
                    local upVector = v722.UpVector
                    local v725 = if text == "headglint" then a712.bladeLen * 0.85 else a712.cfg.len * 0.8
                    local v726 = v723 + upVector * v725
                    local v727 = v17.smearAlong[a712.kind]

                    if text == "headglint" and v727 then
                        v726 = v723 + (v722.UpVector * (a712.bladeLen * v727.root)) + v722.LookVector * (a712.bladeLen * 0.3)
                    end

                    local v728 = math.tan(math.rad(a710.FieldOfView) / 2)
                    local v729 = a710.ViewportSize.X / math.max(a710.ViewportSize.Y, 1)
                    v721 = v726

                    for _ = 1, 6 do
                        local v731 = -v721.Z

                        if 0.05 < v731
                            and math.abs(v721.X / ((v731 * v728) * v729)) < 0.9
                            and math.abs(v721.Y / (v731 * v728)) < 0.9
                        then
                            break
                        end

                        v721 = v723 + (v721 - v723) * 0.8
                    end

                    local v732 = v721.Unit * math.min(v721.Magnitude - 0.03, 0.5)
                    ViewFx.Play(((text == "headglint" and (v727 and "flare" or "glint")) or "block_spark"), CFrame.lookAt(v732, v732 + v722.UpVector))
                elseif text == "fullglint" then
                    local v733 = v250.frame or CFrame.identity
                    local v734 = if a712.gripAtt then cframe:PointToObjectSpace(a712.gripAtt.WorldPosition) else v733.Position
                    local lookVector = v733.LookVector
                    local v736 = if a712.cfg.stock == nil then a712.cfg.len * 0.5 else 0.288 - a712.brace
                    local v737 = v734 + lookVector * v736

                    if a712.cfg.stock == nil or not v250.arrowTip or not v571 or not v571.Parent then
                        ViewFx.Play("glint", CFrame.lookAt(v737, v737 + v733.LookVector))
                    else
                        v737 = v250.arrowTip
                        ViewFx.Play("glint", CFrame.lookAt(v737, v737 + v733.LookVector))
                    end
                elseif text ~= "bolt" then
                    if string.sub(text, 1, 4) == "sfx:" then
                        if not v250.sim then
                            local v738
                            local v739, v740 = string.match(text, "^sfx:([^@]+)@?(.*)$")
                            local play = Sfx.Play
                            local v742 = v739 or string.sub(text, 5)

                            if tonumber(v740) then
                                v738 = {pitch = tonumber(v740)}
                            else
                                v738 = nil
                            end

                            play(v742, nil, v738)
                        end
                    elseif text == "click" and a712.pan then
                        local objectSpaceWorldPosition = cframe:PointToObjectSpace(a712.pan.WorldPosition)
                        ViewFx.Play("click", CFrame.lookAt(objectSpaceWorldPosition, objectSpaceWorldPosition + Vector3.new(0, 1, 0)))
                    elseif text == "twang"
                        or text == "snap"
                        or text == "powder"
                        or text == "puff"
                        or text == "click"
                        or text == "ring"
                    then
                        ViewFx.Play(text, itemPoint(cframe, a712, "muzzle"))
                    elseif text == "sparkle" then
                        local play = ViewFx.Play
                        local v745 = a712.id ~= "healing_tonic" and "sparkle" or "gold"
                        play(v745, itemPoint(cframe, a712, "tip"))
                    elseif text == "crumbs" and a712.id == "healing_tonic" then
                        ViewFx.Play("crumbs", itemPoint(cframe, a712, "tip"))
                        v250.bite += 1

                        if v250.bite % 2 == 1 then
                            ViewFx.Play("gold", itemPoint(cframe, a712, "tip"))
                        end
                    elseif text == "knock" then
                        local position = itemPoint(cframe, a712, "tip").Position
                        ViewFx.Play("flare", CFrame.new(0, position.Y, position.Z))
                    elseif text ~= "beat" then
                        ViewFx.Play(text, itemPoint(cframe, a712, "tip"))
                    end
                else
                    ViewFx.Play("glint", itemPoint(cframe, a712, "muzzle"))
                end
            else
                local v747 = v250.frame or CFrame.identity
                local v748 = if a712.gripAtt then cframe:PointToObjectSpace(a712.gripAtt.WorldPosition) else v747.Position
                local v749 = if a712.pan then cframe:PointToObjectSpace(a712.pan.WorldPosition) else v748 + (v747.UpVector * 0.035) + v747.LookVector * 0.05
                ViewFx.Play("pan", CFrame.lookAt(v749, v749 + v747.UpVector))
            end
        end

        table.clear(fxQueue)
    end

    if a712.cfg.act == "gun" then
        ViewFx.Track("muzzle", itemPoint(cframe, a712, "barrel"))
    end

    local v750 = v657[a712.id] == true

    if v750 ~= v250.embers then
        v250.embers = v750
        ViewFx.Play("embers", itemPoint(cframe, a712, "tip"), {on = v750})
    end

    if v750 then
        ViewFx.Track("embers", itemPoint(cframe, a712, "tip"))
    end

    local fuse = a712.id ~= "smoke_bomb" and 0 or v250.wind and 2 or 1

    if fuse ~= v250.fuse then
        v250.fuse = fuse
        local play = ViewFx.Play
        local cframe3 = itemPoint(cframe, a712, "tip")
        play("fuse", cframe3, {on = 0 < fuse, rate = fuse * 18})
    end

    if 0 < fuse then
        ViewFx.Track("fuse", itemPoint(cframe, a712, "tip"))
    end
end

local function place(parent, cframe: CFrame?, a757, a758, a759, a760)
    --[[
      name: place
      line: 2450
      upvalues:
        v525 (ref,  index: 1)
        BladeSmear (copy, index: 2)
        v602 (copy, index: 3)
        v571 (ref,  index: 4)
        v250 (copy, index: 5)
        ViewFx (copy, index: 6)
        v17 (copy, index: 7)
        spring13 (copy, index: 8)
        spring14 (copy, index: 9)
        drawBlade (copy, index: 10)
        drawArrow (copy, index: 11)
        viewEffects (copy, index: 12)
        drawStreak (copy, index: 13)
    ]]
    local v761 = if a760 then a760.model else nil

    if v761 ~= v525 then
        if v525 then
            v525.Parent = nil
        end

        v525 = v761
    end

    if a760 and v761 then
        local v762
        local v763 = math.tan((v17.fovRef * 0.5) * 0.017453292519943295) / math.tan((math.clamp(a757, 20, 110) * 0.5) * 0.017453292519943295)
        v762 = if const frame = v250.frame then (cframe * CFrame.new(frame.X, frame.Y, frame.Z * v763)) * frame.Rotation * a760.norm else cframe * CFrame.new(a758.X, a758.Y, a758.Z * v763) * CFrame.fromEulerAnglesYXZ(a759.X, a759.Y, a759.Z) * a760.style
        v761:PivotTo(v762 * a760.gripInv * a760.pivotRel)

        if const leftFist = a760.leftFist then
            if const leftFrame = v250.leftFrame then
                local part = leftFist.part
                local v768 = cframe * CFrame.new(leftFrame.X, leftFrame.Y, leftFrame.Z * v763) * leftFrame.Rotation
                local components, v770, v771, v772, v773, v774, v775, v776, v777, v778, v779, v780 = a760.norm:GetComponents()
                part.CFrame = v768 * CFrame.new(-components, v770, v771, v772, -v773, -v774, -v775, v776, v777, -v778, v779, v780) * leftFist.rel
                leftFist.part.LocalTransparencyModifier = 0

                for _, v782 in leftFist.extra do
                    v782.part.CFrame = leftFist.part.CFrame * v782.rel
                    v782.part.LocalTransparencyModifier = 0
                end
            else
                leftFist.part.LocalTransparencyModifier = 1

                for _, v784 in leftFist.extra do
                    v784.part.LocalTransparencyModifier = 1
                end
            end
        end

        if const inlay = a760.inlay then
            local inlayLvl = v250.draw and (v250.drawFull and 3 or v250.drawHalf and 2 or 1) or 0

            if inlayLvl ~= v250.inlayLvl then
                v250.inlayFrom, v250.inlayLvl, v250.inlayT0 = inlay.part.Color, inlayLvl, v250.now
            end

            local v787 = {[0] = inlay.rest, Color3.fromRGB(60, 90, 92), Color3.fromRGB(95, 150, 152), Color3.fromRGB(140, 205, 206)}
            inlay.part.Color = v250.inlayFrom:Lerp(v787[inlayLvl], (math.clamp((v250.now - v250.inlayT0) / 0.05, 0, 1)))
        end

        if const strip = a760.strip then
            local stripV = v250.stripV
            strip.part.Size = Vector3.new(strip.size.X, strip.size.Y * stripV, strip.size.Z)
            strip.part.CFrame = a760.handle.CFrame * strip.rest * CFrame.new(0, (-strip.size.Y * (stripV - 1)) / 2, 0)
        end

        if a760.stone then
            local v790 = false

            if v250.looseAt ~= nil then
                v790 = false
                local now = v250.now

                if v250.looseAt <= now then
                    v790 = v250.now < v250.looseAt + 0.38
                end
            end

            a760.stone.LocalTransparencyModifier = v790 and 1 or 0
        end

        if const hammer = a760.hammer then
            local v793 = math.clamp(spring13.value, -0.2, 1.25) * hammer.fired * 0.017453292519943295
            local cFrame = a760.handle.CFrame
            hammer.part.CFrame = (cFrame * CFrame.new(hammer.pivot)) * CFrame.fromAxisAngle(hammer.axis, v793) * CFrame.new(-hammer.pivot) * hammer.rest
        end

        if const frizzen = a760.frizzen then
            local v796 = math.clamp(spring14.value, -0.1, 1.2) * frizzen.fired * 0.017453292519943295
            local cFrame = a760.handle.CFrame
            frizzen.part.CFrame = (cFrame * CFrame.new(frizzen.pivot)) * CFrame.fromAxisAngle(frizzen.axis, v796) * CFrame.new(-frizzen.pivot) * frizzen.rest
        end

        local boundingBox, v799, position
        local v801
        local v802
        local v803, v804, v805, v806, v807, v808 = false, false, false, false, false, false

        if const rod = a760.rod then
            local rodV = v250.rodV
            local cFrame = a760.handle.CFrame

            if not (rodV <= 1.5) then
                local v812 = (rodV - 2) * rod.len
                rod.part.CFrame = cFrame * CFrame.fromMatrix(rod.muzzle + (rod.fwd * (v812 - (rod.len * 0.5))), -rod.fwd, rod.up)
            else
                rod.part.CFrame = cFrame * CFrame.new(rod.fwd * (math.min(rodV, 1) * 1.3 * rod.len)) * rod.rest
            end
        end

        if v761.Parent ~= parent then
            v761.Parent = parent
        end

        if v17.smearItem[a760.id] then
            v803 = true
        elseif v17.smear[a760.kind] then
            v803 = true
        else
            BladeSmear.Hide()
        end

        if v803 then
            drawBlade(parent, cframe, v763, a760)
        end

        drawArrow(parent, cframe, v763, a760)
        viewEffects(parent, cframe, a760)
        drawStreak(v763, a760)

        if v250.leftVanishAt then
            if a760.leftFist then
                if v250.leftFrame then
                    v802 = a760.leftFist.part.Position
                else
                    v804 = true
                end
            else
                v804 = true
            end
        else
            v804 = true
        end

        if v804 then
            if v571 then
                if v571.Parent then
                    if a760.kind ~= "Bow" then
                        v806 = true
                    else
                        boundingBox, v799 = v571:GetBoundingBox()
                        position = boundingBox.Position

                        if v250.frame then
                            v801 = cframe:VectorToWorldSpace(v250.frame.LookVector)
                        else
                            v801 = boundingBox.LookVector
                        end

                        v805 = true
                    end
                else
                    v806 = true
                end
            else
                v806 = true
            end
        end

        if v805 then
            v802 = position + v801 * (v799.Z * 0.5)
        end

        if v806 then
            if a760.kind == "Sling" then
                v807 = true
            elseif a760.id ~= "bolas" then
                v808 = true
            else
                v807 = true
            end
        end

        if v807 then
            if a760.tipAtt then
                v802 = a760.tipAtt.WorldPosition
            else
                v808 = true
            end
        end

        if v808 then
            if a760.muzzle then
                v802 = a760.muzzle.WorldPosition
            else
                v802 = v761:GetBoundingBox().Position
            end
        end

        v250.release, v250.releaseT = v802, os.clock()

        return
    end

    BladeSmear.Hide()

    for v813 in v602 do
        v813.Parent = nil
    end

    table.clear(v602)

    if v571 then
        v571.Parent = nil
        v571 = nil
    end

    if v250.embers then
        v250.embers = false
        ViewFx.Play("embers", CFrame.identity, {on = false})
    end

    if 0 < v250.fuse then
        v250.fuse = 0
        ViewFx.Play("fuse", CFrame.identity, {on = false})
    end
end

local function hide()
    --[[
      name: hide
      line: 2580
      upvalues:
        v525 (ref,  index: 1)
        v602 (copy, index: 2)
        v571 (ref,  index: 3)
        BladeSmear (copy, index: 4)
        ViewFx (copy, index: 5)
        v250 (copy, index: 6)
    ]]
    if v525 then
        v525.Parent = nil
        v525 = nil
    end

    for v815 in v602 do
        v815.Parent = nil
    end

    table.clear(v602)

    if v571 then
        v571.Parent = nil
        v571 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v250.embers = false
    v250.fuse = 0
end

local frozen = false
local v817 = false
local userInputService = game:GetService("UserInputService")

local function touchPreferred()
    --[[
      name: touchPreferred
      line: 2602
      upvalues:
        userInputService (copy, index: 1)
    ]]
    local success, preferredInput = pcall(
        function()
            --[[
              line: 2603
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput
        end
    )
    return success and typeof(preferredInput) == "EnumItem" and preferredInput.Name == "Touch"
end

local function drawnRootY(a823)
    --[[
      name: drawnRootY
      line: 2609
      upvalues:
        Camera (copy, index: 1)
    ]]
    local success, result = pcall(
        function()
            --[[
              line: 2610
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

    return a823.Position.Y
end

local function liveInput(dt: number)
    --[[
      name: liveInput
      line: 2619
      upvalues:
        workspace (copy, index: 1)
        localPlayer (copy, index: 2)
        Camera (copy, index: 3)
        Combat (copy, index: 4)
        character (ref,  index: 5)
        params (copy, index: 6)
        userInputService (copy, index: 7)
    ]]
    local camera = workspace.CurrentCamera
    local character2 = localPlayer.Character
    local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")
    local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")

    if not camera or not character2 or not humanoidRootPart or not humanoidRootPart:IsA("BasePart") or not humanoid then
        return nil, camera
    end

    local v832
    local weaponId
    local skinId
    local y
    local v836 = Camera.InFirstPerson and Camera.InFirstPerson() == true
    local tool = character2:FindFirstChildOfClass("Tool")
    local weaponId2 = tool and tool:GetAttribute("WeaponId")
    local skinId2 = tool and tool:GetAttribute("SkinId")
    local v840 = nil

    if type(weaponId2) == "string" then
        local kind = tool and tool:GetAttribute("Kind")

        if type(kind) ~= "string" then
            v840 = Combat.Kind(weaponId2)
        else
            v840 = kind
        end
    end

    local v842 = nil

    if tool then
        local number = tonumber(tool:GetAttribute("MaxCharges")) or 0

        if not (0 < number) then
            v832 = v842
        else
            v832 = tonumber(tool:GetAttribute("Charges"))
        end
    else
        v832 = v842
    end

    local cFrame = camera.CFrame
    local v845 = nil

    if v836 then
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

        v845 = if const raycastResult = workspace:Spherecast(cFrame.Position, 0.15, cFrame.LookVector * 1.8, params) then raycastResult.Distance else nil
    end

    local bobPhase = 0
    local bobAmount = 0

    if Camera.GetViewBob then
        bobPhase, bobAmount = Camera.GetViewBob()
    end

    local v853 = {dt = dt, now = os.clock()}
    local visible = v836 and 0 < humanoid.Health and localPlayer:GetAttribute("ReplayPlaying") ~= true
    v853.visible = visible

    if type(weaponId2) ~= "string" then
        weaponId = nil
    else
        weaponId = weaponId2
    end

    v853.id = weaponId
    v853.kind = v840

    if type(skinId2) ~= "string" then
        skinId = nil
    else
        skinId = skinId2
    end

    v853.skin = skinId
    v853.charges = v832
    v853.cam = cFrame
    v853.fov = camera.FieldOfView
    v853.grounded = humanoid.FloorMaterial ~= Enum.Material.Air

    local success, result = pcall(
        function()
            --[[
              line: 2610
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

    v853.rootY = y
    local sliding = character2:GetAttribute("Sliding") == true
    v853.sliding = sliding
    local aiming = Camera.IsAiming and Camera.IsAiming() == true
    v853.aiming = aiming
    v853.offHandOut = if tool then tool:GetAttribute("Thrown") == true else nil
    v853.bobPhase = bobPhase
    v853.bobAmount = bobAmount
    v853.wall = v845
    local success2, preferredInput = pcall(
        function()
            --[[
              line: 2603
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput
        end
    )
    v853.touch = success2 and typeof(preferredInput) == "EnumItem" and preferredInput.Name == "Touch"
    v853.vel = humanoidRootPart.AssemblyLinearVelocity

    return v853, camera
end

local total = 0
local count = 0
local v863 = 0

local function renderFrame(dt: number)
    --[[
      name: renderFrame
      line: 2688
      upvalues:
        liveInput (copy, index: 1)
        v525 (ref,  index: 2)
        v602 (copy, index: 3)
        v571 (ref,  index: 4)
        BladeSmear (copy, index: 5)
        ViewFx (copy, index: 6)
        v250 (copy, index: 7)
        step (copy, index: 8)
        place (copy, index: 9)
    ]]
    local v866, parent = liveInput(dt)

    if v866 and parent then
        if v866.visible then
            local v868, v869, v870 = step(v866)
            place(parent, v866.cam, v866.fov, v868, v869, v870)

            return
        end

        if not v250.shown and not v525 then
            v250.lastYaw = nil
            v250.lastPitch = nil
            v250.lastRootY = nil

            return
        end

        v250.shown = nil
        v250.wantId = nil
        v250.dropAt = nil

        if v525 then
            v525.Parent = nil
            v525 = nil
        end

        for v871 in v602 do
            v871.Parent = nil
        end

        table.clear(v602)

        if v571 then
            v571.Parent = nil
            v571 = nil
        end

        BladeSmear.Hide()
        ViewFx.Hide()
        v250.embers = false
        v250.fuse = 0
        v250.lastYaw = nil
        v250.lastPitch = nil
        v250.lastRootY = nil

        return
    end

    if v525 then
        v525.Parent = nil
        v525 = nil
    end

    for v872 in v602 do
        v872.Parent = nil
    end

    table.clear(v602)

    if v571 then
        v571.Parent = nil
        v571 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v250.embers = false
    v250.fuse = 0
end

local function render(deltaTime: number)
    --[[
      name: render
      line: 2707
      upvalues:
        frozen (ref,  index: 1)
        v817 (ref,  index: 2)
        renderFrame (copy, index: 3)
        total (ref,  index: 4)
        count (ref,  index: 5)
        v863 (ref,  index: 6)
    ]]
    if frozen or v817 then
        return
    end

    local timestamp = os.clock()
    renderFrame(deltaTime)
    local elapsedTime = os.clock() - timestamp
    total += elapsedTime
    count += 1
    v863 = math.max(v863, elapsedTime)
end

function v15.SetExternal(external)
    --[[
      name: SetExternal
      line: 2729
      upvalues:
        v817 (ref,  index: 1)
        resetState (copy, index: 2)
        v250 (copy, index: 3)
        v525 (ref,  index: 4)
        v602 (copy, index: 5)
        v571 (ref,  index: 6)
        BladeSmear (copy, index: 7)
        ViewFx (copy, index: 8)
    ]]
    if v817 == external then
        return
    end

    v817 = external
    resetState()
    v250.shown = nil
    v250.wantId = nil

    if v525 then
        v525.Parent = nil
        v525 = nil
    end

    for v878 in v602 do
        v878.Parent = nil
    end

    table.clear(v602)

    if v571 then
        v571.Parent = nil
        v571 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v250.embers = false
    v250.fuse = 0
end

function v15.ReleasePoint()
    --[[
      name: ReleasePoint
      line: 2742
      upvalues:
        v250 (copy, index: 1)
    ]]
    if v250.release and os.clock() - v250.releaseT < 0.5 then
        return v250.release
    end

    return nil
end

function v15.ReleaseDelay()
    --[[
      name: ReleaseDelay
      line: 2748
      upvalues:
        v250 (copy, index: 1)
    ]]
    return if const v879 = v250.vanishAt or v250.looseAt or v250.leftVanishAt then (math.max(0, v879 - os.clock())) else 0
end

function v15.IsExternal()
    --[[
      name: IsExternal
      line: 2753
      upvalues:
        v817 (ref, index: 1)
    ]]
    return v817
end

function v15.ExternalFrame(a880)
    --[[
      name: ExternalFrame
      line: 2758
      upvalues:
        v817 (ref,  index: 1)
        workspace (copy, index: 2)
        v250 (copy, index: 3)
        v525 (ref,  index: 4)
        v602 (copy, index: 5)
        v571 (ref,  index: 6)
        BladeSmear (copy, index: 7)
        ViewFx (copy, index: 8)
        step (copy, index: 9)
        userInputService (copy, index: 10)
        place (copy, index: 11)
    ]]
    if not v817 then
        return
    end

    local camera = workspace.CurrentCamera
    if not camera then
        return
    end

    if a880.visible then
        local cFrame = camera.CFrame
        local v883 = {visible = true, dt = a880.dt, now = os.clock(), id = a880.id, kind = a880.kind, charges = a880.charges, cam = cFrame, fov = camera.FieldOfView, grounded = a880.grounded, rootY = a880.rootY, sliding = a880.sliding, aiming = a880.aiming, bobPhase = a880.bobPhase, bobAmount = a880.bobAmount, wall = a880.wall}
        local success, preferredInput = pcall(
            function()
                --[[
                  line: 2603
                  upvalues:
                    userInputService (copy, index: 1)
                ]]
                return userInputService.PreferredInput
            end
        )
        local touch = success and typeof(preferredInput) == "EnumItem" and preferredInput.Name == "Touch"
        v883.touch = touch
        local v887, v888, v889 = step(v883)
        place(camera, cFrame, camera.FieldOfView, v887, v888, v889)

        return
    end

    if v250.shown or v525 then
        v250.shown = nil
        v250.wantId = nil
        v250.dropAt = nil

        if v525 then
            v525.Parent = nil
            v525 = nil
        end

        for v890 in v602 do
            v890.Parent = nil
        end

        table.clear(v602)

        if v571 then
            v571.Parent = nil
            v571 = nil
        end

        BladeSmear.Hide()
        ViewFx.Hide()
        v250.embers = false
        v250.fuse = 0
    end

    v250.lastYaw = nil
    v250.lastPitch = nil
    v250.lastRootY = nil
end

function v15.ExternalEvent(a891, options)
    --[[
      name: ExternalEvent
      line: 2785
      upvalues:
        v817 (ref,  index: 1)
        v250 (copy, index: 2)
        onEvent (copy, index: 3)
    ]]
    if v817 then
        v250.now = os.clock()
        onEvent(a891, options)
    end
end

local function simulate(options)
    --[[
      name: simulate
      line: 2799
      upvalues:
        workspace (copy, index: 1)
        frozen (ref,  index: 2)
        v250 (copy, index: 3)
        resetState (copy, index: 4)
        ViewFx (copy, index: 5)
        onEvent (copy, index: 6)
        step (copy, index: 7)
        Combat (copy, index: 8)
        place (copy, index: 9)
    ]]
    local v895
    local camera = workspace.CurrentCamera
    if not camera then
        return {err = "no camera"}
    end

    frozen = true
    v250.sim = true
    resetState()
    ViewFx.Freeze(true)
    v250.shown = nil
    v250.wantId = nil
    local id = options.id
    local cFrame = camera.CFrame
    local number = tonumber(options.t) or 0
    local v900 = options.events or {}
    local v901 = {}
    local number2 = tonumber(options.speed) or 0
    local bobPhase = 0
    local total = 0
    local v905 = Vector3.new(0, 0, 0)
    local v906 = Vector3.new(0, 0, 0)
    local v907 = -0.8
    v895 = nil

    while v907 <= number + 0.004166666666666667 do
        local grounded = true
        local v909 = 0
        local v910 = options.air or {}

        for _, v912 in v910 do
            if v912[1] <= v907 then
                v909 = v912[2]
                grounded = v912[3]
            end
        end

        total += v909 * 0.016666666666666666

        if 0 <= v907 and grounded then
            bobPhase = (bobPhase + ((((number2 * 0.016666666666666666) / 7) * 2) * math.pi)) % 12.566370614359172
        end

        local bobAmount = if 0 <= v907 and grounded then math.clamp((number2 - 1) / 20, 0, 1.25) else 0
        v250.now = v907 + 1000
        local v914 = v907 + 0.016666666666666666

        if number + 0.004166666666666667 < v914 then
            table.clear(v250.fxQueue)
        end

        for v915, v916 in v900 do
            if not v901[v915] and v916[1] <= v907 then
                v901[v915] = true
                onEvent(v916[2], v916[3])
            end
        end

        local switch = options.switch
        local v918 = if switch and switch[1] <= v907 then switch[2] else id
        local slide = options.slide
        local sliding = slide ~= nil and slide[1] <= v907 and v907 < slide[2]
        local v921 = {dt = 0.016666666666666666, visible = true, charges = nil, now = v907 + 1000, id = v918, kind = Combat.Kind(v918), cam = cFrame}
        local v922 = tonumber(options.fov) or camera.FieldOfView
        v921.fov = v922
        v921.grounded = grounded
        v921.rootY = total
        v921.sliding = sliding
        v921.aiming = options.aiming == true and 0 <= v907
        v921.bobPhase = bobPhase
        v921.bobAmount = bobAmount
        v921.wall = options.wall
        local v905, v906, v923 = step(v921)
        v907 += 0.016666666666666666
        v895 = v923
    end

    local v924 = tonumber(options.fov) or camera.FieldOfView
    place(camera, cFrame, v924, v905, v906, v895)

    return {shown = v895 ~= nil, pos = {v905.X, v905.Y, v905.Z}, rot = {v906.X / 0.017453292519943295, v906.Y / 0.017453292519943295, v906.Z / 0.017453292519943295}}
end

local hasRun = false

function v15.Start()
    --[[
      name: Start
      line: 2869
      upvalues:
        hasRun (ref,  index: 1)
        ViewFx (copy, index: 2)
        replicatedStorage (copy, index: 3)
        weapons (ref,  index: 4)
        viewModels (ref,  index: 5)
        localPlayer (copy, index: 6)
        resetState (copy, index: 7)
        v250 (copy, index: 8)
        v525 (ref,  index: 9)
        v602 (copy, index: 10)
        v571 (ref,  index: 11)
        BladeSmear (copy, index: 12)
        v15 (copy, index: 13)
        frozen (ref,  index: 14)
        v817 (ref,  index: 15)
        onEvent (copy, index: 16)
        runService (copy, index: 17)
        render (copy, index: 18)
        simulate (copy, index: 19)
        v18 (copy, index: 20)
        v19 (copy, index: 21)
        v21 (copy, index: 22)
        BladeClips (copy, index: 23)
        v17 (copy, index: 24)
        spring12 (copy, index: 25)
        spring15 (copy, index: 26)
        ItemClips (copy, index: 27)
        count (ref,  index: 28)
        total (ref,  index: 29)
        v863 (ref,  index: 30)
    ]]
    if hasRun then
        return
    end

    hasRun = true
    ViewFx.Preload()
    local assets = replicatedStorage:WaitForChild("Assets", 30)
    weapons = assets and assets:WaitForChild("Weapons", 30)
    viewModels = assets and assets:FindFirstChild("ViewModels")

    task.spawn(
        function()
            --[[
              line: 2879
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
                      line: 2886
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
              line: 2890
              upvalues:
                resetState (copy, index: 1)
                v250 (copy, index: 2)
                v525 (ref,  index: 3)
                v602 (copy, index: 4)
                v571 (ref,  index: 5)
                BladeSmear (copy, index: 6)
                ViewFx (copy, index: 7)
            ]]
            resetState()
            v250.shown = nil
            v250.wantId = nil

            if v525 then
                v525.Parent = nil
                v525 = nil
            end

            for v930 in v602 do
                v930.Parent = nil
            end

            table.clear(v602)

            if v571 then
                v571.Parent = nil
                v571 = nil
            end

            BladeSmear.Hide()
            ViewFx.Hide()
            v250.embers = false
            v250.fuse = 0
        end
    )

    task.spawn(
        function()
            --[[
              line: 2897
              upvalues:
                localPlayer (copy, index: 1)
                v15 (copy, index: 2)
                frozen (ref,  index: 3)
                v817 (ref,  index: 4)
                v250 (copy, index: 5)
                onEvent (copy, index: 6)
            ]]
            local combat = localPlayer:WaitForChild("PlayerScripts"):WaitForChild("Combat", 60)
            local controller = combat and combat:WaitForChild("Controller", 30)
            local effects = combat and combat:WaitForChild("Effects", 30)

            if effects and effects:IsA("ModuleScript") then
                local success, result = pcall(require, effects)

                if success and type(result) == "table" and type(result.SetViewHandOff) == "function" then
                    result.SetViewHandOff(v15.ReleasePoint, v15.ReleaseDelay)
                end
            end

            if controller and controller:IsA("ModuleScript") then
                local success, result = pcall(require, controller)

                if success and type(result) == "table" and type(result.OnViewEvent) == "function" then
                    result.OnViewEvent(
                        function(a938, options)
                            --[[
                              line: 2911
                              upvalues:
                                frozen (ref,  index: 1)
                                v817 (ref,  index: 2)
                                v250 (copy, index: 3)
                                onEvent (copy, index: 4)
                            ]]
                            if not frozen and not v817 then
                                v250.now = os.clock()
                                onEvent(a938, options)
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

        viewModelDebug.OnInvoke = function(a941, options)
            --[[
              line: 2924
              upvalues:
                simulate (copy, index: 1)
                frozen (ref,  index: 2)
                v250 (copy, index: 3)
                ViewFx (copy, index: 4)
                resetState (copy, index: 5)
                v525 (ref,  index: 6)
                v602 (copy, index: 7)
                v571 (ref,  index: 8)
                BladeSmear (copy, index: 9)
                v18 (copy, index: 10)
                v19 (copy, index: 11)
                v21 (copy, index: 12)
                BladeClips (copy, index: 13)
                v17 (copy, index: 14)
                spring12 (copy, index: 15)
                spring15 (copy, index: 16)
                ItemClips (copy, index: 17)
                count (ref,  index: 18)
                total (ref,  index: 19)
                v863 (ref,  index: 20)
            ]]
            if a941 == "Sim" then
                return (simulate(options))
            end

            if a941 == "Live" then
                frozen = false
                v250.sim = false
                ViewFx.Freeze(false)
                resetState()
                v250.shown = nil
                v250.wantId = nil

                if v525 then
                    v525.Parent = nil
                    v525 = nil
                end

                for v943 in v602 do
                    v943.Parent = nil
                end

                table.clear(v602)

                if v571 then
                    v571.Parent = nil
                    v571 = nil
                end

                BladeSmear.Hide()
                ViewFx.Hide()
                v250.embers = false
                v250.fuse = 0

                return true
            end

            if a941 ~= "Tune" then
                if a941 == "Clips" then
                    local v944 = options or {}

                    for _, bladeClipName in {"SWORD", "DAGGER"} do
                        if type(v944[bladeClipName]) == "table" then
                            for v947, v948 in v944[bladeClipName] do
                                BladeClips[bladeClipName][v947] = v948
                            end
                        end
                    end

                    if type(v944.T) == "table" then
                        for v949, v950 in v944.T do
                            v17[v949] = v950
                        end

                        spring12.frequency, spring12.damping = v17.retHz, v17.retDamp
                        spring15.frequency, spring15.damping = v17.retHz, v17.retDamp
                    end

                    return true
                end

                if a941 ~= "ItemClip" then
                    local msPerFrame

                    if a941 ~= "State" then
                        return nil
                    end

                    local v952 = {shown = v250.shown and v250.shown.id, want = v250.wantId, frozen = frozen, action = v250.action, block = v250.block, charge = v250.charge, draw = v250.draw, wind = v250.wind, use = v250.use, reload = v250.reload}
                    v952.parent = v525 and v525.Parent and v525.Parent.Name

                    if not (0 < count) then
                        msPerFrame = 0
                    else
                        msPerFrame = total / count * 1000
                    end

                    v952.msPerFrame = msPerFrame
                    v952.maxFrameMs = v863 * 1000
                    v952.frames = count

                    return v952
                end

                local v953 = options or {}
                local set = ItemClips.SETS[v953.kind]

                if set and type(v953.draw) == "table" then
                    ItemClips.DRAW[v953.kind] = v953.draw

                    for _, v956 in v21 do
                        if v956.kind == v953.kind then
                            v956.drawFrom = v953.draw
                        end
                    end
                end

                if set and type(v953.name) == "string" and type(v953.clip) == "table" then
                    set[v953.name] = v953.clip
                    return true
                end

                return set ~= nil
            end

            local v957 = options or {}
            local v958 = v957.kind and v18[v957.kind]
            if v958 then
                if v957.rot then
                    v958.rot = Vector3.new(v957.rot[1], v957.rot[2], v957.rot[3])
                end

                if v957.pos then
                    v958.pos = Vector3.new(v957.pos[1], v957.pos[2], v957.pos[3])
                end

                if v957.len then
                    v958.len = v957.len
                end

                if v957.aimPos then
                    v958.aimPos = Vector3.new(v957.aimPos[1], v957.aimPos[2], v957.aimPos[3])
                end

                if v957.aimRot then
                    v958.aimRot = Vector3.new(v957.aimRot[1], v957.aimRot[2], v957.aimRot[3])
                end

                if type(v957.stock) == "table" then
                    local function v3(a960)
                        --[[
                          name: v3
                          line: 2959
                        ]]
                        if type(a960) == "table" and type(a960[1]) == "number" then
                            return (Vector3.new(a960[1], a960[2], a960[3]))
                        end

                        return a960
                    end

                    local v961 = v958.stock or {}

                    for v962, v963 in v957.stock do
                        local v964

                        if type(v963) ~= "table" or type(v963[1]) ~= "table" then
                            if type(v963) ~= "table" or type(v963[1]) ~= "number" then
                                v964 = v963
                            else
                                v964 = Vector3.new(v963[1], v963[2], v963[3])
                            end
                        else
                            v964 = {}
                            local v965 = v963[1]

                            if type(v965) == "table" and type(v965[1]) == "number" then
                                v965 = Vector3.new(v965[1], v965[2], v965[3])
                            end

                            local v966 = v963[2]

                            if type(v966) == "table" and type(v966[1]) == "number" then
                                v966 = Vector3.new(v966[1], v966[2], v966[3])
                            end

                            v964[1], v964[2] = v965, v966
                        end

                        v961[v962] = v964
                    end

                    v958.stock = v961
                end
            end

            if v957.id then
                local v967 = v19[v957.id]
                local id = v957.id
                local v969 = {rot = if v957.fix then Vector3.new(v957.fix[1], v957.fix[2], v957.fix[3]) else nil, pos = if v957.fixPos then Vector3.new(v957.fixPos[1], v957.fixPos[2], v957.fixPos[3]) else nil}
                v969.len = v957.fixLen

                if v957.barrel then
                    v967 = Vector3.new(v957.barrel[1], v957.barrel[2], v957.barrel[3])
                else
                    v967 = v967 and v967.barrel
                end

                v969.barrel = v967
                v19[id] = v969
            end

            for v970, v971 in v21 do
                if v957.id and v971.id == v957.id or v958 and v971.kind == v957.kind then
                    v971.model:Destroy()
                    v21[v970] = nil
                end
            end

            return true
        end

        viewModelDebug.Parent = localPlayer
    end
end

return v15