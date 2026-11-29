local guiService = game:GetService("GuiService")
local players = game:GetService("Players")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local Signal = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Signal"))
local Keybinds = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Keybinds"))

return {
    Init = (function(a7)
        --[[
          name: Init
          line: 36
          upvalues:
            players (copy, index: 1)
            Signal (copy, index: 2)
            tweenService (copy, index: 3)
            guiService (copy, index: 4)
            Keybinds (copy, index: 5)
            userInputService (copy, index: 6)
        ]]
        local refreshRank
        local paintHover
        local v10
        local v11 = false
        local ui = a7.UI
        local theme = a7.Theme
        local state = a7.State
        local colors = theme.Colors
        local fonts = theme.Fonts
        local localPlayer = players.LocalPlayer
        local ui2 = ui.new("Frame", {Name = "LobbyHud", Size = UDim2.fromScale(1, 1), Parent = a7.Canvas.HUD})
        local v19 = ui.Panel({Name = "PlayerChip", BackgroundTransparency = 0.22, Size = UDim2.fromOffset(340, 78), Trim = colors.Accent, Parent = ui2})
        local RankArt = require(script.Parent.Parent.RankArt)
        local ranks = RankArt.Ranks

        do
            local function trophiesNow()
                --[[
                  name: trophiesNow
                  line: 64
                  upvalues:
                    state (copy, index: 1)
                ]]
                local number = tonumber(state.Get("Trophies"))
                if not number then
                    if state.Profile then
                        number = tonumber(state.Profile.trophies)
                        number = number or 0
                    else
                        number = 0
                    end
                end

                return number
            end
        end

        local v24 = RankArt.Emblem
        local rankOf = ranks.RankOf
        local number = tonumber(state.Get("Trophies"))
        if not number then
            if state.Profile then
                number = tonumber(state.Profile.trophies)

                if not number then
                    v11 = true
                end
            else
                v11 = true
            end
        end

        if v11 then
            number = 0
        end

        v24 = v24(rankOf(number), 64, {Name = "RankEmblem", ZIndex = 3, Parent = v19})
        local parent = ui.new("TextLabel", {Name = "PlayerName", AutoLocalize = false, TextSize = 22, ZIndex = 3, Text = localPlayer.DisplayName, FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v19})
        ui.TextStroke(colors.Void, 1.5, 0.4).Parent = parent
        local streakSlot = ui.new("Frame", {Name = "StreakSlot", BackgroundTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(1, 0), Parent = v19})
        local parent2 = ui.new("Frame", {Name = "RankRow", AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, ZIndex = 3, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v19})
        local parent3 = ui.new("TextLabel", {Name = "RankName", Text = "", TextSize = 16, LayoutOrder = 1, ZIndex = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = parent2})
        ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent3
        RankArt.Trophy(16, {LayoutOrder = 2, ZIndex = 3, Parent = parent2})
        local parent4 = ui.new("TextLabel", {Name = "Trophies", Text = "0", TextSize = 17, LayoutOrder = 3, ZIndex = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent2})
        ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent4
        local parent5 = ui.new("Frame", {Name = "LevelPill", AnchorPoint = Vector2.new(1, 0), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.15, ClipsDescendants = true, ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = v19})
        ui.Stroke(colors.Xp, 1, 0.55).Parent = parent5
        local parent6 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = parent5})
        local v34 = ui.Gradient(theme.Lighten(colors.Xp, 0.2), colors.Xp, 0)
        v34.Parent = parent6
        local numberValue = Instance.new("NumberValue")

        do
            local function paintLevelFill()
                --[[
                  name: paintLevelFill
                  line: 149
                  upvalues:
                    numberValue (copy, index: 1)
                    v34 (copy, index: 2)
                ]]
                local transparency
                local clampedValue = math.clamp(numberValue.Value, 0, 1)

                if not (clampedValue <= 0.002) then
                    transparency = if 0.998 <= clampedValue then NumberSequence.new(0) else NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(clampedValue, 0), NumberSequenceKeypoint.new(math.min(clampedValue + 0.002, 1), 1), NumberSequenceKeypoint.new(1, 1)})
                else
                    transparency = NumberSequence.new(1)
                end

                v34.Transparency = transparency
            end

            numberValue.Changed:Connect(paintLevelFill)
            paintLevelFill()
        end

        local parent7 = ui.new("TextLabel", {Name = "Level", Text = "LV 1", TextSize = 15, ZIndex = 4, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent5})
        ui.TextStroke(colors.Void, 1.5, 0.3).Parent = parent7
        local v40 = ui.Bar({Name = "RankBar", Color = colors.Accent, Parent = v19})
        v40.Frame.ZIndex = 3
        v40.Fill.ZIndex = 3

        local function streakShown()
            --[[
              name: streakShown
              line: 180
              upvalues:
                streakSlot (copy, index: 1)
            ]]
            for _, child in streakSlot:GetChildren() do
                if child:IsA("GuiObject") and child.Visible then
                    return true
                end
            end

            return false
        end

        local textService = game:GetService("TextService")
        local v45 = {name = 16, trophies = 17}
        local v46 = 0
        local count = 0

        do
            local function fitRow()
                --[[
                  name: fitRow
                  line: 194
                  upvalues:
                    count (ref,  index: 1)
                    textService (copy, index: 2)
                    v19 (copy, index: 3)
                    v46 (ref,  index: 4)
                    v45 (copy, index: 5)
                    parent3 (copy, index: 6)
                    parent4 (copy, index: 7)
                ]]
                count += 1
                local v49 = count

                task.spawn(
                    function()
                        --[[
                          line: 197
                          upvalues:
                            textService (copy, index: 1)
                            v19 (copy, index: 2)
                            v46 (ref,  index: 3)
                            v45 (copy, index: 4)
                            parent3 (copy, index: 5)
                            parent4 (copy, index: 6)
                            v49 (copy, index: 7)
                            count (ref,  index: 8)
                        ]]
                        local function width(a51, size: number)
                            --[[
                              name: width
                              line: 198
                              upvalues:
                                textService (copy, index: 1)
                            ]]
                            local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                            getTextBoundsParams.Text = a51.Text
                            getTextBoundsParams.Font = a51.FontFace
                            getTextBoundsParams.Size = size
                            getTextBoundsParams.Width = 1000
                            local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)
                            if success then
                                return textBoundsAsync.X
                            end

                            return 0
                        end

                        local v56 = v19.Size.X.Offset - v46
                        local v57 = v45.name
                        local v58 = v45.trophies

                        while 11 < v57 do
                            local x
                            local x2
                            local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                            getTextBoundsParams.Text = parent3.Text
                            getTextBoundsParams.Font = parent3.FontFace
                            getTextBoundsParams.Size = v57
                            getTextBoundsParams.Width = 1000
                            local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)

                            if success then
                                x = textBoundsAsync.X
                            else
                                x = 0
                            end

                            local getTextBoundsParams2 = Instance.new("GetTextBoundsParams")
                            getTextBoundsParams2.Text = parent4.Text
                            getTextBoundsParams2.Font = parent4.FontFace
                            getTextBoundsParams2.Size = v58
                            getTextBoundsParams2.Width = 1000
                            local success2, textBoundsAsync2 = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams2)

                            if success2 then
                                x2 = textBoundsAsync2.X
                            else
                                x2 = 0
                            end

                            if not (v56 < ((x + x2) + 16) + 12) then
                                break
                            end

                            v57 -= 1
                            v58 -= 1
                        end

                        if v49 == count then
                            parent3.TextSize = v57
                            parent4.TextSize = v58
                        end
                    end
                )
            end
        end

        local function layoutChip(a68: boolean)
            --[[
              name: layoutChip
              line: 218
              upvalues:
                v24 (copy, index: 1)
                parent (copy, index: 2)
                parent2 (copy, index: 3)
                v45 (copy, index: 4)
                streakShown (copy, index: 5)
                streakSlot (copy, index: 6)
                parent5 (copy, index: 7)
                parent7 (copy, index: 8)
                v46 (ref,  index: 9)
                count (ref,  index: 10)
                textService (copy, index: 11)
                v19 (copy, index: 12)
                parent3 (copy, index: 13)
                parent4 (copy, index: 14)
                v40 (copy, index: 15)
            ]]
            local streakShown2
            local v70 = 78
            local v71 = 64
            local v72 = 7
            local v73 = 80
            local v74 = 12
            local v75 = 7
            local v76 = 26
            local v77 = 35
            local v78 = 20
            local v79 = 61
            local v80 = 9
            local v81 = 66
            local v82 = 27
            local v83 = 6

            if a68 then
                v70 = 72
                v71 = 56
                v72 = 6
                v73 = 69
                v74 = 10
                v75 = 5
                v76 = 24
                v77 = 31
                v78 = 18
                v79 = 55
                v80 = 8
                v81 = 58
                v82 = 25
                v83 = 5
            end

            v24.Size = UDim2.fromOffset(v71, v71)
            v24.AnchorPoint = Vector2.new(0, 0.5)
            v24.Position = UDim2.new(0, v72, 0.5, 0)
            parent.TextSize = a68 and 20 or 22
            parent.Position = UDim2.fromOffset(v73, v75)
            parent2.Position = UDim2.fromOffset(v73, v77)
            parent2.Size = UDim2.fromOffset(0, v78)
            v45.name = a68 and 15 or 16

            if a68 then
                streakShown2 = 16
                streakShown2 = streakShown
            else
                streakShown2 = 17
                streakShown2 = streakShown
            end

            v45.trophies = streakShown2
            local visible = streakShown2()
            streakSlot.Visible = visible
            streakSlot.Size = UDim2.fromOffset(v81, v82)
            parent5.Size = UDim2.fromOffset(v81, v82)
            parent7.TextSize = a68 and 14 or 15

            if visible then
                local flooredValue = math.floor(((v70 - (v82 * 2)) - v83) / 2)
                streakSlot.Position = UDim2.new(1, -v74, 0, flooredValue)
                parent5.Position = UDim2.new(1, -v74, 0, (flooredValue + v82) + v83)
            else
                parent5.Position = UDim2.new(1, -v74, 0, (math.floor((v70 - v82) / 2)))
            end

            local v86 = v74 + v81 + 12
            v46 = v73 + v86
            count += 1
            local v87 = count

            task.spawn(
                function()
                    --[[
                      line: 197
                      upvalues:
                        textService (copy, index: 1)
                        v19 (copy, index: 2)
                        v46 (ref,  index: 3)
                        v45 (copy, index: 4)
                        parent3 (copy, index: 5)
                        parent4 (copy, index: 6)
                        v87 (copy, index: 7)
                        count (ref,  index: 8)
                    ]]
                    local function width(a89, size: number)
                        --[[
                          name: width
                          line: 198
                          upvalues:
                            textService (copy, index: 1)
                        ]]
                        local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                        getTextBoundsParams.Text = a89.Text
                        getTextBoundsParams.Font = a89.FontFace
                        getTextBoundsParams.Size = size
                        getTextBoundsParams.Width = 1000
                        local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)
                        if success then
                            return textBoundsAsync.X
                        end

                        return 0
                    end

                    local v94 = v19.Size.X.Offset - v46
                    local v95 = v45.name
                    local v96 = v45.trophies

                    while 11 < v95 do
                        local x
                        local x2
                        local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                        getTextBoundsParams.Text = parent3.Text
                        getTextBoundsParams.Font = parent3.FontFace
                        getTextBoundsParams.Size = v95
                        getTextBoundsParams.Width = 1000
                        local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)

                        if success then
                            x = textBoundsAsync.X
                        else
                            x = 0
                        end

                        local getTextBoundsParams2 = Instance.new("GetTextBoundsParams")
                        getTextBoundsParams2.Text = parent4.Text
                        getTextBoundsParams2.Font = parent4.FontFace
                        getTextBoundsParams2.Size = v96
                        getTextBoundsParams2.Width = 1000
                        local success2, textBoundsAsync2 = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams2)

                        if success2 then
                            x2 = textBoundsAsync2.X
                        else
                            x2 = 0
                        end

                        if not (v94 < ((x + x2) + 16) + 12) then
                            break
                        end

                        v95 -= 1
                        v96 -= 1
                    end

                    if v87 == count then
                        parent3.TextSize = v95
                        parent4.TextSize = v96
                    end
                end
            )

            parent.Size = UDim2.new(1, -v73 - v86, 0, v76)
            v40.Frame.Position = UDim2.fromOffset(v73, v79)
            v40.Frame.Size = UDim2.new(1, -v73 - v86, 0, v80)
        end

        local v105 = false

        do
            local function watchStreak(a107)
                --[[
                  name: watchStreak
                  line: 259
                  upvalues:
                    layoutChip (copy, index: 1)
                    v105 (ref,  index: 2)
                ]]
                if a107:IsA("GuiObject") then
                    a107:GetPropertyChangedSignal("Visible"):Connect(
                        function()
                            --[[
                              line: 261
                              upvalues:
                                layoutChip (copy, index: 1)
                                v105 (ref,  index: 2)
                            ]]
                            layoutChip(v105)
                        end
                    )
                    layoutChip(v105)
                end
            end

            streakSlot.ChildAdded:Connect(watchStreak)

            for _, child in streakSlot:GetChildren() do
                watchStreak(child)
            end
        end

        do
            local ui3 = ui.new("TextButton", {Name = "OpenCard", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 6, Size = UDim2.fromScale(1, 1), Parent = v19})
            local uiStroke = v19:FindFirstChildOfClass("UIStroke")
            local v112 = not uiStroke and 0.9 or uiStroke.Transparency
            local v113 = if uiStroke then uiStroke.Color else colors.Stroke

            do
                local v114 = false

                paintHover = function(a115)
                    --[[
                      name: paintHover
                      line: 287
                      upvalues:
                        uiStroke (copy, index: 1)
                        ui (copy, index: 2)
                        theme (copy, index: 3)
                        v114 (ref,  index: 4)
                        colors (copy, index: 5)
                        v113 (copy, index: 6)
                        v112 (copy, index: 7)
                        v19 (copy, index: 8)
                    ]]
                    if uiStroke then
                        local tween = ui.Tween
                        local fast = theme.Tween.Fast
                        local v118 = {Color = if not v114 and not a115 then v113 else colors.Accent}
                        v118.Transparency = a115 and 0.1 or v114 and 0.35 or v112
                        tween(uiStroke, fast, v118)
                    end

                    local tween = ui.Tween
                    local fast = theme.Tween.Fast
                    local v121 = {}
                    v121.BackgroundTransparency = a115 and 0.3 or v114 and 0.12 or 0.22
                    tween(v19, fast, v121)
                end

                ui3.MouseEnter:Connect(
                    function()
                        --[[
                          line: 296
                          upvalues:
                            v114 (ref,  index: 1)
                            ui (copy, index: 2)
                            a7 (copy, index: 3)
                            paintHover (copy, index: 4)
                        ]]
                        v114 = true

                        if not ui.Touch then
                            a7.Sounds.Play("Hover")
                        end

                        paintHover()
                    end
                )

                ui3.MouseLeave:Connect(
                    function()
                        --[[
                          line: 303
                          upvalues:
                            v114 (ref,  index: 1)
                            paintHover (copy, index: 2)
                        ]]
                        v114 = false
                        paintHover()
                    end
                )

                ui3.MouseButton1Down:Connect(
                    function()
                        --[[
                          line: 307
                          upvalues:
                            paintHover (copy, index: 1)
                        ]]
                        paintHover(true)
                    end
                )
                ui3.MouseButton1Up:Connect(
                    function()
                        --[[
                          line: 310
                          upvalues:
                            paintHover (copy, index: 1)
                        ]]
                        paintHover()
                    end
                )

                ui3.Activated:Connect(
                    function()
                        --[[
                          line: 313
                          upvalues:
                            v114 (ref,  index: 1)
                            paintHover (copy, index: 2)
                            a7 (copy, index: 3)
                        ]]
                        v114 = false
                        paintHover()
                        a7.Sounds.Play("Click")
                        a7.MenuManager.Toggle("Ranks")
                    end
                )
            end

            do
                local v122 = -1
                local v123 = -1

                refreshRank = function()
                    --[[
                      name: refreshRank
                      line: 325
                      upvalues:
                        state (copy, index: 1)
                        v122 (ref,  index: 2)
                        ranks (copy, index: 3)
                        RankArt (copy, index: 4)
                        v24 (copy, index: 5)
                        parent3 (copy, index: 6)
                        parent4 (copy, index: 7)
                        ui (copy, index: 8)
                        count (ref,  index: 9)
                        textService (copy, index: 10)
                        v19 (copy, index: 11)
                        v46 (ref,  index: 12)
                        v45 (copy, index: 13)
                        v40 (copy, index: 14)
                        theme (copy, index: 15)
                        v123 (ref,  index: 16)
                    ]]
                    local v124 = false
                    local number = tonumber(state.Get("Trophies"))
                    if not number then
                        if state.Profile then
                            number = tonumber(state.Profile.trophies)

                            if not number then
                                v124 = true
                            end
                        else
                            v124 = true
                        end
                    end

                    if v124 then
                        number = 0
                    end

                    local v126 = math.max(0, (math.floor(number)))

                    if v126 == v122 then
                        return
                    end

                    local v127, v128, v129 = ranks.Progress(v126)
                    local textColor3 = RankArt.Color(v127)
                    RankArt.SetEmblem(v24, v127)
                    parent3.Text = string.upper(ranks.Get(v127).name)
                    parent3.TextColor3 = textColor3
                    parent4.Text = ui.FormatNumber(v126)
                    count += 1
                    local v131 = count

                    task.spawn(
                        function()
                            --[[
                              line: 197
                              upvalues:
                                textService (copy, index: 1)
                                v19 (copy, index: 2)
                                v46 (ref,  index: 3)
                                v45 (copy, index: 4)
                                parent3 (copy, index: 5)
                                parent4 (copy, index: 6)
                                v131 (copy, index: 7)
                                count (ref,  index: 8)
                            ]]
                            local function width(a133, size: number)
                                --[[
                                  name: width
                                  line: 198
                                  upvalues:
                                    textService (copy, index: 1)
                                ]]
                                local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                                getTextBoundsParams.Text = a133.Text
                                getTextBoundsParams.Font = a133.FontFace
                                getTextBoundsParams.Size = size
                                getTextBoundsParams.Width = 1000
                                local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)
                                if success then
                                    return textBoundsAsync.X
                                end

                                return 0
                            end

                            local v138 = v19.Size.X.Offset - v46
                            local v139 = v45.name
                            local v140 = v45.trophies

                            while 11 < v139 do
                                local x
                                local x2
                                local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                                getTextBoundsParams.Text = parent3.Text
                                getTextBoundsParams.Font = parent3.FontFace
                                getTextBoundsParams.Size = v139
                                getTextBoundsParams.Width = 1000
                                local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)

                                if success then
                                    x = textBoundsAsync.X
                                else
                                    x = 0
                                end

                                local getTextBoundsParams2 = Instance.new("GetTextBoundsParams")
                                getTextBoundsParams2.Text = parent4.Text
                                getTextBoundsParams2.Font = parent4.FontFace
                                getTextBoundsParams2.Size = v140
                                getTextBoundsParams2.Width = 1000
                                local success2, textBoundsAsync2 = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams2)

                                if success2 then
                                    x2 = textBoundsAsync2.X
                                else
                                    x2 = 0
                                end

                                if not (v138 < ((x + x2) + 16) + 12) then
                                    break
                                end

                                v139 -= 1
                                v140 -= 1
                            end

                            if v131 == count then
                                parent3.TextSize = v139
                                parent4.TextSize = v140
                            end
                        end
                    )

                    if const uiGradient = v40.Fill:FindFirstChildOfClass("UIGradient") then
                        uiGradient.Color = ColorSequence.new(theme.Lighten(textColor3, 0.2), textColor3)
                    end

                    local set = v40.Set
                    local v151 = if v129 and 0 < v129 then v128 / v129 else 1
                    set(v151, v122 < 0)

                    if 0 <= v122 then
                        if v123 < v127 then
                            ui.Pop(v24, 1.4)
                        else
                            ui.Bump(parent4, 0.12)
                        end
                    end

                    v122 = v126
                    v123 = v127
                end
            end

            refreshRank()

            state.AttrChanged:Connect(
                function(a152)
                    --[[
                      line: 352
                      upvalues:
                        refreshRank (copy, index: 1)
                    ]]
                    if a152 == "Trophies" then
                        refreshRank()
                    end
                end
            )

            state.ProfileChanged:Connect(refreshRank)
        end

        local playButton = ui.Button({Name = "Play", Text = "PLAY", TextSize = 46, Style = "Primary", Radius = 16, Size = UDim2.fromOffset(300, 96), AnchorPoint = Vector2.new(1, 1), Icon = ui.Image(ui.Assets.Icons.CrossedArrows, {Size = UDim2.fromOffset(36, 34), ImageColor3 = colors.Text}), Parent = ui2})
        local parent8 = ui.new("TextLabel", {Name = "Sub", Text = "3V3  ·  BEST OF 5", TextSize = 15, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 2), Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = playButton.Instance})
        ui.TextStroke(colors.Void, 1.5, 0.3).Parent = parent8
        local number2 = 2

        pcall(
            function()
                --[[
                  line: 386
                  upvalues:
                    number2 (ref, index: 1)
                ]]
                local Config = require(game:GetService("ReplicatedStorage").Shared.Config)
                number2 = tonumber(Config.FIRST_MATCH_ROUNDS_TO_WIN) or number2
            end
        )

        local parent9 = ui.new("Frame", {Name = "Pad", ZIndex = 4, Size = UDim2.fromScale(1, 1), Parent = playButton.Face})
        ui.PadActionCap("Play", {Height = 28, ZIndex = 4, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Parent = parent9})

        do
            local v158 = {["3v3"] = "3V3", ["1v1"] = "1V1", gungame = "GUN GAME"}
            local text = "3V3  ·  1V1"

            pcall(
                function()
                    --[[
                      line: 402
                      upvalues:
                        v158 (copy, index: 1)
                        text (ref,  index: 2)
                    ]]
                    local Config = require(game:GetService("ReplicatedStorage").Shared.Config)

                    if type(Config.MENU_MODES) == "table" then
                        local parts = {}

                        for _, menuMode in Config.MENU_MODES do
                            table.insert(parts, (v158[menuMode] or string.upper((tostring(menuMode)))))
                        end

                        text = table.concat(parts, "  ·  ")
                    end
                end
            )

            local function refreshPlaySub()
                --[[
                  name: refreshPlaySub
                  line: 412
                  upvalues:
                    state (copy, index: 1)
                    number2 (ref,  index: 2)
                    parent8 (copy, index: 3)
                    text (ref,  index: 4)
                ]]
                local v165
                local profile = state.Profile
                local v167 = state.HasProfile
                    and type(profile) == "table"
                    and type(profile.stats) == "table"
                    and profile.stats.matches == 0

                if v167 then
                    v165 = number2
                else
                    v165 = state.DEFAULT_ROUNDS_TO_WIN
                end

                parent8.Text = if state.Get("Duel") == true then text else string.format("3V3  ·  BEST OF %d", (v165 * 2) - 1)
            end

            refreshPlaySub()
            state.ProfileChanged:Connect(refreshPlaySub)

            state.AttrChanged:Connect(
                function(a168)
                    --[[
                      line: 420
                      upvalues:
                        refreshPlaySub (copy, index: 1)
                    ]]
                    if a168 == "Duel" then
                        refreshPlaySub()
                    end
                end
            )
        end

        local button = ui.Button
        local v170 = {
            Name = "Loadout",
            Text = "LOADOUT",
            TextSize = 26,
            Style = "Dark",
            Gap = 6,
            Size = UDim2.fromOffset(200, 66),
            Icon = ui.Image((ui.Assets.Icons.LoadoutSword or ui.Assets.Icons.Sword), {Name = "Icon", Size = UDim2.fromOffset(40, 40), ScaleType = Enum.ScaleType.Fit}),
            Parent = ui2,
            OnClick = (function()
                --[[
                  name: OnClick
                  line: 436
                  upvalues:
                    a7 (copy, index: 1)
                ]]
                a7.MenuManager.Toggle("Loadout")
            end)
        }
        local v171 = button(v170)
        ui.PadCap(Enum.KeyCode.DPadLeft, {Height = 24, ZIndex = 4, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = v171.Face})

        do
            local label = v171.Label
            label.RichText = true
            label.LineHeight = 0.92
            label.AutoLocalize = false
            local loc = a7.Loc

            local function refreshLoadoutLabel()
                --[[
                  name: refreshLoadoutLabel
                  line: 448
                  upvalues:
                    state (copy, index: 1)
                    loc (copy, index: 2)
                    label (copy, index: 3)
                ]]
                if not state.HasLoadoutSlots() or not (1 < state.LoadoutSlotCount()) then
                    label.Text = loc.T("LOADOUT")
                    return
                end

                local text = loc.T(string.upper(state.LoadoutName(state.ActiveLoadout())))
                local text2 = string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")
                label.Text = string.format("%s\n<font size=\"14\" color=\"#BAC0CE\">%s</font>", loc.T("LOADOUT"), text2)
            end

            refreshLoadoutLabel()
            state.ProfileChanged:Connect(refreshLoadoutLabel)
            loc.Changed:Connect(refreshLoadoutLabel)
        end

        local guiService2 = game:GetService("GuiService")
        local trTopbarSettings = Instance.new("ScreenGui")
        trTopbarSettings.Name = "TR_TopbarSettings"
        trTopbarSettings.ResetOnSpawn = false
        trTopbarSettings.IgnoreGuiInset = true
        trTopbarSettings.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        trTopbarSettings.DisplayOrder = 8
        trTopbarSettings.Parent = a7.PlayerGui

        local settings = Instance.new("TextButton")
        settings.Name = "Settings"
        settings.Text = ""
        settings.AutoButtonColor = false
        settings.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
        settings.BackgroundTransparency = 0.08
        settings.Size = UDim2.fromOffset(44, 44)
        settings.Parent = trTopbarSettings
        ui.Corner(theme.Radius.Pill).Parent = settings
        local ui4 = ui.new("Frame", {Name = "State", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = settings})

        do
            local ui5 = ui.new("TextLabel", {Name = "Icon", Text = "gear", AutoLocalize = false, TextSize = 24, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(24, 24), FontFace = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Regular), TextColor3 = Color3.fromRGB(247, 247, 248), Parent = settings})

            task.delay(
                3,
                function()
                    --[[
                      line: 512
                      upvalues:
                        ui5 (copy, index: 1)
                        ui (copy, index: 2)
                        settings (copy, index: 3)
                    ]]
                    local x = ui5.TextBounds.X

                    if x < 1 or 32 < x then
                        ui5.Visible = false
                        ui.Icon("gear", 24, Color3.fromRGB(247, 247, 248), {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), HoleColor = Color3.fromRGB(18, 18, 21), Parent = settings})
                    end
                end
            )
        end

        ui.KeyCap("M", {Height = 17, TextSize = 11, Transparency = 0.05, ZIndex = 3, Gamepad = Enum.KeyCode.ButtonSelect, Color = Color3.fromRGB(18, 18, 21), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 5, 1, 1), Parent = settings})
        local news = Instance.new("TextButton")
        news.Name = "News"
        news.Text = ""
        news.AutoButtonColor = false
        news.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
        news.BackgroundTransparency = 0.08
        news.Size = UDim2.fromOffset(44, 44)
        news.Parent = trTopbarSettings
        ui.Corner(theme.Radius.Pill).Parent = news
        local ui6 = ui.new("Frame", {Name = "State", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = news})
        ui.Glyph("megaphone", 24, Color3.fromRGB(247, 247, 248), {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = news})
        local v185 = false
        local v186 = false
        local customHost = Instance.new("TextButton")
        customHost.Name = "CustomHost"
        customHost.Text = ""
        customHost.AutoButtonColor = false
        customHost.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
        customHost.BackgroundTransparency = 0.08
        customHost.Size = UDim2.fromOffset(44, 44)
        customHost.Visible = false
        customHost.Parent = trTopbarSettings
        ui.Corner(theme.Radius.Pill).Parent = customHost
        local ui7 = ui.new("Frame", {Name = "State", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = customHost})
        ui.Glyph("crown", 24, Color3.fromRGB(247, 247, 248), {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = customHost})
        ui.ActionCap("CustomMenu", {Height = 17, TextSize = 11, Transparency = 0.05, ZIndex = 3, Gamepad = Enum.KeyCode.DPadDown, Color = Color3.fromRGB(18, 18, 21), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 5, 1, 1), Parent = customHost})
        local hostActivated = Signal.new()
        local v190 = false
        local v191 = false
        local v192 = false
        local v193 = false
        local v194 = {}
        local userInputService2 = game:GetService("UserInputService")

        local function paint()
            --[[
              name: paint
              line: 587
              upvalues:
                userInputService2 (copy, index: 1)
                v190 (ref,  index: 2)
                v191 (ref,  index: 3)
                v192 (ref,  index: 4)
                v193 (ref,  index: 5)
                v185 (ref,  index: 6)
                v186 (ref,  index: 7)
                a7 (copy, index: 8)
                ui4 (copy, index: 9)
                ui7 (copy, index: 10)
                ui6 (copy, index: 11)
            ]]
            if userInputService2.MouseBehavior ~= Enum.MouseBehavior.Default then
                v190 = false
                v191 = false
                v192 = false
                v193 = false
                v185 = false
                v186 = false
            end

            local isOpen = a7.MenuManager.IsOpen("Settings")
            ui4.BackgroundTransparency = v191 and 0.8 or v190 and 0.9 or isOpen and 0.9 or 1
            local isOpen2 = a7.MenuManager.IsOpen("CustomHost")
            ui7.BackgroundTransparency = v193 and 0.8 or v192 and 0.9 or isOpen2 and 0.9 or 1
            ui6.BackgroundTransparency = v186 and 0.8 or v185 and 0.9 or 1
        end

        userInputService2:GetPropertyChangedSignal("MouseBehavior"):Connect(paint)

        local function place()
            --[[
              name: place
              line: 601
              upvalues:
                guiService2 (copy, index: 1)
                settings (copy, index: 2)
                news (copy, index: 3)
                customHost (copy, index: 4)
                ui (copy, index: 5)
            ]]
            local v200
            local topbarInset = guiService2.TopbarInset
            local height = topbarInset.Height
            local clampedValue = math.clamp(height - 14, 28, 44)
            settings.Size = UDim2.fromOffset(clampedValue, clampedValue)
            settings.Position = UDim2.fromOffset(topbarInset.Min.X + 8, (math.max(0, (height - 2) - clampedValue)))
            local v204 = (topbarInset.Min.X + 8) + clampedValue + 12
            news.Size = UDim2.fromOffset(clampedValue, clampedValue)
            news.Position = UDim2.fromOffset(v204, (math.max(0, (height - 2) - clampedValue)))

            if news.Visible then
                v204 += clampedValue + 12
            end

            customHost.Size = UDim2.fromOffset(clampedValue, clampedValue)
            customHost.Position = UDim2.fromOffset(v204, (math.max(0, (height - 2) - clampedValue)))
            local v205 = clampedValue + 8

            if news.Visible then
                v200 = clampedValue + 12
            else
                v200 = 0
            end

            local v206 = v205 + v200
            local v207 = not customHost.Visible and 0 or clampedValue + 12
            local topbarReserved = v206 + v207

            if ui.TopbarReserved ~= topbarReserved then
                ui.TopbarReserved = topbarReserved
                ui.TopInsetChanged:Fire()
            end
        end

        place()
        guiService2:GetPropertyChangedSignal("TopbarInset"):Connect(place)
        local instance = ui.new("TextLabel", {Name = "Text", TextSize = 14, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.SemiBold, TextColor3 = Color3.fromRGB(247, 247, 248)})
        local v210 = ui.new
        local v211 = ui.Corner(theme.Radius.Pill)
        local v212 = ui.new

        do
            local v213 = {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}
            v210 = v210("Frame", {Name = "Tooltip", AnchorPoint = Vector2.new(0.5, 0), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 30), BackgroundColor3 = Color3.fromRGB(18, 18, 21), BackgroundTransparency = 0.08, Visible = false, ZIndex = 10, v211, v212("UIPadding", v213), instance, Parent = trTopbarSettings})
        end

        instance.ZIndex = 11

        do
            local v214 = {}
            local v215 = nil
            local v216 = false
            v212 = 0

            do
                local function hideTip(a218)
                    --[[
                      name: hideTip
                      line: 657
                      upvalues:
                        v215 (ref,  index: 1)
                        v212 (ref,  index: 2)
                        v216 (ref,  index: 3)
                        v210 (copy, index: 4)
                    ]]
                    if a218 and v215 ~= a218 then
                        return
                    end

                    v212 += 1
                    v215 = nil
                    v216 = false
                    v210.Visible = false
                end
            end

            do
                local function showTip(key, a221: number, a222)
                    --[[
                      name: showTip
                      line: 665
                      upvalues:
                        v212 (ref,  index: 1)
                        v215 (ref,  index: 2)
                        v216 (ref,  index: 3)
                        trTopbarSettings (copy, index: 4)
                        instance (copy, index: 5)
                        v214 (copy, index: 6)
                        v210 (copy, index: 7)
                        tweenService (copy, index: 8)
                    ]]
                    v212 += 1
                    local v223 = v212
                    local v224 = a222 == true
                    v215 = key
                    v216 = v224

                    task.delay(
                        a221,
                        function()
                            --[[
                              line: 669
                              upvalues:
                                v223 (copy, index: 1)
                                v212 (ref,  index: 2)
                                key (copy, index: 3)
                                trTopbarSettings (copy, index: 4)
                                instance (copy, index: 5)
                                v214 (copy, index: 6)
                                v210 (copy, index: 7)
                                tweenService (copy, index: 8)
                            ]]
                            if v223 ~= v212 or not key.Visible or not trTopbarSettings.Enabled then
                                return
                            end

                            instance.Text = v214[key]
                            local v225 = key.Position.X.Offset + key.Size.X.Offset / 2
                            local v226 = key.Position.Y.Offset + key.Size.Y.Offset + 8
                            v210.Position = UDim2.fromOffset(v225, v226 - 4)
                            v210.BackgroundTransparency = 1
                            instance.TextTransparency = 1
                            v210.Visible = true
                            local tweenInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                            local propertyTable = {BackgroundTransparency = 0.08, Position = UDim2.fromOffset(v225, v226)}
                            tweenService:Create(v210, tweenInfo, propertyTable):Play()
                            tweenService:Create(instance, tweenInfo, {TextTransparency = 0}):Play()
                        end
                    )
                end
            end

            do
                local function tooltip(textButton: TextButton, value: string)
                    --[[
                      name: tooltip
                      line: 684
                      upvalues:
                        v214 (copy, index: 1)
                        ui (copy, index: 2)
                        userInputService2 (copy, index: 3)
                        v212 (ref,  index: 4)
                        v215 (ref,  index: 5)
                        v216 (ref,  index: 6)
                        trTopbarSettings (copy, index: 7)
                        instance (copy, index: 8)
                        v210 (copy, index: 9)
                        tweenService (copy, index: 10)
                    ]]
                    v214[textButton] = value

                    textButton.MouseEnter:Connect(
                        function()
                            --[[
                              line: 686
                              upvalues:
                                ui (copy, index: 1)
                                userInputService2 (copy, index: 2)
                                textButton (copy, index: 3)
                                v212 (ref,  index: 4)
                                v215 (ref,  index: 5)
                                v216 (ref,  index: 6)
                                trTopbarSettings (copy, index: 7)
                                instance (copy, index: 8)
                                v214 (copy, index: 9)
                                v210 (copy, index: 10)
                                tweenService (copy, index: 11)
                            ]]
                            if ui.Touch or userInputService2.MouseBehavior ~= Enum.MouseBehavior.Default then
                                return
                            end

                            local textButton2 = textButton
                            v212 += 1
                            local v233 = v212
                            v215 = textButton2
                            v216 = false

                            task.delay(
                                0.3,
                                function()
                                    --[[
                                      line: 669
                                      upvalues:
                                        v233 (copy, index: 1)
                                        v212 (ref,  index: 2)
                                        textButton2 (copy, index: 3)
                                        trTopbarSettings (copy, index: 4)
                                        instance (copy, index: 5)
                                        v214 (copy, index: 6)
                                        v210 (copy, index: 7)
                                        tweenService (copy, index: 8)
                                    ]]
                                    if v233 ~= v212 or not textButton2.Visible or not trTopbarSettings.Enabled then
                                        return
                                    end

                                    instance.Text = v214[textButton2]
                                    local v234 = textButton2.Position.X.Offset + textButton2.Size.X.Offset / 2
                                    local v235 = textButton2.Position.Y.Offset + textButton2.Size.Y.Offset + 8
                                    v210.Position = UDim2.fromOffset(v234, v235 - 4)
                                    v210.BackgroundTransparency = 1
                                    instance.TextTransparency = 1
                                    v210.Visible = true
                                    local tweenInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                    local propertyTable = {BackgroundTransparency = 0.08, Position = UDim2.fromOffset(v234, v235)}
                                    tweenService:Create(v210, tweenInfo, propertyTable):Play()
                                    tweenService:Create(instance, tweenInfo, {TextTransparency = 0}):Play()
                                end
                            )
                        end
                    )

                    textButton.MouseLeave:Connect(
                        function()
                            --[[
                              line: 692
                              upvalues:
                                textButton (copy, index: 1)
                                v215 (ref,  index: 2)
                                v212 (ref,  index: 3)
                                v216 (ref,  index: 4)
                                v210 (copy, index: 5)
                            ]]
                            local textButton2 = textButton

                            if textButton2 and v215 ~= textButton2 then
                                return
                            end

                            v212 += 1
                            v215 = nil
                            v216 = false
                            v210.Visible = false
                        end
                    )

                    textButton.MouseButton1Down:Connect(
                        function()
                            --[[
                              line: 695
                              upvalues:
                                v212 (ref,  index: 1)
                                v215 (ref,  index: 2)
                                v216 (ref,  index: 3)
                                v210 (copy, index: 4)
                            ]]
                            v212 += 1
                            v215 = nil
                            v216 = false
                            v210.Visible = false
                        end
                    )

                    textButton.Activated:Connect(
                        function()
                            --[[
                              line: 698
                              upvalues:
                                v212 (ref,  index: 1)
                                v215 (ref,  index: 2)
                                v216 (ref,  index: 3)
                                v210 (copy, index: 4)
                            ]]
                            v212 += 1
                            v215 = nil
                            v216 = false
                            v210.Visible = false
                        end
                    )

                    textButton:GetPropertyChangedSignal("Visible"):Connect(
                        function()
                            --[[
                              line: 701
                              upvalues:
                                textButton (copy, index: 1)
                                v215 (ref,  index: 2)
                                v212 (ref,  index: 3)
                                v216 (ref,  index: 4)
                                v210 (copy, index: 5)
                            ]]
                            if not textButton.Visible then
                                local textButton2 = textButton

                                if textButton2 and v215 ~= textButton2 then
                                    return
                                end

                                v212 += 1
                                v215 = nil
                                v216 = false
                                v210.Visible = false
                            end
                        end
                    )
                end

                tooltip(settings, "Settings")
                tooltip(news, "What's New")
                tooltip(customHost, "Host Menu")
            end

            guiService2:GetPropertyChangedSignal("SelectedObject"):Connect(
                function()
                    --[[
                      line: 710
                      upvalues:
                        guiService2 (copy, index: 1)
                        v214 (copy, index: 2)
                        v212 (ref,  index: 3)
                        v215 (ref,  index: 4)
                        v216 (ref,  index: 5)
                        trTopbarSettings (copy, index: 6)
                        instance (copy, index: 7)
                        v210 (copy, index: 8)
                        tweenService (copy, index: 9)
                    ]]
                    local selectedObject = guiService2.SelectedObject

                    if selectedObject and v214[selectedObject] then
                        v212 += 1
                        local v241 = v212
                        v215 = selectedObject
                        v216 = true

                        task.delay(
                            0.1,
                            function()
                                --[[
                                  line: 669
                                  upvalues:
                                    v241 (copy, index: 1)
                                    v212 (ref,  index: 2)
                                    selectedObject (copy, index: 3)
                                    trTopbarSettings (copy, index: 4)
                                    instance (copy, index: 5)
                                    v214 (copy, index: 6)
                                    v210 (copy, index: 7)
                                    tweenService (copy, index: 8)
                                ]]
                                if v241 ~= v212 or not selectedObject.Visible or not trTopbarSettings.Enabled then
                                    return
                                end

                                instance.Text = v214[selectedObject]
                                local v242 = selectedObject.Position.X.Offset + selectedObject.Size.X.Offset / 2
                                local v243 = selectedObject.Position.Y.Offset + selectedObject.Size.Y.Offset + 8
                                v210.Position = UDim2.fromOffset(v242, v243 - 4)
                                v210.BackgroundTransparency = 1
                                instance.TextTransparency = 1
                                v210.Visible = true
                                local tweenInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                local propertyTable = {BackgroundTransparency = 0.08, Position = UDim2.fromOffset(v242, v243)}
                                tweenService:Create(v210, tweenInfo, propertyTable):Play()
                                tweenService:Create(instance, tweenInfo, {TextTransparency = 0}):Play()
                            end
                        )

                        return
                    end

                    if v216 then
                        v212 += 1
                        v215 = nil
                        v216 = false
                        v210.Visible = false
                    end
                end
            )

            userInputService2:GetPropertyChangedSignal("MouseBehavior"):Connect(
                function()
                    --[[
                      line: 718
                      upvalues:
                        userInputService2 (copy, index: 1)
                        v212 (ref,  index: 2)
                        v215 (ref,  index: 3)
                        v216 (ref,  index: 4)
                        v210 (copy, index: 5)
                    ]]
                    if userInputService2.MouseBehavior ~= Enum.MouseBehavior.Default then
                        v212 += 1
                        v215 = nil
                        v216 = false
                        v210.Visible = false
                    end
                end
            )

            a7.MenuManager.Changed:Connect(
                function()
                    --[[
                      line: 723
                      upvalues:
                        v212 (ref,  index: 1)
                        v215 (ref,  index: 2)
                        v216 (ref,  index: 3)
                        v210 (copy, index: 4)
                    ]]
                    v212 += 1
                    v215 = nil
                    v216 = false
                    v210.Visible = false
                end
            )
        end

        settings.MouseEnter:Connect(
            function()
                --[[
                  line: 727
                  upvalues:
                    v190 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v190 = true
                paint()
            end
        )

        settings.MouseLeave:Connect(
            function()
                --[[
                  line: 731
                  upvalues:
                    v190 (ref,  index: 1)
                    v191 (ref,  index: 2)
                    paint (copy, index: 3)
                ]]
                v190 = false
                v191 = false
                paint()
            end
        )

        settings.MouseButton1Down:Connect(
            function()
                --[[
                  line: 735
                  upvalues:
                    v191 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v191 = true
                paint()
            end
        )

        settings.MouseButton1Up:Connect(
            function()
                --[[
                  line: 739
                  upvalues:
                    v191 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v191 = false
                paint()
            end
        )

        settings.Activated:Connect(
            function()
                --[[
                  line: 743
                  upvalues:
                    a7 (copy, index: 1)
                ]]
                a7.Sounds.Play("Click")
                a7.MenuManager.Toggle("Settings")
            end
        )

        news.MouseEnter:Connect(
            function()
                --[[
                  line: 747
                  upvalues:
                    v185 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v185 = true
                paint()
            end
        )

        news.MouseLeave:Connect(
            function()
                --[[
                  line: 751
                  upvalues:
                    v185 (ref,  index: 1)
                    v186 (ref,  index: 2)
                    paint (copy, index: 3)
                ]]
                v185 = false
                v186 = false
                paint()
            end
        )

        news.MouseButton1Down:Connect(
            function()
                --[[
                  line: 755
                  upvalues:
                    v186 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v186 = true
                paint()
            end
        )

        news.MouseButton1Up:Connect(
            function()
                --[[
                  line: 759
                  upvalues:
                    v186 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v186 = false
                paint()
            end
        )

        news.Activated:Connect(
            function()
                --[[
                  line: 763
                  upvalues:
                    a7 (copy, index: 1)
                ]]
                a7.Sounds.Play("Click")
                a7.MenuManager.Open("News")
            end
        )

        customHost.MouseEnter:Connect(
            function()
                --[[
                  line: 767
                  upvalues:
                    v192 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v192 = true
                paint()
            end
        )

        customHost.MouseLeave:Connect(
            function()
                --[[
                  line: 771
                  upvalues:
                    v192 (ref,  index: 1)
                    v193 (ref,  index: 2)
                    paint (copy, index: 3)
                ]]
                v192 = false
                v193 = false
                paint()
            end
        )

        customHost.MouseButton1Down:Connect(
            function()
                --[[
                  line: 775
                  upvalues:
                    v193 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v193 = true
                paint()
            end
        )

        customHost.MouseButton1Up:Connect(
            function()
                --[[
                  line: 779
                  upvalues:
                    v193 (ref,  index: 1)
                    paint (copy, index: 2)
                ]]
                v193 = false
                paint()
            end
        )

        customHost.Activated:Connect(
            function()
                --[[
                  line: 783
                  upvalues:
                    a7 (copy, index: 1)
                    hostActivated (copy, index: 2)
                ]]
                a7.Sounds.Play("Click")
                hostActivated:Fire()
            end
        )

        a7.MenuManager.Changed:Connect(paint)
        local topbarSettings = {
            Button = settings,
            HostButton = customHost,
            HostActivated = hostActivated,
            SetHostVisible = (function(hostVisible: boolean)
                --[[
                  name: SetHostVisible
                  line: 793
                  upvalues:
                    customHost (copy, index: 1)
                    place (copy, index: 2)
                    ui (copy, index: 3)
                ]]
                if customHost.Visible ~= hostVisible then
                    customHost.Visible = hostVisible
                    place()

                    if hostVisible then
                        ui.Pop(customHost, 0.6)
                    end
                end
            end),
            NewsButton = news,
            SetNewsVisible = (function(newsVisible: boolean)
                --[[
                  name: SetNewsVisible
                  line: 804
                  upvalues:
                    news (copy, index: 1)
                    place (copy, index: 2)
                ]]
                if news.Visible ~= newsVisible then
                    news.Visible = newsVisible
                    place()
                end
            end),
            Last = (function()
                --[[
                  name: Last
                  line: 811
                  upvalues:
                    customHost (copy, index: 1)
                    news (copy, index: 2)
                    settings (copy, index: 3)
                ]]
                if customHost.Visible then
                    return customHost
                end

                if news.Visible then
                    return news
                end

                return settings
            end),
            SetHidden = (function(key, a250)
                --[[
                  name: SetHidden
                  line: 815
                  upvalues:
                    v194 (copy, index: 1)
                    trTopbarSettings (copy, index: 2)
                ]]
                v194[key] = a250 and true or nil
                local enabled = next(v194) == nil
                trTopbarSettings.Enabled = enabled
            end)
        }
        a7.TopbarSettings = topbarSettings
        local parent10 = ui.Panel({Name = "TrainingBanner", BackgroundTransparency = 0.15, Visible = false, AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(440, 64), Trim = colors.Accent, Parent = ui2})
        local v253 = ui.Image(ui.Assets.Icons.Sword, {Name = "Icon", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 18, 0.5, 2), Size = UDim2.fromOffset(34, 34), ImageColor3 = colors.Accent, Parent = parent10})
        local parent11 = ui.new("TextLabel", {Name = "Title", Text = "TRAINING", TextSize = 28, Position = UDim2.fromOffset(66, 8), Size = UDim2.new(1, -82, 0, 30), FontFace = fonts.Display, TextColor3 = colors.Accent, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent10})
        ui.TextStroke(colors.Void, 2, 0.2).Parent = parent11
        local ui8 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 15, Position = UDim2.fromOffset(66, 38), Size = UDim2.new(1, -82, 0, 18), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent10})
        local parent12 = ui.Panel({Name = "Matchmaking", BackgroundTransparency = 0.06, StrokeTransparency = 0.3, StrokeThickness = 2, Visible = false, Size = UDim2.fromOffset(300, 96), Radius = UDim.new(0, 16), StrokeColor = colors.Accent, Parent = ui2})
        local uiGradient = parent12:FindFirstChildOfClass("UIGradient")
        local uiStroke = parent12:FindFirstChildOfClass("UIStroke")
        local ui9 = ui.new("TextLabel", {Name = "Title", Text = "FINDING MATCH", TextSize = 24, Position = UDim2.fromOffset(18, 12), Size = UDim2.new(1, -120, 0, 28), FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent12})
        local ui10 = ui.new("TextLabel", {Name = "Timer", Text = "0:00", TextSize = 30, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 9), Size = UDim2.fromOffset(96, 34), FontFace = fonts.Display, TextColor3 = colors.Accent, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent12})
        local ui11 = ui.new("TextLabel", {Name = "Found", Text = "MATCH FOUND", TextSize = 36, Visible = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, -24, 0, 40), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent12})
        local parent13 = ui.new("Frame", {Name = "Seats", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 18, 1, -20), Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent12})
        local backgroundColor3 = Color3.fromRGB(58, 63, 78)
        local v264 = {}

        for layoutOrder = 1, 6 do
            v264[layoutOrder] = ui.new("Frame", {Name = "Seat" .. layoutOrder, Size = UDim2.fromOffset(16, 16), BackgroundColor3 = backgroundColor3, LayoutOrder = layoutOrder, (ui.Corner(theme.Radius.Pill)), Parent = parent13})
        end

        local v266 = ui.Pill("1V1", colors.Accent, {Name = "Mode", Height = 22, TextSize = 15, LayoutOrder = 7, PadX = 9, Parent = parent13})
        v266.Visible = false
        local Skins = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Skins"))
        local color = Skins.Rarity("exclusive").color
        local parent14 = ui.new(
            "Frame",
            {
                Name = "GunReward",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0),
                Size = UDim2.fromOffset(0, 26),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundColor3 = color:Lerp(colors.Void, 0.3),
                Visible = false,
                ZIndex = 8,
                ui.Corner(theme.Radius.Pill),
                ui.Stroke(color:Lerp(Color3.new(1, 1, 1), 0.35), 1.5, 0.15),
                ui.Padding(0, 11, 0, 9),
                (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)),
                Parent = parent12
            }
        )
        ui.Image(ui.Assets.Fx.Sparkle, {Name = "Star", LayoutOrder = 1, ZIndex = 8, Size = UDim2.fromOffset(15, 15), ImageColor3 = Color3.fromRGB(255, 226, 140), Parent = parent14})
        local ui12 = ui.new("TextLabel", {Name = "Text", AutoLocalize = false, RichText = true, Text = "", TextSize = 13, LayoutOrder = 2, ZIndex = 8, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent14})
        local ui13 = ui.new("TextLabel", {Name = "Count", Text = "1/6 PLAYERS", TextSize = 18, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -18, 1, -16), Size = UDim2.fromOffset(140, 24), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent12})
        local parent15 = ui.new("Frame", {Name = "Scan", ClipsDescendants = true, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -5), Size = UDim2.new(1, -32, 0, 3), Parent = parent12})
        local instance2 = ui.new("Frame", {Name = "Bar", BackgroundColor3 = colors.Accent, Size = UDim2.fromScale(0.3, 1), Position = UDim2.fromScale(-0.3, 0), (ui.Corner(theme.Radius.Pill)), Parent = parent15})
        local v274 = ui.Button({Name = "Cancel", Text = "CANCEL", TextSize = 22, Style = "Dark", Visible = false, Sound = false, Size = UDim2.fromOffset(300, 54), Icon = ui.Icon("cross", 18, colors.TextDim), Parent = ui2})
        local parent16 = ui.new("Frame", {Name = "Pad", ZIndex = 4, Size = UDim2.fromScale(1, 1), Parent = v274.Face})
        ui.PadActionCap("Play", {Height = 24, ZIndex = 4, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = parent16})
        local v276 = {}
        local v277 = {}
        local vector2 = Vector2.zero
        v212 = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        local function homeRect(a280, a281, a282: number, a283)
            --[[
              name: homeRect
              line: 1025
            ]]
            local v284 = a280.AbsoluteSize / a282
            local v285 = (a281.X.Scale * a283.X) + a281.X.Offset - a280.AnchorPoint.X * v284.X
            local v286 = (a281.Y.Scale * a283.Y) + a281.Y.Offset - a280.AnchorPoint.Y * v284.Y

            return Rect.new(v285, v286, v285 + v284.X, v286 + v284.Y)
        end

        local function computeShift()
            --[[
              name: computeShift
              line: 1032
              upvalues:
                ui (copy, index: 1)
                ui2 (copy, index: 2)
                v276 (copy, index: 3)
                homeRect (copy, index: 4)
                playButton (copy, index: 5)
                parent12 (copy, index: 6)
                v274 (copy, index: 7)
            ]]
            local v288 = ui.ChatRectIn(ui2)

            if not v288 or not ui2.Visible or ui.Compact then
                return Vector2.zero
            end

            local v289
            local v290 = math.max(ui.Scale, 0.01)
            local v291 = ui2.AbsoluteSize / v290
            local v292

            for v293, v294 in v276 do
                if v293.Visible then
                    if not v293.Parent then
                        continue
                    end

                    v292 = homeRect(v293, v294, v290, v291)

                    if v289 then
                        v289 = Rect.new(math.min(v289.Min.X, v292.Min.X), math.min(v289.Min.Y, v292.Min.Y), math.max(v289.Max.X, v292.Max.X), (math.max(v289.Max.Y, v292.Max.Y)))
                    else
                        v289 = v292
                    end
                end
            end

            if not v289 then
                return Vector2.zero
            end

            if not (v288.Max.X + 12 <= v289.Min.X) then
                local x = v288.Min.X

                if not (v289.Max.X + 12 <= x) and not (v288.Max.Y + 12 <= v289.Min.Y) then
                    local y = v288.Min.Y

                    if not (v289.Max.Y + 12 <= y) then
                        local v297
                        local v298 = v291.X - 16
                        v297 = v298

                        for _, v300 in {playButton.Instance, parent12, v274.Instance} do
                            if v300.Visible then
                                v297 = math.min(v297, ((v300.AbsolutePosition.X - ui2.AbsolutePosition.X) / v290) - 12)
                            end
                        end

                        local x2 = v288.Max.X + 12 - v289.Min.X

                        if v289.Max.X + x2 <= v297 then
                            return Vector2.new(x2, 0)
                        end

                        local v302 = if ui.Touch then v291.Y * 0.62 else v291.Y - 16
                        local y2 = v288.Max.Y + 12 - v289.Min.Y

                        if v289.Max.Y + y2 <= v302 then
                            return Vector2.new(0, y2)
                        end

                        return Vector2.new(math.max(0, v297 - v289.Max.X), 0)
                    end
                end
            end

            return Vector2.zero
        end

        local function applyShift(a305)
            --[[
              name: applyShift
              line: 1075
              upvalues:
                v276 (copy, index: 1)
                vector2 (ref,  index: 2)
                v277 (copy, index: 3)
                ui2 (copy, index: 4)
                tweenService (copy, index: 5)
                v212 (copy, index: 6)
            ]]
            for instance, v307 in v276 do
                local position = v307 + UDim2.fromOffset(vector2.X, vector2.Y)

                if const v309 = v277[instance] then
                    v309:Cancel()
                    v277[instance] = nil
                end

                if not a305 or not instance.Visible or not ui2.Visible then
                    instance.Position = position
                else
                    local tween = tweenService:Create(instance, v212, {Position = position})
                    v277[instance] = tween
                    tween:Play()
                end
            end
        end

        do
            local function redodge(a312)
                --[[
                  name: redodge
                  line: 1093
                  upvalues:
                    computeShift (copy, index: 1)
                    vector2 (ref,  index: 2)
                    applyShift (copy, index: 3)
                ]]
                local vector22 = computeShift()

                if 1 < (vector22 - vector2).Magnitude then
                    vector2 = vector22
                    applyShift(a312)
                end
            end
        end

        local isBusy = false

        local function queueRedodge()
            --[[
              name: queueRedodge
              line: 1102
              upvalues:
                isBusy (ref,  index: 1)
                computeShift (copy, index: 2)
                vector2 (ref,  index: 3)
                applyShift (copy, index: 4)
            ]]
            if isBusy then
                return
            end

            isBusy = true

            task.defer(
                function()
                    --[[
                      line: 1107
                      upvalues:
                        isBusy (ref,  index: 1)
                        computeShift (copy, index: 2)
                        vector2 (ref,  index: 3)
                        applyShift (copy, index: 4)
                    ]]
                    isBusy = false
                    local vector22 = computeShift()

                    if 1 < (vector22 - vector2).Magnitude then
                        vector2 = vector22
                        applyShift(true)
                    end
                end
            )
        end

        local function place2(key, value)
            --[[
              name: place
              line: 1114
              upvalues:
                v276 (copy, index: 1)
                v277 (copy, index: 2)
                vector2 (ref,  index: 3)
                isBusy (ref,  index: 4)
                computeShift (copy, index: 5)
                applyShift (copy, index: 6)
            ]]
            v276[key] = value

            if const v320 = v277[key] then
                v320:Cancel()
                v277[key] = nil
            end

            key.Position = value + UDim2.fromOffset(vector2.X, vector2.Y)

            if isBusy then
                return
            end

            isBusy = true

            task.defer(
                function()
                    --[[
                      line: 1107
                      upvalues:
                        isBusy (ref,  index: 1)
                        computeShift (copy, index: 2)
                        vector2 (ref,  index: 3)
                        applyShift (copy, index: 4)
                    ]]
                    isBusy = false
                    local vector22 = computeShift()

                    if 1 < (vector22 - vector2).Magnitude then
                        vector2 = vector22
                        applyShift(true)
                    end
                end
            )
        end

        local v322 = nil
        local rowChanged = Signal.new()

        local function phoneRow()
            --[[
              name: phoneRow
              line: 1138
              upvalues:
                ui (copy, index: 1)
                ui2 (copy, index: 2)
                topbarSettings (copy, index: 3)
                guiService (copy, index: 4)
            ]]
            local v325, v326, v327
            local v328 = math.max(ui.Scale, 0.01)
            local v329 = ui2.AbsoluteSize / v328
            local absolutePosition = ui2.AbsolutePosition
            local v331 = topbarSettings.Last()
            local firstAncestorOfClass = v331:FindFirstAncestorOfClass("ScreenGui")

            if ui.DebugDevice or not firstAncestorOfClass or v331.AbsoluteSize.X < 1 then
                local v333 = ui.TopInset() - 4
                local button = topbarSettings.Button
                local v335 = if v331 ~= button and 0 < v331.AbsoluteSize.X and 0 < button.AbsoluteSize.X then math.max(0, v331.AbsolutePosition.X + v331.AbsoluteSize.X - (button.AbsolutePosition.X + button.AbsoluteSize.X)) / v328 else 0
                v325 = math.floor((v333 * 6) + v335)
                v326 = math.floor(v333 / 2)
                v327 = v329.X - 16
            else
                v325 = (v331.AbsolutePosition.X + v331.AbsoluteSize.X - absolutePosition.X) / v328 + 10
                v326 = (v331.AbsolutePosition.Y + (v331.AbsoluteSize.Y / 2) - absolutePosition.Y) / v328
                local topbarInset = guiService.TopbarInset
                v327 = if 0 < topbarInset.Width then (firstAncestorOfClass.AbsolutePosition.X + topbarInset.Max.X - absolutePosition.X) / v328 - 8 else v329.X - 16
            end

            local x = math.floor(v325)
            local y = math.floor((math.max(v326, 38)))
            local v339 = math.min(v327, v329.X - 16) - x - 30
            local clampedValue = math.clamp(((v339 - 280) - 96) / 440, 0.62, 1)
            local loadoutW = math.floor(clampedValue * 196)
            local cardW = math.floor(clampedValue * 244)
            local chipW = math.floor((math.clamp(((v339 - 96) - loadoutW) - cardW, 232, 280)))
            local loadoutX = x + chipW + 10
            local restoreX = math.max(x, (math.min(loadoutX, ((((v329.X - 16) - 272) - 44) - 10) - 254)))

            return {h = 72, shopW = 96, restoreW = 254, x = x, y = y, chipW = chipW, loadoutX = loadoutX, loadoutW = loadoutW, cardX = (loadoutX + loadoutW) + 10, cardW = cardW, shopX = (((loadoutX + loadoutW) + 10) + cardW) + 10, restoreX = restoreX, restoreY = (y + 36) + 8}
        end

        a7.LobbyColumn = {
            Place = place2,
            Shift = (function()
                --[[
                  name: Shift
                  line: 1193
                  upvalues:
                    vector2 (ref, index: 1)
                ]]
                return vector2
            end),
            Row = (function()
                --[[
                  name: Row
                  line: 1196
                  upvalues:
                    v322 (ref, index: 1)
                ]]
                return v322
            end),
            RowChanged = rowChanged
        }
        ui.ChatChanged:Connect(queueRedodge)

        ui2:GetPropertyChangedSignal("Visible"):Connect(
            function()
                --[[
                  line: 1202
                  upvalues:
                    computeShift (copy, index: 1)
                    vector2 (ref,  index: 2)
                    v276 (copy, index: 3)
                    v277 (copy, index: 4)
                ]]
                local vector22 = computeShift()

                if 1 < (vector22 - vector2).Magnitude then
                    vector2 = vector22

                    for v347, v348 in v276 do
                        local position = v348 + UDim2.fromOffset(vector2.X, vector2.Y)

                        if const v350 = v277[v347] then
                            v350:Cancel()
                            v277[v347] = nil
                        end

                        v347.Position = position
                    end
                end
            end
        )

        local mode = "idle"

        v10 = function()
            --[[
              line: 1211
              upvalues:
                ui (copy, index: 1)
            ]]
            if ui.Compact then
                return 272
            end

            return 300
        end

        local function layout()
            --[[
              name: layout
              line: 1214
              upvalues:
                ui (copy, index: 1)
                phoneRow (copy, index: 2)
                v322 (ref,  index: 3)
                v19 (copy, index: 4)
                v105 (ref,  index: 5)
                layoutChip (copy, index: 6)
                v276 (copy, index: 7)
                v277 (copy, index: 8)
                vector2 (ref,  index: 9)
                isBusy (ref,  index: 10)
                computeShift (copy, index: 11)
                applyShift (copy, index: 12)
                v171 (copy, index: 13)
                playButton (copy, index: 14)
                parent10 (copy, index: 15)
                parent12 (copy, index: 16)
                v10 (ref,  index: 17)
                v274 (copy, index: 18)
                ui9 (copy, index: 19)
                ui10 (copy, index: 20)
                ui11 (copy, index: 21)
                ui13 (copy, index: 22)
                parent13 (copy, index: 23)
                v264 (copy, index: 24)
                mode (ref,  index: 25)
            ]]
            local v353 = ui.TopInset()

            if ui.Compact then
                local v354 = phoneRow()
                v322 = v354
                v19.AnchorPoint = Vector2.new(0, 0.5)
                v19.Size = UDim2.fromOffset(v354.chipW, v354.h)
                v105 = true
                layoutChip(true)
                local v355 = v19
                local udim2 = UDim2.fromOffset(v354.x, v354.y)
                v276[v355] = udim2

                if const v357 = v277[v355] then
                    v357:Cancel()
                    v277[v355] = nil
                end

                v355.Position = udim2 + UDim2.fromOffset(vector2.X, vector2.Y)

                if not isBusy then
                    isBusy = true

                    task.defer(
                        function()
                            --[[
                              line: 1107
                              upvalues:
                                isBusy (ref,  index: 1)
                                computeShift (copy, index: 2)
                                vector2 (ref,  index: 3)
                                applyShift (copy, index: 4)
                            ]]
                            isBusy = false
                            local vector22 = computeShift()

                            if 1 < (vector22 - vector2).Magnitude then
                                vector2 = vector22
                                applyShift(true)
                            end
                        end
                    )
                end

                v171.Instance.AnchorPoint = Vector2.new(0, 0.5)
                v171.Instance.Size = UDim2.fromOffset(v354.loadoutW, v354.h)
                local instance = v171.Instance
                local udim22 = UDim2.fromOffset(v354.loadoutX, v354.y)
                v276[instance] = udim22

                if const v361 = v277[instance] then
                    v361:Cancel()
                    v277[instance] = nil
                end

                instance.Position = udim22 + UDim2.fromOffset(vector2.X, vector2.Y)

                if not isBusy then
                    isBusy = true

                    task.defer(
                        function()
                            --[[
                              line: 1107
                              upvalues:
                                isBusy (ref,  index: 1)
                                computeShift (copy, index: 2)
                                vector2 (ref,  index: 3)
                                applyShift (copy, index: 4)
                            ]]
                            isBusy = false
                            local vector22 = computeShift()

                            if 1 < (vector22 - vector2).Magnitude then
                                vector2 = vector22
                                applyShift(true)
                            end
                        end
                    )
                end

                local v363 = math.max(v353, (v354.y + (v354.h / 2)) + 8)
                playButton.Instance.AnchorPoint = Vector2.new(1, 0)
                playButton.Instance.Position = UDim2.new(1, -16, 0, v363)
                playButton.Instance.Size = UDim2.fromOffset(240, 84)
                parent10.Position = UDim2.new(0.5, 0, 0, v353)
                parent12.AnchorPoint = Vector2.new(1, 0)
                parent12.Position = UDim2.new(1, -16, 0, v363)
                parent12.Size = UDim2.fromOffset(v10(), 84)
                v274.Instance.AnchorPoint = Vector2.new(1, 0)
                v274.Instance.Position = UDim2.new(1, -16, 0, v363 + 94)
                v274.Instance.Size = UDim2.fromOffset(272, 52)
                ui9.TextSize = 20
                ui10.TextSize = 26
                ui11.TextSize = 30
                ui13.TextSize = 17
                ui9.Position = UDim2.fromOffset(16, 11)
                ui9.Size = UDim2.new(1, -96, 0, 28)
                ui10.Position = UDim2.new(1, -16, 0, 7)
                ui10.Size = UDim2.fromOffset(76, 34)
                parent13.Position = UDim2.new(0, 16, 1, -18)
                ui13.Position = UDim2.new(1, -16, 1, -14)

                for _, v365 in v264 do
                    v365.Size = UDim2.fromOffset(14, 14)
                end

                parent13:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 5)

                return
            end

            local v366
            v322 = nil
            v19.AnchorPoint = Vector2.new(0, 1)
            v19.Size = UDim2.fromOffset(340, 78)
            v105 = false
            layoutChip(false)
            local v367 = v19
            local udim2 = UDim2.new(0, 24, 1, -24)
            v276[v367] = udim2

            if const v369 = v277[v367] then
                v369:Cancel()
                v277[v367] = nil
            end

            v367.Position = udim2 + UDim2.fromOffset(vector2.X, vector2.Y)

            if not isBusy then
                isBusy = true

                task.defer(
                    function()
                        --[[
                          line: 1107
                          upvalues:
                            isBusy (ref,  index: 1)
                            computeShift (copy, index: 2)
                            vector2 (ref,  index: 3)
                            applyShift (copy, index: 4)
                        ]]
                        isBusy = false
                        local vector22 = computeShift()

                        if 1 < (vector22 - vector2).Magnitude then
                            vector2 = vector22
                            applyShift(true)
                        end
                    end
                )
            end

            v171.Instance.AnchorPoint = Vector2.new(0, 1)
            v171.Instance.Size = UDim2.fromOffset(340, 66)
            local instance = v171.Instance
            local v372 = UDim2.new(0, 24, 1, -114)
            v276[instance] = v372

            if const v373 = v277[instance] then
                v373:Cancel()
                v277[instance] = nil
            end

            instance.Position = v372 + UDim2.fromOffset(vector2.X, vector2.Y)

            if not isBusy then
                isBusy = true

                task.defer(
                    function()
                        --[[
                          line: 1107
                          upvalues:
                            isBusy (ref,  index: 1)
                            computeShift (copy, index: 2)
                            vector2 (ref,  index: 3)
                            applyShift (copy, index: 4)
                        ]]
                        isBusy = false
                        local vector22 = computeShift()

                        if 1 < (vector22 - vector2).Magnitude then
                            vector2 = vector22
                            applyShift(true)
                        end
                    end
                )
            end

            playButton.Instance.AnchorPoint = Vector2.new(1, 1)
            playButton.Instance.Position = UDim2.new(1, -28, 1, -44)
            playButton.Instance.Size = UDim2.fromOffset(300, 96)
            parent10.Position = UDim2.new(0.5, 0, 0, v353)
            parent12.AnchorPoint = Vector2.new(1, 1)
            v372 = UDim2.new

            if mode ~= "search" then
                v366 = -44
                v366 = v264
            else
                v366 = -104
                v366 = v264
            end

            parent12.Position = v372(1, -28, 1, v366)
            parent12.Size = UDim2.fromOffset(v10(), 96)
            v274.Instance.AnchorPoint = Vector2.new(1, 1)
            v274.Instance.Position = UDim2.new(1, -28, 1, -40)
            v274.Instance.Size = UDim2.fromOffset(300, 54)
            ui9.TextSize = 24
            ui10.TextSize = 30
            ui11.TextSize = 36
            ui13.TextSize = 18
            ui9.Position = UDim2.fromOffset(18, 12)
            ui9.Size = UDim2.new(1, -120, 0, 28)
            ui10.Position = UDim2.new(1, -18, 0, 9)
            ui10.Size = UDim2.fromOffset(96, 34)
            parent13.Position = UDim2.new(0, 18, 1, -20)
            ui13.Position = UDim2.new(1, -18, 1, -16)

            for _, v376 in v366 do
                v376.Size = UDim2.fromOffset(16, 16)
            end

            parent13:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 6)
        end

        do
            local isBusy2 = false

            local function relayout()
                --[[
                  name: relayout
                  line: 1285
                  upvalues:
                    layout (copy, index: 1)
                    rowChanged (copy, index: 2)
                    v322 (ref,  index: 3)
                ]]
                layout()
                rowChanged:Fire(v322)
            end

            local function queueLayout()
                --[[
                  name: queueLayout
                  line: 1289
                  upvalues:
                    isBusy2 (ref,  index: 1)
                    layout (copy, index: 2)
                    rowChanged (copy, index: 3)
                    v322 (ref,  index: 4)
                ]]
                if isBusy2 then
                    return
                end

                isBusy2 = true

                task.defer(
                    function()
                        --[[
                          line: 1294
                          upvalues:
                            isBusy2 (ref,  index: 1)
                            layout (copy, index: 2)
                            rowChanged (copy, index: 3)
                            v322 (ref,  index: 4)
                        ]]
                        isBusy2 = false
                        layout()
                        rowChanged:Fire(v322)
                    end
                )
            end

            layout()
            rowChanged:Fire(v322)
            ui.LayoutChanged:Connect(relayout)
            ui.TopInsetChanged:Connect(relayout)
            ui.ScaleChanged:Connect(queueLayout)
            topbarSettings.Button:GetPropertyChangedSignal("AbsolutePosition"):Connect(queueLayout)
            topbarSettings.Button:GetPropertyChangedSignal("AbsoluteSize"):Connect(queueLayout)
            topbarSettings.HostButton:GetPropertyChangedSignal("Visible"):Connect(queueLayout)
            topbarSettings.NewsButton:GetPropertyChangedSignal("Visible"):Connect(queueLayout)
            topbarSettings.HostButton:GetPropertyChangedSignal("AbsolutePosition"):Connect(queueLayout)
            ui2:GetPropertyChangedSignal("AbsoluteSize"):Connect(queueLayout)
        end

        if a7.ToastAvoid then
            a7.ToastAvoid("TrainingBanner", parent10)
        end

        do
            local v380 = state.Level()

            local function refreshProfile()
                --[[
                  name: refreshProfile
                  line: 1316
                  upvalues:
                    state (copy, index: 1)
                    parent7 (copy, index: 2)
                    v380 (ref,  index: 3)
                    ui (copy, index: 4)
                    parent5 (copy, index: 5)
                    a7 (copy, index: 6)
                    numberValue (copy, index: 7)
                    theme (copy, index: 8)
                ]]
                local v382 = state.Level()
                local v383 = state.Xp()
                local v384 = state.XpToNext()
                parent7.Text = "LV " .. tostring(v382)

                if v380 < v382 then
                    ui.Pop(parent5, 1.5)
                    a7.Sounds.Play("LevelUp")
                end

                v380 = v382
                local tween = ui.Tween
                local slow = theme.Tween.Slow
                local v387 = {Value = if 0 < v384 then math.clamp(v383 / v384, 0, 1) else 0}
                tween(numberValue, slow, v387)
            end

            refreshProfile()
            state.ProfileChanged:Connect(refreshProfile)

            state.AttrChanged:Connect(
                function(a388)
                    --[[
                      line: 1330
                      upvalues:
                        refreshProfile (copy, index: 1)
                    ]]
                    if a388 == "Level" or a388 == "XP" then
                        refreshProfile()
                    end
                end
            )
        end

        local v389 = {}
        local localQueued = false
        local v391 = "3v3"
        local v392 = 0
        local timestamp = 0
        local cancelling = false
        local timestamp2 = 0
        local v396 = false

        do
            local function attrQueued()
                --[[
                  name: attrQueued
                  line: 1349
                  upvalues:
                    state (copy, index: 1)
                ]]
                return state.Get("Queued") == true
            end
        end

        do
            local function wantMode()
                --[[
                  name: wantMode
                  line: 1352
                  upvalues:
                    state (copy, index: 1)
                    cancelling (ref,  index: 2)
                    localQueued (ref,  index: 3)
                ]]
                if state.InMatch() then
                    return "idle"
                end

                if cancelling then
                    return "idle"
                end

                if state.Get("QueueFound") == true then
                    if state.Get("Queued") == true or localQueued then
                        return "found"
                    end
                end

                local v399 = state.Get("Queued") == true

                if not v399 and not localQueued then
                    return "idle"
                end

                return "search"
            end
        end

        do
            local function searchMode()
                --[[
                  name: searchMode
                  line: 1368
                  upvalues:
                    state (copy, index: 1)
                    v391 (ref,  index: 2)
                ]]
                local v401 = state.Get("QueueMode")

                if state.Get("Queued") == true and (v401 == "1v1" or v401 == "3v3" or v401 == "gungame") then
                    return v401
                end

                return v391
            end
        end

        do
            local function seatCount()
                --[[
                  name: seatCount
                  line: 1375
                  upvalues:
                    state (copy, index: 1)
                    v391 (ref,  index: 2)
                ]]
                local v403
                local v404 = state.Get("QueueMode")
                local v405, v406 = false, false

                if state.Get("Queued") == true then
                    if v404 == "1v1" then
                        v406 = true
                    elseif v404 == "3v3" then
                        v406 = true
                    elseif v404 ~= "gungame" then
                        v405 = true
                    else
                        v406 = true
                    end
                else
                    v405 = true
                end

                if v405 then
                    v403 = v391
                end

                if v406 then
                    v403 = v404
                end

                if v403 == "1v1" then
                    return 2
                end

                return 6
            end
        end

        v10 = function()
            --[[
              line: 1379
              upvalues:
                state (copy, index: 1)
                v391 (ref,  index: 2)
                ui (copy, index: 3)
            ]]
            local v407
            local v408 = state.Get("QueueMode")
            local v409, v410 = false, false

            if state.Get("Queued") == true then
                if v408 == "1v1" then
                    v410 = true
                elseif v408 == "3v3" then
                    v410 = true
                elseif v408 ~= "gungame" then
                    v409 = true
                else
                    v410 = true
                end
            else
                v409 = true
            end

            if v409 then
                v407 = v391
            end

            if v410 then
                v407 = v408
            end

            if v407 ~= "gungame" then
                if ui.Compact then
                    return 272
                end

                return 300
            end

            if ui.Compact then
                return 320
            end

            return 360
        end

        local function paintModePill()
            --[[
              name: paintModePill
              line: 1385
              upvalues:
                state (copy, index: 1)
                v391 (ref,  index: 2)
                v266 (copy, index: 3)
                colors (copy, index: 4)
                Skins (copy, index: 5)
                a7 (copy, index: 6)
                parent14 (copy, index: 7)
                ui (copy, index: 8)
                ui12 (copy, index: 9)
                v10 (ref,  index: 10)
                parent12 (copy, index: 11)
            ]]
            local v412
            local v413 = state.Get("QueueMode")
            local v414, v415 = false, false

            if state.Get("Queued") == true then
                if v413 == "1v1" then
                    v415 = true
                elseif v413 == "3v3" then
                    v415 = true
                elseif v413 ~= "gungame" then
                    v414 = true
                else
                    v415 = true
                end
            else
                v414 = true
            end

            if v414 then
                v412 = v391
            end

            if v415 then
                v412 = v413
            end

            v266.Visible = (v412 == "1v1") or (v412 == "gungame")
            v266:FindFirstChild("Text").Text = v412 ~= "gungame" and "1V1" or "GUN GAME"
            v266.BackgroundColor3 = if v412 == "gungame" then Color3.fromRGB(150, 98, 18) else colors.Accent
            local wins = Skins.GUNGAME_REWARD.wins
            local skins = a7.Skins
            local v418 = skins ~= nil and skins.Owns(Skins.GUNGAME_REWARD.skin)
            parent14.Visible = v412 == "gungame" and not v418
            parent14.Position = if ui.Compact then UDim2.new(0.5, 0, 1, 2) else UDim2.fromScale(0.5, 0)

            if parent14.Visible then
                local stringFormat = string.format
                local v420 = skins and skins.GunWins() or 0
                ui12.Text = stringFormat("WIN %d  ·  LIMITED SKIN  <font color=\"#FFE28C\">%d/%d</font>", wins, math.min(v420, wins), wins)
            end

            local v421 = v10()

            if parent12.Size.X.Offset ~= v421 then
                parent12.Size = UDim2.fromOffset(v421, parent12.Size.Y.Offset)
            end
        end

        do
            local function queuedAt()
                --[[
                  name: queuedAt
                  line: 1405
                  upvalues:
                    state (copy, index: 1)
                    v392 (ref,  index: 2)
                ]]
                local v423 = state.Get("QueuedAt")
                local v424 = state.Get("Queued") == true

                if v424 and type(v423) == "number" and 0 < v423 then
                    return v423
                end

                return v392
            end
        end

        local function seatsFilled(a426: number, a427: number)
            --[[
              name: seatsFilled
              line: 1417
              upvalues:
                state (copy, index: 1)
                v391 (ref,  index: 2)
            ]]
            local v428
            local maxValue
            local v430 = state.Get("QueueFilled")
            local v431 = state.Get("QueueMode")
            local v432, v433 = false, false

            if state.Get("Queued") == true then
                if v431 == "1v1" then
                    v433 = true
                elseif v431 == "3v3" then
                    v433 = true
                elseif v431 ~= "gungame" then
                    v432 = true
                else
                    v433 = true
                end
            else
                v432 = true
            end

            if v432 then
                v428 = v391
            end

            if v433 then
                v428 = v431
            end

            if v428 ~= "1v1" then
                maxValue = 6
            else
                maxValue = 2
            end

            if state.Get("Queued") == true and type(v430) == "number" and 1 <= v430 then
                return (math.clamp(math.floor(v430), 1, maxValue))
            end

            local random = Random.new(a427)
            local total = 0
            local v436 = 1

            while v436 < maxValue - 1 do
                total += random:NextNumber(0.35, 0.95) * (((v436 - 1) * 0.45) + 1)

                if a426 < total then
                    break
                end

                v436 += 1
            end

            return v436
        end

        local seats = 0

        local function paintSeats(a439, a440: boolean)
            --[[
              name: paintSeats
              line: 1436
              upvalues:
                state (copy, index: 1)
                v391 (ref,  index: 2)
                paintModePill (copy, index: 3)
                v264 (copy, index: 4)
                mode (ref,  index: 5)
                colors (copy, index: 6)
                backgroundColor3 (copy, index: 7)
                seats (ref,  index: 8)
                ui (copy, index: 9)
                theme (copy, index: 10)
                a7 (copy, index: 11)
                ui13 (copy, index: 12)
            ]]
            local v441
            local v442 = state.Get("QueueMode")
            local v443, v444 = false, false

            if state.Get("Queued") == true then
                if v442 == "1v1" then
                    v444 = true
                elseif v442 == "3v3" then
                    v444 = true
                elseif v442 ~= "gungame" then
                    v443 = true
                else
                    v444 = true
                end
            else
                v443 = true
            end

            if v443 then
                v441 = v391
            end

            if v444 then
                v441 = v442
            end

            local v445 = v441 ~= "1v1" and 6 or 2
            paintModePill()

            for v446, v447 in v264 do
                local v448
                v447.Visible = v446 <= v445
                local v449 = v446 <= a439

                if mode == "found" then
                    v448 = colors.Text
                else
                    v448 = if v449 then colors.Accent else backgroundColor3
                end

                if not a440 or not v449 or not (seats < v446) then
                    v447.BackgroundColor3 = v448
                else
                    v447.BackgroundColor3 = colors.Text
                    ui.Tween(v447, theme.Tween.Smooth, {BackgroundColor3 = v448})
                    ui.Pop(v447, 1.8)
                end
            end

            if a440 and seats < a439 and mode == "search" then
                a7.Sounds.Play("Tick", {pitch = (a439 * 0.06) + 0.9})
            end

            seats = a439
            ui13.Text = if ui.Compact then string.format("%d/%d", a439, v445) else string.format("%d/%d PLAYERS", a439, v445)
        end

        local tween = nil

        local function setScan(scan: boolean)
            --[[
              name: setScan
              line: 1459
              upvalues:
                tween (ref,  index: 1)
                instance2 (copy, index: 2)
                parent15 (copy, index: 3)
            ]]
            if scan and not tween then
                instance2.Position = UDim2.fromScale(-0.3, 0)
                local tween2 = game:GetService("TweenService"):Create(instance2, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 0.15), {Position = UDim2.fromScale(1, 0)})
                tween2:Play()
                tween = tween2
            elseif not scan and tween then
                tween:Cancel()
                tween = nil
            end

            parent15.Visible = scan
        end

        local function paintCard()
            --[[
              name: paintCard
              line: 1476
              upvalues:
                mode (ref,  index: 1)
                uiGradient (copy, index: 2)
                colors (copy, index: 3)
                uiStroke (copy, index: 4)
                ui9 (copy, index: 5)
                ui10 (copy, index: 6)
                ui11 (copy, index: 7)
                ui13 (copy, index: 8)
            ]]
            local visible = mode == "found"
            uiGradient.Color = if visible then ColorSequence.new(Color3.fromRGB(64, 168, 255), Color3.fromRGB(28, 132, 246)) else ColorSequence.new(colors.Panel, colors.PanelLo)
            uiStroke.Color = if visible then Color3.fromRGB(150, 210, 255) else colors.Accent
            uiStroke.Transparency = visible and 0.4 or 0.3
            ui9.Visible = not visible
            ui10.Visible = not visible
            ui11.Visible = visible
            ui13.TextColor3 = if visible then colors.Text else colors.TextDim
        end

        local function tick()
            --[[
              name: tick
              line: 1489
              upvalues:
                mode (ref,  index: 1)
                state (copy, index: 2)
                v392 (ref,  index: 3)
                ui10 (copy, index: 4)
                seatsFilled (copy, index: 5)
                seats (ref,  index: 6)
                paintSeats (copy, index: 7)
            ]]
            if mode == "idle" then
                return
            end

            local v457 = state.Get("QueuedAt")
            local v458 = if state.Get("Queued") == true and type(v457) == "number" and 0 < v457 then v457 else v392
            local v459 = math.max(0, state.Now() - v458)
            ui10.Text = string.format("%d:%02d", v459 // 60, math.floor(v459) % 60)

            if mode == "search" then
                local v460 = seatsFilled(v459, math.floor(v458 * 1000) % 2147483647)

                if v460 ~= seats then
                    paintSeats(v460, true)
                end
            end
        end

        local function applyMode(a462: boolean)
            --[[
              name: applyMode
              line: 1504
              upvalues:
                state (copy, index: 1)
                cancelling (ref,  index: 2)
                localQueued (ref,  index: 3)
                mode (ref,  index: 4)
                layout (copy, index: 5)
                playButton (copy, index: 6)
                v389 (copy, index: 7)
                parent12 (copy, index: 8)
                v274 (copy, index: 9)
                setScan (copy, index: 10)
                paintCard (copy, index: 11)
                seats (ref,  index: 12)
                paintSeats (copy, index: 13)
                ui (copy, index: 14)
                theme (copy, index: 15)
                tick (copy, index: 16)
                v391 (ref,  index: 17)
                paintModePill (copy, index: 18)
                v264 (copy, index: 19)
                backgroundColor3 (copy, index: 20)
                colors (copy, index: 21)
                ui13 (copy, index: 22)
                ui11 (copy, index: 23)
                a7 (copy, index: 24)
            ]]
            local v463

            if state.InMatch() then
                v463 = "idle"
            elseif cancelling then
                v463 = "idle"
            elseif state.Get("QueueFound") ~= true then
                v463 = state.Get("Queued") ~= true and not localQueued and "idle" or "search"
            elseif state.Get("Queued") == true or localQueued then
                v463 = "found"
            else
                v463 = state.Get("Queued") ~= true and not localQueued and "idle" or "search"
            end

            if v463 == mode then
                return
            end

            local v464 = mode
            mode = v463
            layout()
            local instance = playButton.Instance
            instance.Visible = mode == "idle" and next(v389) == nil
            parent12.Visible = mode ~= "idle"
            local instance2 = v274.Instance
            instance2.Visible = mode == "search"
            setScan(mode == "search")
            paintCard()

            if mode == "search" then
                if v464 == "idle" then
                    seats = 0
                    paintSeats(1, false)

                    if a462 then
                        local position = parent12.Position

                        if not ui.Compact then
                            parent12.Position = playButton.Instance.Position
                        end

                        ui.Pop(parent12, 0.92)
                        ui.Tween(parent12, theme.Tween.Smooth, {Position = position})
                        ui.Enter(v274.Instance, Vector2.new(0, 16), 0.08, v274.Instance.Position)
                    end
                end

                tick()

                return
            end

            if mode ~= "found" then
                if v464 ~= "idle" and a462 and not state.InMatch() then
                    ui.Pop(playButton.Instance, 0.92)
                end

                return
            end

            local v468
            tick()

            if not ui.Compact and v464 == "search" then
                local position = parent12.Position
                parent12.Position = UDim2.new(1, -28, 1, -104)
                ui.Tween(parent12, theme.Tween.Smooth, {Position = position})
            end

            local v470 = seats
            local v471 = state.Get("QueueMode")

            if state.Get("Queued") == true then
                if v471 == "1v1" or v471 == "3v3" or v471 == "gungame" then
                    v468 = v471
                else
                    v468 = v391
                end
            else
                v468 = v391
            end

            local v472 = v468 ~= "1v1" and 6 or 2
            seats = v472
            paintModePill()

            for v473, v474 in v264 do
                v474.Visible = v473 <= v472

                if v470 < v473 then
                    v474.BackgroundColor3 = backgroundColor3

                    task.delay(
                        (v473 - v470) * 0.06,
                        function()
                            --[[
                              line: 1549
                              upvalues:
                                mode (ref,  index: 1)
                                v474 (copy, index: 2)
                                colors (copy, index: 3)
                                ui (copy, index: 4)
                            ]]
                            if mode == "found" then
                                v474.BackgroundColor3 = colors.Text
                                ui.Pop(v474, 1.8)
                            end
                        end
                    )
                else
                    v474.BackgroundColor3 = colors.Text
                end
            end

            ui13.Text = if ui.Compact then string.format("%d/%d", v472, v472) else string.format("%d/%d PLAYERS", v472, v472)
            ui.Pop(parent12, 1.12)
            ui.Pop(ui11, 1.3)
            a7.Sounds.Play("Match_Found")

            if a7.MenuManager.IsOpen() then
                a7.MenuManager.CloseAll()
            end

            a7.MenuManager.EndHudFocus()
        end

        local function queue(a476)
            --[[
              name: queue
              line: 1575
              upvalues:
                v396 (ref,  index: 1)
                mode (ref,  index: 2)
                v389 (copy, index: 3)
                v391 (ref,  index: 4)
                localQueued (ref,  index: 5)
                v392 (ref,  index: 6)
                timestamp (ref,  index: 7)
                state (copy, index: 8)
                cancelling (ref,  index: 9)
                a7 (copy, index: 10)
                applyMode (copy, index: 11)
            ]]
            if v396 or mode ~= "idle" or next(v389) ~= nil then
                return
            end

            v396 = true
            v391 = a476 ~= "1v1" and a476 ~= "gungame" and "3v3" or a476
            local v477 = state.Now()
            local timestamp2 = os.clock()
            localQueued = true
            v392 = v477
            timestamp = timestamp2
            cancelling = false
            a7.Sounds.Play("Queue_Join")
            applyMode(true)
            local v479 = a7.QueueAction("Queue", nil, nil, v391)
            v396 = false

            if not v479 then
                localQueued = false
                applyMode(true)
            end
        end

        local function cancel()
            --[[
              name: cancel
              line: 1592
              upvalues:
                mode (ref,  index: 1)
                cancelling (ref,  index: 2)
                timestamp2 (ref,  index: 3)
                localQueued (ref,  index: 4)
                a7 (copy, index: 5)
                applyMode (copy, index: 6)
            ]]
            if mode ~= "search" then
                return
            end

            local timestamp = os.clock()
            cancelling = true
            timestamp2 = timestamp
            localQueued = false
            a7.Sounds.Play("Queue_Leave")
            applyMode(true)

            if not a7.QueueAction("Cancel") then
                cancelling = false
                applyMode(true)
            end
        end

        do
            local function onPlay()
                --[[
                  name: onPlay
                  line: 1608
                  upvalues:
                    mode (ref,  index: 1)
                    v389 (copy, index: 2)
                    state (copy, index: 3)
                    a7 (copy, index: 4)
                    queue (copy, index: 5)
                ]]
                if mode ~= "idle" or next(v389) ~= nil then
                    return
                end

                if state.Get("Duel") == true then
                    a7.MenuManager.Open("Mode")
                    return
                end

                task.spawn(queue, "3v3")
            end

            playButton.Activated:Connect(onPlay)
        end

        v274.Activated:Connect(cancel)

        do
            local function padY()
                --[[
                  name: padY
                  line: 1622
                  upvalues:
                    state (copy, index: 1)
                ]]
                return state.Get("CombatMode") ~= true
            end
        end

        Keybinds.OnInput(
            "Began",
            function(a484)
                --[[
                  line: 1625
                  upvalues:
                    Keybinds (copy, index: 1)
                    a7 (copy, index: 2)
                    ui2 (copy, index: 3)
                    userInputService (copy, index: 4)
                    state (copy, index: 5)
                    mode (ref,  index: 6)
                    cancel (copy, index: 7)
                    playButton (copy, index: 8)
                    v389 (copy, index: 9)
                    queue (copy, index: 10)
                    v274 (copy, index: 11)
                    v171 (copy, index: 12)
                ]]
                local keyCode = a484.KeyCode
                local isPad = Keybinds.IsPad(a484, "Play")

                if not isPad and keyCode ~= Enum.KeyCode.DPadLeft and keyCode ~= Enum.KeyCode.DPadRight then
                    return
                end

                local menuManager = a7.MenuManager

                if not ui2.Visible
                    or menuManager.IsOpen()
                    or menuManager.HasFocus()
                    or userInputService:GetFocusedTextBox()
                then
                    return
                end

                local instance

                if isPad and state.Get("CombatMode") ~= true then
                    if menuManager.HudFocused()
                        and (keyCode == Enum.KeyCode.ButtonA
                            or keyCode == Enum.KeyCode.ButtonB
                            or string.sub(keyCode.Name, 1, 4) == "DPad")
                    then
                        return
                    end

                    if mode == "search" then
                        task.spawn(cancel)
                        return
                    end

                    if mode == "idle" and playButton.Instance.Visible and mode == "idle" then
                        if next(v389) ~= nil then
                            return
                        end

                        if state.Get("Duel") == true then
                            a7.MenuManager.Open("Mode")
                            return
                        end

                        task.spawn(queue, "3v3")
                    end

                    return
                end

                if keyCode ~= Enum.KeyCode.DPadLeft and keyCode ~= Enum.KeyCode.DPadRight then
                    return
                end

                if menuManager.HudFocused() then
                    return
                end

                local padUsedIn = Keybinds.PadUsedIn
                local v490 = state.Get("CombatMode") ~= true and "lobby" or "training"

                if padUsedIn(a484, v490) then
                    return
                end

                if v274.Instance.Visible then
                    instance = v274.Instance
                else
                    instance = if playButton.Instance.Visible then playButton.Instance else v171.Instance
                end

                local v491 = a7.Party and a7.Party.PadTarget and a7.Party.PadTarget()
                local hudFocus = menuManager.HudFocus
                local v493 = if keyCode == Enum.KeyCode.DPadLeft then v171.Instance else v491 or instance
                hudFocus(v493)
            end
        )

        do
            local function refreshPadY()
                --[[
                  name: refreshPadY
                  line: 1662
                  upvalues:
                    state (copy, index: 1)
                    parent9 (copy, index: 2)
                    parent16 (copy, index: 3)
                ]]
                local visible = state.Get("CombatMode") ~= true
                parent9.Visible = visible
                parent16.Visible = visible
            end
        end

        do
            local visible = state.Get("CombatMode") ~= true
            parent9.Visible = visible
            parent16.Visible = visible

            state.AttrChanged:Connect(
                function(a497)
                    --[[
                      line: 1668
                      upvalues:
                        state (copy, index: 1)
                        localQueued (ref,  index: 2)
                        cancelling (ref,  index: 3)
                        applyMode (copy, index: 4)
                        tick (copy, index: 5)
                    ]]
                    if a497 == "Queued" then
                        if state.Get("Queued") == true then
                            localQueued = false
                        else
                            cancelling = false
                        end
                    elseif a497 ~= "QueueFound" and a497 ~= "QueuedAt" and a497 ~= "QueueFilled" then
                        if a497 ~= "State" then
                            return
                        end
                    end

                    applyMode(true)
                    tick()
                end
            )

            ui.LayoutChanged:Connect(
                function()
                    --[[
                      line: 1681
                      upvalues:
                        paintSeats (copy, index: 1)
                        seats (ref,  index: 2)
                    ]]
                    paintSeats(seats, false)
                end
            )

            ui.Every(
                ui2,
                0.1,
                function()
                    --[[
                      line: 1684
                      upvalues:
                        localQueued (ref,  index: 1)
                        state (copy, index: 2)
                        v396 (ref,  index: 3)
                        timestamp (ref,  index: 4)
                        cancelling (ref,  index: 5)
                        timestamp2 (ref,  index: 6)
                        applyMode (copy, index: 7)
                        tick (copy, index: 8)
                    ]]
                    if localQueued and state.Get("Queued") ~= true and not v396 and 3 < os.clock() - timestamp then
                        localQueued = false
                    end

                    if cancelling and 2 < os.clock() - timestamp2 then
                        cancelling = false
                    end

                    applyMode(true)
                    tick()
                end
            )

            a7.Debug.queue = function(a498, a499)
                --[[
                  line: 1696
                  upvalues:
                    queue (copy, index: 1)
                    mode (ref,  index: 2)
                    v389 (copy, index: 3)
                    state (copy, index: 4)
                    a7 (copy, index: 5)
                    cancel (copy, index: 6)
                    seats (ref,  index: 7)
                    v391 (ref,  index: 8)
                    localQueued (ref,  index: 9)
                    cancelling (ref,  index: 10)
                ]]
                local searchMode
                local v501
                local v502, v503, v504, v505, v506 = false, false, false, false, false

                if a498 ~= "play" then
                    if a498 == "cancel" then
                        task.spawn(cancel)
                    end
                elseif a499 == "1v1" then
                    v502 = true
                elseif a499 == "3v3" then
                    v502 = true
                elseif a499 ~= "gungame" then
                    if mode == "idle" and next(v389) == nil then
                        if state.Get("Duel") == true then
                            a7.MenuManager.Open("Mode")
                        else
                            task.spawn(queue, "3v3")
                        end
                    end
                else
                    v502 = true
                end

                if v502 then
                    task.spawn(queue, a499)
                end

                local v507 = {mode = mode, queued = state.Get("Queued"), queuedAt = state.Get("QueuedAt"), found = state.Get("QueueFound"), seats = seats}
                local v508 = state.Get("QueueMode")

                if state.Get("Queued") == true then
                    if v508 == "1v1" then
                        v504 = true
                    elseif v508 == "3v3" then
                        v504 = true
                    elseif v508 ~= "gungame" then
                        v503 = true
                    else
                        v504 = true
                    end
                else
                    v503 = true
                end

                if v503 then
                    v501 = v391
                end

                if v504 then
                    v501 = v508
                end

                local seatCount

                if v501 ~= "1v1" then
                    seatCount = 6
                else
                    seatCount = 2
                end

                v507.seatCount = seatCount
                local v510 = state.Get("QueueMode")

                if state.Get("Queued") == true then
                    if v510 == "1v1" then
                        v506 = true
                    elseif v510 == "3v3" then
                        v506 = true
                    elseif v510 ~= "gungame" then
                        v505 = true
                    else
                        v506 = true
                    end
                else
                    v505 = true
                end

                if v505 then
                    searchMode = v391
                end

                if v506 then
                    searchMode = v510
                end

                v507.searchMode = searchMode
                v507.localQueued = localQueued
                v507.cancelling = cancelling

                return v507
            end
        end

        do
            local function inTraining()
                --[[
                  name: inTraining
                  line: 1713
                  upvalues:
                    state (copy, index: 1)
                ]]
                return state.Get("CombatMode") == true and not state.InMatch()
            end
        end

        do
            local v512 = state.Get("CombatMode") == true and not state.InMatch()

            do
                local count2 = 0

                local function showZoneBanner(a515: boolean)
                    --[[
                      name: showZoneBanner
                      line: 1718
                      upvalues:
                        count2 (ref,  index: 1)
                        parent11 (copy, index: 2)
                        colors (copy, index: 3)
                        ui8 (copy, index: 4)
                        v253 (copy, index: 5)
                        ui (copy, index: 6)
                        parent10 (copy, index: 7)
                        a7 (copy, index: 8)
                    ]]
                    local v516
                    count2 += 1
                    local v517 = count2
                    parent11.Text = a515 and "TRAINING" or "LEFT TRAINING"
                    parent11.TextColor3 = if a515 then colors.Accent else colors.Text
                    ui8.Text = a515 and "COMBAT MODE  ·  WEAPONS OUT" or "WEAPONS STOWED"

                    if a515 then
                        v516 = colors.Accent
                        v516 = a7
                    else
                        v516 = colors.TextDim
                        v516 = a7
                    end

                    v253.ImageColor3 = v516
                    ui.Unfade(parent10)
                    parent10.Visible = true
                    ui.Enter(parent10, Vector2.new(0, -16))
                    ui.Pop(v253, 0.5)
                    local play = v516.Sounds.Play
                    local v519 = a515 and "Select" or "Close"
                    play(v519)
                    local taskDelay = task.delay
                    local v521 = a515 and 2.6 or 1.8

                    taskDelay(
                        v521,
                        function()
                            --[[
                              line: 1730
                              upvalues:
                                v517 (copy, index: 1)
                                count2 (ref,  index: 2)
                                ui (copy, index: 3)
                                parent10 (copy, index: 4)
                            ]]
                            if v517 ~= count2 then
                                return
                            end

                            ui.FadeOut(parent10)

                            task.delay(
                                0.3,
                                function()
                                    --[[
                                      line: 1735
                                      upvalues:
                                        v517 (copy, index: 1)
                                        count2 (ref,  index: 2)
                                        parent10 (copy, index: 3)
                                        ui (copy, index: 4)
                                    ]]
                                    if v517 == count2 then
                                        parent10.Visible = false
                                        ui.Unfade(parent10)
                                    end
                                end
                            )
                        end
                    )
                end

                a7.Debug.trainingBanner = function(a522)
                    --[[
                      line: 1743
                      upvalues:
                        showZoneBanner (copy, index: 1)
                    ]]
                    showZoneBanner(a522 ~= false)
                    return true
                end

                state.AttrChanged:Connect(
                    function(a523)
                        --[[
                          line: 1747
                          upvalues:
                            state (copy, index: 1)
                            parent9 (copy, index: 2)
                            parent16 (copy, index: 3)
                            v512 (ref,  index: 4)
                            showZoneBanner (copy, index: 5)
                        ]]
                        if a523 ~= "CombatMode" and a523 ~= "State" then
                            return
                        end

                        local visible = state.Get("CombatMode") ~= true
                        parent9.Visible = visible
                        parent16.Visible = visible
                        local v525 = state.Get("CombatMode") == true and not state.InMatch()

                        if v525 ~= v512 then
                            v512 = v525

                            if not state.InMatch() then
                                showZoneBanner(v525)
                            end
                        end
                    end
                )
            end
        end

        do
            local function refreshVisible()
                --[[
                  name: refreshVisible
                  line: 1762
                  upvalues:
                    ui2 (copy, index: 1)
                    state (copy, index: 2)
                    a7 (copy, index: 3)
                    topbarSettings (copy, index: 4)
                ]]
                local visible = not state.SeesMatch() and not a7.HudHidden
                ui2.Visible = visible
                topbarSettings.SetNewsVisible(not state.SeesMatch())

                if not ui2.Visible then
                    a7.MenuManager.EndHudFocus()
                end
            end

            local visible = not state.SeesMatch() and not a7.HudHidden
            ui2.Visible = visible
            topbarSettings.SetNewsVisible(not state.SeesMatch())

            if not ui2.Visible then
                a7.MenuManager.EndHudFocus()
            end

            state.PlayerStateChanged:Connect(refreshVisible)
            state.WatchChanged:Connect(refreshVisible)
            a7.HudHiddenChanged:Connect(refreshVisible)
            a7.LobbyHud = {
                Root = ui2,
                PlayButton = playButton,
                Chip = v19,
                StreakSlot = streakSlot,
                SetPlayHidden = (function(key, a530)
                    --[[
                      name: SetPlayHidden
                      line: 1783
                      upvalues:
                        v389 (copy, index: 1)
                        playButton (copy, index: 2)
                        mode (ref,  index: 3)
                    ]]
                    v389[key] = a530 and true or nil
                    local instance = playButton.Instance
                    local visible = mode == "idle" and next(v389) == nil
                    instance.Visible = visible
                end),
                Queue = (function(a533)
                    --[[
                      name: Queue
                      line: 1789
                      upvalues:
                        queue (copy, index: 1)
                    ]]
                    task.spawn(queue, a533)
                end),
                DuelOn = (function()
                    --[[
                      name: duelOn
                      line: 397
                      upvalues:
                        state (copy, index: 1)
                    ]]
                    return state.Get("Duel") == true
                end),
                CanPlay = (function()
                    --[[
                      name: CanPlay
                      line: 1793
                      upvalues:
                        mode (ref,  index: 1)
                        v389 (copy, index: 2)
                    ]]
                    return mode == "idle" and next(v389) == nil
                end)
            }
        end
    end)
}