local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local userInputService = game:GetService("UserInputService")
local shared = replicatedStorage:WaitForChild("Shared")
local childName = "Keybinds"
local child = require(shared:WaitForChild(childName))
local Tribes = require(shared:WaitForChild("Tribes"))
local RankArt = require(script.Parent.Parent.RankArt)
local GunGame = require(shared:WaitForChild("GunGame"))
local v10 = {}
local v11 = {width = 900, row = 52, portrait = 40, text = 19, gearX = 330, gear = 34, k = 640, d = 705, a = 770, dmg = 845}
local v12 = {width = 640, row = 50, portrait = 34, text = 16, gearX = 0, gear = 0, miniGear = 22, k = 385, d = 440, a = 495, dmg = 565}

function v10.Init(a13)
    --[[
      name: Init
      line: 51
      upvalues:
        players (copy, index: 1)
        v11 (copy, index: 2)
        Tribes (copy, index: 3)
        GunGame (copy, index: 4)
        RankArt (copy, index: 5)
        v12 (copy, index: 6)
        child (copy, index: 7)
        userInputService (copy, index: 8)
    ]]
    local ui = a13.UI
    local theme = a13.Theme
    local state = a13.State
    local portraits = a13.Portraits
    local weaponIcon = a13.WeaponIcon
    local colors = theme.Colors
    local fonts = theme.Fonts
    local menuManager = a13.MenuManager
    local localPlayer = players.LocalPlayer
    local textColor3 = Color3.fromRGB(142, 149, 166)
    local TribeEmblem = require(script.Parent.Parent:WaitForChild("TribeEmblem"))
    TribeEmblem.Init(ui)
    local parent = ui.new("Frame", {Name = "TabList", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(v11.width, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.08, Visible = false, ZIndex = 40, ui.Corner(16), ui.Stroke(colors.Stroke, 1, 0.85), ui.Padding(14, 16, 16, 16), (ui.List(Enum.FillDirection.Vertical, 10)), Parent = a13.Canvas.HUD})
    local v26 = v11
    local ui2 = ui.new("TextButton", {Name = "TapToClose", Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 45, AnchorPoint = Vector2.new(0.5, 0.5), Parent = a13.Canvas.HUD})
    local parent2 = ui.new("Frame", {Name = "Clash", Size = UDim2.new(1, 0, 0, 60), LayoutOrder = 1, BackgroundColor3 = Color3.new(1, 1, 1), Visible = false, ClipsDescendants = true, ZIndex = 40, (ui.Corner(12)), Parent = parent})
    local v29 = ui.Gradient(colors.Ally, colors.Enemy, 0)
    v29.Parent = parent2
    local v30 = {TribeEmblem.new(44, {ZIndex = 41, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Parent = parent2}), TribeEmblem.new(44, {ZIndex = 41, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = parent2})}

    local function clashTag(a32: number)
        --[[
          name: clashTag
          line: 90
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            colors (copy, index: 3)
            parent2 (copy, index: 4)
        ]]
        local newUi = ui.new
        local v34 = "TextLabel"
        local v35 = {AutoLocalize = false, Text = "", TextSize = 22, ZIndex = 41, Name = "Tag" .. a32, FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = if a32 == 1 then Enum.TextXAlignment.Left else Enum.TextXAlignment.Right}
        local newVector2 = Vector2.new
        local x = a32 ~= 1 and 1 or 0
        v35.AnchorPoint = newVector2(x, 0.5)
        local newUDim2 = UDim2.new
        local v39 = a32 ~= 1 and 1 or 0
        local v40 = a32 ~= 1 and -64 or 64
        v35.Position = newUDim2(v39, v40, 0.5, 0)
        v35.Size = UDim2.fromOffset(120, 26)
        v35.Parent = parent2
        local parent = newUi(v34, v35)
        ui.TextStroke(colors.Void, 1.5, 0.4).Parent = parent

        return parent
    end

    local v42 = {clashTag(1), (clashTag(2))}
    local parent3 = ui.new("TextLabel", {Name = "Title", Text = "TRIBE CLASH", TextSize = 24, ZIndex = 41, FontFace = fonts.Display, TextColor3 = Color3.fromRGB(255, 214, 110), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, -380, 0, 26), Parent = parent2})
    ui.TextStroke(colors.Void, 2, 0.3).Parent = parent3
    local parent4 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 12, ZIndex = 41, FontFace = fonts.Heavy, TextColor3 = colors.Text, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 36), Size = UDim2.new(1, -300, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent2})
    ui.TextStroke(colors.Void, 1, 0.5).Parent = parent4
    local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
    local v46 = {}
    local v47 = {}

    local function makeBlock(a49: number)
        --[[
          name: makeBlock
          line: 124
          upvalues:
            ui (copy, index: 1)
            parent (copy, index: 2)
            colors (copy, index: 3)
            TribeEmblem (copy, index: 4)
            fonts (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local ui2 = ui.new("Frame", {Name = "Team" .. a49, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = a49 + 1, ZIndex = 40, (ui.List(Enum.FillDirection.Vertical, 6)), Parent = parent})
        local parent2 = ui.new("Frame", {Name = "Top", LayoutOrder = 0, ZIndex = 40, Size = UDim2.new(1, 0, 0, 28), Parent = ui2})
        local parent3 = ui.new("Frame", {Name = "Left", Size = UDim2.new(1, -200, 1, 0), ZIndex = 40, (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
        local bar = ui.new("Frame", {Name = "Bar", Size = UDim2.fromOffset(4, 18), LayoutOrder = 1, BackgroundColor3 = colors.Ally, ZIndex = 40, (ui.Corner(2)), Parent = parent3})
        local ui3 = ui.new("Frame", {Name = "Crest", LayoutOrder = 2, Visible = false, ZIndex = 40, Size = UDim2.fromOffset(24, 26), Parent = parent3})
        local crest = TribeEmblem.new(24, {ZIndex = 41, Parent = ui3})
        local title = ui.new("TextLabel", {Name = "Title", Text = "", AutoLocalize = false, RichText = true, TextSize = 16, LayoutOrder = 3, ZIndex = 40, FontFace = fonts.Heavy, TextColor3 = colors.Text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), Parent = parent3})
        local ui4 = ui.new("Frame", {Name = "Score", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), LayoutOrder = 4, BackgroundColor3 = colors.Ally, BackgroundTransparency = 0.7, ZIndex = 40, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 9, 0, 9)), Parent = parent3})
        local score = ui.new("TextLabel", {Name = "Text", Text = "0", TextSize = 16, ZIndex = 41, FontFace = fonts.Display, TextColor3 = colors.Text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "Glory", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), LayoutOrder = 5, Visible = false, BackgroundColor3 = Color3.fromRGB(255, 186, 46), BackgroundTransparency = 0.82, ZIndex = 40, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 9, 0, 9)), Parent = parent3})
        local chipText = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 12, ZIndex = 41, FontFace = fonts.Heavy, TextColor3 = Color3.fromRGB(255, 196, 80), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Parent = ui5})
        local caps = {}

        for v62, v63 in {"K", "D", "A", "DMG"} do
            local newUi = ui.new
            local v65 = {TextSize = 13, ZIndex = 40, Name = v63, Text = v63, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0)}
            local udim2FromOffset = UDim2.fromOffset
            local v67 = v62 ~= 4 and 60 or 80
            v65.Size = udim2FromOffset(v67, 16)
            v65.Parent = parent2
            caps[v62] = newUi("TextLabel", v65)
        end

        local list = ui.new("Frame", {Name = "Rows", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1, ZIndex = 40, (ui.List(Enum.FillDirection.Vertical, 6)), Parent = ui2})

        return {frame = ui2, bar = bar, crest = crest, crestHolder = ui3, title = title, score = score, scorePill = ui4, chip = ui5, chipText = chipText, caps = caps, list = list}
    end

    v46[1] = makeBlock(1)
    v46[2] = makeBlock(2)

    local function placeColumns()
        --[[
          name: placeColumns
          line: 152
          upvalues:
            v26 (ref,  index: 1)
            v46 (copy, index: 2)
        ]]
        local v70 = {v26.k, v26.d, v26.a, v26.dmg}

        for _, v72 in v46 do
            for v73, cap in v72.caps do
                cap.Position = UDim2.new(0, v70[v73], 0.5, 0)
            end
        end
    end

    local v75 = false
    local v76 = false
    local v77 = nil
    local mod = false
    local timestamp = -math.huge
    local v80 = nil
    local v81 = false
    local update = nil

    local function showBans()
        --[[
          name: showBans
          line: 171
          upvalues:
            v47 (copy, index: 1)
            mod (ref,  index: 2)
            v76 (ref,  index: 3)
            v80 (ref,  index: 4)
        ]]
        for v84, v85 in v47 do
            if v85.ban then
                local ban = v85.ban
                ban.Visible = mod and not v85.me and (v76 or v80 == v84)
            end
        end
    end

    local function askMod()
        --[[
          name: askMod
          line: 178
          upvalues:
            mod (ref,  index: 1)
            timestamp (ref,  index: 2)
            a13 (copy, index: 3)
            parent (copy, index: 4)
            update (ref,  index: 5)
        ]]
        if mod or os.clock() - timestamp < 300 then
            return
        end

        timestamp = os.clock()

        task.spawn(
            function()
                --[[
                  line: 183
                  upvalues:
                    a13 (copy, index: 1)
                    mod (ref,  index: 2)
                    parent (copy, index: 3)
                    update (ref,  index: 4)
                ]]
                local v88, v89 = a13.Remotes.Invoke("ModAction", "IsMod")

                if v88 and v89 == true and not mod then
                    mod = true

                    if parent.Visible then
                        update()
                    end
                end
            end
        )
    end

    local function pressBan(key)
        --[[
          name: pressBan
          line: 193
          upvalues:
            v47 (copy, index: 1)
            v81 (ref,  index: 2)
            mod (ref,  index: 3)
            a13 (copy, index: 4)
        ]]
        local v92 = v47[key]

        if v81 or not v92 or not mod then
            return
        end

        v81 = true

        task.spawn(
            function()
                --[[
                  line: 199
                  upvalues:
                    a13 (copy, index: 1)
                    key (copy, index: 2)
                    v92 (copy, index: 3)
                    v81 (ref,  index: 4)
                ]]
                local v93, v94, v95 = a13.Remotes.Invoke("ModAction", "RowBan", key, v92.who)
                v81 = false

                if not v93 then
                    a13.Toast("Couldn't reach the server. Try again.", "error")
                    return
                end

                if v94 ~= true and type(v95) == "string" and v95 ~= "" then
                    a13.Toast(v95, "error")
                end
            end
        )
    end

    local function banButton(a97, id)
        --[[
          name: banButton
          line: 209
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            colors (copy, index: 3)
            v26 (ref,  index: 4)
            theme (copy, index: 5)
            v47 (copy, index: 6)
            v81 (ref,  index: 7)
            mod (ref,  index: 8)
            a13 (copy, index: 9)
        ]]
        local ui2 = ui.new("TextButton", {Name = "Ban", Text = "BAN", AutoLocalize = false, FontFace = fonts.Heavy, TextSize = 13, TextColor3 = colors.Text, BackgroundColor3 = colors.Danger, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, v26.k - 36, 0.5, 0), Size = UDim2.fromOffset(52, 26), Selectable = false, Visible = false, ZIndex = 46, (ui.Corner(theme.Radius.Pill)), Parent = a97.frame})

        ui2.Activated:Connect(
            function()
                --[[
                  line: 227
                  upvalues:
                    id (copy, index: 1)
                    v47 (copy, index: 2)
                    v81 (ref,  index: 3)
                    mod (ref,  index: 4)
                    a13 (copy, index: 5)
                ]]
                local id2 = id
                local v101 = v47[id2]

                if not v81 and v101 and mod then
                    v81 = true

                    task.spawn(
                        function()
                            --[[
                              line: 199
                              upvalues:
                                a13 (copy, index: 1)
                                id2 (copy, index: 2)
                                v101 (copy, index: 3)
                                v81 (ref,  index: 4)
                            ]]
                            local v102, v103, v104 = a13.Remotes.Invoke("ModAction", "RowBan", id2, v101.who)
                            v81 = false

                            if not v102 then
                                a13.Toast("Couldn't reach the server. Try again.", "error")
                                return
                            end

                            if v103 ~= true and type(v104) == "string" and v104 ~= "" then
                                a13.Toast(v104, "error")
                            end
                        end
                    )
                end
            end
        )

        return ui2
    end

    local function makeRow(id)
        --[[
          name: makeRow
          line: 233
          upvalues:
            ui (copy, index: 1)
            v26 (ref,  index: 2)
            colors (copy, index: 3)
            v46 (copy, index: 4)
            theme (copy, index: 5)
            fonts (copy, index: 6)
            textColor3 (copy, index: 7)
            v80 (ref,  index: 8)
            showBans (copy, index: 9)
            PlayerCard (copy, index: 10)
        ]]
        local v107
        local ui2 = ui.new("Frame", {Name = "R_" .. id, Size = UDim2.new(1, 0, 0, v26.row), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = 40, (ui.Corner(10)), Parent = v46[1].list})
        local stroke = ui.Stroke(colors.Accent, 2, 0)
        stroke.Enabled = false
        stroke.Parent = ui2
        local stripe = ui.new("Frame", {Name = "Tribe", Position = UDim2.fromOffset(0, 8), Size = UDim2.new(0, 3, 1, -16), BackgroundColor3 = colors.Text, Visible = false, ZIndex = 42, (ui.Corner(2)), Parent = ui2})
        local img = ui.new("ImageLabel", {Name = "Img", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(v26.portrait, v26.portrait), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, ZIndex = 41, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local v112 = math.max(18, (math.floor(v26.portrait * 0.5)))
        local ui3 = ui.new("Frame", {Name = "Device", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(0, (6 + v26.portrait) + 3, 0.5, (v26.portrait / 2) + 2), Size = UDim2.fromOffset(v112, v112), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.15, Visible = false, ZIndex = 43, (ui.Corner(UDim.new(0.5, 0))), Parent = ui2})
        local deviceIcon = ui.new("ImageLabel", {Name = "Icon", BackgroundTransparency = 1, ZIndex = 44, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.74, 0.74), ImageColor3 = colors.Text, Parent = ui3})
        local subX = v26.portrait + 14

        if not (0 < v26.gear) then
            v107 = v26.k - 40
        else
            v107 = v26.gearX
        end

        local nameW = v107 - subX - 10
        local name = ui.new("TextLabel", {Name = "Name", Text = "", AutoLocalize = false, RichText = true, ZIndex = 41, FontFace = fonts.Heavy, TextSize = v26.text, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.new(0, subX, 0.5, -v26.text + 1), Size = UDim2.fromOffset(nameW, v26.text + 2), Parent = ui2})
        local sub = ui.new("TextLabel", {Name = "Sub", Text = "", RichText = true, TextSize = 12, ZIndex = 41, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.new(0, subX, 0.5, 3), Size = UDim2.fromOffset(nameW, 14), Parent = ui2})
        local miniGear = v26.miniGear
        if miniGear then
            name.Position = UDim2.new(0, subX, 0, 5)
            sub.Position = UDim2.new(0, subX, 0, 25)
            sub.Size = UDim2.fromOffset(nameW, miniGear)
            sub.TextXAlignment = Enum.TextXAlignment.Right
            sub.TextYAlignment = Enum.TextYAlignment.Center
            sub.TextSize = 13
            sub.FontFace = fonts.Bold
        end

        local newUi = ui.new
        local v121 = {Name = "Gear", AnchorPoint = if miniGear then Vector2.zero else Vector2.new(0, 0.5), Position = if miniGear then UDim2.new(0, subX, 0, 25) else UDim2.new(0, v26.gearX, 0.5, 0), Size = if miniGear then UDim2.fromOffset(nameW, miniGear) else UDim2.fromOffset(math.max(0, (v26.k - 40) - v26.gearX), v26.gear)}
        v121.Visible = 0 < v26.gear or miniGear ~= nil
        v121.ZIndex = 41
        v121[1] = (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))
        v121.Parent = ui2
        local gear = newUi("Frame", v121)
        local cells = {}

        for v124, v125 in {v26.k, v26.d, v26.a, v26.dmg} do
            local newUi2 = ui.new
            local v127 = {Text = "0", ZIndex = 41, FontFace = fonts.Display, TextSize = v26.text + 3, TextColor3 = colors.Text, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, v125, 0.5, 0)}
            local udim2FromOffset = UDim2.fromOffset
            local v129 = v124 ~= 4 and 60 or 80
            v127.Size = udim2FromOffset(v129, v26.row)
            v127.Parent = ui2
            cells[v124] = newUi2("TextLabel", v127)
        end

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 297
                  upvalues:
                    v80 (ref,  index: 1)
                    id (copy, index: 2)
                    showBans (copy, index: 3)
                ]]
                v80 = id
                showBans()
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 301
                  upvalues:
                    v80 (ref,  index: 1)
                    id (copy, index: 2)
                    showBans (copy, index: 3)
                ]]
                if v80 == id then
                    v80 = nil
                    showBans()
                end
            end
        )

        local banner = PlayerCard.Art({Name = "Banner", Scrim = "row", Strength = 0.8, ZIndex = 40, Parent = ui2, Corner = UDim.new(0, 10)})
        banner.Frame.Visible = false
        local v131 = PlayerCard.TitleLabel({Name = "Title", ZIndex = 41, AutomaticSize = Enum.AutomaticSize.X, Position = sub.Position, Size = UDim2.fromOffset(0, 14), Parent = ui2})
        ui.new("UISizeConstraint", {MaxSize = Vector2.new(math.floor(nameW * 0.6), 14), Parent = v131})
        local v132 = {gearKey = "", ban = nil, who = "", me = false, frame = ui2, stroke = stroke, stripe = stripe, img = img, device = ui3, deviceIcon = deviceIcon, name = name, sub = sub, nameW = nameW, gear = gear, cells = cells, banner = banner, title = v131, subX = subX}

        local function shiftSub()
            --[[
              name: shiftSub
              line: 313
              upvalues:
                miniGear (copy, index: 1)
                ui2 (copy, index: 2)
                v26 (ref,  index: 3)
                v131 (copy, index: 4)
                sub (copy, index: 5)
                subX (copy, index: 6)
                v132 (copy, index: 7)
            ]]
            if miniGear then
                return
            end

            local v134 = not (0 < ui2.AbsoluteSize.Y) and 1 or ui2.AbsoluteSize.Y / v26.row
            local v135 = not v131.Visible and 0 or math.ceil(v131.AbsoluteSize.X / math.max(v134, 0.01)) + 10
            sub.Position = UDim2.new(0, subX + v135, 0.5, 3)
            sub.Size = UDim2.fromOffset(math.max(0, v132.nameW - v135), 14)
        end

        v132.shiftSub = shiftSub
        v131:GetPropertyChangedSignal("AbsoluteSize"):Connect(shiftSub)
        v131:GetPropertyChangedSignal("Visible"):Connect(shiftSub)

        return v132
    end

    local function teamTribe(team)
        --[[
          name: teamTribe
          line: 329
        ]]
        local v138
        local tribe
        local v140 = {}
        local v141 = 0

        if type(team) ~= "table" or type(team.members) ~= "table" then
            v138 = {}
        else
            v138 = team.members
        end

        tribe = nil

        for _, v143 in v138 do
            local tribe2 = v143.tribe

            if type(tribe2) == "table" then
                if type(tribe2.id) ~= "number" then
                    continue
                end

                v140[tribe2.id] = (v140[tribe2.id] or 0) + 1

                if not (2 <= v140[tribe2.id]) or not (v141 < v140[tribe2.id]) then
                    continue
                end

                v141 = v140[tribe2.id]
                tribe = tribe2
            end
        end

        return tribe, v141
    end

    local v145 = {}

    state.MatchEvent:Connect(
        function(a146, a147)
            --[[
              line: 346
              upvalues:
                state (copy, index: 1)
                v145 (copy, index: 2)
            ]]
            if a146 == "MatchStart" and type(a147) == "table" then
                local holder
                local match = state.Match
                local mapId = match and match.mapId or a147.mapId or ""
                local text = tostring(mapId)

                if type(a147.holder) ~= "table" then
                    holder = false
                else
                    holder = a147.holder
                end

                v145[text] = holder
            end
        end
    )

    local v152 = false

    local function mapHolder(match)
        --[[
          name: mapHolder
          line: 354
          upvalues:
            v145 (copy, index: 1)
            a13 (copy, index: 2)
            v152 (ref,  index: 3)
        ]]
        local text = tostring((match.mapId or ""))
        local v156 = v145[text]
        if v156 ~= nil then
            return v156 or nil
        end

        local v157 = a13.Tribes and a13.Tribes.CachedTerritories()
        local map = v157 and v157.maps and v157.maps[text]
        if not map then
            if a13.Tribes and not v152 then
                v152 = true

                task.spawn(
                    function()
                        --[[
                          line: 369
                          upvalues:
                            a13 (copy, index: 1)
                            v152 (ref,  index: 2)
                        ]]
                        a13.Tribes.Territories(false)
                        v152 = false
                    end
                )
            end

            return nil
        end

        local tribe

        if map.holder then
            tribe = v157.tribes and v157.tribes[tostring(map.holder)]
        else
            tribe = nil
        end

        v145[text] = tribe or false

        return tribe
    end

    local function score(a161)
        --[[
          name: score
          line: 377
        ]]
        return ((tonumber(a161.kills) or 0) * 100) + (tonumber(a161.damage) or 0) + ((tonumber(a161.assists) or 0) * 40)
    end

    local function paintRow(a163, a164, a165: boolean, layoutOrder, a167, a168: boolean?)
        --[[
          name: paintRow
          line: 381
          upvalues:
            state (copy, index: 1)
            mod (ref,  index: 2)
            banButton (copy, index: 3)
            v26 (ref,  index: 4)
            Tribes (copy, index: 5)
            colors (copy, index: 6)
            portraits (copy, index: 7)
            ui (copy, index: 8)
            TribeEmblem (copy, index: 9)
            GunGame (copy, index: 10)
            a13 (copy, index: 11)
            RankArt (copy, index: 12)
            PlayerCard (copy, index: 13)
            weaponIcon (copy, index: 14)
        ]]
        local image
        local formattedText2
        local v171
        local v172
        local v173 = a164.id == state.MyId()
        a163.me = v173
        a163.who = tostring((a164.name or ""))

        if mod and not v173 and not a163.ban then
            a163.ban = banButton(a163, a164.id)
        end

        local v174 = if a163.ban and v26.gear == 0 then a163.nameW - 52 - 8 else a163.nameW
        a163.name.Size = UDim2.fromOffset(v174, v26.text + 2)
        a163.sub.Size = UDim2.fromOffset(v174, (v26.miniGear or 14))
        local visible = a167 ~= nil and type(a164.tribe) == "table" and a164.tribe.id == a167.id
        a163.stripe.Visible = visible

        if visible then
            a163.stripe.BackgroundColor3 = Tribes.Color(a167.color1)
        end

        local alive = a164.alive ~= false
        local v177 = a164.connected == false
        a163.frame.LayoutOrder = layoutOrder
        a163.stroke.Enabled = v173
        a163.frame.BackgroundColor3 = if v173 then colors.AccentDeep else colors.Void
        a163.frame.BackgroundTransparency = v173 and 0.4 or 0.45
        portraits.Apply(a163.img, a164, 60)

        if type(a164.device) ~= "string" then
            image = nil
        else
            image = ui.Assets.Devices[a164.device]
        end

        a163.device.Visible = image ~= nil

        if image then
            a163.deviceIcon.Image = image
        end

        local setTint = portraits.SetTint
        local img = a163.img
        local color3 = if alive then Color3.new(1, 1, 1) else Color3.fromRGB(110, 110, 120)
        local v181 = alive and 0 or 0.35
        setTint(img, color3, v181)
        local formattedText3 = ""

        if type(a164.tribe) == "table" and type(a164.tribe.tag) == "string" then
            formattedText3 = string.format("<font color=\"#%s\">%s</font> ", TribeEmblem.TagColor(a164.tribe.color1):ToHex(), TribeEmblem.Tag(a164.tribe.tag))
        end

        if not a168 or not v26.miniGear then
            formattedText2 = ""
        else
            local stringFormat = string.format
            local v184 = if layoutOrder == 1 then colors.Gold else colors.TextDim
            formattedText2 = stringFormat("<font color=\"#%s\">%s</font>  ", v184:ToHex(), GunGame.Ordinal(layoutOrder))
        end

        local name = a163.name
        local text = tostring((a164.name or "?"))

        if v173 then
            v171 = "  " .. a13.Loc.T("(you)")
        else
            v171 = ""
        end

        name.Text = formattedText2 .. formattedText3 .. text .. v171
        local name2 = a163.name

        if v177 then
            v172 = colors.TextMuted
        else
            v172 = if alive then colors.Text else colors.TextDim
        end

        name2.TextColor3 = v172
        local rankOf = RankArt.Ranks.RankOf
        local number = tonumber(a164.trophies) or 0
        local v190 = rankOf(number)
        local formattedText4 = string.format("<font color=\"#%s\">%s</font>", RankArt.Color(v190):ToHex(), RankArt.Ranks.Get(v190).name)

        if v26.miniGear then
            local rich = a13.Loc.Rich
            local sub = a163.sub
            local v194 = if a168 then `Lv {tonumber(a164.level) or 1}` else `Lv {tonumber(a164.level) or 1}  ·  ` .. formattedText4
            rich(sub, v194)
        elseif a168 then
            local stringFormat = string.format
            local v196 = if layoutOrder == 1 then colors.Gold else colors.Text
            v190 = stringFormat("<font color=\"#%s\">%s</font>", v196:ToHex(), GunGame.Ordinal(layoutOrder))
            local rich = a13.Loc.Rich
            local sub = a163.sub
            local formattedText = `  ·  Lv {tonumber(a164.level) or 1}`
            rich(sub, v190 .. formattedText .. (v177 and "  ·  left the match" or alive and "" or "  ·  respawning"))
        else
            local rich = a13.Loc.Rich
            local sub = a163.sub
            local formattedText = `Lv {tonumber(a164.level) or 1}  ·  `
            rich(sub, formattedText .. formattedText4 .. (v177 and "  ·  left the match"
                or alive and ""
                or "  ·  eliminated"))
        end

        local v203 = PlayerCard.BannerOf(a164)
        a163.banner.Frame.Visible = v203 ~= PlayerCard.DEFAULT_BANNER

        if a163.banner.Frame.Visible then
            a163.banner:Set(v203)
        end

        if v26.miniGear then
            a163.title.Visible = false
        else
            PlayerCard.SetTitle(a163.title, PlayerCard.TitleOf(a164))
            a163.title.Position = UDim2.new(0, a163.subX, 0.5, 3)
        end

        a163.shiftSub()
        local v204 = {tonumber(a164.kills) or 0, tonumber(a164.deaths) or 0, tonumber(a164.assists) or 0, tonumber(a164.damage)
            or 0}

        for v205, cell in a163.cells do
            local v207
            cell.Text = if v205 == 4 then ui.FormatCompact(v204[v205]) else tostring(v204[v205])

            if v205 == 1 and 0 < v204[1] then
                local v208 = if a165 then colors.Ally else colors.Enemy
                v207 = v208:Lerp(colors.Text, 0.35)
            else
                v207 = if alive then colors.Text else colors.TextDim
            end

            cell.TextColor3 = v207
        end

        if a168 then
            local v209
            local clampedValue = math.clamp((tonumber(a164.step) or 1), 1, GunGame.Steps())
            a163.cells[3].Text = string.format("%d/%d", clampedValue, GunGame.Steps())
            local cell = a163.cells[3]

            if GunGame.Steps() <= clampedValue then
                v209 = colors.Gold
            else
                v209 = if alive then colors.Text else colors.TextDim
            end

            cell.TextColor3 = v209
        end

        local v212 = if 0 < v26.gear then v26.gear else v26.miniGear or 0

        if 0 < v212 then
            local v213
            local armor

            if type(a164.loadout) ~= "table" or type(a164.loadout.items) ~= "table" then
                v213 = {}
            else
                v213 = a164.loadout.items
            end

            if type(a164.loadout) ~= "table" or type(a164.loadout.armor) ~= "string" then
                armor = nil
            else
                armor = a164.loadout.armor
            end

            local gearKey = table.concat(v213, ",") .. "|" .. tostring(armor)

            if gearKey ~= a163.gearKey then
                a163.gearKey = gearKey

                for _, child in a163.gear:GetChildren() do
                    if child:IsA("GuiObject") then
                        child:Destroy()
                    end
                end

                local values = table.clone(v213)

                if armor then
                    table.insert(values, armor)
                end

                for layoutOrder2, value in values do
                    if 6 < layoutOrder2 then
                        break
                    end

                    local newUi = ui.new
                    local v222 = {Name = "G" .. layoutOrder2, Size = UDim2.fromOffset(v212, v212), LayoutOrder = layoutOrder2, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.5, ZIndex = 41}
                    local corner = ui.Corner
                    local v224 = not (v212 < 30) and 8 or 6
                    v222[1] = (corner(v224))
                    v222.Parent = a163.gear
                    local parent = newUi("Frame", v222)
                    local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 42, Size = UDim2.fromScale(1, 1), Parent = parent})
                    weaponIcon.Set(ui2, value, {glow = false})
                end
            end
        end
    end

    local function paintFfa(match)
        --[[
          name: paintFfa
          line: 485
          upvalues:
            parent2 (copy, index: 1)
            parent (copy, index: 2)
            colors (copy, index: 3)
            v46 (copy, index: 4)
            a13 (copy, index: 5)
            GunGame (copy, index: 6)
            state (copy, index: 7)
            v47 (copy, index: 8)
            makeRow (copy, index: 9)
            paintRow (copy, index: 10)
            showBans (copy, index: 11)
        ]]
        parent2.Visible = false

        if const uiStroke = parent:FindFirstChildOfClass("UIStroke") then
            uiStroke.Color = colors.Stroke
            uiStroke.Transparency = 0.85
        end

        v46[2].frame.Visible = false
        local v230 = v46[1]
        v230.frame.Visible = true
        v230.bar.BackgroundColor3 = colors.Gold
        v230.crestHolder.Visible = false
        v230.chip.Visible = false
        v230.title.Text = a13.Loc.T("GUN GAME  ·  FREE FOR ALL")
        v230.title.TextColor3 = colors.Text
        v230.scorePill.BackgroundColor3 = colors.Gold
        v230.score.Text = string.format("%d WEAPONS", GunGame.Steps())
        v230.caps[3].Text = "STEP"
        local v231 = {}
        local v232 = state.MyId()

        for layoutOrder, v234 in GunGame.Standings(state.AllMembers(match)) do
            if type(v234) == "table" then
                local v235

                if type(v234.id) ~= "string" then
                    continue
                end

                v231[v234.id] = true

                if const v236 = v47[v234.id] then
                    v235 = v236
                else
                    v235 = makeRow(v234.id)
                    v47[v234.id] = v235
                end

                v235.frame.Parent = v230.list
                paintRow(v235, v234, v234.id == v232, layoutOrder, nil, true)
            end
        end

        for v237, v238 in v47 do
            if not v231[v237] then
                v238.frame:Destroy()
                v47[v237] = nil
            end
        end

        showBans()
    end

    local function paint()
        --[[
          name: paint
          line: 526
          upvalues:
            state (copy, index: 1)
            paintFfa (copy, index: 2)
            v46 (copy, index: 3)
            teamTribe (copy, index: 4)
            parent2 (copy, index: 5)
            parent (copy, index: 6)
            colors (copy, index: 7)
            v30 (copy, index: 8)
            v42 (copy, index: 9)
            TribeEmblem (copy, index: 10)
            v29 (copy, index: 11)
            Tribes (copy, index: 12)
            mapHolder (copy, index: 13)
            parent4 (copy, index: 14)
            a13 (copy, index: 15)
            v47 (copy, index: 16)
            makeRow (copy, index: 17)
            paintRow (copy, index: 18)
            showBans (copy, index: 19)
        ]]
        local compare = function(left, right)
            --[[
              line: 601
            ]]
            local v243 = ((tonumber(left.kills) or 0) * 100) + (tonumber(left.damage) or 0) + (tonumber(left.assists)
                or 0) * 40
            local v244 = ((tonumber(right.kills) or 0) * 100) + (tonumber(right.damage) or 0) + (tonumber(right.assists)
                or 0) * 40

            if v243 == v244 then
                return tostring(left.name) < tostring(right.name)
            end

            return v244 < v243
        end

        local match = state.Match

        if not match or type(match.teams) ~= "table" then
            return
        end

        local v246

        if state.IsFfa(match) then
            paintFfa(match)
            return
        end

        v46[2].frame.Visible = true
        v46[1].caps[3].Text = "A"
        v46[2].caps[3].Text = "A"
        local v247 = state.MyTeam()
        local v248 = {}

        if v247 ~= 1 then
            v246 = 1
        else
            v246 = 2
        end

        v248[1], v248[2] = v247, v246
        local v249 = {}
        local v250 = {}
        local v251 = {{}, {}}

        for v252, teamKey in v248 do
            local tribe, n = teamTribe(match.teams[teamKey])
            v250[v252] = tribe and {tribe = tribe, n = n} or nil
            local v256 = match.teams[teamKey] and match.teams[teamKey].members or {}

            for _, v258 in v256 do
                if type(v258.tribe) == "table" and type(v258.tribe.id) == "number" then
                    v251[v252][v258.tribe.id] = true
                end
            end
        end

        local visible = v250[1] ~= nil and v250[2] ~= nil and v250[1].tribe.id ~= v250[2].tribe.id
        parent2.Visible = visible
        parent:FindFirstChildOfClass("UIStroke").Color = if visible then Color3.fromRGB(255, 196, 80) else colors.Stroke
        parent:FindFirstChildOfClass("UIStroke").Transparency = visible and 0.45 or 0.85

        if visible then
            for index = 1, 2 do
                local tribe = v250[index].tribe
                v30[index]:Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                v42[index].Text = TribeEmblem.Tag(tribe.tag)
            end

            v29.Color = ColorSequence.new(Tribes.Color(v250[1].tribe.color1):Lerp(colors.Panel, 0.55), Tribes.Color(v250[2].tribe.color1):Lerp(colors.Panel, 0.55))
            local uppercaseText = string.upper((tostring(match.mapName or "this map")))
            local v263 = mapHolder(match)

            if v263 and (v263.id == v250[1].tribe.id or v263.id == v250[2].tribe.id) then
                parent4.Text = `{TribeEmblem.Tag(v263.tag)} DEFENDS {uppercaseText}`
            elseif v263 then
                parent4.Text = `{uppercaseText}  ·  HELD BY {(TribeEmblem.Tag(v263.tag))}`
            else
                parent4.Text = `GLORY DECIDES WHO HOLDS {uppercaseText}`
            end
        end

        for v264, teamKey in v248 do
            local team = match.teams[teamKey]
            local v267 = v46[v264]
            local v268 = teamKey == v247
            local v269 = if v268 then colors.Ally else colors.Enemy
            local v270 = v250[v264]
            v267.bar.BackgroundColor3 = v269
            v267.scorePill.BackgroundColor3 = v269
            local score = v267.score
            local score2 = team and team.score or 0
            score.Text = tostring(score2)
            v267.crestHolder.Visible = v270 ~= nil

            if v270 then
                local tribe = v270.tribe
                v267.crest:Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                v267.title.Text = string.format("<font color=\"#%s\">%s</font>  %s", TribeEmblem.TagColor(tribe.color1):ToHex(), TribeEmblem.Tag(tribe.tag), string.upper((tostring(tribe.name
                    or ""))))
                v267.title.TextColor3 = colors.Text
                local v274 = v251[3 - v264][tribe.id] == true
                v267.chip.Visible = true
                v267.chipText.Text = v274 and "SPLIT  ·  NO GLORY"
                    or string.format("×%s GLORY", (tostring(Tribes.STACK_MULT[math.clamp(v270.n, 1, 3)])))
                v267.chipText.TextColor3 = if v274 then colors.TextDim else Color3.fromRGB(255, 196, 80)
                v267.chip.BackgroundTransparency = v274 and 0.9 or 0.82
            else
                local title = v267.title
                local t = a13.Loc.T
                local stringUpper = string.upper
                local v278 = team and team.name or v268 and "Your team" or "Enemies"
                title.Text = t(stringUpper((tostring(v278))))
                v267.title.TextColor3 = v269:Lerp(colors.Text, 0.25)
                v267.chip.Visible = false
            end

            v270 = table.clone
            local v279 = team and team.members or {}
            v270 = v270(v279)
            table.sort(v270, compare)
            local v280

            for layoutOrder, v282 in v270 do
                if type(v282) == "table" then
                    if type(v282.id) ~= "string" then
                        continue
                    end

                    local v283
                    v249[v282.id] = true
                    v280 = v47[v282.id]

                    if v280 then
                        v283 = v280
                    else
                        v283 = makeRow(v282.id)
                        v47[v282.id] = v283
                    end

                    v283.frame.Parent = v267.list
                    local v284 = if v250[v264] then v250[v264].tribe else nil
                    paintRow(v283, v282, v268, layoutOrder, v284)
                end
            end
        end

        for v285, v286 in v47 do
            if not v249[v285] then
                v286.frame:Destroy()
                v47[v285] = nil
            end
        end

        showBans()
    end

    local function layout()
        --[[
          name: layout
          line: 630
          upvalues:
            ui (copy, index: 1)
            v12 (copy, index: 2)
            v11 (copy, index: 3)
            v26 (ref,  index: 4)
            v47 (copy, index: 5)
            parent (copy, index: 6)
            parent2 (copy, index: 7)
            parent3 (copy, index: 8)
            parent4 (copy, index: 9)
            placeColumns (copy, index: 10)
        ]]
        local v288 = if ui.Compact then v12 else v11

        if v288 ~= v26 then
            v26 = v288

            for v289, v290 in v47 do
                v290.frame:Destroy()
                v47[v289] = nil
            end
        end

        local v291 = ui.CanvasSize()
        parent.Size = UDim2.fromOffset(math.clamp(v291.X - 24, math.min(v26.width, 240), v26.width), 0)
        local compact = ui.Compact

        if const uiPadding = parent:FindFirstChildOfClass("UIPadding") then
            local newUDim = UDim.new
            local v295 = compact and 10 or 14
            uiPadding.PaddingTop = newUDim(0, v295)
            newUDim = UDim.new
            local v296 = compact and 10 or 16
            uiPadding.PaddingBottom = newUDim(0, v296)
        end

        if const uiListLayout = parent:FindFirstChildOfClass("UIListLayout") then
            local newUDim = UDim.new
            local v299 = compact and 6 or 10
            uiListLayout.Padding = newUDim(0, v299)
        end

        local newUDim2 = UDim2.new
        local v301 = compact and 50 or 60
        parent2.Size = newUDim2(1, 0, 0, v301)
        newUDim2 = UDim2.new
        local v302 = compact and 4 or 8
        parent3.Position = newUDim2(0.5, 0, 0, v302)
        newUDim2 = UDim2.new
        local v303 = compact and 30 or 36
        parent4.Position = newUDim2(0.5, 0, 0, v303)
        placeColumns()
    end

    local function allowed()
        --[[
          name: allowed
          line: 659
          upvalues:
            state (copy, index: 1)
            localPlayer (copy, index: 2)
            menuManager (copy, index: 3)
        ]]
        return state.SeesMatch()
            and state.Phase() ~= "MatchEnd"
            and localPlayer:GetAttribute("ReplayPlaying") ~= true
            and menuManager.Current() == nil
    end

    local cursor = false

    update = function()
        --[[
          name: update
          line: 666
          upvalues:
            v77 (ref,  index: 1)
            v75 (ref,  index: 2)
            v76 (ref,  index: 3)
            state (copy, index: 4)
            localPlayer (copy, index: 5)
            menuManager (copy, index: 6)
            parent (copy, index: 7)
            layout (copy, index: 8)
            paint (copy, index: 9)
            ui (copy, index: 10)
            askMod (copy, index: 11)
            v80 (ref,  index: 12)
            mod (ref,  index: 13)
            cursor (ref,  index: 14)
            showBans (copy, index: 15)
            ui2 (copy, index: 16)
        ]]
        local v306

        if v77 == nil then
            v306 = v75 or v76
        else
            v306 = v77
        end

        local v307 = v306
            and (v77 == true
                or state.SeesMatch()
                    and state.Phase() ~= "MatchEnd"
                    and localPlayer:GetAttribute("ReplayPlaying") ~= true
                    and menuManager.Current() == nil)
        if not v307 then
            local v308 = state.SeesMatch()
                and state.Phase() ~= "MatchEnd"
                and localPlayer:GetAttribute("ReplayPlaying") ~= true
                and menuManager.Current() == nil
            v76 = if v308 then v76 else false
        end

        if v307 and not parent.Visible then
            layout()
            paint()
            parent.Visible = true
            ui.Pop(parent, 0.97)
        elseif v307 then
            paint()
        else
            parent.Visible = false
        end

        if parent.Visible then
            askMod()
        else
            v80 = nil
        end

        local v309 = parent.Visible and mod and not v76 and not ui.Gamepad

        if v309 ~= cursor then
            cursor = v309

            if v309 then
                menuManager.PushMouse("TabListMod")
            else
                menuManager.PopMouse("TabListMod")
            end
        end

        showBans()
        ui2.ZIndex = mod and 39 or 45
        local visible = parent.Visible and v76
        ui2.Visible = visible

        if ui2.Visible then
            task.defer(
                function()
                    --[[
                      line: 703
                      upvalues:
                        ui (copy, index: 1)
                        ui2 (copy, index: 2)
                        parent (copy, index: 3)
                    ]]
                    local v311 = math.max(ui.Scale, 0.01)
                    ui2.Position = parent.Position
                    ui2.Size = UDim2.fromOffset(parent.AbsoluteSize.X / v311, parent.AbsoluteSize.Y / v311)
                end
            )
        end
    end

    child.OnInput(
        "Began",
        function(a312, a313)
            --[[
              line: 711
              upvalues:
                userInputService (copy, index: 1)
                child (copy, index: 2)
                state (copy, index: 3)
                v75 (ref,  index: 4)
                update (ref,  index: 5)
            ]]
            local v314, v315 = false, false

            if userInputService:GetFocusedTextBox() then
                return
            end

            if child.ActionOf(a312) == "Scoreboard" then
                if a313 then
                    v314 = true
                else
                    v315 = true
                end
            else
                v314 = true
            end

            if v314 and child.IsPad(a312, "Scoreboard") and state.SeesMatch() and not child.PadBlocked() then
                v315 = true
            end

            if v315 then
                v75 = true
                update()
            end
        end
    )

    child.OnInput(
        "Ended",
        function(a316)
            --[[
              line: 722
              upvalues:
                child (copy, index: 1)
                v75 (ref,  index: 2)
                update (ref,  index: 3)
            ]]
            if child.ActionOf(a316) == "Scoreboard" or child.IsPad(a316, "Scoreboard") then
                v75 = false
                update()
            end
        end
    )

    local function hookScoreboard()
        --[[
          name: hookScoreboard
          line: 729
          upvalues:
            a13 (copy, index: 1)
            ui (copy, index: 2)
            v76 (ref,  index: 3)
            update (ref,  index: 4)
        ]]
        local scoreboard = a13.Scoreboard

        if not scoreboard or scoreboard:FindFirstChild("TabListOpen") then
            return
        end

        local ui2 = ui.new("TextButton", {Name = "TabListOpen", Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 30, Size = UDim2.fromScale(1, 1), Parent = scoreboard})

        ui2.Activated:Connect(
            function()
                --[[
                  line: 735
                  upvalues:
                    v76 (ref, index: 1)
                    update (ref, index: 2)
                ]]
                v76 = not v76
                update()
            end
        )
    end

    hookScoreboard()

    ui2.Activated:Connect(
        function()
            --[[
              line: 741
              upvalues:
                v76 (ref, index: 1)
                update (ref, index: 2)
            ]]
            if v76 then
                v76 = false
                update()
            end
        end
    )

    state.MatchChanged:Connect(
        function()
            --[[
              line: 748
              upvalues:
                hookScoreboard (copy, index: 1)
                parent (copy, index: 2)
                v75 (ref,  index: 3)
                v76 (ref,  index: 4)
                update (ref,  index: 5)
            ]]
            hookScoreboard()

            if parent.Visible or v75 or v76 then
                update()
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 754
              upvalues:
                v75 (ref, index: 1)
                v76 (ref, index: 2)
                update (ref, index: 3)
            ]]
            v75 = false
            v76 = false
            update()
        end
    )

    state.WatchChanged:Connect(
        function()
            --[[
              line: 758
              upvalues:
                v75 (ref, index: 1)
                v76 (ref, index: 2)
                update (ref, index: 3)
            ]]
            v75 = false
            v76 = false
            update()
        end
    )

    menuManager.Changed:Connect(
        function()
            --[[
              line: 762
              upvalues:
                update (ref, index: 1)
            ]]
            update()
        end
    )
    localPlayer:GetAttributeChangedSignal("ReplayPlaying"):Connect(update)

    ui.OnResize(
        function()
            --[[
              line: 766
              upvalues:
                parent (copy, index: 1)
                layout (copy, index: 2)
            ]]
            if parent.Visible then
                layout()
            end
        end
    )

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 771
              upvalues:
                parent (copy, index: 1)
                layout (copy, index: 2)
                paint (copy, index: 3)
            ]]
            if parent.Visible then
                layout()
                paint()
            end
        end
    )

    layout()

    a13.Debug.tablist = function(a320, a321, key)
        --[[
          line: 779
          upvalues:
            v77 (ref,  index: 1)
            mod (ref,  index: 2)
            timestamp (ref,  index: 3)
            v47 (copy, index: 4)
            v81 (ref,  index: 5)
            a13 (copy, index: 6)
            v80 (ref,  index: 7)
            update (ref,  index: 8)
            parent (copy, index: 9)
            cursor (ref,  index: 10)
        ]]
        if a321 ~= nil then
            if a321 == "mod" then
                mod = key == true

                if mod then
                    timestamp = -math.huge
                else
                    timestamp = os.clock()
                end
            elseif a321 == "ban" and type(key) == "string" then
                local v323 = v47[key]

                if not v81 and v323 and mod then
                    v81 = true

                    task.spawn(
                        function()
                            --[[
                              line: 199
                              upvalues:
                                a13 (copy, index: 1)
                                key (copy, index: 2)
                                v323 (copy, index: 3)
                                v81 (ref,  index: 4)
                            ]]
                            local v324, v325, v326 = a13.Remotes.Invoke("ModAction", "RowBan", key, v323.who)
                            v81 = false

                            if not v324 then
                                a13.Toast("Couldn't reach the server. Try again.", "error")
                                return
                            end

                            if v325 ~= true and type(v326) == "string" and v326 ~= "" then
                                a13.Toast(v326, "error")
                            end
                        end
                    )
                end
            elseif a321 == "hover" then
                if type(key) ~= "string" then
                    v80 = nil
                else
                    v80 = key
                end
            end
        else
            v77 = if a320 ~= nil then a320 == true and true or false else nil
        end

        update()
        local bans = {}

        for v328, v329 in v47 do
            if v329.ban then
                bans[v328] = v329.ban.Visible
            end
        end

        return {visible = parent.Visible, rows = #parent:GetDescendants(), mod = mod, bans = bans, cursor = cursor}
    end
end

return v10