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
      line: 427
      upvalues:
        v18 (copy, index: 1)
    ]]
    return v18[key]
end

local function canonical(kind, act, a29, a30, a31, a32, barrel)
    --[[
      name: canonical
      line: 444
    ]]
    if kind == "Gauntlets" then
        return CFrame.identity, nil
    end

    local function inGrip(a35)
        --[[
          name: inGrip
          line: 448
          upvalues:
            a30 (copy, index: 1)
            a29 (copy, index: 2)
        ]]
        return a30:PointToObjectSpace(a29.CFrame:PointToObjectSpace(a35))
    end

    local function axisInGrip(a37)
        --[[
          name: axisInGrip
          line: 451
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
                  line: 471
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
      line: 521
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
      line: 537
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
      line: 554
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
      line: 573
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
      line: 593
    ]]
    local components, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101 = a89:GetComponents()
    return CFrame.new(-components, v91, v92, v93, -v94, -v95, -v96, v97, v98, -v99, v100, v101)
end

local function skinColor()
    --[[
      name: skinColor
      line: 600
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
      line: 617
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
    local inlay
    local strip2
    v117.PrimaryPart = v127
    local v140 = v19[id]
    local rightGripAttachment = v127:FindFirstChild("RightGripAttachment", true)

    local function gripRelNow()
        --[[
          name: gripRelNow
          line: 676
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
    local v144 = if strip then strip.Parent else nil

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

    local boundingBox, v148 = v117:GetBoundingBox()

    if strip then
        strip.Parent = v144
    end

    if part then
        part.Parent = v117
    end

    local act = cfg.act
    local v150 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then v127.CFrame:ToObjectSpace(rightGripAttachment.WorldCFrame) else CFrame.new()
    local v151 = v127.CFrame:ToObjectSpace(boundingBox)
    local norm, v153 = canonical(kind, act, v127, v150, v148, v151, (v140 and v140.barrel))

    if v153 == "stock" then
        local v154 = cfg

        if const stock = v154.stock then
            local values = table.clone(v154)

            for valueKey, v158 in stock do
                values[valueKey] = v158
            end

            values.stock = nil
            cfg = values
        else
            cfg = v154
        end
    end

    if v140 and (v140.pos or v140.use or v140.windup) then
        local values = table.clone(cfg)
        values.pos += (v140.pos or Vector3.new(0, 0, 0))
        values.use = v140.use or values.use
        values.windup = v140.windup or values.windup
    end

    local v160 = math.max(v148.X, v148.Y, v148.Z, 0.05)

    if v140 and v140.len then
        len = v140.len
    else
        len = cfg.len
    end

    v117:ScaleTo((math.clamp(len / v160, 0.005, 1)))

    if part then
        local offHandGrip = part:FindFirstChild("OffHandGrip")
        local extra = {}

        for _, part2 in part:GetDescendants() do
            if part2:IsA("BasePart") then
                table.insert(extra, {part = part2, rel = part.CFrame:ToObjectSpace(part2.CFrame)})
            end
        end

        local v165 = {part = part, rel = if offHandGrip and offHandGrip:IsA("Attachment") then offHandGrip.CFrame:Inverse() else CFrame.identity}
        v165.extra = extra
        part.Parent = nil
        leftFist = v165
    else
        leftFist = nil
    end

    local v166 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then v127.CFrame:ToObjectSpace(rightGripAttachment.WorldCFrame) else CFrame.new()
    local v167 = if v140 and v140.rot then v140.rot else Vector3.new(0, 0, 0)
    local styleRot = CFrame.fromEulerAnglesYXZ(cfg.rot.X * 0.017453292519943295, cfg.rot.Y * 0.017453292519943295, cfg.rot.Z * 0.017453292519943295) * CFrame.fromEulerAnglesYXZ(v167.X * 0.017453292519943295, v167.Y * 0.017453292519943295, v167.Z * 0.017453292519943295)
    local style = styleRot * norm
    local tip = v127:FindFirstChild("Tip", true)
    local rightGripAttachment2 = v127:FindFirstChild("RightGripAttachment", true)
    local v172 = if tip and tip:IsA("Attachment") and rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then (tip.WorldPosition - rightGripAttachment2.WorldPosition).Magnitude else cfg.len * 0.8
    local boundingBox2, v174 = v117:GetBoundingBox()
    local v175 = style * v166:Inverse() * v127.CFrame:ToObjectSpace(boundingBox2)
    local v176 = 0

    for _, v178 in {-0.5, 0.5} do
        for _, v180 in {-0.5, 0.5} do
            for _, v182 in {-0.5, 0.5} do
                v176 = math.max(v176, -v175:PointToWorldSpace((Vector3.new(v178 * v174.X, v180 * v174.Y, v182 * v174.Z))).Z)
            end
        end
    end

    local v183 = norm * v166:Inverse() * v127.CFrame:ToObjectSpace(boundingBox2)
    local corners = {}

    for _, v186 in {-0.5, 0.5} do
        for _, v188 in {-0.5, 0.5} do
            for _, v190 in {-0.5, 0.5} do
                table.insert(corners, v183:PointToWorldSpace((Vector3.new(v186 * v174.X, v188 * v174.Y, v190 * v174.Z))))
            end
        end
    end

    local v191 = v127:FindFirstChild("Muzzle", true)
    local v192 = nil

    if v140 then
        if v140.pan then
            local viewPan = Instance.new("Attachment")
            viewPan.Name = "ViewPan"
            local pan = v140.pan
            local len2 = if v140.len then v140.len else cfg.len
            viewPan.Position = pan * (len2 / v160)
            viewPan.Parent = v127
            pan2 = viewPan
        else
            pan2 = v192
        end
    else
        pan2 = v192
    end

    if v140 and v140.muzzle then
        local viewMuzzle = Instance.new("Attachment")
        viewMuzzle.Name = "ViewMuzzle"
        local muzzle = v140.muzzle
        local len3 = if v140.len then v140.len else cfg.len
        viewMuzzle.Position = muzzle * (len3 / v160)
        viewMuzzle.Parent = v127
        v191 = viewMuzzle
    end

    local v199 = -(v17.hand.Z + cfg.pos.Z)

    local function asOffsets(a201)
        --[[
          name: asOffsets
          line: 782
          upvalues:
            BladeClips (copy, index: 1)
            styleRot (copy, index: 2)
            v17 (copy, index: 3)
            cfg (ref,  index: 4)
        ]]
        if type(a201) ~= "table" then
            return nil, nil
        end

        local v202 = BladeClips.Frame(a201.pos, a201.tip, a201.edge)
        local x, y, z = (v202.Rotation * styleRot:Inverse()):ToEulerAnglesYXZ()

        return v202.Position - (v17.hand + cfg.pos), (Vector3.new(x, y, z))
    end

    blockP, blockR = asOffsets(cfg.blockFrame)
    drawP, drawR = asOffsets(cfg.drawFrame)
    local v206 = 0
    brace3 = v206

    for _, v208 in corners do
        brace3 = math.max(brace3, v208.Z)
    end

    local v209 = {model = v117, gripInv = v166:Inverse(), pivotRel = v127.CFrame:ToObjectSpace(v117:GetPivot()), kind = kind, cfg = cfg, id = id, key = key, style = style, styleRot = styleRot, norm = norm, bladeLen = v172, blockP = blockP, blockR = blockR, drawP = drawP, drawR = drawR, brace = brace3}
    local clips = BladeClips.SETS[kind] or ItemClips.For(id, kind)
    v209.clips = clips
    local item = ItemClips.ITEMS[id]
    v209.drawFrom = item and item.drawFrom or BladeClips.DRAW[kind] or ItemClips.DRAW[kind]
    v209.corners = corners

    if v191 and v191:IsA("Attachment") then
        v137 = v191
    else
        v137 = if tip and tip:IsA("Attachment") then tip else nil
    end

    v209.muzzle = v137
    v209.tipAtt = if tip and tip:IsA("Attachment") then tip else nil
    v209.gripAtt = if rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then rightGripAttachment2 else nil
    v209.pan = pan2
    v209.hammer = hammerOf(v117, v127)
    v209.frizzen = hammerOf(v117, v127, "Frizzen", "FrizzenPivot", "Open")
    local v212 = if v191 and v191:IsA("Attachment") then v191 else nil
    v209.rod = rodOf(v117, v127, v212)
    local v213 = if id == "longbow" then v117:FindFirstChild("Neon", true) else nil

    if not v213 or not v213:IsA("BasePart") then
        inlay = nil
    else
        local surfaceAppearance = v213:FindFirstChildOfClass("SurfaceAppearance")

        if surfaceAppearance
            and pcall(
                function()
                    --[[
                      line: 834
                      upvalues:
                        surfaceAppearance (copy, index: 1)
                    ]]
                    return surfaceAppearance.Color
                end
            )
        then
            inlay = {part = v213, rest = Color3.new(0.85, 0.85, 0.85), sa = surfaceAppearance}
        else
            inlay = {part = v213, rest = v213.Color}
        end
    end

    v209.inlay = inlay
    local v215 = v127:FindFirstChild("ArrowTip", true)
    v209.arrowTip = if v215 and v215:IsA("Attachment") then v215 else nil
    v215 = v117:FindFirstChild("Strip", true)

    if v215 and v215:IsA("BasePart") then
        v215.Transparency = 0
        strip2 = {part = v215, size = v215.Size, rest = v127.CFrame:ToObjectSpace(v215.CFrame)}
    else
        strip2 = nil
    end

    v209.strip = strip2
    local stone = v117:FindFirstChild("Stone", true)
    v209.stone = if stone and stone:IsA("BasePart") then stone else nil

    local function pt(a218)
        --[[
          name: pt
          line: 858
          upvalues:
            v127 (copy, index: 1)
            norm (copy, index: 2)
            v166 (copy, index: 3)
        ]]
        local v219 = v127:FindFirstChild(a218)

        if v219 and v219:IsA("Attachment") then
            return ((norm * v166:Inverse()):PointToWorldSpace(v219.Position))
        end

        return nil
    end

    local nockTop = v127:FindFirstChild("NockTop")
    local v221 = if nockTop and nockTop:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(nockTop.Position) else nil
    local nockBottom = v127:FindFirstChild("NockBottom")
    local v223 = if nockBottom and nockBottom:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(nockBottom.Position) else nil
    local brace = v127:FindFirstChild("Brace")
    local v225 = if brace and brace:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(brace.Position) else nil
    local nockPoint = v127:FindFirstChild("NockPoint")
    local v227 = if nockPoint and nockPoint:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(nockPoint.Position) else nil
    local rest = v127:FindFirstChild("Rest")
    local v229 = if rest and rest:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(rest.Position) else nil
    v209.bow = v221
        and v223
        and v225
        and v227
        and v229
        and {top = v221, bottom = v223, brace = v225, nock = v227, rest = v229}
        or nil

    local function pt2(a231)
        --[[
          name: pt
          line: 868
          upvalues:
            v127 (copy, index: 1)
            norm (copy, index: 2)
            v166 (copy, index: 3)
        ]]
        local v232 = v127:FindFirstChild(a231)

        if v232 and v232:IsA("Attachment") then
            return ((norm * v166:Inverse()):PointToWorldSpace(v232.Position))
        end

        return nil
    end

    local stringLeft = v127:FindFirstChild("StringLeft")
    local v234 = if stringLeft and stringLeft:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(stringLeft.Position) else nil
    local stringRight = v127:FindFirstChild("StringRight")
    local v236 = if stringRight and stringRight:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(stringRight.Position) else nil
    local nut = v127:FindFirstChild("Nut")
    local v238 = if nut and nut:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(nut.Position) else nil
    local brace2 = v127:FindFirstChild("Brace")
    local v240 = if brace2 and brace2:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(brace2.Position) else nil
    v209.xbow = kind == "Crossbow"
        and v234
        and v236
        and v238
        and v240
        and {left = v234, right = v236, nut = v238, brace = v240}
        or nil
    v209.tipCanon = if tip and tip:IsA("Attachment") then (norm * v166:Inverse()):PointToWorldSpace(tip.Position) else nil
    v209.handle = v127
    v209.leftFist = leftFist
    v209.viewStrings = viewStrings
    v209.viewStringBase = if viewStrings then viewStrings[1].Size else nil
    v209.wallDist = v199 + v176 + v17.wallMargin
    v209.wallRot = math.min(v17.wallRotMax, math.deg((math.asin((math.clamp(v176 / math.max(cfg.len, 0.05), 0, 1))))) + 12) * 0.017453292519943295

    if leftFist then
        leftFist.part.Parent = v117
    end

    v117.Name = "TribesViewModel_" .. id
    v21[key] = v209

    return v209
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
    leftSeenOut = false
}
local spring12 = Spring.new(Vector3.new(0, 0, 0), v17.retHz, v17.retDamp)
local spring13 = Spring.new(0, 16, 0.45)
local spring14 = Spring.new(0, 14, 0.4)
local spring15 = Spring.new(Vector3.new(0, 0, 0), v17.retHz, v17.retDamp)

local function resetState()
    --[[
      name: resetState
      line: 998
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
end

local function startAction(action, a260, a261)
    --[[
      name: startAction
      line: 1036
      upvalues:
        v20 (copy, index: 1)
        v252 (copy, index: 2)
    ]]
    local v262 = v20[action]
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
      line: 1047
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
      line: 1053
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
      line: 1078
      upvalues:
        v252 (copy, index: 1)
    ]]
    local shown = v252.shown
    return shown ~= nil and shown.clips ~= nil and (shown.clips[clipKey] ~= nil)
end

local function clipTime(a276)
    --[[
      name: clipTime
      line: 1084
      upvalues:
        v252 (copy, index: 1)
    ]]
    return a276 - v252.clipT0
end

local function smooth(a278: number)
    --[[
      name: smooth
      line: 1091
    ]]
    local clampedValue = math.clamp(a278, 0, 1)
    return clampedValue * clampedValue * (3 - (clampedValue * 2))
end

local function onEvent(a281, options)
    --[[
      name: onEvent
      line: 1096
      upvalues:
        v252 (copy, index: 1)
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
    local v283 = options or {}
    local shown = v252.shown
    local v285 = if shown then shown.kind else nil

    if a281 == "Swing" then
        local v286
        local number = tonumber(v283.step) or 1
        local finisher = v283.finisher == true

        if v285 == "Sword" then
            v286 = BladeClips.Pick(v285, number, finisher)
        elseif v285 == "Dagger" then
            v286 = BladeClips.Pick(v285, number, finisher)
        elseif v285 then
            local pick = ItemClips.Pick
            local v290 = v283.oneHanded == true or v252.leftOut
            v286 = pick(v285, number, finisher, v290)
        else
            v286 = nil
        end

        if v285 == "Shield" and v286 == "bash" then
            v252.shotN += 1

            if v252.shotN % 2 == 0 then
                local shown2 = v252.shown

                if shown2 ~= nil and shown2.clips ~= nil and shown2.clips.bash2 ~= nil then
                    v286 = "bash2"
                end
            end
        end

        if v286 and startClip(v286, (tonumber(v283.hitDelay))) then
            return
        end

        if v285 == "Shield" then
            local stab = v20.stab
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
            local chop = v20.chop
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
            local smash = v20.smash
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
            local thrust = v20.thrust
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
            local v297 = if shown and shown.clips then shown.clips.throw else nil

            if v297 and startClip("throw") then
                v252.leftVanishAt = v252.now + ((v297.vanishLeft or 0.06) * v252.clipScale)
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
                    local heavy = v20.heavy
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
                local v301 = "lunge"
                local shown3 = v252.shown

                if shown3 ~= nil and shown3.clips ~= nil and shown3.clips.lunge_b ~= nil then
                    local v303 = v252.now - v252.clipT0
                    local v304 = not v252.lastLungeT and math.huge or v252.now - v252.lastLungeT

                    if v252.clipName == "sweep_r" and v303 < 0.45
                        or ((v252.clipName == "lunge" or v252.clipName == "lunge_c")
                            and 0.22 < v303
                            and v303 < 0.34)
                    then
                        v301 = "lunge_b"
                    elseif 0 <= v304 and v304 < 1.5 and v252.lastLungeName == "lunge" then
                        local shown4 = v252.shown

                        if shown4 ~= nil and shown4.clips ~= nil and shown4.clips.lunge_c ~= nil then
                            v301 = "lunge_c"
                        end
                    end
                end

                v252.lastLungeT = v252.now
                v252.lastLungeName = v301
                local lungeRef = v252.shown
                    and v252.shown.clips
                    and v252.shown.clips[v301]
                    and v252.shown.clips[v301].lungeRef
                    or 0.24

                if v252.refreshGlintAt or v252.refreshFF then
                    v252.refreshGlintAt = v252.now
                end

                v252.refreshFF = nil

                if not startClip(v301, nil, nil, (math.clamp(number / lungeRef, 0.6, 2))) then
                    local v307 = number + 0.3
                    local lunge = v20.lunge
                    if not lunge then
                        return
                    end

                    v252.action = "lunge"
                    v252.actT0 = v252.now
                    v252.actDur = v307 or lunge.dur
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

                    local v313 = clampedValue * kick

                    if not startClip("release") then
                        spring9:Impulse(Vector3.new(0, 0.20000000298023224, 1.2000000476837158) * v313)
                        spring10:Impulse((Vector3.new(120, 0, 0) * v313) * 0.017453292519943295)
                    end
                else
                    if a281 == "Fire" then
                        v252.boltIn = false
                        v252.stringV, v252.stringT0 = 1, v252.now
                        v252.hammerTarget = 1
                        spring13.velocity = 30
                        v252.frizzenTarget = 1
                        spring14.velocity = 22
                        local v314 = (v252.clipName == "draw" or v252.clipName == "redraw")
                            and v252.clip ~= nil
                            and v252.now - v252.clipT0 < (v252.clip.release * v252.clipScale) * 0.7
                        local kick
                        local v316 = false

                        if v314 then
                            table.insert(v252.fxQueue, "muzzle")
                        end

                        local v317 = v252
                        v317.shotN += 1

                        if not v314 and startClip("fire") then
                            local vector3 = ({Musket = Vector3.new(160, 80, 280), Blunderbuss = Vector3.new(220, 80, 260), Pistol = Vector3.new(340, 60, 220), Crossbow = Vector3.new(130, 50, 90)})[v285
                                or ""]
                                or Vector3.new(150, 60, 150)
                            local random = Random.new((v252.shotN * 7919) + 17)
                            spring10:Impulse(Vector3.new(random:NextNumber(-1, 1) * vector3.X, random:NextNumber(-1, 1) * vector3.Y, random:NextNumber(-1, 1) * vector3.Z) * 0.017453292519943295)

                            return
                        end

                        local v320 = (tonumber(v283.kick) or 2) / 3

                        if shown then
                            if shown.cfg.kick then
                                kick = shown.cfg.kick
                            else
                                v316 = true
                            end
                        else
                            v316 = true
                        end

                        if v316 then
                            kick = 1
                        end

                        local v321 = math.min(v320 * kick, 3.5)
                        spring9:Impulse(Vector3.new(0, 0.5, 3) * v321)
                        spring10:Impulse((Vector3.new(420, (math.random() - 0.5) * 40, (math.random() - 0.5) * 40) * v321) * 0.017453292519943295)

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

                        local v324 = reload.span or reload.release
                        startClip("reload", nil, nil, (math.clamp(reloadTime / v324, 0.35, 2.5)))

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
                            local v326 = if shown and shown.clips then shown.clips[clipKey] else nil

                            if v252.wind then
                                local vanish
                                local clampedValue = math.clamp((v252.now - v252.windT0) / v252.windTime, 0, 1)
                                local clampedValue2 = math.clamp((v252.now - v252.windT0) / 0.12, 0, 1)
                                local v330 = clampedValue2 * clampedValue2 * (3 - (clampedValue2 * 2)) * 0.75
                                local clampedValue3 = math.clamp(clampedValue, 0, 1)
                                v252.windK = v330 + ((clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))) * 0.25)
                                local now = v252.now

                                if v326 and v326.vanish then
                                    vanish = v326.vanish
                                else
                                    vanish = 0.07
                                end

                                v252.windHold = (now + vanish) + 0.06
                            end

                            v252.wind = false

                            if v326 and startClip(clipKey) then
                                if v326.vanish then
                                    v252.vanishAt = v252.now + (v326.vanish * v252.clipScale)
                                    v252.hiddenUntil = v252.vanishAt + (ItemClips.HIDE[v285 or ""] or 0.45)

                                    return
                                end

                                if v326.loose then
                                    v252.looseAt = v252.now + (v326.loose * v252.clipScale)
                                end
                            else
                                if const throw = v20.throw then
                                    v252.action = "throw"
                                    v252.actT0 = v252.now
                                    v252.actDur = throw.dur
                                    v252.actMirror = 1
                                end

                                v252.hiddenUntil = v252.now + 0.5
                            end
                        elseif a281 ~= "Use" then
                            if a281 == "Place" then
                                local v334 = if shown and shown.clips then shown.clips.place else nil

                                if v334 and startClip("place") then
                                    v252.vanishAt = v252.now + (v334.vanish or 0.2)
                                    v252.hiddenUntil = v252.vanishAt + (ItemClips.HIDE[v285 or ""] or 0.5)

                                    return
                                elseif const place = v20.place then
                                    v252.action = "place"
                                    v252.actT0 = v252.now
                                    v252.actDur = place.dur
                                    v252.actMirror = 1
                                end

                                v252.hiddenUntil = v252.now + 0.6

                                return
                            end

                            if a281 == "Hurt" then
                                local v336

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
                                    v336 = 0.5
                                else
                                    v336 = 1
                                end

                                local v339 = clampedValue * v336
                                spring10:Impulse(((Vector3.new((math.random() - 0.3) * 2, (math.random() - 0.5) * 2, (math.random() - 0.5) * 2.5) * v17.hurtRot) * v339) * 0.017453292519943295)
                                spring9:Impulse(Vector3.new(0, -v17.hurtPos, v17.hurtPos * 0.6) * v339)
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

local function evalKeys(keys, a343)
    --[[
      name: evalKeys
      line: 1363
    ]]
    local keyKey = #keys

    if a343 <= keys[1][1] then
        return keys[1][2], keys[1][3]
    end

    local key, key2, v347, v348

    for keyKey2 = 1, keyKey - 1 do
        key = keys[keyKey2]
        key2 = keys[keyKey2 + 1]
        v347 = key[1]
        v348 = key2[1]

        if a343 <= v348 then
            local clampedValue = math.clamp((a343 - v347) / math.max(v348 - v347, 1e-04), 0, 1)
            local alpha = clampedValue * clampedValue * (3 - (clampedValue * 2))

            return key[2]:Lerp(key2[2], alpha), key[3]:Lerp(key2[3], alpha)
        end
    end

    return keys[keyKey][2], keys[keyKey][3]
end

local function wrap(a353)
    --[[
      name: wrap
      line: 1379
    ]]
    return ((a353 + math.pi) % math.tau) - math.pi
end

local function step(a355)
    --[[
      name: step
      line: 1385
      upvalues:
        v252 (copy, index: 1)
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
    local clampedValue = math.clamp(a355.dt, 0.004166666666666667, 0.1)
    local now = a355.now
    v252.now = now

    if not a355.visible or not a355.id or not a355.kind or not v18[a355.kind] then
        wantId = nil
    else
        wantId = a355.id .. "@" .. (a355.skin or "")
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
        local v360 = if v252.shown then v252.shown.key else nil

        do
            local v361, v362 = false, false

            if v360 ~= v252.wantId then
                if v252.shown == nil then
                    v361 = true
                elseif v252.dropAt ~= nil then
                    local v363 = now - v252.dropAt

                    if v17.dropTime <= v363 then
                        v361 = true
                    end
                end
            end

            if v361 then
                do
                    local shown
                    v252.dropAt = nil

                    if v252.wantId then
                        shown = prepare(a355.id, a355.kind, a355.skin)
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
                    if v252.shown.drawFrom then
                        if v252.shown.clips then
                            if v252.shown.clips.draw then
                                spring11:Snap(0)
                                v252.pendingDraw = "draw"
                            else
                                v362 = true
                            end
                        else
                            v362 = true
                        end
                    else
                        v362 = true
                    end
                end
            end

            if v362 then
                spring11.value = -1
                spring11.velocity = 0
                spring11.target = 0
            end
        end
    end

    local shown = v252.shown
    if not shown then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), nil
    end

    local cfg = shown.cfg

    if v252.lastRootY and 0 < clampedValue then
        local v367 = (a355.rootY - v252.lastRootY) / clampedValue

        if 150 < math.abs(v367) then
            v367 = 0
        end

        do
            local v368 = v252
            v368.vy += ((v367 - v252.vy) * (1 - math.exp(clampedValue * -14)))
        end
    end

    v252.lastRootY = a355.rootY

    if a355.grounded then
        if not v252.grounded then
            do
                local v369 = -v252.minVy

                if 6 < v369 then
                    spring5:Impulse(-math.min(v369 * v17.landK, v17.landMax))
                end
            end

            v252.minVy = 0
        end
    else
        v252.minVy = math.min(v252.minVy, v252.vy)
    end

    v252.grounded = a355.grounded
    local lookVector = a355.cam.LookVector
    local lastYaw = math.atan2(-lookVector.X, -lookVector.Z)
    local lastPitch = math.asin((math.clamp(lookVector.Y, -1, 1)))

    if v252.lastYaw then
        local v373 = ((lastYaw - v252.lastYaw) + math.pi) % math.tau - math.pi
        local v374 = lastPitch - v252.lastPitch

        if math.abs(v373) < 1.2 and math.abs(v374) < 1.2 then
            spring6.value += (Vector3.new(-v374, -v373, -v373 * 0.5) * v17.swayK)
        end
    end

    v252.lastYaw = lastYaw
    v252.lastPitch = lastPitch
    local v375 = a355.aiming and cfg.aimPos ~= nil
    local v376 = v17.hand + cfg.pos
    local v377 = if a355.touch and not v375 then v17.touchHand else Vector3.new(0, 0, 0)
    local target = v376 + v377
    local target2 = Vector3.new(0, 0, 0)

    if v375 then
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

    local v380 = 0
    local v381 = 0

    if v252.charge and cfg.charge then
        local clampedValue2 = math.clamp((now - v252.chargeT0) / v252.chargeTime, 0, 1)
        local clampedValue3 = math.clamp(clampedValue2, 0, 1)
        local v384 = (clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))) * 0.15 + 0.85

        if cfg.chargeIn then
            local v385 = math.clamp((now - v252.chargeT0) / cfg.chargeIn, 0, 1) - 1
            v384 *= (((v385 * 3.6) * v385) * v385) + 1 + ((v385 * 2.6) * v385)
        end

        target += cfg.charge[1] * v384
        target2 += (cfg.charge[2] * 0.017453292519943295) * v384
        v380 += (clampedValue2 * 0.0028) + 0.0012

        if 1 <= clampedValue2 and not v252.chargeFull then
            v252.chargeFull = true
            spring9:Impulse(Vector3.new(0, 1.5, 1.2000000476837158))
            table.insert(v252.fxQueue, "headglint")
        end
    end

    do
        local v386 = now - (v252.drawHold - 0.16)
        local v387 = not v252.draw and 0 < v252.drawHold and v386 < 0.36

        if (v252.draw or v387) and (cfg.draw or shown.drawP) then
            local v388

            do
                local v389 = not v252.draw and 1 or math.clamp((now - v252.drawT0) / v252.drawTime, 0, 1)

                if v252.draw then
                    local clampedValue4 = math.clamp((now - v252.drawT0) / 0.14, 0, 1)
                    local v391 = clampedValue4 * clampedValue4 * (3 - (clampedValue4 * 2)) * 0.7
                    local clampedValue5 = math.clamp(v389, 0, 1)
                    v388 = v391 + (clampedValue5 * clampedValue5 * (3 - (clampedValue5 * 2))) * 0.3
                else
                    local clampedValue6 = math.clamp((v386 - 0.16) / 0.2, 0, 1)
                    v388 = 1 - clampedValue6 * clampedValue6 * (3 - (clampedValue6 * 2))
                end

                if shown.drawP and shown.drawR then
                    target += shown.drawP * v388
                    target2 += shown.drawR * v388
                elseif cfg.draw then
                    target += cfg.draw[1] * v388
                    target2 += (cfg.draw[2] * 0.017453292519943295) * v388
                end

                if v252.draw then
                    if 1 <= v389 then
                        v381 = math.clamp((now - v252.drawT0 - v252.drawTime) / 0.5, 0.3, 1) * 7e-04
                    end

                    do
                        local v394 = shown.kind == "Bow" and cfg.stock == nil

                        if v394 and 0.5 <= v389 and not v252.drawHalf then
                            v252.drawHalf = true
                            spring9:Impulse(Vector3.new(0, -1.100000023841858, 0.8999999761581421))
                            spring10:Impulse(Vector3.new(-3.4906585216522217, 0, 0))
                            table.insert(v252.fxQueue, "sfx:Gun_Cock")
                        end
                    end

                    if 1 <= v389 and not v252.drawFull then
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
        local clampedValue7 = math.clamp((now - v252.windT0) / v252.windTime, 0, 1)

        do
            local clampedValue8 = math.clamp((now - v252.windT0) / 0.12, 0, 1)
            local v397 = clampedValue8 * clampedValue8 * (3 - (clampedValue8 * 2)) * 0.75
            local clampedValue9 = math.clamp(clampedValue7, 0, 1)
            local v399 = v397 + (clampedValue9 * clampedValue9 * (3 - (clampedValue9 * 2))) * 0.25
            target += cfg.windup[1] * v399
            target2 += (cfg.windup[2] * 0.017453292519943295) * v399
        end

        v380 += (clampedValue7 * 0.003) + 0.001

        if shown.id == "harpoon" and 0.5 <= clampedValue7 and not v252.windHalf then
            v252.windHalf = true
            spring9:Impulse(Vector3.new(0, -0.5, 0.4000000059604645))
            table.insert(v252.fxQueue, "glint")
            table.insert(v252.fxQueue, "sfx:Crossbow_Crank")
        end

        if 1 <= clampedValue7 and not v252.windFull then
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

    local v400 = 0

    if v252.use and cfg.use then
        target += cfg.use[1]
        target2 += cfg.use[2] * 0.017453292519943295

        if 0.15 < now - v252.useT0 and (not shown.clips or not shown.clips.use_loop) then
            v400 = 1
        end

        local v401 = now - v252.useT0

        if v252.useTime + 0.3 < v401 then
            v252.use = false
        end
    end

    local v402 = 0

    if v252.reload then
        local v403 = (now - v252.reloadT0) / v252.reloadTime

        if not (1.15 <= v403) then
            do
                local clampedValue10 = math.clamp(v403 / 0.2, 0, 1)
                local v405 = clampedValue10 * clampedValue10 * (3 - (clampedValue10 * 2))
                local clampedValue11 = math.clamp((v403 - 0.78) / 0.22, 0, 1)
                local v407 = v405 * (1 - (clampedValue11 * clampedValue11 * (3 - (clampedValue11 * 2))))
                target += Vector3.new(-0.03999999910593033, -0.10000000149011612, 0.019999999552965164) * v407
                target2 += Vector3.new(0.48869219422340393, 0.41887903213500977, 0.593411922454834) * v407
            end

            if 0.25 < v403 and v403 < 0.75 then
                v402 = 1
            end
        else
            v252.reload = false
        end
    end

    if a355.sliding then
        target += v17.slidePos
        target2 += v17.slideRot * 0.017453292519943295
    end

    do
        local wall = a355.wall

        if wall and wall < shown.wallDist then
            local clampedValue12 = math.clamp((shown.wallDist - wall) / math.max(shown.wallDist - v17.wallMin, 0.1), 0, 1)
            target += v17.wallPos * clampedValue12
            target2 += Vector3.new(shown.wallRot * clampedValue12, 0, 0)
        end
    end

    spring.frequency = v252.useOutUntil and now < v252.useOutUntil and 3.2 or v17.poseHz
    spring2.frequency = spring.frequency
    spring.target = target
    spring2.target = target2
    spring:Update(clampedValue)
    spring2:Update(clampedValue)

    do
        local target3 = math.clamp(-v252.vy * v17.airK, -v17.airMax, v17.airMax)
        local target4 = math.clamp(-v252.vy * v17.airTiltK, -v17.airTiltMax, v17.airTiltMax) * 0.017453292519943295

        if a355.grounded then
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

        if const vel = a355.vel then
            local rightVector = a355.cam.RightVector
            local lookVector2 = a355.cam.LookVector

            do
                local vector3 = Vector3.new(rightVector.X, 0, rightVector.Z)
                local vector32 = Vector3.new(lookVector2.X, 0, lookVector2.Z)

                if 0.001 < vector3.Magnitude and 0.001 < vector32.Magnitude then
                    clampedValue13 = math.clamp(vel:Dot(vector3.Unit) / v17.mvRun, -v17.mvMax, v17.mvMax)
                    clampedValue14 = math.clamp(vel:Dot(vector32.Unit) / v17.mvRun, -v17.mvMax, v17.mvMax)
                end
            end
        end

        local v419 = not a355.aiming and 1 or v17.mvAimed

        do
            local v420 = v419 * v17.mvRun
            spring7.target = Vector3.new(-clampedValue13 * v17.mvX, 0, math.abs(clampedValue14) * v17.mvZ) * v420
            spring8.target = (Vector3.new(-clampedValue14 * v17.mvPitch, clampedValue13 * v17.mvYaw, -clampedValue13 * v17.mvRoll) * v420) * 0.017453292519943295
        end

        spring7:Update(clampedValue)
        spring8:Update(clampedValue)

        do
            local value = spring6.value
            local v422 = v17.swayMax * 0.017453292519943295

            if v422 < value.Magnitude then
                spring6.value = value.Unit * v422
            end
        end
    end

    spring9:Update(clampedValue)
    spring10:Update(clampedValue)
    spring11:Update(clampedValue)
    spring13.target = v252.hammerTarget
    spring13:Update(clampedValue)
    spring14.target = v252.frizzenTarget
    spring14:Update(clampedValue)
    local value = spring.value
    local value2 = spring2.value
    local v425 = (now * v17.idleHz) * 2 * math.pi
    local v426 = value + Vector3.new((math.sin(v425 * 0.5) * v17.idlePos) * 0.6, math.sin(v425) * v17.idlePos, 0)
    local v427 = value2 + Vector3.new(math.sin(v425 + 0.6) * v17.idleRot, 0, (math.sin(v425 * 0.5) * v17.idleRot) * 0.5) * 0.017453292519943295

    do
        local bobAmount = a355.bobAmount

        if 0 < bobAmount then
            local bobPhase = a355.bobPhase
            local v430 = math.abs((math.cos(bobPhase))) - 0.64
            v426 += Vector3.new((math.sin(bobPhase) * v17.bobX) * bobAmount, (-v430 * v17.bobY) * bobAmount, 0)
            v427 += Vector3.new((v430 * v17.bobPitch) * bobAmount, 0, (math.sin(bobPhase) * v17.bobRoll) * bobAmount) * 0.017453292519943295
        end
    end

    local v431 = v426 + Vector3.new(0, spring3.value + (spring5.value * v17.landDist), 0)
    local v432 = v427 + Vector3.new(spring4.value + (spring5.value * 0.12), 0, 0)
    local value3 = spring6.value
    local v434 = v432 + value3
    local v435 = v431 + Vector3.new(-value3.Y * v17.swayShift, value3.X * v17.swayShift, 0) + spring7.value
    local v436 = v434 + spring8.value
    local v437 = v435 + spring9.value
    local v438 = v436 + spring10.value

    if 0 < v380 then
        v437 += Vector3.new(math.sin(now * 84) * v380, math.sin((now * 71) + 1) * v380, 0)
    end

    if 0 < v381 then
        v437 += Vector3.new(math.sin(now * 33) * v381, math.sin((now * 27) + 1) * v381, 0)
    end

    if a355.sliding then
        do
            local slideShake = v17.slideShake
            v437 += Vector3.new(math.sin(now * 53) * slideShake, math.sin((now * 71) + 2) * slideShake, 0)
        end

        v438 += Vector3.new(0, 0, (math.sin(now * 39) * 1.6) * 0.017453292519943295)
    end

    if 0 < v402 then
        v438 += Vector3.new(math.sin(now * 42) * 5, 0, math.sin((now * 33) + 1) * 7) * 0.017453292519943295
        v437 += Vector3.new(0, math.abs((math.sin(now * 21))) * 0.012, 0)
    end

    if 0 < v400 then
        local absoluteValue = math.abs((math.sin((now - v252.useT0) * 9)))
        v437 += Vector3.new(0, absoluteValue * 0.022, -absoluteValue * 0.012)
        v438 += Vector3.new(absoluteValue * 9, 0, 0) * 0.017453292519943295
    end

    do
        local v441, v442

        do
            local v443, v444 = false, false

            if v252.action then
                local v445 = v20[v252.action]
                local v446 = (now - v252.actT0) / v252.actDur

                if v445 then
                    if not (1 <= v446) then
                        v441, v442 = evalKeys(v445.keys, v446)

                        if v445.mirror and v252.actMirror < 0 then
                            v441 = Vector3.new(-v441.X, v441.Y, v441.Z)
                            v442 = Vector3.new(v442.X, -v442.Y, -v442.Z)
                        end

                        v444 = true
                    else
                        v443 = true
                    end
                else
                    v443 = true
                end
            end

            if v443 then
                v252.action = nil
            end

            if v444 then
                v437 += v441
                v438 += v442 * 0.017453292519943295
            end
        end
    end

    local value4 = spring11.value
    local v448 = v437 + Vector3.new(0, value4 * v17.equipDrop, 0)
    local v449 = v438 + Vector3.new((-value4 * v17.equipTilt) * 0.017453292519943295, 0, 0)

    if v252.dropAt then
        local clampedValue15 = math.clamp((now - v252.dropAt) / v17.dropTime, 0, 1)
        local v451 = clampedValue15 * clampedValue15
        v448 += Vector3.new(0, -v17.equipDrop * v451, 0)
        v449 += Vector3.new((-v17.equipTilt * 0.017453292519943295) * v451, 0, 0)
    end

    if 0 < v252.hiddenUntil and v252.hiddenUntil <= now then
        v252.hiddenUntil = 0
        v252.vanishAt = nil

        if v252.action == "throw" or v252.action == "place" then
            v252.action = nil
        end

        if not shown.drawFrom or not shown.clips or not shown.clips.redraw and not shown.clips.draw then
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
    local layerPos = v448 - value5
    local layerRot = v449 - value6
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
            local v458 = v252
            v458.clipT0 -= (4 * clampedValue)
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
            local v460 = now - v252.clipT0

            if clip.rod then
                v252.rodV = evalTrack(clip.rod, v460 / v252.clipScale)
            end

            if clip.string then
                v252.stringV = evalTrack(clip.string, v460 / v252.clipScale)
            end

            if clip.strip then
                v252.stripV = evalTrack(clip.strip, v460 / v252.clipScale)
            end

            do
                if const fx = clip.fx then
                    while v252.clipFx <= #fx and fx[v252.clipFx][1] * v252.clipScale <= v460 do
                        do
                            local v462 = fx[v252.clipFx]
                            local v463 = v462[2]

                            if v463 == "bolt" then
                                v252.boltIn = true
                                v252.boltT0 = now
                            elseif v463 == "half" then
                                v252.hammerTarget = 0.5
                            elseif v463 == "prime" then
                                v252.frizzenTarget = 0
                            elseif v463 == "nock" then
                                v252.nocked = true
                                v252.nockT0 = now
                            elseif v463 == "click" then
                                v252.hammerTarget = 0
                            end

                            table.insert(v252.fxQueue, v463)

                            if type(v462[3]) == "string" then
                                local v464

                                do
                                    local fxQueue = v252.fxQueue
                                    local v466 = v462[3]

                                    if type(v462[4]) == "number" then
                                        v464 = "@" .. v462[4]
                                    else
                                        v464 = ""
                                    end

                                    table.insert(fxQueue, "sfx:" .. v466 .. v464)
                                end
                            end
                        end

                        do
                            local v467 = v252
                            v467.clipFx += 1
                        end
                    end
                end
            end

            do
                local v468 = BladeClips.Eval(clip, v252.clipFrom, v460, v252.clipScale, restFrame, v252.clipFromVel)
                local v469 = clip.release * v252.clipScale <= v460

                if v469
                    and not v252.dropAt
                    and v252.use
                    and (v252.clipName == "use_in" or v252.clipName == "use_loop")
                    and startClip("use_loop", nil, v468)
                then
                    lastFrame2 = v468
                elseif v469
                    and not v252.dropAt
                    and v252.parry
                    and (v252.clipName == "parry_in" or v252.clipName == "parry_hold")
                    and startClip("parry_hold", nil, v468)
                then
                    lastFrame2 = v468
                elseif v469 or v252.dropAt then
                    spring12:Snap(v468.Position - restFrame.Position)
                    spring12.target = Vector3.new(0, 0, 0)

                    do
                        local v470, v471 = (v468.Rotation * restFrame.Rotation:Inverse()):ToAxisAngle()
                        spring15:Snap(v470 * v471)
                    end

                    spring15.target = Vector3.new(0, 0, 0)

                    if not v252.dropAt then
                        local v472 = BladeClips.Eval(clip, v252.clipFrom, math.max(0, v460 - 0.004166666666666667), v252.clipScale, restFrame, v252.clipFromVel)
                        spring12.velocity = (v468.Position - v472.Position) / 0.004166666666666667 + (clip.vel
                            or Vector3.new(0, 0, 0))
                        local v473, v474 = (v468.Rotation * v472.Rotation:Inverse()):ToAxisAngle()
                        spring15.velocity = v473 * math.min(v474 / 0.004166666666666667, 20)
                    end

                    v252.clip = nil
                    v252.clipName = nil
                    lastFrame2 = restFrame
                else
                    lastFrame2 = v468
                end
            end
        else
            lastFrame2 = restFrame
        end
    end

    do
        local value7, value8

        do
            local v477 = false

            if not v252.clip then
                spring12:Update(clampedValue)
                spring15:Update(clampedValue)
                value7 = spring12.value
                value8 = spring15.value

                if 1e-05 < value7.Magnitude then
                    v477 = true
                elseif 1e-05 < value8.Magnitude then
                    v477 = true
                end
            end

            if v477 then
                local v478

                if not (1e-06 < value8.Magnitude) then
                    v478 = CFrame.identity
                else
                    v478 = CFrame.fromAxisAngle(value8.Unit, value8.Magnitude)
                end

                lastFrame2 = CFrame.new(restFrame.Position + value7) * v478 * restFrame.Rotation
            end
        end
    end

    do
        local lastFrame = v252.lastFrame

        if lastFrame and 0 < clampedValue then
            do
                local function cap(a481, a482)
                    --[[
                      name: cap
                      line: 1877
                    ]]
                    if a482 < a481.Magnitude then
                        return a481.Unit * a482
                    end

                    return a481
                end
            end

            local rawVel = {}
            local v484 = (lastFrame2.Position - lastFrame.Position) / clampedValue
            rawVel.pos = if 25 < v484.Magnitude then v484.Unit * 25 else v484

            do
                local v485 = (lastFrame2.UpVector - lastFrame.UpVector) / clampedValue
                rawVel.tip = if 40 < v485.Magnitude then v485.Unit * 40 else v485
            end

            do
                local v486 = (lastFrame2.LookVector - lastFrame.LookVector) / clampedValue
                rawVel.edge = if 40 < v486.Magnitude then v486.Unit * 40 else v486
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
            v252.spinA = (v252.spinA + (((clampedValue * 2) * math.pi) * 4)) % math.tau
        end

        lastFrame2 *= CFrame.Angles(0, v252.spinA, 0)
    end

    do
        local frame = CFrame.new(lastFrame2.Position + layerPos) * CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z) * lastFrame2.Rotation

        if const wall = a355.wall then
            local v489

            do
                local v490 = 0
                v489 = v490

                for _, corner in shown.corners do
                    v489 = math.max(v489, -frame:PointToWorldSpace(corner).Z)
                end
            end

            do
                local v493 = wall - 0.12

                if v493 < v489 then
                    v252.wallPush = math.min(v489 - v493, (math.max(0, -frame.Position.Z - 0.28)))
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

    if a355.offHandOut ~= true then
        if a355.offHandOut == false and v252.leftOut and (v252.leftSeenOut or 1 < now - v252.leftOutAt) then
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
        local v494, leftLast, leftVel, v497, v498, v499
        local pos
        local leftLast2
        local v502, v503, v504, v505, v506, v507, v508, v509, v510 = false, false, false, false, false, false, false, false, false

        if shown.leftFist then
            if v252.leftOut then
                v252.leftFrame = nil
            else
                v502 = true
            end
        else
            v502 = true
        end

        if v502 then
            if shown.leftFist then
                leftLast2 = restFrame

                if const clip = v252.clip then
                    if clip.left then
                        v494 = clip.leftClip

                        if not v494 then
                            v494 = {keys = clip.left, contact = clip.contact, release = clip.release, eyeRoll = clip.eyeRoll}
                            clip.leftClip = v494
                        end

                        v503 = true
                    else
                        v504 = true
                    end
                else
                    v504 = true
                end
            else
                v252.leftFrame = nil
            end
        end

        if v503 then
            leftLast2 = BladeClips.Eval(v494, v252.leftFrom, now - v252.clipT0, v252.clipScale, restFrame, v252.leftFromVel)
            v504 = true
        end

        if v504 then
            leftLast = v252.leftLast

            if leftLast then
                if not (0 < clampedValue) then
                    v506 = true
                else
                    do
                        local function cap(a513, a514)
                            --[[
                              name: cap
                              line: 1951
                            ]]
                            if a514 < a513.Magnitude then
                                return a513.Unit * a514
                            end

                            return a513
                        end
                    end

                    leftVel = {}
                    v497 = (leftLast2.Position - leftLast.Position) / clampedValue

                    if not (25 < v497.Magnitude) then
                        pos = v497
                    else
                        pos = v497.Unit * 25
                    end

                    v505 = true
                end
            else
                v506 = true
            end
        end

        if v505 then
            do
                local edge
                local tip
                leftVel.pos = pos
                v498 = (leftLast2.UpVector - leftLast.UpVector) / clampedValue

                if not (40 < v498.Magnitude) then
                    tip = v498
                else
                    tip = v498.Unit * 40
                end

                leftVel.tip = tip
                v499 = (leftLast2.LookVector - leftLast.LookVector) / clampedValue

                if not (40 < v499.Magnitude) then
                    edge = v499
                else
                    edge = v499.Unit * 40
                end

                leftVel.edge = edge
                v252.leftVel = leftVel
            end

            v506 = true
        end

        if v506 then
            v252.leftLast = leftLast2

            do
                local v517 = (now - v252.leftCatchT) / 0.3

                if 0 <= v517 and v517 < 1 then
                    local v518 = v517 - 1
                    local v519 = 1 - ((((2.70158 * v518) * v518) * v518) + 1 + ((1.70158 * v518) * v518))
                    leftLast2 = CFrame.new(leftLast2.Position + (Vector3.new(0.05999999865889549, -0.41999998688697815, 0.03999999910593033) * v519)) * CFrame.fromEulerAnglesYXZ(-0.8726646259971648 * v519, 0, 0.5235987755982988 * v519) * leftLast2.Rotation
                end
            end

            local components, v521, v522, v523, v524, v525, v526, v527, v528, v529, v530, v531 = leftLast2:GetComponents()
            local cframe = CFrame.new(-components, v521, v522, v523, -v524, -v525, -v526, v527, v528, -v529, v530, v531)
            v252.leftFrame = CFrame.new(cframe.Position + layerPos + Vector3.new(0, 0, v252.wallPush)) * CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z) * cframe.Rotation
        end

        do
            local v533 = if v252.vanishAt then v252.vanishAt <= now and now < v252.hiddenUntil else now < v252.hiddenUntil
                and v252.action ~= "throw"
                and v252.action ~= "place"
            if v533 then
                return v448, v449, nil
            end
        end

        if a355.charges then
            if not (a355.charges <= 0) then
                v508 = true
            else
                v252.spent = true

                if v252.vanishAt then
                    if not (now < v252.vanishAt) then
                        v507 = true
                    end
                else
                    v507 = true
                end
            end
        else
            v508 = true
        end

        if v507 then
            return v448, v449, nil
        end

        if v508 and v252.spent then
            v252.spent = false

            if shown.drawFrom then
                if shown.clips then
                    if shown.clips.redraw then
                        v510 = true
                    elseif shown.clips.draw then
                        v510 = true
                    else
                        v509 = true
                    end
                else
                    v509 = true
                end
            else
                v509 = true
            end
        end

        if v509 then
            spring11.value = -1
            spring11.velocity = 0
            spring11.target = 0
        end

        if v510 then
            local pendingDraw

            if shown.clips.redraw then
                pendingDraw = "redraw"
            else
                pendingDraw = "draw"
            end

            v252.pendingDraw = pendingDraw
        end

        return v448, v449, shown
    end
end

local v535 = nil
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.RespectCanCollide = true
local character = nil
local v538 = {}
local v539 = {}
local v540 = {}
local v541 = {}
local v542 = {}
local v543 = {}

local function drawBlade(a545, cframe: CFrame?, a547: number, a548)
    --[[
      name: drawBlade
      line: 2017
      upvalues:
        BladeSmear (copy, index: 1)
        v252 (copy, index: 2)
        v17 (copy, index: 3)
        BladeClips (copy, index: 4)
        v541 (copy, index: 5)
        v542 (copy, index: 6)
        v543 (copy, index: 7)
        v538 (copy, index: 8)
        v539 (copy, index: 9)
        v540 (copy, index: 10)
    ]]
    BladeSmear.Follow(cframe)
    local frame = v252.frame

    if v252.spark then
        v252.spark = false

        if frame then
            BladeSmear.Spark(a545, cframe, Vector3.new(frame.X, frame.Y, frame.Z * a547) + (frame.UpVector * (a548.bladeLen * 0.55)))
        end
    end

    local clip = v252.clip
    local v551 = if clip then clip.smear else nil

    if not clip or not v551 then
        BladeSmear.Hide()
        return
    end

    local clipScale = v252.clipScale
    local v553 = v252.now - v252.clipT0
    local v554 = v551[1] * clipScale
    local v555 = v551[2] * clipScale
    local v556 = v17.smearLen * clipScale
    local v557 = math.min(v553, v555)
    local v558 = math.max(v554, v553 - v556)

    if v557 - v558 < 0.004 then
        BladeSmear.Hide()
        return
    end

    local v559 = not (v555 < v553) and 1 or math.clamp(1 - ((v553 - v555) / v556), 0, 1)
    local segments = BladeSmear.SEGMENTS
    local v561 = v252.layerPos + Vector3.new(0, 0, v252.wallPush)
    local layerRot = v252.layerRot
    local v563 = CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z)
    local v564 = v17.smearAlong[a548.kind]

    for index = 0, segments do
        local v566 = BladeClips.Eval(clip, v252.clipFrom, v558 + (((v557 - v558) * index) / segments), clipScale, v252.restFrame, v252.clipFromVel)
        local v567 = v566.Position + v561
        v541[index + 1] = Vector3.new(v567.X, v567.Y, v567.Z * a547)

        if v564 then
            local v568 = index + 1
            v541[v568] += (v563 * v566.UpVector * (a548.bladeLen * v564.root))
            v542[index + 1] = v563 * v566.LookVector
        else
            v542[index + 1] = v563 * v566.UpVector
        end
    end

    local v569 = v17.smearItem[a548.id] or v17.smear[a548.kind] or v17.smear.Sword

    for v570, v571 in v569 do
        if BladeSmear.LAYERS < v570 then
            break
        end

        local v572 = a548.bladeLen * v571.at
        local v573 = a548.bladeLen * v571.width * (clip.smearWidth or 1)

        for index = 1, segments + 1 do
            v543[index] = v541[index] + (v542[index] * v572)
        end

        for index = 1, segments + 1 do
            local v576 = v543[math.min(segments + 1, index + 1)] - v543[math.max(1, index - 1)]
            local v577 = v542[index]
            local v578 = v576 - v577 * v576:Dot(v577)

            if v578.Magnitude < 1e-05 then
                v578 = v577:Cross(Vector3.new(0, 0, 1))
            end

            v538[index] = CFrame.fromMatrix(v543[index], v578.Unit, v577)
            local v579 = (index - 1) / segments
            v539[index] = v573 * (0.3 + (0.7 * v579))
            v540[index] = 1 - (((1 - v571.alpha) * (v579 ^ 1.4)) * v559)
        end

        BladeSmear.Draw(a545, cframe, v570, v538, v539, v540, v571.color)
    end
end

local v580 = {}
local v581 = nil

local function arrowFor(childName, a584: number)
    --[[
      name: arrowFor
      line: 2091
      upvalues:
        v580 (copy, index: 1)
        replicatedStorage (copy, index: 2)
        viewModels (ref,  index: 3)
    ]]
    local v585 = childName .. ":" .. tostring((a584 or 0.36))

    if const v586 = v580[v585] then
        return v586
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

    local _, v595
    _, v595 = instance2:GetBoundingBox()
    instance2:ScaleTo((math.clamp((a584 or 0.36) / math.max(v595.X, v595.Y, v595.Z, 0.05), 0.005, 1)))
    instance2.Name = "TribesViewArrow_" .. childName
    v595 = instance2:GetBoundingBox()
    local v596 = {model = instance2, centre = instance2:GetPivot():ToObjectSpace(v595)}
    v580[v585] = v596

    return v596
end

local function drawBolt(parent, cframe: CFrame?, a600)
    --[[
      name: drawBolt
      line: 2143
      upvalues:
        v252 (copy, index: 1)
        arrowFor (copy, index: 2)
    ]]
    if a600.kind ~= "Crossbow" or not v252.boltIn or not v252.frame or not a600.muzzle then
        return nil
    end

    local v601 = arrowFor("Bolt", 0.347)
    if not v601 then
        return nil
    end

    local frame = v252.frame
    local lookVector = frame.LookVector
    local objectSpaceWorldPosition = cframe:PointToObjectSpace(a600.muzzle.WorldPosition)
    local clampedValue = math.clamp((v252.now - v252.boltT0) / 0.1, 0, 1)
    local v606 = objectSpaceWorldPosition - lookVector * (0.1735 + (0.24 * (1 - (clampedValue * clampedValue * (3 - (clampedValue * 2))))))
    v601.model:PivotTo(cframe * (CFrame.lookAt(v606, v606 + lookVector, frame.UpVector) * v601.centre:Inverse()))

    if v601.model.Parent ~= parent then
        v601.model.Parent = parent
    end

    return v601.model
end

local v607 = {thick = 0.0035, ring = 0.02, ringHz = 18, ringTime = 0.15, color = Color3.fromRGB(196, 180, 140)}
local v608 = {}

local function stringPart(key)
    --[[
      name: stringPart
      line: 2168
      upvalues:
        v608 (copy, index: 1)
        v607 (copy, index: 2)
    ]]
    local v611 = v608[key]
    if not v611 then
        v611 = Instance.new("Part")
        v611.Name = "TribesViewString"
        v611.Anchored = true
        v611.CanCollide = false
        v611.CanQuery = false
        v611.CanTouch = false
        v611.CastShadow = false
        v611.Material = Enum.Material.SmoothPlastic
        v611.Color = v607.color
        v611.Size = Vector3.new(v607.thick, v607.thick, 0.1)
        v608[key] = v611
    end

    return v611
end

local v612 = {}

local function hideStrings()
    --[[
      name: hideStrings
      line: 2187
      upvalues:
        v612 (copy, index: 1)
    ]]
    for v614 in v612 do
        v614.Parent = nil
    end

    table.clear(v612)
end

local function drawArrow(parent, cframe: CFrame?, a618: number, a619)
    --[[
      name: drawArrow
      line: 2194
      upvalues:
        v252 (copy, index: 1)
        arrowFor (copy, index: 2)
        viewModels (ref,  index: 3)
        drawBolt (copy, index: 4)
        v581 (ref,  index: 5)
        v612 (copy, index: 6)
        v608 (copy, index: 7)
        v607 (copy, index: 8)
    ]]
    local v620
    local bow = a619.bow
    local v622 = a619.kind == "Bow" and a619.cfg.stock ~= nil and v252.nocked and v252.frame ~= nil

    if v622 then
        local v623 = viewModels and viewModels:FindFirstChild("Arrow") and "ViewArrow" or v252.arrowKind
        v620 = arrowFor(v623, 0.36)
    else
        v620 = nil
    end

    local v624 = if v620 then v620.model else drawBolt(parent, cframe, a619)

    if v624 ~= v581 then
        if v581 then
            v581.Parent = nil
        end

        v581 = v624
    end

    local frame = v252.frame
    if not frame then
        for v626 in v612 do
            v626.Parent = nil
        end

        table.clear(v612)

        return
    end

    local v627
    local viewStrings = a619.viewStrings
    local viewStringBase = a619.viewStringBase
    local v630 = {}

    local function stringHalf(viewStringKey, worldSpacePoint, worldSpacePoint2, a635: number)
        --[[
          name: stringHalf
          line: 2216
          upvalues:
            cframe (copy, index: 1)
            viewStrings (copy, index: 2)
            viewStringBase (copy, index: 3)
            v608 (copy, index: 4)
            v607 (copy, index: 5)
            parent (copy, index: 6)
            v630 (copy, index: 7)
            v612 (copy, index: 8)
        ]]
        local v636
        local v637 = math.max((worldSpacePoint2 - worldSpacePoint).Magnitude, 0.001)
        local cFrame = cframe * CFrame.lookAt((worldSpacePoint + worldSpacePoint2) * 0.5, worldSpacePoint2)

        if viewStrings and viewStringBase then
            v636 = viewStrings[viewStringKey]
            local v639 = a635 / math.max(viewStringBase.Y, 1e-04)
            v636.Size = Vector3.new(v637, a635, viewStringBase.Z * v639)
            v636.CFrame = cFrame * CFrame.Angles(0, -1.5707963267948966, 0)
        else
            local v640 = v608[viewStringKey]
            if not v640 then
                v640 = Instance.new("Part")
                v640.Name = "TribesViewString"
                v640.Anchored = true
                v640.CanCollide = false
                v640.CanQuery = false
                v640.CanTouch = false
                v640.CastShadow = false
                v640.Material = Enum.Material.SmoothPlastic
                v640.Color = v607.color
                v640.Size = Vector3.new(v607.thick, v607.thick, 0.1)
                v608[viewStringKey] = v640
            end

            v640.Size = Vector3.new(a635, a635, v637)
            v640.CFrame = cFrame
            v636 = v640
        end

        if v636.Parent ~= parent then
            v636.Parent = parent
        end

        v630[v636] = true
        v612[v636] = true
    end

    local v641 = CFrame.new(frame.X, frame.Y, frame.Z * a618) * frame.Rotation
    local clampedValue = math.clamp((v252.now - v252.drawT0) / v252.drawTime, 0, 1)
    local v643 = clampedValue * clampedValue * (3 - (clampedValue * 2))
    local v644 = nil

    if bow then
        if v252.draw then
            v627 = bow.nock + Vector3.new(0, 0, 0.12 * v643)
        else
            local v645 = v252.now - v252.drawHold + 0.16
            local x = if 0 <= v645 and v645 < v607.ringTime then v607.ring * math.sin(((v645 * v607.ringHz) * 2) * math.pi) * (1 - (v645 / v607.ringTime)) else 0
            v627 = bow.brace + Vector3.new(x, 0, x * 0.3)
        end

        local worldSpacePoint = v641:PointToWorldSpace(v627)

        for viewStringKey, v649 in {bow.top, bow.bottom} do
            stringHalf(viewStringKey, v641:PointToWorldSpace(v649), worldSpacePoint, v607.thick)
        end
    elseif a619.xbow then
        local v650
        local xbow = a619.xbow
        local clampedValue2 = math.clamp(v252.stringV, 0, 1)
        local v653 = v252.now - v252.stringT0
        local v654 = xbow.brace - xbow.nut
        local v655 = v654:Cross(xbow.right - xbow.left)

        if not (1e-06 < v655.Magnitude) then
            v650 = Vector3.new(0, 1, 0)
        else
            v650 = v655.Unit
        end

        local v656 = if 0 <= v653 and v653 < 0.15 then math.cos(((v653 * 18) * 2) * math.pi) * 0.012 * (1 - (v653 / 0.15)) else 0
        local worldSpacePoint = v641:PointToWorldSpace(xbow.nut + (v654 * clampedValue2) + (v650 * v656))

        for viewStringKey, v659 in {xbow.left, xbow.right} do
            stringHalf(viewStringKey, v641:PointToWorldSpace(v659), worldSpacePoint, v607.thick * 1.5)
        end

        v627 = v644
    else
        for v660 in v612 do
            v660.Parent = nil
        end

        table.clear(v612)
        v627 = v644
    end

    for v661 in v612 do
        if not v630[v661] then
            v661.Parent = nil
            v612[v661] = nil
        end
    end

    if not v620 or not v624 then
        return
    end

    local v662, v663
    local clampedValue3 = math.clamp((v252.now - v252.nockT0) / 0.1, 0, 1)
    local v665 = 1 - clampedValue3 * clampedValue3 * (3 - (clampedValue3 * 2))

    if bow and v627 then
        v662 = v641:PointToWorldSpace(v627 + Vector3.new(0, -0.07 * v665, 0))
        v663 = (v641:PointToWorldSpace(bow.rest) - v662).Unit
    else
        local z = a619.brace - 0.005 + 0.12 * v643
        v662 = v641 * Vector3.new(-0.012, -0.07 * v665, z)
        v663 = frame.LookVector
    end

    v252.arrowTip = v662 + (v663 * 0.36)

    if not (v620.centre.Position.Z < 0) or not viewModels or not viewModels:FindFirstChild("Arrow") then
        local v667 = v662 + v663 * 0.18
        v624:PivotTo(cframe * (CFrame.lookAt(v667, v667 + v663, frame.UpVector) * v620.centre:Inverse()))
    else
        v624:PivotTo(cframe * CFrame.lookAt(v662, v662 + v663, frame.UpVector))
    end

    if v624.Parent ~= parent then
        v624.Parent = parent
    end
end

local v668 = {fire_bomb = true}

local function itemPoint(cframe: CFrame?, a671, a672: string)
    --[[
      name: itemPoint
      line: 2310
      upvalues:
        v252 (copy, index: 1)
    ]]
    local v673
    local v674
    local v675 = v252.frame or CFrame.identity

    if a672 ~= "tip" then
        v673 = a671.muzzle
    else
        v673 = a671.tipAtt or a671.muzzle
    end

    local v676 = if a671.gripAtt then a671.gripAtt.WorldPosition else a671.model:GetPivot().Position
    local v677 = if v673 then v673.WorldPosition else v676
    local objectSpacePoint = cframe:PointToObjectSpace(v677)

    if a671.cfg.act == "gun" or a672 == "barrel" then
        v674 = v675.LookVector
    else
        local objectSpacePoint2 = cframe:PointToObjectSpace(v676)
        v674 = if 0.001 < (objectSpacePoint - objectSpacePoint2).Magnitude then (objectSpacePoint - objectSpacePoint2).Unit else v675.LookVector
    end

    return CFrame.lookAt(objectSpacePoint, objectSpacePoint + v674)
end

local v680 = {Spear = true, Gauntlets = true, Hatchets = true}

local function drawStreak(a682: number, a683)
    --[[
      name: drawStreak
      line: 2331
      upvalues:
        v252 (copy, index: 1)
        v680 (copy, index: 2)
        ViewFx (copy, index: 3)
        BladeClips (copy, index: 4)
    ]]
    local clip = v252.clip
    local v685 = if clip then clip.smear else nil

    if v680[a683.kind] and clip and v685 then
        if a683.tipCanon then
            local clipScale = v252.clipScale
            local v687 = v252.now - v252.clipT0

            if v687 < v685[1] * clipScale or (v685[2] * clipScale) + 0.035 < v687 then
                ViewFx.Streak(nil, nil)
                return
            end

            local v688
            local v689
            local v690 = v252.layerPos + Vector3.new(0, 0, v252.wallPush)
            local layerRot = v252.layerRot
            local v692 = CFrame.fromEulerAnglesYXZ(layerRot.X, layerRot.Y, layerRot.Z)
            local leftClip = clip.leftClip
            local v694 = clip.smearLeft == true and a683.leftFist ~= nil and leftClip ~= nil

            local function tipAt(a696: number)
                --[[
                  name: tipAt
                  line: 2348
                  upvalues:
                    v694 (copy, index: 1)
                    BladeClips (copy, index: 2)
                    leftClip (copy, index: 3)
                    v252 (copy, index: 4)
                    clipScale (copy, index: 5)
                    v690 (copy, index: 6)
                    a683 (copy, index: 7)
                    a682 (copy, index: 8)
                    v692 (copy, index: 9)
                    clip (copy, index: 10)
                ]]
                if v694 then
                    local v697 = BladeClips.Eval(leftClip, v252.leftFrom, a696, clipScale, v252.restFrame, v252.leftFromVel)
                    local components, v699, v700, v701, v702, v703, v704, v705, v706, v707, v708, v709 = v697:GetComponents()
                    local cframe = CFrame.new(-components, v699, v700, v701, -v702, -v703, -v704, v705, v706, -v707, v708, v709)
                    local v711 = cframe.Position + v690
                    local tipCanon = a683.tipCanon

                    return Vector3.new(v711.X, v711.Y, v711.Z * a682) + (v692 * cframe.Rotation):VectorToWorldSpace((Vector3.new(-tipCanon.X, tipCanon.Y, tipCanon.Z)))
                end

                local v713 = BladeClips.Eval(clip, v252.clipFrom, a696, clipScale, v252.restFrame, v252.clipFromVel)
                local v714 = v713.Position + v690

                return Vector3.new(v714.X, v714.Y, v714.Z * a682) + (v692 * v713.Rotation):VectorToWorldSpace(a683.tipCanon)
            end

            local v715 = math.min(v687, v685[2] * clipScale)
            local v716 = math.max(v685[1] * clipScale, v687 - 0.035)
            local streak = ViewFx.Streak
            local v718 = tipAt(v716)
            local v719 = tipAt(v715)

            if v685[2] * clipScale < v687 then
                v688 = 1 - (v687 - (v685[2] * clipScale)) / 0.035
            else
                v688 = 1
            end

            if a683.kind ~= "Gauntlets" then
                v689 = if a683.kind == "Hatchets" then a683.cfg.len * 0.45 else nil
            else
                v689 = a683.cfg.len * 0.2
            end

            streak(v718, v719, v688, v689)

            return
        end
    end

    ViewFx.Streak(nil, nil)
end

local function viewEffects(a721, cframe: CFrame?, a723)
    --[[
      name: viewEffects
      line: 2365
      upvalues:
        ViewFx (copy, index: 1)
        v252 (copy, index: 2)
        itemPoint (copy, index: 3)
        v17 (copy, index: 4)
        v581 (ref,  index: 5)
        Sfx (copy, index: 6)
        v668 (copy, index: 7)
    ]]
    ViewFx.Follow(a721, cframe)
    local fxQueue = v252.fxQueue

    if 0 < #fxQueue then
        local _, _, _

        for _, text in fxQueue do
            if text == "muzzle" then
                local play = ViewFx.Play
                local cframe2 = itemPoint(cframe, a723, "barrel")
                play("muzzle", cframe2, {style = (a723.kind ~= "Blunderbuss"
                    and (a723.kind ~= "Pistol" and "musket" or "pistol"))
                    or "blunderbuss"})
            elseif text ~= "pan" then
                if text == "headglint" or text == "rimspark" then
                    local v732
                    local v733 = v252.frame or CFrame.identity
                    local v734 = if a723.gripAtt then cframe:PointToObjectSpace(a723.gripAtt.WorldPosition) else v733.Position
                    local upVector = v733.UpVector
                    local v736 = if text == "headglint" then a723.bladeLen * 0.85 else a723.cfg.len * 0.8
                    local v737 = v734 + upVector * v736
                    local v738 = v17.smearAlong[a723.kind]

                    if text == "headglint" and v738 then
                        v737 = v734 + (v733.UpVector * (a723.bladeLen * v738.root)) + v733.LookVector * (a723.bladeLen * 0.3)
                    end

                    local v739 = math.tan(math.rad(a721.FieldOfView) / 2)
                    local v740 = a721.ViewportSize.X / math.max(a721.ViewportSize.Y, 1)
                    v732 = v737

                    for _ = 1, 6 do
                        local v742 = -v732.Z

                        if 0.05 < v742
                            and math.abs(v732.X / ((v742 * v739) * v740)) < 0.9
                            and math.abs(v732.Y / (v742 * v739)) < 0.9
                        then
                            break
                        end

                        v732 = v734 + (v732 - v734) * 0.8
                    end

                    local v743 = v732.Unit * math.min(v732.Magnitude - 0.03, 0.5)
                    ViewFx.Play(((text == "headglint" and (v738 and "flare" or "glint")) or "block_spark"), CFrame.lookAt(v743, v743 + v733.UpVector))
                elseif text == "fullglint" then
                    local v744 = v252.frame or CFrame.identity
                    local v745 = if a723.gripAtt then cframe:PointToObjectSpace(a723.gripAtt.WorldPosition) else v744.Position
                    local lookVector = v744.LookVector
                    local v747 = if a723.cfg.stock == nil then a723.cfg.len * 0.5 else 0.288 - a723.brace
                    local v748 = v745 + lookVector * v747

                    if a723.cfg.stock ~= nil and v252.arrowTip and v581 and v581.Parent then
                        v748 = v252.arrowTip
                    elseif a723.cfg.stock == nil and a723.arrowTip then
                        v748 = cframe:PointToObjectSpace(a723.arrowTip.WorldPosition)
                    end

                    ViewFx.Play("glint", CFrame.lookAt(v748, v748 + v744.LookVector))
                elseif text ~= "bolt" then
                    if string.sub(text, 1, 4) == "sfx:" then
                        if not v252.sim then
                            local v749
                            local v750, v751 = string.match(text, "^sfx:([^@]+)@?(.*)$")
                            local play = Sfx.Play
                            local v753 = v750 or string.sub(text, 5)

                            if tonumber(v751) then
                                v749 = {pitch = tonumber(v751)}
                            else
                                v749 = nil
                            end

                            play(v753, nil, v749)
                        end
                    elseif text == "click" and a723.pan then
                        local objectSpaceWorldPosition = cframe:PointToObjectSpace(a723.pan.WorldPosition)
                        ViewFx.Play("click", CFrame.lookAt(objectSpaceWorldPosition, objectSpaceWorldPosition + Vector3.new(0, 1, 0)))
                    elseif text == "twang"
                        or text == "snap"
                        or text == "powder"
                        or text == "puff"
                        or text == "click"
                        or text == "ring"
                    then
                        ViewFx.Play(text, itemPoint(cframe, a723, "muzzle"))
                    elseif text == "sparkle" then
                        local play = ViewFx.Play
                        local v756 = a723.id ~= "healing_tonic" and "sparkle" or "gold"
                        play(v756, itemPoint(cframe, a723, "tip"))
                    elseif text == "crumbs" and a723.id == "healing_tonic" then
                        ViewFx.Play("crumbs", itemPoint(cframe, a723, "tip"))
                        v252.bite += 1

                        if v252.bite % 2 == 1 then
                            ViewFx.Play("gold", itemPoint(cframe, a723, "tip"))
                        end
                    elseif text == "knock" then
                        local position = itemPoint(cframe, a723, "tip").Position
                        ViewFx.Play("flare", CFrame.new(0, position.Y, position.Z))
                    elseif text ~= "beat" then
                        ViewFx.Play(text, itemPoint(cframe, a723, "tip"))
                    end
                else
                    ViewFx.Play("glint", itemPoint(cframe, a723, "muzzle"))
                end
            else
                local v758 = v252.frame or CFrame.identity
                local v759 = if a723.gripAtt then cframe:PointToObjectSpace(a723.gripAtt.WorldPosition) else v758.Position
                local v760 = if a723.pan then cframe:PointToObjectSpace(a723.pan.WorldPosition) else v759 + (v758.UpVector * 0.035) + v758.LookVector * 0.05
                ViewFx.Play("pan", CFrame.lookAt(v760, v760 + v758.UpVector))
            end
        end

        table.clear(fxQueue)
    end

    if a723.cfg.act == "gun" then
        ViewFx.Track("muzzle", itemPoint(cframe, a723, "barrel"))
    end

    local v761 = v668[a723.id] == true

    if v761 ~= v252.embers then
        v252.embers = v761
        ViewFx.Play("embers", itemPoint(cframe, a723, "tip"), {on = v761})
    end

    if v761 then
        ViewFx.Track("embers", itemPoint(cframe, a723, "tip"))
    end

    local fuse = a723.id ~= "smoke_bomb" and 0 or v252.wind and 2 or 1

    if fuse ~= v252.fuse then
        v252.fuse = fuse
        local play = ViewFx.Play
        local cframe3 = itemPoint(cframe, a723, "tip")
        play("fuse", cframe3, {on = 0 < fuse, rate = fuse * 18})
    end

    if 0 < fuse then
        ViewFx.Track("fuse", itemPoint(cframe, a723, "tip"))
    end
end

local function place(parent, cframe: CFrame?, a768, a769, a770, a771)
    --[[
      name: place
      line: 2470
      upvalues:
        v535 (ref,  index: 1)
        BladeSmear (copy, index: 2)
        v612 (copy, index: 3)
        v581 (ref,  index: 4)
        v252 (copy, index: 5)
        ViewFx (copy, index: 6)
        v17 (copy, index: 7)
        spring13 (copy, index: 8)
        spring14 (copy, index: 9)
        drawBlade (copy, index: 10)
        drawArrow (copy, index: 11)
        viewEffects (copy, index: 12)
        drawStreak (copy, index: 13)
    ]]
    local v772 = if a771 then a771.model else nil

    if v772 ~= v535 then
        if v535 then
            v535.Parent = nil
        end

        v535 = v772
    end

    if a771 and v772 then
        local v773
        local v774 = math.tan((v17.fovRef * 0.5) * 0.017453292519943295) / math.tan((math.clamp(a768, 20, 110) * 0.5) * 0.017453292519943295)
        v773 = if const frame = v252.frame then (cframe * CFrame.new(frame.X, frame.Y, frame.Z * v774)) * frame.Rotation * a771.norm else cframe * CFrame.new(a769.X, a769.Y, a769.Z * v774) * CFrame.fromEulerAnglesYXZ(a770.X, a770.Y, a770.Z) * a771.style
        v772:PivotTo(v773 * a771.gripInv * a771.pivotRel)

        if const leftFist = a771.leftFist then
            if const leftFrame = v252.leftFrame then
                local part = leftFist.part
                local v779 = cframe * CFrame.new(leftFrame.X, leftFrame.Y, leftFrame.Z * v774) * leftFrame.Rotation
                local components, v781, v782, v783, v784, v785, v786, v787, v788, v789, v790, v791 = a771.norm:GetComponents()
                part.CFrame = v779 * CFrame.new(-components, v781, v782, v783, -v784, -v785, -v786, v787, v788, -v789, v790, v791) * leftFist.rel
                leftFist.part.LocalTransparencyModifier = 0

                for _, v793 in leftFist.extra do
                    v793.part.CFrame = leftFist.part.CFrame * v793.rel
                    v793.part.LocalTransparencyModifier = 0
                end
            else
                leftFist.part.LocalTransparencyModifier = 1

                for _, v795 in leftFist.extra do
                    v795.part.LocalTransparencyModifier = 1
                end
            end
        end

        if const inlay = a771.inlay then
            local inlayLvl = v252.draw and (v252.drawFull and 3 or v252.drawHalf and 2 or 1) or 0

            if inlayLvl ~= v252.inlayLvl then
                local color = if inlay.sa then inlay.sa.Color else inlay.part.Color
                v252.inlayFrom, v252.inlayLvl, v252.inlayT0 = color, inlayLvl, v252.now
            end

            local v799 = inlay.sa
                and {[0] = inlay.rest, Color3.new(0.42, 0.42, 0.42), Color3.new(0.68, 0.68, 0.68), Color3.new(1, 1, 1)}
                or {[0] = inlay.rest, Color3.fromRGB(60, 90, 92), Color3.fromRGB(95, 150, 152), Color3.fromRGB(140, 205, 206)}
            local color = v252.inlayFrom:Lerp(v799[inlayLvl], (math.clamp((v252.now - v252.inlayT0) / 0.05, 0, 1)))

            if inlay.sa then
                inlay.sa.Color = color
            else
                inlay.part.Color = color
            end
        end

        if const strip = a771.strip then
            local stripV = v252.stripV
            strip.part.Size = Vector3.new(strip.size.X, strip.size.Y * stripV, strip.size.Z)
            strip.part.CFrame = a771.handle.CFrame * strip.rest * CFrame.new(0, (-strip.size.Y * (stripV - 1)) / 2, 0)
        end

        if a771.stone then
            local v803 = false

            if v252.looseAt ~= nil then
                v803 = false
                local now = v252.now

                if v252.looseAt <= now then
                    v803 = v252.now < v252.looseAt + 0.38
                end
            end

            a771.stone.LocalTransparencyModifier = v803 and 1 or 0
        end

        if const hammer = a771.hammer then
            local v806 = math.clamp(spring13.value, -0.2, 1.25) * hammer.fired * 0.017453292519943295
            local cFrame = a771.handle.CFrame
            hammer.part.CFrame = (cFrame * CFrame.new(hammer.pivot)) * CFrame.fromAxisAngle(hammer.axis, v806) * CFrame.new(-hammer.pivot) * hammer.rest
        end

        if const frizzen = a771.frizzen then
            local v809 = math.clamp(spring14.value, -0.1, 1.2) * frizzen.fired * 0.017453292519943295
            local cFrame = a771.handle.CFrame
            frizzen.part.CFrame = (cFrame * CFrame.new(frizzen.pivot)) * CFrame.fromAxisAngle(frizzen.axis, v809) * CFrame.new(-frizzen.pivot) * frizzen.rest
        end

        local boundingBox, v812, position
        local v814
        local v815
        local v816, v817, v818, v819, v820, v821 = false, false, false, false, false, false

        if const rod = a771.rod then
            local rodV = v252.rodV
            local cFrame = a771.handle.CFrame

            if not (rodV <= 1.5) then
                local v825 = (rodV - 2) * rod.len
                rod.part.CFrame = cFrame * CFrame.fromMatrix(rod.muzzle + (rod.fwd * (v825 - (rod.len * 0.5))), -rod.fwd, rod.up)
            else
                rod.part.CFrame = cFrame * CFrame.new(rod.fwd * (math.min(rodV, 1) * 1.3 * rod.len)) * rod.rest
            end
        end

        if v772.Parent ~= parent then
            v772.Parent = parent
        end

        if v17.smearItem[a771.id] then
            v816 = true
        elseif v17.smear[a771.kind] then
            v816 = true
        else
            BladeSmear.Hide()
        end

        if v816 then
            drawBlade(parent, cframe, v774, a771)
        end

        drawArrow(parent, cframe, v774, a771)
        viewEffects(parent, cframe, a771)
        drawStreak(v774, a771)

        if v252.leftVanishAt then
            if a771.leftFist then
                if v252.leftFrame then
                    v815 = a771.leftFist.part.Position
                else
                    v817 = true
                end
            else
                v817 = true
            end
        else
            v817 = true
        end

        if v817 then
            if v581 then
                if v581.Parent then
                    if a771.kind ~= "Bow" then
                        v819 = true
                    else
                        boundingBox, v812 = v581:GetBoundingBox()
                        position = boundingBox.Position

                        if v252.frame then
                            v814 = cframe:VectorToWorldSpace(v252.frame.LookVector)
                        else
                            v814 = boundingBox.LookVector
                        end

                        v818 = true
                    end
                else
                    v819 = true
                end
            else
                v819 = true
            end
        end

        if v818 then
            v815 = position + v814 * (v812.Z * 0.5)
        end

        if v819 then
            if a771.kind == "Sling" then
                v820 = true
            elseif a771.id ~= "bolas" then
                v821 = true
            else
                v820 = true
            end
        end

        if v820 then
            if a771.tipAtt then
                v815 = a771.tipAtt.WorldPosition
            else
                v821 = true
            end
        end

        if v821 then
            if a771.muzzle then
                v815 = a771.muzzle.WorldPosition
            else
                v815 = v772:GetBoundingBox().Position
            end
        end

        v252.release, v252.releaseT = v815, os.clock()

        return
    end

    BladeSmear.Hide()

    for v826 in v612 do
        v826.Parent = nil
    end

    table.clear(v612)

    if v581 then
        v581.Parent = nil
        v581 = nil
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
      line: 2608
      upvalues:
        v535 (ref,  index: 1)
        v612 (copy, index: 2)
        v581 (ref,  index: 3)
        BladeSmear (copy, index: 4)
        ViewFx (copy, index: 5)
        v252 (copy, index: 6)
    ]]
    if v535 then
        v535.Parent = nil
        v535 = nil
    end

    for v828 in v612 do
        v828.Parent = nil
    end

    table.clear(v612)

    if v581 then
        v581.Parent = nil
        v581 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v252.embers = false
    v252.fuse = 0
end

local frozen = false
local v830 = false
local userInputService = game:GetService("UserInputService")

local function touchPreferred()
    --[[
      name: touchPreferred
      line: 2630
      upvalues:
        userInputService (copy, index: 1)
    ]]
    local success, preferredInput = pcall(
        function()
            --[[
              line: 2631
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput
        end
    )
    return success and typeof(preferredInput) == "EnumItem" and preferredInput.Name == "Touch"
end

local function drawnRootY(a836)
    --[[
      name: drawnRootY
      line: 2637
      upvalues:
        Camera (copy, index: 1)
    ]]
    local success, result = pcall(
        function()
            --[[
              line: 2638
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

    return a836.Position.Y
end

local function liveInput(dt: number)
    --[[
      name: liveInput
      line: 2647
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

    local v845
    local weaponId
    local skinId
    local y
    local v849 = Camera.InFirstPerson and Camera.InFirstPerson() == true
    local tool = character2:FindFirstChildOfClass("Tool")
    local weaponId2 = tool and tool:GetAttribute("WeaponId")
    local skinId2 = tool and tool:GetAttribute("SkinId")
    local v853 = nil

    if type(weaponId2) == "string" then
        local kind = tool and tool:GetAttribute("Kind")

        if type(kind) ~= "string" then
            v853 = Combat.Kind(weaponId2)
        else
            v853 = kind
        end
    end

    local v855 = nil

    if tool then
        local number = tonumber(tool:GetAttribute("MaxCharges")) or 0

        if not (0 < number) then
            v845 = v855
        else
            v845 = tonumber(tool:GetAttribute("Charges"))
        end
    else
        v845 = v855
    end

    local cFrame = camera.CFrame
    local v858 = nil

    if v849 then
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

        v858 = if const raycastResult = workspace:Spherecast(cFrame.Position, 0.15, cFrame.LookVector * 1.8, params) then raycastResult.Distance else nil
    end

    local bobPhase = 0
    local bobAmount = 0

    if Camera.GetViewBob then
        bobPhase, bobAmount = Camera.GetViewBob()
    end

    local v866 = {dt = dt, now = os.clock()}
    local visible = v849 and 0 < humanoid.Health and localPlayer:GetAttribute("ReplayPlaying") ~= true
    v866.visible = visible

    if type(weaponId2) ~= "string" then
        weaponId = nil
    else
        weaponId = weaponId2
    end

    v866.id = weaponId
    v866.kind = v853

    if type(skinId2) ~= "string" then
        skinId = nil
    else
        skinId = skinId2
    end

    v866.skin = skinId
    v866.charges = v845
    v866.cam = cFrame
    v866.fov = camera.FieldOfView
    v866.grounded = humanoid.FloorMaterial ~= Enum.Material.Air

    local success, result = pcall(
        function()
            --[[
              line: 2638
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

    v866.rootY = y
    local sliding = character2:GetAttribute("Sliding") == true
    v866.sliding = sliding
    local aiming = Camera.IsAiming and Camera.IsAiming() == true
    v866.aiming = aiming
    v866.offHandOut = if tool then tool:GetAttribute("Thrown") == true else nil
    v866.bobPhase = bobPhase
    v866.bobAmount = bobAmount
    v866.wall = v858
    local success2, preferredInput = pcall(
        function()
            --[[
              line: 2631
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput
        end
    )
    v866.touch = success2 and typeof(preferredInput) == "EnumItem" and preferredInput.Name == "Touch"
    v866.vel = humanoidRootPart.AssemblyLinearVelocity

    return v866, camera
end

local total = 0
local count = 0
local v876 = 0

local function renderFrame(dt: number)
    --[[
      name: renderFrame
      line: 2716
      upvalues:
        liveInput (copy, index: 1)
        v535 (ref,  index: 2)
        v612 (copy, index: 3)
        v581 (ref,  index: 4)
        BladeSmear (copy, index: 5)
        ViewFx (copy, index: 6)
        v252 (copy, index: 7)
        step (copy, index: 8)
        place (copy, index: 9)
    ]]
    local v879, parent = liveInput(dt)

    if v879 and parent then
        if v879.visible then
            local v881, v882, v883 = step(v879)
            place(parent, v879.cam, v879.fov, v881, v882, v883)

            return
        end

        if not v252.shown and not v535 then
            v252.lastYaw = nil
            v252.lastPitch = nil
            v252.lastRootY = nil

            return
        end

        v252.shown = nil
        v252.wantId = nil
        v252.dropAt = nil

        if v535 then
            v535.Parent = nil
            v535 = nil
        end

        for v884 in v612 do
            v884.Parent = nil
        end

        table.clear(v612)

        if v581 then
            v581.Parent = nil
            v581 = nil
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

    if v535 then
        v535.Parent = nil
        v535 = nil
    end

    for v885 in v612 do
        v885.Parent = nil
    end

    table.clear(v612)

    if v581 then
        v581.Parent = nil
        v581 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v252.embers = false
    v252.fuse = 0
end

local function render(deltaTime: number)
    --[[
      name: render
      line: 2735
      upvalues:
        frozen (ref,  index: 1)
        v830 (ref,  index: 2)
        renderFrame (copy, index: 3)
        total (ref,  index: 4)
        count (ref,  index: 5)
        v876 (ref,  index: 6)
    ]]
    if frozen or v830 then
        return
    end

    local timestamp = os.clock()
    renderFrame(deltaTime)
    local elapsedTime = os.clock() - timestamp
    total += elapsedTime
    count += 1
    v876 = math.max(v876, elapsedTime)
end

function v15.SetExternal(external)
    --[[
      name: SetExternal
      line: 2757
      upvalues:
        v830 (ref,  index: 1)
        resetState (copy, index: 2)
        v252 (copy, index: 3)
        v535 (ref,  index: 4)
        v612 (copy, index: 5)
        v581 (ref,  index: 6)
        BladeSmear (copy, index: 7)
        ViewFx (copy, index: 8)
    ]]
    if v830 == external then
        return
    end

    v830 = external
    resetState()
    v252.shown = nil
    v252.wantId = nil

    if v535 then
        v535.Parent = nil
        v535 = nil
    end

    for v891 in v612 do
        v891.Parent = nil
    end

    table.clear(v612)

    if v581 then
        v581.Parent = nil
        v581 = nil
    end

    BladeSmear.Hide()
    ViewFx.Hide()
    v252.embers = false
    v252.fuse = 0
end

function v15.ReleasePoint()
    --[[
      name: ReleasePoint
      line: 2770
      upvalues:
        v252 (copy, index: 1)
    ]]
    if v252.release and os.clock() - v252.releaseT < 0.5 then
        return v252.release
    end

    return nil
end

function v15.ReleaseDelay()
    --[[
      name: ReleaseDelay
      line: 2776
      upvalues:
        v252 (copy, index: 1)
    ]]
    return if const v892 = v252.vanishAt or v252.looseAt or v252.leftVanishAt then (math.max(0, v892 - os.clock())) else 0
end

function v15.IsExternal()
    --[[
      name: IsExternal
      line: 2781
      upvalues:
        v830 (ref, index: 1)
    ]]
    return v830
end

function v15.ExternalFrame(a893)
    --[[
      name: ExternalFrame
      line: 2786
      upvalues:
        v830 (ref,  index: 1)
        workspace (copy, index: 2)
        v252 (copy, index: 3)
        v535 (ref,  index: 4)
        v612 (copy, index: 5)
        v581 (ref,  index: 6)
        BladeSmear (copy, index: 7)
        ViewFx (copy, index: 8)
        step (copy, index: 9)
        userInputService (copy, index: 10)
        place (copy, index: 11)
    ]]
    if not v830 then
        return
    end

    local camera = workspace.CurrentCamera
    if not camera then
        return
    end

    if a893.visible then
        local cFrame = camera.CFrame
        local v896 = {visible = true, dt = a893.dt, now = os.clock(), id = a893.id, kind = a893.kind, charges = a893.charges, cam = cFrame, fov = camera.FieldOfView, grounded = a893.grounded, rootY = a893.rootY, sliding = a893.sliding, aiming = a893.aiming, bobPhase = a893.bobPhase, bobAmount = a893.bobAmount, wall = a893.wall}
        local success, preferredInput = pcall(
            function()
                --[[
                  line: 2631
                  upvalues:
                    userInputService (copy, index: 1)
                ]]
                return userInputService.PreferredInput
            end
        )
        local touch = success and typeof(preferredInput) == "EnumItem" and preferredInput.Name == "Touch"
        v896.touch = touch
        local v900, v901, v902 = step(v896)
        place(camera, cFrame, camera.FieldOfView, v900, v901, v902)

        return
    end

    if v252.shown or v535 then
        v252.shown = nil
        v252.wantId = nil
        v252.dropAt = nil

        if v535 then
            v535.Parent = nil
            v535 = nil
        end

        for v903 in v612 do
            v903.Parent = nil
        end

        table.clear(v612)

        if v581 then
            v581.Parent = nil
            v581 = nil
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

function v15.ExternalEvent(a904, options)
    --[[
      name: ExternalEvent
      line: 2813
      upvalues:
        v830 (ref,  index: 1)
        v252 (copy, index: 2)
        onEvent (copy, index: 3)
    ]]
    if v830 then
        v252.now = os.clock()
        onEvent(a904, options)
    end
end

local function simulate(options)
    --[[
      name: simulate
      line: 2827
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
    local v908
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
    local v913 = options.events or {}
    local v914 = {}
    local number2 = tonumber(options.speed) or 0
    local bobPhase = 0
    local total = 0
    local v918 = Vector3.new(0, 0, 0)
    local v919 = Vector3.new(0, 0, 0)
    local v920 = -0.8
    v908 = nil

    while v920 <= number + 0.004166666666666667 do
        local grounded = true
        local v922 = 0
        local v923 = options.air or {}

        for _, v925 in v923 do
            if v925[1] <= v920 then
                v922 = v925[2]
                grounded = v925[3]
            end
        end

        total += v922 * 0.016666666666666666

        if 0 <= v920 and grounded then
            bobPhase = (bobPhase + ((((number2 * 0.016666666666666666) / 7) * 2) * math.pi)) % 12.566370614359172
        end

        local bobAmount = if 0 <= v920 and grounded then math.clamp((number2 - 1) / 20, 0, 1.25) else 0
        v252.now = v920 + 1000
        local v927 = v920 + 0.016666666666666666

        if number + 0.004166666666666667 < v927 then
            table.clear(v252.fxQueue)
        end

        for v928, v929 in v913 do
            if not v914[v928] and v929[1] <= v920 then
                v914[v928] = true
                onEvent(v929[2], v929[3])
            end
        end

        local switch = options.switch
        local v931 = if switch and switch[1] <= v920 then switch[2] else id
        local slide = options.slide
        local sliding = slide ~= nil and slide[1] <= v920 and v920 < slide[2]
        local v934 = {dt = 0.016666666666666666, visible = true, charges = nil, now = v920 + 1000, id = v931, kind = Combat.Kind(v931), cam = cFrame}
        local v935 = tonumber(options.fov) or camera.FieldOfView
        v934.fov = v935
        v934.grounded = grounded
        v934.rootY = total
        v934.sliding = sliding
        v934.aiming = options.aiming == true and 0 <= v920
        v934.bobPhase = bobPhase
        v934.bobAmount = bobAmount
        v934.wall = options.wall
        local v918, v919, v936 = step(v934)
        v920 += 0.016666666666666666
        v908 = v936
    end

    local v937 = tonumber(options.fov) or camera.FieldOfView
    place(camera, cFrame, v937, v918, v919, v908)

    return {shown = v908 ~= nil, pos = {v918.X, v918.Y, v918.Z}, rot = {v919.X / 0.017453292519943295, v919.Y / 0.017453292519943295, v919.Z / 0.017453292519943295}}
end

local hasRun = false

function v15.Start()
    --[[
      name: Start
      line: 2897
      upvalues:
        hasRun (ref,  index: 1)
        ViewFx (copy, index: 2)
        replicatedStorage (copy, index: 3)
        weapons (ref,  index: 4)
        viewModels (ref,  index: 5)
        localPlayer (copy, index: 6)
        resetState (copy, index: 7)
        v252 (copy, index: 8)
        v535 (ref,  index: 9)
        v612 (copy, index: 10)
        v581 (ref,  index: 11)
        BladeSmear (copy, index: 12)
        v15 (copy, index: 13)
        frozen (ref,  index: 14)
        v830 (ref,  index: 15)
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
        v876 (ref,  index: 30)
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
              line: 2907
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
                      line: 2914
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
              line: 2918
              upvalues:
                resetState (copy, index: 1)
                v252 (copy, index: 2)
                v535 (ref,  index: 3)
                v612 (copy, index: 4)
                v581 (ref,  index: 5)
                BladeSmear (copy, index: 6)
                ViewFx (copy, index: 7)
            ]]
            resetState()
            v252.shown = nil
            v252.wantId = nil

            if v535 then
                v535.Parent = nil
                v535 = nil
            end

            for v943 in v612 do
                v943.Parent = nil
            end

            table.clear(v612)

            if v581 then
                v581.Parent = nil
                v581 = nil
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
              line: 2925
              upvalues:
                localPlayer (copy, index: 1)
                v15 (copy, index: 2)
                frozen (ref,  index: 3)
                v830 (ref,  index: 4)
                v252 (copy, index: 5)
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
                        function(a951, options)
                            --[[
                              line: 2939
                              upvalues:
                                frozen (ref,  index: 1)
                                v830 (ref,  index: 2)
                                v252 (copy, index: 3)
                                onEvent (copy, index: 4)
                            ]]
                            if not frozen and not v830 then
                                v252.now = os.clock()
                                onEvent(a951, options)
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

        viewModelDebug.OnInvoke = function(a954, options)
            --[[
              line: 2952
              upvalues:
                simulate (copy, index: 1)
                frozen (ref,  index: 2)
                v252 (copy, index: 3)
                ViewFx (copy, index: 4)
                resetState (copy, index: 5)
                v535 (ref,  index: 6)
                v612 (copy, index: 7)
                v581 (ref,  index: 8)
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
                v876 (ref,  index: 20)
            ]]
            if a954 == "Sim" then
                return (simulate(options))
            end

            if a954 == "Live" then
                frozen = false
                v252.sim = false
                ViewFx.Freeze(false)
                resetState()
                v252.shown = nil
                v252.wantId = nil

                if v535 then
                    v535.Parent = nil
                    v535 = nil
                end

                for v956 in v612 do
                    v956.Parent = nil
                end

                table.clear(v612)

                if v581 then
                    v581.Parent = nil
                    v581 = nil
                end

                BladeSmear.Hide()
                ViewFx.Hide()
                v252.embers = false
                v252.fuse = 0

                return true
            end

            if a954 ~= "Tune" then
                if a954 == "Clips" then
                    local v957 = options or {}

                    for _, bladeClipName in {"SWORD", "DAGGER"} do
                        if type(v957[bladeClipName]) == "table" then
                            for v960, v961 in v957[bladeClipName] do
                                BladeClips[bladeClipName][v960] = v961
                            end
                        end
                    end

                    if type(v957.T) == "table" then
                        for v962, v963 in v957.T do
                            v17[v962] = v963
                        end

                        spring12.frequency, spring12.damping = v17.retHz, v17.retDamp
                        spring15.frequency, spring15.damping = v17.retHz, v17.retDamp
                    end

                    return true
                end

                if a954 ~= "ItemClip" then
                    local msPerFrame

                    if a954 ~= "State" then
                        return nil
                    end

                    local v965 = {shown = v252.shown and v252.shown.id, want = v252.wantId, frozen = frozen, action = v252.action, block = v252.block, charge = v252.charge, draw = v252.draw, wind = v252.wind, use = v252.use, reload = v252.reload}
                    v965.parent = v535 and v535.Parent and v535.Parent.Name

                    if not (0 < count) then
                        msPerFrame = 0
                    else
                        msPerFrame = total / count * 1000
                    end

                    v965.msPerFrame = msPerFrame
                    v965.maxFrameMs = v876 * 1000
                    v965.frames = count

                    return v965
                end

                local v966 = options or {}
                local set = ItemClips.SETS[v966.kind]

                if set and type(v966.draw) == "table" then
                    ItemClips.DRAW[v966.kind] = v966.draw

                    for _, v969 in v21 do
                        if v969.kind == v966.kind then
                            v969.drawFrom = v966.draw
                        end
                    end
                end

                if set and type(v966.name) == "string" and type(v966.clip) == "table" then
                    set[v966.name] = v966.clip
                    return true
                end

                return set ~= nil
            end

            local v970 = options or {}
            local v971 = v970.kind and v18[v970.kind]
            if v971 then
                if v970.rot then
                    v971.rot = Vector3.new(v970.rot[1], v970.rot[2], v970.rot[3])
                end

                if v970.pos then
                    v971.pos = Vector3.new(v970.pos[1], v970.pos[2], v970.pos[3])
                end

                if v970.len then
                    v971.len = v970.len
                end

                if v970.aimPos then
                    v971.aimPos = Vector3.new(v970.aimPos[1], v970.aimPos[2], v970.aimPos[3])
                end

                if v970.aimRot then
                    v971.aimRot = Vector3.new(v970.aimRot[1], v970.aimRot[2], v970.aimRot[3])
                end

                if type(v970.stock) == "table" then
                    local function v3(a973)
                        --[[
                          name: v3
                          line: 2987
                        ]]
                        if type(a973) == "table" and type(a973[1]) == "number" then
                            return (Vector3.new(a973[1], a973[2], a973[3]))
                        end

                        return a973
                    end

                    local v974 = v971.stock or {}

                    for v975, v976 in v970.stock do
                        local v977

                        if type(v976) ~= "table" or type(v976[1]) ~= "table" then
                            if type(v976) ~= "table" or type(v976[1]) ~= "number" then
                                v977 = v976
                            else
                                v977 = Vector3.new(v976[1], v976[2], v976[3])
                            end
                        else
                            v977 = {}
                            local v978 = v976[1]

                            if type(v978) == "table" and type(v978[1]) == "number" then
                                v978 = Vector3.new(v978[1], v978[2], v978[3])
                            end

                            local v979 = v976[2]

                            if type(v979) == "table" and type(v979[1]) == "number" then
                                v979 = Vector3.new(v979[1], v979[2], v979[3])
                            end

                            v977[1], v977[2] = v978, v979
                        end

                        v974[v975] = v977
                    end

                    v971.stock = v974
                end
            end

            if v970.id then
                local v980 = v19[v970.id]
                local id = v970.id
                local v982 = {rot = if v970.fix then Vector3.new(v970.fix[1], v970.fix[2], v970.fix[3]) else nil, pos = if v970.fixPos then Vector3.new(v970.fixPos[1], v970.fixPos[2], v970.fixPos[3]) else nil}
                v982.len = v970.fixLen

                if v970.barrel then
                    v980 = Vector3.new(v970.barrel[1], v970.barrel[2], v970.barrel[3])
                else
                    v980 = v980 and v980.barrel
                end

                v982.barrel = v980
                v19[id] = v982
            end

            for v983, v984 in v21 do
                if v970.id and v984.id == v970.id or v971 and v984.kind == v970.kind then
                    v984.model:Destroy()
                    v21[v983] = nil
                end
            end

            return true
        end

        viewModelDebug.Parent = localPlayer
    end
end

return v15