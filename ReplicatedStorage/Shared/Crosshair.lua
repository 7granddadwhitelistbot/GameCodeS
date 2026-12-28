local v1 = {
    SHAPES = table.freeze({"AUTO", "CROSS", "T", "CIRCLE", "DOT"}),
    SETTINGS = table.freeze(
        {
            {key = "crosshairShape", attribute = "CrosshairShape", default = 0, min = 0, max = 4},
            {key = "crosshairLength", attribute = "CrosshairLength", default = 12, min = 2, max = 30},
            {key = "crosshairThickness", attribute = "CrosshairThickness", default = 4, min = 1, max = 8},
            {key = "crosshairGap", attribute = "CrosshairGap", default = 4, min = 0, max = 20},
            {key = "crosshairDot", attribute = "CrosshairDot", default = 6, min = 0, max = 14},
            {key = "crosshairOutline", attribute = "CrosshairOutline", default = 0, min = 0, max = 1},
            {key = "crosshairOpacity", attribute = "CrosshairOpacity", default = 1, min = 0.2, max = 1}
        }
    )
}

function v1.Read(a2)
    --[[
      name: Read
      line: 36
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v3 = {}

    for _, setting in v1.SETTINGS do
        local v6
        local v7 = a2:GetAttribute(setting.attribute)
        local key = setting.key

        if type(v7) ~= "number" or v7 ~= v7 then
            v6 = setting.default
        else
            v6 = math.clamp(v7, setting.min, setting.max)
        end

        v3[key] = v6
    end

    local v9 = {shape = math.floor(v3.crosshairShape + 0.5), length = v3.crosshairLength, thickness = v3.crosshairThickness, gap = v3.crosshairGap, dot = v3.crosshairDot}
    local outline = 0.5 <= v3.crosshairOutline
    v9.outline = outline
    v9.opacity = v3.crosshairOpacity

    return v9
end

function v1.ScreenScale(a11)
    --[[
      name: ScreenScale
      line: 54
    ]]
    return (math.clamp(math.min(a11.X / 1600, a11.Y / 900), 0.75, 1.6))
end

local v12 = {
    Melee = {dot = 5, ring = 24, ringThickness = 1.6, ringFade = 0.45, charge = 46},
    Bow = {dot = 4, lines = "sides", length = 9, ring = 66, ringThickness = 2.2, ringFade = 0.35, charge = 66},
    Gun = {dot = 3, lines = "all", length = 10},
    Spread = {dot = 4, lines = "all", length = 8, ring = 80, ringThickness = 2, ringFade = 0.15},
    Throw = {dot = 5, ring = 44, ringThickness = 2.2, ringFade = 0.35, charge = 44},
    Use = {dot = 5, ring = 18, ringThickness = 1.4, ringFade = 0.55},
    Dot = {dot = 4}
}
v1.BOW_SIDE = 3.5

function v1.Rest(a13, key)
    --[[
      name: Rest
      line: 82
      upvalues:
        v12 (copy, index: 1)
        v1 (copy, index: 2)
    ]]
    local ring
    local rimFade
    local charge2
    local v18 = v12[key] or v12.Dot
    local v19 = a13.thickness / 4
    local v20 = (a13.gap - 4) * 2
    local v21 = {own = false, dot = (v18.dot * a13.dot) / 6, up = v18.lines == "all", down = v18.lines == "all", sides = v18.lines ~= nil, length = ((v18.length
        or 0) * a13.length) / 12, thickness = v19 * 2, gap = (a13.gap - 4) + 5}

    if v18.ring then
        ring = math.max(8, v18.ring + v20)
    else
        ring = 0
    end

    v21.ring = ring
    v21.ringThickness = math.max(1, (v18.ringThickness or 2.2) * v19)
    v21.ringFade = v18.ringFade or 0

    if a13.outline then
        rimFade = 0.25
    else
        rimFade = 0.6
    end

    v21.rimFade = rimFade

    if v18.charge then
        local charge = v18.charge
        local v23 = key == "Melee" and 0 or v20
        charge2 = charge + v23
    else
        charge2 = 0
    end

    v21.charge = charge2
    v21.chargeThickness = math.max(1, v19 * 2.2)

    if key == "Bow" then
        v21.gap = v21.ring / 2 + v1.BOW_SIDE
    end

    if a13.shape ~= 0 then
        local v24 = key ~= "Dot"
        local shape = a13.shape
        v21.own = true
        v21.dot = if shape == 4 then math.max(2, a13.dot) else a13.dot * 0.75
        v21.up = v24 and (shape == 1)
        v21.down = v24 and (shape == 1 or shape == 2)
        v21.sides = v21.down
        v21.length = a13.length
        v21.thickness = a13.thickness
        v21.gap = a13.gap
        v21.ring = if v24 and shape == 3 then math.max(4, (a13.gap + a13.length) * 2) else 0
        v21.ringThickness = v21.chargeThickness
        v21.ringFade = 0
        v21.rimFade = a13.outline and 0.25 or 1
    end

    return v21
end

local color3 = Color3.fromRGB(16, 12, 10)
local targetValue = Color3.fromRGB(255, 86, 66)

local function part(parent: Instance?, name: string, zIndex: number)
    --[[
      name: part
      line: 146
      upvalues:
        color3 (copy, index: 1)
    ]]
    local frame = Instance.new("Frame")
    frame.Name = name
    frame.BorderSizePixel = 0
    frame.BackgroundColor3 = color3
    frame.ZIndex = zIndex
    frame.Parent = parent
    return frame
end

local function round(parent: Instance?)
    --[[
      name: round
      line: 156
    ]]
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = parent
end

local function stroke(parent: Instance?, thickness: number)
    --[[
      name: stroke
      line: 162
      upvalues:
        color3 (copy, index: 1)
    ]]
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = thickness
    stroke.Color = color3
    stroke.Parent = parent
    return stroke
end

local anchorPoint = Vector2.new(0.5, 0.5)

local function size(a42: number, a43: number)
    --[[
      name: size
      line: 172
    ]]
    local udim
    local udim2

    local function dim(a47: number)
        --[[
          name: dim
          line: 173
        ]]
        if a47 ~= math.floor(a47) then
            return (UDim.new(a47 / 100, 0))
        end

        return (UDim.new(0, a47))
    end

    local newUDim2 = UDim2.new

    if a42 ~= math.floor(a42) then
        udim = UDim.new(a42 / 100, 0)
    else
        udim = UDim.new(0, a42)
    end

    if a43 ~= math.floor(a43) then
        udim2 = UDim.new(a43 / 100, 0)
    else
        udim2 = UDim.new(0, a43)
    end

    return newUDim2(udim, udim2)
end

local function place(a50, a51)
    --[[
      name: place
      line: 178
    ]]
    return UDim2.fromScale((a50 / 100) + 0.5, (a51 / 100) + 0.5)
end

local v52 = {Up = Vector2.new(0, -1), Down = Vector2.new(0, 1), Left = Vector2.new(-1, 0), Right = Vector2.new(1, 0)}

function v1.New(parent: Instance?)
    --[[
      name: New
      line: 184
      upvalues:
        color3 (copy, index: 1)
        anchorPoint (copy, index: 2)
        v52 (copy, index: 3)
    ]]
    local field = Instance.new("Frame")
    field.Name = "Field"
    field.BorderSizePixel = 0
    field.BackgroundColor3 = color3
    field.ZIndex = 1
    field.Parent = parent
    field.BackgroundTransparency = 1
    field.AnchorPoint = anchorPoint
    field.Position = UDim2.fromScale(0.5, 0.5)
    field.Size = UDim2.fromOffset(100, 100)
    local lines = {}

    for name, vector2 in v52 do
        local name2 = name .. "Edge"
        local edge = Instance.new("Frame")
        edge.Name = name2
        edge.BorderSizePixel = 0
        edge.BackgroundColor3 = color3
        edge.ZIndex = 1
        edge.Parent = field

        local frame = Instance.new("Frame")
        frame.Name = name
        frame.BorderSizePixel = 0
        frame.BackgroundColor3 = color3
        frame.ZIndex = 3
        frame.Parent = field
        local v61 = {shown = false, edge = edge, line = frame}
        local stroke = Instance.new("UIStroke")
        stroke.Name = "Stroke"
        stroke.Thickness = 1
        stroke.Color = color3
        stroke.Parent = frame
        v61.stroke = stroke
        v61.dx = vector2.X
        v61.dy = vector2.Y
        lines[name] = v61
    end

    local dotEdge = Instance.new("Frame")
    dotEdge.Name = "DotEdge"
    dotEdge.BorderSizePixel = 0
    dotEdge.BackgroundColor3 = color3
    dotEdge.ZIndex = 1
    dotEdge.Parent = field

    local ring = Instance.new("UICorner")
    ring.CornerRadius = UDim.new(1, 0)
    ring.Parent = dotEdge
    ring = Instance.new("Frame")
    ring.Name = "Ring"
    ring.BorderSizePixel = 0
    ring.BackgroundColor3 = color3
    ring.ZIndex = 2
    ring.Parent = field
    ring.AnchorPoint = anchorPoint
    ring.BackgroundTransparency = 1
    local stroke = Instance.new("UICorner")
    stroke.CornerRadius = UDim.new(1, 0)
    stroke.Parent = ring
    stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 2
    stroke.Color = color3
    stroke.Parent = ring
    local rim = Instance.new("Frame")
    rim.Name = "Rim"
    rim.BorderSizePixel = 0
    rim.BackgroundColor3 = color3
    rim.ZIndex = 1
    rim.Parent = ring
    rim.AnchorPoint = anchorPoint
    rim.Position = UDim2.fromScale(0.5, 0.5)
    rim.BackgroundTransparency = 1

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = rim

    local stroke2 = Instance.new("UIStroke")
    stroke2.Name = "Stroke"
    stroke2.Thickness = 1
    stroke2.Color = color3
    stroke2.Parent = rim

    local dot = Instance.new("Frame")
    dot.Name = "Dot"
    dot.BorderSizePixel = 0
    dot.BackgroundColor3 = color3
    dot.ZIndex = 4
    dot.Parent = field

    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(1, 0)
    uiCorner2.Parent = dot
    local v71 = {own = false, scale = 1, opacity = 1, outline = false, thickness = 1, length = 1, edge = 1, dotSize = 0, odd = 0, lines = lines, ring = ring, ringStroke = stroke, rim = rim, rimStroke = stroke2, dot = dot}
    local stroke3 = Instance.new("UIStroke")
    stroke3.Name = "Stroke"
    stroke3.Thickness = 1.2
    stroke3.Color = color3
    stroke3.Parent = dot
    v71.dotStroke = stroke3
    v71.dotEdge = dotEdge
    v71.edgeColor = color3

    return v71
end

local function faded(a74, a75)
    --[[
      name: faded
      line: 220
    ]]
    return 1 - ((1 - a74) * a75)
end

function v1.Paint(a76, a77, a78, scale, a80)
    --[[
      name: Paint
      line: 226
      upvalues:
        color3 (copy, index: 1)
        anchorPoint (copy, index: 2)
    ]]
    local v81
    local odd

    local function dim(a84: number)
        --[[
          name: dim
          line: 173
        ]]
        if a84 ~= math.floor(a84) then
            return (UDim.new(a84 / 100, 0))
        end

        return (UDim.new(0, a84))
    end

    local own = a78.own
    a76.own, a76.scale, a76.opacity, a76.outline = own, scale, a77.opacity, a77.outline
    a76.edgeColor = if a77.outline then color3 else a80

    local function px(a87)
        --[[
          name: px
          line: 230
          upvalues:
            own (copy, index: 1)
            scale (copy, index: 2)
        ]]
        if own then
            return (math.max(1, (math.floor((a87 * scale) + 0.5))))
        end

        return a87
    end

    local v88 = not own and 1 or scale
    local thickness = a78.thickness
    local v90 = if own then math.max(1, (math.floor((thickness * scale) + 0.5))) else thickness
    local length = a78.length
    local v92 = if own then math.max(1, (math.floor((length * scale) + 0.5))) else length
    local edge2 = not own and 1 or math.max(1, (math.floor((scale * 1) + 0.5)))

    for _, line2 in a76.lines do
        local v96
        local udim
        local udim2
        local udim3
        local udim4

        if line2.dx == 0 then
            v96 = if line2.dy < 0 then a78.up else a78.down
        else
            v96 = a78.sides
        end

        line2.shown = v96
        local v101 = if line2.dx ~= 0 then v92 else v90
        local v102 = if line2.dx ~= 0 then v90 else v92
        line2.line.AnchorPoint = if own then Vector2.zero else anchorPoint
        local line = line2.line
        local v104 = v101 / v88
        local v105 = v102 / v88
        local newUDim2 = UDim2.new

        if v104 == math.floor(v104) then
            udim = UDim.new(0, v104)
        else
            udim = UDim.new(v104 / 100, 0)
        end

        if v105 == math.floor(v105) then
            udim2 = UDim.new(0, v105)
        else
            udim2 = UDim.new(v105 / 100, 0)
        end

        line.Size = newUDim2(udim, udim2)
        line2.line.BackgroundTransparency = 1 - a77.opacity
        line2.stroke.Enabled = not own
        line2.stroke.Color = a76.edgeColor
        line2.stroke.Transparency = 1 - (a77.opacity * 0.7)
        local edge = line2.edge
        local v108 = (v101 + (edge2 * 2)) / v88
        local v109 = (v102 + (edge2 * 2)) / v88
        newUDim2 = UDim2.new

        if v108 == math.floor(v108) then
            udim3 = UDim.new(0, v108)
        else
            udim3 = UDim.new(v108 / 100, 0)
        end

        if v109 == math.floor(v109) then
            udim4 = UDim.new(0, v109)
        else
            udim4 = UDim.new(v109 / 100, 0)
        end

        edge.Size = newUDim2(udim3, udim4)
        line2.edge.BackgroundTransparency = 1 - (a77.opacity * 0.7)
    end

    if not (0 < a78.dot) then
        v81 = 0
    else
        local dot = a78.dot
        v81 = if own then math.max(1, (math.floor((dot * scale) + 0.5))) else dot
    end

    if own and 0 < v81 and a78.sides and (v81 - v90) % 2 == 1 then
        local v111 = not (2 < v81) and 1 or -1
        v81 += v111
    end

    a76.thickness = v90
    a76.length = v92
    a76.edge = edge2
    a76.dotSize = v81

    if own then
        local v112 = if a78.sides then v90 else v81
        odd = v112 % 2
    else
        odd = 0
    end

    a76.odd = odd
    a76.dot.AnchorPoint = if own then Vector2.zero else anchorPoint
    a76.dotStroke.Enabled = not own
    local ringThickness = a78.ringThickness
    local v114 = if ringThickness <= 2.5 then ringThickness + 2 else ringThickness * 2 - 0.5
    a76.rim.Size = UDim2.new(1, v114, 1, v114)
    local rimStroke = a76.rimStroke
    local rimFade = a78.rimFade
    local opacity = a77.opacity
    rimStroke.Transparency = 1 - ((1 - rimFade) * opacity)
    a76.rimStroke.Enabled = a78.rimFade < 1
end

function v1.Place(a118, a119, a120: number, thickness, a122, a123, a124, a125: number, a126: number)
    --[[
      name: Place
      line: 266
    ]]
    local scale = a118.scale
    local edge = a118.edge
    local flooredValue = math.floor((a119 * scale) + 0.5)
    local v130 = -math.floor(a118.thickness / 2)

    for _, line2 in a118.lines do
        local visible = line2.shown and not a124
        line2.line.Visible = visible
        line2.edge.Visible = visible and a118.own and a118.outline

        if visible then
            line2.line.BackgroundColor3 = a123

            if a118.own then
                local v134 = if line2.dx + line2.dy < 0 then -flooredValue - a118.length else flooredValue + a118.odd
                local v135 = if line2.dx ~= 0 then v134 else v130
                local v136 = v135 + 0.1
                local v137 = if line2.dx ~= 0 then v130 else v134
                local v138 = v137 + 0.1
                local line = line2.line
                local v140 = v136 / scale
                local v141 = v138 / scale
                line.Position = UDim2.fromScale((v140 / 100) + 0.5, (v141 / 100) + 0.5)
                local edge2 = line2.edge
                local v143 = (v136 - edge) / scale
                local v144 = (v138 - edge) / scale
                edge2.Position = UDim2.fromScale((v143 / 100) + 0.5, (v144 / 100) + 0.5)
            else
                local v145 = a119 + a118.length / 2
                line2.line.Position = UDim2.new(0.5, line2.dx * v145, 0.5, line2.dy * v145)
            end
        end
    end

    local visible = 0 < a120 and not a124
    a118.ring.Visible = visible

    if visible then
        if a118.own then
            a118.ring.Size = UDim2.fromScale(a120 / 100, a120 / 100)
            local ring = a118.ring
            local v148 = a125 + (a118.odd / 2) / scale
            local v149 = a126 + (a118.odd / 2) / scale
            ring.Position = UDim2.fromScale((v148 / 100) + 0.5, (v149 / 100) + 0.5)
        else
            a118.ring.Size = UDim2.fromOffset(a120, a120)
            a118.ring.Position = UDim2.new(0.5, a125, 0.5, a126)
        end

        a118.ringStroke.Color = a123
        a118.ringStroke.Thickness = thickness
        local ringStroke = a118.ringStroke
        local opacity = a118.opacity
        ringStroke.Transparency = 1 - ((1 - a122) * opacity)
    end
end

function v1.Dot(a152, a153: number, a154: number, startValue, alpha: number)
    --[[
      name: Dot
      line: 306
      upvalues:
        targetValue (copy, index: 1)
    ]]
    local function dim(a158: number)
        --[[
          name: dim
          line: 173
        ]]
        if a158 ~= math.floor(a158) then
            return (UDim.new(a158 / 100, 0))
        end

        return (UDim.new(0, a158))
    end

    local v159 = not a152.own and 1 or a152.scale
    local v160 = a152.dotSize

    if 0 < alpha then
        v160 = math.max(v160, (v159 * 3) * alpha) + (v159 * 5) * alpha
    end

    local visible = 0 < v160
    a152.dot.Visible = visible
    a152.dotEdge.Visible = visible and a152.own and (a152.outline or 0 < alpha)

    if not visible then
        return
    end

    a152.dot.BackgroundColor3 = if 0 < alpha then startValue:Lerp(targetValue, alpha) else startValue
    a152.dot.BackgroundTransparency = (1 - a152.opacity) * (1 - alpha)
    local v162 = if a152.own and not a152.outline then alpha else math.max(a152.opacity, alpha)
    local v163 = 1 - v162 * 0.75

    if not a152.own then
        local size
        local dot = a152.dot

        if not (0 < alpha) then
            local udim
            local udim2
            local newUDim2 = UDim2.new

            if v160 ~= math.floor(v160) then
                udim = UDim.new(v160 / 100, 0)
            else
                udim = UDim.new(0, v160)
            end

            if v160 ~= math.floor(v160) then
                udim2 = UDim.new(v160 / 100, 0)
            else
                udim2 = UDim.new(0, v160)
            end

            size = newUDim2(udim, udim2)
        else
            size = UDim2.fromOffset(v160, v160)
        end

        dot.Size = size
        a152.dot.Position = UDim2.new(0.5, a153, 0.5, a154)
        a152.dotStroke.Color = a152.edgeColor
        a152.dotStroke.Transparency = v163

        return
    end

    local udim
    local udim3
    local udim4
    local udim5
    local v173 = (a152.odd - v160) / 2 + 0.1
    local edge = a152.edge
    local dot = a152.dot
    local v176 = v160 / v159
    local v177 = v160 / v159
    local newUDim2 = UDim2.new

    if v176 ~= math.floor(v176) then
        udim = UDim.new(v176 / 100, 0)
    else
        udim = UDim.new(0, v176)
    end

    if v177 ~= math.floor(v177) then
        udim3 = UDim.new(v177 / 100, 0)
    else
        udim3 = UDim.new(0, v177)
    end

    dot.Size = newUDim2(udim, udim3)
    local dot2 = a152.dot
    local v180 = a153 + v173 / v159
    local v181 = a154 + v173 / v159
    dot2.Position = UDim2.fromScale((v180 / 100) + 0.5, (v181 / 100) + 0.5)
    local dotEdge = a152.dotEdge
    local v183 = a153 + (v173 - edge) / v159
    local v184 = a154 + (v173 - edge) / v159
    dotEdge.Position = UDim2.fromScale((v183 / 100) + 0.5, (v184 / 100) + 0.5)
    local dotEdge2 = a152.dotEdge
    local v186 = (v160 + (edge * 2)) / v159
    local v187 = (v160 + (edge * 2)) / v159
    local newUDim22 = UDim2.new

    if v186 ~= math.floor(v186) then
        udim4 = UDim.new(v186 / 100, 0)
    else
        udim4 = UDim.new(0, v186)
    end

    if v187 ~= math.floor(v187) then
        udim5 = UDim.new(v187 / 100, 0)
    else
        udim5 = UDim.new(0, v187)
    end

    dotEdge2.Size = newUDim22(udim4, udim5)
    a152.dotEdge.BackgroundColor3 = a152.edgeColor
    a152.dotEdge.BackgroundTransparency = v163
end

return v1