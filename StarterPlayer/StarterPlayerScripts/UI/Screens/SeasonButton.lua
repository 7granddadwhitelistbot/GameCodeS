local runService = game:GetService("RunService")
local v2 = {}
local imageColor3 = Color3.fromRGB(255, 202, 84)

function v2.Init(a4)
    --[[
      name: Init
      line: 33
      upvalues:
        imageColor3 (copy, index: 1)
        runService (copy, index: 2)
    ]]
    local ui = a4.UI
    local theme = a4.Theme
    local colors = theme.Colors
    local fonts = theme.Fonts
    local season = a4.Season
    local lobbyHud = a4.LobbyHud

    if not season or not lobbyHud then
        return
    end

    local data = season.Data
    local colors2 = data.COLORS
    local udim2FromOffset = UDim2.fromOffset
    local wallet = a4.Wallet
    local ui2 = ui.new("TextButton", {Name = "SeasonButton", AutoButtonColor = false, Text = "", Size = udim2FromOffset(300, 98), BackgroundTransparency = 1, Visible = false, (ui.Corner(16)), Parent = lobbyHud.Root})
    ui.TrackPress(ui2)
    local parent = ui.new("Frame", {Name = "Scaler", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.04, (ui.Corner(16)), Parent = ui2})
    ui.Gradient(colors2.Night:Lerp(colors.Void, 0.1), colors2.Aurora:Lerp(colors.Void, 0.66), 0).Parent = parent
    local v17 = ui.Stroke(colors2.Aurora, 1.5, 0.6)
    v17.Parent = parent
    local v18 = ui.CenterScale(ui2, "Hover")
    local parent2 = ui.new("Frame", {Name = "Sweep", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, ZIndex = 6, (ui.Corner(16)), Parent = parent})
    local ui3 = ui.new("UIGradient", {Rotation = 20, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.42, 1), NumberSequenceKeypoint.new(0.5, 0.86), NumberSequenceKeypoint.new(0.58, 1), NumberSequenceKeypoint.new(1, 1)}), Offset = Vector2.new(-1, 0), Parent = parent2})
    local parent3 = ui.new("Frame", {Name = "ReadyRing", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 0, (ui.Corner(16)), Parent = parent})
    local v22 = ui.Stroke(imageColor3, 2.5, 0.2)
    v22.Parent = parent3
    local v23 = ui.CenterScale(parent3, "Pulse")
    local parent4 = ui.new("Frame", {Name = "Emblem", ZIndex = 2, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = udim2FromOffset(56, 56), Parent = parent})
    local parent5 = ui.new("Frame", {Name = "Fx", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = parent4})
    local v26 = ui.Image(ui.Assets.Icons.Glow, {Name = "Light", ImageTransparency = 0.5, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.9, 1.9), ImageColor3 = colors2.Aurora, Parent = parent5})
    local seasonEmblem = ui.Assets.Icons.SeasonEmblem

    if type(seasonEmblem) ~= "string" or seasonEmblem == "" then
        local parent6 = ui.new("Frame", {Name = "Disc", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors2.Night, ZIndex = 3, (ui.Corner(UDim.new(0.5, 0))), Parent = parent5})
        ui.Stroke(colors2.Aurora, 2, 0.3).Parent = parent6
        ui.new("TextLabel", {Name = "S", AutoLocalize = false, TextScaled = true, ZIndex = 4, Size = UDim2.fromScale(1, 1), Text = "S" .. tostring(data.CURRENT.number), FontFace = fonts.Display, TextColor3 = colors2.Ice, Parent = parent6})
    else
        ui.Image(seasonEmblem, {Name = "Art", ZIndex = 3, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = parent5})
    end

    local parent7 = ui.new("TextLabel", {Name = "Title", Text = "SEASON PASS", TextSize = 19, ZIndex = 3, FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
    ui.TextStroke(colors.Void, 1.5, 0.45).Parent = parent7

    if a4.Loc.Lang() ~= "en" then
        a4.Loc.Fit(parent7)
    end

    local parent8 = ui.new("TextLabel", {Name = "Next", AutoLocalize = false, RichText = true, Text = "", TextSize = 12, ZIndex = 3, FontFace = fonts.Heavy, TextColor3 = colors2.Aurora, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
    ui.TextStroke(colors.Void, 1.2, 0.4).Parent = parent8
    local parent9 = ui.new("TextLabel", {Name = "NextName", AutoLocalize = false, Text = "", TextSize = 14, ZIndex = 3, FontFace = fonts.Bold, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
    ui.TextStroke(colors.Void, 1.2, 0.4).Parent = parent9
    local parent10 = ui.new("Frame", {Name = "NextArt", ZIndex = 2, AnchorPoint = Vector2.new(1, 0), Parent = parent})
    local parent11 = ui.new("Frame", {Name = "Float", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = parent10})
    local v34 = ui.Image(ui.Assets.Icons.Glow, {Name = "Light", ImageTransparency = 0.45, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.7, 1.7), ImageColor3 = imageColor3, Parent = parent11})
    local parent12 = ui.new("Frame", {Name = "Art", ZIndex = 3, Size = UDim2.fromScale(1, 1), Parent = parent11})
    local v36 = ui.CenterScale(parent11, "Float")
    local parent13 = ui.new("Frame", {Name = "TierRow", ZIndex = 3, Parent = parent})
    local parent14 = ui.new("Frame", {Name = "Tier", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.15, ZIndex = 3, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 9, 0, 9)), Parent = parent13})
    local v39 = ui.Stroke(colors2.Aurora, 1, 0.55)
    v39.Parent = parent14
    local parent15 = ui.new("TextLabel", {Name = "Level", AutoLocalize = false, Text = "TIER 1", TextSize = 15, ZIndex = 4, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent14})
    ui.TextStroke(colors.Void, 1.5, 0.3).Parent = parent15
    local v41 = ui.Bar({Name = "Bar", Stroke = false, TrackTransparency = 0.1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(1, -86, 0, 18), Color = colors2.Aurora, TrackColor = colors.Inset, Parent = parent13})
    v41.Frame.ZIndex = 3
    v41.Fill.ZIndex = 3
    local v42 = ui.Stroke(colors2.Aurora, 1, 0.55)
    v42.Parent = v41.Frame
    local ui4 = ui.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, ZIndex = 4, (ui.Corner(theme.Radius.Pill)), Parent = v41.Frame})
    local parent16 = ui.new("TextLabel", {Name = "Xp", AutoLocalize = false, Text = "", TextSize = 13, ZIndex = 5, Size = UDim2.fromScale(1, 1), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = v41.Frame})
    ui.TextStroke(colors.Void, 1.5, 0.3).Parent = parent16
    local parent17 = ui.new("TextLabel", {Name = "Gain", AutoLocalize = false, Text = "", TextSize = 18, Visible = false, ZIndex = 7, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 0, -2), Size = udim2FromOffset(80, 20), FontFace = fonts.Display, TextColor3 = colors2.Aurora, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent13})
    ui.TextStroke(colors.Void, 1.5, 0.3).Parent = parent17
    local ui5 = ui.new("TextLabel", {Name = "Sub", AutoLocalize = false, Text = "", TextSize = 14, Visible = false, ZIndex = 3, Size = UDim2.fromScale(1, 1), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent13})
    local v47 = wallet.ReadyBadge("CLAIM", {Name = "New", Height = 22, PadX = 9, ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Parent = parent})
    local textLabel = v47:FindFirstChildWhichIsA("TextLabel", true)
    textLabel.AutoLocalize = false
    local v49 = ui.CenterScale(v47, "Pulse")
    local left = a4.Wallet.Left
    local state = a4.State

    local function playedOnce()
        --[[
          name: playedOnce
          line: 170
          upvalues:
            state (copy, index: 1)
        ]]
        local stats

        if state.Mock then
            return true
        end

        local profile = state.Profile

        if type(profile) ~= "table" then
            stats = nil
        else
            stats = profile.stats
        end

        return type(stats) == "table" and 0 < (tonumber(stats.matches) or 0)
    end

    local function partyRow()
        --[[
          name: partyRow
          line: 180
          upvalues:
            a4 (copy, index: 1)
        ]]
        local party = a4.Party
        local row = party and party.Row

        if party and party.Root and party.Root.Visible and row and row.Visible then
            return row
        end

        return nil
    end

    local function columnTop()
        --[[
          name: columnTop
          line: 190
          upvalues:
            ui (copy, index: 1)
            lobbyHud (copy, index: 2)
            a4 (copy, index: 3)
        ]]
        local v59 = ui.TopInset()
        local instance = lobbyHud.PlayButton and lobbyHud.PlayButton.Instance
        local v61 = if instance and instance.Position.Y.Scale == 0 then instance.Position.Y.Offset else v59
        local v62 = ((v61 + 84) + 26) + 50 + 8
        local party = a4.Party
        local row = party and party.Row

        if const v65 = if party and party.Root and party.Root.Visible and row and row.Visible then row else nil then
            v62 = math.max(v62, (v65.Position.Y.Offset + v65.Size.Y.Offset) + 8, ((v59 + 160) + 108) + 8)
        end

        return v62
    end

    a4.LobbyColumnTop = columnTop

    local function nextReward()
        --[[
          name: nextReward
          line: 204
          upvalues:
            season (copy, index: 1)
            data (copy, index: 2)
        ]]
        local v67 = season.Level()
        local v68 = season.Premium()
        local v69

        for index = v67 + 1, data.CURRENT.levels do
            local v71 = if v68 then data.Reward(index, "premium") else nil
            local v72 = v71 or data.Reward(index, "free")
            v69 = data.Resolve(v72)

            if v69 then
                return index, v69
            end
        end

        return nil, nil
    end

    local function readyCount()
        --[[
          name: readyCount
          line: 217
          upvalues:
            season (copy, index: 1)
        ]]
        return season.PendingCount()
    end

    local v74 = {tickets = Color3.fromRGB(110, 170, 255), shards = colors2.AuroraViolet, xpBoost = colors2.Aurora, banner = colors2.Ice, title = colors2.Ice}
    local v75 = ""

    local function drawReward(a77)
        --[[
          name: drawReward
          line: 223
          upvalues:
            v75 (ref,  index: 1)
            parent12 (copy, index: 2)
            v74 (copy, index: 3)
            imageColor3 (copy, index: 4)
            wallet (copy, index: 5)
            a4 (copy, index: 6)
            ui (copy, index: 7)
            colors (copy, index: 8)
            v34 (copy, index: 9)
        ]]
        local text = tostring(a77.kind)
        local v79 = a77.id or a77.amount
        local v80 = text .. ":" .. tostring(v79)

        if v80 == v75 then
            return
        end

        local v81
        v75 = v80

        for _, child in parent12:GetChildren() do
            child:Destroy()
        end

        local v84 = v74[a77.kind] or imageColor3

        if a77.kind == "tickets" or a77.kind == "shards" then
            local icon = wallet.Icon
            local kind = a77.kind
            local v87 = {Name = "Icon", ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent12}
            icon(kind, 64, v87).Size = UDim2.fromScale(0.92, 0.92)
            v81 = v84
        elseif a77.kind == "skin" then
            if const v88 = a4.Skins and a4.Skins.Data and a4.Skins.Data.Get(a77.id) then
                v81 = if const v89 = a4.Skins.Data.Rarity(v88.rarity) then v89.color else v84
                local ui2 = ui.new("Frame", {Name = "Skin", Rotation = -20, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.15, 1.15), Parent = parent12})
                a4.WeaponIcon.Set(ui2, v88.weapon, {outline = false, glow = false, skin = v88.id})
            else
                v81 = v84
            end
        elseif a77.kind == "xpBoost" and (ui.Assets.Season.XpBoost or "") ~= "" then
            ui.Image(ui.Assets.Season.XpBoost, {Name = "Icon", ZIndex = 3, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = parent12})
            v81 = v84
        elseif a77.kind == "banner" then
            local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
            local parent = ui.new("Frame", {Name = "Banner", Rotation = -8, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.3, 0.62), Parent = parent12})
            local v93 = PlayerCard.Art({Scrim = "none", ZIndex = 3, Parent = parent, Banner = a77.id, Corner = UDim.new(0, 6)})
            ui.Stroke(colors.Stroke, 1.5, 0.6).Parent = v93.Frame
            v81 = v84
        elseif a77.kind == "title" then
            local parent = ui.new("Frame", {Name = "Plate", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.3, 0.42), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, ZIndex = 3, (ui.Corner(8)), Parent = parent12})
            ui.Stroke(v84, 1.5, 0.35).Parent = parent
            local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
            local v96 = PlayerCard.TitleLabel({Name = "Text", TextSize = 14, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -8, 1, -4), TextXAlignment = Enum.TextXAlignment.Center, Parent = parent})
            PlayerCard.SetTitle(v96, (a77.id or ""))
            v81 = v84
        else
            local icon = wallet.Icon
            local v98 = {Name = "Icon", ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent12}
            icon("tickets", 64, v98).Size = UDim2.fromScale(0.92, 0.92)
            v81 = v84
        end

        v34.ImageColor3 = v81
    end

    local compact = false
    local v100 = false

    local function layout(a102)
        --[[
          name: layout
          line: 268
          upvalues:
            compact (ref,  index: 1)
            ui (copy, index: 2)
            ui2 (copy, index: 3)
            columnTop (copy, index: 4)
            v100 (ref,  index: 5)
            udim2FromOffset (copy, index: 6)
            parent4 (copy, index: 7)
            parent7 (copy, index: 8)
            parent8 (copy, index: 9)
            parent9 (copy, index: 10)
            parent10 (copy, index: 11)
            parent13 (copy, index: 12)
            parent14 (copy, index: 13)
            parent15 (copy, index: 14)
            v41 (copy, index: 15)
            parent16 (copy, index: 16)
            parent17 (copy, index: 17)
            v47 (copy, index: 18)
            textLabel (copy, index: 19)
        ]]
        compact = ui.Compact
        local v103 = ui.TopInset()
        ui2.AnchorPoint = Vector2.new(1, 0)

        if not compact then
            ui2.Position = UDim2.new(1, -28, 0, v103 + 14)
            ui2.Size = udim2FromOffset(300, 98)
            parent4.Size = udim2FromOffset(56, 56)
            parent4.Position = UDim2.new(0, 12, 0, 38)
            parent7.Position = udim2FromOffset(80, 8)
            parent7.Size = UDim2.new(1, -164, 0, 22)
            parent7.TextSize = 19
            parent8.Position = udim2FromOffset(80, 31)
            parent8.Size = UDim2.new(1, -164, 0, 15)
            parent8.TextSize = 12
            parent9.Visible = true
            parent9.Position = udim2FromOffset(80, 46)
            parent9.Size = UDim2.new(1, -164, 0, 18)
            parent9.TextSize = 14
            parent10.Size = udim2FromOffset(62, 62)
            parent10.Position = UDim2.new(1, -12, 0, 5)
            parent13.Position = udim2FromOffset(80, 70)
            parent13.Size = UDim2.new(1, -92, 0, 20)
            parent14.Size = UDim2.fromOffset(0, 20)
            parent15.TextSize = 15
            v41.Frame.Size = UDim2.new(1, -78, 0, 18)
            parent16.TextSize = 13
            parent17.TextSize = 18
            v47.AnchorPoint = Vector2.new(0.5, 0.5)
            v47.Position = UDim2.new(1, -43, 0, 4)
            textLabel.TextSize = 13

            return
        end

        local position = UDim2.new(1, -16, 0, (columnTop()))

        if not a102 or not v100 or not ui2.Visible then
            ui2.Position = position
        else
            ui.Tween(ui2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = position})
        end

        v100 = true
        ui2.Size = udim2FromOffset(240, 68)
        parent4.Size = udim2FromOffset(40, 40)
        parent4.Position = UDim2.new(0, 6, 0.5, 0)
        parent7.Position = udim2FromOffset(52, 4)
        parent7.Size = UDim2.new(1, -106, 0, 20)
        parent7.TextSize = 16
        parent8.Position = udim2FromOffset(52, 24)
        parent8.Size = UDim2.new(1, -106, 0, 17)
        parent8.TextSize = 14
        parent9.Visible = false
        parent10.Size = udim2FromOffset(40, 40)
        parent10.Position = UDim2.new(1, -8, 0, 3)
        parent13.Position = udim2FromOffset(52, 45)
        parent13.Size = UDim2.new(1, -60, 0, 20)
        parent14.Size = UDim2.fromOffset(0, 20)
        parent15.TextSize = 14
        v41.Frame.Size = UDim2.new(1, -70, 0, 18)
        parent16.TextSize = 14
        parent17.TextSize = 16
        v47.AnchorPoint = Vector2.new(0, 0)
        v47.Position = udim2FromOffset(52, 23)
        textLabel.TextSize = 14
    end

    local v105 = -1
    local count = 0
    local v107 = false

    local function xpTextFor(a109)
        --[[
          name: xpTextFor
          line: 341
          upvalues:
            data (copy, index: 1)
            a4 (copy, index: 2)
            ui (copy, index: 3)
            compact (ref,  index: 4)
        ]]
        local v110, v111 = data.Progress(a109)

        if v111 <= 0 then
            return (a4.Loc.T("MAX"))
        end

        local v112 = ui.FormatNumber(v110)
        local v113 = ui.FormatNumber(v111)
        local v114 = compact and "" or " " .. a4.Loc.T("XP")

        return v112 .. " / " .. v113 .. v114
    end

    local function fracOf(a116)
        --[[
          name: fracOf
          line: 347
          upvalues:
            data (copy, index: 1)
        ]]
        local v117, v118 = data.Progress(a116)

        if 0 < v118 then
            return (math.clamp(v117 / v118, 0, 1))
        end

        return 1
    end

    local function setTier(tier)
        --[[
          name: setTier
          line: 351
          upvalues:
            parent15 (copy, index: 1)
            a4 (copy, index: 2)
        ]]
        parent15.Text = a4.Loc.T("TIER") .. " " .. tostring(tier)
    end

    local function onScreen()
        --[[
          name: onScreen
          line: 354
          upvalues:
            ui2 (copy, index: 1)
            lobbyHud (copy, index: 2)
        ]]
        return ui2.Visible and lobbyHud.Root.Visible and (0 < ui2.AbsoluteSize.X)
    end

    local function playGain(a123, a124)
        --[[
          name: playGain
          line: 357
          upvalues:
            count (ref,  index: 1)
            v107 (ref,  index: 2)
            parent17 (copy, index: 3)
            ui (copy, index: 4)
            a4 (copy, index: 5)
            parent5 (copy, index: 6)
            data (copy, index: 7)
            v41 (copy, index: 8)
            ui4 (copy, index: 9)
            parent15 (copy, index: 10)
            parent14 (copy, index: 11)
            parent16 (copy, index: 12)
            xpTextFor (copy, index: 13)
        ]]
        count += 1
        local v125 = count
        v107 = true

        task.spawn(
            function()
                --[[
                  line: 361
                  upvalues:
                    parent17 (copy, index: 1)
                    ui (copy, index: 2)
                    a124 (copy, index: 3)
                    a123 (copy, index: 4)
                    a4 (copy, index: 5)
                    parent5 (copy, index: 6)
                    data (copy, index: 7)
                    v125 (copy, index: 8)
                    count (ref,  index: 9)
                    v41 (copy, index: 10)
                    ui4 (copy, index: 11)
                    v107 (ref,  index: 12)
                    parent15 (copy, index: 13)
                    parent14 (copy, index: 14)
                    parent16 (copy, index: 15)
                    xpTextFor (copy, index: 16)
                ]]
                local v126
                local v127
                parent17.Text = "+" .. ui.FormatNumber(a124 - a123)
                parent17.Visible = true
                parent17.TextTransparency = 0
                ui.Pop(parent17, 1.6)
                a4.Sounds.Play("XP_Tick")
                ui.Bump(parent5, 0.12)
                local v128 = data.LevelOf(a123)
                local v129 = data.LevelOf(a124)
                v126 = v128

                while v126 < v129 and v125 == count do
                    v41.Set(1, false, TweenInfo.new(0.45, Enum.EasingStyle.Quad))
                    ui4.BackgroundTransparency = 0.45
                    local v130 = {BackgroundTransparency = 1}
                    ui.Tween(ui4, TweenInfo.new(0.5), v130)
                    task.wait(0.5)

                    if v125 ~= count then
                        v107 = false
                        return
                    end

                    local v131 = v126 + 1
                    parent15.Text = a4.Loc.T("TIER") .. " " .. tostring(v131)
                    ui.Pop(parent14, 1.35)
                    a4.Sounds.Play("Coin")
                    v41.Set(0, true)
                    v126 = v131
                end

                if v125 ~= count then
                    return
                end

                ui4.BackgroundTransparency = 0.45
                local v132 = {BackgroundTransparency = 1}
                ui.Tween(ui4, TweenInfo.new(0.7), v132)
                local set = v41.Set
                local v134, v135 = data.Progress(a124)

                if not (0 < v135) then
                    v127 = 1
                    v127 = v125
                else
                    v127 = math.clamp(v134 / v135, 0, 1)
                    v127 = v125
                end

                set(v127, false, TweenInfo.new(0.8, Enum.EasingStyle.Quad))
                parent16.Text = xpTextFor(a124)
                v107 = false
                task.wait(1.4)

                if v127 == count then
                    local v136 = {TextTransparency = 1}
                    ui.Tween(parent17, TweenInfo.new(0.4), v136)
                    task.wait(0.4)

                    if v125 == count then
                        parent17.Visible = false
                    end
                end
            end
        )
    end

    local ready = 0

    local function paint()
        --[[
          name: paint
          line: 405
          upvalues:
            season (copy, index: 1)
            ui2 (copy, index: 2)
            state (copy, index: 3)
            colors2 (copy, index: 4)
            v39 (copy, index: 5)
            v41 (copy, index: 6)
            v42 (copy, index: 7)
            v17 (copy, index: 8)
            imageColor3 (copy, index: 9)
            v105 (ref,  index: 10)
            count (ref,  index: 11)
            v107 (ref,  index: 12)
            data (copy, index: 13)
            parent15 (copy, index: 14)
            a4 (copy, index: 15)
            parent16 (copy, index: 16)
            xpTextFor (copy, index: 17)
            lobbyHud (copy, index: 18)
            parent17 (copy, index: 19)
            ui (copy, index: 20)
            parent5 (copy, index: 21)
            ui4 (copy, index: 22)
            parent14 (copy, index: 23)
            ui5 (copy, index: 24)
            left (copy, index: 25)
            nextReward (copy, index: 26)
            parent10 (copy, index: 27)
            drawReward (copy, index: 28)
            compact (ref,  index: 29)
            parent8 (copy, index: 30)
            colors (copy, index: 31)
            parent9 (copy, index: 32)
            ready (ref,  index: 33)
            v47 (copy, index: 34)
            parent3 (copy, index: 35)
            textLabel (copy, index: 36)
        ]]
        local v139
        local v140 = season.Phase()
        local visible = season.HasData()
        if visible then
            visible = false

            if v140 ~= "ended" then
                if state.Mock then
                    visible = true
                else
                    local stats
                    local profile = state.Profile

                    if type(profile) ~= "table" then
                        stats = nil
                    else
                        stats = profile.stats
                    end

                    visible = type(stats) == "table" and 0 < (tonumber(stats.matches) or 0)
                end
            end
        end

        ui2.Visible = visible

        if not ui2.Visible then
            return
        end

        local v144 = season.Premium()

        if v144 then
            v139 = colors2.Gold
        else
            v139 = colors2.Aurora
        end

        v39.Color = v139
        v41.SetColor(v139)
        v42.Color = v139
        v17.Color = if v144 then imageColor3 else colors2.Aurora
        v17.Thickness = v144 and 2 or 1.5
        v17.Transparency = v144 and 0.15 or 0.6
        local set, v146
        local v147, v148, v149 = false, false, false
        local v150 = season.Xp()

        if v105 < 0 then
            v149 = true
        elseif not (v150 < v105) then
            if not (v105 < v150) then
                v148 = true
            else
                v146 = ui2.Visible

                if v146 then
                    v146 = lobbyHud.Root.Visible
                    v146 = v146 and 0 < ui2.AbsoluteSize.X
                end

                v147 = true
            end
        else
            v149 = true
        end

        if v147 then
            if v146 then
                local v151 = v105
                v105 = v150
                count += 1
                local v152 = count
                v107 = true

                task.spawn(
                    function()
                        --[[
                          line: 361
                          upvalues:
                            parent17 (copy, index: 1)
                            ui (copy, index: 2)
                            v150 (copy, index: 3)
                            v151 (copy, index: 4)
                            a4 (copy, index: 5)
                            parent5 (copy, index: 6)
                            data (copy, index: 7)
                            v152 (copy, index: 8)
                            count (ref,  index: 9)
                            v41 (copy, index: 10)
                            ui4 (copy, index: 11)
                            v107 (ref,  index: 12)
                            parent15 (copy, index: 13)
                            parent14 (copy, index: 14)
                            parent16 (copy, index: 15)
                            xpTextFor (copy, index: 16)
                        ]]
                        local v153
                        local v154
                        parent17.Text = "+" .. ui.FormatNumber(v150 - v151)
                        parent17.Visible = true
                        parent17.TextTransparency = 0
                        ui.Pop(parent17, 1.6)
                        a4.Sounds.Play("XP_Tick")
                        ui.Bump(parent5, 0.12)
                        local v155 = data.LevelOf(v151)
                        local v156 = data.LevelOf(v150)
                        v153 = v155

                        while v153 < v156 and v152 == count do
                            v41.Set(1, false, TweenInfo.new(0.45, Enum.EasingStyle.Quad))
                            ui4.BackgroundTransparency = 0.45
                            local v157 = {BackgroundTransparency = 1}
                            ui.Tween(ui4, TweenInfo.new(0.5), v157)
                            task.wait(0.5)

                            if v152 ~= count then
                                v107 = false
                                return
                            end

                            local v158 = v153 + 1
                            parent15.Text = a4.Loc.T("TIER") .. " " .. tostring(v158)
                            ui.Pop(parent14, 1.35)
                            a4.Sounds.Play("Coin")
                            v41.Set(0, true)
                            v153 = v158
                        end

                        if v152 ~= count then
                            return
                        end

                        ui4.BackgroundTransparency = 0.45
                        local v159 = {BackgroundTransparency = 1}
                        ui.Tween(ui4, TweenInfo.new(0.7), v159)
                        local set = v41.Set
                        local v161, v162 = data.Progress(v150)

                        if not (0 < v162) then
                            v154 = 1
                            v154 = v152
                        else
                            v154 = math.clamp(v161 / v162, 0, 1)
                            v154 = v152
                        end

                        set(v154, false, TweenInfo.new(0.8, Enum.EasingStyle.Quad))
                        parent16.Text = xpTextFor(v150)
                        v107 = false
                        task.wait(1.4)

                        if v154 == count then
                            local v163 = {TextTransparency = 1}
                            ui.Tween(parent17, TweenInfo.new(0.4), v163)
                            task.wait(0.4)

                            if v152 == count then
                                parent17.Visible = false
                            end
                        end
                    end
                )
            else
                v148 = true
            end
        end

        if v148 and v150 == v105 and not v107 then
            local v164 = data.LevelOf(v150)
            parent15.Text = a4.Loc.T("TIER") .. " " .. tostring(v164)
            parent16.Text = xpTextFor(v150)
        end

        if v149 then
            local clampedValue
            v105 = v150
            count += 1
            v107 = false
            local v166 = data.LevelOf(v150)
            parent15.Text = a4.Loc.T("TIER") .. " " .. tostring(v166)
            set = v41.Set
            local v167, v168 = data.Progress(v150)

            if not (0 < v168) then
                clampedValue = 1
            else
                clampedValue = math.clamp(v167 / v168, 0, 1)
            end

            set(clampedValue, true)
            parent16.Text = xpTextFor(v150)
        end

        local visible2 = v140 == "soon"
        ui5.Visible = visible2
        parent14.Visible = not visible2
        v41.Frame.Visible = not visible2

        if visible2 then
            ui5.Text = a4.Loc.T("STARTS IN") .. " " .. left(season.StartsIn())
        end

        local v170, v171 = nextReward()
        parent10.Visible = v171 ~= nil
        local v172 = colors2.Aurora:ToHex()
        local v173 = season.TimeLeft()
        local v174 = not visible2 and 0 < v173 and v173 < 259200

        if v171 and v170 then
            drawReward(v171)
            local text = a4.Loc.T(data.RewardName(v171))

            if compact then
                parent8.Text = string.format("<font color=\"#%s\">%s</font>  %s", v172, a4.Loc.T("NEXT"), text)
                parent8.TextColor3 = colors.Text
            else
                parent8.Text = if v174 then a4.Loc.T("ENDS IN") .. " " .. left(v173) else a4.Loc.T("NEXT") .. "  ·  " .. a4.Loc.T("TIER") .. " " .. tostring(v170)
                parent8.TextColor3 = if v174 then imageColor3 else colors2.Aurora
                parent9.Text = text
            end
        else
            parent8.Text = if v174 then a4.Loc.T("ENDS IN") .. " " .. left(v173) else a4.Loc.T("ALL TIERS REACHED")
            parent8.TextColor3 = if v174 then imageColor3 else colors2.Aurora
            parent9.Text = ""
        end

        ready = v140 ~= "live" and 0 or season.PendingCount()
        v47.Visible = 0 < ready
        parent3.Visible = 0 < ready
        parent8.Visible = not (compact and 0 < ready)
        textLabel.Text = string.format("%s %d", a4.Loc.T("CLAIM"), ready)
    end

    ui2.MouseEnter:Connect(
        function()
            --[[
              line: 476
              upvalues:
                ui (copy, index: 1)
                v18 (copy, index: 2)
                theme (copy, index: 3)
            ]]
            if not ui.Touch then
                ui.Tween(v18, theme.Tween.PopSmall, {Scale = 1.03})
            end
        end
    )

    ui2.MouseLeave:Connect(
        function()
            --[[
              line: 481
              upvalues:
                ui (copy, index: 1)
                v18 (copy, index: 2)
                theme (copy, index: 3)
            ]]
            ui.Tween(v18, theme.Tween.Fast, {Scale = 1})
        end
    )

    ui2.Activated:Connect(
        function()
            --[[
              line: 484
              upvalues:
                a4 (copy, index: 1)
            ]]
            a4.Sounds.Play("Click")
            a4.MenuManager.Open("Season")
        end
    )

    ui.Every(ui2, 20, paint)

    ui.Every(
        parent2,
        0.03333333333333333,
        function()
            --[[
              line: 492
              upvalues:
                ui2 (copy, index: 1)
                lobbyHud (copy, index: 2)
                ui3 (copy, index: 3)
                v26 (copy, index: 4)
                v36 (copy, index: 5)
                ready (ref,  index: 6)
                v23 (copy, index: 7)
                v22 (copy, index: 8)
                v49 (copy, index: 9)
            ]]
            if not ui2.Visible or not lobbyHud.Root.Visible then
                return
            end

            local timestamp = os.clock()
            local v177 = timestamp % 6 / 1.2
            local newVector2 = Vector2.new
            local x = not (v177 < 1) and -1 or -1 + 2 * v177
            ui3.Offset = newVector2(x, 0)
            v26.ImageTransparency = (math.sin(timestamp * 1.6) * 0.12) + 0.5
            v36.Scale = (math.sin(timestamp * 2.1) * 0.03) + 1

            if 0 < ready then
                local v180 = timestamp % 1.6 / 1.6
                v23.Scale = 1 + (0.09 * v180)
                v22.Transparency = 0.15 + (0.85 * v180)
                v49.Scale = (((math.sin(timestamp * 3.6) * 0.5) + 0.5) * 0.07) + 1
            end
        end
    )

    season.Changed:Connect(paint)
    state.ProfileChanged:Connect(paint)

    lobbyHud.Root:GetPropertyChangedSignal("Visible"):Connect(
        function()
            --[[
              line: 511
              upvalues:
                lobbyHud (copy, index: 1)
                paint (copy, index: 2)
            ]]
            if lobbyHud.Root.Visible then
                task.delay(0.6, paint)
            end
        end
    )

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 516
              upvalues:
                layout (copy, index: 1)
                paint (copy, index: 2)
            ]]
            layout()
            paint()
        end
    )

    ui.TopInsetChanged:Connect(layout)

    if lobbyHud.PlayButton then
        lobbyHud.PlayButton.Instance:GetPropertyChangedSignal("Position"):Connect(
            function()
                --[[
                  line: 523
                  upvalues:
                    ui (copy, index: 1)
                    layout (copy, index: 2)
                ]]
                if ui.Compact then
                    layout()
                end
            end
        )
    end

    task.spawn(
        function()
            --[[
              line: 530
              upvalues:
                a4 (copy, index: 1)
                ui (copy, index: 2)
                layout (copy, index: 3)
            ]]
            local timestamp = os.clock()

            while true do
                if a4.Party and a4.Party.Root and a4.Party.Row then
                    local function moved()
                        --[[
                          name: moved
                          line: 538
                          upvalues:
                            ui (copy, index: 1)
                            layout (copy, index: 2)
                        ]]
                        if ui.Compact then
                            layout(true)
                        end
                    end

                    a4.Party.Root:GetPropertyChangedSignal("Visible"):Connect(moved)
                    a4.Party.Row:GetPropertyChangedSignal("Visible"):Connect(moved)

                    if ui.Compact then
                        layout(true)
                    end

                    return
                end

                if 60 < os.clock() - timestamp then
                    return
                end

                task.wait(0.5)
            end
        end
    )

    layout()
    paint()
    a4.SeasonButton = ui2

    if runService:IsStudio() and a4.Debug then
        local function mockWith(a184)
            --[[
              name: mockWith
              line: 553
              upvalues:
                season (copy, index: 1)
                a4 (copy, index: 2)
            ]]
            local v185 = {xp = season.Xp(), premium = season.Premium(), seen = season.Seen(), boost = season.Boost()}

            for v186, v187 in a184 do
                v185[v186] = v187
            end

            if a4.Debug.season then
                a4.Debug.season("mock", v185)
            end
        end

        a4.Debug.seasonButton = function(a188, a189)
            --[[
              line: 562
              upvalues:
                mockWith (copy, index: 1)
                season (copy, index: 2)
                v105 (ref,  index: 3)
                data (copy, index: 4)
                a4 (copy, index: 5)
                paint (copy, index: 6)
                nextReward (copy, index: 7)
                ui2 (copy, index: 8)
                lobbyHud (copy, index: 9)
                parent15 (copy, index: 10)
                parent16 (copy, index: 11)
                ready (ref,  index: 12)
            ]]
            local next

            if a188 == "gain" then
                mockWith({xp = season.Xp() + (tonumber(a189) or 150)})
            elseif a188 == "xp" then
                v105 = -1
                mockWith({xp = tonumber(a189) or 0})
            elseif a188 == "ready" then
                mockWith({seen = math.max(1, season.Level() - 1), xp = math.max(season.Xp(), data.XpForLevel(3))})
            elseif a188 == "premium" then
                mockWith({premium = a189 ~= false})
            elseif a188 == "real" then
                v105 = -1

                if a4.Debug.season then
                    a4.Debug.season("mock", false)
                end
            end

            paint()
            local v191, v192 = nextReward()
            local v193 = {visible = ui2.Visible, shown = ui2.Visible and lobbyHud.Root.Visible, pos = tostring(ui2.AbsolutePosition), size = tostring(ui2.AbsoluteSize), level = parent15.Text, xp = parent16.Text, nextTier = v191
                or false}

            if v192 then
                next = data.RewardName(v192)
            else
                next = false
            end

            v193.next = next
            v193.ready = ready
            v193.premium = season.Premium()

            return v193
        end
    end
end

return v2