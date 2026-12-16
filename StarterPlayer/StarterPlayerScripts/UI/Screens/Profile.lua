local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local Cosmetics = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Cosmetics"))
local Cards = require(script.Parent.Parent:WaitForChild("Cards"))
local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
local v7 = {}

local function hex(a9)
    --[[
      name: hex
      line: 29
    ]]
    return string.format("#%02X%02X%02X", math.floor((a9.R * 255) + 0.5), math.floor((a9.G * 255) + 0.5), (math.floor((a9.B * 255) + 0.5)))
end

function v7.Init(a10)
    --[[
      name: Init
      line: 33
      upvalues:
        players (copy, index: 1)
        Cosmetics (copy, index: 2)
        PlayerCard (copy, index: 3)
        Cards (copy, index: 4)
        runService (copy, index: 5)
    ]]
    local v11 = false
    local ui = a10.UI
    local theme = a10.Theme
    local state = a10.State
    local remotes = a10.Remotes
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local localPlayer = players.LocalPlayer
    local tab2 = "banner"
    local v21 = {title = "", banner = Cosmetics.DEFAULT_BANNER}
    local v22 = {}
    local v23 = false

    local function card()
        --[[
          name: card
          line: 46
          upvalues:
            state (copy, index: 1)
        ]]
        local profile = state.Profile
        local card = type(profile) == "table" and profile.card or nil

        if type(card) ~= "table" then
            return nil
        end

        return card
    end

    local function owned(a28)
        --[[
          name: owned
          line: 51
          upvalues:
            state (copy, index: 1)
        ]]
        local card
        local profile = state.Profile
        local card2 = type(profile) == "table" and profile.card or nil

        if type(card2) ~= "table" then
            card = nil
        else
            card = card2
        end

        local v32 = card and (if a28 == "banner" then card.banners else card.titles)

        if type(v32) ~= "table" then
            return {}
        end

        return v32
    end

    local function equipped(a34)
        --[[
          name: equipped
          line: 56
          upvalues:
            v22 (copy, index: 1)
            state (copy, index: 2)
            Cosmetics (copy, index: 3)
        ]]
        local v35 = v22[a34]
        if v35 ~= nil then
            return v35
        end

        local get = state.Get
        local v37 = a34 ~= "banner" and "Title" or "Banner"
        local v38 = get(v37)

        if type(v38) == "string" then
            return v38
        end

        local card
        local profile = state.Profile
        local card2 = type(profile) == "table" and profile.card or nil

        if type(card2) ~= "table" then
            card = nil
        else
            card = card2
        end

        local v42 = card and (if a34 == "banner" then card.banner else card.title)

        if type(v42) == "string" then
            return v42
        end

        if a34 == "banner" then
            return Cosmetics.DEFAULT_BANNER
        end

        return ""
    end

    local function owns(a44, a45)
        --[[
          name: owns
          line: 69
          upvalues:
            Cosmetics (copy, index: 1)
            state (copy, index: 2)
        ]]
        local card
        local v47
        local owns = Cosmetics.Owns
        local profile = state.Profile
        local card2 = type(profile) == "table" and profile.card or nil

        if type(card2) ~= "table" then
            card = nil
        else
            card = card2
        end

        local v51 = card and (if a44 == "banner" then card.banners else card.titles)

        if type(v51) ~= "table" then
            v47 = {}
        else
            v47 = v51
        end

        return owns(v47, a44, a45)
    end

    local function trophies()
        --[[
          name: trophies
          line: 72
          upvalues:
            state (copy, index: 1)
        ]]
        local number = tonumber(state.Get("Trophies"))
        if not number then
            if state.Profile then
                number = tonumber(state.Profile.trophies)
                number = number or 0
            else
                number = 0
            end
        end

        return (math.max(0, (math.floor(number))))
    end

    local function paintBanner(parent, banner)
        --[[
          name: paintBanner
          line: 78
          upvalues:
            PlayerCard (copy, index: 1)
        ]]
        return PlayerCard.Art({Scrim = "none", Parent = parent, Banner = banner, Corner = UDim.new(0, 0), ZIndex = parent.ZIndex})
    end

    local v57 = ui.Window(
        {
            Name = "Profile",
            Title = "PROFILE",
            Subtitle = "Your card: what everyone sees in the lobby, the match intro and the scoreboard",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = udim2FromOffset(1180, 760),
            Parent = a10.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 92
                  upvalues:
                    a10 (copy, index: 1)
                ]]
                a10.MenuManager.Close("Profile")
            end)
        }
    )
    local content = v57.Content
    local selectionImageObject = ui.new("Frame", {Name = "ProfileSelection", Size = UDim2.fromScale(1, 1), ui.Corner(14), ui.Stroke(colors.Accent, 3, 0)})
    local v60 = Cards.Detail({Name = "Card", Parent = content})
    v60.Meta.AutoLocalize = false
    v60.Name.AutoLocalize = false
    v60.Icon.Visible = false
    v60.Action.Label.AutoLocalize = false
    v60.Tile.BackgroundTransparency = 1
    v60.TileGrad.Enabled = false
    v60.TileGlow.Visible = false
    v60.Badge.Visible = false
    v60.Lock.Visible = false
    v60.BarCap.Visible = false
    v60.BarGoal.Visible = false
    v60.Bar.Frame.Visible = false
    local parent = ui.new("Frame", {Name = "Stage", BackgroundTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = v60.Tile})
    local parent2 = ui.new("Frame", {Name = "VsPreview", BackgroundTransparency = 1, Visible = false, Parent = v60.Panel})
    local ui2 = ui.new("TextLabel", {Name = "Caption", Text = "IN THE MATCH INTRO", TextSize = 13, Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = parent2})
    local parent3 = ui.new("Frame", {Name = "Stage", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 24), Parent = parent2})

    local function cardData(banner, title)
        --[[
          name: cardData
          line: 121
          upvalues:
            localPlayer (copy, index: 1)
            state (copy, index: 2)
        ]]
        local v68 = {name = localPlayer.DisplayName, userId = localPlayer.UserId, id = "p" .. tostring(localPlayer.UserId), banner = banner, title = title}
        local number = tonumber(state.Get("Trophies"))
        if not number then
            if state.Profile then
                number = tonumber(state.Profile.trophies)
                number = number or 0
            else
                number = 0
            end
        end

        v68.trophies = math.max(0, (math.floor(number)))

        return v68
    end

    local newPlayerCard = PlayerCard.new
    local v71 = {Name = "Preview", Form = "lobby", ZIndex = 3}
    local defaultBanner = Cosmetics.DEFAULT_BANNER
    local data = {title = "", name = localPlayer.DisplayName, userId = localPlayer.UserId, id = "p" .. tostring(localPlayer.UserId), banner = defaultBanner}
    local number = tonumber(state.Get("Trophies"))
    if not number then
        if state.Profile then
            number = tonumber(state.Profile.trophies)

            if not number then
                v11 = true
            end
        else
            v11 = true
        end
    end

    if v11 then
        number = 0
    end

    local v75 = false
    data.trophies = math.max(0, (math.floor(number)))
    v71.Data = data
    v71.Size = UDim2.fromScale(1, 1)
    v71.Parent = parent
    local playerCard = newPlayerCard(v71)
    local newPlayerCard2 = PlayerCard.new
    local v78 = {Name = "PreviewVs", Form = "vs", ZIndex = 3}
    local defaultBanner2 = Cosmetics.DEFAULT_BANNER
    local data2 = {title = "", name = localPlayer.DisplayName, userId = localPlayer.UserId, id = "p" .. tostring(localPlayer.UserId), banner = defaultBanner2}
    local number2 = tonumber(state.Get("Trophies"))
    if not number2 then
        if state.Profile then
            number2 = tonumber(state.Profile.trophies)

            if not number2 then
                v75 = true
            end
        else
            v75 = true
        end
    end

    if v75 then
        number2 = 0
    end

    data2.trophies = math.max(0, (math.floor(number2)))
    v78.Data = data2
    v78.Size = UDim2.fromScale(1, 1)
    v78.Parent = parent3
    local playerCard2 = newPlayerCard2(v78)
    local v83 = {}

    function v83.Set(banner, title)
        --[[
          name: Set
          line: 127
          upvalues:
            localPlayer (copy, index: 1)
            state (copy, index: 2)
            PlayerCard (copy, index: 3)
            playerCard (copy, index: 4)
            parent2 (copy, index: 5)
            playerCard2 (copy, index: 6)
            v83 (copy, index: 7)
        ]]
        local v86 = false
        local last = {name = localPlayer.DisplayName, userId = localPlayer.UserId, id = "p" .. tostring(localPlayer.UserId), banner = banner, title = title}
        local number = tonumber(state.Get("Trophies"))
        if not number then
            if state.Profile then
                number = tonumber(state.Profile.trophies)

                if not number then
                    v86 = true
                end
            else
                v86 = true
            end
        end

        if v86 then
            number = 0
        end

        last.trophies = math.max(0, (math.floor(number)))
        PlayerCard.Update(playerCard, last)

        if parent2.Visible then
            PlayerCard.Update(playerCard2, last)
        end

        v83.last = last
    end

    local function paintStage()
        --[[
          name: paintStage
          line: 136
          upvalues:
            Cosmetics (copy, index: 1)
            tab2 (ref,  index: 2)
            v21 (copy, index: 3)
            v22 (copy, index: 4)
            state (copy, index: 5)
            v83 (copy, index: 6)
        ]]
        local v90
        local v91
        local banner = Cosmetics.Banner

        if tab2 ~= "banner" then
            local banner2 = v22.banner

            if banner2 == nil then
                local v94 = state.Get("Banner")

                if type(v94) ~= "string" then
                    local card
                    local profile = state.Profile
                    local card2 = type(profile) == "table" and profile.card or nil

                    if type(card2) ~= "table" then
                        card = nil
                    else
                        card = card2
                    end

                    local banner3 = card and card.banner

                    if type(banner3) ~= "string" then
                        v90 = Cosmetics.DEFAULT_BANNER
                    else
                        v90 = banner3
                    end
                else
                    v90 = v94
                end
            else
                v90 = banner2
            end
        else
            v90 = v21.banner
        end

        local v99 = banner(v90) or Cosmetics.Banner(Cosmetics.DEFAULT_BANNER)
        local set = v83.Set
        local id = v99.id

        if tab2 ~= "title" then
            local title = v22.title

            if title == nil then
                local v103 = state.Get("Title")

                if type(v103) ~= "string" then
                    local card
                    local profile = state.Profile
                    local card3 = type(profile) == "table" and profile.card or nil

                    if type(card3) ~= "table" then
                        card = nil
                    else
                        card = card3
                    end

                    local title2 = card and card.title

                    if type(title2) ~= "string" then
                        v91 = ""
                    else
                        v91 = title2
                    end
                else
                    v91 = v103
                end
            else
                v91 = title
            end
        else
            v91 = v21.title
        end

        set(id, v91)
    end

    v60.Link.Visible = false
    local parent4 = ui.new("Frame", {Name = "Tabs", Size = UDim2.new(1, 0, 0, 48), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = content})
    local v109 = {}
    local v110 = nil

    for layoutOrder, name in {"banner", "title"} do
        local text
        local tab = Cards.Tab
        local v115 = {Name = name}

        if name == "banner" then
            text = "BANNERS"
        else
            text = "TITLES"
        end

        v115.Text = text
        v115.Glyph = name ~= "banner" and "person" or "flag"
        v115.LayoutOrder = layoutOrder
        v115.Parent = parent4
        local v116 = tab(v115)
        v116.Text.AutoLocalize = false
        v109[name] = v116

        v116.Button.Activated:Connect(
            function()
                --[[
                  line: 151
                  upvalues:
                    tab2 (ref,  index: 1)
                    name (copy, index: 2)
                    a10 (copy, index: 3)
                    v110 (ref,  index: 4)
                ]]
                if tab2 ~= name then
                    a10.Sounds.Play("Click")
                    v110(name)
                end
            end
        )
    end

    local v117 = ui.Button({Name = "RankRoad", Text = "RANK ROAD  ›", TextSize = 17, Style = "Dark", AnchorPoint = Vector2.new(1, 0), Size = udim2FromOffset(180, 48), Parent = content})
    v117.Activated:Connect(
        function()
            --[[
              line: 160
              upvalues:
                a10 (copy, index: 1)
            ]]
            a10.MenuManager.Open("Ranks")
        end
    )
    local v118 = ui.Button({Name = "PlayerCard", Text = "PLAYER CARD", TextSize = 17, Style = "Dark", AnchorPoint = Vector2.new(1, 0), Size = udim2FromOffset(180, 48), Parent = content})
    v118.Activated:Connect(
        function()
            --[[
              line: 166
              upvalues:
                a10 (copy, index: 1)
            ]]
            a10.MenuManager.Open("PlayerCard")
        end
    )
    local v119 = ui.Button({Name = "History", Text = "HISTORY", TextSize = 17, Style = "Dark", AnchorPoint = Vector2.new(1, 0), Size = udim2FromOffset(150, 48), Parent = content})
    v119.Activated:Connect(
        function()
            --[[
              line: 172
              upvalues:
                a10 (copy, index: 1)
            ]]
            a10.MenuManager.Open("History")
        end
    )
    local parent5 = ui.new("ScrollingFrame", {Name = "Grid", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 5, ScrollBarImageTransparency = 0.4, ScrollBarImageColor3 = colors.TextMuted, ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.None, CanvasSize = UDim2.new(), Parent = content})
    local parent6 = ui.new("Frame", {Name = "FootFade", ZIndex = 5, AnchorPoint = Vector2.new(0, 1), Size = udim2FromOffset(0, 40), BackgroundColor3 = colors.PanelLo, Parent = content})
    ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.7, 0.05), NumberSequenceKeypoint.new(1, 0)})).Parent = parent6
    local v122 = {}
    local v123 = {}
    local v124 = nil

    local function entryOf(a126: string, a127: string)
        --[[
          name: entryOf
          line: 195
          upvalues:
            colors (copy, index: 1)
            Cosmetics (copy, index: 2)
        ]]
        if a126 == "title" and a127 == "" then
            return {kind = "title", id = "", text = "NO TITLE", rarity = "common", source = "", color = colors.TextDim}
        end

        return Cosmetics.Get(a126, a127)
    end

    local function makeTile(kind, id)
        --[[
          name: makeTile
          line: 202
          upvalues:
            colors (copy, index: 1)
            Cosmetics (copy, index: 2)
            Cards (copy, index: 3)
            parent5 (copy, index: 4)
            selectionImageObject (copy, index: 5)
            ui (copy, index: 6)
            PlayerCard (copy, index: 7)
            a10 (copy, index: 8)
            fonts (copy, index: 9)
            v124 (ref,  index: 10)
            v21 (copy, index: 11)
            tab2 (ref,  index: 12)
            v122 (copy, index: 13)
        ]]
        local ui2
        local v132 = kind == "title"
            and id == ""
            and {kind = "title", id = "", text = "NO TITLE", rarity = "common", source = "", color = colors.TextDim}
            or Cosmetics.Get(kind, id)
        local color = Cosmetics.Rarity(v132.rarity).color
        local item = Cards.Item
        local v135 = {}
        local v136 = id == "" and "none" or id
        v135.Name = kind .. "_" .. v136
        v135.Color = color
        v135.Parent = parent5
        v135.SelectionImageObject = selectionImageObject
        local card = item(v135)
        card.Name.AutoLocalize = false
        card.Sub.AutoLocalize = false
        card.Meta.AutoLocalize = false
        card:SetBar(nil)
        local ui3 = nil
        local plate = nil

        if kind ~= "banner" then
            local v140
            ui2 = ui.new("CanvasGroup", {Name = "Thumb", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 0.62), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, ZIndex = 2, (ui.Corner(10)), Parent = card.Art})

            if id ~= "" then
                v140 = PlayerCard.TitleLabel({Name = "TitleText", TextSize = 15, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -16, 0, 22), TextXAlignment = Enum.TextXAlignment.Center, Parent = ui2})
                PlayerCard.SetTitle(v140, id)
            else
                v140 = ui.new("TextLabel", {Name = "TitleText", AutoLocalize = false, TextSize = 15, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -16, 0, 22), Text = a10.Loc.T("NO TITLE"), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = ui2})
            end

            card.Name.Text = if id == "" then a10.Loc.T("NONE") else v132.text
            plate = v140
        else
            ui2 = ui.new("CanvasGroup", {Name = "Thumb", Size = UDim2.new(1, 0, 0, 120), BackgroundTransparency = 1, ZIndex = 2, (ui.Corner(14)), Parent = card.Inner})
            ui3 = ui.new("Frame", {Name = "ArtBox", ClipsDescendants = true, ZIndex = 2, Size = UDim2.new(1, 0, 0, 96), BackgroundColor3 = colors.Void, Parent = ui2})
            PlayerCard.Art({Scrim = "none", Parent = ui3, Banner = id, Corner = UDim.new(0, 0), ZIndex = ui3.ZIndex})
            card.Glow.Visible = false
            card.Name.Text = v132.name
        end

        local v141 = {kind = kind, id = id, card = card, thumb = ui2, box = ui3, plate = plate}

        card.Activated:Connect(
            function()
                --[[
                  line: 236
                  upvalues:
                    a10 (copy, index: 1)
                    v124 (ref,  index: 2)
                    kind (copy, index: 3)
                    id (copy, index: 4)
                ]]
                a10.Sounds.Play("Select")
                v124(kind, id)
            end
        )

        card.Holder.SelectionGained:Connect(
            function()
                --[[
                  line: 240
                  upvalues:
                    v21 (copy, index: 1)
                    kind (copy, index: 2)
                    id (copy, index: 3)
                    tab2 (ref,  index: 4)
                    v124 (ref,  index: 5)
                ]]
                if v21[kind] ~= id or tab2 ~= kind then
                    v124(kind, id, true)
                end
            end
        )

        v122[kind .. ":" .. id] = v141

        return v141
    end

    local function paintTile(a143)
        --[[
          name: paintTile
          line: 249
          upvalues:
            colors (copy, index: 1)
            Cosmetics (copy, index: 2)
            state (copy, index: 3)
            equipped (copy, index: 4)
            v21 (copy, index: 5)
            a10 (copy, index: 6)
        ]]
        local card
        local v145
        local card2 = a143.card
        local kind = a143.kind
        local id = a143.id
        local v149 = kind == "title"
            and id == ""
            and {kind = "title", id = "", text = "NO TITLE", rarity = "common", source = "", color = colors.TextDim}
            or Cosmetics.Get(kind, id)
        local kind2 = a143.kind
        local id2 = a143.id
        local owns = Cosmetics.Owns
        local profile = state.Profile
        local card3 = type(profile) == "table" and profile.card or nil

        if type(card3) ~= "table" then
            card = nil
        else
            card = card3
        end

        local v155 = card and (if kind2 == "banner" then card.banners else card.titles)

        if type(v155) ~= "table" then
            v145 = {}
        else
            v145 = v155
        end

        local v156 = owns(v145, kind2, id2)
        local v157 = equipped(a143.kind)
        local v158 = v157 == a143.id
        local v159 = Cosmetics.Rarity(v149.rarity)
        card2:SetSelected(v21[a143.kind] == a143.id)
        card2.Lock.Visible = not v156
        a143.thumb.GroupTransparency = v156 and 0 or 0.5

        if v156 then
            card2.Sub.Size = UDim2.new(0.62, -12, 0, 15)
            card2.Sub.Text = a143.id == "" and "" or a10.Loc.T(v159.name)
            card2.Sub.TextColor3 = v159.color
            card2.Meta.Visible = true
            card2.Meta.Text = not v158 and "" or a10.Loc.T("EQUIPPED")
            card2.Meta.TextColor3 = colors.Success
        else
            card2.Sub.Size = UDim2.new(1, -24, 0, 15)
            card2.Sub.Text = a10.Loc.T(v149.source)
            card2.Sub.TextColor3 = colors.TextMuted
            card2.Meta.Visible = false
        end

        card2.Name.TextColor3 = if v156 then colors.Text else colors.TextDim
    end

    local v160 = nil

    local function layoutDetail()
        --[[
          name: layoutDetail
          line: 277
          upvalues:
            v160 (ref,  index: 1)
            v60 (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            parent2 (copy, index: 4)
            ui2 (copy, index: 5)
            parent3 (copy, index: 6)
            v83 (copy, index: 7)
            PlayerCard (copy, index: 8)
            playerCard2 (copy, index: 9)
        ]]
        if v160 then
            local v162
            local v163
            local v164 = v160[1]
            local v165 = v160[2]
            local v166 = v160[3]
            local panel = v60.Panel
            local tile = v60.Tile
            panel.Size = udim2FromOffset(v164, v165)

            if v166 then
                v162 = 12
            else
                v162 = 16
            end

            local v169 = v164 - v162 * 2
            local flooredValue = math.floor((v169 * 112) / 360)
            tile.AnchorPoint = Vector2.new(0.5, 0.5)
            tile.Position = udim2FromOffset(v162 + (v169 / 2), v162 + (flooredValue / 2))
            tile.Size = udim2FromOffset(v169, flooredValue)
            local v171 = v162 + flooredValue

            if v166 then
                v163 = 10
            else
                v163 = 14
            end

            local v172 = v171 + v163
            local v173 = v166 and 28 or 36
            v60.Name.Position = udim2FromOffset(v162, v172)
            v60.Name.Size = udim2FromOffset(v169, v173)
            v60.Name.TextSize = v166 and 24 or 30
            local v174 = v172 + v173
            v60.Meta.Position = udim2FromOffset(v162, v174)
            v60.Meta.Size = udim2FromOffset(v169, 20)
            v60.Meta.TextSize = v166 and 14 or 15
            local v175 = v174 + 20
            local v176 = v165 - v162 - 56
            local v177 = v60.Note.Text == "" and 0 or 20

            if 0 < v177 then
                local v178 = v175 + 6 + v177

                if v176 - 8 < v178 then
                    v177 = 0
                end
            end

            v60.Note.Visible = 0 < v177

            if 0 < v177 then
                local v179 = v175 + 6
                v60.Note.Position = udim2FromOffset(v162, v179)
                v60.Note.Size = udim2FromOffset(v169, v177)
                v60.Note.TextSize = 14
                v175 = v179 + v177
            end

            v60.Action.Label.TextSize = v166 and 19 or 21
            local v180 = v166 and 8 or 18
            local v181 = v166 and 8 or 16
            local v182 = math.min(((((v176 - v175) - v180) - 16) - 6) - v181, 300)
            local visible = parent2.Visible
            parent2.Visible = not v166 and (150 <= v182)
            ui2.Size = UDim2.new(1, 0, 0, 16)
            parent3.Position = UDim2.new(0.5, 0, 0, 22)

            if parent2.Visible then
                local flooredValue2 = math.floor((v182 * 180) / 250)
                parent2.Position = udim2FromOffset(v162, v175 + v180)
                parent2.Size = udim2FromOffset(v169, v182 + 22)
                parent3.Size = udim2FromOffset(flooredValue2, v182)

                if not visible and v83.last then
                    PlayerCard.Update(playerCard2, v83.last)
                end
            else
                v176 = v175 + 14
                panel.Size = udim2FromOffset(v164, (v176 + 56) + v162)
            end

            v60.ActionBox.Position = udim2FromOffset(v162, v176)
            v60.ActionBox.Size = udim2FromOffset(v169, 56)
        end
    end

    local function paintDetail()
        --[[
          name: paintDetail
          line: 345
          upvalues:
            tab2 (ref,  index: 1)
            v21 (copy, index: 2)
            colors (copy, index: 3)
            Cosmetics (copy, index: 4)
            state (copy, index: 5)
            equipped (copy, index: 6)
            paintStage (copy, index: 7)
            v60 (copy, index: 8)
            a10 (copy, index: 9)
            v23 (ref,  index: 10)
            layoutDetail (copy, index: 11)
        ]]
        local card
        local v187
        local v188
        local text
        local v190 = tab2
        local v191 = v21[v190]
        local v192 = v190 == "title"
            and v191 == ""
            and {kind = "title", id = "", text = "NO TITLE", rarity = "common", source = "", color = colors.TextDim}
            or Cosmetics.Get(v190, v191)
        if not v192 then
            v21[v190] = v190 ~= "banner" and "" or Cosmetics.DEFAULT_BANNER
        end

        local v193 = v21[v190]
        local v194 = v190 == "title"
            and v193 == ""
            and {kind = "title", id = "", text = "NO TITLE", rarity = "common", source = "", color = colors.TextDim}
            or Cosmetics.Get(v190, v193)
        local owns = Cosmetics.Owns
        local profile = state.Profile
        local card2 = type(profile) == "table" and profile.card or nil

        if type(card2) ~= "table" then
            card = nil
        else
            card = card2
        end

        local v198 = card and (if v190 == "banner" then card.banners else card.titles)

        if type(v198) ~= "table" then
            v187 = {}
        else
            v187 = v198
        end

        local v199 = owns(v187, v190, v193)
        local v200 = equipped(v190) == v193
        local v201 = Cosmetics.Rarity(v194.rarity)
        paintStage()
        local name = v60.Name

        if v190 == "title" and v193 == "" then
            v188 = a10.Loc.T("NO TITLE")
        else
            v188 = if v190 == "banner" then v194.name else v194.text
        end

        name.Text = v188
        v60.Name.TextColor3 = if v190 == "title" and v194.color then v194.color else colors.Text

        if v190 ~= "title" or v193 ~= "" then
            local meta = v60.Meta
            local stringFormat = string.format
            local color = v201.color
            meta.Text = stringFormat("<font color=\"%s\">%s</font>  ·  %s", string.format("#%02X%02X%02X", math.floor((color.R * 255) + 0.5), math.floor((color.G * 255) + 0.5), (math.floor((color.B * 255) + 0.5))), a10.Loc.T(v201.name), a10.Loc.T(v194.source))
        else
            v60.Meta.Text = a10.Loc.T("Nothing under your name")
        end

        local note = v60.Note

        if v199 then
            text = if v190 == "banner" then a10.Loc.T("Your card's background") else a10.Loc.T("Shows under your name")
        else
            text = a10.Loc.T("Unlock it:") .. " " .. a10.Loc.T(v194.source)
        end

        note.Text = text
        local action = v60.Action

        if v23 then
            action:SetText(a10.Loc.T("EQUIPPING…"))
            action:SetStyle("Dark")
            action:SetEnabled(false)
        elseif v199 then
            if v200 then
                action:SetText(a10.Loc.T("EQUIPPED"))
                action:SetStyle("Dark")
                action:SetEnabled(false)
            else
                action:SetText(a10.Loc.T("EQUIP"))
                action:SetStyle("Primary")
                action:SetEnabled(true)
            end
        else
            action:SetText(a10.Loc.T("LOCKED"))
            action:SetStyle("Dark")
            action:SetEnabled(false)
        end

        layoutDetail()
    end

    local v208 = 600
    local compact = ui.Compact

    local function counts(a211)
        --[[
          name: counts
          line: 390
          upvalues:
            Cosmetics (copy, index: 1)
            state (copy, index: 2)
        ]]
        local count = 0
        local count2 = 0
        local v214 = if a211 == "banner" then Cosmetics.BANNERS else Cosmetics.TITLES

        for _, v216 in v214 do
            local card
            local v218
            count2 += 1
            local id = v216.id
            local owns = Cosmetics.Owns
            local profile = state.Profile
            local card2 = type(profile) == "table" and profile.card or nil

            if type(card2) == "table" then
                card = card2
            else
                card = nil
            end

            local v223 = card and (if a211 == "banner" then card.banners else card.titles)

            if type(v223) == "table" then
                v218 = v223
            else
                v218 = {}
            end

            if owns(v218, a211, id) then
                count += 1
            end
        end

        return count, count2
    end

    local function paintTabs()
        --[[
          name: paintTabs
          line: 400
          upvalues:
            v109 (copy, index: 1)
            tab2 (ref,  index: 2)
            counts (copy, index: 3)
            a10 (copy, index: 4)
        ]]
        for v225, v226 in v109 do
            local v227
            v226:Set(v225 == tab2)
            local v228, v229 = counts(v225)
            local text = v226.Text
            local stringFormat = string.format
            local t = a10.Loc.T

            if v225 == "banner" then
                v227 = "BANNERS"
            else
                v227 = "TITLES"
            end

            text.Text = stringFormat("%s  %d / %d", t(v227), v228, v229)
        end
    end

    local function placeGrid()
        --[[
          name: placeGrid
          line: 407
          upvalues:
            Cosmetics (copy, index: 1)
            tab2 (ref,  index: 2)
            state (copy, index: 3)
            entryOf (copy, index: 4)
            v123 (copy, index: 5)
            compact (ref,  index: 6)
            v208 (ref,  index: 7)
            v122 (copy, index: 8)
            makeTile (copy, index: 9)
            udim2FromOffset (copy, index: 10)
            paintTile (copy, index: 11)
            parent5 (copy, index: 12)
        ]]
        local card
        local v235
        local v236
        local v237
        local v238
        local sorted = Cosmetics.Sorted
        local v240 = tab2
        local v241 = tab2
        local profile = state.Profile
        local card2 = type(profile) == "table" and profile.card or nil

        if type(card2) ~= "table" then
            card = nil
        else
            card = card2
        end

        local v244 = card and (if v241 == "banner" then card.banners else card.titles)

        if type(v244) ~= "table" then
            v235 = {}
        else
            v235 = v244
        end

        local v245 = sorted(v240, v235)

        if tab2 == "title" then
            table.insert(v245, 1, entryOf("title", ""))
        end

        for _, v247 in v123 do
            v247.card.Holder.Visible = false
        end

        table.clear(v123)

        if compact then
            v236 = 12
        else
            v236 = 14
        end

        local v248 = v208 - 12
        local v249 = compact and 200 or 190
        local clampedValue = math.clamp(math.floor((v248 + v236) / (v249 + v236)), 2, 6)
        local flooredValue = math.floor((v248 - ((clampedValue - 1) * v236)) / clampedValue)
        local flooredValue2 = math.floor(flooredValue / 2)

        if tab2 ~= "banner" then
            v237 = compact and 176 or 212
        else
            v237 = flooredValue2 + 56
        end

        for v253, v254 in v245 do
            local v255 = v122[tab2 .. ":" .. v254.id] or makeTile(tab2, v254.id)
            local v256 = (v253 - 1) % clampedValue
            local v257 = (v253 - 1) // clampedValue
            v255.card.Holder.Position = udim2FromOffset(4 + (v256 * (flooredValue + v236)), 4 + (v257 * (v237 + v236)))
            v255.card:Layout(flooredValue, v237)

            if v255.box then
                v255.card.Name.Position = UDim2.new(0, 12, 1, -50)
                v255.card.Sub.Position = UDim2.new(0, 12, 1, -25)
                v255.card.Meta.Position = UDim2.new(1, -12, 1, -25)
                v255.box.Size = UDim2.new(1, 0, 0, flooredValue2)
                v255.thumb.Size = UDim2.new(1, 0, 0, flooredValue2 + 28)
            end

            v255.card.Holder.Visible = true
            table.insert(v123, v255)
            paintTile(v255)
        end

        local v258 = math.ceil(#v245 / clampedValue) * (v237 + v236) + 8

        if compact then
            v238 = 24
        else
            v238 = 40
        end

        parent5.CanvasSize = udim2FromOffset(0, v258 + v238)
    end

    local function paint()
        --[[
          name: paint
          line: 445
          upvalues:
            paintTabs (copy, index: 1)
            placeGrid (copy, index: 2)
            paintDetail (copy, index: 3)
        ]]
        paintTabs()
        placeGrid()
        paintDetail()
    end

    v124 = function(key, value, a262)
        --[[
          line: 451
          upvalues:
            tab2 (ref,  index: 1)
            paintTabs (copy, index: 2)
            placeGrid (copy, index: 3)
            paintDetail (copy, index: 4)
            v21 (copy, index: 5)
            v123 (copy, index: 6)
            ui (copy, index: 7)
            v60 (copy, index: 8)
        ]]
        if key ~= tab2 then
            tab2 = key
            paintTabs()
            placeGrid()
            paintDetail()
        end

        v21[key] = value

        for _, v264 in v123 do
            v264.card:SetSelected(v21[v264.kind] == v264.id)
        end

        paintDetail()

        if not a262 then
            ui.Pop(v60.Tile, 0.96)
        end
    end

    v110 = function(a265)
        --[[
          line: 465
          upvalues:
            tab2 (ref,  index: 1)
            paintTabs (copy, index: 2)
            placeGrid (copy, index: 3)
            paintDetail (copy, index: 4)
            parent5 (copy, index: 5)
        ]]
        tab2 = a265
        paintTabs()
        placeGrid()
        paintDetail()
        parent5.CanvasPosition = Vector2.zero
    end

    local function equip()
        --[[
          name: equip
          line: 472
          upvalues:
            tab2 (ref,  index: 1)
            v21 (copy, index: 2)
            v23 (ref,  index: 3)
            Cosmetics (copy, index: 4)
            state (copy, index: 5)
            equipped (copy, index: 6)
            v22 (copy, index: 7)
            paintTabs (copy, index: 8)
            placeGrid (copy, index: 9)
            paintDetail (copy, index: 10)
            remotes (copy, index: 11)
            a10 (copy, index: 12)
            ui (copy, index: 13)
            v60 (copy, index: 14)
            parent (copy, index: 15)
        ]]
        local v267 = tab2
        local v268 = v21[v267]

        if not v23 then
            local card
            local owns = Cosmetics.Owns
            local profile = state.Profile
            local card2 = type(profile) == "table" and profile.card or nil

            if type(card2) ~= "table" then
                card = nil
            else
                card = card2
            end

            local v273 = card and (if v267 == "banner" then card.banners else card.titles)
            local v274, v275, v276, v277, toast
            local v279, v280 = false, false
            local v281

            if type(v273) ~= "table" then
                v281 = {}
            else
                v281 = v273
            end

            if owns(v281, v267, v268) and equipped(v267) ~= v268 then
                v23 = true
                v274 = v22[v267]
                v22[v267] = v268
                paintTabs()
                placeGrid()
                paintDetail()
                v275, v276, v277 = remotes.Invoke("CosmeticAction", "Equip", v267, v268)
                v23 = false

                if v275 then
                    if v276 then
                        a10.Sounds.Play("Equip")
                        ui.Pop(parent, 0.92)

                        task.delay(
                            1.5,
                            function()
                                --[[
                                  line: 493
                                  upvalues:
                                    v22 (copy, index: 1)
                                    v267 (copy, index: 2)
                                    v268 (copy, index: 3)
                                ]]
                                if v22[v267] == v268 then
                                    v22[v267] = nil
                                end
                            end
                        )

                        v280 = true
                    else
                        v279 = true
                    end
                else
                    v279 = true
                end
            end

            if v279 then
                local v282
                v22[v267] = v274
                a10.Sounds.Play("Error")
                ui.Shake(v60.Action.Instance, 6)
                toast = a10.Toast

                if v275 then
                    v282 = v277
                else
                    v282 = v276
                end

                toast((tostring(v282) or "Couldn't equip that"), "error")
                v280 = true
            end

            if v280 then
                paintTabs()
                placeGrid()
                paintDetail()
            end
        end
    end

    v60.Action.Activated:Connect(
        function()
            --[[
              line: 501
              upvalues:
                equip (copy, index: 1)
            ]]
            task.spawn(equip)
        end
    )

    local function layout()
        --[[
          name: layout
          line: 506
          upvalues:
            Cards (copy, index: 1)
            v57 (copy, index: 2)
            compact (ref,  index: 3)
            ui (copy, index: 4)
            v160 (ref,  index: 5)
            v60 (copy, index: 6)
            udim2FromOffset (copy, index: 7)
            v208 (ref,  index: 8)
            parent4 (copy, index: 9)
            v117 (copy, index: 10)
            v118 (copy, index: 11)
            v119 (copy, index: 12)
            parent5 (copy, index: 13)
            parent6 (copy, index: 14)
            paintTabs (copy, index: 15)
            placeGrid (copy, index: 16)
            paintDetail (copy, index: 17)
        ]]
        local clampedValue
        local textSize
        local textSize2
        local v287, v288 = Cards.LargeWindow(v57, 1180, 760)
        compact = ui.Compact
        local v289 = v287 - 44
        local v290 = v288 - 80 - 32

        if compact then
            clampedValue = 300
        else
            clampedValue = math.clamp(math.floor(v289 * 0.36), 380, 520)
        end

        local v291 = compact and 14 or 20
        v160 = {clampedValue, v290, compact}
        v60.Panel.Position = udim2FromOffset(0, 0)
        local v292 = clampedValue + v291
        v208 = v289 - v292
        parent4.Position = udim2FromOffset(v292, 0)
        local v293 = compact and 150 or 180
        local v294 = compact and 150 or 180
        local v295 = compact and 120 or 150
        parent4.Size = udim2FromOffset((((v208 - v293) - v294) - v295) - 30, 48)
        v117.Instance.Position = udim2FromOffset(v289, 0)
        v117.Instance.Size = udim2FromOffset(v293, 48)
        local label = v117.Label

        if compact then
            textSize = 15
            textSize = v118
        else
            textSize = 17
            textSize = v118
        end

        label.TextSize = textSize
        textSize.Instance.Position = udim2FromOffset((v289 - v293) - 10, 0)
        textSize.Instance.Size = udim2FromOffset(v294, 48)
        local label2 = textSize.Label

        if compact then
            textSize2 = 15
            textSize2 = v119
        else
            textSize2 = 17
            textSize2 = v119
        end

        label2.TextSize = textSize2
        textSize2.Instance.Position = udim2FromOffset(((v289 - v293) - v294) - 20, 0)
        textSize2.Instance.Size = udim2FromOffset(v295, 48)
        textSize2.Label.TextSize = compact and 15 or 17
        parent5.Position = udim2FromOffset(v292, 60)
        parent5.Size = UDim2.new(0, v208, 1, -60)
        parent6.Position = UDim2.new(0, v292, 1, 0)
        local v298 = v208 - 8
        local v299 = compact and 24 or 40
        parent6.Size = udim2FromOffset(v298, v299)
        v57.Refit()
        paintTabs()
        placeGrid()
        paintDetail()
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 539
              upvalues:
                v57 (copy, index: 1)
                layout (copy, index: 2)
            ]]
            if v57.Root.Visible then
                layout()
            end
        end
    )

    local function refresh()
        --[[
          name: refresh
          line: 545
          upvalues:
            v57 (copy, index: 1)
            v23 (ref,  index: 2)
            paintTabs (copy, index: 3)
            placeGrid (copy, index: 4)
            paintDetail (copy, index: 5)
        ]]
        if v57.Root.Visible and not v23 then
            paintTabs()
            placeGrid()
            paintDetail()
        end
    end

    state.ProfileChanged:Connect(refresh)

    state.AttrChanged:Connect(
        function(a301)
            --[[
              line: 551
              upvalues:
                v57 (copy, index: 1)
                v23 (ref,  index: 2)
                paintTabs (copy, index: 3)
                placeGrid (copy, index: 4)
                paintDetail (copy, index: 5)
            ]]
            if (a301 == "Banner" or a301 == "Title" or a301 == "Trophies") and v57.Root.Visible and not v23 then
                paintTabs()
                placeGrid()
                paintDetail()
            end
        end
    )

    a10.MenuManager.Register(
        "Profile",
        {
            open = (function(a302)
                --[[
                  name: open
                  line: 558
                  upvalues:
                    tab2 (ref,  index: 1)
                    v21 (copy, index: 2)
                    v22 (copy, index: 3)
                    state (copy, index: 4)
                    Cosmetics (copy, index: 5)
                    colors (copy, index: 6)
                    layout (copy, index: 7)
                    v57 (copy, index: 8)
                    parent5 (copy, index: 9)
                    v122 (copy, index: 10)
                    ui (copy, index: 11)
                ]]
                local v303
                local v304
                local v305

                if type(a302) ~= "table" then
                    v303 = {}
                else
                    v303 = a302
                end

                tab2 = v303.tab ~= "title" and "banner" or "title"
                local banner = v22.banner

                if banner == nil then
                    local v307 = state.Get("Banner")

                    if type(v307) ~= "string" then
                        local card
                        local profile = state.Profile
                        local card2 = type(profile) == "table" and profile.card or nil

                        if type(card2) ~= "table" then
                            card = nil
                        else
                            card = card2
                        end

                        local banner2 = card and card.banner

                        if type(banner2) ~= "string" then
                            v304 = Cosmetics.DEFAULT_BANNER
                            v304 = v22
                        else
                            v304, v304 = banner2, v22
                        end
                    else
                        v304, v304 = v307, v22
                    end
                else
                    v304, v304 = banner, v22
                end

                v21.banner = v304
                local title = v304.title

                if title == nil then
                    local v313 = state.Get("Title")

                    if type(v313) ~= "string" then
                        local card
                        local profile = state.Profile
                        local card3 = type(profile) == "table" and profile.card or nil

                        if type(card3) ~= "table" then
                            card = nil
                        else
                            card = card3
                        end

                        local title2 = card and card.title

                        if type(title2) ~= "string" then
                            v305 = ""
                        else
                            v305 = title2
                        end
                    else
                        v305 = v313
                    end
                else
                    v305 = title
                end

                v21.title = v305

                if type(v303.select) == "string" then
                    local v318 = tab2
                    local select = v303.select
                    local v320 = v318 == "title"
                        and select == ""
                        and {kind = "title", id = "", text = "NO TITLE", rarity = "common", source = "", color = colors.TextDim}
                        or Cosmetics.Get(v318, select)
                    if v320 then
                        v21[tab2] = v303.select
                    end
                end

                layout()
                v57:Open()
                parent5.CanvasPosition = Vector2.zero
                local v321 = v122[tab2 .. ":" .. v21[tab2]]

                if v321 and type(v303.select) == "string" then
                    task.defer(
                        function()
                            --[[
                              line: 572
                              upvalues:
                                v321 (copy, index: 1)
                                parent5 (copy, index: 2)
                                ui (copy, index: 3)
                            ]]
                            local offset = v321.card.Holder.Position.Y.Offset
                            parent5.CanvasPosition = Vector2.new(0, math.max(0, offset - 8) * ui.Scale)
                            ui.Pop(v321.card.Inner, 0.9)
                        end
                    )
                end
            end),
            close = (function(a323)
                --[[
                  name: close
                  line: 579
                  upvalues:
                    v57 (copy, index: 1)
                ]]
                v57:Close(a323)
            end),
            select = (function()
                --[[
                  name: select
                  line: 582
                  upvalues:
                    v122 (copy, index: 1)
                    tab2 (ref,  index: 2)
                    v21 (copy, index: 3)
                    v60 (copy, index: 4)
                ]]
                return if const v324 = v122[tab2 .. ":" .. v21[tab2]] then v324.card.Holder else v60.Action.Instance
            end)
        }
    )

    if runService:IsStudio() and a10.Debug then
        a10.Debug.profileScreen = function(a325, a326)
            --[[
              line: 589
              upvalues:
                a10 (copy, index: 1)
                tab2 (ref,  index: 2)
                v110 (ref,  index: 3)
                v124 (ref,  index: 4)
                equip (copy, index: 5)
                counts (copy, index: 6)
                v21 (copy, index: 7)
                v22 (copy, index: 8)
                state (copy, index: 9)
                Cosmetics (copy, index: 10)
                v60 (copy, index: 11)
            ]]
            local v327
            local v328
            local card

            if not a10.MenuManager.IsOpen("Profile") then
                local open = a10.MenuManager.Open
                local v331 = a325 == "tab" and {tab = a326} or a325 == "select" and {tab = tab2, select = a326} or nil
                open("Profile", v331)
            end

            if a325 == "tab" then
                local v332 = v110
                local v333 = a326 ~= "title" and "banner" or "title"
                v332(v333)
            elseif a325 == "select" and type(a326) == "string" then
                v124(tab2, a326)
            elseif a325 == "equip" then
                task.spawn(equip)
            end

            local v334, v335 = counts("banner")
            local v336, v337 = counts("title")
            local v338 = {tab = tab2, selected = v21[tab2]}
            local banner = v22.banner

            if banner == nil then
                local v340 = state.Get("Banner")

                if type(v340) ~= "string" then
                    local card2
                    local profile = state.Profile
                    local card3 = type(profile) == "table" and profile.card or nil

                    if type(card3) ~= "table" then
                        card2 = nil
                    else
                        card2 = card3
                    end

                    local banner2 = card2 and card2.banner

                    if type(banner2) ~= "string" then
                        v327 = Cosmetics.DEFAULT_BANNER
                        v327 = v22
                    else
                        v327, v327 = banner2, v22
                    end
                else
                    v327, v327 = v340, v22
                end
            else
                v327, v327 = banner, v22
            end

            v338.banner = v327
            local title = v327.title

            if title == nil then
                local v346 = state.Get("Title")

                if type(v346) ~= "string" then
                    local card4
                    local profile = state.Profile
                    local card5 = type(profile) == "table" and profile.card or nil

                    if type(card5) ~= "table" then
                        card4 = nil
                    else
                        card4 = card5
                    end

                    local title2 = card4 and card4.title

                    if type(title2) ~= "string" then
                        v328 = ""
                    else
                        v328 = title2
                    end
                else
                    v328 = v346
                end
            else
                v328 = title
            end

            v338.title = v328
            v338.button = v60.Action.Label.Text
            v338.banners = string.format("%d / %d", v334, v335)
            v338.titles = string.format("%d / %d", v336, v337)
            local profile = state.Profile
            local card6 = type(profile) == "table" and profile.card or nil

            if type(card6) ~= "table" then
                card = nil
            else
                card = card6
            end

            v338.hasCard = card ~= nil

            return v338
        end
    end
end

return v7