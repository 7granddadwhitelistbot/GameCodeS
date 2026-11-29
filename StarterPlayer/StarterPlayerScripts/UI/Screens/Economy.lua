local v1 = {}
local color3FromRGB = Color3.fromRGB

function v1.Init(a3)
    --[[
      name: Init
      line: 24
      upvalues:
        color3FromRGB (copy, index: 1)
    ]]
    local ui = a3.UI
    local theme = a3.Theme
    local state = a3.State
    local weaponInfo = a3.WeaponInfo
    local weaponIcon = a3.WeaponIcon
    local economy = a3.Economy
    local colors = theme.Colors
    local fonts = theme.Fonts
    local success = colors.Success
    local parent = ui.new("Frame", {Name = "Economy", Size = UDim2.fromScale(1, 1), Parent = a3.Canvas.HUD})
    local parent2 = ui.new("Frame", {Name = "Collection", Visible = false, Size = UDim2.fromOffset(340, 70), Parent = parent})
    local focus = nil
    local button = ui.Button
    local v17 = {
        Name = "Button",
        Text = "COLLECTION",
        TextSize = 26,
        Style = "Dark",
        Gap = 6,
        Size = UDim2.fromScale(1, 1),
        Icon = ui.Image((ui.Assets.Icons.CollectionGem or ui.Assets.Fx.Gem), {Name = "Icon", Size = UDim2.fromOffset(38, 38), ScaleType = Enum.ScaleType.Fit}),
        Parent = parent2,
        OnClick = (function()
            --[[
              name: OnClick
              line: 49
              upvalues:
                a3 (copy, index: 1)
                focus (ref,  index: 2)
            ]]
            local open = a3.MenuManager.Open
            local v19 = focus and {focus = focus} or nil
            open("Collection", v19)
        end)
    }
    local label = button(v17).Label
    label.RichText = true
    label.LineHeight = 0.92
    local parent3 = ui.new("Frame", {Name = "Ready", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = success, Visible = false, ZIndex = 6, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.15)), Parent = parent2})
    local ui2 = ui.new("TextLabel", {Name = "Count", Text = "1", TextSize = 17, ZIndex = 6, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent3})
    local scaleObj = ui.GetScaleObj(parent3, "Pulse")
    local v24 = -1

    local function paintCard()
        --[[
          name: paintCard
          line: 80
          upvalues:
            parent2 (copy, index: 1)
            economy (copy, index: 2)
            focus (ref,  index: 3)
            theme (copy, index: 4)
            success (copy, index: 5)
            a3 (copy, index: 6)
            label (copy, index: 7)
            parent3 (copy, index: 8)
            ui2 (copy, index: 9)
            v24 (ref,  index: 10)
            ui (copy, index: 11)
        ]]
        local v26
        parent2.Visible = economy.HasData()

        if not parent2.Visible then
            return
        end

        local v27 = economy.ReadyList()
        focus = v27[1]
        local count = 0
        local count2 = 0

        for _, v31 in economy.Unlocks.AllIds() do
            count2 += 1

            if economy.Owns(v31) then
                count += 1
            end
        end

        if not (0 < #v27) then
            v26 = count2 <= count and 0 < count2 and "<font size=\"14\" color=\"#BAC0CE\">EVERY ITEM FOUND</font>"
                or string.format("<font size=\"14\" color=\"#BAC0CE\">%d / %d ITEMS</font>", count, count2)
        else
            local stringFormat = string.format
            local v33 = theme.Lighten(success, 0.2):ToHex()
            local v34 = #v27 == 1 and "1 UPGRADE READY" or string.format("%d UPGRADES READY", #v27)
            v26 = stringFormat("<font size=\"14\" color=\"#%s\">%s</font>", v33, v34)
        end

        a3.Loc.Rich(label, "COLLECTION\n" .. v26)
        parent3.Visible = 0 < #v27
        ui2.Text = tostring(#v27)

        if v24 < #v27 and 0 <= v24 then
            ui.Pop(parent3, 0.6)
        end

        v24 = #v27
    end

    ui.Every(
        parent3,
        0.03333333333333333,
        function()
            --[[
              line: 111
              upvalues:
                parent3 (copy, index: 1)
                parent2 (copy, index: 2)
                scaleObj (copy, index: 3)
            ]]
            if parent3.Visible and parent2.Visible then
                scaleObj.Scale = (((math.sin(os.clock() * 4.2) * 0.5) + 0.5) * 0.1) + 1
            end
        end
    )

    local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
    local skins = a3.Skins
    local SettingsStore = require(script.Parent.Parent:WaitForChild("SettingsStore"))
    local parent4 = ui.new("Frame", {Name = "Shop", Visible = false, Size = UDim2.fromOffset(340, 70), Parent = parent})
    local ui3 = ui.new("Frame", {Name = "Icon", Size = UDim2.fromOffset(42, 42)})
    local v40 = SkinArt.Crate({Size = 42, Glow = false, Crate = skins.Data.Crate("frontier"), Parent = ui3})

    local v41 = ui.Button(
        {
            Name = "Button",
            Text = "SHOP",
            TextSize = 26,
            Style = "Dark",
            Gap = 8,
            Size = UDim2.fromScale(1, 1),
            Icon = ui3,
            Parent = parent4,
            OnClick = (function()
                --[[
                  name: OnClick
                  line: 138
                  upvalues:
                    a3 (copy, index: 1)
                    skins (copy, index: 2)
                ]]
                local open = a3.MenuManager.Open
                local v43 = skins.Data.SHOP and "Shop" or "Challenges"
                open(v43)
            end)
        }
    )

    local parent5 = ui.new("Frame", {Name = "Text", AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.fromOffset(0, 0), LayoutOrder = 1, (ui.List(Enum.FillDirection.Vertical, -2, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v41.Content})
    local label2 = v41.Label
    label2.Size = UDim2.fromOffset(0, 28)
    label2.LayoutOrder = 1
    label2.Parent = parent5
    local v46 = SkinArt.KeyAmount({Size = 15, LayoutOrder = 2, TextColor = Color3.fromRGB(255, 226, 150), Parent = parent5})
    local ui4 = ui.new("TextLabel", {Name = "Done", Text = "", TextSize = 14, LayoutOrder = 3, Visible = false, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 16), FontFace = fonts.Heavy, TextColor3 = Color3.fromRGB(200, 170, 255), Parent = parent5})
    local v48 = ui.Image(ui.Assets.Icons.Trophy, {Name = "Trophy", Visible = false, Size = UDim2.fromScale(1, 1), Parent = ui3})
    local parent6 = ui.new("Frame", {Name = "Crates", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = SkinArt.KEY_GOLD, Visible = false, ZIndex = 6, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.15)), Parent = parent4})
    local ui5 = ui.new("TextLabel", {Name = "Count", AutoLocalize = false, Text = "1", TextSize = 16, ZIndex = 6, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.TextDark, Parent = parent6})
    local scaleObj2 = ui.GetScaleObj(parent6, "Pulse")
    local parent7 = ui.Pill("NEW", Color3.fromRGB(150, 90, 255), {Name = "New", Height = 22, TextSize = 12, Transparency = 0, PadX = 9, ZIndex = 6, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 6, 0, 4), Parent = parent4})
    ui.Stroke(colors.Void, 2, 0.2).Parent = parent7

    local function shopSeen()
        --[[
          name: shopSeen
          line: 176
          upvalues:
            SettingsStore (copy, index: 1)
        ]]
        return 1 <= (tonumber(SettingsStore.Get("shopSeen")) or 0)
    end

    function a3.SeenShop()
        --[[
          name: SeenShop
          line: 180
          upvalues:
            SettingsStore (copy, index: 1)
            parent7 (copy, index: 2)
        ]]
        if not (1 <= (tonumber(SettingsStore.Get("shopSeen")) or 0)) then
            SettingsStore.Set("shopSeen", 1, true)
        end

        parent7.Visible = false
    end

    local v54 = -1

    local function paintShop()
        --[[
          name: paintShop
          line: 187
          upvalues:
            parent4 (copy, index: 1)
            skins (copy, index: 2)
            label2 (copy, index: 3)
            v46 (copy, index: 4)
            ui4 (copy, index: 5)
            v48 (copy, index: 6)
            v40 (copy, index: 7)
            parent7 (copy, index: 8)
            parent6 (copy, index: 9)
            v54 (ref,  index: 10)
            ui (copy, index: 11)
            SettingsStore (copy, index: 12)
            ui5 (copy, index: 13)
        ]]
        local text
        parent4.Visible = skins.HasData()

        if not parent4.Visible then
            return
        end

        local visible = not skins.Data.SHOP

        if visible then
            text = "CHALLENGES"
        else
            text = "SHOP"
        end

        label2.Text = text
        v46.Frame.Visible = not visible
        ui4.Visible = visible
        v48.Visible = visible
        v40.Frame.Visible = not visible

        if visible then
            local count = 0

            for _, challenge in skins.Data.CHALLENGES do
                if skins.ChallengeDone(challenge.id) then
                    count += 1
                end
            end

            ui4.Text = string.format("%d / %d DONE", count, #skins.Data.CHALLENGES)
            parent7.Visible = false
            parent6.Visible = false

            return
        end

        local v61 = skins.ShownKeys()
        v46.Set(v61)

        if 0 <= v54 and v54 < v61 then
            ui.Bump(v46.Frame, 0.18)
        end

        v54 = v61
        local price = skins.Data.Crate("frontier").price
        local v63 = not (0 < price) and 0 or math.floor(v61 / price)
        local v64 = 1 <= (tonumber(SettingsStore.Get("shopSeen")) or 0)
        local visible2 = not v64
        parent7.Visible = visible2
        parent6.Visible = not visible2 and (0 < v63)
        ui5.Text = 9 < v63 and "9+" or tostring(v63)
    end

    ui.Every(
        parent6,
        0.03333333333333333,
        function()
            --[[
              line: 224
              upvalues:
                parent6 (copy, index: 1)
                parent4 (copy, index: 2)
                scaleObj2 (copy, index: 3)
            ]]
            if parent6.Visible and parent4.Visible then
                scaleObj2.Scale = (((math.sin(os.clock() * 3.6) * 0.5) + 0.5) * 0.08) + 1
            end
        end
    )

    local parent8 = ui.new("Frame", {Name = "StreakBadge", Size = UDim2.fromScale(1, 1), BackgroundColor3 = theme.Colors.Inset, BackgroundTransparency = 0.15, Visible = false, ZIndex = 3, ui.Corner(theme.Radius.Pill), ui.Stroke(color3FromRGB(255, 150, 60), 1, 0.45), ui.List(Enum.FillDirection.Horizontal, 3, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)})
    ui.Image(ui.Assets.Icons.Fire, {Name = "Flame", LayoutOrder = 1, ZIndex = 3, Size = UDim2.fromOffset(17, 17), Parent = parent8})
    local ui6 = ui.new("TextLabel", {Name = "Streak", Text = "0", TextSize = 16, LayoutOrder = 2, ZIndex = 3, Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Display, TextColor3 = color3FromRGB(255, 196, 120), Parent = parent8})
    local v68 = -1

    local function streakNow()
        --[[
          name: streakNow
          line: 258
          upvalues:
            state (copy, index: 1)
        ]]
        local v70 = state.Get("Streak")

        if type(v70) ~= "number" then
            local stats = state.Profile.stats
            v70 = type(stats) == "table" and stats.streak or 0
        end

        return (math.max(0, (math.floor(v70))))
    end

    local function paintBadge()
        --[[
          name: paintBadge
          line: 266
          upvalues:
            a3 (copy, index: 1)
            parent8 (copy, index: 2)
            state (copy, index: 3)
            ui6 (copy, index: 4)
            v68 (ref,  index: 5)
            ui (copy, index: 6)
        ]]
        local streakSlot = a3.LobbyHud and a3.LobbyHud.StreakSlot
        if not streakSlot then
            return
        end

        if parent8.Parent ~= streakSlot then
            parent8.Parent = streakSlot
        end

        local v74 = state.Get("Streak")

        if type(v74) ~= "number" then
            local stats = state.Profile.stats
            v74 = type(stats) == "table" and stats.streak or 0
        end

        local v76 = math.max(0, (math.floor(v74)))
        local visible = 2 <= v76
        parent8.Visible = visible
        ui6.Text = tostring(v76)

        if visible and 0 <= v68 and v68 < v76 then
            ui.Pop(parent8, 1.4)
        end

        v68 = v76
    end

    local parent9 = ui.new("Frame", {Name = "StreakRestore", Visible = false, Size = UDim2.fromOffset(340, 50), Parent = parent})
    local v79 = ui.Button({Name = "Restore", Text = "RESTORE", TextSize = 20, Style = "Dark", Radius = 12, Size = UDim2.new(1, -58, 1, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, -29, 0.5, 0), Icon = ui.Image(ui.Assets.Icons.Fire, {Size = UDim2.fromOffset(26, 26)}), Parent = parent9})
    v79.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
    v79.Instance.Position = UDim2.new(0.5, -29, 0.5, 0)
    v79.Label.RichText = true
    local v80 = ui.Pill("", colors.SuccessDark, {Name = "Price", Height = 26, TextSize = 15, LayoutOrder = 3, Transparency = 0})
    v80.Parent = v79.Content
    local v81 = ui.IconButton({Name = "Dismiss", IconName = "cross", IconScale = 0.36, Transparency = 0.35, Sound = "Close", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, -1), Size = UDim2.fromOffset(42, 42), Color = colors.Raised, Parent = parent9})
    local v82 = nil

    local function paintRestore()
        --[[
          name: paintRestore
          line: 321
          upvalues:
            economy (copy, index: 1)
            v82 (ref,  index: 2)
            parent9 (copy, index: 3)
            v79 (copy, index: 4)
            v80 (copy, index: 5)
        ]]
        local text
        local v85 = economy.StreakOffer()
        local visible = v85 ~= false and v82 ~= v85.expiresAt
        parent9.Visible = visible

        if not visible then
            return
        end

        local v87 = economy.Pending(v85.key)

        if v87 then
            text = "RESTORING…"
        else
            text = string.format("RESTORE <font color=\"#FFC478\">%d</font>", v85.lost)
        end

        v79:SetText(text)
        v80.Visible = not v87
        v80:FindFirstChild("Text").Text = economy.PriceText(v85.key)
        v79:SetEnabled(not v87)
    end

    v79.Activated:Connect(
        function()
            --[[
              line: 334
              upvalues:
                economy (copy, index: 1)
            ]]
            if const v88 = economy.StreakOffer() then
                economy.Buy(v88.key)
            end
        end
    )

    v81.Activated:Connect(
        function()
            --[[
              line: 340
              upvalues:
                economy (copy, index: 1)
                v82 (ref,  index: 2)
                paintRestore (copy, index: 3)
            ]]
            v82 = if const v89 = economy.StreakOffer() then v89.expiresAt else nil
            paintRestore()
        end
    )

    local backgroundColor3 = color3FromRGB(245, 52, 64)
    local parent10 = ui.new("Frame", {Name = "GoldenOffer", Visible = false, Size = UDim2.fromOffset(340, 60), Parent = parent})
    local parent11 = ui.new("Frame", {Name = "Body", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = parent10})
    local parent12 = ui.new("TextButton", {Name = "Button", Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, ui.Corner(12), ui.Gradient(color3FromRGB(178, 106, 14), color3FromRGB(98, 52, 6), 90), (ui.Stroke(color3FromRGB(255, 204, 90), 2, 0.15)), Parent = parent11})
    local ui7 = ui.new("Frame", {Name = "Sweep", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(-0.4, 0.5), Size = UDim2.new(0, 70, 2, 0), Rotation = 20, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, (ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.72), NumberSequenceKeypoint.new(1, 1)}))), Parent = parent12})
    local v95 = ui.Image((ui.Assets.Icons.CollectionGem or ui.Assets.Fx.Gem), {Name = "Icon", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(40, 40), ScaleType = Enum.ScaleType.Fit, Parent = parent12})
    local ui8 = ui.new("TextLabel", {Name = "Title", Text = "GOLDEN DROP", FontFace = fonts.Heavy, TextSize = 20, TextColor3 = color3FromRGB(255, 226, 150), TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(58, 7), Size = UDim2.new(1, -150, 0, 24), (ui.TextStroke(color3FromRGB(70, 36, 2), 1.5, 0.3)), Parent = parent12})
    local ui9 = ui.new("TextLabel", {Name = "Left", Text = "", RichText = true, TextSize = 14, FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(58, 31), Size = UDim2.new(1, -150, 0, 20), Parent = parent12})
    local parent13 = ui.new("TextLabel", {Name = "Was", Text = "", RichText = true, TextSize = 14, FontFace = fonts.Heavy, TextColor3 = color3FromRGB(236, 206, 150), TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 8), Size = UDim2.fromOffset(90, 18), Parent = parent12})
    local ui10 = ui.new("TextLabel", {Name = "Now", Text = "", FontFace = fonts.Display, TextSize = 24, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 26), Size = UDim2.fromOffset(90, 26), (ui.TextStroke(color3FromRGB(70, 36, 2), 1.5, 0.3)), Parent = parent12})
    local parent14 = ui.Pill("", backgroundColor3, {Name = "Tag", Height = 28, TextSize = 16, Transparency = 0, PadX = 9, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 16, 0, 2)})
    parent14.Rotation = -10
    parent14.Parent = parent11
    ui.new("Frame", {Name = "Slash", Rotation = -14, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -22, 0.5, 0), Size = UDim2.fromOffset(46, 2), BackgroundColor3 = backgroundColor3, Parent = parent13})
    local ui11 = ui.new("UIScale", {Parent = parent11})
    local ui12 = ui.new("UIScale", {Parent = parent14})

    parent12.MouseEnter:Connect(
        function()
            --[[
              line: 392
              upvalues:
                ui (copy, index: 1)
                ui11 (copy, index: 2)
                theme (copy, index: 3)
            ]]
            if not ui.Touch then
                ui.Tween(ui11, theme.Tween.Fast, {Scale = 1.03})
            end
        end
    )

    parent12.MouseLeave:Connect(
        function()
            --[[
              line: 397
              upvalues:
                ui (copy, index: 1)
                ui11 (copy, index: 2)
                theme (copy, index: 3)
            ]]
            ui.Tween(ui11, theme.Tween.Fast, {Scale = 1})
        end
    )

    parent12.Activated:Connect(
        function()
            --[[
              line: 400
              upvalues:
                a3 (copy, index: 1)
            ]]
            a3.Sounds.Play("Click")
            a3.MenuManager.Open("GoldenOffer")
        end
    )

    local function paintSale()
        --[[
          name: paintSale
          line: 404
          upvalues:
            economy (copy, index: 1)
            parent10 (copy, index: 2)
            a3 (copy, index: 3)
            ui9 (copy, index: 4)
            parent13 (copy, index: 5)
            ui10 (copy, index: 6)
            parent14 (copy, index: 7)
        ]]
        local v104 = economy.GoldenOffer()
        local v105 = economy.OfferLeft()
        local visible = v104 ~= false and v104.state == "active" and v105 ~= nil
        parent10.Visible = visible

        if not visible then
            return
        end

        a3.Loc.Rich(ui9, string.format("<font color=\"#FFB4B8\">ENDS IN</font>  %s", economy.FormatLeft(v105)))
        local v107 = economy.Price("drop_golden")
        local v108 = economy.Price(v104.key)
        parent13.Text = not v107 and "" or string.format("<s>%s %d</s>", economy.ROBUX, v107)
        ui10.Text = if v108 then string.format("%s %d", economy.ROBUX, v108) else economy.ROBUX .. " …"
        local v109 = economy.OfferDiscount()
        parent14.Visible = v109 ~= nil

        if v109 then
            parent14:FindFirstChild("Text").Text = string.format("-%d%%", v109)
        end
    end

    task.spawn(
        function()
            --[[
              line: 424
              upvalues:
                parent (copy, index: 1)
                parent10 (copy, index: 2)
                ui7 (copy, index: 3)
                ui (copy, index: 4)
                ui12 (copy, index: 5)
            ]]
            while parent.Parent do
                task.wait(3.2)

                if parent10.Visible and parent.Visible then
                    ui7.Position = UDim2.fromScale(-0.4, 0.5)
                    ui.Tween(ui7, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Position = UDim2.fromScale(1.4, 0.5)})

                    task.delay(
                        0.45,
                        function()
                            --[[
                              line: 431
                              upvalues:
                                ui12 (copy, index: 1)
                                ui (copy, index: 2)
                            ]]
                            ui12.Scale = 1.18
                            local v110 = {Scale = 1}
                            ui.Tween(ui12, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), v110)
                        end
                    )
                end
            end
        end
    )

    local function layout()
        --[[
          name: layout
          line: 440
          upvalues:
            ui (copy, index: 1)
            a3 (copy, index: 2)
            parent2 (copy, index: 3)
            parent9 (copy, index: 4)
            label (copy, index: 5)
            v79 (copy, index: 6)
            parent4 (copy, index: 7)
            v41 (copy, index: 8)
            ui3 (copy, index: 9)
            v40 (copy, index: 10)
            label2 (copy, index: 11)
            v46 (copy, index: 12)
            parent10 (copy, index: 13)
            v95 (copy, index: 14)
            ui8 (copy, index: 15)
            ui9 (copy, index: 16)
            parent13 (copy, index: 17)
            ui10 (copy, index: 18)
            paintBadge (copy, index: 19)
        ]]
        local position, position2, position3
        local position4
        local ui2
        local v117 = ui.TopInset()
        local lobbyColumn = a3.LobbyColumn
        local v119 = if ui.Compact and lobbyColumn and lobbyColumn.Row then lobbyColumn.Row() else nil

        if v119 then
            parent2.AnchorPoint = Vector2.new(0, 0.5)
            position = UDim2.fromOffset(v119.cardX, v119.y)
            parent2.Size = UDim2.fromOffset(v119.cardW, v119.h)
            parent9.AnchorPoint = Vector2.new(0, 0)
            position2 = UDim2.fromOffset(v119.restoreX, v119.restoreY)
            parent9.Size = UDim2.fromOffset(v119.restoreW, 46)
            label.TextSize = 24
            v79.Label.TextSize = 17
            parent4.AnchorPoint = Vector2.new(0, 0.5)
            position3 = UDim2.fromOffset((v119.shopX or (v119.cardX + v119.cardW + 10)), v119.y)
            parent4.Size = UDim2.fromOffset((v119.shopW or 96), v119.h)
        elseif ui.Compact then
            parent2.AnchorPoint = Vector2.new(0, 0)
            position = UDim2.fromOffset(16, v117 + 158)
            parent2.Size = UDim2.fromOffset(254, 62)
            parent4.AnchorPoint = Vector2.new(0, 0)
            position3 = UDim2.fromOffset(16, v117 + 228)
            parent4.Size = UDim2.fromOffset(254, 62)
            parent9.AnchorPoint = Vector2.new(0, 0)
            local udim2FromOffset = UDim2.fromOffset
            local v121 = parent4.Visible and 298 or 228
            position2 = udim2FromOffset(16, v117 + v121)
            parent9.Size = UDim2.fromOffset(254, 46)
            label.TextSize = 24
            v79.Label.TextSize = 17
        else
            parent2.AnchorPoint = Vector2.new(0, 1)
            position = UDim2.new(0, 24, 1, -192)
            parent2.Size = UDim2.fromOffset(340, 70)
            parent4.AnchorPoint = Vector2.new(0, 1)
            local newUDim2 = UDim2.new
            local v123 = parent2.Visible and -270 or -192
            position3 = newUDim2(0, 24, 1, v123)
            parent4.Size = UDim2.fromOffset(340, 70)
            parent9.AnchorPoint = Vector2.new(0, 1)
            local newUDim22 = UDim2.new
            local v125 = parent4.Visible and -352 or -274
            position2 = newUDim22(0, 24, 1, v125)
            parent9.Size = UDim2.fromOffset(340, 50)
            label.TextSize = 26
            v79.Label.TextSize = 20
        end

        local v126 = v119 ~= nil

        if const uiListLayout = v41.Content:FindFirstChildOfClass("UIListLayout") then
            uiListLayout.FillDirection = if v126 then Enum.FillDirection.Vertical else Enum.FillDirection.Horizontal
            local newUDim = UDim.new
            local v129 = v126 and 0 or 8
            uiListLayout.Padding = newUDim(0, v129)
        end

        local udim2FromOffset = UDim2.fromOffset
        local v131 = v126 and 28 or 42
        local v132 = v126 and 28 or 42
        ui3.Size = udim2FromOffset(v131, v132)
        v40.Frame.Size = ui3.Size
        label2.TextSize = v126 and 17 or ui.Compact and 24 or 26
        local udim2FromOffset2 = UDim2.fromOffset
        local v134 = v126 and 18 or 28
        label2.Size = udim2FromOffset2(0, v134)
        v46.Label.TextSize = v126 and 13 or 15
        local frame = v46.Frame
        local udim2FromOffset3 = UDim2.fromOffset
        local v137 = v126 and 15 or 17
        frame.Size = udim2FromOffset3(0, v137)
        local v138 = ui.Touch and 58 or 70
        v79.Instance.Size = UDim2.new(1, -v138, 1, 0)
        v79.Instance.Position = UDim2.new(0.5, -v138 / 2, 0.5, 0)

        if not parent2.Visible and not parent4.Visible then
            parent9.AnchorPoint = parent2.AnchorPoint
            position2 = position
        end

        parent10.AnchorPoint = parent9.AnchorPoint
        local v139 = 0.5 < parent9.AnchorPoint.Y
        local v140 = ui.Compact and 48 or 60
        parent10.Size = UDim2.fromOffset(parent9.Size.X.Offset, v140)

        if parent9.Visible then
            local v141 = parent9.Size.Y.Offset + 10
            local udim2FromOffset4 = UDim2.fromOffset
            local v143 = if v139 then -v141 else v141
            position4 = position2 + udim2FromOffset4(0, v143)
        else
            position4 = position2
        end

        udim2FromOffset3 = UDim2.fromOffset
        local v144 = ui.Compact and 32 or 40
        local v145 = ui.Compact and 32 or 40
        v95.Size = udim2FromOffset3(v144, v145)
        ui8.TextSize = ui.Compact and 16 or 20
        local udim2FromOffset5 = UDim2.fromOffset
        local v147 = ui.Compact and 48 or 58
        local v148 = ui.Compact and 4 or 7
        ui8.Position = udim2FromOffset5(v147, v148)
        ui9.TextSize = ui.Compact and 12 or 14
        local v149 = UDim2.fromOffset
        local v150 = ui.Compact and 48 or 58

        if ui.Compact then
            ui2 = 25
            ui2 = ui
        else
            ui2 = 31
            ui2 = ui
        end

        ui9.Position = v149(v150, ui2)
        v149 = UDim2.new
        local v151 = ui2.Compact and 4 or 8
        parent13.Position = v149(1, -12, 0, v151)
        ui10.TextSize = ui.Compact and 20 or 24
        local newUDim2 = UDim2.new
        local v153 = ui.Compact and 20 or 26
        ui10.Position = newUDim2(1, -12, 0, v153)

        if lobbyColumn then
            lobbyColumn.Place(parent2, position)
            lobbyColumn.Place(parent4, position3)
            lobbyColumn.Place(parent9, position2)
            lobbyColumn.Place(parent10, position4)
        else
            parent2.Position = position
            parent4.Position = position3
            parent9.Position = position2
            parent10.Position = position4
        end

        paintBadge()
    end

    local function refresh()
        --[[
          name: refresh
          line: 541
          upvalues:
            paintCard (copy, index: 1)
            paintShop (copy, index: 2)
            paintRestore (copy, index: 3)
            paintSale (copy, index: 4)
            layout (copy, index: 5)
        ]]
        paintCard()
        paintShop()
        paintRestore()
        paintSale()
        layout()
    end

    paintCard()
    paintShop()
    paintRestore()
    paintSale()
    layout()
    economy.Changed:Connect(refresh)

    skins.Changed:Connect(
        function()
            --[[
              line: 551
              upvalues:
                parent4 (copy, index: 1)
                paintShop (copy, index: 2)
                layout (copy, index: 3)
            ]]
            local visible = parent4.Visible
            paintShop()

            if parent4.Visible ~= visible then
                layout()
            end
        end
    )

    SettingsStore.Changed:Connect(
        function(a156)
            --[[
              line: 558
              upvalues:
                paintShop (copy, index: 1)
            ]]
            if a156 == "shopSeen" then
                paintShop()
            end
        end
    )

    ui.LayoutChanged:Connect(refresh)
    ui.TopInsetChanged:Connect(layout)

    if a3.LobbyColumn and a3.LobbyColumn.RowChanged then
        a3.LobbyColumn.RowChanged:Connect(layout)
    end

    state.AttrChanged:Connect(
        function(a157)
            --[[
              line: 568
              upvalues:
                paintBadge (copy, index: 1)
            ]]
            if a157 == "Streak" then
                paintBadge()
            end
        end
    )

    ui.Every(
        parent,
        1,
        function()
            --[[
              line: 574
              upvalues:
                parent9 (copy, index: 1)
                economy (copy, index: 2)
                paintCard (copy, index: 3)
                paintShop (copy, index: 4)
                paintRestore (copy, index: 5)
                paintSale (copy, index: 6)
                layout (copy, index: 7)
                parent10 (copy, index: 8)
                parent8 (copy, index: 9)
                paintBadge (copy, index: 10)
            ]]
            if parent9.Visible and not economy.StreakOffer() then
                paintCard()
                paintShop()
                paintRestore()
                paintSale()
                layout()
            end

            if parent10.Visible or economy.OfferLeft() then
                local visible = parent10.Visible
                paintSale()

                if parent10.Visible ~= visible then
                    layout()
                end
            end

            if not parent8.Parent then
                paintBadge()
            end
        end
    )

    local function refreshVisible()
        --[[
          name: refreshVisible
          line: 589
          upvalues:
            parent (copy, index: 1)
            state (copy, index: 2)
            a3 (copy, index: 3)
        ]]
        local visible = not state.SeesMatch() and not a3.HudHidden
        parent.Visible = visible
    end

    local visible = not state.SeesMatch() and not a3.HudHidden
    parent.Visible = visible
    state.PlayerStateChanged:Connect(refreshVisible)
    state.WatchChanged:Connect(refreshVisible)
    a3.HudHiddenChanged:Connect(refreshVisible)

    economy.Event:Connect(
        function(a162, a163)
            --[[
              line: 597
              upvalues:
                a3 (copy, index: 1)
                v68 (ref,  index: 2)
                paintBadge (copy, index: 3)
                weaponInfo (copy, index: 4)
            ]]
            if a162 == "StreakRestored" then
                a3.Sounds.Play("Reward")
                a3.Toast(string.format("Win streak restored: 🔥 %d", (tonumber(a163.streak) or 0)), "success")

                task.defer(
                    function()
                        --[[
                          line: 601
                          upvalues:
                            v68 (ref,  index: 1)
                            paintBadge (copy, index: 2)
                        ]]
                        v68 = 0
                        paintBadge()
                    end
                )

                return
            end

            if a162 == "StreakCredit" then
                a3.Toast("Streak restore saved: it protects your next win streak", "info")
                return
            end

            if a162 == "Credit" and type(a163.item) == "string" then
                local v164

                if type(a163.target) ~= "string" then
                    v164 = a163.item
                else
                    v164 = a163.target
                end

                local number = tonumber(a163.shards)

                if v164 ~= a163.item then
                    local toast = a3.Toast
                    local stringFormat = string.format
                    local v168 = weaponInfo.Name(a163.item)
                    local v169 = not number and "its" or tostring(number)
                    toast(stringFormat("You already own the %s: %s shards went to your %s", v168, v169, weaponInfo.Name(v164)), "info")

                    return
                end

                local toast = a3.Toast
                local stringFormat = string.format
                local v172 = weaponInfo.Name(a163.item)
                local v173 = not number and "its" or tostring(number)
                toast(stringFormat("You already own the %s: %s shards went toward its next upgrade", v172, v173), "info")
            end
        end
    )

    local overlay = a3.Canvas.Overlay
    local ui13 = ui.new("Frame", {Name = "UnlockDim", BackgroundTransparency = 1, Visible = false, ZIndex = 29, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = overlay})
    local parent15 = ui.new("TextButton", {Name = "UnlockMoment", Selectable = false, Visible = false, ZIndex = 30, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.45), Size = UDim2.fromOffset(560, 320), Parent = overlay})
    local scaleObj3 = ui.GetScaleObj(parent15, "FitScale")
    ui.Panel({Name = "Card", BackgroundTransparency = 0.06, StrokeTransparency = 0.55, ZIndex = 29, Position = UDim2.fromOffset(0, 18), Size = UDim2.new(1, 0, 1, -18), StrokeColor = colors.Gold, Parent = parent15})
    local v178 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, ZIndex = 30, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 125), Size = UDim2.fromOffset(460, 400), ImageColor3 = colors.Accent, Parent = parent15})
    local v179 = ui.Image(ui.Assets.Fx.Ring, {Name = "Ring", ImageTransparency = 1, ZIndex = 31, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 125), Size = UDim2.fromOffset(120, 120), Parent = parent15})
    local ui14 = ui.new("Frame", {Name = "Icon", ZIndex = 32, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 125), Size = UDim2.fromOffset(170, 170), Parent = parent15})
    local v181 = ui.DisplayText({Name = "Title", Text = "NEW ITEM UNLOCKED", TextSize = 26, StrokeThickness = 2, ZIndex = 33, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(520, 36), TextColor3 = colors.Gold, Parent = parent15})
    local v182 = ui.DisplayText({Name = "ItemName", Text = "", TextSize = 44, StrokeThickness = 2, ZIndex = 33, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 210), Size = UDim2.fromOffset(520, 46), Parent = parent15})
    local parent16 = ui.new("TextLabel", {Name = "Sub", Text = "", RichText = true, TextSize = 16, ZIndex = 33, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 258), Size = UDim2.fromOffset(520, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent15})
    ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent16
    local parent17 = ui.new("TextLabel", {Name = "Next", Text = "", TextSize = 15, ZIndex = 33, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 284), Size = UDim2.fromOffset(520, 20), FontFace = fonts.Bold, TextColor3 = colors.TextMuted, Parent = parent15})
    ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent17
    local count = 0
    local showing2 = false

    local function hideOthers(a188)
        --[[
          name: hideOthers
          line: 727
          upvalues:
            a3 (copy, index: 1)
        ]]
        a3.SetHudHidden("Unlock", a188)

        if a3.TopbarSettings and a3.TopbarSettings.SetHidden then
            a3.TopbarSettings.SetHidden("Unlock", a188)
        end
    end

    local function setShowing(showing)
        --[[
          name: setShowing
          line: 733
          upvalues:
            showing2 (ref,  index: 1)
            a3 (copy, index: 2)
            economy (copy, index: 3)
        ]]
        if showing2 ~= showing then
            showing2 = showing
            a3.SetHudHidden("Unlock", showing)

            if a3.TopbarSettings and a3.TopbarSettings.SetHidden then
                a3.TopbarSettings.SetHidden("Unlock", showing)
            end

            economy.CelebrationChanged:Fire(showing)
        end
    end

    local v191 = false

    local function hideCelebration()
        --[[
          name: hideCelebration
          line: 741
          upvalues:
            v191 (ref,  index: 1)
            count (ref,  index: 2)
            parent15 (copy, index: 3)
            ui (copy, index: 4)
            ui13 (copy, index: 5)
            showing2 (ref,  index: 6)
            a3 (copy, index: 7)
            economy (copy, index: 8)
            weaponIcon (copy, index: 9)
            ui14 (copy, index: 10)
        ]]
        if v191 then
            return
        end

        count += 1

        if not parent15.Visible then
            return
        end

        v191 = true
        local v193 = count
        ui.FadeOut(parent15, TweenInfo.new(0.25))
        local v194 = {BackgroundTransparency = 1}
        ui.Tween(ui13, TweenInfo.new(0.25), v194)

        task.delay(
            0.27,
            function()
                --[[
                  line: 753
                  upvalues:
                    v191 (ref,  index: 1)
                    v193 (copy, index: 2)
                    count (ref,  index: 3)
                    parent15 (copy, index: 4)
                    ui13 (copy, index: 5)
                    showing2 (ref,  index: 6)
                    a3 (copy, index: 7)
                    economy (copy, index: 8)
                    ui (copy, index: 9)
                    weaponIcon (copy, index: 10)
                    ui14 (copy, index: 11)
                ]]
                v191 = false

                if v193 == count then
                    parent15.Visible = false
                    ui13.Visible = false

                    if showing2 ~= false then
                        showing2 = false
                        a3.SetHudHidden("Unlock", false)

                        if a3.TopbarSettings and a3.TopbarSettings.SetHidden then
                            a3.TopbarSettings.SetHidden("Unlock", false)
                        end

                        economy.CelebrationChanged:Fire(false)
                    end

                    ui.Unfade(parent15)
                    weaponIcon.Set(ui14, nil)
                end
            end
        )
    end

    local function showCelebration(a196)
        --[[
          name: showCelebration
          line: 764
          upvalues:
            v191 (ref,  index: 1)
            count (ref,  index: 2)
            ui (copy, index: 3)
            scaleObj3 (copy, index: 4)
            economy (copy, index: 5)
            weaponInfo (copy, index: 6)
            v182 (copy, index: 7)
            parent16 (copy, index: 8)
            parent17 (copy, index: 9)
            v178 (copy, index: 10)
            parent15 (copy, index: 11)
            showing2 (ref,  index: 12)
            a3 (copy, index: 13)
            ui13 (copy, index: 14)
            weaponIcon (copy, index: 15)
            ui14 (copy, index: 16)
            theme (copy, index: 17)
            v181 (copy, index: 18)
            v179 (copy, index: 19)
            colors (copy, index: 20)
            hideCelebration (copy, index: 21)
        ]]
        local text
        v191 = false
        count += 1
        local v198 = count
        local v199 = ui.CanvasSize()
        scaleObj3.Scale = math.min(1, (v199.X - 32) / 560, (v199.Y - 40) / 340)
        local startValue = economy.CategoryColor(a196)
        text = if const v201 = weaponInfo.Get(a196) then weaponInfo.CATEGORY_SINGULAR[v201.category] or "" else ""
        v182.Text = string.upper(weaponInfo.Name(a196))
        parent16.Text = string.format("%s  ·  EQUIP IT IN YOUR LOADOUT", string.upper(text))
        parent17.Text = "LEVEL 1  ·  SHARDS FROM DROPS LEVEL IT UP"
        v178.ImageColor3 = economy.CategoryColor(a196)
        ui.Unfade(parent15)

        if showing2 ~= true then
            showing2 = true
            a3.SetHudHidden("Unlock", true)

            if a3.TopbarSettings and a3.TopbarSettings.SetHidden then
                a3.TopbarSettings.SetHidden("Unlock", true)
            end

            economy.CelebrationChanged:Fire(true)
        end

        parent15.Visible = true
        ui13.Visible = true
        ui13.BackgroundTransparency = 1
        local v202 = {BackgroundTransparency = 0.45}
        ui.Tween(ui13, TweenInfo.new(0.3), v202)
        weaponIcon.Set(ui14, a196, {spin = true, outline = true, glow = false, outlineScale = 1.04, outlineTransparency = 0.45, outlineColor = startValue:Lerp(Color3.new(1, 1, 1), 0.5)})
        a3.Sounds.Play("Unlock")
        ui.Pop(ui14, 0.3, theme.Tween.Slam)
        ui.Pop(v181, 1.6, theme.Tween.Slam)
        ui.Enter(v182, Vector2.new(0, 16), 0.12)
        ui.Enter(parent16, Vector2.new(0, 12), 0.2)
        ui.Enter(parent17, Vector2.new(0, 12), 0.28)
        v178.ImageTransparency = 1
        local v203 = {ImageTransparency = 0.5}
        ui.Tween(v178, TweenInfo.new(0.5, Enum.EasingStyle.Quint), v203)
        v179.Size = UDim2.fromOffset(120, 120)
        v179.ImageTransparency = 0.2
        v179.ImageColor3 = colors.Accent
        ui.Tween(v179, TweenInfo.new(0.7, Enum.EasingStyle.Quint), {ImageTransparency = 1, Size = UDim2.fromOffset(520, 520)})

        task.delay(
            4.2,
            function()
                --[[
                  line: 796
                  upvalues:
                    v198 (copy, index: 1)
                    count (ref,  index: 2)
                    hideCelebration (copy, index: 3)
                ]]
                if v198 == count then
                    hideCelebration()
                end
            end
        )
    end

    parent15.Activated:Connect(hideCelebration)
    local localPlayer = game:GetService("Players").LocalPlayer
    local v205 = nil

    local function canShow()
        --[[
          name: canShow
          line: 808
          upvalues:
            localPlayer (copy, index: 1)
            a3 (copy, index: 2)
            state (copy, index: 3)
        ]]
        if localPlayer:GetAttribute("ReplayPlaying") ~= true
            and not a3.IsHudHiddenFor("Intro")
            and not a3.IsHudHiddenFor("Celebrate")
        then
            return not state.InMatch() or a3.IsHudHiddenFor("MatchEnd")
        end

        return false
    end

    local function flushPending()
        --[[
          name: flushPending
          line: 814
          upvalues:
            v205 (ref,  index: 1)
            canShow (copy, index: 2)
            showCelebration (copy, index: 3)
        ]]
        local v208 = v205

        if v208 and canShow() then
            v205 = nil
            showCelebration(v208.id)
        end
    end

    economy.Celebrate:Connect(
        function(id)
            --[[
              line: 821
              upvalues:
                v205 (ref,  index: 1)
                canShow (copy, index: 2)
                showCelebration (copy, index: 3)
            ]]
            if type(id) == "string" then
                v205 = {id = id}
                local v210 = v205

                if v210 and canShow() then
                    v205 = nil
                    showCelebration(v210.id)
                end
            end
        end
    )

    ui.Every(
        parent15,
        0.25,
        function()
            --[[
              line: 830
              upvalues:
                showing2 (ref,  index: 1)
                parent15 (copy, index: 2)
                canShow (copy, index: 3)
                hideCelebration (copy, index: 4)
                v205 (ref,  index: 5)
                showCelebration (copy, index: 6)
            ]]
            if showing2 and parent15.Visible and not canShow() then
                hideCelebration()
            end

            local v211 = v205

            if v211 and canShow() then
                v205 = nil
                showCelebration(v211.id)
            end
        end
    )

    local success2, result = pcall(
        function()
            --[[
              line: 837
              upvalues:
                a3 (copy, index: 1)
            ]]
            require(script.Parent.Parent.ContractPodium).Init(a3)
        end
    )
    if not success2 then
        warn("[UI] contract podium failed: " .. tostring(result))
    end

    a3.Debug.unlockEvent = function(a214)
        --[[
          line: 845
          upvalues:
            economy (copy, index: 1)
            v205 (ref,  index: 2)
            showing2 (ref,  index: 3)
        ]]
        local v215
        local celebrate = economy.Celebrate

        if type(a214) ~= "string" then
            v215 = "crossbow"
        else
            v215 = a214
        end

        celebrate:Fire(v215)
        local v217 = {}
        v217.pending = v205 ~= nil
        v217.showing = showing2
        return v217
    end

    a3.Debug.unlockMoment = function(a218)
        --[[
          line: 849
          upvalues:
            showCelebration (copy, index: 1)
        ]]
        local v219

        if type(a218) ~= "string" then
            v219 = "crossbow"
        else
            v219 = a218
        end

        showCelebration(v219)

        return true
    end

    a3.Debug.collectionCard = function()
        --[[
          line: 854
          upvalues:
            parent2 (copy, index: 1)
            label (copy, index: 2)
            focus (ref,  index: 3)
            economy (copy, index: 4)
            parent3 (copy, index: 5)
        ]]
        return {visible = parent2.Visible, label = label.Text, focus = focus or false, ready = economy.UpgradesReady(), badge = parent3.Visible}
    end
end

return v1