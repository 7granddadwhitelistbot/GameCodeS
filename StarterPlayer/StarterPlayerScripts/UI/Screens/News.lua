local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local shared = replicatedStorage:WaitForChild("Shared")
local News = require(shared:WaitForChild("News"))
local Season = require(shared:WaitForChild("Season"))
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local childName = "Skins"
local child = require(shared:WaitForChild(childName))
local HeroText = require(script.Parent.Parent:WaitForChild("HeroText"))
local v11 = {}
local colors = Season.COLORS
local aurora = colors.Aurora
local night = colors.Night
local ice = colors.Ice
local textColor3 = Color3.fromRGB(255, 196, 64)
local color3 = Color3.fromRGB(255, 238, 170)
local color32 = Color3.fromRGB(232, 150, 40)
local color33 = Color3.fromRGB(110, 170, 255)
local v20 = {}

for _, v22 in {"longnight", "hearthfire", "aurora"} do
    if not child.CrateWithdrawn(v22) then
        table.insert(v20, v22)
    end
end

local v23 = {
    {col = 1, title = "SEASON PASS", color = Color3.fromRGB(126, 240, 214), lines = {"Season 1: Long Night. Every match earns season XP: climb 40 tiers of rewards.", "Free and premium tracks: new skins, banners, shards, crate tickets and XP boosts.", "Premium unlocks for 399 Robux, or for 79 crate tickets.", "The Winter Wolf musket waits at tier 40."}},
    {col = 1, title = "NEW CRATES", color = Color3.fromRGB(110, 170, 255), lines = {"Long Night and Hearthfire crates, opened with crate tickets.", "Tickets come from daily and weekly quests, the daily wheel, the pass and a chance after every match.", "Tap a crate to see every skin inside it and its chance.", "A skin you already own pays back crate tickets."}},
    {col = 1, title = "SKINS & KILL EFFECTS", color = Color3.fromRGB(190, 130, 255), lines = {"Mythical skins with their own kill effects: Winter Wolf (a howling frost wolf) and Yule Goat (a burning straw goat).", "Preview any kill effect in the skin locker or on the crate page."}},
    {col = 1, title = "NEW MODE: 2V2", color = Color3.fromRGB(120, 230, 120), lines = {"Play 2v2 alone or with a friend; a bot fills a missing ally.", "Opens together with 1v1."}},
    {col = 2, title = "REWARDS FOR THE BEST", color = Color3.fromRGB(255, 196, 64), lines = {"Every week the top 3 tribes on the Glory board get crate tickets for each member: #1 20, #2 10, #3 5.", "Launch week: every member of the #1 tribe gets 30 tickets.", "Season ranked rewards: a title from Silver, a banner from Diamond, the season badge at Immortal.", "Veterans who played before Season 1 get crate tickets back for the shards they invested."}},
    {col = 2, title = "RANKED", color = Color3.fromRGB(255, 110, 110), lines = {"Ranked reset: trophies above Diamond are lowered for the new season.", "Fair parties: a party with a 1,000+ trophy gap plays unranked; with a 400+ gap the lower members win fewer trophies."}},
    {col = 2, title = "WEAPONS & ITEMS", color = Color3.fromRGB(255, 160, 80), lines = {"New models: Diamond Dagger, Battle Axe, Shield, Throwing Knives, Chakram, Bear Trap, Fire Bomb, Smoke Bomb.", "New healing items: Apple, Golden Apple, Healing Flask, Healing Herbs, Healing Tonic, Bandage.", "Brighter Diamond armor."}},
    {col = 2, title = "LOBBY & MORE", color = Color3.fromRGB(200, 220, 240), lines = {"A winter lobby: snow, the aurora sky and the Long Night light.", "Match history: your last 20 matches with everyone's stats; report cheaters from there.", "The Player Card is back on the Profile screen.", "Fixes: the low-health heartbeat no longer sticks after a round; the lobby fits on phones again."}}
}

local function geoFor(compact, a26)
    --[[
      name: geoFor
      line: 165
    ]]
    if compact then
        return {foot = 64, W = 1240, heroW = 1240, heroH = 320, tileW = 612, tileH = 236, gap = 16, phone = true, pad = 24, emblem = 76, season = 48, night = 18, title = 70, tier = 36, bar = 24, btnH = 58, btnW = 420, nextS = 74, tTitle = 36, tInfo = 26, tBtnH = 54, tPad = 20, headH = math.max(a26, 80)}
    end

    return {foot = 68, W = 1500, heroW = 960, heroH = 640, tileW = 520, tileH = 310, gap = 20, phone = false, pad = 40, emblem = 96, season = 64, night = 24, title = 120, tier = 64, bar = 36, btnH = 80, btnW = 420, nextS = 120, tTitle = 44, tInfo = 30, tBtnH = 60, tPad = 26, headH = math.max(a26, 110)}
end

function v11.Init(a27)
    --[[
      name: Init
      line: 172
      upvalues:
        players (copy, index: 1)
        HeroText (copy, index: 2)
        child (copy, index: 3)
        aurora (copy, index: 4)
        night (copy, index: 5)
        color3 (copy, index: 6)
        color32 (copy, index: 7)
        textColor3 (copy, index: 8)
        v23 (copy, index: 9)
        Season (copy, index: 10)
        color33 (copy, index: 11)
        v20 (copy, index: 12)
        SkinArt (copy, index: 13)
        ice (copy, index: 14)
        geoFor (copy, index: 15)
        News (copy, index: 16)
        runService (copy, index: 17)
    ]]
    local ui = a27.UI
    local theme = a27.Theme
    local state = a27.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local assets = ui.Assets
    local menuManager = a27.MenuManager
    local wallet = a27.Wallet
    local weaponIcon = a27.WeaponIcon
    local localPlayer = players.LocalPlayer
    local udim2FromOffset = UDim2.fromOffset
    local v39 = nil
    local v40 = false
    local v41 = nil
    local veteran = 0
    local v43 = false
    local count = 0
    local timestamp = 0
    local renderSteppedConnection = nil

    local function close()
        --[[
          name: close
          line: 191
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("News")
    end

    local function go(key: string)
        --[[
          name: go
          line: 194
          upvalues:
            menuManager (copy, index: 1)
        ]]
        if key == "pass" then
            menuManager.Open("Season")
            return
        end

        if key == "crates" then
            menuManager.Open("Shop", {tab = "crates"})
            return
        end

        menuManager.Open("Quests")
    end

    local function label(parent, name: string, text, textSize: number, fontFace, textColor3, options)
        --[[
          name: label
          line: 205
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
        ]]
        local v58 = options or {}
        local newUi = ui.new
        local v60 = {Name = name, AutoLocalize = v58.AutoLocalize ~= false, AutomaticSize = v58.AutomaticSize}
        local v61 = v58.Size or UDim2.new(1, 0, 0, textSize + 6)
        v60.Size = v61
        v60.Position = v58.Position
        v60.AnchorPoint = v58.AnchorPoint
        v60.Text = text
        v60.FontFace = fontFace
        v60.TextSize = textSize
        v60.TextColor3 = textColor3
        v60.TextXAlignment = v58.X or Enum.TextXAlignment.Left
        v60.LayoutOrder = v58.LayoutOrder or 0
        v60.ZIndex = v58.ZIndex or 6
        v60.Parent = parent
        local parent2 = newUi("TextLabel", v60)
        local textStroke = ui.TextStroke
        local void = colors.Void
        local v65 = not (40 <= textSize) and 1.5 or 2.5
        textStroke(void, v65, 0.4).Parent = parent2

        return parent2
    end

    local function shine(parent, a68: number, zIndex: number)
        --[[
          name: shine
          line: 227
          upvalues:
            ui (copy, index: 1)
            HeroText (copy, index: 2)
        ]]
        local parent2 = ui.new("Frame", {Name = "Shine", BackgroundTransparency = 0, Size = UDim2.fromScale(1, 1), BackgroundColor3 = HeroText.LIGHT, ZIndex = zIndex, Parent = parent})
        local v71 = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 20, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 1), NumberSequenceKeypoint.new(0.5, a68), NumberSequenceKeypoint.new(0.6, 1), NumberSequenceKeypoint.new(1, 1)}))
        v71.Offset = Vector2.new(-1.3, 0)
        v71.Parent = parent2
        return v71
    end

    local function fitStack(a73)
        --[[
          name: fitStack
          line: 242
          upvalues:
            a27 (copy, index: 1)
        ]]
        if a27.Loc.Lang() ~= "en" then
            for _, layer in a73.layers do
                a27.Loc.Fit(layer)
            end
        end
    end

    local function cardIn(parent, name: string, a79, a80: number)
        --[[
          name: cardIn
          line: 250
          upvalues:
            ui (copy, index: 1)
        ]]
        local parent2 = ui.new("Frame", {Name = name, Parent = parent})
        local parent3 = ui.new("TextButton", {Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), Text = "", AutoButtonColor = false, Selectable = false, ClipsDescendants = true, (ui.Corner(a80)), Parent = parent2})
        ui.Stroke(a79, 2, 0.4).Parent = parent3

        return parent2, parent3
    end

    local function drawReward(parent, a85)
        --[[
          name: drawReward
          line: 259
          upvalues:
            child (copy, index: 1)
            wallet (copy, index: 2)
            weaponIcon (copy, index: 3)
            ui (copy, index: 4)
            assets (copy, index: 5)
        ]]
        for _, child2 in parent:GetChildren() do
            if child2.Name == "Art" then
                child2:Destroy()
            end
        end

        if type(a85) == "table" and a85.kind == "skin" and not child.Get(a85.id) and a85.fallback then
            a85 = a85.fallback
        end

        if type(a85) ~= "table" then
            return
        end

        if a85.kind == "fangs" or a85.kind == "tickets" or a85.kind == "shards" then
            if wallet then
                wallet.Icon(a85.kind, 80, {Name = "Art", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent}).Size = UDim2.fromScale(0.74, 0.74)
                return
            end
        end

        if a85.kind == "skin" then
            if weaponIcon then
                local v88 = child.Get(a85.id)
                local ui2 = ui.new("Frame", {Name = "Art", Rotation = -20, ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.92, 0.92), Parent = parent})

                if v88 then
                    pcall(weaponIcon.Set, ui2, v88.weapon, {outline = false, glow = false, skin = a85.id})
                    return
                end

                return
            end
        end

        ui.Image((assets.Icons.SeasonEmblem or ""), {Name = "Art", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.8, 0.8), ScaleType = Enum.ScaleType.Fit, Parent = parent})
    end

    local function buildHero(ui2)
        --[[
          name: buildHero
          line: 286
          upvalues:
            cardIn (copy, index: 1)
            aurora (copy, index: 2)
            ui (copy, index: 3)
            night (copy, index: 4)
            colors (copy, index: 5)
            assets (copy, index: 6)
            HeroText (copy, index: 7)
            weaponIcon (copy, index: 8)
            a27 (copy, index: 9)
            color3 (copy, index: 10)
            color32 (copy, index: 11)
            fitStack (copy, index: 12)
            label (copy, index: 13)
            fonts (copy, index: 14)
            udim2FromOffset (copy, index: 15)
            textColor3 (copy, index: 16)
            theme (copy, index: 17)
            menuManager (copy, index: 18)
            shine (copy, index: 19)
        ]]
        local v92 = {}
        local slot, v94 = cardIn(ui2, "Pass", aurora, 24)
        v92.slot = slot
        v92.card = v94
        v94.Selectable = true
        ui.Gradient(night:Lerp(aurora, 0.2), night:Lerp(colors.Void, 0.4), 115).Parent = v94
        v92.art = ui.new("Frame", {Name = "Art", ZIndex = 2, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromScale(0.5, 1), Parent = v94})
        v92.rays = ui.Image(assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.74, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.7, 1.7), SizeConstraint = Enum.SizeConstraint.RelativeYY, ImageColor3 = aurora, Parent = v92.art})
        v92.artGlow = ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.3, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.15, 1.15), SizeConstraint = Enum.SizeConstraint.RelativeYY, ImageColor3 = HeroText.Cap(aurora), Parent = v92.art})
        local gun = ui.new("Frame", {Name = "Wolf", ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v92.art})
        v92.gun = gun

        if weaponIcon then
            pcall(weaponIcon.Set, gun, "musket", {skin = "musket_winter_wolf", outline = false, glow = false, spin = true})
        end

        v92.titleBox = ui.new("Frame", {Name = "Title", ZIndex = 6, Parent = v94})
        v92.title = HeroText.Stack(v92.titleBox, a27.Loc.T("SEASON PASS"), 120, color3, color32, {ZIndex = 6, X = Enum.TextXAlignment.Left})
        fitStack(v92.title)
        local ui3 = ui.new("Frame", {Name = "Col", AnchorPoint = Vector2.new(0, 1), ZIndex = 6, (ui.List(Enum.FillDirection.Vertical, 14, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Bottom)), Parent = v94})
        v92.col = ui3
        local ui4 = ui.new("Frame", {Name = "TierRow", LayoutOrder = 1, ZIndex = 6, Parent = ui3})
        v92.tierRow = ui4
        local ui5 = ui.new("Frame", {Name = "Tier", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromScale(1, 1), ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui4})
        v92.tier = label(ui5, "Tier", "TIER 1", 54, fonts.Display, colors.Text, {AutoLocalize = false, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 60)})
        v92.tierMax = label(ui5, "Max", "/ 40", 34, fonts.Display, colors.TextDim, {AutoLocalize = false, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 40)})
        v92.next = ui.new("Frame", {Name = "Next", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, ZIndex = 7, (ui.Corner(16)), Parent = ui4})
        v92.nextStroke = ui.Stroke(textColor3, 2, 0.3)
        v92.nextStroke.Parent = v92.next
        v92.nextCap = ui.Pill("NEXT", textColor3, {Name = "Cap", Height = 22, TextSize = 13, Transparency = 0, PadX = 10, ZIndex = 9, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0), TextColor = colors.TextDark, Parent = v92.next})
        local ui6 = ui.new("Frame", {Name = "Bar", BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, LayoutOrder = 2, ZIndex = 6, ClipsDescendants = true, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
        ui.Stroke(aurora, 1.5, 0.55).Parent = ui6
        v92.bar = ui6
        v92.fill = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, ZIndex = 7, (ui.Corner(theme.Radius.Pill)), Parent = ui6})
        ui.Gradient(HeroText.Cap(aurora:Lerp(Color3.new(1, 1, 1), 0.3)), aurora:Lerp(night, 0.25), 0).Parent = v92.fill
        v92.xp = label(ui6, "Xp", "", 20, fonts.Heavy, colors.Text, {AutoLocalize = false, ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), X = Enum.TextXAlignment.Center})
        local ui7 = ui.new("Frame", {Name = "ButtonBox", LayoutOrder = 3, ZIndex = 6, Parent = ui3})
        v92.btnBox = ui7
        v92.btn = ui.Button({Name = "Main", Text = "VIEW PASS  ›", TextSize = 26, Style = "Primary", Size = UDim2.fromScale(1, 1), Parent = ui7})

        v92.btn.Activated:Connect(
            function()
                --[[
                  line: 331
                  upvalues:
                    a27 (copy, index: 1)
                    menuManager (copy, index: 2)
                ]]
                local season = a27.Season

                if season and season.PendingCount and 0 < season.PendingCount() then
                    menuManager.Open("Season")
                    return
                end

                if not season or season.Premium() or season.Phase() ~= "live" then
                    menuManager.Open("Season")
                elseif not season.PremiumPending() then
                    season.BuyPremium()
                end
            end
        )

        v94.Activated:Connect(
            function()
                --[[
                  line: 343
                  upvalues:
                    a27 (copy, index: 1)
                    menuManager (copy, index: 2)
                ]]
                a27.Sounds.Play("Click")
                menuManager.Open("Season")
            end
        )

        v92.shine = shine(v94, 0.82, 9)

        return v92
    end

    local function buildTile(key: string, a104: string, startValue: Color3, color3: Color3, color32: Color3, text: string)
        --[[
          name: buildTile
          line: 351
          upvalues:
            cardIn (copy, index: 1)
            v39 (ref,  index: 2)
            ui (copy, index: 3)
            colors (copy, index: 4)
            assets (copy, index: 5)
            HeroText (copy, index: 6)
            a27 (copy, index: 7)
            fitStack (copy, index: 8)
            go (copy, index: 9)
        ]]
        local v109 = {key = key}
        local slot, v111 = cardIn(v39.holder, "Tile_" .. key, startValue, 20)
        v109.slot = slot
        v109.card = v111
        local v112 = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 115)
        v112.Color = ColorSequence.new(startValue:Lerp(colors.Panel, 0.72), colors.Panel:Lerp(colors.Void, 0.3))
        v112.Parent = v111
        v109.art = ui.new("Frame", {Name = "Art", ZIndex = 3, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromScale(0.56, 1), Parent = v111})
        ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.55, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.1, 1.1), SizeConstraint = Enum.SizeConstraint.RelativeYY, ImageColor3 = HeroText.Cap(startValue), Parent = v109.art})
        v109.titleBox = ui.new("Frame", {Name = "Title", ZIndex = 6, Parent = v111})
        v109.title = HeroText.Stack(v109.titleBox, a27.Loc.T(a104), 44, color3, color32, {ZIndex = 6, X = Enum.TextXAlignment.Left})
        fitStack(v109.title)
        v109.col = ui.new("Frame", {Name = "Col", AnchorPoint = Vector2.new(0, 1), ZIndex = 6, (ui.List(Enum.FillDirection.Vertical, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Bottom)), Parent = v111})
        v109.btnBox = ui.new("Frame", {Name = "ButtonBox", LayoutOrder = 9, ZIndex = 6, Parent = v109.col})
        v109.btn = ui.Button({Name = "Go", TextSize = 22, Style = "Dark", Text = text, Size = UDim2.fromScale(1, 1), Parent = v109.btnBox})
        v109.btn.Activated:Connect(
            function()
                --[[
                  line: 366
                  upvalues:
                    go (copy, index: 1)
                    key (copy, index: 2)
                ]]
                go(key)
            end
        )

        v111.Activated:Connect(
            function()
                --[[
                  line: 369
                  upvalues:
                    a27 (copy, index: 1)
                    go (copy, index: 2)
                    key (copy, index: 3)
                ]]
                a27.Sounds.Play("Click")
                go(key)
            end
        )

        return v109
    end

    local function infoRow(a114, name: string, a116: string?, layoutOrder: number, display)
        --[[
          name: infoRow
          line: 376
          upvalues:
            ui (copy, index: 1)
            wallet (copy, index: 2)
            label (copy, index: 3)
            colors (copy, index: 4)
            udim2FromOffset (copy, index: 5)
        ]]
        local parent = ui.new("Frame", {Name = name, LayoutOrder = layoutOrder, ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = a114.col})

        if a116 and wallet then
            local v120 = wallet.Icon(a116, 36, {Name = "Icon", LayoutOrder = 1, ZIndex = 7, Parent = parent})
            a114[name .. "Icon"] = v120
        end

        local v121 = label(parent, "Text", "", 30, display, colors.Text, {AutoLocalize = false, LayoutOrder = 2, ZIndex = 7, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 36)})
        a114[name .. "Row"] = parent

        return v121
    end

    local function makeClose()
        --[[
          name: makeClose
          line: 387
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            v39 (ref,  index: 4)
            close (copy, index: 5)
        ]]
        local v123 = ui.WindowCloseSize()
        return ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = udim2FromOffset(v123, v123), Color = colors.Raised, HoverColor = colors.Danger, Parent = v39.header, OnClick = close})
    end

    local v124 = nil

    local function showNotes(visible: boolean)
        --[[
          name: showNotes
          line: 395
          upvalues:
            v39 (ref,  index: 1)
            ui (copy, index: 2)
            a27 (copy, index: 3)
        ]]
        if not v39 or not v39.notes then
            return
        end

        v39.notes.Visible = visible
        v39.holder.Visible = not visible

        if visible then
            v39.notesScroll.CanvasPosition = Vector2.zero
            v39.notesCard.Position = UDim2.fromOffset(0, v39.notesCard.Position.Y.Offset + 30)
            ui.Tween(v39.notesCard, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.fromOffset(0, v39.notesCard.Position.Y.Offset - 30)})
            a27.Sounds.Play("Open")

            return
        end

        a27.Sounds.Play("Click")
    end

    local function buildNotes(parent)
        --[[
          name: buildNotes
          line: 410
          upvalues:
            ui (copy, index: 1)
            v39 (ref,  index: 2)
            label (copy, index: 3)
            fonts (copy, index: 4)
            HeroText (copy, index: 5)
            aurora (copy, index: 6)
            a27 (copy, index: 7)
            colors (copy, index: 8)
            v23 (copy, index: 9)
            udim2FromOffset (copy, index: 10)
        ]]
        local ui2 = ui.new("Frame", {Name = "Changes", Visible = false, Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent})
        v39.notes = ui2
        v39.notesFit = ui.GetScaleObj(ui2, "FitScale")
        local ui3 = ui.new("Frame", {Name = "Header", Parent = ui2})
        v39.notesHead = ui3
        local options = {ZIndex = 3}
        v39.notesTitle = label(ui3, "Title", "WHAT'S NEW", 64, fonts.Display, Color3.fromRGB(232, 240, 244), options)
        v39.notesTitle.TextXAlignment = Enum.TextXAlignment.Left
        local options2 = {AutoLocalize = false, ZIndex = 3}
        v39.notesSub = label(ui3, "Sub", HeroText.Track("SEASON 1 · LONG NIGHT"), 22, fonts.Heavy, HeroText.Cap(aurora), options2)
        v39.notesSub.TextXAlignment = Enum.TextXAlignment.Left
        v39.notesBack = ui.Button({Name = "Back", Text = "‹  BACK", TextSize = 22, Style = "Dark", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Parent = ui3})

        v39.notesBack.Activated:Connect(
            function()
                --[[
                  line: 421
                  upvalues:
                    v39 (ref,  index: 1)
                    a27 (copy, index: 2)
                ]]
                if v39 and v39.notes then
                    v39.notes.Visible = false
                    v39.holder.Visible = true
                    a27.Sounds.Play("Click")
                end
            end
        )

        local ui4 = ui.new("Frame", {Name = "Card", BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.08, (ui.Corner(24)), Parent = ui2})
        ui.Stroke(aurora, 2, 0.4).Parent = ui4
        v39.notesCard = ui4
        local ui5 = ui.new("ScrollingFrame", {Name = "List", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 8, ScrollBarImageColor3 = aurora, ScrollBarImageTransparency = 0.3, Selectable = true, (ui.Padding(26, 34, 30, 34)), Parent = ui4})
        v39.notesScroll = ui5
        local parent2 = ui.new("Frame", {Name = "Columns", Size = UDim2.fromScale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = ui5})
        v39.notesList = ui.List(Enum.FillDirection.Horizontal, 40, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top)
        v39.notesList.Parent = parent2
        v39.notesCols = {}
        v39.notesText = {}
        v39.notesHeads = {}

        for v136 = 1, 2 do
            local ui6 = ui.new("Frame", {Name = "Column" .. v136, AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = v136, (ui.List(Enum.FillDirection.Vertical, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top)), Parent = parent2})
            v39.notesCols[v136] = ui6
        end

        local v138 = 0
        local v139 = v138

        for v140, v141 in v23 do
            local parent3 = v39.notesCols[v141.col]
            local layoutOrder = v139 + 1
            local parent4 = ui.new("Frame", {Name = "Head" .. v140, Size = UDim2.new(1, 0, 0, 52), LayoutOrder = layoutOrder, Parent = parent3})
            ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -8), Size = udim2FromOffset(6, 30), BackgroundColor3 = v141.color, (ui.Corner(3)), Parent = parent4})
            local v145 = label(parent4, "Text", v141.title, 32, fonts.Display, v141.color, {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 18, 1, -4), Size = UDim2.new(1, -18, 0, 38)})
            v145.TextXAlignment = Enum.TextXAlignment.Left
            table.insert(v39.notesHeads, v145)

            for v146, line in v141.lines do
                layoutOrder += 1
                local parent5 = ui.new("Frame", {Name = "Line" .. v140 .. "_" .. v146, Size = UDim2.fromScale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = layoutOrder, Parent = parent3})
                ui.new("Frame", {Name = "Dot", Position = udim2FromOffset(4, 10), Size = udim2FromOffset(8, 8), BackgroundColor3 = v141.color, (ui.Corner(4)), Parent = parent5})
                local v149 = label(parent5, "Text", line, 23, fonts.SemiBold, colors.Text, {Position = udim2FromOffset(22, 0), Size = UDim2.new(1, -22, 0, 0), AutomaticSize = Enum.AutomaticSize.Y})
                v149.TextWrapped = true
                v149.TextXAlignment = Enum.TextXAlignment.Left
                v149.TextYAlignment = Enum.TextYAlignment.Top
                v149.LineHeight = 1.1
                table.insert(v39.notesText, v149)
            end

            local layoutOrder2 = layoutOrder + 1
            ui.new("Frame", {Name = "Gap" .. v140, Size = UDim2.new(1, 0, 0, 14), LayoutOrder = layoutOrder2, Parent = parent3})
            v139 = layoutOrder2
        end
    end

    local function build()
        --[[
          name: build
          line: 477
          upvalues:
            v39 (ref,  index: 1)
            ui (copy, index: 2)
            a27 (copy, index: 3)
            night (copy, index: 4)
            colors (copy, index: 5)
            assets (copy, index: 6)
            aurora (copy, index: 7)
            makeClose (copy, index: 8)
            v124 (ref,  index: 9)
            HeroText (copy, index: 10)
            Season (copy, index: 11)
            fitStack (copy, index: 12)
            label (copy, index: 13)
            fonts (copy, index: 14)
            udim2FromOffset (copy, index: 15)
            theme (copy, index: 16)
            textColor3 (copy, index: 17)
            wallet (copy, index: 18)
            buildHero (copy, index: 19)
            buildTile (copy, index: 20)
            color33 (copy, index: 21)
            v20 (copy, index: 22)
            SkinArt (copy, index: 23)
            shine (copy, index: 24)
            infoRow (copy, index: 25)
            color3 (copy, index: 26)
            color32 (copy, index: 27)
            menuManager (copy, index: 28)
            showNotes (copy, index: 29)
            buildNotes (copy, index: 30)
            ice (copy, index: 31)
        ]]
        if v39 then
            return
        end

        v39 = {}
        local newUi = ui.new
        local v153 = {Name = "SeasonHubBack", Visible = false, ZIndex = 1, Size = UDim2.fromScale(1, 1), Parent = ui.BackdropCanvas
            or a27.Canvas.Menus}
        local ui2 = newUi("Frame", v153)
        v39.back = ui2
        ui.new("TextButton", {Name = "Block", Text = "", AutoButtonColor = false, Modal = true, Selectable = false, ZIndex = 1, Size = UDim2.fromScale(1, 1), Parent = ui2})
        v39.fill = ui.new("Frame", {Name = "Fill", BackgroundTransparency = 0, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), Parent = ui2})
        ui.Gradient(night:Lerp(colors.Void, 0.15), colors.Void, 90).Parent = v39.fill
        v39.art = ui.Image((assets.Icons.PlayerBannerLongNight or ""), {Name = "Art", ImageTransparency = 0.25, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.11, 1.06), ScaleType = Enum.ScaleType.Crop, Parent = ui2})
        ui.new("Frame", {Name = "Shade", BackgroundTransparency = 0.5, ZIndex = 3, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = ui2})
        v39.glow = ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.82, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.35, 0.45), Size = UDim2.fromScale(1.2, 1.2), SizeConstraint = Enum.SizeConstraint.RelativeYY, ImageColor3 = aurora, Parent = ui2})
        ui.Image((assets.Fx.Vignette or ""), {Name = "Vignette", ImageTransparency = 0.15, ZIndex = 5, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = colors.Void, Parent = ui2})
        local ui3 = ui.new("Frame", {Name = "News", Visible = false, Size = UDim2.fromScale(1, 1), Parent = a27.Canvas.Menus})
        v39.root = ui3
        local ui4 = ui.new("Frame", {Name = "Holder", Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui3})
        v39.holder = ui4
        v39.fit = ui.GetScaleObj(ui4, "FitScale")
        v39.header = ui.new("Frame", {Name = "Header", Parent = ui4})
        v39.close = makeClose()

        ui.TouchChanged:Connect(
            function()
                --[[
                  line: 501
                  upvalues:
                    v39 (ref,  index: 1)
                    makeClose (copy, index: 2)
                    v124 (ref,  index: 3)
                ]]
                if v39.close then
                    v39.close:Destroy()
                end

                v39.close = makeClose()
                v124()
            end
        )

        local ui5 = ui.new("Frame", {Name = "Brand", Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X, (ui.List(Enum.FillDirection.Horizontal, 18, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v39.header})
        local ui6 = ui.new("Frame", {Name = "Emblem", LayoutOrder = 1, Parent = ui5})
        local glow = ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.7, 1.7), ImageColor3 = aurora, Parent = ui6})
        ui.Image(assets.Icons.SeasonEmblem, {Name = "Art", ZIndex = 2, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = ui6})
        local ui7 = ui.new("Frame", {Name = "Name", LayoutOrder = 2, Parent = ui5})
        local seasonBox = ui.new("Frame", {Name = "Season", Size = UDim2.fromScale(1, 0), Parent = ui7})
        local season = HeroText.Stack(seasonBox, a27.Loc.T("SEASON " .. tostring(Season.CURRENT.number or 1)), 64, Color3.fromRGB(232, 240, 244), Color3.fromRGB(138, 160, 190), {ZIndex = 3, X = Enum.TextXAlignment.Left})
        fitStack(season)
        local options = {AutoLocalize = false, ZIndex = 3}
        local night2 = label(ui7, "Night", HeroText.Track("LONG NIGHT"), 24, fonts.Heavy, HeroText.Cap(aurora), options)
        night2.TextXAlignment = Enum.TextXAlignment.Left
        local ui8 = ui.new("Frame", {Name = "Meta", LayoutOrder = 3, Size = udim2FromOffset(260, 0), Parent = ui5})
        local ui9 = ui.new("Frame", {Name = "NewSeason", Size = udim2FromOffset(0, 40), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = night, BackgroundTransparency = 0.15, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 18, 0, 18)), Parent = ui8})
        local badgeStroke = ui.Stroke(aurora, 2, 0.1)
        badgeStroke.Parent = ui9
        local badgeGlow = ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 60, 2.2, 0), ImageColor3 = aurora, Parent = ui9})
        local badgeText = label(ui9, "Text", "NEW SEASON", 20, fonts.Display, HeroText.Cap(Color3.fromRGB(226, 238, 240)), {ZIndex = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1)})
        local v170 = "ENDS IN " .. string.upper(Season.TimeLeftText(Season.TimeLeft()))
        pcall(
            function()
                --[[
                  line: 537
                  upvalues:
                    v170 (ref,  index: 1)
                    Season (copy, index: 2)
                ]]
                v170 = "ENDS " .. string.upper(DateTime.fromUnixTimestamp(Season.EndsAt()):FormatUniversalTime("MMM D", "en-us"))
            end
        )

        if a27.Loc.Lang() ~= "en" then
            v170 = a27.Loc.T("ENDS IN") .. " " .. a27.Loc.T(string.upper(Season.TimeLeftText(Season.TimeLeft())))
        end

        local ends = label(ui8, "Ends", v170, 20, fonts.Heavy, colors.TextMuted, {AutoLocalize = false, ZIndex = 3})
        ends.TextXAlignment = Enum.TextXAlignment.Left
        v39.brand = {frame = ui5, emblem = ui6, glow = glow, name = ui7, seasonBox = seasonBox, season = season, night = night2, meta = ui8, badge = ui9, badgeStroke = badgeStroke, badgeGlow = badgeGlow, badgeText = badgeText, ends = ends}
        local ui10 = ui.new(
            "Frame",
            {Name = "Veteran", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -90, 0.5, 0), Size = udim2FromOffset(0, 44), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, Visible = false, ui.Corner(theme.Radius.Pill), ui.Stroke(textColor3, 1.5, 0.3), ui.Padding(0, 18, 0, 16), (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v39.header}
        )
        v39.vet = ui10
        ui.new("TextLabel", {Name = "Head", Text = "VETERAN BONUS", TextSize = 18, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = textColor3, Parent = ui10})

        if wallet then
            wallet.Icon("tickets", 26, {LayoutOrder = 2, Parent = ui10})
        end

        local v173 = v39
        local newUi2 = ui.new
        local v175 = {Name = "Amount", AutoLocalize = false, Text = "+0", TextSize = 22, LayoutOrder = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, TextColor3 = if wallet then wallet.COLORS.tickets else colors.Text}
        v175.Parent = ui10
        v173.vetAmount = newUi2("TextLabel", v175)
        v39.setVet = ui.CountUp(
            v39.vetAmount,
            function(a176)
                --[[
                  line: 570
                  upvalues:
                    ui (copy, index: 1)
                ]]
                return "+" .. ui.FormatNumber(a176)
            end,
            1.1
        )
        v39.hero = buildHero(ui4)
        local crates = buildTile("crates", "CRATES", color33, Color3.fromRGB(226, 238, 240), color33, "OPEN  ›")
        crates.crates = {}

        for crateKey, v179 in v20 do
            local result
            local success, result2 = pcall(
                function()
                    --[[
                      line: 580
                      upvalues:
                        a27 (copy, index: 1)
                        v179 (copy, index: 2)
                    ]]
                    return a27.Skins.Data.Crate(v179)
                end
            )
            local success2, result3 = pcall(
                function()
                    --[[
                      line: 583
                      upvalues:
                        a27 (copy, index: 1)
                        v179 (copy, index: 2)
                    ]]
                    return a27.Skins.CrateLook(v179)
                end
            )
            local crate = SkinArt.Crate
            local v186 = {Size = 150, Glow = true}

            if success then
                result = result2
            else
                result = nil
            end

            v186.Crate = result
            local v187

            if success2 and type(result3) == "table" then
                v187 = result3.accent
                v186.Accent = v187
                v186.AnchorPoint = Vector2.new(0.5, 0.5)
                v186.Position = UDim2.fromScale(((#v20 ~= 1 and (crateKey ~= 1 and 0.76 or 0.46)) or 0.6), 0.55)
                v186.ZIndex = 4 + crateKey
                v186.Parent = crates.art
                local v188 = crate(v186)
                v188.Frame.Size = UDim2.fromScale(0.54, 0.54)
                v188.Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
                crates.crates[crateKey] = {frame = v188.Frame, x = v188.Frame.Position.X.Scale}
            else
                v187 = color33
                v186.Accent = v187
                v186.AnchorPoint = Vector2.new(0.5, 0.5)
                v186.Position = UDim2.fromScale(((#v20 ~= 1 and (crateKey ~= 1 and 0.76 or 0.46)) or 0.6), 0.55)
                v186.ZIndex = 4 + crateKey
                v186.Parent = crates.art
                local v188 = crate(v186)
                v188.Frame.Size = UDim2.fromScale(0.54, 0.54)
                v188.Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
                crates.crates[crateKey] = {frame = v188.Frame, x = v188.Frame.Position.X.Scale}
            end
        end

        crates.shine = shine(crates.art, 0.7, 9)
        crates.tickets = infoRow(crates, "Tickets", "tickets", 1, fonts.Display)
        v39.crates = crates
        local quests = buildTile("quests", "DAILY QUESTS", textColor3, color3, color32, "QUESTS  ›")

        if (assets.Icons.QuestScroll or "") ~= "" then
            quests.scroll = ui.Image(assets.Icons.QuestScroll, {Name = "Scroll", Rotation = 8, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.55, 0.55), Size = UDim2.fromScale(0.82, 0.82), SizeConstraint = Enum.SizeConstraint.RelativeYY, ScaleType = Enum.ScaleType.Fit, Parent = quests.art})
        end

        quests.count = infoRow(quests, "Count", nil, 1, fonts.Display)
        quests.count.RichText = true
        quests.tickets = infoRow(quests, "Tickets", "tickets", 2, fonts.Display)
        quests.ready = if wallet then wallet.ReadyBadge("1 CRATE READY", {Name = "CrateReady", Height = 34, TextSize = 17, PadX = 14, ZIndex = 8, AnchorPoint = Vector2.new(1, 1), Parent = quests.card}) else nil
        v39.quests = quests
        v39.foot = ui.new("Frame", {Name = "Footer", (ui.List(Enum.FillDirection.Horizontal, 16, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui4})
        v39.trailerBtn = ui.Button({Name = "Trailer", Text = "WATCH TRAILER", TextSize = 22, Style = "Dark", LayoutOrder = 1, Parent = v39.foot})

        v39.trailerBtn.Activated:Connect(
            function()
                --[[
                  line: 621
                  upvalues:
                    menuManager (copy, index: 1)
                ]]
                if menuManager.Has("Trailer") then
                    menuManager.Open("Trailer")
                end
            end
        )

        v39.notesBtn = ui.Button({Name = "Changes", Text = "ALL CHANGES  ›", TextSize = 22, Style = "Dark", LayoutOrder = 2, Parent = v39.foot})
        v39.notesBtn.Activated:Connect(
            function()
                --[[
                  line: 627
                  upvalues:
                    showNotes (copy, index: 1)
                ]]
                showNotes(true)
            end
        )
        buildNotes(ui3)
        v39.snowLayer = ui.new("Frame", {Name = "Snow", ZIndex = 40, Size = UDim2.fromScale(1, 1), Parent = ui3})
        v39.snow = {}

        for index = 1, 26 do
            local snow = v39.snow
            local image = ui.Image
            local v193 = if index % 3 == 0 then assets.Fx.Sparkle else assets.Icons.Glow
            local v194 = {ImageTransparency = 1, ZIndex = 40, Name = "Flake" .. index, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(8, 8), ImageColor3 = if index % 2 == 0 then ice else aurora}
            v194.Parent = v39.snowLayer
            snow[index] = image(v193, v194)
        end

        v124()
    end

    v124 = function()
        --[[
          line: 642
          upvalues:
            v39 (ref,  index: 1)
            ui (copy, index: 2)
            geoFor (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            veteran (ref,  index: 5)
        ]]
        local v195
        local textSize
        local v197
        local v198

        if not v39 then
            return
        end

        local v199 = ui.WindowCloseSize()
        local g = geoFor(ui.Compact, v199)
        v39.G = g
        local v201 = if g.phone then g.heroH + g.gap + g.tileH else g.heroH
        local v202 = ((g.headH + g.gap) + v201) + g.gap + g.foot
        v39.holder.Size = udim2FromOffset(g.W, v202)
        local v203 = ui.CanvasSize()
        local v204 = ui.TopInset()
        local scale = math.min(1, (v203.X - 32) / g.W, ((v203.Y - v204) - 16) / (v202 + 14))
        v39.fit.Scale = scale
        local v206 = math.max(v203.Y / 2, (v204 + 8) + ((v202 * scale) / 2))
        v39.holder.Position = UDim2.new(0.5, 0, 0, (math.floor(v206)))
        v39.header.Size = UDim2.new(1, 0, 0, g.headH)
        v39.close.Size = udim2FromOffset(v199, v199)
        v39.vet.Position = UDim2.new(1, -(v199 + 20), 0.5, 0)
        local brand = v39.brand
        local emblem = g.emblem
        brand.emblem.Size = udim2FromOffset(emblem, emblem)
        local flooredValue = math.floor(g.season * 1.08)
        local v210 = g.night + 6
        brand.name.Size = udim2FromOffset(math.floor(g.season * 4.6), flooredValue + v210)
        brand.seasonBox.Size = UDim2.new(1, 0, 0, flooredValue)

        for _, layer in brand.season.layers do
            layer.TextSize = g.season
        end

        brand.night.Position = udim2FromOffset(2, flooredValue)
        brand.night.Size = UDim2.new(1, 0, 0, v210)
        brand.night.TextSize = g.night
        local v213 = g.night + 16
        brand.badge.Size = udim2FromOffset(0, v213)
        brand.badgeText.TextSize = g.night - 4
        local meta = brand.meta
        local v215 = g.phone and 200 or 260
        meta.Size = udim2FromOffset(v215, (v213 + 8) + v210)
        brand.ends.Position = udim2FromOffset(4, v213 + 8)
        brand.ends.Size = UDim2.new(1, 0, 0, v210)
        brand.ends.TextSize = g.night - 4
        local v216 = g.headH + g.gap
        local hero = v39.hero
        hero.slot.Position = udim2FromOffset(0, v216)
        hero.slot.Size = udim2FromOffset(g.heroW, g.heroH)
        local pad = g.pad
        local flooredValue2 = math.floor(g.title * 1.1)
        hero.titleBox.Position = udim2FromOffset(pad, pad - 6)
        hero.titleBox.Size = UDim2.new(1, pad * -2, 0, flooredValue2)

        for _, layer in hero.title.layers do
            layer.TextSize = g.title
        end

        local v222 = g.phone and 0.46 or 0.5
        hero.art.Size = UDim2.fromScale(v222, 1)
        local v223 = math.min(g.heroW * v222, g.heroH)

        if g.phone then
            v195 = 0.92
        else
            v195 = 0.86
        end

        local flooredValue3 = math.floor(v223 * v195)
        hero.gun.Size = udim2FromOffset(flooredValue3, flooredValue3)
        local v225 = math.floor(g.heroW * (1 - v222)) - pad - 10
        local v226 = math.max(g.tier + 8, g.nextS)
        local v227 = (v226 + 14 + g.bar) + 14 + g.btnH
        hero.col.Position = UDim2.new(0, pad, 1, -pad)
        hero.col.Size = udim2FromOffset(v225, v227)
        hero.tierRow.Size = udim2FromOffset(v225, v226)
        hero.tier.TextSize = g.tier
        hero.tierBase = g.tier
        hero.tier.Size = udim2FromOffset(0, g.tier + 6)
        hero.tierMax.TextSize = math.floor(g.tier * 0.62)
        hero.tierMax.Size = udim2FromOffset(0, g.tier + 6)
        hero.next.Size = udim2FromOffset(g.nextS, g.nextS)
        hero.bar.Size = udim2FromOffset(v225, g.bar)
        hero.xp.TextSize = math.floor(g.bar * 0.6)
        hero.btnBox.Size = udim2FromOffset(math.min(v225, g.btnW), g.btnH)
        local label = hero.btn.Label

        if g.phone then
            textSize = 22
        else
            textSize = 26
        end

        label.TextSize = textSize

        for v229, v230 in {v39.crates, v39.quests} do
            local v231

            if g.phone then
                v230.slot.Position = udim2FromOffset((v229 - 1) * (g.tileW + g.gap), v216 + g.heroH + g.gap)
            else
                v230.slot.Position = udim2FromOffset(g.heroW + g.gap, v216 + ((v229 - 1) * (g.tileH + g.gap)))
            end

            v230.slot.Size = udim2FromOffset(g.tileW, g.tileH)
            local tPad = g.tPad
            local flooredValue4 = math.floor(g.tTitle * 1.15)
            v230.titleBox.Position = udim2FromOffset(tPad, tPad - 4)
            v230.titleBox.Size = UDim2.new(1, tPad * -2, 0, flooredValue4)

            for _, layer in v230.title.layers do
                layer.TextSize = g.tTitle
            end

            local flooredValue5 = math.floor(g.tileW * 0.46)

            if v230.key == "quests" then
                v231 = 2
            else
                v231 = 1
            end

            v230.col.Position = UDim2.new(0, tPad, 1, -tPad)
            v230.col.Size = udim2FromOffset(flooredValue5, (v231 * (g.tInfo + 10)) + 10 + g.tBtnH)

            for _, v238 in {"Tickets", "Count"} do
                if const v239 = v230[v238 .. "Row"] then
                    v239.Size = udim2FromOffset(flooredValue5, g.tInfo + 8)

                    if const text = v239:FindFirstChild("Text") then
                        text.TextSize = if v238 == "Count" then math.floor(g.tInfo * 1.35) else g.tInfo
                        text.Size = udim2FromOffset(0, g.tInfo + 8)
                    end

                    local v241 = v230[v238 .. "Icon"]
                    if not v241 then
                        continue
                    end

                    v241.Size = udim2FromOffset(g.tInfo + 8, g.tInfo + 8)
                end
            end

            v230.btnBox.Size = udim2FromOffset(flooredValue5, g.tBtnH)

            if v230.ready then
                v230.ready.Position = UDim2.new(1, -tPad, 1, -tPad)
            end

            v230.btn.Label.TextSize = g.phone and 20 or 22
        end

        local vet = v39.vet
        local visible = 0 < veteran
        vet.Visible = visible
        v39.foot.Position = udim2FromOffset(0, v216 + v201 + g.gap)
        v39.foot.Size = UDim2.new(1, 0, 0, g.foot)
        local v244 = g.phone and 380 or 320
        v39.trailerBtn.Instance.Size = udim2FromOffset(v244, g.foot)
        v39.notesBtn.Instance.Size = udim2FromOffset(v244, g.foot)
        v39.trailerBtn.Label.TextSize = g.phone and 24 or 22
        local label2 = v39.notesBtn.Label

        if g.phone then
            v197 = 24
            v197 = udim2FromOffset
        else
            v197 = 22
            v197 = udim2FromOffset
        end

        label2.TextSize = v197
        v39.notes.Size = v39.holder.Size
        v39.notes.Position = v39.holder.Position
        v39.notesFit.Scale = v39.fit.Scale
        v39.notesHead.Size = UDim2.new(1, 0, 0, g.headH)
        local flooredValue6 = math.floor(g.season * 1.08)
        v39.notesTitle.TextSize = g.season
        v39.notesTitle.Size = UDim2.new(1, -260, 0, flooredValue6)
        v39.notesTitle.Position = v197(4, (math.floor(((g.headH - flooredValue6 - g.night) - 6) / 2)))
        v39.notesSub.TextSize = g.night
        v39.notesSub.Size = UDim2.new(1, -260, 0, g.night + 6)
        v39.notesSub.Position = v197(6, v39.notesTitle.Position.Y.Offset + flooredValue6)
        local instance = v39.notesBack.Instance

        if g.phone then
            v198 = 220
        else
            v198 = 200
        end

        local v248 = g.phone and 64 or 60
        instance.Size = v197(v198, v248)
        v39.notesCard.Position = v197(0, g.headH + g.gap)
        v39.notesCard.Size = UDim2.new(1, 0, 0, v202 - g.headH - g.gap)
        local v249 = g.W - 68 - 12

        if g.phone then
            v39.notesList.FillDirection = Enum.FillDirection.Vertical
            v39.notesList.Padding = UDim.new(0, 0)

            for _, notesCol in v39.notesCols do
                notesCol.Size = UDim2.new(0, v249, 0, 0)
            end
        else
            v39.notesList.FillDirection = Enum.FillDirection.Horizontal
            v39.notesList.Padding = UDim.new(0, 40)

            for _, notesCol in v39.notesCols do
                notesCol.Size = UDim2.new(0, math.floor((v249 - 40) / 2), 0, 0)
            end
        end

        for _, v255 in v39.notesText do
            v255.TextSize = g.phone and 28 or 23
        end

        for _, notesHead in v39.notesHeads do
            notesHead.TextSize = g.phone and 36 or 32
        end
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 801
              upvalues:
                v39 (ref, index: 1)
                v124 (ref, index: 2)
            ]]
            if v39 then
                v124()
            end
        end
    )

    local function paint()
        --[[
          name: paint
          line: 808
          upvalues:
            v39 (ref,  index: 1)
            a27 (copy, index: 2)
            Season (copy, index: 3)
            ui (copy, index: 4)
            drawReward (copy, index: 5)
            colors (copy, index: 6)
            textColor3 (copy, index: 7)
            wallet (copy, index: 8)
        ]]
        local text3
        local v260

        if not v39 then
            return
        end

        local hero = v39.hero
        local season = a27.Season
        local number = tonumber((Season.CURRENT and Season.CURRENT.levels)) or 40
        local v264 = 1
        local v265 = 0
        local v266 = 0
        local v267 = false

        if season then
            v264 = season.Level()
            v265, v266 = season.Progress()
            v267 = season.Premium()
        end

        hero.tier.Text = a27.Loc.T("TIER") .. " " .. tostring(v264)
        hero.tierMax.Text = "/ " .. tostring(number)

        if a27.Loc.Lang() ~= "en" then
            task.defer(
                function()
                    --[[
                      line: 825
                      upvalues:
                        hero (copy, index: 1)
                    ]]
                    local v268
                    local v269 = hero.tier.Parent and (hero.tierBase or hero.tier.TextSize)
                    if not v269 then
                        return
                    end

                    hero.tierBase = v269
                    hero.tier.TextSize, hero.tierMax.TextSize = v269, math.floor(v269 * 0.62)
                    task.wait()
                    local x = hero.tierRow.AbsoluteSize.X

                    if hero.next.Visible then
                        v268 = hero.next.AbsoluteSize.X + 16
                    else
                        v268 = 0
                    end

                    local v271 = x - v268
                    local v272 = hero.tier.AbsoluteSize.X + 10 + hero.tierMax.AbsoluteSize.X

                    if 0 < v271 and v271 < v272 then
                        local v273 = math.max(0.6, v271 / v272)
                        hero.tier.TextSize, hero.tierMax.TextSize = math.floor(v269 * v273), math.floor((v269 * 0.62) * v273)
                    end
                end
            )
        end

        local v274 = not (0 < v266) and 1 or math.clamp(v265 / v266, 0, 1)
        hero.fill.Size = UDim2.fromScale(math.max(v274, 0.04), 1)
        local xp = hero.xp

        if not (0 < v266) then
            text3 = a27.Loc.T("MAX")
        else
            text3 = ui.FormatNumber(v265) .. " / " .. ui.FormatNumber(v266) .. " XP"
        end

        xp.Text = text3
        local v276 = v264 + 1
        hero.next.Visible = v276 <= number

        if v276 <= number then
            local v277
            local v278

            if v267 then
                v277 = Season.Reward(v276, "premium")
            else
                v277 = Season.Reward(v276, "free") or Season.Reward(v276, "premium")
            end

            local text = tostring(v276)

            if v267 then
                v278 = "p"
            else
                v278 = "f"
            end

            local nextKey = text .. v278

            if v39.nextKey ~= nextKey then
                v39.nextKey = nextKey
                drawReward(hero.next, v277)
            end
        end

        local v281 = season ~= nil and not v267 and season.Phase() == "live"
        local v282 = if season and season.PendingCount then season.PendingCount() else 0
        local v283 = hero.nextCap

        if not (0 < v282) then
            v260 = textColor3
        else
            v260 = colors.Success
        end

        v283.BackgroundColor3 = v260

        if const text = hero.nextCap:FindFirstChild("Text") then
            text.Text = not (0 < v282) and "NEXT" or string.format("CLAIM %d", v282)
        end

        if not (0 < v282) then
            if v281 then
                hero.btn:SetStyle("Success")
                local btn = hero.btn
                local text2 = season.PremiumPending() and "…"
                    or a27.Loc.T("GET PREMIUM") .. "   " .. season.PriceText()
                btn:SetText(text2)
            else
                hero.btn:SetStyle("Primary")
                hero.btn:SetText("VIEW PASS  ›")
            end
        else
            hero.btn:SetStyle("Success")
            hero.btn:SetText(string.format("CLAIM %d  ›", v282))
        end

        if wallet then
            local v287
            local v288
            local v289
            local g = v39.G
            local v291 = wallet.Tickets()
            local tickets = v39.crates.tickets
            v283 = a27.Loc.T

            if not (0 < v291) then
                v287 = "FROM QUESTS"
            else
                local v293 = ui.FormatNumber(v291)
                local v294 = v291 ~= 1 and " TICKETS" or " TICKET"
                v287 = v293 .. v294
            end

            tickets.Text = v283(v287)

            if not (0 < v291) then
                v288 = math.floor(g.tInfo * 0.72)
                v288 = a27
            else
                v288 = g.tInfo
                v288 = a27
            end

            tickets.TextSize = v288
            local v295 = wallet.DailySummary()
            v39.quests.count.Text = string.format("%d / %d  <font size=\"%d\">%s</font>", v295.done, v295.total, math.floor(g.tInfo * 0.7), v288.Loc.T("TODAY"))
            local tickets2 = v39.quests.tickets
            local t = v288.Loc.T
            local v298 = ui.FormatNumber(v291)

            if v291 ~= 1 then
                v289 = " TICKETS"
            else
                v289 = " TICKET"
            end

            tickets2.Text = t(v298 .. v289)
            local crateTickets = wallet.Rules and wallet.Rules.CRATE_TICKETS
            local flooredValue = math.floor(v291 / math.max(1, tonumber(crateTickets) or 10))

            if const ready = v39.quests.ready then
                ready.Visible = 0 < flooredValue

                if const textLabel = ready:FindFirstChildWhichIsA("TextLabel", true) then
                    textLabel.Text = flooredValue == 1 and "1 CRATE READY" or tostring(flooredValue) .. " CRATES READY"
                end
            end
        end
    end

    local function hash(a304, a305)
        --[[
          name: hash
          line: 901
        ]]
        local v306 = math.sin((a304 * 127.1) + (a305 * 311.7)) * 43758.5453
        return v306 - math.floor(v306)
    end

    local function step()
        --[[
          name: step
          line: 905
          upvalues:
            v39 (ref,  index: 1)
            v40 (ref,  index: 2)
            timestamp (ref,  index: 3)
            udim2FromOffset (copy, index: 4)
        ]]
        if not v39 or not v40 then
            return
        end

        local v308 = os.clock() - timestamp
        v39.hero.rays.Rotation = v308 * 4
        local v309 = math.sin(((v308 * math.pi) * 2) / 1.6) * 0.5 + 0.5
        local brand = v39.brand
        brand.badgeStroke.Transparency = ((1 - v309) * 0.4) + 0.05
        brand.badgeGlow.ImageTransparency = 0.75 - (v309 * 0.35)
        brand.badgeGlow.Size = UDim2.new(1, (v309 * 30) + 50, (v309 * 0.6) + 2, 0)
        brand.glow.ImageTransparency = 0.5 - (v309 * 0.15)

        local function sweep(a312, a313)
            --[[
              name: sweep
              line: 919
            ]]
            local clampedValue = math.clamp((a313 % 4.5) / 0.9, 0, 1)
            a312.Offset = Vector2.new((clampedValue * 2.6) + -1.3, 0)
        end

        local shine = v39.hero.shine
        local clampedValue = math.clamp(((v308 - 1) % 4.5) / 0.9, 0, 1)
        shine.Offset = Vector2.new((clampedValue * 2.6) + -1.3, 0)
        local shine2 = v39.crates.shine
        local clampedValue2 = math.clamp(((v308 - 2.5) % 4.5) / 0.9, 0, 1)
        shine2.Offset = Vector2.new((clampedValue2 * 2.6) + -1.3, 0)

        for v319, crate in v39.crates.crates do
            crate.frame.Position = UDim2.new(crate.x, 0, 0.55, (math.floor((math.sin((v308 * 1.8) + (v319 * 1.3)) * 6) + 0.5)))
            crate.frame.Rotation = math.sin((v308 * 1.3) + (v319 * 2)) * 2
        end

        for v321, v322 in v39.snow do
            local v323 = math.sin((v321 * 127.1) + 311.7) * 43758.5453
            local v324 = (v323 - math.floor(v323)) * 0.03 + 0.02
            local v325 = math.sin((v321 * 127.1) + 623.4) * 43758.5453
            local v326 = -0.05 + (v325 - math.floor(v325) + (v308 * v324)) % 1.1
            local v327 = math.sin((v321 * 127.1) + 935.0999999999999) * 43758.5453
            local v328 = v327 - math.floor(v327)
            local v329 = math.sin((v321 * 127.1) + 1246.8) * 43758.5453
            local v330 = v328 + math.sin((v308 * ((v329 - math.floor(v329)) + 0.5)) + v321) * 0.02
            local v331 = math.sin((v321 * 127.1) + 1558.5) * 43758.5453
            local flooredValue = math.floor(((v331 - math.floor(v331)) * 9) + 4)
            v322.Position = UDim2.fromScale(v330, v326)
            v322.Size = udim2FromOffset(flooredValue, flooredValue)
            local v333 = math.sin((v321 * 127.1) + 1870.1999999999998) * 43758.5453
            v322.ImageTransparency = 1 - (((v333 - math.floor(v333)) * 0.3) + 0.2)
        end
    end

    local function markSeen()
        --[[
          name: markSeen
          line: 942
          upvalues:
            v41 (ref,  index: 1)
            a27 (copy, index: 2)
            veteran (ref,  index: 3)
            v43 (ref,  index: 4)
            wallet (copy, index: 5)
        ]]
        if v41 then
            a27.Remotes.Fire("NewsAction", "Seen", v41)
            v41 = nil
        end

        if 0 < veteran and not v43 and wallet then
            wallet.VeteranSeen()
        end

        veteran = 0
        v43 = false
    end

    menuManager.Register(
        "News",
        {
            open = (function()
                --[[
                  name: open
                  line: 955
                  upvalues:
                    build (copy, index: 1)
                    v41 (ref,  index: 2)
                    localPlayer (copy, index: 3)
                    News (copy, index: 4)
                    v43 (ref,  index: 5)
                    veteran (ref,  index: 6)
                    a27 (copy, index: 7)
                    v40 (ref,  index: 8)
                    count (ref,  index: 9)
                    timestamp (ref,  index: 10)
                    v39 (ref,  index: 11)
                    v124 (ref,  index: 12)
                    paint (copy, index: 13)
                    ui (copy, index: 14)
                    renderSteppedConnection (ref,  index: 15)
                    runService (copy, index: 16)
                    step (copy, index: 17)
                ]]
                build()
                v41 = localPlayer:GetAttribute("News") or News.CURRENT

                if not v43 then
                    veteran = 0
                end

                a27.SetHudHidden("News", true)

                if a27.TopbarSettings and type(a27.TopbarSettings.SetHidden) == "function" then
                    pcall(a27.TopbarSettings.SetHidden, "News", true)
                end

                v40 = true
                count += 1
                timestamp = os.clock()
                v39.nextKey = nil
                v124()
                paint()
                v39.root.Visible = true
                v39.back.Visible = true
                v39.notes.Visible = false
                v39.holder.Visible = true
                local trailerLanding = a27.TrailerLanding == true
                a27.TrailerLanding = nil
                v39.fill.BackgroundTransparency = trailerLanding and 0 or 1

                if not trailerLanding then
                    local v336 = {BackgroundTransparency = 0}
                    ui.Tween(v39.fill, TweenInfo.new(0.25), v336)
                end

                for v337, v338 in {v39.hero, v39.crates, v39.quests} do
                    v338.card.Position = UDim2.new(0.5, 0, 0.5, 40)
                    ui.Tween(v338.card, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0.05 + ((v337 - 1) * 0.08)), {Position = UDim2.fromScale(0.5, 0.5)})
                end

                if 0 < veteran then
                    v39.setVet(0, true)
                    local v339 = count

                    task.delay(
                        0.35,
                        function()
                            --[[
                              line: 994
                              upvalues:
                                v40 (ref,  index: 1)
                                v339 (copy, index: 2)
                                count (ref,  index: 3)
                                v39 (ref,  index: 4)
                                veteran (ref,  index: 5)
                                a27 (copy, index: 6)
                            ]]
                            if v40 and v339 == count then
                                v39.setVet(veteran)
                                a27.Sounds.Play("Coin")
                            end
                        end
                    )
                end

                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                end

                renderSteppedConnection = runService.RenderStepped:Connect(step)
                step()
                a27.Sounds.Play("Open")
            end),
            close = (function(a340)
                --[[
                  name: close
                  line: 1008
                  upvalues:
                    v40 (ref,  index: 1)
                    count (ref,  index: 2)
                    renderSteppedConnection (ref,  index: 3)
                    a27 (copy, index: 4)
                    v41 (ref,  index: 5)
                    veteran (ref,  index: 6)
                    v43 (ref,  index: 7)
                    wallet (copy, index: 8)
                    v39 (ref,  index: 9)
                ]]
                v40 = false
                count += 1

                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                    renderSteppedConnection = nil
                end

                a27.SetHudHidden("News", false)

                if a27.TopbarSettings and type(a27.TopbarSettings.SetHidden) == "function" then
                    pcall(a27.TopbarSettings.SetHidden, "News", false)
                end

                if v41 then
                    a27.Remotes.Fire("NewsAction", "Seen", v41)
                    v41 = nil
                end

                if 0 < veteran and not v43 and wallet then
                    wallet.VeteranSeen()
                end

                veteran = 0
                v43 = false

                if v39 then
                    v39.root.Visible = false
                    v39.back.Visible = false
                end
            end),
            select = (function()
                --[[
                  name: select
                  line: 1025
                  upvalues:
                    v39 (ref, index: 1)
                ]]
                if v39 then
                    return v39.hero.btn.Instance
                end

                return nil
            end)
        }
    )

    local function repaint()
        --[[
          name: repaint
          line: 1030
          upvalues:
            v40 (ref,  index: 1)
            paint (copy, index: 2)
        ]]
        if v40 then
            paint()
        end
    end

    if wallet and wallet.Changed then
        wallet.Changed:Connect(repaint)
    end

    ui.LayoutChanged:Connect(repaint)

    task.defer(
        function()
            --[[
              line: 1039
              upvalues:
                a27 (copy, index: 1)
                repaint (copy, index: 2)
            ]]
            local season = a27.Season

            if season and season.Changed then
                season.Changed:Connect(repaint)
            end
        end
    )

    local function lobbyQuiet()
        --[[
          name: lobbyQuiet
          line: 1048
          upvalues:
            state (copy, index: 1)
            menuManager (copy, index: 2)
            a27 (copy, index: 3)
            localPlayer (copy, index: 4)
        ]]
        local v344 = not state.InMatch()
            and not menuManager.IsOpen()
            and not a27.IsHudHiddenFor("Reveal")
            and not a27.IsHudHiddenFor("RankUp")
            and not a27.IsHudHiddenFor("MatchEnd")
            and not a27.IsHudHiddenFor("Celebrate")
            and not a27.IsHudHiddenFor("Intro")
            and localPlayer:GetAttribute("WelcomeCard") ~= true
            and localPlayer:GetAttribute("Teleporting") ~= true
            and localPlayer:GetAttribute("Queued") ~= true
            and localPlayer.Character ~= nil
        return v344
    end

    local waiting = false

    local function maybeShow()
        --[[
          name: maybeShow
          line: 1062
          upvalues:
            waiting (ref,  index: 1)
            localPlayer (copy, index: 2)
            News (copy, index: 3)
            lobbyQuiet (copy, index: 4)
            menuManager (copy, index: 5)
        ]]
        if not waiting then
            local news = localPlayer:GetAttribute("News")

            if news == News.CURRENT then
                waiting = true

                task.spawn(
                    function()
                        --[[
                          line: 1067
                          upvalues:
                            localPlayer (copy, index: 1)
                            News (copy, index: 2)
                            lobbyQuiet (copy, index: 3)
                            menuManager (copy, index: 4)
                            waiting (ref,  index: 5)
                        ]]
                        local timestamp
                        local timestamp2 = os.clock()

                        while true do
                            local news = localPlayer:GetAttribute("News")

                            if news ~= News.CURRENT then
                                break
                            end

                            local timestamp3

                            if not (os.clock() - timestamp2 < 180) then
                                break
                            end

                            if lobbyQuiet() then
                                timestamp3 = timestamp or os.clock()

                                if 1.5 <= os.clock() - timestamp3 then
                                    if localPlayer:GetAttribute("JoinPopup") == nil then
                                        localPlayer:SetAttribute("JoinPopup", "News")
                                    end

                                    local open = menuManager.Open
                                    local v353 = menuManager.Has("Trailer") and "Trailer" or "News"
                                    open(v353)
                                    break
                                end
                            else
                                timestamp3 = nil
                            end

                            task.wait(0.25)
                            timestamp = timestamp3
                        end

                        waiting = false
                    end
                )
            end
        end
    end

    localPlayer:GetAttributeChangedSignal("News"):Connect(maybeShow)

    if not waiting then
        local news = localPlayer:GetAttribute("News")

        if news == News.CURRENT then
            waiting = true

            task.spawn(
                function()
                    --[[
                      line: 1067
                      upvalues:
                        localPlayer (copy, index: 1)
                        News (copy, index: 2)
                        lobbyQuiet (copy, index: 3)
                        menuManager (copy, index: 4)
                        waiting (ref,  index: 5)
                    ]]
                    local timestamp
                    local timestamp2 = os.clock()

                    while true do
                        local news = localPlayer:GetAttribute("News")

                        if news ~= News.CURRENT then
                            break
                        end

                        local timestamp3

                        if not (os.clock() - timestamp2 < 180) then
                            break
                        end

                        if lobbyQuiet() then
                            timestamp3 = timestamp or os.clock()

                            if 1.5 <= os.clock() - timestamp3 then
                                if localPlayer:GetAttribute("JoinPopup") == nil then
                                    localPlayer:SetAttribute("JoinPopup", "News")
                                end

                                local open = menuManager.Open
                                local v360 = menuManager.Has("Trailer") and "Trailer" or "News"
                                open(v360)
                                break
                            end
                        else
                            timestamp3 = nil
                        end

                        task.wait(0.25)
                        timestamp = timestamp3
                    end

                    waiting = false
                end
            )
        end
    end

    task.delay(
        1,
        function()
            --[[
              line: 1093
              upvalues:
                state (copy, index: 1)
                menuManager (copy, index: 2)
            ]]
            if not state.InMatch() and workspace:FindFirstChild("Lobby") then
                pcall(menuManager.Has, "Trailer")
            end
        end
    )

    a27.ShowNews = function()
        --[[
          line: 1099
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Open("News")
    end

    a27.Debug.news = function(a361, a362)
        --[[
          line: 1102
          upvalues:
            menuManager (copy, index: 1)
            v43 (ref,  index: 2)
            veteran (ref,  index: 3)
            showNotes (copy, index: 4)
            localPlayer (copy, index: 5)
            waiting (ref,  index: 6)
            News (copy, index: 7)
        ]]
        if a361 == "open" then
            menuManager.Open("News")
        elseif a361 == "veteran" then
            v43 = true
            veteran = math.floor((tonumber(a362) or 1234))
            menuManager.Open("News")
        elseif a361 == "close" then
            menuManager.Close("News")
        elseif a361 == "changes" then
            menuManager.Open("News")
            showNotes(a362 ~= false)
        end

        return {attr = localPlayer:GetAttribute("News") or false, open = menuManager.IsOpen("News"), waiting = waiting, item = News.CURRENT, veteran = veteran, joinPopup = localPlayer:GetAttribute("JoinPopup")
            or false}
    end
end

return v11