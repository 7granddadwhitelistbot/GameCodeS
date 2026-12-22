local color3FromRGB = Color3.fromRGB
local textures = {glow = "rbxassetid://120877893267841", spark = "rbxassetid://106505437894279", star = "rbxassetid://121298090783218", ring = "rbxassetid://88720519757548", dot = "rbxassetid://102595397968095"}
local color3 = color3FromRGB(0, 98, 143)
local color32 = color3FromRGB(35, 167, 199)
local color33 = color3FromRGB(166, 226, 236)
local color34 = color3FromRGB(137, 217, 233)
local color35 = color3FromRGB(82, 194, 222)
local v8 = nil

local function shot()
    --[[
      name: shot
      line: 28
      upvalues:
        v8 (ref, index: 1)
    ]]
    if v8 == nil then
        local success, SkinShot = pcall(
            function()
                --[[
                  line: 30
                ]]
                return (require((script.Parent.Parent:WaitForChild("SkinShot"))))
            end
        )

        if not success or type(SkinShot) ~= "table" then
            v8 = false
        else
            v8 = SkinShot
        end
    end

    return v8 or nil
end

local function headOf(a13, a14, a15)
    --[[
      name: headOf
      line: 39
    ]]
    local head = a15 and a15:FindFirstChild("Head")

    if head and head:IsA("BasePart") and (head.Position - a14).Magnitude < 8 * a13.size then
        return head.Position
    end

    return a14 + Vector3.new(0, 2.1 * a13.size, 0)
end

local function bolt(a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28)
    --[[
      name: bolt
      line: 48
      upvalues:
        v8 (ref, index: 1)
    ]]
    if v8 == nil then
        local success, SkinShot = pcall(
            function()
                --[[
                  line: 30
                ]]
                return (require((script.Parent.Parent:WaitForChild("SkinShot"))))
            end
        )

        if not success or type(SkinShot) ~= "table" then
            v8 = false
        else
            v8 = SkinShot
        end
    end

    local v31 = v8 or nil
    if not v31 then
        return
    end

    local function go()
        --[[
          name: go
          line: 53
          upvalues:
            a18 (copy, index: 1)
            v31 (copy, index: 2)
            a19 (copy, index: 3)
            a20 (copy, index: 4)
            a21 (copy, index: 5)
            a22 (copy, index: 6)
            a23 (copy, index: 7)
            a24 (copy, index: 8)
            a25 (copy, index: 9)
            a26 (copy, index: 10)
            a27 (copy, index: 11)
        ]]
        local v33 = a18.parent or workspace:FindFirstChild("FX") or workspace
        local v34, v35, v36 = v31.Bolt(v33, v31.Jagged(a19, a20, a21, a22), a23, a24, a25)
        v31.FadeBolt(
            v34,
            v36,
            a26,
            a27,
            function()
                --[[
                  line: 56
                  upvalues:
                    v31 (copy, index: 1)
                    a19 (copy, index: 2)
                    a20 (copy, index: 3)
                    a21 (copy, index: 4)
                    a22 (copy, index: 5)
                ]]
                return v31.Jagged(a19, a20, a21, a22)
            end,
            v35
        )
    end

    if not a28 or not (0 < a28) then
        go()
        return
    end

    local v37 = a18.after or task.delay
    v37(a28, go)
end

local random = Random.new()

local function strike(a40, a41, a42, a43, a44)
    --[[
      name: strike
      line: 68
      upvalues:
        textures (copy, index: 1)
        color33 (copy, index: 2)
        color32 (copy, index: 3)
        color3 (copy, index: 4)
        color35 (copy, index: 5)
        random (copy, index: 6)
        v8 (ref,  index: 7)
        bolt (copy, index: 8)
        color34 (copy, index: 9)
    ]]
    local rate

    local v46 = function()
        --[[
          line: 30
        ]]
        return (require((script.Parent.Parent:WaitForChild("SkinShot"))))
    end

    local emitter = a40.emitter
    local nseq = a40.nseq
    local cseq = a40.cseq
    local size = a41.size
    local v51 = a44 and 1.25 or 1
    local v52 = size * v51
    local head = a43 and a43:FindFirstChild("Head")
    local v54 = if head and head:IsA("BasePart") and (head.Position - a42).Magnitude < 8 * a41.size then head.Position else a42 + Vector3.new(0, 2.1 * a41.size, 0)
    local v55 = (tonumber(a41.scale) or 1) < 0.7
    emitter(a41, CFrame.new(v54), 1, {LightEmission = 0.35, ZOffset = 2, Texture = textures.dot, Color = cseq(color33, color32), Size = nseq({0, 1.8 * v52, 0, 0.35, 1.2 * v52, 0, 1, 0, 0}), Transparency = nseq({0, 0.35, 0, 0.5, 0.7, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.14), Speed = NumberRange.new(0)})
    emitter(a41, CFrame.new(v54), 1, {LightEmission = 0.3, ZOffset = 1, Texture = textures.ring, Color = cseq(color32, color3), Size = nseq({0, 0.8 * v52, 0, 1, 4.5 * v52, 0}), Transparency = nseq({0, 0.2, 0, 0.5, 0.6, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.22), Speed = NumberRange.new(0)})
    local cframe = CFrame.new(v54)
    local v57 = a44 and 16 or 12
    emitter(
        a41,
        cframe,
        v57,
        {LightEmission = 0.4, Drag = 4, Acceleration = Vector3.new(0, -22, 0), Texture = textures.spark, Color = cseq(color33, color35), Orientation = Enum.ParticleOrientation.VelocityParallel, Size = nseq({0, 0.45 * v52, 0, 1, 0.08 * v52, 0}), Squash = nseq({0, 1.8, 0, 1, 2.6, 0}), Transparency = nseq({0, 0, 0, 0.7, 0.2, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.3, 0.6), Speed = NumberRange.new(14 * v52, 26 * v52), SpreadAngle = Vector2.new(180, 180), Rotation = NumberRange.new(90)}
    )
    local v58 = v54 + Vector3.new(random:NextNumber(-2, 2) * v52, 16 * v52, random:NextNumber(-2, 2) * v52)
    local v59 = 1 * v52
    local v60 = 0.13 * v52

    if v8 == nil then
        local success, SkinShot = pcall(v46)

        if not success or type(SkinShot) ~= "table" then
            v8 = false
        else
            v8 = SkinShot
        end
    end

    if const v63 = v8 or nil then
        local v64 = 9
        local v65 = 0.08
        local v66 = 0.16
        ;(function()
            --[[
              name: go
              line: 53
              upvalues:
                a41 (copy, index: 1)
                v63 (copy, index: 2)
                v58 (copy, index: 3)
                v54 (copy, index: 4)
                v64 (copy, index: 5)
                v59 (copy, index: 6)
                v60 (copy, index: 7)
                color33 (copy, index: 8)
                color32 (copy, index: 9)
                v65 (copy, index: 10)
                v66 (copy, index: 11)
            ]]
            local v67 = a41.parent or workspace:FindFirstChild("FX") or workspace
            local v68, v69, v70 = v63.Bolt(v67, v63.Jagged(v58, v54, v64, v59), v60, color33, color32)
            v63.FadeBolt(
                v68,
                v70,
                v65,
                v66,
                function()
                    --[[
                      line: 56
                      upvalues:
                        v63 (copy, index: 1)
                        v58 (copy, index: 2)
                        v54 (copy, index: 3)
                        v64 (copy, index: 4)
                        v59 (copy, index: 5)
                    ]]
                    return v63.Jagged(v58, v54, v64, v59)
                end,
                v69
            )
        end)()
    end

    local v71 = v55 and 1 or a44 and 3 or 2

    for index = 1, v71 do
        local v73 = ((index / v71) * math.pi) * 2 + random:NextNumber(-0.4, 0.4)
        bolt(a41, v54, v54 + ((Vector3.new(math.cos(v73), random:NextNumber(-0.9, 0.2), (math.sin(v73))).Unit * random:NextNumber(1.6, 2.6)) * v52), 4, 0.3 * v52, 0.06 * v52, color34, color3, 0.05, 0.12, (index * 0.01) + 0.02)
    end

    local cframe2 = CFrame.new(v54)
    local v75 = {stream = 0.2, LightEmission = 0.4, box = Vector3.new(1.2000000476837158, 1.2000000476837158, 1.2000000476837158) * v52}

    if a44 then
        rate = 24
        rate = textures
    else
        rate = 18
        rate = textures
    end

    v75.Rate = rate
    v75.Texture = rate.spark
    v75.Color = cseq(color34, color35)
    v75.Orientation = Enum.ParticleOrientation.VelocityParallel
    v75.Size = nseq({0, 0.4 * v52, 0, 1, 0.1 * v52, 0})
    v75.Squash = nseq({0, 2.4, 0, 1, 2.4, 0})
    v75.Lifetime = NumberRange.new(0.05, 0.12)
    v75.Speed = NumberRange.new(5 * v52, 9 * v52)
    v75.SpreadAngle = Vector2.new(180, 180)
    v75.Rotation = NumberRange.new(90)
    emitter(a41, cframe2, 0, v75, 0.05)
    local v76 = a40.ground(a41, a42, a43)
    a40.flat(a41, CFrame.new(v76 + Vector3.new(0, 0.11999999731779099, 0)), {LightEmission = 0.2, Texture = rate.ring, Color = cseq(color32), Size = nseq({0, 0.8 * v52, 0, 1, 4.5 * v52, 0}), Transparency = nseq({0, 0.5, 0, 0.6, 0.75, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.35)}, 0.04)
    local cframe3 = CFrame.new(v54)
    local v78 = a44 and 8 or 5
    emitter(a41, cframe3, v78, {LightEmission = 0.3, Drag = 2, Acceleration = Vector3.new(0, 2.5, 0), Texture = textures.glow, Color = cseq(color32, color3), Size = nseq({0, 0, 0, 0.2, 0.35 * v52, 0, 1, 0, 0}), Lifetime = NumberRange.new(0.8, 1.3), Speed = NumberRange.new(1 * v52, 3 * v52), SpreadAngle = Vector2.new(180, 180)}, 0.1)
end

return {
    draw = (function(a79, a80, a81, a82)
        --[[
          name: draw
          line: 133
          upvalues:
            strike (copy, index: 1)
        ]]
        strike(a79, a80, a81, a82, false)
    end),
    textures = textures,
    strike = strike,
    headOf = headOf,
    bolt = bolt
}