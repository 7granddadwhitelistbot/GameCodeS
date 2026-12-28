game:GetService("GuiService")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local HudColors = require(shared:WaitForChild("HudColors"))
local Crosshair = require(shared:WaitForChild("Crosshair"))
local v7 = {}
local localPlayer = players.LocalPlayer
local fontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.ExtraBold)
local fontFace2 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Heavy)
local color3 = Color3.fromRGB(250, 248, 242)
local v12 = color3
local v13 = true
local v14 = false
local startValue = Color3.fromRGB(255, 208, 60)
local targetValue = Color3.fromRGB(255, 62, 62)
local backgroundColor3 = Color3.fromRGB(96, 186, 255)
local color = Color3.fromRGB(16, 12, 10)
local color32 = Color3.fromRGB(120, 110, 100)
local combatHud = nil
local parent = nil
local v22 = {}
local v23 = {}
local v24 = {}
local v25 = "Dot"
local scale = 1
local clampedValue = 0
local alpha = 0
local v29 = 0
local v30 = 0
local v31 = false
local v32 = false
local v33 = 0
local v34 = 0
local v35 = color3
local v36 = true
local v37 = nil
local timestamp = -math.huge
local v39 = 0
local v40 = 0
local v41 = 0

local function stroke(parent: Instance?, thickness: number, a45, a46)
    --[[
      name: stroke
      line: 63
      upvalues:
        color (copy, index: 1)
    ]]
    local color2
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = thickness

    if a45 then
        color2 = a45
    else
        color2 = color
    end

    stroke.Color = color2
    stroke.Transparency = a46 or 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent

    return stroke
end

local function frame(parent, name: string, size: UDim2, udim2: UDim2?, a54)
    --[[
      name: frame
      line: 74
      upvalues:
        color3 (copy, index: 1)
    ]]
    local frame = Instance.new("Frame")
    frame.Name = name
    frame.Size = size
    local position = udim2 or UDim2.fromScale(0.5, 0.5)
    frame.Position = position
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.BackgroundColor3 = a54 or color3
    frame.BorderSizePixel = 0
    frame.Parent = parent

    return frame
end

local function round(parent: Instance?, a59)
    --[[
      name: round
      line: 86
    ]]
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(a59 or 1, 0)
    uiCorner.Parent = parent
end

local function label(parent: Frame?, name: string, text: string, textSize: number, position: UDim2, color32: Color3?)
    --[[
      name: label
      line: 92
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

local v71 = {}
local parent2 = nil
local v73 = {}
local frame2 = nil
local frame3 = nil

local function buildStyles()
    --[[
      name: buildStyles
      line: 127
      upvalues:
        frame (copy, index: 1)
        parent (ref,  index: 2)
        v23 (copy, index: 3)
        Crosshair (copy, index: 4)
        v22 (copy, index: 5)
        backgroundColor3 (copy, index: 6)
        color3 (copy, index: 7)
        v71 (copy, index: 8)
        parent2 (ref,  index: 9)
        frame2 (ref,  index: 10)
        color (copy, index: 11)
        frame3 (ref,  index: 12)
    ]]
    for _, name in {"Melee", "Bow", "Gun", "Spread", "Throw", "Use", "Dot"} do
        local parent3 = frame(parent, name, UDim2.fromOffset(0, 0))
        parent3.BackgroundTransparency = 1
        parent3.Visible = name == "Dot"
        v23[name] = Crosshair.New(parent3)
        local punch = Instance.new("UIScale")
        punch.Name = "Punch"
        punch.Parent = parent3
        v22[name] = parent3
    end

    local parent4 = frame(v22.Melee, "Shield", UDim2.fromOffset(30, 36))
    parent4.BackgroundTransparency = 1
    parent4.Visible = false
    parent4.ZIndex = 5
    local v82 = {{"Top", UDim2.fromOffset(28, 20), UDim2.fromScale(0.5, 0.3)}, {"Point", UDim2.fromOffset(20, 20), UDim2.fromScale(0.5, 0.58)}}

    for _, v84 in v82 do
        local parent5 = frame(parent4, v84[1], v84[2], v84[3], backgroundColor3)
        parent5.BackgroundTransparency = 0.3

        if v84[1] == "Point" then
            parent5.Rotation = 45
        end

        local uiCorner = Instance.new("UICorner")
        local newUDim = UDim.new
        local v88 = v84[1] ~= "Top" and 3 or 5
        uiCorner.CornerRadius = newUDim(0, v88)
        uiCorner.Parent = parent5
    end

    local pulse = Instance.new("UIScale")
    pulse.Name = "Pulse"
    pulse.Parent = parent4

    local parent6 = frame(parent, "Arc", UDim2.fromOffset(0, 0))
    parent6.BackgroundTransparency = 1

    for index = 1, 24 do
        local v92 = ((index - 1) / 24) * math.pi * 2
        local parent7 = frame(parent6, "D" .. index, UDim2.fromOffset(4, 4), UDim2.new(0.5, math.sin(v92) * 30, 0.5, -math.cos(v92) * 30), color3)
        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(1, 0)
        uiCorner.Parent = parent7
        parent7.Visible = false
        v71[index] = parent7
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
    local parent8 = frame2
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0.5, 0)
    uiCorner.Parent = parent8
    local parent9 = frame2
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 1.5
    stroke.Color = color
    stroke.Transparency = 0.25
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent9
    frame3 = frame(frame2, "Fill", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0.5), backgroundColor3)
    frame3.AnchorPoint = Vector2.new(0, 0.5)
    local parent10 = frame3
    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(0.5, 0)
    uiCorner2.Parent = parent10
    frame2.Visible = false
end

local instances = {}
local timestamp2 = 0
local v104 = {Vector2.new(-1, -1), Vector2.new(1, -1), Vector2.new(1, 1), Vector2.new(-1, 1)}

local function buildHitmarker()
    --[[
      name: buildHitmarker
      line: 199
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

local function markerColor(a112)
    --[[
      name: markerColor
      line: 214
      upvalues:
        targetValue (copy, index: 1)
        startValue (copy, index: 2)
        color3 (copy, index: 3)
    ]]
    if a112 == "kill" then
        return targetValue
    end

    if a112 == "crit" then
        return startValue
    end

    return color3
end

local function punch(scale)
    --[[
      name: punch
      line: 218
      upvalues:
        v22 (copy, index: 1)
        v25 (ref,  index: 2)
        tweenService (copy, index: 3)
    ]]
    local v115 = v22[v25]
    v115 = v115 and v115:FindFirstChild("Punch")

    if v115 then
        v115.Scale = scale
        local propertyTable = {Scale = 1}
        tweenService:Create(v115, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v7.Hitmarker(a117)
    --[[
      name: Hitmarker
      line: 228
      upvalues:
        timestamp2 (ref,  index: 1)
        targetValue (copy, index: 2)
        startValue (copy, index: 3)
        color3 (copy, index: 4)
        instances (copy, index: 5)
        v104 (copy, index: 6)
        tweenService (copy, index: 7)
        punch (copy, index: 8)
    ]]
    local backgroundColor3
    timestamp2 = os.clock()

    if a117 ~= "kill" then
        backgroundColor3 = if a117 == "crit" then startValue else color3
    else
        backgroundColor3 = targetValue
    end

    local v119 = a117 == "kill" or a117 == "crit"
    local v120 = a117 ~= "kill" and (a117 ~= "crit" and 11 or 14) or 18
    local v121 = a117 ~= "kill" and (a117 ~= "crit" and 2.8 or 3.4) or 4
    local v122 = a117 ~= "kill" and 6 or 8
    local v123 = a117 ~= "kill" and (v119 and 15 or 12) or 20
    local backgroundTransparency = a117 ~= "predict" and 0 or 0.25

    for v125, instance in instances do
        local vector2 = v104[v125]
        instance.Size = UDim2.fromOffset(v120 * 1.4, v121)
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = backgroundTransparency
        instance.Position = UDim2.new(0.5, vector2.X * v122, 0.5, vector2.Y * v122)
        local stroke = instance:FindFirstChild("Stroke")
        stroke.Transparency = backgroundTransparency + 0.25
        local v129 = TweenInfo.new
        local v130 = a117 ~= "kill" and 0.34 or 0.55
        v129 = v129(v130, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local propertyTable = {BackgroundTransparency = 1, Position = UDim2.new(0.5, vector2.X * v123, 0.5, vector2.Y * v123), Size = UDim2.fromOffset(v120, v121)}
        tweenService:Create(instance, v129, propertyTable):Play()
        tweenService:Create(stroke, v129, {Transparency = 1}):Play()
    end

    local scale = a117 == "kill" and 1.6 or v119 and 1.35 or 1.2
    punch(scale)
end

function v7.UpgradeHitmarker(a133)
    --[[
      name: UpgradeHitmarker
      line: 257
      upvalues:
        timestamp2 (ref,  index: 1)
        v7 (copy, index: 2)
        targetValue (copy, index: 3)
        startValue (copy, index: 4)
        color3 (copy, index: 5)
        instances (copy, index: 6)
        tweenService (copy, index: 7)
    ]]
    if a133 == "kill" or a133 == "crit" or 0.3 < os.clock() - timestamp2 then
        v7.Hitmarker(a133)
        return
    end

    local backgroundColor3

    if a133 ~= "kill" then
        backgroundColor3 = if a133 == "crit" then startValue else color3
    else
        backgroundColor3 = targetValue
    end

    local v135 = math.max(0.12, 0.34 - (os.clock() - timestamp2))
    local tweenInfo = TweenInfo.new(v135, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, instance in instances do
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 0
        local stroke = instance:FindFirstChild("Stroke")
        stroke.Transparency = 0.25
        tweenService:Create(instance, tweenInfo, {BackgroundTransparency = 1}):Play()
        tweenService:Create(stroke, tweenInfo, {Transparency = 1}):Play()
    end
end

local v140 = {}
local v141 = {}
local parent3 = nil
local v143 = {crit = startValue, kill = targetValue, dot = Color3.fromRGB(255, 150, 60), health = color3, blocked = Color3.fromRGB(150, 200, 255), armor = Color3.fromRGB(170, 190, 215)}
local v144 = {crit = 56, kill = 62, dot = 26, health = 42, blocked = 34, armor = 38}

local function popNumber(a146)
    --[[
      name: popNumber
      line: 320
      upvalues:
        scale (ref,  index: 1)
        tweenService (copy, index: 2)
    ]]
    local v147 = a146.big and 1.7 or 1.5
    local scale2 = v147 * scale
    a146.scale.Scale = scale * 0.3
    local propertyTable = {Scale = scale2}
    tweenService:Create(a146.scale, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()

    task.delay(
        0.12,
        function()
            --[[
              line: 324
              upvalues:
                a146 (copy, index: 1)
                tweenService (copy, index: 2)
                scale (ref,  index: 3)
            ]]
            if a146.label.Parent then
                tweenService:Create(a146.scale, TweenInfo.new(0.14, Enum.EasingStyle.Quad), {Scale = scale}):Play()
            end
        end
    )
end

local function tagLabel(parent, text: string, textColor3)
    --[[
      name: tagLabel
      line: 331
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
      line: 351
      upvalues:
        v143 (copy, index: 1)
        color3 (copy, index: 2)
        v144 (copy, index: 3)
        color (copy, index: 4)
    ]]
    if kind2.kind == kind or kind2.kind == "kill" then
        return
    end

    kind2.kind = kind
    kind2.big = kind == "crit" or kind == "kill"
    kind2.label.TextColor3 = v143[kind] or color3
    kind2.label.TextSize = v144[kind] or 42
    kind2.stroke.Color = if kind == "kill" then Color3.fromRGB(60, 6, 6) else color

    if kind2.tag then
        kind2.tag.TextColor3 = kind2.label.TextColor3
    end
end

local function display(a160)
    --[[
      name: display
      line: 367
    ]]
    local predN = a160.predN

    if a160.confN < predN then
        return (math.max(a160.confAmount, a160.predAmount))
    end

    return a160.confAmount
end

local function refresh(a163, a164)
    --[[
      name: refresh
      line: 374
      upvalues:
        popNumber (copy, index: 1)
    ]]
    local predN = a163.predN
    local v166 = if a163.confN < predN then math.max(a163.confAmount, a163.predAmount) else a163.confAmount
    local v167 = math.floor(v166 + 0.5) ~= math.floor(a163.amount + 0.5)
    a163.amount = v166
    a163.label.Text = tostring((math.floor(v166 + 0.5)))

    if a164 or v167 then
        popNumber(a163)
    end
end

local function newNumber(world, kind, key, a172: number)
    --[[
      name: newNumber
      line: 384
      upvalues:
        v141 (copy, index: 1)
        fontFace2 (copy, index: 2)
        v144 (copy, index: 3)
        v143 (copy, index: 4)
        color3 (copy, index: 5)
        parent3 (ref,  index: 6)
        color (copy, index: 7)
        v140 (copy, index: 8)
    ]]
    local color2
    local timestamp = os.clock()
    local parent = table.remove(v141)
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
    label.TextSize = v144[kind] or 42
    local textColor3 = v143[kind] or color3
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
    local v180 = {tag = nil, amount = 0, predAmount = 0, predN = 0, confAmount = 0, confN = 0, predUntil = 0, label = label, stroke = uiStroke, world = world, t0 = timestamp, lastHit = timestamp, offset = Vector2.new((math.random() - 0.5) * 18, a172 * -32), key = key, kind = kind, scale = label:FindFirstChildOfClass("UIScale"), big = (kind == "crit")
        or (kind == "kill")}
    table.insert(v140, v180)

    return v180
end

local function stacked(key, timestamp: number)
    --[[
      name: stacked
      line: 435
      upvalues:
        v140 (copy, index: 1)
    ]]
    local count = 0

    if key ~= nil then
        for _, v186 in v140 do
            if v186.key == key and timestamp - v186.t0 < 0.5 then
                count += 1
            end
        end
    end

    return count
end

function v7.PredictNumber(world, predAmount, a189, key)
    --[[
      name: PredictNumber
      line: 450
      upvalues:
        parent3 (ref,  index: 1)
        v140 (copy, index: 2)
        setKind (copy, index: 3)
        popNumber (copy, index: 4)
        newNumber (copy, index: 5)
        stacked (copy, index: 6)
    ]]
    if predAmount < 0.5 or not parent3 or key == nil then
        return
    end

    local timestamp = os.clock()

    for _, kind in v140 do
        if kind.key == key and timestamp - kind.lastHit < 0.45 and kind.kind ~= "dot" then
            kind.predAmount += predAmount
            kind.predN += 1
            kind.lastHit = timestamp
            kind.predUntil = timestamp + 0.7
            kind.t0 = math.max(kind.t0, timestamp - 0.25)

            if a189 then
                setKind(kind, "crit")
            end

            local predN = kind.predN
            local v195 = if kind.confN < predN then math.max(kind.confAmount, kind.predAmount) else kind.confAmount
            local _ = math.floor(v195 + 0.5) ~= math.floor(kind.amount + 0.5)
            kind.amount = v195
            kind.label.Text = tostring((math.floor(v195 + 0.5)))
            popNumber(kind)

            return
        end
    end

    local kind = a189 and "crit" or "health"
    local v198 = newNumber(world, kind, key, (stacked(key, timestamp)))
    v198.predAmount = predAmount
    v198.predN = 1
    v198.predUntil = timestamp + 0.7
    local predN = v198.predN
    local v200 = if v198.confN < predN then math.max(v198.confAmount, v198.predAmount) else v198.confAmount
    local _ = math.floor(v200 + 0.5) ~= math.floor(v198.amount + 0.5)
    v198.amount = v200
    v198.label.Text = tostring((math.floor(v200 + 0.5)))
    popNumber(v198)
end

function v7.DamageNumber(world, confAmount, kind2, key, text: string)
    --[[
      name: DamageNumber
      line: 477
      upvalues:
        parent3 (ref,  index: 1)
        v140 (copy, index: 2)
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
        for _, kind3 in v140 do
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

                local v212 = false
                local v213

                if text and not kind3.tag then
                    kind3.tag = tagLabel(kind3.label, text, kind3.label.TextColor3)
                end

                local v214 = kind3.kind ~= kind
                local predN2 = kind3.predN

                if not (kind3.confN < predN2) then
                    v213 = kind3.confAmount
                else
                    v213 = math.max(kind3.confAmount, kind3.predAmount)
                end

                local v216 = math.floor(v213 + 0.5) ~= math.floor(kind3.amount + 0.5)
                kind3.amount = v213
                kind3.label.Text = tostring((math.floor(v213 + 0.5)))

                if v214 then
                    v212 = true
                elseif v216 then
                    v212 = true
                end

                if v212 then
                    popNumber(kind3)
                end

                return
            end
        end

        for _, kind in v140 do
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
                local v220 = if kind.confN < predN then math.max(kind.confAmount, kind.predAmount) else kind.confAmount
                local _ = math.floor(v220 + 0.5) ~= math.floor(kind.amount + 0.5)
                kind.amount = v220
                kind.label.Text = tostring((math.floor(v220 + 0.5)))
                popNumber(kind)

                return
            end
        end
    end

    local v222 = newNumber(world, kind2, key, (stacked(key, timestamp)))
    v222.confAmount = confAmount
    v222.confN = 1

    if text then
        v222.tag = tagLabel(v222.label, text, v222.label.TextColor3)
    end

    local predN = v222.predN
    local v224 = if v222.confN < predN then math.max(v222.confAmount, v222.predAmount) else v222.confAmount
    local _ = math.floor(v224 + 0.5) ~= math.floor(v222.amount + 0.5)
    v222.amount = v224
    v222.label.Text = tostring((math.floor(v224 + 0.5)))
    popNumber(v222)
end

local function updateNumbers()
    --[[
      name: updateNumbers
      line: 531
      upvalues:
        v140 (copy, index: 1)
        popNumber (copy, index: 2)
        v141 (copy, index: 3)
        scale (ref,  index: 4)
    ]]
    if #v140 == 0 then
        return
    end

    local camera = workspace.CurrentCamera
    local timestamp = os.clock()
    local readIndex = 1

    while readIndex <= #v140 do
        local v230 = v140[readIndex]
        local predN = v230.predN

        if v230.confN < predN and v230.predUntil < timestamp then
            v230.predN = v230.confN
            v230.predAmount = v230.confAmount

            if v230.confN == 0 then
                v230.t0 = math.min(v230.t0, timestamp - 0.9999999999999999)
            else
                local predN2 = v230.predN
                local v233 = if v230.confN < predN2 then math.max(v230.confAmount, v230.predAmount) else v230.confAmount
                local v234 = math.floor(v233 + 0.5) ~= math.floor(v230.amount + 0.5)
                v230.amount = v233
                v230.label.Text = tostring((math.floor(v233 + 0.5)))

                if v234 then
                    popNumber(v230)
                end
            end
        end

        local v235 = timestamp - v230.t0

        if not (1.15 <= v235) then
            local v236 = v235 / 1.15
            local y = 3.5 * (1 - ((1 - v236) * (1 - v236)))
            local v238, v239 = camera:WorldToViewportPoint(v230.world + Vector3.new(0, y, 0))
            v230.label.Visible = v239 and (0 < v238.Z)
            v230.label.Position = UDim2.fromOffset(v238.X + (v230.offset.X * scale), v238.Y + (v230.offset.Y * scale))
            local clampedValue = math.clamp((v235 - 0.7499999999999999) / 0.4, 0, 1)
            v230.label.TextTransparency = clampedValue
            v230.stroke.Transparency = clampedValue

            if v230.tag then
                v230.tag.TextTransparency = clampedValue
            end

            readIndex += 1
        else
            if v230.tag then
                v230.tag:Destroy()
            end

            if not (#v141 < 24) then
                v230.label:Destroy()
            else
                v230.label.Visible = false
                v230.label.Parent = nil
                table.insert(v141, v230.label)
            end

            table.remove(v140, readIndex)
        end
    end
end

local v241 = {}
local frame4 = nil
local instances2 = {}

local function buildVignette()
    --[[
      name: buildVignette
      line: 587
      upvalues:
        targetValue (copy, index: 1)
        combatHud (ref,  index: 2)
        instances2 (copy, index: 3)
    ]]
    local v245 = {"Top", UDim2.new(1, 0, 0.24, 0), UDim2.fromScale(0.5, 0), Vector2.new(0.5, 0), 90}
    local v246 = {"Bottom", UDim2.new(1, 0, 0.24, 0), UDim2.fromScale(0.5, 1), Vector2.new(0.5, 1), -90}
    local v247 = {"Left", UDim2.new(0.2, 0, 1, 0), UDim2.fromScale(0, 0.5), Vector2.new(0, 0.5), 0}

    for _, v249 in {v245, v246, v247, {"Right", UDim2.new(0.2, 0, 1, 0), UDim2.fromScale(1, 0.5), Vector2.new(1, 0.5), 180}} do
        local parent = Instance.new("Frame")
        parent.Name = "Vignette" .. v249[1]
        parent.Size = v249[2]
        parent.Position = v249[3]
        parent.AnchorPoint = v249[4]
        parent.BorderSizePixel = 0
        parent.BackgroundColor3 = targetValue
        parent.BackgroundTransparency = 1
        parent.Parent = combatHud

        local uiGradient = Instance.new("UIGradient")
        uiGradient.Rotation = v249[5]
        uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
        uiGradient.Parent = parent
        table.insert(instances2, parent)
    end
end

function v7.Hurt(a252: number, a253)
    --[[
      name: Hurt
      line: 615
      upvalues:
        instances2 (copy, index: 1)
        tweenService (copy, index: 2)
    ]]
    local clampedValue = math.clamp(a252, 0.15, 1)

    for _, instance in instances2 do
        local backgroundColor3 = a253 or Color3.fromRGB(200, 20, 20)
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 1 - (clampedValue * 0.6)
        local propertyTable = {BackgroundTransparency = 1}
        tweenService:Create(instance, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v7.Flash(backgroundColor3: Color3, a260: number, a261)
    --[[
      name: Flash
      line: 625
      upvalues:
        instances2 (copy, index: 1)
        tweenService (copy, index: 2)
    ]]
    for _, instance in instances2 do
        instance.BackgroundColor3 = backgroundColor3
        instance.BackgroundTransparency = 1 - (math.clamp(a260, 0, 1) * 0.6)
        local propertyTable = {BackgroundTransparency = 1}
        tweenService:Create(instance, TweenInfo.new((a261 or 0.14), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v7.DamageFrom(source, a266, a267, life)
    --[[
      name: DamageFrom
      line: 637
      upvalues:
        frame (copy, index: 1)
        parent (ref,  index: 2)
        targetValue (copy, index: 3)
        color (copy, index: 4)
        v241 (copy, index: 5)
    ]]
    local frame2 = frame(parent, "DamageDir", UDim2.fromOffset(0, 0))
    frame2.BackgroundTransparency = 1
    local v270 = {}
    local v271 = a266 and 22 or 18
    local v272 = a266 and 7 or 5

    for offset = -1, 1 do
        local name = "S" .. offset
        local udim2 = UDim2.fromOffset(v271, v272)
        local v276 = a267 or targetValue
        local parent2 = frame(frame2, name, udim2, nil, v276)
        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(1, 0)
        uiCorner.Parent = parent2
        local color3 = if a267 then Color3.fromRGB(60, 40, 10) else Color3.fromRGB(80, 0, 8)
        local stroke = Instance.new("UIStroke")
        stroke.Name = "Stroke"
        stroke.Thickness = 1.2
        local color2 = color3 or color
        stroke.Color = color2
        stroke.Transparency = 0.35
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Parent = parent2
        parent2:SetAttribute("Offset", offset)
        table.insert(v270, parent2)
    end

    table.insert(v241, {frame = frame2, source = source, t0 = os.clock(), life = life})

    if 6 < #v241 then
        local removedValue = table.remove(v241, 1)
        removedValue.frame:Destroy()
    end
end

local function updateIndicators()
    --[[
      name: updateIndicators
      line: 657
      upvalues:
        v241 (copy, index: 1)
    ]]
    if #v241 == 0 then
        return
    end

    local camera = workspace.CurrentCamera
    local timestamp = os.clock()
    local cFrame = camera.CFrame
    local vector3 = Vector3.new(cFrame.LookVector.X, 0, cFrame.LookVector.Z)
    local vector32 = Vector3.new(cFrame.RightVector.X, 0, cFrame.RightVector.Z)
    local readIndex = 1

    while readIndex <= #v241 do
        local v290 = v241[readIndex]
        local v291 = timestamp - v290.t0
        local life = v290.life or 0.6

        if life < v291 then
            v290.frame:Destroy()
            table.remove(v241, readIndex)
        else
            local v293 = v290.source - cFrame.Position
            local vector33 = Vector3.new(v293.X, 0, v293.Z)
            local v295 = 0

            if 0.1 < vector33.Magnitude and 0.01 < vector3.Magnitude then
                v295 = math.atan2(vector33.Unit:Dot(vector32.Unit), (vector33.Unit:Dot(vector3.Unit)))
            end

            local backgroundTransparency = math.clamp((v291 - (life - 0.45)) / 0.45, 0, 1)

            for _, child in v290.frame:GetChildren() do
                if child:IsA("Frame") then
                    local v299 = v295 + 0.1308996938995747 * (child:GetAttribute("Offset") or 0)
                    child.Position = UDim2.new(0.5, math.sin(v299) * 140, 0.5, -math.cos(v299) * 140)
                    child.Rotation = math.deg(v299)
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
local v305 = 0
local parent4 = nil
local textLabel2 = nil
local textLabel3 = nil
local textLabel4 = nil

local function buildBars()
    --[[
      name: buildBars
      line: 710
      upvalues:
        frame5 (ref,  index: 1)
        frame (copy, index: 2)
        parent (ref,  index: 3)
        color (copy, index: 4)
        frame6 (ref,  index: 5)
        textLabel (ref,  index: 6)
        label (copy, index: 7)
        parent4 (ref,  index: 8)
        startValue (copy, index: 9)
        textLabel2 (ref,  index: 10)
        textLabel3 (ref,  index: 11)
        targetValue (copy, index: 12)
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
    parent4 = label(parent, "Toast", "", 22, UDim2.new(0.5, 0, 0.5, -124), startValue)
    textLabel2 = label(parent, "Ammo", "", 18, UDim2.new(0.5, 0, 0.5, 60))
    textLabel2.Visible = false
    parent4.TextTransparency = 1

    if const uiStroke = parent4:FindFirstChildOfClass("UIStroke") then
        uiStroke.Transparency = 1
    end

    textLabel3 = label(parent, "Kill", "", 28, UDim2.new(0.5, 0, 0.5, 100), targetValue)
    textLabel3.FontFace = fontFace2
    textLabel3.TextTransparency = 1
    textLabel4 = label(parent, "KillSub", "", 17, UDim2.new(0.5, 0, 0.5, 122), startValue)
    textLabel4.AutoLocalize = false
    textLabel4.TextTransparency = 1

    for _, textLabel5 in {textLabel3, textLabel4} do
        if const uiStroke2 = textLabel5:FindFirstChildOfClass("UIStroke") then
            uiStroke2.Transparency = 1
        end
    end
end

function v7.StartChannel(text: string, a322, a323)
    --[[
      name: StartChannel
      line: 745
      upvalues:
        timestamp3 (ref, index: 1)
        v305 (ref, index: 2)
        textLabel (ref, index: 3)
        frame6 (ref, index: 4)
        frame5 (ref, index: 5)
    ]]
    timestamp3 = os.clock()
    v305 = timestamp3 + a322
    textLabel.Text = text
    local frame = frame6
    local backgroundColor3 = a323 or Color3.fromRGB(120, 220, 110)
    frame.BackgroundColor3 = backgroundColor3
    frame6.Size = UDim2.fromScale(0, 1)
    frame5.Visible = true
end

function v7.StopChannel()
    --[[
      name: StopChannel
      line: 754
      upvalues:
        frame5 (ref, index: 1)
        v305 (ref, index: 2)
    ]]
    frame5.Visible = false
    v305 = 0
end

function v7.Toast(text: string, a327, a328)
    --[[
      name: Toast
      line: 759
      upvalues:
        parent4 (ref,  index: 1)
        startValue (copy, index: 2)
        tweenService (copy, index: 3)
    ]]
    parent4.Text = text
    parent4.TextColor3 = a327 or startValue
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
    local v332 = os.clock()
    parent4:SetAttribute("T", v332)

    task.delay(
        (a328 or 1.1),
        function()
            --[[
              line: 773
              upvalues:
                parent4 (ref,  index: 1)
                v332 (copy, index: 2)
                tweenService (copy, index: 3)
                uiStroke (copy, index: 4)
            ]]
            if parent4:GetAttribute("T") ~= v332 then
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

function v7.KillBanner(text: string, a336)
    --[[
      name: KillBanner
      line: 786
      upvalues:
        textLabel3 (ref,  index: 1)
        textLabel4 (ref,  index: 2)
        tweenService (copy, index: 3)
    ]]
    textLabel3.Text = text
    textLabel4.Text = a336 or ""
    local v337 = os.clock()

    for _, parent in {textLabel3, textLabel4} do
        parent.TextTransparency = parent == textLabel4 and not a336 and 1 or 0

        if const uiStroke = parent:FindFirstChildOfClass("UIStroke") then
            uiStroke.Transparency = parent == textLabel4 and not a336 and 1 or 0.1
        end

        local uiScale = parent:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")
        uiScale.Parent = parent
        uiScale.Scale = 1.7
        local propertyTable = {Scale = 1}
        tweenService:Create(uiScale, TweenInfo.new(0.26, Enum.EasingStyle.Back), propertyTable):Play()
        parent:SetAttribute("T", v337)
    end

    task.delay(
        1.7,
        function()
            --[[
              line: 802
              upvalues:
                textLabel3 (ref,  index: 1)
                textLabel4 (ref,  index: 2)
                v337 (copy, index: 3)
                tweenService (copy, index: 4)
            ]]
            for _, instance in {textLabel3, textLabel4} do
                if instance:GetAttribute("T") == v337 then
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
      line: 818
      upvalues:
        v39 (ref,  index: 1)
        v40 (ref,  index: 2)
        v41 (ref,  index: 3)
        Crosshair (copy, index: 4)
        v23 (copy, index: 5)
        v25 (ref,  index: 6)
        v32 (ref,  index: 7)
        color32 (copy, index: 8)
        v12 (ref,  index: 9)
        v37 (ref,  index: 10)
    ]]
    if v39 ~= 0 or v40 ~= 0 or v41 ~= 0 then
        local dot = Crosshair.Dot
        local v350 = v23[v25]
        local v351 = if v32 then color32 else v12
        dot(v350, 0, 0, v351, 0)
    end

    v39 = 0
    v40 = 0
    v41 = 0
    v37 = nil
end

function v7.SetStyle(style)
    --[[
      name: SetStyle
      line: 826
      upvalues:
        v22 (copy, index: 1)
        v39 (ref,  index: 2)
        v40 (ref,  index: 3)
        v41 (ref,  index: 4)
        Crosshair (copy, index: 5)
        v23 (copy, index: 6)
        v25 (ref,  index: 7)
        v32 (ref,  index: 8)
        color32 (copy, index: 9)
        v12 (ref,  index: 10)
        v37 (ref,  index: 11)
        v13 (ref,  index: 12)
        clampedValue (ref,  index: 13)
        alpha (ref,  index: 14)
        v29 (ref,  index: 15)
        v31 (ref,  index: 16)
        v30 (ref,  index: 17)
    ]]
    if not v22[style] then
        style = "Dot"
    end

    if v39 ~= 0 or v40 ~= 0 or v41 ~= 0 then
        local dot = Crosshair.Dot
        local v354 = v23[v25]
        local v355 = if v32 then color32 else v12
        dot(v354, 0, 0, v355, 0)
    end

    v39 = 0
    v40 = 0
    v41 = 0
    v37 = nil
    v25 = style

    for v356, v357 in v22 do
        v357.Visible = v13 and v356 == style
    end

    clampedValue = 0
    alpha = 0
    v29 = 0
    v31 = false
    v30 = 0
end

function v7.GetStyle()
    --[[
      name: GetStyle
      line: 841
      upvalues:
        v25 (ref, index: 1)
    ]]
    return v25
end

function v7.SetCharge(a358: number, a359)
    --[[
      name: SetCharge
      line: 845
      upvalues:
        clampedValue (ref, index: 1)
        alpha (ref, index: 2)
    ]]
    clampedValue = math.clamp(a358, 0, 1)
    alpha = math.clamp((a359 or 0), 0, 1)
end

function v7.Kick(a360)
    --[[
      name: Kick
      line: 850
      upvalues:
        v29 (ref, index: 1)
    ]]
    v29 = math.min(v29 + a360, 30)
end

function v7.SetSpread(spread: number)
    --[[
      name: SetSpread
      line: 855
      upvalues:
        v30 (ref, index: 1)
    ]]
    v30 = math.max(0, spread)
end

function v7.SetPips(a362, a363, a364)
    --[[
      name: SetPips
      line: 860
      upvalues:
        parent2 (ref,  index: 1)
        v73 (copy, index: 2)
        color (copy, index: 3)
        color3 (copy, index: 4)
    ]]
    local endIndex = a363 or 0
    local frame = parent2
    frame.Visible = 0 < endIndex

    for layoutOrder = #v73 + 1, endIndex do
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
        v73[layoutOrder] = parent
    end

    for v370, frame2 in v73 do
        local backgroundColor3
        frame2.Visible = v370 <= endIndex
        local v373 = v370 <= a362

        if v373 then
            backgroundColor3 = a364 or color3
        else
            backgroundColor3 = color
        end

        frame2.BackgroundColor3 = backgroundColor3
        frame2.BackgroundTransparency = v373 and 0 or 0.55
    end
end

local v374 = {ARROWS = "ARROW", BULLETS = "BULLET"}

function v7.SetAmmoCount(a375: number, a376)
    --[[
      name: SetAmmoCount
      line: 885
      upvalues:
        textLabel2 (ref,  index: 1)
        v374 (copy, index: 2)
        targetValue (copy, index: 3)
        startValue (copy, index: 4)
        color3 (copy, index: 5)
    ]]
    local textColor3

    if not textLabel2 then
        return
    end

    if a375 == nil then
        textLabel2.Visible = false
        return
    end

    textLabel2.Visible = true
    local v378 = math.max(0, (math.floor(a375)))
    local v379 = a376 or ""

    if v378 == 1 then
        v379 = v374[v379] or v379
    end

    textLabel2.Text = `{v378} {v379}`
    local textLabel = textLabel2

    if not (a375 <= 0) then
        textColor3 = if a375 <= 3 then startValue else color3
    else
        textColor3 = targetValue
    end

    textLabel.TextColor3 = textColor3
end

function v7.SetArc(a381, a382, a383)
    --[[
      name: SetArc
      line: 904
      upvalues:
        v33 (ref,  index: 1)
        v34 (ref,  index: 2)
        v35 (ref,  index: 3)
        color3 (copy, index: 4)
        v71 (copy, index: 5)
    ]]
    if a381 and 0 < a381 then
        v33 = os.clock() - (a383 or 0)
        v34 = v33 + a381
        v35 = a382 or color3

        return
    end

    v34 = 0

    for _, frame in v71 do
        frame.Visible = false
    end
end

function v7.SetBlocking(blocking)
    --[[
      name: SetBlocking
      line: 917
      upvalues:
        v31 (ref,  index: 1)
        v22 (copy, index: 2)
        tweenService (copy, index: 3)
    ]]
    v31 = blocking
    local shield = v22.Melee and v22.Melee:FindFirstChild("Shield")
    local pulse = shield and shield:FindFirstChild("Pulse")

    if pulse and blocking then
        pulse.Scale = 0.6
        local propertyTable = {Scale = 1}
        tweenService:Create(pulse, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
    end
end

function v7.SetGuard(a390: number, a391)
    --[[
      name: SetGuard
      line: 928
      upvalues:
        frame2 (ref,  index: 1)
        frame3 (ref,  index: 2)
        targetValue (copy, index: 3)
        startValue (copy, index: 4)
        backgroundColor3 (copy, index: 5)
    ]]
    local backgroundColor32

    if not frame2 then
        return
    end

    local frame = frame2
    frame.Visible = a390 ~= nil

    if a390 == nil then
        return
    end

    frame3.Size = UDim2.fromScale(math.clamp(a390, 0, 1), 1)
    local frame4 = frame3

    if a391 then
        backgroundColor32 = targetValue
    else
        backgroundColor32 = if a390 <= 0.3 then startValue else backgroundColor3
    end

    frame4.BackgroundColor3 = backgroundColor32
    frame3.BackgroundTransparency = a391 and 0.35 or 0
end

function v7.BlockPulse()
    --[[
      name: BlockPulse
      line: 942
      upvalues:
        v22 (copy, index: 1)
        tweenService (copy, index: 2)
        color3 (copy, index: 3)
        backgroundColor3 (copy, index: 4)
    ]]
    local shield = v22.Melee and v22.Melee:FindFirstChild("Shield")
    if not shield then
        return
    elseif const pulse = shield:FindFirstChild("Pulse") then
        pulse.Scale = 1.45
        local propertyTable = {Scale = 1}
        tweenService:Create(pulse, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
    end

    for _, instance in shield:GetChildren() do
        if instance:IsA("Frame") then
            instance.BackgroundColor3 = color3
            instance.BackgroundTransparency = 0
            local propertyTable = {BackgroundTransparency = 0.3, BackgroundColor3 = backgroundColor3}
            tweenService:Create(instance, TweenInfo.new(0.25), propertyTable):Play()
        end
    end
end

function v7.SetTrueAim(trueAim)
    --[[
      name: SetTrueAim
      line: 963
      upvalues:
        v37 (ref, index: 1)
        timestamp (ref, index: 2)
    ]]
    v37 = trueAim
    timestamp = os.clock()
end

function v7.SetFrozen(frozen)
    --[[
      name: SetFrozen
      line: 969
      upvalues:
        v32 (ref, index: 1)
        v14 (ref, index: 2)
    ]]
    if v32 == frozen then
        return
    end

    v32 = frozen
    v14 = true
end

local function spreadPx(a404: number)
    --[[
      name: spreadPx
      line: 977
      upvalues:
        scale (ref, index: 1)
    ]]
    local camera = workspace.CurrentCamera
    local fieldOfView = camera.FieldOfView
    local v407 = camera.ViewportSize.Y / 2

    return (math.tan((math.rad(a404))) / math.tan((math.rad(fieldOfView / 2)))) * v407 / scale
end

local function updateTrueAim(deltaTime: number, timestamp2: number)
    --[[
      name: updateTrueAim
      line: 984
      upvalues:
        v36 (ref,  index: 1)
        v13 (ref,  index: 2)
        timestamp (ref,  index: 3)
        v37 (ref,  index: 4)
        v39 (ref,  index: 5)
        v40 (ref,  index: 6)
        v41 (ref,  index: 7)
        scale (ref,  index: 8)
        Crosshair (copy, index: 9)
        v23 (copy, index: 10)
        v25 (ref,  index: 11)
        v32 (ref,  index: 12)
        color32 (copy, index: 13)
        v12 (ref,  index: 14)
    ]]
    local v411
    local v412 = if v36 and v13 and timestamp2 - timestamp < 0.25 then v37 else nil

    if not v412 and v39 == 0 and v40 == 0 and v41 == 0 then
        return
    end

    local v413 = 0
    local v414 = 0

    if v412 then
        local camera = workspace.CurrentCamera
        local v416 = camera:WorldToViewportPoint(v412)

        if not (0 < v416.Z) then
            v412 = nil
        else
            local viewportSize = camera.ViewportSize
            v413 = (v416.X - (viewportSize.X / 2)) / scale
            v414 = (v416.Y - (viewportSize.Y / 2)) / scale
            local v418 = math.min(viewportSize.X, viewportSize.Y) * 0.4 / scale
            local v419 = math.sqrt((v413 * v413) + (v414 * v414))

            if v418 < v419 then
                v413 = v413 * v418 / v419
                v414 = v414 * v418 / v419
            end
        end
    end

    local v420 = 1 - math.exp(-deltaTime * 28)
    v39 += ((v413 - v39) * v420)
    v40 += ((v414 - v40) * v420)
    local v421 = v41

    if v412 then
        v411 = 1
    else
        v411 = 0
    end

    v41 = v421 + ((v411 - v41) * (1 - math.exp(-deltaTime * 16)))

    if not v412 and math.abs(v39) < 0.25 and math.abs(v40) < 0.25 and v41 < 0.02 then
        v39 = 0
        v40 = 0
        v41 = 0
    end

    local dot = Crosshair.Dot
    local v423 = v23[v25]
    local v424 = v39
    local v425 = v40
    local v426 = if v32 then color32 else v12
    dot(v423, v424, v425, v426, v41)
end

local function restyle()
    --[[
      name: restyle
      line: 1016
      upvalues:
        v14 (ref,  index: 1)
        v13 (ref,  index: 2)
        localPlayer (copy, index: 3)
        v12 (ref,  index: 4)
        HudColors (copy, index: 5)
        Crosshair (copy, index: 6)
        v22 (copy, index: 7)
        v25 (ref,  index: 8)
        v24 (copy, index: 9)
        v23 (copy, index: 10)
        scale (ref,  index: 11)
        v32 (ref,  index: 12)
        color32 (copy, index: 13)
    ]]
    v14 = false
    v13 = localPlayer:GetAttribute("CrosshairOff") ~= true
    v12 = HudColors.Pick(HudColors.CROSSHAIR, localPlayer:GetAttribute("CrosshairColor")).color
    local v428 = Crosshair.Read(localPlayer)

    for v429, v430 in v22 do
        local v431
        v430.Visible = v13 and v429 == v25
        local v432 = Crosshair.Rest(v428, v429)
        v24[v429] = v432
        Crosshair.Paint(v23[v429], v428, v432, scale, v12)
        local dot = Crosshair.Dot
        local v434 = v23[v429]

        if v32 then
            v431 = color32
        else
            v431 = v12
        end

        dot(v434, 0, 0, v431, 0)
    end
end

local function updateShape(timestamp: number)
    --[[
      name: updateShape
      line: 1032
      upvalues:
        v23 (copy, index: 1)
        v25 (ref,  index: 2)
        v24 (copy, index: 3)
        v12 (ref,  index: 4)
        v30 (ref,  index: 5)
        scale (ref,  index: 6)
        v29 (ref,  index: 7)
        clampedValue (ref,  index: 8)
        startValue (copy, index: 9)
        targetValue (copy, index: 10)
        alpha (ref,  index: 11)
        Crosshair (copy, index: 12)
        v31 (ref,  index: 13)
        v22 (copy, index: 14)
    ]]
    local v437 = v23[v25]
    local v438 = v24[v25]
    local v439 = v438.gap
    local v440 = v438.ring
    local v441 = v438.ringThickness
    local ringFade = v438.ringFade
    local v443 = v12
    local v444 = 0
    local v445 = 0

    if v25 == "Spread" and not v438.own then
        local v446 = v30
        local camera = workspace.CurrentCamera
        local fieldOfView = camera.FieldOfView
        local v449 = camera.ViewportSize.Y / 2
        local v450 = math.max(10, ((math.tan((math.rad(v446))) / math.tan((math.rad(fieldOfView / 2)))) * v449) / scale) + v29 * 0.6
        v440 = v450 * 2
        v439 = v450 - v438.length / 2
    elseif v25 == "Gun" or v25 == "Spread" then
        local v451
        local v452 = v30
        local camera = workspace.CurrentCamera
        local fieldOfView = camera.FieldOfView
        local v455 = camera.ViewportSize.Y / 2
        local v456 = (math.tan((math.rad(v452))) / math.tan((math.rad(fieldOfView / 2)))) * v455 / scale

        if v25 ~= "Gun" then
            v451 = v29 * 0.6
        else
            v451 = v29
        end

        local v457 = v456 + v451
        v439 += v457

        if 0 < v440 then
            v440 += v457 * 2
        end
    elseif 0 < clampedValue and 0 < v438.charge then
        local v458 = 0.999 <= clampedValue
        v440 = if v25 == "Melee" then v438.charge - clampedValue * 26 else v438.charge - (v438.charge - 12) * (clampedValue ^ 0.8)
        v441 = v438.chargeThickness
        ringFade = 0

        if v458 then
            v443 = startValue:Lerp(targetValue, alpha)
            v441 += (math.sin(timestamp * 20) * 0.6) + 0.6
        end

        if 0 < alpha then
            v444 = math.noise(timestamp * 16, 0.31) * 20 * alpha
            v445 = math.noise(timestamp * 16, 5.73) * 20 * alpha
        end

        if v25 == "Bow" and not v438.own then
            v439 = v440 / 2 + Crosshair.BOW_SIDE
        end
    elseif v438.own then
        v439 += v29 * 0.6
    end

    local visible = false

    if v25 == "Melee" then
        visible = v31 and clampedValue <= 0
        v22.Melee:FindFirstChild("Shield").Visible = visible
    end

    Crosshair.Place(v437, v439, v440, v441, ringFade, v443, visible, v444, v445)
end

local function update(deltaTime: number)
    --[[
      name: update
      line: 1076
      upvalues:
        v14 (ref,  index: 1)
        restyle (copy, index: 2)
        updateTrueAim (copy, index: 3)
        v29 (ref,  index: 4)
        updateShape (copy, index: 5)
        v34 (ref,  index: 6)
        v33 (ref,  index: 7)
        v71 (copy, index: 8)
        v35 (ref,  index: 9)
        color (copy, index: 10)
        v7 (copy, index: 11)
        v305 (ref,  index: 12)
        timestamp3 (ref,  index: 13)
        frame6 (ref,  index: 14)
        updateIndicators (copy, index: 15)
        updateNumbers (copy, index: 16)
    ]]
    local timestamp = os.clock()

    if v14 then
        restyle()
    end

    updateTrueAim(deltaTime, timestamp)
    v29 = math.max(0, v29 - (deltaTime * 80))
    updateShape(timestamp)

    if 0 < v34 then
        local clampedValue = math.clamp((timestamp - v33) / math.max(0.01, v34 - v33), 0, 1)
        local flooredValue = math.floor((clampedValue * 24) + 0.5)

        for v465, frame in v71 do
            frame.Visible = true
            frame.BackgroundColor3 = if v465 <= flooredValue then v35 else color
            frame.BackgroundTransparency = not (v465 <= flooredValue) and 0.6 or 0.05
        end

        if 1 <= clampedValue then
            v7.SetArc(nil)
        end
    end

    if 0 < v305 then
        local clampedValue = math.clamp((timestamp - timestamp3) / math.max(0.01, v305 - timestamp3), 0, 1)
        frame6.Size = UDim2.fromScale(clampedValue, 1)
    end

    updateIndicators()
    updateNumbers()
end

function v7.Init()
    --[[
      name: Init
      line: 1104
      upvalues:
        localPlayer (copy, index: 1)
        combatHud (ref,  index: 2)
        parent (ref,  index: 3)
        frame (copy, index: 4)
        scale (ref,  index: 5)
        Crosshair (copy, index: 6)
        v14 (ref,  index: 7)
        frame4 (ref,  index: 8)
        parent3 (ref,  index: 9)
        buildVignette (copy, index: 10)
        buildStyles (copy, index: 11)
        buildHitmarker (copy, index: 12)
        buildBars (copy, index: 13)
        restyle (copy, index: 14)
        v36 (ref,  index: 15)
        v39 (ref,  index: 16)
        v40 (ref,  index: 17)
        v41 (ref,  index: 18)
        v23 (copy, index: 19)
        v25 (ref,  index: 20)
        v32 (ref,  index: 21)
        color32 (copy, index: 22)
        v12 (ref,  index: 23)
        v37 (ref,  index: 24)
        runService (copy, index: 25)
        update (copy, index: 26)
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
          line: 1124
          upvalues:
            scale (ref,  index: 1)
            Crosshair (copy, index: 2)
            screenScale (copy, index: 3)
            v14 (ref,  index: 4)
        ]]
        local viewportSize = workspace.CurrentCamera.ViewportSize
        scale = Crosshair.ScreenScale(viewportSize)
        screenScale.Scale = scale
        v14 = true
    end

    local viewportSize = workspace.CurrentCamera.ViewportSize
    scale = Crosshair.ScreenScale(viewportSize)
    screenScale.Scale = scale
    v14 = true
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
    restyle()

    local function recross()
        --[[
          name: recross
          line: 1146
          upvalues:
            v14 (ref, index: 1)
        ]]
        v14 = true
    end

    localPlayer:GetAttributeChangedSignal("CrosshairOff"):Connect(recross)
    localPlayer:GetAttributeChangedSignal("CrosshairColor"):Connect(recross)

    for _, setting in Crosshair.SETTINGS do
        localPlayer:GetAttributeChangedSignal(setting.attribute):Connect(recross)
    end

    local function applyTrueAim()
        --[[
          name: applyTrueAim
          line: 1154
          upvalues:
            v36 (ref,  index: 1)
            localPlayer (copy, index: 2)
            v39 (ref,  index: 3)
            v40 (ref,  index: 4)
            v41 (ref,  index: 5)
            Crosshair (copy, index: 6)
            v23 (copy, index: 7)
            v25 (ref,  index: 8)
            v32 (ref,  index: 9)
            color32 (copy, index: 10)
            v12 (ref,  index: 11)
            v37 (ref,  index: 12)
        ]]
        v36 = localPlayer:GetAttribute("TrueAimOff") ~= true

        if not v36 then
            if v39 ~= 0 or v40 ~= 0 or v41 ~= 0 then
                local dot = Crosshair.Dot
                local v479 = v23[v25]
                local v480 = if v32 then color32 else v12
                dot(v479, 0, 0, v480, 0)
            end

            v39 = 0
            v40 = 0
            v41 = 0
            v37 = nil
        end
    end

    local v481 = localPlayer:GetAttribute("TrueAimOff") ~= true
    v36 = v481

    if not v36 then
        if v39 ~= 0 or v40 ~= 0 or v41 ~= 0 then
            local dot = Crosshair.Dot
            local v483 = v23[v25]
            local v484 = if v32 then color32 else v12
            dot(v483, 0, 0, v484, 0)
        end

        v39 = 0
        v40 = 0
        v41 = 0
        v37 = nil
    end

    localPlayer:GetAttributeChangedSignal("TrueAimOff"):Connect(applyTrueAim)
    runService.RenderStepped:Connect(update)
end

function v7.ScreenScale()
    --[[
      name: ScreenScale
      line: 1165
      upvalues:
        scale (ref, index: 1)
    ]]
    return scale
end

function v7.SetVisible(visible: boolean)
    --[[
      name: SetVisible
      line: 1169
      upvalues:
        combatHud (ref, index: 1)
    ]]
    if combatHud then
        combatHud.Enabled = visible
    end
end

return v7