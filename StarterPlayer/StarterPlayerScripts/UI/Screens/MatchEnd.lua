local players = game:GetService("Players")
local RankArt = require(script.Parent.Parent.RankArt)
local GunGame = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("GunGame"))

return {
    Init = (function(a4)
        --[[
          name: Init
          line: 40
          upvalues:
            players (copy, index: 1)
            RankArt (copy, index: 2)
            GunGame (copy, index: 3)
        ]]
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
        local v17 = ui.CanvasSize()
        scaleObj.Scale = math.min(1, (v17.X - 24) / 1200, (v17.Y - 12) / 744)

        ui.ScaleChanged:Connect(
            function()
                --[[
                  name: applyFit
                  line: 65
                  upvalues:
                    ui (copy, index: 1)
                    scaleObj (copy, index: 2)
                ]]
                local v18 = ui.CanvasSize()
                scaleObj.Scale = math.min(1, (v18.X - 24) / 1200, (v18.Y - 12) / 744)
            end
        )

        local v19 = ui.DisplayText({Name = "Title", Text = "VICTORY", TextSize = 110, StrokeThickness = 5, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(900, 110), TextColor3 = colors.Accent, Parent = parent2})
        v17 = ui.Pill("1V1", colors.Accent, {Name = "ModeTag", Height = 26, TextSize = 17, PadX = 10, ZIndex = 3, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0.5, -200, 0, 126), Parent = parent2})
        v17.Visible = false
        local parent3 = ui.new("TextLabel", {Name = "Score", Text = "", TextSize = 30, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 108), Size = UDim2.fromOffset(900, 36), FontFace = fonts.Title, TextColor3 = colors.Text, Parent = parent2})
        ui.TextStroke(colors.Void, 2.5, 0.1).Parent = parent3

        local function placeModeTag()
            --[[
              name: placeModeTag
              line: 110
              upvalues:
                parent3 (copy, index: 1)
                v17 (copy, index: 2)
            ]]
            local v22 = if 0 < parent3.Size.X.Offset and 0 < parent3.AbsoluteSize.X then parent3.AbsoluteSize.X / parent3.Size.X.Offset else 1
            v17.Position = UDim2.new(0.5, -math.ceil((parent3.TextBounds.X / v22) / 2) - 14, 0, 126)
        end

        parent3:GetPropertyChangedSignal("TextBounds"):Connect(placeModeTag)
        parent3:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeModeTag)
        local parent4 = ui.new("Frame", {Name = "RoundPips", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 144), Size = UDim2.fromOffset(300, 10), Parent = parent2})

        local function paintPips(score, score2, clampedValue: number)
            --[[
              name: paintPips
              line: 125
              upvalues:
                parent4 (copy, index: 1)
                colors (copy, index: 2)
                ui (copy, index: 3)
            ]]
            parent4:ClearAllChildren()

            for index = 1, 2 do
                local score3 = if index == 1 then score else score2
                local v30 = if index == 1 then colors.Ally else colors.Enemy

                for index2 = 1, clampedValue do
                    local newUi = ui.new
                    local v33 = {AnchorPoint = Vector2.new(0.5, 0)}
                    local newUDim2 = UDim2.new
                    local v35 = if index == 1 then -30 - (index2 - 1) * 22 else (index2 - 1) * 22 + 30
                    v33.Position = newUDim2(0.5, v35, 0, 0)
                    v33.Size = UDim2.fromOffset(18, 10)
                    v33.BackgroundColor3 = if index2 <= score3 then v30 else Color3.fromRGB(52, 56, 68)
                    v33[1] = (ui.Corner(3))
                    v33.Parent = parent4
                    newUi("Frame", v33)
                end
            end
        end

        local parent5 = ui.Panel({Name = "Board", BackgroundTransparency = 0.1, Position = UDim2.fromOffset(0, 160), Size = UDim2.fromOffset(700, 420), Trim = colors.Accent, Parent = parent2})
        local parent6 = ui.new("Frame", {Name = "Header", Position = UDim2.fromOffset(20, 12), Size = UDim2.new(1, -40, 0, 22), Parent = parent5})
        local v38 = {{"K", 400}, {"D", 470}, {"A", 530}, {"DMG", 600}}
        ui.new("TextLabel", {Text = "FIGHTER", TextSize = 15, Size = UDim2.fromOffset(300, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent6})
        local v39 = {}

        for _, v41 in v38 do
            v39[#v39 + 1] = ui.new("TextLabel", {TextSize = 15, Position = UDim2.fromOffset(v41[2] - 20, 0), Size = UDim2.fromOffset(70, 22), Text = v41[1], FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = parent6})
        end

        local v42 = {}

        for index = 1, 6 do
            local v44 = (index - 1) * 60 + 42
            local v45 = not (3 < index) and 0 or 10
            local v46 = v44 + v45
            local ui3 = ui.new("Frame", {Name = "Row" .. index, Position = UDim2.fromOffset(12, v46), Size = UDim2.new(1, -24, 0, 54), Parent = parent5})
            local ui4 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, (ui.Corner(10)), Parent = ui3})
            local stroke = ui.Stroke(colors.Accent, 2.5, 0)
            stroke.Parent = ui4
            local img = ui.new("ImageLabel", {Name = "Img", Position = UDim2.fromOffset(6, 5), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, (ui.Corner(theme.Radius.Pill)), Parent = ui4})
            local name = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 22, Position = UDim2.fromOffset(60, 0), Size = UDim2.fromOffset(250, 54), FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui4})
            local star = ui.Image(ui.Assets.Icons.Star, {Name = "Mvp", Visible = false, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 318, 0.5, 0), Size = UDim2.fromOffset(26, 26), ImageColor3 = colors.Gold, Parent = ui4})
            local cells = {}

            for v54, v55 in v38 do
                cells[v54] = ui.new("TextLabel", {Text = "0", TextSize = 24, Position = UDim2.fromOffset(v55[2] - 32, 0), Size = UDim2.fromOffset(70, 54), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = ui4})
            end

            v42[index] = {frame = ui3, inner = ui4, stroke = stroke, img = img, name = name, star = star, cells = cells, rankPip = RankArt.Emblem(1, 24, {ZIndex = 3, Position = UDim2.fromOffset(32, 30), Parent = ui4}), place = ui.new("TextLabel", {Name = "Place", Text = "", TextSize = 20, Visible = false, Position = UDim2.fromOffset(4, 0), Size = UDim2.fromOffset(48, 54), FontFace = fonts.Display, TextColor3 = colors.TextDim, Parent = ui4})}
        end

        local parent7 = ui.new("Frame", {Name = "Vs", Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(1, -60, 0, 24), Parent = parent5})

        for x = 0, 1 do
            local newUi = ui.new
            local v59 = {AnchorPoint = Vector2.new(x, 0.5), Position = UDim2.fromScale(x, 0.5), Size = UDim2.new(0.5, -34, 0, 2), BackgroundColor3 = colors.Divider}
            local gradient = ui.Gradient
            local color3 = Color3.new(1, 1, 1)
            local color32 = Color3.new(1, 1, 1)
            local newNumberSequence = NumberSequence.new
            local v64 = x ~= 0 and 0.2 or 1
            local v65 = x ~= 0 and 1 or 0.2
            v59[1] = (gradient(color3, color32, 0, newNumberSequence(v64, v65)))
            v59.Parent = parent7
            newUi("Frame", v59)
        end

        ui.new("TextLabel", {Name = "Text", Text = "VS", TextSize = 22, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.TextMuted, Parent = parent7})

        local function layoutRows(a67: boolean, a68: boolean)
            --[[
              name: layoutRows
              line: 264
              upvalues:
                parent5 (copy, index: 1)
                v42 (copy, index: 2)
                parent7 (copy, index: 3)
            ]]
            local v69
            local visible = a67 and not a68
            local v71 = visible and 84 or 54
            local v72 = visible and 66 or 44
            local v73 = math.floor((((parent5.Size.Y.Offset - 42) - 12) - 212) / 2) + 42

            if a68 then
                v69 = 46
            else
                v69 = 0
            end

            for v74, v75 in v42 do
                local v76
                local v77
                local v78

                if visible then
                    v76 = if v74 <= 3 then v73 else v73 + 84 + 44
                else
                    local v79 = (v74 - 1) * 60 + 42
                    local v80 = 3 < v74 and not a68 and 10 or 0
                    v76 = v79 + v80
                end

                v75.frame.Position = UDim2.fromOffset(12, v76)
                v75.frame.Size = UDim2.new(1, -24, 0, v71)
                v75.img.Size = UDim2.fromOffset(v72, v72)
                local img = v75.img
                local udim2FromOffset = UDim2.fromOffset
                local v83 = visible and 9 or 6
                img.Position = udim2FromOffset(v83 + v69, (math.floor((v71 - v72) / 2)))
                local name = v75.name
                udim2FromOffset = UDim2.fromOffset

                if visible then
                    v77 = 22
                else
                    v77 = 16
                end

                name.Position = udim2FromOffset((v72 + v77) + v69, 0)
                local name2 = v75.name
                udim2FromOffset = UDim2.fromOffset

                if visible then
                    v78 = 226
                    visible = v71
                else
                    v78 = 250
                    visible = v71
                end

                name2.Size = udim2FromOffset(v78 - v69, visible)
                v75.place.Visible = a68 == true
                v75.name.TextSize = visible and 27 or 22

                for _, cell in v75.cells do
                    cell.Size = UDim2.fromOffset(70, v71)
                    cell.TextSize = visible and 30 or 24
                end

                local v88 = visible and 30 or 24
                v75.rankPip.Size = UDim2.fromOffset(v88, v88)
                v75.rankPip.Position = if visible then UDim2.fromOffset(((v72 + 9) - v88) + 6, ((math.floor((v71 - v72) / 2) + v72) - v88) + 4) else UDim2.fromOffset(v69 + 32, 30)
            end

            parent7.Visible = visible
            parent7.Position = UDim2.new(0.5, 0, 0, (v73 + 84) + 22)
        end

        local parent8 = ui.new("Frame", {Name = "Right", Position = UDim2.fromOffset(720, 160), Size = UDim2.fromOffset(480, 420), Parent = parent2})
        local parent9 = ui.Panel({Name = "Mvp", BackgroundTransparency = 0.1, StrokeTransparency = 0.4, Size = UDim2.fromOffset(480, 118), StrokeColor = colors.Gold, Parent = parent8})
        local ui5 = ui.new("ImageLabel", {Name = "Img", Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(94, 94), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Gold, 3, 0.1)), Parent = parent9})
        ui.Image(ui.Assets.Icons.Star, {Position = UDim2.fromOffset(122, 12), Size = UDim2.fromOffset(28, 28), ImageColor3 = colors.Gold, Parent = parent9})
        local v92 = ui.DisplayText({Text = "MVP", TextSize = 30, StrokeThickness = 2, Position = UDim2.fromOffset(156, 10), Size = UDim2.fromOffset(200, 32), TextColor3 = colors.Gold, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent9})
        local parent10 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 28, Position = UDim2.fromOffset(122, 44), Size = UDim2.fromOffset(340, 32), FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent9})
        ui.TextStroke(colors.Void, 1.5, 0.3).Parent = parent10
        local ui6 = ui.new("TextLabel", {Name = "Stats", Text = "", TextSize = 18, Position = UDim2.fromOffset(122, 78), Size = UDim2.fromOffset(340, 24), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent9})
        local parent11 = ui.Panel({Name = "Rewards", BackgroundTransparency = 0.1, Position = UDim2.fromOffset(0, 130), Size = UDim2.fromOffset(480, 290), Trim = colors.Accent, Parent = parent8})
        local v96, v97 = ui.LevelBadge(1, 78, {Position = UDim2.fromOffset(12, 14), Parent = parent11})
        local v98 = ui.DisplayText({Name = "LevelWord", Text = "LEVEL 1", TextSize = 28, StrokeThickness = 2, Position = UDim2.fromOffset(100, 14), Size = UDim2.fromOffset(260, 32), TextXAlignment = Enum.TextXAlignment.Left, Parent = parent11})
        local v99 = ui.DisplayText({Name = "XpGain", Text = "+0 XP", TextSize = 26, StrokeThickness = 2, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 16), Size = UDim2.fromOffset(160, 30), TextColor3 = colors.Xp, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent11})
        local v100 = ui.Bar({Name = "XpBar", Position = UDim2.fromOffset(100, 54), Size = UDim2.new(1, -116, 0, 18), Color = colors.Xp, Parent = parent11})
        local ui7 = ui.new("TextLabel", {Name = "XpText", Text = "", TextSize = 15, Position = UDim2.fromOffset(100, 74), Size = UDim2.new(1, -116, 0, 18), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent11})
        local v102 = ui.DisplayText({Name = "LevelUp", Text = "LEVEL UP!", TextSize = 44, StrokeThickness = 3, Visible = false, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(240, 62), Size = UDim2.fromOffset(300, 50), TextColor3 = colors.Accent, Parent = parent11})
        local parent12 = ui.new("Frame", {Name = "Streak", Visible = false, Position = UDim2.fromOffset(16, 108), Size = UDim2.fromOffset(220, 44), Parent = parent11})
        ui.Image(ui.Assets.Icons.Fire, {Size = UDim2.fromOffset(40, 40), Parent = parent12})
        local v104 = ui.DisplayText({Text = "3 WIN STREAK", TextSize = 26, StrokeThickness = 2, Position = UDim2.fromOffset(44, 4), Size = UDim2.new(1, -44, 0, 36), TextColor3 = colors.Warning, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent12})
        local ui8 = ui.new("TextLabel", {Name = "Glory", Text = "", TextSize = 16, TextWrapped = true, Visible = false, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 108), Size = UDim2.fromOffset(220, 40), FontFace = fonts.Bold, TextColor3 = Color3.fromRGB(255, 196, 80), TextXAlignment = Enum.TextXAlignment.Right, Parent = parent11})
        local newUi = ui.new
        local newUi2 = ui.new
        local v108 = {Name = "Grid", CellSize = UDim2.new(0.5, -6, 0, 22), CellPadding = UDim2.fromOffset(12, 3), SortOrder = Enum.SortOrder.LayoutOrder}
        local parent13 = newUi("Frame", {Name = "Lines", Position = UDim2.fromOffset(16, 162), Size = UDim2.new(1, -32, 0, 104), (newUi2("UIGridLayout", v108)), Parent = parent11})
        local RankArt2 = require(script.Parent.Parent.RankArt)
        local ranks = RankArt2.Ranks
        local parent14 = ui.new("Frame", {Name = "Trophies", Visible = false, Position = UDim2.fromOffset(16, 102), Size = UDim2.new(1, -32, 0, 44), Parent = parent11})
        local v113 = RankArt2.Emblem(1, 44, {Parent = parent14})
        local ui9 = ui.new("TextLabel", {Name = "Rank", Position = UDim2.fromOffset(54, 0), Size = UDim2.fromOffset(230, 22), Text = "", FontFace = fonts.Display, TextSize = 20, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, (ui.TextStroke(colors.Void, 1.5, 0.4)), Parent = parent14})
        local v115 = ui.Bar({Name = "Bar", Position = UDim2.fromOffset(54, 24), Size = UDim2.fromOffset(220, 9), Color = colors.Gold, Parent = parent14})
        local ui10 = ui.new("TextLabel", {Name = "Next", Text = "", TextSize = 12, Position = UDim2.fromOffset(54, 33), Size = UDim2.fromOffset(220, 14), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent14})
        local v117 = ui.DisplayText({Name = "Delta", Text = "+0", TextSize = 26, StrokeThickness = 2, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, -3), Size = UDim2.fromOffset(120, 28), TextColor3 = colors.Success, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent14})
        local flooredValue = 50

        pcall(
            function()
                --[[
                  line: 507
                  upvalues:
                    flooredValue (ref, index: 1)
                ]]
                local Config = require(game:GetService("ReplicatedStorage").Shared.Config)

                if const number = tonumber(Config.DUEL_TROPHY_MULT) then
                    flooredValue = math.floor((number * 100) + 0.5)
                end
            end
        )

        local v121 = ui.Pill(string.format("1V1  ·  %d%%", flooredValue), Color3.fromRGB(64, 48, 14), {Name = "Duel", Height = 22, TextSize = 14, PadX = 8, TextColor = colors.Gold, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -64, 0, 1), Parent = parent14})
        v121.Visible = false
        local v122 = false
        local parent15 = ui.new("Frame", {Name = "Count", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 24), Size = UDim2.fromOffset(150, 20), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent14})
        RankArt2.Trophy(20, {LayoutOrder = 1, Parent = parent15})
        local ui11 = ui.new("TextLabel", {Name = "N", Text = "0", TextSize = 20, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent15})
        local v125 = ui.CountUp(
            ui11,
            function(a126)
                --[[
                  line: 546
                  upvalues:
                    ui (copy, index: 1)
                ]]
                return ui.FormatNumber(a126)
            end,
            1
        )

        local function paintRank(number: number?, a129: boolean)
            --[[
              name: paintRank
              line: 550
              upvalues:
                ranks (copy, index: 1)
                RankArt2 (copy, index: 2)
                v113 (copy, index: 3)
                ui9 (copy, index: 4)
                v115 (copy, index: 5)
                ui10 (copy, index: 6)
                ui (copy, index: 7)
            ]]
            local v130, v131, v132 = ranks.Progress(number)
            local textColor3 = RankArt2.Color(v130)
            RankArt2.SetEmblem(v113, v130)
            ui9.Text = string.upper(ranks.Get(v130).name)
            ui9.TextColor3 = textColor3
            v115.SetColor(textColor3)
            local set = v115.Set
            local v135 = not v132 and 1 or v131 / v132
            set(v135, a129, TweenInfo.new(0.9, Enum.EasingStyle.Quad))
            ui10.Text = not v132 and "TOP RANK"
                or string.format("%s / %s to %s", ui.FormatNumber(v131), ui.FormatNumber(v132), string.upper(ranks.Get(v130 + 1).name))
        end

        local economy = a4.Economy
        local parent16 = ui.new("Frame", {Name = "Economy", Position = UDim2.fromOffset(0, 592), Size = UDim2.fromOffset(1200, 58), Parent = parent2})
        local parent17 = ui.new("TextButton", {Name = "Drop", Visible = false, Size = UDim2.fromOffset(700, 58), Parent = parent16})
        ui.Panel({Name = "Bg", BackgroundTransparency = 0.1, Size = UDim2.fromScale(1, 1), Parent = parent17})
        local scaleObj2 = ui.GetScaleObj(parent17, "HoverScale")
        local v140 = ui.Image(ui.Assets.Fx.Gem, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(34, 34), ImageColor3 = colors.Accent, Parent = parent17})
        local ui12 = ui.new("TextLabel", {Name = "Title", Text = "DROP", TextSize = 18, Position = UDim2.fromOffset(54, 8), Size = UDim2.fromOffset(170, 22), FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent17})
        local ui13 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 14, Position = UDim2.fromOffset(54, 30), Size = UDim2.fromOffset(170, 18), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent17})
        local parent18 = ui.new("Frame", {Name = "Cards", Position = UDim2.fromOffset(222, 5), Size = UDim2.new(1, -230, 0, 48), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent17})
        local v144 = {}

        local function dTile(layoutOrder: number)
            --[[
              name: dTile
              line: 600
              upvalues:
                v144 (copy, index: 1)
                ui (copy, index: 2)
                parent18 (copy, index: 3)
                colors (copy, index: 4)
                fonts (copy, index: 5)
            ]]
            if const v147 = v144[layoutOrder] then
                return v147
            end

            local ui2 = ui.new("Frame", {Name = "Card" .. layoutOrder, Size = UDim2.fromOffset(92, 48), LayoutOrder = layoutOrder, Parent = parent18})
            local parent = ui.new("Frame", {Name = "Tile", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(9)), Parent = ui2})
            local grad = ui.Gradient(colors.Accent, colors.Panel, 115)
            grad.Parent = parent
            local icon = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.94, 0.94), Parent = parent})
            local count = ui.new("TextLabel", {Name = "N", Text = "x0", TextSize = 20, Position = UDim2.fromOffset(49, 2), Size = UDim2.fromOffset(44, 24), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui2})
            local v153 = {frame = ui2, grad = grad, icon = icon, count = count, tag = ui.new("TextLabel", {Name = "Tag", Text = "", TextSize = 12, Position = UDim2.fromOffset(49, 26), Size = UDim2.fromOffset(50, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui2})}
            v144[layoutOrder] = v153

            return v153
        end

        local drop2 = nil

        local function paintDrop(drop)
            --[[
              name: paintDrop
              line: 618
              upvalues:
                drop2 (ref,  index: 1)
                a4 (copy, index: 2)
                parent17 (copy, index: 3)
                colors (copy, index: 4)
                v140 (copy, index: 5)
                ui12 (copy, index: 6)
                ui13 (copy, index: 7)
                v144 (copy, index: 8)
                weaponIcon (copy, index: 9)
                dTile (copy, index: 10)
                economy (copy, index: 11)
                theme (copy, index: 12)
            ]]
            local v157
            local v158
            drop2 = drop
            local dropReveal = a4.DropReveal
            local v160 = if dropReveal and dropReveal.Normalize then dropReveal.Normalize(drop) else nil
            parent17.Visible = (v160 ~= nil) and (0 < #v160.stacks)

            if not v160 then
                return
            end

            if v160.kind ~= "golden" then
                v157 = if v160.kind == "victory" then colors.Accent else Color3.fromRGB(150, 180, 226)
            else
                v157 = colors.Gold
            end

            v140.ImageColor3 = v157
            ui12.Text = (v160.kind ~= "golden" and (v160.kind ~= "victory" and "DROP" or "VICTORY DROP"))
                or "GOLDEN DROP"
            ui12.TextColor3 = v157:Lerp(Color3.new(1, 1, 1), 0.35)
            local v161 = 0
            v158 = v161

            for _, stack in v160.stacks do
                v158 += stack.shards
            end

            ui13.Text = string.format("+%d shards", v158)

            for stackKey = 1, math.max(#v160.stacks, #v144) do
                local stack = v160.stacks[stackKey]

                if 5 < stackKey or not stack then
                    if const v166 = v144[stackKey] then
                        v166.frame.Visible = false
                        weaponIcon.Set(v166.icon, nil)
                    end
                else
                    local v167 = dTile(stackKey)
                    local v168 = if economy and economy.CategoryColor then economy.CategoryColor(stack.item) else colors.Accent
                    v167.frame.Visible = true
                    v167.grad.Color = ColorSequence.new(v168:Lerp(colors.Panel, 0.5), colors.PanelHi:Lerp(colors.Panel, 0.6))
                    weaponIcon.Set(v167.icon, stack.item, {outline = false, glow = false})
                    v167.count.Text = "x" .. stack.shards

                    if stack.unlocked then
                        v167.tag.Text = "NEW"
                        v167.tag.TextColor3 = colors.Gold
                    elseif stack.ready then
                        v167.tag.Text = "UPGRADE"
                        v167.tag.TextColor3 = theme.Lighten(colors.Success, 0.15)
                    elseif not (stack.levelBefore <= 0) then
                        v167.tag.Text = "LV " .. stack.levelBefore
                        v167.tag.TextColor3 = colors.TextDim
                    else
                        v167.tag.Text = string.format("%d/%d", stack.total, (stack.need or 0))
                        v167.tag.TextColor3 = colors.TextMuted
                    end
                end
            end
        end

        parent17.MouseEnter:Connect(
            function()
                --[[
                  line: 666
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
                  line: 671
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
                  line: 674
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
        local v172 = ui.Button({Name = "Restore", Text = "RESTORE", TextSize = 17, Style = "Success", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(186, 44), Parent = parent19})
        local streakLost = nil
        local v174 = nil

        local function paintRestore()
            --[[
              name: paintRestore
              line: 708
              upvalues:
                parent19 (copy, index: 1)
                streakLost (ref,  index: 2)
                v174 (ref,  index: 3)
                a4 (copy, index: 4)
                ui14 (copy, index: 5)
                v172 (copy, index: 6)
                economy (copy, index: 7)
            ]]
            if not parent19.Visible or not streakLost then
                return
            end

            local text

            if v174 then
                a4.Loc.Rich(ui14, string.format("<font color=\"#FFC478\">%d</font> WIN STREAK RESTORED", v174))
                v172:SetStyle("Dark")
                v172:SetEnabled(false)
                v172:SetText("✓ RESTORED")

                return
            end

            local v177 = economy.Pending(streakLost.key)
            a4.Loc.Rich(ui14, string.format("<font color=\"#FFC478\">%d</font> WIN STREAK LOST<br/><font size=\"13\" color=\"#8C93A5\">Bring it back: the offer lasts 24 hours</font>", streakLost.lost))
            v172:SetStyle("Success")
            v172:SetEnabled(not v177)

            if v177 then
                text = "RESTORING…"
            else
                text = "RESTORE  " .. economy.PriceText(streakLost.key)
            end

            v172:SetText(text)
        end

        local parent20 = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.fromOffset(800, 84), (ui.List(Enum.FillDirection.Horizontal, 20, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent2})
        local v179 = false
        local v180 = false
        local v181 = nil
        local v182 = ui.Button({Name = "PlayAgain", Text = "PLAY AGAIN", TextSize = 32, Style = "Primary", LayoutOrder = 1, PassInput = true, Size = UDim2.fromOffset(320, 80), Parent = parent20})
        local v183 = ui.Button({Name = "CancelAgain", Text = "CANCEL", TextSize = 24, Style = "Dark", LayoutOrder = 2, Visible = false, Size = UDim2.fromOffset(160, 80), Parent = parent20})
        local v184 = ui.Button({Name = "Lobby", Text = "LOBBY", TextSize = 28, Style = "Dark", LayoutOrder = 3, Size = UDim2.fromOffset(220, 80), Parent = parent20})

        local function padDefault()
            --[[
              name: padDefault
              line: 772
              upvalues:
                v182 (copy, index: 1)
                v183 (copy, index: 2)
                v184 (copy, index: 3)
            ]]
            for _, v187 in {v182, v183, v184} do
                if v187.Instance.Visible then
                    return v187.Instance
                end
            end

            return nil
        end

        for _, v189 in {v182, v183, v184} do
            v189.Instance:GetPropertyChangedSignal("Visible"):Connect(
                function()
                    --[[
                      line: 781
                      upvalues:
                        v180 (ref,  index: 1)
                        a4 (copy, index: 2)
                    ]]
                    if v180 then
                        task.defer(a4.MenuManager.Reselect)
                    end
                end
            )
        end

        local count = 0
        local count2 = 0
        local v192 = false

        local function stopCountdown()
            --[[
              name: stopCountdown
              line: 795
              upvalues:
                count (ref,  index: 1)
                v183 (copy, index: 2)
                v192 (ref,  index: 3)
            ]]
            count += 1
            v183.Instance.Visible = v192
        end

        local function searching()
            --[[
              name: searching
              line: 803
              upvalues:
                state (copy, index: 1)
            ]]
            return state.Get("Queued") == true
        end

        local function paintSearch()
            --[[
              name: paintSearch
              line: 806
              upvalues:
                v180 (ref,  index: 1)
                count2 (ref,  index: 2)
                state (copy, index: 3)
                v192 (ref,  index: 4)
                count (ref,  index: 5)
                v183 (copy, index: 6)
                v182 (copy, index: 7)
                localPlayer (copy, index: 8)
            ]]
            if not v180 then
                return
            end

            count2 += 1
            local v196 = count2

            if state.Get("Queued") == true then
                if not v192 then
                    count += 1
                    v192 = true
                end

                local v197 = state.Get("QueueFound") == true
                v183.Instance.Visible = not v197

                if v197 then
                    v182:SetText("MATCH FOUND")
                else
                    task.spawn(
                        function()
                            --[[
                              line: 823
                              upvalues:
                                v196 (copy, index: 1)
                                count2 (ref,  index: 2)
                                v180 (ref,  index: 3)
                                state (copy, index: 4)
                                v182 (copy, index: 5)
                            ]]
                            local v198, state2
                            local v200 = -1
                            v198, state2 = v196, state

                            while v198 == count2 and v180 do
                                if state.Get("Queued") ~= true then
                                    break
                                end

                                local v201 = tonumber(state.Get("QueuedAt"))

                                if v201 then
                                    state2 = state
                                else
                                    v201 = state.Now()
                                    state2 = state
                                end

                                local v202 = math.max(0, (math.floor(state2.Now() - v201)))

                                if v202 ~= v200 then
                                    v182:SetText(string.format("SEARCHING  %d:%02d", v202 // 60, v202 % 60))
                                    v200 = v202
                                end

                                task.wait(0.2)
                                v198, state2 = v196, state
                            end
                        end
                    )
                end
            elseif v192 then
                task.delay(
                    2,
                    function()
                        --[[
                          line: 838
                          upvalues:
                            v196 (copy, index: 1)
                            count2 (ref,  index: 2)
                            v180 (ref,  index: 3)
                            v192 (ref,  index: 4)
                            state (copy, index: 5)
                            localPlayer (copy, index: 6)
                            v182 (copy, index: 7)
                            v183 (copy, index: 8)
                        ]]
                        if v196 == count2 and v180 and v192 then
                            local v203 = state.Get("Queued") == true

                            if not v203 and localPlayer:GetAttribute("Teleporting") ~= true then
                                v192 = false
                                v182:SetText("PLAY AGAIN")
                                v183.Instance.Visible = false
                            end
                        end
                    end
                )
            end
        end

        state.AttrChanged:Connect(
            function(a204)
                --[[
                  line: 847
                  upvalues:
                    paintSearch (copy, index: 1)
                ]]
                if a204 == "Queued" or a204 == "QueueFound" then
                    paintSearch()
                end
            end
        )

        local function playAgain(a206)
            --[[
              name: playAgain
              line: 853
              upvalues:
                v179 (ref,  index: 1)
                v192 (ref,  index: 2)
                count (ref,  index: 3)
                v183 (copy, index: 4)
                v182 (copy, index: 5)
                a4 (copy, index: 6)
                ui (copy, index: 7)
                v180 (ref,  index: 8)
                state (copy, index: 9)
                localPlayer (copy, index: 10)
                v181 (ref,  index: 11)
            ]]
            if v179 or v192 then
                return
            end

            count += 1
            v183.Instance.Visible = v192
            v179 = true
            v182:SetText("JOINING…")
            local v207 = a4.QueueAction("PlayAgain", "results", ui.PressKind(a206, v182.Instance))
            v179 = false

            if v207 then
                v192 = true
                v183.Instance.Visible = true

                task.delay(
                    10,
                    function()
                        --[[
                          line: 869
                          upvalues:
                            v192 (ref,  index: 1)
                            v180 (ref,  index: 2)
                            state (copy, index: 3)
                            localPlayer (copy, index: 4)
                            v181 (ref,  index: 5)
                        ]]
                        if v192 and v180 then
                            local v208 = state.Get("Queued") == true

                            if not v208 and localPlayer:GetAttribute("Teleporting") ~= true then
                                v192 = false
                                v181()
                            end
                        end
                    end
                )

                return
            end

            v182:SetText("PLAY AGAIN")
        end

        local function startCountdown(a210: number?)
            --[[
              name: startCountdown
              line: 879
              upvalues:
                count (ref,  index: 1)
                v183 (copy, index: 2)
                v192 (ref,  index: 3)
                state (copy, index: 4)
                playAgain (copy, index: 5)
                v182 (copy, index: 6)
                ui (copy, index: 7)
            ]]
            local v211
            count += 1
            v183.Instance.Visible = v192

            if type(a210) == "number" then
                v211 = a210
            else
                v211 = state.Now() + 12
            end

            local v212 = count
            v183.Instance.Visible = true

            task.spawn(
                function()
                    --[[
                      line: 886
                      upvalues:
                        v212 (copy, index: 1)
                        count (ref,  index: 2)
                        v211 (ref,  index: 3)
                        state (copy, index: 4)
                        playAgain (copy, index: 5)
                        v182 (copy, index: 6)
                        ui (copy, index: 7)
                    ]]
                    local v213
                    local ceilingValue = -1
                    v213 = v212

                    while v213 == count do
                        local ceilingValue2 = math.ceil(v211 - state.Now())

                        if ceilingValue2 <= 0 then
                            playAgain()
                            return
                        end

                        if ceilingValue2 ~= ceilingValue then
                            ceilingValue = ceilingValue2
                            v182:SetText("PLAY AGAIN  " .. ceilingValue2)

                            if ceilingValue2 <= 3 then
                                ui.Bump(v182.Label, 0.12)
                            end
                        end

                        task.wait(0.1)
                        v213 = v212
                    end
                end
            )
        end

        v182.Activated:Connect(playAgain)

        local function onCancel()
            --[[
              name: onCancel
              line: 906
              upvalues:
                v179 (ref,  index: 1)
                v192 (ref,  index: 2)
                a4 (copy, index: 3)
                v182 (copy, index: 4)
                v183 (copy, index: 5)
                count (ref,  index: 6)
            ]]
            local v217

            if v179 then
                return
            end

            if not v192 then
                count += 1
                v183.Instance.Visible = v192
                v182:SetText("PLAY AGAIN")
                v183.Instance.Visible = false

                return
            end

            v179 = true
            local v218, v219 = a4.QueueAction("CancelPlayAgain")
            v179 = false

            if v218 then
                v192 = false
                v182:SetText("PLAY AGAIN")
                v183.Instance.Visible = false

                return
            end

            local toast = a4.Toast

            if type(v219) ~= "string" then
                v217 = "Too late: the next match is starting"
            else
                v217 = v219
            end

            toast(v217, "info")
        end

        v183.Activated:Connect(onCancel)

        v172.Activated:Connect(
            function()
                --[[
                  line: 928
                  upvalues:
                    streakLost (ref,  index: 1)
                    v174 (ref,  index: 2)
                    count (ref,  index: 3)
                    v183 (copy, index: 4)
                    v192 (ref,  index: 5)
                    v182 (copy, index: 6)
                    economy (copy, index: 7)
                    paintRestore (copy, index: 8)
                ]]
                if streakLost and not v174 then
                    count += 1
                    v183.Instance.Visible = v192
                    v182:SetText("PLAY AGAIN")
                    economy.Buy(streakLost.key)
                    paintRestore()
                end
            end
        )

        economy.Changed:Connect(paintRestore)

        economy.Event:Connect(
            function(a221, a222)
                --[[
                  line: 937
                  upvalues:
                    streakLost (ref,  index: 1)
                    v174 (ref,  index: 2)
                    paintRestore (copy, index: 3)
                    ui (copy, index: 4)
                    v172 (copy, index: 5)
                ]]
                if a221 == "StreakRestored" and streakLost then
                    v174 = tonumber(a222.streak) or streakLost.lost
                    paintRestore()
                    ui.Pop(v172.Instance, 1.1)
                end
            end
        )

        v184.Activated:Connect(
            function()
                --[[
                  line: 944
                  upvalues:
                    v179 (ref,  index: 1)
                    count (ref,  index: 2)
                    v183 (copy, index: 3)
                    v192 (ref,  index: 4)
                    state (copy, index: 5)
                    a4 (copy, index: 6)
                    v181 (ref,  index: 7)
                ]]
                if v179 then
                    return
                end

                count += 1
                v183.Instance.Visible = v192

                if state.InMatch() then
                    v179 = true
                    a4.QueueAction("LeaveMatch")
                    v179 = false
                end

                v181()
            end
        )

        local function memberRow(a224, options, a226: boolean, mvpId)
            --[[
              name: memberRow
              line: 958
              upvalues:
                portraits (copy, index: 1)
                RankArt (copy, index: 2)
                state (copy, index: 3)
                colors (copy, index: 4)
                theme (copy, index: 5)
                ui (copy, index: 6)
            ]]
            local v228
            local v229
            a224.frame.Visible = options ~= nil

            if not options then
                return
            end

            portraits.Apply(a224.img, options, 60)
            RankArt.SetEmblem(a224.rankPip, RankArt.Ranks.RankOf(tonumber(options.trophies) or 0))
            local name = a224.name

            if type(options.tribe) ~= "table" or type(options.tribe.tag) ~= "string" then
                v228 = ""
            else
                v228 = "[" .. options.tribe.tag .. "] "
            end

            name.Text = v228 .. tostring(options.name or "?")
            local enabled = options.id == state.MyId()
            local name2 = a224.name

            if enabled then
                v229 = colors.Accent
            else
                v229 = if a226 then theme.Lighten(colors.Ally, 0.2) else theme.Lighten(colors.Enemy, 0.15)
            end

            name2.TextColor3 = v229
            a224.stroke.Enabled = enabled
            a224.inner.BackgroundTransparency = enabled and 0.25 or 0.45
            local visible = mvpId ~= false and mvpId ~= nil and options.id == mvpId
            a224.star.Visible = visible
            a224.cells[1].Text = tostring((options.kills or 0))
            a224.cells[2].Text = tostring((options.deaths or 0))
            a224.cells[3].Text = tostring((options.assists or 0))
            a224.cells[4].Text = ui.FormatNumber((options.damage or 0))
        end

        local count3 = 0

        local function animateXp(a236, a237: number)
            --[[
              name: animateXp
              line: 979
              upvalues:
                state (copy, index: 1)
                v97 (copy, index: 2)
                v98 (copy, index: 3)
                v100 (copy, index: 4)
                ui7 (copy, index: 5)
                ui (copy, index: 6)
                count3 (ref,  index: 7)
                a4 (copy, index: 8)
                v96 (copy, index: 9)
                v102 (copy, index: 10)
            ]]
            local v238 = tonumber(a236.levelBefore) or state.Level()
            local v239 = tonumber(a236.levelAfter) or v238
            local number = tonumber(a236.xpBefore) or 0
            local number2 = tonumber(a236.xpAfter) or 0

            local function need(a243)
                --[[
                  name: need
                  line: 984
                  upvalues:
                    v238 (copy, index: 1)
                    a236 (copy, index: 2)
                    v239 (copy, index: 3)
                    state (copy, index: 4)
                ]]
                if a243 == v238 and tonumber(a236.xpToNextBefore) then
                    return a236.xpToNextBefore
                end

                if a243 == v239 and tonumber(a236.xpToNextAfter) then
                    return a236.xpToNextAfter
                end

                return state.XpToNext(a243)
            end

            v97.Text = tostring(v238)
            v98.Text = "LEVEL " .. v238
            v100.Set(number / math.max(1, need(v238)), true)
            ui7.Text = string.format("%s / %s XP", ui.FormatNumber(number), ui.FormatNumber(need(v238)))
            task.wait(0.4)
            local v244 = v238

            while v244 < v239 and a237 == count3 do
                v100.Set(1, false, TweenInfo.new(0.7, Enum.EasingStyle.Quad))
                ui7.Text = string.format("%s / %s XP", ui.FormatNumber(need(v244)), ui.FormatNumber(need(v244)))
                a4.Sounds.Play("XP_Tick")
                task.wait(0.72)

                if a237 ~= count3 then
                    return
                end

                v244 += 1
                v97.Text = tostring(v244)
                v98.Text = "LEVEL " .. v244
                ui7.Text = string.format("0 / %s XP", ui.FormatNumber(need(v244)))
                ui.Pop(v96, 1.7)
                v102.Visible = true
                ui.Pop(v102, 2)
                a4.Sounds.Play("LevelUp")

                task.delay(
                    1.1,
                    function()
                        --[[
                          line: 1014
                          upvalues:
                            a237 (copy, index: 1)
                            count3 (ref,  index: 2)
                            v102 (copy, index: 3)
                        ]]
                        if a237 == count3 then
                            v102.Visible = false
                        end
                    end
                )

                v100.Set(0, true)
                task.wait(0.35)
            end

            if a237 ~= count3 then
                return
            end

            v100.Set(number2 / math.max(1, need(v239)), false, TweenInfo.new(0.8, Enum.EasingStyle.Quad))
            a4.Sounds.Play("XP_Tick")
            ui7.Text = string.format("%s / %s XP", ui.FormatNumber(number2), ui.FormatNumber(need(v239)))
        end

        local function animateTrophies(a246, a247: number)
            --[[
              name: animateTrophies
              line: 1029
              upvalues:
                paintRank (copy, index: 1)
                v125 (copy, index: 2)
                v117 (copy, index: 3)
                colors (copy, index: 4)
                v121 (copy, index: 5)
                count3 (ref,  index: 6)
                ui (copy, index: 7)
                v122 (ref,  index: 8)
                ranks (copy, index: 9)
                v115 (copy, index: 10)
                v113 (copy, index: 11)
                a4 (copy, index: 12)
            ]]
            local v248
            local number = tonumber(a246.before) or 0
            local number2 = tonumber(a246.after) or 0
            paintRank(number, true)
            v125(number, true)
            local v251 = tonumber(a246.delta) or number2 - number
            local unranked = a246.unranked == true
            v117.Text = unranked and "UNRANKED"
                or a246.floor == true and v251 == 0 and "SAFE"
                or (if 0 <= v251 then "+" .. v251 else tostring(v251))
            v117.TextSize = unranked and 18 or 26

            if not (0 < v251) then
                v248 = if v251 < 0 then colors.Danger else colors.TextDim
            else
                v248 = colors.Success
            end

            v117.TextColor3 = v248
            v117.TextTransparency = 1
            v121.Visible = false

            task.delay(
                1.15,
                function()
                    --[[
                      line: 1041
                      upvalues:
                        a247 (copy, index: 1)
                        count3 (ref,  index: 2)
                        v117 (copy, index: 3)
                        ui (copy, index: 4)
                        v122 (ref,  index: 5)
                        unranked (copy, index: 6)
                        v121 (copy, index: 7)
                        v125 (copy, index: 8)
                        number2 (copy, index: 9)
                        ranks (copy, index: 10)
                        number (copy, index: 11)
                        v115 (copy, index: 12)
                        paintRank (copy, index: 13)
                        v113 (copy, index: 14)
                        v251 (copy, index: 15)
                        a4 (copy, index: 16)
                    ]]
                    if a247 ~= count3 then
                        return
                    end

                    v117.TextTransparency = 0
                    ui.Pop(v117, 1.6)

                    if v122 and not unranked then
                        task.defer(
                            function()
                                --[[
                                  line: 1049
                                  upvalues:
                                    a247 (copy, index: 1)
                                    count3 (ref,  index: 2)
                                    v117 (copy, index: 3)
                                    v121 (copy, index: 4)
                                ]]
                                if a247 == count3 then
                                    local v253 = not (0 < v117.AbsoluteSize.X) and 1
                                        or v117.AbsoluteSize.X / v117.Size.X.Offset
                                    v121.Position = UDim2.new(1, -(math.ceil(v117.TextBounds.X / v253) + 8), 0, 2)
                                    v121.Visible = true
                                end
                            end
                        )
                    end

                    v125(number2)

                    if ranks.RankOf(number2) == ranks.RankOf(number) then
                        paintRank(number2, false)
                    else
                        local set = v115.Set
                        local v255 = not (number < number2) and 0 or 1
                        set(v255, false, TweenInfo.new(0.5, Enum.EasingStyle.Quad))

                        task.delay(
                            0.55,
                            function()
                                --[[
                                  line: 1061
                                  upvalues:
                                    a247 (copy, index: 1)
                                    count3 (ref,  index: 2)
                                    paintRank (copy, index: 3)
                                    number2 (copy, index: 4)
                                    v115 (copy, index: 5)
                                    ui (copy, index: 6)
                                    v113 (copy, index: 7)
                                ]]
                                if a247 == count3 then
                                    paintRank(number2, true)
                                    v115.Set(0, true)
                                    paintRank(number2, false)
                                    ui.Pop(v113, 1.4)
                                end
                            end
                        )
                    end

                    if 0 < v251 then
                        a4.Sounds.Play("Coin")
                    end
                end
            )
        end

        local count4 = 0

        local function show(a258)
            --[[
              name: show
              line: 1079
              upvalues:
                state (copy, index: 1)
                v19 (copy, index: 2)
                colors (copy, index: 3)
                GunGame (copy, index: 4)
                layoutRows (copy, index: 5)
                v17 (copy, index: 6)
                v122 (ref,  index: 7)
                v39 (copy, index: 8)
                v92 (copy, index: 9)
                parent3 (copy, index: 10)
                placeModeTag (copy, index: 11)
                parent4 (copy, index: 12)
                ui (copy, index: 13)
                v42 (copy, index: 14)
                memberRow (copy, index: 15)
                paintPips (copy, index: 16)
                parent9 (copy, index: 17)
                portraits (copy, index: 18)
                ui5 (copy, index: 19)
                parent10 (copy, index: 20)
                theme (copy, index: 21)
                ui6 (copy, index: 22)
                parent11 (copy, index: 23)
                streakLost (ref,  index: 24)
                v174 (ref,  index: 25)
                parent19 (copy, index: 26)
                a4 (copy, index: 27)
                ui14 (copy, index: 28)
                v172 (copy, index: 29)
                paintRestore (copy, index: 30)
                paintDrop (copy, index: 31)
                drop2 (ref,  index: 32)
                parent17 (copy, index: 33)
                parent16 (copy, index: 34)
                v99 (copy, index: 35)
                parent12 (copy, index: 36)
                v104 (copy, index: 37)
                parent13 (copy, index: 38)
                fonts (copy, index: 39)
                ui8 (copy, index: 40)
                v180 (ref,  index: 41)
                count3 (ref,  index: 42)
                v179 (ref,  index: 43)
                v192 (ref,  index: 44)
                v182 (copy, index: 45)
                v183 (copy, index: 46)
                paintSearch (copy, index: 47)
                v184 (copy, index: 48)
                count4 (ref,  index: 49)
                parent14 (copy, index: 50)
                v100 (copy, index: 51)
                ui7 (copy, index: 52)
                v97 (copy, index: 53)
                v98 (copy, index: 54)
                parent (copy, index: 55)
                ui2 (copy, index: 56)
                padDefault (copy, index: 57)
                startCountdown (copy, index: 58)
                parent2 (copy, index: 59)
                parent5 (copy, index: 60)
                parent20 (copy, index: 61)
                animateXp (copy, index: 62)
                animateTrophies (copy, index: 63)
                v144 (copy, index: 64)
            ]]
            local v259
            local v260
            local stringFormat
            local v262
            local rankDrop

            local compare = function(options, options2)
                --[[
                  line: 1161
                ]]
                if (options.kills or 0) ~= (options2.kills or 0) then
                    local kills = options.kills or 0
                    return (options2.kills or 0) < kills
                end

                local damage = options.damage or 0

                return (options2.damage or 0) < damage
            end

            local match = state.Match
            local v270 = type(a258.you) == "table" and a258.you or {}
            local custom = a258.custom == true or v270.custom == true
            local v272 = custom or a258.lobbyOnly == true
            local teamKey = state.MyTeam()
            local v274 = if v270.won ~= nil then v270.won == true else a258.winnerTeam == teamKey
            local v275 = a258.winnerTeam == 0
            v19.Text = v275 and "DRAW" or v274 and "VICTORY" or "DEFEAT"

            if v275 then
                v259 = colors.Bone
            else
                v259 = if v274 then colors.Accent else colors.Enemy
            end

            v19.TextColor3 = v259
            local v276 = a258.ffa == true or a258.mode == "gungame"
            local number = tonumber(v270.placement)

            if v276 and number and 1 < number then
                local v278
                v19.Text = GunGame.Ordinal(number) .. " PLACE"

                if number ~= 2 then
                    v278 = if number == 3 then Color3.fromRGB(214, 136, 78) else colors.Bone
                else
                    v278 = Color3.fromRGB(206, 216, 232)
                end

                v19.TextColor3 = v278
            end

            local v279 = match ~= nil and state.TeamSize(match.teams) == 1 and not v276
            local v280 = not v276 and (a258.mode == "1v1" or v279 and (state.IsDuel() or not custom))
            layoutRows(v279, v276)
            v17.Visible = v280 or v276
            v17:FindFirstChild("Text").Text = v276 and "GUN GAME" or "1V1"
            v17.BackgroundColor3 = if v276 then Color3.fromRGB(150, 98, 18) else colors.Accent
            v122 = v280
            v39[3].Text = v276 and "STEP" or "A"
            v92.Text = v276 and "WINNER" or "MVP"

            if v276 then
                local v281 = tonumber(v270.steps) or GunGame.Steps()
                local v282
                local clampedValue = math.clamp((tonumber(v270.step) or 1), 1, v281)
                parent3.Text = string.format("WEAPON %d / %d  ·  %d ELIMINATIONS", clampedValue, v281, (tonumber(v270.kills)
                    or 0))
                placeModeTag()
                parent4:ClearAllChildren()

                for index = 1, v281 do
                    local v285
                    local newUi = ui.new
                    local v287 = {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, (index - ((v281 + 1) / 2)) * 22, 0, 0), Size = UDim2.fromOffset(18, 10)}

                    if index <= clampedValue then
                        v285 = if v274 then colors.Gold else colors.Accent
                    else
                        v285 = Color3.fromRGB(52, 56, 68)
                    end

                    v287.BackgroundColor3 = v285
                    v287[1] = ui.Corner(3)
                    v287.Parent = parent4
                    newUi("Frame", v287)
                end

                if type(a258.standings) ~= "table" then
                    v282 = GunGame.Standings(state.AllMembers(match))
                else
                    v282 = a258.standings
                end

                for v288, v289 in v42 do
                    local v290
                    local v291 = v282[v288]

                    if type(v291) == "table" then
                        v290 = state.FindMember(v291.id) or v291
                    else
                        v290 = nil
                    end

                    local v292 = v290 ~= nil and v290.id == state.MyId()
                    memberRow(v289, v290, v292, a258.mvpId)

                    if v290 and type(v291) == "table" then
                        local step
                        local v294
                        local v295
                        v289.cells[1].Text = tostring((v291.kills or v290.kills or 0))
                        v289.cells[2].Text = tostring((v291.deaths or v290.deaths or 0))
                        step = if const step2 = v291.step then step2 else v290.step
                        local clampedValue2 = math.clamp((tonumber(step) or 1), 1, v281)
                        v289.cells[3].Text = string.format("%d/%d", clampedValue2, v281)
                        local cell = v289.cells[3]

                        if v281 <= clampedValue2 then
                            v294 = colors.Gold
                        else
                            v294 = colors.Text
                        end

                        cell.TextColor3 = v294
                        v289.cells[4].Text = ui.FormatNumber((v291.damage or v290.damage or 0))
                        local v299 = tonumber(v291.placement) or v288
                        v289.place.Text = GunGame.Ordinal(v299)
                        local place = v289.place

                        if v299 == 1 then
                            v295 = colors.Gold
                        elseif v299 == 2 then
                            v295 = Color3.fromRGB(206, 216, 232)
                        else
                            v295 = if v299 == 3 then Color3.fromRGB(214, 136, 78) else colors.TextMuted
                        end

                        place.TextColor3 = v295
                        v289.star.Visible = false
                    end
                end
            elseif match then
                local team = match.teams[teamKey]
                local team2 = match.teams[3 - teamKey]
                parent3.Text = if v280 then string.format("YOU   %d  -  %d   OPPONENT", (team.score or 0), (team2.score
                    or 0)) else string.format("YOUR TEAM   %d  -  %d   ENEMY TEAM", (team.score or 0), (team2.score
                    or 0))
                placeModeTag()
                local score = team.score or 0
                local score2 = team2.score or 0
                local v305 = match.roundsToWin or state.DEFAULT_ROUNDS_TO_WIN
                paintPips(score, score2, (math.clamp(v305, 1, 9)))
            else
                parent3.Text = ""
            end

            if v276 then
                v260 = {}
            else
                v260 = {teamKey, 3 - teamKey}
            end

            for v306, teamKey2 in v260 do
                local v308 = {}

                if match then
                    for _, member in match.teams[teamKey2].members do
                        table.insert(v308, member)
                    end
                end

                table.sort(v308, compare)

                for index = 1, 3 do
                    memberRow(v42[((v306 - 1) * 3) + index], v308[index], v306 == 1, a258.mvpId)
                end
            end

            local member, v313 = state.FindMember(a258.mvpId)
            local v314 = member ~= nil
            parent9.Visible = v314

            if member then
                local v315
                portraits.Apply(ui5, member, 150)
                parent10.Text = tostring(member.name)

                if member.id ~= state.MyId() then
                    v315 = if state.IsAllyTeam(v313) then theme.Lighten(colors.Ally, 0.2) else theme.Lighten(colors.Enemy, 0.15)
                else
                    v315 = colors.Accent
                end

                parent10.TextColor3 = v315
                ui6.Text = if v276 then string.format("STEP %d / %d  ·  %d ELIMS  ·  %d DEATHS", math.clamp((tonumber(member.step)
                    or 1), 1, GunGame.Steps()), GunGame.Steps(), (member.kills or 0), (member.deaths or 0)) else string.format("%d ELIMS  ·  %d DEATHS  ·  %s DMG", (member.kills
                    or 0), (member.deaths or 0), ui.FormatNumber(member.damage or 0))
            end

            v314 = UDim2.fromOffset
            local v316 = member and 130 or 0
            parent11.Position = v314(0, v316)
            local drop = type(v270.drop) == "table" and type(v270.drop.stacks) == "table" and v270.drop
                or nil
            local streakLost2 = type(v270.streakLost) == "table" and v270.streakLost or nil

            if not streakLost2 or type(streakLost2.lost) ~= "number" or type(streakLost2.key) ~= "string" then
                streakLost = nil
            else
                streakLost = streakLost2
            end

            v174 = nil
            local v319 = streakLost ~= nil or streakLost2 ~= nil and type(streakLost2.credited) == "number"
            parent19.Visible = v319

            if not streakLost2 or type(streakLost2.credited) ~= "number" then
                v172.Instance.Visible = true
            else
                a4.Loc.Rich(ui14, string.format("<font color=\"#FFC478\">%d</font> WIN STREAK KEPT<br/><font size=\"13\" color=\"#8C93A5\">Your saved streak restore was used</font>", streakLost2.credited))
                v172.Instance.Visible = false
            end

            paintRestore()

            if drop then
                paintDrop(drop)
            else
                drop2 = nil
                parent17.Visible = false
            end

            v319 = UDim2.fromOffset
            local v320 = parent19.Visible and 700 or 1200
            parent17.Size = v319(v320, 58)
            parent16.Visible = parent17.Visible or parent19.Visible
            v99.Text = custom and "" or "+" .. ui.FormatNumber(tonumber(v270.xp) or 0) .. " XP"
            local number2 = tonumber(v270.streak) or 0
            parent12.Visible = 2 <= number2
            v104.Text = number2 .. " WIN STREAK"

            for _, child in parent13:GetChildren() do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end

            if type(v270.lines) == "table" then
                for layoutOrder, line in v270.lines do
                    if 8 < layoutOrder then
                        break
                    end

                    if type(line) == "table" then
                        ui.new("TextLabel", {TextSize = 15, Text = string.format("%s  +%d XP", tostring((line.label
                            or "")), (tonumber(line.xp) or 0)), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = layoutOrder, Parent = parent13})
                    end
                end
            end

            if type(v270.keys) == "table" and not custom then
                for v326, v327 in {{"levelUp", "Level up  +%d KEYS"}, {"firstWin", "First win of the day  +%d KEYS"}} do
                    local number3 = tonumber(v270.keys[v327[1]]) or 0
                    local flooredValue = math.floor(number3)

                    if 0 < flooredValue then
                        ui.new("TextLabel", {TextSize = 15, Name = "Keys_" .. v327[1], Text = string.format(v327[2], flooredValue), FontFace = fonts.Bold, TextColor3 = Color3.fromRGB(255, 206, 92), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 100 + v326, Parent = parent13})
                    end
                end
            end

            local gunReward = v270.gunReward

            if type(gunReward) == "table" and not custom then
                local Skins = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Skins"))
                local v332 = Skins.Get(gunReward.skin)
                local v333 = math.max(1, (math.floor((tonumber(gunReward.goal) or 5))))
                local flooredValue = math.floor((tonumber(gunReward.wins) or 0))
                local text = nil

                if v332 then
                    if gunReward.unlocked then
                        text = string.format("%s skin unlocked!", v332.name)
                    elseif flooredValue < v333 then
                        text = string.format("%s skin  %d / %d wins", v332.name, flooredValue, v333)
                    end
                end

                if text then
                    ui.new("TextLabel", {Name = "GunReward", TextSize = 15, LayoutOrder = 110, Text = text, FontFace = fonts.Bold, TextColor3 = Skins.Rarity("exclusive").color, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent13})
                end
            end

            if type(v270.challenges) == "table" and not custom then
                local Skins = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Skins"))

                for v337, challenge in v270.challenges do
                    local v339 = type(challenge) == "table" and Skins.Challenge(challenge.id) or nil

                    if const v340 = v339 and Skins.Get(v339.skin) then
                        local flooredValue = math.floor((tonumber(challenge.value) or 0))

                        if v339.kind == "streak" and not challenge.unlocked then
                            flooredValue = math.floor((tonumber(challenge.streakNow) or flooredValue))
                        end

                        local newUi = ui.new
                        local v343 = {TextSize = 15, Name = "Challenge_" .. v339.id, Text = if challenge.unlocked then string.format("%s skin unlocked!", v340.name) else string.format("%s skin  %d / %d %s", v340.name, flooredValue, v339.goal, v339.unit)}
                        v343.FontFace = fonts.Bold
                        v343.TextColor3 = Skins.Rarity("exclusive").color
                        v343.TextXAlignment = Enum.TextXAlignment.Left
                        v343.TextTruncate = Enum.TextTruncate.AtEnd
                        v343.LayoutOrder = 110 + v337
                        v343.Parent = parent13
                        newUi("TextLabel", v343)
                    end
                end
            end

            local tribe = v270.tribe
            ui8.Visible = false

            if type(tribe) == "table" and type(tribe.tag) == "string" then
                local text

                if tribe.split then
                    text = string.format("[%s]  no Glory: tribemates on both teams", tribe.tag)
                else
                    local formattedText
                    stringFormat = string.format
                    local tag = tribe.tag
                    local number4 = tonumber(tribe.renown) or 0
                    local number5 = tonumber(tribe.mates) or 1

                    if not (1 < number5) then
                        formattedText = ""
                    else
                        local stringFormat2 = string.format
                        local v351 = not (3 <= tribe.mates) and "1.5" or "2"
                        formattedText = stringFormat2("  (x%s with tribemates)", v351)
                    end

                    text = stringFormat("[%s]  +%d Glory%s", tag, number4, formattedText)
                end

                ui8.Text = text
                ui8.Visible = not custom
            end

            v180 = true
            count3 += 1
            local v352 = count3
            a4.SetHudHidden("MatchEnd", true)
            a4.MenuManager.PushMouse("MatchEnd")
            v179 = false
            v192 = false
            v182:SetText("PLAY AGAIN")
            v183.Instance.Visible = false
            v182.Instance.Visible = not v272

            if state.Get("Queued") == true then
                paintSearch()
            end

            local style = v272 and "Primary" or "Dark"
            v184:SetStyle(style)
            local v354 = v184.Instance
            local udim2FromOffset = UDim2.fromOffset
            local v356 = v272 and 320 or 220
            v354.Size = udim2FromOffset(v356, 80)
            v184:SetText("LOBBY")
            count4 += 1

            if custom or v276 or type(v270.trophies) ~= "table" then
                v354 = nil
            else
                v354 = v270.trophies
            end

            parent14.Visible = v354 ~= nil
            local v357 = 98

            if v354 then
                parent14.Position = UDim2.fromOffset(16, v357)
                v357 += 44
            end

            parent12.Position = UDim2.fromOffset(16, v357 + 2)
            ui8.Position = UDim2.new(1, -16, 0, v357 + 4)

            if parent12.Visible or ui8.Visible then
                v357 += 46
            end

            local v358 = v357 + 4
            parent13.Position = UDim2.fromOffset(16, v358)
            local count = 0

            for _, child in parent13:GetChildren() do
                if child:IsA("TextLabel") then
                    count += 1
                end
            end

            local v362 = math.max(1, (math.ceil(count / 2)))
            local clampedValue = math.clamp(math.floor(((290 - v358) - 10 - ((v362 - 1) * 3)) / v362), 16, 22)

            if not (20 <= clampedValue) then
                v262 = 2
            else
                v262 = 3
            end

            if const grid = parent13:FindFirstChild("Grid") then
                grid.CellSize = UDim2.new(0.5, -6, 0, clampedValue)
                grid.CellPadding = UDim2.fromOffset(12, v262)
            end

            for _, child in parent13:GetChildren() do
                if child:IsA("TextLabel") then
                    child.TextSize = math.min(15, clampedValue - 3)
                end
            end

            parent13.Size = UDim2.new(1, -32, 0, v362 * (clampedValue + v262))
            local udim2FromOffset2 = UDim2.fromOffset
            local v368 = custom and 106 or 290
            parent11.Size = udim2FromOffset2(480, v368)
            v100.Frame.Visible = not custom
            local udim2FromOffset3 = UDim2.fromOffset
            local v370 = custom and 52 or 74
            ui7.Position = udim2FromOffset3(100, v370)
            ui7.TextSize = custom and 16 or 15

            if custom then
                local name
                v97.Text = tostring((tonumber(v270.levelAfter) or state.Level()))
                v98.Text = "CUSTOM MATCH"
                local v372 = a4.Custom and a4.Custom.State()
                ui7.AutoLocalize = false

                if type(v372) ~= "table" or type(v372.name) ~= "string" then
                    name = ""
                else
                    name = v372.name
                end

                ui7.Text = name
            end

            local function openResults(a374: boolean)
                --[[
                  name: openResults
                  line: 1393
                  upvalues:
                    v352 (copy, index: 1)
                    count3 (ref,  index: 2)
                    v180 (ref,  index: 3)
                    parent (copy, index: 4)
                    ui2 (copy, index: 5)
                    ui (copy, index: 6)
                    theme (copy, index: 7)
                    a4 (copy, index: 8)
                    padDefault (copy, index: 9)
                    v272 (copy, index: 10)
                    count4 (ref,  index: 11)
                    a258 (copy, index: 12)
                    state (copy, index: 13)
                    v184 (copy, index: 14)
                    v270 (copy, index: 15)
                    v192 (ref,  index: 16)
                    startCountdown (copy, index: 17)
                    parent2 (copy, index: 18)
                    v19 (copy, index: 19)
                    parent3 (copy, index: 20)
                    parent5 (copy, index: 21)
                    parent9 (copy, index: 22)
                    parent11 (copy, index: 23)
                    v42 (copy, index: 24)
                    parent20 (copy, index: 25)
                    parent12 (copy, index: 26)
                    custom (copy, index: 27)
                    animateXp (copy, index: 28)
                    v354 (copy, index: 29)
                    animateTrophies (copy, index: 30)
                    parent16 (copy, index: 31)
                    v144 (copy, index: 32)
                ]]
                if v352 ~= count3 or not v180 then
                    return
                end

                parent.Visible = true
                ui2.Visible = true
                ui2.BackgroundTransparency = 1
                ui.Tween(ui2, theme.Tween.Slow, {BackgroundTransparency = 0.25})
                a4.MenuManager.PushFocus("MatchEnd", padDefault)

                if v272 then
                    local v375 = count4

                    if const number = tonumber(a258.closesAt) then
                        task.spawn(
                            function()
                                --[[
                                  line: 1407
                                  upvalues:
                                    v375 (copy, index: 1)
                                    count4 (ref,  index: 2)
                                    v180 (ref,  index: 3)
                                    number (copy, index: 4)
                                    state (copy, index: 5)
                                    v184 (copy, index: 6)
                                ]]
                                local v377, ceilingValue
                                local ceilingValue2 = -1
                                v377 = v375

                                while v377 == count4 and v180 do
                                    ceilingValue = math.ceil(number - state.Now())

                                    if ceilingValue <= 0 then
                                        break
                                    end

                                    if ceilingValue ~= ceilingValue2 then
                                        v184:SetText("LOBBY  " .. ceilingValue)
                                        ceilingValue2 = ceilingValue
                                    end

                                    task.wait(0.1)
                                    v377 = v375
                                end
                            end
                        )
                    end
                elseif v270.inactive ~= true then
                    local v380 = tonumber(a258.autoRequeueAt)

                    if a374 then
                        v380 = math.max((v380 or 0), state.Now() + 15)

                        if type(a258.closesAt) == "number" then
                            v380 = math.min(v380, a258.closesAt - 3)
                        end
                    end

                    if not v192 then
                        startCountdown(v380)
                    end
                end

                ui.Unfade(parent2)
                v19.TextTransparency = 0
                ui.Pop(v19, 2.2, theme.Tween.Slam)
                ui.Enter(parent3, Vector2.new(0, 20), 0.25)
                ui.Enter(parent5, Vector2.new(-40, 0), 0.35)
                ui.Enter(parent9, Vector2.new(40, 0), 0.45)
                ui.Enter(parent11, Vector2.new(40, 0), 0.55)

                for v381, v382 in v42 do
                    ui.Enter(v382.inner, Vector2.new(-24, 0), (v381 * 0.05) + 0.45, UDim2.new())
                end

                ui.Enter(parent20, Vector2.new(0, 30), 0.8)

                task.delay(
                    1,
                    function()
                        --[[
                          line: 1447
                          upvalues:
                            v352 (copy, index: 1)
                            count3 (ref,  index: 2)
                            parent12 (copy, index: 3)
                            ui (copy, index: 4)
                        ]]
                        if v352 ~= count3 then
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
                          line: 1455
                          upvalues:
                            v352 (copy, index: 1)
                            count3 (ref,  index: 2)
                            custom (copy, index: 3)
                            animateXp (copy, index: 4)
                            v270 (copy, index: 5)
                        ]]
                        if v352 == count3 and not custom then
                            animateXp(v270, v352)
                        end
                    end
                )

                if v354 then
                    animateTrophies(v354, v352)
                end

                if parent16.Visible then
                    ui.Enter(parent16, Vector2.new(0, 20), 0.7)

                    for v383, v384 in v144 do
                        if v384.frame.Visible then
                            local scaleObj = ui.GetScaleObj(v384.frame)
                            scaleObj.Scale = 0
                            local v386 = {Scale = 1}
                            ui.Tween(scaleObj, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, (v383 * 0.06) + 0.8), v386)
                        end
                    end
                end
            end

            parent.Visible = false
            ui2.Visible = false
            local dropReveal = a4.DropReveal

            if type(v270.rankDrop) == "table" and type(v270.rankDrop.stacks) == "table" then
                rankDrop = v270.rankDrop
            else
                rankDrop = nil
            end

            local function playMatchDrop()
                --[[
                  name: playMatchDrop
                  line: 1480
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
                                  line: 1483
                                  upvalues:
                                    openResults (copy, index: 1)
                                ]]
                                openResults(true)
                            end)
                        }
                    )
            end

            local v389 = rankDrop ~= nil
                and dropReveal ~= nil
                and dropReveal.Play(
                    rankDrop,
                    {
                        source = "match",
                        onDone = (function(a390)
                            --[[
                              name: onDone
                              line: 1490
                              upvalues:
                                playMatchDrop (copy, index: 1)
                                openResults (copy, index: 2)
                            ]]
                            if a390 ~= "interrupted" and playMatchDrop() then
                                return
                            end

                            openResults(true)
                        end)
                    }
                )

            v389 = v389 or playMatchDrop()

            if not v389 then
                openResults(false)
            end
        end

        v181 = function(a391)
            --[[
              line: 1505
              upvalues:
                v180 (ref,  index: 1)
                v192 (ref,  index: 2)
                count2 (ref,  index: 3)
                count3 (ref,  index: 4)
                count4 (ref,  index: 5)
                count (ref,  index: 6)
                v183 (copy, index: 7)
                a4 (copy, index: 8)
                parent (copy, index: 9)
                ui2 (copy, index: 10)
                ui (copy, index: 11)
                theme (copy, index: 12)
                parent2 (copy, index: 13)
            ]]
            if not v180 then
                return
            end

            v180 = false
            v192 = false
            count2 += 1
            count3 += 1
            count4 += 1
            count += 1
            v183.Instance.Visible = v192
            a4.SetHudHidden("MatchEnd", false)
            a4.MenuManager.PopMouse("MatchEnd")
            a4.MenuManager.PopFocus("MatchEnd")

            if a391 then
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
                      line: 1525
                      upvalues:
                        v180 (ref,  index: 1)
                        parent (copy, index: 2)
                        ui2 (copy, index: 3)
                    ]]
                    if not v180 then
                        parent.Visible = false
                        ui2.Visible = false
                    end
                end
            )

            task.delay(
                0.6,
                function()
                    --[[
                      line: 1533
                      upvalues:
                        v180 (ref,  index: 1)
                        ui (copy, index: 2)
                        parent2 (copy, index: 3)
                    ]]
                    if not v180 then
                        ui.Unfade(parent2)
                    end
                end
            )
        end

        ui.Unfade(parent2)

        for _, v393 in {parent3, parent5, parent9, parent11, parent20, parent16} do
            ui.Unfade(v393)
        end

        a4.OnMatchEvent(
            function(a394, a395)
                --[[
                  line: 1546
                  upvalues:
                    localPlayer (copy, index: 1)
                    show (copy, index: 2)
                    v181 (ref,  index: 3)
                ]]
                if a394 == "MatchEnd" and type(a395) == "table" then
                    local matchId = localPlayer:GetAttribute("MatchId")

                    task.delay(
                        1.2,
                        function()
                            --[[
                              line: 1551
                              upvalues:
                                localPlayer (copy, index: 1)
                                matchId (copy, index: 2)
                                show (copy, index: 3)
                                a395 (copy, index: 4)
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

                            show(a395)
                        end
                    )

                    return
                end

                if a394 == "MatchStart" then
                    v181(true)
                end
            end
        )

        state.AttrChanged:Connect(
            function(a398)
                --[[
                  line: 1570
                  upvalues:
                    v180 (ref, index: 1)
                    v181 (ref, index: 2)
                ]]
                if v180 and a398 == "MatchId" then
                    v181(true)
                end
            end
        )

        state.PlayerStateChanged:Connect(
            function(a399)
                --[[
                  line: 1575
                  upvalues:
                    v180 (ref, index: 1)
                    v181 (ref, index: 2)
                ]]
                if v180 and a399 == "Lobby" then
                    v181()
                end
            end
        )

        a4.Debug.matchEndCancel = function()
            --[[
              line: 1582
              upvalues:
                onCancel (copy, index: 1)
                v182 (copy, index: 2)
                v183 (copy, index: 3)
                v192 (ref,  index: 4)
            ]]
            onCancel()
            return {again = v182.Label.Text, cancel = v183.Instance.Visible, joining = v192}
        end

        a4.Debug.matchEndClose = function()
            --[[
              line: 1586
              upvalues:
                v181 (ref, index: 1)
            ]]
            v181()
            return true
        end
    end)
}