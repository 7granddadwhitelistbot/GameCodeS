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
    local enabled = true
    local canBuyCrate = nil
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
                skins (copy, index: 2)
                a36 (copy, index: 3)
                v68 (copy, index: 4)
                v53 (ref,  index: 5)
                a35 (copy, index: 6)
                ui (copy, index: 7)
            ]]
            if crate ~= "" and 0 < skins.FreeOpens(crate) then
                a36.openCrate(crate, v68.Instance)
                return
            end

            if crate == "" or v53 or skins.RobuxOnly(crate) then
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
              line: 202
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
              line: 207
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
          line: 217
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
                  line: 239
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
          line: 261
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
                      line: 270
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
          line: 282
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
              line: 298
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
          line: 344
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
                  line: 367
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
                  line: 371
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
          line: 380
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
                  line: 391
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
                          line: 397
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
          line: 406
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
          line: 437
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
          line: 468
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
            enabled (ref,  index: 11)
            v47 (copy, index: 12)
            v70 (copy, index: 13)
            a36 (copy, index: 14)
            v71 (copy, index: 15)
            v72 (copy, index: 16)
            v110 (copy, index: 17)
            v56 (ref,  index: 18)
            canBuyCrate (ref,  index: 19)
            v197 (ref,  index: 20)
        ]]
        if crate == "" or not v76 then
            return
        end

        local text
        local v200, v201 = skins.CrateState(crate)
        local canBuyCrate2 = not (v200 ~= "open") and skins.CanBuyCrate(crate)
        local count = 0

        for _, v205 in v51 do
            if skins.Owns(v205) then
                count += 1
            end
        end

        v53 = 0 < #v51 and #v51 <= count
        local stringFormat = string.format
        local v207 = colors.Text
        local formattedText = stringFormat("<font color=\"%s\">%d / %d</font> OWNED  ·  %d SKINS", string.format("#%02X%02X%02X", math.floor((v207.R * 255) + 0.5), math.floor((v207.G * 255) + 0.5), (math.floor((v207.B * 255) + 0.5))), count, #v51, #v51)
        local text3 = a35.Loc.T(formattedText)
        local v210 = skins.FreeOpens(crate)
        local v211 = 0 < v210
        local v212 = skins.RobuxOnly(crate) and not v211

        if not ui.Compact and not v211 then
            local v213

            if v212 then
                v213 = a35.Loc.T("Robux only") .. "  ·  " .. a35.Loc.T("a duplicate refunds tickets")
            else
                v213 = if canBuyCrate2 then a35.Loc.T("Same odds for tickets and Robux") .. "  ·  " .. a35.Loc.T("a duplicate refunds tickets") else a35.Loc.T("A duplicate refunds tickets")
            end

            text3 ..= "\n" .. v213
        end

        v76.Line.Text = text3
        local v214 = skins.Tickets()
        v207 = skins.CratePrice(crate)
        local v215 = v214 < v207
        v69.Set(v207)
        local style = v53 and "Dark" or "Primary"
        v68:SetStyle(style)
        local enabled2 = enabled and not v53
        v68:SetEnabled(enabled2)

        if v53 then
            text = a35.Loc.T("ALL COLLECTED")
        else
            text = if v215 then string.format("%s  ·  %d / %d  ›", a35.Loc.T("GET TICKETS"), v214, v207) else a35.Loc.T("OPEN")
        end

        v68:SetText(text)
        local frame = v69.Frame
        frame.Visible = not v215 and not v53

        if v211 then
            v68:SetStyle("Success")
            v68:SetEnabled(enabled)
            v68:SetText(string.format("%s  ·  %d %s", a35.Loc.T("OPEN"), v210, v47("FREE")))
            v69.Frame.Visible = false
        end

        local text2 = if v201 then a35.Loc.T("OPENS IN") .. " " .. a36.fmtLeft(v201 - skins.Now()) else a35.Loc.T("COMING SOON")
        v70:SetText(text2)
        local v220 = skins.CrateProduct(crate, false)
        local v221 = skins.CrateProduct(crate, true)
        local v222 = if v212 and a36.mockPriceSignature then a36.mockPriceSignature else a36.mockPrice
        local robuxText = a36.robuxText
        local single = v222.single
        local v225 = not v212 and "" or a35.Loc.T("OPEN") .. "  ·  "
        v71:SetText(robuxText(v220, single, v225))
        v72:SetText(a36.robuxText(v221, v222.triple, "3 ×  "))
        v71:SetEnabled(not a35.Economy.Pending(v220))
        v72:SetEnabled(not a35.Economy.Pending(v221))

        for _, v227 in v110 do
            v227.owned.Visible = skins.Owns(v227.id)
        end

        local v228 = v200 .. tostring(canBuyCrate2) .. tostring(v212)

        if v228 ~= v56 or canBuyCrate2 ~= canBuyCrate then
            v56 = v228
            canBuyCrate = canBuyCrate2
            v197()
        end
    end

    local function layoutTiles(a230: number, a231: number)
        --[[
          name: layoutTiles
          line: 534
          upvalues:
            ui (copy, index: 1)
            v110 (copy, index: 2)
            ui4 (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            parent3 (copy, index: 5)
            ui5 (copy, index: 6)
        ]]
        local v232
        local textSize
        local compact = ui.Compact
        local v235 = math.max(1, #v110)
        local v236 = (a230 - 4) - 8 - 4

        if compact then
            v232 = 40
        else
            v232 = 36
        end

        local v237 = ((a231 - 4) - 12) - 12 - v232
        local v238 = compact and 150 or 140
        local v239 = 3
        local minValue = math.huge

        for index = 3, 5 do
            if v238 <= math.floor((v236 - ((index - 1) * 12)) / index) or index == 3 then
                local v242 = math.ceil(v235 / index) * index - v235

                if v242 < minValue then
                    minValue, v239 = v242, index
                end
            end
        end

        local ceilingValue = math.ceil(v235 / v239)
        local flooredValue = math.floor((v236 - ((v239 - 1) * 12)) / v239)
        local clampedValue = math.clamp(math.floor((v237 - ((ceilingValue - 1) * 12)) / ceilingValue), math.floor(flooredValue * 0.66), flooredValue)
        ui4.CellSize = udim2FromOffset(flooredValue, clampedValue)
        ui4.CellPadding = udim2FromOffset(12, 12)
        parent3.Size = UDim2.new(1, 0, 0, ceilingValue * clampedValue + ((ceilingValue - 1) * 12))

        if compact then
            textSize = 14
        else
            textSize = 13
        end

        ui5.TextSize = textSize
        ui5.Size = UDim2.new(1, 0, 0, v232)
        local v246 = 200 <= flooredValue

        for _, v248 in v110 do
            local item = v248.item
            item:Layout(flooredValue, clampedValue)
            local textSize2 = compact and 18 or v246 and 19 or 17
            local textSize3 = compact and 14 or v246 and 13 or 12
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
          line: 579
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

        local v252
        local textSize
        local textSize2
        local textSize3
        local v256
        local clampedValue
        local v258
        local compact = ui.Compact
        local offset = win.Holder.Size.X.Offset
        local offset2 = win.Holder.Size.Y.Offset
        local v262 = offset - 44
        local v263 = offset2 - 80 - 32
        local v264 = skins.CrateState(crate) ~= "open"
        local visible = not v264 and skins.CanBuyCrate(crate)
        local v266 = skins.RobuxOnly(crate) and skins.FreeOpens(crate) <= 0
        local v267 = compact and 92 or 104
        local v268 = compact and 48 or 46
        local v269 = compact and 190 or 210
        local v270 = compact and 240 or 260

        if v266 then
            v252 = v269
        else
            v252 = compact and 120 or 130
        end

        local v271 = compact and 140 or 150
        v68.Instance.Visible = not v264 and not v266
        v70.Instance.Visible = v264
        v71.Instance.Visible = visible
        v72.Instance.Visible = visible
        v68.Instance.Size = udim2FromOffset(v269, v268)
        v70.Instance.Size = udim2FromOffset(v270, v268)
        v71.Instance.Size = udim2FromOffset(v252, v268)
        v72.Instance.Size = udim2FromOffset(v271, v268)
        v68.Label.TextSize = compact and 18 or 20
        local label = v69.Label

        if compact then
            textSize = 18
            textSize = v70
        else
            textSize = 20
            textSize = v70
        end

        label.TextSize = textSize
        local label2 = textSize.Label

        if compact then
            textSize2 = 16
            textSize2 = v71
        else
            textSize2 = 18
            textSize2 = v71
        end

        label2.TextSize = textSize2
        local label3 = textSize2.Label

        if compact then
            textSize3 = 16
            textSize3 = v72
        else
            textSize3 = 17
            textSize3 = v72
        end

        label3.TextSize = textSize3
        textSize3.Label.TextSize = compact and 16 or 17

        if v264 then
            v256 = v270
        else
            v256 = v266 and 0 or v269 + 10
        end

        local v275 = not visible and 0 or v252 + 10 + v271
        local v276 = v256 + v275
        v76.Frame.Position = udim2FromOffset(0, 0)
        v76.Frame.Size = UDim2.new(0, v262, 0, v267)
        v76:Layout(v262, compact, v276)
        v76.Buttons.Size = udim2FromOffset(v276, v268)
        local line = v76.Line
        local udim2FromOffset2 = UDim2.fromOffset
        local offset3 = v76.Line.Size.X.Offset
        local v280 = compact and 20 or 42
        line.Size = udim2FromOffset2(offset3, v280)
        local size = compact and 64 or 76
        local v282 = crate .. ":" .. size .. ":" .. tostring(v264)

        if v282 ~= v78 then
            v78 = v282

            if v77 then
                v77.Frame:Destroy()
            end

            local v283 = skins.CrateLook(crate)
            v77 = SkinArt.Crate({ZIndex = 2, Crate = data.Crate(crate), Accent = v283.accent, Mystery = v264, Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v76.Emblem})
        end

        local v284 = compact and 10 or 14
        local v285 = v267 + v284
        local v286 = math.max(200, v263 - v285)

        if compact then
            clampedValue = 340
        else
            clampedValue = math.clamp(math.floor(v262 * 0.34), 400, 480)
        end

        parent.Position = udim2FromOffset(0, v285)
        parent.Size = udim2FromOffset(clampedValue, v286)
        local v287 = compact and 12 or 16
        local v288 = compact and 32 or 46
        local v289 = clampedValue - v287 * 2
        local v290 = math.max(120, ((((v286 - v287) - 10) - v288) - 20) - v287)
        skinStage.Frame.Position = udim2FromOffset(v287, v287)

        if compact then
            v258 = 26
        else
            v258 = 28
        end

        skinStage:Layout(v289, v290, v258)
        local v291 = v287 + v290 + 10
        ui2.Position = udim2FromOffset(v287, v291)
        ui2.Size = udim2FromOffset(v289, v288)
        ui2.TextSize = compact and 28 or 40
        ui3.Position = udim2FromOffset(v287, v291 + v288)
        ui3.Size = udim2FromOffset(v289, 20)
        ui3.TextSize = compact and 14 or 15
        local v292 = compact and 190 or 200
        local v293 = compact and 48 or 46
        skinStage.Foot.Size = udim2FromOffset(v292, v293)
        v89.Instance.Size = udim2FromOffset(v292, v293)
        v89.Label.TextSize = compact and 15 or 16
        local v294 = compact and 14 or 20
        local v295 = clampedValue + v294
        local v296 = math.max(200, v262 - v295)
        parent2.Position = udim2FromOffset(v295, v285)
        parent2.Size = udim2FromOffset(v296, v286)
        layoutTiles(v296, v286)
        paintHeader(ancestor.Visible)
    end

    v111 = function(target, a298)
        --[[
          line: 663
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
        local v299 = data.Get(target)

        if not v299 or not table.find(v51, target) then
            return false
        end

        local v300 = target ~= v52
        v52 = target

        for _, v302 in v110 do
            v302.item:SetSelected(v302.id == target)
        end

        if v300 then
            stopFx()
            skinStage:Show(v299.weapon, target)
            paintStage()

            if not a298 then
                a35.Sounds.Play("Click")
            end
        end

        return true
    end

    local v303 = {
        Shown = (function()
            --[[
              name: Shown
              line: 686
              upvalues:
                ancestor (copy, index: 1)
            ]]
            return ancestor.Visible
        end),
        CrateId = (function()
            --[[
              name: CrateId
              line: 689
              upvalues:
                crate (ref, index: 1)
            ]]
            return crate
        end)
    }

    function v303.Show(a304, target)
        --[[
          name: Show
          line: 692
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            ancestor (copy, index: 3)
            crate (ref,  index: 4)
            v76 (ref,  index: 5)
            v52 (ref,  index: 6)
            v56 (ref,  index: 7)
            canBuyCrate (ref,  index: 8)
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
            v303 (copy, index: 26)
        ]]
        local v306 = data.Crate(a304)

        if not v306 or #v306.skins == 0 or skins.CrateWithdrawn(a304) or skins.CrateState(a304) == "off" then
            return false
        end

        local v307
        local visible = ancestor.Visible

        if a304 ~= crate or not v76 then
            crate = a304
            v52 = nil
            v56 = ""
            canBuyCrate = nil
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
            v307 = target
        else
            v307 = v52 or (if v110[1] then v110[1].id else nil)
        end

        if not visible then
            v52 = nil
        end

        if v307 then
            v111(v307, true)
        end

        if not visible then
            a35.Sounds.Play("Open")
            ui.SlideIn(v76.Frame, Vector2.new(28, 0), theme.Tween.Smooth, v76.Frame.Position)
            ui.SlideIn(parent, Vector2.new(28, 0), theme.Tween.Smooth, parent.Position)
            ui.SlideIn(parent2, Vector2.new(28, 0), theme.Tween.Smooth, parent2.Position)

            for v309, v310 in v110 do
                v310.item.Scale.Scale = 0.94
                local v311 = {Scale = 1}
                ui.Tween(v310.item.Scale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, (math.min((v309 - 1) * 0.03, 0.3))), v311)
            end

            parent2.CanvasPosition = Vector2.zero
        end

        if ui.Gamepad then
            task.defer(
                function()
                    --[[
                      line: 732
                      upvalues:
                        ancestor (copy, index: 1)
                        guiService (copy, index: 2)
                        v303 (copy, index: 3)
                    ]]
                    if ancestor.Visible then
                        guiService.SelectedObject = v303.DefaultSelect()
                    end
                end
            )
        end

        return true
    end

    function v303.Hide()
        --[[
          name: Hide
          line: 740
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

    function v303.Select(a313)
        --[[
          name: Select
          line: 754
          upvalues:
            ancestor (copy, index: 1)
            v111 (ref,  index: 2)
        ]]
        if not ancestor.Visible then
            return false
        end

        return v111(a313, true)
    end

    function v303.PlayEffect()
        --[[
          name: PlayEffect
          line: 760
          upvalues:
            ancestor (copy, index: 1)
            playFx (copy, index: 2)
        ]]
        return ancestor.Visible and playFx()
    end

    function v303.Layout()
        --[[
          name: Layout
          line: 763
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

    function v303.Paint()
        --[[
          name: Paint
          line: 769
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

    function v303.Tick()
        --[[
          name: Tick
          line: 776
          upvalues:
            ancestor (copy, index: 1)
            skins (copy, index: 2)
            crate (ref,  index: 3)
            paint (copy, index: 4)
        ]]
        if not ancestor.Visible then
            return true
        end

        if skins.CrateWithdrawn(crate) or skins.CrateState(crate) == "off" then
            return false
        end

        paint()

        return true
    end

    function v303.SetOpenEnabled(openEnabled)
        --[[
          name: SetOpenEnabled
          line: 786
          upvalues:
            enabled (ref,  index: 1)
            v68 (copy, index: 2)
            v53 (ref,  index: 3)
        ]]
        enabled = openEnabled
        local enabled2 = openEnabled and not v53
        v68:SetEnabled(enabled2)
    end

    function v303.OpenButton()
        --[[
          name: OpenButton
          line: 790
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

    function v303.DefaultSelect()
        --[[
          name: DefaultSelect
          line: 796
          upvalues:
            v68 (copy, index: 1)
            v53 (ref,  index: 2)
            v71 (copy, index: 3)
            skins (copy, index: 4)
            crate (ref,  index: 5)
            v110 (copy, index: 6)
            v52 (ref,  index: 7)
            v59 (ref,  index: 8)
        ]]
        if v68.Instance.Visible and not v53 then
            return v68.Instance
        end

        if v71.Instance.Visible and skins.RobuxOnly(crate) then
            return v71.Instance
        end

        for _, v317 in v110 do
            if v317.id == v52 then
                return v317.item.Holder
            end
        end

        if v110[1] then
            return v110[1].item.Holder
        end

        return v59
    end

    function v303.State()
        --[[
          name: State
          line: 810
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
        local v318
        local parts = {}

        for _, v321 in v110 do
            local stringFormat = string.format
            local id = v321.id
            local text = v321.item.LevelText.Text
            local v325 = v321.owned.Visible and " owned" or ""
            local v326 = v321.id ~= v52 and "" or " *"
            table.insert(parts, stringFormat("%s %s%s%s", id, text, v325, v326))
        end

        local v327 = skinStage:Model()
        local v328 = {shown = ancestor.Visible, crate = crate, selected = v52 or false}
        local model = v327 ~= nil
        v328.model = model
        v328.tiles = table.concat(parts, " | ")
        v328.line = not v76 and "" or v76.Line.Text

        if v68.Instance.Visible then
            v318 = v68.Label.Text
        else
            v318 = if v70.Instance.Visible then v70.Label.Text else false
        end

        v328.open = v318
        v328.robux = if v71.Instance.Visible then v71.Label.Text .. " / " .. v72.Label.Text else false
        local fxModule = skinFx() ~= nil
        v328.fxModule = fxModule
        v328.fx = v89.Instance.Visible
        v328.stage = string.format("%dx%d", skinStage.Frame.Size.X.Offset, skinStage.Frame.Size.Y.Offset)
        v328.cell = string.format("%dx%d", ui4.CellSize.X.Offset, ui4.CellSize.Y.Offset)
        v328.window = string.format("%dx%d", win.Holder.Size.X.Offset, win.Holder.Size.Y.Offset)

        return v328
    end

    ui.TouchChanged:Connect(
        function()
            --[[
              line: 832
              upvalues:
                ancestor (copy, index: 1)
                paintHeader (copy, index: 2)
            ]]
            if ancestor.Visible then
                paintHeader(true)
            end
        end
    )

    return v303
end

return v6