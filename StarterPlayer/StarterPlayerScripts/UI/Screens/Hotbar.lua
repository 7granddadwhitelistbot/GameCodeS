local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local hotbar = {}
local Keybinds = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Keybinds"))
local v6 = {Item1 = 1, Item2 = 2, Item3 = 3, Item4 = 4, Item5 = 5, Item6 = 6}
local v7 = {primary = 1, secondary = 2, melee = 3, utility = 4}

function hotbar.Init(a8)
    --[[
      name: Init
      line: 27
      upvalues:
        players (copy, index: 1)
        hotbar (copy, index: 2)
        v7 (copy, index: 3)
        runService (copy, index: 4)
        userInputService (copy, index: 5)
        Keybinds (copy, index: 6)
        v6 (copy, index: 7)
    ]]
    local reserveOf
    local v10

    local v11 = function()
        --[[
          line: 496
        ]]
        return {}
    end

    local function ParseLayout(text: string)
        --[[
          name: ParseLayout
          line: 154
        ]]
        if type(text) ~= "string" then
            return nil
        end

        local v14, v15, v16 = string.match(text, "^(%d+),(%d+),(%d+)$")
        if not v14 then
            return nil
        end

        local number = tonumber(v14)
        local number2 = tonumber(v15)
        local number3 = tonumber(v16)
        local free = 0 < number or 0 < number2
        if not free then
            if number3 == 1000 then
                return nil
            end
        end

        return {x = math.clamp(number / 1000, 0, 1), y = math.clamp(number2 / 1000, 0, 1), k = math.clamp(number3 / 1000, 0.6, 1.5), free = free}
    end

    local ui = a8.UI
    local theme = a8.Theme
    local state = a8.State
    local weaponIcon = a8.WeaponIcon
    local weaponInfo = a8.WeaponInfo
    local colors = theme.Colors
    local _ = theme.Fonts
    local localPlayer = players.LocalPlayer
    local ui2 = ui.new("Frame", {Name = "Hotbar", Visible = false, AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(566, 98), Parent = a8.Canvas.HUD})
    local v30 = ui.DisplayText({Name = "Equipped", Text = "", TextSize = 24, TextTransparency = 1, StrokeThickness = 2, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, -4), Size = UDim2.fromOffset(420, 28), TextColor3 = colors.Text, Parent = ui2})
    local uiStroke = v30:FindFirstChildOfClass("UIStroke")
    uiStroke.Transparency = 1
    local v32 = {}
    local v33 = 0
    local v34 = nil
    local v35 = 0
    local v36 = 4
    local v37 = a8.HotbarChanged or Instance.new("BindableEvent")
    a8.HotbarChanged = v37
    local v38 = ui.PadActionCap("PrevItem", {Height = 24, ZIndex = 3, Position = UDim2.fromOffset(4, 4)})
    local v39 = ui.PadActionCap("NextItem", {Height = 24, ZIndex = 3, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 4)})
    v38.Name = "PadPrev"
    v39.Name = "PadNext"
    local v40 = nil
    local ui3 = nil

    local function active()
        --[[
          name: active
          line: 95
          upvalues:
            ui (copy, index: 1)
            v40 (ref,  index: 2)
        ]]
        if ui.Touch then
            return v40
        end

        return nil
    end

    local function layout()
        --[[
          name: layout
          line: 98
          upvalues:
            ui (copy, index: 1)
            v40 (ref,  index: 2)
            v36 (ref,  index: 3)
            ui2 (copy, index: 4)
            a8 (copy, index: 5)
            ui3 (ref,  index: 6)
            theme (copy, index: 7)
            v32 (copy, index: 8)
            v33 (ref,  index: 9)
            v38 (copy, index: 10)
            v39 (copy, index: 11)
        ]]
        local v44 = ui.Compact and 76 or 86
        local v45 = ui.Compact and 6 or 10
        local v46 = if ui.Touch then v40 else nil
        local v47 = v36 * v44 + (v36 - 1) * v45
        local v48 = v44 + 12
        ui2.Size = UDim2.fromOffset(v47, v48)

        if v46 and v46.free then
            local v49 = a8.Canvas.HUD.AbsoluteSize / math.max(ui.Scale, 0.01)
            local v50 = v47 * v46.k / 2
            local v51 = v48 * v46.k / 2
            local clampedValue = math.clamp(v46.x * v49.X, math.min(v50, v49.X / 2), (math.max(v49.X - v50, v49.X / 2)))
            local clampedValue2 = math.clamp(v46.y * v49.Y, math.min(v51, v49.Y / 2), (math.max(v49.Y - v51, v49.Y / 2)))
            ui2.AnchorPoint = Vector2.new(0.5, 0.5)
            ui2.Position = UDim2.fromOffset(math.floor(clampedValue + 0.5), (math.floor(clampedValue2 + 0.5)))
        else
            ui2.AnchorPoint = Vector2.new(0.5, 1)
            local newUDim2 = UDim2.new
            local v55 = ui.Compact and -8 or -18
            ui2.Position = newUDim2(0.5, 0, 1, v55)
        end

        if v46 and not ui3 then
            ui3 = ui.new("UIScale", {Name = "LayoutScale", Parent = ui2})
        end

        if ui3 then
            ui3.Scale = not v46 and 1 or v46.k

            if ui2:GetAttribute("_slideTarget") ~= nil then
                ui.SlideIn(ui2, Vector2.zero, theme.Tween.PopSmall, ui2.Position)
            end
        end

        for v56, v57 in v32 do
            local holder = v57.holder
            local v59 = v56 <= v36
            holder.Visible = v59
            v57.holder.Size = UDim2.fromOffset(v44, v44)
            local holder2 = v57.holder
            v59 = UDim2.fromOffset
            local v61 = (v56 - 1) * (v44 + v45)
            local v62 = v56 ~= v33 and 12 or 0
            holder2.Position = v59(v61, v62)
        end

        local v63 = v32[1]
        local v64 = v32[math.clamp(v36, 1, 6)]

        if v63 and v64 then
            v38.Parent, v39.Parent = v63.face, v64.face
        end
    end

    function a8.HotbarTop()
        --[[
          name: HotbarTop
          line: 135
          upvalues:
            ui (copy, index: 1)
            v40 (ref,  index: 2)
        ]]
        local v65 = ui.Compact and 76 or 86
        local v66 = if ui.Touch then v40 else nil
        if v66 then
            if v66.free then
                return 0
            end
        end

        local v67 = v65 + 12
        local v68 = not v66 and 1 or v66.k
        local v69 = v67 * v68
        local v70 = ui.Compact and 8 or 18

        return v69 + v70
    end

    function a8.HotbarSize(a71, a72)
        --[[
          name: HotbarSize
          line: 147
          upvalues:
            ui (copy, index: 1)
            v36 (ref,  index: 2)
        ]]
        local v73 = ui.Compact and 76 or 86
        local v74 = ui.Compact and 6 or 10
        local v75 = math.max(v36, (a72 or 1))

        return Vector2.new((v75 * v73) + ((v75 - 1) * v74), v73 + 12) * a71
    end

    hotbar.ParseLayout = ParseLayout

    function hotbar.SetLayout(layout2)
        --[[
          name: SetLayout
          line: 169
          upvalues:
            v40 (ref,  index: 1)
            hotbar (copy, index: 2)
            layout (copy, index: 3)
            a8 (copy, index: 4)
        ]]
        v40 = hotbar.ParseLayout(layout2)
        layout()
        a8.HotbarChanged:Fire()
    end

    function a8.HotbarWidth()
        --[[
          name: HotbarWidth
          line: 174
          upvalues:
            ui (copy, index: 1)
            v36 (ref,  index: 2)
        ]]
        local v77 = ui.Compact and 76 or 86
        local v78 = ui.Compact and 6 or 10

        return (math.max((v36 * v77) + ((v36 - 1) * v78), (v77 * 4) + (v78 * 3)))
    end

    local equip = nil

    for index = 1, 6 do
        local ui4 = ui.new("TextButton", {Selectable = false, Name = "Slot" .. index, Size = UDim2.fromOffset(86, 86), Position = UDim2.fromOffset((index - 1) * 96, 12), Parent = ui2})
        local ui5 = ui.new("Frame", {Name = "Face", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.2, ui.Corner(12), (ui.Gradient(colors.PanelHi, colors.PanelLo, 90)), Parent = ui4})
        local stroke = ui.Stroke(colors.Stroke, 2, 0.7)
        stroke.Parent = ui5
        local icon = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -14, 1, -14), Parent = ui5})
        local key = ui.ActionCap("Item" .. index, {Height = 22, ZIndex = 3, Position = UDim2.fromOffset(5, 5), Parent = ui5})
        local ammo = ui.DisplayText({Name = "Ammo", Text = "", TextSize = 22, ZIndex = 4, StrokeThickness = 2, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -6, 1, -3), Size = UDim2.fromOffset(60, 24), TextXAlignment = Enum.TextXAlignment.Right, Parent = ui5})
        local pips = ui.new("Frame", {Name = "Pips", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -5), Size = UDim2.new(1, -12, 0, 8), Visible = false, ZIndex = 4, (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui5})
        local ui6 = ui.new("Frame", {Name = "Reload", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.4, Visible = false, ZIndex = 5, ClipsDescendants = true, (ui.Corner(12)), Parent = ui5})
        local reloadFill = ui.new("Frame", {Name = "Fill", BackgroundTransparency = 0.55, ZIndex = 5, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 0), BackgroundColor3 = colors.Accent, Parent = ui6})
        local displayText = ui.DisplayText
        local v91 = {Text = "RELOAD", TextSize = 16, ZIndex = 6, StrokeThickness = 1.5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 0, 0, 20), TextColor3 = colors.Accent, Parent = ui6}
        displayText(v91).Name = "Label"
        local ui7 = ui.new("Frame", {Name = "Cooldown", ClipsDescendants = true, Visible = false, ZIndex = 5, Size = UDim2.fromScale(1, 1), Parent = ui5})
        local coolFill = ui.new("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = 5, (ui.Corner(12)), Parent = ui7})
        local ui8 = ui.new("Frame", {Name = "Regen", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -2), Size = UDim2.new(1, -20, 0, 3), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, Visible = false, ZIndex = 4, (ui.Corner(2)), Parent = ui5})
        local v95 = {tool = nil, weaponId = nil, skinId = nil, holder = ui4, face = ui5, stroke = stroke, icon = icon, key = key, ammo = ammo, pips = pips, reload = ui6, reloadFill = reloadFill, cool = ui7, coolFill = coolFill, regen = ui8, regenFill = ui.new("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Bone, ZIndex = 4, (ui.Corner(2)), Parent = ui8}), timers = {}}
        v32[index] = v95
        ui4.Activated:Connect(
            function()
                --[[
                  line: 328
                  upvalues:
                    equip (ref,  index: 1)
                    index (copy, index: 2)
                ]]
                equip(index)
            end
        )

        ui4.MouseEnter:Connect(
            function()
                --[[
                  line: 331
                  upvalues:
                    v95 (copy, index: 1)
                    v33 (ref,  index: 2)
                    index (copy, index: 3)
                    ui (copy, index: 4)
                    stroke (copy, index: 5)
                    theme (copy, index: 6)
                ]]
                if v95.tool and v33 ~= index then
                    ui.Tween(stroke, theme.Tween.Fast, {Transparency = 0.35})
                end
            end
        )

        ui4.MouseLeave:Connect(
            function()
                --[[
                  line: 336
                  upvalues:
                    v33 (ref,  index: 1)
                    index (copy, index: 2)
                    ui (copy, index: 3)
                    stroke (copy, index: 4)
                    theme (copy, index: 5)
                ]]
                if v33 ~= index then
                    ui.Tween(stroke, theme.Tween.Fast, {Transparency = 0.7})
                end
            end
        )
    end

    layout()
    ui.LayoutChanged:Connect(layout)

    local function relayoutCustom()
        --[[
          name: relayoutCustom
          line: 344
          upvalues:
            v40 (ref,  index: 1)
            layout (copy, index: 2)
            a8 (copy, index: 3)
        ]]
        if v40 then
            layout()
            a8.HotbarChanged:Fire()
        end
    end

    ui.TouchChanged:Connect(relayoutCustom)
    ui.ScaleChanged:Connect(relayoutCustom)
    a8.Canvas.HUD:GetPropertyChangedSignal("AbsoluteSize"):Connect(relayoutCustom)

    local function slotOfTool(a98)
        --[[
          name: slotOfTool
          line: 355
          upvalues:
            v7 (copy, index: 1)
        ]]
        local slotIndex = a98:GetAttribute("SlotIndex")

        if type(slotIndex) == "number" and 1 <= slotIndex and slotIndex <= 6 then
            return slotIndex
        end

        local slot = a98:GetAttribute("Slot")

        if type(slot) ~= "string" then
            return nil
        end

        return v7[slot]
    end

    local v101 = nil

    local function srcBackpack()
        --[[
          name: srcBackpack
          line: 368
          upvalues:
            v101 (ref,  index: 1)
            localPlayer (copy, index: 2)
        ]]
        if v101 then
            return v101.backpack
        end

        return (localPlayer:FindFirstChildOfClass("Backpack"))
    end

    local function srcCharacter()
        --[[
          name: srcCharacter
          line: 371
          upvalues:
            v101 (ref,  index: 1)
            localPlayer (copy, index: 2)
        ]]
        if v101 then
            return v101.character
        end

        return localPlayer.Character
    end

    local function toolsBySlot()
        --[[
          name: toolsBySlot
          line: 375
          upvalues:
            v7 (copy, index: 1)
            v101 (ref,  index: 2)
            localPlayer (copy, index: 3)
        ]]
        local v105 = {}

        local function scan(a107)
            --[[
              name: scan
              line: 377
              upvalues:
                v7 (copy, index: 1)
                v105 (copy, index: 2)
            ]]
            if not a107 then
                return
            end

            for _, child in a107:GetChildren() do
                if child:IsA("Tool") then
                    local v110 = child:GetAttribute("SlotIndex")

                    if type(v110) ~= "number" or not (1 <= v110) or not (v110 <= 6) then
                        local slot = child:GetAttribute("Slot")

                        if type(slot) == "string" then
                            v110 = v7[slot]
                        else
                            v110 = nil
                        end
                    end

                    if not v110 then
                        continue
                    end

                    v105[v110] = child
                end
            end
        end

        local backpack = if v101 then v101.backpack else localPlayer:FindFirstChildOfClass("Backpack")
        scan(backpack)
        local character = if v101 then v101.character else localPlayer.Character
        scan(character)

        return v105
    end

    local v114 = nil

    local function heldSlot()
        --[[
          name: heldSlot
          line: 396
          upvalues:
            v101 (ref,  index: 1)
            localPlayer (copy, index: 2)
            v114 (ref,  index: 3)
            v7 (copy, index: 4)
        ]]
        local v116
        local character = if v101 then v101.character else localPlayer.Character

        if not v101 then
            local v118 = v114()
            if v118 then
                local v119 = false

                if type(v118.Wanted) ~= "function" then
                    v118 = v119
                else
                    v118 = v118.Wanted()
                end
            end

            local slotIndex
            local v121
            local v122, v123 = false, false

            if v118 and v118.Parent ~= nil then
                slotIndex = v118:GetAttribute("SlotIndex")

                if type(slotIndex) ~= "number" then
                    v122 = true
                elseif not (1 <= slotIndex) then
                    v122 = true
                elseif not (slotIndex <= 6) then
                    v122 = true
                else
                    v121 = slotIndex
                    v123 = true
                end
            end

            if v122 then
                local slot = v118:GetAttribute("Slot")

                if type(slot) ~= "string" then
                    v121 = nil
                else
                    v121 = v7[slot]
                end

                v123 = true
            end

            if v123 then
                return v121 or 0
            end
        end

        local tool = character and character:FindFirstChildOfClass("Tool")
        if not tool then
            return 0
        end

        local slotIndex = tool:GetAttribute("SlotIndex")

        if type(slotIndex) == "number" and 1 <= slotIndex and slotIndex <= 6 then
            v116 = slotIndex
        else
            local slot = tool:GetAttribute("Slot")

            if type(slot) ~= "string" then
                v116 = nil
            else
                v116 = v7[slot]
            end
        end

        return v116 or 0
    end

    local function setPips(pips, a130, a131)
        --[[
          name: setPips
          line: 410
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
        ]]
        local v132 = {}

        for _, child in pips.pips:GetChildren() do
            if child:IsA("Frame") then
                table.insert(v132, child)
            end
        end

        for layoutOrder = #v132 + 1, a131 do
            table.insert(v132, ui.new("Frame", {Size = UDim2.fromOffset(12, 6), BackgroundColor3 = colors.Accent, LayoutOrder = layoutOrder, ZIndex = 4, ui.Corner(3), (ui.Stroke(colors.Void, 1, 0.4)), Parent = pips.pips}))
        end

        for v136, v137 in v132 do
            local v138
            v137.Visible = v136 <= a131

            if v136 <= a130 then
                v138 = colors.Accent
            else
                v138 = Color3.fromRGB(60, 64, 78)
            end

            v137.BackgroundColor3 = v138
        end
    end

    local renderSteppedConnection = nil

    local function stepTimers()
        --[[
          name: stepTimers
          line: 437
          upvalues:
            state (copy, index: 1)
            v32 (copy, index: 2)
            renderSteppedConnection (ref,  index: 3)
        ]]
        local v141 = state.Now()
        local v142 = false

        for _, v144 in v32 do
            for timerKey, timer in v144.timers do
                local v147 = timer.endsAt - v141
                local v148 = not (0 < timer.total) and 1 or 1 - math.clamp(v147 / timer.total, 0, 1)

                if timerKey == "reload" then
                    v144.reloadFill.Size = UDim2.fromScale(1, v148)
                elseif timerKey == "cooldown" then
                    v144.coolFill.Size = UDim2.fromScale(1, 1 - v148)
                elseif timerKey == "regen" then
                    v144.regenFill.Size = UDim2.fromScale(v148, 1)
                end

                if not (v147 <= 0) then
                    v142 = true
                else
                    v144.timers[timerKey] = nil

                    if timerKey == "cooldown" then
                        v144.cool.Visible = false
                    elseif timerKey == "regen" then
                        v144.regen.Visible = false
                    end
                end
            end
        end

        if not v142 and renderSteppedConnection then
            renderSteppedConnection:Disconnect()
            renderSteppedConnection = nil
        end
    end

    local v149 = function(pips, timerKey, endsAt)
        --[[
          line: 468
          upvalues:
            state (copy, index: 1)
            renderSteppedConnection (ref,  index: 2)
            runService (copy, index: 3)
            stepTimers (copy, index: 4)
        ]]
        local v153 = state.Now()
        local visible = type(endsAt) == "number" and v153 < endsAt
        local timer = pips.timers[timerKey]

        if visible then
            if not timer or 0.01 < math.abs(timer.endsAt - endsAt) then
                pips.timers[timerKey] = {endsAt = endsAt, total = math.max(0.1, endsAt - v153)}
            end
        else
            pips.timers[timerKey] = nil
        end

        if timerKey == "cooldown" then
            pips.cool.Visible = visible
        elseif timerKey == "regen" then
            pips.regen.Visible = visible
        elseif timerKey == "reload" and not visible then
            local reloadFill = pips.reloadFill
            local udim2FromScale = UDim2.fromScale
            local v158 = pips.reload.Visible and 1 or 0
            reloadFill.Size = udim2FromScale(1, v158)
        end

        if visible and not renderSteppedConnection then
            renderSteppedConnection = runService.RenderStepped:Connect(stepTimers)
        end
    end

    local success, Weapons = pcall(
        function()
            --[[
              line: 500
            ]]
            return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Weapons")))
        end
    )

    if success then
        if type(Weapons) ~= "table" then
            v10 = v11
        elseif type(Weapons.AltAmmo) ~= "function" then
            v10 = v11
        else
            v10 = Weapons.AltAmmo
        end
    else
        v10 = v11
    end

    reserveOf = function(a161)
        --[[
          name: reserveOf
          line: 507
          upvalues:
            v101 (ref,  index: 1)
            localPlayer (copy, index: 2)
            v10 (ref,  index: 3)
        ]]
        local v162

        if not a161 then
            return nil
        end

        local v163 = if v101 then v101.model else localPlayer.Character

        local function pool(a165)
            --[[
              name: pool
              line: 512
              upvalues:
                v163 (copy, index: 1)
                localPlayer (copy, index: 2)
            ]]
            local v166 = v163 and v163:GetAttribute("Ammo_" .. a165)

            if type(v166) ~= "number" then
                v166 = localPlayer:GetAttribute("Ammo_" .. a165)
            end

            if type(v166) ~= "number" then
                return nil
            end

            return v166
        end

        local v167 = v163 and v163:GetAttribute("Ammo_" .. a161)

        if type(v167) ~= "number" then
            v167 = localPlayer:GetAttribute("Ammo_" .. a161)
        end

        if type(v167) ~= "number" then
            v162 = nil
        else
            v162 = v167
        end

        for _, v169 in v10(a161) do
            local v170
            local v171 = v163 and v163:GetAttribute("Ammo_" .. v169)

            if type(v171) ~= "number" then
                v171 = localPlayer:GetAttribute("Ammo_" .. v169)
            end

            if type(v171) == "number" then
                v170 = v171
            else
                v170 = nil
            end

            if v170 then
                v162 = (v162 or 0) + v170
            end
        end

        return v162
    end

    hotbar.ReserveOf = reserveOf

    local function refreshState(key: number)
        --[[
          name: refreshState
          line: 530
          upvalues:
            v32 (copy, index: 1)
            v149 (ref,  index: 2)
            weaponInfo (copy, index: 3)
            reserveOf (copy, index: 4)
            v101 (ref,  index: 5)
            localPlayer (copy, index: 6)
            setPips (copy, index: 7)
            colors (copy, index: 8)
            ui (copy, index: 9)
        ]]
        local pips = v32[key]
        local tool = pips.tool
        if not tool then
            pips.ammo.Text = ""
            pips.pips.Visible = false
            pips.reload.Visible = false

            for timerKey in pips.timers do
                v149(pips, timerKey, nil)
            end

            return
        end

        local v177
        local v178
        local ammo = tool:GetAttribute("Ammo")
        local maxAmmo = tool:GetAttribute("MaxAmmo")
        local charges = tool:GetAttribute("Charges")
        local maxCharges = tool:GetAttribute("MaxCharges")

        if type(ammo) ~= "number" then
            if type(charges) ~= "number" then
                v177 = nil
            else
                v177 = charges
            end
        else
            v177 = ammo
        end

        if type(ammo) ~= "number" then
            if type(maxCharges) ~= "number" then
                v178 = nil
            else
                v178 = maxCharges
            end
        elseif type(maxAmmo) ~= "number" then
            v178 = nil
        else
            v178 = maxAmmo
        end

        if const v183 = reserveOf((weaponInfo.AmmoOf(pips.weaponId))) then
            v177, v178 = v183, nil
        end

        local v184 = if v101 then v101.model else localPlayer.Character

        if v184 and v184:GetAttribute("AmmoFree") == true then
            local v185 = weaponInfo.Get(pips.weaponId)

            if not v185 or type(v185.tuning) ~= "table" or type(v185.tuning.returns) ~= "table" then
                v177 = nil
            end
        end

        if v177 then
            if not v178 or not (v178 <= 6) or not (1 < v178) then
                pips.pips.Visible = false
                pips.ammo.Text = tostring(v177)
            else
                pips.pips.Visible = true
                pips.ammo.Text = ""
                setPips(pips, v177, v178)
            end

            pips.ammo.TextColor3 = if v177 <= 0 then colors.Danger else colors.Text

            if pips.lastAmmo and v177 < pips.lastAmmo then
                ui.Bump(pips.ammo, 0.2)
            end

            pips.lastAmmo = v177
        else
            pips.ammo.Text = ""
            pips.pips.Visible = false
            pips.lastAmmo = nil
        end

        local reloading = tool:GetAttribute("Reloading") == true

        if reloading ~= pips.reload.Visible then
            pips.reload.Visible = reloading

            if not reloading and v177 and 0 < v177 then
                ui.Pop(pips.ammo, 1.4)
            end
        end

        local v187 = v149
        local v188 = if reloading then tool:GetAttribute("ReloadEndsAt") else nil
        v187(pips, "reload", v188)
        v149(pips, "cooldown", tool:GetAttribute("Cooldown"))
        local v189 = type(charges) == "number" and type(maxCharges) == "number" and maxCharges <= charges
        local v190 = v149
        local v191 = if v189 then nil else tool:GetAttribute("NextCharge")
        v190(pips, "regen", v191)
    end

    local function paintSelection(a193: boolean)
        --[[
          name: paintSelection
          line: 597
          upvalues:
            v32 (copy, index: 1)
            v33 (ref,  index: 2)
            ui (copy, index: 3)
            theme (copy, index: 4)
            colors (copy, index: 5)
            weaponIcon (copy, index: 6)
        ]]
        for v194, v195 in v32 do
            local v196 = v194 == v33
            local v197 = v195.tool ~= nil
            local v198 = UDim2.fromOffset
            local offset = v195.holder.Position.X.Offset
            local v200 = v196 and 0 or 12
            v198 = v198(offset, v200)

            if a193 then
                ui.Tween(v195.holder, theme.Tween.PopSmall, {Position = v198})
            else
                v195.holder.Position = v198
            end

            v195.stroke.Color = if v196 then colors.Accent else colors.Stroke
            v195.stroke.Thickness = v196 and 3 or 2
            v195.stroke.Transparency = v196 and 0 or 0.7
            v195.face.BackgroundTransparency = v196 and 0.05 or v197 and 0.2 or 0.5
            weaponIcon.SetDim(v195.icon, not v197)
        end
    end

    local function rebuild()
        --[[
          name: rebuild
          line: 615
          upvalues:
            toolsBySlot (copy, index: 1)
            v32 (copy, index: 2)
            refreshState (copy, index: 3)
            v33 (ref,  index: 4)
            hotbar (copy, index: 5)
            weaponIcon (copy, index: 6)
            heldSlot (copy, index: 7)
            v34 (ref,  index: 8)
            v35 (ref,  index: 9)
            paintSelection (copy, index: 10)
            a8 (copy, index: 11)
            ui (copy, index: 12)
            v40 (ref,  index: 13)
            state (copy, index: 14)
            v30 (copy, index: 15)
            weaponInfo (copy, index: 16)
            uiStroke (copy, index: 17)
            theme (copy, index: 18)
            v36 (ref,  index: 19)
            layout (copy, index: 20)
        ]]
        local v202 = toolsBySlot()
        local hasTools = false

        for key, v205 in v32 do
            local tool = v202[key]

            if tool ~= v205.tool then
                if v205.conn then
                    v205.conn:Disconnect()
                    v205.conn = nil
                end

                v205.reload.Visible = false
                v205.lastAmmo = nil
                v205.tool = tool

                if tool then
                    v205.conn = tool.AttributeChanged:Connect(
                        function()
                            --[[
                              line: 629
                              upvalues:
                                refreshState (copy, index: 1)
                                key (copy, index: 2)
                                v33 (ref,  index: 3)
                                hotbar (copy, index: 4)
                            ]]
                            refreshState(key)

                            if key == v33 and hotbar.RefreshCrosshairAmmo then
                                hotbar.RefreshCrosshairAmmo()
                            end
                        end
                    )
                end
            end

            local v207 = tool and tool:GetAttribute("WeaponId")

            if type(v207) ~= "string" then
                v207 = if tool then tool.Name else nil
            end

            local skinId = tool and tool:GetAttribute("SkinId")

            if type(skinId) ~= "string" then
                skinId = nil
            end

            if v207 ~= v205.weaponId or skinId ~= v205.skinId then
                v205.weaponId = v207
                v205.skinId = skinId
                weaponIcon.Set(v205.icon, v207, {skin = skinId})
            end

            refreshState(key)

            if tool then
                hasTools = true
            end
        end

        local v209 = heldSlot()
        local v210 = if v209 ~= 0 then v32[v209].weaponId else nil

        if v209 == v33 and v210 == v34 then
            paintSelection(false)
        else
            if v33 ~= 0 and v209 ~= v33 then
                v35 = v33
            end

            v33 = v209
            v34 = v210
            paintSelection(true)
            a8.HeldWeaponChanged:Fire(v210)

            if v209 ~= 0 and v32[v209].tool then
                local v211 = v32[v209]
                ui.Pop(v211.icon, 0.8)
                local v212 = if ui.Touch then v40 else nil
                local v213 = (not state.InMatch() or v212 and v212.free) and -4
                    or state.IsFfa() and -110
                    or -70
                local newUDim2 = UDim2.new
                local v215 = not v212 and 1 or v212.k
                v30.Position = newUDim2(0.5, 0, 0, v213 / v215)
                v30.Text = string.upper(weaponInfo.Name(v211.weaponId))
                v30.TextTransparency = 0
                uiStroke.Transparency = 0.1

                task.delay(
                    1.1,
                    function()
                        --[[
                          line: 672
                          upvalues:
                            v33 (ref,  index: 1)
                            v209 (copy, index: 2)
                            ui (copy, index: 3)
                            v30 (copy, index: 4)
                            theme (copy, index: 5)
                            uiStroke (copy, index: 6)
                        ]]
                        if v33 == v209 then
                            ui.Tween(v30, theme.Tween.Slow, {TextTransparency = 1})
                            ui.Tween(uiStroke, theme.Tween.Slow, {Transparency = 1})
                        end
                    end
                )
            end
        end

        hotbar.HasTools = hasTools
        local v216 = 0

        for v217, v218 in v32 do
            if v218.tool then
                v216 = v217
            end
        end

        local v219 = math.max(v216, 1)

        if v219 ~= v36 then
            v36 = v219
            layout()
            a8.HotbarChanged:Fire()
        end

        hotbar.RefreshVisible()
    end

    local isBusy = false

    local function queueRebuild()
        --[[
          name: queueRebuild
          line: 699
          upvalues:
            isBusy (ref,  index: 1)
            rebuild (copy, index: 2)
        ]]
        if isBusy then
            return
        end

        isBusy = true

        task.defer(
            function()
                --[[
                  line: 704
                  upvalues:
                    isBusy (ref,  index: 1)
                    rebuild (copy, index: 2)
                ]]
                isBusy = false
                rebuild()
            end
        )
    end

    local v222 = {}

    local function watch(a224)
        --[[
          name: watch
          line: 711
          upvalues:
            v222 (copy, index: 1)
            queueRebuild (copy, index: 2)
        ]]
        if not a224 then
            return
        end

        table.insert(v222, a224.ChildAdded:Connect(queueRebuild))
        table.insert(v222, a224.ChildRemoved:Connect(queueRebuild))
    end

    local function rewatch()
        --[[
          name: rewatch
          line: 718
          upvalues:
            v222 (copy, index: 1)
            v101 (ref,  index: 2)
            localPlayer (copy, index: 3)
            queueRebuild (copy, index: 4)
            isBusy (ref,  index: 5)
            rebuild (copy, index: 6)
        ]]
        local backpack
        local character

        for _, v229 in v222 do
            v229:Disconnect()
        end

        table.clear(v222)

        if v101 then
            backpack = v101.backpack
        else
            backpack = localPlayer:FindFirstChildOfClass("Backpack")
        end

        if backpack then
            table.insert(v222, backpack.ChildAdded:Connect(queueRebuild))
            table.insert(v222, backpack.ChildRemoved:Connect(queueRebuild))
        end

        if v101 then
            character = v101.character
        else
            character = localPlayer.Character
        end

        if character then
            table.insert(v222, character.ChildAdded:Connect(queueRebuild))
            table.insert(v222, character.ChildRemoved:Connect(queueRebuild))
        end

        if isBusy then
            return
        end

        isBusy = true

        task.defer(
            function()
                --[[
                  line: 704
                  upvalues:
                    isBusy (ref,  index: 1)
                    rebuild (copy, index: 2)
                ]]
                isBusy = false
                rebuild()
            end
        )
    end

    localPlayer.ChildAdded:Connect(
        function(child: Instance)
            --[[
              line: 727
              upvalues:
                rewatch (copy, index: 1)
            ]]
            if child:IsA("Backpack") then
                rewatch()
            end
        end
    )

    local parent = ui.new("Frame", {Name = "CrosshairAmmo", Visible = false, AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0.5, 34, 0.5, 26), Size = UDim2.fromOffset(240, 26), Parent = a8.Canvas.HUD})
    local v232 = ui.DisplayText({Name = "Count", Text = "12", TextSize = 22, StrokeThickness = 1.5, Size = UDim2.fromOffset(60, 26), TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})
    local v233 = ui.DisplayText({Name = "Out", Text = "OUT OF ARROWS", TextSize = 18, StrokeThickness = 1.5, Visible = false, Size = UDim2.fromOffset(240, 26), TextColor3 = colors.Danger, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})
    local v234 = -1

    local function refreshCrosshairAmmo()
        --[[
          name: refreshCrosshairAmmo
          line: 764
          upvalues:
            v33 (ref,  index: 1)
            v32 (copy, index: 2)
            weaponInfo (copy, index: 3)
            reserveOf (copy, index: 4)
            a8 (copy, index: 5)
            ui2 (copy, index: 6)
            parent (copy, index: 7)
            v234 (ref,  index: 8)
            v233 (copy, index: 9)
            v232 (copy, index: 10)
            colors (copy, index: 11)
            ui (copy, index: 12)
        ]]
        local v236 = if v33 ~= 0 then v32[v33] else nil
        local v237 = v236 and weaponInfo.AmmoOf(v236.weaponId)
        local v238 = reserveOf(v237)
        local v239 = a8.PlayerGui:FindFirstChild("CombatHUD") ~= nil
        local visible = ui2.Visible and v238 ~= nil and not v239
        parent.Visible = visible

        if not visible or not v236 then
            v234 = -1
            return
        end

        local v241
        local v242
        local v243 = v236.tool
        v243 = v243 and v243:GetAttribute("Ammo")

        if type(v243) ~= "number" then
            v241 = 0
        else
            v241 = v243
        end

        local v244 = v238 + v241
        local v245 = weaponInfo.AmmoDef(v237)
        local stringUpper = string.upper
        local name = v245 and v245.name or "AMMO"
        v233.Text = "OUT OF " .. stringUpper(name)
        v233.Visible = v244 <= 0
        v232.Visible = 0 < v244
        v232.Text = tostring(v244)

        if not (v244 <= 3) then
            v242 = colors.Text
        else
            v242 = colors.Warning
        end

        v232.TextColor3 = v242

        if v244 ~= v234 then
            if v244 < v234 and 0 < v244 then
                ui.Bump(v232, 0.15)
            elseif v244 <= 0 and 0 < v234 then
                ui.Pop(v233, 1.3)
            end

            v234 = v244
        end
    end

    hotbar.RefreshCrosshairAmmo = refreshCrosshairAmmo
    a8.HeldWeaponChanged:Connect(refreshCrosshairAmmo)
    local v248 = {}

    local function hookAmmoAttrs(a250)
        --[[
          name: hookAmmoAttrs
          line: 797
          upvalues:
            v248 (copy, index: 1)
            v32 (copy, index: 2)
            refreshState (copy, index: 3)
            refreshCrosshairAmmo (copy, index: 4)
            localPlayer (copy, index: 5)
        ]]
        for _, v252 in v248 do
            v252:Disconnect()
        end

        table.clear(v248)

        local function onAttr(text)
            --[[
              name: onAttr
              line: 802
              upvalues:
                v32 (copy, index: 1)
                refreshState (copy, index: 2)
                refreshCrosshairAmmo (copy, index: 3)
            ]]
            if string.sub(text, 1, 5) == "Ammo_" or text == "AmmoFree" then
                for key in v32 do
                    refreshState(key)
                end

                refreshCrosshairAmmo()
            end
        end

        if a250 then
            table.insert(v248, a250.AttributeChanged:Connect(onAttr))
        end

        table.insert(v248, localPlayer.AttributeChanged:Connect(onAttr))
    end

    hookAmmoAttrs(localPlayer.Character)

    localPlayer.CharacterAdded:Connect(
        function(character: Model)
            --[[
              line: 817
              upvalues:
                rewatch (copy, index: 1)
                hookAmmoAttrs (copy, index: 2)
                hotbar (copy, index: 3)
            ]]
            task.defer(rewatch)
            hookAmmoAttrs(character)
            local humanoid = character:WaitForChild("Humanoid", 10)

            if humanoid and humanoid:IsA("Humanoid") then
                humanoid.Died:Connect(
                    function()
                        --[[
                          line: 822
                          upvalues:
                            hotbar (copy, index: 1)
                        ]]
                        hotbar.RefreshVisible()
                    end
                )
            end
        end
    )

    rewatch()

    local function humanoid()
        --[[
          name: humanoid
          line: 830
          upvalues:
            localPlayer (copy, index: 1)
        ]]
        local character = localPlayer.Character
        return character and character:FindFirstChildOfClass("Humanoid")
    end

    local result = nil

    v114 = function()
        --[[
          line: 838
          upvalues:
            result (ref,  index: 1)
            localPlayer (copy, index: 2)
        ]]
        if result == nil then
            local instance = localPlayer:FindFirstChildOfClass("PlayerScripts")
            instance = instance and instance:FindFirstChild("Combat")
            local controller = instance and instance:FindFirstChild("Controller")

            if controller and controller:IsA("ModuleScript") then
                local success, result2 = pcall(require, controller)

                if not success or type(result2) ~= "table" or type(result2.Equip) ~= "function" then
                    result = false
                else
                    result = result2
                end
            end
        end

        return result or nil
    end

    equip = function(key)
        --[[
          line: 851
          upvalues:
            v32 (copy, index: 1)
            ui (copy, index: 2)
            localPlayer (copy, index: 3)
            v101 (ref,  index: 4)
            v114 (ref,  index: 5)
            isBusy (ref,  index: 6)
            rebuild (copy, index: 7)
        ]]
        local v266 = v32[key]

        if v266 and v266.tool then
            local character = localPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")

            if not humanoid or humanoid.Health <= 0 or v101 then
                return
            end

            local v269 = v114()
            local v270 = v266.tool.Parent == localPlayer.Character

            if v269 and type(v269.Wanted) == "function" then
                v270 = v270 and v269.Wanted() == v266.tool
            end

            if v270 then
                ui.Bump(v266.icon, 0.1)
                return
            end

            if v269 then
                v269.Equip(v266.tool)
            else
                humanoid:EquipTool(v266.tool)
            end

            if isBusy then
                return
            end

            isBusy = true

            task.defer(
                function()
                    --[[
                      line: 704
                      upvalues:
                        isBusy (ref,  index: 1)
                        rebuild (copy, index: 2)
                    ]]
                    isBusy = false
                    rebuild()
                end
            )

            return
        end

        if v266 then
            ui.Shake(v266.holder, 4)
        end
    end

    hotbar.Equip = equip

    a8.Debug.equip = function(a271)
        --[[
          line: 880
          upvalues:
            equip (ref,  index: 1)
            heldSlot (copy, index: 2)
        ]]
        equip(a271)
        return (heldSlot())
    end

    local function cycle(a273)
        --[[
          name: cycle
          line: 885
          upvalues:
            v33 (ref,  index: 1)
            v32 (copy, index: 2)
            equip (ref,  index: 3)
        ]]
        local v274

        if v33 ~= 0 then
            v274 = v33
        else
            v274 = not (0 < a273) and 7 or 0
        end

        local v275

        for index = 1, 6 do
            v275 = (v274 - 1 + (a273 * index)) % 6 + 1

            if v32[v275].tool then
                equip(v275)
                return
            end
        end
    end

    local function inputBlocked(a278)
        --[[
          name: inputBlocked
          line: 896
          upvalues:
            userInputService (copy, index: 1)
            a8 (copy, index: 2)
            ui2 (copy, index: 3)
        ]]
        if a278 or userInputService:GetFocusedTextBox() then
            return true
        end

        if not a8.MenuManager.RecentlyOpen(0.2) and not a8.HudHidden then
            return not ui2.Visible
        end

        return true
    end

    local function equipLast()
        --[[
          name: equipLast
          line: 906
          upvalues:
            v35 (ref,  index: 1)
            v33 (ref,  index: 2)
            v32 (copy, index: 3)
            equip (ref,  index: 4)
        ]]
        if v35 ~= 0 and v35 ~= v33 and v32[v35].tool then
            equip(v35)
        end
    end

    function hotbar.QuickSwap(a280)
        --[[
          name: QuickSwap
          line: 912
          upvalues:
            userInputService (copy, index: 1)
            a8 (copy, index: 2)
            ui2 (copy, index: 3)
            v35 (ref,  index: 4)
            v33 (ref,  index: 5)
            v32 (copy, index: 6)
            equip (ref,  index: 7)
            cycle (copy, index: 8)
        ]]
        if userInputService:GetFocusedTextBox()
            or a8.MenuManager.RecentlyOpen(0.2)
            or a8.HudHidden
            or not ui2.Visible
        then
            return
        end

        if a280 == 1 and v35 ~= 0 and v35 ~= v33 and v32[v35].tool then
            equip(v35)
            return
        end

        cycle(1)
    end

    task.spawn(
        function()
            --[[
              line: 922
              upvalues:
                localPlayer (copy, index: 1)
                hotbar (copy, index: 2)
            ]]
            local instance = localPlayer:WaitForChild("PlayerScripts", 30)
            instance = instance and instance:WaitForChild("Combat", 30)
            local touch = instance and instance:WaitForChild("Touch", 30)

            if touch and touch:IsA("ModuleScript") then
                local success, result = pcall(require, touch)

                if success and type(result) == "table" and type(result.SetSwap) == "function" then
                    result.SetSwap(hotbar.QuickSwap)
                end
            end
        end
    )

    Keybinds.OnInput(
        "Began",
        function(a285, a286)
            --[[
              line: 933
              upvalues:
                Keybinds (copy, index: 1)
                userInputService (copy, index: 2)
                a8 (copy, index: 3)
                ui2 (copy, index: 4)
                v35 (ref,  index: 5)
                v33 (ref,  index: 6)
                v32 (copy, index: 7)
                equip (ref,  index: 8)
                cycle (copy, index: 9)
                v6 (copy, index: 10)
            ]]
            local isPad = Keybinds.IsPad(a285, "PrevItem")
            local isPad2 = Keybinds.IsPad(a285, "NextItem")
            local isPad3 = Keybinds.IsPad(a285, "LastItem")

            if not isPad and not isPad2 and not isPad3 then
                local v290 = Keybinds.ActionOf(a285)

                if not v290
                    or a286
                    or userInputService:GetFocusedTextBox()
                    or a8.MenuManager.RecentlyOpen(0.2)
                    or a8.HudHidden
                    or not ui2.Visible
                then
                    return
                elseif const v291 = v6[v290] then
                    equip(v291)
                    return
                end

                if v290 == "LastItem" and v35 ~= 0 and v35 ~= v33 and v32[v35].tool then
                    equip(v35)
                end

                return
            end

            local v292 = not not (userInputService:GetFocusedTextBox()
                or a8.MenuManager.RecentlyOpen(0.2)
                or a8.HudHidden
                or not ui2.Visible)

            if v292 or a8.MenuManager.PadBlocked() then
                return
            end

            if isPad3 then
                if v35 ~= 0 and v35 ~= v33 and v32[v35].tool then
                    equip(v35)
                end
            else
                local v293 = isPad and -1 or 1
                cycle(v293)
            end
        end
    )

    userInputService.InputChanged:Connect(
        function(input: InputObject, gameProcessedEvent: boolean)
            --[[
              line: 960
              upvalues:
                userInputService (copy, index: 1)
                a8 (copy, index: 2)
                ui2 (copy, index: 3)
                cycle (copy, index: 4)
            ]]
            if input.UserInputType == Enum.UserInputType.MouseWheel
                and not gameProcessedEvent
                and not userInputService:GetFocusedTextBox()
                and not a8.MenuManager.RecentlyOpen(0.2)
                and not a8.HudHidden
                and ui2.Visible
            then
                local v296 = not (0 < input.Position.Z) and 1 or -1
                cycle(v296)
            end
        end
    )

    function hotbar.RefreshVisible()
        --[[
          name: RefreshVisible
          line: 967
          upvalues:
            hotbar (copy, index: 1)
            a8 (copy, index: 2)
            state (copy, index: 3)
            v101 (ref,  index: 4)
            ui2 (copy, index: 5)
            ui (copy, index: 6)
            theme (copy, index: 7)
        ]]
        local v297 = hotbar.HasTools == true
            and not a8.HudHidden
            and state.IsAlive()
            and state.Get("CombatMode") ~= false
            and not state.Watching()

        if v101 then
            v297 = hotbar.HasTools == true
        end

        if hotbar.RefreshCrosshairAmmo then
            task.defer(hotbar.RefreshCrosshairAmmo)
        end

        if v297 ~= ui2.Visible then
            ui2.Visible = v297

            if v297 then
                ui.SlideIn(ui2, Vector2.new(0, 30), theme.Tween.PopSmall)
            end
        end
    end

    a8.HudHiddenChanged:Connect(hotbar.RefreshVisible)

    state.AttrChanged:Connect(
        function(a298)
            --[[
              line: 985
              upvalues:
                hotbar (copy, index: 1)
            ]]
            if a298 == "Alive" or a298 == "State" or a298 == "CombatMode" or a298 == "Spectating" then
                hotbar.RefreshVisible()
            end
        end
    )

    function hotbar.SetReplaySource(replaySource)
        --[[
          name: SetReplaySource
          line: 991
          upvalues:
            v101 (ref,  index: 1)
            rewatch (copy, index: 2)
            hookAmmoAttrs (copy, index: 3)
            localPlayer (copy, index: 4)
            hotbar (copy, index: 5)
        ]]
        v101 = replaySource
        rewatch()
        local v300 = if replaySource then replaySource.model else localPlayer.Character
        hookAmmoAttrs(v300)
        hotbar.RefreshVisible()
    end

    a8.Hotbar = hotbar
    a8.HotbarRoot = ui2
end

return hotbar