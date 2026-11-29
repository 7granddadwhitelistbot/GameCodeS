local collectionService = game:GetService("CollectionService")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local v4 = {}
local v5 = {X = Vector3.new(1, 0, 0), Y = Vector3.new(0, 1, 0), Z = Vector3.new(0, 0, 1)}

local function add(mapSpin: Instance)
    --[[
      name: add
      line: 19
      upvalues:
        v4 (copy, index: 1)
        v5 (copy, index: 2)
    ]]
    if not mapSpin:IsA("BasePart") or v4[mapSpin] then
        return
    end

    local spinPeriod
    local uppercaseText
    local spinPeriod2 = mapSpin:GetAttribute("SpinPeriod")
    local spinAxis = mapSpin:GetAttribute("SpinAxis")
    local v12 = {base = mapSpin.CFrame}

    if type(spinPeriod2) ~= "number" or not (0 < spinPeriod2) then
        spinPeriod = 9
    else
        spinPeriod = spinPeriod2
    end

    v12.rate = math.tau / spinPeriod

    if type(spinAxis) ~= "string" then
        uppercaseText = "Z"
    else
        uppercaseText = string.upper(spinAxis)
    end

    v12.axis = v5[uppercaseText] or Vector3.new(0, 0, 1)
    v4[mapSpin] = v12
end

collectionService:GetInstanceAddedSignal("MapSpin"):Connect(add)

collectionService:GetInstanceRemovedSignal("MapSpin"):Connect(
    function(mapSpin: Instance)
        --[[
          name: remove
          line: 32
          upvalues:
            v4 (copy, index: 1)
        ]]
        if mapSpin:IsA("BasePart") then
            v4[mapSpin] = nil
        end
    end
)

for _, mapSpin in collectionService:GetTagged("MapSpin") do
    add(mapSpin)
end

runService.RenderStepped:Connect(
    function()
        --[[
          line: 44
          upvalues:
            workspace (copy, index: 1)
            v4 (copy, index: 2)
        ]]
        local camera = workspace.CurrentCamera

        if not camera or next(v4) == nil then
            return
        end

        local position = camera.CFrame.Position
        local timestamp = os.clock()

        for v19, v20 in v4 do
            if v19.Parent then
                if (v20.base.Position - position).Magnitude <= 400 then
                    v19.CFrame = v20.base * CFrame.fromAxisAngle(v20.axis, (timestamp * v20.rate) % math.tau)
                end
            else
                v4[v19] = nil
            end
        end
    end
)