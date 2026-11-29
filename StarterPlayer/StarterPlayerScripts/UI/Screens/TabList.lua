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
        local ui2 = ui.new("Frame", {Name = "R_" .. id, Size = UDim2.new(1, 0, 0, v26.row), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = 40, (ui.Corner(10)), Parent = v45[1].list})
        local stroke = ui.Stroke(colors.Accent, 2, 0)
        stroke.Enabled = false
        stroke.Parent = ui2
        local stripe = ui.new("Frame", {Name = "Tribe", Position = UDim2.fromOffset(0, 8), Size = UDim2.new(0, 3, 1, -16), BackgroundColor3 = colors.Text, Visible = false, ZIndex = 42, (ui.Corner(2)), Parent = ui2})
        local img = ui.new("ImageLabel", {Name = "Img", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(v26.portrait, v26.portrait), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, ZIndex = 41, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local v110 = v26.portrait + 14
        local v111 = if 0 < v26.gear then v26.gearX else v26.k - 40
        local nameW = v111 - v110 - 10
        local name = ui.new("TextLabel", {Name = "Name", Text = "", AutoLocalize = false, RichText = true, ZIndex = 41, FontFace = fonts.Heavy, TextSize = v26.text, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.new(0, v110, 0.5, -v26.text + 1), Size = UDim2.fromOffset(nameW, v26.text + 2), Parent = ui2})
        local sub = ui.new("TextLabel", {Name = "Sub", Text = "", RichText = true, TextSize = 12, ZIndex = 41, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.new(0, v110, 0.5, 3), Size = UDim2.fromOffset(nameW, 14), Parent = ui2})
        local miniGear = v26.miniGear
        if miniGear then
            name.Position = UDim2.new(0, v110, 0, 5)
            sub.Visible = false
        end

        local newUi = ui.new
        local v117 = {Name = "Gear", AnchorPoint = if miniGear then Vector2.zero else Vector2.new(0, 0.5), Position = if miniGear then UDim2.new(0, v110, 0, 25) else UDim2.new(0, v26.gearX, 0.5, 0), Size = if miniGear then UDim2.fromOffset(nameW, miniGear) else UDim2.fromOffset(math.max(0, (v26.k - 40) - v26.gearX), v26.gear)}
        v117.Visible = 0 < v26.gear or miniGear ~= nil
        v117.ZIndex = 41
        v117[1] = (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))
        v117.Parent = ui2
        local gear = newUi("Frame", v117)
        local cells = {}

        for v120, v121 in {v26.k, v26.d, v26.a, v26.dmg} do
            local newUi2 = ui.new
            local v123 = {Text = "0", ZIndex = 41, FontFace = fonts.Display, TextSize = v26.text + 3, TextColor3 = colors.Text, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, v121, 0.5, 0)}
            local udim2FromOffset = UDim2.fromOffset
            local v125 = v120 ~= 4 and 60 or 80
            v123.Size = udim2FromOffset(v125, v26.row)
            v123.Parent = ui2
            cells[v120] = newUi2("TextLabel", v123)
        end

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 272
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
                  line: 276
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

        return {gearKey = "", ban = nil, who = "", me = false, frame = ui2, stroke = stroke, stripe = stripe, img = img, name = name, sub = sub, nameW = nameW, gear = gear, cells = cells}
    end

    local function teamTribe(team)
        --[[
          name: teamTribe
          line: 286
        ]]
        local v128
        local tribe
        local v130 = {}
        local v131 = 0

        if type(team) ~= "table" or type(team.members) ~= "table" then
            v128 = {}
        else
            v128 = team.members
        end

        tribe = nil

        for _, v133 in v128 do
            local tribe2 = v133.tribe

            if type(tribe2) == "table" then
                if type(tribe2.id) ~= "number" then
                    continue
                end

                v130[tribe2.id] = (v130[tribe2.id] or 0) + 1

                if not (2 <= v130[tribe2.id]) or not (v131 < v130[tribe2.id]) then
                    continue
                end

                v131 = v130[tribe2.id]
                tribe = tribe2
            end
        end

        return tribe, v131
    end

    local v135 = {}

    state.MatchEvent:Connect(
        function(a136, a137)
            --[[
              line: 303
              upvalues:
                state (copy, index: 1)
                v135 (copy, index: 2)
            ]]
            if a136 == "MatchStart" and type(a137) == "table" then
                local holder
                local match = state.Match
                local mapId = match and match.mapId or a137.mapId or ""
                local text = tostring(mapId)

                if type(a137.holder) ~= "table" then
                    holder = false
                else
                    holder = a137.holder
                end

                v135[text] = holder
            end
        end
    )

    local v142 = false

    local function mapHolder(match)
        --[[
          name: mapHolder
          line: 311
          upvalues:
            v135 (copy, index: 1)
            a13 (copy, index: 2)
            v142 (ref,  index: 3)
        ]]
        local text = tostring((match.mapId or ""))
        local v146 = v135[text]
        if v146 ~= nil then
            return v146 or nil
        end

        local v147 = a13.Tribes and a13.Tribes.CachedTerritories()
        local map = v147 and v147.maps and v147.maps[text]
        if not map then
            if a13.Tribes and not v142 then
                v142 = true

                task.spawn(
                    function()
                        --[[
                          line: 326
                          upvalues:
                            a13 (copy, index: 1)
                            v142 (ref,  index: 2)
                        ]]
                        a13.Tribes.Territories(false)
                        v142 = false
                    end
                )
            end

            return nil
        end

        local tribe

        if map.holder then
            tribe = v147.tribes and v147.tribes[tostring(map.holder)]
        else
            tribe = nil
        end

        v135[text] = tribe or false

        return tribe
    end

    local function score(a151)
        --[[
          name: score
          line: 334
        ]]
        return ((tonumber(a151.kills) or 0) * 100) + (tonumber(a151.damage) or 0) + ((tonumber(a151.assists) or 0) * 40)
    end

    local function paintRow(a153, a154, a155: boolean, layoutOrder, a157, a158: boolean?)
        --[[
          name: paintRow
          line: 338
          upvalues:
            state (copy, index: 1)
            mod (ref,  index: 2)
            banButton (copy, index: 3)
            v26 (ref,  index: 4)
            Tribes (copy, index: 5)
            colors (copy, index: 6)
            portraits (copy, index: 7)
            TribeEmblem (copy, index: 8)
            GunGame (copy, index: 9)
            a13 (copy, index: 10)
            RankArt (copy, index: 11)
            ui (copy, index: 12)
            weaponIcon (copy, index: 13)
        ]]
        local formattedText2
        local v160
        local v161
        local v162 = a154.id == state.MyId()
        a153.me = v162
        a153.who = tostring((a154.name or ""))

        if mod and not v162 and not a153.ban then
            a153.ban = banButton(a153, a154.id)
        end

        local v163 = if a153.ban and v26.gear == 0 then a153.nameW - 52 - 8 else a153.nameW
        a153.name.Size = UDim2.fromOffset(v163, v26.text + 2)
        a153.sub.Size = UDim2.fromOffset(v163, 14)
        local visible = a157 ~= nil and type(a154.tribe) == "table" and a154.tribe.id == a157.id
        a153.stripe.Visible = visible

        if visible then
            a153.stripe.BackgroundColor3 = Tribes.Color(a157.color1)
        end

        local alive = a154.alive ~= false
        local v166 = a154.connected == false
        a153.frame.LayoutOrder = layoutOrder
        a153.stroke.Enabled = v162
        a153.frame.BackgroundColor3 = if v162 then colors.AccentDeep else colors.Void
        a153.frame.BackgroundTransparency = v162 and 0.4 or 0.45
        portraits.Apply(a153.img, a154, 60)
        local setTint = portraits.SetTint
        local img = a153.img
        local color3 = if alive then Color3.new(1, 1, 1) else Color3.fromRGB(110, 110, 120)
        local v170 = alive and 0 or 0.35
        setTint(img, color3, v170)
        local formattedText3 = ""

        if type(a154.tribe) == "table" and type(a154.tribe.tag) == "string" then
            formattedText3 = string.format("<font color=\"#%s\">%s</font> ", TribeEmblem.TagColor(a154.tribe.color1):ToHex(), TribeEmblem.Tag(a154.tribe.tag))
        end

        if not a158 or not v26.miniGear then
            formattedText2 = ""
        else
            local stringFormat = string.format
            local v173 = if layoutOrder == 1 then colors.Gold else colors.TextDim
            formattedText2 = stringFormat("<font color=\"#%s\">%s</font>  ", v173:ToHex(), GunGame.Ordinal(layoutOrder))
        end

        local name = a153.name
        local text = tostring((a154.name or "?"))

        if v162 then
            v160 = "  " .. a13.Loc.T("(you)")
        else
            v160 = ""
        end

        name.Text = formattedText2 .. formattedText3 .. text .. v160
        local name2 = a153.name

        if v166 then
            v161 = colors.TextMuted
        else
            v161 = if alive then colors.Text else colors.TextDim
        end

        name2.TextColor3 = v161
        local v177 = RankArt.Ranks.RankOf((tonumber(a154.trophies) or 0))
        local formattedText4 = string.format("<font color=\"#%s\">%s</font>", RankArt.Color(v177):ToHex(), RankArt.Ranks.Get(v177).name)

        if a158 then
            local stringFormat = string.format
            local v180 = if layoutOrder == 1 then colors.Gold else colors.Text
            v177 = stringFormat("<font color=\"#%s\">%s</font>", v180:ToHex(), GunGame.Ordinal(layoutOrder))
            local rich = a13.Loc.Rich
            local sub = a153.sub
            local formattedText = `  ·  Lv {tonumber(a154.level) or 1}`
            rich(sub, v177 .. formattedText .. (v166 and "  ·  left the match" or alive and "" or "  ·  respawning"))
        else
            local rich = a13.Loc.Rich
            local sub = a153.sub
            local formattedText = `Lv {tonumber(a154.level) or 1}  ·  `
            rich(sub, formattedText .. formattedText4 .. (v166 and "  ·  left the match"
                or alive and ""
                or "  ·  eliminated"))
        end

        local v187 = {tonumber(a154.kills) or 0, tonumber(a154.deaths) or 0, tonumber(a154.assists) or 0, tonumber(a154.damage)
            or 0}

        for v188, cell in a153.cells do
            local v190
            cell.Text = if v188 == 4 then ui.FormatCompact(v187[v188]) else tostring(v187[v188])

            if v188 == 1 and 0 < v187[1] then
                local v191 = if a155 then colors.Ally else colors.Enemy
                v190 = v191:Lerp(colors.Text, 0.35)
            else
                v190 = if alive then colors.Text else colors.TextDim
            end

            cell.TextColor3 = v190
        end

        if a158 then
            local v192
            local clampedValue = math.clamp((tonumber(a154.step) or 1), 1, GunGame.Steps())
            a153.cells[3].Text = string.format("%d/%d", clampedValue, GunGame.Steps())
            local cell = a153.cells[3]

            if GunGame.Steps() <= clampedValue then
                v192 = colors.Gold
            else
                v192 = if alive then colors.Text else colors.TextDim
            end

            cell.TextColor3 = v192
        end

        local v195 = if 0 < v26.gear then v26.gear else v26.miniGear or 0

        if 0 < v195 then
            local v196
            local armor

            if type(a154.loadout) ~= "table" or type(a154.loadout.items) ~= "table" then
                v196 = {}
            else
                v196 = a154.loadout.items
            end

            if type(a154.loadout) ~= "table" or type(a154.loadout.armor) ~= "string" then
                armor = nil
            else
                armor = a154.loadout.armor
            end

            local gearKey = table.concat(v196, ",") .. "|" .. tostring(armor)

            if gearKey ~= a153.gearKey then
                a153.gearKey = gearKey

                for _, child in a153.gear:GetChildren() do
                    if child:IsA("GuiObject") then
                        child:Destroy()
                    end
                end

                local values = table.clone(v196)

                if armor then
                    table.insert(values, armor)
                end

                for layoutOrder2, value in values do
                    if 6 < layoutOrder2 then
                        break
                    end

                    local newUi = ui.new
                    local v205 = {Name = "G" .. layoutOrder2, Size = UDim2.fromOffset(v195, v195), LayoutOrder = layoutOrder2, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.5, ZIndex = 41}
                    local corner = ui.Corner
                    local v207 = not (v195 < 30) and 8 or 6
                    v205[1] = (corner(v207))
                    v205.Parent = a153.gear
                    local parent = newUi("Frame", v205)
                    local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 42, Size = UDim2.fromScale(1, 1), Parent = parent})
                    weaponIcon.Set(ui2, value, {glow = false})
                end
            end
        end
    end

    local function paintFfa(match)
        --[[
          name: paintFfa
          line: 422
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
        local v213 = v45[1]
        v213.frame.Visible = true
        v213.bar.BackgroundColor3 = colors.Gold
        v213.crestHolder.Visible = false
        v213.chip.Visible = false
        v213.title.Text = a13.Loc.T("GUN GAME  ·  FREE FOR ALL")
        v213.title.TextColor3 = colors.Text
        v213.scorePill.BackgroundColor3 = colors.Gold
        v213.score.Text = string.format("%d WEAPONS", GunGame.Steps())
        v213.caps[3].Text = "STEP"
        local v214 = {}
        local v215 = state.MyId()

        for layoutOrder, v217 in GunGame.Standings(state.AllMembers(match)) do
            if type(v217) == "table" then
                local v218

                if type(v217.id) ~= "string" then
                    continue
                end

                v214[v217.id] = true

                if const v219 = v46[v217.id] then
                    v218 = v219
                else
                    v218 = makeRow(v217.id)
                    v46[v217.id] = v218
                end

                v218.frame.Parent = v213.list
                paintRow(v218, v217, v217.id == v215, layoutOrder, nil, true)
            end
        end

        for v220, v221 in v46 do
            if not v214[v220] then
                v221.frame:Destroy()
                v46[v220] = nil
            end
        end

        showBans()
    end

    local function paint()
        --[[
          name: paint
          line: 463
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
              line: 538
            ]]
            local v226 = ((tonumber(left.kills) or 0) * 100) + (tonumber(left.damage) or 0) + (tonumber(left.assists)
                or 0) * 40
            local v227 = ((tonumber(right.kills) or 0) * 100) + (tonumber(right.damage) or 0) + (tonumber(right.assists)
                or 0) * 40

            if v226 == v227 then
                return tostring(left.name) < tostring(right.name)
            end

            return v227 < v226
        end

        local match = state.Match

        if not match or type(match.teams) ~= "table" then
            return
        end

        local v229

        if state.IsFfa(match) then
            paintFfa(match)
            return
        end

        v45[2].frame.Visible = true
        v45[1].caps[3].Text = "A"
        v45[2].caps[3].Text = "A"
        local v230 = state.MyTeam()
        local v231 = {}

        if v230 ~= 1 then
            v229 = 1
        else
            v229 = 2
        end

        v231[1], v231[2] = v230, v229
        local v232 = {}
        local v233 = {}
        local v234 = {{}, {}}

        for v235, teamKey in v231 do
            local tribe, n = teamTribe(match.teams[teamKey])
            v233[v235] = tribe and {tribe = tribe, n = n} or nil
            local v239 = match.teams[teamKey] and match.teams[teamKey].members or {}

            for _, v241 in v239 do
                if type(v241.tribe) == "table" and type(v241.tribe.id) == "number" then
                    v234[v235][v241.tribe.id] = true
                end
            end
        end

        local visible = v233[1] ~= nil and v233[2] ~= nil and v233[1].tribe.id ~= v233[2].tribe.id
        parent2.Visible = visible
        parent:FindFirstChildOfClass("UIStroke").Color = if visible then Color3.fromRGB(255, 196, 80) else colors.Stroke
        parent:FindFirstChildOfClass("UIStroke").Transparency = visible and 0.45 or 0.85

        if visible then
            for index = 1, 2 do
                local tribe = v233[index].tribe
                v30[index]:Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                v42[index].Text = TribeEmblem.Tag(tribe.tag)
            end

            v29.Color = ColorSequence.new(Tribes.Color(v233[1].tribe.color1):Lerp(colors.Panel, 0.55), Tribes.Color(v233[2].tribe.color1):Lerp(colors.Panel, 0.55))
            local uppercaseText = string.upper((tostring(match.mapName or "this map")))
            local v246 = mapHolder(match)

            if v246 and (v246.id == v233[1].tribe.id or v246.id == v233[2].tribe.id) then
                parent4.Text = `{TribeEmblem.Tag(v246.tag)} DEFENDS {uppercaseText}`
            elseif v246 then
                parent4.Text = `{uppercaseText}  ·  HELD BY {(TribeEmblem.Tag(v246.tag))}`
            else
                parent4.Text = `GLORY DECIDES WHO HOLDS {uppercaseText}`
            end
        end

        for v247, teamKey in v231 do
            local team = match.teams[teamKey]
            local v250 = v45[v247]
            local v251 = teamKey == v230
            local v252 = if v251 then colors.Ally else colors.Enemy
            local v253 = v233[v247]
            v250.bar.BackgroundColor3 = v252
            v250.scorePill.BackgroundColor3 = v252
            local score = v250.score
            local score2 = team and team.score or 0
            score.Text = tostring(score2)
            v250.crestHolder.Visible = v253 ~= nil

            if v253 then
                local tribe = v253.tribe
                v250.crest:Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                v250.title.Text = string.format("<font color=\"#%s\">%s</font>  %s", TribeEmblem.TagColor(tribe.color1):ToHex(), TribeEmblem.Tag(tribe.tag), string.upper((tostring(tribe.name
                    or ""))))
                v250.title.TextColor3 = colors.Text
                local v257 = v234[3 - v247][tribe.id] == true
                v250.chip.Visible = true
                v250.chipText.Text = v257 and "SPLIT  ·  NO GLORY"
                    or string.format("×%s GLORY", (tostring(Tribes.STACK_MULT[math.clamp(v253.n, 1, 3)])))
                v250.chipText.TextColor3 = if v257 then colors.TextDim else Color3.fromRGB(255, 196, 80)
                v250.chip.BackgroundTransparency = v257 and 0.9 or 0.82
            else
                local title = v250.title
                local t = a13.Loc.T
                local stringUpper = string.upper
                local v261 = team and team.name or v251 and "Your team" or "Enemies"
                title.Text = t(stringUpper((tostring(v261))))
                v250.title.TextColor3 = v252:Lerp(colors.Text, 0.25)
                v250.chip.Visible = false
            end

            v253 = table.clone
            local v262 = team and team.members or {}
            v253 = v253(v262)
            table.sort(v253, compare)
            local v263

            for layoutOrder, v265 in v253 do
                if type(v265) == "table" then
                    if type(v265.id) ~= "string" then
                        continue
                    end

                    local v266
                    v232[v265.id] = true
                    v263 = v46[v265.id]

                    if v263 then
                        v266 = v263
                    else
                        v266 = makeRow(v265.id)
                        v46[v265.id] = v266
                    end

                    v266.frame.Parent = v250.list
                    local v267 = if v233[v247] then v233[v247].tribe else nil
                    paintRow(v266, v265, v251, layoutOrder, v267)
                end
            end
        end

        for v268, v269 in v46 do
            if not v232[v268] then
                v269.frame:Destroy()
                v46[v268] = nil
            end
        end

        showBans()
    end

    local function layout()
        --[[
          name: layout
          line: 567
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
        local v271 = if ui.Compact then v12 else v11

        if v271 ~= v26 then
            v26 = v271

            for v272, v273 in v46 do
                v273.frame:Destroy()
                v46[v272] = nil
            end
        end

        local v274 = ui.CanvasSize()
        parent.Size = UDim2.fromOffset(math.clamp(v274.X - 24, math.min(v26.width, 240), v26.width), 0)
        local compact = ui.Compact

        if const uiPadding = parent:FindFirstChildOfClass("UIPadding") then
            local newUDim = UDim.new
            local v278 = compact and 10 or 14
            uiPadding.PaddingTop = newUDim(0, v278)
            newUDim = UDim.new
            local v279 = compact and 10 or 16
            uiPadding.PaddingBottom = newUDim(0, v279)
        end

        if const uiListLayout = parent:FindFirstChildOfClass("UIListLayout") then
            local newUDim = UDim.new
            local v282 = compact and 6 or 10
            uiListLayout.Padding = newUDim(0, v282)
        end

        local newUDim2 = UDim2.new
        local v284 = compact and 50 or 60
        parent2.Size = newUDim2(1, 0, 0, v284)
        newUDim2 = UDim2.new
        local v285 = compact and 4 or 8
        parent3.Position = newUDim2(0.5, 0, 0, v285)
        newUDim2 = UDim2.new
        local v286 = compact and 30 or 36
        parent4.Position = newUDim2(0.5, 0, 0, v286)
        placeColumns()
    end

    local function allowed()
        --[[
          name: allowed
          line: 596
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
          line: 603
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
        local v289

        if v76 == nil then
            v289 = v74 or v75
        else
            v289 = v76
        end

        local v290 = v289
            and (v76 == true
                or state.SeesMatch()
                    and state.Phase() ~= "MatchEnd"
                    and localPlayer:GetAttribute("ReplayPlaying") ~= true
                    and menuManager.Current() == nil)
        if not v290 then
            local v291 = state.SeesMatch()
                and state.Phase() ~= "MatchEnd"
                and localPlayer:GetAttribute("ReplayPlaying") ~= true
                and menuManager.Current() == nil
            v75 = if v291 then v75 else false
        end

        if v290 and not parent.Visible then
            layout()
            paint()
            parent.Visible = true
            ui.Pop(parent, 0.97)
        elseif v290 then
            paint()
        else
            parent.Visible = false
        end

        if parent.Visible then
            askMod()
        else
            v79 = nil
        end

        local v292 = parent.Visible and mod and not v75 and not ui.Gamepad

        if v292 ~= cursor then
            cursor = v292

            if v292 then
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
                      line: 640
                      upvalues:
                        ui (copy, index: 1)
                        ui2 (copy, index: 2)
                        parent (copy, index: 3)
                    ]]
                    local v294 = math.max(ui.Scale, 0.01)
                    ui2.Position = parent.Position
                    ui2.Size = UDim2.fromOffset(parent.AbsoluteSize.X / v294, parent.AbsoluteSize.Y / v294)
                end
            )
        end
    end

    child.OnInput(
        "Began",
        function(a295, a296)
            --[[
              line: 648
              upvalues:
                userInputService (copy, index: 1)
                child (copy, index: 2)
                state (copy, index: 3)
                v74 (ref,  index: 4)
                update (ref,  index: 5)
            ]]
            local v297, v298 = false, false

            if userInputService:GetFocusedTextBox() then
                return
            end

            if child.ActionOf(a295) == "Scoreboard" then
                if a296 then
                    v297 = true
                else
                    v298 = true
                end
            else
                v297 = true
            end

            if v297 and child.IsPad(a295, "Scoreboard") and state.SeesMatch() and not child.PadBlocked() then
                v298 = true
            end

            if v298 then
                v74 = true
                update()
            end
        end
    )

    child.OnInput(
        "Ended",
        function(a299)
            --[[
              line: 659
              upvalues:
                child (copy, index: 1)
                v74 (ref,  index: 2)
                update (ref,  index: 3)
            ]]
            if child.ActionOf(a299) == "Scoreboard" or child.IsPad(a299, "Scoreboard") then
                v74 = false
                update()
            end
        end
    )

    local function hookScoreboard()
        --[[
          name: hookScoreboard
          line: 666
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
                  line: 672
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
              line: 678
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
              line: 685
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
              line: 691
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
              line: 695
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
              line: 699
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
              line: 703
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
              line: 708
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

    a13.Debug.tablist = function(a303, a304, key)
        --[[
          line: 716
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
        if a304 ~= nil then
            if a304 == "mod" then
                mod = key == true

                if mod then
                    timestamp = -math.huge
                else
                    timestamp = os.clock()
                end
            elseif a304 == "ban" and type(key) == "string" then
                local v306 = v46[key]

                if not v80 and v306 and mod then
                    v80 = true

                    task.spawn(
                        function()
                            --[[
                              line: 196
                              upvalues:
                                a13 (copy, index: 1)
                                key (copy, index: 2)
                                v306 (copy, index: 3)
                                v80 (ref,  index: 4)
                            ]]
                            local v307, v308, v309 = a13.Remotes.Invoke("ModAction", "RowBan", key, v306.who)
                            v80 = false

                            if not v307 then
                                a13.Toast("Couldn't reach the server. Try again.", "error")
                                return
                            end

                            if v308 ~= true and type(v309) == "string" and v309 ~= "" then
                                a13.Toast(v309, "error")
                            end
                        end
                    )
                end
            elseif a304 == "hover" then
                if type(key) ~= "string" then
                    v79 = nil
                else
                    v79 = key
                end
            end
        else
            v76 = if a303 ~= nil then a303 == true and true or false else nil
        end

        update()
        local bans = {}

        for v311, v312 in v46 do
            if v312.ban then
                bans[v311] = v312.ban.Visible
            end
        end

        return {visible = parent.Visible, rows = #parent:GetDescendants(), mod = mod, bans = bans, cursor = cursor}
    end
end

return v10