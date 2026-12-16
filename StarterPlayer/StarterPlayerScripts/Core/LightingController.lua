local lighting = game:GetService("Lighting")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local workspace = game:GetService("Workspace")
local Config = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Config"))
local LobbyTheme = require(replicatedStorage.Shared:WaitForChild("LobbyTheme"))
local v8 = {}
local localPlayer = players.LocalPlayer
local attributeNames = {"ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "ExposureCompensation", "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ShadowSoftness", "GeographicLatitude", "ColorShift_Top", "ColorShift_Bottom", "FogColor", "FogStart", "FogEnd"}
local v11 = {Atmosphere = true, Sky = true, BloomEffect = true, ColorCorrectionEffect = true, SunRaysEffect = true, DepthOfFieldEffect = true, BlurEffect = true}
local v12 = {}
local v13 = {}
local v14 = {}
local v15 = {}
local v16 = nil
local instance = nil
local v18 = ""
local count = 0
local coreLightingStash = Instance.new("Folder")
coreLightingStash.Name = "CoreLightingStash"

local coreTransition = Instance.new("ColorCorrectionEffect")
coreTransition.Name = "CoreTransition"
coreTransition.Enabled = false

local function presetsFolder()
    --[[
      name: presetsFolder
      line: 71
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    return replicatedStorage:FindFirstChild("Lighting")
end

local function getPreset(childName: string)
    --[[
      name: getPreset
      line: 75
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local lighting = replicatedStorage:FindFirstChild("Lighting")

    if lighting and childName then
        return (lighting:FindFirstChild(childName))
    end

    return nil
end

local function arenaOf(childName: string)
    --[[
      name: arenaOf
      line: 80
      upvalues:
        workspace (copy, index: 1)
    ]]
    if type(childName) ~= "string" or childName == "" then
        return nil
    end

    local arenas = workspace:FindFirstChild("Arenas")

    return arenas and arenas:FindFirstChild(childName)
end

local function seenMatch()
    --[[
      name: seenMatch
      line: 89
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local v30 = if localPlayer:GetAttribute("State") == "Match" then localPlayer:GetAttribute("MatchId") else localPlayer:GetAttribute("Spectating")

    if type(v30) ~= "string" then
        return ""
    end

    return v30
end

local function wantedName()
    --[[
      name: wantedName
      line: 95
      upvalues:
        localPlayer (copy, index: 1)
        workspace (copy, index: 2)
        replicatedStorage (copy, index: 3)
        v16 (ref,  index: 4)
    ]]
    local v32
    local v33
    local child
    local v35 = if localPlayer:GetAttribute("State") == "Match" then localPlayer:GetAttribute("MatchId") else localPlayer:GetAttribute("Spectating")

    if type(v35) ~= "string" then
        v32 = ""
    else
        v32 = v35
    end

    if v32 == "" then
        return "Lobby"
    end

    local v36 = if localPlayer:GetAttribute("State") == "Match" then localPlayer:GetAttribute("MatchId") else localPlayer:GetAttribute("Spectating")

    if type(v36) ~= "string" then
        v33 = ""
    else
        v33 = v36
    end

    if type(v33) ~= "string" or v33 == "" then
        child = nil
    else
        local arenas = workspace:FindFirstChild("Arenas")
        child = arenas and arenas:FindFirstChild(v33)
    end

    if not child then
        return v16 or "Lobby"
    end

    local v38 = child:GetAttribute("LightingPreset")

    if type(v38) == "string" and v38 ~= "" then
        local lighting = replicatedStorage:FindFirstChild("Lighting")
        local instance = if lighting and v38 then lighting:FindFirstChild(v38) else nil
        if instance then
            return v38
        end
    end

    local v41 = child:GetAttribute("MapId")

    if type(v41) == "string" then
        local lighting = replicatedStorage:FindFirstChild("Lighting")
        local instance = if lighting and v41 then lighting:FindFirstChild(v41) else nil
        if instance then
            return v41
        end
    end

    if type(v38) == "string" and v38 ~= "" then
        return v38
    end

    return "Lobby"
end

local function restoreDefaults()
    --[[
      name: restoreDefaults
      line: 114
      upvalues:
        v12 (copy, index: 1)
        lighting (copy, index: 2)
        v14 (copy, index: 3)
        v15 (copy, index: 4)
    ]]
    for v45, v46 in v12 do
        pcall(
            function()
                --[[
                  line: 116
                  upvalues:
                    lighting (copy, index: 1)
                    v45 (copy, index: 2)
                    v46 (copy, index: 3)
                ]]
                lighting[v45] = v46
            end
        )
    end

    for _, v48 in v14 do
        v48:Destroy()
    end

    table.clear(v14)

    for _, v50 in v15 do
        v50.Parent = lighting
    end

    table.clear(v15)
end

local function applyNow(instance2: Instance?)
    --[[
      name: applyNow
      line: 130
      upvalues:
        restoreDefaults (copy, index: 1)
        instance (ref,  index: 2)
        attributeNames (copy, index: 3)
        lighting (copy, index: 4)
        v11 (copy, index: 5)
        v13 (copy, index: 6)
        coreLightingStash (copy, index: 7)
        v15 (copy, index: 8)
        v14 (copy, index: 9)
        LobbyTheme (copy, index: 10)
        replicatedStorage (copy, index: 11)
    ]]
    restoreDefaults()
    instance = instance2

    if not instance2 then
        return
    end

    for _, attributeName in attributeNames do
        local v55 = instance2:GetAttribute(attributeName)
        if v55 ~= nil then
            pcall(
                function()
                    --[[
                      line: 139
                      upvalues:
                        lighting (copy, index: 1)
                        attributeName (copy, index: 2)
                        v55 (copy, index: 3)
                    ]]
                    lighting[attributeName] = v55
                end
            )
        end
    end

    local v56 = {}

    for _, child in instance2:GetChildren() do
        if v11[child.ClassName] then
            v56[child.ClassName] = true
        end
    end

    for _, child in lighting:GetChildren() do
        if v13[child] and v56[child.ClassName] then
            child.Parent = coreLightingStash
            table.insert(v15, child)
        end
    end

    for _, child in instance2:GetChildren() do
        if v11[child.ClassName] then
            local child2 = child:Clone()
            child2.Parent = lighting
            table.insert(v14, child2)
        end
    end

    if const v64 = if instance2.Name == "Lobby" then LobbyTheme.Get() else nil then
        local instance3

        for v66, v67 in v64.lighting do
            pcall(
                function()
                    --[[
                      line: 167
                      upvalues:
                        lighting (copy, index: 1)
                        v66 (copy, index: 2)
                        v67 (copy, index: 3)
                    ]]
                    lighting[v66] = v67
                end
            )
        end

        if v64.sky then
            local v68 = v64.sky
            local lighting2 = replicatedStorage:FindFirstChild("Lighting")
            instance3 = if lighting2 and v68 then lighting2:FindFirstChild(v68) else nil
        else
            instance3 = nil
        end

        if const sky = instance3 and instance3:FindFirstChildOfClass("Sky") then
            for index = #v14, 1, -1 do
                if v14[index]:IsA("Sky") then
                    v14[index]:Destroy()
                    table.remove(v14, index)
                end
            end

            for _, child in lighting:GetChildren() do
                if v13[child] and child:IsA("Sky") then
                    child.Parent = coreLightingStash
                    table.insert(v15, child)
                end
            end

            local sky2 = sky:Clone()

            if const skyMoon = v64.skyMoon then
                local sunDirection = lighting:GetSunDirection()
                sky2.SkyboxOrientation = Vector3.new(0, math.deg(math.atan2(skyMoon.Z, skyMoon.X) - math.atan2(sunDirection.Z, sunDirection.X)), 0)
            end

            sky2.Parent = lighting
            table.insert(v14, sky2)
        end

        for _, v78 in v14 do
            if const effect = v64.effects[v78.ClassName] then
                for v80, v81 in effect do
                    pcall(
                        function()
                            --[[
                              line: 203
                              upvalues:
                                v78 (copy, index: 1)
                                v80 (copy, index: 2)
                                v81 (copy, index: 3)
                            ]]
                            v78[v80] = v81
                        end
                    )
                end
            end
        end
    end
end

local function landed()
    --[[
      name: landed
      line: 213
      upvalues:
        localPlayer (copy, index: 1)
        workspace (copy, index: 2)
        Config (copy, index: 3)
    ]]
    if localPlayer:GetAttribute("State") ~= "Match" then
        local v83
        local v84 = if localPlayer:GetAttribute("State") == "Match" then localPlayer:GetAttribute("MatchId") else localPlayer:GetAttribute("Spectating")

        if type(v84) ~= "string" then
            v83 = ""
        else
            v83 = v84
        end

        if v83 ~= "" then
            local v85
            local child
            local v87 = if localPlayer:GetAttribute("State") == "Match" then localPlayer:GetAttribute("MatchId") else localPlayer:GetAttribute("Spectating")

            if type(v87) ~= "string" then
                v85 = ""
            else
                v85 = v87
            end

            if type(v85) ~= "string" then
                child = nil
            elseif v85 ~= "" then
                local arenas = workspace:FindFirstChild("Arenas")
                child = arenas and arenas:FindFirstChild(v85)
            else
                child = nil
            end

            local ringCenterX = child and child:GetAttribute("RingCenterX")
            local ringCenterZ = child and child:GetAttribute("RingCenterZ")
            local camera = workspace.CurrentCamera

            if type(ringCenterX) ~= "number" or type(ringCenterZ) ~= "number" or not camera then
                return false
            end

            local position = camera.CFrame.Position

            return Vector2.new(position.X - ringCenterX, position.Z - ringCenterZ).Magnitude < 600
        end
    end

    local instance = localPlayer.Character
    instance = instance and instance:FindFirstChild("HumanoidRootPart")

    if not instance or not instance:IsA("BasePart") then
        return false
    end

    local child
    local position = instance.Position

    if localPlayer:GetAttribute("State") ~= "Match" then
        return Vector2.new(position.X - Config.LOBBY_CENTER.X, position.Z - Config.LOBBY_CENTER.Z).Magnitude < Config.LOBBY_HALF_SIZE + 200
    end

    local v96 = localPlayer:GetAttribute("MatchId")

    if type(v96) ~= "string" or v96 == "" then
        child = nil
    else
        local arenas = workspace:FindFirstChild("Arenas")
        child = arenas and arenas:FindFirstChild(v96)
    end

    local ringCenterX = child and child:GetAttribute("RingCenterX")
    local ringCenterZ = child and child:GetAttribute("RingCenterZ")

    if type(ringCenterX) == "number" and type(ringCenterZ) == "number" then
        return Vector2.new(position.X - ringCenterX, position.Z - ringCenterZ).Magnitude < 600
    end

    return false
end

local function fade(tintColor, a102: number)
    --[[
      name: fade
      line: 241
      upvalues:
        tweenService (copy, index: 1)
        coreTransition (copy, index: 2)
    ]]
    local tween = tweenService:Create(coreTransition, TweenInfo.new(a102, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {TintColor = tintColor})
    tween:Play()

    return tween
end

local function refresh(a105)
    --[[
      name: refresh
      line: 247
      upvalues:
        wantedName (copy, index: 1)
        replicatedStorage (copy, index: 2)
        LobbyTheme (copy, index: 3)
        v16 (ref,  index: 4)
        instance (ref,  index: 5)
        v18 (ref,  index: 6)
        coreTransition (copy, index: 7)
        count (ref,  index: 8)
        applyNow (copy, index: 9)
        fade (copy, index: 10)
        landed (copy, index: 11)
    ]]
    local childName = wantedName()
    local lighting = replicatedStorage:FindFirstChild("Lighting")
    local instance2 = if lighting and childName then lighting:FindFirstChild(childName) else nil
    local v109 = childName ~= "Lobby" and "" or LobbyTheme.Name()

    if childName == v16 and instance2 == instance and v109 == v18 and not coreTransition.Enabled then
        return
    end

    v18 = v109
    count += 1
    local v110 = count
    local v111 = v16 ~= nil and childName ~= v16
    v16 = childName

    if a105 and v111 or coreTransition.Enabled then
        task.spawn(
            function()
                --[[
                  line: 264
                  upvalues:
                    coreTransition (copy, index: 1)
                    fade (copy, index: 2)
                    v110 (copy, index: 3)
                    count (ref,  index: 4)
                    landed (copy, index: 5)
                    applyNow (copy, index: 6)
                    childName (copy, index: 7)
                    replicatedStorage (copy, index: 8)
                ]]
                coreTransition.Enabled = true
                fade(Color3.new(0.05, 0.05, 0.06), 0.25).Completed:Wait()
                local v112 = os.clock() + 2.5

                while os.clock() < v112 and v110 == count do
                    if landed() then
                        break
                    end

                    task.wait(0.05)
                end

                if v110 ~= count then
                    return
                end

                local childName2 = childName
                local lighting = replicatedStorage:FindFirstChild("Lighting")
                local instance = if lighting and childName2 then lighting:FindFirstChild(childName2) else nil
                applyNow(instance)
                task.wait(0.1)

                if v110 ~= count then
                    return
                end

                fade(Color3.new(1, 1, 1), 0.45).Completed:Wait()

                if v110 == count then
                    coreTransition.Enabled = false
                end
            end
        )

        return
    end

    applyNow(instance2)
end

function v8.Current()
    --[[
      name: Current
      line: 287
      upvalues:
        v16 (ref, index: 1)
    ]]
    return v16
end

function v8.Start()
    --[[
      name: Start
      line: 291
      upvalues:
        attributeNames (copy, index: 1)
        lighting (copy, index: 2)
        v12 (copy, index: 3)
        v13 (copy, index: 4)
        coreTransition (copy, index: 5)
        refresh (copy, index: 6)
        localPlayer (copy, index: 7)
        LobbyTheme (copy, index: 8)
        replicatedStorage (copy, index: 9)
        workspace (copy, index: 10)
    ]]
    for _, v117 in attributeNames do
        local success, result = pcall(
            function()
                --[[
                  line: 293
                  upvalues:
                    lighting (copy, index: 1)
                    v117 (copy, index: 2)
                ]]
                return lighting[v117]
            end
        )
        if success then
            v12[v117] = result
        end
    end

    for _, child in lighting:GetChildren() do
        v13[child] = true
    end

    coreTransition.Parent = lighting
    refresh(false)
    localPlayer:GetAttributeChangedSignal("State"):Connect(
        function()
            --[[
              line: 306
              upvalues:
                refresh (copy, index: 1)
            ]]
            refresh(true)
        end
    )
    localPlayer:GetAttributeChangedSignal("MatchId"):Connect(
        function()
            --[[
              line: 309
              upvalues:
                refresh (copy, index: 1)
            ]]
            refresh(true)
        end
    )
    localPlayer:GetAttributeChangedSignal("Spectating"):Connect(
        function()
            --[[
              line: 312
              upvalues:
                refresh (copy, index: 1)
            ]]
            refresh(true)
        end
    )
    LobbyTheme.Changed(
        function()
            --[[
              line: 315
              upvalues:
                refresh (copy, index: 1)
            ]]
            refresh(false)
        end
    )

    local function watchPresets(a123)
        --[[
          name: watchPresets
          line: 320
          upvalues:
            refresh (copy, index: 1)
        ]]
        a123.ChildAdded:Connect(
            function()
                --[[
                  line: 321
                  upvalues:
                    refresh (copy, index: 1)
                ]]
                task.defer(refresh, false)
            end
        )
        refresh(false)
    end

    if const lighting2 = replicatedStorage:FindFirstChild("Lighting") then
        lighting2.ChildAdded:Connect(
            function()
                --[[
                  line: 321
                  upvalues:
                    refresh (copy, index: 1)
                ]]
                task.defer(refresh, false)
            end
        )
        refresh(false)
    else
        local childAddedConnection = nil

        childAddedConnection = replicatedStorage.ChildAdded:Connect(
            function(child: Instance)
                --[[
                  line: 331
                  upvalues:
                    childAddedConnection (ref,  index: 1)
                    refresh (copy, index: 2)
                ]]
                if child.Name == "Lighting" then
                    childAddedConnection:Disconnect()
                    child.ChildAdded:Connect(
                        function()
                            --[[
                              line: 321
                              upvalues:
                                refresh (copy, index: 1)
                            ]]
                            task.defer(refresh, false)
                        end
                    )
                    refresh(false)
                end
            end
        )
    end

    task.spawn(
        function()
            --[[
              line: 338
              upvalues:
                workspace (copy, index: 1)
                localPlayer (copy, index: 2)
                refresh (copy, index: 3)
            ]]
            if const arenas = workspace:WaitForChild("Arenas", 60) then
                arenas.ChildAdded:Connect(
                    function(child: Instance)
                        --[[
                          line: 341
                          upvalues:
                            localPlayer (copy, index: 1)
                            refresh (copy, index: 2)
                        ]]
                        local v129
                        local name = child.Name
                        local v131 = if localPlayer:GetAttribute("State") == "Match" then localPlayer:GetAttribute("MatchId") else localPlayer:GetAttribute("Spectating")

                        if type(v131) ~= "string" then
                            v129 = ""
                        else
                            v129 = v131
                        end

                        if name == v129 then
                            task.defer(refresh, true)
                        end
                    end
                )
            end
        end
    )
end

return v8