local success, isUserFeatureEnabled = pcall(
    function()
        --[[
          line: 10
        ]]
        return UserSettings():IsUserFeatureEnabled("UserExcludeNonCollidableForPathfinding")
    end
)
local isUserFeatureEnabled2 = success and isUserFeatureEnabled
local success2, isUserFeatureEnabled3 = pcall(
    function()
        --[[
          line: 17
        ]]
        return UserSettings():IsUserFeatureEnabled("UserClickToMoveSupportAgentCanClimb2")
    end
)
local isUserFeatureEnabled4 = success2 and isUserFeatureEnabled3
local userInputService = game:GetService("UserInputService")
local pathfindingService = game:GetService("PathfindingService")
local players = game:GetService("Players")
local _ = game:GetService("Debris")
local workspace = game:GetService("Workspace")
local collectionService = game:GetService("CollectionService")
local guiService = game:GetService("GuiService")
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local v15 = CommonUtils.get("FlagUtil")
local userFlag = v15.getUserFlag("UserPSIASClickToMoveRelaxTeleport")
local userFlag2 = v15.getUserFlag("UserPlayerScriptsRefactor2")
local userFlag3 = v15.getUserFlag("UserDoubleJumpButtonFix")
local characterContext = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CharacterContext")
local clickToMoveAction = characterContext:WaitForChild("ClickToMoveAction")
local clickToMovePositionAction = characterContext:WaitForChild("ClickToMovePositionAction")
local v22 = true
local v23 = true
local v24 = false
local v25 = 1
local v26 = 8
local localPlayer = players.LocalPlayer
local ClickToMoveDisplay = require(script.Parent:WaitForChild("ClickToMoveDisplay"))
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local v30 = {}

local function findPlayerHumanoid(key)
    --[[
      name: findPlayerHumanoid
      line: 66
      upvalues:
        v30 (copy, index: 1)
    ]]
    local character = key and key.Character
    if not character then
        return
    elseif const v34 = v30[key] then
        if v34.Parent == character then
            return v34
        end
    end

    v30[key] = nil
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        v30[key] = humanoid
    end

    return humanoid
end

local v36 = nil
local v37 = nil
local rbxScriptConnection = nil
local rbxScriptConnection2 = nil

local function GetCharacter()
    --[[
      name: GetCharacter
      line: 90
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    return localPlayer and localPlayer.Character
end

local function UpdateIgnoreTag(a42)
    --[[
      name: UpdateIgnoreTag
      line: 94
      upvalues:
        v37 (ref,  index: 1)
        rbxScriptConnection (ref,  index: 2)
        rbxScriptConnection2 (ref,  index: 3)
        v36 (ref,  index: 4)
        localPlayer (copy, index: 5)
        collectionService (copy, index: 6)
    ]]
    if a42 == v37 then
        return
    end

    if rbxScriptConnection then
        rbxScriptConnection:Disconnect()
        rbxScriptConnection = nil
    end

    if rbxScriptConnection2 then
        rbxScriptConnection2:Disconnect()
        rbxScriptConnection2 = nil
    end

    v37 = a42
    v36 = {[1] = localPlayer and localPlayer.Character}

    if v37 ~= nil then
        local tagged = collectionService:GetTagged(v37)

        for _, instance in ipairs(tagged) do
            table.insert(v36, instance)
        end

        rbxScriptConnection = collectionService:GetInstanceAddedSignal(v37):Connect(
            function(instance: Instance)
                --[[
                  line: 114
                  upvalues:
                    v36 (ref, index: 1)
                ]]
                table.insert(v36, instance)
            end
        )

        rbxScriptConnection2 = collectionService:GetInstanceRemovedSignal(v37):Connect(
            function(instance: Instance)
                --[[
                  line: 118
                  upvalues:
                    v36 (ref, index: 1)
                ]]
                for index = 1, #v36 do
                    if v36[index] == instance then
                        v36[index] = v36[#v36]
                        table.remove(v36)

                        return
                    end
                end
            end
        )
    end
end

local function getIgnoreList()
    --[[
      name: getIgnoreList
      line: 130
      upvalues:
        v36 (ref,  index: 1)
        localPlayer (copy, index: 2)
    ]]
    if v36 then
        return v36
    end

    v36 = {}
    assert(v36, "")
    table.insert(v36, (localPlayer and localPlayer.Character))

    return v36
end

local function minV(a51, a52)
    --[[
      name: minV
      line: 140
    ]]
    return (Vector3.new(math.min(a51.X, a52.X), math.min(a51.Y, a52.Y), (math.min(a51.Z, a52.Z))))
end

local function maxV(a54, a55)
    --[[
      name: maxV
      line: 143
    ]]
    return (Vector3.new(math.max(a54.X, a55.X), math.max(a54.Y, a55.Y), (math.max(a54.Z, a55.Z))))
end

local function getCollidableExtentsSize(character: Instance?)
    --[[
      name: getCollidableExtentsSize
      line: 146
    ]]
    if character == nil or character.PrimaryPart == nil then
        return
    end

    assert(character, "")
    assert(character.PrimaryPart, "")
    local v58 = character.PrimaryPart.CFrame:Inverse()
    local vector3 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
    local vector32 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))

    for _, descendant in pairs(character:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.CanCollide then
            local v63 = v58 * descendant.CFrame
            local vector33 = Vector3.new(descendant.Size.X / 2, descendant.Size.Y / 2, descendant.Size.Z / 2)
            local v65 = {
                Vector3.new(vector33.X, vector33.Y, vector33.Z),
                Vector3.new(vector33.X, vector33.Y, -vector33.Z),
                Vector3.new(vector33.X, -vector33.Y, vector33.Z),
                Vector3.new(vector33.X, -vector33.Y, -vector33.Z),
                Vector3.new(-vector33.X, vector33.Y, vector33.Z),
                Vector3.new(-vector33.X, vector33.Y, -vector33.Z),
                Vector3.new(-vector33.X, -vector33.Y, vector33.Z),
                (Vector3.new(-vector33.X, -vector33.Y, -vector33.Z))
            }

            for _, vector34 in ipairs(v65) do
                local v68 = v63 * vector34
                local vector35 = vector3
                vector3 = Vector3.new(math.min(vector35.X, v68.X), math.min(vector35.Y, v68.Y), (math.min(vector35.Z, v68.Z)))
                local vector36 = vector32
                vector32 = Vector3.new(math.max(vector36.X, v68.X), math.max(vector36.Y, v68.Y), (math.max(vector36.Z, v68.Z)))
            end
        end
    end

    local vector37 = vector32 - vector3

    if not (vector37.X < 0) and not (vector37.Y < 0) and not (vector37.Z < 0) then
        return vector37
    end

    return nil
end

local function Pather(a73, targetSurfaceNormal, a75)
    --[[
      name: Pather
      line: 185
      upvalues:
        v24 (ref,  index: 1)
        localPlayer (copy, index: 2)
        v30 (copy, index: 3)
        v25 (ref,  index: 4)
        isUserFeatureEnabled2 (copy, index: 5)
        getCollidableExtentsSize (copy, index: 6)
        isUserFeatureEnabled4 (copy, index: 7)
        pathfindingService (copy, index: 8)
        v22 (ref,  index: 9)
        ClickToMoveDisplay (copy, index: 10)
        v26 (ref,  index: 11)
        userFlag (copy, index: 12)
        raycastParams (copy, index: 13)
        v36 (ref,  index: 14)
        workspace (copy, index: 15)
    ]]
    local directPath, directPath2
    local v78
    local filterDescendantsInstances
    local v80 = {}

    if a75 == nil then
        directPath = v24
        directPath2 = true
    else
        directPath2, directPath = a75, a75
    end

    v80.Cancelled = false
    v80.Started = false
    v80.Finished = Instance.new("BindableEvent")
    v80.PathFailed = Instance.new("BindableEvent")
    v80.PathComputing = false
    v80.PathComputed = false
    v80.OriginalTargetPoint = a73
    v80.TargetPoint = a73
    v80.TargetSurfaceNormal = targetSurfaceNormal
    v80.DiedConn = nil
    v80.SeatedConn = nil
    v80.BlockedConn = nil
    v80.TeleportedConn = nil
    v80.CurrentPoint = 0
    v80.HumanoidOffsetFromPath = Vector3.new(0, 0, 0)
    v80.CurrentWaypointPosition = nil
    v80.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
    v80.CurrentWaypointPlaneDistance = 0
    v80.CurrentWaypointNeedsJump = false
    v80.CurrentHumanoidPosition = Vector3.new(0, 0, 0)
    v80.CurrentHumanoidVelocity = 0
    v80.NextActionMoveDirection = Vector3.new(0, 0, 0)
    v80.NextActionJump = false
    v80.Timeout = 0
    local localPlayer2 = localPlayer
    local instance = localPlayer2
    instance = localPlayer and localPlayer2.Character

    if instance then
        local v83 = v30[localPlayer2]

        if v83 and v83.Parent == instance then
            v78 = v83
        else
            v30[localPlayer2] = nil
            local humanoid = instance:FindFirstChildOfClass("Humanoid")
            if humanoid then
                v30[localPlayer2] = humanoid
            end

            v78 = humanoid
        end
    else
        v78 = nil
    end

    v80.Humanoid = v78
    v80.OriginPoint = nil
    v80.AgentCanFollowPath = false
    v80.DirectPath = false
    v80.DirectPathRiseFirst = false
    v80.stopTraverseFunc = nil
    v80.setPointFunc = nil
    v80.pointList = nil

    if const rootPart = v80.Humanoid and v80.Humanoid.RootPart then
        v80.OriginPoint = rootPart.CFrame.Position
        local agentRadius = 2
        local agentHeight = 5
        local agentCanJump = true
        local seatPart = v80.Humanoid.SeatPart

        if seatPart and seatPart:IsA("VehicleSeat") then
            if const firstAncestorOfClass = seatPart:FindFirstAncestorOfClass("Model") then
                local primaryPart = firstAncestorOfClass.PrimaryPart
                firstAncestorOfClass.PrimaryPart = seatPart

                if directPath2 then
                    local extentsSize = firstAncestorOfClass:GetExtentsSize()
                    agentRadius = v25 * 0.5 * math.sqrt(extentsSize.X * extentsSize.X + (extentsSize.Z * extentsSize.Z))
                    agentHeight = v25 * extentsSize.Y
                    agentCanJump = false
                    v80.AgentCanFollowPath = true
                    v80.DirectPath = directPath2
                end

                firstAncestorOfClass.PrimaryPart = primaryPart
            end
        else
            local vector3 = nil

            if isUserFeatureEnabled2 then
                local character = localPlayer and localPlayer.Character
                if character ~= nil then
                    vector3 = getCollidableExtentsSize(character)
                end
            end

            if vector3 == nil then
                local character = localPlayer and localPlayer.Character
                vector3 = character:GetExtentsSize()
            end

            assert(vector3, "")
            agentRadius = v25 * 0.5 * math.sqrt(vector3.X * vector3.X + (vector3.Z * vector3.Z))
            agentHeight = v25 * vector3.Y
            agentCanJump = 0 < v80.Humanoid.JumpPower
            v80.AgentCanFollowPath = true
            v80.DirectPath = directPath
            v80.DirectPathRiseFirst = v80.Humanoid.Sit
        end

        if isUserFeatureEnabled4 then
            v80.pathResult = pathfindingService:CreatePath({AgentCanClimb = true, AgentRadius = agentRadius, AgentHeight = agentHeight, AgentCanJump = agentCanJump})
        else
            v80.pathResult = pathfindingService:CreatePath({AgentRadius = agentRadius, AgentHeight = agentHeight, AgentCanJump = agentCanJump})
        end
    end

    function v80.Cleanup(a96)
        --[[
          name: Cleanup
          line: 314
          upvalues:
            v80 (copy, index: 1)
        ]]
        if v80.stopTraverseFunc then
            v80.stopTraverseFunc()
            v80.stopTraverseFunc = nil
        end

        if v80.BlockedConn then
            v80.BlockedConn:Disconnect()
            v80.BlockedConn = nil
        end

        if v80.DiedConn then
            v80.DiedConn:Disconnect()
            v80.DiedConn = nil
        end

        if v80.SeatedConn then
            v80.SeatedConn:Disconnect()
            v80.SeatedConn = nil
        end

        if v80.TeleportedConn then
            v80.TeleportedConn:Disconnect()
            v80.TeleportedConn = nil
        end

        v80.Started = false
    end

    function v80.Cancel(a97)
        --[[
          name: Cancel
          line: 343
          upvalues:
            v80 (copy, index: 1)
        ]]
        v80.Cancelled = true
        v80:Cleanup()
    end

    function v80.IsActive(a98)
        --[[
          name: IsActive
          line: 348
          upvalues:
            v80 (copy, index: 1)
        ]]
        return v80.AgentCanFollowPath and v80.Started and not v80.Cancelled
    end

    function v80.OnPathInterrupted(a99)
        --[[
          name: OnPathInterrupted
          line: 352
          upvalues:
            v80 (copy, index: 1)
        ]]
        v80.Cancelled = true
        v80:OnPointReached(false)
    end

    function v80.ComputePath(a100)
        --[[
          name: ComputePath
          line: 358
          upvalues:
            v80 (copy, index: 1)
        ]]
        if v80.OriginPoint then
            if v80.PathComputed or v80.PathComputing then
                return
            end

            v80.PathComputing = true

            if v80.AgentCanFollowPath then
                if v80.DirectPath then
                    local pathWaypoint = PathWaypoint.new(v80.OriginPoint, Enum.PathWaypointAction.Walk)
                    local newPathWaypoint = PathWaypoint.new
                    local targetPoint = v80.TargetPoint
                    local v104 = v80.DirectPathRiseFirst and Enum.PathWaypointAction.Jump
                        or Enum.PathWaypointAction.Walk
                    v80.pointList = {pathWaypoint, newPathWaypoint(targetPoint, v104)}
                    v80.PathComputed = true
                else
                    v80.pathResult:ComputeAsync(v80.OriginPoint, v80.TargetPoint)
                    v80.pointList = v80.pathResult:GetWaypoints()
                    v80.BlockedConn = v80.pathResult.Blocked:Connect(
                        function(a105)
                            --[[
                              line: 377
                              upvalues:
                                v80 (copy, index: 1)
                            ]]
                            v80:OnPathBlocked(a105)
                        end
                    )
                    v80.PathComputed = v80.pathResult.Status == Enum.PathStatus.Success
                end
            end

            v80.PathComputing = false
        end
    end

    function v80.IsValidPath(a106)
        --[[
          name: IsValidPath
          line: 387
          upvalues:
            v80 (copy, index: 1)
        ]]
        v80:ComputePath()
        return v80.PathComputed and v80.AgentCanFollowPath
    end

    v80.Recomputing = false

    function v80.OnPathBlocked(a107, a108)
        --[[
          name: OnPathBlocked
          line: 393
          upvalues:
            v80 (copy, index: 1)
            v22 (ref,  index: 2)
            ClickToMoveDisplay (copy, index: 3)
        ]]
        if not (v80.CurrentPoint <= a108) or v80.Recomputing then
            return
        end

        v80.Recomputing = true

        if v80.stopTraverseFunc then
            v80.stopTraverseFunc()
            v80.stopTraverseFunc = nil
        end

        v80.OriginPoint = v80.Humanoid.RootPart.CFrame.Position
        v80.pathResult:ComputeAsync(v80.OriginPoint, v80.TargetPoint)
        v80.pointList = v80.pathResult:GetWaypoints()

        if 0 < #v80.pointList then
            v80.HumanoidOffsetFromPath = v80.pointList[1].Position - v80.OriginPoint
        end

        v80.PathComputed = v80.pathResult.Status == Enum.PathStatus.Success

        if v22 then
            local stopTraverseFunc, setPointFunc = ClickToMoveDisplay.CreatePathDisplay(v80.pointList)
            v80.stopTraverseFunc = stopTraverseFunc
            v80.setPointFunc = setPointFunc
        end

        if v80.PathComputed then
            v80.CurrentPoint = 1
            v80:OnPointReached(true)
        else
            v80.PathFailed:Fire()
            v80:Cleanup()
        end

        v80.Recomputing = false
    end

    function v80.OnRenderStepped(a111, a112)
        --[[
          name: OnRenderStepped
          line: 429
          upvalues:
            v80 (copy, index: 1)
            v26 (ref,  index: 2)
        ]]
        if v80.Started and not v80.Cancelled then
            v80.Timeout += a112

            if v26 < v80.Timeout then
                v80:OnPointReached(false)
                return
            end

            v80.CurrentHumanoidPosition = v80.Humanoid.RootPart.Position + v80.HumanoidOffsetFromPath
            v80.CurrentHumanoidVelocity = v80.Humanoid.RootPart.Velocity

            while v80.Started and v80:IsCurrentWaypointReached() do
                v80:OnPointReached(true)
            end

            if v80.Started then
                v80.NextActionMoveDirection = v80.CurrentWaypointPosition - v80.CurrentHumanoidPosition

                if not (1e-06 < v80.NextActionMoveDirection.Magnitude) then
                    v80.NextActionMoveDirection = Vector3.new(0, 0, 0)
                else
                    v80.NextActionMoveDirection = v80.NextActionMoveDirection.Unit
                end

                if v80.CurrentWaypointNeedsJump then
                    v80.NextActionJump = true
                    v80.CurrentWaypointNeedsJump = false

                    return
                end

                v80.NextActionJump = false
            end
        end
    end

    function v80.IsCurrentWaypointReached(a113)
        --[[
          name: IsCurrentWaypointReached
          line: 467
          upvalues:
            v80 (copy, index: 1)
        ]]
        local v114 = v80.CurrentWaypointPlaneNormal == Vector3.new(0, 0, 0)
            or v80.CurrentWaypointPlaneNormal:Dot(v80.CurrentHumanoidPosition) - v80.CurrentWaypointPlaneDistance < math.max(1, 0.0625 * -v80.CurrentWaypointPlaneNormal:Dot(v80.CurrentHumanoidVelocity))
        if v114 then
            v80.CurrentWaypointPosition = nil
            v80.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
            v80.CurrentWaypointPlaneDistance = 0
        end

        return v114
    end

    function v80.OnPointReached(a115, a116)
        --[[
          name: OnPointReached
          line: 494
          upvalues:
            v80 (copy, index: 1)
        ]]
        if not a116 or v80.Cancelled then
            v80.PathFailed:Fire()
            v80:Cleanup()

            return
        end

        if v80.setPointFunc then
            v80.setPointFunc(v80.CurrentPoint)
        end

        local v117 = v80.CurrentPoint + 1

        if #v80.pointList < v117 then
            if v80.stopTraverseFunc then
                v80.stopTraverseFunc()
            end

            v80.Finished:Fire()
            v80:Cleanup()

            return
        end

        local v118 = v80.pointList[v80.CurrentPoint]
        local v119 = v80.pointList[v117]
        local state = v80.Humanoid:GetState()

        if state == Enum.HumanoidStateType.FallingDown
            or state == Enum.HumanoidStateType.Freefall
            or (state == Enum.HumanoidStateType.Jumping)
        then
            local v121 = v119.Action == Enum.PathWaypointAction.Jump

            if not v121 and 1 < v80.CurrentPoint then
                local v122 = v80.pointList[v80.CurrentPoint - 1]
                local v123 = v118.Position - v122.Position
                local v124 = v119.Position - v118.Position
                local unit = Vector2.new(v123.x, v123.z).Unit
                v121 = unit:Dot(Vector2.new(v124.x, v124.z).Unit) < 0.996
            end

            if v121 then
                v80.Humanoid.FreeFalling:Wait()
                wait(0.1)
            end
        end

        v80:MoveToNextWayPoint(v118, v119, v117)
    end

    function v80.MoveToNextWayPoint(a126, a127, a128, currentPoint)
        --[[
          name: MoveToNextWayPoint
          line: 556
          upvalues:
            v80 (copy, index: 1)
            isUserFeatureEnabled4 (copy, index: 2)
        ]]
        v80.CurrentWaypointPlaneNormal = a127.Position - a128.Position

        if not isUserFeatureEnabled4 or a128.Label ~= "Climb" then
            v80.CurrentWaypointPlaneNormal = Vector3.new(v80.CurrentWaypointPlaneNormal.X, 0, v80.CurrentWaypointPlaneNormal.Z)
        end

        if not (1e-06 < v80.CurrentWaypointPlaneNormal.Magnitude) then
            v80.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
            v80.CurrentWaypointPlaneDistance = 0
        else
            v80.CurrentWaypointPlaneNormal = v80.CurrentWaypointPlaneNormal.Unit
            v80.CurrentWaypointPlaneDistance = v80.CurrentWaypointPlaneNormal:Dot(a128.Position)
        end

        v80.CurrentWaypointNeedsJump = a128.Action == Enum.PathWaypointAction.Jump
        v80.CurrentWaypointPosition = a128.Position
        v80.CurrentPoint = currentPoint
        v80.Timeout = 0
    end

    function v80.Start(a130, a131)
        --[[
          name: Start
          line: 589
          upvalues:
            v80 (copy, index: 1)
            ClickToMoveDisplay (copy, index: 2)
            v22 (ref,  index: 3)
            userFlag (copy, index: 4)
        ]]
        if not v80.AgentCanFollowPath then
            v80.PathFailed:Fire()
            return
        end

        if v80.Started then
            return
        end

        v80.Started = true
        ClickToMoveDisplay.CancelFailureAnimation()

        if v22 and (a131 == nil or a131) then
            local stopTraverseFunc, setPointFunc = ClickToMoveDisplay.CreatePathDisplay(v80.pointList, v80.OriginalTargetPoint)
            v80.stopTraverseFunc = stopTraverseFunc
            v80.setPointFunc = setPointFunc
        end

        if not (0 < #v80.pointList) then
            v80.PathFailed:Fire()

            if v80.stopTraverseFunc then
                v80.stopTraverseFunc()
            end
        else
            v80.HumanoidOffsetFromPath = Vector3.new(0, v80.pointList[1].Position.Y - v80.OriginPoint.Y, 0)
            v80.CurrentHumanoidPosition = v80.Humanoid.RootPart.Position + v80.HumanoidOffsetFromPath
            v80.CurrentHumanoidVelocity = v80.Humanoid.RootPart.Velocity
            v80.SeatedConn = v80.Humanoid.Seated:Connect(
                function(a134, a135)
                    --[[
                      line: 619
                      upvalues:
                        v80 (copy, index: 1)
                    ]]
                    v80:OnPathInterrupted()
                end
            )
            v80.DiedConn = v80.Humanoid.Died:Connect(
                function()
                    --[[
                      line: 622
                      upvalues:
                        v80 (copy, index: 1)
                    ]]
                    v80:OnPathInterrupted()
                end
            )

            if userFlag then
                v80.lastPosition = v80.Humanoid.RootPart.CFrame.Position

                v80.TeleportedConn = v80.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(
                    function()
                        --[[
                          line: 627
                          upvalues:
                            v80 (copy, index: 1)
                        ]]
                        local position = v80.Humanoid.RootPart.CFrame.Position
                        local magnitude = (position - v80.lastPosition).Magnitude
                        v80.lastPosition = position

                        if v80.Humanoid.WalkSpeed < magnitude then
                            v80:OnPathInterrupted()
                        end
                    end
                )
            else
                v80.TeleportedConn = v80.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(
                    function()
                        --[[
                          line: 636
                          upvalues:
                            v80 (copy, index: 1)
                        ]]
                        v80:OnPathInterrupted()
                    end
                )
            end

            v80.CurrentPoint = 1
            v80:OnPointReached(true)
        end
    end

    local origin = v80.TargetPoint + v80.TargetSurfaceNormal * 1.5

    if v36 then
        filterDescendantsInstances = v36
    else
        v36 = {}
        assert(v36, "")
        table.insert(v36, (localPlayer and localPlayer.Character))
        filterDescendantsInstances = v36
    end

    raycastParams.FilterDescendantsInstances = filterDescendantsInstances

    if const raycastResult = workspace:Raycast(origin, Vector3.new(-0, -50, -0), raycastParams) then
        v80.TargetPoint = raycastResult.Position
    end

    v80:ComputePath()

    return v80
end

local function CheckAlive()
    --[[
      name: CheckAlive
      line: 667
      upvalues:
        localPlayer (copy, index: 1)
        v30 (copy, index: 2)
    ]]
    local v141
    local localPlayer2 = localPlayer
    local instance = localPlayer2
    instance = localPlayer and localPlayer2.Character

    if instance then
        local v144 = v30[localPlayer2]

        if v144 and v144.Parent == instance then
            v141 = v144
        else
            v30[localPlayer2] = nil
            local humanoid = instance:FindFirstChildOfClass("Humanoid")
            if humanoid then
                v30[localPlayer2] = humanoid
            end

            v141 = humanoid
        end
    else
        v141 = nil
    end

    return (v141 ~= nil) and (0 < v141.Health)
end

local function GetEquippedTool(a147)
    --[[
      name: GetEquippedTool
      line: 672
    ]]
    if a147 ~= nil then
        for _, child in pairs(a147:GetChildren()) do
            if child:IsA("Tool") then
                return child
            end
        end
    end
end

local function DisconnectEvent(a151)
    --[[
      name: DisconnectEvent
      line: 682
    ]]
    if a151 then
        a151:Disconnect()
    end
end

local function calculateLocalMoveVector(nextActionMoveDirection)
    --[[
      name: calculateLocalMoveVector
      line: 688
      upvalues:
        workspace (copy, index: 1)
    ]]
    local vector3 = Vector3.new(nextActionMoveDirection.X, 0, nextActionMoveDirection.Z)

    if vector3.Magnitude < 1e-06 then
        return Vector2.zero
    end

    local unit = vector3.Unit
    local camera = workspace.CurrentCamera
    if not camera then
        return Vector2.new(unit.X, -unit.Z)
    end

    local _, rotationY = camera.CFrame:ToEulerAnglesYXZ()
    local objectSpaceUnit = CFrame.Angles(0, rotationY, 0):VectorToObjectSpace(unit)

    return Vector2.new(objectSpaceUnit.X, -objectSpaceUnit.Z)
end

local Class = {}
Class.__index = Class

function Class.new()
    --[[
      name: new
      line: 708
      upvalues:
        Class (copy, index: 1)
        userFlag3 (copy, index: 2)
    ]]
    local v161 = setmetatable({}, Class)
    v161.mouse2DownTime = tick()
    v161.mouse2DownPos = Vector2.new()
    v161.mouse2UpTime = tick()
    v161.humanoidDiedConn = nil
    v161.characterChildAddedConn = nil
    v161.onCharacterAddedConn = nil
    v161.characterChildRemovedConn = nil
    v161.renderSteppedConn = nil
    v161.menuOpenedConnection = nil
    v161.preferredInputChangedConnection = nil

    if not userFlag3 then
        v161.jumpEnabled = true
    end

    v161.clickPressedConn = nil
    v161.clickReleasedConn = nil
    v161.shouldCleanupPath = false
    v161.lastPatherJumped = false
    v161.data = nil
    v161.running = false

    return v161
end

local v162 = nil
local v163 = nil
local v164 = nil

function Class.CleanupPath(self)
    --[[
      name: CleanupPath
      line: 742
      upvalues:
        v162 (ref, index: 1)
        v163 (ref, index: 2)
        v164 (ref, index: 3)
    ]]
    if v162 then
        v162:Cancel()
        v162 = nil
    end

    if v163 then
        v163:Disconnect()
        v163 = nil
    end

    if v164 then
        v164:Disconnect()
        v164 = nil
    end

    self.shouldCleanupPath = true
end

function Class.HandleMoveTo(self, a167, a168, a169, a170, a171)
    --[[
      name: HandleMoveTo
      line: 761
      upvalues:
        v162 (ref,  index: 1)
        v163 (ref,  index: 2)
        GetEquippedTool (copy, index: 3)
        v164 (ref,  index: 4)
        v23 (ref,  index: 5)
        ClickToMoveDisplay (copy, index: 6)
    ]]
    self.shouldCleanupPath = false

    if v162 then
        self:CleanupPath()
    end

    v162 = a167
    a167:Start(a171)

    v163 = a167.Finished.Event:Connect(
        function()
            --[[
              line: 770
              upvalues:
                self (copy, index: 1)
                a169 (copy, index: 2)
                GetEquippedTool (copy, index: 3)
                a170 (copy, index: 4)
            ]]
            self:CleanupPath()

            if a169 then
                if const equippedTool = GetEquippedTool(a170) then
                    equippedTool:Activate()
                end
            end
        end
    )

    v164 = a167.PathFailed.Event:Connect(
        function()
            --[[
              line: 779
              upvalues:
                self (copy, index: 1)
                a171 (copy, index: 2)
                v23 (ref,  index: 3)
                v162 (ref,  index: 4)
                ClickToMoveDisplay (copy, index: 5)
                a168 (copy, index: 6)
            ]]
            self:CleanupPath()

            if a171 == nil or a171 then
                local v173 = v23 and not (v162 and v162:IsActive())
                if v173 then
                    ClickToMoveDisplay.PlayFailureAnimation()
                end

                ClickToMoveDisplay.DisplayFailureWaypoint(a168)
            end
        end
    )
end

function Class.ShowPathFailedFeedback(self, a175)
    --[[
      name: ShowPathFailedFeedback
      line: 791
      upvalues:
        v162 (ref,  index: 1)
        v23 (ref,  index: 2)
        ClickToMoveDisplay (copy, index: 3)
    ]]
    if v162 and v162:IsActive() then
        v162:Cancel()
    end

    if v23 then
        ClickToMoveDisplay.PlayFailureAnimation()
    end

    ClickToMoveDisplay.DisplayFailureWaypoint(a175)
end

function Class.OnTap(self, a177, a178)
    --[[
      name: OnTap
      line: 801
      upvalues:
        workspace (copy, index: 1)
        localPlayer (copy, index: 2)
        v30 (copy, index: 3)
        v36 (ref,  index: 4)
        raycastParams (copy, index: 5)
        Pather (copy, index: 6)
        GetEquippedTool (copy, index: 7)
    ]]
    local v179
    local camera = workspace.CurrentCamera
    local character = localPlayer.Character
    local localPlayer2 = localPlayer
    local instance2 = localPlayer2
    instance2 = localPlayer and localPlayer2.Character

    if instance2 then
        local v184 = v30[localPlayer2]

        if v184 and v184.Parent == instance2 then
            v179 = v184
        else
            v30[localPlayer2] = nil
            local humanoid = instance2:FindFirstChildOfClass("Humanoid")
            if humanoid then
                v30[localPlayer2] = humanoid
            end

            v179 = humanoid
        end
    else
        v179 = nil
    end

    if v179 == nil or not (0 < v179.Health) then
        return
    end

    if #a177 == 1 or a178 then
        if camera then
            local filterDescendantsInstances
            local raycastResult, instance
            local ray = camera:ScreenPointToRay(a177[1].X, a177[1].Y)
            local v190 = nil

            if v36 then
                filterDescendantsInstances = v36
            else
                v36 = {}
                assert(v36, "")
                table.insert(v36, (localPlayer and localPlayer.Character))
                filterDescendantsInstances = v36
            end

            filterDescendantsInstances = filterDescendantsInstances or {}

            repeat
                local v191 = true
                raycastParams.FilterDescendantsInstances = filterDescendantsInstances
                raycastResult = workspace:Raycast(ray.Origin, ray.Direction * 1000, raycastParams)

                if raycastResult then
                    instance = raycastResult.Instance

                    if not instance.CanCollide then
                        local v192, humanoid, parent
                        v192 = instance

                        while true do
                            humanoid = v192:FindFirstChildOfClass("Humanoid")
                            parent = v192.Parent

                            if humanoid then
                                break
                            end

                            if not parent then
                                break
                            end

                            v192 = parent
                        end

                        if not humanoid and parent then
                            v191 = false
                            table.insert(filterDescendantsInstances, parent)
                            v190 = nil
                        else
                            v190 = v192
                        end
                    end
                end
            until v191

            if not raycastResult or not character then
                return
            end

            local v195 = raycastResult.Position

            if a178 then
                v195, v190 = a178, nil
            end

            self:CleanupPath()
            local v196 = Pather(v195, raycastResult.Normal)

            if v196:IsValidPath() then
                self:HandleMoveTo(v196, v195, v190, character)
                return
            end

            v196:Cleanup()
            self:ShowPathFailedFeedback(v195)
        end
    elseif 2 <= #a177 and camera then
        if const equippedTool = GetEquippedTool(character) then
            equippedTool:Activate()
        end
    end
end

function Class.DisconnectEvents(self)
    --[[
      name: DisconnectEvents
      line: 874
    ]]
    if const humanoidDiedConn = self.humanoidDiedConn then
        humanoidDiedConn:Disconnect()
    end

    if const characterChildAddedConn = self.characterChildAddedConn then
        characterChildAddedConn:Disconnect()
    end

    if const onCharacterAddedConn = self.onCharacterAddedConn then
        onCharacterAddedConn:Disconnect()
    end

    if const renderSteppedConn = self.renderSteppedConn then
        renderSteppedConn:Disconnect()
    end

    if const characterChildRemovedConn = self.characterChildRemovedConn then
        characterChildRemovedConn:Disconnect()
    end

    if const menuOpenedConnection = self.menuOpenedConnection then
        menuOpenedConnection:Disconnect()
    end

    if const preferredInputChangedConnection = self.preferredInputChangedConnection then
        preferredInputChangedConnection:Disconnect()
    end

    if const clickPressedConn = self.clickPressedConn then
        clickPressedConn:Disconnect()
    end

    if const clickReleasedConn = self.clickReleasedConn then
        clickReleasedConn:Disconnect()
    end
end

function Class.OnPreferredInputChanged(self)
    --[[
      name: OnPreferredInputChanged
      line: 886
      upvalues:
        localPlayer (copy, index: 1)
        userInputService (copy, index: 2)
    ]]
    if const character = localPlayer.Character then
        local manualActivationOnly = userInputService.PreferredInput == Enum.PreferredInput.Touch

        for _, child in pairs(character:GetChildren()) do
            if child:IsA("Tool") then
                child.ManualActivationOnly = manualActivationOnly
            end
        end
    end
end

function Class.OnCharacterAdded(self, a214)
    --[[
      name: OnCharacterAdded
      line: 898
      upvalues:
        clickToMoveAction (copy, index: 1)
        guiService (copy, index: 2)
        clickToMovePositionAction (copy, index: 3)
        userFlag2 (copy, index: 4)
        v162 (ref,  index: 5)
        userInputService (copy, index: 6)
    ]]
    self:DisconnectEvents()

    self.clickPressedConn = clickToMoveAction.Pressed:Connect(
        function()
            --[[
              line: 901
              upvalues:
                guiService (copy, index: 1)
                clickToMovePositionAction (copy, index: 2)
                userFlag2 (copy, index: 3)
                self (copy, index: 4)
            ]]
            local mouse2downPos
            local guiInset = guiService:GetGuiInset()
            local state = clickToMovePositionAction:GetState()

            if state.X == -1 and state.Y == -1 then
                return
            end

            if userFlag2 then
                local min = guiService:GetInsetArea(Enum.ScreenInsets.None).Min
                mouse2downPos = Vector2.new(state.X + min.X, state.Y + min.Y)
            else
                mouse2downPos = Vector2.new(state.X - guiInset.X, state.Y - guiInset.Y)
            end

            self.mouse2DownPos = mouse2downPos
            self.mouse2DownTime = tick()
        end
    )

    self.clickReleasedConn = clickToMoveAction.Released:Connect(
        function()
            --[[
              line: 917
              upvalues:
                self (copy, index: 1)
                v162 (ref,  index: 2)
            ]]
            self.mouse2UpTime = tick()
            local mouse2downPos = self.mouse2DownPos

            if self.data and self.data.controlModule.actions.MoveAction then
                local v220 = v162 or self.data.controlModule.actions.MoveAction:GetState().Magnitude <= 0

                if self.mouse2UpTime - self.mouse2DownTime < 0.25 and v220 then
                    self:OnTap({mouse2downPos})
                end
            end
        end
    )

    self.menuOpenedConnection = guiService.MenuOpened:Connect(
        function()
            --[[
              line: 932
              upvalues:
                self (copy, index: 1)
            ]]
            self:CleanupPath()
        end
    )

    local function OnCharacterChildAdded(a222)
        --[[
          name: OnCharacterChildAdded
          line: 936
          upvalues:
            userInputService (copy, index: 1)
            self (copy, index: 2)
        ]]
        if userInputService.PreferredInput == Enum.PreferredInput.Touch and a222:IsA("Tool") then
            a222.ManualActivationOnly = true
        end

        if a222:IsA("Humanoid") then
            if const humanoidDiedConn = self.humanoidDiedConn then
                humanoidDiedConn:Disconnect()
            end

            self.humanoidDiedConn = a222.Died:Connect(function()
                --[[
                  line: 944
                ]]
            end)
        end
    end

    self.characterChildAddedConn = a214.ChildAdded:Connect(
        function(a224)
            --[[
              line: 952
              upvalues:
                OnCharacterChildAdded (copy, index: 1)
            ]]
            OnCharacterChildAdded(a224)
        end
    )

    self.characterChildRemovedConn = a214.ChildRemoved:Connect(
        function(a225)
            --[[
              line: 955
              upvalues:
                userInputService (copy, index: 1)
            ]]
            if userInputService.PreferredInput == Enum.PreferredInput.Touch and a225:IsA("Tool") then
                a225.ManualActivationOnly = false
            end
        end
    )

    for _, child in pairs(a214:GetChildren()) do
        OnCharacterChildAdded(child)
    end

    self.preferredInputChangedConnection = userInputService:GetPropertyChangedSignal("PreferredInput"):Connect(
        function()
            --[[
              line: 967
              upvalues:
                self (copy, index: 1)
            ]]
            self:OnPreferredInputChanged()
        end
    )
end

function Class.Start(self)
    --[[
      name: Start
      line: 972
    ]]
    self:Enable(true)
end

function Class.Stop(self)
    --[[
      name: Stop
      line: 976
    ]]
    self:Enable(false)
end

function Class.Enable(self, enabled: boolean, a232, touchJumpController)
    --[[
      name: Enable
      line: 981
      upvalues:
        localPlayer (copy, index: 1)
        userFlag3 (copy, index: 2)
        userInputService (copy, index: 3)
        clickToMoveAction (copy, index: 4)
        clickToMovePositionAction (copy, index: 5)
    ]]
    if enabled then
        if not self.running then
            if localPlayer.Character then
                self:OnCharacterAdded(localPlayer.Character)
            end

            self.onCharacterAddedConn = localPlayer.CharacterAdded:Connect(
                function(character: Model)
                    --[[
                      line: 987
                      upvalues:
                        self (copy, index: 1)
                    ]]
                    self:OnCharacterAdded(character)
                end
            )
            self.running = true
        end

        if not userFlag3 then
            self.touchJumpController = touchJumpController

            if self.touchJumpController then
                self.touchJumpController:Enable(self.jumpEnabled)
            end
        end
    else
        if self.running then
            self:DisconnectEvents()
            self:CleanupPath()

            if userInputService.PreferredInput == Enum.PreferredInput.Touch then
                if const character = localPlayer.Character then
                    for _, child in pairs(character:GetChildren()) do
                        if child:IsA("Tool") then
                            child.ManualActivationOnly = false
                        end
                    end
                end
            end

            self.running = false
        end

        if not userFlag3 then
            if self.touchJumpController and not self.jumpEnabled then
                self.touchJumpController:Enable(true)
            end

            self.touchJumpController = nil
        end
    end

    clickToMoveAction.Enabled = enabled
    clickToMovePositionAction.Enabled = enabled
    self.wasdEnabled = enabled and a232 or false
    self.enabled = enabled
end

function Class.Update(self, data, a240)
    --[[
      name: Update
      line: 1030
      upvalues:
        v162 (ref,  index: 1)
        calculateLocalMoveVector (copy, index: 2)
    ]]
    assert(data.controlModule.actions.MoveAction)
    assert(data.controlModule.actions.JumpAction)

    if not self.data then
        self.data = data
    end

    if const v241 = v162 then
        v241:OnRenderStepped(a240)

        if v162 and v162 == v241 then
            local moveVector = calculateLocalMoveVector(v241.NextActionMoveDirection)

            if const clickToMoveScriptableBinding = data.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding") then
                clickToMoveScriptableBinding:Fire(moveVector)
            end

            data.controlModule.moveVector = moveVector

            if v241.NextActionJump then
                if data.controlModule.actions.JumpAction:GetState() ~= true then
                    if const clickToMoveScriptableBinding2 = data.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding") then
                        clickToMoveScriptableBinding2:Fire(true)
                    end
                end

                self.lastPatherJumped = true
                data.controlModule.isJumping = true
            elseif self.lastPatherJumped then
                if data.controlModule.actions.JumpAction:GetState() == true then
                    if const clickToMoveScriptableBinding3 = data.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding") then
                        clickToMoveScriptableBinding3:Fire(false)
                    end
                end

                self.lastPatherJumped = false
                data.controlModule.isJumping = false
            end
        elseif self.lastPatherJumped then
            if data.controlModule.actions.JumpAction:GetState() == true then
                if const clickToMoveScriptableBinding = data.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding") then
                    clickToMoveScriptableBinding:Fire(false)
                end
            end

            self.lastPatherJumped = false
        end
    end

    if self.shouldCleanupPath then
        self.shouldCleanupPath = false

        if const clickToMoveScriptableBinding = data.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding") then
            clickToMoveScriptableBinding:Fire(Vector2.zero)
        end

        data.controlModule.moveVector = Vector2.zero
        self.lastPatherJumped = false

        if const clickToMoveScriptableBinding4 = data.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding") then
            clickToMoveScriptableBinding4:Fire(false)
        end

        data.controlModule.isJumping = false
    end
end

function Class.SetShowPath(a249, a250)
    --[[
      name: SetShowPath
      line: 1106
      upvalues:
        v22 (ref, index: 1)
    ]]
    v22 = a250
end

function Class.GetShowPath(a251)
    --[[
      name: GetShowPath
      line: 1110
      upvalues:
        v22 (ref, index: 1)
    ]]
    return v22
end

function Class.SetWaypointTexture(a252, a253)
    --[[
      name: SetWaypointTexture
      line: 1114
      upvalues:
        ClickToMoveDisplay (copy, index: 1)
    ]]
    ClickToMoveDisplay.SetWaypointTexture(a253)
end

function Class.GetWaypointTexture(a254)
    --[[
      name: GetWaypointTexture
      line: 1118
      upvalues:
        ClickToMoveDisplay (copy, index: 1)
    ]]
    return ClickToMoveDisplay.GetWaypointTexture()
end

function Class.SetWaypointRadius(a255, a256)
    --[[
      name: SetWaypointRadius
      line: 1122
      upvalues:
        ClickToMoveDisplay (copy, index: 1)
    ]]
    ClickToMoveDisplay.SetWaypointRadius(a256)
end

function Class.GetWaypointRadius(a257)
    --[[
      name: GetWaypointRadius
      line: 1126
      upvalues:
        ClickToMoveDisplay (copy, index: 1)
    ]]
    return ClickToMoveDisplay.GetWaypointRadius()
end

function Class.SetEndWaypointTexture(a258, a259)
    --[[
      name: SetEndWaypointTexture
      line: 1130
      upvalues:
        ClickToMoveDisplay (copy, index: 1)
    ]]
    ClickToMoveDisplay.SetEndWaypointTexture(a259)
end

function Class.GetEndWaypointTexture(a260)
    --[[
      name: GetEndWaypointTexture
      line: 1134
      upvalues:
        ClickToMoveDisplay (copy, index: 1)
    ]]
    return ClickToMoveDisplay.GetEndWaypointTexture()
end

function Class.SetWaypointsAlwaysOnTop(a261, a262)
    --[[
      name: SetWaypointsAlwaysOnTop
      line: 1138
      upvalues:
        ClickToMoveDisplay (copy, index: 1)
    ]]
    ClickToMoveDisplay.SetWaypointsAlwaysOnTop(a262)
end

function Class.GetWaypointsAlwaysOnTop(a263)
    --[[
      name: GetWaypointsAlwaysOnTop
      line: 1142
      upvalues:
        ClickToMoveDisplay (copy, index: 1)
    ]]
    return ClickToMoveDisplay.GetWaypointsAlwaysOnTop()
end

function Class.SetFailureAnimationEnabled(a264, a265)
    --[[
      name: SetFailureAnimationEnabled
      line: 1146
      upvalues:
        v23 (ref, index: 1)
    ]]
    v23 = a265
end

function Class.GetFailureAnimationEnabled(a266)
    --[[
      name: GetFailureAnimationEnabled
      line: 1150
      upvalues:
        v23 (ref, index: 1)
    ]]
    return v23
end

function Class.SetIgnoredPartsTag(a267, a268)
    --[[
      name: SetIgnoredPartsTag
      line: 1154
      upvalues:
        UpdateIgnoreTag (copy, index: 1)
    ]]
    UpdateIgnoreTag(a268)
end

function Class.GetIgnoredPartsTag(a269)
    --[[
      name: GetIgnoredPartsTag
      line: 1158
      upvalues:
        v37 (ref, index: 1)
    ]]
    return v37
end

function Class.SetUseDirectPath(a270, a271)
    --[[
      name: SetUseDirectPath
      line: 1162
      upvalues:
        v24 (ref, index: 1)
    ]]
    v24 = a271
end

function Class.GetUseDirectPath(a272)
    --[[
      name: GetUseDirectPath
      line: 1166
      upvalues:
        v24 (ref, index: 1)
    ]]
    return v24
end

function Class.SetAgentSizeIncreaseFactor(a273, a274)
    --[[
      name: SetAgentSizeIncreaseFactor
      line: 1170
      upvalues:
        v25 (ref, index: 1)
    ]]
    v25 = (a274 / 100) + 1
end

function Class.GetAgentSizeIncreaseFactor(a275)
    --[[
      name: GetAgentSizeIncreaseFactor
      line: 1174
      upvalues:
        v25 (ref, index: 1)
    ]]
    return (v25 - 1) * 100
end

function Class.SetUnreachableWaypointTimeout(a276, a277)
    --[[
      name: SetUnreachableWaypointTimeout
      line: 1178
      upvalues:
        v26 (ref, index: 1)
    ]]
    v26 = a277
end

function Class.GetUnreachableWaypointTimeout(a278)
    --[[
      name: GetUnreachableWaypointTimeout
      line: 1182
      upvalues:
        v26 (ref, index: 1)
    ]]
    return v26
end

if not userFlag3 then
    function Class.SetUserJumpEnabled(self, userJumpEnabled)
        --[[
          name: SetUserJumpEnabled
          line: 1187
        ]]
        self.jumpEnabled = userJumpEnabled

        if self.touchJumpController then
            self.touchJumpController:Enable(userJumpEnabled)
        end
    end

    function Class.GetUserJumpEnabled(self)
        --[[
          name: GetUserJumpEnabled
          line: 1194
        ]]
        return self.jumpEnabled
    end
end

function Class.MoveTo(self, a283, a284, a285)
    --[[
      name: MoveTo
      line: 1199
      upvalues:
        localPlayer (copy, index: 1)
        Pather (copy, index: 2)
    ]]
    local character = localPlayer.Character
    if character == nil then
        return false
    end

    local v287 = Pather(a283, Vector3.new(0, 1, 0), a285)

    if not v287 or not v287:IsValidPath() then
        return false
    end

    self:HandleMoveTo(v287, a283, nil, character, a284)

    return true
end

return Class