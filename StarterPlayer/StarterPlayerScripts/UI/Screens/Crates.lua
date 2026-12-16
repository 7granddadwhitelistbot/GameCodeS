local guiService = game:GetService("GuiService")
local runService = game:GetService("RunService")
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local CratePreview = require(script.Parent:WaitForChild("CratePreview"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local v6 = {}
local mockPrice = {single = 249, triple = 724}

local function hex(a9)
    --[[
      name: hex
      line: 48
    ]]
    return string.format("#%02X%02X%02X", math.floor((a9.R * 255) + 0.5), math.floor((a9.G * 255) + 0.5), (math.floor((a9.B * 255) + 0.5)))
end

local function fmtLeft(a11)
    --[[
      name: fmtLeft
      line: 53
    ]]
    local v12 = math.max(0, (math.floor(a11)))
    local v13 = v12 // 86400
    local v14 = v12 % 86400 // 3600
    local v15 = v12 % 3600 // 60
    local v16 = v12 % 60

    if not (0 < v13) then
        return string.format("%02d:%02d:%02d", v14, v15, v16)
    end

    return string.format("%dD %dH", v13, v14)
end

local function titleCase(text: string)
    --[[
      name: titleCase
      line: 63
    ]]
    return (string.gsub(
        string.lower(text),
        "(%a)([%w']*)",
        function(capture: string, capture2: string)
            --[[
              line: 64
            ]]
            return string.upper(capture) .. capture2
        end
    ))
end

function v6.Init(a21)
    --[[
      name: Init
      line: 69
      upvalues:
        fmtLeft (copy, index: 1)
        SkinArt (copy, index: 2)
        Fx (copy, index: 3)
        mockPrice (copy, index: 4)
        guiService (copy, index: 5)
        CratePreview (copy, index: 6)
        runService (copy, index: 7)
    ]]
    local ui = a21.UI
    local theme = a21.Theme
    local state = a21.State
    local weaponInfo = a21.WeaponInfo
    local weaponIcon = a21.WeaponIcon
    local skins = a21.Skins
    local economy = a21.Economy
    local wallet = a21.Wallet
    local data = skins.Data
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local textMuted = colors.TextMuted
    local formattedText = string.format("#%02X%02X%02X", math.floor((textMuted.R * 255) + 0.5), math.floor((textMuted.G * 255) + 0.5), (math.floor((textMuted.B * 255) + 0.5)))
    local fmtLeft2 = fmtLeft
    a21.EnsureScreen("CrateOpen")
    local crateOpen = a21.CrateOpen

    local win = ui.Window(
        {
            Name = "Shop",
            Title = "SHOP",
            Subtitle = "",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = UDim2.fromOffset(1280, 720),
            Parent = a21.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 93
                  upvalues:
                    a21 (copy, index: 1)
                ]]
                if a21.MenuManager.Current() == "Shop" then
                    a21.MenuManager.Close("Shop")
                end
            end)
        }
    )

    local content = win.Content
    local ui2 = ui.new("Frame", {Name = "ShopSelection", Size = UDim2.fromScale(1, 1), ui.Corner(14), ui.Stroke(colors.Accent, 3, 0)})

    local function label(a42)
        --[[
          name: label
          line: 102
          upvalues:
            fonts (copy, index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local values = table.clone(a42)
        values.FontFace = values.FontFace or fonts.Heavy
        values.TextSize = values.TextSize or 14
        values.TextColor3 = values.TextColor3 or colors.Text
        values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left

        return ui.new("TextLabel", values)
    end

    local function questsOn()
        --[[
          name: questsOn
          line: 111
          upvalues:
            a21 (copy, index: 1)
        ]]
        return a21.MenuManager.Has("Quests")
    end

    local v45 = wallet.Counters(win.Header, {get = {tickets = skins.ShownTickets}})
    v45.Tickets.Pill.SelectionImageObject = ui2

    local function paintSubtitle()
        --[[
          name: paintSubtitle
          line: 128
          upvalues:
            skins (copy, index: 1)
            win (copy, index: 2)
            a21 (copy, index: 3)
            wallet (copy, index: 4)
        ]]
        local v47
        local v48 = skins.Season()
        local subtitle = win.Subtitle
        local stringFormat = string.format
        local text = tostring((v48.name or "Long Night"))
        local text2 = string.gsub(
            string.lower(text),
            "(%a)([%w']*)",
            function(capture: string, capture2: string)
                --[[
                  line: 64
                ]]
                return string.upper(capture) .. capture2
            end
        )

        if a21.Loc.Lang() ~= "en" then
            v47 = a21.Loc.T("ENDS IN") .. " " .. wallet.Left(skins.SeasonLeft())
        else
            v47 = wallet.Left(skins.SeasonLeft()) .. " LEFT"
        end

        subtitle.Text = stringFormat("%s  ·  %s", text2, v47)
        win.Subtitle.AutoLocalize = false
    end

    local parent = ui.new("Frame", {Name = "Crates", Size = UDim2.fromScale(1, 1), Parent = content})

    local function paintPlus()
        --[[
          name: paintPlus
          line: 138
          upvalues:
            win (copy, index: 1)
            v45 (copy, index: 2)
            a21 (copy, index: 3)
        ]]
        win.Title.Text = "SHOP"
        local setPlus = v45.SetPlus
        local v58 = a21.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 141
                  upvalues:
                    a21 (copy, index: 1)
                ]]
                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v58)
    end

    local function rarityShares(a60)
        --[[
          name: rarityShares
          line: 147
          upvalues:
            data (copy, index: 1)
        ]]
        local v61 = {}

        for v62, v63 in data.Odds(a60) do
            if const v64 = data.Get(v62) then
                v61[v64.rarity] = (v61[v64.rarity] or 0) + v63
            end
        end

        return v61
    end

    local function pctText(a66, a67)
        --[[
          name: pctText
          line: 157
        ]]
        local v68 = a66 * 100

        if a67 then
            return string.format("%." .. a67 .. "f%%", v68)
        end

        if not (math.abs(v68 - math.floor(v68 + 0.5)) < 0.05) then
            return (string.format("%.1f%%", v68))
        end

        return (string.format("%d%%", (math.floor(v68 + 0.5))))
    end

    local function fillSplit(parent, a71, a72: number)
        --[[
          name: fillSplit
          line: 164
          upvalues:
            rarityShares (copy, index: 1)
            data (copy, index: 2)
            ui (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            colors (copy, index: 5)
            theme (copy, index: 6)
            label (copy, index: 7)
            fonts (copy, index: 8)
        ]]
        for _, child in parent:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local v75 = rarityShares(a71)

        for layoutOrder, rarity in data.RARITIES do
            if v75[rarity.id] then
                local text
                local parent2 = ui.new("Frame", {Name = rarity.id, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 26), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, LayoutOrder = layoutOrder, ui.Corner(theme.Radius.Pill), ui.Padding(0, 10, 0, 8), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
                ui.new("Frame", {Name = "Dot", Size = udim2FromOffset(10, 10), BackgroundColor3 = rarity.color, LayoutOrder = 1, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
                label({Name = "Rarity", LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = rarity.name, TextSize = a72
                    or 12, TextColor3 = rarity.color, Parent = parent2})
                local v80 = {Name = "Pct", AutoLocalize = false, LayoutOrder = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1)}
                local v81 = v75[rarity.id] * 100

                if not (math.abs(v81 - math.floor(v81 + 0.5)) < 0.05) then
                    text = string.format("%.1f%%", v81)
                else
                    text = string.format("%d%%", (math.floor(v81 + 0.5)))
                end

                v80.Text = text
                v80.FontFace = fonts.Display
                v80.TextSize = (a72 or 12) + 1
                v80.Parent = parent2
                label(v80)
            end
        end
    end

    local function ordered(a83)
        --[[
          name: ordered
          line: 192
          upvalues:
            data (copy, index: 1)
        ]]
        local v85 = if const v84 = data.Crate(a83) then table.clone(v84.skins) else {}

        table.sort(
            v85,
            function(left, right)
                --[[
                  line: 195
                  upvalues:
                    data (copy, index: 1)
                ]]
                local v88 = data.Get(left)
                local v89 = data.Get(right)
                local rank = data.Rarity(v88.rarity).rank
                local rank2 = data.Rarity(v89.rarity).rank

                if rank ~= rank2 then
                    return rank2 < rank
                end

                return v88.name < v89.name
            end
        )

        return v85
    end

    local Cards = require(script.Parent.Parent:WaitForChild("Cards"))
    local parent2 = ui.new("Frame", {Name = "Cards", Size = UDim2.fromScale(1, 1), Parent = parent})
    local v94 = {}
    local text = ""
    local compact = false

    local function robuxText(a98, a99, a100)
        --[[
          name: robuxText
          line: 254
          upvalues:
            economy (copy, index: 1)
            skins (copy, index: 2)
        ]]
        if economy.Pending(a98) then
            return "…"
        end

        local v101 = if economy.Price(a98) == nil and skins.Mock() then tostring(a99) else economy.PriceAmount(a98)

        return string.format("%s<font color=\"#FFFFFF\">%s</font> %s", a100, "\238\128\130", v101)
    end

    local openCrate = nil
    local buyCrate = nil
    local openContents = nil
    local openPreview = nil

    local function makeCard(a107, layoutOrder)
        --[[
          name: makeCard
          line: 267
          upvalues:
            skins (copy, index: 1)
            ordered (copy, index: 2)
            Cards (copy, index: 3)
            parent2 (copy, index: 4)
            colors (copy, index: 5)
            a21 (copy, index: 6)
            ui (copy, index: 7)
            udim2FromOffset (copy, index: 8)
            Fx (copy, index: 9)
            ui2 (copy, index: 10)
            openPreview (ref,  index: 11)
            SkinArt (copy, index: 12)
            openCrate (ref,  index: 13)
            fmtLeft2 (copy, index: 14)
            openContents (ref,  index: 15)
            buyCrate (ref,  index: 16)
        ]]
        local look = skins.CrateLook(a107.id)
        local accent = look.accent
        local v111 = a107.state ~= "open"
        local skins2 = a107.teaser and {} or ordered(a107.id)
        local v113 = a107.id == "aurora" and "LIMITED" or "SEASON 1"
        local hero = Cards.Hero
        local v115 = {Sub = "", ButtonText = "", Name = a107.id, Parent = parent2, Accent = accent, LayoutOrder = layoutOrder, Tags = {{v113, accent:Lerp(colors.Void, 0.35)}}, Chip = if not (0 < #skins2) then nil else a21.Loc.T(string.format("%d SKINS  ›", #skins2))}
        v115.Text = string.gsub(look.name, "%s*CRATE$", "")
        v115.Row = 0 < #skins2
        local hero2 = hero(v115)
        hero2.Chip.AutoLocalize = false
        local art = hero2.Art

        if v111 then
            hero2.ArtGrad.Color = ColorSequence.new(accent:Lerp(colors.Void, 0.62), accent:Lerp(colors.Void, 0.9))
            hero2.Rays.ImageTransparency = 0.92
            hero2.Glow.ImageTransparency = 0.7
        end

        local icon = hero2.Icon
        icon.Position = UDim2.fromScale(0.56, 0.47)
        local ui3 = ui.new("Frame", {Name = "CrateBox", ZIndex = 3, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 6, 1, -2), Size = udim2FromOffset(150, 150), Parent = art})
        local ui4 = ui.new("Frame", {Name = "Fx", ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), Parent = ui3})
        local v121 = {crateArt = nil, previewIdx = 0, previewShown = nil, lastTurn = 0, stopFx = nil, id = a107.id, state = a107.state, opensAt = a107.opensAt, teaser = a107.teaser == true, look = look, skins = skins2, hero = hero2, holder = hero2.Holder, art = art, rays = hero2.Rays, crateBox = ui3, previewIcon = icon, main = hero2.Button, row2 = hero2.Row, fx = Fx.Pool(ui4, 18, 4)}

        if 0 < #skins2 then
            local previewBtn = ui.new("TextButton", {Name = "Preview", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = true, ZIndex = 6, Size = UDim2.new(1, 0, 0, 300), Parent = hero2.Body})
            previewBtn.SelectionImageObject = ui2

            previewBtn.Activated:Connect(
                function()
                    --[[
                      line: 312
                      upvalues:
                        a21 (copy, index: 1)
                        openPreview (ref,  index: 2)
                        a107 (copy, index: 3)
                    ]]
                    a21.Sounds.Play("Click")
                    openPreview(a107.id)
                end
            )

            v121.previewBtn = previewBtn
        end

        local button = hero2.Button
        button.Instance.SelectionImageObject = ui2
        button.Label.AutoLocalize = false

        if not v111 and 0 < #skins2 then
            v121.openPrice = SkinArt.Amount("tickets", {Size = 22, ZIndex = 2, Parent = button.Content})
            v121.openPrice.Frame.LayoutOrder = 2
            v121.openPrice.Set(skins.CratePrice(a107.id))
            v121.open = button

            button.Activated:Connect(
                function()
                    --[[
                      line: 327
                      upvalues:
                        v121 (copy, index: 1)
                        skins (copy, index: 2)
                        a107 (copy, index: 3)
                        a21 (copy, index: 4)
                        ui (copy, index: 5)
                        button (copy, index: 6)
                        openCrate (ref,  index: 7)
                    ]]
                    local v124

                    if v121.allCollected then
                        return
                    end

                    if not (skins.Tickets() < skins.CratePrice(a107.id)) then
                        openCrate(a107.id, button.Instance)
                        return
                    end

                    if a21.MenuManager.Has("Quests") then
                        a21.MenuManager.Open("Quests")
                        v124 = true
                    else
                        v124 = false
                    end

                    if v124 then
                        a21.Sounds.Play("Click")
                        return
                    end

                    a21.Sounds.Play("Error")
                    ui.Shake(button.Instance, 6)
                end
            )
        else
            local text
            v121.lockBtn = button
            button:SetStyle("Dark")
            button:SetEnabled(false)

            if a107.teaser then
                text = if a107.opensAt then a21.Loc.T("OPENS IN") .. " " .. a21.Loc.T(fmtLeft2(a107.opensAt - skins.Now())) else a21.Loc.T("COMING SOON")
            else
                text = if #skins2 == 0 then a21.Loc.T("SKINS REVEALED SOON") else a21.Loc.T("COMING SOON")
            end

            button:SetText(text)
        end

        if 0 < #skins2 then
            local text
            local button2 = ui.Button
            local v128 = {Name = "Odds", TextSize = 16, Style = "Dark", Radius = 10, LayoutOrder = 1}

            if v111 then
                text = "PREVIEW"
            else
                text = "ODDS"
            end

            v128.Text = text
            v128.Size = udim2FromOffset(110, 46)
            v128.Parent = hero2.Row
            v121.odds = button2(v128)
            v121.odds.Instance.SelectionImageObject = ui2
            v121.odds.Activated:Connect(
                function()
                    --[[
                      line: 353
                      upvalues:
                        openContents (ref,  index: 1)
                        a107 (copy, index: 2)
                    ]]
                    openContents(a107.id)
                end
            )
        end

        if not v111 and 0 < #skins2 then
            v121.buy1 = ui.Button({Name = "Robux1", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 2, Sound = false, Size = udim2FromOffset(130, 46), Parent = hero2.Row})
            v121.buy3 = ui.Button({Name = "Robux3", Text = "", TextSize = 17, Style = "Success", Radius = 10, LayoutOrder = 3, Sound = false, Size = udim2FromOffset(150, 46), Parent = hero2.Row})

            for _, v130 in {v121.buy1, v121.buy3} do
                v130.Instance.SelectionImageObject = ui2
                v130.Label.AutoLocalize = false
                v130.Label.RichText = true
            end

            v121.buy1.Activated:Connect(
                function()
                    --[[
                      line: 366
                      upvalues:
                        buyCrate (ref,  index: 1)
                        a107 (copy, index: 2)
                        v121 (copy, index: 3)
                    ]]
                    buyCrate(a107.id, false, v121.buy1.Instance)
                end
            )
            v121.buy3.Activated:Connect(
                function()
                    --[[
                      line: 369
                      upvalues:
                        buyCrate (ref,  index: 1)
                        a107 (copy, index: 2)
                        v121 (copy, index: 3)
                    ]]
                    buyCrate(a107.id, true, v121.buy3.Instance)
                end
            )
        end

        return v121
    end

    local function paintSub(a132)
        --[[
          name: paintSub
          line: 377
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            a21 (copy, index: 3)
            formattedText (copy, index: 4)
        ]]
        local v133
        local v134 = a132.previewShown
        v134 = v134 and data.Get(v134)
        local v135 = 0
        v133 = v135

        for _, skin in a132.skins do
            if skins.Owns(skin) then
                v133 += 1
            end
        end

        local v138 = if 0 < #a132.skins then a21.Loc.T(string.format("%d / %d OWNED", v133, #a132.skins)) else a21.Loc.T("SKINS REVEALED SOON")

        if v134 then
            local sub = a132.hero.Sub
            local stringFormat = string.format
            local color = data.Rarity(v134.rarity).color
            sub.Text = stringFormat("<font color=\"%s\">%s</font><font color=\"%s\">  ·  %s</font>", string.format("#%02X%02X%02X", math.floor((color.R * 255) + 0.5), math.floor((color.G * 255) + 0.5), (math.floor((color.B * 255) + 0.5))), string.upper(v134.name), formattedText, v138)

            return
        end

        a132.hero.Sub.Text = string.format("<font color=\"%s\">%s</font>", formattedText, v138)
    end

    local function showPreview(a143, skin, a145)
        --[[
          name: showPreview
          line: 395
          upvalues:
            data (copy, index: 1)
            weaponIcon (copy, index: 2)
            paintSub (copy, index: 3)
            ui (copy, index: 4)
        ]]
        local v146 = data.Get(skin)
        if not v146 then
            return
        end

        a143.previewShown = skin
        local v147 = a143.state ~= "open"

        local function apply()
            --[[
              name: apply
              line: 402
              upvalues:
                weaponIcon (copy, index: 1)
                a143 (copy, index: 2)
                v146 (copy, index: 3)
                skin (copy, index: 4)
                v147 (copy, index: 5)
                data (copy, index: 6)
                paintSub (copy, index: 7)
            ]]
            weaponIcon.Set(a143.previewIcon, v146.weapon, {glow = false, outline = false, skin = skin})
            weaponIcon.SetDim(a143.previewIcon, v147)
            a143.hero.Glow.ImageColor3 = data.Rarity(v146.rarity).color:Lerp(Color3.new(1, 1, 1), 0.3)
            paintSub(a143)
        end

        task.spawn(
            function()
                --[[
                  line: 408
                  upvalues:
                    weaponIcon (copy, index: 1)
                    v146 (copy, index: 2)
                    skin (copy, index: 3)
                    a143 (copy, index: 4)
                    a145 (copy, index: 5)
                    apply (copy, index: 6)
                    ui (copy, index: 7)
                ]]
                weaponIcon.Preload(v146.weapon, skin, 4)

                if a143.previewShown ~= skin or not a143.holder.Parent then
                    return
                end

                if a145 then
                    apply()
                    ui.ResetFade(a143.previewIcon)

                    return
                end

                ui.FadeOut(a143.previewIcon, TweenInfo.new(0.15))
                task.wait(0.15)

                if a143.previewShown ~= skin or not a143.holder.Parent then
                    return
                end

                ui.Unfade(a143.previewIcon)
                apply()
                ui.ResetFade(a143.previewIcon)
                ui.FadeIn(a143.previewIcon, TweenInfo.new(0.15))
            end
        )
    end

    local function nextPreview(a150, a151)
        --[[
          name: nextPreview
          line: 429
          upvalues:
            showPreview (copy, index: 1)
        ]]
        if #a150.skins == 0 then
            return
        end

        a150.previewIdx = (a150.previewIdx % #a150.skins) + 1
        showPreview(a150, a150.skins[a150.previewIdx], a151)
    end

    local function paintHeader(a153)
        --[[
          name: paintHeader
          line: 438
          upvalues:
            v45 (copy, index: 1)
            paintSubtitle (copy, index: 2)
            win (copy, index: 3)
            a21 (copy, index: 4)
        ]]
        v45.Refresh(a153)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v45.SetPlus
        local v155 = a21.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 141
                  upvalues:
                    a21 (copy, index: 1)
                ]]
                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v155)
    end

    local function paintCard(a157)
        --[[
          name: paintCard
          line: 443
          upvalues:
            skins (copy, index: 1)
            robuxText (copy, index: 2)
            mockPrice (copy, index: 3)
            economy (copy, index: 4)
            a21 (copy, index: 5)
            fmtLeft2 (copy, index: 6)
            paintSub (copy, index: 7)
        ]]
        local v158
        local v159 = skins.Tickets()
        local v160 = skins.CratePrice(a157.id)
        local visible = skins.CanBuyCrates()

        if a157.buy1 then
            a157.buy1.Instance.Visible = visible
            a157.buy3.Instance.Visible = visible
            local v162 = skins.CrateProduct(a157.id, false)
            local v163 = skins.CrateProduct(a157.id, true)
            a157.buy1:SetText(robuxText(v162, mockPrice.single, ""))
            a157.buy3:SetText(robuxText(v163, mockPrice.triple, "3 ×  "))
            a157.buy1:SetEnabled(not economy.Pending(v162))
            a157.buy3:SetEnabled(not economy.Pending(v163))
        end

        local v164 = 0
        local skinCount = #a157.skins
        v158 = v164

        for _, skin in a157.skins do
            if skins.Owns(skin) then
                v158 += 1
            end
        end

        local allCollected = 0 < skinCount and skinCount <= v158
        a157.allCollected = allCollected

        if a157.open then
            local text
            local v170 = v159 < v160
            local open = a157.open
            local style = allCollected and "Dark" or "Primary"
            open:SetStyle(style)
            a157.open:SetEnabled(not allCollected)
            local open2 = a157.open

            if allCollected then
                text = a21.Loc.T("ALL COLLECTED")
            else
                text = if v170 then string.format("%s  ·  %d / %d  ›", a21.Loc.T("GET TICKETS"), v159, v160) else a21.Loc.T("OPEN")
            end

            open2:SetText(text)
            a157.open.Label.AutoLocalize = false

            if a157.openPrice then
                a157.openPrice.Frame.Visible = not v170 and not allCollected
            end
        end

        if a157.lockBtn and (0 < #a157.skins or a157.teaser) then
            local lockBtn = a157.lockBtn
            local text = if a157.opensAt then a21.Loc.T("OPENS IN") .. " " .. a21.Loc.T(fmtLeft2(a157.opensAt - skins.Now())) else a21.Loc.T("COMING SOON")
            lockBtn:SetText(text)
        end

        paintSub(a157)
    end

    local v176 = nil

    local function paintAll(a178)
        --[[
          name: paintAll
          line: 482
          upvalues:
            v45 (copy, index: 1)
            paintSubtitle (copy, index: 2)
            win (copy, index: 3)
            a21 (copy, index: 4)
            v94 (copy, index: 5)
            paintCard (copy, index: 6)
            v176 (ref,  index: 7)
        ]]
        v45.Refresh(a178)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v45.SetPlus
        local v180 = a21.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 141
                  upvalues:
                    a21 (copy, index: 1)
                ]]
                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v180)

        for _, v182 in v94 do
            paintCard(v182)
        end

        if v176 then
            v176.Paint()
        end
    end

    local function layoutCard(a184, flooredValue: number, a186, compact)
        --[[
          name: layoutCard
          line: 494
          upvalues:
            udim2FromOffset (copy, index: 1)
            SkinArt (copy, index: 2)
            data (copy, index: 3)
        ]]
        local v188 = a184.hero:Layout(flooredValue, a186, compact, true) * 0.42
        local maxValue = compact and 110 or 160
        local size = math.floor((math.clamp(v188, 90, maxValue)))
        a184.crateBox.Size = udim2FromOffset(size, size)
        a184.rays.Size = udim2FromOffset(math.max(520, flooredValue * 1.4), (math.max(520, flooredValue * 1.4)))

        if a184.crateArt then
            a184.crateArt.Frame:Destroy()
        end

        local mystery = a184.state ~= "open"
        a184.crateArt = SkinArt.Crate({ZIndex = 3, Crate = data.Crate(a184.id), Accent = a184.look.accent, Mystery = mystery, Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = a184.crateBox})

        if #a184.skins == 0 then
            a184.crateBox.AnchorPoint = Vector2.new(0.5, 0.5)
            a184.crateBox.Position = UDim2.fromScale(0.5, 0.5)
        end

        local v192 = compact and 24 or 28
        local v193 = flooredValue - v192
        local v194 = compact and 48 or 46
        local visible = a184.buy1 ~= nil and a184.buy1.Instance.Visible

        if a184.odds then
            local v196
            local visible2 = compact and visible

            if visible then
                v196 = visible2 and 72 or 110
            else
                v196 = v193
            end

            a184.odds.Instance.Size = udim2FromOffset(v196, v194)
            a184.odds.Label.TextSize = visible2 and 14 or 16

            if visible then
                local textSize
                local v199 = v193 - v196 - 16
                local flooredValue2 = math.floor(v199 * 0.45)
                a184.buy1.Instance.Size = udim2FromOffset(flooredValue2, v194)
                a184.buy3.Instance.Size = udim2FromOffset(v199 - flooredValue2, v194)
                local label = a184.buy1.Label

                if compact then
                    textSize = 16
                else
                    textSize = 17
                end

                label.TextSize = textSize
                a184.buy3.Label.TextSize = compact and 16 or 17
            end
        end

        if a184.openPrice then
            a184.openPrice.Label.TextSize = compact and 19 or 22
        end

        if a184.previewBtn then
            local v202
            local v203 = compact and 12 or 14

            if a184.row2.Visible then
                local v204 = compact and 48 or 46
                v202 = v204 + 8
            else
                v202 = 0
            end

            local v205 = v203 + v202
            local v206 = compact and 56 or 60
            local v207 = v205 + v206
            a184.previewBtn.Size = UDim2.new(1, 0, 0, (math.max(60, (a186 - v207) - 6)))
        end
    end

    local function layoutWindow()
        --[[
          name: layoutWindow
          line: 541
          upvalues:
            ui (copy, index: 1)
            compact (ref,  index: 2)
            Cards (copy, index: 3)
            win (copy, index: 4)
            v45 (copy, index: 5)
            v94 (copy, index: 6)
            udim2FromOffset (copy, index: 7)
            skins (copy, index: 8)
            layoutCard (copy, index: 9)
        ]]
        local v209
        local compact2 = ui.Compact
        compact = compact2
        local v211, v212 = Cards.LargeWindow(win, 1280, 720)
        win.Subtitle.TextSize = compact2 and 14 or 17
        v45.Place(win)
        local v213 = v211 - 44
        local v214 = v212 - 80 - 32
        local v215 = math.max(1, #v94)

        if compact2 then
            v209 = 12
        else
            v209 = 24
        end

        local flooredValue = math.floor((v213 - 4 - (v209 * (v215 - 1))) / v215)

        for v217, v218 in v94 do
            v218.holder.Position = udim2FromOffset(((v217 - 1) * (flooredValue + v209)) + 2, 2)

            if v218.buy1 then
                v218.buy1.Instance.Visible = skins.CanBuyCrates()
                v218.buy3.Instance.Visible = skins.CanBuyCrates()
            end

            layoutCard(v218, flooredValue, v214 - 4, compact2)
        end
    end

    local function buildCards(a220: boolean?)
        --[[
          name: buildCards
          line: 565
          upvalues:
            skins (copy, index: 1)
            ordered (copy, index: 2)
            text (ref,  index: 3)
            v94 (copy, index: 4)
            weaponIcon (copy, index: 5)
            makeCard (copy, index: 6)
        ]]
        local v221 = skins.SeasonCrates()
        local parts = {}

        for _, v224 in v221 do
            table.insert(parts, v224.id .. "=" .. v224.state .. "=" .. tostring(#ordered(v224.id)))
        end

        local text2 = table.concat(parts, ",")

        if text2 == text and not a220 and 0 < #v94 then
            return false
        end

        text = text2

        for _, v227 in v94 do
            if v227.stopFx then
                v227.stopFx()
            end

            v227.fx:Clear()
            weaponIcon.Set(v227.previewIcon, nil)
            v227.holder:Destroy()
        end

        table.clear(v94)

        for layoutOrder, v229 in v221 do
            table.insert(v94, (makeCard(v229, layoutOrder)))
        end

        return true
    end

    local ancestor = ui.new("TextButton", {Name = "Contents", BackgroundTransparency = 0.35, Visible = false, Selectable = false, ZIndex = 20, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = win.Body})
    ui.Corner(UDim.new(0, 16)).Parent = ancestor
    local parent3 = ui.Panel({Name = "Card", BackgroundTransparency = 0, StrokeTransparency = 0.5, ZIndex = 21, Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 600), Radius = UDim.new(0, 16), Parent = ancestor})
    local uiStroke = parent3:FindFirstChildOfClass("UIStroke")
    local v233 = ""
    local v234 = label({Name = "Title", AutoLocalize = false, Text = "", TextSize = 28, ZIndex = 22, Position = udim2FromOffset(24, 16), Size = UDim2.new(1, -100, 0, 32), FontFace = fonts.Display, Parent = parent3})
    local v235 = label({Name = "Sub", Text = "Every skin inside and its exact chance, each time you open one.", TextSize = 14, ZIndex = 22, Position = udim2FromOffset(24, 50), Size = UDim2.new(1, -100, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = parent3})
    local v236 = ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", ZIndex = 23, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = udim2FromOffset(44, 44), Color = colors.Raised, HoverColor = colors.Danger, Parent = parent3})
    v236.SelectionImageObject = ui2
    local parent4 = ui.new("ScrollingFrame", {Name = "Skins", ScrollBarThickness = 4, ZIndex = 22, Position = udim2FromOffset(18, 80), Size = UDim2.new(1, -36, 1, -230), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarImageColor3 = colors.TextMuted, VerticalScrollBarInset = Enum.ScrollBarInset.Always, Parent = parent3})
    local ui3 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(160, 190), CellPadding = udim2FromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent4})
    ui.Padding(4, 4, 4, 4).Parent = parent4
    local ui4 = ui.new("Frame", {Name = "Split", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 24, 1, -114), Size = UDim2.new(1, -48, 0, 26), ZIndex = 22, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent3})
    local v240 = label({Name = "Note", Text = "Each open rolls a rarity first, then one of its skins evenly. Tickets and Robux have the same odds. A duplicate gives tickets back.", TextSize = 13, TextWrapped = true, ZIndex = 22, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 24, 1, -76), Size = UDim2.new(1, -48, 0, 32), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent3})
    local v241, v242 = (function(options)
        --[[
          name: ticketButton
          line: 246
          upvalues:
            ui (copy, index: 1)
            SkinArt (copy, index: 2)
            ui2 (copy, index: 3)
        ]]
        local v244 = ui.Button(options)
        local v245 = SkinArt.Amount("tickets", {Size = options.TextSize or 20, ZIndex = (options.ZIndex or 1) + 1, Parent = v244.Content})
        v245.Frame.LayoutOrder = 2
        v244.Instance.SelectionImageObject = ui2

        return v244, v245
    end)({Name = "Open", Text = "OPEN", TextSize = 20, Style = "Primary", ZIndex = 23, Sound = false, Size = udim2FromOffset(260, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Parent = parent3})
    local v246 = ui.Button({Name = "Soon", Text = "", TextSize = 18, Style = "Dark", Enabled = false, ZIndex = 23, Size = udim2FromOffset(320, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Icon = ui.Glyph("lock-closed", 18, colors.TextMuted), Parent = parent3})
    v246.Label.AutoLocalize = false
    local v247 = {}

    local function buildContents(a249)
        --[[
          name: buildContents
          line: 645
          upvalues:
            v247 (copy, index: 1)
            weaponIcon (copy, index: 2)
            parent4 (copy, index: 3)
            data (copy, index: 4)
            ordered (copy, index: 5)
            ui (copy, index: 6)
            colors (copy, index: 7)
            label (copy, index: 8)
            fonts (copy, index: 9)
            weaponInfo (copy, index: 10)
            udim2FromOffset (copy, index: 11)
            SkinArt (copy, index: 12)
            skins (copy, index: 13)
            theme (copy, index: 14)
            fillSplit (copy, index: 15)
            ui4 (copy, index: 16)
        ]]
        for _, v251 in v247 do
            weaponIcon.Set(v251, nil)
        end

        table.clear(v247)

        for _, child in parent4:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local v254 = data.Odds(a249)

        for layoutOrder, v256 in ordered(a249) do
            local v257 = data.Get(v256)
            local v258 = data.Rarity(v257.rarity)
            local parent = ui.new("Frame", {Name = v256, LayoutOrder = layoutOrder, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 22, (ui.Corner(12)), Parent = parent4})
            ui.Gradient(v258.color:Lerp(colors.Panel, 0.6), colors.PanelLo, 90).Parent = parent
            ui.Stroke(v258.color, 1.5, 0.45).Parent = parent
            ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 22, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromScale(1, 0.7), ImageColor3 = v258.color, Parent = parent})
            local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 23, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, -12, 0.56, 0), Parent = parent})
            weaponIcon.Set(ui2, v257.weapon, {glow = false, outline = false, skin = v256, spin = 3 <= v258.rank})
            table.insert(v247, ui2)
            label({Name = "SkinName", AutoLocalize = false, TextSize = 17, ZIndex = 23, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -48), Size = UDim2.new(1, -20, 0, 20), Text = string.upper(v257.name), FontFace = fonts.Display, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
            label({Name = "Weapon", TextSize = 11, ZIndex = 23, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -32), Size = UDim2.new(1, -20, 0, 14), Text = string.upper(weaponInfo.Name(v257.weapon)), TextColor3 = colors.TextMuted, Parent = parent})
            local parent2 = ui.new("Frame", {Name = "Strip", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = v258.color, ZIndex = 23, (ui.Corner(12)), Parent = parent})
            ui.new("Frame", {Name = "Cap", BorderSizePixel = 0, ZIndex = 23, Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = v258.color, Parent = parent2})
            label({Name = "Rarity", TextSize = 11, ZIndex = 24, Position = udim2FromOffset(10, 0), Size = UDim2.new(0.6, -10, 1, 0), Text = v258.name, TextColor3 = SkinArt.TextOn(v258.color), Parent = parent2})
            local v262 = {Name = "Chance", AutoLocalize = false, TextSize = 14, ZIndex = 24, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0.4, 0, 1, 0)}
            local v263 = (v254[v256] or 0) * 100
            v262.Text = string.format("%." .. 2 .. "f%%", v263)
            v262.FontFace = fonts.Display
            v262.TextColor3 = SkinArt.TextOn(v258.color)
            v262.TextXAlignment = Enum.TextXAlignment.Right
            v262.Parent = parent2
            label(v262)

            if skins.Owns(v256) then
                local parent3 = ui.new("Frame", {Name = "Owned", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(24, 24), BackgroundColor3 = colors.Success, ZIndex = 24, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = parent})
                ui.Icon("check", 14, colors.TextDark, {ZIndex = 25, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent3})
            end
        end

        fillSplit(ui4, a249, 12)

        for _, descendant in ui4:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 22
            end
        end
    end

    local function layoutContents()
        --[[
          name: layoutContents
          line: 684
          upvalues:
            win (copy, index: 1)
            compact (ref,  index: 2)
            parent3 (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            ui3 (copy, index: 5)
            v235 (copy, index: 6)
            parent4 (copy, index: 7)
            ui4 (copy, index: 8)
            v240 (copy, index: 9)
        ]]
        local v268
        local v269
        local offset = win.Holder.Size.X.Offset
        local offset2 = win.Holder.Size.Y.Offset
        local v272 = offset - 40
        local v273 = compact and 1100 or 960
        local v274 = math.min(v272, v273)
        parent3.Size = udim2FromOffset(v274, (math.min(offset2 - 30, 640)))
        local v275 = v274 - 36 - 8

        if compact then
            v268 = 150
        else
            v268 = 170
        end

        local clampedValue = math.clamp(math.floor(v275 / v268), 3, 6)
        local flooredValue = math.floor((((v274 - 36) - 8) - 14 - ((clampedValue - 1) * 10)) / clampedValue)
        ui3.CellSize = udim2FromOffset(flooredValue, (math.floor(flooredValue * 1.18)))
        v235.Visible = not compact

        if compact then
            v269 = 56
        else
            v269 = 80
        end

        parent4.Position = udim2FromOffset(18, v269)
        local newUDim2 = UDim2.new
        local v279 = compact and 56 or 80
        local v280 = -v279
        local v281 = compact and 110 or 150
        parent4.Size = newUDim2(1, -36, 1, v280 - v281)
        newUDim2 = UDim2.new
        local v282 = compact and -76 or -114
        ui4.Position = newUDim2(0, 24, 1, v282)
        v240.Visible = not compact
    end

    openContents = function(a283)
        --[[
          name: openContents
          line: 698
          upvalues:
            data (copy, index: 1)
            skins (copy, index: 2)
            v233 (ref,  index: 3)
            v234 (copy, index: 4)
            uiStroke (copy, index: 5)
            v241 (copy, index: 6)
            v246 (copy, index: 7)
            v242 (copy, index: 8)
            a21 (copy, index: 9)
            fmtLeft2 (copy, index: 10)
            layoutContents (copy, index: 11)
            buildContents (copy, index: 12)
            ancestor (copy, index: 13)
            ui (copy, index: 14)
            theme (copy, index: 15)
            parent3 (copy, index: 16)
            guiService (copy, index: 17)
            v236 (copy, index: 18)
        ]]
        local v284 = data.Crate(a283)

        if not v284 or #v284.skins == 0 or skins.CrateState(a283) == "off" then
            return
        end

        v233 = a283
        local v285 = skins.CrateLook(a283)
        local v286, v287 = skins.CrateState(a283)
        v234.Text = v285.name
        uiStroke.Color = v285.accent
        local visible = v286 ~= "open"
        v241.Instance.Visible = not visible
        v246.Instance.Visible = visible
        v242.Set(skins.CratePrice(a283))
        local v289 = skins.Tickets()
        local style = not (skins.CratePrice(a283) <= v289) and "Dark" or "Primary"
        v241:SetStyle(style)
        local text = if v287 then a21.Loc.T("OPENS IN") .. " " .. a21.Loc.T(fmtLeft2(v287 - skins.Now())) else a21.Loc.T("COMING SOON")
        v246:SetText(text)
        layoutContents()
        buildContents(a283)
        ancestor.Visible = true
        ancestor.BackgroundTransparency = 1
        ui.Tween(ancestor, theme.Tween.Smooth, {BackgroundTransparency = 0.35})
        ui.SlideIn(parent3, Vector2.new(0, 24), theme.Tween.Pop, UDim2.fromScale(0.5, 0.5))
        a21.Sounds.Play("Open")

        if ui.Gamepad then
            guiService.SelectedObject = if visible then v236 else v241.Instance
        end
    end

    local function closeContents()
        --[[
          name: closeContents
          line: 725
          upvalues:
            ancestor (copy, index: 1)
            v247 (copy, index: 2)
            weaponIcon (copy, index: 3)
            guiService (copy, index: 4)
            v94 (copy, index: 5)
            v233 (ref,  index: 6)
        ]]
        if not ancestor.Visible then
            return
        end

        ancestor.Visible = false

        for _, v294 in v247 do
            weaponIcon.Set(v294, nil)
        end

        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(ancestor) then
            guiService.SelectedObject = nil

            for _, v297 in v94 do
                if v297.id == v233 and v297.odds then
                    guiService.SelectedObject = v297.odds.Instance
                end
            end
        end
    end

    v236.Activated:Connect(closeContents)
    ancestor.Activated:Connect(closeContents)
    v241.Activated:Connect(
        function()
            --[[
              line: 745
              upvalues:
                openCrate (ref,  index: 1)
                v233 (ref,  index: 2)
                v241 (copy, index: 3)
            ]]
            openCrate(v233, v241.Instance)
        end
    )
    local v298 = nil

    v176 = CratePreview.Mount(
        a21,
        {
            win = win,
            parent = content,
            selectionLook = ui2,
            openCrate = (function(a299, a300)
                --[[
                  name: openCrate
                  line: 755
                  upvalues:
                    openCrate (ref, index: 1)
                ]]
                openCrate(a299, a300)
            end),
            buyCrate = (function(a301, a302, a303)
                --[[
                  name: buyCrate
                  line: 758
                  upvalues:
                    buyCrate (ref, index: 1)
                ]]
                buyCrate(a301, a302, a303)
            end),
            getTickets = (function()
                --[[
                  name: getTickets
                  line: 114
                  upvalues:
                    a21 (copy, index: 1)
                ]]
                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                    return true
                end

                return false
            end),
            robuxText = robuxText,
            mockPrice = mockPrice,
            fmtLeft = (function(a304: number)
                --[[
                  name: fmtLeft
                  line: 78
                  upvalues:
                    a21 (copy, index: 1)
                    fmtLeft2 (copy, index: 2)
                ]]
                return a21.Loc.T(fmtLeft2(a304))
            end),
            onBack = (function()
                --[[
                  name: onBack
                  line: 765
                  upvalues:
                    v298 (ref, index: 1)
                ]]
                v298()
            end)
        }
    )

    openPreview = function(a305, a306)
        --[[
          name: openPreview
          line: 769
          upvalues:
            skins (copy, index: 1)
            ancestor (copy, index: 2)
            closeContents (copy, index: 3)
            v176 (ref,  index: 4)
            parent (copy, index: 5)
        ]]
        if skins.CrateState(a305) == "off" then
            return false
        end

        if ancestor.Visible then
            closeContents()
        end

        if not v176.Show(a305, a306) then
            return false
        end

        parent.Visible = false

        return true
    end

    v298 = function()
        --[[
          line: 782
          upvalues:
            v176 (ref,  index: 1)
            parent (copy, index: 2)
            v94 (copy, index: 3)
            ui (copy, index: 4)
            guiService (copy, index: 5)
        ]]
        if not v176.Shown() then
            return
        end

        local v307 = v176.CrateId()
        v176.Hide()
        parent.Visible = true

        for v308, v309 in v94 do
            ui.Enter(v309.holder, Vector2.new(-18, 0), ((v308 - 1) * 0.04) + 0.02)
            v309.lastTurn = os.clock() + ((v308 - 1) * 0.8)
        end

        if ui.Gamepad then
            for _, v311 in v94 do
                if v311.id == v307 and v311.previewBtn then
                    guiService.SelectedObject = v311.previewBtn
                end
            end
        end
    end

    local v312 = false
    local stepped = false

    local function stepAside(a315)
        --[[
          name: stepAside
          line: 805
          upvalues:
            stepped (ref,  index: 1)
            win (copy, index: 2)
        ]]
        stepped = a315
        win.Holder.Visible = not a315
    end

    local function setOpenEnabled(a317: boolean)
        --[[
          name: setOpenEnabled
          line: 809
          upvalues:
            v94 (copy, index: 1)
            v241 (copy, index: 2)
            v176 (ref,  index: 3)
        ]]
        for _, v319 in v94 do
            if v319.open then
                v319.open:SetEnabled(a317)
            end
        end

        v241:SetEnabled(a317)
        v176.SetOpenEnabled(a317)
    end

    local function mainButton(a321)
        --[[
          name: mainButton
          line: 818
          upvalues:
            v176 (ref,  index: 1)
            v94 (copy, index: 2)
        ]]
        if v176.Shown() and v176.CrateId() == a321 then
            return v176.OpenButton() or v176.DefaultSelect()
        end

        for _, v323 in v94 do
            if v323.id == a321 and v323.open then
                return v323.open.Instance
            end
        end

        return nil
    end

    local function onRevealClosed(a325)
        --[[
          name: onRevealClosed
          line: 829
          upvalues:
            stepped (ref,  index: 1)
            win (copy, index: 2)
            a21 (copy, index: 3)
            v45 (copy, index: 4)
            paintSubtitle (copy, index: 5)
            v94 (copy, index: 6)
            paintCard (copy, index: 7)
            v176 (ref,  index: 8)
            ui (copy, index: 9)
            guiService (copy, index: 10)
            mainButton (copy, index: 11)
        ]]
        return function(a326)
            --[[
              line: 830
              upvalues:
                stepped (ref,  index: 1)
                win (copy, index: 2)
                a21 (copy, index: 3)
                v45 (copy, index: 4)
                paintSubtitle (copy, index: 5)
                v94 (copy, index: 6)
                paintCard (copy, index: 7)
                v176 (ref,  index: 8)
                ui (copy, index: 9)
                guiService (copy, index: 10)
                mainButton (copy, index: 11)
                a325 (copy, index: 12)
            ]]
            stepped = false
            win.Holder.Visible = true

            if a326 then
                local v327

                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                    v327 = true
                else
                    v327 = false
                end

                if v327 then
                    return
                end
            end

            if not win.IsOpen then
                return
            end

            v45.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v45.SetPlus
            local v329 = a21.MenuManager.Has("Quests")
                and function()
                    --[[
                      line: 141
                      upvalues:
                        a21 (copy, index: 1)
                    ]]
                    if a21.MenuManager.Has("Quests") then
                        a21.MenuManager.Open("Quests")
                    end
                end
                or nil
            setPlus("tickets", v329)

            for _, v331 in v94 do
                paintCard(v331)
            end

            if v176 then
                v176.Paint()
            end

            if ui.Gamepad then
                guiService.SelectedObject = mainButton(a325)
            end
        end
    end

    openCrate = function(a332, a333)
        --[[
          name: openCrate
          line: 845
          upvalues:
            v312 (ref,  index: 1)
            skins (copy, index: 2)
            a21 (copy, index: 3)
            ui (copy, index: 4)
            v45 (copy, index: 5)
            setOpenEnabled (copy, index: 6)
            paintSubtitle (copy, index: 7)
            win (copy, index: 8)
            v94 (copy, index: 9)
            paintCard (copy, index: 10)
            v176 (ref,  index: 11)
            closeContents (copy, index: 12)
            stepped (ref,  index: 13)
            crateOpen (copy, index: 14)
            guiService (copy, index: 15)
            mainButton (copy, index: 16)
        ]]
        if v312 or skins.CrateState(a332) ~= "open" then
            return
        end

        local v334 = skins.CratePrice(a332)

        if skins.Tickets() < v334 then
            a21.Sounds.Play("Error")
            ui.Shake(a333, 6)
            a21.Toast(string.format("You need %d more tickets", v334 - skins.Tickets()), "warning")
            v45.Bump("tickets")

            return
        end

        v312 = true
        setOpenEnabled(false)
        local keysBefore = skins.Tickets()
        local v336, v337 = skins.Open(a332)
        v312 = false
        setOpenEnabled(true)

        if v336 then
            if not win.IsOpen then
                return
            end

            a21.Sounds.Play("Click")
            closeContents()
            stepped = true
            win.Holder.Visible = false

            if not crateOpen.Play(
                a332,
                v337,
                {
                    keysBefore = keysBefore,
                    onClose = (function(a338)
                        --[[
                          line: 830
                          upvalues:
                            stepped (ref,  index: 1)
                            win (copy, index: 2)
                            a21 (copy, index: 3)
                            v45 (copy, index: 4)
                            paintSubtitle (copy, index: 5)
                            v94 (copy, index: 6)
                            paintCard (copy, index: 7)
                            v176 (ref,  index: 8)
                            ui (copy, index: 9)
                            guiService (copy, index: 10)
                            mainButton (copy, index: 11)
                            a332 (copy, index: 12)
                        ]]
                        stepped = false
                        win.Holder.Visible = true

                        if a338 then
                            local v339

                            if a21.MenuManager.Has("Quests") then
                                a21.MenuManager.Open("Quests")
                                v339 = true
                            else
                                v339 = false
                            end

                            if v339 then
                                return
                            end
                        end

                        if not win.IsOpen then
                            return
                        end

                        v45.Refresh(true)
                        paintSubtitle()
                        win.Title.Text = "SHOP"
                        local setPlus = v45.SetPlus
                        local v341 = a21.MenuManager.Has("Quests")
                            and function()
                                --[[
                                  line: 141
                                  upvalues:
                                    a21 (copy, index: 1)
                                ]]
                                if a21.MenuManager.Has("Quests") then
                                    a21.MenuManager.Open("Quests")
                                end
                            end
                            or nil
                        setPlus("tickets", v341)

                        for _, v343 in v94 do
                            paintCard(v343)
                        end

                        if v176 then
                            v176.Paint()
                        end

                        if ui.Gamepad then
                            guiService.SelectedObject = mainButton(a332)
                        end
                    end)
                }
            )
            then
                stepped = false
                win.Holder.Visible = true
                a21.Toast("Opened: check your skins in the locker", "info")
            end

            return
        end

        local v344
        a21.Sounds.Play("Error")
        ui.Shake(a333, 6)
        a21.Toast(tostring(v337), "error")
        v45.Refresh(nil)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v45.SetPlus

        if a21.MenuManager.Has("Quests") then
            v344 = function()
                --[[
                  line: 141
                  upvalues:
                    a21 (copy, index: 1)
                ]]
                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                end
            end
        else
            v344 = nil
        end

        setPlus("tickets", v344)

        for _, v347 in v94 do
            paintCard(v347)
        end

        if v176 then
            v176.Paint()
        end
    end

    buyCrate = function(a348, a349, a350)
        --[[
          name: buyCrate
          line: 882
          upvalues:
            skins (copy, index: 1)
            economy (copy, index: 2)
            a21 (copy, index: 3)
            ui (copy, index: 4)
            v45 (copy, index: 5)
            paintSubtitle (copy, index: 6)
            win (copy, index: 7)
            v94 (copy, index: 8)
            paintCard (copy, index: 9)
            v176 (ref,  index: 10)
        ]]
        if not skins.CanBuyCrates() or skins.CrateState(a348) ~= "open" then
            return
        end

        if economy.Pending(skins.CrateProduct(a348, a349)) then
            return
        end

        a21.Sounds.Play("Click")

        if not skins.BuyCrate(a348, a349) then
            ui.Shake(a350, 5)
        end

        v45.Refresh(nil)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v45.SetPlus
        local v352 = a21.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 141
                  upvalues:
                    a21 (copy, index: 1)
                ]]
                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v352)

        for _, v354 in v94 do
            paintCard(v354)
        end

        if v176 then
            v176.Paint()
        end
    end

    skins.ResultsHandler = function(a355, a356)
        --[[
          line: 897
          upvalues:
            state (copy, index: 1)
            crateOpen (copy, index: 2)
            closeContents (copy, index: 3)
            win (copy, index: 4)
            stepped (ref,  index: 5)
            a21 (copy, index: 6)
            v45 (copy, index: 7)
            paintSubtitle (copy, index: 8)
            v94 (copy, index: 9)
            paintCard (copy, index: 10)
            v176 (ref,  index: 11)
            ui (copy, index: 12)
            guiService (copy, index: 13)
            mainButton (copy, index: 14)
        ]]
        if state.InMatch() or #a356 == 0 or crateOpen.IsPlaying() then
            return false
        end

        closeContents()

        if win.IsOpen then
            stepped = true
            win.Holder.Visible = false
        end

        local v357 = {}

        for index = 2, #a356 do
            table.insert(v357, a356[index])
        end

        local play = crateOpen.Play
        local v360 = a356[1]
        local v361 = {free = true, queue = if 0 < #v357 then v357 else nil}

        v361.onClose = function(a362)
            --[[
              line: 830
              upvalues:
                stepped (ref,  index: 1)
                win (copy, index: 2)
                a21 (copy, index: 3)
                v45 (copy, index: 4)
                paintSubtitle (copy, index: 5)
                v94 (copy, index: 6)
                paintCard (copy, index: 7)
                v176 (ref,  index: 8)
                ui (copy, index: 9)
                guiService (copy, index: 10)
                mainButton (copy, index: 11)
                a355 (copy, index: 12)
            ]]
            stepped = false
            win.Holder.Visible = true

            if a362 then
                local v363

                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                    v363 = true
                else
                    v363 = false
                end

                if v363 then
                    return
                end
            end

            if not win.IsOpen then
                return
            end

            v45.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v45.SetPlus
            local v365 = a21.MenuManager.Has("Quests")
                and function()
                    --[[
                      line: 141
                      upvalues:
                        a21 (copy, index: 1)
                    ]]
                    if a21.MenuManager.Has("Quests") then
                        a21.MenuManager.Open("Quests")
                    end
                end
                or nil
            setPlus("tickets", v365)

            for _, v367 in v94 do
                paintCard(v367)
            end

            if v176 then
                v176.Paint()
            end

            if ui.Gamepad then
                guiService.SelectedObject = mainButton(a355)
            end
        end

        local v368 = play(a355, v360, v361)
        if not v368 then
            stepped = false
            win.Holder.Visible = true
        end

        return v368
    end

    local timestamp = os.clock()

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 918
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                parent (copy, index: 3)
                timestamp (copy, index: 4)
                skins (copy, index: 5)
                v94 (copy, index: 6)
                showPreview (copy, index: 7)
            ]]
            if not win.IsOpen or stepped or not parent.Visible then
                return
            end

            local elapsedTime = os.clock() - timestamp
            skins.Tickets()
            local timestamp2 = os.clock()

            for v373, v374 in v94 do
                local rays = v374.rays
                local rotation = rays.Rotation
                local v377 = v373 % 2 ~= 0 and 6 or -7
                rays.Rotation = rotation + (deltaTime * v377)

                if v374.crateArt then
                    local v378 = v374.state ~= "open" and 0.01 or 0.025
                    v374.crateArt.Frame.Position = UDim2.fromScale(0.5, (math.sin((elapsedTime * 2.1) + v373) * v378) + 0.5)
                end

                if 2.5 <= timestamp2 - v374.lastTurn then
                    v374.lastTurn = timestamp2

                    if #v374.skins ~= 0 then
                        v374.previewIdx = (v374.previewIdx % #v374.skins) + 1
                        showPreview(v374, v374.skins[v374.previewIdx], nil)
                    end
                end
            end
        end
    )

    ui.Every(
        win.Root,
        1,
        function()
            --[[
              line: 939
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                buildCards (copy, index: 3)
                layoutWindow (copy, index: 4)
                v45 (copy, index: 5)
                paintSubtitle (copy, index: 6)
                a21 (copy, index: 7)
                v94 (copy, index: 8)
                paintCard (copy, index: 9)
                v176 (ref,  index: 10)
                showPreview (copy, index: 11)
                v298 (ref,  index: 12)
            ]]
            if not win.IsOpen or stepped then
                return
            end

            if not buildCards() then
                if not v176.Tick() then
                    v298()
                end

                paintSubtitle()

                for _, v380 in v94 do
                    if v380.state ~= "open" then
                        paintCard(v380)
                    end
                end

                return
            end

            layoutWindow()
            v45.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v45.SetPlus
            local v382 = a21.MenuManager.Has("Quests")
                and function()
                    --[[
                      line: 141
                      upvalues:
                        a21 (copy, index: 1)
                    ]]
                    if a21.MenuManager.Has("Quests") then
                        a21.MenuManager.Open("Quests")
                    end
                end
                or nil
            setPlus("tickets", v382)

            for _, v384 in v94 do
                paintCard(v384)
            end

            if v176 then
                v176.Paint()
            end

            for _, v386 in v94 do
                if #v386.skins ~= 0 then
                    v386.previewIdx = (v386.previewIdx % #v386.skins) + 1
                    showPreview(v386, v386.skins[v386.previewIdx], true)
                end
            end

            if not v176.Tick() then
                v298()
            end
        end
    )

    local canBuyCrates = skins.CanBuyCrates()

    skins.Changed:Connect(
        function()
            --[[
              line: 966
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                skins (copy, index: 3)
                canBuyCrates (ref,  index: 4)
                layoutWindow (copy, index: 5)
                v176 (ref,  index: 6)
                v45 (copy, index: 7)
                paintSubtitle (copy, index: 8)
                a21 (copy, index: 9)
                v94 (copy, index: 10)
                paintCard (copy, index: 11)
            ]]
            if win.IsOpen and not stepped then
                local v388

                if skins.CanBuyCrates() ~= canBuyCrates then
                    canBuyCrates = skins.CanBuyCrates()
                    layoutWindow()
                    v176.Layout()
                end

                v45.Refresh(nil)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v45.SetPlus

                if a21.MenuManager.Has("Quests") then
                    v388 = function()
                        --[[
                          line: 141
                          upvalues:
                            a21 (copy, index: 1)
                        ]]
                        if a21.MenuManager.Has("Quests") then
                            a21.MenuManager.Open("Quests")
                        end
                    end

                    v388 = v94
                else
                    v388, v388 = nil, v94
                end

                setPlus("tickets", v388)

                for _, v391 in v388 do
                    paintCard(v391)
                end

                if v176 then
                    v176.Paint()
                end
            end
        end
    )

    economy.Changed:Connect(
        function()
            --[[
              line: 977
              upvalues:
                win (copy, index: 1)
                v94 (copy, index: 2)
                paintCard (copy, index: 3)
                v176 (ref,  index: 4)
            ]]
            if win.IsOpen then
                for _, v393 in v94 do
                    paintCard(v393)
                end

                v176.Paint()
            end
        end
    )

    wallet.Changed:Connect(
        function()
            --[[
              line: 986
              upvalues:
                win (copy, index: 1)
                stepped (ref,  index: 2)
                v45 (copy, index: 3)
                v94 (copy, index: 4)
                paintCard (copy, index: 5)
                v176 (ref,  index: 6)
            ]]
            if win.IsOpen and not stepped then
                v45.Refresh()

                for _, v395 in v94 do
                    paintCard(v395)
                end

                v176.Paint()
            end
        end
    )

    local function defaultSelect()
        --[[
          name: defaultSelect
          line: 997
          upvalues:
            crateOpen (copy, index: 1)
            ancestor (copy, index: 2)
            v241 (copy, index: 3)
            v236 (copy, index: 4)
            v176 (ref,  index: 5)
            v94 (copy, index: 6)
        ]]
        if crateOpen.IsPlaying() then
            return crateOpen.Select()
        end

        if ancestor.Visible then
            if v241.Instance.Visible then
                return v241.Instance
            end

            return v236
        end

        if v176.Shown() then
            return v176.DefaultSelect()
        end

        for _, v398 in v94 do
            if v398.open then
                return v398.open.Instance
            end
        end

        if v94[1] and v94[1].odds then
            return v94[1].odds.Instance
        end

        return nil
    end

    local function openWindow(window)
        --[[
          name: openWindow
          line: 1016
          upvalues:
            win (copy, index: 1)
            openContents (ref,  index: 2)
            openPreview (ref,  index: 3)
            buildCards (copy, index: 4)
            layoutWindow (copy, index: 5)
            ancestor (copy, index: 6)
            stepped (ref,  index: 7)
            v176 (ref,  index: 8)
            parent (copy, index: 9)
            v45 (copy, index: 10)
            paintSubtitle (copy, index: 11)
            a21 (copy, index: 12)
            v94 (copy, index: 13)
            paintCard (copy, index: 14)
            weaponIcon (copy, index: 15)
            showPreview (copy, index: 16)
            theme (copy, index: 17)
            ui (copy, index: 18)
            guiService (copy, index: 19)
            defaultSelect (copy, index: 20)
        ]]
        local crate = type(window) == "table" and type(window.crate) == "string" and window.crate or nil
        local skin = type(window) == "table" and type(window.skin) == "string" and window.skin or nil
        local odds = type(window) == "table" and window.odds == true

        if win.IsOpen then
            if crate and odds then
                openContents(crate)
                return
            end

            if crate then
                openPreview(crate, skin)
            end

            return
        end

        buildCards(true)
        layoutWindow()
        ancestor.Visible = false
        stepped = false
        win.Holder.Visible = true
        v176.Hide()
        parent.Visible = true
        win:Open()

        if crate and not odds then
            openPreview(crate, skin)
        end

        v45.Refresh(true)
        paintSubtitle()
        win.Title.Text = "SHOP"
        local setPlus = v45.SetPlus
        local v405 = a21.MenuManager.Has("Quests")
            and function()
                --[[
                  line: 141
                  upvalues:
                    a21 (copy, index: 1)
                ]]
                if a21.MenuManager.Has("Quests") then
                    a21.MenuManager.Open("Quests")
                end
            end
            or nil
        setPlus("tickets", v405)

        for _, v407 in v94 do
            paintCard(v407)
        end

        if v176 then
            v176.Paint()
        end

        for v408, v409 in v94 do
            weaponIcon.PreloadSkins(v409.skins)
            v409.previewIdx = 0
            v409.lastTurn = os.clock() + ((v408 - 1) * 0.8)

            if #v409.skins ~= 0 then
                v409.previewIdx = (v409.previewIdx % #v409.skins) + 1
                showPreview(v409, v409.skins[v409.previewIdx], true)
            end

            if v409.state == "open" and 0 < #v409.skins then
                v409.stopFx = v409.fx:Emit(1.6, {mode = "box", kind = "sparkle", speed = 30, grav = -50, size = 14, life = 1.5, box = Vector2.new(120, 70), colors = {v409.look.accent, theme.Lighten(v409.look.accent, 0.35)}})
            end
        end

        for v410, v411 in v94 do
            ui.Enter(v411.holder, Vector2.new(0, 18), (v410 * 0.05) + 0.04)
        end

        if a21.SeenShop then
            a21.SeenShop()
        end

        if crate and odds then
            task.delay(
                0.25,
                function()
                    --[[
                      line: 1056
                      upvalues:
                        win (copy, index: 1)
                        openContents (ref,  index: 2)
                        crate (copy, index: 3)
                    ]]
                    if win.IsOpen then
                        openContents(crate)
                    end
                end
            )
        end

        if ui.Gamepad then
            task.defer(
                function()
                    --[[
                      line: 1063
                      upvalues:
                        guiService (copy, index: 1)
                        defaultSelect (copy, index: 2)
                    ]]
                    guiService.SelectedObject = defaultSelect()
                end
            )
        end
    end

    local function closeWindow(a413)
        --[[
          name: closeWindow
          line: 1068
          upvalues:
            crateOpen (copy, index: 1)
            closeContents (copy, index: 2)
            v176 (ref,  index: 3)
            v94 (copy, index: 4)
            guiService (copy, index: 5)
            win (copy, index: 6)
        ]]
        if crateOpen.IsPlaying() then
            crateOpen.Stop()
        end

        closeContents()
        v176.Hide()

        for _, v415 in v94 do
            if v415.stopFx then
                v415.stopFx()
                v415.stopFx = nil
            end

            v415.fx:Clear()
        end

        local selectedObject = guiService.SelectedObject

        if selectedObject and selectedObject:IsDescendantOf(win.Root) then
            guiService.SelectedObject = nil
        end

        win:Close(a413)
    end

    local function back()
        --[[
          name: back
          line: 1088
          upvalues:
            crateOpen (copy, index: 1)
            ancestor (copy, index: 2)
            closeContents (copy, index: 3)
            v176 (ref,  index: 4)
            v298 (ref,  index: 5)
        ]]
        if crateOpen.IsPlaying() then
            return crateOpen.Back()
        end

        if ancestor.Visible then
            closeContents()
            return true
        end

        if v176.Shown() then
            v298()
            return true
        end

        return false
    end

    a21.MenuManager.Register("Shop", {open = openWindow, close = closeWindow, select = defaultSelect, back = back})

    state.PlayerStateChanged:Connect(
        function(a418)
            --[[
              line: 1108
              upvalues:
                a21 (copy, index: 1)
            ]]
            if a418 == "Match" and a21.MenuManager.IsOpen("Shop") then
                a21.MenuManager.Close("Shop", true)
            end
        end
    )

    local function relayout()
        --[[
          name: relayout
          line: 1113
          upvalues:
            win (copy, index: 1)
            layoutWindow (copy, index: 2)
            ancestor (copy, index: 3)
            layoutContents (copy, index: 4)
            v176 (ref,  index: 5)
            v45 (copy, index: 6)
            paintSubtitle (copy, index: 7)
            a21 (copy, index: 8)
            v94 (copy, index: 9)
            paintCard (copy, index: 10)
        ]]
        if win.IsOpen then
            layoutWindow()

            if ancestor.Visible then
                layoutContents()
            end

            v176.Layout()
            win.Refit()
            v45.Refresh(true)
            paintSubtitle()
            win.Title.Text = "SHOP"
            local setPlus = v45.SetPlus
            local v421 = a21.MenuManager.Has("Quests")
                and function()
                    --[[
                      line: 141
                      upvalues:
                        a21 (copy, index: 1)
                    ]]
                    if a21.MenuManager.Has("Quests") then
                        a21.MenuManager.Open("Quests")
                    end
                end
                or nil
            setPlus("tickets", v421)

            for _, v423 in v94 do
                paintCard(v423)
            end

            if v176 then
                v176.Paint()
            end
        end
    end

    ui.LayoutChanged:Connect(relayout)
    ui.OnResize(relayout)

    a21.Debug.shop = function(a424, stateKey, a426)
        --[[
          line: 1134
          upvalues:
            a21 (copy, index: 1)
            skins (copy, index: 2)
            win (copy, index: 3)
            layoutWindow (copy, index: 4)
            ancestor (copy, index: 5)
            layoutContents (copy, index: 6)
            v176 (ref,  index: 7)
            v45 (copy, index: 8)
            paintSubtitle (copy, index: 9)
            v94 (copy, index: 10)
            paintCard (copy, index: 11)
            openContents (ref,  index: 12)
            closeContents (copy, index: 13)
            mainButton (copy, index: 14)
            openCrate (ref,  index: 15)
            buyCrate (ref,  index: 16)
            v233 (ref,  index: 17)
            v247 (copy, index: 18)
            stepped (ref,  index: 19)
            crateOpen (copy, index: 20)
            guiService (copy, index: 21)
        ]]
        local viewports
        local contents

        if a424 == "open" then
            local crate
            local open = a21.MenuManager.Open
            local v431 = {}

            if type(stateKey) ~= "string" then
                crate = nil
            else
                crate = stateKey
            end

            v431.crate = crate
            open("Shop", v431)
        elseif a424 == "mock" then
            local v432

            if type(stateKey) ~= "table" then
                v432 = {shop = true, tickets = 35, robux = true}
            else
                v432 = stateKey
            end

            if v432.shop == nil then
                v432.shop = true
            end

            skins.SetMock(v432)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v176.Layout()
                win.Refit()
                v45.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v45.SetPlus
                local v434 = a21.MenuManager.Has("Quests")
                    and function()
                        --[[
                          line: 141
                          upvalues:
                            a21 (copy, index: 1)
                        ]]
                        if a21.MenuManager.Has("Quests") then
                            a21.MenuManager.Open("Quests")
                        end
                    end
                    or nil
                setPlus("tickets", v434)

                for _, v436 in v94 do
                    paintCard(v436)
                end

                if v176 then
                    v176.Paint()
                end
            end
        elseif a424 == "unmock" then
            skins.SetMock(nil)

            if win.IsOpen then
                layoutWindow()

                if ancestor.Visible then
                    layoutContents()
                end

                v176.Layout()
                win.Refit()
                v45.Refresh(true)
                paintSubtitle()
                win.Title.Text = "SHOP"
                local setPlus = v45.SetPlus
                local v438 = a21.MenuManager.Has("Quests")
                    and function()
                        --[[
                          line: 141
                          upvalues:
                            a21 (copy, index: 1)
                        ]]
                        if a21.MenuManager.Has("Quests") then
                            a21.MenuManager.Open("Quests")
                        end
                    end
                    or nil
                setPlus("tickets", v438)

                for _, v440 in v94 do
                    paintCard(v440)
                end

                if v176 then
                    v176.Paint()
                end
            end
        elseif a424 == "state" and type(stateKey) == "string" then
            local v441 = skins.Mock() or {shop = true, tickets = 35, robux = true}
            v441.states = v441.states or {}
            v441.states[stateKey] = a426 ~= "soon" and "open" or "soon"
            skins.SetMock(v441)
        elseif a424 == "tickets" and skins.Mock() then
            local v442 = skins.Mock()
            v442.tickets = tonumber(stateKey) or 0
            skins.SetMock(v442)
        elseif a424 == "contents" and type(stateKey) == "string" then
            openContents(stateKey)
        elseif a424 == "closeContents" then
            closeContents()
        elseif a424 == "open1" then
            local v443

            if type(stateKey) ~= "string" then
                v443 = v94[1] and v94[1].id
            else
                v443 = stateKey
            end

            local v444 = v443 and mainButton(v443)

            if v443 and v444 then
                task.spawn(openCrate, v443, v444)
            end
        elseif a424 == "buy" and type(stateKey) == "string" then
            task.spawn(buyCrate, stateKey, a426 == true, win.Holder)
        end

        local v445 = 0
        viewports = v445

        for _, descendant in win.Root:GetDescendants() do
            if descendant:IsA("ViewportFrame") then
                viewports += 1
            end
        end

        local parts = {}

        for _, v450 in v94 do
            local stringFormat = string.format
            local id = v450.id
            local state = v450.state
            local text = v450.main.Label.Text
            local v455 = if v450.buy1 and v450.buy1.Instance.Visible then v450.buy1.Label.Text .. " / " .. v450.buy3.Label.Text else "no robux"
            table.insert(parts, stringFormat("%s:%s %s | %s", id, state, text, v455))
        end

        local v456 = false
        local v457 = {open = win.IsOpen, shopOn = skins.ShopOn(), tickets = v45.Tickets.Amount.Label.Text, subtitle = win.Subtitle.Text, cards = table.concat(parts, " || ")}

        if ancestor.Visible then
            contents = v233

            if not contents then
                v456 = true
            end
        else
            v456 = true
        end

        if v456 then
            contents = false
        end

        v457.contents = contents
        v457.preview = v176.Shown() and v176.CrateId() or false
        v457.contentsTiles = #v247
        v457.viewports = viewports
        v457.stepped = stepped
        v457.playing = crateOpen.IsPlaying()
        v457.quests = a21.MenuManager.Has("Quests")
        v457.selected = if guiService.SelectedObject then guiService.SelectedObject:GetFullName() else false

        return v457
    end

    a21.Debug.crate = function(crate, a459, a460)
        --[[
          line: 1201
          upvalues:
            v298 (ref,  index: 1)
            v176 (ref,  index: 2)
            skins (copy, index: 3)
            win (copy, index: 4)
            a21 (copy, index: 5)
            openPreview (ref,  index: 6)
        ]]
        if crate == "back" then
            v298()
            return v176.State()
        end

        if type(crate) == "string" then
            if skins.Data.CrateWithdrawn(crate) or skins.CrateState(crate) == "off" then
                return "crate " .. crate .. " is withdrawn or off: no preview"
            end

            local skin

            if a459 ~= "select" then
                skin = nil
            elseif type(a460) ~= "string" then
                skin = nil
            else
                skin = a460
            end

            if win.IsOpen then
                if not v176.Shown() or v176.CrateId() ~= crate then
                    openPreview(crate, skin)
                elseif skin and not v176.Select(skin) then
                    return "no skin " .. skin .. " in " .. crate
                end
            else
                a21.MenuManager.Open("Shop", {crate = crate, skin = skin})
            end

            if a459 == "effect" then
                local v462 = v176.State()
                v462.played = v176.PlayEffect()
                return v462
            end
        end

        return v176.State()
    end
end

return v6