local debris = game:GetService("Debris")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local color3FromRGB = Color3.fromRGB
local textures = {
    goat = "rbxassetid://110319079165627",
    goatBurning = "rbxassetid://124789243860185",
    goatEmbers = "rbxassetid://97923230834109",
    flames = "rbxassetid://79766829826661",
    straw = "rbxassetid://86938301364947",
    sheaf = "rbxassetid://74840867013596",
    bow = "rbxassetid://139172348736927",
    ribbon = "rbxassetid://122879335757089",
    ember = "rbxassetid://76540356410120",
    spark = "rbxassetid://115579620500137",
    flash = "rbxassetid://97063163998791",
    ground = "rbxassetid://96081094138287",
    smoke = "rbxassetid://85762817320034"
}
local color3 = color3FromRGB(232, 186, 96)
local color32 = color3FromRGB(244, 150, 60)
local color33 = color3FromRGB(196, 40, 46)
local color34 = color3FromRGB(246, 150, 52)
local color35 = color3FromRGB(104, 90, 82)
local color36 = color3FromRGB(255, 242, 226)

local function goatPos(a13, a14, a15)
    --[[
      name: goatPos
      line: 47
    ]]
    return a14 + Vector3.new(0, (a13 * 2) / 1.1 * (1 - math.exp(a15 * -1.1)), 0)
end

local function corkscrew(a17, a18, a19, a20, a21, texture)
    --[[
      name: corkscrew
      line: 53
      upvalues:
        color3 (copy, index: 1)
        color3FromRGB (copy, index: 2)
        workspace (copy, index: 3)
        runService (copy, index: 4)
        debris (copy, index: 5)
    ]]
    local size = a18.size
    local v24 = a19.Y + 0.3 * size
    local v25 = a20.Y + 3.4 * size

    local function place(a27: number)
        --[[
          name: place
          line: 58
          upvalues:
            a21 (copy, index: 1)
            size (copy, index: 2)
            a20 (copy, index: 3)
            v24 (copy, index: 4)
            v25 (copy, index: 5)
        ]]
        local clampedValue = math.clamp(a27 / 0.6, 0, 1)
        local v29 = a21 + 9.42477796076938 * clampedValue
        local v30 = (1.9 - (clampedValue * 0.8)) * size
        local vector3 = Vector3.new(a20.X + (math.cos(v29) * v30), v24 + ((v25 - v24) * (clampedValue ^ 0.8)), a20.Z + (math.sin(v29) * v30))
        local vector32 = Vector3.new((-math.sin(v29) * v30) * 15.707963267948966, (v25 - v24) / 0.6, (math.cos(v29) * v30) * 15.707963267948966)

        return CFrame.lookAt(vector3, vector3 + vector32)
    end

    local skinFxEmitter = Instance.new("Part")
    skinFxEmitter.Name = "SkinFxEmitter"
    skinFxEmitter.Anchored = true
    skinFxEmitter.CanCollide = false
    skinFxEmitter.CanQuery = false
    skinFxEmitter.CanTouch = false
    skinFxEmitter.CastShadow = false
    skinFxEmitter.Transparency = 1
    skinFxEmitter.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
    skinFxEmitter.CFrame = place(0)

    local particleEmitter = Instance.new("ParticleEmitter")
    particleEmitter.Texture = texture
    particleEmitter.LightInfluence = 0
    particleEmitter.LightEmission = 0.15
    particleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
    particleEmitter.EmissionDirection = Enum.NormalId.Front
    particleEmitter.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3), ColorSequenceKeypoint.new(0.35, color3FromRGB(238, 150, 60)), ColorSequenceKeypoint.new(0.7, color3FromRGB(206, 74, 34)), ColorSequenceKeypoint.new(1, color3FromRGB(120, 40, 24))})
    particleEmitter.Size = a17.nseq({0, 0.95 * size, 0.15, 0.6, 0.85 * size, 0.1, 1, 0.35 * size, 0})
    particleEmitter.Transparency = a17.nseq({0, 0, 0, 0.6, 0.05, 0, 1, 1, 0})
    particleEmitter.Lifetime = NumberRange.new(0.7, 1)
    particleEmitter.Speed = NumberRange.new(3 * size, 5 * size)
    particleEmitter.SpreadAngle = Vector2.new(18, 18)
    particleEmitter.Drag = 2.2
    particleEmitter.Acceleration = Vector3.new(0, 4 * size, 0)
    particleEmitter.Rate = math.max(tonumber(a18.scale) or 1, 0.4) * 40
    particleEmitter.Parent = skinFxEmitter
    skinFxEmitter.Parent = a18.parent or workspace:FindFirstChild("FX") or workspace
    local timestamp = os.clock()
    local heartbeatConnection = nil

    heartbeatConnection = runService.Heartbeat:Connect(
        function()
            --[[
              line: 101
              upvalues:
                timestamp (copy, index: 1)
                skinFxEmitter (copy, index: 2)
                particleEmitter (copy, index: 3)
                heartbeatConnection (ref,  index: 4)
                place (copy, index: 5)
            ]]
            local elapsedTime = os.clock() - timestamp

            if not (0.6 <= elapsedTime) and skinFxEmitter.Parent ~= nil then
                skinFxEmitter.CFrame = place(elapsedTime)
                return
            end

            particleEmitter.Enabled = false
            heartbeatConnection:Disconnect()
        end
    )

    debris:AddItem(skinFxEmitter, 2.1)
end

return {
    draw = (function(a38, a39, a40, a41)
        --[[
          name: draw
          line: 113
          upvalues:
            textures (copy, index: 1)
            color32 (copy, index: 2)
            color36 (copy, index: 3)
            color3FromRGB (copy, index: 4)
            corkscrew (copy, index: 5)
            color33 (copy, index: 6)
            color3 (copy, index: 7)
            color34 (copy, index: 8)
            color35 (copy, index: 9)
        ]]
        local emitter = a38.emitter
        local nseq = a38.nseq
        local cseq = a38.cseq
        local size = a39.size
        local v46 = a40 + Vector3.new(0, 0.9 * size, 0)
        local v47 = a38.ground(a39, a40, a41)
        local cframe = CFrame.new(v47 + Vector3.new(0, 0.11999999731779099, 0))
        local v49 = a38.camPos()
        emitter(a39, CFrame.new(v46), 1, {LightEmission = 0.3, ZOffset = 1, Texture = textures.flash, Color = cseq(color32), Size = nseq({0, 2 * size, 0, 0.18, 7 * size, 0, 1, 8 * size, 0}), Transparency = nseq({0, 0.3, 0, 0.3, 0.6, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.38), Speed = NumberRange.new(0), Rotation = NumberRange.new(0, 360)})
        emitter(a39, cframe, 1, {LightEmission = 0.1, Texture = textures.ground, Color = cseq(color36), Orientation = Enum.ParticleOrientation.VelocityPerpendicular, EmissionDirection = Enum.NormalId.Top, Size = nseq({0, 1.5 * size, 0, 0.12, 5.8 * size, 0, 1, 6.5 * size, 0}), Transparency = nseq({0, 1, 0, 0.08, 0.1, 0, 0.65, 0.3, 0, 1, 1, 0}), Rotation = NumberRange.new(0, 360), Lifetime = NumberRange.new(1.9), Speed = NumberRange.new(0.01)})
        emitter(a39, CFrame.new(v46), 10, {LightEmission = 0.35, Drag = 2.5, Acceleration = Vector3.new(0, -8, 0), Texture = textures.spark, Color = cseq(color3FromRGB(250, 186, 84), color32), Orientation = Enum.ParticleOrientation.VelocityParallel, Size = nseq({0, 0.7 * size, 0.2, 1, 0.2 * size, 0}), Lifetime = NumberRange.new(0.4, 0.7), Speed = NumberRange.new(12 * size, 22 * size), EmissionDirection = Enum.NormalId.Top, SpreadAngle = Vector2.new(85, 85)})
        emitter(
            a39,
            CFrame.new(v47 + Vector3.new(0, 1.1 * size, 0)),
            0,
            {
                Rate = 20,
                stream = 0.75,
                LightEmission = 0.25,
                ZOffset = 0.5,
                box = Vector3.new(2.4 * size, 2.2 * size, 2.4 * size),
                Texture = textures.flames,
                FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
                Color = cseq(color36, color3FromRGB(236, 196, 176)),
                Size = nseq({0, 1.3 * size, 0.3, 1, 2.3 * size, 0.4}),
                Transparency = nseq({0, 0.15, 0, 0.7, 0.2, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.45, 0.7),
                Speed = NumberRange.new(2.5 * size, 5 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(12, 12),
                Acceleration = Vector3.new(0, 6 * size, 0),
                Rotation = NumberRange.new(-10, 10)
            }
        )
        local v50 = a38.rnd(0, math.tau)
        corkscrew(a38, a39, v47, a40, v50, textures.straw)
        corkscrew(a38, a39, v47, a40, v50 + math.pi, textures.sheaf)
        emitter(
            a39,
            CFrame.new(v46),
            4,
            {LightEmission = 0.1, Drag = 2.4, Acceleration = Vector3.new(0, -12, 0), Texture = textures.bow, Color = cseq(color33), Size = nseq({0, 0.4 * size, 0, 0.12, 0.75 * size, 0, 1, 0.65 * size, 0}), Transparency = nseq({0, 0, 0, 0.8, 0, 0, 1, 1, 0}), Lifetime = NumberRange.new(1.4, 1.7), Speed = NumberRange.new(9 * size, 14 * size), EmissionDirection = Enum.NormalId.Top, SpreadAngle = Vector2.new(70, 70), Rotation = NumberRange.new(-30, 30), RotSpeed = NumberRange.new(-140, 140)},
            0.04
        )
        emitter(
            a39,
            CFrame.new(v46),
            5,
            {
                FlipbookStartRandom = true,
                LightEmission = 0.1,
                Drag = 2.6,
                Acceleration = Vector3.new(0, -10, 0),
                Texture = textures.ribbon,
                FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.PingPong,
                FlipbookFramerate = NumberRange.new(8, 12),
                Color = cseq(color33),
                Size = nseq({0, 0.45 * size, 0, 0.12, 0.95 * size, 0, 1, 0.85 * size, 0}),
                Transparency = nseq({0, 0, 0, 0.8, 0, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(1.4, 1.8),
                Speed = NumberRange.new(8 * size, 15 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(80, 80),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-90, 90)
            },
            0.04
        )
        emitter(
            a39,
            CFrame.new(v46),
            5,
            {
                LightEmission = 0.1,
                Drag = 1.5,
                Acceleration = Vector3.new(0, -24, 0),
                Texture = textures.sheaf,
                Color = cseq(color3, color3FromRGB(214, 110, 44)),
                Size = nseq({0, 0.9 * size, 0, 1, 0.7 * size, 0}),
                Transparency = nseq({0, 0, 0, 0.75, 0.05, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(1, 1.4),
                Speed = NumberRange.new(10 * size, 16 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(80, 80),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-260, 260)
            },
            0.04
        )
        emitter(
            a39,
            CFrame.new(v47 + Vector3.new(0, 0.5 * size, 0)),
            0,
            {
                Rate = 16,
                stream = 1,
                LightEmission = 0.35,
                Drag = 1,
                box = Vector3.new(2.6 * size, 0.6 * size, 2.6 * size),
                Texture = textures.ember,
                Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(250, 190, 86)), ColorSequenceKeypoint.new(0.5, color34), ColorSequenceKeypoint.new(1, color3FromRGB(200, 60, 30))}),
                Size = nseq({0, 0.32 * size, 0.1, 1, 0.05 * size, 0}),
                Lifetime = NumberRange.new(0.9, 1.4),
                Speed = NumberRange.new(3 * size, 7 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(25, 25),
                Acceleration = Vector3.new(0, 4 * size, 0)
            }
        )
        emitter(
            a39,
            CFrame.new(a40 + Vector3.new(0, 1.6 * size, 0)),
            4,
            {
                LightEmission = 0,
                Acceleration = Vector3.new(0, 1.5, 0),
                Texture = textures.smoke,
                FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
                Color = cseq(color35),
                Size = nseq({0, 2.4 * size, 0.4, 1, 5.5 * size, 0.8}),
                Transparency = nseq({0, 1, 0, 0.2, 0.45, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(1.3, 1.7),
                Speed = NumberRange.new(2 * size, 4 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(30, 30),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-20, 20)
            },
            0.25
        )
        local v51 = a40 + Vector3.new(0, 1.7 * size, 0)
        local v52 = nseq({0, 3.4 * size, 0, 0.12, 4.6 * size, 0, 0.6, 4.9 * size, 0, 1, 5.2 * size, 0})

        local function goat(texture, transparency, lightEmission: number, zOffset: number, a58)
            --[[
              name: goat
              line: 217
              upvalues:
                emitter (copy, index: 1)
                a39 (copy, index: 2)
                v51 (copy, index: 3)
                cseq (copy, index: 4)
                color36 (copy, index: 5)
                v52 (copy, index: 6)
                size (copy, index: 7)
            ]]
            local size2
            local cframe = CFrame.new(v51)
            local v61 = {Drag = 1.1, Texture = texture, Color = cseq(color36), LightEmission = lightEmission, ZOffset = zOffset}

            if a58 then
                size2 = a58
            else
                size2 = v52
            end

            v61.Size = size2
            v61.Transparency = transparency
            v61.Lifetime = NumberRange.new(1.6)
            v61.Speed = NumberRange.new(2 * size)
            v61.EmissionDirection = Enum.NormalId.Top
            v61.SpreadAngle = Vector2.new(0, 0)
            emitter(a39, cframe, 1, v61, 0.12)
        end

        goat(textures.goat, nseq({0, 1, 0, 0.1, 0.08, 0, 0.4, 0.08, 0, 0.5, 1, 0, 1, 1, 0}), 0.15, 3)
        goat(textures.goatBurning, nseq({0, 1, 0, 0.3, 1, 0, 0.4, 0, 0, 0.6, 0, 0, 0.7, 1, 0, 1, 1, 0}), 0.22, 3.1)
        goat(textures.goatEmbers, nseq({0, 1, 0, 0.55, 1, 0, 0.66, 0.05, 0, 0.85, 0.45, 0, 1, 1, 0}), 0.3, 3.2, nseq({0, 3.4 * size, 0, 0.12, 4.6 * size, 0, 0.6, 4.9 * size, 0, 1, 5.7 * size, 0}))
        local v62 = v51 + Vector3.new(0, ((size * 2) / 1.1) * 0.6521555910829127, 0)
        emitter(
            a39,
            CFrame.lookAt(v62, (Vector3.new(v49.X, v62.Y, v49.Z))),
            14,
            {
                LightEmission = 0.35,
                ZOffset = 3.3,
                Drag = 1.5,
                box = Vector3.new(4.6 * size, 3.6 * size, 0.4 * size),
                Texture = textures.ember,
                Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(250, 190, 86)), ColorSequenceKeypoint.new(0.6, color34), ColorSequenceKeypoint.new(1, color3FromRGB(196, 56, 28))}),
                Size = nseq({0, 0.3 * size, 0.1, 1, 0.05 * size, 0}),
                Lifetime = NumberRange.new(0.6, 1),
                Speed = NumberRange.new(1 * size, 4 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(40, 40),
                Acceleration = Vector3.new(0, 3 * size, 0)
            },
            1.08
        )
    end),
    textures = textures
}