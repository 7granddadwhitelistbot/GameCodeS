game:GetService("GuiService")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local HudColors = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("HudColors"))
local v5 = {}
local localPlayer = players.LocalPlayer
local fontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.ExtraBold)
local fontFace2 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Heavy)
local color3 = Color3.fromRGB(250, 248, 242)
local v10 = color3
local v11 = true
local crit = Color3.fromRGB(255, 208, 60)
local color32 = Color3.fromRGB(255, 62, 62)
local backgroundColor3 = Color3.fromRGB(96, 186, 255)
local color = Color3.fromRGB(16, 12, 10)
local color33 = Color3.fromRGB(120, 110, 100)
local combatHud = nil
local parent = nil
local v19 = {}
local v20 = "Dot"
local scale = 1
local clampedValue = 0
local v23 = 0
local v24 = 0
local v25 = false
local v26 = false
local v27 = 0
local v28 = 0
local v29 = color3
local targetValue = Color3.fromRGB(255, 86, 66)
local v31 = {}
local v32 = {}
local v33 = true
local v34 = nil
local timestamp = -math.huge
local v36 = 0
local v37 = 0
local alpha = 0

local function stroke(parent: Instance?, thickness: number, a42, a43)
    --[[
      name: stroke
      line: 60
      upvalues:
        color (copy, index: 1)
    ]]
    local color2
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = thickness

    if a42 then
        color2 = a42
    else
        color2 = color
    end

    stroke.Color = color2
    stroke.Transparency = a43 or 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent

    return stroke
end

local function frame(parent: Instance?, name: string, size: UDim2, udim2: UDim2?, a51)
    --[[
      name: frame
      line: 71
      upvalues:
        color3 (copy, index: 1)
    ]]
    local frame = Instance.new("Frame")
    frame.Name = name
    frame.Size = size
    local position = udim2 or UDim2.fromScale(0.5, 0.5)
    frame.Position = position
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.BackgroundColor3 = a51 or color3
    frame.BorderSizePixel = 0
    frame.Parent = parent

    return frame
end

local function round(parent: Instance?, a56)
    --[[
      name: round
      line: 83
    ]]
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(a56 or 1, 0)
    uiCorner.Parent = parent
end

local function dot(parent: Instance?, a60: number)
    --[[
      name: dot
      line: 89
      upvalues:
        frame (copy, index: 1)
        color (copy, index: 2)
    ]]
    local parent2 = frame(parent, "Dot", UDim2.fromOffset(a60, a60))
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

local function ring(parent: Frame, name: string, a67: number, thickness: number, a69: number)
    --[[
      name: ring
      line: 96
      upvalues:
        frame (copy, index: 1)
        color3 (copy, index: 2)
        color (copy, index: 3)
    ]]
    local parent2 = frame(parent, name, UDim2.fromOffset(a67, a67))
    parent2.BackgroundTransparency = 1

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = parent2

    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = thickness
    stroke.Color = color3
    stroke.Transparency = a69 or 0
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

local function tick(parent: Instance?, name: string, a79: number, a80: number)
    --[[
      name: tick
      line: 119
      upvalues:
        frame (copy, index: 1)
        color (copy, index: 2)
    ]]
    local parent2 = frame(parent, name, UDim2.fromOffset(a79, a80))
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
      line: 125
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

local v93 = {}
local parent2 = nil
local v95 = {}
local frame2 = nil
local frame3 = nil

local function buildStyles()
    --[[
      name: buildStyles
      line: 152
      upvalues:
        frame (copy, index: 1)
        parent (ref,  index: 2)
        color (copy, index: 3)
        ring (copy, index: 4)
        backgroundColor3 (copy, index: 5)
        v19 (copy, index: 6)
        v31 (copy, index: 7)
        v32 (copy, index: 8)
        color3 (copy, index: 9)
        v93 (copy, index: 10)
        parent2 (ref,  index: 11)
        frame2 (ref,  index: 12)
        frame3 (ref,  index: 13)
    ]]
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
    local v104 = {{"Top", UDim2.fromOffset(28, 20), UDim2.fromScale(0.5, 0.3)}, {"Point", UDim2.fromOffset(20, 20), UDim2.fromScale(0.5, 0.58)}}

    for _, v106 in v104 do
        local parent5 = frame(parent4, v106[1], v106[2], v106[3], backgroundColor3)
        parent5.BackgroundTransparency = 0.3

        if v106[1] == "Point" then
            parent5.Rotation = 45
        end

        local uiCorner2 = Instance.new("UICorner")
        local newUDim = UDim.new
        local v110 = v106[1] ~= "Top" and 3 or 5
        uiCorner2.CornerRadius = newUDim(0, v110)
        uiCorner2.Parent = parent5
    end

    local pulse = Instance.new("UIScale")
    pulse.Name = "Pulse"
    pulse.Parent = parent4
    v19.Melee = melee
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

    for v116, v117 in {-1, 1} do
        local parent7 = frame(bow, "Side" .. v116, UDim2.fromOffset(9, 2.5))
        local stroke3 = Instance.new("UIStroke")
        stroke3.Name = "Stroke"
        stroke3.Thickness = 1
        stroke3.Color = color
        stroke3.Transparency = 0.3
        stroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke3.Parent = parent7
        parent7.Position = UDim2.new(0.5, v117 * 44, 0.5, 0)
    end

    v19.Bow = bow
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
        local v126 = name == "Up" or name == "Down"
        local v127 = v126 and 2.5 or 10
        local v128 = v126 and 10 or 2.5
        local parent9 = frame(gun, name, UDim2.fromOffset(v127, v128))
        local stroke5 = Instance.new("UIStroke")
        stroke5.Name = "Stroke"
        stroke5.Thickness = 1
        stroke5.Color = color
        stroke5.Transparency = 0.3
        stroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke5.Parent = parent9
    end

    v19.Gun = gun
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
        local v136
        local v137 = math.rad(index * 90)
        local name = "Notch" .. index

        if index % 2 == 0 then
            v136 = 2.5
        else
            v136 = 8
        end

        local v139 = index % 2 ~= 0 and 2.5 or 8
        local parent11 = frame(spread, name, UDim2.fromOffset(v136, v139))
        local stroke7 = Instance.new("UIStroke")
        stroke7.Name = "Stroke"
        stroke7.Thickness = 1
        stroke7.Color = color
        stroke7.Transparency = 0.3
        stroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke7.Parent = parent11
        parent11.Position = UDim2.new(0.5, math.sin(v137) * 40, 0.5, -math.cos(v137) * 40)
    end

    v19.Spread = spread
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
    v19.Throw = throw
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
    v19.Use = use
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
    v19.Dot = dot

    for _, parent15 in v19 do
        parent15.Visible = false
        local punch = Instance.new("UIScale")
        punch.Name = "Punch"
        punch.Parent = parent15
    end

    v19.Dot.Visible = true

    for v153, frame4 in v19 do
        v31[v153] = frame4:FindFirstChild("Dot")
        v32[v153] = not v31[v153] and 4 or v31[v153].Size.X.Offset
    end

    local parent16 = frame(parent, "Arc", UDim2.fromOffset(0, 0))
    parent16.BackgroundTransparency = 1

    for index = 1, 24 do
        local v157 = ((index - 1) / 24) * math.pi * 2
        local parent17 = frame(parent16, "D" .. index, UDim2.fromOffset(4, 4), UDim2.new(0.5, math.sin(v157) * 30, 0.5, -math.cos(v157) * 30), color3)
        local uiCorner7 = Instance.new("UICorner")
        uiCorner7.CornerRadius = UDim.new(1, 0)
        uiCorner7.Parent = parent17
        parent17.Visible = false
        v93[index] = parent17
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
    local parent19 = frame2
    local stroke9 = Instance.new("UIStroke")
    stroke9.Name = "Stroke"
    stroke9.Thickness = 1.5
    stroke9.Color = color
    stroke9.Transparency = 0.25
    stroke9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke9.Parent = parent19
    frame3 = frame(frame2, "Fill", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0.5), backgroundColor3)
    frame3.AnchorPoint = Vector2.new(0, 0.5)
    local parent20 = frame3
    local uiCorner9 = Instance.new("UICorner")
    uiCorner9.CornerRadius = UDim.new(0.5, 0)
    uiCorner9.Parent = parent20
    frame2.Visible = false
end

local instances = {}
local timestamp2 = 0
local v169 = {Vector2.new(-1, -1), Vector2.new(1, -1), Vector2.new(1, 1), Vector2.new(-1, 1)}

local function buildHitmarker()
    --[[
      name: buildHitmarker
      line: 283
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

local function markerColor(a177)
    --[[
      name: markerColor
      line: 298
      upvalues:
        color32 (copy, index: 1)
        crit (copy, index: 2)
        color3 (copy, index: 3)
    ]]
    if a177 == "kill" then
        return color32
    end

    if a177 == "crit" then
        return crit
    end

    return color3
end

local function punch(scale)
    --[[
      name: punch
      line: 302
      upvalues:
        v19 (copy, index: 1)
        v20 (ref,  index: 2)
        tweenService (copy, index: 3)
    ]]
    local v180 = v19[v20]
    v180 = v180 and v180:FindFirstChild("Punch")

    if v180 then
        v180.Scale = scale
        local propertyTable = {Scale = 1}
        tweenService:Create(v180, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v5.Hitmarker(a182)
    --[[
      name: Hitmarker
      line: 312
      upvalues:
        timestamp2 (ref,  index: 1)
        color32 (copy, index: 2)
        crit (copy, index: 3)
        color3 (copy, index: 4)
        instances (copy, index: 5)
        v169 (copy, index: 6)
        tweenService (copy, index: 7)
        punch (copy, index: 8)
    ]]
    local backgroundColor3
    timestamp2 = os.clock()

    if a182 ~= "kill" then
        backgroundColor3 = if a182 == "crit" then crit else color3
    else
        backgroundColor3 = color32
    end

    local v184 = a182 == "kill" or a182 == "crit"
    local v185 = a182 ~= "kill" and (a182 ~= "crit" and 11 or 14) or 18
    local v186 = a182 ~= "kill" and (a182 ~= "crit" and 2.8 or 3.4) or 4
    local v187 = a182 ~= "kill" and 6 or 8
    local v188 = a182 ~= "kill" and (v184 and 15 or 12) or 20
    local backgroundTransparency = a182 ~= "predict" and 0 or 0.25

    for v190, instance in instances do
        local vector2 = v169[v190]
        instance.Size = UDim2.fromOffset(v185 * 1.4, v186)
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = backgroundTransparency
        instance.Position = UDim2.new(0.5, vector2.X * v187, 0.5, vector2.Y * v187)
        local stroke = instance:FindFirstChild("Stroke")
        stroke.Transparency = backgroundTransparency + 0.25
        local v194 = TweenInfo.new
        local v195 = a182 ~= "kill" and 0.34 or 0.55
        v194 = v194(v195, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local propertyTable = {BackgroundTransparency = 1, Position = UDim2.new(0.5, vector2.X * v188, 0.5, vector2.Y * v188), Size = UDim2.fromOffset(v185, v186)}
        tweenService:Create(instance, v194, propertyTable):Play()
        tweenService:Create(stroke, v194, {Transparency = 1}):Play()
    end

    local scale = a182 == "kill" and 1.6 or v184 and 1.35 or 1.2
    punch(scale)
end

function v5.UpgradeHitmarker(a198)
    --[[
      name: UpgradeHitmarker
      line: 341
      upvalues:
        timestamp2 (ref,  index: 1)
        v5 (copy, index: 2)
        color32 (copy, index: 3)
        crit (copy, index: 4)
        color3 (copy, index: 5)
        instances (copy, index: 6)
        tweenService (copy, index: 7)
    ]]
    if a198 == "kill" or a198 == "crit" or 0.3 < os.clock() - timestamp2 then
        v5.Hitmarker(a198)
        return
    end

    local backgroundColor3

    if a198 ~= "kill" then
        backgroundColor3 = if a198 == "crit" then crit else color3
    else
        backgroundColor3 = color32
    end

    local v200 = math.max(0.12, 0.34 - (os.clock() - timestamp2))
    local tweenInfo = TweenInfo.new(v200, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, instance in instances do
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 0
        local stroke = instance:FindFirstChild("Stroke")
        stroke.Transparency = 0.25
        tweenService:Create(instance, tweenInfo, {BackgroundTransparency = 1}):Play()
        tweenService:Create(stroke, tweenInfo, {Transparency = 1}):Play()
    end
end

local v205 = {}
local v206 = {}
local parent3 = nil
local v208 = {crit = crit, kill = color32, dot = Color3.fromRGB(255, 150, 60), health = color3, blocked = Color3.fromRGB(150, 200, 255), armor = Color3.fromRGB(170, 190, 215)}
local v209 = {crit = 56, kill = 62, dot = 26, health = 42, blocked = 34, armor = 38}

local function popNumber(a211)
    --[[
      name: popNumber
      line: 404
      upvalues:
        scale (ref,  index: 1)
        tweenService (copy, index: 2)
    ]]
    local v212 = a211.big and 1.7 or 1.5
    local scale2 = v212 * scale
    a211.scale.Scale = scale * 0.3
    local propertyTable = {Scale = scale2}
    tweenService:Create(a211.scale, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()

    task.delay(
        0.12,
        function()
            --[[
              line: 408
              upvalues:
                a211 (copy, index: 1)
                tweenService (copy, index: 2)
                scale (ref,  index: 3)
            ]]
            if a211.label.Parent then
                tweenService:Create(a211.scale, TweenInfo.new(0.14, Enum.EasingStyle.Quad), {Scale = scale}):Play()
            end
        end
    )
end

local function tagLabel(parent, text: string, textColor3)
    --[[
      name: tagLabel
      line: 415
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
      line: 435
      upvalues:
        v208 (copy, index: 1)
        color3 (copy, index: 2)
        v209 (copy, index: 3)
        color (copy, index: 4)
    ]]
    if kind2.kind == kind or kind2.kind == "kill" then
        return
    end

    kind2.kind = kind
    kind2.big = kind == "crit" or kind == "kill"
    kind2.label.TextColor3 = v208[kind] or color3
    kind2.label.TextSize = v209[kind] or 42
    kind2.stroke.Color = if kind == "kill" then Color3.fromRGB(60, 6, 6) else color

    if kind2.tag then
        kind2.tag.TextColor3 = kind2.label.TextColor3
    end
end

local function display(a225)
    --[[
      name: display
      line: 451
    ]]
    local predN = a225.predN

    if a225.confN < predN then
        return (math.max(a225.confAmount, a225.predAmount))
    end

    return a225.confAmount
end

local function refresh(a228, a229)
    --[[
      name: refresh
      line: 458
      upvalues:
        popNumber (copy, index: 1)
    ]]
    local predN = a228.predN
    local v231 = if a228.confN < predN then math.max(a228.confAmount, a228.predAmount) else a228.confAmount
    local v232 = math.floor(v231 + 0.5) ~= math.floor(a228.amount + 0.5)
    a228.amount = v231
    a228.label.Text = tostring((math.floor(v231 + 0.5)))

    if a229 or v232 then
        popNumber(a228)
    end
end

local function newNumber(world, kind, key, a237: number)
    --[[
      name: newNumber
      line: 468
      upvalues:
        v206 (copy, index: 1)
        fontFace2 (copy, index: 2)
        v209 (copy, index: 3)
        v208 (copy, index: 4)
        color3 (copy, index: 5)
        parent3 (ref,  index: 6)
        color (copy, index: 7)
        v205 (copy, index: 8)
    ]]
    local color2
    local timestamp = os.clock()
    local parent = table.remove(v206)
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
    label.TextSize = v209[kind] or 42
    local textColor3 = v208[kind] or color3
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
    local v245 = {tag = nil, amount = 0, predAmount = 0, predN = 0, confAmount = 0, confN = 0, predUntil = 0, label = label, stroke = uiStroke, world = world, t0 = timestamp, lastHit = timestamp, offset = Vector2.new((math.random() - 0.5) * 18, a237 * -32), key = key, kind = kind, scale = label:FindFirstChildOfClass("UIScale"), big = (kind == "crit")
        or (kind == "kill")}
    table.insert(v205, v245)

    return v245
end

local function stacked(key, timestamp: number)
    --[[
      name: stacked
      line: 519
      upvalues:
        v205 (copy, index: 1)
    ]]
    local count = 0

    if key ~= nil then
        for _, v251 in v205 do
            if v251.key == key and timestamp - v251.t0 < 0.5 then
                count += 1
            end
        end
    end

    return count
end

function v5.PredictNumber(world, predAmount, a254, key)
    --[[
      name: PredictNumber
      line: 534
      upvalues:
        parent3 (ref,  index: 1)
        v205 (copy, index: 2)
        setKind (copy, index: 3)
        popNumber (copy, index: 4)
        newNumber (copy, index: 5)
        stacked (copy, index: 6)
    ]]
    if predAmount < 0.5 or not parent3 or key == nil then
        return
    end

    local timestamp = os.clock()

    for _, kind in v205 do
        if kind.key == key and timestamp - kind.lastHit < 0.45 and kind.kind ~= "dot" then
            kind.predAmount += predAmount
            kind.predN += 1
            kind.lastHit = timestamp
            kind.predUntil = timestamp + 0.7
            kind.t0 = math.max(kind.t0, timestamp - 0.25)

            if a254 then
                setKind(kind, "crit")
            end

            local predN = kind.predN
            local v260 = if kind.confN < predN then math.max(kind.confAmount, kind.predAmount) else kind.confAmount
            local _ = math.floor(v260 + 0.5) ~= math.floor(kind.amount + 0.5)
            kind.amount = v260
            kind.label.Text = tostring((math.floor(v260 + 0.5)))
            popNumber(kind)

            return
        end
    end

    local kind = a254 and "crit" or "health"
    local v263 = newNumber(world, kind, key, (stacked(key, timestamp)))
    v263.predAmount = predAmount
    v263.predN = 1
    v263.predUntil = timestamp + 0.7
    local predN = v263.predN
    local v265 = if v263.confN < predN then math.max(v263.confAmount, v263.predAmount) else v263.confAmount
    local _ = math.floor(v265 + 0.5) ~= math.floor(v263.amount + 0.5)
    v263.amount = v265
    v263.label.Text = tostring((math.floor(v265 + 0.5)))
    popNumber(v263)
end

function v5.DamageNumber(world, confAmount, kind2, key, text: string)
    --[[
      name: DamageNumber
      line: 561
      upvalues:
        parent3 (ref,  index: 1)
        v205 (copy, index: 2)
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
        for _, kind3 in v205 do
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

                local v277 = false
                local v278

                if text and not kind3.tag then
                    kind3.tag = tagLabel(kind3.label, text, kind3.label.TextColor3)
                end

                local v279 = kind3.kind ~= kind
                local predN2 = kind3.predN

                if not (kind3.confN < predN2) then
                    v278 = kind3.confAmount
                else
                    v278 = math.max(kind3.confAmount, kind3.predAmount)
                end

                local v281 = math.floor(v278 + 0.5) ~= math.floor(kind3.amount + 0.5)
                kind3.amount = v278
                kind3.label.Text = tostring((math.floor(v278 + 0.5)))

                if v279 then
                    v277 = true
                elseif v281 then
                    v277 = true
                end

                if v277 then
                    popNumber(kind3)
                end

                return
            end
        end

        for _, kind in v205 do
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
                local v285 = if kind.confN < predN then math.max(kind.confAmount, kind.predAmount) else kind.confAmount
                local _ = math.floor(v285 + 0.5) ~= math.floor(kind.amount + 0.5)
                kind.amount = v285
                kind.label.Text = tostring((math.floor(v285 + 0.5)))
                popNumber(kind)

                return
            end
        end
    end

    local v287 = newNumber(world, kind2, key, (stacked(key, timestamp)))
    v287.confAmount = confAmount
    v287.confN = 1

    if text then
        v287.tag = tagLabel(v287.label, text, v287.label.TextColor3)
    end

    local predN = v287.predN
    local v289 = if v287.confN < predN then math.max(v287.confAmount, v287.predAmount) else v287.confAmount
    local _ = math.floor(v289 + 0.5) ~= math.floor(v287.amount + 0.5)
    v287.amount = v289
    v287.label.Text = tostring((math.floor(v289 + 0.5)))
    popNumber(v287)
end

local function updateNumbers()
    --[[
      name: updateNumbers
      line: 615
      upvalues:
        v205 (copy, index: 1)
        popNumber (copy, index: 2)
        v206 (copy, index: 3)
        scale (ref,  index: 4)
    ]]
    if #v205 == 0 then
        return
    end

    local camera = workspace.CurrentCamera
    local timestamp = os.clock()
    local readIndex = 1

    while readIndex <= #v205 do
        local v295 = v205[readIndex]
        local predN = v295.predN

        if v295.confN < predN and v295.predUntil < timestamp then
            v295.predN = v295.confN
            v295.predAmount = v295.confAmount

            if v295.confN == 0 then
                v295.t0 = math.min(v295.t0, timestamp - 0.9999999999999999)
            else
                local predN2 = v295.predN
                local v298 = if v295.confN < predN2 then math.max(v295.confAmount, v295.predAmount) else v295.confAmount
                local v299 = math.floor(v298 + 0.5) ~= math.floor(v295.amount + 0.5)
                v295.amount = v298
                v295.label.Text = tostring((math.floor(v298 + 0.5)))

                if v299 then
                    popNumber(v295)
                end
            end
        end

        local v300 = timestamp - v295.t0

        if not (1.15 <= v300) then
            local v301 = v300 / 1.15
            local y = 3.5 * (1 - ((1 - v301) * (1 - v301)))
            local v303, v304 = camera:WorldToViewportPoint(v295.world + Vector3.new(0, y, 0))
            v295.label.Visible = v304 and (0 < v303.Z)
            v295.label.Position = UDim2.fromOffset(v303.X + (v295.offset.X * scale), v303.Y + (v295.offset.Y * scale))
            local clampedValue = math.clamp((v300 - 0.7499999999999999) / 0.4, 0, 1)
            v295.label.TextTransparency = clampedValue
            v295.stroke.Transparency = clampedValue

            if v295.tag then
                v295.tag.TextTransparency = clampedValue
            end

            readIndex += 1
        else
            if v295.tag then
                v295.tag:Destroy()
            end

            if not (#v206 < 24) then
                v295.label:Destroy()
            else
                v295.label.Visible = false
                v295.label.Parent = nil
                table.insert(v206, v295.label)
            end

            table.remove(v205, readIndex)
        end
    end
end

local v306 = {}
local frame4 = nil
local instances2 = {}

local function buildVignette()
    --[[
      name: buildVignette
      line: 671
      upvalues:
        color32 (copy, index: 1)
        combatHud (ref,  index: 2)
        instances2 (copy, index: 3)
    ]]
    local v310 = {"Top", UDim2.new(1, 0, 0.24, 0), UDim2.fromScale(0.5, 0), Vector2.new(0.5, 0), 90}
    local v311 = {"Bottom", UDim2.new(1, 0, 0.24, 0), UDim2.fromScale(0.5, 1), Vector2.new(0.5, 1), -90}
    local v312 = {"Left", UDim2.new(0.2, 0, 1, 0), UDim2.fromScale(0, 0.5), Vector2.new(0, 0.5), 0}

    for _, v314 in {v310, v311, v312, {"Right", UDim2.new(0.2, 0, 1, 0), UDim2.fromScale(1, 0.5), Vector2.new(1, 0.5), 180}} do
        local parent = Instance.new("Frame")
        parent.Name = "Vignette" .. v314[1]
        parent.Size = v314[2]
        parent.Position = v314[3]
        parent.AnchorPoint = v314[4]
        parent.BorderSizePixel = 0
        parent.BackgroundColor3 = color32
        parent.BackgroundTransparency = 1
        parent.Parent = combatHud

        local uiGradient = Instance.new("UIGradient")
        uiGradient.Rotation = v314[5]
        uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
        uiGradient.Parent = parent
        table.insert(instances2, parent)
    end
end

function v5.Hurt(a317: number, a318)
    --[[
      name: Hurt
      line: 699
      upvalues:
        instances2 (copy, index: 1)
        tweenService (copy, index: 2)
    ]]
    local clampedValue = math.clamp(a317, 0.15, 1)

    for _, instance in instances2 do
        local backgroundColor3 = a318 or Color3.fromRGB(200, 20, 20)
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 1 - (clampedValue * 0.6)
        local propertyTable = {BackgroundTransparency = 1}
        tweenService:Create(instance, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v5.Flash(backgroundColor3: Color3, a325: number, a326)
    --[[
      name: Flash
      line: 709
      upvalues:
        instances2 (copy, index: 1)
        tweenService (copy, index: 2)
    ]]
    for _, instance in instances2 do
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 1 - (math.clamp(a325, 0, 1) * 0.6)
        local propertyTable = {BackgroundTransparency = 1}
        tweenService:Create(instance, TweenInfo.new((a326 or 0.14), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v5.DamageFrom(source, a331, a332, life)
    --[[
      name: DamageFrom
      line: 721
      upvalues:
        frame (copy, index: 1)
        parent (ref,  index: 2)
        color32 (copy, index: 3)
        color (copy, index: 4)
        v306 (copy, index: 5)
    ]]
    local frame2 = frame(parent, "DamageDir", UDim2.fromOffset(0, 0))
    frame2.BackgroundTransparency = 1
    local v335 = {}
    local v336 = a331 and 22 or 18
    local v337 = a331 and 7 or 5

    for offset = -1, 1 do
        local name = "S" .. offset
        local udim2 = UDim2.fromOffset(v336, v337)
        local v341 = a332 or color32
        local parent2 = frame(frame2, name, udim2, nil, v341)
        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(1, 0)
        uiCorner.Parent = parent2
        local color3 = if a332 then Color3.fromRGB(60, 40, 10) else Color3.fromRGB(80, 0, 8)
        local stroke = Instance.new("UIStroke")
        stroke.Name = "Stroke"
        stroke.Thickness = 1.2
        local color2 = color3 or color
        stroke.Color = color2
        stroke.Transparency = 0.35
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Parent = parent2
        parent2:SetAttribute("Offset", offset)
        table.insert(v335, parent2)
    end

    table.insert(v306, {frame = frame2, source = source, t0 = os.clock(), life = life})

    if 6 < #v306 then
        local removedValue = table.remove(v306, 1)
        removedValue.frame:Destroy()
    end
end

local function updateIndicators()
    --[[
      name: updateIndicators
      line: 741
      upvalues:
        v306 (copy, index: 1)
    ]]
    if #v306 == 0 then
        return
    end

    local camera = workspace.CurrentCamera
    local timestamp = os.clock()
    local cFrame = camera.CFrame
    local vector3 = Vector3.new(cFrame.LookVector.X, 0, cFrame.LookVector.Z)
    local vector32 = Vector3.new(cFrame.RightVector.X, 0, cFrame.RightVector.Z)
    local readIndex = 1

    while readIndex <= #v306 do
        local v355 = v306[readIndex]
        local v356 = timestamp - v355.t0
        local life = v355.life or 0.6

        if life < v356 then
            v355.frame:Destroy()
            table.remove(v306, readIndex)
        else
            local v358 = v355.source - cFrame.Position
            local vector33 = Vector3.new(v358.X, 0, v358.Z)
            local v360 = 0

            if 0.1 < vector33.Magnitude and 0.01 < vector3.Magnitude then
                v360 = math.atan2(vector33.Unit:Dot(vector32.Unit), (vector33.Unit:Dot(vector3.Unit)))
            end

            local backgroundTransparency = math.clamp((v356 - (life - 0.45)) / 0.45, 0, 1)

            for _, child in v355.frame:GetChildren() do
                if child:IsA("Frame") then
                    local v364 = v360 + 0.1308996938995747 * (child:GetAttribute("Offset") or 0)
                    child.Position = UDim2.new(0.5, math.sin(v364) * 140, 0.5, -math.cos(v364) * 140)
                    child.Rotation = math.deg(v364)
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
local timestamp3 = 0
local v370 = 0
local parent4 = nil
local textLabel2 = nil
local textLabel3 = nil
local textLabel4 = nil

local function buildBars()
    --[[
      name: buildBars
      line: 794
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
    local parent3 = frame5
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 2
    stroke.Color = color
    stroke.Transparency = 0.2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent3
    frame6 = frame(frame5, "Fill", UDim2.fromScale(0, 1), UDim2.fromScale(0, 0.5), Color3.fromRGB(120, 220, 110))
    frame6.AnchorPoint = Vector2.new(0, 0.5)
    local parent5 = frame6
    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(0.5, 0)
    uiCorner2.Parent = parent5
    textLabel = label(frame5, "Text", "", 18, UDim2.new(0.5, 0, 0, -16))
    frame5.Visible = false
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

function v5.StartChannel(text: string, a387, a388)
    --[[
      name: StartChannel
      line: 829
      upvalues:
        timestamp3 (ref, index: 1)
        v370 (ref, index: 2)
        textLabel (ref, index: 3)
        frame6 (ref, index: 4)
        frame5 (ref, index: 5)
    ]]
    timestamp3 = os.clock()
    v370 = timestamp3 + a387
    textLabel.Text = text
    local frame = frame6
    local backgroundColor3 = a388 or Color3.fromRGB(120, 220, 110)
    frame.BackgroundColor3 = backgroundColor3
    frame6.Size = UDim2.fromScale(0, 1)
    frame5.Visible = true
end

function v5.StopChannel()
    --[[
      name: StopChannel
      line: 838
      upvalues:
        frame5 (ref, index: 1)
        v370 (ref, index: 2)
    ]]
    frame5.Visible = false
    v370 = 0
end

function v5.Toast(text: string, a392, a393)
    --[[
      name: Toast
      line: 843
      upvalues:
        parent4 (ref,  index: 1)
        crit (copy, index: 2)
        tweenService (copy, index: 3)
    ]]
    parent4.Text = text
    parent4.TextColor3 = a392 or crit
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
    local v397 = os.clock()
    parent4:SetAttribute("T", v397)

    task.delay(
        (a393 or 1.1),
        function()
            --[[
              line: 857
              upvalues:
                parent4 (ref,  index: 1)
                v397 (copy, index: 2)
                tweenService (copy, index: 3)
                uiStroke (copy, index: 4)
            ]]
            if parent4:GetAttribute("T") ~= v397 then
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

function v5.KillBanner(text: string, a401)
    --[[
      name: KillBanner
      line: 870
      upvalues:
        textLabel3 (ref,  index: 1)
        textLabel4 (ref,  index: 2)
        tweenService (copy, index: 3)
    ]]
    textLabel3.Text = text
    textLabel4.Text = a401 or ""
    local v402 = os.clock()

    for _, parent in {textLabel3, textLabel4} do
        parent.TextTransparency = parent == textLabel4 and not a401 and 1 or 0

        if const uiStroke = parent:FindFirstChildOfClass("UIStroke") then
            uiStroke.Transparency = parent == textLabel4 and not a401 and 1 or 0.1
        end

        local uiScale = parent:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")
        uiScale.Parent = parent
        uiScale.Scale = 1.7
        local propertyTable = {Scale = 1}
        tweenService:Create(uiScale, TweenInfo.new(0.26, Enum.EasingStyle.Back), propertyTable):Play()
        parent:SetAttribute("T", v402)
    end

    task.delay(
        1.7,
        function()
            --[[
              line: 886
              upvalues:
                textLabel3 (ref,  index: 1)
                textLabel4 (ref,  index: 2)
                v402 (copy, index: 3)
                tweenService (copy, index: 4)
            ]]
            for _, instance in {textLabel3, textLabel4} do
                if instance:GetAttribute("T") == v402 then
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

local function resetTrueAim()
    --[[
      name: resetTrueAim
      line: 902
      upvalues:
        v31 (copy, index: 1)
        v20 (ref,  index: 2)
        v36 (ref,  index: 3)
        v37 (ref,  index: 4)
        alpha (ref,  index: 5)
        v26 (ref,  index: 6)
        color33 (copy, index: 7)
        v10 (ref,  index: 8)
        v32 (copy, index: 9)
        v34 (ref,  index: 10)
    ]]
    local v414 = v31[v20]

    if v414 and (v36 ~= 0 or v37 ~= 0 or alpha ~= 0) then
        v414.Position = UDim2.fromScale(0.5, 0.5)
        v414.BackgroundColor3 = if v26 then color33 else v10
        v414.Size = UDim2.fromOffset(v32[v20], v32[v20])
    end

    v36 = 0
    v37 = 0
    alpha = 0
    v34 = nil
end

function v5.SetStyle(style)
    --[[
      name: SetStyle
      line: 913
      upvalues:
        v19 (copy, index: 1)
        resetTrueAim (copy, index: 2)
        v20 (ref,  index: 3)
        v11 (ref,  index: 4)
        clampedValue (ref,  index: 5)
        v23 (ref,  index: 6)
        v25 (ref,  index: 7)
        v24 (ref,  index: 8)
    ]]
    if not v19[style] then
        style = "Dot"
    end

    resetTrueAim()
    v20 = style

    for v416, frame in v19 do
        frame.Visible = v11 and v416 == style
    end

    clampedValue = 0
    v23 = 0
    v25 = false
    v24 = 0
end

function v5.GetStyle()
    --[[
      name: GetStyle
      line: 928
      upvalues:
        v20 (ref, index: 1)
    ]]
    return v20
end

function v5.SetCharge(charge: number)
    --[[
      name: SetCharge
      line: 932
      upvalues:
        clampedValue (ref, index: 1)
    ]]
    clampedValue = math.clamp(charge, 0, 1)
end

function v5.Kick(a419)
    --[[
      name: Kick
      line: 936
      upvalues:
        v23 (ref, index: 1)
    ]]
    v23 = math.min(v23 + a419, 30)
end

function v5.SetSpread(spread: number)
    --[[
      name: SetSpread
      line: 941
      upvalues:
        v24 (ref, index: 1)
    ]]
    v24 = math.max(0, spread)
end

function v5.SetPips(a421, a422, a423)
    --[[
      name: SetPips
      line: 946
      upvalues:
        parent2 (ref,  index: 1)
        v95 (copy, index: 2)
        color (copy, index: 3)
        color3 (copy, index: 4)
    ]]
    local endIndex = a422 or 0
    local frame = parent2
    frame.Visible = 0 < endIndex

    for layoutOrder = #v95 + 1, endIndex do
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
        v95[layoutOrder] = parent
    end

    for v429, frame2 in v95 do
        local backgroundColor3
        frame2.Visible = v429 <= endIndex
        local v432 = v429 <= a421

        if v432 then
            backgroundColor3 = a423 or color3
        else
            backgroundColor3 = color
        end

        frame2.BackgroundColor3 = backgroundColor3
        frame2.BackgroundTransparency = v432 and 0 or 0.55
    end
end

local v433 = {ARROWS = "ARROW", BULLETS = "BULLET"}

function v5.SetAmmoCount(a434: number, a435)
    --[[
      name: SetAmmoCount
      line: 971
      upvalues:
        textLabel2 (ref,  index: 1)
        v433 (copy, index: 2)
        color32 (copy, index: 3)
        crit (copy, index: 4)
        color3 (copy, index: 5)
    ]]
    local textColor3

    if not textLabel2 then
        return
    end

    if a434 == nil then
        textLabel2.Visible = false
        return
    end

    textLabel2.Visible = true
    local v437 = math.max(0, (math.floor(a434)))
    local v438 = a435 or ""

    if v437 == 1 then
        v438 = v433[v438] or v438
    end

    textLabel2.Text = `{v437} {v438}`
    local textLabel = textLabel2

    if not (a434 <= 0) then
        textColor3 = if a434 <= 3 then crit else color3
    else
        textColor3 = color32
    end

    textLabel.TextColor3 = textColor3
end

function v5.SetArc(a440, a441, a442)
    --[[
      name: SetArc
      line: 990
      upvalues:
        v27 (ref,  index: 1)
        v28 (ref,  index: 2)
        v29 (ref,  index: 3)
        color3 (copy, index: 4)
        v93 (copy, index: 5)
    ]]
    if a440 and 0 < a440 then
        v27 = os.clock() - (a442 or 0)
        v28 = v27 + a440
        v29 = a441 or color3

        return
    end

    v28 = 0

    for _, frame in v93 do
        frame.Visible = false
    end
end

function v5.SetBlocking(blocking)
    --[[
      name: SetBlocking
      line: 1003
      upvalues:
        v25 (ref,  index: 1)
        v19 (copy, index: 2)
        tweenService (copy, index: 3)
    ]]
    v25 = blocking
    local shield = v19.Melee and v19.Melee:FindFirstChild("Shield")
    local pulse = shield and shield:FindFirstChild("Pulse")

    if pulse and blocking then
        pulse.Scale = 0.6
        local propertyTable = {Scale = 1}
        tweenService:Create(pulse, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v5.SetGuard(a449: number, a450)
    --[[
      name: SetGuard
      line: 1014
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
    frame.Visible = a449 ~= nil

    if a449 == nil then
        return
    end

    frame3.Size = UDim2.fromScale(math.clamp(a449, 0, 1), 1)
    local frame4 = frame3

    if a450 then
        backgroundColor32 = color32
    else
        backgroundColor32 = if a449 <= 0.3 then crit else backgroundColor3
    end

    frame4.BackgroundColor3 = backgroundColor32
    frame3.BackgroundTransparency = a450 and 0.35 or 0
end

function v5.BlockPulse()
    --[[
      name: BlockPulse
      line: 1028
      upvalues:
        v19 (copy, index: 1)
        tweenService (copy, index: 2)
        color3 (copy, index: 3)
        backgroundColor3 (copy, index: 4)
    ]]
    local shield = v19.Melee and v19.Melee:FindFirstChild("Shield")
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

function v5.SetTrueAim(trueAim)
    --[[
      name: SetTrueAim
      line: 1049
      upvalues:
        v34 (ref, index: 1)
        timestamp (ref, index: 2)
    ]]
    v34 = trueAim
    timestamp = os.clock()
end

function v5.SetFrozen(frozen)
    --[[
      name: SetFrozen
      line: 1055
      upvalues:
        v26 (ref,  index: 1)
        parent (ref,  index: 2)
        color33 (copy, index: 3)
        v10 (ref,  index: 4)
    ]]
    if v26 == frozen then
        return
    end

    v26 = frozen

    for _, descendant in parent:GetDescendants() do
        if descendant:IsA("Frame") then
            if descendant.Name ~= "Dot" then
                continue
            end

            descendant.BackgroundColor3 = if v26 then color33 else v10
        end
    end
end

local function spreadPx(a465: number)
    --[[
      name: spreadPx
      line: 1067
      upvalues:
        scale (ref, index: 1)
    ]]
    local camera = workspace.CurrentCamera
    local fieldOfView = camera.FieldOfView
    local v468 = camera.ViewportSize.Y / 2

    return (math.tan((math.rad(a465))) / math.tan((math.rad(fieldOfView / 2)))) * v468 / scale
end

local function strokeOf(a470)
    --[[
      name: strokeOf
      line: 1074
    ]]
    return (a470:FindFirstChild("Stroke"))
end

local function updateTrueAim(deltaTime: number, timestamp2: number)
    --[[
      name: updateTrueAim
      line: 1078
      upvalues:
        v33 (ref,  index: 1)
        v11 (ref,  index: 2)
        timestamp (ref,  index: 3)
        v34 (ref,  index: 4)
        v36 (ref,  index: 5)
        v37 (ref,  index: 6)
        alpha (ref,  index: 7)
        scale (ref,  index: 8)
        v31 (copy, index: 9)
        v20 (ref,  index: 10)
        v26 (ref,  index: 11)
        color33 (copy, index: 12)
        v10 (ref,  index: 13)
        targetValue (copy, index: 14)
        v32 (copy, index: 15)
    ]]
    local v474
    local v475 = if v33 and v11 and timestamp2 - timestamp < 0.25 then v34 else nil

    if not v475 and v36 == 0 and v37 == 0 and alpha == 0 then
        return
    end

    local v476 = 0
    local v477 = 0

    if v475 then
        local camera = workspace.CurrentCamera
        local v479 = camera:WorldToViewportPoint(v475)

        if not (0 < v479.Z) then
            v475 = nil
        else
            local viewportSize = camera.ViewportSize
            v476 = (v479.X - (viewportSize.X / 2)) / scale
            v477 = (v479.Y - (viewportSize.Y / 2)) / scale
            local v481 = math.min(viewportSize.X, viewportSize.Y) * 0.4 / scale
            local v482 = math.sqrt((v476 * v476) + (v477 * v477))

            if v481 < v482 then
                v476 = v476 * v481 / v482
                v477 = v477 * v481 / v482
            end
        end
    end

    local v483 = 1 - math.exp(-deltaTime * 28)
    v36 += ((v476 - v36) * v483)
    v37 += ((v477 - v37) * v483)
    local v484 = alpha

    if v475 then
        v474 = 1
    else
        v474 = 0
    end

    alpha = v484 + ((v474 - alpha) * (1 - math.exp(-deltaTime * 16)))

    if not v475 and math.abs(v36) < 0.25 and math.abs(v37) < 0.25 and alpha < 0.02 then
        v36 = 0
        v37 = 0
        alpha = 0
    end

    if const v485 = v31[v20] then
        local v486
        v485.Position = UDim2.new(0.5, v36, 0.5, v37)
        local v487 = if v26 then color33 else v10

        if not (0 < alpha) then
            v486, v486 = v487, v32
        else
            v486 = v487:Lerp(targetValue, alpha)
            v486 = v32
        end

        v485.BackgroundColor3 = v486
        local v488 = v486[v20] + alpha * 5
        v485.Size = UDim2.fromOffset(v488, v488)
    end
end

local function update(deltaTime: number)
    --[[
      name: update
      line: 1116
      upvalues:
        updateTrueAim (copy, index: 1)
        v23 (ref,  index: 2)
        v19 (copy, index: 3)
        v20 (ref,  index: 4)
        clampedValue (ref,  index: 5)
        crit (copy, index: 6)
        v10 (ref,  index: 7)
        v24 (ref,  index: 8)
        scale (ref,  index: 9)
        v25 (ref,  index: 10)
        v28 (ref,  index: 11)
        v27 (ref,  index: 12)
        v93 (copy, index: 13)
        v29 (ref,  index: 14)
        color (copy, index: 15)
        v5 (copy, index: 16)
        v370 (ref,  index: 17)
        timestamp3 (ref,  index: 18)
        frame6 (ref,  index: 19)
        updateIndicators (copy, index: 20)
        updateNumbers (copy, index: 21)
    ]]
    local timestamp = os.clock()
    updateTrueAim(deltaTime, timestamp)
    v23 = math.max(0, v23 - (deltaTime * 80))
    local frame = v19[v20]

    if v20 == "Bow" or v20 == "Throw" then
        local v493
        local ring = frame:FindFirstChild("Ring")
        local v495 = v20 ~= "Bow" and 44 or 66
        local v496 = v495 - (v495 - 12) * (clampedValue ^ 0.8)
        ring.Size = UDim2.fromOffset(v496, v496)
        local stroke = ring:FindFirstChild("Stroke")

        if not (0.999 <= clampedValue) then
            v493 = v10
        else
            v493 = crit
        end

        stroke.Color = v493
        stroke.Thickness = not (0.999 <= clampedValue) and 2.2 or math.sin(timestamp * 20) * 0.6 + 2.8
        stroke.Transparency = not (0 < clampedValue) and 0.35 or 0

        if v20 == "Bow" then
            for v498, v499 in {-1, 1} do
                local child = frame:FindFirstChild("Side" .. v498)
                child.Position = UDim2.new(0.5, v499 * ((v496 / 2) + 8), 0.5, 0)
                child.BackgroundColor3 = stroke.Color
            end
        end
    elseif v20 == "Gun" then
        local v501 = v24
        local camera = workspace.CurrentCamera
        local fieldOfView = camera.FieldOfView
        local v504 = camera.ViewportSize.Y / 2
        local v505 = ((math.tan((math.rad(v501))) / math.tan((math.rad(fieldOfView / 2)))) * v504 / scale) + 5 + v23
        local up = frame:FindFirstChild("Up")
        local down = frame:FindFirstChild("Down")
        local left = frame:FindFirstChild("Left")
        local right = frame:FindFirstChild("Right")
        up.Position = UDim2.new(0.5, 0, 0.5, -v505 - 5)
        down.Position = UDim2.new(0.5, 0, 0.5, v505 + 5)
        left.Position = UDim2.new(0.5, -v505 - 5, 0.5, 0)
        right.Position = UDim2.new(0.5, v505 + 5, 0.5, 0)
    elseif v20 == "Spread" then
        local ring = frame:FindFirstChild("Ring")
        local v511 = v24
        local camera = workspace.CurrentCamera
        local fieldOfView = camera.FieldOfView
        local v514 = camera.ViewportSize.Y / 2
        local v515 = math.max(10, ((math.tan((math.rad(v511))) / math.tan((math.rad(fieldOfView / 2)))) * v514) / scale) + v23 * 0.6
        ring.Size = UDim2.fromOffset(v515 * 2, v515 * 2)

        for index = 0, 3 do
            local v517 = math.rad(index * 90)
            frame:FindFirstChild("Notch" .. index).Position = UDim2.new(0.5, math.sin(v517) * v515, 0.5, -math.cos(v517) * v515)
        end
    elseif v20 == "Melee" then
        local ring = frame:FindFirstChild("Ring")
        local stroke = ring:FindFirstChild("Stroke")

        if not (0 < clampedValue) then
            stroke.Color = v10
            stroke.Transparency = 0.45
            stroke.Thickness = 1.6
            ring.Size = UDim2.fromOffset(24, 24)
        else
            local v520 = 46 - clampedValue * 26
            ring.Size = UDim2.fromOffset(v520, v520)
            stroke.Color = if 0.999 <= clampedValue then crit else v10
            stroke.Transparency = 0
            stroke.Thickness = not (0.999 <= clampedValue) and 2.2 or math.sin(timestamp * 20) * 0.6 + 2.8
        end

        local shield = frame:FindFirstChild("Shield")
        shield.Visible = v25 and clampedValue <= 0
        ring.Visible = not shield.Visible
    end

    if 0 < v28 then
        local clampedValue2 = math.clamp((timestamp - v27) / math.max(0.01, v28 - v27), 0, 1)
        local flooredValue = math.floor((clampedValue2 * 24) + 0.5)

        for v524, frame2 in v93 do
            frame2.Visible = true
            frame2.BackgroundColor3 = if v524 <= flooredValue then v29 else color
            frame2.BackgroundTransparency = not (v524 <= flooredValue) and 0.6 or 0.05
        end

        if 1 <= clampedValue2 then
            v5.SetArc(nil)
        end
    end

    if 0 < v370 then
        local clampedValue3 = math.clamp((timestamp - timestamp3) / math.max(0.01, v370 - timestamp3), 0, 1)
        frame6.Size = UDim2.fromScale(clampedValue3, 1)
    end

    updateIndicators()
    updateNumbers()
end

function v5.Init()
    --[[
      name: Init
      line: 1195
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
        v11 (ref,  index: 12)
        v10 (ref,  index: 13)
        HudColors (copy, index: 14)
        v19 (copy, index: 15)
        v20 (ref,  index: 16)
        v26 (ref,  index: 17)
        color33 (copy, index: 18)
        v33 (ref,  index: 19)
        resetTrueAim (copy, index: 20)
        runService (copy, index: 21)
        update (copy, index: 22)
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
          line: 1215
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
          line: 1235
          upvalues:
            v11 (ref,  index: 1)
            localPlayer (copy, index: 2)
            v10 (ref,  index: 3)
            HudColors (copy, index: 4)
            v19 (copy, index: 5)
            v20 (ref,  index: 6)
            v26 (ref,  index: 7)
            color33 (copy, index: 8)
        ]]
        v11 = localPlayer:GetAttribute("CrosshairOff") ~= true
        v10 = HudColors.Pick(HudColors.CROSSHAIR, localPlayer:GetAttribute("CrosshairColor")).color

        for v534, frame in v19 do
            frame.Visible = v11 and v534 == v20

            for _, descendant in frame:GetDescendants() do
                local v538
                local v539, v540, v541, v542 = false, false, false, false

                if descendant:IsA("Frame") then
                    if descendant.Name == "Dot" then
                        v540 = true
                    elseif descendant.Name:match("^Side") then
                        v540 = true
                    elseif descendant.Name:match("^Notch") then
                        v540 = true
                    elseif descendant.Name == "Up" then
                        v540 = true
                    elseif descendant.Name == "Down" then
                        v540 = true
                    elseif descendant.Name == "Left" then
                        v540 = true
                    elseif descendant.Name ~= "Right" then
                        v539 = true
                    else
                        v540 = true
                    end
                else
                    v539 = true
                end

                if v539
                    and descendant:IsA("UIStroke")
                    and descendant.Name == "Stroke"
                    and descendant.Parent
                    and descendant.Parent.Name ~= "Rim"
                then
                    descendant.Color = v10
                end

                if v540 then
                    if descendant.Name ~= "Dot" then
                        v541 = true
                    elseif v26 then
                        v538 = color33
                        v542 = true
                    else
                        v541 = true
                    end
                end

                if v541 then
                    v538 = v10
                    v542 = true
                end

                if v542 then
                    descendant.BackgroundColor3 = v538
                end
            end
        end
    end

    applyCross()
    localPlayer:GetAttributeChangedSignal("CrosshairOff"):Connect(applyCross)
    localPlayer:GetAttributeChangedSignal("CrosshairColor"):Connect(applyCross)

    local function applyTrueAim()
        --[[
          name: applyTrueAim
          line: 1252
          upvalues:
            v33 (ref,  index: 1)
            localPlayer (copy, index: 2)
            resetTrueAim (copy, index: 3)
        ]]
        v33 = localPlayer:GetAttribute("TrueAimOff") ~= true

        if not v33 then
            resetTrueAim()
        end
    end

    v33 = localPlayer:GetAttribute("TrueAimOff") ~= true

    if not v33 then
        resetTrueAim()
    end

    localPlayer:GetAttributeChangedSignal("TrueAimOff"):Connect(applyTrueAim)
    runService.RenderStepped:Connect(update)
end

function v5.ScreenScale()
    --[[
      name: ScreenScale
      line: 1263
      upvalues:
        scale (ref, index: 1)
    ]]
    return scale
end

function v5.SetVisible(visible: boolean)
    --[[
      name: SetVisible
      line: 1267
      upvalues:
        combatHud (ref, index: 1)
    ]]
    if combatHud then
        combatHud.Enabled = visible
    end
end

return v5