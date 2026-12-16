local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local textService = game:GetService("TextService")
local textChatService = game:GetService("TextChatService")
local starterGui = game:GetService("StarterGui")
local v6 = nil

local function hideChat()
    --[[
      name: hideChat
      line: 41
      upvalues:
        v6 (ref,  index: 1)
        textChatService (copy, index: 2)
        starterGui (copy, index: 3)
    ]]
    if v6 then
        return
    end

    local v8 = {}

    pcall(
        function()
            --[[
              line: 46
              upvalues:
                textChatService (copy, index: 1)
                v8 (copy, index: 2)
                starterGui (copy, index: 3)
            ]]
            if textChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
                v8.core = starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
                starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
            else
                local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                if chatWindowConfiguration then
                    v8.window = chatWindowConfiguration.Enabled
                    chatWindowConfiguration.Enabled = false
                end

                if chatInputBarConfiguration then
                    v8.bar = chatInputBarConfiguration.Enabled
                    chatInputBarConfiguration.Enabled = false
                end
            end
        end
    )

    v6 = v8
end

local function restoreChat()
    --[[
      name: restoreChat
      line: 65
      upvalues:
        v6 (ref,  index: 1)
        textChatService (copy, index: 2)
        starterGui (copy, index: 3)
    ]]
    local v12 = v6
    if not v12 then
        return
    end

    v6 = nil

    pcall(
        function()
            --[[
              line: 71
              upvalues:
                textChatService (copy, index: 1)
                v12 (copy, index: 2)
                starterGui (copy, index: 3)
            ]]
            local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
            local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

            if chatWindowConfiguration and v12.window ~= nil then
                chatWindowConfiguration.Enabled = v12.window
            end

            if chatInputBarConfiguration and v12.bar ~= nil then
                chatInputBarConfiguration.Enabled = v12.bar
            end

            if v12.core ~= nil then
                starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, v12.core)
            end
        end
    )
end

local v15 = {}
local color3FromRGB = Color3.fromRGB
local v17 = {bow = color3FromRGB(56, 189, 248), gun = color3FromRGB(251, 146, 60), melee = color3FromRGB(248, 113, 113), throwable = color3FromRGB(167, 139, 250), utility = color3FromRGB(250, 204, 21), healing = color3FromRGB(74, 222, 128), armor = color3FromRGB(148, 197, 255)}

function v15.Init(a18)
    --[[
      name: Init
      line: 106
      upvalues:
        v17 (copy, index: 1)
        textService (copy, index: 2)
        v15 (copy, index: 3)
        runService (copy, index: 4)
        userInputService (copy, index: 5)
        v6 (ref,  index: 6)
        textChatService (copy, index: 7)
        starterGui (copy, index: 8)
        restoreChat (copy, index: 9)
    ]]
    local ui = a18.UI
    local theme = a18.Theme
    local state = a18.State
    local weaponInfo = a18.WeaponInfo
    local weaponIcon = a18.WeaponIcon
    local colors = theme.Colors
    local fonts = theme.Fonts
    local economy = a18.Economy

    do
        local function catOf(a28)
            --[[
              name: catOf
              line: 111
              upvalues:
                weaponInfo (copy, index: 1)
                v17 (copy, index: 2)
                colors (copy, index: 3)
            ]]
            local v29 = weaponInfo.Get(a28)
            return v29 and v17[v29.category] or colors.Accent
        end
    end

    do
        local function tintGradient(parent, startValue, a33)
            --[[
              name: tintGradient
              line: 115
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
            ]]
            local v34 = ui.Gradient(startValue:Lerp(colors.Panel, 1 - a33), colors.PanelHi:Lerp(colors.Panel, 0.6), 115)
            v34.Parent = parent
            return v34
        end
    end

    local function iconOpts(id, a37)
        --[[
          name: iconOpts
          line: 120
          upvalues:
            weaponInfo (copy, index: 1)
            v17 (copy, index: 2)
            colors (copy, index: 3)
        ]]
        local v38 = {outline = false, glow = false, outlineScale = 1.035, outlineTransparency = 0.5}
        local v39 = weaponInfo.Get(id)
        local v40 = v39 and v17[v39.category] or colors.Accent
        v38.outlineColor = v40:Lerp(Color3.new(1, 1, 1), 0.55)

        if a37 then
            for v41, v42 in a37 do
                v38[v41] = v42
            end
        end

        return v38
    end

    local v43 = ui.Window(
        {
            Name = "Loadout",
            Title = "LOADOUT",
            Subtitle = "Pick any gear up to 12 points.",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = UDim2.fromOffset(1280, 720),
            Parent = a18.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 138
                  upvalues:
                    a18 (copy, index: 1)
                ]]
                a18.MenuManager.Close("Loadout")
            end)
        }
    )
    local content = v43.Content
    local v45 = {armor = false, items = {}, ammo = {}}
    local v46 = nil
    local v47 = nil
    local v48 = "all"
    local v49 = false
    local count = 0
    local slot = 1
    local v52 = 1
    local v53 = nil
    local v54 = {}
    local v55 = nil
    local v56 = nil
    local ui2 = nil

    local function budget()
        --[[
          name: budget
          line: 162
          upvalues:
            weaponInfo (copy, index: 1)
        ]]
        return weaponInfo.Budget()
    end

    do
        local function cost()
            --[[
              name: cost
              line: 165
              upvalues:
                weaponInfo (copy, index: 1)
                v45 (ref,  index: 2)
            ]]
            return weaponInfo.Cost(v45)
        end
    end

    do
        local function has(target)
            --[[
              name: has
              line: 168
              upvalues:
                v45 (ref, index: 1)
            ]]
            return table.find(v45.items, target) ~= nil or v45.armor == target
        end
    end

    local function copyDraft(a63)
        --[[
          name: copyDraft
          line: 171
          upvalues:
            weaponInfo (copy, index: 1)
        ]]
        local v64 = weaponInfo.Normalize(a63)
        return {items = table.clone(v64.items), armor = v64.armor, ammo = table.clone(v64.ammo)}
    end

    local function missingAmmo(a66)
        --[[
          name: missingAmmo
          line: 180
          upvalues:
            weaponInfo (copy, index: 1)
        ]]
        local v67 = weaponInfo.AmmoNeeded(a66)
        local v68 = {}

        for _, v70 in weaponInfo.AmmoTypes() do
            if not v70.optional then
                if not v67[v70.id] then
                    continue
                end

                if not ((a66.ammo[v70.id] or 0) < 1) then
                    continue
                end

                local v71 = false

                for _, v73 in weaponInfo.AmmoTypes() do
                    local v74 = v71 or v73.as == v70.id and 1 <= (a66.ammo[v73.id] or 0)
                    v71 = v74
                end

                if v71 then
                    continue
                end

                table.insert(v68, v70.id)
            end
        end

        return v68
    end

    local function ammoExtra(a76)
        --[[
          name: ammoExtra
          line: 197
          upvalues:
            weaponInfo (copy, index: 1)
            v45 (ref,  index: 2)
            missingAmmo (copy, index: 3)
        ]]
        local points
        local v78 = if weaponInfo.IsArmor(a76) then nil else weaponInfo.AmmoOf(a76)
        local v79 = v78 and weaponInfo.AmmoDef(v78)
        if not v79 then
            return 0, nil
        end

        local v80 = {items = table.clone(v45.items), armor = v45.armor, ammo = v45.ammo}
        table.insert(v80.items, a76)

        if table.find(missingAmmo(v80), v79.id) then
            points = v79.points
        else
            points = 0
        end

        return points, v79
    end

    local function ammoUser(a82)
        --[[
          name: ammoUser
          line: 208
          upvalues:
            weaponInfo (copy, index: 1)
            v45 (ref,  index: 2)
        ]]
        local v83 = weaponInfo.AmmoDef(a82)

        for _, item in v45.items do
            if const v86 = weaponInfo.AmmoOf(item) then
                if v86 ~= a82 and (not v83 or v83.as ~= v86) then
                    continue
                end

                return item
            end
        end

        return nil
    end

    local function ammoFloor(a88)
        --[[
          name: ammoFloor
          line: 219
          upvalues:
            v45 (ref,  index: 1)
            missingAmmo (copy, index: 2)
        ]]
        if (v45.ammo[a88] or 0) ~= 1 then
            return false
        end

        local v89 = {items = v45.items, armor = v45.armor, ammo = table.clone(v45.ammo)}
        v89.ammo[a88] = nil
        local length = #missingAmmo(v89)

        return #missingAmmo(v45) < length
    end

    local function canAdd(target)
        --[[
          name: canAdd
          line: 228
          upvalues:
            v45 (ref,  index: 1)
            economy (copy, index: 2)
            weaponInfo (copy, index: 3)
            ammoExtra (copy, index: 4)
        ]]
        if table.find(v45.items, target) ~= nil or v45.armor == target then
            return false, "in", 0
        end

        if economy.IsLocked(target) then
            return false, "locked", 0
        end

        local v93 = weaponInfo.Points(target)
        local v94 = weaponInfo.Cost(v45)

        if not weaponInfo.IsArmor(target) or not v45.armor then
            if not weaponInfo.IsArmor(target) then
                local itemCount = #v45.items

                if weaponInfo.MaxItems() <= itemCount then
                    return false, "full", 0
                end
            end
        else
            v94 -= weaponInfo.Points(v45.armor)
        end

        local v96 = ammoExtra(target)
        local v97 = (v94 + v93) + v96 - weaponInfo.Budget()

        if not (0 < v97) then
            return true, nil, 0
        end

        local v98 = not (v94 + v93 <= weaponInfo.Budget()) and "points" or "ammo"

        return false, v98, v97
    end

    local parent = ui.new("Frame", {Name = "Slots", Position = UDim2.fromOffset(300, 12), Size = UDim2.new(0, 700, 0, 56), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v43.Header})
    local v100 = {}
    local v101 = nil

    do
        local v102 = nil

        for layoutOrder = 1, 5 do
            do
                local ui3 = ui.new("TextButton", {Name = "Slot" .. layoutOrder, Size = UDim2.fromOffset(140, 56), BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.35, LayoutOrder = layoutOrder, (ui.Corner(12)), Parent = parent})
                local stroke = ui.Stroke(colors.Stroke, 1, 0.9)
                stroke.Parent = ui3
                local ui4 = ui.new("Frame", {Name = "Tile", Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(9)), Parent = ui3})
                local accent = colors.Accent
                local tileGrad = ui.Gradient(accent:Lerp(colors.Panel, 0.7), colors.PanelHi:Lerp(colors.Panel, 0.6), 115)
                tileGrad.Parent = ui4
                local icon = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.95, 0.95), Parent = ui4})
                local name = ui.new("TextLabel", {Name = "SlotName", AutoLocalize = false, Text = "", TextSize = 15, Position = UDim2.fromOffset(58, 8), Size = UDim2.new(1, -86, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3})
                local sub = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 12, Position = UDim2.fromOffset(58, 30), Size = UDim2.new(1, -62, 0, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui3})
                local ui5 = ui.new("TextButton", {Name = "Rename", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -4, 1, -4), Size = UDim2.fromOffset(26, 26), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.6, Visible = false, ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
                ui.Icon("pencil", 16, colors.Text, {ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui5})
                local box = ui.new(
                    "TextBox",
                    {
                        Name = "NameBox",
                        AutoLocalize = false,
                        Position = UDim2.fromOffset(54, 5),
                        Size = UDim2.new(1, -58, 0, 26),
                        Text = "",
                        PlaceholderText = a18.Loc.T("LOADOUT " .. layoutOrder),
                        PlaceholderColor3 = colors.TextMuted,
                        ClearTextOnFocus = false,
                        FontFace = fonts.Bold,
                        TextSize = 15,
                        TextColor3 = colors.Text,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BackgroundColor3 = colors.Inset,
                        BackgroundTransparency = 0.05,
                        Visible = false,
                        ZIndex = 4,
                        ui.Corner(6),
                        (ui.Padding(0, 6, 0, 6)),
                        Parent = ui3
                    }
                )
                icon.Visible = false
                v100[layoutOrder] = {shownIcon = nil, btn = ui3, stroke = stroke, tile = ui4, tileGrad = tileGrad, icon = icon, name = name, sub = sub, pencil = ui5, box = box, numL = ui.new("TextLabel", {Name = "Num", TextSize = 22, ZIndex = 2, Size = UDim2.fromScale(1, 1), Text = tostring(layoutOrder), FontFace = fonts.Display, TextColor3 = colors.TextDim, Parent = ui4})}

                ui3.MouseEnter:Connect(
                    function()
                        --[[
                          line: 357
                          upvalues:
                            layoutOrder (copy, index: 1)
                            slot (ref,  index: 2)
                            ui (copy, index: 3)
                            ui3 (copy, index: 4)
                            a18 (copy, index: 5)
                        ]]
                        if layoutOrder ~= slot and not ui.Touch then
                            ui3.BackgroundTransparency = 0.15
                            a18.Sounds.Play("Hover")
                        end
                    end
                )

                ui3.MouseLeave:Connect(
                    function()
                        --[[
                          line: 363
                          upvalues:
                            v55 (ref, index: 1)
                        ]]
                        v55()
                    end
                )

                ui3.Activated:Connect(
                    function()
                        --[[
                          line: 366
                          upvalues:
                            v101 (ref,  index: 1)
                            layoutOrder (copy, index: 2)
                            slot (ref,  index: 3)
                            ui (copy, index: 4)
                            ui3 (copy, index: 5)
                            v56 (ref,  index: 6)
                        ]]
                        if v101 == layoutOrder then
                            return
                        end

                        if layoutOrder == slot then
                            ui.Bump(ui3, 0.04)
                            return
                        end

                        v56(layoutOrder)
                    end
                )

                ui5.Activated:Connect(
                    function()
                        --[[
                          line: 376
                          upvalues:
                            v101 (ref,  index: 1)
                            layoutOrder (copy, index: 2)
                            box (copy, index: 3)
                            v54 (copy, index: 4)
                            state (copy, index: 5)
                            name (copy, index: 6)
                            ui5 (copy, index: 7)
                            a18 (copy, index: 8)
                        ]]
                        if v101 then
                            return
                        end

                        v101 = layoutOrder
                        local text = v54[layoutOrder] or state.LoadoutCustomName(layoutOrder)
                        box.Text = text
                        box.Visible = true
                        name.Visible = false
                        ui5.Visible = false
                        box:CaptureFocus()
                        a18.Sounds.Play("Click")
                    end
                )

                box:GetPropertyChangedSignal("Text"):Connect(
                    function()
                        --[[
                          line: 388
                          upvalues:
                            box (copy, index: 1)
                        ]]
                        if utf8.len(box.Text) and 16 < utf8.len(box.Text) then
                            box.Text = string.sub(box.Text, 1, (utf8.offset(box.Text, 17) or 17) - 1)
                        end
                    end
                )

                box.FocusLost:Connect(
                    function()
                        --[[
                          line: 393
                          upvalues:
                            v102 (ref,  index: 1)
                            layoutOrder (copy, index: 2)
                        ]]
                        v102(layoutOrder)
                    end
                )
            end
        end

        v102 = function(loadoutNameKey)
            --[[
              line: 398
              upvalues:
                v101 (ref,  index: 1)
                v100 (copy, index: 2)
                v54 (copy, index: 3)
                state (copy, index: 4)
                v55 (ref,  index: 5)
                a18 (copy, index: 6)
            ]]
            if v101 ~= loadoutNameKey then
                return
            end

            v101 = nil
            local v116 = v100[loadoutNameKey]
            v116.box.Visible = false
            v116.name.Visible = true
            local text = string.gsub(string.gsub(v116.box.Text, "^%s+", ""), "%s+$", "")
            local v118 = v54[loadoutNameKey] or state.LoadoutCustomName(loadoutNameKey)

            if text == v118 then
                v55()
                return
            end

            v54[loadoutNameKey] = text
            v55()

            task.spawn(
                function()
                    --[[
                      line: 414
                      upvalues:
                        a18 (copy, index: 1)
                        loadoutNameKey (copy, index: 2)
                        text (copy, index: 3)
                        v54 (copy, index: 4)
                        state (copy, index: 5)
                        v55 (ref,  index: 6)
                    ]]
                    local v119, _, v121 = a18.ProfileAction("RenameLoadout", loadoutNameKey, text)

                    if v119 then
                        local v122

                        if type(v121) ~= "string" then
                            v122 = text
                        else
                            v122 = v121
                        end

                        v54[loadoutNameKey] = v122
                        local loadoutNames = state.Profile.loadoutNames

                        if type(loadoutNames) == "table" then
                            loadoutNames[loadoutNameKey] = v122
                        end

                        if v122 ~= text then
                            a18.Toast("Name changed by the chat filter", "info")
                        end

                        a18.Sounds.Play("Select")
                    else
                        v54[loadoutNameKey] = nil
                    end

                    v55()
                end
            )
        end
    end

    local function layoutSlots()
        --[[
          name: layoutSlots
          line: 434
          upvalues:
            state (copy, index: 1)
            v43 (copy, index: 2)
            ui (copy, index: 3)
            parent (copy, index: 4)
            v100 (copy, index: 5)
            slot (ref,  index: 6)
        ]]
        local v125 = state.LoadoutSlotCount()
        local offset = v43.Holder.Size.X.Offset
        local v127 = ui.Compact and 250 or 290
        local v128 = ui.Compact and 66 or 56
        local v129 = ui.Compact and 7 or 12

        if const closeButton = v43.CloseButton then
            closeButton.Size = UDim2.fromOffset(v128, v128)
            closeButton.Position = UDim2.new(1, -14, 0, v129)
        end

        local v131 = v128 + 26 + 16
        local v132 = offset - v127 - v131
        local v133 = not (1 < v125) and 0 or 34
        local clampedValue = math.clamp(math.floor((v132 - v133 - (6 * (v125 - 1))) / v125), 92, 260)
        parent.Position = UDim2.fromOffset(v127, v129)
        parent.Size = UDim2.fromOffset(v132, v128)

        for v135, v136 in v100 do
            local v137
            v136.btn.Visible = v135 <= v125
            local btn = v136.btn
            local udim2FromOffset = UDim2.fromOffset

            if v135 == slot then
                v137 = clampedValue + v133
            else
                v137 = clampedValue
            end

            btn.Size = udim2FromOffset(v137, v128)
            local v140 = v128 - 20
            v136.tile.Size = UDim2.fromOffset(v140, v140)
            v136.tile.Position = UDim2.fromOffset(8, 10)
            v136.name.Position = UDim2.fromOffset(v140 + 16, (v128 / 2) - 20)
            v136.sub.Position = UDim2.fromOffset(v140 + 16, (v128 / 2) + 2)
            v136.box.Position = UDim2.fromOffset(v140 + 12, (v128 / 2) - 23)
        end

        v43.Subtitle.Visible = not ui.Compact
    end

    ui.TouchChanged:Connect(
        function()
            --[[
              line: 469
              upvalues:
                layoutSlots (copy, index: 1)
            ]]
            task.defer(layoutSlots)
        end
    )

    v55 = function()
        --[[
          line: 472
          upvalues:
            layoutSlots (copy, index: 1)
            state (copy, index: 2)
            weaponInfo (copy, index: 3)
            v100 (copy, index: 4)
            slot (ref,  index: 5)
            v45 (ref,  index: 6)
            colors (copy, index: 7)
            v101 (ref,  index: 8)
            v54 (copy, index: 9)
            a18 (copy, index: 10)
            theme (copy, index: 11)
            ui2 (ref,  index: 12)
            ui (copy, index: 13)
        ]]
        layoutSlots()
        local v141 = state.LoadoutSlotCount()
        local hasLoadoutSlots = state.HasLoadoutSlots()
        local v143 = math.max(weaponInfo.Budget(), 1)

        for v144, v145 in v100 do
            if not (v141 < v144) then
                local v146 = v144 == slot
                local v147 = if v146 then v45 else state.LoadoutSlot(v144)
                v145.tileGrad.Color = if v146 then ColorSequence.new(colors.AccentDark, colors.AccentDark) else ColorSequence.new(colors.Panel, colors.Panel)
                v145.numL.TextColor3 = if v146 then colors.Text else colors.TextDim
                local text, name
                local v150, v151 = false, false

                if v101 ~= v144 then
                    text = v54[v144]
                    name = v145.name

                    if text then
                        if text == "" then
                            v150 = true
                        else
                            v151 = true
                        end
                    else
                        v150 = true
                    end
                end

                if v150 then
                    if text ~= "" then
                        text = a18.Loc.T(state.LoadoutName(v144))
                    else
                        text = a18.Loc.T("LOADOUT " .. v144)
                    end

                    v151 = true
                end

                if v151 then
                    name.Text = text
                end

                local v152 = weaponInfo.Cost(v147)
                v145.btn.BackgroundColor3 = if v146 then colors.Accent else colors.Raised
                v145.btn.BackgroundTransparency = v146 and 0 or 0.35
                v145.stroke.Color = if v146 then theme.Lighten(colors.Accent, 0.35) else colors.Stroke
                v145.stroke.Transparency = v146 and 0.2 or 0.9
                v145.name.TextColor3 = if v146 then colors.Text else colors.TextDim
                v145.sub.Text = v146 and "✓ EQUIPPED" or string.format("%d / %d PTS", v152, v143)
                v145.sub.TextColor3 = if v146 then colors.Text else colors.TextMuted
                local pencil = v145.pencil
                local v154 = v146 and hasLoadoutSlots and v101 ~= v144
                pencil.Visible = v154
                local v155 = v145.tile.Size.X.Offset + 18
                v145.name.Size = UDim2.new(1, -v155, 0, 20)
                local sub = v145.sub
                v154 = UDim2.new
                local v157 = if v146 and hasLoadoutSlots then -(v155 + 30) else -v155
                sub.Size = v154(1, v157, 0, 16)
            end
        end

        ui2.Text = ui.Gamepad and "YOUR ITEMS  ·  HOTBAR ORDER" or "YOUR ITEMS  ·  HOTBAR KEYS 1–6"
    end

    local parent2 = ui.new("Frame", {Name = "Left", Size = UDim2.new(0, 400, 1, 0), Parent = content})
    ui2 = ui.new("TextLabel", {Name = "Heading", Text = "YOUR ITEMS  ·  HOTBAR KEYS 1–6", TextSize = 14, Size = UDim2.new(1, -120, 0, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent2})
    local ui6 = ui.new("TextLabel", {Name = "Save", Text = "", TextSize = 13, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(120, 18), FontFace = fonts.Bold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent2})
    local parent3 = ui.new("Frame", {Name = "Points", Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 58), Parent = parent2})
    local parent4 = ui.new("Frame", {Name = "Line", Size = UDim2.new(1, -110, 0, 36), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Bottom)), Parent = parent3})
    local ui7 = ui.new("TextLabel", {Name = "Number", Text = "", TextSize = 34, LayoutOrder = 1, Size = UDim2.fromOffset(112, 36), TextXAlignment = Enum.TextXAlignment.Left, FontFace = fonts.Display, Parent = parent4})
    local count2 = 0

    do
        local function measureNum()
            --[[
              name: measureNum
              line: 556
              upvalues:
                count2 (ref,  index: 1)
                ui7 (copy, index: 2)
                fonts (copy, index: 3)
                textService (copy, index: 4)
            ]]
            count2 += 1
            local v165 = count2
            local text = ui7.Text
            local textSize = ui7.TextSize

            task.spawn(
                function()
                    --[[
                      line: 559
                      upvalues:
                        text (copy, index: 1)
                        fonts (copy, index: 2)
                        textSize (copy, index: 3)
                        textService (copy, index: 4)
                        v165 (copy, index: 5)
                        count2 (ref,  index: 6)
                        ui7 (copy, index: 7)
                    ]]
                    local params = Instance.new("GetTextBoundsParams")
                    params.Text = text
                    params.Font = fonts.Display
                    params.Size = textSize
                    params.Width = 1000
                    local success, textBoundsAsync = pcall(
                        function()
                            --[[
                              line: 565
                              upvalues:
                                textService (copy, index: 1)
                                params (copy, index: 2)
                            ]]
                            return textService:GetTextBoundsAsync(params)
                        end
                    )

                    if success and v165 == count2 and 4 < textBoundsAsync.X then
                        ui7.Size = UDim2.fromOffset(math.ceil(textBoundsAsync.X) + 2, ui7.Size.Y.Offset)
                    end
                end
            )
        end

        ui7:GetPropertyChangedSignal("Text"):Connect(measureNum)
    end

    local ui8 = ui.new("TextLabel", {Name = "Word", Text = "POINTS", TextSize = 15, LayoutOrder = 2, Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent4})
    local ui9 = ui.new("TextLabel", {Name = "Left", Text = "", TextSize = 15, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 12), Size = UDim2.fromOffset(110, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent3})
    local ui10 = ui.new("TextLabel", {Name = "Helper", Text = "", TextSize = 14, Position = UDim2.fromOffset(0, 60), Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent3})
    local parent5 = ui.new("Frame", {Name = "Bar", Position = UDim2.fromOffset(0, 44), Size = UDim2.new(1, 0, 0, 10), BackgroundColor3 = colors.Inset, ClipsDescendants = true, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Stroke, 1, 0.92)), Parent = parent3})
    local ui11 = ui.new("Frame", {Name = "Ghost", Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Accent, BackgroundTransparency = 0.6, (ui.Corner(theme.Radius.Pill)), Parent = parent5})
    local parent6 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(theme.Radius.Pill)), Parent = parent5})
    local v177 = ui.Gradient(theme.Lighten(colors.Accent, 0.15), colors.Accent, 0)
    v177.Parent = parent6
    local parent7 = ui.new("Frame", {Name = "Ticks", ZIndex = 3, Size = UDim2.fromScale(1, 1), Parent = parent5})
    local v179 = 0

    local function buildTicks(a181: number)
        --[[
          name: buildTicks
          line: 624
          upvalues:
            v179 (ref,  index: 1)
            parent7 (copy, index: 2)
            ui (copy, index: 3)
            colors (copy, index: 4)
        ]]
        if a181 == v179 then
            return
        end

        v179 = a181
        parent7:ClearAllChildren()

        for index = 1, a181 - 1 do
            ui.new("Frame", {BackgroundTransparency = 0.35, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(index / a181, 0), Size = UDim2.new(0, 2, 1, 0), BackgroundColor3 = colors.Void, Parent = parent7})
        end
    end

    local parent8 = ui.new("Frame", {Name = "Rows", Position = UDim2.fromOffset(0, 88), Size = UDim2.new(1, 0, 1, -88), Parent = parent2})
    local v184 = {}
    local clampedValue = 48
    local v186 = 6
    local v187 = nil

    local function makeRow(a189)
        --[[
          name: makeRow
          line: 666
          upvalues:
            ui (copy, index: 1)
            clampedValue (ref,  index: 2)
            colors (copy, index: 3)
            parent8 (copy, index: 4)
            fonts (copy, index: 5)
            theme (copy, index: 6)
            v187 (ref,  index: 7)
        ]]
        local v190
        local v191 = a189 == "armor"
        local newUi = ui.new
        local v193 = {}

        if v191 then
            v190 = "Armor"
            v190 = colors
        else
            v190 = "Row" .. a189
            v190 = colors
        end

        v193.Name = v190
        v193.Size = UDim2.new(1, 0, 0, clampedValue)
        v193.BackgroundColor3 = v190.Raised
        v193.BackgroundTransparency = 0.5
        v193[1] = (ui.Corner(12))
        v193.Parent = parent8
        local ui2 = newUi("Frame", v193)
        ui.Stroke(v190.Stroke, 1, 0.93).Parent = ui2
        local ui3 = ui.new("Frame", {Name = "Tile", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.fromOffset(clampedValue - 8, clampedValue - 8), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, (ui.Corner(9)), Parent = ui2})
        local accent = v190.Accent
        local tileGrad = ui.Gradient(accent:Lerp(v190.Panel, 0.7), v190.PanelHi:Lerp(v190.Panel, 0.6), 115)
        tileGrad.Parent = ui3

        local tileStroke = ui.Stroke(v190.Stroke, 1, 0.88)
        tileStroke.Parent = ui3
        local icon = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.92, 0.92), Parent = ui3})
        local ui4 = nil
        local plus = nil
        local shield = nil

        if v191 then
            shield = ui.Image(ui.Assets.Icons.Shield, {Name = "Shield", ImageTransparency = 0.3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.45, 0.45), ImageColor3 = v190.TextMuted, Parent = ui3})
        else
            ui4 = ui.new("TextLabel", {Name = "Num", TextSize = 12, ZIndex = 3, Position = UDim2.fromOffset(4, 2), Size = UDim2.fromOffset(14, 14), Text = tostring(a189), FontFace = fonts.Heavy, TextColor3 = v190.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui3})
            ui.TextStroke(v190.Void, 1, 0.4).Parent = ui4
            plus = ui.Icon("plus", 16, v190.TextMuted, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui3})
        end

        local name = ui.new("TextLabel", {Name = "ItemName", Text = "", TextSize = 17, Position = UDim2.fromOffset(clampedValue + 8, 0), Size = UDim2.new(1, -(clampedValue + 130), 1, 0), FontFace = fonts.Bold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
        local ui5 = ui.new("Frame", {Name = "Cost", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -52, 0.5, 0), Size = UDim2.fromOffset(52, 24), BackgroundColor3 = v190.Void, BackgroundTransparency = 0.45, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local costLabel = ui.new("TextLabel", {Text = "", TextSize = 13, Size = UDim2.fromScale(1, 1), FontFace = fonts.Heavy, TextColor3 = v190.TextDim, Parent = ui5})
        local remove = ui.IconButton({Name = "RemoveButton", IconName = "cross", IconScale = 0.4, Transparency = 0.5, Sound = "Close", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(36, 32), Color = v190.Raised, HoverColor = v190.Danger, Parent = ui2})
        local v207 = {id = nil, frame = ui2, tile = ui3, tileGrad = tileGrad, tileStroke = tileStroke, num = ui4, plus = plus, shield = shield, icon = icon, name = name, costPill = ui5, costLabel = costLabel, remove = remove}

        remove.Activated:Connect(
            function()
                --[[
                  line: 771
                  upvalues:
                    v207 (copy, index: 1)
                    v187 (ref,  index: 2)
                ]]
                if v207.id then
                    v187(v207.id)
                end
            end
        )

        return v207
    end

    v184[1] = makeRow(1)
    v184[2] = makeRow(2)
    v184[3] = makeRow(3)
    v184[4] = makeRow(4)
    v184[5] = makeRow(5)
    v184[6] = makeRow(6)
    local row = makeRow("armor")
    local parent9 = ui.new("Frame", {Name = "Ammo", Size = UDim2.new(1, 0, 0, 0), Parent = parent8})
    local ui12 = ui.new("TextLabel", {Name = "Head", Text = "AMMO  ·  1 POINT PER BUNDLE", TextSize = 13, Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent9})
    local v211 = {}
    local v212 = nil

    local function ammoRow(id)
        --[[
          name: ammoRow
          line: 798
          upvalues:
            v211 (copy, index: 1)
            weaponInfo (copy, index: 2)
            v17 (copy, index: 3)
            ui (copy, index: 4)
            clampedValue (ref,  index: 5)
            colors (copy, index: 6)
            parent9 (copy, index: 7)
            weaponIcon (copy, index: 8)
            fonts (copy, index: 9)
            v212 (ref,  index: 10)
        ]]
        local v215

        if const v216 = v211[id] then
            return v216
        end

        local v217 = weaponInfo.AmmoDef(id)
        local color3 = if id == "arrows" then v17.bow else v17.gun
        local ui2 = ui.new("Frame", {Name = id, Size = UDim2.new(1, 0, 0, clampedValue), BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.35, (ui.Corner(12)), Parent = parent9})
        ui.Stroke(colors.Stroke, 1, 0.93).Parent = ui2
        local ui3 = ui.new("Frame", {Name = "Tile", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.fromOffset(clampedValue - 8, clampedValue - 8), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(9)), Parent = ui2})
        ui.Gradient(color3:Lerp(colors.Panel, 0.7), colors.PanelHi:Lerp(colors.Panel, 0.6), 115).Parent = ui3
        local ui4 = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.86, 0.86), Parent = ui3})
        weaponIcon.Set(ui4, "ammo_" .. id, {outline = true, glow = false, outlineScale = 1.04, outlineTransparency = 0.5, outlineColor = color3:Lerp(Color3.new(1, 1, 1), 0.55)})

        if not ui4:FindFirstChild("WeaponIcon") or ui4:FindFirstChildOfClass("ImageLabel") then
            for _, child in ui4:GetChildren() do
                child:Destroy()
            end

            local image = ui.Image
            local v225 = if id == "arrows" then ui.Assets.Icons.CrossedArrows else ui.Assets.Icons.Headshot
            image(v225, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.62, 0.62), ImageColor3 = color3:Lerp(Color3.new(1, 1, 1), 0.35), Parent = ui4})
        end

        local parent = ui.new("Frame", {Name = "NameRow", Position = UDim2.fromOffset(clampedValue + 8, 4), Size = UDim2.new(1, -(clampedValue + 150), 0.55, -4), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Bottom)), Parent = ui2})
        local newUi = ui.new
        local v228 = {TextSize = 17, LayoutOrder = 1, Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X}

        if v217 then
            v215 = v217.name
            v215 = v215 or id
        else
            v215 = id
        end

        v228.Text = v215
        v228.FontFace = fonts.Bold
        v228.Parent = parent
        local name = newUi("TextLabel", v228)
        local amount = ui.new("TextLabel", {Text = "", TextSize = 16, LayoutOrder = 2, Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Heavy, TextColor3 = color3, Parent = parent})
        local sub = ui.new("TextLabel", {Text = "", TextSize = 12, Position = UDim2.new(0, clampedValue + 8, 0.55, 1), Size = UDim2.new(1, -(clampedValue + 150), 0.45, -4), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})

        local function stepBtn(name: string, iconName: string)
            --[[
              name: stepBtn
              line: 877
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
                ui2 (copy, index: 3)
            ]]
            return ui.IconButton({IconScale = 0.42, Transparency = 0.1, Name = name, IconName = iconName, AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(38, 34), Color = colors.Raised, Parent = ui2})
        end

        local plus = stepBtn("Plus", "plus")
        local count = ui.new("TextLabel", {Name = "Count", Text = "0", TextSize = 22, AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(34, 30), FontFace = fonts.Display, Parent = ui2})
        local minus = stepBtn("Minus", "minus")
        local v238 = {frame = ui2, tile = ui3, icon = ui4, name = name, amount = amount, sub = sub, count = count, minus = minus, plus = plus, t = id}
        v211[id] = v238
        minus.Activated:Connect(
            function()
                --[[
                  line: 902
                  upvalues:
                    v212 (ref,  index: 1)
                    id (copy, index: 2)
                ]]
                v212(id, -1)
            end
        )
        plus.Activated:Connect(
            function()
                --[[
                  line: 905
                  upvalues:
                    v212 (ref,  index: 1)
                    id (copy, index: 2)
                ]]
                v212(id, 1)
            end
        )

        return v238
    end

    local parent10 = ui.new("Frame", {Name = "Right", Position = UDim2.fromOffset(418, 0), Size = UDim2.new(1, -418, 1, 0), Parent = content})
    local parent11 = ui.new("Frame", {Name = "Tabs", Size = UDim2.new(1, 0, 0, 40), ZIndex = 2, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent10})
    local v241 = {}
    local parent12 = ui.new("ScrollingFrame", {Name = "Grid", ScrollBarThickness = 5, ScrollBarImageTransparency = 0.4, Position = UDim2.fromOffset(0, 50), Size = UDim2.new(1, 0, 1, -210), AutomaticCanvasSize = Enum.AutomaticSize.None, ScrollBarImageColor3 = colors.TextMuted, Parent = parent10})

    do
        local function rightW()
            --[[
              name: rightW
              line: 939
              upvalues:
                v43 (copy, index: 1)
            ]]
            return ((v43.Holder.Size.X.Offset - 44) - 400) - 18
        end
    end

    do
        local function screenPerDesign()
            --[[
              name: screenPerDesign
              line: 942
              upvalues:
                parent12 (copy, index: 1)
                v43 (copy, index: 2)
            ]]
            return (math.max(parent12.AbsoluteSize.X / math.max(((v43.Holder.Size.X.Offset - 44) - 400) - 18, 1), 0.01))
        end
    end

    do
        local function cardH()
            --[[
              name: cardH
              line: 946
              upvalues:
                ui (copy, index: 1)
            ]]
            if ui.Compact then
                return 128
            end

            return 164
        end
    end

    do
        local function detailH()
            --[[
              name: detailH
              line: 949
              upvalues:
                ui (copy, index: 1)
            ]]
            if ui.Compact then
                return 104
            end

            return 156
        end
    end

    local parent13 = ui.new("Frame", {Name = "LockedHeader", Visible = false, Size = UDim2.new(1, -8, 0, 44), Parent = parent12})
    ui.new("Frame", {Name = "Line", BackgroundTransparency = 0.88, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.new(1, -8, 0, 1), BackgroundColor3 = colors.Text, Parent = parent13})
    ui.new("TextLabel", {Name = "Label", Text = "  LOCKED  ·  find shards in drops  ", TextSize = 13, BackgroundTransparency = 0, ZIndex = 2, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, BackgroundColor3 = colors.Panel, Parent = parent13})

    ui.Button(
        {
            Name = "OpenCollection",
            Text = "COLLECTION",
            TextSize = 14,
            Style = "Dark",
            ZIndex = 2,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -4, 0.5, 0),
            Size = UDim2.fromOffset(150, 34),
            Parent = parent13,
            OnClick = (function()
                --[[
                  name: OnClick
                  line: 991
                  upvalues:
                    v15 (copy, index: 1)
                ]]
                if v15._openCollection then
                    v15._openCollection(nil)
                end
            end)
        }
    )

    local targets = {}
    local v249 = {}
    local v250 = nil

    local function makeCard(a252)
        --[[
          name: makeCard
          line: 1030
          upvalues:
            v17 (copy, index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
            parent12 (copy, index: 4)
            fonts (copy, index: 5)
            theme (copy, index: 6)
            v47 (ref,  index: 7)
            v46 (ref,  index: 8)
            a18 (copy, index: 9)
            v15 (copy, index: 10)
            v250 (ref,  index: 11)
        ]]
        local colors2
        local v254 = v17[a252.category] or colors.Accent
        local newUi = ui.new
        local v256 = {Name = a252.id}
        local udim2FromOffset = UDim2.fromOffset

        if ui.Compact then
            colors2 = 128
            colors2 = colors
        else
            colors2 = 164
            colors2 = colors
        end

        v256.Size = udim2FromOffset(160, colors2)
        v256.Parent = parent12
        local ui2 = newUi("TextButton", v256)
        local ui3 = ui.new("Frame", {Name = "Inner", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.08, ClipsDescendants = true, (ui.Corner(14)), Parent = ui2})
        local scale = ui.GetScaleObj(ui3, "HoverScale")
        local grad = ui.Gradient(v254:Lerp(colors2.Panel, 0.8), colors2.PanelHi:Lerp(colors2.Panel, 0.6), 115)
        grad.Parent = ui3

        local stroke = ui.Stroke(colors2.Stroke, 1, 0.9)
        stroke.Parent = ui3
        local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.72, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 58), Size = UDim2.fromOffset(170, 150), ImageColor3 = v254, Parent = ui3})
        local icon = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 10), Size = UDim2.new(1, -22, 1, -62), Parent = ui3})
        local nameL = ui.new("TextLabel", {Name = "ItemName", TextSize = 17, ZIndex = 3, Position = UDim2.new(0, 12, 1, -48), Size = UDim2.new(1, -24, 0, 22), Text = a252.name, FontFace = fonts.Bold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3})
        local status = ui.new("TextLabel", {Name = "Status", Text = "", TextSize = 12, ZIndex = 3, Position = UDim2.new(0, 12, 1, -26), Size = UDim2.new(1, -24, 0, 16), FontFace = fonts.Heavy, TextColor3 = colors2.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3})
        local ui4 = ui.new("Frame", {Name = "Cost", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = colors2.Void, BackgroundTransparency = 0.3, ZIndex = 4, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
        local costText = ui.new("TextLabel", {TextSize = 17, ZIndex = 4, Size = UDim2.fromScale(1, 1), Text = tostring(a252.points), FontFace = fonts.Display, Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "Check", Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(26, 26), BackgroundColor3 = colors2.Accent, Visible = false, ZIndex = 4, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
        ui.Icon("check", 18, colors2.Text, {ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui5})
        local ui6 = ui.new("Frame", {Name = "Lock", Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = colors2.Void, BackgroundTransparency = 0.25, Visible = false, ZIndex = 4, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
        ui.Image(ui.Assets.Icons.Lock, {ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), ImageColor3 = colors2.TextDim, Parent = ui6})
        local ui7 = ui.new("Frame", {Name = "ShardBar", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -8), Size = UDim2.new(1, -24, 0, 4), BackgroundColor3 = colors2.Inset, BackgroundTransparency = 0.1, Visible = false, ZIndex = 5, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
        local cfill = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors2.Accent, ZIndex = 5, (ui.Corner(theme.Radius.Pill)), Parent = ui7})
        local ui8 = ui.new("Frame", {Name = "Level", Position = UDim2.fromOffset(8, 8), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 24), BackgroundColor3 = colors2.Void, BackgroundTransparency = 0.3, Visible = false, ZIndex = 4, ui.Corner(theme.Radius.Pill), ui.Padding(0, 8, 0, 8), (ui.List(Enum.FillDirection.Horizontal, 3, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui3})
        local readyDot = ui.Icon("chevUp", 11, colors2.Text, {Name = "Ready", LayoutOrder = 0, ZIndex = 4, Parent = ui8})
        readyDot.Visible = false
        local lvText = ui.new("TextLabel", {Name = "Text", Text = "LV 1", RichText = true, TextSize = 14, LayoutOrder = 1, ZIndex = 4, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = ui8})
        local flash = ui.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, ZIndex = 6, (ui.Corner(14)), Parent = ui3})
        local v277 = {rendered = false, visible = true, hover = false, y = 0, id = a252.id, holder = ui2, scale = scale, inner = ui3, grad = grad, stroke = stroke, glow = glow, icon = icon, costBadge = ui4, costText = costText, check = ui5, lock = ui6, lv = ui8, lvText = lvText, readyDot = readyDot, cbar = ui7, cfill = cfill, nameL = nameL, status = status, flash = flash}

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 1213
                  upvalues:
                    ui (copy, index: 1)
                    v277 (copy, index: 2)
                    v47 (ref,  index: 3)
                    a252 (copy, index: 4)
                    v46 (ref,  index: 5)
                    a18 (copy, index: 6)
                    scale (copy, index: 7)
                    theme (copy, index: 8)
                    v15 (copy, index: 9)
                ]]
                if ui.Touch then
                    return
                end

                v277.hover = true
                v47 = a252.id
                v46 = a252.id
                a18.Sounds.Play("Hover")
                ui.Tween(scale, theme.Tween.PopSmall, {Scale = 1.035})
                v15._paintCard(v277)
                v15._paintDetail()
                v15._paintPoints()
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 1226
                  upvalues:
                    v277 (copy, index: 1)
                    v47 (ref,  index: 2)
                    a252 (copy, index: 3)
                    ui (copy, index: 4)
                    scale (copy, index: 5)
                    theme (copy, index: 6)
                    v15 (copy, index: 7)
                ]]
                v277.hover = false

                if v47 == a252.id then
                    v47 = nil
                end

                ui.Tween(scale, theme.Tween.Fast, {Scale = 1})
                v15._paintCard(v277)
                v15._paintPoints()
            end
        )

        ui2.MouseButton1Down:Connect(
            function()
                --[[
                  line: 1235
                  upvalues:
                    ui (copy, index: 1)
                    scale (copy, index: 2)
                    theme (copy, index: 3)
                ]]
                ui.Tween(scale, theme.Tween.Instant, {Scale = 0.97})
            end
        )

        ui2.MouseButton1Up:Connect(
            function()
                --[[
                  line: 1238
                  upvalues:
                    ui (copy, index: 1)
                    scale (copy, index: 2)
                    theme (copy, index: 3)
                    v277 (copy, index: 4)
                ]]
                local scale2
                local tween = ui.Tween
                local popSmall = theme.Tween.PopSmall
                local v281 = {}

                if v277.hover then
                    scale2 = 1.035
                else
                    scale2 = 1
                end

                v281.Scale = scale2
                tween(scale, popSmall, v281)
            end
        )

        ui2.SelectionGained:Connect(
            function()
                --[[
                  line: 1242
                  upvalues:
                    v277 (copy, index: 1)
                    v47 (ref,  index: 2)
                    a252 (copy, index: 3)
                    v46 (ref,  index: 4)
                    v15 (copy, index: 5)
                ]]
                v277.hover = true
                v47 = a252.id
                v46 = a252.id
                v15._paintCard(v277)
                v15._paintDetail()
                v15._paintPoints()
            end
        )

        ui2.SelectionLost:Connect(
            function()
                --[[
                  line: 1250
                  upvalues:
                    v277 (copy, index: 1)
                    v47 (ref,  index: 2)
                    a252 (copy, index: 3)
                    v15 (copy, index: 4)
                ]]
                v277.hover = false

                if v47 == a252.id then
                    v47 = nil
                end

                v15._paintCard(v277)
                v15._paintPoints()
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 1258
                  upvalues:
                    v46 (ref,  index: 1)
                    a252 (copy, index: 2)
                    v250 (ref,  index: 3)
                    v277 (copy, index: 4)
                ]]
                v46 = a252.id
                v250(a252.id, v277)
            end
        )

        return v277
    end

    local parent14 = ui.Panel({Name = "Detail", BackgroundTransparency = 0.2, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 156), Radius = UDim.new(0, 14), Parent = parent10})
    local parent15 = ui.new("Frame", {Name = "Preview", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Size = UDim2.fromOffset(140, 140), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (ui.Corner(12)), Parent = parent14})
    local accent = colors.Accent
    local v285 = ui.Gradient(accent:Lerp(colors.Panel, 0.75), colors.PanelHi:Lerp(colors.Panel, 0.6), 115)
    v285.Parent = parent15
    local v286 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.3, 1.3), ImageColor3 = colors.Accent, Parent = parent15})
    local ui13 = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.92, 0.92), Parent = parent15})
    local parent16 = ui.new("Frame", {Name = "Text", Position = UDim2.fromOffset(160, 12), Size = UDim2.new(1, -600, 1, -24), Parent = parent14})
    local ui14 = ui.new("TextLabel", {Name = "ItemName", Text = "", TextSize = 24, Size = UDim2.new(1, 0, 0, 28), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent16})
    a18.Loc.Fit(ui14, 17)
    local ui15 = ui.new("TextLabel", {Name = "Sub", AutoLocalize = false, Text = "", TextSize = 12, Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent16})
    local ui16 = ui.new("TextLabel", {Name = "Desc", Text = "", TextSize = 14, TextWrapped = true, Position = UDim2.fromOffset(0, 54), Size = UDim2.new(1, 0, 1, -54), FontFace = fonts.Medium, TextColor3 = colors.TextDim, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent16})
    local v292 = ui.List(Enum.FillDirection.Vertical, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
    local parent17 = ui.new("Frame", {Name = "Stats", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -168, 0.5, 0), Size = UDim2.fromOffset(262, 98), v292, Parent = parent14})
    local v294 = {}

    for layoutOrder = 1, 4 do
        do
            local ui17 = ui.new("Frame", {Name = "Stat" .. layoutOrder, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = layoutOrder, Parent = parent17})
            v294[layoutOrder] = {
                frame = ui17,
                label = ui.new("TextLabel", {Text = "", TextSize = 12, Size = UDim2.fromOffset(70, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui17}),
                bar = ui.Bar({Stroke = false, Position = UDim2.fromOffset(72, 7), Size = UDim2.fromOffset(92, 7), Color = colors.Accent, Parent = ui17}),
                value = ui.new("TextLabel", {Text = "", TextSize = 12, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(92, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui17})
            }
        end
    end

    local v297 = ui.Button({Name = "Action", Text = "ADD", TextSize = 20, Style = "Primary", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(144, 56), Parent = parent14})
    local v298 = ui.Button({Name = "Skins", Text = "SKINS ›", TextSize = 18, Style = "Dark", Visible = false, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -164, 0.5, 0), Size = UDim2.fromOffset(120, 56), Parent = parent14})

    v298.Activated:Connect(
        function()
            --[[
              line: 1397
              upvalues:
                v46 (ref,  index: 1)
                a18 (copy, index: 2)
            ]]
            if v46 then
                a18.MenuManager.Open("Skins", {weapon = v46})
            end
        end
    )

    local v299 = false
    ui.new("UISizeConstraint", {MinSize = Vector2.new(200, 0), Parent = parent16})

    do
        local function statsW()
            --[[
              name: statsW
              line: 1406
              upvalues:
                ui (copy, index: 1)
            ]]
            if ui.Compact then
                return 170
            end

            return 262
        end
    end

    local function placeSkins(visible: boolean?)
        --[[
          name: placeSkins
          line: 1411
          upvalues:
            v299 (ref,  index: 1)
            ui (copy, index: 2)
            v297 (copy, index: 3)
            v298 (copy, index: 4)
            parent17 (copy, index: 5)
            parent16 (copy, index: 6)
        ]]
        local v303 = false
        v299 = visible
        local compact = ui.Compact
        local instance = v297.Instance
        v298.Instance.Visible = visible
        v298:SetText("SKINS ›")
        local v306 = 0

        if compact then
            if visible then
                instance.AnchorPoint = Vector2.new(1, 1)
                instance.Position = UDim2.new(1, -12, 0.5, -2)
                instance.Size = UDim2.fromOffset(144, 46)
                v298.Instance.AnchorPoint = Vector2.new(1, 0)
                v298.Instance.Position = UDim2.new(1, -12, 0.5, 2)
                v298.Instance.Size = UDim2.fromOffset(144, 42)
                v298.Label.TextSize = 16
            else
                v303 = true
            end
        else
            v303 = true
        end

        if v303 then
            instance.AnchorPoint = Vector2.new(1, 0.5)
            instance.Position = UDim2.new(1, -12, 0.5, 0)
            instance.Size = UDim2.fromOffset(144, 56)
            v298.Instance.AnchorPoint = Vector2.new(1, 0.5)
            v298.Instance.Position = UDim2.new(1, -164, 0.5, 0)
            v298.Instance.Size = UDim2.fromOffset(120, 56)
            v298.Label.TextSize = 18

            if visible then
                v306 = 128
            else
                v306 = 0
            end
        end

        parent17.Position = UDim2.new(1, -168 - v306, 0.5, 0)
        local v307 = compact and 104 or 156
        local newUDim2 = UDim2.new
        local v309 = v307 + 4
        local v310 = ui.Compact and 170 or 262
        local v311 = -((((v309 + v310) + 168) + 12) + v306)
        local v312 = compact and -16 or -24
        parent16.Size = newUDim2(1, v311, 1, v312)
    end

    do
        local function hasSkins(a314)
            --[[
              name: hasSkins
              line: 1440
              upvalues:
                a18 (copy, index: 1)
            ]]
            local skins = a18.Skins

            if not skins or type(skins.Listed) ~= "function" then
                return false
            end

            local success, result = pcall(skins.Listed, a314)

            return success and type(result) == "table" and 0 < #result
        end
    end

    local function layoutWindow()
        --[[
          name: layoutWindow
          line: 1450
          upvalues:
            ui (copy, index: 1)
            v43 (copy, index: 2)
            layoutSlots (copy, index: 3)
            ui2 (ref,  index: 4)
            parent3 (copy, index: 5)
            ui6 (copy, index: 6)
            parent10 (copy, index: 7)
            parent2 (copy, index: 8)
            ui7 (copy, index: 9)
            parent4 (copy, index: 10)
            ui8 (copy, index: 11)
            ui9 (copy, index: 12)
            parent5 (copy, index: 13)
            ui10 (copy, index: 14)
            parent8 (copy, index: 15)
            count2 (ref,  index: 16)
            fonts (copy, index: 17)
            textService (copy, index: 18)
            parent14 (copy, index: 19)
            parent15 (copy, index: 20)
            parent16 (copy, index: 21)
            placeSkins (copy, index: 22)
            v299 (ref,  index: 23)
            ui16 (copy, index: 24)
            v292 (copy, index: 25)
            parent17 (copy, index: 26)
            v294 (copy, index: 27)
            parent12 (copy, index: 28)
        ]]
        local v319
        local v320 = ui.CanvasSize()

        if ui.Compact then
            local flooredValue = math.floor((math.clamp(v320.X - 24, 340, 1280)))
            local flooredValue2 = math.floor((math.clamp((v320.Y - ui.TopInset()) - 12, 300, 720)))
            v43.Holder.Size = UDim2.fromOffset(flooredValue, flooredValue2)
        else
            local v323 = ui.TopInset()
            local flooredValue = math.floor((math.clamp(v320.X - 96, 1280, 1500)))
            local flooredValue3 = math.floor((math.clamp((v320.Y - v323) - 22, 720, 980)))
            v43.Holder.Size = UDim2.fromOffset(flooredValue, flooredValue3)
        end

        layoutSlots()
        local compact = ui.Compact
        ui2.Visible = not compact
        local udim2FromOffset = UDim2.fromOffset

        if compact then
            v319 = 0
        else
            v319 = 22
        end

        parent3.Position = udim2FromOffset(0, v319)

        if compact then
            ui6.Parent = parent10
            ui6.Position = UDim2.new(1, -4, 0, 11)
        else
            ui6.Parent = parent2
            ui6.Position = UDim2.new(1, 0, 0, 0)
        end

        ui7.TextSize = compact and 28 or 34
        local v328 = UDim2.fromOffset
        local v329 = ui7.Size.X.Offset
        local v330 = compact and 30 or 36
        ui7.Size = v328(v329, v330)
        v328 = UDim2.new
        local v331 = compact and 30 or 36
        parent4.Size = v328(1, -110, 0, v331)
        ui8.TextSize = compact and 14 or 15
        local v332 = UDim2.new
        local v333 = compact and 8 or 12
        ui9.Position = v332(1, 0, 0, v333)
        v332 = UDim2.fromOffset
        local v334 = compact and 36 or 44
        parent5.Position = v332(0, v334)
        v332 = UDim2.fromOffset
        local v335 = compact and 50 or 60
        ui10.Position = v332(0, v335)
        ui10.TextSize = compact and 13 or 14
        local v336 = compact and 70 or 108
        parent8.Position = UDim2.fromOffset(0, v336)
        parent8.Size = UDim2.new(1, 0, 1, -v336)
        count2 += 1
        local v337 = count2
        local text = ui7.Text
        local textSize = ui7.TextSize

        task.spawn(
            function()
                --[[
                  line: 559
                  upvalues:
                    text (copy, index: 1)
                    fonts (copy, index: 2)
                    textSize (copy, index: 3)
                    textService (copy, index: 4)
                    v337 (copy, index: 5)
                    count2 (ref,  index: 6)
                    ui7 (copy, index: 7)
                ]]
                local params = Instance.new("GetTextBoundsParams")
                params.Text = text
                params.Font = fonts.Display
                params.Size = textSize
                params.Width = 1000
                local success, textBoundsAsync = pcall(
                    function()
                        --[[
                          line: 565
                          upvalues:
                            textService (copy, index: 1)
                            params (copy, index: 2)
                        ]]
                        return textService:GetTextBoundsAsync(params)
                    end
                )

                if success and v337 == count2 and 4 < textBoundsAsync.X then
                    ui7.Size = UDim2.fromOffset(math.ceil(textBoundsAsync.X) + 2, ui7.Size.Y.Offset)
                end
            end
        )

        local v343 = ui.Compact and 104 or 156
        parent14.Size = UDim2.new(1, 0, 0, v343)
        parent15.Size = UDim2.fromOffset(v343 - 16, v343 - 16)
        v329 = UDim2.fromOffset
        local v344 = v343 + 4
        local v345 = compact and 8 or 12
        parent16.Position = v329(v344, v345)
        placeSkins(v299)
        ui16.TextSize = compact and 13 or 14
        local v346 = compact and 18 or 20
        local v347 = compact and 3 or 6
        v292.Padding = UDim.new(0, v347)
        local udim2FromOffset2 = UDim2.fromOffset
        local v349 = ui.Compact and 170 or 262
        parent17.Size = udim2FromOffset2(v349, #v294 * v346 + ((#v294 - 1) * v347))

        for _, v351 in v294 do
            v351.frame.Size = UDim2.new(1, 0, 0, v346)
            v351.label.Size = UDim2.fromOffset(70, v346)
            v351.value.Size = UDim2.fromOffset(92, v346)
            v351.value.Visible = not compact
            v351.bar.Frame.Position = UDim2.fromOffset(72, (math.floor((v346 - 7) / 2)))
        end

        parent12.Size = UDim2.new(1, 0, 1, -((v343 + 50) + 12))
    end

    local function layoutRows()
        --[[
          name: layoutRows
          line: 1511
          upvalues:
            parent8 (copy, index: 1)
            weaponInfo (copy, index: 2)
            v45 (ref,  index: 3)
            ui (copy, index: 4)
            v186 (ref,  index: 5)
            clampedValue (ref,  index: 6)
            v184 (copy, index: 7)
            row (ref,  index: 8)
            parent9 (copy, index: 9)
            ui12 (copy, index: 10)
            v211 (copy, index: 11)
            ammoRow (copy, index: 12)
        ]]
        local v353
        local v354
        local _, v356
        local v357 = parent8.AbsoluteSize.Y / math.max(parent8.AbsoluteSize.X / 400, 0.01)
        local v358 = weaponInfo.AmmoNeeded(v45)
        local count = 0

        for _, v361 in weaponInfo.AmmoTypes() do
            if v358[v361.id] or 0 < (v45.ammo[v361.id] or 0) then
                count += 1
            end
        end

        local v362 = count + 7
        local v363 = 0 < count and not ui.Compact and 22 or 0
        v186 = not (v357 < 400) and 6 or 4
        clampedValue = math.clamp(math.floor((v357 - v363 - ((v362 - 1) * v186)) / v362), 30, 66)

        if ui.Touch then
            v353 = clampedValue + 10
        else
            v353 = 36
        end

        local v364 = if ui.Touch then clampedValue - 2 else math.min(32, clampedValue - 8)
        local v365 = clampedValue - 8

        local function fitRow(a367, a368)
            --[[
              name: fitRow
              line: 1528
              upvalues:
                clampedValue (ref,  index: 1)
                v365 (copy, index: 2)
                v353 (copy, index: 3)
                v364 (copy, index: 4)
                ui (copy, index: 5)
            ]]
            a367.frame.Position = UDim2.fromOffset(0, a368)
            a367.frame.Size = UDim2.new(1, 0, 0, clampedValue)
            a367.tile.Size = UDim2.fromOffset(v365, v365)
            a367.name.Position = UDim2.fromOffset(v365 + 16, 0)
            a367.remove.Size = UDim2.fromOffset(v353, v364)
            local remove = a367.remove
            local newUDim2 = UDim2.new
            local v371 = ui.Touch and -1 or -6
            remove.Position = newUDim2(1, v371, 0.5, 0)
            local costPill = a367.costPill
            newUDim2 = UDim2.new
            local v373 = ui.Touch and 8 or 12
            costPill.Position = newUDim2(1, -(v353 + v373), 0.5, 0)
            a367.name.Size = UDim2.new(1, -((((v365 + 16) + v353) + 12) + 60), 1, 0)
            a367.name.TextSize = not (clampedValue < 40) and 17 or 15

            if a367.num then
                a367.num.Visible = 34 <= v365
            end
        end

        local v374 = 0
        v354 = v374

        for _, v376 in v184 do
            fitRow(v376, v354)
            v354 += clampedValue + v186
        end

        fitRow(row, v354)
        v354 += clampedValue + v186
        parent9.Position = UDim2.fromOffset(0, v354)
        local visible = 0 < count
        parent9.Visible = visible
        ui12.Visible = 0 < count and not ui.Compact
        v356 = v363

        for _, v379 in weaponInfo.AmmoTypes() do
            local visible2 = v358[v379.id] or 0 < (v45.ammo[v379.id] or 0)

            if const v381 = if not visible2 and not v211[v379.id] then nil else ammoRow(v379.id) then
                v381.frame.Visible = visible2

                if not visible2 then
                    continue
                end

                v381.frame.Position = UDim2.fromOffset(0, v356)
                v381.frame.Size = UDim2.new(1, 0, 0, clampedValue)
                v381.tile.Size = UDim2.fromOffset(v365, v365)
                local v382 = not ui.Touch and 38 or math.max(38, clampedValue - 2)
                v381.plus.Size = UDim2.fromOffset(v382, (math.min(34, clampedValue - 6)))
                v381.plus.Position = UDim2.new(1, -5, 0.5, 0)
                v381.count.Position = UDim2.new(1, -(v382 + 7), 0.5, 0)
                v381.minus.Size = v381.plus.Size
                v381.minus.Position = UDim2.new(1, -(v382 + 45), 0.5, 0)
                v356 += clampedValue + v186
            end
        end

        parent9.Size = UDim2.new(1, 0, 0, v356)
    end

    local function layoutGrid(a384: boolean?)
        --[[
          name: layoutGrid
          line: 1576
          upvalues:
            v43 (copy, index: 1)
            ui (copy, index: 2)
            weaponInfo (copy, index: 3)
            v48 (ref,  index: 4)
            targets (copy, index: 5)
            economy (copy, index: 6)
            parent13 (copy, index: 7)
            parent12 (copy, index: 8)
        ]]
        local place
        local filter
        local v387 = (v43.Holder.Size.X.Offset - 44) - 400 - 18
        local v388 = ui.Compact and 128 or 164
        local clampedValue = math.clamp(math.floor(((v387 - 8) + 12) / 170), 2, 5)
        local flooredValue = math.floor((v387 - 8 - ((clampedValue - 1) * 12)) / clampedValue)
        filter = nil

        for _, filter2 in weaponInfo.FILTERS do
            if filter2.id == v48 then
                filter = filter2
            end
        end

        local v393 = {}
        local v394 = {}

        for _, v396 in targets do
            local v397 = weaponInfo.Get(v396.id)
            local visible = v397 ~= nil
                and (filter == nil or filter.cats == nil or filter.cats[v397.category] == true)
            v396.holder.Visible = visible
            v396.visible = visible

            if visible then
                local v399 = if economy.IsLocked(v396.id) then v394 else v393
                table.insert(v399, v396)
            end
        end

        local v400 = 0

        place = function(a401)
            --[[
              name: place
              line: 1598
              upvalues:
                clampedValue (copy, index: 1)
                v400 (ref,  index: 2)
                v388 (copy, index: 3)
                flooredValue (copy, index: 4)
            ]]
            for v402, v403 in a401 do
                local v404 = (v402 - 1) % clampedValue
                v403.y = v400 + ((v402 - 1) // clampedValue * (v388 + 12))
                v403.holder.Position = UDim2.fromOffset((v404 * (flooredValue + 12)) + 4, v403.y + 4)
                v403.holder.Size = UDim2.fromOffset(flooredValue, v388)
                v403.glow.Size = UDim2.fromOffset(flooredValue * 1.05, v388 * 0.95)
                v403.glow.Position = UDim2.new(0.5, 0, 0, ((v388 - 60) / 2) + 6)
            end

            v400 += (math.ceil(#a401 / clampedValue) * (v388 + 12))
        end

        place(v393)
        local visible = 0 < #v394
        parent13.Visible = visible

        if 0 < #v394 then
            local udim2FromOffset = UDim2.fromOffset
            local v407 = not (0 < #v393) and 0 or 6
            parent13.Position = udim2FromOffset(4, v400 + v407)
            local v408 = not (0 < #v393) and 8 or 14
            local v409 = v408 + 44
            v400 += v409
            place(v394)
        end

        parent12.CanvasSize = UDim2.fromOffset(0, v400 + 8)

        if not a384 then
            parent12.CanvasPosition = Vector2.zero
        end
    end

    local function staggerCards()
        --[[
          name: staggerCards
          line: 1623
          upvalues:
            targets (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local count = 0

        for _, v413 in targets do
            if v413.visible then
                local v414 = math.min(count * 0.018, 0.22)
                v413.inner.Position = UDim2.new(0.5, 0, 0.5, 14)
                v413.scale.Scale = 0.94
                ui.Tween(v413.inner, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, v414), {Position = UDim2.fromScale(0.5, 0.5)})
                local v415 = {Scale = 1}
                ui.Tween(v413.scale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v414), v415)
                count += 1
            end
        end
    end

    local v416 = {}

    local function queueVisible()
        --[[
          name: queueVisible
          line: 1640
          upvalues:
            parent12 (copy, index: 1)
            v43 (copy, index: 2)
            ui (copy, index: 3)
            targets (copy, index: 4)
            v416 (copy, index: 5)
            weaponIcon (copy, index: 6)
        ]]
        local v418
        local v419 = math.max(parent12.AbsoluteSize.X / math.max(((v43.Holder.Size.X.Offset - 44) - 400) - 18, 1), 0.01)

        if ui.Compact then
            v418 = 128
        else
            v418 = 164
        end

        local v420 = parent12.CanvasPosition.Y / v419
        local v421 = v420 + parent12.AbsoluteWindowSize.Y / v419

        for _, target in targets do
            local v424, v425 = false, false

            if target.visible then
                if target.rendered then
                    v424 = true
                else
                    local v426 = target.y + v418

                    if not (v420 - v418 <= v426) then
                        v424 = true
                    elseif not (target.y <= v421 + v418) then
                        v424 = true
                    else
                        target.rendered = true
                        table.insert(v416, target)
                    end
                end
            else
                v424 = true
            end

            if v424 and target.rendered then
                if target.visible then
                    if target.y + v418 < v420 - (v418 * 2) then
                        v425 = true
                    else
                        local y = target.y

                        if v421 + (v418 * 2) < y then
                            v425 = true
                        end
                    end
                else
                    v425 = true
                end
            end

            if v425 then
                target.rendered = false

                if const index = table.find(v416, target) then
                    table.remove(v416, index)
                end

                weaponIcon.Set(target.icon, nil)
            end
        end
    end

    runService.Heartbeat:Connect(
        function()
            --[[
              line: 1660
              upvalues:
                v416 (copy, index: 1)
                v43 (copy, index: 2)
                ui (copy, index: 3)
                weaponIcon (copy, index: 4)
                weaponInfo (copy, index: 5)
                v17 (copy, index: 6)
                colors (copy, index: 7)
                v15 (copy, index: 8)
            ]]
            if #v416 == 0 or not v43.IsOpen then
                return
            end

            local v429 = ui.Touch and 2 or 4

            for _ = 1, v429 do
                local removedValue = table.remove(v416, 1)
                if not removedValue then
                    break
                end

                local set = weaponIcon.Set
                local icon = removedValue.icon
                local id = removedValue.id
                local id2 = removedValue.id
                local v436 = {outline = false, glow = false, outlineScale = 1.035, outlineTransparency = 0.5}
                local v437 = weaponInfo.Get(id2)
                local v438 = v437 and v17[v437.category] or colors.Accent
                v436.outlineColor = v438:Lerp(Color3.new(1, 1, 1), 0.55)
                set(icon, id, v436)
                v15._paintCard(removedValue)
            end
        end
    )

    parent12:GetPropertyChangedSignal("CanvasPosition"):Connect(queueVisible)

    do
        local v439 = -1
        local tweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        function v15._paintPoints()
            --[[
              name: _paintPoints
              line: 1678
              upvalues:
                weaponInfo (copy, index: 1)
                v45 (ref,  index: 2)
                buildTicks (copy, index: 3)
                ui7 (copy, index: 4)
                v439 (ref,  index: 5)
                ui (copy, index: 6)
                parent6 (copy, index: 7)
                tweenInfo (copy, index: 8)
                colors (copy, index: 9)
                v177 (copy, index: 10)
                theme (copy, index: 11)
                ui9 (copy, index: 12)
                ui10 (copy, index: 13)
                v47 (ref,  index: 14)
                canAdd (copy, index: 15)
                ammoExtra (copy, index: 16)
                ui11 (copy, index: 17)
            ]]
            local v441
            local text
            local v443
            local v444
            local v445 = weaponInfo.Cost(v45)
            local v446 = math.max(weaponInfo.Budget(), 1)
            buildTicks(v446)
            ui7.Text = string.format("%d / %d", v445, v446)

            if v445 ~= v439 then
                if 0 <= v439 then
                    ui.Bump(ui7, 0.08)
                end

                v439 = v445
            end

            local v447 = v446 <= v445
            ui.Tween(parent6, tweenInfo, {Size = UDim2.fromScale(math.clamp(v445 / v446, 0, 1), 1)})

            if v447 then
                v441 = colors.Success
            else
                v441 = colors.Accent
            end

            v177.Color = ColorSequence.new(theme.Lighten(v441, 0.18), v441)
            local v448 = v446 - v445
            ui9.Text = ""

            if v447 then
                text = string.format("All %d points used", v446)
            else
                text = if v445 == 0 then string.format("0 of %d points used  ·  pick items on the right", v446) else string.format("%d of %d points used  ·  %d left", v445, v446, v448)
            end

            ui10.Text = text
            ui10.TextColor3 = if v447 then colors.Success else colors.TextDim
            local v449 = v445
            local v450 = false

            if const v451 = v47 then
                local v452 = table.find(v45.items, v451) ~= nil or v45.armor == v451

                if v452 then
                    v443 = v449
                else
                    local canAdd2, v454, v455 = canAdd(v451)

                    if canAdd2 then
                        local v456 = v445 + weaponInfo.Points(v451) + ammoExtra(v451)
                        local v457 = if weaponInfo.IsArmor(v451) and v45.armor then weaponInfo.Points(v45.armor) else 0
                        v443 = v456 - v457
                    elseif v454 == "points" or v454 == "ammo" then
                        local text2
                        v450 = true
                        local _, v460 = ammoExtra(v451)

                        if v454 == "ammo" and v460 then
                            local stringFormat = string.format
                            local v462 = weaponInfo.Name(v451)
                            local lowercaseText = string.lower(v460.name)
                            local v464 = v455 ~= 1 and "s" or ""
                            text2 = stringFormat("%s needs %s too: %d more point%s, remove something first", v462, lowercaseText, v455, v464)
                        else
                            local stringFormat = string.format
                            local v466 = weaponInfo.Name(v451)
                            local v467 = v455 ~= 1 and "s" or ""
                            text2 = stringFormat("%s needs %d more point%s: remove something first", v466, v455, v467)
                        end

                        ui10.Text = text2
                        ui10.TextColor3 = colors.Danger
                        v443 = v446
                    else
                        v443 = v449
                    end
                end
            else
                v443 = v449
            end

            ui.Tween(ui11, theme.Tween.Fast, {Size = UDim2.fromScale(math.clamp(v443 / v446, 0, 1), 1)})

            if v450 then
                v444 = colors.Danger
            else
                v444 = colors.Accent
            end

            ui11.BackgroundColor3 = v444
            ui11.BackgroundTransparency = v450 and 0.35 or 0.6
        end
    end

    local function paintRow(a469, id)
        --[[
          name: paintRow
          line: 1721
          upvalues:
            weaponInfo (copy, index: 1)
            v17 (copy, index: 2)
            colors (copy, index: 3)
            weaponIcon (copy, index: 4)
            row (ref,  index: 5)
            v184 (copy, index: 6)
            v45 (ref,  index: 7)
        ]]
        local v471
        a469.id = id
        local v472 = weaponInfo.Get(id)
        a469.remove.Visible = v472 ~= nil
        a469.costPill.Visible = v472 ~= nil
        a469.frame.BackgroundTransparency = v472 and 0.3 or 0.72

        if v472 then
            v471 = v17[v472.category] or colors.Accent
        else
            v471 = colors.Raised
        end

        a469.tileGrad.Color = if v472 then ColorSequence.new(v471:Lerp(colors.Panel, 0.62), colors.PanelHi:Lerp(colors.Panel, 0.6)) else ColorSequence.new(colors.Panel, colors.Panel)
        a469.tile.BackgroundTransparency = v472 and 0 or 0.6
        a469.tileStroke.Transparency = v472 and 0.88 or 0.75

        if a469.plus then
            a469.plus.Visible = v472 == nil
        end

        if a469.shield then
            a469.shield.Visible = v472 == nil
        end

        if v472 then
            a469.name.Text = v472.name
            a469.name.TextColor3 = colors.Text
            local costLabel = a469.costLabel
            local points = v472.points
            local v475 = v472.points ~= 1 and " PTS" or " PT"
            costLabel.Text = points .. v475
            local set = weaponIcon.Set
            local icon = a469.icon
            local v478 = {outline = false, glow = false, outlineScale = 1.035, outlineTransparency = 0.5}
            local v479 = weaponInfo.Get(id)
            local v480 = v479 and v17[v479.category] or colors.Accent
            v478.outlineColor = v480:Lerp(Color3.new(1, 1, 1), 0.55)
            set(icon, id, v478)
        else
            local v481 = a469 ~= row and v184[#v45.items + 1] == a469
            local name = a469.name
            local text = a469 ~= row and (v481 and "Pick an item on the right" or "Empty") or "Armor (optional)"
            name.Text = text
            a469.name.TextColor3 = if v481 then colors.TextDim else colors.TextMuted
            weaponIcon.Set(a469.icon, nil)
        end

        if a469.num then
            a469.num.TextColor3 = if v472 then colors.TextDim else colors.TextMuted
            a469.num.TextTransparency = v472 and 0.1 or 0.3
        end
    end

    local function paintAmmo()
        --[[
          name: paintAmmo
          line: 1758
          upvalues:
            weaponInfo (copy, index: 1)
            v45 (ref,  index: 2)
            v211 (copy, index: 3)
            colors (copy, index: 4)
            v17 (copy, index: 5)
            ammoFloor (copy, index: 6)
        ]]
        local v485 = weaponInfo.AmmoNeeded(v45)

        for _, v487 in weaponInfo.AmmoTypes() do
            if const v488 = v211[v487.id] then
                if not v488.frame.Visible then
                    continue
                end

                local v489 = v45.ammo[v487.id] or 0
                v488.count.Text = tostring(v489)
                v488.amount.Text = "×" .. v489 * v487.perBundle

                if v489 == 0 and v485[v487.id] and not v487.optional then
                    v488.sub.Text = "No " .. string.lower(v487.name) .. ": you can't shoot!"
                    v488.sub.TextColor3 = colors.Danger
                    v488.amount.TextColor3 = colors.Danger
                else
                    v488.sub.Text = string.format("%d %s per bundle", v487.perBundle, string.lower(v487.name))
                    v488.sub.TextColor3 = colors.TextMuted
                    v488.amount.TextColor3 = if v487.id ~= "arrows" and v487.as ~= "arrows" then v17.gun else v17.bow
                end

                local v490 = v489 < weaponInfo.MaxAmmoBundles()
                    and weaponInfo.Cost(v45) + v487.points <= weaponInfo.Budget()
                v488.plus.BackgroundTransparency = v490 and 0.1 or 0.6
                v488.minus.BackgroundTransparency = 0 < v489 and not ammoFloor(v487.id) and 0.1 or 0.6
            end
        end
    end

    function v15._paintCard(a491)
        --[[
          name: _paintCard
          line: 1782
          upvalues:
            canAdd (copy, index: 1)
            v45 (ref,  index: 2)
            weaponInfo (copy, index: 3)
            v17 (copy, index: 4)
            colors (copy, index: 5)
            economy (copy, index: 6)
            a18 (copy, index: 7)
            weaponIcon (copy, index: 8)
            ammoExtra (copy, index: 9)
        ]]
        local v492
        local color
        local v494
        local canAdd2, v496, v497 = canAdd(a491.id)
        local id = a491.id
        local v499 = table.find(v45.items, id) ~= nil or v45.armor == id
        local v500 = weaponInfo.Get(a491.id)
        local v501 = v500 and v17[v500.category] or colors.Accent
        local visible = v496 == "locked"
        local v503 = not v499 and not canAdd2
        local v504, v505 = economy.Progress(a491.id)
        local v506 = economy.Level(a491.id)
        a491.check.Visible = false
        a491.lock.Visible = visible
        a491.costBadge.Visible = not visible
        a491.lv.Visible = not visible and (1 <= v506)
        local visible2 = not visible and economy.CanUpgrade(a491.id)
        a491.readyDot.Visible = visible2

        if economy.MAX_LEVEL <= v506 then
            a491.lvText.Text = "MAX"
            a491.lvText.TextColor3 = colors.TextDark
            a491.lv.BackgroundColor3 = colors.Gold
            a491.lv.BackgroundTransparency = 0
        else
            a18.Loc.Rich(a491.lvText, string.format("<font size=\"11\">LV</font> %d", v506))
            a491.lvText.TextColor3 = colors.Text
            a491.lv.BackgroundColor3 = if visible2 then colors.SuccessDark else colors.Void
            a491.lv.BackgroundTransparency = visible2 and 0 or 0.3
        end

        a491.cbar.Visible = visible
        a491.cfill.Visible = 0 < v504
        a491.cfill.Size = UDim2.fromScale(math.clamp(v504 / math.max(v505, 1), 0, 1), 1)
        a491.cfill.BackgroundColor3 = colors.Accent
        local stroke = a491.stroke

        if v499 then
            v492 = colors.Accent
        elseif a491.hover then
            v492 = if visible then colors.Stroke else v501
        else
            v492 = colors.Stroke
        end

        stroke.Color = v492
        a491.stroke.Thickness = v499 and 2 or 1
        a491.stroke.Transparency = v499 and 0 or a491.hover and (visible and 0.7 or 0.4) or 0.9
        local grad = a491.grad

        if visible then
            color = ColorSequence.new(colors.Panel, colors.Panel)
        else
            local newColorSequence = ColorSequence.new
            local panel = colors.Panel
            local alpha = a491.hover and 0.8 or 0.9
            color = newColorSequence(v501:Lerp(panel, alpha), colors.PanelHi:Lerp(colors.Panel, 0.6))
        end

        grad.Color = color
        a491.inner.BackgroundTransparency = visible and 0.35 or 0.08
        a491.glow.ImageTransparency = visible and 1 or v503 and 1 or a491.hover and 0.7 or v499 and 0.7 or 0.85
        a491.costBadge.BackgroundColor3 = colors.Void
        a491.costBadge.BackgroundTransparency = 0.3

        if a491.rendered then
            weaponIcon.SetDim(a491.icon, v503)
        end

        local nameL = a491.nameL

        if visible then
            v494 = colors.TextMuted
        else
            v494 = if v503 then colors.TextDim else colors.Text
        end

        nameL.TextColor3 = v494

        if v499 then
            a491.status.Text = "✓ IN LOADOUT"
            a491.status.TextColor3 = colors.Accent

            return
        end

        if visible then
            a491.status.Text = string.format("%d / %d SHARDS", v504, v505)
            a491.status.TextColor3 = if 0 < v504 then colors.TextDim else colors.TextMuted

            return
        end

        if v496 == "points" then
            local status = a491.status
            local stringFormat = string.format
            local v516 = v497 ~= 1 and "S" or ""
            status.Text = stringFormat("NEEDS %d MORE PT%s", v497, v516)
            a491.status.TextColor3 = if a491.hover then colors.Danger else colors.TextMuted

            return
        end

        if v496 ~= "ammo" then
            if v496 == "full" then
                a491.status.Text = "6 ITEMS MAX"
                a491.status.TextColor3 = colors.TextMuted

                return
            end

            a491.status.Text = ""

            return
        end

        local _, v518 = ammoExtra(a491.id)
        local status = a491.status
        local stringFormat = string.format
        local v521 = v497 ~= 1 and "S" or ""
        local stringUpper = string.upper
        local name = v518 and v518.name or "AMMO"
        status.Text = stringFormat("NEEDS %d PT%s FOR %s", v497, v521, stringUpper(name))
        a491.status.TextColor3 = if a491.hover then colors.Danger else colors.TextMuted
    end

    local function statValue(a525, a526)
        --[[
          name: statValue
          line: 1850
          upvalues:
            weaponInfo (copy, index: 1)
        ]]
        if a526.value then
            return a526.value
        end

        local label = a526.label

        if type(a525.details) == "table" then
            for _, detail in a525.details do
                if type(detail) == "table" and type(detail[1]) == "string" and string.upper(detail[1]) == label then
                    return (tostring(detail[2]))
                end
            end
        end

        if a525.category == "armor" and label == "ARMOR" then
            return "+" .. weaponInfo.ArmorStats(a525)
        end

        return string.format("%d / 10", (math.floor((a526.frac * 10) + 0.5)))
    end

    local id = nil

    function v15._paintDetail()
        --[[
          name: _paintDetail
          line: 1869
          upvalues:
            weaponInfo (copy, index: 1)
            v46 (ref,  index: 2)
            parent14 (copy, index: 3)
            v17 (copy, index: 4)
            colors (copy, index: 5)
            id (ref,  index: 6)
            weaponIcon (copy, index: 7)
            ui13 (copy, index: 8)
            iconOpts (copy, index: 9)
            v285 (copy, index: 10)
            v286 (copy, index: 11)
            ui (copy, index: 12)
            theme (copy, index: 13)
            ui14 (copy, index: 14)
            economy (copy, index: 15)
            a18 (copy, index: 16)
            ui15 (copy, index: 17)
            ui16 (copy, index: 18)
            v294 (copy, index: 19)
            statValue (copy, index: 20)
            canAdd (copy, index: 21)
            parent17 (copy, index: 22)
            placeSkins (copy, index: 23)
            v297 (copy, index: 24)
            v299 (ref,  index: 25)
            v45 (ref,  index: 26)
        ]]
        local v531
        local v532
        local canAdd2, v534
        local v535 = weaponInfo.Get(v46)
        parent14.Visible = v535 ~= nil

        if not v535 then
            return
        end

        local v536 = v17[v535.category] or colors.Accent

        if id ~= v535.id then
            id = v535.id
            weaponIcon.Set(ui13, v535.id, (iconOpts(v535.id, {spin = true, outline = true})))
            v285.Color = ColorSequence.new(v536:Lerp(colors.Panel, 0.62), colors.PanelHi:Lerp(colors.Panel, 0.6))
            v286.ImageColor3 = v536
            ui.Pop(ui13, 0.9, theme.Tween.PopSmall)
        end

        ui14.Text = v535.name
        local v537 = weaponInfo.CATEGORY_SINGULAR[v535.category] or ""
        local v538 = weaponInfo.AmmoOf(v535.id)
        local v539 = v538 and weaponInfo.AmmoDef(v538)
        local v540 = economy.Level(v535.id)
        local loc = a18.Loc
        local parts = {}

        if 1 <= v540 then
            local v543 = loc.T("LV " .. v540)
            local v544 = not (1 < v540) and "" or " " .. loc.T(string.upper(economy.BonusText(v535.id, v540)))
            table.insert(parts, v543 .. v544)
        end

        table.insert(parts, loc.T(v537))
        local t = loc.T
        local stringFormat = string.format
        local points = v535.points

        if v535.points ~= 1 then
            v531 = "S"
        else
            v531 = ""
        end

        table.insert(parts, t(stringFormat("%d POINT%s", points, v531)))

        if v539 then
            table.insert(parts, loc.T("USES " .. string.upper(v539.name)))
        end

        ui15.Text = table.concat(parts, "  ·  ")
        ui15.TextColor3 = v536:Lerp(colors.TextDim, 0.35)
        local v548 = v535.description

        if v535.category ~= "armor" then
            local v549 = weaponInfo.SpeedNote(v535)

            if v549 == "" then
                v548 = weaponInfo
            else
                v548 = v549 .. " " .. v548
                v548 = weaponInfo
            end
        else
            local v550, v551 = weaponInfo.ArmorStats(v535)
            v548 = string.format("+%d armor, %d%% slower. %s", v550, math.floor(((1 - v551) * 100) + 0.5), v548)
            v548 = weaponInfo
        end

        ui16.Text = v548
        local v552 = v548.Bars(v535)

        for v553, v554 in v294 do
            local v555 = v552[v553]
            v554.frame.Visible = v555 ~= nil

            if v555 then
                v554.label.Text = v555.label
                v554.bar.Set(v555.frac)
                v554.bar.SetColor(v536)
                v554.value.Text = statValue(v535, v555)
            end
        end

        canAdd2, v534, v532 = canAdd(v535.id)
        local v556 = v534 == "locked"
        parent17.Visible = true

        if v556 then
            local v557, v558 = economy.Progress(v535.id)

            if economy.RankAllows(v535.id) then
                ui15.Text = a18.Loc.T(string.format("LOCKED  ·  %d / %d SHARDS  ·  FROM DROPS", v557, v558))
            else
                local Ranks = require(game:GetService("ReplicatedStorage").Shared.Ranks)
                ui15.Text = a18.Loc.T(string.format("LOCKED  ·  JOINS YOUR DROPS AT %s", string.upper(Ranks.Get(economy.ItemRank(v535.id)).name)))
            end

            ui15.TextColor3 = colors.TextMuted
            placeSkins(false)
            v297.Label.TextSize = 17
            v297:SetStyle("Dark")
            v297:SetEnabled(true)
            v297:SetText("COLLECTION")

            return
        end

        local v560
        local id2 = v535.id
        local skins = a18.Skins

        if not skins or type(skins.Listed) ~= "function" then
            v560 = false
        else
            local success, result = pcall(skins.Listed, id2)
            v560 = success and type(result) == "table" and 0 < #result
        end

        placeSkins(v560)
        v297.Label.TextSize = ui.Compact and v299 and 18 or 20
        local id3 = v535.id

        if table.find(v45.items, id3) ~= nil or v45.armor == id3 then
            v297:SetStyle("Dark")
            v297:SetEnabled(true)
            v297:SetText("REMOVE")

            return
        end

        if canAdd2 then
            v297:SetStyle("Primary")
            v297:SetEnabled(true)
            local text = weaponInfo.IsArmor(v535.id) and v45.armor and "SWAP" or "ADD"
            v297:SetText(text)

            return
        end

        local text
        v297:SetStyle("Dark")
        v297:SetEnabled(false)

        if v534 == "points" or v534 == "ammo" then
            local v568 = v532 ~= 1 and " PTS" or " PT"
            text = "NEED " .. v532 .. v568
        else
            text = "6 ITEMS MAX"
        end

        v297:SetText(text)
    end

    local function paintAll()
        --[[
          name: paintAll
          line: 1965
          upvalues:
            v184 (copy, index: 1)
            paintRow (copy, index: 2)
            v45 (ref,  index: 3)
            row (ref,  index: 4)
            layoutRows (copy, index: 5)
            paintAmmo (copy, index: 6)
            v15 (copy, index: 7)
            targets (copy, index: 8)
            v55 (ref,  index: 9)
            v43 (copy, index: 10)
            weaponInfo (copy, index: 11)
            budget (copy, index: 12)
        ]]
        for itemKey, v571 in v184 do
            paintRow(v571, v45.items[itemKey])
        end

        local row2 = row
        local v573 = if v45.armor then v45.armor else nil
        paintRow(row2, v573)
        layoutRows()
        paintAmmo()
        v15._paintPoints()

        for _, v575 in targets do
            v15._paintCard(v575)
        end

        v15._paintDetail()
        v55()
        v43.Subtitle.Text = string.format("Pick up to %d items worth %d points.", weaponInfo.MaxItems(), budget())
    end

    local function save(a577, loadoutKey)
        --[[
          name: save
          line: 1983
          upvalues:
            count (ref,  index: 1)
            v49 (ref,  index: 2)
            v45 (ref,  index: 3)
            v52 (ref,  index: 4)
            ui6 (copy, index: 5)
            colors (copy, index: 6)
            weaponInfo (copy, index: 7)
            a18 (copy, index: 8)
            state (copy, index: 9)
            v55 (ref,  index: 10)
        ]]
        count += 1

        if not a577 then
            if not v49 then
                return
            end

            a577 = v45
            loadoutKey = v52
        end

        v49 = false

        if #a577.items == 0 then
            ui6.Text = "Add an item to save"
            ui6.TextColor3 = colors.TextMuted

            return
        end

        ui6.Text = "Saving…"
        ui6.TextColor3 = colors.TextMuted
        local _, _, v581 = weaponInfo.Validate(a577)

        if not a18.ProfileAction("SetLoadout", v581, loadoutKey) then
            ui6.Text = "Not saved"
            ui6.TextColor3 = colors.Danger

            return
        end

        ui6.Text = "✓ Saved"
        ui6.TextColor3 = colors.Success
        local loadout = {items = table.clone(v581.items), armor = v581.armor, ammo = table.clone((v581.ammo or {}))}
        local loadouts = state.Profile.loadouts

        if type(loadouts) == "table" and loadoutKey and loadouts[loadoutKey] ~= nil then
            loadouts[loadoutKey] = loadout
        end

        if not state.HasLoadoutSlots() or loadoutKey == state.ActiveLoadout() then
            state.Profile.loadout = loadout
        end

        v55()
    end

    do
        local function markDirty()
            --[[
              name: markDirty
              line: 2022
              upvalues:
                v49 (ref,  index: 1)
                v52 (ref,  index: 2)
                slot (ref,  index: 3)
                count (ref,  index: 4)
                ui6 (copy, index: 5)
                save (copy, index: 6)
            ]]
            v49 = true
            v52 = slot
            count += 1
            local v585 = count
            ui6.Text = ""

            task.delay(
                1.2,
                function()
                    --[[
                      line: 2028
                      upvalues:
                        v585 (copy, index: 1)
                        count (ref,  index: 2)
                        save (copy, index: 3)
                    ]]
                    if v585 == count then
                        save()
                    end
                end
            )
        end
    end

    local function topUpAmmo()
        --[[
          name: topUpAmmo
          line: 2037
          upvalues:
            missingAmmo (copy, index: 1)
            v45 (ref,  index: 2)
            weaponInfo (copy, index: 3)
            ammoUser (copy, index: 4)
            v49 (ref,  index: 5)
            v52 (ref,  index: 6)
            slot (ref,  index: 7)
            count (ref,  index: 8)
            ui6 (copy, index: 9)
            save (copy, index: 10)
            a18 (copy, index: 11)
        ]]
        local v587 = {}
        local v588 = {}

        for _, v590 in missingAmmo(v45) do
            local v591 = weaponInfo.AmmoDef(v590)

            if v591 and weaponInfo.Cost(v45) + v591.points <= weaponInfo.Budget() then
                v45.ammo[v590] = 1
                table.insert(v587, v590)
            elseif v591 then
                table.insert(v588, v590)
            end
        end

        local function line(a593)
            --[[
              name: line
              line: 2048
              upvalues:
                ammoUser (copy, index: 1)
                weaponInfo (copy, index: 2)
            ]]
            local v594 = ammoUser(a593)
            local stringFormat = string.format
            local lowercaseText = string.lower(weaponInfo.AmmoDef(a593).name)
            local v597 = not v594 and "weapon" or weaponInfo.Name(v594)

            return stringFormat("%s for your %s", lowercaseText, v597)
        end

        if 0 < #v587 then
            v49 = true
            v52 = slot
            count += 1
            local v598 = count
            ui6.Text = ""

            task.delay(
                1.2,
                function()
                    --[[
                      line: 2028
                      upvalues:
                        v598 (copy, index: 1)
                        count (ref,  index: 2)
                        save (copy, index: 3)
                    ]]
                    if v598 == count then
                        save()
                    end
                end
            )

            a18.Toast("Added " .. line(v587[1]) .. ": it had none", "info")

            return
        end

        if 0 < #v588 then
            a18.Toast("No " .. line(v588[1]) .. ": you can't shoot it! Make room for some", "warning")
        end
    end

    do
        local function flushSave()
            --[[
              name: flushSave
              line: 2061
              upvalues:
                v49 (ref,  index: 1)
                copyDraft (copy, index: 2)
                v45 (ref,  index: 3)
                v52 (ref,  index: 4)
                count (ref,  index: 5)
                save (copy, index: 6)
            ]]
            if not v49 then
                return
            end

            local v600 = copyDraft(v45)
            local v601 = v52
            v49 = false
            count += 1
            task.spawn(save, v600, v601)
        end
    end

    local v602 = false

    do
        local function openCollection(focus)
            --[[
              name: openCollection
              line: 2075
              upvalues:
                v602 (ref,  index: 1)
                a18 (copy, index: 2)
            ]]
            v602 = true
            local open = a18.MenuManager.Open
            local v606 = focus and {focus = focus} or nil
            open("Collection", v606)
        end

        a18.MenuManager.Changed:Connect(
            function(a607)
                --[[
                  line: 2079
                  upvalues:
                    v602 (ref,  index: 1)
                    a18 (copy, index: 2)
                    state (copy, index: 3)
                ]]
                if a607 == nil and v602 then
                    v602 = false

                    task.defer(
                        function()
                            --[[
                              line: 2082
                              upvalues:
                                a18 (copy, index: 1)
                                state (copy, index: 2)
                            ]]
                            if not a18.MenuManager.IsOpen() and not state.InMatch() then
                                a18.MenuManager.Open("Loadout")
                            end
                        end
                    )

                    return
                end

                if a607 ~= nil and a607 ~= "Collection" then
                    v602 = false
                end
            end
        )

        v15._openCollection = openCollection
    end

    v56 = function(activeLoadout)
        --[[
          line: 2094
          upvalues:
            slot (ref,  index: 1)
            state (copy, index: 2)
            v49 (ref,  index: 3)
            copyDraft (copy, index: 4)
            v45 (ref,  index: 5)
            v52 (ref,  index: 6)
            count (ref,  index: 7)
            save (copy, index: 8)
            v53 (ref,  index: 9)
            weaponInfo (copy, index: 10)
            topUpAmmo (copy, index: 11)
            v46 (ref,  index: 12)
            v47 (ref,  index: 13)
            a18 (copy, index: 14)
            paintAll (copy, index: 15)
            ui (copy, index: 16)
            v100 (copy, index: 17)
            v184 (copy, index: 18)
        ]]
        if activeLoadout == slot or not state.HasLoadoutSlots() or state.LoadoutSlotCount() < activeLoadout then
            return
        end

        if v49 then
            local v609 = copyDraft(v45)
            local v610 = v52
            v49 = false
            count += 1
            task.spawn(save, v609, v610)
        end

        slot = activeLoadout
        v53 = activeLoadout
        local _, _, v613 = weaponInfo.Validate(state.LoadoutSlot(activeLoadout))
        v45 = copyDraft(v613)
        v49 = false
        topUpAmmo()
        v46 = v45.items[1] or v46
        v47 = nil
        a18.Sounds.Play("Equip")
        paintAll()
        ui.Pop(v100[activeLoadout].tile, 1.2)

        for itemKey, v615 in v184 do
            if v45.items[itemKey] then
                task.delay(
                    itemKey * 0.03,
                    function()
                        --[[
                          line: 2112
                          upvalues:
                            ui (copy, index: 1)
                            v615 (copy, index: 2)
                        ]]
                        ui.Pop(v615.tile, 1.12)
                    end
                )
            end
        end

        task.spawn(
            function()
                --[[
                  line: 2117
                  upvalues:
                    a18 (copy, index: 1)
                    activeLoadout (copy, index: 2)
                    state (copy, index: 3)
                    v53 (ref,  index: 4)
                ]]
                local v616 = a18.ProfileAction("SelectLoadout", activeLoadout)
                if v616 then
                    state.Profile.activeLoadout = activeLoadout
                    state.Profile.loadout = state.Profile.loadouts and state.Profile.loadouts[activeLoadout]
                        or state.Profile.loadout
                end

                if v53 == activeLoadout then
                    v53 = nil
                end

                if v616 then
                    state.ProfileChanged:Fire(state.Profile)
                end
            end
        )
    end

    do
        local function dropUnusedAmmo()
            --[[
              name: dropUnusedAmmo
              line: 2134
              upvalues:
                weaponInfo (copy, index: 1)
                v45 (ref,  index: 2)
            ]]
            local v618 = weaponInfo.AmmoNeeded(v45)

            for v619 in v45.ammo do
                if not v618[v619] then
                    v45.ammo[v619] = nil
                end
            end
        end
    end

    v187 = function(target)
        --[[
          line: 2143
          upvalues:
            v45 (ref,  index: 1)
            weaponInfo (copy, index: 2)
            a18 (copy, index: 3)
            v49 (ref,  index: 4)
            v52 (ref,  index: 5)
            slot (ref,  index: 6)
            count (ref,  index: 7)
            ui6 (copy, index: 8)
            save (copy, index: 9)
            paintAll (copy, index: 10)
        ]]
        if const index = table.find(v45.items, target) then
            table.remove(v45.items, index)
            local v622 = weaponInfo.AmmoNeeded(v45)

            for v623 in v45.ammo do
                if not v622[v623] then
                    v45.ammo[v623] = nil
                end
            end
        else
            if v45.armor ~= target then
                return
            end

            v45.armor = false
        end

        a18.Sounds.Play("Close")
        v49 = true
        v52 = slot
        count += 1
        local v624 = count
        ui6.Text = ""

        task.delay(
            1.2,
            function()
                --[[
                  line: 2028
                  upvalues:
                    v624 (copy, index: 1)
                    count (ref,  index: 2)
                    save (copy, index: 3)
                ]]
                if v624 == count then
                    save()
                end
            end
        )

        paintAll()
    end

    v212 = function(key, a626)
        --[[
          line: 2158
          upvalues:
            weaponInfo (copy, index: 1)
            v45 (ref,  index: 2)
            a18 (copy, index: 3)
            ui (copy, index: 4)
            parent3 (copy, index: 5)
            ammoFloor (copy, index: 6)
            v211 (copy, index: 7)
            ammoUser (copy, index: 8)
            v49 (ref,  index: 9)
            v52 (ref,  index: 10)
            slot (ref,  index: 11)
            count (ref,  index: 12)
            ui6 (copy, index: 13)
            save (copy, index: 14)
            paintAll (copy, index: 15)
            theme (copy, index: 16)
        ]]
        local pitch
        local v628 = weaponInfo.AmmoDef(key)
        if not v628 then
            return
        end

        local v629 = v45.ammo[key] or 0

        if not (0 < a626) then
            if v629 <= 0 then
                return
            end

            if ammoFloor(key) then
                a18.Sounds.Play("Error")

                if const v630 = v211[key] then
                    ui.Shake(v630.frame, 5)
                end

                local v631 = ammoUser(key)
                local toast = a18.Toast
                local stringFormat = string.format
                local v634 = not v631 and "weapon" or weaponInfo.Name(v631)
                toast(stringFormat("Your %s needs %s: remove it to free these points", v634, string.lower(v628.name)), "warning")

                return
            end
        else
            if weaponInfo.MaxAmmoBundles() <= v629 then
                a18.Sounds.Play("Error")
                return
            end

            local v635 = weaponInfo.Cost(v45) + v628.points

            if weaponInfo.Budget() < v635 then
                a18.Sounds.Play("Error")
                ui.Shake(parent3, 5)
                a18.Toast("Not enough points for more " .. string.lower(v628.name), "warning")

                return
            end
        end

        v45.ammo[key] = math.max(0, v629 + a626)

        if v45.ammo[key] == 0 then
            v45.ammo[key] = nil
        end

        local play = a18.Sounds.Play
        local v637 = {}

        if not (0 < a626) then
            pitch = 0.9
            pitch = ui6
        else
            pitch = 1.2
            pitch = ui6
        end

        v637.pitch = pitch
        play("Tick", v637)
        v49 = true
        v52 = slot
        count += 1
        local v638 = count
        pitch.Text = ""

        task.delay(
            1.2,
            function()
                --[[
                  line: 2028
                  upvalues:
                    v638 (copy, index: 1)
                    count (ref,  index: 2)
                    save (copy, index: 3)
                ]]
                if v638 == count then
                    save()
                end
            end
        )

        paintAll()

        if const v639 = v211[key] then
            ui.Bump(v639.count, 0.15)
            ui.Pop(v639.icon, 0.85, theme.Tween.PopSmall)
        end
    end

    local function denied(a641, a642, a643)
        --[[
          name: denied
          line: 2202
          upvalues:
            a18 (copy, index: 1)
            ui (copy, index: 2)
            parent3 (copy, index: 3)
            ammoExtra (copy, index: 4)
            weaponInfo (copy, index: 5)
        ]]
        a18.Sounds.Play("Error")

        if a641 then
            ui.Shake(a641.holder, 6)
        end

        ui.Shake(parent3, 4)
        local v644 = nil

        if a641 and a642 == "ammo" then
            local _
            _, v644 = ammoExtra(a641.id)
        end

        if v644 then
            local toast = a18.Toast
            local stringFormat = string.format
            local v648 = weaponInfo.Name(a641.id)
            local lowercaseText = string.lower(v644.name)
            local v650 = a643 ~= 1 and "s" or ""
            toast(stringFormat("%s needs %s too: %d more point%s, remove something first", v648, lowercaseText, a643, v650), "warning")

            return
        end

        if a642 ~= "points" and a642 ~= "ammo" then
            if a642 == "full" then
                a18.Toast("6 items max: remove one first", "warning")
            end

            return
        end

        local toast = a18.Toast
        local stringFormat = string.format
        local v653 = a643 ~= 1 and "s" or ""
        toast(stringFormat("Needs %d more point%s: remove something first", a643, v653), "warning")
    end

    local function flashCard(a655)
        --[[
          name: flashCard
          line: 2222
          upvalues:
            ui (copy, index: 1)
            theme (copy, index: 2)
        ]]
        if not a655 then
            return
        end

        a655.flash.BackgroundTransparency = 0.7
        local v656 = {BackgroundTransparency = 1}
        ui.Tween(a655.flash, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v656)
        ui.Pop(a655.icon, 0.85, theme.Tween.PopSmall)
    end

    v250 = function(target, a658)
        --[[
          line: 2231
          upvalues:
            v45 (ref,  index: 1)
            v187 (ref,  index: 2)
            canAdd (copy, index: 3)
            v46 (ref,  index: 4)
            a18 (copy, index: 5)
            v602 (ref,  index: 6)
            denied (copy, index: 7)
            v249 (copy, index: 8)
            v15 (copy, index: 9)
            weaponInfo (copy, index: 10)
            row (ref,  index: 11)
            v184 (copy, index: 12)
            v49 (ref,  index: 13)
            v52 (ref,  index: 14)
            slot (ref,  index: 15)
            count (ref,  index: 16)
            ui6 (copy, index: 17)
            save (copy, index: 18)
            paintAll (copy, index: 19)
            flashCard (copy, index: 20)
            ui (copy, index: 21)
        ]]
        local v659

        if table.find(v45.items, target) ~= nil or v45.armor == target then
            v187(target)
            return
        end

        local canAdd2, v661, v662 = canAdd(target)

        if not canAdd2 and v661 == "locked" then
            v46 = target
            a18.Sounds.Play("Select")
            v602 = true
            local open = a18.MenuManager.Open
            local v664 = target and {focus = target} or nil
            open("Collection", v664)

            return
        end

        if not canAdd2 then
            denied((a658 or v249[target]), v661, v662)
            v15._paintDetail()

            return
        end

        if weaponInfo.IsArmor(target) then
            v45.armor = target
            v659 = row
        else
            table.insert(v45.items, target)
            local v665 = v184[#v45.items]
            local v666 = weaponInfo.AmmoOf(target)
            v666 = v666 and weaponInfo.AmmoDef(v666)

            if v666 then
                if (v45.ammo[v666.id] or 0) ~= 0 then
                    v659 = v665
                elseif weaponInfo.Cost(v45) + v666.points <= weaponInfo.Budget() then
                    v45.ammo[v666.id] = 1
                    v659 = v665
                else
                    v659 = v665
                end
            else
                v659 = v665
            end
        end

        a18.Sounds.Play("Equip")
        v49 = true
        v52 = slot
        count += 1
        local v667 = count
        ui6.Text = ""

        task.delay(
            1.2,
            function()
                --[[
                  line: 2028
                  upvalues:
                    v667 (copy, index: 1)
                    count (ref,  index: 2)
                    save (copy, index: 3)
                ]]
                if v667 == count then
                    save()
                end
            end
        )

        paintAll()
        local v668 = a658 or v249[target]
        flashCard(v668)
        ui.Pop(v659.tile, 1.18)
    end

    v297.Activated:Connect(
        function()
            --[[
              line: 2270
              upvalues:
                v46 (ref,  index: 1)
                economy (copy, index: 2)
                v602 (ref,  index: 3)
                a18 (copy, index: 4)
                v250 (ref,  index: 5)
                v249 (copy, index: 6)
            ]]
            local v669 = v46
            if not v669 then
                return
            end

            if not economy.IsLocked(v669) then
                v250(v669, v249[v669])
                return
            end

            v602 = true
            local open = a18.MenuManager.Open
            local v671 = v669 and {focus = v669} or nil
            open("Collection", v671)
        end
    )

    local ui18 = ui.new("Frame", {Name = "Highlight", Size = UDim2.fromOffset(60, 36), BackgroundColor3 = colors.Accent, ZIndex = 1, (ui.Corner(theme.Radius.Pill)), Parent = parent10})

    local function paintTabs(a674: boolean?)
        --[[
          name: paintTabs
          line: 2292
          upvalues:
            v241 (copy, index: 1)
            v48 (ref,  index: 2)
            colors (copy, index: 3)
            parent10 (copy, index: 4)
            v43 (copy, index: 5)
            ui (copy, index: 6)
            ui18 (copy, index: 7)
            theme (copy, index: 8)
        ]]
        for v675, v676 in v241 do
            local v677 = v675 == v48
            v676.btn.BackgroundTransparency = v677 and 1 or 0.4
            v676.label.TextColor3 = if v677 then colors.Text else colors.TextDim

            if v677 then
                task.defer(
                    function()
                        --[[
                          line: 2298
                          upvalues:
                            v676 (copy, index: 1)
                            parent10 (copy, index: 2)
                            v43 (copy, index: 3)
                            a674 (copy, index: 4)
                            ui (copy, index: 5)
                            ui18 (copy, index: 6)
                            theme (copy, index: 7)
                        ]]
                        local v678 = v676.btn.AbsolutePosition - parent10.AbsolutePosition
                        local v679 = math.max(parent10.AbsoluteSize.X / math.max(((v43.Holder.Size.X.Offset - 44) - 400) - 18, 1), 0.01)
                        local v680 = {Position = UDim2.fromOffset(v678.X / v679, v678.Y / v679), Size = UDim2.fromOffset(v676.btn.AbsoluteSize.X / v679, v676.btn.AbsoluteSize.Y / v679)}

                        if a674 then
                            ui.Tween(ui18, theme.Tween.Smooth, v680)
                            return
                        end

                        ui18.Position = v680.Position
                        ui18.Size = v680.Size
                    end
                )
            end
        end
    end

    for layoutOrder, filter in weaponInfo.FILTERS do
        do
            local ui19 = ui.new("TextButton", {Name = filter.id, Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.4, LayoutOrder = layoutOrder, ZIndex = 2, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 16, 0, 16)), Parent = parent11})

            do
                local label = ui.new("TextLabel", {TextSize = 15, ZIndex = 2, Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X, Text = filter.name, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = ui19})
                v241[filter.id] = {btn = ui19, label = label}
            end

            ui19.MouseEnter:Connect(
                function()
                    --[[
                      line: 2336
                      upvalues:
                        v48 (ref,  index: 1)
                        filter (copy, index: 2)
                        ui19 (copy, index: 3)
                    ]]
                    if v48 ~= filter.id then
                        ui19.BackgroundTransparency = 0.2
                    end
                end
            )

            ui19.MouseLeave:Connect(
                function()
                    --[[
                      line: 2341
                      upvalues:
                        ui19 (copy, index: 1)
                        v48 (ref,  index: 2)
                        filter (copy, index: 3)
                    ]]
                    ui19.BackgroundTransparency = v48 ~= filter.id and 0.4 or 1
                end
            )

            ui19.Activated:Connect(
                function()
                    --[[
                      line: 2344
                      upvalues:
                        v48 (ref,  index: 1)
                        filter (copy, index: 2)
                        a18 (copy, index: 3)
                        paintTabs (copy, index: 4)
                        layoutGrid (copy, index: 5)
                        staggerCards (copy, index: 6)
                        queueVisible (copy, index: 7)
                    ]]
                    if v48 ~= filter.id then
                        v48 = filter.id
                        a18.Sounds.Play("Tab")
                        paintTabs(true)
                        layoutGrid()
                        staggerCards()
                        task.defer(queueVisible)
                    end
                end
            )
        end
    end

    paintTabs()
    local v685 = false
    local v686 = nil
    local ui20 = nil
    local ui21 = ui.new("Frame", {Name = "InsertMarker", Size = UDim2.new(1, 0, 0, 3), BackgroundColor3 = colors.Accent, Visible = false, ZIndex = 8, (ui.Corner(2)), Parent = parent8})

    do
        local function rowIndexAt(a690)
            --[[
              name: rowIndexAt
              line: 2379
              upvalues:
                parent8 (copy, index: 1)
                clampedValue (ref,  index: 2)
                v186 (ref,  index: 3)
                v45 (ref,  index: 4)
            ]]
            local v691 = parent8.AbsoluteSize.X / 400
            return (math.clamp(math.floor(((a690.Y - parent8.AbsolutePosition.Y) / math.max(v691, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1))))
        end
    end

    local function sweepGhosts()
        --[[
          name: sweepGhosts
          line: 2384
          upvalues:
            ui20 (ref,  index: 1)
            a18 (copy, index: 2)
            ui21 (copy, index: 3)
        ]]
        if ui20 then
            ui20:Destroy()
            ui20 = nil
        end

        for _, child in a18.Canvas.Top:GetChildren() do
            if child.Name == "DragGhost" then
                child:Destroy()
            end
        end

        ui21.Visible = false
    end

    do
        local function pointOf(a696)
            --[[
              name: pointOf
              line: 2396
              upvalues:
                ui (copy, index: 1)
            ]]
            if a696.UserInputType == Enum.UserInputType.Touch then
                return Vector2.new(a696.Position.X, a696.Position.Y)
            end

            return ui.PointerAbs()
        end
    end

    local lastEnd = nil

    local function endPress(commit: boolean)
        --[[
          name: endPress
          line: 2404
          upvalues:
            v686 (ref,  index: 1)
            sweepGhosts (copy, index: 2)
            lastEnd (ref,  index: 3)
            ui (copy, index: 4)
            parent8 (copy, index: 5)
            clampedValue (ref,  index: 6)
            v186 (ref,  index: 7)
            v45 (ref,  index: 8)
            a18 (copy, index: 9)
            v49 (ref,  index: 10)
            v52 (ref,  index: 11)
            slot (ref,  index: 12)
            count (ref,  index: 13)
            ui6 (copy, index: 14)
            save (copy, index: 15)
            paintAll (copy, index: 16)
            v184 (copy, index: 17)
            v46 (ref,  index: 18)
            v15 (copy, index: 19)
        ]]
        local v700 = v686
        v686 = nil
        local dragging = v700 ~= nil and v700.dragging
        sweepGhosts()

        if not v700 then
            return
        end

        local v702 = {commit = commit, dragging = dragging, from = v700.index}
        local input = v700.input
        local v704 = if input.UserInputType == Enum.UserInputType.Touch then Vector2.new(input.Position.X, input.Position.Y) else ui.PointerAbs()
        local v705 = parent8.AbsoluteSize.X / 400
        v702.to = math.clamp(math.floor(((v704.Y - parent8.AbsolutePosition.Y) / math.max(v705, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
        lastEnd = v702

        if dragging then
            local input2 = v700.input
            local v707 = if input2.UserInputType == Enum.UserInputType.Touch then Vector2.new(input2.Position.X, input2.Position.Y) else ui.PointerAbs()
            local v708 = parent8.AbsoluteSize.X / 400
            local clampedValue2 = math.clamp(math.floor(((v707.Y - parent8.AbsolutePosition.Y) / math.max(v708, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))

            if not commit or clampedValue2 == v700.index or not v45.items[v700.index] then
                paintAll()
                return
            end

            local removedValue = table.remove(v45.items, v700.index)
            table.insert(v45.items, clampedValue2, removedValue)
            a18.Sounds.Play("Equip")
            v49 = true
            v52 = slot
            count += 1
            local v711 = count
            ui6.Text = ""

            task.delay(
                1.2,
                function()
                    --[[
                      line: 2028
                      upvalues:
                        v711 (copy, index: 1)
                        count (ref,  index: 2)
                        save (copy, index: 3)
                    ]]
                    if v711 == count then
                        save()
                    end
                end
            )

            paintAll()
            ui.Pop(v184[clampedValue2].tile, 1.18)

            return
        end

        if commit then
            if not v700.armed then
                if const item = v45.items[v700.index] then
                    v46 = item
                    v15._paintDetail()

                    return
                end

                return
            end
        end

        paintAll()
    end

    do
        local function insideGui(remove, start)
            --[[
              name: insideGui
              line: 2436
            ]]
            local absolutePosition = remove.AbsolutePosition
            local absoluteSize = remove.AbsoluteSize
            local v718 = false
            local x = start.X

            if absolutePosition.X <= x then
                v718 = false

                if start.X <= absolutePosition.X + absoluteSize.X then
                    v718 = false
                    local y = start.Y

                    if absolutePosition.Y <= y then
                        v718 = start.Y <= absolutePosition.Y + absoluteSize.Y
                    end
                end
            end

            return v718
        end
    end

    do
        local function liftGhost(a722)
            --[[
              name: liftGhost
              line: 2440
              upvalues:
                sweepGhosts (copy, index: 1)
                v45 (ref,  index: 2)
                ui (copy, index: 3)
                clampedValue (ref,  index: 4)
                colors (copy, index: 5)
                a18 (copy, index: 6)
                weaponInfo (copy, index: 7)
                v17 (copy, index: 8)
                weaponIcon (copy, index: 9)
                fonts (copy, index: 10)
                ui20 (ref,  index: 11)
                v184 (copy, index: 12)
            ]]
            local v723
            local v724 = false
            sweepGhosts()
            a722.dragging = true
            local item = v45.items[a722.index]
            local parent = ui.new("Frame", {Name = "DragGhost", AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(320, clampedValue), BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.05, ZIndex = 50, ui.Corner(12), (ui.Stroke(colors.Accent, 2, 0)), Parent = a18.Canvas.Top})
            local newUi = ui.new
            local v728 = {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.fromOffset(clampedValue - 8, clampedValue - 8)}

            if const v729 = weaponInfo.Get(item) then
                v723 = v17[v729.category]

                if v723 then
                    v723 = weaponIcon
                else
                    v724 = true
                end
            else
                v724 = true
            end

            if v724 then
                v723 = colors.Accent
                v723 = weaponIcon
            end

            v728.BackgroundColor3 = v723:Lerp(colors.Panel, 0.6)
            v728.ZIndex = 51
            v728[1] = (ui.Corner(9))
            v728.Parent = parent
            local parent2 = newUi("Frame", v728)
            local ui2 = ui.new("Frame", {ZIndex = 52, Size = UDim2.fromScale(1, 1), Parent = parent2})
            v723.Set(ui2, item, {outline = false, glow = false})
            ui.new("TextLabel", {TextSize = 17, ZIndex = 51, Position = UDim2.fromOffset(clampedValue + 8, 0), Size = UDim2.new(1, -(clampedValue + 16), 1, 0), Text = weaponInfo.Name(item), FontFace = fonts.Bold, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})
            ui20 = parent
            v184[a722.index].frame.BackgroundTransparency = 0.85
        end

        local function moveGhost(a733, a734)
            --[[
              name: moveGhost
              line: 2479
              upvalues:
                ui20 (ref,  index: 1)
                a18 (copy, index: 2)
                ui (copy, index: 3)
                parent8 (copy, index: 4)
                clampedValue (ref,  index: 5)
                v186 (ref,  index: 6)
                v45 (ref,  index: 7)
                ui21 (copy, index: 8)
            ]]
            local ui2 = ui20
            if not ui2 then
                return
            end

            local top = a18.Canvas.Top
            local v737 = math.max(ui.Scale, 0.01)
            local v738 = (a734 - top.AbsolutePosition) / v737
            ui2.Position = UDim2.fromOffset(v738.X - 40, v738.Y)
            local v739 = parent8.AbsoluteSize.X / 400
            local clampedValue2 = math.clamp(math.floor(((a734.Y - parent8.AbsolutePosition.Y) / math.max(v739, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
            ui21.Visible = clampedValue2 ~= a733.index
            local v741 = if clampedValue2 < a733.index then (clampedValue2 - 1) * (clampedValue + v186) - 4 else clampedValue2 * (clampedValue + v186) - 4
            ui21.Position = UDim2.fromOffset(0, v741)
        end

        for v742, v743 in v184 do
            v743.frame.InputBegan:Connect(
                function(input)
                    --[[
                      line: 2495
                      upvalues:
                        v686 (ref,  index: 1)
                        v45 (ref,  index: 2)
                        v742 (copy, index: 3)
                        v43 (copy, index: 4)
                        ui (copy, index: 5)
                        v743 (copy, index: 6)
                        sweepGhosts (copy, index: 7)
                        lastEnd (ref,  index: 8)
                        parent8 (copy, index: 9)
                        clampedValue (ref,  index: 10)
                        v186 (ref,  index: 11)
                        paintAll (copy, index: 12)
                        v685 (ref,  index: 13)
                        insideGui (copy, index: 14)
                    ]]
                    local userInputType = input.UserInputType

                    if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
                        return
                    end

                    if input.UserInputState == Enum.UserInputState.Begin then
                        if not v686 or v686.input ~= input then
                            if not v45.items[v742] or not v43.IsOpen then
                                return
                            end

                            local start = if input.UserInputType == Enum.UserInputType.Touch then Vector2.new(input.Position.X, input.Position.Y) else ui.PointerAbs()

                            if v743.remove.Visible and insideGui(v743.remove, start) then
                                return
                            end

                            if v686 then
                                local v747 = v686
                                v686 = nil
                                local dragging = v747 ~= nil and v747.dragging
                                sweepGhosts()

                                if v747 then
                                    local v749 = {commit = false, dragging = dragging, from = v747.index}
                                    local input2 = v747.input
                                    local v751 = if input2.UserInputType == Enum.UserInputType.Touch then Vector2.new(input2.Position.X, input2.Position.Y) else ui.PointerAbs()
                                    local v752 = parent8.AbsoluteSize.X / 400
                                    v749.to = math.clamp(math.floor(((v751.Y - parent8.AbsolutePosition.Y) / math.max(v752, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                                    lastEnd = v749

                                    if dragging then
                                        local input3 = v747.input
                                        local v754 = if input3.UserInputType == Enum.UserInputType.Touch then Vector2.new(input3.Position.X, input3.Position.Y) else ui.PointerAbs()
                                        local v755 = parent8.AbsoluteSize.X / 400
                                        math.clamp(math.floor(((v754.Y - parent8.AbsolutePosition.Y) / math.max(v755, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                                        paintAll()
                                    else
                                        paintAll()
                                    end
                                end
                            end

                            local v756 = {armed = false, dragging = false, index = v742, input = input, start = start, at = os.clock()}
                            v756.hold = userInputType == Enum.UserInputType.Touch or ui.Touch or v685
                            v686 = v756
                        end
                    end
                end
            )
        end

        userInputService.InputChanged:Connect(
            function(input3: InputObject)
                --[[
                  line: 2526
                  upvalues:
                    v686 (ref,  index: 1)
                    ui (copy, index: 2)
                    sweepGhosts (copy, index: 3)
                    lastEnd (ref,  index: 4)
                    parent8 (copy, index: 5)
                    clampedValue (ref,  index: 6)
                    v186 (ref,  index: 7)
                    v45 (ref,  index: 8)
                    paintAll (copy, index: 9)
                    liftGhost (copy, index: 10)
                    moveGhost (copy, index: 11)
                ]]
                local v758 = v686
                if not v758 then
                    return
                end

                local isTouch = v758.input.UserInputType == Enum.UserInputType.Touch

                if isTouch then
                    if input3 ~= v758.input then
                        return
                    end
                elseif input3.UserInputType ~= Enum.UserInputType.MouseMovement then
                    return
                end

                local v760 = if isTouch then v758.input else input3
                local v761 = if v760.UserInputType == Enum.UserInputType.Touch then Vector2.new(v760.Position.X, v760.Position.Y) else ui.PointerAbs()
                local magnitude = (v761 - v758.start).Magnitude

                if not v758.dragging then
                    if v758.hold then
                        if not v758.armed then
                            if 12 < magnitude then
                                local v763 = v686
                                v686 = nil
                                local dragging = v763 ~= nil and v763.dragging
                                sweepGhosts()

                                if not v763 then
                                    return
                                end

                                local v765 = {commit = false, dragging = dragging, from = v763.index}
                                local input = v763.input
                                local v767 = if input.UserInputType == Enum.UserInputType.Touch then Vector2.new(input.Position.X, input.Position.Y) else ui.PointerAbs()
                                local v768 = parent8.AbsoluteSize.X / 400
                                v765.to = math.clamp(math.floor(((v767.Y - parent8.AbsolutePosition.Y) / math.max(v768, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                                lastEnd = v765

                                if dragging then
                                    local input2 = v763.input
                                    local v770 = if input2.UserInputType == Enum.UserInputType.Touch then Vector2.new(input2.Position.X, input2.Position.Y) else ui.PointerAbs()
                                    local v771 = parent8.AbsoluteSize.X / 400
                                    math.clamp(math.floor(((v770.Y - parent8.AbsolutePosition.Y) / math.max(v771, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                                    paintAll()

                                    return
                                end

                                paintAll()
                            end

                            return
                        end

                        if 6 < magnitude then
                            liftGhost(v758)
                        end
                    elseif 12 < magnitude then
                        liftGhost(v758)
                    end
                end

                if v758.dragging then
                    moveGhost(v758, v761)
                end
            end
        )

        do
            local function onEnded(inputObject: InputObject)
                --[[
                  name: onEnded
                  line: 2560
                  upvalues:
                    v686 (ref,  index: 1)
                    endPress (copy, index: 2)
                ]]
                local v774 = v686
                if not v774 then
                    return
                end

                if v774.input.UserInputType ~= Enum.UserInputType.Touch then
                    if inputObject.UserInputType ~= Enum.UserInputType.MouseButton1 then
                        return
                    end
                elseif inputObject ~= v774.input then
                    return
                end

                endPress(true)
            end

            userInputService.InputEnded:Connect(onEnded)
            userInputService.TouchEnded:Connect(onEnded)
        end

        userInputService.WindowFocusReleased:Connect(
            function()
                --[[
                  line: 2576
                  upvalues:
                    v686 (ref,  index: 1)
                    sweepGhosts (copy, index: 2)
                    lastEnd (ref,  index: 3)
                    ui (copy, index: 4)
                    parent8 (copy, index: 5)
                    clampedValue (ref,  index: 6)
                    v186 (ref,  index: 7)
                    v45 (ref,  index: 8)
                    paintAll (copy, index: 9)
                ]]
                local v775 = v686
                v686 = nil
                local dragging = v775 ~= nil and v775.dragging
                sweepGhosts()

                if not v775 then
                    return
                end

                local v777 = {commit = false, dragging = dragging, from = v775.index}
                local input = v775.input
                local v779 = if input.UserInputType == Enum.UserInputType.Touch then Vector2.new(input.Position.X, input.Position.Y) else ui.PointerAbs()
                local v780 = parent8.AbsoluteSize.X / 400
                v777.to = math.clamp(math.floor(((v779.Y - parent8.AbsolutePosition.Y) / math.max(v780, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                lastEnd = v777

                if not dragging then
                    paintAll()
                    return
                end

                local input2 = v775.input
                local v782 = if input2.UserInputType == Enum.UserInputType.Touch then Vector2.new(input2.Position.X, input2.Position.Y) else ui.PointerAbs()
                local v783 = parent8.AbsoluteSize.X / 400
                math.clamp(math.floor(((v782.Y - parent8.AbsolutePosition.Y) / math.max(v783, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                paintAll()
            end
        )

        ui.Every(
            parent8,
            0.1,
            function()
                --[[
                  line: 2580
                  upvalues:
                    v686 (ref,  index: 1)
                    ui20 (ref,  index: 2)
                    ui21 (copy, index: 3)
                    sweepGhosts (copy, index: 4)
                    paintAll (copy, index: 5)
                    v43 (copy, index: 6)
                    lastEnd (ref,  index: 7)
                    ui (copy, index: 8)
                    parent8 (copy, index: 9)
                    clampedValue (ref,  index: 10)
                    v186 (ref,  index: 11)
                    v45 (ref,  index: 12)
                    endPress (copy, index: 13)
                    userInputService (copy, index: 14)
                    v184 (copy, index: 15)
                    a18 (copy, index: 16)
                ]]
                local v784 = v686
                if not v784 then
                    if ui20 or ui21.Visible then
                        sweepGhosts()
                        paintAll()
                    end

                    return
                end

                local userInputState = v784.input.UserInputState

                if v43.IsOpen and userInputState ~= Enum.UserInputState.Cancel then
                    if userInputState == Enum.UserInputState.End then
                        endPress(true)
                        return
                    end

                    if v784.input.UserInputType == Enum.UserInputType.MouseButton1
                        and not userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                    then
                        endPress(true)
                        return
                    end

                    if v784.hold and not v784.armed and 0.28 <= os.clock() - v784.at then
                        v784.armed = true
                        v184[v784.index].frame.BackgroundTransparency = 0.12
                        ui.Bump(v184[v784.index].tile, 0.08)
                        a18.Sounds.Play("Select")
                    end

                    return
                end

                local v786 = v686
                v686 = nil
                local dragging = v786 ~= nil and v786.dragging
                sweepGhosts()

                if not v786 then
                    return
                end

                local v788 = {commit = false, dragging = dragging, from = v786.index}
                local input = v786.input
                local v790 = if input.UserInputType == Enum.UserInputType.Touch then Vector2.new(input.Position.X, input.Position.Y) else ui.PointerAbs()
                local v791 = parent8.AbsoluteSize.X / 400
                v788.to = math.clamp(math.floor(((v790.Y - parent8.AbsolutePosition.Y) / math.max(v791, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                lastEnd = v788

                if not dragging then
                    paintAll()
                    return
                end

                local input2 = v786.input
                local v793 = if input2.UserInputType == Enum.UserInputType.Touch then Vector2.new(input2.Position.X, input2.Position.Y) else ui.PointerAbs()
                local v794 = parent8.AbsoluteSize.X / 400
                math.clamp(math.floor(((v793.Y - parent8.AbsolutePosition.Y) / math.max(v794, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                paintAll()
            end
        )

        a18.Debug.drag = function(a795, a796)
            --[[
              line: 2608
              upvalues:
                v685 (ref,  index: 1)
                a18 (copy, index: 2)
                v686 (ref,  index: 3)
                lastEnd (ref,  index: 4)
            ]]
            if a795 == "hold" then
                v685 = a796 == true
            end

            local count = 0

            for _, child in a18.Canvas.Top:GetChildren() do
                if child.Name == "DragGhost" then
                    count += 1
                end
            end

            local v800 = {}
            local press = v686 ~= nil
            v800.press = press
            v800.dragging = v686 ~= nil and v686.dragging
            v800.armed = v686 ~= nil and v686.armed
            v800.ghosts = count
            v800.lastEnd = lastEnd

            return v800
        end

        a18.Debug.gear = function(a802, key, a804)
            --[[
              line: 2624
              upvalues:
                v46 (ref,  index: 1)
                v250 (ref,  index: 2)
                v249 (copy, index: 3)
                weaponInfo (copy, index: 4)
                v45 (ref,  index: 5)
                copyDraft (copy, index: 6)
                v49 (ref,  index: 7)
                v52 (ref,  index: 8)
                slot (ref,  index: 9)
                count (ref,  index: 10)
                ui6 (copy, index: 11)
                save (copy, index: 12)
                paintAll (copy, index: 13)
                v212 (ref,  index: 14)
                v48 (ref,  index: 15)
                paintTabs (copy, index: 16)
                layoutGrid (copy, index: 17)
                staggerCards (copy, index: 18)
                queueVisible (copy, index: 19)
                v47 (ref,  index: 20)
                v56 (ref,  index: 21)
                state (copy, index: 22)
            ]]
            if a802 == "toggle" then
                v46 = key
                v250(key, v249[key])
            elseif a802 == "set" and type(key) == "table" then
                local _, _, v807 = weaponInfo.Validate(key)
                v45 = copyDraft(v807)
                v46 = v45.items[1] or v46
                v49 = true
                v52 = slot
                count += 1
                local v808 = count
                ui6.Text = ""

                task.delay(
                    1.2,
                    function()
                        --[[
                          line: 2028
                          upvalues:
                            v808 (copy, index: 1)
                            count (ref,  index: 2)
                            save (copy, index: 3)
                        ]]
                        if v808 == count then
                            save()
                        end
                    end
                )

                paintAll()
            elseif a802 == "ammo" then
                v212(key, a804)
            elseif a802 == "filter" then
                v48 = key
                paintTabs(true)
                layoutGrid()
                staggerCards()
                task.defer(queueVisible)
            elseif a802 == "hover" then
                v47 = key
                v46 = key or v46
                paintAll()
            elseif a802 == "slot" then
                v56(key)
            end

            return {items = v45.items, armor = v45.armor, ammo = v45.ammo, cost = weaponInfo.Cost(v45), saved = ui6.Text, slot = slot, active = state.ActiveLoadout(), slots = state.LoadoutSlotCount()}
        end

        do
            local v809 = false

            state.ProfileChanged:Connect(
                function()
                    --[[
                      line: 2655
                      upvalues:
                        v43 (copy, index: 1)
                        v54 (copy, index: 2)
                        state (copy, index: 3)
                        v49 (ref,  index: 4)
                        v55 (ref,  index: 5)
                        slot (ref,  index: 6)
                        v53 (ref,  index: 7)
                        v45 (ref,  index: 8)
                        copyDraft (copy, index: 9)
                        paintAll (copy, index: 10)
                    ]]
                    if not v43.IsOpen then
                        return
                    end

                    for v810, v811 in v54 do
                        if state.LoadoutCustomName(v810) == v811 then
                            v54[v810] = nil
                        end
                    end

                    if v49 then
                        v55()
                        return
                    end

                    slot = v53 or state.ActiveLoadout()
                    v45 = copyDraft(state.LoadoutSlot(slot))
                    paintAll()
                end
            )

            a18.MenuManager.Register(
                "Loadout",
                {
                    open = (function(a812)
                        --[[
                          name: open
                          line: 2674
                          upvalues:
                            layoutWindow (copy, index: 1)
                            v809 (ref,  index: 2)
                            weaponInfo (copy, index: 3)
                            makeCard (copy, index: 4)
                            targets (copy, index: 5)
                            v249 (copy, index: 6)
                            slot (ref,  index: 7)
                            state (copy, index: 8)
                            v53 (ref,  index: 9)
                            v45 (ref,  index: 10)
                            copyDraft (copy, index: 11)
                            v49 (ref,  index: 12)
                            topUpAmmo (copy, index: 13)
                            v46 (ref,  index: 14)
                            v48 (ref,  index: 15)
                            v47 (ref,  index: 16)
                            id (ref,  index: 17)
                            ui6 (copy, index: 18)
                            v6 (ref,  index: 19)
                            textChatService (copy, index: 20)
                            starterGui (copy, index: 21)
                            v43 (copy, index: 22)
                            layoutGrid (copy, index: 23)
                            paintAll (copy, index: 24)
                            paintTabs (copy, index: 25)
                            staggerCards (copy, index: 26)
                            queueVisible (copy, index: 27)
                            parent12 (copy, index: 28)
                            flashCard (copy, index: 29)
                        ]]
                        layoutWindow()

                        if not v809 then
                            v809 = true

                            for _, v814 in weaponInfo.AllItems() do
                                if v814.category ~= "ammo" then
                                    local card = makeCard(v814)
                                    table.insert(targets, card)
                                    v249[v814.id] = card
                                end
                            end
                        end

                        slot = state.ActiveLoadout()
                        v53 = nil
                        local _, _, v818 = weaponInfo.Validate(state.LoadoutSlot(slot))
                        v45 = copyDraft(v818)
                        v49 = false
                        topUpAmmo()
                        local item = v45.items[1] or weaponInfo.DefaultLoadout().items[1]
                        v46 = item
                        local focus = type(a812) == "table"
                            and type(a812.focus) == "string"
                            and weaponInfo.Get(a812.focus)
                            and a812.focus
                            or nil
                        if focus then
                            v46 = focus

                            if v48 ~= "all" then
                                v48 = "all"
                            end
                        end

                        v47 = nil
                        id = nil
                        ui6.Text = ""

                        if not v6 then
                            local v821 = {}

                            pcall(
                                function()
                                    --[[
                                      line: 46
                                      upvalues:
                                        textChatService (copy, index: 1)
                                        v821 (copy, index: 2)
                                        starterGui (copy, index: 3)
                                    ]]
                                    if textChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
                                        v821.core = starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
                                        starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
                                    else
                                        local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                                        local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                                        if chatWindowConfiguration then
                                            v821.window = chatWindowConfiguration.Enabled
                                            chatWindowConfiguration.Enabled = false
                                        end

                                        if chatInputBarConfiguration then
                                            v821.bar = chatInputBarConfiguration.Enabled
                                            chatInputBarConfiguration.Enabled = false
                                        end
                                    end
                                end
                            )

                            v6 = v821
                        end

                        v43:Open()

                        task.defer(
                            function()
                                --[[
                                  line: 2706
                                  upvalues:
                                    layoutGrid (copy, index: 1)
                                    paintAll (copy, index: 2)
                                    paintTabs (copy, index: 3)
                                    staggerCards (copy, index: 4)
                                    queueVisible (copy, index: 5)
                                    focus (copy, index: 6)
                                    v249 (copy, index: 7)
                                    parent12 (copy, index: 8)
                                    v43 (copy, index: 9)
                                    flashCard (copy, index: 10)
                                ]]
                                layoutGrid()
                                paintAll()
                                paintTabs()
                                staggerCards()
                                queueVisible()

                                if const v824 = focus and v249[focus] then
                                    local v825 = math.max(parent12.AbsoluteSize.X / math.max(((v43.Holder.Size.X.Offset - 44) - 400) - 18, 1), 0.01)
                                    local v826 = math.max(0, v824.y - 8) * v825
                                    local v827 = math.max(0, parent12.AbsoluteCanvasSize.Y - parent12.AbsoluteWindowSize.Y)
                                    parent12.CanvasPosition = Vector2.new(0, (math.min(v826, v827)))
                                    queueVisible()
                                    task.delay(
                                        0.3,
                                        function()
                                            --[[
                                              line: 2720
                                              upvalues:
                                                flashCard (copy, index: 1)
                                                v824 (copy, index: 2)
                                            ]]
                                            flashCard(v824)
                                        end
                                    )
                                end
                            end
                        )
                    end),
                    close = (function(a828)
                        --[[
                          name: close
                          line: 2726
                          upvalues:
                            v6 (ref,  index: 1)
                            textChatService (copy, index: 2)
                            starterGui (copy, index: 3)
                            v49 (ref,  index: 4)
                            copyDraft (copy, index: 5)
                            v45 (ref,  index: 6)
                            v52 (ref,  index: 7)
                            count (ref,  index: 8)
                            save (copy, index: 9)
                            a18 (copy, index: 10)
                            v686 (ref,  index: 11)
                            sweepGhosts (copy, index: 12)
                            lastEnd (ref,  index: 13)
                            ui (copy, index: 14)
                            parent8 (copy, index: 15)
                            clampedValue (ref,  index: 16)
                            v186 (ref,  index: 17)
                            paintAll (copy, index: 18)
                            v43 (copy, index: 19)
                        ]]
                        if const v829 = v6 then
                            v6 = nil

                            pcall(
                                function()
                                    --[[
                                      line: 71
                                      upvalues:
                                        textChatService (copy, index: 1)
                                        v829 (copy, index: 2)
                                        starterGui (copy, index: 3)
                                    ]]
                                    local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                                    local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                                    if chatWindowConfiguration and v829.window ~= nil then
                                        chatWindowConfiguration.Enabled = v829.window
                                    end

                                    if chatInputBarConfiguration and v829.bar ~= nil then
                                        chatInputBarConfiguration.Enabled = v829.bar
                                    end

                                    if v829.core ~= nil then
                                        starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, v829.core)
                                    end
                                end
                            )
                        end

                        if v49 then
                            local v832 = copyDraft(v45)
                            local v833 = v52
                            v49 = false
                            count += 1
                            task.spawn(save, v832, v833)
                        end

                        if #v45.items == 0 then
                            a18.Toast("A loadout needs at least one item. Your last one was kept.", "info")
                        end

                        local v834 = v686
                        v686 = nil
                        local dragging = v834 ~= nil and v834.dragging
                        sweepGhosts()

                        if v834 then
                            local v836 = {commit = false, dragging = dragging, from = v834.index}
                            local input = v834.input
                            local v838 = if input.UserInputType == Enum.UserInputType.Touch then Vector2.new(input.Position.X, input.Position.Y) else ui.PointerAbs()
                            local v839 = parent8.AbsoluteSize.X / 400
                            v836.to = math.clamp(math.floor(((v838.Y - parent8.AbsolutePosition.Y) / math.max(v839, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                            lastEnd = v836

                            if dragging then
                                local input2 = v834.input
                                local v841 = if input2.UserInputType == Enum.UserInputType.Touch then Vector2.new(input2.Position.X, input2.Position.Y) else ui.PointerAbs()
                                local v842 = parent8.AbsoluteSize.X / 400
                                math.clamp(math.floor(((v841.Y - parent8.AbsolutePosition.Y) / math.max(v842, 0.01)) / (clampedValue + v186)) + 1, 1, (math.max(#v45.items, 1)))
                                paintAll()
                            else
                                paintAll()
                            end
                        end

                        v43:Close(a828)
                    end),
                    select = (function()
                        --[[
                          name: select
                          line: 2737
                          upvalues:
                            v46 (ref,  index: 1)
                            v249 (copy, index: 2)
                            targets (copy, index: 3)
                        ]]
                        local v843 = v46 and v249[v46]

                        if v843 and v843.holder.Visible then
                            return v843.holder
                        end

                        for _, v845 in targets do
                            if v845.holder.Visible then
                                return v845.holder
                            end
                        end

                        return nil
                    end)
                }
            )

            state.PlayerStateChanged:Connect(
                function(a846)
                    --[[
                      line: 2752
                      upvalues:
                        a18 (copy, index: 1)
                    ]]
                    if a846 == "Match" and a18.MenuManager.IsOpen("Loadout") then
                        a18.MenuManager.Close("Loadout", true)
                    end
                end
            )

            v43.Closed:Connect(restoreChat)

            economy.Changed:Connect(
                function()
                    --[[
                      line: 2759
                      upvalues:
                        v43 (copy, index: 1)
                        v809 (ref,  index: 2)
                        layoutGrid (copy, index: 3)
                        queueVisible (copy, index: 4)
                        targets (copy, index: 5)
                        v15 (copy, index: 6)
                    ]]
                    if v43.IsOpen and v809 then
                        layoutGrid(true)
                        queueVisible()

                        for _, v848 in targets do
                            v15._paintCard(v848)
                        end

                        v15._paintDetail()
                    end
                end
            )
        end

        economy.Event:Connect(
            function(a849, a850)
                --[[
                  line: 2769
                  upvalues:
                    v43 (copy, index: 1)
                    paintAll (copy, index: 2)
                ]]
                if a849 == "Unlocked" and v43.IsOpen then
                    task.delay(
                        0.2,
                        function()
                            --[[
                              line: 2771
                              upvalues:
                                paintAll (copy, index: 1)
                            ]]
                            paintAll()
                        end
                    )
                end
            end
        )

        do
            local v851 = false

            economy.CelebrationChanged:Connect(
                function(a852)
                    --[[
                      line: 2780
                      upvalues:
                        v43 (copy, index: 1)
                        v851 (ref,  index: 2)
                        paintAll (copy, index: 3)
                        flashCard (copy, index: 4)
                        v46 (ref,  index: 5)
                        v249 (copy, index: 6)
                    ]]
                    if a852 and v43.IsOpen and not v851 then
                        v851 = true
                        v43.Holder.Visible = false

                        return
                    end

                    if not a852 and v851 then
                        v851 = false
                        v43.Holder.Visible = true

                        if v43.IsOpen then
                            paintAll()
                            local v853 = v46 and v249[v46] or nil
                            flashCard(v853)
                        end
                    end
                end
            )
        end

        do
            local function relayout()
                --[[
                  name: relayout
                  line: 2793
                  upvalues:
                    v43 (copy, index: 1)
                    layoutWindow (copy, index: 2)
                    layoutGrid (copy, index: 3)
                    paintAll (copy, index: 4)
                    paintTabs (copy, index: 5)
                    queueVisible (copy, index: 6)
                ]]
                if v43.IsOpen then
                    layoutWindow()
                    v43.Refit()

                    task.defer(
                        function()
                            --[[
                              line: 2797
                              upvalues:
                                layoutGrid (copy, index: 1)
                                paintAll (copy, index: 2)
                                paintTabs (copy, index: 3)
                                queueVisible (copy, index: 4)
                            ]]
                            layoutGrid()
                            paintAll()
                            paintTabs()
                            queueVisible()
                        end
                    )
                end
            end

            ui.LayoutChanged:Connect(relayout)
            ui.OnResize(relayout)
        end
    end
end

return v15