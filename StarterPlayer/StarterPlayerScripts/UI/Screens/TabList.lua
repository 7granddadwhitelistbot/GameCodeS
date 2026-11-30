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
    local v45 = {}
    local v46 = {}

    local function makeBlock(a48: number)
        --[[
          name: makeBlock
          line: 121
          upvalues:
            ui (copy, index: 1)
            parent (copy, index: 2)
            colors (copy, index: 3)
            TribeEmblem (copy, index: 4)
            fonts (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local ui2 = ui.new("Frame", {Name = "Team" .. a48, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = a48 + 1, ZIndex = 40, (ui.List(Enum.FillDirection.Vertical, 6)), Parent = parent})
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

        for v61, v62 in {"K", "D", "A", "DMG"} do
            local newUi = ui.new
            local v64 = {TextSize = 13, ZIndex = 40, Name = v62, Text = v62, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0)}
            local udim2FromOffset = UDim2.fromOffset
            local v66 = v61 ~= 4 and 60 or 80
            v64.Size = udim2FromOffset(v66, 16)
            v64.Parent = parent2
            caps[v61] = newUi("TextLabel", v64)
        end

        local list = ui.new("Frame", {Name = "Rows", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1, ZIndex = 40, (ui.List(Enum.FillDirection.Vertical, 6)), Parent = ui2})

        return {frame = ui2, bar = bar, crest = crest, crestHolder = ui3, title = title, score = score, scorePill = ui4, chip = ui5, chipText = chipText, caps = caps, list = list}
    end

    v45[1] = makeBlock(1)
    v45[2] = makeBlock(2)

    local function placeColumns()
        --[[
          name: placeColumns
          line: 149
          upvalues:
            v26 (ref,  index: 1)
            v45 (copy, index: 2)
        ]]
        local v69 = {v26.k, v26.d, v26.a, v26.dmg}

        for _, v71 in v45 do
            for v72, cap in v71.caps do
                cap.Position = UDim2.new(0, v69[v72], 0.5, 0)
            end
        end
    end

    local v74 = false
    local v75 = false
    local v76 = nil
    local mod = false
    local timestamp = -math.huge
    local v79 = nil
    local v80 = false
    local update = nil

    local function showBans()
        --[[
          name: showBans
          line: 168
          upvalues:
            v46 (copy, index: 1)
            mod (ref,  index: 2)
            v75 (ref,  index: 3)
            v79 (ref,  index: 4)
        ]]
        for v83, v84 in v46 do
            if v84.ban then
                local ban = v84.ban
                ban.Visible = mod and not v84.me and (v75 or v79 == v83)
            end
        end
    end

    local function askMod()
        --[[
          name: askMod
          line: 175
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
                  line: 180
                  upvalues:
                    a13 (copy, index: 1)
                    mod (ref,  index: 2)
                    parent (copy, index: 3)
                    update (ref,  index: 4)
                ]]
                local v87, v88 = a13.Remotes.Invoke("ModAction", "IsMod")

                if v87 and v88 == true and not mod then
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
          line: 190
          upvalues:
            v46 (copy, index: 1)
            v80 (ref,  index: 2)
            mod (ref,  index: 3)
            a13 (copy, index: 4)
        ]]
        local v91 = v46[key]

        if v80 or not v91 or not mod then
            return
        end

        v80 = true

        task.spawn(
            function()
                --[[
                  line: 196
                  upvalues:
                    a13 (copy, index: 1)
                    key (copy, index: 2)
                    v91 (copy, index: 3)
                    v80 (ref,  index: 4)
                ]]
                local v92, v93, v94 = a13.Remotes.Invoke("ModAction", "RowBan", key, v91.who)
                v80 = false

                if not v92 then
                    a13.Toast("Couldn't reach the server. Try again.", "error")
                    return
                end

                if v93 ~= true and type(v94) == "string" and v94 ~= "" then
                    a13.Toast(v94, "error")
                end
            end
        )
    end

    local function banButton(a96, id)
        --[[
          name: banButton
          line: 206
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            colors (copy, index: 3)
            v26 (ref,  index: 4)
            theme (copy, index: 5)
            v46 (copy, index: 6)
            v80 (ref,  index: 7)
            mod (ref,  index: 8)
            a13 (copy, index: 9)
        ]]
        local ui2 = ui.new("TextButton", {Name = "Ban", Text = "BAN", AutoLocalize = false, FontFace = fonts.Heavy, TextSize = 13, TextColor3 = colors.Text, BackgroundColor3 = colors.Danger, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, v26.k - 36, 0.5, 0), Size = UDim2.fromOffset(52, 26), Selectable = false, Visible = false, ZIndex = 46, (ui.Corner(theme.Radius.Pill)), Parent = a96.frame})

        ui2.Activated:Connect(
            function()
                --[[
                  line: 224
                  upvalues:
                    id (copy, index: 1)
                    v46 (copy, index: 2)
                    v80 (ref,  index: 3)
                    mod (ref,  index: 4)
                    a13 (copy, index: 5)
                ]]
                local id2 = id
                local v100 = v46[id2]

                if not v80 and v100 and mod then
                    v80 = true

                    task.spawn(
                        function()
                            --[[
                              line: 196
                              upvalues:
                                a13 (copy, index: 1)
                                id2 (copy, index: 2)
                                v100 (copy, index: 3)
                                v80 (ref,  index: 4)
                            ]]
                            local v101, v102, v103 = a13.Remotes.Invoke("ModAction", "RowBan", id2, v100.who)
                            v80 = false

                            if not v101 then
                                a13.Toast("Couldn't reach the server. Try again.", "error")
                                return
                            end

                            if v102 ~= true and type(v103) == "string" and v103 ~= "" then
                                a13.Toast(v103, "error")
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
          line: 230
          upvalues:
            ui (copy, index: 1)
            v26 (ref,  index: 2)
            colors (copy, index: 3)
            v45 (copy, index: 4)
            theme (copy, index: 5)
            fonts (copy, index: 6)
            textColor3 (copy, index: 7)
            v79 (ref,  index: 8)
            showBans (copy, index: 9)
        ]]
        local v106
        local ui2 = ui.new("Frame", {Name = "R_" .. id, Size = UDim2.new(1, 0, 0, v26.row), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = 40, (ui.Corner(10)), Parent = v45[1].list})
        local stroke = ui.Stroke(colors.Accent, 2, 0)
        stroke.Enabled = false
        stroke.Parent = ui2
        local stripe = ui.new("Frame", {Name = "Tribe", Position = UDim2.fromOffset(0, 8), Size = UDim2.new(0, 3, 1, -16), BackgroundColor3 = colors.Text, Visible = false, ZIndex = 42, (ui.Corner(2)), Parent = ui2})
        local img = ui.new("ImageLabel", {Name = "Img", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(v26.portrait, v26.portrait), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, ZIndex = 41, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local v111 = math.max(18, (math.floor(v26.portrait * 0.5)))
        local ui3 = ui.new("Frame", {Name = "Device", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(0, (6 + v26.portrait) + 3, 0.5, (v26.portrait / 2) + 2), Size = UDim2.fromOffset(v111, v111), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.15, Visible = false, ZIndex = 43, (ui.Corner(UDim.new(0.5, 0))), Parent = ui2})
        local deviceIcon = ui.new("ImageLabel", {Name = "Icon", BackgroundTransparency = 1, ZIndex = 44, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.74, 0.74), ImageColor3 = colors.Text, Parent = ui3})
        local v114 = v26.portrait + 14

        if not (0 < v26.gear) then
            v106 = v26.k - 40
        else
            v106 = v26.gearX
        end

        local nameW = v106 - v114 - 10
        local name = ui.new("TextLabel", {Name = "Name", Text = "", AutoLocalize = false, RichText = true, ZIndex = 41, FontFace = fonts.Heavy, TextSize = v26.text, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.new(0, v114, 0.5, -v26.text + 1), Size = UDim2.fromOffset(nameW, v26.text + 2), Parent = ui2})
        local sub = ui.new("TextLabel", {Name = "Sub", Text = "", RichText = true, TextSize = 12, ZIndex = 41, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.new(0, v114, 0.5, 3), Size = UDim2.fromOffset(nameW, 14), Parent = ui2})
        local miniGear = v26.miniGear
        if miniGear then
            name.Position = UDim2.new(0, v114, 0, 5)
            sub.Visible = false
        end

        local newUi = ui.new
        local v120 = {Name = "Gear", AnchorPoint = if miniGear then Vector2.zero else Vector2.new(0, 0.5), Position = if miniGear then UDim2.new(0, v114, 0, 25) else UDim2.new(0, v26.gearX, 0.5, 0), Size = if miniGear then UDim2.fromOffset(nameW, miniGear) else UDim2.fromOffset(math.max(0, (v26.k - 40) - v26.gearX), v26.gear)}
        v120.Visible = 0 < v26.gear or miniGear ~= nil
        v120.ZIndex = 41
        v120[1] = (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))
        v120.Parent = ui2
        local gear = newUi("Frame", v120)
        local cells = {}

        for v123, v124 in {v26.k, v26.d, v26.a, v26.dmg} do
            local newUi2 = ui.new
            local v126 = {Text = "0", ZIndex = 41, FontFace = fonts.Display, TextSize = v26.text + 3, TextColor3 = colors.Text, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, v124, 0.5, 0)}
            local udim2FromOffset = UDim2.fromOffset
            local v128 = v123 ~= 4 and 60 or 80
            v126.Size = udim2FromOffset(v128, v26.row)
            v126.Parent = ui2
            cells[v123] = newUi2("TextLabel", v126)
        end

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 288
                  upvalues:
                    v79 (ref,  index: 1)
                    id (copy, index: 2)
                    showBans (copy, index: 3)
                ]]
                v79 = id
                showBans()
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 292
                  upvalues:
                    v79 (ref,  index: 1)
                    id (copy, index: 2)
                    showBans (copy, index: 3)
                ]]
                if v79 == id then
                    v79 = nil
                    showBans()
                end
            end
        )

        return {gearKey = "", ban = nil, who = "", me = false, frame = ui2, stroke = stroke, stripe = stripe, img = img, device = ui3, deviceIcon = deviceIcon, name = name, sub = sub, nameW = nameW, gear = gear, cells = cells}
    end

    local function teamTribe(team)
        --[[
          name: teamTribe
          line: 302
        ]]
        local v131
        local tribe
        local v133 = {}
        local v134 = 0

        if type(team) ~= "table" or type(team.members) ~= "table" then
            v131 = {}
        else
            v131 = team.members
        end

        tribe = nil

        for _, v136 in v131 do
            local tribe2 = v136.tribe

            if type(tribe2) == "table" then
                if type(tribe2.id) ~= "number" then
                    continue
                end

                v133[tribe2.id] = (v133[tribe2.id] or 0) + 1

                if not (2 <= v133[tribe2.id]) or not (v134 < v133[tribe2.id]) then
                    continue
                end

                v134 = v133[tribe2.id]
                tribe = tribe2
            end
        end

        return tribe, v134
    end

    local v138 = {}

    state.MatchEvent:Connect(
        function(a139, a140)
            --[[
              line: 319
              upvalues:
                state (copy, index: 1)
                v138 (copy, index: 2)
            ]]
            if a139 == "MatchStart" and type(a140) == "table" then
                local holder
                local match = state.Match
                local mapId = match and match.mapId or a140.mapId or ""
                local text = tostring(mapId)

                if type(a140.holder) ~= "table" then
                    holder = false
                else
                    holder = a140.holder
                end

                v138[text] = holder
            end
        end
    )

    local v145 = false

    local function mapHolder(match)
        --[[
          name: mapHolder
          line: 327
          upvalues:
            v138 (copy, index: 1)
            a13 (copy, index: 2)
            v145 (ref,  index: 3)
        ]]
        local text = tostring((match.mapId or ""))
        local v149 = v138[text]
        if v149 ~= nil then
            return v149 or nil
        end

        local v150 = a13.Tribes and a13.Tribes.CachedTerritories()
        local map = v150 and v150.maps and v150.maps[text]
        if not map then
            if a13.Tribes and not v145 then
                v145 = true

                task.spawn(
                    function()
                        --[[
                          line: 342
                          upvalues:
                            a13 (copy, index: 1)
                            v145 (ref,  index: 2)
                        ]]
                        a13.Tribes.Territories(false)
                        v145 = false
                    end
                )
            end

            return nil
        end

        local tribe

        if map.holder then
            tribe = v150.tribes and v150.tribes[tostring(map.holder)]
        else
            tribe = nil
        end

        v138[text] = tribe or false

        return tribe
    end

    local function score(a154)
        --[[
          name: score
          line: 350
        ]]
        return ((tonumber(a154.kills) or 0) * 100) + (tonumber(a154.damage) or 0) + ((tonumber(a154.assists) or 0) * 40)
    end

    local function paintRow(a156, a157, a158: boolean, layoutOrder, a160, a161: boolean?)
        --[[
          name: paintRow
          line: 354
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
            weaponIcon (copy, index: 13)
        ]]
        local image
        local formattedText2
        local v164
        local v165
        local v166 = a157.id == state.MyId()
        a156.me = v166
        a156.who = tostring((a157.name or ""))

        if mod and not v166 and not a156.ban then
            a156.ban = banButton(a156, a157.id)
        end

        local v167 = if a156.ban and v26.gear == 0 then a156.nameW - 52 - 8 else a156.nameW
        a156.name.Size = UDim2.fromOffset(v167, v26.text + 2)
        a156.sub.Size = UDim2.fromOffset(v167, 14)
        local visible = a160 ~= nil and type(a157.tribe) == "table" and a157.tribe.id == a160.id
        a156.stripe.Visible = visible

        if visible then
            a156.stripe.BackgroundColor3 = Tribes.Color(a160.color1)
        end

        local alive = a157.alive ~= false
        local v170 = a157.connected == false
        a156.frame.LayoutOrder = layoutOrder
        a156.stroke.Enabled = v166
        a156.frame.BackgroundColor3 = if v166 then colors.AccentDeep else colors.Void
        a156.frame.BackgroundTransparency = v166 and 0.4 or 0.45
        portraits.Apply(a156.img, a157, 60)

        if type(a157.device) ~= "string" then
            image = nil
        else
            image = ui.Assets.Devices[a157.device]
        end

        a156.device.Visible = image ~= nil

        if image then
            a156.deviceIcon.Image = image
        end

        local setTint = portraits.SetTint
        local img = a156.img
        local color3 = if alive then Color3.new(1, 1, 1) else Color3.fromRGB(110, 110, 120)
        local v174 = alive and 0 or 0.35
        setTint(img, color3, v174)
        local formattedText3 = ""

        if type(a157.tribe) == "table" and type(a157.tribe.tag) == "string" then
            formattedText3 = string.format("<font color=\"#%s\">%s</font> ", TribeEmblem.TagColor(a157.tribe.color1):ToHex(), TribeEmblem.Tag(a157.tribe.tag))
        end

        if not a161 or not v26.miniGear then
            formattedText2 = ""
        else
            local stringFormat = string.format
            local v177 = if layoutOrder == 1 then colors.Gold else colors.TextDim
            formattedText2 = stringFormat("<font color=\"#%s\">%s</font>  ", v177:ToHex(), GunGame.Ordinal(layoutOrder))
        end

        local name = a156.name
        local text = tostring((a157.name or "?"))

        if v166 then
            v164 = "  " .. a13.Loc.T("(you)")
        else
            v164 = ""
        end

        name.Text = formattedText2 .. formattedText3 .. text .. v164
        local name2 = a156.name

        if v170 then
            v165 = colors.TextMuted
        else
            v165 = if alive then colors.Text else colors.TextDim
        end

        name2.TextColor3 = v165
        local rankOf = RankArt.Ranks.RankOf
        local number = tonumber(a157.trophies) or 0
        local v183 = rankOf(number)
        local formattedText4 = string.format("<font color=\"#%s\">%s</font>", RankArt.Color(v183):ToHex(), RankArt.Ranks.Get(v183).name)

        if a161 then
            local stringFormat = string.format
            local v186 = if layoutOrder == 1 then colors.Gold else colors.Text
            v183 = stringFormat("<font color=\"#%s\">%s</font>", v186:ToHex(), GunGame.Ordinal(layoutOrder))
            local rich = a13.Loc.Rich
            local sub = a156.sub
            local formattedText = `  ·  Lv {tonumber(a157.level) or 1}`
            rich(sub, v183 .. formattedText .. (v170 and "  ·  left the match" or alive and "" or "  ·  respawning"))
        else
            local rich = a13.Loc.Rich
            local sub = a156.sub
            local formattedText = `Lv {tonumber(a157.level) or 1}  ·  `
            rich(sub, formattedText .. formattedText4 .. (v170 and "  ·  left the match"
                or alive and ""
                or "  ·  eliminated"))
        end

        local v193 = {tonumber(a157.kills) or 0, tonumber(a157.deaths) or 0, tonumber(a157.assists) or 0, tonumber(a157.damage)
            or 0}

        for v194, cell in a156.cells do
            local v196
            cell.Text = if v194 == 4 then ui.FormatCompact(v193[v194]) else tostring(v193[v194])

            if v194 == 1 and 0 < v193[1] then
                local v197 = if a158 then colors.Ally else colors.Enemy
                v196 = v197:Lerp(colors.Text, 0.35)
            else
                v196 = if alive then colors.Text else colors.TextDim
            end

            cell.TextColor3 = v196
        end

        if a161 then
            local v198
            local clampedValue = math.clamp((tonumber(a157.step) or 1), 1, GunGame.Steps())
            a156.cells[3].Text = string.format("%d/%d", clampedValue, GunGame.Steps())
            local cell = a156.cells[3]

            if GunGame.Steps() <= clampedValue then
                v198 = colors.Gold
            else
                v198 = if alive then colors.Text else colors.TextDim
            end

            cell.TextColor3 = v198
        end

        local v201 = if 0 < v26.gear then v26.gear else v26.miniGear or 0

        if 0 < v201 then
            local v202
            local armor

            if type(a157.loadout) ~= "table" or type(a157.loadout.items) ~= "table" then
                v202 = {}
            else
                v202 = a157.loadout.items
            end

            if type(a157.loadout) ~= "table" or type(a157.loadout.armor) ~= "string" then
                armor = nil
            else
                armor = a157.loadout.armor
            end

            local gearKey = table.concat(v202, ",") .. "|" .. tostring(armor)

            if gearKey ~= a156.gearKey then
                a156.gearKey = gearKey

                for _, child in a156.gear:GetChildren() do
                    if child:IsA("GuiObject") then
                        child:Destroy()
                    end
                end

                local values = table.clone(v202)

                if armor then
                    table.insert(values, armor)
                end

                for layoutOrder2, value in values do
                    if 6 < layoutOrder2 then
                        break
                    end

                    local newUi = ui.new
                    local v211 = {Name = "G" .. layoutOrder2, Size = UDim2.fromOffset(v201, v201), LayoutOrder = layoutOrder2, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.5, ZIndex = 41}
                    local corner = ui.Corner
                    local v213 = not (v201 < 30) and 8 or 6
                    v211[1] = (corner(v213))
                    v211.Parent = a156.gear
                    local parent = newUi("Frame", v211)
                    local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 42, Size = UDim2.fromScale(1, 1), Parent = parent})
                    weaponIcon.Set(ui2, value, {glow = false})
                end
            end
        end
    end

    local function paintFfa(match)
        --[[
          name: paintFfa
          line: 443
          upvalues:
            parent2 (copy, index: 1)
            parent (copy, index: 2)
            colors (copy, index: 3)
            v45 (copy, index: 4)
            a13 (copy, index: 5)
            GunGame (copy, index: 6)
            state (copy, index: 7)
            v46 (copy, index: 8)
            makeRow (copy, index: 9)
            paintRow (copy, index: 10)
            showBans (copy, index: 11)
        ]]
        parent2.Visible = false

        if const uiStroke = parent:FindFirstChildOfClass("UIStroke") then
            uiStroke.Color = colors.Stroke
            uiStroke.Transparency = 0.85
        end

        v45[2].frame.Visible = false
        local v219 = v45[1]
        v219.frame.Visible = true
        v219.bar.BackgroundColor3 = colors.Gold
        v219.crestHolder.Visible = false
        v219.chip.Visible = false
        v219.title.Text = a13.Loc.T("GUN GAME  ·  FREE FOR ALL")
        v219.title.TextColor3 = colors.Text
        v219.scorePill.BackgroundColor3 = colors.Gold
        v219.score.Text = string.format("%d WEAPONS", GunGame.Steps())
        v219.caps[3].Text = "STEP"
        local v220 = {}
        local v221 = state.MyId()

        for layoutOrder, v223 in GunGame.Standings(state.AllMembers(match)) do
            if type(v223) == "table" then
                local v224

                if type(v223.id) ~= "string" then
                    continue
                end

                v220[v223.id] = true

                if const v225 = v46[v223.id] then
                    v224 = v225
                else
                    v224 = makeRow(v223.id)
                    v46[v223.id] = v224
                end

                v224.frame.Parent = v219.list
                paintRow(v224, v223, v223.id == v221, layoutOrder, nil, true)
            end
        end

        for v226, v227 in v46 do
            if not v220[v226] then
                v227.frame:Destroy()
                v46[v226] = nil
            end
        end

        showBans()
    end

    local function paint()
        --[[
          name: paint
          line: 484
          upvalues:
            state (copy, index: 1)
            paintFfa (copy, index: 2)
            v45 (copy, index: 3)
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
            v46 (copy, index: 16)
            makeRow (copy, index: 17)
            paintRow (copy, index: 18)
            showBans (copy, index: 19)
        ]]
        local compare = function(left, right)
            --[[
              line: 559
            ]]
            local v232 = ((tonumber(left.kills) or 0) * 100) + (tonumber(left.damage) or 0) + (tonumber(left.assists)
                or 0) * 40
            local v233 = ((tonumber(right.kills) or 0) * 100) + (tonumber(right.damage) or 0) + (tonumber(right.assists)
                or 0) * 40

            if v232 == v233 then
                return tostring(left.name) < tostring(right.name)
            end

            return v233 < v232
        end

        local match = state.Match

        if not match or type(match.teams) ~= "table" then
            return
        end

        local v235

        if state.IsFfa(match) then
            paintFfa(match)
            return
        end

        v45[2].frame.Visible = true
        v45[1].caps[3].Text = "A"
        v45[2].caps[3].Text = "A"
        local v236 = state.MyTeam()
        local v237 = {}

        if v236 ~= 1 then
            v235 = 1
        else
            v235 = 2
        end

        v237[1], v237[2] = v236, v235
        local v238 = {}
        local v239 = {}
        local v240 = {{}, {}}

        for v241, teamKey in v237 do
            local tribe, n = teamTribe(match.teams[teamKey])
            v239[v241] = tribe and {tribe = tribe, n = n} or nil
            local v245 = match.teams[teamKey] and match.teams[teamKey].members or {}

            for _, v247 in v245 do
                if type(v247.tribe) == "table" and type(v247.tribe.id) == "number" then
                    v240[v241][v247.tribe.id] = true
                end
            end
        end

        local visible = v239[1] ~= nil and v239[2] ~= nil and v239[1].tribe.id ~= v239[2].tribe.id
        parent2.Visible = visible
        parent:FindFirstChildOfClass("UIStroke").Color = if visible then Color3.fromRGB(255, 196, 80) else colors.Stroke
        parent:FindFirstChildOfClass("UIStroke").Transparency = visible and 0.45 or 0.85

        if visible then
            for index = 1, 2 do
                local tribe = v239[index].tribe
                v30[index]:Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                v42[index].Text = TribeEmblem.Tag(tribe.tag)
            end

            v29.Color = ColorSequence.new(Tribes.Color(v239[1].tribe.color1):Lerp(colors.Panel, 0.55), Tribes.Color(v239[2].tribe.color1):Lerp(colors.Panel, 0.55))
            local uppercaseText = string.upper((tostring(match.mapName or "this map")))
            local v252 = mapHolder(match)

            if v252 and (v252.id == v239[1].tribe.id or v252.id == v239[2].tribe.id) then
                parent4.Text = `{TribeEmblem.Tag(v252.tag)} DEFENDS {uppercaseText}`
            elseif v252 then
                parent4.Text = `{uppercaseText}  ·  HELD BY {(TribeEmblem.Tag(v252.tag))}`
            else
                parent4.Text = `GLORY DECIDES WHO HOLDS {uppercaseText}`
            end
        end

        for v253, teamKey in v237 do
            local team = match.teams[teamKey]
            local v256 = v45[v253]
            local v257 = teamKey == v236
            local v258 = if v257 then colors.Ally else colors.Enemy
            local v259 = v239[v253]
            v256.bar.BackgroundColor3 = v258
            v256.scorePill.BackgroundColor3 = v258
            local score = v256.score
            local score2 = team and team.score or 0
            score.Text = tostring(score2)
            v256.crestHolder.Visible = v259 ~= nil

            if v259 then
                local tribe = v259.tribe
                v256.crest:Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                v256.title.Text = string.format("<font color=\"#%s\">%s</font>  %s", TribeEmblem.TagColor(tribe.color1):ToHex(), TribeEmblem.Tag(tribe.tag), string.upper((tostring(tribe.name
                    or ""))))
                v256.title.TextColor3 = colors.Text
                local v263 = v240[3 - v253][tribe.id] == true
                v256.chip.Visible = true
                v256.chipText.Text = v263 and "SPLIT  ·  NO GLORY"
                    or string.format("×%s GLORY", (tostring(Tribes.STACK_MULT[math.clamp(v259.n, 1, 3)])))
                v256.chipText.TextColor3 = if v263 then colors.TextDim else Color3.fromRGB(255, 196, 80)
                v256.chip.BackgroundTransparency = v263 and 0.9 or 0.82
            else
                local title = v256.title
                local t = a13.Loc.T
                local stringUpper = string.upper
                local v267 = team and team.name or v257 and "Your team" or "Enemies"
                title.Text = t(stringUpper((tostring(v267))))
                v256.title.TextColor3 = v258:Lerp(colors.Text, 0.25)
                v256.chip.Visible = false
            end

            v259 = table.clone
            local v268 = team and team.members or {}
            v259 = v259(v268)
            table.sort(v259, compare)
            local v269

            for layoutOrder, v271 in v259 do
                if type(v271) == "table" then
                    if type(v271.id) ~= "string" then
                        continue
                    end

                    local v272
                    v238[v271.id] = true
                    v269 = v46[v271.id]

                    if v269 then
                        v272 = v269
                    else
                        v272 = makeRow(v271.id)
                        v46[v271.id] = v272
                    end

                    v272.frame.Parent = v256.list
                    local v273 = if v239[v253] then v239[v253].tribe else nil
                    paintRow(v272, v271, v257, layoutOrder, v273)
                end
            end
        end

        for v274, v275 in v46 do
            if not v238[v274] then
                v275.frame:Destroy()
                v46[v274] = nil
            end
        end

        showBans()
    end

    local function layout()
        --[[
          name: layout
          line: 588
          upvalues:
            ui (copy, index: 1)
            v12 (copy, index: 2)
            v11 (copy, index: 3)
            v26 (ref,  index: 4)
            v46 (copy, index: 5)
            parent (copy, index: 6)
            parent2 (copy, index: 7)
            parent3 (copy, index: 8)
            parent4 (copy, index: 9)
            placeColumns (copy, index: 10)
        ]]
        local v277 = if ui.Compact then v12 else v11

        if v277 ~= v26 then
            v26 = v277

            for v278, v279 in v46 do
                v279.frame:Destroy()
                v46[v278] = nil
            end
        end

        local v280 = ui.CanvasSize()
        parent.Size = UDim2.fromOffset(math.clamp(v280.X - 24, math.min(v26.width, 240), v26.width), 0)
        local compact = ui.Compact

        if const uiPadding = parent:FindFirstChildOfClass("UIPadding") then
            local newUDim = UDim.new
            local v284 = compact and 10 or 14
            uiPadding.PaddingTop = newUDim(0, v284)
            newUDim = UDim.new
            local v285 = compact and 10 or 16
            uiPadding.PaddingBottom = newUDim(0, v285)
        end

        if const uiListLayout = parent:FindFirstChildOfClass("UIListLayout") then
            local newUDim = UDim.new
            local v288 = compact and 6 or 10
            uiListLayout.Padding = newUDim(0, v288)
        end

        local newUDim2 = UDim2.new
        local v290 = compact and 50 or 60
        parent2.Size = newUDim2(1, 0, 0, v290)
        newUDim2 = UDim2.new
        local v291 = compact and 4 or 8
        parent3.Position = newUDim2(0.5, 0, 0, v291)
        newUDim2 = UDim2.new
        local v292 = compact and 30 or 36
        parent4.Position = newUDim2(0.5, 0, 0, v292)
        placeColumns()
    end

    local function allowed()
        --[[
          name: allowed
          line: 617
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
          line: 624
          upvalues:
            v76 (ref,  index: 1)
            v74 (ref,  index: 2)
            v75 (ref,  index: 3)
            state (copy, index: 4)
            localPlayer (copy, index: 5)
            menuManager (copy, index: 6)
            parent (copy, index: 7)
            layout (copy, index: 8)
            paint (copy, index: 9)
            ui (copy, index: 10)
            askMod (copy, index: 11)
            v79 (ref,  index: 12)
            mod (ref,  index: 13)
            cursor (ref,  index: 14)
            showBans (copy, index: 15)
            ui2 (copy, index: 16)
        ]]
        local v295

        if v76 == nil then
            v295 = v74 or v75
        else
            v295 = v76
        end

        local v296 = v295
            and (v76 == true
                or state.SeesMatch()
                    and state.Phase() ~= "MatchEnd"
                    and localPlayer:GetAttribute("ReplayPlaying") ~= true
                    and menuManager.Current() == nil)
        if not v296 then
            local v297 = state.SeesMatch()
                and state.Phase() ~= "MatchEnd"
                and localPlayer:GetAttribute("ReplayPlaying") ~= true
                and menuManager.Current() == nil
            v75 = if v297 then v75 else false
        end

        if v296 and not parent.Visible then
            layout()
            paint()
            parent.Visible = true
            ui.Pop(parent, 0.97)
        elseif v296 then
            paint()
        else
            parent.Visible = false
        end

        if parent.Visible then
            askMod()
        else
            v79 = nil
        end

        local v298 = parent.Visible and mod and not v75 and not ui.Gamepad

        if v298 ~= cursor then
            cursor = v298

            if v298 then
                menuManager.PushMouse("TabListMod")
            else
                menuManager.PopMouse("TabListMod")
            end
        end

        showBans()
        ui2.ZIndex = mod and 39 or 45
        local visible = parent.Visible and v75
        ui2.Visible = visible

        if ui2.Visible then
            task.defer(
                function()
                    --[[
                      line: 661
                      upvalues:
                        ui (copy, index: 1)
                        ui2 (copy, index: 2)
                        parent (copy, index: 3)
                    ]]
                    local v300 = math.max(ui.Scale, 0.01)
                    ui2.Position = parent.Position
                    ui2.Size = UDim2.fromOffset(parent.AbsoluteSize.X / v300, parent.AbsoluteSize.Y / v300)
                end
            )
        end
    end

    child.OnInput(
        "Began",
        function(a301, a302)
            --[[
              line: 669
              upvalues:
                userInputService (copy, index: 1)
                child (copy, index: 2)
                state (copy, index: 3)
                v74 (ref,  index: 4)
                update (ref,  index: 5)
            ]]
            local v303, v304 = false, false

            if userInputService:GetFocusedTextBox() then
                return
            end

            if child.ActionOf(a301) == "Scoreboard" then
                if a302 then
                    v303 = true
                else
                    v304 = true
                end
            else
                v303 = true
            end

            if v303 and child.IsPad(a301, "Scoreboard") and state.SeesMatch() and not child.PadBlocked() then
                v304 = true
            end

            if v304 then
                v74 = true
                update()
            end
        end
    )

    child.OnInput(
        "Ended",
        function(a305)
            --[[
              line: 680
              upvalues:
                child (copy, index: 1)
                v74 (ref,  index: 2)
                update (ref,  index: 3)
            ]]
            if child.ActionOf(a305) == "Scoreboard" or child.IsPad(a305, "Scoreboard") then
                v74 = false
                update()
            end
        end
    )

    local function hookScoreboard()
        --[[
          name: hookScoreboard
          line: 687
          upvalues:
            a13 (copy, index: 1)
            ui (copy, index: 2)
            v75 (ref,  index: 3)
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
                  line: 693
                  upvalues:
                    v75 (ref, index: 1)
                    update (ref, index: 2)
                ]]
                v75 = not v75
                update()
            end
        )
    end

    hookScoreboard()

    ui2.Activated:Connect(
        function()
            --[[
              line: 699
              upvalues:
                v75 (ref, index: 1)
                update (ref, index: 2)
            ]]
            if v75 then
                v75 = false
                update()
            end
        end
    )

    state.MatchChanged:Connect(
        function()
            --[[
              line: 706
              upvalues:
                hookScoreboard (copy, index: 1)
                parent (copy, index: 2)
                v74 (ref,  index: 3)
                v75 (ref,  index: 4)
                update (ref,  index: 5)
            ]]
            hookScoreboard()

            if parent.Visible or v74 or v75 then
                update()
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 712
              upvalues:
                v74 (ref, index: 1)
                v75 (ref, index: 2)
                update (ref, index: 3)
            ]]
            v74 = false
            v75 = false
            update()
        end
    )

    state.WatchChanged:Connect(
        function()
            --[[
              line: 716
              upvalues:
                v74 (ref, index: 1)
                v75 (ref, index: 2)
                update (ref, index: 3)
            ]]
            v74 = false
            v75 = false
            update()
        end
    )

    menuManager.Changed:Connect(
        function()
            --[[
              line: 720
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
              line: 724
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
              line: 729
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

    a13.Debug.tablist = function(a309, a310, key)
        --[[
          line: 737
          upvalues:
            v76 (ref,  index: 1)
            mod (ref,  index: 2)
            timestamp (ref,  index: 3)
            v46 (copy, index: 4)
            v80 (ref,  index: 5)
            a13 (copy, index: 6)
            v79 (ref,  index: 7)
            update (ref,  index: 8)
            parent (copy, index: 9)
            cursor (ref,  index: 10)
        ]]
        if a310 ~= nil then
            if a310 == "mod" then
                mod = key == true

                if mod then
                    timestamp = -math.huge
                else
                    timestamp = os.clock()
                end
            elseif a310 == "ban" and type(key) == "string" then
                local v312 = v46[key]

                if not v80 and v312 and mod then
                    v80 = true

                    task.spawn(
                        function()
                            --[[
                              line: 196
                              upvalues:
                                a13 (copy, index: 1)
                                key (copy, index: 2)
                                v312 (copy, index: 3)
                                v80 (ref,  index: 4)
                            ]]
                            local v313, v314, v315 = a13.Remotes.Invoke("ModAction", "RowBan", key, v312.who)
                            v80 = false

                            if not v313 then
                                a13.Toast("Couldn't reach the server. Try again.", "error")
                                return
                            end

                            if v314 ~= true and type(v315) == "string" and v315 ~= "" then
                                a13.Toast(v315, "error")
                            end
                        end
                    )
                end
            elseif a310 == "hover" then
                if type(key) ~= "string" then
                    v79 = nil
                else
                    v79 = key
                end
            end
        else
            v76 = if a309 ~= nil then a309 == true and true or false else nil
        end

        update()
        local bans = {}

        for v317, v318 in v46 do
            if v318.ban then
                bans[v317] = v318.ban.Visible
            end
        end

        return {visible = parent.Visible, rows = #parent:GetDescendants(), mod = mod, bans = bans, cursor = cursor}
    end
end

return v10