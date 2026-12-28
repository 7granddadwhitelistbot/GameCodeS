local replicatedStorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local Combat = require(shared:WaitForChild("Combat"))
local v5 = {}
local parent = script.Parent.Parent
local number = 5
local number2 = 7
local number3 = 21
local number4 = 8
local number5 = 0.03
local number6 = 0.002617993877991494
local camera = shared:FindFirstChild("Camera")
local firstPerson = camera and camera:FindFirstChild("FirstPerson")

if firstPerson and firstPerson:IsA("ModuleScript") then
    local success, result = pcall(require, firstPerson)

    if success and type(result) == "table" then
        number = tonumber(result.EYE_EASE) or number
        number2 = tonumber(result.STRIDE) or number2
        number3 = tonumber(result.BOB_SPEED) or number3
        number4 = tonumber(result.BOB_EASE) or number4
        number5 = tonumber(result.CAM_BOB_Y) or number5
        number6 = tonumber(result.CAM_BOB_ROLL) or number6
    end
end

local result = nil

local function viewModel()
    --[[
      name: viewModel
      line: 53
      upvalues:
        result (ref,  index: 1)
        parent (copy, index: 2)
    ]]
    if result == nil then
        result = false
        local instance = parent:FindFirstChild("Character")
        instance = instance and instance:FindFirstChild("ViewModel")

        if instance and instance:IsA("ModuleScript") then
            local success, result2 = pcall(require, instance)

            if success and type(result2) == "table" and type(result2.SetExternal) == "function" then
                result = result2
            end
        end
    end

    return result or nil
end

local v22 = {active = false, params = nil, eyeOff = nil, phase = 0, amount = 0, speed = 0, lastPos = nil, hiddenModel = nil, hiddenItem = nil, lastBlock = false}
local v23 = {valid = false, yaw = 0, pitch = 0, fov = 70, first = false, aimCam = false, eye = nil, bobY = 0, bobRoll = 0}
local v24 = {dt = 0, visible = false, id = nil, kind = nil, charges = nil, grounded = true, rootY = 0, sliding = false, aiming = false, bobPhase = 0, bobAmount = 0, wall = nil, rig = nil}

function v5.Begin(params)
    --[[
      name: Begin
      line: 123
      upvalues:
        v5 (copy, index: 1)
        v22 (copy, index: 2)
        viewModel (copy, index: 3)
    ]]
    v5.End()
    v22.active = true
    v22.params = params
    v22.eyeOff = nil
    v22.phase = 0
    v22.amount = 0
    v22.speed = 0
    v22.lastPos = nil
    v22.lastBlock = false

    if const v26 = viewModel() then
        pcall(v26.SetExternal, true)
    end
end

local function setHidden(a28, a29: boolean)
    --[[
      name: setHidden
      line: 136
    ]]
    if not a28 then
        return
    end

    for _, descendant in a28:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = a29 and 1 or 0
        end
    end
end

function v5.End()
    --[[
      name: End
      line: 147
      upvalues:
        v22 (copy, index: 1)
        setHidden (copy, index: 2)
        viewModel (copy, index: 3)
    ]]
    if not v22.active then
        return
    end

    v22.active = false
    setHidden(v22.hiddenModel, false)
    v22.hiddenModel = nil

    if const v32 = viewModel() then
        pcall(v32.SetExternal, false)
    end
end

local function event(a34, a35)
    --[[
      name: event
      line: 160
      upvalues:
        viewModel (copy, index: 1)
        v22 (copy, index: 2)
    ]]
    local v36 = viewModel()

    if v36 and v22.active then
        pcall(v36.ExternalEvent, a34, a35)
    end
end

function v5.OnFighterEvent(a37, a38, charge)
    --[[
      name: OnFighterEvent
      line: 169
      upvalues:
        v22 (copy, index: 1)
        Combat (copy, index: 2)
        viewModel (copy, index: 3)
    ]]
    local weaponId
    local v41

    if not v22.active then
        return
    end

    if type(a38.weaponId) ~= "string" then
        weaponId = nil
    else
        weaponId = a38.weaponId
    end

    local v42 = Combat.Kind(weaponId)
    local success, result = pcall(Combat.Tuning, weaponId)

    if not success or type(result) ~= "table" then
        v41 = {}
    else
        v41 = result
    end

    if a37 == "Swing" then
        local time
        local v46, v47 = false, false

        if a38.heavy ~= true then
            if a38.lunge ~= true then
                local number = tonumber(a38.step) or 1
                local v49 = {step = number, finisher = 3 <= number}
                local v50 = viewModel()

                if v50 and v22.active then
                    pcall(v50.ExternalEvent, "Swing", v49)
                    return
                end
            else
                local lunge = v41.lunge

                if type(lunge) ~= "table" then
                    v46 = true
                elseif type(lunge.distance) ~= "number" then
                    v46 = true
                elseif type(lunge.speed) ~= "number" then
                    v46 = true
                elseif not (0 < lunge.speed) then
                    v46 = true
                else
                    time = lunge.distance / lunge.speed
                    v47 = true
                end
            end
        else
            local v52 = {}
            local v53 = viewModel()

            if v53 and v22.active then
                pcall(v53.ExternalEvent, "Heavy", v52)
                return
            end
        end

        if v46 then
            time = 0.25
            v47 = true
        end

        if v47 then
            local v54 = {time = time}
            local v55 = viewModel()

            if v55 and v22.active then
                pcall(v55.ExternalEvent, "Lunge", v54)
            end
        end
    elseif a37 == "Charge" then
        local text = tostring(a38.kind)
        local on = a38.on == true

        if text == "Draw" then
            local v58 = {on = on, time = v41.drawTime or 1}
            local v59 = viewModel()

            if v59 and v22.active then
                pcall(v59.ExternalEvent, "Draw", v58)
            end
        elseif text == "Throw" then
            local v60 = {on = on, time = v41.drawTime or 0.5}
            local v61 = viewModel()

            if v61 and v22.active then
                pcall(v61.ExternalEvent, "Windup", v60)
            end
        else
            local charge2

            if text ~= "Heavy" and text ~= "Lunge" then
                return
            end

            local v63 = if text == "Heavy" then v41.heavy else v41.lunge
            local shakes, drops = Combat.LungeHold(v63)
            local v66 = {kind = text, on = on}

            if type(v63) ~= "table" then
                charge2 = 0.6
            else
                charge2 = v63.charge or 0.6
            end

            v66.time = charge2
            v66.shakes = shakes
            v66.drops = drops
            local v67 = viewModel()

            if v67 and v22.active then
                pcall(v67.ExternalEvent, "Charge", v66)
            end

            if a38.tired then
                local v68 = {}
                local v69 = viewModel()

                if v69 and v22.active then
                    pcall(v69.ExternalEvent, "Tired", v68)
                end
            end
        end
    elseif a37 == "Projectile" then
        if v42 ~= "Bow" then
            if Combat.UsesAmmo(v42) then
                local v70 = {aimed = false, kick = v41.kick or 2}
                local v71 = viewModel()

                if v71 and v22.active then
                    pcall(v71.ExternalEvent, "Fire", v70)
                end
            else
                local v72 = {charge = charge}
                local v73 = viewModel()

                if v73 and v22.active then
                    pcall(v73.ExternalEvent, "Throw", v72)
                end
            end
        else
            local v74 = {charge = charge}
            local v75 = viewModel()

            if v75 and v22.active then
                pcall(v75.ExternalEvent, "Release", v74)
            end
        end
    elseif a37 == "Reload" then
        local v76 = {}
        local v77 = tonumber(a38.duration) or v41.reloadTime or 1.2
        v76.time = v77
        local v78 = viewModel()

        if v78 and v22.active then
            pcall(v78.ExternalEvent, "Reload", v76)
        end
    elseif a37 == "Use" then
        if typeof(a38.position) ~= "Vector3" then
            local v79 = {on = true}
            local v80 = tonumber(a38.duration) or v41.useTime or 1
            v79.time = v80
            local v81 = viewModel()

            if v81 and v22.active then
                pcall(v81.ExternalEvent, "Use", v79)
            end
        else
            local v82 = {}
            local v83 = viewModel()

            if v83 and v22.active then
                pcall(v83.ExternalEvent, "Place", v82)
            end
        end
    elseif a37 == "Heal" then
        local v84 = {on = false, done = true}
        local v85 = viewModel()

        if v85 and v22.active then
            pcall(v85.ExternalEvent, "Use", v84)
        end
    end
end

function v5.Hurt(amount, blocked)
    --[[
      name: Hurt
      line: 224
      upvalues:
        viewModel (copy, index: 1)
        v22 (copy, index: 2)
    ]]
    local v88 = {amount = amount, blocked = blocked}
    local v89 = viewModel()

    if v89 and v22.active then
        pcall(v89.ExternalEvent, "Hurt", v88)
    end
end

function v5.Frame(a90, a91, a92, a93)
    --[[
      name: Frame
      line: 230
      upvalues:
        v23 (copy, index: 1)
        v22 (copy, index: 2)
        number3 (ref,  index: 3)
        number4 (ref,  index: 4)
        number2 (ref,  index: 5)
        number (ref,  index: 6)
        number5 (ref,  index: 7)
        number6 (ref,  index: 8)
    ]]
    local clampedValue
    v23.valid = v22.active and a91.present and a91.view and a93
    v23.yaw, v23.pitch, v23.fov = a91.viewYaw, a91.viewPitch, a91.fov
    v23.first = a91.first == true
    v23.aimCam = a91.aimCam == true
    v23.eye = nil
    v23.bobY = 0
    v23.bobRoll = 0

    if not a91.present then
        v22.lastPos = nil
        return v23
    end

    local position = a91.cf.Position
    local v96 = bit32.btest(a91.flags, 2)
    local v97 = bit32.btest(a91.flags, 4)
    local v98 = 0
    local lastPos = v22.lastPos

    if lastPos and 0 < a90 then
        local v100 = position - lastPos
        v98 = Vector3.new(v100.X, 0, v100.Z).Magnitude / a90

        if 80 < v98 then
            v98 = 0
        end
    end

    v22.lastPos = position
    v22.speed += ((v98 - v22.speed) * (1 - math.exp(a90 * -12)))

    if not v96 or v97 then
        clampedValue = 0
    else
        clampedValue = math.clamp((v22.speed - 1) / (number3 - 1), 0, 1.25)
    end

    v22.amount += ((clampedValue - v22.amount) * (1 - math.exp(-number4 * a90)))

    if v96 then
        v22.phase = (v22.phase + (((v98 * a90 / number2) * 2) * math.pi)) % 12.566370614359172
    end

    if not v23.valid or not v23.first then
        v22.eyeOff = nil
    else
        local head = a92 and a92:FindFirstChild("Head")
        local v102 = if head and head:IsA("BasePart") then head.Position.Y - position.Y else 1.5
        local v103 = v102 + 0.25
        local eyeOff = v22.eyeOff
        local y = if eyeOff == nil then v103 else eyeOff + (v103 - eyeOff) * (1 - math.exp(-number * a90))
        v22.eyeOff = y
        local vector3 = Vector3.new(-math.sin(v23.yaw), 0, -math.cos(v23.yaw))
        v23.eye = position + Vector3.new(0, y, 0) - (vector3 * 0.3)

        if a91.bobbing and 0 < v22.amount then
            v23.bobY = (-math.cos(v22.phase * 2) * 0.5) * number5 * v22.amount
            v23.bobRoll = math.sin(v22.phase) * number6 * v22.amount
        end
    end

    return v23
end

function v5.AfterCamera(dt, a108, rig, a110, a111, a112, charges)
    --[[
      name: AfterCamera
      line: 283
      upvalues:
        v22 (copy, index: 1)
        setHidden (copy, index: 2)
        viewModel (copy, index: 3)
        workspace (copy, index: 4)
        v24 (copy, index: 5)
        Combat (copy, index: 6)
    ]]
    local v114

    if not v22.active then
        return
    end

    local present = a111 and a110 and a108.present
    local hiddenModel = if present then rig else nil

    if hiddenModel ~= v22.hiddenModel or hiddenModel and a112 ~= v22.hiddenItem then
        if v22.hiddenModel ~= hiddenModel then
            setHidden(v22.hiddenModel, false)
        end

        setHidden(hiddenModel, true)
        v22.hiddenModel = hiddenModel
        v22.hiddenItem = a112
    end

    local v117 = bit32.btest(a108.flags, 8)

    if v117 ~= v22.lastBlock then
        v22.lastBlock = v117
        local v118 = {on = v117}
        local v119 = viewModel()

        if v119 and v22.active then
            pcall(v119.ExternalEvent, "Block", v118)
        end
    end

    local v120 = viewModel()
    if not v120 then
        return
    end

    local camera = workspace.CurrentCamera
    local v122 = nil

    if present then
        if camera then
            if v22.params then
                v114 = if const raycastResult = workspace:Spherecast(camera.CFrame.Position, 0.15, camera.CFrame.LookVector * 1.8, v22.params) then raycastResult.Distance else nil
            else
                v114 = v122
            end
        else
            v114 = v122
        end
    else
        v114 = v122
    end

    v24.dt = dt
    v24.visible = present
    v24.id = a112
    v24.kind = if a112 then Combat.Kind(a112) else nil
    v24.charges = charges
    v24.grounded = bit32.btest(a108.flags, 2)
    v24.rootY = a108.cf.Position.Y
    v24.sliding = bit32.btest(a108.flags, 4)
    v24.aiming = a108.aimCam == true
    v24.bobPhase = v22.phase
    v24.bobAmount = v22.amount
    v24.wall = v114
    v24.rig = rig
    pcall(v120.ExternalFrame, v24)
end

return v5