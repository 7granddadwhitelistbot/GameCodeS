local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local v4 = {}

function v4.Init(a5)
    --[[
      name: Init
      line: 37
      upvalues:
        replicatedStorage (copy, index: 1)
        v4 (copy, index: 2)
        userInputService (copy, index: 3)
        runService (copy, index: 4)
    ]]
    local v6 = function()
        --[[
          line: 270
        ]]
    end

    local v7 = function()
        --[[
          line: 160
        ]]
    end

    local ui = a5.UI
    local theme = a5.Theme
    local weaponIcon = a5.WeaponIcon
    local colors = theme.Colors
    local fonts = theme.Fonts
    local season = a5.Season
    local data = season.Data
    local colors2 = data.COLORS
    local wallet = a5.Wallet
    local Skins = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Skins"))
    local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
    local Cards = require(script.Parent.Parent:WaitForChild("Cards"))
    local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
    local localPlayer = game:GetService("Players").LocalPlayer
    local udim2FromOffset = UDim2.fromOffset
    local color3FromRGB = Color3.fromRGB
    local levels = data.CURRENT.levels
    local v25 = {tickets = color3FromRGB(214, 170, 108), shards = color3FromRGB(122, 112, 255), title = color3FromRGB(196, 200, 222), xpBoost = colors2.Aurora, banner = color3FromRGB(58, 92, 184)}

    local function accentOf(a27)
        --[[
          name: accentOf
          line: 63
          upvalues:
            colors (copy, index: 1)
            Skins (copy, index: 2)
            v25 (copy, index: 3)
        ]]
        return if not a27 then colors.Raised elseif a27.kind ~= "skin" then v25[a27.kind] or colors.Accent elseif const v28 = Skins.Get(a27.id) then Skins.Rarity(v28.rarity).color else colors.Raised
    end

    local v29 = {XP = true, MVP = true}

    local function titleCase(text: string)
        --[[
          name: titleCase
          line: 76
          upvalues:
            v29 (copy, index: 1)
        ]]
        return (string.gsub(
            string.lower(text),
            "[%w']+",
            function(text: string)
                --[[
                  line: 77
                  upvalues:
                    v29 (copy, index: 1)
                ]]
                local uppercaseText = string.upper(text)

                if not v29[uppercaseText] and not string.find(text, "%d") then
                    return string.upper((string.sub(text, 1, 1))) .. string.sub(text, 2)
                end

                return uppercaseText
            end
        ))
    end

    local function rewardName(reward)
        --[[
          name: rewardName
          line: 85
          upvalues:
            data (copy, index: 1)
        ]]
        if reward and reward.kind == "shards" then
            return string.format("%d SHARDS", (math.floor(tonumber(reward.amount) or 0)))
        end

        return data.RewardName(reward)
    end

    local name = data.CURRENT.name

    local subtitle2 = string.gsub(
        string.lower(name),
        "[%w']+",
        function(text: string)
            --[[
              line: 77
              upvalues:
                v29 (copy, index: 1)
            ]]
            local uppercaseText = string.upper(text)

            if not v29[uppercaseText] and not string.find(text, "%d") then
                return string.upper((string.sub(text, 1, 1))) .. string.sub(text, 2)
            end

            return uppercaseText
        end
    )

    local v40 = ""

    local function subtitleText()
        --[[
          name: subtitleText
          line: 96
          upvalues:
            v40 (ref,  index: 1)
            subtitle2 (copy, index: 2)
        ]]
        if v40 == "" then
            return subtitle2
        end

        return (string.format("%s  ·  %s", subtitle2, v40))
    end

    local v42 = ui.Window(
        {
            Name = "SeasonPass",
            Title = "SEASON PASS",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Subtitle = subtitle2,
            Size = udim2FromOffset(1280, 720),
            Parent = a5.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 107
                  upvalues:
                    a5 (copy, index: 1)
                ]]
                a5.MenuManager.Close("Season")
            end)
        }
    )
    v42.Subtitle.AutoLocalize = false
    local content = v42.Content

    local function goTo(a45)
        --[[
          name: goTo
          line: 113
          upvalues:
            a5 (copy, index: 1)
        ]]
        a5.MenuManager.Close("Season")
        task.delay(
            0.1,
            function()
                --[[
                  line: 115
                  upvalues:
                    a5 (copy, index: 1)
                    a45 (copy, index: 2)
                ]]
                a5.MenuManager.Open(a45)
            end
        )
    end

    local v46 = wallet.Counters(
        v42.Header,
        {
            plus = {
                tickets = (function()
                    --[[
                      name: tickets
                      line: 122
                      upvalues:
                        a5 (copy, index: 1)
                    ]]
                    a5.MenuManager.Close("Season")
                    local v47 = "Quests"
                    task.delay(
                        0.1,
                        function()
                            --[[
                              line: 115
                              upvalues:
                                a5 (copy, index: 1)
                                v47 (copy, index: 2)
                            ]]
                            a5.MenuManager.Open(v47)
                        end
                    )
                end)
            }
        }
    )

    wallet.Changed:Connect(
        function()
            --[[
              line: 127
              upvalues:
                v42 (copy, index: 1)
                v46 (copy, index: 2)
            ]]
            if v42.IsOpen then
                v46.Refresh()
                paintHero()
            end
        end
    )

    local v48 = Cards.Detail({Name = "Hero", ButtonText = "PREMIUM", ButtonStyle = "Success", Parent = content})
    v48.Link.Visible = false
    local tile = v48.Tile
    local v50 = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.82, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(620, 620), Parent = tile})
    local icon = v48.Icon
    ui.new("UIAspectRatioConstraint", {AspectRatio = 1, Parent = icon})
    local v52 = ui.CenterScale(icon, "Ease")
    local parent = ui.new("Frame", {Name = "CardPreview", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.92, 0.92), BackgroundTransparency = 1, Visible = false, ZIndex = 3, (ui.new("UIAspectRatioConstraint", {AspectRatio = 3.2142857142857144})), Parent = tile})
    local v54 = ui.CenterScale(parent, "Ease")
    local playerCard = nil
    local ui2 = ui.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors2.Gold, BackgroundTransparency = 1, ZIndex = 5, (ui.Corner(12)), Parent = tile})
    v48.Badge.Visible = true
    local badgeText = v48.BadgeText
    badgeText.AutoLocalize = false
    local v58 = ui.Pill("PREMIUM", colors2.Gold, {Name = "Track", Height = 30, TextSize = 14, PadX = 12, Transparency = 0, AutoLocalize = false, ZIndex = 9, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 12), TextColor = colors.TextDark, Parent = tile})
    local text = v58:FindFirstChild("Text")
    local name2 = v48.Name
    local meta = v48.Meta
    meta.AutoLocalize = false
    local v62 = "none"
    local v63 = nil
    local v64 = v7
    local action = v48.Action

    action.Activated:Connect(
        function()
            --[[
              line: 162
              upvalues:
                v62 (ref,  index: 1)
                v63 (ref,  index: 2)
                season (copy, index: 3)
                a5 (copy, index: 4)
                Skins (copy, index: 5)
                v64 (ref,  index: 6)
            ]]
            if v62 == "claim" and v63 then
                season.Claim(v63.level, v63.track)
                return
            end

            if v62 ~= "buy" then
                if v62 == "cosmetic" and v63 and v63.reward then
                    local reward = v63.reward
                    a5.MenuManager.Close("Season")
                    task.delay(
                        0.1,
                        function()
                            --[[
                              line: 173
                              upvalues:
                                a5 (copy, index: 1)
                                reward (copy, index: 2)
                            ]]
                            a5.MenuManager.Open("Profile", {tab = reward.kind, select = reward.id})
                        end
                    )

                    return
                end

                if v62 == "equip" and v63 and v63.reward and v63.reward.kind == "skin" then
                    if const v67 = Skins.Get(v63.reward.id) then
                        local v68, v69 = a5.Skins.Equip(v67.weapon, v67.id)

                        if not v68 and v69 then
                            a5.Toast(tostring(v69), "error")
                        end

                        task.defer(v64)
                    end
                end
            elseif not season.Premium() and not season.PremiumPending() then
                season.BuyPremium()
            end
        end
    )

    local v70 = 0

    local function paintTicketLink()
        --[[
          name: paintTicketLink
          line: 190
          upvalues:
            season (copy, index: 1)
            a5 (copy, index: 2)
            v70 (ref,  index: 3)
            v48 (copy, index: 4)
            colors (copy, index: 5)
        ]]
        local v72 = season.TicketPrice()
        local v73 = not a5.Wallet and 0 or a5.Wallet.Tickets()
        local v74 = Color3.fromRGB(255, 196, 92):ToHex()

        if os.clock() < v70 then
            v48.LinkText.Text = string.format("<font color=\"#%s\">%s</font>", v74, a5.Loc.T(string.format("TAP AGAIN TO SPEND %d TICKETS", v72)))
            return
        end

        if v72 <= v73 then
            v48.LinkText.Text = string.format("%s  <font color=\"#%s\">%s</font>", a5.Loc.T("OR UNLOCK FOR"), v74, a5.Loc.T(string.format("%d TICKETS", v72)))
            return
        end

        v48.LinkText.Text = string.format("<font color=\"#%s\">%s</font>", colors.TextDim:ToHex(), a5.Loc.T(string.format("OR %d TICKETS (YOU HAVE %d)", v72, v73)))
    end

    v48.LinkActivated:Connect(
        function()
            --[[
              line: 202
              upvalues:
                season (copy, index: 1)
                v62 (ref,  index: 2)
                a5 (copy, index: 3)
                v70 (ref,  index: 4)
                paintTicketLink (copy, index: 5)
                v48 (copy, index: 6)
                v64 (ref,  index: 7)
            ]]
            local v75 = season.TicketPrice()

            if v62 ~= "buy" or v75 <= 0 or season.Premium() then
                return
            end

            local v76 = not a5.Wallet and 0 or a5.Wallet.Tickets()

            if v76 < v75 then
                a5.Toast(a5.Loc.T("Not enough tickets"), "error")
                return
            end

            local timestamp = os.clock()

            if v70 <= timestamp then
                v70 = os.clock() + 3
                paintTicketLink()
                task.delay(3.05, paintTicketLink)

                return
            end

            v70 = 0
            v48.LinkText.Text = "…"

            task.spawn(
                function()
                    --[[
                      line: 220
                      upvalues:
                        season (copy, index: 1)
                        a5 (copy, index: 2)
                        v64 (ref,  index: 3)
                    ]]
                    local v78, v79 = season.BuyWithTickets()

                    if not v78 and v79 then
                        a5.Toast(a5.Loc.T(v79), "error")
                    end

                    v64()
                end
            )
        end
    )

    local ui3 = ui.new("TextLabel", {Name = "Collected", Text = "✓  COLLECTED", TextSize = 22, Visible = false, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Success, Parent = v48.ActionBox})
    local parent2 = ui.new("Frame", {Name = "Track", Size = udim2FromOffset(856, 608), Parent = content})
    local parent3 = ui.new("Frame", {Name = "Head", Size = UDim2.new(1, 0, 0, 64), Parent = parent2})
    local v83 = ui.Image(ui.Assets.Icons.SeasonEmblem, {Name = "Emblem", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = udim2FromOffset(56, 56), ScaleType = Enum.ScaleType.Fit, Parent = parent3})
    local ui4 = ui.new("TextLabel", {Name = "Tier", AutoLocalize = false, Text = "TIER 1", TextSize = 22, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 68, 0.5, 0), Size = udim2FromOffset(120, 30), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent3})

    if a5.Loc.Lang() ~= "en" then
        a5.Loc.Fit(ui4)
    end

    local parent4 = ui.new("Frame", {Name = "XpBar", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 196, 0.5, 0), Size = udim2FromOffset(300, 24), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.1, ClipsDescendants = true, ui.Corner(UDim.new(1, 0)), (ui.Stroke(colors.Stroke, 1, 0.6)), Parent = parent3})
    local parent5 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(UDim.new(1, 0))), Parent = parent4})
    ui.Gradient(colors2.Aurora:Lerp(Color3.new(1, 1, 1), 0.2), colors2.Aurora, 90).Parent = parent5
    local parent6 = ui.new("TextLabel", {Name = "Xp", AutoLocalize = false, Text = "", TextSize = 15, ZIndex = 2, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent4})
    ui.TextStroke(colors.Void, 1.2, 0.35).Parent = parent6
    local ui5 = ui.new("TextLabel", {Name = "Bonus", Text = "", TextSize = 13, Visible = false, AnchorPoint = Vector2.new(0, 0), Size = udim2FromOffset(300, 16), FontFace = fonts.Bold, TextColor3 = colors2.Aurora, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent3})
    local v89 = ui.Pill("2X SEASON XP", colors.Inset, {Name = "Boost", Height = 26, TextSize = 13, PadX = 10, Transparency = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 160, 0.5, 0), TextColor = colors2.Aurora, Parent = parent3})
    v89.Visible = false
    local icon2 = ui.Icon("chevRight", 14, colors.Text, {LayoutOrder = 2})

    local v91 = ui.Button(
        {
            Name = "GetXp",
            Text = "+ XP",
            TextSize = 16,
            Style = "Dark",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            Size = udim2FromOffset(110, 46),
            Icon = icon2,
            Parent = parent3,
            OnClick = (function()
                --[[
                  name: OnClick
                  line: 251
                  upvalues:
                    a5 (copy, index: 1)
                ]]
                a5.MenuManager.Close("Season")
                local v92 = "Quests"
                task.delay(
                    0.1,
                    function()
                        --[[
                          line: 115
                          upvalues:
                            a5 (copy, index: 1)
                            v92 (copy, index: 2)
                        ]]
                        a5.MenuManager.Open(v92)
                    end
                )
            end)
        }
    )

    icon2.LayoutOrder = 2
    local v93 = ui.Button(
        {
            Name = "ClaimAll",
            Text = "CLAIM ALL",
            TextSize = 18,
            Style = "Success",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            Size = udim2FromOffset(210, 48),
            Parent = parent3,
            OnClick = (function()
                --[[
                  name: OnClick
                  line: 256
                  upvalues:
                    season (copy, index: 1)
                ]]
                season.Claim("all")
            end)
        }
    )
    v93.Instance.Visible = false
    local v94 = ui.CenterScale(v93.Instance, "Pulse")
    local parent7 = ui.new("Frame", {Name = "Clip", ClipsDescendants = true, Position = udim2FromOffset(0, 76), Size = UDim2.new(1, 0, 0, 420), Parent = parent2})
    local parent8 = ui.new("Frame", {Name = "Lane", Size = UDim2.fromScale(1, 1), Parent = parent7})
    local ui6 = ui.new("Frame", {Name = "PageBar", Size = udim2FromOffset(80, 4), BackgroundColor3 = colors.Stroke, BackgroundTransparency = 0.4, (ui.Corner(UDim.new(1, 0))), Parent = parent2})
    local clampedValue = 0
    local v99 = false
    local v100 = v6

    local function edgeFade(name: string, a103: boolean)
        --[[
          name: edgeFade
          line: 272
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            parent2 (copy, index: 4)
        ]]
        local transparency
        local newUi = ui.new
        local v106 = {ZIndex = 6, Name = name}
        local newVector2 = Vector2.new
        local x = a103 and 0 or 1
        v106.AnchorPoint = newVector2(x, 0)
        v106.Position = if a103 then udim2FromOffset(0, 76) else UDim2.new(1, 0, 0, 76)
        v106.Size = udim2FromOffset(56, 420)
        v106.BackgroundColor3 = colors.Panel
        v106.Parent = parent2
        local parent = newUi("Frame", v106)
        local uiGradient = Instance.new("UIGradient")

        if a103 then
            transparency = NumberSequence.new(0, 1)
        else
            transparency = NumberSequence.new(1, 0)
        end

        uiGradient.Transparency = transparency
        uiGradient.Parent = parent

        return parent
    end

    local v111 = edgeFade("FadeLeft", true)
    local v112 = edgeFade("FadeRight", false)

    local function pageButton(name: string, iconName: string, a116: boolean)
        --[[
          name: pageButton
          line: 280
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            parent2 (copy, index: 4)
        ]]
        local iconButton = ui.IconButton
        local v118 = {IconScale = 0.42, Transparency = 0.05, StrokeTransparency = 0.7, ZIndex = 7, Name = name, IconName = iconName, AnchorPoint = Vector2.new(0.5, 0.5), Position = if a116 then UDim2.new(0, 26, 0, 200) else UDim2.new(1, -26, 0, 200)}
        v118.Size = udim2FromOffset(48, 48)
        v118.Color = colors.Raised
        v118.Radius = UDim.new(1, 0)
        v118.Parent = parent2

        return iconButton(v118)
    end

    local v119 = pageButton("PageLeft", "chevLeft", true)
    local v120 = pageButton("PageRight", "chevRight", false)
    local ui7 = ui.new("Frame", {Name = "Fx", ZIndex = 20, Size = UDim2.fromScale(1, 1), Parent = parent2})
    local v122 = Fx.Pool(ui7, 60, 20)
    local v123 = {}
    local v124 = {}

    local function seasonImage(key, key2)
        --[[
          name: seasonImage
          line: 308
          upvalues:
            ui (copy, index: 1)
        ]]
        local v128
        local season = ui.Assets.Season

        if type(season) ~= "table" then
            v128 = nil
        else
            v128 = season[key]
        end

        if key2 ~= nil then
            if type(v128) ~= "table" then
                v128 = nil
            else
                v128 = v128[key2]
            end
        end

        if type(v128) == "string" and v128 ~= "" then
            return v128
        end

        return nil
    end

    local function titlePlate(parent, id, textSize: number)
        --[[
          name: titlePlate
          line: 318
          upvalues:
            PlayerCard (copy, index: 1)
        ]]
        local v134 = PlayerCard.TitleLabel({Name = "Title", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -12, 1, -6), TextSize = textSize, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = parent.ZIndex + 1, Parent = parent})
        PlayerCard.SetTitle(v134, id or "")

        return v134
    end

    local function drawIcon(parent, a137, textColor3)
        --[[
          name: drawIcon
          line: 325
          upvalues:
            wallet (copy, index: 1)
            ui (copy, index: 2)
            fonts (copy, index: 3)
            colors (copy, index: 4)
            PlayerCard (copy, index: 5)
            titlePlate (copy, index: 6)
        ]]
        if a137.kind == "tickets" or a137.kind == "shards" then
            wallet.Icon(a137.kind, 80, {Name = "Art", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent}).Size = UDim2.fromScale(0.78, 0.78)
            return
        end

        if a137.kind == "xpBoost" then
            local xpBoost
            local xpBoost2
            local season = ui.Assets.Season

            if type(season) ~= "table" then
                xpBoost = nil
            else
                xpBoost = season.XpBoost
            end

            if type(xpBoost) ~= "string" then
                xpBoost2 = nil
            elseif xpBoost == "" then
                xpBoost2 = nil
            else
                xpBoost2 = xpBoost
            end

            if xpBoost2 then
                local xpBoost3
                local xpBoost4
                local image = ui.Image
                local season2 = ui.Assets.Season

                if type(season2) ~= "table" then
                    xpBoost3 = nil
                else
                    xpBoost3 = season2.XpBoost
                end

                if type(xpBoost3) ~= "string" or xpBoost3 == "" then
                    xpBoost4 = nil
                    image(xpBoost4, {Name = "Art", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.84, 0.84), ScaleType = Enum.ScaleType.Fit, Parent = parent})

                    return
                end

                xpBoost4 = xpBoost3
                image(xpBoost4, {Name = "Art", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.84, 0.84), ScaleType = Enum.ScaleType.Fit, Parent = parent})

                return
            end
        end

        if a137.kind == "xpBoost" then
            ui.new("TextLabel", {Name = "Art", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.46), Size = UDim2.fromScale(0.9, 0.62), Text = "2X", FontFace = fonts.Display, TextScaled = true, TextColor3 = textColor3, (ui.TextStroke(colors.Void, 2, 0.3)), Parent = parent})
            return
        end

        if a137.kind == "banner" then
            local parent2 = ui.new("Frame", {Name = "Art", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.12, 0.56), ZIndex = parent.ZIndex, Parent = parent})
            local v147 = PlayerCard.Art({Scrim = "none", Parent = parent2, Banner = a137.id, Corner = UDim.new(0, 8), ZIndex = parent.ZIndex})
            ui.Stroke(textColor3:Lerp(Color3.new(1, 1, 1), 0.25), 1.5, 0.35).Parent = v147.Frame

            return
        end

        if a137.kind == "title" then
            local parent3 = ui.new("Frame", {Name = "Plate", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.12, 0.34), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.15, ZIndex = parent.ZIndex, (ui.Corner(8)), Parent = parent})
            ui.Stroke(textColor3, 1.5, 0.45).Parent = parent3
            titlePlate(parent3, a137.id, 16)
        end
    end

    local function cardShell(a150, parent, a152, a153: number)
        --[[
          name: cardShell
          line: 349
          upvalues:
            ui (copy, index: 1)
            Cards (copy, index: 2)
            colors (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            theme (copy, index: 5)
            v4 (copy, index: 6)
            v100 (ref,  index: 7)
            v99 (ref,  index: 8)
            a5 (copy, index: 9)
            season (copy, index: 10)
        ]]
        local ui2 = ui.new("TextButton", {AutoButtonColor = false, Text = "", BackgroundTransparency = 1, Selectable = true, Name = a150.track .. a150.level, Parent = parent})
        ui.TrackPress(ui2)
        local ui3 = ui.new("Frame", {Name = "Inner", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.08, ClipsDescendants = true, (ui.Corner(a153)), Parent = ui2})
        local v156 = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 115)
        v156.Color = Cards.Tint(a152, 0.42)
        v156.Parent = ui3
        ui.Stroke(colors.Stroke, 1, 0.9).Parent = ui3
        local dim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 6, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = ui3})
        local flash = ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, ZIndex = 7, Size = UDim2.fromScale(1, 1), BackgroundColor3 = a152, Parent = ui3})
        local ring = ui.new("Frame", {Name = "Ring", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 8, Visible = false, ui.Corner(a153), (ui.Stroke(colors.Accent, 2.5, 0)), Parent = ui2})
        local ui4 = ui.new("Frame", {Name = "Check", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(26, 26), BackgroundColor3 = colors.Success, ZIndex = 5, Visible = false, (ui.Corner(UDim.new(1, 0))), Parent = ui3})
        ui.Icon("check", 15, colors.TextDark, {ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui4})
        a150.button = ui2
        a150.inner = ui3
        a150.dim = dim
        a150.flash = flash
        a150.ring = ring
        a150.check = ui4
        a150.accent = a152
        a150.hover = ui.CenterScale(ui3, "Hover")

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 365
                  upvalues:
                    ui (copy, index: 1)
                    a150 (copy, index: 2)
                    theme (copy, index: 3)
                ]]
                if not ui.Touch then
                    ui.Tween(a150.hover, theme.Tween.PopSmall, {Scale = 1.03})
                end
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 370
                  upvalues:
                    ui (copy, index: 1)
                    a150 (copy, index: 2)
                    theme (copy, index: 3)
                ]]
                ui.Tween(a150.hover, theme.Tween.Fast, {Scale = 1})
            end
        )

        ui2.SelectionGained:Connect(
            function()
                --[[
                  line: 373
                  upvalues:
                    v4 (copy, index: 1)
                    a150 (copy, index: 2)
                ]]
                v4._select(a150)
                v4._show(a150.level)
            end
        )

        v100(ui2)

        ui2.Activated:Connect(
            function()
                --[[
                  line: 378
                  upvalues:
                    v99 (ref,  index: 1)
                    a5 (copy, index: 2)
                    v4 (copy, index: 3)
                    a150 (copy, index: 4)
                    season (copy, index: 5)
                    ui (copy, index: 6)
                    theme (copy, index: 7)
                ]]
                if v99 then
                    return
                end

                a5.Sounds.Play("Select")
                v4._select(a150)

                if season.Claimable(a150.track, a150.level) then
                    season.Claim(a150.level, a150.track)
                end

                ui.Tween(a150.hover, theme.Tween.Instant, {Scale = 0.96})
                task.delay(
                    0.08,
                    function()
                        --[[
                          line: 388
                          upvalues:
                            ui (copy, index: 1)
                            a150 (copy, index: 2)
                            theme (copy, index: 3)
                        ]]
                        ui.Tween(a150.hover, theme.Tween.PopSmall, {Scale = 1})
                    end
                )
            end
        )
    end

    local v161 = {}

    local function addClaim(a163, parent, a165: number, a166)
        --[[
          name: addClaim
          line: 397
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            wallet (copy, index: 3)
        ]]
        local ui2 = ui.new("Frame", {Name = "ClaimRing", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 4, 1, 4), BackgroundTransparency = 1, Visible = false, ZIndex = 9, (ui.Corner(a165 + 2)), Parent = parent})
        a163.claimStroke = ui.Stroke(colors.Success, 3, 0.1)
        a163.claimStroke.Parent = ui2
        local v168 = ui.CenterScale(ui2, "Follow")

        if a166 then
            a166:GetPropertyChangedSignal("Scale"):Connect(
                function()
                    --[[
                      line: 403
                      upvalues:
                        v168 (copy, index: 1)
                        a166 (copy, index: 2)
                    ]]
                    v168.Scale = a166.Scale
                end
            )
        end

        a163.claimRing = ui2
        local claimPill = wallet.ReadyBadge("CLAIM", {Name = "Claim", Height = 24, TextSize = 13, PadX = 10, ZIndex = 10, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -40, 0, 0), Parent = parent})
        claimPill.Visible = false
        a163.claimPill = claimPill
        a163.claimPulse = ui.CenterScale(claimPill, "Pulse")
    end

    local function makePremium(level: number, a172)
        --[[
          name: makePremium
          line: 416
          upvalues:
            data (copy, index: 1)
            colors (copy, index: 2)
            Skins (copy, index: 3)
            v25 (copy, index: 4)
            Cards (copy, index: 5)
            parent8 (copy, index: 6)
            a5 (copy, index: 7)
            v29 (copy, index: 8)
            ui (copy, index: 9)
            colors2 (copy, index: 10)
            udim2FromOffset (copy, index: 11)
            drawIcon (copy, index: 12)
            fonts (copy, index: 13)
            addClaim (copy, index: 14)
            v4 (copy, index: 15)
            v100 (ref,  index: 16)
            v99 (ref,  index: 17)
            season (copy, index: 18)
            v124 (copy, index: 19)
        ]]
        local v173
        local reward = data.Resolve(a172)

        if reward then
            if reward.kind ~= "skin" then
                v173 = v25[reward.kind] or colors.Accent
            else
                v173 = if const v175 = Skins.Get(reward.id) then Skins.Rarity(v175.rarity).color else colors.Raised
            end
        else
            v173 = colors.Raised
        end

        local item = Cards.Item
        local v177 = {Name = "premium" .. level, Parent = parent8, Color = v173}
        local t = a5.Loc.T
        local text = if reward and reward.kind == "shards" then string.format("%d SHARDS", (math.floor(tonumber(reward.amount)
            or 0))) else data.RewardName(reward)

        v177.Text = t(
            (string.gsub(
                string.lower(text),
                "[%w']+",
                function(text: string)
                    --[[
                      line: 77
                      upvalues:
                        v29 (copy, index: 1)
                    ]]
                    local uppercaseText = string.upper(text)

                    if not v29[uppercaseText] and not string.find(text, "%d") then
                        return string.upper((string.sub(text, 1, 1))) .. string.sub(text, 2)
                    end

                    return uppercaseText
                end
            ))
        )

        local item2 = item(v177)
        item2:SetColor(v173, 0.42)
        local v183 = {track = "premium", level = level, reward = reward, iconMade = (reward == nil)
            or (reward.kind ~= "skin"), item = item2, accent = v173}
        local parent = ui.new("Frame", {Name = "Gold", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 0, (ui.Corner(14)), Parent = item2.Holder})
        local v185 = ui.CenterScale(parent, "Follow")
        item2.Scale:GetPropertyChangedSignal("Scale"):Connect(
            function()
                --[[
                  line: 428
                  upvalues:
                    v185 (copy, index: 1)
                    item2 (copy, index: 2)
                ]]
                v185.Scale = item2.Scale.Scale
            end
        )
        v183.goldStroke = ui.Stroke(colors2.Gold, 2, 0.35)
        v183.goldStroke.Parent = parent
        v183.sheen = ui.new("Frame", {Name = "GoldSheen", ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors2.Gold, Parent = item2.Inner})
        local uiGradient = Instance.new("UIGradient")
        uiGradient.Rotation = 90
        uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.55, 1), NumberSequenceKeypoint.new(1, 0.78)})
        uiGradient.Parent = v183.sheen
        v183.button, v183.inner, v183.flash, v183.hover, v183.glow, v183.name = item2.Holder, item2.Inner, item2.Flash, item2.Scale, item2.Glow, item2.Name
        item2.Name.AutoLocalize = false
        item2.Sub.Visible = false
        item2.Meta.Visible = false
        item2:SetBar(nil)
        item2.Price.Visible = false
        item2.Level.Visible = true
        item2.LevelText.AutoLocalize = false
        item2.LevelText.Text = tostring(level)
        v183.chip, v183.chipText = item2.Level, item2.LevelText
        item2.Lock.AnchorPoint = Vector2.new(1, 0)
        item2.Lock.Position = UDim2.new(1, -8, 0, 8)
        local imageLabel = item2.Lock:FindFirstChildWhichIsA("ImageLabel")
        local lockGold = ui.Assets.Icons.LockGold or ""

        if imageLabel then
            if lockGold == "" then
                imageLabel.ImageColor3 = colors2.Gold
            else
                imageLabel.Image = lockGold
                imageLabel.ImageColor3 = Color3.new(1, 1, 1)
                imageLabel.Size = udim2FromOffset(20, 20)
            end
        end

        v183.lock = item2.Lock
        v183.art = item2.Art
        v183.art.AnchorPoint = Vector2.new(0.5, 0.5)

        if reward and reward.kind ~= "skin" then
            drawIcon(v183.art, reward, v173)
        end

        v183.dim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 6, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = item2.Inner})
        v183.check = ui.new("Frame", {Name = "Check", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(26, 26), BackgroundColor3 = colors.Success, ZIndex = 5, Visible = false, (ui.Corner(UDim.new(1, 0))), Parent = item2.Inner})
        ui.Icon("check", 15, colors.TextDark, {ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v183.check})

        if reward and reward.kind == "shards" then
            v183.note = ui.new("TextLabel", {Name = "Note", AnchorPoint = Vector2.new(0, 1), Size = UDim2.new(1, -24, 0, 14), Text = "RANDOM ITEMS", FontFace = fonts.Heavy, TextSize = 12, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, (ui.TextStroke(colors.Void, 1, 0.5)), Parent = item2.Inner})
        end

        addClaim(v183, item2.Holder, 14, item2.Scale)

        item2.Holder.SelectionGained:Connect(
            function()
                --[[
                  line: 477
                  upvalues:
                    v4 (copy, index: 1)
                    v183 (copy, index: 2)
                ]]
                v4._select(v183)
                v4._show(v183.level)
            end
        )

        v100(item2.Holder)

        item2.Activated:Connect(
            function()
                --[[
                  line: 482
                  upvalues:
                    v99 (ref,  index: 1)
                    a5 (copy, index: 2)
                    v4 (copy, index: 3)
                    v183 (copy, index: 4)
                    season (copy, index: 5)
                ]]
                if v99 then
                    return
                end

                a5.Sounds.Play("Select")
                v4._select(v183)

                if season.Claimable(v183.track, v183.level) then
                    season.Claim(v183.level, v183.track)
                end
            end
        )

        table.insert(v124, v183)

        return v183
    end

    local function makeFree(level: number, a191)
        --[[
          name: makeFree
          line: 498
          upvalues:
            data (copy, index: 1)
            colors (copy, index: 2)
            Skins (copy, index: 3)
            v25 (copy, index: 4)
            cardShell (copy, index: 5)
            parent8 (copy, index: 6)
            ui (copy, index: 7)
            udim2FromOffset (copy, index: 8)
            PlayerCard (copy, index: 9)
            titlePlate (copy, index: 10)
            drawIcon (copy, index: 11)
            v29 (copy, index: 12)
            fonts (copy, index: 13)
            colors2 (copy, index: 14)
            addClaim (copy, index: 15)
            v124 (copy, index: 16)
        ]]
        local v192
        local text2
        local reward = data.Resolve(a191)
        local v195 = {track = "free", level = level, reward = reward, iconMade = (reward == nil)
            or (reward.kind ~= "skin")}

        if reward then
            if reward.kind ~= "skin" then
                v192 = v25[reward.kind] or colors.Accent
            else
                v192 = if const v196 = Skins.Get(reward.id) then Skins.Rarity(v196.rarity).color else colors.Raised
            end
        else
            v192 = colors.Raised
        end

        cardShell(v195, parent8, v192, 12)
        local inner = v195.inner
        v195.art = ui.new("Frame", {Name = "Art", ZIndex = 2, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 2), Size = udim2FromOffset(48, 48), Parent = inner})
        v195.wide = (reward ~= nil) and (reward.kind == "banner" or reward.kind == "title")

        if reward and reward.kind == "banner" then
            PlayerCard.Art({Scrim = "left", Strength = 0.7, ZIndex = 1, Parent = inner, Banner = reward.id, Corner = UDim.new(0, 12)})
        elseif reward and reward.kind == "title" then
            local parent = ui.new("Frame", {Name = "Plate", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 4), Size = UDim2.new(1, -16, 0, 40), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.15, ZIndex = 2, (ui.Corner(8)), Parent = inner})
            ui.Stroke(v192, 1.5, 0.45).Parent = parent
            titlePlate(parent, reward.id, 15)
        elseif reward and reward.kind ~= "skin" then
            drawIcon(v195.art, reward, v192)
        end

        local amount = reward and reward.amount
        local flooredValue = math.floor((tonumber(amount) or 0))

        if reward and (reward.kind == "tickets" or reward.kind == "shards") and 0 < flooredValue then
            text2 = ui.FormatNumber(flooredValue)
        elseif reward and reward.kind == "xpBoost" then
            text2 = "2X"
        else
            local text = if reward and reward.kind == "shards" then string.format("%d SHARDS", (math.floor(tonumber(reward.amount)
                or 0))) else data.RewardName(reward)

            text2 = string.gsub(
                string.lower(text),
                "[%w']+",
                function(text: string)
                    --[[
                      line: 77
                      upvalues:
                        v29 (copy, index: 1)
                    ]]
                    local uppercaseText = string.upper(text)

                    if not v29[uppercaseText] and not string.find(text, "%d") then
                        return string.upper((string.sub(text, 1, 1))) .. string.sub(text, 2)
                    end

                    return uppercaseText
                end
            )
        end

        local v204 = not (reward
            and (reward.kind == "tickets" or reward.kind == "shards" or reward.kind == "xpBoost"))
        local newUi = ui.new
        local v206 = {Name = "Amount", AutoLocalize = false, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 66, 0.5, 2), Size = UDim2.new(1, -74, 0, 28), Text = text2, FontFace = if v204 then fonts.Bold else fonts.Display}
        v206.TextSize = v204 and 17 or 22
        v206.TextColor3 = colors.Text
        v206.TextXAlignment = Enum.TextXAlignment.Left
        v206.TextTruncate = Enum.TextTruncate.AtEnd
        v206.ZIndex = 3
        v206.Visible = not (reward and (reward.kind == "title"))
        v206[1] = (ui.TextStroke(colors.Void, 1.2, 0.4))
        v206.Parent = inner
        v195.amount = newUi("TextLabel", v206)
        ui.Pill("FREE", colors.Inset, {Name = "Free", Height = 18, TextSize = 11, PadX = 7, Transparency = 0, ZIndex = 9, AnchorPoint = Vector2.new(0, 0.5), Position = udim2FromOffset(12, 0), TextColor = colors2.Aurora, Parent = v195.button})

        if reward and reward.kind == "shards" then
            v195.unit = ui.new("TextLabel", {Name = "Unit", AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(1, -74, 0, 14), Text = "SHARDS", FontFace = fonts.Heavy, TextSize = 12, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, (ui.TextStroke(colors.Void, 1, 0.5)), Parent = inner})
        end

        addClaim(v195, v195.button, 12, v195.hover)
        table.insert(v124, v195)

        return v195
    end

    local function makeEmpty(a208: number)
        --[[
          name: makeEmpty
          line: 533
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            parent8 (copy, index: 3)
        ]]
        return ui.new("Frame", {Name = "free" .. a208, BackgroundTransparency = 1, ui.Corner(12), (ui.Stroke(colors.Stroke, 1, 0.9)), Parent = parent8})
    end

    local clampedValue2 = 156
    local flooredValue = 300
    local v211 = 88
    local v212 = clampedValue2 + 12
    local v213 = 856

    local v214 = function()
        --[[
          line: 544
          upvalues:
            levels (copy, index: 1)
            v212 (ref,  index: 2)
            v213 (ref,  index: 3)
        ]]
        return (math.max(0, math.ceil((((levels * v212) - 12) - v213) / v212) * v212))
    end

    local function snapX(a216)
        --[[
          name: snapX
          line: 547
          upvalues:
            v212 (ref, index: 1)
            v214 (ref, index: 2)
        ]]
        return (math.clamp(math.floor((a216 / v212) + 0.5) * v212, 0, v214()))
    end

    local hasRun = false

    local function build()
        --[[
          name: build
          line: 551
          upvalues:
            hasRun (ref,  index: 1)
            levels (copy, index: 2)
            data (copy, index: 3)
            v123 (copy, index: 4)
            makePremium (copy, index: 5)
            makeFree (copy, index: 6)
            makeEmpty (copy, index: 7)
        ]]
        if hasRun then
            return
        end

        hasRun = true

        for level = 1, levels do
            local v220 = data.Reward(level, "free")
            local v221 = {level = level, premium = makePremium(level, data.Reward(level, "premium")), free = if v220 then makeFree(level, v220) else nil, empty = if v220 then nil else makeEmpty(level)}
            table.insert(v123, v221)
        end
    end

    local function placeTiles()
        --[[
          name: placeTiles
          line: 567
          upvalues:
            ui (copy, index: 1)
            clampedValue2 (ref,  index: 2)
            flooredValue (ref,  index: 3)
            v123 (copy, index: 4)
            v212 (ref,  index: 5)
            udim2FromOffset (copy, index: 6)
            v211 (ref,  index: 7)
            levels (copy, index: 8)
            parent8 (copy, index: 9)
        ]]
        local v223
        local compact = ui.Compact

        if compact then
            v223 = 24
        else
            v223 = 40
        end

        local v225 = math.min(math.floor(clampedValue2 * 0.8), (math.floor(flooredValue * 0.6)))

        for _, v227 in v123 do
            local textSize
            local v229 = (v227.level - 1) * v212
            local premium = v227.premium
            premium.item:Layout(clampedValue2, flooredValue)
            premium.button.Position = udim2FromOffset(v229, 0)
            local name = premium.name
            name.AnchorPoint = Vector2.new(0, 1)
            name.Position = UDim2.new(0, 12, 1, -10)
            name.TextXAlignment = Enum.TextXAlignment.Left
            name.TextYAlignment = Enum.TextYAlignment.Bottom

            if compact then
                textSize = 19
            else
                textSize = 17
            end

            name.TextSize = textSize
            name.Size = UDim2.new(1, -24, 0, v223)
            name.TextWrapped = not compact
            local v232 = flooredValue - v223 - 18
            local v233 = math.min(v225, v232 - 16)
            premium.art.Size = udim2FromOffset(v233, v233)
            premium.art.Position = UDim2.new(0.5, 0, 0, math.floor(v232 / 2) + 4)

            if premium.note then
                local note = premium.note
                local newUDim2 = UDim2.new
                local v236 = compact and 24 or 22
                note.Position = newUDim2(0, 12, 1, -((v236 + 10) + 2))
            end

            premium.glow.Position = UDim2.new(0.5, 0, 0, math.floor(v232 / 2) + 4)

            if v227.free and v227.free.wide then
                v227.free.button.Position = udim2FromOffset(v229, flooredValue + 12)
                v227.free.button.Size = udim2FromOffset(clampedValue2, v211)
                v227.free.art.Visible = false
                v227.free.amount.Position = UDim2.new(0, 12, 0.5, 4)
                v227.free.amount.Size = UDim2.new(1, -24, 0, 28)
            elseif v227.free then
                local v237
                v227.free.button.Position = udim2FromOffset(v229, flooredValue + 12)
                v227.free.button.Size = udim2FromOffset(clampedValue2, v211)
                local v238 = math.min(56, v211 - 22)
                v227.free.art.Size = udim2FromOffset(v238, v238)
                v227.free.art.Position = UDim2.new(0, 12, 0.5, 2)
                local amount = v227.free.amount
                local newUDim2 = UDim2.new
                local v241 = v238 + 22

                if v227.free.unit then
                    v237 = -6
                else
                    v237 = 2
                end

                amount.Position = newUDim2(0, v241, 0.5, v237)
                v227.free.amount.Size = UDim2.new(1, -(v238 + 30), 0, 28)

                if v227.free.unit then
                    v227.free.unit.Position = UDim2.new(0, v238 + 23, 0.5, 15)
                    v227.free.unit.Size = UDim2.new(1, -(v238 + 30), 0, 14)
                end
            elseif v227.empty then
                v227.empty.Position = udim2FromOffset(v229, flooredValue + 12)
                v227.empty.Size = udim2FromOffset(clampedValue2, v211)
            end
        end

        parent8.Size = udim2FromOffset((levels * v212) - 12, flooredValue + 12 + v211)
    end

    local function makeIcons()
        --[[
          name: makeIcons
          line: 623
          upvalues:
            clampedValue (ref,  index: 1)
            v124 (copy, index: 2)
            v212 (ref,  index: 3)
            v213 (ref,  index: 4)
            Skins (copy, index: 5)
            ui (copy, index: 6)
            weaponIcon (copy, index: 7)
        ]]
        local clampedValue2 = clampedValue

        for _, v245 in v124 do
            if not v245.iconMade then
                if not v245.reward then
                    continue
                end

                if v245.reward.kind ~= "skin" then
                    continue
                end

                local v246 = (v245.level - 0.5) * v212

                if not (clampedValue2 - v212 < v246) then
                    continue
                end

                if not (v246 < clampedValue2 + v213 + (v212 * 2)) then
                    continue
                end

                v245.iconMade = true
                local v247 = Skins.Get(v245.reward.id)
                if not v247 then
                    continue
                end

                local icon = ui.new("Frame", {Name = "Skin", Size = UDim2.fromScale(1, 1), Parent = v245.art})
                weaponIcon.Set(icon, v247.weapon, {outline = false, glow = false, skin = v247.id})
                v245.icon = icon
            end
        end
    end

    local function metaOf(reward)
        --[[
          name: metaOf
          line: 641
          upvalues:
            Skins (copy, index: 1)
            a5 (copy, index: 2)
            data (copy, index: 3)
        ]]
        if not reward then
            return ""
        end

        if reward.kind == "skin" then
            local v251 = Skins.Get(reward.id)
            if not v251 then
                return data.RewardSub(reward)
            end

            local v252 = a5.WeaponInfo.Get(v251.weapon)
            local t = a5.Loc.T
            local stringUpper = string.upper
            local v255 = if v252 and v252.name then v252.name else v251.weapon

            return t(stringUpper(v255)) .. "  ·  " .. a5.Loc.T(string.upper(Skins.Rarity(v251.rarity).name))
        end

        if reward.kind == "tickets" then
            return "CRATE TICKETS"
        end

        if reward.kind == "shards" then
            return "RANDOM ITEMS  ·  PICKED WHEN YOU CLAIM"
        end

        if reward.kind == "xpBoost" then
            return string.format("2X SEASON XP  ·  %d MATCHES", (math.floor(tonumber(reward.amount) or 0)))
        end

        if reward.kind == "banner" then
            return "BANNER  ·  YOUR CARD'S BACKGROUND"
        end

        if reward.kind == "title" then
            return "TITLE  ·  SHOWS UNDER YOUR NAME"
        end

        return data.RewardSub(reward)
    end

    local v256 = nil

    v64 = function()
        --[[
          line: 666
          upvalues:
            v63 (ref,  index: 1)
            v48 (copy, index: 2)
            season (copy, index: 3)
            v50 (copy, index: 4)
            v256 (ref,  index: 5)
            icon (copy, index: 6)
            parent (copy, index: 7)
            localPlayer (copy, index: 8)
            PlayerCard (copy, index: 9)
            playerCard (ref,  index: 10)
            v54 (copy, index: 11)
            ui (copy, index: 12)
            Skins (copy, index: 13)
            weaponIcon (copy, index: 14)
            drawIcon (copy, index: 15)
            v52 (copy, index: 16)
            badgeText (copy, index: 17)
            a5 (copy, index: 18)
            v58 (copy, index: 19)
            colors2 (copy, index: 20)
            text (copy, index: 21)
            name2 (copy, index: 22)
            rewardName (copy, index: 23)
            meta (copy, index: 24)
            metaOf (copy, index: 25)
            action (copy, index: 26)
            v62 (ref,  index: 27)
            paintTicketLink (copy, index: 28)
            ui3 (copy, index: 29)
        ]]
        local v257
        local v258 = v63
        if not v258 then
            return
        end

        v48.Link.Visible = false
        local reward = v258.reward
        local accent = v258.accent
        local v261 = season.Premium()
        local v262 = season.Phase()
        v48:SetColor(accent)
        v50.ImageColor3 = accent

        if v256 ~= v258 then
            v256 = v258

            for _, child in icon:GetChildren() do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end

            local visible = reward ~= nil and (reward.kind == "banner" or reward.kind == "title")
            icon.Visible = not visible
            parent.Visible = visible

            if visible then
                local v266
                local data = {name = localPlayer.DisplayName, userId = localPlayer.UserId, id = "p" .. tostring(localPlayer.UserId), trophies = tonumber(localPlayer:GetAttribute("Trophies"))}

                if reward.kind ~= "banner" then
                    v266 = PlayerCard.BannerOf(localPlayer)
                else
                    v266 = reward.id
                end

                data.banner = v266
                data.title = if reward.kind == "title" then reward.id else PlayerCard.TitleOf(localPlayer)

                if playerCard then
                    PlayerCard.Update(playerCard, data)
                else
                    playerCard = PlayerCard.new({Name = "Card", Form = "lobby", ZIndex = 3, Data = data, Size = UDim2.fromScale(1, 1), Parent = parent})
                end

                v54.Scale = 0.94
                local v268 = {Scale = 1}
                ui.Tween(v54, TweenInfo.new(0.22, Enum.EasingStyle.Quint), v268)
            elseif reward and reward.kind == "skin" then
                if const v269 = Skins.Get(reward.id) then
                    local ui2 = ui.new("Frame", {Name = "Skin", ZIndex = 2, Size = UDim2.fromScale(1, 1), Parent = icon})
                    weaponIcon.Set(ui2, v269.weapon, {outline = false, glow = false, skin = v269.id})
                end
            elseif reward then
                drawIcon(icon, reward, accent)
            end

            v52.Scale = 0.9
            local v271 = {Scale = 1}
            ui.Tween(v52, TweenInfo.new(0.22, Enum.EasingStyle.Quint), v271)
        end

        badgeText.Text = string.format("%s %d", a5.Loc.T("TIER"), v258.level)
        local v272 = v258.track == "premium"

        if v272 then
            v257 = colors2.Gold
            v257 = a5
        else
            v257 = colors2.Aurora
            v257 = a5
        end

        v58.BackgroundColor3 = v257
        local t = v257.Loc.T
        local v274 = v272 and "PREMIUM" or "FREE"
        text.Text = t(v274)
        name2.Text = v257.Loc.T(rewardName(reward))
        meta.Text = v257.Loc.T(metaOf(reward))
        local v275 = season.Reached(v258.level)
        local v276 = season.Claimed(v258.track, v258.level)
        local visible = false
        action.Instance.Visible = true

        if season.Claimable(v258.track, v258.level) then
            local text2
            local v279 = season.Claiming()
            v62 = "claim"
            action:SetStyle("Success")

            if v279 then
                text2 = "…"
            else
                text2 = v257.Loc.T("CLAIM")
            end

            action:SetText(text2)
            action:SetEnabled(not v279)
        elseif v272 and not v261 then
            if v262 ~= "ended" then
                local text3
                v62 = "buy"
                local v281 = season.PremiumPending()
                action:SetStyle("Success")

                if v281 then
                    text3 = "…"
                else
                    text3 = v257.Loc.T("PREMIUM") .. "   " .. season.PriceText()
                end

                action:SetText(text3)
                action:SetEnabled(not v281)

                if 0 < season.TicketPrice() then
                    v48.Link.Visible = true
                    paintTicketLink()
                end
            else
                v62 = "none"
                action:SetStyle("Dark")
                action:SetText(a5.Loc.T("SEASON ENDED"))
                action:SetEnabled(false)
            end
        elseif v275 then
            if reward and reward.kind == "skin" and a5.Skins.Owns(reward.id) then
                local v282 = Skins.Get(reward.id)
                local v283 = v282 ~= nil and v257.Skins.Equipped(v282.weapon) == reward.id
                v62 = v283 and "none" or "equip"
                local style = v283 and "Dark" or "Primary"
                action:SetStyle(style)
                local t2 = v257.Loc.T
                local v286 = v283 and "EQUIPPED" or "EQUIP"
                action:SetText(t2(v286))
                action:SetEnabled(true)
            elseif reward and (reward.kind == "banner" or reward.kind == "title") and v276 then
                local v287 = if reward.kind == "banner" then PlayerCard.BannerOf(localPlayer) else PlayerCard.TitleOf(localPlayer)
                local v288 = v287 == reward.id
                v62 = v288 and "none" or "cosmetic"
                local style = v288 and "Dark" or "Primary"
                action:SetStyle(style)
                local t3 = v257.Loc.T
                local v291 = v288 and "EQUIPPED" or "EQUIP"
                action:SetText(t3(v291))
                action:SetEnabled(not v288)
            elseif v276 then
                visible = true
            else
                v62 = "none"
                action:SetStyle("Dark")
                action:SetText("…")
                action:SetEnabled(false)
            end
        else
            v62 = "none"
            action:SetStyle("Dark")
            action:SetText(string.format("%s %d", a5.Loc.T("REACH TIER"), v258.level))
            action:SetEnabled(false)
        end

        action.Instance.Visible = not visible
        ui3.Visible = visible
    end

    function v4._select(a292)
        --[[
          name: _select
          line: 783
          upvalues:
            v63 (ref,  index: 1)
            v124 (copy, index: 2)
            v64 (ref,  index: 3)
        ]]
        if v63 == a292 then
            return
        end

        v63 = a292

        for _, v294 in v124 do
            if v294.item then
                v294.item:SetSelected(v294 == a292)
            elseif v294.ring then
                v294.ring.Visible = v294 == a292
            end
        end

        v64()
    end

    v4._detail = v4._select
    local v295 = nil
    local v296 = nil
    local v297 = -1
    local v298 = false

    local function paint()
        --[[
          name: paint
          line: 804
          upvalues:
            season (copy, index: 1)
            v40 (ref,  index: 2)
            a5 (copy, index: 3)
            wallet (copy, index: 4)
            v42 (copy, index: 5)
            subtitle2 (copy, index: 6)
            ui4 (copy, index: 7)
            parent5 (copy, index: 8)
            parent6 (copy, index: 9)
            ui (copy, index: 10)
            ui5 (copy, index: 11)
            colors2 (copy, index: 12)
            colors (copy, index: 13)
            v295 (ref,  index: 14)
            v296 (ref,  index: 15)
            v297 (ref,  index: 16)
            v298 (ref,  index: 17)
            v161 (copy, index: 18)
            v124 (copy, index: 19)
            weaponIcon (copy, index: 20)
            v64 (ref,  index: 21)
        ]]
        local v300 = season.Level()
        local v301 = season.Premium()
        local v302 = season.Phase()
        local v303, v304 = season.Progress()
        local v305 = season.Fraction()

        if v302 == "soon" then
            v40 = a5.Loc.T("STARTS IN") .. " " .. wallet.Left(season.StartsIn())
        elseif v302 == "ended" then
            v40 = a5.Loc.T("SEASON ENDED")
        else
            v40 = if a5.Loc.Lang() == "en" then wallet.Left(season.TimeLeft()) .. " " .. a5.Loc.T("LEFT") else a5.Loc.T("ENDS IN") .. " " .. wallet.Left(season.TimeLeft())
        end

        v42.Subtitle.Text = if v40 == "" then subtitle2 else string.format("%s  ·  %s", subtitle2, v40)
        ui4.Text = string.format("%s %d", a5.Loc.T("TIER"), v300)
        parent5.Size = UDim2.fromScale(v305, 1)
        parent6.Text = not (0 < v304) and "MAX"
            or string.format("%s / %s XP", ui.FormatNumber(v303), ui.FormatNumber(v304))
        local visible = v302 == "live" and season.HasData() and 0 < v304
        if visible then
            local v307, v308 = season.BonusLeft()

            if not (0 < v307) then
                local v309 = season.BonusResetsIn()
                ui5.Text = string.format("DAILY BONUS IN %dH %dM", v309 // 3600, (v309 % 3600) // 60)
                ui5.TextColor3 = colors.TextDim
            else
                ui5.Text = string.format("DAILY BONUS %d/%d LEFT", v307, v308)
                ui5.TextColor3 = colors2.Aurora
            end
        end

        if visible ~= ui5.Visible then
            ui5.Visible = visible
            v295()
        end

        local v310 = 0 < season.Boost()

        if v310 ~= v296 or season.PendingCount() ~= v297 or season.Claiming() ~= v298 then
            v295()
        end

        table.clear(v161)

        for _, v312 in v124 do
            local visible2 = season.Claimed(v312.track, v312.level)
            local v314 = v312.track == "premium" and not v301
            local visible3 = season.Claimable(v312.track, v312.level)
            local claimRing = v312.claimRing
            local claimPill = v312.claimPill

            if claimRing and claimPill then
                claimRing.Visible = visible3
                claimPill.Visible = visible3
            end

            if visible3 then
                table.insert(v161, v312)
            end

            v312.check.Visible = visible2

            if v312.lock then
                v312.lock.Visible = v314 and not visible2
            end

            local level = v312.level
            local v319 = v300 + 1 < level
            v312.dim.BackgroundTransparency = v319 and 0.6 or 1

            if v312.goldStroke then
                v312.goldStroke.Color = if v301 then colors2.Gold:Lerp(Color3.new(1, 1, 1), 0.25) else colors2.Gold
                v312.goldStroke.Transparency = v301 and 0 or v319 and 0.65 or 0.35
                v312.sheen.BackgroundTransparency = v301 and 0 or 0.4
            end

            if v312.chip then
                local v320 = v312.level == v300
                v312.chip.BackgroundColor3 = if v320 then colors2.Aurora else colors.Void
                v312.chip.BackgroundTransparency = v320 and 0 or 0.25
                v312.chipText.TextColor3 = if v320 then colors.TextDark else colors.Text
            end

            if v312.icon then
                weaponIcon.SetDim(v312.icon, v319)
            end
        end

        v64()
    end

    local v321 = 856
    local ui8 = 56

    v295 = function()
        --[[
          line: 883
          upvalues:
            season (copy, index: 1)
            v296 (ref,  index: 2)
            v297 (ref,  index: 3)
            v298 (ref,  index: 4)
            v93 (copy, index: 5)
            v91 (copy, index: 6)
            a5 (copy, index: 7)
            ui (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            ui8 (ref,  index: 10)
            v321 (ref,  index: 11)
            ui5 (copy, index: 12)
            parent4 (copy, index: 13)
            v89 (copy, index: 14)
        ]]
        local v323
        local v324
        local v325
        local visible = 0 < season.Boost()
        v296 = visible
        local v327 = season.PendingCount()
        v297 = v327
        v298 = season.Claiming()
        local visible2 = 2 <= v327
        v93.Instance.Visible = visible2
        v91.Instance.Visible = not visible2

        if visible2 then
            local text = v298 and "…" or string.format("%s (%d)", a5.Loc.T("CLAIM ALL"), v327)
            v93:SetText(text)
            v93:SetEnabled(not v298)
        end

        if visible2 then
            v323 = ui.Compact and 176 or 210
        else
            v323 = ui.Compact and 100 or 110
        end

        local instance = v91.Instance

        if ui.Touch then
            v324 = 48
            v324 = v93
        else
            v324 = 46
            v324 = v93
        end

        instance.Size = udim2FromOffset(v323, v324)
        local instance2 = v324.Instance
        local v332 = ui.Touch and 52 or 48
        instance2.Size = udim2FromOffset(v323, v332)
        local v333 = ui8 + 12 + 104
        local v334 = visible and 136 or 0
        local v335 = math.max(120, (((v321 - v333) - v334) - v323) - 20)

        if ui5.Visible then
            v325 = -9
        else
            v325 = 0
        end

        parent4.Position = UDim2.new(0, v333, 0.5, v325)
        parent4.Size = udim2FromOffset(v335, 24)
        ui5.Position = UDim2.new(0, v333 + 6, 0.5, v325 + 15)
        ui5.Size = udim2FromOffset(v335 - 6, 16)
        v89.Position = UDim2.new(0, (v333 + v335) + 12, 0.5, v325)
        v89.Visible = visible
    end

    local function layout()
        --[[
          name: layout
          line: 911
          upvalues:
            ui (copy, index: 1)
            Cards (copy, index: 2)
            v42 (copy, index: 3)
            clampedValue2 (ref,  index: 4)
            flooredValue (ref,  index: 5)
            v211 (ref,  index: 6)
            v212 (ref,  index: 7)
            v213 (ref,  index: 8)
            udim2FromOffset (copy, index: 9)
            v40 (ref,  index: 10)
            subtitle2 (copy, index: 11)
            v46 (copy, index: 12)
            v48 (copy, index: 13)
            v50 (copy, index: 14)
            ui3 (copy, index: 15)
            parent2 (copy, index: 16)
            parent3 (copy, index: 17)
            v83 (copy, index: 18)
            ui4 (copy, index: 19)
            v321 (ref,  index: 20)
            ui8 (ref,  index: 21)
            v295 (ref,  index: 22)
            parent7 (copy, index: 23)
            ui6 (copy, index: 24)
            v119 (copy, index: 25)
            v120 (copy, index: 26)
            v111 (copy, index: 27)
            v112 (copy, index: 28)
            placeTiles (copy, index: 29)
        ]]
        local clampedValue
        local textSize
        local textSize2
        local ui2
        local compact = ui.Compact
        local touch = ui.Touch
        local v343, v344 = Cards.LargeWindow(v42, 1280, 720)
        local v345 = v343 - 44
        local v346 = v344 - 80 - 32

        if compact then
            clampedValue = 300
        else
            clampedValue = math.clamp(math.floor(v345 * 0.28), 330, 390)
        end

        local v347 = compact and 14 or 20
        local v348 = clampedValue + v347
        local v349 = v345 - v348
        local v350 = compact and 52 or 64
        local v351 = v350 + 16
        local flooredValue2 = math.floor(((((v346 - v351) - 6) - 18) - 12) / 1.7)
        local v353 = math.floor(v349 / 4.5) - 12

        if compact then
            clampedValue2 = math.clamp(math.min(flooredValue2, v353), 150, 180)
        else
            clampedValue2 = math.clamp(math.min(flooredValue2, v353), 176, 230)
        end

        flooredValue = math.floor(clampedValue2 * 1.25)

        if compact then
            v211 = math.max(64, (math.floor(clampedValue2 * 0.4)))
        else
            v211 = math.floor(clampedValue2 * 0.42)
        end

        v212 = clampedValue2 + 12
        v213 = v349
        local v354 = math.min(v346, (((v351 + flooredValue) + 12 + v211) + 6) + 18)
        local v355 = v354 + 80 + 32
        v42.Holder.Size = udim2FromOffset(v343, v355)
        v42.Subtitle.Visible = true
        local subtitle = v42.Subtitle

        if compact then
            textSize = 15
        else
            textSize = 17
        end

        subtitle.TextSize = textSize
        v42.Subtitle.Text = if v40 == "" then subtitle2 else string.format("%s  ·  %s", subtitle2, v40)
        v42.Refit()
        v46.Place(v42)
        v48:Layout(clampedValue, v354, compact, false)
        local v357 = compact and 12 or 16
        local v358 = clampedValue - v357 * 2
        local v359 = compact and 30 or 36
        local v360 = v48.Link.Visible and (compact and 40 or 34) or 0
        local v361 = math.max(100, (v354 - v357) - ((((((v359 + 12) + 20) + 14) + 56) + v360) + v357))
        v48.Tile.Size = udim2FromOffset(v358, v361)
        v48.Name.Position = udim2FromOffset(v357, (v357 + v361) + 12)
        v48.Meta.Position = udim2FromOffset(v357, ((v357 + v361) + 12) + v359)
        v50.Size = udim2FromOffset(v358 * 1.9, v358 * 1.9)

        if compact then
            textSize2 = 20
        else
            textSize2 = 22
        end

        ui3.TextSize = textSize2
        parent2.Position = udim2FromOffset(v348, 0)
        parent2.Size = udim2FromOffset(v349, v354)
        parent3.Size = UDim2.new(1, 0, 0, v350)

        if compact then
            ui2 = 46
            ui2 = parent7
        else
            ui2 = 56
            ui2 = parent7
        end

        v83.Size = udim2FromOffset(ui2, ui2)
        ui4.Position = UDim2.new(0, ui2 + 12, 0.5, 0)
        ui4.TextSize = 22
        v321 = v349
        ui8 = ui2
        v295()
        ui2.Position = udim2FromOffset(-6, v351 - 6)
        ui2.Size = udim2FromOffset(v349 + 12, (flooredValue + 12 + v211) + 12)
        ui6.Position = udim2FromOffset(0, (((v351 + flooredValue) + 12 + v211) + 6) + 10)
        local v362 = touch and 56 or 48

        for _, v364 in {v119, v120} do
            v364.Size = udim2FromOffset(v362, v362)
            v364.Position = UDim2.new(v364.Position.X.Scale, v364.Position.X.Offset, 0, v351 + (flooredValue / 2))
        end

        v111.Position = udim2FromOffset(0, v351)
        v112.Position = UDim2.new(1, 0, 0, v351)
        v111.Size = udim2FromOffset(56, flooredValue + 12 + v211)
        v112.Size = v111.Size
        placeTiles()
    end

    local v365 = v64

    v64 = function()
        --[[
          line: 986
          upvalues:
            v48 (copy, index: 1)
            v365 (copy, index: 2)
            layout (copy, index: 3)
        ]]
        local visible = v48.Link.Visible
        v365()

        if v48.Link.Visible ~= visible then
            layout()
        end
    end

    local function paintEdges()
        --[[
          name: paintEdges
          line: 996
          upvalues:
            clampedValue (ref,  index: 1)
            v214 (ref,  index: 2)
            v111 (copy, index: 3)
            v119 (copy, index: 4)
            v112 (copy, index: 5)
            v120 (copy, index: 6)
            levels (copy, index: 7)
            v212 (ref,  index: 8)
            v213 (ref,  index: 9)
            ui6 (copy, index: 10)
            udim2FromOffset (copy, index: 11)
        ]]
        local flooredValue
        local visible = 4 < clampedValue
        local visible2 = clampedValue < v214() - 4
        v111.Visible = false
        v119.Visible = visible
        v112.Visible = visible2
        v120.Visible = visible2
        local v371 = levels * v212 - 12
        local v372 = math.max(32, (math.floor((v213 * v213) / math.max(1, v371))))
        local v373 = v214()
        ui6.Size = udim2FromOffset(v372, 4)

        if not (0 < v373) then
            flooredValue = 0
        else
            flooredValue = math.floor((v213 - v372) * math.clamp(clampedValue / v373, 0, 1))
        end

        ui6.Position = udim2FromOffset(flooredValue, ui6.Position.Y.Offset)
    end

    local function setOff(clampedValue2, a376, a377: number?)
        --[[
          name: setOff
          line: 1010
          upvalues:
            clampedValue (ref,  index: 1)
            udim2FromOffset (copy, index: 2)
            ui (copy, index: 3)
            parent8 (copy, index: 4)
            makeIcons (copy, index: 5)
            paintEdges (copy, index: 6)
        ]]
        clampedValue = clampedValue2
        local position = udim2FromOffset(6 - clampedValue2, 6)

        if a376 then
            ui.Tween(parent8, TweenInfo.new((a377 or 0.45), Enum.EasingStyle.Quint), {Position = position})
        else
            parent8.Position = position
        end

        makeIcons()
        paintEdges()
    end

    local function scrollTo(a380, a381)
        --[[
          name: scrollTo
          line: 1022
          upvalues:
            setOff (copy, index: 1)
            v212 (ref,  index: 2)
            v213 (ref,  index: 3)
            v214 (ref,  index: 4)
        ]]
        setOff(math.clamp(math.floor(((((a380 - 0.5) * v212) - (v213 / 2)) / v212) + 0.5) * v212, 0, v214()), a381, 0.5)
    end

    v4._show = function(a382)
        --[[
          name: ensureVisible
          line: 1026
          upvalues:
            v212 (ref,  index: 1)
            clampedValue (ref,  index: 2)
            setOff (copy, index: 3)
            v214 (ref,  index: 4)
            clampedValue2 (ref,  index: 5)
            v213 (ref,  index: 6)
        ]]
        local v383 = (a382 - 1) * v212

        if v383 < clampedValue then
            setOff(math.clamp(math.floor((v383 / v212) + 0.5) * v212, 0, v214()), true)
            return
        end

        local v384 = v383 + clampedValue2

        if clampedValue + v213 < v384 then
            setOff(math.clamp(math.floor(((((v383 + clampedValue2) - v213) + (v212 / 2)) / v212) + 0.5) * v212, 0, v214()), true)
        end
    end

    local function page(a386)
        --[[
          name: page
          line: 1038
          upvalues:
            setOff (copy, index: 1)
            clampedValue (ref,  index: 2)
            v213 (ref,  index: 3)
            v212 (ref,  index: 4)
            v214 (ref,  index: 5)
        ]]
        setOff(math.clamp(math.floor(((clampedValue + (a386 * math.max(1, (math.floor((v213 / v212) - 1))) * v212)) / v212) + 0.5) * v212, 0, v214()), true, 0.4)
    end

    local v387 = nil

    v100 = function(a388)
        --[[
          line: 1044
          upvalues:
            v387 (ref,  index: 1)
            clampedValue (ref,  index: 2)
            v99 (ref,  index: 3)
            v42 (copy, index: 4)
            setOff (copy, index: 5)
            v212 (ref,  index: 6)
            v214 (ref,  index: 7)
        ]]
        a388.InputBegan:Connect(
            function(a389)
                --[[
                  line: 1045
                  upvalues:
                    v387 (ref, index: 1)
                    clampedValue (ref, index: 2)
                    v99 (ref, index: 3)
                ]]
                local userInputType = a389.UserInputType

                if userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch then
                    v387 = {x = a389.Position.X, off = clampedValue}
                    v99 = false
                end
            end
        )

        a388.InputChanged:Connect(
            function(a391)
                --[[
                  line: 1052
                  upvalues:
                    v42 (copy, index: 1)
                    setOff (copy, index: 2)
                    clampedValue (ref,  index: 3)
                    v212 (ref,  index: 4)
                    v214 (ref,  index: 5)
                ]]
                if a391.UserInputType == Enum.UserInputType.MouseWheel and v42.IsOpen then
                    setOff(math.clamp(math.floor(((clampedValue - (a391.Position.Z * v212)) / v212) + 0.5) * v212, 0, v214()), true, 0.3)
                end
            end
        )
    end

    v100(parent7)

    userInputService.InputChanged:Connect(
        function(input: InputObject)
            --[[
              line: 1059
              upvalues:
                v387 (ref,  index: 1)
                parent7 (copy, index: 2)
                v213 (ref,  index: 3)
                v99 (ref,  index: 4)
                v214 (ref,  index: 5)
                clampedValue (ref,  index: 6)
                udim2FromOffset (copy, index: 7)
                parent8 (copy, index: 8)
                makeIcons (copy, index: 9)
                paintEdges (copy, index: 10)
            ]]
            if const v393 = v387 then
                if input.UserInputType == Enum.UserInputType.MouseMovement
                    or input.UserInputType == Enum.UserInputType.Touch
                then
                    local v394 = parent7.AbsoluteSize.X / math.max(1, v213)
                    local v395 = (input.Position.X - v393.x) / math.max(0.01, v394)

                    if 6 < math.abs(v395) then
                        v99 = true
                    end

                    if v99 then
                        local clampedValue2 = math.clamp(v393.off - v395, 0, v214())
                        clampedValue = clampedValue2
                        parent8.Position = udim2FromOffset(6 - clampedValue2, 6)
                        makeIcons()
                        paintEdges()
                    end
                end
            end
        end
    )

    userInputService.InputEnded:Connect(
        function(input: InputObject)
            --[[
              line: 1074
              upvalues:
                v387 (ref,  index: 1)
                v99 (ref,  index: 2)
                setOff (copy, index: 3)
                clampedValue (ref,  index: 4)
                v212 (ref,  index: 5)
                v214 (ref,  index: 6)
            ]]
            local userInputType = input.UserInputType

            if v387 and (userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch) then
                v387 = nil

                if v99 then
                    setOff(math.clamp(math.floor((clampedValue / v212) + 0.5) * v212, 0, v214()), true, 0.25)
                end
            end
        end
    )

    v119.Activated:Connect(
        function()
            --[[
              line: 1083
              upvalues:
                setOff (copy, index: 1)
                clampedValue (ref,  index: 2)
                v213 (ref,  index: 3)
                v212 (ref,  index: 4)
                v214 (ref,  index: 5)
            ]]
            setOff(math.clamp(math.floor(((clampedValue + (math.max(1, (math.floor((v213 / v212) - 1))) * -1 * v212)) / v212) + 0.5) * v212, 0, v214()), true, 0.4)
        end
    )
    v120.Activated:Connect(
        function()
            --[[
              line: 1086
              upvalues:
                setOff (copy, index: 1)
                clampedValue (ref,  index: 2)
                v213 (ref,  index: 3)
                v212 (ref,  index: 4)
                v214 (ref,  index: 5)
            ]]
            setOff(math.clamp(math.floor(((clampedValue + (math.max(1, (math.floor((v213 / v212) - 1))) * 1 * v212)) / v212) + 0.5) * v212, 0, v214()), true, 0.4)
        end
    )

    local function openFocus()
        --[[
          name: openFocus
          line: 1091
          upvalues:
            season (copy, index: 1)
            levels (copy, index: 2)
            data (copy, index: 3)
        ]]
        local v400 = season.Level()

        for index = v400 + 1, levels do
            local v402 = data.Resolve(data.Reward(index, "premium"))

            if v402 and v402.kind == "skin" then
                return index
            end
        end

        return (math.max(1, v400))
    end

    local function burstAt(a404, startValue, a406)
        --[[
          name: burstAt
          line: 1103
          upvalues:
            parent7 (copy, index: 1)
            parent8 (copy, index: 2)
            ui (copy, index: 3)
            theme (copy, index: 4)
            v122 (copy, index: 5)
            clampedValue2 (ref,  index: 6)
        ]]
        local speed
        local position = a404.button.Position
        local size = a404.button.Size
        local at = Vector2.new(((parent7.Position.X.Offset + parent8.Position.X.Offset) + position.X.Offset) + (size.X.Offset / 2), (parent7.Position.Y.Offset + parent8.Position.Y.Offset) + position.Y.Offset + (size.Y.Offset / 2))
        a404.flash.BackgroundColor3 = startValue
        a404.flash.BackgroundTransparency = 0.45
        local v411 = {BackgroundTransparency = 1}
        ui.Tween(a404.flash, TweenInfo.new(0.55, Enum.EasingStyle.Quad), v411)
        a404.hover.Scale = 1.1
        ui.Tween(a404.hover, theme.Tween.Pop, {Scale = 1})
        local v412 = a406 and 26 or 14
        local v413 = {mode = "point", kind = "sparkle", size = 18, life = 0.8, grav = -40, at = at, jitter = clampedValue2 * 0.2}

        if a406 then
            speed = 380
        else
            speed = 260
        end

        v413.speed = speed
        v413.color = startValue
        v413.white = startValue:Lerp(Color3.new(1, 1, 1), 0.5)
        v122:Burst(v412, v413)
    end

    local function trackColor(a415)
        --[[
          name: trackColor
          line: 1114
          upvalues:
            colors2 (copy, index: 1)
        ]]
        if a415 == "premium" then
            return colors2.Gold
        end

        return colors2.Aurora
    end

    local count = 0

    local function revealNew(a418, a419)
        --[[
          name: revealNew
          line: 1119
          upvalues:
            count (ref,  index: 1)
            v124 (copy, index: 2)
            season (copy, index: 3)
            v42 (copy, index: 4)
            setOff (copy, index: 5)
            v212 (ref,  index: 6)
            v213 (ref,  index: 7)
            v214 (ref,  index: 8)
            burstAt (copy, index: 9)
            colors2 (copy, index: 10)
            a5 (copy, index: 11)
            v4 (copy, index: 12)
        ]]
        count += 1
        local v420 = count
        local v421 = {}

        for _, v423 in v124 do
            if a418 < v423.level then
                if not (v423.level <= a419) then
                    continue
                end

                if season.Claimed(v423.track, v423.level) or season.Claimable(v423.track, v423.level) then
                    table.insert(v421, v423)
                end
            end
        end

        table.sort(
            v421,
            function(left, right)
                --[[
                  line: 1128
                ]]
                if left.level == right.level then
                    return left.track == "free"
                end

                return left.level < right.level
            end
        )

        while 8 < #v421 do
            table.remove(v421, 1)
        end

        if #v421 == 0 then
            return
        end

        task.spawn(
            function()
                --[[
                  line: 1137
                  upvalues:
                    v421 (copy, index: 1)
                    v420 (copy, index: 2)
                    count (ref,  index: 3)
                    v42 (copy, index: 4)
                    setOff (copy, index: 5)
                    v212 (ref,  index: 6)
                    v213 (ref,  index: 7)
                    v214 (ref,  index: 8)
                    burstAt (copy, index: 9)
                    colors2 (copy, index: 10)
                    a5 (copy, index: 11)
                    v4 (copy, index: 12)
                ]]
                task.wait(0.45)

                for v426, v427 in v421 do
                    local v428

                    if v420 ~= count or not v42.IsOpen then
                        return
                    end

                    setOff(math.clamp(math.floor(((((v427.level - 0.5) * v212) - (v213 / 2)) / v212) + 0.5) * v212, 0, v214()), true, 0.5)
                    local taskWait = task.wait

                    if v426 == 1 then
                        v428 = 0.35
                    else
                        v428 = 0.12
                    end

                    taskWait(v428)
                    local v430 = if v427.track == "premium" then colors2.Gold else colors2.Aurora
                    burstAt(v427, v430, (v427.reward and (v427.reward.kind == "skin")))
                    local play = a5.Sounds.Play
                    local v432 = v427.reward and v427.reward.kind == "skin" and "LevelUp" or "Coin"
                    play(v432)
                    v4._select(v427)
                    task.wait(0.22)
                end
            end
        )
    end

    local function premiumSweep()
        --[[
          name: premiumSweep
          line: 1154
          upvalues:
            season (copy, index: 1)
            a5 (copy, index: 2)
            ui2 (copy, index: 3)
            ui (copy, index: 4)
            v42 (copy, index: 5)
            v123 (copy, index: 6)
            burstAt (copy, index: 7)
            colors2 (copy, index: 8)
        ]]
        local endIndex = season.Level()

        task.spawn(
            function()
                --[[
                  line: 1156
                  upvalues:
                    a5 (copy, index: 1)
                    ui2 (copy, index: 2)
                    ui (copy, index: 3)
                    endIndex (copy, index: 4)
                    v42 (copy, index: 5)
                    v123 (copy, index: 6)
                    burstAt (copy, index: 7)
                    colors2 (copy, index: 8)
                ]]
                a5.Sounds.Play("Fanfare")
                ui2.BackgroundTransparency = 0.35
                local v435 = {BackgroundTransparency = 1}
                ui.Tween(ui2, TweenInfo.new(0.6, Enum.EasingStyle.Quad), v435)

                for index = 1, endIndex do
                    if not v42.IsOpen then
                        return
                    elseif const v437 = v123[index] then
                        burstAt(v437.premium, colors2.Gold, index == endIndex)
                    end

                    task.wait(0.05)
                end
            end
        )
    end

    season.Changed:Connect(
        function()
            --[[
              line: 1174
              upvalues:
                v42 (copy, index: 1)
                paint (copy, index: 2)
            ]]
            if v42.IsOpen then
                paint()
            end
        end
    )

    season.PremiumBought:Connect(
        function(a438)
            --[[
              line: 1179
              upvalues:
                season (copy, index: 1)
                a5 (copy, index: 2)
                v42 (copy, index: 3)
                paint (copy, index: 4)
                ui2 (copy, index: 5)
                ui (copy, index: 6)
                v123 (copy, index: 7)
                burstAt (copy, index: 8)
                colors2 (copy, index: 9)
            ]]
            local v439

            if type(a438) == "table" and type(a438.pending) == "number" then
                v439 = a438.pending
            else
                v439 = season.PendingCount()
            end

            local toast = a5.Toast
            local v441 = not (0 < v439) and "PREMIUM PASS UNLOCKED"
                or string.format("PREMIUM PASS UNLOCKED  ·  %d TO CLAIM", v439)
            toast(v441, "success")

            if v42.IsOpen then
                task.delay(
                    0.2,
                    function()
                        --[[
                          line: 1184
                          upvalues:
                            paint (copy, index: 1)
                            season (copy, index: 2)
                            a5 (copy, index: 3)
                            ui2 (copy, index: 4)
                            ui (copy, index: 5)
                            v42 (copy, index: 6)
                            v123 (copy, index: 7)
                            burstAt (copy, index: 8)
                            colors2 (copy, index: 9)
                        ]]
                        paint()
                        local endIndex = season.Level()

                        task.spawn(
                            function()
                                --[[
                                  line: 1156
                                  upvalues:
                                    a5 (copy, index: 1)
                                    ui2 (copy, index: 2)
                                    ui (copy, index: 3)
                                    endIndex (copy, index: 4)
                                    v42 (copy, index: 5)
                                    v123 (copy, index: 6)
                                    burstAt (copy, index: 7)
                                    colors2 (copy, index: 8)
                                ]]
                                a5.Sounds.Play("Fanfare")
                                ui2.BackgroundTransparency = 0.35
                                local v443 = {BackgroundTransparency = 1}
                                ui.Tween(ui2, TweenInfo.new(0.6, Enum.EasingStyle.Quad), v443)

                                for index = 1, endIndex do
                                    if not v42.IsOpen then
                                        return
                                    elseif const v445 = v123[index] then
                                        burstAt(v445.premium, colors2.Gold, index == endIndex)
                                    end

                                    task.wait(0.05)
                                end
                            end
                        )
                    end
                )
            end
        end
    )

    if a5.Skins.Changed then
        a5.Skins.Changed:Connect(
            function()
                --[[
                  line: 1191
                  upvalues:
                    v42 (copy, index: 1)
                    v64 (ref,  index: 2)
                ]]
                if v42.IsOpen then
                    v64()
                end
            end
        )
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 1197
              upvalues:
                v42 (copy, index: 1)
                layout (copy, index: 2)
                paint (copy, index: 3)
                v63 (ref,  index: 4)
                season (copy, index: 5)
                v212 (ref,  index: 6)
                v213 (ref,  index: 7)
                v214 (ref,  index: 8)
                clampedValue (ref,  index: 9)
                udim2FromOffset (copy, index: 10)
                parent8 (copy, index: 11)
                makeIcons (copy, index: 12)
                paintEdges (copy, index: 13)
            ]]
            if v42.IsOpen then
                layout()
                paint()
                local v446 = if v63 then v63.level else season.Level()
                local clampedValue2 = math.clamp(math.floor(((((v446 - 0.5) * v212) - (v213 / 2)) / v212) + 0.5) * v212, 0, v214())
                clampedValue = clampedValue2
                parent8.Position = udim2FromOffset(6 - clampedValue2, 6)
                makeIcons()
                paintEdges()
            end
        end
    )

    ui.Every(
        v42.Holder,
        30,
        function()
            --[[
              line: 1204
              upvalues:
                v42 (copy, index: 1)
                paint (copy, index: 2)
            ]]
            if v42.IsOpen then
                paint()
            end
        end
    )

    ui.Every(
        v42.Holder,
        0.03333333333333333,
        function()
            --[[
              line: 1210
              upvalues:
                v42 (copy, index: 1)
                v161 (copy, index: 2)
                v93 (copy, index: 3)
                v94 (copy, index: 4)
            ]]
            if v42.IsOpen then
                if #v161 ~= 0 or v93.Instance.Visible then
                    local v448 = math.sin(os.clock() * 4) * 0.5 + 0.5

                    for _, v450 in v161 do
                        local claimStroke = v450.claimStroke
                        local claimPulse = v450.claimPulse
                        claimStroke.Transparency = ((1 - v448) * 0.55) + 0.05
                        claimPulse.Scale = (v448 * 0.08) + 1
                    end

                    v94.Scale = (v448 * 0.035) + 1
                end
            end
        end
    )

    a5.MenuManager.Register(
        "Season",
        {
            open = (function(a453)
                --[[
                  name: open
                  line: 1224
                  upvalues:
                    build (copy, index: 1)
                    layout (copy, index: 2)
                    v42 (copy, index: 3)
                    v46 (copy, index: 4)
                    season (copy, index: 5)
                    openFocus (copy, index: 6)
                    levels (copy, index: 7)
                    v63 (ref,  index: 8)
                    v123 (copy, index: 9)
                    v4 (copy, index: 10)
                    paint (copy, index: 11)
                    v212 (ref,  index: 12)
                    v213 (ref,  index: 13)
                    v214 (ref,  index: 14)
                    clampedValue (ref,  index: 15)
                    udim2FromOffset (copy, index: 16)
                    parent8 (copy, index: 17)
                    makeIcons (copy, index: 18)
                    paintEdges (copy, index: 19)
                    revealNew (copy, index: 20)
                    ui (copy, index: 21)
                ]]
                build()
                layout()
                v42:Open()
                v46.Refresh(true)
                local v454 = season.Level()
                local v455 = season.Pending()
                local v456 = openFocus()
                local track = "premium"

                if type(a453) == "table" and type(a453.level) == "number" then
                    v456 = math.clamp(a453.level, 1, levels)
                elseif 0 < #v455 then
                    v456 = v455[1].level
                    track = v455[1].track
                end

                v63 = nil

                if const v458 = v123[v456] then
                    local select = v4._select
                    local v460 = if track == "free" and v458.free then v458.free else v458.premium
                    select(v460)
                end

                paint()
                local clampedValue2 = math.clamp(math.floor(((((v456 - 0.5) * v212) - (v213 / 2)) / v212) + 0.5) * v212, 0, v214())
                clampedValue = clampedValue2
                parent8.Position = udim2FromOffset(6 - clampedValue2, 6)
                makeIcons()
                paintEdges()
                local v462 = season.Seen()

                if v462 < v454 and season.Phase() ~= "soon" then
                    revealNew(v462, v454)
                    season.MarkSeen(v454)
                end

                parent8.Position = udim2FromOffset((6 - clampedValue) + 40, 6)
                ui.Tween(parent8, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {Position = udim2FromOffset(6 - clampedValue, 6)})
            end),
            close = (function(a463)
                --[[
                  name: close
                  line: 1254
                  upvalues:
                    count (ref,  index: 1)
                    v122 (copy, index: 2)
                    v42 (copy, index: 3)
                ]]
                count += 1
                v122:Clear()
                v42:Close(a463)
            end),
            select = (function()
                --[[
                  name: select
                  line: 1259
                  upvalues:
                    action (copy, index: 1)
                    v63 (ref,  index: 2)
                ]]
                if action.Instance.Visible and action.Enabled then
                    return action.Instance
                end

                if v63 then
                    return v63.button
                end

                return nil
            end)
        }
    )

    if runService:IsStudio() and a5.Debug then
        a5.Debug.seasonPass = function(a464, level, a466)
            --[[
              line: 1268
              upvalues:
                a5 (copy, index: 1)
                v212 (ref,  index: 2)
                v213 (ref,  index: 3)
                v214 (ref,  index: 4)
                clampedValue (ref,  index: 5)
                udim2FromOffset (copy, index: 6)
                parent8 (copy, index: 7)
                makeIcons (copy, index: 8)
                paintEdges (copy, index: 9)
                season (copy, index: 10)
                revealNew (copy, index: 11)
                v123 (copy, index: 12)
                v4 (copy, index: 13)
                v42 (copy, index: 14)
                v124 (copy, index: 15)
                clampedValue2 (ref,  index: 16)
                flooredValue (ref,  index: 17)
                v211 (ref,  index: 18)
                v63 (ref,  index: 19)
                name2 (copy, index: 20)
                meta (copy, index: 21)
                ui3 (copy, index: 22)
                action (copy, index: 23)
                v62 (ref,  index: 24)
                v161 (copy, index: 25)
                v93 (copy, index: 26)
            ]]
            local viewports
            local hero

            if a464 == "open" then
                local v469
                local open = a5.MenuManager.Open

                if type(level) ~= "number" then
                    v469 = nil
                else
                    v469 = {level = level}
                end

                open("Season", v469)
            elseif a464 == "close" then
                a5.MenuManager.Close("Season")
            elseif a464 == "scroll" and type(level) == "number" then
                local clampedValue3 = math.clamp(math.floor(((((level - 0.5) * v212) - (v213 / 2)) / v212) + 0.5) * v212, 0, v214())
                clampedValue = clampedValue3
                parent8.Position = udim2FromOffset(6 - clampedValue3, 6)
                makeIcons()
                paintEdges()
            elseif a464 == "buy" then
                season.BuyPremium()
            elseif a464 == "reveal" then
                local v472 = season.Level()
                revealNew(math.max(0, v472 - (tonumber(level) or 3)), v472)
            elseif a464 == "detail" and type(level) == "number" then
                if const v473 = v123[level] then
                    v4._select(v473.premium)
                end
            elseif a464 == "claim" and type(level) == "number" then
                local claim = season.Claim
                local v475 = if a466 ~= "free" and a466 ~= "premium" then nil else a466
                claim(level, v475)
            elseif a464 == "claimall" then
                season.Claim("all")
            end

            local v476 = 0
            viewports = v476

            for _, descendant in v42.Root:GetDescendants() do
                if descendant:IsA("ViewportFrame") then
                    viewports += 1
                end
            end

            local v479 = {open = v42.IsOpen, level = season.Level(), premium = season.Premium(), tiles = #v124, viewports = viewports, tile = string.format("%dx%d / free %dx%d", clampedValue2, flooredValue, clampedValue2, v211), visible = v213 / v212, canvasX = clampedValue, firstColumn = (clampedValue / v212) + 1, window = string.format("%dx%d", v42.Holder.Size.X.Offset, v42.Holder.Size.Y.Offset)}

            if v63 then
                local stringFormat = string.format
                local level2 = v63.level
                local track = v63.track
                local text = name2.Text
                local text2 = meta.Text
                local v485 = ui3.Visible and "COLLECTED" or action.Label.Text
                hero = stringFormat("T%d %s · %s · %s · %s", level2, track, text, text2, v485)
            else
                hero = false
            end

            v479.hero = hero
            v479.buy = if v62 == "buy" then action.Label.Text else false
            v479.pending = season.PendingCount()
            v479.claimTiles = #v161
            v479.claimAll = if v93.Instance.Visible then v93.Label.Text else false

            return v479
        end
    end
end

return v4