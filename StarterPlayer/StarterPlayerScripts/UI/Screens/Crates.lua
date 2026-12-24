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
            data (copy, index: 2)
            ordered (copy, index: 3)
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
        local v208 = data.Crate(a197.id)
        local v209 = kind == "banner" and v208 ~= nil and v208.creatorUserId ~= nil
        local skins2 = if not a197.teaser and not secret then ordered(a197.id) else {}
        local v211 = a197.id == "aurora"
        local v212 = false

        if a197.robuxOnly == true then
            v212 = data.RobuxOnly(a197.id)

            if v212 then
                local v213 = creator and (a197.free == true or spent)
                v212 = not v213
            end
        end

        local robuxOnly = a197.robuxOnly == true
        local v215 = kind == "banner"
        local v216 = v204 and 0.35 or 0
        local newUi = ui.new
        local v218 = {BackgroundTransparency = 1, Name = a197.id, LayoutOrder = layoutOrder, Parent = if v215 then ui4 else ui3}
        local ui5 = newUi("Frame", v218)
        local newUi2 = ui.new
        local anchorPoint = Vector2.new(0.5, 0.5)
        local position = UDim2.fromScale(0.5, 0.5)
        local size = UDim2.fromScale(1, 1)
        local v224 = if v215 then Color3.new(1, 1, 1) else colors.Panel
        local ui6 = newUi2("Frame", {Name = "Body", AnchorPoint = anchorPoint, Position = position, Size = size, BackgroundColor3 = v224, BackgroundTransparency = 0, Parent = ui5, ui.Corner(18)})
        local v226 = ui.CenterScale(ui6, "Hover")
        local stroke = ui.Stroke
        local v228 = robuxOnly and 2.5 or 1.5
        local v229 = robuxOnly and 0.1 or 0.55
        stroke(accent, v228, v229).Parent = ui6

        if v215 then
            ui.Gradient(ColorSequence.new({ColorSequenceKeypoint.new(0, accent:Lerp(colors.Void, 0.86)), ColorSequenceKeypoint.new(0.45, accent:Lerp(colors.Void, (math.min(0.92, (v216 * 0.5) + 0.6)))), ColorSequenceKeypoint.new(1, accent:Lerp(colors.Void, v216 + 0.2))}), nil, 0).Parent = ui6
        end

        local newUi3 = ui.new
        local backgroundColor3 = Color3.new(1, 1, 1)
        local backgroundTransparency = v215 and 1 or 0
        local corner = ui.Corner
        local v234 = v215 and 18 or 14
        local ui7 = newUi3("Frame", {Name = "Art", BackgroundColor3 = backgroundColor3, BackgroundTransparency = backgroundTransparency, ClipsDescendants = true, Parent = ui6, corner(v234)})

        if not v215 then
            ui.Gradient(accent:Lerp(colors.Void, v216 + 0.25), accent:Lerp(colors.Void, (math.min(0.95, (v216 * 0.4) + 0.8))), 90).Parent = ui7
        end

        local image = ui.Image
        local rays = ui.Assets.Fx.Rays
        local v238 = {Name = "Rays", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(520, 520), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3)}

        if v204 then
            imageTransparency = 0.92
        else
            imageTransparency = 0.8
        end

        v238.ImageTransparency = imageTransparency
        v238.Parent = ui7
        local rays2 = image(rays, v238)
        local image2 = ui.Image
        local glow = ui.Assets.Icons.Glow
        local v242 = {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(300, 300), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.4)}

        if v204 then
            imageTransparency2 = 0.7
        else
            imageTransparency2 = 0.45
        end

        v242.ImageTransparency = imageTransparency2
        v242.Parent = ui7
        local glow2 = image2(glow, v242)
        local previewIcon = ui.new("Frame", {Name = "Icon", BackgroundTransparency = 1, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(100, 100), Visible = not v215, Parent = ui7})
        local fan = nil

        if v215 and 0 < #skins2 then
            fan = {}
            local v246 = v209 and 8 or 3

            for index = 1, math.min(v246, #skins2) do
                local zIndex
                local newUi4 = ui.new
                local v250 = {BackgroundTransparency = 1, Name = "Fan" .. index, AnchorPoint = Vector2.new(0.5, 0.5)}

                if index == 1 then
                    zIndex = 3
                else
                    zIndex = 2
                end

                v250.ZIndex = zIndex
                v250.Parent = ui7
                table.insert(fan, newUi4("Frame", v250))
            end
        end

        local ui8 = ui.new("Frame", {Name = "CrateBox", BackgroundTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0, 1), Size = udim2FromOffset(150, 150), Parent = ui7})
        local ui9 = ui.new("Frame", {Name = "Fx", BackgroundTransparency = 1, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), Parent = ui8})
        local newUi5 = ui.new
        local v254 = {Name = "Tags", BackgroundTransparency = 1, Size = udim2FromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))}
        v254.Parent = if v215 then ui6 else ui7
        local ui10 = newUi5("Frame", v254)

        if not secret then
            ui.Pill(robuxOnly and "SIGNATURE" or v211 and "LIMITED" or "SEASON 1", accent:Lerp(colors.Void, 0.35), {Name = "Tag", Height = 26, TextSize = 13, Transparency = 0, PadX = 10, LayoutOrder = 1, ZIndex = 6, Parent = ui10})
        end

        local mystery = if secret then label({Name = "Mystery", AutoLocalize = false, BackgroundTransparency = 1, Text = "?", TextSize = 120, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.35), Parent = ui7}) else nil
        local chip = nil

        if v215 and 0 < #skins2 then
            chip = ui.new(
                "TextButton",
                {Name = "Chip", AutoLocalize = false, AutoButtonColor = false, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 26), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Text = a25.Loc.T(string.format("%d SKINS  ›", #skins2)), FontFace = fonts.Heavy, TextSize = 13, TextColor3 = colors.Text, LayoutOrder = 2, ZIndex = 6, Selectable = true, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 10, 0, 10)), Parent = ui10}
            )
            chip.SelectionImageObject = ui2

            chip.Activated:Connect(
                function()
                    --[[
                      line: 531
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
        local v261 = {Name = "Bar", BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Size = udim2FromOffset(200, 6)}
        v261.Visible = 0 < #skins2
        v261.ZIndex = 6
        v261[1] = (ui.Corner(theme.Radius.Pill))
        v261.Parent = ui6
        local ui11 = newUi6("Frame", v261)
        local barFill = ui.new("Frame", {Name = "Fill", BackgroundColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3), BackgroundTransparency = 0, Size = UDim2.fromScale(0, 1), ZIndex = 7, (ui.Corner(theme.Radius.Pill)), Parent = ui11})
        local split = nil

        if v215 and 0 < #skins2 then
            split = ui.new("Frame", {Name = "Split", BackgroundTransparency = 1, Size = udim2FromOffset(600, 26), ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui6})
            fillSplit(split, a197.id, 13)
        end

        local ui12 = ui.new("Frame", {Name = "Foot", BackgroundTransparency = 1, ZIndex = 7, Parent = ui6})
        local v266 = ui.Button({Name = "Main", Text = "", TextSize = 22, Style = "Primary", Parent = ui12})
        local newUi7 = ui.new
        local v268 = {Name = "Row", BackgroundTransparency = 1, Visible = 0 < #skins2, [1] = (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui12}
        local ui13 = newUi7("Frame", v268)
        local v270 = {id = a197.id, kind = kind, state = a197.state, opensAt = a197.opensAt}
        v270.teaser = a197.teaser == true
        v270.look = look
        v270.skins = skins2
        v270.holder = ui5
        v270.body = ui6
        v270.art = ui7
        v270.rays = rays2
        v270.glow = glow2
        v270.nameLabel = nameLabel
        v270.sub = sub
        v270.tags = ui10
        v270.chip = chip
        v270.split = split
        v270.foot = ui12
        v270.crateBox = ui8
        v270.crateArt = nil
        v270.previewIcon = previewIcon
        v270.fan = fan
        v270.fanSet = false
        v270.previewIdx = 0
        v270.previewShown = nil
        v270.lastTurn = 0
        v270.main = v266
        v270.row2 = ui13
        v270.fx = Fx.Pool(ui9, 18, 4)
        v270.stopFx = nil
        v270.bar = ui11
        v270.barFill = barFill
        v270.creator = creator
        v270.spent = spent
        v270.secret = secret
        v270.mystery = mystery
        v270.avatar = nil
        v270.plate = nil

        if v209 then
            v270.avatar = CreatorAvatar.new(
                ui7,
                {
                    zIndex = 2,
                    every = 5,
                    yaw = -25,
                    fill = 0.8,
                    top = 0.44,
                    userId = v208.creatorUserId,
                    weapon = v208.creatorWeapon,
                    moves = CreatorMoves,
                    ambient = Color3.fromRGB(96, 118, 134),
                    active = (function()
                        --[[
                          name: active
                          line: 574
                          upvalues:
                            win (copy, index: 1)
                            parent (copy, index: 2)
                        ]]
                        return win.IsOpen and parent.Visible and win.Holder.Visible
                    end)
                }
            )
        end

        if v215 and a197.plate then
            v270.plate = makePlate(a197.id, ui6)
        end

        if 0 < #skins2 then
            local previewBtn = ui.new("TextButton", {Name = "Preview", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = true, ZIndex = 5, Parent = ui6})
            previewBtn.SelectionImageObject = ui2

            previewBtn.Activated:Connect(
                function()
                    --[[
                      line: 587
                      upvalues:
                        a25 (copy, index: 1)
                        openPreview (ref,  index: 2)
                        a197 (copy, index: 3)
                    ]]
                    a25.Sounds.Play("Click")
                    openPreview(a197.id)
                end
            )

            v270.previewBtn = previewBtn
        end

        ui6.MouseEnter:Connect(
            function()
                --[[
                  line: 593
                  upvalues:
                    ui (copy, index: 1)
                    v226 (copy, index: 2)
                    theme (copy, index: 3)
                    v215 (copy, index: 4)
                    glow2 (copy, index: 5)
                    v204 (copy, index: 6)
                ]]
                if not ui.Touch then
                    local scale
                    local imageTransparency
                    local tween = ui.Tween
                    local popSmall = theme.Tween.PopSmall
                    local v276 = {}

                    if v215 then
                        scale = 1.006
                    else
                        scale = 1.02
                    end

                    v276.Scale = scale
                    tween(v226, popSmall, v276)
                    local tween2 = ui.Tween
                    local tweenInfo = TweenInfo.new(0.2)
                    local v279 = {}

                    if v204 then
                        imageTransparency = 0.6
                    else
                        imageTransparency = 0.25
                    end

                    v279.ImageTransparency = imageTransparency
                    tween2(glow2, tweenInfo, v279)
                end
            end
        )

        ui6.MouseLeave:Connect(
            function()
                --[[
                  line: 599
                  upvalues:
                    ui (copy, index: 1)
                    v226 (copy, index: 2)
                    theme (copy, index: 3)
                    glow2 (copy, index: 4)
                    v204 (copy, index: 5)
                ]]
                local imageTransparency
                ui.Tween(v226, theme.Tween.Fast, {Scale = 1})
                local tween = ui.Tween
                local tweenInfo = TweenInfo.new(0.2)
                local v283 = {}

                if v204 then
                    imageTransparency = 0.7
                else
                    imageTransparency = 0.45
                end

                v283.ImageTransparency = imageTransparency
                tween(glow2, tweenInfo, v283)
            end
        )

        v266.Instance.SelectionImageObject = ui2
        v266.Label.AutoLocalize = false

        if v212 and not v204 and 0 < #skins2 then
            v270.robuxMain = v266
            v266:SetStyle("Success")
            v266.Label.RichText = true
            v266.Activated:Connect(
                function()
                    --[[
                      line: 610
                      upvalues:
                        buyCrate (ref,  index: 1)
                        a197 (copy, index: 2)
                        v266 (copy, index: 3)
                    ]]
                    buyCrate(a197.id, false, v266.Instance)
                end
            )
        elseif not v204 and 0 < #skins2 and not spent then
            if not creator then
                v270.openPrice = SkinArt.Amount("tickets", {Size = 22, ZIndex = 2, Parent = v266.Content})
                v270.openPrice.Frame.LayoutOrder = 2
                v270.openPrice.Set(skins.CratePrice(a197.id))
            end

            v270.open = v266

            v266.Activated:Connect(
                function()
                    --[[
                      line: 621
                      upvalues:
                        creator (copy, index: 1)
                        openCrate (ref,  index: 2)
                        a197 (copy, index: 3)
                        v266 (copy, index: 4)
                        v270 (copy, index: 5)
                        skins (copy, index: 6)
                        a25 (copy, index: 7)
                        ui (copy, index: 8)
                    ]]
                    local v284

                    if creator then
                        openCrate(a197.id, v266.Instance)
                        return
                    end

                    if v270.allCollected then
                        return
                    end

                    if not (skins.Tickets() < skins.CratePrice(a197.id)) then
                        openCrate(a197.id, v266.Instance)
                        return
                    end

                    if a25.MenuManager.Has("Quests") then
                        a25.MenuManager.Open("Quests")
                        v284 = true
                    else
                        v284 = false
                    end

                    if v284 then
                        a25.Sounds.Play("Click")
                        return
                    end

                    a25.Sounds.Play("Error")
                    ui.Shake(v266.Instance, 6)
                end
            )
        else
            local text
            v270.lockBtn = v266
            v266:SetStyle("Dark")
            v266:SetEnabled(false)

            if spent then
                text = a25.Loc.T("NO FREE OPENS LEFT")
            elseif secret then
                text = "SOON..."
            elseif a197.teaser then
                text = if a197.opensAt then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(a197.opensAt - skins.Now())) else a25.Loc.T("COMING SOON")
            else
                text = if #skins2 == 0 then a25.Loc.T("SKINS REVEALED SOON") else a25.Loc.T("COMING SOON")
            end

            v266:SetText(text)
        end

        if 0 < #skins2 then
            local text
            local button = ui.Button
            local v288 = {Name = "Odds", TextSize = 16, Style = "Dark", Radius = 10, LayoutOrder = 1}

            if v204 then
                text = "PREVIEW"
            else
                text = "ODDS"
            end

            v288.Text = text
            v288.Size = udim2FromOffset(110, 46)
            v288.Parent = ui13
            v270.odds = button(v288)
            v270.odds.Instance.SelectionImageObject = ui2
            v270.odds.Activated:Connect(
                function()
                    --[[
                      line: 651
                      upvalues:
                        openContents (ref,  index: 1)
                        a197 (copy, index: 2)
                    ]]
                    openContents(a197.id)
                end
            )
        end

        if not v204 and 0 < #skins2 and (not creator or v212) then
            if not v212 then
                v270.buy1 = ui.Button({Name = "Robux1", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 2, Sound = false, Size = udim2FromOffset(130, 46), Parent = ui13})
            end

            v270.buy3 = ui.Button({Name = "Robux3", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 3, Sound = false, Size = udim2FromOffset(150, 46), Parent = ui13})
            v270.save3 = saveBadge(v270.buy3)

            for _, v290 in {v270.buy1, v270.buy3} do
                v290.Instance.SelectionImageObject = ui2
                v290.Label.AutoLocalize = false
                v290.Label.RichText = true
            end

            if v270.buy1 then
                v270.buy1.Activated:Connect(
                    function()
                        --[[
                          line: 669
                          upvalues:
                            buyCrate (ref,  index: 1)
                            a197 (copy, index: 2)
                            v270 (copy, index: 3)
                        ]]
                        buyCrate(a197.id, false, v270.buy1.Instance)
                    end
                )
            end

            v270.buy3.Activated:Connect(
                function()
                    --[[
                      line: 673
                      upvalues:
                        buyCrate (ref,  index: 1)
                        a197 (copy, index: 2)
                        v270 (copy, index: 3)
                    ]]
                    buyCrate(a197.id, true, v270.buy3.Instance)
                end
            )
        end

        return v270
    end

    local function paintSub(a292)
        --[[
          name: paintSub
          line: 681
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            a25 (copy, index: 3)
            formattedText (copy, index: 4)
        ]]
        local v293
        local v294
        local v295 = if a292.fan then nil else a292.previewShown
        local v296 = v295 and data.Get(v295)
        local count = 0

        for _, skin in a292.skins do
            if skins.Owns(skin) then
                count += 1
            end
        end

        if not (0 < #a292.skins) then
            v293 = a292.secret and "" or a25.Loc.T("SKINS REVEALED SOON")
        else
            v293 = a25.Loc.T(string.format("%d / %d OWNED", count, #a292.skins))
        end

        local barFill = a292.barFill
        local udim2FromScale = UDim2.fromScale

        if not (0 < #a292.skins) then
            v294 = 0
        else
            local v302 = count / #a292.skins
            local v303 = not (0 < count) and 0 or 0.04
            v294 = math.max(v302, v303)
        end

        barFill.Size = udim2FromScale(v294, 1)

        if v296 then
            local sub = a292.sub
            local stringFormat = string.format
            local color = data.Rarity(v296.rarity).color
            sub.Text = stringFormat("<font color=\"%s\">%s</font><font color=\"%s\">  ·  %s</font>", string.format("#%02X%02X%02X", math.floor((color.R * 255) + 0.5), math.floor((color.G * 255) + 0.5), (math.floor((color.B * 255) + 0.5))), string.upper(v296.name), formattedText, v293)

            return
        end

        a292.sub.Text = string.format("<font color=\"%s\">%s</font>", formattedText, v293)
    end

    local function showPreview(a308, skin, a310: boolean?)
        --[[
          name: showPreview
          line: 700
          upvalues:
            data (copy, index: 1)
            weaponIcon (copy, index: 2)
            paintSub (copy, index: 3)
            ui (copy, index: 4)
        ]]
        local v311 = data.Get(skin)
        if not v311 then
            return
        end

        a308.previewShown = skin
        local v312 = a308.state ~= "open"

        local function apply()
            --[[
              name: apply
              line: 707
              upvalues:
                weaponIcon (copy, index: 1)
                a308 (copy, index: 2)
                v311 (copy, index: 3)
                skin (copy, index: 4)
                v312 (copy, index: 5)
                data (copy, index: 6)
                paintSub (copy, index: 7)
            ]]
            weaponIcon.Set(a308.previewIcon, v311.weapon, {glow = false, outline = false, skin = skin})
            weaponIcon.SetDim(a308.previewIcon, v312)
            a308.glow.ImageColor3 = data.Rarity(v311.rarity).color:Lerp(Color3.new(1, 1, 1), 0.3)
            paintSub(a308)
        end

        task.spawn(
            function()
                --[[
                  line: 713
                  upvalues:
                    weaponIcon (copy, index: 1)
                    v311 (copy, index: 2)
                    skin (copy, index: 3)
                    a308 (copy, index: 4)
                    a310 (copy, index: 5)
                    apply (copy, index: 6)
                    ui (copy, index: 7)
                ]]
                weaponIcon.Preload(v311.weapon, skin, 4)

                if a308.previewShown ~= skin or not a308.holder.Parent then
                    return
                end

                if a310 then
                    apply()
                    ui.ResetFade(a308.previewIcon)

                    return
                end

                ui.FadeOut(a308.previewIcon, TweenInfo.new(0.15))
                task.wait(0.15)

                if a308.previewShown ~= skin or not a308.holder.Parent then
                    return
                end

                ui.Unfade(a308.previewIcon)
                apply()
                ui.ResetFade(a308.previewIcon)
                ui.FadeIn(a308.previewIcon, TweenInfo.new(0.15))
            end
        )
    end

    local function fillFan(a315)
        --[[
          name: fillFan
          line: 735
          upvalues:
            data (copy, index: 1)
            weaponIcon (copy, index: 2)
            paintSub (copy, index: 3)
        ]]
        local v316 = a315.state ~= "open"

        for skinKey, v318 in a315.fan do
            local skin = a315.skins[skinKey]

            if const v320 = data.Get(skin) then
                local glow = a315.avatar ~= nil
                local set = weaponIcon.Set
                local weapon = v320.weapon
                local v324 = {outline = false, skin = skin, glow = glow, glowColor = if glow then data.Rarity(v320.rarity).color else nil}
                v324.glowTransparency = glow and 0.55 or nil
                set(v318, weapon, v324)
                weaponIcon.SetDim(v318, v316)
            end
        end

        a315.fanSet = true
        paintSub(a315)
    end

    local function nextPreview(a326, a327: nil)
        --[[
          name: nextPreview
          line: 750
          upvalues:
            fillFan (copy, index: 1)
            showPreview (copy, index: 2)
        ]]
        if #a326.skins == 0 then
            return
        end

        if not a326.fan then
            a326.previewIdx = (a326.previewIdx % #a326.skins) + 1
            showPreview(a326, a326.skins[a326.previewIdx], a327)

            return
        end

        if a327 or not a326.fanSet then
            fillFan(a326)
        end
    end

    local function paintHeader(a329)
        --[[
          name: paintHeader
          line: 765
          upvalues:
            v49 (copy, index: 1)
            paintSubtitle (copy, index: 2)
            win (copy, index: 3)
            a25 (copy, index: 4)
        ]]
        v49.Refresh(a329)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v331 = a25.MenuManager.Has("Quests")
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
        setPlus("tickets", v331)
    end

    local function paintCard(a333)
        --[[
          name: paintCard
          line: 770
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
        local v334 = skins.Tickets()
        local v335 = skins.CratePrice(a333.id)
        local enabled = skins.CanBuyCrate(a333.id)

        if a333.buy3 then
            local v337 = if data.RobuxOnly(a333.id) then mockPriceSignature else mockPrice
            local v338 = skins.CrateProduct(a333.id, false)
            local v339 = skins.CrateProduct(a333.id, true)

            if a333.buy1 then
                a333.buy1.Instance.Visible = enabled
                a333.buy1:SetText(robuxText(v338, v337.single, ""))
                a333.buy1:SetEnabled(not economy.Pending(v338))
            end

            a333.buy3.Instance.Visible = enabled
            a333.buy3:SetText(robuxText(v339, v337.triple, "3 ×  "))
            a333.buy3:SetEnabled(not economy.Pending(v339))

            if a333.save3 then
                a333.save3(v338, v339, v337)
            end

            if a333.robuxMain then
                a333.robuxMain:SetText(robuxText(v338, v337.single, a25.Loc.T("OPEN") .. "  ·  "))
                local robuxMain = a333.robuxMain
                enabled = enabled and not economy.Pending(v338)
                robuxMain:SetEnabled(enabled)
                a333.robuxMain.Label.AutoLocalize = false
            end
        end

        local count = 0
        local skinCount = #a333.skins

        for _, skin in a333.skins do
            if skins.Owns(skin) then
                count += 1
            end
        end

        local allCollected = 0 < skinCount and skinCount <= count
        a333.allCollected = allCollected

        if a333.open and a333.creator then
            a333.open:SetStyle("Success")
            a333.open:SetText(string.format("%s  ·  %d %s", a25.Loc.T("OPEN"), skins.FreeOpens(a333.id), a25.Loc.T("FREE")))
            a333.open.Label.AutoLocalize = false
        elseif a333.open then
            local text
            local v347 = v334 < v335
            local open = a333.open
            local style = allCollected and "Dark" or "Primary"
            open:SetStyle(style)
            a333.open:SetEnabled(not allCollected)
            local open2 = a333.open

            if allCollected then
                text = a25.Loc.T("ALL COLLECTED")
            else
                text = if v347 then string.format("%s  ·  %d / %d  ›", a25.Loc.T("GET TICKETS"), v334, v335) else a25.Loc.T("OPEN")
            end

            open2:SetText(text)
            a333.open.Label.AutoLocalize = false

            if a333.openPrice then
                a333.openPrice.Frame.Visible = not v347 and not allCollected
            end
        end

        if a333.lockBtn and not a333.spent and (0 < #a333.skins or a333.teaser) then
            local lockBtn = a333.lockBtn
            local text = if a333.opensAt then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(a333.opensAt - skins.Now())) else a25.Loc.T("COMING SOON")
            lockBtn:SetText(text)
        end

        paintSub(a333)
    end

    local v353 = nil

    local function paintAll(a355)
        --[[
          name: paintAll
          line: 824
          upvalues:
            v49 (copy, index: 1)
            paintSubtitle (copy, index: 2)
            win (copy, index: 3)
            a25 (copy, index: 4)
            v144 (copy, index: 5)
            paintCard (copy, index: 6)
            v353 (ref,  index: 7)
        ]]
        v49.Refresh(a355)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v357 = a25.MenuManager.Has("Quests")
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
        setPlus("tickets", v357)

        for _, v359 in v144 do
            paintCard(v359)
        end

        if v353 then
            v353.Paint()
        end
    end

    local v360 = {{0.3, 0.36, 1.15, -38, 3}, {0.76, 0.36, 1.05, -52, 3}, {0.42, 0.78, 0.8, -60, 2}, {0.84, 0.8, 0.8, -30, 2}, {0.02, 0.3, 0.66, -22, 1}, {0.54, 0.16, 0.56, -68, 1}, {0.9, 0.16, 0.55, -35, 1}, {0.62, 0.58, 0.55, -12, 1}}

    local function placeCrate(a362, size: number)
        --[[
          name: placeCrate
          line: 847
          upvalues:
            udim2FromOffset (copy, index: 1)
            SkinArt (copy, index: 2)
            data (copy, index: 3)
        ]]
        a362.crateBox.Size = udim2FromOffset(size, size)

        if a362.secret then
            return
        end

        if a362.crateArt then
            a362.crateArt.Frame:Destroy()
        end

        local crate = SkinArt.Crate
        local v365 = {ZIndex = 4, Crate = data.Crate(a362.id), Accent = a362.look.accent, Mystery = a362.state ~= "open", Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = a362.crateBox}
        a362.crateArt = crate(v365)
    end

    local function layoutFoot(a367, a368, a369, a370, a371, a372, compact, a374: boolean)
        --[[
          name: layoutFoot
          line: 859
          upvalues:
            udim2FromOffset (copy, index: 1)
        ]]
        local visible = a367.buy3 ~= nil and a367.buy3.Instance.Visible
        local visible2 = a367.row2.Visible
        a367.foot.Position = udim2FromOffset(a368, a369)
        local foot = a367.foot
        local v378 = if visible2 then a372 + 8 else 0
        foot.Size = udim2FromOffset(a370, a371 + v378)
        a367.main.Instance.Position = udim2FromOffset(0, 0)
        a367.main.Instance.Size = udim2FromOffset(a370, a371)
        local textSize = compact and 17 or 58 <= a371 and 22 or 19
        a367.main.Label.TextSize = textSize

        if a367.openPrice then
            a367.openPrice.Label.TextSize = textSize
        end

        a367.row2.Position = udim2FromOffset(0, a371 + 8)
        a367.row2.Size = udim2FromOffset(a370, a372)

        if a367.odds then
            local v380
            local visible3 = a374 or not visible
            a367.odds.Instance.Visible = visible3

            if visible then
                v380 = compact and 76 or 110
            else
                v380 = a370
            end

            a367.odds.Instance.Size = udim2FromOffset(v380, a372)
            a367.odds.Label.TextSize = compact and 14 or 16

            if visible then
                local v382 = not visible3 and 0 or v380 + 8
                local v383 = a370 - v382
                local v384 = a367.buy1 and 8 or 0
                local v385 = v383 - v384
                local v386 = not a367.buy1 and 0 or math.floor(v385 * 0.45)

                if a367.buy1 then
                    a367.buy1.Instance.Size = udim2FromOffset(v386, a372)
                    a367.buy1.Label.TextSize = compact and 15 or 17
                end

                a367.buy3.Instance.Size = udim2FromOffset(v385 - v386, a372)
                a367.buy3.Label.TextSize = compact and 15 or 17
            end
        end
    end

    local function layoutBanner(a388, a389, a390, compact)
        --[[
          name: layoutBanner
          line: 892
          upvalues:
            udim2FromOffset (copy, index: 1)
            layoutPlate (copy, index: 2)
            v360 (copy, index: 3)
            placeCrate (copy, index: 4)
            layoutFoot (copy, index: 5)
        ]]
        local v392
        local v393
        local v394
        local v395
        local v396
        local v397
        local v398
        local v399
        a388.holder.Size = udim2FromOffset(a389, a390)
        a388.art.Position = udim2FromOffset(0, 0)
        a388.art.Size = UDim2.fromScale(1, 1)
        local v400 = compact and 16 or 30
        local v401 = math.floor((math.min(a389 * 0.5, 600))) - v400

        if a388.avatar then
            v392 = 0.52
        else
            v392 = 0.69
        end

        local flooredValue = math.floor(a389 * v392)
        local flooredValue2 = math.floor(a390 * 0.43)

        if compact then
            v393 = 0.66
        else
            v393 = 0.74
        end

        local v404 = a390 * v393
        local v405 = a388.avatar and 0.21 or 0.25
        local flooredValue3 = math.floor((math.min(v404, a389 * v405)))

        if a388.avatar then
            a388.avatar.Frame.AnchorPoint = Vector2.new(0.5, 1)
            a388.avatar.Frame.Size = udim2FromOffset(math.floor(a390 * 2.3), (math.floor(a390 * 1.18)))
            a388.avatar.Frame.Position = udim2FromOffset(flooredValue, a390)
        end

        if a388.plate then
            layoutPlate(a388.plate, a389, a390, compact)
        end

        a388.rays.Size = udim2FromOffset(a390 * 2, a390 * 2)
        a388.rays.Position = udim2FromOffset(flooredValue, flooredValue2)
        local glow = a388.glow
        local v408 = a388.avatar and 1.9 or 1.4
        local flooredValue4 = math.floor(a390 * v408)

        if a388.avatar then
            v394 = 1.6
        else
            v394 = 1.15
        end

        glow.Size = udim2FromOffset(flooredValue4, (math.floor(a390 * v394)))
        a388.glow.Position = udim2FromOffset(flooredValue, flooredValue2)

        if a388.fan and a388.avatar then
            local v410 = a389 * 0.7
            local v411 = a389 * 0.28
            local v412 = math.min(a390 * 0.56, v411 * 0.52)

            for v413, v414 in a388.fan do
                local v415 = v360[v413]
                v414.Visible = v415 ~= nil

                if v415 then
                    v414.ZIndex = v415[5]
                    local flooredValue5 = math.floor(v412 * v415[3])
                    v414.Size = udim2FromOffset(flooredValue5, flooredValue5)
                    v414.Position = udim2FromOffset(math.floor(v410 + (v411 * v415[1])), (math.floor(a390 * v415[2])))
                    v414.Rotation = v415[4]
                end
            end
        elseif a388.fan then
            for v417, v418 in a388.fan do
                local flooredValue6
                local v420 = v417 ~= 2 and (v417 ~= 3 and 0 or 1) or -1
                local flooredValue7 = if v420 == 0 then flooredValue3 else math.floor(flooredValue3 * 0.86)
                v418.Size = udim2FromOffset(flooredValue7, flooredValue7)
                local v422 = flooredValue + v420 * math.floor(flooredValue3 * 0.6)

                if v420 == 0 then
                    flooredValue6 = 0
                else
                    flooredValue6 = math.floor(flooredValue3 * 0.12)
                end

                v418.Position = udim2FromOffset(v422, flooredValue2 + flooredValue6)
                v418.Rotation = (v420 * 32) + -45
            end
        end

        a388.crateBox.AnchorPoint = Vector2.new(0.5, 1)
        local crateBox = a388.crateBox

        if a388.avatar then
            v395 = flooredValue + math.floor(a390 * 0.5)
        else
            v395 = flooredValue
        end

        crateBox.Position = udim2FromOffset(v395, a390 - math.floor(a390 * 0.02))

        if a388.avatar then
            v396 = 0.4
        else
            v396 = 0.44
        end

        placeCrate(a388, (math.floor((math.clamp(a390 * v396, 90, 220)))))
        a388.tags.Position = udim2FromOffset(v400, v400)

        if compact then
            v397 = 6
        else
            v397 = 12
        end

        local v424 = v400 + (v397 + 26)
        local textSize = compact and 34 or math.floor((math.clamp(a390 * 0.2, 48, 78)))
        a388.nameLabel.Position = udim2FromOffset(v400 - 2, v424)
        a388.nameLabel.TextSize = textSize
        a388.nameLabel.Size = udim2FromOffset(v401 + v400, textSize + 2)
        local v426 = compact and 2 or 6
        v424 += textSize + v426
        a388.sub.Position = udim2FromOffset(v400, v424)
        a388.sub.TextSize = compact and 14 or 17
        a388.sub.Size = udim2FromOffset(v401, 22)
        v424 += 26
        a388.bar.Position = udim2FromOffset(v400, v424)
        local bar = a388.bar
        local v428 = math.min(v401, 300)

        if compact then
            v398 = 5
        else
            v398 = 7
        end

        bar.Size = udim2FromOffset(v428, v398)
        local v429 = compact and 5 or 7
        local v430 = compact and 8 or 16
        v424 += v429 + v430
        local v431 = compact and 48 or 62
        local v432 = compact and 42 or 48
        local v433 = math.min(v401, 480)

        if a388.row2.Visible then
            v399 = v432 + 8
        else
            v399 = 0
        end

        local v434 = v431 + v399

        if a388.split then
            a388.split.Position = udim2FromOffset(v400, v424)
            a388.split.Size = udim2FromOffset(v401, 26)
            a388.split.Visible = ((v424 + 26) + 10) <= ((a390 - v400) - v434)
        end

        layoutFoot(a388, v400, (a390 - v400) - v434, v433, v431, v432, compact, true)

        if a388.previewBtn then
            local flooredValue8 = math.floor(a389 * 0.5)
            a388.previewBtn.Position = udim2FromOffset(flooredValue8, 0)
            a388.previewBtn.Size = udim2FromOffset(a389 - flooredValue8, a390)
        end
    end

    local function layoutTile(a437, a438, a439, compact)
        --[[
          name: layoutTile
          line: 979
          upvalues:
            udim2FromOffset (copy, index: 1)
            placeCrate (copy, index: 2)
            layoutFoot (copy, index: 3)
        ]]
        a437.holder.Size = udim2FromOffset(a438, a439)
        local v441 = compact and 8 or 10
        local v442 = compact and 0.4 or 0.44
        local flooredValue = math.floor(a438 * v442)
        local v444 = a439 - v441 * 2
        a437.art.Position = udim2FromOffset(v441, v441)
        a437.art.Size = udim2FromOffset(flooredValue, v444)
        a437.rays.Size = udim2FromOffset(v444 * 2, v444 * 2)
        a437.rays.Position = UDim2.fromScale(0.5, 0.5)
        a437.glow.Size = UDim2.fromScale(1.2, 0.95)
        a437.glow.Position = UDim2.fromScale(0.5, 0.48)
        local flooredValue2 = math.floor((math.min(flooredValue * 0.98, v444 * 0.94)))
        a437.previewIcon.Size = udim2FromOffset(flooredValue2, flooredValue2)
        a437.previewIcon.Position = udim2FromOffset(math.floor((math.min(flooredValue * 0.56, (flooredValue - 2) - (flooredValue2 / 2)))), (math.floor(v444 * 0.44)))

        if #a437.skins ~= 0 then
            a437.crateBox.AnchorPoint = Vector2.new(0, 1)
            a437.crateBox.Position = UDim2.new(0, 2, 1, -2)
            placeCrate(a437, (math.floor((math.clamp(flooredValue * 0.6, 60, 140)))))
        else
            a437.crateBox.AnchorPoint = Vector2.new(0.5, 0.5)
            a437.crateBox.Position = UDim2.fromScale(0.5, 0.54)
            placeCrate(a437, (math.floor(math.min(flooredValue, v444) * 0.72)))
        end

        if a437.mystery then
            a437.mystery.TextSize = math.floor(math.min(flooredValue, v444) * 0.62)
        end

        a437.tags.Position = udim2FromOffset(8, 8)
        local v446 = v441 + flooredValue
        local v447 = compact and 12 or 18
        local v448 = v446 + v447
        local v449 = a438 - v448
        local v450 = compact and 10 or 16
        local v451 = v449 - v450
        local v452 = compact and 10 or 18
        local textSize = compact and 22 or 30
        a437.nameLabel.Position = udim2FromOffset(v448, v452)
        a437.nameLabel.TextSize = textSize
        a437.nameLabel.Size = udim2FromOffset(v451, textSize + 2)
        a437.sub.Position = udim2FromOffset(v448, (v452 + textSize) + 4)
        a437.sub.TextSize = compact and 12 or 14
        a437.sub.TextWrapped = not compact
        local sub = a437.sub
        local v455 = compact and 16 or 36
        sub.Size = udim2FromOffset(v451, v455)
        local bar = a437.bar
        local v457 = v452 + textSize + 4
        local v458 = compact and 20 or 42
        bar.Position = udim2FromOffset(v448, v457 + v458)
        local bar2 = a437.bar
        local v460 = compact and 5 or 6
        bar2.Size = udim2FromOffset(v451, v460)
        local v461 = compact and 40 or 50
        local v462 = compact and 36 or 42
        local v463 = not a437.row2.Visible and 0 or v462 + 8
        local v464 = v461 + v463
        local v465 = compact and 10 or 14
        layoutFoot(a437, v448, (a439 - v465) - v464, v451, v461, v462, compact, false)

        if a437.previewBtn then
            a437.previewBtn.Position = udim2FromOffset(v441, v441)
            a437.previewBtn.Size = udim2FromOffset(flooredValue, v444)
        end
    end

    local function layoutWindow()
        --[[
          name: layoutWindow
          line: 1031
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
        local v467
        local v468, flooredValue
        local v470
        local v471
        local v472
        local compact2 = ui.Compact
        compact = compact2
        local v474, v475 = Cards.LargeWindow(win, 1280, 720)
        win.Subtitle.TextSize = compact2 and 14 or 17
        v49.Place(win)
        local v476 = v474 - 44
        local v477 = v475 - 80 - 32

        for _, v479 in v144 do
            if v479.buy1 then
                v479.buy1.Instance.Visible = skins.CanBuyCrate(v479.id)
            end

            if v479.buy3 then
                v479.buy3.Instance.Visible = skins.CanBuyCrate(v479.id)
            end
        end

        local v480 = {}

        for index = 2, #v144 do
            table.insert(v480, v144[index])
        end

        local length = #v480
        local v483 = compact2 and 10 or 16

        if not (0 < length) then
            v467 = v477
        else
            local v484 = compact2 and 0.53 or 0.62
            v467 = math.floor(v477 * v484)
        end

        ui4.Size = udim2FromOffset(v476, v467)

        if v144[1] then
            layoutBanner(v144[1], v476, v467, compact2)
        end

        local v485 = v467 + v483
        local v486 = v477 - v485
        ui3.Visible = 0 < length
        ui3.Position = udim2FromOffset(-12, v485 - 12)
        ui3.Size = UDim2.new(1, 24, 0, v486 + 24)
        local v487 = compact2 and 280 or 360
        local v488 = compact2 and 9999 or 560
        local v489 = v99.forceFit or math.max(1, (math.floor((v476 + v483) / (v487 + v483))))

        if length <= v489 then
            v468 = math.min(v488, (math.floor((v476 - (v483 * (length - 1))) / math.max(1, length))))
            flooredValue = math.floor((v476 - (length * v468 + ((length - 1) * v483))) / 2)
        else
            v468 = math.floor((v476 - (v483 * v489)) / (v489 + 0.32))
            flooredValue = 0
        end

        local v490 = length * v468 + math.max(0, length - 1) * v483
        v99.step = v468 + v483
        v99.fit = v489
        v99.maxX = math.max(0, v490 - v476)
        ui3.CanvasSize = udim2FromOffset(v490 + 24, 0)

        for v491, v492 in v480 do
            v492.holder.Position = udim2FromOffset(12 + flooredValue + ((v491 - 1) * (v468 + v483)), 12)
            layoutTile(v492, v468, v486, compact2)
        end

        local v493 = compact2 and 44 or 54

        for _, v495 in {v104, v105} do
            v495.Size = udim2FromOffset(v493, v493)

            if const scaler = v495:FindFirstChild("Scaler") then
                scaler.TextSize = compact2 and 32 or 38
            end
        end

        local v497 = compact2 and 16 or 20
        v104.Position = udim2FromOffset(v497, v485 + math.floor(v486 / 2))

        if compact2 then
            v470 = 16
        else
            v470 = 20
        end

        v105.Position = udim2FromOffset(v476 - v470, v485 + math.floor(v486 / 2))
        v113.Position = udim2FromOffset(-14, v485 - 12)
        v113.Size = UDim2.new(0, 76, 0, v486 + 24)
        v114.Position = UDim2.new(1, -64, 0, v485 - 12)
        v114.Size = UDim2.new(0, 78, 0, v486 + 24)
        local x = ui3.CanvasPosition.X
        local offset = ui3.CanvasSize.X.Offset

        if not (0 < offset) then
            v471 = 1
        else
            v471 = math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
        end

        local clampedValue = math.clamp(x / v471, 0, v99.maxX)
        local offset2 = ui3.CanvasSize.X.Offset

        if not (0 < offset2) then
            v472 = 1
        else
            v472 = math.max(0.01, ui3.AbsoluteCanvasSize.X / offset2)
        end

        local x3 = clampedValue * v472
        ui3.CanvasPosition = Vector2.new(x3, 0)
        local x2 = ui3.CanvasPosition.X
        local offset3 = ui3.CanvasSize.X.Offset
        local v505 = not (0 < offset3) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset3)
        local v506 = x2 / v505
        v104.Visible = (0 < v99.maxX) and (4 < v506)
        v105.Visible = (0 < v99.maxX) and (v506 < v99.maxX - 4)
        v113.Visible = v104.Visible
        v114.Visible = v105.Visible
    end

    local function buildCards(a508: boolean?)
        --[[
          name: buildCards
          line: 1108
          upvalues:
            skins (copy, index: 1)
            ordered (copy, index: 2)
            text2 (ref,  index: 3)
            v144 (copy, index: 4)
            weaponIcon (copy, index: 5)
            makeCard (copy, index: 6)
        ]]
        local v509 = skins.ShopCrates()
        local parts = {}

        for _, v512 in v509 do
            local id = v512.id
            local state = v512.state
            local v515 = v512.secret and 0 or #ordered(v512.id)
            local text = tostring(v515)
            local v517 = v512.creator
                and (v512.free and "=f" or skins.CanBuyCrate(v512.id) and "=r" or "=c")
                or ""
            local v518 = v512.plate and "=p" or ""
            table.insert(parts, id .. "=" .. state .. "=" .. text .. v517 .. v518)
        end

        local text = table.concat(parts, ",")

        if text == text2 and not a508 and 0 < #v144 then
            return false
        end

        text2 = text

        for _, v521 in v144 do
            if v521.stopFx then
                v521.stopFx()
            end

            v521.fx:Clear()
            weaponIcon.Set(v521.previewIcon, nil)
            local v522 = v521.fan or {}

            for _, v524 in v522 do
                weaponIcon.Set(v524, nil)
            end

            if v521.avatar then
                v521.avatar:Destroy()
            end

            v521.holder:Destroy()
        end

        table.clear(v144)

        for layoutOrder, v526 in v509 do
            local kind = layoutOrder ~= 1 and "tile" or "banner"
            table.insert(v144, (makeCard(v526, layoutOrder, kind)))
        end

        return true
    end

    local ancestor = ui.new("TextButton", {Name = "Contents", BackgroundTransparency = 0.35, Visible = false, Selectable = false, ZIndex = 20, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = win.Body})
    ui.Corner(UDim.new(0, 16)).Parent = ancestor
    local parent2 = ui.Panel({Name = "Card", BackgroundTransparency = 0, StrokeTransparency = 0.5, ZIndex = 21, Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 600), Radius = UDim.new(0, 16), Parent = ancestor})
    local uiStroke = parent2:FindFirstChildOfClass("UIStroke")
    local v531 = ""
    local v532 = label({Name = "Title", AutoLocalize = false, Text = "", TextSize = 28, ZIndex = 22, Position = udim2FromOffset(24, 16), Size = UDim2.new(1, -100, 0, 32), FontFace = fonts.Display, Parent = parent2})
    local v533 = label({Name = "Sub", Text = "Every skin inside and its exact chance, each time you open one.", TextSize = 14, ZIndex = 22, Position = udim2FromOffset(24, 50), Size = UDim2.new(1, -100, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = parent2})
    local v534 = ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", ZIndex = 23, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = udim2FromOffset(44, 44), Color = colors.Raised, HoverColor = colors.Danger, Parent = parent2})
    v534.SelectionImageObject = ui2
    local parent3 = ui.new("ScrollingFrame", {Name = "Skins", ScrollBarThickness = 4, ZIndex = 22, Position = udim2FromOffset(18, 80), Size = UDim2.new(1, -36, 1, -230), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarImageColor3 = colors.TextMuted, VerticalScrollBarInset = Enum.ScrollBarInset.Always, Parent = parent2})
    local ui5 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(160, 190), CellPadding = udim2FromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent3})
    ui.Padding(4, 4, 4, 4).Parent = parent3
    local ui6 = ui.new("Frame", {Name = "Split", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 24, 1, -114), Size = UDim2.new(1, -48, 0, 26), ZIndex = 22, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
    local v538 = label({Name = "Note", Text = "Each open rolls a rarity first, then one of its skins evenly. Tickets and Robux have the same odds. A duplicate gives tickets back.", TextSize = 13, TextWrapped = true, ZIndex = 22, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 24, 1, -76), Size = UDim2.new(1, -48, 0, 32), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent2})
    local v539, v540 = (function(options)
        --[[
          name: ticketButton
          line: 351
          upvalues:
            ui (copy, index: 1)
            SkinArt (copy, index: 2)
            ui2 (copy, index: 3)
        ]]
        local v542 = ui.Button(options)
        local v543 = SkinArt.Amount("tickets", {Size = options.TextSize or 20, ZIndex = (options.ZIndex or 1) + 1, Parent = v542.Content})
        v543.Frame.LayoutOrder = 2
        v542.Instance.SelectionImageObject = ui2

        return v542, v543
    end)({Name = "Open", Text = "OPEN", TextSize = 20, Style = "Primary", ZIndex = 23, Sound = false, Size = udim2FromOffset(260, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Parent = parent2})
    local v544 = ui.Button({Name = "Soon", Text = "", TextSize = 18, Style = "Dark", Enabled = false, ZIndex = 23, Size = udim2FromOffset(320, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Icon = ui.Glyph("lock-closed", 18, colors.TextMuted), Parent = parent2})
    v544.Label.AutoLocalize = false
    local v545 = {}

    local function buildContents(a547)
        --[[
          name: buildContents
          line: 1194
          upvalues:
            v545 (copy, index: 1)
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
        for _, v549 in v545 do
            weaponIcon.Set(v549, nil)
        end

        table.clear(v545)

        for _, child in parent3:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local v552 = data.Odds(a547)

        for layoutOrder, v554 in ordered(a547) do
            local v555 = data.Get(v554)
            local v556 = data.Rarity(v555.rarity)
            local parent = ui.new("Frame", {Name = v554, LayoutOrder = layoutOrder, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 22, (ui.Corner(12)), Parent = parent3})
            ui.Gradient(v556.color:Lerp(colors.Panel, 0.6), colors.PanelLo, 90).Parent = parent
            ui.Stroke(v556.color, 1.5, 0.45).Parent = parent
            ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromScale(1, 0.7), ImageColor3 = v556.color, Parent = parent})
            local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 23, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, -12, 0.56, 0), Parent = parent})
            weaponIcon.Set(ui2, v555.weapon, {glow = false, outline = false, skin = v554, spin = 3 <= v556.rank})
            table.insert(v545, ui2)
            label({Name = "SkinName", AutoLocalize = false, TextSize = 17, ZIndex = 23, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -48), Size = UDim2.new(1, -20, 0, 20), Text = string.upper(v555.name), FontFace = fonts.Display, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
            label({Name = "Weapon", TextSize = 11, ZIndex = 23, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -32), Size = UDim2.new(1, -20, 0, 14), Text = string.upper(weaponInfo.Name(v555.weapon)), TextColor3 = colors.TextMuted, Parent = parent})
            local parent2 = ui.new("Frame", {Name = "Strip", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = v556.color, ZIndex = 23, (ui.Corner(12)), Parent = parent})
            ui.new("Frame", {Name = "Cap", BorderSizePixel = 0, ZIndex = 23, Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = v556.color, Parent = parent2})
            label({Name = "Rarity", TextSize = 11, ZIndex = 24, Position = udim2FromOffset(10, 0), Size = UDim2.new(0.6, -10, 1, 0), Text = v556.name, TextColor3 = SkinArt.TextOn(v556.color), Parent = parent2})
            local v560 = {Name = "Chance", AutoLocalize = false, TextSize = 14, ZIndex = 24, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0.4, 0, 1, 0)}
            local v561 = (v552[v554] or 0) * 100
            v560.Text = string.format("%." .. 2 .. "f%%", v561)
            v560.FontFace = fonts.Display
            v560.TextColor3 = SkinArt.TextOn(v556.color)
            v560.TextXAlignment = Enum.TextXAlignment.Right
            v560.Parent = parent2
            label(v560)

            if skins.Owns(v554) then
                local parent4 = ui.new("Frame", {Name = "Owned", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(24, 24), BackgroundColor3 = colors.Success, ZIndex = 24, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = parent})
                ui.Icon("check", 14, colors.TextDark, {ZIndex = 25, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent4})
            end
        end

        fillSplit(ui6, a547, 12)

        for _, descendant in ui6:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 22
            end
        end
    end

    local function layoutContents()
        --[[
          name: layoutContents
          line: 1233
          upvalues:
            win (copy, index: 1)
            compact (ref,  index: 2)
            parent2 (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            ui5 (copy, index: 5)
            v533 (copy, index: 6)
            parent3 (copy, index: 7)
            ui6 (copy, index: 8)
            v538 (copy, index: 9)
        ]]
        local v566
        local v567
        local offset = win.Holder.Size.X.Offset
        local offset2 = win.Holder.Size.Y.Offset
        local v570 = offset - 40
        local v571 = compact and 1100 or 960
        local v572 = math.min(v570, v571)
        parent2.Size = udim2FromOffset(v572, (math.min(offset2 - 30, 640)))
        local v573 = v572 - 36 - 8

        if compact then
            v566 = 150
        else
            v566 = 170
        end

        local clampedValue = math.clamp(math.floor(v573 / v566), 3, 6)
        local flooredValue = math.floor((((v572 - 36) - 8) - 14 - ((clampedValue - 1) * 10)) / clampedValue)
        ui5.CellSize = udim2FromOffset(flooredValue, (math.floor(flooredValue * 1.18)))
        v533.Visible = not compact

        if compact then
            v567 = 56
        else
            v567 = 80
        end

        parent3.Position = udim2FromOffset(18, v567)
        local newUDim2 = UDim2.new
        local v577 = compact and 56 or 80
        local v578 = -v577
        local v579 = compact and 110 or 150
        parent3.Size = newUDim2(1, -36, 1, v578 - v579)
        newUDim2 = UDim2.new
        local v580 = compact and -76 or -114
        ui6.Position = newUDim2(0, 24, 1, v580)
        v538.Visible = not compact
    end

    openContents = function(a581)
        --[[
          name: openContents
          line: 1247
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            v531 (ref,  index: 3)
            v532 (copy, index: 4)
            uiStroke (copy, index: 5)
            v539 (copy, index: 6)
            v544 (copy, index: 7)
            v538 (copy, index: 8)
            v540 (copy, index: 9)
            a25 (copy, index: 10)
            fmtLeft2 (copy, index: 11)
            layoutContents (copy, index: 12)
            buildContents (copy, index: 13)
            ancestor (copy, index: 14)
            ui (copy, index: 15)
            theme (copy, index: 16)
            parent2 (copy, index: 17)
            guiService (copy, index: 18)
            v534 (copy, index: 19)
        ]]
        local v582 = data.Crate(a581)

        if not v582 or #v582.skins == 0 or skins.CrateState(a581) == "off" then
            return
        end

        v531 = a581
        local v583 = skins.CrateLook(a581)
        local v584, v585 = skins.CrateState(a581)
        v532.Text = v583.name
        uiStroke.Color = v583.accent
        local visible = v584 ~= "open"
        local v587 = data.RobuxOnly(a581)
        v539.Instance.Visible = not visible and not v587
        v544.Instance.Visible = visible
        local text2 = 0 < skins.FreeOpens(a581) and "Each open rolls a rarity first, then one of its skins evenly."
            or v587
                and "Robux only. Each open rolls a rarity first, then one of its skins evenly. A duplicate gives tickets back."
            or "Each open rolls a rarity first, then one of its skins evenly. Tickets and Robux have the same odds. A duplicate gives tickets back."
        v538.Text = text2
        v540.Set(skins.CratePrice(a581))
        local v589 = skins.Tickets()
        local style = not (skins.CratePrice(a581) <= v589) and "Dark" or "Primary"
        v539:SetStyle(style)
        local text = if v585 then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(v585 - skins.Now())) else a25.Loc.T("COMING SOON")
        v544:SetText(text)
        layoutContents()
        buildContents(a581)
        ancestor.Visible = true
        ancestor.BackgroundTransparency = 1
        ui.Tween(ancestor, theme.Tween.Smooth, {BackgroundTransparency = 0.35})
        ui.SlideIn(parent2, Vector2.new(0, 24), theme.Tween.Pop, UDim2.fromScale(0.5, 0.5))
        a25.Sounds.Play("Open")

        if ui.Gamepad then
            guiService.SelectedObject = if not visible and not v587 then v539.Instance else v534
        end
    end

    local function closeContents()
        --[[
          name: closeContents
          line: 1279
          upvalues:
            ancestor (copy, index: 1)
            v545 (copy, index: 2)
            weaponIcon (copy, index: 3)
            guiService (copy, index: 4)
            v144 (copy, index: 5)
            v531 (ref,  index: 6)
        ]]
        if not ancestor.Visible then
            return
        end

        ancestor.Visible = false

        for _, v594 in v545 do
            weaponIcon.Set(v594, nil)
        end

        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(ancestor) then
            guiService.SelectedObject = nil

            for _, v597 in v144 do
                if v597.id == v531 and v597.odds then
                    guiService.SelectedObject = v597.odds.Instance
                end
            end
        end
    end

    v534.Activated:Connect(closeContents)
    ancestor.Activated:Connect(closeContents)
    v539.Activated:Connect(
        function()
            --[[
              line: 1299
              upvalues:
                openCrate (ref,  index: 1)
                v531 (ref,  index: 2)
                v539 (copy, index: 3)
            ]]
            openCrate(v531, v539.Instance)
        end
    )
    local v598 = nil

    v353 = CratePreview.Mount(
        a25,
        {
            win = win,
            parent = content,
            selectionLook = ui2,
            openCrate = (function(a599, a600)
                --[[
                  name: openCrate
                  line: 1309
                  upvalues:
                    openCrate (ref, index: 1)
                ]]
                openCrate(a599, a600)
            end),
            buyCrate = (function(a601, a602, a603)
                --[[
                  name: buyCrate
                  line: 1312
                  upvalues:
                    buyCrate (ref, index: 1)
                ]]
                buyCrate(a601, a602, a603)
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
            fmtLeft = (function(a604: number)
                --[[
                  name: fmtLeft
                  line: 86
                  upvalues:
                    a25 (copy, index: 1)
                    fmtLeft2 (copy, index: 2)
                ]]
                return a25.Loc.T(fmtLeft2(a604))
            end),
            onBack = (function()
                --[[
                  name: onBack
                  line: 1321
                  upvalues:
                    v598 (ref, index: 1)
                ]]
                v598()
            end)
        }
    )

    openPreview = function(a605, a606)
        --[[
          name: openPreview
          line: 1325
          upvalues:
            skins (copy, index: 1)
            ancestor (copy, index: 2)
            closeContents (copy, index: 3)
            v353 (ref,  index: 4)
            parent (copy, index: 5)
        ]]
        if skins.CrateState(a605) == "off" then
            return false
        end

        if ancestor.Visible then
            closeContents()
        end

        if not v353.Show(a605, a606) then
            return false
        end

        parent.Visible = false

        return true
    end

    v598 = function()
        --[[
          line: 1338
          upvalues:
            v353 (ref,  index: 1)
            parent (copy, index: 2)
            v144 (copy, index: 3)
            ui (copy, index: 4)
            guiService (copy, index: 5)
        ]]
        if not v353.Shown() then
            return
        end

        local v607 = v353.CrateId()
        v353.Hide()
        parent.Visible = true

        for v608, v609 in v144 do
            ui.Enter(v609.holder, Vector2.new(-18, 0), ((v608 - 1) * 0.04) + 0.02)
            v609.lastTurn = os.clock() + ((v608 - 1) * 0.8)
        end

        if ui.Gamepad then
            for _, v611 in v144 do
                if v611.id == v607 and v611.previewBtn then
                    guiService.SelectedObject = v611.previewBtn
                end
            end
        end
    end

    local v612 = false
    local stepped = false

    local function stepAside(a615)
        --[[
          name: stepAside
          line: 1361
          upvalues:
            stepped (ref,  index: 1)
            win (copy, index: 2)
        ]]
        stepped = a615
        win.Holder.Visible = not a615
    end

    local function setOpenEnabled(a617: boolean)
        --[[
          name: setOpenEnabled
          line: 1365
          upvalues:
            v144 (copy, index: 1)
            v539 (copy, index: 2)
            v353 (ref,  index: 3)
        ]]
        for _, v619 in v144 do
            if v619.open then
                v619.open:SetEnabled(a617)
            end
        end

        v539:SetEnabled(a617)
        v353.SetOpenEnabled(a617)
    end

    local function mainButton(a621)
        --[[
          name: mainButton
          line: 1374
          upvalues:
            v353 (ref,  index: 1)
            v144 (copy, index: 2)
        ]]
        if v353.Shown() and v353.CrateId() == a621 then
            return v353.OpenButton() or v353.DefaultSelect()
        end

        for _, v623 in v144 do
            if v623.id == a621 then
                if v623.open or v623.robuxMain then
                    local v624 = v623.open or v623.robuxMain
                    return v624.Instance
                end
            end
        end

        return nil
    end

    local function onRevealClosed(a626)
        --[[
          name: onRevealClosed
          line: 1385
          upvalues:
            stepped (ref,  index: 1)
            win (copy, index: 2)
            a25 (copy, index: 3)
            v49 (copy, index: 4)
            paintSubtitle (copy, index: 5)
            v144 (copy, index: 6)
            paintCard (copy, index: 7)
            v353 (ref,  index: 8)
            ui (copy, index: 9)
            guiService (copy, index: 10)
            mainButton (copy, index: 11)
        ]]
        return function(a627)
            --[[
              line: 1386
              upvalues:
                stepped (ref,  index: 1)
                win (copy, index: 2)
                a25 (copy, index: 3)
                v49 (copy, index: 4)
                paintSubtitle (copy, index: 5)
                v144 (copy, index: 6)
                paintCard (copy, index: 7)
                v353 (ref,  index: 8)
                ui (copy, index: 9)
                guiService (copy, index: 10)
                mainButton (copy, index: 11)
                a626 (copy, index: 12)
            ]]
            stepped = false
            win.Holder.Visible = true

            if a627 then
                local v628

                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                    v628 = true
                else
                    v628 = false
                end

                if v628 then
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
            local v630 = a25.MenuManager.Has("Quests")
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
            setPlus("tickets", v630)

            for _, v632 in v144 do
                paintCard(v632)
            end

            if v353 then
                v353.Paint()
            end

            if ui.Gamepad then
                guiService.SelectedObject = mainButton(a626)
            end
        end
    end

    openCrate = function(a633, a634)
        --[[
          name: openCrate
          line: 1401
          upvalues:
            skins (copy, index: 1)
            v612 (ref,  index: 2)
            data (copy, index: 3)
            a25 (copy, index: 4)
            ui (copy, index: 5)
            v49 (copy, index: 6)
            setOpenEnabled (copy, index: 7)
            paintSubtitle (copy, index: 8)
            win (copy, index: 9)
            v144 (copy, index: 10)
            paintCard (copy, index: 11)
            v353 (ref,  index: 12)
            closeContents (copy, index: 13)
            stepped (ref,  index: 14)
            crateOpen (copy, index: 15)
            guiService (copy, index: 16)
            mainButton (copy, index: 17)
        ]]
        local free = 0 < skins.FreeOpens(a633)

        if not v612 and skins.CrateState(a633) == "open" then
            if data.RobuxOnly(a633) then
                if not free then
                    return
                end
            end

            local v636 = skins.CratePrice(a633)

            if not free then
                if skins.Tickets() < v636 then
                    a25.Sounds.Play("Error")
                    ui.Shake(a634, 6)
                    a25.Toast(string.format("You need %d more tickets", v636 - skins.Tickets()), "warning")
                    v49.Bump("tickets")

                    return
                end
            end

            v612 = true
            setOpenEnabled(false)
            local keysBefore = skins.Tickets()
            local v638, v639 = skins.Open(a633)
            v612 = false
            setOpenEnabled(true)

            if v638 then
                if not win.IsOpen then
                    return
                end

                a25.Sounds.Play("Click")
                closeContents()
                stepped = true
                win.Holder.Visible = false

                if not crateOpen.Play(
                    a633,
                    v639,
                    {
                        keysBefore = keysBefore,
                        free = free,
                        onClose = (function(a640)
                            --[[
                              line: 1386
                              upvalues:
                                stepped (ref,  index: 1)
                                win (copy, index: 2)
                                a25 (copy, index: 3)
                                v49 (copy, index: 4)
                                paintSubtitle (copy, index: 5)
                                v144 (copy, index: 6)
                                paintCard (copy, index: 7)
                                v353 (ref,  index: 8)
                                ui (copy, index: 9)
                                guiService (copy, index: 10)
                                mainButton (copy, index: 11)
                                a633 (copy, index: 12)
                            ]]
                            stepped = false
                            win.Holder.Visible = true

                            if a640 then
                                local v641

                                if a25.MenuManager.Has("Quests") then
                                    a25.MenuManager.Open("Quests")
                                    v641 = true
                                else
                                    v641 = false
                                end

                                if v641 then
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
                            local v643 = a25.MenuManager.Has("Quests")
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
                            setPlus("tickets", v643)

                            for _, v645 in v144 do
                                paintCard(v645)
                            end

                            if v353 then
                                v353.Paint()
                            end

                            if ui.Gamepad then
                                guiService.SelectedObject = mainButton(a633)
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

            local v646
            a25.Sounds.Play("Error")
            ui.Shake(a634, 6)
            a25.Toast(tostring(v639), "error")
            v49.Refresh(nil)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus

            if a25.MenuManager.Has("Quests") then
                v646 = function()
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
                v646 = nil
            end

            setPlus("tickets", v646)

            for _, v649 in v144 do
                paintCard(v649)
            end

            if v353 then
                v353.Paint()
            end
        end
    end

    buyCrate = function(a650, a651, a652)
        --[[
          name: buyCrate
          line: 1439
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
            v353 (ref,  index: 10)
        ]]
        if not skins.CanBuyCrate(a650) or skins.CrateState(a650) ~= "open" then
            return
        end

        if economy.Pending(skins.CrateProduct(a650, a651)) then
            return
        end

        a25.Sounds.Play("Click")

        if not skins.BuyCrate(a650, a651) then
            ui.Shake(a652, 5)
        end

        v49.Refresh(nil)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v654 = a25.MenuManager.Has("Quests")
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
        setPlus("tickets", v654)

        for _, v656 in v144 do
            paintCard(v656)
        end

        if v353 then
            v353.Paint()
        end
    end

    local function preloadReveal()
        --[[
          name: preloadReveal
          line: 1455
          upvalues:
            skins (copy, index: 1)
            CreatorReveal (copy, index: 2)
            a25 (copy, index: 3)
            data (copy, index: 4)
            CreatorAvatar (copy, index: 5)
        ]]
        local creatorCrate = game:GetService("Players").LocalPlayer:GetAttribute("CreatorCrate")

        if type(creatorCrate) == "string" and skins.Creator(creatorCrate) then
            CreatorReveal.Preload(a25, creatorCrate)
            return
        end

        for _, crate in data.CRATES do
            if crate.creatorUserId and skins.CrateState(crate.id) == "open" then
                CreatorAvatar.Preload(crate.creatorUserId, crate.creatorWeapon)
            end
        end
    end

    game:GetService("Players").LocalPlayer:GetAttributeChangedSignal("CreatorCrate"):Connect(preloadReveal)
    task.delay(4, preloadReveal)

    revealCreator = function(a661)
        --[[
          name: revealCreator
          line: 1471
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
            v353 (ref,  index: 15)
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
                a661,
                function(a662)
                    --[[
                      line: 1478
                      upvalues:
                        skins (copy, index: 1)
                        a661 (copy, index: 2)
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
                        v353 (ref,  index: 13)
                        weaponIcon (copy, index: 14)
                        fillFan (copy, index: 15)
                        showPreview (copy, index: 16)
                        theme (copy, index: 17)
                        ui (copy, index: 18)
                        openCrate (ref,  index: 19)
                        mainButton (copy, index: 20)
                    ]]
                    skins.SetCreatorRevealed(a661, true)
                    stepped = false
                    win.Holder.Visible = true

                    if not win.IsOpen then
                        if not a662 or state.InMatch() then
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
                        local v664 = a25.MenuManager.Has("Quests")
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
                        setPlus("tickets", v664)

                        for _, v666 in v144 do
                            paintCard(v666)
                        end

                        if v353 then
                            v353.Paint()
                        end

                        for v667, v668 in v144 do
                            weaponIcon.PreloadSkins(v668.skins)

                            if #v668.skins ~= 0 then
                                if v668.fan then
                                    fillFan(v668)
                                else
                                    v668.previewIdx = (v668.previewIdx % #v668.skins) + 1
                                    showPreview(v668, v668.skins[v668.previewIdx], true)
                                end
                            end

                            if v668.state ~= "open" or not (0 < #v668.skins) then
                                ui.Enter(v668.holder, Vector2.new(0, 18), (v667 * 0.05) + 0.04)
                            else
                                local fx = v668.fx
                                local v670 = {mode = "box", kind = "sparkle", speed = 30, grav = -50, size = 14, life = 1.5, box = if v668.fan then Vector2.new(260, 130) else Vector2.new(120, 70)}
                                v670.colors = {v668.look.accent, theme.Lighten(v668.look.accent, 0.35)}
                                v668.stopFx = fx:Emit(1.6, v670)
                                ui.Enter(v668.holder, Vector2.new(0, 18), (v667 * 0.05) + 0.04)
                            end
                        end
                    end

                    if a662 then
                        task.delay(
                            0.35,
                            function()
                                --[[
                                  line: 1500
                                  upvalues:
                                    win (copy, index: 1)
                                    stepped (ref,  index: 2)
                                    openCrate (ref,  index: 3)
                                    a661 (copy, index: 4)
                                    mainButton (copy, index: 5)
                                ]]
                                if win.IsOpen and not stepped then
                                    openCrate(a661, (mainButton(a661) or win.Holder))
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

    skins.ResultsHandler = function(a671, a672)
        --[[
          line: 1513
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
            v353 (ref,  index: 11)
            ui (copy, index: 12)
            guiService (copy, index: 13)
            mainButton (copy, index: 14)
        ]]
        if state.InMatch() or #a672 == 0 or crateOpen.IsPlaying() then
            return false
        end

        closeContents()

        if win.IsOpen then
            stepped = true
            win.Holder.Visible = false
        end

        local v673 = {}

        for index = 2, #a672 do
            table.insert(v673, a672[index])
        end

        local play = crateOpen.Play
        local v676 = a672[1]
        local v677 = {free = true, queue = if 0 < #v673 then v673 else nil}

        v677.onClose = function(a678)
            --[[
              line: 1386
              upvalues:
                stepped (ref,  index: 1)
                win (copy, index: 2)
                a25 (copy, index: 3)
                v49 (copy, index: 4)
                paintSubtitle (copy, index: 5)
                v144 (copy, index: 6)
                paintCard (copy, index: 7)
                v353 (ref,  index: 8)
                ui (copy, index: 9)
                guiService (copy, index: 10)
                mainButton (copy, index: 11)
                a671 (copy, index: 12)
            ]]
            stepped = false
            win.Holder.Visible = true

            if a678 then
                local v679

                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                    v679 = true
                else
                    v679 = false
                end

                if v679 then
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
            local v681 = a25.MenuManager.Has("Quests")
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
            setPlus("tickets", v681)

            for _, v683 in v144 do
                paintCard(v683)
            end

            if v353 then
                v353.Paint()
            end

            if ui.Gamepad then
                guiService.SelectedObject = mainButton(a671)
            end
        end

        local v684 = play(a671, v676, v677)
        if not v684 then
            stepped = false
            win.Holder.Visible = true
        end

        return v684
    end

    local timestamp = os.clock()

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 1534
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                parent (copy, index: 3)
                timestamp (copy, index: 4)
                skins (copy, index: 5)
                v144 (copy, index: 6)
                v360 (copy, index: 7)
                nextPreview (copy, index: 8)
            ]]
            if not win.IsOpen or stepped or not parent.Visible then
                return
            end

            local elapsedTime = os.clock() - timestamp
            skins.Tickets()
            local timestamp2 = os.clock()

            for v689, v690 in v144 do
                local rays = v690.rays
                local rotation = rays.Rotation
                local v693 = v689 % 2 ~= 0 and 6 or -7
                rays.Rotation = rotation + (deltaTime * v693)

                if v690.crateArt then
                    local v694 = v690.state == "open" and (v690.fan and 0.018 or 0.025) or 0.01
                    v690.crateArt.Frame.Position = UDim2.fromScale(0.5, (math.sin((elapsedTime * 2.1) + v689) * v694) + 0.5)
                end

                if v690.plate then
                    local rays2 = v690.plate.rays
                    rays2.Rotation += (deltaTime * 6)
                    v690.plate.glow.ImageTransparency = (math.sin(elapsedTime * 2.2) * 0.12) + 0.42
                end

                if v690.fan then
                    for v696, v697 in v690.fan do
                        local v698 = v696 ~= 2 and (v696 ~= 3 and 0 or 1) or -1
                        local v699 = if v690.avatar and v360[v696] then v360[v696][4] else v698 * 32 + -45
                        v697.Rotation = v699 + (math.sin((elapsedTime * 0.9) + (v696 * 1.7)) * 2.2)
                    end
                elseif 2.5 <= timestamp2 - v690.lastTurn then
                    v690.lastTurn = timestamp2
                    nextPreview(v690)
                end
            end
        end
    )

    ui.Every(
        win.Root,
        1,
        function()
            --[[
              line: 1567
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
                v353 (ref,  index: 10)
                fillFan (copy, index: 11)
                showPreview (copy, index: 12)
                v598 (ref,  index: 13)
            ]]
            if not win.IsOpen or stepped then
                return
            end

            if not buildCards() then
                if not v353.Tick() then
                    v598()
                end

                paintSubtitle()

                for _, v701 in v144 do
                    if v701.state ~= "open" then
                        paintCard(v701)
                    end
                end

                return
            end

            layoutWindow()
            v49.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus
            local v703 = a25.MenuManager.Has("Quests")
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
            setPlus("tickets", v703)

            for _, v705 in v144 do
                paintCard(v705)
            end

            if v353 then
                v353.Paint()
            end

            for _, v707 in v144 do
                if #v707.skins ~= 0 then
                    if v707.fan then
                        fillFan(v707)
                    else
                        v707.previewIdx = (v707.previewIdx % #v707.skins) + 1
                        showPreview(v707, v707.skins[v707.previewIdx], true)
                    end
                end
            end

            if not v353.Tick() then
                v598()
            end
        end
    )

    local canBuyCrates = skins.CanBuyCrates()

    skins.Changed:Connect(
        function()
            --[[
              line: 1594
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                skins (copy, index: 3)
                canBuyCrates (ref,  index: 4)
                layoutWindow (copy, index: 5)
                v353 (ref,  index: 6)
                v49 (copy, index: 7)
                paintSubtitle (copy, index: 8)
                a25 (copy, index: 9)
                v144 (copy, index: 10)
                paintCard (copy, index: 11)
            ]]
            if win.IsOpen and not stepped then
                local v709

                if skins.CanBuyCrates() ~= canBuyCrates then
                    canBuyCrates = skins.CanBuyCrates()
                    layoutWindow()
                    v353.Layout()
                end

                v49.Refresh(nil)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus

                if a25.MenuManager.Has("Quests") then
                    v709 = function()
                        --[[
                          line: 149
                          upvalues:
                            a25 (copy, index: 1)
                        ]]
                        if a25.MenuManager.Has("Quests") then
                            a25.MenuManager.Open("Quests")
                        end
                    end

                    v709 = v144
                else
                    v709, v709 = nil, v144
                end

                setPlus("tickets", v709)

                for _, v712 in v709 do
                    paintCard(v712)
                end

                if v353 then
                    v353.Paint()
                end
            end
        end
    )

    economy.Changed:Connect(
        function()
            --[[
              line: 1605
              upvalues:
                win (copy, index: 1)
                v144 (copy, index: 2)
                paintCard (copy, index: 3)
                v353 (ref,  index: 4)
            ]]
            if win.IsOpen then
                for _, v714 in v144 do
                    paintCard(v714)
                end

                v353.Paint()
            end
        end
    )

    wallet.Changed:Connect(
        function()
            --[[
              line: 1614
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                v49 (copy, index: 3)
                v144 (copy, index: 4)
                paintCard (copy, index: 5)
                v353 (ref,  index: 6)
            ]]
            if win.IsOpen and not stepped then
                v49.Refresh()

                for _, v716 in v144 do
                    paintCard(v716)
                end

                v353.Paint()
            end
        end
    )

    local function defaultSelect()
        --[[
          name: defaultSelect
          line: 1625
          upvalues:
            crateOpen (copy, index: 1)
            ancestor (copy, index: 2)
            v539 (copy, index: 3)
            v534 (copy, index: 4)
            v353 (ref,  index: 5)
            v144 (copy, index: 6)
        ]]
        if crateOpen.IsPlaying() then
            return crateOpen.Select()
        end

        if ancestor.Visible then
            if v539.Instance.Visible then
                return v539.Instance
            end

            return v534
        end

        if v353.Shown() then
            return v353.DefaultSelect()
        end

        if v144[1] and v144[1].plate then
            return v144[1].plate.button.Instance
        end

        for _, v719 in v144 do
            if v719.open then
                return v719.open.Instance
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
          line: 1647
          upvalues:
            win (copy, index: 1)
            openContents (ref,  index: 2)
            openPreview (ref,  index: 3)
            buildCards (copy, index: 4)
            ui3 (copy, index: 5)
            layoutWindow (copy, index: 6)
            ancestor (copy, index: 7)
            stepped (ref,  index: 8)
            v353 (ref,  index: 9)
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
        v353.Hide()
        parent.Visible = true
        win:Open()

        if crate and not odds then
            openPreview(crate, skin)
        end

        v49.Refresh(true)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v726 = a25.MenuManager.Has("Quests")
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
        setPlus("tickets", v726)

        for _, v728 in v144 do
            paintCard(v728)
        end

        if v353 then
            v353.Paint()
        end

        for v729, v730 in v144 do
            weaponIcon.PreloadSkins(v730.skins)
            v730.previewIdx = 0
            v730.lastTurn = os.clock() + ((v729 - 1) * 0.8)

            if #v730.skins ~= 0 then
                if v730.fan then
                    fillFan(v730)
                else
                    v730.previewIdx = (v730.previewIdx % #v730.skins) + 1
                    showPreview(v730, v730.skins[v730.previewIdx], true)
                end
            end

            if v730.state == "open" then
                if not (0 < #v730.skins) then
                    continue
                end

                local fx = v730.fx
                local v732 = {mode = "box", kind = "sparkle", speed = 30, grav = -50, size = 14, life = 1.5, box = if v730.fan then Vector2.new(260, 130) else Vector2.new(120, 70)}
                v732.colors = {v730.look.accent, theme.Lighten(v730.look.accent, 0.35)}
                v730.stopFx = fx:Emit(1.6, v732)
            end
        end

        for v733, v734 in v144 do
            ui.Enter(v734.holder, Vector2.new(0, 18), (v733 * 0.05) + 0.04)
        end

        if a25.SeenShop then
            a25.SeenShop()
        end

        if crate and odds then
            task.delay(
                0.25,
                function()
                    --[[
                      line: 1688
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
                      line: 1695
                      upvalues:
                        guiService (copy, index: 1)
                        defaultSelect (copy, index: 2)
                    ]]
                    guiService.SelectedObject = defaultSelect()
                end
            )
        end
    end

    local function closeWindow(a736)
        --[[
          name: closeWindow
          line: 1700
          upvalues:
            crateOpen (copy, index: 1)
            closeContents (copy, index: 2)
            v353 (ref,  index: 3)
            v144 (copy, index: 4)
            guiService (copy, index: 5)
            win (copy, index: 6)
        ]]
        if crateOpen.IsPlaying() then
            crateOpen.Stop()
        end

        closeContents()
        v353.Hide()

        for _, v738 in v144 do
            if v738.stopFx then
                v738.stopFx()
                v738.stopFx = nil
            end

            v738.fx:Clear()
        end

        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(win.Root) then
            guiService.SelectedObject = nil
        end

        win:Close(a736)
    end

    local function back()
        --[[
          name: back
          line: 1720
          upvalues:
            crateOpen (copy, index: 1)
            CreatorReveal (copy, index: 2)
            ancestor (copy, index: 3)
            closeContents (copy, index: 4)
            v353 (ref,  index: 5)
            v598 (ref,  index: 6)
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

        if v353.Shown() then
            v598()
            return true
        end

        return false
    end

    a25.MenuManager.Register("Shop", {open = openWindow, close = closeWindow, select = defaultSelect, back = back})

    state.PlayerStateChanged:Connect(
        function(a741)
            --[[
              line: 1743
              upvalues:
                a25 (copy, index: 1)
            ]]
            if a741 == "Match" and a25.MenuManager.IsOpen("Shop") then
                a25.MenuManager.Close("Shop", true)
            end
        end
    )

    local function relayout()
        --[[
          name: relayout
          line: 1748
          upvalues:
            win (copy, index: 1)
            layoutWindow (copy, index: 2)
            ancestor (copy, index: 3)
            layoutContents (copy, index: 4)
            v353 (ref,  index: 5)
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

            v353.Layout()
            win.Refit()
            v49.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus
            local v744 = a25.MenuManager.Has("Quests")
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
            setPlus("tickets", v744)

            for _, v746 in v144 do
                paintCard(v746)
            end

            if v353 then
                v353.Paint()
            end
        end
    end

    ui.LayoutChanged:Connect(relayout)
    ui.OnResize(relayout)

    a25.Debug.shop = function(a747, stateKey, a749)
        --[[
          line: 1771
          upvalues:
            a25 (copy, index: 1)
            skins (copy, index: 2)
            win (copy, index: 3)
            layoutWindow (copy, index: 4)
            ancestor (copy, index: 5)
            layoutContents (copy, index: 6)
            v353 (ref,  index: 7)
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
            v531 (ref,  index: 22)
            v545 (copy, index: 23)
            stepped (ref,  index: 24)
            crateOpen (copy, index: 25)
            guiService (copy, index: 26)
            v104 (copy, index: 27)
            v105 (copy, index: 28)
        ]]
        local viewports
        local contents

        if a747 == "open" then
            local crate
            local open = a25.MenuManager.Open
            local v754 = {}

            if type(stateKey) ~= "string" then
                crate = nil
            else
                crate = stateKey
            end

            v754.crate = crate
            open("Shop", v754)
        elseif a747 == "mock" then
            local v755

            if type(stateKey) ~= "table" then
                v755 = {shop = true, tickets = 35, robux = true}
            else
                v755 = stateKey
            end

            if v755.shop == nil then
                v755.shop = true
            end

            skins.SetMock(v755)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v353.Layout()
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

                if v353 then
                    v353.Paint()
                end
            end
        elseif a747 == "unmock" then
            skins.SetMock(nil)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v353.Layout()
                win.Refit()
                v49.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus
                local v761 = a25.MenuManager.Has("Quests")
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
                setPlus("tickets", v761)

                for _, v763 in v144 do
                    paintCard(v763)
                end

                if v353 then
                    v353.Paint()
                end
            end
        elseif a747 == "state" and type(stateKey) == "string" then
            local v764 = skins.Mock() or {shop = true, tickets = 35, robux = true}
            v764.states = v764.states or {}
            v764.states[stateKey] = a749 ~= "soon" and "open" or "soon"
            skins.SetMock(v764)
        elseif a747 == "tickets" and skins.Mock() then
            local v765 = skins.Mock()
            v765.tickets = tonumber(stateKey) or 0
            skins.SetMock(v765)
        elseif a747 == "contents" and type(stateKey) == "string" then
            openContents(stateKey)
        elseif a747 == "closeContents" then
            closeContents()
        elseif a747 == "open1" then
            local v766

            if type(stateKey) ~= "string" then
                v766 = v144[1] and v144[1].id
            else
                v766 = stateKey
            end

            local v767 = v766 and mainButton(v766)

            if v766 and v767 then
                task.spawn(openCrate, v766, v767)
            end
        elseif a747 == "buy" and type(stateKey) == "string" then
            task.spawn(buyCrate, stateKey, a749 == true, win.Holder)
        elseif a747 == "reveal" then
            local v768
            local taskSpawn = task.spawn
            local revealCreator2 = revealCreator

            if type(stateKey) ~= "string" then
                v768 = "tanqr"
            else
                v768 = stateKey
            end

            taskSpawn(revealCreator2, v768)
        elseif a747 == "zap" then
            for _, v772 in v144 do
                if v772.avatar then
                    v772.avatar:Zap((tonumber(stateKey)))
                end
            end
        elseif a747 == "revealClose" then
            CreatorReveal.Close(stateKey == true)
        elseif a747 == "scroll" then
            local v773 = stateKey ~= -1 and 1 or -1
            local x = ui3.CanvasPosition.X
            local offset = ui3.CanvasSize.X.Offset
            local v776 = not (0 < offset) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
            scrollTo((math.floor((x / v776 / v99.step) + 0.5) + v773) * v99.step)
        elseif a747 == "fit" then
            v99.forceFit = tonumber(stateKey)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v353.Layout()
                win.Refit()
                v49.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus
                local v778 = a25.MenuManager.Has("Quests")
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
                setPlus("tickets", v778)

                for _, v780 in v144 do
                    paintCard(v780)
                end

                if v353 then
                    v353.Paint()
                end
            end
        end

        local v781 = 0
        viewports = v781

        for _, descendant in win.Root:GetDescendants() do
            if descendant:IsA("ViewportFrame") then
                viewports += 1
            end
        end

        local parts = {}

        for _, v786 in v144 do
            local stringFormat = string.format
            local id = v786.id
            local state = v786.state
            local text = v786.main.Label.Text
            local v791

            if not v786.buy3 or not v786.buy3.Instance.Visible then
                v791 = "no robux"
                table.insert(parts, stringFormat("%s:%s %s | %s", id, state, text, v791))
            else
                local v792

                if v786.buy1 then
                    v792 = v786.buy1.Label.Text
                else
                    v792 = not v786.robuxMain and "" or v786.robuxMain.Label.Text
                end

                v791 = v792 .. " / " .. v786.buy3.Label.Text
                table.insert(parts, stringFormat("%s:%s %s | %s", id, state, text, v791))
            end
        end

        local v793 = {open = win.IsOpen, shopOn = skins.ShopOn(), tickets = v49.Tickets.Amount.Label.Text, subtitle = win.Subtitle.Text, cards = table.concat(parts, " || ")}

        if ancestor.Visible then
            contents = v531
            contents = contents or false
        else
            contents = false
        end

        v793.contents = contents
        v793.preview = v353.Shown() and v353.CrateId() or false
        v793.contentsTiles = #v545
        v793.viewports = viewports
        v793.stepped = stepped
        v793.playing = crateOpen.IsPlaying()
        v793.quests = a25.MenuManager.Has("Quests")
        v793.selected = if guiService.SelectedObject then guiService.SelectedObject:GetFullName() else false
        v793.carousel = string.format("x %d / %d, step %d, fit %d, arrows %s %s", ui3.CanvasPosition.X, v99.maxX, v99.step, v99.fit, tostring(v104.Visible), (tostring(v105.Visible)))

        return v793
    end

    a25.Debug.crate = function(crate, a795, a796)
        --[[
          line: 1855
          upvalues:
            v598 (ref,  index: 1)
            v353 (ref,  index: 2)
            skins (copy, index: 3)
            win (copy, index: 4)
            a25 (copy, index: 5)
            openPreview (ref,  index: 6)
        ]]
        if crate == "back" then
            v598()
            return v353.State()
        end

        if type(crate) == "string" then
            if skins.CrateWithdrawn(crate) or skins.CrateState(crate) == "off" then
                return "crate " .. crate .. " is withdrawn or off: no preview"
            end

            local skin

            if a795 ~= "select" then
                skin = nil
            elseif type(a796) ~= "string" then
                skin = nil
            else
                skin = a796
            end

            if win.IsOpen then
                if not v353.Shown() or v353.CrateId() ~= crate then
                    openPreview(crate, skin)
                elseif skin and not v353.Select(skin) then
                    return "no skin " .. skin .. " in " .. crate
                end
            else
                a25.MenuManager.Open("Shop", {crate = crate, skin = skin})
            end

            if a795 == "effect" then
                local v798 = v353.State()
                v798.played = v353.PlayEffect()
                return v798
            end
        end

        return v353.State()
    end
end

return v9