local Weapons = require(script.Parent.Weapons)
local v2 = {DASH_GAP = 0.3, Ballistics = require(script.Ballistics), FISTS_ID = "fists", FISTS = table.freeze({damage = 10, cooldown = 0.38, comboWindow = 0.8, range = 6.5, arc = 60, maxTargets = 1, knockback = 8, speedMult = 1, combo = {1, 1, 1.3}})}
local v3 = {Sword = true, Axe = true, Spear = true, Dagger = true, Club = true, Fists = true, Shield = true, Gauntlets = true, Scythe = true, Katana = true, Hatchets = true}
local v4 = {Crossbow = true, Musket = true, Pistol = true, Blunderbuss = true}
local v5 = {Bow = true, Javelin = true, Bomb = true}
local v6 = {Bow = true, Crossbow = true, Musket = true, Pistol = true, Blunderbuss = true, Knives = true, Javelin = true, Sling = true, Bomb = true}

function v2.Tuning(a7)
    --[[
      name: Tuning
      line: 49
      upvalues:
        v2 (copy, index: 1)
        Weapons (copy, index: 2)
    ]]
    return if a7 == nil or a7 == v2.FISTS_ID then v2.FISTS elseif const v8 = Weapons.Get(a7) then v8.tuning else v2.FISTS
end

function v2.Kind(a9)
    --[[
      name: Kind
      line: 57
      upvalues:
        v2 (copy, index: 1)
        Weapons (copy, index: 2)
    ]]
    if a9 == nil or a9 == v2.FISTS_ID then
        return "Fists"
    end

    local v10 = Weapons.Get(a9)

    return v10 and v10.kind or nil
end

function v2.IsMelee(key)
    --[[
      name: IsMelee
      line: 65
      upvalues:
        v3 (copy, index: 1)
    ]]
    return (key ~= nil) and (v3[key] == true)
end

function v2.UsesAmmo(key)
    --[[
      name: UsesAmmo
      line: 69
      upvalues:
        v4 (copy, index: 1)
    ]]
    return (key ~= nil) and (v4[key] == true)
end

function v2.IsDrawn(key)
    --[[
      name: IsDrawn
      line: 73
      upvalues:
        v5 (copy, index: 1)
    ]]
    return (key ~= nil) and (v5[key] == true)
end

function v2.FiresProjectile(key)
    --[[
      name: FiresProjectile
      line: 77
      upvalues:
        v6 (copy, index: 1)
    ]]
    return (key ~= nil) and (v6[key] == true)
end

function v2.UsesCharges(a15)
    --[[
      name: UsesCharges
      line: 81
    ]]
    return type(a15.charges) == "number"
end

local v16 = {Fists = "Melee", Sword = "Melee", Axe = "Melee", Spear = "Melee", Dagger = "Melee", Club = "Melee", Shield = "Melee", Gauntlets = "Melee", Scythe = "Melee", Katana = "Melee", Hatchets = "Melee", Bow = "Bow", Crossbow = "Gun", Musket = "Gun", Pistol = "Gun", Blunderbuss = "Gun", Knives = "Throw", Javelin = "Throw", Sling = "Throw", Bomb = "Throw", Herbs = "Use", Trap = "Use", Horn = "Use"}
local v17 = {}

function v2.AddSmoke(pos, radius, a20)
    --[[
      name: AddSmoke
      line: 102
      upvalues:
        v17 (copy, index: 1)
    ]]
    table.insert(v17, {pos = pos, radius = radius, untilT = os.clock() + a20})
end

function v2.SmokeBlocks(a21, a22)
    --[[
      name: SmokeBlocks
      line: 107
      upvalues:
        v17 (copy, index: 1)
    ]]
    if #v17 == 0 then
        return false
    end

    local timestamp = os.clock()
    local v24 = a22 - a21
    local v25 = v24:Dot(v24)
    local v26 = false

    for index = #v17, 1, -1 do
        local v28 = v17[index]

        if v28.untilT <= timestamp then
            table.remove(v17, index)
        elseif not v26 then
            local v29 = not (0 < v25) and 0 or math.clamp((v28.pos - a21):Dot(v24) / v25, 0, 1)

            if (a21 + (v24 * v29) - v28.pos).Magnitude <= v28.radius * 0.85 then
                v26 = true
            end
        end
    end

    return v26
end

function v2.ArmorSpeed(a30)
    --[[
      name: ArmorSpeed
      line: 133
      upvalues:
        Weapons (copy, index: 1)
    ]]
    local v31

    if type(a30) ~= "string" then
        v31 = nil
    else
        v31 = Weapons.Get(a30)
    end

    local speedMult = v31 and v31.category == "armor" and v31.tuning.speedMult

    if type(speedMult) ~= "number" then
        return 1
    end

    return speedMult
end

function v2.GuardHp(a33, a34, a35)
    --[[
      name: GuardHp
      line: 143
    ]]
    local number = tonumber(a34.max) or 100

    if a33 then
        local guardHp = a33:GetAttribute("GuardHp")
        local guardHitAt = a33:GetAttribute("GuardHitAt")

        if type(guardHp) == "number" and type(guardHitAt) == "number" then
            return math.min(number, guardHp + (math.max(0, a35 - guardHitAt - (tonumber(a34.regenDelay) or 2)) * (tonumber(a34.regen)
                or 30))), number
        end
    end

    return number, number
end

function v2.GuardBrokenLeft(a39, a40)
    --[[
      name: GuardBrokenLeft
      line: 158
    ]]
    local guardBroken = a39 and a39:GetAttribute("GuardBroken")

    if type(guardBroken) ~= "number" then
        return 0
    end

    return (math.max(0, guardBroken - a40))
end

function v2.MoveSpeed(a42, a43, a44, a45, a46, a47)
    --[[
      name: MoveSpeed
      line: 163
      upvalues:
        v2 (copy, index: 1)
        v16 (copy, index: 2)
    ]]
    local v48
    local v49 = v2.Tuning(a42)
    local v50 = v16[v2.Kind(a42) or "Fists"] or "Melee"

    if type(v49.speedMult) ~= "number" then
        v48 = 1
    else
        v48 = v49.speedMult
    end

    if v50 == "Bow" then
        if a44 then
            v48 *= v49.drawSpeedMult or 0.7
        end

        if a43 then
            v48 *= 0.8
        end
    elseif v50 == "Throw" then
        if a44 then
            v48 *= v49.drawSpeedMult or 0.8
        end

        if a43 then
            v48 *= 0.85
        end
    elseif v50 == "Gun" then
        if a43 then
            v48 *= v49.aimSpeedMult or 0.8
        end

        if a46 then
            v48 *= v49.reloadSpeedMult or 1
        end
    elseif v50 == "Use" then
        if a47 then
            v48 *= v49.useSpeedMult or 0.6
        end
    else
        if a45 and type(v49.block) == "table" then
            v48 *= v49.block.speedMult or 0.6
        end

        if a44 then
            local speedMult
            local v52 = v49.heavy or v49.lunge

            if type(v52) ~= "table" then
                speedMult = 0.55
            else
                speedMult = v52.speedMult or 0.55
            end

            v48 *= speedMult
        end
    end

    local clampedValue = math.clamp(v48, 0, 2)
    local v54 = a44 or a45 or a46 or a47
    return clampedValue, v54
end

function v2.LungeHold(options)
    --[[
      name: LungeHold
      line: 206
    ]]
    if type(options) ~= "table" or type(options.hold) ~= "number" then
        return nil, nil
    end

    local v56 = (options.charge or 0.6) + options.hold

    return v56, v56 + (options.tire or 2)
end

function v2.LungeStrain(a57, a58)
    --[[
      name: LungeStrain
      line: 215
      upvalues:
        v2 (copy, index: 1)
    ]]
    local v59, v60 = v2.LungeHold(a57)

    if v59 and v60 and not (a58 < v59) then
        return (math.clamp((a58 - v59) / math.max(v60 - v59, 0.05), 0, 1) * 0.7) + 0.3
    end

    return 0
end

function v2.RunSpeed(a61)
    --[[
      name: RunSpeed
      line: 229
      upvalues:
        v2 (copy, index: 1)
        v16 (copy, index: 2)
    ]]
    local v62
    local v63 = v2.Tuning(a61)
    local v64 = v2.Kind(a61) or "Fists"
    local v65 = v16[v64] or "Melee"
    local v66 = {}

    if v65 == "Bow" then
        v62 = {{"charge", "drawing"}, {"aim", "aiming"}}
    elseif v65 == "Throw" then
        v62 = v2.IsDrawn(v64) and {{"charge", "winding up"}} or {{"aim", "aiming"}}
    elseif v65 == "Gun" then
        v62 = {{"aim", "aiming"}, {"reload", "reloading"}}
    elseif v65 == "Use" then
        v62 = v64 == "Herbs" and {{"use", "healing"}} or v64 ~= "Horn" and {} or {{"use", "blowing"}}
    elseif v63.parry then
        v62 = v66
    elseif v63.throw then
        v62 = v66
    else
        local v67 = v63.heavy or v63.lunge

        if type(v63.block) ~= "table" then
            if type(v67) ~= "table" then
                v62 = v66
            else
                v62 = 0 < (v67.charge or 0.6) and {{"charge", "charging"}} or v66
            end
        else
            v62 = {{"block", "blocking"}}
        end
    end

    local v68 = v2.MoveSpeed(a61, false, false, false, false, false)
    local v69 = {}

    for _, v71 in v62 do
        local v72 = v71[1]
        local moveSpeed = v2.MoveSpeed
        local v74 = v72 == "aim"
        local v75 = v72 == "charge"
        local v76 = v72 == "block"
        local v77 = v72 == "reload"
        local mult = moveSpeed(a61, v74, v75, v76, v77, v72 == "use")

        if 0.001 < math.abs(mult - v68) then
            table.insert(v69, {move = v71[2], mult = mult})
        end
    end

    table.sort(
        v69,
        function(left, right)
            --[[
              line: 260
            ]]
            return left.mult < right.mult
        end
    )

    return v68, v69
end

function v2.BindOffHand(a81, a82)
    --[[
      name: BindOffHand
      line: 269
    ]]
    if not a81 or not a82 then
        return
    end

    for _, child in a81:GetChildren() do
        if child:IsA("BasePart") then
            if child:GetAttribute("OffHand") ~= true then
                continue
            end

            local offHandWeld = child:FindFirstChild("OffHandWeld")
            local leftHand = a82:FindFirstChild("LeftHand")
            local leftGripAttachment = leftHand and leftHand:FindFirstChild("LeftGripAttachment")

            if not offHandWeld then
                continue
            end

            if not offHandWeld:IsA("Weld") then
                continue
            end

            if not leftHand then
                continue
            end

            if not leftHand:IsA("BasePart") then
                continue
            end

            if not leftGripAttachment then
                continue
            end

            if leftGripAttachment:IsA("Attachment") and offHandWeld.Part0 ~= leftHand then
                offHandWeld.Part0 = leftHand
                offHandWeld.C0 = leftGripAttachment.CFrame
            end
        end
    end
end

function v2.ShowOffHand(a88, a89)
    --[[
      name: ShowOffHand
      line: 288
    ]]
    if not a88 then
        return
    end

    for _, child in a88:GetChildren() do
        if child:IsA("BasePart") then
            if child:GetAttribute("OffHand") ~= true then
                continue
            end

            child.Transparency = a89 and 0 or 1

            for _, descendant in child:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = a89 and 0 or 1
                end
            end
        end
    end
end

function v2.FindCharacter(a94)
    --[[
      name: FindCharacter
      line: 305
    ]]
    local v95, humanoid
    v95 = a94

    while v95 and v95 ~= workspace do
        if v95:IsA("Model") then
            humanoid = v95:FindFirstChildOfClass("Humanoid")

            if humanoid then
                return v95, humanoid
            end
        end

        v95 = v95.Parent
    end

    return nil, nil
end

function v2.IsHeadPart(a97)
    --[[
      name: IsHeadPart
      line: 320
    ]]
    if not a97 then
        return false
    end

    if a97.Name == "Head" then
        return true
    end

    local v98, v99, v100 = false, false, false
    local parent = a97.Parent

    if parent and parent:IsA("Accessory") then
        local success, accessoryType = pcall(
            function()
                --[[
                  line: 329
                  upvalues:
                    parent (copy, index: 1)
                ]]
                return parent.AccessoryType
            end
        )

        if success then
            if accessoryType ~= Enum.AccessoryType.Hat and accessoryType ~= Enum.AccessoryType.Hair then
                if accessoryType ~= Enum.AccessoryType.Face then
                    v99 = true
                else
                    v98 = true
                end
            else
                v98 = true
            end
        else
            v99 = true
        end
    end

    if v98 then
        return true
    end

    if v99 then
        if const handle = parent:FindFirstChild("Handle") then
            if not handle:FindFirstChild("HatAttachment") and not handle:FindFirstChild("HairAttachment") then
                if handle:FindFirstChild("FaceFrontAttachment") then
                    v100 = true
                end
            else
                v100 = true
            end
        end
    end

    if v100 then
        return true
    end

    for _, child in a97:GetChildren() do
        if not child:IsA("WeldConstraint") then
            if not child:IsA("JointInstance") then
                continue
            end

            if child:IsA("Motor6D") then
                continue
            end
        end

        local v107 = child.Part0
        local part1 = child.Part1

        if v107 == a97 then
            v107 = part1
        end

        if v107 and v107.Name == "Head" and v107.Parent == a97.Parent then
            return true
        end
    end

    return false
end

function v2.SpreadDir(a109, a110: number, a111: number, a112)
    --[[
      name: SpreadDir
      line: 358
    ]]
    local vector3

    if a110 <= 0 then
        return a109
    end

    local random = Random.new((math.floor(a111) * 7919 + (a112 * 104729)) % 2147483647)

    if not (0.95 < math.abs(a109.Y)) then
        vector3 = Vector3.new(0, 1, 0)
    else
        vector3 = Vector3.new(1, 0, 0)
    end

    local unit = a109:Cross(vector3).Unit
    local unit2 = unit:Cross(a109).Unit
    local v117 = math.rad(a110) * math.sqrt((random:NextNumber()))
    local v118 = random:NextNumber() * math.pi * 2
    local v119 = unit * math.cos(v118) + unit2 * math.sin(v118)

    return CFrame.fromAxisAngle(v119, v117):VectorToWorldSpace(a109).Unit
end

function v2.SeedFor(a120: number, a121: number)
    --[[
      name: SeedFor
      line: 374
    ]]
    return (math.floor(a120) * 40503 + math.floor(a121)) % 2147483647
end

function v2.PelletDirs(a122, size: number, a124, a125)
    --[[
      name: PelletDirs
      line: 379
      upvalues:
        v2 (copy, index: 1)
    ]]
    local values = table.create(size)
    values[1] = a122

    for valueKey = 2, size do
        values[valueKey] = v2.SpreadDir(a122, a124, a125, valueKey)
    end

    return values
end

function v2.Falloff(a128, a129)
    --[[
      name: Falloff
      line: 389
    ]]
    local falloff = a128.falloff

    if type(falloff) ~= "table" then
        return 1
    end

    if a129 <= falloff.start then
        return 1
    end

    if falloff.finish <= a129 then
        return falloff.minMult
    end

    local v131 = (a129 - falloff.start) / (falloff.finish - falloff.start)

    return 1 + ((falloff.minMult - 1) * v131)
end

function v2.DrawnShot(options, a133: number)
    --[[
      name: DrawnShot
      line: 405
    ]]
    local clampedValue = math.clamp(a133, 0, 1)
    local damage = options.damage or 0
    local v136 = options.damageMin or damage
    local v137 = options.speedMin or options.speed or 100
    local v138 = options.speedMax or options.speed or v137

    return v136 + ((damage - v136) * clampedValue), v137 + ((v138 - v137) * clampedValue)
end

function v2.ShotSpeed(a139)
    --[[
      name: ShotSpeed
      line: 415
    ]]
    return a139.speed or a139.speedMax or 200
end

return v2