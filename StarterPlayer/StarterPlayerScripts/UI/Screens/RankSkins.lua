local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local lighting = game:GetService("Lighting")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local shared = replicatedStorage:WaitForChild("Shared")
local Skins = require(shared:WaitForChild("Skins"))
local Weapons = require(shared:WaitForChild("Weapons"))
local Ranks = require(shared:WaitForChild("Ranks"))
local RankArt = require(script.Parent.Parent:WaitForChild("RankArt"))
local v11 = {}
local targetValue = Color3.fromRGB(255, 206, 92)
local backgroundColor3 = Color3.fromRGB(214, 140, 34)
local v14 = {0, 2, 4, 5, 7, 9, 11}

function v11.Init(a15)
    --[[
      name: Init
      line: 35
      upvalues:
        players (copy, index: 1)
        tweenService (copy, index: 2)
        targetValue (copy, index: 3)
        backgroundColor3 (copy, index: 4)
        Skins (copy, index: 5)
        RankArt (copy, index: 6)
        Weapons (copy, index: 7)
        Ranks (copy, index: 8)
        v14 (copy, index: 9)
        lighting (copy, index: 10)
        runService (copy, index: 11)
    ]]
    local ui = a15.UI
    local theme = a15.Theme
    local state = a15.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local assets = ui.Assets
    local weaponIcon = a15.WeaponIcon
    local menuManager = a15.MenuManager
    local skins = a15.Skins
    local localPlayer = players.LocalPlayer
    local v26 = nil
    local count = 0
    local playing = false
    local v29 = nil
    local renderSteppedConnection = nil
    local v31 = {}
    local v32 = false

    local function tw(instance: Instance, a35: number?, propertyTable, a37)
        --[[
          name: tw
          line: 52
          upvalues:
            tweenService (copy, index: 1)
        ]]
        local newTweenInfo = TweenInfo.new
        local v39 = a37 or Enum.EasingStyle.Quad
        local tween = tweenService:Create(instance, newTweenInfo(a35, v39, Enum.EasingDirection.Out), propertyTable)
        tween:Play()

        return tween
    end

    local function close()
        --[[
          name: close
          line: 58
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("RankSkins")
    end

    local function build()
        --[[
          name: build
          line: 62
          upvalues:
            v26 (ref,  index: 1)
            ui (copy, index: 2)
            a15 (copy, index: 3)
            colors (copy, index: 4)
            assets (copy, index: 5)
            targetValue (copy, index: 6)
            theme (copy, index: 7)
            backgroundColor3 (copy, index: 8)
            fonts (copy, index: 9)
            Skins (copy, index: 10)
            v31 (ref,  index: 11)
            menuManager (copy, index: 12)
            close (copy, index: 13)
        ]]
        if v26 then
            return
        end

        local sg, parent = ui.Screen("TR_RankSkins", 30, a15.PlayerGui, {fullBleed = true})
        v26 = {sg = sg}
        local ui2 = ui.new("Frame", {Name = "Root", Visible = false, Size = UDim2.fromScale(1, 1), Parent = parent})
        v26.root = ui2
        v26.dim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = ui2})
        ui.new("TextButton", {Name = "Backdrop", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 2, Size = UDim2.fromScale(1, 1), Parent = ui2})
        local ui3 = ui.new("Frame", {Name = "Stage", ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(1600, 900), Parent = ui2})
        local ui4 = ui.new("UIScale", {Scale = 1, Parent = ui3})

        local function fit()
            --[[
              name: fit
              line: 74
              upvalues:
                ui (copy, index: 1)
                ui4 (copy, index: 2)
            ]]
            local v49 = ui.CanvasSize()
            ui4.Scale = math.min(1, v49.X / 1600, v49.Y / 900)
        end

        local v50 = ui.CanvasSize()
        ui4.Scale = math.min(1, v50.X / 1600, v50.Y / 900)
        ui.ScaleChanged:Connect(fit)
        ui.LayoutChanged:Connect(fit)
        v26.stage = ui3
        v26.glow = ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 330), Size = UDim2.fromOffset(1500, 1000), ImageColor3 = targetValue, Parent = ui3})
        v26.rays = ui.Image(assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 300), Size = UDim2.fromOffset(1250, 1250), ImageColor3 = targetValue, Parent = ui3})
        v26.raysThin = ui.Image(assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 1, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 300), Size = UDim2.fromOffset(1500, 1500), ImageColor3 = theme.Lighten(targetValue, 0.4), Parent = ui3})
        v26.pill = ui.new("Frame", {Name = "Pill", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 70), Size = UDim2.fromOffset(250, 46), BackgroundColor3 = backgroundColor3, ZIndex = 6, (ui.Corner(UDim.new(0.5, 0))), Parent = ui3})
        ui.new("TextLabel", {Name = "T", Text = "RANK REWARD", TextSize = 25, ZIndex = 7, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = Color3.new(1, 1, 1), Parent = v26.pill})
        v26.pillScale = ui.new("UIScale", {Scale = 1, Parent = v26.pill})
        v26.title = ui.DisplayText({Name = "Title", Text = "RANK SKINS UNLOCKED", TextSize = 104, StrokeThickness = 4, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 158), Size = UDim2.fromOffset(1500, 120), TextColor3 = Color3.new(1, 1, 1), Parent = ui3})
        ui.Gradient(theme.Lighten(targetValue, 0.45), backgroundColor3, 90).Parent = v26.title
        v26.titleScale = ui.new("UIScale", {Scale = 1, Parent = v26.title})
        v26.sub = ui.new("TextLabel", {Name = "Sub", Text = "Earned by your rank. Yours for good.", TextSize = 36, TextTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(800, 240), Size = UDim2.fromOffset(1300, 44), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = ui3})
        v26.subStroke = ui.TextStroke(colors.Void, 2, 0.35)
        v26.subStroke.Parent = v26.sub
        v26.show = ui.new("Frame", {Name = "Show", BackgroundTransparency = 1, ZIndex = 6, Size = UDim2.fromScale(1, 1), Parent = ui3})

        local function button(name: string, text: string, style: string, a55: number)
            --[[
              name: button
              line: 127
              upvalues:
                ui (copy, index: 1)
                ui3 (copy, index: 2)
            ]]
            return ui.Button({TextSize = 28, Radius = 16, Visible = false, Name = name, Text = text, Style = style, Size = UDim2.fromOffset(360, 80), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(a55, 800), Parent = ui3})
        end

        v26.lockerBtn = button("Locker", "VIEW IN LOCKER", "Dark", 604)
        v26.goBtn = button("Go", "AWESOME", "Primary", 996)

        v26.lockerBtn.Activated:Connect(
            function()
                --[[
                  line: 132
                  upvalues:
                    Skins (copy, index: 1)
                    v31 (ref,  index: 2)
                    menuManager (copy, index: 3)
                ]]
                local v56 = Skins.Get(v31[#v31])
                local open = menuManager.Open
                local v58 = {weapon = v56 and v56.weapon, skin = v56 and v56.id}
                open("Skins", v58)
            end
        )

        v26.goBtn.Activated:Connect(close)
    end

    local function layout()
        --[[
          name: layout
          line: 140
          upvalues:
            v26 (ref,  index: 1)
            v31 (ref,  index: 2)
            Skins (copy, index: 3)
            RankArt (copy, index: 4)
            ui (copy, index: 5)
            assets (copy, index: 6)
            weaponIcon (copy, index: 7)
            Weapons (copy, index: 8)
            Ranks (copy, index: 9)
            fonts (copy, index: 10)
            colors (copy, index: 11)
            targetValue (copy, index: 12)
        ]]
        local v60
        local v61

        for _, child in v26.show:GetChildren() do
            child:Destroy()
        end

        v26.cards = {}
        local length = #v31

        if not (length <= 3) then
            v60 = 20
        else
            v60 = 40
        end

        local w = math.min(380, (math.floor((1520 - (v60 * (length - 1))) / math.max(1, length))))

        if not (4 < length) then
            v61 = 1.12
        else
            v61 = 1.5
        end

        local flooredValue = math.floor(w * v61)
        local v67 = 800 - ((length * w + ((length - 1) * v60)) / 2) + w / 2
        local v68 = length <= 3

        for cardKey, v70 in v31 do
            local v71
            local v72 = Skins.Get(v70)
            local rank = v72 and v72.rank or 1
            local startValue = RankArt.Color(rank)
            local v75 = v67 + (cardKey - 1) * (w + v60)
            local ui2 = ui.new("Frame", {Visible = false, ZIndex = 7, Name = "Skin" .. cardKey, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(v75, 470), Size = UDim2.fromOffset(w, flooredValue), Parent = v26.show})
            local scale = ui.new("UIScale", {Scale = 1, Parent = ui2})
            ui.Image(assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.52), Size = UDim2.fromOffset(w * 1.1, w * 0.9), ImageColor3 = startValue, Parent = ui2})
            local v78 = v68 and 0.34 or 4 < length and 0.36 or 0.42
            local flooredValue2 = math.floor(w * v78)
            RankArt.Emblem(rank, flooredValue2, {ZIndex = 9, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Parent = ui2})
            local newUi = ui.new
            local v81 = {Name = "Icon", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5)}
            local udim2FromScale = UDim2.fromScale

            if not (4 < length) then
                v71 = 0.56
            else
                v71 = 0.55
            end

            v81.Position = udim2FromScale(0.5, v71)
            v81.Size = if 4 < length then UDim2.fromOffset(w * 1.05, w * 0.78) else UDim2.fromOffset(w * 0.92, w * 0.5)
            v81.Parent = ui2
            local ui3 = newUi("Frame", v81)

            if v72 then
                weaponIcon.Set(ui3, v72.weapon, {outline = false, glow = false, skin = v72.id})
            end

            local v84 = v72 and Weapons.Get(v72.weapon)
            local textSize = v68 and 32 or 26
            local displayText = ui.DisplayText
            local v87 = {Name = "Name", StrokeThickness = 2, ZIndex = 9, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -32), Size = UDim2.fromOffset(w + 20, textSize + 4), Text = if v72 then string.upper(v72.name) else ""}
            v87.TextSize = textSize
            v87.TextColor3 = startValue:Lerp(Color3.new(1, 1, 1), 0.2)
            v87.Parent = ui2
            displayText(v87).AutoLocalize = false
            local newUi2 = ui.new
            local v89 = {Name = "Weapon", ZIndex = 9, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.fromOffset(w + 20, 28)}
            local stringUpper = string.upper
            local v91 = not v84 and "" or v84.name
            local v92 = not (length <= 3) and "" or "  ·  " .. Ranks.Get(rank).name
            v89.Text = stringUpper(v91 .. v92)
            v89.FontFace = fonts.Heavy
            v89.TextSize = v68 and 25 or 22
            v89.TextColor3 = colors.Text
            v89.Parent = ui2
            local parent = newUi2("TextLabel", v89)
            ui.TextStroke(colors.Void, 2, 0.3).Parent = parent
            local ui4 = ui.new("Frame", {Name = "Ring", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(v75, 470), Size = UDim2.fromOffset(160, 160), BackgroundTransparency = 1, Visible = false, ZIndex = 6, (ui.Corner(UDim.new(0.5, 0))), Parent = v26.show})
            local ringStroke = ui.Stroke(startValue, 4, 0)
            ringStroke.Parent = ui4
            v26.cards[cardKey] = {holder = ui2, scale = scale, ring = ui4, ringStroke = ringStroke, w = w}
        end

        v26.title.Text = length ~= 1 and "RANK SKINS UNLOCKED" or "NEW RANK SKIN"
        local v96 = Skins.Get(v31[length])
        local startValue = if v96 and v96.rank then RankArt.Color(v96.rank) else targetValue
        v26.glow.ImageColor3 = startValue
        v26.rays.ImageColor3 = startValue:Lerp(targetValue, 0.5)
    end

    local function buttons()
        --[[
          name: buttons
          line: 206
          upvalues:
            v26 (ref, index: 1)
        ]]
        return {v26.lockerBtn, v26.goBtn}
    end

    local function showAll()
        --[[
          name: showAll
          line: 209
          upvalues:
            v26 (ref, index: 1)
            v29 (ref, index: 2)
            playing (ref, index: 3)
        ]]
        v26.dim.BackgroundTransparency = 0.18
        v26.glow.ImageTransparency = 0.72
        v26.rays.ImageTransparency = 0.8
        v26.raysThin.ImageTransparency = 0.88
        v26.pill.Visible = true
        v26.pillScale.Scale = 1
        v26.title.Visible = true
        v26.titleScale.Scale = 1
        v26.sub.TextTransparency = 0
        v26.subStroke.Transparency = 0.35

        for _, card in v26.cards do
            card.holder.Visible = true
            card.scale.Scale = 1
            card.ring.Visible = false
        end

        for _, v103 in {v26.lockerBtn, v26.goBtn} do
            v103.Instance.Visible = true
        end

        v29 = nil
        playing = false
    end

    local function play()
        --[[
          name: play
          line: 232
          upvalues:
            count (ref,  index: 1)
            playing (ref,  index: 2)
            v26 (ref,  index: 3)
            v29 (ref,  index: 4)
            showAll (copy, index: 5)
            tweenService (copy, index: 6)
            a15 (copy, index: 7)
            ui (copy, index: 8)
            v14 (copy, index: 9)
        ]]
        count += 1
        local v105 = count
        playing = true
        v26.dim.BackgroundTransparency = 1

        for _, v107 in {v26.glow, v26.rays, v26.raysThin} do
            v107.ImageTransparency = 1
        end

        v26.pill.Visible = false
        v26.title.Visible = false
        v26.sub.TextTransparency = 1
        v26.subStroke.Transparency = 1

        for _, v109 in {v26.lockerBtn, v26.goBtn} do
            v109.Instance.Visible = false
        end

        v29 = function()
            --[[
              line: 247
              upvalues:
                count (ref,  index: 1)
                showAll (copy, index: 2)
            ]]
            count += 1
            showAll()
        end

        local function at(a111: number, callback)
            --[[
              name: at
              line: 251
              upvalues:
                v105 (copy, index: 1)
                count (ref,  index: 2)
            ]]
            task.delay(
                a111,
                function()
                    --[[
                      line: 252
                      upvalues:
                        v105 (copy, index: 1)
                        count (ref,  index: 2)
                        callback (copy, index: 3)
                    ]]
                    if v105 == count then
                        callback()
                    end
                end
            )
        end

        local propertyTable = {BackgroundTransparency = 0.18}
        tweenService:Create(v26.dim, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
        local propertyTable2 = {ImageTransparency = 0.72}
        tweenService:Create(v26.glow, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable2):Play()
        local propertyTable3 = {ImageTransparency = 0.8}
        tweenService:Create(v26.rays, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable3):Play()
        local propertyTable4 = {ImageTransparency = 0.88}
        tweenService:Create(v26.raysThin, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable4):Play()

        local v117 = function()
            --[[
              line: 262
              upvalues:
                v26 (ref,  index: 1)
                tweenService (copy, index: 2)
                a15 (copy, index: 3)
            ]]
            v26.pill.Visible = true
            v26.pillScale.Scale = 0.4
            local pillScale = v26.pillScale
            local propertyTable = {Scale = 1}
            local back = Enum.EasingStyle.Back
            local newTweenInfo = TweenInfo.new
            local easingStyle = back or Enum.EasingStyle.Quad
            tweenService:Create(pillScale, newTweenInfo(0.35, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()
            a15.Sounds.Play("Whoosh")
        end

        task.delay(
            0.15,
            function()
                --[[
                  line: 252
                  upvalues:
                    v105 (copy, index: 1)
                    count (ref,  index: 2)
                    v117 (copy, index: 3)
                ]]
                if v105 == count then
                    v117()
                end
            end
        )

        local v123 = function()
            --[[
              line: 268
              upvalues:
                v26 (ref,  index: 1)
                tweenService (copy, index: 2)
                a15 (copy, index: 3)
                ui (copy, index: 4)
            ]]
            v26.title.Visible = true
            v26.titleScale.Scale = 1.9
            local titleScale = v26.titleScale
            local propertyTable = {Scale = 1}
            local back = Enum.EasingStyle.Back
            local newTweenInfo = TweenInfo.new
            local easingStyle = back or Enum.EasingStyle.Quad
            tweenService:Create(titleScale, newTweenInfo(0.32, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()
            a15.Sounds.Play("LevelUp")
            ui.Shake(v26.stage, 6, 0.25)
        end

        task.delay(
            0.3,
            function()
                --[[
                  line: 252
                  upvalues:
                    v105 (copy, index: 1)
                    count (ref,  index: 2)
                    v123 (copy, index: 3)
                ]]
                if v105 == count then
                    v123()
                end
            end
        )

        local v129 = function()
            --[[
              line: 275
              upvalues:
                v26 (ref,  index: 1)
                tweenService (copy, index: 2)
            ]]
            local propertyTable = {TextTransparency = 0}
            tweenService:Create(v26.sub, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
            local propertyTable2 = {Transparency = 0.35}
            tweenService:Create(v26.subStroke, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable2):Play()
        end

        task.delay(
            0.6,
            function()
                --[[
                  line: 252
                  upvalues:
                    v105 (copy, index: 1)
                    count (ref,  index: 2)
                    v129 (copy, index: 3)
                ]]
                if v105 == count then
                    v129()
                end
            end
        )

        local cardCount = #v26.cards
        local v133 = not (4 < cardCount) and 0.38 or 0.28

        for v134, card in v26.cards do
            local v136 = 0.8 + (v134 - 1) * v133

            local v137 = function()
                --[[
                  line: 282
                  upvalues:
                    v134 (copy, index: 1)
                    cardCount (copy, index: 2)
                    card (copy, index: 3)
                    tweenService (copy, index: 4)
                    a15 (copy, index: 5)
                    ui (copy, index: 6)
                    v26 (ref,  index: 7)
                    v105 (copy, index: 8)
                    count (ref,  index: 9)
                    v14 (copy, index: 10)
                ]]
                local v138 = v134 == cardCount
                card.holder.Visible = true
                card.scale.Scale = v138 and 1.9 or 1.5
                local scale = card.scale
                local v140 = v138 and 0.5 or 0.36
                local propertyTable = {Scale = 1}
                local back = Enum.EasingStyle.Back
                local newTweenInfo = TweenInfo.new
                local v144 = back

                if v144 then
                    v144 = card
                else
                    v144 = Enum.EasingStyle.Quad
                    v144 = card
                end

                tweenService:Create(scale, newTweenInfo(v140, v144, Enum.EasingDirection.Out), propertyTable):Play()
                v144.ring.Visible = true
                v144.ring.Size = UDim2.fromOffset(v144.w * 0.35, v144.w * 0.35)
                v144.ringStroke.Transparency = 0
                local ring = v144.ring
                local propertyTable2 = {Size = UDim2.fromOffset(v144.w * 0.85, v144.w * 0.85)}
                tweenService:Create(ring, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable2):Play()
                local propertyTable3 = {Transparency = 1}
                tweenService:Create(v144.ringStroke, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable3):Play()

                if v138 then
                    a15.Sounds.Play("Fanfare")
                    ui.Shake(v26.stage, 10, 0.35)
                    local propertyTable4 = {ImageTransparency = 0.5}
                    tweenService:Create(v26.glow, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable4):Play()

                    task.delay(
                        0.3,
                        function()
                            --[[
                              line: 296
                              upvalues:
                                v105 (copy, index: 1)
                                count (ref,  index: 2)
                                v26 (ref,  index: 3)
                                tweenService (copy, index: 4)
                            ]]
                            if v105 == count then
                                local propertyTable = {ImageTransparency = 0.72}
                                local tween = tweenService:Create(v26.glow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable)
                                tween:Play()
                            end
                        end
                    )

                    return
                end

                a15.Sounds.Play("Rank_Pop", {pitch = 0.8 * (2 ^ (function(...) return ... end)((((v14[v134] or 12) / 12))))})
            end

            task.delay(
                v136,
                function()
                    --[[
                      line: 252
                      upvalues:
                        v105 (copy, index: 1)
                        count (ref,  index: 2)
                        v137 (copy, index: 3)
                    ]]
                    if v105 == count then
                        v137()
                    end
                end
            )
        end

        local v151 = ((cardCount - 1) * v133) + 0.8 + 0.7

        local v152 = function()
            --[[
              line: 306
              upvalues:
                v26 (ref,  index: 1)
                ui (copy, index: 2)
                v29 (ref,  index: 3)
                playing (ref,  index: 4)
            ]]
            for _, v154 in {v26.lockerBtn, v26.goBtn} do
                v154.Instance.Visible = true
                ui.Pop(v154.Instance, 0.7)
            end

            v29 = nil
            playing = false
        end

        task.delay(
            v151,
            function()
                --[[
                  line: 252
                  upvalues:
                    v105 (copy, index: 1)
                    count (ref,  index: 2)
                    v152 (copy, index: 3)
                ]]
                if v105 == count then
                    v152()
                end
            end
        )
    end

    local ui2 = nil

    local function setBlur(blur)
        --[[
          name: setBlur
          line: 317
          upvalues:
            ui2 (ref,  index: 1)
            ui (copy, index: 2)
            lighting (copy, index: 3)
            tweenService (copy, index: 4)
        ]]
        if blur then
            if not ui2 or not ui2.Parent then
                ui2 = ui.new("BlurEffect", {Name = "TR_RankSkinsBlur", Size = 0, Parent = lighting})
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
                      line: 326
                      upvalues:
                        instance (copy, index: 1)
                    ]]
                    instance:Destroy()
                end
            )
        end
    end

    menuManager.Register(
        "RankSkins",
        {
            open = (function()
                --[[
                  name: open
                  line: 333
                  upvalues:
                    build (copy, index: 1)
                    v32 (ref,  index: 2)
                    v31 (ref,  index: 3)
                    skins (copy, index: 4)
                    Skins (copy, index: 5)
                    layout (copy, index: 6)
                    a15 (copy, index: 7)
                    ui2 (ref,  index: 8)
                    ui (copy, index: 9)
                    lighting (copy, index: 10)
                    tweenService (copy, index: 11)
                    v26 (ref,  index: 12)
                    renderSteppedConnection (ref,  index: 13)
                    runService (copy, index: 14)
                    play (copy, index: 15)
                ]]
                build()

                if not v32 then
                    v31 = skins.RankNew()
                end

                v32 = false

                table.sort(
                    v31,
                    function(left, right)
                        --[[
                          line: 339
                          upvalues:
                            Skins (copy, index: 1)
                        ]]
                        local v164 = Skins.Get(left)
                        local v165 = Skins.Get(right)
                        local rank = v164 and v164.rank or 0
                        local rank2 = v165 and v165.rank or 0

                        return rank < rank2
                    end
                )

                layout()
                a15.SetHudHidden("RankSkins", true)

                if not ui2 or not ui2.Parent then
                    ui2 = ui.new("BlurEffect", {Name = "TR_RankSkinsBlur", Size = 0, Parent = lighting})
                end

                local propertyTable = {Size = 16}
                tweenService:Create(ui2, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()

                if a15.TopbarSettings and type(a15.TopbarSettings.SetHidden) == "function" then
                    pcall(a15.TopbarSettings.SetHidden, "RankSkins", true)
                end

                v26.root.Visible = true

                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                end

                renderSteppedConnection = runService.RenderStepped:Connect(
                    function(deltaTime: number)
                        --[[
                          line: 353
                          upvalues:
                            v26 (ref, index: 1)
                        ]]
                        v26.rays.Rotation = (v26.rays.Rotation + (deltaTime * 6)) % 360
                        v26.raysThin.Rotation = (v26.raysThin.Rotation - (deltaTime * 3.5)) % 360
                    end
                )

                play()
            end),
            close = (function(a170)
                --[[
                  name: close
                  line: 359
                  upvalues:
                    count (ref,  index: 1)
                    v29 (ref,  index: 2)
                    playing (ref,  index: 3)
                    renderSteppedConnection (ref,  index: 4)
                    a15 (copy, index: 5)
                    ui2 (ref,  index: 6)
                    tweenService (copy, index: 7)
                    skins (copy, index: 8)
                    v26 (ref,  index: 9)
                ]]
                count += 1
                v29 = nil
                playing = false

                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                    renderSteppedConnection = nil
                end

                a15.SetHudHidden("RankSkins", false)

                if ui2 then
                    local instance = ui2
                    ui2 = nil
                    local propertyTable = {Size = 0}
                    local tween = tweenService:Create(instance, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable)
                    tween:Play()
                    tween.Completed:Connect(
                        function()
                            --[[
                              line: 326
                              upvalues:
                                instance (copy, index: 1)
                            ]]
                            instance:Destroy()
                        end
                    )
                end

                if a15.TopbarSettings and type(a15.TopbarSettings.SetHidden) == "function" then
                    pcall(a15.TopbarSettings.SetHidden, "RankSkins", false)
                end

                if 0 < #skins.RankNew() then
                    skins.MarkRankSeen()
                end

                if v26 then
                    v26.root.Visible = false
                end
            end),
            select = (function()
                --[[
                  name: select
                  line: 379
                  upvalues:
                    v26 (ref, index: 1)
                ]]
                if v26 then
                    return v26.goBtn.Instance
                end

                return nil
            end),
            back = (function()
                --[[
                  name: back
                  line: 382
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
          line: 388
          upvalues:
            state (copy, index: 1)
            menuManager (copy, index: 2)
            a15 (copy, index: 3)
            localPlayer (copy, index: 4)
        ]]
        local v175 = not state.InMatch()
            and not menuManager.IsOpen()
            and not a15.IsHudHiddenFor("Reveal")
            and not a15.IsHudHiddenFor("RankUp")
            and not a15.IsHudHiddenFor("MatchEnd")
            and not a15.IsHudHiddenFor("Celebrate")
            and not a15.IsHudHiddenFor("Intro")
            and localPlayer:GetAttribute("WelcomeCard") ~= true
            and localPlayer:GetAttribute("Teleporting") ~= true
            and localPlayer:GetAttribute("Queued") ~= true
            and localPlayer:GetAttribute("News") == nil
            and localPlayer.Character ~= nil
        return v175
    end

    local waiting = false

    local function maybeShow()
        --[[
          name: maybeShow
          line: 403
          upvalues:
            waiting (ref,  index: 1)
            skins (copy, index: 2)
            lobbyQuiet (copy, index: 3)
            menuManager (copy, index: 4)
        ]]
        if waiting or #skins.RankNew() == 0 then
            return
        end

        waiting = true

        task.spawn(
            function()
                --[[
                  line: 408
                  upvalues:
                    skins (copy, index: 1)
                    lobbyQuiet (copy, index: 2)
                    menuManager (copy, index: 3)
                    waiting (ref,  index: 4)
                ]]
                local timestamp
                local timestamp2 = os.clock()

                while 0 < #skins.RankNew() and os.clock() - timestamp2 < 600 do
                    local timestamp3

                    if lobbyQuiet() then
                        timestamp3 = timestamp or os.clock()

                        if 2.2 <= os.clock() - timestamp3 then
                            menuManager.Open("RankSkins")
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

    skins.RankNewChanged:Connect(maybeShow)
    skins.Changed:Connect(maybeShow)

    if not waiting and #skins.RankNew() ~= 0 then
        waiting = true

        task.spawn(
            function()
                --[[
                  line: 408
                  upvalues:
                    skins (copy, index: 1)
                    lobbyQuiet (copy, index: 2)
                    menuManager (copy, index: 3)
                    waiting (ref,  index: 4)
                ]]
                local timestamp
                local timestamp2 = os.clock()

                while 0 < #skins.RankNew() and os.clock() - timestamp2 < 600 do
                    local timestamp3

                    if lobbyQuiet() then
                        timestamp3 = timestamp or os.clock()

                        if 2.2 <= os.clock() - timestamp3 then
                            menuManager.Open("RankSkins")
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

    a15.Debug.rankSkins = function(a184, a185)
        --[[
          line: 430
          upvalues:
            v31 (ref,  index: 1)
            Skins (copy, index: 2)
            v32 (ref,  index: 3)
            menuManager (copy, index: 4)
            v29 (ref,  index: 5)
            skins (copy, index: 6)
            playing (ref,  index: 7)
            waiting (ref,  index: 8)
        ]]
        if a184 == "open" then
            if type(a185) == "table" then
                v31 = {}

                for _, v187 in a185 do
                    if Skins.Get(v187) then
                        table.insert(v31, v187)
                    end
                end

                v32 = true
            end

            menuManager.Open("RankSkins")
        elseif a184 == "skip" and v29 then
            v29()
        elseif a184 == "close" then
            menuManager.Close("RankSkins")
        end

        return {open = menuManager.IsOpen("RankSkins"), pending = skins.RankNew(), playing = playing, waiting = waiting}
    end
end

return v11