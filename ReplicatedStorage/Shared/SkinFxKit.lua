local debris = game:GetService("Debris")
local workspace = game:GetService("Workspace")
local v3 = {rgb = Color3.fromRGB}
local random = Random.new()

function v3.rnd(a5, a6)
    --[[
      name: rnd
      line: 35
      upvalues:
        random (copy, index: 1)
    ]]
    return random:NextNumber(a5, a6)
end

function v3.nseq(a7)
    --[[
      name: nseq
      line: 39
    ]]
    local v8 = {}

    for index = 1, #a7, 3 do
        table.insert(v8, NumberSequenceKeypoint.new(a7[index], a7[index + 1], a7[index + 2] or 0))
    end

    return NumberSequence.new(v8)
end

function v3.cseq(a10, a11)
    --[[
      name: cseq
      line: 47
    ]]
    if a11 then
        return (ColorSequence.new(a10, a11))
    end

    return (ColorSequence.new(a10))
end

local function fxFolder()
    --[[
      name: fxFolder
      line: 51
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

function v3.ground(a14, a15, a16)
    --[[
      name: ground
      line: 61
      upvalues:
        workspace (copy, index: 1)
    ]]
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

    if a16 then
        table.insert(filterDescendantsInstances, a16)
    end

    raycastParams.FilterDescendantsInstances = filterDescendantsInstances
    raycastParams.IgnoreWater = true
    return if const raycastResult = workspace:Raycast(a15 + Vector3.new(0, 0.5, 0), Vector3.new(0, -8, 0), raycastParams) then raycastResult.Position else a15 - Vector3.new(0, 3, 0)
end

function v3.camPos()
    --[[
      name: camPos
      line: 74
      upvalues:
        workspace (copy, index: 1)
    ]]
    return if const camera = workspace.CurrentCamera then camera.CFrame.Position else Vector3.new(0, 10, 20)
end

function v3.after(a22: number, a23)
    --[[
      name: after
      line: 79
    ]]
    task.delay(a22, a23)
end

function v3.emitter(a24, cFrame: CFrame, a26, properties, a28)
    --[[
      name: emitter
      line: 83
      upvalues:
        workspace (copy, index: 1)
        debris (copy, index: 2)
    ]]
    local skinFxEmitter = Instance.new("Part")
    skinFxEmitter.Name = "SkinFxEmitter"
    skinFxEmitter.Anchored = true
    skinFxEmitter.CanCollide = false
    skinFxEmitter.CanQuery = false
    skinFxEmitter.CanTouch = false
    skinFxEmitter.CastShadow = false
    skinFxEmitter.Transparency = 1
    skinFxEmitter.Size = properties.box or Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
    skinFxEmitter.CFrame = cFrame

    local particleEmitter = Instance.new("ParticleEmitter")
    particleEmitter.Rate = 0
    particleEmitter.LightInfluence = 0

    for v31, v32 in properties do
        if v31 ~= "box" and v31 ~= "stream" then
            particleEmitter[v31] = v32
        end
    end

    if properties.box then
        particleEmitter.Shape = Enum.ParticleEmitterShape.Box
        particleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    end

    local rate = particleEmitter.Rate
    particleEmitter.Rate = 0
    particleEmitter.Enabled = 0 < rate
    particleEmitter.Parent = skinFxEmitter
    local v34 = a24.parent
    if not v34 then
        v34 = workspace:FindFirstChild("FX")

        if not v34 then
            v34 = Instance.new("Folder")
            v34.Name = "FX"
            v34.Parent = workspace
        end
    end

    skinFxEmitter.Parent = v34
    local max = particleEmitter.Lifetime.Max
    local v36 = a28 or 0
    local number = tonumber(a24.scale) or 1
    local v38 = a24.after or task.delay

    v38(
        v36,
        function()
            --[[
              line: 116
              upvalues:
                rate (copy, index: 1)
                particleEmitter (copy, index: 2)
                number (copy, index: 3)
                v38 (copy, index: 4)
                properties (copy, index: 5)
                a26 (copy, index: 6)
            ]]
            if 0 < rate then
                particleEmitter.Rate = rate * math.max(number, 0.4)
                v38(
                    (properties.stream or 1),
                    function()
                        --[[
                          line: 119
                          upvalues:
                            particleEmitter (copy, index: 1)
                        ]]
                        particleEmitter.Enabled = false
                    end
                )

                return
            end

            local v39 = not (2 < a26) and 1 or number
            particleEmitter:Emit((math.max(1, (math.floor((a26 * v39) + 0.5)))))
        end
    )

    if not a24.keep then
        debris:AddItem(skinFxEmitter, ((v36 + (properties.stream or 0)) + max) + 0.5)
    end
end

function v3.flat(a40, a41, a42, a43)
    --[[
      name: flat
      line: 132
      upvalues:
        v3 (copy, index: 1)
    ]]
    local values = table.clone(a42)
    values.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
    values.EmissionDirection = Enum.NormalId.Top
    values.Speed = NumberRange.new(0.01)
    values.SpreadAngle = Vector2.zero
    v3.emitter(a40, a41, 1, values, a43)
end

return v3