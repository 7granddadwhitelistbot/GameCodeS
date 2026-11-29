local replicatedStorage = game:GetService("ReplicatedStorage")
local UI = require(script.Parent:WaitForChild("UI"))
local Theme = require(script.Parent:WaitForChild("Theme"))
local Skins = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Skins"))
local colors = Theme.Colors
local fonts = Theme.Fonts
local color3FromRGB = Color3.fromRGB
local v8 = {
    KEY_GOLD = color3FromRGB(255, 196, 56),
    Data = Skins,
    Rarity = (function(a9)
        --[[
          name: Rarity
          line: 31
          upvalues:
            Skins (copy, index: 1)
        ]]
        return Skins.Rarity(a9)
    end),
    TextOn = (function(a10)
        --[[
          name: TextOn
          line: 35
          upvalues:
            colors (copy, index: 1)
        ]]
        if 0.56 < (0.299 * a10.R) + (0.587 * a10.G) + (0.114 * a10.B) then
            return colors.TextDark
        end

        return colors.Text
    end)
}

function v8.KeyIcon(a11: number, a12, options)
    --[[
      name: KeyIcon
      line: 42
      upvalues:
        UI (copy, index: 1)
        v8 (copy, index: 2)
    ]]
    local v14 = options or {}
    local zIndex = v14.ZIndex or 1
    local newUi = UI.new
    local v17 = {Name = v14.Name or "KeyIcon", Size = UDim2.fromOffset(a11, a11)}
    local v18 = v14.Position or UDim2.new()
    v17.Position = v18
    v17.AnchorPoint = v14.AnchorPoint or Vector2.zero
    v17.LayoutOrder = v14.LayoutOrder or 0
    v17.ZIndex = zIndex
    v17.Parent = v14.Parent
    local parent = newUi("Frame", v17)
    local newUi2 = UI.new
    local v21 = {Name = "Art", Image = UI.Assets.Shop.Key, ImageColor3 = if a12 and a12 ~= v8.KEY_GOLD then a12 else Color3.new(1, 1, 1)}
    v21.ScaleType = Enum.ScaleType.Fit
    v21.AnchorPoint = Vector2.new(0.5, 0.5)
    v21.Position = UDim2.fromScale(0.5, 0.5)
    v21.Size = UDim2.fromScale(1.2, 1.2)
    v21.ZIndex = zIndex
    v21.Parent = parent
    newUi2("ImageLabel", v21)

    return parent
end

function v8.KeyAmount(options)
    --[[
      name: KeyAmount
      line: 71
      upvalues:
        UI (copy, index: 1)
        v8 (copy, index: 2)
        fonts (copy, index: 3)
        colors (copy, index: 4)
    ]]
    local size = options.Size or 18
    local zIndex = options.ZIndex or 1
    local newUi = UI.new
    local v26 = {Name = options.Name or "Keys", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, math.max(size, options.IconSize
        or size) + 2)}
    local v27 = options.Position or UDim2.new()
    v26.Position = v27
    v26.AnchorPoint = options.AnchorPoint or Vector2.zero
    v26.LayoutOrder = options.LayoutOrder or 0
    v26.ZIndex = zIndex
    v26[1] = (UI.List(Enum.FillDirection.Horizontal, (options.Gap or math.floor((size * 0.25) + 0.5)), Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))
    v26.Parent = options.Parent
    local ui = newUi("Frame", v26)
    local icon = v8.KeyIcon((options.IconSize or math.floor((size * 1.05) + 0.5)), options.Color, {LayoutOrder = 1, ZIndex = zIndex, Parent = ui})
    local newUi2 = UI.new
    local v31 = {Name = "Amount", AutoLocalize = false, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = UI.FormatNumber((options.Value
        or 0))}
    v31.FontFace = options.Font or fonts.Display
    v31.TextSize = size
    v31.TextColor3 = options.TextColor or colors.Text
    v31.ZIndex = zIndex
    v31.Parent = ui
    local ui2 = newUi2("TextLabel", v31)

    if options.Stroke then
        UI.TextStroke(colors.Void, 1.2, options.Stroke).Parent = ui2
    end

    return {
        Frame = ui,
        Label = ui2,
        Icon = icon,
        Set = (function(a33)
            --[[
              name: Set
              line: 106
              upvalues:
                ui2 (copy, index: 1)
                UI (copy, index: 2)
            ]]
            ui2.Text = UI.FormatNumber(a33)
        end),
        SetColor = (function(color)
            --[[
              name: SetColor
              line: 109
              upvalues:
                icon (copy, index: 1)
                v8 (copy, index: 2)
            ]]
            if const art = icon:FindFirstChild("Art") then
                art.ImageColor3 = if color == v8.KEY_GOLD then Color3.new(1, 1, 1) else color
            end
        end)
    }
end

function v8.RarityPill(a36, a37)
    --[[
      name: RarityPill
      line: 118
      upvalues:
        Skins (copy, index: 1)
        v8 (copy, index: 2)
        UI (copy, index: 3)
    ]]
    local v38 = Skins.Rarity(a36)
    local v39 = not a37 and {} or table.clone(a37)
    local v40 = v39.TextColor or v8.TextOn(v38.color)
    v39.TextColor = v40
    v39.Transparency = v39.Transparency or 0
    v39.Name = v39.Name or "Rarity"

    return UI.Pill(v38.name, v38.color, v39)
end

function v8.Crate(options)
    --[[
      name: Crate
      line: 132
      upvalues:
        color3FromRGB (copy, index: 1)
        UI (copy, index: 2)
        colors (copy, index: 3)
        Theme (copy, index: 4)
        fonts (copy, index: 5)
    ]]
    local imageTransparency
    local v43 = options.Crate or {}
    local v44 = options.Accent or v43.accent or color3FromRGB(255, 150, 60)
    local size = options.Size or 160
    local zIndex = options.ZIndex or 1
    local mystery = options.Mystery == true
    local targetValue = color3FromRGB(20, 14, 10)
    local v49 = math.max(1, size / 90)
    local newUi = UI.new
    local v51 = {Name = options.Name or "Crate", Size = UDim2.fromOffset(size, size)}
    local v52 = options.Position or UDim2.new()
    v51.Position = v52
    v51.AnchorPoint = options.AnchorPoint or Vector2.zero
    v51.ZIndex = zIndex
    v51.Parent = options.Parent
    local ui = newUi("Frame", v51)
    local image = UI.Image
    local glow = UI.Assets.Icons.Glow
    local v56 = {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.56), Size = UDim2.fromScale(1.7, 1.5), ImageColor3 = v44}

    if options.Glow ~= false then
        imageTransparency = 0.5
    else
        imageTransparency = 1
    end

    v56.ImageTransparency = imageTransparency
    v56.ZIndex = zIndex
    v56.Parent = ui
    local glow2 = image(glow, v56)
    UI.new("Frame", {Name = "Shadow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.94), Size = UDim2.fromScale(0.9, 0.09), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = zIndex, (UI.Corner(Theme.Radius.Pill)), Parent = ui})

    local function shade(startValue, alpha)
        --[[
          name: shade
          line: 169
          upvalues:
            targetValue (copy, index: 1)
        ]]
        return startValue:Lerp(targetValue, alpha)
    end

    local ui2 = UI.new("Frame", {Name = "Body", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 0.93), Size = UDim2.fromScale(0.84, 0.52), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex + 1, UI.Corner(UDim.new(0.1, 0)), UI.Gradient(v44:Lerp(targetValue, 0.38), v44:Lerp(targetValue, 0.66), 90), (UI.Stroke(targetValue, v49 * 2, 0.15)), Parent = ui})

    for v62, v63 in {0.36, 0.68} do
        UI.new("Frame", {BackgroundTransparency = 0.45, Name = "Seam" .. v62, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, v63), Size = UDim2.new(0.94, 0, 0, (math.max(1, (math.floor(v49 * 1.6))))), BackgroundColor3 = targetValue, ZIndex = zIndex + 1, Parent = ui2})
    end

    local ui3 = UI.new("Frame", {Name = "Lid", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 0.445), Size = UDim2.fromScale(0.94, 0.21), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex + 2, UI.Corner(UDim.new(0.22, 0)), UI.Gradient(v44:Lerp(Color3.new(1, 1, 1), 0.06), v44:Lerp(targetValue, 0.3), 90), (UI.Stroke(targetValue, v49 * 2, 0.15)), Parent = ui})
    UI.new("Frame", {Name = "Edge", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.1), Size = UDim2.new(0.86, 0, 0, (math.max(1, (math.floor(v49 * 2))))), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.62, ZIndex = zIndex + 2, (UI.Corner(Theme.Radius.Pill)), Parent = ui3})

    for v65, v66 in {0.25, 0.75} do
        UI.new("Frame", {Name = "Strap" .. v65, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(v66, 0.235), Size = UDim2.fromScale(0.1, 0.695), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex + 3, UI.Corner(UDim.new(0.2, 0)), UI.Gradient(color3FromRGB(92, 96, 110), color3FromRGB(46, 48, 58), 0), (UI.Stroke(targetValue, v49 * 1.5, 0.25)), Parent = ui})
    end

    local ui4 = UI.new("Frame", {Name = "Plate", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.47), Size = UDim2.fromScale(0.21, 0.25), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex + 4, UI.Corner(UDim.new(0.24, 0)), UI.Gradient(color3FromRGB(255, 216, 118), color3FromRGB(208, 132, 22), 90), (UI.Stroke(targetValue, v49 * 2, 0.1)), Parent = ui})

    if mystery then
        UI.new("TextLabel", {Name = "Mark", AutoLocalize = false, Size = UDim2.fromScale(1, 1), Text = "?", FontFace = fonts.Display, TextScaled = true, TextColor3 = color3FromRGB(70, 40, 6), ZIndex = zIndex + 5, (UI.Padding((math.floor(size * 0.012)))), Parent = ui4})
    else
        UI.new("Frame", {Name = "Hole", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromScale(0.34, 0.27), BackgroundColor3 = color3FromRGB(60, 34, 6), ZIndex = zIndex + 5, (UI.Corner(Theme.Radius.Pill)), Parent = ui4})
        UI.new("Frame", {Name = "Slot", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.46), Size = UDim2.fromScale(0.14, 0.3), BackgroundColor3 = color3FromRGB(60, 34, 6), ZIndex = zIndex + 5, (UI.Corner(UDim.new(0.3, 0))), Parent = ui4})
    end

    return {Frame = ui, Body = ui2, Lid = ui3, Plate = ui4, Glow = glow2}
end

return v8