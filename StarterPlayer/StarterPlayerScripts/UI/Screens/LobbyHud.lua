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
          line: 37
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
        local ui = a7.UI
        local theme = a7.Theme
        local state = a7.State
        local colors = theme.Colors
        local fonts = theme.Fonts
        local localPlayer = players.LocalPlayer
        local ui2 = ui.new("Frame", {Name = "LobbyHud", Size = UDim2.fromScale(1, 1), Parent = a7.Canvas.HUD})
        local v18 = ui.Panel({Name = "PlayerChip", BackgroundTransparency = 0.22, Size = UDim2.fromOffset(340, 78), Trim = colors.Accent, Parent = ui2})
        local RankArt = require(script.Parent.Parent.RankArt)
        local ranks = RankArt.Ranks

        do
            local function trophiesNow()
                --[[
                  name: trophiesNow
                  line: 65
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

        local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
        local uiCorner = v18:FindFirstChildOfClass("UICorner")
        local v25 = PlayerCard.Art
        local v26 = {Name = "Banner", Scrim = "left", Strength = 0.85, ZIndex = 1, Parent = v18, Corner = if uiCorner then uiCorner.CornerRadius else UDim.new(0, 12)}
        local v27 = false
        v25 = v25(v26)
        local v28 = PlayerCard.TitleLabel({Name = "PlayerTitle", ZIndex = 3, Parent = v18})
        local v29 = RankArt.Emblem
        local rankOf = ranks.RankOf
        local number = tonumber(state.Get("Trophies"))
        if not number then
            if state.Profile then
                number = tonumber(state.Profile.trophies)

                if not number then
                    v27 = true
                end
            else
                v27 = true
            end
        end

        if v27 then
            number = 0
        end

        v29 = v29(rankOf(number), 64, {Name = "RankEmblem", ZIndex = 3, Parent = v18})
        local parent = ui.new("TextLabel", {Name = "PlayerName", AutoLocalize = false, TextSize = 22, ZIndex = 3, Text = localPlayer.DisplayName, FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v18})
        ui.TextStroke(colors.Void, 1.5, 0.4).Parent = parent
        local streakSlot = ui.new("Frame", {Name = "StreakSlot", BackgroundTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(1, 0), Parent = v18})
        local parent2 = ui.new("Frame", {Name = "RankRow", AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, ZIndex = 3, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v18})
        local parent3 = ui.new("TextLabel", {Name = "RankName", Text = "", TextSize = 16, LayoutOrder = 1, ZIndex = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = parent2})
        ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent3
        RankArt.Trophy(16, {LayoutOrder = 2, ZIndex = 3, Parent = parent2})
        local parent4 = ui.new("TextLabel", {Name = "Trophies", Text = "0", TextSize = 17, LayoutOrder = 3, ZIndex = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent2})
        ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent4
        local parent5 = ui.new("Frame", {Name = "LevelPill", AnchorPoint = Vector2.new(1, 0), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.15, ClipsDescendants = true, ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = v18})
        ui.Stroke(colors.Xp, 1, 0.55).Parent = parent5
        local parent6 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = parent5})
        local v39 = ui.Gradient(theme.Lighten(colors.Xp, 0.2), colors.Xp, 0)
        v39.Parent = parent6
        local numberValue = Instance.new("NumberValue")

        do
            local function paintLevelFill()
                --[[
                  name: paintLevelFill
                  line: 157
                  upvalues:
                    numberValue (copy, index: 1)
                    v39 (copy, index: 2)
                ]]
                local transparency
                local clampedValue = math.clamp(numberValue.Value, 0, 1)

                if not (clampedValue <= 0.002) then
                    transparency = if 0.998 <= clampedValue then NumberSequence.new(0) else NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(clampedValue, 0), NumberSequenceKeypoint.new(math.min(clampedValue + 0.002, 1), 1), NumberSequenceKeypoint.new(1, 1)})
                else
                    transparency = NumberSequence.new(1)
                end

                v39.Transparency = transparency
            end

            numberValue.Changed:Connect(paintLevelFill)
            paintLevelFill()
        end

        local parent7 = ui.new("TextLabel", {Name = "Level", Text = "LV 1", TextSize = 15, ZIndex = 4, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent5})
        ui.TextStroke(colors.Void, 1.5, 0.3).Parent = parent7
        local v45 = ui.Bar({Name = "RankBar", Color = colors.Accent, Parent = v18})
        v45.Frame.ZIndex = 3
        v45.Fill.ZIndex = 3

        local function streakShown()
            --[[
              name: streakShown
              line: 188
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
        local v50 = {name = 16, trophies = 17}
        local v51 = 0
        local count = 0

        do
            local function fitRow()
                --[[
                  name: fitRow
                  line: 202
                  upvalues:
                    count (ref,  index: 1)
                    textService (copy, index: 2)
                    v18 (copy, index: 3)
                    v51 (ref,  index: 4)
                    v50 (copy, index: 5)
                    parent3 (copy, index: 6)
                    parent4 (copy, index: 7)
                ]]
                count += 1
                local v54 = count

                task.spawn(
                    function()
                        --[[
                          line: 205
                          upvalues:
                            textService (copy, index: 1)
                            v18 (copy, index: 2)
                            v51 (ref,  index: 3)
                            v50 (copy, index: 4)
                            parent3 (copy, index: 5)
                            parent4 (copy, index: 6)
                            v54 (copy, index: 7)
                            count (ref,  index: 8)
                        ]]
                        local function width(a56, size: number)
                            --[[
                              name: width
                              line: 206
                              upvalues:
                                textService (copy, index: 1)
                            ]]
                            local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                            getTextBoundsParams.Text = a56.Text
                            getTextBoundsParams.Font = a56.FontFace
                            getTextBoundsParams.Size = size
                            getTextBoundsParams.Width = 1000
                            local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)
                            if success then
                                return textBoundsAsync.X
                            end

                            return 0
                        end

                        local v61 = v18.Size.X.Offset - v51
                        local v62 = v50.name
                        local v63 = v50.trophies

                        while 11 < v62 do
                            local x
                            local x2
                            local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                            getTextBoundsParams.Text = parent3.Text
                            getTextBoundsParams.Font = parent3.FontFace
                            getTextBoundsParams.Size = v62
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
                            getTextBoundsParams2.Size = v63
                            getTextBoundsParams2.Width = 1000
                            local success2, textBoundsAsync2 = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams2)

                            if success2 then
                                x2 = textBoundsAsync2.X
                            else
                                x2 = 0
                            end

                            if not (v61 < ((x + x2) + 16) + 12) then
                                break
                            end

                            v62 -= 1
                            v63 -= 1
                        end

                        if v54 == count then
                            parent3.TextSize = v62
                            parent4.TextSize = v63
                        end
                    end
                )
            end
        end

        local function layoutChip(a73: boolean)
            --[[
              name: layoutChip
              line: 226
              upvalues:
                v28 (copy, index: 1)
                v29 (copy, index: 2)
                parent (copy, index: 3)
                parent2 (copy, index: 4)
                v50 (copy, index: 5)
                streakShown (copy, index: 6)
                streakSlot (copy, index: 7)
                parent5 (copy, index: 8)
                parent7 (copy, index: 9)
                v51 (ref,  index: 10)
                count (ref,  index: 11)
                textService (copy, index: 12)
                v18 (copy, index: 13)
                parent3 (copy, index: 14)
                parent4 (copy, index: 15)
                v45 (copy, index: 16)
            ]]
            local textSize
            local streakShown2
            local v76 = 78
            local v77 = 64
            local v78 = 7
            local v79 = 80
            local v80 = 12
            local v81 = 7
            local v82 = 26
            local v83 = 35
            local v84 = 20
            local v85 = 61
            local v86 = 9
            local v87 = 66
            local v88 = 27
            local v89 = 6
            local visible = v28.Visible
            local v91 = 0
            local v92 = 0

            if a73 then
                v76 = 72
                v77 = 56
                v78 = 6
                v79 = 69
                v80 = 10
                v81 = 5
                v82 = 24
                v83 = 31
                v84 = 18
                v85 = 55
                v86 = 8
                v87 = 58
                v88 = 25
                v89 = 5
            end

            if visible then
                if a73 then
                    v81 = 3
                    v82 = 22
                    v91 = 25
                    v92 = 13
                    v83 = 39
                    v84 = 17
                    v85 = 59
                    v86 = 7
                else
                    v81 = 4
                    v82 = 24
                    v91 = 28
                    v92 = 14
                    v83 = 43
                    v84 = 18
                    v85 = 65
                    v86 = 8
                end
            end

            v29.Size = UDim2.fromOffset(v77, v77)
            v29.AnchorPoint = Vector2.new(0, 0.5)
            v29.Position = UDim2.new(0, v78, 0.5, 0)

            if visible then
                textSize = a73 and 19 or 21
            else
                textSize = a73 and 20 or 22
            end

            parent.TextSize = textSize
            parent.Position = UDim2.fromOffset(v79, v81)
            parent2.Position = UDim2.fromOffset(v79, v83)
            parent2.Size = UDim2.fromOffset(0, v84)
            v50.name = a73 and 15 or 16

            if a73 then
                streakShown2 = 16
                streakShown2 = streakShown
            else
                streakShown2 = 17
                streakShown2 = streakShown
            end

            v50.trophies = streakShown2
            local visible2 = streakShown2()
            streakSlot.Visible = visible2
            streakSlot.Size = UDim2.fromOffset(v87, v88)
            parent5.Size = UDim2.fromOffset(v87, v88)
            parent7.TextSize = a73 and 14 or 15

            if visible2 then
                local flooredValue = math.floor(((v76 - (v88 * 2)) - v89) / 2)
                streakSlot.Position = UDim2.new(1, -v80, 0, flooredValue)
                parent5.Position = UDim2.new(1, -v80, 0, (flooredValue + v88) + v89)
            else
                parent5.Position = UDim2.new(1, -v80, 0, (math.floor((v76 - v88) / 2)))
            end

            local v95 = v80 + v87 + 12
            v51 = v79 + v95
            count += 1
            local v96 = count

            task.spawn(
                function()
                    --[[
                      line: 205
                      upvalues:
                        textService (copy, index: 1)
                        v18 (copy, index: 2)
                        v51 (ref,  index: 3)
                        v50 (copy, index: 4)
                        parent3 (copy, index: 5)
                        parent4 (copy, index: 6)
                        v96 (copy, index: 7)
                        count (ref,  index: 8)
                    ]]
                    local function width(a98, size: number)
                        --[[
                          name: width
                          line: 206
                          upvalues:
                            textService (copy, index: 1)
                        ]]
                        local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                        getTextBoundsParams.Text = a98.Text
                        getTextBoundsParams.Font = a98.FontFace
                        getTextBoundsParams.Size = size
                        getTextBoundsParams.Width = 1000
                        local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)
                        if success then
                            return textBoundsAsync.X
                        end

                        return 0
                    end

                    local v103 = v18.Size.X.Offset - v51
                    local v104 = v50.name
                    local v105 = v50.trophies

                    while 11 < v104 do
                        local x
                        local x2
                        local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                        getTextBoundsParams.Text = parent3.Text
                        getTextBoundsParams.Font = parent3.FontFace
                        getTextBoundsParams.Size = v104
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
                        getTextBoundsParams2.Size = v105
                        getTextBoundsParams2.Width = 1000
                        local success2, textBoundsAsync2 = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams2)

                        if success2 then
                            x2 = textBoundsAsync2.X
                        else
                            x2 = 0
                        end

                        if not (v103 < ((x + x2) + 16) + 12) then
                            break
                        end

                        v104 -= 1
                        v105 -= 1
                    end

                    if v96 == count then
                        parent3.TextSize = v104
                        parent4.TextSize = v105
                    end
                end
            )

            parent.Size = UDim2.new(1, -v79 - v95, 0, v82)
            v28.Position = UDim2.fromOffset(v79 + 1, v91)
            v28.Size = UDim2.new(1, -v79 - v95, 0, v92)
            v28.TextSize = 12
            v45.Frame.Position = UDim2.fromOffset(v79, v85)
            v45.Frame.Size = UDim2.new(1, -v79 - v95, 0, v86)
        end

        local v114 = false

        do
            local function watchStreak(a116)
                --[[
                  name: watchStreak
                  line: 280
                  upvalues:
                    layoutChip (copy, index: 1)
                    v114 (ref,  index: 2)
                ]]
                if a116:IsA("GuiObject") then
                    a116:GetPropertyChangedSignal("Visible"):Connect(
                        function()
                            --[[
                              line: 282
                              upvalues:
                                layoutChip (copy, index: 1)
                                v114 (ref,  index: 2)
                            ]]
                            layoutChip(v114)
                        end
                    )
                    layoutChip(v114)
                end
            end

            streakSlot.ChildAdded:Connect(watchStreak)

            for _, child in streakSlot:GetChildren() do
                watchStreak(child)
            end
        end

        PlayerCard.Bind(
            v18,
            localPlayer,
            function(a119, a120)
                --[[
                  line: 293
                  upvalues:
                    v25 (copy, index: 1)
                    v28 (copy, index: 2)
                    PlayerCard (copy, index: 3)
                    layoutChip (copy, index: 4)
                    v114 (ref,  index: 5)
                ]]
                v25:Set(a119)
                local visible = v28.Visible
                PlayerCard.SetTitle(v28, a120)

                if v28.Visible ~= visible then
                    layoutChip(v114)
                end
            end
        )

        do
            local ui3 = ui.new("TextButton", {Name = "OpenCard", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 6, Size = UDim2.fromScale(1, 1), Parent = v18})
            local uiStroke = v18:FindFirstChildOfClass("UIStroke")
            local v124 = not uiStroke and 0.9 or uiStroke.Transparency
            local v125 = if uiStroke then uiStroke.Color else colors.Stroke

            do
                local v126 = false

                paintHover = function(a127)
                    --[[
                      name: paintHover
                      line: 317
                      upvalues:
                        uiStroke (copy, index: 1)
                        ui (copy, index: 2)
                        theme (copy, index: 3)
                        v126 (ref,  index: 4)
                        colors (copy, index: 5)
                        v125 (copy, index: 6)
                        v124 (copy, index: 7)
                        v18 (copy, index: 8)
                    ]]
                    if uiStroke then
                        local tween = ui.Tween
                        local fast = theme.Tween.Fast
                        local v130 = {Color = if not v126 and not a127 then v125 else colors.Accent}
                        v130.Transparency = a127 and 0.1 or v126 and 0.35 or v124
                        tween(uiStroke, fast, v130)
                    end

                    local tween = ui.Tween
                    local fast = theme.Tween.Fast
                    local v133 = {}
                    v133.BackgroundTransparency = a127 and 0.3 or v126 and 0.12 or 0.22
                    tween(v18, fast, v133)
                end

                ui3.MouseEnter:Connect(
                    function()
                        --[[
                          line: 326
                          upvalues:
                            v126 (ref,  index: 1)
                            ui (copy, index: 2)
                            a7 (copy, index: 3)
                            paintHover (copy, index: 4)
                        ]]
                        v126 = true

                        if not ui.Touch then
                            a7.Sounds.Play("Hover")
                        end

                        paintHover()
                    end
                )

                ui3.MouseLeave:Connect(
                    function()
                        --[[
                          line: 333
                          upvalues:
                            v126 (ref,  index: 1)
                            paintHover (copy, index: 2)
                        ]]
                        v126 = false
                        paintHover()
                    end
                )

                ui3.MouseButton1Down:Connect(
                    function()
                        --[[
                          line: 337
                          upvalues:
                            paintHover (copy, index: 1)
                        ]]
                        paintHover(true)
                    end
                )
                ui3.MouseButton1Up:Connect(
                    function()
                        --[[
                          line: 340
                          upvalues:
                            paintHover (copy, index: 1)
                        ]]
                        paintHover()
                    end
                )

                ui3.Activated:Connect(
                    function()
                        --[[
                          line: 343
                          upvalues:
                            v126 (ref,  index: 1)
                            paintHover (copy, index: 2)
                            a7 (copy, index: 3)
                        ]]
                        v126 = false
                        paintHover()
                        a7.Sounds.Play("Click")
                        a7.MenuManager.Toggle("Profile")
                    end
                )
            end

            do
                local v134 = -1
                local v135 = -1

                refreshRank = function()
                    --[[
                      name: refreshRank
                      line: 356
                      upvalues:
                        state (copy, index: 1)
                        v134 (ref,  index: 2)
                        ranks (copy, index: 3)
                        RankArt (copy, index: 4)
                        v29 (copy, index: 5)
                        parent3 (copy, index: 6)
                        parent4 (copy, index: 7)
                        ui (copy, index: 8)
                        count (ref,  index: 9)
                        textService (copy, index: 10)
                        v18 (copy, index: 11)
                        v51 (ref,  index: 12)
                        v50 (copy, index: 13)
                        v45 (copy, index: 14)
                        theme (copy, index: 15)
                        v135 (ref,  index: 16)
                        colors (copy, index: 17)
                    ]]
                    local v136 = false
                    local number = tonumber(state.Get("Trophies"))
                    if not number then
                        if state.Profile then
                            number = tonumber(state.Profile.trophies)

                            if not number then
                                v136 = true
                            end
                        else
                            v136 = true
                        end
                    end

                    if v136 then
                        number = 0
                    end

                    local v138 = math.max(0, (math.floor(number)))

                    if v138 == v134 then
                        return
                    end

                    local v139, v140, v141 = ranks.Progress(v138)
                    local textColor3 = RankArt.Color(v139)
                    RankArt.SetEmblem(v29, v139)
                    parent3.Text = string.upper(ranks.Get(v139).name)
                    parent3.TextColor3 = textColor3
                    parent4.Text = ui.FormatNumber(v138)
                    count += 1
                    local v143 = count

                    task.spawn(
                        function()
                            --[[
                              line: 205
                              upvalues:
                                textService (copy, index: 1)
                                v18 (copy, index: 2)
                                v51 (ref,  index: 3)
                                v50 (copy, index: 4)
                                parent3 (copy, index: 5)
                                parent4 (copy, index: 6)
                                v143 (copy, index: 7)
                                count (ref,  index: 8)
                            ]]
                            local function width(a145, size)
                                --[[
                                  name: width
                                  line: 206
                                  upvalues:
                                    textService (copy, index: 1)
                                ]]
                                local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                                getTextBoundsParams.Text = a145.Text
                                getTextBoundsParams.Font = a145.FontFace
                                getTextBoundsParams.Size = size
                                getTextBoundsParams.Width = 1000
                                local success, textBoundsAsync = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams)
                                if success then
                                    return textBoundsAsync.X
                                end

                                return 0
                            end

                            local v150 = v18.Size.X.Offset - v51
                            local v151 = v50.name
                            local v152 = v50.trophies

                            while 11 < v151 do
                                local x
                                local x2
                                local getTextBoundsParams = Instance.new("GetTextBoundsParams")
                                getTextBoundsParams.Text = parent3.Text
                                getTextBoundsParams.Font = parent3.FontFace
                                getTextBoundsParams.Size = v151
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
                                getTextBoundsParams2.Size = v152
                                getTextBoundsParams2.Width = 1000
                                local success2, textBoundsAsync2 = pcall(textService.GetTextBoundsAsync, textService, getTextBoundsParams2)

                                if success2 then
                                    x2 = textBoundsAsync2.X
                                else
                                    x2 = 0
                                end

                                if not (v150 < ((x + x2) + 16) + 12) then
                                    break
                                end

                                v151 -= 1
                                v152 -= 1
                            end

                            if v143 == count then
                                parent3.TextSize = v151
                                parent4.TextSize = v152
                            end
                        end
                    )

                    if const uiGradient = v45.Fill:FindFirstChildOfClass("UIGradient") then
                        uiGradient.Color = ColorSequence.new(theme.Lighten(textColor3, 0.2), textColor3)
                    end

                    local set = v45.Set
                    local v163 = if v141 and 0 < v141 then v140 / v141 else 1
                    set(v163, v134 < 0)

                    if 0 <= v134 then
                        if v135 < v139 then
                            ui.Pop(v29, 1.4)
                        else
                            parent4.TextColor3 = colors.Gold
                            ui.Tween(parent4, TweenInfo.new(0.5), {TextColor3 = colors.Text})
                        end
                    end

                    v134 = v138
                    v135 = v139
                end
            end

            refreshRank()

            state.AttrChanged:Connect(
                function(a164)
                    --[[
                      line: 385
                      upvalues:
                        refreshRank (copy, index: 1)
                    ]]
                    if a164 == "Trophies" then
                        refreshRank()
                    end
                end
            )

            state.ProfileChanged:Connect(refreshRank)
        end

        local playButton = ui.Button({Name = "Play", Text = "PLAY", TextSize = 46, Style = "Primary", Radius = 16, Size = UDim2.fromOffset(300, 96), AnchorPoint = Vector2.new(1, 1), Icon = ui.Image(ui.Assets.Icons.CrossedArrows, {Size = UDim2.fromOffset(36, 34), ImageColor3 = colors.Text}), Parent = ui2})
        local parent8 = ui.new("TextLabel", {Name = "Sub", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 2), Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.04, Text = "3V3  ·  BEST OF 5", FontFace = fonts.Heavy, TextSize = 15, TextColor3 = colors.TextDim, ui.Corner(UDim.new(0.5, 0)), (ui.Padding(0, 10, 0, 10)), Parent = playButton.Instance})
        ui.Stroke(colors.Stroke, 1, 0.3).Parent = parent8
        local number2 = 2

        pcall(
            function()
                --[[
                  line: 426
                  upvalues:
                    number2 (ref, index: 1)
                ]]
                local Config = require(game:GetService("ReplicatedStorage").Shared.Config)
                number2 = tonumber(Config.FIRST_MATCH_ROUNDS_TO_WIN) or number2
            end
        )

        local parent9 = ui.new("Frame", {Name = "Pad", ZIndex = 4, Size = UDim2.fromScale(1, 1), Parent = playButton.Face})
        ui.PadActionCap("Play", {Height = 28, ZIndex = 4, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Parent = parent9})
        local v170 = {["3v3"] = "3V3", ["2v2"] = "2V2", ["1v1"] = "1V1", gungame = "GUN GAME"}
        local text = "3V3  ·  1V1"
        local v172 = {["3v3"] = {matchHumans = 6}, ["1v1"] = {matchHumans = 2}, gungame = {matchHumans = 6}}

        pcall(
            function()
                --[[
                  line: 445
                  upvalues:
                    v172 (ref,  index: 1)
                    v170 (copy, index: 2)
                    text (ref,  index: 3)
                ]]
                local Config = require(game:GetService("ReplicatedStorage").Shared.Config)

                if type(Config.MODES) == "table" then
                    v172 = Config.MODES
                end

                if type(Config.MENU_MODES) == "table" then
                    local parts = {}

                    for _, menuMode in Config.MENU_MODES do
                        table.insert(parts, (v170[menuMode] or string.upper((tostring(menuMode)))))
                    end

                    text = table.concat(parts, "  ·  ")
                end
            end
        )

        do
            local function refreshPlaySub()
                --[[
                  name: refreshPlaySub
                  line: 458
                  upvalues:
                    state (copy, index: 1)
                    number2 (ref,  index: 2)
                    parent8 (copy, index: 3)
                    text (ref,  index: 4)
                ]]
                local v178
                local profile = state.Profile
                local v180 = state.HasProfile
                    and type(profile) == "table"
                    and type(profile.stats) == "table"
                    and profile.stats.matches == 0

                if v180 then
                    v178 = number2
                else
                    v178 = state.DEFAULT_ROUNDS_TO_WIN
                end

                parent8.Text = if state.Get("Duel") == true then text else string.format("3V3  ·  BEST OF %d", (v178 * 2) - 1)
            end

            refreshPlaySub()
            state.ProfileChanged:Connect(refreshPlaySub)

            state.AttrChanged:Connect(
                function(a181)
                    --[[
                      line: 466
                      upvalues:
                        refreshPlaySub (copy, index: 1)
                    ]]
                    if a181 == "Duel" then
                        refreshPlaySub()
                    end
                end
            )
        end

        local button = ui.Button
        local v183 = {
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
                  line: 482
                  upvalues:
                    a7 (copy, index: 1)
                ]]
                a7.MenuManager.Toggle("Loadout")
            end)
        }
        local v184 = button(v183)

        do
            local v185 = ui.PadCap(Enum.KeyCode.DPadLeft, {Height = 24, ZIndex = 4, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = v184.Face})

            local function placeLoadoutPad()
                --[[
                  name: placeLoadoutPad
                  line: 489
                  upvalues:
                    ui (copy, index: 1)
                    v185 (copy, index: 2)
                ]]
                if ui.Compact then
                    v185.AnchorPoint = Vector2.new(0.5, 0.5)
                    v185.Position = UDim2.new(1, -6, 0, 6)

                    return
                end

                v185.AnchorPoint = Vector2.new(1, 0.5)
                v185.Position = UDim2.new(1, -10, 0.5, 0)
            end

            placeLoadoutPad()
            ui.LayoutChanged:Connect(placeLoadoutPad)
        end

        do
            local label = v184.Label
            label.RichText = true
            label.LineHeight = 0.92
            label.AutoLocalize = false
            local loc = a7.Loc

            local function refreshLoadoutLabel()
                --[[
                  name: refreshLoadoutLabel
                  line: 507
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

        local topbarSettings = (function()
            --[[
              line: 528
              upvalues:
                a7 (copy, index: 1)
                ui (copy, index: 2)
                theme (copy, index: 3)
                Signal (copy, index: 4)
                fonts (copy, index: 5)
                tweenService (copy, index: 6)
            ]]
            local guiService = game:GetService("GuiService")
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
            local ui2 = ui.new("Frame", {Name = "State", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = settings})
            local ui3 = ui.new("TextLabel", {Name = "Icon", Text = "gear", AutoLocalize = false, TextSize = 24, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(24, 24), FontFace = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Regular), TextColor3 = Color3.fromRGB(247, 247, 248), Parent = settings})

            task.delay(
                3,
                function()
                    --[[
                      line: 571
                      upvalues:
                        ui3 (copy, index: 1)
                        ui (copy, index: 2)
                        settings (copy, index: 3)
                    ]]
                    local x = ui3.TextBounds.X

                    if x < 1 or 32 < x then
                        ui3.Visible = false
                        ui.Icon("gear", 24, Color3.fromRGB(247, 247, 248), {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), HoleColor = Color3.fromRGB(18, 18, 21), Parent = settings})
                    end
                end
            )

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
            local ui4 = ui.new("Frame", {Name = "State", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = news})
            ui.Glyph("megaphone", 24, Color3.fromRGB(247, 247, 248), {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = news})
            local v201 = false
            local v202 = false
            local v203 = true
            local history = Instance.new("TextButton")
            history.Name = "History"
            history.Text = ""
            history.AutoButtonColor = false
            history.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            history.BackgroundTransparency = 0.08
            history.Size = UDim2.fromOffset(44, 44)
            history.Visible = not ui.Compact
            history.Parent = trTopbarSettings
            ui.Corner(theme.Radius.Pill).Parent = history
            local ui5 = ui.new("Frame", {Name = "State", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = history})
            ui.Glyph("clock", 24, Color3.fromRGB(247, 247, 248), {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = history})
            local v206 = false
            local v207 = false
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
            local ui6 = ui.new("Frame", {Name = "State", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = customHost})
            ui.Glyph("crown", 24, Color3.fromRGB(247, 247, 248), {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = customHost})
            ui.ActionCap("CustomMenu", {Height = 17, TextSize = 11, Transparency = 0.05, ZIndex = 3, Gamepad = Enum.KeyCode.DPadDown, Color = Color3.fromRGB(18, 18, 21), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 5, 1, 1), Parent = customHost})
            local hostActivated = Signal.new()
            local v211 = false
            local v212 = false
            local v213 = false
            local v214 = false
            local v215 = {}
            local userInputService = game:GetService("UserInputService")

            local function paint()
                --[[
                  name: paint
                  line: 676
                  upvalues:
                    userInputService (copy, index: 1)
                    v211 (ref,  index: 2)
                    v212 (ref,  index: 3)
                    v213 (ref,  index: 4)
                    v214 (ref,  index: 5)
                    v201 (ref,  index: 6)
                    v202 (ref,  index: 7)
                    v206 (ref,  index: 8)
                    v207 (ref,  index: 9)
                    a7 (copy, index: 10)
                    ui2 (copy, index: 11)
                    ui6 (copy, index: 12)
                    ui4 (copy, index: 13)
                    ui5 (copy, index: 14)
                ]]
                if userInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
                    v211 = false
                    v212 = false
                    v213 = false
                    v214 = false
                    v201 = false
                    v202 = false
                    v206 = false
                    v207 = false
                end

                local isOpen = a7.MenuManager.IsOpen("Settings")
                ui2.BackgroundTransparency = v212 and 0.8 or v211 and 0.9 or isOpen and 0.9 or 1
                local isOpen2 = a7.MenuManager.IsOpen("CustomHost")
                ui6.BackgroundTransparency = v214 and 0.8 or v213 and 0.9 or isOpen2 and 0.9 or 1
                ui4.BackgroundTransparency = v202 and 0.8 or v201 and 0.9 or 1
                local backgroundTransparency = v207 and 0.8
                    or v206 and 0.9
                    or a7.MenuManager.IsOpen("History") and 0.9
                    or 1
                ui5.BackgroundTransparency = backgroundTransparency
            end

            userInputService:GetPropertyChangedSignal("MouseBehavior"):Connect(paint)

            local function place()
                --[[
                  name: place
                  line: 692
                  upvalues:
                    guiService (copy, index: 1)
                    settings (copy, index: 2)
                    news (copy, index: 3)
                    history (copy, index: 4)
                    customHost (copy, index: 5)
                    ui (copy, index: 6)
                ]]
                local v222
                local topbarInset = guiService.TopbarInset
                local height = topbarInset.Height
                local clampedValue = math.clamp(height - 14, 28, 44)
                settings.Size = UDim2.fromOffset(clampedValue, clampedValue)
                settings.Position = UDim2.fromOffset(topbarInset.Min.X + 8, (math.max(0, (height - 2) - clampedValue)))
                local v226 = (topbarInset.Min.X + 8) + clampedValue + 12
                news.Size = UDim2.fromOffset(clampedValue, clampedValue)
                news.Position = UDim2.fromOffset(v226, (math.max(0, (height - 2) - clampedValue)))

                if news.Visible then
                    v226 += clampedValue + 12
                end

                history.Size = UDim2.fromOffset(clampedValue, clampedValue)
                history.Position = UDim2.fromOffset(v226, (math.max(0, (height - 2) - clampedValue)))

                if history.Visible then
                    v226 += clampedValue + 12
                end

                customHost.Size = UDim2.fromOffset(clampedValue, clampedValue)
                customHost.Position = UDim2.fromOffset(v226, (math.max(0, (height - 2) - clampedValue)))
                local v227 = clampedValue + 8

                if news.Visible then
                    v222 = clampedValue + 12
                else
                    v222 = 0
                end

                local v228 = v227 + v222
                local v229 = not history.Visible and 0 or clampedValue + 12
                local v230 = v228 + v229
                local v231 = not customHost.Visible and 0 or clampedValue + 12
                local topbarReserved = v230 + v231

                if ui.TopbarReserved ~= topbarReserved then
                    ui.TopbarReserved = topbarReserved
                    ui.TopInsetChanged:Fire()
                end
            end

            place()
            guiService:GetPropertyChangedSignal("TopbarInset"):Connect(place)

            ui.LayoutChanged:Connect(
                function()
                    --[[
                      line: 721
                      upvalues:
                        v203 (ref,  index: 1)
                        ui (copy, index: 2)
                        history (copy, index: 3)
                        place (copy, index: 4)
                    ]]
                    local visible = v203 and not ui.Compact

                    if history.Visible ~= visible then
                        history.Visible = visible
                        place()
                    end
                end
            )

            local instance = ui.new("TextLabel", {Name = "Text", TextSize = 14, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.SemiBold, TextColor3 = Color3.fromRGB(247, 247, 248)})
            local newUi = ui.new
            local v236 = ui.Corner(theme.Radius.Pill)
            local v237 = ui.new
            local v238 = {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}
            local instance2 = newUi("Frame", {Name = "Tooltip", AnchorPoint = Vector2.new(0.5, 0), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 30), BackgroundColor3 = Color3.fromRGB(18, 18, 21), BackgroundTransparency = 0.08, Visible = false, ZIndex = 10, v236, v237("UIPadding", v238), instance, Parent = trTopbarSettings})
            instance.ZIndex = 11
            local v240 = {}
            local v241 = nil
            local v242 = false
            v237 = 0

            local function hideTip(a244)
                --[[
                  name: hideTip
                  line: 760
                  upvalues:
                    v241 (ref,  index: 1)
                    v237 (ref,  index: 2)
                    v242 (ref,  index: 3)
                    instance2 (copy, index: 4)
                ]]
                if a244 and v241 ~= a244 then
                    return
                end

                v237 += 1
                v241 = nil
                v242 = false
                instance2.Visible = false
            end

            local function showTip(key, a247: number, a248)
                --[[
                  name: showTip
                  line: 768
                  upvalues:
                    v237 (ref,  index: 1)
                    v241 (ref,  index: 2)
                    v242 (ref,  index: 3)
                    trTopbarSettings (copy, index: 4)
                    instance (copy, index: 5)
                    v240 (copy, index: 6)
                    instance2 (copy, index: 7)
                    tweenService (copy, index: 8)
                ]]
                v237 += 1
                local v249 = v237
                local v250 = a248 == true
                v241 = key
                v242 = v250

                task.delay(
                    a247,
                    function()
                        --[[
                          line: 772
                          upvalues:
                            v249 (copy, index: 1)
                            v237 (ref,  index: 2)
                            key (copy, index: 3)
                            trTopbarSettings (copy, index: 4)
                            instance (copy, index: 5)
                            v240 (copy, index: 6)
                            instance2 (copy, index: 7)
                            tweenService (copy, index: 8)
                        ]]
                        if v249 ~= v237 or not key.Visible or not trTopbarSettings.Enabled then
                            return
                        end

                        instance.Text = v240[key]
                        local v251 = key.Position.X.Offset + key.Size.X.Offset / 2
                        local v252 = key.Position.Y.Offset + key.Size.Y.Offset + 8
                        instance2.Position = UDim2.fromOffset(v251, v252 - 4)
                        instance2.BackgroundTransparency = 1
                        instance.TextTransparency = 1
                        instance2.Visible = true
                        local tweenInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                        local propertyTable = {BackgroundTransparency = 0.08, Position = UDim2.fromOffset(v251, v252)}
                        tweenService:Create(instance2, tweenInfo, propertyTable):Play()
                        tweenService:Create(instance, tweenInfo, {TextTransparency = 0}):Play()
                    end
                )
            end

            local function tooltip(textButton: TextButton, value: string)
                --[[
                  name: tooltip
                  line: 787
                  upvalues:
                    v240 (copy, index: 1)
                    ui (copy, index: 2)
                    userInputService (copy, index: 3)
                    v237 (ref,  index: 4)
                    v241 (ref,  index: 5)
                    v242 (ref,  index: 6)
                    trTopbarSettings (copy, index: 7)
                    instance (copy, index: 8)
                    instance2 (copy, index: 9)
                    tweenService (copy, index: 10)
                ]]
                v240[textButton] = value

                textButton.MouseEnter:Connect(
                    function()
                        --[[
                          line: 789
                          upvalues:
                            ui (copy, index: 1)
                            userInputService (copy, index: 2)
                            textButton (copy, index: 3)
                            v237 (ref,  index: 4)
                            v241 (ref,  index: 5)
                            v242 (ref,  index: 6)
                            trTopbarSettings (copy, index: 7)
                            instance (copy, index: 8)
                            v240 (copy, index: 9)
                            instance2 (copy, index: 10)
                            tweenService (copy, index: 11)
                        ]]
                        if ui.Touch or userInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
                            return
                        end

                        local textButton2 = textButton
                        v237 += 1
                        local v259 = v237
                        v241 = textButton2
                        v242 = false

                        task.delay(
                            0.3,
                            function()
                                --[[
                                  line: 772
                                  upvalues:
                                    v259 (copy, index: 1)
                                    v237 (ref,  index: 2)
                                    textButton2 (copy, index: 3)
                                    trTopbarSettings (copy, index: 4)
                                    instance (copy, index: 5)
                                    v240 (copy, index: 6)
                                    instance2 (copy, index: 7)
                                    tweenService (copy, index: 8)
                                ]]
                                if v259 ~= v237 or not textButton2.Visible or not trTopbarSettings.Enabled then
                                    return
                                end

                                instance.Text = v240[textButton2]
                                local v260 = textButton2.Position.X.Offset + textButton2.Size.X.Offset / 2
                                local v261 = textButton2.Position.Y.Offset + textButton2.Size.Y.Offset + 8
                                instance2.Position = UDim2.fromOffset(v260, v261 - 4)
                                instance2.BackgroundTransparency = 1
                                instance.TextTransparency = 1
                                instance2.Visible = true
                                local tweenInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                local propertyTable = {BackgroundTransparency = 0.08, Position = UDim2.fromOffset(v260, v261)}
                                tweenService:Create(instance2, tweenInfo, propertyTable):Play()
                                tweenService:Create(instance, tweenInfo, {TextTransparency = 0}):Play()
                            end
                        )
                    end
                )

                textButton.MouseLeave:Connect(
                    function()
                        --[[
                          line: 795
                          upvalues:
                            textButton (copy, index: 1)
                            v241 (ref,  index: 2)
                            v237 (ref,  index: 3)
                            v242 (ref,  index: 4)
                            instance2 (copy, index: 5)
                        ]]
                        local textButton2 = textButton

                        if textButton2 and v241 ~= textButton2 then
                            return
                        end

                        v237 += 1
                        v241 = nil
                        v242 = false
                        instance2.Visible = false
                    end
                )

                textButton.MouseButton1Down:Connect(
                    function()
                        --[[
                          line: 798
                          upvalues:
                            v237 (ref,  index: 1)
                            v241 (ref,  index: 2)
                            v242 (ref,  index: 3)
                            instance2 (copy, index: 4)
                        ]]
                        v237 += 1
                        v241 = nil
                        v242 = false
                        instance2.Visible = false
                    end
                )

                textButton.Activated:Connect(
                    function()
                        --[[
                          line: 801
                          upvalues:
                            v237 (ref,  index: 1)
                            v241 (ref,  index: 2)
                            v242 (ref,  index: 3)
                            instance2 (copy, index: 4)
                        ]]
                        v237 += 1
                        v241 = nil
                        v242 = false
                        instance2.Visible = false
                    end
                )

                textButton:GetPropertyChangedSignal("Visible"):Connect(
                    function()
                        --[[
                          line: 804
                          upvalues:
                            textButton (copy, index: 1)
                            v241 (ref,  index: 2)
                            v237 (ref,  index: 3)
                            v242 (ref,  index: 4)
                            instance2 (copy, index: 5)
                        ]]
                        if not textButton.Visible then
                            local textButton2 = textButton

                            if textButton2 and v241 ~= textButton2 then
                                return
                            end

                            v237 += 1
                            v241 = nil
                            v242 = false
                            instance2.Visible = false
                        end
                    end
                )
            end

            tooltip(settings, "Settings")
            tooltip(news, "What's New")
            tooltip(history, "Match History")
            tooltip(customHost, "Host Menu")

            guiService:GetPropertyChangedSignal("SelectedObject"):Connect(
                function()
                    --[[
                      line: 814
                      upvalues:
                        guiService (copy, index: 1)
                        v240 (copy, index: 2)
                        v237 (ref,  index: 3)
                        v241 (ref,  index: 4)
                        v242 (ref,  index: 5)
                        trTopbarSettings (copy, index: 6)
                        instance (copy, index: 7)
                        instance2 (copy, index: 8)
                        tweenService (copy, index: 9)
                    ]]
                    local selectedObject = guiService.SelectedObject

                    if selectedObject and v240[selectedObject] then
                        v237 += 1
                        local v267 = v237
                        v241 = selectedObject
                        v242 = true

                        task.delay(
                            0.1,
                            function()
                                --[[
                                  line: 772
                                  upvalues:
                                    v267 (copy, index: 1)
                                    v237 (ref,  index: 2)
                                    selectedObject (copy, index: 3)
                                    trTopbarSettings (copy, index: 4)
                                    instance (copy, index: 5)
                                    v240 (copy, index: 6)
                                    instance2 (copy, index: 7)
                                    tweenService (copy, index: 8)
                                ]]
                                if v267 ~= v237 or not selectedObject.Visible or not trTopbarSettings.Enabled then
                                    return
                                end

                                instance.Text = v240[selectedObject]
                                local v268 = selectedObject.Position.X.Offset + selectedObject.Size.X.Offset / 2
                                local v269 = selectedObject.Position.Y.Offset + selectedObject.Size.Y.Offset + 8
                                instance2.Position = UDim2.fromOffset(v268, v269 - 4)
                                instance2.BackgroundTransparency = 1
                                instance.TextTransparency = 1
                                instance2.Visible = true
                                local tweenInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                local propertyTable = {BackgroundTransparency = 0.08, Position = UDim2.fromOffset(v268, v269)}
                                tweenService:Create(instance2, tweenInfo, propertyTable):Play()
                                tweenService:Create(instance, tweenInfo, {TextTransparency = 0}):Play()
                            end
                        )

                        return
                    end

                    if v242 then
                        v237 += 1
                        v241 = nil
                        v242 = false
                        instance2.Visible = false
                    end
                end
            )

            userInputService:GetPropertyChangedSignal("MouseBehavior"):Connect(
                function()
                    --[[
                      line: 822
                      upvalues:
                        userInputService (copy, index: 1)
                        v237 (ref,  index: 2)
                        v241 (ref,  index: 3)
                        v242 (ref,  index: 4)
                        instance2 (copy, index: 5)
                    ]]
                    if userInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
                        v237 += 1
                        v241 = nil
                        v242 = false
                        instance2.Visible = false
                    end
                end
            )

            a7.MenuManager.Changed:Connect(
                function()
                    --[[
                      line: 827
                      upvalues:
                        v237 (ref,  index: 1)
                        v241 (ref,  index: 2)
                        v242 (ref,  index: 3)
                        instance2 (copy, index: 4)
                    ]]
                    v237 += 1
                    v241 = nil
                    v242 = false
                    instance2.Visible = false
                end
            )

            settings.MouseEnter:Connect(
                function()
                    --[[
                      line: 831
                      upvalues:
                        v211 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v211 = true
                    paint()
                end
            )

            settings.MouseLeave:Connect(
                function()
                    --[[
                      line: 835
                      upvalues:
                        v211 (ref,  index: 1)
                        v212 (ref,  index: 2)
                        paint (copy, index: 3)
                    ]]
                    v211 = false
                    v212 = false
                    paint()
                end
            )

            settings.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 839
                      upvalues:
                        v212 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v212 = true
                    paint()
                end
            )

            settings.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 843
                      upvalues:
                        v212 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v212 = false
                    paint()
                end
            )

            settings.Activated:Connect(
                function()
                    --[[
                      line: 847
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
                      line: 851
                      upvalues:
                        v201 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v201 = true
                    paint()
                end
            )

            news.MouseLeave:Connect(
                function()
                    --[[
                      line: 855
                      upvalues:
                        v201 (ref,  index: 1)
                        v202 (ref,  index: 2)
                        paint (copy, index: 3)
                    ]]
                    v201 = false
                    v202 = false
                    paint()
                end
            )

            news.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 859
                      upvalues:
                        v202 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v202 = true
                    paint()
                end
            )

            news.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 863
                      upvalues:
                        v202 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v202 = false
                    paint()
                end
            )

            news.Activated:Connect(
                function()
                    --[[
                      line: 867
                      upvalues:
                        a7 (copy, index: 1)
                    ]]
                    a7.Sounds.Play("Click")
                    a7.MenuManager.Open("News")
                end
            )

            history.MouseEnter:Connect(
                function()
                    --[[
                      line: 873
                      upvalues:
                        v206 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v206 = true
                    paint()
                end
            )

            history.MouseLeave:Connect(
                function()
                    --[[
                      line: 877
                      upvalues:
                        v206 (ref,  index: 1)
                        v207 (ref,  index: 2)
                        paint (copy, index: 3)
                    ]]
                    v206 = false
                    v207 = false
                    paint()
                end
            )

            history.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 881
                      upvalues:
                        v207 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v207 = true
                    paint()
                end
            )

            history.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 885
                      upvalues:
                        v207 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v207 = false
                    paint()
                end
            )

            history.Activated:Connect(
                function()
                    --[[
                      line: 889
                      upvalues:
                        a7 (copy, index: 1)
                    ]]
                    a7.Sounds.Play("Click")
                    a7.MenuManager.Toggle("History")
                end
            )

            customHost.MouseEnter:Connect(
                function()
                    --[[
                      line: 893
                      upvalues:
                        v213 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v213 = true
                    paint()
                end
            )

            customHost.MouseLeave:Connect(
                function()
                    --[[
                      line: 897
                      upvalues:
                        v213 (ref,  index: 1)
                        v214 (ref,  index: 2)
                        paint (copy, index: 3)
                    ]]
                    v213 = false
                    v214 = false
                    paint()
                end
            )

            customHost.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 901
                      upvalues:
                        v214 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v214 = true
                    paint()
                end
            )

            customHost.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 905
                      upvalues:
                        v214 (ref,  index: 1)
                        paint (copy, index: 2)
                    ]]
                    v214 = false
                    paint()
                end
            )

            customHost.Activated:Connect(
                function()
                    --[[
                      line: 909
                      upvalues:
                        a7 (copy, index: 1)
                        hostActivated (copy, index: 2)
                    ]]
                    a7.Sounds.Play("Click")
                    hostActivated:Fire()
                end
            )

            a7.MenuManager.Changed:Connect(paint)

            return {
                Button = settings,
                HostButton = customHost,
                HostActivated = hostActivated,
                SetHostVisible = (function(hostVisible: boolean)
                    --[[
                      name: SetHostVisible
                      line: 919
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
                      line: 930
                      upvalues:
                        v203 (ref,  index: 1)
                        ui (copy, index: 2)
                        news (copy, index: 3)
                        history (copy, index: 4)
                        place (copy, index: 5)
                    ]]
                    v203 = newsVisible
                    local visible = newsVisible and not ui.Compact

                    if news.Visible ~= newsVisible or history.Visible ~= visible then
                        news.Visible = newsVisible
                        history.Visible = visible
                        place()
                    end
                end),
                Last = (function()
                    --[[
                      name: Last
                      line: 942
                      upvalues:
                        customHost (copy, index: 1)
                        history (copy, index: 2)
                        news (copy, index: 3)
                        settings (copy, index: 4)
                    ]]
                    if customHost.Visible then
                        return customHost
                    end

                    if history.Visible then
                        return history
                    end

                    if news.Visible then
                        return news
                    end

                    return settings
                end),
                SetHidden = (function(key, a276)
                    --[[
                      name: SetHidden
                      line: 946
                      upvalues:
                        v215 (copy, index: 1)
                        trTopbarSettings (copy, index: 2)
                    ]]
                    v215[key] = a276 and true or nil
                    local enabled = next(v215) == nil
                    trTopbarSettings.Enabled = enabled
                end)
            }
        end)()
        a7.TopbarSettings = topbarSettings
        local parent10 = ui.Panel({Name = "TrainingBanner", BackgroundTransparency = 0.15, Visible = false, AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(440, 64), Trim = colors.Accent, Parent = ui2})
        local v279 = ui.Image(ui.Assets.Icons.Sword, {Name = "Icon", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 18, 0.5, 2), Size = UDim2.fromOffset(34, 34), ImageColor3 = colors.Accent, Parent = parent10})
        local parent11 = ui.new("TextLabel", {Name = "Title", Text = "TRAINING", TextSize = 28, Position = UDim2.fromOffset(66, 8), Size = UDim2.new(1, -82, 0, 30), FontFace = fonts.Display, TextColor3 = colors.Accent, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent10})
        ui.TextStroke(colors.Void, 2, 0.2).Parent = parent11
        local ui4 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 15, Position = UDim2.fromOffset(66, 38), Size = UDim2.new(1, -82, 0, 18), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent10})
        local parent12 = ui.Panel({Name = "Matchmaking", BackgroundTransparency = 0.06, StrokeTransparency = 0.3, StrokeThickness = 2, Visible = false, Size = UDim2.fromOffset(300, 96), Radius = UDim.new(0, 16), StrokeColor = colors.Accent, Parent = ui2})
        local uiGradient = parent12:FindFirstChildOfClass("UIGradient")
        local uiStroke = parent12:FindFirstChildOfClass("UIStroke")
        local ui5 = ui.new("TextLabel", {Name = "Title", Text = "FINDING MATCH", TextSize = 24, Position = UDim2.fromOffset(18, 12), Size = UDim2.new(1, -120, 0, 28), FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent12})
        local ui6 = ui.new("TextLabel", {Name = "Timer", Text = "0:00", TextSize = 30, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 9), Size = UDim2.fromOffset(96, 34), FontFace = fonts.Display, TextColor3 = colors.Accent, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent12})
        local ui7 = ui.new("TextLabel", {Name = "Found", Text = "MATCH FOUND", TextSize = 36, Visible = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, -24, 0, 40), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent12})
        local parent13 = ui.new("Frame", {Name = "Seats", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 18, 1, -20), Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent12})
        local backgroundColor3 = Color3.fromRGB(58, 63, 78)
        local v290 = {}
        local v291 = {}

        for layoutOrder = 1, 6 do
            v290[layoutOrder] = ui.new("Frame", {BackgroundTransparency = 1, Name = "Seat" .. layoutOrder, Size = UDim2.fromOffset(16, 16), LayoutOrder = layoutOrder, Parent = parent13})
            v291[layoutOrder] = ui.new("Frame", {Name = "Dot", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = backgroundColor3, (ui.Corner(theme.Radius.Pill)), Parent = v290[layoutOrder]})
        end

        local v293 = ui.Pill("1V1", colors.Accent, {Name = "Mode", Height = 22, TextSize = 15, LayoutOrder = 7, PadX = 9, Parent = parent13})
        v293.Visible = false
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
        local ui8 = ui.new("TextLabel", {Name = "Text", AutoLocalize = false, RichText = true, Text = "", TextSize = 13, LayoutOrder = 2, ZIndex = 8, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent14})
        local ui9 = ui.new("TextLabel", {Name = "Count", Text = "1/6 PLAYERS", TextSize = 18, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -18, 1, -16), Size = UDim2.fromOffset(140, 24), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent12})
        local parent15 = ui.new("Frame", {Name = "Scan", ClipsDescendants = true, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -5), Size = UDim2.new(1, -32, 0, 3), Parent = parent12})
        local instance = ui.new("Frame", {Name = "Bar", BackgroundColor3 = colors.Accent, Size = UDim2.fromScale(0.3, 1), Position = UDim2.fromScale(-0.3, 0), (ui.Corner(theme.Radius.Pill)), Parent = parent15})
        local v301 = ui.Button({Name = "Cancel", Text = "CANCEL", TextSize = 22, Style = "Dark", Visible = false, Sound = false, Size = UDim2.fromOffset(300, 54), Icon = ui.Icon("cross", 18, colors.TextDim), Parent = ui2})
        local parent16 = ui.new("Frame", {Name = "Pad", ZIndex = 4, Size = UDim2.fromScale(1, 1), Parent = v301.Face})
        ui.PadActionCap("Play", {Height = 24, ZIndex = 4, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = parent16})
        local v303 = {}
        local v304 = {}
        local vector2 = Vector2.zero
        local tweenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        local function homeRect(a308, a309, a310: number, a311)
            --[[
              name: homeRect
              line: 1165
            ]]
            local v312 = a308.AbsoluteSize / a310
            local v313 = (a309.X.Scale * a311.X) + a309.X.Offset - a308.AnchorPoint.X * v312.X
            local v314 = (a309.Y.Scale * a311.Y) + a309.Y.Offset - a308.AnchorPoint.Y * v312.Y

            return Rect.new(v313, v314, v313 + v312.X, v314 + v312.Y)
        end

        local function computeShift()
            --[[
              name: computeShift
              line: 1172
              upvalues:
                ui (copy, index: 1)
                ui2 (copy, index: 2)
                v303 (copy, index: 3)
                homeRect (copy, index: 4)
                playButton (copy, index: 5)
                parent12 (copy, index: 6)
                v301 (copy, index: 7)
            ]]
            local v316 = ui.ChatRectIn(ui2)

            if not v316 or not ui2.Visible or ui.Compact then
                return Vector2.zero
            end

            local v317
            local v318 = math.max(ui.Scale, 0.01)
            local v319 = ui2.AbsoluteSize / v318
            local v320

            for v321, v322 in v303 do
                if v321.Visible then
                    if not v321.Parent then
                        continue
                    end

                    v320 = homeRect(v321, v322, v318, v319)

                    if v317 then
                        v317 = Rect.new(math.min(v317.Min.X, v320.Min.X), math.min(v317.Min.Y, v320.Min.Y), math.max(v317.Max.X, v320.Max.X), (math.max(v317.Max.Y, v320.Max.Y)))
                    else
                        v317 = v320
                    end
                end
            end

            if not v317 then
                return Vector2.zero
            end

            if not (v316.Max.X + 12 <= v317.Min.X) then
                local x = v316.Min.X

                if not (v317.Max.X + 12 <= x) and not (v316.Max.Y + 12 <= v317.Min.Y) then
                    local y = v316.Min.Y

                    if not (v317.Max.Y + 12 <= y) then
                        local v325
                        local v326 = v319.X - 16
                        v325 = v326

                        for _, v328 in {playButton.Instance, parent12, v301.Instance} do
                            if v328.Visible then
                                v325 = math.min(v325, ((v328.AbsolutePosition.X - ui2.AbsolutePosition.X) / v318) - 12)
                            end
                        end

                        local x2 = v316.Max.X + 12 - v317.Min.X

                        if v317.Max.X + x2 <= v325 then
                            return Vector2.new(x2, 0)
                        end

                        local v330 = if ui.Touch then v319.Y * 0.62 else v319.Y - 16
                        local y2 = v316.Max.Y + 12 - v317.Min.Y

                        if v317.Max.Y + y2 <= v330 then
                            return Vector2.new(0, y2)
                        end

                        return Vector2.new(math.max(0, v325 - v317.Max.X), 0)
                    end
                end
            end

            return Vector2.zero
        end

        local function applyShift(a333)
            --[[
              name: applyShift
              line: 1215
              upvalues:
                v303 (copy, index: 1)
                vector2 (ref,  index: 2)
                v304 (copy, index: 3)
                ui2 (copy, index: 4)
                tweenService (copy, index: 5)
                tweenInfo (copy, index: 6)
            ]]
            for instance, v335 in v303 do
                local position = v335 + UDim2.fromOffset(vector2.X, vector2.Y)

                if const v337 = v304[instance] then
                    v337:Cancel()
                    v304[instance] = nil
                end

                if not a333 or not instance.Visible or not ui2.Visible then
                    instance.Position = position
                else
                    local tween = tweenService:Create(instance, tweenInfo, {Position = position})
                    v304[instance] = tween
                    tween:Play()
                end
            end
        end

        do
            local function redodge(a340)
                --[[
                  name: redodge
                  line: 1233
                  upvalues:
                    computeShift (copy, index: 1)
                    vector2 (ref,  index: 2)
                    applyShift (copy, index: 3)
                ]]
                local vector22 = computeShift()

                if 1 < (vector22 - vector2).Magnitude then
                    vector2 = vector22
                    applyShift(a340)
                end
            end
        end

        local isBusy = false

        local function queueRedodge()
            --[[
              name: queueRedodge
              line: 1242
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
                      line: 1247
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

        local function place(key, value)
            --[[
              name: place
              line: 1254
              upvalues:
                v303 (copy, index: 1)
                v304 (copy, index: 2)
                vector2 (ref,  index: 3)
                isBusy (ref,  index: 4)
                computeShift (copy, index: 5)
                applyShift (copy, index: 6)
            ]]
            v303[key] = value

            if const v348 = v304[key] then
                v348:Cancel()
                v304[key] = nil
            end

            key.Position = value + UDim2.fromOffset(vector2.X, vector2.Y)

            if isBusy then
                return
            end

            isBusy = true

            task.defer(
                function()
                    --[[
                      line: 1247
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

        local v350 = nil
        local rowChanged = Signal.new()

        local function phoneRow()
            --[[
              name: phoneRow
              line: 1278
              upvalues:
                ui (copy, index: 1)
                ui2 (copy, index: 2)
                topbarSettings (copy, index: 3)
                guiService (copy, index: 4)
            ]]
            local v353, v354, v355
            local v356 = math.max(ui.Scale, 0.01)
            local v357 = ui2.AbsoluteSize / v356
            local absolutePosition = ui2.AbsolutePosition
            local v359 = topbarSettings.Last()
            local firstAncestorOfClass = v359:FindFirstAncestorOfClass("ScreenGui")

            if ui.DebugDevice or not firstAncestorOfClass or v359.AbsoluteSize.X < 1 then
                local v361 = ui.TopInset() - 4
                local button = topbarSettings.Button
                local v363 = if v359 ~= button and 0 < v359.AbsoluteSize.X and 0 < button.AbsoluteSize.X then math.max(0, v359.AbsolutePosition.X + v359.AbsoluteSize.X - (button.AbsolutePosition.X + button.AbsoluteSize.X)) / v356 else 0
                v353 = math.floor((v361 * 6) + v363)
                v354 = math.floor(v361 / 2)
                v355 = v357.X - 16
            else
                v353 = (v359.AbsolutePosition.X + v359.AbsoluteSize.X - absolutePosition.X) / v356 + 10
                v354 = (v359.AbsolutePosition.Y + (v359.AbsoluteSize.Y / 2) - absolutePosition.Y) / v356
                local topbarInset = guiService.TopbarInset
                v355 = if 0 < topbarInset.Width then (firstAncestorOfClass.AbsolutePosition.X + topbarInset.Max.X - absolutePosition.X) / v356 - 8 else v357.X - 16
            end

            local x = math.floor(v353)
            local y = math.floor((math.max(v354, 38)))
            local v367 = math.min(v355, v357.X - 16) - x - 30
            local clampedValue = math.clamp(((v367 - 280) - 124) / 440, 0.62, 1)
            local loadoutW = math.floor(clampedValue * 196)
            local cardW = math.floor(clampedValue * 244)
            local chipW = math.floor((math.clamp(((v367 - 124) - loadoutW) - cardW, 232, 280)))
            local loadoutX = x + chipW + 10
            local restoreX = math.max(x, (math.min(loadoutX, ((((v357.X - 16) - 272) - 44) - 10) - 254)))

            return {h = 72, shopW = 124, restoreW = 254, x = x, y = y, chipW = chipW, loadoutX = loadoutX, loadoutW = loadoutW, cardX = (loadoutX + loadoutW) + 10, cardW = cardW, shopX = (((loadoutX + loadoutW) + 10) + cardW) + 10, restoreX = restoreX, restoreY = (y + 36) + 8}
        end

        a7.LobbyColumn = {
            Place = place,
            Shift = (function()
                --[[
                  name: Shift
                  line: 1335
                  upvalues:
                    vector2 (ref, index: 1)
                ]]
                return vector2
            end),
            Row = (function()
                --[[
                  name: Row
                  line: 1338
                  upvalues:
                    v350 (ref, index: 1)
                ]]
                return v350
            end),
            RowChanged = rowChanged
        }
        ui.ChatChanged:Connect(queueRedodge)

        ui2:GetPropertyChangedSignal("Visible"):Connect(
            function()
                --[[
                  line: 1344
                  upvalues:
                    computeShift (copy, index: 1)
                    vector2 (ref,  index: 2)
                    v303 (copy, index: 3)
                    v304 (copy, index: 4)
                ]]
                local vector22 = computeShift()

                if 1 < (vector22 - vector2).Magnitude then
                    vector2 = vector22

                    for v375, v376 in v303 do
                        local position = v376 + UDim2.fromOffset(vector2.X, vector2.Y)

                        if const v378 = v304[v375] then
                            v378:Cancel()
                            v304[v375] = nil
                        end

                        v375.Position = position
                    end
                end
            end
        )

        local mode = "idle"

        v10 = function()
            --[[
              line: 1353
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
              line: 1356
              upvalues:
                ui (copy, index: 1)
                phoneRow (copy, index: 2)
                v350 (ref,  index: 3)
                v18 (copy, index: 4)
                v114 (ref,  index: 5)
                layoutChip (copy, index: 6)
                v303 (copy, index: 7)
                v304 (copy, index: 8)
                vector2 (ref,  index: 9)
                isBusy (ref,  index: 10)
                computeShift (copy, index: 11)
                applyShift (copy, index: 12)
                v184 (copy, index: 13)
                playButton (copy, index: 14)
                parent10 (copy, index: 15)
                parent12 (copy, index: 16)
                v10 (ref,  index: 17)
                v301 (copy, index: 18)
                ui5 (copy, index: 19)
                ui6 (copy, index: 20)
                ui7 (copy, index: 21)
                ui9 (copy, index: 22)
                parent13 (copy, index: 23)
                v290 (copy, index: 24)
                mode (ref,  index: 25)
            ]]
            local v381 = ui.TopInset()

            if ui.Compact then
                local v382 = phoneRow()
                v350 = v382
                v18.AnchorPoint = Vector2.new(0, 0.5)
                v18.Size = UDim2.fromOffset(v382.chipW, v382.h)
                v114 = true
                layoutChip(true)
                local v383 = v18
                local udim2 = UDim2.fromOffset(v382.x, v382.y)
                v303[v383] = udim2

                if const v385 = v304[v383] then
                    v385:Cancel()
                    v304[v383] = nil
                end

                v383.Position = udim2 + UDim2.fromOffset(vector2.X, vector2.Y)

                if not isBusy then
                    isBusy = true

                    task.defer(
                        function()
                            --[[
                              line: 1247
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

                v184.Instance.AnchorPoint = Vector2.new(0, 0.5)
                v184.Instance.Size = UDim2.fromOffset(v382.loadoutW, v382.h)
                local instance = v184.Instance
                local udim22 = UDim2.fromOffset(v382.loadoutX, v382.y)
                v303[instance] = udim22

                if const v389 = v304[instance] then
                    v389:Cancel()
                    v304[instance] = nil
                end

                instance.Position = udim22 + UDim2.fromOffset(vector2.X, vector2.Y)

                if not isBusy then
                    isBusy = true

                    task.defer(
                        function()
                            --[[
                              line: 1247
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

                local v391 = math.max(v381, (v382.y + (v382.h / 2)) + 8)
                playButton.Instance.AnchorPoint = Vector2.new(1, 0)
                playButton.Instance.Position = UDim2.new(1, -16, 0, v391)
                playButton.Instance.Size = UDim2.fromOffset(240, 84)
                parent10.Position = UDim2.new(0.5, 0, 0, v381)
                parent12.AnchorPoint = Vector2.new(1, 0)
                parent12.Position = UDim2.new(1, -16, 0, v391)
                parent12.Size = UDim2.fromOffset(v10(), 84)
                v301.Instance.AnchorPoint = Vector2.new(1, 0)
                v301.Instance.Position = UDim2.new(1, -16, 0, v391 + 94)
                v301.Instance.Size = UDim2.fromOffset(272, 52)
                ui5.TextSize = 20
                ui6.TextSize = 26
                ui7.TextSize = 30
                ui9.TextSize = 17
                ui5.Position = UDim2.fromOffset(16, 11)
                ui5.Size = UDim2.new(1, -96, 0, 28)
                ui6.Position = UDim2.new(1, -16, 0, 7)
                ui6.Size = UDim2.fromOffset(76, 34)
                parent13.Position = UDim2.new(0, 16, 1, -18)
                ui9.Position = UDim2.new(1, -16, 1, -14)

                for _, v393 in v290 do
                    v393.Size = UDim2.fromOffset(14, 14)
                end

                parent13:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 5)

                return
            end

            local v394
            v350 = nil
            v18.AnchorPoint = Vector2.new(0, 1)
            v18.Size = UDim2.fromOffset(340, 78)
            v114 = false
            layoutChip(false)
            local v395 = v18
            local udim2 = UDim2.new(0, 24, 1, -24)
            v303[v395] = udim2

            if const v397 = v304[v395] then
                v397:Cancel()
                v304[v395] = nil
            end

            v395.Position = udim2 + UDim2.fromOffset(vector2.X, vector2.Y)

            if not isBusy then
                isBusy = true

                task.defer(
                    function()
                        --[[
                          line: 1247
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

            v184.Instance.AnchorPoint = Vector2.new(0, 1)
            v184.Instance.Size = UDim2.fromOffset(340, 66)
            local instance = v184.Instance
            local v400 = UDim2.new(0, 24, 1, -114)
            v303[instance] = v400

            if const v401 = v304[instance] then
                v401:Cancel()
                v304[instance] = nil
            end

            instance.Position = v400 + UDim2.fromOffset(vector2.X, vector2.Y)

            if not isBusy then
                isBusy = true

                task.defer(
                    function()
                        --[[
                          line: 1247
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
            parent10.Position = UDim2.new(0.5, 0, 0, v381)
            parent12.AnchorPoint = Vector2.new(1, 1)
            v400 = UDim2.new

            if mode ~= "search" then
                v394 = -44
                v394 = v290
            else
                v394 = -104
                v394 = v290
            end

            parent12.Position = v400(1, -28, 1, v394)
            parent12.Size = UDim2.fromOffset(v10(), 96)
            v301.Instance.AnchorPoint = Vector2.new(1, 1)
            v301.Instance.Position = UDim2.new(1, -28, 1, -40)
            v301.Instance.Size = UDim2.fromOffset(300, 54)
            ui5.TextSize = 24
            ui6.TextSize = 30
            ui7.TextSize = 36
            ui9.TextSize = 18
            ui5.Position = UDim2.fromOffset(18, 12)
            ui5.Size = UDim2.new(1, -120, 0, 28)
            ui6.Position = UDim2.new(1, -18, 0, 9)
            ui6.Size = UDim2.fromOffset(96, 34)
            parent13.Position = UDim2.new(0, 18, 1, -20)
            ui9.Position = UDim2.new(1, -18, 1, -16)

            for _, v404 in v394 do
                v404.Size = UDim2.fromOffset(16, 16)
            end

            parent13:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 6)
        end

        do
            local isBusy2 = false

            local function relayout()
                --[[
                  name: relayout
                  line: 1427
                  upvalues:
                    layout (copy, index: 1)
                    rowChanged (copy, index: 2)
                    v350 (ref,  index: 3)
                ]]
                layout()
                rowChanged:Fire(v350)
            end

            local function queueLayout()
                --[[
                  name: queueLayout
                  line: 1431
                  upvalues:
                    isBusy2 (ref,  index: 1)
                    layout (copy, index: 2)
                    rowChanged (copy, index: 3)
                    v350 (ref,  index: 4)
                ]]
                if isBusy2 then
                    return
                end

                isBusy2 = true

                task.defer(
                    function()
                        --[[
                          line: 1436
                          upvalues:
                            isBusy2 (ref,  index: 1)
                            layout (copy, index: 2)
                            rowChanged (copy, index: 3)
                            v350 (ref,  index: 4)
                        ]]
                        isBusy2 = false
                        layout()
                        rowChanged:Fire(v350)
                    end
                )
            end

            layout()
            rowChanged:Fire(v350)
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
            local v408 = state.Level()

            local function refreshProfile()
                --[[
                  name: refreshProfile
                  line: 1458
                  upvalues:
                    state (copy, index: 1)
                    parent7 (copy, index: 2)
                    v408 (ref,  index: 3)
                    ui (copy, index: 4)
                    parent5 (copy, index: 5)
                    a7 (copy, index: 6)
                    numberValue (copy, index: 7)
                    theme (copy, index: 8)
                ]]
                local v410 = state.Level()
                local v411 = state.Xp()
                local v412 = state.XpToNext()
                parent7.Text = "LV " .. tostring(v410)

                if v408 < v410 then
                    ui.Pop(parent5, 1.5)
                    a7.Sounds.Play("LevelUp")
                end

                v408 = v410
                local tween = ui.Tween
                local slow = theme.Tween.Slow
                local v415 = {Value = if 0 < v412 then math.clamp(v411 / v412, 0, 1) else 0}
                tween(numberValue, slow, v415)
            end

            refreshProfile()
            state.ProfileChanged:Connect(refreshProfile)

            state.AttrChanged:Connect(
                function(a416)
                    --[[
                      line: 1472
                      upvalues:
                        refreshProfile (copy, index: 1)
                    ]]
                    if a416 == "Level" or a416 == "XP" then
                        refreshProfile()
                    end
                end
            )
        end

        local v417 = {}
        local localQueued = false
        local v419 = "3v3"
        local v420 = 0
        local timestamp = 0
        local cancelling = false
        local timestamp2 = 0
        local v424 = false

        do
            local function attrQueued()
                --[[
                  name: attrQueued
                  line: 1491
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
                  line: 1494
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

                local v427 = state.Get("Queued") == true

                if not v427 and not localQueued then
                    return "idle"
                end

                return "search"
            end
        end

        do
            local function searchMode()
                --[[
                  name: searchMode
                  line: 1510
                  upvalues:
                    state (copy, index: 1)
                    v172 (ref,  index: 2)
                    v419 (ref,  index: 3)
                ]]
                local v429 = state.Get("QueueMode")
                local v430 = state.Get("Queued") == true

                if v430 and type(v429) == "string" and v172[v429] then
                    return v429
                end

                return v419
            end
        end

        do
            local function seatCount()
                --[[
                  name: seatCount
                  line: 1517
                  upvalues:
                    v172 (ref,  index: 1)
                    state (copy, index: 2)
                    v419 (ref,  index: 3)
                ]]
                local v432 = v172
                local v433 = state.Get("QueueMode")
                local v434 = if state.Get("Queued") == true and type(v433) == "string" and v172[v433] then v433 else v419
                local v435 = v432[v434]
                local matchHumans = v435 and v435.matchHumans

                return (math.clamp(math.floor((tonumber(matchHumans) or 6)), 1, 6))
            end
        end

        v10 = function()
            --[[
              line: 1522
              upvalues:
                state (copy, index: 1)
                v172 (ref,  index: 2)
                v419 (ref,  index: 3)
                ui (copy, index: 4)
            ]]
            local v437 = state.Get("QueueMode")
            local v438 = if state.Get("Queued") == true and type(v437) == "string" and v172[v437] then v437 else v419

            if v438 ~= "gungame" then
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
              line: 1528
              upvalues:
                state (copy, index: 1)
                v172 (ref,  index: 2)
                v419 (ref,  index: 3)
                v293 (copy, index: 4)
                v170 (copy, index: 5)
                colors (copy, index: 6)
                Skins (copy, index: 7)
                a7 (copy, index: 8)
                parent14 (copy, index: 9)
                ui (copy, index: 10)
                ui8 (copy, index: 11)
                v10 (ref,  index: 12)
                parent12 (copy, index: 13)
            ]]
            local v440
            local v441 = state.Get("QueueMode")
            local v442 = if state.Get("Queued") == true and type(v441) == "string" and v172[v441] then v441 else v419
            v293.Visible = v442 == "1v1" or v442 == "2v2" or (v442 == "gungame")
            v293:FindFirstChild("Text").Text = v170[v442] or "1V1"

            if v442 ~= "gungame" then
                v440 = if v442 == "2v2" then Color3.fromRGB(26, 128, 118) else colors.Accent
            else
                v440 = Color3.fromRGB(150, 98, 18)
            end

            v293.BackgroundColor3 = v440
            local wins = Skins.GUNGAME_REWARD.wins
            local skins = a7.Skins
            local v445 = skins ~= nil and skins.Owns(Skins.GUNGAME_REWARD.skin)
            parent14.Visible = v442 == "gungame" and not v445
            parent14.Position = if ui.Compact then UDim2.new(0.5, 0, 1, 2) else UDim2.fromScale(0.5, 0)

            if parent14.Visible then
                local stringFormat = string.format
                local v447 = skins and skins.GunWins() or 0
                ui8.Text = stringFormat("WIN %d  ·  LIMITED SKIN  <font color=\"#FFE28C\">%d/%d</font>", wins, math.min(v447, wins), wins)
            end

            local v448 = v10()

            if parent12.Size.X.Offset ~= v448 then
                parent12.Size = UDim2.fromOffset(v448, parent12.Size.Y.Offset)
            end
        end

        do
            local function queuedAt()
                --[[
                  name: queuedAt
                  line: 1548
                  upvalues:
                    state (copy, index: 1)
                    v420 (ref,  index: 2)
                ]]
                local v450 = state.Get("QueuedAt")
                local v451 = state.Get("Queued") == true

                if v451 and type(v450) == "number" and 0 < v450 then
                    return v450
                end

                return v420
            end
        end

        local function seatsFilled(a453: number, a454: number)
            --[[
              name: seatsFilled
              line: 1560
              upvalues:
                state (copy, index: 1)
                v172 (ref,  index: 2)
                v419 (ref,  index: 3)
            ]]
            local v455 = state.Get("QueueFilled")
            local v456 = v172
            local v457 = state.Get("QueueMode")
            local v458 = if state.Get("Queued") == true and type(v457) == "string" and v172[v457] then v457 else v419
            local v459 = v456[v458]
            local matchHumans = v459 and v459.matchHumans
            local clampedValue = math.clamp(math.floor((tonumber(matchHumans) or 6)), 1, 6)

            if state.Get("Queued") == true and type(v455) == "number" and 1 <= v455 then
                return (math.clamp(math.floor(v455), 1, clampedValue))
            end

            local random = Random.new(a454)
            local total = 0
            local v464 = 1

            while v464 < clampedValue - 1 do
                total += random:NextNumber(0.35, 0.95) * (((v464 - 1) * 0.45) + 1)

                if a453 < total then
                    break
                end

                v464 += 1
            end

            return v464
        end

        local seats = 0

        local function paintSeats(a467: number, a468: boolean)
            --[[
              name: paintSeats
              line: 1579
              upvalues:
                v172 (ref,  index: 1)
                state (copy, index: 2)
                v419 (ref,  index: 3)
                paintModePill (copy, index: 4)
                v290 (copy, index: 5)
                mode (ref,  index: 6)
                colors (copy, index: 7)
                backgroundColor3 (copy, index: 8)
                seats (ref,  index: 9)
                v291 (copy, index: 10)
                ui (copy, index: 11)
                theme (copy, index: 12)
                a7 (copy, index: 13)
                ui9 (copy, index: 14)
            ]]
            local v469 = v172
            local v470 = state.Get("QueueMode")
            local v471 = if state.Get("Queued") == true and type(v470) == "string" and v172[v470] then v470 else v419
            local v472 = v469[v471]
            local matchHumans = v472 and v472.matchHumans
            local clampedValue = math.clamp(math.floor((tonumber(matchHumans) or 6)), 1, 6)
            paintModePill()

            for v475, v476 in v290 do
                local v477
                v476.Visible = v475 <= clampedValue
                local v478 = v475 <= a467

                if mode == "found" then
                    v477 = colors.Text
                else
                    v477 = if v478 then colors.Accent else backgroundColor3
                end

                if not a468 or not v478 or not (seats < v475) then
                    v291[v475].BackgroundColor3 = v477
                else
                    v291[v475].BackgroundColor3 = colors.Text
                    ui.Tween(v291[v475], theme.Tween.Smooth, {BackgroundColor3 = v477})
                    ui.Pop(v291[v475], 1.8)
                end
            end

            if a468 and seats < a467 and mode == "search" then
                a7.Sounds.Play("Tick", {pitch = (a467 * 0.06) + 0.9})
            end

            seats = a467
            ui9.Text = if ui.Compact then string.format("%d/%d", a467, clampedValue) else string.format("%d/%d PLAYERS", a467, clampedValue)
        end

        local tween = nil

        local function setScan(scan: boolean)
            --[[
              name: setScan
              line: 1602
              upvalues:
                tween (ref,  index: 1)
                instance (copy, index: 2)
                parent15 (copy, index: 3)
            ]]
            if scan and not tween then
                instance.Position = UDim2.fromScale(-0.3, 0)
                local tween2 = game:GetService("TweenService"):Create(instance, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 0.15), {Position = UDim2.fromScale(1, 0)})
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
              line: 1619
              upvalues:
                mode (ref,  index: 1)
                uiGradient (copy, index: 2)
                colors (copy, index: 3)
                uiStroke (copy, index: 4)
                ui5 (copy, index: 5)
                ui6 (copy, index: 6)
                ui7 (copy, index: 7)
                ui9 (copy, index: 8)
            ]]
            local visible = mode == "found"
            uiGradient.Color = if visible then ColorSequence.new(Color3.fromRGB(64, 168, 255), Color3.fromRGB(28, 132, 246)) else ColorSequence.new(colors.Panel, colors.PanelLo)
            uiStroke.Color = if visible then Color3.fromRGB(150, 210, 255) else colors.Accent
            uiStroke.Transparency = visible and 0.4 or 0.3
            ui5.Visible = not visible
            ui6.Visible = not visible
            ui7.Visible = visible
            ui9.TextColor3 = if visible then colors.Text else colors.TextDim
        end

        local function tick()
            --[[
              name: tick
              line: 1632
              upvalues:
                mode (ref,  index: 1)
                state (copy, index: 2)
                v420 (ref,  index: 3)
                ui6 (copy, index: 4)
                seatsFilled (copy, index: 5)
                seats (ref,  index: 6)
                paintSeats (copy, index: 7)
            ]]
            if mode == "idle" then
                return
            end

            local v486 = state.Get("QueuedAt")
            local v487 = if state.Get("Queued") == true and type(v486) == "number" and 0 < v486 then v486 else v420
            local v488 = math.max(0, state.Now() - v487)
            ui6.Text = string.format("%d:%02d", v488 // 60, math.floor(v488) % 60)

            if mode == "search" then
                local v489 = seatsFilled(v488, math.floor(v487 * 1000) % 2147483647)

                if v489 ~= seats then
                    paintSeats(v489, true)
                end
            end
        end

        local function applyMode(a491: boolean)
            --[[
              name: applyMode
              line: 1647
              upvalues:
                state (copy, index: 1)
                cancelling (ref,  index: 2)
                localQueued (ref,  index: 3)
                mode (ref,  index: 4)
                layout (copy, index: 5)
                playButton (copy, index: 6)
                v417 (copy, index: 7)
                parent12 (copy, index: 8)
                v301 (copy, index: 9)
                setScan (copy, index: 10)
                paintCard (copy, index: 11)
                seats (ref,  index: 12)
                paintSeats (copy, index: 13)
                ui (copy, index: 14)
                theme (copy, index: 15)
                tick (copy, index: 16)
                v172 (ref,  index: 17)
                v419 (ref,  index: 18)
                paintModePill (copy, index: 19)
                v290 (copy, index: 20)
                v291 (copy, index: 21)
                backgroundColor3 (copy, index: 22)
                colors (copy, index: 23)
                ui9 (copy, index: 24)
                ui7 (copy, index: 25)
                a7 (copy, index: 26)
            ]]
            local v492

            if state.InMatch() then
                v492 = "idle"
            elseif cancelling then
                v492 = "idle"
            elseif state.Get("QueueFound") ~= true then
                v492 = state.Get("Queued") ~= true and not localQueued and "idle" or "search"
            elseif state.Get("Queued") == true or localQueued then
                v492 = "found"
            else
                v492 = state.Get("Queued") ~= true and not localQueued and "idle" or "search"
            end

            if v492 == mode then
                return
            end

            local v493 = mode
            mode = v492
            layout()
            local instance = playButton.Instance
            instance.Visible = mode == "idle" and next(v417) == nil
            parent12.Visible = mode ~= "idle"
            local instance2 = v301.Instance
            instance2.Visible = mode == "search"
            setScan(mode == "search")
            paintCard()

            if mode == "search" then
                if v493 == "idle" then
                    seats = 0
                    paintSeats(1, false)

                    if a491 then
                        local position = parent12.Position

                        if not ui.Compact then
                            parent12.Position = playButton.Instance.Position
                        end

                        ui.Pop(parent12, 0.92)
                        ui.Tween(parent12, theme.Tween.Smooth, {Position = position})
                        ui.Enter(v301.Instance, Vector2.new(0, 16), 0.08, v301.Instance.Position)
                    end
                end

                tick()

                return
            end

            if mode ~= "found" then
                if v493 ~= "idle" and a491 and not state.InMatch() then
                    ui.Pop(playButton.Instance, 0.92)
                end

                return
            end

            tick()

            if not ui.Compact and v493 == "search" then
                local position = parent12.Position
                parent12.Position = UDim2.new(1, -28, 1, -104)
                ui.Tween(parent12, theme.Tween.Smooth, {Position = position})
            end

            local v498 = seats
            local v499 = v172
            local v500 = state.Get("QueueMode")
            local v501 = if state.Get("Queued") == true and type(v500) == "string" and v172[v500] then v500 else v419
            local v502 = v499[v501]
            local matchHumans = v502 and v502.matchHumans
            local clampedValue = math.clamp(math.floor((tonumber(matchHumans) or 6)), 1, 6)
            seats = clampedValue
            paintModePill()

            for v505, v506 in v290 do
                v506.Visible = v505 <= clampedValue

                if v498 < v505 then
                    v291[v505].BackgroundColor3 = backgroundColor3

                    task.delay(
                        (v505 - v498) * 0.06,
                        function()
                            --[[
                              line: 1692
                              upvalues:
                                mode (ref,  index: 1)
                                v291 (copy, index: 2)
                                v505 (copy, index: 3)
                                colors (copy, index: 4)
                                ui (copy, index: 5)
                            ]]
                            if mode == "found" then
                                v291[v505].BackgroundColor3 = colors.Text
                                ui.Pop(v291[v505], 1.8)
                            end
                        end
                    )
                else
                    v291[v505].BackgroundColor3 = colors.Text
                end
            end

            ui9.Text = if ui.Compact then string.format("%d/%d", clampedValue, clampedValue) else string.format("%d/%d PLAYERS", clampedValue, clampedValue)
            ui.Pop(parent12, 1.12)
            ui.Pop(ui7, 1.3)
            a7.Sounds.Play("Match_Found")

            if a7.MenuManager.IsOpen() then
                a7.MenuManager.CloseAll()
            end

            a7.MenuManager.EndHudFocus()
        end

        local function queue(key)
            --[[
              name: queue
              line: 1718
              upvalues:
                v424 (ref,  index: 1)
                mode (ref,  index: 2)
                v417 (copy, index: 3)
                v419 (ref,  index: 4)
                v172 (ref,  index: 5)
                localQueued (ref,  index: 6)
                v420 (ref,  index: 7)
                timestamp (ref,  index: 8)
                state (copy, index: 9)
                cancelling (ref,  index: 10)
                a7 (copy, index: 11)
                applyMode (copy, index: 12)
            ]]
            if v424 or mode ~= "idle" or next(v417) ~= nil then
                return
            end

            v424 = true

            if type(key) ~= "string" or not v172[key] then
                v419 = "3v3"
            else
                v419 = key
            end

            local v509 = state.Now()
            local timestamp2 = os.clock()
            localQueued = true
            v420 = v509
            timestamp = timestamp2
            cancelling = false
            a7.Sounds.Play("Queue_Join")
            applyMode(true)
            local v511 = a7.QueueAction("Queue", nil, nil, v419)
            v424 = false

            if not v511 then
                localQueued = false
                applyMode(true)
            end
        end

        local function cancel()
            --[[
              name: cancel
              line: 1735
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
                  line: 1751
                  upvalues:
                    mode (ref,  index: 1)
                    v417 (copy, index: 2)
                    state (copy, index: 3)
                    a7 (copy, index: 4)
                    queue (copy, index: 5)
                ]]
                if mode ~= "idle" or next(v417) ~= nil then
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

        v301.Activated:Connect(cancel)

        do
            local function padY()
                --[[
                  name: padY
                  line: 1765
                  upvalues:
                    state (copy, index: 1)
                ]]
                return state.Get("CombatMode") ~= true
            end
        end

        Keybinds.OnInput(
            "Began",
            function(a516)
                --[[
                  line: 1768
                  upvalues:
                    Keybinds (copy, index: 1)
                    a7 (copy, index: 2)
                    ui2 (copy, index: 3)
                    userInputService (copy, index: 4)
                    state (copy, index: 5)
                    mode (ref,  index: 6)
                    cancel (copy, index: 7)
                    playButton (copy, index: 8)
                    v417 (copy, index: 9)
                    queue (copy, index: 10)
                    v301 (copy, index: 11)
                    v184 (copy, index: 12)
                ]]
                local keyCode = a516.KeyCode
                local isPad = Keybinds.IsPad(a516, "Play")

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
                        if next(v417) ~= nil then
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
                local v522 = state.Get("CombatMode") ~= true and "lobby" or "training"

                if padUsedIn(a516, v522) then
                    return
                end

                if v301.Instance.Visible then
                    instance = v301.Instance
                else
                    instance = if playButton.Instance.Visible then playButton.Instance else v184.Instance
                end

                local v523 = a7.Party and a7.Party.PadTarget and a7.Party.PadTarget()
                local hudFocus = menuManager.HudFocus
                local v525 = if keyCode == Enum.KeyCode.DPadLeft then v184.Instance else v523 or instance
                hudFocus(v525)
            end
        )

        do
            local function refreshPadY()
                --[[
                  name: refreshPadY
                  line: 1805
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
                function(a529)
                    --[[
                      line: 1811
                      upvalues:
                        state (copy, index: 1)
                        localQueued (ref,  index: 2)
                        cancelling (ref,  index: 3)
                        applyMode (copy, index: 4)
                        tick (copy, index: 5)
                    ]]
                    if a529 == "Queued" then
                        if state.Get("Queued") == true then
                            localQueued = false
                        else
                            cancelling = false
                        end
                    elseif a529 ~= "QueueFound" and a529 ~= "QueuedAt" and a529 ~= "QueueFilled" then
                        if a529 ~= "State" then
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
                      line: 1824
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
                      line: 1827
                      upvalues:
                        localQueued (ref,  index: 1)
                        state (copy, index: 2)
                        v424 (ref,  index: 3)
                        timestamp (ref,  index: 4)
                        cancelling (ref,  index: 5)
                        timestamp2 (ref,  index: 6)
                        applyMode (copy, index: 7)
                        tick (copy, index: 8)
                    ]]
                    if localQueued and state.Get("Queued") ~= true and not v424 and 3 < os.clock() - timestamp then
                        localQueued = false
                    end

                    if cancelling and 2 < os.clock() - timestamp2 then
                        cancelling = false
                    end

                    applyMode(true)
                    tick()
                end
            )

            a7.Debug.wear = function(a530, a531)
                --[[
                  line: 1842
                  upvalues:
                    v25 (copy, index: 1)
                    v28 (copy, index: 2)
                    localPlayer (copy, index: 3)
                ]]
                local banner
                local title

                if a530 == "state" then
                    return {banner = v25.Id, title = v28:GetAttribute("TitleId") or "", titleText = v28.Text, titleShown = v28.Visible}
                end

                if type(a530) ~= "string" or a530 == "" then
                    banner = "default"
                else
                    banner = a530
                end

                localPlayer:SetAttribute("Banner", banner)

                if type(a531) ~= "string" then
                    title = ""
                else
                    title = a531
                end

                localPlayer:SetAttribute("Title", title)

                return true
            end

            a7.Debug.queue = function(a534, key)
                --[[
                  line: 1850
                  upvalues:
                    v172 (ref,  index: 1)
                    queue (copy, index: 2)
                    mode (ref,  index: 3)
                    v417 (copy, index: 4)
                    state (copy, index: 5)
                    a7 (copy, index: 6)
                    cancel (copy, index: 7)
                    seats (ref,  index: 8)
                    v419 (ref,  index: 9)
                    localQueued (ref,  index: 10)
                    cancelling (ref,  index: 11)
                ]]
                if a534 == "play" then
                    if type(key) == "string" and v172[key] then
                        task.spawn(queue, key)
                    elseif mode == "idle" and next(v417) == nil then
                        if state.Get("Duel") == true then
                            a7.MenuManager.Open("Mode")
                        else
                            task.spawn(queue, "3v3")
                        end
                    end
                elseif a534 == "cancel" then
                    task.spawn(cancel)
                end

                local v536 = {mode = mode, queued = state.Get("Queued"), queuedAt = state.Get("QueuedAt"), found = state.Get("QueueFound"), seats = seats}
                local v537 = v172
                local v538 = state.Get("QueueMode")
                local v539 = if state.Get("Queued") == true and type(v538) == "string" and v172[v538] then v538 else v419
                local v540 = v537[v539]
                local v541 = v540

                if v541 then
                    v541 = v540.matchHumans
                    v541 = state
                else
                    v541 = state
                end

                v536.seatCount = math.clamp(math.floor((tonumber(v541) or 6)), 1, 6)
                local v542 = v541.Get("QueueMode")
                v536.searchMode = if v541.Get("Queued") == true and type(v542) == "string" and v172[v542] then v542 else v419
                v536.localQueued = localQueued
                v536.cancelling = cancelling

                return v536
            end
        end

        do
            local function inTraining()
                --[[
                  name: inTraining
                  line: 1867
                  upvalues:
                    state (copy, index: 1)
                ]]
                return state.Get("CombatMode") == true and not state.InMatch()
            end
        end

        do
            local v544 = state.Get("CombatMode") == true and not state.InMatch()

            do
                local count2 = 0

                local function showZoneBanner(a547: boolean)
                    --[[
                      name: showZoneBanner
                      line: 1872
                      upvalues:
                        count2 (ref,  index: 1)
                        parent11 (copy, index: 2)
                        colors (copy, index: 3)
                        ui4 (copy, index: 4)
                        v279 (copy, index: 5)
                        ui (copy, index: 6)
                        parent10 (copy, index: 7)
                        a7 (copy, index: 8)
                    ]]
                    local v548
                    count2 += 1
                    local v549 = count2
                    parent11.Text = a547 and "TRAINING" or "LEFT TRAINING"
                    parent11.TextColor3 = if a547 then colors.Accent else colors.Text
                    ui4.Text = a547 and "COMBAT MODE  ·  WEAPONS OUT" or "WEAPONS STOWED"

                    if a547 then
                        v548 = colors.Accent
                        v548 = a7
                    else
                        v548 = colors.TextDim
                        v548 = a7
                    end

                    v279.ImageColor3 = v548
                    ui.Unfade(parent10)
                    parent10.Visible = true
                    ui.Enter(parent10, Vector2.new(0, -16))
                    ui.Pop(v279, 0.5)
                    local play = v548.Sounds.Play
                    local v551 = a547 and "Select" or "Close"
                    play(v551)
                    local taskDelay = task.delay
                    local v553 = a547 and 2.6 or 1.8

                    taskDelay(
                        v553,
                        function()
                            --[[
                              line: 1884
                              upvalues:
                                v549 (copy, index: 1)
                                count2 (ref,  index: 2)
                                ui (copy, index: 3)
                                parent10 (copy, index: 4)
                            ]]
                            if v549 ~= count2 then
                                return
                            end

                            ui.FadeOut(parent10)

                            task.delay(
                                0.3,
                                function()
                                    --[[
                                      line: 1889
                                      upvalues:
                                        v549 (copy, index: 1)
                                        count2 (ref,  index: 2)
                                        parent10 (copy, index: 3)
                                        ui (copy, index: 4)
                                    ]]
                                    if v549 == count2 then
                                        parent10.Visible = false
                                        ui.Unfade(parent10)
                                    end
                                end
                            )
                        end
                    )
                end

                a7.Debug.trainingBanner = function(a554)
                    --[[
                      line: 1897
                      upvalues:
                        showZoneBanner (copy, index: 1)
                    ]]
                    showZoneBanner(a554 ~= false)
                    return true
                end

                state.AttrChanged:Connect(
                    function(a555)
                        --[[
                          line: 1901
                          upvalues:
                            state (copy, index: 1)
                            parent9 (copy, index: 2)
                            parent16 (copy, index: 3)
                            v544 (ref,  index: 4)
                            showZoneBanner (copy, index: 5)
                        ]]
                        if a555 ~= "CombatMode" and a555 ~= "State" then
                            return
                        end

                        local visible = state.Get("CombatMode") ~= true
                        parent9.Visible = visible
                        parent16.Visible = visible
                        local v557 = state.Get("CombatMode") == true and not state.InMatch()

                        if v557 ~= v544 then
                            v544 = v557

                            if not state.InMatch() then
                                showZoneBanner(v557)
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
                  line: 1916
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
                Chip = v18,
                StreakSlot = streakSlot,
                SetPlayHidden = (function(key, a562)
                    --[[
                      name: SetPlayHidden
                      line: 1937
                      upvalues:
                        v417 (copy, index: 1)
                        playButton (copy, index: 2)
                        mode (ref,  index: 3)
                    ]]
                    v417[key] = a562 and true or nil
                    local instance = playButton.Instance
                    local visible = mode == "idle" and next(v417) == nil
                    instance.Visible = visible
                end),
                Queue = (function(key)
                    --[[
                      name: Queue
                      line: 1943
                      upvalues:
                        queue (copy, index: 1)
                    ]]
                    task.spawn(queue, key)
                end),
                DuelOn = (function()
                    --[[
                      name: duelOn
                      line: 438
                      upvalues:
                        state (copy, index: 1)
                    ]]
                    return state.Get("Duel") == true
                end),
                CanPlay = (function()
                    --[[
                      name: CanPlay
                      line: 1947
                      upvalues:
                        mode (ref,  index: 1)
                        v417 (copy, index: 2)
                    ]]
                    return mode == "idle" and next(v417) == nil
                end)
            }
        end
    end)
}