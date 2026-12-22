local guiService = game:GetService("GuiService")
local runService = game:GetService("RunService")
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local CratePreview = require(script.Parent:WaitForChild("CratePreview"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local CreatorAvatar = require(script.Parent.Parent:WaitForChild("CreatorAvatar"))
local CreatorMoves = require(script.Parent.Parent:WaitForChild("CreatorMoves"))
local CreatorReveal = require(script.Parent:WaitForChild("CreatorReveal"))
local v9 = {}
local mockPrice = {single = 149, triple = 399}
local mockPriceSignature = {single = 299, triple = 799}

local function hex(a13)
    --[[
      name: hex
      line: 56
    ]]
    return string.format("#%02X%02X%02X", math.floor((a13.R * 255) + 0.5), math.floor((a13.G * 255) + 0.5), (math.floor((a13.B * 255) + 0.5)))
end

local function fmtLeft(a15)
    --[[
      name: fmtLeft
      line: 61
    ]]
    local v16 = math.max(0, (math.floor(a15)))
    local v17 = v16 // 86400
    local v18 = v16 % 86400 // 3600
    local v19 = v16 % 3600 // 60
    local v20 = v16 % 60

    if not (0 < v17) then
        return string.format("%02d:%02d:%02d", v18, v19, v20)
    end

    return string.format("%dD %dH", v17, v18)
end

local function titleCase(text: string)
    --[[
      name: titleCase
      line: 71
    ]]
    return (string.gsub(
        string.lower(text),
        "(%a)([%w']*)",
        function(capture: string, capture2: string)
            --[[
              line: 72
            ]]
            return string.upper(capture) .. capture2
        end
    ))
end

function v9.Init(a25)
    --[[
      name: Init
      line: 77
      upvalues:
        fmtLeft (copy, index: 1)
        SkinArt (copy, index: 2)
        Fx (copy, index: 3)
        CreatorAvatar (copy, index: 4)
        CreatorMoves (copy, index: 5)
        mockPriceSignature (copy, index: 6)
        mockPrice (copy, index: 7)
        guiService (copy, index: 8)
        CratePreview (copy, index: 9)
        CreatorReveal (copy, index: 10)
        runService (copy, index: 11)
    ]]
    local ui = a25.UI
    local theme = a25.Theme
    local state = a25.State
    local weaponInfo = a25.WeaponInfo
    local weaponIcon = a25.WeaponIcon
    local skins = a25.Skins
    local economy = a25.Economy
    local wallet = a25.Wallet
    local data = skins.Data
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local textMuted = colors.TextMuted
    local formattedText = string.format("#%02X%02X%02X", math.floor((textMuted.R * 255) + 0.5), math.floor((textMuted.G * 255) + 0.5), (math.floor((textMuted.B * 255) + 0.5)))
    local fmtLeft2 = fmtLeft
    a25.EnsureScreen("CrateOpen")
    local crateOpen = a25.CrateOpen

    local win = ui.Window(
        {
            Name = "Shop",
            Title = "SHOP",
            Subtitle = "",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = UDim2.fromOffset(1280, 720),
            Parent = a25.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 101
                  upvalues:
                    a25 (copy, index: 1)
                ]]
                if a25.MenuManager.Current() == "Shop" then
                    a25.MenuManager.Close("Shop")
                end
            end)
        }
    )

    local content = win.Content
    local ui2 = ui.new("Frame", {Name = "ShopSelection", Size = UDim2.fromScale(1, 1), ui.Corner(14), ui.Stroke(colors.Accent, 3, 0)})

    local function label(a46)
        --[[
          name: label
          line: 110
          upvalues:
            fonts (copy, index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local values = table.clone(a46)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextSize = values.TextSize or 14
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left

        return ui.new("TextLabel", values)
    end

    local function questsOn()
        --[[
          name: questsOn
          line: 119
          upvalues:
            a25 (copy, index: 1)
        ]]
        return a25.MenuManager.Has("Quests")
    end

    local v49 = wallet.Counters(win.Header, {get = {tickets = skins.ShownTickets}})
    v49.Tickets.Pill.SelectionImageObject = ui2

    local function paintSubtitle()
        --[[
          name: paintSubtitle
          line: 136
          upvalues:
            skins (copy, index: 1)
            win (copy, index: 2)
            a25 (copy, index: 3)
            wallet (copy, index: 4)
        ]]
        local v51
        local v52 = skins.Season()
        local subtitle = win.Subtitle
        local stringFormat = string.format
        local text = tostring((v52.name or "Long Night"))
        local text2 = string.gsub(
            string.lower(text),
            "(%a)([%w']*)",
            function(capture: string, capture2: string)
                --[[
                  line: 72
                ]]
                return string.upper(capture) .. capture2
            end
        )

        if a25.Loc.Lang() ~= "en" then
            v51 = a25.Loc.T("ENDS IN") .. " " .. wallet.Left(skins.SeasonLeft())
        else
            v51 = wallet.Left(skins.SeasonLeft()) .. " LEFT"
        end

        subtitle.Text = stringFormat("%s  ·  %s", text2, v51)
        win.Subtitle.AutoLocalize = false
    end

    local parent = ui.new("Frame", {Name = "Crates", Size = UDim2.fromScale(1, 1), Parent = content})

    local function paintPlus()
        --[[
          name: paintPlus
          line: 146
          upvalues:
            win (copy, index: 1)
            v49 (copy, index: 2)
            a25 (copy, index: 3)
        ]]
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v62 = a25.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 149
                  upvalues:
                    a25 (copy, index: 1)
                ]]
                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v62)
    end

    local function rarityShares(a64)
        --[[
          name: rarityShares
          line: 155
          upvalues:
            data (copy, index: 1)
        ]]
        local v65 = {}

        for v66, v67 in data.Odds(a64) do
            if const v68 = data.Get(v66) then
                v65[v68.rarity] = (v65[v68.rarity] or 0) + v67
            end
        end

        return v65
    end

    local function pctText(a70, a71)
        --[[
          name: pctText
          line: 165
        ]]
        local v72 = a70 * 100

        if a71 then
            return string.format("%." .. a71 .. "f%%", v72)
        end

        if not (math.abs(v72 - math.floor(v72 + 0.5)) < 0.05) then
            return (string.format("%.1f%%", v72))
        end

        return (string.format("%d%%", (math.floor(v72 + 0.5))))
    end

    local function fillSplit(parent, a75, a76: number)
        --[[
          name: fillSplit
          line: 172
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
        for _, child in parent:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local v79 = rarityShares(a75)

        for layoutOrder, rarity in data.RARITIES do
            if v79[rarity.id] then
                local text
                local parent2 = ui.new("Frame", {Name = rarity.id, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 26), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, LayoutOrder = layoutOrder, ui.Corner(theme.Radius.Pill), ui.Padding(0, 10, 0, 8), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
                ui.new("Frame", {Name = "Dot", Size = udim2FromOffset(10, 10), BackgroundColor3 = rarity.color, LayoutOrder = 1, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
                label({Name = "Rarity", LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = rarity.name, TextSize = a76
                    or 12, TextColor3 = rarity.color, Parent = parent2})
                local v84 = {Name = "Pct", AutoLocalize = false, LayoutOrder = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1)}
                local v85 = v79[rarity.id] * 100

                if not (math.abs(v85 - math.floor(v85 + 0.5)) < 0.05) then
                    text = string.format("%.1f%%", v85)
                else
                    text = string.format("%d%%", (math.floor(v85 + 0.5)))
                end

                v84.Text = text
                v84.FontFace = fonts.Display
                v84.TextSize = (a76 or 12) + 1
                v84.Parent = parent2
                label(v84)
            end
        end
    end

    local function ordered(a87)
        --[[
          name: ordered
          line: 200
          upvalues:
            data (copy, index: 1)
        ]]
        local v89 = if const v88 = data.Crate(a87) then table.clone(v88.skins) else {}

        table.sort(
            v89,
            function(left, right)
                --[[
                  line: 203
                  upvalues:
                    data (copy, index: 1)
                ]]
                local v92 = data.Get(left)
                local v93 = data.Get(right)
                local rank = data.Rarity(v92.rarity).rank
                local rank2 = data.Rarity(v93.rarity).rank

                if rank ~= rank2 then
                    return rank2 < rank
                end

                return v92.name < v93.name
            end
        )

        return v89
    end

    local Cards = require(script.Parent.Parent:WaitForChild("Cards"))
    local ui3 = ui.new("ScrollingFrame", {Name = "Cards", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, Selectable = false, ClipsDescendants = true, Position = udim2FromOffset(-12, -12), Size = UDim2.new(1, 24, 1, 24), ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = udim2FromOffset(0, 0), ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, Parent = parent})
    local ui4 = ui.new("Frame", {Name = "Banner", BackgroundTransparency = 1, Size = udim2FromOffset(0, 0), Parent = parent})
    local v99 = {step = 1, maxX = 0, fit = 3, forceFit = nil}

    local function arrowButton(name: string, text: string)
        --[[
          name: arrowButton
          line: 242
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            parent (copy, index: 4)
            ui2 (copy, index: 5)
        ]]
        local v103 = ui.IconButton({TextSize = 40, Transparency = 0.2, Radius = 29, StrokeTransparency = 0.75, Sound = "Click", ZIndex = 8, Visible = false, Name = name, Text = text, Size = udim2FromOffset(58, 58), AnchorPoint = Vector2.new(0.5, 0.5), Color = colors.Void, StrokeColor = colors.Text, Parent = parent})
        v103.SelectionImageObject = ui2
        return v103
    end

    local v104 = arrowButton("Prev", "‹")
    local v105 = arrowButton("Next", "›")

    local function edgeFade(name: string, a108: boolean)
        --[[
          name: edgeFade
          line: 250
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            parent (copy, index: 3)
        ]]
        local rotation
        local parent2 = ui.new("Frame", {BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 7, Visible = false, Name = name, BackgroundColor3 = colors.Panel:Lerp(colors.PanelLo, 0.5), Parent = parent})
        local newUi = ui.new
        local v112 = {}

        if a108 then
            rotation = 180
        else
            rotation = 0
        end

        v112.Rotation = rotation
        v112.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.04), NumberSequenceKeypoint.new(0.35, 0.3), NumberSequenceKeypoint.new(1, 1)})
        v112.Parent = parent2
        newUi("UIGradient", v112)

        return parent2
    end

    local v113 = edgeFade("FadeL", false)
    local v114 = edgeFade("FadeR", true)

    local function canvasK()
        --[[
          name: canvasK
          line: 262
          upvalues:
            ui3 (copy, index: 1)
        ]]
        local offset = ui3.CanvasSize.X.Offset

        if 0 < offset then
            return (math.max(0.01, ui3.AbsoluteCanvasSize.X / offset))
        end

        return 1
    end

    local function scrollTo(a118, a119: nil)
        --[[
          name: scrollTo
          line: 273
          upvalues:
            v99 (copy, index: 1)
            ui3 (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local v120
        local clampedValue = math.clamp(a118, 0, v99.maxX)
        local offset = ui3.CanvasSize.X.Offset

        if not (0 < offset) then
            v120 = 1
        else
            v120 = math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
        end

        local x = clampedValue * v120

        if a119 then
            ui3.CanvasPosition = Vector2.new(x, 0)
            return
        end

        ui.Tween(ui3, TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {CanvasPosition = Vector2.new(x, 0)})
    end

    local function stepCards(a125)
        --[[
          name: stepCards
          line: 281
          upvalues:
            ui3 (copy, index: 1)
            v99 (copy, index: 2)
            scrollTo (copy, index: 3)
        ]]
        local x = ui3.CanvasPosition.X
        local offset = ui3.CanvasSize.X.Offset
        local v128 = not (0 < offset) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
        scrollTo((math.floor((x / v128 / v99.step) + 0.5) + a125) * v99.step)
    end

    v104.Activated:Connect(
        function()
            --[[
              line: 285
              upvalues:
                ui3 (copy, index: 1)
                v99 (copy, index: 2)
                scrollTo (copy, index: 3)
            ]]
            local x = ui3.CanvasPosition.X
            local offset = ui3.CanvasSize.X.Offset
            local v131 = not (0 < offset) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
            scrollTo((math.floor((x / v131 / v99.step) + 0.5) + -1) * v99.step)
        end
    )

    v105.Activated:Connect(
        function()
            --[[
              line: 288
              upvalues:
                ui3 (copy, index: 1)
                v99 (copy, index: 2)
                scrollTo (copy, index: 3)
            ]]
            local x = ui3.CanvasPosition.X
            local offset = ui3.CanvasSize.X.Offset
            local v134 = not (0 < offset) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
            scrollTo((math.floor((x / v134 / v99.step) + 0.5) + 1) * v99.step)
        end
    )

    ui3:GetPropertyChangedSignal("CanvasPosition"):Connect(
        function()
            --[[
              name: paintArrows
              line: 266
              upvalues:
                ui3 (copy, index: 1)
                v104 (copy, index: 2)
                v99 (copy, index: 3)
                v105 (copy, index: 4)
                v113 (copy, index: 5)
                v114 (copy, index: 6)
            ]]
            local x = ui3.CanvasPosition.X
            local offset = ui3.CanvasSize.X.Offset
            local v137 = not (0 < offset) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
            local v138 = x / v137
            v104.Visible = (0 < v99.maxX) and (4 < v138)
            v105.Visible = (0 < v99.maxX) and (v138 < v99.maxX - 4)
            v113.Visible = v104.Visible
            v114.Visible = v105.Visible
        end
    )

    ui3.InputChanged:Connect(
        function(a139)
            --[[
              line: 292
              upvalues:
                v99 (copy, index: 1)
                ui3 (copy, index: 2)
                scrollTo (copy, index: 3)
            ]]
            if a139.UserInputType == Enum.UserInputType.MouseWheel and 0 < v99.maxX then
                local v140 = not (0 < a139.Position.Z) and 1 or -1
                local x = ui3.CanvasPosition.X
                local offset = ui3.CanvasSize.X.Offset
                local v143 = not (0 < offset) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
                scrollTo((math.floor((x / v143 / v99.step) + 0.5) + v140) * v99.step)
            end
        end
    )

    local v144 = {}
    local text2 = ""
    local compact = false

    local function robuxText(a148, a149, a150)
        --[[
          name: robuxText
          line: 359
          upvalues:
            economy (copy, index: 1)
            skins (copy, index: 2)
        ]]
        if economy.Pending(a148) then
            return "…"
        end

        local v151 = if economy.Price(a148) == nil and skins.Mock() then tostring(a149) else economy.PriceAmount(a148)

        return string.format("%s<font color=\"#FFFFFF\">%s</font> %s", a150, "\238\128\130", v151)
    end

    local function saveBadge(a153)
        --[[
          name: saveBadge
          line: 369
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            skins (copy, index: 3)
            economy (copy, index: 4)
        ]]
        local v154 = ui.Pill("", colors.Gold, {Name = "Save", Height = 20, TextSize = 13, PadX = 7, Transparency = 0, AutoLocalize = false, ZIndex = 6, TextColor = colors.Void, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 5, 0, 0), Parent = a153.Face})
        v154.Visible = false
        local text = v154:FindFirstChild("Text")

        return function(a156, a157, a158)
            --[[
              line: 373
              upvalues:
                skins (copy, index: 1)
                economy (copy, index: 2)
                v154 (copy, index: 3)
                text (copy, index: 4)
            ]]
            local v159 = skins.Mock() ~= nil
            local v160 = economy.Price(a156) or (if v159 then a158.single else nil)
            local v161 = economy.Price(a157) or (if v159 then a158.triple else nil)
            local v162 = if v160 and v161 and 0 < v160 then math.floor(((1 - (v161 / (v160 * 3))) * 100) + 0.1) else 0
            v154.Visible = 5 <= v162
            text.Text = string.format("-%d%%", v162)
        end
    end

    local openCrate = nil
    local buyCrate = nil
    local openContents = nil
    local openPreview = nil
    local revealCreator = nil

    local function makePlate(id, parent)
        --[[
          name: makePlate
          line: 392
          upvalues:
            skins (copy, index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            label (copy, index: 4)
            fonts (copy, index: 5)
            ui2 (copy, index: 6)
            revealCreator (ref,  index: 7)
        ]]
        local accent = skins.CrateLook(id).accent
        local textColor3 = Color3.fromRGB(166, 226, 236)
        local ui3 = ui.new("TextButton", {Name = "Plate", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, Text = "", Selectable = false, ZIndex = 20, ClipsDescendants = true, (ui.Corner(18)), Parent = parent})
        ui.Gradient(ColorSequence.new({ColorSequenceKeypoint.new(0, accent:Lerp(colors.Void, 0.9)), ColorSequenceKeypoint.new(0.5, accent:Lerp(colors.Void, 0.74)), ColorSequenceKeypoint.new(1, accent:Lerp(colors.Void, 0.3))}), nil, 0).Parent = ui3
        ui.Stroke(accent, 2.5, 0.1).Parent = ui3
        local v174 = {t = 0, frame = ui3, rays = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.78, ZIndex = 21, AnchorPoint = Vector2.new(0.5, 0.5), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3), Parent = ui3}), glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.4, ZIndex = 21, AnchorPoint = Vector2.new(0.5, 0.5), ImageColor3 = accent, Parent = ui3})}
        local season = ui.Assets.Season
        local v176 = "Crate" .. string.upper((string.sub(id, 1, 1))) .. string.sub(id, 2)
        v174.crate = ui.Image((season[v176] or ""), {Name = "Silhouette", ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, ImageColor3 = Color3.fromRGB(6, 18, 28), Parent = ui3})
        v174.q = label({Name = "Q", AutoLocalize = false, BackgroundTransparency = 1, Text = "?", ZIndex = 23, AnchorPoint = Vector2.new(0.5, 0.5), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = textColor3, Parent = ui3})
        v174.title = label({Name = "Title", AutoLocalize = false, BackgroundTransparency = 1, Text = "HEY TANQR!", ZIndex = 23, FontFace = fonts.Display, Parent = ui3})
        v174.sub = label({Name = "Sub", AutoLocalize = false, BackgroundTransparency = 1, Text = "We have prepared something special for you...", TextWrapped = true, ZIndex = 23, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextYAlignment = Enum.TextYAlignment.Top, Parent = ui3})
        v174.button = ui.Button({Name = "Reveal", Text = "REVEAL", TextSize = 24, Style = "Primary", ZIndex = 24, Sound = false, Parent = ui3})
        v174.button.Label.AutoLocalize = false
        v174.button.Instance.SelectionImageObject = ui2
        v174.button.Activated:Connect(
            function()
                --[[
                  line: 415
                  upvalues:
                    revealCreator (ref,  index: 1)
                    id (copy, index: 2)
                ]]
                revealCreator(id)
            end
        )

        return v174
    end

    local function layoutPlate(plate, a179, a180, compact)
        --[[
          name: layoutPlate
          line: 420
          upvalues:
            udim2FromOffset (copy, index: 1)
        ]]
        local v182
        local textSize
        local textSize2
        local v185 = compact and 16 or 34
        local flooredValue = math.floor(a179 * 0.72)
        local flooredValue2 = math.floor(a180 * 0.5)

        if compact then
            v182 = 0.66
        else
            v182 = 0.62
        end

        local flooredValue3 = math.floor(a180 * v182)
        plate.rays.Size = udim2FromOffset(a180 * 2.2, a180 * 2.2)
        plate.rays.Position = udim2FromOffset(flooredValue, flooredValue2)
        plate.glow.Size = udim2FromOffset(math.floor(flooredValue3 * 1.9), (math.floor(flooredValue3 * 1.6)))
        plate.glow.Position = udim2FromOffset(flooredValue, flooredValue2)
        plate.crate.Size = udim2FromOffset(flooredValue3, flooredValue3)
        plate.crate.Position = udim2FromOffset(flooredValue, flooredValue2)
        plate.q.Size = udim2FromOffset(flooredValue3, flooredValue3)
        plate.q.Position = udim2FromOffset(flooredValue, flooredValue2 + math.floor(flooredValue3 * 0.06))
        plate.q.TextSize = math.floor(flooredValue3 * 0.42)
        local v189 = math.floor((math.min(a179 * 0.52, 640))) - v185

        if compact then
            textSize = 34
        else
            textSize = math.floor((math.clamp(a180 * 0.19, 48, 84)))
        end

        local textSize3 = compact and 15 or 21
        local v191 = compact and 50 or 66
        local v192 = compact and 220 or 320
        local v193 = math.min(v189, v192)
        local v194 = math.floor((math.max(v185, (a180 - (((textSize + 10 + (textSize3 * 2.6)) + 18) + v191)) / 2)))
        plate.title.Position = udim2FromOffset(v185 - 2, v194)
        plate.title.Size = udim2FromOffset(v189 + v185, textSize + 4)
        plate.title.TextSize = textSize
        v194 += textSize + 10
        plate.sub.Position = udim2FromOffset(v185, v194)
        plate.sub.Size = udim2FromOffset(v189, (math.floor(textSize3 * 2.6)))
        plate.sub.TextSize = textSize3
        v194 += math.floor(textSize3 * 2.6) + 18
        plate.button.Instance.Position = udim2FromOffset(v185, v194)
        plate.button.Instance.Size = udim2FromOffset(v193, v191)
        local label = plate.button.Label

        if compact then
            textSize2 = 20
        else
            textSize2 = 26
        end

        label.TextSize = textSize2
    end

    local function makeCard(a197, layoutOrder, kind)
        --[[
          name: makeCard
          line: 460
          upvalues:
            skins (copy, index: 1)
            ordered (copy, index: 2)
            data (copy, index: 3)
            ui (copy, index: 4)
            ui4 (copy, index: 5)
            ui3 (copy, index: 6)
            colors (copy, index: 7)
            udim2FromOffset (copy, index: 8)
            label (copy, index: 9)
            fonts (copy, index: 10)
            a25 (copy, index: 11)
            theme (copy, index: 12)
            ui2 (copy, index: 13)
            openPreview (ref,  index: 14)
            fillSplit (copy, index: 15)
            Fx (copy, index: 16)
            CreatorAvatar (copy, index: 17)
            CreatorMoves (copy, index: 18)
            win (copy, index: 19)
            parent (copy, index: 20)
            makePlate (copy, index: 21)
            buyCrate (ref,  index: 22)
            SkinArt (copy, index: 23)
            openCrate (ref,  index: 24)
            fmtLeft2 (copy, index: 25)
            openContents (ref,  index: 26)
            saveBadge (copy, index: 27)
        ]]
        local imageTransparency
        local imageTransparency2
        local look = skins.CrateLook(a197.id)
        local accent = look.accent
        local v204 = a197.state ~= "open"
        local secret = a197.secret == true
        local creator = a197.creator == true
        local spent = creator and a197.free ~= true and not skins.CanBuyCrate(a197.id)
        local skins2 = if not a197.teaser and not secret then ordered(a197.id) else {}
        local v209 = a197.id == "aurora"
        local v210 = false

        if a197.robuxOnly == true then
            v210 = data.RobuxOnly(a197.id)

            if v210 then
                local v211 = creator and (a197.free == true or spent)
                v210 = not v211
            end
        end

        local robuxOnly = a197.robuxOnly == true
        local v213 = kind == "banner"
        local v214 = v204 and 0.35 or 0
        local newUi = ui.new
        local v216 = {BackgroundTransparency = 1, Name = a197.id, LayoutOrder = layoutOrder, Parent = if v213 then ui4 else ui3}
        local ui5 = newUi("Frame", v216)
        local newUi2 = ui.new
        local anchorPoint = Vector2.new(0.5, 0.5)
        local position = UDim2.fromScale(0.5, 0.5)
        local size = UDim2.fromScale(1, 1)
        local v222 = if v213 then Color3.new(1, 1, 1) else colors.Panel
        local ui6 = newUi2("Frame", {Name = "Body", AnchorPoint = anchorPoint, Position = position, Size = size, BackgroundColor3 = v222, BackgroundTransparency = 0, Parent = ui5, ui.Corner(18)})
        local v224 = ui.CenterScale(ui6, "Hover")
        local stroke = ui.Stroke
        local v226 = robuxOnly and 2.5 or 1.5
        local v227 = robuxOnly and 0.1 or 0.55
        stroke(accent, v226, v227).Parent = ui6

        if v213 then
            ui.Gradient(ColorSequence.new({ColorSequenceKeypoint.new(0, accent:Lerp(colors.Void, 0.86)), ColorSequenceKeypoint.new(0.45, accent:Lerp(colors.Void, (math.min(0.92, (v214 * 0.5) + 0.6)))), ColorSequenceKeypoint.new(1, accent:Lerp(colors.Void, v214 + 0.2))}), nil, 0).Parent = ui6
        end

        local newUi3 = ui.new
        local backgroundColor3 = Color3.new(1, 1, 1)
        local backgroundTransparency = v213 and 1 or 0
        local corner = ui.Corner
        local v232 = v213 and 18 or 14
        local ui7 = newUi3("Frame", {Name = "Art", BackgroundColor3 = backgroundColor3, BackgroundTransparency = backgroundTransparency, ClipsDescendants = true, Parent = ui6, corner(v232)})

        if not v213 then
            ui.Gradient(accent:Lerp(colors.Void, v214 + 0.25), accent:Lerp(colors.Void, (math.min(0.95, (v214 * 0.4) + 0.8))), 90).Parent = ui7
        end

        local image = ui.Image
        local rays = ui.Assets.Fx.Rays
        local v236 = {Name = "Rays", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(520, 520), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3)}

        if v204 then
            imageTransparency = 0.92
        else
            imageTransparency = 0.8
        end

        v236.ImageTransparency = imageTransparency
        v236.Parent = ui7
        local rays2 = image(rays, v236)
        local image2 = ui.Image
        local glow = ui.Assets.Icons.Glow
        local v240 = {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(300, 300), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.4)}

        if v204 then
            imageTransparency2 = 0.7
        else
            imageTransparency2 = 0.45
        end

        v240.ImageTransparency = imageTransparency2
        v240.Parent = ui7
        local glow2 = image2(glow, v240)
        local previewIcon = ui.new("Frame", {Name = "Icon", BackgroundTransparency = 1, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(100, 100), Visible = not v213, Parent = ui7})
        local fan = nil

        if v213 and 0 < #skins2 then
            fan = {}
            local v244 = creator and 8 or 3

            for index = 1, math.min(v244, #skins2) do
                local zIndex
                local newUi4 = ui.new
                local v248 = {BackgroundTransparency = 1, Name = "Fan" .. index, AnchorPoint = Vector2.new(0.5, 0.5)}

                if index == 1 then
                    zIndex = 3
                else
                    zIndex = 2
                end

                v248.ZIndex = zIndex
                v248.Parent = ui7
                table.insert(fan, newUi4("Frame", v248))
            end
        end

        local ui8 = ui.new("Frame", {Name = "CrateBox", BackgroundTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0, 1), Size = udim2FromOffset(150, 150), Parent = ui7})
        local ui9 = ui.new("Frame", {Name = "Fx", BackgroundTransparency = 1, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), Parent = ui8})
        local newUi5 = ui.new
        local v252 = {Name = "Tags", BackgroundTransparency = 1, Size = udim2FromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))}
        v252.Parent = if v213 then ui6 else ui7
        local ui10 = newUi5("Frame", v252)

        if not secret then
            ui.Pill(robuxOnly and "SIGNATURE" or v209 and "LIMITED" or "SEASON 1", accent:Lerp(colors.Void, 0.35), {Name = "Tag", Height = 26, TextSize = 13, Transparency = 0, PadX = 10, LayoutOrder = 1, ZIndex = 6, Parent = ui10})
        end

        local mystery = if secret then label({Name = "Mystery", AutoLocalize = false, BackgroundTransparency = 1, Text = "?", TextSize = 120, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.35), Parent = ui7}) else nil
        local chip = nil

        if v213 and 0 < #skins2 then
            chip = ui.new(
                "TextButton",
                {Name = "Chip", AutoLocalize = false, AutoButtonColor = false, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 26), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Text = a25.Loc.T(string.format("%d SKINS  ›", #skins2)), FontFace = fonts.Heavy, TextSize = 13, TextColor3 = colors.Text, LayoutOrder = 2, ZIndex = 6, Selectable = true, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 10, 0, 10)), Parent = ui10}
            )
            chip.SelectionImageObject = ui2

            chip.Activated:Connect(
                function()
                    --[[
                      line: 527
                      upvalues:
                        a25 (copy, index: 1)
                        openPreview (ref,  index: 2)
                        a197 (copy, index: 3)
                    ]]
                    a25.Sounds.Play("Click")
                    openPreview(a197.id)
                end
            )
        end

        local nameLabel = label({Name = "CrateName", AutoLocalize = false, BackgroundTransparency = 1, TextSize = 38, ZIndex = 6, Text = string.gsub(look.name, "%s*CRATE$", ""), FontFace = fonts.Display, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui6})
        local sub = label({Name = "Sub", AutoLocalize = false, BackgroundTransparency = 1, RichText = true, Text = "", TextSize = 15, ZIndex = 6, TextColor3 = colors.TextDim, TextTruncate = Enum.TextTruncate.AtEnd, TextYAlignment = Enum.TextYAlignment.Top, Parent = ui6})
        local newUi6 = ui.new
        local v259 = {Name = "Bar", BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Size = udim2FromOffset(200, 6)}
        v259.Visible = 0 < #skins2
        v259.ZIndex = 6
        v259[1] = (ui.Corner(theme.Radius.Pill))
        v259.Parent = ui6
        local ui11 = newUi6("Frame", v259)
        local barFill = ui.new("Frame", {Name = "Fill", BackgroundColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3), BackgroundTransparency = 0, Size = UDim2.fromScale(0, 1), ZIndex = 7, (ui.Corner(theme.Radius.Pill)), Parent = ui11})
        local split = nil

        if v213 and 0 < #skins2 then
            split = ui.new("Frame", {Name = "Split", BackgroundTransparency = 1, Size = udim2FromOffset(600, 26), ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui6})
            fillSplit(split, a197.id, 13)
        end

        local ui12 = ui.new("Frame", {Name = "Foot", BackgroundTransparency = 1, ZIndex = 7, Parent = ui6})
        local v264 = ui.Button({Name = "Main", Text = "", TextSize = 22, Style = "Primary", Parent = ui12})
        local newUi7 = ui.new
        local v266 = {Name = "Row", BackgroundTransparency = 1, Visible = 0 < #skins2, [1] = (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui12}
        local ui13 = newUi7("Frame", v266)
        local v268 = {id = a197.id, kind = kind, state = a197.state, opensAt = a197.opensAt}
        v268.teaser = a197.teaser == true
        v268.look = look
        v268.skins = skins2
        v268.holder = ui5
        v268.body = ui6
        v268.art = ui7
        v268.rays = rays2
        v268.glow = glow2
        v268.nameLabel = nameLabel
        v268.sub = sub
        v268.tags = ui10
        v268.chip = chip
        v268.split = split
        v268.foot = ui12
        v268.crateBox = ui8
        v268.crateArt = nil
        v268.previewIcon = previewIcon
        v268.fan = fan
        v268.fanSet = false
        v268.previewIdx = 0
        v268.previewShown = nil
        v268.lastTurn = 0
        v268.main = v264
        v268.row2 = ui13
        v268.fx = Fx.Pool(ui9, 18, 4)
        v268.stopFx = nil
        v268.bar = ui11
        v268.barFill = barFill
        v268.creator = creator
        v268.spent = spent
        v268.secret = secret
        v268.mystery = mystery
        v268.avatar = nil
        v268.plate = nil

        if v213 and creator then
            v268.avatar = CreatorAvatar.new(
                ui7,
                {
                    zIndex = 2,
                    every = 5,
                    yaw = -25,
                    fill = 0.8,
                    top = 0.44,
                    userId = data.Crate(a197.id).creatorUserId,
                    weapon = data.Crate(a197.id).creatorWeapon,
                    moves = CreatorMoves,
                    ambient = Color3.fromRGB(96, 118, 134),
                    active = (function()
                        --[[
                          name: active
                          line: 570
                          upvalues:
                            win (copy, index: 1)
                            parent (copy, index: 2)
                        ]]
                        return win.IsOpen and parent.Visible and win.Holder.Visible
                    end)
                }
            )
        end

        if v213 and a197.plate then
            v268.plate = makePlate(a197.id, ui6)
        end

        if 0 < #skins2 then
            local previewBtn = ui.new("TextButton", {Name = "Preview", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = true, ZIndex = 5, Parent = ui6})
            previewBtn.SelectionImageObject = ui2

            previewBtn.Activated:Connect(
                function()
                    --[[
                      line: 583
                      upvalues:
                        a25 (copy, index: 1)
                        openPreview (ref,  index: 2)
                        a197 (copy, index: 3)
                    ]]
                    a25.Sounds.Play("Click")
                    openPreview(a197.id)
                end
            )

            v268.previewBtn = previewBtn
        end

        ui6.MouseEnter:Connect(
            function()
                --[[
                  line: 589
                  upvalues:
                    ui (copy, index: 1)
                    v224 (copy, index: 2)
                    theme (copy, index: 3)
                    v213 (copy, index: 4)
                    glow2 (copy, index: 5)
                    v204 (copy, index: 6)
                ]]
                if not ui.Touch then
                    local scale
                    local imageTransparency
                    local tween = ui.Tween
                    local popSmall = theme.Tween.PopSmall
                    local v274 = {}

                    if v213 then
                        scale = 1.006
                    else
                        scale = 1.02
                    end

                    v274.Scale = scale
                    tween(v224, popSmall, v274)
                    local tween2 = ui.Tween
                    local tweenInfo = TweenInfo.new(0.2)
                    local v277 = {}

                    if v204 then
                        imageTransparency = 0.6
                    else
                        imageTransparency = 0.25
                    end

                    v277.ImageTransparency = imageTransparency
                    tween2(glow2, tweenInfo, v277)
                end
            end
        )

        ui6.MouseLeave:Connect(
            function()
                --[[
                  line: 595
                  upvalues:
                    ui (copy, index: 1)
                    v224 (copy, index: 2)
                    theme (copy, index: 3)
                    glow2 (copy, index: 4)
                    v204 (copy, index: 5)
                ]]
                local imageTransparency
                ui.Tween(v224, theme.Tween.Fast, {Scale = 1})
                local tween = ui.Tween
                local tweenInfo = TweenInfo.new(0.2)
                local v281 = {}

                if v204 then
                    imageTransparency = 0.7
                else
                    imageTransparency = 0.45
                end

                v281.ImageTransparency = imageTransparency
                tween(glow2, tweenInfo, v281)
            end
        )

        v264.Instance.SelectionImageObject = ui2
        v264.Label.AutoLocalize = false

        if v210 and not v204 and 0 < #skins2 then
            v268.robuxMain = v264
            v264:SetStyle("Success")
            v264.Label.RichText = true
            v264.Activated:Connect(
                function()
                    --[[
                      line: 606
                      upvalues:
                        buyCrate (ref,  index: 1)
                        a197 (copy, index: 2)
                        v264 (copy, index: 3)
                    ]]
                    buyCrate(a197.id, false, v264.Instance)
                end
            )
        elseif not v204 and 0 < #skins2 and not spent then
            if not creator then
                v268.openPrice = SkinArt.Amount("tickets", {Size = 22, ZIndex = 2, Parent = v264.Content})
                v268.openPrice.Frame.LayoutOrder = 2
                v268.openPrice.Set(skins.CratePrice(a197.id))
            end

            v268.open = v264

            v264.Activated:Connect(
                function()
                    --[[
                      line: 617
                      upvalues:
                        creator (copy, index: 1)
                        openCrate (ref,  index: 2)
                        a197 (copy, index: 3)
                        v264 (copy, index: 4)
                        v268 (copy, index: 5)
                        skins (copy, index: 6)
                        a25 (copy, index: 7)
                        ui (copy, index: 8)
                    ]]
                    local v282

                    if creator then
                        openCrate(a197.id, v264.Instance)
                        return
                    end

                    if v268.allCollected then
                        return
                    end

                    if not (skins.Tickets() < skins.CratePrice(a197.id)) then
                        openCrate(a197.id, v264.Instance)
                        return
                    end

                    if a25.MenuManager.Has("Quests") then
                        a25.MenuManager.Open("Quests")
                        v282 = true
                    else
                        v282 = false
                    end

                    if v282 then
                        a25.Sounds.Play("Click")
                        return
                    end

                    a25.Sounds.Play("Error")
                    ui.Shake(v264.Instance, 6)
                end
            )
        else
            local text
            v268.lockBtn = v264
            v264:SetStyle("Dark")
            v264:SetEnabled(false)

            if spent then
                text = a25.Loc.T("NO FREE OPENS LEFT")
            elseif secret then
                text = "SOON..."
            elseif a197.teaser then
                text = if a197.opensAt then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(a197.opensAt - skins.Now())) else a25.Loc.T("COMING SOON")
            else
                text = if #skins2 == 0 then a25.Loc.T("SKINS REVEALED SOON") else a25.Loc.T("COMING SOON")
            end

            v264:SetText(text)
        end

        if 0 < #skins2 then
            local text
            local button = ui.Button
            local v286 = {Name = "Odds", TextSize = 16, Style = "Dark", Radius = 10, LayoutOrder = 1}

            if v204 then
                text = "PREVIEW"
            else
                text = "ODDS"
            end

            v286.Text = text
            v286.Size = udim2FromOffset(110, 46)
            v286.Parent = ui13
            v268.odds = button(v286)
            v268.odds.Instance.SelectionImageObject = ui2
            v268.odds.Activated:Connect(
                function()
                    --[[
                      line: 647
                      upvalues:
                        openContents (ref,  index: 1)
                        a197 (copy, index: 2)
                    ]]
                    openContents(a197.id)
                end
            )
        end

        if not v204 and 0 < #skins2 and (not creator or v210) then
            if not v210 then
                v268.buy1 = ui.Button({Name = "Robux1", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 2, Sound = false, Size = udim2FromOffset(130, 46), Parent = ui13})
            end

            v268.buy3 = ui.Button({Name = "Robux3", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 3, Sound = false, Size = udim2FromOffset(150, 46), Parent = ui13})
            v268.save3 = saveBadge(v268.buy3)

            for _, v288 in {v268.buy1, v268.buy3} do
                v288.Instance.SelectionImageObject = ui2
                v288.Label.AutoLocalize = false
                v288.Label.RichText = true
            end

            if v268.buy1 then
                v268.buy1.Activated:Connect(
                    function()
                        --[[
                          line: 665
                          upvalues:
                            buyCrate (ref,  index: 1)
                            a197 (copy, index: 2)
                            v268 (copy, index: 3)
                        ]]
                        buyCrate(a197.id, false, v268.buy1.Instance)
                    end
                )
            end

            v268.buy3.Activated:Connect(
                function()
                    --[[
                      line: 669
                      upvalues:
                        buyCrate (ref,  index: 1)
                        a197 (copy, index: 2)
                        v268 (copy, index: 3)
                    ]]
                    buyCrate(a197.id, true, v268.buy3.Instance)
                end
            )
        end

        return v268
    end

    local function paintSub(a290)
        --[[
          name: paintSub
          line: 677
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            a25 (copy, index: 3)
            formattedText (copy, index: 4)
        ]]
        local v291
        local v292
        local v293 = if a290.fan then nil else a290.previewShown
        local v294 = v293 and data.Get(v293)
        local count = 0

        for _, skin in a290.skins do
            if skins.Owns(skin) then
                count += 1
            end
        end

        if not (0 < #a290.skins) then
            v291 = a290.secret and "" or a25.Loc.T("SKINS REVEALED SOON")
        else
            v291 = a25.Loc.T(string.format("%d / %d OWNED", count, #a290.skins))
        end

        local barFill = a290.barFill
        local udim2FromScale = UDim2.fromScale

        if not (0 < #a290.skins) then
            v292 = 0
        else
            local v300 = count / #a290.skins
            local v301 = not (0 < count) and 0 or 0.04
            v292 = math.max(v300, v301)
        end

        barFill.Size = udim2FromScale(v292, 1)

        if v294 then
            local sub = a290.sub
            local stringFormat = string.format
            local color = data.Rarity(v294.rarity).color
            sub.Text = stringFormat("<font color=\"%s\">%s</font><font color=\"%s\">  ·  %s</font>", string.format("#%02X%02X%02X", math.floor((color.R * 255) + 0.5), math.floor((color.G * 255) + 0.5), (math.floor((color.B * 255) + 0.5))), string.upper(v294.name), formattedText, v291)

            return
        end

        a290.sub.Text = string.format("<font color=\"%s\">%s</font>", formattedText, v291)
    end

    local function showPreview(a306, skin, a308: boolean?)
        --[[
          name: showPreview
          line: 696
          upvalues:
            data (copy, index: 1)
            weaponIcon (copy, index: 2)
            paintSub (copy, index: 3)
            ui (copy, index: 4)
        ]]
        local v309 = data.Get(skin)
        if not v309 then
            return
        end

        a306.previewShown = skin
        local v310 = a306.state ~= "open"

        local function apply()
            --[[
              name: apply
              line: 703
              upvalues:
                weaponIcon (copy, index: 1)
                a306 (copy, index: 2)
                v309 (copy, index: 3)
                skin (copy, index: 4)
                v310 (copy, index: 5)
                data (copy, index: 6)
                paintSub (copy, index: 7)
            ]]
            weaponIcon.Set(a306.previewIcon, v309.weapon, {glow = false, outline = false, skin = skin})
            weaponIcon.SetDim(a306.previewIcon, v310)
            a306.glow.ImageColor3 = data.Rarity(v309.rarity).color:Lerp(Color3.new(1, 1, 1), 0.3)
            paintSub(a306)
        end

        task.spawn(
            function()
                --[[
                  line: 709
                  upvalues:
                    weaponIcon (copy, index: 1)
                    v309 (copy, index: 2)
                    skin (copy, index: 3)
                    a306 (copy, index: 4)
                    a308 (copy, index: 5)
                    apply (copy, index: 6)
                    ui (copy, index: 7)
                ]]
                weaponIcon.Preload(v309.weapon, skin, 4)

                if a306.previewShown ~= skin or not a306.holder.Parent then
                    return
                end

                if a308 then
                    apply()
                    ui.ResetFade(a306.previewIcon)

                    return
                end

                ui.FadeOut(a306.previewIcon, TweenInfo.new(0.15))
                task.wait(0.15)

                if a306.previewShown ~= skin or not a306.holder.Parent then
                    return
                end

                ui.Unfade(a306.previewIcon)
                apply()
                ui.ResetFade(a306.previewIcon)
                ui.FadeIn(a306.previewIcon, TweenInfo.new(0.15))
            end
        )
    end

    local function fillFan(a313)
        --[[
          name: fillFan
          line: 731
          upvalues:
            data (copy, index: 1)
            weaponIcon (copy, index: 2)
            paintSub (copy, index: 3)
        ]]
        local v314 = a313.state ~= "open"

        for skinKey, v316 in a313.fan do
            local skin = a313.skins[skinKey]

            if const v318 = data.Get(skin) then
                local glow = a313.avatar ~= nil
                local set = weaponIcon.Set
                local weapon = v318.weapon
                local v322 = {outline = false, skin = skin, glow = glow, glowColor = if glow then data.Rarity(v318.rarity).color else nil}
                v322.glowTransparency = glow and 0.55 or nil
                set(v316, weapon, v322)
                weaponIcon.SetDim(v316, v314)
            end
        end

        a313.fanSet = true
        paintSub(a313)
    end

    local function nextPreview(a324, a325: nil)
        --[[
          name: nextPreview
          line: 746
          upvalues:
            fillFan (copy, index: 1)
            showPreview (copy, index: 2)
        ]]
        if #a324.skins == 0 then
            return
        end

        if not a324.fan then
            a324.previewIdx = (a324.previewIdx % #a324.skins) + 1
            showPreview(a324, a324.skins[a324.previewIdx], a325)

            return
        end

        if a325 or not a324.fanSet then
            fillFan(a324)
        end
    end

    local function paintHeader(a327)
        --[[
          name: paintHeader
          line: 761
          upvalues:
            v49 (copy, index: 1)
            paintSubtitle (copy, index: 2)
            win (copy, index: 3)
            a25 (copy, index: 4)
        ]]
        v49.Refresh(a327)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v329 = a25.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 149
                  upvalues:
                    a25 (copy, index: 1)
                ]]
                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v329)
    end

    local function paintCard(a331)
        --[[
          name: paintCard
          line: 766
          upvalues:
            skins (copy, index: 1)
            data (copy, index: 2)
            mockPriceSignature (copy, index: 3)
            mockPrice (copy, index: 4)
            robuxText (copy, index: 5)
            economy (copy, index: 6)
            a25 (copy, index: 7)
            fmtLeft2 (copy, index: 8)
            paintSub (copy, index: 9)
        ]]
        local v332 = skins.Tickets()
        local v333 = skins.CratePrice(a331.id)
        local enabled = skins.CanBuyCrate(a331.id)

        if a331.buy3 then
            local v335 = if data.RobuxOnly(a331.id) then mockPriceSignature else mockPrice
            local v336 = skins.CrateProduct(a331.id, false)
            local v337 = skins.CrateProduct(a331.id, true)

            if a331.buy1 then
                a331.buy1.Instance.Visible = enabled
                a331.buy1:SetText(robuxText(v336, v335.single, ""))
                a331.buy1:SetEnabled(not economy.Pending(v336))
            end

            a331.buy3.Instance.Visible = enabled
            a331.buy3:SetText(robuxText(v337, v335.triple, "3 ×  "))
            a331.buy3:SetEnabled(not economy.Pending(v337))

            if a331.save3 then
                a331.save3(v336, v337, v335)
            end

            if a331.robuxMain then
                a331.robuxMain:SetText(robuxText(v336, v335.single, a25.Loc.T("OPEN") .. "  ·  "))
                local robuxMain = a331.robuxMain
                enabled = enabled and not economy.Pending(v336)
                robuxMain:SetEnabled(enabled)
                a331.robuxMain.Label.AutoLocalize = false
            end
        end

        local count = 0
        local skinCount = #a331.skins

        for _, skin in a331.skins do
            if skins.Owns(skin) then
                count += 1
            end
        end

        local allCollected = 0 < skinCount and skinCount <= count
        a331.allCollected = allCollected

        if a331.open and a331.creator then
            a331.open:SetStyle("Success")
            a331.open:SetText(string.format("%s  ·  %d %s", a25.Loc.T("OPEN"), skins.FreeOpens(a331.id), a25.Loc.T("FREE")))
            a331.open.Label.AutoLocalize = false
        elseif a331.open then
            local text
            local v345 = v332 < v333
            local open = a331.open
            local style = allCollected and "Dark" or "Primary"
            open:SetStyle(style)
            a331.open:SetEnabled(not allCollected)
            local open2 = a331.open

            if allCollected then
                text = a25.Loc.T("ALL COLLECTED")
            else
                text = if v345 then string.format("%s  ·  %d / %d  ›", a25.Loc.T("GET TICKETS"), v332, v333) else a25.Loc.T("OPEN")
            end

            open2:SetText(text)
            a331.open.Label.AutoLocalize = false

            if a331.openPrice then
                a331.openPrice.Frame.Visible = not v345 and not allCollected
            end
        end

        if a331.lockBtn and not a331.spent and (0 < #a331.skins or a331.teaser) then
            local lockBtn = a331.lockBtn
            local text = if a331.opensAt then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(a331.opensAt - skins.Now())) else a25.Loc.T("COMING SOON")
            lockBtn:SetText(text)
        end

        paintSub(a331)
    end

    local v351 = nil

    local function paintAll(a353)
        --[[
          name: paintAll
          line: 820
          upvalues:
            v49 (copy, index: 1)
            paintSubtitle (copy, index: 2)
            win (copy, index: 3)
            a25 (copy, index: 4)
            v144 (copy, index: 5)
            paintCard (copy, index: 6)
            v351 (ref,  index: 7)
        ]]
        v49.Refresh(a353)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v355 = a25.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 149
                  upvalues:
                    a25 (copy, index: 1)
                ]]
                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v355)

        for _, v357 in v144 do
            paintCard(v357)
        end

        if v351 then
            v351.Paint()
        end
    end

    local v358 = {{0.3, 0.36, 1.15, -38, 3}, {0.76, 0.36, 1.05, -52, 3}, {0.42, 0.78, 0.8, -60, 2}, {0.84, 0.8, 0.8, -30, 2}, {0.02, 0.3, 0.66, -22, 1}, {0.54, 0.16, 0.56, -68, 1}, {0.9, 0.16, 0.55, -35, 1}, {0.62, 0.58, 0.55, -12, 1}}

    local function placeCrate(a360, size: number)
        --[[
          name: placeCrate
          line: 843
          upvalues:
            udim2FromOffset (copy, index: 1)
            SkinArt (copy, index: 2)
            data (copy, index: 3)
        ]]
        a360.crateBox.Size = udim2FromOffset(size, size)

        if a360.secret then
            return
        end

        if a360.crateArt then
            a360.crateArt.Frame:Destroy()
        end

        local crate = SkinArt.Crate
        local v363 = {ZIndex = 4, Crate = data.Crate(a360.id), Accent = a360.look.accent, Mystery = a360.state ~= "open", Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = a360.crateBox}
        a360.crateArt = crate(v363)
    end

    local function layoutFoot(a365, a366, a367, a368, a369, a370, compact, a372: boolean)
        --[[
          name: layoutFoot
          line: 855
          upvalues:
            udim2FromOffset (copy, index: 1)
        ]]
        local visible = a365.buy3 ~= nil and a365.buy3.Instance.Visible
        local visible2 = a365.row2.Visible
        a365.foot.Position = udim2FromOffset(a366, a367)
        local foot = a365.foot
        local v376 = if visible2 then a370 + 8 else 0
        foot.Size = udim2FromOffset(a368, a369 + v376)
        a365.main.Instance.Position = udim2FromOffset(0, 0)
        a365.main.Instance.Size = udim2FromOffset(a368, a369)
        local textSize = compact and 17 or 58 <= a369 and 22 or 19
        a365.main.Label.TextSize = textSize

        if a365.openPrice then
            a365.openPrice.Label.TextSize = textSize
        end

        a365.row2.Position = udim2FromOffset(0, a369 + 8)
        a365.row2.Size = udim2FromOffset(a368, a370)

        if a365.odds then
            local v378
            local visible3 = a372 or not visible
            a365.odds.Instance.Visible = visible3

            if visible then
                v378 = compact and 76 or 110
            else
                v378 = a368
            end

            a365.odds.Instance.Size = udim2FromOffset(v378, a370)
            a365.odds.Label.TextSize = compact and 14 or 16

            if visible then
                local v380 = not visible3 and 0 or v378 + 8
                local v381 = a368 - v380
                local v382 = a365.buy1 and 8 or 0
                local v383 = v381 - v382
                local v384 = not a365.buy1 and 0 or math.floor(v383 * 0.45)

                if a365.buy1 then
                    a365.buy1.Instance.Size = udim2FromOffset(v384, a370)
                    a365.buy1.Label.TextSize = compact and 15 or 17
                end

                a365.buy3.Instance.Size = udim2FromOffset(v383 - v384, a370)
                a365.buy3.Label.TextSize = compact and 15 or 17
            end
        end
    end

    local function layoutBanner(a386, a387, a388, compact)
        --[[
          name: layoutBanner
          line: 888
          upvalues:
            udim2FromOffset (copy, index: 1)
            layoutPlate (copy, index: 2)
            v358 (copy, index: 3)
            placeCrate (copy, index: 4)
            layoutFoot (copy, index: 5)
        ]]
        local v390
        local v391
        local v392
        local v393
        local v394
        local v395
        local v396
        local v397
        a386.holder.Size = udim2FromOffset(a387, a388)
        a386.art.Position = udim2FromOffset(0, 0)
        a386.art.Size = UDim2.fromScale(1, 1)
        local v398 = compact and 16 or 30
        local v399 = math.floor((math.min(a387 * 0.5, 600))) - v398

        if a386.avatar then
            v390 = 0.52
        else
            v390 = 0.69
        end

        local flooredValue = math.floor(a387 * v390)
        local flooredValue2 = math.floor(a388 * 0.43)

        if compact then
            v391 = 0.66
        else
            v391 = 0.74
        end

        local v402 = a388 * v391
        local v403 = a386.avatar and 0.21 or 0.25
        local flooredValue3 = math.floor((math.min(v402, a387 * v403)))

        if a386.avatar then
            a386.avatar.Frame.AnchorPoint = Vector2.new(0.5, 1)
            a386.avatar.Frame.Size = udim2FromOffset(math.floor(a388 * 2.3), (math.floor(a388 * 1.18)))
            a386.avatar.Frame.Position = udim2FromOffset(flooredValue, a388)
        end

        if a386.plate then
            layoutPlate(a386.plate, a387, a388, compact)
        end

        a386.rays.Size = udim2FromOffset(a388 * 2, a388 * 2)
        a386.rays.Position = udim2FromOffset(flooredValue, flooredValue2)
        local glow = a386.glow
        local v406 = a386.avatar and 1.9 or 1.4
        local flooredValue4 = math.floor(a388 * v406)

        if a386.avatar then
            v392 = 1.6
        else
            v392 = 1.15
        end

        glow.Size = udim2FromOffset(flooredValue4, (math.floor(a388 * v392)))
        a386.glow.Position = udim2FromOffset(flooredValue, flooredValue2)

        if a386.fan and a386.avatar then
            local v408 = a387 * 0.7
            local v409 = a387 * 0.28
            local v410 = math.min(a388 * 0.56, v409 * 0.52)

            for v411, v412 in a386.fan do
                local v413 = v358[v411]
                v412.Visible = v413 ~= nil

                if v413 then
                    v412.ZIndex = v413[5]
                    local flooredValue5 = math.floor(v410 * v413[3])
                    v412.Size = udim2FromOffset(flooredValue5, flooredValue5)
                    v412.Position = udim2FromOffset(math.floor(v408 + (v409 * v413[1])), (math.floor(a388 * v413[2])))
                    v412.Rotation = v413[4]
                end
            end
        elseif a386.fan then
            for v415, v416 in a386.fan do
                local flooredValue6
                local v418 = v415 ~= 2 and (v415 ~= 3 and 0 or 1) or -1
                local flooredValue7 = if v418 == 0 then flooredValue3 else math.floor(flooredValue3 * 0.86)
                v416.Size = udim2FromOffset(flooredValue7, flooredValue7)
                local v420 = flooredValue + v418 * math.floor(flooredValue3 * 0.6)

                if v418 == 0 then
                    flooredValue6 = 0
                else
                    flooredValue6 = math.floor(flooredValue3 * 0.12)
                end

                v416.Position = udim2FromOffset(v420, flooredValue2 + flooredValue6)
                v416.Rotation = (v418 * 32) + -45
            end
        end

        a386.crateBox.AnchorPoint = Vector2.new(0.5, 1)
        local crateBox = a386.crateBox

        if a386.avatar then
            v393 = flooredValue + math.floor(a388 * 0.5)
        else
            v393 = flooredValue
        end

        crateBox.Position = udim2FromOffset(v393, a388 - math.floor(a388 * 0.02))

        if a386.avatar then
            v394 = 0.4
        else
            v394 = 0.44
        end

        placeCrate(a386, (math.floor((math.clamp(a388 * v394, 90, 220)))))
        a386.tags.Position = udim2FromOffset(v398, v398)

        if compact then
            v395 = 6
        else
            v395 = 12
        end

        local v422 = v398 + (v395 + 26)
        local textSize = compact and 34 or math.floor((math.clamp(a388 * 0.2, 48, 78)))
        a386.nameLabel.Position = udim2FromOffset(v398 - 2, v422)
        a386.nameLabel.TextSize = textSize
        a386.nameLabel.Size = udim2FromOffset(v399 + v398, textSize + 2)
        local v424 = compact and 2 or 6
        v422 += textSize + v424
        a386.sub.Position = udim2FromOffset(v398, v422)
        a386.sub.TextSize = compact and 14 or 17
        a386.sub.Size = udim2FromOffset(v399, 22)
        v422 += 26
        a386.bar.Position = udim2FromOffset(v398, v422)
        local bar = a386.bar
        local v426 = math.min(v399, 300)

        if compact then
            v396 = 5
        else
            v396 = 7
        end

        bar.Size = udim2FromOffset(v426, v396)
        local v427 = compact and 5 or 7
        local v428 = compact and 8 or 16
        v422 += v427 + v428
        local v429 = compact and 48 or 62
        local v430 = compact and 42 or 48
        local v431 = math.min(v399, 480)

        if a386.row2.Visible then
            v397 = v430 + 8
        else
            v397 = 0
        end

        local v432 = v429 + v397

        if a386.split then
            a386.split.Position = udim2FromOffset(v398, v422)
            a386.split.Size = udim2FromOffset(v399, 26)
            a386.split.Visible = ((v422 + 26) + 10) <= ((a388 - v398) - v432)
        end

        layoutFoot(a386, v398, (a388 - v398) - v432, v431, v429, v430, compact, true)

        if a386.previewBtn then
            local flooredValue8 = math.floor(a387 * 0.5)
            a386.previewBtn.Position = udim2FromOffset(flooredValue8, 0)
            a386.previewBtn.Size = udim2FromOffset(a387 - flooredValue8, a388)
        end
    end

    local function layoutTile(a435, a436, a437, compact)
        --[[
          name: layoutTile
          line: 975
          upvalues:
            udim2FromOffset (copy, index: 1)
            placeCrate (copy, index: 2)
            layoutFoot (copy, index: 3)
        ]]
        a435.holder.Size = udim2FromOffset(a436, a437)
        local v439 = compact and 8 or 10
        local v440 = compact and 0.4 or 0.44
        local flooredValue = math.floor(a436 * v440)
        local v442 = a437 - v439 * 2
        a435.art.Position = udim2FromOffset(v439, v439)
        a435.art.Size = udim2FromOffset(flooredValue, v442)
        a435.rays.Size = udim2FromOffset(v442 * 2, v442 * 2)
        a435.rays.Position = UDim2.fromScale(0.5, 0.5)
        a435.glow.Size = UDim2.fromScale(1.2, 0.95)
        a435.glow.Position = UDim2.fromScale(0.5, 0.48)
        local flooredValue2 = math.floor((math.min(flooredValue * 0.98, v442 * 0.94)))
        a435.previewIcon.Size = udim2FromOffset(flooredValue2, flooredValue2)
        a435.previewIcon.Position = udim2FromOffset(math.floor((math.min(flooredValue * 0.56, (flooredValue - 2) - (flooredValue2 / 2)))), (math.floor(v442 * 0.44)))

        if #a435.skins ~= 0 then
            a435.crateBox.AnchorPoint = Vector2.new(0, 1)
            a435.crateBox.Position = UDim2.new(0, 2, 1, -2)
            placeCrate(a435, (math.floor((math.clamp(flooredValue * 0.6, 60, 140)))))
        else
            a435.crateBox.AnchorPoint = Vector2.new(0.5, 0.5)
            a435.crateBox.Position = UDim2.fromScale(0.5, 0.54)
            placeCrate(a435, (math.floor(math.min(flooredValue, v442) * 0.72)))
        end

        if a435.mystery then
            a435.mystery.TextSize = math.floor(math.min(flooredValue, v442) * 0.62)
        end

        a435.tags.Position = udim2FromOffset(8, 8)
        local v444 = v439 + flooredValue
        local v445 = compact and 12 or 18
        local v446 = v444 + v445
        local v447 = a436 - v446
        local v448 = compact and 10 or 16
        local v449 = v447 - v448
        local v450 = compact and 10 or 18
        local textSize = compact and 22 or 30
        a435.nameLabel.Position = udim2FromOffset(v446, v450)
        a435.nameLabel.TextSize = textSize
        a435.nameLabel.Size = udim2FromOffset(v449, textSize + 2)
        a435.sub.Position = udim2FromOffset(v446, (v450 + textSize) + 4)
        a435.sub.TextSize = compact and 12 or 14
        a435.sub.TextWrapped = not compact
        local sub = a435.sub
        local v453 = compact and 16 or 36
        sub.Size = udim2FromOffset(v449, v453)
        local bar = a435.bar
        local v455 = v450 + textSize + 4
        local v456 = compact and 20 or 42
        bar.Position = udim2FromOffset(v446, v455 + v456)
        local bar2 = a435.bar
        local v458 = compact and 5 or 6
        bar2.Size = udim2FromOffset(v449, v458)
        local v459 = compact and 40 or 50
        local v460 = compact and 36 or 42
        local v461 = not a435.row2.Visible and 0 or v460 + 8
        local v462 = v459 + v461
        local v463 = compact and 10 or 14
        layoutFoot(a435, v446, (a437 - v463) - v462, v449, v459, v460, compact, false)

        if a435.previewBtn then
            a435.previewBtn.Position = udim2FromOffset(v439, v439)
            a435.previewBtn.Size = udim2FromOffset(flooredValue, v442)
        end
    end

    local function layoutWindow()
        --[[
          name: layoutWindow
          line: 1027
          upvalues:
            ui (copy, index: 1)
            compact (ref,  index: 2)
            Cards (copy, index: 3)
            win (copy, index: 4)
            v49 (copy, index: 5)
            v144 (copy, index: 6)
            skins (copy, index: 7)
            ui4 (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            layoutBanner (copy, index: 10)
            ui3 (copy, index: 11)
            v99 (copy, index: 12)
            layoutTile (copy, index: 13)
            v104 (copy, index: 14)
            v105 (copy, index: 15)
            v113 (copy, index: 16)
            v114 (copy, index: 17)
        ]]
        local v465
        local v466, flooredValue
        local v468
        local v469
        local v470
        local compact2 = ui.Compact
        compact = compact2
        local v472, v473 = Cards.LargeWindow(win, 1280, 720)
        win.Subtitle.TextSize = compact2 and 14 or 17
        v49.Place(win)
        local v474 = v472 - 44
        local v475 = v473 - 80 - 32

        for _, v477 in v144 do
            if v477.buy1 then
                v477.buy1.Instance.Visible = skins.CanBuyCrate(v477.id)
            end

            if v477.buy3 then
                v477.buy3.Instance.Visible = skins.CanBuyCrate(v477.id)
            end
        end

        local v478 = {}

        for index = 2, #v144 do
            table.insert(v478, v144[index])
        end

        local length = #v478
        local v481 = compact2 and 10 or 16

        if not (0 < length) then
            v465 = v475
        else
            local v482 = compact2 and 0.53 or 0.62
            v465 = math.floor(v475 * v482)
        end

        ui4.Size = udim2FromOffset(v474, v465)

        if v144[1] then
            layoutBanner(v144[1], v474, v465, compact2)
        end

        local v483 = v465 + v481
        local v484 = v475 - v483
        ui3.Visible = 0 < length
        ui3.Position = udim2FromOffset(-12, v483 - 12)
        ui3.Size = UDim2.new(1, 24, 0, v484 + 24)
        local v485 = compact2 and 280 or 360
        local v486 = compact2 and 9999 or 560
        local v487 = v99.forceFit or math.max(1, (math.floor((v474 + v481) / (v485 + v481))))

        if length <= v487 then
            v466 = math.min(v486, (math.floor((v474 - (v481 * (length - 1))) / math.max(1, length))))
            flooredValue = math.floor((v474 - (length * v466 + ((length - 1) * v481))) / 2)
        else
            v466 = math.floor((v474 - (v481 * v487)) / (v487 + 0.32))
            flooredValue = 0
        end

        local v488 = length * v466 + math.max(0, length - 1) * v481
        v99.step = v466 + v481
        v99.fit = v487
        v99.maxX = math.max(0, v488 - v474)
        ui3.CanvasSize = udim2FromOffset(v488 + 24, 0)

        for v489, v490 in v478 do
            v490.holder.Position = udim2FromOffset(12 + flooredValue + ((v489 - 1) * (v466 + v481)), 12)
            layoutTile(v490, v466, v484, compact2)
        end

        local v491 = compact2 and 44 or 54

        for _, v493 in {v104, v105} do
            v493.Size = udim2FromOffset(v491, v491)

            if const scaler = v493:FindFirstChild("Scaler") then
                scaler.TextSize = compact2 and 32 or 38
            end
        end

        local v495 = compact2 and 16 or 20
        v104.Position = udim2FromOffset(v495, v483 + math.floor(v484 / 2))

        if compact2 then
            v468 = 16
        else
            v468 = 20
        end

        v105.Position = udim2FromOffset(v474 - v468, v483 + math.floor(v484 / 2))
        v113.Position = udim2FromOffset(-14, v483 - 12)
        v113.Size = UDim2.new(0, 76, 0, v484 + 24)
        v114.Position = UDim2.new(1, -64, 0, v483 - 12)
        v114.Size = UDim2.new(0, 78, 0, v484 + 24)
        local x = ui3.CanvasPosition.X
        local offset = ui3.CanvasSize.X.Offset

        if not (0 < offset) then
            v469 = 1
        else
            v469 = math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
        end

        local clampedValue = math.clamp(x / v469, 0, v99.maxX)
        local offset2 = ui3.CanvasSize.X.Offset

        if not (0 < offset2) then
            v470 = 1
        else
            v470 = math.max(0.01, ui3.AbsoluteCanvasSize.X / offset2)
        end

        local x3 = clampedValue * v470
        ui3.CanvasPosition = Vector2.new(x3, 0)
        local x2 = ui3.CanvasPosition.X
        local offset3 = ui3.CanvasSize.X.Offset
        local v503 = not (0 < offset3) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset3)
        local v504 = x2 / v503
        v104.Visible = (0 < v99.maxX) and (4 < v504)
        v105.Visible = (0 < v99.maxX) and (v504 < v99.maxX - 4)
        v113.Visible = v104.Visible
        v114.Visible = v105.Visible
    end

    local function buildCards(a506: boolean?)
        --[[
          name: buildCards
          line: 1104
          upvalues:
            skins (copy, index: 1)
            ordered (copy, index: 2)
            text2 (ref,  index: 3)
            v144 (copy, index: 4)
            weaponIcon (copy, index: 5)
            makeCard (copy, index: 6)
        ]]
        local v507 = skins.ShopCrates()
        local parts = {}

        for _, v510 in v507 do
            local id = v510.id
            local state = v510.state
            local v513 = v510.secret and 0 or #ordered(v510.id)
            local text = tostring(v513)
            local v515 = v510.creator
                and (v510.free and "=f" or skins.CanBuyCrate(v510.id) and "=r" or "=c")
                or ""
            local v516 = v510.plate and "=p" or ""
            table.insert(parts, id .. "=" .. state .. "=" .. text .. v515 .. v516)
        end

        local text = table.concat(parts, ",")

        if text == text2 and not a506 and 0 < #v144 then
            return false
        end

        text2 = text

        for _, v519 in v144 do
            if v519.stopFx then
                v519.stopFx()
            end

            v519.fx:Clear()
            weaponIcon.Set(v519.previewIcon, nil)
            local v520 = v519.fan or {}

            for _, v522 in v520 do
                weaponIcon.Set(v522, nil)
            end

            if v519.avatar then
                v519.avatar:Destroy()
            end

            v519.holder:Destroy()
        end

        table.clear(v144)

        for layoutOrder, v524 in v507 do
            local kind = layoutOrder ~= 1 and "tile" or "banner"
            table.insert(v144, (makeCard(v524, layoutOrder, kind)))
        end

        return true
    end

    local ancestor = ui.new("TextButton", {Name = "Contents", BackgroundTransparency = 0.35, Visible = false, Selectable = false, ZIndex = 20, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = win.Body})
    ui.Corner(UDim.new(0, 16)).Parent = ancestor
    local parent2 = ui.Panel({Name = "Card", BackgroundTransparency = 0, StrokeTransparency = 0.5, ZIndex = 21, Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 600), Radius = UDim.new(0, 16), Parent = ancestor})
    local uiStroke = parent2:FindFirstChildOfClass("UIStroke")
    local v529 = ""
    local v530 = label({Name = "Title", AutoLocalize = false, Text = "", TextSize = 28, ZIndex = 22, Position = udim2FromOffset(24, 16), Size = UDim2.new(1, -100, 0, 32), FontFace = fonts.Display, Parent = parent2})
    local v531 = label({Name = "Sub", Text = "Every skin inside and its exact chance, each time you open one.", TextSize = 14, ZIndex = 22, Position = udim2FromOffset(24, 50), Size = UDim2.new(1, -100, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = parent2})
    local v532 = ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", ZIndex = 23, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = udim2FromOffset(44, 44), Color = colors.Raised, HoverColor = colors.Danger, Parent = parent2})
    v532.SelectionImageObject = ui2
    local parent3 = ui.new("ScrollingFrame", {Name = "Skins", ScrollBarThickness = 4, ZIndex = 22, Position = udim2FromOffset(18, 80), Size = UDim2.new(1, -36, 1, -230), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarImageColor3 = colors.TextMuted, VerticalScrollBarInset = Enum.ScrollBarInset.Always, Parent = parent2})
    local ui5 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(160, 190), CellPadding = udim2FromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent3})
    ui.Padding(4, 4, 4, 4).Parent = parent3
    local ui6 = ui.new("Frame", {Name = "Split", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 24, 1, -114), Size = UDim2.new(1, -48, 0, 26), ZIndex = 22, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
    local v536 = label({Name = "Note", Text = "Each open rolls a rarity first, then one of its skins evenly. Tickets and Robux have the same odds. A duplicate gives tickets back.", TextSize = 13, TextWrapped = true, ZIndex = 22, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 24, 1, -76), Size = UDim2.new(1, -48, 0, 32), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent2})
    local v537, v538 = (function(options)
        --[[
          name: ticketButton
          line: 351
          upvalues:
            ui (copy, index: 1)
            SkinArt (copy, index: 2)
            ui2 (copy, index: 3)
        ]]
        local v540 = ui.Button(options)
        local v541 = SkinArt.Amount("tickets", {Size = options.TextSize or 20, ZIndex = (options.ZIndex or 1) + 1, Parent = v540.Content})
        v541.Frame.LayoutOrder = 2
        v540.Instance.SelectionImageObject = ui2

        return v540, v541
    end)({Name = "Open", Text = "OPEN", TextSize = 20, Style = "Primary", ZIndex = 23, Sound = false, Size = udim2FromOffset(260, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Parent = parent2})
    local v542 = ui.Button({Name = "Soon", Text = "", TextSize = 18, Style = "Dark", Enabled = false, ZIndex = 23, Size = udim2FromOffset(320, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Icon = ui.Glyph("lock-closed", 18, colors.TextMuted), Parent = parent2})
    v542.Label.AutoLocalize = false
    local v543 = {}

    local function buildContents(a545)
        --[[
          name: buildContents
          line: 1190
          upvalues:
            v543 (copy, index: 1)
            weaponIcon (copy, index: 2)
            parent3 (copy, index: 3)
            data (copy, index: 4)
            ordered (copy, index: 5)
            ui (copy, index: 6)
            colors (copy, index: 7)
            label (copy, index: 8)
            fonts (copy, index: 9)
            weaponInfo (copy, index: 10)
            udim2FromOffset (copy, index: 11)
            SkinArt (copy, index: 12)
            skins (copy, index: 13)
            theme (copy, index: 14)
            fillSplit (copy, index: 15)
            ui6 (copy, index: 16)
        ]]
        for _, v547 in v543 do
            weaponIcon.Set(v547, nil)
        end

        table.clear(v543)

        for _, child in parent3:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local v550 = data.Odds(a545)

        for layoutOrder, v552 in ordered(a545) do
            local v553 = data.Get(v552)
            local v554 = data.Rarity(v553.rarity)
            local parent = ui.new("Frame", {Name = v552, LayoutOrder = layoutOrder, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 22, (ui.Corner(12)), Parent = parent3})
            ui.Gradient(v554.color:Lerp(colors.Panel, 0.6), colors.PanelLo, 90).Parent = parent
            ui.Stroke(v554.color, 1.5, 0.45).Parent = parent
            ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromScale(1, 0.7), ImageColor3 = v554.color, Parent = parent})
            local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 23, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, -12, 0.56, 0), Parent = parent})
            weaponIcon.Set(ui2, v553.weapon, {glow = false, outline = false, skin = v552, spin = 3 <= v554.rank})
            table.insert(v543, ui2)
            label({Name = "SkinName", AutoLocalize = false, TextSize = 17, ZIndex = 23, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -48), Size = UDim2.new(1, -20, 0, 20), Text = string.upper(v553.name), FontFace = fonts.Display, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
            label({Name = "Weapon", TextSize = 11, ZIndex = 23, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -32), Size = UDim2.new(1, -20, 0, 14), Text = string.upper(weaponInfo.Name(v553.weapon)), TextColor3 = colors.TextMuted, Parent = parent})
            local parent2 = ui.new("Frame", {Name = "Strip", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = v554.color, ZIndex = 23, (ui.Corner(12)), Parent = parent})
            ui.new("Frame", {Name = "Cap", BorderSizePixel = 0, ZIndex = 23, Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = v554.color, Parent = parent2})
            label({Name = "Rarity", TextSize = 11, ZIndex = 24, Position = udim2FromOffset(10, 0), Size = UDim2.new(0.6, -10, 1, 0), Text = v554.name, TextColor3 = SkinArt.TextOn(v554.color), Parent = parent2})
            local v558 = {Name = "Chance", AutoLocalize = false, TextSize = 14, ZIndex = 24, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0.4, 0, 1, 0)}
            local v559 = (v550[v552] or 0) * 100
            v558.Text = string.format("%." .. 2 .. "f%%", v559)
            v558.FontFace = fonts.Display
            v558.TextColor3 = SkinArt.TextOn(v554.color)
            v558.TextXAlignment = Enum.TextXAlignment.Right
            v558.Parent = parent2
            label(v558)

            if skins.Owns(v552) then
                local parent4 = ui.new("Frame", {Name = "Owned", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(24, 24), BackgroundColor3 = colors.Success, ZIndex = 24, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = parent})
                ui.Icon("check", 14, colors.TextDark, {ZIndex = 25, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent4})
            end
        end

        fillSplit(ui6, a545, 12)

        for _, descendant in ui6:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 22
            end
        end
    end

    local function layoutContents()
        --[[
          name: layoutContents
          line: 1229
          upvalues:
            win (copy, index: 1)
            compact (ref,  index: 2)
            parent2 (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            ui5 (copy, index: 5)
            v531 (copy, index: 6)
            parent3 (copy, index: 7)
            ui6 (copy, index: 8)
            v536 (copy, index: 9)
        ]]
        local v564
        local v565
        local offset = win.Holder.Size.X.Offset
        local offset2 = win.Holder.Size.Y.Offset
        local v568 = offset - 40
        local v569 = compact and 1100 or 960
        local v570 = math.min(v568, v569)
        parent2.Size = udim2FromOffset(v570, (math.min(offset2 - 30, 640)))
        local v571 = v570 - 36 - 8

        if compact then
            v564 = 150
        else
            v564 = 170
        end

        local clampedValue = math.clamp(math.floor(v571 / v564), 3, 6)
        local flooredValue = math.floor((((v570 - 36) - 8) - 14 - ((clampedValue - 1) * 10)) / clampedValue)
        ui5.CellSize = udim2FromOffset(flooredValue, (math.floor(flooredValue * 1.18)))
        v531.Visible = not compact

        if compact then
            v565 = 56
        else
            v565 = 80
        end

        parent3.Position = udim2FromOffset(18, v565)
        local newUDim2 = UDim2.new
        local v575 = compact and 56 or 80
        local v576 = -v575
        local v577 = compact and 110 or 150
        parent3.Size = newUDim2(1, -36, 1, v576 - v577)
        newUDim2 = UDim2.new
        local v578 = compact and -76 or -114
        ui6.Position = newUDim2(0, 24, 1, v578)
        v536.Visible = not compact
    end

    openContents = function(a579)
        --[[
          name: openContents
          line: 1243
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            v529 (ref,  index: 3)
            v530 (copy, index: 4)
            uiStroke (copy, index: 5)
            v537 (copy, index: 6)
            v542 (copy, index: 7)
            v536 (copy, index: 8)
            v538 (copy, index: 9)
            a25 (copy, index: 10)
            fmtLeft2 (copy, index: 11)
            layoutContents (copy, index: 12)
            buildContents (copy, index: 13)
            ancestor (copy, index: 14)
            ui (copy, index: 15)
            theme (copy, index: 16)
            parent2 (copy, index: 17)
            guiService (copy, index: 18)
            v532 (copy, index: 19)
        ]]
        local v580 = data.Crate(a579)

        if not v580 or #v580.skins == 0 or skins.CrateState(a579) == "off" then
            return
        end

        v529 = a579
        local v581 = skins.CrateLook(a579)
        local v582, v583 = skins.CrateState(a579)
        v530.Text = v581.name
        uiStroke.Color = v581.accent
        local visible = v582 ~= "open"
        local v585 = data.RobuxOnly(a579)
        v537.Instance.Visible = not visible and not v585
        v542.Instance.Visible = visible
        local text2 = 0 < skins.FreeOpens(a579) and "Each open rolls a rarity first, then one of its skins evenly."
            or v585
                and "Robux only. Each open rolls a rarity first, then one of its skins evenly. A duplicate gives tickets back."
            or "Each open rolls a rarity first, then one of its skins evenly. Tickets and Robux have the same odds. A duplicate gives tickets back."
        v536.Text = text2
        v538.Set(skins.CratePrice(a579))
        local v587 = skins.Tickets()
        local style = not (skins.CratePrice(a579) <= v587) and "Dark" or "Primary"
        v537:SetStyle(style)
        local text = if v583 then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(v583 - skins.Now())) else a25.Loc.T("COMING SOON")
        v542:SetText(text)
        layoutContents()
        buildContents(a579)
        ancestor.Visible = true
        ancestor.BackgroundTransparency = 1
        ui.Tween(ancestor, theme.Tween.Smooth, {BackgroundTransparency = 0.35})
        ui.SlideIn(parent2, Vector2.new(0, 24), theme.Tween.Pop, UDim2.fromScale(0.5, 0.5))
        a25.Sounds.Play("Open")

        if ui.Gamepad then
            guiService.SelectedObject = if not visible and not v585 then v537.Instance else v532
        end
    end

    local function closeContents()
        --[[
          name: closeContents
          line: 1275
          upvalues:
            ancestor (copy, index: 1)
            v543 (copy, index: 2)
            weaponIcon (copy, index: 3)
            guiService (copy, index: 4)
            v144 (copy, index: 5)
            v529 (ref,  index: 6)
        ]]
        if not ancestor.Visible then
            return
        end

        ancestor.Visible = false

        for _, v592 in v543 do
            weaponIcon.Set(v592, nil)
        end

        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(ancestor) then
            guiService.SelectedObject = nil

            for _, v595 in v144 do
                if v595.id == v529 and v595.odds then
                    guiService.SelectedObject = v595.odds.Instance
                end
            end
        end
    end

    v532.Activated:Connect(closeContents)
    ancestor.Activated:Connect(closeContents)
    v537.Activated:Connect(
        function()
            --[[
              line: 1295
              upvalues:
                openCrate (ref,  index: 1)
                v529 (ref,  index: 2)
                v537 (copy, index: 3)
            ]]
            openCrate(v529, v537.Instance)
        end
    )
    local v596 = nil

    v351 = CratePreview.Mount(
        a25,
        {
            win = win,
            parent = content,
            selectionLook = ui2,
            openCrate = (function(a597, a598)
                --[[
                  name: openCrate
                  line: 1305
                  upvalues:
                    openCrate (ref, index: 1)
                ]]
                openCrate(a597, a598)
            end),
            buyCrate = (function(a599, a600, a601)
                --[[
                  name: buyCrate
                  line: 1308
                  upvalues:
                    buyCrate (ref, index: 1)
                ]]
                buyCrate(a599, a600, a601)
            end),
            getTickets = (function()
                --[[
                  name: getTickets
                  line: 122
                  upvalues:
                    a25 (copy, index: 1)
                ]]
                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                    return true
                end

                return false
            end),
            robuxText = robuxText,
            saveBadge = saveBadge,
            mockPrice = mockPrice,
            mockPriceSignature = mockPriceSignature,
            fmtLeft = (function(a602: number)
                --[[
                  name: fmtLeft
                  line: 86
                  upvalues:
                    a25 (copy, index: 1)
                    fmtLeft2 (copy, index: 2)
                ]]
                return a25.Loc.T(fmtLeft2(a602))
            end),
            onBack = (function()
                --[[
                  name: onBack
                  line: 1317
                  upvalues:
                    v596 (ref, index: 1)
                ]]
                v596()
            end)
        }
    )

    openPreview = function(a603, a604)
        --[[
          name: openPreview
          line: 1321
          upvalues:
            skins (copy, index: 1)
            ancestor (copy, index: 2)
            closeContents (copy, index: 3)
            v351 (ref,  index: 4)
            parent (copy, index: 5)
        ]]
        if skins.CrateState(a603) == "off" then
            return false
        end

        if ancestor.Visible then
            closeContents()
        end

        if not v351.Show(a603, a604) then
            return false
        end

        parent.Visible = false

        return true
    end

    v596 = function()
        --[[
          line: 1334
          upvalues:
            v351 (ref,  index: 1)
            parent (copy, index: 2)
            v144 (copy, index: 3)
            ui (copy, index: 4)
            guiService (copy, index: 5)
        ]]
        if not v351.Shown() then
            return
        end

        local v605 = v351.CrateId()
        v351.Hide()
        parent.Visible = true

        for v606, v607 in v144 do
            ui.Enter(v607.holder, Vector2.new(-18, 0), ((v606 - 1) * 0.04) + 0.02)
            v607.lastTurn = os.clock() + ((v606 - 1) * 0.8)
        end

        if ui.Gamepad then
            for _, v609 in v144 do
                if v609.id == v605 and v609.previewBtn then
                    guiService.SelectedObject = v609.previewBtn
                end
            end
        end
    end

    local v610 = false
    local stepped = false

    local function stepAside(a613)
        --[[
          name: stepAside
          line: 1357
          upvalues:
            stepped (ref,  index: 1)
            win (copy, index: 2)
        ]]
        stepped = a613
        win.Holder.Visible = not a613
    end

    local function setOpenEnabled(a615: boolean)
        --[[
          name: setOpenEnabled
          line: 1361
          upvalues:
            v144 (copy, index: 1)
            v537 (copy, index: 2)
            v351 (ref,  index: 3)
        ]]
        for _, v617 in v144 do
            if v617.open then
                v617.open:SetEnabled(a615)
            end
        end

        v537:SetEnabled(a615)
        v351.SetOpenEnabled(a615)
    end

    local function mainButton(a619)
        --[[
          name: mainButton
          line: 1370
          upvalues:
            v351 (ref,  index: 1)
            v144 (copy, index: 2)
        ]]
        if v351.Shown() and v351.CrateId() == a619 then
            return v351.OpenButton() or v351.DefaultSelect()
        end

        for _, v621 in v144 do
            if v621.id == a619 then
                if v621.open or v621.robuxMain then
                    local v622 = v621.open or v621.robuxMain
                    return v622.Instance
                end
            end
        end

        return nil
    end

    local function onRevealClosed(a624)
        --[[
          name: onRevealClosed
          line: 1381
          upvalues:
            stepped (ref,  index: 1)
            win (copy, index: 2)
            a25 (copy, index: 3)
            v49 (copy, index: 4)
            paintSubtitle (copy, index: 5)
            v144 (copy, index: 6)
            paintCard (copy, index: 7)
            v351 (ref,  index: 8)
            ui (copy, index: 9)
            guiService (copy, index: 10)
            mainButton (copy, index: 11)
        ]]
        return function(a625)
            --[[
              line: 1382
              upvalues:
                stepped (ref,  index: 1)
                win (copy, index: 2)
                a25 (copy, index: 3)
                v49 (copy, index: 4)
                paintSubtitle (copy, index: 5)
                v144 (copy, index: 6)
                paintCard (copy, index: 7)
                v351 (ref,  index: 8)
                ui (copy, index: 9)
                guiService (copy, index: 10)
                mainButton (copy, index: 11)
                a624 (copy, index: 12)
            ]]
            stepped = false
            win.Holder.Visible = true

            if a625 then
                local v626

                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                    v626 = true
                else
                    v626 = false
                end

                if v626 then
                    return
                end
            end

            if not win.IsOpen then
                return
            end

            v49.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus
            local v628 = a25.MenuManager.Has("Quests")
                and function()
                    --[[
                      line: 149
                      upvalues:
                        a25 (copy, index: 1)
                    ]]
                    if a25.MenuManager.Has("Quests") then
                        a25.MenuManager.Open("Quests")
                    end
                end
                or nil
            setPlus("tickets", v628)

            for _, v630 in v144 do
                paintCard(v630)
            end

            if v351 then
                v351.Paint()
            end

            if ui.Gamepad then
                guiService.SelectedObject = mainButton(a624)
            end
        end
    end

    openCrate = function(a631, a632)
        --[[
          name: openCrate
          line: 1397
          upvalues:
            skins (copy, index: 1)
            v610 (ref,  index: 2)
            data (copy, index: 3)
            a25 (copy, index: 4)
            ui (copy, index: 5)
            v49 (copy, index: 6)
            setOpenEnabled (copy, index: 7)
            paintSubtitle (copy, index: 8)
            win (copy, index: 9)
            v144 (copy, index: 10)
            paintCard (copy, index: 11)
            v351 (ref,  index: 12)
            closeContents (copy, index: 13)
            stepped (ref,  index: 14)
            crateOpen (copy, index: 15)
            guiService (copy, index: 16)
            mainButton (copy, index: 17)
        ]]
        local free = 0 < skins.FreeOpens(a631)

        if not v610 and skins.CrateState(a631) == "open" then
            if data.RobuxOnly(a631) then
                if not free then
                    return
                end
            end

            local v634 = skins.CratePrice(a631)

            if not free then
                if skins.Tickets() < v634 then
                    a25.Sounds.Play("Error")
                    ui.Shake(a632, 6)
                    a25.Toast(string.format("You need %d more tickets", v634 - skins.Tickets()), "warning")
                    v49.Bump("tickets")

                    return
                end
            end

            v610 = true
            setOpenEnabled(false)
            local keysBefore = skins.Tickets()
            local v636, v637 = skins.Open(a631)
            v610 = false
            setOpenEnabled(true)

            if v636 then
                if not win.IsOpen then
                    return
                end

                a25.Sounds.Play("Click")
                closeContents()
                stepped = true
                win.Holder.Visible = false

                if not crateOpen.Play(
                    a631,
                    v637,
                    {
                        keysBefore = keysBefore,
                        free = free,
                        onClose = (function(a638)
                            --[[
                              line: 1382
                              upvalues:
                                stepped (ref,  index: 1)
                                win (copy, index: 2)
                                a25 (copy, index: 3)
                                v49 (copy, index: 4)
                                paintSubtitle (copy, index: 5)
                                v144 (copy, index: 6)
                                paintCard (copy, index: 7)
                                v351 (ref,  index: 8)
                                ui (copy, index: 9)
                                guiService (copy, index: 10)
                                mainButton (copy, index: 11)
                                a631 (copy, index: 12)
                            ]]
                            stepped = false
                            win.Holder.Visible = true

                            if a638 then
                                local v639

                                if a25.MenuManager.Has("Quests") then
                                    a25.MenuManager.Open("Quests")
                                    v639 = true
                                else
                                    v639 = false
                                end

                                if v639 then
                                    return
                                end
                            end

                            if not win.IsOpen then
                                return
                            end

                            v49.Refresh(true)
                            paintSubtitle()
                            win.Title.Text = "SHOP"
                            local setPlus = v49.SetPlus
                            local v641 = a25.MenuManager.Has("Quests")
                                and function()
                                    --[[
                                      line: 149
                                      upvalues:
                                        a25 (copy, index: 1)
                                    ]]
                                    if a25.MenuManager.Has("Quests") then
                                        a25.MenuManager.Open("Quests")
                                    end
                                end
                                or nil
                            setPlus("tickets", v641)

                            for _, v643 in v144 do
                                paintCard(v643)
                            end

                            if v351 then
                                v351.Paint()
                            end

                            if ui.Gamepad then
                                guiService.SelectedObject = mainButton(a631)
                            end
                        end)
                    }
                )
                then
                    stepped = false
                    win.Holder.Visible = true
                    a25.Toast("Opened: check your skins in the locker", "info")
                end

                return
            end

            local v644
            a25.Sounds.Play("Error")
            ui.Shake(a632, 6)
            a25.Toast(tostring(v637), "error")
            v49.Refresh(nil)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus

            if a25.MenuManager.Has("Quests") then
                v644 = function()
                    --[[
                      line: 149
                      upvalues:
                        a25 (copy, index: 1)
                    ]]
                    if a25.MenuManager.Has("Quests") then
                        a25.MenuManager.Open("Quests")
                    end
                end
            else
                v644 = nil
            end

            setPlus("tickets", v644)

            for _, v647 in v144 do
                paintCard(v647)
            end

            if v351 then
                v351.Paint()
            end
        end
    end

    buyCrate = function(a648, a649, a650)
        --[[
          name: buyCrate
          line: 1435
          upvalues:
            skins (copy, index: 1)
            economy (copy, index: 2)
            a25 (copy, index: 3)
            ui (copy, index: 4)
            v49 (copy, index: 5)
            paintSubtitle (copy, index: 6)
            win (copy, index: 7)
            v144 (copy, index: 8)
            paintCard (copy, index: 9)
            v351 (ref,  index: 10)
        ]]
        if not skins.CanBuyCrate(a648) or skins.CrateState(a648) ~= "open" then
            return
        end

        if economy.Pending(skins.CrateProduct(a648, a649)) then
            return
        end

        a25.Sounds.Play("Click")

        if not skins.BuyCrate(a648, a649) then
            ui.Shake(a650, 5)
        end

        v49.Refresh(nil)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v652 = a25.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 149
                  upvalues:
                    a25 (copy, index: 1)
                ]]
                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v652)

        for _, v654 in v144 do
            paintCard(v654)
        end

        if v351 then
            v351.Paint()
        end
    end

    local function preloadReveal()
        --[[
          name: preloadReveal
          line: 1451
          upvalues:
            skins (copy, index: 1)
            CreatorReveal (copy, index: 2)
            a25 (copy, index: 3)
        ]]
        local creatorCrate = game:GetService("Players").LocalPlayer:GetAttribute("CreatorCrate")

        if type(creatorCrate) == "string" and skins.Creator(creatorCrate) then
            CreatorReveal.Preload(a25, creatorCrate)
        end
    end

    game:GetService("Players").LocalPlayer:GetAttributeChangedSignal("CreatorCrate"):Connect(preloadReveal)
    task.delay(4, preloadReveal)

    revealCreator = function(a657)
        --[[
          name: revealCreator
          line: 1459
          upvalues:
            crateOpen (copy, index: 1)
            stepped (ref,  index: 2)
            a25 (copy, index: 3)
            closeContents (copy, index: 4)
            win (copy, index: 5)
            CreatorReveal (copy, index: 6)
            skins (copy, index: 7)
            state (copy, index: 8)
            buildCards (copy, index: 9)
            layoutWindow (copy, index: 10)
            v49 (copy, index: 11)
            paintSubtitle (copy, index: 12)
            v144 (copy, index: 13)
            paintCard (copy, index: 14)
            v351 (ref,  index: 15)
            weaponIcon (copy, index: 16)
            fillFan (copy, index: 17)
            showPreview (copy, index: 18)
            theme (copy, index: 19)
            ui (copy, index: 20)
            openCrate (ref,  index: 21)
            mainButton (copy, index: 22)
        ]]
        if not crateOpen.IsPlaying() and not stepped then
            a25.Sounds.Play("Click")
            closeContents()
            stepped = true
            win.Holder.Visible = false

            if not CreatorReveal.Play(
                a25,
                a657,
                function(a658)
                    --[[
                      line: 1466
                      upvalues:
                        skins (copy, index: 1)
                        a657 (copy, index: 2)
                        stepped (ref,  index: 3)
                        win (copy, index: 4)
                        state (copy, index: 5)
                        a25 (copy, index: 6)
                        buildCards (copy, index: 7)
                        layoutWindow (copy, index: 8)
                        v49 (copy, index: 9)
                        paintSubtitle (copy, index: 10)
                        v144 (copy, index: 11)
                        paintCard (copy, index: 12)
                        v351 (ref,  index: 13)
                        weaponIcon (copy, index: 14)
                        fillFan (copy, index: 15)
                        showPreview (copy, index: 16)
                        theme (copy, index: 17)
                        ui (copy, index: 18)
                        openCrate (ref,  index: 19)
                        mainButton (copy, index: 20)
                    ]]
                    skins.SetCreatorRevealed(a657, true)
                    stepped = false
                    win.Holder.Visible = true

                    if not win.IsOpen then
                        if not a658 or state.InMatch() then
                            return
                        end

                        a25.MenuManager.Open("Shop")
                    end

                    if buildCards() then
                        layoutWindow()
                        v49.Refresh(true)
                        paintSubtitle()
                        win.Title.Text = "SHOP"
                        local setPlus = v49.SetPlus
                        local v660 = a25.MenuManager.Has("Quests")
                            and function()
                                --[[
                                  line: 149
                                  upvalues:
                                    a25 (copy, index: 1)
                                ]]
                                if a25.MenuManager.Has("Quests") then
                                    a25.MenuManager.Open("Quests")
                                end
                            end
                            or nil
                        setPlus("tickets", v660)

                        for _, v662 in v144 do
                            paintCard(v662)
                        end

                        if v351 then
                            v351.Paint()
                        end

                        for v663, v664 in v144 do
                            weaponIcon.PreloadSkins(v664.skins)

                            if #v664.skins ~= 0 then
                                if v664.fan then
                                    fillFan(v664)
                                else
                                    v664.previewIdx = (v664.previewIdx % #v664.skins) + 1
                                    showPreview(v664, v664.skins[v664.previewIdx], true)
                                end
                            end

                            if v664.state ~= "open" or not (0 < #v664.skins) then
                                ui.Enter(v664.holder, Vector2.new(0, 18), (v663 * 0.05) + 0.04)
                            else
                                local fx = v664.fx
                                local v666 = {mode = "box", kind = "sparkle", speed = 30, grav = -50, size = 14, life = 1.5, box = if v664.fan then Vector2.new(260, 130) else Vector2.new(120, 70)}
                                v666.colors = {v664.look.accent, theme.Lighten(v664.look.accent, 0.35)}
                                v664.stopFx = fx:Emit(1.6, v666)
                                ui.Enter(v664.holder, Vector2.new(0, 18), (v663 * 0.05) + 0.04)
                            end
                        end
                    end

                    if a658 then
                        task.delay(
                            0.35,
                            function()
                                --[[
                                  line: 1488
                                  upvalues:
                                    win (copy, index: 1)
                                    stepped (ref,  index: 2)
                                    openCrate (ref,  index: 3)
                                    a657 (copy, index: 4)
                                    mainButton (copy, index: 5)
                                ]]
                                if win.IsOpen and not stepped then
                                    openCrate(a657, (mainButton(a657) or win.Holder))
                                end
                            end
                        )
                    end
                end
            )
            then
                stepped = false
                win.Holder.Visible = true
            end
        end
    end

    skins.ResultsHandler = function(a667, a668)
        --[[
          line: 1501
          upvalues:
            state (copy, index: 1)
            crateOpen (copy, index: 2)
            closeContents (copy, index: 3)
            win (copy, index: 4)
            stepped (ref,  index: 5)
            a25 (copy, index: 6)
            v49 (copy, index: 7)
            paintSubtitle (copy, index: 8)
            v144 (copy, index: 9)
            paintCard (copy, index: 10)
            v351 (ref,  index: 11)
            ui (copy, index: 12)
            guiService (copy, index: 13)
            mainButton (copy, index: 14)
        ]]
        if state.InMatch() or #a668 == 0 or crateOpen.IsPlaying() then
            return false
        end

        closeContents()

        if win.IsOpen then
            stepped = true
            win.Holder.Visible = false
        end

        local v669 = {}

        for index = 2, #a668 do
            table.insert(v669, a668[index])
        end

        local play = crateOpen.Play
        local v672 = a668[1]
        local v673 = {free = true, queue = if 0 < #v669 then v669 else nil}

        v673.onClose = function(a674)
            --[[
              line: 1382
              upvalues:
                stepped (ref,  index: 1)
                win (copy, index: 2)
                a25 (copy, index: 3)
                v49 (copy, index: 4)
                paintSubtitle (copy, index: 5)
                v144 (copy, index: 6)
                paintCard (copy, index: 7)
                v351 (ref,  index: 8)
                ui (copy, index: 9)
                guiService (copy, index: 10)
                mainButton (copy, index: 11)
                a667 (copy, index: 12)
            ]]
            stepped = false
            win.Holder.Visible = true

            if a674 then
                local v675

                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                    v675 = true
                else
                    v675 = false
                end

                if v675 then
                    return
                end
            end

            if not win.IsOpen then
                return
            end

            v49.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus
            local v677 = a25.MenuManager.Has("Quests")
                and function()
                    --[[
                      line: 149
                      upvalues:
                        a25 (copy, index: 1)
                    ]]
                    if a25.MenuManager.Has("Quests") then
                        a25.MenuManager.Open("Quests")
                    end
                end
                or nil
            setPlus("tickets", v677)

            for _, v679 in v144 do
                paintCard(v679)
            end

            if v351 then
                v351.Paint()
            end

            if ui.Gamepad then
                guiService.SelectedObject = mainButton(a667)
            end
        end

        local v680 = play(a667, v672, v673)
        if not v680 then
            stepped = false
            win.Holder.Visible = true
        end

        return v680
    end

    local timestamp = os.clock()

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 1522
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                parent (copy, index: 3)
                timestamp (copy, index: 4)
                skins (copy, index: 5)
                v144 (copy, index: 6)
                v358 (copy, index: 7)
                nextPreview (copy, index: 8)
            ]]
            if not win.IsOpen or stepped or not parent.Visible then
                return
            end

            local elapsedTime = os.clock() - timestamp
            skins.Tickets()
            local timestamp2 = os.clock()

            for v685, v686 in v144 do
                local rays = v686.rays
                local rotation = rays.Rotation
                local v689 = v685 % 2 ~= 0 and 6 or -7
                rays.Rotation = rotation + (deltaTime * v689)

                if v686.crateArt then
                    local v690 = v686.state == "open" and (v686.fan and 0.018 or 0.025) or 0.01
                    v686.crateArt.Frame.Position = UDim2.fromScale(0.5, (math.sin((elapsedTime * 2.1) + v685) * v690) + 0.5)
                end

                if v686.plate then
                    local rays2 = v686.plate.rays
                    rays2.Rotation += (deltaTime * 6)
                    v686.plate.glow.ImageTransparency = (math.sin(elapsedTime * 2.2) * 0.12) + 0.42
                end

                if v686.fan then
                    for v692, v693 in v686.fan do
                        local v694 = v692 ~= 2 and (v692 ~= 3 and 0 or 1) or -1
                        local v695 = if v686.avatar and v358[v692] then v358[v692][4] else v694 * 32 + -45
                        v693.Rotation = v695 + (math.sin((elapsedTime * 0.9) + (v692 * 1.7)) * 2.2)
                    end
                elseif 2.5 <= timestamp2 - v686.lastTurn then
                    v686.lastTurn = timestamp2
                    nextPreview(v686)
                end
            end
        end
    )

    ui.Every(
        win.Root,
        1,
        function()
            --[[
              line: 1555
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                buildCards (copy, index: 3)
                layoutWindow (copy, index: 4)
                v49 (copy, index: 5)
                paintSubtitle (copy, index: 6)
                a25 (copy, index: 7)
                v144 (copy, index: 8)
                paintCard (copy, index: 9)
                v351 (ref,  index: 10)
                fillFan (copy, index: 11)
                showPreview (copy, index: 12)
                v596 (ref,  index: 13)
            ]]
            if not win.IsOpen or stepped then
                return
            end

            if not buildCards() then
                if not v351.Tick() then
                    v596()
                end

                paintSubtitle()

                for _, v697 in v144 do
                    if v697.state ~= "open" then
                        paintCard(v697)
                    end
                end

                return
            end

            layoutWindow()
            v49.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus
            local v699 = a25.MenuManager.Has("Quests")
                and function()
                    --[[
                      line: 149
                      upvalues:
                        a25 (copy, index: 1)
                    ]]
                    if a25.MenuManager.Has("Quests") then
                        a25.MenuManager.Open("Quests")
                    end
                end
                or nil
            setPlus("tickets", v699)

            for _, v701 in v144 do
                paintCard(v701)
            end

            if v351 then
                v351.Paint()
            end

            for _, v703 in v144 do
                if #v703.skins ~= 0 then
                    if v703.fan then
                        fillFan(v703)
                    else
                        v703.previewIdx = (v703.previewIdx % #v703.skins) + 1
                        showPreview(v703, v703.skins[v703.previewIdx], true)
                    end
                end
            end

            if not v351.Tick() then
                v596()
            end
        end
    )

    local canBuyCrates = skins.CanBuyCrates()

    skins.Changed:Connect(
        function()
            --[[
              line: 1582
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                skins (copy, index: 3)
                canBuyCrates (ref,  index: 4)
                layoutWindow (copy, index: 5)
                v351 (ref,  index: 6)
                v49 (copy, index: 7)
                paintSubtitle (copy, index: 8)
                a25 (copy, index: 9)
                v144 (copy, index: 10)
                paintCard (copy, index: 11)
            ]]
            if win.IsOpen and not stepped then
                local v705

                if skins.CanBuyCrates() ~= canBuyCrates then
                    canBuyCrates = skins.CanBuyCrates()
                    layoutWindow()
                    v351.Layout()
                end

                v49.Refresh(nil)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus

                if a25.MenuManager.Has("Quests") then
                    v705 = function()
                        --[[
                          line: 149
                          upvalues:
                            a25 (copy, index: 1)
                        ]]
                        if a25.MenuManager.Has("Quests") then
                            a25.MenuManager.Open("Quests")
                        end
                    end

                    v705 = v144
                else
                    v705, v705 = nil, v144
                end

                setPlus("tickets", v705)

                for _, v708 in v705 do
                    paintCard(v708)
                end

                if v351 then
                    v351.Paint()
                end
            end
        end
    )

    economy.Changed:Connect(
        function()
            --[[
              line: 1593
              upvalues:
                win (copy, index: 1)
                v144 (copy, index: 2)
                paintCard (copy, index: 3)
                v351 (ref,  index: 4)
            ]]
            if win.IsOpen then
                for _, v710 in v144 do
                    paintCard(v710)
                end

                v351.Paint()
            end
        end
    )

    wallet.Changed:Connect(
        function()
            --[[
              line: 1602
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                v49 (copy, index: 3)
                v144 (copy, index: 4)
                paintCard (copy, index: 5)
                v351 (ref,  index: 6)
            ]]
            if win.IsOpen and not stepped then
                v49.Refresh()

                for _, v712 in v144 do
                    paintCard(v712)
                end

                v351.Paint()
            end
        end
    )

    local function defaultSelect()
        --[[
          name: defaultSelect
          line: 1613
          upvalues:
            crateOpen (copy, index: 1)
            ancestor (copy, index: 2)
            v537 (copy, index: 3)
            v532 (copy, index: 4)
            v351 (ref,  index: 5)
            v144 (copy, index: 6)
        ]]
        if crateOpen.IsPlaying() then
            return crateOpen.Select()
        end

        if ancestor.Visible then
            if v537.Instance.Visible then
                return v537.Instance
            end

            return v532
        end

        if v351.Shown() then
            return v351.DefaultSelect()
        end

        if v144[1] and v144[1].plate then
            return v144[1].plate.button.Instance
        end

        for _, v715 in v144 do
            if v715.open then
                return v715.open.Instance
            end
        end

        if v144[1] and v144[1].odds then
            return v144[1].odds.Instance
        end

        return nil
    end

    local function openWindow(window)
        --[[
          name: openWindow
          line: 1635
          upvalues:
            win (copy, index: 1)
            openContents (ref,  index: 2)
            openPreview (ref,  index: 3)
            buildCards (copy, index: 4)
            ui3 (copy, index: 5)
            layoutWindow (copy, index: 6)
            ancestor (copy, index: 7)
            stepped (ref,  index: 8)
            v351 (ref,  index: 9)
            parent (copy, index: 10)
            v49 (copy, index: 11)
            paintSubtitle (copy, index: 12)
            a25 (copy, index: 13)
            v144 (copy, index: 14)
            paintCard (copy, index: 15)
            weaponIcon (copy, index: 16)
            fillFan (copy, index: 17)
            showPreview (copy, index: 18)
            theme (copy, index: 19)
            ui (copy, index: 20)
            guiService (copy, index: 21)
            defaultSelect (copy, index: 22)
        ]]
        local crate = type(window) == "table" and type(window.crate) == "string" and window.crate or nil
        local skin = type(window) == "table" and type(window.skin) == "string" and window.skin or nil
        local odds = type(window) == "table" and window.odds == true

        if win.IsOpen then
            if crate and odds then
                openContents(crate)
                return
            end

            if crate then
                openPreview(crate, skin)
            end

            return
        end

        buildCards(true)
        ui3.CanvasPosition = Vector2.zero
        layoutWindow()
        ancestor.Visible = false
        stepped = false
        win.Holder.Visible = true
        v351.Hide()
        parent.Visible = true
        win:Open()

        if crate and not odds then
            openPreview(crate, skin)
        end

        v49.Refresh(true)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v722 = a25.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 149
                  upvalues:
                    a25 (copy, index: 1)
                ]]
                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v722)

        for _, v724 in v144 do
            paintCard(v724)
        end

        if v351 then
            v351.Paint()
        end

        for v725, v726 in v144 do
            weaponIcon.PreloadSkins(v726.skins)
            v726.previewIdx = 0
            v726.lastTurn = os.clock() + ((v725 - 1) * 0.8)

            if #v726.skins ~= 0 then
                if v726.fan then
                    fillFan(v726)
                else
                    v726.previewIdx = (v726.previewIdx % #v726.skins) + 1
                    showPreview(v726, v726.skins[v726.previewIdx], true)
                end
            end

            if v726.state == "open" then
                if not (0 < #v726.skins) then
                    continue
                end

                local fx = v726.fx
                local v728 = {mode = "box", kind = "sparkle", speed = 30, grav = -50, size = 14, life = 1.5, box = if v726.fan then Vector2.new(260, 130) else Vector2.new(120, 70)}
                v728.colors = {v726.look.accent, theme.Lighten(v726.look.accent, 0.35)}
                v726.stopFx = fx:Emit(1.6, v728)
            end
        end

        for v729, v730 in v144 do
            ui.Enter(v730.holder, Vector2.new(0, 18), (v729 * 0.05) + 0.04)
        end

        if a25.SeenShop then
            a25.SeenShop()
        end

        if crate and odds then
            task.delay(
                0.25,
                function()
                    --[[
                      line: 1676
                      upvalues:
                        win (copy, index: 1)
                        openContents (ref,  index: 2)
                        crate (copy, index: 3)
                    ]]
                    if win.IsOpen then
                        openContents(crate)
                    end
                end
            )
        end

        if ui.Gamepad then
            task.defer(
                function()
                    --[[
                      line: 1683
                      upvalues:
                        guiService (copy, index: 1)
                        defaultSelect (copy, index: 2)
                    ]]
                    guiService.SelectedObject = defaultSelect()
                end
            )
        end
    end

    local function closeWindow(a732)
        --[[
          name: closeWindow
          line: 1688
          upvalues:
            crateOpen (copy, index: 1)
            closeContents (copy, index: 2)
            v351 (ref,  index: 3)
            v144 (copy, index: 4)
            guiService (copy, index: 5)
            win (copy, index: 6)
        ]]
        if crateOpen.IsPlaying() then
            crateOpen.Stop()
        end

        closeContents()
        v351.Hide()

        for _, v734 in v144 do
            if v734.stopFx then
                v734.stopFx()
                v734.stopFx = nil
            end

            v734.fx:Clear()
        end

        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(win.Root) then
            guiService.SelectedObject = nil
        end

        win:Close(a732)
    end

    local function back()
        --[[
          name: back
          line: 1708
          upvalues:
            crateOpen (copy, index: 1)
            CreatorReveal (copy, index: 2)
            ancestor (copy, index: 3)
            closeContents (copy, index: 4)
            v351 (ref,  index: 5)
            v596 (ref,  index: 6)
        ]]
        if crateOpen.IsPlaying() then
            return crateOpen.Back()
        end

        if CreatorReveal.IsPlaying() then
            return true
        end

        if ancestor.Visible then
            closeContents()
            return true
        end

        if v351.Shown() then
            v596()
            return true
        end

        return false
    end

    a25.MenuManager.Register("Shop", {open = openWindow, close = closeWindow, select = defaultSelect, back = back})

    state.PlayerStateChanged:Connect(
        function(a737)
            --[[
              line: 1731
              upvalues:
                a25 (copy, index: 1)
            ]]
            if a737 == "Match" and a25.MenuManager.IsOpen("Shop") then
                a25.MenuManager.Close("Shop", true)
            end
        end
    )

    local function relayout()
        --[[
          name: relayout
          line: 1736
          upvalues:
            win (copy, index: 1)
            layoutWindow (copy, index: 2)
            ancestor (copy, index: 3)
            layoutContents (copy, index: 4)
            v351 (ref,  index: 5)
            v49 (copy, index: 6)
            paintSubtitle (copy, index: 7)
            a25 (copy, index: 8)
            v144 (copy, index: 9)
            paintCard (copy, index: 10)
        ]]
        if win.IsOpen then
            layoutWindow()

            if ancestor.Visible then
                layoutContents()
            end

            v351.Layout()
            win.Refit()
            v49.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus
            local v740 = a25.MenuManager.Has("Quests")
                and function()
                    --[[
                      line: 149
                      upvalues:
                        a25 (copy, index: 1)
                    ]]
                    if a25.MenuManager.Has("Quests") then
                        a25.MenuManager.Open("Quests")
                    end
                end
                or nil
            setPlus("tickets", v740)

            for _, v742 in v144 do
                paintCard(v742)
            end

            if v351 then
                v351.Paint()
            end
        end
    end

    ui.LayoutChanged:Connect(relayout)
    ui.OnResize(relayout)

    a25.Debug.shop = function(a743, stateKey, a745)
        --[[
          line: 1759
          upvalues:
            a25 (copy, index: 1)
            skins (copy, index: 2)
            win (copy, index: 3)
            layoutWindow (copy, index: 4)
            ancestor (copy, index: 5)
            layoutContents (copy, index: 6)
            v351 (ref,  index: 7)
            v49 (copy, index: 8)
            paintSubtitle (copy, index: 9)
            v144 (copy, index: 10)
            paintCard (copy, index: 11)
            openContents (ref,  index: 12)
            closeContents (copy, index: 13)
            mainButton (copy, index: 14)
            openCrate (ref,  index: 15)
            buyCrate (ref,  index: 16)
            revealCreator (ref,  index: 17)
            CreatorReveal (copy, index: 18)
            ui3 (copy, index: 19)
            v99 (copy, index: 20)
            scrollTo (copy, index: 21)
            v529 (ref,  index: 22)
            v543 (copy, index: 23)
            stepped (ref,  index: 24)
            crateOpen (copy, index: 25)
            guiService (copy, index: 26)
            v104 (copy, index: 27)
            v105 (copy, index: 28)
        ]]
        local viewports
        local contents

        if a743 == "open" then
            local crate
            local open = a25.MenuManager.Open
            local v750 = {}

            if type(stateKey) ~= "string" then
                crate = nil
            else
                crate = stateKey
            end

            v750.crate = crate
            open("Shop", v750)
        elseif a743 == "mock" then
            local v751

            if type(stateKey) ~= "table" then
                v751 = {shop = true, tickets = 35, robux = true}
            else
                v751 = stateKey
            end

            if v751.shop == nil then
                v751.shop = true
            end

            skins.SetMock(v751)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v351.Layout()
                win.Refit()
                v49.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus
                local v753 = a25.MenuManager.Has("Quests")
                    and function()
                        --[[
                          line: 149
                          upvalues:
                            a25 (copy, index: 1)
                        ]]
                        if a25.MenuManager.Has("Quests") then
                            a25.MenuManager.Open("Quests")
                        end
                    end
                    or nil
                setPlus("tickets", v753)

                for _, v755 in v144 do
                    paintCard(v755)
                end

                if v351 then
                    v351.Paint()
                end
            end
        elseif a743 == "unmock" then
            skins.SetMock(nil)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v351.Layout()
                win.Refit()
                v49.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus
                local v757 = a25.MenuManager.Has("Quests")
                    and function()
                        --[[
                          line: 149
                          upvalues:
                            a25 (copy, index: 1)
                        ]]
                        if a25.MenuManager.Has("Quests") then
                            a25.MenuManager.Open("Quests")
                        end
                    end
                    or nil
                setPlus("tickets", v757)

                for _, v759 in v144 do
                    paintCard(v759)
                end

                if v351 then
                    v351.Paint()
                end
            end
        elseif a743 == "state" and type(stateKey) == "string" then
            local v760 = skins.Mock() or {shop = true, tickets = 35, robux = true}
            v760.states = v760.states or {}
            v760.states[stateKey] = a745 ~= "soon" and "open" or "soon"
            skins.SetMock(v760)
        elseif a743 == "tickets" and skins.Mock() then
            local v761 = skins.Mock()
            v761.tickets = tonumber(stateKey) or 0
            skins.SetMock(v761)
        elseif a743 == "contents" and type(stateKey) == "string" then
            openContents(stateKey)
        elseif a743 == "closeContents" then
            closeContents()
        elseif a743 == "open1" then
            local v762

            if type(stateKey) ~= "string" then
                v762 = v144[1] and v144[1].id
            else
                v762 = stateKey
            end

            local v763 = v762 and mainButton(v762)

            if v762 and v763 then
                task.spawn(openCrate, v762, v763)
            end
        elseif a743 == "buy" and type(stateKey) == "string" then
            task.spawn(buyCrate, stateKey, a745 == true, win.Holder)
        elseif a743 == "reveal" then
            local v764
            local taskSpawn = task.spawn
            local revealCreator2 = revealCreator

            if type(stateKey) ~= "string" then
                v764 = "tanqr"
            else
                v764 = stateKey
            end

            taskSpawn(revealCreator2, v764)
        elseif a743 == "zap" then
            for _, v768 in v144 do
                if v768.avatar then
                    v768.avatar:Zap((tonumber(stateKey)))
                end
            end
        elseif a743 == "revealClose" then
            CreatorReveal.Close(stateKey == true)
        elseif a743 == "scroll" then
            local v769 = stateKey ~= -1 and 1 or -1
            local x = ui3.CanvasPosition.X
            local offset = ui3.CanvasSize.X.Offset
            local v772 = not (0 < offset) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
            scrollTo((math.floor((x / v772 / v99.step) + 0.5) + v769) * v99.step)
        elseif a743 == "fit" then
            v99.forceFit = tonumber(stateKey)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v351.Layout()
                win.Refit()
                v49.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus
                local v774 = a25.MenuManager.Has("Quests")
                    and function()
                        --[[
                          line: 149
                          upvalues:
                            a25 (copy, index: 1)
                        ]]
                        if a25.MenuManager.Has("Quests") then
                            a25.MenuManager.Open("Quests")
                        end
                    end
                    or nil
                setPlus("tickets", v774)

                for _, v776 in v144 do
                    paintCard(v776)
                end

                if v351 then
                    v351.Paint()
                end
            end
        end

        local v777 = 0
        viewports = v777

        for _, descendant in win.Root:GetDescendants() do
            if descendant:IsA("ViewportFrame") then
                viewports += 1
            end
        end

        local parts = {}

        for _, v782 in v144 do
            local stringFormat = string.format
            local id = v782.id
            local state = v782.state
            local text = v782.main.Label.Text
            local v787

            if not v782.buy3 or not v782.buy3.Instance.Visible then
                v787 = "no robux"
                table.insert(parts, stringFormat("%s:%s %s | %s", id, state, text, v787))
            else
                local v788

                if v782.buy1 then
                    v788 = v782.buy1.Label.Text
                else
                    v788 = not v782.robuxMain and "" or v782.robuxMain.Label.Text
                end

                v787 = v788 .. " / " .. v782.buy3.Label.Text
                table.insert(parts, stringFormat("%s:%s %s | %s", id, state, text, v787))
            end
        end

        local v789 = {open = win.IsOpen, shopOn = skins.ShopOn(), tickets = v49.Tickets.Amount.Label.Text, subtitle = win.Subtitle.Text, cards = table.concat(parts, " || ")}

        if ancestor.Visible then
            contents = v529
            contents = contents or false
        else
            contents = false
        end

        v789.contents = contents
        v789.preview = v351.Shown() and v351.CrateId() or false
        v789.contentsTiles = #v543
        v789.viewports = viewports
        v789.stepped = stepped
        v789.playing = crateOpen.IsPlaying()
        v789.quests = a25.MenuManager.Has("Quests")
        v789.selected = if guiService.SelectedObject then guiService.SelectedObject:GetFullName() else false
        v789.carousel = string.format("x %d / %d, step %d, fit %d, arrows %s %s", ui3.CanvasPosition.X, v99.maxX, v99.step, v99.fit, tostring(v104.Visible), (tostring(v105.Visible)))

        return v789
    end

    a25.Debug.crate = function(crate, a791, a792)
        --[[
          line: 1843
          upvalues:
            v596 (ref,  index: 1)
            v351 (ref,  index: 2)
            skins (copy, index: 3)
            win (copy, index: 4)
            a25 (copy, index: 5)
            openPreview (ref,  index: 6)
        ]]
        if crate == "back" then
            v596()
            return v351.State()
        end

        if type(crate) == "string" then
            if skins.CrateWithdrawn(crate) or skins.CrateState(crate) == "off" then
                return "crate " .. crate .. " is withdrawn or off: no preview"
            end

            local skin

            if a791 ~= "select" then
                skin = nil
            elseif type(a792) ~= "string" then
                skin = nil
            else
                skin = a792
            end

            if win.IsOpen then
                if not v351.Shown() or v351.CrateId() ~= crate then
                    openPreview(crate, skin)
                elseif skin and not v351.Select(skin) then
                    return "no skin " .. skin .. " in " .. crate
                end
            else
                a25.MenuManager.Open("Shop", {crate = crate, skin = skin})
            end

            if a791 == "effect" then
                local v794 = v351.State()
                v794.played = v351.PlayEffect()
                return v794
            end
        end

        return v351.State()
    end
end

return v9