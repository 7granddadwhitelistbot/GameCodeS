local runService = game:GetService("RunService")
local Cards = require(script.Parent.Parent:WaitForChild("Cards"))

return {
    Init = (function(a3)
        --[[
          name: Init
          line: 26
          upvalues:
            Cards (copy, index: 1)
            runService (copy, index: 2)
        ]]
        local v4
        local ui = a3.UI
        local theme = a3.Theme
        local wallet = a3.Wallet
        local colors = theme.Colors
        local fonts = theme.Fonts
        local udim2FromOffset = UDim2.fromOffset
        local left = wallet.Left
        local xpColor = wallet.XP_COLOR
        local tickets = wallet.COLORS.tickets
        local gold = colors.Gold
        local v15 = ui.Window(
            {
                Name = "Quests",
                Title = "QUESTS",
                Subtitle = "",
                HeaderHeight = 80,
                OpenSound = "Armory_Open",
                Size = udim2FromOffset(880, 640),
                Parent = a3.Canvas.Menus,
                OnCloseRequested = (function()
                    --[[
                      name: OnCloseRequested
                      line: 45
                      upvalues:
                        a3 (copy, index: 1)
                    ]]
                    a3.MenuManager.Close("Quests")
                end)
            }
        )
        v15.Subtitle.AutoLocalize = false
        local v16 = wallet.Counters(v15.Header, {})
        local amount = v16.Tickets.Amount

        local function setTickets(a19, a20)
            --[[
              name: setTickets
              line: 53
              upvalues:
                v16 (copy, index: 1)
            ]]
            v16.Set("tickets", a19, a20)
        end

        local parent = ui.new("Frame", {Name = "Tabs", Size = UDim2.new(1, 0, 0, 44), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v15.Content})
        local v22 = "daily"
        local v23 = nil
        local v24 = {}
        local v25 = {}

        for layoutOrder, name in {"daily", "weekly"} do
            local v28 = Cards.Tab({Height = 44, Name = name, Text = string.upper(name), LayoutOrder = layoutOrder, Parent = parent})
            v28.Text.AutoLocalize = false
            v24[name] = v28
            local v29 = wallet.ReadyBadge("", {LayoutOrder = 3, Parent = v28.Button})
            v29.Visible = false
            v25[name] = v29

            v28.Button.Activated:Connect(
                function()
                    --[[
                      line: 70
                      upvalues:
                        v22 (ref,  index: 1)
                        name (copy, index: 2)
                        a3 (copy, index: 3)
                        v23 (ref,  index: 4)
                    ]]
                    if v22 ~= name then
                        a3.Sounds.Play("Click")
                        v23(name)
                    end
                end
            )
        end

        local v30 = 72
        local parent2 = ui.new(
            "ScrollingFrame",
            {
                Name = "List",
                Position = udim2FromOffset(0, 56),
                Size = UDim2.new(1, 0, 1, -56 - v30),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 5,
                ScrollBarImageColor3 = colors.TextMuted,
                ScrollBarImageTransparency = 0.4,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(),
                ui.List(Enum.FillDirection.Vertical, 10, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top),
                (ui.Padding(2, 4, 20, 2)),
                Parent = v15.Content
            }
        )
        local parent3 = ui.new("Frame", {Name = "Fade", ZIndex = 3, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -v30), Size = UDim2.new(1, -8, 0, 32), BackgroundColor3 = colors.PanelLo, Parent = v15.Content})
        ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.6, 0.1), NumberSequenceKeypoint.new(1, 0)})).Parent = parent3
        local parent4 = ui.new("Frame", {Name = "Footer", BackgroundTransparency = 0.04, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, 0, 0, v30), BackgroundColor3 = colors.PanelLo, Parent = v15.Content})
        ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.9, ZIndex = 4, Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = colors.Text, Parent = parent4})
        local v34 = ui.Button({Name = "ClaimAll", Text = "CLAIM ALL", TextSize = 20, Style = "Success", ZIndex = 5, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -2, 0.5, 2), Size = udim2FromOffset(300, 56), Parent = parent4})
        v34.Label.AutoLocalize = false
        local v35 = wallet.Icon("tickets", 22, {LayoutOrder = 2, ZIndex = 6, Parent = v34.Content})
        local v36 = ui.Button({Name = "Play", Text = "PLAY", TextSize = 22, Style = "Primary", ZIndex = 5, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -2, 0.5, 2), Size = udim2FromOffset(220, 56), Parent = parent4})

        v36.Activated:Connect(
            function()
                --[[
                  line: 107
                  upvalues:
                    a3 (copy, index: 1)
                ]]
                a3.MenuManager.Close("Quests")
                local lobbyHud = a3.LobbyHud

                if lobbyHud and lobbyHud.CanPlay and lobbyHud.CanPlay() then
                    if lobbyHud.DuelOn and lobbyHud.DuelOn() then
                        task.delay(
                            0.1,
                            function()
                                --[[
                                  line: 112
                                  upvalues:
                                    a3 (copy, index: 1)
                                ]]
                                a3.MenuManager.Open("Mode")
                            end
                        )
                        return
                    end

                    if lobbyHud.Queue then
                        lobbyHud.Queue("3v3")
                    end
                end
            end
        )

        local skins = a3.Skins

        if not skins or not skins.Data or type(skins.Data.CHALLENGES) ~= "table" then
            v4 = {}
        else
            v4 = skins.Data.CHALLENGES
        end

        local v39 = ui.new
        local v40 = {Name = "Challenges", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 2), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 48), Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Visible = (0 < #v4)
            and (skins.Data.CHALLENGES_ON ~= false), ZIndex = 5, [1] = (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent4}
        v39 = v39("TextButton", v40)
        ui.TrackPress(v39)
        local ui2 = ui.new("TextLabel", {Name = "Text", Text = "LIMITED SKINS  ·  CHALLENGES", TextSize = 14, LayoutOrder = 1, ZIndex = 5, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = v39})
        ui.Icon("chevRight", 12, colors.TextMuted, {LayoutOrder = 2, ZIndex = 5, Parent = v39})

        v39.MouseEnter:Connect(
            function()
                --[[
                  line: 126
                  upvalues:
                    ui (copy, index: 1)
                    a3 (copy, index: 2)
                    ui2 (copy, index: 3)
                    colors (copy, index: 4)
                ]]
                if not ui.Touch then
                    a3.Sounds.Play("Hover")
                    ui2.TextColor3 = colors.TextDim
                end
            end
        )

        v39.MouseLeave:Connect(
            function()
                --[[
                  line: 132
                  upvalues:
                    ui2 (copy, index: 1)
                    colors (copy, index: 2)
                ]]
                ui2.TextColor3 = colors.TextMuted
            end
        )

        v39.Activated:Connect(
            function()
                --[[
                  line: 135
                  upvalues:
                    a3 (copy, index: 1)
                ]]
                a3.Sounds.Play("Click")
                a3.MenuManager.Open("Challenges")
            end
        )

        local v42 = Cards.Banner({Name = "DailySpin", Title = "DAILY SPIN", LayoutOrder = 0, Parent = parent2, Accent = gold, Size = UDim2.new(1, -8, 0, 104)})
        v42.Title.AutoLocalize = false
        local dailySpin = ui.Assets.Icons.DailySpin or ""

        if dailySpin == "" then
            local parent5 = ui.new("Frame", {Name = "Disc", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.86, 0.86), BackgroundColor3 = gold, ui.Corner(UDim.new(0.5, 0)), (ui.Stroke(colors.Void, 2, 0.3)), Parent = v42.Emblem})

            for index = 0, 5 do
                ui.new("Frame", {Name = "Spoke", BackgroundTransparency = 0.45, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, 3, 0.9, 0), Rotation = index * 30, BackgroundColor3 = colors.Void, Parent = parent5})
            end
        else
            ui.Image(dailySpin, {Name = "Art", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = v42.Emblem})
        end

        local parent6 = ui.new("Frame", {Name = "Segments", AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 22), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v42.Frame})
        local v47 = {}
        local ui3 = ui.new("TextLabel", {Name = "Count", AutoLocalize = false, Text = "", TextSize = 14, LayoutOrder = 99, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = parent6})
        v42.Line.Visible = false
        local ui4 = ui.new("TextButton", {Name = "Open", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, ZIndex = 0, Size = UDim2.fromScale(1, 1), Parent = v42.Frame})
        ui.TrackPress(ui4)
        local v50 = ui.Button({Name = "Spin", Text = "SPIN", TextSize = 18, Style = "Success", Radius = 10, ZIndex = 3, Size = udim2FromOffset(150, 46), Parent = v42.Buttons})
        v50.Label.AutoLocalize = false
        local v51 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.55, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = UDim2.new(1, 50, 2.3, 0), ImageColor3 = gold, Parent = v50.Instance})
        local v52 = {}
        local compact = false
        local v54 = {}
        local v55 = {}

        local function makeRow(a57, layoutOrder)
            --[[
              name: makeRow
              line: 173
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
                parent2 (copy, index: 3)
                udim2FromOffset (copy, index: 4)
                tickets (copy, index: 5)
                wallet (copy, index: 6)
                fonts (copy, index: 7)
                xpColor (copy, index: 8)
                theme (copy, index: 9)
            ]]
            local ui2 = ui.new("CanvasGroup", {Name = a57.id, Size = UDim2.new(1, -8, 0, 88), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, LayoutOrder = layoutOrder, (ui.Corner(14)), Parent = parent2})
            ui.Stroke(colors.Stroke, 1, 0.85).Parent = ui2
            local ui3 = ui.new("Frame", {Name = "Reward", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Size = udim2FromOffset(72, 72), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.08, ClipsDescendants = true, (ui.Corner(12)), Parent = ui2})
            local tileGrad = ui.Gradient(tickets:Lerp(colors.Panel, 0.7), colors.PanelHi:Lerp(colors.Panel, 0.6), 115)
            tileGrad.Parent = ui3
            ui.Stroke(colors.Stroke, 1, 0.9).Parent = ui3
            local icon = wallet.Icon("tickets", 40, {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 5), Parent = ui3})
            local ui4 = ui.new("TextLabel", {Name = "XpMark", AutoLocalize = false, Text = "XP", TextSize = 28, Visible = false, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, 0, 0, 30), FontFace = fonts.Display, TextColor3 = xpColor, Parent = ui3})
            ui.TextStroke(colors.Void, 1.2, 0.4).Parent = ui4
            local ui5 = ui.new("TextLabel", {Name = "Amount", AutoLocalize = false, Text = "", TextSize = 20, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -3), Size = UDim2.new(1, 0, 0, 22), FontFace = fonts.Display, Parent = ui3})
            ui.TextStroke(colors.Void, 1.2, 0.4).Parent = ui5
            local check = ui.Icon("check", 34, colors.Text, {ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui3})
            check.Visible = false
            local title = ui.new("TextLabel", {Name = "Title", TextSize = 20, Position = udim2FromOffset(96, 14), Size = UDim2.new(1, -230, 0, 24), Text = a57.title, FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
            local ui6 = ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(96, 50), Size = UDim2.new(1, -112, 0, 22), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, ClipsDescendants = true, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
            local ui7 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(theme.Radius.Pill)), Parent = ui6})
            local fillGrad = ui.Gradient(theme.Lighten(colors.Accent, 0.2), colors.Accent, 90)
            fillGrad.Parent = ui7
            local ui8 = ui.new("TextLabel", {Name = "Count", AutoLocalize = false, Text = "", TextSize = 14, ZIndex = 2, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = ui6})
            ui.TextStroke(colors.Void, 1.2, 0.35).Parent = ui8
            local ui9 = ui.new("Frame", {Name = "Xp", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 14), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 24), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.1, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 10, 0, 10)), Parent = ui2})
            local xpText = ui.new("TextLabel", {Name = "Text", AutoLocalize = false, Text = "", TextSize = 13, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = xpColor, Parent = ui9})
            local claim = ui.Button({Name = "Claim", Text = "CLAIM", TextSize = 19, Style = "Success", Visible = false, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = udim2FromOffset(130, 52), Parent = ui2})

            return {id = a57.id, group = ui2, tile = ui3, tileGrad = tileGrad, icon = icon, xpBig = ui4, plus = ui5, check = check, title = title, bar = ui6, fill = ui7, fillGrad = fillGrad, count = ui8, xp = ui9, xpText = xpText, claim = claim}
        end

        for layoutOrder, v75 in wallet.Daily() do
            v52[v75.id] = makeRow(v75, layoutOrder)
            table.insert(v54, v75.id)
        end

        for v76, v77 in wallet.Weekly() do
            v52[v77.id] = makeRow(v77, 100 + v76)
            table.insert(v55, v77.id)
        end

        local function placeRow(a79, visible)
            --[[
              name: placeRow
              line: 214
              upvalues:
                compact (ref,  index: 1)
                udim2FromOffset (copy, index: 2)
            ]]
            local v81
            local compact2 = compact

            if compact2 then
                v81 = 84
            else
                v81 = 88
            end

            local v83 = compact2 and 64 or 72
            local v84 = v83 + 8 + 16
            local v85 = visible and 158 or 16
            a79.group.Size = UDim2.new(1, -8, 0, v81)
            a79.tile.Size = udim2FromOffset(v83, v83)
            local icon = a79.icon
            local v87 = compact2 and 34 or 40
            local v88 = compact2 and 34 or 40
            icon.Size = udim2FromOffset(v87, v88)
            a79.xpBig.TextSize = compact2 and 24 or 28
            a79.plus.TextSize = compact2 and 18 or 20
            local title = a79.title
            local v90 = compact2 and 12 or 14
            title.Position = udim2FromOffset(v84, v90)
            a79.title.TextSize = compact2 and 19 or 20
            local xp = a79.xp
            local newUDim2 = UDim2.new
            local v93 = -v85
            local v94 = compact2 and 12 or 14
            xp.Position = newUDim2(1, v93, 0, v94)
            a79.title.Size = UDim2.new(1, -((v84 + v85) + 96), 0, 24)
            local bar = a79.bar
            local v96 = compact2 and 46 or 50
            bar.Position = udim2FromOffset(v84, v96)
            a79.bar.Size = UDim2.new(1, -(v84 + v85), 0, 22)
            local instance = a79.claim.Instance
            local v98 = compact2 and 50 or 52
            instance.Size = udim2FromOffset(130, v98)
        end

        local function flyTo(instance, icon, a102: string, clampedValue: number, callback)
            --[[
              name: flyTo
              line: 235
              upvalues:
                v15 (copy, index: 1)
                ui (copy, index: 2)
                wallet (copy, index: 3)
                udim2FromOffset (copy, index: 4)
            ]]
            local root = v15.Root
            local v106 = math.max(ui.Scale, 0.01)
            local absolutePosition = root.AbsolutePosition
            local v108 = ((instance.AbsolutePosition + (instance.AbsoluteSize / 2)) - absolutePosition) / v106
            local v109 = ((icon.AbsolutePosition + (icon.AbsoluteSize / 2)) - absolutePosition) / v106
            local v110 = false

            for index = 1, clampedValue do
                local v112 = wallet.Icon(a102, 30, {ZIndex = 50, AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset(v108.X, v108.Y), Parent = root})
                local v113 = v108 + Vector2.new(math.random(-60, 60), math.random(-70, -20))

                task.delay(
                    (index - 1) * 0.05,
                    function()
                        --[[
                          line: 246
                          upvalues:
                            ui (copy, index: 1)
                            v112 (copy, index: 2)
                            udim2FromOffset (copy, index: 3)
                            v113 (copy, index: 4)
                            v109 (copy, index: 5)
                            v110 (ref,  index: 6)
                            callback (copy, index: 7)
                            icon (copy, index: 8)
                        ]]
                        ui.Tween(v112, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = udim2FromOffset(v113.X, v113.Y)})
                        task.wait(0.18)
                        ui.Tween(v112, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = udim2FromOffset(v109.X, v109.Y), Size = udim2FromOffset(18, 18)})
                        task.wait(0.42)
                        v112:Destroy()

                        if not v110 then
                            v110 = true
                            callback()
                        end

                        ui.Bump(icon, 0.06)
                    end
                )
            end
        end

        local function paintRow(a115, a116: boolean)
            --[[
              name: paintRow
              line: 262
              upvalues:
                v52 (copy, index: 1)
                colors (copy, index: 2)
                theme (copy, index: 3)
                ui (copy, index: 4)
                xpColor (copy, index: 5)
                placeRow (copy, index: 6)
                tickets (copy, index: 7)
            ]]
            local v117 = v52[a115.id]
            if not v117 then
                return
            end

            local v118 = a115.done and 1 or math.clamp(a115.progress / math.max(1, a115.goal), 0, 1)
            v117.fill.Size = UDim2.fromScale(v118, 1)
            v117.fill.Visible = 0 < v118
            local v119 = if a115.done then colors.Success else colors.Accent
            v117.fillGrad.Color = ColorSequence.new(theme.Lighten(v119, 0.2), v119)
            v117.count.Text = string.format("%d / %d", math.min(a115.progress, a115.goal), a115.goal)
            v117.title.Text = a115.title
            local visible = 0 < (a115.tickets or 0)
            v117.plus.Text = if visible then "+" .. ui.FormatNumber(a115.tickets) else "+" .. ui.FormatNumber(a115.xp)
            v117.plus.TextColor3 = if visible then colors.Text else xpColor
            v117.xpText.Text = string.format("+%s XP", ui.FormatNumber(a115.xp))
            v117.xp.Visible = visible
            local visible2 = a115.done and not a115.claimed
            v117.claim.Instance.Visible = visible2
            placeRow(v117, visible2)
            v117.icon.Visible = visible and not a115.done
            v117.xpBig.Visible = not visible and not a115.done
            v117.plus.Visible = not a115.done
            v117.check.Visible = a115.done
            local v122 = if visible then tickets else xpColor
            v117.tileGrad.Color = if a115.done then ColorSequence.new(colors.Success:Lerp(colors.Panel, 0.35), colors.Success:Lerp(colors.Panel, 0.7)) else ColorSequence.new(v122:Lerp(colors.Panel, 0.7), colors.PanelHi:Lerp(colors.Panel, 0.6))
            v117.group.GroupTransparency = a115.claimed and 0.5 or 0

            if a116 and visible2 and not v117.wasDone then
                ui.Pop(v117.claim.Instance, 0.7)
            end

            v117.wasDone = a115.done
        end

        local function dailyDone()
            --[[
              name: dailyDone
              line: 297
              upvalues:
                wallet (copy, index: 1)
            ]]
            local count = 0
            local count2 = 0

            for _, v127 in wallet.Daily() do
                count2 += 1

                if v127.done then
                    count += 1
                end
            end

            return count, count2
        end

        local function countOf(a129)
            --[[
              name: countOf
              line: 307
            ]]
            local count = 0
            local count2 = 0
            local count3 = 0

            for _, v134 in a129 do
                count2 += 1

                if v134.done then
                    count += 1
                end

                if v134.done and not v134.claimed then
                    count3 += 1
                end
            end

            return count, count2, count3
        end

        local function paintBanner()
            --[[
              name: paintBanner
              line: 321
              upvalues:
                wallet (copy, index: 1)
                v42 (copy, index: 2)
                a3 (copy, index: 3)
                v47 (copy, index: 4)
                ui (copy, index: 5)
                udim2FromOffset (copy, index: 6)
                colors (copy, index: 7)
                theme (copy, index: 8)
                parent6 (copy, index: 9)
                gold (copy, index: 10)
                ui3 (copy, index: 11)
                v50 (copy, index: 12)
                left (copy, index: 13)
                v51 (copy, index: 14)
            ]]
            local text
            local v137
            local v138 = wallet.Spins()
            local v139 = wallet.SpinsEarned()
            local perWeek = wallet.Rules.WHEEL.perWeek
            local count = 0
            local count2 = 0

            for _, v144 in wallet.Daily() do
                count2 += 1

                if v144.done then
                    count += 1
                end
            end

            local title = v42.Title

            if not (1 < v138) then
                text = if v138 == 1 then a3.Loc.T("YOUR SPIN IS READY") else a3.Loc.T("DAILY SPIN")
            else
                text = a3.Loc.T(string.format("%d SPINS READY", v138))
            end

            title.Text = text

            while #v47 < count2 do
                table.insert(v47, ui.new("Frame", {Name = "Seg" .. #v47 + 1, Size = udim2FromOffset(40, 8), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, LayoutOrder = #v47 + 1, (ui.Corner(theme.Radius.Pill)), Parent = parent6}))
            end

            for v146, v147 in v47 do
                local v148
                v147.Visible = v146 <= count2

                if v146 <= count then
                    v148 = gold
                else
                    v148 = colors.Void
                end

                v147.BackgroundColor3 = v148
                v147.BackgroundTransparency = not (v146 <= count) and 0.3 or 0
            end

            local v149 = wallet.SetTickets()
            local t = a3.Loc.T

            if not (v149 <= 0) then
                if wallet.SetDone() then
                    local v151 = v149 == 1 and "+1 TICKET PAID" or string.format("+%d TICKETS PAID", v149)
                    v137 = "  ·  " .. t(v151)
                else
                    local v152 = v149 == 1 and "ALL 3: +1 TICKET" or string.format("ALL 3: +%d TICKETS", v149)
                    v137 = "  ·  " .. t(v152)
                end
            else
                v137 = ""
            end

            ui3.Text = "  " .. t(string.format("%d / %d dailies", count, count2)) .. v137
            local style = not (0 < v138) and "Dark" or "Success"
            v50:SetStyle(style)

            if not (0 < v138) then
                if perWeek <= v139 then
                    v50:SetText(a3.Loc.T("NEW IN") .. " " .. left(wallet.WeekLeft()))
                elseif count2 <= count then
                    v50:SetText(a3.Loc.T("NEXT IN") .. " " .. left(wallet.DayLeft()))
                else
                    v50:SetText(string.format("%d / %d", count, count2))
                end
            else
                v50:SetText(a3.Loc.T("SPIN"))
            end

            v51.Visible = 0 < v138
        end

        local function paintTabs()
            --[[
              name: paintTabs
              line: 358
              upvalues:
                v24 (copy, index: 1)
                wallet (copy, index: 2)
                countOf (copy, index: 3)
                a3 (copy, index: 4)
                v22 (ref,  index: 5)
                v25 (copy, index: 6)
            ]]
            for text2, v156 in v24 do
                local v157 = if text2 == "daily" then wallet.Daily() else wallet.Weekly()
                local v158, v159, v160 = countOf(v157)
                v156.Text.Text = string.format("%s %d / %d", a3.Loc.T(string.upper(text2)), v158, v159)
                local v161 = text2 == v22
                v156:Set(v161)
                local v162 = v25[text2]
                local visible = false

                if 0 < v160 then
                    visible = text2 ~= v22
                end

                v162.Visible = visible

                if const text = v162:FindFirstChild("Text") then
                    text.AutoLocalize = false
                    text.Text = a3.Loc.T(string.format("%d READY", v160))
                end
            end
        end

        local function paintSubtitle()
            --[[
              name: paintSubtitle
              line: 373
              upvalues:
                v15 (copy, index: 1)
                v22 (ref,  index: 2)
                a3 (copy, index: 3)
                left (copy, index: 4)
                wallet (copy, index: 5)
            ]]
            v15.Subtitle.Text = if v22 == "daily" then string.format("%s %s", a3.Loc.T("New quests in"), left(wallet.DayLeft())) else string.format("%s %s  ·  %s", a3.Loc.T("New quests in"), left(wallet.WeekLeft()), a3.Loc.T("unclaimed rewards are paid then"))
        end

        local function paint(a167: boolean)
            --[[
              name: paint
              line: 378
              upvalues:
                wallet (copy, index: 1)
                paintRow (copy, index: 2)
                v54 (copy, index: 3)
                v52 (copy, index: 4)
                v22 (ref,  index: 5)
                v55 (copy, index: 6)
                v42 (copy, index: 7)
                paintBanner (copy, index: 8)
                paintTabs (copy, index: 9)
                paintSubtitle (copy, index: 10)
                v34 (copy, index: 11)
                v36 (copy, index: 12)
                a3 (copy, index: 13)
                ui (copy, index: 14)
                v35 (copy, index: 15)
                v16 (copy, index: 16)
            ]]
            local v168, v169
            local v170

            for _, v172 in wallet.Daily() do
                paintRow(v172, a167 == true)
            end

            for _, v174 in wallet.Weekly() do
                paintRow(v174, a167 == true)
            end

            for _, v176 in v54 do
                local group = v52[v176].group
                group.Visible = v22 == "daily"
            end

            for _, v179 in v55 do
                local group = v52[v179].group
                group.Visible = v22 == "weekly"
            end

            local frame = v42.Frame
            local visible = v22 == "daily"
            frame.Visible = visible
            paintBanner()
            paintTabs()
            paintSubtitle()
            v168, v170 = wallet.Claimable()
            v34.Instance.Visible = 2 <= v168
            v36.Instance.Visible = v168 < 2
            local text = if 0 < v170 then a3.Loc.T("CLAIM ALL") .. string.format("  ·  +%s", ui.FormatNumber(v170)) else a3.Loc.T("CLAIM ALL")
            v34:SetText(text)
            v35.Visible = 0 < v170
            local v184
            v169, v184 = wallet.Shown("tickets")
            v16.Set("tickets", v169, v184)
        end

        v23 = function(key)
            --[[
              line: 404
              upvalues:
                v24 (copy, index: 1)
                v22 (ref,  index: 2)
                paint (copy, index: 3)
                parent2 (copy, index: 4)
                a3 (copy, index: 5)
                ui (copy, index: 6)
            ]]
            if not v24[key] then
                return
            end

            local v186 = v22
            v22 = key
            paint(false)
            parent2.CanvasPosition = Vector2.zero
            a3.MenuManager.Reselect()

            if v186 ~= key then
                ui.SlideIn(parent2, Vector2.new(0, 12), TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), parent2.Position)
            end
        end

        local function timers()
            --[[
              name: timers
              line: 418
              upvalues:
                paintSubtitle (copy, index: 1)
                paintBanner (copy, index: 2)
            ]]
            paintSubtitle()
            paintBanner()
        end

        ui.Every(
            v15.Root,
            1,
            function()
                --[[
                  line: 422
                  upvalues:
                    v15 (copy, index: 1)
                    paintSubtitle (copy, index: 2)
                    paintBanner (copy, index: 3)
                ]]
                if v15.Root.Visible then
                    paintSubtitle()
                    paintBanner()
                end
            end
        )

        local isBusy = false

        local function doClaim(a190, a191)
            --[[
              name: doClaim
              line: 430
              upvalues:
                isBusy (ref,  index: 1)
                wallet (copy, index: 2)
                a3 (copy, index: 3)
                ui (copy, index: 4)
                flyTo (copy, index: 5)
                amount (copy, index: 6)
                v16 (copy, index: 7)
                v52 (copy, index: 8)
            ]]
            local v192

            if isBusy then
                return
            end

            isBusy = true
            a191:SetEnabled(false)
            local v193 = wallet.Tickets()
            local v194, v195 = wallet.Claim(a190)
            isBusy = false
            a191:SetEnabled(true)

            if not v194 then
                a3.Sounds.Play("Error")
                ui.Shake(a191.Instance, 6)
                a3.Toast(tostring(v195), "error")

                return
            end

            a3.Sounds.Play("Coin")
            local number = tonumber(v195.tickets) or 0

            if 0 < number then
                wallet.Hold("tickets", v193)

                flyTo(
                    a191.Instance,
                    amount.Icon,
                    "tickets",
                    math.clamp(number, 1, 6),
                    function()
                        --[[
                          line: 450
                          upvalues:
                            wallet (copy, index: 1)
                            v195 (copy, index: 2)
                            v16 (copy, index: 3)
                        ]]
                        wallet.Hold("tickets", nil)
                        local v197 = tonumber(v195.ticketsNow) or wallet.Tickets()
                        v16.Set("tickets", v197, nil)
                    end
                )
            end

            if 0 < (tonumber(v195.xp) or 0) then
                a3.Toast(string.format("+%d SEASON XP", v195.xp), "success", true)
            end

            if type(v195.claimed) ~= "table" then
                v192 = {}
            else
                v192 = v195.claimed
            end

            for _, v199 in v192 do
                if const v200 = v52[v199] then
                    v200.claim.Instance.Visible = false
                    v200.group.GroupTransparency = 0.5
                end
            end

            a3.MenuManager.Reselect()
        end

        for v201, v202 in v52 do
            v202.claim.Instance.Activated:Connect(
                function()
                    --[[
                      line: 469
                      upvalues:
                        doClaim (copy, index: 1)
                        v201 (copy, index: 2)
                        v202 (copy, index: 3)
                    ]]
                    doClaim(v201, v202.claim)
                end
            )
        end

        v34.Instance.Activated:Connect(
            function()
                --[[
                  line: 473
                  upvalues:
                    doClaim (copy, index: 1)
                    v34 (copy, index: 2)
                ]]
                doClaim("all", v34)
            end
        )

        v50.Instance.Activated:Connect(
            function()
                --[[
                  name: toWheel
                  line: 476
                  upvalues:
                    a3 (copy, index: 1)
                ]]
                a3.MenuManager.Close("Quests")
                task.delay(
                    0.1,
                    function()
                        --[[
                          line: 478
                          upvalues:
                            a3 (copy, index: 1)
                        ]]
                        a3.MenuManager.Open("Wheel")
                    end
                )
            end
        )

        ui4.Activated:Connect(
            function()
                --[[
                  line: 483
                  upvalues:
                    a3 (copy, index: 1)
                ]]
                a3.Sounds.Play("Click")
                a3.MenuManager.Close("Quests")
                task.delay(
                    0.1,
                    function()
                        --[[
                          line: 478
                          upvalues:
                            a3 (copy, index: 1)
                        ]]
                        a3.MenuManager.Open("Wheel")
                    end
                )
            end
        )

        wallet.Changed:Connect(
            function()
                --[[
                  line: 488
                  upvalues:
                    v15 (copy, index: 1)
                    paint (copy, index: 2)
                ]]
                if v15.Root.Visible then
                    paint(true)
                end
            end
        )

        local function layout()
            --[[
              name: layout
              line: 494
              upvalues:
                ui (copy, index: 1)
                v15 (copy, index: 2)
                udim2FromOffset (copy, index: 3)
                v16 (copy, index: 4)
                compact (ref,  index: 5)
                v30 (ref,  index: 6)
                parent4 (copy, index: 7)
                parent (copy, index: 8)
                v24 (copy, index: 9)
                parent2 (copy, index: 10)
                parent3 (copy, index: 11)
                v50 (copy, index: 12)
                v42 (copy, index: 13)
                parent6 (copy, index: 14)
                v36 (copy, index: 15)
                v34 (copy, index: 16)
                ui2 (copy, index: 17)
                paint (copy, index: 18)
            ]]
            local v204
            local textSize
            local v206
            local v207
            local v208 = ui.CanvasSize()
            local v209 = ui.TopInset()
            local compact2 = ui.Compact

            if compact2 then
                v204 = math.max(340, v208.X - 24)
            else
                v204 = math.min(v208.X - 24, 880)
            end

            local v211 = v208.Y - v209
            local v212 = compact2 and 12 or 40
            local flooredValue = math.floor((math.clamp(v211 - v212, 380, 640)))
            v15.Holder.Size = udim2FromOffset(v204, flooredValue)
            local subtitle = v15.Subtitle

            if compact2 then
                textSize = 15
            else
                textSize = 17
            end

            subtitle.TextSize = textSize
            v16.Place(v15)
            compact = compact2
            v30 = compact2 and 64 or 72
            parent4.Size = UDim2.new(1, 0, 0, v30)
            local v215 = compact2 and 48 or 44
            parent.Size = UDim2.new(1, 0, 0, v215)

            for _, v217 in v24 do
                v217.Button.Size = udim2FromOffset(0, v215)
            end

            local v218 = v215 + 12
            parent2.Position = udim2FromOffset(0, v218)
            parent2.Size = UDim2.new(1, 0, 1, -v218 - v30)
            parent3.Position = UDim2.new(0, 0, 1, -v30)
            local v219 = (v204 - 44) - 8 - 6
            local instance = v50.Instance

            if compact2 then
                v206 = 48
                v206 = v42
            else
                v206 = 46
                v206 = v42
            end

            instance.Size = udim2FromOffset(150, v206)
            v206:Layout(v219, compact2, 150)
            local frame = v206.Frame
            local newUDim2 = UDim2.new
            local v223 = compact2 and 88 or 104
            frame.Size = newUDim2(1, -8, 0, v223)
            local v224 = compact2 and 64 or 76
            local v225 = v224 + 28

            if compact2 then
                v207 = 46
                v207 = v34
            else
                v207 = 54
                v207 = v34
            end

            parent6.Position = udim2FromOffset(v225, v207)
            v36.Instance.Size = udim2FromOffset(220, 56)
            local instance2 = v207.Instance
            local v227 = compact2 and 300 or 320
            instance2.Size = udim2FromOffset(v227, 56)
            ui2.TextSize = 14
            v15.Refit()
            paint(false)
        end

        ui.LayoutChanged:Connect(
            function()
                --[[
                  line: 530
                  upvalues:
                    v15 (copy, index: 1)
                    layout (copy, index: 2)
                ]]
                if v15.Root.Visible then
                    layout()
                end
            end
        )

        a3.MenuManager.Register(
            "Quests",
            {
                open = (function(a228)
                    --[[
                      name: open
                      line: 537
                      upvalues:
                        countOf (copy, index: 1)
                        wallet (copy, index: 2)
                        v22 (ref,  index: 3)
                        layout (copy, index: 4)
                        v15 (copy, index: 5)
                        paintSubtitle (copy, index: 6)
                        paintBanner (copy, index: 7)
                        paint (copy, index: 8)
                        parent2 (copy, index: 9)
                    ]]
                    local tab
                    local v230, v231, v232 = countOf(wallet.Daily())
                    local _, _, v235 = countOf(wallet.Weekly())
                    local v236 = 0 < v231 and v230 == v231 and v232 == 0 and (tonumber(wallet.Spins()) or 0) <= 0

                    if type(a228) == "table" and (a228.tab == "weekly" or a228.tab == "daily") then
                        tab = a228.tab
                    elseif v232 ~= 0 or not (0 < v235) and not v236 then
                        tab = "daily"
                    else
                        tab = "weekly"
                    end

                    v22 = tab
                    layout()
                    v15:Open()
                    paintSubtitle()
                    paintBanner()
                    paint(false)
                    parent2.CanvasPosition = Vector2.zero
                end),
                close = (function(a237)
                    --[[
                      name: close
                      line: 553
                      upvalues:
                        v15 (copy, index: 1)
                    ]]
                    v15:Close(a237)
                end),
                select = (function()
                    --[[
                      name: select
                      line: 558
                      upvalues:
                        v52 (copy, index: 1)
                        v34 (copy, index: 2)
                        v42 (copy, index: 3)
                        v50 (copy, index: 4)
                        v36 (copy, index: 5)
                        v24 (copy, index: 6)
                        v22 (ref,  index: 7)
                    ]]
                    local v238

                    for _, v240 in v52 do
                        if v240.group.Visible then
                            if not v240.claim.Instance.Visible then
                                continue
                            end

                            if not v238 or v240.group.LayoutOrder < v238.group.LayoutOrder then
                                v238 = v240
                            end
                        end
                    end

                    if v238 then
                        return v238.claim.Instance
                    end

                    if v34.Instance.Visible then
                        return v34.Instance
                    end

                    if v42.Frame.Visible and v50.Instance.Visible then
                        return v50.Instance
                    end

                    if v36.Instance.Visible then
                        return v36.Instance
                    end

                    local v241 = v24[v22]

                    return v241 and v241.Button
                end)
            }
        )

        if runService:IsStudio() and a3.Debug then
            a3.Debug.quests = function(a242, a243)
                --[[
                  line: 583
                  upvalues:
                    doClaim (copy, index: 1)
                    v34 (copy, index: 2)
                    a3 (copy, index: 3)
                    v23 (ref,  index: 4)
                    v22 (ref,  index: 5)
                    v15 (copy, index: 6)
                    v50 (copy, index: 7)
                ]]
                if a242 ~= "claim" then
                    if a242 ~= "tab" then
                        a3.MenuManager.Open("Quests")
                        return true
                    end

                    a3.MenuManager.Open("Quests")
                    local v244 = v23
                    local v245 = a243 ~= "weekly" and "daily" or "weekly"
                    v244(v245)

                    return {tab = v22, subtitle = v15.Subtitle.Text, spin = v50.Label.Text}
                end

                local v246
                local taskSpawn = task.spawn

                if type(a243) ~= "string" then
                    v246 = "all"
                else
                    v246 = a243
                end

                taskSpawn(doClaim, v246, v34)

                return true
            end
        end
    end)
}