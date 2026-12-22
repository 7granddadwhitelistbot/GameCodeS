local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local childName = "ReplayCodec"
local child = require(shared:WaitForChild(childName))
local View = require(script.Parent:WaitForChild("View"))
local v9 = {}
local localPlayer = players.LocalPlayer
local v11 = {on = false, active = false, fighter = "", offset = nil, lastMs = -1, wraps = 0, started = 0, lastAt = -math.huge, packets = 0, gui = nil, frames = 0, fp = false, samples = {}}
local v12 = {present = true, view = true, viewYaw = 0, viewPitch = 0, fov = 70, first = false, aimCam = false, bobbing = false, flags = 0, cf = CFrame.identity}

local function wrapAngle(a14)
    --[[
      name: wrapAngle
      line: 72
    ]]
    return ((a14 + math.pi) % math.tau) - math.pi
end

function v9.Push(buffer2: buffer)
    --[[
      name: Push
      line: 77
      upvalues:
        v11 (copy, index: 1)
        child (copy, index: 2)
    ]]
    if typeof(buffer2) ~= "buffer" or buffer.len(buffer2) ~= 9 then
        return
    end

    local lastMs = buffer.readu16(buffer2, 7)

    if 0 <= v11.lastMs and lastMs < v11.lastMs and 30000 < v11.lastMs - lastMs then
        local v17 = v11
        v17.wraps += 1
    end

    v11.lastMs = lastMs
    local v18 = ((v11.wraps * 65536) + lastMs) / 1000
    local timestamp = os.clock()
    local offset = timestamp - v18

    if not v11.offset or offset < v11.offset or 2 < timestamp - v11.lastAt then
        v11.offset = offset
    end

    local v21 = {t = v18 + v11.offset, yaw = buffer.readi16(buffer2, 0) / child.ROT_Q, pitch = buffer.readi16(buffer2, 2) / child.ROT_Q, fovb = buffer.readu8(buffer2, 4), flags = buffer.readu8(buffer2, 5), zoom = math.clamp(buffer.readu8(buffer2, 6) / 10, 7, 14)}
    local samples = v11.samples

    if 0 < #samples and v21.t <= samples[#samples].t then
        return
    end

    table.insert(samples, v21)

    if 24 < #samples then
        table.remove(samples, 1)
    end

    v11.lastAt = timestamp
    local v23
    v23.packets += 1
end

local function viewAt(t: number)
    --[[
      name: viewAt
      line: 114
      upvalues:
        v11 (copy, index: 1)
    ]]
    local samples = v11.samples
    local sampleKey = #samples

    if sampleKey == 0 then
        return nil
    end

    if samples[sampleKey].t <= t then
        return samples[sampleKey]
    end

    local sample

    for sampleKey2 = sampleKey - 1, 1, -1 do
        sample = samples[sampleKey2]

        if sample.t <= t then
            local fovb
            local sample2 = samples[sampleKey2 + 1]
            local v32 = (t - sample.t) / math.max(0.001, sample2.t - sample.t)
            local v33 = {t = t, yaw = sample.yaw + (((((sample2.yaw - sample.yaw) + math.pi) % math.tau) - math.pi) * v32), pitch = sample.pitch + ((sample2.pitch - sample.pitch) * v32)}

            if not (v32 < 0.5) then
                fovb = sample2.fovb
            else
                fovb = sample.fovb
            end

            v33.fovb = fovb
            v33.flags = if v32 < 0.5 then sample.flags else sample2.flags
            v33.zoom = sample.zoom + ((sample2.zoom - sample.zoom) * v32)

            return v33
        end
    end

    return samples[1]
end

local Spectate = require(shared:WaitForChild("Camera"):WaitForChild("Spectate"))
local Fighters = require(shared:WaitForChild("Camera"):WaitForChild("Fighters"))

local function modelOf(a37)
    --[[
      name: modelOf
      line: 144
      upvalues:
        Spectate (copy, index: 1)
    ]]
    local success, result = pcall(Spectate.ResolveCombatant, a37)
    if success then
        return result
    end

    return nil
end

local Occlusion = nil
local FirstPerson = nil
local Spring = nil

local function rig()
    --[[
      name: rig
      line: 158
      upvalues:
        Occlusion (ref,  index: 1)
        shared (copy, index: 2)
        Spring (ref,  index: 3)
        FirstPerson (ref,  index: 4)
    ]]
    if Occlusion then
        return true
    end

    local camera = shared:WaitForChild("Camera")
    local povCamera = Instance.new("Folder")
    povCamera.Name = "PovCamera"

    for _, childName in {"Spring", "Finite", "Occlusion", "FirstPerson"} do
        if const child = camera:FindFirstChild(childName) then
            child:Clone().Parent = povCamera
        end
    end

    povCamera.Parent = script
    Spring = require((povCamera:WaitForChild("Spring")))
    Occlusion = require((povCamera:WaitForChild("Occlusion")))
    FirstPerson = require((povCamera:WaitForChild("FirstPerson")))

    return true
end

local v49 = nil
local position = nil
local result = nil
local v52 = {}
local timestamp = -math.huge

local function ignoreList()
    --[[
      name: ignoreList
      line: 184
      upvalues:
        timestamp (ref,  index: 1)
        v52 (copy, index: 2)
        workspace (copy, index: 3)
        players (copy, index: 4)
        Fighters (copy, index: 5)
        Occlusion (ref,  index: 6)
    ]]
    local timestamp2 = os.clock()

    if 1 < timestamp2 - timestamp then
        timestamp = timestamp2
        table.clear(v52)

        for _, childName in {"FX", "Projectiles"} do
            if const child = workspace:FindFirstChild(childName) then
                table.insert(v52, child)
            end
        end

        for _, player in players:GetPlayers() do
            if player.Character then
                table.insert(v52, player.Character)
            end
        end

        Fighters.EachTagged(
            function(a61)
                --[[
                  line: 200
                  upvalues:
                    v52 (copy, index: 1)
                ]]
                table.insert(v52, a61)
            end
        )
        Occlusion.IgnoreChanged()
    end

    return v52
end

local function crosshair()
    --[[
      name: crosshair
      line: 208
      upvalues:
        v11 (copy, index: 1)
        localPlayer (copy, index: 2)
    ]]
    local gui = v11.gui

    if gui and gui.Parent then
        return gui
    end

    local overwatchPov = Instance.new("ScreenGui")
    overwatchPov.Name = "OverwatchPov"
    overwatchPov.IgnoreGuiInset = true
    overwatchPov.ResetOnSpawn = false
    overwatchPov.DisplayOrder = 5
    overwatchPov.Enabled = false

    local dot = Instance.new("Frame")
    dot.Name = "Dot"
    dot.AnchorPoint = Vector2.new(0.5, 0.5)
    dot.Position = UDim2.fromScale(0.5, 0.5)
    dot.Size = UDim2.fromOffset(6, 6)
    dot.BackgroundColor3 = Color3.new(1, 1, 1)
    dot.BorderSizePixel = 0

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = dot

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Thickness = 1.2
    uiStroke.Color = Color3.fromRGB(14, 14, 18)
    uiStroke.Transparency = 0.25
    uiStroke.Parent = dot
    dot.Parent = overwatchPov
    overwatchPov.Parent = localPlayer:WaitForChild("PlayerGui")
    v11.gui = overwatchPov

    return overwatchPov
end

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Include
raycastParams.IgnoreWater = true

local function arenaMap()
    --[[
      name: arenaMap
      line: 244
      upvalues:
        workspace (copy, index: 1)
        localPlayer (copy, index: 2)
    ]]
    local arenas = workspace:FindFirstChild("Arenas")
    local v71 = localPlayer:GetAttribute("Spectating")
    local child = arenas and type(v71) == "string" and arenas:FindFirstChild(v71)

    return child and child:FindFirstChild("Map") or nil
end

local function setActive(active: boolean)
    --[[
      name: setActive
      line: 251
      upvalues:
        v11 (copy, index: 1)
        rig (copy, index: 2)
        workspace (copy, index: 3)
        localPlayer (copy, index: 4)
        raycastParams (copy, index: 5)
        View (copy, index: 6)
        v49 (ref,  index: 7)
        Spring (ref,  index: 8)
        position (ref,  index: 9)
        result (ref,  index: 10)
        Occlusion (ref,  index: 11)
        FirstPerson (ref,  index: 12)
        timestamp (ref,  index: 13)
        crosshair (copy, index: 14)
    ]]
    if active == v11.active then
        return
    end

    v11.active = active

    if active then
        local filterDescendantsInstances
        rig()
        local arenas = workspace:FindFirstChild("Arenas")
        local v77 = localPlayer:GetAttribute("Spectating")
        local child = arenas and type(v77) == "string" and arenas:FindFirstChild(v77)

        if const map = child and child:FindFirstChild("Map") or nil then
            filterDescendantsInstances = {map}
            filterDescendantsInstances = v11
        else
            filterDescendantsInstances = {}
            filterDescendantsInstances = v11
        end

        raycastParams.FilterDescendantsInstances = filterDescendantsInstances
        pcall(View.Begin, raycastParams)
        v49 = {height = Spring.new(0, 5, 1), dist = Spring.new(10.5, 3.5, 1), shoulder = Spring.new(2.9, 4, 1)}
        position = nil
        result = nil
        Occlusion.Reset()
        FirstPerson.Step(0, false)
        timestamp = -math.huge
        filterDescendantsInstances.started = os.clock()
    else
        pcall(View.End)
    end

    crosshair().Enabled = active
end

local function step(deltaTime: number)
    --[[
      name: step
      line: 277
      upvalues:
        v11 (copy, index: 1)
        View (copy, index: 2)
        crosshair (copy, index: 3)
        Spectate (copy, index: 4)
        viewAt (copy, index: 5)
        workspace (copy, index: 6)
        setActive (copy, index: 7)
        child (copy, index: 8)
        v49 (ref,  index: 9)
        result (ref,  index: 10)
        position (ref,  index: 11)
        Occlusion (ref,  index: 12)
        ignoreList (copy, index: 13)
        FirstPerson (ref,  index: 14)
        v12 (copy, index: 15)
    ]]
    if not v11.on then
        if v11.active == false then
            return
        end

        v11.active = false
        pcall(View.End)
        crosshair().Enabled = false

        return
    end

    local result2
    local fighter = v11.fighter
    local success, result3 = pcall(Spectate.ResolveCombatant, fighter)

    if success then
        result2 = result3
    else
        result2 = nil
    end

    local humanoidRootPart = result2 and result2:FindFirstChild("HumanoidRootPart")
    local humanoid = result2 and result2:FindFirstChildOfClass("Humanoid")
    local v88 = os.clock() - v11.lastAt < 0.6
    local v89 = humanoid ~= nil and 0 < humanoid.Health
    local v90 = if v88 then viewAt(os.clock() - 0.075) else nil
    local camera = workspace.CurrentCamera

    if v90 and result2 and humanoidRootPart and humanoidRootPart:IsA("BasePart") and v89 then
        local position2, v93, bobbing, first, aimCam, isNotAir, sliding, v99, dist, shoulder, v102, vector3, vector32, frame, rightVector, lookVector, value, value2, v110, v111, v112, tool, v114, afterCamera, v116, y, rotationX, rotationZ, head, eye, targetValue
        local head2
        local startValue
        local v125
        local v126, v127, v128, v129, v130, v131 = false, false, false, false, false, false

        if camera then
            setActive(true)
            position2 = humanoidRootPart.Position
            v93 = bit32.band(v90.fovb, 127)
            bobbing = 128 <= v90.fovb
            first = bit32.btest(v90.flags, child.F_FIRST)
            aimCam = bit32.btest(v90.flags, child.F_AIMCAM)

            if bit32.btest(v90.flags, child.V_LEFT) then
                v125 = -1
            else
                v125 = 1
            end

            v126 = true
        end

        if v126 then
            isNotAir = humanoid.FloorMaterial ~= Enum.Material.Air
            sliding = result2:GetAttribute("Sliding") == true
            v99 = v49

            if result2 ~= result then
                v127 = true
            elseif position == nil then
                v127 = true
            elseif not (40 < (position2 - position).Magnitude) then
                v128 = true
            else
                v127 = true
            end
        end

        if v127 then
            v99.height:Snap(position2.Y)
            Occlusion.Reset()
            result = result2
            v128 = true
        end

        if v128 then
            local v132
            local v133
            local v134
            position = position2
            dist = v99.dist

            if aimCam then
                v134 = math.clamp(50 / math.max(v93, 1), 1, 1.6) * 8
            else
                v134 = v90.zoom
            end

            dist.target = v134
            v99.dist:Update(deltaTime)
            shoulder = v99.shoulder

            if aimCam then
                v133 = 2.8
            else
                v133 = 2.9
            end

            shoulder.target = v125 * v133
            v99.shoulder:Update(deltaTime)
            v99.height.target = position2.Y
            v99.height:Update(deltaTime)
            local clampedValue = math.clamp(v99.height.value, position2.Y - 1.5, position2.Y + 1.5)
            v99.height.value = clampedValue
            local v136 = CFrame.fromEulerAnglesYXZ(0, v90.yaw, 0)
            v102 = CFrame.fromEulerAnglesYXZ(math.clamp(v90.pitch, -1.3962634015954636, 1.361356816555577), v90.yaw, 0)
            vector3 = Vector3.new(position2.X, clampedValue + 3.1, position2.Z)
            vector32 = Vector3.new(position2.X, position2.Y + 0.5, position2.Z)
            frame = Occlusion.Frame
            rightVector = v136.RightVector
            lookVector = v102.LookVector
            value = v99.shoulder.value
            value2 = v99.dist.value
            v110 = ignoreList()

            if aimCam then
                v132 = 2.8
            else
                v132 = 2.9
            end

            local v137 = frame(deltaTime, vector32, vector3, rightVector, lookVector, value, value2, v110, v132)
            startValue = CFrame.new(v137) * v102.Rotation
            FirstPerson.Set(first)
            FirstPerson.SetBobbing(bobbing)
            v111 = FirstPerson.Step(deltaTime, true)

            if not (0 < v111) then
                v131 = true
            else
                FirstPerson.StepBob(deltaTime, position2, isNotAir, sliding, humanoidRootPart.AssemblyLinearVelocity, startValue)
                y, rotationX, rotationZ = FirstPerson.CameraBob()
                head = result2:FindFirstChild("Head")
                eye = FirstPerson.Eye

                if head then
                    if head:IsA("BasePart") then
                        head2 = head
                        v130 = true
                    else
                        v129 = true
                    end
                else
                    v129 = true
                end
            end
        end

        if v129 then
            head2 = nil
            v130 = true
        end

        if v130 then
            local v138 = eye(deltaTime, position2, humanoidRootPart, head2, startValue.LookVector) + Vector3.new(0, y, 0)
            targetValue = CFrame.new(v138) * startValue.Rotation * CFrame.Angles(rotationX, 0, rotationZ)
            local alpha = FirstPerson.Eased()

            if not (1 <= alpha) then
                startValue = startValue:Lerp(targetValue, alpha)
            else
                startValue = targetValue
            end

            v131 = true
        end

        if v131 then
            local v140
            local v141
            local v142
            local v143
            camera.CFrame = startValue
            camera.FieldOfView = v93
            v12.viewYaw, v12.viewPitch = v90.yaw, v90.pitch
            v12.fov = v93
            v12.first = first
            v12.aimCam = aimCam
            v12.bobbing = bobbing
            v12.cf = humanoidRootPart.CFrame

            if isNotAir then
                v143 = 2
            else
                v143 = 0
            end

            if sliding then
                v142 = 4
            else
                v142 = 0
            end

            v112 = v143 + v142

            if result2:GetAttribute("Blocking") ~= true then
                v141 = 0
            else
                v141 = 8
            end

            v12.flags = v112 + v141
            View.Frame(deltaTime, v12, result2, true)
            tool = result2:FindFirstChildOfClass("Tool")
            v114 = tool
            v114 = v114 and tool:GetAttribute("WeaponId")
            afterCamera = View.AfterCamera
            v116 = 0.5 <= v111

            if type(v114) ~= "string" then
                v140 = nil
            else
                v140 = v114
            end

            pcall(afterCamera, deltaTime, v12, result2, true, v116, v140, nil)
            v11.fp = 0.5 <= v111
            v11.frames += 1

            return
        end
    end

    if v11.active == false then
        return
    end

    v11.active = false
    pcall(View.End)
    crosshair().Enabled = false
end

function v9.Watch(fighter)
    --[[
      name: Watch
      line: 359
      upvalues:
        v11 (copy, index: 1)
    ]]
    if v11.fighter ~= fighter then
        v11.samples = {}
        v11.offset = nil
        v11.lastMs = -1
        v11.wraps = 0
    end

    v11.fighter = fighter
    v11.on = true
end

function v9.Stop()
    --[[
      name: Stop
      line: 369
      upvalues:
        v11 (copy, index: 1)
        View (copy, index: 2)
        crosshair (copy, index: 3)
    ]]
    v11.on = false

    if v11.active == false then
        return
    end

    v11.active = false
    pcall(View.End)
    crosshair().Enabled = false
end

function v9.IsOn()
    --[[
      name: IsOn
      line: 374
      upvalues:
        v11 (copy, index: 1)
    ]]
    return v11.on
end

function v9.Active()
    --[[
      name: Active
      line: 379
      upvalues:
        v11 (copy, index: 1)
    ]]
    return v11.active
end

function v9.Stats()
    --[[
      name: Stats
      line: 383
      upvalues:
        v11 (copy, index: 1)
        workspace (copy, index: 2)
        child (copy, index: 3)
    ]]
    local sample = v11.samples[#v11.samples]
    local camera = workspace.CurrentCamera
    local v147 = {on = v11.on, active = v11.active, fighter = v11.fighter, packets = v11.packets, frames = v11.frames, first = if sample then bit32.btest(sample.flags, child.F_FIRST) else false}
    v147.fpCam = v11.fp
    local yaw = if sample then math.deg(sample.yaw) else false
    v147.yaw = yaw
    local pitch = if sample then math.deg(sample.pitch) else false
    v147.pitch = pitch
    local camYaw = if camera then math.deg((math.atan2(-camera.CFrame.LookVector.X, -camera.CFrame.LookVector.Z))) else false
    v147.camYaw = camYaw
    v147.fov = if camera then camera.FieldOfView else false

    return v147
end

function v9.Start()
    --[[
      name: Start
      line: 401
      upvalues:
        shared (copy, index: 1)
        v9 (copy, index: 2)
        runService (copy, index: 3)
        step (copy, index: 4)
    ]]
    local Net = require(shared:WaitForChild("Net"))
    Net.UnreliableEvent("OverwatchPov").OnClientEvent:Connect(v9.Push)

    runService:BindToRenderStep(
        "TribesOverwatchPov",
        Enum.RenderPriority.Last.Value,
        function(deltaTime: number)
            --[[
              line: 405
              upvalues:
                step (copy, index: 1)
                v9 (copy, index: 2)
            ]]
            local success, result = pcall(step, deltaTime)
            if not success then
                warn("[LivePov] " .. tostring(result))
                v9.Stop()
            end
        end
    )
end

return v9