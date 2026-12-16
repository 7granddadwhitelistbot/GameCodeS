local guiService = game:GetService("GuiService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local Cards = require(script.Parent.Parent:WaitForChild("Cards"))
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local SkinStage = require(script.Parent.Parent:WaitForChild("SkinStage"))
local v6 = {}

local function hex(a8)
    --[[
      name: hex
      line: 40
    ]]
    return string.format("#%02X%02X%02X", math.floor((a8.R * 255) + 0.5), math.floor((a8.G * 255) + 0.5), (math.floor((a8.B * 255) + 0.5)))
end

local function titleCase(text: string)
    --[[
      name: titleCase
      line: 44
    ]]
    return (string.gsub(
        string.lower(text),
        "(%a)([%w']*)",
        function(capture: string, capture2: string)
            --[[
              line: 45
            ]]
            return string.upper(capture) .. capture2
        end
    ))
end

local function pctText(a14)
    --[[
      name: pctText
      line: 50
    ]]
    return string.format("%.2f%%", a14 * 100)
end

local function shareText(a16)
    --[[
      name: shareText
      line: 54
    ]]
    local v17 = a16 * 100

    if not (math.abs(v17 - math.floor(v17 + 0.5)) < 0.05) then
        return (string.format("%.1f%%", v17))
    end

    return (string.format("%d%%", (math.floor(v17 + 0.5))))
end

local result = nil
local timestamp = -math.huge

local function skinFx()
    --[[
      name: skinFx
      line: 62
      upvalues:
        result (ref,  index: 1)
        timestamp (ref,  index: 2)
        replicatedStorage (copy, index: 3)
    ]]
    if result then
        return result
    end

    if os.clock() - timestamp < 5 then
        return nil
    end

    timestamp = os.clock()
    local modules = {}

    if const firstAncestorOfClass = script:FindFirstAncestorOfClass("PlayerScripts") then
        for _, descendant in firstAncestorOfClass:GetDescendants() do
            if descendant.Name == "SkinFx" and descendant:IsA("ModuleScript") then
                table.insert(modules, descendant)
            end
        end
    end

    local instance = replicatedStorage:FindFirstChild("Shared")
    instance = instance and instance:FindFirstChild("SkinFx")

    if instance and instance:IsA("ModuleScript") then
        table.insert(modules, instance)
    end

    local result2

    for _, module in modules do
        local success
        success, result2 = pcall(require, module)

        if success
            and type(result2) == "table"
            and type(result2.Has) == "function"
            and type(result2.Preview) == "function"
        then
            result = result2
            return result2
        end
    end

    return nil
end

local function hasFx(a31)
    --[[
      name: hasFx
      line: 93
      upvalues:
        skinFx (copy, index: 1)
    ]]
    if not a31 then
        return false
    end

    local v32 = skinFx()
    if not v32 then
        return false
    end

    local success, result = pcall(v32.Has, a31)

    return success and (result == true)
end

function v6.Mount(a35, a36)
    --[[
      name: Mount
      line: 105
      upvalues:
        SkinArt (copy, index: 1)
        Cards (copy, index: 2)
        SkinStage (copy, index: 3)
        skinFx (copy, index: 4)
        guiService (copy, index: 5)
    ]]
    local ui = a35.UI
    local theme = a35.Theme
    local weaponInfo = a35.WeaponInfo
    local weaponIcon = a35.WeaponIcon
    local skins = a35.Skins
    local data = skins.Data
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local win = a36.win

    local v47 = function(a48: string)
        --[[
          line: 112
          upvalues:
            a35 (copy, index: 1)
        ]]
        return a35.Loc.T(a48)
    end

    local ancestor = ui.new("Frame", {Name = "CratePreview", Visible = false, Size = UDim2.fromScale(1, 1), Parent = a36.parent})
    local crate = ""
    local v51 = {}
    local v52 = nil
    local v53 = false
    local v54 = true
    local canBuyCrates = nil
    local v56 = ""
    local position = win.Title.Position
    local position2 = win.Subtitle.Position
    local v59 = nil
    local touch = nil

    local function makeBack()
        --[[
          name: makeBack
          line: 132
          upvalues:
            v59 (ref,  index: 1)
            touch (ref,  index: 2)
            ui (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            colors (copy, index: 5)
            ancestor (copy, index: 6)
            win (copy, index: 7)
            a36 (copy, index: 8)
        ]]
        if v59 and touch == ui.Touch then
            return
        end

        if v59 then
            v59:Destroy()
        end

        touch = ui.Touch
        local v62 = ui.Touch and 56 or 44
        local v63 = ui.IconButton(
            {
                Name = "Back",
                IconName = "chevLeft",
                Sound = "Close",
                Position = udim2FromOffset(18, (math.floor((80 - v62) / 2))),
                Size = udim2FromOffset(v62, v62),
                Color = colors.Raised,
                Visible = ancestor.Visible,
                Parent = win.Header,
                OnClick = (function()
                    --[[
                      name: OnClick
                      line: 150
                      upvalues:
                        a36 (copy, index: 1)
                    ]]
                    a36.onBack()
                end)
            }
        )
        v63.SelectionImageObject = a36.selectionLook
        v59 = v63
    end

    local function paintHeader(visible)
        --[[
          name: paintHeader
          line: 157
          upvalues:
            makeBack (copy, index: 1)
            v59 (ref,  index: 2)
            position (copy, index: 3)
            win (copy, index: 4)
            position2 (copy, index: 5)
        ]]
        makeBack()
        local v66 = v59
        v66.Visible = visible
        local v67 = not visible and 0 or (18 + v66.Size.X.Offset) + 12 - position.X.Offset
        win.Title.Position = position + UDim2.fromOffset(v67, 0)
        win.Subtitle.Position = position2 + UDim2.fromOffset(v67, 0)
    end

    local v68 = ui.Button({Name = "Open", Text = "OPEN", TextSize = 20, Style = "Primary", Radius = 10, LayoutOrder = 1, Sound = false, Size = udim2FromOffset(210, 46)})
    local v69 = SkinArt.Amount("tickets", {Size = 20, ZIndex = 2, Parent = v68.Content})
    v69.Frame.LayoutOrder = 2
    v68.Instance.SelectionImageObject = a36.selectionLook
    v68.Label.AutoLocalize = false
    local v70 = ui.Button({Name = "Soon", Text = "", TextSize = 18, Style = "Dark", Radius = 10, LayoutOrder = 1, Enabled = false, Size = udim2FromOffset(260, 46), Icon = ui.Glyph("lock-closed", 18, colors.TextMuted)})
    v70.Label.AutoLocalize = false
    local v71 = ui.Button({Name = "Robux1", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 2, Sound = false, Size = udim2FromOffset(130, 46)})
    local v72 = ui.Button({Name = "Robux3", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 3, Sound = false, Size = udim2FromOffset(150, 46)})

    for _, v74 in {v71, v72} do
        v74.Instance.SelectionImageObject = a36.selectionLook
        v74.Label.AutoLocalize = false
        v74.Label.RichText = true
    end

    v68.Activated:Connect(
        function()
            --[[
              line: 181
              upvalues:
                crate (ref,  index: 1)
                v53 (ref,  index: 2)
                skins (copy, index: 3)
                a36 (copy, index: 4)
                a35 (copy, index: 5)
                ui (copy, index: 6)
                v68 (copy, index: 7)
            ]]
            if crate == "" or v53 then
                return
            end

            if not (skins.Tickets() < skins.CratePrice(crate)) then
                a36.openCrate(crate, v68.Instance)
                return
            end

            if a36.getTickets() then
                a35.Sounds.Play("Click")
                return
            end

            a35.Sounds.Play("Error")
            ui.Shake(v68.Instance, 6)
        end
    )

    v71.Activated:Connect(
        function()
            --[[
              line: 197
              upvalues:
                crate (ref,  index: 1)
                a36 (copy, index: 2)
                v71 (copy, index: 3)
            ]]
            if crate ~= "" then
                a36.buyCrate(crate, false, v71.Instance)
            end
        end
    )

    v72.Activated:Connect(
        function()
            --[[
              line: 202
              upvalues:
                crate (ref,  index: 1)
                a36 (copy, index: 2)
                v72 (copy, index: 3)
            ]]
            if crate ~= "" then
                a36.buyCrate(crate, true, v72.Instance)
            end
        end
    )

    local v75 = {v68, v70, v71, v72}
    local v76 = nil
    local v77 = nil
    local v78 = ""

    local function buildBanner()
        --[[
          name: buildBanner
          line: 212
          upvalues:
            skins (copy, index: 1)
            crate (ref,  index: 2)
            v75 (copy, index: 3)
            v76 (ref,  index: 4)
            v77 (ref,  index: 5)
            v78 (ref,  index: 6)
            Cards (copy, index: 7)
            ancestor (copy, index: 8)
        ]]
        local v80 = skins.CrateLook(crate)

        for _, v82 in v75 do
            v82.Instance.Parent = nil
        end

        if v76 then
            v76.Frame:Destroy()
        end

        v77 = nil
        v78 = ""
        v76 = Cards.Banner({Name = "CrateBanner", Line = "", Parent = ancestor, Accent = v80.accent, Title = v80.name})
        v76.Title.AutoLocalize = false
        v76.Line.AutoLocalize = false

        for _, v84 in v75 do
            v84.Instance.Parent = v76.Buttons
        end
    end

    local parent = ui.Panel({Name = "StagePanel", BackgroundTransparency = 0.06, Size = udim2FromOffset(420, 480), Radius = UDim.new(0, 14), Parent = ancestor})
    local skinStage = SkinStage.new(
        {
            Parent = parent,
            IsShown = (function()
                --[[
                  name: IsShown
                  line: 234
                  upvalues:
                    ancestor (copy, index: 1)
                    win (copy, index: 2)
                ]]
                return ancestor.Visible and win.IsOpen and win.Holder.Visible
            end)
        }
    )
    local ui2 = ui.new("TextLabel", {Name = "SkinName", AutoLocalize = false, Text = "", TextSize = 40, Size = udim2FromOffset(388, 46), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
    local ui3 = ui.new("TextLabel", {Name = "Meta", AutoLocalize = false, RichText = true, Text = "", TextSize = 15, Size = udim2FromOffset(388, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
    local v89 = ui.Button({Name = "PreviewEffect", Text = "PREVIEW EFFECT", TextSize = 16, Style = "Dark", Radius = 10, Visible = false, ZIndex = 8, Size = udim2FromOffset(200, 46), AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1), Parent = skinStage.Foot})
    v89.Instance.SelectionImageObject = a36.selectionLook
    local v90 = nil

    local function stopFx()
        --[[
          name: stopFx
          line: 256
          upvalues:
            v90 (ref, index: 1)
        ]]
        local v92 = v90
        v90 = nil

        if v92 == nil then
            return
        end

        if type(v92) == "function" then
            pcall(v92)
            return
        end

        if typeof(v92) == "Instance" then
            pcall(
                function()
                    --[[
                      line: 265
                      upvalues:
                        v92 (copy, index: 1)
                    ]]
                    v92:Destroy()
                end
            )
            return
        end

        if type(v92) == "table" then
            for _, v94 in {"Stop", "Destroy", "Cancel"} do
                if type(v92[v94]) == "function" then
                    pcall(v92[v94], v92)
                    return
                end
            end
        end
    end

    local function playFx()
        --[[
          name: playFx
          line: 277
          upvalues:
            v52 (ref,  index: 1)
            skinFx (copy, index: 2)
            skinStage (copy, index: 3)
            stopFx (copy, index: 4)
            a35 (copy, index: 5)
        ]]
        local v96 = v52
        local v97 = skinFx()
        local v98 = skinStage:Model()

        if v96 and v97 and v98 then
            local v99

            if v96 then
                if const v100 = skinFx() then
                    local success, result = pcall(v100.Has, v96)
                    v99 = success
                    v99 = v99 and result == true
                else
                    v99 = false
                end
            else
                v99 = false
            end

            if v99 then
                stopFx()
                local SkinFxShowcase = require(script.Parent.Parent:WaitForChild("SkinFxShowcase"))
                local success, result = pcall(SkinFxShowcase.Open, a35, v96)
                if not success then
                    warn("[CratePreview] SkinFxShowcase failed: " .. tostring(result))
                end

                return success
            end
        end

        return false
    end

    v89.Activated:Connect(
        function()
            --[[
              line: 293
              upvalues:
                playFx (copy, index: 1)
            ]]
            playFx()
        end
    )
    local parent2 = ui.new("ScrollingFrame", {Name = "Skins", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, Size = udim2FromOffset(776, 480), VerticalScrollBarInset = Enum.ScrollBarInset.Always, ScrollBarImageColor3 = colors.TextMuted, CanvasSize = udim2FromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Parent = ancestor})
    ui.List(Enum.FillDirection.Vertical, 12).Parent = parent2
    ui.Padding(4, 8, 12, 4).Parent = parent2
    local parent3 = ui.new("Frame", {Name = "Grid", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 200), Parent = parent2})
    local ui4 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(186, 200), CellPadding = udim2FromOffset(12, 12), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent3})
    local ui5 = ui.new("TextLabel", {Name = "Note", LayoutOrder = 2, AutoLocalize = false, Text = "", RichText = true, TextSize = 13, TextWrapped = true, Size = UDim2.new(1, 0, 0, 36), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent2})
    local v110 = {}
    local v111 = nil

    local function makeTile(a113, layoutOrder: number, parent, a116)
        --[[
          name: makeTile
          line: 339
          upvalues:
            data (copy, index: 1)
            Cards (copy, index: 2)
            a36 (copy, index: 3)
            colors (copy, index: 4)
            weaponInfo (copy, index: 5)
            a35 (copy, index: 6)
            v47 (copy, index: 7)
            ui (copy, index: 8)
            theme (copy, index: 9)
            weaponIcon (copy, index: 10)
            udim2FromOffset (copy, index: 11)
            v111 (ref,  index: 12)
            ancestor (copy, index: 13)
        ]]
        local v117 = data.Get(a113)
        local v118 = data.Rarity(v117.rarity)
        local item = Cards.Item
        local v120 = {Name = a113, Parent = parent, Color = v118.color, LayoutOrder = layoutOrder}
        local name = v117.name
        v120.Text = string.gsub(
            string.lower(name),
            "(%a)([%w']*)",
            function(capture: string, capture2: string)
                --[[
                  line: 45
                ]]
                return string.upper(capture) .. capture2
            end
        )
        v120.SelectionImageObject = a36.selectionLook
        local item2 = item(v120)
        item2:SetColor(v118.color, 0.3)
        item2.Name.AutoLocalize = false
        item2.Price.Visible = false
        item2.Meta.Visible = false
        item2.Lock.Visible = false
        item2:SetBar(nil)
        item2.Level.Visible = true
        item2.LevelText.AutoLocalize = false
        item2.LevelText.Text = string.format("%.2f%%", a116 * 100)
        item2.Sub.RichText = true
        item2.Sub.AutoLocalize = false
        item2.Sub.TextColor3 = colors.TextMuted
        local sub = item2.Sub
        local stringFormat = string.format
        local v127 = weaponInfo.Name(v117.weapon)
        local v128 = a35.Loc.T(v127)
        local interpolatedValue = v118.color:Lerp(Color3.new(1, 1, 1), 0.15)
        sub.Text = stringFormat("%s  ·  <font color=\"%s\">%s</font>", v128, string.format("#%02X%02X%02X", math.floor((interpolatedValue.R * 255) + 0.5), math.floor((interpolatedValue.G * 255) + 0.5), (math.floor((interpolatedValue.B * 255) + 0.5))), v47(string.upper(v118.name)))
        ui.new("Frame", {Name = "RarityLine", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -3), Size = UDim2.new(1, -24, 0, 4), BackgroundColor3 = v118.color, ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = item2.Inner})
        weaponIcon.Set(item2.Art, v117.weapon, {outline = false, glow = false, skin = a113})
        local ui2 = ui.new("Frame", {Name = "Owned", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(24, 24), BackgroundColor3 = colors.Success, Visible = false, ZIndex = 5, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = item2.Inner})
        ui.Icon("check", 14, colors.TextDark, {ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui2})
        item2.Activated:Connect(
            function()
                --[[
                  line: 362
                  upvalues:
                    v111 (ref,  index: 1)
                    a113 (copy, index: 2)
                ]]
                v111(a113)
            end
        )

        item2.Holder.SelectionGained:Connect(
            function()
                --[[
                  line: 366
                  upvalues:
                    ui (copy, index: 1)
                    ancestor (copy, index: 2)
                    v111 (ref,  index: 3)
                    a113 (copy, index: 4)
                ]]
                if ui.Gamepad and ancestor.Visible then
                    v111(a113, true)
                end
            end
        )

        return {id = a113, item = item2, owned = ui2}
    end

    local function grouped()
        --[[
          name: grouped
          line: 375
          upvalues:
            v51 (copy, index: 1)
            data (copy, index: 2)
        ]]
        local v132 = {}

        for _, v134 in v51 do
            if const v135 = data.Get(v134) then
                v132[v135.rarity] = v132[v135.rarity] or {}
                table.insert(v132[v135.rarity], v134)
            end
        end

        local v136 = {}
        local values = table.clone(data.RARITIES)

        table.sort(
            values,
            function(left, right)
                --[[
                  line: 386
                ]]
                local rank = left.rank
                return right.rank < rank
            end
        )

        for _, rarity in values do
            if const ids = v132[rarity.id] then
                table.sort(
                    ids,
                    function(left, right)
                        --[[
                          line: 392
                          upvalues:
                            data (copy, index: 1)
                        ]]
                        return data.Get(left).name < data.Get(right).name
                    end
                )
                table.insert(v136, {rarity = rarity, ids = ids})
            end
        end

        return v136
    end

    local function buildTiles()
        --[[
          name: buildTiles
          line: 401
          upvalues:
            v110 (copy, index: 1)
            weaponIcon (copy, index: 2)
            data (copy, index: 3)
            crate (ref,  index: 4)
            v51 (copy, index: 5)
            grouped (copy, index: 6)
            makeTile (copy, index: 7)
            parent3 (copy, index: 8)
            a35 (copy, index: 9)
            ui5 (copy, index: 10)
        ]]
        local v147

        for _, v149 in v110 do
            weaponIcon.Set(v149.item.Art, nil)
            v149.item.Holder:Destroy()
        end

        table.clear(v110)
        local v150 = data.Odds(crate)
        table.clear(v51)
        v147 = if const v151 = data.Crate(crate) then v151.skins else {}

        for _, v153 in v147 do
            if data.Get(v153) then
                table.insert(v51, v153)
            end
        end

        local v154 = 0
        local parts = {}
        local v156 = v154

        for _, v158 in grouped() do
            local formattedText
            local rarity = v158.rarity
            local total = 0

            for _, v163 in v158.ids do
                v156 += 1
                total += v150[v163] or 0
                table.insert(v110, (makeTile(v163, v156, parent3, (v150[v163] or 0))))
            end

            local stringFormat = string.format
            local interpolatedValue = rarity.color:Lerp(Color3.new(1, 1, 1), 0.15)
            local formattedText2 = string.format("#%02X%02X%02X", math.floor((interpolatedValue.R * 255) + 0.5), math.floor((interpolatedValue.G * 255) + 0.5), (math.floor((interpolatedValue.B * 255) + 0.5)))
            local name = rarity.name
            local v168 = a35.Loc.T(name)
            local v169 = total * 100

            if not (math.abs(v169 - math.floor(v169 + 0.5)) < 0.05) then
                formattedText = string.format("%.1f%%", v169)
            else
                formattedText = string.format("%d%%", (math.floor(v169 + 0.5)))
            end

            table.insert(parts, stringFormat("<font color=\"%s\">%s %s</font>", formattedText2, v168, formattedText))
        end

        ui5.Text = table.concat(parts, "  ·  ") .. "\n" .. a35.Loc.T("Each open rolls a rarity first, then one of its skins evenly.")
    end

    local function paintStage()
        --[[
          name: paintStage
          line: 432
          upvalues:
            v52 (ref,  index: 1)
            data (copy, index: 2)
            skinStage (copy, index: 3)
            ui (copy, index: 4)
            SkinArt (copy, index: 5)
            crate (ref,  index: 6)
            colors (copy, index: 7)
            skins (copy, index: 8)
            a35 (copy, index: 9)
            ui2 (copy, index: 10)
            ui3 (copy, index: 11)
            weaponInfo (copy, index: 12)
            v47 (copy, index: 13)
            v89 (copy, index: 14)
            skinFx (copy, index: 15)
        ]]
        local height
        local v172
        local v173 = v52
        local v174 = v173 and data.Get(v173)
        if not v174 then
            return
        end

        local v175 = data.Rarity(v174.rarity)
        skinStage:SetColor(v175.color, v175.rank)

        for _, v177 in {skinStage.Chips, skinStage.Corner} do
            for _, child in v177:GetChildren() do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end
        end

        local compact = ui.Compact

        if compact then
            height = 26
        else
            height = 28
        end

        local textSize = compact and 14 or 15
        SkinArt.RarityPill(v174.rarity, {PadX = 12, LayoutOrder = 1, ZIndex = 8, Height = height, TextSize = textSize, Parent = skinStage.Chips})
        local pill = ui.Pill
        local v183 = data.Odds(crate)[v173] or 0
        local parent = pill(string.format("%.2f%%", v183 * 100), colors.Void, {Name = "Chance", PadX = 10, Transparency = 0.3, LayoutOrder = 2, ZIndex = 8, Height = height, TextSize = textSize, Parent = skinStage.Chips})
        ui.Stroke(colors.Stroke, 1, 0.82).Parent = parent

        if skins.Owns(v173) then
            ui.Pill(a35.Loc.T("OWNED"), colors.Success, {Name = "Owned", PadX = 12, Transparency = 0, ZIndex = 8, Height = height, TextSize = textSize, TextColor = colors.TextDark, Parent = skinStage.Corner})
        end

        ui2.Text = string.upper(v174.name)
        local stringFormat = string.format
        local v186 = weaponInfo.Name(v174.weapon)
        local v187 = a35.Loc.T(v186)
        local interpolatedValue = v175.color:Lerp(Color3.new(1, 1, 1), 0.15)
        local formattedText = string.format("#%02X%02X%02X", math.floor((interpolatedValue.R * 255) + 0.5), math.floor((interpolatedValue.G * 255) + 0.5), (math.floor((interpolatedValue.B * 255) + 0.5)))
        local name = v175.name
        ui3.Text = stringFormat(
            "%s  ·  <font color=\"%s\">%s</font>",
            v187,
            formattedText,
            v47(
                (string.gsub(
                    string.lower(name),
                    "(%a)([%w']*)",
                    function(capture: string, capture2: string)
                        --[[
                          line: 45
                        ]]
                        return string.upper(capture) .. capture2
                    end
                ))
            )
        )
        local instance = v89.Instance

        if v173 then
            if const v194 = skinFx() then
                local success, result = pcall(v194.Has, v173)
                v172 = success
                v172 = v172 and result == true
            else
                v172 = false
            end
        else
            v172 = false
        end

        instance.Visible = v172
    end

    local v197 = nil

    local function paint()
        --[[
          name: paint
          line: 463
          upvalues:
            crate (ref,  index: 1)
            v76 (ref,  index: 2)
            skins (copy, index: 3)
            v51 (copy, index: 4)
            v53 (ref,  index: 5)
            colors (copy, index: 6)
            a35 (copy, index: 7)
            ui (copy, index: 8)
            v69 (copy, index: 9)
            v68 (copy, index: 10)
            v54 (ref,  index: 11)
            v70 (copy, index: 12)
            a36 (copy, index: 13)
            v71 (copy, index: 14)
            v72 (copy, index: 15)
            v110 (copy, index: 16)
            v56 (ref,  index: 17)
            canBuyCrates (ref,  index: 18)
            v197 (ref,  index: 19)
        ]]
        if crate == "" or not v76 then
            return
        end

        local text2
        local v200
        local v201, v202 = skins.CrateState(crate)
        local canBuyCrates2 = not (v201 ~= "open") and skins.CanBuyCrates()
        local count = 0

        for _, v206 in v51 do
            if skins.Owns(v206) then
                count += 1
            end
        end

        v53 = 0 < #v51 and #v51 <= count
        local stringFormat = string.format
        local text = colors.Text
        local formattedText = stringFormat("<font color=\"%s\">%d / %d</font> OWNED  ·  %d SKINS", string.format("#%02X%02X%02X", math.floor((text.R * 255) + 0.5), math.floor((text.G * 255) + 0.5), (math.floor((text.B * 255) + 0.5))), count, #v51, #v51)
        local text3 = a35.Loc.T(formattedText)

        if not ui.Compact then
            local v211 = if canBuyCrates2 then a35.Loc.T("Same odds for tickets and Robux") .. "  ·  " .. a35.Loc.T("a duplicate refunds tickets") else a35.Loc.T("A duplicate refunds tickets")
            text3 ..= "\n" .. v211
        end

        v76.Line.Text = text3
        local v212 = skins.Tickets()
        local v213 = skins.CratePrice(crate)
        local v214 = v212 < v213
        v69.Set(v213)
        local style = v53 and "Dark" or "Primary"
        v68:SetStyle(style)
        local enabled = v54 and not v53
        v68:SetEnabled(enabled)

        if v53 then
            text2 = a35.Loc.T("ALL COLLECTED")
        else
            text2 = if v214 then string.format("%s  ·  %d / %d  ›", a35.Loc.T("GET TICKETS"), v212, v213) else a35.Loc.T("OPEN")
        end

        v68:SetText(text2)
        local frame = v69.Frame
        frame.Visible = not v214 and not v53

        if v202 then
            v200 = a35.Loc.T("OPENS IN") .. " " .. a36.fmtLeft(v202 - skins.Now())
            v200 = skins
        else
            v200 = a35.Loc.T("COMING SOON")
            v200 = skins
        end

        v70:SetText(v200)
        local v218 = v200.CrateProduct(crate, false)
        local v219 = v200.CrateProduct(crate, true)
        v71:SetText(a36.robuxText(v218, a36.mockPrice.single, ""))
        v72:SetText(a36.robuxText(v219, a36.mockPrice.triple, "3 ×  "))
        v71:SetEnabled(not a35.Economy.Pending(v218))
        v72:SetEnabled(not a35.Economy.Pending(v219))

        for _, v221 in v110 do
            v221.owned.Visible = v200.Owns(v221.id)
        end

        local v222 = v201 .. tostring(canBuyCrates2)

        if v222 ~= v56 or canBuyCrates2 ~= canBuyCrates then
            v56 = v222
            canBuyCrates = canBuyCrates2
            v197()
        end
    end

    local function layoutTiles(a224: number, a225: number)
        --[[
          name: layoutTiles
          line: 516
          upvalues:
            ui (copy, index: 1)
            v110 (copy, index: 2)
            ui4 (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            parent3 (copy, index: 5)
            ui5 (copy, index: 6)
        ]]
        local v226
        local textSize
        local compact = ui.Compact
        local v229 = math.max(1, #v110)
        local v230 = (a224 - 4) - 8 - 4

        if compact then
            v226 = 40
        else
            v226 = 36
        end

        local v231 = ((a225 - 4) - 12) - 12 - v226
        local v232 = compact and 150 or 140
        local v233 = 3
        local minValue = math.huge

        for index = 3, 5 do
            if v232 <= math.floor((v230 - ((index - 1) * 12)) / index) or index == 3 then
                local v236 = math.ceil(v229 / index) * index - v229

                if v236 < minValue then
                    minValue, v233 = v236, index
                end
            end
        end

        local ceilingValue = math.ceil(v229 / v233)
        local flooredValue = math.floor((v230 - ((v233 - 1) * 12)) / v233)
        local clampedValue = math.clamp(math.floor((v231 - ((ceilingValue - 1) * 12)) / ceilingValue), math.floor(flooredValue * 0.66), flooredValue)
        ui4.CellSize = udim2FromOffset(flooredValue, clampedValue)
        ui4.CellPadding = udim2FromOffset(12, 12)
        parent3.Size = UDim2.new(1, 0, 0, ceilingValue * clampedValue + ((ceilingValue - 1) * 12))

        if compact then
            textSize = 14
        else
            textSize = 13
        end

        ui5.TextSize = textSize
        ui5.Size = UDim2.new(1, 0, 0, v226)
        local v240 = 200 <= flooredValue

        for _, v242 in v110 do
            local item = v242.item
            item:Layout(flooredValue, clampedValue)
            local textSize2 = compact and 18 or v240 and 19 or 17
            local textSize3 = compact and 14 or v240 and 13 or 12
            item.Name.TextSize = textSize2
            item.Name.Position = UDim2.new(0, 12, 1, -(((textSize3 + 14) + textSize2) + 6))
            item.Name.Size = UDim2.new(1, -24, 0, textSize2 + 4)
            item.Sub.TextSize = textSize3
            item.Sub.Position = UDim2.new(0, 12, 1, -(textSize3 + 14))
            item.Sub.Size = UDim2.new(1, -24, 0, textSize3 + 2)
            item.Art.Size = UDim2.new(1, -28, 1, -(((textSize3 + textSize2) + 32) + 14))
            item.LevelText.TextSize = compact and 15 or 14
        end
    end

    v197 = function()
        --[[
          line: 561
          upvalues:
            crate (ref,  index: 1)
            v76 (ref,  index: 2)
            ui (copy, index: 3)
            win (copy, index: 4)
            skins (copy, index: 5)
            v68 (copy, index: 6)
            v70 (copy, index: 7)
            v71 (copy, index: 8)
            v72 (copy, index: 9)
            udim2FromOffset (copy, index: 10)
            v69 (copy, index: 11)
            v78 (ref,  index: 12)
            v77 (ref,  index: 13)
            SkinArt (copy, index: 14)
            data (copy, index: 15)
            parent (copy, index: 16)
            skinStage (copy, index: 17)
            ui2 (copy, index: 18)
            ui3 (copy, index: 19)
            v89 (copy, index: 20)
            parent2 (copy, index: 21)
            layoutTiles (copy, index: 22)
            paintHeader (copy, index: 23)
            ancestor (copy, index: 24)
        ]]
        if crate == "" or not v76 then
            return
        end

        local textSize
        local textSize2
        local textSize3
        local textSize4
        local clampedValue
        local v251
        local compact = ui.Compact
        local offset = win.Holder.Size.X.Offset
        local offset2 = win.Holder.Size.Y.Offset
        local v255 = offset - 44
        local v256 = offset2 - 80 - 32
        local v257 = skins.CrateState(crate) ~= "open"
        local visible = not v257 and skins.CanBuyCrates()
        local v259 = compact and 92 or 104
        local v260 = compact and 48 or 46
        local v261 = compact and 190 or 210
        local v262 = compact and 240 or 260
        local v263 = compact and 120 or 130
        local v264 = compact and 140 or 150
        v68.Instance.Visible = not v257
        v70.Instance.Visible = v257
        v71.Instance.Visible = visible
        v72.Instance.Visible = visible
        v68.Instance.Size = udim2FromOffset(v261, v260)
        v70.Instance.Size = udim2FromOffset(v262, v260)
        v71.Instance.Size = udim2FromOffset(v263, v260)
        v72.Instance.Size = udim2FromOffset(v264, v260)
        local label = v68.Label

        if compact then
            textSize = 18
            textSize = v69
        else
            textSize = 20
            textSize = v69
        end

        label.TextSize = textSize
        local label2 = textSize.Label

        if compact then
            textSize2 = 18
            textSize2 = v70
        else
            textSize2 = 20
            textSize2 = v70
        end

        label2.TextSize = textSize2
        local label3 = textSize2.Label

        if compact then
            textSize3 = 16
            textSize3 = v71
        else
            textSize3 = 18
            textSize3 = v71
        end

        label3.TextSize = textSize3
        local label4 = textSize3.Label

        if compact then
            textSize4 = 16
            textSize4 = v72
        else
            textSize4 = 17
            textSize4 = v72
        end

        label4.TextSize = textSize4
        textSize4.Label.TextSize = compact and 16 or 17
        local v269 = if v257 then v262 else v261
        local v270 = not visible and 0 or (v263 + 10) + 10 + v264
        local v271 = v269 + v270
        v76.Frame.Position = udim2FromOffset(0, 0)
        v76.Frame.Size = UDim2.new(0, v255, 0, v259)
        v76:Layout(v255, compact, v271)
        v76.Buttons.Size = udim2FromOffset(v271, v260)
        local line = v76.Line
        local udim2FromOffset2 = UDim2.fromOffset
        local offset3 = v76.Line.Size.X.Offset
        local v275 = compact and 20 or 42
        line.Size = udim2FromOffset2(offset3, v275)
        local size = compact and 64 or 76
        local v277 = crate .. ":" .. size .. ":" .. tostring(v257)

        if v277 ~= v78 then
            v78 = v277

            if v77 then
                v77.Frame:Destroy()
            end

            local v278 = skins.CrateLook(crate)
            v77 = SkinArt.Crate({ZIndex = 2, Crate = data.Crate(crate), Accent = v278.accent, Mystery = v257, Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v76.Emblem})
        end

        local v279 = compact and 10 or 14
        local v280 = v259 + v279
        local v281 = math.max(200, v256 - v280)

        if compact then
            clampedValue = 340
        else
            clampedValue = math.clamp(math.floor(v255 * 0.34), 400, 480)
        end

        parent.Position = udim2FromOffset(0, v280)
        parent.Size = udim2FromOffset(clampedValue, v281)
        local v282 = compact and 12 or 16
        local v283 = compact and 32 or 46
        local v284 = clampedValue - v282 * 2
        local v285 = math.max(120, ((((v281 - v282) - 10) - v283) - 20) - v282)
        skinStage.Frame.Position = udim2FromOffset(v282, v282)

        if compact then
            v251 = 26
        else
            v251 = 28
        end

        skinStage:Layout(v284, v285, v251)
        local v286 = v282 + v285 + 10
        ui2.Position = udim2FromOffset(v282, v286)
        ui2.Size = udim2FromOffset(v284, v283)
        ui2.TextSize = compact and 28 or 40
        ui3.Position = udim2FromOffset(v282, v286 + v283)
        ui3.Size = udim2FromOffset(v284, 20)
        ui3.TextSize = compact and 14 or 15
        local v287 = compact and 190 or 200
        local v288 = compact and 48 or 46
        skinStage.Foot.Size = udim2FromOffset(v287, v288)
        v89.Instance.Size = udim2FromOffset(v287, v288)
        v89.Label.TextSize = compact and 15 or 16
        local v289 = compact and 14 or 20
        local v290 = clampedValue + v289
        local v291 = math.max(200, v255 - v290)
        parent2.Position = udim2FromOffset(v290, v280)
        parent2.Size = udim2FromOffset(v291, v281)
        layoutTiles(v291, v281)
        paintHeader(ancestor.Visible)
    end

    v111 = function(target, a293)
        --[[
          line: 644
          upvalues:
            data (copy, index: 1)
            v51 (copy, index: 2)
            v52 (ref,  index: 3)
            v110 (copy, index: 4)
            stopFx (copy, index: 5)
            skinStage (copy, index: 6)
            paintStage (copy, index: 7)
            a35 (copy, index: 8)
        ]]
        local v294 = data.Get(target)

        if not v294 or not table.find(v51, target) then
            return false
        end

        local v295 = target ~= v52
        v52 = target

        for _, v297 in v110 do
            v297.item:SetSelected(v297.id == target)
        end

        if v295 then
            stopFx()
            skinStage:Show(v294.weapon, target)
            paintStage()

            if not a293 then
                a35.Sounds.Play("Click")
            end
        end

        return true
    end

    local v298 = {
        Shown = (function()
            --[[
              name: Shown
              line: 667
              upvalues:
                ancestor (copy, index: 1)
            ]]
            return ancestor.Visible
        end),
        CrateId = (function()
            --[[
              name: CrateId
              line: 670
              upvalues:
                crate (ref, index: 1)
            ]]
            return crate
        end)
    }

    function v298.Show(a299, target)
        --[[
          name: Show
          line: 673
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            ancestor (copy, index: 3)
            crate (ref,  index: 4)
            v76 (ref,  index: 5)
            v52 (ref,  index: 6)
            v56 (ref,  index: 7)
            canBuyCrates (ref,  index: 8)
            stopFx (copy, index: 9)
            skinStage (copy, index: 10)
            buildBanner (copy, index: 11)
            buildTiles (copy, index: 12)
            paintHeader (copy, index: 13)
            v197 (ref,  index: 14)
            paint (copy, index: 15)
            weaponIcon (copy, index: 16)
            v51 (copy, index: 17)
            v110 (copy, index: 18)
            v111 (ref,  index: 19)
            a35 (copy, index: 20)
            ui (copy, index: 21)
            theme (copy, index: 22)
            parent (copy, index: 23)
            parent2 (copy, index: 24)
            guiService (copy, index: 25)
            v298 (copy, index: 26)
        ]]
        local v301 = data.Crate(a299)

        if not v301 or #v301.skins == 0 or data.CrateWithdrawn(a299) or skins.CrateState(a299) == "off" then
            return false
        end

        local v302
        local visible = ancestor.Visible

        if a299 ~= crate or not v76 then
            crate = a299
            v52 = nil
            v56 = ""
            canBuyCrates = nil
            stopFx()
            skinStage:Clear()
            buildBanner()
            buildTiles()
        end

        ancestor.Visible = true
        paintHeader(true)
        v197()
        paint()
        weaponIcon.PreloadSkins(v51)

        if target and table.find(v51, target) then
            v302 = target
        else
            v302 = v52 or (if v110[1] then v110[1].id else nil)
        end

        if not visible then
            v52 = nil
        end

        if v302 then
            v111(v302, true)
        end

        if not visible then
            a35.Sounds.Play("Open")
            ui.SlideIn(v76.Frame, Vector2.new(28, 0), theme.Tween.Smooth, v76.Frame.Position)
            ui.SlideIn(parent, Vector2.new(28, 0), theme.Tween.Smooth, parent.Position)
            ui.SlideIn(parent2, Vector2.new(28, 0), theme.Tween.Smooth, parent2.Position)

            for v304, v305 in v110 do
                v305.item.Scale.Scale = 0.94
                local v306 = {Scale = 1}
                ui.Tween(v305.item.Scale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, (math.min((v304 - 1) * 0.03, 0.3))), v306)
            end

            parent2.CanvasPosition = Vector2.zero
        end

        if ui.Gamepad then
            task.defer(
                function()
                    --[[
                      line: 713
                      upvalues:
                        ancestor (copy, index: 1)
                        guiService (copy, index: 2)
                        v298 (copy, index: 3)
                    ]]
                    if ancestor.Visible then
                        guiService.SelectedObject = v298.DefaultSelect()
                    end
                end
            )
        end

        return true
    end

    function v298.Hide()
        --[[
          name: Hide
          line: 721
          upvalues:
            ancestor (copy, index: 1)
            stopFx (copy, index: 2)
            skinStage (copy, index: 3)
            v52 (ref,  index: 4)
            makeBack (copy, index: 5)
            v59 (ref,  index: 6)
            win (copy, index: 7)
            position (copy, index: 8)
            position2 (copy, index: 9)
            guiService (copy, index: 10)
        ]]
        if not ancestor.Visible then
            return
        end

        ancestor.Visible = false
        stopFx()
        skinStage:Clear()
        v52 = nil
        makeBack()
        v59.Visible = false
        win.Title.Position = position + UDim2.fromOffset(0, 0)
        win.Subtitle.Position = position2 + UDim2.fromOffset(0, 0)
        local selectedObject = guiService.SelectedObject

        if selectedObject and (selectedObject:IsDescendantOf(ancestor) or v59 and selectedObject == v59) then
            guiService.SelectedObject = nil
        end
    end

    function v298.Select(a308)
        --[[
          name: Select
          line: 735
          upvalues:
            ancestor (copy, index: 1)
            v111 (ref,  index: 2)
        ]]
        if not ancestor.Visible then
            return false
        end

        return v111(a308, true)
    end

    function v298.PlayEffect()
        --[[
          name: PlayEffect
          line: 741
          upvalues:
            ancestor (copy, index: 1)
            playFx (copy, index: 2)
        ]]
        return ancestor.Visible and playFx()
    end

    function v298.Layout()
        --[[
          name: Layout
          line: 744
          upvalues:
            ancestor (copy, index: 1)
            v197 (ref,  index: 2)
            paintStage (copy, index: 3)
        ]]
        if ancestor.Visible then
            v197()
            paintStage()
        end
    end

    function v298.Paint()
        --[[
          name: Paint
          line: 750
          upvalues:
            ancestor (copy, index: 1)
            paint (copy, index: 2)
            paintStage (copy, index: 3)
        ]]
        if ancestor.Visible then
            paint()
            paintStage()
        end
    end

    function v298.Tick()
        --[[
          name: Tick
          line: 757
          upvalues:
            ancestor (copy, index: 1)
            data (copy, index: 2)
            crate (ref,  index: 3)
            skins (copy, index: 4)
            paint (copy, index: 5)
        ]]
        if not ancestor.Visible then
            return true
        end

        if data.CrateWithdrawn(crate) or skins.CrateState(crate) == "off" then
            return false
        end

        paint()

        return true
    end

    function v298.SetOpenEnabled(openEnabled)
        --[[
          name: SetOpenEnabled
          line: 767
          upvalues:
            v54 (ref,  index: 1)
            v68 (copy, index: 2)
            v53 (ref,  index: 3)
        ]]
        v54 = openEnabled
        local enabled = openEnabled and not v53
        v68:SetEnabled(enabled)
    end

    function v298.OpenButton()
        --[[
          name: OpenButton
          line: 771
          upvalues:
            ancestor (copy, index: 1)
            v68 (copy, index: 2)
        ]]
        if not ancestor.Visible then
            return nil
        end

        if v68.Instance.Visible then
            return v68.Instance
        end

        return nil
    end

    function v298.DefaultSelect()
        --[[
          name: DefaultSelect
          line: 777
          upvalues:
            v68 (copy, index: 1)
            v53 (ref,  index: 2)
            v110 (copy, index: 3)
            v52 (ref,  index: 4)
            v59 (ref,  index: 5)
        ]]
        if v68.Instance.Visible and not v53 then
            return v68.Instance
        end

        for _, v312 in v110 do
            if v312.id == v52 then
                return v312.item.Holder
            end
        end

        if v110[1] then
            return v110[1].item.Holder
        end

        return v59
    end

    function v298.State()
        --[[
          name: State
          line: 788
          upvalues:
            v110 (copy, index: 1)
            v52 (ref,  index: 2)
            skinStage (copy, index: 3)
            ancestor (copy, index: 4)
            crate (ref,  index: 5)
            v76 (ref,  index: 6)
            v68 (copy, index: 7)
            v70 (copy, index: 8)
            v71 (copy, index: 9)
            v72 (copy, index: 10)
            skinFx (copy, index: 11)
            v89 (copy, index: 12)
            ui4 (copy, index: 13)
            win (copy, index: 14)
        ]]
        local v313
        local parts = {}

        for _, v316 in v110 do
            local stringFormat = string.format
            local id = v316.id
            local text = v316.item.LevelText.Text
            local v320 = v316.owned.Visible and " owned" or ""
            local v321 = v316.id ~= v52 and "" or " *"
            table.insert(parts, stringFormat("%s %s%s%s", id, text, v320, v321))
        end

        local v322 = skinStage:Model()
        local v323 = {shown = ancestor.Visible, crate = crate, selected = v52 or false}
        local model = v322 ~= nil
        v323.model = model
        v323.tiles = table.concat(parts, " | ")
        v323.line = not v76 and "" or v76.Line.Text

        if v68.Instance.Visible then
            v313 = v68.Label.Text
        else
            v313 = if v70.Instance.Visible then v70.Label.Text else false
        end

        v323.open = v313
        v323.robux = if v71.Instance.Visible then v71.Label.Text .. " / " .. v72.Label.Text else false
        local fxModule = skinFx() ~= nil
        v323.fxModule = fxModule
        v323.fx = v89.Instance.Visible
        v323.stage = string.format("%dx%d", skinStage.Frame.Size.X.Offset, skinStage.Frame.Size.Y.Offset)
        v323.cell = string.format("%dx%d", ui4.CellSize.X.Offset, ui4.CellSize.Y.Offset)
        v323.window = string.format("%dx%d", win.Holder.Size.X.Offset, win.Holder.Size.Y.Offset)

        return v323
    end

    ui.TouchChanged:Connect(
        function()
            --[[
              line: 810
              upvalues:
                ancestor (copy, index: 1)
                paintHeader (copy, index: 2)
            ]]
            if ancestor.Visible then
                paintHeader(true)
            end
        end
    )

    return v298
end

return v6