local guiService = game:GetService("GuiService")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")

return {
    Init = (function(a5)
        --[[
          name: Init
          line: 22
          upvalues:
            players (copy, index: 1)
            tweenService (copy, index: 2)
            guiService (copy, index: 3)
            runService (copy, index: 4)
        ]]
        local v6
        local ui = a5.UI
        local theme = a5.Theme
        local state = a5.State
        local portraits = a5.Portraits
        local colors = theme.Colors
        local fonts = theme.Fonts
        local localPlayer = players.LocalPlayer
        local ui2 = ui.new("Frame", {Name = "MatchHud", Visible = false, Size = UDim2.fromScale(1, 1), Parent = a5.Canvas.HUD})
        local targetValue = Color3.fromRGB(255, 146, 52)
        local instance = ui.new("Frame", {Name = "Scoreboard", AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(700, 96), Parent = ui2})
        a5.Scoreboard = instance
        local v17 = ui.Panel({Name = "Center", BackgroundTransparency = 0.2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(150, 74), Radius = UDim.new(0, 12), Trim = colors.Accent, Parent = instance})
        local v18 = ui.DisplayText({Name = "Timer", Text = "1:15", TextSize = 42, Position = UDim2.fromOffset(0, 4), Size = UDim2.new(1, 0, 0, 44), TextColor3 = colors.Text, Parent = v17})
        local ui3 = ui.new("TextLabel", {Name = "Round", Text = "ROUND 1", TextSize = 15, Position = UDim2.fromOffset(0, 48), Size = UDim2.new(1, 0, 0, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v17})
        local v20 = {}

        local function makeSide(a22: boolean)
            --[[
              name: makeSide
              line: 83
              upvalues:
                colors (copy, index: 1)
                ui (copy, index: 2)
                instance (copy, index: 3)
                targetValue (copy, index: 4)
                theme (copy, index: 5)
                fonts (copy, index: 6)
            ]]
            local name
            local v24 = if a22 then colors.Ally else colors.Enemy
            local newUi = ui.new
            local v26 = {}

            if a22 then
                name = "Left"
            else
                name = "Right"
            end

            v26.Name = name
            local v27 = Vector2.new
            local v28 = a22 and 1 or 0
            v26.AnchorPoint = v27(v28, 0)
            v27 = UDim2.new
            local v29 = a22 and -80 or 80
            v26.Position = v27(0.5, v29, 0, 0)
            v26.Size = UDim2.fromOffset(270, 96)
            v26.Parent = instance
            local ui2 = newUi("Frame", v26)
            local newUi2 = ui.new
            local v32 = {Name = "FinalGlow", ImageTransparency = 1, ZIndex = 0, AnchorPoint = Vector2.new(0.5, 0.5)}
            local newUDim2 = UDim2.new
            local v34 = a22 and 1 or 0
            local v35 = a22 and -33 or 33
            v32.Position = newUDim2(v34, v35, 0, 30)
            v32.Size = UDim2.fromOffset(150, 136)
            v32.Image = ui.Assets.Icons.Glow
            v32.ImageColor3 = targetValue
            v32.Parent = ui2
            local glow = newUi2("ImageLabel", v32)
            local boxStroke = ui.Stroke(theme.Lighten(v24, 0.4), 2, 0.3)
            local newUi3 = ui.new
            local v39 = {Name = "ScoreBox"}
            local v40 = Vector2.new
            local v41 = a22 and 1 or 0
            v39.AnchorPoint = v40(v41, 0)
            v40 = UDim2.fromScale
            local v42 = a22 and 1 or 0
            v39.Position = v40(v42, 0)
            v39.Size = UDim2.fromOffset(66, 60)
            v39.BackgroundColor3 = Color3.new(1, 1, 1)
            v39.BackgroundTransparency = 0.05
            v39[1], v39[2], v39[3] = ui.Corner(12), ui.Gradient(theme.Lighten(v24, 0.1), theme.Darken(v24, 0.35), 90), boxStroke
            v39.Parent = ui2
            local parent = newUi3("Frame", v39)
            local score = ui.DisplayText({Name = "Score", Text = "0", TextSize = 44, StrokeThickness = 2.5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), TextColor3 = colors.Text, StrokeColor = theme.Darken(v24, 0.7), Parent = parent})
            local newUi4 = ui.new
            local v46 = {Name = "Pips", AnchorPoint = Vector2.new(0.5, 0)}
            v40 = UDim2.new
            local v47 = a22 and 1 or 0
            local v48 = a22 and -33 or 33
            v46.Position = v40(v47, v48, 0, 64)
            v46.Size = UDim2.fromOffset(66, 10)
            v46[1] = (ui.List(Enum.FillDirection.Horizontal, 3, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center))
            v46.Parent = ui2
            local pips = newUi4("Frame", v46)
            local newUi5 = ui.new
            local v51 = {Name = "Portraits"}
            local newVector2 = Vector2.new
            local x = a22 and 1 or 0
            v51.AnchorPoint = newVector2(x, 0)
            v40 = UDim2.new
            local v54 = a22 and 1 or 0
            local v55 = a22 and -74 or 74
            v51.Position = v40(v54, v55, 0, 2)
            v51.Size = UDim2.fromOffset(174, 54)
            local list = ui.List
            local v57 = Enum.FillDirection.Horizontal
            local horizontalAlignment = if a22 then Enum.HorizontalAlignment.Right else Enum.HorizontalAlignment.Left
            v51[1] = (list(v57, 6, horizontalAlignment, Enum.VerticalAlignment.Top))
            v51.Parent = ui2
            local parent2 = newUi5("Frame", v51)
            local newUi6 = ui.new
            local v61 = {Name = "Tribe", Text = "WOLF", TextSize = 16, Visible = false}
            local newVector22 = Vector2.new
            local x2 = a22 and 1 or 0
            v61.AnchorPoint = newVector22(x2, 0)
            v57 = UDim2.new
            local v64 = a22 and 1 or 0
            local v65 = a22 and -74 or 74
            v61.Position = v57(v64, v65, 0, 60)
            v61.Size = UDim2.fromOffset(174, 18)
            v61.FontFace = fonts.Heavy
            v61.TextColor3 = theme.Lighten(v24, 0.45)
            v61.TextXAlignment = if a22 then Enum.TextXAlignment.Right else Enum.TextXAlignment.Left
            v61.Parent = ui2
            local name2 = newUi6("TextLabel", v61)
            local portraits = {}

            for index = 1, 3 do
                local newUi7 = ui.new
                local v70 = {Name = "P" .. index, Size = UDim2.fromOffset(54, 54), BackgroundColor3 = theme.Darken(v24, 0.55), BackgroundTransparency = 0.1, LayoutOrder = if a22 then 4 - index else index}
                v70.ClipsDescendants = false
                v70[1] = (ui.Corner(theme.Radius.Pill))
                v70.Parent = parent2
                local ui3 = newUi7("Frame", v70)
                local stroke = ui.Stroke(v24, 2.5, 0)
                stroke.Parent = ui3
                local img = ui.new("ImageLabel", {Name = "Img", Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
                local dim = ui.new("Frame", {Name = "Dim", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Visible = false, ZIndex = 2, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
                local x3 = ui.Icon("cross", 40, colors.Danger, {Thickness = 5, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui3})
                x3.Visible = false
                portraits[index] = {holder = ui3, img = img, stroke = stroke, x = x3, dim = dim}
            end

            return {frame = ui2, score = score, boxStroke = boxStroke, glow = glow, name = name2, pips = pips, portraits = portraits}
        end

        v20[1] = makeSide(true)
        v20[2] = makeSide(false)

        local function setPips(pips, score, a79, backgroundColor3)
            --[[
              name: setPips
              line: 210
              upvalues:
                ui (copy, index: 1)
            ]]
            local v81 = {}

            for _, child in pips.pips:GetChildren() do
                if child:IsA("Frame") then
                    table.insert(v81, child)
                end
            end

            for layoutOrder = #v81 + 1, a79 do
                table.insert(v81, ui.new("Frame", {Size = UDim2.fromOffset(12, 8), BackgroundColor3 = backgroundColor3, LayoutOrder = layoutOrder, (ui.Corner(3)), Parent = pips.pips}))
            end

            local clampedValue = math.clamp(math.floor(66 / math.max(a79, 1)) - 3, 4, 14)

            for v86, v87 in v81 do
                local v88
                v87.Visible = v86 <= a79
                v87.Size = UDim2.fromOffset(clampedValue, 8)

                if v86 <= score then
                    v88 = backgroundColor3
                else
                    v88 = Color3.fromRGB(52, 56, 68)
                end

                v87.BackgroundColor3 = v88
                v87.BackgroundTransparency = not (v86 <= score) and 0.25 or 0
            end
        end

        local function paintBoard(a90)
            --[[
              name: paintBoard
              line: 235
              upvalues:
                state (copy, index: 1)
                v20 (copy, index: 2)
                colors (copy, index: 3)
                ui (copy, index: 4)
                setPips (copy, index: 5)
                portraits (copy, index: 6)
            ]]
            if not a90 then
                return
            end

            local isFfa = state.IsFfa(a90)

            for _, v93 in v20 do
                v93.frame.Visible = not isFfa
            end

            if isFfa then
                return
            end

            local v94 = state.MyTeam()

            for v95, teamKey in {v94, 3 - v94} do
                local pips = v20[v95]
                local team = a90.teams[teamKey]
                local v99 = if v95 == 1 then colors.Ally else colors.Enemy
                pips.name.Text = ""
                local score = team.score or 0
                pips.score.Text = tostring(score)

                if pips.lastScore and pips.lastScore < score then
                    ui.Pop(pips.score, 1.6)
                end

                pips.lastScore = score
                setPips(pips, score, (a90.roundsToWin or state.RoundsToWin()), v99)

                for memberKey, portrait in pips.portraits do
                    local member = team.members[memberKey]
                    portrait.holder.Visible = member ~= nil

                    if member then
                        portraits.Apply(portrait.img, member, 60)
                        local visible = member.alive == false
                        local v105 = member.connected == false
                        portrait.x.Visible = visible
                        portrait.dim.Visible = visible or v105
                        local setTint = portraits.SetTint
                        local img = portrait.img
                        local color3 = if visible then Color3.fromRGB(150, 150, 150) else Color3.new(1, 1, 1)
                        local v109 = visible and 0.35 or 0
                        setTint(img, color3, v109)
                        portrait.stroke.Color = if visible then Color3.fromRGB(90, 84, 78) else v99
                        local v110 = member.id == state.MyId()
                        portrait.stroke.Thickness = v110 and 3.5 or 2.5
                    end
                end
            end
        end

        local ceilingValue = -1
        local v112 = false
        local v113 = false
        local uiStroke = v17:FindFirstChildOfClass("UIStroke")
        local v115 = uiStroke and {uiStroke.Color, uiStroke.Transparency, uiStroke.Thickness}

        local function paintFinal(a117)
            --[[
              name: paintFinal
              line: 286
              upvalues:
                v113 (ref,  index: 1)
                ui (copy, index: 2)
                ui3 (copy, index: 3)
                v20 (copy, index: 4)
                theme (copy, index: 5)
                colors (copy, index: 6)
                uiStroke (copy, index: 7)
                v115 (copy, index: 8)
                targetValue (copy, index: 9)
            ]]
            if a117 ~= v113 then
                v113 = a117

                if a117 then
                    ui.Bump(ui3, 0.25)
                else
                    for v118, v119 in v20 do
                        v119.glow.ImageTransparency = 1
                        local boxStroke = v119.boxStroke
                        local lighten = theme.Lighten
                        local v122 = if v118 == 1 then colors.Ally else colors.Enemy
                        boxStroke.Color = lighten(v122, 0.4)
                        v119.boxStroke.Transparency = 0.3
                    end

                    if uiStroke and v115 then
                        uiStroke.Color, uiStroke.Transparency, uiStroke.Thickness = v115[1], v115[2], v115[3]
                    end
                end
            end

            if not a117 then
                return
            end

            local v123 = math.sin(os.clock() * 2.4) * 0.5 + 0.5

            for v124, v125 in v20 do
                v125.glow.ImageTransparency = 0.7 - (v123 * 0.24)
                local boxStroke = v125.boxStroke
                local lighten = theme.Lighten
                local v128 = if v124 == 1 then colors.Ally else colors.Enemy
                boxStroke.Color = lighten(v128, 0.4):Lerp(targetValue, (v123 * 0.35) + 0.35)
                v125.boxStroke.Transparency = 0.25 - (v123 * 0.15)
            end

            if uiStroke then
                uiStroke.Color = targetValue
                uiStroke.Thickness = 1.5
                uiStroke.Transparency = 0.6 - (v123 * 0.3)
            end
        end

        local function phaseText(match)
            --[[
              name: phaseText
              line: 317
              upvalues:
                state (copy, index: 1)
                ui (copy, index: 2)
                colors (copy, index: 3)
            ]]
            local phase = match and match.phase
            local v132 = state.PhaseTimeLeft()

            if phase == "Overtime" then
                local v133 = not (0 < v132) and "OVERTIME" or ui.FormatTime(v132)
                return v133, colors.Danger
            end

            if phase == "Live" then
                local v134 = ui.FormatTime(v132)

                if v132 <= 10 then
                    return v134, colors.Danger
                end

                return v134, colors.Text
            end

            if phase ~= "PreRound" then
                if phase ~= "Intro" then
                    if phase == "RoundEnd" or phase == "MatchEnd" then
                        return "0:00", colors.TextDim
                    end

                    return ui.FormatTime(v132), colors.Text
                end
            end

            return ui.FormatTime(state.RoundTime()), colors.TextDim
        end

        local parent = ui.new("TextLabel", {Name = "Overtime", Text = "OVERTIME", TextSize = 17, Visible = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 78), Size = UDim2.fromOffset(200, 20), FontFace = fonts.Title, TextColor3 = colors.Danger, Parent = instance})
        ui.TextStroke(colors.Void, 2, 0.1).Parent = parent

        local function tickTimer()
            --[[
              name: tickTimer
              line: 346
              upvalues:
                state (copy, index: 1)
                phaseText (copy, index: 2)
                v18 (copy, index: 3)
                a5 (copy, index: 4)
                ui3 (copy, index: 5)
                targetValue (copy, index: 6)
                colors (copy, index: 7)
                paintFinal (copy, index: 8)
                v112 (ref,  index: 9)
                parent (copy, index: 10)
                ui (copy, index: 11)
                ceilingValue (ref,  index: 12)
            ]]
            local text
            local match = state.Match
            local text2, textColor3 = phaseText(match)
            v18.Text = text2
            v18.TextColor3 = textColor3
            local v141 = a5.Decider ~= nil and a5.Decider.Active()

            if v141 then
                text = "FINAL ROUND"
            elseif state.IsFfa(match) then
                text = "GUN GAME"
            else
                local round = match and match.round or 1
                text = "ROUND " .. tostring(round)
            end

            ui3.Text = text
            ui3.TextColor3 = if v141 then targetValue else colors.TextDim
            paintFinal(v141)
            local phase = match and match.phase
            local visible = phase == "Overtime"

            if visible ~= v112 then
                v112 = visible
                parent.Visible = visible

                if visible then
                    ui.Pop(parent, 1.5)
                end
            end

            if visible then
                parent.TextTransparency = (math.sin(os.clock() * 6) * 0.25) + 0.25
            end

            if phase == "Live" or phase == "Overtime" then
                local ceilingValue2 = math.ceil((state.PhaseTimeLeft()))

                if ceilingValue2 ~= ceilingValue then
                    ceilingValue = ceilingValue2

                    if ceilingValue2 <= 10 and 0 < ceilingValue2 then
                        ui.Bump(v18, 0.12)
                    end
                end
            end
        end

        local ui4 = ui.new("Frame", {Name = "Health", AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(372, 40), Parent = ui2})
        local v147 = ui.DisplayText({Name = "Number", Text = "100", TextSize = 40, StrokeThickness = 2.5, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 2), Size = UDim2.fromOffset(72, 40), TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = colors.Text, Parent = ui4})
        local parent2 = ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, -4), Size = UDim2.new(1, -80, 0, 20), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, ClipsDescendants = true, ui.Corner(6), (ui.Stroke(colors.Stroke, 2, 0.6)), Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "Trail", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.HealthTrail, BackgroundTransparency = 0.15, (ui.Corner(6)), Parent = parent2})
        local parent3 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(6)), Parent = parent2})
        local v151 = ui.Gradient(theme.Lighten(colors.Health, 0.2), theme.Darken(colors.Health, 0.15), 90)
        v151.Parent = parent3

        for index = 1, 3 do
            ui.new("Frame", {BackgroundTransparency = 0.55, ZIndex = 2, Position = UDim2.new(index * 0.25, -1, 0, 3), Size = UDim2.new(0, 2, 1, -6), BackgroundColor3 = colors.Void, Parent = parent2})
        end

        local ui6 = ui.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, ZIndex = 3, (ui.Corner(6)), Parent = parent2})
        local armor = colors.Armor
        local parent4 = ui.new("Frame", {Name = "Armor", Visible = false, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 0, -2), Size = UDim2.new(1, -80, 0, 12), Parent = ui4})
        local v156 = ui.Image(ui.Assets.Icons.Shield, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, -6, 0.5, 0), Size = UDim2.fromOffset(16, 16), ImageColor3 = armor, Parent = parent4})
        local v157 = ui.DisplayText({Text = "0", TextSize = 16, StrokeThickness = 1.5, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, -26, 0.5, 1), Size = UDim2.fromOffset(40, 16), TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = armor, Parent = parent4})
        local parent5 = ui.new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, ClipsDescendants = true, ui.Corner(4), (ui.Stroke(colors.Stroke, 1.5, 0.7)), Parent = parent4})
        local v159 = ui.Gradient(theme.Lighten(armor, 0.2), theme.Darken(armor, 0.15), 90)
        local parent6 = ui.new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(4)), Parent = parent5})
        v159.Parent = parent6
        local clampedValue = 0
        local v162 = nil
        local v163 = false
        local bonusArmorUntil = 0

        local function paintArmor(a166: boolean)
            --[[
              name: paintArmor
              line: 499
              upvalues:
                v162 (ref,  index: 1)
                parent4 (copy, index: 2)
                clampedValue (ref,  index: 3)
                v163 (ref,  index: 4)
                colors (copy, index: 5)
                armor (copy, index: 6)
                v159 (copy, index: 7)
                theme (copy, index: 8)
                v156 (copy, index: 9)
                v157 (copy, index: 10)
                ui (copy, index: 11)
                bonusArmorUntil (ref,  index: 12)
                parent6 (copy, index: 13)
            ]]
            local maxArmor
            local clampedValue2
            local v169 = v162
            local maxArmor2 = v169 and v169:GetAttribute("MaxArmor")
            local armor2 = v169 and v169:GetAttribute("Armor")

            if type(maxArmor2) ~= "number" then
                maxArmor = 0
            else
                maxArmor = maxArmor2
            end

            if type(armor2) ~= "number" then
                clampedValue2 = 0
            else
                clampedValue2 = math.clamp(armor2, 0, maxArmor)
            end

            parent4.Visible = 0 < maxArmor

            if maxArmor <= 0 then
                clampedValue = 0
                return
            end

            local bonusArmor = v169 and v169:GetAttribute("BonusArmor")
            local v173 = type(bonusArmor) == "number" and 0 < bonusArmor

            if v173 ~= v163 then
                v163 = v173
                local v174 = if v173 then colors.Gold else armor
                v159.Color = ColorSequence.new(theme.Lighten(v174, 0.2), theme.Darken(v174, 0.15))
                v156.ImageColor3 = v174
                v157.TextColor3 = v174

                if v173 then
                    ui.Bump(v156, 0.3)
                end
            end

            v157.Text = tostring((math.ceil(clampedValue2)))
            local v175 = clampedValue2 / maxArmor
            local serverTimeNow = workspace:GetServerTimeNow()
            local v177 = 0 < bonusArmorUntil
                and bonusArmorUntil - 0.3 < serverTimeNow
                and serverTimeNow < bonusArmorUntil + 1.5

            if a166 then
                parent6.Size = UDim2.fromScale(v175, 1)
            else
                local tween = ui.Tween
                local v179 = if clampedValue2 < clampedValue then theme.Tween.Fast else theme.Tween.Smooth
                tween(parent6, v179, {Size = UDim2.fromScale(v175, 1)})

                if clampedValue2 < clampedValue and not v177 then
                    ui.Bump(v156, 0.25)

                    if clampedValue2 <= 0 then
                        ui.Shake(parent4, 6)
                    end
                end
            end

            parent6.BackgroundTransparency = not (clampedValue2 <= 0) and 0 or 1
            clampedValue = clampedValue2
        end

        local humanoid = nil
        local v181 = 100
        local count = 0
        local v183 = false

        local function paintHealth(a185: boolean)
            --[[
              name: paintHealth
              line: 545
              upvalues:
                humanoid (ref,  index: 1)
                v147 (copy, index: 2)
                colors (copy, index: 3)
                v151 (copy, index: 4)
                theme (copy, index: 5)
                v183 (ref,  index: 6)
                parent3 (copy, index: 7)
                ui5 (copy, index: 8)
                v181 (ref,  index: 9)
                ui6 (copy, index: 10)
                ui (copy, index: 11)
                ui4 (copy, index: 12)
                count (ref,  index: 13)
            ]]
            local v186
            local humanoid2 = humanoid
            if not humanoid2 then
                return
            end

            local v188 = not (0 < humanoid2.MaxHealth) and 100 or humanoid2.MaxHealth
            local clampedValue = math.clamp(humanoid2.Health, 0, v188)
            local v190 = clampedValue / v188
            v147.Text = tostring((math.ceil(clampedValue)))

            if not (v190 <= 0.3) then
                v186 = if v190 <= 0.6 then Color3.fromRGB(240, 196, 70) else colors.Health
            else
                v186 = colors.HealthLow
            end

            v151.Color = ColorSequence.new(theme.Lighten(v186, 0.2), theme.Darken(v186, 0.15))
            v183 = (v190 <= 0.3) and (0 < clampedValue)

            if a185 then
                parent3.Size = UDim2.fromScale(v190, 1)
                ui5.Size = UDim2.fromScale(v190, 1)
            elseif clampedValue < v181 then
                parent3.Size = UDim2.fromScale(v190, 1)
                ui6.BackgroundTransparency = 0.35
                local v191 = {BackgroundTransparency = 1}
                ui.Tween(ui6, TweenInfo.new(0.25), v191)
                ui.Bump(v147, (math.clamp((v181 - clampedValue) / 60, 0.08, 0.3)))

                if 8 <= v181 - clampedValue then
                    ui.Shake(ui4, (math.clamp((v181 - clampedValue) / 5, 3, 9)))
                end

                count += 1
                local v192 = count

                task.delay(
                    0.35,
                    function()
                        --[[
                          line: 572
                          upvalues:
                            v192 (copy, index: 1)
                            count (ref,  index: 2)
                            ui (copy, index: 3)
                            ui5 (copy, index: 4)
                            v190 (copy, index: 5)
                        ]]
                        if v192 == count then
                            ui.Tween(ui5, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {Size = UDim2.fromScale(v190, 1)})
                        end
                    end
                )
            else
                ui.Tween(parent3, theme.Tween.Smooth, {Size = UDim2.fromScale(v190, 1)})
                ui.Tween(ui5, theme.Tween.Smooth, {Size = UDim2.fromScale(v190, 1)})

                if v181 + 1 < clampedValue then
                    v147.TextColor3 = colors.Health
                    task.delay(
                        0.4,
                        function()
                            --[[
                              line: 583
                              upvalues:
                                v147 (copy, index: 1)
                                colors (copy, index: 2)
                            ]]
                            v147.TextColor3 = colors.Text
                        end
                    )
                end
            end

            v181 = clampedValue
        end

        local v193 = {}
        local v194 = nil

        local function hookCharacter(a196)
            --[[
              name: hookCharacter
              line: 596
              upvalues:
                v193 (copy, index: 1)
                humanoid (ref,  index: 2)
                v162 (ref,  index: 3)
                clampedValue (ref,  index: 4)
                bonusArmorUntil (ref,  index: 5)
                paintArmor (copy, index: 6)
                localPlayer (copy, index: 7)
                v194 (ref,  index: 8)
                v181 (ref,  index: 9)
                paintHealth (copy, index: 10)
            ]]
            for _, v198 in v193 do
                v198:Disconnect()
            end

            table.clear(v193)
            humanoid = nil
            v162 = a196
            clampedValue = 0
            bonusArmorUntil = 0
            paintArmor(true)

            if not a196 then
                return
            end

            table.insert(
                v193,
                a196:GetAttributeChangedSignal("Armor"):Connect(
                    function()
                        --[[
                          line: 609
                          upvalues:
                            paintArmor (copy, index: 1)
                        ]]
                        paintArmor(false)
                    end
                )
            )
            table.insert(
                v193,
                a196:GetAttributeChangedSignal("BonusArmor"):Connect(
                    function()
                        --[[
                          line: 612
                          upvalues:
                            paintArmor (copy, index: 1)
                        ]]
                        paintArmor(false)
                    end
                )
            )

            table.insert(
                v193,
                a196:GetAttributeChangedSignal("BonusArmorUntil"):Connect(
                    function()
                        --[[
                          line: 615
                          upvalues:
                            a196 (copy, index: 1)
                            bonusArmorUntil (ref,  index: 2)
                        ]]
                        local bonusArmorUntil2 = a196:GetAttribute("BonusArmorUntil")

                        if type(bonusArmorUntil2) == "number" then
                            bonusArmorUntil = bonusArmorUntil2
                        end
                    end
                )
            )

            table.insert(
                v193,
                a196:GetAttributeChangedSignal("MaxArmor"):Connect(
                    function()
                        --[[
                          line: 621
                          upvalues:
                            paintArmor (copy, index: 1)
                        ]]
                        paintArmor(true)
                    end
                )
            )
            local humanoid2 = a196:FindFirstChildOfClass("Humanoid") or a196:WaitForChild("Humanoid", 10)

            if humanoid2 and humanoid2:IsA("Humanoid") and (localPlayer.Character == a196 or v194 == a196) then
                humanoid = humanoid2
                v181 = humanoid2.Health
                paintHealth(true)
                table.insert(
                    v193,
                    humanoid2.HealthChanged:Connect(
                        function()
                            --[[
                              line: 631
                              upvalues:
                                paintHealth (copy, index: 1)
                            ]]
                            paintHealth(false)
                        end
                    )
                )
                table.insert(
                    v193,
                    humanoid2:GetPropertyChangedSignal("MaxHealth"):Connect(
                        function()
                            --[[
                              line: 634
                              upvalues:
                                paintHealth (copy, index: 1)
                            ]]
                            paintHealth(true)
                        end
                    )
                )
            end
        end

        localPlayer.CharacterAdded:Connect(
            function(character: Model)
                --[[
                  line: 638
                  upvalues:
                    v194 (ref,  index: 1)
                    hookCharacter (copy, index: 2)
                ]]
                if not v194 then
                    hookCharacter(character)
                end
            end
        )

        task.spawn(hookCharacter, localPlayer.Character)
        local udim2 = UDim2.new(0.5, 0, 0, 0)
        local v203 = 0
        local tween = nil
        local tweenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        local function boardHomeRect()
            --[[
              name: boardHomeRect
              line: 657
              upvalues:
                ui (copy, index: 1)
                ui2 (copy, index: 2)
                instance (copy, index: 3)
                udim2 (ref,  index: 4)
            ]]
            local v207 = math.max(ui.Scale, 0.01)
            local v208 = ui2.AbsoluteSize / v207
            local v209 = instance.AbsoluteSize / v207
            local v210 = (udim2.X.Scale * v208.X) + udim2.X.Offset - instance.AnchorPoint.X * v209.X
            local v211 = udim2.Y.Scale * v208.Y + udim2.Y.Offset

            return Rect.new(v210, v211, v210 + v209.X, v211 + v209.Y), v208
        end

        local function computeBoardShift()
            --[[
              name: computeBoardShift
              line: 666
              upvalues:
                ui (copy, index: 1)
                ui2 (copy, index: 2)
                instance (copy, index: 3)
                boardHomeRect (copy, index: 4)
            ]]
            local v213 = ui.ChatRectIn(ui2)

            if not v213 or not ui2.Visible or not instance.Visible or ui.Compact then
                return 0
            end

            local v214, v215 = boardHomeRect()

            if not (v213.Max.X + 12 <= v214.Min.X) then
                local x = v213.Min.X

                if not (v214.Max.X <= x) and not (v213.Max.Y <= v214.Min.Y) then
                    local y = v213.Min.Y

                    if not (v214.Max.Y <= y) then
                        return (math.max(0, (math.min((v213.Max.X + 12) - v214.Min.X, (v215.X - 12) - v214.Max.X))))
                    end
                end
            end

            return 0
        end

        local function applyBoard(a219: boolean)
            --[[
              name: applyBoard
              line: 680
              upvalues:
                udim2 (ref,  index: 1)
                v203 (ref,  index: 2)
                tween (ref,  index: 3)
                ui2 (copy, index: 4)
                instance (copy, index: 5)
                tweenService (copy, index: 6)
                tweenInfo (copy, index: 7)
                a5 (copy, index: 8)
            ]]
            local position = udim2 + UDim2.fromOffset(v203, 0)

            if tween then
                tween:Cancel()
                tween = nil
            end

            if not a219 or not ui2.Visible or not instance.Visible then
                instance.Position = position
            else
                tween = tweenService:Create(instance, tweenInfo, {Position = position})
                tween:Play()
            end

            if a5.KillFeedRelayout then
                a5.KillFeedRelayout()
            end
        end

        local function redodgeBoard(a222: boolean)
            --[[
              name: redodgeBoard
              line: 697
              upvalues:
                computeBoardShift (copy, index: 1)
                v203 (ref,  index: 2)
                applyBoard (copy, index: 3)
            ]]
            local v223 = computeBoardShift()

            if 1 < math.abs(v223 - v203) then
                v203 = v223
                applyBoard(a222)
            end
        end

        ui.ChatChanged:Connect(
            function()
                --[[
                  line: 704
                  upvalues:
                    redodgeBoard (copy, index: 1)
                ]]
                task.defer(redodgeBoard, true)
            end
        )
        ui2:GetPropertyChangedSignal("Visible"):Connect(
            function()
                --[[
                  line: 707
                  upvalues:
                    redodgeBoard (copy, index: 1)
                ]]
                task.defer(redodgeBoard, false)
            end
        )
        instance:GetPropertyChangedSignal("Visible"):Connect(
            function()
                --[[
                  line: 710
                  upvalues:
                    redodgeBoard (copy, index: 1)
                ]]
                task.defer(redodgeBoard, false)
            end
        )

        local function boardW()
            --[[
              name: boardW
              line: 723
              upvalues:
                state (copy, index: 1)
            ]]
            if state.IsFfa() then
                return 554
            end

            local clampedValue = math.clamp(state.TeamSize(), 1, 3)

            if not (3 <= clampedValue) then
                return (((clampedValue * 54) + 154 + ((clampedValue - 1) * 6)) * 2) + 24
            end

            return 700
        end

        local ui7 = ui.new("UIScale", {Name = "FitScale", Parent = instance})

        local function phoneBoardHome()
            --[[
              name: phoneBoardHome
              line: 734
              upvalues:
                ui (copy, index: 1)
                ui2 (copy, index: 2)
                a5 (copy, index: 3)
                guiService (copy, index: 4)
                state (copy, index: 5)
            ]]
            local v228, v229, v230
            local v231
            local v232 = math.max(ui.Scale, 0.01)
            local absolutePosition = ui2.AbsolutePosition
            local v234 = ui2.AbsoluteSize / v232
            local button = a5.TopbarSettings and a5.TopbarSettings.Button
            local firstAncestorOfClass = button and button:FindFirstAncestorOfClass("ScreenGui")

            if ui.DebugDevice or not button or not firstAncestorOfClass or button.AbsoluteSize.X < 1 then
                v228 = (ui.TopInset() - 4) * 6
                v229 = v234.X - 16
                v230 = 6
            else
                v228 = (button.AbsolutePosition.X + button.AbsoluteSize.X - absolutePosition.X) / v232 + 12
                v230 = (button.AbsolutePosition.Y - absolutePosition.Y) / v232
                local topbarInset = guiService.TopbarInset
                v229 = if 0 < topbarInset.Width then (firstAncestorOfClass.AbsolutePosition.X + topbarInset.Max.X - absolutePosition.X) / v232 - 8 else v234.X - 16
            end

            local v238 = math.min(v229, v234.X - 16)

            if state.IsFfa() then
                v231 = 554
            else
                local clampedValue = math.clamp(state.TeamSize(), 1, 3)

                if not (3 <= clampedValue) then
                    v231 = ((clampedValue * 54) + 154 + ((clampedValue - 1) * 6)) * 2 + 24
                else
                    v231 = 700
                end
            end

            local v240 = (v238 - v228) / v231

            if v240 < 0.55 then
                local v241 = math.min(1, (v234.X - 32) / v231)
                return UDim2.new(0.5, 0, 0, ui.TopInset()), v241
            end

            local v242 = math.min(v240, 1)
            local v243 = v231 * v242
            local v244 = v234.X / 2

            if v244 - (v243 / 2) < v228 then
                v244 = v228 + v243 / 2
            end

            if v238 < v244 + (v243 / 2) then
                v244 = math.max(v228 + (v243 / 2), v238 - (v243 / 2))
            end

            return UDim2.fromOffset(math.floor(v244), (math.floor((math.max(2, v230))))), v242
        end

        local function layout()
            --[[
              name: layout
              line: 771
              upvalues:
                ui (copy, index: 1)
                phoneBoardHome (copy, index: 2)
                udim2 (ref,  index: 3)
                ui7 (copy, index: 4)
                v203 (ref,  index: 5)
                tween (ref,  index: 6)
                instance (copy, index: 7)
                a5 (copy, index: 8)
                redodgeBoard (copy, index: 9)
                ui4 (copy, index: 10)
            ]]
            local v246 = ui.TopInset()

            if ui.Compact then
                local udim22, scale = phoneBoardHome()
                udim2 = udim22
                ui7.Scale = scale
            else
                udim2 = UDim2.new(0.5, 0, 0, v246)
                ui7.Scale = 1
            end

            local position = udim2 + UDim2.fromOffset(v203, 0)

            if tween then
                tween:Cancel()
                tween = nil
            end

            instance.Position = position

            if a5.KillFeedRelayout then
                a5.KillFeedRelayout()
            end

            task.defer(redodgeBoard, false)
            local v250 = not a5.HotbarWidth and 372 or a5.HotbarWidth()
            ui4.Size = UDim2.fromOffset(v250, 40)
            local v251 = not a5.HotbarTop and 110 or a5.HotbarTop()
            ui4.Position = UDim2.new(0.5, 0, 1, -(v251 + 8))
        end

        layout()
        ui.LayoutChanged:Connect(layout)
        ui.TopInsetChanged:Connect(layout)
        local isBusy = false

        local function queueLayout()
            --[[
              name: queueLayout
              line: 793
              upvalues:
                isBusy (ref,  index: 1)
                layout (copy, index: 2)
            ]]
            if isBusy then
                return
            end

            isBusy = true

            task.defer(
                function()
                    --[[
                      line: 798
                      upvalues:
                        isBusy (ref,  index: 1)
                        layout (copy, index: 2)
                    ]]
                    isBusy = false
                    layout()
                end
            )
        end

        ui.ScaleChanged:Connect(queueLayout)
        ui2:GetPropertyChangedSignal("AbsoluteSize"):Connect(queueLayout)

        if a5.TopbarSettings and a5.TopbarSettings.Button then
            a5.TopbarSettings.Button:GetPropertyChangedSignal("AbsolutePosition"):Connect(queueLayout)
        end

        if a5.HotbarChanged then
            a5.HotbarChanged.Event:Connect(layout)
        end

        if a5.ToastAvoid then
            a5.ToastAvoid("Scoreboard", instance)
        end

        local heartbeatConnection = nil

        local function refreshVisible()
            --[[
              name: refreshVisible
              line: 817
              upvalues:
                state (copy, index: 1)
                a5 (copy, index: 2)
                v194 (ref,  index: 3)
                ui2 (copy, index: 4)
                ui4 (copy, index: 5)
                instance (copy, index: 6)
                heartbeatConnection (ref,  index: 7)
                runService (copy, index: 8)
                tickTimer (copy, index: 9)
                v183 (ref,  index: 10)
                parent3 (copy, index: 11)
            ]]
            local v256 = state.SeesMatch() and not a5.HudHidden or v194 ~= nil

            if state.Match == nil or state.Match.phase == "Loading" then
                v256 = false
                v256 = state
            else
                v256 = state
            end

            ui2.Visible = v256
            local v257 = v256.IsAlive() and not v256.Watching()
            ui4.Visible = v257 or v194 ~= nil
            instance.Visible = v194 == nil

            if a5.TopbarSettings then
                a5.TopbarSettings.SetHidden("Replay", v194 ~= nil)
            end

            if v256 and not heartbeatConnection then
                heartbeatConnection = runService.Heartbeat:Connect(
                    function()
                        --[[
                          line: 830
                          upvalues:
                            tickTimer (copy, index: 1)
                            v183 (ref,  index: 2)
                            parent3 (copy, index: 3)
                        ]]
                        tickTimer()

                        if v183 then
                            parent3.BackgroundTransparency = (math.sin(os.clock() * 8) * 0.25) + 0.25
                            return
                        end

                        if parent3.BackgroundTransparency ~= 0 then
                            parent3.BackgroundTransparency = 0
                        end
                    end
                )

                return
            end

            if not v256 and heartbeatConnection then
                heartbeatConnection:Disconnect()
                heartbeatConnection = nil
            end
        end

        if state.IsFfa() then
            v6 = 6
        else
            v6 = state.TeamSize()
        end

        state.MatchChanged:Connect(
            function(a258)
                --[[
                  line: 844
                  upvalues:
                    paintBoard (copy, index: 1)
                    refreshVisible (copy, index: 2)
                    state (copy, index: 3)
                    v6 (ref,  index: 4)
                    isBusy (ref,  index: 5)
                    layout (copy, index: 6)
                ]]
                paintBoard(a258)
                refreshVisible()
                local v259 = state.IsFfa(a258) and 6 or state.TeamSize()

                if v259 ~= v6 then
                    v6 = v259

                    if not isBusy then
                        isBusy = true

                        task.defer(
                            function()
                                --[[
                                  line: 798
                                  upvalues:
                                    isBusy (ref,  index: 1)
                                    layout (copy, index: 2)
                                ]]
                                isBusy = false
                                layout()
                            end
                        )
                    end
                end
            end
        )

        state.PlayerStateChanged:Connect(refreshVisible)

        state.WatchChanged:Connect(
            function()
                --[[
                  line: 855
                  upvalues:
                    paintBoard (copy, index: 1)
                    state (copy, index: 2)
                    refreshVisible (copy, index: 3)
                ]]
                paintBoard(state.Match)
                refreshVisible()
            end
        )

        state.AttrChanged:Connect(
            function(a260)
                --[[
                  line: 859
                  upvalues:
                    refreshVisible (copy, index: 1)
                    paintBoard (copy, index: 2)
                    state (copy, index: 3)
                ]]
                if a260 == "Alive" or a260 == "Team" then
                    refreshVisible()
                    paintBoard(state.Match)
                end
            end
        )

        a5.HudHiddenChanged:Connect(refreshVisible)
        paintBoard(state.Match)
        refreshVisible()
        a5.MatchHud = {PortraitSize = 54, Root = ui2, Board = instance, Health = ui4, Center = v17}

        local function KillFeedTop()
            --[[
              name: KillFeedTop
              line: 872
              upvalues:
                ui (copy, index: 1)
                instance (copy, index: 2)
                ui2 (copy, index: 3)
                v203 (ref,  index: 4)
                boardHomeRect (copy, index: 5)
            ]]
            if ui.Compact and instance.Visible then
                local v262 = math.max(ui.Scale, 0.01)
                local absolutePosition = ui2.AbsolutePosition
                local v264 = (instance.AbsolutePosition.X + instance.AbsoluteSize.X - absolutePosition.X) / v262
                local v265 = (instance.AbsolutePosition.Y + instance.AbsoluteSize.Y - absolutePosition.Y) / v262

                if not ((ui2.AbsoluteSize / v262).X - 340 < v264) then
                    return nil
                end

                local v266 = v265 + 8

                if ui.TopInset() < v266 then
                    return v265 + 8
                end

                return nil
            end

            if v203 <= 0 then
                return nil
            end

            return boardHomeRect().Max.Y + 8
        end

        a5.MatchHud.KillFeedTop = KillFeedTop

        local function SetReplaySource(replaySource)
            --[[
              name: SetReplaySource
              line: 891
              upvalues:
                v194 (ref,  index: 1)
                hookCharacter (copy, index: 2)
                localPlayer (copy, index: 3)
                refreshVisible (copy, index: 4)
            ]]
            v194 = replaySource
            local v269 = replaySource or localPlayer.Character
            hookCharacter(v269)
            refreshVisible()
        end

        a5.MatchHud.SetReplaySource = SetReplaySource
    end)
}