local runService = game:GetService("RunService")
return {
    Init = (function(a2)
        --[[
          name: Init
          line: 13
          upvalues:
            runService (copy, index: 1)
        ]]
        local ui = a2.UI
        local theme = a2.Theme
        local weaponInfo = a2.WeaponInfo
        local weaponIcon = a2.WeaponIcon
        local skins = a2.Skins
        local data = skins.Data
        local colors = theme.Colors
        local fonts = theme.Fonts
        local udim2FromOffset = UDim2.fromOffset
        local color = data.Rarity("exclusive").color
        local v13 = ui.Window(
            {
                Name = "Challenges",
                Title = "CHALLENGES",
                Subtitle = "Limited skins: complete a challenge to unlock its skin for good",
                HeaderHeight = 80,
                OpenSound = "Armory_Open",
                Size = udim2FromOffset(1180, 640),
                Parent = a2.Canvas.Menus,
                OnCloseRequested = (function()
                    --[[
                      name: OnCloseRequested
                      line: 30
                      upvalues:
                        a2 (copy, index: 1)
                    ]]
                    a2.MenuManager.Close("Challenges")
                end)
            }
        )
        local content = v13.Content
        local parent = ui.new("Frame", {Name = "Cards", Position = udim2FromOffset(18, 8), Size = UDim2.new(1, -36, 1, -24), (ui.List(Enum.FillDirection.Horizontal, 18, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)), Parent = content})
        local v16 = {}

        local function weaponName(a18)
            --[[
              name: weaponName
              line: 46
              upvalues:
                weaponInfo (copy, index: 1)
            ]]
            local v19 = weaponInfo.Get(a18)
            local stringUpper = string.upper
            local v21 = if v19 and v19.name then v19.name else a18

            return stringUpper(v21)
        end

        local color3 = Color3.fromRGB(255, 196, 64)
        local startValue = Color3.fromRGB(28, 40, 110)

        for layoutOrder, challenge in data.CHALLENGES do
            table.insert(
                v16,
                ((function(def, layoutOrder)
                    --[[
                      name: makeCard
                      line: 54
                      upvalues:
                        data (copy, index: 1)
                        color3 (copy, index: 2)
                        color (copy, index: 3)
                        ui (copy, index: 4)
                        udim2FromOffset (copy, index: 5)
                        parent (copy, index: 6)
                        colors (copy, index: 7)
                        startValue (copy, index: 8)
                        v13 (copy, index: 9)
                        weaponIcon (copy, index: 10)
                        fonts (copy, index: 11)
                        theme (copy, index: 12)
                        weaponInfo (copy, index: 13)
                        skins (copy, index: 14)
                        a2 (copy, index: 15)
                    ]]
                    local imageTransparency
                    local imageTransparency2
                    local text
                    local v31
                    local v32 = data.Get(def.skin)
                    local special = def.special == true
                    local v34 = if special then color3 else color
                    local ui2 = ui.new("Frame", {BackgroundTransparency = 1, Name = def.id, Size = udim2FromOffset(360, 560), LayoutOrder = layoutOrder, Parent = parent})
                    local ui3 = ui.new("Frame", {Name = "Body", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Panel, Parent = ui2, ui.Corner(18)})
                    local scale = ui.GetScaleObj(ui3, "Hover")
                    local stroke = ui.Stroke
                    local v39 = special and 2.5 or 1.5
                    local v40 = special and 0.1 or 0.55
                    local ring = stroke(v34, v39, v40)
                    ring.Parent = ui3
                    local ui4 = ui.new("Frame", {Name = "Art", Position = udim2FromOffset(10, 10), Size = UDim2.new(1, -20, 0, 250), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (ui.Corner(14)), Parent = ui3})

                    if special then
                        ui.Gradient(startValue:Lerp(colors.Void, 0.05), startValue:Lerp(colors.Void, 0.7), 90).Parent = ui4
                    else
                        ui.Gradient(color:Lerp(colors.Void, 0.25), color:Lerp(colors.Void, 0.8), 90).Parent = ui4
                    end

                    local image = ui.Image
                    local rays = ui.Assets.Fx.Rays
                    local v45 = {Name = "Rays", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(520, 520), ImageColor3 = v34:Lerp(Color3.new(1, 1, 1), 0.3)}

                    if special then
                        imageTransparency = 0.7
                    else
                        imageTransparency = 0.82
                    end

                    v45.ImageTransparency = imageTransparency
                    v45.Parent = ui4
                    local v46 = image(rays, v45)
                    local image2 = ui.Image
                    local glow = ui.Assets.Icons.Glow
                    local v49 = {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.9, 0.9), ImageColor3 = v34:Lerp(Color3.new(1, 1, 1), 0.4)}

                    if special then
                        imageTransparency2 = 0.35
                    else
                        imageTransparency2 = 0.45
                    end

                    v49.ImageTransparency = imageTransparency2
                    v49.Parent = ui4
                    local glow2 = image2(glow, v49)

                    if special then
                        ui.Every(
                            v46,
                            0.03333333333333333,
                            function()
                                --[[
                                  line: 74
                                  upvalues:
                                    v13 (copy, index: 1)
                                    v46 (copy, index: 2)
                                ]]
                                if v13.Root.Visible then
                                    v46.Rotation += 0.25
                                end
                            end
                        )

                        local v51 = {Vector2.new(0.14, 0.3), Vector2.new(0.86, 0.26), Vector2.new(0.2, 0.78), Vector2.new(0.8, 0.8)}

                        for v52, vector2 in v51 do
                            local v54 = ui.Image(ui.Assets.Fx.Sparkle, {Name = "Sparkle", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(vector2.X, vector2.Y), Size = udim2FromOffset(22, 22), ImageColor3 = Color3.fromRGB(255, 230, 150), Parent = ui4})

                            ui.Every(
                                v54,
                                0.05,
                                function()
                                    --[[
                                      line: 81
                                      upvalues:
                                        v13 (copy, index: 1)
                                        v52 (copy, index: 2)
                                        v54 (copy, index: 3)
                                    ]]
                                    local visible = v13.Root.Visible
                                    if visible then
                                        local v56 = os.clock() * 2 + v52 * 1.7
                                        v54.ImageTransparency = (((math.sin(v56) * 0.5) + 0.5) * 0.6) + 0.3
                                        v54.Rotation = v56 * 20
                                    end
                                end
                            )
                        end
                    end

                    local icon = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.86, 0.86), Parent = ui4})

                    if v32 then
                        weaponIcon.Set(icon, v32.weapon, {outline = false, glow = false, skin = v32.id})
                    end

                    local parent2 = ui.new("Frame", {Name = "Tags", Position = udim2FromOffset(12, 12), Size = udim2FromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui4})
                    ui.Pill("LIMITED", color, {Name = "Limited", Height = 24, TextSize = 13, Transparency = 0, PadX = 10, LayoutOrder = 1, Parent = parent2})

                    if special then
                        ui.Pill("TOUGHEST", color3, {Name = "Toughest", Height = 24, TextSize = 13, Transparency = 0, PadX = 10, LayoutOrder = 2, TextColor = colors.TextDark, Parent = parent2})
                    end

                    local newUi = ui.new
                    local v60 = {Name = "Mode", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 24), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35}

                    if def.mode ~= "gungame" then
                        text = "3V3"
                    else
                        text = "GUN GAME"
                    end

                    v60.Text = text
                    v60.FontFace = fonts.Heavy
                    v60.TextSize = 13
                    v60.TextColor3 = colors.Text
                    v60[1], v60[2] = ui.Corner(theme.Radius.Pill), (ui.Padding(0, 10, 0, 10))
                    v60.Parent = ui4
                    local chip = newUi("TextLabel", v60)
                    local newUi2 = ui.new
                    local v63 = {Name = "SkinName", AutoLocalize = false, TextSize = 38, Position = udim2FromOffset(22, 272), Size = UDim2.new(1, -44, 0, 40), Text = if v32 then string.upper(v32.name) else "?"}
                    v63.FontFace = fonts.Display
                    v63.TextColor3 = colors.Text
                    v63.TextXAlignment = Enum.TextXAlignment.Left
                    v63.Parent = ui3
                    local name = newUi2("TextLabel", v63)
                    local newUi3 = ui.new
                    local v66 = {Name = "Weapon", TextSize = 15, Position = udim2FromOffset(23, 312), Size = UDim2.new(1, -44, 0, 18)}

                    if v32 then
                        local weapon = v32.weapon
                        local v68 = weaponInfo.Get(weapon)
                        local stringUpper = string.upper
                        local v70 = if v68 and v68.name then v68.name else weapon
                        v31 = stringUpper(v70) .. "  SKIN"
                        v31 = fonts
                    else
                        v31 = ""
                        v31 = fonts
                    end

                    v66.Text = v31
                    v66.FontFace = v31.Heavy
                    v66.TextColor3 = colors.TextDim
                    v66.TextXAlignment = Enum.TextXAlignment.Left
                    v66.Parent = ui3
                    local weapon = newUi3("TextLabel", v66)
                    local goal = ui.new("TextLabel", {Name = "Goal", TextSize = 19, TextWrapped = true, Position = udim2FromOffset(22, 346), Size = UDim2.new(1, -44, 0, 44), Text = string.format(def.title, def.goal), FontFace = v31.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = ui3})
                    local ui5 = ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(22, 400), Size = UDim2.new(1, -112, 0, 14), BackgroundColor3 = colors.Inset, (ui.Corner(7)), Parent = ui3})
                    local fill = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = v34, (ui.Corner(7)), Parent = ui5})
                    local count = ui.new("TextLabel", {Name = "Count", Text = "", TextSize = 22, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -22, 0, 394), Size = udim2FromOffset(80, 26), FontFace = v31.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = ui3})
                    local note = ui.new("TextLabel", {Name = "Note", Text = "", TextSize = 14, Position = udim2FromOffset(22, 424), Size = UDim2.new(1, -44, 0, 18), FontFace = v31.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui3})
                    local btn = ui.Button({Name = "Play", Text = "PLAY", TextSize = 22, Style = "Primary", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -14), Size = UDim2.new(1, -28, 0, 60), Parent = ui3})
                    local done = ui.new("Frame", {Name = "Done", BackgroundTransparency = 1, Visible = false, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -14), Size = UDim2.new(1, -28, 0, 60), Parent = ui3})
                    local v79 = {def = def, holder = ui2, body = ui3, scale = scale, art = ui4, icon = icon, glow = glow2, name = name, weapon = weapon, goal = goal, chip = chip, bar = ui5, fill = fill, count = count, note = note, btn = btn, done = done, ring = ring}

                    btn.Instance.Activated:Connect(
                        function()
                            --[[
                              line: 113
                              upvalues:
                                skins (copy, index: 1)
                                def (copy, index: 2)
                                a2 (copy, index: 3)
                                v32 (copy, index: 4)
                            ]]
                            if skins.ChallengeDone(def.id) then
                                a2.MenuManager.Close("Challenges")

                                task.delay(
                                    0.1,
                                    function()
                                        --[[
                                          line: 116
                                          upvalues:
                                            v32 (copy, index: 1)
                                            a2 (copy, index: 2)
                                        ]]
                                        if v32 then
                                            a2.MenuManager.Open("Skins", {weapon = v32.weapon, skin = v32.id})
                                        end
                                    end
                                )

                                return
                            end

                            a2.MenuManager.Close("Challenges")
                            task.delay(
                                0.1,
                                function()
                                    --[[
                                      line: 123
                                      upvalues:
                                        a2 (copy, index: 1)
                                    ]]
                                    a2.MenuManager.Open("Mode")
                                end
                            )
                        end
                    )

                    ui3.MouseEnter:Connect(
                        function()
                            --[[
                              line: 128
                              upvalues:
                                ui (copy, index: 1)
                                scale (copy, index: 2)
                                theme (copy, index: 3)
                                glow2 (copy, index: 4)
                            ]]
                            if not ui.Touch then
                                ui.Tween(scale, theme.Tween.PopSmall, {Scale = 1.025})
                                local v80 = {ImageTransparency = 0.25}
                                ui.Tween(glow2, TweenInfo.new(0.2), v80)
                            end
                        end
                    )

                    ui3.MouseLeave:Connect(
                        function()
                            --[[
                              line: 134
                              upvalues:
                                ui (copy, index: 1)
                                scale (copy, index: 2)
                                theme (copy, index: 3)
                                glow2 (copy, index: 4)
                            ]]
                            ui.Tween(scale, theme.Tween.Fast, {Scale = 1})
                            local v81 = {ImageTransparency = 0.45}
                            ui.Tween(glow2, TweenInfo.new(0.2), v81)
                        end
                    )

                    return v79
                end)(challenge, layoutOrder))
            )
        end

        local function paint(a83: boolean)
            --[[
              name: paint
              line: 145
              upvalues:
                v16 (copy, index: 1)
                skins (copy, index: 2)
                colors (copy, index: 3)
                ui (copy, index: 4)
                color3 (copy, index: 5)
                color (copy, index: 6)
            ]]
            for _, v85 in v16 do
                local text2
                local def = v85.def
                local v88 = skins.ChallengeValue(def.id)
                local v89 = skins.ChallengeDone(def.id)
                v85.count.Text = v89 and "✓" or string.format("%d/%d", v88, def.goal)
                v85.count.TextColor3 = if v89 then colors.Success else colors.Text
                local v90 = v89 and 1 or v88 / def.goal

                if a83 then
                    v85.fill.Size = UDim2.fromScale(0, 1)
                    ui.Tween(v85.fill, TweenInfo.new(0.7, Enum.EasingStyle.Quint), {Size = UDim2.fromScale(v90, 1)})
                else
                    v85.fill.Size = UDim2.fromScale(v90, 1)
                end

                local v91 = if v85.def.special then color3 else color
                v85.fill.BackgroundColor3 = if v89 then colors.Success else v91
                local note = v85.note

                if v89 then
                    text2 = "UNLOCKED"
                elseif def.kind == "streak" then
                    text2 = string.format("Current run: %d  ·  a 3v3 loss starts over", skins.ChallengeStreak())
                else
                    text2 = def.kind ~= "elims" and "Gun game wins" or "Eliminations in 3v3 matches"
                end

                note.Text = text2
                v85.note.TextColor3 = if v89 then colors.Success else colors.TextMuted
                local btn = v85.btn
                local text = v89 and "VIEW SKIN" or "PLAY"
                btn:SetText(text)
                local btn2 = v85.btn
                local style = v89 and "Dark" or "Primary"
                btn2:SetStyle(style)
                v85.ring.Color = if v89 then colors.Success else v91
            end
        end

        local function layout()
            --[[
              name: layout
              line: 170
              upvalues:
                ui (copy, index: 1)
                v16 (copy, index: 2)
                v13 (copy, index: 3)
                udim2FromOffset (copy, index: 4)
            ]]
            local v98
            local v99
            local v100 = ui.CanvasSize()
            local v101 = ui.TopInset()
            local compact = ui.Compact
            local length = #v16

            if compact then
                v98 = 300
            else
                v98 = 360
            end

            local v104 = math.min(v100.X - 24, ((length * v98 + ((length - 1) * 18)) + 36) + 44)
            local flooredValue = math.floor(((v104 - 44) - 36 - ((length - 1) * 18)) / length)
            local v106 = v100.Y - v101

            if compact then
                v99 = 12
            else
                v99 = 40
            end

            local flooredValue2 = math.floor((math.clamp(v106 - v99, 420, 640)))
            v13.Holder.Size = udim2FromOffset(v104, flooredValue2)
            v13.Subtitle.Visible = not compact
            local v108 = ((flooredValue2 - 80) - 32) - 8 - 16

            for _, v110 in v16 do
                local textSize
                v110.holder.Size = udim2FromOffset(flooredValue, v108)
                local v112 = compact and 0.38 or 0.44
                local flooredValue3 = math.floor(v108 * v112)
                v110.art.Size = UDim2.new(1, -20, 0, flooredValue3)
                local v114 = flooredValue3 + 10 + 10
                v110.name.Position = udim2FromOffset(18, v114)
                local name = v110.name

                if compact then
                    textSize = 28
                else
                    textSize = 38
                end

                name.TextSize = textSize
                local name2 = v110.name
                local newUDim2 = UDim2.new
                local v118 = compact and 30 or 40
                name2.Size = newUDim2(1, -36, 0, v118)
                local v119 = compact and 30 or 40
                v114 += v119
                v110.weapon.Position = udim2FromOffset(19, v114)
                local v120 = compact and 24 or 30
                local v121 = v114 + v120
                v110.goal.Position = udim2FromOffset(18, v121)
                v110.goal.TextSize = compact and 16 or 19
                local goal = v110.goal
                local newUDim22 = UDim2.new
                local v124 = compact and 38 or 44
                goal.Size = newUDim22(1, -36, 0, v124)
                local v125 = compact and 42 or 52
                v121 += v125
                v110.bar.Position = udim2FromOffset(18, v121 + 6)
                v110.count.Position = UDim2.new(1, -18, 0, v121)
                v110.note.Position = udim2FromOffset(18, v121 + 28)
                v110.note.TextSize = compact and 12 or 14
                local instance = v110.btn.Instance
                local newUDim23 = UDim2.new
                local v128 = compact and 50 or 60
                instance.Size = newUDim23(1, -28, 0, v128)
            end
        end

        ui.LayoutChanged:Connect(
            function()
                --[[
                  line: 207
                  upvalues:
                    v13 (copy, index: 1)
                    layout (copy, index: 2)
                ]]
                if v13.Root.Visible then
                    layout()
                end
            end
        )

        skins.Changed:Connect(
            function()
                --[[
                  line: 213
                  upvalues:
                    v13 (copy, index: 1)
                    paint (copy, index: 2)
                ]]
                if v13.Root.Visible then
                    paint(false)
                end
            end
        )

        a2.MenuManager.Register(
            "Challenges",
            {
                open = (function()
                    --[[
                      name: open
                      line: 220
                      upvalues:
                        layout (copy, index: 1)
                        v13 (copy, index: 2)
                        paint (copy, index: 3)
                        v16 (copy, index: 4)
                        ui (copy, index: 5)
                    ]]
                    layout()
                    v13:Open()
                    paint(true)

                    for v129, v130 in v16 do
                        v130.body.Position = UDim2.new(0.5, 0, 0.5, 24)
                        ui.Tween(v130.body, TweenInfo.new(0.36, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, (v129 - 1) * 0.06), {Position = UDim2.fromScale(0.5, 0.5)})
                    end
                end),
                close = (function(a131)
                    --[[
                      name: close
                      line: 229
                      upvalues:
                        v13 (copy, index: 1)
                    ]]
                    v13:Close(a131)
                end),
                select = (function()
                    --[[
                      name: select
                      line: 233
                      upvalues:
                        v16 (copy, index: 1)
                    ]]
                    for _, v133 in v16 do
                        if v133.btn.Instance.Visible then
                            return v133.btn.Instance
                        end
                    end

                    return nil
                end)
            }
        )

        if runService:IsStudio() and a2.Debug then
            a2.Debug.challenges = function()
                --[[
                  line: 244
                  upvalues:
                    a2 (copy, index: 1)
                ]]
                a2.MenuManager.Open("Challenges")
                return true
            end
        end
    end)
}