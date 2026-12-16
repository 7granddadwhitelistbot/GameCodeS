local workspace = game:GetService("Workspace")
local Ease = require(script.Parent:WaitForChild("Ease"))
local TrailerCut = require(script.Parent.Parent:WaitForChild("TrailerCut"))
local v4 = {}
local cFrame = CFrame.new(0, -4000, 0)
local imageColor3 = Color3.fromRGB(232, 240, 250)
local partList = {}
local v8 = {}
local cframeList = {}

function v4.Build(a10)
    --[[
      name: Build
      line: 28
      upvalues:
        partList (copy, index: 1)
        v8 (copy, index: 2)
        cframeList (copy, index: 3)
        Ease (copy, index: 4)
        imageColor3 (copy, index: 5)
        cFrame (copy, index: 6)
    ]]
    table.clear(partList)
    table.clear(v8)
    table.clear(cframeList)
    local endIndex = not a10.compact and not ((a10.quality or 1) < 1) and 160 or 90
    local snow = Instance.new("Folder")
    snow.Name = "Snow"
    local hash = Ease.hash

    for index = 1, endIndex do
        local imageTransparency
        local flake = Instance.new("Part")
        flake.Name = "Flake"
        flake.Anchored = true
        flake.CanCollide = false
        flake.CanQuery = false
        flake.CanTouch = false
        flake.CastShadow = false
        flake.Transparency = 1
        flake.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
        local v17 = index % 12 == 0
        local v18 = if v17 then 1.3 + 0.8 * hash(index, 11) else 0.5 + 0.45 * hash(index, 11)
        local parent = Instance.new("BillboardGui")
        parent.Size = UDim2.fromScale(v18, v18)
        parent.LightInfluence = 0.35
        parent.Brightness = 1
        parent.MaxDistance = 400
        parent.ResetOnSpawn = false

        local imageLabel = Instance.new("ImageLabel")
        imageLabel.BackgroundTransparency = 1
        imageLabel.Size = UDim2.fromScale(1, 1)
        imageLabel.Image = "rbxassetid://97800992243662"
        imageLabel.ImageColor3 = imageColor3

        if v17 then
            imageTransparency = 0.55
        else
            imageTransparency = 0.05
        end

        imageLabel.ImageTransparency = imageTransparency
        imageLabel.Parent = parent
        parent.Parent = flake
        flake.CFrame = cFrame
        flake.Parent = snow
        partList[index] = flake
        v8[index] = {base = Vector3.new(hash(index, 1) * 72, hash(index, 2) * 46, hash(index, 3) * 72), vel = Vector3.new(0.9 + (0.8 * hash(index, 4)), -(4.6 + (3.2 * hash(index, 5))), 0.3 + (0.6 * hash(index, 6))), sway = 0.5 + (0.9 * hash(index, 7)), phase = hash(index, 8) * 6.283, spin = Vector3.new(hash(index, 9) - 0.5, hash(index, 10) - 0.5, hash(index, 12) - 0.5) * 5}
        cframeList[index] = cFrame
    end

    snow.Parent = a10.root
end

function v4.Count()
    --[[
      name: Count
      line: 77
      upvalues:
        partList (copy, index: 1)
    ]]
    return #partList
end

function v4.Clock(a21: number)
    --[[
      name: Clock
      line: 82
      upvalues:
        Ease (copy, index: 1)
        TrailerCut (copy, index: 2)
    ]]
    local v22 = Ease.seg(a21, 0, TrailerCut.HIT)
    return Ease.still((math.max(a21, 0))) + (((2.4 * v22) * v22) * v22)
end

function v4.render(a23, a24)
    --[[
      name: render
      line: 87
      upvalues:
        partList (copy, index: 1)
        v4 (copy, index: 2)
        Ease (copy, index: 3)
        cframeList (copy, index: 4)
        cFrame (copy, index: 5)
        v8 (copy, index: 6)
        workspace (copy, index: 7)
    ]]
    local endIndex = #partList

    if endIndex == 0 then
        return
    end

    local v26 = v4.Clock(a23)
    local flooredValue = math.floor((endIndex * Ease.smooth(Ease.seg(a23, 0.4, 1))) + 0.5)
    local lookVector = a24.LookVector
    local v29 = a24.Position + Vector3.new(lookVector.X, lookVector.Y * 0.4, lookVector.Z) * 26

    for index = 1, endIndex do
        if flooredValue < index then
            cframeList[index] = cFrame
        else
            local v31 = v8[index]
            local v32 = v31.base + v31.vel * v26
            local v33 = math.sin((v26 * v31.sway) + v31.phase) * 0.9
            local v34 = math.cos(((v26 * v31.sway) * 0.8) + v31.phase) * 0.6
            local v35 = ((v32.X + v33 - v29.X) + 36) % 72 - 36
            local v36 = ((v32.Y - v29.Y) + 23) % 46 - 23
            local v37 = ((v32.Z + v34 - v29.Z) + 36) % 72 - 36
            local v38 = v31.spin * v26
            cframeList[index] = CFrame.new(v29.X + v35, v29.Y + v36, v29.Z + v37) * CFrame.Angles(v38.X, v38.Y, v38.Z)
        end
    end

    workspace:BulkMoveTo(partList, cframeList, Enum.BulkMoveMode.FireCFrameChanged)
end

function v4.Clear()
    --[[
      name: Clear
      line: 114
      upvalues:
        partList (copy, index: 1)
        v8 (copy, index: 2)
        cframeList (copy, index: 3)
    ]]
    table.clear(partList)
    table.clear(v8)
    table.clear(cframeList)
end

return v4