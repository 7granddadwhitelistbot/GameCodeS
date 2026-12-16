local contextActionService = game:GetService("ContextActionService")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local workspace = game:GetService("Workspace")
local v7 = {}
local localPlayer = players.LocalPlayer
local v9 = nil

local function rgb(a11: number, a12: number, a13: number)
    --[[
      name: rgb
      line: 29
    ]]
    return Color3.fromRGB(a11, a12, a13)
end

local function part(parent: Instance?, size: Vector3, cFrame: CFrame, color: Color3, material: Enum.Material)
    --[[
      name: part
      line: 33
    ]]
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = true
    part.CanQuery = false
    part.CanTouch = false
    part.Size = size
    part.CFrame = cFrame
    part.Color = color
    part.Material = material
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = parent
    return part
end

local function buildStage()
    --[[
      name: buildStage
      line: 50
      upvalues:
        workspace (copy, index: 1)
    ]]
    local skinFxShowcaseStage = Instance.new("Model")
    skinFxShowcaseStage.Name = "SkinFxShowcaseStage"
    local cframe = CFrame.new(Vector3.new(0, 900, 0))
    local cFrame = cframe * CFrame.new(0, -2, 0)
    local color = Color3.fromRGB(214, 226, 238)
    local snow = Enum.Material.Snow
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = true
    part.CanQuery = false
    part.CanTouch = false
    part.Size = Vector3.new(260, 4, 260)
    part.CFrame = cFrame
    part.Color = color
    part.Material = snow
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = skinFxShowcaseStage
    local random = Random.new(7)

    for index = 1, 26 do
        local v30 = ((index / 26) * math.pi) * 2 + random:NextNumber(-0.1, 0.1)
        local v31 = random:NextNumber(34, 70)
        local cframe2 = cframe * CFrame.new(math.cos(v30) * v31, 0, math.sin(v30) * v31)
        local v33 = random:NextNumber(0.8, 1.35)
        local size = Vector3.new(1.6, 5 * v33, 1.6)
        local cFrame2 = cframe2 * CFrame.new(0, 2.5 * v33, 0)
        local color2 = Color3.fromRGB(92, 66, 46)
        local wood = Enum.Material.Wood
        local part2 = Instance.new("Part")
        part2.Anchored = true
        part2.CanCollide = true
        part2.CanQuery = false
        part2.CanTouch = false
        part2.Size = size
        part2.CFrame = cFrame2
        part2.Color = color2
        part2.Material = wood
        part2.TopSurface = Enum.SurfaceType.Smooth
        part2.BottomSurface = Enum.SurfaceType.Smooth
        part2.Parent = skinFxShowcaseStage
        local v39 = 5 * v33

        for index2 = 1, 3 do
            local v41 = (4.2 - index2) * 2.3 * v33
            local v42 = index2 * 6 + 92
            local color3 = Color3.fromRGB(46, v42, 60)
            local size2 = Vector3.new(v41, 2.6 * v33, v41)
            local cFrame3 = cframe2 * CFrame.new(0, v39 + (1.3 * v33), 0) * CFrame.Angles(0, random:NextNumber(0, 1.5), 0)
            local grass = Enum.Material.Grass
            local part3 = Instance.new("Part")
            part3.Anchored = true
            part3.CanCollide = true
            part3.CanQuery = false
            part3.CanTouch = false
            part3.Size = size2
            part3.CFrame = cFrame3
            part3.Color = color3
            part3.Material = grass
            part3.TopSurface = Enum.SurfaceType.Smooth
            part3.BottomSurface = Enum.SurfaceType.Smooth
            part3.Parent = skinFxShowcaseStage
            local size3 = Vector3.new(v41 * 0.92, 0.5, v41 * 0.92)
            local cFrame4 = cframe2 * CFrame.new(0, (v39 + (2.6 * v33)) + 0.25, 0) * CFrame.Angles(0, random:NextNumber(0, 1.5), 0)
            local color4 = Color3.fromRGB(226, 236, 246)
            local snow2 = Enum.Material.Snow
            local part4 = Instance.new("Part")
            part4.Anchored = true
            part4.CanCollide = true
            part4.CanQuery = false
            part4.CanTouch = false
            part4.Size = size3
            part4.CFrame = cFrame4
            part4.Color = color4
            part4.Material = snow2
            part4.TopSurface = Enum.SurfaceType.Smooth
            part4.BottomSurface = Enum.SurfaceType.Smooth
            part4.Parent = skinFxShowcaseStage
            v39 += 2.6 * v33
        end
    end

    for _ = 1, 14 do
        local rotationY = random:NextNumber(0, math.tau)
        local v55 = random:NextNumber(8, 30)
        local v56 = random:NextNumber(0.8, 2.2)
        local size = Vector3.new(v56 * 1.4, v56, v56)
        local cFrame5 = cframe * CFrame.new(math.cos(rotationY) * v55, v56 * 0.35, math.sin(rotationY) * v55) * CFrame.Angles(0, rotationY, 0.2)
        local color5 = Color3.fromRGB(128, 134, 144)
        local slate = Enum.Material.Slate
        local part5 = Instance.new("Part")
        part5.Anchored = true
        part5.CanCollide = true
        part5.CanQuery = false
        part5.CanTouch = false
        part5.Size = size
        part5.CFrame = cFrame5
        part5.Color = color5
        part5.Material = slate
        part5.TopSurface = Enum.SurfaceType.Smooth
        part5.BottomSurface = Enum.SurfaceType.Smooth
        part5.Parent = skinFxShowcaseStage
    end

    skinFxShowcaseStage.Parent = workspace

    return skinFxShowcaseStage
end

local function cloneAvatar(cframe: CFrame)
    --[[
      name: cloneAvatar
      line: 82
      upvalues:
        localPlayer (copy, index: 1)
        workspace (copy, index: 2)
    ]]
    local character = localPlayer.Character
    if not character then
        return nil
    end

    local archivable = character.Archivable
    character.Archivable = true
    local success, skinFxShowcaseVictim = pcall(
        function()
            --[[
              line: 89
              upvalues:
                character (copy, index: 1)
            ]]
            return character:Clone()
        end
    )
    character.Archivable = archivable

    if not success or not skinFxShowcaseVictim then
        return nil
    end

    skinFxShowcaseVictim.Name = "SkinFxShowcaseVictim"

    for _, descendant in skinFxShowcaseVictim:GetDescendants() do
        if descendant:IsA("BaseScript")
            or descendant:IsA("Tool")
            or descendant:IsA("Sound")
            or descendant:IsA("ForceField")
            or descendant:IsA("BillboardGui")
        then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 0
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local humanoid = skinFxShowcaseVictim:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart = skinFxShowcaseVictim:FindFirstChild("HumanoidRootPart")

    if not humanoid or not humanoidRootPart then
        skinFxShowcaseVictim:Destroy()
        return nil
    end

    humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    humanoid.BreakJointsOnDeath = false
    humanoid.Health = humanoid.MaxHealth
    humanoidRootPart.Anchored = true
    skinFxShowcaseVictim:PivotTo(cframe * CFrame.new(0, humanoid.HipHeight + (humanoidRootPart.Size.Y / 2), 0))
    skinFxShowcaseVictim.Parent = workspace

    pcall(
        function()
            --[[
              line: 120
              upvalues:
                localPlayer (copy, index: 1)
                humanoid (copy, index: 2)
            ]]
            local playerScripts = localPlayer:WaitForChild("PlayerScripts")
            local AnimationIds = require(playerScripts:WaitForChild("Character"):WaitForChild("AnimationIds"))
            local v74 = if humanoid.RigType == Enum.HumanoidRigType.R6 then AnimationIds.R6 else AnimationIds.R15
            local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
            local animation = Instance.new("Animation")
            animation.AnimationId = v74.idle

            local v77 = animator:LoadAnimation(animation)
            v77.Looped = true
            v77:Play(0)
        end
    )

    return skinFxShowcaseVictim
end

local function fadeOut(victim, a80: number)
    --[[
      name: fadeOut
      line: 134
      upvalues:
        tweenService (copy, index: 1)
    ]]
    for _, instance in victim:GetDescendants() do
        if instance:IsA("BasePart") and instance.Transparency < 1 then
            local propertyTable = {Transparency = 1}
            tweenService:Create(instance, TweenInfo.new(a80), propertyTable):Play()
        elseif instance:IsA("Decal") then
            local propertyTable = {Transparency = 1}
            tweenService:Create(instance, TweenInfo.new(a80), propertyTable):Play()
        end
    end
end

function v7.IsOpen()
    --[[
      name: IsOpen
      line: 144
      upvalues:
        v9 (ref, index: 1)
    ]]
    return v9 ~= nil
end

function v7.Close()
    --[[
      name: Close
      line: 148
      upvalues:
        v9 (ref,  index: 1)
        contextActionService (copy, index: 2)
        workspace (copy, index: 3)
    ]]
    local v85 = v9
    if not v85 then
        return
    end

    v9 = nil
    v85.alive = false

    if v85.render then
        v85.render:Disconnect()
    end

    contextActionService:UnbindAction("SkinFxShowcaseSink")

    if v85.victim then
        v85.victim:Destroy()
    end

    if v85.stage then
        v85.stage:Destroy()
    end

    local camera = workspace.CurrentCamera
    game:GetService("Lighting").ClockTime = v85.clock
    local v87 = v85.effects or {}

    for v88 in v87 do
        if v88.Parent then
            v88.Enabled = true
        end
    end

    camera.CameraType = v85.camType
    camera.FieldOfView = v85.fov
    camera.CFrame = v85.camCf

    for v89 in v85.hidden do
        if v89.Parent then
            v89.Enabled = true
        end
    end

    if v85.gui then
        v85.gui:Destroy()
    end

    if v85.onClose then
        task.spawn(v85.onClose)
    end
end

function v7.Open(a90, a91, onClose)
    --[[
      name: Open
      line: 188
      upvalues:
        replicatedStorage (copy, index: 1)
        v7 (copy, index: 2)
        workspace (copy, index: 3)
        v9 (ref,  index: 4)
        localPlayer (copy, index: 5)
        contextActionService (copy, index: 6)
        buildStage (copy, index: 7)
        runService (copy, index: 8)
        cloneAvatar (copy, index: 9)
        fadeOut (copy, index: 10)
    ]]
    local SkinFx = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("SkinFx"))
    local v94 = SkinFx.Get(a91)
    SkinFx.Preload(a91)

    if not v94 then
        return false
    end

    v7.Close()
    local ui = a90.UI
    local theme = a90.Theme
    local colors = theme.Colors
    local fonts = theme.Fonts
    local camera = workspace.CurrentCamera
    local lighting = game:GetService("Lighting")
    local v101 = {alive = true, clock = lighting.ClockTime, hidden = {}, camType = camera.CameraType, camCf = camera.CFrame, fov = camera.FieldOfView, onClose = onClose}
    v9 = v101
    local playerGui = localPlayer:WaitForChild("PlayerGui")

    for _, child in playerGui:GetChildren() do
        if child:IsA("ScreenGui") and child.Enabled then
            child.Enabled = false
            v101.hidden[child] = true
        end
    end

    contextActionService:BindActionAtPriority(
        "SkinFxShowcaseSink",
        function()
            --[[
              line: 219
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
    v101.effects = {}

    for _, instance in {lighting, camera} do
        for _, child in instance:GetChildren() do
            if child:IsA("BlurEffect") or child:IsA("DepthOfFieldEffect") then
                if child.Enabled then
                    child.Enabled = false
                    v101.effects[child] = true
                end
            end
        end
    end

    lighting.ClockTime = 17.6
    v101.stage = buildStage()
    local cframe = CFrame.new(Vector3.new(0, 900, 0)) * CFrame.Angles(0, 3.490658503988659, 0)
    local gui, parent = ui.Screen("TR_SkinFxShowcase", 60, playerGui, {fullBleed = false})
    v101.gui = gui
    parent.BackgroundTransparency = 1
    local newUi = ui.new
    local v113 = {BackgroundTransparency = 1, Image = "rbxassetid://1526405635", ImageTransparency = 0.35, Size = UDim2.fromScale(1, 1), ImageColor3 = Color3.fromRGB(0, 0, 0), Parent = parent}
    newUi("ImageLabel", v113).ZIndex = 0
    local data = a90.Skins and a90.Skins.Data
    local v115 = data and data.Get and data.Get(a91)
    local newUi2 = ui.new
    local v117 = {BackgroundTransparency = 1, AutoLocalize = false}
    local stringUpper = string.upper
    local v119 = if v115 then v115.name else a91
    v117.Text = stringUpper(v119)
    v117.FontFace = fonts.Display
    v117.TextSize = ui.Compact and 40 or 56
    local v120 = colors.Text or Color3.fromRGB(255, 255, 255)
    v117.TextColor3 = v120
    v117.TextXAlignment = Enum.TextXAlignment.Left
    v117.AutomaticSize = Enum.AutomaticSize.XY
    v117.Position = UDim2.fromOffset(48, 40)
    v117.Parent = parent
    local parent2 = newUi2("TextLabel", v117)
    ui.TextStroke(Color3.fromRGB(0, 0, 0), 1.5, 0.6).Parent = parent2
    newUi2 = ui.new
    local v122 = {BackgroundTransparency = 1, AutoLocalize = false}
    local uppercaseText = string.upper((v94.title or "Kill effect"))
    local v124 = if v94.trigger == "headshot" then a90.Loc.T("ON A HEADSHOT KILL") else a90.Loc.T("ON A KILL")
    v122.Text = uppercaseText .. "  ·  " .. v124
    v122.FontFace = fonts.Bold
    v122.TextSize = ui.Compact and 16 or 20
    v122.TextColor3 = Color3.fromRGB(200, 220, 240)
    v122.TextXAlignment = Enum.TextXAlignment.Left
    v122.AutomaticSize = Enum.AutomaticSize.XY
    local udim2FromOffset = UDim2.fromOffset
    local v126 = ui.Compact and 86 or 102
    v122.Position = udim2FromOffset(50, v126)
    v122.Parent = parent
    local parent3 = newUi2("TextLabel", v122)
    ui.TextStroke(Color3.fromRGB(0, 0, 0), 1, 0.6).Parent = parent3
    local button = ui.Button
    local v129 = {Name = "Back", Text = "BACK", TextSize = 20, Style = "Dark", Radius = 12, Size = UDim2.fromOffset(200, 58), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -40), Parent = parent}

    button(v129).Activated:Connect(
        function()
            --[[
              line: 281
              upvalues:
                a90 (copy, index: 1)
                v7 (copy, index: 2)
            ]]
            pcall(
                function()
                    --[[
                      line: 282
                      upvalues:
                        a90 (copy, index: 1)
                    ]]
                    a90.Sounds.Play("Click")
                end
            )
            v7.Close()
        end
    )

    pcall(
        function()
            --[[
              line: 287
              upvalues:
                ui (copy, index: 1)
                parent (copy, index: 2)
            ]]
            ui.FadeIn(parent)
        end
    )
    camera.CameraType = Enum.CameraType.Scriptable
    camera.FieldOfView = 50
    local vector3 = cframe.Position + Vector3.new(0, 3, 0)
    local timestamp = os.clock()

    v101.render = runService.RenderStepped:Connect(
        function()
            --[[
              line: 296
              upvalues:
                timestamp (copy, index: 1)
                cframe (copy, index: 2)
                camera (copy, index: 3)
                vector3 (copy, index: 4)
            ]]
            local rotationY = math.rad((math.sin((os.clock() - timestamp) * 0.35) * 9) + -28)
            local position = (cframe * CFrame.Angles(0, rotationY, 0) * CFrame.new(0, 2.2, -10.5)).Position
            camera.CFrame = CFrame.lookAt(position, vector3 + Vector3.new(0, 0.4000000059604645, 0))
        end
    )

    task.spawn(
        function()
            --[[
              line: 305
              upvalues:
                v101 (copy, index: 1)
                cloneAvatar (copy, index: 2)
                cframe (copy, index: 3)
                SkinFx (copy, index: 4)
                a91 (copy, index: 5)
                fadeOut (copy, index: 6)
            ]]
            local v134
            v134 = v101

            while v134.alive do
                local victim = cloneAvatar(cframe)
                v134.victim = victim
                task.wait(0.8)

                if not v134.alive then
                    break
                end

                if victim then
                    local humanoid = victim:FindFirstChildOfClass("Humanoid")
                    local humanoidRootPart = victim:FindFirstChild("HumanoidRootPart")
                    local head = victim:FindFirstChild("Head")
                    humanoidRootPart.Anchored = false
                    humanoid.Health = 0
                    local vector3 = cframe.LookVector * -1

                    pcall(
                        function()
                            --[[
                              line: 321
                              upvalues:
                                humanoidRootPart (copy, index: 1)
                                vector3 (copy, index: 2)
                                head (copy, index: 3)
                            ]]
                            humanoidRootPart:ApplyImpulse(((vector3 * 26) + Vector3.new(0, 6, 0)) * humanoidRootPart.AssemblyMass)

                            if head then
                                head:ApplyAngularImpulse(Vector3.new(0, 0, 0))
                            end
                        end
                    )

                    SkinFx.Play(a91, {killer = nil, own = true, position = humanoidRootPart.Position, victim = victim})
                end

                task.wait(2.4999999999999996)

                if victim and v134.alive then
                    fadeOut(victim, 0.5)
                end

                task.wait(0.6)

                if victim then
                    victim:Destroy()
                end

                v134.victim = nil
                v134 = v101
            end
        end
    )

    return true
end

return v7