local guiService = game:GetService("GuiService")
local runService = game:GetService("RunService")
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local v5 = {}

local function hex(a7)
    --[[
      name: hex
      line: 39
    ]]
    return string.format("#%02X%02X%02X", math.floor((a7.R * 255) + 0.5), math.floor((a7.G * 255) + 0.5), (math.floor((a7.B * 255) + 0.5)))
end

function v5.Init(a8)
    --[[
      name: Init
      line: 43
      upvalues:
        SkinArt (copy, index: 1)
        Fx (copy, index: 2)
        guiService (copy, index: 3)
        runService (copy, index: 4)
    ]]
    local v9
    local text
    local v11, v12, v13
    local ui = a8.UI
    local theme = a8.Theme
    local state = a8.State
    local weaponInfo = a8.WeaponInfo
    local weaponIcon = a8.WeaponIcon
    local skins = a8.Skins
    local economy = a8.Economy
    local data = skins.Data
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local color3FromRGB = Color3.fromRGB
    local keyGold = SkinArt.KEY_GOLD
    local textMuted = colors.TextMuted
    local formattedText = string.format("#%02X%02X%02X", math.floor((textMuted.R * 255) + 0.5), math.floor((textMuted.G * 255) + 0.5), (math.floor((textMuted.B * 255) + 0.5)))
    a8.EnsureScreen("CrateOpen")
    local crateOpen = a8.CrateOpen
    local crate = data.Crate("frontier")
    local v31 = data.Crate("tanqr")
    local v32 = not v31.comingSoon and 0 < #v31.skins
    local v33 = ui.Window(
        {
            Name = "Shop",
            Title = "SHOP",
            Subtitle = "Weapon skins  ·  Cosmetic only: a skin never changes a weapon's stats",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = UDim2.fromOffset(1180, 720),
            Parent = a8.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 69
                  upvalues:
                    a8 (copy, index: 1)
                ]]
                a8.MenuManager.Close("Shop")
            end)
        }
    )
    local content = v33.Content
    local selectionImageObject = ui.new("Frame", {Name = "ShopSelection", Size = UDim2.fromScale(1, 1), ui.Corner(14), ui.Stroke(colors.Accent, 3, 0)})

    local function label(a37)
        --[[
          name: label
          line: 76
          upvalues:
            fonts (copy, index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local values = table.clone(a37)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextSize = values.TextSize or 14
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left

        return ui.new("TextLabel", values)
    end

    local function keyButton(options)
        --[[
          name: keyButton
          line: 85
          upvalues:
            ui (copy, index: 1)
            SkinArt (copy, index: 2)
            selectionImageObject (copy, index: 3)
        ]]
        local v41 = ui.Button(options)
        local v42 = SkinArt.KeyAmount({Size = options.TextSize or 20, ZIndex = (options.ZIndex or 1) + 1, Parent = v41.Content})
        v42.Frame.LayoutOrder = 2
        v41.Instance.SelectionImageObject = selectionImageObject

        return v41, v42
    end

    local function needKeys(a44, a45)
        --[[
          name: needKeys
          line: 92
          upvalues:
            skins (copy, index: 1)
            a8 (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local v46 = math.max(0, a45 - skins.Keys())
        a8.Sounds.Play("Error")

        if a44 then
            ui.Shake(a44, 6)
        end

        a8.Toast(string.format("You need %d more keys", v46), "warning")
    end

    local parent = ui.new(
        "Frame",
        {Name = "Keys", AnchorPoint = Vector2.new(1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(1, -(ui.WindowCloseSize() + 30), 0, 18), Size = udim2FromOffset(0, 44), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.2, ui.Corner(theme.Radius.Pill), ui.Stroke(keyGold, 1, 0.55), ui.Padding(0, 6, 0, 16), (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v33.Header}
    )
    local v48 = SkinArt.KeyAmount({Size = 22, LayoutOrder = 1, Parent = parent})
    local v49 = ui.CountUp(v48.Label, ui.FormatNumber, 0.6)
    local v50 = ui.IconButton({Name = "GetKeys", IconName = "plus", Radius = 17, LayoutOrder = 2, Size = udim2FromOffset(34, 34), Color = Color3.fromRGB(28, 132, 246), HoverColor = Color3.fromRGB(64, 168, 255), Parent = parent})
    v50.SelectionImageObject = selectionImageObject
    local parent2 = ui.new("Frame", {Name = "Tabs", Size = UDim2.new(1, 0, 0, 40), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = content})
    local parent3 = ui.new("Frame", {Name = "TabInfo", AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 40), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = content})
    local parent4 = ui.new("Frame", {Name = "Pages", Position = udim2FromOffset(0, 54), Size = UDim2.new(1, 0, 1, -54), Parent = content})
    local v54 = {}
    local tab = "Crates"
    local v56 = {}

    local function makeTab(name: string, text: string, a60: string, layoutOrder: number)
        --[[
          name: makeTab
          line: 151
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            parent2 (copy, index: 5)
            selectionImageObject (copy, index: 6)
            fonts (copy, index: 7)
            parent4 (copy, index: 8)
            v54 (copy, index: 9)
            a8 (copy, index: 10)
        ]]
        local ui2 = ui.new("TextButton", {Name = name, Text = "", AutoButtonColor = false, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 40), BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.4, LayoutOrder = layoutOrder, ui.Corner(theme.Radius.Pill), ui.Padding(0, 18, 0, 14), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
        ui2.SelectionImageObject = selectionImageObject
        local icon = ui.Glyph(a60, 20, colors.TextDim, {LayoutOrder = 1, Parent = ui2})
        local text2 = ui.new("TextLabel", {Name = "Text", TextSize = 16, LayoutOrder = 2, Text = text, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Parent = ui2})
        local page = ui.new("Frame", {Visible = false, Name = name, Size = UDim2.fromScale(1, 1), Parent = parent4})
        local v66 = {button = ui2, text = text2, icon = icon, page = page}
        v54[name] = v66

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 172
                  upvalues:
                    ui (copy, index: 1)
                    a8 (copy, index: 2)
                ]]
                if not ui.Touch then
                    a8.Sounds.Play("Hover")
                end
            end
        )

        return v66
    end

    local function paintTabs()
        --[[
          name: paintTabs
          line: 179
          upvalues:
            v54 (copy, index: 1)
            tab (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        for v68, v69 in v54 do
            local v70 = v68 == tab
            v69.button.BackgroundColor3 = if v70 then colors.Accent else colors.Raised
            v69.button.BackgroundTransparency = v70 and 0 or 0.4
            v69.text.TextColor3 = if v70 then colors.Text else colors.TextDim
            v69.icon.TextColor3 = if v70 then colors.Text else colors.TextDim
        end
    end

    local function showTab(key, a73: boolean?)
        --[[
          name: showTab
          line: 188
          upvalues:
            v54 (copy, index: 1)
            tab (ref,  index: 2)
            paintTabs (copy, index: 3)
            a8 (copy, index: 4)
            ui (copy, index: 5)
            v56 (copy, index: 6)
        ]]
        if not v54[key] then
            return
        end

        local v74 = tab
        tab = key

        for v75, v76 in v54 do
            v76.page.Visible = v75 == key
        end

        paintTabs()

        if v74 ~= key then
            if not a73 then
                a8.Sounds.Play("Tab")
            end

            ui.SlideIn(v54[key].page, Vector2.new(0, 12), TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), UDim2.new())
        end

        if v56[key] then
            task.spawn(v56[key])
        end
    end

    makeTab("Crates", "CRATES", "gift-box", 1)
    makeTab("Daily", "DAILY SHOP", "calendar-star", 2)
    makeTab("Keys", "KEYS", "key", 3)

    for key, v78 in v54 do
        v78.button.Activated:Connect(
            function()
                --[[
                  line: 212
                  upvalues:
                    showTab (copy, index: 1)
                    key (copy, index: 2)
                ]]
                showTab(key)
            end
        )
    end

    v50.Activated:Connect(
        function()
            --[[
              line: 216
              upvalues:
                showTab (copy, index: 1)
            ]]
            showTab("Keys")
        end
    )
    label({Name = "ClockCap", Text = "NEW SKINS IN", TextSize = 14, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 40), TextColor3 = colors.TextMuted, Parent = parent3})
    local v79 = label({Name = "Clock", AutoLocalize = false, Text = "00:00:00", TextSize = 22, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 40), FontFace = fonts.Display, TextColor3 = keyGold, Parent = parent3})

    do
        local function fmtClock(a81: number)
            --[[
              name: fmtClock
              line: 223
            ]]
            local v82 = math.max(0, (math.floor(a81)))
            return string.format("%02d:%02d:%02d", v82 // 3600, (v82 % 3600) // 60, v82 % 60)
        end
    end

    local page = v54.Crates.page

    local function makeCrateCard(a85, a86: boolean)
        --[[
          name: makeCrateCard
          line: 241
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            page (copy, index: 3)
            label (copy, index: 4)
            theme (copy, index: 5)
            fonts (copy, index: 6)
        ]]
        local strokeTransparency
        local ui2
        local label2
        local accent = a85.accent
        local panel = ui.Panel
        local v92 = {BackgroundTransparency = 0.04, Name = a85.id, Radius = UDim.new(0, 16), TopColor = accent:Lerp(colors.Panel, 0.86), BottomColor = colors.PanelLo, StrokeColor = accent}

        if a86 then
            strokeTransparency = 0.35
        else
            strokeTransparency = 0.62
        end

        v92.StrokeTransparency = strokeTransparency

        if a86 then
            ui2 = 2
            ui2 = ui
        else
            ui2 = 1
            ui2 = ui
        end

        v92.StrokeThickness = ui2
        v92.Parent = page
        local v93 = panel(v92)
        local ui3 = ui2.new("Frame", {Name = "Art", BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (ui2.Corner(12)), Parent = v93})
        local artGrad = ui2.Gradient(accent:Lerp(colors.Panel, 0.55), colors.Bg:Lerp(accent, 0.08), 115)
        artGrad.Parent = ui3
        local image = ui2.Image
        local rays = ui2.Assets.Fx.Rays
        local v98 = {Name = "Rays", AnchorPoint = Vector2.new(0.5, 0.5), ImageColor3 = accent}

        if a86 then
            label2 = 0.72
            label2 = label
        else
            label2 = 0.86
            label2 = label
        end

        v98.ImageTransparency = label2
        v98.Parent = ui3
        local rays2 = image(rays, v98)
        local crateBox = ui2.new("Frame", {Name = "CrateBox", ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Parent = ui3})
        local kicker = label2({Name = "Kicker", Text = "", TextSize = 13, TextColor3 = theme.Lighten(accent, 0.25), Parent = v93})
        local name = label2({Name = "CrateName", TextSize = 30, Text = a85.name, FontFace = fonts.Display, Parent = v93})
        local blurb = label2({Name = "Blurb", Text = "", TextSize = 15, TextWrapped = true, FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextYAlignment = Enum.TextYAlignment.Top, Parent = v93})

        return {crate = nil, card = v93, art = ui3, artGrad = artGrad, rays = rays2, crateBox = crateBox, kicker = kicker, name = name, blurb = blurb}
    end

    local crateCard = makeCrateCard(crate, false)
    crateCard.kicker.Text = string.format("CRATE  ·  %d SKINS", #crate.skins)
    crateCard.blurb.Text = "Skins for the musket, flintlock, blunderbuss, katana, scythe, hatchets and gauntlets."
    local parent5 = ui.new("Frame", {Name = "Preview", AnchorPoint = Vector2.new(0.5, 0.5), Parent = crateCard.art})
    local v106 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromScale(1.3, 1.1), Parent = parent5})
    local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromScale(1, 0.7), Parent = parent5})
    local parent6 = label({Name = "SkinName", AutoLocalize = false, Text = "", TextSize = 22, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.72), Size = UDim2.new(1, 0, 0, 24), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent5})
    ui.TextStroke(colors.Void, 1.2, 0.5).Parent = parent6
    local parent7 = ui.new("Frame", {Name = "Sub", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.86), Size = UDim2.new(1, 0, 0, 22), ZIndex = 2, (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent5})
    local v110 = nil
    local v111 = label({Name = "Weapon", Text = "", TextSize = 13, LayoutOrder = 2, ZIndex = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), TextColor3 = colors.TextDim, Parent = parent7})
    local ui3 = ui.new("Frame", {Name = "Split", (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = crateCard.card})

    local function rarityShares(a114)
        --[[
          name: rarityShares
          line: 298
          upvalues:
            data (copy, index: 1)
        ]]
        local v115 = {}

        for v116, v117 in data.Odds(a114) do
            if const v118 = data.Get(v116) then
                v115[v118.rarity] = (v115[v118.rarity] or 0) + v117
            end
        end

        return v115
    end

    do
        local function pctText(a120, a121)
            --[[
              name: pctText
              line: 308
            ]]
            local v122 = a120 * 100

            if a121 then
                return string.format("%." .. a121 .. "f%%", v122)
            end

            if not (math.abs(v122 - math.floor(v122 + 0.5)) < 0.05) then
                return (string.format("%.1f%%", v122))
            end

            return (string.format("%d%%", (math.floor(v122 + 0.5))))
        end
    end

    local function fillSplit(parent, a125: string)
        --[[
          name: fillSplit
          line: 315
          upvalues:
            rarityShares (copy, index: 1)
            data (copy, index: 2)
            ui (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            colors (copy, index: 5)
            theme (copy, index: 6)
            label (copy, index: 7)
            fonts (copy, index: 8)
        ]]
        local v126 = rarityShares(a125)

        for layoutOrder, rarity in data.RARITIES do
            if v126[rarity.id] then
                local text
                local parent2 = ui.new("Frame", {Name = rarity.id, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 26), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, LayoutOrder = layoutOrder, ui.Corner(theme.Radius.Pill), ui.Padding(0, 10, 0, 8), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
                ui.new("Frame", {Name = "Dot", Size = udim2FromOffset(10, 10), BackgroundColor3 = rarity.color, LayoutOrder = 1, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
                label({Name = "Name", TextSize = 12, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = rarity.name, TextColor3 = rarity.color, Parent = parent2})
                local v131 = {Name = "Pct", AutoLocalize = false, TextSize = 13, LayoutOrder = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1)}
                local v132 = v126[rarity.id] * 100

                if not (math.abs(v132 - math.floor(v132 + 0.5)) < 0.05) then
                    text = string.format("%.1f%%", v132)
                else
                    text = string.format("%d%%", (math.floor(v132 + 0.5)))
                end

                v131.Text = text
                v131.FontFace = fonts.Display
                v131.Parent = parent2
                label(v131)
            end
        end
    end

    fillSplit(ui3, "frontier")
    local v133 = label({Name = "Collected", AutoLocalize = false, RichText = true, Text = "", TextSize = 13, TextColor3 = colors.TextDim, Parent = crateCard.card})
    local parent8 = ui.new("Frame", {Name = "Pips", (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = crateCard.card})
    local values = table.clone(crate.skins)

    table.sort(
        values,
        function(left, right)
            --[[
              line: 346
              upvalues:
                data (copy, index: 1)
            ]]
            local v138 = data.Get(left)
            local v139 = data.Get(right)
            local rank = data.Rarity(v138.rarity).rank
            local rank2 = data.Rarity(v139.rarity).rank

            if rank ~= rank2 then
                return rank2 < rank
            end

            return v138.name < v139.name
        end
    )

    local v142 = {}

    for layoutOrder, name in values do
        do
            local v145 = data.Rarity(data.Get(name).rarity)
            v142[name] = ui.new("Frame", {Name = name, Size = udim2FromOffset(14, 8), BackgroundColor3 = v145.color, LayoutOrder = layoutOrder, ui.Corner(theme.Radius.Pill), (ui.Stroke(v145.color, 1, 0.3)), Parent = parent8})
        end
    end

    local parent9 = ui.new("Frame", {Name = "Buttons", (ui.List(Enum.FillDirection.Horizontal, 12, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = crateCard.card})
    local v147 = ui.Button({Name = "Odds", Text = "VIEW ODDS", TextSize = 17, Style = "Dark", LayoutOrder = 1, Size = udim2FromOffset(150, 54), Parent = parent9})
    v147.Instance.SelectionImageObject = selectionImageObject

    do
        local v148
        v9, v148 = keyButton({Name = "Open", Text = "OPEN", TextSize = 22, Style = "Success", LayoutOrder = 2, Sound = false, Size = udim2FromOffset(260, 54), Parent = parent9})
        v148.Set(crate.price)
    end

    local v149 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, ZIndex = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = UDim2.new(1, 50, 2.3, 0), ImageColor3 = colors.Success, Parent = v9.Instance})
    local crateCard2 = makeCrateCard(v31, true)
    crateCard2.kicker.Text = not v32 and "SIGNATURE CRATE"
        or string.format("SIGNATURE CRATE  ·  %d SKINS", #v31.skins)
    crateCard2.blurb.Text = "Tanqr's signature skins, hand-made by our artists."
    local shop = ui.Assets.Shop
    local imageColor3 = color3FromRGB(255, 70, 200)
    local color3 = color3FromRGB(70, 220, 255)
    crateCard2.kicker.TextColor3 = theme.Lighten(imageColor3, 0.3)
    ui.Image(shop.TanqrBackdrop, {Name = "Backdrop", ZIndex = 0, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, Parent = crateCard2.art})
    crateCard2.rays.ImageColor3 = imageColor3
    local v154 = ui.Image(shop.TanqrWordmark, {Name = "Mark", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, Parent = crateCard2.art})
    local v155 = ui.Image(shop.TanqrCrate, {Name = "Crate", ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = crateCard2.crateBox})
    local v156 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.56), Size = UDim2.fromScale(1.5, 1.2), ImageColor3 = imageColor3, Parent = crateCard2.crateBox})
    local v157 = ui.Image(shop.TanqrEmblem, {Name = "Seal", Rotation = -8, ZIndex = 4, AnchorPoint = Vector2.new(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = crateCard2.art})
    local pill = ui.Pill
    local v159 = v32 and "NEW" or "COMING SOON"
    local parent10 = pill(v159, color3FromRGB(205, 50, 175), {Name = "Soon", Height = 34, TextSize = 17, Transparency = 0, PadX = 16, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Parent = crateCard2.art})
    ui.Stroke(theme.Lighten(imageColor3, 0.45), 1.5, 0.2).Parent = parent10
    local scaleObj = ui.GetScaleObj(parent10, "Pulse")
    local v162 = {Name = "Line", TextSize = 15, TextWrapped = true, AutoLocalize = not v32, RichText = v32}

    if v32 then
        text = ""
    else
        text = "Coming in a future update. Save your keys!"
    end

    v162.Text = text
    v162.FontFace = fonts.SemiBold
    v162.TextColor3 = if v32 then colors.TextDim else theme.Lighten(v31.accent, 0.35)
    v162.Parent = crateCard2.card
    local v163 = label(v162)
    local ui4 = ui.new("Frame", {Name = "Split", Visible = v32, (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = crateCard2.card})

    if v32 then
        fillSplit(ui4, "tanqr")
    end

    local parent11 = ui.new("Frame", {Name = "Buttons", (ui.List(Enum.FillDirection.Horizontal, 12, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = crateCard2.card})

    if v32 then
        v11 = ui.Button({Name = "Odds", Text = "VIEW ODDS", TextSize = 17, Style = "Dark", LayoutOrder = 1, Size = udim2FromOffset(150, 54), Parent = parent11})
        v11.Instance.SelectionImageObject = selectionImageObject

        do
            local v166
            v12, v166 = keyButton({Name = "Open", Text = "OPEN", TextSize = 22, Style = "Success", LayoutOrder = 2, Sound = false, Size = udim2FromOffset(260, 54), Parent = parent11})
            v166.Set(v31.price)
        end

        v13 = nil
    else
        v13 = ui.Button({Name = "Soon", Text = "COMING SOON", TextSize = 19, Style = "Dark", Enabled = false, Size = udim2FromOffset(260, 54), Icon = ui.Glyph("lock-closed", 20, colors.TextMuted), Parent = parent11})
        v13.Instance.SelectionImageObject = selectionImageObject
        v11, v12 = nil, nil
    end

    local ui5 = ui.new("Frame", {Name = "Sweep", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(-0.3, 0.5), Size = UDim2.new(0, 70, 2, 0), Rotation = 18, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.88, ZIndex = 5, (ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)}))), Parent = crateCard2.art})
    local ui6 = ui.new("Frame", {Name = "Fx", ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = udim2FromOffset(0, 0), Parent = crateCard2.art})
    local v169 = Fx.Pool(ui6, 24, 3)
    local v170 = nil

    local function layoutCrates(a172, a173, compact)
        --[[
          name: layoutCrates
          line: 435
          upvalues:
            crateCard (copy, index: 1)
            crateCard2 (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            parent5 (copy, index: 4)
            parent6 (copy, index: 5)
            ui3 (copy, index: 6)
            v133 (copy, index: 7)
            parent8 (copy, index: 8)
            v142 (copy, index: 9)
            parent9 (copy, index: 10)
            v147 (copy, index: 11)
            v9 (copy, index: 12)
            v154 (copy, index: 13)
            v157 (copy, index: 14)
            parent10 (copy, index: 15)
            v32 (copy, index: 16)
            ui4 (copy, index: 17)
            v163 (copy, index: 18)
            parent11 (copy, index: 19)
            v11 (ref,  index: 20)
            v12 (ref,  index: 21)
            v13 (ref,  index: 22)
            SkinArt (copy, index: 23)
            crate (copy, index: 24)
        ]]
        local v175
        local textSize
        local v177
        local v178
        local v179
        local v180 = compact and 14 or 20
        local flooredValue = math.floor((a172 - v180) * 0.57)
        local v182 = a172 - v180 - flooredValue

        if compact then
            v175 = 12
        else
            v175 = 18
        end

        local v183 = compact and 48 or 54
        local v184 = compact and 15 or 18
        local v185 = compact and 27 or 36
        local v186 = compact and 18 or 22
        local v187 = compact and 24 or 26
        local v188 = compact and 12 or 14
        local v189 = a173 - v175 - v183
        local v190 = compact and 12 or 18
        local v191 = v189 - v190 - v188
        local v192 = compact and 6 or 10
        local v193 = v191 - v192 - v187
        local v194 = compact and 6 or 10
        local v195 = v193 - v194 - v186
        local v196 = v195 - v185
        local v197 = v196 - v184
        local v198 = compact and 8 or 14
        local v199 = v197 - v198 - v175

        for _, v201 in {{crateCard, 0, flooredValue}, {crateCard2, flooredValue + v180, v182}} do
            local v202 = v201[1]
            local v203 = v201[2]
            local v204 = v201[3]
            v202.card.Position = udim2FromOffset(v203, 0)
            v202.card.Size = udim2FromOffset(v204, a173)
            v202.art.Position = udim2FromOffset(v175, v175)
            v202.art.Size = udim2FromOffset(v204 - (v175 * 2), v199)
            v202.kicker.Position = udim2FromOffset(v175 + 2, v197)
            v202.kicker.Size = udim2FromOffset(v204 - (v175 * 2), v184 - 2)
            v202.kicker.TextSize = compact and 12 or 13
            v202.name.Position = udim2FromOffset(v175, v196)
            v202.name.Size = udim2FromOffset(v204 - (v175 * 2), v185)
            v202.name.TextSize = compact and 24 or 30
            v202.blurb.Position = udim2FromOffset(v175 + 1, v195)
            v202.blurb.Size = udim2FromOffset(v204 - (v175 * 2), v186)
            v202.blurb.TextSize = compact and 13 or 15
            v202.blurb.TextTruncate = Enum.TextTruncate.AtEnd
            v202.rays.Size = udim2FromOffset(v199 * 2.4, v199 * 2.4)
        end

        local v205 = flooredValue - v175 * 2
        local size = math.floor((math.min(v199 * 0.74, v205 * 0.4)))
        crateCard.crateBox.Position = UDim2.fromOffset(math.floor(v205 * 0.27), (math.floor(v199 * 0.52)))
        crateCard.crateBox.Size = udim2FromOffset(size, size)
        crateCard.rays.Position = crateCard.crateBox.Position
        parent5.Position = UDim2.fromOffset(math.floor(v205 * 0.71), (math.floor(v199 * 0.5)))
        parent5.Size = udim2FromOffset(math.floor(v205 * 0.5), (math.floor(v199 * 0.9)))

        if compact then
            textSize = 18
        else
            textSize = 24
        end

        parent6.TextSize = textSize
        ui3.Position = udim2FromOffset(v175, v193)
        ui3.Size = udim2FromOffset(flooredValue - (v175 * 2), v187)
        v133.Position = udim2FromOffset(v175 + 1, v191)
        v133.Size = udim2FromOffset(160, v188)
        v133.TextSize = compact and 12 or 13
        local v207 = compact and 118 or 140
        parent8.Position = udim2FromOffset(v175 + v207, v191 + math.floor((v188 - 8) / 2))
        parent8.Size = udim2FromOffset((flooredValue - (v175 * 2)) - v207, 8)
        local clampedValue = math.clamp(math.floor((((flooredValue - (v175 * 2)) - v207) - 60) / 16), 8, 18)

        for _, v210 in v142 do
            local v211 = compact and 6 or 8
            v210.Size = udim2FromOffset(clampedValue, v211)
        end

        parent9.Position = udim2FromOffset(v175, v189)
        parent9.Size = udim2FromOffset(flooredValue - (v175 * 2), v183)
        local instance = v147.Instance
        local v213 = compact and 136 or 160
        instance.Size = udim2FromOffset(v213, v183)
        local instance2 = v9.Instance
        local v215 = flooredValue - v175 * 2
        local v216 = compact and 148 or 172
        instance2.Size = udim2FromOffset(math.min(v215 - v216, 320), v183)
        local v217 = v182 - v175 * 2

        if compact then
            v177 = 22
        else
            v177 = 30
        end

        local v218 = compact and 14 or 17
        local v219 = v177 + v218
        local flooredValue2 = math.floor((math.min(v217 * 0.88, v199 * 1.05)))
        local flooredValue3 = math.floor((flooredValue2 * 280) / 1024)

        if compact then
            v178 = 6
        else
            v178 = 12
        end

        local v222 = v219 + v178
        v154.Position = UDim2.fromOffset(math.floor(v217 / 2), (math.floor(v222 + (flooredValue3 / 2))))
        v154.Size = udim2FromOffset(flooredValue2, flooredValue3)
        local v223 = v222 + flooredValue3 * 0.8
        local flooredValue4 = math.floor((math.min(((v199 - 8) - v223) / 0.78, v217 * 0.66)))
        crateCard2.crateBox.Position = UDim2.fromOffset(math.floor(v217 / 2), (math.floor(v223 + (flooredValue4 * 0.39))))
        crateCard2.crateBox.Size = udim2FromOffset(flooredValue4, flooredValue4)
        crateCard2.rays.Position = crateCard2.crateBox.Position
        local flooredValue5 = math.floor((math.clamp(v199 * 0.2, 40, 76)))
        local newUDim2 = UDim2.new

        if compact then
            v179 = 8
        else
            v179 = 12
        end

        local v227 = -v179
        local v228 = compact and 8 or 12
        v157.Position = newUDim2(1, v227, 1, -v228)
        v157.Size = udim2FromOffset(flooredValue5, flooredValue5)
        local newUDim22 = UDim2.new
        local v230 = compact and 22 or 30
        parent10.Position = newUDim22(0.5, 0, 0, v230)
        parent10:FindFirstChild("Text").TextSize = compact and 15 or 17
        local v231 = compact and 28 or 34
        parent10.Size = udim2FromOffset(0, v231)

        if v32 then
            ui4.Position = udim2FromOffset(v175, v193)
            ui4.Size = udim2FromOffset(v182 - (v175 * 2), v187)
            v163.Position = udim2FromOffset(v175 + 1, v191)
            v163.Size = udim2FromOffset(v182 - (v175 * 2), v188)
            v163.TextSize = compact and 12 or 13
        else
            v163.Position = udim2FromOffset(v175 + 1, v193)
            v163.Size = udim2FromOffset(v182 - (v175 * 2), (v187 + v188) + 10)
            v163.TextSize = compact and 13 or 15
        end

        v163.TextYAlignment = Enum.TextYAlignment.Center
        parent11.Position = udim2FromOffset(v175, v189)
        parent11.Size = udim2FromOffset(v182 - (v175 * 2), v183)

        if v11 then
            local v232 = compact and 112 or 150
            v11.Instance.Size = udim2FromOffset(v232, v183)
            v12.Instance.Size = udim2FromOffset(((v182 - (v175 * 2)) - v232) - 12, v183)
        else
            v13.Instance.Size = udim2FromOffset(v182 - (v175 * 2), v183)
        end

        if crateCard.crate then
            crateCard.crate.Frame:Destroy()
        end

        crateCard.crate = SkinArt.Crate({ZIndex = 2, Crate = crate, Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = crateCard.crateBox})
    end

    local valueKey = 0
    local value2 = nil

    local function showPreview(skin, a237)
        --[[
          name: showPreview
          line: 547
          upvalues:
            data (copy, index: 1)
            value2 (ref,  index: 2)
            weaponIcon (copy, index: 3)
            ui2 (copy, index: 4)
            v106 (copy, index: 5)
            parent6 (copy, index: 6)
            v110 (ref,  index: 7)
            SkinArt (copy, index: 8)
            parent7 (copy, index: 9)
            v111 (copy, index: 10)
            weaponInfo (copy, index: 11)
            values (copy, index: 12)
            valueKey (ref,  index: 13)
            ui (copy, index: 14)
            parent5 (copy, index: 15)
            udim2FromOffset (copy, index: 16)
        ]]
        local v238 = data.Get(skin)
        if not v238 then
            return
        end

        value2 = skin
        local v239 = data.Rarity(v238.rarity)

        local function apply()
            --[[
              name: apply
              line: 554
              upvalues:
                weaponIcon (copy, index: 1)
                ui2 (copy, index: 2)
                v238 (copy, index: 3)
                skin (copy, index: 4)
                v239 (copy, index: 5)
                v106 (copy, index: 6)
                parent6 (copy, index: 7)
                v110 (ref,  index: 8)
                SkinArt (copy, index: 9)
                parent7 (copy, index: 10)
                v111 (copy, index: 11)
                weaponInfo (copy, index: 12)
            ]]
            weaponIcon.Set(ui2, v238.weapon, {spin = true, glow = false, outline = true, outlineScale = 1.03, outlineTransparency = 0.45, skin = skin, outlineColor = v239.color:Lerp(Color3.new(1, 1, 1), 0.4)})
            v106.ImageColor3 = v239.color
            parent6.Text = string.upper(v238.name)

            if v110 then
                v110:Destroy()
            end

            v110 = SkinArt.RarityPill(v238.rarity, {Height = 20, TextSize = 11, PadX = 8, LayoutOrder = 1, ZIndex = 2, Parent = parent7})
            v111.Text = string.upper(weaponInfo.Name(v238.weapon))
        end

        task.spawn(
            function()
                --[[
                  line: 566
                  upvalues:
                    weaponIcon (copy, index: 1)
                    v238 (copy, index: 2)
                    skin (copy, index: 3)
                    value2 (ref,  index: 4)
                    data (copy, index: 5)
                    values (copy, index: 6)
                    valueKey (ref,  index: 7)
                    a237 (copy, index: 8)
                    apply (copy, index: 9)
                    ui (copy, index: 10)
                    parent5 (copy, index: 11)
                    udim2FromOffset (copy, index: 12)
                ]]
                weaponIcon.Preload(v238.weapon, skin, 4)

                if value2 ~= skin then
                    return
                elseif const v241 = data.Get(values[(valueKey % #values) + 1]) then
                    weaponIcon.Preload(v241.weapon, v241.id, 0)
                end

                if a237 then
                    apply()
                    ui.ResetFade(parent5)

                    return
                end

                ui.Tween(parent5, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = parent5.Position - udim2FromOffset(16, 0)})
                ui.FadeOut(parent5, TweenInfo.new(0.16))
                task.wait(0.17)

                if value2 ~= skin then
                    return
                end

                local v242 = parent5.Position + udim2FromOffset(16, 0)
                ui.Unfade(parent5)
                apply()
                ui.ResetFade(parent5)
                ui.SlideIn(parent5, Vector2.new(22, 0), TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), v242)
                ui.FadeIn(parent5, TweenInfo.new(0.22))
            end
        )
    end

    do
        local function nextPreview(a244)
            --[[
              name: nextPreview
              line: 595
              upvalues:
                valueKey (ref,  index: 1)
                values (copy, index: 2)
                showPreview (copy, index: 3)
            ]]
            valueKey = (valueKey % #values) + 1
            showPreview(values[valueKey], a244)
        end
    end

    local ancestor = ui.new("TextButton", {Name = "Odds", BackgroundTransparency = 0.35, Visible = false, Selectable = false, ZIndex = 20, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = v33.Body})
    ui.Corner(UDim.new(0, 16)).Parent = ancestor
    local parent12 = ui.Panel({Name = "Card", BackgroundTransparency = 0, StrokeTransparency = 0.6, ZIndex = 21, Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(600, 560), Radius = UDim.new(0, 16), StrokeColor = crate.accent, Parent = ancestor})
    local scaleObj2 = ui.GetScaleObj(parent12, "FitScale")
    local v248 = crate
    local v249 = label({Name = "Title", Text = "FRONTIER CRATE ODDS", TextSize = 26, ZIndex = 22, Position = udim2FromOffset(24, 18), Size = UDim2.new(1, -90, 0, 30), FontFace = fonts.Display, Parent = parent12})
    label({Name = "Sub", Text = "The exact chance of every skin, each time you open one.", TextSize = 14, ZIndex = 22, Position = udim2FromOffset(24, 50), Size = UDim2.new(1, -48, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = parent12})
    local v250 = ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", ZIndex = 23, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = udim2FromOffset(44, 44), Color = colors.Raised, HoverColor = colors.Danger, Parent = parent12})
    v250.SelectionImageObject = selectionImageObject
    local parent13 = ui.new("ScrollingFrame", {Name = "List", Position = udim2FromOffset(24, 80), Size = UDim2.new(1, -40, 1, -212), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 4, ScrollBarImageColor3 = colors.TextMuted, ZIndex = 22, (ui.List(Enum.FillDirection.Vertical, 2, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top)), Parent = parent12})

    do
        local function refund(a253)
            --[[
              name: refund
              line: 633
              upvalues:
                data (copy, index: 1)
            ]]
            return data.Rarity(a253).refund
        end
    end

    label(
        {
            Name = "Note",
            TextSize = 13,
            TextWrapped = true,
            ZIndex = 22,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 24, 1, -76),
            Size = UDim2.new(1, -48, 0, 44),
            Text = string.format("Each open rolls a rarity first, then one of its skins evenly. A duplicate gives keys back: Common +%d · Rare +%d · Legendary +%d · Mythical +%d.", data.Rarity("common").refund, data.Rarity("rare").refund, data.Rarity("legendary").refund, data.Rarity("mythical").refund),
            FontFace = fonts.SemiBold,
            TextColor3 = colors.TextMuted,
            TextYAlignment = Enum.TextYAlignment.Top,
            Parent = parent12
        }
    )
    local v254, v255 = keyButton({Name = "Open", Text = "OPEN", TextSize = 20, Style = "Success", ZIndex = 23, Sound = false, Size = udim2FromOffset(260, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Parent = parent12})
    v255.Set(crate.price)

    local function buildOdds()
        --[[
          name: buildOdds
          line: 655
          upvalues:
            parent13 (copy, index: 1)
            data (copy, index: 2)
            v248 (ref,  index: 3)
            rarityShares (copy, index: 4)
            ui (copy, index: 5)
            udim2FromOffset (copy, index: 6)
            label (copy, index: 7)
            fonts (copy, index: 8)
            skins (copy, index: 9)
            weaponInfo (copy, index: 10)
            colors (copy, index: 11)
            theme (copy, index: 12)
        ]]
        local compare = function(left, right)
            --[[
              line: 674
            ]]
            return left.name < right.name
        end

        for _, child in parent13:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local v262 = data.Odds(v248.id)
        local v263 = rarityShares(v248.id)
        local layoutOrder = 0
        local layoutOrder2

        for rarityKey = #data.RARITIES, 1, -1 do
            local rarity = data.RARITIES[rarityKey]
            local v268 = {}

            for _, skin in v248.skins do
                local v271 = data.Get(skin)

                if v271 and v271.rarity == rarity.id then
                    table.insert(v268, v271)
                end
            end

            if 0 < #v268 then
                local text
                table.sort(v268, compare)
                layoutOrder2 = layoutOrder + 1
                local parent = ui.new("Frame", {ZIndex = 22, Name = "Head_" .. rarity.id, Size = UDim2.new(1, -8, 0, 34), LayoutOrder = layoutOrder2, Parent = parent13})
                ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -7), Size = udim2FromOffset(4, 16), BackgroundColor3 = rarity.color, ZIndex = 22, (ui.Corner(2)), Parent = parent})
                label({Name = "Name", TextSize = 17, ZIndex = 22, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -4), Size = UDim2.new(1, -120, 0, 22), Text = rarity.name, FontFace = fonts.Display, TextColor3 = rarity.color, Parent = parent})
                local v274 = {Name = "Total", AutoLocalize = false, TextSize = 17, ZIndex = 22, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, -4), Size = udim2FromOffset(110, 22)}
                local v275 = (v263[rarity.id] or 0) * 100

                if not (math.abs(v275 - math.floor(v275 + 0.5)) < 0.05) then
                    text = string.format("%.1f%%", v275)
                else
                    text = string.format("%d%%", (math.floor(v275 + 0.5)))
                end

                v274.Text = text
                v274.FontFace = fonts.Display
                v274.TextColor3 = rarity.color
                v274.TextXAlignment = Enum.TextXAlignment.Right
                v274.Parent = parent
                label(v274)
                layoutOrder = layoutOrder2

                for _, v277 in v268 do
                    layoutOrder += 1
                    local parent2 = ui.new("Frame", {ZIndex = 22, Name = v277.id, Size = UDim2.new(1, -8, 0, 30), LayoutOrder = layoutOrder, Parent = parent13})
                    local v279 = skins.Owns(v277.id)
                    local parent3 = ui.new("Frame", {Name = "Left", Size = UDim2.new(1, -110, 1, 0), ZIndex = 22, ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center), (ui.Padding(0, 0, 0, 12)), Parent = parent2})
                    label({Name = "Skin", AutoLocalize = false, TextSize = 16, LayoutOrder = 1, ZIndex = 22, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = v277.name, FontFace = fonts.Bold, Parent = parent3})
                    label({Name = "Weapon", TextSize = 12, LayoutOrder = 2, ZIndex = 22, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = string.upper(weaponInfo.Name(v277.weapon)), TextColor3 = colors.TextMuted, Parent = parent3})

                    if v279 then
                        ui.Pill("OWNED", colors.Success, {Height = 18, TextSize = 10, PadX = 7, Transparency = 0.15, LayoutOrder = 3, ZIndex = 22, Parent = parent3})
                    end

                    local v281 = {Name = "Chance", AutoLocalize = false, TextSize = 16, ZIndex = 22, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = udim2FromOffset(110, 30)}
                    local v282 = (v262[v277.id] or 0) * 100
                    v281.Text = string.format("%." .. 2 .. "f%%", v282)
                    v281.FontFace = fonts.Display
                    v281.TextColor3 = theme.Lighten(rarity.color, 0.1)
                    v281.TextXAlignment = Enum.TextXAlignment.Right
                    v281.Parent = parent2
                    label(v281)
                    ui.new("Frame", {BackgroundTransparency = 0.94, ZIndex = 22, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = colors.Text, Parent = parent2})
                end
            end
        end
    end

    local function openOdds(a284)
        --[[
          name: openOdds
          line: 705
          upvalues:
            v248 (ref,  index: 1)
            crate (copy, index: 2)
            v249 (copy, index: 3)
            parent12 (copy, index: 4)
            v255 (copy, index: 5)
            v254 (copy, index: 6)
            skins (copy, index: 7)
            buildOdds (copy, index: 8)
            v33 (copy, index: 9)
            udim2FromOffset (copy, index: 10)
            scaleObj2 (copy, index: 11)
            ancestor (copy, index: 12)
            ui (copy, index: 13)
            theme (copy, index: 14)
            a8 (copy, index: 15)
            guiService (copy, index: 16)
        ]]
        local style
        v248 = a284 or crate
        v249.Text = v248.name .. " ODDS"

        if const uiStroke = parent12:FindFirstChildOfClass("UIStroke") then
            uiStroke.Color = v248.accent
        end

        v255.Set(v248.price)
        local v287 = skins.Keys()

        if v248.price <= v287 then
            style = "Success"
            style = v33
        else
            style = "Dark"
            style = v33
        end

        v254:SetStyle(style)
        buildOdds()
        local v288 = math.min(560, (math.floor(style.Holder.Size.Y.Offset - 40)))
        parent12.Size = udim2FromOffset(600, v288)
        scaleObj2.Scale = math.min(1, (style.Holder.Size.X.Offset - 40) / 600)
        ancestor.Visible = true
        ancestor.BackgroundTransparency = 1
        ui.Tween(ancestor, theme.Tween.Smooth, {BackgroundTransparency = 0.35})
        ui.SlideIn(parent12, Vector2.new(0, 24), theme.Tween.Pop, UDim2.fromScale(0.5, 0.5))
        a8.Sounds.Play("Open")

        if ui.Gamepad then
            guiService.SelectedObject = v254.Instance
        end
    end

    local function closeOdds()
        --[[
          name: closeOdds
          line: 727
          upvalues:
            ancestor (copy, index: 1)
            guiService (copy, index: 2)
            v248 (ref,  index: 3)
            v31 (copy, index: 4)
            v11 (ref,  index: 5)
            v147 (copy, index: 6)
        ]]
        if not ancestor.Visible then
            return
        end

        ancestor.Visible = false
        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(ancestor) then
            guiService.SelectedObject = if v248 == v31 and v11 then v11.Instance else v147.Instance
        end
    end

    v147.Activated:Connect(
        function()
            --[[
              line: 737
              upvalues:
                openOdds (copy, index: 1)
                crate (copy, index: 2)
            ]]
            openOdds(crate)
        end
    )

    if v11 then
        v11.Activated:Connect(
            function()
                --[[
                  line: 741
                  upvalues:
                    openOdds (copy, index: 1)
                    v31 (copy, index: 2)
                ]]
                openOdds(v31)
            end
        )
    end

    v250.Activated:Connect(closeOdds)
    ancestor.Activated:Connect(closeOdds)
    local page2 = v54.Daily.page
    local v292 = label({Name = "Head", Text = "TODAY'S SKINS", TextSize = 20, FontFace = fonts.Display, Parent = page2})
    local v293 = label({Name = "Sub", Text = "Three skins a day. Mythicals only come from crates.", TextSize = 14, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = page2})
    local v294 = {}

    for index = 1, data.DAILY_COUNT do
        do
            local v296 = ui.Panel({BackgroundTransparency = 0.04, Name = "Card" .. index, Radius = UDim.new(0, 16), Parent = page2})
            local ui7 = ui.new("Frame", {Name = "Art", BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (ui.Corner(12)), Parent = v296})
            local artGrad = ui.Gradient(colors.Panel, colors.Bg, 115)
            artGrad.Parent = ui7
            local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = UDim2.fromScale(1.2, 1.3), Parent = ui7})
            local icon = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = UDim2.fromScale(0.9, 0.8), Parent = ui7})
            local pillHolder = ui.new("Frame", {Name = "Rarity", ZIndex = 3, Position = udim2FromOffset(10, 10), Size = udim2FromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, Parent = ui7})
            local owned = ui.Pill("OWNED", colors.Success, {Name = "Owned", Height = 22, TextSize = 12, Transparency = 0.05, ZIndex = 3, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Parent = ui7})
            local name = label({Name = "SkinName", AutoLocalize = false, Text = "", TextSize = 26, FontFace = fonts.Display, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v296})
            local weapon = label({Name = "Weapon", Text = "", TextSize = 13, TextColor3 = colors.TextMuted, Parent = v296})
            local button, price = keyButton({Name = "Buy", Text = "BUY", TextSize = 20, Style = "Success", Sound = false, Size = udim2FromOffset(200, 52), Parent = v296})
            local flash = ui.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Text, BackgroundTransparency = 1, ZIndex = 6, (ui.Corner(16)), Parent = v296})
            local fxLayer = ui.new("Frame", {Name = "Fx", ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.3), Size = udim2FromOffset(0, 0), Parent = v296})
            v294[index] = {skin = nil, confirmUntil = 0, busy = false, holder = v296, grad = v296:FindFirstChildOfClass("UIGradient"), stroke = v296:FindFirstChildOfClass("UIStroke"), art = ui7, artGrad = artGrad, glow = glow, icon = icon, pillHolder = pillHolder, owned = owned, name = name, weapon = weapon, button = button, price = price, flash = flash, fxLayer = fxLayer, fx = Fx.Pool(fxLayer, 30, 7)}
        end
    end

    local function layoutDaily(a310, a311, compact)
        --[[
          name: layoutDaily
          line: 811
          upvalues:
            v292 (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            v293 (copy, index: 3)
            v294 (copy, index: 4)
        ]]
        local v313
        local v314
        local v315 = compact and 40 or 52
        v292.Position = udim2FromOffset(2, 0)
        v292.Size = udim2FromOffset(a310, 24)
        v292.TextSize = compact and 18 or 20

        if compact then
            v313 = 21
            v313 = udim2FromOffset
        else
            v313 = 26
            v313 = udim2FromOffset
        end

        v293.Position = udim2FromOffset(2, v313)
        v293.Size = v313(a310, 18)
        v293.TextSize = compact and 12 or 14
        local v316 = compact and 12 or 16
        local length = #v294
        local flooredValue = math.floor((a310 - (v316 * (length - 1))) / length)
        local v319 = a311 - v315

        if compact then
            v314 = 10
        else
            v314 = 14
        end

        for v320, v321 in v294 do
            local v322
            local v323
            v321.holder.Position = udim2FromOffset((v320 - 1) * (flooredValue + v316), v315)
            v321.holder.Size = udim2FromOffset(flooredValue, v319)
            local v324 = compact and 46 or 54
            local v325 = v319 - (v314 * 2) - v324

            if compact then
                v322 = 52
                v313 = v314
            else
                v322 = 70
                v313 = v314
            end

            local v326 = v325 - v322
            v321.art.Position = udim2FromOffset(v313, v313)
            v321.art.Size = udim2FromOffset(flooredValue - (v313 * 2), v326)
            local v327 = v313 + v326
            local v328 = compact and 6 or 10
            local v329 = v327 + v328
            v321.name.Position = udim2FromOffset(v314 + 2, v329)
            local name = v321.name
            local v331 = flooredValue - v314 * 2
            local v332 = compact and 24 or 30
            name.Size = udim2FromOffset(v331, v332)
            v321.name.TextSize = compact and 21 or 26

            if compact then
                v323 = 24
                v313 = v314
            else
                v323 = 32
                v313 = v314
            end

            v329 += v323
            v321.weapon.Position = udim2FromOffset(v313 + 2, v329)
            v321.weapon.Size = udim2FromOffset(flooredValue - (v313 * 2), 16)
            v321.weapon.TextSize = compact and 12 or 13
            v321.button.Instance.Position = udim2FromOffset(v314, (v319 - v314) - v324)
            v321.button.Instance.Size = udim2FromOffset(flooredValue - (v314 * 2), v324)
            v321.button.Label.TextSize = compact and 18 or 20
        end
    end

    local function paintDaily()
        --[[
          name: paintDaily
          line: 844
          upvalues:
            skins (copy, index: 1)
            v294 (copy, index: 2)
            data (copy, index: 3)
            weaponIcon (copy, index: 4)
            SkinArt (copy, index: 5)
            weaponInfo (copy, index: 6)
            colors (copy, index: 7)
        ]]
        local v334 = skins.Daily()

        for itemKey, v336 in v294 do
            local skin = v334.items[itemKey]
            local v338 = data.Get(skin)
            v336.holder.Visible = v338 ~= nil

            if v338 then
                local v339 = data.Rarity(v338.rarity)

                if v336.skin ~= skin then
                    v336.skin = skin
                    v336.confirmUntil = 0
                    weaponIcon.Set(v336.icon, v338.weapon, {spin = true, glow = false, outline = true, outlineScale = 1.03, outlineTransparency = 0.5, skin = skin, outlineColor = v339.color:Lerp(Color3.new(1, 1, 1), 0.4)})

                    for _, child in v336.pillHolder:GetChildren() do
                        child:Destroy()
                    end

                    SkinArt.RarityPill(v338.rarity, {Height = 22, TextSize = 12, Parent = v336.pillHolder})
                    v336.name.Text = string.upper(v338.name)
                    v336.weapon.Text = string.upper(weaponInfo.Name(v338.weapon))
                    v336.price.Set(data.DailyPrice(skin))
                end

                v336.artGrad.Color = ColorSequence.new(v339.color:Lerp(colors.Panel, 0.68), colors.Bg:Lerp(v339.color, 0.06))
                v336.glow.ImageColor3 = v339.color
                v336.grad.Color = ColorSequence.new(v339.color:Lerp(colors.Panel, 0.88), colors.PanelLo)
                v336.stroke.Color = v339.color
                v336.stroke.Transparency = 0.6
                local visible = skins.Owns(skin)
                v336.owned.Visible = visible
                local v343 = data.DailyPrice(skin)
                local button = v336.button

                if visible then
                    local v345 = skins.Equipped(v338.weapon) == skin
                    local text = v345 and "EQUIPPED" or "EQUIP"
                    button:SetText(text)
                    button:SetStyle("Primary")
                    local enabled = not v345 and not v336.busy
                    button:SetEnabled(enabled)
                    v336.price.Frame.Visible = false
                else
                    local timestamp = os.clock()

                    if timestamp < v336.confirmUntil then
                        button:SetText("CONFIRM")
                        button:SetStyle("Primary")
                        button:SetEnabled(not v336.busy)
                        v336.price.Frame.Visible = true
                    else
                        button:SetText("BUY")
                        local style = not (v343 <= skins.Keys()) and "Dark" or "Success"
                        button:SetStyle(style)
                        button:SetEnabled(not v336.busy)
                        v336.price.Frame.Visible = true
                    end
                end
            end
        end
    end

    do
        local function celebrate(a351, rarity)
            --[[
              name: celebrate
              line: 894
              upvalues:
                data (copy, index: 1)
                ui (copy, index: 2)
                theme (copy, index: 3)
                a8 (copy, index: 4)
            ]]
            local v353 = data.Rarity(rarity)
            a351.flash.BackgroundColor3 = v353.color
            a351.flash.BackgroundTransparency = 0.6
            local v354 = {BackgroundTransparency = 1}
            ui.Tween(a351.flash, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v354)
            local fx = a351.fx
            local v356 = ui.Touch and 16 or 26
            fx:Burst(v356, {mode = "box", speed = 420, sparkLen = 90, size = 16, life = 0.8, box = Vector2.new(a351.holder.Size.X.Offset * 0.6, 80), colors = {v353.color, theme.Lighten(v353.color, 0.3)}, white = theme.Lighten(v353.color, 0.5)})
            ui.Pop(a351.icon, 0.7, theme.Tween.Slam)
            a8.Sounds.Play("Unlock")
        end

        for _, v358 in v294 do
            v358.button.Activated:Connect(
                function()
                    --[[
                      line: 904
                      upvalues:
                        v358 (copy, index: 1)
                        data (copy, index: 2)
                        skins (copy, index: 3)
                        paintDaily (copy, index: 4)
                        a8 (copy, index: 5)
                        ui (copy, index: 6)
                        needKeys (copy, index: 7)
                        showTab (copy, index: 8)
                        celebrate (copy, index: 9)
                    ]]
                    local skin = v358.skin
                    local v360 = data.Get(skin)

                    if v360 and not v358.busy then
                        if skins.Owns(skin) then
                            v358.busy = true
                            paintDaily()
                            local v361, v362 = skins.Equip(v360.weapon, skin)
                            v358.busy = false

                            if v361 then
                                a8.Sounds.Play("Equip")
                            else
                                a8.Sounds.Play("Error")
                                ui.Shake(v358.button.Instance, 6)
                                a8.Toast(v362 or "Couldn't equip that", "error")
                            end

                            paintDaily()
                        else
                            local v363 = data.DailyPrice(skin)

                            if skins.Keys() < v363 then
                                needKeys(v358.button.Instance, v363)

                                if skins.CanBuyKeys() then
                                    task.delay(0.35, showTab, "Keys")
                                end
                            else
                                local timestamp = os.clock()

                                if v358.confirmUntil <= timestamp then
                                    a8.Sounds.Play("Click")
                                    v358.confirmUntil = os.clock() + 3
                                    paintDaily()
                                    ui.Bump(v358.button.Instance, 0.06)
                                    task.delay(3.05, paintDaily)

                                    return
                                end

                                v358.confirmUntil = 0
                                v358.busy = true
                                paintDaily()
                                local v365, v366 = skins.Buy(skin)
                                v358.busy = false

                                if v365 then
                                    celebrate(v358, v360.rarity)
                                    a8.Toast(string.format("%s unlocked", string.upper(v360.name)), "success", true)
                                else
                                    a8.Sounds.Play("Error")
                                    ui.Shake(v358.button.Instance, 6)
                                    a8.Toast(tostring(v366), "error")
                                end

                                paintDaily()
                            end
                        end
                    end
                end
            )
        end
    end

    local page3 = v54.Keys.page
    local v368 = {}

    for v369, keyPack in data.KEY_PACKS do
        do
            local v371 = ui.Panel({BackgroundTransparency = 0.04, StrokeTransparency = 0.7, Name = keyPack.key, Radius = UDim.new(0, 16), TopColor = keyGold:Lerp(colors.Panel, 0.86), BottomColor = colors.PanelLo, StrokeColor = keyGold, Parent = page3})
            local ui8 = ui.new("Frame", {Name = "Art", BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, ui.Corner(12), (ui.Gradient(keyGold:Lerp(colors.Panel, 0.72), colors.Bg, 115)), Parent = v371})
            ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = UDim2.fromScale(1.1, 1.2), ImageColor3 = keyGold, ImageTransparency = 0.45 + ((4 - v369) * 0.08), Parent = ui8})
            local parent14 = ui.new("Frame", {Name = "Fan", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = UDim2.fromScale(0.9, 0.9), Parent = ui8})
            local v374 = ({1, 2, 3, 5})[v369] or v369
            local v375 = ({88, 92, 96, 100})[v369] or 96

            for index = 1, v374 do
                do
                    local v377 = index - (v374 + 1) / 2
                    local keyIcon = SkinArt.KeyIcon
                    local v379 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, v377 * 30, 0.5, math.abs(v377) * 8), ZIndex = index + 2, Parent = parent14}
                    keyIcon(v375, keyGold, v379).Rotation = v377 * 13
                end
            end

            do
                local ui9 = ui.new("Frame", {Name = "Tag", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 28), BackgroundColor3 = colors.Success, Visible = false, ZIndex = 5, ui.Stroke(colors.Void, 1.5, 0.3), ui.Corner(theme.Radius.Pill), (ui.Padding(0, 10, 0, 10)), Parent = v371})
                local tagText = ui.new("TextLabel", {Name = "Text", AutoLocalize = false, Text = "", TextSize = 14, ZIndex = 5, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = ui9})
                local amount = label({Name = "Amount", AutoLocalize = false, TextSize = 36, Text = ui.FormatNumber(keyPack.keys), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Center, Parent = v371})
                label({Name = "Word", Text = "KEYS", TextSize = 14, TextColor3 = keyGold, TextXAlignment = Enum.TextXAlignment.Center, Parent = v371})
                local button = ui.Button({Name = "Buy", Text = "", TextSize = 20, Style = "Success", Size = udim2FromOffset(200, 50), Parent = v371})
                button.Label.AutoLocalize = false
                button.Instance.SelectionImageObject = selectionImageObject
                v368[v369] = {holder = v371, keys = keyPack.keys, key = keyPack.key, art = ui8, tag = ui9, tagText = tagText, amount = amount, button = button}

                button.Activated:Connect(
                    function()
                        --[[
                          line: 1006
                          upvalues:
                            skins (copy, index: 1)
                            economy (copy, index: 2)
                            keyPack (copy, index: 3)
                        ]]
                        if not skins.CanBuyKeys() or economy.Pending(keyPack.key) then
                            return
                        end

                        economy.Buy(keyPack.key)
                    end
                )
            end
        end
    end

    local parent15 = ui.Panel({Name = "Earn", BackgroundTransparency = 0.1, Radius = UDim.new(0, 14), Parent = page3})
    local v385 = label({Name = "Title", Text = "EARN KEYS", TextSize = 18, FontFace = fonts.Display, Parent = parent15})
    local v386 = label({Name = "Sub", Text = "Keys open crates and buy skins in the daily shop.", TextSize = 13, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = parent15})

    local function earnTile(name: string, text: string, text2, text3: string)
        --[[
          name: earnTile
          line: 1017
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            parent15 (copy, index: 3)
            label (copy, index: 4)
            udim2FromOffset (copy, index: 5)
            SkinArt (copy, index: 6)
            fonts (copy, index: 7)
        ]]
        local parent = ui.new("Frame", {Name = name, BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, (ui.Corner(12)), Parent = parent15})
        label({Name = "Title", TextSize = 13, Position = udim2FromOffset(14, 10), Size = UDim2.new(1, -28, 0, 16), Text = text, TextColor3 = colors.TextDim, Parent = parent})
        local v393 = SkinArt.KeyAmount({Size = 24, Position = udim2FromOffset(14, 30), Parent = parent})
        v393.Label.Text = text2
        label({Name = "Sub", TextSize = 12, Position = udim2FromOffset(14, 60), Size = UDim2.new(1, -28, 0, 14), Text = text3, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = parent})

        return parent
    end

    local v394 = earnTile("Level", "EVERY LEVEL UP", "+" .. data.KEYS.levelUp, "Win or lose: XP from every match")
    local v395 = earnTile("FirstWin", "FIRST WIN OF THE DAY", "+" .. data.KEYS.firstWin, "Resets every day")
    local parent16 = ui.new("Frame", {Name = "Login", BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, (ui.Corner(12)), Parent = parent15})
    local v397 = label({Name = "Title", Text = "DAILY LOGIN", TextSize = 13, Position = udim2FromOffset(14, 10), Size = UDim2.new(1, -28, 0, 16), TextColor3 = colors.TextDim, Parent = parent16})
    local parent17 = ui.new("Frame", {Name = "Days", Position = udim2FromOffset(10, 32), Size = UDim2.new(1, -20, 1, -42), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent16})
    local v399 = {}

    for layoutOrder, value in data.KEYS.login do
        do
            local ui10 = ui.new("Frame", {Name = "Day" .. layoutOrder, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.3, LayoutOrder = layoutOrder, (ui.Corner(10)), Parent = parent17})
            local stroke = ui.Stroke(keyGold, 1.5, 1)
            stroke.Parent = ui10
            v399[layoutOrder] = {
                f = ui10,
                stroke = stroke,
                day = label({Name = "Day", AutoLocalize = false, Text = "", TextSize = 11, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 5), Size = UDim2.new(1, 0, 0, 13), TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Center, Parent = ui10}),
                amt = SkinArt.KeyAmount({Size = 16, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -6), Value = value, Parent = ui10}),
                check = ui.Icon("check", 16, colors.Success, {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 4), Parent = ui10})
            }
        end
    end

    local function paintLogin()
        --[[
          name: paintLogin
          line: 1048
          upvalues:
            state (copy, index: 1)
            data (copy, index: 2)
            skins (copy, index: 3)
            v399 (copy, index: 4)
            a8 (copy, index: 5)
            keyGold (copy, index: 6)
            colors (copy, index: 7)
        ]]
        local number
        local profile = state.Profile
        local cosmetics = type(profile) == "table" and profile.cosmetics or nil
        local login = cosmetics and type(cosmetics.login) == "table" and cosmetics.login or nil
        local v409 = false
        local v410 = data.Day(skins.Now())

        if login then
            number = tonumber(login.streak)

            if not number then
                v409 = true
            end
        else
            v409 = true
        end

        if v409 then
            number = 0
        end

        local loginLength = #data.KEYS.login
        local v412 = not (login ~= nil and login.day == v410 and (0 < number)) and 0
            or (number - 1) % loginLength + 1

        for v413, v414 in v399 do
            local visible = v413 <= v412
            local v416 = v413 == v412
            local day = v414.day
            local t = a8.Loc.T
            local v419 = v416 and "TODAY" or v413 == v412 + 1 and "TOMORROW" or string.format("DAY %d", v413)
            day.Text = t(v419)
            v414.day.TextColor3 = if v416 then keyGold else colors.TextMuted
            v414.stroke.Transparency = v416 and 0.1 or 1
            v414.f.BackgroundTransparency = visible and 0.15 or 0.45
            v414.check.Visible = visible
            v414.amt.Frame.Visible = true
        end
    end

    local function layoutKeys(a421, a422, compact)
        --[[
          name: layoutKeys
          line: 1069
          upvalues:
            skins (copy, index: 1)
            v368 (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            ui (copy, index: 4)
            parent15 (copy, index: 5)
            v385 (copy, index: 6)
            v386 (copy, index: 7)
            v394 (copy, index: 8)
            v395 (copy, index: 9)
            parent16 (copy, index: 10)
            v399 (copy, index: 11)
            v397 (copy, index: 12)
        ]]
        local v424
        local v425
        local visible = skins.CanBuyKeys()
        local v427 = compact and 12 or 16

        if visible then
            v424 = compact and 120 or 150
        else
            local v428 = compact and 170 or 196
            v424 = math.min(a422, v428)
        end

        local v429 = a422 - v424 - v427
        local length = #v368
        local flooredValue = math.floor((a421 - (v427 * (length - 1))) / length)

        if compact then
            v425 = 10
        else
            v425 = 14
        end

        local v432 = v425

        for v433, v434 in v368 do
            local v435
            v434.holder.Visible = visible
            v434.holder.Position = udim2FromOffset((v433 - 1) * (flooredValue + v427), 0)
            v434.holder.Size = udim2FromOffset(flooredValue, v429)
            local v436 = compact and 44 or 50
            local v437 = v429 - (v432 * 2) - v436
            local v438 = compact and 48 or 62
            local v439 = v437 - v438
            v434.art.Position = udim2FromOffset(v432, v432)
            v434.art.Size = udim2FromOffset(flooredValue - (v432 * 2), v439)
            local fan = v434.art:FindFirstChild("Fan")
            ui.GetScaleObj(fan, "Fit").Scale = math.clamp(math.min(v439 / 220, (flooredValue - (v432 * 2)) / 260), 0.45, 1.25)
            v434.amount.Position = udim2FromOffset(v432, (v432 + v439) + 4)
            local amount = v434.amount
            local v442 = flooredValue - v432 * 2

            if compact then
                v435 = 30
            else
                v435 = 40
            end

            amount.Size = udim2FromOffset(v442, v435)
            v434.amount.TextSize = compact and 28 or 36
            local word = v434.holder:FindFirstChild("Word")
            local v444 = v432 + v439
            local v445 = compact and 32 or 42
            word.Position = udim2FromOffset(v432, v444 + v445)
            word.Size = udim2FromOffset(flooredValue - (v432 * 2), 16)
            v434.button.Instance.Position = udim2FromOffset(v432, (v429 - v432) - v436)
            v434.button.Instance.Size = udim2FromOffset(flooredValue - (v432 * 2), v436)
            v434.tag.Position = UDim2.new(0.5, 0, 0, 0)
        end

        local v446 = if visible then v429 + v427 else math.floor((a422 - v424) / 2)
        parent15.Position = udim2FromOffset(0, v446)
        parent15.Size = udim2FromOffset(a421, v424)
        local v447 = compact and 12 or 16
        local v448 = compact and 8 or 12
        v385.Position = udim2FromOffset(v447, v448)
        v385.Size = udim2FromOffset(300, 22)
        local v449 = v447 + 120
        local v450 = compact and 10 or 15
        v386.Position = udim2FromOffset(v449, v450)
        v386.Size = udim2FromOffset((a421 - (v447 * 2)) - 120, 18)
        local v451 = compact and 36 or 44
        local v452 = v424 - v451 - v447
        local flooredValue2 = math.floor((a421 - (v447 * 2) - (v427 * 2)) * 0.22)
        v394.Position = udim2FromOffset(v447, v451)
        v394.Size = udim2FromOffset(flooredValue2, v452)
        v395.Position = udim2FromOffset((v447 + flooredValue2) + v427, v451)
        v395.Size = udim2FromOffset(flooredValue2, v452)
        local v454 = v447 + (flooredValue2 + v427) * 2
        parent16.Position = udim2FromOffset(v454, v451)
        parent16.Size = udim2FromOffset((a421 - v447) - v454, v452)
        local flooredValue3 = math.floor(((((a421 - v447) - v454) - 20) - ((#v399 - 1) * 6)) / #v399)

        for _, v457 in v399 do
            v457.f.Size = udim2FromOffset(flooredValue3, (math.clamp(v452 - 46, 40, 64)))
        end

        for _, v459 in {v394, v395} do
            local sub = v459:FindFirstChild("Sub")
            sub.Visible = 78 <= v452
        end

        v397.Size = UDim2.new(1, -28, 0, 16)
    end

    local function paintKeys()
        --[[
          name: paintKeys
          line: 1126
          upvalues:
            skins (copy, index: 1)
            v368 (copy, index: 2)
            economy (copy, index: 3)
            keyGold (copy, index: 4)
            a8 (copy, index: 5)
            colors (copy, index: 6)
            paintLogin (copy, index: 7)
        ]]
        local v462
        local v463
        local canBuyKeys = skins.CanBuyKeys()
        local v465 = 0
        v462, v463 = nil, nil

        for _, v467 in v368 do
            if const v468 = economy.Price(v467.key) then
                if not (0 < v468) then
                    continue
                end

                local v469 = v467.keys / v468
                v462 = v462 or v469

                if v465 + 1e-09 < v469 then
                    v465, v463 = v469, v467
                end
            end
        end

        for v470, v471 in v368 do
            local text
            local v473 = economy.Pending(v471.key)
            local button = v471.button

            if v473 then
                text = "…"
            else
                text = economy.PriceText(v471.key)
            end

            button:SetText(text)
            local button2 = v471.button
            local enabled = canBuyKeys and not v473
            button2:SetEnabled(enabled)
            local v477 = economy.Price(v471.key)
            local v478 = if v462 and v477 and 0 < v477 then math.floor(((((v471.keys / v477) / v462) - 1) * 100) + 0.5) else 0

            if v471 == v463 and 1 < v470 and 5 <= v478 then
                v471.tag.Visible = true
                v471.tag.BackgroundColor3 = keyGold
                v471.tagText.Text = a8.Loc.T("BEST VALUE")
                v471.tagText.TextColor3 = colors.TextDark
                v471.holder:FindFirstChildOfClass("UIStroke").Transparency = 0.25
            elseif not (5 <= v478) then
                v471.tag.Visible = false
                v471.holder:FindFirstChildOfClass("UIStroke").Transparency = 0.7
            else
                v471.tag.Visible = true
                v471.tag.BackgroundColor3 = colors.Success
                v471.tagText.Text = a8.Loc.T(string.format("+%d%% KEYS", v478))
                v471.tagText.TextColor3 = colors.Text
                v471.holder:FindFirstChildOfClass("UIStroke").Transparency = 0.7
            end
        end

        paintLogin()
    end

    v50.Visible = false

    local function paintHeader(a480)
        --[[
          name: paintHeader
          line: 1169
          upvalues:
            v49 (copy, index: 1)
            skins (copy, index: 2)
            v50 (copy, index: 3)
            parent (copy, index: 4)
            ui (copy, index: 5)
        ]]
        v49(skins.ShownKeys(), a480)
        v50.Visible = skins.CanBuyKeys()
        local newUDim2 = UDim2.new
        local v482 = -(ui.WindowCloseSize() + 30)
        local v483 = ui.Compact and 16 or 18
        parent.Position = newUDim2(1, v482, 0, v483)
    end

    local function paintCrates()
        --[[
          name: paintCrates
          line: 1174
          upvalues:
            skins (copy, index: 1)
            v9 (copy, index: 2)
            crate (copy, index: 3)
            v254 (copy, index: 4)
            v248 (ref,  index: 5)
            v133 (copy, index: 6)
            formattedText (copy, index: 7)
            a8 (copy, index: 8)
            v12 (ref,  index: 9)
            v31 (copy, index: 10)
            v163 (copy, index: 11)
            v142 (copy, index: 12)
        ]]
        local skins2
        local v486 = skins.Keys()
        local style = not (crate.price <= v486) and "Dark" or "Success"
        v9:SetStyle(style)

        if v248.price <= v486 then
            skins2 = "Success"
            skins2 = skins
        else
            skins2 = "Dark"
            skins2 = skins
        end

        v254:SetStyle(skins2)
        local v488, v489 = skins2.OwnedCount("frontier")
        v133.Text = string.format("%d / %d  <font color=\"%s\">%s</font>", v488, v489, formattedText, a8.Loc.T("COLLECTED"))

        if v12 then
            local style2
            local v491 = v12

            if v31.price <= v486 then
                style2 = "Success"
                style2 = v163
            else
                style2 = "Dark"
                style2 = v163
            end

            v491:SetStyle(style2)
            local v492, v493 = skins2.OwnedCount("tanqr")
            style2.Text = string.format("%d / %d  <font color=\"%s\">%s</font>", v492, v493, formattedText, a8.Loc.T("COLLECTED"))
        end

        for v494, v495 in v142 do
            local backgroundTransparency
            local v497 = skins2.Owns(v494)

            if v497 then
                backgroundTransparency = 0
            else
                backgroundTransparency = 0.8
            end

            v495.BackgroundTransparency = backgroundTransparency

            if const uiStroke = v495:FindFirstChildOfClass("UIStroke") then
                uiStroke.Transparency = v497 and 0.6 or 0.35
            end
        end
    end

    do
        local function paintClock()
            --[[
              name: paintClock
              line: 1194
              upvalues:
                v79 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v500 = math.max(0, (math.floor((skins.DailyLeft()))))
            v79.Text = string.format("%02d:%02d:%02d", v500 // 3600, (v500 % 3600) // 60, v500 % 60)
        end
    end

    do
        local function paintTabInfo()
            --[[
              name: paintTabInfo
              line: 1197
              upvalues:
                parent3 (copy, index: 1)
                tab (ref,  index: 2)
                v79 (copy, index: 3)
                skins (copy, index: 4)
            ]]
            parent3.Visible = tab == "Daily"
            local v502 = math.max(0, (math.floor((skins.DailyLeft()))))
            v79.Text = string.format("%02d:%02d:%02d", v502 // 3600, (v502 % 3600) // 60, v502 % 60)
        end

        do
            local function paintAll(a504)
                --[[
                  name: paintAll
                  line: 1201
                  upvalues:
                    paintHeader (copy, index: 1)
                    paintCrates (copy, index: 2)
                    paintDaily (copy, index: 3)
                    paintKeys (copy, index: 4)
                    parent3 (copy, index: 5)
                    tab (ref,  index: 6)
                    v79 (copy, index: 7)
                    skins (copy, index: 8)
                ]]
                paintHeader(a504)
                paintCrates()
                paintDaily()
                paintKeys()
                parent3.Visible = tab == "Daily"
                local v505 = math.max(0, (math.floor((skins.DailyLeft()))))
                v79.Text = string.format("%02d:%02d:%02d", v505 // 3600, (v505 % 3600) // 60, v505 % 60)
            end
        end

        v56.Daily = paintTabInfo
        v56.Crates = paintTabInfo
    end

    v56.Keys = function()
        --[[
          line: 1210
          upvalues:
            parent3 (copy, index: 1)
            tab (ref,  index: 2)
            v79 (copy, index: 3)
            skins (copy, index: 4)
            paintKeys (copy, index: 5)
        ]]
        parent3.Visible = tab == "Daily"
        local v506 = math.max(0, (math.floor((skins.DailyLeft()))))
        v79.Text = string.format("%02d:%02d:%02d", v506 // 3600, (v506 % 3600) // 60, v506 % 60)
        paintKeys()
    end

    local function layoutWindow()
        --[[
          name: layoutWindow
          line: 1216
          upvalues:
            ui (copy, index: 1)
            v33 (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            parent2 (copy, index: 4)
            v54 (copy, index: 5)
            parent3 (copy, index: 6)
            parent4 (copy, index: 7)
            layoutCrates (copy, index: 8)
            layoutDaily (copy, index: 9)
            layoutKeys (copy, index: 10)
        ]]
        local textSize
        local v509 = ui.CanvasSize()
        local v510 = ui.TopInset()
        local compact = ui.Compact

        if compact then
            v33.Holder.Size = udim2FromOffset(math.floor((math.clamp(v509.X - 24, 340, 1180))), (math.floor((math.clamp((v509.Y - v510) - 12, 300, 720)))))
        else
            v33.Holder.Size = udim2FromOffset(math.floor((math.clamp(v509.X - 160, 1180, 1400))), (math.floor((math.clamp((v509.Y - v510) - 40, 720, 900)))))
        end

        local subtitle = v33.Subtitle

        if compact then
            textSize = 14
            textSize = v33
        else
            textSize = 17
            textSize = v33
        end

        subtitle.TextSize = textSize
        local v513 = textSize.Holder.Size.X.Offset - 44
        local v514 = textSize.Holder.Size.Y.Offset - 80 - 32
        local v515 = compact and 36 or 40
        parent2.Size = UDim2.new(1, 0, 0, v515)

        for _, v517 in v54 do
            v517.button.Size = udim2FromOffset(0, v515)
            v517.text.TextSize = compact and 15 or 16
        end

        parent3.Size = udim2FromOffset(0, v515)
        local v518 = compact and 10 or 14
        parent4.Position = udim2FromOffset(0, v515 + v518)
        local v519 = v514 - v515
        local v520 = compact and 10 or 14
        local v521 = v519 - v520
        parent4.Size = UDim2.new(1, 0, 0, v521)
        layoutCrates(v513, v521, compact)
        layoutDaily(v513, v521, compact)
        layoutKeys(v513, v521, compact)
    end

    local v522 = false
    local stepped = false

    do
        local function stepAside(a525)
            --[[
              name: stepAside
              line: 1246
              upvalues:
                stepped (ref,  index: 1)
                v33 (copy, index: 2)
            ]]
            stepped = a525
            v33.Holder.Visible = not a525
        end
    end

    do
        local function openCrate(a527, instance)
            --[[
              name: openCrate
              line: 1250
              upvalues:
                data (copy, index: 1)
                v522 (ref,  index: 2)
                skins (copy, index: 3)
                needKeys (copy, index: 4)
                ancestor (copy, index: 5)
                guiService (copy, index: 6)
                v248 (ref,  index: 7)
                v31 (copy, index: 8)
                v11 (ref,  index: 9)
                v147 (copy, index: 10)
                showTab (copy, index: 11)
                v12 (ref,  index: 12)
                v9 (copy, index: 13)
                v254 (copy, index: 14)
                a8 (copy, index: 15)
                ui (copy, index: 16)
                paintHeader (copy, index: 17)
                paintCrates (copy, index: 18)
                paintDaily (copy, index: 19)
                paintKeys (copy, index: 20)
                parent3 (copy, index: 21)
                tab (ref,  index: 22)
                v79 (copy, index: 23)
                v33 (copy, index: 24)
                stepped (ref,  index: 25)
                crateOpen (copy, index: 26)
                v368 (copy, index: 27)
            ]]
            local v529 = data.Crate(a527)

            if v522 or not v529 or v529.comingSoon then
                return
            end

            local v530 = skins.Keys()

            if v530 < v529.price then
                needKeys(instance, v529.price)

                if skins.CanBuyKeys() then
                    task.delay(
                        0.35,
                        function()
                            --[[
                              line: 1258
                              upvalues:
                                ancestor (copy, index: 1)
                                guiService (copy, index: 2)
                                v248 (ref,  index: 3)
                                v31 (copy, index: 4)
                                v11 (ref,  index: 5)
                                v147 (copy, index: 6)
                                showTab (copy, index: 7)
                            ]]
                            if ancestor.Visible then
                                ancestor.Visible = false
                                local selectedObject = guiService.SelectedObject

                                if selectedObject and selectedObject:IsDescendantOf(ancestor) then
                                    guiService.SelectedObject = if v248 == v31 and v11 then v11.Instance else v147.Instance
                                end
                            end

                            showTab("Keys")
                        end
                    )
                end

                return
            end

            v522 = true
            local v532 = a527 == "tanqr" and v12 or v9
            v9:SetEnabled(false)
            v254:SetEnabled(false)

            if v12 then
                v12:SetEnabled(false)
            end

            local keysBefore = skins.Keys()
            local v534, v535 = skins.Open(a527)
            v522 = false
            v9:SetEnabled(true)
            v254:SetEnabled(true)

            if v12 then
                v12:SetEnabled(true)
            end

            if not v534 then
                a8.Sounds.Play("Error")
                ui.Shake(instance, 6)
                a8.Toast(tostring(v535), "error")
                paintHeader(nil)
                paintCrates()
                paintDaily()
                paintKeys()
                local visible = tab == "Daily"
                parent3.Visible = visible
                local v537 = math.max(0, (math.floor((skins.DailyLeft()))))
                v79.Text = string.format("%02d:%02d:%02d", v537 // 3600, (v537 % 3600) // 60, v537 % 60)

                return
            end

            if not v33.IsOpen then
                return
            end

            a8.Sounds.Play("Click")

            if ancestor.Visible then
                ancestor.Visible = false
                local selectedObject = guiService.SelectedObject

                if selectedObject and selectedObject:IsDescendantOf(ancestor) then
                    guiService.SelectedObject = if v248 == v31 and v11 then v11.Instance else v147.Instance
                end
            end

            stepped = true
            v33.Holder.Visible = false

            if not crateOpen.Play(
                a527,
                v535,
                {
                    keysBefore = keysBefore,
                    onClose = (function(a539)
                        --[[
                          name: onClose
                          line: 1295
                          upvalues:
                            stepped (ref,  index: 1)
                            v33 (copy, index: 2)
                            paintHeader (copy, index: 3)
                            paintCrates (copy, index: 4)
                            paintDaily (copy, index: 5)
                            paintKeys (copy, index: 6)
                            parent3 (copy, index: 7)
                            tab (ref,  index: 8)
                            v79 (copy, index: 9)
                            skins (copy, index: 10)
                            showTab (copy, index: 11)
                            ui (copy, index: 12)
                            guiService (copy, index: 13)
                            v368 (copy, index: 14)
                            v532 (copy, index: 15)
                        ]]
                        stepped = false
                        v33.Holder.Visible = true

                        if not v33.IsOpen then
                            return
                        end

                        paintHeader(true)
                        paintCrates()
                        paintDaily()
                        paintKeys()
                        parent3.Visible = tab == "Daily"
                        local v540 = math.max(0, (math.floor((skins.DailyLeft()))))
                        v79.Text = string.format("%02d:%02d:%02d", v540 // 3600, (v540 % 3600) // 60, v540 % 60)

                        if a539 then
                            showTab("Keys")
                        end

                        if ui.Gamepad then
                            guiService.SelectedObject = if a539 and v368[1] then v368[1].button.Instance else v532.Instance
                        end
                    end)
                }
            ) then
                stepped = false
                v33.Holder.Visible = true
                a8.Toast("Opened: check your skins in the Collection", "info")
            end
        end

        v9.Activated:Connect(
            function()
                --[[
                  line: 1314
                  upvalues:
                    openCrate (copy, index: 1)
                    v9 (copy, index: 2)
                ]]
                openCrate("frontier", v9.Instance)
            end
        )
        v254.Activated:Connect(
            function()
                --[[
                  line: 1317
                  upvalues:
                    openCrate (copy, index: 1)
                    v248 (ref,  index: 2)
                    v254 (copy, index: 3)
                ]]
                openCrate(v248.id, v254.Instance)
            end
        )

        if v12 then
            v12.Activated:Connect(
                function()
                    --[[
                      line: 1321
                      upvalues:
                        openCrate (copy, index: 1)
                        v12 (ref,  index: 2)
                    ]]
                    openCrate("tanqr", v12.Instance)
                end
            )
        end

        do
            local timestamp = os.clock()
            local timestamp2 = 0

            do
                local timestamp3 = 0

                runService.RenderStepped:Connect(
                    function(deltaTime: number)
                        --[[
                          line: 1330
                          upvalues:
                            v33 (copy, index: 1)
                            stepped (ref,  index: 2)
                            timestamp (copy, index: 3)
                            tab (ref,  index: 4)
                            crateCard (copy, index: 5)
                            crateCard2 (copy, index: 6)
                            v155 (copy, index: 7)
                            v156 (copy, index: 8)
                            scaleObj (copy, index: 9)
                            skins (copy, index: 10)
                            crate (copy, index: 11)
                            v522 (ref,  index: 12)
                            v149 (copy, index: 13)
                            timestamp2 (ref,  index: 14)
                            valueKey (ref,  index: 15)
                            values (copy, index: 16)
                            showPreview (copy, index: 17)
                            timestamp3 (ref,  index: 18)
                            ui5 (copy, index: 19)
                            ui (copy, index: 20)
                        ]]
                        if not v33.IsOpen or stepped then
                            return
                        end

                        local elapsedTime = os.clock() - timestamp

                        if tab == "Crates" then
                            local rays = crateCard.rays
                            rays.Rotation += (deltaTime * 6)
                            local rays2 = crateCard2.rays
                            rays2.Rotation -= (deltaTime * 10)

                            if crateCard.crate then
                                crateCard.crate.Frame.Position = UDim2.fromScale(0.5, (math.sin(elapsedTime * 2.1) * 0.025) + 0.5)
                            end

                            v155.Position = UDim2.fromScale(0.5, (math.sin((elapsedTime * 1.7) + 1) * 0.03) + 0.5)
                            v156.ImageTransparency = (math.sin(elapsedTime * 2.6) * 0.14) + 0.5
                            scaleObj.Scale = (((math.sin(elapsedTime * 3.4) * 0.5) + 0.5) * 0.04) + 1
                            local v548 = math.sin(elapsedTime * 4.2) * 0.5 + 0.5
                            local v549 = skins.Keys()

                            if not (crate.price <= v549) or v522 then
                                v149.ImageTransparency = 1
                            else
                                v149.ImageTransparency = ((1 - v548) * 0.35) + 0.5
                            end

                            local timestamp4 = os.clock()

                            if 2.6 < timestamp4 - timestamp2 then
                                timestamp2 = timestamp4
                                valueKey = (valueKey % #values) + 1
                                showPreview(values[valueKey], nil)
                            end

                            if 3.4 < timestamp4 - timestamp3 then
                                timestamp3 = timestamp4
                                ui5.Position = UDim2.fromScale(-0.3, 0.5)
                                ui.Tween(ui5, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Position = UDim2.fromScale(1.3, 0.5)})
                            end
                        end
                    end
                )
            end

            ui.Every(
                v33.Root,
                1,
                function()
                    --[[
                      line: 1362
                      upvalues:
                        v33 (copy, index: 1)
                        tab (ref,  index: 2)
                        v79 (copy, index: 3)
                        skins (copy, index: 4)
                        paintDaily (copy, index: 5)
                    ]]
                    if v33.IsOpen and tab == "Daily" then
                        local v551 = math.max(0, (math.floor((skins.DailyLeft()))))
                        v79.Text = string.format("%02d:%02d:%02d", v551 // 3600, (v551 % 3600) // 60, v551 % 60)

                        if skins.DailyLeft() <= 0 then
                            paintDaily()
                        end
                    end
                end
            )

            skins.Changed:Connect(
                function()
                    --[[
                      line: 1371
                      upvalues:
                        v33 (copy, index: 1)
                        v368 (copy, index: 2)
                        skins (copy, index: 3)
                        layoutWindow (copy, index: 4)
                        paintHeader (copy, index: 5)
                        paintCrates (copy, index: 6)
                        paintDaily (copy, index: 7)
                        paintKeys (copy, index: 8)
                        parent3 (copy, index: 9)
                        tab (ref,  index: 10)
                        v79 (copy, index: 11)
                    ]]
                    if v33.IsOpen then
                        if v368[1] and v368[1].holder.Visible ~= skins.CanBuyKeys() then
                            layoutWindow()
                        end

                        paintHeader(nil)
                        paintCrates()
                        paintDaily()
                        paintKeys()
                        parent3.Visible = tab == "Daily"
                        local v552 = math.max(0, (math.floor((skins.DailyLeft()))))
                        v79.Text = string.format("%02d:%02d:%02d", v552 // 3600, (v552 % 3600) // 60, v552 % 60)
                    end
                end
            )

            economy.Changed:Connect(
                function()
                    --[[
                      line: 1380
                      upvalues:
                        v33 (copy, index: 1)
                        tab (ref,  index: 2)
                        paintKeys (copy, index: 3)
                    ]]
                    if v33.IsOpen and tab == "Keys" then
                        paintKeys()
                    end
                end
            )

            local function defaultSelect()
                --[[
                  name: defaultSelect
                  line: 1387
                  upvalues:
                    crateOpen (copy, index: 1)
                    ancestor (copy, index: 2)
                    v254 (copy, index: 3)
                    tab (ref,  index: 4)
                    v9 (copy, index: 5)
                    v294 (copy, index: 6)
                    v54 (copy, index: 7)
                    skins (copy, index: 8)
                    v368 (copy, index: 9)
                ]]
                if crateOpen.IsPlaying() then
                    return crateOpen.Select()
                end

                if ancestor.Visible then
                    return v254.Instance
                end

                if tab == "Crates" then
                    return v9.Instance
                end

                if tab == "Daily" then
                    for _, v555 in v294 do
                        if v555.holder.Visible and v555.button.Enabled then
                            return v555.button.Instance
                        end
                    end

                    return v54.Daily.button
                end

                if tab ~= "Keys" then
                    return nil
                end

                if skins.CanBuyKeys() and v368[1] then
                    return v368[1].button.Instance
                end

                return v54.Keys.button
            end

            a8.MenuManager.Register(
                "Shop",
                {
                    open = (function(a556)
                        --[[
                          name: open
                          line: 1413
                          upvalues:
                            layoutWindow (copy, index: 1)
                            v54 (copy, index: 2)
                            v33 (copy, index: 3)
                            tab (ref,  index: 4)
                            ancestor (copy, index: 5)
                            stepped (ref,  index: 6)
                            showTab (copy, index: 7)
                            ui (copy, index: 8)
                            paintHeader (copy, index: 9)
                            paintCrates (copy, index: 10)
                            paintDaily (copy, index: 11)
                            paintKeys (copy, index: 12)
                            parent3 (copy, index: 13)
                            v79 (copy, index: 14)
                            skins (copy, index: 15)
                            weaponIcon (copy, index: 16)
                            values (copy, index: 17)
                            v32 (copy, index: 18)
                            v31 (copy, index: 19)
                            valueKey (ref,  index: 20)
                            showPreview (copy, index: 21)
                            timestamp2 (ref,  index: 22)
                            v170 (ref,  index: 23)
                            v169 (copy, index: 24)
                            imageColor3 (copy, index: 25)
                            color3 (copy, index: 26)
                            theme (copy, index: 27)
                            crateCard (copy, index: 28)
                            crateCard2 (copy, index: 29)
                            a8 (copy, index: 30)
                            guiService (copy, index: 31)
                            defaultSelect (copy, index: 32)
                        ]]
                        local v557
                        layoutWindow()

                        if type(a556) == "table" and type(a556.tab) == "string" and v54[a556.tab] then
                            v557 = a556.tab
                        else
                            v557 = not v33.IsOpen and "Crates" or tab
                        end

                        ancestor.Visible = false
                        stepped = false
                        v33.Holder.Visible = true
                        v33:Open()
                        showTab(v557, true)
                        ui.Unfade(v54[v557].page)
                        paintHeader(true)
                        paintCrates()
                        paintDaily()
                        paintKeys()
                        parent3.Visible = tab == "Daily"
                        local v558 = math.max(0, (math.floor((skins.DailyLeft()))))
                        v79.Text = string.format("%02d:%02d:%02d", v558 // 3600, (v558 % 3600) // 60, v558 % 60)
                        weaponIcon.PreloadSkins(values)

                        if v32 then
                            weaponIcon.PreloadSkins(v31.skins)
                        end

                        weaponIcon.PreloadSkins((skins.Daily().items or {}))
                        valueKey = 0
                        valueKey = (valueKey % #values) + 1
                        showPreview(values[valueKey], true)
                        timestamp2 = os.clock()
                        v170 = v170
                            or v169:Emit(2.6, {mode = "box", kind = "sparkle", speed = 40, grav = -60, size = 16, life = 1.6, box = Vector2.new(180, 90), colors = {imageColor3, color3, theme.Lighten(v31.accent, 0.35)}})

                        for v559, v560 in {crateCard.card, crateCard2.card} do
                            ui.Enter(v560, Vector2.new(0, 18), 0.04 + (v559 * 0.05))
                        end

                        if a8.SeenShop then
                            a8.SeenShop()
                        end

                        if ui.Gamepad then
                            task.defer(
                                function()
                                    --[[
                                      line: 1443
                                      upvalues:
                                        guiService (copy, index: 1)
                                        defaultSelect (copy, index: 2)
                                    ]]
                                    guiService.SelectedObject = defaultSelect()
                                end
                            )
                        end
                    end),
                    close = (function(a561)
                        --[[
                          name: close
                          line: 1448
                          upvalues:
                            crateOpen (copy, index: 1)
                            ancestor (copy, index: 2)
                            v170 (ref,  index: 3)
                            v169 (copy, index: 4)
                            guiService (copy, index: 5)
                            v33 (copy, index: 6)
                            weaponIcon (copy, index: 7)
                            ui2 (copy, index: 8)
                        ]]
                        if crateOpen.IsPlaying() then
                            crateOpen.Stop()
                        end

                        ancestor.Visible = false

                        if v170 then
                            v170()
                            v170 = nil
                        end

                        v169:Clear()
                        local selectedObject = guiService.SelectedObject

                        if selectedObject and selectedObject:IsDescendantOf(v33.Root) then
                            guiService.SelectedObject = nil
                        end

                        v33:Close(a561)
                        weaponIcon.Set(ui2, nil)
                    end),
                    select = defaultSelect,
                    back = (function()
                        --[[
                          name: back
                          line: 1467
                          upvalues:
                            crateOpen (copy, index: 1)
                            ancestor (copy, index: 2)
                            guiService (copy, index: 3)
                            v248 (ref,  index: 4)
                            v31 (copy, index: 5)
                            v11 (ref,  index: 6)
                            v147 (copy, index: 7)
                        ]]
                        if crateOpen.IsPlaying() then
                            return crateOpen.Back()
                        end

                        if not ancestor.Visible then
                            return false
                        end

                        if ancestor.Visible then
                            ancestor.Visible = false
                            local selectedObject = guiService.SelectedObject

                            if selectedObject and selectedObject:IsDescendantOf(ancestor) then
                                guiService.SelectedObject = if v248 == v31 and v11 then v11.Instance else v147.Instance
                            end
                        end

                        return true
                    end)
                }
            )
        end

        state.PlayerStateChanged:Connect(
            function(a564)
                --[[
                  line: 1478
                  upvalues:
                    a8 (copy, index: 1)
                ]]
                if a564 == "Match" and a8.MenuManager.IsOpen("Shop") then
                    a8.MenuManager.Close("Shop", true)
                end
            end
        )

        do
            local function relayout()
                --[[
                  name: relayout
                  line: 1483
                  upvalues:
                    v33 (copy, index: 1)
                    layoutWindow (copy, index: 2)
                    paintHeader (copy, index: 3)
                    paintCrates (copy, index: 4)
                    paintDaily (copy, index: 5)
                    paintKeys (copy, index: 6)
                    parent3 (copy, index: 7)
                    tab (ref,  index: 8)
                    v79 (copy, index: 9)
                    skins (copy, index: 10)
                ]]
                if v33.IsOpen then
                    layoutWindow()
                    v33.Refit()
                    paintHeader(true)
                    paintCrates()
                    paintDaily()
                    paintKeys()
                    parent3.Visible = tab == "Daily"
                    local v566 = math.max(0, (math.floor((skins.DailyLeft()))))
                    v79.Text = string.format("%02d:%02d:%02d", v566 // 3600, (v566 % 3600) // 60, v566 % 60)
                end
            end

            ui.LayoutChanged:Connect(relayout)
            ui.OnResize(relayout)
        end

        a8.Debug.shop = function(a567, key2)
            --[[
              line: 1496
              upvalues:
                a8 (copy, index: 1)
                showTab (copy, index: 2)
                openOdds (copy, index: 3)
                data (copy, index: 4)
                ancestor (copy, index: 5)
                guiService (copy, index: 6)
                v248 (ref,  index: 7)
                v31 (copy, index: 8)
                v11 (ref,  index: 9)
                v147 (copy, index: 10)
                v12 (ref,  index: 11)
                openCrate (copy, index: 12)
                v9 (copy, index: 13)
                v294 (copy, index: 14)
                v368 (copy, index: 15)
                v33 (copy, index: 16)
                tab (ref,  index: 17)
                v48 (copy, index: 18)
                skins (copy, index: 19)
                parent13 (copy, index: 20)
                v163 (copy, index: 21)
                v249 (copy, index: 22)
                stepped (ref,  index: 23)
                crateOpen (copy, index: 24)
            ]]
            if a567 == "open" then
                local tab2
                local open = a8.MenuManager.Open
                local v571 = {}

                if type(key2) ~= "string" then
                    tab2 = nil
                else
                    tab2 = key2
                end

                v571.tab = tab2
                open("Shop", v571)
            elseif a567 == "tab" and type(key2) == "string" then
                showTab(key2)
            elseif a567 == "odds" then
                openOdds(data.Crate(key2))
            elseif a567 == "closeOdds" then
                if ancestor.Visible then
                    ancestor.Visible = false
                    local selectedObject = guiService.SelectedObject

                    if selectedObject and selectedObject:IsDescendantOf(ancestor) then
                        guiService.SelectedObject = if v248 == v31 and v11 then v11.Instance else v147.Instance
                    end
                end
            elseif a567 == "open1" then
                local v573 = key2 == "tanqr" and v12
                local taskSpawn = task.spawn
                local v575 = v573 and "tanqr" or "frontier"
                local instance = if v573 then v12.Instance else v9.Instance
                taskSpawn(openCrate, v575, instance)
            elseif a567 == "buy" then
                if const v577 = v294[tonumber(key2) or 1] then
                    v577.button.Activated:Fire()
                end
            elseif a567 == "pack" then
                if const v578 = v368[tonumber(key2) or 1] then
                    v578.button.Activated:Fire()
                end
            end

            local count = 0

            for _, descendant in v33.Root:GetDescendants() do
                if descendant:IsA("ViewportFrame") then
                    count += 1
                end
            end

            local parts = {}

            for _, v584 in v294 do
                table.insert(parts, string.format("%s=%s", tostring(v584.skin), v584.button.Label.Text))
            end

            local parts2 = {}

            for _, v587 in v368 do
                local stringFormat = string.format
                local key = v587.key
                local text = v587.button.Label.Text
                local v591 = not v587.tag.Visible and "" or " [" .. v587.tagText.Text .. "]"
                table.insert(parts2, stringFormat("%s=%s%s", key, text, v591))
            end

            local v592 = {open = v33.IsOpen, tab = tab, keys = v48.Label.Text, canBuyKeys = skins.CanBuyKeys(), odds = ancestor.Visible, oddsRows = #parent13:GetChildren(), openButton = v9.Label.Text, tanqr = if v12 then v12.Label.Text .. " | " .. v163.Text else "coming soon"}
            v592.oddsTitle = v249.Text
            v592.daily = table.concat(parts, " ")
            v592.packs = table.concat(parts2, " ")
            v592.packsVisible = v368[1].holder.Visible
            v592.viewports = count
            v592.stepped = stepped
            v592.playing = crateOpen.IsPlaying()
            v592.selected = if guiService.SelectedObject then guiService.SelectedObject:GetFullName() else false
            return v592
        end
    end
end

return v5