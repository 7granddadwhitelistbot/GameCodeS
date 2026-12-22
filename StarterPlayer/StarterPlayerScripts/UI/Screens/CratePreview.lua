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
    local v73 = a36.saveBadge(v72)

    for _, v75 in {v71, v72} do
        v75.Instance.SelectionImageObject = a36.selectionLook
        v75.Label.AutoLocalize = false
        v75.Label.RichText = true
    end

    v68.Activated:Connect(
        function()
            --[[
              line: 182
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
              line: 203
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
              line: 208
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

    local v76 = {v68, v70, v71, v72}
    local v77 = nil
    local v78 = nil
    local v79 = ""

    local function buildBanner()
        --[[
          name: buildBanner
          line: 218
          upvalues:
            skins (copy, index: 1)
            crate (ref,  index: 2)
            v76 (copy, index: 3)
            v77 (ref,  index: 4)
            v78 (ref,  index: 5)
            v79 (ref,  index: 6)
            Cards (copy, index: 7)
            ancestor (copy, index: 8)
        ]]
        local v81 = skins.CrateLook(crate)

        for _, v83 in v76 do
            v83.Instance.Parent = nil
        end

        if v77 then
            v77.Frame:Destroy()
        end

        v78 = nil
        v79 = ""
        v77 = Cards.Banner({Name = "CrateBanner", Line = "", Parent = ancestor, Accent = v81.accent, Title = v81.name})
        v77.Title.AutoLocalize = false
        v77.Line.AutoLocalize = false

        for _, v85 in v76 do
            v85.Instance.Parent = v77.Buttons
        end
    end

    local parent = ui.Panel({Name = "StagePanel", BackgroundTransparency = 0.06, Size = udim2FromOffset(420, 480), Radius = UDim.new(0, 14), Parent = ancestor})
    local skinStage = SkinStage.new(
        {
            Parent = parent,
            IsShown = (function()
                --[[
                  name: IsShown
                  line: 240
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
    local v90 = ui.Button({Name = "PreviewEffect", Text = "PREVIEW EFFECT", TextSize = 16, Style = "Dark", Radius = 10, Visible = false, ZIndex = 8, Size = udim2FromOffset(200, 46), AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1), Parent = skinStage.Foot})
    v90.Instance.SelectionImageObject = a36.selectionLook
    local v91 = nil

    local function stopFx()
        --[[
          name: stopFx
          line: 262
          upvalues:
            v91 (ref, index: 1)
        ]]
        local v93 = v91
        v91 = nil

        if v93 == nil then
            return
        end

        if type(v93) == "function" then
            pcall(v93)
            return
        end

        if typeof(v93) == "Instance" then
            pcall(
                function()
                    --[[
                      line: 271
                      upvalues:
                        v93 (copy, index: 1)
                    ]]
                    v93:Destroy()
                end
            )
            return
        end

        if type(v93) == "table" then
            for _, v95 in {"Stop", "Destroy", "Cancel"} do
                if type(v93[v95]) == "function" then
                    pcall(v93[v95], v93)
                    return
                end
            end
        end
    end

    local function playFx()
        --[[
          name: playFx
          line: 283
          upvalues:
            v52 (ref,  index: 1)
            skinFx (copy, index: 2)
            skinStage (copy, index: 3)
            stopFx (copy, index: 4)
            a35 (copy, index: 5)
        ]]
        local v97 = v52
        local v98 = skinFx()
        local v99 = skinStage:Model()

        if v97 and v98 and v99 then
            local v100

            if v97 then
                if const v101 = skinFx() then
                    local success, result = pcall(v101.Has, v97)
                    v100 = success
                    v100 = v100 and result == true
                else
                    v100 = false
                end
            else
                v100 = false
            end

            if v100 then
                stopFx()
                local SkinFxShowcase = require(script.Parent.Parent:WaitForChild("SkinFxShowcase"))
                local success, result = pcall(SkinFxShowcase.Open, a35, v97)
                if not success then
                    warn("[CratePreview] SkinFxShowcase failed: " .. tostring(result))
                end

                return success
            end
        end

        return false
    end

    v90.Activated:Connect(
        function()
            --[[
              line: 299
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
    local v111 = {}
    local v112 = nil

    local function makeTile(a114, layoutOrder: number, parent, a117)
        --[[
          name: makeTile
          line: 345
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
            v112 (ref,  index: 12)
            ancestor (copy, index: 13)
        ]]
        local v118 = data.Get(a114)
        local v119 = data.Rarity(v118.rarity)
        local item = Cards.Item
        local v121 = {Name = a114, Parent = parent, Color = v119.color, LayoutOrder = layoutOrder}
        local name = v118.name
        v121.Text = string.gsub(
            string.lower(name),
            "(%a)([%w']*)",
            function(capture: string, capture2: string)
                --[[
                  line: 45
                ]]
                return string.upper(capture) .. capture2
            end
        )
        v121.SelectionImageObject = a36.selectionLook
        local item2 = item(v121)
        item2:SetColor(v119.color, 0.3)
        item2.Name.AutoLocalize = false
        item2.Price.Visible = false
        item2.Meta.Visible = false
        item2.Lock.Visible = false
        item2:SetBar(nil)
        item2.Level.Visible = true
        item2.LevelText.AutoLocalize = false
        item2.LevelText.Text = string.format("%.2f%%", a117 * 100)
        item2.Sub.RichText = true
        item2.Sub.AutoLocalize = false
        item2.Sub.TextColor3 = colors.TextMuted
        local sub = item2.Sub
        local stringFormat = string.format
        local v128 = weaponInfo.Name(v118.weapon)
        local v129 = a35.Loc.T(v128)
        local interpolatedValue = v119.color:Lerp(Color3.new(1, 1, 1), 0.15)
        sub.Text = stringFormat("%s  ·  <font color=\"%s\">%s</font>", v129, string.format("#%02X%02X%02X", math.floor((interpolatedValue.R * 255) + 0.5), math.floor((interpolatedValue.G * 255) + 0.5), (math.floor((interpolatedValue.B * 255) + 0.5))), v47(string.upper(v119.name)))
        ui.new("Frame", {Name = "RarityLine", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -3), Size = UDim2.new(1, -24, 0, 4), BackgroundColor3 = v119.color, ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = item2.Inner})
        weaponIcon.Set(item2.Art, v118.weapon, {outline = false, glow = false, skin = a114})
        local ui2 = ui.new("Frame", {Name = "Owned", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(24, 24), BackgroundColor3 = colors.Success, Visible = false, ZIndex = 5, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = item2.Inner})
        ui.Icon("check", 14, colors.TextDark, {ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui2})
        item2.Activated:Connect(
            function()
                --[[
                  line: 368
                  upvalues:
                    v112 (ref,  index: 1)
                    a114 (copy, index: 2)
                ]]
                v112(a114)
            end
        )

        item2.Holder.SelectionGained:Connect(
            function()
                --[[
                  line: 372
                  upvalues:
                    ui (copy, index: 1)
                    ancestor (copy, index: 2)
                    v112 (ref,  index: 3)
                    a114 (copy, index: 4)
                ]]
                if ui.Gamepad and ancestor.Visible then
                    v112(a114, true)
                end
            end
        )

        return {id = a114, item = item2, owned = ui2}
    end

    local function grouped()
        --[[
          name: grouped
          line: 381
          upvalues:
            v51 (copy, index: 1)
            data (copy, index: 2)
        ]]
        local v133 = {}

        for _, v135 in v51 do
            if const v136 = data.Get(v135) then
                v133[v136.rarity] = v133[v136.rarity] or {}
                table.insert(v133[v136.rarity], v135)
            end
        end

        local v137 = {}
        local values = table.clone(data.RARITIES)

        table.sort(
            values,
            function(left, right)
                --[[
                  line: 392
                ]]
                local rank = left.rank
                return right.rank < rank
            end
        )

        for _, rarity in values do
            if const ids = v133[rarity.id] then
                table.sort(
                    ids,
                    function(left, right)
                        --[[
                          line: 398
                          upvalues:
                            data (copy, index: 1)
                        ]]
                        return data.Get(left).name < data.Get(right).name
                    end
                )
                table.insert(v137, {rarity = rarity, ids = ids})
            end
        end

        return v137
    end

    local function buildTiles()
        --[[
          name: buildTiles
          line: 407
          upvalues:
            v111 (copy, index: 1)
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
        local v148

        for _, v150 in v111 do
            weaponIcon.Set(v150.item.Art, nil)
            v150.item.Holder:Destroy()
        end

        table.clear(v111)
        local v151 = data.Odds(crate)
        table.clear(v51)
        v148 = if const v152 = data.Crate(crate) then v152.skins else {}

        for _, v154 in v148 do
            if data.Get(v154) then
                table.insert(v51, v154)
            end
        end

        local v155 = 0
        local parts = {}
        local v157 = v155

        for _, v159 in grouped() do
            local formattedText
            local rarity = v159.rarity
            local total = 0

            for _, v164 in v159.ids do
                v157 += 1
                total += v151[v164] or 0
                table.insert(v111, (makeTile(v164, v157, parent3, (v151[v164] or 0))))
            end

            local stringFormat = string.format
            local interpolatedValue = rarity.color:Lerp(Color3.new(1, 1, 1), 0.15)
            local formattedText2 = string.format("#%02X%02X%02X", math.floor((interpolatedValue.R * 255) + 0.5), math.floor((interpolatedValue.G * 255) + 0.5), (math.floor((interpolatedValue.B * 255) + 0.5)))
            local name = rarity.name
            local v169 = a35.Loc.T(name)
            local v170 = total * 100

            if not (math.abs(v170 - math.floor(v170 + 0.5)) < 0.05) then
                formattedText = string.format("%.1f%%", v170)
            else
                formattedText = string.format("%d%%", (math.floor(v170 + 0.5)))
            end

            table.insert(parts, stringFormat("<font color=\"%s\">%s %s</font>", formattedText2, v169, formattedText))
        end

        ui5.Text = table.concat(parts, "  ·  ") .. "\n" .. a35.Loc.T("Each open rolls a rarity first, then one of its skins evenly.")
    end

    local function paintStage()
        --[[
          name: paintStage
          line: 438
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
            v90 (copy, index: 14)
            skinFx (copy, index: 15)
        ]]
        local height
        local v173
        local v174 = v52
        local v175 = v174 and data.Get(v174)
        if not v175 then
            return
        end

        local v176 = data.Rarity(v175.rarity)
        skinStage:SetColor(v176.color, v176.rank)

        for _, v178 in {skinStage.Chips, skinStage.Corner} do
            for _, child in v178:GetChildren() do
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
        SkinArt.RarityPill(v175.rarity, {PadX = 12, LayoutOrder = 1, ZIndex = 8, Height = height, TextSize = textSize, Parent = skinStage.Chips})
        local pill = ui.Pill
        local v184 = data.Odds(crate)[v174] or 0
        local parent = pill(string.format("%.2f%%", v184 * 100), colors.Void, {Name = "Chance", PadX = 10, Transparency = 0.3, LayoutOrder = 2, ZIndex = 8, Height = height, TextSize = textSize, Parent = skinStage.Chips})
        ui.Stroke(colors.Stroke, 1, 0.82).Parent = parent

        if skins.Owns(v174) then
            ui.Pill(a35.Loc.T("OWNED"), colors.Success, {Name = "Owned", PadX = 12, Transparency = 0, ZIndex = 8, Height = height, TextSize = textSize, TextColor = colors.TextDark, Parent = skinStage.Corner})
        end

        ui2.Text = string.upper(v175.name)
        local stringFormat = string.format
        local v187 = weaponInfo.Name(v175.weapon)
        local v188 = a35.Loc.T(v187)
        local interpolatedValue = v176.color:Lerp(Color3.new(1, 1, 1), 0.15)
        local formattedText = string.format("#%02X%02X%02X", math.floor((interpolatedValue.R * 255) + 0.5), math.floor((interpolatedValue.G * 255) + 0.5), (math.floor((interpolatedValue.B * 255) + 0.5)))
        local name = v176.name
        ui3.Text = stringFormat(
            "%s  ·  <font color=\"%s\">%s</font>",
            v188,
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
        local instance = v90.Instance

        if v174 then
            if const v195 = skinFx() then
                local success, result = pcall(v195.Has, v174)
                v173 = success
                v173 = v173 and result == true
            else
                v173 = false
            end
        else
            v173 = false
        end

        instance.Visible = v173
    end

    local v198 = nil

    local function paint()
        --[[
          name: paint
          line: 469
          upvalues:
            crate (ref,  index: 1)
            v77 (ref,  index: 2)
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
            v73 (copy, index: 17)
            v111 (copy, index: 18)
            v56 (ref,  index: 19)
            canBuyCrate (ref,  index: 20)
            v198 (ref,  index: 21)
        ]]
        if crate == "" or not v77 then
            return
        end

        local text
        local v201, v202 = skins.CrateState(crate)
        local canBuyCrate2 = not (v201 ~= "open") and skins.CanBuyCrate(crate)
        local count = 0

        for _, v206 in v51 do
            if skins.Owns(v206) then
                count += 1
            end
        end

        v53 = 0 < #v51 and #v51 <= count
        local stringFormat = string.format
        local v208 = colors.Text
        local formattedText = stringFormat("<font color=\"%s\">%d / %d</font> OWNED  ·  %d SKINS", string.format("#%02X%02X%02X", math.floor((v208.R * 255) + 0.5), math.floor((v208.G * 255) + 0.5), (math.floor((v208.B * 255) + 0.5))), count, #v51, #v51)
        local text3 = a35.Loc.T(formattedText)
        local v211 = skins.FreeOpens(crate)
        local v212 = 0 < v211
        local v213 = skins.RobuxOnly(crate) and not v212

        if not ui.Compact and not v212 then
            local v214

            if v213 then
                v214 = a35.Loc.T("Robux only") .. "  ·  " .. a35.Loc.T("a duplicate refunds tickets")
            else
                v214 = if canBuyCrate2 then a35.Loc.T("Same odds for tickets and Robux") .. "  ·  " .. a35.Loc.T("a duplicate refunds tickets") else a35.Loc.T("A duplicate refunds tickets")
            end

            text3 ..= "\n" .. v214
        end

        v77.Line.Text = text3
        local v215 = skins.Tickets()
        v208 = skins.CratePrice(crate)
        local v216 = v215 < v208
        v69.Set(v208)
        local style = v53 and "Dark" or "Primary"
        v68:SetStyle(style)
        local enabled2 = enabled and not v53
        v68:SetEnabled(enabled2)

        if v53 then
            text = a35.Loc.T("ALL COLLECTED")
        else
            text = if v216 then string.format("%s  ·  %d / %d  ›", a35.Loc.T("GET TICKETS"), v215, v208) else a35.Loc.T("OPEN")
        end

        v68:SetText(text)
        local frame = v69.Frame
        frame.Visible = not v216 and not v53

        if v212 then
            v68:SetStyle("Success")
            v68:SetEnabled(enabled)
            v68:SetText(string.format("%s  ·  %d %s", a35.Loc.T("OPEN"), v211, v47("FREE")))
            v69.Frame.Visible = false
        end

        local text2 = if v202 then a35.Loc.T("OPENS IN") .. " " .. a36.fmtLeft(v202 - skins.Now()) else a35.Loc.T("COMING SOON")
        v70:SetText(text2)
        local v221 = skins.CrateProduct(crate, false)
        local v222 = skins.CrateProduct(crate, true)
        local v223 = if v213 and a36.mockPriceSignature then a36.mockPriceSignature else a36.mockPrice
        local robuxText = a36.robuxText
        local single = v223.single
        local v226 = not v213 and "" or a35.Loc.T("OPEN") .. "  ·  "
        v71:SetText(robuxText(v221, single, v226))
        v72:SetText(a36.robuxText(v222, v223.triple, "3 ×  "))
        v71:SetEnabled(not a35.Economy.Pending(v221))
        v72:SetEnabled(not a35.Economy.Pending(v222))
        v73(v221, v222, v223)

        for _, v228 in v111 do
            v228.owned.Visible = skins.Owns(v228.id)
        end

        local v229 = v201 .. tostring(canBuyCrate2) .. tostring(v213)

        if v229 ~= v56 or canBuyCrate2 ~= canBuyCrate then
            v56 = v229
            canBuyCrate = canBuyCrate2
            v198()
        end
    end

    local function layoutTiles(a231: number, a232: number)
        --[[
          name: layoutTiles
          line: 536
          upvalues:
            ui (copy, index: 1)
            v111 (copy, index: 2)
            ui4 (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            parent3 (copy, index: 5)
            ui5 (copy, index: 6)
        ]]
        local v233
        local textSize
        local compact = ui.Compact
        local v236 = math.max(1, #v111)
        local v237 = (a231 - 4) - 8 - 4

        if compact then
            v233 = 40
        else
            v233 = 36
        end

        local v238 = ((a232 - 4) - 12) - 12 - v233
        local v239 = compact and 150 or 140
        local v240 = 3
        local minValue = math.huge

        for index = 3, 5 do
            if v239 <= math.floor((v237 - ((index - 1) * 12)) / index) or index == 3 then
                local v243 = math.ceil(v236 / index) * index - v236

                if v243 < minValue then
                    minValue, v240 = v243, index
                end
            end
        end

        local ceilingValue = math.ceil(v236 / v240)
        local flooredValue = math.floor((v237 - ((v240 - 1) * 12)) / v240)
        local clampedValue = math.clamp(math.floor((v238 - ((ceilingValue - 1) * 12)) / ceilingValue), math.floor(flooredValue * 0.66), flooredValue)
        ui4.CellSize = udim2FromOffset(flooredValue, clampedValue)
        ui4.CellPadding = udim2FromOffset(12, 12)
        parent3.Size = UDim2.new(1, 0, 0, ceilingValue * clampedValue + ((ceilingValue - 1) * 12))

        if compact then
            textSize = 14
        else
            textSize = 13
        end

        ui5.TextSize = textSize
        ui5.Size = UDim2.new(1, 0, 0, v233)
        local v247 = 200 <= flooredValue

        for _, v249 in v111 do
            local item = v249.item
            item:Layout(flooredValue, clampedValue)
            local textSize2 = compact and 18 or v247 and 19 or 17
            local textSize3 = compact and 14 or v247 and 13 or 12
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

    v198 = function()
        --[[
          line: 581
          upvalues:
            crate (ref,  index: 1)
            v77 (ref,  index: 2)
            ui (copy, index: 3)
            win (copy, index: 4)
            skins (copy, index: 5)
            v68 (copy, index: 6)
            v70 (copy, index: 7)
            v71 (copy, index: 8)
            v72 (copy, index: 9)
            udim2FromOffset (copy, index: 10)
            v69 (copy, index: 11)
            v79 (ref,  index: 12)
            v78 (ref,  index: 13)
            SkinArt (copy, index: 14)
            data (copy, index: 15)
            parent (copy, index: 16)
            skinStage (copy, index: 17)
            ui2 (copy, index: 18)
            ui3 (copy, index: 19)
            v90 (copy, index: 20)
            parent2 (copy, index: 21)
            layoutTiles (copy, index: 22)
            paintHeader (copy, index: 23)
            ancestor (copy, index: 24)
        ]]
        if crate == "" or not v77 then
            return
        end

        local v253
        local textSize
        local textSize2
        local textSize3
        local v257
        local clampedValue
        local v259
        local compact = ui.Compact
        local offset = win.Holder.Size.X.Offset
        local offset2 = win.Holder.Size.Y.Offset
        local v263 = offset - 44
        local v264 = offset2 - 80 - 32
        local v265 = skins.CrateState(crate) ~= "open"
        local visible = not v265 and skins.CanBuyCrate(crate)
        local v267 = skins.RobuxOnly(crate) and skins.FreeOpens(crate) <= 0
        local v268 = compact and 92 or 104
        local v269 = compact and 48 or 46
        local v270 = compact and 190 or 210
        local v271 = compact and 240 or 260

        if v267 then
            v253 = v270
        else
            v253 = compact and 120 or 130
        end

        local v272 = compact and 140 or 150
        v68.Instance.Visible = not v265 and not v267
        v70.Instance.Visible = v265
        v71.Instance.Visible = visible
        v72.Instance.Visible = visible
        v68.Instance.Size = udim2FromOffset(v270, v269)
        v70.Instance.Size = udim2FromOffset(v271, v269)
        v71.Instance.Size = udim2FromOffset(v253, v269)
        v72.Instance.Size = udim2FromOffset(v272, v269)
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

        if v265 then
            v257 = v271
        else
            v257 = v267 and 0 or v270 + 10
        end

        local v276 = not visible and 0 or v253 + 10 + v272
        local v277 = v257 + v276
        v77.Frame.Position = udim2FromOffset(0, 0)
        v77.Frame.Size = UDim2.new(0, v263, 0, v268)
        v77:Layout(v263, compact, v277)
        v77.Buttons.Size = udim2FromOffset(v277, v269)
        local line = v77.Line
        local udim2FromOffset2 = UDim2.fromOffset
        local offset3 = v77.Line.Size.X.Offset
        local v281 = compact and 20 or 42
        line.Size = udim2FromOffset2(offset3, v281)
        local size = compact and 64 or 76
        local v283 = crate .. ":" .. size .. ":" .. tostring(v265)

        if v283 ~= v79 then
            v79 = v283

            if v78 then
                v78.Frame:Destroy()
            end

            local v284 = skins.CrateLook(crate)
            v78 = SkinArt.Crate({ZIndex = 2, Crate = data.Crate(crate), Accent = v284.accent, Mystery = v265, Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v77.Emblem})
        end

        local v285 = compact and 10 or 14
        local v286 = v268 + v285
        local v287 = math.max(200, v264 - v286)

        if compact then
            clampedValue = 340
        else
            clampedValue = math.clamp(math.floor(v263 * 0.34), 400, 480)
        end

        parent.Position = udim2FromOffset(0, v286)
        parent.Size = udim2FromOffset(clampedValue, v287)
        local v288 = compact and 12 or 16
        local v289 = compact and 32 or 46
        local v290 = clampedValue - v288 * 2
        local v291 = math.max(120, ((((v287 - v288) - 10) - v289) - 20) - v288)
        skinStage.Frame.Position = udim2FromOffset(v288, v288)

        if compact then
            v259 = 26
        else
            v259 = 28
        end

        skinStage:Layout(v290, v291, v259)
        local v292 = v288 + v291 + 10
        ui2.Position = udim2FromOffset(v288, v292)
        ui2.Size = udim2FromOffset(v290, v289)
        ui2.TextSize = compact and 28 or 40
        ui3.Position = udim2FromOffset(v288, v292 + v289)
        ui3.Size = udim2FromOffset(v290, 20)
        ui3.TextSize = compact and 14 or 15
        local v293 = compact and 190 or 200
        local v294 = compact and 48 or 46
        skinStage.Foot.Size = udim2FromOffset(v293, v294)
        v90.Instance.Size = udim2FromOffset(v293, v294)
        v90.Label.TextSize = compact and 15 or 16
        local v295 = compact and 14 or 20
        local v296 = clampedValue + v295
        local v297 = math.max(200, v263 - v296)
        parent2.Position = udim2FromOffset(v296, v286)
        parent2.Size = udim2FromOffset(v297, v287)
        layoutTiles(v297, v287)
        paintHeader(ancestor.Visible)
    end

    v112 = function(target, a299)
        --[[
          line: 665
          upvalues:
            data (copy, index: 1)
            v51 (copy, index: 2)
            v52 (ref,  index: 3)
            v111 (copy, index: 4)
            stopFx (copy, index: 5)
            skinStage (copy, index: 6)
            paintStage (copy, index: 7)
            a35 (copy, index: 8)
        ]]
        local v300 = data.Get(target)

        if not v300 or not table.find(v51, target) then
            return false
        end

        local v301 = target ~= v52
        v52 = target

        for _, v303 in v111 do
            v303.item:SetSelected(v303.id == target)
        end

        if v301 then
            stopFx()
            skinStage:Show(v300.weapon, target)
            paintStage()

            if not a299 then
                a35.Sounds.Play("Click")
            end
        end

        return true
    end

    local v304 = {
        Shown = (function()
            --[[
              name: Shown
              line: 688
              upvalues:
                ancestor (copy, index: 1)
            ]]
            return ancestor.Visible
        end),
        CrateId = (function()
            --[[
              name: CrateId
              line: 691
              upvalues:
                crate (ref, index: 1)
            ]]
            return crate
        end)
    }

    function v304.Show(a305, target)
        --[[
          name: Show
          line: 694
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            ancestor (copy, index: 3)
            crate (ref,  index: 4)
            v77 (ref,  index: 5)
            v52 (ref,  index: 6)
            v56 (ref,  index: 7)
            canBuyCrate (ref,  index: 8)
            stopFx (copy, index: 9)
            skinStage (copy, index: 10)
            buildBanner (copy, index: 11)
            buildTiles (copy, index: 12)
            paintHeader (copy, index: 13)
            v198 (ref,  index: 14)
            paint (copy, index: 15)
            weaponIcon (copy, index: 16)
            v51 (copy, index: 17)
            v111 (copy, index: 18)
            v112 (ref,  index: 19)
            a35 (copy, index: 20)
            ui (copy, index: 21)
            theme (copy, index: 22)
            parent (copy, index: 23)
            parent2 (copy, index: 24)
            guiService (copy, index: 25)
            v304 (copy, index: 26)
        ]]
        local v307 = data.Crate(a305)

        if not v307 or #v307.skins == 0 or skins.CrateWithdrawn(a305) or skins.CrateState(a305) == "off" then
            return false
        end

        local v308
        local visible = ancestor.Visible

        if a305 ~= crate or not v77 then
            crate = a305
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
        v198()
        paint()
        weaponIcon.PreloadSkins(v51)

        if target and table.find(v51, target) then
            v308 = target
        else
            v308 = v52 or (if v111[1] then v111[1].id else nil)
        end

        if not visible then
            v52 = nil
        end

        if v308 then
            v112(v308, true)
        end

        if not visible then
            a35.Sounds.Play("Open")
            ui.SlideIn(v77.Frame, Vector2.new(28, 0), theme.Tween.Smooth, v77.Frame.Position)
            ui.SlideIn(parent, Vector2.new(28, 0), theme.Tween.Smooth, parent.Position)
            ui.SlideIn(parent2, Vector2.new(28, 0), theme.Tween.Smooth, parent2.Position)

            for v310, v311 in v111 do
                v311.item.Scale.Scale = 0.94
                local v312 = {Scale = 1}
                ui.Tween(v311.item.Scale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, (math.min((v310 - 1) * 0.03, 0.3))), v312)
            end

            parent2.CanvasPosition = Vector2.zero
        end

        if ui.Gamepad then
            task.defer(
                function()
                    --[[
                      line: 734
                      upvalues:
                        ancestor (copy, index: 1)
                        guiService (copy, index: 2)
                        v304 (copy, index: 3)
                    ]]
                    if ancestor.Visible then
                        guiService.SelectedObject = v304.DefaultSelect()
                    end
                end
            )
        end

        return true
    end

    function v304.Hide()
        --[[
          name: Hide
          line: 742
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

    function v304.Select(a314)
        --[[
          name: Select
          line: 756
          upvalues:
            ancestor (copy, index: 1)
            v112 (ref,  index: 2)
        ]]
        if not ancestor.Visible then
            return false
        end

        return v112(a314, true)
    end

    function v304.PlayEffect()
        --[[
          name: PlayEffect
          line: 762
          upvalues:
            ancestor (copy, index: 1)
            playFx (copy, index: 2)
        ]]
        return ancestor.Visible and playFx()
    end

    function v304.Layout()
        --[[
          name: Layout
          line: 765
          upvalues:
            ancestor (copy, index: 1)
            v198 (ref,  index: 2)
            paintStage (copy, index: 3)
        ]]
        if ancestor.Visible then
            v198()
            paintStage()
        end
    end

    function v304.Paint()
        --[[
          name: Paint
          line: 771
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

    function v304.Tick()
        --[[
          name: Tick
          line: 778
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

    function v304.SetOpenEnabled(openEnabled)
        --[[
          name: SetOpenEnabled
          line: 788
          upvalues:
            enabled (ref,  index: 1)
            v68 (copy, index: 2)
            v53 (ref,  index: 3)
        ]]
        enabled = openEnabled
        local enabled2 = openEnabled and not v53
        v68:SetEnabled(enabled2)
    end

    function v304.OpenButton()
        --[[
          name: OpenButton
          line: 792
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

    function v304.DefaultSelect()
        --[[
          name: DefaultSelect
          line: 798
          upvalues:
            v68 (copy, index: 1)
            v53 (ref,  index: 2)
            v71 (copy, index: 3)
            skins (copy, index: 4)
            crate (ref,  index: 5)
            v111 (copy, index: 6)
            v52 (ref,  index: 7)
            v59 (ref,  index: 8)
        ]]
        if v68.Instance.Visible and not v53 then
            return v68.Instance
        end

        if v71.Instance.Visible and skins.RobuxOnly(crate) then
            return v71.Instance
        end

        for _, v318 in v111 do
            if v318.id == v52 then
                return v318.item.Holder
            end
        end

        if v111[1] then
            return v111[1].item.Holder
        end

        return v59
    end

    function v304.State()
        --[[
          name: State
          line: 812
          upvalues:
            v111 (copy, index: 1)
            v52 (ref,  index: 2)
            skinStage (copy, index: 3)
            ancestor (copy, index: 4)
            crate (ref,  index: 5)
            v77 (ref,  index: 6)
            v68 (copy, index: 7)
            v70 (copy, index: 8)
            v71 (copy, index: 9)
            v72 (copy, index: 10)
            skinFx (copy, index: 11)
            v90 (copy, index: 12)
            ui4 (copy, index: 13)
            win (copy, index: 14)
        ]]
        local v319
        local parts = {}

        for _, v322 in v111 do
            local stringFormat = string.format
            local id = v322.id
            local text = v322.item.LevelText.Text
            local v326 = v322.owned.Visible and " owned" or ""
            local v327 = v322.id ~= v52 and "" or " *"
            table.insert(parts, stringFormat("%s %s%s%s", id, text, v326, v327))
        end

        local v328 = skinStage:Model()
        local v329 = {shown = ancestor.Visible, crate = crate, selected = v52 or false}
        local model = v328 ~= nil
        v329.model = model
        v329.tiles = table.concat(parts, " | ")
        v329.line = not v77 and "" or v77.Line.Text

        if v68.Instance.Visible then
            v319 = v68.Label.Text
        else
            v319 = if v70.Instance.Visible then v70.Label.Text else false
        end

        v329.open = v319
        v329.robux = if v71.Instance.Visible then v71.Label.Text .. " / " .. v72.Label.Text else false
        local fxModule = skinFx() ~= nil
        v329.fxModule = fxModule
        v329.fx = v90.Instance.Visible
        v329.stage = string.format("%dx%d", skinStage.Frame.Size.X.Offset, skinStage.Frame.Size.Y.Offset)
        v329.cell = string.format("%dx%d", ui4.CellSize.X.Offset, ui4.CellSize.Y.Offset)
        v329.window = string.format("%dx%d", win.Holder.Size.X.Offset, win.Holder.Size.Y.Offset)

        return v329
    end

    ui.TouchChanged:Connect(
        function()
            --[[
              line: 834
              upvalues:
                ancestor (copy, index: 1)
                paintHeader (copy, index: 2)
            ]]
            if ancestor.Visible then
                paintHeader(true)
            end
        end
    )

    return v304
end

return v6