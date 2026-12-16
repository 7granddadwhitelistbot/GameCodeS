local color3FromRGB = Color3.fromRGB
local textures = {flash = "rbxassetid://117322187508294", burst = "rbxassetid://121646279111493", cracks = "rbxassetid://97558995160232", chunk = "rbxassetid://118122145877878", sliver = "rbxassetid://126879593944593", glitter = "rbxassetid://128460744484095", mist = "rbxassetid://125635603942713", spike = {"rbxassetid://84978119303166", "rbxassetid://99184475899588", "rbxassetid://124086717821896"}}
local color3 = color3FromRGB(88, 192, 232)
local color32 = color3FromRGB(44, 108, 196)
local color33 = color3FromRGB(120, 206, 240)
local color34 = color3FromRGB(150, 214, 240)
local color35 = color3FromRGB(128, 192, 230)

return {
    draw = (function(a8, a9, vector3: Vector3, a11)
        --[[
          name: draw
          line: 33
          upvalues:
            textures (copy, index: 1)
            color33 (copy, index: 2)
            color3 (copy, index: 3)
            color32 (copy, index: 4)
            color3FromRGB (copy, index: 5)
            color34 (copy, index: 6)
            color35 (copy, index: 7)
        ]]
        local emitter = a8.emitter
        local nseq = a8.nseq
        local cseq = a8.cseq
        local rnd = a8.rnd
        local size = a9.size
        local vector32 = vector3 + Vector3.new(0, 0.9 * size, 0)
        local v18 = a8.ground(a9, vector3, a11)
        local grid2x2 = Enum.ParticleFlipbookLayout.Grid2x2
        local oneShot = Enum.ParticleFlipbookMode.OneShot
        emitter(a9, CFrame.new(vector32), 1, {LightEmission = 0.3, ZOffset = 2, Texture = textures.flash, Color = cseq(color33, color3), Size = nseq({0, 2 * size, 0, 0.18, 8 * size, 0, 1, 9 * size, 0}), Transparency = nseq({0, 0.05, 0, 0.3, 0.35, 0, 1, 1, 0}), Rotation = NumberRange.new(-8, 8), Lifetime = NumberRange.new(0.3), Speed = NumberRange.new(0)})
        emitter(
            a9,
            CFrame.new(v18 + Vector3.new(0, 0.10000000149011612, 0)),
            1,
            {LightEmission = 0.1, Texture = textures.cracks, FlipbookLayout = grid2x2, FlipbookMode = oneShot, Color = cseq(color32), Orientation = Enum.ParticleOrientation.VelocityPerpendicular, EmissionDirection = Enum.NormalId.Top, Size = nseq({0, 6 * size, 0, 0.5, 7 * size, 0, 1, 7.4 * size, 0}), Transparency = nseq({0, 0, 0, 0.7, 0.15, 0, 1, 1, 0}), Rotation = NumberRange.new(0, 360), Lifetime = NumberRange.new(1.65), Speed = NumberRange.new(0.01)}
        )
        local v21 = 1.55 * size
        local v22 = math.rad((rnd(0, 60)))

        for index = 0, 5 do
            local v24
            local v25 = v22 + math.rad((index * 60) + 30)
            local vector33 = Vector3.new(math.cos(v25), 0, (math.sin(v25)))
            local vector34 = Vector3.new(-math.sin(v25), 0, (math.cos(v25)))
            local v28 = math.rad(16 + rnd(-4, 6))
            local vector35 = Vector3.new(0, 1, 0) * math.cos(v28) + vector33 * math.sin(v28)

            if index % 2 == 0 then
                v24 = 4.4
            else
                v24 = 3.6
            end

            local v30 = v24 * size
            local v31 = index * 0.012
            local v32 = 0.5 * v30 * 12
            emitter(
                a9,
                CFrame.fromMatrix((v18 + (vector33 * (v21 * 0.866))) - (vector35 * (0.45 * v30)), vector34, vector35),
                2,
                {
                    LightEmission = 0.15,
                    Drag = 12,
                    box = Vector3.new(v21 * 0.8, 0.1, 0.3),
                    Texture = textures.spike[(index % 3) + 1],
                    FlipbookLayout = grid2x2,
                    FlipbookMode = oneShot,
                    Color = ColorSequence.new(color3FromRGB(72, 172, 226), color33),
                    Orientation = Enum.ParticleOrientation.FacingCameraWorldUp,
                    EmissionDirection = Enum.NormalId.Top,
                    Rotation = NumberRange.new(-9, 9),
                    Size = nseq({0, v30, 0.35, 1, v30, 0.35}),
                    Transparency = nseq({0, 0, 0, 1, 0, 0}),
                    Lifetime = NumberRange.new(0.55 - v31),
                    Speed = NumberRange.new(v32 * 0.92, v32 * 1.08),
                    SpreadAngle = Vector2.new(7, 7)
                },
                v31
            )
        end

        emitter(a9, CFrame.new(vector3 + Vector3.new(0, -0.3 * size, 0)), 12, {LightEmission = 0.15, ZOffset = 0.5, box = Vector3.new(2 * size, 4.6 * size, 2 * size), Texture = textures.chunk, Color = cseq(color3), Size = nseq({0, 0, 0, 0.15, 0.75 * size, 0.25, 1, 0.8 * size, 0.25}), Transparency = nseq({0, 0.2, 0, 1, 0.1, 0}), Rotation = NumberRange.new(0, 360), Lifetime = NumberRange.new(0.52), Speed = NumberRange.new(0)}, 0.03)
        emitter(a9, CFrame.new(vector32), 1, {LightEmission = 0.25, ZOffset = 1.5, Texture = textures.burst, Color = cseq(color3), Size = nseq({0, 3 * size, 0, 0.35, 9 * size, 0, 1, 11 * size, 0}), Transparency = nseq({0, 0, 0, 0.45, 0.25, 0, 1, 1, 0}), Rotation = NumberRange.new(0, 360), Lifetime = NumberRange.new(0.32), Speed = NumberRange.new(0)}, 0.55)
        emitter(a9, CFrame.new(vector32), 1, {LightEmission = 0.3, ZOffset = 2, Texture = textures.flash, Color = cseq(color33), Size = nseq({0, 3 * size, 0, 0.25, 6.5 * size, 0, 1, 7 * size, 0}), Transparency = nseq({0, 0, 0, 0.4, 0.4, 0, 1, 1, 0}), Rotation = NumberRange.new(-30, 30), Lifetime = NumberRange.new(0.22), Speed = NumberRange.new(0)}, 0.55)
        emitter(
            a9,
            CFrame.new(vector3 + Vector3.new(0, -0.6 * size, 0)),
            10,
            {
                LightEmission = 0.15,
                Drag = 0.8,
                Acceleration = Vector3.new(0, -42, 0),
                box = Vector3.new(2.6 * size, 3.6 * size, 2.6 * size),
                Texture = textures.chunk,
                Color = ColorSequence.new(color3, color32),
                Size = nseq({0, 0.6 * size, 0.2, 0.8, 0.5 * size, 0.15, 1, 0, 0}),
                Lifetime = NumberRange.new(0.75, 1.15),
                Speed = NumberRange.new(13 * size, 24 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(75, 75),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-420, 420)
            },
            0.55
        )
        emitter(
            a9,
            CFrame.new(vector3 + Vector3.new(0, -0.4 * size, 0)),
            10,
            {
                LightEmission = 0.15,
                Drag = 1.2,
                Acceleration = Vector3.new(0, -36, 0),
                box = Vector3.new(2.2 * size, 3.2 * size, 2.2 * size),
                Texture = textures.sliver,
                Color = ColorSequence.new(color33, color3),
                Orientation = Enum.ParticleOrientation.VelocityParallel,
                Size = nseq({0, 0.8 * size, 0.2, 0.85, 0.7 * size, 0.15, 1, 0.15 * size, 0}),
                Transparency = nseq({0, 0, 0, 0.8, 0, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.55, 0.85),
                Speed = NumberRange.new(18 * size, 30 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(95, 95)
            },
            0.55
        )
        emitter(
            a9,
            CFrame.new(vector3),
            30,
            {
                FlipbookStartRandom = true,
                LightEmission = 0.35,
                Drag = 2.8,
                Acceleration = Vector3.new(0, -3, 0),
                box = Vector3.new(2.4 * size, 3.6 * size, 2.4 * size),
                Texture = textures.glitter,
                FlipbookLayout = grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.Loop,
                FlipbookFramerate = NumberRange.new(12, 22),
                Color = ColorSequence.new(color34, color3),
                Size = nseq({0, 0.55 * size, 0.2, 1, 0.3 * size, 0.1}),
                Transparency = nseq({0, 0, 0, 0.7, 0.1, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.9, 1.3),
                Speed = NumberRange.new(5 * size, 14 * size),
                SpreadAngle = Vector2.new(180, 180),
                Rotation = NumberRange.new(-20, 20)
            },
            0.55
        )
        emitter(
            a9,
            CFrame.new(v18 + Vector3.new(0, 0.7 * size, 0)),
            7,
            {
                LightEmission = 0.08,
                Drag = 1.2,
                Acceleration = Vector3.new(0, -1.5, 0),
                box = Vector3.new(4 * size, 0.4, 4 * size),
                Texture = textures.mist,
                FlipbookLayout = grid2x2,
                FlipbookMode = oneShot,
                Color = ColorSequence.new(color35, color3),
                Size = nseq({0, 2.4 * size, 0.4, 1, 6 * size, 0.8}),
                Transparency = nseq({0, 1, 0, 0.15, 0.4, 0, 0.6, 0.55, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(1, 1.3),
                Speed = NumberRange.new(1.5 * size, 3.5 * size),
                SpreadAngle = Vector2.new(85, 85),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-12, 12)
            },
            0.52
        )
    end),
    textures = textures
}