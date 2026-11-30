local _ = game:GetService("GuiService")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local HudColors = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("HudColors"))
local v6 = {}
local localPlayer = players.LocalPlayer
local fontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.ExtraBold)
local fontFace2 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Heavy)
local color3 = Color3.fromRGB(250, 248, 242)
local v11 = color3
local v12 = true
local crit = Color3.fromRGB(255, 208, 60)
local color32 = Color3.fromRGB(255, 62, 62)
local backgroundColor3 = Color3.fromRGB(96, 186, 255)
local color = Color3.fromRGB(16, 12, 10)
local color33 = Color3.fromRGB(120, 110, 100)
local combatHud = nil
local parent = nil
local v20 = {}
local v21 = "Dot"
local scale = 1
local clampedValue = 0
local v24 = 0
local v25 = 0
local v26 = false
local v27 = false
local v28 = 0
local v29 = 0
local v30 = color3

local function stroke(parent: Instance?, thickness: number, a34, a35)
    --[[
      name: stroke
      line: 49
      upvalues:
        color (copy, index: 1)
    ]]
    local color2
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = thickness

    if a34 then
        color2 = a34
    else
        color2 = color
    end

    stroke.Color = color2
    stroke.Transparency = a35 or 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent

    return stroke
end

local function frame(parent: Instance?, name: string, size: UDim2, udim2: UDim2?, a43)
    --[[
      name: frame
      line: 60
      upvalues:
        color3 (copy, index: 1)
    ]]
    local frame = Instance.new("Frame")
    frame.Name = name
    frame.Size = size
    local position = udim2 or UDim2.fromScale(0.5, 0.5)
    frame.Position = position
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.BackgroundColor3 = a43 or color3
    frame.BorderSizePixel = 0
    frame.Parent = parent

    return frame
end

local function round(parent: Instance?, a48)
    --[[
      name: round
      line: 72
    ]]
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(a48 or 1, 0)
    uiCorner.Parent = parent
end

local function dot(parent: Instance?, a52: number)
    --[[
      name: dot
      line: 78
      upvalues:
        frame (copy, index: 1)
        color (copy, index: 2)
    ]]
    local parent2 = frame(parent, "Dot", UDim2.fromOffset(a52, a52))
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = parent2

    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 1.2
    stroke.Color = color
    stroke.Transparency = 0.25
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent2

    return parent2
end

local function ring(parent: Frame, name: string, a59: number, thickness: number, a61: number)
    --[[
      name: ring
      line: 85
      upvalues:
        frame (copy, index: 1)
        color3 (copy, index: 2)
        color (copy, index: 3)
    ]]
    local parent2 = frame(parent, name, UDim2.fromOffset(a59, a59))
    parent2.BackgroundTransparency = 1

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = parent2

    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = thickness
    stroke.Color = color3
    stroke.Transparency = a61 or 0
    stroke.Parent = parent2

    local parent3 = frame(parent2, "Rim", UDim2.new(1, thickness + 2, 1, thickness + 2))
    parent3.BackgroundTransparency = 1

    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(1, 0)
    uiCorner2.Parent = parent3

    local stroke2 = Instance.new("UIStroke")
    stroke2.Name = "Stroke"
    stroke2.Thickness = 1
    stroke2.Color = color
    stroke2.Transparency = 0.6
    stroke2.Parent = parent3

    return parent2
end

local function tick(parent: Instance?, name: string, a71: number, a72: number)
    --[[
      name: tick
      line: 108
      upvalues:
        frame (copy, index: 1)
        color (copy, index: 2)
    ]]
    local parent2 = frame(parent, name, UDim2.fromOffset(a71, a72))
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 1
    stroke.Color = color
    stroke.Transparency = 0.3
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent2

    return parent2
end

local function label(parent: Frame?, name: string, text: string, textSize: number, position: UDim2, color32: Color3?)
    --[[
      name: label
      line: 114
      upvalues:
        fontFace (copy, index: 1)
        color3 (copy, index: 2)
        color (copy, index: 3)
    ]]
    local textColor3
    local parent2 = Instance.new("TextLabel")
    parent2.Name = name
    parent2.BackgroundTransparency = 1
    parent2.AnchorPoint = Vector2.new(0.5, 0.5)
    parent2.Position = position
    parent2.Size = UDim2.fromOffset(460, textSize + 8)
    parent2.FontFace = fontFace
    parent2.TextSize = textSize

    if color32 then
        textColor3 = color32
    else
        textColor3 = color3
    end

    parent2.TextColor3 = textColor3
    parent2.Text = text
    parent2.Parent = parent
    local uiStroke = Instance.new("UIStroke")
    uiStroke.Thickness = 2
    uiStroke.Color = color
    uiStroke.Transparency = 0.2
    uiStroke.Parent = parent2

    return parent2
end

local v85 = {}
local parent2 = nil
local v87 = {}
local frame2 = nil
local frame3 = nil

local function buildStyles()
    --[[
      name: buildStyles
      line: 141
      upvalues:
        frame (copy, index: 1)
        parent (ref,  index: 2)
        color (copy, index: 3)
        ring (copy, index: 4)
        backgroundColor3 (copy, index: 5)
        v20 (copy, index: 6)
        color3 (copy, index: 7)
        v85 (copy, index: 8)
        parent2 (ref,  index: 9)
        frame2 (ref,  index: 10)
        frame3 (ref,  index: 11)
    ]]
    local v91
    local melee = frame(parent, "Melee", UDim2.fromOffset(0, 0))
    melee.BackgroundTransparency = 1
    local parent3 = frame(melee, "Dot", UDim2.fromOffset(5, 5))
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = parent3

    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 1.2
    stroke.Color = color
    stroke.Transparency = 0.25
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent3
    ring(melee, "Ring", 24, 1.6, 0.45)
    local parent4 = frame(melee, "Shield", UDim2.fromOffset(30, 36))
    parent4.BackgroundTransparency = 1
    parent4.Visible = false
    local v97 = {"Top", UDim2.fromOffset(28, 20), UDim2.fromScale(0.5, 0.3)}
    local v98 = {"Point", UDim2.fromOffset(20, 20), UDim2.fromScale(0.5, 0.58)}

    for _, v100 in {v97, v98} do
        local parent5 = frame(parent4, v100[1], v100[2], v100[3], backgroundColor3)
        parent5.BackgroundTransparency = 0.3

        if v100[1] == "Point" then
            parent5.Rotation = 45
        end

        local uiCorner2 = Instance.new("UICorner")
        local newUDim = UDim.new
        local v104 = v100[1] ~= "Top" and 3 or 5
        uiCorner2.CornerRadius = newUDim(0, v104)
        uiCorner2.Parent = parent5
    end

    local pulse = Instance.new("UIScale")
    pulse.Name = "Pulse"
    pulse.Parent = parent4
    v20.Melee = melee
    local bow = frame(parent, "Bow", UDim2.fromOffset(0, 0))
    bow.BackgroundTransparency = 1
    local parent6 = frame(bow, "Dot", UDim2.fromOffset(4, 4))
    local uiCorner3 = Instance.new("UICorner")
    uiCorner3.CornerRadius = UDim.new(1, 0)
    uiCorner3.Parent = parent6

    local stroke2 = Instance.new("UIStroke")
    stroke2.Name = "Stroke"
    stroke2.Thickness = 1.2
    stroke2.Color = color
    stroke2.Transparency = 0.25
    stroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke2.Parent = parent6
    ring(bow, "Ring", 66, 2.2, 0.1)

    for v110, v111 in {-1, 1} do
        local parent7 = frame(bow, "Side" .. v110, UDim2.fromOffset(9, 2.5))
        local stroke3 = Instance.new("UIStroke")
        stroke3.Name = "Stroke"
        stroke3.Thickness = 1
        stroke3.Color = color
        stroke3.Transparency = 0.3
        stroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke3.Parent = parent7
        parent7.Position = UDim2.new(0.5, v111 * 44, 0.5, 0)
    end

    v20.Bow = bow
    local gun = frame(parent, "Gun", UDim2.fromOffset(0, 0))
    gun.BackgroundTransparency = 1
    local parent8 = frame(gun, "Dot", UDim2.fromOffset(3.5, 3.5))
    local uiCorner4 = Instance.new("UICorner")
    uiCorner4.CornerRadius = UDim.new(1, 0)
    uiCorner4.Parent = parent8

    local stroke4 = Instance.new("UIStroke")
    stroke4.Name = "Stroke"
    stroke4.Thickness = 1.2
    stroke4.Color = color
    stroke4.Transparency = 0.25
    stroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke4.Parent = parent8

    for _, name in {"Up", "Down", "Left", "Right"} do
        local v120 = name == "Up" or name == "Down"
        local v121 = v120 and 2.5 or 10
        v91 = v120 and 10 or 2.5
        local parent9 = frame(gun, name, UDim2.fromOffset(v121, v91))
        local stroke5 = Instance.new("UIStroke")
        stroke5.Name = "Stroke"
        stroke5.Thickness = 1
        stroke5.Color = color
        stroke5.Transparency = 0.3
        stroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke5.Parent = parent9
    end

    v20.Gun = gun
    local spread = frame(parent, "Spread", UDim2.fromOffset(0, 0))
    spread.BackgroundTransparency = 1
    local parent10 = frame(spread, "Dot", UDim2.fromOffset(4, 4))
    local uiCorner5 = Instance.new("UICorner")
    uiCorner5.CornerRadius = UDim.new(1, 0)
    uiCorner5.Parent = parent10

    local stroke6 = Instance.new("UIStroke")
    stroke6.Name = "Stroke"
    stroke6.Thickness = 1.2
    stroke6.Color = color
    stroke6.Transparency = 0.25
    stroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke6.Parent = parent10
    ring(spread, "Ring", 80, 2, 0.15)

    for index = 0, 3 do
        local v129
        local v130 = math.rad(index * 90)
        local name = "Notch" .. index

        if index % 2 == 0 then
            v129 = 2.5
        else
            v129 = 8
        end

        v91 = index % 2 ~= 0 and 2.5 or 8
        local parent11 = frame(spread, name, UDim2.fromOffset(v129, v91))
        local stroke7 = Instance.new("UIStroke")
        stroke7.Name = "Stroke"
        stroke7.Thickness = 1
        stroke7.Color = color
        stroke7.Transparency = 0.3
        stroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke7.Parent = parent11
        parent11.Position = UDim2.new(0.5, math.sin(v130) * 40, 0.5, -math.cos(v130) * 40)
    end

    v20.Spread = spread
    local throw = frame(parent, "Throw", UDim2.fromOffset(0, 0))
    throw.BackgroundTransparency = 1
    local parent12 = frame(throw, "Dot", UDim2.fromOffset(5, 5))
    local uiCorner6 = Instance.new("UICorner")
    uiCorner6.CornerRadius = UDim.new(1, 0)
    uiCorner6.Parent = parent12

    local stroke8 = Instance.new("UIStroke")
    stroke8.Name = "Stroke"
    stroke8.Thickness = 1.2
    stroke8.Color = color
    stroke8.Transparency = 0.25
    stroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke8.Parent = parent12
    ring(throw, "Ring", 44, 2, 0.25)
    v20.Throw = throw
    local use = frame(parent, "Use", UDim2.fromOffset(0, 0))
    use.BackgroundTransparency = 1
    local parent13 = frame(use, "Dot", UDim2.fromOffset(5, 5))
    uiCorner6 = Instance.new("UICorner")
    uiCorner6.CornerRadius = UDim.new(1, 0)
    uiCorner6.Parent = parent13
    stroke8 = Instance.new("UIStroke")
    stroke8.Name = "Stroke"
    stroke8.Thickness = 1.2
    stroke8.Color = color
    stroke8.Transparency = 0.25
    stroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke8.Parent = parent13
    ring(use, "Ring", 18, 1.4, 0.55)
    v20.Use = use
    local dot = frame(parent, "Dot", UDim2.fromOffset(0, 0))
    dot.BackgroundTransparency = 1
    local parent14 = frame(dot, "Dot", UDim2.fromOffset(4, 4))
    uiCorner6 = Instance.new("UICorner")
    uiCorner6.CornerRadius = UDim.new(1, 0)
    uiCorner6.Parent = parent14
    stroke8 = Instance.new("UIStroke")
    stroke8.Name = "Stroke"
    stroke8.Thickness = 1.2
    stroke8.Color = color
    stroke8.Transparency = 0.25
    stroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke8.Parent = parent14
    v20.Dot = dot

    for _, parent15 in v20 do
        parent15.Visible = false
        local punch = Instance.new("UIScale")
        punch.Name = "Punch"
        punch.Parent = parent15
    end

    v20.Dot.Visible = true
    local parent16 = frame(parent, "Arc", UDim2.fromOffset(0, 0))
    parent16.BackgroundTransparency = 1

    for index = 1, 24 do
        local v147 = ((index - 1) / 24) * math.pi * 2
        local parent17 = frame(parent16, "D" .. index, UDim2.fromOffset(4, 4), UDim2.new(0.5, math.sin(v147) * 30, 0.5, -math.cos(v147) * 30), color3)
        local uiCorner7 = Instance.new("UICorner")
        uiCorner7.CornerRadius = UDim.new(1, 0)
        uiCorner7.Parent = parent17
        parent17.Visible = false
        v85[index] = parent17
    end

    parent2 = frame(parent, "Pips", UDim2.fromOffset(120, 10), UDim2.new(0.5, 0, 0.5, 44))
    parent2.BackgroundTransparency = 1
    local uiListLayout = Instance.new("UIListLayout")
    uiListLayout.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout.Padding = UDim.new(0, 6)
    uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout.Parent = parent2
    parent2.Visible = false
    frame2 = frame(parent, "Guard", UDim2.fromOffset(72, 7), UDim2.new(0.5, 0, 0.5, 44), color)
    frame2.BackgroundTransparency = 0.45
    local parent18 = frame2
    local uiCorner8 = Instance.new("UICorner")
    uiCorner8.CornerRadius = UDim.new(0.5, 0)
    uiCorner8.Parent = parent18
    local parent19 = parent18
    local stroke9 = Instance.new("UIStroke")
    stroke9.Name = "Stroke"
    stroke9.Thickness = 1.5
    stroke9.Color = color
    stroke9.Transparency = 0.25
    stroke9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke9.Parent = parent19
    frame3 = frame(parent18, "Fill", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0.5), backgroundColor3)
    frame3.AnchorPoint = Vector2.new(0, 0.5)
    local parent20 = frame3
    local uiCorner9 = Instance.new("UICorner")
    uiCorner9.CornerRadius = UDim.new(0.5, 0)
    uiCorner9.Parent = parent20
    parent18.Visible = false
end

local instances = {}
local timestamp = 0
local v159 = {Vector2.new(-1, -1), Vector2.new(1, -1), Vector2.new(1, 1), Vector2.new(-1, 1)}

local function buildHitmarker()
    --[[
      name: buildHitmarker
      line: 268
      upvalues:
        frame (copy, index: 1)
        parent (ref,  index: 2)
        color (copy, index: 3)
        instances (copy, index: 4)
    ]]
    local parent2 = frame(parent, "Hitmarker", UDim2.fromOffset(0, 0))
    parent2.BackgroundTransparency = 1
    parent2.ZIndex = 5

    for index = 1, 4 do
        local rotation
        local parent3 = frame(parent2, "L" .. index, UDim2.fromOffset(10, 3))
        parent3.BackgroundTransparency = 1

        if index % 2 == 1 then
            rotation = 45
        else
            rotation = -45
        end

        parent3.Rotation = rotation
        parent3.ZIndex = 5
        local stroke = Instance.new("UIStroke")
        stroke.Name = "Stroke"
        stroke.Thickness = 1.2
        stroke.Color = color
        stroke.Transparency = 1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Parent = parent3
        stroke.Name = "Stroke"
        instances[index] = parent3
    end
end

local function markerColor(a167)
    --[[
      name: markerColor
      line: 283
      upvalues:
        color32 (copy, index: 1)
        crit (copy, index: 2)
        color3 (copy, index: 3)
    ]]
    if a167 == "kill" then
        return color32
    end

    if a167 == "crit" then
        return crit
    end

    return color3
end

local function punch(scale)
    --[[
      name: punch
      line: 287
      upvalues:
        v20 (copy, index: 1)
        v21 (ref,  index: 2)
        tweenService (copy, index: 3)
    ]]
    local instance = v20[v21]
    instance = instance and instance:FindFirstChild("Punch")

    if instance then
        instance.Scale = scale
        local propertyTable = {Scale = 1}
        tweenService:Create(instance, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v6.Hitmarker(a172)
    --[[
      name: Hitmarker
      line: 297
      upvalues:
        timestamp (ref,  index: 1)
        color32 (copy, index: 2)
        crit (copy, index: 3)
        color3 (copy, index: 4)
        instances (copy, index: 5)
        v159 (copy, index: 6)
        tweenService (copy, index: 7)
        punch (copy, index: 8)
    ]]
    local backgroundColor3
    timestamp = os.clock()

    if a172 ~= "kill" then
        backgroundColor3 = if a172 == "crit" then crit else color3
    else
        backgroundColor3 = color32
    end

    local v174 = a172 == "kill" or a172 == "crit"
    local v175 = a172 ~= "kill" and (a172 ~= "crit" and 11 or 14) or 18
    local v176 = a172 ~= "kill" and (a172 ~= "crit" and 2.8 or 3.4) or 4
    local v177 = a172 ~= "kill" and 6 or 8
    local v178 = a172 ~= "kill" and (v174 and 15 or 12) or 20
    local backgroundTransparency = a172 ~= "predict" and 0 or 0.25

    for v180, instance in instances do
        local vector2 = v159[v180]
        instance.Size = UDim2.fromOffset(v175 * 1.4, v176)
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = backgroundTransparency
        instance.Position = UDim2.new(0.5, vector2.X * v177, 0.5, vector2.Y * v177)
        local stroke = instance:FindFirstChild("Stroke")
        stroke.Transparency = backgroundTransparency + 0.25
        local v184 = TweenInfo.new
        local v185 = a172 ~= "kill" and 0.34 or 0.55
        v184 = v184(v185, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local propertyTable = {BackgroundTransparency = 1, Position = UDim2.new(0.5, vector2.X * v178, 0.5, vector2.Y * v178), Size = UDim2.fromOffset(v175, v176)}
        tweenService:Create(instance, v184, propertyTable):Play()
        tweenService:Create(stroke, v184, {Transparency = 1}):Play()
    end

    local scale = a172 == "kill" and 1.6 or v174 and 1.35 or 1.2
    punch(scale)
end

function v6.UpgradeHitmarker(a188)
    --[[
      name: UpgradeHitmarker
      line: 326
      upvalues:
        timestamp (ref,  index: 1)
        v6 (copy, index: 2)
        color32 (copy, index: 3)
        crit (copy, index: 4)
        color3 (copy, index: 5)
        instances (copy, index: 6)
        tweenService (copy, index: 7)
    ]]
    if a188 == "kill" or a188 == "crit" or 0.3 < os.clock() - timestamp then
        v6.Hitmarker(a188)
        return
    end

    local backgroundColor3

    if a188 ~= "kill" then
        backgroundColor3 = if a188 == "crit" then crit else color3
    else
        backgroundColor3 = color32
    end

    local v190 = math.max(0.12, 0.34 - (os.clock() - timestamp))
    local tweenInfo = TweenInfo.new(v190, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, instance in instances do
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 0
        local stroke = instance:FindFirstChild("Stroke")
        stroke.Transparency = 0.25
        tweenService:Create(instance, tweenInfo, {BackgroundTransparency = 1}):Play()
        tweenService:Create(stroke, tweenInfo, {Transparency = 1}):Play()
    end
end

local v195 = {}
local v196 = {}
local parent3 = nil
local v198 = {crit = crit, kill = color32, dot = Color3.fromRGB(255, 150, 60), health = color3, blocked = Color3.fromRGB(150, 200, 255), armor = Color3.fromRGB(170, 190, 215)}
local v199 = {crit = 56, kill = 62, dot = 26, health = 42, blocked = 34, armor = 38}

local function popNumber(a201)
    --[[
      name: popNumber
      line: 389
      upvalues:
        scale (ref,  index: 1)
        tweenService (copy, index: 2)
    ]]
    local v202 = a201.big and 1.7 or 1.5
    local scale2 = v202 * scale
    a201.scale.Scale = scale * 0.3
    local propertyTable = {Scale = scale2}
    tweenService:Create(a201.scale, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()

    task.delay(
        0.12,
        function()
            --[[
              line: 393
              upvalues:
                a201 (copy, index: 1)
                tweenService (copy, index: 2)
                scale (ref,  index: 3)
            ]]
            if a201.label.Parent then
                tweenService:Create(a201.scale, TweenInfo.new(0.14, Enum.EasingStyle.Quad), {Scale = scale}):Play()
            end
        end
    )
end

local function tagLabel(parent, text: string, textColor3)
    --[[
      name: tagLabel
      line: 400
      upvalues:
        fontFace (copy, index: 1)
        color (copy, index: 2)
    ]]
    local tag = Instance.new("TextLabel")
    tag.Name = "Tag"
    tag.BackgroundTransparency = 1
    tag.AnchorPoint = Vector2.new(0.5, 0)
    tag.Position = UDim2.new(0.5, 0, 1, -10)
    tag.Size = UDim2.fromOffset(160, 18)
    tag.FontFace = fontFace
    tag.TextSize = 16
    tag.TextColor3 = textColor3
    tag.Text = text
    tag.ZIndex = 3
    tag.Parent = parent

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Thickness = 2
    uiStroke.Color = color
    uiStroke.Parent = tag

    return tag
end

local function setKind(kind2, kind)
    --[[
      name: setKind
      line: 420
      upvalues:
        v198 (copy, index: 1)
        color3 (copy, index: 2)
        v199 (copy, index: 3)
        color (copy, index: 4)
    ]]
    if kind2.kind == kind or kind2.kind == "kill" then
        return
    end

    kind2.kind = kind
    kind2.big = kind == "crit" or kind == "kill"
    kind2.label.TextColor3 = v198[kind] or color3
    kind2.label.TextSize = v199[kind] or 42
    kind2.stroke.Color = if kind == "kill" then Color3.fromRGB(60, 6, 6) else color

    if kind2.tag then
        kind2.tag.TextColor3 = kind2.label.TextColor3
    end
end

local function display(a215)
    --[[
      name: display
      line: 436
    ]]
    local predN = a215.predN

    if a215.confN < predN then
        return (math.max(a215.confAmount, a215.predAmount))
    end

    return a215.confAmount
end

local function refresh(a218, a219)
    --[[
      name: refresh
      line: 443
      upvalues:
        popNumber (copy, index: 1)
    ]]
    local predN = a218.predN
    local v221 = if a218.confN < predN then math.max(a218.confAmount, a218.predAmount) else a218.confAmount
    local v222 = math.floor(v221 + 0.5) ~= math.floor(a218.amount + 0.5)
    a218.amount = v221
    a218.label.Text = tostring((math.floor(v221 + 0.5)))

    if a219 or v222 then
        popNumber(a218)
    end
end

local function newNumber(world, kind, key, a227: number)
    --[[
      name: newNumber
      line: 453
      upvalues:
        v196 (copy, index: 1)
        fontFace2 (copy, index: 2)
        v199 (copy, index: 3)
        v198 (copy, index: 4)
        color3 (copy, index: 5)
        parent3 (ref,  index: 6)
        color (copy, index: 7)
        v195 (copy, index: 8)
    ]]
    local color2
    local timestamp = os.clock()
    local parent = table.remove(v196)
    if not parent then
        parent = Instance.new("TextLabel")
        parent.Name = "DamageNumber"
        parent.BackgroundTransparency = 1
        parent.AnchorPoint = Vector2.new(0.5, 0.5)
        parent.Size = UDim2.fromOffset(200, 64)
        parent.FontFace = fontFace2
        parent.ZIndex = 3
        local uiStroke = Instance.new("UIStroke")
        uiStroke.Thickness = 3.5
        uiStroke.Parent = parent
        Instance.new("UIScale").Parent = parent
    end

    local label = parent
    label.TextSize = v199[kind] or 42
    local textColor3 = v198[kind] or color3
    label.TextColor3 = textColor3
    label.TextTransparency = 0
    label.Visible = false
    label.Parent = parent3
    local uiStroke = label:FindFirstChildOfClass("UIStroke")

    if kind ~= "kill" then
        color2 = color
    else
        color2 = Color3.fromRGB(60, 6, 6)
    end

    uiStroke.Color = color2
    uiStroke.Transparency = 0
    local v235 = {tag = nil, amount = 0, predAmount = 0, predN = 0, confAmount = 0, confN = 0, predUntil = 0, label = label, stroke = uiStroke, world = world, t0 = timestamp, lastHit = timestamp, offset = Vector2.new((math.random() - 0.5) * 18, a227 * -32), key = key, kind = kind, scale = label:FindFirstChildOfClass("UIScale"), big = (kind == "crit")
        or (kind == "kill")}
    table.insert(v195, v235)

    return v235
end

local function stacked(key, timestamp: number)
    --[[
      name: stacked
      line: 504
      upvalues:
        v195 (copy, index: 1)
    ]]
    local count = 0

    if key ~= nil then
        for _, v241 in v195 do
            if v241.key == key then
                if not (timestamp - v241.t0 < 0.5) then
                    continue
                end

                count += 1
            end
        end
    end

    return count
end

function v6.PredictNumber(world, predAmount, a244, key)
    --[[
      name: PredictNumber
      line: 519
      upvalues:
        parent3 (ref,  index: 1)
        v195 (copy, index: 2)
        setKind (copy, index: 3)
        popNumber (copy, index: 4)
        newNumber (copy, index: 5)
        stacked (copy, index: 6)
    ]]
    if predAmount < 0.5 or not parent3 or key == nil then
        return
    end

    local timestamp = os.clock()

    for _, kind in v195 do
        if kind.key == key and timestamp - kind.lastHit < 0.45 and kind.kind ~= "dot" then
            kind.predAmount += predAmount
            kind.predN += 1
            kind.lastHit = timestamp
            kind.predUntil = timestamp + 0.7
            kind.t0 = math.max(kind.t0, timestamp - 0.25)

            if a244 then
                setKind(kind, "crit")
            end

            local predN = kind.predN
            local v250 = if kind.confN < predN then math.max(kind.confAmount, kind.predAmount) else kind.confAmount
            local _ = math.floor(v250 + 0.5) ~= math.floor(kind.amount + 0.5)
            kind.amount = v250
            kind.label.Text = tostring((math.floor(v250 + 0.5)))
            popNumber(kind)

            return
        end
    end

    local kind = a244 and "crit" or "health"
    local v253 = newNumber(world, kind, key, (stacked(key, timestamp)))
    v253.predAmount = predAmount
    v253.predN = 1
    v253.predUntil = timestamp + 0.7
    local predN = v253.predN
    local v255 = if v253.confN < predN then math.max(v253.confAmount, v253.predAmount) else v253.confAmount
    local _ = math.floor(v255 + 0.5) ~= math.floor(v253.amount + 0.5)
    v253.amount = v255
    v253.label.Text = tostring((math.floor(v255 + 0.5)))
    popNumber(v253)
end

function v6.DamageNumber(world, confAmount, kind2, key, text: string)
    --[[
      name: DamageNumber
      line: 546
      upvalues:
        parent3 (ref,  index: 1)
        v195 (copy, index: 2)
        setKind (copy, index: 3)
        tagLabel (copy, index: 4)
        popNumber (copy, index: 5)
        newNumber (copy, index: 6)
        stacked (copy, index: 7)
    ]]
    if confAmount < 0.5 or not parent3 then
        return
    end

    local timestamp = os.clock()

    if key ~= nil then
        for _, kind3 in v195 do
            if kind3.key == key then
                local predN = kind3.predN

                if not (kind3.confN < predN) or not (timestamp < kind3.predUntil + 0.2) or kind2 == "dot" then
                    continue
                end

                kind3.confN += 1
                kind3.confAmount += confAmount
                kind3.lastHit = timestamp
                kind3.predUntil = math.max(kind3.predUntil, timestamp + 0.15)
                local kind = kind3.kind

                if kind2 ~= "health" then
                    setKind(kind3, kind2)
                end

                local v267 = false
                local v268

                if text and not kind3.tag then
                    kind3.tag = tagLabel(kind3.label, text, kind3.label.TextColor3)
                end

                local v269 = kind3.kind ~= kind
                local predN2 = kind3.predN

                if not (kind3.confN < predN2) then
                    v268 = kind3.confAmount
                else
                    v268 = math.max(kind3.confAmount, kind3.predAmount)
                end

                local v271 = math.floor(v268 + 0.5) ~= math.floor(kind3.amount + 0.5)
                kind3.amount = v268
                kind3.label.Text = tostring((math.floor(v268 + 0.5)))

                if v269 then
                    v267 = true
                elseif v271 then
                    v267 = true
                end

                if v267 then
                    popNumber(kind3)
                end

                return
            end
        end

        for _, kind in v195 do
            if kind.key == key then
                if not (kind.predN <= kind.confN) then
                    continue
                end

                if kind.kind ~= kind2 and (kind2 ~= "kill" or kind.kind ~= "health" and kind.kind ~= "crit")
                    or not (timestamp - kind.lastHit < 0.45)
                then
                    continue
                end

                kind.confN += 1
                kind.confAmount += confAmount
                kind.lastHit = timestamp
                kind.t0 = math.max(kind.t0, timestamp - 0.25)

                if kind2 == "kill" then
                    setKind(kind, "kill")
                end

                if text and not kind.tag then
                    kind.tag = tagLabel(kind.label, text, kind.label.TextColor3)
                end

                local predN = kind.predN
                local v275 = if kind.confN < predN then math.max(kind.confAmount, kind.predAmount) else kind.confAmount
                local _ = math.floor(v275 + 0.5) ~= math.floor(kind.amount + 0.5)
                kind.amount = v275
                kind.label.Text = tostring((math.floor(v275 + 0.5)))
                popNumber(kind)

                return
            end
        end
    end

    local v277 = newNumber(world, kind2, key, (stacked(key, timestamp)))
    v277.confAmount = confAmount
    v277.confN = 1

    if text then
        v277.tag = tagLabel(v277.label, text, v277.label.TextColor3)
    end

    local predN = v277.predN
    local v279 = if v277.confN < predN then math.max(v277.confAmount, v277.predAmount) else v277.confAmount
    local _ = math.floor(v279 + 0.5) ~= math.floor(v277.amount + 0.5)
    v277.amount = v279
    v277.label.Text = tostring((math.floor(v279 + 0.5)))
    popNumber(v277)
end

local function updateNumbers()
    --[[
      name: updateNumbers
      line: 600
      upvalues:
        v195 (copy, index: 1)
        popNumber (copy, index: 2)
        v196 (copy, index: 3)
        scale (ref,  index: 4)
    ]]
    if #v195 == 0 then
        return
    end

    local camera = workspace.CurrentCamera
    local timestamp = os.clock()
    local readIndex = 1

    while readIndex <= #v195 do
        local v285 = v195[readIndex]
        local predN = v285.predN

        if v285.confN < predN and v285.predUntil < timestamp then
            v285.predN = v285.confN
            v285.predAmount = v285.confAmount

            if v285.confN == 0 then
                v285.t0 = math.min(v285.t0, timestamp - 0.9999999999999999)
            else
                local predN2 = v285.predN
                local v288 = if v285.confN < predN2 then math.max(v285.confAmount, v285.predAmount) else v285.confAmount
                local v289 = math.floor(v288 + 0.5) ~= math.floor(v285.amount + 0.5)
                v285.amount = v288
                v285.label.Text = tostring((math.floor(v288 + 0.5)))

                if v289 then
                    popNumber(v285)
                end
            end
        end

        local v290 = timestamp - v285.t0

        if not (1.15 <= v290) then
            local v291 = v290 / 1.15
            local y = 3.5 * (1 - ((1 - v291) * (1 - v291)))
            local v293, v294 = camera:WorldToViewportPoint(v285.world + Vector3.new(0, y, 0))
            v285.label.Visible = v294 and (0 < v293.Z)
            v285.label.Position = UDim2.fromOffset(v293.X + (v285.offset.X * scale), v293.Y + (v285.offset.Y * scale))
            local clampedValue = math.clamp((v290 - 0.7499999999999999) / 0.4, 0, 1)
            v285.label.TextTransparency = clampedValue
            v285.stroke.Transparency = clampedValue

            if v285.tag then
                v285.tag.TextTransparency = clampedValue
            end

            readIndex += 1
        else
            if v285.tag then
                v285.tag:Destroy()
            end

            if not (#v196 < 24) then
                v285.label:Destroy()
            else
                v285.label.Visible = false
                v285.label.Parent = nil
                table.insert(v196, v285.label)
            end

            table.remove(v195, readIndex)
        end
    end
end

local v296 = {}
local frame4 = nil
local instances2 = {}

local function buildVignette()
    --[[
      name: buildVignette
      line: 656
      upvalues:
        color32 (copy, index: 1)
        combatHud (ref,  index: 2)
        instances2 (copy, index: 3)
    ]]
    local v300 = {"Top", UDim2.new(1, 0, 0.24, 0), UDim2.fromScale(0.5, 0), Vector2.new(0.5, 0), 90}
    local v301 = {"Bottom", UDim2.new(1, 0, 0.24, 0), UDim2.fromScale(0.5, 1), Vector2.new(0.5, 1), -90}
    local v302 = {"Left", UDim2.new(0.2, 0, 1, 0), UDim2.fromScale(0, 0.5), Vector2.new(0, 0.5), 0}

    for _, v304 in {v300, v301, v302, {"Right", UDim2.new(0.2, 0, 1, 0), UDim2.fromScale(1, 0.5), Vector2.new(1, 0.5), 180}} do
        local parent = Instance.new("Frame")
        parent.Name = "Vignette" .. v304[1]
        parent.Size = v304[2]
        parent.Position = v304[3]
        parent.AnchorPoint = v304[4]
        parent.BorderSizePixel = 0
        parent.BackgroundColor3 = color32
        parent.BackgroundTransparency = 1
        parent.Parent = combatHud

        local uiGradient = Instance.new("UIGradient")
        uiGradient.Rotation = v304[5]
        uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
        uiGradient.Parent = parent
        table.insert(instances2, parent)
    end
end

function v6.Hurt(a307: number, a308)
    --[[
      name: Hurt
      line: 684
      upvalues:
        instances2 (copy, index: 1)
        tweenService (copy, index: 2)
    ]]
    local clampedValue = math.clamp(a307, 0.15, 1)

    for _, instance in instances2 do
        local backgroundColor3 = a308 or Color3.fromRGB(200, 20, 20)
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 1 - (clampedValue * 0.6)
        local propertyTable = {BackgroundTransparency = 1}
        tweenService:Create(instance, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v6.Flash(backgroundColor3: Color3, a315: number, a316)
    --[[
      name: Flash
      line: 694
      upvalues:
        instances2 (copy, index: 1)
        tweenService (copy, index: 2)
    ]]
    for _, instance in instances2 do
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 1 - (math.clamp(a315, 0, 1) * 0.6)
        local propertyTable = {BackgroundTransparency = 1}
        tweenService:Create(instance, TweenInfo.new((a316 or 0.14), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v6.DamageFrom(source, a321, a322, life)
    --[[
      name: DamageFrom
      line: 706
      upvalues:
        frame (copy, index: 1)
        parent (ref,  index: 2)
        color32 (copy, index: 3)
        color (copy, index: 4)
        v296 (copy, index: 5)
    ]]
    local frame2 = frame(parent, "DamageDir", UDim2.fromOffset(0, 0))
    frame2.BackgroundTransparency = 1
    local v325 = {}
    local v326 = a321 and 22 or 18
    local v327 = a321 and 7 or 5

    for offset = -1, 1 do
        local name = "S" .. offset
        local udim2 = UDim2.fromOffset(v326, v327)
        local v331 = a322 or color32
        local parent2 = frame(frame2, name, udim2, nil, v331)
        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(1, 0)
        uiCorner.Parent = parent2
        local color3 = if a322 then Color3.fromRGB(60, 40, 10) else Color3.fromRGB(80, 0, 8)
        local stroke = Instance.new("UIStroke")
        stroke.Name = "Stroke"
        stroke.Thickness = 1.2
        local color2 = color3 or color
        stroke.Color = color2
        stroke.Transparency = 0.35
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Parent = parent2
        parent2:SetAttribute("Offset", offset)
        table.insert(v325, parent2)
    end

    table.insert(v296, {frame = frame2, source = source, t0 = os.clock(), life = life})

    if 6 < #v296 then
        local removedValue = table.remove(v296, 1)
        removedValue.frame:Destroy()
    end
end

local function updateIndicators()
    --[[
      name: updateIndicators
      line: 726
      upvalues:
        v296 (copy, index: 1)
    ]]
    if #v296 == 0 then
        return
    end

    local camera = workspace.CurrentCamera
    local timestamp = os.clock()
    local cFrame = camera.CFrame
    local vector3 = Vector3.new(cFrame.LookVector.X, 0, cFrame.LookVector.Z)
    local vector32 = Vector3.new(cFrame.RightVector.X, 0, cFrame.RightVector.Z)
    local readIndex = 1

    while readIndex <= #v296 do
        local v345 = v296[readIndex]
        local v346 = timestamp - v345.t0
        local life = v345.life or 0.6

        if life < v346 then
            v345.frame:Destroy()
            table.remove(v296, readIndex)
        else
            local v348 = v345.source - cFrame.Position
            local vector33 = Vector3.new(v348.X, 0, v348.Z)
            local v350 = 0

            if 0.1 < vector33.Magnitude and 0.01 < vector3.Magnitude then
                v350 = math.atan2(vector33.Unit:Dot(vector32.Unit), (vector33.Unit:Dot(vector3.Unit)))
            end

            local backgroundTransparency = math.clamp((v346 - (life - 0.45)) / 0.45, 0, 1)

            for _, child in v345.frame:GetChildren() do
                if child:IsA("Frame") then
                    local v354 = v350 + 0.1308996938995747 * (child:GetAttribute("Offset") or 0)
                    child.Position = UDim2.new(0.5, math.sin(v354) * 140, 0.5, -math.cos(v354) * 140)
                    child.Rotation = math.deg(v354)
                    child.BackgroundTransparency = backgroundTransparency
                    local stroke = child:FindFirstChild("Stroke")
                    if not stroke then
                        continue
                    end

                    stroke.Transparency = (backgroundTransparency * 0.65) + 0.35
                end
            end

            readIndex += 1
        end
    end
end

local frame5 = nil
local frame6 = nil
local textLabel = nil
local timestamp2 = 0
local v360 = 0
local parent4 = nil
local textLabel2 = nil
local textLabel3 = nil
local textLabel4 = nil

local function buildBars()
    --[[
      name: buildBars
      line: 779
      upvalues:
        frame5 (ref,  index: 1)
        frame (copy, index: 2)
        parent (ref,  index: 3)
        color (copy, index: 4)
        frame6 (ref,  index: 5)
        textLabel (ref,  index: 6)
        label (copy, index: 7)
        parent4 (ref,  index: 8)
        crit (copy, index: 9)
        textLabel2 (ref,  index: 10)
        textLabel3 (ref,  index: 11)
        color32 (copy, index: 12)
        fontFace2 (copy, index: 13)
        textLabel4 (ref,  index: 14)
    ]]
    frame5 = frame(parent, "Channel", UDim2.fromOffset(170, 10), UDim2.new(0.5, 0, 0.5, 76), color)
    frame5.BackgroundTransparency = 0.25
    local parent2 = frame5
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0.5, 0)
    uiCorner.Parent = parent2
    local parent3 = parent2
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 2
    stroke.Color = color
    stroke.Transparency = 0.2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent3
    frame6 = frame(parent2, "Fill", UDim2.fromScale(0, 1), UDim2.fromScale(0, 0.5), Color3.fromRGB(120, 220, 110))
    frame6.AnchorPoint = Vector2.new(0, 0.5)
    local parent5 = frame6
    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(0.5, 0)
    uiCorner2.Parent = parent5
    textLabel = label(parent2, "Text", "", 18, UDim2.new(0.5, 0, 0, -16))
    parent2.Visible = false
    parent4 = label(parent, "Toast", "", 22, UDim2.new(0.5, 0, 0.5, -124), crit)
    textLabel2 = label(parent, "Ammo", "", 18, UDim2.new(0.5, 0, 0.5, 60))
    textLabel2.Visible = false
    parent4.TextTransparency = 1

    if const uiStroke = parent4:FindFirstChildOfClass("UIStroke") then
        uiStroke.Transparency = 1
    end

    textLabel3 = label(parent, "Kill", "", 28, UDim2.new(0.5, 0, 0.5, 100), color32)
    textLabel3.FontFace = fontFace2
    textLabel3.TextTransparency = 1
    textLabel4 = label(parent, "KillSub", "", 17, UDim2.new(0.5, 0, 0.5, 122), crit)
    textLabel4.AutoLocalize = false
    textLabel4.TextTransparency = 1

    for _, textLabel5 in {textLabel3, textLabel4} do
        if const uiStroke2 = textLabel5:FindFirstChildOfClass("UIStroke") then
            uiStroke2.Transparency = 1
        end
    end
end

function v6.StartChannel(text: string, a377, a378)
    --[[
      name: StartChannel
      line: 814
      upvalues:
        timestamp2 (ref, index: 1)
        v360 (ref, index: 2)
        textLabel (ref, index: 3)
        frame6 (ref, index: 4)
        frame5 (ref, index: 5)
    ]]
    timestamp2 = os.clock()
    v360 = timestamp2 + a377
    textLabel.Text = text
    local frame = frame6
    local backgroundColor3 = a378 or Color3.fromRGB(120, 220, 110)
    frame.BackgroundColor3 = backgroundColor3
    frame6.Size = UDim2.fromScale(0, 1)
    frame5.Visible = true
end

function v6.StopChannel()
    --[[
      name: StopChannel
      line: 823
      upvalues:
        frame5 (ref, index: 1)
        v360 (ref, index: 2)
    ]]
    frame5.Visible = false
    v360 = 0
end

function v6.Toast(text: string, a382, a383)
    --[[
      name: Toast
      line: 828
      upvalues:
        parent4 (ref,  index: 1)
        crit (copy, index: 2)
        tweenService (copy, index: 3)
    ]]
    parent4.Text = text
    parent4.TextColor3 = a382 or crit
    parent4.TextTransparency = 0
    local uiStroke = parent4:FindFirstChildOfClass("UIStroke")
    if uiStroke then
        uiStroke.Transparency = 0.2
    end

    local uiScale = parent4:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")
    uiScale.Parent = parent4
    uiScale.Scale = 1.25
    local propertyTable = {Scale = 1}
    tweenService:Create(uiScale, TweenInfo.new(0.15, Enum.EasingStyle.Back), propertyTable):Play()
    local v387 = os.clock()
    parent4:SetAttribute("T", v387)

    task.delay(
        (a383 or 1.1),
        function()
            --[[
              line: 842
              upvalues:
                parent4 (ref,  index: 1)
                v387 (copy, index: 2)
                tweenService (copy, index: 3)
                uiStroke (copy, index: 4)
            ]]
            if parent4:GetAttribute("T") ~= v387 then
                return
            end

            local propertyTable = {TextTransparency = 1}
            tweenService:Create(parent4, TweenInfo.new(0.3), propertyTable):Play()

            if uiStroke then
                local propertyTable2 = {Transparency = 1}
                tweenService:Create(uiStroke, TweenInfo.new(0.3), propertyTable2):Play()
            end
        end
    )
end

function v6.KillBanner(text: string, a391)
    --[[
      name: KillBanner
      line: 855
      upvalues:
        textLabel3 (ref,  index: 1)
        textLabel4 (ref,  index: 2)
        tweenService (copy, index: 3)
    ]]
    textLabel3.Text = text
    textLabel4.Text = a391 or ""
    local v392 = os.clock()

    for _, parent in {textLabel3, textLabel4} do
        parent.TextTransparency = parent == textLabel4 and not a391 and 1 or 0

        if const uiStroke = parent:FindFirstChildOfClass("UIStroke") then
            uiStroke.Transparency = parent == textLabel4 and not a391 and 1 or 0.1
        end

        local uiScale = parent:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")
        uiScale.Parent = parent
        uiScale.Scale = 1.7
        local propertyTable = {Scale = 1}
        tweenService:Create(uiScale, TweenInfo.new(0.26, Enum.EasingStyle.Back), propertyTable):Play()
        parent:SetAttribute("T", v392)
    end

    task.delay(
        1.7,
        function()
            --[[
              line: 871
              upvalues:
                textLabel3 (ref,  index: 1)
                textLabel4 (ref,  index: 2)
                v392 (copy, index: 3)
                tweenService (copy, index: 4)
            ]]
            for _, instance in {textLabel3, textLabel4} do
                if instance:GetAttribute("T") == v392 then
                    local propertyTable = {TextTransparency = 1}
                    tweenService:Create(instance, TweenInfo.new(0.4), propertyTable):Play()
                    local uiStroke = instance:FindFirstChildOfClass("UIStroke")
                    if not uiStroke then
                        continue
                    end

                    local propertyTable2 = {Transparency = 1}
                    tweenService:Create(uiStroke, TweenInfo.new(0.4), propertyTable2):Play()
                end
            end
        end
    )
end

function v6.SetStyle(style)
    --[[
      name: SetStyle
      line: 886
      upvalues:
        v20 (copy, index: 1)
        v21 (ref,  index: 2)
        v12 (ref,  index: 3)
        clampedValue (ref,  index: 4)
        v24 (ref,  index: 5)
        v26 (ref,  index: 6)
        v25 (ref,  index: 7)
    ]]
    if not v20[style] then
        style = "Dot"
    end

    v21 = style

    for v404, frame in v20 do
        frame.Visible = v12 and v404 == style
    end

    clampedValue = 0
    v24 = 0
    v26 = false
    v25 = 0
end

function v6.GetStyle()
    --[[
      name: GetStyle
      line: 900
      upvalues:
        v21 (ref, index: 1)
    ]]
    return v21
end

function v6.SetCharge(charge: number)
    --[[
      name: SetCharge
      line: 904
      upvalues:
        clampedValue (ref, index: 1)
    ]]
    clampedValue = math.clamp(charge, 0, 1)
end

function v6.Kick(a407)
    --[[
      name: Kick
      line: 908
      upvalues:
        v24 (ref, index: 1)
    ]]
    v24 = math.min(v24 + a407, 30)
end

function v6.SetSpread(spread: number)
    --[[
      name: SetSpread
      line: 913
      upvalues:
        v25 (ref, index: 1)
    ]]
    v25 = math.max(0, spread)
end

function v6.SetPips(a409, a410, a411)
    --[[
      name: SetPips
      line: 918
      upvalues:
        parent2 (ref,  index: 1)
        v87 (copy, index: 2)
        color (copy, index: 3)
        color3 (copy, index: 4)
    ]]
    local endIndex = a410 or 0
    local frame = parent2
    frame.Visible = 0 < endIndex

    for layoutOrder = #v87 + 1, endIndex do
        local parent = Instance.new("Frame")
        parent.Name = "P" .. layoutOrder
        parent.LayoutOrder = layoutOrder
        parent.Size = UDim2.fromOffset(8, 8)
        parent.BorderSizePixel = 0
        parent.Rotation = 45
        parent.Parent = parent2

        local stroke = Instance.new("UIStroke")
        stroke.Name = "Stroke"
        stroke.Thickness = 1.2
        stroke.Color = color
        stroke.Transparency = 0.2
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Parent = parent
        v87[layoutOrder] = parent
    end

    for v417, frame2 in v87 do
        local backgroundColor3
        frame2.Visible = v417 <= endIndex
        local v420 = v417 <= a409

        if v420 then
            backgroundColor3 = a411 or color3
        else
            backgroundColor3 = color
        end

        frame2.BackgroundColor3 = backgroundColor3
        frame2.BackgroundTransparency = v420 and 0 or 0.55
    end
end

local v421 = {ARROWS = "ARROW", BULLETS = "BULLET"}

function v6.SetAmmoCount(a422: number, a423)
    --[[
      name: SetAmmoCount
      line: 943
      upvalues:
        textLabel2 (ref,  index: 1)
        v421 (copy, index: 2)
        color32 (copy, index: 3)
        crit (copy, index: 4)
        color3 (copy, index: 5)
    ]]
    local textColor3

    if not textLabel2 then
        return
    end

    if a422 == nil then
        textLabel2.Visible = false
        return
    end

    textLabel2.Visible = true
    local v425 = math.max(0, (math.floor(a422)))
    local v426 = a423 or ""

    if v425 == 1 then
        v426 = v421[v426] or v426
    end

    textLabel2.Text = `{v425} {v426}`
    local textLabel = textLabel2

    if not (a422 <= 0) then
        textColor3 = if a422 <= 3 then crit else color3
    else
        textColor3 = color32
    end

    textLabel.TextColor3 = textColor3
end

function v6.SetArc(a428, a429, a430)
    --[[
      name: SetArc
      line: 962
      upvalues:
        v28 (ref,  index: 1)
        v29 (ref,  index: 2)
        v30 (ref,  index: 3)
        color3 (copy, index: 4)
        v85 (copy, index: 5)
    ]]
    if a428 and 0 < a428 then
        v28 = os.clock() - (a430 or 0)
        v29 = v28 + a428
        v30 = a429 or color3

        return
    end

    v29 = 0

    for _, frame in v85 do
        frame.Visible = false
    end
end

function v6.SetBlocking(blocking)
    --[[
      name: SetBlocking
      line: 975
      upvalues:
        v26 (ref,  index: 1)
        v20 (copy, index: 2)
        tweenService (copy, index: 3)
    ]]
    v26 = blocking
    local shield = v20.Melee and v20.Melee:FindFirstChild("Shield")
    local pulse = shield and shield:FindFirstChild("Pulse")

    if pulse and blocking then
        pulse.Scale = 0.6
        local propertyTable = {Scale = 1}
        tweenService:Create(pulse, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v6.SetGuard(a437: number, a438)
    --[[
      name: SetGuard
      line: 986
      upvalues:
        frame2 (ref,  index: 1)
        frame3 (ref,  index: 2)
        color32 (copy, index: 3)
        crit (copy, index: 4)
        backgroundColor3 (copy, index: 5)
    ]]
    local backgroundColor32

    if not frame2 then
        return
    end

    local frame = frame2
    frame.Visible = a437 ~= nil

    if a437 == nil then
        return
    end

    frame3.Size = UDim2.fromScale(math.clamp(a437, 0, 1), 1)
    local frame4 = frame3

    if a438 then
        backgroundColor32 = color32
    else
        backgroundColor32 = if a437 <= 0.3 then crit else backgroundColor3
    end

    frame4.BackgroundColor3 = backgroundColor32
    frame3.BackgroundTransparency = a438 and 0.35 or 0
end

function v6.BlockPulse()
    --[[
      name: BlockPulse
      line: 1000
      upvalues:
        v20 (copy, index: 1)
        tweenService (copy, index: 2)
        color3 (copy, index: 3)
        backgroundColor3 (copy, index: 4)
    ]]
    local shield = v20.Melee and v20.Melee:FindFirstChild("Shield")
    if not shield then
        return
    elseif const pulse = shield:FindFirstChild("Pulse") then
        pulse.Scale = 1.45
        local propertyTable = {Scale = 1}
        tweenService:Create(pulse, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
    end

    for _, child in shield:GetChildren() do
        if child:IsA("Frame") then
            child.BackgroundColor3 = color3
            child.BackgroundTransparency = 0
            local propertyTable = {BackgroundTransparency = 0.3, BackgroundColor3 = backgroundColor3}
            tweenService:Create(child, TweenInfo.new(0.25), propertyTable):Play()
        end
    end
end

function v6.SetFrozen(frozen)
    --[[
      name: SetFrozen
      line: 1020
      upvalues:
        v27 (ref,  index: 1)
        parent (ref,  index: 2)
        color33 (copy, index: 3)
        v11 (ref,  index: 4)
    ]]
    if v27 == frozen then
        return
    end

    v27 = frozen

    for _, descendant in parent:GetDescendants() do
        if descendant:IsA("Frame") then
            if descendant.Name ~= "Dot" then
                continue
            end

            descendant.BackgroundColor3 = if v27 then color33 else v11
        end
    end
end

local function spreadPx(a452: number)
    --[[
      name: spreadPx
      line: 1032
      upvalues:
        scale (ref, index: 1)
    ]]
    local camera = workspace.CurrentCamera
    local fieldOfView = camera.FieldOfView
    local v455 = camera.ViewportSize.Y / 2

    return (math.tan((math.rad(a452))) / math.tan((math.rad(fieldOfView / 2)))) * v455 / scale
end

local function strokeOf(a457)
    --[[
      name: strokeOf
      line: 1039
    ]]
    return (a457:FindFirstChild("Stroke"))
end

local function update(deltaTime: number)
    --[[
      name: update
      line: 1043
      upvalues:
        v24 (ref,  index: 1)
        v20 (copy, index: 2)
        v21 (ref,  index: 3)
        clampedValue (ref,  index: 4)
        crit (copy, index: 5)
        v11 (ref,  index: 6)
        v25 (ref,  index: 7)
        scale (ref,  index: 8)
        v26 (ref,  index: 9)
        v29 (ref,  index: 10)
        v28 (ref,  index: 11)
        v85 (copy, index: 12)
        v30 (ref,  index: 13)
        color (copy, index: 14)
        v6 (copy, index: 15)
        v360 (ref,  index: 16)
        timestamp2 (ref,  index: 17)
        frame6 (ref,  index: 18)
        updateIndicators (copy, index: 19)
        updateNumbers (copy, index: 20)
    ]]
    local timestamp = os.clock()
    v24 = math.max(0, v24 - (deltaTime * 80))
    local frame = v20[v21]

    if v21 == "Bow" or v21 == "Throw" then
        local v462
        local ring = frame:FindFirstChild("Ring")
        local v464 = v21 ~= "Bow" and 44 or 66
        local v465 = v464 - (v464 - 12) * (clampedValue ^ 0.8)
        ring.Size = UDim2.fromOffset(v465, v465)
        local stroke = ring:FindFirstChild("Stroke")

        if not (0.999 <= clampedValue) then
            v462 = v11
        else
            v462 = crit
        end

        stroke.Color = v462
        stroke.Thickness = not (0.999 <= clampedValue) and 2.2 or math.sin(timestamp * 20) * 0.6 + 2.8
        stroke.Transparency = not (0 < clampedValue) and 0.35 or 0

        if v21 == "Bow" then
            for v467, v468 in {-1, 1} do
                local child = frame:FindFirstChild("Side" .. v467)
                child.Position = UDim2.new(0.5, v468 * ((v465 / 2) + 8), 0.5, 0)
                child.BackgroundColor3 = stroke.Color
            end
        end
    elseif v21 == "Gun" then
        local v470 = v25
        local camera = workspace.CurrentCamera
        local fieldOfView = camera.FieldOfView
        local v473 = camera.ViewportSize.Y / 2
        local v474 = ((math.tan((math.rad(v470))) / math.tan((math.rad(fieldOfView / 2)))) * v473 / scale) + 5 + v24
        local up = frame:FindFirstChild("Up")
        local down = frame:FindFirstChild("Down")
        local left = frame:FindFirstChild("Left")
        local right = frame:FindFirstChild("Right")
        up.Position = UDim2.new(0.5, 0, 0.5, -v474 - 5)
        down.Position = UDim2.new(0.5, 0, 0.5, v474 + 5)
        left.Position = UDim2.new(0.5, -v474 - 5, 0.5, 0)
        right.Position = UDim2.new(0.5, v474 + 5, 0.5, 0)
    elseif v21 == "Spread" then
        local ring = frame:FindFirstChild("Ring")
        local v480 = v25
        local camera = workspace.CurrentCamera
        local fieldOfView = camera.FieldOfView
        local v483 = camera.ViewportSize.Y / 2
        local v484 = math.max(10, ((math.tan((math.rad(v480))) / math.tan((math.rad(fieldOfView / 2)))) * v483) / scale) + v24 * 0.6
        ring.Size = UDim2.fromOffset(v484 * 2, v484 * 2)

        for index = 0, 3 do
            local v486 = math.rad(index * 90)
            frame:FindFirstChild("Notch" .. index).Position = UDim2.new(0.5, math.sin(v486) * v484, 0.5, -math.cos(v486) * v484)
        end
    elseif v21 == "Melee" then
        local ring = frame:FindFirstChild("Ring")
        local stroke = ring:FindFirstChild("Stroke")

        if not (0 < clampedValue) then
            stroke.Color = v11
            stroke.Transparency = 0.45
            stroke.Thickness = 1.6
            ring.Size = UDim2.fromOffset(24, 24)
        else
            local v489 = 46 - clampedValue * 26
            ring.Size = UDim2.fromOffset(v489, v489)
            stroke.Color = if 0.999 <= clampedValue then crit else v11
            stroke.Transparency = 0
            stroke.Thickness = not (0.999 <= clampedValue) and 2.2 or math.sin(timestamp * 20) * 0.6 + 2.8
        end

        local shield = frame:FindFirstChild("Shield")
        shield.Visible = v26 and clampedValue <= 0
        ring.Visible = not shield.Visible
    end

    if 0 < v29 then
        local clampedValue2 = math.clamp((timestamp - v28) / math.max(0.01, v29 - v28), 0, 1)
        local flooredValue = math.floor((clampedValue2 * 24) + 0.5)

        for v493, frame2 in v85 do
            frame2.Visible = true
            frame2.BackgroundColor3 = if v493 <= flooredValue then v30 else color
            frame2.BackgroundTransparency = not (v493 <= flooredValue) and 0.6 or 0.05
        end

        if 1 <= clampedValue2 then
            v6.SetArc(nil)
        end
    end

    if 0 < v360 then
        local clampedValue3 = math.clamp((timestamp - timestamp2) / math.max(0.01, v360 - timestamp2), 0, 1)
        frame6.Size = UDim2.fromScale(clampedValue3, 1)
    end

    updateIndicators()
    updateNumbers()
end

function v6.Init()
    --[[
      name: Init
      line: 1121
      upvalues:
        localPlayer (copy, index: 1)
        combatHud (ref,  index: 2)
        parent (ref,  index: 3)
        frame (copy, index: 4)
        scale (ref,  index: 5)
        frame4 (ref,  index: 6)
        parent3 (ref,  index: 7)
        buildVignette (copy, index: 8)
        buildStyles (copy, index: 9)
        buildHitmarker (copy, index: 10)
        buildBars (copy, index: 11)
        v12 (ref,  index: 12)
        v11 (ref,  index: 13)
        HudColors (copy, index: 14)
        v20 (copy, index: 15)
        v21 (ref,  index: 16)
        v27 (ref,  index: 17)
        color33 (copy, index: 18)
        runService (copy, index: 19)
        update (copy, index: 20)
    ]]
    local playerGui = localPlayer:WaitForChild("PlayerGui")

    if const combatHud2 = playerGui:FindFirstChild("CombatHUD") then
        combatHud2:Destroy()
    end

    combatHud = Instance.new("ScreenGui")
    combatHud.Name = "CombatHUD"
    combatHud.IgnoreGuiInset = true
    combatHud.ScreenInsets = Enum.ScreenInsets.None
    combatHud.ResetOnSpawn = false
    combatHud.DisplayOrder = 4
    combatHud.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    combatHud.Parent = playerGui
    parent = frame(combatHud, "Center", UDim2.fromOffset(0, 0), UDim2.fromScale(0.5, 0.5))
    parent.BackgroundTransparency = 1
    local screenScale = Instance.new("UIScale")
    screenScale.Name = "ScreenScale"
    screenScale.Parent = parent

    local function rescale()
        --[[
          name: rescale
          line: 1141
          upvalues:
            scale (ref,  index: 1)
            screenScale (copy, index: 2)
        ]]
        local viewportSize = workspace.CurrentCamera.ViewportSize
        scale = math.clamp(math.min(viewportSize.X / 1600, viewportSize.Y / 900), 0.75, 1.6)
        screenScale.Scale = scale
    end

    local viewportSize = workspace.CurrentCamera.ViewportSize
    scale = math.clamp(math.min(viewportSize.X / 1600, viewportSize.Y / 900), 0.75, 1.6)
    screenScale.Scale = scale
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale)
    frame4 = frame(combatHud, "Directions", UDim2.fromScale(1, 1), UDim2.fromScale(0.5, 0.5))
    frame4.BackgroundTransparency = 1
    parent3 = frame(combatHud, "Numbers", UDim2.fromScale(1, 1), UDim2.fromScale(0.5, 0.5))
    parent3.BackgroundTransparency = 1
    parent3.ZIndex = 2
    buildVignette()
    buildStyles()
    buildHitmarker()
    buildBars()

    local function applyCross()
        --[[
          name: applyCross
          line: 1161
          upvalues:
            v12 (ref,  index: 1)
            localPlayer (copy, index: 2)
            v11 (ref,  index: 3)
            HudColors (copy, index: 4)
            v20 (copy, index: 5)
            v21 (ref,  index: 6)
            v27 (ref,  index: 7)
            color33 (copy, index: 8)
        ]]
        v12 = localPlayer:GetAttribute("CrosshairOff") ~= true
        v11 = HudColors.Pick(HudColors.CROSSHAIR, localPlayer:GetAttribute("CrosshairColor")).color

        for v503, frame in v20 do
            frame.Visible = v12 and v503 == v21

            for _, descendant in frame:GetDescendants() do
                local v507
                local v508, v509, v510, v511 = false, false, false, false

                if descendant:IsA("Frame") then
                    if descendant.Name == "Dot" then
                        v509 = true
                    elseif descendant.Name:match("^Side") then
                        v509 = true
                    elseif descendant.Name:match("^Notch") then
                        v509 = true
                    elseif descendant.Name == "Up" then
                        v509 = true
                    elseif descendant.Name == "Down" then
                        v509 = true
                    elseif descendant.Name == "Left" then
                        v509 = true
                    elseif descendant.Name ~= "Right" then
                        v508 = true
                    else
                        v509 = true
                    end
                else
                    v508 = true
                end

                if v508
                    and descendant:IsA("UIStroke")
                    and descendant.Name == "Stroke"
                    and descendant.Parent
                    and descendant.Parent.Name ~= "Rim"
                then
                    descendant.Color = v11
                end

                if v509 then
                    if descendant.Name ~= "Dot" then
                        v510 = true
                    elseif v27 then
                        v507 = color33
                        v511 = true
                    else
                        v510 = true
                    end
                end

                if v510 then
                    v507 = v11
                    v511 = true
                end

                if v511 then
                    descendant.BackgroundColor3 = v507
                end
            end
        end
    end

    applyCross()
    localPlayer:GetAttributeChangedSignal("CrosshairOff"):Connect(applyCross)
    localPlayer:GetAttributeChangedSignal("CrosshairColor"):Connect(applyCross)
    runService.RenderStepped:Connect(update)
end

function v6.ScreenScale()
    --[[
      name: ScreenScale
      line: 1181
      upvalues:
        scale (ref, index: 1)
    ]]
    return scale
end

function v6.SetVisible(visible: boolean)
    --[[
      name: SetVisible
      line: 1185
      upvalues:
        combatHud (ref, index: 1)
    ]]
    if combatHud then
        combatHud.Enabled = visible
    end
end

return v6