local UI = require(script.Parent:WaitForChild("UI"))
local Theme = require(script.Parent:WaitForChild("Theme"))
local Sounds = require(script.Parent:WaitForChild("Sounds"))
local colors = Theme.Colors
local fonts = Theme.Fonts
local udim2FromOffset = UDim2.fromOffset
local v7 = {
    Tint = (function(startValue, a9)
        --[[
          name: Tint
          line: 27
          upvalues:
            colors (copy, index: 1)
        ]]
        return ColorSequence.new(startValue:Lerp(colors.Panel, 1 - a9), colors.PanelHi:Lerp(colors.Panel, 0.6))
    end),
    LargeWindow = (function(a10, a11: number, a12: number)
        --[[
          name: LargeWindow
          line: 32
          upvalues:
            UI (copy, index: 1)
            udim2FromOffset (copy, index: 2)
        ]]
        local flooredValue, flooredValue2
        local v15 = UI.CanvasSize()
        local v16 = UI.TopInset()

        if UI.Compact then
            flooredValue = math.floor((math.clamp(v15.X - 24, math.min(a11, 340), a11)))
            flooredValue2 = math.floor((math.clamp((v15.Y - v16) - 12, math.min(a12, 300), a12)))
        else
            flooredValue = math.floor((math.clamp(v15.X - 96, a11, 1500)))
            flooredValue2 = math.floor((math.clamp((v15.Y - v16) - 22, a12, 980)))
        end

        a10.Holder.Size = udim2FromOffset(flooredValue, flooredValue2)

        return flooredValue, flooredValue2
    end)
}

local function lockImage(parent, a19: number, zIndex: number)
    --[[
      name: lockImage
      line: 48
      upvalues:
        UI (copy, index: 1)
        udim2FromOffset (copy, index: 2)
        colors (copy, index: 3)
    ]]
    local lockGold = UI.Assets.Icons.LockGold or ""

    if lockGold ~= "" then
        UI.Image(lockGold, {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(math.floor(a19 * 1.27), (math.floor(a19 * 1.27))), ImageColor3 = Color3.new(1, 1, 1), ZIndex = zIndex, Parent = parent})
        return
    end

    UI.Image(UI.Assets.Icons.Lock, {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(a19, a19), ImageColor3 = colors.TextDim, ZIndex = zIndex, Parent = parent})
end

local function hover(a23)
    --[[
      name: hover
      line: 57
      upvalues:
        UI (copy, index: 1)
        Sounds (copy, index: 2)
    ]]
    if a23 ~= false and not UI.Touch then
        Sounds.Play("Hover")
    end
end

function v7.Item(options)
    --[[
      name: Item
      line: 98
      upvalues:
        colors (copy, index: 1)
        udim2FromOffset (copy, index: 2)
        UI (copy, index: 3)
        Theme (copy, index: 4)
        fonts (copy, index: 5)
        lockImage (copy, index: 6)
        v7 (copy, index: 7)
        Sounds (copy, index: 8)
    ]]
    local v25 = options.Color or colors.Accent
    local v26 = options.Size or udim2FromOffset(170, 212)
    local ui = UI.new("TextButton", {Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Selectable = true, Name = options.Name
        or "Card", Size = v26, LayoutOrder = options.LayoutOrder or 0, Parent = options.Parent})

    if options.SelectionImageObject then
        ui.SelectionImageObject = options.SelectionImageObject
    end

    UI.TrackPress(ui)
    local ui2 = UI.new("Frame", {Name = "Inner", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.08, ClipsDescendants = true, (UI.Corner(14)), Parent = ui})
    local grad = UI.Gradient(v25:Lerp(colors.Panel, 0.82), colors.PanelHi:Lerp(colors.Panel, 0.6), 115)
    grad.Parent = ui2
    local scale = UI.CenterScale(ui2, "HoverScale")
    local stroke = UI.Stroke(colors.Stroke, 1, 0.9)
    stroke.Parent = ui2
    local glow = UI.Image(UI.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.72, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 64), Size = udim2FromOffset(190, 150), ImageColor3 = v25, Parent = ui2})
    local art = UI.new("Frame", {Name = "Art", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), Size = UDim2.new(1, -28, 1, -100), Parent = ui2})
    local ui3 = UI.new("Frame", {Name = "Level", Position = udim2FromOffset(8, 8), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 24), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, Visible = false, ZIndex = 4, UI.Corner(Theme.Radius.Pill), (UI.Padding(0, 9, 0, 9)), Parent = ui2})
    local levelText = UI.new("TextLabel", {Name = "Text", Text = "LV 1", RichText = true, TextSize = 14, ZIndex = 4, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = ui3})
    local lock = UI.new("Frame", {Name = "Lock", Position = udim2FromOffset(8, 8), Size = udim2FromOffset(28, 28), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, Visible = false, ZIndex = 4, (UI.Corner(Theme.Radius.Pill)), Parent = ui2})
    lockImage(lock, 15, 4)
    local ui4 = UI.new("Frame", {Name = "Price", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 26), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, Visible = false, ZIndex = 4, UI.Corner(Theme.Radius.Pill), UI.Padding(0, 9, 0, 6), (UI.List(Enum.FillDirection.Horizontal, 3, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui2})
    local priceText = UI.new("TextLabel", {Name = "Text", Text = "", TextSize = 15, LayoutOrder = 2, ZIndex = 4, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = ui4})
    local name = UI.new("TextLabel", {Name = "ItemName", TextSize = 17, ZIndex = 3, Position = UDim2.new(0, 12, 1, -84), Size = UDim2.new(1, -24, 0, 22), Text = options.Text
        or "", FontFace = fonts.Bold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
    local sub = UI.new("TextLabel", {Name = "Sub", Text = "", TextSize = 11, ZIndex = 3, Position = UDim2.new(0, 12, 1, -61), Size = UDim2.new(0.62, -12, 0, 15), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
    local meta = UI.new("TextLabel", {Name = "Meta", Text = "", TextSize = 11, ZIndex = 3, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 1, -61), Size = UDim2.new(0.38, 0, 0, 15), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Right, Parent = ui2})
    local ui5 = UI.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -10), Size = UDim2.new(1, -20, 0, 22), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.1, ClipsDescendants = true, ZIndex = 3, (UI.Corner(Theme.Radius.Pill)), Parent = ui2})
    local ui6 = UI.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3, (UI.Corner(Theme.Radius.Pill)), Parent = ui5})
    local barGrad = UI.Gradient(Theme.Lighten(colors.Accent, 0.2), colors.Accent, 90)
    barGrad.Parent = ui6
    local ui7 = UI.new("TextLabel", {Name = "Count", Text = "", TextSize = 14, ZIndex = 4, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = ui5})
    UI.TextStroke(colors.Void, 1.2, 0.35).Parent = ui7
    local flash = UI.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Accent, BackgroundTransparency = 1, ZIndex = 5, (UI.Corner(14)), Parent = ui2})
    local v47 = {hover = false, selected = false, Holder = ui, Inner = ui2, Scale = scale, Grad = grad, Stroke = stroke, Glow = glow, Art = art, Level = ui3, LevelText = levelText, Lock = lock, Price = ui4, PriceText = priceText, Name = name, Sub = sub, Meta = meta, Bar = ui5, BarFill = ui6, BarGrad = barGrad, BarText = ui7, Flash = flash, Activated = ui.Activated, color = v25}

    local function paintStroke()
        --[[
          name: paintStroke
          line: 218
          upvalues:
            v47 (copy, index: 1)
            stroke (copy, index: 2)
            colors (copy, index: 3)
            glow (copy, index: 4)
        ]]
        if v47.selected then
            stroke.Thickness = 2.5
            stroke.Transparency = 0
        else
            stroke.Color = colors.Stroke
            stroke.Thickness = 1
            stroke.Transparency = v47.hover and 0.6 or 0.9
        end

        glow.ImageTransparency = not v47.hover and not v47.selected and 0.72 or 0.62
    end

    function v47.SetColor(color, a50, a51)
        --[[
          name: SetColor
          line: 229
          upvalues:
            grad (copy, index: 1)
            v7 (copy, index: 2)
            glow (copy, index: 3)
        ]]
        color.color = a50
        grad.Color = v7.Tint(a50, a51 or 0.18)
        glow.ImageColor3 = a50
    end

    function v47.SetSelected(selected2, selected, a54)
        --[[
          name: SetSelected
          line: 234
          upvalues:
            stroke (copy, index: 1)
            colors (copy, index: 2)
            v47 (copy, index: 3)
            glow (copy, index: 4)
        ]]
        selected2.selected = selected

        if selected then
            stroke.Color = a54 or colors.Accent
        end

        if v47.selected then
            stroke.Thickness = 2.5
            stroke.Transparency = 0
        else
            stroke.Color = colors.Stroke
            stroke.Thickness = 1
            stroke.Transparency = v47.hover and 0.6 or 0.9
        end

        glow.ImageTransparency = not v47.hover and not v47.selected and 0.72 or 0.62
    end

    function v47.SetBar(a55, a56: number, a57, a58)
        --[[
          name: SetBar
          line: 241
          upvalues:
            ui5 (copy, index: 1)
            ui6 (copy, index: 2)
            ui7 (copy, index: 3)
            colors (copy, index: 4)
            barGrad (copy, index: 5)
            Theme (copy, index: 6)
        ]]
        ui5.Visible = a56 ~= nil

        if a56 then
            ui6.Size = UDim2.fromScale(math.clamp(a56, 0, 1), 1)
            ui6.Visible = 0 < a56
            ui7.Text = a57 or ""
            local v59 = a58 or colors.Accent
            barGrad.Color = ColorSequence.new(Theme.Lighten(v59, 0.2), v59)
        end
    end

    function v47.Layout(a60, a61: number, a62: number)
        --[[
          name: Layout
          line: 252
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            glow (copy, index: 3)
        ]]
        ui.Size = udim2FromOffset(a61, a62)
        glow.Size = udim2FromOffset(math.floor(a61 * 1.05), 150)
        glow.Position = UDim2.new(0.5, 0, 0, math.floor((a62 - 88) / 2) + 6)
    end

    ui.MouseEnter:Connect(
        function()
            --[[
              line: 257
              upvalues:
                UI (copy, index: 1)
                v47 (copy, index: 2)
                options (copy, index: 3)
                Sounds (copy, index: 4)
                scale (copy, index: 5)
                Theme (copy, index: 6)
                stroke (copy, index: 7)
                colors (copy, index: 8)
                glow (copy, index: 9)
            ]]
            if UI.Touch then
                return
            end

            v47.hover = true

            if options.Sound ~= false and not UI.Touch then
                Sounds.Play("Hover")
            end

            UI.Tween(scale, Theme.Tween.PopSmall, {Scale = 1.03})

            if v47.selected then
                stroke.Thickness = 2.5
                stroke.Transparency = 0
            else
                stroke.Color = colors.Stroke
                stroke.Thickness = 1
                stroke.Transparency = v47.hover and 0.6 or 0.9
            end

            glow.ImageTransparency = not v47.hover and not v47.selected and 0.72 or 0.62
        end
    )

    ui.MouseLeave:Connect(
        function()
            --[[
              line: 266
              upvalues:
                v47 (copy, index: 1)
                UI (copy, index: 2)
                scale (copy, index: 3)
                Theme (copy, index: 4)
                stroke (copy, index: 5)
                colors (copy, index: 6)
                glow (copy, index: 7)
            ]]
            v47.hover = false
            UI.Tween(scale, Theme.Tween.Fast, {Scale = 1})

            if v47.selected then
                stroke.Thickness = 2.5
                stroke.Transparency = 0
            else
                stroke.Color = colors.Stroke
                stroke.Thickness = 1
                stroke.Transparency = v47.hover and 0.6 or 0.9
            end

            glow.ImageTransparency = not v47.hover and not v47.selected and 0.72 or 0.62
        end
    )

    ui.MouseButton1Down:Connect(
        function()
            --[[
              line: 271
              upvalues:
                UI (copy, index: 1)
                scale (copy, index: 2)
                Theme (copy, index: 3)
            ]]
            UI.Tween(scale, Theme.Tween.Instant, {Scale = 0.97})
        end
    )

    ui.MouseButton1Up:Connect(
        function()
            --[[
              line: 274
              upvalues:
                UI (copy, index: 1)
                scale (copy, index: 2)
                Theme (copy, index: 3)
                v47 (copy, index: 4)
            ]]
            local scale2
            local tween = UI.Tween
            local popSmall = Theme.Tween.PopSmall
            local v66 = {}

            if v47.hover then
                scale2 = 1.03
            else
                scale2 = 1
            end

            v66.Scale = scale2
            tween(scale, popSmall, v66)
        end
    )

    return v47
end

function v7.Hero(options)
    --[[
      name: Hero
      line: 306
      upvalues:
        colors (copy, index: 1)
        UI (copy, index: 2)
        udim2FromOffset (copy, index: 3)
        fonts (copy, index: 4)
        Theme (copy, index: 5)
    ]]
    local accent = options.Accent or colors.Accent
    local special = options.Special == true
    local newUi = UI.new
    local v71 = {BackgroundTransparency = 1, Name = options.Name or "Card"}
    local v72 = options.Size or udim2FromOffset(360, 560)
    v71.Size = v72
    v71.LayoutOrder = options.LayoutOrder or 0
    v71.Parent = options.Parent
    local ui = newUi("Frame", v71)
    local ui2 = UI.new("Frame", {Name = "Body", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Panel, Parent = ui, UI.Corner(18)})
    local scale = UI.CenterScale(ui2, "Hover")
    local stroke = UI.Stroke
    local v77 = special and 2.5 or 1.5
    local v78 = special and 0.1 or 0.55
    local ring = stroke(accent, v77, v78)
    ring.Parent = ui2
    local ui3 = UI.new("Frame", {Name = "Art", Position = udim2FromOffset(10, 10), Size = UDim2.new(1, -20, 0, 250), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (UI.Corner(14)), Parent = ui2})
    local artGrad = UI.Gradient(accent:Lerp(colors.Void, 0.25), accent:Lerp(colors.Void, 0.8), 90)
    artGrad.Parent = ui3
    local rays = UI.Image(UI.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.82, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(520, 520), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3), Parent = ui3})
    local glow = UI.Image(UI.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.9, 0.9), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.4), Parent = ui3})
    local icon = UI.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.86, 0.86), Parent = ui3})
    local ui4 = UI.new("Frame", {Name = "Tags", Position = udim2FromOffset(12, 12), Size = udim2FromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 4, (UI.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui3})
    local v86 = options.Tags or {}

    for layoutOrder, v88 in v86 do
        UI.Pill(v88[1], v88[2], {Height = 24, TextSize = 13, Transparency = 0, PadX = 10, ZIndex = 4, Name = "Tag" .. layoutOrder, TextColor = v88[3], LayoutOrder = layoutOrder, Parent = ui4})
    end

    local newUi2 = UI.new
    local v90 = {Name = "Chip", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 24), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Text = options.Chip
        or ""}
    local visible = options.Chip ~= nil
    v90.Visible = visible
    v90.FontFace = fonts.Heavy
    v90.TextSize = 13
    v90.TextColor3 = colors.Text
    v90.ZIndex = 4
    v90[1], v90[2] = UI.Corner(Theme.Radius.Pill), (UI.Padding(0, 10, 0, 10))
    v90.Parent = ui3
    local chip = newUi2("TextLabel", v90)
    local name = UI.new("TextLabel", {Name = "HeroName", AutoLocalize = false, TextSize = 38, Position = udim2FromOffset(22, 272), Size = UDim2.new(1, -44, 0, 40), Text = options.Text
        or "", FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
    local sub = UI.new("TextLabel", {Name = "Sub", AutoLocalize = false, RichText = true, TextSize = 15, Position = udim2FromOffset(23, 312), Size = UDim2.new(1, -44, 0, 18), Text = options.Sub
        or "", FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
    local button = UI.Button({Name = "Main", TextSize = 22, Text = options.ButtonText or "", Style = options.ButtonStyle
        or "Primary", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -14), Size = UDim2.new(1, -28, 0, 60), Parent = ui2})
    local newUi3 = UI.new
    local v97 = {Name = "Row", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -14), Size = UDim2.new(1, -28, 0, 46)}
    v97.Visible = options.Row == true
    v97[1] = (UI.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center))
    v97.Parent = ui2
    local row = newUi3("Frame", v97)
    local v99 = {
        Holder = ui,
        Body = ui2,
        Scale = scale,
        Ring = ring,
        Art = ui3,
        ArtGrad = artGrad,
        Rays = rays,
        Glow = glow,
        Icon = icon,
        Tags = ui4,
        Chip = chip,
        Name = name,
        Sub = sub,
        Button = button,
        Row = row,
        accent = accent,
        SetAccent = (function(accent, startValue, a102)
            --[[
              name: SetAccent
              line: 372
              upvalues:
                artGrad (copy, index: 1)
                colors (copy, index: 2)
                rays (copy, index: 3)
                glow (copy, index: 4)
                ring (copy, index: 5)
            ]]
            accent.accent = startValue
            artGrad.Color = ColorSequence.new(startValue:Lerp(colors.Void, 0.25), startValue:Lerp(colors.Void, 0.8))
            rays.ImageColor3 = startValue:Lerp(Color3.new(1, 1, 1), 0.3)
            glow.ImageColor3 = startValue:Lerp(Color3.new(1, 1, 1), 0.4)
            ring.Color = startValue
            ring.Thickness = a102 and 2.5 or 1.5
            ring.Transparency = a102 and 0.1 or 0.55
        end),
        Layout = (function(a103, a104: number, a105: number, a106, a107)
            --[[
              name: Layout
              line: 384
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                row (copy, index: 3)
                ui3 (copy, index: 4)
                name (copy, index: 5)
                sub (copy, index: 6)
                button (copy, index: 7)
            ]]
            ui.Size = udim2FromOffset(a104, a105)
            local v108 = a106 and 0.38 or 0.44
            local v109 = math.floor(a105 * v108)

            if a107 then
                local v110
                local v111 = a106 and 72 or 88
                local v112 = a106 and 56 or 60
                local v113 = v111 + v112

                if row.Visible then
                    local v114 = a106 and 48 or 46
                    v110 = v114 + 8
                else
                    v110 = 0
                end

                local v115 = v113 + v110
                local v116 = a106 and 12 or 14
                local v117 = v115 + v116
                v109 = math.max(v109, (a105 - 10) - v117)
            end

            ui3.Size = UDim2.new(1, -20, 0, v109)
            local v118 = v109 + 10
            local v119 = a106 and 8 or 10
            local v120 = v118 + v119
            name.Position = udim2FromOffset(18, v120)
            name.TextSize = a106 and 28 or 38
            local newUDim2 = UDim2.new
            local v122 = a106 and 30 or 40
            name.Size = newUDim2(1, -36, 0, v122)
            local v123 = a106 and 30 or 40
            sub.Position = udim2FromOffset(19, v120 + v123)
            sub.TextSize = a106 and 14 or 15
            sub.Size = UDim2.new(1, -38, 0, 18)
            local v124 = a106 and 56 or 60
            local v125 = a106 and 48 or 46
            local v126 = a106 and 12 or 14
            row.Size = UDim2.new(1, -v126 * 2, 0, v125)
            row.Position = UDim2.new(0.5, 0, 1, -v126)
            button.Instance.Size = UDim2.new(1, -v126 * 2, 0, v124)
            local instance = button.Instance
            local newUDim22 = UDim2.new
            local v129 = -v126
            local v130 = not row.Visible and 0 or v125 + 8
            instance.Position = newUDim22(0.5, 0, 1, v129 - v130)
            button.Label.TextSize = a106 and 19 or 22

            return v109
        end)
    }

    ui2.MouseEnter:Connect(
        function()
            --[[
              line: 410
              upvalues:
                UI (copy, index: 1)
                scale (copy, index: 2)
                Theme (copy, index: 3)
                glow (copy, index: 4)
            ]]
            if not UI.Touch then
                UI.Tween(scale, Theme.Tween.PopSmall, {Scale = 1.025})
                local v131 = {ImageTransparency = 0.25}
                UI.Tween(glow, TweenInfo.new(0.2), v131)
            end
        end
    )

    ui2.MouseLeave:Connect(
        function()
            --[[
              line: 416
              upvalues:
                UI (copy, index: 1)
                scale (copy, index: 2)
                Theme (copy, index: 3)
                glow (copy, index: 4)
            ]]
            UI.Tween(scale, Theme.Tween.Fast, {Scale = 1})
            local v132 = {ImageTransparency = 0.45}
            UI.Tween(glow, TweenInfo.new(0.2), v132)
        end
    )

    return v99
end

function v7.Banner(options)
    --[[
      name: Banner
      line: 437
      upvalues:
        colors (copy, index: 1)
        UI (copy, index: 2)
        udim2FromOffset (copy, index: 3)
        fonts (copy, index: 4)
    ]]
    local v134 = options.Accent or colors.Gold
    local newUi = UI.new
    local v136 = {Name = options.Name or "Banner"}
    local v137 = options.Size or UDim2.new(1, -12, 0, 104)
    v136.Size = v137
    v136.LayoutOrder = options.LayoutOrder or 0
    v136.Parent = options.Parent
    local ui = newUi("Frame", v136)
    local bg = UI.Panel({Name = "Bg", BackgroundTransparency = 0.05, StrokeTransparency = 0.6, Size = UDim2.fromScale(1, 1), Radius = UDim.new(0, 14), TopColor = v134:Lerp(colors.Panel, 0.8), BottomColor = v134:Lerp(colors.PanelLo, 0.92), StrokeColor = v134, Parent = ui})
    local ui2 = UI.new("Frame", {Name = "Emblem", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Size = udim2FromOffset(76, 76), Parent = ui})
    local emblemGlow = UI.Image(UI.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.7, 1.7), ImageColor3 = v134, Parent = ui2})
    local title = UI.new("TextLabel", {Name = "Title", TextSize = 24, Position = udim2FromOffset(104, 18), Size = udim2FromOffset(300, 28), Text = options.Title
        or "", FontFace = fonts.Display, TextColor3 = v134, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui})
    local line = UI.new("TextLabel", {Name = "Line", RichText = true, TextSize = 14, TextWrapped = true, Position = udim2FromOffset(104, 48), Size = udim2FromOffset(300, 40), Text = options.Line
        or "", FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = ui})
    local buttons = UI.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = udim2FromOffset(470, 50), (UI.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = ui})

    return {
        Frame = ui,
        Bg = bg,
        Emblem = ui2,
        EmblemGlow = emblemGlow,
        Title = title,
        Line = line,
        Buttons = buttons,
        Layout = (function(a145, a146, a147, a148)
            --[[
              name: Layout
              line: 478
              upvalues:
                ui (copy, index: 1)
                ui2 (copy, index: 2)
                udim2FromOffset (copy, index: 3)
                buttons (copy, index: 4)
                title (copy, index: 5)
                line (copy, index: 6)
            ]]
            local v149
            local v150
            local v151 = a147 and 92 or 104
            ui.Size = UDim2.new(ui.Size.X.Scale, ui.Size.X.Offset, 0, v151)
            local v152 = a147 and 64 or 76
            ui2.Size = udim2FromOffset(v152, v152)
            local v153 = a148 or 0
            buttons.Size = udim2FromOffset(v153, 50)
            local v154 = v152 + 28
            local v155 = a147 and 14 or 18
            title.Position = udim2FromOffset(v154, v155)
            title.TextSize = a147 and 21 or 24
            title.Size = udim2FromOffset(math.max(160, ((a146 - v154) - v153) - 28), 28)

            if a147 then
                v149 = 42
            else
                v149 = 48
            end

            line.Position = udim2FromOffset(v154, v149)
            local v156 = math.max(160, ((a146 - v154) - v153) - 28)

            if a147 then
                v150 = 44
            else
                v150 = 42
            end

            line.Size = udim2FromOffset(v156, v150)
            line.TextSize = 14
        end)
    }
end

function v7.Detail(options)
    --[[
      name: Detail
      line: 528
      upvalues:
        UI (copy, index: 1)
        udim2FromOffset (copy, index: 2)
        colors (copy, index: 3)
        Theme (copy, index: 4)
        fonts (copy, index: 5)
        lockImage (copy, index: 6)
        Sounds (copy, index: 7)
    ]]
    local v158 = UI.Panel({BackgroundTransparency = 0.06, Name = options.Name or "Detail", Size = udim2FromOffset(360, 500), Radius = UDim.new(0, 14), Parent = options.Parent})
    local uiGradient = v158:FindFirstChildOfClass("UIGradient")
    local uiStroke = v158:FindFirstChildOfClass("UIStroke")
    local ui = UI.new("Frame", {Name = "Preview", Size = udim2FromOffset(320, 220), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (UI.Corner(12)), Parent = v158})
    local tileGrad = UI.Gradient(colors.Accent, colors.Panel, 115)
    tileGrad.Parent = ui
    local tileGlow = UI.Image(UI.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.1, 1.3), ImageColor3 = colors.Accent, Parent = ui})
    local icon = UI.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.52), Size = UDim2.fromScale(0.86, 0.86), Parent = ui})
    local ui2 = UI.new("Frame", {Name = "Level", Position = udim2FromOffset(10, 10), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 34), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, Visible = false, ZIndex = 9, UI.Corner(Theme.Radius.Pill), UI.Padding(0, 12, 0, 12), (UI.Stroke(colors.Stroke, 1, 0.8)), Parent = ui})
    local badgeText = UI.new("TextLabel", {Name = "Text", Text = "", RichText = true, TextSize = 24, ZIndex = 9, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = ui2})
    local lock = UI.new("Frame", {Name = "Lock", Position = udim2FromOffset(10, 10), Size = udim2FromOffset(36, 36), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, Visible = false, ZIndex = 9, (UI.Corner(Theme.Radius.Pill)), Parent = ui})
    lockImage(lock, 18, 9)
    local name = UI.new("TextLabel", {Name = "ItemName", AutoLocalize = false, Text = "", TextSize = 30, FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v158})
    local meta = UI.new("TextLabel", {Name = "Sub", Text = "", RichText = true, TextSize = 14, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v158})
    local barCap = UI.new("TextLabel", {Name = "BarCaption", Text = "SHARDS", TextSize = 12, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = v158})
    local barGoal = UI.new("TextLabel", {Name = "BarGoal", Text = "", TextSize = 12, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = v158})
    local bar = UI.Bar({Name = "Shards", Stroke = false, Size = udim2FromOffset(300, 24), Color = colors.Accent, Parent = v158})
    local ui3 = UI.new("TextLabel", {Name = "Count", Text = "", TextSize = 16, ZIndex = 3, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = bar.Frame})
    UI.TextStroke(colors.Void, 1.5, 0.35).Parent = ui3
    local note = UI.new("TextLabel", {Name = "Note", AutoLocalize = false, Text = "", RichText = true, TextSize = 14, TextWrapped = true, FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = v158})
    local ui4 = UI.new("Frame", {Name = "ActionBox", Size = udim2FromOffset(300, 56), Parent = v158})
    local action = UI.Button({Name = "Action", TextSize = 21, Radius = 12, Text = options.ButtonText or "", Style = options.ButtonStyle
        or "Primary", Size = UDim2.fromScale(1, 1), Parent = ui4})
    action.Label.RichText = true
    local ui5 = UI.new("TextButton", {Name = "Link", AnchorPoint = Vector2.new(0.5, 0), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 40), Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Visible = false, (UI.List(Enum.FillDirection.Horizontal, 3, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v158})
    UI.TrackPress(ui5)
    local linkText = UI.new("TextLabel", {Name = "Text", RichText = true, TextSize = 14, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = options.LinkText
        or "", FontFace = fonts.Heavy, TextColor3 = colors.Accent, Parent = ui5})
    UI.Icon("chevRight", 12, colors.Accent, {Name = "Chev", LayoutOrder = 2, Parent = ui5})

    ui5.MouseEnter:Connect(
        function()
            --[[
              line: 570
              upvalues:
                UI (copy, index: 1)
                Sounds (copy, index: 2)
            ]]
            if not UI.Touch then
                Sounds.Play("Hover")
            end
        end
    )

    return {
        Panel = v158,
        Grad = uiGradient,
        Stroke = uiStroke,
        Tile = ui,
        TileGrad = tileGrad,
        TileGlow = tileGlow,
        Icon = icon,
        Badge = ui2,
        BadgeText = badgeText,
        Lock = lock,
        Name = name,
        Meta = meta,
        BarCap = barCap,
        BarGoal = barGoal,
        Bar = bar,
        BarText = ui3,
        Note = note,
        Action = action,
        ActionBox = ui4,
        Link = ui5,
        LinkText = linkText,
        LinkActivated = ui5.Activated,
        SetColor = (function(a179, imageColor3)
            --[[
              name: SetColor
              line: 597
              upvalues:
                tileGrad (copy, index: 1)
                colors (copy, index: 2)
                tileGlow (copy, index: 3)
            ]]
            tileGrad.Color = ColorSequence.new(imageColor3, colors.Panel)
            tileGlow.ImageColor3 = imageColor3
        end),
        Layout = (function(a181, a182: number, a183: number, a184, a185)
            --[[
              name: Layout
              line: 603
              upvalues:
                v158 (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                ui5 (copy, index: 3)
                note (copy, index: 4)
                ui (copy, index: 5)
                UI (copy, index: 6)
                ui2 (copy, index: 7)
                lock (copy, index: 8)
                name (copy, index: 9)
                meta (copy, index: 10)
                barCap (copy, index: 11)
                barGoal (copy, index: 12)
                bar (copy, index: 13)
                ui3 (copy, index: 14)
                ui4 (copy, index: 15)
                action (copy, index: 16)
                linkText (copy, index: 17)
            ]]
            local v186
            local v187
            local scale
            v158.Size = udim2FromOffset(a182, a183)
            local v189 = a184 and 12 or 16
            local v190 = a182 - v189 * 2
            local v191 = 56
            local v192 = ui5.Visible and (a184 and 40 or 34) or 0
            local v193 = a184 and 30 or 36

            if a185 then
                local v194 = a184 and 22 or 26
                v186 = v194 + 18
            else
                v186 = 0
            end

            if note.Text == "" then
                v187 = 0
            elseif a184 then
                v187 = 20
            else
                v187 = 22
            end

            local minValue = a184 and 96 or 150

            local function belowH()
                --[[
                  name: belowH
                  line: 614
                  upvalues:
                    v193 (copy, index: 1)
                    v186 (copy, index: 2)
                    v187 (ref,  index: 3)
                    v191 (copy, index: 4)
                    v192 (copy, index: 5)
                    v189 (copy, index: 6)
                ]]
                local v197 = v193 + 12 + 20
                local v198 = not (0 < v186) and 0 or v186 + 12
                local v199 = v197 + v198
                local v200 = not (0 < v187) and 0 or v187 + 8

                return ((((v199 + v200) + 14) + v191) + v192) + v189
            end

            if 0 < v187 then
                local v201 = a183 - v189
                local v202 = v193 + 12 + 20
                local v203 = not (0 < v186) and 0 or v186 + 12
                local v204 = v202 + v203
                local v205 = not (0 < v187) and 0 or v187 + 8

                if v201 - (((((v204 + v205) + 14) + v191) + v192) + v189) < minValue then
                    v187 = 0
                end
            end

            local v206 = a183 - v189
            local v207 = v193 + 12 + 20
            local v208 = not (0 < v186) and 0 or v186 + 12
            local v209 = v207 + v208
            local v210 = not (0 < v187) and 0 or v187 + 8
            local v211 = v206 - (((((v209 + v210) + 14) + v191) + v192) + v189)
            local maxValue = a184 and 170 or 300
            local clampedValue = math.clamp(v211, minValue, maxValue)
            ui.Position = udim2FromOffset(v189, v189)
            ui.Size = udim2FromOffset(v190, clampedValue)

            if a184 then
                scale = 0.8
            else
                scale = 1
            end

            UI.GetScaleObj(ui2, "Size").Scale = scale
            UI.GetScaleObj(lock, "Size").Scale = scale
            local v214 = v189 + clampedValue + 12
            name.Position = udim2FromOffset(v189, v214)
            name.Size = udim2FromOffset(v190, v193)
            name.TextSize = a184 and 24 or 30
            v214 += v193
            meta.Position = udim2FromOffset(v189, v214)
            meta.Size = udim2FromOffset(v190, 20)
            meta.TextSize = a184 and 14 or 15
            local v215 = v214 + 20
            barCap.Visible = a185 == true
            barGoal.Visible = a185 == true
            bar.Frame.Visible = a185 == true

            if a185 then
                v214 = v215 + 12
                barCap.Position = udim2FromOffset(v189, v214)
                barCap.Size = udim2FromOffset(v190, 16)
                barCap.TextSize = a184 and 13 or 12
                barGoal.Position = udim2FromOffset(v189, v214)
                barGoal.Size = udim2FromOffset(v190, 16)
                barGoal.TextSize = a184 and 13 or 12
                v214 += 18
                local v216 = a184 and 22 or 26
                bar.Frame.Position = udim2FromOffset(v189, v214)
                bar.Frame.Size = udim2FromOffset(v190, v216)
                ui3.TextSize = a184 and 14 or 17
                v215 = v214 + v216
            end

            note.Visible = 0 < v187

            if 0 < v187 then
                note.Position = udim2FromOffset(v189, v215 + 8)
                note.Size = udim2FromOffset(v190, v187)
                note.TextSize = 14
            end

            local v217 = (a183 - v189) - v192 - v191
            ui4.Position = udim2FromOffset(v189, v217)
            ui4.Size = udim2FromOffset(v190, v191)
            action.Label.TextSize = a184 and 19 or 21
            ui5.Position = udim2FromOffset(v189 + (v190 / 2), v217 + v191)
            ui5.Size = udim2FromOffset(0, v192)
            linkText.TextSize = 14
        end)
    }
end

function v7.Tab(options)
    --[[
      name: Tab
      line: 682
      upvalues:
        UI (copy, index: 1)
        udim2FromOffset (copy, index: 2)
        colors (copy, index: 3)
        Theme (copy, index: 4)
        fonts (copy, index: 5)
        Sounds (copy, index: 6)
    ]]
    local icon
    local ui = UI.new(
        "TextButton",
        {Name = options.Name or "Tab", Text = "", AutoButtonColor = false, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, (options.Height
            or 48)), BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.4, LayoutOrder = options.LayoutOrder
            or 0, UI.Corner(Theme.Radius.Pill), UI.Padding(0, 18, 0, 14), (UI.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = options.Parent}
    )
    UI.TrackPress(ui)

    if options.Glyph then
        icon = UI.Glyph(options.Glyph, 20, colors.TextDim, {LayoutOrder = 1, Parent = ui})
    elseif options.Art then
        icon = UI.new("Frame", {Name = "Art", LayoutOrder = 1, Size = udim2FromOffset(28, 28), Parent = ui})
        options.Art(icon)
    else
        icon = nil
    end

    local text = UI.new("TextLabel", {Name = "Text", RichText = true, TextSize = 16, LayoutOrder = 2, Text = options.Text
        or "", FontFace = fonts.Heavy, TextColor3 = colors.TextDim, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Parent = ui})
    local v222 = {
        Button = ui,
        Text = text,
        Icon = icon,
        Set = (function(a223, a224)
            --[[
              name: Set
              line: 708
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
                text (copy, index: 3)
                icon (ref,  index: 4)
            ]]
            ui.BackgroundColor3 = if a224 then colors.Accent else colors.Raised
            ui.BackgroundTransparency = a224 and 0 or 0.4
            text.TextColor3 = if a224 then colors.Text else colors.TextDim

            if icon and icon:IsA("TextLabel") then
                icon.TextColor3 = if a224 then colors.Text else colors.TextDim
            end
        end)
    }

    ui.MouseEnter:Connect(
        function()
            --[[
              line: 716
              upvalues:
                UI (copy, index: 1)
                Sounds (copy, index: 2)
            ]]
            if not UI.Touch then
                Sounds.Play("Hover")
            end
        end
    )

    return v222
end

return v7