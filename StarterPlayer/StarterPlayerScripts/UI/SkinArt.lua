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
          line: 35
          upvalues:
            Skins (copy, index: 1)
        ]]
        return Skins.Rarity(a9)
    end),
    TextOn = (function(a10)
        --[[
          name: TextOn
          line: 39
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
      line: 46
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
      line: 75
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
              line: 110
              upvalues:
                ui2 (copy, index: 1)
                UI (copy, index: 2)
            ]]
            ui2.Text = UI.FormatNumber(a33)
        end),
        SetColor = (function(color)
            --[[
              name: SetColor
              line: 113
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
      line: 122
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

local v41 = {longnight = "CrateLongNight", hearthfire = "CrateHearthfire", aurora = "CrateAurora", tanqr = "CrateTanqr"}

local function crateArt(a43, a44)
    --[[
      name: crateArt
      line: 136
      upvalues:
        v41 (copy, index: 1)
        UI (copy, index: 2)
    ]]
    local v45
    local v46 = v41[a43 or ""]
    local season = UI.Assets.Season

    if v46 then
        if type(season) ~= "table" then
            v45 = nil
        else
            v45 = season[v46 .. ((a44 and "Open") or "")]
            v45 = v45 or nil
        end
    else
        v45 = nil
    end

    if type(v45) == "string" and v45 ~= "" then
        return v45
    end

    return nil
end

local v48 = {closed = {0.96, 0.9}, open = {1.02, 0.986}}

function v8.Crate(options)
    --[[
      name: Crate
      line: 149
      upvalues:
        color3FromRGB (copy, index: 1)
        UI (copy, index: 2)
        v41 (copy, index: 3)
        colors (copy, index: 4)
        Theme (copy, index: 5)
        v48 (copy, index: 6)
        fonts (copy, index: 7)
    ]]
    local imageTransparency
    local image3
    local v52 = options.Crate or {}
    local v53 = options.Accent or v52.accent or color3FromRGB(255, 150, 60)
    local size = options.Size or 160
    local zIndex = options.ZIndex or 1
    local mystery = options.Mystery == true
    local targetValue = color3FromRGB(20, 14, 10)
    local v58 = math.max(1, size / 90)
    local newUi = UI.new
    local v60 = {Name = options.Name or "Crate", Size = UDim2.fromOffset(size, size)}
    local v61 = options.Position or UDim2.new()
    v60.Position = v61
    v60.AnchorPoint = options.AnchorPoint or Vector2.zero
    v60.ZIndex = zIndex
    v60.Parent = options.Parent
    local ui = newUi("Frame", v60)
    local image = UI.Image
    local glow = UI.Assets.Icons.Glow
    local v65 = {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.56), Size = UDim2.fromScale(1.7, 1.5), ImageColor3 = v53}

    if options.Glow ~= false then
        imageTransparency = 0.5
    else
        imageTransparency = 1
    end

    v65.ImageTransparency = imageTransparency
    v65.ZIndex = zIndex
    v65.Parent = ui
    local glow2 = image(glow, v65)
    local v67 = v41[v52.id or ""]
    local season = UI.Assets.Season
    local v69 = v67 and type(season) == "table" and season[v67 .. ""] or nil

    if type(v69) ~= "string" or v69 == "" then
        image3 = nil
    else
        image3 = v69
    end

    if not image3 then
        UI.new("Frame", {Name = "Shadow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.94), Size = UDim2.fromScale(0.9, 0.09), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = zIndex, (UI.Corner(Theme.Radius.Pill)), Parent = ui})
    end

    if not image3 then
        local function shade(startValue, alpha)
            --[[
              name: shade
              line: 238
              upvalues:
                targetValue (copy, index: 1)
            ]]
            return startValue:Lerp(targetValue, alpha)
        end

        local ui2 = UI.new("Frame", {Name = "Body", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 0.93), Size = UDim2.fromScale(0.84, 0.52), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex + 1, UI.Corner(UDim.new(0.1, 0)), UI.Gradient(v53:Lerp(targetValue, 0.38), v53:Lerp(targetValue, 0.66), 90), (UI.Stroke(targetValue, v58 * 2, 0.15)), Parent = ui})

        for v74, v75 in {0.36, 0.68} do
            UI.new("Frame", {BackgroundTransparency = 0.45, Name = "Seam" .. v74, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, v75), Size = UDim2.new(0.94, 0, 0, (math.max(1, (math.floor(v58 * 1.6))))), BackgroundColor3 = targetValue, ZIndex = zIndex + 1, Parent = ui2})
        end

        local ui3 = UI.new("Frame", {Name = "Lid", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 0.445), Size = UDim2.fromScale(0.94, 0.21), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex + 2, UI.Corner(UDim.new(0.22, 0)), UI.Gradient(v53:Lerp(Color3.new(1, 1, 1), 0.06), v53:Lerp(targetValue, 0.3), 90), (UI.Stroke(targetValue, v58 * 2, 0.15)), Parent = ui})
        UI.new("Frame", {Name = "Edge", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.1), Size = UDim2.new(0.86, 0, 0, (math.max(1, (math.floor(v58 * 2))))), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.62, ZIndex = zIndex + 2, (UI.Corner(Theme.Radius.Pill)), Parent = ui3})

        for v77, v78 in {0.25, 0.75} do
            UI.new("Frame", {Name = "Strap" .. v77, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(v78, 0.235), Size = UDim2.fromScale(0.1, 0.695), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex + 3, UI.Corner(UDim.new(0.2, 0)), UI.Gradient(color3FromRGB(92, 96, 110), color3FromRGB(46, 48, 58), 0), (UI.Stroke(targetValue, v58 * 1.5, 0.25)), Parent = ui})
        end

        local ui4 = UI.new("Frame", {Name = "Plate", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.47), Size = UDim2.fromScale(0.21, 0.25), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex + 4, UI.Corner(UDim.new(0.24, 0)), UI.Gradient(color3FromRGB(255, 216, 118), color3FromRGB(208, 132, 22), 90), (UI.Stroke(targetValue, v58 * 2, 0.1)), Parent = ui})

        if mystery then
            UI.new("TextLabel", {Name = "Mark", AutoLocalize = false, Size = UDim2.fromScale(1, 1), Text = "?", FontFace = fonts.Display, TextScaled = true, TextColor3 = color3FromRGB(70, 40, 6), ZIndex = zIndex + 5, (UI.Padding((math.floor(size * 0.012)))), Parent = ui4})
        else
            UI.new("Frame", {Name = "Hole", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromScale(0.34, 0.27), BackgroundColor3 = color3FromRGB(60, 34, 6), ZIndex = zIndex + 5, (UI.Corner(Theme.Radius.Pill)), Parent = ui4})
            UI.new("Frame", {Name = "Slot", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.46), Size = UDim2.fromScale(0.14, 0.3), BackgroundColor3 = color3FromRGB(60, 34, 6), ZIndex = zIndex + 5, (UI.Corner(UDim.new(0.3, 0))), Parent = ui4})
        end

        return {Frame = ui, Body = ui2, Lid = ui3, Plate = ui4, Glow = glow2}
    end

    local image4
    UI.Image(UI.Assets.Icons.Glow, {Name = "Shadow", ImageTransparency = 0.45, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.93), Size = UDim2.fromScale(0.78, 0.16), ImageColor3 = Color3.new(0, 0, 0), ZIndex = zIndex, Parent = ui})
    local closed = v48.closed
    local newUi2 = UI.new
    local v83 = {Name = "Art", Image = image3, ImageColor3 = if mystery then color3FromRGB(92, 96, 112) else Color3.new(1, 1, 1)}
    v83.ScaleType = Enum.ScaleType.Fit
    v83.AnchorPoint = Vector2.new(0.5, closed[2])
    v83.Position = UDim2.fromScale(0.5, 0.935)
    v83.Size = UDim2.fromScale(closed[1], closed[1])
    v83.ZIndex = zIndex + 1
    v83.Parent = ui
    local ui5 = newUi2("ImageLabel", v83)

    if mystery then
        local v85
        local parent = UI.new("Frame", {Name = "Lock", AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(0.96, 0.08), Size = UDim2.fromScale(0.22, 0.22), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, ZIndex = zIndex + 2, UI.Corner(Theme.Radius.Pill), (UI.Stroke(v53:Lerp(Color3.new(1, 1, 1), 0.3), math.max(1, size / 120), 0.4)), Parent = ui})
        local lockGold = UI.Assets.Icons.LockGold or ""
        local image2 = UI.Image

        if lockGold == "" then
            v85 = UI.Assets.Icons.Lock
        else
            v85 = lockGold
        end

        local v89 = {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
        local udim2FromScale = UDim2.fromScale
        local v91 = lockGold == "" and 0.55 or 0.68
        local v92 = lockGold == "" and 0.55 or 0.68
        v89.Size = udim2FromScale(v91, v92)
        v89.ImageColor3 = if lockGold ~= "" then Color3.new(1, 1, 1) else colors.TextDim
        v89.ZIndex = zIndex + 3
        v89.Parent = parent
        image2(v85, v89)
    end

    local id = v52.id or ""
    local v94 = v41[id]
    local season2 = UI.Assets.Season
    local v96 = v94 and type(season2) == "table" and season2[v94 .. "Open"] or nil

    if type(v96) ~= "string" or v96 == "" then
        image4 = nil
    else
        image4 = v96
    end

    return {
        Frame = ui,
        Body = ui5,
        Lid = ui5,
        Plate = ui5,
        Glow = glow2,
        SetOpen = (function()
            --[[
              name: SetOpen
              line: 228
              upvalues:
                image4 (copy, index: 1)
                v48 (copy, index: 2)
                ui5 (copy, index: 3)
            ]]
            if image4 then
                local open = v48.open
                ui5.Image = image4
                ui5.AnchorPoint = Vector2.new(0.5, open[2])
                ui5.Size = UDim2.fromScale(open[1], open[1])
            end
        end)
    }
end

v8.TICKET_COLOR = color3FromRGB(255, 140, 78)

local function seasonArt(key)
    --[[
      name: seasonArt
      line: 360
      upvalues:
        UI (copy, index: 1)
    ]]
    local assets = UI.Assets
    local v101 = type(assets.Season) == "table" and assets.Season[key]
        or type(assets.Currency) == "table" and assets.Currency[key]
        or nil

    if type(v101) == "string" and v101 ~= "" then
        return v101
    end

    return nil
end

local function iconHolder(a103: number, options, a105: string)
    --[[
      name: iconHolder
      line: 366
      upvalues:
        UI (copy, index: 1)
    ]]
    local newUi = UI.new
    local v107 = {Name = options.Name or a105, Size = UDim2.fromOffset(a103, a103)}
    local v108 = options.Position or UDim2.new()
    v107.Position = v108
    v107.AnchorPoint = options.AnchorPoint or Vector2.zero
    v107.LayoutOrder = options.LayoutOrder or 0
    v107.ZIndex = options.ZIndex or 1
    v107.Parent = options.Parent

    return newUi("Frame", v107)
end

function v8.TicketIcon(a109: number, a110, a111)
    --[[
      name: TicketIcon
      line: 379
      upvalues:
        iconHolder (copy, index: 1)
        UI (copy, index: 2)
        v8 (copy, index: 3)
        color3FromRGB (copy, index: 4)
        Theme (copy, index: 5)
    ]]
    local ticket
    local options = a111 or {}
    local zIndex = options.ZIndex or 1
    local parent = iconHolder(a109, options, "TicketIcon")
    local assets = UI.Assets
    local ticket2 = type(assets.Season) == "table" and assets.Season.Ticket
        or type(assets.Currency) == "table" and assets.Currency.Ticket
        or nil

    if type(ticket2) ~= "string" or ticket2 == "" then
        ticket = nil
    else
        ticket = ticket2
    end

    if ticket then
        local newUi = UI.new
        local v119 = {Name = "Art", Image = ticket}
        local imageColor3 = a110 or Color3.new(1, 1, 1)
        v119.ImageColor3 = imageColor3
        v119.ScaleType = Enum.ScaleType.Fit
        v119.AnchorPoint = Vector2.new(0.5, 0.5)
        v119.Position = UDim2.fromScale(0.5, 0.5)
        v119.Size = UDim2.fromScale(1.15, 1.15)
        v119.ZIndex = zIndex
        v119.Parent = parent
        newUi("ImageLabel", v119)

        return parent
    end

    local v121 = a110 or v8.TICKET_COLOR
    local targetValue = color3FromRGB(58, 22, 10)
    local parent2 = UI.new("Frame", {Name = "Art", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 0.62), Rotation = -16, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex, UI.Corner(UDim.new(0.2, 0)), UI.Gradient(v121:Lerp(Color3.new(1, 1, 1), 0.12), v121:Lerp(targetValue, 0.32), 90), (UI.Stroke(targetValue, math.max(1, a109 / 18), 0.25)), Parent = parent})

    for _, v125 in {0, 1} do
        UI.new("Frame", {Name = "Notch", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(v125, 0.5), Size = UDim2.fromScale(0.2, 0.32), SizeConstraint = Enum.SizeConstraint.RelativeYY, BackgroundColor3 = targetValue, BackgroundTransparency = 0.1, ZIndex = zIndex + 1, (UI.Corner(Theme.Radius.Pill)), Parent = parent2})
    end

    for index = 1, 3 do
        UI.new("Frame", {Name = "Perf", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.68, ((index - 1) * 0.3) + 0.2), Size = UDim2.fromScale(0.06, 0.16), BackgroundColor3 = targetValue, BackgroundTransparency = 0.35, ZIndex = zIndex + 1, (UI.Corner(Theme.Radius.Pill)), Parent = parent2})
    end

    UI.new("Frame", {Name = "Mark", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.36, 0.5), Size = UDim2.fromScale(0.2, 0.42), Rotation = 45, BackgroundColor3 = color3FromRGB(255, 236, 200), BackgroundTransparency = 0.15, ZIndex = zIndex + 1, (UI.Corner(UDim.new(0.25, 0))), Parent = parent2})

    return parent
end

function v8.Amount(a127, options)
    --[[
      name: Amount
      line: 416
      upvalues:
        v8 (copy, index: 1)
        UI (copy, index: 2)
        fonts (copy, index: 3)
        colors (copy, index: 4)
    ]]
    if a127 == "keys" then
        return v8.KeyAmount(options)
    end

    local size = options.Size or 18
    local zIndex = options.ZIndex or 1
    local newUi = UI.new
    local v132 = {Name = options.Name or "Tickets", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, math.max(size, options.IconSize
        or size) + 2)}
    local v133 = options.Position or UDim2.new()
    v132.Position = v133
    v132.AnchorPoint = options.AnchorPoint or Vector2.zero
    v132.LayoutOrder = options.LayoutOrder or 0
    v132.ZIndex = zIndex
    v132[1] = (UI.List(Enum.FillDirection.Horizontal, (options.Gap or math.floor((size * 0.25) + 0.5)), Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))
    v132.Parent = options.Parent
    local ui = newUi("Frame", v132)
    local v135 = options.IconSize or math.floor((size * 1.15) + 0.5)
    local icon = v8.TicketIcon(v135, options.Color, {LayoutOrder = 1, ZIndex = zIndex, Parent = ui})
    local newUi2 = UI.new
    local v138 = {Name = "Amount", AutoLocalize = false, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = UI.FormatNumber((options.Value
        or 0)), FontFace = options.Font or fonts.Display, TextSize = size, TextColor3 = options.TextColor
        or colors.Text, ZIndex = zIndex, Parent = ui}
    local ui2 = newUi2("TextLabel", v138)

    if options.Stroke then
        UI.TextStroke(colors.Void, 1.2, options.Stroke).Parent = ui2
    end

    return {
        Frame = ui,
        Label = ui2,
        Icon = icon,
        Set = (function(a140)
            --[[
              name: Set
              line: 455
              upvalues:
                ui2 (copy, index: 1)
                UI (copy, index: 2)
            ]]
            ui2.Text = UI.FormatNumber(a140)
        end),
        SetColor = (function(color)
            --[[
              name: SetColor
              line: 458
            ]]
        end)
    }
end

return v8