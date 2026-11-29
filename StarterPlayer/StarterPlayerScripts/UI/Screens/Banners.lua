local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local Tribes = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Tribes"))
local GunGame = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("GunGame"))
local v6 = {}
local Tips = require(script.Parent.Parent.Tips)

function v6.Init(a8)
    --[[
      name: Init
      line: 29
      upvalues:
        players (copy, index: 1)
        GunGame (copy, index: 2)
        Tribes (copy, index: 3)
        Tips (copy, index: 4)
        replicatedStorage (copy, index: 5)
        runService (copy, index: 6)
    ]]
    local cdFrame
    local v10
    local ui = a8.UI
    local theme = a8.Theme
    local state = a8.State
    local portraits = a8.Portraits
    local colors = theme.Colors
    local fonts = theme.Fonts
    local _ = players.LocalPlayer
    local overlay = a8.Canvas.Overlay
    local parent = ui.new("Frame", {Name = "Banners", Size = UDim2.fromScale(1, 1), Parent = overlay})
    local parent2 = ui.DisplayText({Name = "Slam", Text = "", TextSize = 100, StrokeThickness = 5, Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromOffset(900, 140), TextColor3 = colors.Text, Parent = parent})
    local uiStroke = parent2:FindFirstChildOfClass("UIStroke")
    local ui2 = ui.new("UIScale", {Name = "Scale", Parent = parent2})
    local parent3 = ui.new("TextLabel", {Name = "SlamSub", Text = "", TextSize = 30, Visible = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.36, 66), Size = UDim2.fromOffset(900, 40), FontFace = fonts.Title, TextColor3 = colors.TextDim, Parent = parent})
    ui.TextStroke(colors.Void, 2.5, 0.1).Parent = parent3
    local count = 0

    local function slamY()
        --[[
          name: slamY
          line: 71
          upvalues:
            ui (copy, index: 1)
        ]]
        if ui.Compact then
            return 0.3
        end

        return 0.36
    end

    local function subPos()
        --[[
          name: subPos
          line: 74
          upvalues:
            ui (copy, index: 1)
        ]]
        if ui.Compact then
            return (UDim2.new(0.5, 0, 0.3, 52))
        end

        return (UDim2.new(0.5, 0, 0.36, 66))
    end

    local v27 = false
    local v28 = 0
    local uiStroke2 = parent3:FindFirstChildOfClass("UIStroke")
    local v30 = {}

    local function fadeTo(a32, a33: string, a34: number, a35: number)
        --[[
          name: fadeTo
          line: 85
          upvalues:
            v30 (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local v36 = v30[a32]
        if not v36 then
            v36 = {}
            v30[a32] = v36
        end

        table.insert(v36, ui.Tween(a32, TweenInfo.new(a35), {[a33] = a34}))
    end

    local function stopFades(...)
        --[[
          name: stopFades
          line: 93
          upvalues:
            v30 (copy, index: 1)
        ]]
        local v38 = {...}

        for _, v40 in v38 do
            if const v41 = v30[v40] then
                for _, v43 in v41 do
                    v43:Cancel()
                end

                table.clear(v41)
            end
        end
    end

    local function pinSub(text, a46)
        --[[
          name: pinSub
          line: 104
          upvalues:
            v28 (ref,  index: 1)
            parent3 (copy, index: 2)
            colors (copy, index: 3)
            v27 (ref,  index: 4)
            stopFades (copy, index: 5)
            uiStroke2 (copy, index: 6)
            ui (copy, index: 7)
            theme (copy, index: 8)
            fadeTo (copy, index: 9)
        ]]
        v28 += 1
        local v47 = v28

        if not text then
            if v27 then
                v27 = false
                fadeTo(parent3, "TextTransparency", 1, 0.2)
                fadeTo(uiStroke2, "Transparency", 1, 0.2)

                task.delay(
                    0.21,
                    function()
                        --[[
                          line: 122
                          upvalues:
                            v47 (copy, index: 1)
                            v28 (ref,  index: 2)
                            v27 (ref,  index: 3)
                            parent3 (copy, index: 4)
                        ]]
                        if v47 == v28 and not v27 then
                            parent3.Visible = false
                        end
                    end
                )
            end

            return
        end

        parent3.TextColor3 = a46 or colors.TextDim

        if not v27 or not parent3.Visible or parent3.Text ~= text then
            stopFades(parent3, uiStroke2)
            parent3.Text = text
            parent3.TextTransparency = 0
            uiStroke2.Transparency = 0.1
            parent3.Visible = true
            local slideIn = ui.SlideIn
            local vector2 = Vector2.new(0, 16)
            local smooth = theme.Tween.Smooth
            local udim2 = if ui.Compact then UDim2.new(0.5, 0, 0.3, 52) else UDim2.new(0.5, 0, 0.36, 66)
            slideIn(parent3, vector2, smooth, udim2)
        end

        v27 = true
    end

    local function showSlam(text: string, textColor3, text2: string, a56: number, a57: boolean)
        --[[
          name: showSlam
          line: 129
          upvalues:
            count (ref,  index: 1)
            stopFades (copy, index: 2)
            parent2 (copy, index: 3)
            uiStroke (copy, index: 4)
            parent3 (copy, index: 5)
            uiStroke2 (copy, index: 6)
            ui (copy, index: 7)
            ui2 (copy, index: 8)
            theme (copy, index: 9)
            v27 (ref,  index: 10)
            colors (copy, index: 11)
            fadeTo (copy, index: 12)
        ]]
        count += 1
        local v58 = count
        stopFades(parent2, uiStroke, parent3, uiStroke2)
        parent2.Text = text
        parent2.TextColor3 = textColor3
        local udim2FromScale = UDim2.fromScale
        local v60 = ui.Compact and 0.3 or 0.36
        parent2.Position = udim2FromScale(0.5, v60)
        local scale = a57 ~= false and 1.2 or 0.84
        parent2.TextTransparency = 0
        uiStroke.Transparency = 0
        parent2.Visible = true
        ui2.Scale = scale * 1.8
        ui.Tween(ui2, theme.Tween.Slam, {Scale = scale})

        if not v27 then
            parent3.Visible = text2 ~= nil

            if text2 then
                parent3.Text = text2
                parent3.TextColor3 = colors.TextDim
                parent3.TextTransparency = 0
                uiStroke2.Transparency = 0.1
                local slideIn = ui.SlideIn
                local vector2 = Vector2.new(0, 16)
                local smooth = theme.Tween.Smooth
                local udim2 = if ui.Compact then UDim2.new(0.5, 0, 0.3, 52) else UDim2.new(0.5, 0, 0.36, 66)
                slideIn(parent3, vector2, smooth, udim2)
            end
        end

        task.delay(
            (a56 or 0.8),
            function()
                --[[
                  line: 152
                  upvalues:
                    v58 (copy, index: 1)
                    count (ref,  index: 2)
                    fadeTo (copy, index: 3)
                    parent2 (copy, index: 4)
                    uiStroke (copy, index: 5)
                    v27 (ref,  index: 6)
                    parent3 (copy, index: 7)
                    uiStroke2 (copy, index: 8)
                ]]
                if v58 ~= count then
                    return
                end

                fadeTo(parent2, "TextTransparency", 1, 0.25)
                fadeTo(uiStroke, "Transparency", 1, 0.25)

                if not v27 then
                    fadeTo(parent3, "TextTransparency", 1, 0.25)
                    fadeTo(uiStroke2, "Transparency", 1, 0.25)
                end

                task.delay(
                    0.26,
                    function()
                        --[[
                          line: 162
                          upvalues:
                            v58 (copy, index: 1)
                            count (ref,  index: 2)
                            parent2 (copy, index: 3)
                            v27 (ref,  index: 4)
                            parent3 (copy, index: 5)
                        ]]
                        if v58 == count then
                            parent2.Visible = false

                            if not v27 then
                                parent3.Visible = false
                            end
                        end
                    end
                )
            end
        )
    end

    local function hideSlam()
        --[[
          name: hideSlam
          line: 172
          upvalues:
            count (ref,  index: 1)
            stopFades (copy, index: 2)
            parent2 (copy, index: 3)
            uiStroke (copy, index: 4)
            v27 (ref,  index: 5)
            parent3 (copy, index: 6)
        ]]
        count += 1
        stopFades(parent2, uiStroke)
        parent2.Visible = false

        if not v27 then
            parent3.Visible = false
        end
    end

    local v67 = nil
    local count2 = 0
    local v69 = {}

    local function recordLook(a71)
        --[[
          name: recordLook
          line: 187
          upvalues:
            v69 (copy, index: 1)
        ]]
        local v72 = {}
        local descendants = a71:GetDescendants()
        table.insert(descendants, a71)

        for _, descendant in descendants do
            local v76 = {}

            if descendant:IsA("GuiObject") and descendant.BackgroundTransparency < 1 then
                v76.BackgroundTransparency = descendant.BackgroundTransparency
            end

            if (descendant:IsA("TextLabel") or descendant:IsA("TextButton")) and descendant.TextTransparency < 1 then
                v76.TextTransparency = descendant.TextTransparency
            elseif (descendant:IsA("ImageLabel") or descendant:IsA("ViewportFrame"))
                and descendant.ImageTransparency < 1
            then
                v76.ImageTransparency = descendant.ImageTransparency
            elseif descendant:IsA("UIStroke") and descendant.Transparency < 1 then
                v76.Transparency = descendant.Transparency
            end

            if next(v76) then
                v72[descendant] = v76
            end
        end

        v69[a71] = v72
    end

    local function setFade(a78, a79)
        --[[
          name: setFade
          line: 210
          upvalues:
            v69 (copy, index: 1)
        ]]
        local v80 = v69[a78] or {}

        for v81, v82 in v80 do
            for v83, v84 in v82 do
                v81[v83] = v84 + ((1 - v84) * a79)
            end
        end
    end

    local TribeEmblem = require(script.Parent.Parent:WaitForChild("TribeEmblem"))
    TribeEmblem.Init(ui)
    local v86 = {}
    Color3.fromRGB(255, 214, 110)
    local gold = colors.Gold

    local function buildFfa(parent)
        --[[
          name: buildFfa
          line: 226
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            fonts (copy, index: 3)
            GunGame (copy, index: 4)
            gold (copy, index: 5)
            theme (copy, index: 6)
            recordLook (copy, index: 7)
        ]]
        local parent2 = ui.new("Frame", {Name = "Ffa", Visible = false, ZIndex = 1, Size = UDim2.fromScale(1, 1), Parent = parent})
        ui.new("Frame", {Name = "Backdrop", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.06, (ui.Gradient(Color3.fromRGB(58, 34, 16), Color3.fromRGB(12, 12, 18), 90)), Parent = parent2})
        ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.86, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.2), Size = UDim2.fromOffset(980, 980), ImageColor3 = Color3.fromRGB(255, 176, 70), Parent = parent2})
        ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.72, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.18), Size = UDim2.fromOffset(900, 360), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = Color3.fromRGB(255, 150, 60), Parent = parent2})
        local parent3 = ui.new("Frame", {Name = "Head", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.06), Size = UDim2.fromOffset(900, 150), Parent = parent2})
        local parent4 = ui.DisplayText({Name = "Title", Text = "GUN GAME", TextSize = 92, StrokeThickness = 5, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(900, 100), TextColor3 = colors.Text, Parent = parent3})
        ui.Gradient(Color3.fromRGB(255, 238, 180), Color3.fromRGB(240, 164, 46), 90).Parent = parent4
        local parent5 = ui.new("TextLabel", {Name = "Sub", Text = "FREE FOR ALL", TextSize = 24, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 100), Size = UDim2.fromOffset(900, 28), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent3})
        ui.TextStroke(colors.Void, 2, 0.25).Parent = parent5
        local newUi = ui.new
        local list = ui.List
        local horizontal = Enum.FillDirection.Horizontal
        local parent6 = newUi("Frame", {Name = "Ladder", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.26), Size = UDim2.fromOffset(900, 64), (list(horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent2})

        for layoutOrder, weapon in GunGame.LADDER do
            local v100, v101
            local v102 = layoutOrder == #GunGame.LADDER
            local newUi2 = ui.new
            local v104 = {Name = "W" .. layoutOrder}
            local udim2FromOffset = UDim2.fromOffset
            local v106 = v102 and 60 or 52
            local v107 = v102 and 60 or 52
            v104.Size = udim2FromOffset(v106, v107)
            v104.LayoutOrder = layoutOrder
            v104.BackgroundColor3 = if v102 then Color3.fromRGB(78, 56, 14) else Color3.fromRGB(26, 28, 36)
            v104.BackgroundTransparency = 0.15
            local v108 = ui.Corner(12)
            local stroke = ui.Stroke
            local v110 = if v102 then gold else colors.Stroke
            local v111 = v102 and 2.5 or 1

            if v102 then
                v100 = 0.1
                v101 = v108
            else
                v100 = 0.7
                v101 = v108
            end

            v104[1], v104[2] = v101, (stroke(v110, v111, v100))
            v104.Parent = parent6
            local parent7 = newUi2("Frame", v104)
            ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.92, 0.92), Parent = parent7})
            parent7:SetAttribute("Weapon", weapon)
        end

        local parent8 = ui.new("TextLabel", {Name = "Cap", Text = "A KILL TAKES YOU TO THE NEXT WEAPON  ·  A KILL WITH THE LAST ONE WINS", TextSize = 17, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.26, 70), Size = UDim2.fromOffset(900, 22), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = parent2})
        ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent8
        local parent9 = ui.new("Frame", {Name = "Fighters", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromOffset(1100, 200), (ui.List(Enum.FillDirection.Horizontal, 22, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)), Parent = parent2})

        for layoutOrder = 1, 6 do
            local parent10 = ui.new("Frame", {Name = "F" .. layoutOrder, Size = UDim2.fromOffset(150, 196), LayoutOrder = layoutOrder, Parent = parent9})
            local parent11 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), Parent = parent10})
            ui.new("ImageLabel", {Name = "Img", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(132, 132), BackgroundColor3 = theme.Darken(colors.Enemy, 0.6), BackgroundTransparency = 0.1, ScaleType = Enum.ScaleType.Crop, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Enemy, 3, 0)), Parent = parent11})
            local parent12 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 20, Position = UDim2.fromOffset(-10, 138), Size = UDim2.new(1, 20, 0, 26), FontFace = fonts.Heavy, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent11})
            ui.TextStroke(colors.Void, 1.5, 0.2).Parent = parent12
            ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 15, Position = UDim2.fromOffset(0, 164), Size = UDim2.new(1, 0, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = parent11})
            recordLook(parent11)
        end

        recordLook(parent3)
        recordLook(parent6)
        recordLook(parent8)
    end

    local function buildIntro()
        --[[
          name: buildIntro
          line: 304
          upvalues:
            ui (copy, index: 1)
            parent (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            fonts (copy, index: 5)
            TribeEmblem (copy, index: 6)
            v86 (ref,  index: 7)
            recordLook (copy, index: 8)
            buildFfa (copy, index: 9)
        ]]
        local parent2 = ui.new("Frame", {Name = "Intro", Visible = false, Size = UDim2.fromScale(1, 1), Parent = parent})

        for index = 1, 2 do
            local name
            local v123 = if index == 1 then colors.Ally else colors.Enemy
            local newUi = ui.new
            local v125 = {}

            if index == 1 then
                name = "Left"
            else
                name = "Right"
            end

            v125.Name = name
            local v126 = Vector2.new
            local v127 = index ~= 1 and 1 or 0
            v125.AnchorPoint = v126(v127, 0)
            v126 = UDim2.fromScale
            local v128 = index ~= 1 and 1 or 0
            v125.Position = v126(v128, 0)
            v125.Size = UDim2.fromScale(0.5, 1)
            v125.BackgroundColor3 = Color3.new(1, 1, 1)
            v125.BackgroundTransparency = 0.08
            v125.ClipsDescendants = true
            local gradient = ui.Gradient
            local v130 = theme.Darken(v123, 0.45)
            local v131 = theme.Darken(v123, 0.82)
            local v132 = index ~= 1 and 180 or 0
            v125[1] = (gradient(v130, v131, v132))
            v125.Parent = parent2
            local parent3 = newUi("Frame", v125)
            local parent4 = ui.new("Frame", {Name = "Content", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.46), Size = UDim2.fromOffset(560, 380), Parent = parent3})
            ui.DisplayText({Name = "Tribe", Text = "WOLF", TextSize = 76, StrokeThickness = 4, Size = UDim2.new(1, 0, 0, 80), TextColor3 = theme.Lighten(v123, 0.3), Parent = parent4})
            local parent5 = ui.new("TextLabel", {Name = "Tag", Text = "3 V 3", TextSize = 22, Position = UDim2.fromOffset(0, 80), Size = UDim2.new(1, 0, 0, 30), FontFace = fonts.Title, TextColor3 = colors.TextDim, Parent = parent4})
            ui.TextStroke(colors.Void, 2, 0.3).Parent = parent5
            local parent6 = ui.new("Frame", {Name = "Fighters", Position = UDim2.fromOffset(0, 130), Size = UDim2.new(1, 0, 0, 220), (ui.List(Enum.FillDirection.Horizontal, 18, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)), Parent = parent4})

            for layoutOrder = 1, 3 do
                local parent7 = ui.new("Frame", {Name = "F" .. layoutOrder, Size = UDim2.fromOffset(150, 210), LayoutOrder = layoutOrder, Parent = parent6})
                local parent8 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), Parent = parent7})
                ui.new("ImageLabel", {Name = "Img", Size = UDim2.fromOffset(150, 150), BackgroundColor3 = theme.Darken(v123, 0.6), BackgroundTransparency = 0.1, ScaleType = Enum.ScaleType.Crop, ui.Corner(theme.Radius.Pill), (ui.Stroke(v123, 3, 0)), Parent = parent8})
                local parent9 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 21, Position = UDim2.fromOffset(-10, 156), Size = UDim2.new(1, 20, 0, 26), FontFace = fonts.Heavy, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent8})
                ui.TextStroke(colors.Void, 1.5, 0.2).Parent = parent9
                ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 15, Position = UDim2.fromOffset(0, 182), Size = UDim2.new(1, 0, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = parent8})
            end
        end

        ui.DisplayText({Name = "VS", Text = "VS", TextSize = 110, StrokeThickness = 6, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.44), Size = UDim2.fromOffset(240, 140), TextColor3 = colors.Text, Parent = parent2})
        local parent10 = ui.new("Frame", {Name = "Map", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -40), Size = UDim2.fromOffset(760, 176), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, ZIndex = 3, ui.Corner(14), (ui.Stroke(colors.Stroke, 2, 0.6)), Parent = parent2})
        ui.new("ImageLabel", {Name = "Thumb", Position = UDim2.fromOffset(9, 9), Size = UDim2.fromOffset(280, 158), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, ImageTransparency = 1, ZIndex = 3, (ui.Corner(10)), Parent = parent10})
        local parent11 = ui.new("TextLabel", {Name = "MapName", Text = "", TextSize = 38, ZIndex = 3, Position = UDim2.fromOffset(306, 14), Size = UDim2.new(1, -322, 0, 40), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent10})
        ui.TextStroke(colors.Void, 2, 0.2).Parent = parent11
        ui.new("TextLabel", {Name = "Mode", Text = "3V3 · FIRST TO 5 ROUNDS", TextSize = 18, ZIndex = 3, Position = UDim2.fromOffset(306, 56), Size = UDim2.new(1, -322, 0, 22), FontFace = fonts.Heavy, TextColor3 = colors.Accent, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent10})
        ui.new("TextLabel", {Name = "Tip", Text = "", TextSize = 19, TextWrapped = true, ZIndex = 3, Position = UDim2.fromOffset(306, 88), Size = UDim2.new(1, -322, 0, 70), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent10})
        parent11 = ui.new("Frame", {Name = "Clash", Visible = false, ZIndex = 4, Size = UDim2.fromScale(1, 1), Parent = parent2})
        ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromOffset(620, 620), ImageColor3 = Color3.fromRGB(255, 205, 110), Parent = parent11})
        local v143 = {}

        for index = 1, 2 do
            local parent12 = ui.new("Frame", {Name = "Crest" .. index, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromOffset(140, 151), ZIndex = 5, (ui.new("UIScale", {Name = "Fit"})), Parent = parent11})
            v143[index] = TribeEmblem.new(140, {ZIndex = 5, Parent = parent12})
        end

        ui.Image(ui.Assets.Fx.Flare, {Name = "Flare", ImageTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromOffset(1100, 120), ImageColor3 = Color3.fromRGB(255, 220, 150), Parent = parent11})
        ui.Image(ui.Assets.Fx.Ring, {Name = "Ring", ImageTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromOffset(60, 60), ImageColor3 = Color3.fromRGB(255, 214, 140), Parent = parent11})

        for index = 1, 8 do
            ui.Image(ui.Assets.Fx.Spark, {ImageTransparency = 1, ZIndex = 6, Name = "Spark" .. index, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromOffset(96, 18), ImageColor3 = Color3.fromRGB(255, 226, 160), Parent = parent11})
        end

        local parent13 = ui.DisplayText({Name = "Title", Text = "TRIBE CLASH", TextSize = 84, StrokeThickness = 5, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.1), Size = UDim2.fromOffset(900, 100), TextColor3 = Color3.fromRGB(255, 214, 110), Parent = parent11})
        ui.Gradient(Color3.fromRGB(255, 236, 170), Color3.fromRGB(240, 170, 50), 90).Parent = parent13
        local parent14 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 22, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.1, 50), Size = UDim2.fromOffset(900, 26), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent11})
        ui.TextStroke(colors.Void, 2, 0.25).Parent = parent14
        ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, ZIndex = 8, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(255, 206, 120), Parent = parent11})
        v86 = v143
        recordLook((parent11:FindFirstChild("Crest" .. 1)))
        recordLook((parent11:FindFirstChild("Crest" .. 2)))
        recordLook(parent13)
        recordLook((parent2:FindFirstChild("VS")))
        recordLook((parent2:FindFirstChild("Map")))
        buildFfa(parent2)
        local v149 = {parent2:FindFirstChild("Left"), parent2:FindFirstChild("Right")}

        for _, v151 in v149 do
            for index = 1, 3 do
                recordLook((v151:FindFirstChild("Content"):FindFirstChild("Fighters"):FindFirstChild("F" .. index):FindFirstChild("Inner")))
            end
        end

        return parent2
    end

    local function teamTribe(a154)
        --[[
          name: teamTribe
          line: 518
        ]]
        local v155
        local tribe
        local v157 = {}

        if type(a154) ~= "table" or type(a154.members) ~= "table" then
            v155 = {}
        else
            v155 = a154.members
        end

        tribe = nil

        for _, v159 in v155 do
            local tribe2 = v159.tribe

            if type(tribe2) == "table" then
                if type(tribe2.id) ~= "number" then
                    continue
                end

                v157[tribe2.id] = (v157[tribe2.id] or 0) + 1

                if not (2 <= v157[tribe2.id]) then
                    continue
                end

                tribe = tribe2
            end
        end

        return tribe
    end

    local function fillFfa(a162, a163)
        --[[
          name: fillFfa
          line: 534
          upvalues:
            ui (copy, index: 1)
            state (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            portraits (copy, index: 5)
            GunGame (copy, index: 6)
            a8 (copy, index: 7)
        ]]
        local v164
        local index
        local ffa = a162:FindFirstChild("Ffa")
        if not ffa then
            return false
        end

        local compact = ui.Compact
        local v168 = {}

        if type(a163) ~= "table" then
            v164 = {}
        else
            v164 = a163
        end

        for _, v170 in v164 do
            local v171

            if type(v170) ~= "table" or type(v170.members) ~= "table" then
                v171 = {}
            else
                v171 = v170.members
            end

            for _, v173 in v171 do
                table.insert(v168, v173)
            end
        end

        table.sort(
            v168,
            function(left, right)
                --[[
                  line: 547
                  upvalues:
                    state (copy, index: 1)
                ]]
                local v176 = left.id == state.MyId()
                local v177 = right.id == state.MyId()

                if v176 ~= v177 then
                    return v176
                end

                return false
            end
        )

        local v178 = compact and 96 or 132
        local fighters = ffa:FindFirstChild("Fighters")
        local udim2FromScale = UDim2.fromScale
        local v181 = compact and 0.4 or 0.42
        fighters.Position = udim2FromScale(0.5, v181)
        local uiListLayout = fighters:FindFirstChildOfClass("UIListLayout")
        local newUDim = UDim.new
        local v184 = compact and 12 or 22
        uiListLayout.Padding = newUDim(0, v184)

        for index = 1, 6 do
            local textSize
            local v186 = fighters:FindFirstChild("F" .. index)
            local v187 = v168[index]
            v186.Visible = v187 ~= nil
            v186.Size = UDim2.fromOffset(v178 + 18, v178 + 64)
            local inner = v186:FindFirstChild("Inner")
            local img = inner:FindFirstChild("Img")
            img.Size = UDim2.fromOffset(v178, v178)
            local name = inner:FindFirstChild("Name")
            local sub = inner:FindFirstChild("Sub")
            name.Position = UDim2.fromOffset(-10, v178 + 6)

            if compact then
                textSize = 17
            else
                textSize = 20
            end

            name.TextSize = textSize
            local udim2FromOffset = UDim2.fromOffset
            local v193 = compact and 28 or 32
            sub.Position = udim2FromOffset(0, v178 + v193)
            sub.TextSize = compact and 13 or 15

            if v187 then
                local v194
                local v195
                local v196 = v187.id == state.MyId()
                local v197 = if v196 then colors.Ally else colors.Enemy
                img.BackgroundColor3 = theme.Darken(v197, 0.6)

                if const uiStroke = img:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Color = v197
                    uiStroke.Thickness = v196 and 4 or 3
                end

                portraits.Apply(img, v187, 150)

                if type(v187.tribe) ~= "table" or type(v187.tribe.tag) ~= "string" then
                    v194 = ""
                else
                    v194 = "[" .. v187.tribe.tag .. "] "
                end

                name.Text = v194 .. tostring(v187.name or "?")

                if v196 then
                    v195 = colors.Accent
                else
                    v195 = colors.Text
                end

                name.TextColor3 = v195
                sub.Text = v196 and "YOU" or "LEVEL " .. tostring(v187.level or 1)
                sub.TextColor3 = if v196 then theme.Lighten(colors.Ally, 0.3) else colors.TextDim
            end
        end

        local ladder = ffa:FindFirstChild("Ladder")
        local v200 = compact and 40 or 52
        local udim2FromScale2 = UDim2.fromScale
        local _
        index = compact and 0.25 or 0.26
        ladder.Position = udim2FromScale2(0.5, index)

        for _, child in ladder:GetChildren() do
            if child:IsA("Frame") then
                local weapon = child:GetAttribute("Weapon")
                local glow = child.LayoutOrder == #GunGame.LADDER
                local v207 = if glow then v200 + 8 else v200
                child.Size = UDim2.fromOffset(v207, v207)

                if type(weapon) ~= "string" then
                    continue
                end

                a8.WeaponIcon.Set(child:FindFirstChild("Icon"), weapon, {glow = glow})
            end
        end

        local v208 = ladder:FindFirstChildOfClass("UIListLayout")
        local newUDim2 = UDim.new
        local v210 = compact and 4 or 6
        v208.Padding = newUDim2(0, v210)
        local cap = ffa:FindFirstChild("Cap")
        v208 = UDim2.new
        local v212 = compact and 0.25 or 0.26
        cap.Position = v208(0.5, 0, v212, v200 + 18)
        cap.TextSize = compact and 14 or 17
        local head = ffa:FindFirstChild("Head")
        local udim2FromScale3 = UDim2.fromScale
        index = compact and 0.03 or 0.06
        head.Position = udim2FromScale3(0.5, index)
        ui.GetScaleObj(head).Scale = compact and 0.78 or 1

        return true
    end

    local function fillIntro(a216, a217)
        --[[
          name: fillIntro
          line: 613
          upvalues:
            state (copy, index: 1)
            fillFfa (copy, index: 2)
            a8 (copy, index: 3)
            ui (copy, index: 4)
            teamTribe (copy, index: 5)
            colors (copy, index: 6)
            Tribes (copy, index: 7)
            theme (copy, index: 8)
            portraits (copy, index: 9)
            Tips (copy, index: 10)
            GunGame (copy, index: 11)
            v86 (ref,  index: 12)
        ]]
        local v218
        local mapThumb
        local v220
        local v221
        local v222 = type(a217.teams) == "table" and a217.teams
            or state.Match and state.Match.teams
            or {}
        local v223 = a217.ffa == true or a217.mode == "gungame"
        a216:SetAttribute("Ffa", v223)
        a216:FindFirstChild("Ffa").Visible = v223
        a216:FindFirstChild("Left").Visible = not v223
        a216:FindFirstChild("Right").Visible = not v223

        if v223 then
            a216:SetAttribute("Clash", false)
            a216:FindFirstChild("Clash").Visible = false
            fillFfa(a216, v222)
        end

        local v224 = state.MyTeam()
        local v225 = state.TeamSize(v222)
        local v226 = v225 == 1
        local v227 = v226
            and (state.IsDuel()
                or a217.mode == "1v1"
                or not (a8.Custom and a8.Custom.IsServer and a8.Custom.IsServer()))
        local v228 = v226 and (ui.Compact and 160 or 204) or 150
        local v229 = {teamTribe(v222[v224]), (teamTribe(v222[3 - v224]))}
        local clash = v229[1] ~= nil and v229[2] ~= nil and v229[1].id ~= v229[2].id
        a216:SetAttribute("Clash", clash)

        for v231, v232 in {v224, 3 - v224} do
            local text2
            local v234 = v231 ~= 1 and "Right" or "Left"
            local v235 = a216:FindFirstChild(v234)
            local content = v235:FindFirstChild("Content")
            local v237 = v222[v232] or {}
            local tribe = content:FindFirstChild("Tribe")
            local v239 = if v231 == 1 then colors.Ally else colors.Enemy
            local v240 = if clash then Tribes.Color(v229[v231].color1) else v239

            if const uiGradient = v235:FindFirstChildOfClass("UIGradient") then
                uiGradient.Color = ColorSequence.new(theme.Darken(v240, 0.45), theme.Darken(v240, 0.82))
            end

            tribe.AutoLocalize = not clash

            if clash then
                local stringUpper = string.upper
                local v243 = v229[v231].name or v229[v231].tag
                text2 = stringUpper((tostring(v243)))
            elseif v227 then
                text2 = v231 ~= 1 and "OPPONENT" or "YOU"
            else
                text2 = v231 ~= 1 and "ENEMY TEAM" or "YOUR TEAM"
            end

            tribe.Text = text2
            tribe.TextColor3 = theme.Lighten(v240, 0.3)

            if const tag = content:FindFirstChild("Tag") then
                if tag:GetAttribute("Default") == nil then
                    tag:SetAttribute("Default", tag.Text)
                end

                local v245 = v229[v231]

                if clash then
                    local v246
                    local text = tostring(v245.tag)

                    if v231 == 1 then
                        v246 = "YOUR TRIBE"
                    else
                        v246 = "ENEMY TRIBE"
                    end

                    tag.Text = "[" .. text .. "]  ·  " .. v246
                    tag.TextColor3 = theme.Lighten(v239, 0.35)
                else
                    local v248

                    if v245 then
                        v248 = "TRIBE  [" .. tostring(v245.tag) .. "]"
                    else
                        v248 = if v225 ~= 3 then string.format("%d V %d", v225, v225) else tostring(tag:GetAttribute("Default"))
                    end

                    tag.Text = v248
                    tag.TextColor3 = if v245 then Tribes.TextColor(v245.color1) else colors.TextDim
                end
            end

            local fighters = content:FindFirstChild("Fighters")

            for memberKey = 1, 3 do
                local textSize
                local v252 = fighters:FindFirstChild("F" .. memberKey)
                local inner = v252:FindFirstChild("Inner")
                local member = type(v237.members) == "table" and v237.members[memberKey] or nil
                v252.Visible = member ~= nil
                v252.Size = UDim2.fromOffset(v228, v228 + 60)
                local img = inner:FindFirstChild("Img")
                img.Size = UDim2.fromOffset(v228, v228)

                if const uiStroke = img:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Thickness = v226 and 4 or 3
                end

                local name = inner:FindFirstChild("Name")
                name.Position = UDim2.fromOffset(-10, v228 + 6)

                if v226 then
                    textSize = 25
                else
                    textSize = 21
                end

                name.TextSize = textSize
                local v258 = UDim2.new
                local v259 = v226 and 30 or 26
                name.Size = v258(1, 20, 0, v259)
                local sub = inner:FindFirstChild("Sub")
                v258 = UDim2.fromOffset
                local v261 = v226 and 36 or 32
                sub.Position = v258(0, v228 + v261)
                sub.TextSize = v226 and 16 or 15

                if member then
                    local v262
                    local v263
                    local apply = portraits.Apply
                    local v265 = v226 and 420 or 150
                    apply(img, member, v265)
                    local name2 = inner:FindFirstChild("Name")

                    if type(member.tribe) ~= "table" or type(member.tribe.tag) ~= "string" then
                        v262 = ""
                    else
                        v262 = "[" .. member.tribe.tag .. "] "
                    end

                    name2.Text = v262 .. tostring(member.name or "?")

                    if member.id == state.MyId() then
                        v263 = colors.Accent
                    else
                        v263 = colors.Text
                    end

                    name2.TextColor3 = v263
                    inner:FindFirstChild("Sub").Text = "LEVEL " .. tostring(member.level or 1)
                end
            end
        end

        local map = a216:FindFirstChild("Map")
        local mapName = map:FindFirstChild("MapName")
        local stringUpper = string.upper
        local mapName2 = a217.mapName or state.Match and state.Match.mapName or "ARENA"
        mapName.Text = stringUpper((tostring(mapName2)))
        local thumb = map:FindFirstChild("Thumb")
        local mapThumb2 = a217.mapThumb or state.Match and state.Match.mapThumb
        local compact = ui.Compact

        if compact then
            v218 = 200
        else
            v218 = 280
        end

        local v274 = compact and 112 or 158
        local udim2FromOffset = UDim2.fromOffset
        local v276 = compact and 640 or 760
        map.Size = udim2FromOffset(v276, v274 + 18)
        local newUDim2 = UDim2.new
        local v278 = compact and -14 or -40
        map.Position = newUDim2(0.5, 0, 1, v278)
        thumb.Size = UDim2.fromOffset(v218, v274)

        if type(mapThumb2) ~= "string" then
            mapThumb = ""
        else
            mapThumb = mapThumb2
        end

        thumb.Image = mapThumb
        thumb.Visible = thumb.Image ~= ""

        if thumb.Visible then
            if thumb.IsLoaded then
                thumb.ImageTransparency = 0
            else
                thumb.ImageTransparency = 1

                task.spawn(
                    function()
                        --[[
                          line: 719
                          upvalues:
                            a8 (copy, index: 1)
                            thumb (copy, index: 2)
                            ui (copy, index: 3)
                            theme (copy, index: 4)
                        ]]
                        a8.PreloadThumb(thumb.Image, true)

                        if thumb.Image ~= "" then
                            ui.Tween(thumb, theme.Tween.Smooth, {ImageTransparency = 0})
                        end
                    end
                )
            end
        end

        local visible = thumb.Visible

        if visible then
            v220 = v218 + 26
        else
            v220 = 16
        end

        for _, v281 in {"MapName", "Mode", "Tip"} do
            local v282 = map:FindFirstChild(v281)
            v282.Position = UDim2.fromOffset(v220, v282.Position.Y.Offset)
            v282.Size = UDim2.new(1, -(v220 + 16), 0, v282.Size.Y.Offset)
            v282.TextXAlignment = if visible then Enum.TextXAlignment.Left else Enum.TextXAlignment.Center
        end

        local tip = map:FindFirstChild("Tip")
        local next = Tips.Next
        local v285 = v223 and "gungame" or nil
        tip.Text = "TIP  ·  " .. next(v285)
        tip.Size = UDim2.new(1, -(v220 + 16), 0, v274 - 80)
        tip.TextSize = compact and 17 or 19
        local v286 = tonumber((a217 and a217.roundsToWin)) or state.RoundsToWin()
        local holder = a217 and a217.holder

        if type(holder) ~= "table" or type(holder.tag) ~= "string" then
            v221 = ""
        else
            v221 = "  ·  HELD BY [" .. holder.tag .. "]"
        end

        map:FindFirstChild("Mode").Text = if v223 then string.format("GUN GAME  ·  %d WEAPONS", GunGame.Steps()) else string.format("%dV%d  ·  BEST OF %d%s", v225, v225, (v286 * 2) - 1, v221)
        local clash2 = a216:FindFirstChild("Clash")
        clash2.Visible = clash and not v223

        if clash then
            local v289 = v229[1]
            local v290 = v86[1]
            v290:Set(v289.icon, v289.color1, v289.color2, v289.tag)
            local v291 = v229[2]
            local v292 = v86[2]
            v292:Set(v291.icon, v291.color1, v291.color2, v291.tag)
            local stringUpper2 = string.upper
            local mapName3 = a217.mapName or state.Match and state.Match.mapName or "this map"
            local uppercaseText = stringUpper2((tostring(mapName3)))
            local sub = clash2:FindFirstChild("Sub")
            local isServer = a8.Custom and a8.Custom.IsServer and a8.Custom.IsServer()
            local v298 = false

            if isServer then
                sub.Text = "CUSTOM MATCH  ·  NO GLORY AT STAKE"
                return
            end

            if type(holder) == "table" then
                if holder.id == v229[1].id then
                    v298 = true
                elseif holder.id == v229[2].id then
                    v298 = true
                end
            end

            if v298 then
                sub.Text = `[{holder.tag}] DEFENDS {uppercaseText}`
                return
            end

            if type(holder) == "table" then
                sub.Text = `{uppercaseText}  ·  HELD BY [{holder.tag}]`
                return
            end

            sub.Text = `GLORY DECIDES WHO HOLDS {uppercaseText}`
        end
    end

    local result = nil

    local function lookLock(a301: boolean)
        --[[
          name: lookLock
          line: 774
          upvalues:
            result (ref,  index: 1)
            replicatedStorage (copy, index: 2)
        ]]
        if result == nil then
            local camera = replicatedStorage:WaitForChild("Shared"):FindFirstChild("Camera")

            local success, result2 = pcall(
                function()
                    --[[
                      line: 777
                      upvalues:
                        camera (copy, index: 1)
                    ]]
                    if camera then
                        return (require(camera))
                    end

                    return nil
                end
            )

            if not success or type(result2) ~= "table" then
                result = false
            else
                result = result2
            end
        end

        if result and result.PushLookLock then
            if a301 then
                result.PushLookLock("Intro")
            else
                result.PopLookLock("Intro")
            end
        end
    end

    local function c01(a306: number)
        --[[
          name: c01
          line: 799
        ]]
        return (math.clamp(a306, 0, 1))
    end

    local function quadIn(a308)
        --[[
          name: quadIn
          line: 802
        ]]
        return a308 * a308
    end

    local function quadOut(a310)
        --[[
          name: quadOut
          line: 805
        ]]
        return 1 - ((1 - a310) * (1 - a310))
    end

    local function quartOut(a312)
        --[[
          name: quartOut
          line: 808
        ]]
        return 1 - ((1 - a312) ^ 4)
    end

    local function quintOut(a314)
        --[[
          name: quintOut
          line: 811
        ]]
        return 1 - ((1 - a314) ^ 5)
    end

    local function backOut(a316)
        --[[
          name: backOut
          line: 814
        ]]
        local v317 = a316 - 1
        return (((v317 * 2.70158) * v317) * v317) + 1 + ((v317 * 1.70158) * v317)
    end

    local function lerp(a319, a320, a321)
        --[[
          name: lerp
          line: 818
        ]]
        return a319 + ((a320 - a319) * a321)
    end

    local function newClashState(a323: number?)
        --[[
          name: newClashState
          line: 822
        ]]
        local random = Random.new((a323 or (os.clock() * 1000)))
        local sparks = {}

        for index = 1, 8 do
            sparks[index] = {a = (((index - 1) / 8) * math.pi) * 2 + random:NextNumber(-0.25, 0.25), d = random:NextNumber(170, 260), dur = random:NextNumber(0.35, 0.5)}
        end

        return {sparks = sparks}
    end

    local function clashLook(a328, a329, a330, a331)
        --[[
          name: clashLook
          line: 832
          upvalues:
            ui (copy, index: 1)
            v86 (ref,  index: 2)
            setFade (copy, index: 3)
        ]]
        local v332
        local backgroundTransparency
        local v334
        local imageTransparency
        local imageTransparency2
        local clash = a328:FindFirstChild("Clash")
        local compact = ui.Compact

        if compact then
            v332 = 0.085
        else
            v332 = 0.4
        end

        local v339 = compact and 28 or 56
        local v340 = compact and 232 or 80

        local function vis(a342)
            --[[
              name: vis
              line: 837
              upvalues:
                a330 (copy, index: 1)
            ]]
            return 1 - ((1 - a342) * (1 - a330))
        end

        local v343 = a329 - 0.45

        for index = 1, 2 do
            local scale
            local v346 = clash:FindFirstChild("Crest" .. index)
            local v347 = index ~= 1 and 1 or -1
            local startValue = UDim2.new((v347 * 0.62) + 0.5, 0, v332, 0)
            local udim2 = UDim2.new(0.5, v347 * v339, v332, 0)
            local targetValue = UDim2.new(0.5, v347 * v340, v332, 0)

            if not (v343 < 0) then
                v346.Position = udim2:Lerp(targetValue, 1 - ((1 - math.clamp(v343 / 0.45, 0, 1)) ^ 5))
                v346.Rotation = 0
            else
                local clampedValue = math.clamp((a329 - 0.09) / 0.36, 0, 1)
                local alpha = clampedValue * clampedValue
                v346.Position = startValue:Lerp(udim2, alpha)
                v346.Rotation = v347 * 18 * (1 - alpha)
            end

            v346:FindFirstChild("Fit").Scale = compact and 0.5 or 1
            local scaleObj = ui.GetScaleObj(v86[index].Instance)

            if not (v343 < 0) then
                local v354 = math.clamp(v343 / 0.35, 0, 1) - 1
                scale = ((((v354 * 2.70158) * v354) * v354) + 1 + ((v354 * 1.70158) * v354)) * -0.17999999999999994 + 1.18
            else
                scale = 1
            end

            scaleObj.Scale = scale
            setFade(v346, a330)
        end

        local flash = clash:FindFirstChild("Flash")

        if not (v343 < 0) then
            local clampedValue = math.clamp(v343 / 0.32, 0, 1)
            backgroundTransparency = 1 - (1 - (((1 - ((1 - clampedValue) * (1 - clampedValue))) * 0.5) + 0.5)) * (1 - a330)
        else
            backgroundTransparency = 1
        end

        flash.BackgroundTransparency = backgroundTransparency
        local ring = clash:FindFirstChild("Ring")
        local v358 = 1 - (1 - math.clamp(v343 / 0.55, 0, 1)) ^ 4

        if compact then
            v334 = 380
        else
            v334 = 640
        end

        ring.Position = UDim2.fromScale(0.5, v332)
        ring.Size = UDim2.fromOffset(((v334 - 60) * v358) + 60, ((v334 - 60) * v358) + 60)
        ring.ImageTransparency = v343 < 0 and 1 or 1 - (1 - ((v358 * 0.95) + 0.05)) * (1 - a330)
        local flare = clash:FindFirstChild("Flare")
        local v360 = 1 - (1 - math.clamp(v343 / 0.5, 0, 1)) ^ 4
        flare.Position = UDim2.fromScale(0.5, v332)
        flare.Size = UDim2.fromOffset((v360 * 1060) + 240, (v360 * 40) + 90)

        if not (v343 < 0) then
            imageTransparency = 1 - (1 - v360) * (1 - a330)
        else
            imageTransparency = 1
        end

        flare.ImageTransparency = imageTransparency

        for v361, spark in a331.sparks do
            local v363
            local imageTransparency3
            local v365 = clash:FindFirstChild("Spark" .. v361)
            local v366 = 1 - (1 - math.clamp(v343 / spark.dur, 0, 1)) ^ 4
            local d = spark.d

            if compact then
                v363 = 0.6
            else
                v363 = 1
            end

            local v368 = d * v363 * v366
            v365.Rotation = math.deg(spark.a)
            v365.Position = UDim2.new(0.5, math.cos(spark.a) * v368, v332, math.sin(spark.a) * v368)
            v365.Size = UDim2.fromOffset((v366 * -70) + 110, (v366 * -10) + 18)

            if not (v343 < 0) then
                imageTransparency3 = 1 - (1 - v366) * (1 - a330)
            else
                imageTransparency3 = 1
            end

            v365.ImageTransparency = imageTransparency3
        end

        local vector2 = Vector2.zero

        if 0 <= v343 and v343 < 0.14 then
            vector2 = ({Vector2.new(10, -6), Vector2.new(-8, 5), Vector2.new(5, 3), Vector2.new(-3, -2)})[math.floor(v343 / 0.035) + 1]
        end

        a328.Position = UDim2.fromOffset(vector2.X, vector2.Y)
        local rays = clash:FindFirstChild("Rays")
        rays.Position = UDim2.fromScale(0.5, v332)
        rays.Size = if compact then UDim2.fromOffset(380, 380) else UDim2.fromOffset(620, 620)

        if not (v343 < 0) then
            local clampedValue = math.clamp(v343 / 0.6, 0, 1)
            imageTransparency2 = 1 - (1 - (((1 - ((1 - clampedValue) * (1 - clampedValue))) * 0.20000000000000007) + 0.35)) * (1 - a330)
        else
            imageTransparency2 = 1
        end

        rays.ImageTransparency = imageTransparency2
        rays.Rotation = math.clamp(v343 / 6, 0, 1) * 40
        local title = clash:FindFirstChild("Title")
        title.Visible = 0 <= v343
        local udim2FromScale = UDim2.fromScale
        local v374 = compact and 0.085 or 0.1
        title.Position = udim2FromScale(0.5, v374)
        title.TextSize = compact and 54 or 84
        local scaleObj = ui.GetScaleObj(title)
        local v376 = math.clamp(v343 / 0.28, 0, 1) - 1
        scaleObj.Scale = (((((v376 * 2.70158) * v376) * v376) + 1 + ((v376 * 1.70158) * v376)) * -1.2000000000000002) + 2.2
        setFade(title, a330)
        local sub = clash:FindFirstChild("Sub")
        sub.Visible = not compact
        local clampedValue = math.clamp((v343 - 0.15) / 0.3, 0, 1)
        local v379 = 1 - (1 - clampedValue) * (1 - clampedValue)
        sub.TextTransparency = 1 - ((1 - (1 - v379)) * (1 - a330))

        if const uiStroke = sub:FindFirstChildOfClass("UIStroke") then
            uiStroke.Transparency = 1 - ((1 - ((v379 * -0.75) + 1)) * (1 - a330))
        end
    end

    local v381 = nil

    local function stopClash()
        --[[
          name: stopClash
          line: 912
          upvalues:
            v381 (ref, index: 1)
        ]]
        if v381 then
            v381.conn:Disconnect()
            v381 = nil
        end
    end

    local function playClash(a384)
        --[[
          name: playClash
          line: 918
          upvalues:
            v381 (ref,  index: 1)
            newClashState (copy, index: 2)
            a8 (copy, index: 3)
            runService (copy, index: 4)
            clashLook (copy, index: 5)
        ]]
        if v381 then
            v381.conn:Disconnect()
            v381 = nil
        end

        local v385 = newClashState()
        local timestamp = os.clock()
        local v387 = false
        a8.Sounds.Play("UI/Whoosh")
        local v388 = {}

        v388.conn = runService.RenderStepped:Connect(
            function()
                --[[
                  line: 925
                  upvalues:
                    timestamp (copy, index: 1)
                    v387 (ref,  index: 2)
                    a8 (copy, index: 3)
                    v388 (copy, index: 4)
                    clashLook (copy, index: 5)
                    a384 (copy, index: 6)
                    v385 (copy, index: 7)
                    v381 (ref,  index: 8)
                ]]
                local timestamp2 = os.clock()
                local elapsedTime = timestamp2 - timestamp

                if not v387 and 0.45 <= elapsedTime then
                    v387 = true
                    a8.Sounds.Play("Match/Tribe_Clash")
                end

                local v391 = not v388.outAt and 0 or math.clamp((timestamp2 - v388.outAt) / 0.2, 0, 1)
                clashLook(a384, elapsedTime, v391, v385)

                if 1 <= v391 and v381 then
                    v381.conn:Disconnect()
                    v381 = nil
                end
            end
        )

        v381 = v388
        clashLook(a384, 0, 0, v385)
    end

    local function hideIntro(a393: nil)
        --[[
          name: hideIntro
          line: 942
          upvalues:
            count2 (ref,  index: 1)
            lookLock (copy, index: 2)
            v67 (ref,  index: 3)
            a8 (copy, index: 4)
            v381 (ref,  index: 5)
            ui (copy, index: 6)
        ]]
        count2 += 1
        lookLock(false)
        local v394 = v67

        if not v394 or not v394.Visible then
            return
        end

        a8.SetHudHidden("Intro", false)

        if a393 then
            if v381 then
                v381.conn:Disconnect()
                v381 = nil
            end

            v394.Visible = false

            return
        end

        local v395 = count2
        local left = v394:FindFirstChild("Left")
        local right = v394:FindFirstChild("Right")
        ui.Tween(left, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.fromScale(-0.55, 0)})
        ui.Tween(right, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.fromScale(1.55, 0)})
        ui.FadeOut(v394:FindFirstChild("VS"), TweenInfo.new(0.2))
        ui.FadeOut(v394:FindFirstChild("Map"), TweenInfo.new(0.2))

        if v394:GetAttribute("Ffa") == true then
            local ffa = v394:FindFirstChild("Ffa")

            for _, v400 in {"Head", "Ladder", "Cap"} do
                ui.FadeOut(ffa:FindFirstChild(v400), TweenInfo.new(0.22))
            end

            for _, child in ffa:FindFirstChild("Fighters"):GetChildren() do
                if const inner = child:FindFirstChild("Inner") then
                    ui.FadeOut(inner, TweenInfo.new(0.22))
                end
            end

            local v404 = {BackgroundTransparency = 1}
            ui.Tween(ffa:FindFirstChild("Backdrop"), TweenInfo.new(0.34, Enum.EasingStyle.Quad), v404)

            for _, v406 in {"Rays", "Glow"} do
                local v407 = {ImageTransparency = 1}
                ui.Tween(ffa:FindFirstChild(v406), TweenInfo.new(0.3), v407)
            end
        end

        if v381 then
            v381.outAt = os.clock()
        end

        task.delay(
            0.36,
            function()
                --[[
                  line: 982
                  upvalues:
                    v395 (copy, index: 1)
                    count2 (ref,  index: 2)
                    v394 (copy, index: 3)
                ]]
                if v395 == count2 then
                    v394.Visible = false
                end
            end
        )
    end

    local function showIntro(a409)
        --[[
          name: showIntro
          line: 989
          upvalues:
            v67 (ref,  index: 1)
            buildIntro (copy, index: 2)
            fillIntro (copy, index: 3)
            count2 (ref,  index: 4)
            a8 (copy, index: 5)
            lookLock (copy, index: 6)
            ui (copy, index: 7)
            theme (copy, index: 8)
            playClash (copy, index: 9)
            state (copy, index: 10)
            hideIntro (copy, index: 11)
        ]]
        v67 = v67 or buildIntro()
        local v410 = v67
        fillIntro(v410, a409)
        count2 += 1
        local v411 = count2
        v410.Visible = true
        a8.SetHudHidden("Intro", true)
        lookLock(true)
        local left = v410:FindFirstChild("Left")
        local right = v410:FindFirstChild("Right")
        left.Position = UDim2.fromScale(-0.55, 0)
        right.Position = UDim2.fromScale(1.55, 0)
        ui.Tween(left, TweenInfo.new(0.45, Enum.EasingStyle.Quint), {Position = UDim2.fromScale(0, 0)})
        ui.Tween(right, TweenInfo.new(0.45, Enum.EasingStyle.Quint), {Position = UDim2.fromScale(1, 0)})
        local vs = v410:FindFirstChild("VS")
        ui.Unfade(vs)
        vs.Visible = false

        if v410:GetAttribute("Ffa") ~= true then
            if v410:GetAttribute("Clash") ~= true then
                task.delay(
                    0.35,
                    function()
                        --[[
                          line: 1068
                          upvalues:
                            v411 (copy, index: 1)
                            count2 (ref,  index: 2)
                            vs (copy, index: 3)
                            ui (copy, index: 4)
                            theme (copy, index: 5)
                        ]]
                        if v411 ~= count2 then
                            return
                        end

                        vs.Visible = true
                        ui.Pop(vs, 2.4, theme.Tween.Slam)
                    end
                )
            else
                playClash(v410)
            end
        else
            local ffa = v410:FindFirstChild("Ffa")
            local backdrop = ffa:FindFirstChild("Backdrop")
            backdrop.BackgroundTransparency = 1
            local v417 = {BackgroundTransparency = 0.06}
            ui.Tween(backdrop, TweenInfo.new(0.3, Enum.EasingStyle.Quad), v417)
            local rays = ffa:FindFirstChild("Rays")
            local glow = ffa:FindFirstChild("Glow")
            rays.ImageTransparency = 1
            glow.ImageTransparency = 1
            local v420 = {ImageTransparency = 0.86}
            ui.Tween(rays, TweenInfo.new(0.6, Enum.EasingStyle.Quad), v420)
            local v421 = {ImageTransparency = 0.72}
            ui.Tween(glow, TweenInfo.new(0.6, Enum.EasingStyle.Quad), v421)
            local head = ffa:FindFirstChild("Head")
            ui.Unfade(head)
            local title = head:FindFirstChild("Title")
            title.Visible = false

            task.delay(
                0.12,
                function()
                    --[[
                      line: 1022
                      upvalues:
                        v411 (copy, index: 1)
                        count2 (ref,  index: 2)
                        title (copy, index: 3)
                        ui (copy, index: 4)
                        theme (copy, index: 5)
                    ]]
                    if v411 == count2 then
                        title.Visible = true
                        ui.Pop(title, 2.1, theme.Tween.Slam)
                    end
                end
            )

            ui.Enter(head:FindFirstChild("Sub"), Vector2.new(0, 14), 0.3)
            local ladder = ffa:FindFirstChild("Ladder")
            ui.Unfade(ladder)

            for _, child in ladder:GetChildren() do
                if child:IsA("Frame") then
                    local scaleObj = ui.GetScaleObj(child)
                    scaleObj.Scale = 0
                    local v428 = {Scale = 1}
                    ui.Tween(scaleObj, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0.32 + (child.LayoutOrder * 0.035)), v428)
                end
            end

            for index = 0, 16 do
                task.delay(
                    (index * 0.3) + 0.95,
                    function()
                        --[[
                          line: 1043
                          upvalues:
                            v411 (copy, index: 1)
                            count2 (ref,  index: 2)
                            ladder (copy, index: 3)
                            index (copy, index: 4)
                        ]]
                        if v411 ~= count2 then
                            return
                        end

                        for _, descendant in ladder:GetDescendants() do
                            if descendant:IsA("ViewportFrame") then
                                if not descendant.CurrentCamera then
                                    continue
                                end

                                local currentCamera = descendant.CurrentCamera
                                local cFrame = currentCamera.CFrame
                                local newCFrame = CFrame.new
                                local z = index % 2 ~= 1 and 4e-04 or -4e-04
                                currentCamera.CFrame = cFrame * newCFrame(0, 0, z)
                            end
                        end
                    end
                )
            end

            local cap = ffa:FindFirstChild("Cap")
            ui.Unfade(cap)
            ui.Enter(cap, Vector2.new(0, 10), 0.8)

            for _, child in ffa:FindFirstChild("Fighters"):GetChildren() do
                local inner = child:FindFirstChild("Inner")

                if inner and child:IsA("Frame") then
                    ui.Unfade(inner)
                    ui.Enter(inner, Vector2.new(0, 30), 0.45 + (child.LayoutOrder * 0.07), UDim2.new())
                end
            end
        end

        local map = v410:FindFirstChild("Map")
        ui.Unfade(map)
        ui.Enter(map, Vector2.new(0, 40), 0.5)

        for index = 1, 2 do
            local v442 = if index == 1 then left else right
            local fighters = v442:FindFirstChild("Content"):FindFirstChild("Fighters")

            for index2 = 1, 3 do
                local inner = fighters:FindFirstChild("F" .. index2):FindFirstChild("Inner")
                ui.Unfade(inner)
                ui.Enter(inner, Vector2.new(0, 30), (index2 * 0.08) + 0.2, UDim2.new())
            end
        end

        local phaseEndsAt = state.Match and state.Match.phase == "Intro" and state.Match.phaseEndsAt or 0
        local v447 = not (0 < phaseEndsAt) and 4 or math.clamp(phaseEndsAt - state.Now(), 1.5, 6)

        task.delay(
            v447 - 0.3,
            function()
                --[[
                  line: 1092
                  upvalues:
                    v411 (copy, index: 1)
                    count2 (ref,  index: 2)
                    hideIntro (copy, index: 3)
                ]]
                if v411 == count2 then
                    hideIntro()
                end
            end
        )
    end

    local v448 = nil

    a8.Debug.introScrub = function(a449, a450, a451)
        --[[
          line: 1104
          upvalues:
            v381 (ref,  index: 1)
            count2 (ref,  index: 2)
            v67 (ref,  index: 3)
            buildIntro (copy, index: 4)
            fillIntro (copy, index: 5)
            v448 (ref,  index: 6)
            newClashState (copy, index: 7)
            ui (copy, index: 8)
            setFade (copy, index: 9)
            clashLook (copy, index: 10)
            a8 (copy, index: 11)
        ]]
        if type(a449) == "table" then
            if v381 then
                v381.conn:Disconnect()
                v381 = nil
            end

            count2 += 1
            v67 = v67 or buildIntro()
            fillIntro(v67, a449)
            v67.Visible = true
            v448 = newClashState(7)
        end

        local v452 = v67

        if not v452 or type(a450) ~= "number" then
            return false
        end

        local v453
        local v454

        if type(a451) ~= "number" then
            v453 = 3
        else
            v453 = a451
        end

        local v455 = v453 - 0.3
        local clash = v452:GetAttribute("Clash") == true
        local v457 = 1 - (1 - math.clamp(a450 / 0.45, 0, 1)) ^ 5
        local clampedValue = math.clamp((a450 - v455) / 0.35, 0, 1)
        local v459 = clampedValue * clampedValue
        v452:FindFirstChild("Left").Position = UDim2.fromScale(((v457 * 0.55) + -0.55) - (v459 * 0.55), 0)
        v452:FindFirstChild("Right").Position = UDim2.fromScale(((v457 * -0.55) + 1.55) + (v459 * 0.55), 0)
        local clampedValue2 = math.clamp((a450 - v455) / 0.2, 0, 1)
        local ffa = v452:GetAttribute("Ffa") == true
        local vs = v452:FindFirstChild("VS")
        vs.Visible = not clash and not ffa and (0.35 <= a450)

        if ffa then
            local ffa2 = v452:FindFirstChild("Ffa")
            local clampedValue3 = math.clamp((a450 - v455) / 0.34, 0, 1)
            local v465 = clampedValue3 * clampedValue3
            local backdrop = ffa2:FindFirstChild("Backdrop")
            local clampedValue4 = math.clamp(a450 / 0.3, 0, 1)
            local v468 = (1 - ((1 - clampedValue4) * (1 - clampedValue4))) * -0.94 + 1
            backdrop.BackgroundTransparency = v468 + ((1 - v468) * v465)
            local clampedValue5 = math.clamp(a450 / 0.6, 0, 1)
            local v470 = 1 - (1 - clampedValue5) * (1 - clampedValue5)
            local rays = ffa2:FindFirstChild("Rays")
            local v472 = v470 * -0.14 + 1
            rays.ImageTransparency = v472 + ((1 - v472) * v465)
            local glow = ffa2:FindFirstChild("Glow")
            local v474 = v470 * -0.28 + 1
            glow.ImageTransparency = v474 + ((1 - v474) * v465)
            local head = ffa2:FindFirstChild("Head")
            local title = head:FindFirstChild("Title")
            title.Visible = 0.12 <= a450
            local scaleObj = ui.GetScaleObj(title)
            local v478 = math.clamp((a450 - 0.12) / 0.28, 0, 1) - 1
            scaleObj.Scale = ((((v478 * 2.70158) * v478) * v478) + 1 + ((v478 * 1.70158) * v478)) * -1.1 + 2.1
            setFade(head, clampedValue2)
            local ladder = ffa2:FindFirstChild("Ladder")

            for _, child in ladder:GetChildren() do
                if child:IsA("Frame") then
                    local scaleObj2 = ui.GetScaleObj(child)
                    local v483 = math.clamp((a450 - 0.32 - (child.LayoutOrder * 0.035)) / 0.32, 0, 1) - 1
                    scaleObj2.Scale = (((v483 * 2.70158) * v483) * v483) + 1 + ((v483 * 1.70158) * v483)
                end
            end

            setFade(ladder, clampedValue2)
            local cap = ffa2:FindFirstChild("Cap")
            local clampedValue6 = math.clamp((a450 - 0.8) / 0.2, 0, 1)
            setFade(cap, (math.max(1 - (1 - ((1 - clampedValue6) * (1 - clampedValue6))), clampedValue2)))

            for _, child in ffa2:FindFirstChild("Fighters"):GetChildren() do
                local inner = child:FindFirstChild("Inner")

                if inner and child:IsA("Frame") then
                    local v489 = 0.45 + child.LayoutOrder * 0.07
                    local udim2FromOffset = UDim2.fromOffset
                    local v491 = math.clamp((a450 - v489) / 0.36, 0, 1) - 1
                    inner.Position = udim2FromOffset(0, (1 - ((((v491 * 2.70158) * v491) * v491) + 1 + ((v491 * 1.70158) * v491))) * 30)
                    local clampedValue7 = math.clamp((a450 - v489) / 0.2, 0, 1)
                    setFade(inner, (math.max(1 - (1 - ((1 - clampedValue7) * (1 - clampedValue7))), clampedValue2)))
                end
            end
        end

        local scaleObj = ui.GetScaleObj(vs)
        local v494 = math.clamp((a450 - 0.35) / 0.28, 0, 1) - 1
        scaleObj.Scale = (((((v494 * 2.70158) * v494) * v494) + 1 + ((v494 * 1.70158) * v494)) * -1.4) + 2.4
        setFade(vs, clampedValue2)
        local map = v452:FindFirstChild("Map")
        local newUDim2 = UDim2.new

        if ui.Compact then
            v454 = -14
        else
            v454 = -40
        end

        local v497 = math.clamp((a450 - 0.5) / 0.36, 0, 1) - 1
        map.Position = newUDim2(0.5, 0, 1, v454 + ((1 - ((((v497 * 2.70158) * v497) * v497) + 1 + ((v497 * 1.70158) * v497))) * 40))
        local clampedValue8 = math.clamp((a450 - 0.5) / 0.2, 0, 1)
        local imageTransparency = math.max(1 - (1 - (1 - clampedValue8) * (1 - clampedValue8)), clampedValue2)
        setFade(map, imageTransparency)
        local thumb = map:FindFirstChild("Thumb")

        if thumb.Image ~= "" then
            thumb.ImageTransparency = imageTransparency
        end

        for index = 1, 2 do
            local v502 = index ~= 1 and "Right" or "Left"
            local fighters = v452:FindFirstChild(v502):FindFirstChild("Content"):FindFirstChild("Fighters")

            for index2 = 1, 3 do
                local inner = fighters:FindFirstChild("F" .. index2):FindFirstChild("Inner")
                local v506 = index2 * 0.08 + 0.2
                local udim2FromOffset = UDim2.fromOffset
                local v508 = math.clamp((a450 - v506) / 0.36, 0, 1) - 1
                inner.Position = udim2FromOffset(0, (1 - ((((v508 * 2.70158) * v508) * v508) + 1 + ((v508 * 1.70158) * v508))) * 30)
                local clampedValue9 = math.clamp((a450 - v506) / 0.2, 0, 1)
                setFade(inner, 1 - (1 - ((1 - clampedValue9) * (1 - clampedValue9))))
            end
        end

        if clash and v448 then
            clashLook(v452, a450, math.clamp((a450 - v455) / 0.2, 0, 1), v448)
        else
            v452.Position = UDim2.new()
        end

        v452.Visible = a450 < (v453 + 0.06)
        a8.SetHudHidden("Intro", a450 < v455)

        return true
    end

    local v510 = 8
    local config = replicatedStorage:FindFirstChild("Shared") and replicatedStorage.Shared:FindFirstChild("Config")

    local success, result2 = pcall(
        function()
            --[[
              line: 1202
              upvalues:
                config (copy, index: 1)
            ]]
            if config then
                return (require(config))
            end

            return nil
        end
    )

    if success then
        if type(result2) ~= "table" then
            v10 = v510
        elseif type(result2.PRE_ROUND_TIME) ~= "number" then
            v10 = v510
        else
            v10 = math.clamp(math.floor(result2.PRE_ROUND_TIME), 3, 9)
        end
    else
        v10 = v510
    end

    local v514 = ui.new
    local v515 = {Name = "Countdown", Visible = false, AnchorPoint = Vector2.new(0.5, 0.5)}
    local udim2FromScale = UDim2.fromScale
    local v517 = ui.Compact and 0.3 or 0.36
    v515.Position = udim2FromScale(0.5, v517)
    v515.Size = UDim2.fromOffset(700, 200)
    v515.Parent = parent
    v514 = v514("Frame", v515)

    local function cdLabel(name: string, textColor3)
        --[[
          name: cdLabel
          line: 1218
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            v514 (copy, index: 3)
            colors (copy, index: 4)
        ]]
        local ui2 = ui.new("TextLabel", {Text = "", TextSize = 100, TextTransparency = 1, Visible = false, Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(700, 130), FontFace = fonts.Display, TextColor3 = textColor3, Parent = v514})
        local stroke = ui.TextStroke(colors.Void, 2, 1)
        stroke.Parent = ui2
        local scale = ui.new("UIScale", {Name = "Scale", Parent = ui2})

        return {text = "", a = 0, s = 1, y = 0, on = false, label = ui2, stroke = stroke, scale = scale}
    end

    local v524 = cdLabel("DigitOdd", colors.Bone)
    local v525 = cdLabel("DigitEven", colors.Bone)
    local v526 = {[1] = tostring(1), [2] = tostring(2), [3] = tostring(3), [4] = tostring(4), [5] = tostring(5), [6] = tostring(6), [7] = tostring(7), [8] = tostring(8), [9] = tostring(9)}

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 1242
              upvalues:
                v514 (copy, index: 1)
                ui (copy, index: 2)
            ]]
            local udim2FromScale = UDim2.fromScale
            local v528 = ui.Compact and 0.3 or 0.36
            v514.Position = udim2FromScale(0.5, v528)
        end
    )

    local v529 = cdLabel("Fight", colors.Accent)
    v529.label.Text = "FIGHT!"
    v529.text = "FIGHT!"

    local function put(a531, text: string?, a, a534, a535)
        --[[
          name: put
          line: 1248
        ]]
        if a <= 0.004 then
            if a531.on then
                a531.on = false
                a531.label.Visible = false
            end

            return
        end

        if a531.text ~= text then
            a531.text = text
            a531.label.Text = text
        end

        if 0.003 < math.abs(a531.a - a) or not a531.on then
            a531.a = a
            a531.label.TextTransparency = 1 - a
            a531.stroke.Transparency = 1 - (a * 0.85)
        end

        if 8e-04 < math.abs(a531.s - a534) or not a531.on then
            a531.s = a534
            a531.scale.Scale = a534
        end

        local y = math.floor(a535 + 0.5)

        if a531.y ~= y or not a531.on then
            a531.y = y
            a531.label.Position = UDim2.new(0.5, 0, 0.5, y)
        end

        if not a531.on then
            a531.on = true
            a531.label.Visible = true
        end
    end

    local function cdBase()
        --[[
          name: cdBase
          line: 1279
          upvalues:
            ui (copy, index: 1)
        ]]
        if ui.Compact then
            return 1.5
        end

        return 1.8
    end

    local function outBack(a539)
        --[[
          name: outBack
          line: 1282
        ]]
        local v540 = a539 - 1
        return (((v540 * 2.5) * v540) * v540) + 1 + ((v540 * 1.5) * v540)
    end

    local function outCubic(a542)
        --[[
          name: outCubic
          line: 1287
        ]]
        local v543 = 1 - a542
        return 1 - ((v543 * v543) * v543)
    end

    local function digitLook(a545)
        --[[
          name: digitLook
          line: 1295
        ]]
        if a545 < 0 then
            return 0, 1, 0
        end

        if a545 < 0.2 then
            local v546 = math.min(1, a545 / 0.06)
            local v547 = a545 / 0.2 - 1

            return v546, 1.4 - (((((v547 * 2.5) * v547) * v547) + 1 + ((v547 * 1.5) * v547)) * 0.4), 0
        end

        if a545 < 0.84 then
            return 1, 1 - (((a545 - 0.2) * 0.03) / 0.6399999999999999), 0
        end

        local v548 = math.min(1, (a545 - 0.84) / 0.22)
        local v549 = 1 - v548 * v548
        local v550 = 1 - v548
        local v551 = 0.97 - (1 - ((v550 * v550) * v550)) * 0.2
        local v552 = 1 - v548

        return v549, v551, (1 - ((v552 * v552) * v552)) * -14
    end

    local function fightLook(a554)
        --[[
          name: fightLook
          line: 1307
        ]]
        if a554 < 0 or 1 <= a554 then
            return 0, 1, 0
        end

        if a554 < 0.2 then
            local v555 = math.min(1, a554 / 0.05)
            local v556 = a554 / 0.2 - 1

            return v555, 1.6 - (((((v556 * 2.5) * v556) * v556) + 1 + ((v556 * 1.5) * v556)) * 0.6), 0
        end

        if a554 < 0.72 then
            return 1, 1, 0
        end

        local v557 = (a554 - 0.72) / 0.28
        local v558 = 1 - v557 * v557
        local v559 = 1 - v557

        return v558, ((1 - ((v559 * v559) * v559)) * 0.12) + 1, 0
    end

    local function digitStyle(a561)
        --[[
          name: digitStyle
          line: 1319
        ]]
        if 3 < a561 then
            return 0.8, 0.82
        end

        return 1, 1
    end

    local v562 = nil
    local v563 = 0
    local v564 = 1
    local decider = false
    local timestamp = 0
    local digit = 0
    local fought = false

    local function cdClear()
        --[[
          name: cdClear
          line: 1333
          upvalues:
            v524 (copy, index: 1)
            v525 (copy, index: 2)
            v529 (copy, index: 3)
            v514 (copy, index: 4)
        ]]
        if v524.on then
            v524.on = false
            v524.label.Visible = false
        end

        if v525.on then
            v525.on = false
            v525.label.Visible = false
        end

        if v529.on then
            v529.on = false
            v529.label.Visible = false
        end

        v514.Visible = false
    end

    local function cdStop(a571: nil)
        --[[
          name: cdStop
          line: 1339
          upvalues:
            v562 (ref,  index: 1)
            decider (ref,  index: 2)
            fought (ref,  index: 3)
            a8 (copy, index: 4)
            v524 (copy, index: 5)
            v525 (copy, index: 6)
            v529 (copy, index: 7)
            v514 (copy, index: 8)
            v27 (ref,  index: 9)
            v28 (ref,  index: 10)
            stopFades (copy, index: 11)
            parent3 (copy, index: 12)
            uiStroke2 (copy, index: 13)
            fadeTo (copy, index: 14)
        ]]
        if v562 and decider and not fought and a8.Decider then
            a8.Decider.Stop(false)
        end

        v562 = nil

        if v524.on then
            v524.on = false
            v524.label.Visible = false
        end

        if v525.on then
            v525.on = false
            v525.label.Visible = false
        end

        if v529.on then
            v529.on = false
            v529.label.Visible = false
        end

        v514.Visible = false

        if a571 then
            v27 = false
            v28 += 1
            stopFades(parent3, uiStroke2)
            parent3.Visible = false

            return
        end

        v28 += 1
        local v572 = v28

        if v27 then
            v27 = false
            fadeTo(parent3, "TextTransparency", 1, 0.2)
            fadeTo(uiStroke2, "Transparency", 1, 0.2)

            task.delay(
                0.21,
                function()
                    --[[
                      line: 122
                      upvalues:
                        v572 (copy, index: 1)
                        v28 (ref,  index: 2)
                        v27 (ref,  index: 3)
                        parent3 (copy, index: 4)
                    ]]
                    if v572 == v28 and not v27 then
                        parent3.Visible = false
                    end
                end
            )
        end
    end

    local function cdBegin(a574, a575, a576)
        --[[
          name: cdBegin
          line: 1354
          upvalues:
            v562 (ref,  index: 1)
            v563 (ref,  index: 2)
            v564 (ref,  index: 3)
            timestamp (ref,  index: 4)
            digit (ref,  index: 5)
            fought (ref,  index: 6)
            decider (ref,  index: 7)
            a8 (copy, index: 8)
            state (copy, index: 9)
            count (ref,  index: 10)
            stopFades (copy, index: 11)
            parent2 (copy, index: 12)
            uiStroke (copy, index: 13)
            v27 (ref,  index: 14)
            parent3 (copy, index: 15)
            v524 (copy, index: 16)
            v525 (copy, index: 17)
            v529 (copy, index: 18)
            v514 (copy, index: 19)
        ]]
        v562 = a574
        v563 = a576
        v564 = a575
        timestamp = 0
        digit = 0
        fought = false
        decider = a8.Decider ~= nil and a8.Decider.IsDecider(state.Match)
        count += 1
        stopFades(parent2, uiStroke)
        parent2.Visible = false

        if not v27 then
            parent3.Visible = false
        end

        if v524.on then
            v524.on = false
            v524.label.Visible = false
        end

        if v525.on then
            v525.on = false
            v525.label.Visible = false
        end

        if v529.on then
            v529.on = false
            v529.label.Visible = false
        end

        v514.Visible = false
    end

    local function cdOnShow()
        --[[
          name: cdOnShow
          line: 1366
          upvalues:
            decider (ref,  index: 1)
            a8 (copy, index: 2)
            v564 (ref,  index: 3)
            state (copy, index: 4)
            colors (copy, index: 5)
            v28 (ref,  index: 6)
            parent3 (copy, index: 7)
            v27 (ref,  index: 8)
            stopFades (copy, index: 9)
            uiStroke2 (copy, index: 10)
            ui (copy, index: 11)
            theme (copy, index: 12)
            pinSub (copy, index: 13)
        ]]
        if decider then
            a8.Decider.Intro(v564)
            return
        end

        local match = state.Match

        if state.IsFfa(match) then
            local gold = colors.Gold
            v28 += 1
            parent3.TextColor3 = gold or colors.TextDim

            if not v27 or not parent3.Visible or parent3.Text ~= "GUN GAME" then
                stopFades(parent3, uiStroke2)
                parent3.Text = "GUN GAME"
                parent3.TextTransparency = 0
                uiStroke2.Transparency = 0.1
                parent3.Visible = true
                local slideIn = ui.SlideIn
                local vector2 = Vector2.new(0, 16)
                local smooth = theme.Tween.Smooth
                local udim2 = if ui.Compact then UDim2.new(0.5, 0, 0.3, 52) else UDim2.new(0.5, 0, 0.36, 66)
                slideIn(parent3, vector2, smooth, udim2)
            end

            v27 = true

            return
        end

        local v584 = state.RoundsToWin()
        local v585 = false

        if match then
            local score = match.teams[1].score or 0

            if v584 - 1 <= score then
                v585 = true
            end

            local score2 = match.teams[2].score or 0

            if v584 - 1 <= score2 then
                v585 = true
            end
        end

        local text = v585 and "MATCH POINT" or "ROUND " .. v564
        local v589 = if v585 then colors.Warning else colors.TextDim
        pinSub(text, v589)
    end

    cdFrame = function()
        --[[
          name: cdFrame
          line: 1387
          upvalues:
            state (copy, index: 1)
            v562 (ref,  index: 2)
            v564 (ref,  index: 3)
            v563 (ref,  index: 4)
            timestamp (ref,  index: 5)
            digit (ref,  index: 6)
            fought (ref,  index: 7)
            decider (ref,  index: 8)
            a8 (copy, index: 9)
            count (ref,  index: 10)
            stopFades (copy, index: 11)
            parent2 (copy, index: 12)
            uiStroke (copy, index: 13)
            v27 (ref,  index: 14)
            parent3 (copy, index: 15)
            v524 (copy, index: 16)
            v525 (copy, index: 17)
            v529 (copy, index: 18)
            v514 (copy, index: 19)
            cdStop (copy, index: 20)
            v67 (ref,  index: 21)
            cdOnShow (copy, index: 22)
            v10 (ref,  index: 23)
            v28 (ref,  index: 24)
            fadeTo (copy, index: 25)
            uiStroke2 (copy, index: 26)
            ui (copy, index: 27)
            digitLook (copy, index: 28)
            put (copy, index: 29)
            v526 (copy, index: 30)
        ]]
        local ceilingValue
        local v591, v592, v593 = state.PhaseClock()

        if v591 == "PreRound" and 0 < v592 then
            local v594 = state.Get("MatchId") or "?"

            if v594 ~= v562 or v593 ~= v564 or 0.05 < math.abs(v592 - v563) then
                v562 = v594
                v563 = v592
                v564 = v593
                timestamp = 0
                digit = 0
                fought = false
                decider = a8.Decider ~= nil and a8.Decider.IsDecider(state.Match)
                count += 1
                stopFades(parent2, uiStroke)
                parent2.Visible = false

                if not v27 then
                    parent3.Visible = false
                end

                if v524.on then
                    v524.on = false
                    v524.label.Visible = false
                end

                if v525.on then
                    v525.on = false
                    v525.label.Visible = false
                end

                if v529.on then
                    v529.on = false
                    v529.label.Visible = false
                end

                v514.Visible = false
            end
        end

        if not v562 then
            return
        end

        local v595 = v563 - state.Now()

        if v591 ~= "PreRound" and v591 ~= "Live" or v595 < -1.05 then
            cdStop()
            return
        end

        if v67 and v67.Visible then
            timestamp = 0

            if v524.on then
                v524.on = false
                v524.label.Visible = false
            end

            if v525.on then
                v525.on = false
                v525.label.Visible = false
            end

            if v529.on then
                v529.on = false
                v529.label.Visible = false
            end

            v514.Visible = false

            return
        end

        if timestamp == 0 then
            timestamp = os.clock()
            cdOnShow()
        end

        local v596 = math.min(1, (os.clock() - timestamp) / 0.15)

        if not (0 < v595) then
            ceilingValue = 0
        else
            ceilingValue = math.ceil(v595)
        end

        if ceilingValue ~= digit and 1 <= ceilingValue and ceilingValue <= v10 then
            digit = ceilingValue

            if decider then
                a8.Decider.Digit(ceilingValue)
            end
        end

        if v595 <= 0 and not fought then
            fought = true
            v28 += 1
            local v597 = v28

            if v27 then
                v27 = false
                fadeTo(parent3, "TextTransparency", 1, 0.2)
                fadeTo(uiStroke2, "Transparency", 1, 0.2)

                task.delay(
                    0.21,
                    function()
                        --[[
                          line: 122
                          upvalues:
                            v597 (copy, index: 1)
                            v28 (ref,  index: 2)
                            v27 (ref,  index: 3)
                            parent3 (copy, index: 4)
                        ]]
                        if v597 == v28 and not v27 then
                            parent3.Visible = false
                        end
                    end
                )
            end

            if decider then
                a8.Decider.Fight()
            end
        end

        if decider then
            if v524.on then
                v524.on = false
                v524.label.Visible = false
            end

            if v525.on then
                v525.on = false
                v525.label.Visible = false
            end

            if v529.on then
                v529.on = false
                v529.label.Visible = false
            end

            v514.Visible = false

            return
        end

        local index
        local v599, v600, _

        if not v514.Visible then
            v514.Visible = true
        end

        local v602 = ui.Compact and 1.5 or 1.8

        for index = ceilingValue, ceilingValue + 1 do
            local v603 = if index % 2 == 1 then v524 else v525

            if 1 <= index and index <= v10 then
                local v604, v605
                local v606, v607, v608 = digitLook(index - v595)

                if not (3 < index) then
                    v604 = 1
                    v605 = 1
                else
                    v604 = 0.8
                    v605 = 0.82
                end

                put(v603, v526[index], (v606 * v605) * v596, (v602 * v604) * v607, v608 * v602)
            elseif v603.on then
                v603.on = false
                v603.label.Visible = false
            end
        end

        local v609 = false
        local v610 = -v595

        if v610 < 0 then
            v609 = true
        elseif not (1 <= v610) then
            if not (v610 < 0.2) then
                if not (v610 < 0.72) then
                    local v611 = (v610 - 0.72) / 0.28
                    v599 = 1 - v611 * v611
                    local v612 = 1 - v611
                    v600 = (1 - ((v612 * v612) * v612)) * 0.12 + 1
                    _ = 0
                else
                    v599 = 1
                    v600 = 1
                    _ = 0
                end
            else
                v599 = math.min(1, v610 / 0.05)
                local v613 = v610 / 0.2 - 1
                v600 = 1.6 - ((((v613 * 2.5) * v613) * v613) + 1 + ((v613 * 1.5) * v613)) * 0.6
                _ = 0
            end
        else
            v609 = true
        end

        if v609 then
            v599 = 0
            v600 = 1
            _ = 0
        end

        local a = v599 * v596
        local v615 = ui.Compact and 0.9 or 1
        put(v529, "FIGHT!", a, (v615 * 1.2) * v600, index)
    end

    local renderSteppedConnection = nil

    local function cdWatch()
        --[[
          name: cdWatch
          line: 1453
          upvalues:
            state (copy, index: 1)
            renderSteppedConnection (ref,  index: 2)
            runService (copy, index: 3)
            cdFrame (copy, index: 4)
            v562 (ref,  index: 5)
            decider (ref,  index: 6)
            fought (ref,  index: 7)
            a8 (copy, index: 8)
            v524 (copy, index: 9)
            v525 (copy, index: 10)
            v529 (copy, index: 11)
            v514 (copy, index: 12)
            v27 (ref,  index: 13)
            v28 (ref,  index: 14)
            stopFades (copy, index: 15)
            parent3 (copy, index: 16)
            uiStroke2 (copy, index: 17)
        ]]
        local v618 = state.SeesMatch()

        if v618 and not renderSteppedConnection then
            renderSteppedConnection = runService.RenderStepped:Connect(cdFrame)
            return
        end

        if not v618 and renderSteppedConnection then
            renderSteppedConnection:Disconnect()
            renderSteppedConnection = nil

            if v562 and decider and not fought and a8.Decider then
                a8.Decider.Stop(false)
            end

            v562 = nil

            if v524.on then
                v524.on = false
                v524.label.Visible = false
            end

            if v525.on then
                v525.on = false
                v525.label.Visible = false
            end

            if v529.on then
                v529.on = false
                v529.label.Visible = false
            end

            v514.Visible = false
            v27 = false
            v28 += 1
            stopFades(parent3, uiStroke2)
            parent3.Visible = false
        end
    end

    local v619 = state.SeesMatch()

    if v619 and not renderSteppedConnection then
        renderSteppedConnection = runService.RenderStepped:Connect(cdFrame)
    elseif not v619 and renderSteppedConnection then
        renderSteppedConnection:Disconnect()
        renderSteppedConnection = nil

        if v562 and decider and not fought and a8.Decider then
            a8.Decider.Stop(false)
        end

        v562 = nil

        if v524.on then
            v524.on = false
            v524.label.Visible = false
        end

        if v525.on then
            v525.on = false
            v525.label.Visible = false
        end

        if v529.on then
            v529.on = false
            v529.label.Visible = false
        end

        v514.Visible = false
        v27 = false
        v28 += 1
        stopFades(parent3, uiStroke2)
        parent3.Visible = false
    end

    local parent4 = ui.new("Frame", {Name = "Elimination", Visible = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.6), Size = UDim2.fromOffset(600, 90), Parent = parent})
    local parent5 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), Parent = parent4})
    local v622 = ui.Image(ui.Assets.Icons.Skull, {Name = "Skull", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(34, 34), ImageColor3 = colors.Enemy, Parent = parent5})
    local v623 = ui.DisplayText({Name = "Title", Text = "ELIMINATED", TextSize = 32, StrokeThickness = 2.5, Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 0, 34), TextColor3 = colors.Enemy, Parent = parent5})
    local parent6 = ui.new("TextLabel", {Name = "Victim", AutoLocalize = false, Text = "", TextSize = 22, Position = UDim2.fromOffset(0, 66), Size = UDim2.new(1, 0, 0, 24), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent5})
    ui.TextStroke(colors.Void, 2, 0.2).Parent = parent6
    local count3 = 0
    local timestamp2 = 0
    local v627 = 0
    local v628 = {[2] = "DOUBLE ELIMINATION", [3] = "TRIPLE ELIMINATION"}

    local function showElim(text: string, headshot: boolean)
        --[[
          name: showElim
          line: 1509
          upvalues:
            count3 (ref,  index: 1)
            v627 (ref,  index: 2)
            timestamp2 (ref,  index: 3)
            v623 (copy, index: 4)
            v628 (copy, index: 5)
            parent6 (copy, index: 6)
            a8 (copy, index: 7)
            parent4 (copy, index: 8)
            ui (copy, index: 9)
            parent5 (copy, index: 10)
            theme (copy, index: 11)
            v622 (copy, index: 12)
        ]]
        count3 += 1
        local v632 = count3
        local timestamp = os.clock()

        if not (timestamp - timestamp2 <= 4) then
            v627 = 1
        else
            v627 += 1
        end

        timestamp2 = timestamp
        local text2 = v628[v627] or not (3 <= v627) and "ELIMINATED" or "TRIPLE ELIMINATION"
        v623.Text = text2
        local uppercaseText = string.upper(text)
        local v636 = not headshot and "" or "  ·  " .. a8.Loc.T("HEADSHOT")
        parent6.Text = uppercaseText .. v636
        local udim2FromScale = UDim2.fromScale
        local v638 = ui.Compact and 0.54 or 0.6
        parent4.Position = udim2FromScale(0.5, v638)
        parent4.Visible = true
        ui.Unfade(parent5)
        ui.SlideIn(parent5, Vector2.new(0, 14), theme.Tween.PopSmall, UDim2.new())
        ui.Pop(v622, 1.6)

        task.delay(
            1.8,
            function()
                --[[
                  line: 1522
                  upvalues:
                    v632 (copy, index: 1)
                    count3 (ref,  index: 2)
                    ui (copy, index: 3)
                    parent5 (copy, index: 4)
                    parent4 (copy, index: 5)
                ]]
                if v632 ~= count3 then
                    return
                end

                ui.FadeOut(parent5, TweenInfo.new(0.3))

                task.delay(
                    0.32,
                    function()
                        --[[
                          line: 1527
                          upvalues:
                            v632 (copy, index: 1)
                            count3 (ref,  index: 2)
                            parent4 (copy, index: 3)
                        ]]
                        if v632 == count3 then
                            parent4.Visible = false
                        end
                    end
                )
            end
        )
    end

    a8.OnMatchEvent(
        function(a639, a640)
            --[[
              line: 1536
              upvalues:
                v562 (ref,  index: 1)
                decider (ref,  index: 2)
                fought (ref,  index: 3)
                a8 (copy, index: 4)
                v524 (copy, index: 5)
                v525 (copy, index: 6)
                v529 (copy, index: 7)
                v514 (copy, index: 8)
                v27 (ref,  index: 9)
                v28 (ref,  index: 10)
                stopFades (copy, index: 11)
                parent3 (copy, index: 12)
                uiStroke2 (copy, index: 13)
                showIntro (copy, index: 14)
                hideIntro (copy, index: 15)
                count (ref,  index: 16)
                parent2 (copy, index: 17)
                uiStroke (copy, index: 18)
                showSlam (copy, index: 19)
                colors (copy, index: 20)
                state (copy, index: 21)
                showElim (copy, index: 22)
                count2 (ref,  index: 23)
                lookLock (copy, index: 24)
                v67 (ref,  index: 25)
                v381 (ref,  index: 26)
            ]]
            local v641

            if type(a640) ~= "table" then
                v641 = {}
            else
                v641 = a640
            end

            if a639 == "MatchStart" then
                if v562 and decider and not fought and a8.Decider then
                    a8.Decider.Stop(false)
                end

                v562 = nil

                if v524.on then
                    v524.on = false
                    v524.label.Visible = false
                end

                if v525.on then
                    v525.on = false
                    v525.label.Visible = false
                end

                if v529.on then
                    v529.on = false
                    v529.label.Visible = false
                end

                v514.Visible = false
                v27 = false
                v28 += 1
                stopFades(parent3, uiStroke2)
                parent3.Visible = false
                showIntro(v641)

                return
            end

            if a639 == "RoundStart" then
                hideIntro()
                return
            end

            if a639 ~= "RoundEnd" then
                if a639 == "Overtime" then
                    showSlam("OVERTIME", colors.Danger, "THE RING OF FIRE IS CLOSING", 2.2, false)
                    return
                end

                if a639 ~= "Elimination" then
                    if a639 == "Replaced" then
                        a8.Toast(string.format("%s left · %s joined", tostring((v641.name or "A fighter")), (tostring(v641.botName
                            or "a new fighter"))), "info")
                        return
                    end

                    if a639 == "MatchEnd" then
                        if v562 and decider and not fought and a8.Decider then
                            a8.Decider.Stop(false)
                        end

                        v562 = nil

                        if v524.on then
                            v524.on = false
                            v524.label.Visible = false
                        end

                        if v525.on then
                            v525.on = false
                            v525.label.Visible = false
                        end

                        if v529.on then
                            v529.on = false
                            v529.label.Visible = false
                        end

                        v514.Visible = false
                        v27 = false
                        v28 += 1
                        stopFades(parent3, uiStroke2)
                        parent3.Visible = false
                        count2 += 1
                        lookLock(false)

                        if const v642 = v67 then
                            if not v642.Visible then
                                return
                            end

                            a8.SetHudHidden("Intro", false)

                            if v381 then
                                v381.conn:Disconnect()
                                v381 = nil
                            end

                            v642.Visible = false
                        end
                    end
                else
                    local v643 = a8.PlayerGui:FindFirstChild("CombatHUD") ~= nil

                    if v641.killerId == state.MyId() and v641.victimId ~= state.MyId() and not v643 then
                        local text = tostring((v641.victimName or "?"))
                        showElim(text, v641.headshot == true)
                    end
                end
            else
                if v562 and decider and not fought and a8.Decider then
                    a8.Decider.Stop(false)
                end

                v562 = nil

                if v524.on then
                    v524.on = false
                    v524.label.Visible = false
                end

                if v525.on then
                    v525.on = false
                    v525.label.Visible = false
                end

                if v529.on then
                    v529.on = false
                    v529.label.Visible = false
                end

                v514.Visible = false
                v27 = false
                v28 += 1
                stopFades(parent3, uiStroke2)
                parent3.Visible = false
                count += 1
                stopFades(parent2, uiStroke)
                parent2.Visible = false

                if not v27 then
                    parent3.Visible = false
                end
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function(a645)
            --[[
              line: 1562
              upvalues:
                state (copy, index: 1)
                count2 (ref,  index: 2)
                lookLock (copy, index: 3)
                v67 (ref,  index: 4)
                a8 (copy, index: 5)
                v381 (ref,  index: 6)
                count (ref,  index: 7)
                stopFades (copy, index: 8)
                parent2 (copy, index: 9)
                uiStroke (copy, index: 10)
                v27 (ref,  index: 11)
                parent3 (copy, index: 12)
                renderSteppedConnection (ref,  index: 13)
                runService (copy, index: 14)
                cdFrame (copy, index: 15)
                v562 (ref,  index: 16)
                decider (ref,  index: 17)
                fought (ref,  index: 18)
                v524 (copy, index: 19)
                v525 (copy, index: 20)
                v529 (copy, index: 21)
                v514 (copy, index: 22)
                v28 (ref,  index: 23)
                uiStroke2 (copy, index: 24)
            ]]
            if a645 ~= "Match" and not state.Watching() then
                count2 += 1
                lookLock(false)
                local v646 = v67

                if v646 and v646.Visible then
                    a8.SetHudHidden("Intro", false)

                    if v381 then
                        v381.conn:Disconnect()
                        v381 = nil
                    end

                    v646.Visible = false
                end

                count += 1
                stopFades(parent2, uiStroke)
                parent2.Visible = false

                if not v27 then
                    parent3.Visible = false
                end
            end

            local v647 = state.SeesMatch()

            if v647 and not renderSteppedConnection then
                renderSteppedConnection = runService.RenderStepped:Connect(cdFrame)
                return
            end

            if not v647 and renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil

                if v562 and decider and not fought and a8.Decider then
                    a8.Decider.Stop(false)
                end

                v562 = nil

                if v524.on then
                    v524.on = false
                    v524.label.Visible = false
                end

                if v525.on then
                    v525.on = false
                    v525.label.Visible = false
                end

                if v529.on then
                    v529.on = false
                    v529.label.Visible = false
                end

                v514.Visible = false
                v27 = false
                v28 += 1
                stopFades(parent3, uiStroke2)
                parent3.Visible = false
            end
        end
    )

    state.WatchChanged:Connect(
        function(a648)
            --[[
              line: 1569
              upvalues:
                state (copy, index: 1)
                count2 (ref,  index: 2)
                lookLock (copy, index: 3)
                v67 (ref,  index: 4)
                a8 (copy, index: 5)
                v381 (ref,  index: 6)
                count (ref,  index: 7)
                stopFades (copy, index: 8)
                parent2 (copy, index: 9)
                uiStroke (copy, index: 10)
                v27 (ref,  index: 11)
                parent3 (copy, index: 12)
                renderSteppedConnection (ref,  index: 13)
                runService (copy, index: 14)
                cdFrame (copy, index: 15)
                v562 (ref,  index: 16)
                decider (ref,  index: 17)
                fought (ref,  index: 18)
                v524 (copy, index: 19)
                v525 (copy, index: 20)
                v529 (copy, index: 21)
                v514 (copy, index: 22)
                v28 (ref,  index: 23)
                uiStroke2 (copy, index: 24)
            ]]
            if not a648 and not state.InMatch() then
                count2 += 1
                lookLock(false)
                local v649 = v67

                if v649 and v649.Visible then
                    a8.SetHudHidden("Intro", false)

                    if v381 then
                        v381.conn:Disconnect()
                        v381 = nil
                    end

                    v649.Visible = false
                end

                count += 1
                stopFades(parent2, uiStroke)
                parent2.Visible = false

                if not v27 then
                    parent3.Visible = false
                end
            end

            local v650 = state.SeesMatch()

            if v650 and not renderSteppedConnection then
                renderSteppedConnection = runService.RenderStepped:Connect(cdFrame)
                return
            end

            if not v650 and renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil

                if v562 and decider and not fought and a8.Decider then
                    a8.Decider.Stop(false)
                end

                v562 = nil

                if v524.on then
                    v524.on = false
                    v524.label.Visible = false
                end

                if v525.on then
                    v525.on = false
                    v525.label.Visible = false
                end

                if v529.on then
                    v529.on = false
                    v529.label.Visible = false
                end

                v514.Visible = false
                v27 = false
                v28 += 1
                stopFades(parent3, uiStroke2)
                parent3.Visible = false
            end
        end
    )

    a8.Debug.banner = function(a651, a652)
        --[[
          line: 1577
          upvalues:
            state (copy, index: 1)
        ]]
        local matchEvent = state.MatchEvent
        local v654 = a652 or {}
        matchEvent:Fire(a651, v654)

        return true
    end

    a8.Debug.countdown = function(a655)
        --[[
          line: 1583
          upvalues:
            v562 (ref,  index: 1)
            decider (ref,  index: 2)
            fought (ref,  index: 3)
            a8 (copy, index: 4)
            v524 (copy, index: 5)
            v525 (copy, index: 6)
            v529 (copy, index: 7)
            v514 (copy, index: 8)
            v27 (ref,  index: 9)
            v28 (ref,  index: 10)
            stopFades (copy, index: 11)
            parent3 (copy, index: 12)
            uiStroke2 (copy, index: 13)
            state (copy, index: 14)
            digit (ref,  index: 15)
        ]]
        if a655 == "restart" then
            if v562 and decider and not fought and a8.Decider then
                a8.Decider.Stop(false)
            end

            v562 = nil

            if v524.on then
                v524.on = false
                v524.label.Visible = false
            end

            if v525.on then
                v525.on = false
                v525.label.Visible = false
            end

            if v529.on then
                v529.on = false
                v529.label.Visible = false
            end

            v514.Visible = false
            v27 = false
            v28 += 1
            stopFades(parent3, uiStroke2)
            parent3.Visible = false
        end

        local phase, v657 = state.PhaseClock()
        local v658 = {phase = phase, left = if 0 < v657 then v657 - state.Now() else 0}
        v658.running = v562 ~= nil
        v658.digit = digit
        v658.decider = decider
        v658.fought = fought
        v658.odd = if v524.on then v524.text else false
        v658.even = if v525.on then v525.text else false
        v658.fight = v529.on
        v658.sub = if parent3.Visible then parent3.Text else false
        return v658
    end
end

return v6