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
      line: 59
      upvalues:
        players (copy, index: 1)
        v11 (copy, index: 2)
        Tribes (copy, index: 3)
        GunGame (copy, index: 4)
        RankArt (copy, index: 5)
        v12 (copy, index: 6)
        userInputService (copy, index: 7)
        child (copy, index: 8)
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
          line: 98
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
          line: 132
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
    local ui3 = ui.new("TextLabel", {Name = "ReportHint", Text = "Right-click for the cursor to report a player", TextSize = 13, BackgroundTransparency = 1, LayoutOrder = 9, Visible = false, ZIndex = 40, FontFace = fonts.SemiBold, TextColor3 = textColor3, Size = UDim2.new(1, 0, 0, 16), Parent = parent})

    local function placeColumns()
        --[[
          name: placeColumns
          line: 174
          upvalues:
            v26 (ref,  index: 1)
            v46 (copy, index: 2)
        ]]
        local v71 = {v26.k, v26.d, v26.a, v26.dmg}

        for _, v73 in v46 do
            for v74, cap in v73.caps do
                cap.Position = UDim2.new(0, v71[v74], 0.5, 0)
            end
        end
    end

    local v76 = false
    local v77 = false
    local v78 = nil
    local mod = false
    local timestamp = -math.huge
    local v81 = nil
    local v82 = false
    local update = nil
    local v84 = false
    local v85 = false

    local function canReport()
        --[[
          name: canReport
          line: 195
          upvalues:
            mod (ref,  index: 1)
            state (copy, index: 2)
        ]]
        return not mod and state.InMatch()
    end

    local function showBans()
        --[[
          name: showBans
          line: 198
          upvalues:
            v47 (copy, index: 1)
            mod (ref,  index: 2)
            v77 (ref,  index: 3)
            v81 (ref,  index: 4)
            state (copy, index: 5)
            v84 (ref,  index: 6)
        ]]
        for v88, v89 in v47 do
            if v89.ban then
                local ban = v89.ban
                local visible = mod and not v89.me and (v77 or v81 == v88)
                ban.Visible = visible
            end

            if v89.rep then
                local rep = v89.rep
                local v93 = not mod and state.InMatch()
                rep.Visible = v93 and not v89.me and (v77 or v84 and v81 == v88)
            end
        end
    end

    local function askMod()
        --[[
          name: askMod
          line: 208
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
                  line: 213
                  upvalues:
                    a13 (copy, index: 1)
                    mod (ref,  index: 2)
                    parent (copy, index: 3)
                    update (ref,  index: 4)
                ]]
                local v95, v96 = a13.Remotes.Invoke("ModAction", "IsMod")

                if v95 and v96 == true and not mod then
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
          line: 223
          upvalues:
            v47 (copy, index: 1)
            v82 (ref,  index: 2)
            mod (ref,  index: 3)
            a13 (copy, index: 4)
        ]]
        local v99 = v47[key]

        if v82 or not v99 or not mod then
            return
        end

        v82 = true

        task.spawn(
            function()
                --[[
                  line: 229
                  upvalues:
                    a13 (copy, index: 1)
                    key (copy, index: 2)
                    v99 (copy, index: 3)
                    v82 (ref,  index: 4)
                ]]
                local v100, v101, v102 = a13.Remotes.Invoke("ModAction", "RowBan", key, v99.who)
                v82 = false

                if not v100 then
                    a13.Toast("Couldn't reach the server. Try again.", "error")
                    return
                end

                if v101 ~= true and type(v102) == "string" and v102 ~= "" then
                    a13.Toast(v102, "error")
                end
            end
        )
    end

    local function banButton(a104, id)
        --[[
          name: banButton
          line: 239
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            colors (copy, index: 3)
            v26 (ref,  index: 4)
            theme (copy, index: 5)
            v47 (copy, index: 6)
            v82 (ref,  index: 7)
            mod (ref,  index: 8)
            a13 (copy, index: 9)
        ]]
        local ui2 = ui.new("TextButton", {Name = "Ban", Text = "BAN", AutoLocalize = false, FontFace = fonts.Heavy, TextSize = 13, TextColor3 = colors.Text, BackgroundColor3 = colors.Danger, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, v26.k - 36, 0.5, 0), Size = UDim2.fromOffset(52, 26), Selectable = false, Visible = false, ZIndex = 46, (ui.Corner(theme.Radius.Pill)), Parent = a104.frame})

        ui2.Activated:Connect(
            function()
                --[[
                  line: 257
                  upvalues:
                    id (copy, index: 1)
                    v47 (copy, index: 2)
                    v82 (ref,  index: 3)
                    mod (ref,  index: 4)
                    a13 (copy, index: 5)
                ]]
                local id2 = id
                local v108 = v47[id2]

                if not v82 and v108 and mod then
                    v82 = true

                    task.spawn(
                        function()
                            --[[
                              line: 229
                              upvalues:
                                a13 (copy, index: 1)
                                id2 (copy, index: 2)
                                v108 (copy, index: 3)
                                v82 (ref,  index: 4)
                            ]]
                            local v109, v110, v111 = a13.Remotes.Invoke("ModAction", "RowBan", id2, v108.who)
                            v82 = false

                            if not v109 then
                                a13.Toast("Couldn't reach the server. Try again.", "error")
                                return
                            end

                            if v110 ~= true and type(v111) == "string" and v111 ~= "" then
                                a13.Toast(v111, "error")
                            end
                        end
                    )
                end
            end
        )

        return ui2
    end

    local function pressReport(id)
        --[[
          name: pressReport
          line: 264
          upvalues:
            v47 (copy, index: 1)
            mod (ref,  index: 2)
            state (copy, index: 3)
            menuManager (copy, index: 4)
        ]]
        local v114 = v47[id]

        if v114 and not v114.me then
            local v115 = not mod and state.InMatch()
            if v115 then
                menuManager.Open("Report", {id = id, name = v114.who})
            end
        end
    end

    local function reportButton(a117, id)
        --[[
          name: reportButton
          line: 271
          upvalues:
            v26 (ref,  index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            fonts (copy, index: 5)
            a13 (copy, index: 6)
            pressReport (copy, index: 7)
        ]]
        local v119 = v26.gear == 0
        local v120 = v119 and 34 or 96
        local newUi = ui.new
        local v122 = {Name = "Report", Text = "", AutoButtonColor = false, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.05, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, v26.k - 36, 0.5, 0)}
        local udim2FromOffset = UDim2.fromOffset
        local v124 = v119 and 4 or 0
        v122.Size = udim2FromOffset(v120, v124 + 26)
        v122.Selectable = false
        v122.Visible = false
        v122.ZIndex = 46
        v122[1], v122[2] = ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Danger, 1, 0.55))
        v122.Parent = a117.frame
        local parent = newUi("TextButton", v122)
        local glyph = ui.Glyph
        local color3 = Color3.fromRGB(255, 150, 156)
        local v128 = {ZIndex = 47}
        local newVector2 = Vector2.new
        local x = v119 and 0.5 or 0
        v128.AnchorPoint = newVector2(x, 0.5)
        v128.Position = if v119 then UDim2.fromScale(0.5, 0.5) else UDim2.new(0, 10, 0.5, 0)
        v128.Parent = parent
        glyph("flag", 15, color3, v128)

        if not v119 then
            local ui2 = ui.new("TextLabel", {Name = "Text", Text = "REPORT", TextSize = 13, BackgroundTransparency = 1, ZIndex = 47, FontFace = fonts.Heavy, TextColor3 = colors.Text, Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -38, 1, 0), Parent = parent})
            a13.Loc.Fit(ui2, 9, 0)
        end

        parent.MouseEnter:Connect(
            function()
                --[[
                  line: 295
                  upvalues:
                    parent (copy, index: 1)
                    colors (copy, index: 2)
                ]]
                parent.BackgroundColor3 = colors.DangerDark
            end
        )
        parent.MouseLeave:Connect(
            function()
                --[[
                  line: 298
                  upvalues:
                    parent (copy, index: 1)
                    colors (copy, index: 2)
                ]]
                parent.BackgroundColor3 = colors.Raised
            end
        )
        parent.Activated:Connect(
            function()
                --[[
                  line: 301
                  upvalues:
                    pressReport (copy, index: 1)
                    id (copy, index: 2)
                ]]
                pressReport(id)
            end
        )

        return parent
    end

    local function makeRow(id)
        --[[
          name: makeRow
          line: 307
          upvalues:
            ui (copy, index: 1)
            v26 (ref,  index: 2)
            colors (copy, index: 3)
            v46 (copy, index: 4)
            theme (copy, index: 5)
            fonts (copy, index: 6)
            textColor3 (copy, index: 7)
            v81 (ref,  index: 8)
            showBans (copy, index: 9)
            PlayerCard (copy, index: 10)
        ]]
        local v134
        local ui2 = ui.new("Frame", {Name = "R_" .. id, Size = UDim2.new(1, 0, 0, v26.row), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = 40, (ui.Corner(10)), Parent = v46[1].list})
        local stroke = ui.Stroke(colors.Accent, 2, 0)
        stroke.Enabled = false
        stroke.Parent = ui2
        local stripe = ui.new("Frame", {Name = "Tribe", Position = UDim2.fromOffset(0, 8), Size = UDim2.new(0, 3, 1, -16), BackgroundColor3 = colors.Text, Visible = false, ZIndex = 42, (ui.Corner(2)), Parent = ui2})
        local img = ui.new("ImageLabel", {Name = "Img", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(v26.portrait, v26.portrait), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, ZIndex = 41, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local v139 = math.max(18, (math.floor(v26.portrait * 0.5)))
        local ui3 = ui.new("Frame", {Name = "Device", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(0, (6 + v26.portrait) + 3, 0.5, (v26.portrait / 2) + 2), Size = UDim2.fromOffset(v139, v139), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.15, Visible = false, ZIndex = 43, (ui.Corner(UDim.new(0.5, 0))), Parent = ui2})
        local deviceIcon = ui.new("ImageLabel", {Name = "Icon", BackgroundTransparency = 1, ZIndex = 44, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.74, 0.74), ImageColor3 = colors.Text, Parent = ui3})
        local subX = v26.portrait + 14

        if not (0 < v26.gear) then
            v134 = v26.k - 40
        else
            v134 = v26.gearX
        end

        local nameW = v134 - subX - 10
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
        local v148 = {Name = "Gear", AnchorPoint = if miniGear then Vector2.zero else Vector2.new(0, 0.5), Position = if miniGear then UDim2.new(0, subX, 0, 25) else UDim2.new(0, v26.gearX, 0.5, 0), Size = if miniGear then UDim2.fromOffset(nameW, miniGear) else UDim2.fromOffset(math.max(0, (v26.k - 40) - v26.gearX), v26.gear)}
        v148.Visible = 0 < v26.gear or miniGear ~= nil
        v148.ZIndex = 41
        v148[1] = (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))
        v148.Parent = ui2
        local gear = newUi("Frame", v148)
        local cells = {}

        for v151, v152 in {v26.k, v26.d, v26.a, v26.dmg} do
            local newUi2 = ui.new
            local v154 = {Text = "0", ZIndex = 41, FontFace = fonts.Display, TextSize = v26.text + 3, TextColor3 = colors.Text, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, v152, 0.5, 0)}
            local udim2FromOffset = UDim2.fromOffset
            local v156 = v151 ~= 4 and 60 or 80
            v154.Size = udim2FromOffset(v156, v26.row)
            v154.Parent = ui2
            cells[v151] = newUi2("TextLabel", v154)
        end

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 371
                  upvalues:
                    v81 (ref,  index: 1)
                    id (copy, index: 2)
                    showBans (copy, index: 3)
                ]]
                v81 = id
                showBans()
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 375
                  upvalues:
                    v81 (ref,  index: 1)
                    id (copy, index: 2)
                    showBans (copy, index: 3)
                ]]
                if v81 == id then
                    v81 = nil
                    showBans()
                end
            end
        )

        local banner = PlayerCard.Art({Name = "Banner", Scrim = "row", Strength = 0.8, ZIndex = 40, Parent = ui2, Corner = UDim.new(0, 10)})
        banner.Frame.Visible = false
        local v158 = PlayerCard.TitleLabel({Name = "Title", ZIndex = 41, AutomaticSize = Enum.AutomaticSize.X, Position = sub.Position, Size = UDim2.fromOffset(0, 14), Parent = ui2})
        ui.new("UISizeConstraint", {MaxSize = Vector2.new(math.floor(nameW * 0.6), 14), Parent = v158})
        local v159 = {gearKey = "", ban = nil, who = "", me = false, frame = ui2, stroke = stroke, stripe = stripe, img = img, device = ui3, deviceIcon = deviceIcon, name = name, sub = sub, nameW = nameW, gear = gear, cells = cells, banner = banner, title = v158, subX = subX}

        local function shiftSub()
            --[[
              name: shiftSub
              line: 387
              upvalues:
                miniGear (copy, index: 1)
                ui2 (copy, index: 2)
                v26 (ref,  index: 3)
                v158 (copy, index: 4)
                sub (copy, index: 5)
                subX (copy, index: 6)
                v159 (copy, index: 7)
            ]]
            if miniGear then
                return
            end

            local v161 = not (0 < ui2.AbsoluteSize.Y) and 1 or ui2.AbsoluteSize.Y / v26.row
            local v162 = not v158.Visible and 0 or math.ceil(v158.AbsoluteSize.X / math.max(v161, 0.01)) + 10
            sub.Position = UDim2.new(0, subX + v162, 0.5, 3)
            sub.Size = UDim2.fromOffset(math.max(0, v159.nameW - v162), 14)
        end

        v159.shiftSub = shiftSub
        v158:GetPropertyChangedSignal("AbsoluteSize"):Connect(shiftSub)
        v158:GetPropertyChangedSignal("Visible"):Connect(shiftSub)

        return v159
    end

    local function teamTribe(team)
        --[[
          name: teamTribe
          line: 403
        ]]
        local v165
        local tribe
        local v167 = {}
        local v168 = 0

        if type(team) ~= "table" or type(team.members) ~= "table" then
            v165 = {}
        else
            v165 = team.members
        end

        tribe = nil

        for _, v170 in v165 do
            local tribe2 = v170.tribe

            if type(tribe2) == "table" then
                if type(tribe2.id) ~= "number" then
                    continue
                end

                v167[tribe2.id] = (v167[tribe2.id] or 0) + 1

                if not (2 <= v167[tribe2.id]) or not (v168 < v167[tribe2.id]) then
                    continue
                end

                v168 = v167[tribe2.id]
                tribe = tribe2
            end
        end

        return tribe, v168
    end

    local v172 = {}

    state.MatchEvent:Connect(
        function(a173, a174)
            --[[
              line: 420
              upvalues:
                state (copy, index: 1)
                v172 (copy, index: 2)
            ]]
            if a173 == "MatchStart" and type(a174) == "table" then
                local holder
                local match = state.Match
                local mapId = match and match.mapId or a174.mapId or ""
                local text = tostring(mapId)

                if type(a174.holder) ~= "table" then
                    holder = false
                else
                    holder = a174.holder
                end

                v172[text] = holder
            end
        end
    )

    local v179 = false

    local function mapHolder(match)
        --[[
          name: mapHolder
          line: 428
          upvalues:
            v172 (copy, index: 1)
            a13 (copy, index: 2)
            v179 (ref,  index: 3)
        ]]
        local text = tostring((match.mapId or ""))
        local v183 = v172[text]
        if v183 ~= nil then
            return v183 or nil
        end

        local v184 = a13.Tribes and a13.Tribes.CachedTerritories()
        local map = v184 and v184.maps and v184.maps[text]
        if not map then
            if a13.Tribes and not v179 then
                v179 = true

                task.spawn(
                    function()
                        --[[
                          line: 443
                          upvalues:
                            a13 (copy, index: 1)
                            v179 (ref,  index: 2)
                        ]]
                        a13.Tribes.Territories(false)
                        v179 = false
                    end
                )
            end

            return nil
        end

        local tribe

        if map.holder then
            tribe = v184.tribes and v184.tribes[tostring(map.holder)]
        else
            tribe = nil
        end

        v172[text] = tribe or false

        return tribe
    end

    local function score(a188)
        --[[
          name: score
          line: 451
        ]]
        return ((tonumber(a188.kills) or 0) * 100) + (tonumber(a188.damage) or 0) + ((tonumber(a188.assists) or 0) * 40)
    end

    local function paintRow(a190, a191, a192: boolean, layoutOrder, a194, a195: boolean?)
        --[[
          name: paintRow
          line: 455
          upvalues:
            state (copy, index: 1)
            mod (ref,  index: 2)
            banButton (copy, index: 3)
            reportButton (copy, index: 4)
            v26 (ref,  index: 5)
            Tribes (copy, index: 6)
            colors (copy, index: 7)
            portraits (copy, index: 8)
            ui (copy, index: 9)
            TribeEmblem (copy, index: 10)
            GunGame (copy, index: 11)
            a13 (copy, index: 12)
            RankArt (copy, index: 13)
            PlayerCard (copy, index: 14)
            weaponIcon (copy, index: 15)
        ]]
        local v196
        local image
        local formattedText2
        local v199
        local v200
        local v201 = a191.id == state.MyId()
        a190.me = v201
        a190.who = tostring((a191.name or ""))

        if mod and not v201 and not a190.ban then
            a190.ban = banButton(a190, a191.id)
        end

        if not v201 and not a190.rep then
            local v202 = not mod and state.InMatch()
            if v202 then
                a190.rep = reportButton(a190, a191.id)
            end
        end

        if a190.ban and v26.gear == 0 then
            v196 = a190.nameW - 52 - 8
        else
            v196 = if a190.rep and v26.gear == 0 then a190.nameW - 34 - 8 else a190.nameW
        end

        a190.name.Size = UDim2.fromOffset(v196, v26.text + 2)
        a190.sub.Size = UDim2.fromOffset(v196, (v26.miniGear or 14))
        local visible = a194 ~= nil and type(a191.tribe) == "table" and a191.tribe.id == a194.id
        a190.stripe.Visible = visible

        if visible then
            a190.stripe.BackgroundColor3 = Tribes.Color(a194.color1)
        end

        local alive = a191.alive ~= false
        local v205 = a191.connected == false
        a190.frame.LayoutOrder = layoutOrder
        a190.stroke.Enabled = v201
        a190.frame.BackgroundColor3 = if v201 then colors.AccentDeep else colors.Void
        a190.frame.BackgroundTransparency = v201 and 0.4 or 0.45
        portraits.Apply(a190.img, a191, 60)

        if type(a191.device) ~= "string" then
            image = nil
        else
            image = ui.Assets.Devices[a191.device]
        end

        a190.device.Visible = image ~= nil

        if image then
            a190.deviceIcon.Image = image
        end

        local setTint = portraits.SetTint
        local img = a190.img
        local color3 = if alive then Color3.new(1, 1, 1) else Color3.fromRGB(110, 110, 120)
        local v209 = alive and 0 or 0.35
        setTint(img, color3, v209)
        local formattedText3 = ""

        if type(a191.tribe) == "table" and type(a191.tribe.tag) == "string" then
            formattedText3 = string.format("<font color=\"#%s\">%s</font> ", TribeEmblem.TagColor(a191.tribe.color1):ToHex(), TribeEmblem.Tag(a191.tribe.tag))
        end

        if not a195 or not v26.miniGear then
            formattedText2 = ""
        else
            local stringFormat = string.format
            local v212 = if layoutOrder == 1 then colors.Gold else colors.TextDim
            formattedText2 = stringFormat("<font color=\"#%s\">%s</font>  ", v212:ToHex(), GunGame.Ordinal(layoutOrder))
        end

        local name = a190.name
        local text = tostring((a191.name or "?"))

        if v201 then
            v199 = "  " .. a13.Loc.T("(you)")
        else
            v199 = ""
        end

        name.Text = formattedText2 .. formattedText3 .. text .. v199
        local name2 = a190.name

        if v205 then
            v200 = colors.TextMuted
        else
            v200 = if alive then colors.Text else colors.TextDim
        end

        name2.TextColor3 = v200
        local rankOf = RankArt.Ranks.RankOf
        local number = tonumber(a191.trophies) or 0
        local v218 = rankOf(number)
        local formattedText4 = string.format("<font color=\"#%s\">%s</font>", RankArt.Color(v218):ToHex(), RankArt.Ranks.Get(v218).name)

        if v26.miniGear then
            local rich = a13.Loc.Rich
            local sub = a190.sub
            local v222 = if a195 then `Lv {tonumber(a191.level) or 1}` else `Lv {tonumber(a191.level) or 1}  ·  ` .. formattedText4
            rich(sub, v222)
        elseif a195 then
            local stringFormat = string.format
            local v224 = if layoutOrder == 1 then colors.Gold else colors.Text
            v218 = stringFormat("<font color=\"#%s\">%s</font>", v224:ToHex(), GunGame.Ordinal(layoutOrder))
            local rich = a13.Loc.Rich
            local sub = a190.sub
            local formattedText = `  ·  Lv {tonumber(a191.level) or 1}`
            rich(sub, v218 .. formattedText .. (v205 and "  ·  left the match" or alive and "" or "  ·  respawning"))
        else
            local rich = a13.Loc.Rich
            local sub = a190.sub
            local formattedText = `Lv {tonumber(a191.level) or 1}  ·  `
            rich(sub, formattedText .. formattedText4 .. (v205 and "  ·  left the match"
                or alive and ""
                or "  ·  eliminated"))
        end

        local v231 = PlayerCard.BannerOf(a191)
        a190.banner.Frame.Visible = v231 ~= PlayerCard.DEFAULT_BANNER

        if a190.banner.Frame.Visible then
            a190.banner:Set(v231)
        end

        if v26.miniGear then
            a190.title.Visible = false
        else
            PlayerCard.SetTitle(a190.title, PlayerCard.TitleOf(a191))
            a190.title.Position = UDim2.new(0, a190.subX, 0.5, 3)
        end

        a190.shiftSub()
        local v232 = {tonumber(a191.kills) or 0, tonumber(a191.deaths) or 0, tonumber(a191.assists) or 0, tonumber(a191.damage)
            or 0}

        for v233, cell in a190.cells do
            local v235
            cell.Text = if v233 == 4 then ui.FormatCompact(v232[v233]) else tostring(v232[v233])

            if v233 == 1 and 0 < v232[1] then
                local v236 = if a192 then colors.Ally else colors.Enemy
                v235 = v236:Lerp(colors.Text, 0.35)
            else
                v235 = if alive then colors.Text else colors.TextDim
            end

            cell.TextColor3 = v235
        end

        if a195 then
            local v237
            local clampedValue = math.clamp((tonumber(a191.step) or 1), 1, GunGame.Steps())
            a190.cells[3].Text = string.format("%d/%d", clampedValue, GunGame.Steps())
            local cell = a190.cells[3]

            if GunGame.Steps() <= clampedValue then
                v237 = colors.Gold
            else
                v237 = if alive then colors.Text else colors.TextDim
            end

            cell.TextColor3 = v237
        end

        local v240 = if 0 < v26.gear then v26.gear else v26.miniGear or 0

        if 0 < v240 then
            local v241
            local armor

            if type(a191.loadout) ~= "table" or type(a191.loadout.items) ~= "table" then
                v241 = {}
            else
                v241 = a191.loadout.items
            end

            if type(a191.loadout) ~= "table" or type(a191.loadout.armor) ~= "string" then
                armor = nil
            else
                armor = a191.loadout.armor
            end

            local gearKey = table.concat(v241, ",") .. "|" .. tostring(armor)

            if gearKey ~= a190.gearKey then
                a190.gearKey = gearKey

                for _, child in a190.gear:GetChildren() do
                    if child:IsA("GuiObject") then
                        child:Destroy()
                    end
                end

                local values = table.clone(v241)

                if armor then
                    table.insert(values, armor)
                end

                for layoutOrder2, value in values do
                    if 6 < layoutOrder2 then
                        break
                    end

                    local newUi = ui.new
                    local v250 = {Name = "G" .. layoutOrder2, Size = UDim2.fromOffset(v240, v240), LayoutOrder = layoutOrder2, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.5, ZIndex = 41}
                    local corner = ui.Corner
                    local v252 = not (v240 < 30) and 8 or 6
                    v250[1] = (corner(v252))
                    v250.Parent = a190.gear
                    local parent = newUi("Frame", v250)
                    local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 42, Size = UDim2.fromScale(1, 1), Parent = parent})
                    weaponIcon.Set(ui2, value, {glow = false})
                end
            end
        end
    end

    local function paintFfa(match)
        --[[
          name: paintFfa
          line: 562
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
        local v258 = v46[1]
        v258.frame.Visible = true
        v258.bar.BackgroundColor3 = colors.Gold
        v258.crestHolder.Visible = false
        v258.chip.Visible = false
        v258.title.Text = a13.Loc.T("GUN GAME  ·  FREE FOR ALL")
        v258.title.TextColor3 = colors.Text
        v258.scorePill.BackgroundColor3 = colors.Gold
        v258.score.Text = string.format("%d WEAPONS", GunGame.Steps())
        v258.caps[3].Text = "STEP"
        local v259 = {}
        local v260 = state.MyId()

        for layoutOrder, v262 in GunGame.Standings(state.AllMembers(match)) do
            if type(v262) == "table" then
                local v263

                if type(v262.id) ~= "string" then
                    continue
                end

                v259[v262.id] = true

                if const v264 = v47[v262.id] then
                    v263 = v264
                else
                    v263 = makeRow(v262.id)
                    v47[v262.id] = v263
                end

                v263.frame.Parent = v258.list
                paintRow(v263, v262, v262.id == v260, layoutOrder, nil, true)
            end
        end

        for v265, v266 in v47 do
            if not v259[v265] then
                v266.frame:Destroy()
                v47[v265] = nil
            end
        end

        showBans()
    end

    local function paint()
        --[[
          name: paint
          line: 603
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
              line: 678
            ]]
            local v271 = ((tonumber(left.kills) or 0) * 100) + (tonumber(left.damage) or 0) + (tonumber(left.assists)
                or 0) * 40
            local v272 = ((tonumber(right.kills) or 0) * 100) + (tonumber(right.damage) or 0) + (tonumber(right.assists)
                or 0) * 40

            if v271 == v272 then
                return tostring(left.name) < tostring(right.name)
            end

            return v272 < v271
        end

        local match = state.Match

        if not match or type(match.teams) ~= "table" then
            return
        end

        local v274

        if state.IsFfa(match) then
            paintFfa(match)
            return
        end

        v46[2].frame.Visible = true
        v46[1].caps[3].Text = "A"
        v46[2].caps[3].Text = "A"
        local v275 = state.MyTeam()
        local v276 = {}

        if v275 ~= 1 then
            v274 = 1
        else
            v274 = 2
        end

        v276[1], v276[2] = v275, v274
        local v277 = {}
        local v278 = {}
        local v279 = {{}, {}}

        for v280, teamKey in v276 do
            local tribe, n = teamTribe(match.teams[teamKey])
            v278[v280] = tribe and {tribe = tribe, n = n} or nil
            local v284 = match.teams[teamKey] and match.teams[teamKey].members or {}

            for _, v286 in v284 do
                if type(v286.tribe) == "table" and type(v286.tribe.id) == "number" then
                    v279[v280][v286.tribe.id] = true
                end
            end
        end

        local visible = v278[1] ~= nil and v278[2] ~= nil and v278[1].tribe.id ~= v278[2].tribe.id
        parent2.Visible = visible
        parent:FindFirstChildOfClass("UIStroke").Color = if visible then Color3.fromRGB(255, 196, 80) else colors.Stroke
        parent:FindFirstChildOfClass("UIStroke").Transparency = visible and 0.45 or 0.85

        if visible then
            for index = 1, 2 do
                local tribe = v278[index].tribe
                v30[index]:Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                v42[index].Text = TribeEmblem.Tag(tribe.tag)
            end

            v29.Color = ColorSequence.new(Tribes.Color(v278[1].tribe.color1):Lerp(colors.Panel, 0.55), Tribes.Color(v278[2].tribe.color1):Lerp(colors.Panel, 0.55))
            local uppercaseText = string.upper((tostring(match.mapName or "this map")))
            local v291 = mapHolder(match)

            if v291 and (v291.id == v278[1].tribe.id or v291.id == v278[2].tribe.id) then
                parent4.Text = `{TribeEmblem.Tag(v291.tag)} DEFENDS {uppercaseText}`
            elseif v291 then
                parent4.Text = `{uppercaseText}  ·  HELD BY {(TribeEmblem.Tag(v291.tag))}`
            else
                parent4.Text = `GLORY DECIDES WHO HOLDS {uppercaseText}`
            end
        end

        for v292, teamKey in v276 do
            local team = match.teams[teamKey]
            local v295 = v46[v292]
            local v296 = teamKey == v275
            local v297 = if v296 then colors.Ally else colors.Enemy
            local v298 = v278[v292]
            v295.bar.BackgroundColor3 = v297
            v295.scorePill.BackgroundColor3 = v297
            local score = v295.score
            local score2 = team and team.score or 0
            score.Text = tostring(score2)
            v295.crestHolder.Visible = v298 ~= nil

            if v298 then
                local tribe = v298.tribe
                v295.crest:Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                v295.title.Text = string.format("<font color=\"#%s\">%s</font>  %s", TribeEmblem.TagColor(tribe.color1):ToHex(), TribeEmblem.Tag(tribe.tag), string.upper((tostring(tribe.name
                    or ""))))
                v295.title.TextColor3 = colors.Text
                local v302 = v279[3 - v292][tribe.id] == true
                v295.chip.Visible = true
                v295.chipText.Text = v302 and "SPLIT  ·  NO GLORY"
                    or string.format("×%s GLORY", (tostring(Tribes.STACK_MULT[math.clamp(v298.n, 1, 3)])))
                v295.chipText.TextColor3 = if v302 then colors.TextDim else Color3.fromRGB(255, 196, 80)
                v295.chip.BackgroundTransparency = v302 and 0.9 or 0.82
            else
                local title = v295.title
                local t = a13.Loc.T
                local stringUpper = string.upper
                local v306 = team and team.name or v296 and "Your team" or "Enemies"
                title.Text = t(stringUpper((tostring(v306))))
                v295.title.TextColor3 = v297:Lerp(colors.Text, 0.25)
                v295.chip.Visible = false
            end

            v298 = table.clone
            local v307 = team and team.members or {}
            v298 = v298(v307)
            table.sort(v298, compare)
            local v308

            for layoutOrder, v310 in v298 do
                if type(v310) == "table" then
                    if type(v310.id) ~= "string" then
                        continue
                    end

                    local v311
                    v277[v310.id] = true
                    v308 = v47[v310.id]

                    if v308 then
                        v311 = v308
                    else
                        v311 = makeRow(v310.id)
                        v47[v310.id] = v311
                    end

                    v311.frame.Parent = v295.list
                    local v312 = if v278[v292] then v278[v292].tribe else nil
                    paintRow(v311, v310, v296, layoutOrder, v312)
                end
            end
        end

        for v313, v314 in v47 do
            if not v277[v313] then
                v314.frame:Destroy()
                v47[v313] = nil
            end
        end

        showBans()
    end

    local function layout()
        --[[
          name: layout
          line: 707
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
        local v316 = if ui.Compact then v12 else v11

        if v316 ~= v26 then
            v26 = v316

            for v317, v318 in v47 do
                v318.frame:Destroy()
                v47[v317] = nil
            end
        end

        local v319 = ui.CanvasSize()
        parent.Size = UDim2.fromOffset(math.clamp(v319.X - 24, math.min(v26.width, 240), v26.width), 0)
        local compact = ui.Compact

        if const uiPadding = parent:FindFirstChildOfClass("UIPadding") then
            local newUDim = UDim.new
            local v323 = compact and 10 or 14
            uiPadding.PaddingTop = newUDim(0, v323)
            newUDim = UDim.new
            local v324 = compact and 10 or 16
            uiPadding.PaddingBottom = newUDim(0, v324)
        end

        if const uiListLayout = parent:FindFirstChildOfClass("UIListLayout") then
            local newUDim = UDim.new
            local v327 = compact and 6 or 10
            uiListLayout.Padding = newUDim(0, v327)
        end

        local newUDim2 = UDim2.new
        local v329 = compact and 50 or 60
        parent2.Size = newUDim2(1, 0, 0, v329)
        newUDim2 = UDim2.new
        local v330 = compact and 4 or 8
        parent3.Position = newUDim2(0.5, 0, 0, v330)
        newUDim2 = UDim2.new
        local v331 = compact and 30 or 36
        parent4.Position = newUDim2(0.5, 0, 0, v331)
        placeColumns()
    end

    local function allowed()
        --[[
          name: allowed
          line: 736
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

    update = function()
        --[[
          name: update
          line: 742
          upvalues:
            v78 (ref,  index: 1)
            v76 (ref,  index: 2)
            v77 (ref,  index: 3)
            state (copy, index: 4)
            localPlayer (copy, index: 5)
            menuManager (copy, index: 6)
            parent (copy, index: 7)
            layout (copy, index: 8)
            paint (copy, index: 9)
            ui (copy, index: 10)
            askMod (copy, index: 11)
            v81 (ref,  index: 12)
            v85 (ref,  index: 13)
            mod (ref,  index: 14)
            v84 (ref,  index: 15)
            showBans (copy, index: 16)
            ui3 (copy, index: 17)
            ui2 (copy, index: 18)
        ]]
        local v333

        if v78 == nil then
            v333 = v76 or v77
        else
            v333 = v78
        end

        local v334 = v333
            and (v78 == true
                or state.SeesMatch()
                    and state.Phase() ~= "MatchEnd"
                    and localPlayer:GetAttribute("ReplayPlaying") ~= true
                    and menuManager.Current() == nil)
        if not v334 then
            local v335 = state.SeesMatch()
                and state.Phase() ~= "MatchEnd"
                and localPlayer:GetAttribute("ReplayPlaying") ~= true
                and menuManager.Current() == nil
            v77 = if v335 then v77 else false
        end

        if v334 and not parent.Visible then
            layout()
            paint()
            parent.Visible = true
            ui.Pop(parent, 0.97)
        elseif v334 then
            paint()
        else
            parent.Visible = false
        end

        if parent.Visible then
            askMod()
        else
            v81 = nil
            v85 = false
        end

        local v336 = state.Phase()
        local v337 = not state.IsAlive() or v336 ~= "Live" and v336 ~= "Overtime"
        local v338 = not mod and state.InMatch()
        v338 = v338 and not ui.Touch and (v85 or v337)
        local v339 = false
        local v340 = parent.Visible
        if v340 then
            if mod then
                v339 = true
            else
                v340 = v338

                if v340 then
                    v339 = true
                end
            end
        end

        if v339 then
            v340 = not v77
            v340 = v340 and not ui.Gamepad
        end

        if v340 ~= v84 then
            v84 = v340

            if v340 then
                menuManager.PushMouse("TabListMod")
            else
                menuManager.PopMouse("TabListMod")
            end
        end

        showBans()
        local v341 = parent.Visible
        if v341 then
            v341 = not mod and state.InMatch()
            v341 = v341 and not v340 and not v77 and not ui.Touch and not ui.Gamepad
        end

        ui3.Visible = v341
        ui2.ZIndex = mod and 39 or 45
        local visible = parent.Visible and v77
        ui2.Visible = visible

        if ui2.Visible then
            task.defer(
                function()
                    --[[
                      line: 785
                      upvalues:
                        ui (copy, index: 1)
                        ui2 (copy, index: 2)
                        parent (copy, index: 3)
                    ]]
                    local v343 = math.max(ui.Scale, 0.01)
                    ui2.Position = parent.Position
                    ui2.Size = UDim2.fromOffset(parent.AbsoluteSize.X / v343, parent.AbsoluteSize.Y / v343)
                end
            )
        end
    end

    userInputService.InputBegan:Connect(
        function(input: InputObject)
            --[[
              line: 794
              upvalues:
                parent (copy, index: 1)
                v76 (ref,  index: 2)
                v85 (ref,  index: 3)
                mod (ref,  index: 4)
                state (copy, index: 5)
                update (ref,  index: 6)
            ]]
            if input.UserInputType == Enum.UserInputType.MouseButton2 and parent.Visible and v76 and not v85 then
                local v345 = not mod and state.InMatch()
                if v345 then
                    v85 = true
                    update()
                end
            end
        end
    )

    state.AttrChanged:Connect(
        function(a346)
            --[[
              line: 800
              upvalues:
                parent (copy, index: 1)
                update (ref,  index: 2)
            ]]
            if a346 == "Alive" and parent.Visible then
                update()
            end
        end
    )

    child.OnInput(
        "Began",
        function(a347, a348)
            --[[
              line: 806
              upvalues:
                userInputService (copy, index: 1)
                child (copy, index: 2)
                state (copy, index: 3)
                v76 (ref,  index: 4)
                update (ref,  index: 5)
            ]]
            local v349, v350 = false, false

            if userInputService:GetFocusedTextBox() then
                return
            end

            if child.ActionOf(a347) == "Scoreboard" then
                if a348 then
                    v349 = true
                else
                    v350 = true
                end
            else
                v349 = true
            end

            if v349 and child.IsPad(a347, "Scoreboard") and state.SeesMatch() and not child.PadBlocked() then
                v350 = true
            end

            if v350 then
                v76 = true
                update()
            end
        end
    )

    child.OnInput(
        "Ended",
        function(a351)
            --[[
              line: 817
              upvalues:
                child (copy, index: 1)
                v76 (ref,  index: 2)
                update (ref,  index: 3)
            ]]
            if child.ActionOf(a351) == "Scoreboard" or child.IsPad(a351, "Scoreboard") then
                v76 = false
                update()
            end
        end
    )

    local function hookScoreboard()
        --[[
          name: hookScoreboard
          line: 824
          upvalues:
            a13 (copy, index: 1)
            ui (copy, index: 2)
            v77 (ref,  index: 3)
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
                  line: 830
                  upvalues:
                    v77 (ref, index: 1)
                    update (ref, index: 2)
                ]]
                v77 = not v77
                update()
            end
        )
    end

    hookScoreboard()

    ui2.Activated:Connect(
        function()
            --[[
              line: 836
              upvalues:
                v77 (ref, index: 1)
                update (ref, index: 2)
            ]]
            if v77 then
                v77 = false
                update()
            end
        end
    )

    state.MatchChanged:Connect(
        function()
            --[[
              line: 843
              upvalues:
                hookScoreboard (copy, index: 1)
                parent (copy, index: 2)
                v76 (ref,  index: 3)
                v77 (ref,  index: 4)
                update (ref,  index: 5)
            ]]
            hookScoreboard()

            if parent.Visible or v76 or v77 then
                update()
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 849
              upvalues:
                v76 (ref, index: 1)
                v77 (ref, index: 2)
                update (ref, index: 3)
            ]]
            v76 = false
            v77 = false
            update()
        end
    )

    state.WatchChanged:Connect(
        function()
            --[[
              line: 853
              upvalues:
                v76 (ref, index: 1)
                v77 (ref, index: 2)
                update (ref, index: 3)
            ]]
            v76 = false
            v77 = false
            update()
        end
    )

    menuManager.Changed:Connect(
        function()
            --[[
              line: 857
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
              line: 861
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
              line: 866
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

    a13.Debug.tablist = function(a355, a356, key)
        --[[
          line: 874
          upvalues:
            v78 (ref,  index: 1)
            mod (ref,  index: 2)
            timestamp (ref,  index: 3)
            v47 (copy, index: 4)
            v82 (ref,  index: 5)
            a13 (copy, index: 6)
            v81 (ref,  index: 7)
            pressReport (copy, index: 8)
            v85 (ref,  index: 9)
            v77 (ref,  index: 10)
            update (ref,  index: 11)
            parent (copy, index: 12)
            v84 (ref,  index: 13)
            ui3 (copy, index: 14)
        ]]
        if a356 ~= nil then
            if a356 == "mod" then
                mod = key == true

                if mod then
                    timestamp = -math.huge
                else
                    timestamp = os.clock()
                end
            elseif a356 == "ban" and type(key) == "string" then
                local v358 = v47[key]

                if not v82 and v358 and mod then
                    v82 = true

                    task.spawn(
                        function()
                            --[[
                              line: 229
                              upvalues:
                                a13 (copy, index: 1)
                                key (copy, index: 2)
                                v358 (copy, index: 3)
                                v82 (ref,  index: 4)
                            ]]
                            local v359, v360, v361 = a13.Remotes.Invoke("ModAction", "RowBan", key, v358.who)
                            v82 = false

                            if not v359 then
                                a13.Toast("Couldn't reach the server. Try again.", "error")
                                return
                            end

                            if v360 ~= true and type(v361) == "string" and v361 ~= "" then
                                a13.Toast(v361, "error")
                            end
                        end
                    )
                end
            elseif a356 == "hover" then
                if type(key) ~= "string" then
                    v81 = nil
                else
                    v81 = key
                end
            elseif a356 == "report" and type(key) == "string" then
                pressReport(key)
            elseif a356 == "cursor" then
                v85 = key == true
            elseif a356 == "tap" then
                v77 = key == true
            end
        else
            v78 = if a355 ~= nil then a355 == true and true or false else nil
        end

        update()
        local bans = {}
        local reports = {}

        for v364, v365 in v47 do
            if v365.ban then
                bans[v364] = v365.ban.Visible
            end

            if v365.rep then
                reports[v364] = v365.rep.Visible
            end
        end

        return {visible = parent.Visible, rows = #parent:GetDescendants(), mod = mod, bans = bans, reports = reports, cursor = v84, hint = ui3.Visible}
    end
end

return v10