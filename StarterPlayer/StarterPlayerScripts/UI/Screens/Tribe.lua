local players = game:GetService("Players")
local guiService = game:GetService("GuiService")
local httpService = game:GetService("HttpService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local shared = replicatedStorage:WaitForChild("Shared")
local childName = "Tribes"
local child = require(shared:WaitForChild(childName))
local TribeArt = require(shared:WaitForChild("TribeArt"))
local TribeMapGrid = require(shared:WaitForChild("TribeMapGrid"))
local v10 = {}
local v11 = {left = 360, gap = 20, row = 64, text = 18, sub = 14, tab = 40, cell = 58, swatch = 34, hero = 214}
local v12 = {left = 320, gap = 14, row = 60, text = 17, sub = 13, tab = 40, cell = 50, swatch = 30, hero = 132}
local textColor3 = Color3.fromRGB(142, 149, 166)
local backgroundColor3 = Color3.fromRGB(10, 11, 15)
local textColor32 = Color3.fromRGB(255, 186, 46)
Color3.fromRGB(150, 98, 10)
local v16 = {chief = {text = "CHIEF", color = Color3.fromRGB(196, 136, 20)}, elder = {text = "ELDER", color = Color3.fromRGB(28, 110, 220)}}
local v17 = {open = "OPEN", request = "REQUEST", invite = "INVITE ONLY"}
local v18 = {open = "Anyone can join", request = "Players ask, Elders accept", invite = "Only players you invite"}
local v19 = {0, 5, 10, 20, 30, 50}

local function ago(a21)
    --[[
      name: ago
      line: 53
    ]]
    if type(a21) ~= "number" or a21 <= 0 then
        return ""
    end

    local v22 = math.max(0, os.time() - a21)

    if v22 < 60 then
        return "just now"
    end

    if v22 < 3600 then
        return (`{v22 // 60}m ago`)
    end

    if v22 < 86400 then
        return (`{v22 // 3600}h ago`)
    end

    return (`{v22 // 86400}d ago`)
end

local function untilText(a24)
    --[[
      name: untilText
      line: 68
    ]]
    if type(a24) ~= "number" then
        return ""
    end

    local v25 = math.max(0, a24 - os.time())

    if 86400 <= v25 then
        return (`{v25 // 86400}d {(v25 % 86400) // 3600}h`)
    end

    if 3600 <= v25 then
        return (`{v25 // 3600}h {(v25 % 3600) // 60}m`)
    end

    return (`{(math.max(1, v25 // 60))}m`)
end

function v10.Init(a26)
    --[[
      name: Init
      line: 81
      upvalues:
        players (copy, index: 1)
        v12 (copy, index: 2)
        v11 (copy, index: 3)
        textColor3 (copy, index: 4)
        httpService (copy, index: 5)
        guiService (copy, index: 6)
        backgroundColor3 (copy, index: 7)
        child (copy, index: 8)
        textColor32 (copy, index: 9)
        untilText (copy, index: 10)
        v16 (copy, index: 11)
        v17 (copy, index: 12)
        ago (copy, index: 13)
        TribeMapGrid (copy, index: 14)
        TribeArt (copy, index: 15)
        v18 (copy, index: 16)
        v19 (copy, index: 17)
    ]]
    local v27
    local ui = a26.UI
    local theme = a26.Theme
    local state = a26.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local tribes = a26.Tribes
    local menuManager = a26.MenuManager
    local localPlayer = players.LocalPlayer
    local udim2FromOffset = UDim2.fromOffset

    if ui.Compact then
        v27 = v12
    else
        v27 = v11
    end

    local TribeEmblem = require(script.Parent.Parent:WaitForChild("TribeEmblem"))
    TribeEmblem.Init(ui)
    local glow = ui.Assets.Icons.Glow
    local v39 = ui.Window(
        {
            Name = "Tribe",
            Title = "TRIBES",
            Subtitle = "Play together, earn Glory, hold the maps",
            HeaderHeight = 80,
            Size = udim2FromOffset(1180, 700),
            Parent = a26.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 100
                  upvalues:
                    menuManager (copy, index: 1)
                ]]
                menuManager.Close("Tribe")
            end)
        }
    )
    local content = v39.Content
    ui.SelectionRing(v39.Root)
    local ui2 = ui.new("TextLabel", {Name = "HeadInfo", Text = "", RichText = true, TextSize = 15, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -96, 0, 34), Size = udim2FromOffset(320, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = v39.Header})
    local v42 = nil
    local v43 = false
    local v44 = nil
    local v45 = nil

    local function roleIn(a47)
        --[[
          name: roleIn
          line: 128
          upvalues:
            localPlayer (copy, index: 1)
            tribes (copy, index: 2)
        ]]
        local v48

        if type(a47) ~= "table" or type(a47.membersList) ~= "table" then
            v48 = {}
        else
            v48 = a47.membersList
        end

        for _, v50 in v48 do
            if v50.userId == localPlayer.UserId then
                return (tostring(v50.role))
            end
        end

        return if const v51 = tribes.Mine() then v51.role else "member"
    end

    do
        local function myTribe()
            --[[
              name: myTribe
              line: 137
              upvalues:
                v42 (ref,  index: 1)
                roleIn (copy, index: 2)
                tribes (copy, index: 3)
            ]]
            local tribe = v42 and v42.tribe

            if type(tribe) ~= "table" then
                return tribes.Mine()
            end

            return {id = tribe.id, role = roleIn(tribe)}
        end
    end

    local timestamp = -math.huge

    do
        local function settled()
            --[[
              name: settled
              line: 145
              upvalues:
                timestamp (ref, index: 1)
            ]]
            return 0.5 <= os.clock() - timestamp
        end
    end

    local function label(a57)
        --[[
          name: label
          line: 150
          upvalues:
            fonts (copy, index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local values
        local values2 = table.clone(a57)

        if (values2.Name == "Name" or values2.Name == "Tag") and values2.AutoLocalize == nil then
            values2.AutoLocalize = false
        end

        values2.FontFace = values2.FontFace or fonts.Bold
        values = values2
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
        values.TextTruncate = values.TextTruncate or Enum.TextTruncate.AtEnd

        return ui.new("TextLabel", values)
    end

    local function caps(text, options)
        --[[
          name: caps
          line: 164
          upvalues:
            label (copy, index: 1)
            fonts (copy, index: 2)
            colors (copy, index: 3)
        ]]
        local v63 = options or {}
        local v64 = {Name = v63.Name or "Caption", Text = text, FontFace = fonts.Heavy, TextSize = v63.TextSize or 12, TextColor3 = v63.TextColor3
            or colors.TextMuted, TextXAlignment = v63.TextXAlignment or Enum.TextXAlignment.Left}
        local v65 = v63.Size or UDim2.new(1, 0, 0, 14)
        v64.Size = v65
        v64.Position = v63.Position
        v64.AnchorPoint = v63.AnchorPoint
        v64.LayoutOrder = v63.LayoutOrder or 0
        v64.ZIndex = v63.ZIndex
        v64.Parent = v63.Parent

        return label(v64)
    end

    local function section(text: string, a68, a69, layoutOrder, parent, a72)
        --[[
          name: section
          line: 183
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            textColor3 (copy, index: 4)
            label (copy, index: 5)
            fonts (copy, index: 6)
        ]]
        local parent2 = ui.new("Frame", {Name = "Section_" .. text, Size = UDim2.new(1, -6, 0, 22), LayoutOrder = layoutOrder, Parent = parent})
        local newUi = ui.new
        local v75 = {Name = "Bar", Size = udim2FromOffset(4, 16), Position = udim2FromOffset(0, 3), BackgroundColor3 = a72
            or colors.Accent, [1] = (ui.Corner(2)), Parent = parent2}
        newUi("Frame", v75)
        local text2 = string.format("<font color=\"#%s\">%s</font>", colors.TextDim:ToHex(), string.upper(text))

        if a68 ~= nil then
            text2 ..= string.format("  <font color=\"#%s\">·  %s</font>", colors.TextMuted:ToHex(), (tostring(a68)))
        end

        if a69 and a69 ~= "" then
            text2 ..= string.format("    <font color=\"#%s\" weight=\"600\">%s</font>", textColor3:ToHex(), a69)
        end

        label({Name = "Text", RichText = true, TextSize = 15, Text = text2, FontFace = fonts.Heavy, Position = udim2FromOffset(12, 0), Size = UDim2.new(1, -12, 1, 0), Parent = parent2})

        return parent2
    end

    local function card(name, parent, options)
        --[[
          name: card
          line: 197
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
        ]]
        local v81 = options or {}
        local newUi = ui.new
        local v83 = {Name = name, BackgroundColor3 = v81.Color or colors.PanelHi, BackgroundTransparency = v81.Transparency
            or 0.35}
        local udim2 = v81.Size or UDim2.new(1, -6, 0, 0)
        v83.Size = udim2
        v83.AutomaticSize = v81.AutomaticSize or Enum.AutomaticSize.Y
        v83.LayoutOrder = v81.LayoutOrder or 0
        v83[1], v83[2] = ui.Corner(12), (ui.Stroke(colors.Stroke, 1, 0.92))
        v83.Parent = parent

        return newUi("Frame", v83)
    end

    local function column(name: string, parent, a88: number)
        --[[
          name: column
          line: 216
          upvalues:
            ui (copy, index: 1)
        ]]
        return ui.new("ScrollingFrame", {Name = name, ScrollBarThickness = 3, Selectable = false, ui.List(Enum.FillDirection.Vertical, a88
            or 10), (ui.Padding(4, 8, 10, 4)), Parent = parent})
    end

    local function clear(a90)
        --[[
          name: clear
          line: 229
        ]]
        for _, child in a90:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end
    end

    do
        local function sigOf(a94)
            --[[
              name: sigOf
              line: 237
              upvalues:
                httpService (copy, index: 1)
            ]]
            local success, result = pcall(httpService.JSONEncode, httpService, a94)
            if success then
                return result
            end

            return (tostring(os.clock()))
        end
    end

    local function smallButton(text, style: string, parent, callback, options)
        --[[
          name: smallButton
          line: 242
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            timestamp (ref,  index: 3)
        ]]
        local v103 = options or {}
        local button = ui.Button
        local v105 = {Radius = 10, Name = v103.Name or text, Text = text, Style = style, TextSize = v103.TextSize
            or 16, Icon = v103.Icon}
        local v106 = v103.Size or udim2FromOffset((v103.Width or 104), (v103.Height or 40))
        v105.Size = v106
        v105.LayoutOrder = v103.LayoutOrder or 0
        v105.AnchorPoint = v103.AnchorPoint
        v105.Position = v103.Position
        v105.Parent = parent
        local v107 = button(v105)

        v107.Activated:Connect(
            function()
                --[[
                  line: 257
                  upvalues:
                    timestamp (ref,  index: 1)
                    callback (copy, index: 2)
                ]]
                if 0.5 <= os.clock() - timestamp then
                    callback()
                end
            end
        )

        if v103.Enabled == false then
            v107:SetEnabled(false)
        end

        return v107
    end

    do
        local function tagText(a109)
            --[[
              name: tagText
              line: 268
              upvalues:
                TribeEmblem (copy, index: 1)
            ]]
            local v110
            local tag = TribeEmblem.Tag

            if type(a109) ~= "table" then
                v110 = a109
            else
                v110 = a109.tag
            end

            return tag(v110)
        end
    end

    do
        local function tribeLine(a113)
            --[[
              name: tribeLine
              line: 273
              upvalues:
                TribeEmblem (copy, index: 1)
            ]]
            local v114
            local stringFormat = string.format
            local v116 = TribeEmblem.TagColor(a113.color1):ToHex()
            local tag = TribeEmblem.Tag

            if type(a113) ~= "table" then
                v114 = a113
            else
                v114 = a113.tag
            end

            return stringFormat("<font color=\"#%s\">%s</font>  %s", v116, tag(v114), (tostring(a113.name or "")))
        end
    end

    local function heroTile(parent, a120, layoutOrder: number)
        --[[
          name: heroTile
          line: 278
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            glow (copy, index: 3)
        ]]
        local parent2 = ui.new("Frame", {Name = "Hero", Size = UDim2.new(1, 0, 0, a120), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, LayoutOrder = layoutOrder, (ui.Corner(12)), Parent = parent})
        local v123 = ui.Gradient(colors.Accent, colors.Panel, 115)
        v123.Parent = parent2
        local v124 = ui.Image(glow, {Name = "Glow", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.46), Size = UDim2.fromScale(1.15, 1.35), Parent = parent2})
        local accent = colors.Accent
        v123.Color = ColorSequence.new(accent:Lerp(colors.Panel, 0.45), colors.Panel:Lerp(colors.PanelLo, 0.5))
        v124.ImageColor3 = accent

        return parent2,
            function(imageColor3)
                --[[
                  name: tint
                  line: 291
                  upvalues:
                    v123 (copy, index: 1)
                    colors (copy, index: 2)
                    v124 (copy, index: 3)
                ]]
                v123.Color = ColorSequence.new(imageColor3:Lerp(colors.Panel, 0.45), colors.Panel:Lerp(colors.PanelLo, 0.5))
                v124.ImageColor3 = imageColor3
            end
    end

    local function statTile(parent, text: string, layoutOrder: number)
        --[[
          name: statTile
          line: 300
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            label (copy, index: 3)
            fonts (copy, index: 4)
            udim2FromOffset (copy, index: 5)
            caps (copy, index: 6)
        ]]
        local textSize
        local parent2 = ui.new("Frame", {Name = "Stat_" .. text, Size = UDim2.new(0.3333333333333333, -6, 1, 0), LayoutOrder = layoutOrder, BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.35, (ui.Corner(10)), Parent = parent})
        local v133 = {Name = "Value", Text = "-", FontFace = fonts.Display}

        if ui.Compact then
            textSize = 20
        else
            textSize = 24
        end

        v133.TextSize = textSize
        v133.TextXAlignment = Enum.TextXAlignment.Center
        local v134 = ui.Compact and 5 or 8
        v133.Position = udim2FromOffset(0, v134)
        v133.Size = UDim2.new(1, 0, 0, 26)
        v133.Parent = parent2
        local v135 = label(v133)
        caps(text, {TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.new(0, 0, 1, -22), Size = UDim2.new(1, 0, 0, 14), Parent = parent2})

        return v135
    end

    local parent = ui.new("Frame", {Name = "Tabs", Size = UDim2.new(1, 0, 0, v27.tab), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = content})
    local parent2 = ui.new("Frame", {Name = "Pages", Position = udim2FromOffset(0, v27.tab + 14), Size = UDim2.new(1, 0, 1, -(v27.tab + 14)), Parent = content})
    local v138 = {}
    local v139 = {}
    local target = nil
    local v141 = {}

    local function makeTab(name: string, text: string, a145: string)
        --[[
          name: makeTab
          line: 334
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            v27 (ref,  index: 3)
            colors (copy, index: 4)
            theme (copy, index: 5)
            parent (copy, index: 6)
            fonts (copy, index: 7)
            parent2 (copy, index: 8)
            v138 (copy, index: 9)
        ]]
        local ui2 = ui.new("TextButton", {Name = name, Text = "", AutoButtonColor = false, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, v27.tab), BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.4, ui.Corner(theme.Radius.Pill), ui.Padding(0, 18, 0, 14), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
        local icon = ui.Glyph(a145, 20, colors.TextDim, {LayoutOrder = 1, Parent = ui2})
        local text2 = ui.new("TextLabel", {Name = "Text", TextSize = 16, LayoutOrder = 2, Text = text, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Parent = ui2})
        local page = ui.new("Frame", {Visible = false, Name = name, Size = UDim2.fromScale(1, 1), Parent = parent2})
        local v150 = {button = ui2, text = text2, icon = icon, page = page}
        v138[name] = v150

        return v150
    end

    local function paintTabs()
        --[[
          name: paintTabs
          line: 366
          upvalues:
            v138 (copy, index: 1)
            target (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        for v152, v153 in v138 do
            local v154 = v152 == target
            v153.button.BackgroundColor3 = if v154 then colors.Accent else colors.Raised
            v153.button.BackgroundTransparency = v154 and 0 or 0.4
            v153.text.TextColor3 = if v154 then colors.Text else colors.TextDim
            v153.icon.TextColor3 = if v154 then colors.Text else colors.TextDim
        end
    end

    local function showTab(a156)
        --[[
          name: showTab
          line: 376
          upvalues:
            v138 (copy, index: 1)
            target (ref,  index: 2)
            paintTabs (copy, index: 3)
            ui (copy, index: 4)
            v141 (copy, index: 5)
        ]]
        if not v138[a156] then
            return
        end

        local v157 = target
        target = a156

        for v158, v159 in v138 do
            v159.page.Visible = v158 == a156
        end

        paintTabs()

        if v157 ~= a156 then
            ui.SlideIn(v138[a156].page, Vector2.new(0, 12), TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), UDim2.new())
        end

        if v141[a156] then
            task.spawn(v141[a156])
        end
    end

    local function setTabs(tabs)
        --[[
          name: setTabs
          line: 394
          upvalues:
            v139 (ref,  index: 1)
            v138 (copy, index: 2)
            target (ref,  index: 3)
            showTab (copy, index: 4)
        ]]
        v139 = tabs

        for target2, v163 in v138 do
            local index = table.find(tabs, target2)
            v163.button.Visible = index ~= nil
            v163.button.LayoutOrder = index or 99
        end

        if (not target or not table.find(tabs, target)) and target ~= "Form" and target ~= "View" then
            showTab(tabs[1])
        end
    end

    local tab = makeTab("Find", "FIND A TRIBE", "magnifying-glass")
    local tab2 = makeTab("Overview", "MY TRIBE", "shield-check")
    local tab3 = makeTab("Members", "MEMBERS", "three-people")
    local tab4 = makeTab("Leaderboard", "LEADERBOARD", "trophy")
    local tab5 = makeTab("Territories", "TERRITORIES", "location-pin-map")
    local tab6 = makeTab("Form", "", "pencil")
    tab6.button.Visible = false
    local tab7 = makeTab("View", "", "eye")
    tab7.button.Visible = false

    for v172, v173 in v138 do
        v173.button.Activated:Connect(
            function()
                --[[
                  line: 418
                  upvalues:
                    target (ref,  index: 1)
                    v172 (copy, index: 2)
                    timestamp (ref,  index: 3)
                    a26 (copy, index: 4)
                    showTab (copy, index: 5)
                ]]
                if target ~= v172 and 0.5 <= os.clock() - timestamp then
                    a26.Sounds.Play("Click")
                    showTab(v172)
                end
            end
        )

        v173.button.MouseEnter:Connect(
            function()
                --[[
                  line: 424
                  upvalues:
                    target (ref,  index: 1)
                    v172 (copy, index: 2)
                    ui (copy, index: 3)
                    v173 (copy, index: 4)
                    theme (copy, index: 5)
                ]]
                if target ~= v172 and not ui.Touch then
                    ui.Tween(v173.button, theme.Tween.Fast, {BackgroundTransparency = 0.15})
                end
            end
        )

        v173.button.MouseLeave:Connect(
            function()
                --[[
                  line: 429
                  upvalues:
                    ui (copy, index: 1)
                    v173 (copy, index: 2)
                    theme (copy, index: 3)
                    target (ref,  index: 4)
                    v172 (copy, index: 5)
                ]]
                local backgroundTransparency
                local tween = ui.Tween
                local button = v173.button
                local fast = theme.Tween.Fast
                local v178 = {}

                if target ~= v172 then
                    backgroundTransparency = 0.4
                else
                    backgroundTransparency = 0
                end

                v178.BackgroundTransparency = backgroundTransparency
                tween(button, fast, v178)
            end
        )
    end

    local parent3 = ui.new("TextButton", {Name = "DialogDim", Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, Visible = false, ZIndex = 20, Selectable = false, (ui.Corner(16)), Parent = v39.Body})
    local parent4 = ui.new("Frame", {Name = "Dialog", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(460, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = colors.Panel, ZIndex = 21, ui.Corner(16), ui.Stroke(colors.Stroke, 1, 0.85), ui.Padding(22, 22, 22, 22), (ui.List(Enum.FillDirection.Vertical, 12)), Parent = parent3})
    local dialog = false
    local timestamp2 = 0

    do
        local function closeDialog()
            --[[
              name: closeDialog
              line: 464
              upvalues:
                dialog (ref,  index: 1)
                parent3 (copy, index: 2)
                clear (copy, index: 3)
                parent4 (copy, index: 4)
                ui (copy, index: 5)
                menuManager (copy, index: 6)
            ]]
            dialog = false
            parent3.Visible = false
            clear(parent4)

            if ui.Gamepad then
                menuManager.Reselect()
            end
        end
    end

    parent3.Activated:Connect(
        function()
            --[[
              line: 472
              upvalues:
                timestamp2 (ref,  index: 1)
                dialog (ref,  index: 2)
                parent3 (copy, index: 3)
                clear (copy, index: 4)
                parent4 (copy, index: 5)
                ui (copy, index: 6)
                menuManager (copy, index: 7)
            ]]
            if 0.3 < os.clock() - timestamp2 then
                dialog = false
                parent3.Visible = false
                clear(parent4)

                if ui.Gamepad then
                    menuManager.Reselect()
                end
            end
        end
    )

    local function openDialog(text: string, text2, a187, callback)
        --[[
          name: openDialog
          line: 478
          upvalues:
            clear (copy, index: 1)
            parent4 (copy, index: 2)
            dialog (ref,  index: 3)
            timestamp2 (ref,  index: 4)
            parent3 (copy, index: 5)
            label (copy, index: 6)
            fonts (copy, index: 7)
            colors (copy, index: 8)
            ui (copy, index: 9)
            menuManager (copy, index: 10)
            guiService (copy, index: 11)
        ]]
        local instance
        clear(parent4)
        dialog = true
        timestamp2 = os.clock()
        parent3.Visible = true
        label({Name = "Title", TextSize = 26, ZIndex = 22, LayoutOrder = 1, Text = text, FontFace = fonts.Display, Size = UDim2.new(1, 0, 0, 30), Parent = parent4})

        if text2 and text2 ~= "" then
            label({Name = "Text", TextSize = 17, TextWrapped = true, ZIndex = 22, LayoutOrder = 2, Text = text2, FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextTruncate = Enum.TextTruncate.None, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), Parent = parent4})
        end

        if callback then
            local ui2 = ui.new("Frame", {Name = "Extra", LayoutOrder = 3, ZIndex = 22, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = parent4})
            callback(ui2)
        end

        local parent = ui.new("Frame", {Name = "Buttons", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 4, (ui.List(Enum.FillDirection.Vertical, 8)), Parent = parent4})
        instance = nil

        for layoutOrder, v193 in a187 do
            local v194 = ui.Button({TextSize = 18, ZIndex = 23, Name = "B" .. layoutOrder, Text = v193.text, Style = v193.style
                or "Dark", Size = UDim2.new(1, 0, 0, 48), LayoutOrder = layoutOrder, Parent = parent})

            v194.Activated:Connect(
                function()
                    --[[
                      line: 515
                      upvalues:
                        timestamp2 (ref,  index: 1)
                        dialog (ref,  index: 2)
                        parent3 (copy, index: 3)
                        clear (copy, index: 4)
                        parent4 (copy, index: 5)
                        ui (copy, index: 6)
                        menuManager (copy, index: 7)
                        v193 (copy, index: 8)
                    ]]
                    if os.clock() - timestamp2 < 0.25 then
                        return
                    end

                    dialog = false
                    parent3.Visible = false
                    clear(parent4)

                    if ui.Gamepad then
                        menuManager.Reselect()
                    end

                    if v193.fn then
                        task.spawn(v193.fn)
                    end
                end
            )

            if v193.enabled == false then
                v194:SetEnabled(false)
            end

            local instance2 = instance or v194.Instance
            instance = instance2
        end

        ui.Pop(parent4, 0.92)

        if ui.Gamepad and instance then
            guiService.SelectedObject = instance
        end
    end

    local function act(a197: string, ...)
        --[[
          name: act
          line: 536
          upvalues:
            v43 (ref,  index: 1)
            tribes (copy, index: 2)
            a26 (copy, index: 3)
        ]]
        if v43 then
            return false, nil
        end

        v43 = true
        local v198, v199 = tribes.Action(a197, ...)
        v43 = false

        if not v198 then
            a26.Toast(tostring(v199), "error")
        end

        task.spawn(tribes.Home, true)

        return v198, v199
    end

    local parent5 = column("Left", tab.page, 12)
    local parent6 = ui.new("Frame", {Name = "Right", Parent = tab.page})
    local parent7 = ui.new("Frame", {Name = "SearchRow", Size = UDim2.new(1, 0, 0, 46), Parent = parent6})
    local parent8 = ui.new("Frame", {Name = "SearchField", Size = UDim2.new(1, -262, 1, 0), BackgroundColor3 = backgroundColor3, BackgroundTransparency = 0.25, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Stroke, 1, 0.88)), Parent = parent7})
    ui.Glyph("magnifying-glass", 20, colors.TextMuted, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Parent = parent8})
    local ui3 = ui.new("TextBox", {Name = "Search", Text = "", PlaceholderText = "Search a tag or name", ClearTextOnFocus = false, TextSize = 17, BackgroundTransparency = 1, PlaceholderColor3 = colors.TextMuted, FontFace = fonts.Bold, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Position = udim2FromOffset(46, 0), Size = UDim2.new(1, -60, 1, 0), Parent = parent8})
    local parent9 = ui.new("Frame", {Name = "Sort", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 0), Size = udim2FromOffset(250, 46), BackgroundColor3 = backgroundColor3, BackgroundTransparency = 0.25, ui.Corner(theme.Radius.Pill), ui.Padding(4, 4, 4, 4), (ui.List(Enum.FillDirection.Horizontal, 4)), Parent = parent7})
    local v206 = "top"
    local v207 = {}

    for layoutOrder, v209 in {{"top", "TOP"}, {"recruiting", "RECRUITING"}} do
        v207[v209[1]] = ui.new("TextButton", {Name = v209[1], Text = v209[2], AutoButtonColor = false, FontFace = fonts.Heavy, TextSize = 14, TextColor3 = colors.TextDim, Size = UDim2.new(0.5, -2, 1, 0), LayoutOrder = layoutOrder, BackgroundColor3 = colors.Accent, BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = parent9})
    end

    local parent10 = ui.new("ScrollingFrame", {Name = "List", Position = udim2FromOffset(0, 58), Size = UDim2.new(1, 0, 1, -58), ScrollBarThickness = 3, Selectable = false, ui.List(Enum.FillDirection.Vertical, 8), (ui.Padding(4, 10, 10, 4)), Parent = parent6})
    local parent11 = ui.new("Frame", {Name = "Empty", Visible = false, Position = udim2FromOffset(0, 120), Size = UDim2.new(1, 0, 0, 120), Parent = parent6})
    ui.Glyph("three-people", 48, colors.TextMuted, {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Parent = parent11})
    local v212 = label({Name = "Text", Text = "", TextSize = 17, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Center, Position = udim2FromOffset(0, 60), Size = UDim2.new(1, 0, 0, 24), Parent = parent11})

    local function rowStat(parent, text, text2: string, layoutOrder: number, a218)
        --[[
          name: rowStat
          line: 624
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            label (copy, index: 3)
            fonts (copy, index: 4)
            colors (copy, index: 5)
            caps (copy, index: 6)
        ]]
        local parent2 = ui.new("Frame", {Name = "S_" .. text2, Size = udim2FromOffset(78, 40), LayoutOrder = layoutOrder, Parent = parent})
        local v220 = {Name = "Value", TextSize = 18, Text = text, FontFace = fonts.Display, TextColor3 = a218
            or colors.Text, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 22), Parent = parent2}
        label(v220)
        caps(text2, {TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, Position = udim2FromOffset(0, 23), Size = UDim2.new(1, 0, 0, 13), Parent = parent2})
    end

    local function openable(ui2, a223, a224)
        --[[
          name: openable
          line: 631
          upvalues:
            timestamp (ref,  index: 1)
            a26 (copy, index: 2)
            v45 (ref,  index: 3)
            ui (copy, index: 4)
            theme (copy, index: 5)
        ]]
        ui2.Activated:Connect(
            function()
                --[[
                  line: 632
                  upvalues:
                    timestamp (ref,  index: 1)
                    a26 (copy, index: 2)
                    v45 (ref,  index: 3)
                    a224 (copy, index: 4)
                ]]
                if 0.5 <= os.clock() - timestamp then
                    a26.Sounds.Play("Click")
                    v45(a224.id, a224)
                end
            end
        )

        local transparency = a223.Transparency

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 639
                  upvalues:
                    ui (copy, index: 1)
                    a223 (copy, index: 2)
                    theme (copy, index: 3)
                    transparency (copy, index: 4)
                ]]
                if not ui.Touch then
                    ui.Tween(a223, theme.Tween.Fast, {Transparency = math.min(transparency, 0.55)})
                end
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 644
                  upvalues:
                    ui (copy, index: 1)
                    a223 (copy, index: 2)
                    theme (copy, index: 3)
                    transparency (copy, index: 4)
                ]]
                ui.Tween(a223, theme.Tween.Fast, {Transparency = transparency})
            end
        )
    end

    local function tribeRow(a227, parent, layoutOrder, callback)
        --[[
          name: tribeRow
          line: 649
          upvalues:
            ui (copy, index: 1)
            v27 (ref,  index: 2)
            colors (copy, index: 3)
            openable (copy, index: 4)
            child (copy, index: 5)
            TribeEmblem (copy, index: 6)
            label (copy, index: 7)
            fonts (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            textColor3 (copy, index: 10)
            rowStat (copy, index: 11)
            textColor32 (copy, index: 12)
        ]]
        local v231
        local v232
        local parent2 = ui.new("TextButton", {Name = "T" .. tostring(a227.id), Text = "", AutoButtonColor = false, Size = UDim2.new(1, -4, 0, v27.row + 8), LayoutOrder = layoutOrder, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.1, ClipsDescendants = true, (ui.Corner(12)), Parent = parent})
        local v234 = ui.Stroke(colors.Stroke, 1, 0.92)
        v234.Parent = parent2
        openable(parent2, v234, a227)
        ui.Gradient(child.Color(a227.color1):Lerp(colors.Panel, 0.8), colors.PanelHi:Lerp(colors.Panel, 0.55), 0).Parent = parent2
        local newTribeEmblem = TribeEmblem.new
        local v236 = v27.row - 2
        local v237 = {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Parent = parent2}
        newTribeEmblem(v236, v237):Set(a227.icon, a227.color1, a227.color2, a227.tag)
        local v238 = v27.row + 20
        local v239 = {Name = "Name", RichText = true}
        local stringFormat = string.format
        local v241 = TribeEmblem.TagColor(a227.color1):ToHex()
        local tag = TribeEmblem.Tag

        if type(a227) ~= "table" then
            v231 = a227
        else
            v231 = a227.tag
        end

        v239.Text = stringFormat("<font color=\"#%s\">%s</font>  %s", v241, tag(v231), (tostring(a227.name or "")))
        v239.FontFace = fonts.Heavy
        v239.TextSize = v27.text
        v239.Position = udim2FromOffset(v238, (math.floor((v27.row + 8) / 2) - v27.text) - 2)
        v239.Size = UDim2.new(1, -(v238 + 400), 0, v27.text + 2)
        v239.Parent = parent2
        label(v239).Name = "Name"
        local text2 = a227.joinMode ~= "invite"
            and (a227.joinMode ~= "request" and "Open to everyone" or "Ask to join")
            or "Invite only"

        if 0 < (tonumber(a227.minLevel) or 0) then
            text2 ..= `  ·  level {a227.minLevel}+`
        end

        label({Name = "Sub", Text = text2, FontFace = fonts.SemiBold, TextSize = v27.sub, TextColor3 = textColor3, Position = udim2FromOffset(v238, math.floor((v27.row + 8) / 2) + 3), Size = UDim2.new(1, -(v238 + 400), 0, v27.sub + 2), Parent = parent2})
        local ui2 = ui.new("Frame", {Name = "Stats", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -160, 0.5, 0), Size = udim2FromOffset(250, 40), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent2})
        rowStat(ui2, `{tonumber(a227.members) or 0}/{child.MAX_MEMBERS}`, "MEMBERS", 1)
        rowStat(ui2, ui.FormatCompact((tonumber(a227.weekRenown) or 0)), "GLORY", 2, textColor32)
        local text = tostring((tonumber(a227.online) or 0))

        if not (0 < (tonumber(a227.online) or 0)) then
            v232 = colors.TextDim
        else
            v232 = colors.Success
        end

        rowStat(ui2, text, "ONLINE", 3, v232)
        callback((ui.new("Frame", {Name = "Action", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = udim2FromOffset(136, 42), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent2})))

        return parent2
    end

    local function joinButton(a247, a248, size: UDim2?)
        --[[
          name: joinButton
          line: 699
          upvalues:
            v42 (ref,  index: 1)
            localPlayer (copy, index: 2)
            smallButton (copy, index: 3)
            openDialog (copy, index: 4)
            TribeEmblem (copy, index: 5)
            act (copy, index: 6)
            child (copy, index: 7)
            a26 (copy, index: 8)
        ]]
        local function sized(a251)
            --[[
              name: sized
              line: 700
              upvalues:
                size (copy, index: 1)
            ]]
            if size then
                a251.Size = size
            end

            return a251
        end

        local v252 = v42 or {}
        local v253 = type(v252.requested) == "table" and table.find(v252.requested, a247.id) ~= nil
        local level = localPlayer:GetAttribute("Level") or 1
        local v255 = type(v252.cooldownUntil) == "number" and os.time() < v252.cooldownUntil

        if v253 then
            local options = {Width = 130, TextSize = 15}

            if size then
                options.Size = size
            end

            smallButton(
                "REQUESTED",
                "Dark",
                a248,
                function()
                    --[[
                      line: 711
                      upvalues:
                        openDialog (copy, index: 1)
                        a247 (copy, index: 2)
                        TribeEmblem (copy, index: 3)
                        act (copy, index: 4)
                    ]]
                    local v257
                    local tag = TribeEmblem.Tag

                    if type(a247) ~= "table" then
                        v257 = a247
                    else
                        v257 = a247.tag
                    end

                    openDialog(
                        "Cancel your request?",
                        `You asked to join {tag(v257)} {(tostring(a247.name))}.`,
                        {
                            {
                                text = "CANCEL REQUEST",
                                style = "Danger",
                                fn = (function()
                                    --[[
                                      name: fn
                                      line: 713
                                      upvalues:
                                        act (copy, index: 1)
                                        a247 (copy, index: 2)
                                    ]]
                                    act("Cancel", a247.id)
                                end)
                            },
                            {text = "KEEP IT"}
                        }
                    )
                end,
                options
            )

            return
        end

        local number = tonumber(a247.members) or 0

        if child.MAX_MEMBERS <= number then
            local callback = function()
                --[[
                  line: 720
                ]]
            end

            local options = {Width = 130, Enabled = false}

            if size then
                options.Size = size
            end

            smallButton("FULL", "Dark", a248, callback, options)

            return
        end

        if a247.joinMode == "invite" then
            local callback = function()
                --[[
                  line: 722
                ]]
            end

            local options = {Width = 130, Enabled = false, TextSize = 14}

            if size then
                options.Size = size
            end

            smallButton("INVITE ONLY", "Dark", a248, callback, options)

            return
        end

        if level < (tonumber(a247.minLevel) or 0) then
            local formattedText = `LV {a247.minLevel}+`

            local callback = function()
                --[[
                  line: 724
                ]]
            end

            local options = {Width = 130, Enabled = false}

            if size then
                options.Size = size
            end

            smallButton(formattedText, "Dark", a248, callback, options)

            return
        end

        local textSize
        local text = a247.joinMode ~= "request" and "JOIN" or "ASK TO JOIN"
        local options = {Width = 130}

        if a247.joinMode ~= "request" then
            textSize = 16
        else
            textSize = 15
        end

        options.TextSize = textSize
        options.Enabled = not v255

        if size then
            options.Size = size
        end

        smallButton(
            text,
            "Dark",
            a248,
            function()
                --[[
                  line: 728
                  upvalues:
                    v255 (copy, index: 1)
                    a26 (copy, index: 2)
                    child (copy, index: 3)
                    act (copy, index: 4)
                    a247 (copy, index: 5)
                    TribeEmblem (copy, index: 6)
                ]]
                if v255 then
                    a26.Toast(child.Message("cooldown"), "error")
                    return
                end

                local v270, v271 = act("Join", a247.id)

                if v270 and type(v271) == "table" then
                    if v271.joined then
                        local v272
                        a26.Sounds.Play("Queue_Join")
                        local toast = a26.Toast
                        local tag = TribeEmblem.Tag

                        if type(a247) ~= "table" then
                            v272 = a247
                        else
                            v272 = a247.tag
                        end

                        toast(`Welcome to {tag(v272)} {(tostring(a247.name))}!`, "success")

                        return
                    end

                    if v271.requested then
                        local v275
                        local toast = a26.Toast
                        local tag = TribeEmblem.Tag

                        if type(a247) ~= "table" then
                            v275 = a247
                        else
                            v275 = a247.tag
                        end

                        toast(`Request sent to {(tag(v275))}`, "info")
                    end
                end
            end,
            options
        )
    end

    local count = 0
    local v279 = nil
    local v280 = nil
    local v281 = nil
    local v282 = ""

    local function rowsSig()
        --[[
          name: rowsSig
          line: 756
          upvalues:
            v42 (ref,  index: 1)
            roleIn (copy, index: 2)
            tribes (copy, index: 3)
            localPlayer (copy, index: 4)
        ]]
        local v284
        local v285
        local cooldownUntil
        local v287 = v42 or {}
        local tribe = v42 and v42.tribe

        if type(tribe) ~= "table" then
            v284 = tribes.Mine()
        else
            v284 = {id = tribe.id, role = roleIn(tribe)}
        end

        local parts = {}

        if type(v287.requested) ~= "table" then
            v285 = {}
        else
            v285 = v287.requested
        end

        for _, v291 in v285 do
            table.insert(parts, (tostring(v291)))
        end

        local v292 = false

        if type(v287.cooldownUntil) == "number" then
            cooldownUntil = v287.cooldownUntil
            v292 = os.time() < cooldownUntil
        end

        local v293 = not v284 and 0 or v284.id

        return (`{v293}|{table.concat(parts, ",")}|{v292}|{localPlayer:GetAttribute("Level") or 1}`)
    end

    local function drawRows(a295, a296: boolean)
        --[[
          name: drawRows
          line: 766
          upvalues:
            v282 (ref,  index: 1)
            rowsSig (copy, index: 2)
            clear (copy, index: 3)
            parent10 (copy, index: 4)
            parent11 (copy, index: 5)
            v212 (copy, index: 6)
            ui3 (copy, index: 7)
            tribeRow (copy, index: 8)
            v42 (ref,  index: 9)
            roleIn (copy, index: 10)
            tribes (copy, index: 11)
            ui (copy, index: 12)
            colors (copy, index: 13)
            smallButton (copy, index: 14)
            v45 (ref,  index: 15)
            joinButton (copy, index: 16)
        ]]
        v282 = rowsSig()
        clear(parent10)
        parent11.Visible = #a295 == 0
        v212.Text = ui3.Text == "" and "No tribes yet. Found the first one!" or "No tribe matches that."

        for layoutOrder, v298 in a295 do
            if type(v298) == "table" then
                local v299 = tribeRow(
                    v298,
                    parent10,
                    layoutOrder,
                    function(parent)
                        --[[
                          line: 773
                          upvalues:
                            v42 (ref,  index: 1)
                            roleIn (copy, index: 2)
                            tribes (copy, index: 3)
                            v298 (copy, index: 4)
                            ui (copy, index: 5)
                            colors (copy, index: 6)
                            smallButton (copy, index: 7)
                            v45 (ref,  index: 8)
                            joinButton (copy, index: 9)
                        ]]
                        local v301
                        local tribe = v42 and v42.tribe

                        if type(tribe) ~= "table" then
                            v301 = tribes.Mine()
                        else
                            v301 = {id = tribe.id, role = roleIn(tribe)}
                        end

                        if v301 and v301.id == v298.id then
                            ui.Pill("YOUR TRIBE", colors.Accent, {Height = 26, TextSize = 12, Parent = parent})
                            return
                        end

                        if v301 then
                            smallButton(
                                "VIEW",
                                "Dark",
                                parent,
                                function()
                                    --[[
                                      line: 779
                                      upvalues:
                                        v45 (ref,  index: 1)
                                        v298 (copy, index: 2)
                                    ]]
                                    v45(v298.id, v298)
                                end,
                                {Width = 130}
                            )
                            return
                        end

                        joinButton(v298, parent)
                    end
                )

                if not a296 then
                    continue
                end

                ui.Enter(v299, Vector2.new(0, 10), math.min(layoutOrder * 0.03, 0.25), UDim2.new())
            end
        end
    end

    local function runSearch()
        --[[
          name: runSearch
          line: 792
          upvalues:
            ui3 (copy, index: 1)
            v206 (ref,  index: 2)
            v281 (ref,  index: 3)
            count (ref,  index: 4)
            v279 (ref,  index: 5)
            tribes (copy, index: 6)
            v280 (ref,  index: 7)
            drawRows (copy, index: 8)
            clear (copy, index: 9)
            parent10 (copy, index: 10)
            ui (copy, index: 11)
            v27 (ref,  index: 12)
            colors (copy, index: 13)
            parent11 (copy, index: 14)
            v212 (copy, index: 15)
            child (copy, index: 16)
            httpService (copy, index: 17)
            rowsSig (copy, index: 18)
            v282 (ref,  index: 19)
        ]]
        local v304
        local v305, v306
        local v307 = ui3.Text .. "\n" .. v206

        if v281 == v307 then
            return
        end

        count += 1
        local v308 = count
        v281 = v307
        local v309 = v279 ~= v307
        local text = ui3.Text

        if text ~= "" then
            v304 = nil
        else
            v304 = tribes.CachedBoard(v206)
        end

        if v309 and type(v304) == "table" then
            v279 = v307
            v280 = v304
            drawRows(v304, true)
            v309 = false
        end

        if v309 then
            clear(parent10)

            for layoutOrder = 1, 4 do
                local ui2 = ui.new("Frame", {Name = "Skeleton", Size = UDim2.new(1, -4, 0, v27.row + 8), LayoutOrder = layoutOrder, BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.5, (ui.Corner(12)), Parent = parent10})
                local v313 = {BackgroundTransparency = 0.78}
                ui.Tween(ui2, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, layoutOrder * 0.12), v313)
            end

            parent11.Visible = false
        end

        if text ~= "" then
            v305, v306 = tribes.Action("Search", text, v206)
        else
            v305, v306 = tribes.Board(v206)
        end

        if v308 ~= count then
            return
        end

        local success, result, success2, result2
        local v318
        local v319, v320, v321, v322 = false, false, false, false
        v281 = nil

        if v305 then
            if type(v306) == "table" then
                if not v309 and v280 then
                    success, result = pcall(httpService.JSONEncode, httpService, v306)

                    if success then
                        v318 = result
                    else
                        v318 = tostring(os.clock())
                    end

                    v322 = true
                end
            else
                v319 = true
            end
        else
            v319 = true
        end

        if v319 then
            if v309 then
                v320 = true
            elseif v280 then
                v321 = true
            else
                v320 = true
            end
        end

        if v320 then
            v279 = nil
            v280 = nil
            clear(parent10)
            parent11.Visible = true
            v212.Text = tostring((v306 or child.Message("unavailable")))
            v321 = true
        end

        if v321 then
            return
        end

        if v322 then
            local v323
            local v324 = v280
            success2, result2 = pcall(httpService.JSONEncode, httpService, v324)

            if success2 then
                v323 = result2
            else
                v323 = tostring(os.clock())
            end

            if v318 == v323 and rowsSig() == v282 then
                return
            end
        end

        v279 = v307
        v280 = v306
        drawRows(v306, v309)
    end

    do
        local function redrawRows()
            --[[
              name: redrawRows
              line: 843
              upvalues:
                v280 (ref,  index: 1)
                v281 (ref,  index: 2)
                target (ref,  index: 3)
                rowsSig (copy, index: 4)
                v282 (ref,  index: 5)
                drawRows (copy, index: 6)
            ]]
            if v280 and not v281 and target == "Find" and rowsSig() ~= v282 then
                drawRows(v280, false)
            end
        end
    end

    local function paintSort()
        --[[
          name: paintSort
          line: 848
          upvalues:
            v207 (copy, index: 1)
            v206 (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        for v327, v328 in v207 do
            v328.BackgroundTransparency = v327 ~= v206 and 1 or 0
            v328.TextColor3 = if v327 == v206 then colors.Text else colors.TextDim
        end
    end

    for v329, v330 in v207 do
        v330.Activated:Connect(
            function()
                --[[
                  line: 855
                  upvalues:
                    v206 (ref,  index: 1)
                    v329 (copy, index: 2)
                    timestamp (ref,  index: 3)
                    a26 (copy, index: 4)
                    paintSort (copy, index: 5)
                    runSearch (copy, index: 6)
                ]]
                if v206 ~= v329 and 0.5 <= os.clock() - timestamp then
                    v206 = v329
                    a26.Sounds.Play("Click")
                    paintSort()
                    runSearch()
                end
            end
        )
    end

    ui3.FocusLost:Connect(
        function()
            --[[
              line: 864
              upvalues:
                runSearch (copy, index: 1)
            ]]
            runSearch()
        end
    )
    local v331 = {{"three-people", "Play together", "Up to 2x Glory with tribemates"}, {"location-pin-map", "Hold the maps", "Most Glory on a map holds it"}, {"trophy", "Weekly Tribe Chest", "Item shards every Monday"}}
    local count2 = 0
    local timestamp3 = -math.huge

    local function renderFindLeft(a335)
        --[[
          name: renderFindLeft
          line: 875
          upvalues:
            clear (copy, index: 1)
            parent5 (copy, index: 2)
            count2 (ref,  index: 3)
            localPlayer (copy, index: 4)
            child (copy, index: 5)
            ui (copy, index: 6)
            heroTile (copy, index: 7)
            v27 (ref,  index: 8)
            TribeEmblem (copy, index: 9)
            label (copy, index: 10)
            fonts (copy, index: 11)
            v331 (copy, index: 12)
            udim2FromOffset (copy, index: 13)
            colors (copy, index: 14)
            theme (copy, index: 15)
            textColor3 (copy, index: 16)
            timestamp (ref,  index: 17)
            a26 (copy, index: 18)
            caps (copy, index: 19)
            backgroundColor3 (copy, index: 20)
            timestamp3 (ref,  index: 21)
            untilText (copy, index: 22)
            section (copy, index: 23)
            card (copy, index: 24)
            smallButton (copy, index: 25)
            act (copy, index: 26)
        ]]
        local foundLevel
        local v337
        clear(parent5)
        count2 += 1
        local level = localPlayer:GetAttribute("Level") or 1
        local v339 = type(a335.cooldownUntil) == "number" and os.time() < a335.cooldownUntil

        if type(a335.foundLevel) ~= "number" then
            foundLevel = child.FOUND_LEVEL
        else
            foundLevel = a335.foundLevel
        end

        local parent = ui.Panel({Name = "FoundPanel", BackgroundTransparency = 0.06, LayoutOrder = 1, Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Radius = UDim.new(0, 14), Parent = parent5})
        ui.Padding(12, 12, 12, 12).Parent = parent
        ui.List(Enum.FillDirection.Vertical, 10).Parent = parent
        local parent2, v342 = heroTile(parent, v27.hero - 30, 1)
        local tribeEmblem = TribeEmblem.new(96, {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent2})
        local v344 = count2

        task.spawn(
            function()
                --[[
                  line: 889
                  upvalues:
                    v344 (copy, index: 1)
                    count2 (ref,  index: 2)
                    parent2 (copy, index: 3)
                    tribeEmblem (copy, index: 4)
                    child (copy, index: 5)
                    v342 (copy, index: 6)
                    ui (copy, index: 7)
                ]]
                local random = Random.new()

                while v344 == count2 and parent2.Parent do
                    local v346 = random:NextInteger(1, 14)
                    tribeEmblem:Set(random:NextInteger(1, #child.ICONS), v346, ({child.WHITE, child.WHITE, 6, 20})[random:NextInteger(1, 4)], nil)
                    v342(child.Color(v346))
                    ui.Pop(tribeEmblem.Instance, 0.9)
                    task.wait(2.2)
                end
            end
        )

        label({Name = "Title", Text = "FOUND A TRIBE", TextSize = 26, LayoutOrder = 2, FontFace = fonts.Display, Size = UDim2.new(1, 0, 0, 30), Parent = parent})

        for v347, v348 in v331 do
            local parent3 = ui.new("Frame", {Name = "Perk" .. v347, Size = UDim2.new(1, 0, 0, 38), LayoutOrder = 2 + v347, Parent = parent})
            local parent4 = ui.new("Frame", {Name = "Icon", Size = udim2FromOffset(32, 32), Position = udim2FromOffset(0, 3), BackgroundColor3 = colors.Accent, BackgroundTransparency = 0.8, (ui.Corner(theme.Radius.Pill)), Parent = parent3})
            ui.Glyph(v348[1], 18, theme.Lighten(colors.Accent, 0.3), {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent4})
            label({Name = "Title", TextSize = 15, Text = v348[2], FontFace = fonts.Heavy, Position = udim2FromOffset(42, 0), Size = UDim2.new(1, -42, 0, 18), Parent = parent3})
            label({Name = "Text", TextSize = 13, Text = v348[3], FontFace = fonts.SemiBold, TextColor3 = textColor3, Position = udim2FromOffset(42, 19), Size = UDim2.new(1, -42, 0, 16), Parent = parent3})
        end

        if foundLevel <= level then
            local v351 = ui.Button({Name = "Found", Text = "FOUND A TRIBE", Style = "Primary", LayoutOrder = 8, Size = UDim2.new(1, 0, 0, 52), Parent = parent})

            v351.Activated:Connect(
                function()
                    --[[
                      line: 909
                      upvalues:
                        timestamp (ref,  index: 1)
                        v339 (copy, index: 2)
                        a26 (copy, index: 3)
                        child (copy, index: 4)
                    ]]
                    if not (0.5 <= os.clock() - timestamp) then
                        return
                    end

                    if v339 then
                        a26.Toast(child.Message("cooldown"), "error")
                        return
                    end

                    a26.OpenTribeForm("create")
                end
            )

            if v339 then
                v351:SetEnabled(false)
            end
        else
            local parent6 = ui.new("Frame", {Name = "Lock", Size = UDim2.new(1, 0, 0, 54), LayoutOrder = 8, BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.3, (ui.Corner(10)), Parent = parent})
            ui.Glyph("lock-closed", 18, colors.TextDim, {Position = udim2FromOffset(12, 9), Parent = parent6})
            label({Name = "Text", TextSize = 15, Text = `Reach level {foundLevel} to found a tribe`, FontFace = fonts.Heavy, Position = udim2FromOffset(38, 8), Size = UDim2.new(1, -110, 0, 20), Parent = parent6})
            caps(`LV {level} / {foundLevel}`, {TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), Size = udim2FromOffset(80, 14), Parent = parent6})
            local parent7 = ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(12, 36), Size = UDim2.new(1, -24, 0, 8), BackgroundColor3 = backgroundColor3, (ui.Corner(theme.Radius.Pill)), Parent = parent6})
            ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(math.clamp(level / foundLevel, 0.03, 1), 1), BackgroundColor3 = colors.Accent, (ui.Corner(theme.Radius.Pill)), Parent = parent7})
            local economy = a26.Economy

            if economy and economy.CanBuy("tribe_found") then
                local v355 = ui.Button({Name = "FoundNow", Text = "", Style = "Primary", LayoutOrder = 9, Size = UDim2.new(1, 0, 0, 52), Parent = parent})
                v355.Label.RichText = true

                local function paintBuy()
                    --[[
                      name: paintBuy
                      line: 935
                      upvalues:
                        economy (copy, index: 1)
                        v355 (copy, index: 2)
                        v339 (copy, index: 3)
                    ]]
                    local v357 = economy.Pending("tribe_found")
                    local enabled = not v357 and not v339
                    v355:SetEnabled(enabled)
                    local text = v357 and "FOUNDING…"
                        or string.format("FOUND NOW   <font color=\"#FFFFFF\">%s</font> %s", economy.ROBUX, economy.PriceAmount("tribe_found"))
                    v355:SetText(text)
                end

                paintBuy()
                local v360 = nil

                v360 = economy.Changed:Connect(
                    function()
                        --[[
                          line: 942
                          upvalues:
                            v355 (copy, index: 1)
                            paintBuy (copy, index: 2)
                            v360 (ref,  index: 3)
                        ]]
                        if v355.Instance.Parent then
                            paintBuy()
                            return
                        end

                        v360:Disconnect()
                    end
                )

                v355.Activated:Connect(
                    function()
                        --[[
                          line: 949
                          upvalues:
                            timestamp (ref,  index: 1)
                            economy (copy, index: 2)
                            v339 (copy, index: 3)
                            a26 (copy, index: 4)
                            child (copy, index: 5)
                            timestamp3 (ref,  index: 6)
                        ]]
                        local v361 = 0.5 <= os.clock() - timestamp

                        if not v361 or economy.Pending("tribe_found") then
                            return
                        end

                        if v339 then
                            a26.Toast(child.Message("cooldown"), "error")
                            return
                        end

                        timestamp3 = os.clock()
                        economy.Buy("tribe_found")
                    end
                )

                caps("OR JOIN A TRIBE AT ANY LEVEL", {LayoutOrder = 10, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent})
            else
                caps("YOU CAN JOIN A TRIBE AT ANY LEVEL", {LayoutOrder = 9, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent})
            end
        end

        if v339 then
            label({Name = "Cooldown", TextSize = 13, TextWrapped = true, LayoutOrder = 11, Text = `You left a tribe recently. You can join or found one again in {(untilText(a335.cooldownUntil))}.`, FontFace = fonts.SemiBold, TextColor3 = colors.Warning, TextTruncate = Enum.TextTruncate.None, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), Parent = parent})
        end

        if type(a335.invites) ~= "table" then
            v337 = {}
        else
            v337 = a335.invites
        end

        if 0 < #v337 then
            section("INVITES", #v337, nil, 2, parent5, colors.Warning)

            for v362, v363 in v337 do
                local tribe = v363.tribe

                if type(tribe) == "table" then
                    local v365
                    local parent8 = card("Invite" .. v362, parent5, {LayoutOrder = 2 + v362})
                    ui.Padding(12, 12, 12, 12).Parent = parent8
                    ui.List(Enum.FillDirection.Vertical, 10).Parent = parent8
                    local parent9 = ui.new("Frame", {Name = "Top", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 54), Parent = parent8})
                    TribeEmblem.new(50, {Parent = parent9}):Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                    local v368 = {Name = "Name", RichText = true, TextSize = 16}
                    local stringFormat = string.format
                    local v370 = TribeEmblem.TagColor(tribe.color1):ToHex()
                    local tag = TribeEmblem.Tag

                    if type(tribe) == "table" then
                        v365 = tribe.tag
                    else
                        v365 = tribe
                    end

                    local v372 = tag(v365)
                    v368.Text = stringFormat("<font color=\"#%s\">%s</font>  %s", v370, v372, (tostring(tribe.name
                        or "")))
                    v368.FontFace = fonts.Heavy
                    v368.Position = udim2FromOffset(62, 7)
                    v368.Size = UDim2.new(1, -62, 0, 20)
                    v368.Parent = parent9
                    label(v368)
                    local v373 = {Name = "From", TextSize = 13}
                    local text = tostring(v363.from or "?")
                    local number = tonumber(tribe.members) or 0
                    v373.Text = `{text} invited you  ·  {number}/{child.MAX_MEMBERS} members`
                    v373.FontFace = fonts.SemiBold
                    v373.TextColor3 = textColor3
                    v373.Position = udim2FromOffset(62, 29)
                    v373.Size = UDim2.new(1, -62, 0, 16)
                    v373.Parent = parent9
                    label(v373)
                    local ui2 = ui.new("Frame", {Name = "Row", Size = UDim2.new(1, 0, 0, 40), LayoutOrder = 2, (ui.List(Enum.FillDirection.Horizontal, 8)), Parent = parent8})

                    smallButton(
                        "JOIN",
                        "Primary",
                        ui2,
                        function()
                            --[[
                              line: 983
                              upvalues:
                                act (copy, index: 1)
                                tribe (copy, index: 2)
                                a26 (copy, index: 3)
                                TribeEmblem (copy, index: 4)
                            ]]
                            if act("Join", tribe.id) then
                                local v377
                                a26.Sounds.Play("Queue_Join")
                                local toast = a26.Toast
                                local tag = TribeEmblem.Tag

                                if type(tribe) ~= "table" then
                                    v377 = tribe
                                else
                                    v377 = tribe.tag
                                end

                                toast(`Welcome to {tag(v377)} {(tostring(tribe.name))}!`, "success")
                            end
                        end,
                        {Size = UDim2.new(0.5, -4, 1, 0)}
                    )

                    smallButton(
                        "DECLINE",
                        "Dark",
                        ui2,
                        function()
                            --[[
                              line: 989
                              upvalues:
                                act (copy, index: 1)
                                tribe (copy, index: 2)
                            ]]
                            act("Decline", tribe.id)
                        end,
                        {Size = UDim2.new(0.5, -4, 1, 0)}
                    )
                end
            end
        end
    end

    v141.Find = function()
        --[[
          line: 997
          upvalues:
            paintSort (copy, index: 1)
            runSearch (copy, index: 2)
        ]]
        paintSort()
        runSearch()
    end

    local parent12 = column("Left", tab2.page, 12)
    local parent13 = column("Right", tab2.page, 12)
    local v382 = {
        founded = (function(a383)
            --[[
              name: founded
              line: 1007
            ]]
            return (`{a383.name} founded the tribe`)
        end),
        joined = (function(a384)
            --[[
              name: joined
              line: 1010
            ]]
            return (`{a384.name} joined`)
        end),
        left = (function(a385)
            --[[
              name: left
              line: 1013
            ]]
            return (`{a385.name} left`)
        end),
        kicked = (function(a386)
            --[[
              name: kicked
              line: 1016
              upvalues:
                ui (copy, index: 1)
            ]]
            local number = tonumber(a386.lost) or 0

            if not (0 < number) then
                return (`{a386.by} removed {a386.name}`)
            end

            return (`{a386.by} removed {a386.name} (-{(ui.FormatNumber(number))} Glory)`)
        end),
        promoted = (function(a388)
            --[[
              name: promoted
              line: 1020
            ]]
            return (`{a388.name} is now an Elder`)
        end),
        demoted = (function(a389)
            --[[
              name: demoted
              line: 1023
            ]]
            return (`{a389.name} is now a Member`)
        end),
        chief = (function(a390)
            --[[
              name: chief
              line: 1026
            ]]
            return (`{a390.name} is now the Chief`)
        end),
        renamed = (function(a391)
            --[[
              name: renamed
              line: 1029
            ]]
            if a391.tag then
                return (`The tribe is now [{a391.tag}] {a391.name}`)
            end

            return (`The tribe is now called {a391.name}`)
        end),
        took = (function(a392)
            --[[
              name: took
              line: 1032
              upvalues:
                tribes (copy, index: 1)
            ]]
            if a392.from then
                return (`Took {tribes.MapName(a392.mapId)} from [{a392.from}]`)
            end

            return (`Took {(tribes.MapName(a392.mapId))}`)
        end),
        lost = (function(a393)
            --[[
              name: lost
              line: 1035
              upvalues:
                tribes (copy, index: 1)
            ]]
            return (`[{a393.to}] took {(tribes.MapName(a393.mapId))}`)
        end)
    }
    local v394 = {founded = {"flag", colors.Accent}, joined = {"person-plus", colors.Success}, left = {"door-open-arrow-to-bottom-right", colors.TextMuted}, kicked = {"door-open-arrow-to-bottom-right", colors.Danger}, promoted = {"crown", textColor32}, demoted = {"person", colors.TextMuted}, chief = {"crown", textColor32}, renamed = {"pencil", colors.Accent}, took = {"location-pin-map", colors.Success}, lost = {"location-pin-map", colors.Danger}}
    local count3 = 0

    local function heldChips(a397, parent, layoutOrder: number, backgroundColor3, predicate, text: string)
        --[[
          name: heldChips
          line: 1056
          upvalues:
            ui (copy, index: 1)
            card (copy, index: 2)
            colors (copy, index: 3)
            label (copy, index: 4)
            fonts (copy, index: 5)
            textColor3 (copy, index: 6)
            udim2FromOffset (copy, index: 7)
            smallButton (copy, index: 8)
            showTab (copy, index: 9)
            tribes (copy, index: 10)
            timestamp (ref,  index: 11)
            a26 (copy, index: 12)
        ]]
        local newUi = ui.new
        local v404 = {Name = "Held"}
        local newUDim2 = UDim2.new
        local v406 = #a397 ~= 0 and 0 or 64
        v404.Size = newUDim2(1, -6, 0, v406)
        v404.AutomaticSize = if #a397 == 0 then Enum.AutomaticSize.None else Enum.AutomaticSize.Y
        v404.LayoutOrder = layoutOrder
        v404.Parent = parent
        local parent2 = newUi("Frame", v404)

        if #a397 == 0 then
            local parent3 = card("Empty", parent2, {Transparency = 0.5, Size = UDim2.fromScale(1, 1), AutomaticSize = Enum.AutomaticSize.None})
            ui.Glyph("location-pin-map", 22, colors.TextMuted, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Parent = parent3})
            label({Name = "Text", TextSize = 14, TextWrapped = true, Text = text, FontFace = fonts.SemiBold, TextColor3 = textColor3, Position = udim2FromOffset(48, 0), Size = UDim2.new(1, -170, 1, 0), TextTruncate = Enum.TextTruncate.None, Parent = parent3})
            smallButton(
                "SEE THE MAP",
                "Dark",
                parent3,
                function()
                    --[[
                      line: 1062
                      upvalues:
                        showTab (copy, index: 1)
                    ]]
                    showTab("Territories")
                end,
                {Width = 120, TextSize = 14, Height = 38, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0)}
            )

            return parent2
        end

        ui.new("UIGridLayout", {CellSize = udim2FromOffset(180, 104), CellPadding = udim2FromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent2})
        local v409 = tribes.CachedTerritories()
        local v410 = {}

        for layoutOrder2, v412 in a397 do
            local map = v409 and v409.maps and v409.maps[v412]
            local parent4 = ui.new("TextButton", {Name = v412, Text = "", AutoButtonColor = false, LayoutOrder = layoutOrder2, BackgroundColor3 = colors.Raised, ClipsDescendants = true, (ui.Corner(12)), Parent = parent2})
            local newUi2 = ui.new
            local v416 = {Name = "Thumb"}
            local thumb = map and map.thumb or ""
            v416.Image = tostring(thumb)
            v416.Size = UDim2.fromScale(1, 1)
            v416.ScaleType = Enum.ScaleType.Crop
            v416.Parent = parent4
            v410[v412] = newUi2("ImageLabel", v416)
            ui.new("Frame", {Name = "Shade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Gradient(Color3.new(0, 0, 0), Color3.new(0, 0, 0), 90, NumberSequence.new(1, 0.15))), Parent = parent4})
            ui.new("Frame", {Name = "Tint", Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = backgroundColor3, Parent = parent4})
            label({Name = "Name", TextSize = 16, Text = tribes.MapName(v412), FontFace = fonts.Heavy, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -8), Size = UDim2.new(1, -20, 0, 20), Parent = parent4})

            parent4.Activated:Connect(
                function()
                    --[[
                      line: 1077
                      upvalues:
                        timestamp (ref,  index: 1)
                        a26 (copy, index: 2)
                        v412 (copy, index: 3)
                        showTab (copy, index: 4)
                    ]]
                    if 0.5 <= os.clock() - timestamp then
                        a26.Sounds.Play("Click")
                        a26.TribeMapSelect = v412
                        showTab("Territories")
                    end
                end
            )
        end

        if not v409 then
            task.spawn(
                function()
                    --[[
                      line: 1087
                      upvalues:
                        tribes (copy, index: 1)
                        predicate (copy, index: 2)
                        v410 (copy, index: 3)
                    ]]
                    local v418 = tribes.Territories(false)

                    if not predicate() or not v418 or type(v418.maps) ~= "table" then
                        return
                    end

                    for mapKey, v420 in v410 do
                        local map = v418.maps[mapKey]

                        if v420.Parent and map then
                            v420.Image = tostring((map.thumb or ""))
                        end
                    end
                end
            )
        end

        return parent2
    end

    local function renderOverview(tribe)
        --[[
          name: renderOverview
          line: 1103
          upvalues:
            count3 (ref,  index: 1)
            clear (copy, index: 2)
            parent12 (copy, index: 3)
            parent13 (copy, index: 4)
            roleIn (copy, index: 5)
            child (copy, index: 6)
            ui (copy, index: 7)
            heroTile (copy, index: 8)
            v27 (ref,  index: 9)
            TribeEmblem (copy, index: 10)
            colors (copy, index: 11)
            v16 (copy, index: 12)
            udim2FromOffset (copy, index: 13)
            label (copy, index: 14)
            fonts (copy, index: 15)
            caps (copy, index: 16)
            v17 (copy, index: 17)
            statTile (copy, index: 18)
            textColor32 (copy, index: 19)
            smallButton (copy, index: 20)
            a26 (copy, index: 21)
            openDialog (copy, index: 22)
            act (copy, index: 23)
            section (copy, index: 24)
            untilText (copy, index: 25)
            card (copy, index: 26)
            backgroundColor3 (copy, index: 27)
            theme (copy, index: 28)
            localPlayer (copy, index: 29)
            textColor3 (copy, index: 30)
            heldChips (copy, index: 31)
            v382 (copy, index: 32)
            v394 (copy, index: 33)
            ago (copy, index: 34)
        ]]
        local v424
        local v425
        local v426
        local v427
        local v428
        local v429
        local formattedText
        local v431
        local v432
        count3 += 1
        local v433 = count3
        clear(parent12)
        clear(parent13)
        local v434 = roleIn(tribe)
        local backgroundColor32 = child.Color(tribe.color1)
        local parent = ui.Panel({Name = "Hero", BackgroundTransparency = 0.06, LayoutOrder = 1, Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Radius = UDim.new(0, 14), Parent = parent12})
        ui.Padding(12, 12, 12, 12).Parent = parent
        ui.List(Enum.FillDirection.Vertical, 10).Parent = parent
        local parent2, v438 = heroTile(parent, v27.hero, 1)
        v438(backgroundColor32)
        local newTribeEmblem = TribeEmblem.new
        local v440 = ui.Compact and 78 or 124
        local v441 = {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.44), Parent = parent2}
        newTribeEmblem(v440, v441):Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
        local pill = ui.Pill
        local tag = TribeEmblem.Tag

        if type(tribe) ~= "table" then
            v424 = tribe
        else
            v424 = tribe.tag
        end

        pill(tag(v424), colors.Void, {Height = 26, TextSize = 15, Transparency = 0.3, ZIndex = 3, AutoLocalize = false, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -10), TextColor = TribeEmblem.TagColor(tribe.color1), Parent = parent2})

        if const v444 = v16[v434] then
            ui.Pill("YOU: " .. v444.text, v444.color, {Height = 22, TextSize = 12, ZIndex = 3, Position = udim2FromOffset(10, 10), Parent = parent2})
        end

        local parent3 = label({Name = "Name", TextScaled = true, LayoutOrder = 2, Text = string.upper((tostring(tribe.name
            or ""))), FontFace = fonts.Display, Size = UDim2.new(1, 0, 0, 32), Parent = parent})
        ui.new("UITextSizeConstraint", {MaxTextSize = 28, MinTextSize = 16, Parent = parent3})
        local number = tonumber(tribe.members) or 0
        local v447 = 0

        if type(tribe.membersList) ~= "table" then
            v425 = {}
        else
            v425 = tribe.membersList
        end

        v426 = v447

        for _, v449 in v425 do
            if v449.where then
                v426 += 1
            end
        end

        caps(`{number}/{child.MAX_MEMBERS} MEMBERS  ·  {v426} ONLINE  ·  {(string.upper((v17[tribe.joinMode] or "")))}`, {LayoutOrder = 3, Parent = parent})
        local newUi = ui.new
        local v451 = {Name = "Stats"}
        local newUDim2 = UDim2.new
        local v453 = ui.Compact and 52 or 62
        v451.Size = newUDim2(1, 0, 0, v453)
        v451.LayoutOrder = 4
        v451[1] = (ui.List(Enum.FillDirection.Horizontal, 8))
        v451.Parent = parent
        local ui2 = newUi("Frame", v451)
        local v455 = statTile(ui2, "WEEK RANK", 1)
        local v456 = statTile(ui2, "GLORY", 2)
        local v457 = statTile(ui2, "TERRITORIES", 3)
        v455.Text = if tribe.rank then "#" .. tostring(tribe.rank) else "-"
        v456.TextColor3 = textColor32

        if type(tribe.territories) ~= "table" then
            v427 = {}
        else
            v427 = tribe.territories
        end

        v457.Text = tostring(#v427)
        local v458 = ui.CountUp(
            v456,
            function(a459)
                --[[
                  line: 1142
                  upvalues:
                    ui (copy, index: 1)
                ]]
                return ui.FormatCompact((math.floor(a459)))
            end,
            0.6
        )
        v458((tonumber(tribe.weekRenown) or 0), (tonumber(tribe.weekRenown) or 0) == 0)
        local ui3 = ui.new("Frame", {Name = "Buttons", Size = UDim2.new(1, 0, 0, 42), LayoutOrder = 5, [1] = (ui.List(Enum.FillDirection.Horizontal, 8)), Parent = parent})

        if v434 == "chief" then
            smallButton(
                "EDIT TRIBE",
                "Dark",
                ui3,
                function()
                    --[[
                      line: 1148
                      upvalues:
                        a26 (copy, index: 1)
                    ]]
                    a26.OpenTribeForm("settings")
                end,
                {TextSize = 15, Size = UDim2.new(0.5, -4, 1, 0), Icon = ui.Glyph("pencil", 18, colors.Text)}
            )
        end

        local options = {TextSize = 15, Size = if v434 == "chief" then UDim2.new(0.5, -4, 1, 0) else UDim2.new(1, 0, 1, 0)}
        options.Icon = ui.Glyph("door-open-arrow-to-bottom-right", 18, colors.Text)

        smallButton(
            "LEAVE",
            "Dark",
            ui3,
            function()
                --[[
                  line: 1152
                  upvalues:
                    tribe (copy, index: 1)
                    openDialog (copy, index: 2)
                    child (copy, index: 3)
                    act (copy, index: 4)
                    a26 (copy, index: 5)
                    TribeEmblem (copy, index: 6)
                ]]
                local v462 = (tonumber(tribe.members) or 0) <= 1
                    and "You're the last member: the tribe will be disbanded and its tag freed."
                    or `You can join another tribe in {child.LEAVE_COOLDOWN // 60} minutes. If you leave before Monday you lose this week's chest.`

                openDialog(
                    "Leave the tribe?",
                    v462,
                    {
                        {
                            text = "LEAVE TRIBE",
                            style = "Danger",
                            fn = (function()
                                --[[
                                  name: fn
                                  line: 1157
                                  upvalues:
                                    act (copy, index: 1)
                                    a26 (copy, index: 2)
                                    tribe (copy, index: 3)
                                    TribeEmblem (copy, index: 4)
                                ]]
                                if act("Leave") then
                                    local v463
                                    local toast = a26.Toast
                                    local tag = TribeEmblem.Tag

                                    if type(tribe) ~= "table" then
                                        v463 = tribe
                                    else
                                        v463 = tribe.tag
                                    end

                                    toast(`You left {(tag(v463))}`, "info")
                                end
                            end)
                        },
                        {text = "STAY"}
                    }
                )
            end,
            options
        )

        local number2 = tonumber(tribe.weekRenown) or 0
        local v467 = child.ChestTier(number2)
        local chestTier = child.CHEST_TIERS[v467 + 1]
        section("TRIBE CHEST", nil, `opens Monday 00:00 UTC, in {(untilText(tribe.weekEndsAt))}`, 1, parent13, textColor32)
        local parent4 = card("Chest", parent13, {LayoutOrder = 2, Transparency = 0.25})
        ui.Padding(16, 16, 16, 16).Parent = parent4
        ui.List(Enum.FillDirection.Vertical, 12).Parent = parent4
        local parent5 = ui.new("Frame", {Name = "Track", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 58), Parent = parent4})
        local parent6 = ui.new("Frame", {Name = "Line", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 18, 0, 18), Size = UDim2.new(1, -36, 0, 8), BackgroundColor3 = backgroundColor3, (ui.Corner(theme.Radius.Pill)), Parent = parent5})
        local chestTiers = child.CHEST_TIERS
        local v473 = 0
        local v474

        for chestTierKey = 1, #chestTiers do
            v474 = chestTierKey == 1 and 0 or chestTiers[chestTierKey - 1]

            if not (chestTiers[chestTierKey] <= number2) then
                v473 += math.clamp((number2 - v474) / (chestTiers[chestTierKey] - v474), 0, 1) / #chestTiers
                break
            end

            v473 = chestTierKey / #chestTiers
        end

        local parent7 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(theme.Radius.Pill)), Parent = parent6})
        ui.Gradient(Color3.fromRGB(255, 214, 110), textColor32, 0).Parent = parent7
        ui.Tween(parent7, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.fromScale(math.clamp(v473, 0, 1), 1)})

        for v477, chestTier2 in chestTiers do
            local v479
            local v480
            local v481 = chestTier2 <= number2
            local v482 = v477 / #chestTiers
            local newUi2 = ui.new
            local v484 = {Name = "Node" .. v477, AnchorPoint = Vector2.new(0.5, 0.5)}
            local newUDim22 = UDim2.new
            local v486 = v477 ~= #chestTiers and 0 or -4
            v484.Position = newUDim22(v482, v486, 0.5, 0)
            v484.Size = udim2FromOffset(34, 34)
            v484.BackgroundColor3 = if v481 then textColor32 else colors.Raised
            v484.ZIndex = 2
            local v487 = ui.Corner(theme.Radius.Pill)
            local v488 = ui.Stroke

            if v481 then
                v479 = Color3.fromRGB(255, 226, 150)
            else
                v479 = if v477 == v467 + 1 then textColor32 else colors.StrokeSoft
            end

            v484[1], v484[2] = v487, (v488(v479, 2, 0))
            v484.Parent = parent6
            local parent8 = newUi2("Frame", v484)
            local v490 = {Name = "N", TextSize = 17, ZIndex = 3, Text = tostring(v477), FontFace = fonts.Display}

            if v481 then
                v480 = colors.TextDark
            else
                v480 = colors.TextDim
            end

            v490.TextColor3 = v480
            v490.TextXAlignment = Enum.TextXAlignment.Center
            v490.Size = UDim2.fromScale(1, 1)
            v490.Parent = parent8
            label(v490)
            local text = ui.FormatCompact(chestTier2)
            local options2 = {TextXAlignment = Enum.TextXAlignment.Center, AnchorPoint = Vector2.new(0.5, 0)}
            v488 = UDim2.new
            local v493 = v477 ~= #chestTiers and 0 or -4
            options2.Position = v488(v482, v493, 0, 40)
            options2.Size = udim2FromOffset(60, 14)
            options2.Parent = parent5
            caps(text, options2)

            if v477 == v467 then
                ui.Pop(parent8, 1.25)
            end
        end

        local v494 = 0

        if type(tribe.membersList) ~= "table" then
            v428 = {}
        else
            v428 = tribe.membersList
        end

        v429 = v494

        for _, v496 in v428 do
            if v496.userId == localPlayer.UserId then
                v429 = tonumber(v496.weekRenown) or 0
            end
        end

        local parent9 = ui.new("Frame", {Name = "Info", LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 40), Parent = parent4})
        local v498 = {Name = "Tribe", TextSize = 20, Text = if 0 < v467 then `TIER {v467}` else "NO CHEST YET"}
        v498.FontFace = fonts.Display
        v498.TextColor3 = if 0 < v467 then textColor32 else colors.TextDim
        v498.Size = UDim2.new(0.5, 0, 0, 22)
        v498.Parent = parent9
        label(v498)
        local v499 = {Name = "TribeSub", TextSize = 13, Text = if chestTier then `{ui.FormatNumber(chestTier - number2)} more Glory for tier {v467 + 1}` else "Top tier this week"}
        v499.FontFace = fonts.SemiBold
        v499.TextColor3 = textColor3
        v499.Position = udim2FromOffset(0, 23)
        v499.Size = UDim2.new(0.5, 0, 0, 16)
        v499.Parent = parent9
        label(v499)
        local v500 = child.CHEST_MIN <= v429
        local v501 = {Name = "You", TextSize = 20, Text = if v500 then `YOU: {v429} GLORY` else `YOU: {v429} / {child.CHEST_MIN}`}
        v501.FontFace = fonts.Display
        v501.TextColor3 = if v500 then colors.Success else colors.Warning
        v501.TextXAlignment = Enum.TextXAlignment.Right
        v501.AnchorPoint = Vector2.new(1, 0)
        v501.Position = UDim2.new(1, 0, 0, 0)
        v501.Size = UDim2.new(0.5, 0, 0, 22)
        v501.Parent = parent9
        label(v501)
        local v502 = {Name = "YouSub", TextSize = 13}

        if v500 then
            formattedText = "You'll get this chest"
        else
            formattedText = `Earn {child.CHEST_MIN - v429} more to get this chest`
        end

        v502.Text = formattedText
        v502.FontFace = fonts.SemiBold
        v502.TextColor3 = textColor3
        v502.TextXAlignment = Enum.TextXAlignment.Right
        v502.AnchorPoint = Vector2.new(1, 0)
        v502.Position = UDim2.new(1, 0, 0, 23)
        v502.Size = UDim2.new(0.5, 0, 0, 16)
        v502.Parent = parent9
        label(v502)
        local length = #v427
        local v504 = #v427 ~= 0 and "held this week" or "win matches on a map to take it"
        section("TERRITORIES", length, v504, 3, parent13)
        heldChips(
            v427,
            parent13,
            4,
            backgroundColor32,
            function()
                --[[
                  line: 1265
                  upvalues:
                    v433 (copy, index: 1)
                    count3 (ref,  index: 2)
                ]]
                return v433 == count3
            end,
            "No territories yet. The tribe with the most Glory on a map this week holds it."
        )

        if type(tribe.feed) ~= "table" then
            v431 = {}
        else
            v431 = tribe.feed
        end

        section("ACTIVITY", nil, nil, 5, parent13)
        local parent10 = card("Feed", parent13, {LayoutOrder = 6, Transparency = 0.5})
        ui.List(Enum.FillDirection.Vertical, 0).Parent = parent10
        local v506 = 0
        v432 = v506

        for layoutOrder, v508 in v431 do
            if const v509 = v382[tostring(v508.kind)] then
                local backgroundTransparency
                local result

                if type(v508.data) ~= "table" then
                    continue
                end

                if not (v432 < 20) then
                    continue
                end

                v432 += 1
                local v512 = v394[v508.kind] or {"flag", colors.Accent}
                local newUi3 = ui.new
                local v514 = {Name = "F" .. layoutOrder, Size = UDim2.new(1, 0, 0, 44), LayoutOrder = layoutOrder, BackgroundColor3 = colors.Void}

                if v432 % 2 == 0 then
                    backgroundTransparency = 0.85
                else
                    backgroundTransparency = 1
                end

                v514.BackgroundTransparency = backgroundTransparency
                v514.Parent = parent10
                local parent11 = newUi3("Frame", v514)
                local parent14 = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = udim2FromOffset(28, 28), BackgroundColor3 = v512[2], BackgroundTransparency = 0.8, (ui.Corner(theme.Radius.Pill)), Parent = parent11})
                ui.Glyph(v512[1], 16, v512[2], {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent14})
                local success, result2 = pcall(v509, v508.data)
                local v519 = {Name = "Text", TextSize = 15}

                if success then
                    result = result2
                else
                    result = ""
                end

                v519.Text = result
                v519.FontFace = fonts.Bold
                v519.Position = udim2FromOffset(50, 0)
                v519.Size = UDim2.new(1, -150, 1, 0)
                v519.Parent = parent11
                label(v519)
                caps(string.upper((ago(v508.at))), {TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = udim2FromOffset(90, 14), Parent = parent11})
            end
        end

        if v432 == 0 then
            label({Name = "NoFeed", Text = "Nothing yet.", TextSize = 14, FontFace = fonts.SemiBold, TextColor3 = textColor3, Size = UDim2.new(1, -24, 0, 40), Position = udim2FromOffset(12, 0), Parent = parent10})
        end
    end

    local parent14 = ui.new("Frame", {Name = "Head", Size = UDim2.new(1, 0, 0, 40), Parent = tab3.page})
    local ui4 = ui.new("Frame", {Name = "TitleHolder", Size = UDim2.new(1, -220, 1, 0), Parent = parent14})
    local ui5 = ui.new("Frame", {Name = "InviteSlot", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = udim2FromOffset(200, 40), Parent = parent14})

    do
        local v523 = {{"PLAYER", 0}, {"GLORY", -300}, {"STATUS", -190}}
        local parent15 = ui.new("Frame", {Name = "Cols", Position = udim2FromOffset(0, 48), Size = UDim2.new(1, -14, 0, 16), Parent = tab3.page})

        for _, v526 in v523 do
            do
                local text = v526[1]
                local options = {}
                options.Position = if v526[2] == 0 then udim2FromOffset(16, 0) else UDim2.new(1, v526[2], 0, 0)
                options.Size = udim2FromOffset(110, 14)
                options.TextXAlignment = if v526[2] == 0 then Enum.TextXAlignment.Left else Enum.TextXAlignment.Center
                options.Parent = parent15
                caps(text, options)
            end
        end
    end

    local parent16 = ui.new("ScrollingFrame", {Name = "List", Position = udim2FromOffset(0, 70), Size = UDim2.new(1, 0, 1, -70), ScrollBarThickness = 3, Selectable = false, ui.List(Enum.FillDirection.Vertical, 6), (ui.Padding(4, 10, 10, 4)), Parent = tab3.page})

    do
        local function canManage(a531, a532)
            --[[
              name: canManage
              line: 1313
            ]]
            return not (a531 ~= "chief" or a532 == "chief") or (a531 == "elder" and a532 == "member")
        end
    end

    local function manage(value, tribe)
        --[[
          name: manage
          line: 1317
          upvalues:
            roleIn (copy, index: 1)
            act (copy, index: 2)
            openDialog (copy, index: 3)
            TribeEmblem (copy, index: 4)
            ui (copy, index: 5)
        ]]
        local v536 = {}

        if roleIn(tribe) == "chief" then
            if value.role == "member" then
                table.insert(
                    v536,
                    {
                        text = "PROMOTE TO ELDER",
                        style = "Primary",
                        fn = (function()
                            --[[
                              name: fn
                              line: 1322
                              upvalues:
                                act (copy, index: 1)
                                value (copy, index: 2)
                            ]]
                            act("Role", value.userId, "elder")
                        end)
                    }
                )
            elseif value.role == "elder" then
                table.insert(
                    v536,
                    {
                        text = "DEMOTE TO MEMBER",
                        fn = (function()
                            --[[
                              name: fn
                              line: 1326
                              upvalues:
                                act (copy, index: 1)
                                value (copy, index: 2)
                            ]]
                            act("Role", value.userId, "member")
                        end)
                    }
                )
            end

            table.insert(
                v536,
                {
                    text = "MAKE CHIEF",
                    fn = (function()
                        --[[
                          name: fn
                          line: 1330
                          upvalues:
                            openDialog (copy, index: 1)
                            value (copy, index: 2)
                            act (copy, index: 3)
                        ]]
                        openDialog(
                            `Make {value.display} the Chief?`,
                            "You'll become an Elder. Only the Chief can change ranks and edit the tribe.",
                            {
                                {
                                    text = "MAKE CHIEF",
                                    style = "Primary",
                                    fn = (function()
                                        --[[
                                          name: fn
                                          line: 1332
                                          upvalues:
                                            act (copy, index: 1)
                                            value (copy, index: 2)
                                        ]]
                                        act("Role", value.userId, "chief")
                                    end)
                                },
                                {text = "CANCEL"}
                            }
                        )
                    end)
                }
            )
        end

        table.insert(
            v536,
            {
                text = "REMOVE FROM TRIBE",
                style = "Danger",
                fn = (function()
                    --[[
                      name: fn
                      line: 1339
                      upvalues:
                        value (copy, index: 1)
                        tribe (copy, index: 2)
                        TribeEmblem (copy, index: 3)
                        ui (copy, index: 4)
                        openDialog (copy, index: 5)
                        act (copy, index: 6)
                    ]]
                    local formattedText
                    local number = tonumber(value.totalRenown) or 0
                    local v539 = math.min(number, (tonumber(value.weekRenown) or 0))

                    if not (0 < number) then
                        local v540
                        local tag = TribeEmblem.Tag

                        if type(tribe) ~= "table" then
                            v540 = tribe
                        else
                            v540 = tribe.tag
                        end

                        formattedText = `They'll leave {(tag(v540))}. They can be invited again.`
                    else
                        local v542
                        local tag = TribeEmblem.Tag

                        if type(tribe) ~= "table" then
                            v542 = tribe
                        else
                            v542 = tribe.tag
                        end

                        local v544 = tag(v542)
                        local v545 = ui.FormatNumber(number)
                        local v546 = not (0 < v539) and "" or ` ({(ui.FormatNumber(v539))} of it this week)`
                        formattedText = `{v544} loses the {v545} Glory they earned for it{v546}. They can be invited again.`
                    end

                    openDialog(
                        `Remove {value.display}?`,
                        formattedText,
                        {
                            {
                                text = "REMOVE",
                                style = "Danger",
                                fn = (function()
                                    --[[
                                      name: fn
                                      line: 1348
                                      upvalues:
                                        act (copy, index: 1)
                                        value (copy, index: 2)
                                    ]]
                                    act("Kick", value.userId)
                                end)
                            },
                            {text = "CANCEL"}
                        }
                    )
                end)
            }
        )

        table.insert(v536, {text = "CANCEL"})
        openDialog(tostring(value.display), `@{value.name}  ·  Level {value.level}`, v536)
    end

    local v547 = {hub = {"IN LOBBY", colors.Success}, match = {"IN MATCH", colors.Warning}, custom = {"CUSTOM MATCH", colors.Warning}}

    local function memberRow(value, tribe, layoutOrder)
        --[[
          name: memberRow
          line: 1363
          upvalues:
            roleIn (copy, index: 1)
            localPlayer (copy, index: 2)
            ui (copy, index: 3)
            v27 (ref,  index: 4)
            colors (copy, index: 5)
            parent16 (copy, index: 6)
            udim2FromOffset (copy, index: 7)
            theme (copy, index: 8)
            v547 (copy, index: 9)
            label (copy, index: 10)
            a26 (copy, index: 11)
            fonts (copy, index: 12)
            v16 (copy, index: 13)
            textColor3 (copy, index: 14)
            child (copy, index: 15)
            textColor32 (copy, index: 16)
            ago (copy, index: 17)
            players (copy, index: 18)
            timestamp (ref,  index: 19)
            openDialog (copy, index: 20)
            act (copy, index: 21)
            menuManager (copy, index: 22)
            manage (copy, index: 23)
        ]]
        local v552
        local v553
        local v554
        local v555
        local transparency
        local v557 = roleIn(tribe)
        local v558 = value.userId == localPlayer.UserId
        local newUi = ui.new
        local v560 = {Name = "M" .. tostring(value.userId), Size = UDim2.new(1, -4, 0, v27.row), LayoutOrder = layoutOrder}

        if v558 then
            v552 = colors.AccentDeep
        else
            v552 = colors.PanelHi
        end

        v560.BackgroundColor3 = v552
        v560.BackgroundTransparency = v558 and 0.45 or layoutOrder % 2 ~= 0 and 0.35 or 0.55
        v560[1] = (ui.Corner(12))
        v560.Parent = parent16
        local parent = newUi("Frame", v560)

        if v558 then
            ui.Stroke(colors.Accent, 1, 0.45).Parent = parent
        end

        local v562 = v27.row - 18
        local parent2 = ui.new("ImageLabel", {Name = "Head", Image = `rbxthumb://type=AvatarHeadShot&id={value.userId}&w=150&h=150`, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = udim2FromOffset(v562, v562), BackgroundColor3 = colors.Raised, (ui.Corner(theme.Radius.Pill)), Parent = parent})
        local v564 = value.where ~= false and value.where ~= nil

        if v564 then
            local newUi2 = ui.new
            local v566 = {Name = "Dot", AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1.02, 1.02), Size = udim2FromOffset(13, 13)}
            local v567 = v547[value.where] or v547.hub
            v566.BackgroundColor3 = v567[2]
            v566[1], v566[2] = ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Panel, 2, 0))
            v566.Parent = parent2
            newUi2("Frame", v566)
        else
            parent2.ImageTransparency = 0.35
        end

        local v568 = v562 + 26
        local parent3 = ui.new("Frame", {Name = "NameRow", Position = udim2FromOffset(v568, (math.floor(v27.row / 2) - v27.text) - 2), Size = UDim2.new(1, -(v568 + 420), 0, v27.text + 4), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
        local v570 = {Name = "Name", LayoutOrder = 1}
        local text = tostring(value.display)

        if v558 then
            v553 = "  " .. a26.Loc.T("(you)")
        else
            v553 = ""
        end

        v570.Text = text .. v553
        v570.FontFace = fonts.Heavy
        v570.TextSize = v27.text
        v570.AutomaticSize = Enum.AutomaticSize.X
        v570.Size = udim2FromOffset(0, v27.text + 4)
        v570.Parent = parent3
        label(v570)

        if const v572 = v16[value.role] then
            ui.Pill(v572.text, v572.color, {LayoutOrder = 2, Height = 20, TextSize = 11, Parent = parent3})
        end

        label({Name = "Sub", Text = `@{value.name}  ·  Lv {value.level}`, FontFace = fonts.SemiBold, TextSize = v27.sub, TextColor3 = textColor3, Position = udim2FromOffset(v568, math.floor(v27.row / 2) + 3), Size = UDim2.new(1, -(v568 + 420), 0, v27.sub + 2), Parent = parent})
        local number = tonumber(value.weekRenown) or 0
        local v574 = {Name = "Renown", TextSize = 20, Text = tostring(number), FontFace = fonts.Display}

        if child.CHEST_MIN <= number then
            v554 = textColor32
        else
            v554 = colors.TextDim
        end

        v574.TextColor3 = v554
        v574.TextXAlignment = Enum.TextXAlignment.Center
        v574.AnchorPoint = Vector2.new(0, 0.5)
        v574.Position = UDim2.new(1, -300, 0.5, 0)
        v574.Size = udim2FromOffset(110, 24)
        v574.Parent = parent
        label(v574)

        if v564 then
            v555 = v547[value.where] or v547.hub
        else
            local uppercaseText
            local v576 = {}

            if not (0 < (tonumber(value.lastSeen) or 0)) then
                uppercaseText = "OFFLINE"
            else
                uppercaseText = string.upper((ago(value.lastSeen)))
            end

            v576[1], v576[2] = uppercaseText, colors.TextMuted
            v555 = v576
        end

        local pill = ui.Pill
        local v578 = v555[1]
        local v579 = v555[2]
        local v580 = {Height = 22, TextSize = 11, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -135, 0.5, 0)}

        if v564 then
            transparency = 0.15
        else
            transparency = 0.75
        end

        v580.Transparency = transparency
        v580.TextColor = if v564 then colors.TextDark else colors.TextDim
        v580.Parent = parent
        pill(v578, v579, v580).Name = "Status"
        local parent4 = ui.new("Frame", {Name = "Actions", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = udim2FromOffset(78, 40), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent})

        if not v558 then
            if players:GetPlayerByUserId(value.userId) then
                local parent5 = ui.IconButton({Name = "Invite", LayoutOrder = 1, Size = udim2FromOffset(38, 38), Color = colors.Accent, Parent = parent4})
                ui.Glyph("person-plus", 18, colors.Text, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent5})

                parent5.Activated:Connect(
                    function()
                        --[[
                          line: 1427
                          upvalues:
                            timestamp (ref,  index: 1)
                            a26 (copy, index: 2)
                            value (copy, index: 3)
                        ]]
                        if not (0.5 <= os.clock() - timestamp) then
                            return
                        end

                        local v583, v584, v585 = a26.Remotes.Invoke("PartyAction", "Invite", value.userId)

                        if v583 and v584 == true then
                            a26.Toast(`Party invite sent to {value.display}`, "success")
                            return
                        end

                        local toast = a26.Toast
                        local v587 = if v583 then v585 or "Couldn't invite them" else v584
                        toast(tostring(v587), "error")
                    end
                )
            elseif value.where == "hub" and value.jobId and value.jobId ~= game.JobId then
                local parent6 = ui.IconButton({Name = "Join", LayoutOrder = 1, Size = udim2FromOffset(38, 38), Color = colors.Accent, Parent = parent4})
                ui.Glyph("person-teleport", 18, colors.Text, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent6})

                parent6.Activated:Connect(
                    function()
                        --[[
                          line: 1441
                          upvalues:
                            timestamp (ref,  index: 1)
                            openDialog (copy, index: 2)
                            value (copy, index: 3)
                            act (copy, index: 4)
                            a26 (copy, index: 5)
                            menuManager (copy, index: 6)
                        ]]
                        if not (0.5 <= os.clock() - timestamp) then
                            return
                        end

                        openDialog(
                            `Join {value.display}?`,
                            "You'll move to their lobby.",
                            {
                                {
                                    text = "JOIN THEIR LOBBY",
                                    style = "Primary",
                                    fn = (function()
                                        --[[
                                          name: fn
                                          line: 1446
                                          upvalues:
                                            act (copy, index: 1)
                                            value (copy, index: 2)
                                            a26 (copy, index: 3)
                                            menuManager (copy, index: 4)
                                        ]]
                                        if act("Visit", value.userId) then
                                            a26.Toast(`Joining {value.display}'s lobby...`, "info")
                                            menuManager.Close("Tribe")
                                        end
                                    end)
                                },
                                {text = "CANCEL"}
                            }
                        )
                    end
                )
            end

            local role = value.role

            if v557 == "chief" and role ~= "chief" or v557 == "elder" and role == "member" then
                local parent7 = ui.IconButton({Name = "Manage", LayoutOrder = 2, Size = udim2FromOffset(38, 38), Color = colors.Raised, Parent = parent4})
                ui.Glyph("three-dots-horizontal", 18, colors.Text, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent7})

                parent7.Activated:Connect(
                    function()
                        --[[
                          line: 1459
                          upvalues:
                            timestamp (ref,  index: 1)
                            manage (copy, index: 2)
                            value (copy, index: 3)
                            tribe (copy, index: 4)
                        ]]
                        if 0.5 <= os.clock() - timestamp then
                            manage(value, tribe)
                        end
                    end
                )
            end
        end

        return parent
    end

    local function invitePicker()
        --[[
          name: invitePicker
          line: 1469
          upvalues:
            openDialog (copy, index: 1)
            ui (copy, index: 2)
            v42 (ref,  index: 3)
            roleIn (copy, index: 4)
            tribes (copy, index: 5)
            players (copy, index: 6)
            localPlayer (copy, index: 7)
            colors (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            theme (copy, index: 10)
            label (copy, index: 11)
            fonts (copy, index: 12)
            smallButton (copy, index: 13)
            act (copy, index: 14)
            textColor3 (copy, index: 15)
        ]]
        openDialog(
            "Invite players",
            "Players in this lobby who aren't in a tribe. Invites last 24 hours.",
            {{text = "DONE"}},
            function(parent)
                --[[
                  line: 1470
                  upvalues:
                    ui (copy, index: 1)
                    v42 (ref,  index: 2)
                    roleIn (copy, index: 3)
                    tribes (copy, index: 4)
                    players (copy, index: 5)
                    localPlayer (copy, index: 6)
                    colors (copy, index: 7)
                    udim2FromOffset (copy, index: 8)
                    theme (copy, index: 9)
                    label (copy, index: 10)
                    fonts (copy, index: 11)
                    smallButton (copy, index: 12)
                    act (copy, index: 13)
                    textColor3 (copy, index: 14)
                ]]
                local v593
                local v594
                ui.List(Enum.FillDirection.Vertical, 6).Parent = parent
                local count = 0
                local tribe = v42 and v42.tribe

                if type(tribe) ~= "table" then
                    v593 = tribes.Mine()
                else
                    v593 = {id = tribe.id, role = roleIn(tribe)}
                end

                local v597 = {}

                if not v593 or type(v593.invites) ~= "table" then
                    v594 = {}
                else
                    v594 = v593.invites
                end

                for _, v599 in v594 do
                    if type(v599) == "table" and type(v599.userId) == "number" then
                        v597[v599.userId] = true
                    end
                end

                for _, player in players:GetPlayers() do
                    local tribeId = player:GetAttribute("TribeId")

                    if player ~= localPlayer then
                        if type(tribeId) ~= "number" or tribeId == 0 then
                            count += 1
                            local parent2 = ui.new("Frame", {Name = player.Name, Size = UDim2.new(1, 0, 0, 46), LayoutOrder = count, ZIndex = 22, BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.5, (ui.Corner(10)), Parent = parent})
                            ui.new("ImageLabel", {Name = "Head", Image = `rbxthumb://type=AvatarHeadShot&id={player.UserId}&w=150&h=150`, Position = udim2FromOffset(6, 5), Size = udim2FromOffset(36, 36), BackgroundColor3 = colors.Raised, ZIndex = 22, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
                            label({Name = "Name", TextSize = 16, ZIndex = 22, Text = player.DisplayName, FontFace = fonts.Heavy, Position = udim2FromOffset(52, 0), Size = UDim2.new(1, -160, 1, 0), Parent = parent2})
                            local v604 = nil

                            v604 = smallButton(
                                "INVITE",
                                "Primary",
                                parent2,
                                function()
                                    --[[
                                      line: 1488
                                      upvalues:
                                        act (copy, index: 1)
                                        player (copy, index: 2)
                                        v604 (ref,  index: 3)
                                    ]]
                                    if act("Invite", player.UserId) then
                                        v604:SetText("SENT")
                                        v604:SetEnabled(false)
                                    end
                                end,
                                {Width = 96, Height = 36, TextSize = 15, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0)}
                            )

                            v604.Instance.ZIndex = 23

                            if v597[player.UserId] then
                                v604:SetText("SENT")
                                v604:SetEnabled(false)
                            end
                        end
                    end
                end

                if count == 0 then
                    label({Name = "None", Text = "Nobody to invite here right now.", TextSize = 15, ZIndex = 22, FontFace = fonts.SemiBold, TextColor3 = textColor3, Size = UDim2.new(1, 0, 0, 30), Parent = parent})
                end
            end
        )
    end

    local v605 = {}

    do
        local function lookupName(userId, callback)
            --[[
              name: lookupName
              line: 1509
              upvalues:
                v605 (copy, index: 1)
                players (copy, index: 2)
            ]]
            if v605[userId] then
                callback(v605[userId])
                return
            end

            task.spawn(
                function()
                    --[[
                      line: 1514
                      upvalues:
                        players (copy, index: 1)
                        userId (copy, index: 2)
                        v605 (copy, index: 3)
                        callback (copy, index: 4)
                    ]]
                    local success, name = pcall(
                        function()
                            --[[
                              line: 1515
                              upvalues:
                                players (copy, index: 1)
                                userId (copy, index: 2)
                            ]]
                            return players:GetNameFromUserIdAsync(userId)
                        end
                    )

                    if success and type(name) == "string" then
                        v605[userId] = name
                        callback(name)
                    end
                end
            )
        end
    end

    local function pendingRow(a612, layoutOrder)
        --[[
          name: pendingRow
          line: 1524
          upvalues:
            ui (copy, index: 1)
            v27 (ref,  index: 2)
            colors (copy, index: 3)
            parent16 (copy, index: 4)
            udim2FromOffset (copy, index: 5)
            theme (copy, index: 6)
            label (copy, index: 7)
            fonts (copy, index: 8)
            ago (copy, index: 9)
            textColor3 (copy, index: 10)
            v605 (copy, index: 11)
            players (copy, index: 12)
            smallButton (copy, index: 13)
            act (copy, index: 14)
            a26 (copy, index: 15)
        ]]
        local display
        local name
        local formattedText
        local name2
        local number = tonumber(a612.userId) or 0
        local parent = ui.new("Frame", {Name = "I" .. tostring(number), Size = UDim2.new(1, -4, 0, v27.row), LayoutOrder = layoutOrder, BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.55, (ui.Corner(12)), Parent = parent16})
        ui.new("ImageLabel", {Name = "Head", Image = `rbxthumb://type=AvatarHeadShot&id={number}&w=150&h=150`, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = udim2FromOffset(v27.row - 18, v27.row - 18), BackgroundColor3 = colors.Raised, (ui.Corner(theme.Radius.Pill)), Parent = parent})
        local v620 = v27.row + 8

        if type(a612.display) == "string" and a612.display ~= "" then
            display = a612.display
        else
            display = nil
        end

        if type(a612.name) == "string" and a612.name ~= "" then
            name = a612.name
        else
            name = nil
        end

        local v621 = {Name = "Name", Text = display or name or "Player", FontFace = fonts.Heavy, TextSize = v27.text, Position = udim2FromOffset(v620, (math.floor(v27.row / 2) - v27.text) - 2), Size = UDim2.new(1, -(v620 + 150), 0, v27.text + 4), Parent = parent}
        local v622 = label(v621)
        local v623 = math.max(0, (tonumber(a612.expiresAt) or 0) - os.time())

        if not (3600 <= v623) then
            formattedText = `{(math.max(1, v623 // 60))}m`
        else
            formattedText = `{v623 // 3600}h`
        end

        local function sub(a625)
            --[[
              name: sub
              line: 1534
              upvalues:
                a612 (copy, index: 1)
                ago (copy, index: 2)
                formattedText (copy, index: 3)
            ]]
            local v626 = not a625 and "" or `@{a625}  ·  `
            return (`{v626}invited by {tostring((a612.from or "?"))} {ago(a612.at)}  ·  expires in {formattedText}`)
        end

        if not name or display ~= nil and string.lower(name) == string.lower(display) then
            name2 = nil
        else
            name2 = name
        end

        local v627 = {Name = "Sub"}
        local v628 = not name2 and "" or `@{name2}  ·  `
        v627.Text = `{v628}invited by {tostring((a612.from or "?"))} {ago(a612.at)}  ·  expires in {formattedText}`
        v627.FontFace = fonts.SemiBold
        v627.TextSize = v27.sub
        v627.TextColor3 = textColor3
        v627.Position = udim2FromOffset(v620, math.floor(v27.row / 2) + 3)
        v627.Size = UDim2.new(1, -(v620 + 150), 0, v27.sub + 2)
        v627.Parent = parent
        label(v627)

        if not display and not name and 0 < number then
            local v629 = function(text)
                --[[
                  line: 1542
                  upvalues:
                    v622 (copy, index: 1)
                ]]
                if v622.Parent then
                    v622.Text = text
                end
            end

            if v605[number] then
                local text = v605[number]

                if v622.Parent then
                    v622.Text = text
                end
            else
                task.spawn(
                    function()
                        --[[
                          line: 1514
                          upvalues:
                            players (copy, index: 1)
                            number (copy, index: 2)
                            v605 (copy, index: 3)
                            v629 (copy, index: 4)
                        ]]
                        local success, name = pcall(
                            function()
                                --[[
                                  line: 1515
                                  upvalues:
                                    players (copy, index: 1)
                                    number (copy, index: 2)
                                ]]
                                return players:GetNameFromUserIdAsync(number)
                            end
                        )

                        if success and type(name) == "string" then
                            v605[number] = name
                            v629(name)
                        end
                    end
                )
            end
        end

        local ui2 = ui.new("Frame", {Name = "Actions", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = udim2FromOffset(130, 40), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent})

        smallButton(
            "CANCEL",
            "Dark",
            ui2,
            function()
                --[[
                  line: 1549
                  upvalues:
                    act (copy, index: 1)
                    number (copy, index: 2)
                    a26 (copy, index: 3)
                    v622 (copy, index: 4)
                ]]
                if act("Uninvite", number) then
                    a26.Toast(`Invite to {v622.Text} withdrawn`, "info")
                end
            end,
            {Width = 110, TextSize = 15}
        )
    end

    local function renderMembers(tribe)
        --[[
          name: renderMembers
          line: 1556
          upvalues:
            clear (copy, index: 1)
            parent16 (copy, index: 2)
            ui5 (copy, index: 3)
            ui4 (copy, index: 4)
            section (copy, index: 5)
            child (copy, index: 6)
            udim2FromOffset (copy, index: 7)
            roleIn (copy, index: 8)
            smallButton (copy, index: 9)
            invitePicker (copy, index: 10)
            ui (copy, index: 11)
            colors (copy, index: 12)
            v27 (ref,  index: 13)
            theme (copy, index: 14)
            label (copy, index: 15)
            fonts (copy, index: 16)
            ago (copy, index: 17)
            textColor3 (copy, index: 18)
            act (copy, index: 19)
            memberRow (copy, index: 20)
            pendingRow (copy, index: 21)
        ]]
        local v637
        local v638
        local v639
        local v640
        clear(parent16)
        clear(ui5)
        clear(ui4)

        if type(tribe.membersList) ~= "table" then
            v637 = {}
        else
            v637 = tribe.membersList
        end

        local count = 0

        for _, v643 in v637 do
            if v643.where then
                count += 1
            end
        end

        section("MEMBERS", `{#v637}/{child.MAX_MEMBERS}`, `{count} online`, 1, ui4).Position = udim2FromOffset(0, 9)
        local v644 = roleIn(tribe)
        local v645 = v644 == "chief" or v644 == "elder"
        if v645 then
            smallButton(
                "INVITE PLAYERS",
                "Primary",
                ui5,
                function()
                    --[[
                      line: 1571
                      upvalues:
                        invitePicker (copy, index: 1)
                    ]]
                    invitePicker()
                end,
                {TextSize = 15, Size = UDim2.fromScale(1, 1), Icon = ui.Glyph("person-plus", 18, colors.Text)}
            )
        end

        local v646 = 0

        if type(tribe.requests) ~= "table" then
            v638 = {}
        else
            v638 = tribe.requests
        end

        if v645 and 0 < #v638 then
            local v647
            local layoutOrder = v646 + 1
            section("JOIN REQUESTS", #v638, nil, layoutOrder, parent16, colors.Warning)
            v647 = layoutOrder

            for _, v650 in v638 do
                local layoutOrder2 = v647 + 1
                local parent = ui.new("Frame", {Name = "R" .. tostring(v650.userId), Size = UDim2.new(1, -4, 0, v27.row), LayoutOrder = layoutOrder2, BackgroundColor3 = Color3.fromRGB(60, 46, 20), BackgroundTransparency = 0.35, ui.Corner(12), (ui.Stroke(colors.Warning, 1, 0.6)), Parent = parent16})
                ui.new("ImageLabel", {Name = "Head", Image = `rbxthumb://type=AvatarHeadShot&id={v650.userId}&w=150&h=150`, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = udim2FromOffset(v27.row - 18, v27.row - 18), BackgroundColor3 = colors.Raised, (ui.Corner(theme.Radius.Pill)), Parent = parent})
                local v653 = v27.row + 8
                label({Name = "Name", Text = tostring(v650.display), FontFace = fonts.Heavy, TextSize = v27.text, Position = udim2FromOffset(v653, (math.floor(v27.row / 2) - v27.text) - 2), Size = UDim2.new(1, -(v653 + 260), 0, v27.text + 4), Parent = parent})
                label({Name = "Sub", Text = `@{v650.name}  ·  Lv {v650.level}  ·  asked {(ago(v650.at))}`, FontFace = fonts.SemiBold, TextSize = v27.sub, TextColor3 = textColor3, Position = udim2FromOffset(v653, math.floor(v27.row / 2) + 3), Size = UDim2.new(1, -(v653 + 260), 0, v27.sub + 2), Parent = parent})
                local ui2 = ui.new("Frame", {Name = "Actions", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = udim2FromOffset(240, 40), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent})
                smallButton(
                    "ACCEPT",
                    "Success",
                    ui2,
                    function()
                        --[[
                          line: 1588
                          upvalues:
                            act (copy, index: 1)
                            v650 (copy, index: 2)
                        ]]
                        act("Respond", v650.userId, true)
                    end,
                    {Width = 110, LayoutOrder = 1, TextSize = 15}
                )
                smallButton(
                    "DECLINE",
                    "Dark",
                    ui2,
                    function()
                        --[[
                          line: 1591
                          upvalues:
                            act (copy, index: 1)
                            v650 (copy, index: 2)
                        ]]
                        act("Respond", v650.userId, false)
                    end,
                    {Width = 110, LayoutOrder = 2, TextSize = 15}
                )
                v647 = layoutOrder2
            end

            v646 = v647 + 1
            section("MEMBERS", nil, nil, v646, parent16)
        end

        local values = table.clone(v637)
        local v656 = {chief = 0, elder = 1, member = 2}

        table.sort(
            values,
            function(left, right)
                --[[
                  line: 1601
                  upvalues:
                    v656 (copy, index: 1)
                ]]
                local v659 = left.where and 0 or 1
                local v660 = right.where and 0 or 1

                if v659 ~= v660 then
                    return v659 < v660
                end

                if (v656[left.role] or 3) ~= (v656[right.role] or 3) then
                    return (v656[left.role] or 3) < (v656[right.role] or 3)
                end

                local number = tonumber(left.weekRenown) or 0

                return (tonumber(right.weekRenown) or 0) < number
            end
        )

        v639 = v646

        for v662, value in values do
            local layoutOrder = v639 + 1
            local v665 = memberRow(value, tribe, layoutOrder)
            ui.Enter(v665, Vector2.new(0, 8), math.min(v662 * 0.025, 0.25), UDim2.new())
            v639 = layoutOrder
        end

        if type(tribe.invites) ~= "table" then
            v640 = {}
        else
            v640 = tribe.invites
        end

        if v645 and 0 < #v640 then
            local layoutOrder = v639 + 1
            section("PENDING INVITES", `{#v640}/{tonumber(tribe.inviteMax) or 50}`, "expire after 24 h", layoutOrder, parent16, colors.Accent)
            local v667 = layoutOrder

            for _, v669 in v640 do
                local layoutOrder3 = v667 + 1
                pendingRow(v669, layoutOrder3)
                v667 = layoutOrder3
            end
        end
    end

    local parent17 = ui.new("Frame", {Name = "Top", Size = UDim2.new(1, 0, 0, 46), Parent = tab4.page})
    local parent18 = ui.new("Frame", {Name = "Period", Size = udim2FromOffset(280, 46), BackgroundColor3 = backgroundColor3, BackgroundTransparency = 0.25, ui.Corner(theme.Radius.Pill), ui.Padding(4, 4, 4, 4), (ui.List(Enum.FillDirection.Horizontal, 4)), Parent = parent17})
    local v673 = "top"
    local v674 = {}

    for layoutOrder, v676 in {{"top", "THIS WEEK"}, {"alltime", "ALL TIME"}} do
        v674[v676[1]] = ui.new("TextButton", {Name = v676[1], Text = v676[2], AutoButtonColor = false, FontFace = fonts.Heavy, TextSize = 14, TextColor3 = colors.TextDim, Size = UDim2.new(0.5, -2, 1, 0), LayoutOrder = layoutOrder, BackgroundColor3 = colors.Accent, BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = parent18})
    end

    local v677 = label({Name = "Note", Text = "", RichText = true, TextSize = 15, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(1, -300, 0, 20), Parent = parent17})
    local parent19 = ui.new("ScrollingFrame", {Name = "List", Position = udim2FromOffset(0, 58), Size = UDim2.new(1, 0, 1, -58), ScrollBarThickness = 3, Selectable = false, ui.List(Enum.FillDirection.Vertical, 8), (ui.Padding(4, 10, 10, 4)), Parent = tab4.page})
    local parent20 = ui.new("Frame", {Name = "Pinned", Visible = false, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, v27.row + 22), Parent = tab4.page})
    local parent21 = ui.new("Frame", {Name = "Empty", Visible = false, Position = udim2FromOffset(0, 120), Size = UDim2.new(1, 0, 0, 120), Parent = tab4.page})
    ui.Glyph("trophy", 48, colors.TextMuted, {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Parent = parent21})
    local v681 = label({Name = "Text", Text = "", TextSize = 17, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Center, Position = udim2FromOffset(0, 60), Size = UDim2.new(1, 0, 0, 24), Parent = parent21})
    local v682 = {textColor32, Color3.fromRGB(196, 206, 222), Color3.fromRGB(222, 140, 74)}

    do
        local function boardValue(a684)
            --[[
              name: boardValue
              line: 1693
              upvalues:
                v673 (ref, index: 1)
            ]]
            local v685 = if v673 == "alltime" then a684.renown else a684.weekRenown
            return tonumber(v685) or 0
        end
    end

    local function boardRow(a687, a688, parent, layoutOrder: number, a691: boolean)
        --[[
          name: boardRow
          line: 1697
          upvalues:
            v27 (ref,  index: 1)
            ui (copy, index: 2)
            child (copy, index: 3)
            colors (copy, index: 4)
            openable (copy, index: 5)
            v682 (copy, index: 6)
            udim2FromOffset (copy, index: 7)
            theme (copy, index: 8)
            label (copy, index: 9)
            fonts (copy, index: 10)
            TribeEmblem (copy, index: 11)
            textColor3 (copy, index: 12)
            rowStat (copy, index: 13)
            v673 (ref,  index: 14)
            textColor32 (copy, index: 15)
        ]]
        local v692
        local v693
        local v694
        local v695 = v27.row + 8
        local parent2 = ui.new("TextButton", {Name = "R" .. tostring((a688 or 0)), Text = "", AutoButtonColor = false, Size = UDim2.new(1, -4, 0, v695), LayoutOrder = layoutOrder, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.1, ClipsDescendants = true, (ui.Corner(12)), Parent = parent})
        ui.Gradient(child.Color(a687.color1):Lerp(colors.Panel, 0.8), colors.PanelHi:Lerp(colors.Panel, 0.55), 0).Parent = parent2

        if a691 then
            v692 = ui.Stroke(colors.Accent, 2, 0)
        else
            v692 = ui.Stroke(colors.Stroke, 1, 0.92)
        end

        v692.Parent = parent2
        openable(parent2, v692, a687)
        local v697 = a688 and v682[a688]
        local v698 = ui.Compact and 46 or 56
        local newUi = ui.new
        local v700 = {Name = "Rank", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, (v698 / 2) + 10, 0.5, 0), Size = udim2FromOffset(v698 - 6, v698 - 6), BackgroundColor3 = v697
            or colors.Inset}
        v700.BackgroundTransparency = v697 and 0.78 or 1
        v700[1] = (ui.Corner(theme.Radius.Pill))
        v700.Parent = parent2
        local parent3 = newUi("Frame", v700)
        local v702 = {Name = "Text", Text = if a688 then tostring(a688) else "-"}
        v702.FontFace = fonts.Display
        v702.TextSize = if a688 and 100 <= a688 then v27.text else v27.text + 6
        v702.TextColor3 = v697 or colors.TextDim
        v702.TextXAlignment = Enum.TextXAlignment.Center
        v702.TextTruncate = Enum.TextTruncate.None
        v702.Size = UDim2.fromScale(1, 1)
        v702.Parent = parent3
        label(v702)
        local v703 = v698 + 14
        local newTribeEmblem = TribeEmblem.new
        local v705 = v27.row - 6
        local v706 = {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v703, 0.5, 0), Parent = parent2}
        newTribeEmblem(v705, v706):Set(a687.icon, a687.color1, a687.color2, a687.tag)
        local v707 = v703 + v27.row + 8
        local v708 = ui.Compact and 96 or 260
        local v709 = {Name = "Name", RichText = true}
        local stringFormat = string.format
        local v711 = TribeEmblem.TagColor(a687.color1):ToHex()
        local tag = TribeEmblem.Tag

        if type(a687) ~= "table" then
            v693 = a687
        else
            v693 = a687.tag
        end

        v709.Text = stringFormat("<font color=\"#%s\">%s</font>  %s", v711, tag(v693), (tostring(a687.name or "")))
        v709.FontFace = fonts.Heavy
        v709.TextSize = v27.text
        v709.Position = udim2FromOffset(v707, (math.floor(v695 / 2) - v27.text) - 2)
        v709.Size = UDim2.new(1, -((v707 + v708) + 12), 0, v27.text + 2)
        v709.Parent = parent2
        label(v709)
        local number = tonumber(a687.members) or 0
        local number2 = tonumber(a687.held) or 0

        if number ~= 1 then
            v694 = "members"
        else
            v694 = "member"
        end

        local v715 = `{number} {v694}`

        if 0 < number2 and ui.Compact then
            local v716 = number2 ~= 1 and "maps" or "map"
            v715 ..= `  ·  holds {number2} {v716}`
        end

        if a691 then
            v715 = `<font color="#{(colors.Accent:ToHex())}">Your tribe</font>  ·  ` .. v715
        end

        label({Name = "Sub", RichText = true, Text = v715, FontFace = fonts.SemiBold, TextSize = v27.sub, TextColor3 = textColor3, Position = udim2FromOffset(v707, math.floor(v695 / 2) + 3), Size = UDim2.new(1, -((v707 + v708) + 12), 0, v27.sub + 2), Parent = parent2})
        local ui2 = ui.new("Frame", {Name = "Stats", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = udim2FromOffset(v708, 40), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent2})

        if not ui.Compact then
            local v718
            rowStat(ui2, `{number}/{child.MAX_MEMBERS}`, "MEMBERS", 1)
            local text = tostring(number2)

            if not (0 < number2) then
                v718 = colors.TextDim
            else
                v718 = colors.Text
            end

            rowStat(ui2, text, "MAPS HELD", 2, v718)
        end

        local formatNumber = ui.FormatNumber
        local v721 = if v673 == "alltime" then a687.renown else a687.weekRenown
        rowStat(ui2, formatNumber((tonumber(v721) or 0)), "GLORY", 3, textColor32)

        return parent2
    end

    local function paintPeriod()
        --[[
          name: paintPeriod
          line: 1771
          upvalues:
            v674 (copy, index: 1)
            v673 (ref,  index: 2)
            colors (copy, index: 3)
            child (copy, index: 4)
            textColor32 (copy, index: 5)
            a26 (copy, index: 6)
            v677 (copy, index: 7)
            untilText (copy, index: 8)
        ]]
        for v723, v724 in v674 do
            v724.BackgroundTransparency = v723 ~= v673 and 1 or 0
            v724.TextColor3 = if v723 == v673 then colors.Text else colors.TextDim
        end

        if v673 ~= "top" then
            a26.Loc.Rich(v677, "Every match since tribes began")
            return
        end

        local v725 = child.WeekOf(os.time())
        local v726 = child.TopGiftTickets(v725)
        local formattedText = ""

        if v726 and 0 < #v726 then
            local parts = {}

            for _, v730 in v726 do
                table.insert(parts, (tostring(v730)))
            end

            local v731 = textColor32:ToHex()
            local v732 = #v726 == 1 and "#1" or "TOP " .. #v726
            formattedText = `<font color="#{v731}">{v732}: {(table.concat(parts, " / "))} TICKETS PER PLAYER</font>  ·  `
        end

        a26.Loc.Rich(v677, (`{formattedText}Resets in <font color="#{colors.Text:ToHex()}">{(untilText(child.WeekEndsAt(v725)))}</font>`))
    end

    local count4 = 0
    local count5 = 0
    local formattedText = nil
    local v736 = nil
    local v737 = nil

    local function drawPin(a739)
        --[[
          name: drawPin
          line: 1806
          upvalues:
            v673 (ref,  index: 1)
            httpService (copy, index: 2)
            v737 (ref,  index: 3)
            clear (copy, index: 4)
            parent20 (copy, index: 5)
            parent19 (copy, index: 6)
            v27 (ref,  index: 7)
            ui (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            colors (copy, index: 10)
            boardRow (copy, index: 11)
        ]]
        local v740
        local v741 = v673
        local success, result = pcall(httpService.JSONEncode, httpService, (a739 or false))

        if success then
            v740 = result
        else
            v740 = tostring(os.clock())
        end

        local v744 = v741 .. v740

        if v744 == v737 then
            return
        end

        v737 = v744
        clear(parent20)

        if type(a739) == "table" then
            if type(a739.tribe) == "table" then
                local rank
                local tribe = a739.tribe
                local v747 = if v673 == "alltime" then tribe.renown else tribe.weekRenown

                if not (0 < (tonumber(v747) or 0)) or type(a739.rank) ~= "number" then
                    rank = nil
                    parent20.Visible = true
                    parent20.Size = UDim2.new(1, 0, 0, v27.row + 22)
                    parent19.Size = UDim2.new(1, 0, 1, -((58 + v27.row) + 26))
                    ui.new("Frame", {Name = "Rule", BackgroundTransparency = 0.85, Position = udim2FromOffset(4, 2), Size = UDim2.new(1, -18, 0, 1), BackgroundColor3 = colors.Stroke, Parent = parent20})
                    local v748 = boardRow(tribe, rank, parent20, 1, true)
                    v748.AnchorPoint = Vector2.new(0, 1)
                    v748.Position = UDim2.new(0, 4, 1, -4)
                    v748.Size = UDim2.new(1, -18, 0, v27.row + 8)
                    ui.Enter(v748, Vector2.new(0, 10), 0.1, UDim2.new(0, 4, 1, -4))

                    return
                end

                rank = a739.rank
                parent20.Visible = true
                parent20.Size = UDim2.new(1, 0, 0, v27.row + 22)
                parent19.Size = UDim2.new(1, 0, 1, -((58 + v27.row) + 26))
                ui.new("Frame", {Name = "Rule", BackgroundTransparency = 0.85, Position = udim2FromOffset(4, 2), Size = UDim2.new(1, -18, 0, 1), BackgroundColor3 = colors.Stroke, Parent = parent20})
                local v748 = boardRow(tribe, rank, parent20, 1, true)
                v748.AnchorPoint = Vector2.new(0, 1)
                v748.Position = UDim2.new(0, 4, 1, -4)
                v748.Size = UDim2.new(1, -18, 0, v27.row + 8)
                ui.Enter(v748, Vector2.new(0, 10), 0.1, UDim2.new(0, 4, 1, -4))

                return
            end
        end

        parent20.Visible = false
        parent19.Size = UDim2.new(1, 0, 1, -58)
    end

    local function showBoard(a750, a751: number)
        --[[
          name: showBoard
          line: 1830
          upvalues:
            v42 (ref,  index: 1)
            roleIn (copy, index: 2)
            tribes (copy, index: 3)
            v673 (ref,  index: 4)
            drawPin (copy, index: 5)
            count5 (ref,  index: 6)
            count4 (ref,  index: 7)
            httpService (copy, index: 8)
            v737 (ref,  index: 9)
            clear (copy, index: 10)
            parent20 (copy, index: 11)
            parent19 (copy, index: 12)
            formattedText (ref,  index: 13)
            v736 (ref,  index: 14)
            parent21 (copy, index: 15)
            v681 (copy, index: 16)
            boardRow (copy, index: 17)
            ui (copy, index: 18)
        ]]
        local v752
        local v753
        local v754
        local tribe = v42 and v42.tribe

        if type(tribe) ~= "table" then
            v752 = tribes.Mine()
        else
            v752 = {id = tribe.id, role = roleIn(tribe)}
        end

        local v756 = if v752 then v752.id else nil
        local v757 = {}
        local v758 = false
        v753 = v758

        for _, v760 in a750 do
            if type(v760) == "table" then
                local v761 = if v673 == "alltime" then v760.renown else v760.weekRenown

                if not (0 < (tonumber(v761) or 0)) then
                    continue
                end

                table.insert(v757, v760)
                local v762 = v753 or v756 ~= nil and v760.id == v756
                v753 = v762
            end
        end

        local function pin()
            --[[
              name: pin
              line: 1842
              upvalues:
                v756 (copy, index: 1)
                v753 (ref,  index: 2)
                drawPin (copy, index: 3)
                tribes (copy, index: 4)
                v673 (ref,  index: 5)
                count5 (ref,  index: 6)
                a751 (copy, index: 7)
                count4 (ref,  index: 8)
                httpService (copy, index: 9)
                v737 (ref,  index: 10)
                clear (copy, index: 11)
                parent20 (copy, index: 12)
                parent19 (copy, index: 13)
            ]]
            local v764

            if v756 and not v753 then
                drawPin(tribes.CachedRank(v673))
                local v765 = v673
                local v766 = count5

                task.spawn(
                    function()
                        --[[
                          line: 1846
                          upvalues:
                            tribes (copy, index: 1)
                            v765 (copy, index: 2)
                            a751 (copy, index: 3)
                            count4 (ref,  index: 4)
                            v766 (copy, index: 5)
                            count5 (ref,  index: 6)
                            drawPin (copy, index: 7)
                        ]]
                        local v767, v768 = tribes.Rank(v765)

                        if v767 and a751 == count4 and v766 == count5 then
                            drawPin(v768)
                        end
                    end
                )

                return
            end

            local v769 = v673
            local success, result = pcall(httpService.JSONEncode, httpService, false)

            if success then
                v764 = result
            else
                v764 = tostring(os.clock())
            end

            local v772 = v769 .. v764

            if v772 == v737 then
                return
            end

            v737 = v772
            clear(parent20)
            parent20.Visible = false
            parent19.Size = UDim2.new(1, 0, 1, -58)
        end

        local v773 = v673
        local success, result = pcall(httpService.JSONEncode, httpService, a750)

        if success then
            v754 = result
        else
            v754 = tostring(os.clock())
        end

        local formattedText2 = `{v773}|{v756 or 0}|{v754}`

        if formattedText2 == formattedText then
            pin()
            return
        end

        local v777 = v736 ~= v673
        formattedText = formattedText2
        v736 = v673
        count5 += 1
        local v778 = count5
        clear(parent19)
        parent21.Visible = #v757 == 0
        v681.Text = v673 ~= "top" and "No tribe has earned Glory yet."
            or "No Glory yet this week. Win matches with tribemates to climb."

        local function build(key: number)
            --[[
              name: build
              line: 1868
              upvalues:
                v757 (copy, index: 1)
                boardRow (copy, index: 2)
                parent19 (copy, index: 3)
                v756 (copy, index: 4)
                v777 (copy, index: 5)
                ui (copy, index: 6)
            ]]
            local v781 = v757[key]
            local v782 = boardRow(v781, key, parent19, key, ((v756 ~= nil) and (v781.id == v756)))

            if v777 and key <= 10 then
                ui.Enter(v782, Vector2.new(0, 10), math.min(key * 0.03, 0.3), UDim2.new())
            end
        end

        for index = 1, math.min(#v757, 10) do
            build(index)
        end

        if 10 < #v757 then
            task.spawn(
                function()
                    --[[
                      line: 1879
                      upvalues:
                        v757 (copy, index: 1)
                        v778 (copy, index: 2)
                        count5 (ref,  index: 3)
                        build (copy, index: 4)
                    ]]
                    for index = 11, #v757 do
                        if (index - 10) % 8 == 1 then
                            task.wait()

                            if v778 ~= count5 then
                                return
                            end
                        end

                        build(index)
                    end
                end
            )
        end

        pin()
    end

    do
        local function loadBoard()
            --[[
              name: loadBoard
              line: 1893
              upvalues:
                count4 (ref,  index: 1)
                v673 (ref,  index: 2)
                paintPeriod (copy, index: 3)
                tribes (copy, index: 4)
                showBoard (copy, index: 5)
                v736 (ref,  index: 6)
                formattedText (ref,  index: 7)
                count5 (ref,  index: 8)
                clear (copy, index: 9)
                parent19 (copy, index: 10)
                httpService (copy, index: 11)
                v737 (ref,  index: 12)
                parent20 (copy, index: 13)
                parent21 (copy, index: 14)
                ui (copy, index: 15)
                v27 (ref,  index: 16)
                colors (copy, index: 17)
                v681 (copy, index: 18)
                child (copy, index: 19)
            ]]
            count4 += 1
            local v786 = count4
            local v787 = v673
            paintPeriod()
            local v788 = tribes.CachedBoard(v787)

            if type(v788) ~= "table" then
                if v736 ~= v787 then
                    local v789
                    formattedText = nil
                    v736 = nil
                    count5 += 1
                    clear(parent19)
                    local v790 = v673
                    local success, result = pcall(httpService.JSONEncode, httpService, false)

                    if success then
                        v789 = result
                    else
                        v789 = tostring(os.clock())
                    end

                    local v793 = v790 .. v789

                    if v793 ~= v737 then
                        v737 = v793
                        clear(parent20)
                        parent20.Visible = false
                        parent19.Size = UDim2.new(1, 0, 1, -58)
                    end

                    parent21.Visible = false

                    for layoutOrder = 1, 5 do
                        local ui2 = ui.new("Frame", {Name = "Skeleton", Size = UDim2.new(1, -4, 0, v27.row + 8), LayoutOrder = layoutOrder, BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.5, (ui.Corner(12)), Parent = parent19})
                        local v796 = {BackgroundTransparency = 0.78}
                        ui.Tween(ui2, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, layoutOrder * 0.12), v796)
                    end
                end
            else
                showBoard(v788, v786)
            end

            local v797, v798 = tribes.Board(v787)

            if v786 ~= count4 then
                return
            end

            if v797 and type(v798) == "table" then
                showBoard(v798, v786)
                return
            end

            if type(v788) ~= "table" then
                local v799
                formattedText = nil
                v736 = nil
                count5 += 1
                clear(parent19)
                local v800 = v673
                local success, result = pcall(httpService.JSONEncode, httpService, false)

                if success then
                    v799 = result
                else
                    v799 = tostring(os.clock())
                end

                local v803 = v800 .. v799

                if v803 ~= v737 then
                    v737 = v803
                    clear(parent20)
                    parent20.Visible = false
                    parent19.Size = UDim2.new(1, 0, 1, -58)
                end

                parent21.Visible = true
                v681.Text = tostring((v798 or child.Message("unavailable")))
            end
        end

        for v804, v805 in v674 do
            v805.Activated:Connect(
                function()
                    --[[
                      line: 1929
                      upvalues:
                        v673 (ref,  index: 1)
                        v804 (copy, index: 2)
                        timestamp (ref,  index: 3)
                        a26 (copy, index: 4)
                        loadBoard (copy, index: 5)
                    ]]
                    if v673 ~= v804 and 0.5 <= os.clock() - timestamp then
                        v673 = v804
                        a26.Sounds.Play("Click")
                        loadBoard()
                    end
                end
            )
        end

        v141.Leaderboard = loadBoard
    end

    local parent22 = ui.new("Frame", {Name = "MapArea", BackgroundColor3 = Color3.fromRGB(14, 52, 92), BackgroundTransparency = 0, ClipsDescendants = true, ui.Corner(14), (ui.Stroke(colors.Stroke, 1, 0.9)), Parent = tab5.page})
    local parent23 = column("Side", tab5.page, 10)
    local parent24 = ui.new("Frame", {Name = "Layer", Size = UDim2.fromScale(1, 1), Parent = parent22})
    local parent25 = ui.new("ScrollingFrame", {Name = "Tiles", Size = UDim2.fromScale(1, 1), ScrollBarThickness = 3, Selectable = false, Visible = false, (ui.Padding(12, 12, 12, 12)), Parent = parent22})
    local ui6 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(200, 150), CellPadding = udim2FromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent25})

    do
        local v811 = label({Name = "Loading", Text = "Loading the map...", TextSize = 17, FontFace = fonts.SemiBold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = parent22})
        local parent26 = ui.new("Frame", {Name = "Legend", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -10), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 30), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, ZIndex = 6, ui.Corner(theme.Radius.Pill), ui.Padding(0, 12, 0, 10), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent22})
        ui.new("Frame", {Name = "Ring", Size = udim2FromOffset(14, 14), BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 6, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Accent, 2, 0)), Parent = parent26})
        caps("YOUR TRIBE", {LayoutOrder = 2, ZIndex = 6, Size = udim2FromOffset(76, 14), TextColor3 = colors.TextDim, Parent = parent26})
        ui.new("Frame", {Name = "Fog", Size = udim2FromOffset(14, 14), BackgroundColor3 = Color3.fromRGB(58, 64, 78), LayoutOrder = 3, ZIndex = 6, (ui.Corner(theme.Radius.Pill)), Parent = parent26})
        caps("NOT IN ROTATION", {LayoutOrder = 4, ZIndex = 6, Size = udim2FromOffset(108, 14), TextColor3 = colors.TextDim, Parent = parent26})
        local v813 = nil
        local v814 = nil

        do
            local function holderOf(mapKey)
                --[[
                  name: holderOf
                  line: 1955
                  upvalues:
                    v814 (ref, index: 1)
                ]]
                local map = v814 and v814.maps and v814.maps[mapKey]

                if map and map.holder then
                    return v814.tribes and v814.tribes[tostring(map.holder)]
                end

                return nil
            end
        end

        local v818 = nil
        local v819 = {}

        local function regionAt(a821, a822)
            --[[
              name: regionAt
              line: 1967
              upvalues:
                TribeMapGrid (copy, index: 1)
                v819 (copy, index: 2)
            ]]
            local v823 = math.floor(a821 / TribeMapGrid.cell) + 1
            local rowKey = math.floor(a822 / TribeMapGrid.cell) + 1
            local row = TribeMapGrid.rows[rowKey]

            if not row or v823 < 1 or TribeMapGrid.cols < v823 then
                return nil
            end

            local v826 = v819[rowKey]
            if not v826 then
                v826 = {}

                for pattern, v828 in string.gmatch(row, "(%D)(%d+)") do
                    local v830 = if const startIndex = string.find("abcdefghijklmnopqrstuvwxyABCDEFGHIJKLMNOPQRSTUVWXY", pattern, 1, true) then TribeMapGrid.keys[startIndex]
                        or false else false

                    for _ = 1, tonumber(v828) or 0 do
                        table.insert(v826, v830)
                    end
                end

                v819[rowKey] = v826
            end

            return v826[v823] or nil
        end

        local v832 = nil

        do
            local function selectTerritory(a834)
                --[[
                  name: selectTerritory
                  line: 1989
                  upvalues:
                    timestamp (ref,  index: 1)
                    v813 (ref,  index: 2)
                    a26 (copy, index: 3)
                    v832 (ref,  index: 4)
                    v818 (ref,  index: 5)
                ]]
                if not (0.5 <= os.clock() - timestamp) then
                    return
                end

                if v813 ~= a834 then
                    a26.Sounds.Play("Click")
                end

                v813 = a834
                v832()
                v818(a834)
            end
        end

        v832 = function()
            --[[
              line: 2001
              upvalues:
                v811 (copy, index: 1)
                v814 (ref,  index: 2)
                clear (copy, index: 3)
                parent24 (copy, index: 4)
                parent25 (copy, index: 5)
                ui6 (copy, index: 6)
                v42 (ref,  index: 7)
                roleIn (copy, index: 8)
                tribes (copy, index: 9)
                TribeArt (copy, index: 10)
                parent26 (copy, index: 11)
                parent22 (copy, index: 12)
                ui (copy, index: 13)
                udim2FromOffset (copy, index: 14)
                regionAt (copy, index: 15)
                timestamp (ref,  index: 16)
                v813 (ref,  index: 17)
                a26 (copy, index: 18)
                v832 (ref,  index: 19)
                v818 (ref,  index: 20)
                child (copy, index: 21)
                TribeEmblem (copy, index: 22)
                colors (copy, index: 23)
                theme (copy, index: 24)
                label (copy, index: 25)
                fonts (copy, index: 26)
                textColor3 (copy, index: 27)
            ]]
            local v835
            v811.Visible = v814 == nil
            clear(parent24)
            clear(parent25)
            ui6.Parent = parent25

            if not v814 then
                return
            end

            local v836 = v42 and v42.tribe

            if type(v836) ~= "table" then
                v835 = tribes.Mine()
            else
                v835 = {id = v836.id, role = roleIn(v836)}
            end

            if type(v814.order) ~= "table" then
                v836 = {}
            else
                v836 = v814.order
            end

            local visible = TribeArt.Map.image ~= ""
            parent25.Visible = not visible
            parent24.Visible = visible
            parent26.Visible = visible

            if not visible then
                local _, _

                for layoutOrder, v841 in v836 do
                    local tribe
                    local v843
                    local formattedText
                    local map = v814.maps[v841]
                    local map2 = v814 and v814.maps and v814.maps[v841]

                    if not map2 or not map2.holder then
                        tribe = nil
                    else
                        tribe = v814.tribes and v814.tribes[tostring(map2.holder)]
                    end

                    local parent = ui.new("TextButton", {Name = v841, Text = "", AutoButtonColor = false, LayoutOrder = layoutOrder, BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.2, ClipsDescendants = true, (ui.Corner(12)), Parent = parent25})
                    local v848 = tribe and v835 and tribe.id == v835.id
                    local stroke = ui.Stroke

                    if v813 == v841 then
                        v843 = colors.Text
                    else
                        v843 = if v848 then colors.Accent else colors.Stroke
                    end

                    local v850 = v813 ~= v841 and not v848 and 1 or 2
                    local v851 = v813 ~= v841 and (v848 and 0 or 0.9) or 0.1
                    stroke(v843, v850, v851).Parent = parent
                    local newUi = ui.new
                    local v853 = {Name = "Thumb"}
                    local thumb = map and map.thumb or ""
                    v853.Image = tostring(thumb)
                    v853.Size = UDim2.new(1, 0, 0, 100)
                    v853.ScaleType = Enum.ScaleType.Crop
                    v853.BackgroundColor3 = colors.Raised
                    v853.Parent = parent
                    newUi("ImageLabel", v853)

                    if tribe then
                        ui.new("Frame", {Name = "Tint", BackgroundTransparency = 0.7, Size = UDim2.new(1, 0, 0, 100), BackgroundColor3 = child.Color(tribe.color1), Parent = parent})
                        local newTribeEmblem = TribeEmblem.new
                        local v856 = {Position = udim2FromOffset(8, 50), Parent = parent}
                        newTribeEmblem(44, v856):Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                    end

                    local v857 = {Name = "Name", TextSize = 16}
                    local v858 = map and map.name or v841
                    v857.Text = tostring(v858)
                    v857.FontFace = fonts.Heavy
                    v857.Position = udim2FromOffset(10, 104)
                    v857.Size = UDim2.new(1, -20, 0, 20)
                    v857.Parent = parent
                    label(v857)
                    local v859 = {Name = "By", TextSize = 14}

                    if tribe then
                        local v860
                        local tag = TribeEmblem.Tag

                        if type(tribe) == "table" then
                            v860 = tribe.tag
                        else
                            v860 = tribe
                        end

                        formattedText = `Held by {(tag(v860))}`
                    else
                        formattedText = "Unclaimed"
                    end

                    v859.Text = formattedText
                    v859.FontFace = fonts.SemiBold
                    v859.TextColor3 = if tribe then TribeEmblem.TagColor(tribe.color1) else textColor3
                    v859.Position = udim2FromOffset(10, 124)
                    v859.Size = UDim2.new(1, -20, 0, 18)
                    v859.Parent = parent
                    label(v859)

                    parent.Activated:Connect(
                        function()
                            --[[
                              line: 2103
                              upvalues:
                                timestamp (ref,  index: 1)
                                a26 (copy, index: 2)
                                v813 (ref,  index: 3)
                                v841 (copy, index: 4)
                                v832 (ref,  index: 5)
                                v818 (ref,  index: 6)
                            ]]
                            if 0.5 <= os.clock() - timestamp then
                                a26.Sounds.Play("Click")
                                v813 = v841
                                v832()
                                v818(v841)
                            end
                        end
                    )
                end

                return
            end

            local v862 = parent22.AbsoluteSize / math.max(ui.Scale, 0.01)
            local size = TribeArt.Map.size
            local v864 = math.min(v862.X / size.X, v862.Y / size.Y)
            local flooredValue = math.floor(size.X * v864)
            local flooredValue2 = math.floor(size.Y * v864)
            local flooredValue3 = math.floor((v862.X - flooredValue) / 2)
            local flooredValue4 = math.floor((v862.Y - flooredValue2) / 2)
            ui.new("ImageLabel", {Name = "Base", ZIndex = 1, Image = TribeArt.Map.image, Position = udim2FromOffset(flooredValue3, flooredValue4), Size = udim2FromOffset(flooredValue, flooredValue2), Parent = parent24})
            local ui2 = ui.new("TextButton", {Name = "Hit", Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 3, Position = udim2FromOffset(flooredValue3, flooredValue4), Size = udim2FromOffset(flooredValue, flooredValue2), Parent = parent24})

            ui2.Activated:Connect(
                function()
                    --[[
                      line: 2026
                      upvalues:
                        ui2 (copy, index: 1)
                        ui (copy, index: 2)
                        regionAt (copy, index: 3)
                        size (copy, index: 4)
                        v836 (copy, index: 5)
                        timestamp (ref,  index: 6)
                        v813 (ref,  index: 7)
                        a26 (copy, index: 8)
                        v832 (ref,  index: 9)
                        v818 (ref,  index: 10)
                    ]]
                    local absoluteSize = ui2.AbsoluteSize

                    if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
                        return
                    end

                    local v871 = (ui.PointerAbs() - ui2.AbsolutePosition) / absoluteSize
                    local target = regionAt(v871.X * size.X, v871.Y * size.Y)

                    if target and table.find(v836, target) then
                        if not (0.5 <= os.clock() - timestamp) then
                            return
                        end

                        if v813 ~= target then
                            a26.Sounds.Play("Click")
                        end

                        v813 = target
                        v832()
                        v818(target)
                    end
                end
            )

            local _

            for mapKey, region in TribeArt.Map.regions do
                local tribe
                local v877 = table.find(v836, mapKey) ~= nil

                if v877 then
                    local map = v814 and v814.maps and v814.maps[mapKey]

                    if not map or not map.holder then
                        tribe = nil
                    else
                        tribe = v814.tribes and v814.tribes[tostring(map.holder)]
                    end
                else
                    tribe = nil
                end

                local v879 = region.bbox[1]
                local v880 = region.bbox[2]
                local v881 = region.bbox[3]
                local v882 = region.bbox[4]

                if region.mask ~= "" then
                    local imageColor3
                    local imageTransparency
                    local v885 = v813 == mapKey
                    local newUi = ui.new
                    local v887 = {ZIndex = 2, Name = "Mask_" .. mapKey, Image = region.mask}

                    if tribe then
                        imageColor3 = child.Color(tribe.color1)
                    else
                        imageColor3 = if v877 then Color3.new(1, 1, 1) else Color3.fromRGB(58, 64, 78)
                    end

                    v887.ImageColor3 = imageColor3

                    if tribe then
                        imageTransparency = v885 and 0.3 or 0.42
                    else
                        imageTransparency = v877 and (v885 and 0.8 or 1) or 0.28
                    end

                    v887.ImageTransparency = imageTransparency
                    v887.Position = udim2FromOffset(flooredValue3 + math.floor(v879 * v864), flooredValue4 + math.floor(v880 * v864))
                    v887.Size = udim2FromOffset(math.ceil((v881 - v879) * v864), (math.ceil((v882 - v880) * v864)))
                    v887.Parent = parent24
                    newUi("ImageLabel", v887)
                end

                if v877 then
                    local v888 = flooredValue3 + region.anchor[1] * v864
                    local v889 = flooredValue4 + region.anchor[2] * v864
                    local parent = ui.new("TextButton", {Text = "", AutoButtonColor = false, ZIndex = 4, Name = "Pin_" .. mapKey, AnchorPoint = Vector2.new(0.5, 0.92), Position = udim2FromOffset(math.floor(v888), (math.floor(v889))), Size = udim2FromOffset(64, 70), Parent = parent24})

                    if tribe then
                        local newTribeEmblem = TribeEmblem.new
                        local v892 = ui.Compact and 58 or 54
                        local v893 = {ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent}
                        newTribeEmblem(v892, v893):Set(tribe.icon, tribe.color1, tribe.color2, tribe.tag)
                    else
                        ui.new("Frame", {Name = "Dot", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.62), Size = udim2FromOffset(14, 14), BackgroundColor3 = colors.Text, ZIndex = 4, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.3)), Parent = parent})
                    end

                    if tribe and v835 and tribe.id == v835.id then
                        local newUi = ui.new
                        local v895 = {Name = "Mine", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
                        local v896 = ui.Compact and 70 or 66
                        local v897 = ui.Compact and 76 or 72
                        v895.Size = udim2FromOffset(v896, v897)
                        v895.ZIndex = 3
                        v895[1], v895[2] = ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Accent, 3, 0))
                        v895.Parent = parent
                        newUi("Frame", v895)
                    end

                    if v813 == mapKey then
                        local v898 = ui.Pill(tribes.MapName(mapKey), colors.Void, {Height = 24, TextSize = 13, Transparency = 0.15, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, -2), Parent = parent})
                        ui.Pop(v898, 0.85)
                    end

                    parent.Activated:Connect(
                        function()
                            --[[
                              line: 2082
                              upvalues:
                                mapKey (copy, index: 1)
                                timestamp (ref,  index: 2)
                                v813 (ref,  index: 3)
                                a26 (copy, index: 4)
                                v832 (ref,  index: 5)
                                v818 (ref,  index: 6)
                            ]]
                            local mapKey2 = mapKey

                            if not (0.5 <= os.clock() - timestamp) then
                                return
                            end

                            if v813 ~= mapKey2 then
                                a26.Sounds.Play("Click")
                            end

                            v813 = mapKey2
                            v832()
                            v818(mapKey2)
                        end
                    )
                end
            end
        end

        v818 = function(mapKey)
            --[[
              line: 2115
              upvalues:
                clear (copy, index: 1)
                parent23 (copy, index: 2)
                v814 (ref,  index: 3)
                v42 (ref,  index: 4)
                roleIn (copy, index: 5)
                tribes (copy, index: 6)
                ui (copy, index: 7)
                colors (copy, index: 8)
                label (copy, index: 9)
                fonts (copy, index: 10)
                timestamp (ref,  index: 11)
                a26 (copy, index: 12)
                v45 (ref,  index: 13)
                TribeEmblem (copy, index: 14)
                udim2FromOffset (copy, index: 15)
                caps (copy, index: 16)
                backgroundColor3 (copy, index: 17)
                theme (copy, index: 18)
                child (copy, index: 19)
                textColor32 (copy, index: 20)
                untilText (copy, index: 21)
                section (copy, index: 22)
                openable (copy, index: 23)
                textColor3 (copy, index: 24)
            ]]
            local v901
            local v902
            clear(parent23)

            if not v814 then
                return
            end

            local tribe = v42 and v42.tribe

            if type(tribe) ~= "table" then
                v901 = tribes.Mine()
            else
                v901 = {id = tribe.id, role = roleIn(tribe)}
            end

            if mapKey and v814.maps and v814.maps[mapKey] then
                local tribe3
                local v905
                local map = v814.maps[mapKey]
                local map2 = v814 and v814.maps and v814.maps[mapKey]

                if not map2 or not map2.holder then
                    tribe3 = nil
                else
                    tribe3 = v814.tribes and v814.tribes[tostring(map2.holder)]
                end

                local parent = ui.Panel({Name = "Selected", BackgroundTransparency = 0.06, LayoutOrder = 1, Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Radius = UDim.new(0, 14), Parent = parent23})
                ui.Padding(10, 10, 10, 10).Parent = parent
                ui.List(Enum.FillDirection.Vertical, 8).Parent = parent
                local parent2 = ui.new("ImageLabel", {Name = "Thumb", Image = tostring((map.thumb or "")), Size = UDim2.new(1, 0, 0, 150), ScaleType = Enum.ScaleType.Crop, BackgroundColor3 = colors.Raised, ClipsDescendants = true, LayoutOrder = 1, (ui.Corner(10)), Parent = parent})
                ui.new("Frame", {Name = "Shade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ui.Gradient(Color3.new(0, 0, 0), Color3.new(0, 0, 0), 90, NumberSequence.new(1, 0.1)), (ui.Corner(10)), Parent = parent2})
                label({Name = "Name", TextSize = 22, Text = string.upper((tostring(map.name or mapKey))), FontFace = fonts.Display, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -8), Size = UDim2.new(1, -24, 0, 26), Parent = parent2})
                local parent3 = ui.new("TextButton", {Name = "Holder", Text = "", AutoButtonColor = false, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 54), Parent = parent})

                if tribe3 then
                    parent3.Activated:Connect(
                        function()
                            --[[
                              line: 2132
                              upvalues:
                                timestamp (ref,  index: 1)
                                a26 (copy, index: 2)
                                v45 (ref,  index: 3)
                                tribe3 (copy, index: 4)
                            ]]
                            if 0.5 <= os.clock() - timestamp then
                                a26.Sounds.Play("Click")
                                v45(tribe3.id, tribe3)
                            end
                        end
                    )

                    TribeEmblem.new(48, {Position = udim2FromOffset(2, 1), Parent = parent3}):Set(tribe3.icon, tribe3.color1, tribe3.color2, tribe3.tag)
                    local text = v901 and tribe3.id == v901.id and "HELD BY YOUR TRIBE" or "HELD BY"
                    local v912
                    local options = {Position = udim2FromOffset(60, 8), Size = UDim2.new(1, -60, 0, 14), TextColor3 = if v901
                        and tribe3.id == v901.id then colors.Accent else colors.TextMuted}
                    options.Parent = parent3
                    caps(text, options)
                    local v914 = {Name = "By", RichText = true, TextSize = 16}
                    local stringFormat = string.format
                    local v916 = TribeEmblem.TagColor(tribe3.color1):ToHex()
                    local tag = TribeEmblem.Tag

                    if type(tribe3) ~= "table" then
                        v912 = tribe3
                    else
                        v912 = tribe3.tag
                    end

                    local v918 = tag(v912)
                    local name = tribe3.name or ""
                    v914.Text = stringFormat("<font color=\"#%s\">%s</font>  %s", v916, v918, (tostring(name)))
                    v914.FontFace = fonts.Heavy
                    v914.Position = udim2FromOffset(60, 24)
                    v914.Size = UDim2.new(1, -60, 0, 20)
                    v914.Parent = parent3
                    label(v914)
                else
                    ui.Glyph("flag", 26, colors.TextMuted, {Position = udim2FromOffset(8, 8), Parent = parent3})
                    caps("UNCLAIMED", {Position = udim2FromOffset(50, 3), Size = UDim2.new(1, -50, 0, 14), Parent = parent3})
                    label({Name = "By", Text = "Win a match here to claim it", TextSize = 15, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Position = udim2FromOffset(50, 19), Size = UDim2.new(1, -50, 0, 20), Parent = parent3})
                end

                if type(map.top) ~= "table" then
                    v905 = {}
                else
                    v905 = map.top
                end

                if 0 < #v905 then
                    caps("THIS WEEK", {LayoutOrder = 3, Parent = parent})
                end

                local v920 = not v905[1] and 1 or tonumber(v905[1].points) or 1
                local tribe2

                for v922, v923 in v905 do
                    tribe2 = v923.tribe

                    if type(tribe2) == "table" then
                        local v924
                        local parent4 = ui.new("Frame", {Name = "Top" .. v922, Size = UDim2.new(1, 0, 0, 38), LayoutOrder = 3 + v922, Parent = parent})
                        caps(tostring(v922), {Position = udim2FromOffset(0, 12), Size = udim2FromOffset(12, 14), TextXAlignment = Enum.TextXAlignment.Center, Parent = parent4})
                        local newTribeEmblem = TribeEmblem.new
                        local v927 = {Position = udim2FromOffset(16, 1), Parent = parent4}
                        newTribeEmblem(32, v927):Set(tribe2.icon, tribe2.color1, tribe2.color2, tribe2.tag)
                        local v928 = {Name = "Tag", TextSize = 14}
                        local tag = TribeEmblem.Tag

                        if type(tribe2) == "table" then
                            v924 = tribe2.tag
                        else
                            v924 = tribe2
                        end

                        v928.Text = tag(v924)
                        v928.FontFace = fonts.Heavy
                        v928.TextColor3 = TribeEmblem.TagColor(tribe2.color1)
                        v928.Position = udim2FromOffset(56, 3)
                        v928.Size = udim2FromOffset(80, 16)
                        v928.Parent = parent4
                        label(v928)
                        local parent5 = ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(56, 23), Size = UDim2.new(1, -112, 0, 6), BackgroundColor3 = backgroundColor3, (ui.Corner(theme.Radius.Pill)), Parent = parent4})
                        local ui2 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = child.Color(tribe2.color1), (ui.Corner(theme.Radius.Pill)), Parent = parent5})
                        ui.Tween(ui2, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, v922 * 0.05), {Size = UDim2.fromScale(math.clamp((tonumber(v923.points)
                            or 0) / v920, 0.04, 1), 1)})
                        label({Name = "Pts", TextSize = 16, Text = tostring(v923.points), FontFace = fonts.Display, TextColor3 = textColor32, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 9), Size = udim2FromOffset(50, 20), Parent = parent4})
                    end
                end

                if v901 and 0 < #v905 and (not tribe3 or tribe3.id ~= v901.id) then
                    local v932
                    local v933 = 0
                    v932 = v933

                    for _, v935 in v905 do
                        if type(v935.tribe) == "table" then
                            if v935.tribe.id ~= v901.id then
                                continue
                            end

                            v932 = tonumber(v935.points) or 0
                        end
                    end

                    local v936 = not v905[1] and 0 or tonumber(v905[1].points) or 0
                    label({Name = "Mine", TextSize = 14, TextWrapped = true, LayoutOrder = 9, Text = `Your tribe needs {(v936 - v932) + 1} more Glory here to take it`, FontFace = fonts.Bold, TextColor3 = colors.Accent, TextTruncate = Enum.TextTruncate.None, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), Parent = parent})
                elseif v901 and tribe3 and tribe3.id == v901.id then
                    label({Name = "Mine", Text = "Keep playing here to defend it", TextSize = 14, LayoutOrder = 9, FontFace = fonts.Bold, TextColor3 = colors.Accent, Size = UDim2.new(1, 0, 0, 18), Parent = parent})
                end
            end

            caps(`TERRITORIES RESET IN {(string.upper((untilText(v814.weekEndsAt))))}`, {LayoutOrder = 2, Parent = parent23})
            local v937 = {}

            if type(v814.order) ~= "table" then
                v902 = {}
            else
                v902 = v814.order
            end

            for _, mapKey2 in v902 do
                local map = v814.maps[mapKey2]

                if map and map.holder then
                    v937[tostring(map.holder)] = (v937[tostring(map.holder)] or 0) + 1
                end
            end

            local v941 = {}
            local _

            for tribeKey, n in v937 do
                if const c = v814.tribes and v814.tribes[tribeKey] then
                    table.insert(v941, {c = c, n = n})
                end
            end

            table.sort(
                v941,
                function(left, right)
                    --[[
                      line: 2195
                    ]]
                    local n = left.n
                    return right.n < n
                end
            )

            section("WHO HOLDS WHAT", nil, nil, 3, parent23)
            local c

            for v950, v951 in v941 do
                local v952
                local parent = ui.new("TextButton", {Name = "H" .. v950, Text = "", AutoButtonColor = false, Size = UDim2.new(1, -6, 0, 50), LayoutOrder = 3 + v950, BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.5, (ui.Corner(10)), Parent = parent23})
                local v954 = ui.Stroke(colors.Stroke, 1, 0.92)
                v954.Parent = parent
                openable(parent, v954, v951.c)
                local newTribeEmblem = TribeEmblem.new
                local v956 = {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Parent = parent}
                newTribeEmblem(38, v956):Set(v951.c.icon, v951.c.color1, v951.c.color2, v951.c.tag)
                local v957 = {Name = "Name", RichText = true, TextSize = 14}
                c = v951.c
                local stringFormat = string.format
                local v959 = TribeEmblem.TagColor(c.color1):ToHex()
                local tag = TribeEmblem.Tag

                if type(c) == "table" then
                    v952 = c.tag
                else
                    v952 = c
                end

                local v961 = tag(v952)
                v957.Text = stringFormat("<font color=\"#%s\">%s</font>  %s", v959, v961, (tostring(c.name or "")))
                v957.FontFace = fonts.Heavy
                v957.Position = udim2FromOffset(54, 0)
                v957.Size = UDim2.new(1, -106, 1, 0)
                v957.Parent = parent
                label(v957)
                label({Name = "N", TextSize = 19, Text = tostring(v951.n), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 0), Size = udim2FromOffset(40, 50), Parent = parent})
            end

            if #v941 == 0 then
                label({Name = "NoneHeld", Text = "Every territory is open this week.", TextSize = 14, LayoutOrder = 4, FontFace = fonts.SemiBold, TextColor3 = textColor3, Size = UDim2.new(1, 0, 0, 24), Parent = parent23})
            end
        end

        v141.Territories = function()
            --[[
              line: 2214
              upvalues:
                v814 (ref,  index: 1)
                tribes (copy, index: 2)
                v811 (copy, index: 3)
                child (copy, index: 4)
                v42 (ref,  index: 5)
                roleIn (copy, index: 6)
                a26 (copy, index: 7)
                v813 (ref,  index: 8)
                v832 (ref,  index: 9)
                v818 (ref,  index: 10)
            ]]
            local text
            local v963
            v814 = tribes.Territories(false)

            if v814 then
                text = "Loading the map..."
            else
                text = child.Message("unavailable")
            end

            v811.Text = text
            local tribe = v42 and v42.tribe

            if type(tribe) ~= "table" then
                v963 = tribes.Mine()
            else
                v963 = {id = tribe.id, role = roleIn(tribe)}
            end

            if a26.TribeMapSelect then
                v813 = a26.TribeMapSelect
                a26.TribeMapSelect = nil
            end

            if not v813 and v814 and type(v814.order) == "table" then
                for _, mapKey in v814.order do
                    local tribe2
                    local map = v814 and v814.maps and v814.maps[mapKey]

                    if not map or not map.holder then
                        tribe2 = nil
                    else
                        tribe2 = v814.tribes and v814.tribes[tostring(map.holder)]
                    end

                    if tribe2 and v963 and tribe2.id == v963.id then
                        v813 = mapKey
                        break
                    end
                end

                v813 = v813 or v814.order[1]
            end

            task.defer(
                function()
                    --[[
                      line: 2232
                      upvalues:
                        v832 (ref, index: 1)
                        v818 (ref, index: 2)
                        v813 (ref, index: 3)
                    ]]
                    v832()
                    v818(v813)
                end
            )
        end
    end

    local parent27 = column("Left", tab7.page, 12)
    local parent28 = column("Right", tab7.page, 12)
    local v971 = "Find"
    local count6 = 0
    local v973 = nil

    do
        local function viewMemberRow(value, layoutOrder)
            --[[
              name: viewMemberRow
              line: 2249
              upvalues:
                v27 (ref,  index: 1)
                ui (copy, index: 2)
                colors (copy, index: 3)
                parent28 (copy, index: 4)
                udim2FromOffset (copy, index: 5)
                theme (copy, index: 6)
                label (copy, index: 7)
                fonts (copy, index: 8)
                v16 (copy, index: 9)
                textColor3 (copy, index: 10)
                rowStat (copy, index: 11)
                textColor32 (copy, index: 12)
            ]]
            local backgroundTransparency
            local v978
            local v979 = v27.row - 6
            local newUi = ui.new
            local v981 = {Name = "M" .. tostring(value.userId), Size = UDim2.new(1, -4, 0, v979), LayoutOrder = layoutOrder, BackgroundColor3 = colors.PanelHi}

            if layoutOrder % 2 ~= 0 then
                backgroundTransparency = 0.35
            else
                backgroundTransparency = 0.55
            end

            v981.BackgroundTransparency = backgroundTransparency
            v981[1] = (ui.Corner(12))
            v981.Parent = parent28
            local parent = newUi("Frame", v981)
            local v983 = v979 - 16
            local parent2 = ui.new("ImageLabel", {Name = "Head", Image = `rbxthumb://type=AvatarHeadShot&id={value.userId}&w=150&h=150`, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = udim2FromOffset(v983, v983), BackgroundColor3 = colors.Raised, (ui.Corner(theme.Radius.Pill)), Parent = parent})
            local v985 = value.where ~= false and value.where ~= nil

            if v985 then
                ui.new("Frame", {Name = "Dot", AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1.02, 1.02), Size = udim2FromOffset(12, 12), BackgroundColor3 = colors.Success, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Panel, 2, 0)), Parent = parent2})
            else
                parent2.ImageTransparency = 0.35
            end

            local v986 = v983 + 22
            local v987 = ui.Compact and 92 or 200
            local parent3 = ui.new("Frame", {Name = "NameRow", Position = udim2FromOffset(v986, (math.floor(v979 / 2) - v27.text) - 1), Size = UDim2.new(1, -(v986 + v987), 0, v27.text + 4), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
            local v989 = {Name = "Name", LayoutOrder = 1, Text = tostring((value.display or value.name)), FontFace = fonts.Heavy, TextSize = v27.text, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, v27.text + 4), Parent = parent3}
            label(v989)

            if const v990 = v16[value.role] then
                ui.Pill(v990.text, v990.color, {LayoutOrder = 2, Height = 20, TextSize = 11, Parent = parent3})
            end

            label({Name = "Sub", Text = `@{value.name}  ·  Lv {value.level}`, FontFace = fonts.SemiBold, TextSize = v27.sub, TextColor3 = textColor3, Position = udim2FromOffset(v986, math.floor(v979 / 2) + 3), Size = UDim2.new(1, -(v986 + v987), 0, v27.sub + 2), Parent = parent})
            local parent4 = ui.new("Frame", {Name = "Stats", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = udim2FromOffset(v987 - 10, 40), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent})
            local number = tonumber(value.weekRenown) or 0
            local text = tostring(number)

            if not (0 < number) then
                v978 = colors.TextDim
            else
                v978 = textColor32
            end

            rowStat(parent4, text, "GLORY", 1, v978)

            if not ui.Compact then
                local transparency
                local pill = ui.Pill
                local v996 = v985 and "ONLINE" or "OFFLINE"
                local v997 = if v985 then colors.Success else colors.TextMuted
                local v998 = {LayoutOrder = 2, Height = 22, TextSize = 11}

                if v985 then
                    transparency = 0.15
                else
                    transparency = 0.75
                end

                v998.Transparency = transparency
                v998.TextColor = if v985 then colors.TextDark else colors.TextDim
                v998.Parent = parent4
                pill(v996, v997, v998)
            end

            return parent
        end

        local function renderView(a1000, a1001: boolean)
            --[[
              name: renderView
              line: 2309
              upvalues:
                clear (copy, index: 1)
                parent27 (copy, index: 2)
                parent28 (copy, index: 3)
                child (copy, index: 4)
                ui (copy, index: 5)
                smallButton (copy, index: 6)
                showTab (copy, index: 7)
                v971 (ref,  index: 8)
                heroTile (copy, index: 9)
                v27 (ref,  index: 10)
                TribeEmblem (copy, index: 11)
                colors (copy, index: 12)
                label (copy, index: 13)
                fonts (copy, index: 14)
                caps (copy, index: 15)
                v17 (copy, index: 16)
                statTile (copy, index: 17)
                textColor32 (copy, index: 18)
                v42 (ref,  index: 19)
                roleIn (copy, index: 20)
                tribes (copy, index: 21)
                joinButton (copy, index: 22)
                section (copy, index: 23)
                count6 (ref,  index: 24)
                heldChips (copy, index: 25)
                target (ref,  index: 26)
                viewMemberRow (copy, index: 27)
            ]]
            local v1002
            local v1003
            local v1004
            local v1005
            local membersList
            clear(parent27)
            clear(parent28)
            local backgroundColor3 = child.Color(a1000.color1)
            smallButton(
                "‹  BACK",
                "Dark",
                ui.new("Frame", {Name = "BackRow", LayoutOrder = 0, Size = UDim2.new(1, -6, 0, 40), Parent = parent27}),
                function()
                    --[[
                      line: 2314
                      upvalues:
                        showTab (copy, index: 1)
                        v971 (ref,  index: 2)
                    ]]
                    showTab(v971)
                end,
                {Width = 110, TextSize = 15}
            )
            local parent = ui.Panel({Name = "Hero", BackgroundTransparency = 0.06, LayoutOrder = 1, Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Radius = UDim.new(0, 14), Parent = parent27})
            ui.Padding(12, 12, 12, 12).Parent = parent
            ui.List(Enum.FillDirection.Vertical, 10).Parent = parent
            local parent2, v1010 = heroTile(parent, v27.hero, 1)
            v1010(backgroundColor3)
            local newTribeEmblem = TribeEmblem.new
            local v1012 = ui.Compact and 78 or 124
            local v1013 = {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.44), Parent = parent2}
            newTribeEmblem(v1012, v1013):Set(a1000.icon, a1000.color1, a1000.color2, a1000.tag)
            local pill = ui.Pill
            local tag = TribeEmblem.Tag

            if type(a1000) ~= "table" then
                v1002 = a1000
            else
                v1002 = a1000.tag
            end

            pill(tag(v1002), colors.Void, {Height = 26, TextSize = 15, Transparency = 0.3, ZIndex = 3, AutoLocalize = false, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -10), TextColor = TribeEmblem.TagColor(a1000.color1), Parent = parent2})
            local parent3 = label({Name = "Name", TextScaled = true, LayoutOrder = 2, Text = string.upper((tostring(a1000.name
                or ""))), FontFace = fonts.Display, Size = UDim2.new(1, 0, 0, 32), Parent = parent})
            ui.new("UITextSizeConstraint", {MaxTextSize = 28, MinTextSize = 16, Parent = parent3})
            local number = tonumber(a1000.members) or 0
            local v1018 = tonumber(a1000.online) or 0

            if type(a1000.membersList) == "table" then
                v1018 = 0

                for _, v1020 in a1000.membersList do
                    if v1020.where then
                        v1018 += 1
                    end
                end
            end

            local options = {LayoutOrder = 3, Parent = parent}
            caps(`{number}/{child.MAX_MEMBERS} MEMBERS  ·  {v1018} ONLINE  ·  {(string.upper((v17[a1000.joinMode]
                or "")))}`, options)
            local newUi = ui.new
            local v1023 = {Name = "Stats"}
            local newUDim2 = UDim2.new
            local v1025 = ui.Compact and 52 or 62
            v1023.Size = newUDim2(1, 0, 0, v1025)
            v1023.LayoutOrder = 4
            v1023[1] = (ui.List(Enum.FillDirection.Horizontal, 8))
            v1023.Parent = parent
            local ui2 = newUi("Frame", v1023)
            local v1027 = statTile(ui2, "WEEK RANK", 1)
            local v1028 = statTile(ui2, "GLORY", 2)
            local v1029 = statTile(ui2, "TERRITORIES", 3)
            v1027.Text = if a1000.rank then "#" .. tostring(a1000.rank) else "-"
            v1028.Text = ui.FormatCompact((tonumber(a1000.weekRenown) or 0))
            v1028.TextColor3 = textColor32

            if type(a1000.territories) ~= "table" then
                v1003 = {}
            else
                v1003 = a1000.territories
            end

            v1029.Text = if a1001 then tostring(#v1003) else tostring((tonumber(a1000.held) or 0))
            local number2 = tonumber((a1000.renownTotal or a1000.renown)) or 0
            caps(`{(ui.FormatNumber(number2))} GLORY ALL TIME`, {LayoutOrder = 5, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent})
            local tribe = v42 and v42.tribe

            if type(tribe) ~= "table" then
                v1004 = tribes.Mine()
            else
                v1004 = {id = tribe.id, role = roleIn(tribe)}
            end

            if not v1004 then
                joinButton(a1000, ui.new("Frame", {Name = "Join", Size = UDim2.new(1, 0, 0, 46), LayoutOrder = 6, (ui.List(Enum.FillDirection.Horizontal, 0, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent}), UDim2.new(1, 0, 0, 46))
            end

            local v1032 = if a1001 then #v1003 else nil

            if a1001 and #v1003 == 0 then
                v1005 = nil
            else
                v1005 = a1001 and "held this week" or nil
            end

            section("TERRITORIES", v1032, v1005, 1, parent28)

            if a1001 then
                local v1033 = count6
                heldChips(
                    v1003,
                    parent28,
                    2,
                    backgroundColor3,
                    function()
                        --[[
                          line: 2360
                          upvalues:
                            v1033 (copy, index: 1)
                            count6 (ref,  index: 2)
                            target (ref,  index: 3)
                        ]]
                        return v1033 == count6 and target == "View"
                    end,
                    "No territories this week."
                )
            end

            if type(a1000.membersList) ~= "table" then
                membersList = nil
            else
                membersList = a1000.membersList
            end

            section("MEMBERS", number, nil, 3, parent28)

            if not membersList then
                for index = 1, math.min(math.max(number, 1), 4) do
                    local ui3 = ui.new("Frame", {Name = "Skeleton", Size = UDim2.new(1, -4, 0, v27.row - 6), LayoutOrder = index + 3, BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.5, (ui.Corner(12)), Parent = parent28})
                    local v1036 = {BackgroundTransparency = 0.78}
                    ui.Tween(ui3, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, index * 0.12), v1036)
                end

                return
            end

            local values = table.clone(membersList)
            local v1038 = {chief = 0, elder = 1}

            table.sort(
                values,
                function(left, right)
                    --[[
                      line: 2376
                      upvalues:
                        v1038 (copy, index: 1)
                    ]]
                    local v1041 = v1038[left.role] or 2
                    local v1042 = v1038[right.role] or 2

                    if v1041 ~= v1042 then
                        return v1041 < v1042
                    end

                    local v1043 = left.where and 1 or 0
                    local v1044 = right.where and 1 or 0

                    if v1043 ~= v1044 then
                        return v1044 < v1043
                    end

                    local number = tonumber(left.weekRenown) or 0

                    return (tonumber(right.weekRenown) or 0) < number
                end
            )

            for v1046, value in values do
                local v1048 = viewMemberRow(value, 3 + v1046)
                ui.Enter(v1048, Vector2.new(0, 8), math.min(v1046 * 0.025, 0.25), UDim2.new())
            end
        end

        v45 = function(a1049, a1050)
            --[[
              line: 2393
              upvalues:
                v42 (ref,  index: 1)
                roleIn (copy, index: 2)
                tribes (copy, index: 3)
                showTab (copy, index: 4)
                target (ref,  index: 5)
                v971 (ref,  index: 6)
                v973 (ref,  index: 7)
                count6 (ref,  index: 8)
                parent27 (copy, index: 9)
                parent28 (copy, index: 10)
                renderView (copy, index: 11)
                clear (copy, index: 12)
                ui (copy, index: 13)
                smallButton (copy, index: 14)
                label (copy, index: 15)
                child (copy, index: 16)
                fonts (copy, index: 17)
                textColor3 (copy, index: 18)
            ]]
            if type(a1049) ~= "number" then
                return
            end

            local v1051
            local tribe = v42 and v42.tribe

            if type(tribe) ~= "table" then
                v1051 = tribes.Mine()
            else
                v1051 = {id = tribe.id, role = roleIn(tribe)}
            end

            if v1051 and v1051.id == a1049 then
                showTab("Overview")
                return
            end

            if target ~= "View" then
                v971 = target or "Find"
            end

            v973 = a1049
            count6 += 1
            local v1053 = count6
            parent27.CanvasPosition = Vector2.zero
            parent28.CanvasPosition = Vector2.zero

            if type(a1050) ~= "table" or not a1050.tag then
                clear(parent27)
                clear(parent28)
            else
                renderView(a1050, false)
            end

            showTab("View")

            task.spawn(
                function()
                    --[[
                      line: 2417
                      upvalues:
                        tribes (copy, index: 1)
                        a1049 (copy, index: 2)
                        v1053 (copy, index: 3)
                        count6 (ref,  index: 4)
                        clear (copy, index: 5)
                        parent27 (copy, index: 6)
                        parent28 (copy, index: 7)
                        ui (copy, index: 8)
                        smallButton (copy, index: 9)
                        showTab (copy, index: 10)
                        v971 (ref,  index: 11)
                        label (copy, index: 12)
                        child (copy, index: 13)
                        fonts (copy, index: 14)
                        textColor3 (copy, index: 15)
                        renderView (copy, index: 16)
                    ]]
                    local v1054, v1055 = tribes.Action("Get", a1049)

                    if v1053 ~= count6 then
                        return
                    end

                    if v1054 and type(v1055) == "table" then
                        renderView(v1055, true)
                        return
                    end

                    clear(parent27)
                    clear(parent28)
                    local ui2 = ui.new("Frame", {Name = "BackRow", LayoutOrder = 0, Size = UDim2.new(1, -6, 0, 40), Parent = parent27})
                    smallButton(
                        "‹  BACK",
                        "Dark",
                        ui2,
                        function()
                            --[[
                              line: 2427
                              upvalues:
                                showTab (copy, index: 1)
                                v971 (ref,  index: 2)
                            ]]
                            showTab(v971)
                        end,
                        {Width = 110, TextSize = 15}
                    )
                    local v1057 = {Name = "Gone", TextSize = 16, TextWrapped = true, LayoutOrder = 1, Text = tostring((v1055
                        or child.Message("unavailable"))), FontFace = fonts.SemiBold, TextColor3 = textColor3, TextTruncate = Enum.TextTruncate.None, Size = UDim2.new(1, 0, 0, 60), Parent = parent28}
                    label(v1057)
                end
            )
        end
    end

    local v1058 = "create"
    local v1059 = {tag = "", name = "", icon = 1, color1 = 1, color2 = nil, joinMode = "open", minLevel = 0}

    do
        local white = child.WHITE
        v1059.color2 = white
    end

    local parent29 = column("Left", tab6.page, 10)
    local parent30 = column("Right", tab6.page, 10)
    local parent31 = ui.Panel({Name = "PreviewPanel", BackgroundTransparency = 0.06, LayoutOrder = 1, Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Radius = UDim.new(0, 14), Parent = parent29})
    ;(function(parent, a1065: number)
        --[[
          name: pad
          line: 212
          upvalues:
            ui (copy, index: 1)
        ]]
        ui.Padding(a1065, a1065, a1065, a1065).Parent = parent
    end)(parent31, 12)
    ui.List(Enum.FillDirection.Vertical, 10).Parent = parent31
    local parent32, v1067 = heroTile(parent31, v27.hero - 40, 1)
    local newTribeEmblem = TribeEmblem.new
    local v1069 = ui.Compact and 96 or 112
    local tribeEmblem = newTribeEmblem(v1069, {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent32})
    local parent33 = ui.new("Frame", {Name = "Plate", Size = UDim2.new(1, 0, 0, 36), LayoutOrder = 2, BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.3, (ui.Corner(10)), Parent = parent31})
    local v1072 = label({Name = "Text", Text = "", RichText = true, TextSize = 16, FontFace = fonts.Heavy, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = parent33})

    local function field(name: string, text: string, placeholderText: string, a1077, layoutOrder: number, parent)
        --[[
          name: field
          line: 2451
          upvalues:
            ui (copy, index: 1)
            caps (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            backgroundColor3 (copy, index: 4)
            colors (copy, index: 5)
            fonts (copy, index: 6)
            theme (copy, index: 7)
        ]]
        local parent2 = ui.new("Frame", {Name = name .. "Wrap", Size = UDim2.new(1, -6, 0, 68), LayoutOrder = layoutOrder, Parent = parent})
        caps(text, {Parent = parent2})
        local v1081 = caps(`0/{a1077}`, {TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = udim2FromOffset(60, 14), Parent = parent2})
        local parent3 = ui.new("Frame", {Name = name .. "Field", Position = udim2FromOffset(0, 20), Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = backgroundColor3, BackgroundTransparency = 0.25, (ui.Corner(10)), Parent = parent2})
        local v1083 = ui.Stroke(colors.Stroke, 1, 0.88)
        v1083.Parent = parent3
        local ui2 = ui.new("TextBox", {Text = "", ClearTextOnFocus = false, TextSize = 18, BackgroundTransparency = 1, Name = name, PlaceholderText = placeholderText, PlaceholderColor3 = colors.TextMuted, FontFace = fonts.Bold, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Position = udim2FromOffset(14, 0), Size = UDim2.new(1, -28, 1, 0), Parent = parent3})

        ui2:GetPropertyChangedSignal("Text"):Connect(
            function()
                --[[
                  line: 2473
                  upvalues:
                    ui2 (copy, index: 1)
                    a1077 (copy, index: 2)
                    v1081 (copy, index: 3)
                ]]
                if a1077 < #ui2.Text then
                    ui2.Text = string.sub(ui2.Text, 1, a1077)
                    return
                end

                v1081.Text = `{#ui2.Text}/{a1077}`
            end
        )

        ui2.Focused:Connect(
            function()
                --[[
                  line: 2480
                  upvalues:
                    ui (copy, index: 1)
                    v1083 (copy, index: 2)
                    theme (copy, index: 3)
                    colors (copy, index: 4)
                ]]
                ui.Tween(v1083, theme.Tween.Fast, {Transparency = 0.2, Color = colors.Accent})
            end
        )
        ui2.FocusLost:Connect(
            function()
                --[[
                  line: 2483
                  upvalues:
                    ui (copy, index: 1)
                    v1083 (copy, index: 2)
                    theme (copy, index: 3)
                    colors (copy, index: 4)
                ]]
                ui.Tween(v1083, theme.Tween.Fast, {Transparency = 0.88, Color = colors.Stroke})
            end
        )

        return ui2, v1081
    end

    local v1085 = field("Tag", "TAG  ·  2 TO 4 LETTERS OR NUMBERS", "NITE", child.TAG_MAX, 3, parent29)
    local v1086 = field("TribeName", "NAME", "Night Owls", child.NAME_MAX, 4, parent29)
    local parent34 = ui.new("Frame", {Name = "RenameWrap", LayoutOrder = 5, Visible = false, Size = UDim2.new(1, -6, 0, 46), Parent = parent29})
    local v1088 = ui.Button({Name = "Rename", Text = "", Style = "Dark", TextSize = 16, Radius = 10, Size = UDim2.fromScale(1, 1), Parent = parent34})
    v1088.Label.RichText = true
    local v1089 = label({Name = "Ready", Text = "Rename unlocked: type a new tag or name, then save", TextSize = 14, TextWrapped = true, Visible = false, FontFace = fonts.SemiBold, TextColor3 = colors.Accent, TextTruncate = Enum.TextTruncate.None, Size = UDim2.fromScale(1, 1), Parent = parent34})
    local parent35 = ui.new("Frame", {Name = "JoinWrap", LayoutOrder = 6, Size = UDim2.new(1, -6, 0, 86), Parent = parent29})
    caps("WHO CAN JOIN", {Parent = parent35})
    local parent36 = ui.new("Frame", {Name = "JoinMode", Position = udim2FromOffset(0, 20), Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = backgroundColor3, BackgroundTransparency = 0.25, ui.Corner(theme.Radius.Pill), ui.Padding(4, 4, 4, 4), (ui.List(Enum.FillDirection.Horizontal, 4)), Parent = parent35})
    local v1092 = label({Name = "JoinDesc", Text = "", TextSize = 13, FontFace = fonts.SemiBold, TextColor3 = textColor3, Position = udim2FromOffset(4, 66), Size = UDim2.new(1, -8, 0, 16), Parent = parent35})
    local v1093 = {}

    for layoutOrder, name in child.JOIN_MODES do
        v1093[name] = ui.new("TextButton", {Name = name, Text = v17[name], AutoButtonColor = false, FontFace = fonts.Heavy, TextSize = 13, TextColor3 = colors.TextDim, Size = UDim2.new(0.3333333333333333, -3, 1, 0), LayoutOrder = layoutOrder, BackgroundColor3 = colors.Accent, BackgroundTransparency = 1, (ui.Corner(theme.Radius.Pill)), Parent = parent36})
    end

    local parent37 = ui.new("Frame", {Name = "LevelWrap", LayoutOrder = 7, Size = UDim2.new(1, -6, 0, 66), Parent = parent29})
    caps("MINIMUM LEVEL TO JOIN", {Parent = parent37})
    local parent38 = ui.new("Frame", {Name = "Stepper", Position = udim2FromOffset(0, 20), Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = backgroundColor3, BackgroundTransparency = 0.25, (ui.Corner(theme.Radius.Pill)), Parent = parent37})
    local v1098 = label({Name = "Value", Text = "", TextSize = 18, FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = parent38})
    local v1099 = ui.IconButton({Name = "Minus", Text = "-", TextSize = 24, Radius = 17, Size = udim2FromOffset(34, 34), Position = udim2FromOffset(4, 4), Color = colors.Raised, Parent = parent38})
    local v1100 = ui.IconButton({Name = "Plus", Text = "+", TextSize = 22, Radius = 17, Size = udim2FromOffset(34, 34), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 4), Color = colors.Raised, Parent = parent38})
    section("EMBLEM", #child.ICONS, "pick one", 1, parent30)
    local parent39 = ui.new("Frame", {Name = "Icons", LayoutOrder = 2, Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = parent30})
    ui.new("UIGridLayout", {FillDirectionMaxCells = 12, CellSize = udim2FromOffset(v27.cell, v27.cell), CellPadding = udim2FromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent39})
    section("COLOUR", nil, "the crest", 3, parent30)
    local parent40 = ui.new("Frame", {Name = "Color1", LayoutOrder = 4, Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = parent30})
    ui.new("UIGridLayout", {FillDirectionMaxCells = 12, CellSize = udim2FromOffset(v27.swatch, v27.swatch), CellPadding = udim2FromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent40})
    section("SECOND COLOUR", nil, "the icon and rim", 5, parent30)
    local parent41 = ui.new("Frame", {Name = "Color2", LayoutOrder = 6, Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = parent30})
    ui.new("UIGridLayout", {FillDirectionMaxCells = 12, CellSize = udim2FromOffset(v27.swatch, v27.swatch), CellPadding = udim2FromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent41})
    local parent42 = ui.new("Frame", {Name = "Buttons", Size = UDim2.new(1, -6, 0, 54), LayoutOrder = 20, (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Right)), Parent = parent30})
    label({Name = "Credit", Text = "Emblem icons by Lorc, Delapouite, Caro Asercion, Carl Olsen and sbed from game-icons.net, CC BY 3.0 (creativecommons.org/licenses/by/3.0), recoloured", TextSize = 12, TextWrapped = true, LayoutOrder = 21, FontFace = fonts.Medium, TextColor3 = colors.TextMuted, TextTruncate = Enum.TextTruncate.None, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, -6, 0, 0), Parent = parent30})
    local v1105 = ui.Button({Name = "Cancel", Text = "BACK", Style = "Dark", LayoutOrder = 1, Size = udim2FromOffset(150, 52), Parent = parent42})
    local v1106 = ui.Button({Name = "Submit", Text = "FOUND TRIBE", Style = "Primary", LayoutOrder = 2, Size = udim2FromOffset(240, 52), Parent = parent42})
    local v1107 = {}
    local v1108 = {}
    local v1109 = {}

    local function paintForm()
        --[[
          name: paintForm
          line: 2528
          upvalues:
            tribeEmblem (copy, index: 1)
            v1059 (ref,  index: 2)
            v1067 (copy, index: 3)
            child (copy, index: 4)
            v1085 (copy, index: 5)
            TribeEmblem (copy, index: 6)
            v1072 (copy, index: 7)
            localPlayer (copy, index: 8)
            v1107 (copy, index: 9)
            v1108 (copy, index: 10)
            v1109 (copy, index: 11)
            v1093 (copy, index: 12)
            colors (copy, index: 13)
            v1092 (copy, index: 14)
            v18 (copy, index: 15)
            v1098 (copy, index: 16)
        ]]
        local v1111
        tribeEmblem:Set(v1059.icon, v1059.color1, v1059.color2, v1059.tag)
        v1067(child.Color(v1059.color1))
        local v1112 = child.CleanTag(v1085.Text)
        local v1113 = TribeEmblem.TagColor(v1059.color1)
        local stringFormat = string.format
        local number = tonumber(localPlayer:GetAttribute("Level")) or 1
        local v1116 = v1113:ToHex()

        if v1112 == "" then
            v1111 = "TAG"
        else
            v1111 = v1112
        end

        v1072.Text = stringFormat("<font color=\"#AEB5C2\">[%d]</font> <font color=\"#%s\">[%s]</font> %s", number, v1116, v1111, localPlayer.DisplayName)

        for v1117, v1118 in v1107 do
            v1118.emblem:Set(v1117, v1059.color1, v1059.color2, nil)
            v1118.stroke.Transparency = v1117 ~= v1059.icon and 1 or 0
            v1118.button.BackgroundTransparency = v1117 ~= v1059.icon and 0.45 or 0.1
        end

        for v1119, v1120 in v1108 do
            v1120.Transparency = v1119 ~= v1059.color1 and 1 or 0
        end

        for v1121, v1122 in v1109 do
            v1122.Transparency = v1121 ~= v1059.color2 and 1 or 0
        end

        for v1123, v1124 in v1093 do
            v1124.BackgroundTransparency = v1123 ~= v1059.joinMode and 1 or 0
            v1124.TextColor3 = if v1123 == v1059.joinMode then colors.Text else colors.TextDim
        end

        v1092.Text = v18[v1059.joinMode] or ""
        v1098.Text = not (0 < v1059.minLevel) and "ANY LEVEL" or `LEVEL {v1059.minLevel}+`
    end

    for v1125 = 1, #child.ICONS do
        do
            local ui7 = ui.new("TextButton", {Name = "Icon" .. v1125, Text = "", AutoButtonColor = false, LayoutOrder = v1125, BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.45, (ui.Corner(10)), Parent = parent39})

            do
                local stroke = ui.Stroke(colors.Accent, 2, 1)
                stroke.Parent = ui7
                v1107[v1125] = {button = ui7, stroke = stroke, emblem = TribeEmblem.new(v27.cell - 6, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui7})}
            end

            ui7.Activated:Connect(
                function()
                    --[[
                      line: 2558
                      upvalues:
                        v1059 (ref,  index: 1)
                        v1125 (copy, index: 2)
                        a26 (copy, index: 3)
                        paintForm (copy, index: 4)
                        ui (copy, index: 5)
                        tribeEmblem (copy, index: 6)
                    ]]
                    v1059.icon = v1125
                    a26.Sounds.Play("Click")
                    paintForm()
                    ui.Pop(tribeEmblem.Instance, 0.9)
                end
            )
        end
    end

    for v1128, backgroundColor32 in child.COLORS do
        do
            local v1130 = v1128

            for v1131, parent43 in {parent40, parent41} do
                do
                    local parent44 = ui.new("TextButton", {Name = "C" .. v1130, Text = "", AutoButtonColor = false, LayoutOrder = v1130, BackgroundColor3 = backgroundColor32, (ui.Corner(theme.Radius.Pill)), Parent = parent43})
                    local v1134 = ui.Stroke(colors.Text, 3, 1)
                    v1134.Parent = parent44

                    if v1131 == 1 then
                        v1108[v1130] = v1134
                    else
                        v1109[v1130] = v1134
                    end

                    parent44.Activated:Connect(
                        function()
                            --[[
                              line: 2575
                              upvalues:
                                v1131 (copy, index: 1)
                                v1059 (ref,  index: 2)
                                v1128 (copy, index: 3)
                                a26 (copy, index: 4)
                                paintForm (copy, index: 5)
                            ]]
                            if v1131 ~= 1 then
                                v1059.color2 = v1128
                            else
                                v1059.color1 = v1128
                            end

                            a26.Sounds.Play("Click")
                            paintForm()
                        end
                    )
                end
            end
        end
    end

    for joinMode, v1136 in v1093 do
        v1136.Activated:Connect(
            function()
                --[[
                  line: 2587
                  upvalues:
                    v1059 (ref,  index: 1)
                    joinMode (copy, index: 2)
                    a26 (copy, index: 3)
                    paintForm (copy, index: 4)
                ]]
                v1059.joinMode = joinMode
                a26.Sounds.Play("Click")
                paintForm()
            end
        )
    end

    do
        local function stepLevel(a1138)
            --[[
              name: stepLevel
              line: 2593
              upvalues:
                v19 (copy, index: 1)
                v1059 (ref,  index: 2)
                paintForm (copy, index: 3)
                ui (copy, index: 4)
                v1098 (copy, index: 5)
            ]]
            local index = table.find(v19, v1059.minLevel) or 1
            v1059.minLevel = v19[math.clamp(index + a1138, 1, #v19)]
            paintForm()
            ui.Bump(v1098, 0.12)
        end
    end

    v1099.Activated:Connect(
        function()
            --[[
              line: 2599
              upvalues:
                v19 (copy, index: 1)
                v1059 (ref,  index: 2)
                paintForm (copy, index: 3)
                ui (copy, index: 4)
                v1098 (copy, index: 5)
            ]]
            local index = table.find(v19, v1059.minLevel) or 1
            v1059.minLevel = v19[math.clamp(index + -1, 1, #v19)]
            paintForm()
            ui.Bump(v1098, 0.12)
        end
    )

    v1100.Activated:Connect(
        function()
            --[[
              line: 2602
              upvalues:
                v19 (copy, index: 1)
                v1059 (ref,  index: 2)
                paintForm (copy, index: 3)
                ui (copy, index: 4)
                v1098 (copy, index: 5)
            ]]
            local index = table.find(v19, v1059.minLevel) or 1
            v1059.minLevel = v19[math.clamp(index + 1, 1, #v19)]
            paintForm()
            ui.Bump(v1098, 0.12)
        end
    )

    v1085:GetPropertyChangedSignal("Text"):Connect(
        function()
            --[[
              line: 2605
              upvalues:
                v1085 (copy, index: 1)
                paintForm (copy, index: 2)
            ]]
            local text = string.gsub(string.upper(v1085.Text), "[^A-Z0-9]", "")

            if text ~= v1085.Text then
                v1085.Text = text
                return
            end

            paintForm()
        end
    )

    v1086:GetPropertyChangedSignal("Text"):Connect(paintForm)
    local timestamp4 = -math.huge

    do
        local function canRename()
            --[[
              name: canRename
              line: 2616
              upvalues:
                v1058 (ref, index: 1)
                v42 (ref, index: 2)
            ]]
            return v1058 == "create" or v42 ~= nil and 0 < (tonumber(v42.renames) or 0)
        end
    end

    local function paintRename()
        --[[
          name: paintRename
          line: 2620
          upvalues:
            v1058 (ref,  index: 1)
            v42 (ref,  index: 2)
            v1085 (copy, index: 3)
            v1086 (copy, index: 4)
            colors (copy, index: 5)
            a26 (copy, index: 6)
            parent34 (copy, index: 7)
            v1089 (copy, index: 8)
            v1088 (copy, index: 9)
        ]]
        local v1146
        local v1147 = v1058 == "create" or v42 ~= nil and 0 < (tonumber(v42.renames) or 0)

        for _, v1149 in {v1085, v1086} do
            v1149.TextEditable = v1147
            v1149.TextColor3 = if v1147 then colors.Text else colors.TextDim
        end

        local economy = a26.Economy
        local canBuy = economy ~= nil and economy.CanBuy("tribe_rename")
        parent34.Visible = v1058 == "settings" and (v1147 or canBuy)
        v1089.Visible = v1147
        v1088.Instance.Visible = not v1147

        if not v1147 and canBuy then
            local text
            v1146 = economy.Pending("tribe_rename")
            v1088:SetEnabled(not v1146)

            if v1146 then
                text = "ONE MOMENT…"
            else
                text = string.format("CHANGE NAME & TAG   <font color=\"#FFFFFF\">%s</font> %s", economy.ROBUX, economy.PriceAmount("tribe_rename"))
            end

            v1088:SetText(text)
        end
    end

    v1088.Activated:Connect(
        function()
            --[[
              line: 2637
              upvalues:
                timestamp (ref,  index: 1)
                v1058 (ref,  index: 2)
                v42 (ref,  index: 3)
                a26 (copy, index: 4)
                timestamp4 (ref,  index: 5)
            ]]
            if 0.5 <= os.clock() - timestamp then
                local v1153 = v1058 == "create" or v42 ~= nil and 0 < (tonumber(v42.renames) or 0)

                if not v1153 and a26.Economy and not a26.Economy.Pending("tribe_rename") then
                    timestamp4 = os.clock()
                    a26.Economy.Buy("tribe_rename")
                end
            end
        end
    )

    if a26.Economy then
        a26.Economy.Changed:Connect(
            function()
                --[[
                  line: 2644
                  upvalues:
                    target (ref,  index: 1)
                    paintRename (copy, index: 2)
                ]]
                if target == "Form" then
                    paintRename()
                end
            end
        )
    end

    a26.OpenTribeForm = function(a1154)
        --[[
          line: 2651
          upvalues:
            v1058 (ref,  index: 1)
            v42 (ref,  index: 2)
            v1059 (ref,  index: 3)
            v1085 (copy, index: 4)
            v1086 (copy, index: 5)
            v1106 (copy, index: 6)
            child (copy, index: 7)
            paintForm (copy, index: 8)
            paintRename (copy, index: 9)
            showTab (copy, index: 10)
            parent29 (copy, index: 11)
            parent30 (copy, index: 12)
            ui (copy, index: 13)
            guiService (copy, index: 14)
        ]]
        v1058 = a1154
        local tribe = v42 and v42.tribe

        if a1154 ~= "settings" or type(tribe) ~= "table" then
            v1059 = {tag = "", name = "", joinMode = "open", minLevel = 0, icon = math.random(1, #child.ICONS), color1 = math.random(1, 14), color2 = child.WHITE}
            v1085.Text = ""
            v1086.Text = ""
            v1106:SetText("FOUND TRIBE")
        else
            v1059 = {tag = tribe.tag, name = tribe.name, icon = tribe.icon, color1 = tribe.color1, color2 = tribe.color2, joinMode = tribe.joinMode, minLevel = tonumber(tribe.minLevel)
                or 0}
            v1085.Text = tribe.tag
            v1086.Text = tribe.name
            v1106:SetText("SAVE")
        end

        paintForm()
        paintRename()
        showTab("Form")
        parent29.CanvasPosition = Vector2.zero
        parent30.CanvasPosition = Vector2.zero

        if ui.Gamepad then
            guiService.SelectedObject = v1106.Instance
        end
    end

    do
        local function afterSave()
            --[[
              name: afterSave
              line: 2676
              upvalues:
                tribes (copy, index: 1)
                target (ref,  index: 2)
                v44 (ref,  index: 3)
                v42 (ref,  index: 4)
                showTab (copy, index: 5)
            ]]
            local v1157 = tribes.Home(true)
            target = nil
            v44(v1157 or v42)

            if v42 and type(v42.tribe) == "table" then
                showTab("Overview")
            end
        end
    end

    do
        local function leaveForm()
            --[[
              name: leaveForm
              line: 2684
              upvalues:
                showTab (copy, index: 1)
                v42 (ref,  index: 2)
            ]]
            local v1159 = v42 and v42.tribe and "Overview" or "Find"
            showTab(v1159)
        end
    end

    v1105.Activated:Connect(
        function()
            --[[
              line: 2687
              upvalues:
                timestamp (ref,  index: 1)
                showTab (copy, index: 2)
                v42 (ref,  index: 3)
            ]]
            if 0.5 <= os.clock() - timestamp then
                local v1160 = v42 and v42.tribe and "Overview" or "Find"
                showTab(v1160)
            end
        end
    )

    v1106.Activated:Connect(
        function()
            --[[
              line: 2692
              upvalues:
                timestamp (ref,  index: 1)
                child (copy, index: 2)
                v1085 (copy, index: 3)
                v1086 (copy, index: 4)
                v42 (ref,  index: 5)
                v1058 (ref,  index: 6)
                a26 (copy, index: 7)
                ui (copy, index: 8)
                act (copy, index: 9)
                v1059 (ref,  index: 10)
                tribes (copy, index: 11)
                target (ref,  index: 12)
                v44 (ref,  index: 13)
                showTab (copy, index: 14)
                openDialog (copy, index: 15)
            ]]
            if not (0.5 <= os.clock() - timestamp) then
                return
            end

            local tag = child.CleanTag(v1085.Text)
            local name = child.CleanName(v1086.Text)
            local tribe = v42 and v42.tribe
            local v1164 = v1058 ~= "create"
                and (v1058 == "create" or v42 ~= nil and 0 < (tonumber(v42.renames) or 0))
                and type(tribe) == "table"
                and (tag ~= tribe.tag or name ~= tribe.name)

            if (v1058 == "create" or v1164) and not (child.ValidTag(tag)) then
                a26.Toast(child.Message("bad_tag"), "error")
                ui.Shake(v1085.Parent, 6)

                return
            end

            if (v1058 == "create" or v1164) and not (child.ValidName(name)) then
                a26.Toast(child.Message("bad_name"), "error")
                ui.Shake(v1086.Parent, 6)

                return
            end

            if v1058 ~= "create" then
                local function save()
                    --[[
                      name: save
                      line: 2718
                      upvalues:
                        act (copy, index: 1)
                        v1059 (ref,  index: 2)
                        a26 (copy, index: 3)
                        tribes (copy, index: 4)
                        target (ref,  index: 5)
                        v44 (ref,  index: 6)
                        v42 (ref,  index: 7)
                        showTab (copy, index: 8)
                    ]]
                    if act("Settings", {icon = v1059.icon, color1 = v1059.color1, color2 = v1059.color2, joinMode = v1059.joinMode, minLevel = v1059.minLevel}) then
                        a26.Toast("Tribe saved", "success")
                        local v1166 = tribes.Home(true)
                        target = nil
                        v44(v1166 or v42)

                        if v42 and type(v42.tribe) == "table" then
                            showTab("Overview")
                        end
                    end
                end

                if v1164 then
                    openDialog(
                        "Rename the tribe?",
                        `It becomes [{tag}] {name}. This uses your rename.`,
                        {
                            {
                                text = "RENAME",
                                style = "Primary",
                                fn = (function()
                                    --[[
                                      name: fn
                                      line: 2730
                                      upvalues:
                                        act (copy, index: 1)
                                        tag (copy, index: 2)
                                        tribe (copy, index: 3)
                                        name (copy, index: 4)
                                        a26 (copy, index: 5)
                                        save (copy, index: 6)
                                    ]]
                                    local v1167 = {tag = if tag ~= tribe.tag then tag else nil, name = if name ~= tribe.name then name else nil}

                                    if act("Rename", v1167) then
                                        a26.Sounds.Play("Queue_Join")
                                        save()
                                    end
                                end)
                            },
                            {text = "BACK"}
                        }
                    )
                else
                    save()
                end
            elseif act("Create", {tag = tag, name = name, icon = v1059.icon, color1 = v1059.color1, color2 = v1059.color2, joinMode = v1059.joinMode, minLevel = v1059.minLevel}) then
                a26.Sounds.Play("Queue_Join")
                a26.Toast(`[{tag}] {name} is founded!`, "success")
                local v1168 = tribes.Home(true)
                target = nil
                v44(v1168 or v42)

                if v42 and type(v42.tribe) == "table" then
                    showTab("Overview")
                end
            end
        end
    )

    if a26.Economy then
        a26.Economy.Event:Connect(
            function(a1169, a1170)
                --[[
                  line: 2744
                  upvalues:
                    tribes (copy, index: 1)
                    a26 (copy, index: 2)
                    v42 (ref,  index: 3)
                    v39 (copy, index: 4)
                    target (ref,  index: 5)
                    v1058 (ref,  index: 6)
                    paintRename (copy, index: 7)
                    timestamp4 (ref,  index: 8)
                    timestamp3 (ref,  index: 9)
                ]]
                if a1169 ~= "TribePass" then
                    return
                end

                if type(a1170) == "table" and a1170.rename then
                    task.spawn(
                        function()
                            --[[
                              line: 2750
                              upvalues:
                                tribes (copy, index: 1)
                                a26 (copy, index: 2)
                                v42 (ref,  index: 3)
                                v39 (copy, index: 4)
                                target (ref,  index: 5)
                                v1058 (ref,  index: 6)
                                paintRename (copy, index: 7)
                                timestamp4 (ref,  index: 8)
                            ]]
                            local v1171 = tribes.Home(true)
                            a26.Sounds.Play("Queue_Join")
                            a26.Toast("Rename unlocked! Pick a new name and tag", "success")

                            if type(v1171) == "table" then
                                v42 = v1171
                            end

                            if not v39.IsOpen or type(v42) ~= "table" or type(v42.tribe) ~= "table" then
                                return
                            end

                            if target == "Form" and v1058 == "settings" then
                                paintRename()
                                return
                            end

                            if os.clock() - timestamp4 < 120 then
                                a26.OpenTribeForm("settings")
                            end
                        end
                    )

                    return
                end

                task.spawn(
                    function()
                        --[[
                          line: 2768
                          upvalues:
                            tribes (copy, index: 1)
                            a26 (copy, index: 2)
                            timestamp3 (ref,  index: 3)
                            v39 (copy, index: 4)
                            target (ref,  index: 5)
                        ]]
                        local v1172 = tribes.Home(true)
                        a26.Sounds.Play("Queue_Join")
                        a26.Toast("Founding unlocked! Make your tribe", "success")
                        local v1173 = os.clock() - timestamp3 < 120

                        if v1173
                            and v39.IsOpen
                            and type(v1172) == "table"
                            and not v1172.tribe
                            and target ~= "Form"
                        then
                            a26.OpenTribeForm("create")
                        end
                    end
                )
            end
        )
    end

    do
        local function layout()
            --[[
              name: layout
              line: 2781
              upvalues:
                v27 (ref,  index: 1)
                ui (copy, index: 2)
                v12 (copy, index: 3)
                v11 (copy, index: 4)
                v39 (copy, index: 5)
                udim2FromOffset (copy, index: 6)
                parent5 (copy, index: 7)
                parent6 (copy, index: 8)
                parent12 (copy, index: 9)
                parent13 (copy, index: 10)
                parent29 (copy, index: 11)
                parent30 (copy, index: 12)
                parent27 (copy, index: 13)
                parent28 (copy, index: 14)
                v42 (ref,  index: 15)
                parent22 (copy, index: 16)
                parent23 (copy, index: 17)
                ui6 (copy, index: 18)
                ui2 (copy, index: 19)
            ]]
            v27 = if ui.Compact then v12 else v11
            local v1175 = ui.CanvasSize()
            local v1176 = ui.TopInset()

            if ui.Compact then
                v39.Holder.Size = udim2FromOffset(math.floor((math.min(1180, v1175.X - 24))), (math.floor((math.min(680, (v1175.Y - v1176) - 12)))))
            else
                v39.Holder.Size = udim2FromOffset(math.floor((math.clamp(v1175.X - 200, 1040, 1280))), (math.floor((math.clamp((v1175.Y - v1176) - 90, 620, 760)))))
            end

            local v1177 = v39.Holder.Size.X.Offset - 44
            local v1178 = (v39.Holder.Size.Y.Offset - 80) - 32 - (v27.tab + 14)
            local left = v27.left

            for _, v1181 in {{parent5, parent6}, {parent12, parent13}, {parent29, parent30}, {parent27, parent28}} do
                v1181[1].Size = udim2FromOffset(left, v1178)
                v1181[2].Position = udim2FromOffset(left + v27.gap, 0)
                v1181[2].Size = udim2FromOffset((v1177 - left) - v27.gap, v1178)
            end

            local v1182 = v42 ~= nil and type(v42.tribe) == "table"
            parent5.Visible = not v1182

            if v1182 then
                parent6.Position = udim2FromOffset(0, 0)
                parent6.Size = udim2FromOffset(v1177, v1178)
            end

            local v1183 = ui.Compact and 290 or 330
            parent22.Size = udim2FromOffset((v1177 - v1183) - v27.gap, v1178)
            parent23.Position = udim2FromOffset(v1177 - v1183, 0)
            parent23.Size = udim2FromOffset(v1183, v1178)
            local v1184 = ui.Compact and 180 or 200
            ui6.CellSize = udim2FromOffset(v1184, 150)
            ui2.Visible = not ui.Compact
            v39.Refit()
        end

        ui.LayoutChanged:Connect(
            function()
                --[[
                  line: 2813
                  upvalues:
                    v39 (copy, index: 1)
                    layout (copy, index: 2)
                ]]
                if v39.IsOpen then
                    layout()
                end
            end
        )

        ui.ScaleChanged:Connect(
            function()
                --[[
                  line: 2818
                  upvalues:
                    v39 (copy, index: 1)
                    layout (copy, index: 2)
                ]]
                if v39.IsOpen then
                    layout()
                end
            end
        )

        local v1185 = nil

        v44 = function(a1186)
            --[[
              line: 2825
              upvalues:
                v42 (ref,  index: 1)
                v39 (copy, index: 2)
                ui2 (copy, index: 3)
                setTabs (copy, index: 4)
                clear (copy, index: 5)
                parent5 (copy, index: 6)
                label (copy, index: 7)
                child (copy, index: 8)
                fonts (copy, index: 9)
                textColor3 (copy, index: 10)
                TribeEmblem (copy, index: 11)
                ui (copy, index: 12)
                textColor32 (copy, index: 13)
                v1185 (ref,  index: 14)
                target (ref,  index: 15)
                v973 (ref,  index: 16)
                tab (copy, index: 17)
                renderOverview (copy, index: 18)
                renderMembers (copy, index: 19)
                renderFindLeft (copy, index: 20)
                layout (copy, index: 21)
                paintTabs (copy, index: 22)
            ]]
            v42 = a1186

            if not a1186 then
                v39.Title.AutoLocalize = true
                v39.Title.Text = "TRIBES"
                ui2.Text = ""
                setTabs({"Find", "Territories"})
                clear(parent5)
                label({Name = "Down", TextSize = 16, TextWrapped = true, Text = child.Message("unavailable"), FontFace = fonts.SemiBold, TextColor3 = textColor3, TextTruncate = Enum.TextTruncate.None, Size = UDim2.new(1, 0, 0, 60), Parent = parent5})

                return
            end

            local tribe = a1186.tribe

            if type(tribe) ~= "table" then
                v39.Title.AutoLocalize = true
                v39.Title.Text = "TRIBES"
                v39.Subtitle.Text = "Play together, earn Glory, hold the maps"
                ui2.Text = ""

                if target == "Overview" or target == "Members" then
                    target = nil
                end

                v1185 = false
                tab.text.Text = "FIND A TRIBE"
                setTabs({"Find", "Leaderboard", "Territories"})
                renderFindLeft(a1186)
            else
                local v1188
                local text
                v39.Title.AutoLocalize = false
                v39.Title.Text = string.upper((tostring(tribe.name)))
                local number = tonumber(tribe.members) or 0
                local subtitle = v39.Subtitle
                local tag = TribeEmblem.Tag

                if type(tribe) ~= "table" then
                    v1188 = tribe
                else
                    v1188 = tribe.tag
                end

                local v1193 = tag(v1188)
                local v1194 = number ~= 1 and "members" or "member"
                subtitle.Text = `{v1193}  ·  {number} {v1194}  ·  {(ui.FormatNumber((tonumber(tribe.weekRenown)
                    or 0)))} Glory this week`

                if tribe.rank then
                    text = string.format("<font color=\"#%s\">#%d</font> THIS WEEK", textColor32:ToHex(), tribe.rank)
                else
                    text = ""
                end

                ui2.Text = text

                if v1185 == false and (target == "Find" or target == "View") then
                    target = nil
                end

                if target == "View" and v973 == tribe.id then
                    target = nil
                end

                v1185 = true
                tab.text.Text = "BROWSE"
                setTabs({"Overview", "Members", "Find", "Leaderboard", "Territories"})
                renderOverview(tribe)
                renderMembers(tribe)
            end

            layout()
            paintTabs()
        end

        tribes.HomeChanged:Connect(
            function(a1195)
                --[[
                  line: 2871
                  upvalues:
                    v39 (copy, index: 1)
                    target (ref,  index: 2)
                    v44 (ref,  index: 3)
                    v280 (ref,  index: 4)
                    v281 (ref,  index: 5)
                    rowsSig (copy, index: 6)
                    v282 (ref,  index: 7)
                    drawRows (copy, index: 8)
                ]]
                if v39.IsOpen and target ~= "Form" then
                    v44(a1195)

                    if v280 and not v281 and target == "Find" and rowsSig() ~= v282 then
                        drawRows(v280, false)
                    end
                end
            end
        )

        local count7 = 0

        menuManager.Register(
            "Tribe",
            {
                open = (function(key)
                    --[[
                      name: open
                      line: 2880
                      upvalues:
                        count7 (ref,  index: 1)
                        timestamp (ref,  index: 2)
                        a26 (copy, index: 3)
                        layout (copy, index: 4)
                        target (ref,  index: 5)
                        v1185 (ref,  index: 6)
                        v44 (ref,  index: 7)
                        tribes (copy, index: 8)
                        v138 (copy, index: 9)
                        showTab (copy, index: 10)
                        v39 (copy, index: 11)
                        v280 (ref,  index: 12)
                        v281 (ref,  index: 13)
                        rowsSig (copy, index: 14)
                        v282 (ref,  index: 15)
                        drawRows (copy, index: 16)
                    ]]
                    count7 += 1
                    local v1198 = count7
                    timestamp = os.clock()
                    a26.SetHudHidden("Tribe", true)
                    layout()
                    target = nil
                    v1185 = nil
                    v44(tribes.Cached())

                    if type(key) == "string" and v138[key] then
                        showTab(key)
                    end

                    v39:Open()

                    task.spawn(
                        function()
                            --[[
                              line: 2893
                              upvalues:
                                tribes (copy, index: 1)
                                v1198 (copy, index: 2)
                                count7 (ref,  index: 3)
                                v39 (copy, index: 4)
                                target (ref,  index: 5)
                                v44 (ref,  index: 6)
                                v280 (ref,  index: 7)
                                v281 (ref,  index: 8)
                                rowsSig (copy, index: 9)
                                v282 (ref,  index: 10)
                                drawRows (copy, index: 11)
                            ]]
                            local v1199 = tribes.Home(true)

                            if v1198 == count7 and v39.IsOpen then
                                if target ~= "Form" then
                                    v44(v1199)
                                end

                                if v280 and not v281 and target == "Find" and rowsSig() ~= v282 then
                                    drawRows(v280, false)
                                end
                            end
                        end
                    )
                end),
                close = (function(a1200)
                    --[[
                      name: close
                      line: 2903
                      upvalues:
                        count2 (ref,  index: 1)
                        count6 (ref,  index: 2)
                        a26 (copy, index: 3)
                        dialog (ref,  index: 4)
                        parent3 (copy, index: 5)
                        clear (copy, index: 6)
                        parent4 (copy, index: 7)
                        ui (copy, index: 8)
                        menuManager (copy, index: 9)
                        v1085 (copy, index: 10)
                        v1086 (copy, index: 11)
                        ui3 (copy, index: 12)
                        v39 (copy, index: 13)
                    ]]
                    count2 += 1
                    count6 += 1
                    a26.SetHudHidden("Tribe", false)
                    dialog = false
                    parent3.Visible = false
                    clear(parent4)

                    if ui.Gamepad then
                        menuManager.Reselect()
                    end

                    v1085:ReleaseFocus()
                    v1086:ReleaseFocus()
                    ui3:ReleaseFocus()
                    v39:Close(a1200)
                end),
                select = (function()
                    --[[
                      name: select
                      line: 2913
                      upvalues:
                        v139 (ref,  index: 1)
                        v138 (copy, index: 2)
                    ]]
                    local v1201 = v139[1]

                    if v1201 and v138[v1201] then
                        return v138[v1201].button
                    end

                    return nil
                end),
                back = (function()
                    --[[
                      name: back
                      line: 2917
                      upvalues:
                        dialog (ref,  index: 1)
                        parent3 (copy, index: 2)
                        clear (copy, index: 3)
                        parent4 (copy, index: 4)
                        ui (copy, index: 5)
                        menuManager (copy, index: 6)
                        target (ref,  index: 7)
                        showTab (copy, index: 8)
                        v42 (ref,  index: 9)
                        v971 (ref,  index: 10)
                    ]]
                    if dialog then
                        dialog = false
                        parent3.Visible = false
                        clear(parent4)

                        if ui.Gamepad then
                            menuManager.Reselect()
                        end

                        return true
                    end

                    if target == "Form" then
                        local v1202 = v42 and v42.tribe and "Overview" or "Find"
                        showTab(v1202)

                        return true
                    end

                    if target == "View" then
                        showTab(v971)
                        return true
                    end

                    return false
                end)
            }
        )
    end

    state.PlayerStateChanged:Connect(
        function(a1203)
            --[[
              line: 2933
              upvalues:
                menuManager (copy, index: 1)
            ]]
            if a1203 == "Match" and menuManager.IsOpen("Tribe") then
                menuManager.Close("Tribe", true)
            end
        end
    )

    a26.Debug.tribe = function(a1204, options)
        --[[
          line: 2941
          upvalues:
            menuManager (copy, index: 1)
            showTab (copy, index: 2)
            v45 (ref,  index: 3)
            a26 (copy, index: 4)
            v1085 (copy, index: 5)
            v1086 (copy, index: 6)
            v44 (ref,  index: 7)
            timestamp (ref,  index: 8)
            v1106 (copy, index: 9)
            v39 (copy, index: 10)
            target (ref,  index: 11)
            v42 (ref,  index: 12)
            dialog (ref,  index: 13)
        ]]
        if a1204 == "open" then
            menuManager.Open("Tribe", options)
        elseif a1204 == "tab" then
            showTab((tostring(options)))
        elseif a1204 == "view" then
            v45((tonumber(options) or 0), nil)
        elseif a1204 == "form" then
            a26.OpenTribeForm((tostring((options or "create"))))
        elseif a1204 == "fill" and type(options) == "table" then
            v1085.Text = tostring((options.tag or ""))
            v1086.Text = tostring((options.name or ""))
        elseif a1204 == "home" and type(options) == "table" then
            v44(options)
        elseif a1204 == "submit" then
            timestamp = -math.huge
            task.spawn(
                function()
                    --[[
                      line: 2957
                      upvalues:
                        v1106 (copy, index: 1)
                    ]]
                    v1106.Activated:Fire()
                end
            )
        end

        local v1206 = {open = v39.IsOpen, tab = target or false}
        v1206.inTribe = v42 ~= nil and v42.tribe ~= false
        v1206.dialog = dialog
        return v1206
    end
end

return v10