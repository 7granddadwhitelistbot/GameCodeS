local replicatedStorage = game:GetService("ReplicatedStorage")
local Ranks = require(replicatedStorage.Shared.Ranks)
local Skins = require(replicatedStorage.Shared.Skins)
local RankArt = require(script.Parent.Parent.RankArt)

return {
    Init = (function(a5)
        --[[
          name: Init
          line: 27
          upvalues:
            Ranks (copy, index: 1)
            RankArt (copy, index: 2)
            Skins (copy, index: 3)
        ]]
        local ui = a5.UI
        local theme = a5.Theme
        local state = a5.State
        local menuManager = a5.MenuManager
        local colors = theme.Colors
        local fonts = theme.Fonts
        local economy = a5.Economy
        local v13 = nil
        local v14 = {}
        local v15 = nil
        local number = nil

        local function close()
            --[[
              name: close
              line: 37
              upvalues:
                menuManager (copy, index: 1)
            ]]
            menuManager.Close("Ranks")
        end

        local function trophies()
            --[[
              name: trophies
              line: 41
              upvalues:
                number (ref,  index: 1)
                state (copy, index: 2)
            ]]
            if number then
                return number
            end

            local v19 = state.Profile or {}

            return (math.max(0, (tonumber(v19.trophies) or tonumber(state.Get("Trophies")) or 0)))
        end

        local function best()
            --[[
              name: best
              line: 48
              upvalues:
                state (copy, index: 1)
                Ranks (copy, index: 2)
                number (ref,  index: 3)
            ]]
            local v21
            local v22 = state.Profile or {}
            local number2 = tonumber(v22.rankBest) or 1
            local rankOf = Ranks.RankOf

            if number then
                v21 = number
            else
                local v25 = state.Profile or {}
                v21 = math.max(0, (tonumber(v25.trophies) or tonumber(state.Get("Trophies")) or 0))
            end

            return (math.max(number2, rankOf(v21)))
        end

        local function label(a27)
            --[[
              name: label
              line: 53
              upvalues:
                fonts (copy, index: 1)
                colors (copy, index: 2)
                ui (copy, index: 3)
            ]]
            local values = table.clone(a27)
            values.FontFace = values.FontFace or fonts.Heavy
            values.TextColor3 = values.TextColor3 or colors.Text
            values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left

            return ui.new("TextLabel", values)
        end

        local v29 = nil

        local function weaponTile(parent, item, layoutOrder, a34: boolean, color, a36: number)
            --[[
              name: weaponTile
              line: 63
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
                theme (copy, index: 3)
                a5 (copy, index: 4)
                economy (copy, index: 5)
                fonts (copy, index: 6)
                v29 (ref,  index: 7)
            ]]
            local newUi = ui.new
            local v38 = {Name = "W_" .. item, Text = "", AutoButtonColor = false, Selectable = true, Size = UDim2.fromOffset(100, 100), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.2, LayoutOrder = layoutOrder}
            local v39 = ui.Corner(theme.Radius.Large)
            local stroke = ui.Stroke
            local v41 = if a34 then color else colors.StrokeSoft
            local v42 = a34 and 0.35 or 0.4
            v38[1], v38[2] = v39, (stroke(v41, 1.5, v42))
            v38.Parent = parent
            local parent2 = newUi("TextButton", v38)
            local ui2 = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(54, 54), Parent = parent2})
            a5.WeaponIcon.Set(ui2, item, {outline = false})
            local v45 = economy and economy.Owns(item) or false
            a5.WeaponIcon.SetDim(ui2, not v45 and not a34)
            local v46 = {Name = "Name", TextSize = 13, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 59), Size = UDim2.new(1, -8, 0, 15), Text = string.upper(a5.WeaponInfo.Name(item)), TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent2}
            local values = table.clone(v46)
            values.FontFace = values.FontFace or fonts.Heavy
            values.TextColor3 = values.TextColor3 or colors.Text
            values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
            ui.new("TextLabel", values)
            local ui3 = ui.new("UIScale", {Scale = 1, Parent = parent2})

            parent2.MouseEnter:Connect(
                function()
                    --[[
                      line: 93
                      upvalues:
                        ui (copy, index: 1)
                        a5 (copy, index: 2)
                        ui3 (copy, index: 3)
                        theme (copy, index: 4)
                    ]]
                    if not ui.Touch then
                        a5.Sounds.Play("Hover")
                        ui.Tween(ui3, theme.Tween.PopSmall, {Scale = 1.06})
                    end
                end
            )

            parent2.MouseLeave:Connect(
                function()
                    --[[
                      line: 99
                      upvalues:
                        ui (copy, index: 1)
                        ui3 (copy, index: 2)
                        theme (copy, index: 3)
                    ]]
                    ui.Tween(ui3, theme.Tween.Fast, {Scale = 1})
                end
            )

            parent2.Activated:Connect(
                function()
                    --[[
                      line: 102
                      upvalues:
                        a5 (copy, index: 1)
                        v29 (ref,  index: 2)
                        item (copy, index: 3)
                        a36 (copy, index: 4)
                    ]]
                    a5.Sounds.Play("Click")
                    v29(item, a36)
                end
            )

            local function status(text: string, textColor3, a52: number)
                --[[
                  name: status
                  line: 107
                  upvalues:
                    fonts (copy, index: 1)
                    parent2 (copy, index: 2)
                    colors (copy, index: 3)
                    ui (copy, index: 4)
                ]]
                local v53 = {Name = "Status", TextSize = 11, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, a52), Size = UDim2.new(1, -8, 0, 13), Text = text, FontFace = fonts.Bold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent2}
                local values = table.clone(v53)
                values.FontFace = values.FontFace or fonts.Heavy
                values.TextColor3 = values.TextColor3 or colors.Text
                values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
                ui.new("TextLabel", values)
            end

            if v45 then
                status("OWNED", theme.Lighten(colors.Success, 0.1), 78)
                return parent2
            end

            if not a34 or not economy then
                ui.Glyph("lock-closed", 16, colors.TextDim, {Name = "Lock", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 78), Parent = parent2})
                return parent2
            end

            local v55, v56 = economy.Progress(item)
            local v57 = ui.Bar({Name = "Shards", Stroke = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 77), Size = UDim2.fromOffset(70, 5), Color = color, Parent = parent2})
            local set = v57.Set
            local v59 = not (0 < v56) and 0 or v55 / v56
            set(v59, true)
            status(string.format("%d / %d", v55, v56), colors.TextDim, 84)

            return parent2
        end

        local function skinTile(parent, a62, layoutOrder: number, a64: boolean, imageColor3)
            --[[
              name: skinTile
              line: 136
              upvalues:
                a5 (copy, index: 1)
                ui (copy, index: 2)
                colors (copy, index: 3)
                theme (copy, index: 4)
                fonts (copy, index: 5)
                menuManager (copy, index: 6)
            ]]
            local imageTransparency
            local text
            local v68 = a5.Skins and a5.Skins.Owns(a62.id) or false
            local newUi = ui.new
            local v70 = {Name = "S_" .. a62.id, Text = "", AutoButtonColor = false, Selectable = true, Size = UDim2.fromOffset(100, 100), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.2, LayoutOrder = layoutOrder}
            local v71 = ui.Corner(theme.Radius.Large)
            local stroke = ui.Stroke
            local v73 = if a64 then imageColor3 else colors.StrokeSoft
            local v74 = a64 and 0.1 or 0.4
            v70[1], v70[2] = v71, (stroke(v73, 2, v74))
            v70.Parent = parent
            local parent2 = newUi("TextButton", v70)
            local image = ui.Image
            local glow = ui.Assets.Icons.Glow
            local v78 = {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 32), Size = UDim2.fromOffset(110, 80), ImageColor3 = imageColor3}

            if a64 then
                imageTransparency = 0.55
            else
                imageTransparency = 0.8
            end

            v78.ImageTransparency = imageTransparency
            v78.Parent = parent2
            image(glow, v78)
            local ui2 = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(60, 54), Parent = parent2})
            a5.WeaponIcon.Set(ui2, a62.weapon, {outline = false, skin = a62.id})
            a5.WeaponIcon.SetDim(ui2, not v68 and not a64)
            local v80 = {Name = "Name", TextSize = 13, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 59), Size = UDim2.new(1, -8, 0, 15), Text = string.upper(a62.name), TextColor3 = if a64 then imageColor3:Lerp(Color3.new(1, 1, 1), 0.25) else colors.TextDim}
            v80.TextXAlignment = Enum.TextXAlignment.Center
            v80.TextTruncate = Enum.TextTruncate.AtEnd
            v80.Parent = parent2

            local values = table.clone(v80)
            values.FontFace = values.FontFace or fonts.Heavy
            values.TextColor3 = values.TextColor3 or colors.Text
            values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
            ui.new("TextLabel", values).AutoLocalize = false
            local v82 = {Name = "Status", TextSize = 11, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 78), Size = UDim2.new(1, -8, 0, 13)}

            if v68 then
                text = "OWNED"
            else
                text = "RANK SKIN"
            end

            v82.Text = text
            v82.FontFace = fonts.Bold
            v82.TextColor3 = if v68 then theme.Lighten(colors.Success, 0.1) else imageColor3
            v82.TextXAlignment = Enum.TextXAlignment.Center
            v82.Parent = parent2
            local values2 = table.clone(v82)
            values2.FontFace = values2.FontFace or fonts.Heavy
            values2.TextColor3 = values2.TextColor3 or colors.Text
            values2.TextXAlignment = values2.TextXAlignment or Enum.TextXAlignment.Left
            ui.new("TextLabel", values2)
            local ui3 = ui.new("UIScale", {Scale = 1, Parent = parent2})

            parent2.MouseEnter:Connect(
                function()
                    --[[
                      line: 181
                      upvalues:
                        ui (copy, index: 1)
                        a5 (copy, index: 2)
                        ui3 (copy, index: 3)
                        theme (copy, index: 4)
                    ]]
                    if not ui.Touch then
                        a5.Sounds.Play("Hover")
                        ui.Tween(ui3, theme.Tween.PopSmall, {Scale = 1.06})
                    end
                end
            )

            parent2.MouseLeave:Connect(
                function()
                    --[[
                      line: 187
                      upvalues:
                        ui (copy, index: 1)
                        ui3 (copy, index: 2)
                        theme (copy, index: 3)
                    ]]
                    ui.Tween(ui3, theme.Tween.Fast, {Scale = 1})
                end
            )

            parent2.Activated:Connect(
                function()
                    --[[
                      line: 190
                      upvalues:
                        a5 (copy, index: 1)
                        menuManager (copy, index: 2)
                        a62 (copy, index: 3)
                    ]]
                    a5.Sounds.Play("Click")
                    menuManager.Open("Skins", {weapon = a62.weapon, skin = a62.id})
                end
            )

            return parent2
        end

        local function paintRow(row, a87: number)
            --[[
              name: paintRow
              line: 197
              upvalues:
                Ranks (copy, index: 1)
                RankArt (copy, index: 2)
                state (copy, index: 3)
                number (ref,  index: 4)
                colors (copy, index: 5)
                Skins (copy, index: 6)
                skinTile (copy, index: 7)
                weaponTile (copy, index: 8)
                theme (copy, index: 9)
                ui (copy, index: 10)
            ]]
            local v88
            local v89
            local v90 = Ranks.Get(a87)
            local textColor3 = RankArt.Color(a87)
            local v92 = state.Profile or {}
            local number2 = tonumber(v92.rankBest) or 1
            local rankOf = Ranks.RankOf

            if number then
                v88 = number
            else
                local v95 = state.Profile or {}
                v88 = math.max(0, (tonumber(v95.trophies) or tonumber(state.Get("Trophies")) or 0))
            end

            local v96 = math.max(number2, rankOf(v88))

            if number then
                v89 = number
            else
                local v97 = state.Profile or {}
                v89 = math.max(0, (tonumber(v97.trophies) or tonumber(state.Get("Trophies")) or 0))
            end

            local v98 = a87 <= v96
            local v99 = a87 == Ranks.RankOf(v89)
            row.stroke.Color = if v99 then textColor3 else colors.Stroke
            row.stroke.Transparency = v99 and 0.15 or 0.9
            row.frame.BackgroundTransparency = v99 and 0.05 or 0.25
            row.name.TextColor3 = if v98 then textColor3 else colors.TextDim
            row.emblemHolder.GroupTransparency = v98 and 0 or 0.45

            for _, child in row.weapons:GetChildren() do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end

            local v102 = Skins.RankSkin(a87)
            if v102 then
                skinTile(row.weapons, v102, 100, v98, textColor3)
            end

            if 0 < #v90.items or v102 then
                for layoutOrder, item in v90.items do
                    weaponTile(row.weapons, item, layoutOrder, v98, textColor3, a87)
                end

                row.note.Visible = false
            else
                row.note.Visible = true
                local note = row.note
                local text = a87 ~= 1 and (a87 ~= Ranks.Count() and "A Rank Reward" or "The top rank")
                    or "All starter weapons"
                note.Text = text
            end

            if v99 then
                row.state.Text = "YOU ARE HERE"
                row.state.TextColor3 = textColor3

                return
            end

            if v98 then
                row.state.Text = "REACHED"
                row.state.TextColor3 = theme.Lighten(colors.Success, 0.1)

                return
            end

            row.state.Text = string.format("%s TO GO", ui.FormatNumber(v90.trophies - v89))
            row.state.TextColor3 = colors.TextMuted
        end

        local function paint()
            --[[
              name: paint
              line: 239
              upvalues:
                number (ref,  index: 1)
                state (copy, index: 2)
                Ranks (copy, index: 3)
                RankArt (copy, index: 4)
                v14 (copy, index: 5)
                ui (copy, index: 6)
                paintRow (copy, index: 7)
            ]]
            local v108

            if number then
                v108 = number
            else
                local v109 = state.Profile or {}
                v108 = math.max(0, (tonumber(v109.trophies) or tonumber(state.Get("Trophies")) or 0))
            end

            local v110, v111, v112 = Ranks.Progress(v108)
            local v113 = RankArt.Color(v110)
            RankArt.SetEmblem(v14.bigEmblem, v110)
            v14.rankName.Text = string.upper(Ranks.Get(v110).name)
            v14.rankName.TextColor3 = v113
            v14.count.Text = ui.FormatNumber(v108)
            v14.bar.SetColor(v113)
            local set = v14.bar.Set
            local v115 = not v112 and 1 or v111 / v112
            set(v115, true)
            v14.next.Text = not v112 and "You reached the top rank"
                or string.format("%s more trophies to %s", ui.FormatNumber(v112 - v111), string.upper(Ranks.Get(v110 + 1).name))
            local v116 = state.Profile or {}
            v14.best.Text = string.format("BEST  %s", ui.FormatNumber((math.max(tonumber(v116.trophiesBest) or 0, v108))))
            v14.glow.ImageColor3 = v113

            for v117, row in v14.rows do
                paintRow(row, v117)
            end
        end

        local function scrollTo(a120)
            --[[
              name: scrollTo
              line: 260
              upvalues:
                Ranks (copy, index: 1)
                v14 (copy, index: 2)
                ui (copy, index: 3)
            ]]
            local v121 = (Ranks.Count() - a120) * 122
            local v122 = v14.scroll.AbsoluteWindowSize.Y / math.max(0.01, ui.Scale)
            v14.scroll.CanvasPosition = Vector2.new(0, (math.max(0, (v121 - (v122 / 2)) + 56)))
        end

        local function build()
            --[[
              name: build
              line: 268
              upvalues:
                v13 (ref,  index: 1)
                ui (copy, index: 2)
                a5 (copy, index: 3)
                close (copy, index: 4)
                v14 (copy, index: 5)
                RankArt (copy, index: 6)
                colors (copy, index: 7)
                fonts (copy, index: 8)
                Ranks (copy, index: 9)
                theme (copy, index: 10)
            ]]
            local scrollBarThickness
            v13 = ui.Window({Name = "Ranks", Title = "RANK ROAD", Subtitle = "Win matches to earn trophies. Ranks add new weapons to your drops and a rank skin of their own.", HeaderHeight = 80, Size = UDim2.fromOffset(1060, 660), Parent = a5.Canvas.Menus, OnCloseRequested = close})
            ui.SelectionRing(v13.Root)
            local content = v13.Content
            local parent = ui.Panel({Name = "You", BackgroundTransparency = 0.25, ClipsDescendants = true, Position = UDim2.fromOffset(0, 0), Size = UDim2.new(0, 320, 1, 0), Parent = content})
            v14.glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 200), Size = UDim2.fromOffset(440, 440), Parent = parent})
            v14.bigEmblem = RankArt.Emblem(1, 210, {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 84), Parent = parent})
            v14.rankName = ui.DisplayText({Name = "RankName", Text = "", TextSize = 42, StrokeThickness = 2, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 304), Size = UDim2.new(1, -24, 0, 46), TextColor3 = colors.Text, Parent = parent})
            local parent2 = ui.new("Frame", {Name = "Count", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 356), Size = UDim2.new(1, -24, 0, 34), ZIndex = 2, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent})
            RankArt.Trophy(30, {LayoutOrder = 1, ZIndex = 2, Parent = parent2})
            v14.count = ui.new("TextLabel", {Name = "N", Text = "0", TextSize = 30, LayoutOrder = 2, ZIndex = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 34), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent2})
            v14.bar = ui.Bar({Name = "Bar", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 404), Size = UDim2.new(1, -56, 0, 14), Color = colors.Gold, Parent = parent})
            local v128 = {Name = "Next", Text = "", TextSize = 15, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 424), Size = UDim2.new(1, -40, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent}
            local values = table.clone(v128)
            values.FontFace = values.FontFace or fonts.Heavy
            values.TextColor3 = values.TextColor3 or colors.Text
            values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
            v14.next = ui.new("TextLabel", values)
            local v130 = {Name = "Best", Text = "", TextSize = 13, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 450), Size = UDim2.new(1, -40, 0, 18), FontFace = fonts.Bold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent}
            local values2 = table.clone(v130)
            values2.FontFace = values2.FontFace or fonts.Heavy
            values2.TextColor3 = values2.TextColor3 or colors.Text
            values2.TextXAlignment = values2.TextXAlignment or Enum.TextXAlignment.Left
            v14.best = ui.new("TextLabel", values2)
            local v132 = ui.Button({Name = "PlayerCard", Text = "PLAYER CARD", TextSize = 20, Style = "Dark", Size = UDim2.new(1, -32, 0, 52), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Parent = parent})
            v132.Instance.ZIndex = 3
            v132.Activated:Connect(
                function()
                    --[[
                      line: 364
                      upvalues:
                        a5 (copy, index: 1)
                    ]]
                    a5.MenuManager.Open("PlayerCard")
                end
            )
            local newUi = ui.new
            local v134 = {Name = "Ladder", Position = UDim2.fromOffset(336, 0), Size = UDim2.new(1, -336, 1, 0), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}

            if ui.Touch then
                scrollBarThickness = 0
            else
                scrollBarThickness = 6
            end

            v134.ScrollBarThickness = scrollBarThickness
            v134.ScrollBarImageColor3 = colors.TextMuted
            v134.ScrollBarImageTransparency = 0.4
            v134.ScrollingDirection = Enum.ScrollingDirection.Y
            v134.BorderSizePixel = 0
            v134.BackgroundTransparency = 1
            v134[1], v134[2] = ui.List(Enum.FillDirection.Vertical, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top), (ui.Padding(2, 12, 2, 2))
            v134.Parent = content
            v14.scroll = newUi("ScrollingFrame", v134)

            local function fade(a136: number, y: number, rotation: number)
                --[[
                  name: fade
                  line: 385
                  upvalues:
                    ui (copy, index: 1)
                    colors (copy, index: 2)
                    content (copy, index: 3)
                ]]
                local parent = ui.new("Frame", {Name = "Fade", BorderSizePixel = 0, ZIndex = 5, AnchorPoint = Vector2.new(0, y), Position = UDim2.new(0, 336, a136, 0), Size = UDim2.new(1, -348, 0, 34), BackgroundColor3 = colors.Panel, Parent = content})
                ui.new("UIGradient", {Rotation = rotation, Transparency = NumberSequence.new(0, 1), Parent = parent})
            end

            fade(0, 0, 90)
            fade(1, 1, 270)
            v14.rows = {}
            local endIndex = Ranks.Count()

            for rowKey = 1, endIndex do
                local v142 = Ranks.Get(rowKey)
                local ui2 = ui.new("Frame", {Name = "Rank_" .. v142.id, Size = UDim2.new(1, 0, 0, 112), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.25, LayoutOrder = endIndex - rowKey, (ui.Corner(theme.Radius.Large)), Parent = v14.scroll})
                local stroke = ui.Stroke(colors.Stroke, 2, 0.9)
                stroke.Parent = ui2
                local ui3 = ui.new("CanvasGroup", {Name = "EmblemHolder", BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(92, 92), Parent = ui2})
                RankArt.Emblem(rowKey, 92, {Parent = ui3})
                local name = ui.DisplayText({Name = "Name", TextSize = 30, StrokeThickness = 1.5, Position = UDim2.fromOffset(114, 16), Size = UDim2.fromOffset(200, 34), Text = string.upper(v142.name), TextXAlignment = Enum.TextXAlignment.Left, Parent = ui2})
                local parent3 = ui.new("Frame", {Name = "Trophies", Position = UDim2.fromOffset(114, 54), Size = UDim2.fromOffset(200, 24), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui2})
                RankArt.Trophy(20, {LayoutOrder = 1, Parent = parent3})
                local v148 = {Name = "N", TextSize = 20, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 24), Text = ui.FormatNumber(v142.trophies), FontFace = fonts.Display, Parent = parent3}
                local values3 = table.clone(v148)
                values3.FontFace = values3.FontFace or fonts.Heavy
                values3.TextColor3 = values3.TextColor3 or colors.Text
                values3.TextXAlignment = values3.TextXAlignment or Enum.TextXAlignment.Left
                ui.new("TextLabel", values3)
                local v150 = {Name = "State", Text = "", TextSize = 14, Position = UDim2.fromOffset(114, 80), Size = UDim2.fromOffset(200, 18), FontFace = fonts.Heavy, Parent = ui2}
                local values4 = table.clone(v150)
                values4.FontFace = values4.FontFace or fonts.Heavy
                values4.TextColor3 = values4.TextColor3 or colors.Text
                values4.TextXAlignment = values4.TextXAlignment or Enum.TextXAlignment.Left
                local state = ui.new("TextLabel", values4)
                local weapons = ui.new("Frame", {Name = "Weapons", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(1, -330, 0, 92), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = ui2})
                local v154 = {Name = "Note", Text = "", TextSize = 15, TextWrapped = true, Visible = false, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -18, 0.5, 0), Size = UDim2.new(1, -340, 0, 40), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = ui2}
                local values5 = table.clone(v154)
                values5.FontFace = values5.FontFace or fonts.Heavy
                values5.TextColor3 = values5.TextColor3 or colors.Text
                values5.TextXAlignment = values5.TextXAlignment or Enum.TextXAlignment.Left
                local note = ui.new("TextLabel", values5)
                v14.rows[rowKey] = {frame = ui2, stroke = stroke, emblemHolder = ui3, name = name, state = state, weapons = weapons, note = note}
            end
        end

        local v157 = nil

        local function hideInfo()
            --[[
              name: hideInfo
              line: 456
              upvalues:
                v157 (ref, index: 1)
            ]]
            if v157 then
                v157.root.Visible = false
            end
        end

        local function buildInfo()
            --[[
              name: buildInfo
              line: 461
              upvalues:
                v157 (ref,  index: 1)
                ui (copy, index: 2)
                colors (copy, index: 3)
                v13 (ref,  index: 4)
                hideInfo (copy, index: 5)
                theme (copy, index: 6)
                fonts (copy, index: 7)
                RankArt (copy, index: 8)
            ]]
            if v157 then
                return
            end

            v157 = {}
            v157.root = ui.new("TextButton", {Name = "ItemInfo", BackgroundTransparency = 0.35, Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 40, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = v13.Root})
            v157.root.Activated:Connect(hideInfo)
            local v160 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, ZIndex = 41, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(660, 392), Parent = v157.root})
            v157.card = v160
            ui.new("TextButton", {Name = "Swallow", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 41, Size = UDim2.fromScale(1, 1), Parent = v160})
            v157.tile = ui.new("Frame", {Name = "Tile", Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(210, 210), BackgroundColor3 = colors.PanelHi, ZIndex = 42, (ui.Corner(theme.Radius.Large)), Parent = v160})
            v157.glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 42, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(260, 260), Parent = v157.tile})
            v157.icon = ui.new("Frame", {Name = "Icon", ZIndex = 43, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(176, 176), Parent = v157.tile})
            v157.name = ui.DisplayText({Name = "Name", Text = "", TextSize = 38, StrokeThickness = 2, ZIndex = 42, Position = UDim2.fromOffset(252, 20), Size = UDim2.fromOffset(340, 42), TextXAlignment = Enum.TextXAlignment.Left, Parent = v160})
            local v161 = v157
            local v162 = {Name = "Sub", Text = "", TextSize = 15, ZIndex = 42, Position = UDim2.fromOffset(252, 64), Size = UDim2.fromOffset(390, 20), FontFace = fonts.Heavy, Parent = v160}
            local values = table.clone(v162)
            values.FontFace = values.FontFace or fonts.Heavy
            values.TextColor3 = values.TextColor3 or colors.Text
            values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
            v161.sub = ui.new("TextLabel", values)
            local v164 = v157
            local v165 = {Name = "Desc", Text = "", TextSize = 16, TextWrapped = true, ZIndex = 42, Position = UDim2.fromOffset(252, 92), Size = UDim2.fromOffset(390, 64), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextYAlignment = Enum.TextYAlignment.Top, Parent = v160}
            local values2 = table.clone(v165)
            values2.FontFace = values2.FontFace or fonts.Heavy
            values2.TextColor3 = values2.TextColor3 or colors.Text
            values2.TextXAlignment = values2.TextXAlignment or Enum.TextXAlignment.Left
            v164.desc = ui.new("TextLabel", values2)
            v157.stats = {}

            for statKey = 1, 4 do
                local v168 = (statKey - 1) * 18 + 162
                local v169 = {Text = "", TextSize = 12, ZIndex = 42, Name = "StatL" .. statKey, Position = UDim2.fromOffset(252, v168), Size = UDim2.fromOffset(92, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v160}
                local values3 = table.clone(v169)
                local v171 = values3.FontFace or fonts.Heavy
                values3.FontFace = v171
                local v172 = values3.TextColor3 or colors.Text
                values3.TextColor3 = v172
                local v173 = values3.TextXAlignment or Enum.TextXAlignment.Left
                values3.TextXAlignment = v173
                local label = ui.new("TextLabel", values3)
                local bar = ui.Bar({Stroke = false, Name = "StatB" .. statKey, Position = UDim2.fromOffset(348, v168 + 4), Size = UDim2.fromOffset(200, 8), Color = colors.Accent, Parent = v160})
                bar.Frame.ZIndex = 42
                bar.Fill.ZIndex = 43
                local v176 = {Text = "", TextSize = 12, ZIndex = 42, Name = "StatV" .. statKey, Position = UDim2.fromOffset(556, v168), Size = UDim2.fromOffset(84, 16), FontFace = fonts.Bold, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = v160}
                local values4 = table.clone(v176)
                values4.FontFace = values4.FontFace or fonts.Heavy
                values4.TextColor3 = values4.TextColor3 or colors.Text
                values4.TextXAlignment = values4.TextXAlignment or Enum.TextXAlignment.Left
                local ui2 = ui.new("TextLabel", values4)
                v157.stats[statKey] = {label = label, bar = bar, value = ui2}
            end

            v157.state = ui.new("Frame", {Name = "State", Position = UDim2.fromOffset(20, 248), Size = UDim2.fromOffset(620, 50), BackgroundColor3 = colors.PanelLo, BackgroundTransparency = 0.2, ZIndex = 42, (ui.Corner(theme.Radius.Medium)), Parent = v160})
            v157.stateEmblem = RankArt.Emblem(1, 38, {ZIndex = 43, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Parent = v157.state})
            local v179 = v157
            local v180 = {Name = "Text", Text = "", TextSize = 16, ZIndex = 43, Position = UDim2.fromOffset(56, 0), Size = UDim2.new(1, -66, 1, 0), FontFace = fonts.Heavy, Parent = v157.state}
            local values5 = table.clone(v180)
            values5.FontFace = values5.FontFace or fonts.Heavy
            values5.TextColor3 = values5.TextColor3 or colors.Text
            values5.TextXAlignment = values5.TextXAlignment or Enum.TextXAlignment.Left
            v179.stateText = ui.new("TextLabel", values5)
            v157.close = ui.Button({Name = "Close", Text = "CLOSE", TextSize = 20, Style = "Dark", Radius = 14, ZIndex = 42, Size = UDim2.fromOffset(200, 58), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -20, 1, -18), Parent = v160})
            v157.close.Activated:Connect(hideInfo)
        end

        local function statValue(a183, a184)
            --[[
              name: statValue
              line: 496
            ]]
            if a184.value then
                return a184.value
            end

            if type(a183.details) == "table" then
                for _, detail in a183.details do
                    if type(detail) == "table" then
                        if type(detail[1]) ~= "string" then
                            continue
                        end

                        local uppercaseText = string.upper(detail[1])

                        if uppercaseText ~= a184.label then
                            continue
                        end

                        return (tostring(detail[2]))
                    end
                end
            end

            return string.format("%d / 10", (math.floor((a184.frac * 10) + 0.5)))
        end

        v29 = function(id, a189)
            --[[
              line: 510
              upvalues:
                a5 (copy, index: 1)
                v13 (ref,  index: 2)
                buildInfo (copy, index: 3)
                v157 (ref,  index: 4)
                RankArt (copy, index: 5)
                colors (copy, index: 6)
                statValue (copy, index: 7)
                Ranks (copy, index: 8)
                theme (copy, index: 9)
                state (copy, index: 10)
                number (ref,  index: 11)
                ui (copy, index: 12)
            ]]
            local v190 = a5.WeaponInfo.Get(id)

            if not v190 or not v13 then
                return
            end

            buildInfo()
            v157.id = id
            local textColor3 = RankArt.Color(a189)
            local startValue = a5.WeaponInfo.CATEGORY_COLORS
                and a5.WeaponInfo.CATEGORY_COLORS[v190.category]
                or textColor3
            a5.WeaponIcon.Set(v157.icon, id, {spin = true, outline = true})
            a5.WeaponIcon.SetDim(v157.icon, false)
            v157.glow.ImageColor3 = startValue
            v157.name.Text = string.upper(v190.name)
            local sub = v157.sub
            local stringFormat = string.format
            local uppercaseText = string.upper((a5.WeaponInfo.CATEGORY_SINGULAR[v190.category]
                or v190.category
                or ""))
            local points = v190.points or 0
            local v197 = (v190.points or 0) ~= 1 and "S" or ""
            sub.Text = stringFormat("%s  ·  %d POINT%s", uppercaseText, points, v197)
            v157.sub.TextColor3 = startValue:Lerp(colors.TextDim, 0.3)
            local v198 = not a5.WeaponInfo.SpeedNote and "" or a5.WeaponInfo.SpeedNote(v190)
            v157.desc.Text = if v198 ~= "" then v198 .. " " .. (v190.description or "") else v190.description or ""
            local v199 = a5.WeaponInfo.Bars(v190)

            for v200, stat in v157.stats do
                local v202 = v199[v200]
                stat.label.Visible = v202 ~= nil
                stat.bar.Frame.Visible = v202 ~= nil
                stat.value.Visible = v202 ~= nil

                if v202 then
                    stat.label.Text = v202.label
                    stat.bar.Set(v202.frac, true)
                    stat.bar.SetColor(startValue)
                    stat.value.Text = statValue(v190, v202)
                end
            end

            RankArt.SetEmblem(v157.stateEmblem, a189)
            local uppercaseText2 = string.upper(Ranks.Get(a189).name)
            local economy = a5.Economy

            if economy and economy.Owns(id) then
                local v205 = economy.Level(id)
                v157.stateText.Text = string.format("OWNED  ·  LV %d", (math.max(v205, 1)))
                v157.stateText.TextColor3 = theme.Lighten(colors.Success, 0.1)
            else
                local v206
                local v207 = state.Profile or {}
                local number2 = tonumber(v207.rankBest) or 1
                local rankOf = Ranks.RankOf

                if number then
                    v206 = number
                else
                    local v210 = state.Profile or {}
                    v206 = math.max(0, (tonumber(v210.trophies) or tonumber(state.Get("Trophies")) or 0))
                end

                if a189 <= math.max(number2, rankOf(v206)) then
                    local v211 = 0
                    local v212 = 0

                    if economy then
                        v211, v212 = economy.Progress(id)
                    end

                    v157.stateText.Text = string.format("UNLOCKED AT %s  ·  %d / %d SHARDS  ·  FIND SHARDS IN DROPS", uppercaseText2, v211, v212)
                    v157.stateText.TextColor3 = colors.Text
                else
                    local v213

                    if number then
                        v213 = number
                    else
                        local v214 = state.Profile or {}
                        v213 = math.max(0, (tonumber(v214.trophies) or tonumber(state.Get("Trophies")) or 0))
                    end

                    v157.stateText.Text = string.format("REACH %s (%s TROPHIES) TO ADD IT TO YOUR DROPS", uppercaseText2, ui.FormatNumber((math.max(0, Ranks.Get(a189).trophies - v213))) .. " MORE")
                    v157.stateText.TextColor3 = textColor3
                end
            end

            v157.root.Visible = true
            ui.Pop(v157.card, 0.9, theme.Tween.PopSmall)
        end

        menuManager.Register(
            "Ranks",
            {
                open = (function()
                    --[[
                      name: open
                      line: 565
                      upvalues:
                        v13 (ref,  index: 1)
                        build (copy, index: 2)
                        a5 (copy, index: 3)
                        paint (copy, index: 4)
                        v15 (ref,  index: 5)
                        Ranks (copy, index: 6)
                        number (ref,  index: 7)
                        state (copy, index: 8)
                        v14 (copy, index: 9)
                        ui (copy, index: 10)
                    ]]
                    if not v13 then
                        build()
                    end

                    a5.SetHudHidden("Ranks", true)
                    paint()
                    v13:Open()
                    local v215 = v15
                    if not v215 then
                        local v216
                        local rankOf = Ranks.RankOf

                        if number then
                            v216 = number
                        else
                            local v218 = state.Profile or {}
                            v216 = math.max(0, (tonumber(v218.trophies) or tonumber(state.Get("Trophies")) or 0))
                        end

                        v215 = rankOf(v216)
                    end

                    v15 = nil

                    task.defer(
                        function()
                            --[[
                              line: 574
                              upvalues:
                                v215 (copy, index: 1)
                                Ranks (copy, index: 2)
                                v14 (copy, index: 3)
                                ui (copy, index: 4)
                            ]]
                            local v219 = (Ranks.Count() - v215) * 122
                            local v220 = v14.scroll.AbsoluteWindowSize.Y / math.max(0.01, ui.Scale)
                            v14.scroll.CanvasPosition = Vector2.new(0, (math.max(0, (v219 - (v220 / 2)) + 56)))
                        end
                    )

                    ui.Pop(v14.bigEmblem, 0.7)
                end),
                close = (function(a221)
                    --[[
                      name: close
                      line: 579
                      upvalues:
                        v157 (ref,  index: 1)
                        a5 (copy, index: 2)
                        number (ref,  index: 3)
                        v13 (ref,  index: 4)
                    ]]
                    if v157 then
                        v157.root.Visible = false
                    end

                    a5.SetHudHidden("Ranks", false)
                    number = nil
                    v13:Close(a221)
                end)
            }
        )

        local function refresh()
            --[[
              name: refresh
              line: 587
              upvalues:
                v13 (ref,  index: 1)
                menuManager (copy, index: 2)
                paint (copy, index: 3)
            ]]
            if v13 and menuManager.IsOpen("Ranks") then
                paint()
            end
        end

        state.ProfileChanged:Connect(refresh)

        state.AttrChanged:Connect(
            function(a223)
                --[[
                  line: 593
                  upvalues:
                    v13 (ref,  index: 1)
                    menuManager (copy, index: 2)
                    paint (copy, index: 3)
                ]]
                if (a223 == "Trophies" or a223 == "RankBest") and v13 and menuManager.IsOpen("Ranks") then
                    paint()
                end
            end
        )

        a5.RankRoad = {
            Focus = (function(a224)
                --[[
                  name: Focus
                  line: 601
                  upvalues:
                    v15 (ref, index: 1)
                ]]
                v15 = a224
            end),
            OpenAt = (function(a225)
                --[[
                  name: OpenAt
                  line: 604
                  upvalues:
                    v15 (ref,  index: 1)
                    menuManager (copy, index: 2)
                ]]
                v15 = a225
                menuManager.Open("Ranks")
            end)
        }

        a5.Debug.rankInfo = function(a226)
            --[[
              line: 610
              upvalues:
                v13 (ref,  index: 1)
                menuManager (copy, index: 2)
                a5 (copy, index: 3)
                v29 (ref,  index: 4)
            ]]
            local v227

            if not v13 or not menuManager.IsOpen("Ranks") then
                menuManager.Open("Ranks")
            end

            local economy = a5.Economy
            local v229 = v29
            local text = tostring(a226)

            if economy then
                v227 = economy.ItemRank((tostring(a226)))
            else
                v227 = 1
            end

            v229(text, v227)

            return true
        end

        a5.Debug.ranks = function(a231)
            --[[
              line: 618
              upvalues:
                number (ref,  index: 1)
                menuManager (copy, index: 2)
            ]]
            number = tonumber(a231)
            menuManager.Open("Ranks")

            return true
        end
    end)
}