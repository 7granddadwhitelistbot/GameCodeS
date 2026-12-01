local v1 = {}
local image = "rbxasset://textures/ui/traildot.png"
local image2 = "rbxasset://textures/ui/waypoint.png"
local alwaysOnTop = false
local size = UDim2.fromOffset(42, 50)
local sizeOffset = Vector2.new(0, 0.5)
local sizeOffset2 = Vector2.new(0, 1)
local sizeOffset3 = Vector2.new(0, 0.5)
local sizeOffset4 = Vector2.new(0.1, 0.5)
local sizeOffset5 = Vector2.new(-0.1, 0.5)
local size2 = Vector2.new(1.5, 1.5)
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local players = game:GetService("Players")
local tweenService = game:GetService("TweenService")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local localPlayer = players.LocalPlayer

local function CreateWaypointTemplates()
    --[[
      name: CreateWaypointTemplates
      line: 50
      upvalues:
        size2 (ref,  index: 1)
        alwaysOnTop (ref,  index: 2)
        image (ref,  index: 3)
        size (copy, index: 4)
        sizeOffset (copy, index: 5)
        image2 (ref,  index: 6)
        sizeOffset3 (copy, index: 7)
    ]]
    local trailDot = Instance.new("Part")
    trailDot.Size = Vector3.new(1, 1, 1)
    trailDot.Anchored = true
    trailDot.CanCollide = false
    trailDot.Name = "TrailDot"
    trailDot.Transparency = 1

    local trailDotImage = Instance.new("ImageHandleAdornment")
    trailDotImage.Name = "TrailDotImage"
    trailDotImage.Size = size2
    trailDotImage.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    trailDotImage.AlwaysOnTop = alwaysOnTop
    trailDotImage.Image = image
    trailDotImage.Adornee = trailDot
    trailDotImage.Parent = trailDot

    local endWaypoint = Instance.new("Part")
    endWaypoint.Size = Vector3.new(2, 2, 2)
    endWaypoint.Anchored = true
    endWaypoint.CanCollide = false
    endWaypoint.Name = "EndWaypoint"
    endWaypoint.Transparency = 1

    local trailDotImage2 = Instance.new("ImageHandleAdornment")
    trailDotImage2.Name = "TrailDotImage"
    trailDotImage2.Size = size2
    trailDotImage2.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    trailDotImage2.AlwaysOnTop = alwaysOnTop
    trailDotImage2.Image = image
    trailDotImage2.Adornee = endWaypoint
    trailDotImage2.Parent = endWaypoint

    local endWaypointBillboard = Instance.new("BillboardGui")
    endWaypointBillboard.Name = "EndWaypointBillboard"
    endWaypointBillboard.Size = size
    endWaypointBillboard.LightInfluence = 0
    endWaypointBillboard.SizeOffset = sizeOffset
    endWaypointBillboard.AlwaysOnTop = true
    endWaypointBillboard.Adornee = endWaypoint
    endWaypointBillboard.Parent = endWaypoint

    local imageLabel = Instance.new("ImageLabel")
    imageLabel.Image = image2
    imageLabel.BackgroundTransparency = 1
    imageLabel.Size = UDim2.fromScale(1, 1)
    imageLabel.Parent = endWaypointBillboard

    local failureWaypoint = Instance.new("Part")
    failureWaypoint.Size = Vector3.new(2, 2, 2)
    failureWaypoint.Anchored = true
    failureWaypoint.CanCollide = false
    failureWaypoint.Name = "FailureWaypoint"
    failureWaypoint.Transparency = 1

    local trailDotImage3 = Instance.new("ImageHandleAdornment")
    trailDotImage3.Name = "TrailDotImage"
    trailDotImage3.Size = size2
    trailDotImage3.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    trailDotImage3.AlwaysOnTop = alwaysOnTop
    trailDotImage3.Image = image
    trailDotImage3.Adornee = failureWaypoint
    trailDotImage3.Parent = failureWaypoint

    local failureWaypointBillboard = Instance.new("BillboardGui")
    failureWaypointBillboard.Name = "FailureWaypointBillboard"
    failureWaypointBillboard.Size = size
    failureWaypointBillboard.LightInfluence = 0
    failureWaypointBillboard.SizeOffset = sizeOffset3
    failureWaypointBillboard.AlwaysOnTop = true
    failureWaypointBillboard.Adornee = failureWaypoint
    failureWaypointBillboard.Parent = failureWaypoint

    local parent = Instance.new("Frame")
    parent.BackgroundTransparency = 1
    parent.Size = UDim2.new(0, 0, 0, 0)
    parent.Position = UDim2.fromScale(0.5, 1)
    parent.Parent = failureWaypointBillboard

    local imageLabel2 = Instance.new("ImageLabel")
    imageLabel2.Image = image2
    imageLabel2.BackgroundTransparency = 1
    imageLabel2.Position = UDim2.fromOffset(-size.X.Offset / 2, -size.Y.Offset)
    imageLabel2.Size = size
    imageLabel2.Parent = parent

    return trailDot, endWaypoint, failureWaypoint
end

local waypointTemplates, v31, v32 = CreateWaypointTemplates()

local function getTrailDotParent()
    --[[
      name: getTrailDotParent
      line: 134
      upvalues:
        workspace (copy, index: 1)
    ]]
    local camera = workspace.CurrentCamera
    local clickToMoveDisplay = camera:FindFirstChild("ClickToMoveDisplay")
    if not clickToMoveDisplay then
        clickToMoveDisplay = Instance.new("Model")
        clickToMoveDisplay.Name = "ClickToMoveDisplay"
        clickToMoveDisplay.Parent = camera
    end

    return clickToMoveDisplay
end

local function placePathWaypoint(a37, a38)
    --[[
      name: placePathWaypoint
      line: 145
      upvalues:
        raycastParams (copy, index: 1)
        workspace (copy, index: 2)
        localPlayer (copy, index: 3)
    ]]
    raycastParams.FilterDescendantsInstances = {workspace.CurrentCamera, localPlayer.Character}

    if const raycastResult = workspace:Raycast(a38 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), raycastParams) then
        a37.CFrame = CFrame.lookAlong(raycastResult.Position, raycastResult.Normal)
        local camera = workspace.CurrentCamera
        local clickToMoveDisplay = camera:FindFirstChild("ClickToMoveDisplay")
        if not clickToMoveDisplay then
            clickToMoveDisplay = Instance.new("Model")
            clickToMoveDisplay.Name = "ClickToMoveDisplay"
            clickToMoveDisplay.Parent = camera
        end

        a37.Parent = clickToMoveDisplay
    end
end

local Class = {}
Class.__index = Class

function Class.Destroy(self)
    --[[
      name: Destroy
      line: 158
    ]]
    self.DisplayModel:Destroy()
end

function Class.NewDisplayModel(self, a45)
    --[[
      name: NewDisplayModel
      line: 162
      upvalues:
        waypointTemplates (ref,  index: 1)
        placePathWaypoint (copy, index: 2)
    ]]
    local waypointTemplates2 = waypointTemplates:Clone()
    placePathWaypoint(waypointTemplates2, a45)

    return waypointTemplates2
end

function Class.new(a47, closestWayPoint)
    --[[
      name: new
      line: 168
      upvalues:
        Class (copy, index: 1)
    ]]
    local v49 = setmetatable({}, Class)
    v49.DisplayModel = v49:NewDisplayModel(a47)
    v49.ClosestWayPoint = closestWayPoint
    return v49
end

local Class2 = {}
Class2.__index = Class2

function Class2.Destroy(self)
    --[[
      name: Destroy
      line: 180
    ]]
    self.Destroyed = true
    self.Tween:Cancel()
    self.DisplayModel:Destroy()
end

function Class2.NewDisplayModel(self, a53)
    --[[
      name: NewDisplayModel
      line: 186
      upvalues:
        v31 (ref,  index: 1)
        placePathWaypoint (copy, index: 2)
    ]]
    local v54 = v31:Clone()
    placePathWaypoint(v54, a53)

    return v54
end

function Class2.CreateTween(self)
    --[[
      name: CreateTween
      line: 192
      upvalues:
        tweenService (copy, index: 1)
        sizeOffset2 (copy, index: 2)
    ]]
    local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, true)
    local tween = tweenService:Create(self.DisplayModel.EndWaypointBillboard, tweenInfo, {SizeOffset = sizeOffset2})
    tween:Play()

    return tween
end

function Class2.TweenInFrom(self, a59)
    --[[
      name: TweenInFrom
      line: 203
      upvalues:
        tweenService (copy, index: 1)
    ]]
    local position = self.DisplayModel.Position
    local v61 = a59 - position
    self.DisplayModel.EndWaypointBillboard.StudsOffset = Vector3.new(0, v61.Y, 0)
    local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local tween = tweenService:Create(self.DisplayModel.EndWaypointBillboard, tweenInfo, {StudsOffset = Vector3.new(0, 0, 0)})
    tween:Play()

    return tween
end

function Class2.new(a64, closestWayPoint, a66)
    --[[
      name: new
      line: 214
      upvalues:
        Class2 (copy, index: 1)
    ]]
    local v67 = setmetatable({}, Class2)
    v67.DisplayModel = v67:NewDisplayModel(a64)
    v67.Destroyed = false

    if not a66 or not (5 < (a66 - a64).Magnitude) then
        v67.Tween = v67:CreateTween()
    else
        v67.Tween = v67:TweenInFrom(a66)

        coroutine.wrap(
            function()
                --[[
                  line: 221
                  upvalues:
                    v67 (copy, index: 1)
                ]]
                v67.Tween.Completed:Wait()

                if not v67.Destroyed then
                    v67.Tween = v67:CreateTween()
                end
            end
        )()
    end

    v67.ClosestWayPoint = closestWayPoint

    return v67
end

local Class3 = {}
Class3.__index = Class3

function Class3.Hide(self)
    --[[
      name: Hide
      line: 238
    ]]
    self.DisplayModel.Parent = nil
end

function Class3.Destroy(self)
    --[[
      name: Destroy
      line: 242
    ]]
    self.DisplayModel:Destroy()
end

function Class3.NewDisplayModel(self, a72)
    --[[
      name: NewDisplayModel
      line: 246
      upvalues:
        v32 (ref,  index: 1)
        placePathWaypoint (copy, index: 2)
        raycastParams (copy, index: 3)
        workspace (copy, index: 4)
        localPlayer (copy, index: 5)
    ]]
    local v73 = v32:Clone()
    placePathWaypoint(v73, a72)
    raycastParams.FilterDescendantsInstances = {workspace.CurrentCamera, localPlayer.Character}

    if const raycastResult = workspace:Raycast(a72 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), raycastParams) then
        v73.CFrame = CFrame.lookAlong(raycastResult.Position, raycastResult.Normal)
        local camera = workspace.CurrentCamera
        local clickToMoveDisplay = camera:FindFirstChild("ClickToMoveDisplay")
        if not clickToMoveDisplay then
            clickToMoveDisplay = Instance.new("Model")
            clickToMoveDisplay.Name = "ClickToMoveDisplay"
            clickToMoveDisplay.Parent = camera
        end

        v73.Parent = clickToMoveDisplay
    end

    return v73
end

function Class3.RunFailureTween(self)
    --[[
      name: RunFailureTween
      line: 259
      upvalues:
        tweenService (copy, index: 1)
        sizeOffset4 (copy, index: 2)
        sizeOffset5 (copy, index: 3)
        sizeOffset3 (copy, index: 4)
    ]]
    wait(0.125)
    local tweenInfo = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local tween = tweenService:Create(self.DisplayModel.FailureWaypointBillboard, tweenInfo, {SizeOffset = sizeOffset4})
    tween:Play()
    tweenService:Create(self.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo, {Rotation = 10}):Play()
    tween.Completed:wait()
    local tweenInfo2 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true)
    local tween2 = tweenService:Create(self.DisplayModel.FailureWaypointBillboard, tweenInfo2, {SizeOffset = sizeOffset5})
    tween2:Play()
    local tweenInfo3 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true)
    local tween3 = tweenService:Create(self.DisplayModel.FailureWaypointBillboard.Frame.ImageLabel, tweenInfo3, {ImageColor3 = Color3.new(0.75, 0.75, 0.75)})
    tween3:Play()
    local tween4 = tweenService:Create(self.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo3, {Rotation = -10})
    tween4:Play()
    tween2.Completed:wait()
    local tweenInfo4 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local tween5 = tweenService:Create(self.DisplayModel.FailureWaypointBillboard, tweenInfo4, {SizeOffset = sizeOffset3})
    tween5:Play()
    tweenService:Create(self.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo4, {Rotation = 0}):Play()
    tween5.Completed:wait()
    wait(0.125)
end

function Class3.new(a87)
    --[[
      name: new
      line: 330
      upvalues:
        Class3 (copy, index: 1)
    ]]
    local v88 = setmetatable({}, Class3)
    v88.DisplayModel = v88:NewDisplayModel(a87)
    return v88
end

local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://2874840706"
local v90 = nil

local function getFailureAnimationTrack(a92)
    --[[
      name: getFailureAnimationTrack
      line: 344
      upvalues:
        v90 (ref,  index: 1)
        animation (copy, index: 2)
    ]]
    if a92 == nil then
        return v90
    end

    v90 = a92:LoadAnimation(animation)
    assert(v90, "")
    v90.Priority = Enum.AnimationPriority.Action
    v90.Looped = false

    return v90
end

local function findPlayerHumanoid()
    --[[
      name: findPlayerHumanoid
      line: 355
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    if const character = localPlayer.Character then
        return character:FindFirstChildOfClass("Humanoid")
    end
end

local function createTrailDots(a96, a97)
    --[[
      name: createTrailDots
      line: 362
      upvalues:
        Class (copy, index: 1)
        Class2 (copy, index: 2)
    ]]
    local v98 = {}
    local writeIndex = 1

    for index = 1, #a96 - 1 do
        local v101 = (a96[index].Position - a96[#a96].Position).Magnitude < 3
        local v102 = index % 2 == 0 and not v101
        if v102 then
            v98[writeIndex] = Class.new(a96[index].Position, index)
            writeIndex += 1
        end
    end

    table.insert(v98, (Class2.new(a96[#a96].Position, #a96, a97)))
    local v103 = {}
    local writeIndex2 = 1

    for index = #v98, 1, -1 do
        v103[writeIndex2] = v98[index]
        writeIndex2 += 1
    end

    return v103
end

local function getTrailDotScale(a107, a108)
    --[[
      name: getTrailDotScale
      line: 387
    ]]
    return a108 * (((math.clamp(a107 - 10, 0, 90) / 90) * 1.5) + 1)
end

local count = 0

function v1.CreatePathDisplay(a110, a111)
    --[[
      name: CreatePathDisplay
      line: 396
      upvalues:
        count (ref,  index: 1)
        createTrailDots (copy, index: 2)
        runService (copy, index: 3)
        workspace (copy, index: 4)
        size2 (ref,  index: 5)
    ]]
    count += 1
    local trailDots = createTrailDots(a110, a111)

    local function removePathBeforePoint(a114)
        --[[
          name: removePathBeforePoint
          line: 400
          upvalues:
            trailDots (copy, index: 1)
        ]]
        for trailDotKey = #trailDots, 1, -1 do
            local trailDot = trailDots[trailDotKey]

            if not (trailDot.ClosestWayPoint <= a114) then
                break
            end

            trailDot:Destroy()
            trailDots[trailDotKey] = nil
        end
    end

    local name = "ClickToMoveResizeTrail" .. count

    local function resizeTrailDots()
        --[[
          name: resizeTrailDots
          line: 414
          upvalues:
            trailDots (copy, index: 1)
            runService (copy, index: 2)
            name (copy, index: 3)
            workspace (copy, index: 4)
            size2 (ref,  index: 5)
        ]]
        if #trailDots == 0 then
            runService:UnbindFromRenderStep(name)
            return
        end

        local position = workspace.CurrentCamera.CFrame.Position

        for trailDotKey = 1, #trailDots do
            if const trailDotImage = trailDots[trailDotKey].DisplayModel:FindFirstChild("TrailDotImage") then
                trailDotImage.Size = size2 * (((math.clamp((trailDots[trailDotKey].DisplayModel.Position - position).Magnitude - 10, 0, 90) / 90) * 1.5) + 1)
            end
        end
    end

    runService:BindToRenderStep(name, Enum.RenderPriority.Camera.Value - 1, resizeTrailDots)

    return function()
        --[[
          name: removePath
          line: 430
          upvalues:
            removePathBeforePoint (copy, index: 1)
            a110 (copy, index: 2)
        ]]
        removePathBeforePoint(#a110)
    end, removePathBeforePoint
end

local class = nil

function v1.DisplayFailureWaypoint(a123)
    --[[
      name: DisplayFailureWaypoint
      line: 438
      upvalues:
        class (ref,  index: 1)
        Class3 (copy, index: 2)
    ]]
    if class then
        class:Hide()
    end

    local class2 = Class3.new(a123)
    class = class2

    coroutine.wrap(
        function()
            --[[
              line: 444
              upvalues:
                class2 (ref, index: 1)
            ]]
            class2:RunFailureTween()
            class2:Destroy()
            class2 = nil
        end
    )()
end

function v1.CreateEndWaypoint(a125)
    --[[
      name: CreateEndWaypoint
      line: 451
      upvalues:
        Class2 (copy, index: 1)
    ]]
    return Class2.new(a125)
end

function v1.PlayFailureAnimation()
    --[[
      name: PlayFailureAnimation
      line: 455
      upvalues:
        localPlayer (copy, index: 1)
        v90 (ref,  index: 2)
        animation (copy, index: 3)
    ]]
    local humanoid = if const character = localPlayer.Character then character:FindFirstChildOfClass("Humanoid") else nil

    if humanoid then
        local v128

        if humanoid ~= nil then
            v90 = humanoid:LoadAnimation(animation)
            assert(v90, "")
            v90.Priority = Enum.AnimationPriority.Action
            v90.Looped = false
            v128 = v90
        else
            v128 = v90
        end

        v128:Play()
    end
end

function v1.CancelFailureAnimation()
    --[[
      name: CancelFailureAnimation
      line: 463
      upvalues:
        v90 (ref, index: 1)
    ]]
    if v90 ~= nil and v90.IsPlaying then
        v90:Stop()
    end
end

function v1.SetWaypointTexture(waypointTexture)
    --[[
      name: SetWaypointTexture
      line: 469
      upvalues:
        image (ref,  index: 1)
        waypointTemplates (ref,  index: 2)
        v31 (ref,  index: 3)
        v32 (ref,  index: 4)
        CreateWaypointTemplates (copy, index: 5)
    ]]
    image = waypointTexture
    waypointTemplates, v31, v32 = CreateWaypointTemplates()
end

function v1.GetWaypointTexture()
    --[[
      name: GetWaypointTexture
      line: 474
      upvalues:
        image (ref, index: 1)
    ]]
    return image
end

function v1.SetWaypointRadius(a130: number)
    --[[
      name: SetWaypointRadius
      line: 478
      upvalues:
        size2 (ref,  index: 1)
        waypointTemplates (ref,  index: 2)
        v31 (ref,  index: 3)
        v32 (ref,  index: 4)
        CreateWaypointTemplates (copy, index: 5)
    ]]
    size2 = Vector2.new(a130, a130)
    waypointTemplates, v31, v32 = CreateWaypointTemplates()
end

function v1.GetWaypointRadius()
    --[[
      name: GetWaypointRadius
      line: 483
      upvalues:
        size2 (ref, index: 1)
    ]]
    return size2.X
end

function v1.SetEndWaypointTexture(endWaypointTexture)
    --[[
      name: SetEndWaypointTexture
      line: 487
      upvalues:
        image2 (ref,  index: 1)
        waypointTemplates (ref,  index: 2)
        v31 (ref,  index: 3)
        v32 (ref,  index: 4)
        CreateWaypointTemplates (copy, index: 5)
    ]]
    image2 = endWaypointTexture
    waypointTemplates, v31, v32 = CreateWaypointTemplates()
end

function v1.GetEndWaypointTexture()
    --[[
      name: GetEndWaypointTexture
      line: 492
      upvalues:
        image2 (ref, index: 1)
    ]]
    return image2
end

function v1.SetWaypointsAlwaysOnTop(waypointsAlwaysOnTop)
    --[[
      name: SetWaypointsAlwaysOnTop
      line: 496
      upvalues:
        alwaysOnTop (ref,  index: 1)
        waypointTemplates (ref,  index: 2)
        v31 (ref,  index: 3)
        v32 (ref,  index: 4)
        CreateWaypointTemplates (copy, index: 5)
    ]]
    alwaysOnTop = waypointsAlwaysOnTop
    waypointTemplates, v31, v32 = CreateWaypointTemplates()
end

function v1.GetWaypointsAlwaysOnTop()
    --[[
      name: GetWaypointsAlwaysOnTop
      line: 501
      upvalues:
        alwaysOnTop (ref, index: 1)
    ]]
    return alwaysOnTop
end

return v1