local UI = require(script.Parent:WaitForChild("UI"))
local Theme = require(script.Parent:WaitForChild("Theme"))
local fonts = Theme.Fonts
local v4 = {
    Cap = (function(a5)
        --[[
          name: Cap
          line: 25
        ]]
        return Color3.new(math.min(a5.R, 0.93), math.min(a5.G, 0.93), (math.min(a5.B, 0.93)))
    end)
}
local shadow = Color3.fromRGB(8, 14, 36)
local targetValue = Color3.fromRGB(10, 14, 30)
local startValue = v4.Cap(Color3.new(1, 1, 1))
v4.SHADOW, v4.EDGE, v4.LIGHT = shadow, targetValue, startValue

local function layer(parent, text, textSize, name: string, textColor3, zIndex, textXAlignment)
    --[[
      name: layer
      line: 35
      upvalues:
        UI (copy, index: 1)
        fonts (copy, index: 2)
    ]]
    return UI.new("TextLabel", {AutoLocalize = false, Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = text, FontFace = fonts.Display, TextSize = textSize, TextColor3 = textColor3, TextXAlignment = textXAlignment, ZIndex = zIndex, Parent = parent})
end

function v4.Stack(parent, text, textSize, a20, a21, options)
    --[[
      name: Stack
      line: 52
      upvalues:
        layer (copy, index: 1)
        shadow (copy, index: 2)
        UI (copy, index: 3)
        v4 (copy, index: 4)
        targetValue (copy, index: 5)
        startValue (copy, index: 6)
    ]]
    local v23 = options or {}
    local zIndex = v23.ZIndex or 5
    local v25 = v23.X or Enum.TextXAlignment.Center
    local v26 = math.max(2.5, math.floor(((textSize * 0.045) * 2) + 0.5) / 2)
    local clampedValue = math.clamp(math.floor((textSize * 0.035) + 0.5), 3, 6)
    local v28 = layer(parent, text, textSize, "Shadow", shadow, zIndex, v25)
    v28.Position = UDim2.new(0.5, clampedValue, 0.5, clampedValue)
    UI.TextStroke(shadow, v26, 0).Parent = v28
    local v29 = layer(parent, text, textSize, "Fill", Color3.new(1, 1, 1), zIndex + 1, v25)
    local gradient = Instance.new("UIGradient")
    gradient.Rotation = 90
    gradient.Color = ColorSequence.new(v4.Cap(a20), v4.Cap(a21))
    gradient.Parent = v29

    local stroke = UI.TextStroke(targetValue, v26, 0)
    stroke.Parent = v29
    local parent2 = layer(parent, text, textSize, "Sweep", startValue, zIndex + 2, v25)
    local sweep = Instance.new("UIGradient")
    sweep.Rotation = 16
    sweep.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.43, 1), NumberSequenceKeypoint.new(0.5, 0.3), NumberSequenceKeypoint.new(0.57, 1), NumberSequenceKeypoint.new(1, 1)})
    sweep.Offset = Vector2.new(-1.2, 0)
    sweep.Parent = parent2

    return {shadow = v28, fill = v29, stroke = stroke, sweep = sweep, gradient = gradient, layers = {v28, v29, parent2}}
end

function v4.Sweep(a34, a35: number)
    --[[
      name: Sweep
      line: 83
    ]]
    local x = math.clamp(a35, 0, 1) * 2.4 + -1.2

    if a34.sweep.Offset.X ~= x then
        a34.sweep.Offset = Vector2.new(x, 0)
    end
end

function v4.Edge(a37, a38: number)
    --[[
      name: Edge
      line: 90
      upvalues:
        startValue (copy, index: 1)
        targetValue (copy, index: 2)
    ]]
    a37.stroke.Color = startValue:Lerp(targetValue, (math.clamp(a38, 0, 1)))
end

function v4.Track(text: string)
    --[[
      name: Track
      line: 94
    ]]
    local parts = {}

    for v41 in string.gmatch(text, "%S+") do
        local parts2 = {}

        for _, v44 in utf8.codes(v41) do
            table.insert(parts2, utf8.char(v44))
        end

        table.insert(parts, table.concat(parts2, " "))
    end

    return table.concat(parts, "   ")
end

return v4