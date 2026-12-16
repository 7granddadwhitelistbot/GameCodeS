local players = game:GetService("Players")
local RankArt = require(script.Parent.Parent.RankArt)
local GunGame = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("GunGame"))

return {
    Init = (function(a4)
        --[[
          name: Init
          line: 44
          upvalues:
            players (copy, index: 1)
            RankArt (copy, index: 2)
            GunGame (copy, index: 3)
        ]]
        local v5
        local ui = a4.UI
        local theme = a4.Theme
        local state = a4.State
        local portraits = a4.Portraits
        local weaponIcon = a4.WeaponIcon
        local colors = theme.Colors
        local fonts = theme.Fonts
        local localPlayer = players.LocalPlayer
        local ui2 = ui.new("TextButton", {Name = "MatchEndDim", BackgroundTransparency = 1, Visible = false, Modal = true, Selectable = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = a4.Canvas.Backdrop})
        local parent = ui.new("Frame", {Name = "MatchEnd", Visible = false, Size = UDim2.fromScale(1, 1), Parent = a4.Canvas.Menus})
        local parent2 = ui.new("Frame", {Name = "Content", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(1200, 744), Parent = parent})
        local scaleObj = ui.GetScaleObj(parent2, "FitScale")
        local v18 = 1200

        local function applyFit()
            --[[
              name: applyFit
              line: 70
              upvalues:
                ui (copy, index: 1)
                scaleObj (copy, index: 2)
                v18 (ref,  index: 3)
            ]]
            local v20 = ui.CanvasSize()
            scaleObj.Scale = math.min(1, (v20.X - 24) / v18, (v20.Y - 12) / 744)
        end

        local v21 = ui.CanvasSize()
        scaleObj.Scale = math.min(1, (v21.X - 24) / v18, (v21.Y - 12) / 744)
        ui.ScaleChanged:Connect(applyFit)
        v21 = ui.DisplayText({Name = "Title", Text = "VICTORY", TextSize = 110, StrokeThickness = 5, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(900, 110), TextColor3 = colors.Accent, Parent = parent2})
        local v22 = ui.Pill("1V1", colors.Accent, {Name = "ModeTag", Height = 26, TextSize = 17, PadX = 10, ZIndex = 3, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0.5, -200, 0, 126), Parent = parent2})
        v22.Visible = false
        local parent3 = ui.new("TextLabel", {Name = "Score", Text = "", TextSize = 30, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 108), Size = UDim2.fromOffset(900, 36), FontFace = fonts.Title, TextColor3 = colors.Text, Parent = parent2})
        ui.TextStroke(colors.Void, 2.5, 0.1).Parent = parent3

        local function placeModeTag()
            --[[
              name: placeModeTag
              line: 115
              upvalues:
                parent3 (copy, index: 1)
                v22 (copy, index: 2)
            ]]
            local v25 = if 0 < parent3.Size.X.Offset and 0 < parent3.AbsoluteSize.X then parent3.AbsoluteSize.X / parent3.Size.X.Offset else 1
            v22.Position = UDim2.new(0.5, -math.ceil((parent3.TextBounds.X / v25) / 2) - 14, 0, 126)
        end

        parent3:GetPropertyChangedSignal("TextBounds"):Connect(placeModeTag)
        parent3:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeModeTag)
        local parent4 = ui.new("Frame", {Name = "RoundPips", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 144), Size = UDim2.fromOffset(300, 10), Parent = parent2})

        local function paintPips(score, score2, clampedValue: number)
            --[[
              name: paintPips
              line: 130
              upvalues:
                parent4 (copy, index: 1)
                colors (copy, index: 2)
                ui (copy, index: 3)
            ]]
            parent4:ClearAllChildren()

            for index = 1, 2 do
                local score3 = if index == 1 then score else score2
                local v33 = if index == 1 then colors.Ally else colors.Enemy

                for index2 = 1, clampedValue do
                    local newUi = ui.new
                    local v36 = {AnchorPoint = Vector2.new(0.5, 0)}
                    local newUDim2 = UDim2.new
                    local v38 = if index == 1 then -30 - (index2 - 1) * 22 else (index2 - 1) * 22 + 30
                    v36.Position = newUDim2(0.5, v38, 0, 0)
                    v36.Size = UDim2.fromOffset(18, 10)
                    v36.BackgroundColor3 = if index2 <= score3 then v33 else Color3.fromRGB(52, 56, 68)
                    v36[1] = (ui.Corner(3))
                    v36.Parent = parent4
                    newUi("Frame", v36)
                end
            end
        end

        local parent5 = ui.Panel({Name = "Board", BackgroundTransparency = 0.1, Position = UDim2.fromOffset(0, 160), Size = UDim2.fromOffset(700, 420), Trim = colors.Accent, Parent = parent2})
        local parent6 = ui.new("Frame", {Name = "Header", Position = UDim2.fromOffset(20, 12), Size = UDim2.new(1, -40, 0, 22), Parent = parent5})
        local v41 = {{"K", 400}, {"D", 470}, {"A", 530}, {"DMG", 600}}
        ui.new("TextLabel", {Text = "FIGHTER", TextSize = 15, Size = UDim2.fromOffset(300, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent6})
        local v42 = {}

        for _, v44 in v41 do
            v42[#v42 + 1] = ui.new("TextLabel", {TextSize = 15, Position = UDim2.fromOffset(v44[2] - 20, 0), Size = UDim2.fromOffset(70, 22), Text = v44[1], FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = parent6})
        end

        local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))

        local function placeName(a47)
            --[[
              name: placeName
              line: 183
            ]]
            local textSize2
            local offset = a47.frame.Size.Y.Offset
            local offset2 = a47.name.Position.X.Offset

            if not a47.title.Visible then
                a47.name.Position = UDim2.fromOffset(offset2, 0)
                a47.name.Size = UDim2.fromOffset(a47.name.Size.X.Offset, offset)

                return
            end

            local textSize = a47.name.TextSize
            local flooredValue = math.floor(offset / 2)
            a47.name.Position = UDim2.fromOffset(offset2, (flooredValue - textSize) - 1)
            a47.name.Size = UDim2.fromOffset(a47.name.Size.X.Offset, textSize + 4)
            a47.title.Position = UDim2.fromOffset(offset2 + 1, flooredValue + 4)
            a47.title.Size = UDim2.fromOffset(a47.name.Size.X.Offset, 15)
            local title = a47.title

            if not (60 < offset) then
                textSize2 = 12
            else
                textSize2 = 13
            end

            title.TextSize = textSize2
        end

        local v54 = {}

        for index = 1, 6 do
            local v56 = (index - 1) * 60 + 42
            local v57 = not (3 < index) and 0 or 10
            local v58 = v56 + v57

            do
                local ui3 = ui.new("Frame", {Name = "Row" .. index, Position = UDim2.fromOffset(12, v58), Size = UDim2.new(1, -24, 0, 54), Parent = parent5})
                local ui4 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, (ui.Corner(10)), Parent = ui3})
                local stroke = ui.Stroke(colors.Accent, 2.5, 0)
                stroke.Parent = ui4
                local img = ui.new("ImageLabel", {Name = "Img", Position = UDim2.fromOffset(6, 5), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, (ui.Corner(theme.Radius.Pill)), Parent = ui4})
                local name = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 22, Position = UDim2.fromOffset(60, 0), Size = UDim2.fromOffset(250, 54), FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui4})
                local star = ui.Image(ui.Assets.Icons.Star, {Name = "Mvp", Visible = false, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 318, 0.5, 0), Size = UDim2.fromOffset(26, 26), ImageColor3 = colors.Gold, Parent = ui4})
                local cells = {}

                for v66, v67 in v41 do
                    cells[v66] = ui.new("TextLabel", {Text = "0", TextSize = 24, Position = UDim2.fromOffset(v67[2] - 32, 0), Size = UDim2.fromOffset(70, 54), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = ui4})
                end

                do
                    local rankPip = RankArt.Emblem(1, 24, {ZIndex = 3, Position = UDim2.fromOffset(32, 30), Parent = ui4})
                    local place = ui.new("TextLabel", {Name = "Place", Text = "", TextSize = 20, Visible = false, Position = UDim2.fromOffset(4, 0), Size = UDim2.fromOffset(48, 54), FontFace = fonts.Display, TextColor3 = colors.TextDim, Parent = ui4})
                    local banner = PlayerCard.Art({Name = "Banner", Scrim = "row", Strength = 0.85, ZIndex = 0, Parent = ui4, Corner = UDim.new(0, 10)})
                    banner.Frame.Visible = false
                    v54[index] = {frame = ui3, inner = ui4, stroke = stroke, img = img, name = name, star = star, cells = cells, rankPip = rankPip, place = place, banner = banner, title = PlayerCard.TitleLabel({Name = "Title", Parent = ui4})}
                end
            end
        end

        local parent7 = ui.new("Frame", {Name = "Vs", Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(1, -60, 0, 24), Parent = parent5})

        for x = 0, 1 do
            do
                local newUi = ui.new
                local v74 = {AnchorPoint = Vector2.new(x, 0.5), Position = UDim2.fromScale(x, 0.5), Size = UDim2.new(0.5, -34, 0, 2), BackgroundColor3 = colors.Divider}
                local gradient = ui.Gradient
                local color3 = Color3.new(1, 1, 1)
                local color32 = Color3.new(1, 1, 1)
                local newNumberSequence = NumberSequence.new
                local v79 = x ~= 0 and 0.2 or 1
                local v80 = x ~= 0 and 1 or 0.2
                v74[1] = (gradient(color3, color32, 0, newNumberSequence(v79, v80)))
                v74.Parent = parent7
                newUi("Frame", v74)
            end
        end

        ui.new("TextLabel", {Name = "Text", Text = "VS", TextSize = 22, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.TextMuted, Parent = parent7})

        local function layoutRows(a82: boolean, a83: boolean)
            --[[
              name: layoutRows
              line: 292
              upvalues:
                parent5 (copy, index: 1)
                v54 (copy, index: 2)
                placeName (copy, index: 3)
                parent7 (copy, index: 4)
            ]]
            local v84
            local visible = a82 and not a83
            local v86 = visible and 84 or 54
            local v87 = visible and 66 or 44
            local v88 = math.floor((((parent5.Size.Y.Offset - 42) - 12) - 212) / 2) + 42

            if a83 then
                v84 = 46
            else
                v84 = 0
            end

            for v89, v90 in v54 do
                local v91
                local v92

                if visible then
                    v91 = if v89 <= 3 then v88 else v88 + 84 + 44
                else
                    local v93 = (v89 - 1) * 60 + 42
                    local v94 = 3 < v89 and not a83 and 10 or 0
                    v91 = v93 + v94
                end

                v90.frame.Position = UDim2.fromOffset(12, v91)
                v90.frame.Size = UDim2.new(1, -24, 0, v86)
                v90.img.Size = UDim2.fromOffset(v87, v87)
                local img = v90.img
                local udim2FromOffset = UDim2.fromOffset
                local v97 = visible and 9 or 6
                img.Position = udim2FromOffset(v97 + v84, (math.floor((v86 - v87) / 2)))
                local name = v90.name
                udim2FromOffset = UDim2.fromOffset

                if visible then
                    v92 = 22
                else
                    v92 = 16
                end

                name.Position = udim2FromOffset((v87 + v92) + v84, 0)
                local name2 = v90.name
                udim2FromOffset = UDim2.fromOffset
                local v100 = visible and 226 or 250
                name2.Size = udim2FromOffset(v100 - v84, v86)
                v90.place.Visible = a83 == true
                v90.name.TextSize = visible and 27 or 22
                placeName(v90)

                for _, cell in v90.cells do
                    cell.Size = UDim2.fromOffset(70, v86)
                    cell.TextSize = visible and 30 or 24
                end

                local v103 = visible and 30 or 24
                v90.rankPip.Size = UDim2.fromOffset(v103, v103)
                v90.rankPip.Position = if visible then UDim2.fromOffset(((v87 + 9) - v103) + 6, ((math.floor((v86 - v87) / 2) + v87) - v103) + 4) else UDim2.fromOffset(v84 + 32, 30)
            end

            parent7.Visible = visible
            parent7.Position = UDim2.new(0.5, 0, 0, (v88 + 84) + 22)
        end

        local parent8 = ui.new("Frame", {Name = "Right", Position = UDim2.fromOffset(720, 160), Size = UDim2.fromOffset(480, 420), Parent = parent2})
        local parent9 = ui.Panel({Name = "Mvp", BackgroundTransparency = 0.1, StrokeTransparency = 0.4, Size = UDim2.fromOffset(480, 118), StrokeColor = colors.Gold, Parent = parent8})
        local ui5 = ui.new("ImageLabel", {Name = "Img", Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(94, 94), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Gold, 3, 0.1)), Parent = parent9})
        ui.Image(ui.Assets.Icons.Star, {Position = UDim2.fromOffset(122, 12), Size = UDim2.fromOffset(28, 28), ImageColor3 = colors.Gold, Parent = parent9})
        local v107 = ui.DisplayText({Text = "MVP", TextSize = 30, StrokeThickness = 2, Position = UDim2.fromOffset(156, 10), Size = UDim2.fromOffset(200, 32), TextColor3 = colors.Gold, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent9})
        local parent10 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 28, Position = UDim2.fromOffset(122, 44), Size = UDim2.fromOffset(340, 32), FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent9})
        ui.TextStroke(colors.Void, 1.5, 0.3).Parent = parent10
        local ui6 = ui.new("TextLabel", {Name = "Stats", Text = "", TextSize = 18, Position = UDim2.fromOffset(122, 78), Size = UDim2.fromOffset(340, 24), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent9})
        local parent11 = ui.Panel({Name = "Rewards", BackgroundTransparency = 0.1, Position = UDim2.fromOffset(0, 130), Size = UDim2.fromOffset(480, 290), Trim = colors.Accent, Parent = parent8})
        local v111, v112 = ui.LevelBadge(1, 78, {Position = UDim2.fromOffset(12, 14), Parent = parent11})
        local v113 = ui.DisplayText({Name = "LevelWord", Text = "LEVEL 1", TextSize = 28, StrokeThickness = 2, Position = UDim2.fromOffset(100, 14), Size = UDim2.fromOffset(260, 32), TextXAlignment = Enum.TextXAlignment.Left, Parent = parent11})
        local v114 = ui.DisplayText({Name = "XpGain", Text = "+0 XP", TextSize = 26, StrokeThickness = 2, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 16), Size = UDim2.fromOffset(160, 30), TextColor3 = colors.Xp, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent11})
        local v115 = ui.Bar({Name = "XpBar", Position = UDim2.fromOffset(100, 54), Size = UDim2.new(1, -116, 0, 18), Color = colors.Xp, Parent = parent11})
        local ui7 = ui.new("TextLabel", {Name = "XpText", Text = "", TextSize = 15, Position = UDim2.fromOffset(100, 74), Size = UDim2.new(1, -116, 0, 18), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent11})
        local v117 = ui.DisplayText({Name = "LevelUp", Text = "LEVEL UP!", TextSize = 44, StrokeThickness = 3, Visible = false, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(240, 62), Size = UDim2.fromOffset(300, 50), TextColor3 = colors.Accent, Parent = parent11})
        local parent12 = ui.new("Frame", {Name = "Streak", Visible = false, Position = UDim2.fromOffset(16, 108), Size = UDim2.fromOffset(220, 44), Parent = parent11})
        ui.Image(ui.Assets.Icons.Fire, {Size = UDim2.fromOffset(40, 40), Parent = parent12})
        local v119 = ui.DisplayText({Text = "3 WIN STREAK", TextSize = 26, StrokeThickness = 2, Position = UDim2.fromOffset(44, 4), Size = UDim2.new(1, -44, 0, 36), TextColor3 = colors.Warning, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent12})
        local ui8 = ui.new("TextLabel", {Name = "Glory", Text = "", TextSize = 16, TextWrapped = true, Visible = false, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 108), Size = UDim2.fromOffset(220, 40), FontFace = fonts.Bold, TextColor3 = Color3.fromRGB(255, 196, 80), TextXAlignment = Enum.TextXAlignment.Right, Parent = parent11})
        local newUi = ui.new
        local newUi2 = ui.new
        local v123 = {Name = "Grid", CellSize = UDim2.new(0.5, -6, 0, 22), CellPadding = UDim2.fromOffset(12, 3), SortOrder = Enum.SortOrder.LayoutOrder}
        local parent13 = newUi("Frame", {Name = "Lines", Position = UDim2.fromOffset(16, 162), Size = UDim2.new(1, -32, 0, 104), (newUi2("UIGridLayout", v123)), Parent = parent11})
        local v125 = if a4.QuestResults then a4.QuestResults.Card({Name = "Quests", Position = UDim2.fromOffset(1220, 160), Parent = parent2}) else nil
        local RankArt2 = require(script.Parent.Parent.RankArt)
        local ranks = RankArt2.Ranks
        local parent14 = ui.new("Frame", {Name = "Trophies", Visible = false, Position = UDim2.fromOffset(16, 102), Size = UDim2.new(1, -32, 0, 44), Parent = parent11})
        local v129 = RankArt2.Emblem(1, 44, {Parent = parent14})
        local ui9 = ui.new("TextLabel", {Name = "Rank", Position = UDim2.fromOffset(54, 0), Size = UDim2.fromOffset(230, 22), Text = "", FontFace = fonts.Display, TextSize = 20, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, (ui.TextStroke(colors.Void, 1.5, 0.4)), Parent = parent14})
        local v131 = ui.Bar({Name = "Bar", Position = UDim2.fromOffset(54, 24), Size = UDim2.fromOffset(220, 9), Color = colors.Gold, Parent = parent14})
        local ui10 = ui.new("TextLabel", {Name = "Next", Text = "", TextSize = 12, Position = UDim2.fromOffset(54, 33), Size = UDim2.fromOffset(220, 14), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent14})
        local v133 = ui.DisplayText({Name = "Delta", Text = "+0", TextSize = 26, StrokeThickness = 2, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, -3), Size = UDim2.fromOffset(120, 28), TextColor3 = colors.Success, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent14})
        local Config = nil
        pcall(
            function()
                --[[
                  line: 540
                  upvalues:
                    Config (ref, index: 1)
                ]]
                Config = require(game:GetService("ReplicatedStorage").Shared.Config)
            end
        )

        do
            local function sharePct(a136)
                --[[
                  name: sharePct
                  line: 543
                  upvalues:
                    Config (ref, index: 1)
                ]]
                local number = nil

                pcall(
                    function()
                        --[[
                          line: 545
                          upvalues:
                            Config (ref,  index: 1)
                            number (ref,  index: 2)
                            a136 (copy, index: 3)
                        ]]
                        if type(Config.TrophyMult) ~= "function" then
                            if a136 == "1v1" then
                                number = tonumber(Config.DUEL_TROPHY_MULT)
                            end
                        else
                            number = tonumber(Config.TrophyMult(a136))
                        end
                    end
                )

                if number == nil and a136 == "1v1" then
                    number = 0.5
                end

                return if number and number < 1 then math.floor((number * 100) + 0.5) else nil
            end
        end

        local v138 = ui.Pill("1V1  ·  65%", Color3.fromRGB(64, 48, 14), {Name = "Duel", Height = 22, TextSize = 14, PadX = 8, TextColor = colors.Gold, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -64, 0, 1), Parent = parent14})
        v138.Visible = false
        local formattedText = nil
        local parent15 = ui.new("Frame", {Name = "Count", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 24), Size = UDim2.fromOffset(150, 20), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent14})
        RankArt2.Trophy(20, {LayoutOrder = 1, Parent = parent15})
        local ui11 = ui.new("TextLabel", {Name = "N", Text = "0", TextSize = 20, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent15})
        local v142 = ui.CountUp(
            ui11,
            function(a143)
                --[[
                  line: 589
                  upvalues:
                    ui (copy, index: 1)
                ]]
                return ui.FormatNumber(a143)
            end,
            1
        )

        local function paintRank(number: number?, a146: boolean)
            --[[
              name: paintRank
              line: 593
              upvalues:
                ranks (copy, index: 1)
                RankArt2 (copy, index: 2)
                v129 (copy, index: 3)
                ui9 (copy, index: 4)
                v131 (copy, index: 5)
                ui10 (copy, index: 6)
                ui (copy, index: 7)
            ]]
            local v147, v148, v149 = ranks.Progress(number)
            local textColor3 = RankArt2.Color(v147)
            RankArt2.SetEmblem(v129, v147)
            ui9.Text = string.upper(ranks.Get(v147).name)
            ui9.TextColor3 = textColor3
            v131.SetColor(textColor3)
            local set = v131.Set
            local v152 = not v149 and 1 or v148 / v149
            set(v152, a146, TweenInfo.new(0.9, Enum.EasingStyle.Quad))
            ui10.Text = not v149 and "TOP RANK"
                or string.format("%s / %s to %s", ui.FormatNumber(v148), ui.FormatNumber(v149), string.upper(ranks.Get(v147 + 1).name))
        end

        local economy = a4.Economy
        local parent16 = ui.new("Frame", {Name = "Economy", Position = UDim2.fromOffset(0, 592), Size = UDim2.fromOffset(1200, 58), Parent = parent2})
        local parent17 = ui.new("TextButton", {Name = "Drop", Visible = false, Size = UDim2.fromOffset(700, 58), Parent = parent16})
        ui.Panel({Name = "Bg", BackgroundTransparency = 0.1, Size = UDim2.fromScale(1, 1), Parent = parent17})
        local scaleObj2 = ui.GetScaleObj(parent17, "HoverScale")
        local itemShards = ui.Assets.Icons.ItemShards or ""
        local image = ui.Image

        if itemShards == "" then
            v5 = ui.Assets.Fx.Gem
        else
            v5 = itemShards
        end

        local v159 = {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0)}

        do
            local udim2FromOffset = UDim2.fromOffset
            local v161 = itemShards == "" and 34 or 38
            local v162 = itemShards == "" and 34 or 38
            v159.Size = udim2FromOffset(v161, v162)
            v159.ImageColor3 = if itemShards ~= "" then Color3.new(1, 1, 1) else colors.Accent
        end

        v159.Parent = parent17
        local v163 = image(v5, v159)
        local ui12 = ui.new("TextLabel", {Name = "Title", Text = "DROP", TextSize = 18, Position = UDim2.fromOffset(54, 8), Size = UDim2.fromOffset(170, 22), FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent17})
        local ui13 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 14, Position = UDim2.fromOffset(54, 30), Size = UDim2.fromOffset(170, 18), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent17})
        local parent18 = ui.new("Frame", {Name = "Cards", Position = UDim2.fromOffset(222, 5), Size = UDim2.new(1, -230, 0, 48), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent17})
        local v167 = {}

        local function dTile(layoutOrder: number)
            --[[
              name: dTile
              line: 646
              upvalues:
                v167 (copy, index: 1)
                ui (copy, index: 2)
                parent18 (copy, index: 3)
                colors (copy, index: 4)
                fonts (copy, index: 5)
            ]]
            if const v170 = v167[layoutOrder] then
                return v170
            end

            local ui2 = ui.new("Frame", {Name = "Card" .. layoutOrder, Size = UDim2.fromOffset(92, 48), LayoutOrder = layoutOrder, Parent = parent18})
            local parent = ui.new("Frame", {Name = "Tile", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(9)), Parent = ui2})
            local grad = ui.Gradient(colors.Accent, colors.Panel, 115)
            grad.Parent = parent
            local icon = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.94, 0.94), Parent = parent})
            local count = ui.new("TextLabel", {Name = "N", Text = "x0", TextSize = 20, Position = UDim2.fromOffset(49, 2), Size = UDim2.fromOffset(44, 24), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui2})
            local v176 = {frame = ui2, grad = grad, icon = icon, count = count, tag = ui.new("TextLabel", {Name = "Tag", Text = "", TextSize = 12, Position = UDim2.fromOffset(49, 26), Size = UDim2.fromOffset(50, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui2})}
            v167[layoutOrder] = v176

            return v176
        end

        local drop2 = nil

        local function paintDrop(drop)
            --[[
              name: paintDrop
              line: 664
              upvalues:
                drop2 (ref,  index: 1)
                a4 (copy, index: 2)
                parent17 (copy, index: 3)
                colors (copy, index: 4)
                itemShards (copy, index: 5)
                v163 (copy, index: 6)
                ui12 (copy, index: 7)
                ui13 (copy, index: 8)
                v167 (copy, index: 9)
                weaponIcon (copy, index: 10)
                dTile (copy, index: 11)
                economy (copy, index: 12)
                theme (copy, index: 13)
            ]]
            local v180
            drop2 = drop
            local dropReveal = a4.DropReveal
            local v182 = if dropReveal and dropReveal.Normalize then dropReveal.Normalize(drop) else nil
            parent17.Visible = (v182 ~= nil) and (0 < #v182.stacks)

            if not v182 then
                return
            end

            if v182.kind ~= "golden" then
                v180 = if v182.kind == "victory" then colors.Accent else Color3.fromRGB(150, 180, 226)
            else
                v180 = colors.Gold
            end

            if itemShards == "" then
                v163.ImageColor3 = v180
            end

            ui12.Text = (v182.kind ~= "golden" and (v182.kind ~= "victory" and "DROP" or "VICTORY DROP"))
                or "GOLDEN DROP"
            ui12.TextColor3 = v180:Lerp(Color3.new(1, 1, 1), 0.35)
            local total = 0

            for _, stack in v182.stacks do
                total += stack.shards
            end

            ui13.Text = string.format("+%d shards", total)

            if v182.ticket and v182.ticket.won and 0 < v182.ticket.count then
                local ui = ui13
                local text = ui.Text
                local stringFormat = string.format
                local count = v182.ticket.count
                local v190 = v182.ticket.count ~= 1 and "tickets" or "ticket"
                ui.Text = text .. stringFormat("  ·  +%d %s", count, v190)
            end

            for stackKey = 1, math.max(#v182.stacks, #v167) do
                local stack = v182.stacks[stackKey]

                if 5 < stackKey or not stack then
                    if const v193 = v167[stackKey] then
                        v193.frame.Visible = false
                        weaponIcon.Set(v193.icon, nil)
                    end
                else
                    local v194 = dTile(stackKey)
                    local v195 = if economy and economy.CategoryColor then economy.CategoryColor(stack.item) else colors.Accent
                    v194.frame.Visible = true
                    v194.grad.Color = ColorSequence.new(v195:Lerp(colors.Panel, 0.5), colors.PanelHi:Lerp(colors.Panel, 0.6))
                    weaponIcon.Set(v194.icon, stack.item, {outline = false, glow = false})
                    v194.count.Text = "x" .. stack.shards

                    if stack.unlocked then
                        v194.tag.Text = "NEW"
                        v194.tag.TextColor3 = colors.Gold
                    elseif stack.ready then
                        v194.tag.Text = "UPGRADE"
                        v194.tag.TextColor3 = theme.Lighten(colors.Success, 0.15)
                    elseif not (stack.levelBefore <= 0) then
                        v194.tag.Text = "LV " .. stack.levelBefore
                        v194.tag.TextColor3 = colors.TextDim
                    else
                        v194.tag.Text = string.format("%d/%d", stack.total, (stack.need or 0))
                        v194.tag.TextColor3 = colors.TextMuted
                    end
                end
            end
        end

        parent17.MouseEnter:Connect(
            function()
                --[[
                  line: 718
                  upvalues:
                    ui (copy, index: 1)
                    scaleObj2 (copy, index: 2)
                    theme (copy, index: 3)
                ]]
                if not ui.Touch then
                    ui.Tween(scaleObj2, theme.Tween.PopSmall, {Scale = 1.02})
                end
            end
        )

        parent17.MouseLeave:Connect(
            function()
                --[[
                  line: 723
                  upvalues:
                    ui (copy, index: 1)
                    scaleObj2 (copy, index: 2)
                    theme (copy, index: 3)
                ]]
                ui.Tween(scaleObj2, theme.Tween.Fast, {Scale = 1})
            end
        )

        parent17.Activated:Connect(
            function()
                --[[
                  line: 726
                  upvalues:
                    a4 (copy, index: 1)
                    drop2 (ref,  index: 2)
                ]]
                local dropReveal = a4.DropReveal

                if drop2 and dropReveal and not dropReveal.IsPlaying() then
                    a4.Sounds.Play("Click")
                    dropReveal.ShowSummary(drop2, {source = "match"})
                end
            end
        )

        local parent19 = ui.Panel({Name = "StreakLost", BackgroundTransparency = 0.1, StrokeTransparency = 0.6, Visible = false, Position = UDim2.fromOffset(720, 0), Size = UDim2.fromOffset(480, 58), StrokeColor = Color3.fromRGB(255, 150, 60), Parent = parent16})
        ui.Image(ui.Assets.Icons.Fire, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(34, 34), Parent = parent19})
        local ui14 = ui.new("TextLabel", {Name = "Text", Text = "", RichText = true, TextSize = 17, TextWrapped = true, Position = UDim2.fromOffset(52, 0), Size = UDim2.new(1, -250, 1, 0), FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent19})
        local v199 = ui.Button({Name = "Restore", Text = "RESTORE", TextSize = 17, Style = "Success", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(186, 44), Parent = parent19})
        local streakLost = nil
        local v201 = nil

        local function paintRestore()
            --[[
              name: paintRestore
              line: 760
              upvalues:
                parent19 (copy, index: 1)
                streakLost (ref,  index: 2)
                v201 (ref,  index: 3)
                a4 (copy, index: 4)
                ui14 (copy, index: 5)
                v199 (copy, index: 6)
                economy (copy, index: 7)
            ]]
            if not parent19.Visible or not streakLost then
                return
            end

            local text

            if v201 then
                a4.Loc.Rich(ui14, string.format("<font color=\"#FFC478\">%d</font> WIN STREAK RESTORED", v201))
                v199:SetStyle("Dark")
                v199:SetEnabled(false)
                v199:SetText("✓ RESTORED")

                return
            end

            local v204 = economy.Pending(streakLost.key)
            a4.Loc.Rich(ui14, string.format("<font color=\"#FFC478\">%d</font> WIN STREAK LOST<br/><font size=\"13\" color=\"#8C93A5\">Bring it back: the offer lasts 24 hours</font>", streakLost.lost))
            v199:SetStyle("Success")
            v199:SetEnabled(not v204)

            if v204 then
                text = "RESTORING…"
            else
                text = "RESTORE  " .. economy.PriceText(streakLost.key)
            end

            v199:SetText(text)
        end

        local parent20 = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.fromOffset(800, 84), (ui.List(Enum.FillDirection.Horizontal, 20, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent2})
        local v206 = false
        local v207 = false
        local v208 = nil
        local v209 = ui.Button({Name = "PlayAgain", Text = "PLAY AGAIN", TextSize = 32, Style = "Primary", LayoutOrder = 1, PassInput = true, Size = UDim2.fromOffset(320, 80), Parent = parent20})
        local v210 = ui.Button({Name = "CancelAgain", Text = "CANCEL", TextSize = 24, Style = "Dark", LayoutOrder = 2, Visible = false, Size = UDim2.fromOffset(160, 80), Parent = parent20})
        local v211 = ui.Button({Name = "Lobby", Text = "LOBBY", TextSize = 28, Style = "Dark", LayoutOrder = 3, Size = UDim2.fromOffset(220, 80), Parent = parent20})

        local function padDefault()
            --[[
              name: padDefault
              line: 824
              upvalues:
                v209 (copy, index: 1)
                v210 (copy, index: 2)
                v211 (copy, index: 3)
            ]]
            for _, v214 in {v209, v210, v211} do
                if v214.Instance.Visible then
                    return v214.Instance
                end
            end

            return nil
        end

        for _, v216 in {v209, v210, v211} do
            v216.Instance:GetPropertyChangedSignal("Visible"):Connect(
                function()
                    --[[
                      line: 833
                      upvalues:
                        v207 (ref,  index: 1)
                        a4 (copy, index: 2)
                    ]]
                    if v207 then
                        task.defer(a4.MenuManager.Reselect)
                    end
                end
            )
        end

        local count = 0
        local count2 = 0
        local v219 = false

        do
            local function stopCountdown()
                --[[
                  name: stopCountdown
                  line: 847
                  upvalues:
                    count (ref,  index: 1)
                    v210 (copy, index: 2)
                    v219 (ref,  index: 3)
                ]]
                count += 1
                v210.Instance.Visible = v219
            end
        end

        do
            local function searching()
                --[[
                  name: searching
                  line: 855
                  upvalues:
                    state (copy, index: 1)
                ]]
                return state.Get("Queued") == true
            end
        end

        local function paintSearch()
            --[[
              name: paintSearch
              line: 858
              upvalues:
                v207 (ref,  index: 1)
                count2 (ref,  index: 2)
                state (copy, index: 3)
                v219 (ref,  index: 4)
                count (ref,  index: 5)
                v210 (copy, index: 6)
                v209 (copy, index: 7)
                localPlayer (copy, index: 8)
            ]]
            if not v207 then
                return
            end

            count2 += 1
            local v223 = count2

            if state.Get("Queued") == true then
                if not v219 then
                    count += 1
                    v219 = true
                end

                local v224 = state.Get("QueueFound") == true
                v210.Instance.Visible = not v224

                if v224 then
                    v209:SetText("MATCH FOUND")
                else
                    task.spawn(
                        function()
                            --[[
                              line: 875
                              upvalues:
                                v223 (copy, index: 1)
                                count2 (ref,  index: 2)
                                v207 (ref,  index: 3)
                                state (copy, index: 4)
                                v209 (copy, index: 5)
                            ]]
                            local v225, state2
                            local v227 = -1
                            v225, state2 = v223, state

                            while v225 == count2 and v207 do
                                if state.Get("Queued") ~= true then
                                    break
                                end

                                local v228 = tonumber(state.Get("QueuedAt"))

                                if v228 then
                                    state2 = state
                                else
                                    v228 = state.Now()
                                    state2 = state
                                end

                                local v229 = math.max(0, (math.floor(state2.Now() - v228)))

                                if v229 ~= v227 then
                                    v209:SetText(string.format("SEARCHING  %d:%02d", v229 // 60, v229 % 60))
                                    v227 = v229
                                end

                                task.wait(0.2)
                                v225, state2 = v223, state
                            end
                        end
                    )
                end
            elseif v219 then
                task.delay(
                    2,
                    function()
                        --[[
                          line: 890
                          upvalues:
                            v223 (copy, index: 1)
                            count2 (ref,  index: 2)
                            v207 (ref,  index: 3)
                            v219 (ref,  index: 4)
                            state (copy, index: 5)
                            localPlayer (copy, index: 6)
                            v209 (copy, index: 7)
                            v210 (copy, index: 8)
                        ]]
                        if v223 == count2 and v207 and v219 then
                            local v230 = state.Get("Queued") == true

                            if not v230 and localPlayer:GetAttribute("Teleporting") ~= true then
                                v219 = false
                                v209:SetText("PLAY AGAIN")
                                v210.Instance.Visible = false
                            end
                        end
                    end
                )
            end
        end

        state.AttrChanged:Connect(
            function(a231)
                --[[
                  line: 899
                  upvalues:
                    paintSearch (copy, index: 1)
                ]]
                if a231 == "Queued" or a231 == "QueueFound" then
                    paintSearch()
                end
            end
        )

        local function playAgain(a233)
            --[[
              name: playAgain
              line: 905
              upvalues:
                v206 (ref,  index: 1)
                v219 (ref,  index: 2)
                count (ref,  index: 3)
                v210 (copy, index: 4)
                v209 (copy, index: 5)
                a4 (copy, index: 6)
                ui (copy, index: 7)
                v207 (ref,  index: 8)
                state (copy, index: 9)
                localPlayer (copy, index: 10)
                v208 (ref,  index: 11)
            ]]
            if v206 or v219 then
                return
            end

            count += 1
            v210.Instance.Visible = v219
            v206 = true
            v209:SetText("JOINING…")
            local v234 = a4.QueueAction("PlayAgain", "results", ui.PressKind(a233, v209.Instance))
            v206 = false

            if v234 then
                v219 = true
                v210.Instance.Visible = true

                task.delay(
                    10,
                    function()
                        --[[
                          line: 921
                          upvalues:
                            v219 (ref,  index: 1)
                            v207 (ref,  index: 2)
                            state (copy, index: 3)
                            localPlayer (copy, index: 4)
                            v208 (ref,  index: 5)
                        ]]
                        if v219 and v207 then
                            local v235 = state.Get("Queued") == true

                            if not v235 and localPlayer:GetAttribute("Teleporting") ~= true then
                                v219 = false
                                v208()
                            end
                        end
                    end
                )

                return
            end

            v209:SetText("PLAY AGAIN")
        end

        local function startCountdown(a237: number?)
            --[[
              name: startCountdown
              line: 931
              upvalues:
                count (ref,  index: 1)
                v210 (copy, index: 2)
                v219 (ref,  index: 3)
                state (copy, index: 4)
                playAgain (copy, index: 5)
                v209 (copy, index: 6)
                ui (copy, index: 7)
            ]]
            local v238
            count += 1
            v210.Instance.Visible = v219

            if type(a237) == "number" then
                v238 = a237
            else
                v238 = state.Now() + 12
            end

            local v239 = count
            v210.Instance.Visible = true

            task.spawn(
                function()
                    --[[
                      line: 938
                      upvalues:
                        v239 (copy, index: 1)
                        count (ref,  index: 2)
                        v238 (ref,  index: 3)
                        state (copy, index: 4)
                        playAgain (copy, index: 5)
                        v209 (copy, index: 6)
                        ui (copy, index: 7)
                    ]]
                    local v240
                    local ceilingValue = -1
                    v240 = v239

                    while v240 == count do
                        local ceilingValue2 = math.ceil(v238 - state.Now())

                        if ceilingValue2 <= 0 then
                            playAgain()
                            return
                        end

                        if ceilingValue2 ~= ceilingValue then
                            ceilingValue = ceilingValue2
                            v209:SetText("PLAY AGAIN  " .. ceilingValue2)

                            if ceilingValue2 <= 3 then
                                ui.Bump(v209.Label, 0.12)
                            end
                        end

                        task.wait(0.1)
                        v240 = v239
                    end
                end
            )
        end

        v209.Activated:Connect(playAgain)

        do
            local function onCancel()
                --[[
                  name: onCancel
                  line: 958
                  upvalues:
                    v206 (ref,  index: 1)
                    v219 (ref,  index: 2)
                    a4 (copy, index: 3)
                    v209 (copy, index: 4)
                    v210 (copy, index: 5)
                    count (ref,  index: 6)
                ]]
                local v244

                if v206 then
                    return
                end

                if not v219 then
                    count += 1
                    v210.Instance.Visible = v219
                    v209:SetText("PLAY AGAIN")
                    v210.Instance.Visible = false

                    return
                end

                v206 = true
                local v245, v246 = a4.QueueAction("CancelPlayAgain")
                v206 = false

                if v245 then
                    v219 = false
                    v209:SetText("PLAY AGAIN")
                    v210.Instance.Visible = false

                    return
                end

                local toast = a4.Toast

                if type(v246) ~= "string" then
                    v244 = "Too late: the next match is starting"
                else
                    v244 = v246
                end

                toast(v244, "info")
            end

            v210.Activated:Connect(onCancel)

            v199.Activated:Connect(
                function()
                    --[[
                      line: 980
                      upvalues:
                        streakLost (ref,  index: 1)
                        v201 (ref,  index: 2)
                        count (ref,  index: 3)
                        v210 (copy, index: 4)
                        v219 (ref,  index: 5)
                        v209 (copy, index: 6)
                        economy (copy, index: 7)
                        paintRestore (copy, index: 8)
                    ]]
                    if streakLost and not v201 then
                        count += 1
                        v210.Instance.Visible = v219
                        v209:SetText("PLAY AGAIN")
                        economy.Buy(streakLost.key)
                        paintRestore()
                    end
                end
            )

            economy.Changed:Connect(paintRestore)

            economy.Event:Connect(
                function(a248, a249)
                    --[[
                      line: 989
                      upvalues:
                        streakLost (ref,  index: 1)
                        v201 (ref,  index: 2)
                        paintRestore (copy, index: 3)
                        ui (copy, index: 4)
                        v199 (copy, index: 5)
                    ]]
                    if a248 == "StreakRestored" and streakLost then
                        v201 = tonumber(a249.streak) or streakLost.lost
                        paintRestore()
                        ui.Pop(v199.Instance, 1.1)
                    end
                end
            )

            v211.Activated:Connect(
                function()
                    --[[
                      line: 996
                      upvalues:
                        v206 (ref,  index: 1)
                        count (ref,  index: 2)
                        v210 (copy, index: 3)
                        v219 (ref,  index: 4)
                        state (copy, index: 5)
                        a4 (copy, index: 6)
                        v208 (ref,  index: 7)
                    ]]
                    if v206 then
                        return
                    end

                    count += 1
                    v210.Instance.Visible = v219

                    if state.InMatch() then
                        v206 = true
                        a4.QueueAction("LeaveMatch")
                        v206 = false
                    end

                    v208()
                end
            )

            local function memberRow(a251, options, a253: boolean, mvpId)
                --[[
                  name: memberRow
                  line: 1010
                  upvalues:
                    portraits (copy, index: 1)
                    RankArt (copy, index: 2)
                    state (copy, index: 3)
                    colors (copy, index: 4)
                    theme (copy, index: 5)
                    ui (copy, index: 6)
                    PlayerCard (copy, index: 7)
                    placeName (copy, index: 8)
                ]]
                local v255
                local v256
                a251.frame.Visible = options ~= nil

                if not options then
                    return
                end

                portraits.Apply(a251.img, options, 60)
                RankArt.SetEmblem(a251.rankPip, RankArt.Ranks.RankOf(tonumber(options.trophies) or 0))
                local name = a251.name

                if type(options.tribe) ~= "table" or type(options.tribe.tag) ~= "string" then
                    v255 = ""
                else
                    v255 = "[" .. options.tribe.tag .. "] "
                end

                name.Text = v255 .. tostring(options.name or "?")
                local enabled = options.id == state.MyId()
                local name2 = a251.name

                if enabled then
                    v256 = colors.Accent
                else
                    v256 = if a253 then theme.Lighten(colors.Ally, 0.2) else theme.Lighten(colors.Enemy, 0.15)
                end

                name2.TextColor3 = v256
                a251.stroke.Enabled = enabled
                a251.inner.BackgroundTransparency = enabled and 0.25 or 0.45
                local visible = mvpId ~= false and mvpId ~= nil and options.id == mvpId
                a251.star.Visible = visible
                a251.cells[1].Text = tostring((options.kills or 0))
                a251.cells[2].Text = tostring((options.deaths or 0))
                a251.cells[3].Text = tostring((options.assists or 0))
                a251.cells[4].Text = ui.FormatNumber((options.damage or 0))
                local v261 = PlayerCard.BannerOf(options)
                a251.banner.Frame.Visible = v261 ~= PlayerCard.DEFAULT_BANNER

                if a251.banner.Frame.Visible then
                    a251.banner:Set(v261)
                end

                PlayerCard.SetTitle(a251.title, PlayerCard.TitleOf(options))
                placeName(a251)
            end

            local count3 = 0

            local function animateXp(a264, a265: number)
                --[[
                  name: animateXp
                  line: 1038
                  upvalues:
                    state (copy, index: 1)
                    v112 (copy, index: 2)
                    v113 (copy, index: 3)
                    v115 (copy, index: 4)
                    ui7 (copy, index: 5)
                    ui (copy, index: 6)
                    count3 (ref,  index: 7)
                    a4 (copy, index: 8)
                    v111 (copy, index: 9)
                    v117 (copy, index: 10)
                ]]
                local v266 = tonumber(a264.levelBefore) or state.Level()
                local v267 = tonumber(a264.levelAfter) or v266
                local number = tonumber(a264.xpBefore) or 0
                local number2 = tonumber(a264.xpAfter) or 0

                local function need(a271)
                    --[[
                      name: need
                      line: 1043
                      upvalues:
                        v266 (copy, index: 1)
                        a264 (copy, index: 2)
                        v267 (copy, index: 3)
                        state (copy, index: 4)
                    ]]
                    if a271 == v266 and tonumber(a264.xpToNextBefore) then
                        return a264.xpToNextBefore
                    end

                    if a271 == v267 and tonumber(a264.xpToNextAfter) then
                        return a264.xpToNextAfter
                    end

                    return state.XpToNext(a271)
                end

                v112.Text = tostring(v266)
                v113.Text = "LEVEL " .. v266
                v115.Set(number / math.max(1, need(v266)), true)
                ui7.Text = string.format("%s / %s XP", ui.FormatNumber(number), ui.FormatNumber(need(v266)))
                task.wait(0.4)
                local v272 = v266

                while v272 < v267 and a265 == count3 do
                    v115.Set(1, false, TweenInfo.new(0.7, Enum.EasingStyle.Quad))
                    ui7.Text = string.format("%s / %s XP", ui.FormatNumber(need(v272)), ui.FormatNumber(need(v272)))
                    a4.Sounds.Play("XP_Tick")
                    task.wait(0.72)

                    if a265 ~= count3 then
                        return
                    end

                    v272 += 1
                    v112.Text = tostring(v272)
                    v113.Text = "LEVEL " .. v272
                    ui7.Text = string.format("0 / %s XP", ui.FormatNumber(need(v272)))
                    ui.Pop(v111, 1.7)
                    v117.Visible = true
                    ui.Pop(v117, 2)
                    a4.Sounds.Play("LevelUp")

                    task.delay(
                        1.1,
                        function()
                            --[[
                              line: 1073
                              upvalues:
                                a265 (copy, index: 1)
                                count3 (ref,  index: 2)
                                v117 (copy, index: 3)
                            ]]
                            if a265 == count3 then
                                v117.Visible = false
                            end
                        end
                    )

                    v115.Set(0, true)
                    task.wait(0.35)
                end

                if a265 ~= count3 then
                    return
                end

                v115.Set(number2 / math.max(1, need(v267)), false, TweenInfo.new(0.8, Enum.EasingStyle.Quad))
                a4.Sounds.Play("XP_Tick")
                ui7.Text = string.format("%s / %s XP", ui.FormatNumber(number2), ui.FormatNumber(need(v267)))
            end

            local function animateTrophies(a274, a275: number)
                --[[
                  name: animateTrophies
                  line: 1088
                  upvalues:
                    paintRank (copy, index: 1)
                    v142 (copy, index: 2)
                    v133 (copy, index: 3)
                    colors (copy, index: 4)
                    v138 (copy, index: 5)
                    formattedText (ref,  index: 6)
                    count3 (ref,  index: 7)
                    ui (copy, index: 8)
                    ranks (copy, index: 9)
                    v131 (copy, index: 10)
                    v129 (copy, index: 11)
                    a4 (copy, index: 12)
                ]]
                local v276
                local formattedText2
                local number = tonumber(a274.before) or 0
                local number2 = tonumber(a274.after) or 0
                paintRank(number, true)
                v142(number, true)
                local v280 = tonumber(a274.delta) or number2 - number
                local unranked = a274.unranked == true
                v133.Text = unranked and "UNRANKED"
                    or a274.floor == true and v280 == 0 and "SAFE"
                    or (if 0 <= v280 then "+" .. v280 else tostring(v280))
                v133.TextSize = unranked and 18 or 26

                if not (0 < v280) then
                    v276 = if v280 < 0 then colors.Danger else colors.TextDim
                else
                    v276 = colors.Success
                end

                v133.TextColor3 = v276
                v133.TextTransparency = 1
                v138.Visible = false

                if a274.party ~= "gap" then
                    if type(a274.party) ~= "number" then
                        formattedText2 = nil
                    else
                        formattedText2 = string.format("PARTY  ·  %d%%", a274.party)
                    end
                else
                    formattedText2 = "PARTY RANK GAP"
                end

                if const text = v138:FindFirstChild("Text") then
                    text.Text = formattedText2 or formattedText or ""
                end

                task.delay(
                    1.15,
                    function()
                        --[[
                          line: 1108
                          upvalues:
                            a275 (copy, index: 1)
                            count3 (ref,  index: 2)
                            v133 (copy, index: 3)
                            ui (copy, index: 4)
                            formattedText (ref,  index: 5)
                            unranked (copy, index: 6)
                            formattedText2 (copy, index: 7)
                            v138 (copy, index: 8)
                            v142 (copy, index: 9)
                            number2 (copy, index: 10)
                            ranks (copy, index: 11)
                            number (copy, index: 12)
                            v131 (copy, index: 13)
                            paintRank (copy, index: 14)
                            v129 (copy, index: 15)
                            v280 (copy, index: 16)
                            a4 (copy, index: 17)
                        ]]
                        if a275 ~= count3 then
                            return
                        end

                        v133.TextTransparency = 0
                        ui.Pop(v133, 1.6)

                        if formattedText and not unranked or formattedText2 then
                            task.defer(
                                function()
                                    --[[
                                      line: 1116
                                      upvalues:
                                        a275 (copy, index: 1)
                                        count3 (ref,  index: 2)
                                        v133 (copy, index: 3)
                                        v138 (copy, index: 4)
                                    ]]
                                    if a275 == count3 then
                                        local v283 = not (0 < v133.AbsoluteSize.X) and 1
                                            or v133.AbsoluteSize.X / v133.Size.X.Offset
                                        v138.Position = UDim2.new(1, -(math.ceil(v133.TextBounds.X / v283) + 8), 0, 2)
                                        v138.Visible = true
                                    end
                                end
                            )
                        end

                        v142(number2)

                        if ranks.RankOf(number2) == ranks.RankOf(number) then
                            paintRank(number2, false)
                        else
                            local set = v131.Set
                            local v285 = not (number < number2) and 0 or 1
                            set(v285, false, TweenInfo.new(0.5, Enum.EasingStyle.Quad))

                            task.delay(
                                0.55,
                                function()
                                    --[[
                                      line: 1128
                                      upvalues:
                                        a275 (copy, index: 1)
                                        count3 (ref,  index: 2)
                                        paintRank (copy, index: 3)
                                        number2 (copy, index: 4)
                                        v131 (copy, index: 5)
                                        ui (copy, index: 6)
                                        v129 (copy, index: 7)
                                    ]]
                                    if a275 == count3 then
                                        paintRank(number2, true)
                                        v131.Set(0, true)
                                        paintRank(number2, false)
                                        ui.Pop(v129, 1.4)
                                    end
                                end
                            )
                        end

                        if 0 < v280 then
                            a4.Sounds.Play("Coin")
                        end
                    end
                )
            end

            local count4 = 0

            local function show(a288)
                --[[
                  name: show
                  line: 1146
                  upvalues:
                    state (copy, index: 1)
                    v21 (copy, index: 2)
                    colors (copy, index: 3)
                    GunGame (copy, index: 4)
                    layoutRows (copy, index: 5)
                    v22 (copy, index: 6)
                    Config (ref,  index: 7)
                    formattedText (ref,  index: 8)
                    v42 (copy, index: 9)
                    v107 (copy, index: 10)
                    parent3 (copy, index: 11)
                    placeModeTag (copy, index: 12)
                    parent4 (copy, index: 13)
                    ui (copy, index: 14)
                    v54 (copy, index: 15)
                    memberRow (copy, index: 16)
                    paintPips (copy, index: 17)
                    parent9 (copy, index: 18)
                    portraits (copy, index: 19)
                    ui5 (copy, index: 20)
                    parent10 (copy, index: 21)
                    theme (copy, index: 22)
                    ui6 (copy, index: 23)
                    parent11 (copy, index: 24)
                    v125 (copy, index: 25)
                    v18 (ref,  index: 26)
                    parent2 (copy, index: 27)
                    scaleObj (copy, index: 28)
                    streakLost (ref,  index: 29)
                    v201 (ref,  index: 30)
                    parent19 (copy, index: 31)
                    a4 (copy, index: 32)
                    ui14 (copy, index: 33)
                    v199 (copy, index: 34)
                    paintRestore (copy, index: 35)
                    paintDrop (copy, index: 36)
                    drop2 (ref,  index: 37)
                    parent17 (copy, index: 38)
                    parent16 (copy, index: 39)
                    v114 (copy, index: 40)
                    parent12 (copy, index: 41)
                    v119 (copy, index: 42)
                    parent13 (copy, index: 43)
                    fonts (copy, index: 44)
                    ui8 (copy, index: 45)
                    v207 (ref,  index: 46)
                    count3 (ref,  index: 47)
                    v206 (ref,  index: 48)
                    v219 (ref,  index: 49)
                    v209 (copy, index: 50)
                    v210 (copy, index: 51)
                    paintSearch (copy, index: 52)
                    v211 (copy, index: 53)
                    count4 (ref,  index: 54)
                    parent14 (copy, index: 55)
                    v115 (copy, index: 56)
                    ui7 (copy, index: 57)
                    v112 (copy, index: 58)
                    v113 (copy, index: 59)
                    parent (copy, index: 60)
                    ui2 (copy, index: 61)
                    padDefault (copy, index: 62)
                    startCountdown (copy, index: 63)
                    parent5 (copy, index: 64)
                    parent20 (copy, index: 65)
                    animateXp (copy, index: 66)
                    animateTrophies (copy, index: 67)
                    v167 (copy, index: 68)
                ]]
                local v289
                local v290
                local number, v292
                local v293
                local stringFormat
                local v295
                local v296
                local rankDrop

                local compare = function(options, options2)
                    --[[
                      line: 1232
                    ]]
                    if (options.kills or 0) ~= (options2.kills or 0) then
                        local kills = options.kills or 0
                        return (options2.kills or 0) < kills
                    end

                    local damage = options.damage or 0

                    return (options2.damage or 0) < damage
                end

                local match = state.Match
                local v304 = type(a288.you) == "table" and a288.you or {}
                local custom = a288.custom == true or v304.custom == true
                local v306 = custom or a288.lobbyOnly == true
                local teamKey = state.MyTeam()
                local v308 = if v304.won ~= nil then v304.won == true else a288.winnerTeam == teamKey
                local v309 = a288.winnerTeam == 0
                v21.Text = v309 and "DRAW" or v308 and "VICTORY" or "DEFEAT"

                if v309 then
                    v289 = colors.Bone
                else
                    v289 = if v308 then colors.Accent else colors.Enemy
                end

                v21.TextColor3 = v289
                local v310 = a288.ffa == true or a288.mode == "gungame"
                local number2 = tonumber(v304.placement)

                if v310 and number2 and 1 < number2 then
                    local v312
                    v21.Text = GunGame.Ordinal(number2) .. " PLACE"

                    if number2 ~= 2 then
                        v312 = if number2 == 3 then Color3.fromRGB(214, 136, 78) else colors.Bone
                    else
                        v312 = Color3.fromRGB(206, 216, 232)
                    end

                    v21.TextColor3 = v312
                end

                local v313 = match ~= nil and state.TeamSize(match.teams) == 1 and not v310
                local v314 = not v310 and (a288.mode == "1v1" or v313 and (state.IsDuel() or not custom))
                local v315 = not v310
                if v315 then
                    v315 = not v314

                    if v315 then
                        local v316

                        if type(a288.mode) ~= "string" then
                            v316 = state.MatchMode()
                        else
                            v316 = a288.mode
                        end

                        v315 = v316 == "2v2"
                    end
                end

                layoutRows(v313, v310)
                v22.Visible = v314 or v315 or v310
                local text = v22:FindFirstChild("Text")
                text.Text = v310 and "GUN GAME" or v315 and "2V2" or "1V1"

                if v310 then
                    v290 = Color3.fromRGB(150, 98, 18)
                else
                    v290 = if v315 then Color3.fromRGB(26, 128, 118) else colors.Accent
                end

                v22.BackgroundColor3 = v290

                if const v318 = v314 and "1v1" or v315 and "2v2" or nil then
                    number = nil

                    pcall(
                        function()
                            --[[
                              line: 545
                              upvalues:
                                Config (ref,  index: 1)
                                number (ref,  index: 2)
                                v318 (copy, index: 3)
                            ]]
                            if type(Config.TrophyMult) ~= "function" then
                                if v318 == "1v1" then
                                    number = tonumber(Config.DUEL_TROPHY_MULT)
                                end
                            else
                                number = tonumber(Config.TrophyMult(v318))
                            end
                        end
                    )

                    if number == nil and v318 == "1v1" then
                        number = 0.5
                    end

                    v292 = if number and number < 1 then math.floor((number * 100) + 0.5) else nil
                else
                    v292 = nil
                end

                if v292 then
                    formattedText = if v315 then string.format("2V2  ·  %d%%", v292) else string.format("1V1  ·  %d%%", v292)
                else
                    formattedText = nil
                end

                v42[3].Text = v310 and "STEP" or "A"
                v107.Text = v310 and "WINNER" or "MVP"

                if v310 then
                    local v319 = tonumber(v304.steps) or GunGame.Steps()
                    local v320
                    local clampedValue = math.clamp((tonumber(v304.step) or 1), 1, v319)
                    parent3.Text = string.format("WEAPON %d / %d  ·  %d ELIMINATIONS", clampedValue, v319, (tonumber(v304.kills)
                        or 0))
                    placeModeTag()
                    parent4:ClearAllChildren()

                    for index = 1, v319 do
                        local v323
                        local newUi = ui.new
                        local v325 = {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, (index - ((v319 + 1) / 2)) * 22, 0, 0), Size = UDim2.fromOffset(18, 10)}

                        if index <= clampedValue then
                            v323 = if v308 then colors.Gold else colors.Accent
                        else
                            v323 = Color3.fromRGB(52, 56, 68)
                        end

                        v325.BackgroundColor3 = v323
                        v325[1] = (ui.Corner(3))
                        v325.Parent = parent4
                        newUi("Frame", v325)
                    end

                    if type(a288.standings) ~= "table" then
                        v320 = GunGame.Standings(state.AllMembers(match))
                    else
                        v320 = a288.standings
                    end

                    for v326, v327 in v54 do
                        local v328
                        local v329 = v320[v326]

                        if type(v329) == "table" then
                            v328 = state.FindMember(v329.id) or v329
                        else
                            v328 = nil
                        end

                        local v330 = v328 ~= nil and v328.id == state.MyId()
                        memberRow(v327, v328, v330, a288.mvpId)

                        if v328 and type(v329) == "table" then
                            local step
                            local v332
                            local v333
                            v327.cells[1].Text = tostring((v329.kills or v328.kills or 0))
                            v327.cells[2].Text = tostring((v329.deaths or v328.deaths or 0))
                            step = if const step2 = v329.step then step2 else v328.step
                            local clampedValue2 = math.clamp((tonumber(step) or 1), 1, v319)
                            v327.cells[3].Text = string.format("%d/%d", clampedValue2, v319)
                            local cell = v327.cells[3]

                            if v319 <= clampedValue2 then
                                v332 = colors.Gold
                            else
                                v332 = colors.Text
                            end

                            cell.TextColor3 = v332
                            v327.cells[4].Text = ui.FormatNumber((v329.damage or v328.damage or 0))
                            local v337 = tonumber(v329.placement) or v326
                            v327.place.Text = GunGame.Ordinal(v337)
                            local place = v327.place

                            if v337 == 1 then
                                v333 = colors.Gold
                            elseif v337 ~= 2 then
                                v333 = if v337 == 3 then Color3.fromRGB(214, 136, 78) else colors.TextMuted
                            else
                                v333 = Color3.fromRGB(206, 216, 232)
                            end

                            place.TextColor3 = v333
                            v327.star.Visible = false
                        end
                    end
                elseif match then
                    local team = match.teams[teamKey]
                    local team2 = match.teams[3 - teamKey]
                    parent3.Text = if v314 then string.format("YOU   %d  -  %d   OPPONENT", (team.score or 0), (team2.score
                        or 0)) else string.format("YOUR TEAM   %d  -  %d   ENEMY TEAM", (team.score or 0), (team2.score
                        or 0))
                    placeModeTag()
                    local score = team.score or 0
                    local score2 = team2.score or 0
                    local v343 = match.roundsToWin or state.DEFAULT_ROUNDS_TO_WIN
                    paintPips(score, score2, (math.clamp(v343, 1, 9)))
                else
                    parent3.Text = ""
                end

                if v310 then
                    v293 = {}
                else
                    v293 = {teamKey, 3 - teamKey}
                end

                for v344, teamKey2 in v293 do
                    local v346 = {}

                    if match then
                        for _, member in match.teams[teamKey2].members do
                            table.insert(v346, member)
                        end
                    end

                    table.sort(v346, compare)

                    for index = 1, 3 do
                        memberRow(v54[((v344 - 1) * 3) + index], v346[index], v344 == 1, a288.mvpId)
                    end
                end

                local member, v351 = state.FindMember(a288.mvpId)
                local v352 = member ~= nil
                parent9.Visible = v352

                if member then
                    local v353
                    portraits.Apply(ui5, member, 150)
                    parent10.Text = tostring(member.name)

                    if member.id ~= state.MyId() then
                        v353 = if state.IsAllyTeam(v351) then theme.Lighten(colors.Ally, 0.2) else theme.Lighten(colors.Enemy, 0.15)
                    else
                        v353 = colors.Accent
                    end

                    parent10.TextColor3 = v353
                    ui6.Text = if v310 then string.format("STEP %d / %d  ·  %d ELIMS  ·  %d DEATHS", math.clamp(tonumber(member.step)
                        or 1, 1, GunGame.Steps()), GunGame.Steps(), (member.kills or 0), (member.deaths or 0)) else string.format("%d ELIMS  ·  %d DEATHS  ·  %s DMG", (member.kills
                        or 0), (member.deaths or 0), ui.FormatNumber(member.damage or 0))
                end

                v352 = UDim2.fromOffset
                local v354 = member and 130 or 0
                parent11.Position = v352(0, v354)
                local v355 = false

                if v125 ~= nil then
                    v355 = v125.Set
                    local v356 = if custom then nil else v304.quests
                    v355 = v355(v356)
                end

                v18 = not v355 and 1200 or 1220 + v125.CARD_W
                parent2.Size = UDim2.fromOffset(v18, 744)
                local v357 = ui.CanvasSize()
                scaleObj.Scale = math.min(1, (v357.X - 24) / v18, (v357.Y - 12) / 744)
                local drop = type(v304.drop) == "table" and type(v304.drop.stacks) == "table" and v304.drop
                    or nil
                local streakLost2 = type(v304.streakLost) == "table" and v304.streakLost or nil

                if not streakLost2 or type(streakLost2.lost) ~= "number" or type(streakLost2.key) ~= "string" then
                    streakLost = nil
                else
                    streakLost = streakLost2
                end

                v201 = nil
                local v360 = streakLost ~= nil or streakLost2 ~= nil and type(streakLost2.credited) == "number"
                parent19.Visible = v360

                if not streakLost2 or type(streakLost2.credited) ~= "number" then
                    v199.Instance.Visible = true
                else
                    a4.Loc.Rich(ui14, string.format("<font color=\"#FFC478\">%d</font> WIN STREAK KEPT<br/><font size=\"13\" color=\"#8C93A5\">Your saved streak restore was used</font>", streakLost2.credited))
                    v199.Instance.Visible = false
                end

                paintRestore()

                if drop then
                    paintDrop(drop)
                else
                    drop2 = nil
                    parent17.Visible = false
                end

                parent16.Size = UDim2.fromOffset(v18, 58)
                parent19.Position = UDim2.fromOffset(v18 - 480, 0)
                v360 = UDim2.fromOffset
                local v361 = if parent19.Visible then v18 - 500 else v18
                parent17.Size = v360(v361, 58)
                parent16.Visible = parent17.Visible or parent19.Visible
                v114.Text = custom and "" or "+" .. ui.FormatNumber(tonumber(v304.xp) or 0) .. " XP"
                local number3 = tonumber(v304.streak) or 0
                parent12.Visible = 2 <= number3
                v119.Text = number3 .. " WIN STREAK"

                for _, child in parent13:GetChildren() do
                    if child:IsA("GuiObject") then
                        child:Destroy()
                    end
                end

                if type(v304.lines) == "table" then
                    for layoutOrder, line in v304.lines do
                        if 8 < layoutOrder then
                            break
                        end

                        if type(line) == "table" then
                            ui.new("TextLabel", {TextSize = 15, Text = string.format("%s  +%d XP", tostring((line.label
                                or "")), (tonumber(line.xp) or 0)), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = layoutOrder, Parent = parent13})
                        end
                    end
                end

                if type(v304.keys) == "table" and not custom then
                    for v367, v368 in {{"levelUp", "Level up  +%d KEYS"}, {"firstWin", "First win of the day  +%d KEYS"}} do
                        local flooredValue = math.floor((tonumber(v304.keys[v368[1]]) or 0))

                        if 0 < flooredValue then
                            ui.new("TextLabel", {TextSize = 15, Name = "Keys_" .. v368[1], Text = string.format(v368[2], flooredValue), FontFace = fonts.Bold, TextColor3 = Color3.fromRGB(255, 206, 92), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 100 + v367, Parent = parent13})
                        end
                    end
                end

                local season = v304.season

                if type(season) == "table" and not custom and 0 < (tonumber(season.xp) or 0) then
                    local formattedText2
                    local Season = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Season"))
                    local flooredValue = math.floor((tonumber(season.xp) or 0))
                    local flooredValue2 = math.floor((tonumber(season.levelAfter) or 0))

                    if math.floor((tonumber(season.levelBefore) or 0)) < flooredValue2 then
                        formattedText2 = string.format("Season level %d!", flooredValue2)
                    else
                        formattedText2 = "Season"
                    end

                    local newUi = ui.new
                    local v376 = {Name = "Season", TextSize = 15, LayoutOrder = 90}
                    local stringFormat2 = string.format
                    local v378 = ui.FormatNumber(flooredValue)
                    local v379 = season.boosted and " (2X)" or ""
                    v376.Text = stringFormat2("%s  +%s XP%s", formattedText2, v378, v379)
                    v376.FontFace = fonts.Bold
                    v376.TextColor3 = Season.COLORS.Aurora
                    v376.TextXAlignment = Enum.TextXAlignment.Left
                    v376.TextTruncate = Enum.TextTruncate.AtEnd
                    v376.Parent = parent13
                    newUi("TextLabel", v376)
                    local flooredValue3 = math.floor((tonumber(season.bonus) or 0))

                    if 0 < flooredValue3 then
                        ui.new("TextLabel", {Name = "SeasonBonus", TextSize = 15, LayoutOrder = 91, Text = string.format("+%d DAILY BONUS (%d/%d)", flooredValue3, math.floor((tonumber(season.bonusN)
                            or 1)), (math.floor(tonumber(season.bonusMax) or 6))), FontFace = fonts.Bold, TextColor3 = Season.COLORS.Aurora, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent13})
                    end
                end

                if v304.botMatch == true
                    and not (custom)
                    and (type(season) ~= "table" or not (0 < (tonumber(season.xp) or 0)))
                then
                    ui.new("TextLabel", {Name = "SeasonWithheld", Text = "NO SEASON XP THIS MATCH", TextSize = 15, LayoutOrder = 90, FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent13})
                end

                local gunReward = v304.gunReward

                if type(gunReward) == "table" and not custom then
                    local Skins = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Skins"))
                    local v383 = Skins.Get(gunReward.skin)
                    local v384 = math.max(1, (math.floor((tonumber(gunReward.goal) or 5))))
                    local flooredValue = math.floor((tonumber(gunReward.wins) or 0))
                    local text2 = nil

                    if v383 then
                        if gunReward.unlocked then
                            text2 = string.format("%s skin unlocked!", v383.name)
                        elseif flooredValue < v384 then
                            text2 = string.format("%s skin  %d / %d wins", v383.name, flooredValue, v384)
                        end
                    end

                    if text2 then
                        ui.new("TextLabel", {Name = "GunReward", TextSize = 15, LayoutOrder = 110, Text = text2, FontFace = fonts.Bold, TextColor3 = Skins.Rarity("exclusive").color, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent13})
                    end
                end

                if type(v304.challenges) == "table" and 0 < #v304.challenges and not custom then
                    local Skins = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Skins"))

                    for v388, challenge in v304.challenges do
                        local v390 = type(challenge) == "table" and Skins.Challenge(challenge.id) or nil

                        if const v391 = v390 and Skins.Get(v390.skin) then
                            local flooredValue
                            local flooredValue4 = math.floor((tonumber(challenge.value) or 0))

                            if v390.kind ~= "streak" or challenge.unlocked then
                                flooredValue = flooredValue4
                            else
                                flooredValue = math.floor((tonumber(challenge.streakNow) or flooredValue4))
                            end

                            local newUi = ui.new
                            local v395 = {TextSize = 15, Name = "Challenge_" .. v390.id, Text = if challenge.unlocked then string.format("%s skin unlocked!", v391.name) else string.format("%s skin  %d / %d %s", v391.name, flooredValue, v390.goal, v390.unit)}
                            v395.FontFace = fonts.Bold
                            v395.TextColor3 = Skins.Rarity("exclusive").color
                            v395.TextXAlignment = Enum.TextXAlignment.Left
                            v395.TextTruncate = Enum.TextTruncate.AtEnd
                            v395.LayoutOrder = 110 + v388
                            v395.Parent = parent13
                            newUi("TextLabel", v395)
                        end
                    end
                end

                local tribe = v304.tribe
                ui8.Visible = false

                if type(tribe) == "table" and type(tribe.tag) == "string" then
                    local text3

                    if tribe.split then
                        text3 = string.format("[%s]  no Glory: tribemates on both teams", tribe.tag)
                    else
                        local formattedText3
                        stringFormat = string.format
                        local tag = tribe.tag
                        local number4 = tonumber(tribe.renown) or 0
                        local number5 = tonumber(tribe.mates) or 1

                        if not (1 < number5) then
                            formattedText3 = ""
                        else
                            local stringFormat3 = string.format
                            local v403 = not (3 <= tribe.mates) and "1.5" or "2"
                            formattedText3 = stringFormat3("  (x%s with tribemates)", v403)
                        end

                        text3 = stringFormat("[%s]  +%d Glory%s", tag, number4, formattedText3)
                    end

                    ui8.Text = text3
                    ui8.Visible = not custom
                end

                v207 = true
                count3 += 1
                local v404 = count3
                a4.SetHudHidden("MatchEnd", true)
                a4.MenuManager.PushMouse("MatchEnd")
                v206 = false
                v219 = false
                v209:SetText("PLAY AGAIN")
                v210.Instance.Visible = false
                v209.Instance.Visible = not v306

                if state.Get("Queued") == true then
                    paintSearch()
                end

                local style = v306 and "Primary" or "Dark"
                v211:SetStyle(style)
                local v406 = v211.Instance
                local udim2FromOffset = UDim2.fromOffset
                local v408 = v306 and 320 or 220
                v406.Size = udim2FromOffset(v408, 80)
                v211:SetText("LOBBY")
                count4 += 1

                if custom or v310 or type(v304.trophies) ~= "table" then
                    v406 = nil
                else
                    v406 = v304.trophies
                end

                parent14.Visible = v406 ~= nil
                local v409 = 98

                if v406 then
                    parent14.Position = UDim2.fromOffset(16, v409)
                    v295 = v409 + 44
                else
                    v295 = v409
                end

                parent12.Position = UDim2.fromOffset(16, v295 + 2)
                ui8.Position = UDim2.new(1, -16, 0, v295 + 4)

                if parent12.Visible or ui8.Visible then
                    v295 += 46
                end

                local v410 = v295 + 4
                parent13.Position = UDim2.fromOffset(16, v410)
                local count = 0

                for _, child in parent13:GetChildren() do
                    if child:IsA("TextLabel") then
                        count += 1
                    end
                end

                local v414 = math.max(1, (math.ceil(count / 2)))
                local clampedValue = math.clamp(math.floor(((290 - v410) - 10 - ((v414 - 1) * 3)) / v414), 16, 22)

                if not (20 <= clampedValue) then
                    v296 = 2
                else
                    v296 = 3
                end

                if const grid = parent13:FindFirstChild("Grid") then
                    grid.CellSize = UDim2.new(0.5, -6, 0, clampedValue)
                    grid.CellPadding = UDim2.fromOffset(12, v296)
                end

                for _, child in parent13:GetChildren() do
                    if child:IsA("TextLabel") then
                        child.TextSize = math.min(15, clampedValue - 3)
                    end
                end

                parent13.Size = UDim2.new(1, -32, 0, v414 * (clampedValue + v296))
                local udim2FromOffset2 = UDim2.fromOffset
                local v420 = custom and 106 or 290
                parent11.Size = udim2FromOffset2(480, v420)
                v115.Frame.Visible = not custom
                local udim2FromOffset3 = UDim2.fromOffset
                local v422 = custom and 52 or 74
                ui7.Position = udim2FromOffset3(100, v422)
                ui7.TextSize = custom and 16 or 15

                if custom then
                    local name
                    v112.Text = tostring((tonumber(v304.levelAfter) or state.Level()))
                    v113.Text = "CUSTOM MATCH"
                    local v424 = a4.Custom and a4.Custom.State()
                    ui7.AutoLocalize = false

                    if type(v424) ~= "table" or type(v424.name) ~= "string" then
                        name = ""
                    else
                        name = v424.name
                    end

                    ui7.Text = name
                end

                local function openResults(a426: boolean)
                    --[[
                      name: openResults
                      line: 1524
                      upvalues:
                        v404 (copy, index: 1)
                        count3 (ref,  index: 2)
                        v207 (ref,  index: 3)
                        parent (copy, index: 4)
                        ui2 (copy, index: 5)
                        ui (copy, index: 6)
                        theme (copy, index: 7)
                        a4 (copy, index: 8)
                        padDefault (copy, index: 9)
                        v306 (copy, index: 10)
                        count4 (ref,  index: 11)
                        a288 (copy, index: 12)
                        state (copy, index: 13)
                        v211 (copy, index: 14)
                        v304 (copy, index: 15)
                        v219 (ref,  index: 16)
                        startCountdown (copy, index: 17)
                        parent2 (copy, index: 18)
                        v21 (copy, index: 19)
                        parent3 (copy, index: 20)
                        parent5 (copy, index: 21)
                        parent9 (copy, index: 22)
                        parent11 (copy, index: 23)
                        v355 (copy, index: 24)
                        v125 (copy, index: 25)
                        v54 (copy, index: 26)
                        parent20 (copy, index: 27)
                        parent12 (copy, index: 28)
                        custom (copy, index: 29)
                        animateXp (copy, index: 30)
                        v406 (copy, index: 31)
                        animateTrophies (copy, index: 32)
                        parent16 (copy, index: 33)
                        v167 (copy, index: 34)
                    ]]
                    if v404 ~= count3 or not v207 then
                        return
                    end

                    parent.Visible = true
                    ui2.Visible = true
                    ui2.BackgroundTransparency = 1
                    ui.Tween(ui2, theme.Tween.Slow, {BackgroundTransparency = 0.25})
                    a4.MenuManager.PushFocus("MatchEnd", padDefault)

                    if v306 then
                        local v427 = count4

                        if const number = tonumber(a288.closesAt) then
                            task.spawn(
                                function()
                                    --[[
                                      line: 1538
                                      upvalues:
                                        v427 (copy, index: 1)
                                        count4 (ref,  index: 2)
                                        v207 (ref,  index: 3)
                                        number (copy, index: 4)
                                        state (copy, index: 5)
                                        v211 (copy, index: 6)
                                    ]]
                                    local v429, ceilingValue
                                    local ceilingValue2 = -1
                                    v429 = v427

                                    while v429 == count4 and v207 do
                                        ceilingValue = math.ceil(number - state.Now())

                                        if ceilingValue <= 0 then
                                            break
                                        end

                                        if ceilingValue ~= ceilingValue2 then
                                            v211:SetText("LOBBY  " .. ceilingValue)
                                            ceilingValue2 = ceilingValue
                                        end

                                        task.wait(0.1)
                                        v429 = v427
                                    end
                                end
                            )
                        end
                    elseif v304.inactive ~= true then
                        local v432 = tonumber(a288.autoRequeueAt)

                        if a426 then
                            v432 = math.max((v432 or 0), state.Now() + 15)

                            if type(a288.closesAt) == "number" then
                                v432 = math.min(v432, a288.closesAt - 3)
                            end
                        end

                        if not v219 then
                            startCountdown(v432)
                        end
                    end

                    ui.Unfade(parent2)
                    v21.TextTransparency = 0
                    ui.Pop(v21, 2.2, theme.Tween.Slam)
                    ui.Enter(parent3, Vector2.new(0, 20), 0.25)
                    ui.Enter(parent5, Vector2.new(-40, 0), 0.35)
                    ui.Enter(parent9, Vector2.new(40, 0), 0.45)
                    ui.Enter(parent11, Vector2.new(40, 0), 0.55)

                    if v355 and v125 then
                        v125.Play(
                            function()
                                --[[
                                  line: 1575
                                  upvalues:
                                    v404 (copy, index: 1)
                                    count3 (ref,  index: 2)
                                    v207 (ref,  index: 3)
                                ]]
                                return v404 == count3 and v207
                            end,
                            0.6
                        )
                    end

                    for v433, v434 in v54 do
                        ui.Enter(v434.inner, Vector2.new(-24, 0), (v433 * 0.05) + 0.45, UDim2.new())
                    end

                    ui.Enter(parent20, Vector2.new(0, 30), 0.8)

                    task.delay(
                        1,
                        function()
                            --[[
                              line: 1583
                              upvalues:
                                v404 (copy, index: 1)
                                count3 (ref,  index: 2)
                                parent12 (copy, index: 3)
                                ui (copy, index: 4)
                            ]]
                            if v404 ~= count3 then
                                return
                            end

                            if parent12.Visible then
                                ui.Pop(parent12, 1.5)
                            end
                        end
                    )

                    task.delay(
                        0.9,
                        function()
                            --[[
                              line: 1591
                              upvalues:
                                v404 (copy, index: 1)
                                count3 (ref,  index: 2)
                                custom (copy, index: 3)
                                animateXp (copy, index: 4)
                                v304 (copy, index: 5)
                            ]]
                            if v404 == count3 and not custom then
                                animateXp(v304, v404)
                            end
                        end
                    )

                    if v406 then
                        animateTrophies(v406, v404)
                    end

                    if parent16.Visible then
                        ui.Enter(parent16, Vector2.new(0, 20), 0.7)

                        for v435, v436 in v167 do
                            if v436.frame.Visible then
                                local scaleObj = ui.GetScaleObj(v436.frame)
                                scaleObj.Scale = 0
                                local v438 = {Scale = 1}
                                ui.Tween(scaleObj, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, (v435 * 0.06) + 0.8), v438)
                            end
                        end
                    end
                end

                parent.Visible = false
                ui2.Visible = false
                local dropReveal = a4.DropReveal

                if type(v304.rankDrop) == "table" and type(v304.rankDrop.stacks) == "table" then
                    rankDrop = v304.rankDrop
                else
                    rankDrop = nil
                end

                local function playMatchDrop()
                    --[[
                      name: playMatchDrop
                      line: 1616
                      upvalues:
                        drop (copy, index: 1)
                        dropReveal (copy, index: 2)
                        openResults (copy, index: 3)
                    ]]
                    return drop ~= nil
                        and dropReveal ~= nil
                        and dropReveal.Play(
                            drop,
                            {
                                source = "match",
                                onDone = (function()
                                    --[[
                                      name: onDone
                                      line: 1619
                                      upvalues:
                                        openResults (copy, index: 1)
                                    ]]
                                    openResults(true)
                                end)
                            }
                        )
                end

                local v441 = rankDrop ~= nil
                    and dropReveal ~= nil
                    and dropReveal.Play(
                        rankDrop,
                        {
                            source = "match",
                            onDone = (function(a442)
                                --[[
                                  name: onDone
                                  line: 1626
                                  upvalues:
                                    playMatchDrop (copy, index: 1)
                                    openResults (copy, index: 2)
                                ]]
                                if a442 ~= "interrupted" and playMatchDrop() then
                                    return
                                end

                                openResults(true)
                            end)
                        }
                    )

                v441 = v441 or playMatchDrop()

                if not v441 then
                    openResults(false)
                end
            end

            v208 = function(a443)
                --[[
                  line: 1641
                  upvalues:
                    v207 (ref,  index: 1)
                    v219 (ref,  index: 2)
                    count2 (ref,  index: 3)
                    count3 (ref,  index: 4)
                    count4 (ref,  index: 5)
                    count (ref,  index: 6)
                    v210 (copy, index: 7)
                    a4 (copy, index: 8)
                    parent (copy, index: 9)
                    ui2 (copy, index: 10)
                    ui (copy, index: 11)
                    theme (copy, index: 12)
                    parent2 (copy, index: 13)
                ]]
                if not v207 then
                    return
                end

                v207 = false
                v219 = false
                count2 += 1
                count3 += 1
                count4 += 1
                count += 1
                v210.Instance.Visible = v219
                a4.SetHudHidden("MatchEnd", false)
                a4.MenuManager.PopMouse("MatchEnd")
                a4.MenuManager.PopFocus("MatchEnd")

                if a443 then
                    parent.Visible = false
                    ui2.Visible = false

                    return
                end

                ui.Tween(ui2, theme.Tween.Close, {BackgroundTransparency = 1})
                ui.FadeOut(parent2, TweenInfo.new(0.2))

                task.delay(
                    0.22,
                    function()
                        --[[
                          line: 1661
                          upvalues:
                            v207 (ref,  index: 1)
                            parent (copy, index: 2)
                            ui2 (copy, index: 3)
                        ]]
                        if not v207 then
                            parent.Visible = false
                            ui2.Visible = false
                        end
                    end
                )

                task.delay(
                    0.6,
                    function()
                        --[[
                          line: 1669
                          upvalues:
                            v207 (ref,  index: 1)
                            ui (copy, index: 2)
                            parent2 (copy, index: 3)
                        ]]
                        if not v207 then
                            ui.Unfade(parent2)
                        end
                    end
                )
            end

            ui.Unfade(parent2)

            for _, v445 in {parent3, parent5, parent9, parent11, parent20, parent16} do
                ui.Unfade(v445)
            end

            if v125 then
                ui.Unfade(v125.Frame)
            end

            a4.OnMatchEvent(
                function(a446, a447)
                    --[[
                      line: 1685
                      upvalues:
                        localPlayer (copy, index: 1)
                        show (copy, index: 2)
                        v208 (ref,  index: 3)
                    ]]
                    if a446 == "MatchEnd" and type(a447) == "table" then
                        local matchId = localPlayer:GetAttribute("MatchId")

                        task.delay(
                            1.2,
                            function()
                                --[[
                                  line: 1690
                                  upvalues:
                                    localPlayer (copy, index: 1)
                                    matchId (copy, index: 2)
                                    show (copy, index: 3)
                                    a447 (copy, index: 4)
                                ]]
                                local total = 0

                                while localPlayer:GetAttribute("ReplayPlaying") == true and total < 40 do
                                    total += task.wait(0.1)
                                end

                                if 0 < total then
                                    if localPlayer:GetAttribute("State") ~= "Match" then
                                        return
                                    end
                                end

                                if localPlayer:GetAttribute("MatchId") ~= matchId then
                                    return
                                end

                                show(a447)
                            end
                        )

                        return
                    end

                    if a446 == "MatchStart" then
                        v208(true)
                    end
                end
            )

            state.AttrChanged:Connect(
                function(a450)
                    --[[
                      line: 1709
                      upvalues:
                        v207 (ref, index: 1)
                        v208 (ref, index: 2)
                    ]]
                    if v207 and a450 == "MatchId" then
                        v208(true)
                    end
                end
            )

            state.PlayerStateChanged:Connect(
                function(a451)
                    --[[
                      line: 1714
                      upvalues:
                        v207 (ref, index: 1)
                        v208 (ref, index: 2)
                    ]]
                    if v207 and a451 == "Lobby" then
                        v208()
                    end
                end
            )

            a4.Debug.matchEndCancel = function()
                --[[
                  line: 1721
                  upvalues:
                    onCancel (copy, index: 1)
                    v209 (copy, index: 2)
                    v210 (copy, index: 3)
                    v219 (ref,  index: 4)
                ]]
                onCancel()
                return {again = v209.Label.Text, cancel = v210.Instance.Visible, joining = v219}
            end

            a4.Debug.matchEndClose = function()
                --[[
                  line: 1725
                  upvalues:
                    v208 (ref, index: 1)
                ]]
                v208()
                return true
            end
        end
    end)
}