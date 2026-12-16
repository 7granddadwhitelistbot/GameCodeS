local debris = game:GetService("Debris")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local color3FromRGB = Color3.fromRGB
local textures = {
    ground = "rbxassetid://106806020104659",
    seams = "rbxassetid://70553736362686",
    ring = "rbxassetid://83563309803563",
    flame = "rbxassetid://102018981972136",
    core = "rbxassetid://120274625315352",
    sheath = "rbxassetid://128082482675150",
    blob = "rbxassetid://70485046002926",
    drop = "rbxassetid://71343264285345",
    ember = "rbxassetid://101384714146897",
    smoke = "rbxassetid://96449652231783",
    glow = "rbxassetid://98002066764322",
    rock = {"rbxassetid://93781501940423", "rbxassetid://82587557076176"}
}
local color3 = color3FromRGB(250, 160, 72)
local color32 = color3FromRGB(240, 115, 48)
local color33 = color3FromRGB(205, 62, 32)
local color34 = color3FromRGB(150, 42, 26)
local color35 = color3FromRGB(84, 66, 62)
local color36 = color3FromRGB(66, 58, 56)
local color37 = color3FromRGB(48, 44, 44)

local function cs(a14)
    --[[
      name: cs
      line: 43
    ]]
    local v15 = {}

    for _, v17 in a14 do
        table.insert(v15, ColorSequenceKeypoint.new(v17[1], v17[2]))
    end

    return ColorSequence.new(v15)
end

local color = cs({{0, color3}, {0.25, color32}, {0.6, color3FromRGB(130, 44, 30)}, {1, color36}})
local color2 = cs({{0, color3}, {0.45, color32}, {1, color33}})

local function clamp01(a21: number)
    --[[
      name: clamp01
      line: 55
    ]]
    return (math.clamp(a21, 0, 1))
end

local function outBack(a23)
    --[[
      name: outBack
      line: 58
    ]]
    return (((a23 - 1) ^ 3) * 2.4) + 1 + (((a23 - 1) ^ 2) * 1.4)
end

local function pillar(a25, a26, a27, size, a29: number)
    --[[
      name: pillar
      line: 66
      upvalues:
        textures (copy, index: 1)
        cs (copy, index: 2)
        color3FromRGB (copy, index: 3)
        color3 (copy, index: 4)
        workspace (copy, index: 5)
        debris (copy, index: 6)
        runService (copy, index: 7)
    ]]
    local skinFxPillar = Instance.new("Part")
    skinFxPillar.Name = "SkinFxPillar"
    skinFxPillar.Anchored = true
    skinFxPillar.CanCollide = false
    skinFxPillar.CanQuery = false
    skinFxPillar.CanTouch = false
    skinFxPillar.CastShadow = false
    skinFxPillar.Transparency = 1
    skinFxPillar.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
    skinFxPillar.CFrame = CFrame.new(a27)

    local attachment0 = Instance.new("Attachment")
    attachment0.Position = Vector3.new(0, -0.6000000238418579, 0)
    attachment0.Parent = skinFxPillar

    local attachment1 = Instance.new("Attachment")
    attachment1.Position = Vector3.new(0, 0.10000000149011612, 0)
    attachment1.Parent = skinFxPillar

    local function beam(texture: string, textureLength: number, a36, color: ColorSequence, lightEmission: number, zOffset: number)
        --[[
          name: beam
          line: 83
          upvalues:
            attachment0 (copy, index: 1)
            attachment1 (copy, index: 2)
            skinFxPillar (copy, index: 3)
        ]]
        local beam = Instance.new("Beam")
        beam.Attachment0 = attachment0
        beam.Attachment1 = attachment1
        beam.Texture = texture
        beam.TextureMode = Enum.TextureMode.Wrap
        beam.TextureLength = textureLength
        beam.TextureSpeed = a36 * 1
        beam.Color = color
        beam.LightEmission = lightEmission
        beam.LightInfluence = 0
        beam.Brightness = 1
        beam.FaceCamera = true
        beam.Segments = 1
        beam.ZOffset = zOffset
        beam.Width0 = 0
        beam.Width1 = 0
        beam.Parent = skinFxPillar
        return beam
    end

    local sheath = textures.sheath
    local textureLength = size * 7
    local color = cs({{0, color3FromRGB(225, 86, 38)}, {1, color3FromRGB(172, 46, 28)}})
    local beam2 = Instance.new("Beam")
    beam2.Attachment0 = attachment0
    beam2.Attachment1 = attachment1
    beam2.Texture = sheath
    beam2.TextureMode = Enum.TextureMode.Wrap
    beam2.TextureLength = textureLength
    beam2.TextureSpeed = 1.1
    beam2.Color = color
    beam2.LightEmission = 0.15
    beam2.LightInfluence = 0
    beam2.Brightness = 1
    beam2.FaceCamera = true
    beam2.Segments = 1
    beam2.ZOffset = 0
    beam2.Width0 = 0
    beam2.Width1 = 0
    beam2.Parent = skinFxPillar
    local core = textures.core
    local textureLength2 = size * 5
    local color2 = cs({{0, color3}, {1, color3FromRGB(236, 108, 46)}})
    local beam3 = Instance.new("Beam")
    beam3.Attachment0 = attachment0
    beam3.Attachment1 = attachment1
    beam3.Texture = core
    beam3.TextureMode = Enum.TextureMode.Wrap
    beam3.TextureLength = textureLength2
    beam3.TextureSpeed = 1.7
    beam3.Color = color2
    beam3.LightEmission = 0.25
    beam3.LightInfluence = 0
    beam3.Brightness = 1
    beam3.FaceCamera = true
    beam3.Segments = 1
    beam3.ZOffset = 0.4
    beam3.Width0 = 0
    beam3.Width1 = 0
    beam3.Parent = skinFxPillar
    skinFxPillar.Parent = a26.parent or workspace:FindFirstChild("FX") or workspace
    debris:AddItem(skinFxPillar, (a29 + 1) + 0.5)
    local v49 = size * 10

    local function along(a51, a52: number)
        --[[
          name: along
          line: 109
        ]]
        local function v(a54)
            --[[
              name: v
              line: 110
              upvalues:
                a51 (copy, index: 1)
            ]]
            return a54 + ((1 - a54) * a51)
        end

        return NumberSequence.new({NumberSequenceKeypoint.new(0, (a51 * 1) + 0), NumberSequenceKeypoint.new(a52, (a51 * 0.95) + 0.05), NumberSequenceKeypoint.new(0.9, (a51 * 0.44999999999999996) + 0.55), NumberSequenceKeypoint.new(1, 1)})
    end

    a25.after(
        a29,
        function()
            --[[
              line: 120
              upvalues:
                skinFxPillar (copy, index: 1)
                runService (copy, index: 2)
                v49 (copy, index: 3)
                size (copy, index: 4)
                attachment1 (copy, index: 5)
                attachment0 (copy, index: 6)
                beam3 (copy, index: 7)
                beam2 (copy, index: 8)
                along (copy, index: 9)
            ]]
            if not skinFxPillar.Parent then
                return
            end

            local timestamp = os.clock()
            local heartbeatConnection = nil

            heartbeatConnection = runService.Heartbeat:Connect(
                function()
                    --[[
                      line: 126
                      upvalues:
                        timestamp (copy, index: 1)
                        skinFxPillar (copy, index: 2)
                        heartbeatConnection (ref,  index: 3)
                        v49 (copy, index: 4)
                        size (copy, index: 5)
                        attachment1 (copy, index: 6)
                        attachment0 (copy, index: 7)
                        beam3 (copy, index: 8)
                        beam2 (copy, index: 9)
                        along (copy, index: 10)
                    ]]
                    local elapsedTime = os.clock() - timestamp

                    if not (1 <= elapsedTime) and skinFxPillar.Parent then
                        local clampedValue = math.clamp(elapsedTime / 0.16, 0, 1)
                        local v59 = (((function(...) return (...) ^ 3 end)(((clampedValue - 1)))) * 2.4) + 1 + ((function(...) return (...) ^ 2 end)(((clampedValue - 1)))) * 1.4
                        local clampedValue2 = math.clamp((elapsedTime - 0.62) / 0.38, 0, 1)
                        local v61 = clampedValue2 * clampedValue2
                        local v62 = v49 * v59 + (size * 2.5) * v61
                        local y = math.min(((v49 * 0.9) * v61) + -0.6, v62 - 0.2)
                        attachment1.Position = Vector3.new(0, math.max(v62, 0.1), 0)
                        attachment0.Position = Vector3.new(0, y, 0)
                        local clampedValue3 = math.clamp(elapsedTime / 0.12, 0, 1)
                        local v65 = math.max(((((((function(...) return (...) ^ 3 end)(((clampedValue3 - 1)))) * 2.4) + 1) + (((function(...) return (...) ^ 2 end)(((clampedValue3 - 1)))) * 1.4)) * ((math.sin(elapsedTime * 38) * 0.07) + 1 + (math.sin((elapsedTime * 23) + 1) * 0.04))) * (1 - (v61 * 0.85)), 0)
                        beam3.Width0 = (size * 1.8) * v65
                        beam3.Width1 = (size * 1.2) * v65
                        beam2.Width0 = (size * 4.2) * v65
                        beam2.Width1 = (size * 1.6) * v65
                        local clampedValue4 = math.clamp((elapsedTime - 0.75) / 0.25, 0, 1)
                        beam3.Transparency = along(clampedValue4, 0.7)
                        beam2.Transparency = along(math.max(clampedValue4, 0.08), 0.6)

                        return
                    end

                    if heartbeatConnection then
                        heartbeatConnection:Disconnect()
                    end

                    if skinFxPillar.Parent then
                        skinFxPillar:Destroy()
                    end
                end
            )
        end
    )
end

return {
    draw = (function(a67, a68, a69, a70)
        --[[
          name: draw
          line: 158
          upvalues:
            textures (copy, index: 1)
            color32 (copy, index: 2)
            color35 (copy, index: 3)
            cs (copy, index: 4)
            color3 (copy, index: 5)
            color33 (copy, index: 6)
            color3FromRGB (copy, index: 7)
            color37 (copy, index: 8)
            pillar (copy, index: 9)
            color2 (copy, index: 10)
            color (copy, index: 11)
            color34 (copy, index: 12)
        ]]
        local emitter = a67.emitter
        local nseq = a67.nseq
        local cseq = a67.cseq
        local size = a68.size
        local v75 = a67.ground(a68, a69, a70)
        local top = Enum.NormalId.Top
        emitter(a68, CFrame.new(v75 + Vector3.new(0, 0.8 * size, 0)), 1, {LightEmission = 0.3, ZOffset = -0.5, Texture = textures.glow, Color = cseq(color32), Size = nseq({0, 2 * size, 0, 0.2, 7 * size, 0, 1, 8 * size, 0}), Transparency = nseq({0, 0.3, 0, 0.3, 0.5, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.55), Speed = NumberRange.new(0)})
        local v77 = a67.rnd(0, 360)
        local size2 = nseq({0, 1.8 * size, 0, 0.08, 6.5 * size, 0, 1, 6.8 * size, 0})
        a67.flat(a68, CFrame.new(v75 + Vector3.new(0, 0.05999999865889549, 0)), {LightEmission = 0, Texture = textures.ground, Color = cseq(color35), Size = size2, Transparency = nseq({0, 0, 0, 0.6, 0.05, 0, 1, 1, 0}), Rotation = NumberRange.new(v77), Lifetime = NumberRange.new(1.6)})
        a67.flat(a68, CFrame.new(v75 + Vector3.new(0, 0.10000000149011612, 0)), {LightEmission = 0.25, ZOffset = 0.05, Texture = textures.seams, Color = cs({{0, color3}, {0.25, color32}, {0.55, color33}, {0.8, color3FromRGB(110, 34, 24)}, {1, color3FromRGB(60, 30, 26)}}), Size = size2, Transparency = nseq({0, 0, 0, 0.55, 0.15, 0, 1, 1, 0}), Rotation = NumberRange.new(v77), Lifetime = NumberRange.new(1.6)})

        for _, texture in textures.rock do
            emitter(
                a68,
                CFrame.new(v75 + Vector3.new(0, 0.4 * size, 0)),
                4,
                {
                    LightEmission = 0.05,
                    Drag = 0.2,
                    box = Vector3.new(2.5 * size, 0.3, 2.5 * size),
                    Texture = texture,
                    Color = cseq(color3FromRGB(150, 70, 42), color37),
                    Size = nseq({0, 0.55 * size, 0.2, 0.85, 0.5 * size, 0.1, 1, 0.2 * size, 0}),
                    Transparency = nseq({0, 0, 0, 0.8, 0, 0, 1, 1, 0}),
                    Lifetime = NumberRange.new(0.6, 0.9),
                    Speed = NumberRange.new(13 * size, 21 * size),
                    EmissionDirection = top,
                    SpreadAngle = Vector2.new(55, 55),
                    Acceleration = Vector3.new(0, -65 * size, 0),
                    Rotation = NumberRange.new(0, 360),
                    RotSpeed = NumberRange.new(-320, 320)
                },
                0.03
            )
        end

        pillar(a67, a68, v75, size, 0.05)
        local v81 = {0, color3}
        local v82 = {0.5, color32}
        a67.flat(a68, CFrame.new(v75 + Vector3.new(0, 0.1599999964237213, 0)), {LightEmission = 0.25, ZOffset = 0.1, Texture = textures.ring, Color = cs({v81, v82, {1, color33}}), Size = nseq({0, 1.2 * size, 0, 0.15, 6 * size, 0, 0.3, 8.5 * size, 0, 0.6, 10.5 * size, 0, 1, 11 * size, 0}), Transparency = nseq({0, 0.05, 0, 0.4, 0.25, 0, 1, 1, 0}), Rotation = NumberRange.new(0, 360), Lifetime = NumberRange.new(0.6)}, 0.05)
        emitter(
            a68,
            CFrame.new(v75 + Vector3.new(0, 0.8 * size, 0)),
            0,
            {
                Rate = 30,
                stream = 0.5,
                LightEmission = 0.25,
                ZOffset = 0.6,
                Drag = 1.2,
                box = Vector3.new(1.4 * size, 0.4, 1.4 * size),
                Texture = textures.flame,
                FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
                Color = color2,
                Size = nseq({0, 1.6 * size, 0.3, 0.4, 3 * size, 0.4, 1, 1.6 * size, 0.2}),
                Squash = nseq({0, 0.6, 0, 1, 0.2, 0}),
                Transparency = nseq({0, 0.1, 0, 0.7, 0.2, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.5, 0.75),
                Speed = NumberRange.new(12 * size, 20 * size),
                EmissionDirection = top,
                SpreadAngle = Vector2.new(8, 8),
                Rotation = NumberRange.new(-12, 12)
            },
            0.05
        )
        local v83 = {0, color32}
        emitter(
            a68,
            CFrame.new(v75 + Vector3.new(0, 0.6 * size, 0)),
            0,
            {
                Rate = 18,
                stream = 0.55,
                LightEmission = 0.2,
                ZOffset = 0.4,
                box = Vector3.new(2.8 * size, 0.2, 2.8 * size),
                Texture = textures.flame,
                FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
                Color = cs({v83, {1, color3FromRGB(170, 45, 28)}}),
                Size = nseq({0, 1.4 * size, 0.3, 0.3, 2.8 * size, 0.4, 1, 1.2 * size, 0.2}),
                Transparency = nseq({0, 0.1, 0, 0.7, 0.25, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.45, 0.7),
                Speed = NumberRange.new(3 * size, 7 * size),
                EmissionDirection = top,
                SpreadAngle = Vector2.new(25, 25),
                Rotation = NumberRange.new(-15, 15)
            },
            0.05
        )
        emitter(
            a68,
            CFrame.new(v75 + Vector3.new(0, 5.5 * size, 0)),
            12,
            {
                LightEmission = 0.2,
                ZOffset = 0.8,
                Drag = 0.3,
                box = Vector3.new(0.8 * size, 7 * size, 0.8 * size),
                Texture = textures.blob,
                Color = color,
                Size = nseq({0, 0.55 * size, 0.15, 0.7, 0.5 * size, 0.1, 1, 0.25 * size, 0}),
                Transparency = nseq({0, 0, 0, 0.8, 0, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.9, 1.3),
                Speed = NumberRange.new(9 * size, 17 * size),
                EmissionDirection = top,
                SpreadAngle = Vector2.new(70, 70),
                Acceleration = Vector3.new(0, -55 * size, 0),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-180, 180)
            },
            0.12
        )
        emitter(
            a68,
            CFrame.new(v75 + Vector3.new(0, 9.5 * size, 0)),
            12,
            {
                LightEmission = 0.2,
                ZOffset = 0.8,
                Drag = 0.4,
                box = Vector3.new(1.2 * size, 0.6 * size, 1.2 * size),
                Texture = textures.drop,
                Color = color,
                Orientation = Enum.ParticleOrientation.VelocityParallel,
                Size = nseq({0, 0.75 * size, 0.15, 0.8, 0.55 * size, 0.1, 1, 0.2 * size, 0}),
                Transparency = nseq({0, 0, 0, 0.8, 0.05, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.7, 1.05),
                Speed = NumberRange.new(14 * size, 24 * size),
                EmissionDirection = top,
                SpreadAngle = Vector2.new(70, 70),
                Acceleration = Vector3.new(0, -60 * size, 0)
            },
            0.14
        )
        local v84 = {0, color3}
        local v85 = {0.6, color32}
        emitter(
            a68,
            CFrame.new(v75 + Vector3.new(0, 3 * size, 0)),
            0,
            {
                Rate = 40,
                stream = 0.9,
                LightEmission = 0.35,
                ZOffset = 1,
                Drag = 0.8,
                box = Vector3.new(3.5 * size, 5 * size, 3.5 * size),
                Texture = textures.ember,
                Color = cs({v84, v85, {1, color34}}),
                Size = nseq({0, 0, 0, 0.08, 0.24 * size, 0.06, 0.4, 0.16 * size, 0.05, 0.7, 0.22 * size, 0.05, 1, 0, 0}),
                Lifetime = NumberRange.new(1, 1.6),
                Speed = NumberRange.new(2 * size, 6 * size),
                EmissionDirection = top,
                SpreadAngle = Vector2.new(40, 40),
                Acceleration = Vector3.new(0.8 * size, 4.5 * size, 0.4 * size)
            },
            0.1
        )
        emitter(
            a68,
            CFrame.new(v75 + Vector3.new(0, 4 * size, 0)),
            9,
            {
                LightEmission = 0,
                ZOffset = -1,
                Drag = 1.2,
                box = Vector3.new(2 * size, 5 * size, 2 * size),
                Texture = textures.smoke,
                FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
                Color = cs({{0, color3FromRGB(112, 60, 44)}, {0.3, color3FromRGB(72, 60, 56)}, {1, color37}}),
                Size = nseq({0, 2.4 * size, 0.4, 1, 6.5 * size, 0.8}),
                Transparency = nseq({0, 1, 0, 0.12, 0.12, 0, 0.55, 0.35, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(1.3, 1.8),
                Speed = NumberRange.new(3 * size, 7 * size),
                EmissionDirection = top,
                SpreadAngle = Vector2.new(35, 35),
                Acceleration = Vector3.new(0, 2.5 * size, 0),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-25, 25)
            },
            0.15
        )
    end),
    textures = textures
}