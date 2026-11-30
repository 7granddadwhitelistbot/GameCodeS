local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local lighting = game:GetService("Lighting")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local shared = replicatedStorage:WaitForChild("Shared")
local News = require(shared:WaitForChild("News"))
local Skins = require(shared:WaitForChild("Skins"))
local Weapons = require(shared:WaitForChild("Weapons"))
local RankArt = require(script.Parent.Parent:WaitForChild("RankArt"))
local v11 = {}
local color3 = Color3.fromRGB(255, 206, 92)
local color32 = Color3.fromRGB(214, 140, 34)
local color = Skins.Rarity("exclusive").color
local v15 = {0, 4, 7}
local v16 = {{key = "gungame", title = "GUN GAME", text = "Free-for-all of six.\nKills climb the ladder."}, {key = "maps", title = "3 NEW MAPS", text = "Three arenas built\nfor Gun Game."}, {key = "challenges", title = "CHALLENGES", text = "Unlock limited skins\nfor good."}, {key = "rankskins", title = "RANK SKINS", text = "A skin for every rank.\nYours for good."}}

function v11.Init(a17)
    --[[
      name: Init
      line: 55
      upvalues:
        players (copy, index: 1)
        tweenService (copy, index: 2)
        color3 (copy, index: 3)
        color32 (copy, index: 4)
        Skins (copy, index: 5)
        color (copy, index: 6)
        Weapons (copy, index: 7)
        v16 (copy, index: 8)
        RankArt (copy, index: 9)
        lighting (copy, index: 10)
        v15 (copy, index: 11)
        News (copy, index: 12)
        runService (copy, index: 13)
    ]]
    local ui = a17.UI
    local theme = a17.Theme
    local state = a17.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local assets = ui.Assets
    local weaponIcon = a17.WeaponIcon
    local menuManager = a17.MenuManager
    local localPlayer = players.LocalPlayer
    local v27 = nil
    local count = 0
    local playing = false
    local v30 = nil
    local v31 = nil
    local renderSteppedConnection = nil

    local function tw(instance: Instance, a35: number?, propertyTable, a37, a38)
        --[[
          name: tw
          line: 70
          upvalues:
            tweenService (copy, index: 1)
        ]]
        local newTweenInfo = TweenInfo.new
        local v40 = a37 or Enum.EasingStyle.Quad
        local v41 = a38 or Enum.EasingDirection.Out
        local tween = tweenService:Create(instance, newTweenInfo(a35, v40, v41), propertyTable)
        tween:Play()

        return tween
    end

    local function close()
        --[[
          name: close
          line: 76
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("News")
    end

    local function build()
        --[[
          name: build
          line: 80
          upvalues:
            v27 (ref,  index: 1)
            ui (copy, index: 2)
            a17 (copy, index: 3)
            colors (copy, index: 4)
            assets (copy, index: 5)
            color3 (copy, index: 6)
            theme (copy, index: 7)
            fonts (copy, index: 8)
            color32 (copy, index: 9)
            Skins (copy, index: 10)
            color (copy, index: 11)
            weaponIcon (copy, index: 12)
            Weapons (copy, index: 13)
            v16 (copy, index: 14)
            RankArt (copy, index: 15)
            menuManager (copy, index: 16)
            close (copy, index: 17)
        ]]
        if v27 then
            return
        end

        local sg, parent = ui.Screen("TR_News", 30, a17.PlayerGui, {fullBleed = true})
        v27 = {sg = sg}
        local ui2 = ui.new("Frame", {Name = "Root", Visible = false, Size = UDim2.fromScale(1, 1), Parent = parent})
        v27.root = ui2
        v27.dim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = ui2})
        v27.catcher = ui.new("TextButton", {Name = "Backdrop", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 2, Size = UDim2.fromScale(1, 1), Parent = ui2})
        local ui3 = ui.new("Frame", {Name = "Stage", ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(1600, 900), Parent = ui2})
        local ui4 = ui.new("UIScale", {Scale = 1, Parent = ui3})

        local function fit()
            --[[
              name: fit
              line: 93
              upvalues:
                ui (copy, index: 1)
                ui4 (copy, index: 2)
            ]]
            local v51 = ui.CanvasSize()
            ui4.Scale = math.min(1, v51.X / 1600, v51.Y / 900)
        end

        local v52 = ui.CanvasSize()
        ui4.Scale = math.min(1, v52.X / 1600, v52.Y / 900)
        ui.ScaleChanged:Connect(fit)
        ui.LayoutChanged:Connect(fit)
        v27.stage = ui3
        v27.glow = ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 300), Size = UDim2.fromOffset(1500, 1000), ImageColor3 = color3, Parent = ui3})
        v27.rays = ui.Image(assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 270), Size = UDim2.fromOffset(1250, 1250), ImageColor3 = color3, Parent = ui3})
        v27.raysThin = ui.Image(assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 270), Size = UDim2.fromOffset(1500, 1500), ImageColor3 = theme.Lighten(color3, 0.4), Parent = ui3})
        v27.pill = ui.new("Frame", {Name = "Pill", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 62), Size = UDim2.fromOffset(232, 46), BackgroundColor3 = colors.Accent, ZIndex = 6, (ui.Corner(UDim.new(0.5, 0))), Parent = ui3})
        ui.new("TextLabel", {Name = "T", Text = "NEW UPDATE", TextSize = 25, ZIndex = 7, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = Color3.new(1, 1, 1), Parent = v27.pill})
        v27.pillScale = ui.new("UIScale", {Scale = 1, Parent = v27.pill})
        v27.title = ui.DisplayText({Name = "Title", Text = "GUN GAME & SKINS", TextSize = 116, StrokeThickness = 4, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 150), Size = UDim2.fromOffset(1500, 128), TextColor3 = Color3.new(1, 1, 1), Parent = ui3})
        ui.Gradient(theme.Lighten(color3, 0.45), color32, 90).Parent = v27.title
        v27.titleScale = ui.new("UIScale", {Scale = 1, Parent = v27.title})
        v27.sub = ui.new("TextLabel", {Name = "Sub", Text = "Every kill, a new weapon. Earn limited skins.", TextSize = 36, TextTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 238), Size = UDim2.fromOffset(1300, 44), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = ui3})
        v27.subStroke = ui.TextStroke(colors.Void, 2, 0.35)
        v27.subStroke.Parent = v27.sub
        v27.skins = {}
        local challenges = Skins.CHALLENGES
        local challengeCount = #challenges
        local v55 = 800 - ((challengeCount * 380 + ((challengeCount - 1) * 40)) / 2) + 190

        for skinKey, challenge in challenges do
            local imageTransparency
            local text
            local v60 = Skins.Get(challenge.skin)
            local special = challenge.special == true
            local v62 = if special then color3 else color
            local v63 = v55 + (skinKey - 1) * 420
            local ui5 = ui.new("Frame", {Visible = false, ZIndex = 7, Name = "Skin" .. skinKey, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(v63, 420), Size = UDim2.fromOffset(380, 230), Parent = ui3})
            local scale = ui.new("UIScale", {Scale = 1, Parent = ui5})
            local image = ui.Image
            local glow = assets.Icons.Glow
            local v68 = {Name = "Glow", ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromOffset(399, 241.5), ImageColor3 = v62}

            if special then
                imageTransparency = 0.25
            else
                imageTransparency = 0.4
            end

            v68.ImageTransparency = imageTransparency
            v68.Parent = ui5
            image(glow, v68)
            local ui6 = ui.new("Frame", {Name = "Icon", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromOffset(349.6, 197.79999999999998), Parent = ui5})

            if v60 then
                weaponIcon.Set(ui6, v60.weapon, {outline = false, glow = false, skin = v60.id})
            end

            local v70 = v60 and Weapons.Get(v60.weapon)
            local displayText = ui.DisplayText
            local v72 = {Name = "Name", TextSize = 30, StrokeThickness = 2, ZIndex = 9, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, -50), Size = UDim2.fromOffset(380, 34)}

            if v60 then
                local stringUpper = string.upper
                local name = v60.name
                local v75 = not v70 and "" or v70.name
                text = stringUpper(name .. " " .. v75)
            else
                text = ""
            end

            v72.Text = text
            v72.TextColor3 = v62:Lerp(Color3.new(1, 1, 1), 0.25)
            v72.Parent = ui5
            displayText(v72).AutoLocalize = false
            local parent2 = ui.new("TextLabel", {Name = "How", TextSize = 25, ZIndex = 9, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, -14), Size = UDim2.fromOffset(410, 30), Text = string.format(challenge.title, challenge.goal), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = ui5})
            ui.TextStroke(colors.Void, 2, 0.3).Parent = parent2
            local ui7 = ui.new("Frame", {Name = "Ring", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(v63, 400), Size = UDim2.fromOffset(160, 160), BackgroundTransparency = 1, Visible = false, ZIndex = 6, (ui.Corner(UDim.new(0.5, 0))), Parent = ui3})
            local ringStroke = ui.Stroke(v62, 4, 0)
            ringStroke.Parent = ui7
            v27.skins[skinKey] = {holder = ui5, scale = scale, ring = ui7, ringStroke = ringStroke, special = special}
        end

        v27.cards = {}
        local v79 = 800 - (#v16 * 372 + ((#v16 - 1) * 16)) / 2

        for cardKey, v81 in v16 do
            local parent3 = ui.Panel({BackgroundTransparency = 0.12, StrokeTransparency = 0.55, Visible = false, ZIndex = 6, Name = "Card_" .. v81.key, Position = UDim2.fromOffset(v79 + ((cardKey - 1) * 388), 594), Size = UDim2.fromOffset(372, 136), StrokeColor = color3, Parent = ui3})
            local parent4 = ui.new("Frame", {Name = "Icon", BackgroundTransparency = 1, ZIndex = 7, Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(100, 136), Parent = parent3})

            if v81.key == "gungame" then
                weaponIcon.Set(parent4, "musket", {outline = false, glow = false})
            elseif v81.key == "maps" then
                ui.Image(assets.Icons.CrossedArrows, {Name = "Art", ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(72, 67), ImageColor3 = color3, Parent = parent4})
            elseif v81.key ~= "rankskins" then
                RankArt.Trophy(84, {ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent4})
            else
                local emblem = RankArt.Emblem(2, 84, {Name = "Emblem", ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent4})
                emblem.Parent = ui.new("CanvasGroup", {Name = "Fade", BackgroundTransparency = 1, GroupTransparency = 0.55, ZIndex = 7, Size = UDim2.fromScale(1, 1), Parent = parent4})
                local light = ui.Image(assets.Icons.Glow, {Name = "Light", ImageTransparency = 0.3, ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.52), Size = UDim2.fromOffset(130, 110), ImageColor3 = color3, Parent = parent4})
                local ui8 = ui.new("Frame", {Name = "Skin", ZIndex = 9, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.52), Size = UDim2.fromOffset(104, 64), Parent = parent4})
                v27.cycle = {i = 0, emblem = emblem, gun = ui8, light = light, scale = ui.new("UIScale", {Scale = 1, Parent = ui8})}
            end

            ui.DisplayText({Name = "Title", TextSize = 30, StrokeThickness = 2, ZIndex = 7, Position = UDim2.fromOffset(118, 20), Size = UDim2.fromOffset(242, 38), Text = v81.title, TextColor3 = color3, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent3})
            ui.new("TextLabel", {Name = "Text", TextSize = 22, TextWrapped = true, ZIndex = 7, Position = UDim2.fromOffset(118, 60), Size = UDim2.fromOffset(242, 64), Text = v81.text, FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent3})
            v27.cards[cardKey] = parent3
        end

        local function button(name: string, text: string, style: string, a91: number)
            --[[
              name: button
              line: 266
              upvalues:
                ui (copy, index: 1)
                ui3 (copy, index: 2)
            ]]
            return ui.Button({TextSize = 28, Radius = 16, Visible = false, Name = name, Text = text, Style = style, Size = UDim2.fromOffset(330, 80), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(a91, 800), Parent = ui3})
        end

        v27.playBtn = button("PlayGunGame", "PLAY GUN GAME", "Primary", 440)
        v27.chBtn = button("Challenges", "CHALLENGES", "Dark", 800)
        v27.goBtn = button("Go", "LET'S GO", "Dark", 1160)
        v27.playBtn.Activated:Connect(
            function()
                --[[
                  line: 283
                  upvalues:
                    menuManager (copy, index: 1)
                ]]
                menuManager.Open("Mode")
            end
        )
        v27.chBtn.Activated:Connect(
            function()
                --[[
                  line: 286
                  upvalues:
                    menuManager (copy, index: 1)
                ]]
                menuManager.Open("Challenges")
            end
        )
        v27.goBtn.Activated:Connect(close)
    end

    local ui2 = nil

    local function setBlur(blur)
        --[[
          name: setBlur
          line: 294
          upvalues:
            ui2 (ref,  index: 1)
            ui (copy, index: 2)
            lighting (copy, index: 3)
            tweenService (copy, index: 4)
        ]]
        if blur then
            if not ui2 or not ui2.Parent then
                ui2 = ui.new("BlurEffect", {Name = "TR_NewsBlur", Size = 0, Parent = lighting})
            end

            local propertyTable = {Size = 16}
            tweenService:Create(ui2, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()

            return
        end

        if ui2 then
            local instance = ui2
            ui2 = nil
            local propertyTable = {Size = 0}
            local tween = tweenService:Create(instance, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable)
            tween:Play()
            tween.Completed:Connect(
                function()
                    --[[
                      line: 303
                      upvalues:
                        instance (copy, index: 1)
                    ]]
                    instance:Destroy()
                end
            )
        end
    end

    local function markSeen()
        --[[
          name: markSeen
          line: 309
          upvalues:
            v31 (ref,  index: 1)
            a17 (copy, index: 2)
        ]]
        if v31 then
            a17.Remotes.Fire("NewsAction", "Seen", v31)
            v31 = nil
        end
    end

    local function buttons()
        --[[
          name: buttons
          line: 316
          upvalues:
            v27 (ref, index: 1)
        ]]
        return {v27.playBtn, v27.chBtn, v27.goBtn}
    end

    local count2 = 0

    local function startCycle()
        --[[
          name: startCycle
          line: 323
          upvalues:
            count2 (ref,  index: 1)
            v27 (ref,  index: 2)
            Skins (copy, index: 3)
            RankArt (copy, index: 4)
            weaponIcon (copy, index: 5)
            tweenService (copy, index: 6)
        ]]
        count2 += 1
        local v103 = count2
        local cycle = v27 and v27.cycle
        local rankSkins = Skins.RANK_SKINS

        if not cycle or #rankSkins == 0 then
            return
        end

        task.spawn(
            function()
                --[[
                  line: 331
                  upvalues:
                    v103 (copy, index: 1)
                    count2 (ref,  index: 2)
                    cycle (copy, index: 3)
                    rankSkins (copy, index: 4)
                    RankArt (copy, index: 5)
                    weaponIcon (copy, index: 6)
                    tweenService (copy, index: 7)
                ]]
                while v103 == count2 do
                    cycle.i = (cycle.i % #rankSkins) + 1
                    local rankSkin = rankSkins[cycle.i]
                    RankArt.SetEmblem(cycle.emblem, rankSkin.rank)
                    cycle.light.ImageColor3 = RankArt.Color(rankSkin.rank):Lerp(Color3.new(1, 1, 1), 0.15)
                    weaponIcon.Set(cycle.gun, rankSkin.weapon, {outline = false, glow = false, skin = rankSkin.id})
                    cycle.scale.Scale = 0.7
                    local scale = cycle.scale
                    local propertyTable = {Scale = 1}
                    local back = Enum.EasingStyle.Back
                    local newTweenInfo = TweenInfo.new
                    local easingStyle = back or Enum.EasingStyle.Quad
                    tweenService:Create(scale, newTweenInfo(0.3, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()
                    task.wait(1.3)
                end
            end
        )
    end

    local function showAll()
        --[[
          name: showAll
          line: 346
          upvalues:
            v27 (ref, index: 1)
            v30 (ref, index: 2)
            playing (ref, index: 3)
        ]]
        v27.dim.BackgroundTransparency = 0.18
        v27.glow.ImageTransparency = 0.72
        v27.rays.ImageTransparency = 0.8
        v27.raysThin.ImageTransparency = 0.88
        v27.pill.Visible = true
        v27.pillScale.Scale = 1
        v27.title.Visible = true
        v27.titleScale.Scale = 1
        v27.sub.TextTransparency = 0
        v27.subStroke.Transparency = 0.35

        for _, skin in v27.skins do
            skin.holder.Visible = true
            skin.scale.Scale = 1
            skin.ring.Visible = false
        end

        for _, card in v27.cards do
            card.Visible = true
            card.Position = UDim2.fromOffset(card.Position.X.Offset, 594)
        end

        for _, v118 in {v27.playBtn, v27.chBtn, v27.goBtn} do
            v118.Instance.Visible = true
        end

        v30 = nil
        playing = false
    end

    local function play()
        --[[
          name: play
          line: 373
          upvalues:
            count (ref,  index: 1)
            playing (ref,  index: 2)
            v27 (ref,  index: 3)
            v30 (ref,  index: 4)
            showAll (copy, index: 5)
            tweenService (copy, index: 6)
            a17 (copy, index: 7)
            ui (copy, index: 8)
            v15 (copy, index: 9)
        ]]
        count += 1
        local v120 = count
        playing = true
        v27.dim.BackgroundTransparency = 1

        for _, v122 in {v27.glow, v27.rays, v27.raysThin} do
            v122.ImageTransparency = 1
        end

        v27.pill.Visible = false
        v27.title.Visible = false
        v27.sub.TextTransparency = 1
        v27.subStroke.Transparency = 1

        for _, skin in v27.skins do
            skin.holder.Visible = false
            skin.ring.Visible = false
        end

        for _, card in v27.cards do
            card.Visible = false
        end

        for _, v128 in {v27.playBtn, v27.chBtn, v27.goBtn} do
            v128.Instance.Visible = false
        end

        v30 = function()
            --[[
              line: 396
              upvalues:
                count (ref,  index: 1)
                showAll (copy, index: 2)
            ]]
            count += 1
            showAll()
        end

        local function at(a130: number, callback)
            --[[
              name: at
              line: 400
              upvalues:
                v120 (copy, index: 1)
                count (ref,  index: 2)
            ]]
            task.delay(
                a130,
                function()
                    --[[
                      line: 401
                      upvalues:
                        v120 (copy, index: 1)
                        count (ref,  index: 2)
                        callback (copy, index: 3)
                    ]]
                    if v120 == count then
                        callback()
                    end
                end
            )
        end

        local propertyTable = {BackgroundTransparency = 0.18}
        tweenService:Create(v27.dim, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
        local propertyTable2 = {ImageTransparency = 0.72}
        tweenService:Create(v27.glow, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable2):Play()
        local propertyTable3 = {ImageTransparency = 0.8}
        tweenService:Create(v27.rays, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable3):Play()
        local propertyTable4 = {ImageTransparency = 0.88}
        tweenService:Create(v27.raysThin, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable4):Play()

        local v136 = function()
            --[[
              line: 411
              upvalues:
                v27 (ref,  index: 1)
                tweenService (copy, index: 2)
                a17 (copy, index: 3)
            ]]
            v27.pill.Visible = true
            v27.pillScale.Scale = 0.4
            local pillScale = v27.pillScale
            local propertyTable = {Scale = 1}
            local back = Enum.EasingStyle.Back
            local newTweenInfo = TweenInfo.new
            local easingStyle = back or Enum.EasingStyle.Quad
            tweenService:Create(pillScale, newTweenInfo(0.35, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()
            a17.Sounds.Play("Whoosh")
        end

        task.delay(
            0.15,
            function()
                --[[
                  line: 401
                  upvalues:
                    v120 (copy, index: 1)
                    count (ref,  index: 2)
                    v136 (copy, index: 3)
                ]]
                if v120 == count then
                    v136()
                end
            end
        )

        local v142 = function()
            --[[
              line: 417
              upvalues:
                v27 (ref,  index: 1)
                tweenService (copy, index: 2)
                a17 (copy, index: 3)
                ui (copy, index: 4)
            ]]
            v27.title.Visible = true
            v27.titleScale.Scale = 1.9
            local titleScale = v27.titleScale
            local propertyTable = {Scale = 1}
            local back = Enum.EasingStyle.Back
            local newTweenInfo = TweenInfo.new
            local easingStyle = back or Enum.EasingStyle.Quad
            tweenService:Create(titleScale, newTweenInfo(0.32, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()
            a17.Sounds.Play("LevelUp")
            ui.Shake(v27.stage, 6, 0.25)
        end

        task.delay(
            0.3,
            function()
                --[[
                  line: 401
                  upvalues:
                    v120 (copy, index: 1)
                    count (ref,  index: 2)
                    v142 (copy, index: 3)
                ]]
                if v120 == count then
                    v142()
                end
            end
        )

        local v148 = function()
            --[[
              line: 424
              upvalues:
                v27 (ref,  index: 1)
                tweenService (copy, index: 2)
            ]]
            local propertyTable = {TextTransparency = 0}
            tweenService:Create(v27.sub, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
            local propertyTable2 = {Transparency = 0.35}
            tweenService:Create(v27.subStroke, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable2):Play()
        end

        task.delay(
            0.6,
            function()
                --[[
                  line: 401
                  upvalues:
                    v120 (copy, index: 1)
                    count (ref,  index: 2)
                    v148 (copy, index: 3)
                ]]
                if v120 == count then
                    v148()
                end
            end
        )

        local skinCount = #v27.skins

        for v152, skin in v27.skins do
            local v154 = 0.8 + (v152 - 1) * 0.38

            local v155 = function()
                --[[
                  line: 432
                  upvalues:
                    skin (copy, index: 1)
                    tweenService (copy, index: 2)
                    a17 (copy, index: 3)
                    ui (copy, index: 4)
                    v27 (ref,  index: 5)
                    v120 (copy, index: 6)
                    count (ref,  index: 7)
                    v15 (copy, index: 8)
                    v152 (copy, index: 9)
                ]]
                skin.holder.Visible = true
                skin.scale.Scale = skin.special and 1.9 or 1.5
                local scale = skin.scale
                local v157 = skin.special and 0.5 or 0.36
                local propertyTable = {Scale = 1}
                local back = Enum.EasingStyle.Back
                local newTweenInfo = TweenInfo.new
                local easingStyle = back or Enum.EasingStyle.Quad
                tweenService:Create(scale, newTweenInfo(v157, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()
                skin.ring.Visible = true
                skin.ring.Size = UDim2.fromOffset(120, 120)
                skin.ringStroke.Transparency = 0
                local ring = skin.ring
                local propertyTable2 = {Size = UDim2.fromOffset(300, 300)}
                tweenService:Create(ring, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable2):Play()
                local propertyTable3 = {Transparency = 1}
                tweenService:Create(skin.ringStroke, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable3):Play()

                if skin.special then
                    a17.Sounds.Play("Fanfare")
                    ui.Shake(v27.stage, 10, 0.35)
                    local propertyTable4 = {ImageTransparency = 0.5}
                    tweenService:Create(v27.glow, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable4):Play()

                    task.delay(
                        0.3,
                        function()
                            --[[
                              line: 445
                              upvalues:
                                v120 (copy, index: 1)
                                count (ref,  index: 2)
                                v27 (ref,  index: 3)
                                tweenService (copy, index: 4)
                            ]]
                            if v120 == count then
                                local propertyTable = {ImageTransparency = 0.72}
                                local tween = tweenService:Create(v27.glow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable)
                                tween:Play()
                            end
                        end
                    )

                    return
                end

                a17.Sounds.Play("Rank_Pop", {pitch = 0.8 * (2 ^ (function(...) return ... end)((((v15[v152] or 7) / 12))))})
            end

            task.delay(
                v154,
                function()
                    --[[
                      line: 401
                      upvalues:
                        v120 (copy, index: 1)
                        count (ref,  index: 2)
                        v155 (copy, index: 3)
                    ]]
                    if v120 == count then
                        v155()
                    end
                end
            )
        end

        local v168 = ((skinCount - 1) * 0.38) + 0.8 + 0.5

        for v169, instance in v27.cards do
            local v171 = v168 + (v169 - 1) * 0.12

            local v172 = function()
                --[[
                  line: 457
                  upvalues:
                    instance (copy, index: 1)
                    tweenService (copy, index: 2)
                    a17 (copy, index: 3)
                ]]
                instance.Visible = true
                local offset = instance.Position.X.Offset
                instance.Position = UDim2.fromOffset(offset, 674)
                local propertyTable = {Position = UDim2.fromOffset(offset, 594)}
                local back = Enum.EasingStyle.Back
                local newTweenInfo = TweenInfo.new
                local easingStyle = back or Enum.EasingStyle.Quad
                tweenService:Create(instance, newTweenInfo(0.4, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()
                a17.Sounds.Play("Whoosh", {volume = 0.3})
            end

            task.delay(
                v171,
                function()
                    --[[
                      line: 401
                      upvalues:
                        v120 (copy, index: 1)
                        count (ref,  index: 2)
                        v172 (copy, index: 3)
                    ]]
                    if v120 == count then
                        v172()
                    end
                end
            )
        end

        local v178 = v168 + 0.55

        local v179 = function()
            --[[
              line: 465
              upvalues:
                v27 (ref,  index: 1)
                ui (copy, index: 2)
                v30 (ref,  index: 3)
                playing (ref,  index: 4)
            ]]
            for _, v181 in {v27.playBtn, v27.chBtn, v27.goBtn} do
                v181.Instance.Visible = true
                ui.Pop(v181.Instance, 0.7)
            end

            v30 = nil
            playing = false
        end

        task.delay(
            v178,
            function()
                --[[
                  line: 401
                  upvalues:
                    v120 (copy, index: 1)
                    count (ref,  index: 2)
                    v179 (copy, index: 3)
                ]]
                if v120 == count then
                    v179()
                end
            end
        )
    end

    menuManager.Register(
        "News",
        {
            open = (function()
                --[[
                  name: open
                  line: 476
                  upvalues:
                    build (copy, index: 1)
                    v31 (ref,  index: 2)
                    localPlayer (copy, index: 3)
                    News (copy, index: 4)
                    a17 (copy, index: 5)
                    ui2 (ref,  index: 6)
                    ui (copy, index: 7)
                    lighting (copy, index: 8)
                    tweenService (copy, index: 9)
                    v27 (ref,  index: 10)
                    renderSteppedConnection (ref,  index: 11)
                    runService (copy, index: 12)
                    play (copy, index: 13)
                    count2 (ref,  index: 14)
                    Skins (copy, index: 15)
                    RankArt (copy, index: 16)
                    weaponIcon (copy, index: 17)
                ]]
                build()
                v31 = localPlayer:GetAttribute("News") or News.CURRENT
                a17.SetHudHidden("News", true)

                if not ui2 or not ui2.Parent then
                    ui2 = ui.new("BlurEffect", {Name = "TR_NewsBlur", Size = 0, Parent = lighting})
                end

                local propertyTable = {Size = 16}
                tweenService:Create(ui2, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()

                if a17.TopbarSettings and type(a17.TopbarSettings.SetHidden) == "function" then
                    pcall(a17.TopbarSettings.SetHidden, "News", true)
                end

                v27.root.Visible = true

                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                end

                renderSteppedConnection = runService.RenderStepped:Connect(
                    function(deltaTime: number)
                        --[[
                          line: 489
                          upvalues:
                            v27 (ref, index: 1)
                        ]]
                        v27.rays.Rotation = (v27.rays.Rotation + (deltaTime * 6)) % 360
                        v27.raysThin.Rotation = (v27.raysThin.Rotation - (deltaTime * 3.5)) % 360
                    end
                )

                play()
                count2 += 1
                local v184 = count2
                local cycle = v27 and v27.cycle
                local rankSkins = Skins.RANK_SKINS

                if cycle and #rankSkins ~= 0 then
                    task.spawn(
                        function()
                            --[[
                              line: 331
                              upvalues:
                                v184 (copy, index: 1)
                                count2 (ref,  index: 2)
                                cycle (copy, index: 3)
                                rankSkins (copy, index: 4)
                                RankArt (copy, index: 5)
                                weaponIcon (copy, index: 6)
                                tweenService (copy, index: 7)
                            ]]
                            while v184 == count2 do
                                cycle.i = (cycle.i % #rankSkins) + 1
                                local rankSkin = rankSkins[cycle.i]
                                RankArt.SetEmblem(cycle.emblem, rankSkin.rank)
                                cycle.light.ImageColor3 = RankArt.Color(rankSkin.rank):Lerp(Color3.new(1, 1, 1), 0.15)
                                weaponIcon.Set(cycle.gun, rankSkin.weapon, {outline = false, glow = false, skin = rankSkin.id})
                                cycle.scale.Scale = 0.7
                                local scale = cycle.scale
                                local propertyTable = {Scale = 1}
                                local back = Enum.EasingStyle.Back
                                local newTweenInfo = TweenInfo.new
                                local easingStyle = back or Enum.EasingStyle.Quad
                                tweenService:Create(scale, newTweenInfo(0.3, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()
                                task.wait(1.3)
                            end
                        end
                    )
                end
            end),
            close = (function(a193)
                --[[
                  name: close
                  line: 496
                  upvalues:
                    count (ref,  index: 1)
                    count2 (ref,  index: 2)
                    v30 (ref,  index: 3)
                    playing (ref,  index: 4)
                    renderSteppedConnection (ref,  index: 5)
                    a17 (copy, index: 6)
                    ui2 (ref,  index: 7)
                    tweenService (copy, index: 8)
                    v31 (ref,  index: 9)
                    v27 (ref,  index: 10)
                ]]
                count += 1
                count2 += 1
                v30 = nil
                playing = false

                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                    renderSteppedConnection = nil
                end

                a17.SetHudHidden("News", false)

                if ui2 then
                    local instance = ui2
                    ui2 = nil
                    local propertyTable = {Size = 0}
                    local tween = tweenService:Create(instance, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable)
                    tween:Play()
                    tween.Completed:Connect(
                        function()
                            --[[
                              line: 303
                              upvalues:
                                instance (copy, index: 1)
                            ]]
                            instance:Destroy()
                        end
                    )
                end

                if a17.TopbarSettings and type(a17.TopbarSettings.SetHidden) == "function" then
                    pcall(a17.TopbarSettings.SetHidden, "News", false)
                end

                if v31 then
                    a17.Remotes.Fire("NewsAction", "Seen", v31)
                    v31 = nil
                end

                if v27 then
                    v27.root.Visible = false
                end
            end),
            select = (function()
                --[[
                  name: select
                  line: 515
                  upvalues:
                    v27 (ref, index: 1)
                ]]
                if v27 then
                    return v27.playBtn.Instance
                end

                return nil
            end),
            back = (function()
                --[[
                  name: back
                  line: 519
                  upvalues:
                    playing (ref, index: 1)
                ]]
                return playing
            end)
        }
    )

    local function lobbyQuiet()
        --[[
          name: lobbyQuiet
          line: 526
          upvalues:
            state (copy, index: 1)
            menuManager (copy, index: 2)
            a17 (copy, index: 3)
            localPlayer (copy, index: 4)
        ]]
        local v198 = not state.InMatch()
            and not menuManager.IsOpen()
            and not a17.IsHudHiddenFor("Reveal")
            and not a17.IsHudHiddenFor("RankUp")
            and not a17.IsHudHiddenFor("MatchEnd")
            and not a17.IsHudHiddenFor("Celebrate")
            and not a17.IsHudHiddenFor("Intro")
            and localPlayer:GetAttribute("WelcomeCard") ~= true
            and localPlayer:GetAttribute("Teleporting") ~= true
            and localPlayer:GetAttribute("Queued") ~= true
            and localPlayer.Character ~= nil
        return v198
    end

    local waiting = false

    local function maybeShow()
        --[[
          name: maybeShow
          line: 540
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
                          line: 545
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
                                    menuManager.Open("News")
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
                      line: 545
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
                                menuManager.Open("News")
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

    a17.ShowNews = function()
        --[[
          line: 566
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Open("News")
    end

    a17.Debug.news = function(a211)
        --[[
          line: 569
          upvalues:
            menuManager (copy, index: 1)
            v30 (ref,  index: 2)
            localPlayer (copy, index: 3)
            waiting (ref,  index: 4)
            News (copy, index: 5)
            playing (ref,  index: 6)
        ]]
        if a211 == "open" then
            menuManager.Open("News")
        elseif a211 == "skip" and v30 then
            v30()
        elseif a211 == "close" then
            menuManager.Close("News")
        end

        return {attr = localPlayer:GetAttribute("News") or false, open = menuManager.IsOpen("News"), waiting = waiting, item = News.CURRENT, playing = playing}
    end
end

return v11