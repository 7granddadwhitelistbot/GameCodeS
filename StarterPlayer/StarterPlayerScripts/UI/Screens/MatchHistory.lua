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
      line: 31
    ]]
    local v10 = 11 <= a9 % 100 and a9 % 100 <= 13 and "TH"
        or a9 % 10 ~= 1 and (a9 % 10 ~= 2 and (a9 % 10 ~= 3 and "TH" or "RD") or "ND")
        or "ST"
    return tostring(a9) .. v10
end

local function ago(at)
    --[[
      name: ago
      line: 36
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
      line: 48
      upvalues:
        players (copy, index: 1)
        PlayerCard (copy, index: 2)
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
          line: 55
          upvalues:
            loc (copy, index: 1)
        ]]
        return loc.Pick("LEFT (match)", "LEFT")
    end

    local v23 = {}
    local v24 = nil

    local function meId()
        --[[
          name: meId
          line: 61
          upvalues:
            v24 (ref,  index: 1)
            players (copy, index: 2)
        ]]
        if v24 then
            return tonumber(v24.uid) or 0
        end

        return players.LocalPlayer.UserId
    end

    local v26 = 1
    local compact = false
    local loading = false
    local failed = false

    local function resultOf(a31)
        --[[
          name: resultOf
          line: 70
          upvalues:
            loc (copy, index: 1)
            colors (copy, index: 2)
        ]]
        if a31.mode ~= "gungame" then
            if a31.left then
                return loc.Pick("LEFT (match)", "LEFT"), colors.Danger
            end

            local t = loc.T
            local v33 = a31.won and "VICTORY" or "DEFEAT"
            local v34 = t(v33)

            if a31.won then
                return v34, colors.Success
            end

            return v34, colors.Danger
        end

        local number = tonumber(a31.place) or 0
        local t = loc.T
        local v37 = 11 <= number % 100 and number % 100 <= 13 and "TH"
            or number % 10 ~= 1 and (number % 10 ~= 2 and (number % 10 ~= 3 and "TH" or "RD") or "ND")
            or "ST"
        local v38 = t((tostring(number) .. v37) .. " PLACE")

        if number == 1 then
            return v38, colors.Gold
        end

        if number <= 3 then
            return v38, colors.Success
        end

        return v38, colors.TextDim
    end

    local function scoreOf(a40)
        --[[
          name: scoreOf
          line: 80
        ]]
        if type(a40.sc) ~= "table" then
            return ""
        end

        return string.format("%d – %d", (tonumber(a40.sc[1]) or 0), (tonumber(a40.sc[2]) or 0))
    end

    local v41 = ui.Window(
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
                  line: 97
                  upvalues:
                    a14 (copy, index: 1)
                ]]
                a14.MenuManager.Close("History")
            end)
        }
    )
    local content = v41.Content

    local function panel(name: string)
        --[[
          name: panel
          line: 103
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
    local title = v41.Root:FindFirstChild("Title", true)
    local subtitle = v41.Root:FindFirstChild("Subtitle", true)

    local function paintTitle()
        --[[
          name: paintTitle
          line: 167
          upvalues:
            title (copy, index: 1)
            v24 (ref,  index: 2)
            subtitle (copy, index: 3)
        ]]
        if title and title:IsA("TextLabel") then
            title.Text = not v24 and "MATCH HISTORY" or "MATCH HISTORY  ·  @" .. tostring(v24.name)
        end

        if subtitle and subtitle:IsA("TextLabel") then
            subtitle.Text = v24 and "Their last 20 matches. Tap a player to see their card"
                or "Your last 20 matches. Tap a player to see their card"
        end
    end

    local parent7 = ui.new("TextButton", {Name = "Player", Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Visible = false, ZIndex = 20, (ui.Corner(16)), Parent = content})
    local parent8 = ui.new("Frame", {Name = "Panel", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(440, 360), BackgroundColor3 = colors.Panel, ZIndex = 21, ui.Corner(18), (ui.Stroke(colors.Stroke, 1.5, 0.85)), Parent = parent7})
    ui.new("TextButton", {Name = "Catch", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, ZIndex = 21, Size = UDim2.fromScale(1, 1), Parent = parent8})
    local parent9 = ui.new("Frame", {Name = "CardBox", BackgroundTransparency = 1, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 20), Size = udim2FromOffset(400, 124), Parent = parent8})
    local playerCard = PlayerCard.new({Name = "Card", Form = "lobby", ZIndex = 22, Data = {name = "", userId = 0, id = "x"}, Size = UDim2.fromScale(1, 1), Parent = parent9})
    local ui8 = ui.new("TextBox", {Name = "Username", AutoLocalize = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 160), Size = udim2FromOffset(400, 48), Text = "", TextEditable = false, ClearTextOnFocus = false, FontFace = fonts.Display, TextSize = 26, TextColor3 = colors.Text, BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.2, ZIndex = 22, (ui.Corner(12)), Parent = parent8})
    local ui9 = ui.new("TextLabel", {Name = "Hint", Text = "", TextSize = 13, BackgroundTransparency = 1, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 212), Size = udim2FromOffset(400, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = parent8})
    local ui10 = ui.new("TextLabel", {Name = "Stats", RichText = true, Text = "", TextSize = 17, BackgroundTransparency = 1, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 240), Size = udim2FromOffset(400, 22), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = parent8})
    local v67 = ui.Button({Name = "Close", Text = "CLOSE", TextSize = 18, Style = "Dark", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -18), Size = udim2FromOffset(200, 52), Parent = parent8})
    v67.Instance.ZIndex = 22

    for _, descendant in v67.Instance:GetDescendants() do
        local descendant2 = descendant

        if descendant2:IsA("GuiObject") then
            descendant2.ZIndex = math.max(descendant2.ZIndex, 22)
        end
    end

    local v71 = 0

    local function closePop()
        --[[
          name: closePop
          line: 212
          upvalues:
            parent7 (copy, index: 1)
            v71 (ref,  index: 2)
        ]]
        parent7.Visible = false
        v71 = 0
    end

    parent7.Activated:Connect(closePop)
    v67.Activated:Connect(closePop)

    local function openPop(pop, a75)
        --[[
          name: openPop
          line: 218
          upvalues:
            v71 (ref,  index: 1)
            PlayerCard (copy, index: 2)
            playerCard (copy, index: 3)
            v24 (ref,  index: 4)
            players (copy, index: 5)
            ui8 (copy, index: 6)
            ui9 (copy, index: 7)
            ui (copy, index: 8)
            colors (copy, index: 9)
            loc (copy, index: 10)
            ui10 (copy, index: 11)
            parent7 (copy, index: 12)
            parent8 (copy, index: 13)
        ]]
        local v76
        local id
        local colors2
        local v79 = pop.ps and pop.ps[a75]
        if not v79 then
            return
        end

        v71 = a75
        local v80 = a75 == pop.me
        local update = PlayerCard.Update
        local v82 = {name = v79.n}

        if v80 then
            v76 = if v24 then tonumber(v24.uid) or 0 else players.LocalPlayer.UserId
        else
            v76 = 0
        end

        v82.userId = v76

        if v80 then
            local v83 = if v24 then tonumber(v24.uid) or 0 else players.LocalPlayer.UserId
            id = "p" .. tostring(v83)
        else
            id = "h" .. tostring(a75)
        end

        v82.id = id
        v82.banner = v79.b
        v82.title = v79.ti
        v82.trophies = v79.tr
        update(playerCard, v82)
        local v84 = v79.u or v79.n
        ui8.Text = "@" .. tostring(v84)

        if ui.Touch then
            colors2 = "Their Roblox username"
            colors2 = colors
        else
            colors2 = "Their Roblox username: select it to copy"
            colors2 = colors
        end

        ui9.Text = colors2
        local v85 = colors2.Text:ToHex()
        local rich = loc.Rich
        local stringFormat = string.format
        local number = tonumber(v79.lv) or 1
        rich(ui10, stringFormat("LEVEL <font color=\"#%s\">%d</font>   ·   <font color=\"#%s\">%d / %d / %d</font> K / D / A   ·   <font color=\"#%s\">%s</font> DMG", v85, number, v85, v79.k
            or 0, v79.d or 0, v79.a or 0, v85, ui.FormatNumber(v79.dmg or 0)))
        parent7.Visible = true
        ui.Pop(parent8, 0.9)
    end

    local function paintDetail()
        --[[
          name: paintDetail
          line: 236
          upvalues:
            parent5 (copy, index: 1)
            v23 (ref,  index: 2)
            v26 (ref,  index: 3)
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
            v24 (ref,  index: 19)
            players (copy, index: 20)
            a14 (copy, index: 21)
            openPop (copy, index: 22)
        ]]
        local text
        local v91
        local v92
        local v93

        for _, child in parent5:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local pop = v23[v26]
        if not pop then
            return
        end

        local v97, textColor3 = resultOf(pop)
        ui2.Text = tostring((pop.map or ""))
        local parts = {}
        local t = loc.T
        local v101 = v6[pop.mode] or string.upper((tostring(pop.mode or "")))

        do
            local v102, tableMove, values = parts, table.move, table.pack(t(v101))
            tableMove(values, 1, values.n, 1, v102)
        end

        if type(pop.tr) == "number" and pop.tr ~= 0 then
            local stringFormat = string.format
            local v106 = if 0 < pop.tr then colors.Success else colors.Danger
            local v107 = v106:ToHex()
            local t2 = loc.T
            local stringFormat2 = string.format
            local v110 = not (0 < pop.tr) and "" or "+"
            table.insert(parts, stringFormat("<font color=\"#%s\">%s</font>", v107, t2(stringFormat2("%s%d TROPHIES", v110, pop.tr))))
        end

        if type(pop.dur) == "number" and 0 < pop.dur then
            table.insert(parts, loc.T(string.format("%d MIN", (math.max(1, (math.floor((pop.dur / 60) + 0.5)))))))
        end

        if type(pop.at) == "number" then
            local v111
            local v112 = loc.Lang()

            local success, result = pcall(
                function()
                    --[[
                      line: 258
                      upvalues:
                        pop (copy, index: 1)
                        v112 (copy, index: 2)
                        v7 (copy, index: 3)
                    ]]
                    local v115 = DateTime.fromUnixTimestamp(pop.at)
                    local v116 = v112 ~= "en" and "D MMM, LT" or "MMM D, LT"

                    return v115:FormatLocalTime(v116, v7[v112] or "en-us")
                end
            )

            if success then
                v111 = if string.find(result, "[\128-\255]") then result else string.upper(result)
            else
                v111 = loc.T(ago(pop.at))
            end

            table.insert(parts, v111)
        end

        ui3.Text = table.concat(parts, "   ·   ")
        local v117 = pop.mvp and "  ·  MVP" or ""
        ui4.Text = v97 .. v117
        ui4.TextColor3 = textColor3

        if type(pop.sc) ~= "table" then
            text = ""
        else
            text = string.format("%d – %d", (tonumber(pop.sc[1]) or 0), (tonumber(pop.sc[2]) or 0))
        end

        ui5.Text = text
        parts = compact and 48 or 56
        local v118 = compact and 40 or 60
        v97 = compact and 40 or 52
        local v119 = pop.mode ~= "gungame" and 0 or compact and 30 or 36
        local v120 = 0

        if type(pop.ps) ~= "table" then
            v91 = {}
        else
            v91 = pop.ps
        end

        v92 = v120

        for _, v122 in v91 do
            if tonumber(v122.pt) then
                if compact then
                    v92 = 44
                else
                    v92 = 58
                end
            end
        end

        local v123 = (v118 * 4) + v97 + v92
        local layoutOrder = 0

        local function caption(text)
            --[[
              name: caption
              line: 282
              upvalues:
                layoutOrder (ref,  index: 1)
                ui (copy, index: 2)
                parent5 (copy, index: 3)
                v123 (copy, index: 4)
                fonts (copy, index: 5)
                colors (copy, index: 6)
                v92 (ref,  index: 7)
                v118 (copy, index: 8)
                v97 (copy, index: 9)
                udim2FromOffset (copy, index: 10)
                compact (ref,  index: 11)
            ]]
            layoutOrder += 1
            local parent = ui.new("Frame", {Name = "Caption", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = layoutOrder, Parent = parent5})
            ui.new("TextLabel", {Name = "Text", TextSize = 13, BackgroundTransparency = 1, Size = UDim2.new(1, -v123, 1, 0), Text = text, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})

            if 0 < v92 then
                local maxTextSize
                local newUi = ui.new
                local v130 = {Name = "Party", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, (-v118 * 4) - v97, 0, 0), Size = udim2FromOffset(v92, 20), Text = "PARTY", TextScaled = true, FontFace = fonts.Heavy, TextSize = 13, TextColor3 = colors.TextMuted, BackgroundTransparency = 1}
                local newUi2 = ui.new
                local v132 = {MinTextSize = 7}

                if compact then
                    maxTextSize = 11
                else
                    maxTextSize = 13
                end

                v132.MaxTextSize = maxTextSize
                v130[1] = (newUi2("UITextSizeConstraint", v132))
                v130.Parent = parent
                newUi("TextLabel", v130)
            end

            for v133, v134 in {"K", "D", "A", "DMG"} do
                ui.new("TextLabel", {TextSize = 13, BackgroundTransparency = 1, Name = v134, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -(4 - v133) * v118, 0, 0), Size = udim2FromOffset(v118, 20), Text = v134, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = parent})
            end
        end

        local function row(a136, options)
            --[[
              name: row
              line: 293
              upvalues:
                layoutOrder (ref,  index: 1)
                pop (copy, index: 2)
                ui (copy, index: 3)
                parts (copy, index: 4)
                colors (copy, index: 5)
                parent5 (copy, index: 6)
                v119 (copy, index: 7)
                udim2FromOffset (copy, index: 8)
                fonts (copy, index: 9)
                compact (ref,  index: 10)
                PlayerCard (copy, index: 11)
                v24 (ref,  index: 12)
                players (copy, index: 13)
                v123 (copy, index: 14)
                v118 (copy, index: 15)
                v97 (copy, index: 16)
                v92 (ref,  index: 17)
                loc (copy, index: 18)
                a14 (copy, index: 19)
                openPop (copy, index: 20)
            ]]
            local backgroundTransparency
            local v139
            local id
            local textSize
            layoutOrder += 1
            local v142 = a136 == pop.me
            local newUi = ui.new
            local v144 = {Name = "Player" .. a136, Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, parts), BackgroundColor3 = colors.PanelHi}

            if v142 then
                backgroundTransparency = 0.55
            else
                backgroundTransparency = 0.8
            end

            v144.BackgroundTransparency = backgroundTransparency
            v144.LayoutOrder = layoutOrder
            v144[1] = (ui.Corner(12))
            v144.Parent = parent5
            local parent = newUi("TextButton", v144)

            if v142 then
                ui.Stroke(colors.Accent, 2, 0).Parent = parent
            end

            if 0 < v119 then
                local textSize2
                local newUi2 = ui.new
                local v148 = {Name = "Place", BackgroundTransparency = 1, Size = udim2FromOffset(v119, parts), Text = tostring((options.t
                    or a136)), FontFace = fonts.Display}

                if compact then
                    textSize2 = 18
                else
                    textSize2 = 22
                end

                v148.TextSize = textSize2
                v148.TextColor3 = if options.t == 1 then colors.Gold else colors.TextDim
                v148.Parent = parent
                newUi2("TextLabel", v148)
            end

            local newPlayerCard = PlayerCard.new
            local v150 = {Name = "Card", Form = "row"}
            local data = {}

            if type(options.u) ~= "string" or options.u == "" then
                v139 = options.n
            else
                v139 = options.u
            end

            data.name = v139
            data.userId = not v142 and 0
                or (if v24 then tonumber(v24.uid) or 0 else players.LocalPlayer.UserId)

            if v142 then
                local v152 = if v24 then tonumber(v24.uid) or 0 else players.LocalPlayer.UserId
                id = "p" .. tostring(v152)
            else
                id = "h" .. tostring(a136)
            end

            data.id = id
            data.banner = options.b
            data.title = options.ti
            data.trophies = options.tr
            v150.Data = data
            v150.Position = udim2FromOffset(v119, 0)
            v150.Size = UDim2.new(1, -v123 - v119, 1, 0)
            v150.Parent = parent
            newPlayerCard(v150)

            if const number = tonumber(options.pt) then
                local v154 = ({colors.Accent, colors.Gold, colors.Success})[((number - 1) % 3) + 1]
                ui.new("TextLabel", {Name = "Party", AutoLocalize = false, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, ((-v118 * 4) - v97) - (v92 / 2), 0.5, 0), Size = udim2FromOffset(26, 26), Text = tostring(number), FontFace = fonts.Display, TextSize = 17, TextColor3 = v154, BackgroundColor3 = v154, BackgroundTransparency = 0.82, (ui.Corner(8)), Parent = parent})
            end

            local text = options.mvp and "MVP" or not options.left and "" or loc.Pick("LEFT (match)", "LEFT")
            local newUi3 = ui.new
            local v157 = {Name = "Mark", AutoLocalize = false, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v118 * 4, 0.5, 0), Size = udim2FromOffset(v97, 20), Text = text, FontFace = fonts.Heavy}

            if compact then
                textSize = 11
            else
                textSize = 13
            end

            v157.TextSize = textSize
            v157.TextColor3 = if options.mvp then colors.Gold else colors.TextMuted
            v157.Parent = parent
            newUi3("TextLabel", v157)

            for v158, v159 in {options.k or 0, options.d or 0, options.a or 0, options.dmg or 0} do
                local newUi4 = ui.new
                local v161 = {BackgroundTransparency = 1, Name = "Stat" .. v158, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -(4 - v158) * v118, 0.5, 0), Size = udim2FromOffset(v118, 24), Text = if v158 == 4 then ui.FormatCompact(v159) else tostring(v159)}
                v161.FontFace = fonts.Display
                v161.TextSize = compact and 16 or 20
                v161.TextColor3 = if v158 == 4 then colors.TextDim else colors.Text
                v161.Parent = parent
                newUi4("TextLabel", v161)
            end

            parent.Activated:Connect(
                function()
                    --[[
                      line: 315
                      upvalues:
                        a14 (copy, index: 1)
                        openPop (copy, index: 2)
                        pop (copy, index: 3)
                        a136 (copy, index: 4)
                    ]]
                    a14.Sounds.Play("Click")
                    openPop(pop, a136)
                end
            )
        end

        if type(pop.ps) ~= "table" then
            v93 = {}
        else
            v93 = pop.ps
        end

        if pop.mode ~= "gungame" then
            local t3 = v93[pop.me] and v93[pop.me].t
            local text2 = v24 and "THEIR TEAM" or "YOUR TEAM"
            caption(text2)

            for v164, options in v93 do
                if options.t == t3 then
                    row(v164, options)
                end
            end

            layoutOrder += 1
            ui.new("Frame", {Name = "Gap", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 6), LayoutOrder = layoutOrder, Parent = parent5})
            caption("ENEMY TEAM")

            for v166, options in v93 do
                if options.t ~= t3 then
                    row(v166, options)
                end
            end
        else
            caption("STANDINGS")

            for v168, options in v93 do
                row(v168, options)
            end
        end

        parent5.CanvasPosition = Vector2.zero
    end

    local v170 = {}

    local function paintSelection()
        --[[
          name: paintSelection
          line: 348
          upvalues:
            v170 (ref,  index: 1)
            v26 (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        for v172, v173 in v170 do
            local v174 = v172 == v26
            v173.stroke.Color = if v174 then colors.Accent else colors.Stroke
            v173.stroke.Transparency = v174 and 0 or 0.88
            v173.stroke.Thickness = v174 and 2 or 1.5
            v173.frame.BackgroundTransparency = v174 and 0.1 or 0.35
        end
    end

    local function select(key)
        --[[
          name: select
          line: 357
          upvalues:
            v23 (ref,  index: 1)
            v26 (ref,  index: 2)
            parent7 (copy, index: 3)
            v71 (ref,  index: 4)
            paintSelection (copy, index: 5)
            paintDetail (copy, index: 6)
        ]]
        if not v23[key] then
            return
        end

        v26 = key
        parent7.Visible = false
        v71 = 0
        paintSelection()
        paintDetail()
    end

    local function paintList()
        --[[
          name: paintList
          line: 366
          upvalues:
            v170 (ref,  index: 1)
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
            v26 (ref,  index: 14)
            a14 (copy, index: 15)
            parent7 (copy, index: 16)
            v71 (ref,  index: 17)
            paintSelection (copy, index: 18)
            paintDetail (copy, index: 19)
        ]]
        for _, v179 in v170 do
            v179.frame:Destroy()
        end

        v170 = {}
        local v180 = compact and 62 or 74

        for layoutOrder, v182 in v23 do
            local text
            local textSize
            local text2
            local v186, v187 = resultOf(v182)
            local ui2 = ui.new("TextButton", {Name = "Match" .. layoutOrder, Text = "", AutoButtonColor = false, Size = UDim2.new(1, -4, 0, v180), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.35, LayoutOrder = layoutOrder, (ui.Corner(12)), Parent = parent2})
            local stroke = ui.Stroke(colors.Stroke, 1.5, 0.88)
            stroke.Parent = ui2
            ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(0, 10), Size = UDim2.new(0, 5, 1, -20), BackgroundColor3 = v187, BorderSizePixel = 0, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
            local v190 = compact and 14 or 18
            local v191 = compact and 8 or 11
            local newUi = ui.new
            local v193 = {Name = "Result", AutoLocalize = false, BackgroundTransparency = 1, Position = udim2FromOffset(v190, v191), Size = UDim2.new(0.6, -v190, 0, 24)}
            local v194 = v182.mvp and "  · MVP" or ""
            v193.Text = v186 .. v194
            v193.FontFace = fonts.Display
            v193.TextSize = compact and 17 or 20
            v193.TextColor3 = v187
            v193.TextXAlignment = Enum.TextXAlignment.Left
            v193.Parent = ui2
            newUi("TextLabel", v193)
            local newUi2 = ui.new
            local v196 = {Name = "Score", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, v191 - 1), Size = UDim2.new(0.4, -14, 0, 26)}

            if type(v182.sc) == "table" then
                text = string.format("%d – %d", (tonumber(v182.sc[1]) or 0), (tonumber(v182.sc[2]) or 0))
            else
                text = ""
            end

            v196.Text = text
            v196.FontFace = fonts.Display
            v196.TextSize = compact and 18 or 22
            v196.TextColor3 = colors.Text
            v196.TextXAlignment = Enum.TextXAlignment.Right
            v196.Parent = ui2
            newUi2("TextLabel", v196)
            local newUi3 = ui.new
            local v198 = {Name = "Sub", AutoLocalize = false, BackgroundTransparency = 1}
            local v199 = compact and 25 or 30
            v198.Position = udim2FromOffset(v190, v191 + v199)
            v198.Size = UDim2.new(0.7, -v190, 0, 18)
            local stringFormat = string.format
            local t = loc.T
            local v202 = v6[v182.mode] or tostring((v182.mode or ""))
            v198.Text = stringFormat("%s · %s", t(v202), (tostring(v182.map or "")))
            v198.FontFace = fonts.SemiBold

            if compact then
                textSize = 12
            else
                textSize = 14
            end

            v198.TextSize = textSize
            v198.TextColor3 = colors.TextDim
            v198.TextXAlignment = Enum.TextXAlignment.Left
            v198.TextTruncate = Enum.TextTruncate.AtEnd
            v198.Parent = ui2
            newUi3("TextLabel", v198)
            local newUi4 = ui.new
            local v204 = {Name = "Ago", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0)}
            local newUDim2 = UDim2.new
            local v206 = compact and 25 or 30
            v204.Position = newUDim2(1, -14, 0, v191 + v206)
            v204.Size = UDim2.new(0.3, -14, 0, 18)

            if type(v182.at) == "number" then
                text2 = ago(v182.at)
            else
                text2 = ""
            end

            v204.Text = text2
            v204.FontFace = fonts.SemiBold
            v204.TextSize = compact and 12 or 13
            v204.TextColor3 = colors.TextMuted
            v204.TextXAlignment = Enum.TextXAlignment.Right
            v204.Parent = ui2
            newUi4("TextLabel", v204)

            ui2.Activated:Connect(
                function()
                    --[[
                      line: 384
                      upvalues:
                        v26 (ref,  index: 1)
                        layoutOrder (copy, index: 2)
                        a14 (copy, index: 3)
                        v23 (ref,  index: 4)
                        parent7 (copy, index: 5)
                        v71 (ref,  index: 6)
                        paintSelection (copy, index: 7)
                        paintDetail (copy, index: 8)
                    ]]
                    if v26 ~= layoutOrder then
                        a14.Sounds.Play("Click")
                        local layoutOrder2 = layoutOrder

                        if v23[layoutOrder2] then
                            v26 = layoutOrder2
                            parent7.Visible = false
                            v71 = 0
                            paintSelection()
                            paintDetail()
                        end
                    end
                end
            )

            v170[layoutOrder] = {frame = ui2, stroke = stroke}
        end

        paintSelection()
    end

    local function paintAll()
        --[[
          name: paintAll
          line: 395
          upvalues:
            v23 (ref,  index: 1)
            parent6 (copy, index: 2)
            parent (copy, index: 3)
            parent3 (copy, index: 4)
            ui6 (copy, index: 5)
            loading (ref,  index: 6)
            v24 (ref,  index: 7)
            failed (ref,  index: 8)
            ui7 (copy, index: 9)
            v26 (ref,  index: 10)
            paintList (copy, index: 11)
            paintDetail (copy, index: 12)
        ]]
        local text
        local visible = #v23 == 0
        parent6.Visible = visible
        parent.Visible = not visible
        parent3.Visible = not visible

        if not visible then
            v26 = math.clamp(v26, 1, #v23)
            paintList()
            paintDetail()

            return
        end

        if loading then
            text = v24 and "Loading their matches..." or "Loading your matches..."
        else
            text = failed and (v24 and "Couldn't load their matches" or "Couldn't load your matches")
                or "No matches yet"
        end

        ui6.Text = text
        ui7.Text = (loading or v24 and not failed) and ""
            or failed and "Try again in a moment."
            or "Play a match and it shows up here."
    end

    local function layout()
        --[[
          name: layout
          line: 411
          upvalues:
            Cards (copy, index: 1)
            v41 (copy, index: 2)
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
            v67 (copy, index: 19)
            paintAll (copy, index: 20)
        ]]
        local clampedValue
        local v213 = Cards.LargeWindow(v41, 1180, 760)
        compact = ui.Compact
        local v214 = v213 - 44

        if compact then
            clampedValue = 250
        else
            clampedValue = math.clamp(math.floor(v214 * 0.32), 340, 420)
        end

        local v215 = compact and 12 or 20
        parent.Position = udim2FromOffset(0, 0)
        parent.Size = UDim2.new(0, clampedValue, 1, 0)
        parent3.Position = udim2FromOffset(clampedValue + v215, 0)
        parent3.Size = UDim2.new(1, -(clampedValue + v215), 1, 0)
        local newUDim2 = UDim2.new
        local v217 = compact and 84 or 96
        parent4.Size = newUDim2(1, 0, 0, v217)
        ui2.TextSize = compact and 24 or 30
        ui5.TextSize = compact and 30 or 38
        ui4.TextSize = compact and 20 or 24
        ui3.TextSize = compact and 13 or 15
        local v218 = compact and 46 or 54
        ui3.Position = udim2FromOffset(22, v218)
        local v219 = compact and 88 or 100
        parent5.Position = udim2FromOffset(0, v219)
        local newUDim22 = UDim2.new
        local v221 = compact and 88 or 100
        parent5.Size = newUDim22(1, 0, 1, -v221)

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
            v67.Instance.Size = udim2FromOffset(170, 44)
            v67.Instance.Position = UDim2.new(0.5, 0, 1, -14)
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
            v67.Instance.Size = udim2FromOffset(200, 52)
            v67.Instance.Position = UDim2.new(0.5, 0, 1, -18)
        end

        v41.Refit()
        paintAll()
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 461
              upvalues:
                v41 (copy, index: 1)
                layout (copy, index: 2)
            ]]
            if v41.Root.Visible then
                layout()
            end
        end
    )

    local count = 0

    local function fetch()
        --[[
          name: fetch
          line: 468
          upvalues:
            count (ref,  index: 1)
            loading (ref,  index: 2)
            failed (ref,  index: 3)
            v23 (ref,  index: 4)
            paintAll (copy, index: 5)
            v24 (ref,  index: 6)
            remotes (copy, index: 7)
            v26 (ref,  index: 8)
            v41 (copy, index: 9)
        ]]
        count += 1
        local v224 = count
        loading = true
        failed = false

        if #v23 == 0 then
            paintAll()
        end

        task.spawn(
            function()
                --[[
                  line: 475
                  upvalues:
                    v24 (ref,  index: 1)
                    remotes (copy, index: 2)
                    v224 (copy, index: 3)
                    count (ref,  index: 4)
                    loading (ref,  index: 5)
                    v23 (ref,  index: 6)
                    v26 (ref,  index: 7)
                    failed (ref,  index: 8)
                    v41 (copy, index: 9)
                    paintAll (copy, index: 10)
                ]]
                local v225, v226

                if v24 then
                    v225, v226 = v24.fetch()
                else
                    v225, v226 = remotes.Invoke("MatchHistory")
                end

                if v224 ~= count then
                    return
                end

                loading = false

                if v225 and type(v226) == "table" then
                    v23 = v226
                    v26 = 1
                elseif #v23 == 0 then
                    failed = true
                end

                if v41.Root.Visible then
                    paintAll()
                end
            end
        )
    end

    a14.State.PlayerStateChanged:Connect(
        function(a227)
            --[[
              line: 499
              upvalues:
                a14 (copy, index: 1)
            ]]
            if a227 == "Match" and a14.MenuManager.IsOpen("History") then
                a14.MenuManager.Close("History", true)
            end
        end
    )

    a14.MenuManager.Register(
        "History",
        {
            open = (function(a228)
                --[[
                  name: open
                  line: 506
                  upvalues:
                    v24 (ref,  index: 1)
                    v23 (ref,  index: 2)
                    v26 (ref,  index: 3)
                    title (copy, index: 4)
                    subtitle (copy, index: 5)
                    parent7 (copy, index: 6)
                    v71 (ref,  index: 7)
                    layout (copy, index: 8)
                    v41 (copy, index: 9)
                    parent2 (copy, index: 10)
                    count (ref,  index: 11)
                    loading (ref,  index: 12)
                    failed (ref,  index: 13)
                    paintAll (copy, index: 14)
                    remotes (copy, index: 15)
                ]]
                local v229 = if v24 then v24.uid else nil

                if type(a228) ~= "table" or type(a228.fetch) ~= "function" then
                    v24 = nil
                else
                    v24 = a228
                end

                local v230 = if v24 then v24.uid else nil

                if v230 ~= v229 then
                    v23 = {}
                    v26 = 1
                end

                if title and title:IsA("TextLabel") then
                    title.Text = not v24 and "MATCH HISTORY" or "MATCH HISTORY  ·  @" .. tostring(v24.name)
                end

                if subtitle and subtitle:IsA("TextLabel") then
                    subtitle.Text = v24 and "Their last 20 matches. Tap a player to see their card"
                        or "Your last 20 matches. Tap a player to see their card"
                end

                parent7.Visible = false
                v71 = 0
                layout()
                v41:Open()
                parent2.CanvasPosition = Vector2.zero
                count += 1
                local v231 = count
                loading = true
                failed = false

                if #v23 == 0 then
                    paintAll()
                end

                task.spawn(
                    function()
                        --[[
                          line: 475
                          upvalues:
                            v24 (ref,  index: 1)
                            remotes (copy, index: 2)
                            v231 (copy, index: 3)
                            count (ref,  index: 4)
                            loading (ref,  index: 5)
                            v23 (ref,  index: 6)
                            v26 (ref,  index: 7)
                            failed (ref,  index: 8)
                            v41 (copy, index: 9)
                            paintAll (copy, index: 10)
                        ]]
                        local v232, v233

                        if v24 then
                            v232, v233 = v24.fetch()
                        else
                            v232, v233 = remotes.Invoke("MatchHistory")
                        end

                        if v231 ~= count then
                            return
                        end

                        loading = false

                        if v232 and type(v233) == "table" then
                            v23 = v233
                            v26 = 1
                        elseif #v23 == 0 then
                            failed = true
                        end

                        if v41.Root.Visible then
                            paintAll()
                        end
                    end
                )
            end),
            close = (function(a234)
                --[[
                  name: close
                  line: 519
                  upvalues:
                    parent7 (copy, index: 1)
                    v71 (ref,  index: 2)
                    v41 (copy, index: 3)
                ]]
                parent7.Visible = false
                v71 = 0
                v41:Close(a234)
            end),
            select = (function()
                --[[
                  name: select
                  line: 523
                  upvalues:
                    v170 (ref, index: 1)
                    v26 (ref, index: 2)
                ]]
                return if const v235 = v170[v26] then v235.frame else nil
            end)
        }
    )

    if runService:IsStudio() and a14.Debug then
        local function mock()
            --[[
              name: mock
              line: 531
            ]]
            local v237 = {"Nansk1p", "FrostBiteKid", "PineNeedle", "xX_Raven_Xx", "Moss", "TMS_Bolt", "TMS_Ash", "TMS_Gale", "Pyro", "Wren"}

            local function p(key: number, t: number, k: number, d: number, a: number, dmg: number, a245)
                --[[
                  name: p
                  line: 533
                  upvalues:
                    v237 (copy, index: 1)
                ]]
                local v246 = {uid = 0, n = v237[key], u = string.lower(v237[key]), id = "p" .. key, t = t, k = k, d = d, a = a, dmg = dmg, lv = (key * 4) + 10, tr = (key * 450) + 300, b = if key % 3 ~= 0 then "default" else "s1_wolf"}
                v246.ti = key % 2 ~= 0 and "" or "s1_immortal"
                local v247 = a245 or {}

                for v248, v249 in v247 do
                    v246[v248] = v249
                end

                return v246
            end

            local unixTime = os.time()
            local v251 = {mode = "3v3", map = "Frostfang Pass", mid = "FrostfangPass", dur = 420, won = true, mvp = true, tr = 24, me = 1, at = unixTime - 600, sc = {3, 1}, ps = {p(1, 1, 9, 2, 4, 1840, {mvp = true, pt = 1}), p(2, 1, 4, 3, 6, 990, {pt = 1}), p(3, 1, 3, 4, 2, 760), p(6, 2, 5, 5, 1, 1210, {pt = 2}), p(7, 2, 2, 6, 3, 640, {pt = 2}), (p(8, 2, 1, 5, 0, 420, {left = true}))}}
            local v252 = {mode = "2v2", map = "Overgrown Ruins", mid = "OvergrownRuins", dur = 300, won = true, tr = 10, me = 1, at = unixTime - 3600, sc = {3, 2}, ps = {p(1, 1, 6, 4, 3, 1320, {mvp = true}), p(2, 1, 4, 5, 2, 980), p(6, 2, 5, 4, 2, 1100), (p(7, 2, 4, 5, 1, 860))}}
            local v253 = {mode = "gungame", map = "Ember Canyon", mid = "EmberCanyon", dur = 300, won = false, place = 2, me = 2, at = unixTime - 7200, ps = {p(9, 1, 18, 4, 0, 2400, {mvp = true}), p(1, 2, 15, 6, 0, 2100), p(4, 3, 12, 9, 0, 1700), p(5, 4, 9, 9, 0, 1300), p(10, 5, 6, 11, 0, 900), (p(3, 6, 4, 12, 0, 600))}}

            return {
                v251,
                v252,
                v253,
                {mode = "1v1", map = "Overgrown Ruins", mid = "OvergrownRuins", dur = 240, won = false, tr = -18, me = 1, at = unixTime - 90000, sc = {1, 3}, ps = {p(1, 1, 1, 3, 0, 380), (p(6, 2, 3, 1, 0, 520))}},
                {mode = "3v3", map = "Frostfang Pass", mid = "FrostfangPass", dur = 180, won = false, left = true, tr = -20, me = 1, at = unixTime - 2e+05, sc = {0, 2}, ps = {p(1, 1, 0, 2, 0, 120, {left = true}), p(2, 1, 1, 2, 1, 300), p(3, 1, 2, 1, 0, 410), p(6, 2, 4, 1, 0, 700), p(7, 2, 2, 1, 1, 520), (p(8, 2, 0, 2, 2, 210))}}
            }
        end

        a14.Debug.history = function(a254, a255)
            --[[
              line: 549
              upvalues:
                a14 (copy, index: 1)
                loading (ref,  index: 2)
                failed (ref,  index: 3)
                v23 (ref,  index: 4)
                mock (copy, index: 5)
                v26 (ref,  index: 6)
                paintAll (copy, index: 7)
                parent7 (copy, index: 8)
                v71 (ref,  index: 9)
                paintSelection (copy, index: 10)
                paintDetail (copy, index: 11)
                openPop (copy, index: 12)
            ]]
            if not a14.MenuManager.IsOpen("History") then
                a14.MenuManager.Open("History")
            end

            if a254 == "mock" then
                task.wait(0.3)
                loading = false
                failed = false
                v23 = mock()
                v26 = 1
                paintAll()
            elseif a254 == "select" then
                local number = tonumber(a255) or 1

                if v23[number] then
                    v26 = number
                    parent7.Visible = false
                    v71 = 0
                    paintSelection()
                    paintDetail()
                end
            elseif a254 == "player" then
                if const pop = v23[v26] then
                    openPop(pop, (tonumber(a255) or 1))
                end
            elseif a254 == "close" then
                parent7.Visible = false
                v71 = 0
            end

            return {count = #v23, selected = v26, popup = v71, loading = loading, failed = failed}
        end
    end
end

return v5