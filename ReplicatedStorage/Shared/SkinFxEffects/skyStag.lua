local debris = game:GetService("Debris")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local color3FromRGB = Color3.fromRGB
local textures = {curtain = "rbxassetid://87751604821826", veil = "rbxassetid://136086088476371", stag = "rbxassetid://133064698503179", wisp = "rbxassetid://72221287747028", mote = "rbxassetid://106295291985031", moteStar = "rbxassetid://121647330339115", glint = "rbxassetid://138522440790046", ring = "rbxassetid://80641040927598", pool = "rbxassetid://118578280431106"}
local color3 = color3FromRGB(44, 172, 118)
local color32 = color3FromRGB(34, 140, 184)
local color33 = color3FromRGB(112, 72, 204)
local color34 = color3FromRGB(74, 96, 206)
local color35 = color3FromRGB(70, 184, 168)
local color36 = color3FromRGB(160, 220, 205)
local v12 = {{r = 3.4, y = 2.3, h = 3.6, tex = "curtain", t = 0, speed = 0.35, ph = 0, a = {-105, 0, 105}, c = {color3, color32, color3}}, {r = 4.3, y = 3.7, h = 4, tex = "curtain", t = 0.08, speed = -0.28, ph = 2.1, a = {-60, 45, 150}, c = {color32, color3, color32}}, {r = 5.1, y = 5.3, h = 5, tex = "veil", t = 0.12, speed = 0.2, ph = 4, a = {-150, -45, 65}, c = {color33, color34, color33}}}
local v13 = {0, 5.4, 0.3, 6.2, 1, 6.7}
local v14 = {{-0.04, 0.85, 0.4}, {0.36, 0.2, 0.52}, {0.17, 0.79, 0.62}}

local function stagSize(a16: number)
    --[[
      name: stagSize
      line: 57
      upvalues:
        v13 (copy, index: 1)
    ]]
    for index = 3, #v13, 2 do
        if a16 <= v13[index] then
            local v18 = v13[index - 2]
            local v19 = v13[index - 1]
            local v20 = v13[index]

            return v19 + ((v13[index + 1] - v19) * (a16 - v18) / (v20 - v18))
        end
    end

    return v13[#v13]
end

local function axisCF(a22, a23)
    --[[
      name: axisCF
      line: 68
    ]]
    local v24 = a23:Cross(Vector3.new(0, 1, 0))
    local v25 = not (0.001 < v24.Magnitude) and Vector3.new(0, 0, 1) or v24.Unit
    local unit = v25:Cross(a23).Unit

    return CFrame.fromMatrix(a22, a23, unit, v25)
end

local function curtains(a28, a29, a30)
    --[[
      name: curtains
      line: 75
      upvalues:
        v12 (copy, index: 1)
        textures (copy, index: 2)
        workspace (copy, index: 3)
        runService (copy, index: 4)
        debris (copy, index: 5)
    ]]
    local v31
    local size = a28.size
    local skinFxCurtains = Instance.new("Part")
    skinFxCurtains.Name = "SkinFxCurtains"
    skinFxCurtains.Anchored = true
    skinFxCurtains.CanCollide = false
    skinFxCurtains.CanQuery = false
    skinFxCurtains.CanTouch = false
    skinFxCurtains.CastShadow = false
    skinFxCurtains.Transparency = 1
    skinFxCurtains.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
    skinFxCurtains.CFrame = CFrame.new(a29)
    local v34 = {}

    if not ((tonumber(a28.scale) or 1) < 0.5) then
        v31 = #v12
    else
        v31 = 2
    end

    for index = 1, v31 do
        local d = v12[index]
        local att = {}
        local dirs = {}
        local tans = {}

        for index2 = 1, 3 do
            local cframe = CFrame.Angles(0, math.rad(d.a[index2]), 0)
            dirs[index2] = cframe:VectorToWorldSpace(a30)
            tans[index2] = (cframe * CFrame.Angles(0, 1.5707963267948966, 0)):VectorToWorldSpace(a30)
            local attachment = Instance.new("Attachment")
            attachment.Parent = skinFxCurtains
            att[index2] = attachment
        end

        local beams = {}

        for index3 = 1, 2 do
            local beam = Instance.new("Beam")
            beam.Attachment0 = att[index3]
            beam.Attachment1 = att[index3 + 1]
            beam.FaceCamera = true
            beam.Segments = 24
            beam.Texture = textures[d.tex]
            beam.TextureMode = Enum.TextureMode.Wrap
            beam.TextureLength = 6 * size
            beam.TextureSpeed = d.speed
            beam.LightEmission = 0
            beam.LightInfluence = 0
            beam.Brightness = 1
            beam.ZOffset = -1
            beam.Color = ColorSequence.new(d.c[index3], d.c[index3 + 1])
            beam.Transparency = NumberSequence.new(1)
            beam.Width0 = 0
            beam.Width1 = 0
            beam.Parent = skinFxCurtains
            beams[index3] = beam
        end

        table.insert(v34, {d = d, att = att, dirs = dirs, tans = tans, beams = beams, h = {(math.tan(math.rad(d.a[2] - d.a[1]) / 4) * 1.3333333333333333 * d.r) * size, (math.tan(math.rad(d.a[3] - d.a[2]) / 4) * 1.3333333333333333 * d.r) * size}})
    end

    skinFxCurtains.Parent = a28.parent or workspace:FindFirstChild("FX") or workspace

    local function update(a47: number)
        --[[
          name: update
          line: 128
          upvalues:
            v34 (copy, index: 1)
            size (copy, index: 2)
            a29 (copy, index: 3)
        ]]
        local v48 = 1 - (function(...) return (...) ^ 3 end)(((1 - math.min(a47 / 0.55, 1))))
        local v49 = math.min(a47 / 0.3, 1) * (1 - math.clamp((a47 - 1.3) / 0.55, 0, 1))

        for _, v51 in v34 do
            local d = v51.d
            local v53 = (d.y - ((1 - v48) * 1.8)) * size

            for v54 = 1, 3 do
                local v55
                local v56 = 0.3 * size * math.sin(((3.455751918948773 * a47) + d.ph) + (v54 * 1.7))
                local v57 = math.rad(math.sin(((3.7699111843077517 * a47) + d.ph) + (v54 * 2.3)) * 24)
                local v58 = v51.tans[v54] * math.cos(v57) + Vector3.new(0, 1, 0) * math.sin(v57)
                local attachment = v51.att[v54]
                local v60 = a29 + ((v51.dirs[v54] * d.r) * size) + Vector3.new(0, v53 + v56, 0)
                local v61 = v58:Cross(Vector3.new(0, 1, 0))

                if not (0.001 < v61.Magnitude) then
                    v55 = Vector3.new(0, 0, 1)
                else
                    v55 = v61.Unit
                end

                local unit = v55:Cross(v58).Unit
                attachment.WorldCFrame = CFrame.fromMatrix(v60, v58, unit, v55)
            end

            local v63 = 1 - (1 - d.t) * v49
            local v64 = d.h * size * ((v48 * 0.65) + 0.35)

            for beamKey = 1, 2 do
                local beam = v51.beams[beamKey]
                local v67 = v51.h[beamKey] * ((math.sin((2.827433388230814 * a47 + d.ph) + beamKey) * 0.12) + 1)
                beam.CurveSize0 = v67
                beam.CurveSize1 = v67

                if beamKey == 1 then
                    beam.Width0 = v64 * 0.5
                    beam.Width1 = v64
                else
                    beam.Width0, beam.Width1 = v64, v64 * 0.55
                end

                beam.Transparency = if beamKey == 1 then NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, v63), NumberSequenceKeypoint.new(1, v63)}) else NumberSequence.new({NumberSequenceKeypoint.new(0, v63), NumberSequenceKeypoint.new(0.75, v63), NumberSequenceKeypoint.new(1, 1)})
            end
        end
    end

    update(0)
    local timestamp = os.clock()
    local heartbeatConnection = nil

    heartbeatConnection = runService.Heartbeat:Connect(
        function()
            --[[
              line: 162
              upvalues:
                timestamp (copy, index: 1)
                skinFxCurtains (copy, index: 2)
                heartbeatConnection (ref,  index: 3)
                update (copy, index: 4)
            ]]
            local elapsedTime = os.clock() - timestamp

            if not (1.85 < elapsedTime) and skinFxCurtains.Parent then
                update(elapsedTime)
                return
            end

            if heartbeatConnection then
                heartbeatConnection:Disconnect()
            end
        end
    )

    debris:AddItem(skinFxCurtains, 2.15)
end

return {
    draw = (function(a71, a72, a73, a74)
        --[[
          name: draw
          line: 175
          upvalues:
            textures (copy, index: 1)
            color32 (copy, index: 2)
            color3 (copy, index: 3)
            color33 (copy, index: 4)
            curtains (copy, index: 5)
            v13 (copy, index: 6)
            color3FromRGB (copy, index: 7)
            color35 (copy, index: 8)
            v14 (copy, index: 9)
            stagSize (copy, index: 10)
            color36 (copy, index: 11)
        ]]
        local vector3
        local emitter = a71.emitter
        local flat = a71.flat
        local nseq = a71.nseq
        local cseq = a71.cseq
        local size = a72.size
        local v81 = a73 + Vector3.new(0, 0.6 * size, 0)
        local v82 = a71.ground(a72, a73, a74)
        local v83 = a71.camPos()
        local vector32 = Vector3.new(v83.X - a73.X, 0, v83.Z - a73.Z)

        if not (0.01 < vector32.Magnitude) then
            vector3 = Vector3.new(0, 0, 1)
        else
            vector3 = vector32.Unit
        end

        local cframe = CFrame.new(v82 + Vector3.new(0, 0.10000000149011612, 0))
        emitter(a72, CFrame.new(v81), 1, {LightEmission = 0.3, ZOffset = 1, Texture = textures.mote, Color = cseq(color32), Size = nseq({0, 1.5 * size, 0, 0.2, 6 * size, 0, 1, 7 * size, 0}), Transparency = nseq({0, 0.4, 0, 0.3, 0.7, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.35), Speed = NumberRange.new(0)})
        flat(a72, cframe * CFrame.new(0, 0.04, 0), {LightEmission = 0.2, Texture = textures.ring, Color = cseq(color32), Size = nseq({0, 1 * size, 0, 1, 9 * size, 0}), Transparency = nseq({0, 0.15, 0, 0.6, 0.5, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.75)})
        flat(a72, cframe, {LightEmission = 0.15, Texture = textures.pool, Color = cseq(color3, color32), Size = nseq({0, 2.5 * size, 0, 0.2, 5.6 * size, 0, 1, 6.5 * size, 0}), Transparency = nseq({0, 1, 0, 0.12, 0.25, 0, 0.7, 0.4, 0, 1, 1, 0}), Rotation = NumberRange.new(0, 360), Lifetime = NumberRange.new(1.9)})
        flat(a72, cframe * CFrame.new(0, 0.02, 0), {LightEmission = 0.15, Texture = textures.ring, Color = cseq(color33, color32), Size = nseq({0, 3 * size, 0, 0.3, 4.6 * size, 0, 1, 5.2 * size, 0}), Transparency = nseq({0, 1, 0, 0.2, 0.3, 0, 0.75, 0.45, 0, 1, 1, 0}), Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-20, 20), Lifetime = NumberRange.new(1.7)}, 0.15)
        curtains(a72, v82, -vector3)
        emitter(
            a72,
            CFrame.new(v82 + Vector3.new(0, 0.6 * size, 0)),
            16,
            {LightEmission = 0.3, Drag = 0.5, box = Vector3.new(5 * size, 0.4, 5 * size), Texture = textures.mote, Color = cseq(color3, color32), Size = nseq({0, 0, 0, 0.15, 0.34 * size, 0.08, 0.8, 0.24 * size, 0.06, 1, 0, 0}), Transparency = nseq({0, 0.1, 0, 0.7, 0.25, 0, 1, 1, 0}), Lifetime = NumberRange.new(1.1, 1.7), Speed = NumberRange.new(1.5 * size, 4 * size), EmissionDirection = Enum.NormalId.Top, SpreadAngle = Vector2.new(25, 25), Acceleration = Vector3.new(0, 2.5 * size, 0)},
            0.05
        )
        emitter(a72, CFrame.new(v81), 10, {LightEmission = 0.35, Drag = 2.5, Texture = textures.moteStar, Color = cseq(color33, color32), Size = nseq({0, 0, 0, 0.15, 0.55 * size, 0, 0.35, 0.25 * size, 0, 0.55, 0.5 * size, 0, 0.75, 0.2 * size, 0, 1, 0, 0}), Lifetime = NumberRange.new(1, 1.5), Speed = NumberRange.new(3 * size, 7 * size), SpreadAngle = Vector2.new(180, 180), Acceleration = Vector3.new(0, 3 * size, 0), Rotation = NumberRange.new(0, 90)}, 0.05)
        emitter(
            a72,
            CFrame.new(v82 + Vector3.new(0, 0.5 * size, 0)),
            6,
            {
                LightEmission = 0.25,
                Drag = 1.5,
                box = Vector3.new(3.6 * size, 0.3, 3.6 * size),
                Texture = textures.wisp,
                FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
                FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
                Orientation = Enum.ParticleOrientation.VelocityParallel,
                Color = cseq(color32, color33),
                Size = nseq({0, 1.3 * size, 0.3, 1, 2.2 * size, 0.3}),
                Transparency = nseq({0, 0.15, 0, 0.6, 0.3, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(0.8, 1.1),
                Speed = NumberRange.new(5 * size, 8 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(15, 15)
            },
            0.05
        )
        local v86 = a73 + Vector3.new(0, 0.5 * size, 0)
        local v87 = {}

        for index = 1, #v13, 2 do
            table.insert(v87, v13[index])
            table.insert(v87, v13[index + 1] * size)
            table.insert(v87, 0)
        end

        emitter(
            a72,
            CFrame.new(v86),
            1,
            {
                LightEmission = 0,
                ZOffset = 2.9,
                Texture = textures.stag,
                Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(20, 112, 116)), ColorSequenceKeypoint.new(0.5, color3FromRGB(20, 112, 116)), ColorSequenceKeypoint.new(1, color3FromRGB(72, 44, 160))}),
                Size = nseq(v87),
                Transparency = nseq({0, 1, 0, 0.12, 0.1, 0, 0.6, 0.2, 0, 1, 1, 0}),
                Lifetime = NumberRange.new(1.6),
                Speed = NumberRange.new(0.75 * size),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(0, 0)
            },
            0.12
        )
        emitter(a72, CFrame.new(v86), 1, {LightEmission = 0.15, ZOffset = 3, Texture = textures.stag, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color35), ColorSequenceKeypoint.new(0.5, color35), ColorSequenceKeypoint.new(1, color33)}), Size = nseq(v87), Transparency = nseq({0, 1, 0, 0.12, 0.05, 0, 0.6, 0.15, 0, 1, 1, 0}), Lifetime = NumberRange.new(1.6), Speed = NumberRange.new(0.75 * size), EmissionDirection = Enum.NormalId.Top, SpreadAngle = Vector2.new(0, 0)}, 0.12)
        local v89 = v86 - v83
        local v90 = not (0.01 < v89.Magnitude) and Vector3.new(-0, -0, -1) or v89.Unit
        local v91 = v90:Cross(Vector3.new(0, 1, 0))
        local v92 = not (0.001 < v91.Magnitude) and Vector3.new(1, 0, 0) or v91.Unit
        local unit = v92:Cross(v90).Unit

        for _, v95 in v14 do
            local v96 = stagSize(v95[3] / 1.6) * size
            local v97 = (v86 + Vector3.new(0, (0.75 * size) * v95[3], 0)) + (v92 * ((v95[1] * v96) / 2)) + unit * ((v95[2] * v96) / 2)
            emitter(a72, CFrame.new(v97), 1, {LightEmission = 0.4, ZOffset = 4, Texture = textures.glint, Color = cseq(color36), Size = nseq({0, 0, 0, 0.35, 1.3 * size, 0, 1, 0, 0}), Rotation = NumberRange.new(-10, 10), Lifetime = NumberRange.new(0.5), Speed = NumberRange.new(0.75 * size), EmissionDirection = Enum.NormalId.Top, SpreadAngle = Vector2.new(0, 0)}, 0.12 + v95[3])
        end

        emitter(
            a72,
            CFrame.new(v82 + Vector3.new(0, 0.3 * size, 0)),
            0,
            {Rate = 22, stream = 0.9, LightEmission = 0.3, box = Vector3.new(7 * size, 0.3, 7 * size), Texture = textures.mote, Color = cseq(color32, color33), Size = nseq({0, 0, 0, 0.2, 0.22 * size, 0.05, 1, 0, 0}), Transparency = nseq({0, 0.15, 0, 0.7, 0.3, 0, 1, 1, 0}), Lifetime = NumberRange.new(1, 1.4), Speed = NumberRange.new(1 * size, 3 * size), EmissionDirection = Enum.NormalId.Top, SpreadAngle = Vector2.new(20, 20), Acceleration = Vector3.new(0, 3 * size, 0)},
            0.3
        )
    end),
    textures = textures
}