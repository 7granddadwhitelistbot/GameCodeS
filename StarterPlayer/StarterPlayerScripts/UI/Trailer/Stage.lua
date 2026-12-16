local contextActionService = game:GetService("ContextActionService")
local contentProvider = game:GetService("ContentProvider")
local lighting = game:GetService("Lighting")
local players = game:GetService("Players")
local workspace = game:GetService("Workspace")
local v6 = {SET_AT = CFrame.new(0, 1400, 0), LOBBY_SPOT = Vector3.new(-10, 2, 30)}
local localPlayer = players.LocalPlayer
local color = Color3.fromRGB(206, 216, 230)
local color2 = Color3.fromRGB(176, 188, 206)
local color3 = Color3.fromRGB(78, 58, 44)
local color4 = Color3.fromRGB(120, 152, 186)
local color5 = Color3.fromRGB(104, 112, 126)

function v6.part(parent: Instance?, size: Vector3, cFrame: CFrame, color: Color3, material: Enum.Material, a18)
    --[[
      name: part
      line: 29
    ]]
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.CanTouch = false
    part.CastShadow = a18 ~= false
    part.Size = size
    part.CFrame = cFrame
    part.Color = color
    part.Material = material
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = parent
    return part
end

local function disc(parent: Instance?, a22, a23, x: number, color: Color3, material: Enum.Material)
    --[[
      name: disc
      line: 48
    ]]
    local size = Vector3.new(x, a23 * 2, a23 * 2)
    local cFrame = a22 * CFrame.new(0, x / 2, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.CanTouch = false
    part.CastShadow = false
    part.Size = size
    part.CFrame = cFrame
    part.Color = color
    part.Material = material
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = parent
    part.Shape = Enum.PartType.Cylinder
    return part
end

local function tree(parent: Folder, a32, a33, random)
    --[[
      name: tree
      line: 55
      upvalues:
        color3 (copy, index: 1)
        color (copy, index: 2)
    ]]
    local size = Vector3.new(a33 * 1.8, a33 * 5, a33 * 1.8)
    local cFrame = a32 * CFrame.new(0, a33 * 2.5, 0)
    local wood = Enum.Material.Wood
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.CanTouch = false
    part.CastShadow = true
    part.Size = size
    part.CFrame = cFrame
    part.Color = color3
    part.Material = wood
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = parent
    local v39 = a33 * 4.2

    for index = 1, 2 do
        local v41 = (4.6 - (index * 1.3)) * 2.6 * a33
        local y = a33 * 3.2
        local color2 = Color3.fromRGB(38, (index * 8) + 74, 58)
        local rotationY = random:NextNumber(0, 1.5)
        local size2 = Vector3.new(v41, y, v41)
        local cFrame2 = a32 * CFrame.new(0, v39 + (y / 2), 0) * CFrame.Angles(0, rotationY, 0)
        local grass = Enum.Material.Grass
        local part2 = Instance.new("Part")
        part2.Anchored = true
        part2.CanCollide = false
        part2.CanQuery = false
        part2.CanTouch = false
        part2.CastShadow = true
        part2.Size = size2
        part2.CFrame = cFrame2
        part2.Color = color2
        part2.Material = grass
        part2.TopSurface = Enum.SurfaceType.Smooth
        part2.BottomSurface = Enum.SurfaceType.Smooth
        part2.Parent = parent
        local size3 = Vector3.new(v41 * 0.94, a33 * 0.6, v41 * 0.94)
        local cFrame3 = a32 * CFrame.new(0, (v39 + y) + (a33 * 0.3), 0) * CFrame.Angles(0, rotationY, 0)
        local snow = Enum.Material.Snow
        local part3 = Instance.new("Part")
        part3.Anchored = true
        part3.CanCollide = false
        part3.CanQuery = false
        part3.CanTouch = false
        part3.CastShadow = false
        part3.Size = size3
        part3.CFrame = cFrame3
        part3.Color = color
        part3.Material = snow
        part3.TopSurface = Enum.SurfaceType.Smooth
        part3.BottomSurface = Enum.SurfaceType.Smooth
        part3.Parent = parent
        v39 += y
    end
end

function v6.BuildClearing(a53)
    --[[
      name: BuildClearing
      line: 70
      upvalues:
        v6 (copy, index: 1)
        color (copy, index: 2)
        tree (copy, index: 3)
        color5 (copy, index: 4)
        color4 (copy, index: 5)
        color2 (copy, index: 6)
    ]]
    if v6.PlaceSet(a53) then
        local clearing = Instance.new("Folder")
        clearing.Name = "Clearing"
        clearing.Parent = a53.root
        return clearing
    end

    local clearing = Instance.new("Folder")
    clearing.Name = "Clearing"
    local setAt = a53.setAt
    local random = Random.new(1401)
    local cFrame = setAt * CFrame.new(0, -2, 0)
    local snow = Enum.Material.Snow
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.CanTouch = false
    part.CastShadow = false
    part.Size = Vector3.new(420, 4, 420)
    part.CFrame = cFrame
    part.Color = color
    part.Material = snow
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = clearing

    for index = 1, 44 do
        local v62 = ((index / 44) * math.pi) * 2 + random:NextNumber(-0.05, 0.05)
        local v63 = random:NextNumber(196, 232)
        tree(clearing, setAt * CFrame.new(math.cos(v62) * v63, 0, math.sin(v62) * v63), random:NextNumber(1.3, 2.2), random)
    end

    for index = 1, 20 do
        local v65 = index % 2 ~= 0 and -1 or 1
        local v66 = math.rad((random:NextNumber(55, 125))) * v65
        local v67 = random:NextNumber(100, 165)
        tree(clearing, setAt * CFrame.new(math.cos(v66) * v67, 0, math.sin(v66) * v67), random:NextNumber(1, 1.7), random)
    end

    for _ = 1, 16 do
        local v69 = random:NextNumber(0, math.tau)
        local v70 = random:NextNumber(48, 185)
        local y = random:NextNumber(1.2, 3.4)
        local size = Vector3.new(y * 1.5, y, y * 1.2)
        local cFrame2 = setAt * CFrame.new(math.cos(v69) * v70, y * 0.3, math.sin(v69) * v70) * CFrame.Angles(0, v69, random:NextNumber(-0.25, 0.25))
        local slate = Enum.Material.Slate
        local part2 = Instance.new("Part")
        part2.Anchored = true
        part2.CanCollide = false
        part2.CanQuery = false
        part2.CanTouch = false
        part2.CastShadow = true
        part2.Size = size
        part2.CFrame = cFrame2
        part2.Color = color5
        part2.Material = slate
        part2.TopSurface = Enum.SurfaceType.Smooth
        part2.BottomSurface = Enum.SurfaceType.Smooth
        part2.Parent = clearing
    end

    local v76 = setAt * CFrame.new(0, 0, -30)
    local ice = Enum.Material.Ice
    local cFrame3 = v76 * CFrame.new(0, 0.06, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
    local part3 = Instance.new("Part")
    part3.Anchored = true
    part3.CanCollide = false
    part3.CanQuery = false
    part3.CanTouch = false
    part3.CastShadow = false
    part3.Size = Vector3.new(0.11999999731779099, 18, 18)
    part3.CFrame = cFrame3
    part3.Color = color4
    part3.Material = ice
    part3.TopSurface = Enum.SurfaceType.Smooth
    part3.BottomSurface = Enum.SurfaceType.Smooth
    part3.Parent = clearing
    part3.Shape = Enum.PartType.Cylinder
    local v80 = setAt * CFrame.new(-90, 0, 0)
    local ice2 = Enum.Material.Ice
    local cFrame4 = v80 * CFrame.new(0, 0.06, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
    local part4 = Instance.new("Part")
    part4.Anchored = true
    part4.CanCollide = false
    part4.CanQuery = false
    part4.CanTouch = false
    part4.CastShadow = false
    part4.Size = Vector3.new(0.11999999731779099, 52, 52)
    part4.CFrame = cFrame4
    part4.Color = color4
    part4.Material = ice2
    part4.TopSurface = Enum.SurfaceType.Smooth
    part4.BottomSurface = Enum.SurfaceType.Smooth
    part4.Parent = clearing
    part4.Shape = Enum.PartType.Cylinder
    local cFrame5 = setAt * CFrame.new(170, 0.05, 0)
    local snow2 = Enum.Material.Snow
    local part5 = Instance.new("Part")
    part5.Anchored = true
    part5.CanCollide = false
    part5.CanQuery = false
    part5.CanTouch = false
    part5.CastShadow = false
    part5.Size = Vector3.new(12, 0.10000000149011612, 46)
    part5.CFrame = cFrame5
    part5.Color = color2
    part5.Material = snow2
    part5.TopSurface = Enum.SurfaceType.Smooth
    part5.BottomSurface = Enum.SurfaceType.Smooth
    part5.Parent = clearing

    for _, x in {162.5, 177.5} do
        local cFrame6 = setAt * CFrame.new(x, 0.3, 0) * CFrame.Angles(0, 0, 0)
        local snow3 = Enum.Material.Snow
        local part6 = Instance.new("Part")
        part6.Anchored = true
        part6.CanCollide = false
        part6.CanQuery = false
        part6.CanTouch = false
        part6.CastShadow = false
        part6.Size = Vector3.new(3, 1.100000023841858, 46)
        part6.CFrame = cFrame6
        part6.Color = color
        part6.Material = snow3
        part6.TopSurface = Enum.SurfaceType.Smooth
        part6.BottomSurface = Enum.SurfaceType.Smooth
        part6.Parent = clearing
    end

    clearing.Parent = a53.root

    return clearing
end

function v6.LobbySpot()
    --[[
      name: LobbySpot
      line: 116
      upvalues:
        v6 (copy, index: 1)
        players (copy, index: 2)
        workspace (copy, index: 3)
    ]]
    local y
    local lobbySpot = v6.LOBBY_SPOT
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    local filterDescendantsInstances = {}

    for _, player in players:GetPlayers() do
        if player.Character then
            table.insert(filterDescendantsInstances, player.Character)
        end
    end

    if const trailerSet = workspace:FindFirstChild("TrailerSet") then
        table.insert(filterDescendantsInstances, trailerSet)
    end

    raycastParams.FilterDescendantsInstances = filterDescendantsInstances
    raycastParams.IgnoreWater = true
    y = if const raycastResult = workspace:Raycast(Vector3.new(lobbySpot.X, lobbySpot.Y + 60, lobbySpot.Z), Vector3.new(0, -120, 0), raycastParams) then raycastResult.Position.Y else lobbySpot.Y

    return CFrame.new(lobbySpot.X, y, lobbySpot.Z)
end

function v6.Root()
    --[[
      name: Root
      line: 138
      upvalues:
        workspace (copy, index: 1)
    ]]
    if const trailerSet2 = workspace:FindFirstChild("TrailerSet") then
        trailerSet2:Destroy()
    end

    local trailerSet = Instance.new("Folder")
    trailerSet.Name = "TrailerSet"

    local fx = Instance.new("Folder")
    fx.Name = "FX"
    fx.Parent = trailerSet
    trailerSet.Parent = workspace

    return trailerSet, fx
end

local isBusy = false
local v104 = false

function v6.RequestKit()
    --[[
      name: RequestKit
      line: 160
      upvalues:
        isBusy (ref,  index: 1)
        localPlayer (copy, index: 2)
        contentProvider (copy, index: 3)
        v104 (ref,  index: 4)
    ]]
    if isBusy then
        return
    end

    isBusy = true

    task.spawn(
        function()
            --[[
              line: 165
              upvalues:
                localPlayer (copy, index: 1)
                contentProvider (copy, index: 2)
                v104 (ref,  index: 3)
                isBusy (ref,  index: 4)
            ]]
            local success = pcall(
                function()
                    --[[
                      line: 166
                      upvalues:
                        localPlayer (copy, index: 1)
                        contentProvider (copy, index: 2)
                    ]]
                    local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 10)

                    if const trailerKit = remotes and remotes:WaitForChild("TrailerKit", 10) then
                        trailerKit:InvokeServer()
                    end

                    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")

                    if const trailerKit2 = playerGui and playerGui:WaitForChild("TrailerKit", 10) then
                        contentProvider:PreloadAsync({trailerKit2})
                    end
                end
            )

            v104 = true

            if not success then
                isBusy = false
            end
        end
    )
end

function v6.KitLoaded()
    --[[
      name: KitLoaded
      line: 188
      upvalues:
        v104 (ref, index: 1)
    ]]
    return v104
end

function v6.Kit()
    --[[
      name: Kit
      line: 192
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
    return playerGui and playerGui:FindFirstChild("TrailerKit")
end

v6.SPOTS = {Pass = CFrame.new(6, 0, -40) * CFrame.Angles(0, 1.5707963267948966, 0), Crates = CFrame.new(70, 0, -60), Duo = CFrame.new(-2, 0, -42) * CFrame.Angles(0, 1.5707963267948966, 0), Ranked = CFrame.new(-6, 0, -36) * CFrame.Angles(0, 4.71238898038469, 0), Hero = CFrame.new(14, 0, -34) * CFrame.Angles(0, 1.5707963267948966, 0)}
v6.ground = 0

function v6.GroundAt(a111, x: number, z: number)
    --[[
      name: GroundAt
      line: 210
      upvalues:
        workspace (copy, index: 1)
    ]]
    local set = a111.set
    if not set then
        return 0
    end

    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Include
    raycastParams.FilterDescendantsInstances = {set}
    return if const raycastResult = workspace:Raycast(a111.mapAt * Vector3.new(x, 200, z), Vector3.new(0, -400, 0), raycastParams) then a111.mapAt:PointToObjectSpace(raycastResult.Position).Y else 0
end

function v6.Spot(a117, spotKey, a119)
    --[[
      name: Spot
      line: 227
      upvalues:
        v6 (copy, index: 1)
    ]]
    if not a117.set then
        return a117.setAt * a119
    end

    local v120 = v6.SPOTS[spotKey] or CFrame.new()
    local position = v120.Position
    local y = v6.GroundAt(a117, position.X, position.Z)

    return a117.mapAt * CFrame.new(position.X, y, position.Z) * v120.Rotation
end

function v6.PlaceSet(a123)
    --[[
      name: PlaceSet
      line: 237
      upvalues:
        v6 (copy, index: 1)
    ]]
    local v124 = v6.Kit()
    local set = v124 and v124:FindFirstChild("Set")

    if not set or not set:IsA("Model") then
        return false
    end

    a123.mapAt = a123.setAt
    set:PivotTo(a123.mapAt)
    set.Parent = a123.root
    a123.set = set
    a123.preset = set:GetAttribute("LightingPreset")

    return true
end

function v6.ReturnKit(a126)
    --[[
      name: ReturnKit
      line: 252
      upvalues:
        v6 (copy, index: 1)
    ]]
    local parent = v6.Kit()
    if not parent then
        return
    end

    pcall(
        function()
            --[[
              line: 257
              upvalues:
                a126 (copy, index: 1)
                parent (copy, index: 2)
            ]]
            local set = a126 and a126.set

            if set and set.Parent ~= parent then
                set.Parent = parent
            end
        end
    )
end

local v129 = nil

local function hideModel(character: Model?)
    --[[
      name: hideModel
      line: 270
      upvalues:
        v129 (ref, index: 1)
    ]]
    for _, descendant in character:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            if descendant.LocalTransparencyModifier ~= 1 then
                descendant.LocalTransparencyModifier = 1
                v129.ltm[descendant] = true
            end
        elseif descendant:IsA("BillboardGui") and descendant.Enabled then
            descendant.Enabled = false
            v129.guis[descendant] = true
        end
    end
end

function v6.Takeover(a134)
    --[[
      name: Takeover
      line: 286
      upvalues:
        v129 (ref,  index: 1)
        workspace (copy, index: 2)
        contextActionService (copy, index: 3)
        lighting (copy, index: 4)
        v6 (copy, index: 5)
    ]]
    if v129 then
        return
    end

    local camera = workspace.CurrentCamera
    v129 = {lastHide = 0, camType = camera.CameraType, camCf = camera.CFrame, fov = camera.FieldOfView, subject = camera.CameraSubject, effects = {}, ltm = {}, guis = {}}
    contextActionService:BindActionAtPriority(
        "TrailerSink",
        function()
            --[[
              line: 302
            ]]
            return Enum.ContextActionResult.Sink
        end,
        false,
        3000,
        Enum.PlayerActions.CharacterForward,
        Enum.PlayerActions.CharacterBackward,
        Enum.PlayerActions.CharacterLeft,
        Enum.PlayerActions.CharacterRight,
        Enum.PlayerActions.CharacterJump
    )

    for _, instance in {lighting, camera} do
        for _, child in instance:GetChildren() do
            if not child:IsA("BlurEffect") and not child:IsA("DepthOfFieldEffect") then
                continue
            end

            if child.Enabled and child:GetAttribute("TrailerOwned") ~= true then
                child.Enabled = false
                v129.effects[child] = true
            end
        end
    end

    v6.Frame(a134, true)
end

function v6.Frame(a140, a141)
    --[[
      name: Frame
      line: 318
      upvalues:
        v129 (ref,  index: 1)
        localPlayer (copy, index: 2)
        hideModel (copy, index: 3)
        players (copy, index: 4)
    ]]
    if not v129 then
        return
    elseif const character = localPlayer.Character then
        hideModel(character)
    end

    local timestamp = os.clock()

    if a141 or 0.3 < timestamp - v129.lastHide then
        v129.lastHide = timestamp

        for _, player in players:GetPlayers() do
            if player ~= localPlayer and player.Character then
                hideModel(player.Character)
            end
        end
    end
end

local function restoreCamera(a147)
    --[[
      name: restoreCamera
      line: 337
      upvalues:
        workspace (copy, index: 1)
    ]]
    if not a147 or a147.camRestored then
        return
    end

    a147.camRestored = true

    pcall(
        function()
            --[[
              line: 342
              upvalues:
                workspace (copy, index: 1)
                a147 (copy, index: 2)
            ]]
            local camera = workspace.CurrentCamera
            camera.CameraType = a147.camType

            if a147.subject and a147.subject.Parent then
                camera.CameraSubject = a147.subject
            end

            camera.FieldOfView = a147.fov
            camera.CFrame = a147.camCf
        end
    )
end

function v6.RestoreCamera()
    --[[
      name: RestoreCamera
      line: 352
      upvalues:
        v129 (ref,  index: 1)
        workspace (copy, index: 2)
    ]]
    local v149 = v129

    if v149 and not v149.camRestored then
        v149.camRestored = true

        pcall(
            function()
                --[[
                  line: 342
                  upvalues:
                    workspace (copy, index: 1)
                    v149 (copy, index: 2)
                ]]
                local camera = workspace.CurrentCamera
                camera.CameraType = v149.camType

                if v149.subject and v149.subject.Parent then
                    camera.CameraSubject = v149.subject
                end

                camera.FieldOfView = v149.fov
                camera.CFrame = v149.camCf
            end
        )
    end
end

function v6.Teardown(a151)
    --[[
      name: Teardown
      line: 356
      upvalues:
        v129 (ref,  index: 1)
        workspace (copy, index: 2)
        contextActionService (copy, index: 3)
        v6 (copy, index: 4)
    ]]
    if const v152 = v129 then
        v129 = nil

        if v152 and not v152.camRestored then
            v152.camRestored = true

            pcall(
                function()
                    --[[
                      line: 342
                      upvalues:
                        workspace (copy, index: 1)
                        v152 (copy, index: 2)
                    ]]
                    local camera = workspace.CurrentCamera
                    camera.CameraType = v152.camType

                    if v152.subject and v152.subject.Parent then
                        camera.CameraSubject = v152.subject
                    end

                    camera.FieldOfView = v152.fov
                    camera.CFrame = v152.camCf
                end
            )
        end

        pcall(
            function()
                --[[
                  line: 361
                  upvalues:
                    v152 (copy, index: 1)
                ]]
                for v154 in v152.effects do
                    if v154.Parent then
                        v154.Enabled = true
                    end
                end
            end
        )

        pcall(
            function()
                --[[
                  line: 368
                  upvalues:
                    v152 (copy, index: 1)
                ]]
                for v155 in v152.ltm do
                    if v155.Parent then
                        v155.LocalTransparencyModifier = 0
                    end
                end
            end
        )

        pcall(
            function()
                --[[
                  line: 375
                  upvalues:
                    v152 (copy, index: 1)
                ]]
                for v156 in v152.guis do
                    if v156.Parent then
                        v156.Enabled = true
                    end
                end
            end
        )

        pcall(
            function()
                --[[
                  line: 382
                  upvalues:
                    contextActionService (copy, index: 1)
                ]]
                contextActionService:UnbindAction("TrailerSink")
            end
        )
    end

    v6.ReturnKit(a151)

    pcall(
        function()
            --[[
              line: 387
              upvalues:
                a151 (copy, index: 1)
                workspace (copy, index: 2)
            ]]
            if const v157 = if a151 then a151.root else nil then
                v157:Destroy()
            end

            if const trailerSet = workspace:FindFirstChild("TrailerSet") then
                trailerSet:Destroy()
            end
        end
    )
end

return v6