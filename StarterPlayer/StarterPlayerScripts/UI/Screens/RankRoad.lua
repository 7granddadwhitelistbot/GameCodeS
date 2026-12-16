local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local Ranks = require(replicatedStorage.Shared.Ranks)
local Skins = require(replicatedStorage.Shared.Skins)
local RankArt = require(script.Parent.Parent.RankArt)
local SeasonTop = require(script.Parent.Parent.SeasonTop)
local v8 = {}
local color3 = Color3.fromRGB(255, 214, 110)

function v8.Init(a10)
    --[[
      name: Init
      line: 38
      upvalues:
        Ranks (copy, index: 1)
        workspace (copy, index: 2)
        color3 (copy, index: 3)
        RankArt (copy, index: 4)
        Skins (copy, index: 5)
        players (copy, index: 6)
        SeasonTop (copy, index: 7)
    ]]
    local ui = a10.UI
    local theme = a10.Theme
    local state = a10.State
    local menuManager = a10.MenuManager
    local colors = theme.Colors
    local fonts = theme.Fonts
    local economy = a10.Economy
    local v18 = nil
    local v19 = {}
    local v20 = nil
    local number = nil

    local function close()
        --[[
          name: close
          line: 48
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("Ranks")
    end

    local function trophies()
        --[[
          name: trophies
          line: 52
          upvalues:
            number (ref,  index: 1)
            state (copy, index: 2)
        ]]
        if number then
            return number
        end

        local v24 = state.Profile or {}

        return (math.max(0, (tonumber(v24.trophies) or tonumber(state.Get("Trophies")) or 0)))
    end

    local function best()
        --[[
          name: best
          line: 59
          upvalues:
            state (copy, index: 1)
            Ranks (copy, index: 2)
            number (ref,  index: 3)
        ]]
        local v26
        local v27 = state.Profile or {}
        local number2 = tonumber(v27.rankBest) or 1
        local rankOf = Ranks.RankOf

        if number then
            v26 = number
        else
            local v30 = state.Profile or {}
            v26 = math.max(0, (tonumber(v30.trophies) or tonumber(state.Get("Trophies")) or 0))
        end

        return (math.max(number2, rankOf(v26)))
    end

    local function season()
        --[[
          name: season
          line: 65
          upvalues:
            state (copy, index: 1)
        ]]
        local v32 = state.Profile or {}
        local ranked = v32.ranked

        if type(ranked) == "table" and type(ranked.season) == "string" then
            return ranked
        end

        return nil
    end

    local function timeLeft(number: number?)
        --[[
          name: timeLeft
          line: 69
          upvalues:
            workspace (copy, index: 1)
        ]]
        local v36
        local v37 = number - workspace:GetServerTimeNow()

        if number <= 0 then
            return ""
        end

        if v37 <= 0 then
            return "SEASON OVER"
        end

        if not (86400 <= v37) then
            return string.format("%dH LEFT", (math.max(1, (math.floor(v37 / 3600)))))
        end

        local flooredValue = math.floor(v37 / 86400)
        local stringFormat = string.format

        if flooredValue ~= 1 then
            v36 = "S"
        else
            v36 = ""
        end

        return stringFormat("%d DAY%s LEFT", flooredValue, v36)
    end

    local function seasonLabel(ranked)
        --[[
          name: seasonLabel
          line: 81
        ]]
        local v42 = string.match(tostring(ranked.season), "%d+")
        return string.format("SEASON %s  ·  %s", (v42 or string.upper(ranked.season)), string.upper((tostring(ranked.name
            or ""))))
    end

    local function label(a44)
        --[[
          name: label
          line: 86
          upvalues:
            fonts (copy, index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local values = table.clone(a44)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left

        return ui.new("TextLabel", values)
    end

    local v46 = nil

    local function weaponTile(parent, item, layoutOrder, a51: boolean, color, a53: number)
        --[[
          name: weaponTile
          line: 96
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
            a10 (copy, index: 4)
            economy (copy, index: 5)
            fonts (copy, index: 6)
            v46 (ref,  index: 7)
        ]]
        local newUi = ui.new
        local v55 = {Name = "W_" .. item, Text = "", AutoButtonColor = false, Selectable = true, Size = UDim2.fromOffset(100, 100), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.2, LayoutOrder = layoutOrder}
        local v56 = ui.Corner(theme.Radius.Large)
        local stroke = ui.Stroke
        local v58 = if a51 then color else colors.StrokeSoft
        local v59 = a51 and 0.35 or 0.4
        v55[1], v55[2] = v56, (stroke(v58, 1.5, v59))
        v55.Parent = parent
        local parent2 = newUi("TextButton", v55)
        local ui2 = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(54, 54), Parent = parent2})
        a10.WeaponIcon.Set(ui2, item, {outline = false})
        local v62 = economy and economy.Owns(item) or false
        a10.WeaponIcon.SetDim(ui2, not v62 and not a51)
        local v63 = {Name = "Name", TextSize = 13, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 59), Size = UDim2.new(1, -8, 0, 15), Text = string.upper(a10.WeaponInfo.Name(item)), TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent2}
        local values = table.clone(v63)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
        ui.new("TextLabel", values)
        local ui3 = ui.new("UIScale", {Scale = 1, Parent = parent2})

        parent2.MouseEnter:Connect(
            function()
                --[[
                  line: 126
                  upvalues:
                    ui (copy, index: 1)
                    a10 (copy, index: 2)
                    ui3 (copy, index: 3)
                    theme (copy, index: 4)
                ]]
                if not ui.Touch then
                    a10.Sounds.Play("Hover")
                    ui.Tween(ui3, theme.Tween.PopSmall, {Scale = 1.06})
                end
            end
        )

        parent2.MouseLeave:Connect(
            function()
                --[[
                  line: 132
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
                  line: 135
                  upvalues:
                    a10 (copy, index: 1)
                    v46 (ref,  index: 2)
                    item (copy, index: 3)
                    a53 (copy, index: 4)
                ]]
                a10.Sounds.Play("Click")
                v46(item, a53)
            end
        )

        local function status(text: string, textColor3, a69: number)
            --[[
              name: status
              line: 140
              upvalues:
                fonts (copy, index: 1)
                parent2 (copy, index: 2)
                colors (copy, index: 3)
                ui (copy, index: 4)
            ]]
            local v70 = {Name = "Status", TextSize = 11, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, a69), Size = UDim2.new(1, -8, 0, 13), Text = text, FontFace = fonts.Bold, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent2}
            local values = table.clone(v70)
            values.FontFace = values.FontFace or fonts.Heavy
            values.TextColor3 = values.TextColor3 or colors.Text
            values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
            ui.new("TextLabel", values)
        end

        if v62 then
            status("OWNED", theme.Lighten(colors.Success, 0.1), 78)
            return parent2
        end

        if not a51 or not economy then
            ui.Glyph("lock-closed", 16, colors.TextDim, {Name = "Lock", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 78), Parent = parent2})
            return parent2
        end

        local v72, v73 = economy.Progress(item)
        local v74 = ui.Bar({Name = "Shards", Stroke = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 77), Size = UDim2.fromOffset(70, 5), Color = color, Parent = parent2})
        local set = v74.Set
        local v76 = not (0 < v73) and 0 or v72 / v73
        set(v76, true)
        status(string.format("%d / %d", v72, v73), colors.TextDim, 84)

        return parent2
    end

    local function skinTile(parent, a79, layoutOrder: number, a81: boolean, imageColor3)
        --[[
          name: skinTile
          line: 169
          upvalues:
            a10 (copy, index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            fonts (copy, index: 5)
            menuManager (copy, index: 6)
        ]]
        local imageTransparency
        local text
        local v85 = a10.Skins and a10.Skins.Owns(a79.id) or false
        local newUi = ui.new
        local v87 = {Name = "S_" .. a79.id, Text = "", AutoButtonColor = false, Selectable = true, Size = UDim2.fromOffset(100, 100), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.2, LayoutOrder = layoutOrder}
        local v88 = ui.Corner(theme.Radius.Large)
        local stroke = ui.Stroke
        local v90 = if a81 then imageColor3 else colors.StrokeSoft
        local v91 = a81 and 0.1 or 0.4
        v87[1], v87[2] = v88, (stroke(v90, 2, v91))
        v87.Parent = parent
        local parent2 = newUi("TextButton", v87)
        local image = ui.Image
        local glow = ui.Assets.Icons.Glow
        local v95 = {Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 32), Size = UDim2.fromOffset(110, 80), ImageColor3 = imageColor3}

        if a81 then
            imageTransparency = 0.55
        else
            imageTransparency = 0.8
        end

        v95.ImageTransparency = imageTransparency
        v95.Parent = parent2
        image(glow, v95)
        local ui2 = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(60, 54), Parent = parent2})
        a10.WeaponIcon.Set(ui2, a79.weapon, {outline = false, skin = a79.id})
        a10.WeaponIcon.SetDim(ui2, not v85 and not a81)
        local v97 = {Name = "Name", TextSize = 13, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 59), Size = UDim2.new(1, -8, 0, 15), Text = string.upper(a79.name), TextColor3 = if a81 then imageColor3:Lerp(Color3.new(1, 1, 1), 0.25) else colors.TextDim}
        v97.TextXAlignment = Enum.TextXAlignment.Center
        v97.TextTruncate = Enum.TextTruncate.AtEnd
        v97.Parent = parent2

        local values = table.clone(v97)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
        ui.new("TextLabel", values).AutoLocalize = false
        local v99 = {Name = "Status", TextSize = 11, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 78), Size = UDim2.new(1, -8, 0, 13)}

        if v85 then
            text = "OWNED"
        else
            text = "RANK SKIN"
        end

        v99.Text = text
        v99.FontFace = fonts.Bold
        v99.TextColor3 = if v85 then theme.Lighten(colors.Success, 0.1) else imageColor3
        v99.TextXAlignment = Enum.TextXAlignment.Center
        v99.Parent = parent2
        local values2 = table.clone(v99)
        values2.FontFace = values2.FontFace or fonts.Heavy
        values2.TextColor3 = values2.TextColor3 or colors.Text
        values2.TextXAlignment = values2.TextXAlignment or Enum.TextXAlignment.Left
        ui.new("TextLabel", values2)
        local ui3 = ui.new("UIScale", {Scale = 1, Parent = parent2})

        parent2.MouseEnter:Connect(
            function()
                --[[
                  line: 214
                  upvalues:
                    ui (copy, index: 1)
                    a10 (copy, index: 2)
                    ui3 (copy, index: 3)
                    theme (copy, index: 4)
                ]]
                if not ui.Touch then
                    a10.Sounds.Play("Hover")
                    ui.Tween(ui3, theme.Tween.PopSmall, {Scale = 1.06})
                end
            end
        )

        parent2.MouseLeave:Connect(
            function()
                --[[
                  line: 220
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
                  line: 223
                  upvalues:
                    a10 (copy, index: 1)
                    menuManager (copy, index: 2)
                    a79 (copy, index: 3)
                ]]
                a10.Sounds.Play("Click")
                menuManager.Open("Skins", {weapon = a79.weapon, skin = a79.id})
            end
        )

        return parent2
    end

    local v102 = nil

    local function topTile(parent, layoutOrder: number)
        --[[
          name: topTile
          line: 232
          upvalues:
            ui (copy, index: 1)
            theme (copy, index: 2)
            color3 (copy, index: 3)
            RankArt (copy, index: 4)
            fonts (copy, index: 5)
            colors (copy, index: 6)
            a10 (copy, index: 7)
            v102 (ref,  index: 8)
        ]]
        local parent2 = ui.new("TextButton", {Name = "SeasonTop", Text = "", AutoButtonColor = false, Selectable = true, Size = UDim2.fromOffset(100, 100), BackgroundColor3 = Color3.fromRGB(46, 38, 20), BackgroundTransparency = 0.1, LayoutOrder = layoutOrder, ui.Corner(theme.Radius.Large), (ui.Stroke(color3, 2, 0.15)), Parent = parent})
        ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 34), Size = UDim2.fromOffset(110, 80), ImageColor3 = color3, Parent = parent2})
        RankArt.Trophy(40, {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), Parent = parent2})
        local v107 = {Name = "Name", Text = "TOP 100", TextSize = 15, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 58), Size = UDim2.new(1, -8, 0, 16), TextColor3 = color3, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent2}
        local values = table.clone(v107)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
        ui.new("TextLabel", values)
        local v109 = {Name = "Status", Text = "THIS SEASON", TextSize = 11, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 78), Size = UDim2.new(1, -8, 0, 13), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent2}
        local values2 = table.clone(v109)
        values2.FontFace = values2.FontFace or fonts.Heavy
        values2.TextColor3 = values2.TextColor3 or colors.Text
        values2.TextXAlignment = values2.TextXAlignment or Enum.TextXAlignment.Left
        ui.new("TextLabel", values2)
        local ui2 = ui.new("UIScale", {Scale = 1, Parent = parent2})

        parent2.MouseEnter:Connect(
            function()
                --[[
                  line: 251
                  upvalues:
                    ui (copy, index: 1)
                    a10 (copy, index: 2)
                    ui2 (copy, index: 3)
                    theme (copy, index: 4)
                ]]
                if not ui.Touch then
                    a10.Sounds.Play("Hover")
                    ui.Tween(ui2, theme.Tween.PopSmall, {Scale = 1.06})
                end
            end
        )

        parent2.MouseLeave:Connect(
            function()
                --[[
                  line: 257
                  upvalues:
                    ui (copy, index: 1)
                    ui2 (copy, index: 2)
                    theme (copy, index: 3)
                ]]
                ui.Tween(ui2, theme.Tween.Fast, {Scale = 1})
            end
        )

        parent2.Activated:Connect(
            function()
                --[[
                  line: 260
                  upvalues:
                    a10 (copy, index: 1)
                    v102 (ref,  index: 2)
                ]]
                a10.Sounds.Play("Click")
                v102("top")
            end
        )

        return parent2
    end

    local function paintRow(row, a114: number)
        --[[
          name: paintRow
          line: 267
          upvalues:
            Ranks (copy, index: 1)
            RankArt (copy, index: 2)
            state (copy, index: 3)
            number (ref,  index: 4)
            colors (copy, index: 5)
            Skins (copy, index: 6)
            skinTile (copy, index: 7)
            topTile (copy, index: 8)
            weaponTile (copy, index: 9)
            theme (copy, index: 10)
            ui (copy, index: 11)
        ]]
        local v115
        local v116
        local v117 = Ranks.Get(a114)
        local textColor3 = RankArt.Color(a114)
        local v119 = state.Profile or {}
        local number2 = tonumber(v119.rankBest) or 1
        local rankOf = Ranks.RankOf

        if number then
            v115 = number
        else
            local v122 = state.Profile or {}
            v115 = math.max(0, (tonumber(v122.trophies) or tonumber(state.Get("Trophies")) or 0))
        end

        local v123 = math.max(number2, rankOf(v115))

        if number then
            v116 = number
        else
            local v124 = state.Profile or {}
            v116 = math.max(0, (tonumber(v124.trophies) or tonumber(state.Get("Trophies")) or 0))
        end

        local v125 = a114 <= v123
        local v126 = a114 == Ranks.RankOf(v116)
        row.stroke.Color = if v126 then textColor3 else colors.Stroke
        row.stroke.Transparency = v126 and 0.15 or 0.9
        row.frame.BackgroundTransparency = v126 and 0.05 or 0.25
        row.name.TextColor3 = if v125 then textColor3 else colors.TextDim
        row.emblemHolder.GroupTransparency = v125 and 0 or 0.45

        for _, child in row.weapons:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local v129 = Skins.RankSkin(a114)
        if v129 then
            skinTile(row.weapons, v129, 100, v125, textColor3)
        end

        local v130 = false

        if a114 == Ranks.Count() then
            local ranked
            local v132 = state.Profile or {}
            local ranked2 = v132.ranked

            if type(ranked2) ~= "table" or type(ranked2.season) ~= "string" then
                ranked = nil
            else
                ranked = ranked2
            end

            v130 = ranked ~= nil
        end

        if v130 then
            topTile(row.weapons, 200)
        end

        if 0 < #v117.items or v129 or v130 then
            for layoutOrder, item in v117.items do
                weaponTile(row.weapons, item, layoutOrder, v125, textColor3, a114)
            end

            row.note.Visible = false
        else
            row.note.Visible = true
            local note = row.note
            local text = a114 ~= 1 and (a114 ~= Ranks.Count() and "A Rank Reward" or "The top rank")
                or "All starter weapons"
            note.Text = text
        end

        if v126 then
            row.state.Text = "YOU ARE HERE"
            row.state.TextColor3 = textColor3

            return
        end

        if v125 then
            row.state.Text = "REACHED"
            row.state.TextColor3 = theme.Lighten(colors.Success, 0.1)

            return
        end

        row.state.Text = string.format("%s TO GO", ui.FormatNumber(v117.trophies - v116))
        row.state.TextColor3 = colors.TextMuted
    end

    local function paint()
        --[[
          name: paint
          line: 313
          upvalues:
            number (ref,  index: 1)
            state (copy, index: 2)
            Ranks (copy, index: 3)
            RankArt (copy, index: 4)
            v19 (copy, index: 5)
            ui (copy, index: 6)
            seasonLabel (copy, index: 7)
            timeLeft (copy, index: 8)
            a10 (copy, index: 9)
            v18 (ref,  index: 10)
            paintRow (copy, index: 11)
        ]]
        local v139
        local ranked

        if number then
            v139 = number
        else
            local v141 = state.Profile or {}
            v139 = math.max(0, (tonumber(v141.trophies) or tonumber(state.Get("Trophies")) or 0))
        end

        local v142, v143, v144 = Ranks.Progress(v139)
        local v145 = RankArt.Color(v142)
        RankArt.SetEmblem(v19.bigEmblem, v142)
        v19.rankName.Text = string.upper(Ranks.Get(v142).name)
        v19.rankName.TextColor3 = v145
        v19.count.Text = ui.FormatNumber(v139)
        v19.bar.SetColor(v145)
        local set = v19.bar.Set
        local v147 = not v144 and 1 or v143 / v144
        set(v147, true)
        v19.next.Text = not v144 and "You reached the top rank"
            or string.format("%s more trophies to %s", ui.FormatNumber(v144 - v143), string.upper(Ranks.Get(v142 + 1).name))
        local v148 = state.Profile or {}
        local v149 = state.Profile or {}
        local ranked2 = v149.ranked

        if type(ranked2) ~= "table" or type(ranked2.season) ~= "string" then
            ranked = nil
        else
            ranked = ranked2
        end

        if ranked then
            local v151
            local seasonName = v19.seasonName
            local seasonInfo = v19.seasonInfo
            seasonName.Visible = true
            seasonInfo.Visible = true
            v19.seasonName.Text = seasonLabel(ranked)
            local v154 = (tonumber(ranked.minMatches) or 0) - (tonumber(ranked.matches) or 0)
            local v155 = timeLeft((tonumber(ranked.endsAt) or 0))
            local loc = a10.Loc

            if not (0 < v154) then
                v151 = loc.T("REWARD:") .. " " .. string.upper((tostring(ranked.season))) .. " " .. loc.T(string.upper(Ranks.Get((ranked.best
                    or 1)).name))
            else
                v151 = loc.T(string.format("%d MORE RANKED FOR A REWARD", v154))
            end

            if (ranked.best or 1) < Ranks.SEASON_TITLE_FROM and v154 <= 0 then
                v151 = loc.T("REACH SILVER FOR A REWARD")
            end

            v19.seasonInfo.Text = if v155 ~= "" then loc.T(v155) .. "  ·  " .. v151 else v151
            v19.best.Text = loc.T(string.format("BEST  %s", ui.FormatNumber((math.max(tonumber(v148.trophiesBest)
                or 0, v139))))) .. "  ·  " .. loc.T("SEASON BEST") .. "  " .. loc.T(string.upper(Ranks.Get((ranked.best
                or 1)).name))
            v18.Subtitle.Text = "Win matches to earn trophies. Your best rank this season earns its reward."
        else
            local seasonName = v19.seasonName
            local seasonInfo = v19.seasonInfo
            seasonName.Visible = false
            seasonInfo.Visible = false
            v19.best.Text = a10.Loc.T(string.format("BEST  %s", ui.FormatNumber((math.max(tonumber(v148.trophiesBest)
                or 0, v139)))))
        end

        v19.tabs.Instance.Visible = ranked ~= nil
        v19.glow.ImageColor3 = v145

        for v159, row in v19.rows do
            paintRow(row, v159)
        end
    end

    local function scrollTo(a162)
        --[[
          name: scrollTo
          line: 356
          upvalues:
            Ranks (copy, index: 1)
            v19 (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local v163 = (Ranks.Count() - a162) * 122
        local v164 = v19.scroll.AbsoluteWindowSize.Y / math.max(0.01, ui.Scale)
        v19.scroll.CanvasPosition = Vector2.new(0, (math.max(0, (v163 - (v164 / 2)) + 56)))
    end

    local function build()
        --[[
          name: build
          line: 364
          upvalues:
            v18 (ref,  index: 1)
            ui (copy, index: 2)
            a10 (copy, index: 3)
            close (copy, index: 4)
            v19 (copy, index: 5)
            fonts (copy, index: 6)
            color3 (copy, index: 7)
            colors (copy, index: 8)
            RankArt (copy, index: 9)
            v102 (ref,  index: 10)
            theme (copy, index: 11)
            Ranks (copy, index: 12)
        ]]
        local fonts2
        local scrollBarThickness
        v18 = ui.Window({Name = "Ranks", Title = "RANK ROAD", Subtitle = "Win matches to earn trophies. Ranks add new weapons to your drops and a rank skin of their own.", HeaderHeight = 80, Size = UDim2.fromOffset(1060, 660), Parent = a10.Canvas.Menus, OnCloseRequested = close})
        ui.SelectionRing(v18.Root)
        local content = v18.Content
        local parent = ui.Panel({Name = "You", BackgroundTransparency = 0.25, ClipsDescendants = true, Position = UDim2.fromOffset(0, 0), Size = UDim2.new(0, 320, 1, 0), Parent = content})
        v19.glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 200), Size = UDim2.fromOffset(440, 440), Parent = parent})
        local v170 = {Name = "Season", Text = "", TextSize = 18, Visible = false, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.new(1, -24, 0, 20), FontFace = fonts.Display, TextColor3 = color3, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent}
        local values = table.clone(v170)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
        v19.seasonName = ui.new("TextLabel", values)
        local v172 = {Name = "SeasonInfo", AutoLocalize = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 38), Size = UDim2.new(1, -24, 0, 16), Text = "", FontFace = fonts.Bold, TextSize = 13, TextScaled = true, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Center, Visible = false, ZIndex = 2, (ui.new("UITextSizeConstraint", {MaxTextSize = 13, MinTextSize = 9}))}
        v172.Parent = parent

        local values2 = table.clone(v172)
        values2.FontFace = values2.FontFace or fonts.Heavy
        values2.TextColor3 = values2.TextColor3 or colors.Text
        values2.TextXAlignment = values2.TextXAlignment or Enum.TextXAlignment.Left
        v19.seasonInfo = ui.new("TextLabel", values2)
        v19.bigEmblem = RankArt.Emblem(1, 210, {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 84), Parent = parent})
        v19.rankName = ui.DisplayText({Name = "RankName", Text = "", TextSize = 42, StrokeThickness = 2, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 304), Size = UDim2.new(1, -24, 0, 46), TextColor3 = colors.Text, Parent = parent})
        local parent2 = ui.new("Frame", {Name = "Count", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 356), Size = UDim2.new(1, -24, 0, 34), ZIndex = 2, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent})
        RankArt.Trophy(30, {LayoutOrder = 1, ZIndex = 2, Parent = parent2})
        v19.count = ui.new("TextLabel", {Name = "N", Text = "0", TextSize = 30, LayoutOrder = 2, ZIndex = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 34), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent2})
        v19.bar = ui.Bar({Name = "Bar", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 404), Size = UDim2.new(1, -56, 0, 14), Color = colors.Gold, Parent = parent})
        local v175 = {Name = "Next", Text = "", TextSize = 15, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 424), Size = UDim2.new(1, -40, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Center, Parent = parent}
        local values3 = table.clone(v175)
        values3.FontFace = values3.FontFace or fonts.Heavy
        values3.TextColor3 = values3.TextColor3 or colors.Text
        values3.TextXAlignment = values3.TextXAlignment or Enum.TextXAlignment.Left
        v19.next = ui.new("TextLabel", values3)
        local v177 = {Name = "Best", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 450), Size = UDim2.new(1, -24, 0, 18), Text = "", FontFace = fonts.Bold, TextSize = 13, TextScaled = true, (ui.new("UITextSizeConstraint", {MaxTextSize = 13, MinTextSize = 9}))}
        v177.TextColor3 = colors.TextMuted
        v177.TextXAlignment = Enum.TextXAlignment.Center
        v177.AutoLocalize = false
        v177.Parent = parent

        local values4 = table.clone(v177)
        values4.FontFace = values4.FontFace or fonts.Heavy
        values4.TextColor3 = values4.TextColor3 or colors.Text
        values4.TextXAlignment = values4.TextXAlignment or Enum.TextXAlignment.Left
        v19.best = ui.new("TextLabel", values4)
        local v179 = ui.Button({Name = "PlayerCard", Text = "PLAYER CARD", TextSize = 20, Style = "Dark", Size = UDim2.new(1, -32, 0, 52), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Parent = parent})
        v179.Instance.ZIndex = 3
        v179.Activated:Connect(
            function()
                --[[
                  line: 466
                  upvalues:
                    a10 (copy, index: 1)
                ]]
                a10.MenuManager.Open("PlayerCard")
            end
        )
        local newUi = ui.new
        local v181 = {Name = "Ladder", Position = UDim2.fromOffset(336, 0), Size = UDim2.new(1, -336, 1, 0), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}

        if ui.Touch then
            fonts2 = 0
            fonts2 = fonts
        else
            fonts2 = 6
            fonts2 = fonts
        end

        v181.ScrollBarThickness = fonts2
        v181.ScrollBarImageColor3 = colors.TextMuted
        v181.ScrollBarImageTransparency = 0.4
        v181.ScrollingDirection = Enum.ScrollingDirection.Y
        v181.BorderSizePixel = 0
        v181.BackgroundTransparency = 1
        v181[1], v181[2] = ui.List(Enum.FillDirection.Vertical, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top), (ui.Padding(2, 12, 2, 2))
        v181.Parent = content
        v19.scroll = newUi("ScrollingFrame", v181)

        local function fade(a183: number, y: number, rotation: number)
            --[[
              name: fade
              line: 487
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
                content (copy, index: 3)
            ]]
            local parent = ui.new("Frame", {Name = "Fade", BorderSizePixel = 0, ZIndex = 5, AnchorPoint = Vector2.new(0, y), Position = UDim2.new(0, 336, a183, 0), Size = UDim2.new(1, -348, 0, 34), BackgroundColor3 = colors.Panel, Parent = content})
            ui.new("UIGradient", {Rotation = rotation, Transparency = NumberSequence.new(0, 1), Parent = parent})

            return parent
        end

        v19.fades = {fade(0, 0, 90), (fade(1, 1, 270))}
        local v187 = ui.WindowCloseSize()

        v19.tabs = ui.Segmented(
            {
                Name = "Tabs",
                Width = 300,
                Height = 42,
                Visible = false,
                Options = {{id = "road", text = "RANK ROAD"}, {id = "top", text = "TOP 100"}},
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -(v187 + 30), 0, 18),
                Parent = v18.Header,
                OnSelect = (function(a188)
                    --[[
                      name: OnSelect
                      line: 514
                      upvalues:
                        a10 (copy, index: 1)
                        v102 (ref,  index: 2)
                    ]]
                    a10.Sounds.Play("Click")
                    v102(a188)
                end)
            }
        )

        v18.Subtitle.Size = UDim2.new(1, -(v187 + 380), 0, 20)
        v18.Subtitle.TextTruncate = Enum.TextTruncate.AtEnd
        local ui2 = ui.new("Frame", {Name = "Top", Visible = false, Position = UDim2.fromOffset(336, 0), Size = UDim2.new(1, -336, 1, 0), Parent = content})
        v19.topPane = ui2
        v19.topTitle = ui.DisplayText({Name = "Title", Text = "SEASON TOP 100", TextSize = 28, StrokeThickness = 1.5, Position = UDim2.fromOffset(4, 2), Size = UDim2.new(1, -230, 0, 32), TextColor3 = color3, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui2})
        local v190 = {Name = "Sub", AutoLocalize = false, Text = "", TextSize = 14, Position = UDim2.fromOffset(4, 36), Size = UDim2.new(1, -230, 0, 18), FontFace = fonts2.SemiBold, TextColor3 = colors.TextDim, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2}
        local values5 = table.clone(v190)
        values5.FontFace = values5.FontFace or fonts2.Heavy
        values5.TextColor3 = values5.TextColor3 or colors.Text
        values5.TextXAlignment = values5.TextXAlignment or Enum.TextXAlignment.Left
        v19.topSub = ui.new("TextLabel", values5)
        v19.youPill = ui.new("Frame", {Name = "You", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 6), Size = UDim2.fromOffset(210, 46), BackgroundColor3 = Color3.fromRGB(46, 38, 20), ui.Corner(theme.Radius.Pill), (ui.Stroke(color3, 2, 0.25)), Parent = ui2})
        local v192 = {Name = "T", Text = "", TextSize = 20, Size = UDim2.fromScale(1, 1), FontFace = fonts2.Display, TextColor3 = color3, TextXAlignment = Enum.TextXAlignment.Center, Parent = v19.youPill}
        local values6 = table.clone(v192)
        values6.FontFace = values6.FontFace or fonts2.Heavy
        values6.TextColor3 = values6.TextColor3 or colors.Text
        values6.TextXAlignment = values6.TextXAlignment or Enum.TextXAlignment.Left
        v19.youText = ui.new("TextLabel", values6)
        local newUi2 = ui.new
        local v195 = {Name = "List", Position = UDim2.fromOffset(0, 64), Size = UDim2.new(1, 0, 1, -64), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}

        if ui.Touch then
            scrollBarThickness = 0
        else
            scrollBarThickness = 6
        end

        v195.ScrollBarThickness = scrollBarThickness
        v195.ScrollBarImageColor3 = colors.TextMuted
        v195.ScrollBarImageTransparency = 0.4
        v195.ScrollingDirection = Enum.ScrollingDirection.Y
        v195.BorderSizePixel = 0
        v195.BackgroundTransparency = 1
        v195[1], v195[2] = ui.List(Enum.FillDirection.Vertical, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top), (ui.Padding(2, 12, 8, 2))
        v195.Parent = ui2
        v19.topScroll = newUi2("ScrollingFrame", v195)
        local v196 = {Name = "Empty", Text = "", TextSize = 18, TextWrapped = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -40, 0, 60), FontFace = fonts2.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Center, Parent = ui2}
        local values7 = table.clone(v196)
        values7.FontFace = values7.FontFace or fonts2.Heavy
        values7.TextColor3 = values7.TextColor3 or colors.Text
        values7.TextXAlignment = values7.TextXAlignment or Enum.TextXAlignment.Left
        v19.topEmpty = ui.new("TextLabel", values7)
        v19.topRows = {}
        v19.rows = {}
        v187 = Ranks.Count()

        for rowKey = 1, v187 do
            local v199 = Ranks.Get(rowKey)
            local ui3 = ui.new("Frame", {Name = "Rank_" .. v199.id, Size = UDim2.new(1, 0, 0, 112), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.25, LayoutOrder = v187 - rowKey, (ui.Corner(theme.Radius.Large)), Parent = v19.scroll})
            local stroke = ui.Stroke(colors.Stroke, 2, 0.9)
            stroke.Parent = ui3
            local ui4 = ui.new("CanvasGroup", {Name = "EmblemHolder", BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(92, 92), Parent = ui3})
            RankArt.Emblem(rowKey, 92, {Parent = ui4})
            local name = ui.DisplayText({Name = "Name", TextSize = 30, StrokeThickness = 1.5, Position = UDim2.fromOffset(114, 16), Size = UDim2.fromOffset(200, 34), Text = string.upper(v199.name), TextXAlignment = Enum.TextXAlignment.Left, Parent = ui3})
            local parent3 = ui.new("Frame", {Name = "Trophies", Position = UDim2.fromOffset(114, 54), Size = UDim2.fromOffset(200, 24), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui3})
            RankArt.Trophy(20, {LayoutOrder = 1, Parent = parent3})
            local v205 = {Name = "N", TextSize = 20, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 24), Text = ui.FormatNumber(v199.trophies), FontFace = fonts2.Display, Parent = parent3}
            local values8 = table.clone(v205)
            values8.FontFace = values8.FontFace or fonts2.Heavy
            values8.TextColor3 = values8.TextColor3 or colors.Text
            values8.TextXAlignment = values8.TextXAlignment or Enum.TextXAlignment.Left
            ui.new("TextLabel", values8)
            local v207 = {Name = "State", Text = "", TextSize = 14, Position = UDim2.fromOffset(114, 80), Size = UDim2.fromOffset(200, 18), FontFace = fonts2.Heavy, Parent = ui3}
            local values9 = table.clone(v207)
            values9.FontFace = values9.FontFace or fonts2.Heavy
            values9.TextColor3 = values9.TextColor3 or colors.Text
            values9.TextXAlignment = values9.TextXAlignment or Enum.TextXAlignment.Left
            local state = ui.new("TextLabel", values9)
            local weapons = ui.new("Frame", {Name = "Weapons", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(1, -330, 0, 92), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = ui3})
            local v211 = {Name = "Note", Text = "", TextSize = 15, TextWrapped = true, Visible = false, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -18, 0.5, 0), Size = UDim2.new(1, -340, 0, 40), FontFace = fonts2.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = ui3}
            local values10 = table.clone(v211)
            values10.FontFace = values10.FontFace or fonts2.Heavy
            values10.TextColor3 = values10.TextColor3 or colors.Text
            values10.TextXAlignment = values10.TextXAlignment or Enum.TextXAlignment.Left
            local note = ui.new("TextLabel", values10)
            v19.rows[rowKey] = {frame = ui3, stroke = stroke, emblemHolder = ui4, name = name, state = state, weapons = weapons, note = note}
        end
    end

    local v214 = {Color3.fromRGB(255, 206, 92), Color3.fromRGB(196, 204, 216), Color3.fromRGB(214, 140, 84)}

    local function topRow(layoutOrder: number)
        --[[
          name: topRow
          line: 612
          upvalues:
            v19 (copy, index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            v214 (copy, index: 5)
            fonts (copy, index: 6)
            RankArt (copy, index: 7)
        ]]
        local backgroundTransparency

        if const topRow = v19.topRows[layoutOrder] then
            return topRow
        end

        local newUi = ui.new
        local v220 = {Name = "Row" .. layoutOrder, Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = colors.Panel}

        if layoutOrder % 2 ~= 1 then
            backgroundTransparency = 0.35
        else
            backgroundTransparency = 0.2
        end

        v220.BackgroundTransparency = backgroundTransparency
        v220.LayoutOrder = layoutOrder
        v220[1] = (ui.Corner(theme.Radius.Medium))
        v220.Parent = v19.topScroll
        local ui2 = newUi("Frame", v220)
        local stroke = ui.Stroke(colors.Ally, 2, 0)
        stroke.Parent = ui2
        stroke.Enabled = false
        local displayText = ui.DisplayText
        local v224 = {Name = "Place", TextSize = 22, StrokeThickness = 1, Position = UDim2.fromOffset(6, 0), Size = UDim2.new(0, 60, 1, 0), Text = "#" .. layoutOrder, TextColor3 = v214[layoutOrder]
            or colors.Text, Parent = ui2}
        local place = displayText(v224)
        local img = ui.new("ImageLabel", {Name = "Head", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 72, 0.5, 0), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = colors.PanelHi, ScaleType = Enum.ScaleType.Crop, (ui.Corner(UDim.new(0.25, 0))), Parent = ui2})
        local v227 = {Name = "Name", Text = "", TextSize = 20, Position = UDim2.fromOffset(128, 0), Size = UDim2.new(1, -440, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2}
        local values = table.clone(v227)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left

        local name = ui.new("TextLabel", values)
        name.AutoLocalize = false
        local emblem = RankArt.Emblem(1, 38, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(1, -300, 0.5, 0), Parent = ui2})
        local v231 = {Name = "Rank", Text = "", TextSize = 15, Position = UDim2.new(1, -256, 0, 0), Size = UDim2.fromOffset(120, 56), FontFace = fonts.Heavy, Parent = ui2}
        local values2 = table.clone(v231)
        values2.FontFace = values2.FontFace or fonts.Heavy
        values2.TextColor3 = values2.TextColor3 or colors.Text
        values2.TextXAlignment = values2.TextXAlignment or Enum.TextXAlignment.Left
        local rank = ui.new("TextLabel", values2)
        local parent = ui.new("Frame", {Name = "Value", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 0), Size = UDim2.new(0, 130, 1, 0), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = ui2})
        RankArt.Trophy(22, {LayoutOrder = 1, Parent = parent})
        local v235 = {frame = ui2, stroke = stroke, place = place, img = img, name = name, emblem = emblem, rank = rank, value = ui.new("TextLabel", {Name = "N", Text = "", TextSize = 22, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 28), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent})}
        v19.topRows[layoutOrder] = v235

        return v235
    end

    local function paintTop(a237)
        --[[
          name: paintTop
          line: 659
          upvalues:
            v19 (copy, index: 1)
            state (copy, index: 2)
            a10 (copy, index: 3)
            seasonLabel (copy, index: 4)
            timeLeft (copy, index: 5)
            players (copy, index: 6)
            topRow (copy, index: 7)
            Ranks (copy, index: 8)
            RankArt (copy, index: 9)
            ui (copy, index: 10)
            colors (copy, index: 11)
            SeasonTop (copy, index: 12)
            number (ref,  index: 13)
        ]]
        local ranked
        local list
        local v240

        if not v19.topPane then
            return
        end

        local v241 = state.Profile or {}
        local ranked2 = v241.ranked

        if type(ranked2) ~= "table" or type(ranked2.season) ~= "string" then
            ranked = nil
        else
            ranked = ranked2
        end

        if type(a237) ~= "table" or type(a237.list) ~= "table" then
            list = nil
        else
            list = a237.list
        end

        v19.topSub.Text = if ranked then string.format("%s  ·  %s  ·  %s", a10.Loc.T(seasonLabel(ranked)), a10.Loc.T("the best trophy counts this season"), a10.Loc.T(timeLeft(tonumber(ranked.endsAt)
            or 0))) else a10.Loc.T("The best trophy counts this season")
        local userId = players.LocalPlayer.UserId
        local endIndex = not list and 0 or math.min(#list, 100)

        for index = 1, endIndex do
            local image
            local v247 = list[index]
            local v248 = topRow(index)
            v248.frame.Visible = true
            local number2 = tonumber(v247.value) or 0
            local v250 = Ranks.RankOf(number2)
            local number3 = tonumber(v247.userId) or 0
            v248.name.Text = tostring((v247.name or "?"))
            local img = v248.img

            if not (0 < number3) then
                image = ""
            else
                image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=60&h=60", number3)
            end

            img.Image = image
            RankArt.SetEmblem(v248.emblem, v250)
            v248.rank.Text = string.upper(Ranks.Get(v250).name)
            v248.rank.TextColor3 = RankArt.Color(v250)
            v248.value.Text = ui.FormatNumber(number2)
            local enabled = number3 == userId
            v248.stroke.Enabled = enabled
            v248.frame.BackgroundColor3 = if enabled then Color3.fromRGB(28, 44, 70) else colors.Panel
        end

        for topRowKey = endIndex + 1, #v19.topRows do
            v19.topRows[topRowKey].frame.Visible = false
        end

        local topEmpty = v19.topEmpty
        local visible = endIndex == 0
        topEmpty.Visible = visible
        v19.topEmpty.Text = a237 ~= nil and "Nobody is on the board yet.\nWin ranked matches to be the first."
            or "Loading the season's top 100..."

        if const v257 = SeasonTop.PlaceOf(a237, userId) then
            v19.youText.Text = string.format("YOU  #%d", v257)
            return
        end

        if not (100 <= endIndex) then
            v19.youText.Text = "WIN TO GET ON IT"
            return
        end

        local number4 = tonumber(list[100].value) or 0

        if number then
            v240 = number
        else
            local v259 = state.Profile or {}
            v240 = math.max(0, (tonumber(v259.trophies) or tonumber(state.Get("Trophies")) or 0))
        end

        local v260 = number4 - v240 + 1
        v19.youText.Text = string.format("%s TO #100", ui.FormatNumber((math.max(1, v260))))
    end

    local v261 = "road"

    v102 = function(a262)
        --[[
          line: 704
          upvalues:
            v18 (ref,  index: 1)
            v261 (ref,  index: 2)
            state (copy, index: 3)
            v19 (copy, index: 4)
            paintTop (copy, index: 5)
            SeasonTop (copy, index: 6)
            menuManager (copy, index: 7)
        ]]
        local v263

        if not v18 then
            return
        end

        local v264, ranked
        local ranked2
        local v267, v268, v269, v270 = false, false, false, false

        if a262 ~= "top" then
            v270 = true
        else
            v264 = state.Profile
            v264 = v264 or {}
            v267 = true
        end

        if v267 then
            ranked = v264.ranked

            if type(ranked) ~= "table" then
                v268 = true
            elseif type(ranked.season) ~= "string" then
                v268 = true
            else
                ranked2 = ranked
                v269 = true
            end
        end

        if v268 then
            ranked2 = nil
            v269 = true
        end

        if v269 then
            if ranked2 then
                v263 = "top"
            else
                v270 = true
            end
        end

        if v270 then
            v263 = "road"
        end

        v261 = v263
        v19.tabs:Set(v261)
        local scroll = v19.scroll
        scroll.Visible = v261 == "road"

        for _, fade in v19.fades do
            fade.Visible = v261 == "road"
        end

        local topPane = v19.topPane
        local visible = v261 == "top"
        topPane.Visible = visible

        if v261 == "top" then
            paintTop(SeasonTop.Peek())

            task.spawn(
                function()
                    --[[
                      line: 717
                      upvalues:
                        SeasonTop (copy, index: 1)
                        v261 (ref,  index: 2)
                        menuManager (copy, index: 3)
                        paintTop (copy, index: 4)
                    ]]
                    local v276 = SeasonTop.Get(30)

                    if v261 == "top" and menuManager.IsOpen("Ranks") then
                        paintTop(v276)
                    end
                end
            )
        end
    end

    SeasonTop.Changed:Connect(
        function(a277)
            --[[
              line: 725
              upvalues:
                v18 (ref,  index: 1)
                v261 (ref,  index: 2)
                menuManager (copy, index: 3)
                paintTop (copy, index: 4)
            ]]
            if v18 and v261 == "top" and menuManager.IsOpen("Ranks") then
                paintTop(a277)
            end
        end
    )

    local v278 = nil

    local function hideInfo()
        --[[
          name: hideInfo
          line: 733
          upvalues:
            v278 (ref, index: 1)
        ]]
        if v278 then
            v278.root.Visible = false
        end
    end

    local function buildInfo()
        --[[
          name: buildInfo
          line: 738
          upvalues:
            v278 (ref,  index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            v18 (ref,  index: 4)
            hideInfo (copy, index: 5)
            theme (copy, index: 6)
            fonts (copy, index: 7)
            RankArt (copy, index: 8)
        ]]
        if v278 then
            return
        end

        v278 = {}
        v278.root = ui.new("TextButton", {Name = "ItemInfo", BackgroundTransparency = 0.35, Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 40, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = v18.Root})
        v278.root.Activated:Connect(hideInfo)
        local v281 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, ZIndex = 41, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(660, 392), Parent = v278.root})
        v278.card = v281
        ui.new("TextButton", {Name = "Swallow", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 41, Size = UDim2.fromScale(1, 1), Parent = v281})
        v278.tile = ui.new("Frame", {Name = "Tile", Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(210, 210), BackgroundColor3 = colors.PanelHi, ZIndex = 42, (ui.Corner(theme.Radius.Large)), Parent = v281})
        v278.glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 42, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(260, 260), Parent = v278.tile})
        v278.icon = ui.new("Frame", {Name = "Icon", ZIndex = 43, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(176, 176), Parent = v278.tile})
        v278.name = ui.DisplayText({Name = "Name", Text = "", TextSize = 38, StrokeThickness = 2, ZIndex = 42, Position = UDim2.fromOffset(252, 20), Size = UDim2.fromOffset(340, 42), TextXAlignment = Enum.TextXAlignment.Left, Parent = v281})
        local v282 = v278
        local v283 = {Name = "Sub", Text = "", TextSize = 15, ZIndex = 42, Position = UDim2.fromOffset(252, 64), Size = UDim2.fromOffset(390, 20), FontFace = fonts.Heavy, Parent = v281}
        local values = table.clone(v283)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
        v282.sub = ui.new("TextLabel", values)
        local v285 = v278
        local v286 = {Name = "Desc", Text = "", TextSize = 16, TextWrapped = true, ZIndex = 42, Position = UDim2.fromOffset(252, 92), Size = UDim2.fromOffset(390, 64), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextYAlignment = Enum.TextYAlignment.Top, Parent = v281}
        local values2 = table.clone(v286)
        values2.FontFace = values2.FontFace or fonts.Heavy
        values2.TextColor3 = values2.TextColor3 or colors.Text
        values2.TextXAlignment = values2.TextXAlignment or Enum.TextXAlignment.Left
        v285.desc = ui.new("TextLabel", values2)
        v278.stats = {}

        for statKey = 1, 4 do
            local v289 = (statKey - 1) * 18 + 162
            local v290 = {Text = "", TextSize = 12, ZIndex = 42, Name = "StatL" .. statKey, Position = UDim2.fromOffset(252, v289), Size = UDim2.fromOffset(92, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v281}
            local values3 = table.clone(v290)
            local v292 = values3.FontFace or fonts.Heavy
            values3.FontFace = v292
            local v293 = values3.TextColor3 or colors.Text
            values3.TextColor3 = v293
            local v294 = values3.TextXAlignment or Enum.TextXAlignment.Left
            values3.TextXAlignment = v294
            local label = ui.new("TextLabel", values3)
            local bar = ui.Bar({Stroke = false, Name = "StatB" .. statKey, Position = UDim2.fromOffset(348, v289 + 4), Size = UDim2.fromOffset(200, 8), Color = colors.Accent, Parent = v281})
            bar.Frame.ZIndex = 42
            bar.Fill.ZIndex = 43
            local v297 = {Text = "", TextSize = 12, ZIndex = 42, Name = "StatV" .. statKey, Position = UDim2.fromOffset(556, v289), Size = UDim2.fromOffset(84, 16), FontFace = fonts.Bold, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = v281}
            local values4 = table.clone(v297)
            values4.FontFace = values4.FontFace or fonts.Heavy
            values4.TextColor3 = values4.TextColor3 or colors.Text
            values4.TextXAlignment = values4.TextXAlignment or Enum.TextXAlignment.Left
            local ui2 = ui.new("TextLabel", values4)
            v278.stats[statKey] = {label = label, bar = bar, value = ui2}
        end

        v278.state = ui.new("Frame", {Name = "State", Position = UDim2.fromOffset(20, 248), Size = UDim2.fromOffset(620, 50), BackgroundColor3 = colors.PanelLo, BackgroundTransparency = 0.2, ZIndex = 42, (ui.Corner(theme.Radius.Medium)), Parent = v281})
        v278.stateEmblem = RankArt.Emblem(1, 38, {ZIndex = 43, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Parent = v278.state})
        local v300 = v278
        local v301 = {Name = "Text", Text = "", TextSize = 16, ZIndex = 43, Position = UDim2.fromOffset(56, 0), Size = UDim2.new(1, -66, 1, 0), FontFace = fonts.Heavy, Parent = v278.state}
        local values5 = table.clone(v301)
        values5.FontFace = values5.FontFace or fonts.Heavy
        values5.TextColor3 = values5.TextColor3 or colors.Text
        values5.TextXAlignment = values5.TextXAlignment or Enum.TextXAlignment.Left
        v300.stateText = ui.new("TextLabel", values5)
        v278.close = ui.Button({Name = "Close", Text = "CLOSE", TextSize = 20, Style = "Dark", Radius = 14, ZIndex = 42, Size = UDim2.fromOffset(200, 58), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -20, 1, -18), Parent = v281})
        v278.close.Activated:Connect(hideInfo)
    end

    local function statValue(a304, a305)
        --[[
          name: statValue
          line: 773
        ]]
        if a305.value then
            return a305.value
        end

        if type(a304.details) == "table" then
            for _, detail in a304.details do
                if type(detail) == "table" then
                    if type(detail[1]) ~= "string" then
                        continue
                    end

                    local uppercaseText = string.upper(detail[1])

                    if uppercaseText ~= a305.label then
                        continue
                    end

                    return (tostring(detail[2]))
                end
            end
        end

        return string.format("%d / 10", (math.floor((a305.frac * 10) + 0.5)))
    end

    v46 = function(id, a310)
        --[[
          line: 787
          upvalues:
            a10 (copy, index: 1)
            v18 (ref,  index: 2)
            buildInfo (copy, index: 3)
            v278 (ref,  index: 4)
            RankArt (copy, index: 5)
            colors (copy, index: 6)
            statValue (copy, index: 7)
            Ranks (copy, index: 8)
            theme (copy, index: 9)
            state (copy, index: 10)
            number (ref,  index: 11)
            ui (copy, index: 12)
        ]]
        local v311 = a10.WeaponInfo.Get(id)

        if not v311 or not v18 then
            return
        end

        buildInfo()
        v278.id = id
        local textColor3 = RankArt.Color(a310)
        local startValue = a10.WeaponInfo.CATEGORY_COLORS
            and a10.WeaponInfo.CATEGORY_COLORS[v311.category]
            or textColor3
        a10.WeaponIcon.Set(v278.icon, id, {spin = true, outline = true})
        a10.WeaponIcon.SetDim(v278.icon, false)
        v278.glow.ImageColor3 = startValue
        v278.name.Text = string.upper(v311.name)
        local sub = v278.sub
        local stringFormat = string.format
        local uppercaseText = string.upper((a10.WeaponInfo.CATEGORY_SINGULAR[v311.category]
            or v311.category
            or ""))
        local points = v311.points or 0
        local v318 = (v311.points or 0) ~= 1 and "S" or ""
        sub.Text = stringFormat("%s  ·  %d POINT%s", uppercaseText, points, v318)
        v278.sub.TextColor3 = startValue:Lerp(colors.TextDim, 0.3)
        local v319 = not a10.WeaponInfo.SpeedNote and "" or a10.WeaponInfo.SpeedNote(v311)
        v278.desc.Text = if v319 ~= "" then v319 .. " " .. (v311.description or "") else v311.description or ""
        local v320 = a10.WeaponInfo.Bars(v311)

        for v321, stat in v278.stats do
            local v323 = v320[v321]
            stat.label.Visible = v323 ~= nil
            stat.bar.Frame.Visible = v323 ~= nil
            stat.value.Visible = v323 ~= nil

            if v323 then
                stat.label.Text = v323.label
                stat.bar.Set(v323.frac, true)
                stat.bar.SetColor(startValue)
                stat.value.Text = statValue(v311, v323)
            end
        end

        RankArt.SetEmblem(v278.stateEmblem, a310)
        local uppercaseText2 = string.upper(Ranks.Get(a310).name)
        local economy = a10.Economy

        if economy and economy.Owns(id) then
            local v326 = economy.Level(id)
            v278.stateText.Text = string.format("OWNED  ·  LV %d", (math.max(v326, 1)))
            v278.stateText.TextColor3 = theme.Lighten(colors.Success, 0.1)
        else
            local v327
            local v328 = state.Profile or {}
            local number2 = tonumber(v328.rankBest) or 1
            local rankOf = Ranks.RankOf

            if number then
                v327 = number
            else
                local v331 = state.Profile or {}
                v327 = math.max(0, (tonumber(v331.trophies) or tonumber(state.Get("Trophies")) or 0))
            end

            if a310 <= math.max(number2, rankOf(v327)) then
                local v332 = 0
                local v333 = 0

                if economy then
                    v332, v333 = economy.Progress(id)
                end

                v278.stateText.Text = string.format("UNLOCKED AT %s  ·  %d / %d SHARDS  ·  FIND SHARDS IN DROPS", uppercaseText2, v332, v333)
                v278.stateText.TextColor3 = colors.Text
            else
                local v334

                if number then
                    v334 = number
                else
                    local v335 = state.Profile or {}
                    v334 = math.max(0, (tonumber(v335.trophies) or tonumber(state.Get("Trophies")) or 0))
                end

                v278.stateText.Text = string.format("REACH %s (%s TROPHIES) TO ADD IT TO YOUR DROPS", uppercaseText2, ui.FormatNumber((math.max(0, Ranks.Get(a310).trophies - v334))) .. " MORE")
                v278.stateText.TextColor3 = textColor3
            end
        end

        v278.root.Visible = true
        ui.Pop(v278.card, 0.9, theme.Tween.PopSmall)
    end

    menuManager.Register(
        "Ranks",
        {
            open = (function()
                --[[
                  name: open
                  line: 842
                  upvalues:
                    v18 (ref,  index: 1)
                    build (copy, index: 2)
                    a10 (copy, index: 3)
                    paint (copy, index: 4)
                    v102 (ref,  index: 5)
                    v20 (ref,  index: 6)
                    Ranks (copy, index: 7)
                    number (ref,  index: 8)
                    state (copy, index: 9)
                    v19 (copy, index: 10)
                    ui (copy, index: 11)
                ]]
                if not v18 then
                    build()
                end

                a10.SetHudHidden("Ranks", true)
                paint()
                local v336 = v102
                local v337 = a10.PendingRankTab == "top" and v20 == nil and "top" or "road"
                v336(v337)
                a10.PendingRankTab = nil
                v18:Open()
                local v338 = v20
                if not v338 then
                    local v339
                    local rankOf = Ranks.RankOf

                    if number then
                        v339 = number
                    else
                        local v341 = state.Profile or {}
                        v339 = math.max(0, (tonumber(v341.trophies) or tonumber(state.Get("Trophies")) or 0))
                    end

                    v338 = rankOf(v339)
                end

                v20 = nil

                task.defer(
                    function()
                        --[[
                          line: 854
                          upvalues:
                            v338 (copy, index: 1)
                            Ranks (copy, index: 2)
                            v19 (copy, index: 3)
                            ui (copy, index: 4)
                        ]]
                        local v342 = (Ranks.Count() - v338) * 122
                        local v343 = v19.scroll.AbsoluteWindowSize.Y / math.max(0.01, ui.Scale)
                        v19.scroll.CanvasPosition = Vector2.new(0, (math.max(0, (v342 - (v343 / 2)) + 56)))
                    end
                )

                ui.Pop(v19.bigEmblem, 0.7)
            end),
            close = (function(a344)
                --[[
                  name: close
                  line: 859
                  upvalues:
                    v278 (ref,  index: 1)
                    a10 (copy, index: 2)
                    number (ref,  index: 3)
                    v18 (ref,  index: 4)
                ]]
                if v278 then
                    v278.root.Visible = false
                end

                a10.SetHudHidden("Ranks", false)
                number = nil
                v18:Close(a344)
            end)
        }
    )

    local function refresh()
        --[[
          name: refresh
          line: 867
          upvalues:
            v18 (ref,  index: 1)
            menuManager (copy, index: 2)
            paint (copy, index: 3)
        ]]
        if v18 and menuManager.IsOpen("Ranks") then
            paint()
        end
    end

    state.ProfileChanged:Connect(refresh)

    state.AttrChanged:Connect(
        function(a346)
            --[[
              line: 873
              upvalues:
                v18 (ref,  index: 1)
                menuManager (copy, index: 2)
                paint (copy, index: 3)
            ]]
            if (a346 == "Trophies" or a346 == "RankBest") and v18 and menuManager.IsOpen("Ranks") then
                paint()
            end
        end
    )

    a10.RankRoad = {
        Focus = (function(a347)
            --[[
              name: Focus
              line: 881
              upvalues:
                v20 (ref, index: 1)
            ]]
            v20 = a347
        end),
        OpenAt = (function(a348)
            --[[
              name: OpenAt
              line: 884
              upvalues:
                v20 (ref,  index: 1)
                menuManager (copy, index: 2)
            ]]
            v20 = a348
            menuManager.Open("Ranks")
        end),
        OpenTop = (function()
            --[[
              name: OpenTop
              line: 888
              upvalues:
                a10 (copy, index: 1)
                menuManager (copy, index: 2)
            ]]
            a10.PendingRankTab = "top"
            menuManager.Open("Ranks")
        end)
    }

    a10.Debug.rankInfo = function(a349)
        --[[
          line: 894
          upvalues:
            v18 (ref,  index: 1)
            menuManager (copy, index: 2)
            a10 (copy, index: 3)
            v46 (ref,  index: 4)
        ]]
        local v350

        if not v18 or not menuManager.IsOpen("Ranks") then
            menuManager.Open("Ranks")
        end

        local economy = a10.Economy
        local v352 = v46
        local text = tostring(a349)

        if economy then
            v350 = economy.ItemRank((tostring(a349)))
        else
            v350 = 1
        end

        v352(text, v350)

        return true
    end

    a10.Debug.seasonTop = function(a354, a355)
        --[[
          line: 903
          upvalues:
            players (copy, index: 1)
            SeasonTop (copy, index: 2)
            a10 (copy, index: 3)
            menuManager (copy, index: 4)
            v102 (ref,  index: 5)
        ]]
        local list = {}
        local value = 3500
        local random = Random.new(11)

        for index = 1, math.clamp((tonumber(a354) or 100), 0, 100) do
            local v360 = index == tonumber(a355)
            local v361 = {userId = if v360 then players.LocalPlayer.UserId else index * 7919 + 1000, name = if v360 then players.LocalPlayer.DisplayName else "Player" .. index}
            v361.value = value
            table.insert(list, v361)
            value = math.max(701, value - random:NextInteger(3, 30))
        end

        SeasonTop.SetMock({season = "s1", name = "LONG NIGHT", list = list, at = os.time()})
        a10.PendingRankTab = "top"

        if menuManager.IsOpen("Ranks") then
            v102("top")
        else
            menuManager.Open("Ranks")
        end

        return #list
    end

    a10.Debug.ranks = function(a362)
        --[[
          line: 921
          upvalues:
            number (ref,  index: 1)
            menuManager (copy, index: 2)
        ]]
        number = tonumber(a362)
        menuManager.Open("Ranks")

        return true
    end
end

return v8