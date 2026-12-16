local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local workspace = game:GetService("Workspace")
local LobbyTheme = require(replicatedStorage.Shared:WaitForChild("LobbyTheme"))
local localPlayer = players.LocalPlayer
local LightingController = nil
pcall(
    function()
        --[[
          line: 20
          upvalues:
            LightingController (ref, index: 1)
        ]]
        LightingController = require(script.Parent.Parent.Core.LightingController)
    end
)
local part = nil
local particleEmitter = nil
local v11 = nil

local function build(a13)
    --[[
      name: build
      line: 28
      upvalues:
        userInputService (copy, index: 1)
        part (ref,  index: 2)
        particleEmitter (ref,  index: 3)
    ]]
    local lobbySnowfall = Instance.new("Part")
    lobbySnowfall.Name = "LobbySnowfall"
    lobbySnowfall.Anchored = true
    lobbySnowfall.CanCollide = false
    lobbySnowfall.CanQuery = false
    lobbySnowfall.CanTouch = false
    lobbySnowfall.CastShadow = false
    lobbySnowfall.Transparency = 1
    lobbySnowfall.Size = Vector3.new(a13.width, 1, a13.width)

    local snow = Instance.new("ParticleEmitter")
    snow.Name = "Snow"
    snow.Texture = "rbxasset://textures/particles/smoke_main.dds"
    snow.Color = ColorSequence.new(a13.color)
    snow.LightEmission = 0
    snow.LightInfluence = 1
    snow.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.08, 0.2), NumberSequenceKeypoint.new(0.88, 0.3), NumberSequenceKeypoint.new(1, 1)})
    snow.Size = NumberSequence.new(a13.size)
    snow.Lifetime = a13.lifetime
    snow.Speed = a13.speed
    snow.SpreadAngle = Vector2.new(16, 16)
    snow.EmissionDirection = Enum.NormalId.Bottom
    snow.Acceleration = Vector3.new(1, 0, 0.5)
    snow.Drag = 0.2
    snow.RotSpeed = NumberRange.new(-50, 50)
    snow.Rotation = NumberRange.new(0, 360)
    snow.Shape = Enum.ParticleEmitterShape.Box
    snow.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    local v16 = userInputService.TouchEnabled and not userInputService.KeyboardEnabled
    snow.Rate = if v16 then a13.mobileRate else a13.rate
    snow.Enabled = false
    snow.Parent = lobbySnowfall
    part = lobbySnowfall
    particleEmitter = snow
end

local function teardown()
    --[[
      name: teardown
      line: 68
      upvalues:
        part (ref, index: 1)
        particleEmitter (ref, index: 2)
        v11 (ref, index: 3)
    ]]
    if part then
        part:Destroy()
    end

    part = nil
    particleEmitter = nil
    v11 = nil
end

local function themeChanged()
    --[[
      name: themeChanged
      line: 75
      upvalues:
        LobbyTheme (copy, index: 1)
        v11 (ref,  index: 2)
        part (ref,  index: 3)
        particleEmitter (ref,  index: 4)
        build (copy, index: 5)
    ]]
    local v19 = LobbyTheme.Get()
    v19 = v19 and v19.snowfall

    if v19 == v11 then
        return
    end

    if part then
        part:Destroy()
    end

    part = nil
    particleEmitter = nil
    v11 = nil

    if v19 then
        v11 = v19
        build(v19)
    end
end

local function inLobby()
    --[[
      name: inLobby
      line: 88
      upvalues:
        localPlayer (copy, index: 1)
        LightingController (ref,  index: 2)
        workspace (copy, index: 3)
    ]]
    if localPlayer:GetAttribute("State") == "Match" then
        return false
    end

    if LightingController then
        local success, result = pcall(LightingController.Current)

        if success and result ~= nil and result ~= "Lobby" then
            return false
        end
    end

    return workspace:FindFirstChild("Lobby") ~= nil
end

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.IgnoreWater = true

local function underRoof(position2: Vector3)
    --[[
      name: underRoof
      line: 104
      upvalues:
        localPlayer (copy, index: 1)
        raycastParams (copy, index: 2)
        workspace (copy, index: 3)
    ]]
    local filterDescendantsInstances = {}

    if localPlayer.Character then
        table.insert(filterDescendantsInstances, localPlayer.Character)
    end

    local position = position2

    for _ = 1, 4 do
        raycastParams.FilterDescendantsInstances = filterDescendantsInstances
        local raycastResult = workspace:Raycast(position, Vector3.new(0, (position2.Y + 60) - position.Y, 0), raycastParams)
        if not raycastResult then
            return false
        end

        local instance = raycastResult.Instance

        if not instance:IsA("BasePart") or not (0.9 < instance.Transparency) then
            return true
        end

        table.insert(filterDescendantsInstances, instance)
        position = raycastResult.Position
    end

    return false
end

local v31 = LobbyTheme.Get()
local snowfall = v31 and v31.snowfall

if snowfall ~= v11 then
    if part then
        part:Destroy()
    end

    part = nil
    particleEmitter = nil
    v11 = nil

    if snowfall then
        v11 = snowfall
        build(snowfall)
    end
end

LobbyTheme.Changed(themeChanged)
local timestamp = 0
local v34 = false

runService.RenderStepped:Connect(
    function()
        --[[
          line: 133
          upvalues:
            part (ref,  index: 1)
            particleEmitter (ref,  index: 2)
            workspace (copy, index: 3)
            timestamp (ref,  index: 4)
            localPlayer (copy, index: 5)
            LightingController (ref,  index: 6)
            underRoof (copy, index: 7)
            v34 (ref,  index: 8)
            v11 (ref,  index: 9)
        ]]
        local part2 = part
        local particleEmitter2 = particleEmitter

        if not part2 or not particleEmitter2 then
            return
        end

        local camera = workspace.CurrentCamera
        if not camera then
            return
        end

        local position = camera.CFrame.Position
        local timestamp2 = os.clock()

        if 0.4 < timestamp2 - timestamp then
            local enabled
            timestamp = timestamp2
            local trailer = localPlayer:GetAttribute("Trailer") == true

            if localPlayer:GetAttribute("State") ~= "Match" then
                if LightingController then
                    local success, result = pcall(LightingController.Current)

                    if success then
                        if result == nil then
                            enabled = workspace:FindFirstChild("Lobby") ~= nil
                        elseif result == "Lobby" then
                            enabled = workspace:FindFirstChild("Lobby") ~= nil
                        else
                            enabled = false
                        end
                    else
                        enabled = workspace:FindFirstChild("Lobby") ~= nil
                    end
                else
                    enabled = workspace:FindFirstChild("Lobby") ~= nil
                end
            else
                enabled = false
            end

            enabled = enabled and not underRoof(position) and not trailer

            if enabled ~= v34 then
                v34 = enabled
                particleEmitter2.Enabled = enabled

                if not (enabled) and (trailer or localPlayer:GetAttribute("State") == "Match") then
                    particleEmitter2:Clear()
                end
            end

            if part2.Parent ~= camera then
                part2.Parent = camera
            end
        end

        if v34 then
            local lookVector = camera.CFrame.LookVector
            local vector3 = Vector3.new(lookVector.X, 0, lookVector.Z) * 20
            local newCFrame = CFrame.new
            local x = position.X + vector3.X
            local y = position.Y
            local height = v11 and v11.height or 38
            part2.CFrame = newCFrame(x, y + height, position.Z + vector3.Z)
        end
    end
)