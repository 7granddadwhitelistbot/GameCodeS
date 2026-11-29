local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local _ = game:GetService("RunService")
local GunGame = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("GunGame"))

local function optional(childName: string)
    --[[
      name: optional
      line: 30
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local child = replicatedStorage:WaitForChild("Shared"):FindFirstChild(childName)

    local success, result = pcall(
        function()
            --[[
              line: 32
              upvalues:
                child (copy, index: 1)
            ]]
            if child then
                return (require(child))
            end

            return nil
        end
    )

    if success and type(result) == "table" then
        return result
    end

    return nil
end

return {
    Init = (function(a10)
        --[[
          name: Init
          line: 40
          upvalues:
            players (copy, index: 1)
            GunGame (copy, index: 2)
            optional (copy, index: 3)
        ]]
        local ui = a10.UI
        local theme = a10.Theme
        local state = a10.State
        local portraits = a10.Portraits
        local weaponIcon = a10.WeaponIcon
        local colors = theme.Colors
        local fonts = theme.Fonts
        local localPlayer = players.LocalPlayer
        local matchHud = a10.MatchHud

        if not matchHud or not matchHud.Board or not matchHud.Root then
            warn("[UI] GunHud: MatchHud missing")
            return
        end

        local board = matchHud.Board
        local root = matchHud.Root
        local portraitSize = matchHud.PortraitSize or 54
        local maxValue = GunGame.Steps()
        local gold = colors.Gold
        Color3.fromRGB(120, 86, 18)

        local function ffa()
            --[[
              name: ffa
              line: 56
              upvalues:
                state (copy, index: 1)
            ]]
            return state.IsFfa()
        end

        local function standings()
            --[[
              name: standings
              line: 61
              upvalues:
                GunGame (copy, index: 1)
                state (copy, index: 2)
            ]]
            return GunGame.Standings(state.AllMembers())
        end

        local function myMember()
            --[[
              name: myMember
              line: 64
              upvalues:
                state (copy, index: 1)
            ]]
            return (state.FindMember(state.MyId()))
        end

        local parent = ui.new("Frame", {Name = "Ffa", Visible = false, Size = UDim2.fromScale(1, 1), Parent = board})
        local v29 = {}

        for index = 1, 6 do
            local v31 = if index <= 3 then 263 - ((3 - index) * (portraitSize + 8)) - portraitSize / 2 else 437 + ((index - 4) * (portraitSize + 8)) + portraitSize / 2
            local ui2 = ui.new("Frame", {Name = "S" .. index, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromOffset(v31, 2), Size = UDim2.fromOffset(portraitSize, portraitSize), BackgroundColor3 = theme.Darken(colors.Enemy, 0.55), BackgroundTransparency = 0.1, (ui.Corner(theme.Radius.Pill)), Parent = parent})
            local ring = ui.Stroke(colors.Enemy, 2.5, 0)
            ring.Parent = ui2
            local img = ui.new("ImageLabel", {Name = "Img", Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
            local dim = ui.new("Frame", {Name = "Dim", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Visible = false, ZIndex = 2, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
            local x = ui.Icon("cross", portraitSize - 18, colors.Danger, {Thickness = 5, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui2})
            x.Visible = false
            local ui3 = ui.new("Frame", {Name = "Step", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 3), Size = UDim2.fromOffset(34, 20), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, ZIndex = 4, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
            local pillText = ui.new("TextLabel", {Name = "N", AutoLocalize = false, Text = "1", TextSize = 16, ZIndex = 5, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = ui3})
            local v39 = ui.Glyph("crown", 22, gold, {ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(6, 6), Parent = ui2})
            ui.TextStroke(colors.Void, 2, 0.2).Parent = v39
            v39.Visible = false
            v29[index] = {who = nil, step = nil, holder = ui2, img = img, ring = ring, dim = dim, x = x, pill = ui3, pillText = pillText, crown = v39}
        end

        local function paintBoard()
            --[[
              name: paintBoard
              line: 122
              upvalues:
                state (copy, index: 1)
                parent (copy, index: 2)
                GunGame (copy, index: 3)
                v29 (copy, index: 4)
                portraits (copy, index: 5)
                colors (copy, index: 6)
                gold (copy, index: 7)
                theme (copy, index: 8)
                maxValue (copy, index: 9)
                ui (copy, index: 10)
            ]]
            local visible = state.IsFfa() and state.Match ~= nil
            parent.Visible = visible

            if not visible then
                return
            end

            local v42 = GunGame.Standings(state.AllMembers())
            local v43 = state.MyId()
            local v44 = v42[1]
            local _

            for v46, v47 in v29 do
                local v48 = v42[v46]
                v47.holder.Visible = v48 ~= nil

                if v48 then
                    local v49
                    local v50
                    local v51
                    portraits.Apply(v47.img, v48, 60)
                    local v52 = v48.id == v43
                    local visible2 = v48 == v44 and 1 < (v48.step or 1)
                    local visible3 = v48.alive == false
                    v47.x.Visible = visible3
                    v47.dim.Visible = visible3 or (v48.connected == false)
                    local setTint = portraits.SetTint
                    local img = v47.img
                    local color3 = if visible3 then Color3.fromRGB(150, 150, 150) else Color3.new(1, 1, 1)
                    local v58 = visible3 and 0.35 or 0
                    setTint(img, color3, v58)
                    local v59 = if v52 then colors.Ally else colors.Enemy
                    local ring = v47.ring

                    if visible2 then
                        v49 = gold
                    else
                        v49 = if visible3 then Color3.fromRGB(90, 84, 78) else v59
                    end

                    ring.Color = v49
                    v47.ring.Thickness = not v52 and not visible2 and 2.5 or 3.5
                    v47.holder.BackgroundColor3 = theme.Darken(v59, 0.55)
                    v47.crown.Visible = visible2
                    local step = math.clamp((v48.step or 1), 1, maxValue)
                    v47.pillText.Text = tostring(step)
                    local pillText = v47.pillText

                    if visible2 then
                        v50 = colors.TextDark or colors.Void
                    else
                        v50 = if maxValue <= step then gold else colors.Text
                    end

                    pillText.TextColor3 = v50
                    local pill = v47.pill

                    if visible2 then
                        v51 = gold
                    else
                        v51 = if v52 then theme.Darken(colors.Ally, 0.45) else colors.Void
                    end

                    pill.BackgroundColor3 = v51
                    v47.pill.BackgroundTransparency = visible2 and 0 or 0.25
                    v47.final = maxValue <= step and not visible3
                    v47.base = v47.ring.Color

                    if v47.who ~= v48.id or v47.step and (v47.step < step) then
                        if v47.who ~= nil then
                            ui.Pop(v47.holder, 1.12)
                        end

                        v47.who = v48.id
                        v47.step = step
                    end
                end
            end
        end

        ui.Every(
            parent,
            0.05,
            function()
                --[[
                  line: 167
                  upvalues:
                    parent (copy, index: 1)
                    v29 (copy, index: 2)
                    gold (copy, index: 3)
                ]]
                if not parent.Visible then
                    return
                end

                local timestamp = os.clock()

                for _, v66 in v29 do
                    if v66.final then
                        local v67

                        if not v66.holder.Visible then
                            continue
                        end

                        local alpha = math.sin(timestamp * 10) * 0.5 + 0.5
                        local ring = v66.ring
                        v67 = if const base = v66.base then base else gold
                        ring.Color = v67:Lerp(Color3.fromRGB(255, 226, 120), alpha)
                        v66.ring.Thickness = (alpha * 1.5) + 3.5
                    end
                end
            end
        )

        local parent2 = ui.new("Frame", {Name = "GunLadder", AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(372, 34), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Visible = false, ui.Corner(10), (ui.Stroke(colors.Stroke, 1.5, 0.75)), Parent = root})
        local parent3 = ui.new("TextLabel", {Name = "Step", AutoLocalize = false, RichText = true, Text = "1/12", TextSize = 22, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(62, 26), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent2})
        ui.TextStroke(colors.Void, 1.5, 0.4).Parent = parent3
        local parent4 = ui.new("Frame", {Name = "Segments", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 74, 0.5, 0), Size = UDim2.new(1, -186, 0, 10), (ui.List(Enum.FillDirection.Horizontal, 3, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
        local v74 = {}

        for layoutOrder = 1, maxValue do
            v74[layoutOrder] = ui.new("Frame", {Name = "S" .. layoutOrder, Size = UDim2.new(1 / maxValue, -3, 1, 0), BackgroundColor3 = Color3.fromRGB(52, 56, 68), LayoutOrder = layoutOrder, (ui.Corner(3)), Parent = parent4})
        end

        local parent5 = ui.new("Frame", {Name = "Next", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(100, 30), Parent = parent2})
        local ui4 = ui.new("TextLabel", {Name = "Word", Text = "NEXT", TextSize = 13, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(60, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent5})
        local ui5 = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(32, 32), Parent = parent5})
        local parent6 = ui.new("TextLabel", {Name = "Final", Text = "A KILL WINS", TextSize = 15, Visible = false, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -4, 0.5, 0), Size = UDim2.fromOffset(120, 18), FontFace = fonts.Heavy, TextColor3 = gold, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent5})
        ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent6
        local step = 0

        local function paintStrip(a82: boolean)
            --[[
              name: paintStrip
              line: 257
              upvalues:
                state (copy, index: 1)
                maxValue (copy, index: 2)
                parent3 (copy, index: 3)
                gold (copy, index: 4)
                colors (copy, index: 5)
                v74 (copy, index: 6)
                theme (copy, index: 7)
                parent2 (copy, index: 8)
                ui4 (copy, index: 9)
                ui5 (copy, index: 10)
                parent6 (copy, index: 11)
                weaponIcon (copy, index: 12)
                GunGame (copy, index: 13)
                step (ref,  index: 14)
                ui (copy, index: 15)
                parent5 (copy, index: 16)
            ]]
            local v84 = if const member = state.FindMember(state.MyId()) then member.step or 1 else 1
            local clampedValue = math.clamp(v84, 1, maxValue)
            local visible = maxValue <= clampedValue
            parent3.Text = string.format("%d<font size=\"15\" color=\"#8C93A5\">/%d</font>", clampedValue, maxValue)
            parent3.TextColor3 = if visible then gold else colors.Text

            for v87, v88 in v74 do
                local v89

                if v87 < clampedValue then
                    v89 = if visible then gold else colors.Accent
                elseif v87 == clampedValue then
                    v89 = if visible then theme.Lighten(gold, 0.2) else theme.Lighten(colors.Accent, 0.35)
                else
                    v89 = Color3.fromRGB(52, 56, 68)
                end

                v88.BackgroundColor3 = v89
                v88.BackgroundTransparency = not (v87 <= clampedValue) and 0.2 or 0
            end

            if const uiStroke = parent2:FindFirstChildOfClass("UIStroke") then
                uiStroke.Color = if visible then gold else colors.Stroke
                uiStroke.Transparency = visible and 0.35 or 0.75
            end

            ui4.Visible = not visible
            ui5.Visible = not visible
            parent6.Visible = visible

            if not visible then
                local v91 = {glow = false}
                weaponIcon.Set(ui5, GunGame.WeaponAt(clampedValue + 1), v91)
            end

            if a82 and step < clampedValue and 0 < step then
                if const v92 = v74[clampedValue] then
                    ui.Pop(v92, 1.8)
                end

                ui.Bump(parent3, 0.25)
                ui.Pop(parent5, 1.15)
            end

            step = clampedValue
        end

        local function layoutStrip()
            --[[
              name: layoutStrip
              line: 291
              upvalues:
                a10 (copy, index: 1)
                parent2 (copy, index: 2)
                ui (copy, index: 3)
            ]]
            local v94
            local v95 = not a10.HotbarWidth and 372 or a10.HotbarWidth()
            local v96 = not a10.HotbarTop and 110 or a10.HotbarTop()
            local udim2FromOffset = UDim2.fromOffset
            local v98 = math.max(300, v95)

            if ui.Compact then
                v94 = 30
            else
                v94 = 34
            end

            parent2.Size = udim2FromOffset(v98, v94)
            parent2.Position = UDim2.new(0.5, 0, 1, -(((v96 + 8) + 40) + 6))
        end

        layoutStrip()
        ui.LayoutChanged:Connect(layoutStrip)

        if a10.HotbarChanged then
            a10.HotbarChanged.Event:Connect(layoutStrip)
        end

        local parent7 = ui.Pill("SPAWN PROTECTION", Color3.fromRGB(26, 62, 108), {Name = "SpawnProtection", Height = 24, TextSize = 13, PadX = 10, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 46), Parent = root})
        ui.Stroke(colors.Ally, 1.5, 0.3).Parent = parent7
        parent7.Visible = false
        local shieldedChangedConnection = nil

        local function paintShield()
            --[[
              name: paintShield
              line: 318
              upvalues:
                localPlayer (copy, index: 1)
                state (copy, index: 2)
                parent7 (copy, index: 3)
                ui (copy, index: 4)
            ]]
            local character = localPlayer.Character
            local shielded = state.IsFfa() and character ~= nil and character:GetAttribute("Shielded") == true

            if shielded and not parent7.Visible then
                parent7.Visible = true
                ui.Pop(parent7, 1.2)

                return
            end

            if not shielded then
                parent7.Visible = false
            end
        end

        local function hookShield(character: Model)
            --[[
              name: hookShield
              line: 328
              upvalues:
                shieldedChangedConnection (ref,  index: 1)
                paintShield (copy, index: 2)
                localPlayer (copy, index: 3)
                state (copy, index: 4)
                parent7 (copy, index: 5)
                ui (copy, index: 6)
            ]]
            if shieldedChangedConnection then
                shieldedChangedConnection:Disconnect()
                shieldedChangedConnection = nil
            end

            if character then
                shieldedChangedConnection = character:GetAttributeChangedSignal("Shielded"):Connect(paintShield)
            end

            local character2 = localPlayer.Character
            local shielded = state.IsFfa() and character2 ~= nil and character2:GetAttribute("Shielded") == true

            if shielded and not parent7.Visible then
                parent7.Visible = true
                ui.Pop(parent7, 1.2)

                return
            end

            if not shielded then
                parent7.Visible = false
            end
        end

        localPlayer.CharacterAdded:Connect(hookShield)
        local character = localPlayer.Character

        if shieldedChangedConnection then
            shieldedChangedConnection:Disconnect()
            shieldedChangedConnection = nil
        end

        if character then
            shieldedChangedConnection = character:GetAttributeChangedSignal("Shielded"):Connect(paintShield)
        end

        local character2 = localPlayer.Character
        local shielded = state.IsFfa() and character2 ~= nil and character2:GetAttribute("Shielded") == true

        if shielded and not parent7.Visible then
            parent7.Visible = true
            ui.Pop(parent7, 1.2)
        elseif not shielded then
            parent7.Visible = false
        end

        local parent8 = ui.new("Frame", {Name = "GunCallout", Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.27), Size = UDim2.fromOffset(620, 96), Parent = a10.Canvas.Overlay})
        local parent9 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), Parent = parent8})
        local parent10 = ui.new("Frame", {Name = "Row", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), (ui.List(Enum.FillDirection.Horizontal, 14, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent9})
        local ui6 = ui.new("Frame", {Name = "Icon", LayoutOrder = 1, Size = UDim2.fromOffset(76, 76), Parent = parent10})
        local parent11 = ui.new("Frame", {Name = "Text", LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 80), Parent = parent10})
        local parent12 = ui.new("TextLabel", {Name = "Caption", Text = "", TextSize = 18, AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.fromOffset(0, 4), Size = UDim2.fromOffset(0, 22), FontFace = fonts.Heavy, TextColor3 = colors.Accent, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent11})
        ui.TextStroke(colors.Void, 2, 0.2).Parent = parent12
        local parent13 = ui.DisplayText({Name = "Weapon", Text = "", TextSize = 48, StrokeThickness = 3, AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.fromOffset(0, 26), Size = UDim2.fromOffset(0, 50), TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent11})
        local v118 = ui.Gradient(colors.Text, colors.Text, 90)
        v118.Parent = parent13
        local count = 0

        local function showCallout(a121, text: string?, glow: boolean)
            --[[
              name: showCallout
              line: 390
              upvalues:
                count (ref,  index: 1)
                weaponIcon (copy, index: 2)
                ui6 (copy, index: 3)
                parent12 (copy, index: 4)
                gold (copy, index: 5)
                colors (copy, index: 6)
                parent13 (copy, index: 7)
                a10 (copy, index: 8)
                v118 (copy, index: 9)
                theme (copy, index: 10)
                parent8 (copy, index: 11)
                ui (copy, index: 12)
                parent9 (copy, index: 13)
            ]]
            local v124
            local volume
            count += 1
            local v126 = count
            weaponIcon.Set(ui6, a121, {glow = glow})
            ui6.Visible = true
            parent12.Text = text
            parent12.TextColor3 = if glow then gold else colors.Accent
            parent13.Text = a10.Loc.T(string.upper(a10.WeaponInfo.Name(a121)))
            v118.Color = if glow then ColorSequence.new(Color3.fromRGB(255, 236, 170), gold) else ColorSequence.new(colors.Text, theme.Lighten(colors.Accent, 0.55))
            local udim2FromScale = UDim2.fromScale
            local v128 = ui.Compact and 0.24 or 0.27
            parent8.Position = udim2FromScale(0.5, v128)
            parent8.Visible = true
            ui.Unfade(parent9)
            ui.SlideIn(parent9, Vector2.new(0, 22), theme.Tween.PopSmall, UDim2.new())
            local pop = ui.Pop

            if glow then
                v124 = 1.6
                v124 = a10
            else
                v124 = 1.35
                v124 = a10
            end

            pop(ui6, v124)
            local play = v124.Sounds.Play
            local v131 = glow and "Stinger" or "LevelUp"
            local v132 = {}

            if glow then
                volume = 0.8
            else
                volume = 0.55
            end

            v132.volume = volume
            play(v131, v132)
            local taskDelay = task.delay
            local v134 = glow and 2.2 or 1.4

            taskDelay(
                v134,
                function()
                    --[[
                      line: 405
                      upvalues:
                        v126 (copy, index: 1)
                        count (ref,  index: 2)
                        ui (copy, index: 3)
                        parent9 (copy, index: 4)
                        parent8 (copy, index: 5)
                    ]]
                    if v126 ~= count then
                        return
                    end

                    ui.FadeOut(parent9, TweenInfo.new(0.3))

                    task.delay(
                        0.32,
                        function()
                            --[[
                              line: 410
                              upvalues:
                                v126 (copy, index: 1)
                                count (ref,  index: 2)
                                parent8 (copy, index: 3)
                            ]]
                            if v126 == count then
                                parent8.Visible = false
                            end
                        end
                    )
                end
            )
        end

        local v135 = optional("Sfx")
        local v136 = optional("Camera")

        local function sfx(a138)
            --[[
              name: sfx
              line: 419
              upvalues:
                v135 (copy, index: 1)
            ]]
            if v135 and type(v135.Play) == "function" then
                pcall(v135.Play, a138)
            end
        end

        local function showThreat(text: string)
            --[[
              name: showThreat
              line: 426
              upvalues:
                count (ref,  index: 1)
                weaponIcon (copy, index: 2)
                ui6 (copy, index: 3)
                GunGame (copy, index: 4)
                maxValue (copy, index: 5)
                parent12 (copy, index: 6)
                theme (copy, index: 7)
                colors (copy, index: 8)
                parent13 (copy, index: 9)
                v118 (copy, index: 10)
                gold (copy, index: 11)
                parent8 (copy, index: 12)
                ui (copy, index: 13)
                parent9 (copy, index: 14)
                v135 (copy, index: 15)
            ]]
            count += 1
            local v141 = count
            local v142 = {glow = true}
            weaponIcon.Set(ui6, GunGame.WeaponAt(maxValue), v142)
            ui6.Visible = true
            parent12.Text = "FINAL WEAPON  ·  STOP THEM"
            parent12.TextColor3 = theme.Lighten(colors.Enemy, 0.2)
            parent13.Text = string.upper(text)
            v118.Color = ColorSequence.new(theme.Lighten(colors.Enemy, 0.35), gold)
            local udim2FromScale = UDim2.fromScale
            local v144 = ui.Compact and 0.24 or 0.27
            parent8.Position = udim2FromScale(0.5, v144)
            parent8.Visible = true
            ui.Unfade(parent9)
            ui.SlideIn(parent9, Vector2.new(0, 22), theme.Tween.PopSmall, UDim2.new())
            ui.Pop(ui6, 1.6)

            task.delay(
                0.12,
                function()
                    --[[
                      line: 440
                      upvalues:
                        v141 (copy, index: 1)
                        count (ref,  index: 2)
                        ui (copy, index: 3)
                        parent9 (copy, index: 4)
                    ]]
                    if v141 == count then
                        ui.Shake(parent9, 6)
                    end
                end
            )

            if v135 and type(v135.Play) == "function" then
                pcall(v135.Play, "Match/Final_Weapon")
            end

            task.delay(
                2.8,
                function()
                    --[[
                      line: 446
                      upvalues:
                        v141 (copy, index: 1)
                        count (ref,  index: 2)
                        ui (copy, index: 3)
                        parent9 (copy, index: 4)
                        parent8 (copy, index: 5)
                    ]]
                    if v141 ~= count then
                        return
                    end

                    ui.FadeOut(parent9, TweenInfo.new(0.3))

                    task.delay(
                        0.32,
                        function()
                            --[[
                              line: 451
                              upvalues:
                                v141 (copy, index: 1)
                                count (ref,  index: 2)
                                parent8 (copy, index: 3)
                            ]]
                            if v141 == count then
                                parent8.Visible = false
                            end
                        end
                    )
                end
            )
        end

        parent13.AutoLocalize = false
        local v145 = ui.Assets and ui.Assets.Fx or {}
        local ui7 = ui.new("ImageLabel", {Name = "GunFinalVignette", ImageTransparency = 1, Visible = false, ZIndex = 0, Size = UDim2.fromScale(1, 1), Image = v145.Vignette
            or "", ImageColor3 = gold, ScaleType = Enum.ScaleType.Stretch, Parent = a10.Canvas.Overlay})

        local function holdingFinal()
            --[[
              name: holdingFinal
              line: 476
              upvalues:
                localPlayer (copy, index: 1)
                state (copy, index: 2)
            ]]
            local character = localPlayer.Character
            return state.IsFfa()
                and character ~= nil
                and character:GetAttribute("GunFinal") == true
                and state.IsAlive()
                and state.Phase() ~= "MatchEnd"
        end

        local function paintVignette()
            --[[
              name: paintVignette
              line: 480
              upvalues:
                localPlayer (copy, index: 1)
                state (copy, index: 2)
                ui7 (copy, index: 3)
                ui (copy, index: 4)
            ]]
            local character = localPlayer.Character
            local v151 = state.IsFfa()
                and character ~= nil
                and character:GetAttribute("GunFinal") == true
                and state.IsAlive()
                and state.Phase() ~= "MatchEnd"
            if v151 then
                if not ui7.Visible then
                    ui7.Visible = true
                    local v152 = {ImageTransparency = 0.8}
                    ui.Tween(ui7, TweenInfo.new(0.4), v152)

                    return
                end
            end

            if not v151 and ui7.Visible then
                ui7.Visible = false
                ui7.ImageTransparency = 1
            end
        end

        local function finalMoment()
            --[[
              name: finalMoment
              line: 490
              upvalues:
                v135 (copy, index: 1)
                v136 (copy, index: 2)
                ui7 (copy, index: 3)
                ui (copy, index: 4)
            ]]
            if v135 and type(v135.Play) == "function" then
                pcall(v135.Play, "Match/Final_Round")
            end

            if v136 then
                if type(v136.Shake) == "function" then
                    pcall(v136.Shake, 0.45, 0.45)
                end

                if type(v136.FovKick) == "function" then
                    pcall(v136.FovKick, 5, 0.08, 0.5)
                end
            end

            ui7.Visible = true
            ui7.ImageTransparency = 0.25
            local v154 = {ImageTransparency = 0.8}
            ui.Tween(ui7, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v154)
        end

        local gunFinalChangedConnection = nil

        local function hookFinal(character: Model)
            --[[
              name: hookFinal
              line: 507
              upvalues:
                gunFinalChangedConnection (ref,  index: 1)
                paintVignette (copy, index: 2)
            ]]
            if gunFinalChangedConnection then
                gunFinalChangedConnection:Disconnect()
                gunFinalChangedConnection = nil
            end

            if character then
                gunFinalChangedConnection = character:GetAttributeChangedSignal("GunFinal"):Connect(paintVignette)
            end

            paintVignette()
        end

        localPlayer.CharacterAdded:Connect(hookFinal)
        local character3 = localPlayer.Character

        if gunFinalChangedConnection then
            gunFinalChangedConnection:Disconnect()
            gunFinalChangedConnection = nil
        end

        if character3 then
            gunFinalChangedConnection = character3:GetAttributeChangedSignal("GunFinal"):Connect(paintVignette)
        end

        paintVignette()

        local function refresh()
            --[[
              name: refresh
              line: 521
              upvalues:
                state (copy, index: 1)
                paintBoard (copy, index: 2)
                parent2 (copy, index: 3)
                root (copy, index: 4)
                a10 (copy, index: 5)
                paintStrip (copy, index: 6)
                parent8 (copy, index: 7)
                parent7 (copy, index: 8)
                localPlayer (copy, index: 9)
                ui (copy, index: 10)
                paintVignette (copy, index: 11)
            ]]
            local v160 = state.IsFfa() and state.SeesMatch()
            paintBoard()
            local v161 = state.Phase()
            local v162 = state.IsAlive() and not state.Watching()
            parent2.Visible = v160 and v162 and root.Visible and not a10.HudHidden and v161 ~= "MatchEnd"

            if v160 then
                paintStrip(true)
            end

            if v160 then
                local character = localPlayer.Character
                local shielded = state.IsFfa() and character ~= nil and character:GetAttribute("Shielded") == true

                if shielded and not parent7.Visible then
                    parent7.Visible = true
                    ui.Pop(parent7, 1.2)
                elseif not shielded then
                    parent7.Visible = false
                end
            else
                parent8.Visible = false
                parent7.Visible = false
            end

            paintVignette()
        end

        state.MatchChanged:Connect(refresh)
        state.PlayerStateChanged:Connect(refresh)
        state.WatchChanged:Connect(refresh)

        state.AttrChanged:Connect(
            function(a165)
                --[[
                  line: 541
                  upvalues:
                    refresh (copy, index: 1)
                ]]
                if a165 == "Alive" or a165 == "Team" then
                    refresh()
                end
            end
        )

        root:GetPropertyChangedSignal("Visible"):Connect(refresh)
        a10.HudHiddenChanged:Connect(refresh)

        a10.OnMatchEvent(
            function(a166, a167)
                --[[
                  line: 549
                  upvalues:
                    state (copy, index: 1)
                    maxValue (copy, index: 2)
                    showCallout (copy, index: 3)
                    GunGame (copy, index: 4)
                    finalMoment (ref,  index: 5)
                    showThreat (copy, index: 6)
                    refresh (copy, index: 7)
                    count (ref,  index: 8)
                    parent8 (copy, index: 9)
                    step (ref,  index: 10)
                ]]
                if type(a167) ~= "table" or not state.IsFfa() then
                    return
                end

                if a166 == "GunStep" and type(a167.step) == "number" then
                    local glow = maxValue <= a167.step

                    if a167.id ~= state.MyId() then
                        if glow then
                            showThreat((tostring(a167.name or "?")))
                        end
                    else
                        local formattedText
                        local text = tostring((a167.weaponId or GunGame.WeaponAt(a167.step)))

                        if glow then
                            formattedText = "FINAL WEAPON  ·  A KILL WINS"
                        else
                            formattedText = string.format("WEAPON %d / %d", a167.step, maxValue)
                        end

                        showCallout(text, formattedText, glow)

                        if glow then
                            finalMoment()
                        end
                    end

                    refresh()

                    return
                end

                if a166 == "RoundEnd" or a166 == "MatchEnd" or a166 == "MatchStart" then
                    count += 1
                    parent8.Visible = false
                    step = 0
                    refresh()
                end
            end
        )

        refresh()

        a10.Debug.gunHud = function(a171, a172)
            --[[
              line: 574
              upvalues:
                maxValue (copy, index: 1)
                showCallout (copy, index: 2)
                GunGame (copy, index: 3)
                showThreat (copy, index: 4)
                state (copy, index: 5)
                parent (copy, index: 6)
                parent2 (copy, index: 7)
                step (ref,  index: 8)
                parent7 (copy, index: 9)
            ]]
            if a171 == "promote" then
                local formattedText
                local clampedValue = math.clamp((tonumber(a172) or 2), 1, maxValue)
                local v175 = GunGame.WeaponAt(clampedValue)

                if maxValue <= clampedValue then
                    formattedText = "FINAL WEAPON  ·  A KILL WINS"
                else
                    formattedText = string.format("WEAPON %d / %d", clampedValue, maxValue)
                end

                showCallout(v175, formattedText, maxValue <= clampedValue)
            elseif a171 == "threat" then
                showThreat((tostring((a172 or "Someone"))))
            end

            local v176 = GunGame.Standings(state.AllMembers())
            local standings = {}

            for _, v179 in v176 do
                table.insert(standings, tostring(v179.name) .. ":" .. tostring(v179.step))
            end

            return {ffa = state.IsFfa(), board = parent.Visible, strip = parent2.Visible, step = step, standings = standings, shield = parent7.Visible}
        end
    end)
}