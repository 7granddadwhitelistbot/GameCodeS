local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local TouchStart = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("TouchStart"))
local Loc = require(replicatedStorage.Shared:WaitForChild("Loc"))
local InputMode = require(replicatedStorage.Shared:WaitForChild("InputMode"))
local v8 = {}
local localPlayer = players.LocalPlayer
local screenGui = nil
local frame = nil
local v12 = {}
local v13 = nil
local v14 = nil
local v15 = {}
local v16 = false
local v17 = false
local v18 = true
local Camera = nil
local v20 = false
local v21 = false
local color = Color3.fromRGB(40, 150, 255)
local backgroundColor3 = Color3.fromRGB(18, 20, 26)
local backgroundColor32 = Color3.fromRGB(36, 40, 50)
local color3 = Color3.fromRGB(255, 255, 255)
local fontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Heavy)
local v27 = {Fists = "PUNCH", Sword = "ATTACK", Axe = "ATTACK", Spear = "ATTACK", Dagger = "ATTACK", Club = "ATTACK", Shield = "BASH", Gauntlets = "PUNCH", Scythe = "ATTACK", Katana = "ATTACK", Hatchets = "CHOP", Bow = "DRAW", Crossbow = "FIRE", Musket = "FIRE", Pistol = "FIRE", Blunderbuss = "FIRE", Knives = "THROW", Javelin = "THROW", Sling = "SLING", Bomb = "THROW", Herbs = "HEAL", Trap = "SET", Horn = "BLOW"}
local v28 = {Crossbow = true, Musket = true, Pistol = true, Blunderbuss = true}

local function secondaryFor(key, a31)
    --[[
      name: secondaryFor
      line: 89
      upvalues:
        v28 (copy, index: 1)
    ]]
    if not key then
        return nil, nil
    end

    if key == "Bow" or v28[key] or key == "Knives" or key == "Sling" then
        return "AIM", "toggle"
    end

    if key == "Javelin" or key == "Bomb" then
        return "CANCEL", "tap"
    end

    if a31.parry then
        return "PARRY", "hold"
    end

    if a31.throw then
        return "THROW", "hold"
    end

    if a31.block then
        return "BLOCK", "hold"
    end

    if a31.heavy then
        return "HEAVY", "hold"
    end

    if a31.lunge and (a31.lunge.charge or 0.6) <= 0 then
        return "DASH", "hold"
    end

    if a31.lunge then
        return "LUNGE", "hold"
    end

    return nil, nil
end

local function makeButton(parent: Frame, name: string, a35: number, text: string, textSize: number)
    --[[
      name: makeButton
      line: 113
      upvalues:
        backgroundColor3 (copy, index: 1)
        color3 (copy, index: 2)
        fontFace (copy, index: 3)
        Loc (copy, index: 4)
    ]]
    local parent2 = Instance.new("TextButton")
    parent2.Name = name
    parent2.AnchorPoint = Vector2.new(0.5, 0.5)
    parent2.Size = UDim2.fromOffset(a35, a35)
    parent2.BackgroundColor3 = backgroundColor3
    parent2.BackgroundTransparency = 0.3
    parent2.AutoButtonColor = false
    parent2.Text = text
    parent2.TextColor3 = color3
    parent2.TextSize = textSize
    parent2.FontFace = fontFace
    parent2.Active = true
    parent2.Selectable = false

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = parent2

    local uiStroke = Instance.new("UIStroke")
    uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke.Thickness = 2
    uiStroke.Color = color3
    uiStroke.Transparency = 0.8
    uiStroke.Parent = parent2
    Instance.new("UIScale").Parent = parent2
    Loc.Fit(parent2, 9, 0.06)
    parent2.Parent = parent

    return parent2
end

local function setPressedLook(pressedLook: TextButton?, a43: boolean)
    --[[
      name: setPressedLook
      line: 144
      upvalues:
        v12 (copy, index: 1)
        v20 (ref,  index: 2)
        v21 (ref,  index: 3)
        backgroundColor32 (copy, index: 4)
        backgroundColor3 (copy, index: 5)
        color (copy, index: 6)
        color3 (copy, index: 7)
    ]]
    local v44 = pressedLook == v12.Secondary and v20 and not a43

    if pressedLook == v12.Secondary then
        v21 = a43
    end

    pressedLook.BackgroundColor3 = if a43 then backgroundColor32 else backgroundColor3
    pressedLook.BackgroundTransparency = a43 and 0.12 or v44 and 0.6 or 0.3
    pressedLook.TextTransparency = v44 and 0.55 or 0

    if const uiStroke = pressedLook:FindFirstChildOfClass("UIStroke") then
        uiStroke.Color = if a43 then color else color3
        uiStroke.Thickness = a43 and 3 or 2
        uiStroke.Transparency = a43 and 0 or v44 and 0.92 or 0.8
    end

    if const uiScale = pressedLook:FindFirstChildOfClass("UIScale") then
        uiScale.Scale = a43 and 0.92 or 1
    end
end

local textButton = nil
local frame2 = nil

local function setNudge(nudge2: TextButton?)
    --[[
      name: setNudge
      line: 169
      upvalues:
        textButton (ref,  index: 1)
        frame2 (ref,  index: 2)
        color (copy, index: 3)
        tweenService (copy, index: 4)
    ]]
    if nudge2 == textButton then
        return
    end

    textButton = nudge2

    if frame2 then
        frame2:Destroy()
        frame2 = nil
    end

    if not nudge2 then
        return
    end

    local nudge = Instance.new("Frame")
    nudge.Name = "Nudge"
    nudge.AnchorPoint = Vector2.new(0.5, 0.5)
    nudge.Position = UDim2.fromScale(0.5, 0.5)
    nudge.Size = UDim2.fromScale(1, 1)
    nudge.BackgroundTransparency = 1
    nudge.ZIndex = 0

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = nudge

    local instance = Instance.new("UIStroke")
    instance.Thickness = 3
    instance.Color = color
    instance.Transparency = 1
    instance.Parent = nudge
    nudge.Parent = nudge2
    frame2 = nudge

    task.spawn(
        function()
            --[[
              line: 198
              upvalues:
                frame2 (ref,  index: 1)
                nudge (copy, index: 2)
                instance (copy, index: 3)
                tweenService (copy, index: 4)
            ]]
            local tweenInfo = TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            while frame2 == nudge and nudge.Parent do
                nudge.Size = UDim2.fromScale(1, 1)
                instance.Transparency = 0.1
                local propertyTable = {Size = UDim2.fromScale(1.45, 1.45)}
                tweenService:Create(nudge, tweenInfo, propertyTable):Play()
                tweenService:Create(instance, tweenInfo, {Transparency = 1}):Play()
                task.wait(1.3)
            end
        end
    )
end

local function readOverride(screenGui: ScreenGui?, a58: string, absoluteSize: Vector2, offset: number)
    --[[
      name: readOverride
      line: 214
    ]]
    local text = screenGui:GetAttribute("Override_" .. a58)

    if type(text) ~= "string" then
        return nil, nil
    end

    local v62, v63, v64 = string.match(text, "^(%-?%d+),(%-?%d+),(%d+)$")
    if not v62 then
        return nil, nil
    end

    local flooredValue = math.floor(((tonumber(v64) / 1000) * offset) + 0.5)

    return UDim2.fromOffset((tonumber(v62) / 1000) * absoluteSize.X, tonumber(v63) / 1000 * absoluteSize.Y), (math.max(flooredValue, 24))
end

local function fire(a67, a68)
    --[[
      name: fire
      line: 227
      upvalues:
        v13 (ref, index: 1)
    ]]
    if v13 then
        v13(a67, a68)
    end
end

local function obstacle(vector2: Vector2)
    --[[
      name: obstacle
      line: 235
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local v71 = vector2.Y
    local x = vector2.X
    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return v71, x
    end

    local characterTouch = playerGui:FindFirstChild("CharacterTouch")

    if characterTouch and characterTouch:IsA("ScreenGui") and characterTouch.Enabled then
        local reservedMinY = characterTouch:GetAttribute("ReservedMinY")

        if type(reservedMinY) == "number" and 0 < reservedMinY then
            v71 = math.min(v71, reservedMinY)
        end
    end

    local touchGui = playerGui:FindFirstChild("TouchGui")
    local jumpButton = touchGui and touchGui:FindFirstChild("JumpButton", true)

    if jumpButton and jumpButton:IsA("GuiObject") and jumpButton.Visible and 0 < jumpButton.AbsoluteSize.X then
        v71 = math.min(v71, jumpButton.AbsolutePosition.Y)
    end

    return v71, x
end

local function layout()
    --[[
      name: layout
      line: 256
      upvalues:
        screenGui (ref,  index: 1)
        frame (ref,  index: 2)
        obstacle (copy, index: 3)
        v12 (copy, index: 4)
        readOverride (copy, index: 5)
    ]]
    local screenGui2 = screenGui
    local frame2 = frame

    if not screenGui2 or not frame2 then
        return
    end

    local v81
    local absolutePosition = frame2.AbsolutePosition
    local absoluteSize = frame2.AbsoluteSize

    if absoluteSize.X < 10 then
        return
    end

    local vector2 = absolutePosition + absoluteSize
    local v85 = obstacle(vector2)
    local v86 = absoluteSize.Y < 500
    local v87 = v86 and 92 or 100
    local v88 = v86 and 66 or 72
    local v89 = v86 and 58 or 62
    local v90 = math.min(v85, vector2.Y) - 12
    local v91 = vector2.X - 22 - v87 / 2
    local v92 = math.max(v90 - (v87 / 2), (absolutePosition.Y + (v87 / 2)) + 70)

    local function place(a94, a95, a96, a97: number)
        --[[
          name: place
          line: 276
          upvalues:
            absolutePosition (copy, index: 1)
        ]]
        a94.Size = UDim2.fromOffset(a97, a97)
        a94.Position = UDim2.fromOffset(a95 - absolutePosition.X, a96 - absolutePosition.Y)
    end

    local attack = v12.Attack
    attack.Size = UDim2.fromOffset(v87, v87)
    attack.Position = UDim2.fromOffset(v91 - absolutePosition.X, v92 - absolutePosition.Y)
    local v99 = (v91 - (v87 / 2)) - 14 - v88 / 2
    local secondary = v12.Secondary
    local v101 = v92 + (v87 - v88) / 2
    secondary.Size = UDim2.fromOffset(v88, v88)
    secondary.Position = UDim2.fromOffset(v99 - absolutePosition.X, v101 - absolutePosition.Y)

    if v12.Secondary.Visible then
        v81 = v99 - v88 / 2
    else
        v81 = v91 - v87 / 2
    end

    local v102 = v81 - 14 - v89 / 2
    local reload = v12.Reload
    local v104 = v92 + (v87 - v89) / 2
    reload.Size = UDim2.fromOffset(v89, v89)
    reload.Position = UDim2.fromOffset(v102 - absolutePosition.X, v104 - absolutePosition.Y)

    for v105, textButton in v12 do
        textButton:SetAttribute("DefaultSize", textButton.Size.X.Offset)
        local position, v108 = readOverride(screenGui2, v105, absoluteSize, textButton.Size.X.Offset)

        if position and v108 then
            textButton.Position = position
            textButton.Size = UDim2.fromOffset(v108, v108)
        end
    end
end

local function refresh()
    --[[
      name: refresh
      line: 295
      upvalues:
        screenGui (ref,  index: 1)
        localPlayer (copy, index: 2)
        v17 (ref,  index: 3)
        v18 (ref,  index: 4)
        v27 (copy, index: 5)
        v14 (ref,  index: 6)
        v12 (copy, index: 7)
        Loc (copy, index: 8)
        secondaryFor (copy, index: 9)
        v15 (ref,  index: 10)
        v16 (ref,  index: 11)
        v28 (copy, index: 12)
        layout (copy, index: 13)
        setNudge (copy, index: 14)
        v20 (ref,  index: 15)
    ]]
    local textButton
    local textButton2
    local screenGui2 = screenGui
    if not screenGui2 then
        return
    end

    local instance = localPlayer.Character
    instance = instance and instance:FindFirstChildOfClass("Humanoid")
    local v114 = instance ~= nil and 0 < instance.Health
    local editPreview = screenGui2:GetAttribute("EditPreview") == true
    screenGui2.Enabled = (v17 or screenGui2:GetAttribute("ForceVisible") == true) and v18 and v114 or editPreview
    local v116 = v27[v14 or "Fists"] or "ATTACK"
    v12.Attack.AutoLocalize = v116 ~= "DRAW"
    v12.Attack.Text = if v116 == "DRAW" then Loc.Pick("DRAW (bow)", "DRAW") else v116
    local v117 = secondaryFor(v14, v15)
    v12.Secondary.Visible = (v117 ~= nil) or editPreview
    v12.Secondary.Text = v117 == "AIM" and v16 and "AIM ON" or v117 or editPreview and "ALT" or ""
    local reload = v12.Reload
    local visible = not not (not (v14 == nil or v28[v14] ~= true or not (1 < (tonumber(v15.magazine) or 1)))
        or editPreview)
    reload.Visible = visible

    if screenGui2.Enabled then
        layout()
    end

    local nudge = screenGui2:GetAttribute("Nudge")

    if type(nudge) == "string" and not editPreview then
        textButton = v12[nudge]
    else
        textButton = nil
    end

    if not textButton or not textButton.Visible or textButton == v12.Secondary and v20 then
        textButton2 = nil
    else
        textButton2 = textButton
    end

    setNudge(textButton2)
end

local function bindAttack(attack: TextButton?)
    --[[
      name: bindAttack
      line: 323
      upvalues:
        TouchStart (copy, index: 1)
        v12 (copy, index: 2)
        v20 (ref,  index: 3)
        v21 (ref,  index: 4)
        backgroundColor32 (copy, index: 5)
        color (copy, index: 6)
        v13 (ref,  index: 7)
        userInputService (copy, index: 8)
        Camera (ref,  index: 9)
        players (copy, index: 10)
        setPressedLook (copy, index: 11)
    ]]
    local v123 = nil

    attack.InputBegan:Connect(
        function(input)
            --[[
              line: 325
              upvalues:
                v123 (ref,  index: 1)
                TouchStart (copy, index: 2)
                attack (copy, index: 3)
                v12 (copy, index: 4)
                v20 (ref,  index: 5)
                v21 (ref,  index: 6)
                backgroundColor32 (copy, index: 7)
                color (copy, index: 8)
                v13 (ref,  index: 9)
            ]]
            if input.UserInputType ~= Enum.UserInputType.Touch or v123 or not TouchStart.BeganOn(attack, input) then
                return
            end

            v123 = input
            local attack2 = attack
            local v126 = false

            if attack2 == v12.Secondary then
                v126 = v20 and false
            end

            if attack2 == v12.Secondary then
                v21 = true
            end

            attack2.BackgroundColor3 = backgroundColor32
            attack2.BackgroundTransparency = 0.12
            attack2.TextTransparency = v126 and 0.55 or 0

            if const uiStroke = attack2:FindFirstChildOfClass("UIStroke") then
                uiStroke.Color = color
                uiStroke.Thickness = 3
                uiStroke.Transparency = 0
            end

            if const uiScale = attack2:FindFirstChildOfClass("UIScale") then
                uiScale.Scale = 0.92
            end

            if v13 then
                v13("Primary", true)
            end
        end
    )

    userInputService.TouchMoved:Connect(
        function(touch: InputObject)
            --[[
              line: 337
              upvalues:
                v123 (ref,  index: 1)
                Camera (ref,  index: 2)
                userInputService (copy, index: 3)
                players (copy, index: 4)
            ]]
            if touch == v123 and Camera and not userInputService.MouseEnabled then
                if players.LocalPlayer:GetAttribute("TouchAttackLookOff") == true then
                    return
                end

                local delta = touch.Delta

                if not pcall(
                    function()
                        --[[
                          line: 345
                          upvalues:
                            Camera (ref,  index: 1)
                            delta (copy, index: 2)
                        ]]
                        Camera.AddTouchLook(Vector2.new(delta.X, delta.Y))
                    end
                ) then
                    Camera = nil
                end
            end
        end
    )

    userInputService.TouchEnded:Connect(
        function(touch: InputObject)
            --[[
              line: 352
              upvalues:
                v123 (ref,  index: 1)
                setPressedLook (copy, index: 2)
                attack (copy, index: 3)
                v13 (ref,  index: 4)
            ]]
            if touch ~= v123 then
                return
            end

            v123 = nil
            setPressedLook(attack, false)

            if v13 then
                v13("Primary", false)
            end
        end
    )
end

local function bindSecondary(secondary: TextButton?)
    --[[
      name: bindSecondary
      line: 362
      upvalues:
        TouchStart (copy, index: 1)
        secondaryFor (copy, index: 2)
        v14 (ref,  index: 3)
        v15 (ref,  index: 4)
        v16 (ref,  index: 5)
        setPressedLook (copy, index: 6)
        v13 (ref,  index: 7)
        refresh (copy, index: 8)
        v12 (copy, index: 9)
        v20 (ref,  index: 10)
        v21 (ref,  index: 11)
        backgroundColor32 (copy, index: 12)
        color (copy, index: 13)
        userInputService (copy, index: 14)
    ]]
    local v134 = nil

    secondary.InputBegan:Connect(
        function(input)
            --[[
              line: 364
              upvalues:
                v134 (ref,  index: 1)
                TouchStart (copy, index: 2)
                secondary (copy, index: 3)
                secondaryFor (copy, index: 4)
                v14 (ref,  index: 5)
                v15 (ref,  index: 6)
                v16 (ref,  index: 7)
                setPressedLook (copy, index: 8)
                v13 (ref,  index: 9)
                refresh (copy, index: 10)
                v12 (copy, index: 11)
                v20 (ref,  index: 12)
                v21 (ref,  index: 13)
                backgroundColor32 (copy, index: 14)
                color (copy, index: 15)
            ]]
            if input.UserInputType ~= Enum.UserInputType.Touch or v134 or not TouchStart.BeganOn(secondary, input) then
                return
            end

            local _, v137 = secondaryFor(v14, v15)

            if v137 == "toggle" then
                v16 = not v16
                setPressedLook(secondary, v16)
                local v138 = v16

                if v13 then
                    v13("Secondary", v138)
                end

                refresh()

                return
            end

            if v137 == "tap" then
                if v13 then
                    v13("Secondary", true)
                end

                if v13 then
                    v13("Secondary", false)
                end
            elseif v137 == "hold" then
                v134 = input
                local secondary2 = secondary
                local v140 = false

                if secondary2 == v12.Secondary then
                    v140 = v20 and false
                end

                if secondary2 == v12.Secondary then
                    v21 = true
                end

                secondary2.BackgroundColor3 = backgroundColor32
                secondary2.BackgroundTransparency = 0.12
                secondary2.TextTransparency = v140 and 0.55 or 0

                if const uiStroke = secondary2:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Color = color
                    uiStroke.Thickness = 3
                    uiStroke.Transparency = 0
                end

                if const uiScale = secondary2:FindFirstChildOfClass("UIScale") then
                    uiScale.Scale = 0.92
                end

                if v13 then
                    v13("Secondary", true)
                end
            end
        end
    )

    userInputService.TouchEnded:Connect(
        function(touch: InputObject)
            --[[
              line: 383
              upvalues:
                v134 (ref,  index: 1)
                setPressedLook (copy, index: 2)
                secondary (copy, index: 3)
                v13 (ref,  index: 4)
            ]]
            if touch ~= v134 then
                return
            end

            v134 = nil
            setPressedLook(secondary, false)

            if v13 then
                v13("Secondary", false)
            end
        end
    )
end

function v8.SetWeapon(a144, a145)
    --[[
      name: SetWeapon
      line: 394
      upvalues:
        v14 (ref,  index: 1)
        v15 (ref,  index: 2)
        v16 (ref,  index: 3)
        v12 (copy, index: 4)
        setPressedLook (copy, index: 5)
        refresh (copy, index: 6)
    ]]
    v14 = a144
    v15 = a145 or {}
    v16 = false

    if v12.Secondary then
        setPressedLook(v12.Secondary, false)
    end

    refresh()
end

function v8.SetAltDim(altDim)
    --[[
      name: SetAltDim
      line: 405
      upvalues:
        v20 (ref,  index: 1)
        v12 (copy, index: 2)
        setPressedLook (copy, index: 3)
        v21 (ref,  index: 4)
        refresh (copy, index: 5)
    ]]
    if altDim == v20 then
        return
    end

    v20 = altDim

    if v12.Secondary then
        setPressedLook(v12.Secondary, v21)
    end

    refresh()
end

function v8.SetVisible(visible)
    --[[
      name: SetVisible
      line: 416
      upvalues:
        v18 (ref,  index: 1)
        refresh (copy, index: 2)
    ]]
    if visible ~= v18 then
        v18 = visible
        refresh()
    end
end

function v8.IsActive()
    --[[
      name: IsActive
      line: 423
      upvalues:
        v17 (ref, index: 1)
    ]]
    return v17
end

local function updateActive(userInputType: Enum.UserInputType?)
    --[[
      name: updateActive
      line: 429
      upvalues:
        userInputService (copy, index: 1)
        InputMode (copy, index: 2)
        v17 (ref,  index: 3)
        refresh (copy, index: 4)
    ]]
    local v150
    local userInputType2 = userInputType or userInputService:GetLastInputType()

    if InputMode.TouchDevice() then
        v150 = InputMode.IsTouch()
    elseif userInputType2 ~= Enum.UserInputType.Touch then
        if userInputType2 == Enum.UserInputType.MouseButton1
            or userInputType2 == Enum.UserInputType.MouseMovement
            or userInputType2 == Enum.UserInputType.Keyboard
            or string.find(userInputType2.Name, "Gamepad")
        then
            v150 = false
        else
            v150 = userInputService.TouchEnabled and not userInputService.MouseEnabled
        end
    else
        v150 = true
    end

    if v150 ~= v17 then
        v17 = v150
        refresh()
    end
end

function v8.Start(a152)
    --[[
      name: Start
      line: 447
      upvalues:
        screenGui (ref,  index: 1)
        v13 (ref,  index: 2)
        Camera (ref,  index: 3)
        localPlayer (copy, index: 4)
        frame (ref,  index: 5)
        v12 (copy, index: 6)
        makeButton (copy, index: 7)
        bindAttack (copy, index: 8)
        bindSecondary (copy, index: 9)
        TouchStart (copy, index: 10)
        v20 (ref,  index: 11)
        v21 (ref,  index: 12)
        backgroundColor32 (copy, index: 13)
        color (copy, index: 14)
        setPressedLook (copy, index: 15)
        refresh (copy, index: 16)
        updateActive (copy, index: 17)
        userInputService (copy, index: 18)
        InputMode (copy, index: 19)
        layout (copy, index: 20)
        v16 (ref,  index: 21)
    ]]
    if screenGui then
        return
    end

    v13 = a152

    task.spawn(
        function()
            --[[
              line: 452
              upvalues:
                Camera (ref, index: 1)
            ]]
            local success, Camera2 = pcall(
                function()
                    --[[
                      line: 453
                    ]]
                    return require((game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera", 10)))
                end
            )

            if not success or type(Camera2) ~= "table" or not Camera2.SetLook or not Camera2.GetYaw then
                Camera = nil
            else
                Camera = Camera2
            end
        end
    )

    local combatTouch = Instance.new("ScreenGui")
    combatTouch.Name = "CombatTouch"
    combatTouch.ResetOnSpawn = false
    combatTouch.IgnoreGuiInset = true
    combatTouch.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    combatTouch.DisplayOrder = 5
    combatTouch.Enabled = false
    combatTouch.Parent = localPlayer:WaitForChild("PlayerGui")
    screenGui = combatTouch
    local root = Instance.new("Frame")
    root.Name = "Root"
    root.BackgroundTransparency = 1
    root.Size = UDim2.fromScale(1, 1)
    root.Parent = combatTouch
    frame = root
    v12.Attack = makeButton(root, "Attack", 96, "ATTACK", 16)
    v12.Secondary = makeButton(root, "Secondary", 70, "BLOCK", 14)
    v12.Reload = makeButton(root, "Reload", 60, "RELOAD", 12)
    bindAttack(v12.Attack)
    bindSecondary(v12.Secondary)

    v12.Reload.InputBegan:Connect(
        function(a157)
            --[[
              line: 478
              upvalues:
                TouchStart (copy, index: 1)
                v12 (copy, index: 2)
                v20 (ref,  index: 3)
                v21 (ref,  index: 4)
                backgroundColor32 (copy, index: 5)
                color (copy, index: 6)
                v13 (ref,  index: 7)
                setPressedLook (copy, index: 8)
            ]]
            if a157.UserInputType == Enum.UserInputType.Touch and TouchStart.BeganOn(v12.Reload, a157) then
                local reload = v12.Reload
                local v159 = false

                if reload == v12.Secondary then
                    v159 = v20 and false
                end

                if reload == v12.Secondary then
                    v21 = true
                end

                reload.BackgroundColor3 = backgroundColor32
                reload.BackgroundTransparency = 0.12
                reload.TextTransparency = v159 and 0.55 or 0

                if const uiStroke = reload:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Color = color
                    uiStroke.Thickness = 3
                    uiStroke.Transparency = 0
                end

                if const uiScale = reload:FindFirstChildOfClass("UIScale") then
                    uiScale.Scale = 0.92
                end

                if v13 then
                    v13("Reload", true)
                end

                if v13 then
                    v13("Reload", false)
                end

                task.delay(
                    0.12,
                    function()
                        --[[
                          line: 483
                          upvalues:
                            setPressedLook (copy, index: 1)
                            v12 (copy, index: 2)
                        ]]
                        setPressedLook(v12.Reload, false)
                    end
                )
            end
        end
    )

    combatTouch:GetAttributeChangedSignal("ForceVisible"):Connect(refresh)

    combatTouch.AttributeChanged:Connect(
        function(attribute: string)
            --[[
              line: 489
              upvalues:
                refresh (copy, index: 1)
            ]]
            if attribute == "EditPreview" or attribute == "Nudge" or string.sub(attribute, 1, 9) == "Override_" then
                refresh()
            end
        end
    )

    updateActive(nil)
    userInputService.LastInputTypeChanged:Connect(updateActive)
    InputMode.Changed:Connect(
        function()
            --[[
              line: 496
              upvalues:
                updateActive (copy, index: 1)
            ]]
            updateActive(nil)
        end
    )

    root:GetPropertyChangedSignal("AbsoluteSize"):Connect(
        function()
            --[[
              line: 499
              upvalues:
                combatTouch (copy, index: 1)
                layout (copy, index: 2)
            ]]
            if combatTouch.Enabled then
                layout()
            end
        end
    )

    localPlayer.CharacterAdded:Connect(
        function(character: Model)
            --[[
              line: 504
              upvalues:
                v16 (ref,  index: 1)
                refresh (copy, index: 2)
            ]]
            v16 = false

            if const humanoid = character:WaitForChild("Humanoid", 10) then
                humanoid.Died:Connect(refresh)
            end

            refresh()
        end
    )

    task.spawn(
        function()
            --[[
              line: 513
              upvalues:
                combatTouch (copy, index: 1)
                layout (copy, index: 2)
            ]]
            while combatTouch.Parent do
                task.wait(1.5)

                if combatTouch.Enabled then
                    layout()
                end
            end
        end
    )

    refresh()
end

return v8