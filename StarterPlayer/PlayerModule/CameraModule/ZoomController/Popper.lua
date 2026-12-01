local camera
local nearPlaneZ
local queryPoint, queryViewport, writeIndex
local players = game:GetService("Players")
local CommonUtils = require(script.Parent.Parent.Parent:WaitForChild("CommonUtils"))
local v8 = CommonUtils.get("FlagUtil")
local v9 = CommonUtils.get("CameraWrapper")
local v10 = CommonUtils.get("ConnectionUtil")
local userFlag = v8.getUserFlag("UserCurrentCameraUpdate2")
local userFlag2 = v8.getUserFlag("UserPlayerConnectionMemoryLeak")
local v13 = if userFlag then v9.new() else nil

if userFlag then
    camera = nil
else
    camera = game.Workspace.CurrentCamera
end

if userFlag then
    v13:Enable()
end

local mathMin = math.min
local mathTan = math.tan
local mathRad = math.rad
local raycastParams = RaycastParams.new()
raycastParams.IgnoreWater = true
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.RespectCanCollide = true

local raycastParams2 = RaycastParams.new()
raycastParams2.IgnoreWater = true
raycastParams2.FilterType = Enum.RaycastFilterType.Include
local v19 = if userFlag2 then v10.new() else nil

local function getTotalTransparency(a21)
    --[[
      name: getTotalTransparency
      line: 41
    ]]
    return 1 - ((1 - a21.Transparency) * (1 - a21.LocalTransparencyModifier))
end

local v22 = nil
local v23 = nil

if userFlag then
    local function updateProjection()
        --[[
          name: updateProjection
          line: 49
          upvalues:
            v13 (copy, index: 1)
            mathRad (copy, index: 2)
            v23 (ref,  index: 3)
            mathTan (copy, index: 4)
            v22 (ref,  index: 5)
        ]]
        local camera = v13:getCamera()
        local v26 = mathRad(camera.FieldOfView)
        local viewportSize = camera.ViewportSize
        local v28 = viewportSize.X / viewportSize.Y
        v23 = mathTan(v26 / 2) * 2
        v22 = v28 * v23
    end

    v13:Connect("FieldOfView", updateProjection)
    v13:Connect("ViewportSize", updateProjection)
    local camera2 = v13:getCamera()
    local v30 = mathRad(camera2.FieldOfView)
    local viewportSize = camera2.ViewportSize
    local v32 = viewportSize.X / viewportSize.Y
    v23 = mathTan(v30 / 2) * 2
    v22 = v32 * v23
    local nearPlaneZ2 = v13:getCamera().NearPlaneZ
    v13:Connect(
        "NearPlaneZ",
        function()
            --[[
              line: 65
              upvalues:
                nearPlaneZ2 (ref,  index: 1)
                v13 (copy, index: 2)
            ]]
            nearPlaneZ2 = v13:getCamera().NearPlaneZ
        end
    )
    nearPlaneZ = nearPlaneZ2
else
    local function updateProjection()
        --[[
          name: updateProjection
          line: 71
          upvalues:
            camera (ref,  index: 1)
            mathRad (copy, index: 2)
            v23 (ref,  index: 3)
            mathTan (copy, index: 4)
            v22 (ref,  index: 5)
        ]]
        local v35 = mathRad(camera.FieldOfView)
        local viewportSize = camera.ViewportSize
        local v37 = viewportSize.X / viewportSize.Y
        v23 = mathTan(v35 / 2) * 2
        v22 = v37 * v23
    end

    camera:GetPropertyChangedSignal("FieldOfView"):Connect(updateProjection)
    camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateProjection)
    local v38 = mathRad(camera.FieldOfView)
    local viewportSize = camera.ViewportSize
    local v40 = viewportSize.X / viewportSize.Y
    v23 = mathTan(v38 / 2) * 2
    v22 = v40 * v23
    local nearPlaneZ3 = camera.NearPlaneZ
    camera:GetPropertyChangedSignal("NearPlaneZ"):Connect(
        function()
            --[[
              line: 85
              upvalues:
                nearPlaneZ3 (ref, index: 1)
                camera (ref, index: 2)
            ]]
            nearPlaneZ3 = camera.NearPlaneZ
        end
    )
    nearPlaneZ = nearPlaneZ3
end

local filterDescendantsInstances = {}
local v43 = {}

local function refreshIgnoreList()
    --[[
      name: refreshIgnoreList
      line: 95
      upvalues:
        filterDescendantsInstances (ref,  index: 1)
        v43 (copy, index: 2)
    ]]
    local writeIndex = 1
    filterDescendantsInstances = {}

    for _, v47 in pairs(v43) do
        filterDescendantsInstances[writeIndex] = v47
        writeIndex += 1
    end
end

local function playerAdded(player: Player)
    --[[
      name: playerAdded
      line: 104
      upvalues:
        v43 (copy, index: 1)
        filterDescendantsInstances (ref,  index: 2)
        userFlag2 (copy, index: 3)
        v19 (copy, index: 4)
    ]]
    local function characterAdded(character: Model)
        --[[
          name: characterAdded
          line: 105
          upvalues:
            v43 (copy, index: 1)
            player (copy, index: 2)
            filterDescendantsInstances (ref,  index: 3)
        ]]
        v43[player] = character
        local writeIndex = 1
        filterDescendantsInstances = {}

        for _, v54 in pairs(v43) do
            filterDescendantsInstances[writeIndex] = v54
            writeIndex += 1
        end
    end

    local function characterRemoving()
        --[[
          name: characterRemoving
          line: 109
          upvalues:
            v43 (copy, index: 1)
            player (copy, index: 2)
            filterDescendantsInstances (ref,  index: 3)
        ]]
        v43[player] = nil
        local writeIndex = 1
        filterDescendantsInstances = {}

        for _, v58 in pairs(v43) do
            filterDescendantsInstances[writeIndex] = v58
            writeIndex += 1
        end
    end

    if userFlag2 then
        v19:trackConnection(`{player.UserId}CharacterAdded`, player.CharacterAdded:Connect(characterAdded))
        v19:trackConnection(`{player.UserId}CharacterRemoving`, player.CharacterRemoving:Connect(characterRemoving))
    else
        player.CharacterAdded:Connect(characterAdded)
        player.CharacterRemoving:Connect(characterRemoving)
    end

    if player.Character then
        v43[player] = player.Character
        local v59 = 1
        filterDescendantsInstances = {}
        local writeIndex = v59

        for _, v62 in pairs(v43) do
            filterDescendantsInstances[writeIndex] = v62
            writeIndex += 1
        end
    end
end

local function playerRemoving(player: Player)
    --[[
      name: playerRemoving
      line: 133
      upvalues:
        v43 (copy, index: 1)
        filterDescendantsInstances (ref,  index: 2)
        userFlag2 (copy, index: 3)
        v19 (copy, index: 4)
    ]]
    v43[player] = nil
    local writeIndex = 1
    filterDescendantsInstances = {}

    for _, v67 in pairs(v43) do
        filterDescendantsInstances[writeIndex] = v67
        writeIndex += 1
    end

    if userFlag2 then
        v19:disconnect((`{player.UserId}CharacterAdded`))
        v19:disconnect((`{player.UserId}CharacterRemoving`))
    end
end

players.PlayerAdded:Connect(playerAdded)
players.PlayerRemoving:Connect(playerRemoving)

for _, player in ipairs(players:GetPlayers()) do
    playerAdded(player)
end

local v70 = 1
filterDescendantsInstances = {}
writeIndex = v70

for _, v72 in pairs(v43) do
    filterDescendantsInstances[writeIndex] = v72
    writeIndex += 1
end

local v73 = nil
local v74 = nil

if userFlag then
    v13:Connect(
        "CameraSubject",
        function()
            --[[
              line: 173
              upvalues:
                v13 (copy, index: 1)
                v74 (ref,  index: 2)
            ]]
            local cameraSubject = v13:getCamera().CameraSubject

            if cameraSubject and cameraSubject:IsA("Humanoid") then
                v74 = cameraSubject.RootPart
                return
            end

            if cameraSubject and cameraSubject:IsA("BasePart") then
                v74 = cameraSubject
                return
            end

            v74 = nil
        end
    )
else
    camera:GetPropertyChangedSignal("CameraSubject"):Connect(
        function()
            --[[
              line: 184
              upvalues:
                camera (ref, index: 1)
                v74 (ref, index: 2)
            ]]
            local cameraSubject = camera.CameraSubject

            if cameraSubject:IsA("Humanoid") then
                v74 = cameraSubject.RootPart
                return
            end

            if cameraSubject:IsA("BasePart") then
                v74 = cameraSubject
                return
            end

            v74 = nil
        end
    )
end

local function canOcclude(a78)
    --[[
      name: canOcclude
      line: 196
      upvalues:
        v73 (ref, index: 1)
    ]]
    return 1 - ((1 - a78.Transparency) * (1 - a78.LocalTransparencyModifier)) < 0.25
        and v73 ~= (a78:GetRootPart() or a78)
        and not a78:IsA("TrussPart")
end

local v79 = {Vector2.new(0.4, 0), Vector2.new(-0.4, 0), Vector2.new(0, -0.4), Vector2.new(0, 0.4), Vector2.new(0, 0.2)}

local function getCollisionPoint(origin: Vector3, direction: Vector3)
    --[[
      name: getCollisionPoint
      line: 222
      upvalues:
        raycastParams (copy, index: 1)
        filterDescendantsInstances (ref,  index: 2)
    ]]
    raycastParams.FilterDescendantsInstances = filterDescendantsInstances

    if const raycastResult = workspace:Raycast(origin, direction, raycastParams) then
        return raycastResult.Position, true
    end

    return origin + direction, false
end

queryPoint = function(a84, a85, a86, origin)
    --[[
      name: queryPoint
      line: 235
      upvalues:
        nearPlaneZ (ref,  index: 1)
        raycastParams (copy, index: 2)
        filterDescendantsInstances (ref,  index: 3)
        v73 (ref,  index: 4)
        raycastParams2 (copy, index: 5)
    ]]
    local v88, magnitude, raycastParams3
    debug.profilebegin("queryPoint")
    a86 += nearPlaneZ
    local origin2 = a84 + a85 * a86
    local magnitude2 = math.huge
    local magnitude3 = math.huge
    local count = 0
    raycastParams.FilterDescendantsInstances = filterDescendantsInstances
    v88, raycastParams3 = a84, raycastParams

    while const raycastResult = workspace:Raycast(v88, origin2 - v88, raycastParams) do
        count += 1
        local instance = raycastResult.Instance
        local position = raycastResult.Position
        magnitude = (position - a84).Magnitude

        if not (64 <= count) then
            if 1 - ((1 - instance.Transparency) * (1 - instance.LocalTransparencyModifier)) < 0.25
                and v73 ~= (instance:GetRootPart() or instance)
                and not instance:IsA("TrussPart")
            then
                raycastParams2.FilterDescendantsInstances = {instance}

                if workspace:Raycast(origin2, position - origin2, raycastParams2) then
                    local v98 = not not origin
                        and (workspace:Raycast(origin, origin2 - origin, raycastParams2)
                            or workspace:Raycast(origin2, origin - origin2, raycastParams2))

                    if v98 then
                        raycastParams3, magnitude3 = raycastParams, magnitude
                    else
                        raycastParams3, magnitude2 = raycastParams, if a86 < magnitude2 then magnitude else magnitude2
                    end
                else
                    raycastParams3, magnitude3 = raycastParams, magnitude
                end
            else
                raycastParams3 = raycastParams
            end
        else
            raycastParams3, magnitude3 = raycastParams, magnitude
        end

        raycastParams3:AddToFilter(instance)
        v88 = position - a85 * 0.001

        if magnitude3 < math.huge then
            break
        end

        if not instance then
            break
        end

        raycastParams3 = raycastParams
    end

    debug.profileend()

    return magnitude2 - nearPlaneZ, magnitude3 - nearPlaneZ
end

queryViewport = function(a99, a100)
    --[[
      name: queryViewport
      line: 296
      upvalues:
        camera (ref,  index: 1)
        userFlag (copy, index: 2)
        v13 (copy, index: 3)
        v22 (ref,  index: 4)
        v23 (ref,  index: 5)
        nearPlaneZ (ref,  index: 6)
        queryPoint (copy, index: 7)
    ]]
    debug.profilebegin("queryViewport")
    local position = a99.Position
    local rightVector = a99.rightVector
    local upVector = a99.upVector
    local v104 = -a99.lookVector
    camera = if userFlag then v13:getCamera() else camera
    local viewportSize = camera.ViewportSize
    local minValue = math.huge
    local minValue2 = math.huge

    for index = 0, 1 do
        local v109 = rightVector * ((index - 0.5) * v22)
        local v110

        for index2 = 0, 1 do
            local v112 = position + nearPlaneZ * (v109 + upVector * ((index2 - 0.5) * v23))
            local camera2 = camera
            local v114
            v110, v114 = queryPoint(v112, v104, a100, camera2:ViewportPointToRay(viewportSize.x * index, viewportSize.y * index2).Origin)

            if v114 < minValue then
                minValue = v114
            end

            if v110 < minValue2 then
                minValue2 = v110
            end
        end
    end

    debug.profileend()

    return minValue2, minValue
end

local function testPromotion(a116, a117, a118)
    --[[
      name: testPromotion
      line: 336
      upvalues:
        raycastParams (copy, index: 1)
        filterDescendantsInstances (ref,  index: 2)
        mathMin (copy, index: 3)
        queryPoint (copy, index: 4)
        v79 (copy, index: 5)
    ]]
    debug.profilebegin("testPromotion")
    local position = a116.Position
    local rightVector = a116.rightVector
    local upVector = a116.upVector
    local v122 = -a116.lookVector
    debug.profilebegin("extrapolate")
    local direction = a118.posVelocity * 1.25
    raycastParams.FilterDescendantsInstances = filterDescendantsInstances
    local v125 = if const raycastResult = workspace:Raycast(position, direction, raycastParams) then raycastResult.Position else position + direction
    local magnitude = (v125 - position).Magnitude
    local magnitude2 = a118.posVelocity.magnitude

    for index = 0, mathMin(1.25, a118.rotVelocity.magnitude + (magnitude / magnitude2)), 0.0625 do
        local v129 = a118.extrapolate(index)

        if a117 <= queryPoint(v129.Position, -v129.lookVector, a117) then
            return false
        end
    end

    debug.profileend()
    debug.profilebegin("testOffsets")

    for _, vector2 in ipairs(v79) do
        local direction2 = rightVector * vector2.x + upVector * vector2.y
        raycastParams.FilterDescendantsInstances = filterDescendantsInstances
        local v134 = if const raycastResult2 = workspace:Raycast(position, direction2, raycastParams) then raycastResult2.Position else position + direction2

        if queryPoint(v134, ((position + (v122 * a117)) - v134).Unit, a117) == math.huge then
            return false
        end
    end

    debug.profileend()
    debug.profileend()

    return true
end

return function(a135, a136, a137)
    --[[
      name: Popper
      line: 385
      upvalues:
        v73 (ref,  index: 1)
        v74 (ref,  index: 2)
        queryViewport (copy, index: 3)
        testPromotion (copy, index: 4)
    ]]
    debug.profilebegin("popper")
    v73 = v74 and v74:GetRootPart() or v74
    local v138, v139 = queryViewport(a135, a136)
    local v140 = if v139 < a136 then v139 else a136

    if v138 < v140 and testPromotion(a135, a136, a137) then
        v140 = v138
    end

    v73 = nil
    debug.profileend()

    return v140
end