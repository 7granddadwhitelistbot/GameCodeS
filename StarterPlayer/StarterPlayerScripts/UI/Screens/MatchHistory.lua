local players = game:GetService("Players")
local runService = game:GetService("RunService")
local Cards = require(script.Parent.Parent:WaitForChild("Cards"))
local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
local v5 = {}
local v6 = {["3v3"] = "3V3", ["2v2"] = "2V2", ["1v1"] = "1V1", gungame = "GUN GAME"}
local v7 = {es = "es-es", pt = "pt-br", ru = "ru-ru", th = "th-th", fr = "fr-fr"}

local function ordinal(a9)
    --[[
      name: ordinal
      line: 28
    ]]
    local v10 = 11 <= a9 % 100 and a9 % 100 <= 13 and "TH"
        or a9 % 10 ~= 1 and (a9 % 10 ~= 2 and (a9 % 10 ~= 3 and "TH" or "RD") or "ND")
        or "ST"
    return tostring(a9) .. v10
end

local function ago(at)
    --[[
      name: ago
      line: 33
    ]]
    local v13 = math.max(0, os.time() - at)

    if v13 < 60 then
        return "just now"
    end

    if v13 < 3600 then
        return string.format("%dm ago", v13 // 60)
    end

    if v13 < 86400 then
        return string.format("%dh ago", v13 // 3600)
    end

    return string.format("%dd ago", v13 // 86400)
end

function v5.Init(a14)
    --[[
      name: Init
      line: 45
      upvalues:
        PlayerCard (copy, index: 1)
        players (copy, index: 2)
        v6 (copy, index: 3)
        v7 (copy, index: 4)
        ago (copy, index: 5)
        Cards (copy, index: 6)
        runService (copy, index: 7)
    ]]
    local ui = a14.UI
    local theme = a14.Theme
    local remotes = a14.Remotes
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local loc = a14.Loc

    local function leftWord()
        --[[
          name: leftWord
          line: 52
          upvalues:
            loc (copy, index: 1)
        ]]
        return loc.Pick("LEFT (match)", "LEFT")
    end

    local v23 = {}
    local v24 = 1
    local compact = false
    local loading = false
    local failed = false

    local function resultOf(a29)
        --[[
          name: resultOf
          line: 63
          upvalues:
            loc (copy, index: 1)
            colors (copy, index: 2)
        ]]
        if a29.mode ~= "gungame" then
            if a29.left then
                return loc.Pick("LEFT (match)", "LEFT"), colors.Danger
            end

            local t = loc.T
            local v31 = a29.won and "VICTORY" or "DEFEAT"
            local v32 = t(v31)

            if a29.won then
                return v32, colors.Success
            end

            return v32, colors.Danger
        end

        local number = tonumber(a29.place) or 0
        local t = loc.T
        local v35 = 11 <= number % 100 and number % 100 <= 13 and "TH"
            or number % 10 ~= 1 and (number % 10 ~= 2 and (number % 10 ~= 3 and "TH" or "RD") or "ND")
            or "ST"
        local v36 = t((tostring(number) .. v35) .. " PLACE")

        if number == 1 then
            return v36, colors.Gold
        end

        if number <= 3 then
            return v36, colors.Success
        end

        return v36, colors.TextDim
    end

    local function scoreOf(a38)
        --[[
          name: scoreOf
          line: 73
        ]]
        if type(a38.sc) ~= "table" then
            return ""
        end

        return string.format("%d – %d", (tonumber(a38.sc[1]) or 0), (tonumber(a38.sc[2]) or 0))
    end

    local v39 = ui.Window(
        {
            Name = "MatchHistory",
            Title = "MATCH HISTORY",
            Subtitle = "Your last 20 matches. Tap a player to see their card",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = udim2FromOffset(1180, 760),
            Parent = a14.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 90
                  upvalues:
                    a14 (copy, index: 1)
                ]]
                a14.MenuManager.Close("History")
            end)
        }
    )
    local content = v39.Content

    local function panel(name: string)
        --[[
          name: panel
          line: 96
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            content (copy, index: 3)
        ]]
        return ui.new("Frame", {Name = name, BackgroundColor3 = colors.PanelLo, BackgroundTransparency = 0.35, ClipsDescendants = true, ui.Corner(16), (ui.Stroke(colors.Stroke, 1.5, 0.9)), Parent = content})
    end

    local parent = panel("Matches")
    local parent2 = ui.new("ScrollingFrame", {Name = "List", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = colors.TextMuted, ScrollBarImageTransparency = 0.4, ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ui.List(Enum.FillDirection.Vertical, 8), (ui.Padding(10, 10, 10, 10)), Parent = parent})
    local parent3 = panel("Match")
    local parent4 = ui.new("Frame", {Name = "Head", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 96), Parent = parent3})
    local ui2 = ui.new("TextLabel", {Name = "Map", AutoLocalize = false, Text = "", TextSize = 30, BackgroundTransparency = 1, Position = udim2FromOffset(22, 16), Size = UDim2.new(1, -260, 0, 34), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent4})
    local ui3 = ui.new("TextLabel", {Name = "Meta", AutoLocalize = false, RichText = true, Text = "", TextSize = 15, BackgroundTransparency = 1, Position = udim2FromOffset(22, 54), Size = UDim2.new(1, -260, 0, 20), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent4})
    local ui4 = ui.new("TextLabel", {Name = "Result", AutoLocalize = false, Text = "", TextSize = 24, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -22, 0, 14), Size = udim2FromOffset(230, 28), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent4})
    loc.Fit(ui4)
    local ui5 = ui.new("TextLabel", {Name = "Score", Text = "", TextSize = 38, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -22, 0, 42), Size = udim2FromOffset(230, 40), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent4})
    ui.new("Frame", {Name = "Rule", BackgroundTransparency = 0.4, BorderSizePixel = 0, Position = UDim2.new(0, 22, 0, 95), Size = UDim2.new(1, -44, 0, 1), BackgroundColor3 = colors.Divider, Parent = parent4})
    local parent5 = ui.new("ScrollingFrame", {Name = "Teams", Position = udim2FromOffset(0, 100), Size = UDim2.new(1, 0, 1, -100), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = colors.TextMuted, ScrollBarImageTransparency = 0.4, ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ui.List(Enum.FillDirection.Vertical, 8), (ui.Padding(12, 22, 16, 22)), Parent = parent3})
    local parent6 = ui.new("Frame", {Name = "Empty", BackgroundTransparency = 1, Visible = false, Size = UDim2.fromScale(1, 1), Parent = content})
    ui.Glyph("clock", 56, colors.TextMuted, {AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0.5, -16), Parent = parent6})
    local ui6 = ui.new("TextLabel", {Name = "Title", Text = "", TextSize = 28, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(600, 32), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent6})
    local ui7 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 16, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 38), Size = udim2FromOffset(600, 22), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = parent6})
    local parent7 = ui.new("TextButton", {Name = "Player", Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Visible = false, ZIndex = 20, (ui.Corner(16)), Parent = content})
    local parent8 = ui.new("Frame", {Name = "Panel", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(440, 360), BackgroundColor3 = colors.Panel, ZIndex = 21, ui.Corner(18), (ui.Stroke(colors.Stroke, 1.5, 0.85)), Parent = parent7})
    ui.new("TextButton", {Name = "Catch", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, ZIndex = 21, Size = UDim2.fromScale(1, 1), Parent = parent8})
    local parent9 = ui.new("Frame", {Name = "CardBox", BackgroundTransparency = 1, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 20), Size = udim2FromOffset(400, 124), Parent = parent8})
    local playerCard = PlayerCard.new({Name = "Card", Form = "lobby", ZIndex = 22, Data = {name = "", userId = 0, id = "x"}, Size = UDim2.fromScale(1, 1), Parent = parent9})
    local ui8 = ui.new("TextBox", {Name = "Username", AutoLocalize = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 160), Size = udim2FromOffset(400, 48), Text = "", TextEditable = false, ClearTextOnFocus = false, FontFace = fonts.Display, TextSize = 26, TextColor3 = colors.Text, BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.2, ZIndex = 22, (ui.Corner(12)), Parent = parent8})
    local ui9 = ui.new("TextLabel", {Name = "Hint", Text = "", TextSize = 13, BackgroundTransparency = 1, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 212), Size = udim2FromOffset(400, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = parent8})
    local ui10 = ui.new("TextLabel", {Name = "Stats", RichText = true, Text = "", TextSize = 17, BackgroundTransparency = 1, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 240), Size = udim2FromOffset(400, 22), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = parent8})
    local v62 = ui.Button({Name = "Close", Text = "CLOSE", TextSize = 18, Style = "Dark", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -18), Size = udim2FromOffset(200, 52), Parent = parent8})
    v62.Instance.ZIndex = 22

    for _, descendant in v62.Instance:GetDescendants() do
        local descendant2 = descendant

        if descendant2:IsA("GuiObject") then
            descendant2.ZIndex = math.max(descendant2.ZIndex, 22)
        end
    end

    local v66 = 0

    local function closePop()
        --[[
          name: closePop
          line: 193
          upvalues:
            parent7 (copy, index: 1)
            v66 (ref,  index: 2)
        ]]
        parent7.Visible = false
        v66 = 0
    end

    parent7.Activated:Connect(closePop)
    v62.Activated:Connect(closePop)

    local function openPop(pop, a70)
        --[[
          name: openPop
          line: 199
          upvalues:
            v66 (ref,  index: 1)
            PlayerCard (copy, index: 2)
            playerCard (copy, index: 3)
            players (copy, index: 4)
            ui8 (copy, index: 5)
            ui9 (copy, index: 6)
            ui (copy, index: 7)
            colors (copy, index: 8)
            loc (copy, index: 9)
            ui10 (copy, index: 10)
            parent7 (copy, index: 11)
            parent8 (copy, index: 12)
        ]]
        local colors2
        local v72 = pop.ps and pop.ps[a70]
        if not v72 then
            return
        end

        v66 = a70
        local v73 = a70 == pop.me
        local update = PlayerCard.Update
        local v75 = {name = v72.n, userId = if v73 then players.LocalPlayer.UserId else 0, id = if v73 then "p" .. tostring(players.LocalPlayer.UserId) else "h" .. tostring(a70)}
        v75.banner = v72.b
        v75.title = v72.ti
        v75.trophies = v72.tr
        update(playerCard, v75)
        local v76 = v72.u or v72.n
        ui8.Text = "@" .. tostring(v76)

        if ui.Touch then
            colors2 = "Their Roblox username"
            colors2 = colors
        else
            colors2 = "Their Roblox username: select it to copy"
            colors2 = colors
        end

        ui9.Text = colors2
        local v77 = colors2.Text:ToHex()
        loc.Rich(ui10, string.format("LEVEL <font color=\"#%s\">%d</font>   ·   <font color=\"#%s\">%d / %d / %d</font> K / D / A   ·   <font color=\"#%s\">%s</font> DMG", v77, tonumber(v72.lv)
            or 1, v77, v72.k or 0, v72.d or 0, v72.a or 0, v77, ui.FormatNumber(v72.dmg or 0)))
        parent7.Visible = true
        ui.Pop(parent8, 0.9)
    end

    local function paintDetail()
        --[[
          name: paintDetail
          line: 217
          upvalues:
            parent5 (copy, index: 1)
            v23 (ref,  index: 2)
            v24 (ref,  index: 3)
            resultOf (copy, index: 4)
            ui2 (copy, index: 5)
            loc (copy, index: 6)
            v6 (copy, index: 7)
            colors (copy, index: 8)
            v7 (copy, index: 9)
            ago (copy, index: 10)
            ui3 (copy, index: 11)
            ui4 (copy, index: 12)
            ui5 (copy, index: 13)
            compact (ref,  index: 14)
            ui (copy, index: 15)
            fonts (copy, index: 16)
            udim2FromOffset (copy, index: 17)
            PlayerCard (copy, index: 18)
            players (copy, index: 19)
            a14 (copy, index: 20)
            openPop (copy, index: 21)
        ]]
        local text
        local v80

        for _, child in parent5:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local pop = v23[v24]
        if not pop then
            return
        end

        local v84, textColor3 = resultOf(pop)
        ui2.Text = tostring((pop.map or ""))
        local parts = {}
        local t = loc.T
        local v88 = v6[pop.mode] or string.upper((tostring(pop.mode or "")))

        do
            local v89, tableMove, values = parts, table.move, table.pack(t(v88))
            tableMove(values, 1, values.n, 1, v89)
        end

        if type(pop.tr) == "number" and pop.tr ~= 0 then
            local stringFormat = string.format
            local v93 = if 0 < pop.tr then colors.Success else colors.Danger
            local v94 = v93:ToHex()
            local t2 = loc.T
            local stringFormat2 = string.format
            local v97 = not (0 < pop.tr) and "" or "+"
            table.insert(parts, stringFormat("<font color=\"#%s\">%s</font>", v94, t2(stringFormat2("%s%d TROPHIES", v97, pop.tr))))
        end

        if type(pop.dur) == "number" and 0 < pop.dur then
            table.insert(parts, loc.T(string.format("%d MIN", (math.max(1, (math.floor((pop.dur / 60) + 0.5)))))))
        end

        if type(pop.at) == "number" then
            local v98
            local v99 = loc.Lang()

            local success, result = pcall(
                function()
                    --[[
                      line: 239
                      upvalues:
                        pop (copy, index: 1)
                        v99 (copy, index: 2)
                        v7 (copy, index: 3)
                    ]]
                    local v102 = DateTime.fromUnixTimestamp(pop.at)
                    local v103 = v99 ~= "en" and "D MMM, LT" or "MMM D, LT"

                    return v102:FormatLocalTime(v103, v7[v99] or "en-us")
                end
            )

            if success then
                v98 = if string.find(result, "[\128-\255]") then result else string.upper(result)
            else
                v98 = loc.T(ago(pop.at))
            end

            table.insert(parts, v98)
        end

        ui3.Text = table.concat(parts, "   ·   ")
        local v104 = pop.mvp and "  ·  MVP" or ""
        ui4.Text = v84 .. v104
        ui4.TextColor3 = textColor3

        if type(pop.sc) ~= "table" then
            text = ""
        else
            text = string.format("%d – %d", (tonumber(pop.sc[1]) or 0), (tonumber(pop.sc[2]) or 0))
        end

        ui5.Text = text
        parts = compact and 48 or 56
        local v105 = compact and 40 or 60
        v84 = compact and 40 or 52
        local v106 = pop.mode ~= "gungame" and 0 or compact and 30 or 36
        local v107 = v105 * 4 + v84
        local layoutOrder = 0

        local function caption(text: string)
            --[[
              name: caption
              line: 256
              upvalues:
                layoutOrder (ref,  index: 1)
                ui (copy, index: 2)
                parent5 (copy, index: 3)
                v107 (copy, index: 4)
                fonts (copy, index: 5)
                colors (copy, index: 6)
                v105 (copy, index: 7)
                udim2FromOffset (copy, index: 8)
            ]]
            layoutOrder += 1
            local parent = ui.new("Frame", {Name = "Caption", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = layoutOrder, Parent = parent5})
            ui.new("TextLabel", {Name = "Text", TextSize = 13, BackgroundTransparency = 1, Size = UDim2.new(1, -v107, 1, 0), Text = text, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})

            for v112, v113 in {"K", "D", "A", "DMG"} do
                ui.new("TextLabel", {TextSize = 13, BackgroundTransparency = 1, Name = v113, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -(4 - v112) * v105, 0, 0), Size = udim2FromOffset(v105, 20), Text = v113, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = parent})
            end
        end

        local function row(a115, options)
            --[[
              name: row
              line: 264
              upvalues:
                layoutOrder (ref,  index: 1)
                pop (copy, index: 2)
                ui (copy, index: 3)
                parts (copy, index: 4)
                colors (copy, index: 5)
                parent5 (copy, index: 6)
                v106 (copy, index: 7)
                udim2FromOffset (copy, index: 8)
                fonts (copy, index: 9)
                compact (ref,  index: 10)
                PlayerCard (copy, index: 11)
                players (copy, index: 12)
                v107 (copy, index: 13)
                loc (copy, index: 14)
                v105 (copy, index: 15)
                v84 (copy, index: 16)
                a14 (copy, index: 17)
                openPop (copy, index: 18)
            ]]
            local backgroundTransparency
            local v118
            local textSize
            layoutOrder += 1
            local v120 = a115 == pop.me
            local newUi = ui.new
            local v122 = {Name = "Player" .. a115, Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, parts), BackgroundColor3 = colors.PanelHi}

            if v120 then
                backgroundTransparency = 0.55
            else
                backgroundTransparency = 0.8
            end

            v122.BackgroundTransparency = backgroundTransparency
            v122.LayoutOrder = layoutOrder
            v122[1] = (ui.Corner(12))
            v122.Parent = parent5
            local parent = newUi("TextButton", v122)

            if v120 then
                ui.Stroke(colors.Accent, 2, 0).Parent = parent
            end

            if 0 < v106 then
                local textSize2
                local newUi2 = ui.new
                local v126 = {Name = "Place", BackgroundTransparency = 1, Size = udim2FromOffset(v106, parts), Text = tostring((options.t
                    or a115)), FontFace = fonts.Display}

                if compact then
                    textSize2 = 18
                else
                    textSize2 = 22
                end

                v126.TextSize = textSize2
                v126.TextColor3 = if options.t == 1 then colors.Gold else colors.TextDim
                v126.Parent = parent
                newUi2("TextLabel", v126)
            end

            local newPlayerCard = PlayerCard.new
            local v128 = {Name = "Card", Form = "row"}
            local data = {}

            if type(options.u) ~= "string" or options.u == "" then
                v118 = options.n
            else
                v118 = options.u
            end

            data.name = v118
            data.userId = not v120 and 0 or players.LocalPlayer.UserId
            data.id = if v120 then "p" .. tostring(players.LocalPlayer.UserId) else "h" .. tostring(a115)
            data.banner = options.b
            data.title = options.ti
            data.trophies = options.tr
            v128.Data = data
            v128.Position = udim2FromOffset(v106, 0)
            v128.Size = UDim2.new(1, -v107 - v106, 1, 0)
            v128.Parent = parent
            newPlayerCard(v128)
            local text = options.mvp and "MVP" or not options.left and "" or loc.Pick("LEFT (match)", "LEFT")
            local newUi3 = ui.new
            local v132 = {Name = "Mark", AutoLocalize = false, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v105 * 4, 0.5, 0), Size = udim2FromOffset(v84, 20), Text = text, FontFace = fonts.Heavy}

            if compact then
                textSize = 11
            else
                textSize = 13
            end

            v132.TextSize = textSize
            v132.TextColor3 = if options.mvp then colors.Gold else colors.TextMuted
            v132.Parent = parent
            newUi3("TextLabel", v132)

            for v133, v134 in {options.k or 0, options.d or 0, options.a or 0, options.dmg or 0} do
                local newUi4 = ui.new
                local v136 = {BackgroundTransparency = 1, Name = "Stat" .. v133, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -(4 - v133) * v105, 0.5, 0), Size = udim2FromOffset(v105, 24), Text = if v133 == 4 then ui.FormatCompact(v134) else tostring(v134)}
                v136.FontFace = fonts.Display
                v136.TextSize = compact and 16 or 20
                v136.TextColor3 = if v133 == 4 then colors.TextDim else colors.Text
                v136.Parent = parent
                newUi4("TextLabel", v136)
            end

            parent.Activated:Connect(
                function()
                    --[[
                      line: 281
                      upvalues:
                        a14 (copy, index: 1)
                        openPop (copy, index: 2)
                        pop (copy, index: 3)
                        a115 (copy, index: 4)
                    ]]
                    a14.Sounds.Play("Click")
                    openPop(pop, a115)
                end
            )
        end

        if type(pop.ps) ~= "table" then
            v80 = {}
        else
            v80 = pop.ps
        end

        if pop.mode ~= "gungame" then
            local t3 = v80[pop.me] and v80[pop.me].t
            caption("YOUR TEAM")

            for v138, options in v80 do
                if options.t == t3 then
                    row(v138, options)
                end
            end

            layoutOrder += 1
            ui.new("Frame", {Name = "Gap", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 6), LayoutOrder = layoutOrder, Parent = parent5})
            caption("ENEMY TEAM")

            for v140, options in v80 do
                if options.t ~= t3 then
                    row(v140, options)
                end
            end
        else
            caption("STANDINGS")

            for v142, options in v80 do
                row(v142, options)
            end
        end

        parent5.CanvasPosition = Vector2.zero
    end

    local v144 = {}

    local function paintSelection()
        --[[
          name: paintSelection
          line: 314
          upvalues:
            v144 (ref,  index: 1)
            v24 (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        for v146, v147 in v144 do
            local v148 = v146 == v24
            v147.stroke.Color = if v148 then colors.Accent else colors.Stroke
            v147.stroke.Transparency = v148 and 0 or 0.88
            v147.stroke.Thickness = v148 and 2 or 1.5
            v147.frame.BackgroundTransparency = v148 and 0.1 or 0.35
        end
    end

    local function select(key)
        --[[
          name: select
          line: 323
          upvalues:
            v23 (ref,  index: 1)
            v24 (ref,  index: 2)
            parent7 (copy, index: 3)
            v66 (ref,  index: 4)
            paintSelection (copy, index: 5)
            paintDetail (copy, index: 6)
        ]]
        if not v23[key] then
            return
        end

        v24 = key
        parent7.Visible = false
        v66 = 0
        paintSelection()
        paintDetail()
    end

    local function paintList()
        --[[
          name: paintList
          line: 332
          upvalues:
            v144 (ref,  index: 1)
            compact (ref,  index: 2)
            v23 (ref,  index: 3)
            resultOf (copy, index: 4)
            ui (copy, index: 5)
            colors (copy, index: 6)
            parent2 (copy, index: 7)
            udim2FromOffset (copy, index: 8)
            theme (copy, index: 9)
            fonts (copy, index: 10)
            loc (copy, index: 11)
            v6 (copy, index: 12)
            ago (copy, index: 13)
            v24 (ref,  index: 14)
            a14 (copy, index: 15)
            parent7 (copy, index: 16)
            v66 (ref,  index: 17)
            paintSelection (copy, index: 18)
            paintDetail (copy, index: 19)
        ]]
        for _, v153 in v144 do
            v153.frame:Destroy()
        end

        v144 = {}
        local v154 = compact and 62 or 74

        for layoutOrder, v156 in v23 do
            local text
            local textSize
            local text2
            local v160, v161 = resultOf(v156)
            local ui2 = ui.new("TextButton", {Name = "Match" .. layoutOrder, Text = "", AutoButtonColor = false, Size = UDim2.new(1, -4, 0, v154), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.35, LayoutOrder = layoutOrder, (ui.Corner(12)), Parent = parent2})
            local stroke = ui.Stroke(colors.Stroke, 1.5, 0.88)
            stroke.Parent = ui2
            ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(0, 10), Size = UDim2.new(0, 5, 1, -20), BackgroundColor3 = v161, BorderSizePixel = 0, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
            local v164 = compact and 14 or 18
            local v165 = compact and 8 or 11
            local newUi = ui.new
            local v167 = {Name = "Result", AutoLocalize = false, BackgroundTransparency = 1, Position = udim2FromOffset(v164, v165), Size = UDim2.new(0.6, -v164, 0, 24)}
            local v168 = v156.mvp and "  · MVP" or ""
            v167.Text = v160 .. v168
            v167.FontFace = fonts.Display
            v167.TextSize = compact and 17 or 20
            v167.TextColor3 = v161
            v167.TextXAlignment = Enum.TextXAlignment.Left
            v167.Parent = ui2
            newUi("TextLabel", v167)
            local newUi2 = ui.new
            local v170 = {Name = "Score", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, v165 - 1), Size = UDim2.new(0.4, -14, 0, 26)}

            if type(v156.sc) == "table" then
                text = string.format("%d – %d", (tonumber(v156.sc[1]) or 0), (tonumber(v156.sc[2]) or 0))
            else
                text = ""
            end

            v170.Text = text
            v170.FontFace = fonts.Display
            v170.TextSize = compact and 18 or 22
            v170.TextColor3 = colors.Text
            v170.TextXAlignment = Enum.TextXAlignment.Right
            v170.Parent = ui2
            newUi2("TextLabel", v170)
            local newUi3 = ui.new
            local v172 = {Name = "Sub", AutoLocalize = false, BackgroundTransparency = 1}
            local v173 = compact and 25 or 30
            v172.Position = udim2FromOffset(v164, v165 + v173)
            v172.Size = UDim2.new(0.7, -v164, 0, 18)
            local stringFormat = string.format
            local t = loc.T
            local v176 = v6[v156.mode] or tostring((v156.mode or ""))
            v172.Text = stringFormat("%s · %s", t(v176), (tostring(v156.map or "")))
            v172.FontFace = fonts.SemiBold

            if compact then
                textSize = 12
            else
                textSize = 14
            end

            v172.TextSize = textSize
            v172.TextColor3 = colors.TextDim
            v172.TextXAlignment = Enum.TextXAlignment.Left
            v172.TextTruncate = Enum.TextTruncate.AtEnd
            v172.Parent = ui2
            newUi3("TextLabel", v172)
            local newUi4 = ui.new
            local v178 = {Name = "Ago", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0)}
            local newUDim2 = UDim2.new
            local v180 = compact and 25 or 30
            v178.Position = newUDim2(1, -14, 0, v165 + v180)
            v178.Size = UDim2.new(0.3, -14, 0, 18)

            if type(v156.at) == "number" then
                text2 = ago(v156.at)
            else
                text2 = ""
            end

            v178.Text = text2
            v178.FontFace = fonts.SemiBold
            v178.TextSize = compact and 12 or 13
            v178.TextColor3 = colors.TextMuted
            v178.TextXAlignment = Enum.TextXAlignment.Right
            v178.Parent = ui2
            newUi4("TextLabel", v178)

            ui2.Activated:Connect(
                function()
                    --[[
                      line: 350
                      upvalues:
                        v24 (ref,  index: 1)
                        layoutOrder (copy, index: 2)
                        a14 (copy, index: 3)
                        v23 (ref,  index: 4)
                        parent7 (copy, index: 5)
                        v66 (ref,  index: 6)
                        paintSelection (copy, index: 7)
                        paintDetail (copy, index: 8)
                    ]]
                    if v24 ~= layoutOrder then
                        a14.Sounds.Play("Click")
                        local layoutOrder2 = layoutOrder

                        if v23[layoutOrder2] then
                            v24 = layoutOrder2
                            parent7.Visible = false
                            v66 = 0
                            paintSelection()
                            paintDetail()
                        end
                    end
                end
            )

            v144[layoutOrder] = {frame = ui2, stroke = stroke}
        end

        paintSelection()
    end

    local function paintAll()
        --[[
          name: paintAll
          line: 361
          upvalues:
            v23 (ref,  index: 1)
            parent6 (copy, index: 2)
            parent (copy, index: 3)
            parent3 (copy, index: 4)
            ui6 (copy, index: 5)
            loading (ref,  index: 6)
            failed (ref,  index: 7)
            ui7 (copy, index: 8)
            v24 (ref,  index: 9)
            paintList (copy, index: 10)
            paintDetail (copy, index: 11)
        ]]
        local visible = #v23 == 0
        parent6.Visible = visible
        parent.Visible = not visible
        parent3.Visible = not visible

        if visible then
            ui6.Text = loading and "Loading your matches..."
                or failed and "Couldn't load your matches"
                or "No matches yet"
            ui7.Text = loading and "" or failed and "Try again in a moment." or "Play a match and it shows up here."

            return
        end

        v24 = math.clamp(v24, 1, #v23)
        paintList()
        paintDetail()
    end

    local function layout()
        --[[
          name: layout
          line: 377
          upvalues:
            Cards (copy, index: 1)
            v39 (copy, index: 2)
            compact (ref,  index: 3)
            ui (copy, index: 4)
            parent (copy, index: 5)
            udim2FromOffset (copy, index: 6)
            parent3 (copy, index: 7)
            parent4 (copy, index: 8)
            ui2 (copy, index: 9)
            ui5 (copy, index: 10)
            ui4 (copy, index: 11)
            ui3 (copy, index: 12)
            parent5 (copy, index: 13)
            parent8 (copy, index: 14)
            parent9 (copy, index: 15)
            ui8 (copy, index: 16)
            ui9 (copy, index: 17)
            ui10 (copy, index: 18)
            v62 (copy, index: 19)
            v23 (ref,  index: 20)
            parent6 (copy, index: 21)
            ui6 (copy, index: 22)
            loading (ref,  index: 23)
            failed (ref,  index: 24)
            ui7 (copy, index: 25)
            v24 (ref,  index: 26)
            paintList (copy, index: 27)
            paintDetail (copy, index: 28)
        ]]
        local clampedValue
        local v186 = Cards.LargeWindow(v39, 1180, 760)
        compact = ui.Compact
        local v187 = v186 - 44

        if compact then
            clampedValue = 250
        else
            clampedValue = math.clamp(math.floor(v187 * 0.32), 340, 420)
        end

        local v188 = compact and 12 or 20
        parent.Position = udim2FromOffset(0, 0)
        parent.Size = UDim2.new(0, clampedValue, 1, 0)
        parent3.Position = udim2FromOffset(clampedValue + v188, 0)
        parent3.Size = UDim2.new(1, -(clampedValue + v188), 1, 0)
        local newUDim2 = UDim2.new
        local v190 = compact and 84 or 96
        parent4.Size = newUDim2(1, 0, 0, v190)
        ui2.TextSize = compact and 24 or 30
        ui5.TextSize = compact and 30 or 38
        ui4.TextSize = compact and 20 or 24
        ui3.TextSize = compact and 13 or 15
        local v191 = compact and 46 or 54
        ui3.Position = udim2FromOffset(22, v191)
        local v192 = compact and 88 or 100
        parent5.Position = udim2FromOffset(0, v192)
        local newUDim22 = UDim2.new
        local v194 = compact and 88 or 100
        parent5.Size = newUDim22(1, 0, 1, -v194)

        if compact then
            parent8.Size = udim2FromOffset(380, 286)
            parent9.Position = UDim2.new(0.5, 0, 0, 14)
            parent9.Size = udim2FromOffset(340, 100)
            ui8.Position = UDim2.new(0.5, 0, 0, 124)
            ui8.Size = udim2FromOffset(340, 40)
            ui8.TextSize = 22
            ui9.Position = UDim2.new(0.5, 0, 0, 168)
            ui10.Position = UDim2.new(0.5, 0, 0, 190)
            ui10.Size = udim2FromOffset(360, 20)
            ui10.TextSize = 14
            v62.Instance.Size = udim2FromOffset(170, 44)
            v62.Instance.Position = UDim2.new(0.5, 0, 1, -14)
        else
            parent8.Size = udim2FromOffset(440, 360)
            parent9.Position = UDim2.new(0.5, 0, 0, 20)
            parent9.Size = udim2FromOffset(400, 124)
            ui8.Position = UDim2.new(0.5, 0, 0, 160)
            ui8.Size = udim2FromOffset(400, 48)
            ui8.TextSize = 26
            ui9.Position = UDim2.new(0.5, 0, 0, 212)
            ui10.Position = UDim2.new(0.5, 0, 0, 240)
            ui10.Size = udim2FromOffset(400, 22)
            ui10.TextSize = 17
            v62.Instance.Size = udim2FromOffset(200, 52)
            v62.Instance.Position = UDim2.new(0.5, 0, 1, -18)
        end

        v39.Refit()
        local visible = #v23 == 0
        parent6.Visible = visible
        parent.Visible = not visible
        parent3.Visible = not visible

        if visible then
            ui6.Text = loading and "Loading your matches..."
                or failed and "Couldn't load your matches"
                or "No matches yet"
            ui7.Text = loading and "" or failed and "Try again in a moment." or "Play a match and it shows up here."

            return
        end

        v24 = math.clamp(v24, 1, #v23)
        paintList()
        paintDetail()
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 427
              upvalues:
                v39 (copy, index: 1)
                layout (copy, index: 2)
            ]]
            if v39.Root.Visible then
                layout()
            end
        end
    )

    local function fetch()
        --[[
          name: fetch
          line: 433
          upvalues:
            loading (ref,  index: 1)
            failed (ref,  index: 2)
            v23 (ref,  index: 3)
            parent6 (copy, index: 4)
            parent (copy, index: 5)
            parent3 (copy, index: 6)
            ui6 (copy, index: 7)
            ui7 (copy, index: 8)
            v24 (ref,  index: 9)
            paintList (copy, index: 10)
            paintDetail (copy, index: 11)
            remotes (copy, index: 12)
            v39 (copy, index: 13)
        ]]
        loading = true
        failed = false

        if #v23 == 0 then
            local visible = #v23 == 0
            parent6.Visible = visible
            parent.Visible = not visible
            parent3.Visible = not visible

            if visible then
                local text = loading and "Loading your matches..."
                    or failed and "Couldn't load your matches"
                    or "No matches yet"
                ui6.Text = text
                local text2 = loading and ""
                    or failed and "Try again in a moment."
                    or "Play a match and it shows up here."
                ui7.Text = text2
            else
                v24 = math.clamp(v24, 1, #v23)
                paintList()
                paintDetail()
            end
        end

        task.spawn(
            function()
                --[[
                  line: 438
                  upvalues:
                    remotes (copy, index: 1)
                    loading (ref,  index: 2)
                    v23 (ref,  index: 3)
                    v24 (ref,  index: 4)
                    failed (ref,  index: 5)
                    v39 (copy, index: 6)
                    parent6 (copy, index: 7)
                    parent (copy, index: 8)
                    parent3 (copy, index: 9)
                    ui6 (copy, index: 10)
                    ui7 (copy, index: 11)
                    paintList (copy, index: 12)
                    paintDetail (copy, index: 13)
                ]]
                local v200, v201 = remotes.Invoke("MatchHistory")
                loading = false

                if v200 and type(v201) == "table" then
                    v23 = v201
                    v24 = 1
                elseif #v23 == 0 then
                    failed = true
                end

                if v39.Root.Visible then
                    local visible = #v23 == 0
                    parent6.Visible = visible
                    parent.Visible = not visible
                    parent3.Visible = not visible

                    if visible then
                        ui6.Text = loading and "Loading your matches..."
                            or failed and "Couldn't load your matches"
                            or "No matches yet"
                        ui7.Text = loading and ""
                            or failed and "Try again in a moment."
                            or "Play a match and it shows up here."
                    else
                        v24 = math.clamp(v24, 1, #v23)
                        paintList()
                        paintDetail()
                    end
                end
            end
        )
    end

    a14.State.PlayerStateChanged:Connect(
        function(a203)
            --[[
              line: 454
              upvalues:
                a14 (copy, index: 1)
            ]]
            if a203 == "Match" and a14.MenuManager.IsOpen("History") then
                a14.MenuManager.Close("History", true)
            end
        end
    )

    a14.MenuManager.Register(
        "History",
        {
            open = (function()
                --[[
                  name: open
                  line: 461
                  upvalues:
                    parent7 (copy, index: 1)
                    v66 (ref,  index: 2)
                    layout (copy, index: 3)
                    v39 (copy, index: 4)
                    parent2 (copy, index: 5)
                    loading (ref,  index: 6)
                    failed (ref,  index: 7)
                    v23 (ref,  index: 8)
                    parent6 (copy, index: 9)
                    parent (copy, index: 10)
                    parent3 (copy, index: 11)
                    ui6 (copy, index: 12)
                    ui7 (copy, index: 13)
                    v24 (ref,  index: 14)
                    paintList (copy, index: 15)
                    paintDetail (copy, index: 16)
                    remotes (copy, index: 17)
                ]]
                parent7.Visible = false
                v66 = 0
                layout()
                v39:Open()
                parent2.CanvasPosition = Vector2.zero
                loading = true
                failed = false

                if #v23 == 0 then
                    local visible = #v23 == 0
                    parent6.Visible = visible
                    parent.Visible = not visible
                    parent3.Visible = not visible

                    if visible then
                        local text = loading and "Loading your matches..."
                            or failed and "Couldn't load your matches"
                            or "No matches yet"
                        ui6.Text = text
                        local text2 = loading and ""
                            or failed and "Try again in a moment."
                            or "Play a match and it shows up here."
                        ui7.Text = text2
                    else
                        v24 = math.clamp(v24, 1, #v23)
                        paintList()
                        paintDetail()
                    end
                end

                task.spawn(
                    function()
                        --[[
                          line: 438
                          upvalues:
                            remotes (copy, index: 1)
                            loading (ref,  index: 2)
                            v23 (ref,  index: 3)
                            v24 (ref,  index: 4)
                            failed (ref,  index: 5)
                            v39 (copy, index: 6)
                            parent6 (copy, index: 7)
                            parent (copy, index: 8)
                            parent3 (copy, index: 9)
                            ui6 (copy, index: 10)
                            ui7 (copy, index: 11)
                            paintList (copy, index: 12)
                            paintDetail (copy, index: 13)
                        ]]
                        local v207, v208 = remotes.Invoke("MatchHistory")
                        loading = false

                        if v207 and type(v208) == "table" then
                            v23 = v208
                            v24 = 1
                        elseif #v23 == 0 then
                            failed = true
                        end

                        if v39.Root.Visible then
                            local visible = #v23 == 0
                            parent6.Visible = visible
                            parent.Visible = not visible
                            parent3.Visible = not visible

                            if visible then
                                ui6.Text = loading and "Loading your matches..."
                                    or failed and "Couldn't load your matches"
                                    or "No matches yet"
                                ui7.Text = loading and ""
                                    or failed and "Try again in a moment."
                                    or "Play a match and it shows up here."
                            else
                                v24 = math.clamp(v24, 1, #v23)
                                paintList()
                                paintDetail()
                            end
                        end
                    end
                )
            end),
            close = (function(a210)
                --[[
                  name: close
                  line: 468
                  upvalues:
                    parent7 (copy, index: 1)
                    v66 (ref,  index: 2)
                    v39 (copy, index: 3)
                ]]
                parent7.Visible = false
                v66 = 0
                v39:Close(a210)
            end),
            select = (function()
                --[[
                  name: select
                  line: 472
                  upvalues:
                    v144 (ref, index: 1)
                    v24 (ref, index: 2)
                ]]
                return if const v211 = v144[v24] then v211.frame else nil
            end)
        }
    )

    if runService:IsStudio() and a14.Debug then
        local function mock()
            --[[
              name: mock
              line: 480
            ]]
            local v213 = {"Nansk1p", "FrostBiteKid", "PineNeedle", "xX_Raven_Xx", "Moss", "TMS_Bolt", "TMS_Ash", "TMS_Gale", "Pyro", "Wren"}

            local function p(key: number, t: number, k: number, d: number, a: number, dmg: number, a221)
                --[[
                  name: p
                  line: 482
                  upvalues:
                    v213 (copy, index: 1)
                ]]
                local v222 = {uid = 0, n = v213[key], u = string.lower(v213[key]), id = "p" .. key, t = t, k = k, d = d, a = a, dmg = dmg, lv = (key * 4) + 10, tr = (key * 450) + 300, b = if key % 3 ~= 0 then "default" else "s1_wolf"}
                v222.ti = key % 2 ~= 0 and "" or "s1_immortal"
                local v223 = a221 or {}

                for v224, v225 in v223 do
                    v222[v224] = v225
                end

                return v222
            end

            local unixTime = os.time()
            local v227 = {mode = "3v3", map = "Frostfang Pass", mid = "FrostfangPass", dur = 420, won = true, mvp = true, tr = 24, me = 1, at = unixTime - 600, sc = {3, 1}, ps = {p(1, 1, 9, 2, 4, 1840, {mvp = true}), p(2, 1, 4, 3, 6, 990), p(3, 1, 3, 4, 2, 760), p(6, 2, 5, 5, 1, 1210), p(7, 2, 2, 6, 3, 640), (p(8, 2, 1, 5, 0, 420, {left = true}))}}
            local v228 = {mode = "2v2", map = "Overgrown Ruins", mid = "OvergrownRuins", dur = 300, won = true, tr = 10, me = 1, at = unixTime - 3600, sc = {3, 2}, ps = {p(1, 1, 6, 4, 3, 1320, {mvp = true}), p(2, 1, 4, 5, 2, 980), p(6, 2, 5, 4, 2, 1100), (p(7, 2, 4, 5, 1, 860))}}
            local v229 = {mode = "gungame", map = "Ember Canyon", mid = "EmberCanyon", dur = 300, won = false, place = 2, me = 2, at = unixTime - 7200, ps = {p(9, 1, 18, 4, 0, 2400, {mvp = true}), p(1, 2, 15, 6, 0, 2100), p(4, 3, 12, 9, 0, 1700), p(5, 4, 9, 9, 0, 1300), p(10, 5, 6, 11, 0, 900), (p(3, 6, 4, 12, 0, 600))}}

            return {
                v227,
                v228,
                v229,
                {mode = "1v1", map = "Overgrown Ruins", mid = "OvergrownRuins", dur = 240, won = false, tr = -18, me = 1, at = unixTime - 90000, sc = {1, 3}, ps = {p(1, 1, 1, 3, 0, 380), (p(6, 2, 3, 1, 0, 520))}},
                {mode = "3v3", map = "Frostfang Pass", mid = "FrostfangPass", dur = 180, won = false, left = true, tr = -20, me = 1, at = unixTime - 2e+05, sc = {0, 2}, ps = {p(1, 1, 0, 2, 0, 120, {left = true}), p(2, 1, 1, 2, 1, 300), p(3, 1, 2, 1, 0, 410), p(6, 2, 4, 1, 0, 700), p(7, 2, 2, 1, 1, 520), (p(8, 2, 0, 2, 2, 210))}}
            }
        end

        a14.Debug.history = function(a230, a231)
            --[[
              line: 498
              upvalues:
                a14 (copy, index: 1)
                loading (ref,  index: 2)
                failed (ref,  index: 3)
                v23 (ref,  index: 4)
                mock (copy, index: 5)
                v24 (ref,  index: 6)
                parent6 (copy, index: 7)
                parent (copy, index: 8)
                parent3 (copy, index: 9)
                ui6 (copy, index: 10)
                ui7 (copy, index: 11)
                paintList (copy, index: 12)
                paintDetail (copy, index: 13)
                parent7 (copy, index: 14)
                v66 (ref,  index: 15)
                paintSelection (copy, index: 16)
                openPop (copy, index: 17)
            ]]
            if not a14.MenuManager.IsOpen("History") then
                a14.MenuManager.Open("History")
            end

            if a230 == "mock" then
                task.wait(0.3)
                loading = false
                failed = false
                v23 = mock()
                v24 = 1
                local visible = #v23 == 0
                parent6.Visible = visible
                parent.Visible = not visible
                parent3.Visible = not visible

                if visible then
                    ui6.Text = loading and "Loading your matches..."
                        or failed and "Couldn't load your matches"
                        or "No matches yet"
                    ui7.Text = loading and ""
                        or failed and "Try again in a moment."
                        or "Play a match and it shows up here."
                else
                    v24 = math.clamp(v24, 1, #v23)
                    paintList()
                    paintDetail()
                end
            elseif a230 == "select" then
                local number = tonumber(a231) or 1

                if v23[number] then
                    v24 = number
                    parent7.Visible = false
                    v66 = 0
                    paintSelection()
                    paintDetail()
                end
            elseif a230 == "player" then
                if const pop = v23[v24] then
                    openPop(pop, (tonumber(a231) or 1))
                end
            elseif a230 == "close" then
                parent7.Visible = false
                v66 = 0
            end

            return {count = #v23, selected = v24, popup = v66, loading = loading, failed = failed}
        end
    end
end

return v5