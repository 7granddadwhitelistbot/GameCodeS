local v1 = {}
local color3FromRGB = Color3.fromRGB

function v1.Init(a3)
    --[[
      name: Init
      line: 31
      upvalues:
        color3FromRGB (copy, index: 1)
    ]]
    local v4
    local v5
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
    local v19 = {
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
              line: 56
              upvalues:
                a3 (copy, index: 1)
                focus (ref,  index: 2)
            ]]
            local open = a3.MenuManager.Open
            local v21 = focus and {focus = focus} or nil
            open("Collection", v21)
        end)
    }
    local label = button(v19).Label
    label.RichText = true
    label.LineHeight = 0.92
    local parent3 = ui.new("Frame", {Name = "Ready", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = success, Visible = false, ZIndex = 6, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.15)), Parent = parent2})
    local ui2 = ui.new("TextLabel", {Name = "Count", Text = "1", TextSize = 17, ZIndex = 6, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent3})
    local scaleObj = ui.GetScaleObj(parent3, "Pulse")
    local v26 = -1

    local function paintCard()
        --[[
          name: paintCard
          line: 87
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
            v26 (ref,  index: 10)
            ui (copy, index: 11)
        ]]
        local v28
        parent2.Visible = economy.HasData()

        if not parent2.Visible then
            return
        end

        local v29 = economy.ReadyList()
        focus = v29[1]
        local count = 0
        local count2 = 0

        for _, v33 in economy.Unlocks.AllIds() do
            count2 += 1

            if economy.Owns(v33) then
                count += 1
            end
        end

        if not (0 < #v29) then
            v28 = count2 <= count and 0 < count2 and "<font size=\"14\" color=\"#BAC0CE\">EVERY ITEM FOUND</font>"
                or string.format("<font size=\"14\" color=\"#BAC0CE\">%d / %d ITEMS</font>", count, count2)
        else
            local stringFormat = string.format
            local v35 = theme.Lighten(success, 0.2):ToHex()
            local v36 = #v29 == 1 and "1 UPGRADE READY" or string.format("%d UPGRADES READY", #v29)
            v28 = stringFormat("<font size=\"14\" color=\"#%s\">%s</font>", v35, v36)
        end

        a3.Loc.Rich(label, "COLLECTION\n" .. v28)
        parent3.Visible = 0 < #v29
        ui2.Text = tostring(#v29)

        if v26 < #v29 and 0 <= v26 then
            ui.Pop(parent3, 0.6)
        end

        v26 = #v29
    end

    ui.Every(
        parent3,
        0.03333333333333333,
        function()
            --[[
              line: 118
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
    local v42 = "longnight"

    pcall(
        function()
            --[[
              line: 139
              upvalues:
                skins (copy, index: 1)
                v42 (ref,  index: 2)
            ]]
            if skins.Data.Crate("hearthfire") then
                v42 = "hearthfire"
            end
        end
    )

    local shopChest = ui.Assets.Icons.ShopChest or ""

    if shopChest == "" then
        v4 = SkinArt.Crate({Size = 42, Glow = false, Crate = skins.Data.Crate(v42), Accent = skins.CrateLook(v42).accent, Parent = ui3})
    else
        v4 = {Frame = ui.Image(shopChest, {Name = "Chest", Size = UDim2.fromOffset(42, 42), Parent = ui3})}
    end

    local v44 = ui.Button(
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
                  line: 157
                  upvalues:
                    a3 (copy, index: 1)
                    skins (copy, index: 2)
                ]]
                a3.MenuManager.Open((skins.ShopOn() and "Shop"
                    or skins.Data.CHALLENGES_ON == false and "Skins"
                    or "Challenges"))
            end)
        }
    )
    local parent5 = ui.new("Frame", {Name = "Text", AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.fromOffset(0, 0), LayoutOrder = 1, (ui.List(Enum.FillDirection.Vertical, -2, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v44.Content})
    local label2 = v44.Label
    label2.Size = UDim2.fromOffset(0, 28)
    label2.LayoutOrder = 1
    label2.Parent = parent5
    local wallet = a3.Wallet
    local parent6 = ui.new("Frame", {Name = "Wallet", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18), LayoutOrder = 2, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent5})
    local v49 = SkinArt.Amount("tickets", {Size = 15, IconSize = 18, LayoutOrder = 3, TextColor = Color3.fromRGB(255, 214, 186), Parent = parent6})
    local v50 = if wallet then wallet.Icon("tickets", 20, {LayoutOrder = 4, Parent = parent6}) else nil
    local ui4 = ui.new("TextLabel", {Name = "Tickets", AutoLocalize = false, Text = "0 / 10", TextSize = 15, LayoutOrder = 5, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent6})
    local ui5 = ui.new("TextLabel", {Name = "Done", Text = "", TextSize = 14, LayoutOrder = 3, Visible = false, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 16), FontFace = fonts.Heavy, TextColor3 = Color3.fromRGB(200, 170, 255), Parent = parent5})
    local v53 = ui.Image(ui.Assets.Icons.Trophy, {Name = "Trophy", Visible = false, Size = UDim2.fromScale(1, 1), Parent = ui3})
    local ui6 = ui.new("TextLabel", {Name = "Ready", AutoLocalize = false, Text = "", TextSize = 14, LayoutOrder = 2, Visible = false, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 17), FontFace = fonts.Heavy, TextColor3 = theme.Lighten(success, 0.2), Parent = parent5})
    local v55 = ui.Pill("1", success, {Name = "Crates", Height = 22, TextSize = 13, Transparency = 0, PadX = 8, ZIndex = 6, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 7), Parent = parent4})
    v55.Visible = false

    local textLabel = v55:FindFirstChildWhichIsA("TextLabel")
    textLabel.AutoLocalize = false
    textLabel.FontFace = fonts.Display
    local scaleObj2 = ui.GetScaleObj(v55, "Pulse")
    local v58 = if wallet then wallet.ReadyBadge("NEW", {Name = "New", ZIndex = 6, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 7), Parent = parent4}) else ui.Pill("NEW", colors.Success, {Name = "New", Height = 22, TextSize = 12, Transparency = 0, PadX = 9, ZIndex = 6, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 7), Parent = parent4})

    local function playedOnce()
        --[[
          name: playedOnce
          line: 207
          upvalues:
            state (copy, index: 1)
        ]]
        local stats

        if state.Mock then
            return true
        end

        local profile = state.Profile

        if type(profile) ~= "table" then
            stats = nil
        else
            stats = profile.stats
        end

        return type(stats) == "table" and 0 < (tonumber(stats.matches) or 0)
    end

    local v62 = false

    local function shopSeen()
        --[[
          name: shopSeen
          line: 216
          upvalues:
            SettingsStore (copy, index: 1)
        ]]
        return 1 <= (tonumber(SettingsStore.Get("shopSeen")) or 0)
    end

    function a3.SeenShop()
        --[[
          name: SeenShop
          line: 220
          upvalues:
            SettingsStore (copy, index: 1)
            v58 (copy, index: 2)
        ]]
        if not (1 <= (tonumber(SettingsStore.Get("shopSeen")) or 0)) then
            SettingsStore.Set("shopSeen", 1, true)
        end

        v58.Visible = false
    end

    local v64 = -1

    local function paintShop()
        --[[
          name: paintShop
          line: 227
          upvalues:
            parent4 (copy, index: 1)
            skins (copy, index: 2)
            label2 (copy, index: 3)
            parent6 (copy, index: 4)
            ui5 (copy, index: 5)
            v53 (copy, index: 6)
            v4 (copy, index: 7)
            v58 (copy, index: 8)
            v55 (copy, index: 9)
            ui6 (copy, index: 10)
            v49 (copy, index: 11)
            v64 (ref,  index: 12)
            ui (copy, index: 13)
            state (copy, index: 14)
            SettingsStore (copy, index: 15)
            v50 (copy, index: 16)
            ui4 (copy, index: 17)
            a3 (copy, index: 18)
            v62 (ref,  index: 19)
            textLabel (copy, index: 20)
        ]]
        parent4.Visible = skins.HasData()

        if not parent4.Visible then
            return
        end

        local challengesOn = not skins.ShopOn() and skins.Data.CHALLENGES_ON ~= false
        label2.Text = challengesOn and "CHALLENGES" or "SHOP"
        parent6.Visible = not challengesOn
        ui5.Visible = challengesOn
        v53.Visible = challengesOn
        v4.Frame.Visible = not challengesOn

        if challengesOn then
            local count = 0

            for _, challenge in skins.Data.CHALLENGES do
                if skins.ChallengeDone(challenge.id) then
                    count += 1
                end
            end

            ui5.Text = string.format("%d / %d DONE", count, #skins.Data.CHALLENGES)
            v58.Visible = false
            v55.Visible = false
            ui6.Visible = false

            return
        end

        local v70
        local position
        local v72 = skins.ShownTickets()
        v49.Set(v72)

        if 0 <= v64 and v64 < v72 then
            ui.Bump(v49.Frame, 0.18)
        end

        v64 = v72
        local v73 = skins.CratePrice("longnight")
        local v74 = not (0 < v73) and 0 or math.floor(v72 / v73)

        if state.Mock then
            v70 = true
        else
            local stats
            local profile = state.Profile

            if type(profile) ~= "table" then
                stats = nil
            else
                stats = profile.stats
            end

            v70 = type(stats) == "table" and 0 < (tonumber(stats.matches) or 0)
        end

        local v77 = 1 <= (tonumber(SettingsStore.Get("shopSeen")) or 0)
        local visible = 0 < v74 and v70
        ui6.Visible = visible
        parent6.Visible = not visible
        v49.Frame.Visible = v50 == nil
        ui4.Text = string.format("%d / %d", v72, (math.max(v73, 1)))
        ui6.Text = a3.Loc.T(string.format("%d READY", v74))
        v58.Visible = not v77 and v70
        v58.AnchorPoint = Vector2.new(1, 0)

        if v62 then
            position = UDim2.new(1, 4, 0, -7)
        else
            position = UDim2.new(1, -8, 0, 7)
        end

        v58.Position = position
        v55.Visible = false
        textLabel.Text = 9 < v74 and "9+" or tostring(v74)
    end

    ui.Every(
        v55,
        0.03333333333333333,
        function()
            --[[
              line: 278
              upvalues:
                v55 (copy, index: 1)
                parent4 (copy, index: 2)
                scaleObj2 (copy, index: 3)
            ]]
            if v55.Visible and parent4.Visible then
                scaleObj2.Scale = (((math.sin(os.clock() * 3.6) * 0.5) + 0.5) * 0.08) + 1
            end
        end
    )

    local parent7 = ui.new("Frame", {Name = "Quests", Visible = false, Size = UDim2.fromOffset(340, 70), Parent = parent})
    local ui7 = ui.new("Frame", {Name = "Icon", Size = UDim2.fromOffset(42, 42)})
    local questScroll = ui.Assets.Icons.QuestScroll

    if type(questScroll) == "string" and questScroll ~= "" then
        ui.Image(questScroll, {Name = "Art", Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = ui7})
    elseif wallet then
        wallet.Icon("tickets", 42, {Parent = ui7}).Size = UDim2.fromScale(1, 1)
    end

    local spinReady = false

    local v83 = ui.Button(
        {
            Name = "Button",
            Text = "QUESTS",
            TextSize = 26,
            Style = "Dark",
            Gap = 8,
            Size = UDim2.fromScale(1, 1),
            Icon = ui7,
            Parent = parent7,
            OnClick = (function()
                --[[
                  name: OnClick
                  line: 314
                  upvalues:
                    a3 (copy, index: 1)
                    spinReady (ref,  index: 2)
                ]]
                local open = a3.MenuManager.Open
                local v85 = spinReady and "Wheel" or "Quests"
                open(v85)
            end)
        }
    )

    local parent8 = ui.new("Frame", {Name = "Text", AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.fromOffset(0, 0), LayoutOrder = 1, (ui.List(Enum.FillDirection.Vertical, -2, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v83.Content})
    local label3 = v83.Label
    label3.Size = UDim2.fromOffset(0, 28)
    label3.LayoutOrder = 1
    label3.Parent = parent8
    local ui8 = ui.new("TextLabel", {Name = "Sub", AutoLocalize = false, Text = "0 / 3 TODAY", TextSize = 14, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 17), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent8})
    local v89 = if wallet then wallet.ReadyBadge("1 READY", {Name = "Ready", ZIndex = 6, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 7), Parent = parent7}) else ui.Pill("1 READY", colors.Success, {Name = "Ready", Height = 22, TextSize = 12, Transparency = 0, PadX = 9, ZIndex = 6, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 7), Parent = parent7})
    local textLabel2 = v89:FindFirstChildWhichIsA("TextLabel", true)
    textLabel2.AutoLocalize = false
    v89.Visible = false
    local color3 = Color3.fromRGB(246, 196, 69)
    local v92 = ui.Pill("SPIN", color3, {Name = "Spin", Height = 22, TextSize = 12, Transparency = 0, PadX = 9, ZIndex = 6, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 7), Parent = parent7})

    if const textLabel3 = v92:FindFirstChildWhichIsA("TextLabel", true) then
        textLabel3.TextColor3 = colors.TextDark
    end

    v92.Visible = false
    local scaleObj3 = ui.GetScaleObj(v89, "Pulse")
    local scaleObj4 = ui.GetScaleObj(v92, "Pulse")

    local function dailySummary()
        --[[
          name: dailySummary
          line: 345
          upvalues:
            wallet (copy, index: 1)
        ]]
        if wallet and type(wallet.DailySummary) == "function" then
            local success, result = pcall(wallet.DailySummary)

            if success and type(result) == "table" then
                return {done = tonumber(result.done) or 0, total = tonumber(result.total) or 0, ready = tonumber(result.ready)
                    or 0, spinReady = result.spinReady == true}
            end
        end

        local count = 0
        local count2 = 0

        for _, v102 in wallet.Daily() do
            count2 += 1

            if v102.done then
                count += 1
            end
        end

        local v103 = {done = count, total = count2, ready = wallet.Claimable()}
        local spinReady = 0 < wallet.Spins()
        v103.spinReady = spinReady

        return v103
    end

    local function paintQuests()
        --[[
          name: paintQuests
          line: 361
          upvalues:
            parent7 (copy, index: 1)
            wallet (copy, index: 2)
            state (copy, index: 3)
            dailySummary (copy, index: 4)
            ui8 (copy, index: 5)
            a3 (copy, index: 6)
            theme (copy, index: 7)
            success (copy, index: 8)
            colors (copy, index: 9)
            v89 (copy, index: 10)
            textLabel2 (copy, index: 11)
            v92 (copy, index: 12)
            spinReady (ref,  index: 13)
            v62 (ref,  index: 14)
        ]]
        local visible = parent7.Visible
        local visible2 = false

        if wallet ~= nil then
            visible2 = wallet.HasData()

            if visible2 then
                if state.Mock then
                    visible2 = true
                else
                    local stats
                    local profile = state.Profile

                    if type(profile) ~= "table" then
                        stats = nil
                    else
                        stats = profile.stats
                    end

                    visible2 = type(stats) == "table" and 0 < (tonumber(stats.matches) or 0)
                end
            end
        end

        parent7.Visible = visible2

        if parent7.Visible then
            local v110 = dailySummary()
            ui8.Text = a3.Loc.T(string.format("%d / %d TODAY", v110.done, v110.total))
            ui8.TextColor3 = if 0 < v110.total and v110.total <= v110.done then theme.Lighten(success, 0.2) else colors.TextDim
            v89.Visible = 0 < v110.ready
            textLabel2.Text = a3.Loc.T(string.format("%d READY", v110.ready))
            v92.Visible = v110.ready <= 0 and v110.spinReady
            spinReady = v110.ready <= 0 and v110.spinReady

            for _, v112 in {v89, v92} do
                v112.Position = if v62 then UDim2.new(1, 4, 0, -7) else UDim2.new(1, -8, 0, 7)
            end
        end

        local v113 = parent7.Visible ~= visible
        return v113
    end

    ui.Every(
        parent7,
        0.03333333333333333,
        function()
            --[[
              line: 379
              upvalues:
                parent7 (copy, index: 1)
                v89 (copy, index: 2)
                v92 (copy, index: 3)
                scaleObj3 (copy, index: 4)
                scaleObj4 (copy, index: 5)
            ]]
            if parent7.Visible and (v89.Visible or v92.Visible) then
                local scale = ((math.sin(os.clock() * 3.6) * 0.5) + 0.5) * 0.08 + 1
                scaleObj3.Scale = scale
                scaleObj4.Scale = scale
            end
        end
    )

    local parent9 = ui.new("Frame", {Name = "StreakBadge", Size = UDim2.fromScale(1, 1), BackgroundColor3 = theme.Colors.Inset, BackgroundTransparency = 0.15, Visible = false, ZIndex = 3, ui.Corner(theme.Radius.Pill), ui.Stroke(color3FromRGB(255, 150, 60), 1, 0.45), ui.List(Enum.FillDirection.Horizontal, 3, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)})
    ui.Image(ui.Assets.Icons.Fire, {Name = "Flame", LayoutOrder = 1, ZIndex = 3, Size = UDim2.fromOffset(17, 17), Parent = parent9})
    local ui9 = ui.new("TextLabel", {Name = "Streak", Text = "0", TextSize = 16, LayoutOrder = 2, ZIndex = 3, Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Display, TextColor3 = color3FromRGB(255, 196, 120), Parent = parent9})
    local v117 = -1

    local function streakNow()
        --[[
          name: streakNow
          line: 413
          upvalues:
            state (copy, index: 1)
        ]]
        local v119 = state.Get("Streak")

        if type(v119) ~= "number" then
            local stats = state.Profile.stats
            v119 = type(stats) == "table" and stats.streak or 0
        end

        return (math.max(0, (math.floor(v119))))
    end

    local function paintBadge()
        --[[
          name: paintBadge
          line: 421
          upvalues:
            a3 (copy, index: 1)
            parent9 (copy, index: 2)
            state (copy, index: 3)
            ui9 (copy, index: 4)
            v117 (ref,  index: 5)
            ui (copy, index: 6)
        ]]
        local streakSlot = a3.LobbyHud and a3.LobbyHud.StreakSlot
        if not streakSlot then
            return
        end

        if parent9.Parent ~= streakSlot then
            parent9.Parent = streakSlot
        end

        local v123 = state.Get("Streak")

        if type(v123) ~= "number" then
            local stats = state.Profile.stats
            v123 = type(stats) == "table" and stats.streak or 0
        end

        local v125 = math.max(0, (math.floor(v123)))
        local visible = 2 <= v125
        parent9.Visible = visible
        ui9.Text = tostring(v125)

        if visible and 0 <= v117 and v117 < v125 then
            ui.Pop(parent9, 1.4)
        end

        v117 = v125
    end

    local parent10 = ui.new("Frame", {Name = "StreakRestore", Visible = false, Size = UDim2.fromOffset(340, 50), Parent = parent})
    local v128 = ui.Button({Name = "Restore", Text = "RESTORE", TextSize = 20, Style = "Dark", Radius = 12, Size = UDim2.new(1, -58, 1, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, -29, 0.5, 0), Icon = ui.Image(ui.Assets.Icons.Fire, {Size = UDim2.fromOffset(26, 26)}), Parent = parent10})
    v128.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
    v128.Instance.Position = UDim2.new(0.5, -29, 0.5, 0)
    v128.Label.RichText = true
    local v129 = ui.Pill("", colors.SuccessDark, {Name = "Price", Height = 26, TextSize = 15, LayoutOrder = 3, Transparency = 0})
    v129.Parent = v128.Content
    local v130 = ui.IconButton({Name = "Dismiss", IconName = "cross", IconScale = 0.36, Transparency = 0.35, Sound = "Close", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, -1), Size = UDim2.fromOffset(42, 42), Color = colors.Raised, Parent = parent10})
    local v131 = nil

    local function paintRestore()
        --[[
          name: paintRestore
          line: 476
          upvalues:
            economy (copy, index: 1)
            v131 (ref,  index: 2)
            parent10 (copy, index: 3)
            v128 (copy, index: 4)
            v129 (copy, index: 5)
        ]]
        local text
        local v134 = economy.StreakOffer()
        local visible = v134 ~= false and v131 ~= v134.expiresAt
        parent10.Visible = visible

        if not visible then
            return
        end

        local v136 = economy.Pending(v134.key)

        if v136 then
            text = "RESTORING…"
        else
            text = string.format("RESTORE <font color=\"#FFC478\">%d</font>", v134.lost)
        end

        v128:SetText(text)
        v129.Visible = not v136
        v129:FindFirstChild("Text").Text = economy.PriceText(v134.key)
        v128:SetEnabled(not v136)
    end

    v128.Activated:Connect(
        function()
            --[[
              line: 489
              upvalues:
                economy (copy, index: 1)
            ]]
            if const v137 = economy.StreakOffer() then
                economy.Buy(v137.key)
            end
        end
    )

    v130.Activated:Connect(
        function()
            --[[
              line: 495
              upvalues:
                economy (copy, index: 1)
                v131 (ref,  index: 2)
                paintRestore (copy, index: 3)
            ]]
            v131 = if const v138 = economy.StreakOffer() then v138.expiresAt else nil
            paintRestore()
        end
    )

    local backgroundColor3 = color3FromRGB(245, 52, 64)
    local parent11 = ui.new("Frame", {Name = "GoldenOffer", Visible = false, Size = UDim2.fromOffset(340, 60), Parent = parent})
    local parent12 = ui.new("Frame", {Name = "Body", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = parent11})
    local parent13 = ui.new("TextButton", {Name = "Button", Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, ui.Corner(12), ui.Gradient(color3FromRGB(178, 106, 14), color3FromRGB(98, 52, 6), 90), (ui.Stroke(color3FromRGB(255, 204, 90), 2, 0.15)), Parent = parent12})
    local ui10 = ui.new("Frame", {Name = "Sweep", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(-0.4, 0.5), Size = UDim2.new(0, 70, 2, 0), Rotation = 20, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, (ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.72), NumberSequenceKeypoint.new(1, 1)}))), Parent = parent13})
    local v144 = ui.Image

    if (ui.Assets.Icons.ItemShards or "") == "" then
        v5 = ui.Assets.Icons.CollectionGem or ui.Assets.Fx.Gem
    else
        v5 = ui.Assets.Icons.ItemShards
    end

    v144 = v144(v5, {Name = "Icon", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(40, 40), ScaleType = Enum.ScaleType.Fit, Parent = parent13})
    local ui11 = ui.new("TextLabel", {Name = "Title", Text = "GOLDEN DROP", FontFace = fonts.Heavy, TextSize = 20, TextColor3 = color3FromRGB(255, 226, 150), TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(58, 7), Size = UDim2.new(1, -150, 0, 24), (ui.TextStroke(color3FromRGB(70, 36, 2), 1.5, 0.3)), Parent = parent13})
    local ui12 = ui.new("TextLabel", {Name = "Left", Text = "", RichText = true, TextSize = 14, FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(58, 31), Size = UDim2.new(1, -150, 0, 20), Parent = parent13})
    local parent14 = ui.new("TextLabel", {Name = "Was", Text = "", RichText = true, TextSize = 14, FontFace = fonts.Heavy, TextColor3 = color3FromRGB(236, 206, 150), TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 8), Size = UDim2.fromOffset(90, 18), Parent = parent13})
    local ui13 = ui.new("TextLabel", {Name = "Now", Text = "", FontFace = fonts.Display, TextSize = 24, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 26), Size = UDim2.fromOffset(90, 26), (ui.TextStroke(color3FromRGB(70, 36, 2), 1.5, 0.3)), Parent = parent13})
    local parent15 = ui.Pill("", backgroundColor3, {Name = "Tag", Height = 28, TextSize = 16, Transparency = 0, PadX = 9, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 16, 0, 2)})
    parent15.Rotation = -10
    parent15.Parent = parent12
    ui.new("Frame", {Name = "Slash", Rotation = -14, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -22, 0.5, 0), Size = UDim2.fromOffset(46, 2), BackgroundColor3 = backgroundColor3, Parent = parent14})
    local ui14 = ui.new("UIScale", {Parent = parent12})
    local ui15 = ui.new("UIScale", {Parent = parent15})

    parent13.MouseEnter:Connect(
        function()
            --[[
              line: 549
              upvalues:
                ui (copy, index: 1)
                ui14 (copy, index: 2)
                theme (copy, index: 3)
            ]]
            if not ui.Touch then
                ui.Tween(ui14, theme.Tween.Fast, {Scale = 1.03})
            end
        end
    )

    parent13.MouseLeave:Connect(
        function()
            --[[
              line: 554
              upvalues:
                ui (copy, index: 1)
                ui14 (copy, index: 2)
                theme (copy, index: 3)
            ]]
            ui.Tween(ui14, theme.Tween.Fast, {Scale = 1})
        end
    )

    parent13.Activated:Connect(
        function()
            --[[
              line: 557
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
          line: 561
          upvalues:
            economy (copy, index: 1)
            parent11 (copy, index: 2)
            a3 (copy, index: 3)
            ui12 (copy, index: 4)
            parent14 (copy, index: 5)
            ui13 (copy, index: 6)
            parent15 (copy, index: 7)
        ]]
        local v153 = economy.GoldenOffer()
        local v154 = economy.OfferLeft()
        local visible = v153 ~= false and v153.state == "active" and v154 ~= nil
        parent11.Visible = visible

        if not visible then
            return
        end

        a3.Loc.Rich(ui12, string.format("<font color=\"#FFB4B8\">ENDS IN</font>  %s", economy.FormatLeft(v154)))
        local v156 = economy.Price("drop_golden")
        local v157 = economy.Price(v153.key)
        parent14.Text = not v156 and "" or string.format("<s>%s %d</s>", economy.ROBUX, v156)
        ui13.Text = if v157 then string.format("%s %d", economy.ROBUX, v157) else economy.ROBUX .. " …"
        local v158 = economy.OfferDiscount()
        parent15.Visible = v158 ~= nil

        if v158 then
            parent15:FindFirstChild("Text").Text = string.format("-%d%%", v158)
        end
    end

    task.spawn(
        function()
            --[[
              line: 581
              upvalues:
                parent (copy, index: 1)
                parent11 (copy, index: 2)
                ui10 (copy, index: 3)
                ui (copy, index: 4)
                ui15 (copy, index: 5)
            ]]
            while parent.Parent do
                task.wait(3.2)

                if parent11.Visible and parent.Visible then
                    ui10.Position = UDim2.fromScale(-0.4, 0.5)
                    ui.Tween(ui10, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Position = UDim2.fromScale(1.4, 0.5)})

                    task.delay(
                        0.45,
                        function()
                            --[[
                              line: 588
                              upvalues:
                                ui15 (copy, index: 1)
                                ui (copy, index: 2)
                            ]]
                            ui15.Scale = 1.18
                            local v159 = {Scale = 1}
                            ui.Tween(ui15, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), v159)
                        end
                    )
                end
            end
        end
    )

    local function phoneQuestsHome()
        --[[
          name: phoneQuestsHome
          line: 598
          upvalues:
            a3 (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local v161
        local seasonButton = a3.SeasonButton

        if seasonButton and seasonButton.Visible then
            v161 = seasonButton.Position.Y.Offset + seasonButton.Size.Y.Offset + 8
        elseif type(a3.LobbyColumnTop) ~= "function" then
            v161 = (ui.TopInset() + 160) + 108 + 8
        else
            v161 = a3.LobbyColumnTop()
        end

        return UDim2.new(1, -16, 0, v161)
    end

    local v163 = false

    local function layout()
        --[[
          name: layout
          line: 612
          upvalues:
            ui (copy, index: 1)
            a3 (copy, index: 2)
            parent2 (copy, index: 3)
            parent10 (copy, index: 4)
            label (copy, index: 5)
            v128 (copy, index: 6)
            parent4 (copy, index: 7)
            parent7 (copy, index: 8)
            phoneQuestsHome (copy, index: 9)
            v62 (ref,  index: 10)
            v163 (ref,  index: 11)
            v44 (copy, index: 12)
            ui3 (copy, index: 13)
            v4 (copy, index: 14)
            label2 (copy, index: 15)
            v49 (copy, index: 16)
            ui4 (copy, index: 17)
            v50 (copy, index: 18)
            ui6 (copy, index: 19)
            paintShop (copy, index: 20)
            v83 (copy, index: 21)
            ui7 (copy, index: 22)
            label3 (copy, index: 23)
            ui8 (copy, index: 24)
            paintQuests (copy, index: 25)
            parent11 (copy, index: 26)
            v144 (copy, index: 27)
            ui11 (copy, index: 28)
            ui12 (copy, index: 29)
            parent14 (copy, index: 30)
            ui13 (copy, index: 31)
            paintBadge (copy, index: 32)
        ]]
        local position, position2, position3, position4
        local position5
        local v170 = ui.TopInset()
        local visible = false
        local lobbyColumn = a3.LobbyColumn
        local v173 = if ui.Compact and lobbyColumn and lobbyColumn.Row then lobbyColumn.Row() else nil

        if v173 then
            parent2.AnchorPoint = Vector2.new(0, 0.5)
            position = UDim2.fromOffset(v173.cardX, v173.y)
            parent2.Size = UDim2.fromOffset(v173.cardW, v173.h)
            parent10.AnchorPoint = Vector2.new(0, 0)
            position2 = UDim2.fromOffset(v173.restoreX, v173.restoreY)
            parent10.Size = UDim2.fromOffset(v173.restoreW, 46)
            label.TextSize = 24
            v128.Label.TextSize = 17
            parent4.AnchorPoint = Vector2.new(0, 0.5)
            position3 = UDim2.fromOffset((v173.shopX or (v173.cardX + v173.cardW + 10)), v173.y)
            parent4.Size = UDim2.fromOffset((v173.shopW or 96), v173.h)
            parent7.AnchorPoint = Vector2.new(1, 0)
            position4 = phoneQuestsHome()
            parent7.Size = UDim2.fromOffset(240, 56)
        elseif ui.Compact then
            parent2.AnchorPoint = Vector2.new(0, 0)
            position = UDim2.fromOffset(16, v170 + 158)
            parent2.Size = UDim2.fromOffset(254, 62)
            parent4.AnchorPoint = Vector2.new(0, 0)
            position3 = UDim2.fromOffset(16, v170 + 228)
            parent4.Size = UDim2.fromOffset(254, 62)
            parent7.AnchorPoint = Vector2.new(0, 0)
            local udim2FromOffset = UDim2.fromOffset
            local v175 = parent4.Visible and 298 or 228
            position4 = udim2FromOffset(16, v170 + v175)
            parent7.Size = UDim2.fromOffset(254, 62)
            parent10.AnchorPoint = Vector2.new(0, 0)
            local udim2FromOffset2 = UDim2.fromOffset
            local v177 = v170 + 228
            local v178 = parent4.Visible and 70 or 0
            local v179 = v177 + v178
            local v180 = parent7.Visible and 70 or 0
            position2 = udim2FromOffset2(16, v179 + v180)
            parent10.Size = UDim2.fromOffset(254, 46)
            label.TextSize = 24
            v128.Label.TextSize = 17
        else
            local v181 = -192
            parent2.AnchorPoint = Vector2.new(0, 1)
            position = UDim2.new(0, 24, 1, v181)
            parent2.Size = UDim2.fromOffset(340, 70)

            if parent2.Visible then
                v181 -= 78
            end

            local visible2 = parent4.Visible and parent7.Visible
            parent7.AnchorPoint = Vector2.new(0, 1)
            parent4.AnchorPoint = Vector2.new(0, 1)

            if visible2 then
                position3 = UDim2.new(0, 24, 1, v181)
                parent4.Size = UDim2.fromOffset(166, 70)
                position4 = UDim2.new(0, 198, 1, v181)
                parent7.Size = UDim2.fromOffset(166, 70)
                v181 -= 78
            else
                position4 = UDim2.new(0, 24, 1, v181)
                parent7.Size = UDim2.fromOffset(340, 70)

                if parent7.Visible then
                    v181 -= 78
                end

                position3 = UDim2.new(0, 24, 1, v181)
                parent4.Size = UDim2.fromOffset(340, 70)

                if parent4.Visible then
                    v181 -= 78
                end
            end

            parent10.AnchorPoint = Vector2.new(0, 1)
            position2 = UDim2.new(0, 24, 1, v181 - 4)
            parent10.Size = UDim2.fromOffset(340, 50)
            label.TextSize = 26
            v128.Label.TextSize = 20
            visible = visible2
        end

        local v183 = v173 ~= nil
        v62 = v183 or visible
        v163 = v183
        local v184 = visible and not v183

        if const uiListLayout = v44.Content:FindFirstChildOfClass("UIListLayout") then
            uiListLayout.FillDirection = Enum.FillDirection.Horizontal
            local newUDim = UDim.new
            local v187 = v183 and 6 or 8
            uiListLayout.Padding = newUDim(0, v187)
        end

        local v188 = v183 and 32 or v184 and 38 or 42
        ui3.Size = UDim2.fromOffset(v188, v188)
        v4.Frame.Size = ui3.Size
        label2.TextSize = v183 and 22 or v184 and 22 or ui.Compact and 24 or 26
        local udim2FromOffset = UDim2.fromOffset
        local v190 = v183 and 24 or 28
        label2.Size = udim2FromOffset(0, v190)
        v49.Label.TextSize = v183 and 13 or 15
        ui4.TextSize = v183 and 14 or 15

        if v50 then
            local udim2FromOffset3 = UDim2.fromOffset
            local v192 = v183 and 18 or 20
            local v193 = v183 and 18 or 20
            v50.Size = udim2FromOffset3(v192, v193)
        end

        v49.Frame.Size = UDim2.fromOffset(0, 18)
        ui6.TextSize = v183 and 13 or 14
        local udim2FromOffset4 = UDim2.fromOffset
        local v195 = v183 and 15 or 17
        ui6.Size = udim2FromOffset4(0, v195)
        paintShop()

        if const uiListLayout2 = v83.Content:FindFirstChildOfClass("UIListLayout") then
            uiListLayout2.FillDirection = Enum.FillDirection.Horizontal
            local newUDim = UDim.new
            local v198 = v183 and 6 or 8
            uiListLayout2.Padding = newUDim(0, v198)
        end

        ui7.Size = ui3.Size
        label3.TextSize = label2.TextSize
        label3.Size = label2.Size
        ui8.TextSize = 14
        local udim2FromOffset5 = UDim2.fromOffset
        local v200 = v183 and 16 or 17
        ui8.Size = udim2FromOffset5(0, v200)
        paintQuests()
        local v201 = ui.Touch and 58 or 70
        v128.Instance.Size = UDim2.new(1, -v201, 1, 0)
        v128.Instance.Position = UDim2.new(0.5, -v201 / 2, 0.5, 0)

        if not parent2.Visible and not parent4.Visible then
            parent10.AnchorPoint = parent2.AnchorPoint
            position2 = position
        end

        parent11.AnchorPoint = parent10.AnchorPoint
        local v202 = 0.5 < parent10.AnchorPoint.Y
        local v203 = ui.Compact and 48 or 60
        parent11.Size = UDim2.fromOffset(parent10.Size.X.Offset, v203)

        if parent10.Visible then
            local v204 = parent10.Size.Y.Offset + 10
            local udim2FromOffset6 = UDim2.fromOffset
            local v206 = if v202 then -v204 else v204
            position5 = position2 + udim2FromOffset6(0, v206)
        else
            position5 = position2
        end

        udim2FromOffset5 = UDim2.fromOffset
        local v207 = ui.Compact and 32 or 40
        local v208 = ui.Compact and 32 or 40
        v144.Size = udim2FromOffset5(v207, v208)
        ui11.TextSize = ui.Compact and 16 or 20
        local udim2FromOffset7 = UDim2.fromOffset
        local v210 = ui.Compact and 48 or 58
        local v211 = ui.Compact and 4 or 7
        ui11.Position = udim2FromOffset7(v210, v211)
        ui12.TextSize = ui.Compact and 12 or 14
        local v212 = UDim2.fromOffset
        local v213 = ui.Compact and 48 or 58
        local v214 = ui.Compact and 25 or 31
        ui12.Position = v212(v213, v214)
        v212 = UDim2.new
        local v215 = ui.Compact and 4 or 8
        parent14.Position = v212(1, -12, 0, v215)
        ui13.TextSize = ui.Compact and 20 or 24
        local newUDim2 = UDim2.new
        local v217 = ui.Compact and 20 or 26
        ui13.Position = newUDim2(1, -12, 0, v217)

        if lobbyColumn then
            lobbyColumn.Place(parent2, position)
            lobbyColumn.Place(parent4, position3)
            lobbyColumn.Place(parent7, position4)
            lobbyColumn.Place(parent10, position2)
            lobbyColumn.Place(parent11, position5)
        else
            parent2.Position = position
            parent4.Position = position3
            parent7.Position = position4
            parent10.Position = position2
            parent11.Position = position5
        end

        paintBadge()
    end

    task.defer(
        function()
            --[[
              line: 775
              upvalues:
                a3 (copy, index: 1)
                v163 (ref,  index: 2)
                parent7 (copy, index: 3)
                phoneQuestsHome (copy, index: 4)
            ]]
            local seasonButton = a3.SeasonButton
            if not seasonButton then
                return
            end

            local function follow()
                --[[
                  name: follow
                  line: 780
                  upvalues:
                    v163 (ref,  index: 1)
                    a3 (copy, index: 2)
                    parent7 (copy, index: 3)
                    phoneQuestsHome (copy, index: 4)
                ]]
                if v163 then
                    if const lobbyColumn = a3.LobbyColumn then
                        lobbyColumn.Place(parent7, phoneQuestsHome())
                    else
                        parent7.Position = phoneQuestsHome()
                    end
                end
            end

            seasonButton:GetPropertyChangedSignal("Position"):Connect(follow)
            seasonButton:GetPropertyChangedSignal("Visible"):Connect(follow)
        end
    )

    local function refresh()
        --[[
          name: refresh
          line: 794
          upvalues:
            paintCard (copy, index: 1)
            paintShop (copy, index: 2)
            paintQuests (copy, index: 3)
            paintRestore (copy, index: 4)
            paintSale (copy, index: 5)
            layout (copy, index: 6)
        ]]
        paintCard()
        paintShop()
        paintQuests()
        paintRestore()
        paintSale()
        layout()
    end

    paintCard()
    paintShop()
    paintQuests()
    paintRestore()
    paintSale()
    layout()
    economy.Changed:Connect(refresh)

    skins.Changed:Connect(
        function()
            --[[
              line: 805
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
        function(a223)
            --[[
              line: 812
              upvalues:
                paintShop (copy, index: 1)
            ]]
            if a223 == "shopSeen" then
                paintShop()
            end
        end
    )

    state.ProfileChanged:Connect(paintShop)

    if wallet then
        wallet.Changed:Connect(
            function()
                --[[
                  line: 819
                  upvalues:
                    paintShop (copy, index: 1)
                    paintQuests (copy, index: 2)
                    layout (copy, index: 3)
                ]]
                paintShop()

                if paintQuests() then
                    layout()
                end
            end
        )
    end

    state.ProfileChanged:Connect(
        function()
            --[[
              line: 826
              upvalues:
                paintQuests (copy, index: 1)
                layout (copy, index: 2)
            ]]
            if paintQuests() then
                layout()
            end
        end
    )

    ui.LayoutChanged:Connect(refresh)
    ui.TopInsetChanged:Connect(layout)

    if a3.LobbyColumn and a3.LobbyColumn.RowChanged then
        a3.LobbyColumn.RowChanged:Connect(layout)
    end

    state.AttrChanged:Connect(
        function(a224)
            --[[
              line: 836
              upvalues:
                paintBadge (copy, index: 1)
            ]]
            if a224 == "Streak" then
                paintBadge()
            end
        end
    )

    ui.Every(
        parent,
        1,
        function()
            --[[
              line: 842
              upvalues:
                parent10 (copy, index: 1)
                economy (copy, index: 2)
                paintCard (copy, index: 3)
                paintShop (copy, index: 4)
                paintQuests (copy, index: 5)
                paintRestore (copy, index: 6)
                paintSale (copy, index: 7)
                layout (copy, index: 8)
                parent11 (copy, index: 9)
                parent9 (copy, index: 10)
                paintBadge (copy, index: 11)
            ]]
            if parent10.Visible and not economy.StreakOffer() then
                paintCard()
                paintShop()
                paintQuests()
                paintRestore()
                paintSale()
                layout()
            end

            if parent11.Visible or economy.OfferLeft() then
                local visible = parent11.Visible
                paintSale()

                if parent11.Visible ~= visible then
                    layout()
                end
            end

            if not parent9.Parent then
                paintBadge()
            end
        end
    )

    local function refreshVisible()
        --[[
          name: refreshVisible
          line: 857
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
        function(a229, a230)
            --[[
              line: 865
              upvalues:
                a3 (copy, index: 1)
                v117 (ref,  index: 2)
                paintBadge (copy, index: 3)
                weaponInfo (copy, index: 4)
            ]]
            if a229 == "StreakRestored" then
                a3.Sounds.Play("Reward")
                a3.Toast(string.format("Win streak restored: 🔥 %d", (tonumber(a230.streak) or 0)), "success")

                task.defer(
                    function()
                        --[[
                          line: 869
                          upvalues:
                            v117 (ref,  index: 1)
                            paintBadge (copy, index: 2)
                        ]]
                        v117 = 0
                        paintBadge()
                    end
                )

                return
            end

            if a229 == "StreakCredit" then
                a3.Toast("Streak restore saved: it protects your next win streak", "info")
                return
            end

            if a229 == "Credit" and type(a230.item) == "string" then
                local v231

                if type(a230.target) ~= "string" then
                    v231 = a230.item
                else
                    v231 = a230.target
                end

                local number = tonumber(a230.shards)

                if v231 ~= a230.item then
                    local toast = a3.Toast
                    local stringFormat = string.format
                    local v235 = weaponInfo.Name(a230.item)
                    local v236 = not number and "its" or tostring(number)
                    toast(stringFormat("You already own the %s: %s shards went to your %s", v235, v236, weaponInfo.Name(v231)), "info")

                    return
                end

                local toast = a3.Toast
                local stringFormat = string.format
                local v239 = weaponInfo.Name(a230.item)
                local v240 = not number and "its" or tostring(number)
                toast(stringFormat("You already own the %s: %s shards went toward its next upgrade", v239, v240), "info")
            end
        end
    )

    local overlay = a3.Canvas.Overlay
    local ui16 = ui.new("Frame", {Name = "UnlockDim", BackgroundTransparency = 1, Visible = false, ZIndex = 29, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = overlay})
    local parent16 = ui.new("TextButton", {Name = "UnlockMoment", Selectable = false, Visible = false, ZIndex = 30, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.45), Size = UDim2.fromOffset(560, 320), Parent = overlay})
    local scaleObj5 = ui.GetScaleObj(parent16, "FitScale")
    ui.Panel({Name = "Card", BackgroundTransparency = 0.06, StrokeTransparency = 0.55, ZIndex = 29, Position = UDim2.fromOffset(0, 18), Size = UDim2.new(1, 0, 1, -18), StrokeColor = colors.Gold, Parent = parent16})
    local v245 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, ZIndex = 30, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 125), Size = UDim2.fromOffset(460, 400), ImageColor3 = colors.Accent, Parent = parent16})
    local v246 = ui.Image(ui.Assets.Fx.Ring, {Name = "Ring", ImageTransparency = 1, ZIndex = 31, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 125), Size = UDim2.fromOffset(120, 120), Parent = parent16})
    local ui17 = ui.new("Frame", {Name = "Icon", ZIndex = 32, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 125), Size = UDim2.fromOffset(170, 170), Parent = parent16})
    local v248 = ui.DisplayText({Name = "Title", Text = "NEW ITEM UNLOCKED", TextSize = 26, StrokeThickness = 2, ZIndex = 33, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(520, 36), TextColor3 = colors.Gold, Parent = parent16})
    local v249 = ui.DisplayText({Name = "ItemName", Text = "", TextSize = 44, StrokeThickness = 2, ZIndex = 33, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 210), Size = UDim2.fromOffset(520, 46), Parent = parent16})
    local parent17 = ui.new("TextLabel", {Name = "Sub", Text = "", RichText = true, TextSize = 16, ZIndex = 33, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 258), Size = UDim2.fromOffset(520, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent16})
    ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent17
    local parent18 = ui.new("TextLabel", {Name = "Next", Text = "", TextSize = 15, ZIndex = 33, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 284), Size = UDim2.fromOffset(520, 20), FontFace = fonts.Bold, TextColor3 = colors.TextMuted, Parent = parent16})
    ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent18
    local count = 0
    local showing2 = false

    local function hideOthers(a255)
        --[[
          name: hideOthers
          line: 995
          upvalues:
            a3 (copy, index: 1)
        ]]
        a3.SetHudHidden("Unlock", a255)

        if a3.TopbarSettings and a3.TopbarSettings.SetHidden then
            a3.TopbarSettings.SetHidden("Unlock", a255)
        end
    end

    local function setShowing(showing)
        --[[
          name: setShowing
          line: 1001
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

    local v258 = false

    local function hideCelebration()
        --[[
          name: hideCelebration
          line: 1009
          upvalues:
            v258 (ref,  index: 1)
            count (ref,  index: 2)
            parent16 (copy, index: 3)
            ui (copy, index: 4)
            ui16 (copy, index: 5)
            showing2 (ref,  index: 6)
            a3 (copy, index: 7)
            economy (copy, index: 8)
            weaponIcon (copy, index: 9)
            ui17 (copy, index: 10)
        ]]
        if v258 then
            return
        end

        count += 1

        if not parent16.Visible then
            return
        end

        v258 = true
        local v260 = count
        ui.FadeOut(parent16, TweenInfo.new(0.25))
        local v261 = {BackgroundTransparency = 1}
        ui.Tween(ui16, TweenInfo.new(0.25), v261)

        task.delay(
            0.27,
            function()
                --[[
                  line: 1021
                  upvalues:
                    v258 (ref,  index: 1)
                    v260 (copy, index: 2)
                    count (ref,  index: 3)
                    parent16 (copy, index: 4)
                    ui16 (copy, index: 5)
                    showing2 (ref,  index: 6)
                    a3 (copy, index: 7)
                    economy (copy, index: 8)
                    ui (copy, index: 9)
                    weaponIcon (copy, index: 10)
                    ui17 (copy, index: 11)
                ]]
                v258 = false

                if v260 == count then
                    parent16.Visible = false
                    ui16.Visible = false

                    if showing2 ~= false then
                        showing2 = false
                        a3.SetHudHidden("Unlock", false)

                        if a3.TopbarSettings and a3.TopbarSettings.SetHidden then
                            a3.TopbarSettings.SetHidden("Unlock", false)
                        end

                        economy.CelebrationChanged:Fire(false)
                    end

                    ui.Unfade(parent16)
                    weaponIcon.Set(ui17, nil)
                end
            end
        )
    end

    local function showCelebration(a263)
        --[[
          name: showCelebration
          line: 1032
          upvalues:
            v258 (ref,  index: 1)
            count (ref,  index: 2)
            ui (copy, index: 3)
            scaleObj5 (copy, index: 4)
            economy (copy, index: 5)
            weaponInfo (copy, index: 6)
            v249 (copy, index: 7)
            parent17 (copy, index: 8)
            parent18 (copy, index: 9)
            v245 (copy, index: 10)
            parent16 (copy, index: 11)
            showing2 (ref,  index: 12)
            a3 (copy, index: 13)
            ui16 (copy, index: 14)
            weaponIcon (copy, index: 15)
            ui17 (copy, index: 16)
            theme (copy, index: 17)
            v248 (copy, index: 18)
            v246 (copy, index: 19)
            colors (copy, index: 20)
            hideCelebration (copy, index: 21)
        ]]
        local text
        v258 = false
        count += 1
        local v265 = count
        local v266 = ui.CanvasSize()
        scaleObj5.Scale = math.min(1, (v266.X - 32) / 560, (v266.Y - 40) / 340)
        local startValue = economy.CategoryColor(a263)
        text = if const v268 = weaponInfo.Get(a263) then weaponInfo.CATEGORY_SINGULAR[v268.category] or "" else ""
        v249.Text = string.upper(weaponInfo.Name(a263))
        parent17.Text = string.format("%s  ·  EQUIP IT IN YOUR LOADOUT", string.upper(text))
        parent18.Text = "LEVEL 1  ·  SHARDS FROM DROPS LEVEL IT UP"
        v245.ImageColor3 = economy.CategoryColor(a263)
        ui.Unfade(parent16)

        if showing2 ~= true then
            showing2 = true
            a3.SetHudHidden("Unlock", true)

            if a3.TopbarSettings and a3.TopbarSettings.SetHidden then
                a3.TopbarSettings.SetHidden("Unlock", true)
            end

            economy.CelebrationChanged:Fire(true)
        end

        parent16.Visible = true
        ui16.Visible = true
        ui16.BackgroundTransparency = 1
        local v269 = {BackgroundTransparency = 0.45}
        ui.Tween(ui16, TweenInfo.new(0.3), v269)
        weaponIcon.Set(ui17, a263, {spin = true, outline = true, glow = false, outlineScale = 1.04, outlineTransparency = 0.45, outlineColor = startValue:Lerp(Color3.new(1, 1, 1), 0.5)})
        a3.Sounds.Play("Unlock")
        ui.Pop(ui17, 0.3, theme.Tween.Slam)
        ui.Pop(v248, 1.6, theme.Tween.Slam)
        ui.Enter(v249, Vector2.new(0, 16), 0.12)
        ui.Enter(parent17, Vector2.new(0, 12), 0.2)
        ui.Enter(parent18, Vector2.new(0, 12), 0.28)
        v245.ImageTransparency = 1
        local v270 = {ImageTransparency = 0.5}
        ui.Tween(v245, TweenInfo.new(0.5, Enum.EasingStyle.Quint), v270)
        v246.Size = UDim2.fromOffset(120, 120)
        v246.ImageTransparency = 0.2
        v246.ImageColor3 = colors.Accent
        ui.Tween(v246, TweenInfo.new(0.7, Enum.EasingStyle.Quint), {ImageTransparency = 1, Size = UDim2.fromOffset(520, 520)})

        task.delay(
            4.2,
            function()
                --[[
                  line: 1064
                  upvalues:
                    v265 (copy, index: 1)
                    count (ref,  index: 2)
                    hideCelebration (copy, index: 3)
                ]]
                if v265 == count then
                    hideCelebration()
                end
            end
        )
    end

    parent16.Activated:Connect(hideCelebration)
    local localPlayer = game:GetService("Players").LocalPlayer
    local v272 = nil

    local function canShow()
        --[[
          name: canShow
          line: 1076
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
          line: 1082
          upvalues:
            v272 (ref,  index: 1)
            canShow (copy, index: 2)
            showCelebration (copy, index: 3)
        ]]
        local v275 = v272

        if v275 and canShow() then
            v272 = nil
            showCelebration(v275.id)
        end
    end

    economy.Celebrate:Connect(
        function(id)
            --[[
              line: 1089
              upvalues:
                v272 (ref,  index: 1)
                canShow (copy, index: 2)
                showCelebration (copy, index: 3)
            ]]
            if type(id) == "string" then
                v272 = {id = id}
                local v277 = v272

                if v277 and canShow() then
                    v272 = nil
                    showCelebration(v277.id)
                end
            end
        end
    )

    ui.Every(
        parent16,
        0.25,
        function()
            --[[
              line: 1098
              upvalues:
                showing2 (ref,  index: 1)
                parent16 (copy, index: 2)
                canShow (copy, index: 3)
                hideCelebration (copy, index: 4)
                v272 (ref,  index: 5)
                showCelebration (copy, index: 6)
            ]]
            if showing2 and parent16.Visible and not canShow() then
                hideCelebration()
            end

            local v278 = v272

            if v278 and canShow() then
                v272 = nil
                showCelebration(v278.id)
            end
        end
    )

    local success2, result = pcall(
        function()
            --[[
              line: 1105
              upvalues:
                a3 (copy, index: 1)
            ]]
            require(script.Parent.Parent.ContractPodium).Init(a3)
        end
    )
    if not success2 then
        warn("[UI] contract podium failed: " .. tostring(result))
    end

    a3.Debug.unlockEvent = function(a281)
        --[[
          line: 1113
          upvalues:
            economy (copy, index: 1)
            v272 (ref,  index: 2)
            showing2 (ref,  index: 3)
        ]]
        local v282
        local celebrate = economy.Celebrate

        if type(a281) ~= "string" then
            v282 = "crossbow"
        else
            v282 = a281
        end

        celebrate:Fire(v282)
        local v284 = {}
        v284.pending = v272 ~= nil
        v284.showing = showing2
        return v284
    end

    a3.Debug.unlockMoment = function(a285)
        --[[
          line: 1117
          upvalues:
            showCelebration (copy, index: 1)
        ]]
        local v286

        if type(a285) ~= "string" then
            v286 = "crossbow"
        else
            v286 = a285
        end

        showCelebration(v286)

        return true
    end

    a3.Debug.collectionCard = function()
        --[[
          line: 1122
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