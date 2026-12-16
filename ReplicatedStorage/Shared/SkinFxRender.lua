local debris = game:GetService("Debris")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local v6 = {}
local color3FromRGB = Color3.fromRGB
local random = Random.new()
local v9 = nil

local function ui()
    --[[
      name: ui
      line: 43
      upvalues:
        v9 (ref,  index: 1)
        replicatedStorage (copy, index: 2)
    ]]
    if v9 == nil then
        local success, UIAssets = pcall(
            function()
                --[[
                  line: 45
                  upvalues:
                    replicatedStorage (copy, index: 1)
                ]]
                return (require(replicatedStorage:WaitForChild("Shared"):WaitForChild("UIAssets")))
            end
        )

        if not success or type(UIAssets) ~= "table" then
            v9 = false
        else
            v9 = UIAssets
        end
    end

    return v9 or {Icons = {}, Fx = {}}
end

local v13 = nil

local function sfx()
    --[[
      name: sfx
      line: 54
      upvalues:
        v13 (ref,  index: 1)
        replicatedStorage (copy, index: 2)
    ]]
    if v13 == nil then
        local success, Sfx = pcall(
            function()
                --[[
                  line: 56
                  upvalues:
                    replicatedStorage (copy, index: 1)
                ]]
                return (require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Sfx")))
            end
        )

        if not success or type(Sfx) ~= "table" then
            v13 = false
        else
            v13 = Sfx
        end
    end

    return v13 or nil
end

local function playSound(a18, a19, volume)
    --[[
      name: playSound
      line: 66
      upvalues:
        v13 (ref,  index: 1)
        replicatedStorage (copy, index: 2)
    ]]
    if type(a18) ~= "string" or a18 == "" or volume <= 0 then
        return
    end

    if v13 == nil then
        local success, Sfx = pcall(
            function()
                --[[
                  line: 56
                  upvalues:
                    replicatedStorage (copy, index: 1)
                ]]
                return (require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Sfx")))
            end
        )

        if not success or type(Sfx) ~= "table" then
            v13 = false
        else
            v13 = Sfx
        end
    end

    local v23 = v13 or nil
    if not v23 then
        return
    end

    local success, result = pcall(v23.Has, a18)

    if not success or not result then
        return
    end

    pcall(v23.Play, a18, a19, {volume = volume, priority = a19 == nil})
end

local function own(a27, item: Instance, a29)
    --[[
      name: own
      line: 97
      upvalues:
        debris (copy, index: 1)
    ]]
    if a27.owned then
        table.insert(a27.owned, item)
        return
    end

    debris:AddItem(item, a29 or 5)
end

local function camPos(a31)
    --[[
      name: camPos
      line: 105
      upvalues:
        workspace (copy, index: 1)
    ]]
    return if const camera = a31.camera or workspace.CurrentCamera then camera.CFrame.Position else Vector3.new(0, 10, 20)
end

local function fxFolder()
    --[[
      name: fxFolder
      line: 110
      upvalues:
        workspace (copy, index: 1)
    ]]
    local fx = workspace:FindFirstChild("FX")
    if not fx then
        fx = Instance.new("Folder")
        fx.Name = "FX"
        fx.Parent = workspace
    end

    return fx
end

local v35 = {High = {scale = 1, near = 150, highlights = true}, Medium = {scale = 0.7, near = 120, highlights = true}, Low = {scale = 0.4, near = 80, highlights = false}}

local function quality()
    --[[
      name: quality
      line: 126
      upvalues:
        players (copy, index: 1)
        v35 (copy, index: 2)
    ]]
    local combatQualityLevel
    local instance = players.LocalPlayer
    instance = instance and instance:FindFirstChildOfClass("PlayerScripts")
    local combatQualityLevel2 = instance and instance:GetAttribute("CombatQualityLevel")

    if type(combatQualityLevel2) ~= "string" then
        combatQualityLevel = "High"
    else
        combatQualityLevel = combatQualityLevel2
    end

    return v35[combatQualityLevel] or v35.High
end

local v40 = {}
local renderSteppedConnection = nil

local function step(deltaTime: number)
    --[[
      name: step
      line: 140
      upvalues:
        v40 (copy, index: 1)
        renderSteppedConnection (ref,  index: 2)
    ]]
    local v44
    local timestamp = os.clock()
    local index = 1
    v44 = v40

    while index <= #v44 do
        local v47 = v44[index]
        local result = false

        if v47.stage.alive then
            local success, result2 = pcall(v47.fn, timestamp - v47.t0, deltaTime)
            if not success then
                warn("[SkinFx] " .. tostring(result2))
            end

            result = success and result2 == true
        end

        if result then
            index += 1
        else
            v44[index] = v44[#v44]
            v44[#v44] = nil
        end

        v44 = v40
    end

    if #v44 == 0 and renderSteppedConnection then
        renderSteppedConnection:Disconnect()
        renderSteppedConnection = nil
    end
end

local function run(stage, fn)
    --[[
      name: run
      line: 166
      upvalues:
        v40 (copy, index: 1)
        renderSteppedConnection (ref,  index: 2)
        runService (copy, index: 3)
        step (copy, index: 4)
    ]]
    table.insert(v40, {stage = stage, t0 = os.clock(), fn = fn})
    renderSteppedConnection = renderSteppedConnection or runService.RenderStepped:Connect(step)
end

local function after(stage, a56, callback)
    --[[
      name: after
      line: 173
      upvalues:
        run (copy, index: 1)
    ]]
    run(
        stage,
        function(a58)
            --[[
              line: 174
              upvalues:
                a56 (copy, index: 1)
                callback (copy, index: 2)
            ]]
            if a56 <= a58 then
                callback()
                return false
            end

            return true
        end
    )
end

local function clamp01(a60: number)
    --[[
      name: clamp01
      line: 185
    ]]
    return (math.clamp(a60, 0, 1))
end

local function easeOut(a62: number)
    --[[
      name: easeOut
      line: 188
    ]]
    local v63 = 1 - math.clamp(a62, 0, 1)
    return 1 - ((v63 * v63) * v63)
end

local function easeBack(a65: number)
    --[[
      name: easeBack
      line: 193
    ]]
    local v66 = math.clamp(a65, 0, 1) - 1
    return (((v66 * 2.9) * v66) * v66) + 1 + ((v66 * 1.9) * v66)
end

local function rnd(a68, a69)
    --[[
      name: rnd
      line: 198
      upvalues:
        random (copy, index: 1)
    ]]
    return random:NextNumber(a68, a69)
end

local function pick(a71)
    --[[
      name: pick
      line: 201
      upvalues:
        random (copy, index: 1)
    ]]
    return a71[random:NextInteger(1, #a71)]
end

local function dirXZ()
    --[[
      name: dirXZ
      line: 204
      upvalues:
        random (copy, index: 1)
    ]]
    local v73 = random:NextNumber(0, math.tau)
    return (Vector3.new(math.cos(v73), 0, (math.sin(v73))))
end

local function lookAlong(vector3: Vector3, a76)
    --[[
      name: lookAlong
      line: 208
    ]]
    local vector32

    if not (0.98 < math.abs(a76.Unit.Y)) then
        vector32 = Vector3.new(0, 1, 0)
    else
        vector32 = Vector3.new(1, 0, 0)
    end

    return CFrame.lookAt(vector3, vector3 + a76, vector32)
end

local function cone(a79, spread)
    --[[
      name: cone
      line: 213
      upvalues:
        random (copy, index: 1)
        rnd (copy, index: 2)
    ]]
    local vector3

    if 179 <= spread then
        return random:NextUnitVector()
    end

    local rotationX = math.rad(spread) * math.sqrt((random:NextNumber()))

    if not (0.98 < math.abs(a79.Unit.Y)) then
        vector3 = Vector3.new(0, 1, 0)
    else
        vector3 = Vector3.new(1, 0, 0)
    end

    return (CFrame.lookAt(Vector3.new(0, 0, 0), Vector3.new(0, 0, 0) + a79, vector3) * CFrame.Angles(0, 0, rnd(0, math.tau)) * CFrame.Angles(rotationX, 0, 0)).LookVector
end

local function facing(a84, vector3: Vector3)
    --[[
      name: facing
      line: 221
      upvalues:
        workspace (copy, index: 1)
    ]]
    local v87 = if const camera = a84.camera or workspace.CurrentCamera then camera.CFrame.Position else Vector3.new(0, 10, 20)
    local vector32 = Vector3.new(v87.X - vector3.X, 0, v87.Z - vector3.Z)

    if vector32.Magnitude < 0.05 then
        vector32 = Vector3.new(0, 0, 1)
    end

    return CFrame.lookAt(vector3, vector3 + vector32)
end

local function seq(a90)
    --[[
      name: seq
      line: 229
    ]]
    local v91 = {}

    for index = 1, #a90, 2 do
        table.insert(v91, NumberSequenceKeypoint.new(a90[index], a90[index + 1]))
    end

    return NumberSequence.new(v91)
end

local function groundAt(stage, a95, a96)
    --[[
      name: groundAt
      line: 238
      upvalues:
        workspace (copy, index: 1)
    ]]
    if stage.ground then
        return (Vector3.new(a95.X, stage.ground, a95.Z))
    end

    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    local filterDescendantsInstances = {}
    local fx = workspace:FindFirstChild("FX")
    if not fx then
        fx = Instance.new("Folder")
        fx.Name = "FX"
        fx.Parent = workspace
    end

    filterDescendantsInstances[1] = fx

    if a96 then
        table.insert(filterDescendantsInstances, a96)
    end

    raycastParams.FilterDescendantsInstances = filterDescendantsInstances
    raycastParams.IgnoreWater = true
    return if const raycastResult = workspace:Raycast(a95 + Vector3.new(0, 0.5, 0), Vector3.new(0, -8, 0), raycastParams) then raycastResult.Position else a95 - Vector3.new(0, 3, 0)
end

local function part(stage, size, cFrame, color, transparency, a107, a108: nil)
    --[[
      name: part
      line: 256
      upvalues:
        debris (copy, index: 1)
    ]]
    local skinFx = Instance.new("Part")
    skinFx.Name = "SkinFx"
    skinFx.Anchored = true
    skinFx.CanCollide = false
    skinFx.CanQuery = false
    skinFx.CanTouch = false
    skinFx.CastShadow = false
    skinFx.Massless = true
    skinFx.Shape = a107 or Enum.PartType.Block
    skinFx.Material = a108 or Enum.Material.SmoothPlastic
    skinFx.TopSurface = Enum.SurfaceType.Smooth
    skinFx.BottomSurface = Enum.SurfaceType.Smooth
    skinFx.Size = size
    skinFx.CFrame = cFrame
    skinFx.Color = color
    skinFx.Transparency = transparency
    skinFx.Parent = stage.parent

    if stage.owned then
        table.insert(stage.owned, skinFx)
        return skinFx
    end

    debris:AddItem(skinFx, 5)

    return skinFx
end

local function fly(stage, a112)
    --[[
      name: fly
      line: 296
      upvalues:
        run (copy, index: 1)
    ]]
    if #a112 == 0 then
        return
    end

    run(
        stage,
        function(a113, a114)
            --[[
              line: 300
              upvalues:
                a112 (copy, index: 1)
            ]]
            local v115 = false

            for _, v117 in a112 do
                local p = v117.p

                if v117.life <= a113 then
                    if p.Parent then
                        p:Destroy()
                    end
                else
                    v115 = true
                    local v119 = math.exp(-v117.drag * a114)
                    v117.vel = Vector3.new(v117.vel.X * v119, (v117.vel.Y * v119) - (v117.grav * a114), v117.vel.Z * v119)
                    local pos = v117.pos + v117.vel * a114
                    local floor = v117.floor

                    if floor and pos.Y < floor then
                        pos = Vector3.new(pos.X, floor, pos.Z)
                        v117.vel = Vector3.new(v117.vel.X * 0.4, math.abs(v117.vel.Y) * 0.18, v117.vel.Z * 0.4)
                        v117.spin *= 0.4
                    end

                    v117.pos = pos
                    v117.rot *= CFrame.Angles(v117.spin.X * a114, v117.spin.Y * a114, v117.spin.Z * a114)
                    local clampedValue = math.clamp((a113 - v117.fade) / math.max(v117.life - v117.fade, 0.01), 0, 1)
                    p.Transparency = v117.a0 + ((1 - v117.a0) * clampedValue)

                    if 0 < v117.shrink then
                        p.Size = v117.size * (1 - (v117.shrink * clampedValue))
                    end

                    local c0 = v117.c0
                    local c1 = v117.c1

                    if c0 and c1 then
                        p.Color = c0:Lerp(c1, (math.clamp(a113 / (v117.life * 0.7), 0, 1)))
                    end

                    p.CFrame = CFrame.new(pos) * v117.rot
                end
            end

            return v115
        end
    )
end

local function bit(p: Part, pos, vel, options)
    --[[
      name: bit
      line: 336
      upvalues:
        random (copy, index: 1)
        rnd (copy, index: 2)
    ]]
    local spin = options.spin or 8
    return {p = p, pos = pos, vel = vel, rot = CFrame.Angles(random:NextNumber(0, 6.28), random:NextNumber(0, 6.28), rnd(0, 6.28)), spin = Vector3.new(random:NextNumber(-spin, spin), random:NextNumber(-spin, spin), rnd(-spin, spin)), size = p.Size, life = options.life
        or 1.2, fade = options.fade or 0.7, a0 = options.a0 or 0, shrink = options.shrink or 0, drag = options.drag
        or 0.5, grav = options.grav or 40, floor = options.floor, c0 = options.c0, c1 = options.c1}
end

local function spray(stage, a133, options, a135: number?)
    --[[
      name: spray
      line: 377
      upvalues:
        random (copy, index: 1)
        rnd (copy, index: 2)
        part (copy, index: 3)
        bit (copy, index: 4)
        cone (copy, index: 5)
        run (copy, index: 6)
        workspace (copy, index: 7)
        seq (copy, index: 8)
        debris (copy, index: 9)
    ]]
    local particleCount = math.max(1, (math.floor((options.n * (a135 or 1) * stage.scale) + 0.5)))
    local size = stage.size
    local v138 = options.dir or Vector3.new(0, 1, 0)
    local acceleration = (options.accel or Vector3.new(0, 0, 0)) * size

    if stage.viewport then
        local vp = options.vp
        if not vp then
            return
        end

        local v141 = {}

        for _ = 1, math.clamp(math.floor((particleCount * (vp.share or 0.4)) + 0.5), 1, (vp.max or 12)) do
            local v143
            local v144 = vp.size * random:NextNumber(0.7, 1.25) * size
            local v145 = a133

            if const area = options.area then
                local v147 = area * size
                v143 = v145 + Vector3.new(random:NextNumber(-v147.X, v147.X), random:NextNumber(-v147.Y, v147.Y), rnd(-v147.Z, v147.Z)) * 0.5
            else
                v143 = a133
            end

            local v148 = vp.shape or Enum.PartType.Ball
            local v149 = if v148 == Enum.PartType.Ball then Vector3.new(1, 1, 1) * v144 else Vector3.new(v144, v144, v144 * 0.35)
            local cframe = CFrame.new(v143)
            local colors = options.colors
            local p = part(stage, v149, cframe, colors[random:NextInteger(1, #colors)], (vp.alpha or 0.1), v148)
            local life = random:NextNumber(options.life[1], options.life[2])
            table.insert(v141, (bit(p, v143, (cone(v138, (options.spread or 180)) * random:NextNumber(options.speed[1], options.speed[2])) * size, {shrink = 0.6, spin = 6, life = life, fade = life * 0.45, a0 = vp.alpha
                or 0.1, drag = options.drag or 0.5, grav = -acceleration.Y})))
        end

        if #v141 == 0 then
            return
        end

        run(
            stage,
            function(a154, a155)
                --[[
                  line: 300
                  upvalues:
                    v141 (copy, index: 1)
                ]]
                local v156 = false

                for _, v158 in v141 do
                    local p = v158.p

                    if v158.life <= a154 then
                        if p.Parent then
                            p:Destroy()
                        end
                    else
                        v156 = true
                        local v160 = math.exp(-v158.drag * a155)
                        v158.vel = Vector3.new(v158.vel.X * v160, (v158.vel.Y * v160) - (v158.grav * a155), v158.vel.Z * v160)
                        local pos = v158.pos + v158.vel * a155
                        local floor = v158.floor

                        if floor and pos.Y < floor then
                            pos = Vector3.new(pos.X, floor, pos.Z)
                            v158.vel = Vector3.new(v158.vel.X * 0.4, math.abs(v158.vel.Y) * 0.18, v158.vel.Z * 0.4)
                            v158.spin *= 0.4
                        end

                        v158.pos = pos
                        v158.rot *= CFrame.Angles(v158.spin.X * a155, v158.spin.Y * a155, v158.spin.Z * a155)
                        local clampedValue = math.clamp((a154 - v158.fade) / math.max(v158.life - v158.fade, 0.01), 0, 1)
                        p.Transparency = v158.a0 + ((1 - v158.a0) * clampedValue)

                        if 0 < v158.shrink then
                            p.Size = v158.size * (1 - (v158.shrink * clampedValue))
                        end

                        local c0 = v158.c0
                        local c1 = v158.c1

                        if c0 and c1 then
                            p.Color = c0:Lerp(c1, (math.clamp(a154 / (v158.life * 0.7), 0, 1)))
                        end

                        p.CFrame = CFrame.new(pos) * v158.rot
                    end
                end

                return v156
            end
        )

        return
    end

    local instance
    local area = options.area

    if area then
        instance = Instance.new("Part")
        instance.Name = "SkinFxArea"
        instance.Anchored = true
        instance.CanCollide = false
        instance.CanQuery = false
        instance.CanTouch = false
        instance.Transparency = 1
        instance.Size = area * size
        instance.CFrame = CFrame.new(a133)
        instance.Parent = stage.parent
    else
        local vector3
        instance = Instance.new("Attachment")
        instance.Name = "SkinFx"

        if not (0.98 < math.abs(v138.Unit.Y)) then
            vector3 = Vector3.new(0, 1, 0)
        else
            vector3 = Vector3.new(1, 0, 0)
        end

        instance.CFrame = CFrame.lookAt(a133, a133 + v138, vector3) * CFrame.Angles(-1.5707963267948966, 0, 0)
        instance.Parent = workspace.Terrain
    end

    local values = table.clone(options.size)

    for valueKey = 2, #values, 2 do
        values[valueKey] *= size
    end

    local skinFx = Instance.new("ParticleEmitter")
    skinFx.Name = "SkinFx"
    skinFx.Enabled = false
    skinFx.Rate = 0
    skinFx.Texture = options.texture
    local v172 = {}

    for v173, color in options.colors do
        local newColorSequenceKeypoint = ColorSequenceKeypoint.new
        local v176 = #options.colors == 1 and 0 or (v173 - 1) / (#options.colors - 1)
        table.insert(v172, newColorSequenceKeypoint(v176, color))
    end

    if #v172 == 1 then
        table.insert(v172, ColorSequenceKeypoint.new(1, options.colors[1]))
    end

    skinFx.Color = ColorSequence.new(v172)
    skinFx.Size = seq(values)
    skinFx.Transparency = seq((options.alpha or {0, 0.05, 0.7, 0.35, 1, 1}))
    skinFx.Lifetime = NumberRange.new(options.life[1], options.life[2])
    skinFx.Speed = NumberRange.new(options.speed[1] * size, options.speed[2] * size)
    skinFx.Acceleration = acceleration
    skinFx.Drag = options.drag or 0
    skinFx.SpreadAngle = Vector2.new((options.spread or 180), (options.spread or 180))
    skinFx.LightEmission = math.min((options.light or 0.2), 0.4)
    skinFx.LightInfluence = options.influence or 0.2
    skinFx.Rotation = NumberRange.new(0, 360)
    skinFx.RotSpeed = NumberRange.new(-(options.rot or 90), (options.rot or 90))
    skinFx.ZOffset = 0.4

    if area then
        skinFx.Shape = Enum.ParticleEmitterShape.Box
        skinFx.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        skinFx.EmissionDirection = Enum.NormalId.Top
    end

    skinFx.Parent = instance
    pcall(
        function()
            --[[
              line: 471
              upvalues:
                skinFx (copy, index: 1)
                particleCount (copy, index: 2)
            ]]
            skinFx:Emit(particleCount)
        end
    )
    debris:AddItem(instance, options.life[2] + 0.3)
end

local function project(stage, a179)
    --[[
      name: project
      line: 478
    ]]
    local camera = stage.camera
    local overlay = stage.overlay

    if not camera or not overlay then
        return nil, 0
    end

    local objectSpacePoint = camera.CFrame:PointToObjectSpace(a179)

    if -0.1 < objectSpacePoint.Z then
        return nil, 0
    end

    local absoluteSize = overlay.AbsoluteSize
    local v184 = absoluteSize.Y / 2 / (math.tan((math.rad(camera.FieldOfView / 2))) * -objectSpacePoint.Z)

    return Vector2.new((absoluteSize.X / 2) + (objectSpacePoint.X * v184), absoluteSize.Y / 2 - (objectSpacePoint.Y * v184)), v184
end

local function flat(stage, a187, image, imageColor3: Color3, a190, a191, a192: number, a193: number, a194: nil)
    --[[
      name: flat
      line: 493
      upvalues:
        debris (copy, index: 1)
        run (copy, index: 2)
        project (copy, index: 3)
    ]]
    local overlay = stage.overlay

    if not overlay or image == "" then
        return
    end

    local skinFx = Instance.new("ImageLabel")
    skinFx.Name = "SkinFx"
    skinFx.BackgroundTransparency = 1
    skinFx.AnchorPoint = Vector2.new(0.5, 0.5)
    skinFx.Image = image
    skinFx.ImageColor3 = imageColor3
    skinFx.ImageTransparency = 1
    skinFx.ZIndex = overlay.ZIndex
    skinFx.Parent = overlay

    if stage.owned then
        table.insert(stage.owned, skinFx)
    else
        debris:AddItem(skinFx, 5)
    end

    run(
        stage,
        function(a197)
            --[[
              line: 508
              upvalues:
                a192 (copy, index: 1)
                skinFx (copy, index: 2)
                a187 (copy, index: 3)
                a194 (copy, index: 4)
                project (copy, index: 5)
                stage (copy, index: 6)
                a190 (copy, index: 7)
                a191 (copy, index: 8)
                a193 (copy, index: 9)
            ]]
            local imageTransparency
            local v199 = a197 / a192

            if 1 <= v199 then
                skinFx:Destroy()
                return false
            end

            local vector2, v201 = project(stage, a187 + ((a194 or Vector3.new(0, 0, 0)) * a197))
            if not vector2 then
                skinFx.Visible = false
                return true
            end

            skinFx.Visible = true
            local v202 = a191 - a190
            local v203 = 1 - math.clamp(v199, 0, 1)
            local v204 = (a190 + (v202 * (1 - ((v203 * v203) * v203)))) * v201
            skinFx.Size = UDim2.fromOffset(v204, v204)
            skinFx.Position = UDim2.fromOffset(vector2.X, vector2.Y)

            if not (v199 < 0.12) then
                imageTransparency = a193 + (1 - a193) * (((v199 - 0.12) / 0.88) ^ 1.4)
            else
                imageTransparency = 1 - (1 - a193) * (v199 / 0.12)
            end

            skinFx.ImageTransparency = imageTransparency

            return true
        end
    )
end

local function glow(stage, a207, color3: Color3, a209: number, a210: number, a211: number, a212: number)
    --[[
      name: glow
      line: 531
      upvalues:
        flat (copy, index: 1)
        ui (copy, index: 2)
        spray (copy, index: 3)
    ]]
    local size = stage.size

    if stage.viewport then
        flat(stage, a207, (ui().Icons.Glow or ""), color3, a209 * size, a210 * size, a211, a212)
        return
    end

    spray(stage, a207, {texture = "rbxassetid://120877893267841", light = 0.3, influence = 0, rot = 0, n = 1, colors = {color3}, size = {0, a209, 1, a210}, alpha = {0, a212, 1, 1}, speed = {0, 0}, life = {a211, a211}}, 1 / math.max(stage.scale, 0.01))
end

local function ringWave(stage, vector3: Vector3, color3: Color3, a218: number, a219: number, a220: number, a221: number)
    --[[
      name: ringWave
      line: 552
      upvalues:
        ui (copy, index: 1)
        flat (copy, index: 2)
        spray (copy, index: 3)
    ]]
    local ring = ui().Fx.Ring or ""

    if stage.viewport then
        flat(stage, vector3, ring, color3, a218 * stage.size, a219 * stage.size, a220, a221)
        return
    end

    if ring == "" then
        return
    end

    spray(stage, vector3, {light = 0.25, influence = 0, rot = 0, n = 1, texture = ring, colors = {color3}, size = {0, a218, 1, a219}, alpha = {0, a221, 1, 1}, speed = {0, 0}, life = {a220, a220}}, 1 / math.max(stage.scale, 0.01))
end

local function disc(stage, a225, color3: Color3, a227: number, a228: number, a229: number, transparency: number, a231: nil)
    --[[
      name: disc
      line: 576
      upvalues:
        part (copy, index: 1)
        run (copy, index: 2)
    ]]
    local size = stage.size
    local part2 = part(stage, Vector3.new(0.05, (a227 * 2) * size, (a227 * 2) * size), CFrame.new(a225 + Vector3.new(0, 0.05999999865889549, 0)) * CFrame.Angles(0, 0, 1.5707963267948966), color3, transparency, Enum.PartType.Cylinder)

    run(
        stage,
        function(a234)
            --[[
              line: 579
              upvalues:
                a229 (copy, index: 1)
                part2 (copy, index: 2)
                a227 (copy, index: 3)
                a228 (copy, index: 4)
                a231 (copy, index: 5)
                size (copy, index: 6)
                transparency (copy, index: 7)
            ]]
            local v235 = a234 / a229

            if 1 <= v235 then
                part2:Destroy()
                return false
            end

            local v236 = a228 - a227
            local v237 = a231 or a229 * 0.4
            local v238 = 1 - math.clamp(a234 / v237, 0, 1)
            local v239 = (a227 + (v236 * (1 - ((v238 * v238) * v238)))) * 2 * size
            part2.Size = Vector3.new(0.05, v239, v239)
            part2.Transparency = transparency + ((1 - transparency) * math.clamp((v235 - 0.3) / 0.7, 0, 1))

            return true
        end
    )
end

local function tint(stage, adornee: Instance?, targetValue: Color3, a244: number, a245: number)
    --[[
      name: tint
      line: 595
      upvalues:
        run (copy, index: 1)
        debris (copy, index: 2)
    ]]
    if not adornee or not adornee.Parent then
        return
    end

    if stage.viewport then
        local v246 = {}

        for _, descendant in adornee:GetDescendants() do
            if descendant:IsA("BasePart") then
                table.insert(v246, {descendant, descendant.Color})
            end
        end

        run(
            stage,
            function(a249)
                --[[
                  line: 606
                  upvalues:
                    a244 (copy, index: 1)
                    a245 (copy, index: 2)
                    v246 (copy, index: 3)
                    targetValue (copy, index: 4)
                ]]
                local v250 = a249 / a244
                local v251 = if v250 < 0.12 then v250 / 0.12 else 1 - (v250 - 0.12) / 0.88
                local v252 = math.clamp(v251, 0, 1) * (1 - a245)

                for _, startValues in v246 do
                    local instance = startValues[1]
                    local startValue = startValues[2]
                    local alpha = 1 <= v250 and 0 or v252
                    instance.Color = startValue:Lerp(targetValue, alpha)
                end

                local v258 = v250 < 1
                return v258
            end
        )

        return
    end

    if not stage.highlights then
        return
    end

    local skinFxTint = Instance.new("Highlight")
    skinFxTint.Name = "SkinFxTint"
    skinFxTint.Adornee = adornee
    skinFxTint.FillColor = targetValue
    skinFxTint.OutlineColor = targetValue
    skinFxTint.FillTransparency = 1
    skinFxTint.OutlineTransparency = 1
    skinFxTint.DepthMode = Enum.HighlightDepthMode.Occluded
    skinFxTint.Parent = stage.parent
    local v260 = a244 + 1

    if stage.owned then
        table.insert(stage.owned, skinFxTint)
    else
        debris:AddItem(skinFxTint, v260 or 5)
    end

    run(
        stage,
        function(a261)
            --[[
              line: 630
              upvalues:
                a244 (copy, index: 1)
                adornee (copy, index: 2)
                skinFxTint (copy, index: 3)
                a245 (copy, index: 4)
            ]]
            local v262 = a261 / a244

            if 1 <= v262 or not adornee.Parent then
                skinFxTint:Destroy()
                return false
            end

            local v263 = if v262 < 0.12 then v262 / 0.12 else 1 - (v262 - 0.12) / 0.88
            skinFxTint.FillTransparency = 1 - ((1 - a245) * math.clamp(v263, 0, 1))
            skinFxTint.OutlineTransparency = 1 - (math.clamp(v263, 0, 1) * 0.35)

            return true
        end
    )
end

local function segCf(vector3: Vector3, a266)
    --[[
      name: segCf
      line: 644
    ]]
    local vector32
    local v268 = a266 - vector3

    if v268.Magnitude < 0.001 then
        return CFrame.new(vector3)
    end

    local v269 = (vector3 + a266) / 2

    if not (0.98 < math.abs(v268.Unit.Y)) then
        vector32 = Vector3.new(0, 1, 0)
    else
        vector32 = Vector3.new(1, 0, 0)
    end

    return CFrame.lookAt(v269, v269 + v268, vector32) * CFrame.Angles(-1.5707963267948966, 0, 0)
end

local effects = {}
local modules = {}

if const skinFxEffects = replicatedStorage:WaitForChild("Shared"):FindFirstChild("SkinFxEffects") then
    for _, child in skinFxEffects:GetChildren() do
        if child:IsA("ModuleScript") then
            modules[child.Name] = child
        end
    end
end

local SkinFxKit = nil
local options = {texture = "rbxassetid://121298090783218", accel = Vector3.new(0, -10, 0), drag = 3, spread = 180, light = 0.3, influence = 0.2, rot = 200, n = 30, colors = {color3FromRGB(196, 222, 246), color3FromRGB(150, 194, 236)}, size = {0, 0.34, 0.5, 0.4, 1, 0}, alpha = {0, 0, 0.7, 0.3, 1, 1}, speed = {9, 18}, life = {0.5, 0.9}, vp = {size = 0.22, max = 10, alpha = 0.1, shape = Enum.PartType.Block}}

effects.frostbite = function(stage, a278, adornee: Instance?)
    --[[
      line: 692
      upvalues:
        groundAt (copy, index: 1)
        workspace (copy, index: 2)
        color3FromRGB (copy, index: 3)
        part (copy, index: 4)
        random (copy, index: 5)
        rnd (copy, index: 6)
        glow (copy, index: 7)
        tint (copy, index: 8)
        run (copy, index: 9)
        bit (copy, index: 10)
        spray (copy, index: 11)
        options (copy, index: 12)
        disc (copy, index: 13)
    ]]
    local size = stage.size
    local v281 = a278 + Vector3.new(0, -0.35 * stage.body, 0)
    local v282 = groundAt(stage, a278, adornee)
    local v284 = if const camera = stage.camera or workspace.CurrentCamera then camera.CFrame.Position else Vector3.new(0, 10, 20)
    local vector3 = Vector3.new(v284.X - v281.X, 0, v284.Z - v281.Z)

    if vector3.Magnitude < 0.05 then
        vector3 = Vector3.new(0, 0, 1)
    end

    local cframe = CFrame.lookAt(v281, v281 + vector3)
    local color3 = color3FromRGB(150, 196, 236)
    local color32 = color3FromRGB(108, 162, 220)
    local color33 = color3FromRGB(186, 216, 242)
    local v290 = Vector3.new(3.299999952316284, 5.599999904632568, 2.5) * size
    local part2 = part(stage, v290 * 0.6, cframe, color3, 0.5)
    part2.Reflectance = 0.12
    local v292 = {}

    for index = 1, 5 do
        local v294 = ((index / 5) * math.pi) * 2 + random:NextNumber(-0.3, 0.3)
        local h = random:NextNumber(1.2, 2) * size
        local vector32 = Vector3.new(v281.X + ((math.cos(v294) * 1.7) * size), v282.Y, v281.Z + ((math.sin(v294) * 1.7) * size))
        local cf = (CFrame.new(vector32) * CFrame.Angles(0, -v294, 0)) * CFrame.Angles(0, 0, -0.4188790204786391) * CFrame.new(0, h / 2, 0)
        table.insert(v292, {p = part(stage, Vector3.new(0.5 * size, 0.01, 0.5 * size), cf, color32, 0.35), cf = cf, h = h})
    end

    local v298 = {}

    for _ = 1, 4 do
        local vector33 = Vector3.new(random:NextNumber(-1.1, 1.1) * size, random:NextNumber(-2.1, 2.1) * size, (-v290.Z / 2) - (0.03 * size))
        local cf = cframe * CFrame.new(vector33) * CFrame.Angles(0, 0, rnd(-1, 1))
        table.insert(v298, {p = part(stage, Vector3.new(0.07 * size, 0.01, 0.04 * size), cf, color3FromRGB(70, 118, 170), 1), cf = cf, len = random:NextNumber(1.2, 2.2) * size, at = random:NextNumber(0.22, 0.36)})
    end

    glow(stage, v281, color3FromRGB(160, 206, 242), 2, 6, 0.3, 0.55)
    tint(stage, adornee, color3FromRGB(140, 192, 240), 0.65, 0.6)

    run(
        stage,
        function(a302)
            --[[
              line: 719
              upvalues:
                part2 (copy, index: 1)
                v292 (copy, index: 2)
                v298 (copy, index: 3)
                stage (copy, index: 4)
                cframe (copy, index: 5)
                random (copy, index: 6)
                size (copy, index: 7)
                part (copy, index: 8)
                color3 (copy, index: 9)
                color32 (copy, index: 10)
                color33 (copy, index: 11)
                v281 (copy, index: 12)
                bit (copy, index: 13)
                v282 (copy, index: 14)
                run (copy, index: 15)
                spray (copy, index: 16)
                options (copy, index: 17)
                glow (copy, index: 18)
                color3FromRGB (copy, index: 19)
                disc (copy, index: 20)
                v290 (copy, index: 21)
            ]]
            if not (0.55 <= a302) then
                local v303

                if not (a302 < 0.12) then
                    v303 = not (a302 < 0.22) and 1 or 1.06 - 0.06 * ((a302 - 0.12) / 0.1)
                else
                    local v304 = 1 - math.clamp(a302 / 0.12, 0, 1)
                    v303 = (1 - ((v304 * v304) * v304)) * 0.46 + 0.6
                end

                part2.Size = v290 * v303

                for _, v306 in v292 do
                    local y = v306.h * v303
                    v306.p.Size = Vector3.new((0.5 * size) * v303, y, (0.5 * size) * v303)
                    v306.p.CFrame = v306.cf * CFrame.new(0, (y - v306.h) / 2, 0)
                end

                for _, v309 in v298 do
                    local clampedValue = math.clamp((a302 - v309.at) / 0.1, 0, 1)

                    if 0 < clampedValue then
                        local len = v309.len
                        local v312 = 1 - math.clamp(clampedValue, 0, 1)
                        local v313 = len * (1 - ((v312 * v312) * v312))
                        v309.p.Size = Vector3.new(0.07 * size, math.max(v313, 0.01), 0.04 * size)
                        v309.p.Transparency = 0.15
                    end
                end

                return true
            end

            part2:Destroy()

            for _, v315 in v292 do
                v315.p:Destroy()
            end

            for _, v317 in v298 do
                v317.p:Destroy()
            end

            local v318 = {}

            for _ = 1, math.max(7, (math.floor((math.max(stage.scale, 0.6) * 12) + 0.5))) do
                local v320
                local position = (cframe * CFrame.new(random:NextNumber(-1.4, 1.4) * size, random:NextNumber(-2.5, 2.5) * size, random:NextNumber(-1, 1) * size)).Position
                local v322 = random:NextNumber(0.4, 0.85) * size
                local v323 = {color3, color32, color33}
                local p = part(stage, Vector3.new(1, 1, 1) * v322, CFrame.new(position), v323[random:NextInteger(1, #v323)], 0.25)
                local v325 = position - v281

                if not (0.01 < v325.Magnitude) then
                    local v326 = random:NextNumber(0, math.tau)
                    v320 = Vector3.new(math.cos(v326), 0, (math.sin(v326)))
                else
                    v320 = v325.Unit
                end

                table.insert(v318, (bit(p, position, ((v320 * random:NextNumber(10, 18)) * size) + Vector3.new(0, random:NextNumber(6, 12) * size, 0), {fade = 0.5, a0 = 0.25, shrink = 0.5, drag = 0.6, spin = 12, life = random:NextNumber(0.9, 1.1), grav = 48 * size, floor = v282.Y + (v322 / 2)})))
            end

            if #v318 ~= 0 then
                run(
                    stage,
                    function(a327, a328)
                        --[[
                          line: 300
                          upvalues:
                            v318 (copy, index: 1)
                        ]]
                        local v329 = false

                        for _, v331 in v318 do
                            local p = v331.p

                            if v331.life <= a327 then
                                if p.Parent then
                                    p:Destroy()
                                end
                            else
                                v329 = true
                                local v333 = math.exp(-v331.drag * a328)
                                v331.vel = Vector3.new(v331.vel.X * v333, (v331.vel.Y * v333) - (v331.grav * a328), v331.vel.Z * v333)
                                local pos = v331.pos + v331.vel * a328
                                local floor = v331.floor

                                if floor and pos.Y < floor then
                                    pos = Vector3.new(pos.X, floor, pos.Z)
                                    v331.vel = Vector3.new(v331.vel.X * 0.4, math.abs(v331.vel.Y) * 0.18, v331.vel.Z * 0.4)
                                    v331.spin *= 0.4
                                end

                                v331.pos = pos
                                v331.rot *= CFrame.Angles(v331.spin.X * a328, v331.spin.Y * a328, v331.spin.Z * a328)
                                local clampedValue = math.clamp((a327 - v331.fade) / math.max(v331.life - v331.fade, 0.01), 0, 1)
                                p.Transparency = v331.a0 + ((1 - v331.a0) * clampedValue)

                                if 0 < v331.shrink then
                                    p.Size = v331.size * (1 - (v331.shrink * clampedValue))
                                end

                                local c0 = v331.c0
                                local c1 = v331.c1

                                if c0 and c1 then
                                    p.Color = c0:Lerp(c1, (math.clamp(a327 / (v331.life * 0.7), 0, 1)))
                                end

                                p.CFrame = CFrame.new(pos) * v331.rot
                            end
                        end

                        return v329
                    end
                )
            end

            spray(stage, v281, options)
            glow(stage, v281, color3FromRGB(160, 206, 242), 3, 9, 0.4, 0.5)
            disc(stage, v282, color33, 1, 7, 1, 0.5)

            return false
        end
    )
end

local options2 = {texture = "rbxassetid://112265693545203", accel = Vector3.new(0, -26, 0), drag = 1.2, spread = 18, light = 0.4, influence = 0, rot = 0, n = 42, colors = {color3FromRGB(255, 176, 70), color3FromRGB(236, 96, 30), color3FromRGB(170, 50, 22)}, size = {0, 0.5, 0.6, 0.35, 1, 0}, alpha = {0, 0, 0.7, 0.2, 1, 1}, speed = {20, 34}, life = {0.7, 1.2}, vp = {size = 0.24, max = 12, alpha = 0, shape = Enum.PartType.Ball}}
local options3 = {texture = "rbxasset://textures/particles/smoke_main.dds", accel = Vector3.new(0, 2, 0), drag = 1.5, spread = 30, light = 0, influence = 0.6, rot = 30, n = 8, colors = {color3FromRGB(58, 48, 44), color3FromRGB(40, 34, 32)}, size = {0, 1.8, 1, 5}, alpha = {0, 1, 0.2, 0.45, 1, 1}, speed = {4, 8}, life = {1.1, 1.6}, vp = {size = 0.9, max = 4, alpha = 0.55, shape = Enum.PartType.Ball}}

effects.molten = function(stage, a342, a343)
    --[[
      line: 807
      upvalues:
        groundAt (copy, index: 1)
        color3FromRGB (copy, index: 2)
        part (copy, index: 3)
        random (copy, index: 4)
        run (copy, index: 5)
        spray (copy, index: 6)
        options2 (copy, index: 7)
        options3 (copy, index: 8)
        bit (copy, index: 9)
        glow (copy, index: 10)
    ]]
    local size = stage.size
    local body = stage.body
    local v346 = groundAt(stage, a342, a343)
    local color3 = color3FromRGB(44, 34, 32)
    local startValue = color3FromRGB(255, 122, 40)
    local targetValue = color3FromRGB(110, 40, 22)
    local v350 = 4.6 * size
    local part2 = part(stage, Vector3.new(0.08 * size, 0.1, 0.1), CFrame.new(v346 + Vector3.new(0, 0.05 * size, 0)) * CFrame.Angles(0, 0, 1.5707963267948966), color3, 0.05, Enum.PartType.Cylinder)
    local v352 = {}

    for index = 1, 7 do
        local rotationY = ((index / 7) * math.pi) * 2 + random:NextNumber(-0.25, 0.25)
        local len = random:NextNumber(2.4, 3.9) * size
        local cf = CFrame.new(v346 + Vector3.new(0, 0.12 * size, 0)) * CFrame.Angles(0, rotationY, 0)
        table.insert(v352, {p = part(stage, Vector3.new(0.16 * size, 0.06 * size, 0.01), cf, startValue, 0.1), cf = cf, len = len})
    end

    run(
        stage,
        function(a357)
            --[[
              line: 821
              upvalues:
                part2 (copy, index: 1)
                v352 (copy, index: 2)
                v350 (copy, index: 3)
                size (copy, index: 4)
                startValue (copy, index: 5)
                targetValue (copy, index: 6)
            ]]
            if 1.7 <= a357 then
                part2:Destroy()

                for _, v359 in v352 do
                    v359.p:Destroy()
                end

                return false
            end

            local v360 = v350 * 2
            local v361 = math.clamp(a357 / 0.16, 0, 1) - 1
            local v362 = v360 * ((((v361 * 2.9) * v361) * v361) + 1 + ((v361 * 1.9) * v361))
            part2.Size = Vector3.new(0.08 * size, math.max(v362, 0.1), (math.max(v362, 0.1)))
            part2.Transparency = (math.clamp((a357 - 1) / 0.7, 0, 1) * 0.95) + 0.05
            local alpha = math.clamp((a357 - 0.3) / 0.9, 0, 1)

            for _, v365 in v352 do
                local len = v365.len
                local v367 = 1 - math.clamp(a357 / 0.14, 0, 1)
                local v368 = len * (1 - ((v367 * v367) * v367))
                v365.p.Size = Vector3.new(0.16 * size, 0.06 * size, (math.max(v368, 0.01)))
                v365.p.CFrame = v365.cf * CFrame.new(0, 0, -v368 / 2)
                v365.p.Color = startValue:Lerp(targetValue, alpha)
                v365.p.Transparency = (math.clamp((a357 - 0.9) / 0.7, 0, 1) * 0.9) + 0.1
            end

            return true
        end
    )

    spray(stage, v346 + Vector3.new(0, 0.5 * body, 0), options2)
    spray(stage, v346 + Vector3.new(0, 1 * body, 0), options3)
    local v369 = {}

    for _ = 1, math.max(5, (math.floor((math.max(stage.scale, 0.6) * 9) + 0.5))) do
        local v371 = random:NextNumber(0.35, 0.6) * size
        local p = part(stage, Vector3.new(1, 1, 1) * v371, CFrame.new(v346), color3FromRGB(240, 110, 34), 0, Enum.PartType.Ball)
        local pos = v346 + Vector3.new(0, 0.6 * body, 0)
        local v374 = random:NextNumber(0, math.tau)
        table.insert(v369, (bit(p, pos, ((Vector3.new(math.cos(v374), 0, (math.sin(v374))) * random:NextNumber(3, 8)) * size) + Vector3.new(0, random:NextNumber(16, 26) * size, 0), {fade = 1, shrink = 0.3, drag = 0.3, spin = 4, life = random:NextNumber(1.3, 1.6), grav = 50 * size, floor = v346.Y + (v371 / 2), c0 = color3FromRGB(240, 110, 34), c1 = color3FromRGB(58, 42, 38)})))
    end

    if #v369 ~= 0 then
        run(
            stage,
            function(a375, a376)
                --[[
                  line: 300
                  upvalues:
                    v369 (copy, index: 1)
                ]]
                local v377 = false

                for _, v379 in v369 do
                    local p = v379.p

                    if v379.life <= a375 then
                        if p.Parent then
                            p:Destroy()
                        end
                    else
                        v377 = true
                        local v381 = math.exp(-v379.drag * a376)
                        v379.vel = Vector3.new(v379.vel.X * v381, (v379.vel.Y * v381) - (v379.grav * a376), v379.vel.Z * v381)
                        local pos = v379.pos + v379.vel * a376
                        local floor = v379.floor

                        if floor and pos.Y < floor then
                            pos = Vector3.new(pos.X, floor, pos.Z)
                            v379.vel = Vector3.new(v379.vel.X * 0.4, math.abs(v379.vel.Y) * 0.18, v379.vel.Z * 0.4)
                            v379.spin *= 0.4
                        end

                        v379.pos = pos
                        v379.rot *= CFrame.Angles(v379.spin.X * a376, v379.spin.Y * a376, v379.spin.Z * a376)
                        local clampedValue = math.clamp((a375 - v379.fade) / math.max(v379.life - v379.fade, 0.01), 0, 1)
                        p.Transparency = v379.a0 + ((1 - v379.a0) * clampedValue)

                        if 0 < v379.shrink then
                            p.Size = v379.size * (1 - (v379.shrink * clampedValue))
                        end

                        local c0 = v379.c0
                        local c1 = v379.c1

                        if c0 and c1 then
                            p.Color = c0:Lerp(c1, (math.clamp(a375 / (v379.life * 0.7), 0, 1)))
                        end

                        p.CFrame = CFrame.new(pos) * v379.rot
                    end
                end

                return v377
            end
        )
    end

    glow(stage, v346 + Vector3.new(0, 1.2 * body, 0), color3FromRGB(255, 138, 56), 3, 8, 0.4, 0.5)
end

local options4 = {texture = "rbxassetid://121298090783218", accel = Vector3.new(0, -4, 0), drag = 2.5, spread = 180, light = 0.3, influence = 0, rot = 220, n = 18, colors = {color3FromRGB(240, 196, 92), color3FromRGB(214, 160, 60)}, size = {0, 0, 0.3, 0.45, 1, 0}, alpha = {0, 0, 1, 0.4}, speed = {6, 12}, life = {0.5, 0.9}, vp = {size = 0.22, max = 8, alpha = 0, shape = Enum.PartType.Block}}

effects.tanqr = function(stage, vector3: Vector3, a390)
    --[[
      line: 882
      upvalues:
        groundAt (copy, index: 1)
        ui (copy, index: 2)
        part (copy, index: 3)
        color3FromRGB (copy, index: 4)
        run (copy, index: 5)
        workspace (copy, index: 6)
        random (copy, index: 7)
        bit (copy, index: 8)
        ringWave (copy, index: 9)
        glow (copy, index: 10)
        spray (copy, index: 11)
        options4 (copy, index: 12)
    ]]
    local size = stage.size
    local body = stage.body
    local v393 = groundAt(stage, vector3, a390)
    local vector32 = vector3 + Vector3.new(0, (2.4 * body) + (1.1 * size), 0)
    local tanqrEmblem = ui().Icons.TanqrEmblem or ""

    if tanqrEmblem ~= "" then
        local parent = part(stage, Vector3.new(0.009999999776482582, 0.009999999776482582, 0.05000000074505806), CFrame.new(vector32), color3FromRGB(0, 0, 0), 1)
        local decal = Instance.new("Decal")
        decal.Face = Enum.NormalId.Front
        decal.Texture = tanqrEmblem
        decal.Parent = parent

        run(
            stage,
            function(a398)
                --[[
                  line: 893
                  upvalues:
                    parent (copy, index: 1)
                    size (copy, index: 2)
                    vector32 (copy, index: 3)
                    stage (copy, index: 4)
                    workspace (copy, index: 5)
                    decal (copy, index: 6)
                ]]
                local v399

                if 1.5 <= a398 then
                    parent:Destroy()
                    return false
                end

                if not (a398 < 0.14) then
                    v399 = not (a398 < 0.26) and 1 or 1.18 - 0.18 * ((a398 - 0.14) / 0.12)
                else
                    local v400 = 1 - math.clamp(a398 / 0.14, 0, 1)
                    v399 = (1 - ((v400 * v400) * v400)) * 1.18
                end

                local v401 = v399 * 2.6 * size
                local v402 = 1.2 * size
                local v403 = 1 - math.clamp(a398 / 1.5, 0, 1)
                local v404 = vector32 + Vector3.new(0, v402 * (1 - ((v403 * v403) * v403)), 0)
                parent.Size = Vector3.new(math.max(v401, 0.01), math.max(v401, 0.01), 0.05)
                local cframeLookAt = CFrame.lookAt
                local v407 = if const camera = stage.camera or workspace.CurrentCamera then camera.CFrame.Position else Vector3.new(0, 10, 20)
                parent.CFrame = cframeLookAt(v404, v407)
                decal.Transparency = math.clamp((a398 - 0.95) / 0.5, 0, 1)

                return true
            end
        )
    end

    local v408 = {}
    local v409 = math.max(10, (math.floor((math.max(stage.scale, 0.5) * 24) + 0.5)))
    local v410 = {color3FromRGB(132, 72, 204), color3FromRGB(230, 182, 70), color3FromRGB(86, 44, 140)}

    for _ = 1, v409 do
        local p = part(stage, Vector3.new(0.3400000035762787, 0.20000000298023224, 0.029999999329447746) * size, CFrame.new(vector3), v410[random:NextInteger(1, #v410)], 0)
        local pos = vector3 + Vector3.new(0, 1 * body, 0)
        local v414 = random:NextNumber(0, math.tau)
        table.insert(v408, (bit(p, pos, ((Vector3.new(math.cos(v414), 0, (math.sin(v414))) * random:NextNumber(4, 10)) * size) + Vector3.new(0, random:NextNumber(12, 19) * size, 0), {fade = 1, drag = 2.4, spin = 12, life = random:NextNumber(1.4, 1.8), grav = 26 * size, floor = v393.Y + (0.05 * size)})))
    end

    if #v408 ~= 0 then
        run(
            stage,
            function(a415, a416)
                --[[
                  line: 300
                  upvalues:
                    v408 (copy, index: 1)
                ]]
                local v417 = false

                for _, v419 in v408 do
                    local p = v419.p

                    if v419.life <= a415 then
                        if p.Parent then
                            p:Destroy()
                        end
                    else
                        v417 = true
                        local v421 = math.exp(-v419.drag * a416)
                        v419.vel = Vector3.new(v419.vel.X * v421, (v419.vel.Y * v421) - (v419.grav * a416), v419.vel.Z * v421)
                        local pos = v419.pos + v419.vel * a416
                        local floor = v419.floor

                        if floor and pos.Y < floor then
                            pos = Vector3.new(pos.X, floor, pos.Z)
                            v419.vel = Vector3.new(v419.vel.X * 0.4, math.abs(v419.vel.Y) * 0.18, v419.vel.Z * 0.4)
                            v419.spin *= 0.4
                        end

                        v419.pos = pos
                        v419.rot *= CFrame.Angles(v419.spin.X * a416, v419.spin.Y * a416, v419.spin.Z * a416)
                        local clampedValue = math.clamp((a415 - v419.fade) / math.max(v419.life - v419.fade, 0.01), 0, 1)
                        p.Transparency = v419.a0 + ((1 - v419.a0) * clampedValue)

                        if 0 < v419.shrink then
                            p.Size = v419.size * (1 - (v419.shrink * clampedValue))
                        end

                        local c0 = v419.c0
                        local c1 = v419.c1

                        if c0 and c1 then
                            p.Color = c0:Lerp(c1, (math.clamp(a415 / (v419.life * 0.7), 0, 1)))
                        end

                        p.CFrame = CFrame.new(pos) * v419.rot
                    end
                end

                return v417
            end
        )
    end

    ringWave(stage, vector3 + Vector3.new(0, 0.8 * body, 0), color3FromRGB(230, 182, 70), 1, 10, 0.45, 0.35)
    glow(stage, vector3 + Vector3.new(0, 0.8 * body, 0), color3FromRGB(150, 96, 220), 2, 7, 0.4, 0.55)
    spray(stage, vector32, options4)
end

local options5 = {texture = "rbxassetid://112265693545203", accel = Vector3.new(0, 5, 0), drag = 1, spread = 35, light = 0.4, influence = 0, rot = 0, n = 26, area = Vector3.new(2.5999999046325684, 0.5, 2.5999999046325684), colors = {color3FromRGB(255, 176, 80), color3FromRGB(214, 80, 30)}, size = {0, 0.32, 1, 0}, alpha = {0, 0, 0.7, 0.25, 1, 1}, speed = {4, 9}, life = {0.7, 1.2}, vp = {size = 0.2, max = 10, alpha = 0, shape = Enum.PartType.Ball}}
local options6 = {texture = "rbxassetid://112265693545203", accel = Vector3.new(0, -6, 0), drag = 2.5, spread = 180, light = 0.4, influence = 0, rot = 0, n = 22, colors = {color3FromRGB(255, 186, 90), color3FromRGB(226, 96, 34)}, size = {0, 0.36, 1, 0}, alpha = {0, 0, 0.7, 0.2, 1, 1}, speed = {8, 15}, life = {0.5, 0.9}, vp = {size = 0.2, max = 10, alpha = 0, shape = Enum.PartType.Ball}}

effects.yuleGoat = function(stage, vector3: Vector3, a431)
    --[[
      line: 960
      upvalues:
        groundAt (copy, index: 1)
        color3FromRGB (copy, index: 2)
        random (copy, index: 3)
        part (copy, index: 4)
        run (copy, index: 5)
        spray (copy, index: 6)
        options5 (copy, index: 7)
        bit (copy, index: 8)
        disc (copy, index: 9)
        options6 (copy, index: 10)
        glow (copy, index: 11)
    ]]
    local size = stage.size
    local body = stage.body
    local v434 = groundAt(stage, vector3, a431)
    local v435 = {color3FromRGB(214, 178, 96), color3FromRGB(190, 150, 72), color3FromRGB(226, 196, 120)}
    local targetValue = color3FromRGB(214, 104, 40)
    local v437 = math.max(8, (math.floor((math.max(stage.scale, 0.6) * 14) + 0.5)))
    local v438 = {}

    for index = 1, v437 do
        local c = v435[random:NextInteger(1, #v435)]
        table.insert(v438, {p = part(stage, Vector3.new(0.10000000149011612, 0.8999999761581421, 0.10000000149011612) * size, CFrame.new(v434), c, 0), a = ((index / v437) * math.pi) * 2, h = random:NextNumber(-0.4, 0.4) * size, c = c, tilt = random:NextNumber(0.4, 0.9)})
    end

    run(
        stage,
        function(a441)
            --[[
              line: 973
              upvalues:
                v438 (copy, index: 1)
                size (copy, index: 2)
                v434 (copy, index: 3)
                vector3 (copy, index: 4)
                targetValue (copy, index: 5)
            ]]
            local v442 = a441 / 1.25

            if 1 <= v442 then
                for _, v444 in v438 do
                    v444.p:Destroy()
                end

                return false
            end

            local v445 = (1.9 - (1.3 * v442)) * size
            local v446 = v434.Y + (0.3 * size) + 6.2 * size * (v442 ^ 0.85)

            for _, v448 in v438 do
                local v449
                local v450 = v448.a + a441 * 7.5
                local vector32 = Vector3.new(vector3.X + (math.cos(v450) * v445), v446 + v448.h, vector3.Z + (math.sin(v450) * v445))
                local unit = Vector3.new(-math.sin(v450), 0.6, (math.cos(v450))).Unit
                local p = v448.p
                local v454 = vector32 - (unit * 0.45) * size
                local v455 = vector32 + (unit * 0.45) * size
                local v456 = v455 - v454

                if not (v456.Magnitude < 0.001) then
                    local vector33
                    local v458 = (v454 + v455) / 2

                    if not (0.98 < math.abs(v456.Unit.Y)) then
                        vector33 = Vector3.new(0, 1, 0)
                    else
                        vector33 = Vector3.new(1, 0, 0)
                    end

                    v449 = CFrame.lookAt(v458, v458 + v456, vector33) * CFrame.Angles(-1.5707963267948966, 0, 0)
                else
                    v449 = CFrame.new(v454)
                end

                p.CFrame = v449 * CFrame.Angles(0, 0, v448.tilt * 0.2)
                v448.p.Color = v448.c:Lerp(targetValue, (math.clamp((v442 - 0.35) / 0.5, 0, 1)))
                v448.p.Transparency = math.clamp((v442 - 0.7) / 0.3, 0, 1)
            end

            return true
        end
    )

    spray(stage, v434 + Vector3.new(0, 0.5 * body, 0), options5)
    local v459 = {}

    for _ = 1, 4 do
        local p = part(stage, Vector3.new(0.14000000059604645, 1.2999999523162842, 0.029999999329447746) * size, CFrame.new(vector3), color3FromRGB(176, 32, 40), 0)
        local pos = vector3 + Vector3.new(0, 1 * body, 0)
        local v463 = random:NextNumber(0, math.tau)
        table.insert(v459, (bit(p, pos, ((Vector3.new(math.cos(v463), 0, (math.sin(v463))) * random:NextNumber(6, 10)) * size) + Vector3.new(0, random:NextNumber(9, 14) * size, 0), {life = 1.5, fade = 1, drag = 2.2, spin = 7, grav = 22 * size, floor = v434.Y + (0.05 * size)})))
    end

    if #v459 ~= 0 then
        run(
            stage,
            function(a464, a465)
                --[[
                  line: 300
                  upvalues:
                    v459 (copy, index: 1)
                ]]
                local v466 = false

                for _, v468 in v459 do
                    local p = v468.p

                    if v468.life <= a464 then
                        if p.Parent then
                            p:Destroy()
                        end
                    else
                        v466 = true
                        local v470 = math.exp(-v468.drag * a465)
                        v468.vel = Vector3.new(v468.vel.X * v470, (v468.vel.Y * v470) - (v468.grav * a465), v468.vel.Z * v470)
                        local pos = v468.pos + v468.vel * a465
                        local floor = v468.floor

                        if floor and pos.Y < floor then
                            pos = Vector3.new(pos.X, floor, pos.Z)
                            v468.vel = Vector3.new(v468.vel.X * 0.4, math.abs(v468.vel.Y) * 0.18, v468.vel.Z * 0.4)
                            v468.spin *= 0.4
                        end

                        v468.pos = pos
                        v468.rot *= CFrame.Angles(v468.spin.X * a465, v468.spin.Y * a465, v468.spin.Z * a465)
                        local clampedValue = math.clamp((a464 - v468.fade) / math.max(v468.life - v468.fade, 0.01), 0, 1)
                        p.Transparency = v468.a0 + ((1 - v468.a0) * clampedValue)

                        if 0 < v468.shrink then
                            p.Size = v468.size * (1 - (v468.shrink * clampedValue))
                        end

                        local c0 = v468.c0
                        local c1 = v468.c1

                        if c0 and c1 then
                            p.Color = c0:Lerp(c1, (math.clamp(a464 / (v468.life * 0.7), 0, 1)))
                        end

                        p.CFrame = CFrame.new(pos) * v468.rot
                    end
                end

                return v466
            end
        )
    end

    disc(stage, v434, color3FromRGB(214, 110, 40), 1.2, 6, 1, 0.55)

    local v476 = function()
        --[[
          line: 1008
          upvalues:
            spray (copy, index: 1)
            stage (copy, index: 2)
            vector3 (copy, index: 3)
            body (copy, index: 4)
            options6 (copy, index: 5)
            glow (copy, index: 6)
            color3FromRGB (copy, index: 7)
        ]]
        spray(stage, vector3 + Vector3.new(0, 3.6 * body, 0), options6)
        glow(stage, vector3 + Vector3.new(0, 3.6 * body, 0), color3FromRGB(240, 140, 60), 2, 6, 0.35, 0.5)
    end

    local v477 = 0.85

    run(
        stage,
        function(a478)
            --[[
              line: 174
              upvalues:
                v477 (copy, index: 1)
                v476 (copy, index: 2)
            ]]
            if v477 <= a478 then
                v476()
                return false
            end

            return true
        end
    )
end

local options7 = {texture = "rbxassetid://120877893267841", accel = Vector3.new(0, 2.200000047683716, 0), drag = 0.8, spread = 50, light = 0.3, influence = 0, rot = 20, n = 26, area = Vector3.new(2.5, 4, 2.5), colors = {color3FromRGB(120, 214, 176), color3FromRGB(96, 186, 196), color3FromRGB(150, 120, 230)}, size = {0, 0.25, 0.5, 0.4, 1, 0}, alpha = {0, 0.1, 0.8, 0.4, 1, 1}, speed = {1.5, 4}, life = {1.1, 1.6}, vp = {size = 0.22, max = 10, alpha = 0.2, shape = Enum.PartType.Ball}}
local v480 = {{Vector2.new(0.3, 0), Vector2.new(0.75, 0.8)}, {Vector2.new(0.75, 0.8), Vector2.new(1.15, 1.6)}, {Vector2.new(0.75, 0.8), Vector2.new(0.42, 1.55)}, {Vector2.new(1, 1.25), Vector2.new(1.6, 1.85)}}

effects.skyStag = function(stage, vector3: Vector3, a483)
    --[[
      line: 1039
      upvalues:
        groundAt (copy, index: 1)
        random (copy, index: 2)
        color3FromRGB (copy, index: 3)
        part (copy, index: 4)
        v480 (copy, index: 5)
        run (copy, index: 6)
        workspace (copy, index: 7)
        spray (copy, index: 8)
        options7 (copy, index: 9)
        glow (copy, index: 10)
    ]]
    local size = stage.size
    local body = stage.body
    local v486 = groundAt(stage, vector3, a483)
    local v487 = random:NextNumber(0, math.tau)
    local v488 = {color3FromRGB(110, 206, 168), color3FromRGB(92, 182, 190), color3FromRGB(120, 214, 176)}
    local color3 = color3FromRGB(146, 112, 222)
    local v490 = {}

    for index = 1, 3 do
        local a = v487 + ((index / 3) * math.pi) * 2
        local base = Vector3.new(vector3.X + ((math.cos(a) * 1.7) * size), v486.Y, vector3.Z + ((math.sin(a) * 1.7) * size))
        table.insert(v490, {lo = part(stage, Vector3.new(2.8 * size, 0.01, 0.06 * size), CFrame.new(base), v488[index], 0.55), hi = part(stage, Vector3.new(2.8 * size, 0.01, 0.06 * size), CFrame.new(base), color3, 0.7), base = base, a = a, ph = random:NextNumber(0, 6)})
    end

    local vector32 = vector3 + Vector3.new(0, 2.1 * body, 0)
    local v495 = {}

    for _, v497 in {-1, 1} do
        for _, v499 in v480 do
            table.insert(v495, {p = part(stage, Vector3.new(0.13 * size, 0.01, 0.13 * size), CFrame.new(vector32), color3FromRGB(170, 216, 198), 0.2), a = Vector3.new(v499[1].X * v497, v499[1].Y, 0), b = Vector3.new(v499[2].X * v497, v499[2].Y, 0)})
        end
    end

    run(
        stage,
        function(a500)
            --[[
              line: 1061
              upvalues:
                v490 (copy, index: 1)
                v495 (copy, index: 2)
                size (copy, index: 3)
                stage (copy, index: 4)
                vector32 (copy, index: 5)
                workspace (copy, index: 6)
            ]]
            if 1.65 <= a500 then
                for _, v502 in v490 do
                    v502.lo:Destroy()
                    v502.hi:Destroy()
                end

                for _, v504 in v495 do
                    v504.p:Destroy()
                end

                return false
            end

            local v505 = 7 * size
            local v506 = 1 - math.clamp(a500 / 0.4, 0, 1)
            local v507 = v505 * (1 - ((v506 * v506) * v506))
            local clampedValue = math.clamp((a500 - 0.9) / 0.6, 0, 1)

            for _, v510 in v490 do
                local cframe = CFrame.Angles(0, -v510.a + 1.5707963267948966 + (math.sin((a500 * 4) + v510.ph) * 0.14), 0)
                local v512 = v507 * 0.55
                local v513 = v507 * 0.45
                v510.lo.Size = Vector3.new(2.8 * size, math.max(v512, 0.01), 0.06 * size)
                v510.lo.CFrame = CFrame.new(v510.base + Vector3.new(0, v512 / 2, 0)) * cframe
                v510.hi.Size = Vector3.new((2.8 * size) * 0.9, math.max(v513, 0.01), 0.06 * size)
                v510.hi.CFrame = CFrame.new(v510.base + Vector3.new(0, v512 + (v513 / 2), 0)) * cframe
                v510.lo.Transparency = (clampedValue * 0.45) + 0.55
                v510.hi.Transparency = (clampedValue * 0.3) + 0.7
            end

            local v514 = 0.6 * size
            local cFrame = 1 - math.clamp(a500 / 1.2, 0, 1)
            local v516 = vector32 + Vector3.new(0, v514 * (1 - ((cFrame * cFrame) * cFrame)), 0)
            local v518 = if const camera = stage.camera or workspace.CurrentCamera then camera.CFrame.Position else Vector3.new(0, 10, 20)
            local v519 = Vector3.new(v518.X - v516.X, 0, v518.Z - v516.Z)

            if v519.Magnitude < 0.05 then
                v519 = Vector3.new(0, 0, 1)
            end

            local cframe = CFrame.lookAt(v516, v516 + v519)
            local v521 = math.clamp(a500 / 0.24, 0, 1) - 1
            local v522 = ((((v521 * 2.9) * v521) * v521) + 1 + ((v521 * 1.9) * v521)) * size
            local clampedValue2 = clampedValue

            for _, v525 in v495 do
                local v526
                local position = (cframe * CFrame.new(v525.a * v522)).Position
                local position2 = (cframe * CFrame.new(v525.b * v522)).Position
                v525.p.Size = Vector3.new(0.13 * size, math.max((position2 - position).Magnitude, 0.01), 0.13 * size)
                local p = v525.p
                local v530 = position2 - position

                if not (v530.Magnitude < 0.001) then
                    local vector3
                    local v532 = (position + position2) / 2

                    if not (0.98 < math.abs(v530.Unit.Y)) then
                        vector3 = Vector3.new(0, 1, 0)
                    else
                        vector3 = Vector3.new(1, 0, 0)
                    end

                    cFrame = CFrame.lookAt(v532, v532 + v530, vector3) * CFrame.Angles(-1.5707963267948966, 0, 0)
                    v526 = v525
                else
                    cFrame = CFrame.new(position)
                    v526 = v525
                end

                p.CFrame = cFrame
                v526.p.Transparency = (clampedValue2 * 0.8) + 0.2
            end

            return true
        end
    )

    spray(stage, vector3, options7)
    glow(stage, vector3 + Vector3.new(0, 0.6 * body, 0), color3FromRGB(110, 200, 176), 2.5, 7, 0.45, 0.55)
end

v6.EFFECTS = effects
local v533 = {}

local function worldStage(a535, size)
    --[[
      name: worldStage
      line: 1105
      upvalues:
        v533 (copy, index: 1)
        workspace (copy, index: 2)
    ]]
    local formattedText = string.format("%.2f|%.2f|%s", a535.scale, size, (tostring(a535.highlights)))
    local v538 = v533[formattedText]

    if v538 and v538.parent.Parent then
        return v538
    end

    local v539 = {viewport = false, overlay = nil, camera = nil, alive = true, owned = nil, ground = nil, body = 1}
    local fx = workspace:FindFirstChild("FX")
    if not fx then
        fx = Instance.new("Folder")
        fx.Name = "FX"
        fx.Parent = workspace
    end

    v539.parent = fx
    v539.scale = a535.scale
    v539.size = size
    v539.highlights = a535.highlights
    v533[formattedText] = v539

    return v539
end

local function rootOf(a542)
    --[[
      name: rootOf
      line: 1128
    ]]
    if typeof(a542) ~= "Instance" or not a542:IsA("Model") then
        return nil
    end

    local v543 = a542:FindFirstChild("HumanoidRootPart") or a542.PrimaryPart

    if v543 and v543:IsA("BasePart") then
        return v543
    end

    return nil
end

local v544 = {}
local v545 = 0
local v546 = {}

function v6.Preload(a547)
    --[[
      name: Preload
      line: 1143
      upvalues:
        modules (copy, index: 1)
        v546 (copy, index: 2)
    ]]
    local contentIdList = {}

    local function collect(text)
        --[[
          name: collect
          line: 1145
          upvalues:
            contentIdList (copy, index: 1)
            collect (copy, index: 2)
        ]]
        if type(text) == "string" and string.find(text, "^rbxassetid://%d+$") then
            table.insert(contentIdList, text)
            return
        end

        if type(text) == "table" then
            for _, text2 in text do
                collect(text2)
            end
        end
    end

    for v553, module in modules do
        if a547 ~= nil and v553 ~= a547 then
            continue
        end

        if not v546[v553] then
            v546[v553] = true
            local success, result = pcall(require, module)

            if success and type(result) == "table" then
                collect(result.textures)
            end
        end
    end

    if 0 < #contentIdList then
        task.spawn(
            function()
                --[[
                  line: 1164
                  upvalues:
                    contentIdList (copy, index: 1)
                ]]
                pcall(
                    function()
                        --[[
                          line: 1165
                          upvalues:
                            contentIdList (copy, index: 1)
                        ]]
                        game:GetService("ContentProvider"):PreloadAsync(contentIdList)
                    end
                )
            end
        )
    end
end

function v6.Kill(a557, a558)
    --[[
      name: Kill
      line: 1172
      upvalues:
        v544 (copy, index: 1)
        v545 (ref,  index: 2)
        playSound (copy, index: 3)
        workspace (copy, index: 4)
        players (copy, index: 5)
        v35 (copy, index: 6)
        modules (copy, index: 7)
        SkinFxKit (ref,  index: 8)
        replicatedStorage (copy, index: 9)
        worldStage (copy, index: 10)
        effects (copy, index: 11)
    ]]
    local position = a558.position

    if typeof(position) ~= "Vector3" then
        return
    end

    local victim
    local combatQualityLevel

    if typeof(a558.victim) ~= "Instance" then
        victim = nil
    else
        victim = a558.victim
    end

    local v562 = victim or string.format("%d,%d,%d", position.X // 1, position.Y // 1, position.Z // 1)
    local timestamp = os.clock()

    if v544[v562] and timestamp - v544[v562] < 0.75 then
        return
    end

    v545 += 1

    if 64 < v545 then
        v545 = 0
        table.clear(v544)
    end

    v544[v562] = timestamp

    if a558.own ~= true then
        if 0 < a557.nearVolume then
            local v564

            if a557.nearAt ~= "killer" then
                v564 = position
            else
                local v565
                local killer = a558.killer

                if typeof(killer) ~= "Instance" or not killer:IsA("Model") then
                    v565 = nil
                else
                    local v567 = killer:FindFirstChild("HumanoidRootPart") or killer.PrimaryPart
                    v565 = if v567 and v567:IsA("BasePart") then v567 else nil
                end

                v564 = v565 or position
            end

            playSound(a557.killerSound, v564, a557.nearVolume)
        end
    else
        playSound(a557.killerSound, nil, 1)
    end

    playSound(a557.victimSound, position, 1)
    local v569 = if const camera = workspace.CurrentCamera then (camera.CFrame.Position - position).Magnitude else 0
    local localPlayer = players.LocalPlayer
    local playerScripts = localPlayer and localPlayer:FindFirstChildOfClass("PlayerScripts")
    local combatQualityLevel2 = playerScripts and playerScripts:GetAttribute("CombatQualityLevel")

    if type(combatQualityLevel2) ~= "string" then
        combatQualityLevel = "High"
    else
        combatQualityLevel = combatQualityLevel2
    end

    local v573 = v35[combatQualityLevel] or v35.High

    if a558.own ~= true and v573.near < v569 then
        return
    elseif const module = modules[a557.victimFx] then
        local v575
        SkinFxKit = SkinFxKit or require(replicatedStorage:WaitForChild("Shared"):WaitForChild("SkinFxKit"))
        local success, result = pcall(require, module)

        if success then
            if type(result) ~= "table" then
                v575 = result
            else
                v575 = result.draw
            end
        else
            v575 = result
        end

        if success and type(v575) == "function" then
            local SkinFxKit2 = SkinFxKit
            local v579 = a558.own ~= true and 1 or math.clamp(v569 / 70, 1, 1.5)
            local success2, result2 = pcall(v575, SkinFxKit2, worldStage(v573, v579), position, victim)
            if not success2 then
                warn("[SkinFx] " .. a557.victimFx .. ": " .. tostring(result2))
            end

            return
        end
    end

    if const v582 = effects[a557.victimFx] then
        local v583 = a558.own ~= true and 1 or math.clamp(v569 / 70, 1, 1.5)
        v582(worldStage(v573, v583), position, victim)
    end
end

local function mannequin(parent, a586, cframe)
    --[[
      name: mannequin
      line: 1230
      upvalues:
        color3FromRGB (copy, index: 1)
    ]]
    local skinFxMannequin = Instance.new("Model")
    skinFxMannequin.Name = "SkinFxMannequin"
    local color3 = color3FromRGB(170, 134, 94)
    local color32 = color3FromRGB(138, 104, 72)
    local color33 = color3FromRGB(186, 150, 108)
    local v592 = {}

    local function add(name: string, vector3: Vector3, vector32: Vector3, color: Color3)
        --[[
          name: add
          line: 1235
          upvalues:
            a586 (copy, index: 1)
            cframe (copy, index: 2)
            skinFxMannequin (copy, index: 3)
            v592 (copy, index: 4)
        ]]
        local part = Instance.new("Part")
        part.Name = name
        part.Anchored = true
        part.CanCollide = false
        part.CanQuery = false
        part.CastShadow = false
        part.Material = Enum.Material.SmoothPlastic
        part.Size = vector3 * a586
        part.CFrame = cframe * CFrame.new(vector32 * a586)
        part.Color = color
        part.Parent = skinFxMannequin
        local v599 = {part, CFrame.new(vector32 * a586), color}
        table.insert(v592, v599)
    end

    add("Torso", Vector3.new(2, 2, 1), Vector3.new(0, 3, 0), color3)
    add("Head", Vector3.new(1.25, 1.25, 1.25), Vector3.new(0, 4.650000095367432, 0), color33)
    add("LeftArm", Vector3.new(0.8999999761581421, 2, 0.8999999761581421), Vector3.new(-1.5, 3, 0), color32)
    add("RightArm", Vector3.new(0.8999999761581421, 2, 0.8999999761581421), Vector3.new(1.5, 3, 0), color32)
    add("LeftLeg", Vector3.new(0.949999988079071, 2, 0.949999988079071), Vector3.new(-0.5, 1, 0), color32)
    add("RightLeg", Vector3.new(0.949999988079071, 2, 0.949999988079071), Vector3.new(0.5, 1, 0), color32)
    skinFxMannequin.Parent = parent

    return skinFxMannequin, v592
end

local function isA(a601, a602)
    --[[
      name: isA
      line: 1259
    ]]
    return typeof(a601) == "Instance" and a601:IsA(a602)
end

function v6.Preview(parent: Instance?, a604, a605)
    --[[
      name: Preview
      line: 1271
      upvalues:
        effects (copy, index: 1)
        color3FromRGB (copy, index: 2)
        mannequin (copy, index: 3)
        run (copy, index: 4)
        playSound (copy, index: 5)
    ]]
    if const v606 = effects[a604.victimFx] then
        local isGuiObject = typeof(parent) == "Instance" and parent:IsA("GuiObject")
        if isGuiObject then
            local v608
            local v609
            local cframe, y, v612
            local pause
            local v614
            local volume
            local zIndex = parent.ZIndex
            local camera = a605.camera
            local isA = typeof(camera) == "Instance" and camera:IsA("Camera")

            if isA then
                v608 = a605.camera
            else
                v608 = if parent:IsA("ViewportFrame") then parent.CurrentCamera else nil
            end

            local stage = a605.stage
            local isA2 = typeof(stage) == "Instance" and stage:IsA("Instance")
            local v621 = false

            if isA2 then
                if a605.stage:IsDescendantOf(parent) then
                    v609 = a605.stage
                else
                    v621 = true
                end
            else
                v621 = true
            end

            if v621 then
                if parent:IsA("ViewportFrame") then
                    v609 = parent:FindFirstChildOfClass("WorldModel") or parent
                else
                    v609 = nil
                end
            end

            local cFrame, model, v624, v625, vector3, cframeLookAt, isA3
            local v629
            local isA4
            local v631, v632, v633, v634 = false, false, false, false
            local v635 = {}
            local v636 = 1

            if parent:IsA("ViewportFrame") then
                if v608 then
                    if v609 then
                        cFrame = v608.CFrame
                        v629 = cFrame.Position + cFrame.LookVector * 10
                        model = a605.model
                        isA4 = false

                        if typeof(model) == "Instance" then
                            isA4 = model:IsA("Model")
                        end

                        v632 = true
                    else
                        v631 = true
                    end
                else
                    v631 = true
                end
            else
                v631 = true
            end

            if v631 then
                local skinFxPreview = Instance.new("ViewportFrame")
                skinFxPreview.Name = "SkinFxPreview"
                skinFxPreview.Size = UDim2.fromScale(1, 1)
                skinFxPreview.BackgroundTransparency = 1
                skinFxPreview.Ambient = color3FromRGB(150, 156, 172)
                skinFxPreview.LightColor = color3FromRGB(255, 246, 236)
                skinFxPreview.LightDirection = Vector3.new(-0.5, -0.8500000238418579, -0.4000000059604645)
                skinFxPreview.ZIndex = zIndex + 1
                v612 = Instance.new("WorldModel")
                v612.Parent = skinFxPreview
                v608 = Instance.new("Camera")
                v608.FieldOfView = 38
                v608.CFrame = CFrame.lookAt(Vector3.new(4.5, 5.599999904632568, 15.5), Vector3.new(0, 3.4000000953674316, 0))
                v608.Parent = skinFxPreview
                skinFxPreview.CurrentCamera = v608
                skinFxPreview.Parent = parent
                table.insert(v635, skinFxPreview)
                local floor = Instance.new("Part")
                floor.Name = "Floor"
                floor.Anchored = true
                floor.Shape = Enum.PartType.Cylinder
                floor.Material = Enum.Material.SmoothPlastic
                floor.Color = color3FromRGB(58, 62, 72)
                floor.Size = Vector3.new(0.20000000298023224, 16, 16)
                floor.CFrame = CFrame.new(0, -0.1, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
                floor.Parent = v612
                cframe = CFrame.lookAt(Vector3.new(0, 0, 0), Vector3.new(4.5, 0, 15.5))
                y = 0
            end

            if v632 then
                if isA4 then
                    v629 = model:GetBoundingBox().Position
                    v634 = true
                else
                    isA3 = false

                    if typeof(model) == "Instance" then
                        isA3 = model:IsA("BasePart")
                    end

                    v633 = true
                end
            end

            if v633 then
                if isA3 then
                    v629 = model.CFrame.Position
                end

                v634 = true
            end

            if v634 then
                local vector32
                v624 = (v629 - cFrame.Position):Dot(cFrame.LookVector)

                if v624 < 0.5 then
                    v624 = 10
                    v629 = cFrame.Position + cFrame.LookVector * v624
                end

                local v640 = v624 * 1.6
                local v641 = cFrame.Position + (v629 - cFrame.Position).Unit * ((v640 * (v629 - cFrame.Position).Magnitude) / v624)
                v636 = (2 * v640 * math.tan((math.rad(v608.FieldOfView / 2)))) * 0.74 / 9
                v625 = v641 - Vector3.new(0, v636 * 1.5, 0) - Vector3.new(0, v636 * 3, 0)
                vector3 = Vector3.new(cFrame.Position.X - v625.X, 0, cFrame.Position.Z - v625.Z)
                cframeLookAt = CFrame.lookAt

                if not (0.01 < vector3.Magnitude) then
                    vector32 = Vector3.new(0, 0, 1)
                else
                    vector32 = vector3
                end

                cframe = cframeLookAt(v625, v625 + vector32)
                y = v625.Y
                v612 = v609
            end

            local skinFxLayer = Instance.new("Frame")
            skinFxLayer.Name = "SkinFxLayer"
            skinFxLayer.Size = UDim2.fromScale(1, 1)
            skinFxLayer.BackgroundTransparency = 1
            skinFxLayer.ClipsDescendants = true
            skinFxLayer.ZIndex = zIndex + 2
            skinFxLayer.Parent = parent
            table.insert(v635, skinFxLayer)
            local model2, v644 = mannequin(v612, v636, cframe)
            table.insert(v635, model2)
            local v645 = {viewport = true, scale = 1, highlights = false, alive = true, parent = v612, size = v636, overlay = skinFxLayer, camera = v608, owned = {}, ground = y, body = v636}
            local values = table.clone(v645)
            values.owned = nil

            if type(a605.pause) ~= "number" then
                pause = 1.1
            else
                pause = a605.pause
            end

            local v647 = a604.length + pause
            local timestamp = os.clock()
            local flooredValue = -1

            local function clear()
                --[[
                  name: clear
                  line: 1378
                  upvalues:
                    v645 (copy, index: 1)
                ]]
                local v651 = v645.owned or {}

                for _, v653 in v651 do
                    v653:Destroy()
                end

                v645.owned = {}
            end

            if a605.sound ~= false then
                v614 = true
            else
                v614 = false
            end

            if type(a605.volume) ~= "number" then
                volume = 0.5
            else
                volume = a605.volume
            end

            local cframe2 = CFrame.new(0, v636 * 3, 0)
            local position = (cframe * cframe2).Position

            run(
                values,
                function()
                    --[[
                      line: 1388
                      upvalues:
                        timestamp (ref,  index: 1)
                        v647 (copy, index: 2)
                        flooredValue (ref,  index: 3)
                        clear (copy, index: 4)
                        v644 (copy, index: 5)
                        v614 (ref,  index: 6)
                        playSound (copy, index: 7)
                        a604 (copy, index: 8)
                        volume (copy, index: 9)
                        v606 (copy, index: 10)
                        v645 (copy, index: 11)
                        position (copy, index: 12)
                        model2 (copy, index: 13)
                        cframe (ref,  index: 14)
                    ]]
                    local transparency
                    local elapsedTime = os.clock() - timestamp
                    local flooredValue2 = math.floor(elapsedTime / v647)
                    local v659 = elapsedTime - flooredValue2 * v647

                    if flooredValue2 ~= flooredValue then
                        flooredValue = flooredValue2
                        clear()

                        for _, v661 in v644 do
                            v661[1].Color = v661[3]
                        end

                        if v614 then
                            v614 = false
                            playSound(a604.killerSound, nil, volume)
                        end

                        v606(v645, position, model2)
                    end

                    local rotationX = 0

                    if a604.body ~= "shatter" then
                        rotationX = (function(...) return (...) ^ 2 end)((math.clamp((v659 - 0.06) / 0.45, 0, 1))) * 1.4311699866353502
                        transparency = math.clamp((v659 - 0.45) / 0.4, 0, 1)
                    else
                        transparency = not ((a604.shatterAt or 0.5) <= v659) and 0 or 1
                    end

                    local v663 = v647 - v659

                    if v663 < 0.3 then
                        rotationX = 0
                        transparency = v663 / 0.3
                    end

                    local v664 = cframe * CFrame.Angles(rotationX, 0, 0)

                    for _, v666 in v644 do
                        local v667 = v666[1]
                        v667.CFrame = v664 * v666[2]
                        v667.Transparency = transparency
                    end

                    return true
                end
            )

            local function stop()
                --[[
                  name: stop
                  line: 1427
                  upvalues:
                    v645 (copy, index: 1)
                    values (copy, index: 2)
                    clear (copy, index: 3)
                    v635 (copy, index: 4)
                ]]
                if not v645.alive then
                    return
                end

                v645.alive = false
                values.alive = false
                clear()

                for _, instance in v635 do
                    instance:Destroy()
                end
            end

            local v671 = {
                Root = skinFxLayer,
                Restart = (function()
                    --[[
                      name: Restart
                      line: 1440
                      upvalues:
                        timestamp (ref, index: 1)
                        flooredValue (ref, index: 2)
                    ]]
                    timestamp = os.clock()
                    flooredValue = -1
                end),
                Stop = (function()
                    --[[
                      line: 1445
                      upvalues:
                        v645 (copy, index: 1)
                        values (copy, index: 2)
                        clear (copy, index: 3)
                        v635 (copy, index: 4)
                    ]]
                    if not v645.alive then
                        return
                    end

                    v645.alive = false
                    values.alive = false
                    clear()

                    for _, instance in v635 do
                        instance:Destroy()
                    end
                end)
            }
            v671.Destroy = v671.Stop

            v671.PlaySound = function(a674, a675)
                --[[
                  line: 1450
                  upvalues:
                    volume (copy, index: 1)
                    playSound (copy, index: 2)
                    a604 (copy, index: 3)
                ]]
                local v676

                if type(a674) ~= "number" then
                    if type(a675) ~= "number" then
                        v676 = volume
                    else
                        v676 = a675
                    end
                else
                    v676 = a674
                end

                playSound(a604.killerSound, nil, v676)
            end

            setmetatable(
                v671,
                {
                    __call = (function()
                        --[[
                          name: __call
                          line: 1455
                          upvalues:
                            v645 (copy, index: 1)
                            values (copy, index: 2)
                            clear (copy, index: 3)
                            v635 (copy, index: 4)
                        ]]
                        if not v645.alive then
                            return
                        end

                        v645.alive = false
                        values.alive = false
                        clear()

                        for _, instance in v635 do
                            instance:Destroy()
                        end
                    end)
                }
            )

            pcall(
                function()
                    --[[
                      line: 1459
                      upvalues:
                        parent (copy, index: 1)
                        stop (copy, index: 2)
                        skinFxLayer (copy, index: 3)
                        v645 (copy, index: 4)
                        values (copy, index: 5)
                        clear (copy, index: 6)
                        v635 (copy, index: 7)
                    ]]
                    parent.Destroying:Once(stop)

                    skinFxLayer.AncestryChanged:Connect(
                        function()
                            --[[
                              line: 1461
                              upvalues:
                                skinFxLayer (copy, index: 1)
                                v645 (copy, index: 2)
                                values (copy, index: 3)
                                clear (copy, index: 4)
                                v635 (copy, index: 5)
                            ]]
                            if not skinFxLayer:IsDescendantOf(game) then
                                if not v645.alive then
                                    return
                                end

                                v645.alive = false
                                values.alive = false
                                clear()

                                for _, instance in v635 do
                                    instance:Destroy()
                                end
                            end
                        end
                    )
                end
            )

            return v671
        end
    end

    return nil
end

return v6