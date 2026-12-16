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
    local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
    local v21 = {}

    local function dress(parent)
        --[[
          name: dress
          line: 42
          upvalues:
            PlayerCard (copy, index: 1)
            v21 (copy, index: 2)
        ]]
        local art = PlayerCard.Art({Name = "Banner", Scrim = "bottom", Strength = 0.9, Focus = 0.62, ZIndex = 0, Parent = parent, Corner = UDim.new(0, 14)})
        v21[parent] = {art = art, title = PlayerCard.TitleLabel({Name = "Title", TextXAlignment = Enum.TextXAlignment.Center, Parent = parent})}
    end

    local function paintDress(inner, a27, a28, a29, textSize, a31)
        --[[
          name: paintDress
          line: 52
          upvalues:
            v21 (copy, index: 1)
            ui (copy, index: 2)
            PlayerCard (copy, index: 3)
        ]]
        local v32
        local v33
        local v34 = v21[inner]
        if not v34 then
            return
        end

        local flooredValue = math.floor(a28 * 0.5)

        if a31 then
            v32 = a31
        else
            v32 = a29 + textSize + 22
        end

        local v36 = ui.Compact and 12 or 60
        local v37 = math.max(40, (v32 + v36) - flooredValue)
        v34.art.Frame.Position = UDim2.fromOffset(-8, flooredValue)
        v34.art.Frame.Size = UDim2.new(1, 16, 0, v37)
        local clampedValue = math.clamp(((a28 + 2) - flooredValue) / v37, 0.05, 0.9)

        if a31 then
            v33 = a31
        else
            v33 = a29 + textSize + 22
        end

        local clampedValue2 = math.clamp(((v33 + 6) - flooredValue) / v37, clampedValue + 0.05, 0.97)
        v34.art.Scrim.Rotation = 90
        v34.art.Scrim.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75), NumberSequenceKeypoint.new(clampedValue, 0.3), NumberSequenceKeypoint.new(clampedValue2, 0.3), NumberSequenceKeypoint.new(math.min(clampedValue2 + 0.02, 0.99), 0.45), NumberSequenceKeypoint.new(1, 0.85)})

        if a27 then
            v34.art:Set(PlayerCard.BannerOf(a27))
            PlayerCard.SetTitle(v34.title, PlayerCard.TitleOf(a27))
        else
            v34.title.Visible = false
        end

        v34.title.Position = UDim2.fromOffset(-6, a29)
        v34.title.Size = UDim2.new(1, 12, 0, textSize + 2)
        v34.title.TextSize = textSize
    end

    local function anyTitle(a41)
        --[[
          name: anyTitle
          line: 83
          upvalues:
            PlayerCard (copy, index: 1)
        ]]
        for _, v43 in a41 do
            if PlayerCard.TitleOf(v43) ~= "" and PlayerCard.Title(PlayerCard.TitleOf(v43)) ~= nil then
                return true
            end
        end

        return false
    end

    local parent2 = ui.DisplayText({Name = "Slam", Text = "", TextSize = 100, StrokeThickness = 5, Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromOffset(900, 140), TextColor3 = colors.Text, Parent = parent})
    local uiStroke = parent2:FindFirstChildOfClass("UIStroke")
    local ui2 = ui.new("UIScale", {Name = "Scale", Parent = parent2})
    local parent3 = ui.new("TextLabel", {Name = "SlamSub", Text = "", TextSize = 30, Visible = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.36, 66), Size = UDim2.fromOffset(900, 40), FontFace = fonts.Title, TextColor3 = colors.TextDim, Parent = parent})
    ui.TextStroke(colors.Void, 2.5, 0.1).Parent = parent3
    local count = 0

    local function slamY()
        --[[
          name: slamY
          line: 126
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
          line: 129
          upvalues:
            ui (copy, index: 1)
        ]]
        if ui.Compact then
            return (UDim2.new(0.5, 0, 0.3, 52))
        end

        return (UDim2.new(0.5, 0, 0.36, 66))
    end

    local v51 = false
    local v52 = 0
    local uiStroke2 = parent3:FindFirstChildOfClass("UIStroke")
    local v54 = {}

    local function fadeTo(a56, a57: string, a58: number, a59: number)
        --[[
          name: fadeTo
          line: 140
          upvalues:
            v54 (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local v60 = v54[a56]
        if not v60 then
            v60 = {}
            v54[a56] = v60
        end

        table.insert(v60, ui.Tween(a56, TweenInfo.new(a59), {[a57] = a58}))
    end

    local function stopFades(...)
        --[[
          name: stopFades
          line: 148
          upvalues:
            v54 (copy, index: 1)
        ]]
        local v62 = {...}

        for _, v64 in v62 do
            if const v65 = v54[v64] then
                for _, v67 in v65 do
                    v67:Cancel()
                end

                table.clear(v65)
            end
        end
    end

    local function pinSub(text, a70)
        --[[
          name: pinSub
          line: 159
          upvalues:
            v52 (ref,  index: 1)
            parent3 (copy, index: 2)
            colors (copy, index: 3)
            v51 (ref,  index: 4)
            stopFades (copy, index: 5)
            uiStroke2 (copy, index: 6)
            ui (copy, index: 7)
            theme (copy, index: 8)
            fadeTo (copy, index: 9)
        ]]
        v52 += 1
        local v71 = v52

        if not text then
            if v51 then
                v51 = false
                fadeTo(parent3, "TextTransparency", 1, 0.2)
                fadeTo(uiStroke2, "Transparency", 1, 0.2)

                task.delay(
                    0.21,
                    function()
                        --[[
                          line: 177
                          upvalues:
                            v71 (copy, index: 1)
                            v52 (ref,  index: 2)
                            v51 (ref,  index: 3)
                            parent3 (copy, index: 4)
                        ]]
                        if v71 == v52 and not v51 then
                            parent3.Visible = false
                        end
                    end
                )
            end

            return
        end

        parent3.TextColor3 = a70 or colors.TextDim

        if not v51 or not parent3.Visible or parent3.Text ~= text then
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

        v51 = true
    end

    local function showSlam(text: string, textColor3, text2: string, a80: number, a81: boolean)
        --[[
          name: showSlam
          line: 184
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
            v51 (ref,  index: 10)
            colors (copy, index: 11)
            fadeTo (copy, index: 12)
        ]]
        count += 1
        local v82 = count
        stopFades(parent2, uiStroke, parent3, uiStroke2)
        parent2.Text = text
        parent2.TextColor3 = textColor3
        local udim2FromScale = UDim2.fromScale
        local v84 = ui.Compact and 0.3 or 0.36
        parent2.Position = udim2FromScale(0.5, v84)
        local scale = a81 ~= false and 1.2 or 0.84
        parent2.TextTransparency = 0
        uiStroke.Transparency = 0
        parent2.Visible = true
        ui2.Scale = scale * 1.8
        ui.Tween(ui2, theme.Tween.Slam, {Scale = scale})

        if not v51 then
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
            (a80 or 0.8),
            function()
                --[[
                  line: 207
                  upvalues:
                    v82 (copy, index: 1)
                    count (ref,  index: 2)
                    fadeTo (copy, index: 3)
                    parent2 (copy, index: 4)
                    uiStroke (copy, index: 5)
                    v51 (ref,  index: 6)
                    parent3 (copy, index: 7)
                    uiStroke2 (copy, index: 8)
                ]]
                if v82 ~= count then
                    return
                end

                fadeTo(parent2, "TextTransparency", 1, 0.25)
                fadeTo(uiStroke, "Transparency", 1, 0.25)

                if not v51 then
                    fadeTo(parent3, "TextTransparency", 1, 0.25)
                    fadeTo(uiStroke2, "Transparency", 1, 0.25)
                end

                task.delay(
                    0.26,
                    function()
                        --[[
                          line: 217
                          upvalues:
                            v82 (copy, index: 1)
                            count (ref,  index: 2)
                            parent2 (copy, index: 3)
                            v51 (ref,  index: 4)
                            parent3 (copy, index: 5)
                        ]]
                        if v82 == count then
                            parent2.Visible = false

                            if not v51 then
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
          line: 227
          upvalues:
            count (ref,  index: 1)
            stopFades (copy, index: 2)
            parent2 (copy, index: 3)
            uiStroke (copy, index: 4)
            v51 (ref,  index: 5)
            parent3 (copy, index: 6)
        ]]
        count += 1
        stopFades(parent2, uiStroke)
        parent2.Visible = false

        if not v51 then
            parent3.Visible = false
        end
    end

    local v91 = nil
    local count2 = 0
    local v93 = {}

    local function recordLook(a95)
        --[[
          name: recordLook
          line: 242
          upvalues:
            v93 (copy, index: 1)
        ]]
        local v96 = {}
        local descendants = a95:GetDescendants()
        table.insert(descendants, a95)

        for _, descendant in descendants do
            local v100 = {}

            if descendant:IsA("GuiObject") and descendant.BackgroundTransparency < 1 then
                v100.BackgroundTransparency = descendant.BackgroundTransparency
            end

            if (descendant:IsA("TextLabel") or descendant:IsA("TextButton")) and descendant.TextTransparency < 1 then
                v100.TextTransparency = descendant.TextTransparency
            elseif (descendant:IsA("ImageLabel") or descendant:IsA("ViewportFrame"))
                and descendant.ImageTransparency < 1
            then
                v100.ImageTransparency = descendant.ImageTransparency
            elseif descendant:IsA("UIStroke") and descendant.Transparency < 1 then
                v100.Transparency = descendant.Transparency
            end

            if next(v100) then
                v96[descendant] = v100
            end
        end

        v93[a95] = v96
    end

    local function setFade(a102, a103)
        --[[
          name: setFade
          line: 265
          upvalues:
            v93 (copy, index: 1)
        ]]
        local v104 = v93[a102] or {}

        for v105, v106 in v104 do
            for v107, v108 in v106 do
                v105[v107] = v108 + ((1 - v108) * a103)
            end
        end
    end

    local TribeEmblem = require(script.Parent.Parent:WaitForChild("TribeEmblem"))
    TribeEmblem.Init(ui)
    local v110 = {}
    Color3.fromRGB(255, 214, 110)
    local gold = colors.Gold

    local function buildFfa(parent)
        --[[
          name: buildFfa
          line: 281
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            fonts (copy, index: 3)
            GunGame (copy, index: 4)
            gold (copy, index: 5)
            theme (copy, index: 6)
            dress (copy, index: 7)
            recordLook (copy, index: 8)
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
        local parent6 = ui.new("Frame", {Name = "Ladder", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.26), Size = UDim2.fromOffset(900, 64), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent2})

        for layoutOrder, weapon in GunGame.LADDER do
            local v121, v122
            local v123 = layoutOrder == #GunGame.LADDER
            local newUi = ui.new
            local v125 = {Name = "W" .. layoutOrder}
            local udim2FromOffset = UDim2.fromOffset
            local v127 = v123 and 60 or 52
            local v128 = v123 and 60 or 52
            v125.Size = udim2FromOffset(v127, v128)
            v125.LayoutOrder = layoutOrder
            v125.BackgroundColor3 = if v123 then Color3.fromRGB(78, 56, 14) else Color3.fromRGB(26, 28, 36)
            v125.BackgroundTransparency = 0.15
            local v129 = ui.Corner(12)
            local stroke = ui.Stroke
            local v131 = if v123 then gold else colors.Stroke
            local v132 = v123 and 2.5 or 1

            if v123 then
                v121 = 0.1
                v122 = v129
            else
                v121 = 0.7
                v122 = v129
            end

            v125[1], v125[2] = v122, (stroke(v131, v132, v121))
            v125.Parent = parent6
            local parent7 = newUi("Frame", v125)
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
            dress(parent11)
            recordLook(parent11)
        end

        recordLook(parent3)
        recordLook(parent6)
        recordLook(parent8)
    end

    local function buildIntro()
        --[[
          name: buildIntro
          line: 360
          upvalues:
            ui (copy, index: 1)
            parent (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            fonts (copy, index: 5)
            dress (copy, index: 6)
            TribeEmblem (copy, index: 7)
            v110 (ref,  index: 8)
            recordLook (copy, index: 9)
            buildFfa (copy, index: 10)
        ]]
        local parent2 = ui.new("Frame", {Name = "Intro", Visible = false, Size = UDim2.fromScale(1, 1), Parent = parent})

        for index = 1, 2 do
            local name
            local v144 = if index == 1 then colors.Ally else colors.Enemy
            local newUi = ui.new
            local v146 = {}

            if index == 1 then
                name = "Left"
            else
                name = "Right"
            end

            v146.Name = name
            local v147 = Vector2.new
            local v148 = index ~= 1 and 1 or 0
            v146.AnchorPoint = v147(v148, 0)
            v147 = UDim2.fromScale
            local v149 = index ~= 1 and 1 or 0
            v146.Position = v147(v149, 0)
            v146.Size = UDim2.fromScale(0.5, 1)
            v146.BackgroundColor3 = Color3.new(1, 1, 1)
            v146.BackgroundTransparency = 0.08
            v146.ClipsDescendants = true
            local gradient = ui.Gradient
            local v151 = theme.Darken(v144, 0.45)
            local v152 = theme.Darken(v144, 0.82)
            local v153 = index ~= 1 and 180 or 0
            v146[1] = (gradient(v151, v152, v153))
            v146.Parent = parent2
            local parent3 = newUi("Frame", v146)
            local parent4 = ui.new("Frame", {Name = "Content", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.46), Size = UDim2.fromOffset(560, 380), Parent = parent3})
            ui.DisplayText({Name = "Tribe", Text = "WOLF", TextSize = 76, StrokeThickness = 4, Size = UDim2.new(1, 0, 0, 80), TextColor3 = theme.Lighten(v144, 0.3), Parent = parent4})
            local parent5 = ui.new("TextLabel", {Name = "Tag", Text = "3 V 3", TextSize = 22, Position = UDim2.fromOffset(0, 80), Size = UDim2.new(1, 0, 0, 30), FontFace = fonts.Title, TextColor3 = colors.TextDim, Parent = parent4})
            ui.TextStroke(colors.Void, 2, 0.3).Parent = parent5
            local parent6 = ui.new("Frame", {Name = "Fighters", Position = UDim2.fromOffset(0, 130), Size = UDim2.new(1, 0, 0, 220), (ui.List(Enum.FillDirection.Horizontal, 18, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)), Parent = parent4})

            for layoutOrder = 1, 3 do
                local parent7 = ui.new("Frame", {Name = "F" .. layoutOrder, Size = UDim2.fromOffset(150, 210), LayoutOrder = layoutOrder, Parent = parent6})
                local parent8 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), Parent = parent7})
                ui.new("ImageLabel", {Name = "Img", Size = UDim2.fromOffset(150, 150), BackgroundColor3 = theme.Darken(v144, 0.6), BackgroundTransparency = 0.1, ScaleType = Enum.ScaleType.Crop, ui.Corner(theme.Radius.Pill), (ui.Stroke(v144, 3, 0)), Parent = parent8})
                local parent9 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 21, Position = UDim2.fromOffset(-10, 156), Size = UDim2.new(1, 20, 0, 26), FontFace = fonts.Heavy, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent8})
                ui.TextStroke(colors.Void, 1.5, 0.2).Parent = parent9
                ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 15, Position = UDim2.fromOffset(0, 182), Size = UDim2.new(1, 0, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = parent8})
                dress(parent8)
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
        local v164 = {}

        for index = 1, 2 do
            local parent12 = ui.new("Frame", {Name = "Crest" .. index, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromOffset(140, 151), ZIndex = 5, (ui.new("UIScale", {Name = "Fit"})), Parent = parent11})
            v164[index] = TribeEmblem.new(140, {ZIndex = 5, Parent = parent12})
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
        v110 = v164
        recordLook((parent11:FindFirstChild("Crest" .. 1)))
        recordLook((parent11:FindFirstChild("Crest" .. 2)))
        recordLook(parent13)
        recordLook((parent2:FindFirstChild("VS")))
        recordLook((parent2:FindFirstChild("Map")))
        buildFfa(parent2)
        local v170 = {parent2:FindFirstChild("Left"), parent2:FindFirstChild("Right")}

        for _, v172 in v170 do
            for index = 1, 3 do
                recordLook((v172:FindFirstChild("Content"):FindFirstChild("Fighters"):FindFirstChild("F" .. index):FindFirstChild("Inner")))
            end
        end

        return parent2
    end

    local function teamTribe(a175)
        --[[
          name: teamTribe
          line: 575
        ]]
        local v176
        local tribe
        local v178 = {}

        if type(a175) ~= "table" or type(a175.members) ~= "table" then
            v176 = {}
        else
            v176 = a175.members
        end

        tribe = nil

        for _, v180 in v176 do
            local tribe2 = v180.tribe

            if type(tribe2) == "table" then
                if type(tribe2.id) ~= "number" then
                    continue
                end

                v178[tribe2.id] = (v178[tribe2.id] or 0) + 1

                if not (2 <= v178[tribe2.id]) then
                    continue
                end

                tribe = tribe2
            end
        end

        return tribe
    end

    local function fillFfa(a183, a184)
        --[[
          name: fillFfa
          line: 591
          upvalues:
            ui (copy, index: 1)
            state (copy, index: 2)
            anyTitle (copy, index: 3)
            paintDress (copy, index: 4)
            colors (copy, index: 5)
            theme (copy, index: 6)
            portraits (copy, index: 7)
            GunGame (copy, index: 8)
            a8 (copy, index: 9)
        ]]
        local v185
        local index
        local ffa = a183:FindFirstChild("Ffa")
        if not ffa then
            return false
        end

        local compact = ui.Compact
        local v189 = {}

        if type(a184) ~= "table" then
            v185 = {}
        else
            v185 = a184
        end

        for _, v191 in v185 do
            local v192

            if type(v191) ~= "table" or type(v191.members) ~= "table" then
                v192 = {}
            else
                v192 = v191.members
            end

            for _, v194 in v192 do
                table.insert(v189, v194)
            end
        end

        table.sort(
            v189,
            function(left, right)
                --[[
                  line: 604
                  upvalues:
                    state (copy, index: 1)
                ]]
                local v197 = left.id == state.MyId()
                local v198 = right.id == state.MyId()

                if v197 ~= v198 then
                    return v197
                end

                return false
            end
        )

        local v199 = compact and 96 or 132
        local v200 = anyTitle(v189)
        local fighters = ffa:FindFirstChild("Fighters")
        local udim2FromScale = UDim2.fromScale
        local v203 = compact and 0.4 or 0.42
        fighters.Position = udim2FromScale(0.5, v203)
        local uiListLayout = fighters:FindFirstChildOfClass("UIListLayout")
        local newUDim = UDim.new
        local v206 = compact and 12 or 22
        uiListLayout.Padding = newUDim(0, v206)

        for index = 1, 6 do
            local textSize
            local v208 = fighters:FindFirstChild("F" .. index)
            local v209 = v189[index]
            v208.Visible = v209 ~= nil
            v208.Size = UDim2.fromOffset(v199 + 18, v199 + 64 + ((v200 and (compact and 19 or 15)) or 0))
            local inner = v208:FindFirstChild("Inner")
            local img = inner:FindFirstChild("Img")
            img.Size = UDim2.fromOffset(v199, v199)
            local name = inner:FindFirstChild("Name")
            local sub = inner:FindFirstChild("Sub")
            name.Position = UDim2.fromOffset(-10, v199 + 6)

            if compact then
                textSize = 17
            else
                textSize = 20
            end

            name.TextSize = textSize
            local udim2FromOffset = UDim2.fromOffset
            local v215 = compact and 28 or 32
            sub.Position = udim2FromOffset(0, v199 + v215 + ((v200 and (compact and 19 or 15)) or 0))
            sub.TextSize = compact and 13 or 15
            local v216 = compact and 28 or 32
            local v217 = v199 + v216
            local textSize2 = compact and 15 or 12
            local v219 = compact and 28 or 32
            paintDress(inner, v209, v199, v217, textSize2, (v199 + v219 + ((v200 and (compact and 19 or 15)) or 0)) + 20)

            if v209 then
                local v220
                local v221
                local v222 = v209.id == state.MyId()
                local v223 = if v222 then colors.Ally else colors.Enemy
                img.BackgroundColor3 = theme.Darken(v223, 0.6)

                if const uiStroke = img:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Color = v223
                    uiStroke.Thickness = v222 and 4 or 3
                end

                portraits.Apply(img, v209, 150)

                if type(v209.tribe) == "table" and type(v209.tribe.tag) == "string" then
                    v220 = "[" .. v209.tribe.tag .. "] "
                else
                    v220 = ""
                end

                name.Text = v220 .. tostring(v209.name or "?")

                if v222 then
                    v221 = colors.Accent
                else
                    v221 = colors.Text
                end

                name.TextColor3 = v221
                sub.Text = v222 and "YOU" or "LEVEL " .. tostring(v209.level or 1)
                sub.TextColor3 = if v222 then theme.Lighten(colors.Ally, 0.3) else colors.TextDim
            end
        end

        local ladder = ffa:FindFirstChild("Ladder")
        local v226 = compact and 40 or 52
        local udim2FromScale2 = UDim2.fromScale
        local _
        index = compact and 0.25 or 0.26
        ladder.Position = udim2FromScale2(0.5, index)

        for _, child in ladder:GetChildren() do
            if child:IsA("Frame") then
                local weapon = child:GetAttribute("Weapon")
                local glow = child.LayoutOrder == #GunGame.LADDER
                local v233 = if glow then v226 + 8 else v226
                child.Size = UDim2.fromOffset(v233, v233)

                if type(weapon) ~= "string" then
                    continue
                end

                a8.WeaponIcon.Set(child:FindFirstChild("Icon"), weapon, {glow = glow})
            end
        end

        local v234 = ladder:FindFirstChildOfClass("UIListLayout")
        local newUDim2 = UDim.new
        local v236 = compact and 4 or 6
        v234.Padding = newUDim2(0, v236)
        local cap = ffa:FindFirstChild("Cap")
        v234 = UDim2.new
        local v238 = compact and 0.25 or 0.26
        cap.Position = v234(0.5, 0, v238, v226 + 18)
        cap.TextSize = compact and 14 or 17
        local head = ffa:FindFirstChild("Head")
        local udim2FromScale3 = UDim2.fromScale
        index = compact and 0.03 or 0.06
        head.Position = udim2FromScale3(0.5, index)
        ui.GetScaleObj(head).Scale = compact and 0.78 or 1

        return true
    end

    local function fillIntro(a242, a243)
        --[[
          name: fillIntro
          line: 672
          upvalues:
            state (copy, index: 1)
            fillFfa (copy, index: 2)
            a8 (copy, index: 3)
            ui (copy, index: 4)
            teamTribe (copy, index: 5)
            colors (copy, index: 6)
            Tribes (copy, index: 7)
            theme (copy, index: 8)
            anyTitle (copy, index: 9)
            paintDress (copy, index: 10)
            portraits (copy, index: 11)
            Tips (copy, index: 12)
            GunGame (copy, index: 13)
            v110 (ref,  index: 14)
        ]]
        local v244
        local v245
        local mapThumb
        local v247
        local v248
        local v249 = type(a243.teams) == "table" and a243.teams
            or state.Match and state.Match.teams
            or {}
        local v250 = a243.ffa == true or a243.mode == "gungame"
        a242:SetAttribute("Ffa", v250)
        a242:FindFirstChild("Ffa").Visible = v250
        a242:FindFirstChild("Left").Visible = not v250
        a242:FindFirstChild("Right").Visible = not v250

        if v250 then
            a242:SetAttribute("Clash", false)
            a242:FindFirstChild("Clash").Visible = false
            fillFfa(a242, v249)
        end

        local v251 = state.MyTeam()
        local v252 = state.TeamSize(v249)
        local v253 = v252 == 1
        local v254 = v253
            and (state.IsDuel()
                or a243.mode == "1v1"
                or not (a8.Custom and a8.Custom.IsServer and a8.Custom.IsServer()))

        if v253 then
            v244 = ui.Compact and 160 or 204
        else
            v244 = ui.Compact and 124 or 150
        end

        local textSize = ui.Compact and 16 or v253 and 14 or 12
        local v256 = textSize + 4
        local v257 = {teamTribe(v249[v251]), (teamTribe(v249[3 - v251]))}
        local clash = v257[1] ~= nil and v257[2] ~= nil and v257[1].id ~= v257[2].id
        a242:SetAttribute("Clash", clash)

        for v259, v260 in {v251, 3 - v251} do
            local text2
            local v262
            local v263 = v259 ~= 1 and "Right" or "Left"
            local v264 = a242:FindFirstChild(v263)
            local content = v264:FindFirstChild("Content")
            local v266 = v249[v260] or {}
            local tribe = content:FindFirstChild("Tribe")
            local v268 = if v259 == 1 then colors.Ally else colors.Enemy
            local v269 = if clash then Tribes.Color(v257[v259].color1) else v268

            if const uiGradient = v264:FindFirstChildOfClass("UIGradient") then
                uiGradient.Color = ColorSequence.new(theme.Darken(v269, 0.45), theme.Darken(v269, 0.82))
            end

            tribe.AutoLocalize = not clash

            if clash then
                local stringUpper = string.upper
                local v272 = v257[v259].name or v257[v259].tag
                text2 = stringUpper((tostring(v272)))
            elseif v254 then
                text2 = v259 ~= 1 and "OPPONENT" or "YOU"
            else
                text2 = v259 ~= 1 and "ENEMY TEAM" or "YOUR TEAM"
            end

            tribe.Text = text2
            tribe.TextColor3 = theme.Lighten(v269, 0.3)

            if const tag = content:FindFirstChild("Tag") then
                if tag:GetAttribute("Default") == nil then
                    tag:SetAttribute("Default", tag.Text)
                end

                local v274 = v257[v259]

                if clash then
                    local v275
                    local text = tostring(v274.tag)

                    if v259 == 1 then
                        v275 = "YOUR TRIBE"
                    else
                        v275 = "ENEMY TRIBE"
                    end

                    tag.Text = "[" .. text .. "]  ·  " .. v275
                    tag.TextColor3 = theme.Lighten(v268, 0.35)
                else
                    local v277

                    if v274 then
                        v277 = "TRIBE  [" .. tostring(v274.tag) .. "]"
                    else
                        v277 = if v252 ~= 3 then string.format("%d V %d", v252, v252) else tostring(tag:GetAttribute("Default"))
                    end

                    tag.Text = v277
                    tag.TextColor3 = if v274 then Tribes.TextColor(v274.color1) else colors.TextDim
                end
            end

            local fighters = content:FindFirstChild("Fighters")

            if type(v266.members) == "table" then
                v262 = v266.members
            else
                v262 = {}
            end

            local v279 = anyTitle(v262)
            local uiListLayout = fighters:FindFirstChildOfClass("UIListLayout")
            local newUDim = UDim.new
            local v282 = ui.Compact and not v253 and 16 or 18
            uiListLayout.Padding = newUDim(0, v282)

            for memberKey = 1, 3 do
                local v284
                local textSize2
                local v286 = fighters:FindFirstChild("F" .. memberKey)
                local inner = v286:FindFirstChild("Inner")
                local member = type(v266.members) == "table" and v266.members[memberKey] or nil
                v286.Visible = member ~= nil
                local udim2FromOffset = UDim2.fromOffset
                local v290 = v244 + 60
                local v291 = not v279 and 0 or v256
                v286.Size = udim2FromOffset(v244, v290 + v291)
                local v292 = v284:FindFirstChild("Img")
                v292.Size = UDim2.fromOffset(v244, v244)

                if const uiStroke = v292:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Thickness = v253 and 4 or 3
                end

                local v294 = v284:FindFirstChild("Name")
                v294.Position = UDim2.fromOffset(-10, v244 + 6)

                if v253 then
                    textSize2 = 25
                else
                    textSize2 = 21
                end

                v294.TextSize = textSize2
                local v295 = UDim2.new
                local v296 = v253 and 30 or 26
                v294.Size = v295(1, 20, 0, v296)
                local v297 = v284:FindFirstChild("Sub")
                v295 = UDim2.fromOffset
                local v298 = v253 and 36 or 32
                local v299 = v244 + v298
                local v300 = not v279 and 0 or v256
                v297.Position = v295(0, v299 + v300)
                v297.TextSize = v253 and 16 or 15
                local v301 = v253 and 36 or 32
                local v302 = v244 + v301
                local v303 = v253 and 36 or 32
                local v304 = v244 + v303
                local v305 = not v279 and 0 or v256
                paintDress(inner, member, v244, v302, textSize, (v304 + v305) + 20)

                if member then
                    local v306
                    local v307
                    local apply = portraits.Apply
                    local v309 = v253 and 420 or 150
                    apply(v292, member, v309)
                    local name = inner:FindFirstChild("Name")

                    if type(member.tribe) == "table" and type(member.tribe.tag) == "string" then
                        v306 = "[" .. member.tribe.tag .. "] "
                    else
                        v306 = ""
                    end

                    name.Text = v306 .. tostring(member.name or "?")

                    if member.id == state.MyId() then
                        v307 = colors.Accent
                    else
                        v307 = colors.Text
                    end

                    name.TextColor3 = v307
                    inner:FindFirstChild("Sub").Text = "LEVEL " .. tostring(member.level or 1)
                end
            end
        end

        local map = a242:FindFirstChild("Map")
        local mapName = map:FindFirstChild("MapName")
        local stringUpper = string.upper
        local mapName2 = a243.mapName or state.Match and state.Match.mapName or "ARENA"
        mapName.Text = stringUpper((tostring(mapName2)))
        local thumb = map:FindFirstChild("Thumb")
        local mapThumb2 = a243.mapThumb or state.Match and state.Match.mapThumb
        local compact = ui.Compact

        if compact then
            v245 = 200
        else
            v245 = 280
        end

        local v318 = compact and 112 or 158
        local udim2FromOffset = UDim2.fromOffset
        local v320 = compact and 640 or 760
        map.Size = udim2FromOffset(v320, v318 + 18)
        local newUDim2 = UDim2.new
        local v322 = compact and -14 or -40
        map.Position = newUDim2(0.5, 0, 1, v322)
        thumb.Size = UDim2.fromOffset(v245, v318)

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
                          line: 785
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
            v247 = v245 + 26
        else
            v247 = 16
        end

        for _, v325 in {"MapName", "Mode", "Tip"} do
            local v326 = map:FindFirstChild(v325)
            v326.Position = UDim2.fromOffset(v247, v326.Position.Y.Offset)
            v326.Size = UDim2.new(1, -(v247 + 16), 0, v326.Size.Y.Offset)
            v326.TextXAlignment = if visible then Enum.TextXAlignment.Left else Enum.TextXAlignment.Center
        end

        local tip = map:FindFirstChild("Tip")
        local next = Tips.Next
        local v329 = v250 and "gungame" or nil
        tip.Text = "TIP  ·  " .. next(v329)
        tip.Size = UDim2.new(1, -(v247 + 16), 0, v318 - 80)
        tip.TextSize = compact and 17 or 19
        local v330 = tonumber((a243 and a243.roundsToWin)) or state.RoundsToWin()
        local holder = a243 and a243.holder

        if type(holder) ~= "table" or type(holder.tag) ~= "string" then
            v248 = ""
        else
            v248 = "  ·  HELD BY [" .. holder.tag .. "]"
        end

        map:FindFirstChild("Mode").Text = if v250 then string.format("GUN GAME  ·  %d WEAPONS", GunGame.Steps()) else string.format("%dV%d  ·  BEST OF %d%s", v252, v252, (v330 * 2) - 1, v248)
        local clash2 = a242:FindFirstChild("Clash")
        clash2.Visible = clash and not v250

        if clash then
            local v333 = v257[1]
            local v334 = v110[1]
            v334:Set(v333.icon, v333.color1, v333.color2, v333.tag)
            local v335 = v257[2]
            local v336 = v110[2]
            v336:Set(v335.icon, v335.color1, v335.color2, v335.tag)
            local stringUpper2 = string.upper
            local mapName3 = a243.mapName or state.Match and state.Match.mapName or "this map"
            local uppercaseText = stringUpper2((tostring(mapName3)))
            local sub = clash2:FindFirstChild("Sub")
            local isServer = a8.Custom and a8.Custom.IsServer and a8.Custom.IsServer()
            local v342 = false

            if isServer then
                sub.Text = "CUSTOM MATCH  ·  NO GLORY AT STAKE"
                return
            end

            if type(holder) == "table" then
                if holder.id == v257[1].id then
                    v342 = true
                elseif holder.id == v257[2].id then
                    v342 = true
                end
            end

            if v342 then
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

    local function lookLock(a345: boolean)
        --[[
          name: lookLock
          line: 840
          upvalues:
            result (ref,  index: 1)
            replicatedStorage (copy, index: 2)
        ]]
        if result == nil then
            local camera = replicatedStorage:WaitForChild("Shared"):FindFirstChild("Camera")

            local success, result2 = pcall(
                function()
                    --[[
                      line: 843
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
            if a345 then
                result.PushLookLock("Intro")
            else
                result.PopLookLock("Intro")
            end
        end
    end

    local function c01(a350: number)
        --[[
          name: c01
          line: 865
        ]]
        return (math.clamp(a350, 0, 1))
    end

    local function quadIn(a352)
        --[[
          name: quadIn
          line: 868
        ]]
        return a352 * a352
    end

    local function quadOut(a354)
        --[[
          name: quadOut
          line: 871
        ]]
        return 1 - ((1 - a354) * (1 - a354))
    end

    local function quartOut(a356)
        --[[
          name: quartOut
          line: 874
        ]]
        return 1 - ((1 - a356) ^ 4)
    end

    local function quintOut(a358)
        --[[
          name: quintOut
          line: 877
        ]]
        return 1 - ((1 - a358) ^ 5)
    end

    local function backOut(a360)
        --[[
          name: backOut
          line: 880
        ]]
        local v361 = a360 - 1
        return (((v361 * 2.70158) * v361) * v361) + 1 + ((v361 * 1.70158) * v361)
    end

    local function lerp(a363, a364, a365)
        --[[
          name: lerp
          line: 884
        ]]
        return a363 + ((a364 - a363) * a365)
    end

    local function newClashState(a367: number?)
        --[[
          name: newClashState
          line: 888
        ]]
        local random = Random.new((a367 or (os.clock() * 1000)))
        local sparks = {}

        for index = 1, 8 do
            sparks[index] = {a = (((index - 1) / 8) * math.pi) * 2 + random:NextNumber(-0.25, 0.25), d = random:NextNumber(170, 260), dur = random:NextNumber(0.35, 0.5)}
        end

        return {sparks = sparks}
    end

    local function clashLook(a372, a373, a374, a375)
        --[[
          name: clashLook
          line: 898
          upvalues:
            ui (copy, index: 1)
            v110 (ref,  index: 2)
            setFade (copy, index: 3)
        ]]
        local v376
        local backgroundTransparency
        local v378
        local imageTransparency
        local imageTransparency2
        local clash = a372:FindFirstChild("Clash")
        local compact = ui.Compact

        if compact then
            v376 = 0.085
        else
            v376 = 0.4
        end

        local v383 = compact and 28 or 56
        local v384 = compact and 232 or 80

        local function vis(a386)
            --[[
              name: vis
              line: 903
              upvalues:
                a374 (copy, index: 1)
            ]]
            return 1 - ((1 - a386) * (1 - a374))
        end

        local v387 = a373 - 0.45

        for index = 1, 2 do
            local scale
            local v390 = clash:FindFirstChild("Crest" .. index)
            local v391 = index ~= 1 and 1 or -1
            local startValue = UDim2.new((v391 * 0.62) + 0.5, 0, v376, 0)
            local udim2 = UDim2.new(0.5, v391 * v383, v376, 0)
            local targetValue = UDim2.new(0.5, v391 * v384, v376, 0)

            if not (v387 < 0) then
                v390.Position = udim2:Lerp(targetValue, 1 - ((1 - math.clamp(v387 / 0.45, 0, 1)) ^ 5))
                v390.Rotation = 0
            else
                local clampedValue = math.clamp((a373 - 0.09) / 0.36, 0, 1)
                local alpha = clampedValue * clampedValue
                v390.Position = startValue:Lerp(udim2, alpha)
                v390.Rotation = v391 * 18 * (1 - alpha)
            end

            v390:FindFirstChild("Fit").Scale = compact and 0.5 or 1
            local scaleObj = ui.GetScaleObj(v110[index].Instance)

            if not (v387 < 0) then
                local v398 = math.clamp(v387 / 0.35, 0, 1) - 1
                scale = ((((v398 * 2.70158) * v398) * v398) + 1 + ((v398 * 1.70158) * v398)) * -0.17999999999999994 + 1.18
            else
                scale = 1
            end

            scaleObj.Scale = scale
            setFade(v390, a374)
        end

        local flash = clash:FindFirstChild("Flash")

        if not (v387 < 0) then
            local clampedValue = math.clamp(v387 / 0.32, 0, 1)
            backgroundTransparency = 1 - (1 - (((1 - ((1 - clampedValue) * (1 - clampedValue))) * 0.5) + 0.5)) * (1 - a374)
        else
            backgroundTransparency = 1
        end

        flash.BackgroundTransparency = backgroundTransparency
        local ring = clash:FindFirstChild("Ring")
        local v402 = 1 - (1 - math.clamp(v387 / 0.55, 0, 1)) ^ 4

        if compact then
            v378 = 380
        else
            v378 = 640
        end

        ring.Position = UDim2.fromScale(0.5, v376)
        ring.Size = UDim2.fromOffset(((v378 - 60) * v402) + 60, ((v378 - 60) * v402) + 60)
        ring.ImageTransparency = v387 < 0 and 1 or 1 - (1 - ((v402 * 0.95) + 0.05)) * (1 - a374)
        local flare = clash:FindFirstChild("Flare")
        local v404 = 1 - (1 - math.clamp(v387 / 0.5, 0, 1)) ^ 4
        flare.Position = UDim2.fromScale(0.5, v376)
        flare.Size = UDim2.fromOffset((v404 * 1060) + 240, (v404 * 40) + 90)

        if not (v387 < 0) then
            imageTransparency = 1 - (1 - v404) * (1 - a374)
        else
            imageTransparency = 1
        end

        flare.ImageTransparency = imageTransparency

        for v405, spark in a375.sparks do
            local v407
            local imageTransparency3
            local v409 = clash:FindFirstChild("Spark" .. v405)
            local v410 = 1 - (1 - math.clamp(v387 / spark.dur, 0, 1)) ^ 4
            local d = spark.d

            if compact then
                v407 = 0.6
            else
                v407 = 1
            end

            local v412 = d * v407 * v410
            v409.Rotation = math.deg(spark.a)
            v409.Position = UDim2.new(0.5, math.cos(spark.a) * v412, v376, math.sin(spark.a) * v412)
            v409.Size = UDim2.fromOffset((v410 * -70) + 110, (v410 * -10) + 18)

            if not (v387 < 0) then
                imageTransparency3 = 1 - (1 - v410) * (1 - a374)
            else
                imageTransparency3 = 1
            end

            v409.ImageTransparency = imageTransparency3
        end

        local vector2 = Vector2.zero

        if 0 <= v387 and v387 < 0.14 then
            vector2 = ({Vector2.new(10, -6), Vector2.new(-8, 5), Vector2.new(5, 3), Vector2.new(-3, -2)})[math.floor(v387 / 0.035) + 1]
        end

        a372.Position = UDim2.fromOffset(vector2.X, vector2.Y)
        local rays = clash:FindFirstChild("Rays")
        rays.Position = UDim2.fromScale(0.5, v376)
        rays.Size = if compact then UDim2.fromOffset(380, 380) else UDim2.fromOffset(620, 620)

        if not (v387 < 0) then
            local clampedValue = math.clamp(v387 / 0.6, 0, 1)
            imageTransparency2 = 1 - (1 - (((1 - ((1 - clampedValue) * (1 - clampedValue))) * 0.20000000000000007) + 0.35)) * (1 - a374)
        else
            imageTransparency2 = 1
        end

        rays.ImageTransparency = imageTransparency2
        rays.Rotation = math.clamp(v387 / 6, 0, 1) * 40
        local title = clash:FindFirstChild("Title")
        title.Visible = 0 <= v387
        local udim2FromScale = UDim2.fromScale
        local v418 = compact and 0.085 or 0.1
        title.Position = udim2FromScale(0.5, v418)
        title.TextSize = compact and 54 or 84
        local scaleObj = ui.GetScaleObj(title)
        local v420 = math.clamp(v387 / 0.28, 0, 1) - 1
        scaleObj.Scale = (((((v420 * 2.70158) * v420) * v420) + 1 + ((v420 * 1.70158) * v420)) * -1.2000000000000002) + 2.2
        setFade(title, a374)
        local sub = clash:FindFirstChild("Sub")
        sub.Visible = not compact
        local clampedValue = math.clamp((v387 - 0.15) / 0.3, 0, 1)
        local v423 = 1 - (1 - clampedValue) * (1 - clampedValue)
        sub.TextTransparency = 1 - ((1 - (1 - v423)) * (1 - a374))

        if const uiStroke = sub:FindFirstChildOfClass("UIStroke") then
            uiStroke.Transparency = 1 - ((1 - ((v423 * -0.75) + 1)) * (1 - a374))
        end
    end

    local v425 = nil

    local function stopClash()
        --[[
          name: stopClash
          line: 978
          upvalues:
            v425 (ref, index: 1)
        ]]
        if v425 then
            v425.conn:Disconnect()
            v425 = nil
        end
    end

    local function playClash(a428)
        --[[
          name: playClash
          line: 984
          upvalues:
            v425 (ref,  index: 1)
            newClashState (copy, index: 2)
            a8 (copy, index: 3)
            runService (copy, index: 4)
            clashLook (copy, index: 5)
        ]]
        if v425 then
            v425.conn:Disconnect()
            v425 = nil
        end

        local v429 = newClashState()
        local timestamp = os.clock()
        local v431 = false
        a8.Sounds.Play("UI/Whoosh")
        local v432 = {}

        v432.conn = runService.RenderStepped:Connect(
            function()
                --[[
                  line: 991
                  upvalues:
                    timestamp (copy, index: 1)
                    v431 (ref,  index: 2)
                    a8 (copy, index: 3)
                    v432 (copy, index: 4)
                    clashLook (copy, index: 5)
                    a428 (copy, index: 6)
                    v429 (copy, index: 7)
                    v425 (ref,  index: 8)
                ]]
                local timestamp2 = os.clock()
                local elapsedTime = timestamp2 - timestamp

                if not v431 and 0.45 <= elapsedTime then
                    v431 = true
                    a8.Sounds.Play("Match/Tribe_Clash")
                end

                local v435 = not v432.outAt and 0 or math.clamp((timestamp2 - v432.outAt) / 0.2, 0, 1)
                clashLook(a428, elapsedTime, v435, v429)

                if 1 <= v435 and v425 then
                    v425.conn:Disconnect()
                    v425 = nil
                end
            end
        )

        v425 = v432
        clashLook(a428, 0, 0, v429)
    end

    local function hideIntro(a437: nil)
        --[[
          name: hideIntro
          line: 1008
          upvalues:
            count2 (ref,  index: 1)
            lookLock (copy, index: 2)
            v91 (ref,  index: 3)
            a8 (copy, index: 4)
            v425 (ref,  index: 5)
            ui (copy, index: 6)
        ]]
        count2 += 1
        lookLock(false)
        local v438 = v91

        if not v438 or not v438.Visible then
            return
        end

        a8.SetHudHidden("Intro", false)

        if a437 then
            if v425 then
                v425.conn:Disconnect()
                v425 = nil
            end

            v438.Visible = false

            return
        end

        local v439 = count2
        local left = v438:FindFirstChild("Left")
        local right = v438:FindFirstChild("Right")
        ui.Tween(left, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.fromScale(-0.55, 0)})
        ui.Tween(right, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.fromScale(1.55, 0)})
        ui.FadeOut(v438:FindFirstChild("VS"), TweenInfo.new(0.2))
        ui.FadeOut(v438:FindFirstChild("Map"), TweenInfo.new(0.2))

        if v438:GetAttribute("Ffa") == true then
            local ffa = v438:FindFirstChild("Ffa")

            for _, v444 in {"Head", "Ladder", "Cap"} do
                ui.FadeOut(ffa:FindFirstChild(v444), TweenInfo.new(0.22))
            end

            for _, child in ffa:FindFirstChild("Fighters"):GetChildren() do
                if const inner = child:FindFirstChild("Inner") then
                    ui.FadeOut(inner, TweenInfo.new(0.22))
                end
            end

            local v448 = {BackgroundTransparency = 1}
            ui.Tween(ffa:FindFirstChild("Backdrop"), TweenInfo.new(0.34, Enum.EasingStyle.Quad), v448)

            for _, v450 in {"Rays", "Glow"} do
                local v451 = {ImageTransparency = 1}
                ui.Tween(ffa:FindFirstChild(v450), TweenInfo.new(0.3), v451)
            end
        end

        if v425 then
            v425.outAt = os.clock()
        end

        task.delay(
            0.36,
            function()
                --[[
                  line: 1048
                  upvalues:
                    v439 (copy, index: 1)
                    count2 (ref,  index: 2)
                    v438 (copy, index: 3)
                ]]
                if v439 == count2 then
                    v438.Visible = false
                end
            end
        )
    end

    local function showIntro(a453)
        --[[
          name: showIntro
          line: 1055
          upvalues:
            v91 (ref,  index: 1)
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
        v91 = v91 or buildIntro()
        local v454 = v91
        fillIntro(v454, a453)
        count2 += 1
        local v455 = count2
        v454.Visible = true
        a8.SetHudHidden("Intro", true)
        lookLock(true)
        local left = v454:FindFirstChild("Left")
        local right = v454:FindFirstChild("Right")
        left.Position = UDim2.fromScale(-0.55, 0)
        right.Position = UDim2.fromScale(1.55, 0)
        ui.Tween(left, TweenInfo.new(0.45, Enum.EasingStyle.Quint), {Position = UDim2.fromScale(0, 0)})
        ui.Tween(right, TweenInfo.new(0.45, Enum.EasingStyle.Quint), {Position = UDim2.fromScale(1, 0)})
        local vs = v454:FindFirstChild("VS")
        ui.Unfade(vs)
        vs.Visible = false

        if v454:GetAttribute("Ffa") ~= true then
            if v454:GetAttribute("Clash") ~= true then
                task.delay(
                    0.35,
                    function()
                        --[[
                          line: 1134
                          upvalues:
                            v455 (copy, index: 1)
                            count2 (ref,  index: 2)
                            vs (copy, index: 3)
                            ui (copy, index: 4)
                            theme (copy, index: 5)
                        ]]
                        if v455 ~= count2 then
                            return
                        end

                        vs.Visible = true
                        ui.Pop(vs, 2.4, theme.Tween.Slam)
                    end
                )
            else
                playClash(v454)
            end
        else
            local ffa = v454:FindFirstChild("Ffa")
            local backdrop = ffa:FindFirstChild("Backdrop")
            backdrop.BackgroundTransparency = 1
            local v461 = {BackgroundTransparency = 0.06}
            ui.Tween(backdrop, TweenInfo.new(0.3, Enum.EasingStyle.Quad), v461)
            local rays = ffa:FindFirstChild("Rays")
            local glow = ffa:FindFirstChild("Glow")
            rays.ImageTransparency = 1
            glow.ImageTransparency = 1
            local v464 = {ImageTransparency = 0.86}
            ui.Tween(rays, TweenInfo.new(0.6, Enum.EasingStyle.Quad), v464)
            local v465 = {ImageTransparency = 0.72}
            ui.Tween(glow, TweenInfo.new(0.6, Enum.EasingStyle.Quad), v465)
            local head = ffa:FindFirstChild("Head")
            ui.Unfade(head)
            local title = head:FindFirstChild("Title")
            title.Visible = false

            task.delay(
                0.12,
                function()
                    --[[
                      line: 1088
                      upvalues:
                        v455 (copy, index: 1)
                        count2 (ref,  index: 2)
                        title (copy, index: 3)
                        ui (copy, index: 4)
                        theme (copy, index: 5)
                    ]]
                    if v455 == count2 then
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
                    local v472 = {Scale = 1}
                    ui.Tween(scaleObj, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0.32 + (child.LayoutOrder * 0.035)), v472)
                end
            end

            for index = 0, 16 do
                task.delay(
                    (index * 0.3) + 0.95,
                    function()
                        --[[
                          line: 1109
                          upvalues:
                            v455 (copy, index: 1)
                            count2 (ref,  index: 2)
                            ladder (copy, index: 3)
                            index (copy, index: 4)
                        ]]
                        if v455 ~= count2 then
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

        local map = v454:FindFirstChild("Map")
        ui.Unfade(map)
        ui.Enter(map, Vector2.new(0, 40), 0.5)

        for index = 1, 2 do
            local v486 = if index == 1 then left else right
            local fighters = v486:FindFirstChild("Content"):FindFirstChild("Fighters")

            for index2 = 1, 3 do
                local inner = fighters:FindFirstChild("F" .. index2):FindFirstChild("Inner")
                ui.Unfade(inner)
                ui.Enter(inner, Vector2.new(0, 30), (index2 * 0.08) + 0.2, UDim2.new())
            end
        end

        local phaseEndsAt = state.Match and state.Match.phase == "Intro" and state.Match.phaseEndsAt or 0
        local v491 = not (0 < phaseEndsAt) and 4 or math.clamp(phaseEndsAt - state.Now(), 1.5, 6)

        task.delay(
            v491 - 0.3,
            function()
                --[[
                  line: 1158
                  upvalues:
                    v455 (copy, index: 1)
                    count2 (ref,  index: 2)
                    hideIntro (copy, index: 3)
                ]]
                if v455 == count2 then
                    hideIntro()
                end
            end
        )
    end

    local v492 = nil

    a8.Debug.introScrub = function(a493, a494, a495)
        --[[
          line: 1170
          upvalues:
            v425 (ref,  index: 1)
            count2 (ref,  index: 2)
            v91 (ref,  index: 3)
            buildIntro (copy, index: 4)
            fillIntro (copy, index: 5)
            v492 (ref,  index: 6)
            newClashState (copy, index: 7)
            ui (copy, index: 8)
            setFade (copy, index: 9)
            clashLook (copy, index: 10)
            a8 (copy, index: 11)
        ]]
        if type(a493) == "table" then
            if v425 then
                v425.conn:Disconnect()
                v425 = nil
            end

            count2 += 1
            v91 = v91 or buildIntro()
            fillIntro(v91, a493)
            v91.Visible = true
            v492 = newClashState(7)
        end

        local v496 = v91

        if not v496 or type(a494) ~= "number" then
            return false
        end

        local v497
        local v498

        if type(a495) ~= "number" then
            v497 = 3
        else
            v497 = a495
        end

        local v499 = v497 - 0.3
        local clash = v496:GetAttribute("Clash") == true
        local v501 = 1 - (1 - math.clamp(a494 / 0.45, 0, 1)) ^ 5
        local clampedValue = math.clamp((a494 - v499) / 0.35, 0, 1)
        local v503 = clampedValue * clampedValue
        v496:FindFirstChild("Left").Position = UDim2.fromScale(((v501 * 0.55) + -0.55) - (v503 * 0.55), 0)
        v496:FindFirstChild("Right").Position = UDim2.fromScale(((v501 * -0.55) + 1.55) + (v503 * 0.55), 0)
        local clampedValue2 = math.clamp((a494 - v499) / 0.2, 0, 1)
        local ffa = v496:GetAttribute("Ffa") == true
        local vs = v496:FindFirstChild("VS")
        vs.Visible = not clash and not ffa and (0.35 <= a494)

        if ffa then
            local ffa2 = v496:FindFirstChild("Ffa")
            local clampedValue3 = math.clamp((a494 - v499) / 0.34, 0, 1)
            local v509 = clampedValue3 * clampedValue3
            local backdrop = ffa2:FindFirstChild("Backdrop")
            local clampedValue4 = math.clamp(a494 / 0.3, 0, 1)
            local v512 = (1 - ((1 - clampedValue4) * (1 - clampedValue4))) * -0.94 + 1
            backdrop.BackgroundTransparency = v512 + ((1 - v512) * v509)
            local clampedValue5 = math.clamp(a494 / 0.6, 0, 1)
            local v514 = 1 - (1 - clampedValue5) * (1 - clampedValue5)
            local rays = ffa2:FindFirstChild("Rays")
            local v516 = v514 * -0.14 + 1
            rays.ImageTransparency = v516 + ((1 - v516) * v509)
            local glow = ffa2:FindFirstChild("Glow")
            local v518 = v514 * -0.28 + 1
            glow.ImageTransparency = v518 + ((1 - v518) * v509)
            local v519 = ffa2:FindFirstChild("Head")
            local title = v519:FindFirstChild("Title")
            title.Visible = 0.12 <= a494
            local scaleObj = ui.GetScaleObj(title)
            local v522 = math.clamp((a494 - 0.12) / 0.28, 0, 1) - 1
            scaleObj.Scale = (((((v522 * 2.70158) * v522) * v522) + 1 + ((v522 * 1.70158) * v522)) * -1.1) + 2.1
            setFade(v519, clampedValue2)
            v519 = ffa2:FindFirstChild("Ladder")

            for _, child in v519:GetChildren() do
                if child:IsA("Frame") then
                    local scaleObj2 = ui.GetScaleObj(child)
                    local v526 = math.clamp((a494 - 0.32 - (child.LayoutOrder * 0.035)) / 0.32, 0, 1) - 1
                    scaleObj2.Scale = (((v526 * 2.70158) * v526) * v526) + 1 + ((v526 * 1.70158) * v526)
                end
            end

            setFade(v519, clampedValue2)
            local cap = ffa2:FindFirstChild("Cap")
            local clampedValue6 = math.clamp((a494 - 0.8) / 0.2, 0, 1)
            setFade(cap, (math.max(1 - (1 - ((1 - clampedValue6) * (1 - clampedValue6))), clampedValue2)))

            for _, child in ffa2:FindFirstChild("Fighters"):GetChildren() do
                local inner = child:FindFirstChild("Inner")

                if inner and child:IsA("Frame") then
                    local v532 = 0.45 + child.LayoutOrder * 0.07
                    local udim2FromOffset = UDim2.fromOffset
                    local v534 = math.clamp((a494 - v532) / 0.36, 0, 1) - 1
                    inner.Position = udim2FromOffset(0, (1 - ((((v534 * 2.70158) * v534) * v534) + 1 + ((v534 * 1.70158) * v534))) * 30)
                    local clampedValue7 = math.clamp((a494 - v532) / 0.2, 0, 1)
                    setFade(inner, (math.max(1 - (1 - ((1 - clampedValue7) * (1 - clampedValue7))), clampedValue2)))
                end
            end
        end

        local scaleObj = ui.GetScaleObj(vs)
        local v537 = math.clamp((a494 - 0.35) / 0.28, 0, 1) - 1
        scaleObj.Scale = (((((v537 * 2.70158) * v537) * v537) + 1 + ((v537 * 1.70158) * v537)) * -1.4) + 2.4
        setFade(vs, clampedValue2)
        local map = v496:FindFirstChild("Map")
        local newUDim2 = UDim2.new

        if ui.Compact then
            v498 = -14
        else
            v498 = -40
        end

        local v540 = math.clamp((a494 - 0.5) / 0.36, 0, 1) - 1
        map.Position = newUDim2(0.5, 0, 1, v498 + ((1 - ((((v540 * 2.70158) * v540) * v540) + 1 + ((v540 * 1.70158) * v540))) * 40))
        local clampedValue8 = math.clamp((a494 - 0.5) / 0.2, 0, 1)
        local imageTransparency = math.max(1 - (1 - (1 - clampedValue8) * (1 - clampedValue8)), clampedValue2)
        setFade(map, imageTransparency)
        local thumb = map:FindFirstChild("Thumb")

        if thumb.Image ~= "" then
            thumb.ImageTransparency = imageTransparency
        end

        for index = 1, 2 do
            local v545 = index ~= 1 and "Right" or "Left"
            local fighters = v496:FindFirstChild(v545):FindFirstChild("Content"):FindFirstChild("Fighters")

            for index2 = 1, 3 do
                local inner = fighters:FindFirstChild("F" .. index2):FindFirstChild("Inner")
                local v549 = index2 * 0.08 + 0.2
                local udim2FromOffset = UDim2.fromOffset
                local v551 = math.clamp((a494 - v549) / 0.36, 0, 1) - 1
                inner.Position = udim2FromOffset(0, (1 - ((((v551 * 2.70158) * v551) * v551) + 1 + ((v551 * 1.70158) * v551))) * 30)
                local clampedValue9 = math.clamp((a494 - v549) / 0.2, 0, 1)
                setFade(inner, 1 - (1 - ((1 - clampedValue9) * (1 - clampedValue9))))
            end
        end

        if clash and v492 then
            clashLook(v496, a494, math.clamp((a494 - v499) / 0.2, 0, 1), v492)
        else
            v496.Position = UDim2.new()
        end

        v496.Visible = a494 < (v497 + 0.06)
        a8.SetHudHidden("Intro", a494 < v499)

        return true
    end

    local v553 = 8
    local config = replicatedStorage:FindFirstChild("Shared") and replicatedStorage.Shared:FindFirstChild("Config")

    local success, result2 = pcall(
        function()
            --[[
              line: 1268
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
            v10 = v553
        elseif type(result2.PRE_ROUND_TIME) ~= "number" then
            v10 = v553
        else
            v10 = math.clamp(math.floor(result2.PRE_ROUND_TIME), 3, 9)
        end
    else
        v10 = v553
    end

    local v557 = ui.new
    local v558 = {Name = "Countdown", Visible = false, AnchorPoint = Vector2.new(0.5, 0.5)}
    local udim2FromScale = UDim2.fromScale
    local v560 = ui.Compact and 0.3 or 0.36
    v558.Position = udim2FromScale(0.5, v560)
    v558.Size = UDim2.fromOffset(700, 200)
    v558.Parent = parent
    v557 = v557("Frame", v558)

    local function cdLabel(name: string, textColor3)
        --[[
          name: cdLabel
          line: 1284
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            v557 (copy, index: 3)
            colors (copy, index: 4)
        ]]
        local ui2 = ui.new("TextLabel", {Text = "", TextSize = 100, TextTransparency = 1, Visible = false, Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(700, 130), FontFace = fonts.Display, TextColor3 = textColor3, Parent = v557})
        local stroke = ui.TextStroke(colors.Void, 2, 1)
        stroke.Parent = ui2
        local scale = ui.new("UIScale", {Name = "Scale", Parent = ui2})

        return {text = "", a = 0, s = 1, y = 0, on = false, label = ui2, stroke = stroke, scale = scale}
    end

    local v567 = cdLabel("DigitOdd", colors.Bone)
    local v568 = cdLabel("DigitEven", colors.Bone)
    local v569 = {[1] = tostring(1), [2] = tostring(2), [3] = tostring(3), [4] = tostring(4), [5] = tostring(5), [6] = tostring(6), [7] = tostring(7), [8] = tostring(8), [9] = tostring(9)}

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 1308
              upvalues:
                v557 (copy, index: 1)
                ui (copy, index: 2)
            ]]
            local udim2FromScale = UDim2.fromScale
            local v571 = ui.Compact and 0.3 or 0.36
            v557.Position = udim2FromScale(0.5, v571)
        end
    )

    local v572 = cdLabel("Fight", colors.Accent)
    v572.label.Text = "FIGHT!"
    v572.text = "FIGHT!"

    local function put(a574, text: string?, a, a577, a578)
        --[[
          name: put
          line: 1314
        ]]
        if a <= 0.004 then
            if a574.on then
                a574.on = false
                a574.label.Visible = false
            end

            return
        end

        if a574.text ~= text then
            a574.text = text
            a574.label.Text = text
        end

        if 0.003 < math.abs(a574.a - a) or not a574.on then
            a574.a = a
            a574.label.TextTransparency = 1 - a
            a574.stroke.Transparency = 1 - (a * 0.85)
        end

        if 8e-04 < math.abs(a574.s - a577) or not a574.on then
            a574.s = a577
            a574.scale.Scale = a577
        end

        local y = math.floor(a578 + 0.5)

        if a574.y ~= y or not a574.on then
            a574.y = y
            a574.label.Position = UDim2.new(0.5, 0, 0.5, y)
        end

        if not a574.on then
            a574.on = true
            a574.label.Visible = true
        end
    end

    local function cdBase()
        --[[
          name: cdBase
          line: 1345
          upvalues:
            ui (copy, index: 1)
        ]]
        if ui.Compact then
            return 1.5
        end

        return 1.8
    end

    local function outBack(a582)
        --[[
          name: outBack
          line: 1348
        ]]
        local v583 = a582 - 1
        return (((v583 * 2.5) * v583) * v583) + 1 + ((v583 * 1.5) * v583)
    end

    local function outCubic(a585)
        --[[
          name: outCubic
          line: 1353
        ]]
        local v586 = 1 - a585
        return 1 - ((v586 * v586) * v586)
    end

    local function digitLook(a588)
        --[[
          name: digitLook
          line: 1361
        ]]
        if a588 < 0 then
            return 0, 1, 0
        end

        if a588 < 0.2 then
            local v589 = math.min(1, a588 / 0.06)
            local v590 = a588 / 0.2 - 1

            return v589, 1.4 - (((((v590 * 2.5) * v590) * v590) + 1 + ((v590 * 1.5) * v590)) * 0.4), 0
        end

        if a588 < 0.84 then
            return 1, 1 - (((a588 - 0.2) * 0.03) / 0.6399999999999999), 0
        end

        local v591 = math.min(1, (a588 - 0.84) / 0.22)
        local v592 = 1 - v591 * v591
        local v593 = 1 - v591
        local v594 = 0.97 - (1 - ((v593 * v593) * v593)) * 0.2
        local v595 = 1 - v591

        return v592, v594, (1 - ((v595 * v595) * v595)) * -14
    end

    local function fightLook(a597)
        --[[
          name: fightLook
          line: 1373
        ]]
        if a597 < 0 or 1 <= a597 then
            return 0, 1, 0
        end

        if a597 < 0.2 then
            local v598 = math.min(1, a597 / 0.05)
            local v599 = a597 / 0.2 - 1

            return v598, 1.6 - (((((v599 * 2.5) * v599) * v599) + 1 + ((v599 * 1.5) * v599)) * 0.6), 0
        end

        if a597 < 0.72 then
            return 1, 1, 0
        end

        local v600 = (a597 - 0.72) / 0.28
        local v601 = 1 - v600 * v600
        local v602 = 1 - v600

        return v601, ((1 - ((v602 * v602) * v602)) * 0.12) + 1, 0
    end

    local function digitStyle(a604)
        --[[
          name: digitStyle
          line: 1385
        ]]
        if 3 < a604 then
            return 0.8, 0.82
        end

        return 1, 1
    end

    local v605 = nil
    local v606 = 0
    local v607 = 1
    local decider = false
    local timestamp = 0
    local digit = 0
    local fought = false

    local function cdClear()
        --[[
          name: cdClear
          line: 1399
          upvalues:
            v567 (copy, index: 1)
            v568 (copy, index: 2)
            v572 (copy, index: 3)
            v557 (copy, index: 4)
        ]]
        if v567.on then
            v567.on = false
            v567.label.Visible = false
        end

        if v568.on then
            v568.on = false
            v568.label.Visible = false
        end

        if v572.on then
            v572.on = false
            v572.label.Visible = false
        end

        v557.Visible = false
    end

    local function cdStop(a614: nil)
        --[[
          name: cdStop
          line: 1405
          upvalues:
            v605 (ref,  index: 1)
            decider (ref,  index: 2)
            fought (ref,  index: 3)
            a8 (copy, index: 4)
            v567 (copy, index: 5)
            v568 (copy, index: 6)
            v572 (copy, index: 7)
            v557 (copy, index: 8)
            v51 (ref,  index: 9)
            v52 (ref,  index: 10)
            stopFades (copy, index: 11)
            parent3 (copy, index: 12)
            uiStroke2 (copy, index: 13)
            fadeTo (copy, index: 14)
        ]]
        if v605 and decider and not fought and a8.Decider then
            a8.Decider.Stop(false)
        end

        v605 = nil

        if v567.on then
            v567.on = false
            v567.label.Visible = false
        end

        if v568.on then
            v568.on = false
            v568.label.Visible = false
        end

        if v572.on then
            v572.on = false
            v572.label.Visible = false
        end

        v557.Visible = false

        if a614 then
            v51 = false
            v52 += 1
            stopFades(parent3, uiStroke2)
            parent3.Visible = false

            return
        end

        v52 += 1
        local v615 = v52

        if v51 then
            v51 = false
            fadeTo(parent3, "TextTransparency", 1, 0.2)
            fadeTo(uiStroke2, "Transparency", 1, 0.2)

            task.delay(
                0.21,
                function()
                    --[[
                      line: 177
                      upvalues:
                        v615 (copy, index: 1)
                        v52 (ref,  index: 2)
                        v51 (ref,  index: 3)
                        parent3 (copy, index: 4)
                    ]]
                    if v615 == v52 and not v51 then
                        parent3.Visible = false
                    end
                end
            )
        end
    end

    local function cdBegin(a617, a618, a619)
        --[[
          name: cdBegin
          line: 1420
          upvalues:
            v605 (ref,  index: 1)
            v606 (ref,  index: 2)
            v607 (ref,  index: 3)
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
            v51 (ref,  index: 14)
            parent3 (copy, index: 15)
            v567 (copy, index: 16)
            v568 (copy, index: 17)
            v572 (copy, index: 18)
            v557 (copy, index: 19)
        ]]
        v605 = a617
        v606 = a619
        v607 = a618
        timestamp = 0
        digit = 0
        fought = false
        decider = a8.Decider ~= nil and a8.Decider.IsDecider(state.Match)
        count += 1
        stopFades(parent2, uiStroke)
        parent2.Visible = false

        if not v51 then
            parent3.Visible = false
        end

        if v567.on then
            v567.on = false
            v567.label.Visible = false
        end

        if v568.on then
            v568.on = false
            v568.label.Visible = false
        end

        if v572.on then
            v572.on = false
            v572.label.Visible = false
        end

        v557.Visible = false
    end

    local function cdOnShow()
        --[[
          name: cdOnShow
          line: 1432
          upvalues:
            decider (ref,  index: 1)
            a8 (copy, index: 2)
            v607 (ref,  index: 3)
            state (copy, index: 4)
            colors (copy, index: 5)
            v52 (ref,  index: 6)
            parent3 (copy, index: 7)
            v51 (ref,  index: 8)
            stopFades (copy, index: 9)
            uiStroke2 (copy, index: 10)
            ui (copy, index: 11)
            theme (copy, index: 12)
            pinSub (copy, index: 13)
        ]]
        if decider then
            a8.Decider.Intro(v607)
            return
        end

        local match = state.Match

        if state.IsFfa(match) then
            local gold = colors.Gold
            v52 += 1
            parent3.TextColor3 = gold or colors.TextDim

            if not v51 or not parent3.Visible or parent3.Text ~= "GUN GAME" then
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

            v51 = true

            return
        end

        local v627 = state.RoundsToWin()
        local v628 = false

        if match then
            local score = match.teams[1].score or 0

            if v627 - 1 <= score then
                v628 = true
            end

            local score2 = match.teams[2].score or 0

            if v627 - 1 <= score2 then
                v628 = true
            end
        end

        local text = v628 and "MATCH POINT" or "ROUND " .. v607
        local v632 = if v628 then colors.Warning else colors.TextDim
        pinSub(text, v632)
    end

    cdFrame = function()
        --[[
          name: cdFrame
          line: 1453
          upvalues:
            state (copy, index: 1)
            v605 (ref,  index: 2)
            v607 (ref,  index: 3)
            v606 (ref,  index: 4)
            timestamp (ref,  index: 5)
            digit (ref,  index: 6)
            fought (ref,  index: 7)
            decider (ref,  index: 8)
            a8 (copy, index: 9)
            count (ref,  index: 10)
            stopFades (copy, index: 11)
            parent2 (copy, index: 12)
            uiStroke (copy, index: 13)
            v51 (ref,  index: 14)
            parent3 (copy, index: 15)
            v567 (copy, index: 16)
            v568 (copy, index: 17)
            v572 (copy, index: 18)
            v557 (copy, index: 19)
            cdStop (copy, index: 20)
            v91 (ref,  index: 21)
            cdOnShow (copy, index: 22)
            v10 (ref,  index: 23)
            v52 (ref,  index: 24)
            fadeTo (copy, index: 25)
            uiStroke2 (copy, index: 26)
            ui (copy, index: 27)
            digitLook (copy, index: 28)
            put (copy, index: 29)
            v569 (copy, index: 30)
        ]]
        local ceilingValue
        local v634, v635, v636 = state.PhaseClock()

        if v634 == "PreRound" and 0 < v635 then
            local v637 = state.Get("MatchId") or "?"

            if v637 ~= v605 or v636 ~= v607 or 0.05 < math.abs(v635 - v606) then
                v605 = v637
                v606 = v635
                v607 = v636
                timestamp = 0
                digit = 0
                fought = false
                decider = a8.Decider ~= nil and a8.Decider.IsDecider(state.Match)
                count += 1
                stopFades(parent2, uiStroke)
                parent2.Visible = false

                if not v51 then
                    parent3.Visible = false
                end

                if v567.on then
                    v567.on = false
                    v567.label.Visible = false
                end

                if v568.on then
                    v568.on = false
                    v568.label.Visible = false
                end

                if v572.on then
                    v572.on = false
                    v572.label.Visible = false
                end

                v557.Visible = false
            end
        end

        if not v605 then
            return
        end

        local v638 = v606 - state.Now()

        if v634 ~= "PreRound" and v634 ~= "Live" or v638 < -1.05 then
            cdStop()
            return
        end

        if v91 and v91.Visible then
            timestamp = 0

            if v567.on then
                v567.on = false
                v567.label.Visible = false
            end

            if v568.on then
                v568.on = false
                v568.label.Visible = false
            end

            if v572.on then
                v572.on = false
                v572.label.Visible = false
            end

            v557.Visible = false

            return
        end

        if timestamp == 0 then
            timestamp = os.clock()
            cdOnShow()
        end

        local v639 = math.min(1, (os.clock() - timestamp) / 0.15)

        if not (0 < v638) then
            ceilingValue = 0
        else
            ceilingValue = math.ceil(v638)
        end

        if ceilingValue ~= digit and 1 <= ceilingValue and ceilingValue <= v10 then
            digit = ceilingValue

            if decider then
                a8.Decider.Digit(ceilingValue)
            end
        end

        if v638 <= 0 and not fought then
            fought = true
            v52 += 1
            local v640 = v52

            if v51 then
                v51 = false
                fadeTo(parent3, "TextTransparency", 1, 0.2)
                fadeTo(uiStroke2, "Transparency", 1, 0.2)

                task.delay(
                    0.21,
                    function()
                        --[[
                          line: 177
                          upvalues:
                            v640 (copy, index: 1)
                            v52 (ref,  index: 2)
                            v51 (ref,  index: 3)
                            parent3 (copy, index: 4)
                        ]]
                        if v640 == v52 and not v51 then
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
            if v567.on then
                v567.on = false
                v567.label.Visible = false
            end

            if v568.on then
                v568.on = false
                v568.label.Visible = false
            end

            if v572.on then
                v572.on = false
                v572.label.Visible = false
            end

            v557.Visible = false

            return
        end

        local index
        local v642, v643, _

        if not v557.Visible then
            v557.Visible = true
        end

        local v645 = ui.Compact and 1.5 or 1.8

        for index = ceilingValue, ceilingValue + 1 do
            local v646 = if index % 2 == 1 then v567 else v568

            if 1 <= index and index <= v10 then
                local v647, v648
                local v649, v650, v651 = digitLook(index - v638)

                if not (3 < index) then
                    v647 = 1
                    v648 = 1
                else
                    v647 = 0.8
                    v648 = 0.82
                end

                put(v646, v569[index], (v649 * v648) * v639, (v645 * v647) * v650, v651 * v645)
            elseif v646.on then
                v646.on = false
                v646.label.Visible = false
            end
        end

        local v652 = false
        local v653 = -v638

        if v653 < 0 then
            v652 = true
        elseif not (1 <= v653) then
            if not (v653 < 0.2) then
                if not (v653 < 0.72) then
                    local v654 = (v653 - 0.72) / 0.28
                    v642 = 1 - v654 * v654
                    local v655 = 1 - v654
                    v643 = (1 - ((v655 * v655) * v655)) * 0.12 + 1
                    _ = 0
                else
                    v642 = 1
                    v643 = 1
                    _ = 0
                end
            else
                v642 = math.min(1, v653 / 0.05)
                local v656 = v653 / 0.2 - 1
                v643 = 1.6 - ((((v656 * 2.5) * v656) * v656) + 1 + ((v656 * 1.5) * v656)) * 0.6
                _ = 0
            end
        else
            v652 = true
        end

        if v652 then
            v642 = 0
            v643 = 1
            _ = 0
        end

        local a = v642 * v639
        local v658 = ui.Compact and 0.9 or 1
        put(v572, "FIGHT!", a, (v658 * 1.2) * v643, index)
    end

    local renderSteppedConnection = nil

    local function cdWatch()
        --[[
          name: cdWatch
          line: 1519
          upvalues:
            state (copy, index: 1)
            renderSteppedConnection (ref,  index: 2)
            runService (copy, index: 3)
            cdFrame (copy, index: 4)
            v605 (ref,  index: 5)
            decider (ref,  index: 6)
            fought (ref,  index: 7)
            a8 (copy, index: 8)
            v567 (copy, index: 9)
            v568 (copy, index: 10)
            v572 (copy, index: 11)
            v557 (copy, index: 12)
            v51 (ref,  index: 13)
            v52 (ref,  index: 14)
            stopFades (copy, index: 15)
            parent3 (copy, index: 16)
            uiStroke2 (copy, index: 17)
        ]]
        local v661 = state.SeesMatch()

        if v661 and not renderSteppedConnection then
            renderSteppedConnection = runService.RenderStepped:Connect(cdFrame)
            return
        end

        if not v661 and renderSteppedConnection then
            renderSteppedConnection:Disconnect()
            renderSteppedConnection = nil

            if v605 and decider and not fought and a8.Decider then
                a8.Decider.Stop(false)
            end

            v605 = nil

            if v567.on then
                v567.on = false
                v567.label.Visible = false
            end

            if v568.on then
                v568.on = false
                v568.label.Visible = false
            end

            if v572.on then
                v572.on = false
                v572.label.Visible = false
            end

            v557.Visible = false
            v51 = false
            v52 += 1
            stopFades(parent3, uiStroke2)
            parent3.Visible = false
        end
    end

    local v662 = state.SeesMatch()

    if v662 and not renderSteppedConnection then
        renderSteppedConnection = runService.RenderStepped:Connect(cdFrame)
    elseif not v662 and renderSteppedConnection then
        renderSteppedConnection:Disconnect()
        renderSteppedConnection = nil

        if v605 and decider and not fought and a8.Decider then
            a8.Decider.Stop(false)
        end

        v605 = nil

        if v567.on then
            v567.on = false
            v567.label.Visible = false
        end

        if v568.on then
            v568.on = false
            v568.label.Visible = false
        end

        if v572.on then
            v572.on = false
            v572.label.Visible = false
        end

        v557.Visible = false
        v51 = false
        v52 += 1
        stopFades(parent3, uiStroke2)
        parent3.Visible = false
    end

    local parent4 = ui.new("Frame", {Name = "Elimination", Visible = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.6), Size = UDim2.fromOffset(600, 90), Parent = parent})
    local parent5 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromScale(1, 1), Parent = parent4})
    local v665 = ui.Image(ui.Assets.Icons.Skull, {Name = "Skull", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(34, 34), ImageColor3 = colors.Enemy, Parent = parent5})
    local v666 = ui.DisplayText({Name = "Title", Text = "ELIMINATED", TextSize = 32, StrokeThickness = 2.5, Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 0, 34), TextColor3 = colors.Enemy, Parent = parent5})
    local parent6 = ui.new("TextLabel", {Name = "Victim", AutoLocalize = false, Text = "", TextSize = 22, Position = UDim2.fromOffset(0, 66), Size = UDim2.new(1, 0, 0, 24), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent5})
    ui.TextStroke(colors.Void, 2, 0.2).Parent = parent6
    local count3 = 0
    local timestamp2 = 0
    local v670 = 0
    local v671 = {[2] = "DOUBLE ELIMINATION", [3] = "TRIPLE ELIMINATION"}

    local function showElim(text, headshot: boolean)
        --[[
          name: showElim
          line: 1575
          upvalues:
            count3 (ref,  index: 1)
            v670 (ref,  index: 2)
            timestamp2 (ref,  index: 3)
            v666 (copy, index: 4)
            v671 (copy, index: 5)
            parent6 (copy, index: 6)
            a8 (copy, index: 7)
            parent4 (copy, index: 8)
            ui (copy, index: 9)
            parent5 (copy, index: 10)
            theme (copy, index: 11)
            v665 (copy, index: 12)
        ]]
        count3 += 1
        local v675 = count3
        local timestamp = os.clock()

        if not (timestamp - timestamp2 <= 4) then
            v670 = 1
        else
            v670 += 1
        end

        timestamp2 = timestamp
        local text2 = v671[v670] or not (3 <= v670) and "ELIMINATED" or "TRIPLE ELIMINATION"
        v666.Text = text2
        local uppercaseText = string.upper(text)
        local v679 = not headshot and "" or "  ·  " .. a8.Loc.T("HEADSHOT")
        parent6.Text = uppercaseText .. v679
        local udim2FromScale = UDim2.fromScale
        local v681 = ui.Compact and 0.54 or 0.6
        parent4.Position = udim2FromScale(0.5, v681)
        parent4.Visible = true
        ui.Unfade(parent5)
        ui.SlideIn(parent5, Vector2.new(0, 14), theme.Tween.PopSmall, UDim2.new())
        ui.Pop(v665, 1.6)

        task.delay(
            1.8,
            function()
                --[[
                  line: 1588
                  upvalues:
                    v675 (copy, index: 1)
                    count3 (ref,  index: 2)
                    ui (copy, index: 3)
                    parent5 (copy, index: 4)
                    parent4 (copy, index: 5)
                ]]
                if v675 ~= count3 then
                    return
                end

                ui.FadeOut(parent5, TweenInfo.new(0.3))

                task.delay(
                    0.32,
                    function()
                        --[[
                          line: 1593
                          upvalues:
                            v675 (copy, index: 1)
                            count3 (ref,  index: 2)
                            parent4 (copy, index: 3)
                        ]]
                        if v675 == count3 then
                            parent4.Visible = false
                        end
                    end
                )
            end
        )
    end

    a8.OnMatchEvent(
        function(a682, a683)
            --[[
              line: 1602
              upvalues:
                v605 (ref,  index: 1)
                decider (ref,  index: 2)
                fought (ref,  index: 3)
                a8 (copy, index: 4)
                v567 (copy, index: 5)
                v568 (copy, index: 6)
                v572 (copy, index: 7)
                v557 (copy, index: 8)
                v51 (ref,  index: 9)
                v52 (ref,  index: 10)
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
                v91 (ref,  index: 25)
                v425 (ref,  index: 26)
            ]]
            local v684

            if type(a683) ~= "table" then
                v684 = {}
            else
                v684 = a683
            end

            if a682 == "MatchStart" then
                if v605 and decider and not fought and a8.Decider then
                    a8.Decider.Stop(false)
                end

                v605 = nil

                if v567.on then
                    v567.on = false
                    v567.label.Visible = false
                end

                if v568.on then
                    v568.on = false
                    v568.label.Visible = false
                end

                if v572.on then
                    v572.on = false
                    v572.label.Visible = false
                end

                v557.Visible = false
                v51 = false
                v52 += 1
                stopFades(parent3, uiStroke2)
                parent3.Visible = false
                showIntro(v684)

                return
            end

            if a682 == "RoundStart" then
                hideIntro()
                return
            end

            if a682 ~= "RoundEnd" then
                if a682 == "Overtime" then
                    showSlam("OVERTIME", colors.Danger, "THE RING OF FIRE IS CLOSING", 2.2, false)
                    return
                end

                if a682 ~= "Elimination" then
                    if a682 == "Replaced" then
                        a8.Toast(string.format("%s left · %s joined", tostring((v684.name or "A fighter")), (tostring(v684.botName
                            or "a new fighter"))), "info")
                        return
                    end

                    if a682 == "MatchEnd" then
                        if v605 and decider and not fought and a8.Decider then
                            a8.Decider.Stop(false)
                        end

                        v605 = nil

                        if v567.on then
                            v567.on = false
                            v567.label.Visible = false
                        end

                        if v568.on then
                            v568.on = false
                            v568.label.Visible = false
                        end

                        if v572.on then
                            v572.on = false
                            v572.label.Visible = false
                        end

                        v557.Visible = false
                        v51 = false
                        v52 += 1
                        stopFades(parent3, uiStroke2)
                        parent3.Visible = false
                        count2 += 1
                        lookLock(false)

                        if const v685 = v91 then
                            if not v685.Visible then
                                return
                            end

                            a8.SetHudHidden("Intro", false)

                            if v425 then
                                v425.conn:Disconnect()
                                v425 = nil
                            end

                            v685.Visible = false
                        end
                    end
                else
                    local v686 = a8.PlayerGui:FindFirstChild("CombatHUD") ~= nil

                    if v684.killerId == state.MyId() and v684.victimId ~= state.MyId() and not v686 then
                        local text = tostring((v684.victimName or "?"))
                        showElim(text, v684.headshot == true)
                    end
                end
            else
                if v605 and decider and not fought and a8.Decider then
                    a8.Decider.Stop(false)
                end

                v605 = nil

                if v567.on then
                    v567.on = false
                    v567.label.Visible = false
                end

                if v568.on then
                    v568.on = false
                    v568.label.Visible = false
                end

                if v572.on then
                    v572.on = false
                    v572.label.Visible = false
                end

                v557.Visible = false
                v51 = false
                v52 += 1
                stopFades(parent3, uiStroke2)
                parent3.Visible = false
                count += 1
                stopFades(parent2, uiStroke)
                parent2.Visible = false

                if not v51 then
                    parent3.Visible = false
                end
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function(a688)
            --[[
              line: 1628
              upvalues:
                state (copy, index: 1)
                count2 (ref,  index: 2)
                lookLock (copy, index: 3)
                v91 (ref,  index: 4)
                a8 (copy, index: 5)
                v425 (ref,  index: 6)
                count (ref,  index: 7)
                stopFades (copy, index: 8)
                parent2 (copy, index: 9)
                uiStroke (copy, index: 10)
                v51 (ref,  index: 11)
                parent3 (copy, index: 12)
                renderSteppedConnection (ref,  index: 13)
                runService (copy, index: 14)
                cdFrame (copy, index: 15)
                v605 (ref,  index: 16)
                decider (ref,  index: 17)
                fought (ref,  index: 18)
                v567 (copy, index: 19)
                v568 (copy, index: 20)
                v572 (copy, index: 21)
                v557 (copy, index: 22)
                v52 (ref,  index: 23)
                uiStroke2 (copy, index: 24)
            ]]
            if a688 ~= "Match" and not state.Watching() then
                count2 += 1
                lookLock(false)
                local v689 = v91

                if v689 and v689.Visible then
                    a8.SetHudHidden("Intro", false)

                    if v425 then
                        v425.conn:Disconnect()
                        v425 = nil
                    end

                    v689.Visible = false
                end

                count += 1
                stopFades(parent2, uiStroke)
                parent2.Visible = false

                if not v51 then
                    parent3.Visible = false
                end
            end

            local v690 = state.SeesMatch()

            if v690 and not renderSteppedConnection then
                renderSteppedConnection = runService.RenderStepped:Connect(cdFrame)
                return
            end

            if not v690 and renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil

                if v605 and decider and not fought and a8.Decider then
                    a8.Decider.Stop(false)
                end

                v605 = nil

                if v567.on then
                    v567.on = false
                    v567.label.Visible = false
                end

                if v568.on then
                    v568.on = false
                    v568.label.Visible = false
                end

                if v572.on then
                    v572.on = false
                    v572.label.Visible = false
                end

                v557.Visible = false
                v51 = false
                v52 += 1
                stopFades(parent3, uiStroke2)
                parent3.Visible = false
            end
        end
    )

    state.WatchChanged:Connect(
        function(a691)
            --[[
              line: 1635
              upvalues:
                state (copy, index: 1)
                count2 (ref,  index: 2)
                lookLock (copy, index: 3)
                v91 (ref,  index: 4)
                a8 (copy, index: 5)
                v425 (ref,  index: 6)
                count (ref,  index: 7)
                stopFades (copy, index: 8)
                parent2 (copy, index: 9)
                uiStroke (copy, index: 10)
                v51 (ref,  index: 11)
                parent3 (copy, index: 12)
                renderSteppedConnection (ref,  index: 13)
                runService (copy, index: 14)
                cdFrame (copy, index: 15)
                v605 (ref,  index: 16)
                decider (ref,  index: 17)
                fought (ref,  index: 18)
                v567 (copy, index: 19)
                v568 (copy, index: 20)
                v572 (copy, index: 21)
                v557 (copy, index: 22)
                v52 (ref,  index: 23)
                uiStroke2 (copy, index: 24)
            ]]
            if not a691 and not state.InMatch() then
                count2 += 1
                lookLock(false)
                local v692 = v91

                if v692 and v692.Visible then
                    a8.SetHudHidden("Intro", false)

                    if v425 then
                        v425.conn:Disconnect()
                        v425 = nil
                    end

                    v692.Visible = false
                end

                count += 1
                stopFades(parent2, uiStroke)
                parent2.Visible = false

                if not v51 then
                    parent3.Visible = false
                end
            end

            local v693 = state.SeesMatch()

            if v693 and not renderSteppedConnection then
                renderSteppedConnection = runService.RenderStepped:Connect(cdFrame)
                return
            end

            if not v693 and renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil

                if v605 and decider and not fought and a8.Decider then
                    a8.Decider.Stop(false)
                end

                v605 = nil

                if v567.on then
                    v567.on = false
                    v567.label.Visible = false
                end

                if v568.on then
                    v568.on = false
                    v568.label.Visible = false
                end

                if v572.on then
                    v572.on = false
                    v572.label.Visible = false
                end

                v557.Visible = false
                v51 = false
                v52 += 1
                stopFades(parent3, uiStroke2)
                parent3.Visible = false
            end
        end
    )

    a8.Debug.banner = function(a694, a695)
        --[[
          line: 1643
          upvalues:
            state (copy, index: 1)
        ]]
        local matchEvent = state.MatchEvent
        local v697 = a695 or {}
        matchEvent:Fire(a694, v697)

        return true
    end

    a8.Debug.countdown = function(a698)
        --[[
          line: 1649
          upvalues:
            v605 (ref,  index: 1)
            decider (ref,  index: 2)
            fought (ref,  index: 3)
            a8 (copy, index: 4)
            v567 (copy, index: 5)
            v568 (copy, index: 6)
            v572 (copy, index: 7)
            v557 (copy, index: 8)
            v51 (ref,  index: 9)
            v52 (ref,  index: 10)
            stopFades (copy, index: 11)
            parent3 (copy, index: 12)
            uiStroke2 (copy, index: 13)
            state (copy, index: 14)
            digit (ref,  index: 15)
        ]]
        if a698 == "restart" then
            if v605 and decider and not fought and a8.Decider then
                a8.Decider.Stop(false)
            end

            v605 = nil

            if v567.on then
                v567.on = false
                v567.label.Visible = false
            end

            if v568.on then
                v568.on = false
                v568.label.Visible = false
            end

            if v572.on then
                v572.on = false
                v572.label.Visible = false
            end

            v557.Visible = false
            v51 = false
            v52 += 1
            stopFades(parent3, uiStroke2)
            parent3.Visible = false
        end

        local phase, v700 = state.PhaseClock()
        local v701 = {phase = phase, left = if 0 < v700 then v700 - state.Now() else 0}
        v701.running = v605 ~= nil
        v701.digit = digit
        v701.decider = decider
        v701.fought = fought
        v701.odd = if v567.on then v567.text else false
        v701.even = if v568.on then v568.text else false
        v701.fight = v572.on
        v701.sub = if parent3.Visible then parent3.Text else false
        return v701
    end
end

return v6