local httpService = game:GetService("HttpService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local teleportService = game:GetService("TeleportService")
local Quests = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Quests"))
local v6 = {}
local v7 = {play = "QuestPlay", elims = "QuestElims", wins = "QuestWins", mvp = "QuestMvp", dailySets = "QuestDays"}

local function sentence(text: string)
    --[[
      name: sentence
      line: 35
    ]]
    return (string.gsub(string.gsub(string.lower(text), "^%l", string.upper), "%f[%a]mvp%f[%A]", "MVP"))
end

function v6.Init(a10)
    --[[
      name: Init
      line: 41
      upvalues:
        Quests (copy, index: 1)
        v7 (copy, index: 2)
        teleportService (copy, index: 3)
        httpService (copy, index: 4)
        runService (copy, index: 5)
    ]]
    local ui = a10.UI
    local theme = a10.Theme
    local state = a10.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local icons = ui.Assets.Icons
    local questResults = {MAX_ROWS = 4, CARD_W = 280}
    a10.QuestResults = questResults

    local function art(iconKey)
        --[[
          name: art
          line: 48
          upvalues:
            icons (copy, index: 1)
        ]]
        local icon = icons[iconKey]

        if type(icon) ~= "string" then
            return ""
        end

        return icon
    end

    function questResults.Rows(a21)
        --[[
          name: Rows
          line: 54
          upvalues:
            Quests (copy, index: 1)
            v7 (copy, index: 2)
            icons (copy, index: 3)
        ]]
        if type(a21) ~= "table" then
            return {}, {}, nil
        end

        local v22 = {}
        local v23 = {}

        for v24, v25 in {a21.daily, a21.weekly} do
            if type(v25) == "table" then
                for _, v27 in v25 do
                    local v28 = type(v27) == "table" and Quests.Def(v27.id) or nil
                    local gained = v27 and v27.gained
                    local v30 = math.max(0, (math.floor((tonumber(gained) or 0))))

                    if v28 then
                        if v30 <= 0 then
                            continue
                        end

                        local v31
                        local v32 = tonumber(gained.goal) or v28.goal
                        local goal = math.max(1, (math.floor(v32)))
                        local progress = math.clamp(math.floor((tonumber(gained.progress) or 0)), 0, goal)
                        local title = string.format(v28.title, goal)
                        local v36 = {kind = "quest", id = v28.id, weekly = v24 == 2, title = title, name = string.gsub(string.gsub(string.lower(title), "^%l", string.upper), "%f[%a]mvp%f[%A]", "MVP")}
                        local art = icons[v7[v28.kind] or "QuestPlay"]

                        if type(art) ~= "string" then
                            art = ""
                        end

                        v36.art = art
                        v36.done = gained.justDone == true
                        v36.progress = progress
                        v36.before = math.max(0, progress - v30)
                        v36.goal = goal
                        v36.tickets = math.max(0, (math.floor((tonumber(v28.tickets) or 0))))
                        v36.xp = math.max(0, (math.floor((tonumber(v28.xp) or 0))))

                        if v36.done then
                            v31 = v22
                        else
                            v31 = v23
                        end

                        table.insert(v31, v36)
                    end
                end
            end
        end

        table.sort(
            v22,
            function(left, right)
                --[[
                  line: 90
                ]]
                return not left.weekly and right.weekly
            end
        )

        table.sort(
            v23,
            function(left, right)
                --[[
                  line: 93
                ]]
                local v42 = left.progress / left.goal
                local v43 = right.progress / right.goal

                if v42 ~= v43 then
                    return v43 < v42
                end

                return not left.weekly and right.weekly
            end
        )

        local tickets = math.max(0, (math.floor((tonumber(a21.set) or 0))))
        local spin = a21.spin == true
        local v46 = nil

        if not (0 < tickets) then
            if spin then
                local dailySpin
                v46 = {kind = "spin", id = "spin", title = "DAILY SPIN EARNED", name = "Daily spin", done = true, tickets = 0, xp = 0, spin = true}
                local dailySpin2 = icons.DailySpin

                if type(dailySpin2) ~= "string" then
                    dailySpin = ""
                else
                    dailySpin = dailySpin2
                end

                v46.art = dailySpin
            end
        else
            local questDays
            v46 = {kind = "set", id = "set", title = "ALL DAILIES DONE", name = "All dailies", done = true, xp = 0}
            local questDays2 = icons.QuestDays

            if type(questDays2) ~= "string" then
                questDays = ""
            else
                questDays = questDays2
            end

            v46.art = questDays
            v46.tickets = tickets
            v46.spin = spin
        end

        local v51 = {}

        for _, v53 in v22 do
            local length = #v51
            local v55 = v46 and 1 or 0

            if length < 4 - v55 then
                table.insert(v51, v53)
            end
        end

        if v46 then
            table.insert(v51, v46)
        end

        for _, v57 in v23 do
            if #v51 < 4 then
                table.insert(v51, v57)
            end
        end

        return v51, v22, v46
    end

    local input = {}
    local v59 = setmetatable({}, {__mode = "k"})
    local count = 0

    local function save()
        --[[
          name: save
          line: 131
          upvalues:
            teleportService (copy, index: 1)
            input (copy, index: 2)
            httpService (copy, index: 3)
        ]]
        pcall(
            function()
                --[[
                  line: 132
                  upvalues:
                    teleportService (copy, index: 1)
                    input (copy, index: 2)
                    httpService (copy, index: 3)
                ]]
                local value = not (0 < #input) and "" or httpService:JSONEncode(input)
                teleportService:SetTeleportSetting("TR_QuestPending", value)
            end
        )
    end

    pcall(
        function()
            --[[
              line: 136
              upvalues:
                teleportService (copy, index: 1)
                httpService (copy, index: 2)
                input (copy, index: 3)
            ]]
            local input2 = teleportService:GetTeleportSetting("TR_QuestPending")

            if type(input2) == "string" and input2 ~= "" then
                local v64 = httpService:JSONDecode(input2)

                if type(v64) == "table" then
                    for _, v66 in v64 do
                        if type(v66) == "table" then
                            if type(v66.quests) == "table" and os.time() - (tonumber(v66.at) or 0) < 900 then
                                table.insert(input, v66)
                            end
                        end
                    end
                end
            end
        end
    )

    local function note(quests)
        --[[
          name: note
          line: 150
          upvalues:
            questResults (copy, index: 1)
            count (ref,  index: 2)
            v59 (copy, index: 3)
            input (copy, index: 4)
            teleportService (copy, index: 5)
            httpService (copy, index: 6)
        ]]
        if type(quests) ~= "table" then
            return
        end

        local _, v70, v71 = questResults.Rows(quests)

        if #v70 == 0 and not v71 then
            return
        end

        count += 1
        local key = string.format("%d:%d", os.time(), count)
        v59[quests] = key
        local v73 = {key = key, at = os.time(), quests = {}, setTickets = if v71 then v71.tickets else 0}
        v73.spin = (v71 ~= nil) and (v71.spin == true)

        for _, v75 in v70 do
            table.insert(v73.quests, {name = v75.name, xp = v75.xp, tickets = v75.tickets})
        end

        table.insert(input, v73)

        pcall(
            function()
                --[[
                  line: 132
                  upvalues:
                    teleportService (copy, index: 1)
                    input (copy, index: 2)
                    httpService (copy, index: 3)
                ]]
                local value = not (0 < #input) and "" or httpService:JSONEncode(input)
                teleportService:SetTeleportSetting("TR_QuestPending", value)
            end
        )
    end

    local function seen(key)
        --[[
          name: seen
          line: 169
          upvalues:
            v59 (copy, index: 1)
            input (copy, index: 2)
            teleportService (copy, index: 3)
            httpService (copy, index: 4)
        ]]
        local v79 = v59[key]
        if not v79 then
            return
        end

        for index = #input, 1, -1 do
            if input[index].key == v79 then
                table.remove(input, index)
            end
        end

        pcall(
            function()
                --[[
                  line: 132
                  upvalues:
                    teleportService (copy, index: 1)
                    input (copy, index: 2)
                    httpService (copy, index: 3)
                ]]
                local value = not (0 < #input) and "" or httpService:JSONEncode(input)
                teleportService:SetTeleportSetting("TR_QuestPending", value)
            end
        )
    end

    questResults.Seen = seen

    local function toastText(input)
        --[[
          name: toastText
          line: 184
          upvalues:
            a10 (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local v84 = {}
        local total = 0
        local total2 = 0
        local spin = false

        for _, v89 in input do
            for _, quest in v89.quests do
                table.insert(v84, (tostring(quest.name)))
                total += tonumber(quest.xp) or 0
                total2 += tonumber(quest.tickets) or 0
            end

            total2 += tonumber(v89.setTickets) or 0
            local spin2 = spin or v89.spin == true
            spin = spin2
        end

        local t = a10.Loc.T
        local parts = {}

        if #v84 ~= 1 then
            if not (1 < #v84) then
                table.insert(parts, t("ALL DAILIES DONE"))
            else
                table.insert(parts, t(string.format("%d QUESTS COMPLETE", #v84)))
            end
        else
            table.insert(parts, t("QUEST COMPLETE"))
            table.insert(parts, t(v84[1]))
        end

        if 0 < total then
            table.insert(parts, string.format("+%s XP", ui.FormatNumber(total)))
        end

        if 0 < total2 then
            local v95 = total2 == 1 and "+1 TICKET" or string.format("+%d TICKETS", total2)
            table.insert(parts, t(v95))
        end

        if spin then
            table.insert(parts, t("DAILY SPIN"))
        end

        if 1 < #parts then
            return (table.concat(parts, "  ·  "))
        end

        return nil
    end

    local v96 = 0

    local function flush(a98: number)
        --[[
          name: flush
          line: 218
          upvalues:
            v96 (ref,  index: 1)
            input (copy, index: 2)
            state (copy, index: 3)
            a10 (copy, index: 4)
            toastText (copy, index: 5)
            teleportService (copy, index: 6)
            httpService (copy, index: 7)
        ]]
        v96 += 1
        local v99 = v96

        task.delay(
            a98,
            function()
                --[[
                  line: 221
                  upvalues:
                    v99 (copy, index: 1)
                    v96 (ref,  index: 2)
                    input (copy, index: 3)
                    state (copy, index: 4)
                    a10 (copy, index: 5)
                    toastText (copy, index: 6)
                    teleportService (copy, index: 7)
                    httpService (copy, index: 8)
                ]]
                if v99 == v96 and #input ~= 0 and not state.InMatch() and a10.Toast then
                    local v100 = toastText(input)
                    table.clear(input)

                    pcall(
                        function()
                            --[[
                              line: 132
                              upvalues:
                                teleportService (copy, index: 1)
                                input (copy, index: 2)
                                httpService (copy, index: 3)
                            ]]
                            local value = not (0 < #input) and "" or httpService:JSONEncode(input)
                            teleportService:SetTeleportSetting("TR_QuestPending", value)
                        end
                    )

                    if v100 then
                        a10.Toast(
                            v100,
                            "success",
                            nil,
                            {
                                text = "QUESTS",
                                go = (function()
                                    --[[
                                      name: go
                                      line: 231
                                      upvalues:
                                        a10 (copy, index: 1)
                                    ]]
                                    a10.MenuManager.Open("Quests")
                                end)
                            }
                        )
                    end
                end
            end
        )
    end

    state.MatchEvent:Connect(
        function(a102, a103)
            --[[
              line: 238
              upvalues:
                note (copy, index: 1)
            ]]
            if a102 == "MatchEnd"
                and type(a103) == "table"
                and type(a103.you) == "table"
                and a103.custom ~= true
                and a103.you.custom ~= true
            then
                note(a103.you.quests)
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function(a104)
            --[[
              line: 244
              upvalues:
                v96 (ref,  index: 1)
                input (copy, index: 2)
                state (copy, index: 3)
                a10 (copy, index: 4)
                toastText (copy, index: 5)
                teleportService (copy, index: 6)
                httpService (copy, index: 7)
            ]]
            if a104 == "Lobby" then
                v96 += 1
                local v105 = v96

                task.delay(
                    2.5,
                    function()
                        --[[
                          line: 221
                          upvalues:
                            v105 (copy, index: 1)
                            v96 (ref,  index: 2)
                            input (copy, index: 3)
                            state (copy, index: 4)
                            a10 (copy, index: 5)
                            toastText (copy, index: 6)
                            teleportService (copy, index: 7)
                            httpService (copy, index: 8)
                        ]]
                        if v105 == v96 and #input ~= 0 and not state.InMatch() and a10.Toast then
                            local v106 = toastText(input)
                            table.clear(input)

                            pcall(
                                function()
                                    --[[
                                      line: 132
                                      upvalues:
                                        teleportService (copy, index: 1)
                                        input (copy, index: 2)
                                        httpService (copy, index: 3)
                                    ]]
                                    local value = not (0 < #input) and "" or httpService:JSONEncode(input)
                                    teleportService:SetTeleportSetting("TR_QuestPending", value)
                                end
                            )

                            if v106 then
                                a10.Toast(
                                    v106,
                                    "success",
                                    nil,
                                    {
                                        text = "QUESTS",
                                        go = (function()
                                            --[[
                                              name: go
                                              line: 231
                                              upvalues:
                                                a10 (copy, index: 1)
                                            ]]
                                            a10.MenuManager.Open("Quests")
                                        end)
                                    }
                                )
                            end
                        end
                    end
                )
            end
        end
    )

    if 0 < #input then
        v96 += 1
        local v108 = v96

        task.delay(
            5,
            function()
                --[[
                  line: 221
                  upvalues:
                    v108 (copy, index: 1)
                    v96 (ref,  index: 2)
                    input (copy, index: 3)
                    state (copy, index: 4)
                    a10 (copy, index: 5)
                    toastText (copy, index: 6)
                    teleportService (copy, index: 7)
                    httpService (copy, index: 8)
                ]]
                if v108 == v96 and #input ~= 0 and not state.InMatch() and a10.Toast then
                    local v109 = toastText(input)
                    table.clear(input)

                    pcall(
                        function()
                            --[[
                              line: 132
                              upvalues:
                                teleportService (copy, index: 1)
                                input (copy, index: 2)
                                httpService (copy, index: 3)
                            ]]
                            local value = not (0 < #input) and "" or httpService:JSONEncode(input)
                            teleportService:SetTeleportSetting("TR_QuestPending", value)
                        end
                    )

                    if v109 then
                        a10.Toast(
                            v109,
                            "success",
                            nil,
                            {
                                text = "QUESTS",
                                go = (function()
                                    --[[
                                      name: go
                                      line: 231
                                      upvalues:
                                        a10 (copy, index: 1)
                                    ]]
                                    a10.MenuManager.Open("Quests")
                                end)
                            }
                        )
                    end
                end
            end
        )
    end

    local v111 = if a10.Wallet and a10.Wallet.COLORS then a10.Wallet.COLORS.tickets else Color3.fromRGB(255, 172, 62)
    local v112 = if a10.Wallet and a10.Wallet.XP_COLOR then a10.Wallet.XP_COLOR else Color3.fromRGB(118, 236, 196)
    local backgroundColor3 = colors.Success:Lerp(colors.Void, 0.78)

    function questResults.Card(a114)
        --[[
          name: Card
          line: 258
          upvalues:
            ui (copy, index: 1)
            v111 (copy, index: 2)
            icons (copy, index: 3)
            fonts (copy, index: 4)
            colors (copy, index: 5)
            theme (copy, index: 6)
            a10 (copy, index: 7)
            v112 (copy, index: 8)
            backgroundColor3 (copy, index: 9)
            questResults (copy, index: 10)
            seen (copy, index: 11)
        ]]
        local questScroll
        local panel = ui.Panel
        local v117 = {BackgroundTransparency = 0.1, StrokeTransparency = 0.5, Visible = false, Name = a114.Name
            or "Quests"}
        local v118 = a114.Position or UDim2.new()
        v117.Position = v118
        v117.Size = UDim2.fromOffset(280, 144)
        v117.StrokeColor = v111
        v117.Parent = a114.Parent
        local v119 = panel(v117)
        local image = ui.Image
        local questScroll2 = icons.QuestScroll

        if type(questScroll2) ~= "string" then
            questScroll = ""
        else
            questScroll = questScroll2
        end

        image(questScroll, {Name = "Scroll", Position = UDim2.fromOffset(12, 9), Size = UDim2.fromOffset(38, 38), ScaleType = Enum.ScaleType.Fit, Parent = v119})
        ui.DisplayText({Name = "Title", Text = "QUESTS", TextSize = 26, StrokeThickness = 2, Position = UDim2.fromOffset(56, 12), Size = UDim2.fromOffset(212, 32), TextXAlignment = Enum.TextXAlignment.Left, Parent = v119})
        local ui2 = ui.new("TextLabel", {Name = "Foot", Text = "CLAIM REWARDS IN QUESTS", TextSize = 14, Visible = false, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -8), Size = UDim2.fromOffset(256, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = v119})
        local v123 = {}

        for index = 1, 4 do
            local ui3 = ui.new("Frame", {Visible = false, Name = "Row" .. index, Position = UDim2.fromOffset(12, ((index - 1) * 84) + 56), Size = UDim2.fromOffset(256, 76), Parent = v119})
            local ui4 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, (ui.Corner(10)), Parent = ui3})
            local stroke = ui.Stroke(colors.Success, 2, 0.1)
            stroke.Enabled = false
            stroke.Parent = ui4
            local icon = ui.Image("", {Name = "Icon", Position = UDim2.fromOffset(8, 13), Size = UDim2.fromOffset(50, 50), ScaleType = Enum.ScaleType.Fit, Parent = ui4})
            local ui5 = ui.new("Frame", {Name = "Check", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(53, 58), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = colors.Success, ZIndex = 3, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = ui4})
            ui.Icon("check", 16, colors.Text, {ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui5})
            local name = ui.new("TextLabel", {Name = "Name", Position = UDim2.fromOffset(68, 6), Size = UDim2.fromOffset(180, 38), Text = "", FontFace = fonts.Heavy, TextScaled = true, TextWrapped = true, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, (ui.new("UITextSizeConstraint", {MaxTextSize = 19, MinTextSize = 11})), Parent = ui4})
            local ui6 = ui.new("Frame", {Name = "Reward", Position = UDim2.fromOffset(68, 46), Size = UDim2.fromOffset(180, 24), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui4})
            local tIcon = if a10.Wallet then a10.Wallet.Icon("tickets", 22, {LayoutOrder = 1, Parent = ui6}) else ui.new("Frame", {LayoutOrder = 1, Size = UDim2.fromOffset(0, 22), Parent = ui6})

            local function amt(layoutOrder: number, textColor3)
                --[[
                  name: amt
                  line: 329
                  upvalues:
                    ui (copy, index: 1)
                    fonts (copy, index: 2)
                    ui6 (copy, index: 3)
                    colors (copy, index: 4)
                ]]
                local parent = ui.new("TextLabel", {AutoLocalize = false, Text = "", TextSize = 19, Name = "Amt" .. layoutOrder, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 24), FontFace = fonts.Display, TextColor3 = textColor3, LayoutOrder = layoutOrder, Parent = ui6})
                ui.TextStroke(colors.Void, 1.2, 0.4).Parent = parent

                return parent
            end

            local tAmt = amt(2, v111)
            ui.new("Frame", {Name = "Gap", BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.fromOffset(4, 1), Parent = ui6})
            local xpAmt = amt(4, v112)
            local image2 = ui.Image
            local dailySpin = icons.DailySpin

            if type(dailySpin) ~= "string" then
                dailySpin = ""
            end

            v123[index] = {
                row = nil,
                frame = ui3,
                inner = ui4,
                stroke = stroke,
                icon = icon,
                badge = ui5,
                name = name,
                reward = ui6,
                tIcon = tIcon,
                tAmt = tAmt,
                xpAmt = xpAmt,
                sIcon = image2(dailySpin, {Name = "SpinIcon", LayoutOrder = 5, Size = UDim2.fromOffset(22, 22), ScaleType = Enum.ScaleType.Fit, Parent = ui6}),
                sAmt = amt(6, colors.Gold),
                bar = ui.Bar({Name = "Bar", Position = UDim2.fromOffset(68, 52), Size = UDim2.fromOffset(114, 12), Color = colors.Accent, Parent = ui4}),
                count = ui.new("TextLabel", {Name = "Count", AutoLocalize = false, Text = "", TextSize = 17, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 46), Size = UDim2.fromOffset(62, 24), FontFace = fonts.Display, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = ui4})
            }
        end

        local v141 = nil
        local v142 = {}

        local function paintDone(a144, a145)
            --[[
              name: paintDone
              line: 360
              upvalues:
                backgroundColor3 (copy, index: 1)
                colors (copy, index: 2)
            ]]
            a144.inner.BackgroundColor3 = if a145 then backgroundColor3 else colors.Void
            a144.stroke.Enabled = a145
            a144.badge.Visible = a145
        end

        return {
            CARD_W = 280,
            Frame = v119,
            Set = (function(a146)
                --[[
                  name: Set
                  line: 366
                  upvalues:
                    v141 (ref,  index: 1)
                    v142 (ref,  index: 2)
                    questResults (copy, index: 3)
                    v123 (copy, index: 4)
                    ui (copy, index: 5)
                    icons (copy, index: 6)
                    a10 (copy, index: 7)
                    backgroundColor3 (copy, index: 8)
                    colors (copy, index: 9)
                    ui2 (copy, index: 10)
                    v119 (copy, index: 11)
                ]]
                local v147
                v141 = a146
                v142 = questResults.Rows(a146)
                local visible = false

                for v149, v150 in v123 do
                    local row = v142[v149]
                    v150.row = row
                    v150.frame.Visible = row ~= nil

                    if row then
                        v150.icon.Image = row.art
                        v150.name.Text = row.title
                        v150.reward.Visible = row.done
                        v150.bar.Frame.Visible = not row.done
                        v150.count.Visible = not row.done

                        if row.done then
                            v150.tIcon.Visible = 0 < row.tickets
                            v150.tAmt.Visible = 0 < row.tickets
                            v150.tAmt.Text = "+" .. row.tickets
                            v150.xpAmt.Visible = 0 < row.xp
                            v150.xpAmt.Text = string.format("+%s XP", ui.FormatNumber(row.xp))
                            local sIcon = v150.sIcon
                            local visible2 = false

                            if row.spin == true then
                                local dailySpin = icons.DailySpin

                                if type(dailySpin) ~= "string" then
                                    dailySpin = ""
                                end

                                visible2 = dailySpin ~= ""
                            end

                            sIcon.Visible = visible2
                            v150.sAmt.Visible = row.spin == true
                            v150.sAmt.Text = a10.Loc.T("+1 SPIN")
                            local v155 = visible or row.kind == "quest" and (0 < row.xp or 0 < row.tickets)
                            v150.inner.BackgroundColor3 = backgroundColor3
                            v150.stroke.Enabled = true
                            v150.badge.Visible = true
                            visible = v155
                        else
                            v150.count.Text = string.format("%d / %d", row.progress, row.goal)
                            v150.bar.Set(row.progress / row.goal, true)
                            v150.inner.BackgroundColor3 = colors.Void
                            v150.stroke.Enabled = false
                            v150.badge.Visible = false
                        end
                    end
                end

                ui2.Visible = visible
                local length = #v142
                local udim2FromOffset = UDim2.fromOffset
                local v158 = (length * 76) + 56 + (math.max(0, length - 1) * 8) + 12

                if visible then
                    v147 = 24
                else
                    v147 = 0
                end

                v119.Size = udim2FromOffset(280, v158 + v147)
                v119.Visible = 0 < length

                return 0 < length
            end),
            Play = (function(predicate, a160)
                --[[
                  name: Play
                  line: 406
                  upvalues:
                    v119 (copy, index: 1)
                    ui (copy, index: 2)
                    v123 (copy, index: 3)
                    colors (copy, index: 4)
                    v141 (ref,  index: 5)
                    seen (copy, index: 6)
                    backgroundColor3 (copy, index: 7)
                    a10 (copy, index: 8)
                ]]
                if not v119.Visible then
                    return
                end

                local v161 = a160 or 0.6
                ui.Enter(v119, Vector2.new(40, 0), v161)

                for v162, v163 in v123 do
                    if v163.frame.Visible then
                        ui.Enter(v163.inner, Vector2.new(24, 0), (v161 + 0.1) + (v162 * 0.06), UDim2.new())
                        local row = v163.row

                        if row and row.done then
                            v163.inner.BackgroundColor3 = colors.Void
                            v163.stroke.Enabled = false
                            v163.badge.Visible = false
                            v163.reward.Visible = false
                        elseif row then
                            v163.bar.Set(row.before / row.goal, true)
                            v163.count.Text = string.format("%d / %d", row.before, row.goal)
                        end
                    end
                end

                if v141 then
                    seen(v141)
                end

                task.spawn(
                    function()
                        --[[
                          line: 428
                          upvalues:
                            v161 (copy, index: 1)
                            v123 (copy, index: 2)
                            predicate (copy, index: 3)
                            backgroundColor3 (copy, index: 4)
                            ui (copy, index: 5)
                            a10 (copy, index: 6)
                        ]]
                        task.wait(v161 + 0.9)
                        local count = 0

                        for _, v167 in v123 do
                            local row = v167.row

                            if not predicate() then
                                return
                            end

                            if v167.frame.Visible then
                                if not row then
                                    continue
                                end

                                if row.done then
                                    if 0 < count then
                                        task.wait(0.4)

                                        if not predicate() then
                                            return
                                        end
                                    end

                                    count += 1
                                    v167.inner.BackgroundColor3 = backgroundColor3
                                    v167.stroke.Enabled = true
                                    v167.badge.Visible = true
                                    v167.reward.Visible = true
                                    ui.Pop(v167.badge, 0.2)
                                    ui.Pop(v167.reward, 1.35)
                                    ui.Bump(v167.icon, 0.25)
                                    local play = a10.Sounds.Play
                                    local v170 = row.kind ~= "quest" and "Coin" or "Reward"
                                    play(v170)
                                else
                                    v167.bar.Set(row.progress / row.goal, false, TweenInfo.new(0.7, Enum.EasingStyle.Quad))
                                    v167.count.Text = string.format("%d / %d", row.progress, row.goal)
                                    ui.Bump(v167.count, 0.18)
                                end
                            end
                        end
                    end
                )
            end)
        }
    end

    if runService:IsStudio() and a10.Debug then
        a10.Debug.questToast = function(a171)
            --[[
              line: 466
              upvalues:
                input (copy, index: 1)
                toastText (copy, index: 2)
                v96 (ref,  index: 3)
                state (copy, index: 4)
                a10 (copy, index: 5)
                teleportService (copy, index: 6)
                httpService (copy, index: 7)
            ]]
            local v172 = {key = "debug", setTickets = 0, spin = false, at = os.time(), quests = {}}

            for index = 1, math.clamp((tonumber(a171) or 1), 1, 3) do
                table.insert(v172.quests, {xp = 150, tickets = 0, name = ({"Win 2 matches", "Get 10 eliminations", "Play 3 matches"})[index]})
            end

            table.insert(input, v172)
            local v174 = toastText(input)
            v96 += 1
            local v175 = v96

            task.delay(
                0,
                function()
                    --[[
                      line: 221
                      upvalues:
                        v175 (copy, index: 1)
                        v96 (ref,  index: 2)
                        input (copy, index: 3)
                        state (copy, index: 4)
                        a10 (copy, index: 5)
                        toastText (copy, index: 6)
                        teleportService (copy, index: 7)
                        httpService (copy, index: 8)
                    ]]
                    if v175 == v96 and #input ~= 0 and not state.InMatch() and a10.Toast then
                        local v176 = toastText(input)
                        table.clear(input)

                        pcall(
                            function()
                                --[[
                                  line: 132
                                  upvalues:
                                    teleportService (copy, index: 1)
                                    input (copy, index: 2)
                                    httpService (copy, index: 3)
                                ]]
                                local value = not (0 < #input) and "" or httpService:JSONEncode(input)
                                teleportService:SetTeleportSetting("TR_QuestPending", value)
                            end
                        )

                        if v176 then
                            a10.Toast(
                                v176,
                                "success",
                                nil,
                                {
                                    text = "QUESTS",
                                    go = (function()
                                        --[[
                                          name: go
                                          line: 231
                                          upvalues:
                                            a10 (copy, index: 1)
                                        ]]
                                        a10.MenuManager.Open("Quests")
                                    end)
                                }
                            )
                        end
                    end
                end
            )

            return v174 or false
        end

        a10.Debug.questPending = function()
            --[[
              line: 476
              upvalues:
                httpService (copy, index: 1)
                input (copy, index: 2)
            ]]
            return httpService:JSONEncode(input)
        end
    end

    return questResults
end

return v6