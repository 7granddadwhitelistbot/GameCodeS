local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local Ranks = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Ranks"))
local RankArt = require(script.Parent.Parent:WaitForChild("RankArt"))
local v5 = {}
local textColor3 = Color3.fromRGB(255, 214, 110)

function v5.Init(a7)
    --[[
      name: Init
      line: 43
      upvalues:
        players (copy, index: 1)
        Ranks (copy, index: 2)
        RankArt (copy, index: 3)
        textColor3 (copy, index: 4)
    ]]
    local ui = a7.UI
    local theme = a7.Theme
    local state = a7.State
    local menuManager = a7.MenuManager
    local colors = theme.Colors
    local fonts = theme.Fonts
    local assets = ui.Assets
    local udim2FromOffset = UDim2.fromOffset
    local localPlayer = players.LocalPlayer
    local v17 = nil
    local count = 0
    local playing = false
    local v20 = nil
    local v21 = false

    local function close()
        --[[
          name: close
          line: 56
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("SeasonStart")
    end

    local function endDate()
        --[[
          name: endDate
          line: 61
          upvalues:
            state (copy, index: 1)
            localPlayer (copy, index: 2)
        ]]
        local number
        local v25 = state.Profile or {}
        local ranked = v25.ranked

        if type(ranked) ~= "table" then
            number = 0
        else
            number = tonumber(ranked.endsAt)
            number = number or 0
        end

        if not number or number <= 0 then
            return nil
        end

        local success, result = pcall(
            function()
                --[[
                  line: 67
                  upvalues:
                    number (copy, index: 1)
                    localPlayer (copy, index: 2)
                ]]
                local v29 = DateTime.fromUnixTimestamp(number)
                local localeId = localPlayer.LocaleId ~= "" and localPlayer.LocaleId or "en-us"

                return v29:FormatLocalTime("MMM D", localeId)
            end
        )

        if success and type(result) == "string" and result ~= "" then
            return result
        end

        return nil
    end

    local function seasonNo(a32)
        --[[
          name: seasonNo
          line: 73
        ]]
        return string.match(tostring(a32), "%d+") or string.upper((tostring(a32)))
    end

    local function rewardWords(text: string, a35)
        --[[
          name: rewardWords
          line: 78
          upvalues:
            Ranks (copy, index: 1)
            a7 (copy, index: 2)
        ]]
        local parts = {}

        for _, v38 in Ranks.SeasonRewards(text, a35) do
            table.insert(parts, a7.Loc.T(string.lower(v38.kind)))
        end

        if #parts == 0 then
            return ""
        end

        local v39 = if #parts == 1 then parts[1] else table.concat(parts, ", ", 1, #parts - 1) .. " + " .. parts[#parts]

        return string.upper(text) .. " " .. a7.Loc.T(string.upper(Ranks.Get(a35).name)) .. " " .. v39
    end

    local function build()
        --[[
          name: build
          line: 92
          upvalues:
            v17 (ref,  index: 1)
            ui (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            a7 (copy, index: 4)
            close (copy, index: 5)
            assets (copy, index: 6)
            RankArt (copy, index: 7)
            fonts (copy, index: 8)
            colors (copy, index: 9)
            textColor3 (copy, index: 10)
            menuManager (copy, index: 11)
        ]]
        if v17 then
            return
        end

        v17 = {}
        local win = ui.Window({Name = "SeasonStart", Title = "RANKED RESET", Subtitle = "", HeaderHeight = 80, OpenSound = "Armory_Open", Size = udim2FromOffset(720, 640), Parent = a7.Canvas.Menus, OnCloseRequested = close})
        v17.win = win
        local content = win.Content
        v17.glow = ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(340, 300), Parent = content})
        v17.emblem = RankArt.Emblem(1, 220, {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Parent = content})
        v17.name = ui.new("TextLabel", {Name = "Rank", AutoLocalize = false, Text = "", TextSize = 52, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.new(1, -40, 0, 56), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = content})
        ui.TextStroke(colors.Void, 1.5, 0.5).Parent = v17.name
        local ui2 = ui.new("Frame", {Name = "Trophies", AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.new(1, -40, 0, 48), ZIndex = 2, (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = content})
        v17.row = ui2
        v17.oldTrophy = RankArt.Trophy(24, {LayoutOrder = 1, ZIndex = 2, Parent = ui2})
        v17.old = ui.new("TextLabel", {Name = "Old", AutoLocalize = false, RichText = true, Text = "", TextSize = 22, LayoutOrder = 2, ZIndex = 2, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 30), FontFace = fonts.Display, TextColor3 = colors.TextMuted, Parent = ui2})
        v17.arrow = ui.Icon("chevRight", 22, colors.TextMuted, {Name = "Arrow", LayoutOrder = 3, Parent = ui2})
        v17.newTrophy = RankArt.Trophy(34, {LayoutOrder = 4, ZIndex = 2, Parent = ui2})
        v17.count = ui.new("TextLabel", {Name = "New", AutoLocalize = false, Text = "0", TextSize = 40, LayoutOrder = 5, ZIndex = 2, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 46), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = ui2})
        v17.setCount = ui.CountUp(v17.count, ui.FormatNumber, 1.2)
        v17.line = ui.new("TextLabel", {Name = "Reward", AutoLocalize = false, Text = "", TextSize = 16, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.new(1, -40, 0, 22), FontFace = fonts.Heavy, TextColor3 = textColor3, TextTruncate = Enum.TextTruncate.AtEnd, Parent = content})
        v17.roadBtn = ui.Button({Name = "RankRoad", Text = "RANK ROAD", TextSize = 22, Style = "Dark", AnchorPoint = Vector2.new(1, 1), Size = udim2FromOffset(300, 60), Parent = content})
        v17.goBtn = ui.Button({Name = "Go", Text = "LET'S GO", TextSize = 22, Style = "Primary", AnchorPoint = Vector2.new(0, 1), Size = udim2FromOffset(300, 60), Parent = content})
        v17.goBtn.Activated:Connect(close)
        v17.roadBtn.Activated:Connect(
            function()
                --[[
                  line: 135
                  upvalues:
                    menuManager (copy, index: 1)
                ]]
                menuManager.Open("Ranks")
            end
        )
    end

    local function layout()
        --[[
          name: layout
          line: 141
          upvalues:
            v17 (ref,  index: 1)
            ui (copy, index: 2)
            udim2FromOffset (copy, index: 3)
        ]]
        local textSize

        if not v17 then
            return
        end

        local compact = ui.Compact
        local v47 = ui.CanvasSize()
        local v48 = ui.TopInset()
        local v49 = if compact then math.floor(v47.X - 24) else 720
        local flooredValue = if compact then math.floor((math.clamp((v47.Y - v48) - 12, 400, 540))) else math.floor((math.clamp((v47.Y - v48) - 40, 520, 640)))
        v17.win.Holder.Size = udim2FromOffset(v49, flooredValue)
        local v51 = flooredValue - 80 - 32
        local v52 = compact and 150 or 220
        local v53 = compact and 44 or 56
        local v54 = compact and 44 or 48
        local v55 = compact and 56 or 60
        local v56 = ((((v52 + 4) + v53) + 6) + v54) + 14 + 22
        local v57 = math.max(0, (math.floor((((v51 - v55) - 20) - v56) / 2)))
        v17.emblem.Size = udim2FromOffset(v52, v52)
        v17.emblem.Position = UDim2.new(0.5, 0, 0, v57)
        v17.glow.Position = UDim2.new(0.5, 0, 0, v57 + (v52 / 2))
        v17.glow.Size = udim2FromOffset(math.floor(v52 * 1.6), (math.floor(v52 * 1.35)))
        local v58 = v57 + v52 + 4
        v17.name.Position = UDim2.new(0.5, 0, 0, v58)
        v17.name.Size = UDim2.new(1, -40, 0, v53)
        local name = v17.name

        if compact then
            textSize = 40
        else
            textSize = 52
        end

        name.TextSize = textSize
        local v60 = v58 + (v53 + 6)
        v17.row.Position = UDim2.new(0.5, 0, 0, v60)
        v17.row.Size = UDim2.new(1, -40, 0, v54)
        v17.count.TextSize = compact and 34 or 40
        local v61 = v60 + (v54 + 14)
        v17.line.Position = UDim2.new(0.5, 0, 0, v61)

        for _, v63 in {v17.roadBtn, v17.goBtn} do
            v63.Instance.Size = udim2FromOffset(300, v55)
        end

        v17.roadBtn.Instance.Position = UDim2.new(0.5, -10, 1, 0)
        v17.goBtn.Instance.Position = UDim2.new(0.5, 10, 1, 0)
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 179
              upvalues:
                v17 (ref,  index: 1)
                layout (copy, index: 2)
            ]]
            if v17 and v17.win.Root.Visible then
                layout()
            end
        end
    )

    local function paintRank(a65)
        --[[
          name: paintRank
          line: 185
          upvalues:
            RankArt (copy, index: 1)
            v17 (ref,  index: 2)
            a7 (copy, index: 3)
            Ranks (copy, index: 4)
        ]]
        local v66 = RankArt.Color(a65)
        RankArt.SetEmblem(v17.emblem, a65)
        v17.name.Text = a7.Loc.T(string.upper(Ranks.Get(a65).name))
        v17.name.TextColor3 = v66
        v17.glow.ImageColor3 = v66
    end

    local function play(a68)
        --[[
          name: play
          line: 194
          upvalues:
            count (ref,  index: 1)
            v17 (ref,  index: 2)
            a7 (copy, index: 3)
            rewardWords (copy, index: 4)
            Ranks (copy, index: 5)
            endDate (copy, index: 6)
            ui (copy, index: 7)
            paintRank (copy, index: 8)
            playing (ref,  index: 9)
        ]]
        local v69
        count += 1
        local v70 = count
        local reset = a68.reset ~= false
        local number = tonumber(a68.from) or 0
        local number2 = tonumber(a68.to) or 0
        local reset2 = reset

        if reset2 then
            v69 = number ~= number2
        else
            v69 = reset2
        end

        local season = a68.season
        local v76 = string.match(tostring(season), "%d+") or string.upper((tostring(season)))
        v17.win.Title.Text = if reset then a7.Loc.T("RANKED RESET") else a7.Loc.T(string.format("SEASON %s ENDS", v76))
        local subtitle = v17.win.Subtitle
        local v78 = a7.Loc.T("Season")
        subtitle.Text = v78 .. " " .. v76 .. "  ·  " .. a7.Loc.T((reset
            and (v69 and "trophies above Diamond were lowered" or "your rank carries over"))
            or "your best rank earned its reward")
        v17.win.Subtitle.Visible = true
        local reward = type(a68.reward) == "table" and 0 < (tonumber(a68.reward.rank) or 0) and a68.reward
            or nil

        if reward then
            local line = v17.line
            local stringFormat = string.format
            local v82 = a7.Loc.T("SEASON")
            local season2 = reward.season
            line.Text = stringFormat("%s %s:  %s", v82, (string.match(tostring(season2), "%d+")
                or string.upper((tostring(season2)))), (rewardWords(tostring(reward.season), reward.rank)))
        else
            local v84
            local v85 = Ranks.RankOf(number2)
            local v86 = rewardWords(tostring(a68.season), v85)
            local v87 = endDate()
            local v88 = a7.Loc.T("Finish")
            local v89 = a7.Loc.T(string.upper(Ranks.Get(v85).name))

            if v87 then
                v84 = " " .. a7.Loc.T("by") .. " " .. v87
            else
                v84 = ""
            end

            local v90 = v88 .. " " .. v89 .. v84
            v17.line.Text = if v86 ~= "" then v90 .. ": " .. v86 else a7.Loc.T("Reach SILVER for a season title")
        end

        local old = v17.old
        local oldTrophy = v17.oldTrophy
        local arrow = v17.arrow
        old.Visible = v69
        oldTrophy.Visible = v69
        arrow.Visible = v69
        v17.old.Text = "<s>" .. ui.FormatNumber(number) .. "</s>"

        if not reset and reward then
            paintRank(reward.rank)
            v17.setCount(number2, true)
            playing = false

            return
        end

        if v69 then
            paintRank(Ranks.RankOf(number))
            v17.setCount(number, true)
            playing = true

            task.delay(
                0.45,
                function()
                    --[[
                      line: 228
                      upvalues:
                        v70 (copy, index: 1)
                        count (ref,  index: 2)
                        v17 (ref,  index: 3)
                        number2 (copy, index: 4)
                        playing (ref,  index: 5)
                        Ranks (copy, index: 6)
                        number (copy, index: 7)
                        paintRank (copy, index: 8)
                        ui (copy, index: 9)
                    ]]
                    if v70 ~= count then
                        return
                    end

                    v17.setCount(number2)

                    task.delay(
                        1.25,
                        function()
                            --[[
                              line: 233
                              upvalues:
                                v70 (copy, index: 1)
                                count (ref,  index: 2)
                                playing (ref,  index: 3)
                                Ranks (copy, index: 4)
                                number2 (copy, index: 5)
                                number (copy, index: 6)
                                paintRank (copy, index: 7)
                                ui (copy, index: 8)
                                v17 (ref,  index: 9)
                            ]]
                            if v70 ~= count then
                                return
                            end

                            playing = false

                            if Ranks.RankOf(number2) ~= Ranks.RankOf(number) then
                                paintRank(Ranks.RankOf(number2))
                                ui.Pop(v17.emblem, 0.7)
                            end
                        end
                    )
                end
            )

            return
        end

        paintRank(Ranks.RankOf(number2))
        v17.setCount(number2, true)
        playing = false
    end

    local function markSeen()
        --[[
          name: markSeen
          line: 251
          upvalues:
            v20 (ref,  index: 1)
            v21 (ref,  index: 2)
            a7 (copy, index: 3)
        ]]
        if v20 and not v21 then
            a7.Remotes.Fire("RankedSeasonAction", "Seen", v20.season)
        end

        v20 = nil
        v21 = false
    end

    menuManager.Register(
        "SeasonStart",
        {
            open = (function(a95)
                --[[
                  name: open
                  line: 260
                  upvalues:
                    build (copy, index: 1)
                    state (copy, index: 2)
                    close (copy, index: 3)
                    v20 (ref,  index: 4)
                    layout (copy, index: 5)
                    play (copy, index: 6)
                    v17 (ref,  index: 7)
                ]]
                local v96
                build()

                if type(a95) == "table" then
                    v96 = a95
                else
                    local v97 = state.Profile or {}
                    local ranked = v97.ranked
                    v96 = type(ranked) == "table" and ranked.notice or nil
                end

                if type(v96) ~= "table" then
                    task.defer(close)
                    return
                end

                v20 = v96
                layout()
                play(v96)
                v17.win:Open()
            end),
            close = (function(a99)
                --[[
                  name: close
                  line: 276
                  upvalues:
                    count (ref,  index: 1)
                    playing (ref,  index: 2)
                    v20 (ref,  index: 3)
                    v21 (ref,  index: 4)
                    a7 (copy, index: 5)
                    v17 (ref,  index: 6)
                ]]
                count += 1
                playing = false

                if v20 and not v21 then
                    a7.Remotes.Fire("RankedSeasonAction", "Seen", v20.season)
                end

                v20 = nil
                v21 = false

                if v17 then
                    v17.win:Close(a99)
                end
            end),
            select = (function()
                --[[
                  name: select
                  line: 284
                  upvalues:
                    v17 (ref, index: 1)
                ]]
                if v17 then
                    return v17.goBtn.Instance
                end

                return nil
            end)
        }
    )

    local v100 = {}

    local function pending()
        --[[
          name: pending
          line: 291
          upvalues:
            state (copy, index: 1)
            v100 (copy, index: 2)
            a7 (copy, index: 3)
        ]]
        local notice
        local v103 = state.Profile or {}
        local ranked = v103.ranked

        if type(ranked) == "table" and type(ranked.notice) == "table" then
            notice = ranked.notice
        else
            notice = nil
        end

        if not notice then
            return nil
        end

        if notice.reset == false or (tonumber(notice.from) or 0) ~= (tonumber(notice.to) or 0) then
            return notice
        end

        local text = tostring(notice.season)

        if not v100[text] then
            v100[text] = true
            a7.Remotes.Fire("RankedSeasonAction", "Seen", notice.season)
        end

        return nil
    end

    local function joinTaken()
        --[[
          name: joinTaken
          line: 308
          upvalues:
            localPlayer (copy, index: 1)
        ]]
        local joinPopup = localPlayer:GetAttribute("JoinPopup")
        return (joinPopup ~= nil) and (joinPopup ~= "SeasonStart")
    end

    local function lobbyQuiet()
        --[[
          name: lobbyQuiet
          line: 312
          upvalues:
            state (copy, index: 1)
            menuManager (copy, index: 2)
            a7 (copy, index: 3)
            localPlayer (copy, index: 4)
        ]]
        return not state.InMatch()
            and not menuManager.IsOpen()
            and not a7.IsHudHiddenFor("Reveal")
            and not a7.IsHudHiddenFor("RankUp")
            and not a7.IsHudHiddenFor("MatchEnd")
            and not a7.IsHudHiddenFor("Celebrate")
            and not a7.IsHudHiddenFor("Intro")
            and localPlayer:GetAttribute("News") == nil
            and 5 <= time()
            and localPlayer:GetAttribute("WelcomeCard") ~= true
            and localPlayer:GetAttribute("Teleporting") ~= true
            and localPlayer:GetAttribute("Queued") ~= true
            and localPlayer.Character ~= nil
    end

    local waiting = false
    local v110 = {}

    local function maybeShow()
        --[[
          name: maybeShow
          line: 329
          upvalues:
            pending (copy, index: 1)
            waiting (ref,  index: 2)
            v110 (copy, index: 3)
            localPlayer (copy, index: 4)
            lobbyQuiet (copy, index: 5)
            menuManager (copy, index: 6)
        ]]
        local v112 = pending()

        if not waiting and v112 and not v110[tostring(v112.season) .. tostring(v112.reset)] then
            local joinPopup = localPlayer:GetAttribute("JoinPopup")
            local v114 = joinPopup ~= nil and joinPopup ~= "SeasonStart"
            if not v114 then
                waiting = true

                task.spawn(
                    function()
                        --[[
                          line: 335
                          upvalues:
                            pending (copy, index: 1)
                            localPlayer (copy, index: 2)
                            lobbyQuiet (copy, index: 3)
                            v110 (copy, index: 4)
                            menuManager (copy, index: 5)
                            waiting (ref,  index: 6)
                        ]]
                        local timestamp
                        local v116
                        local timestamp2 = os.clock()

                        while pending() do
                            local timestamp3
                            local joinPopup = localPlayer:GetAttribute("JoinPopup")
                            local v120 = joinPopup ~= nil and joinPopup ~= "SeasonStart"
                            if v120 then
                                break
                            end

                            if not (os.clock() - timestamp2 < 600) then
                                break
                            end

                            if lobbyQuiet() then
                                timestamp3 = timestamp or os.clock()

                                if 1.5 <= os.clock() - timestamp3 then
                                    v116 = pending()

                                    if v116 then
                                        local joinPopup2 = localPlayer:GetAttribute("JoinPopup")
                                        local v122 = joinPopup2 ~= nil and joinPopup2 ~= "SeasonStart"
                                        if not v122 then
                                            v110[tostring(v116.season) .. tostring(v116.reset)] = true
                                            localPlayer:SetAttribute("JoinPopup", "SeasonStart")
                                            menuManager.Open("SeasonStart")
                                        end
                                    end

                                    break
                                end
                            else
                                timestamp3 = nil
                            end

                            task.wait(0.25)
                            timestamp = timestamp3
                        end

                        waiting = false
                    end
                )
            end
        end
    end

    state.ProfileChanged:Connect(maybeShow)
    maybeShow()

    a7.Debug.seasonStart = function(a123, a124, a125)
        --[[
          line: 361
          upvalues:
            pending (copy, index: 1)
            menuManager (copy, index: 2)
            waiting (ref,  index: 3)
            playing (ref,  index: 4)
            Ranks (copy, index: 5)
            v21 (ref,  index: 6)
        ]]
        if a123 == "state" then
            return {pending = pending() or false, open = menuManager.IsOpen("SeasonStart"), waiting = waiting, playing = playing}
        end

        if a123 == "skip" then
            return true
        end

        local number = tonumber(a123) or 18484
        local v127 = tonumber(a124) or Ranks.SeasonCompress(number)
        local number2 = tonumber(a125)
        v21 = true
        local open = menuManager.Open
        local v130 = {season = "s1", from = number, to = v127}
        v130.reset = number2 == nil or number ~= v127
        v130.reward = number2 and {season = "s1", rank = number2} or nil
        open("SeasonStart", v130)
        v21 = true

        return true
    end
end

return v5