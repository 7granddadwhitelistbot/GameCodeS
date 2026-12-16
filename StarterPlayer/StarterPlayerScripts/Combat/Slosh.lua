local collectionService = game:GetService("CollectionService")
local runService = game:GetService("RunService")
local v3 = {}
local v4 = {}
local hasRun = false

local function add(flaskLiquid: Instance)
    --[[
      name: add
      line: 46
      upvalues:
        v4 (copy, index: 1)
    ]]
    if not flaskLiquid:IsA("BasePart") or v4[flaskLiquid] then
        return
    end

    local sloshRest = flaskLiquid:GetAttribute("SloshRest")
    local sloshCenter = flaskLiquid:GetAttribute("SloshCenter")
    local sloshSize = flaskLiquid:GetAttribute("SloshSize")

    if typeof(sloshRest) ~= "CFrame" or typeof(sloshCenter) ~= "Vector3" then
        return
    end

    local magnitude

    if typeof(sloshSize) ~= "Vector3" then
        magnitude = 0
    else
        magnitude = sloshSize.Magnitude
    end

    v4[flaskLiquid] = {o = Vector3.new(0, 0, 0), v = Vector3.new(0, 0, 0), checked = false, rest = sloshRest, center = sloshCenter, size = magnitude}
end

local function remove(flaskLiquid: Instance)
    --[[
      name: remove
      line: 58
      upvalues:
        v4 (copy, index: 1)
    ]]
    if flaskLiquid:IsA("BasePart") then
        v4[flaskLiquid] = nil
    end
end

local function between(upVector, unit)
    --[[
      name: between
      line: 65
    ]]
    local clampedValue = math.clamp(upVector:Dot(unit), -1, 1)

    if 0.99999 < clampedValue then
        return CFrame.identity
    end

    local v18 = upVector:Cross(unit)

    if v18.Magnitude < 1e-06 then
        if not (math.abs(upVector.X) < 0.9) then
            v18 = upVector:Cross(Vector3.new(0, 0, 1))
        else
            v18 = upVector:Cross(Vector3.new(1, 0, 0))
        end
    end

    return CFrame.fromAxisAngle(v18.Unit, (math.acos(clampedValue)))
end

local function capped(a20, a21)
    --[[
      name: capped
      line: 77
    ]]
    local magnitude = a20.Magnitude

    if a21 < magnitude then
        return a20 * (a21 / magnitude)
    end

    return a20
end

local function flat(a24)
    --[[
      name: flat
      line: 82
    ]]
    return (Vector3.new(a24.X, 0, a24.Z))
end

local function step(deltaTime: number)
    --[[
      name: step
      line: 86
      upvalues:
        v4 (copy, index: 1)
        between (copy, index: 2)
    ]]
    if deltaTime <= 0 then
        return
    end

    local v27 = math.min(deltaTime, 0.05)
    local gravity = workspace.Gravity

    if gravity < 1 then
        gravity = 196.2
    end

    for v29, v30 in v4 do
        if v29.Parent == nil then
            v4[v29] = nil
        elseif v29:IsDescendantOf(workspace) then
            local v31
            local joint = v30.joint

            if joint then
                if joint.Parent ~= v29 or joint.Part1 ~= v29 or joint.Part0 == nil then
                    v30.joint = nil
                    v30.checked = false
                    v31 = nil
                else
                    v31 = joint
                end
            else
                v31 = joint
            end

            if not v30.checked then
                v30.checked = true

                for _, child in v29:GetChildren() do
                    if child:IsA("JointInstance") and child.Part1 == v29 and child.Part0 ~= nil then
                        v31 = child
                        break
                    end
                end

                if v31 and v29.Anchored then
                    v31:Destroy()
                    v31 = nil
                end

                v30.joint = v31
            end

            if const v35 = if v31 then v31.Part0 else v29.Parent:FindFirstChild("Handle") then
                local v36

                if not v35:IsA("BasePart") then
                    continue
                end

                local cFrame = v35.CFrame
                local v38 = not (0 < v30.size) and 1 or v35.Size.Magnitude / v30.size

                if not (1e-04 < math.abs(v38 - 1)) then
                    v36 = v30.rest
                else
                    v36 = CFrame.new(v30.rest.Position * v38) * v30.rest.Rotation
                end

                local worldSpacePoint = cFrame:PointToWorldSpace(v30.center * v38)
                local v40 = Vector3.new(0, 0, 0)
                local v41 = Vector3.new(0, 0, 0)

                if not v30.lastP or not v30.lastR then
                    v30.lastV = nil
                else
                    local lastV = (worldSpacePoint - v30.lastP) / v27

                    if v30.lastV then
                        v40 = (lastV - v30.lastV) / v27
                        local magnitude = v40.Magnitude

                        if 400 < magnitude then
                            v40 *= 400 / magnitude
                        end
                    end

                    v30.lastV = lastV
                    local lastR = v30.lastR
                    local v45, v46 = (lastR:Inverse() * cFrame.Rotation):ToAxisAngle()
                    v41 = lastR:VectorToWorldSpace(v45) * (v46 / v27)
                    local magnitude = v41.Magnitude

                    if 25 < magnitude then
                        v41 *= 25 / magnitude
                    end
                end

                v30.lastP, v30.lastR = worldSpacePoint, cFrame.Rotation
                local vector3 = Vector3.new(v40.X, 0, v40.Z) * (1 / gravity)
                local v49 = v41:Cross(Vector3.new(0, 1, 0))
                local vector32 = vector3 + Vector3.new(v49.X, 0, v49.Z) * 0.06
                local magnitude = vector32.Magnitude

                if 0.42261826174069944 < magnitude then
                    vector32 *= 0.42261826174069944 / magnitude
                end

                local v52 = (vector32 - v30.o) * 191.07554120509002 - v30.v * 6.08212337734984
                local v53 = v30.v + v52 * v27
                v30.v = Vector3.new(v53.X, 0, v53.Z)
                local v54 = v30.o + v30.v * v27
                v30.o = Vector3.new(v54.X, 0, v54.Z)

                if 0.42261826174069944 < v30.o.Magnitude then
                    v30.o = v30.o.Unit * 0.42261826174069944
                    v30.v *= 0.5
                end

                local unit = (Vector3.new(0, 1, 0) + v30.o).Unit
                local v56 = between(cFrame.UpVector, unit)
                local cFrame2 = CFrame.new(worldSpacePoint) * v56 * CFrame.new(-worldSpacePoint) * (cFrame * v36)

                if v31 then
                    v31.C0 = cFrame:ToObjectSpace(cFrame2) * v31.C1
                else
                    v29.CFrame = cFrame2
                end
            end
        else
            v30.lastP = nil
        end
    end
end

function v3.Init()
    --[[
      name: Init
      line: 169
      upvalues:
        hasRun (ref,  index: 1)
        collectionService (copy, index: 2)
        add (copy, index: 3)
        remove (copy, index: 4)
        runService (copy, index: 5)
        step (copy, index: 6)
    ]]
    if hasRun then
        return
    end

    hasRun = true

    for _, flaskLiquid in collectionService:GetTagged("FlaskLiquid") do
        add(flaskLiquid)
    end

    collectionService:GetInstanceAddedSignal("FlaskLiquid"):Connect(add)
    collectionService:GetInstanceRemovedSignal("FlaskLiquid"):Connect(remove)
    runService:BindToRenderStep("TribesSlosh", Enum.RenderPriority.Last.Value, step)
end

function v3.Count()
    --[[
      name: Count
      line: 183
      upvalues:
        v4 (copy, index: 1)
    ]]
    local count = 0

    for _ in v4 do
        count += 1
    end

    return count
end

return v3