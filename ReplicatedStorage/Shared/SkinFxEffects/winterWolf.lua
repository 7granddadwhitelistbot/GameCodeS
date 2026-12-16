local color3FromRGB = Color3.fromRGB
local textures = {
    dot = "rbxassetid://102595397968095",
    puff = "rbxassetid://85124883019399",
    puffSheet = "rbxassetid://99307427977753",
    sparkle = "rbxassetid://70763690119372",
    claws = "rbxassetid://86415658571148",
    ring = "rbxassetid://88720519757548",
    ground = "rbxassetid://125586249399349",
    wolf = "rbxassetid://86438430490587",
    flake = {"rbxassetid://117458831166313", "rbxassetid://88303756681576", "rbxassetid://109755544613814", "rbxassetid://110093516398329"},
    shard = {"rbxassetid://140120874097019", "rbxassetid://115701778577273", "rbxassetid://120333000865829"}
}
local color3 = color3FromRGB(150, 200, 245)
local color32 = color3FromRGB(96, 160, 232)
local color33 = color3FromRGB(206, 226, 246)
local color34 = color3FromRGB(118, 182, 246)

return {
    draw = (function(a7, a8, a9, a10)
        --[[
          name: draw
          line: 29
          upvalues:
            textures (copy, index: 1)
            color3 (copy, index: 2)
            color34 (copy, index: 3)
            color33 (copy, index: 4)
            color32 (copy, index: 5)
        ]]
        local v11
        local emitter = a7.emitter
        local nseq = a7.nseq
        local cseq = a7.cseq
        local size = a8.size
        local v16 = a9 + Vector3.new(0, 0.9 * size, 0)
        local v17 = a9 + Vector3.new(0, 2.1 * size, 0)
        local v18 = a7.ground(a8, a9, a10)
        local cframe = CFrame.new(v18 + Vector3.new(0, 0.11999999731779099, 0))
        local v20 = a7.camPos() - v16

        if not (0.01 < v20.Magnitude) then
            v11 = Vector3.new(0, 0, 1)
        else
            v11 = v20.Unit
        end

        emitter(a8, CFrame.new(v16), 1, {LightEmission = 0.35, ZOffset = 1, Texture = textures.dot, Color = cseq(color3), Size = nseq({0, 2 * size, 0, 0.15, 9 * size, 0, 1, 10 * size, 0}), Transparency = nseq({0, 0.35, 0, 0.25, 0.65, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.35), Speed = NumberRange.new(0)})
        emitter(a8, cframe, 1, {LightEmission = 0.15, Texture = textures.ring, Color = cseq(color34), Orientation = Enum.ParticleOrientation.VelocityPerpendicular, EmissionDirection = Enum.NormalId.Top, Size = nseq({0, 1 * size, 0, 1, 15 * size, 0}), Transparency = nseq({0, 0.2, 0, 0.6, 0.55, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.6), Speed = NumberRange.new(0.01)})
        emitter(a8, cframe * CFrame.new(0, -0.04, 0), 1, {LightEmission = 0.05, Texture = textures.ground, Color = cseq(color34), Orientation = Enum.ParticleOrientation.VelocityPerpendicular, EmissionDirection = Enum.NormalId.Top, Size = nseq({0, 2 * size, 0, 0.12, 8.5 * size, 0, 1, 9.5 * size, 0}), Transparency = nseq({0, 1, 0, 0.1, 0.2, 0, 0.7, 0.35, 0, 1, 1, 0}), Rotation = NumberRange.new(0, 360), Lifetime = NumberRange.new(2.1), Speed = NumberRange.new(0.01)})
        emitter(
            a8,
            CFrame.new(v16),
            7,
            {
                LightEmission = 0.1,
                Drag = 3.5,
                Acceleration = Vector3.new(0, -2, 0),
                Texture = textures.puffSheet,
                FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
                Color = cseq(color33, color3),
                Size = nseq({0, 1.1 * size, 0.3, 1, 3.2 * size, 0.6}),
                Transparency = nseq({0, 0.35, 0, 0.5, 0.6, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.7, 1.05),
                Speed = NumberRange.new(7 * size, 12 * size),
                SpreadAngle = Vector2.new(180, 180),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-40, 40)
            }
        )

        for _, texture in textures.flake do
            emitter(
                a8,
                CFrame.new(v17),
                7,
                {
                    LightEmission = 0.25,
                    Drag = 1.6,
                    Acceleration = Vector3.new(0, -9, 0),
                    Texture = texture,
                    Color = cseq(color33, color3),
                    Size = nseq({0, 0.5 * size, 0.15, 0.8, 0.4 * size, 0.1, 1, 0.1 * size, 0}),
                    Transparency = nseq({0, 0, 0, 0.75, 0.1, 0, 1, 1, 0}),
                    Lifetime = NumberRange.new(1.4, 2.2),
                    Speed = NumberRange.new(9 * size, 18 * size),
                    EmissionDirection = Enum.NormalId.Top,
                    SpreadAngle = Vector2.new(75, 75),
                    Rotation = NumberRange.new(0, 360),
                    RotSpeed = NumberRange.new(-220, 220)
                }
            )
        end

        emitter(a8, CFrame.new(v16), 14, {LightEmission = 0.4, Drag = 3, Texture = textures.sparkle, Color = cseq(color33), Size = nseq({0, 0, 0, 0.2, 0.9 * size, 0.3, 1, 0, 0}), Lifetime = NumberRange.new(0.5, 0.9), Speed = NumberRange.new(4 * size, 10 * size), SpreadAngle = Vector2.new(180, 180)})

        for _, texture in textures.shard do
            emitter(
                a8,
                CFrame.new(v16),
                4,
                {LightEmission = 0.15, Drag = 0.5, Acceleration = Vector3.new(0, -45, 0), Texture = texture, Color = cseq(color3, color32), Orientation = Enum.ParticleOrientation.VelocityParallel, Size = nseq({0, 0.8 * size, 0.2, 0.85, 0.75 * size, 0.15, 1, 0.3 * size, 0}), Transparency = nseq({0, 0, 0, 0.8, 0, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.7, 1), Speed = NumberRange.new(14 * size, 22 * size), EmissionDirection = Enum.NormalId.Top, SpreadAngle = Vector2.new(100, 100)}
            )
        end

        emitter(a8, CFrame.new(v16 + ((v11 * 0.8) * size)), 1, {LightEmission = 0.2, ZOffset = 2, Texture = textures.claws, FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2, FlipbookMode = Enum.ParticleFlipbookMode.OneShot, Color = cseq(color34), Size = nseq({0, 6.5 * size, 0, 1, 7 * size, 0}), Rotation = NumberRange.new(-12, 8), Lifetime = NumberRange.new(0.42), Speed = NumberRange.new(0)}, 0.03)
        emitter(a8, CFrame.new(v17 + Vector3.new(0, 1.6 * size, 0)), 1, {LightEmission = 0.15, ZOffset = 3, Drag = 0.8, Texture = textures.wolf, Color = cseq(color34), Size = nseq({0, 5 * size, 0, 0.3, 7 * size, 0, 1, 7.8 * size, 0}), Transparency = nseq({0, 1, 0, 0.14, 0, 0, 0.6, 0.15, 0, 1, 1, 0}), Lifetime = NumberRange.new(1.7), Speed = NumberRange.new(2.2 * size), EmissionDirection = Enum.NormalId.Top, SpreadAngle = Vector2.new(0, 0)}, 0.1)
        emitter(a8, CFrame.new(v16), 5, {LightEmission = 0.05, Acceleration = Vector3.new(0, -1.5, 0), Texture = textures.puff, Color = cseq(color33, color3), Size = nseq({0, 2 * size, 0.4, 1, 5 * size, 0.8}), Transparency = nseq({0, 1, 0, 0.2, 0.72, 0, 1, 1, 0}), Lifetime = NumberRange.new(1.4, 1.8), Speed = NumberRange.new(1 * size, 2.5 * size), SpreadAngle = Vector2.new(120, 120), Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-15, 15)}, 0.2)
        emitter(
            a8,
            CFrame.new(a9 + Vector3.new(0, 6 * size, 0)),
            0,
            {
                Rate = 40,
                stream = 1.3,
                LightEmission = 0.2,
                Acceleration = Vector3.new(0, -2.5, 0),
                box = Vector3.new(9 * size, 0.5, 9 * size),
                Texture = textures.flake[1],
                Color = cseq(color33),
                Size = nseq({0, 0.22 * size, 0.08, 1, 0.16 * size, 0.05}),
                Transparency = nseq({0, 1, 0, 0.15, 0.1, 0, 0.8, 0.2, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(1.6, 2.2),
                Speed = NumberRange.new(0.5, 1.5),
                EmissionDirection = Enum.NormalId.Bottom,
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-90, 90)
            },
            0.25
        )
    end),
    textures = textures
}