local guiService = game:GetService("GuiService")
local runService = game:GetService("RunService")
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local CratePreview = require(script.Parent:WaitForChild("CratePreview"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local CreatorAvatar = require(script.Parent.Parent:WaitForChild("CreatorAvatar"))
local CreatorMoves = require(script.Parent.Parent:WaitForChild("CreatorMoves"))
local CreatorReveal = require(script.Parent:WaitForChild("CreatorReveal"))
local v9 = {}
local mockPrice = {single = 249, triple = 724}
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
          line: 358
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

    local openCrate = nil
    local buyCrate = nil
    local openContents = nil
    local openPreview = nil
    local revealCreator = nil

    local function makePlate(id, parent)
        --[[
          name: makePlate
          line: 375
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
        local v163 = {t = 0, frame = ui3, rays = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.78, ZIndex = 21, AnchorPoint = Vector2.new(0.5, 0.5), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3), Parent = ui3}), glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.4, ZIndex = 21, AnchorPoint = Vector2.new(0.5, 0.5), ImageColor3 = accent, Parent = ui3})}
        local season = ui.Assets.Season
        local v165 = "Crate" .. string.upper((string.sub(id, 1, 1))) .. string.sub(id, 2)
        v163.crate = ui.Image((season[v165] or ""), {Name = "Silhouette", ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, ImageColor3 = Color3.fromRGB(6, 18, 28), Parent = ui3})
        v163.q = label({Name = "Q", AutoLocalize = false, BackgroundTransparency = 1, Text = "?", ZIndex = 23, AnchorPoint = Vector2.new(0.5, 0.5), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = textColor3, Parent = ui3})
        v163.title = label({Name = "Title", AutoLocalize = false, BackgroundTransparency = 1, Text = "HEY TANQR!", ZIndex = 23, FontFace = fonts.Display, Parent = ui3})
        v163.sub = label({Name = "Sub", AutoLocalize = false, BackgroundTransparency = 1, Text = "We have prepared something special for you...", TextWrapped = true, ZIndex = 23, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextYAlignment = Enum.TextYAlignment.Top, Parent = ui3})
        v163.button = ui.Button({Name = "Reveal", Text = "REVEAL", TextSize = 24, Style = "Primary", ZIndex = 24, Sound = false, Parent = ui3})
        v163.button.Label.AutoLocalize = false
        v163.button.Instance.SelectionImageObject = ui2
        v163.button.Activated:Connect(
            function()
                --[[
                  line: 398
                  upvalues:
                    revealCreator (ref,  index: 1)
                    id (copy, index: 2)
                ]]
                revealCreator(id)
            end
        )

        return v163
    end

    local function layoutPlate(plate, a168, a169, compact)
        --[[
          name: layoutPlate
          line: 403
          upvalues:
            udim2FromOffset (copy, index: 1)
        ]]
        local v171
        local textSize
        local textSize2
        local v174 = compact and 16 or 34
        local flooredValue = math.floor(a168 * 0.72)
        local flooredValue2 = math.floor(a169 * 0.5)

        if compact then
            v171 = 0.66
        else
            v171 = 0.62
        end

        local flooredValue3 = math.floor(a169 * v171)
        plate.rays.Size = udim2FromOffset(a169 * 2.2, a169 * 2.2)
        plate.rays.Position = udim2FromOffset(flooredValue, flooredValue2)
        plate.glow.Size = udim2FromOffset(math.floor(flooredValue3 * 1.9), (math.floor(flooredValue3 * 1.6)))
        plate.glow.Position = udim2FromOffset(flooredValue, flooredValue2)
        plate.crate.Size = udim2FromOffset(flooredValue3, flooredValue3)
        plate.crate.Position = udim2FromOffset(flooredValue, flooredValue2)
        plate.q.Size = udim2FromOffset(flooredValue3, flooredValue3)
        plate.q.Position = udim2FromOffset(flooredValue, flooredValue2 + math.floor(flooredValue3 * 0.06))
        plate.q.TextSize = math.floor(flooredValue3 * 0.42)
        local v178 = math.floor((math.min(a168 * 0.52, 640))) - v174

        if compact then
            textSize = 34
        else
            textSize = math.floor((math.clamp(a169 * 0.19, 48, 84)))
        end

        local textSize3 = compact and 15 or 21
        local v180 = compact and 50 or 66
        local v181 = compact and 220 or 320
        local v182 = math.min(v178, v181)
        local v183 = math.floor((math.max(v174, (a169 - (((textSize + 10 + (textSize3 * 2.6)) + 18) + v180)) / 2)))
        plate.title.Position = udim2FromOffset(v174 - 2, v183)
        plate.title.Size = udim2FromOffset(v178 + v174, textSize + 4)
        plate.title.TextSize = textSize
        v183 += textSize + 10
        plate.sub.Position = udim2FromOffset(v174, v183)
        plate.sub.Size = udim2FromOffset(v178, (math.floor(textSize3 * 2.6)))
        plate.sub.TextSize = textSize3
        v183 += math.floor(textSize3 * 2.6) + 18
        plate.button.Instance.Position = udim2FromOffset(v174, v183)
        plate.button.Instance.Size = udim2FromOffset(v182, v180)
        local label = plate.button.Label

        if compact then
            textSize2 = 20
        else
            textSize2 = 26
        end

        label.TextSize = textSize2
    end

    local function makeCard(a186, layoutOrder, kind)
        --[[
          name: makeCard
          line: 443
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
        ]]
        local imageTransparency
        local imageTransparency2
        local look = skins.CrateLook(a186.id)
        local accent = look.accent
        local v193 = a186.state ~= "open"
        local secret = a186.secret == true
        local creator = a186.creator == true
        local spent = creator and a186.free ~= true and not skins.CanBuyCrate(a186.id)
        local skins2 = if not a186.teaser and not secret then ordered(a186.id) else {}
        local v198 = a186.id == "aurora"
        local v199 = false

        if a186.robuxOnly == true then
            v199 = data.RobuxOnly(a186.id)

            if v199 then
                local v200 = creator and (a186.free == true or spent)
                v199 = not v200
            end
        end

        local robuxOnly = a186.robuxOnly == true
        local v202 = kind == "banner"
        local v203 = v193 and 0.35 or 0
        local newUi = ui.new
        local v205 = {BackgroundTransparency = 1, Name = a186.id, LayoutOrder = layoutOrder, Parent = if v202 then ui4 else ui3}
        local ui5 = newUi("Frame", v205)
        local newUi2 = ui.new
        local anchorPoint = Vector2.new(0.5, 0.5)
        local position = UDim2.fromScale(0.5, 0.5)
        local size = UDim2.fromScale(1, 1)
        local v211 = if v202 then Color3.new(1, 1, 1) else colors.Panel
        local ui6 = newUi2("Frame", {Name = "Body", AnchorPoint = anchorPoint, Position = position, Size = size, BackgroundColor3 = v211, BackgroundTransparency = 0, Parent = ui5, ui.Corner(18)})
        local v213 = ui.CenterScale(ui6, "Hover")
        local stroke = ui.Stroke
        local v215 = robuxOnly and 2.5 or 1.5
        local v216 = robuxOnly and 0.1 or 0.55
        stroke(accent, v215, v216).Parent = ui6

        if v202 then
            ui.Gradient(ColorSequence.new({ColorSequenceKeypoint.new(0, accent:Lerp(colors.Void, 0.86)), ColorSequenceKeypoint.new(0.45, accent:Lerp(colors.Void, (math.min(0.92, (v203 * 0.5) + 0.6)))), ColorSequenceKeypoint.new(1, accent:Lerp(colors.Void, v203 + 0.2))}), nil, 0).Parent = ui6
        end

        local newUi3 = ui.new
        local backgroundColor3 = Color3.new(1, 1, 1)
        local backgroundTransparency = v202 and 1 or 0
        local corner = ui.Corner
        local v221 = v202 and 18 or 14
        local ui7 = newUi3("Frame", {Name = "Art", BackgroundColor3 = backgroundColor3, BackgroundTransparency = backgroundTransparency, ClipsDescendants = true, Parent = ui6, corner(v221)})

        if not v202 then
            ui.Gradient(accent:Lerp(colors.Void, v203 + 0.25), accent:Lerp(colors.Void, (math.min(0.95, (v203 * 0.4) + 0.8))), 90).Parent = ui7
        end

        local image = ui.Image
        local rays = ui.Assets.Fx.Rays
        local v225 = {Name = "Rays", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(520, 520), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3)}

        if v193 then
            imageTransparency = 0.92
        else
            imageTransparency = 0.8
        end

        v225.ImageTransparency = imageTransparency
        v225.Parent = ui7
        local rays2 = image(rays, v225)
        local image2 = ui.Image
        local glow = ui.Assets.Icons.Glow
        local v229 = {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(300, 300), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.4)}

        if v193 then
            imageTransparency2 = 0.7
        else
            imageTransparency2 = 0.45
        end

        v229.ImageTransparency = imageTransparency2
        v229.Parent = ui7
        local glow2 = image2(glow, v229)
        local previewIcon = ui.new("Frame", {Name = "Icon", BackgroundTransparency = 1, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(100, 100), Visible = not v202, Parent = ui7})
        local fan = nil

        if v202 and 0 < #skins2 then
            fan = {}
            local v233 = creator and 8 or 3

            for index = 1, math.min(v233, #skins2) do
                local zIndex
                local newUi4 = ui.new
                local v237 = {BackgroundTransparency = 1, Name = "Fan" .. index, AnchorPoint = Vector2.new(0.5, 0.5)}

                if index == 1 then
                    zIndex = 3
                else
                    zIndex = 2
                end

                v237.ZIndex = zIndex
                v237.Parent = ui7
                table.insert(fan, newUi4("Frame", v237))
            end
        end

        local ui8 = ui.new("Frame", {Name = "CrateBox", BackgroundTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0, 1), Size = udim2FromOffset(150, 150), Parent = ui7})
        local ui9 = ui.new("Frame", {Name = "Fx", BackgroundTransparency = 1, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), Parent = ui8})
        local newUi5 = ui.new
        local v241 = {Name = "Tags", BackgroundTransparency = 1, Size = udim2FromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))}
        v241.Parent = if v202 then ui6 else ui7
        local ui10 = newUi5("Frame", v241)

        if not secret then
            ui.Pill(robuxOnly and "SIGNATURE" or v198 and "LIMITED" or "SEASON 1", accent:Lerp(colors.Void, 0.35), {Name = "Tag", Height = 26, TextSize = 13, Transparency = 0, PadX = 10, LayoutOrder = 1, ZIndex = 6, Parent = ui10})
        end

        local mystery = if secret then label({Name = "Mystery", AutoLocalize = false, BackgroundTransparency = 1, Text = "?", TextSize = 120, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.35), Parent = ui7}) else nil
        local chip = nil

        if v202 and 0 < #skins2 then
            chip = ui.new(
                "TextButton",
                {Name = "Chip", AutoLocalize = false, AutoButtonColor = false, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 26), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Text = a25.Loc.T(string.format("%d SKINS  ›", #skins2)), FontFace = fonts.Heavy, TextSize = 13, TextColor3 = colors.Text, LayoutOrder = 2, ZIndex = 6, Selectable = true, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 10, 0, 10)), Parent = ui10}
            )
            chip.SelectionImageObject = ui2

            chip.Activated:Connect(
                function()
                    --[[
                      line: 510
                      upvalues:
                        a25 (copy, index: 1)
                        openPreview (ref,  index: 2)
                        a186 (copy, index: 3)
                    ]]
                    a25.Sounds.Play("Click")
                    openPreview(a186.id)
                end
            )
        end

        local nameLabel = label({Name = "CrateName", AutoLocalize = false, BackgroundTransparency = 1, TextSize = 38, ZIndex = 6, Text = string.gsub(look.name, "%s*CRATE$", ""), FontFace = fonts.Display, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui6})
        local sub = label({Name = "Sub", AutoLocalize = false, BackgroundTransparency = 1, RichText = true, Text = "", TextSize = 15, ZIndex = 6, TextColor3 = colors.TextDim, TextTruncate = Enum.TextTruncate.AtEnd, TextYAlignment = Enum.TextYAlignment.Top, Parent = ui6})
        local newUi6 = ui.new
        local v248 = {Name = "Bar", BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Size = udim2FromOffset(200, 6)}
        v248.Visible = 0 < #skins2
        v248.ZIndex = 6
        v248[1] = (ui.Corner(theme.Radius.Pill))
        v248.Parent = ui6
        local ui11 = newUi6("Frame", v248)
        local barFill = ui.new("Frame", {Name = "Fill", BackgroundColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3), BackgroundTransparency = 0, Size = UDim2.fromScale(0, 1), ZIndex = 7, (ui.Corner(theme.Radius.Pill)), Parent = ui11})
        local split = nil

        if v202 and 0 < #skins2 then
            split = ui.new("Frame", {Name = "Split", BackgroundTransparency = 1, Size = udim2FromOffset(600, 26), ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui6})
            fillSplit(split, a186.id, 13)
        end

        local ui12 = ui.new("Frame", {Name = "Foot", BackgroundTransparency = 1, ZIndex = 7, Parent = ui6})
        local v253 = ui.Button({Name = "Main", Text = "", TextSize = 22, Style = "Primary", Parent = ui12})
        local newUi7 = ui.new
        local v255 = {Name = "Row", BackgroundTransparency = 1, Visible = 0 < #skins2, [1] = (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui12}
        local ui13 = newUi7("Frame", v255)
        local v257 = {id = a186.id, kind = kind, state = a186.state, opensAt = a186.opensAt}
        v257.teaser = a186.teaser == true
        v257.look = look
        v257.skins = skins2
        v257.holder = ui5
        v257.body = ui6
        v257.art = ui7
        v257.rays = rays2
        v257.glow = glow2
        v257.nameLabel = nameLabel
        v257.sub = sub
        v257.tags = ui10
        v257.chip = chip
        v257.split = split
        v257.foot = ui12
        v257.crateBox = ui8
        v257.crateArt = nil
        v257.previewIcon = previewIcon
        v257.fan = fan
        v257.fanSet = false
        v257.previewIdx = 0
        v257.previewShown = nil
        v257.lastTurn = 0
        v257.main = v253
        v257.row2 = ui13
        v257.fx = Fx.Pool(ui9, 18, 4)
        v257.stopFx = nil
        v257.bar = ui11
        v257.barFill = barFill
        v257.creator = creator
        v257.spent = spent
        v257.secret = secret
        v257.mystery = mystery
        v257.avatar = nil
        v257.plate = nil

        if v202 and creator then
            v257.avatar = CreatorAvatar.new(
                ui7,
                {
                    zIndex = 2,
                    every = 5,
                    yaw = -25,
                    fill = 0.8,
                    top = 0.44,
                    userId = data.Crate(a186.id).creatorUserId,
                    weapon = data.Crate(a186.id).creatorWeapon,
                    moves = CreatorMoves,
                    ambient = Color3.fromRGB(96, 118, 134),
                    active = (function()
                        --[[
                          name: active
                          line: 553
                          upvalues:
                            win (copy, index: 1)
                            parent (copy, index: 2)
                        ]]
                        return win.IsOpen and parent.Visible and win.Holder.Visible
                    end)
                }
            )
        end

        if v202 and a186.plate then
            v257.plate = makePlate(a186.id, ui6)
        end

        if 0 < #skins2 then
            local previewBtn = ui.new("TextButton", {Name = "Preview", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = true, ZIndex = 5, Parent = ui6})
            previewBtn.SelectionImageObject = ui2

            previewBtn.Activated:Connect(
                function()
                    --[[
                      line: 566
                      upvalues:
                        a25 (copy, index: 1)
                        openPreview (ref,  index: 2)
                        a186 (copy, index: 3)
                    ]]
                    a25.Sounds.Play("Click")
                    openPreview(a186.id)
                end
            )

            v257.previewBtn = previewBtn
        end

        ui6.MouseEnter:Connect(
            function()
                --[[
                  line: 572
                  upvalues:
                    ui (copy, index: 1)
                    v213 (copy, index: 2)
                    theme (copy, index: 3)
                    v202 (copy, index: 4)
                    glow2 (copy, index: 5)
                    v193 (copy, index: 6)
                ]]
                if not ui.Touch then
                    local scale
                    local imageTransparency
                    local tween = ui.Tween
                    local popSmall = theme.Tween.PopSmall
                    local v263 = {}

                    if v202 then
                        scale = 1.006
                    else
                        scale = 1.02
                    end

                    v263.Scale = scale
                    tween(v213, popSmall, v263)
                    local tween2 = ui.Tween
                    local tweenInfo = TweenInfo.new(0.2)
                    local v266 = {}

                    if v193 then
                        imageTransparency = 0.6
                    else
                        imageTransparency = 0.25
                    end

                    v266.ImageTransparency = imageTransparency
                    tween2(glow2, tweenInfo, v266)
                end
            end
        )

        ui6.MouseLeave:Connect(
            function()
                --[[
                  line: 578
                  upvalues:
                    ui (copy, index: 1)
                    v213 (copy, index: 2)
                    theme (copy, index: 3)
                    glow2 (copy, index: 4)
                    v193 (copy, index: 5)
                ]]
                local imageTransparency
                ui.Tween(v213, theme.Tween.Fast, {Scale = 1})
                local tween = ui.Tween
                local tweenInfo = TweenInfo.new(0.2)
                local v270 = {}

                if v193 then
                    imageTransparency = 0.7
                else
                    imageTransparency = 0.45
                end

                v270.ImageTransparency = imageTransparency
                tween(glow2, tweenInfo, v270)
            end
        )

        v253.Instance.SelectionImageObject = ui2
        v253.Label.AutoLocalize = false

        if v199 and not v193 and 0 < #skins2 then
            v257.robuxMain = v253
            v253:SetStyle("Success")
            v253.Label.RichText = true
            v253.Activated:Connect(
                function()
                    --[[
                      line: 589
                      upvalues:
                        buyCrate (ref,  index: 1)
                        a186 (copy, index: 2)
                        v253 (copy, index: 3)
                    ]]
                    buyCrate(a186.id, false, v253.Instance)
                end
            )
        elseif not v193 and 0 < #skins2 and not spent then
            if not creator then
                v257.openPrice = SkinArt.Amount("tickets", {Size = 22, ZIndex = 2, Parent = v253.Content})
                v257.openPrice.Frame.LayoutOrder = 2
                v257.openPrice.Set(skins.CratePrice(a186.id))
            end

            v257.open = v253

            v253.Activated:Connect(
                function()
                    --[[
                      line: 600
                      upvalues:
                        creator (copy, index: 1)
                        openCrate (ref,  index: 2)
                        a186 (copy, index: 3)
                        v253 (copy, index: 4)
                        v257 (copy, index: 5)
                        skins (copy, index: 6)
                        a25 (copy, index: 7)
                        ui (copy, index: 8)
                    ]]
                    local v271

                    if creator then
                        openCrate(a186.id, v253.Instance)
                        return
                    end

                    if v257.allCollected then
                        return
                    end

                    if not (skins.Tickets() < skins.CratePrice(a186.id)) then
                        openCrate(a186.id, v253.Instance)
                        return
                    end

                    if a25.MenuManager.Has("Quests") then
                        a25.MenuManager.Open("Quests")
                        v271 = true
                    else
                        v271 = false
                    end

                    if v271 then
                        a25.Sounds.Play("Click")
                        return
                    end

                    a25.Sounds.Play("Error")
                    ui.Shake(v253.Instance, 6)
                end
            )
        else
            local text
            v257.lockBtn = v253
            v253:SetStyle("Dark")
            v253:SetEnabled(false)

            if spent then
                text = a25.Loc.T("NO FREE OPENS LEFT")
            elseif secret then
                text = "SOON..."
            elseif a186.teaser then
                text = if a186.opensAt then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(a186.opensAt - skins.Now())) else a25.Loc.T("COMING SOON")
            else
                text = if #skins2 == 0 then a25.Loc.T("SKINS REVEALED SOON") else a25.Loc.T("COMING SOON")
            end

            v253:SetText(text)
        end

        if 0 < #skins2 then
            local text
            local button = ui.Button
            local v275 = {Name = "Odds", TextSize = 16, Style = "Dark", Radius = 10, LayoutOrder = 1}

            if v193 then
                text = "PREVIEW"
            else
                text = "ODDS"
            end

            v275.Text = text
            v275.Size = udim2FromOffset(110, 46)
            v275.Parent = ui13
            v257.odds = button(v275)
            v257.odds.Instance.SelectionImageObject = ui2
            v257.odds.Activated:Connect(
                function()
                    --[[
                      line: 630
                      upvalues:
                        openContents (ref,  index: 1)
                        a186 (copy, index: 2)
                    ]]
                    openContents(a186.id)
                end
            )
        end

        if not v193 and 0 < #skins2 and (not creator or v199) then
            if not v199 then
                v257.buy1 = ui.Button({Name = "Robux1", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 2, Sound = false, Size = udim2FromOffset(130, 46), Parent = ui13})
            end

            v257.buy3 = ui.Button({Name = "Robux3", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 3, Sound = false, Size = udim2FromOffset(150, 46), Parent = ui13})

            for _, v277 in {v257.buy1, v257.buy3} do
                v277.Instance.SelectionImageObject = ui2
                v277.Label.AutoLocalize = false
                v277.Label.RichText = true
            end

            if v257.buy1 then
                v257.buy1.Activated:Connect(
                    function()
                        --[[
                          line: 647
                          upvalues:
                            buyCrate (ref,  index: 1)
                            a186 (copy, index: 2)
                            v257 (copy, index: 3)
                        ]]
                        buyCrate(a186.id, false, v257.buy1.Instance)
                    end
                )
            end

            v257.buy3.Activated:Connect(
                function()
                    --[[
                      line: 651
                      upvalues:
                        buyCrate (ref,  index: 1)
                        a186 (copy, index: 2)
                        v257 (copy, index: 3)
                    ]]
                    buyCrate(a186.id, true, v257.buy3.Instance)
                end
            )
        end

        return v257
    end

    local function paintSub(a279)
        --[[
          name: paintSub
          line: 659
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            a25 (copy, index: 3)
            formattedText (copy, index: 4)
        ]]
        local v280
        local v281
        local v282 = if a279.fan then nil else a279.previewShown
        local v283 = v282 and data.Get(v282)
        local count = 0

        for _, skin in a279.skins do
            if skins.Owns(skin) then
                count += 1
            end
        end

        if not (0 < #a279.skins) then
            v280 = a279.secret and "" or a25.Loc.T("SKINS REVEALED SOON")
        else
            v280 = a25.Loc.T(string.format("%d / %d OWNED", count, #a279.skins))
        end

        local barFill = a279.barFill
        local udim2FromScale = UDim2.fromScale

        if not (0 < #a279.skins) then
            v281 = 0
        else
            local v289 = count / #a279.skins
            local v290 = not (0 < count) and 0 or 0.04
            v281 = math.max(v289, v290)
        end

        barFill.Size = udim2FromScale(v281, 1)

        if v283 then
            local sub = a279.sub
            local stringFormat = string.format
            local color = data.Rarity(v283.rarity).color
            sub.Text = stringFormat("<font color=\"%s\">%s</font><font color=\"%s\">  ·  %s</font>", string.format("#%02X%02X%02X", math.floor((color.R * 255) + 0.5), math.floor((color.G * 255) + 0.5), (math.floor((color.B * 255) + 0.5))), string.upper(v283.name), formattedText, v280)

            return
        end

        a279.sub.Text = string.format("<font color=\"%s\">%s</font>", formattedText, v280)
    end

    local function showPreview(a295, skin, a297: boolean?)
        --[[
          name: showPreview
          line: 678
          upvalues:
            data (copy, index: 1)
            weaponIcon (copy, index: 2)
            paintSub (copy, index: 3)
            ui (copy, index: 4)
        ]]
        local v298 = data.Get(skin)
        if not v298 then
            return
        end

        a295.previewShown = skin
        local v299 = a295.state ~= "open"

        local function apply()
            --[[
              name: apply
              line: 685
              upvalues:
                weaponIcon (copy, index: 1)
                a295 (copy, index: 2)
                v298 (copy, index: 3)
                skin (copy, index: 4)
                v299 (copy, index: 5)
                data (copy, index: 6)
                paintSub (copy, index: 7)
            ]]
            weaponIcon.Set(a295.previewIcon, v298.weapon, {glow = false, outline = false, skin = skin})
            weaponIcon.SetDim(a295.previewIcon, v299)
            a295.glow.ImageColor3 = data.Rarity(v298.rarity).color:Lerp(Color3.new(1, 1, 1), 0.3)
            paintSub(a295)
        end

        task.spawn(
            function()
                --[[
                  line: 691
                  upvalues:
                    weaponIcon (copy, index: 1)
                    v298 (copy, index: 2)
                    skin (copy, index: 3)
                    a295 (copy, index: 4)
                    a297 (copy, index: 5)
                    apply (copy, index: 6)
                    ui (copy, index: 7)
                ]]
                weaponIcon.Preload(v298.weapon, skin, 4)

                if a295.previewShown ~= skin or not a295.holder.Parent then
                    return
                end

                if a297 then
                    apply()
                    ui.ResetFade(a295.previewIcon)

                    return
                end

                ui.FadeOut(a295.previewIcon, TweenInfo.new(0.15))
                task.wait(0.15)

                if a295.previewShown ~= skin or not a295.holder.Parent then
                    return
                end

                ui.Unfade(a295.previewIcon)
                apply()
                ui.ResetFade(a295.previewIcon)
                ui.FadeIn(a295.previewIcon, TweenInfo.new(0.15))
            end
        )
    end

    local function fillFan(a302)
        --[[
          name: fillFan
          line: 713
          upvalues:
            data (copy, index: 1)
            weaponIcon (copy, index: 2)
            paintSub (copy, index: 3)
        ]]
        local v303 = a302.state ~= "open"

        for skinKey, v305 in a302.fan do
            local skin = a302.skins[skinKey]

            if const v307 = data.Get(skin) then
                local glow = a302.avatar ~= nil
                local set = weaponIcon.Set
                local weapon = v307.weapon
                local v311 = {outline = false, skin = skin, glow = glow, glowColor = if glow then data.Rarity(v307.rarity).color else nil}
                v311.glowTransparency = glow and 0.55 or nil
                set(v305, weapon, v311)
                weaponIcon.SetDim(v305, v303)
            end
        end

        a302.fanSet = true
        paintSub(a302)
    end

    local function nextPreview(a313, a314: nil)
        --[[
          name: nextPreview
          line: 728
          upvalues:
            fillFan (copy, index: 1)
            showPreview (copy, index: 2)
        ]]
        if #a313.skins == 0 then
            return
        end

        if not a313.fan then
            a313.previewIdx = (a313.previewIdx % #a313.skins) + 1
            showPreview(a313, a313.skins[a313.previewIdx], a314)

            return
        end

        if a314 or not a313.fanSet then
            fillFan(a313)
        end
    end

    local function paintHeader(a316)
        --[[
          name: paintHeader
          line: 743
          upvalues:
            v49 (copy, index: 1)
            paintSubtitle (copy, index: 2)
            win (copy, index: 3)
            a25 (copy, index: 4)
        ]]
        v49.Refresh(a316)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v318 = a25.MenuManager.Has("Quests")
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
        setPlus("tickets", v318)
    end

    local function paintCard(a320)
        --[[
          name: paintCard
          line: 748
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
        local v321 = skins.Tickets()
        local v322 = skins.CratePrice(a320.id)
        local enabled = skins.CanBuyCrate(a320.id)

        if a320.buy3 then
            local v324 = if data.RobuxOnly(a320.id) then mockPriceSignature else mockPrice
            local v325 = skins.CrateProduct(a320.id, false)
            local v326 = skins.CrateProduct(a320.id, true)

            if a320.buy1 then
                a320.buy1.Instance.Visible = enabled
                a320.buy1:SetText(robuxText(v325, v324.single, ""))
                a320.buy1:SetEnabled(not economy.Pending(v325))
            end

            a320.buy3.Instance.Visible = enabled
            a320.buy3:SetText(robuxText(v326, v324.triple, "3 ×  "))
            a320.buy3:SetEnabled(not economy.Pending(v326))

            if a320.robuxMain then
                a320.robuxMain:SetText(robuxText(v325, v324.single, a25.Loc.T("OPEN") .. "  ·  "))
                local robuxMain = a320.robuxMain
                enabled = enabled and not economy.Pending(v325)
                robuxMain:SetEnabled(enabled)
                a320.robuxMain.Label.AutoLocalize = false
            end
        end

        local count = 0
        local skinCount = #a320.skins

        for _, skin in a320.skins do
            if skins.Owns(skin) then
                count += 1
            end
        end

        local allCollected = 0 < skinCount and skinCount <= count
        a320.allCollected = allCollected

        if a320.open and a320.creator then
            a320.open:SetStyle("Success")
            a320.open:SetText(string.format("%s  ·  %d %s", a25.Loc.T("OPEN"), skins.FreeOpens(a320.id), a25.Loc.T("FREE")))
            a320.open.Label.AutoLocalize = false
        elseif a320.open then
            local text
            local v334 = v321 < v322
            local open = a320.open
            local style = allCollected and "Dark" or "Primary"
            open:SetStyle(style)
            a320.open:SetEnabled(not allCollected)
            local open2 = a320.open

            if allCollected then
                text = a25.Loc.T("ALL COLLECTED")
            else
                text = if v334 then string.format("%s  ·  %d / %d  ›", a25.Loc.T("GET TICKETS"), v321, v322) else a25.Loc.T("OPEN")
            end

            open2:SetText(text)
            a320.open.Label.AutoLocalize = false

            if a320.openPrice then
                a320.openPrice.Frame.Visible = not v334 and not allCollected
            end
        end

        if a320.lockBtn and not a320.spent and (0 < #a320.skins or a320.teaser) then
            local lockBtn = a320.lockBtn
            local text = if a320.opensAt then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(a320.opensAt - skins.Now())) else a25.Loc.T("COMING SOON")
            lockBtn:SetText(text)
        end

        paintSub(a320)
    end

    local v340 = nil

    local function paintAll(a342)
        --[[
          name: paintAll
          line: 799
          upvalues:
            v49 (copy, index: 1)
            paintSubtitle (copy, index: 2)
            win (copy, index: 3)
            a25 (copy, index: 4)
            v144 (copy, index: 5)
            paintCard (copy, index: 6)
            v340 (ref,  index: 7)
        ]]
        v49.Refresh(a342)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v344 = a25.MenuManager.Has("Quests")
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
        setPlus("tickets", v344)

        for _, v346 in v144 do
            paintCard(v346)
        end

        if v340 then
            v340.Paint()
        end
    end

    local v347 = {{0.3, 0.36, 1.15, -38, 3}, {0.76, 0.36, 1.05, -52, 3}, {0.42, 0.78, 0.8, -60, 2}, {0.84, 0.8, 0.8, -30, 2}, {0.02, 0.3, 0.66, -22, 1}, {0.54, 0.16, 0.56, -68, 1}, {0.9, 0.16, 0.55, -35, 1}, {0.62, 0.58, 0.55, -12, 1}}

    local function placeCrate(a349, size: number)
        --[[
          name: placeCrate
          line: 822
          upvalues:
            udim2FromOffset (copy, index: 1)
            SkinArt (copy, index: 2)
            data (copy, index: 3)
        ]]
        a349.crateBox.Size = udim2FromOffset(size, size)

        if a349.secret then
            return
        end

        if a349.crateArt then
            a349.crateArt.Frame:Destroy()
        end

        local crate = SkinArt.Crate
        local v352 = {ZIndex = 4, Crate = data.Crate(a349.id), Accent = a349.look.accent, Mystery = a349.state ~= "open", Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = a349.crateBox}
        a349.crateArt = crate(v352)
    end

    local function layoutFoot(a354, a355, a356, a357, a358, a359, compact, a361: boolean)
        --[[
          name: layoutFoot
          line: 834
          upvalues:
            udim2FromOffset (copy, index: 1)
        ]]
        local visible = a354.buy3 ~= nil and a354.buy3.Instance.Visible
        local visible2 = a354.row2.Visible
        a354.foot.Position = udim2FromOffset(a355, a356)
        local foot = a354.foot
        local v365 = if visible2 then a359 + 8 else 0
        foot.Size = udim2FromOffset(a357, a358 + v365)
        a354.main.Instance.Position = udim2FromOffset(0, 0)
        a354.main.Instance.Size = udim2FromOffset(a357, a358)
        local textSize = compact and 17 or 58 <= a358 and 22 or 19
        a354.main.Label.TextSize = textSize

        if a354.openPrice then
            a354.openPrice.Label.TextSize = textSize
        end

        a354.row2.Position = udim2FromOffset(0, a358 + 8)
        a354.row2.Size = udim2FromOffset(a357, a359)

        if a354.odds then
            local v367
            local visible3 = a361 or not visible
            a354.odds.Instance.Visible = visible3

            if visible then
                v367 = compact and 76 or 110
            else
                v367 = a357
            end

            a354.odds.Instance.Size = udim2FromOffset(v367, a359)
            a354.odds.Label.TextSize = compact and 14 or 16

            if visible then
                local v369 = not visible3 and 0 or v367 + 8
                local v370 = a357 - v369
                local v371 = a354.buy1 and 8 or 0
                local v372 = v370 - v371
                local v373 = not a354.buy1 and 0 or math.floor(v372 * 0.45)

                if a354.buy1 then
                    a354.buy1.Instance.Size = udim2FromOffset(v373, a359)
                    a354.buy1.Label.TextSize = compact and 15 or 17
                end

                a354.buy3.Instance.Size = udim2FromOffset(v372 - v373, a359)
                a354.buy3.Label.TextSize = compact and 15 or 17
            end
        end
    end

    local function layoutBanner(a375, a376, a377, compact)
        --[[
          name: layoutBanner
          line: 867
          upvalues:
            udim2FromOffset (copy, index: 1)
            layoutPlate (copy, index: 2)
            v347 (copy, index: 3)
            placeCrate (copy, index: 4)
            layoutFoot (copy, index: 5)
        ]]
        local v379
        local v380
        local v381
        local v382
        local v383
        local v384
        local v385
        local v386
        a375.holder.Size = udim2FromOffset(a376, a377)
        a375.art.Position = udim2FromOffset(0, 0)
        a375.art.Size = UDim2.fromScale(1, 1)
        local v387 = compact and 16 or 30
        local v388 = math.floor((math.min(a376 * 0.5, 600))) - v387

        if a375.avatar then
            v379 = 0.52
        else
            v379 = 0.69
        end

        local flooredValue = math.floor(a376 * v379)
        local flooredValue2 = math.floor(a377 * 0.43)

        if compact then
            v380 = 0.66
        else
            v380 = 0.74
        end

        local v391 = a377 * v380
        local v392 = a375.avatar and 0.21 or 0.25
        local flooredValue3 = math.floor((math.min(v391, a376 * v392)))

        if a375.avatar then
            a375.avatar.Frame.AnchorPoint = Vector2.new(0.5, 1)
            a375.avatar.Frame.Size = udim2FromOffset(math.floor(a377 * 2.3), (math.floor(a377 * 1.18)))
            a375.avatar.Frame.Position = udim2FromOffset(flooredValue, a377)
        end

        if a375.plate then
            layoutPlate(a375.plate, a376, a377, compact)
        end

        a375.rays.Size = udim2FromOffset(a377 * 2, a377 * 2)
        a375.rays.Position = udim2FromOffset(flooredValue, flooredValue2)
        local glow = a375.glow
        local v395 = a375.avatar and 1.9 or 1.4
        local flooredValue4 = math.floor(a377 * v395)

        if a375.avatar then
            v381 = 1.6
        else
            v381 = 1.15
        end

        glow.Size = udim2FromOffset(flooredValue4, (math.floor(a377 * v381)))
        a375.glow.Position = udim2FromOffset(flooredValue, flooredValue2)

        if a375.fan and a375.avatar then
            local v397 = a376 * 0.7
            local v398 = a376 * 0.28
            local v399 = math.min(a377 * 0.56, v398 * 0.52)

            for v400, v401 in a375.fan do
                local v402 = v347[v400]
                v401.Visible = v402 ~= nil

                if v402 then
                    v401.ZIndex = v402[5]
                    local flooredValue5 = math.floor(v399 * v402[3])
                    v401.Size = udim2FromOffset(flooredValue5, flooredValue5)
                    v401.Position = udim2FromOffset(math.floor(v397 + (v398 * v402[1])), (math.floor(a377 * v402[2])))
                    v401.Rotation = v402[4]
                end
            end
        elseif a375.fan then
            for v404, v405 in a375.fan do
                local flooredValue6
                local v407 = v404 ~= 2 and (v404 ~= 3 and 0 or 1) or -1
                local flooredValue7 = if v407 == 0 then flooredValue3 else math.floor(flooredValue3 * 0.86)
                v405.Size = udim2FromOffset(flooredValue7, flooredValue7)
                local v409 = flooredValue + v407 * math.floor(flooredValue3 * 0.6)

                if v407 == 0 then
                    flooredValue6 = 0
                else
                    flooredValue6 = math.floor(flooredValue3 * 0.12)
                end

                v405.Position = udim2FromOffset(v409, flooredValue2 + flooredValue6)
                v405.Rotation = (v407 * 32) + -45
            end
        end

        a375.crateBox.AnchorPoint = Vector2.new(0.5, 1)
        local crateBox = a375.crateBox

        if a375.avatar then
            v382 = flooredValue + math.floor(a377 * 0.5)
        else
            v382 = flooredValue
        end

        crateBox.Position = udim2FromOffset(v382, a377 - math.floor(a377 * 0.02))

        if a375.avatar then
            v383 = 0.4
        else
            v383 = 0.44
        end

        placeCrate(a375, (math.floor((math.clamp(a377 * v383, 90, 220)))))
        a375.tags.Position = udim2FromOffset(v387, v387)

        if compact then
            v384 = 6
        else
            v384 = 12
        end

        local v411 = v387 + (v384 + 26)
        local textSize = compact and 34 or math.floor((math.clamp(a377 * 0.2, 48, 78)))
        a375.nameLabel.Position = udim2FromOffset(v387 - 2, v411)
        a375.nameLabel.TextSize = textSize
        a375.nameLabel.Size = udim2FromOffset(v388 + v387, textSize + 2)
        local v413 = compact and 2 or 6
        v411 += textSize + v413
        a375.sub.Position = udim2FromOffset(v387, v411)
        a375.sub.TextSize = compact and 14 or 17
        a375.sub.Size = udim2FromOffset(v388, 22)
        v411 += 26
        a375.bar.Position = udim2FromOffset(v387, v411)
        local bar = a375.bar
        local v415 = math.min(v388, 300)

        if compact then
            v385 = 5
        else
            v385 = 7
        end

        bar.Size = udim2FromOffset(v415, v385)
        local v416 = compact and 5 or 7
        local v417 = compact and 8 or 16
        v411 += v416 + v417
        local v418 = compact and 48 or 62
        local v419 = compact and 42 or 48
        local v420 = math.min(v388, 480)

        if a375.row2.Visible then
            v386 = v419 + 8
        else
            v386 = 0
        end

        local v421 = v418 + v386

        if a375.split then
            a375.split.Position = udim2FromOffset(v387, v411)
            a375.split.Size = udim2FromOffset(v388, 26)
            a375.split.Visible = ((v411 + 26) + 10) <= ((a377 - v387) - v421)
        end

        layoutFoot(a375, v387, (a377 - v387) - v421, v420, v418, v419, compact, true)

        if a375.previewBtn then
            local flooredValue8 = math.floor(a376 * 0.5)
            a375.previewBtn.Position = udim2FromOffset(flooredValue8, 0)
            a375.previewBtn.Size = udim2FromOffset(a376 - flooredValue8, a377)
        end
    end

    local function layoutTile(a424, a425, a426, compact)
        --[[
          name: layoutTile
          line: 954
          upvalues:
            udim2FromOffset (copy, index: 1)
            placeCrate (copy, index: 2)
            layoutFoot (copy, index: 3)
        ]]
        a424.holder.Size = udim2FromOffset(a425, a426)
        local v428 = compact and 8 or 10
        local v429 = compact and 0.4 or 0.44
        local flooredValue = math.floor(a425 * v429)
        local v431 = a426 - v428 * 2
        a424.art.Position = udim2FromOffset(v428, v428)
        a424.art.Size = udim2FromOffset(flooredValue, v431)
        a424.rays.Size = udim2FromOffset(v431 * 2, v431 * 2)
        a424.rays.Position = UDim2.fromScale(0.5, 0.5)
        a424.glow.Size = UDim2.fromScale(1.2, 0.95)
        a424.glow.Position = UDim2.fromScale(0.5, 0.48)
        local flooredValue2 = math.floor((math.min(flooredValue * 0.98, v431 * 0.94)))
        a424.previewIcon.Size = udim2FromOffset(flooredValue2, flooredValue2)
        a424.previewIcon.Position = udim2FromOffset(math.floor((math.min(flooredValue * 0.56, (flooredValue - 2) - (flooredValue2 / 2)))), (math.floor(v431 * 0.44)))

        if #a424.skins ~= 0 then
            a424.crateBox.AnchorPoint = Vector2.new(0, 1)
            a424.crateBox.Position = UDim2.new(0, 2, 1, -2)
            placeCrate(a424, (math.floor((math.clamp(flooredValue * 0.6, 60, 140)))))
        else
            a424.crateBox.AnchorPoint = Vector2.new(0.5, 0.5)
            a424.crateBox.Position = UDim2.fromScale(0.5, 0.54)
            placeCrate(a424, (math.floor(math.min(flooredValue, v431) * 0.72)))
        end

        if a424.mystery then
            a424.mystery.TextSize = math.floor(math.min(flooredValue, v431) * 0.62)
        end

        a424.tags.Position = udim2FromOffset(8, 8)
        local v433 = v428 + flooredValue
        local v434 = compact and 12 or 18
        local v435 = v433 + v434
        local v436 = a425 - v435
        local v437 = compact and 10 or 16
        local v438 = v436 - v437
        local v439 = compact and 10 or 18
        local textSize = compact and 22 or 30
        a424.nameLabel.Position = udim2FromOffset(v435, v439)
        a424.nameLabel.TextSize = textSize
        a424.nameLabel.Size = udim2FromOffset(v438, textSize + 2)
        a424.sub.Position = udim2FromOffset(v435, (v439 + textSize) + 4)
        a424.sub.TextSize = compact and 12 or 14
        a424.sub.TextWrapped = not compact
        local sub = a424.sub
        local v442 = compact and 16 or 36
        sub.Size = udim2FromOffset(v438, v442)
        local bar = a424.bar
        local v444 = v439 + textSize + 4
        local v445 = compact and 20 or 42
        bar.Position = udim2FromOffset(v435, v444 + v445)
        local bar2 = a424.bar
        local v447 = compact and 5 or 6
        bar2.Size = udim2FromOffset(v438, v447)
        local v448 = compact and 40 or 50
        local v449 = compact and 36 or 42
        local v450 = not a424.row2.Visible and 0 or v449 + 8
        local v451 = v448 + v450
        local v452 = compact and 10 or 14
        layoutFoot(a424, v435, (a426 - v452) - v451, v438, v448, v449, compact, false)

        if a424.previewBtn then
            a424.previewBtn.Position = udim2FromOffset(v428, v428)
            a424.previewBtn.Size = udim2FromOffset(flooredValue, v431)
        end
    end

    local function layoutWindow()
        --[[
          name: layoutWindow
          line: 1006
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
        local v454
        local v455, flooredValue
        local v457
        local v458
        local v459
        local compact2 = ui.Compact
        compact = compact2
        local v461, v462 = Cards.LargeWindow(win, 1280, 720)
        win.Subtitle.TextSize = compact2 and 14 or 17
        v49.Place(win)
        local v463 = v461 - 44
        local v464 = v462 - 80 - 32

        for _, v466 in v144 do
            if v466.buy1 then
                v466.buy1.Instance.Visible = skins.CanBuyCrate(v466.id)
            end

            if v466.buy3 then
                v466.buy3.Instance.Visible = skins.CanBuyCrate(v466.id)
            end
        end

        local v467 = {}

        for index = 2, #v144 do
            table.insert(v467, v144[index])
        end

        local length = #v467
        local v470 = compact2 and 10 or 16

        if not (0 < length) then
            v454 = v464
        else
            local v471 = compact2 and 0.53 or 0.62
            v454 = math.floor(v464 * v471)
        end

        ui4.Size = udim2FromOffset(v463, v454)

        if v144[1] then
            layoutBanner(v144[1], v463, v454, compact2)
        end

        local v472 = v454 + v470
        local v473 = v464 - v472
        ui3.Visible = 0 < length
        ui3.Position = udim2FromOffset(-12, v472 - 12)
        ui3.Size = UDim2.new(1, 24, 0, v473 + 24)
        local v474 = compact2 and 280 or 360
        local v475 = compact2 and 9999 or 560
        local v476 = v99.forceFit or math.max(1, (math.floor((v463 + v470) / (v474 + v470))))

        if length <= v476 then
            v455 = math.min(v475, (math.floor((v463 - (v470 * (length - 1))) / math.max(1, length))))
            flooredValue = math.floor((v463 - (length * v455 + ((length - 1) * v470))) / 2)
        else
            v455 = math.floor((v463 - (v470 * v476)) / (v476 + 0.32))
            flooredValue = 0
        end

        local v477 = length * v455 + math.max(0, length - 1) * v470
        v99.step = v455 + v470
        v99.fit = v476
        v99.maxX = math.max(0, v477 - v463)
        ui3.CanvasSize = udim2FromOffset(v477 + 24, 0)

        for v478, v479 in v467 do
            v479.holder.Position = udim2FromOffset(12 + flooredValue + ((v478 - 1) * (v455 + v470)), 12)
            layoutTile(v479, v455, v473, compact2)
        end

        local v480 = compact2 and 44 or 54

        for _, v482 in {v104, v105} do
            v482.Size = udim2FromOffset(v480, v480)

            if const scaler = v482:FindFirstChild("Scaler") then
                scaler.TextSize = compact2 and 32 or 38
            end
        end

        local v484 = compact2 and 16 or 20
        v104.Position = udim2FromOffset(v484, v472 + math.floor(v473 / 2))

        if compact2 then
            v457 = 16
        else
            v457 = 20
        end

        v105.Position = udim2FromOffset(v463 - v457, v472 + math.floor(v473 / 2))
        v113.Position = udim2FromOffset(-14, v472 - 12)
        v113.Size = UDim2.new(0, 76, 0, v473 + 24)
        v114.Position = UDim2.new(1, -64, 0, v472 - 12)
        v114.Size = UDim2.new(0, 78, 0, v473 + 24)
        local x = ui3.CanvasPosition.X
        local offset = ui3.CanvasSize.X.Offset

        if not (0 < offset) then
            v458 = 1
        else
            v458 = math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
        end

        local clampedValue = math.clamp(x / v458, 0, v99.maxX)
        local offset2 = ui3.CanvasSize.X.Offset

        if not (0 < offset2) then
            v459 = 1
        else
            v459 = math.max(0.01, ui3.AbsoluteCanvasSize.X / offset2)
        end

        local x3 = clampedValue * v459
        ui3.CanvasPosition = Vector2.new(x3, 0)
        local x2 = ui3.CanvasPosition.X
        local offset3 = ui3.CanvasSize.X.Offset
        local v492 = not (0 < offset3) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset3)
        local v493 = x2 / v492
        v104.Visible = (0 < v99.maxX) and (4 < v493)
        v105.Visible = (0 < v99.maxX) and (v493 < v99.maxX - 4)
        v113.Visible = v104.Visible
        v114.Visible = v105.Visible
    end

    local function buildCards(a495: boolean?)
        --[[
          name: buildCards
          line: 1083
          upvalues:
            skins (copy, index: 1)
            ordered (copy, index: 2)
            text2 (ref,  index: 3)
            v144 (copy, index: 4)
            weaponIcon (copy, index: 5)
            makeCard (copy, index: 6)
        ]]
        local v496 = skins.ShopCrates()
        local parts = {}

        for _, v499 in v496 do
            local id = v499.id
            local state = v499.state
            local v502 = v499.secret and 0 or #ordered(v499.id)
            local text = tostring(v502)
            local v504 = v499.creator
                and (v499.free and "=f" or skins.CanBuyCrate(v499.id) and "=r" or "=c")
                or ""
            local v505 = v499.plate and "=p" or ""
            table.insert(parts, id .. "=" .. state .. "=" .. text .. v504 .. v505)
        end

        local text = table.concat(parts, ",")

        if text == text2 and not a495 and 0 < #v144 then
            return false
        end

        text2 = text

        for _, v508 in v144 do
            if v508.stopFx then
                v508.stopFx()
            end

            v508.fx:Clear()
            weaponIcon.Set(v508.previewIcon, nil)
            local v509 = v508.fan or {}

            for _, v511 in v509 do
                weaponIcon.Set(v511, nil)
            end

            if v508.avatar then
                v508.avatar:Destroy()
            end

            v508.holder:Destroy()
        end

        table.clear(v144)

        for layoutOrder, v513 in v496 do
            local kind = layoutOrder ~= 1 and "tile" or "banner"
            table.insert(v144, (makeCard(v513, layoutOrder, kind)))
        end

        return true
    end

    local ancestor = ui.new("TextButton", {Name = "Contents", BackgroundTransparency = 0.35, Visible = false, Selectable = false, ZIndex = 20, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = win.Body})
    ui.Corner(UDim.new(0, 16)).Parent = ancestor
    local parent2 = ui.Panel({Name = "Card", BackgroundTransparency = 0, StrokeTransparency = 0.5, ZIndex = 21, Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 600), Radius = UDim.new(0, 16), Parent = ancestor})
    local uiStroke = parent2:FindFirstChildOfClass("UIStroke")
    local v518 = ""
    local v519 = label({Name = "Title", AutoLocalize = false, Text = "", TextSize = 28, ZIndex = 22, Position = udim2FromOffset(24, 16), Size = UDim2.new(1, -100, 0, 32), FontFace = fonts.Display, Parent = parent2})
    local v520 = label({Name = "Sub", Text = "Every skin inside and its exact chance, each time you open one.", TextSize = 14, ZIndex = 22, Position = udim2FromOffset(24, 50), Size = UDim2.new(1, -100, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = parent2})
    local v521 = ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", ZIndex = 23, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = udim2FromOffset(44, 44), Color = colors.Raised, HoverColor = colors.Danger, Parent = parent2})
    v521.SelectionImageObject = ui2
    local parent3 = ui.new("ScrollingFrame", {Name = "Skins", ScrollBarThickness = 4, ZIndex = 22, Position = udim2FromOffset(18, 80), Size = UDim2.new(1, -36, 1, -230), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarImageColor3 = colors.TextMuted, VerticalScrollBarInset = Enum.ScrollBarInset.Always, Parent = parent2})
    local ui5 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(160, 190), CellPadding = udim2FromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent3})
    ui.Padding(4, 4, 4, 4).Parent = parent3
    local ui6 = ui.new("Frame", {Name = "Split", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 24, 1, -114), Size = UDim2.new(1, -48, 0, 26), ZIndex = 22, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
    local v525 = label({Name = "Note", Text = "Each open rolls a rarity first, then one of its skins evenly. Tickets and Robux have the same odds. A duplicate gives tickets back.", TextSize = 13, TextWrapped = true, ZIndex = 22, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 24, 1, -76), Size = UDim2.new(1, -48, 0, 32), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent2})
    local v526, v527 = (function(options)
        --[[
          name: ticketButton
          line: 350
          upvalues:
            ui (copy, index: 1)
            SkinArt (copy, index: 2)
            ui2 (copy, index: 3)
        ]]
        local v529 = ui.Button(options)
        local v530 = SkinArt.Amount("tickets", {Size = options.TextSize or 20, ZIndex = (options.ZIndex or 1) + 1, Parent = v529.Content})
        v530.Frame.LayoutOrder = 2
        v529.Instance.SelectionImageObject = ui2

        return v529, v530
    end)({Name = "Open", Text = "OPEN", TextSize = 20, Style = "Primary", ZIndex = 23, Sound = false, Size = udim2FromOffset(260, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Parent = parent2})
    local v531 = ui.Button({Name = "Soon", Text = "", TextSize = 18, Style = "Dark", Enabled = false, ZIndex = 23, Size = udim2FromOffset(320, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Icon = ui.Glyph("lock-closed", 18, colors.TextMuted), Parent = parent2})
    v531.Label.AutoLocalize = false
    local v532 = {}

    local function buildContents(a534)
        --[[
          name: buildContents
          line: 1169
          upvalues:
            v532 (copy, index: 1)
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
        for _, v536 in v532 do
            weaponIcon.Set(v536, nil)
        end

        table.clear(v532)

        for _, child in parent3:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local v539 = data.Odds(a534)

        for layoutOrder, v541 in ordered(a534) do
            local v542 = data.Get(v541)
            local v543 = data.Rarity(v542.rarity)
            local parent = ui.new("Frame", {Name = v541, LayoutOrder = layoutOrder, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 22, (ui.Corner(12)), Parent = parent3})
            ui.Gradient(v543.color:Lerp(colors.Panel, 0.6), colors.PanelLo, 90).Parent = parent
            ui.Stroke(v543.color, 1.5, 0.45).Parent = parent
            ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromScale(1, 0.7), ImageColor3 = v543.color, Parent = parent})
            local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 23, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, -12, 0.56, 0), Parent = parent})
            weaponIcon.Set(ui2, v542.weapon, {glow = false, outline = false, skin = v541, spin = 3 <= v543.rank})
            table.insert(v532, ui2)
            label({Name = "SkinName", AutoLocalize = false, TextSize = 17, ZIndex = 23, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -48), Size = UDim2.new(1, -20, 0, 20), Text = string.upper(v542.name), FontFace = fonts.Display, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
            label({Name = "Weapon", TextSize = 11, ZIndex = 23, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -32), Size = UDim2.new(1, -20, 0, 14), Text = string.upper(weaponInfo.Name(v542.weapon)), TextColor3 = colors.TextMuted, Parent = parent})
            local parent2 = ui.new("Frame", {Name = "Strip", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = v543.color, ZIndex = 23, (ui.Corner(12)), Parent = parent})
            ui.new("Frame", {Name = "Cap", BorderSizePixel = 0, ZIndex = 23, Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = v543.color, Parent = parent2})
            label({Name = "Rarity", TextSize = 11, ZIndex = 24, Position = udim2FromOffset(10, 0), Size = UDim2.new(0.6, -10, 1, 0), Text = v543.name, TextColor3 = SkinArt.TextOn(v543.color), Parent = parent2})
            local v547 = {Name = "Chance", AutoLocalize = false, TextSize = 14, ZIndex = 24, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0.4, 0, 1, 0)}
            local v548 = (v539[v541] or 0) * 100
            v547.Text = string.format("%." .. 2 .. "f%%", v548)
            v547.FontFace = fonts.Display
            v547.TextColor3 = SkinArt.TextOn(v543.color)
            v547.TextXAlignment = Enum.TextXAlignment.Right
            v547.Parent = parent2
            label(v547)

            if skins.Owns(v541) then
                local parent4 = ui.new("Frame", {Name = "Owned", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(24, 24), BackgroundColor3 = colors.Success, ZIndex = 24, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = parent})
                ui.Icon("check", 14, colors.TextDark, {ZIndex = 25, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent4})
            end
        end

        fillSplit(ui6, a534, 12)

        for _, descendant in ui6:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 22
            end
        end
    end

    local function layoutContents()
        --[[
          name: layoutContents
          line: 1208
          upvalues:
            win (copy, index: 1)
            compact (ref,  index: 2)
            parent2 (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            ui5 (copy, index: 5)
            v520 (copy, index: 6)
            parent3 (copy, index: 7)
            ui6 (copy, index: 8)
            v525 (copy, index: 9)
        ]]
        local v553
        local v554
        local offset = win.Holder.Size.X.Offset
        local offset2 = win.Holder.Size.Y.Offset
        local v557 = offset - 40
        local v558 = compact and 1100 or 960
        local v559 = math.min(v557, v558)
        parent2.Size = udim2FromOffset(v559, (math.min(offset2 - 30, 640)))
        local v560 = v559 - 36 - 8

        if compact then
            v553 = 150
        else
            v553 = 170
        end

        local clampedValue = math.clamp(math.floor(v560 / v553), 3, 6)
        local flooredValue = math.floor((((v559 - 36) - 8) - 14 - ((clampedValue - 1) * 10)) / clampedValue)
        ui5.CellSize = udim2FromOffset(flooredValue, (math.floor(flooredValue * 1.18)))
        v520.Visible = not compact

        if compact then
            v554 = 56
        else
            v554 = 80
        end

        parent3.Position = udim2FromOffset(18, v554)
        local newUDim2 = UDim2.new
        local v564 = compact and 56 or 80
        local v565 = -v564
        local v566 = compact and 110 or 150
        parent3.Size = newUDim2(1, -36, 1, v565 - v566)
        newUDim2 = UDim2.new
        local v567 = compact and -76 or -114
        ui6.Position = newUDim2(0, 24, 1, v567)
        v525.Visible = not compact
    end

    openContents = function(a568)
        --[[
          name: openContents
          line: 1222
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            v518 (ref,  index: 3)
            v519 (copy, index: 4)
            uiStroke (copy, index: 5)
            v526 (copy, index: 6)
            v531 (copy, index: 7)
            v525 (copy, index: 8)
            v527 (copy, index: 9)
            a25 (copy, index: 10)
            fmtLeft2 (copy, index: 11)
            layoutContents (copy, index: 12)
            buildContents (copy, index: 13)
            ancestor (copy, index: 14)
            ui (copy, index: 15)
            theme (copy, index: 16)
            parent2 (copy, index: 17)
            guiService (copy, index: 18)
            v521 (copy, index: 19)
        ]]
        local v569 = data.Crate(a568)

        if not v569 or #v569.skins == 0 or skins.CrateState(a568) == "off" then
            return
        end

        v518 = a568
        local v570 = skins.CrateLook(a568)
        local v571, v572 = skins.CrateState(a568)
        v519.Text = v570.name
        uiStroke.Color = v570.accent
        local visible = v571 ~= "open"
        local v574 = data.RobuxOnly(a568)
        v526.Instance.Visible = not visible and not v574
        v531.Instance.Visible = visible
        local text2 = 0 < skins.FreeOpens(a568) and "Each open rolls a rarity first, then one of its skins evenly."
            or v574
                and "Robux only. Each open rolls a rarity first, then one of its skins evenly. A duplicate gives tickets back."
            or "Each open rolls a rarity first, then one of its skins evenly. Tickets and Robux have the same odds. A duplicate gives tickets back."
        v525.Text = text2
        v527.Set(skins.CratePrice(a568))
        local v576 = skins.Tickets()
        local style = not (skins.CratePrice(a568) <= v576) and "Dark" or "Primary"
        v526:SetStyle(style)
        local text = if v572 then a25.Loc.T("OPENS IN") .. " " .. a25.Loc.T(fmtLeft2(v572 - skins.Now())) else a25.Loc.T("COMING SOON")
        v531:SetText(text)
        layoutContents()
        buildContents(a568)
        ancestor.Visible = true
        ancestor.BackgroundTransparency = 1
        ui.Tween(ancestor, theme.Tween.Smooth, {BackgroundTransparency = 0.35})
        ui.SlideIn(parent2, Vector2.new(0, 24), theme.Tween.Pop, UDim2.fromScale(0.5, 0.5))
        a25.Sounds.Play("Open")

        if ui.Gamepad then
            guiService.SelectedObject = if not visible and not v574 then v526.Instance else v521
        end
    end

    local function closeContents()
        --[[
          name: closeContents
          line: 1254
          upvalues:
            ancestor (copy, index: 1)
            v532 (copy, index: 2)
            weaponIcon (copy, index: 3)
            guiService (copy, index: 4)
            v144 (copy, index: 5)
            v518 (ref,  index: 6)
        ]]
        if not ancestor.Visible then
            return
        end

        ancestor.Visible = false

        for _, v581 in v532 do
            weaponIcon.Set(v581, nil)
        end

        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(ancestor) then
            guiService.SelectedObject = nil

            for _, v584 in v144 do
                if v584.id == v518 and v584.odds then
                    guiService.SelectedObject = v584.odds.Instance
                end
            end
        end
    end

    v521.Activated:Connect(closeContents)
    ancestor.Activated:Connect(closeContents)
    v526.Activated:Connect(
        function()
            --[[
              line: 1274
              upvalues:
                openCrate (ref,  index: 1)
                v518 (ref,  index: 2)
                v526 (copy, index: 3)
            ]]
            openCrate(v518, v526.Instance)
        end
    )
    local v585 = nil

    v340 = CratePreview.Mount(
        a25,
        {
            win = win,
            parent = content,
            selectionLook = ui2,
            openCrate = (function(a586, a587)
                --[[
                  name: openCrate
                  line: 1284
                  upvalues:
                    openCrate (ref, index: 1)
                ]]
                openCrate(a586, a587)
            end),
            buyCrate = (function(a588, a589, a590)
                --[[
                  name: buyCrate
                  line: 1287
                  upvalues:
                    buyCrate (ref, index: 1)
                ]]
                buyCrate(a588, a589, a590)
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
            mockPrice = mockPrice,
            mockPriceSignature = mockPriceSignature,
            fmtLeft = (function(a591: number)
                --[[
                  name: fmtLeft
                  line: 86
                  upvalues:
                    a25 (copy, index: 1)
                    fmtLeft2 (copy, index: 2)
                ]]
                return a25.Loc.T(fmtLeft2(a591))
            end),
            onBack = (function()
                --[[
                  name: onBack
                  line: 1295
                  upvalues:
                    v585 (ref, index: 1)
                ]]
                v585()
            end)
        }
    )

    openPreview = function(a592, a593)
        --[[
          name: openPreview
          line: 1299
          upvalues:
            skins (copy, index: 1)
            ancestor (copy, index: 2)
            closeContents (copy, index: 3)
            v340 (ref,  index: 4)
            parent (copy, index: 5)
        ]]
        if skins.CrateState(a592) == "off" then
            return false
        end

        if ancestor.Visible then
            closeContents()
        end

        if not v340.Show(a592, a593) then
            return false
        end

        parent.Visible = false

        return true
    end

    v585 = function()
        --[[
          line: 1312
          upvalues:
            v340 (ref,  index: 1)
            parent (copy, index: 2)
            v144 (copy, index: 3)
            ui (copy, index: 4)
            guiService (copy, index: 5)
        ]]
        if not v340.Shown() then
            return
        end

        local v594 = v340.CrateId()
        v340.Hide()
        parent.Visible = true

        for v595, v596 in v144 do
            ui.Enter(v596.holder, Vector2.new(-18, 0), ((v595 - 1) * 0.04) + 0.02)
            v596.lastTurn = os.clock() + ((v595 - 1) * 0.8)
        end

        if ui.Gamepad then
            for _, v598 in v144 do
                if v598.id == v594 and v598.previewBtn then
                    guiService.SelectedObject = v598.previewBtn
                end
            end
        end
    end

    local v599 = false
    local stepped = false

    local function stepAside(a602)
        --[[
          name: stepAside
          line: 1335
          upvalues:
            stepped (ref,  index: 1)
            win (copy, index: 2)
        ]]
        stepped = a602
        win.Holder.Visible = not a602
    end

    local function setOpenEnabled(a604: boolean)
        --[[
          name: setOpenEnabled
          line: 1339
          upvalues:
            v144 (copy, index: 1)
            v526 (copy, index: 2)
            v340 (ref,  index: 3)
        ]]
        for _, v606 in v144 do
            if v606.open then
                v606.open:SetEnabled(a604)
            end
        end

        v526:SetEnabled(a604)
        v340.SetOpenEnabled(a604)
    end

    local function mainButton(a608)
        --[[
          name: mainButton
          line: 1348
          upvalues:
            v340 (ref,  index: 1)
            v144 (copy, index: 2)
        ]]
        if v340.Shown() and v340.CrateId() == a608 then
            return v340.OpenButton() or v340.DefaultSelect()
        end

        for _, v610 in v144 do
            if v610.id == a608 then
                if v610.open or v610.robuxMain then
                    local v611 = v610.open or v610.robuxMain
                    return v611.Instance
                end
            end
        end

        return nil
    end

    local function onRevealClosed(a613)
        --[[
          name: onRevealClosed
          line: 1359
          upvalues:
            stepped (ref,  index: 1)
            win (copy, index: 2)
            a25 (copy, index: 3)
            v49 (copy, index: 4)
            paintSubtitle (copy, index: 5)
            v144 (copy, index: 6)
            paintCard (copy, index: 7)
            v340 (ref,  index: 8)
            ui (copy, index: 9)
            guiService (copy, index: 10)
            mainButton (copy, index: 11)
        ]]
        return function(a614)
            --[[
              line: 1360
              upvalues:
                stepped (ref,  index: 1)
                win (copy, index: 2)
                a25 (copy, index: 3)
                v49 (copy, index: 4)
                paintSubtitle (copy, index: 5)
                v144 (copy, index: 6)
                paintCard (copy, index: 7)
                v340 (ref,  index: 8)
                ui (copy, index: 9)
                guiService (copy, index: 10)
                mainButton (copy, index: 11)
                a613 (copy, index: 12)
            ]]
            stepped = false
            win.Holder.Visible = true

            if a614 then
                local v615

                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                    v615 = true
                else
                    v615 = false
                end

                if v615 then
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
            local v617 = a25.MenuManager.Has("Quests")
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
            setPlus("tickets", v617)

            for _, v619 in v144 do
                paintCard(v619)
            end

            if v340 then
                v340.Paint()
            end

            if ui.Gamepad then
                guiService.SelectedObject = mainButton(a613)
            end
        end
    end

    openCrate = function(a620, a621)
        --[[
          name: openCrate
          line: 1375
          upvalues:
            skins (copy, index: 1)
            v599 (ref,  index: 2)
            data (copy, index: 3)
            a25 (copy, index: 4)
            ui (copy, index: 5)
            v49 (copy, index: 6)
            setOpenEnabled (copy, index: 7)
            paintSubtitle (copy, index: 8)
            win (copy, index: 9)
            v144 (copy, index: 10)
            paintCard (copy, index: 11)
            v340 (ref,  index: 12)
            closeContents (copy, index: 13)
            stepped (ref,  index: 14)
            crateOpen (copy, index: 15)
            guiService (copy, index: 16)
            mainButton (copy, index: 17)
        ]]
        local free = 0 < skins.FreeOpens(a620)

        if not v599 and skins.CrateState(a620) == "open" then
            if data.RobuxOnly(a620) then
                if not free then
                    return
                end
            end

            local v623 = skins.CratePrice(a620)

            if not free then
                if skins.Tickets() < v623 then
                    a25.Sounds.Play("Error")
                    ui.Shake(a621, 6)
                    a25.Toast(string.format("You need %d more tickets", v623 - skins.Tickets()), "warning")
                    v49.Bump("tickets")

                    return
                end
            end

            v599 = true
            setOpenEnabled(false)
            local keysBefore = skins.Tickets()
            local v625, v626 = skins.Open(a620)
            v599 = false
            setOpenEnabled(true)

            if v625 then
                if not win.IsOpen then
                    return
                end

                a25.Sounds.Play("Click")
                closeContents()
                stepped = true
                win.Holder.Visible = false

                if not crateOpen.Play(
                    a620,
                    v626,
                    {
                        keysBefore = keysBefore,
                        free = free,
                        onClose = (function(a627)
                            --[[
                              line: 1360
                              upvalues:
                                stepped (ref,  index: 1)
                                win (copy, index: 2)
                                a25 (copy, index: 3)
                                v49 (copy, index: 4)
                                paintSubtitle (copy, index: 5)
                                v144 (copy, index: 6)
                                paintCard (copy, index: 7)
                                v340 (ref,  index: 8)
                                ui (copy, index: 9)
                                guiService (copy, index: 10)
                                mainButton (copy, index: 11)
                                a620 (copy, index: 12)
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

                            if v340 then
                                v340.Paint()
                            end

                            if ui.Gamepad then
                                guiService.SelectedObject = mainButton(a620)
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

            local v633
            a25.Sounds.Play("Error")
            ui.Shake(a621, 6)
            a25.Toast(tostring(v626), "error")
            v49.Refresh(nil)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus

            if a25.MenuManager.Has("Quests") then
                v633 = function()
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
                v633 = nil
            end

            setPlus("tickets", v633)

            for _, v636 in v144 do
                paintCard(v636)
            end

            if v340 then
                v340.Paint()
            end
        end
    end

    buyCrate = function(a637, a638, a639)
        --[[
          name: buyCrate
          line: 1413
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
            v340 (ref,  index: 10)
        ]]
        if not skins.CanBuyCrate(a637) or skins.CrateState(a637) ~= "open" then
            return
        end

        if economy.Pending(skins.CrateProduct(a637, a638)) then
            return
        end

        a25.Sounds.Play("Click")

        if not skins.BuyCrate(a637, a638) then
            ui.Shake(a639, 5)
        end

        v49.Refresh(nil)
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

        if v340 then
            v340.Paint()
        end
    end

    local function preloadReveal()
        --[[
          name: preloadReveal
          line: 1429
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

    revealCreator = function(a646)
        --[[
          name: revealCreator
          line: 1437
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
            v340 (ref,  index: 15)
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
                a646,
                function(a647)
                    --[[
                      line: 1444
                      upvalues:
                        skins (copy, index: 1)
                        a646 (copy, index: 2)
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
                        v340 (ref,  index: 13)
                        weaponIcon (copy, index: 14)
                        fillFan (copy, index: 15)
                        showPreview (copy, index: 16)
                        theme (copy, index: 17)
                        ui (copy, index: 18)
                        openCrate (ref,  index: 19)
                        mainButton (copy, index: 20)
                    ]]
                    skins.SetCreatorRevealed(a646, true)
                    stepped = false
                    win.Holder.Visible = true

                    if not win.IsOpen then
                        if not a647 or state.InMatch() then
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
                        local v649 = a25.MenuManager.Has("Quests")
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
                        setPlus("tickets", v649)

                        for _, v651 in v144 do
                            paintCard(v651)
                        end

                        if v340 then
                            v340.Paint()
                        end

                        for v652, v653 in v144 do
                            weaponIcon.PreloadSkins(v653.skins)

                            if #v653.skins ~= 0 then
                                if v653.fan then
                                    fillFan(v653)
                                else
                                    v653.previewIdx = (v653.previewIdx % #v653.skins) + 1
                                    showPreview(v653, v653.skins[v653.previewIdx], true)
                                end
                            end

                            if v653.state ~= "open" or not (0 < #v653.skins) then
                                ui.Enter(v653.holder, Vector2.new(0, 18), (v652 * 0.05) + 0.04)
                            else
                                local fx = v653.fx
                                local v655 = {mode = "box", kind = "sparkle", speed = 30, grav = -50, size = 14, life = 1.5, box = if v653.fan then Vector2.new(260, 130) else Vector2.new(120, 70)}
                                v655.colors = {v653.look.accent, theme.Lighten(v653.look.accent, 0.35)}
                                v653.stopFx = fx:Emit(1.6, v655)
                                ui.Enter(v653.holder, Vector2.new(0, 18), (v652 * 0.05) + 0.04)
                            end
                        end
                    end

                    if a647 then
                        task.delay(
                            0.35,
                            function()
                                --[[
                                  line: 1466
                                  upvalues:
                                    win (copy, index: 1)
                                    stepped (ref,  index: 2)
                                    openCrate (ref,  index: 3)
                                    a646 (copy, index: 4)
                                    mainButton (copy, index: 5)
                                ]]
                                if win.IsOpen and not stepped then
                                    openCrate(a646, (mainButton(a646) or win.Holder))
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

    skins.ResultsHandler = function(a656, a657)
        --[[
          line: 1479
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
            v340 (ref,  index: 11)
            ui (copy, index: 12)
            guiService (copy, index: 13)
            mainButton (copy, index: 14)
        ]]
        if state.InMatch() or #a657 == 0 or crateOpen.IsPlaying() then
            return false
        end

        closeContents()

        if win.IsOpen then
            stepped = true
            win.Holder.Visible = false
        end

        local v658 = {}

        for index = 2, #a657 do
            table.insert(v658, a657[index])
        end

        local play = crateOpen.Play
        local v661 = a657[1]
        local v662 = {free = true, queue = if 0 < #v658 then v658 else nil}

        v662.onClose = function(a663)
            --[[
              line: 1360
              upvalues:
                stepped (ref,  index: 1)
                win (copy, index: 2)
                a25 (copy, index: 3)
                v49 (copy, index: 4)
                paintSubtitle (copy, index: 5)
                v144 (copy, index: 6)
                paintCard (copy, index: 7)
                v340 (ref,  index: 8)
                ui (copy, index: 9)
                guiService (copy, index: 10)
                mainButton (copy, index: 11)
                a656 (copy, index: 12)
            ]]
            stepped = false
            win.Holder.Visible = true

            if a663 then
                local v664

                if a25.MenuManager.Has("Quests") then
                    a25.MenuManager.Open("Quests")
                    v664 = true
                else
                    v664 = false
                end

                if v664 then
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
            local v666 = a25.MenuManager.Has("Quests")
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
            setPlus("tickets", v666)

            for _, v668 in v144 do
                paintCard(v668)
            end

            if v340 then
                v340.Paint()
            end

            if ui.Gamepad then
                guiService.SelectedObject = mainButton(a656)
            end
        end

        local v669 = play(a656, v661, v662)
        if not v669 then
            stepped = false
            win.Holder.Visible = true
        end

        return v669
    end

    local timestamp = os.clock()

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 1500
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                parent (copy, index: 3)
                timestamp (copy, index: 4)
                skins (copy, index: 5)
                v144 (copy, index: 6)
                v347 (copy, index: 7)
                nextPreview (copy, index: 8)
            ]]
            if not win.IsOpen or stepped or not parent.Visible then
                return
            end

            local elapsedTime = os.clock() - timestamp
            skins.Tickets()
            local timestamp2 = os.clock()

            for v674, v675 in v144 do
                local rays = v675.rays
                local rotation = rays.Rotation
                local v678 = v674 % 2 ~= 0 and 6 or -7
                rays.Rotation = rotation + (deltaTime * v678)

                if v675.crateArt then
                    local v679 = v675.state == "open" and (v675.fan and 0.018 or 0.025) or 0.01
                    v675.crateArt.Frame.Position = UDim2.fromScale(0.5, (math.sin((elapsedTime * 2.1) + v674) * v679) + 0.5)
                end

                if v675.plate then
                    local rays2 = v675.plate.rays
                    rays2.Rotation += (deltaTime * 6)
                    v675.plate.glow.ImageTransparency = (math.sin(elapsedTime * 2.2) * 0.12) + 0.42
                end

                if v675.fan then
                    for v681, v682 in v675.fan do
                        local v683 = v681 ~= 2 and (v681 ~= 3 and 0 or 1) or -1
                        local v684 = if v675.avatar and v347[v681] then v347[v681][4] else v683 * 32 + -45
                        v682.Rotation = v684 + (math.sin((elapsedTime * 0.9) + (v681 * 1.7)) * 2.2)
                    end
                elseif 2.5 <= timestamp2 - v675.lastTurn then
                    v675.lastTurn = timestamp2
                    nextPreview(v675)
                end
            end
        end
    )

    ui.Every(
        win.Root,
        1,
        function()
            --[[
              line: 1533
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
                v340 (ref,  index: 10)
                fillFan (copy, index: 11)
                showPreview (copy, index: 12)
                v585 (ref,  index: 13)
            ]]
            if not win.IsOpen or stepped then
                return
            end

            if not buildCards() then
                if not v340.Tick() then
                    v585()
                end

                paintSubtitle()

                for _, v686 in v144 do
                    if v686.state ~= "open" then
                        paintCard(v686)
                    end
                end

                return
            end

            layoutWindow()
            v49.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus
            local v688 = a25.MenuManager.Has("Quests")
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
            setPlus("tickets", v688)

            for _, v690 in v144 do
                paintCard(v690)
            end

            if v340 then
                v340.Paint()
            end

            for _, v692 in v144 do
                if #v692.skins ~= 0 then
                    if v692.fan then
                        fillFan(v692)
                    else
                        v692.previewIdx = (v692.previewIdx % #v692.skins) + 1
                        showPreview(v692, v692.skins[v692.previewIdx], true)
                    end
                end
            end

            if not v340.Tick() then
                v585()
            end
        end
    )

    local canBuyCrates = skins.CanBuyCrates()

    skins.Changed:Connect(
        function()
            --[[
              line: 1560
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                skins (copy, index: 3)
                canBuyCrates (ref,  index: 4)
                layoutWindow (copy, index: 5)
                v340 (ref,  index: 6)
                v49 (copy, index: 7)
                paintSubtitle (copy, index: 8)
                a25 (copy, index: 9)
                v144 (copy, index: 10)
                paintCard (copy, index: 11)
            ]]
            if win.IsOpen and not stepped then
                local v694

                if skins.CanBuyCrates() ~= canBuyCrates then
                    canBuyCrates = skins.CanBuyCrates()
                    layoutWindow()
                    v340.Layout()
                end

                v49.Refresh(nil)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus

                if a25.MenuManager.Has("Quests") then
                    v694 = function()
                        --[[
                          line: 149
                          upvalues:
                            a25 (copy, index: 1)
                        ]]
                        if a25.MenuManager.Has("Quests") then
                            a25.MenuManager.Open("Quests")
                        end
                    end

                    v694 = v144
                else
                    v694, v694 = nil, v144
                end

                setPlus("tickets", v694)

                for _, v697 in v694 do
                    paintCard(v697)
                end

                if v340 then
                    v340.Paint()
                end
            end
        end
    )

    economy.Changed:Connect(
        function()
            --[[
              line: 1571
              upvalues:
                win (copy, index: 1)
                v144 (copy, index: 2)
                paintCard (copy, index: 3)
                v340 (ref,  index: 4)
            ]]
            if win.IsOpen then
                for _, v699 in v144 do
                    paintCard(v699)
                end

                v340.Paint()
            end
        end
    )

    wallet.Changed:Connect(
        function()
            --[[
              line: 1580
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                v49 (copy, index: 3)
                v144 (copy, index: 4)
                paintCard (copy, index: 5)
                v340 (ref,  index: 6)
            ]]
            if win.IsOpen and not stepped then
                v49.Refresh()

                for _, v701 in v144 do
                    paintCard(v701)
                end

                v340.Paint()
            end
        end
    )

    local function defaultSelect()
        --[[
          name: defaultSelect
          line: 1591
          upvalues:
            crateOpen (copy, index: 1)
            ancestor (copy, index: 2)
            v526 (copy, index: 3)
            v521 (copy, index: 4)
            v340 (ref,  index: 5)
            v144 (copy, index: 6)
        ]]
        if crateOpen.IsPlaying() then
            return crateOpen.Select()
        end

        if ancestor.Visible then
            if v526.Instance.Visible then
                return v526.Instance
            end

            return v521
        end

        if v340.Shown() then
            return v340.DefaultSelect()
        end

        if v144[1] and v144[1].plate then
            return v144[1].plate.button.Instance
        end

        for _, v704 in v144 do
            if v704.open then
                return v704.open.Instance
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
          line: 1613
          upvalues:
            win (copy, index: 1)
            openContents (ref,  index: 2)
            openPreview (ref,  index: 3)
            buildCards (copy, index: 4)
            ui3 (copy, index: 5)
            layoutWindow (copy, index: 6)
            ancestor (copy, index: 7)
            stepped (ref,  index: 8)
            v340 (ref,  index: 9)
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
        v340.Hide()
        parent.Visible = true
        win:Open()

        if crate and not odds then
            openPreview(crate, skin)
        end

        v49.Refresh(true)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v49.SetPlus
        local v711 = a25.MenuManager.Has("Quests")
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
        setPlus("tickets", v711)

        for _, v713 in v144 do
            paintCard(v713)
        end

        if v340 then
            v340.Paint()
        end

        for v714, v715 in v144 do
            weaponIcon.PreloadSkins(v715.skins)
            v715.previewIdx = 0
            v715.lastTurn = os.clock() + ((v714 - 1) * 0.8)

            if #v715.skins ~= 0 then
                if v715.fan then
                    fillFan(v715)
                else
                    v715.previewIdx = (v715.previewIdx % #v715.skins) + 1
                    showPreview(v715, v715.skins[v715.previewIdx], true)
                end
            end

            if v715.state == "open" then
                if not (0 < #v715.skins) then
                    continue
                end

                local fx = v715.fx
                local v717 = {mode = "box", kind = "sparkle", speed = 30, grav = -50, size = 14, life = 1.5, box = if v715.fan then Vector2.new(260, 130) else Vector2.new(120, 70)}
                v717.colors = {v715.look.accent, theme.Lighten(v715.look.accent, 0.35)}
                v715.stopFx = fx:Emit(1.6, v717)
            end
        end

        for v718, v719 in v144 do
            ui.Enter(v719.holder, Vector2.new(0, 18), (v718 * 0.05) + 0.04)
        end

        if a25.SeenShop then
            a25.SeenShop()
        end

        if crate and odds then
            task.delay(
                0.25,
                function()
                    --[[
                      line: 1654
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
                      line: 1661
                      upvalues:
                        guiService (copy, index: 1)
                        defaultSelect (copy, index: 2)
                    ]]
                    guiService.SelectedObject = defaultSelect()
                end
            )
        end
    end

    local function closeWindow(a721)
        --[[
          name: closeWindow
          line: 1666
          upvalues:
            crateOpen (copy, index: 1)
            closeContents (copy, index: 2)
            v340 (ref,  index: 3)
            v144 (copy, index: 4)
            guiService (copy, index: 5)
            win (copy, index: 6)
        ]]
        if crateOpen.IsPlaying() then
            crateOpen.Stop()
        end

        closeContents()
        v340.Hide()

        for _, v723 in v144 do
            if v723.stopFx then
                v723.stopFx()
                v723.stopFx = nil
            end

            v723.fx:Clear()
        end

        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(win.Root) then
            guiService.SelectedObject = nil
        end

        win:Close(a721)
    end

    local function back()
        --[[
          name: back
          line: 1686
          upvalues:
            crateOpen (copy, index: 1)
            CreatorReveal (copy, index: 2)
            ancestor (copy, index: 3)
            closeContents (copy, index: 4)
            v340 (ref,  index: 5)
            v585 (ref,  index: 6)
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

        if v340.Shown() then
            v585()
            return true
        end

        return false
    end

    a25.MenuManager.Register("Shop", {open = openWindow, close = closeWindow, select = defaultSelect, back = back})

    state.PlayerStateChanged:Connect(
        function(a726)
            --[[
              line: 1709
              upvalues:
                a25 (copy, index: 1)
            ]]
            if a726 == "Match" and a25.MenuManager.IsOpen("Shop") then
                a25.MenuManager.Close("Shop", true)
            end
        end
    )

    local function relayout()
        --[[
          name: relayout
          line: 1714
          upvalues:
            win (copy, index: 1)
            layoutWindow (copy, index: 2)
            ancestor (copy, index: 3)
            layoutContents (copy, index: 4)
            v340 (ref,  index: 5)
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

            v340.Layout()
            win.Refit()
            v49.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v49.SetPlus
            local v729 = a25.MenuManager.Has("Quests")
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
            setPlus("tickets", v729)

            for _, v731 in v144 do
                paintCard(v731)
            end

            if v340 then
                v340.Paint()
            end
        end
    end

    ui.LayoutChanged:Connect(relayout)
    ui.OnResize(relayout)

    a25.Debug.shop = function(a732, stateKey, a734)
        --[[
          line: 1737
          upvalues:
            a25 (copy, index: 1)
            skins (copy, index: 2)
            win (copy, index: 3)
            layoutWindow (copy, index: 4)
            ancestor (copy, index: 5)
            layoutContents (copy, index: 6)
            v340 (ref,  index: 7)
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
            v518 (ref,  index: 22)
            v532 (copy, index: 23)
            stepped (ref,  index: 24)
            crateOpen (copy, index: 25)
            guiService (copy, index: 26)
            v104 (copy, index: 27)
            v105 (copy, index: 28)
        ]]
        local viewports
        local contents

        if a732 == "open" then
            local crate
            local open = a25.MenuManager.Open
            local v739 = {}

            if type(stateKey) ~= "string" then
                crate = nil
            else
                crate = stateKey
            end

            v739.crate = crate
            open("Shop", v739)
        elseif a732 == "mock" then
            local v740

            if type(stateKey) ~= "table" then
                v740 = {shop = true, tickets = 35, robux = true}
            else
                v740 = stateKey
            end

            if v740.shop == nil then
                v740.shop = true
            end

            skins.SetMock(v740)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v340.Layout()
                win.Refit()
                v49.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus
                local v742 = a25.MenuManager.Has("Quests")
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
                setPlus("tickets", v742)

                for _, v744 in v144 do
                    paintCard(v744)
                end

                if v340 then
                    v340.Paint()
                end
            end
        elseif a732 == "unmock" then
            skins.SetMock(nil)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v340.Layout()
                win.Refit()
                v49.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus
                local v746 = a25.MenuManager.Has("Quests")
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
                setPlus("tickets", v746)

                for _, v748 in v144 do
                    paintCard(v748)
                end

                if v340 then
                    v340.Paint()
                end
            end
        elseif a732 == "state" and type(stateKey) == "string" then
            local v749 = skins.Mock() or {shop = true, tickets = 35, robux = true}
            v749.states = v749.states or {}
            v749.states[stateKey] = a734 ~= "soon" and "open" or "soon"
            skins.SetMock(v749)
        elseif a732 == "tickets" and skins.Mock() then
            local v750 = skins.Mock()
            v750.tickets = tonumber(stateKey) or 0
            skins.SetMock(v750)
        elseif a732 == "contents" and type(stateKey) == "string" then
            openContents(stateKey)
        elseif a732 == "closeContents" then
            closeContents()
        elseif a732 == "open1" then
            local v751

            if type(stateKey) ~= "string" then
                v751 = v144[1] and v144[1].id
            else
                v751 = stateKey
            end

            local v752 = v751 and mainButton(v751)

            if v751 and v752 then
                task.spawn(openCrate, v751, v752)
            end
        elseif a732 == "buy" and type(stateKey) == "string" then
            task.spawn(buyCrate, stateKey, a734 == true, win.Holder)
        elseif a732 == "reveal" then
            local v753
            local taskSpawn = task.spawn
            local revealCreator2 = revealCreator

            if type(stateKey) ~= "string" then
                v753 = "tanqr"
            else
                v753 = stateKey
            end

            taskSpawn(revealCreator2, v753)
        elseif a732 == "zap" then
            for _, v757 in v144 do
                if v757.avatar then
                    v757.avatar:Zap((tonumber(stateKey)))
                end
            end
        elseif a732 == "revealClose" then
            CreatorReveal.Close(stateKey == true)
        elseif a732 == "scroll" then
            local v758 = stateKey ~= -1 and 1 or -1
            local x = ui3.CanvasPosition.X
            local offset = ui3.CanvasSize.X.Offset
            local v761 = not (0 < offset) and 1 or math.max(0.01, ui3.AbsoluteCanvasSize.X / offset)
            scrollTo((math.floor((x / v761 / v99.step) + 0.5) + v758) * v99.step)
        elseif a732 == "fit" then
            v99.forceFit = tonumber(stateKey)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v340.Layout()
                win.Refit()
                v49.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v49.SetPlus
                local v763 = a25.MenuManager.Has("Quests")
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
                setPlus("tickets", v763)

                for _, v765 in v144 do
                    paintCard(v765)
                end

                if v340 then
                    v340.Paint()
                end
            end
        end

        local v766 = 0
        viewports = v766

        for _, descendant in win.Root:GetDescendants() do
            if descendant:IsA("ViewportFrame") then
                viewports += 1
            end
        end

        local parts = {}

        for _, v771 in v144 do
            local stringFormat = string.format
            local id = v771.id
            local state = v771.state
            local text = v771.main.Label.Text
            local v776

            if not v771.buy3 or not v771.buy3.Instance.Visible then
                v776 = "no robux"
                table.insert(parts, stringFormat("%s:%s %s | %s", id, state, text, v776))
            else
                local v777

                if v771.buy1 then
                    v777 = v771.buy1.Label.Text
                else
                    v777 = not v771.robuxMain and "" or v771.robuxMain.Label.Text
                end

                v776 = v777 .. " / " .. v771.buy3.Label.Text
                table.insert(parts, stringFormat("%s:%s %s | %s", id, state, text, v776))
            end
        end

        local v778 = {open = win.IsOpen, shopOn = skins.ShopOn(), tickets = v49.Tickets.Amount.Label.Text, subtitle = win.Subtitle.Text, cards = table.concat(parts, " || ")}

        if ancestor.Visible then
            contents = v518
            contents = contents or false
        else
            contents = false
        end

        v778.contents = contents
        v778.preview = v340.Shown() and v340.CrateId() or false
        v778.contentsTiles = #v532
        v778.viewports = viewports
        v778.stepped = stepped
        v778.playing = crateOpen.IsPlaying()
        v778.quests = a25.MenuManager.Has("Quests")
        v778.selected = if guiService.SelectedObject then guiService.SelectedObject:GetFullName() else false
        v778.carousel = string.format("x %d / %d, step %d, fit %d, arrows %s %s", ui3.CanvasPosition.X, v99.maxX, v99.step, v99.fit, tostring(v104.Visible), (tostring(v105.Visible)))

        return v778
    end

    a25.Debug.crate = function(crate, a780, a781)
        --[[
          line: 1821
          upvalues:
            v585 (ref,  index: 1)
            v340 (ref,  index: 2)
            skins (copy, index: 3)
            win (copy, index: 4)
            a25 (copy, index: 5)
            openPreview (ref,  index: 6)
        ]]
        if crate == "back" then
            v585()
            return v340.State()
        end

        if type(crate) == "string" then
            if skins.CrateWithdrawn(crate) or skins.CrateState(crate) == "off" then
                return "crate " .. crate .. " is withdrawn or off: no preview"
            end

            local skin

            if a780 ~= "select" then
                skin = nil
            elseif type(a781) ~= "string" then
                skin = nil
            else
                skin = a781
            end

            if win.IsOpen then
                if not v340.Shown() or v340.CrateId() ~= crate then
                    openPreview(crate, skin)
                elseif skin and not v340.Select(skin) then
                    return "no skin " .. skin .. " in " .. crate
                end
            else
                a25.MenuManager.Open("Shop", {crate = crate, skin = skin})
            end

            if a780 == "effect" then
                local v783 = v340.State()
                v783.played = v340.PlayEffect()
                return v783
            end
        end

        return v340.State()
    end
end

return v9