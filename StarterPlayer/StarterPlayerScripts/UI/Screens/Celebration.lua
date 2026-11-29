local lighting = game:GetService("Lighting")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local v5 = {}
local GunGame = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("GunGame"))
local fontFace = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Bold)
local v8 = {ace = {word = "ACE", named = true, style = "stamp", headS = 2.05, lead = 0}, teamace = {word = "TEAM ACE", named = false, style = "stamp", headS = 1.5, lead = 4}, flawless = {word = "FLAWLESS", named = false, style = "shine", headS = 1.5, lead = 0}, clutch = {word = "CLUTCH", named = true, style = "hold", headS = 1.8, lead = 0}}

for _, v10 in v8 do
    local parts = {}
    local total = 0
    local total2 = 0
    v10.centres, v10.ends = {}, {}

    for index = 1, #v10.word do
        local substring = string.sub(v10.word, index, index)

        if substring == " " then
            table.insert(parts, "   ")
            total += 3
            total2 += 72
        else
            if 1 < index and string.sub(v10.word, index - 1, index - 1) ~= " " then
                table.insert(parts, " ")
                total += 1
                total2 += 24
            end

            table.insert(parts, substring)
            total += 1
            table.insert(v10.ends, total)
            table.insert(v10.centres, total2 + 21.5)
            total2 += 43
        end
    end

    v10.text = table.concat(parts)
    v10.width = total2
end

local function readMoment(a17)
    --[[
      name: readMoment
      line: 100
      upvalues:
        v8 (copy, index: 1)
    ]]
    if type(a17) ~= "table" or type(a17.kind) ~= "string" or not v8[a17.kind] then
        return nil
    end

    local id
    local name
    local vs
    local number = tonumber(a17.team)

    if number ~= 1 and number ~= 2 then
        return nil
    end

    local v22 = {kind = a17.kind}

    if type(a17.id) ~= "string" then
        id = nil
    else
        id = a17.id
    end

    v22.id = id

    if type(a17.name) == "string" and a17.name ~= "" then
        name = string.sub(a17.name, 1, 32)
    else
        name = nil
    end

    v22.name = name
    v22.team = number

    if type(a17.vs) ~= "number" then
        vs = 0
    else
        vs = math.clamp(math.floor(a17.vs), 0, 9)
    end

    v22.vs = vs

    return v22
end

function v5.Init(a23)
    --[[
      name: Init
      line: 117
      upvalues:
        replicatedStorage (copy, index: 1)
        tweenService (copy, index: 2)
        fontFace (copy, index: 3)
        lighting (copy, index: 4)
        runService (copy, index: 5)
        v8 (copy, index: 6)
        GunGame (copy, index: 7)
        readMoment (copy, index: 8)
    ]]
    local result
    local ui = a23.UI
    local theme = a23.Theme
    local state = a23.State
    local portraits = a23.Portraits
    local colors = theme.Colors
    local fonts = theme.Fonts
    local v31 = ui.Assets.Fx or {}
    local sfx = replicatedStorage:WaitForChild("Shared"):FindFirstChild("Sfx")

    local success, result2 = pcall(
        function()
            --[[
              line: 126
              upvalues:
                sfx (copy, index: 1)
            ]]
            if sfx then
                return (require(sfx))
            end

            return nil
        end
    )

    if not success or type(result2) ~= "table" then
        result = nil
    else
        result = result2
    end

    local function playSfx(a36, a37)
        --[[
          name: playSfx
          line: 131
          upvalues:
            result (ref, index: 1)
        ]]
        if result then
            pcall(result.Play, a36, nil, a37)
        end
    end

    if result and result.Preload then
        pcall(result.Preload, {"Match/Elimination", "Kill_Triple", "Kill_Ally", "Match/Final_Round", "Match/Final_Heartbeat", "UI/Card_Reveal"})
    end

    local pace = 1

    local function tw(instance, a41, propertyTable, easingStyle: Enum.EasingStyle, out2: Enum.EasingDirection, a45)
        --[[
          name: tw
          line: 142
          upvalues:
            tweenService (copy, index: 1)
            pace (ref,  index: 2)
        ]]
        local newTweenInfo = TweenInfo.new
        local v47 = a41 * pace
        local easingStyle2 = easingStyle or Enum.EasingStyle.Quint
        local out = out2 or Enum.EasingDirection.Out
        local tween = tweenService:Create(instance, newTweenInfo(v47, easingStyle2, out, 0, false, (a45 or 0) * pace), propertyTable)
        tween:Play()

        return tween
    end

    local function after(a52, a53)
        --[[
          name: after
          line: 147
          upvalues:
            pace (ref, index: 1)
        ]]
        task.delay(a52 * pace, a53)
    end

    local parent = ui.new("Frame", {Name = "Celebration", ZIndex = 5, Visible = false, Size = UDim2.fromScale(1, 1), Parent = a23.Canvas.Overlay})
    local instance = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = parent})
    local instance2 = ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Ally, Parent = parent})
    local instance3 = ui.new("ImageLabel", {Name = "Vignette", ImageTransparency = 1, Size = UDim2.fromScale(1, 1), Image = v31.Vignette
        or "", ScaleType = Enum.ScaleType.Stretch, Parent = parent})
    local parent2 = ui.new("Frame", {Name = "Stage", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromOffset(0, 0), Parent = parent})
    local ui2 = ui.new("UIScale", {Name = "StageScale", Parent = parent2})
    local parent3 = ui.new("Frame", {Name = "Shaker", Size = UDim2.fromOffset(0, 0), Parent = parent2})
    local instance4 = ui.new("ImageLabel", {Name = "Glow", ImageTransparency = 1, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(1000, 340), Image = ui.Assets.Icons.Glow, Parent = parent3})
    local instance5 = ui.new("ImageLabel", {Name = "Ring", ImageTransparency = 1, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(100, 100), Image = v31.Ring
        or "", Parent = parent3})
    local instance6 = ui.new("ImageLabel", {Name = "Band", ImageTransparency = 0.1, ZIndex = 2, AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(0, 150), Image = v31.Band
        or "", ScaleType = Enum.ScaleType.Stretch, Parent = parent3})
    local ui3 = ui.new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.14, 0.04), NumberSequenceKeypoint.new(0.86, 0.04), NumberSequenceKeypoint.new(1, 1)}), Parent = instance6})
    local instance7 = ui.new("ImageLabel", {Name = "GhostBand", ImageTransparency = 1, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(0, 230), Image = v31.Band
        or "", ScaleType = Enum.ScaleType.Stretch, Parent = parent3})
    ui.new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.2), NumberSequenceKeypoint.new(0.75, 0.2), NumberSequenceKeypoint.new(1, 1)}), Parent = instance7})
    local instance8 = ui.new("Frame", {Name = "Edge", BorderSizePixel = 0, ZIndex = 3, AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(0, 5), Parent = parent3})
    ui.new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1)}), Parent = instance8})

    local function headlineLabel(name: string, zIndex: number)
        --[[
          name: headlineLabel
          line: 257
          upvalues:
            ui (copy, index: 1)
            fontFace (copy, index: 2)
            colors (copy, index: 3)
            parent3 (copy, index: 4)
        ]]
        return ui.new("TextLabel", {Text = "", TextSize = 100, TextTransparency = 1, Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(1400, 120), FontFace = fontFace, TextColor3 = colors.Text, ZIndex = zIndex, Parent = parent3})
    end

    local instance9 = headlineLabel("Aura", 4)
    local instance10 = ui.new("UIScale", {Name = "HeadScale", Parent = instance9})
    local instance11 = headlineLabel("Headline", 5)
    local ui4 = ui.new("UIScale", {Name = "HeadScale", Parent = instance11})
    local ui5 = ui.new("UIGradient", {Rotation = 90, Parent = instance11})
    local instance12 = headlineLabel("Shadow", 4)
    instance12.TextColor3 = colors.Void
    local ui6 = ui.new("UIScale", {Name = "HeadScale", Parent = instance12})
    local parent4 = headlineLabel("Sweep", 6)
    local ui7 = ui.new("UIScale", {Name = "HeadScale", Parent = parent4})
    local instance13 = ui.new("UIGradient", {Rotation = 18, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.44, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.56, 1), NumberSequenceKeypoint.new(1, 1)}), Offset = Vector2.new(-1, 0), Parent = parent4})
    local instance14 = ui.new("TextLabel", {Name = "Caption", Text = "", TextSize = 26, TextTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(700, 32), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent3})
    local instance15 = ui.TextStroke(colors.Void, 1.5, 0.5)
    instance15.Parent = instance14
    local instance16 = ui.new("Frame", {Name = "Score", AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(300, 80), Parent = parent3})
    local ui8 = ui.new("UIScale", {Parent = instance16})

    local function digitSlot(a85: number)
        --[[
          name: digitSlot
          line: 318
          upvalues:
            ui (copy, index: 1)
            instance16 (copy, index: 2)
            fontFace (copy, index: 3)
            colors (copy, index: 4)
        ]]
        local parent = ui.new("Frame", {ClipsDescendants = true, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, a85, 0.5, 0), Size = UDim2.fromOffset(90, 80), Parent = instance16})
        local ui2 = ui.new("UIScale", {Parent = parent})

        local function digit()
            --[[
              name: digit
              line: 328
              upvalues:
                ui (copy, index: 1)
                fontFace (copy, index: 2)
                colors (copy, index: 3)
                parent (copy, index: 4)
            ]]
            return (ui.new("TextLabel", {Text = "0", TextSize = 72, ZIndex = 6, Size = UDim2.fromScale(1, 1), FontFace = fontFace, TextColor3 = colors.Text, Parent = parent}))
        end

        return parent, digit(), digit(), ui2
    end

    local v89, instance40, instance41, instance42 = digitSlot(-76)
    local v93, instance43, instance44, instance45 = digitSlot(76)
    local instance17 = ui.new("Frame", {Name = "Dash", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(34, 6), BackgroundColor3 = colors.TextDim, ZIndex = 6, (ui.Corner(3)), Parent = instance16})
    local parent5 = ui.new("Frame", {Name = "Team", Visible = false, AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(480, 170), Parent = parent3})
    local v99 = {}

    for index = 1, 3 do
        local ui9 = ui.new("Frame", {ZIndex = 6, Name = "P" .. index, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, (index - 2) * 150, 0, 0), Size = UDim2.fromOffset(124, 168), Parent = parent5})
        local ui10 = ui.new("ImageLabel", {Name = "Img", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(112, 112), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.1, ScaleType = Enum.ScaleType.Crop, ZIndex = 6, (ui.Corner(theme.Radius.Pill)), Parent = ui9})
        local stroke = ui.Stroke(colors.Ally, 3, 0)
        stroke.Parent = ui10
        local ui11 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 20, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 120), Size = UDim2.fromOffset(150, 26), FontFace = fonts.Bold, TextColor3 = colors.Text, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui9})
        ui.TextStroke(colors.Void, 1.5, 0.4).Parent = ui11
        v99[index] = {frame = ui9, img = ui10, name = ui11, star = ui.Image(ui.Assets.Icons.Star, {Name = "Star", Visible = false, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 44, 0, 10), Size = UDim2.fromOffset(34, 34), ImageColor3 = colors.Gold, Parent = ui9}), stroke = stroke}
    end

    local instance18 = ui.new("ImageLabel", {Name = "CeremonyFlare", ImageTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(820, 56), Image = v31.Flare
        or "", Parent = parent3})
    local instance19 = ui.new("Frame", {Name = "CeremonyPlate", AnchorPoint = Vector2.new(0.5, 0), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 66), BackgroundColor3 = colors.Panel, BackgroundTransparency = 1, Visible = false, ZIndex = 5, (ui.Corner(theme.Radius.Pill)), Parent = parent3})
    local v107 = ui.Padding(0, 22, 0, 5)
    v107.Parent = instance19

    local instance20 = ui.Stroke(colors.Ally, 2, 1)
    instance20.Parent = instance19
    ui.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14), Parent = instance19})

    local function face(parent, a111: number, layoutOrder: number)
        --[[
          name: face
          line: 455
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
        ]]
        local ui2 = ui.new("Frame", {ZIndex = 6, Name = "Face" .. layoutOrder, Size = UDim2.fromOffset(a111, a111), LayoutOrder = layoutOrder, Parent = parent})
        local ui3 = ui.new("ImageLabel", {Name = "Img", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.1, ScaleType = Enum.ScaleType.Crop, ZIndex = 6, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local stroke = ui.Stroke(colors.Ally, 3, 0)
        stroke.Parent = ui3

        return {holder = ui2, img = ui3, stroke = stroke, scale = ui.new("UIScale", {Parent = ui2})}
    end

    local v116 = {[1] = face(instance19, 56, 1), [2] = face(instance19, 56, 2), [3] = face(instance19, 56, 3)}

    local function nameLabel(parent, textSize: number, layoutOrder: number)
        --[[
          name: nameLabel
          line: 475
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            colors (copy, index: 3)
        ]]
        local parent2 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextTransparency = 1, ZIndex = 6, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, textSize + 8), FontFace = fonts.Heavy, TextSize = textSize, TextColor3 = colors.Text, LayoutOrder = layoutOrder, Parent = parent})
        local v122 = ui.TextStroke(colors.Void, 2, 1)
        v122.Parent = parent2

        return parent2, v122
    end

    local function vsPill(parent, a125: number, textSize: number, layoutOrder: number)
        --[[
          name: vsPill
          line: 494
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
            fontFace (copy, index: 4)
        ]]
        local parent2 = ui.new("Frame", {Name = "Vs", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, a125), BackgroundColor3 = colors.Ally, BackgroundTransparency = 1, LayoutOrder = layoutOrder, ZIndex = 6, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 12, 0, 12)), Parent = parent})
        local ui2 = ui.new("TextLabel", {Name = "Text", Text = "", TextTransparency = 1, ZIndex = 7, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fontFace, TextSize = textSize, TextColor3 = colors.Text, Parent = parent2})
        local parent3 = parent2

        return parent3, ui2, ui.new("UIScale", {Parent = parent2})
    end

    local instance21, instance22 = nameLabel(instance19, 36, 4)
    local instance23, instance24, instance25 = vsPill(instance19, 34, 26, 5)
    local instance26 = ui.new("ImageLabel", {Name = "CeremonyRibbon", ImageTransparency = 1, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(0, 92), Image = v31.Band
        or "", ScaleType = Enum.ScaleType.Stretch, Parent = parent3})
    ui.new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.16, 0), NumberSequenceKeypoint.new(0.84, 0), NumberSequenceKeypoint.new(1, 1)}), Parent = instance26})
    local instance27 = ui.new("Frame", {Name = "CeremonyAccolade", Visible = false, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(900, 84), Parent = parent3})
    local ui12 = ui.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 20), Parent = instance27})
    local instance28 = ui.new("TextLabel", {Name = "Word", AutoLocalize = false, Text = "", TextSize = 80, TextTransparency = 1, LayoutOrder = 1, ZIndex = 6, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 84), FontFace = fontFace, TextColor3 = colors.Text, Parent = instance27})
    local ui13 = ui.new("UIGradient", {Rotation = 90, Parent = instance28})
    local instance29 = ui.TextStroke(colors.Void, 2, 1)
    instance29.Parent = instance28
    local instance30 = ui.new("Frame", {Name = "Bar", Size = UDim2.fromOffset(4, 46), BackgroundColor3 = colors.Ally, BackgroundTransparency = 1, LayoutOrder = 2, ZIndex = 6, (ui.Corner(2)), Parent = instance27})
    local v143 = face(instance27, 58, 3)
    local instance31, instance32 = nameLabel(instance27, 38, 4)
    local instance33, instance34, instance35 = vsPill(instance27, 34, 26, 5)
    local ui14 = ui.new("Frame", {Name = "Particles", ZIndex = 7, Size = UDim2.fromOffset(0, 0), Parent = parent3})
    local v150 = require(script.Parent.Parent.Fx).Pool(ui14, 72, 7)
    local random = Random.new()

    local function burst(a153, color, x, y, speed, options)
        --[[
          name: burst
          line: 599
          upvalues:
            v150 (copy, index: 1)
            pace (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        local v159 = options or {}
        v150.Pace = pace
        v150:Burst(a153, {mode = "box", whiteChance = 0.35, box = Vector2.new(x, y), speed = speed, color = color, white = colors.Text, sparkChance = v159.sparkChance
            or 0.55, grav = v159.grav, drag = v159.drag, base = v159.base, lifeMult = v159.lifeMult})
    end

    local function clearParticles()
        --[[
          name: clearParticles
          line: 616
          upvalues:
            v150 (copy, index: 1)
        ]]
        v150:Clear()
    end

    local ui15 = nil
    local ui16 = nil

    local function screenFx(a164, visible: boolean)
        --[[
          name: screenFx
          line: 623
          upvalues:
            ui15 (ref,  index: 1)
            ui (copy, index: 2)
            lighting (copy, index: 3)
            tweenService (copy, index: 4)
            pace (ref,  index: 5)
            ui16 (ref,  index: 6)
        ]]
        ui15 = ui15 or ui.new("ColorCorrectionEffect", {Name = "TR_CelebrateCC", Parent = lighting})
        local instance = ui15
        instance.Enabled = true
        instance.Brightness, instance.Contrast, instance.Saturation, instance.TintColor = 0, 0, 0, Color3.new(1, 1, 1)

        if a164 == "win" then
            local propertyTable = {Contrast = 0.12, Saturation = 0.18, TintColor = Color3.fromRGB(236, 244, 255)}
            tweenService:Create(instance, TweenInfo.new(pace * 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        elseif a164 == "lose" then
            local propertyTable = {Contrast = 0.05, Saturation = -0.65, Brightness = -0.05, TintColor = Color3.fromRGB(255, 232, 232)}
            tweenService:Create(instance, TweenInfo.new(pace * 0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        else
            local propertyTable = {Saturation = -0.3, Brightness = -0.02}
            tweenService:Create(instance, TweenInfo.new(pace * 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        if visible then
            ui16 = ui16 or ui.new("BlurEffect", {Name = "TR_CelebrateBlur", Size = 0, Parent = lighting})
            local instance2 = ui16
            instance2.Enabled = true
            instance2.Size = 0
            local propertyTable = {Size = 10}
            tweenService:Create(instance2, TweenInfo.new(pace * 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end
    end

    local function screenFxOut(a173: number)
        --[[
          name: screenFxOut
          line: 648
          upvalues:
            ui15 (ref,  index: 1)
            tweenService (copy, index: 2)
            pace (ref,  index: 3)
            ui16 (ref,  index: 4)
        ]]
        if ui15 then
            local instance = ui15
            local propertyTable = {Contrast = 0, Saturation = 0, Brightness = 0, TintColor = Color3.new(1, 1, 1)}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v178 = a173 * pace
            local easingStyle = quad or Enum.EasingStyle.Quint
            local tween = tweenService:Create(instance, newTweenInfo(v178, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
            tween:Play()
        end

        if ui16 then
            local instance = ui16
            local propertyTable = {Size = 0}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v185 = a173 * pace
            local easingStyle = quad or Enum.EasingStyle.Quint
            local tween = tweenService:Create(instance, newTweenInfo(v185, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
            tween:Play()
        end
    end

    local function screenFxOff()
        --[[
          name: screenFxOff
          line: 656
          upvalues:
            ui15 (ref, index: 1)
            ui16 (ref, index: 2)
        ]]
        if ui15 then
            ui15:Destroy()
            ui15 = nil
        end

        if ui16 then
            ui16:Destroy()
            ui16 = nil
        end
    end

    local count = 0
    local active = false
    local v191 = false

    local function setDigits(digits, a194, a195, textColor3)
        --[[
          name: setDigits
          line: 672
        ]]
        digits.Text = tostring(a195)
        digits.Position = UDim2.new()
        digits.TextColor3 = textColor3
        digits.TextTransparency = 0
        a194.Visible = false
    end

    local function rollDigit(a198, instance, instance2, instance3, a202, textColor3)
        --[[
          name: rollDigit
          line: 680
          upvalues:
            tweenService (copy, index: 1)
            pace (ref,  index: 2)
        ]]
        instance2.Text = tostring(a202)
        instance2.TextColor3 = textColor3
        instance2.Visible = true
        instance2.TextTransparency = 0
        instance2.Position = UDim2.fromScale(0, 1)
        local propertyTable = {Position = UDim2.fromScale(0, -1)}
        local quint = Enum.EasingStyle.Quint
        local inValue = Enum.EasingDirection.In
        local newTweenInfo = TweenInfo.new
        local v208 = pace * 0.28
        local quint2 = quint or Enum.EasingStyle.Quint
        local easingDirection = inValue or Enum.EasingDirection.Out
        tweenService:Create(instance, newTweenInfo(v208, quint2, easingDirection, 0, false, 0 * pace), propertyTable):Play()
        local propertyTable2 = {Position = UDim2.new()}
        local back = Enum.EasingStyle.Back
        local out = Enum.EasingDirection.Out
        newTweenInfo = TweenInfo.new
        local v214 = pace * 0.34
        local easingStyle = back or Enum.EasingStyle.Quint
        local out2 = out or Enum.EasingDirection.Out
        tweenService:Create(instance2, newTweenInfo(v214, easingStyle, out2, 0, false, 0.08 * pace), propertyTable2):Play()

        local v217 = function()
            --[[
              line: 688
              upvalues:
                instance (copy, index: 1)
                a202 (copy, index: 2)
                textColor3 (copy, index: 3)
                instance2 (copy, index: 4)
                instance3 (copy, index: 5)
                tweenService (copy, index: 6)
                pace (ref,  index: 7)
            ]]
            instance.Text = tostring(a202)
            instance.TextColor3 = textColor3
            instance.Position = UDim2.new()
            instance2.Visible = false
            instance3.Scale = 1.35
            local propertyTable = {Scale = 1}
            local back = Enum.EasingStyle.Back
            local newTweenInfo = TweenInfo.new
            local v221 = pace * 0.35
            local easingStyle = back or Enum.EasingStyle.Quint
            tweenService:Create(instance3, newTweenInfo(v221, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        task.delay(pace * 0.42, v217)
    end

    local function shake(a224, a225)
        --[[
          name: shake
          line: 700
          upvalues:
            count (ref,  index: 1)
            pace (ref,  index: 2)
            parent3 (copy, index: 3)
            random (copy, index: 4)
            runService (copy, index: 5)
        ]]
        local v226 = count

        task.spawn(
            function()
                --[[
                  line: 702
                  upvalues:
                    a225 (copy, index: 1)
                    pace (ref,  index: 2)
                    v226 (copy, index: 3)
                    count (ref,  index: 4)
                    parent3 (copy, index: 5)
                    random (copy, index: 6)
                    a224 (copy, index: 7)
                    runService (copy, index: 8)
                ]]
                local timestamp = os.clock()

                while os.clock() - timestamp < a225 * pace and v226 == count do
                    local v228 = 1 - (os.clock() - timestamp) / (a225 * pace)
                    parent3.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * a224) * v228, (random:NextNumber(-1, 1) * a224) * v228)
                    runService.RenderStepped:Wait()
                end

                parent3.Position = UDim2.new()
            end
        )
    end

    local function ceremonyOff()
        --[[
          name: ceremonyOff
          line: 714
          upvalues:
            instance19 (copy, index: 1)
            instance27 (copy, index: 2)
            instance18 (copy, index: 3)
            instance26 (copy, index: 4)
            instance11 (copy, index: 5)
            instance12 (copy, index: 6)
            parent4 (copy, index: 7)
            instance9 (copy, index: 8)
        ]]
        instance19.Visible = false
        instance27.Visible = false
        instance18.ImageTransparency = 1
        instance26.ImageTransparency = 1

        for _, v231 in {instance11, instance12, parent4, instance9} do
            v231.MaxVisibleGraphemes = -1
        end
    end

    local function ceremonyFade(a233: number)
        --[[
          name: ceremonyFade
          line: 724
          upvalues:
            instance21 (copy, index: 1)
            instance24 (copy, index: 2)
            instance28 (copy, index: 3)
            instance31 (copy, index: 4)
            instance34 (copy, index: 5)
            tweenService (copy, index: 6)
            pace (ref,  index: 7)
            instance22 (copy, index: 8)
            instance29 (copy, index: 9)
            instance32 (copy, index: 10)
            instance23 (copy, index: 11)
            instance33 (copy, index: 12)
            instance30 (copy, index: 13)
            instance19 (copy, index: 14)
            instance20 (copy, index: 15)
            v116 (copy, index: 16)
            v143 (copy, index: 17)
            instance18 (copy, index: 18)
            instance26 (copy, index: 19)
        ]]
        for _, instance in {instance21, instance24, instance28, instance31, instance34} do
            local propertyTable = {TextTransparency = 1}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v239 = a233 * pace
            local easingStyle = quad or Enum.EasingStyle.Quint
            tweenService:Create(instance, newTweenInfo(v239, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        for _, instance in {instance22, instance29, instance32} do
            local easingStyle
            local propertyTable = {Transparency = 1}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v247 = a233 * pace
            easingStyle = if const quad2 = quad then quad2 else Enum.EasingStyle.Quint
            tweenService:Create(instance, newTweenInfo(v247, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        for _, instance in {instance23, instance33} do
            local easingStyle
            local propertyTable = {BackgroundTransparency = 1}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v255 = a233 * pace
            easingStyle = if const quad3 = quad then quad3 else Enum.EasingStyle.Quint
            tweenService:Create(instance, newTweenInfo(v255, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        local propertyTable = {BackgroundTransparency = 1}
        local quad = Enum.EasingStyle.Quad
        local newTweenInfo = TweenInfo.new
        local v260 = a233 * pace
        local easingStyle = quad or Enum.EasingStyle.Quint
        tweenService:Create(instance30, newTweenInfo(v260, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        local propertyTable2 = {BackgroundTransparency = 1}
        local quad4 = Enum.EasingStyle.Quad
        local newTweenInfo2 = TweenInfo.new
        local v265 = a233 * pace
        local easingStyle2 = quad4 or Enum.EasingStyle.Quint
        tweenService:Create(instance19, newTweenInfo2(v265, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
        local propertyTable3 = {Transparency = 1}
        local quad5 = Enum.EasingStyle.Quad
        local newTweenInfo3 = TweenInfo.new
        local v270 = a233 * pace
        local easingStyle3 = quad5 or Enum.EasingStyle.Quint
        tweenService:Create(instance20, newTweenInfo3(v270, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()

        for _, v273 in {v116[1], v116[2], v116[3], v143} do
            local scale = v273.scale
            local propertyTable4 = {Scale = 0}
            local quint = Enum.EasingStyle.Quint
            local inValue = Enum.EasingDirection.In
            local newTweenInfo4 = TweenInfo.new
            local v279 = a233 * pace
            local quint2 = quint or Enum.EasingStyle.Quint
            local easingDirection = inValue or Enum.EasingDirection.Out
            local tween = tweenService:Create(scale, newTweenInfo4(v279, quint2, easingDirection, 0, false, 0 * pace), propertyTable4)
            tween:Play()
        end

        local propertyTable5 = {ImageTransparency = 1}
        local quad6 = Enum.EasingStyle.Quad
        local newTweenInfo5 = TweenInfo.new
        local v286 = a233 * pace
        local easingStyle4 = quad6 or Enum.EasingStyle.Quint
        tweenService:Create(instance18, newTweenInfo5(v286, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable5):Play()
        local propertyTable6 = {ImageTransparency = 1}
        local quad7 = Enum.EasingStyle.Quad
        local newTweenInfo6 = TweenInfo.new
        local v291 = a233 * pace
        local easingStyle5 = quad7 or Enum.EasingStyle.Quint
        tweenService:Create(instance26, newTweenInfo6(v291, easingStyle5, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable6):Play()
    end

    local function stop(a294: boolean)
        --[[
          name: stop
          line: 744
          upvalues:
            active (ref,  index: 1)
            count (ref,  index: 2)
            v191 (ref,  index: 3)
            a23 (copy, index: 4)
            v150 (copy, index: 5)
            instance19 (copy, index: 6)
            instance27 (copy, index: 7)
            instance18 (copy, index: 8)
            instance26 (copy, index: 9)
            instance11 (copy, index: 10)
            instance12 (copy, index: 11)
            parent4 (copy, index: 12)
            instance9 (copy, index: 13)
            parent (copy, index: 14)
            ui15 (ref,  index: 15)
            ui16 (ref,  index: 16)
            instance14 (copy, index: 17)
            tweenService (copy, index: 18)
            pace (ref,  index: 19)
            instance15 (copy, index: 20)
            instance6 (copy, index: 21)
            instance7 (copy, index: 22)
            instance3 (copy, index: 23)
            instance (copy, index: 24)
            ceremonyFade (copy, index: 25)
            screenFxOut (copy, index: 26)
        ]]
        if not active then
            return
        end

        count += 1
        local v295 = count
        active = false

        if v191 then
            a23.SetHudHidden("Celebrate", false)
        end

        v191 = false

        if a294 then
            v150:Clear()
            instance19.Visible = false
            instance27.Visible = false
            instance18.ImageTransparency = 1
            instance26.ImageTransparency = 1

            for _, v297 in {instance11, instance12, parent4, instance9} do
                v297.MaxVisibleGraphemes = -1
            end

            parent.Visible = false

            if ui15 then
                ui15:Destroy()
                ui15 = nil
            end

            if ui16 then
                ui16:Destroy()
                ui16 = nil
            end

            return
        end

        for _, instance2 in {instance11, instance12, parent4, instance14, instance9} do
            local propertyTable = {TextTransparency = 1}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v303 = pace * 0.15
            local easingStyle = quad or Enum.EasingStyle.Quint
            tweenService:Create(instance2, newTweenInfo(v303, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        local propertyTable = {Transparency = 1}
        local quad = Enum.EasingStyle.Quad
        local newTweenInfo = TweenInfo.new
        local v308 = pace * 0.15
        local easingStyle = quad or Enum.EasingStyle.Quint
        tweenService:Create(instance15, newTweenInfo(v308, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        local propertyTable2 = {ImageTransparency = 1}
        local quad2 = Enum.EasingStyle.Quad
        local newTweenInfo2 = TweenInfo.new
        local v313 = pace * 0.15
        local easingStyle2 = quad2 or Enum.EasingStyle.Quint
        tweenService:Create(instance6, newTweenInfo2(v313, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
        local propertyTable3 = {ImageTransparency = 1}
        local quad3 = Enum.EasingStyle.Quad
        local newTweenInfo3 = TweenInfo.new
        local v318 = pace * 0.15
        local easingStyle3 = quad3 or Enum.EasingStyle.Quint
        tweenService:Create(instance7, newTweenInfo3(v318, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()
        local propertyTable4 = {ImageTransparency = 1}
        local quad4 = Enum.EasingStyle.Quad
        local newTweenInfo4 = TweenInfo.new
        local v323 = pace * 0.2
        local easingStyle4 = quad4 or Enum.EasingStyle.Quint
        tweenService:Create(instance3, newTweenInfo4(v323, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable4):Play()
        local propertyTable5 = {BackgroundTransparency = 1}
        local quad5 = Enum.EasingStyle.Quad
        local newTweenInfo5 = TweenInfo.new
        local v328 = pace * 0.2
        local easingStyle5 = quad5 or Enum.EasingStyle.Quint
        tweenService:Create(instance, newTweenInfo5(v328, easingStyle5, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable5):Play()
        ceremonyFade(0.15)
        screenFxOut(0.2)

        local v330 = function()
            --[[
              line: 773
              upvalues:
                v295 (copy, index: 1)
                count (ref,  index: 2)
                v150 (copy, index: 3)
                instance19 (copy, index: 4)
                instance27 (copy, index: 5)
                instance18 (copy, index: 6)
                instance26 (copy, index: 7)
                instance11 (copy, index: 8)
                instance12 (copy, index: 9)
                parent4 (copy, index: 10)
                instance9 (copy, index: 11)
                parent (copy, index: 12)
                ui15 (ref,  index: 13)
                ui16 (ref,  index: 14)
            ]]
            if v295 == count then
                v150:Clear()
                instance19.Visible = false
                instance27.Visible = false
                instance18.ImageTransparency = 1
                instance26.ImageTransparency = 1

                for _, v332 in {instance11, instance12, parent4, instance9} do
                    v332.MaxVisibleGraphemes = -1
                end

                parent.Visible = false

                if ui15 then
                    ui15:Destroy()
                    ui15 = nil
                end

                if ui16 then
                    ui16:Destroy()
                    ui16 = nil
                end
            end
        end

        task.delay(pace * 0.22, v330)
    end

    local function momentMember(options)
        --[[
          name: momentMember
          line: 784
          upvalues:
            state (copy, index: 1)
        ]]
        local v335 = if options.id then state.FindMember(options.id) else nil
        return v335 or {userId = false, id = options.id or "", name = options.name or ""}
    end

    local function teamMembers(teamKey)
        --[[
          name: teamMembers
          line: 788
          upvalues:
            state (copy, index: 1)
        ]]
        local v338 = state.Match
        v338 = v338 and v338.teams and v338.teams[teamKey]

        return v338 and v338.members or {}
    end

    local function letterX(a340, centreKey, centreKey2, a343)
        --[[
          name: letterX
          line: 794
        ]]
        local centre = a340.centres[centreKey] or 0
        local v345 = a340.centres[centreKey2] or a340.width

        return ((centre + v345) / 2 - (a340.width / 2)) * a343
    end

    local function portraitWhenGrown(img, a348, color3: Color3, a350, a351: number)
        --[[
          name: portraitWhenGrown
          line: 802
          upvalues:
            portraits (copy, index: 1)
            count (ref,  index: 2)
            pace (ref,  index: 3)
        ]]
        local function apply()
            --[[
              name: apply
              line: 803
              upvalues:
                img (copy, index: 1)
                portraits (copy, index: 2)
                a348 (copy, index: 3)
                color3 (copy, index: 4)
            ]]
            for _, v354 in {"RigHead", "RigBack"} do
                if const v355 = img:FindFirstChild(v354) then
                    v355:Destroy()
                end
            end

            portraits.Apply(img, a348, 150)
            portraits.SetTint(img, color3, 0)
        end

        apply()

        if portraits.ThumbFor(a348, 150) == "" then
            local v356 = function()
                --[[
                  line: 815
                  upvalues:
                    a351 (copy, index: 1)
                    count (ref,  index: 2)
                    apply (copy, index: 3)
                ]]
                if a351 == count then
                    apply()
                end
            end

            task.delay(a350 * pace, v356)
        end
    end

    local function pointBurst(a358, color, x, y: number, speed, options)
        --[[
          name: pointBurst
          line: 822
          upvalues:
            v150 (copy, index: 1)
            pace (ref,  index: 2)
        ]]
        local v364 = options or {}
        v150.Pace = pace
        v150:Burst(a358, {mode = "point", at = Vector2.new(x, y), jitter = v364.jitter or 30, speed = speed, color = color, white = v364.white, whiteChance = v364.whiteChance
            or 0.3, sparkChance = v364.sparkChance or 0.75, kind = v364.kind, size = v364.size, grav = v364.grav, drag = v364.drag, lifeMult = v364.lifeMult})
    end

    local function play(a366, visible: boolean, a368, a369, a370, a371, a372, a373, options, a375)
        --[[
          name: play
          line: 844
          upvalues:
            active (ref,  index: 1)
            count (ref,  index: 2)
            v191 (ref,  index: 3)
            a23 (copy, index: 4)
            v150 (copy, index: 5)
            instance19 (copy, index: 6)
            instance27 (copy, index: 7)
            instance18 (copy, index: 8)
            instance26 (copy, index: 9)
            instance11 (copy, index: 10)
            instance12 (copy, index: 11)
            parent4 (copy, index: 12)
            instance9 (copy, index: 13)
            parent (copy, index: 14)
            ui15 (ref,  index: 15)
            ui16 (ref,  index: 16)
            v8 (copy, index: 17)
            colors (copy, index: 18)
            ui (copy, index: 19)
            ui2 (copy, index: 20)
            parent2 (copy, index: 21)
            parent3 (copy, index: 22)
            GunGame (copy, index: 23)
            instance (copy, index: 24)
            tweenService (copy, index: 25)
            pace (ref,  index: 26)
            instance2 (copy, index: 27)
            instance3 (copy, index: 28)
            screenFx (copy, index: 29)
            instance6 (copy, index: 30)
            ui3 (copy, index: 31)
            instance7 (copy, index: 32)
            instance8 (copy, index: 33)
            theme (copy, index: 34)
            ui5 (copy, index: 35)
            instance13 (copy, index: 36)
            instance10 (copy, index: 37)
            instance5 (copy, index: 38)
            ui4 (copy, index: 39)
            ui6 (copy, index: 40)
            ui7 (copy, index: 41)
            tw (copy, index: 42)
            random (copy, index: 43)
            runService (copy, index: 44)
            burst (copy, index: 45)
            instance4 (copy, index: 46)
            result (ref,  index: 47)
            pointBurst (copy, index: 48)
            instance14 (copy, index: 49)
            instance15 (copy, index: 50)
            state (copy, index: 51)
            v116 (copy, index: 52)
            portraitWhenGrown (copy, index: 53)
            instance21 (copy, index: 54)
            instance22 (copy, index: 55)
            instance23 (copy, index: 56)
            instance24 (copy, index: 57)
            instance25 (copy, index: 58)
            v107 (copy, index: 59)
            instance20 (copy, index: 60)
            instance16 (copy, index: 61)
            ui8 (copy, index: 62)
            instance40 (copy, index: 63)
            instance41 (copy, index: 64)
            instance43 (copy, index: 65)
            instance44 (copy, index: 66)
            instance17 (copy, index: 67)
            rollDigit (copy, index: 68)
            v89 (copy, index: 69)
            instance42 (copy, index: 70)
            v93 (copy, index: 71)
            instance45 (copy, index: 72)
            parent5 (copy, index: 73)
            v99 (copy, index: 74)
            instance28 (copy, index: 75)
            ui13 (copy, index: 76)
            instance29 (copy, index: 77)
            instance30 (copy, index: 78)
            v143 (copy, index: 79)
            instance31 (copy, index: 80)
            instance33 (copy, index: 81)
            instance32 (copy, index: 82)
            instance34 (copy, index: 83)
            instance35 (copy, index: 84)
            ui12 (copy, index: 85)
            ceremonyFade (copy, index: 86)
            screenFxOut (copy, index: 87)
        ]]
        do
            local v376
            local v377
            local v378
            local imageTransparency
            local pitch
            local v381, v382
            local v383
            local text2
            local v385

            do
                local v386

                if active then
                    count += 1
                    active = false

                    if v191 then
                        a23.SetHudHidden("Celebrate", false)
                    end

                    v191 = false
                    v150:Clear()
                    instance19.Visible = false
                    instance27.Visible = false
                    instance18.ImageTransparency = 1
                    instance26.ImageTransparency = 1

                    for _, v388 in {instance11, instance12, parent4, instance9} do
                        v388.MaxVisibleGraphemes = -1
                    end

                    parent.Visible = false

                    if ui15 then
                        ui15:Destroy()
                        ui15 = nil
                    end

                    if ui16 then
                        ui16:Destroy()
                        ui16 = nil
                    end
                end

                count += 1

                do
                    local v389 = count
                    active = true
                    v191 = visible
                    local v390 = a366 == "win"
                    local v391 = a366 == "lose"

                    if not v390 and not v391 then
                        options = nil
                    end

                    local v392 = if options and not visible then v8[options.kind] else nil
                    local v393 = if options and visible then v8[options.kind] else nil

                    if v390 then
                        v376 = colors.Ally
                    else
                        v376 = if v391 then colors.Enemy else colors.Bone
                    end

                    local void = colors.Void
                    local alpha = v391 and 0.55 or 0.4
                    local startValue = v376:Lerp(void, alpha)
                    local compact = ui.Compact
                    ui2.Scale = (compact and (v392 and 0.7 or 0.74)) or 1

                    if visible then
                        if compact then
                            v377 = v393 and 0.36 or 0.33
                        else
                            v377 = v393 and 0.385 or 0.36
                        end
                    elseif v392 then
                        v377 = compact and 0.2867 or 0.265
                    else
                        v377 = compact and 0.27 or 0.29
                    end

                    parent2.Position = UDim2.fromScale(0.5, v377)
                    parent3.Position = UDim2.new()
                    instance19.Visible = false
                    instance27.Visible = false
                    instance18.ImageTransparency = 1
                    instance26.ImageTransparency = 1

                    for _, v399 in {instance11, instance12, parent4, instance9} do
                        v399.MaxVisibleGraphemes = -1
                    end

                    parent.Visible = true

                    if visible then
                        a23.SetHudHidden("Celebrate", true)
                    end

                    do
                        local v400 = visible and 2000 or v392 and 1600 or 1500

                        do
                            local v401 = visible and 210 or v392 and (compact and 156 or 172) or 150
                            local v402 = visible and 2.35 or not v392 and 1.55 or v392.headS

                            if v392 then
                                v378 = v392.text
                            elseif a375 then
                                v378 = v390 and "VICTORY" or GunGame.Ordinal(a375.placement) .. " PLACE"
                            else
                                v378 = if visible then v390 and "VICTORY" or v391 and "DEFEAT" or "DRAW" else v390
                                    and "ROUND WON"
                                    or v391 and "ROUND LOST"
                                    or "DRAW"
                            end

                            local v403 = if v392 then v392.style else nil
                            local volume = v391 and 0.6 or 1
                            instance.BackgroundTransparency = 1

                            if visible then
                                local backgroundTransparency

                                do
                                    local propertyTable = {}

                                    if v391 then
                                        backgroundTransparency = 0.4
                                    else
                                        backgroundTransparency = 0.5
                                    end

                                    propertyTable.BackgroundTransparency = backgroundTransparency
                                    tweenService:Create(instance, TweenInfo.new(pace * 0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                end
                            end

                            instance2.BackgroundColor3 = v376
                            instance2.BackgroundTransparency = v391 and 0.84 or 0.6
                            local v407 = v391 and 0.6 or 0.45
                            local propertyTable = {BackgroundTransparency = 1}
                            local quad = Enum.EasingStyle.Quad
                            local newTweenInfo = TweenInfo.new
                            local v411 = v407 * pace
                            local easingStyle = quad or Enum.EasingStyle.Quint
                            tweenService:Create(instance2, newTweenInfo(v411, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                            local imageTransparency2 = v391 and 0.2 or 0.3
                            instance3.ImageColor3 = if v391 then v376:Lerp(colors.Void, 0.78) else v376:Lerp(colors.Void, 0.25)
                            instance3.ImageTransparency = 1

                            do
                                local v414 = {ImageTransparency = imageTransparency2}
                                tweenService:Create(instance3, TweenInfo.new(pace * 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), v414):Play()
                                screenFx(a366, visible)
                                instance6.ImageColor3 = Color3.new(1, 1, 1)
                                v414 = ColorSequence.new
                                local colorSequenceKeypoint = ColorSequenceKeypoint.new(0, startValue)
                                local newColorSequenceKeypoint = ColorSequenceKeypoint.new
                                local void2 = colors.Void
                                local alpha2 = v391 and 0.4 or 0.18
                                ui3.Color = v414({colorSequenceKeypoint, newColorSequenceKeypoint(0.35, v376:Lerp(void2, alpha2)), ColorSequenceKeypoint.new(0.65, startValue), ColorSequenceKeypoint.new(1, startValue:Lerp(colors.Void, 0.3))})
                                instance6.ImageTransparency = v391 and 0.18 or 0.04
                            end

                            instance7.ImageColor3 = startValue
                            instance7.Size = UDim2.fromOffset(v400 * 0.6, v401 * 1.55)
                            instance7.ImageTransparency = 1
                            local propertyTable2 = {Size = UDim2.fromOffset(v400 * 1.15, v401 * 1.55)}

                            if v391 then
                                imageTransparency = 0.7
                            else
                                imageTransparency = 0.55
                            end

                            propertyTable2.ImageTransparency = imageTransparency
                            tweenService:Create(instance7, TweenInfo.new(pace * 0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
                            instance6.AnchorPoint = Vector2.new(0, 0.5)
                            instance6.Position = UDim2.fromOffset(-v400 / 2, 0)
                            instance6.Size = UDim2.fromOffset(0, v401)
                            local v420 = not v391 and v403 ~= "hold" and 0.3 or 0.45

                            do
                                local propertyTable3 = {Size = UDim2.fromOffset(v400, v401)}
                                tweenService:Create(instance6, TweenInfo.new(v420 * pace, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()
                            end

                            instance8.BackgroundColor3 = theme.Lighten(v376, 0.25)
                            instance8.AnchorPoint = Vector2.new(1, 0.5)
                            instance8.Position = UDim2.fromOffset((v400 / 2) - 60, (v401 / 2) - 2)

                            do
                                local udim2FromOffset = UDim2.fromOffset
                                local v423 = visible and 6 or 5
                                instance8.Size = udim2FromOffset(0, v423)
                                instance8.BackgroundTransparency = 0
                            end

                            do
                                local propertyTable4 = {}
                                local udim2FromOffset = UDim2.fromOffset
                                local v426 = v400 * 0.8
                                local v427 = visible and 6 or 5
                                propertyTable4.Size = udim2FromOffset(v426, v427)
                                local quint = Enum.EasingStyle.Quint

                                do
                                    local out = Enum.EasingDirection.Out
                                    local newTweenInfo2 = TweenInfo.new
                                    local v431 = pace * 0.35
                                    local quint2 = quint or Enum.EasingStyle.Quint
                                    tweenService:Create(instance8, newTweenInfo2(v431, quint2, (out
                                        or Enum.EasingDirection.Out), 0, false, 0.06 * pace), propertyTable4):Play()
                                end
                            end

                            do
                                local play = a23.Sounds.Play
                                local v434 = {volume = 0.35}

                                if v391 then
                                    pitch = 0.85
                                else
                                    pitch = 1
                                end

                                v434.pitch = pitch
                                play("Whoosh", v434)

                                for _, v436 in {instance11, instance12, parent4, instance9} do
                                    v436.AutoLocalize = v392 == nil
                                    v436.Text = v378
                                    v436.TextTransparency = 1
                                    v436.Position = UDim2.fromOffset(0, 0)
                                end
                            end

                            instance9.TextColor3 = theme.Lighten(v376, 0.35)
                            instance12.Position = UDim2.fromOffset(0, 7)

                            do
                                local newColorSequence = ColorSequence.new
                                local text = colors.Text
                                local lighten = theme.Lighten
                                local v440 = v390 and 0.55 or 0.7
                                ui5.Color = newColorSequence(text, lighten(v376, v440))
                                instance13.Offset = Vector2.new(-1, 0)
                                instance10.Scale = v402
                                instance5.Position = UDim2.new()

                                if v392 then
                                    do
                                        local v441 = options
                                        local v442 = not v391

                                        local function ceremonyImpact(a444)
                                            --[[
                                              name: ceremonyImpact
                                              line: 1009
                                              upvalues:
                                                v441 (copy, index: 1)
                                                ui4 (copy, index: 2)
                                                ui6 (copy, index: 3)
                                                ui7 (copy, index: 4)
                                                v402 (copy, index: 5)
                                                v442 (copy, index: 6)
                                                tweenService (copy, index: 7)
                                                pace (ref,  index: 8)
                                                count (ref,  index: 9)
                                                parent3 (copy, index: 10)
                                                random (copy, index: 11)
                                                runService (copy, index: 12)
                                                instance9 (copy, index: 13)
                                                instance10 (copy, index: 14)
                                                v392 (copy, index: 15)
                                                v150 (copy, index: 16)
                                                theme (copy, index: 17)
                                                v376 (copy, index: 18)
                                                burst (copy, index: 19)
                                                colors (copy, index: 20)
                                                instance5 (copy, index: 21)
                                                instance4 (copy, index: 22)
                                                v400 (copy, index: 23)
                                                v401 (copy, index: 24)
                                                volume (copy, index: 25)
                                                result (ref,  index: 26)
                                            ]]
                                            local kind = v441.kind

                                            for _, instance in {ui4, ui6, ui7} do
                                                instance.Scale = v402 * ((kind ~= "flawless" and (v442 and 1.1 or 1.05))
                                                    or 1.03)
                                                local propertyTable = {Scale = v402}
                                                local back = Enum.EasingStyle.Back
                                                local newTweenInfo = TweenInfo.new
                                                local v451 = pace * 0.26
                                                local easingStyle = back or Enum.EasingStyle.Quint
                                                tweenService:Create(instance, newTweenInfo(v451, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                            end

                                            if kind ~= "flawless" then
                                                local v453 = v442 and (kind ~= "clutch" and 10 or 13) or 3
                                                local v454 = kind ~= "clutch" and 0.24 or 0.32
                                                local v455 = count

                                                task.spawn(
                                                    function()
                                                        --[[
                                                          line: 702
                                                          upvalues:
                                                            v454 (copy, index: 1)
                                                            pace (ref,  index: 2)
                                                            v455 (copy, index: 3)
                                                            count (ref,  index: 4)
                                                            parent3 (copy, index: 5)
                                                            random (copy, index: 6)
                                                            v453 (copy, index: 7)
                                                            runService (copy, index: 8)
                                                        ]]
                                                        local timestamp = os.clock()

                                                        while os.clock() - timestamp < v454 * pace and v455 == count do
                                                            local v457 = 1 - (os.clock() - timestamp) / (v454 * pace)
                                                            parent3.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * v453) * v457, (random:NextNumber(-1, 1) * v453) * v457)
                                                            runService.RenderStepped:Wait()
                                                        end

                                                        parent3.Position = UDim2.new()
                                                    end
                                                )
                                            end

                                            instance9.MaxVisibleGraphemes = -1
                                            instance9.TextTransparency = v442 and 0.2 or 0.55
                                            instance10.Scale = v402 * 1.02
                                            local propertyTable = {}
                                            local v459 = v442 and 1.32 or 1.18
                                            propertyTable.Scale = v402 * v459
                                            local quart = Enum.EasingStyle.Quart
                                            local newTweenInfo = TweenInfo.new
                                            local v462 = pace * 0.6
                                            local easingStyle = quart or Enum.EasingStyle.Quint
                                            tweenService:Create(instance10, newTweenInfo(v462, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                            local propertyTable2 = {TextTransparency = 1}
                                            local v465 = Enum.EasingStyle.Quad
                                            local newTweenInfo2 = TweenInfo.new
                                            local v467 = pace * 0.6
                                            local v468 = v465 or Enum.EasingStyle.Quint
                                            tweenService:Create(instance9, newTweenInfo2(v467, v468, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
                                            local x = v392.width * v402

                                            if kind ~= "flawless" then
                                                local v470 = v442 and (kind ~= "clutch" and 44 or 50) or 14
                                                local v471 = if v442 then theme.Lighten(v376, 0.25) else v376:Lerp(colors.Void, 0.3)
                                                local y = 80 * v402
                                                local speed = v442 and 1500 or 700
                                                burst(v470, v471, x, y, speed)
                                            else
                                                v150.Pace = pace
                                                local v474 = v442 and 28 or 12
                                                v150:Burst(v474, {mode = "box", kind = "sparkle", size = 32, speed = 240, whiteChance = 0.45, grav = -60, drag = 1.5, lifeMult = 1.7, box = Vector2.new(x, 70 * v402), color = theme.Lighten(v376, 0.45), white = theme.Lighten(v376, 0.72)})
                                            end

                                            instance5.ImageColor3 = theme.Lighten(v376, 0.3)
                                            v465 = UDim2.fromOffset
                                            local v475 = if kind ~= "flawless" and kind ~= "clutch" then a444 else 0
                                            instance5.Position = v465(v475, 0)
                                            instance5.Size = UDim2.fromOffset(120, 120)
                                            instance5.ImageTransparency = v442 and 0.2 or 0.55
                                            local propertyTable3 = {ImageTransparency = 1, Size = UDim2.fromOffset(1500, 1500)}
                                            local quart2 = Enum.EasingStyle.Quart
                                            local newTweenInfo3 = TweenInfo.new
                                            local v479 = pace * 0.65
                                            local easingStyle2 = quart2 or Enum.EasingStyle.Quint
                                            tweenService:Create(instance5, newTweenInfo3(v479, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()
                                            instance4.ImageColor3 = v376
                                            instance4.Size = UDim2.fromOffset(v400 * 0.45, v401 * 1.6)
                                            instance4.ImageTransparency = v442 and 0.3 or 0.6
                                            local propertyTable4 = {ImageTransparency = 1, Size = UDim2.fromOffset(v400 * 0.7, v401 * 2.4)}
                                            local quad = Enum.EasingStyle.Quad
                                            local newTweenInfo4 = TweenInfo.new
                                            local v484 = pace * 0.8
                                            local easingStyle3 = quad or Enum.EasingStyle.Quint
                                            tweenService:Create(instance4, newTweenInfo4(v484, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable4):Play()

                                            if kind == "ace" then
                                                local v486 = {pitch = 1.16, volume = volume}

                                                if result then
                                                    pcall(result.Play, "Match/Elimination", nil, v486)
                                                end

                                                local v487 = {volume = volume}

                                                if result then
                                                    pcall(result.Play, "Kill_Triple", nil, v487)
                                                end
                                            elseif kind == "teamace" then
                                                local v488 = {pitch = 1.2, volume = volume}

                                                if result then
                                                    pcall(result.Play, "Kill_Ally", nil, v488)
                                                end

                                                local v489 = {volume = volume}

                                                if result then
                                                    pcall(result.Play, "Kill_Triple", nil, v489)
                                                end
                                            elseif kind == "clutch" then
                                                local v490 = {volume = volume}

                                                if result then
                                                    pcall(result.Play, "Match/Final_Round", nil, v490)
                                                end
                                            else
                                                local v491 = {volume = volume}

                                                if result then
                                                    pcall(result.Play, "UI/Card_Reveal", nil, v491)
                                                end
                                            end
                                        end

                                        if v392.style == "stamp" then
                                            do
                                                local v492 = {}

                                                for index = math.max(v392.lead, 1), #v392.ends do
                                                    table.insert(v492, index)
                                                end

                                                v381 = 0.1

                                                for _, v495 in {ui4, ui6, ui7} do
                                                    v495.Scale = v402
                                                end

                                                for _, v497 in {instance11, instance12, parent4, instance9} do
                                                    v497.MaxVisibleGraphemes = 0
                                                end

                                                do
                                                    local v498 = 0
                                                    v382, v382 = v381, v381

                                                    for v499, v500 in v492 do
                                                        local maxVisibleGraphemes = v392.ends[v500]
                                                        local v502 = v499 == 1 and 1 < v500
                                                        local v503 = v499 == #v492

                                                        do
                                                            local v504 = v498

                                                            local v505 = function()
                                                                --[[
                                                                  line: 1095
                                                                  upvalues:
                                                                    v389 (copy, index: 1)
                                                                    count (ref,  index: 2)
                                                                    instance11 (copy, index: 3)
                                                                    instance12 (copy, index: 4)
                                                                    parent4 (copy, index: 5)
                                                                    maxVisibleGraphemes (copy, index: 6)
                                                                    v392 (copy, index: 7)
                                                                    v504 (copy, index: 8)
                                                                    v500 (copy, index: 9)
                                                                    v402 (copy, index: 10)
                                                                    v502 (copy, index: 11)
                                                                    tweenService (copy, index: 12)
                                                                    pace (ref,  index: 13)
                                                                    ui4 (copy, index: 14)
                                                                    ui6 (copy, index: 15)
                                                                    v503 (copy, index: 16)
                                                                    ceremonyImpact (copy, index: 17)
                                                                    v442 (copy, index: 18)
                                                                    parent3 (copy, index: 19)
                                                                    random (copy, index: 20)
                                                                    runService (copy, index: 21)
                                                                    pointBurst (copy, index: 22)
                                                                    theme (copy, index: 23)
                                                                    v376 (copy, index: 24)
                                                                    colors (copy, index: 25)
                                                                    instance5 (copy, index: 26)
                                                                    v441 (copy, index: 27)
                                                                    volume (copy, index: 28)
                                                                    v499 (copy, index: 29)
                                                                    result (ref,  index: 30)
                                                                ]]
                                                                if v389 ~= count then
                                                                    return
                                                                end

                                                                for _, v507 in {instance11, instance12, parent4} do
                                                                    v507.MaxVisibleGraphemes = maxVisibleGraphemes
                                                                end

                                                                local v508 = v392
                                                                local centreKey = v504 + 1
                                                                local centre = v508.centres[centreKey] or 0
                                                                local v511 = v508.centres[v500] or v508.width
                                                                local x = ((centre + v511) / 2 - (v508.width / 2)) * v402

                                                                if v502 then
                                                                    instance11.TextTransparency = 1
                                                                    instance12.TextTransparency = 1
                                                                    local propertyTable = {TextTransparency = 0}
                                                                    local quad = Enum.EasingStyle.Quad
                                                                    local newTweenInfo = TweenInfo.new
                                                                    local v516 = pace * 0.12
                                                                    local easingStyle = quad or Enum.EasingStyle.Quint
                                                                    tweenService:Create(instance11, newTweenInfo(v516, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                                                    local propertyTable2 = {TextTransparency = 0.55}
                                                                    local quad2 = Enum.EasingStyle.Quad
                                                                    local newTweenInfo2 = TweenInfo.new
                                                                    local v521 = pace * 0.18
                                                                    local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                                                    tweenService:Create(instance12, newTweenInfo2(v521, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()

                                                                    for _, instance in {ui4, ui6} do
                                                                        instance.Scale = v402 * 1.12
                                                                        local propertyTable3 = {Scale = v402}
                                                                        local quint = Enum.EasingStyle.Quint
                                                                        local newTweenInfo3 = TweenInfo.new
                                                                        local v528 = pace * 0.2
                                                                        local quint2 = quint or Enum.EasingStyle.Quint
                                                                        local tween = tweenService:Create(instance, newTweenInfo3(v528, quint2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3)
                                                                        tween:Play()
                                                                    end

                                                                    return
                                                                end

                                                                instance11.TextTransparency = 0
                                                                instance12.TextTransparency = 0.55

                                                                if v503 then
                                                                    ceremonyImpact(x)
                                                                    return
                                                                end

                                                                for _, instance in {ui4, ui6} do
                                                                    local easingStyle
                                                                    instance.Scale = v402 * 1.06
                                                                    local propertyTable = {Scale = v402}
                                                                    local back = Enum.EasingStyle.Back
                                                                    local newTweenInfo = TweenInfo.new
                                                                    local v537 = pace * 0.14
                                                                    easingStyle = if const back2 = back then back2 else Enum.EasingStyle.Quint
                                                                    local tween = tweenService:Create(instance, newTweenInfo(v537, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
                                                                    tween:Play()
                                                                end

                                                                local v540 = v442 and 5 or 2
                                                                local v541 = count
                                                                local v542 = 0.12

                                                                task.spawn(
                                                                    function()
                                                                        --[[
                                                                          line: 702
                                                                          upvalues:
                                                                            v542 (copy, index: 1)
                                                                            pace (ref,  index: 2)
                                                                            v541 (copy, index: 3)
                                                                            count (ref,  index: 4)
                                                                            parent3 (copy, index: 5)
                                                                            random (copy, index: 6)
                                                                            v540 (copy, index: 7)
                                                                            runService (copy, index: 8)
                                                                        ]]
                                                                        local timestamp = os.clock()

                                                                        while os.clock() - timestamp < v542 * pace
                                                                            and v541 == count
                                                                        do
                                                                            local v544 = 1 - (os.clock() - timestamp) / (v542 * pace)
                                                                            parent3.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * v540) * v544, (random:NextNumber(-1, 1) * v540) * v544)
                                                                            runService.RenderStepped:Wait()
                                                                        end

                                                                        parent3.Position = UDim2.new()
                                                                    end
                                                                )

                                                                local v545 = v442 and 12 or 5
                                                                local v546 = if v442 then theme.Lighten(v376, 0.3) else v376:Lerp(colors.Void, 0.3)
                                                                local speed = v442 and 950 or 500
                                                                pointBurst(v545, v546, x, 0, speed, {jitter = 34 * v402, white = theme.Lighten(v376, 0.7)})
                                                                instance5.ImageColor3 = theme.Lighten(v376, 0.35)
                                                                instance5.Position = UDim2.fromOffset(x, 0)
                                                                instance5.Size = UDim2.fromOffset(60, 60)
                                                                instance5.ImageTransparency = v442 and 0.3 or 0.6
                                                                local propertyTable = {ImageTransparency = 1, Size = UDim2.fromOffset(380, 380)}
                                                                local quart = Enum.EasingStyle.Quart
                                                                local newTweenInfo = TweenInfo.new
                                                                local v551 = pace * 0.32
                                                                local easingStyle = quart or Enum.EasingStyle.Quint
                                                                tweenService:Create(instance5, newTweenInfo(v551, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()

                                                                if v441.kind ~= "teamace" then
                                                                    v540 = "Match/Elimination"
                                                                else
                                                                    local _ = "Kill_Ally"
                                                                end

                                                                local v554 = {volume = volume * 0.9, pitch = 0.9 + (0.08 * v499)}

                                                                if result then
                                                                    pcall(result.Play, v540, nil, v554)
                                                                end
                                                            end

                                                            task.delay(v382 * pace, v505)
                                                        end

                                                        v498 = v500
                                                        local v555 = v502 and 0.2 or 0.15

                                                        do
                                                            local v556 = v382 + v555
                                                            v382 = v556
                                                        end
                                                    end
                                                end
                                            end
                                        elseif v392.style == "hold" then
                                            local backgroundTransparency
                                            v381 = 0.02

                                            do
                                                local scale = v402 * 1.45

                                                for _, instance36 in {ui4, ui6, ui7} do
                                                    instance36.Scale = v402 * 2.1

                                                    do
                                                        local propertyTable5 = {Scale = scale}
                                                        local quad2 = Enum.EasingStyle.Quad
                                                        local out = Enum.EasingDirection.Out
                                                        local newTweenInfo3 = TweenInfo.new
                                                        local v565 = pace * 0.34
                                                        local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                                        local out2 = out or Enum.EasingDirection.Out
                                                        tweenService:Create(instance36, newTweenInfo3(v565, easingStyle2, out2, 0, false, (v381
                                                            or 0) * pace), propertyTable5):Play()
                                                    end
                                                end
                                            end

                                            do
                                                local propertyTable6 = {TextTransparency = 0.62}
                                                local quad3 = Enum.EasingStyle.Quad
                                                local out = Enum.EasingDirection.Out
                                                local newTweenInfo4 = TweenInfo.new
                                                local v572 = pace * 0.3
                                                local easingStyle3 = quad3 or Enum.EasingStyle.Quint
                                                local out3 = out or Enum.EasingDirection.Out
                                                tweenService:Create(instance11, newTweenInfo4(v572, easingStyle3, out3, 0, false, (v381
                                                    or 0) * pace), propertyTable6):Play()
                                                instance.BackgroundTransparency = 1
                                            end

                                            do
                                                local propertyTable7 = {}

                                                if v442 then
                                                    backgroundTransparency = 0.72
                                                else
                                                    backgroundTransparency = 0.8
                                                end

                                                propertyTable7.BackgroundTransparency = backgroundTransparency
                                                local quad4 = Enum.EasingStyle.Quad

                                                do
                                                    local newTweenInfo5 = TweenInfo.new
                                                    local v578 = pace * 0.3
                                                    local easingStyle4 = quad4 or Enum.EasingStyle.Quint
                                                    tweenService:Create(instance, newTweenInfo5(v578, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable7):Play()

                                                    do
                                                        local v580 = {volume = volume}

                                                        if result then
                                                            pcall(result.Play, "Match/Final_Heartbeat", nil, v580)
                                                        end
                                                    end
                                                end
                                            end

                                            for _, v582 in {{0.04, 0.02}, {0.26, 0.08}} do
                                                do
                                                    local v583 = v582[1]

                                                    local v584 = function()
                                                        --[[
                                                          line: 1151
                                                          upvalues:
                                                            v389 (copy, index: 1)
                                                            count (ref,  index: 2)
                                                            instance3 (copy, index: 3)
                                                            v582 (copy, index: 4)
                                                            imageTransparency2 (copy, index: 5)
                                                            tweenService (copy, index: 6)
                                                            pace (ref,  index: 7)
                                                        ]]
                                                        if v389 == count then
                                                            instance3.ImageTransparency = v582[2]
                                                            local propertyTable = {ImageTransparency = imageTransparency2}
                                                            local quad = Enum.EasingStyle.Quad
                                                            local newTweenInfo = TweenInfo.new
                                                            local v588 = pace * 0.18
                                                            local easingStyle = quad or Enum.EasingStyle.Quint
                                                            local tween = tweenService:Create(instance3, newTweenInfo(v588, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
                                                            tween:Play()
                                                        end
                                                    end

                                                    task.delay(v583 * pace, v584)
                                                end
                                            end

                                            do
                                                local v591 = function()
                                                    --[[
                                                      line: 1160
                                                      upvalues:
                                                        v389 (copy, index: 1)
                                                        count (ref,  index: 2)
                                                        ui4 (copy, index: 3)
                                                        ui6 (copy, index: 4)
                                                        ui7 (copy, index: 5)
                                                        v402 (copy, index: 6)
                                                        tweenService (copy, index: 7)
                                                        pace (ref,  index: 8)
                                                        instance11 (copy, index: 9)
                                                        instance12 (copy, index: 10)
                                                    ]]
                                                    if v389 ~= count then
                                                        return
                                                    end

                                                    for _, instance in {ui4, ui6, ui7} do
                                                        local propertyTable = {Scale = v402}
                                                        local quint = Enum.EasingStyle.Quint
                                                        local inValue = Enum.EasingDirection.In
                                                        local newTweenInfo = TweenInfo.new
                                                        local v598 = pace * 0.12
                                                        local quint2 = quint or Enum.EasingStyle.Quint
                                                        local easingDirection = inValue or Enum.EasingDirection.Out
                                                        local tween = tweenService:Create(instance, newTweenInfo(v598, quint2, easingDirection, 0, false, 0 * pace), propertyTable)
                                                        tween:Play()
                                                    end

                                                    local propertyTable = {TextTransparency = 0}
                                                    local quad = Enum.EasingStyle.Quad
                                                    local inValue = Enum.EasingDirection.In
                                                    local newTweenInfo = TweenInfo.new
                                                    local v606 = pace * 0.1
                                                    local easingStyle = quad or Enum.EasingStyle.Quint
                                                    local easingDirection = inValue or Enum.EasingDirection.Out
                                                    tweenService:Create(instance11, newTweenInfo(v606, easingStyle, easingDirection, 0, false, 0 * pace), propertyTable):Play()
                                                    local propertyTable2 = {TextTransparency = 0.55}
                                                    local quad2 = Enum.EasingStyle.Quad
                                                    local inValue2 = Enum.EasingDirection.In
                                                    newTweenInfo = TweenInfo.new
                                                    local v612 = pace * 0.12
                                                    local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                                    local easingDirection2 = inValue2 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance12, newTweenInfo(v612, easingStyle2, easingDirection2, 0, false, 0 * pace), propertyTable2):Play()
                                                end

                                                task.delay(pace * 0.42, v591)
                                            end

                                            v382 = 0.54

                                            do
                                                local v615 = function()
                                                    --[[
                                                      line: 1171
                                                      upvalues:
                                                        v389 (copy, index: 1)
                                                        count (ref,  index: 2)
                                                        instance (copy, index: 3)
                                                        tweenService (copy, index: 4)
                                                        pace (ref,  index: 5)
                                                        ceremonyImpact (copy, index: 6)
                                                    ]]
                                                    if v389 == count then
                                                        local propertyTable = {BackgroundTransparency = 1}
                                                        local quad = Enum.EasingStyle.Quad
                                                        local newTweenInfo = TweenInfo.new
                                                        local v619 = pace * 0.35
                                                        local easingStyle = quad or Enum.EasingStyle.Quint
                                                        local tween = tweenService:Create(instance, newTweenInfo(v619, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
                                                        tween:Play()
                                                        ceremonyImpact(0)
                                                    end
                                                end

                                                task.delay(v382 * pace, v615)
                                            end
                                        else
                                            v381 = 0.08

                                            for _, instance37 in {ui4, ui6, ui7} do
                                                instance37.Scale = v402 * 1.28

                                                do
                                                    local propertyTable8 = {Scale = v402}
                                                    local quint = Enum.EasingStyle.Quint
                                                    local out = Enum.EasingDirection.Out
                                                    local newTweenInfo6 = TweenInfo.new
                                                    local v628 = pace * 0.42
                                                    local quint3 = quint or Enum.EasingStyle.Quint
                                                    local out4 = out or Enum.EasingDirection.Out
                                                    tweenService:Create(instance37, newTweenInfo6(v628, quint3, out4, 0, false, (v381
                                                        or 0) * pace), propertyTable8):Play()
                                                end
                                            end

                                            local propertyTable9 = {TextTransparency = 0}
                                            local quad5 = Enum.EasingStyle.Quad
                                            local out = Enum.EasingDirection.Out

                                            do
                                                local newTweenInfo7 = TweenInfo.new
                                                local v635 = pace * 0.22
                                                local easingStyle5 = quad5 or Enum.EasingStyle.Quint
                                                local out5 = out or Enum.EasingDirection.Out
                                                tweenService:Create(instance11, newTweenInfo7(v635, easingStyle5, out5, 0, false, (v381
                                                    or 0) * pace), propertyTable9):Play()

                                                do
                                                    local propertyTable10 = {TextTransparency = 0.55}
                                                    local quad6 = Enum.EasingStyle.Quad
                                                    local out6 = Enum.EasingDirection.Out
                                                    newTweenInfo7 = TweenInfo.new
                                                    local v641 = pace * 0.3
                                                    local easingStyle6 = quad6 or Enum.EasingStyle.Quint
                                                    local out7 = out6 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance12, newTweenInfo7(v641, easingStyle6, out7, 0, false, (v381
                                                        or 0) * pace), propertyTable10):Play()
                                                    v382 = v381 + 0.24

                                                    do
                                                        local v644 = function()
                                                            --[[
                                                              line: 1187
                                                              upvalues:
                                                                v389 (copy, index: 1)
                                                                count (ref,  index: 2)
                                                                ceremonyImpact (copy, index: 3)
                                                                instance18 (copy, index: 4)
                                                                theme (copy, index: 5)
                                                                v376 (copy, index: 6)
                                                                v400 (copy, index: 7)
                                                                v401 (copy, index: 8)
                                                                v442 (copy, index: 9)
                                                                tweenService (copy, index: 10)
                                                                pace (ref,  index: 11)
                                                            ]]
                                                            if v389 ~= count then
                                                                return
                                                            end

                                                            ceremonyImpact(0)
                                                            instance18.ImageColor3 = theme.Lighten(v376, 0.55)
                                                            instance18.Position = UDim2.fromOffset(-v400 * 0.32, (-v401 / 2) + 4)
                                                            instance18.ImageTransparency = v442 and 0.25 or 0.6
                                                            local propertyTable = {Position = UDim2.fromOffset(v400 * 0.32, (-v401 / 2) + 4)}
                                                            local quad = Enum.EasingStyle.Quad
                                                            local inOut = Enum.EasingDirection.InOut
                                                            local newTweenInfo = TweenInfo.new
                                                            local v649 = pace * 0.75
                                                            local easingStyle = quad or Enum.EasingStyle.Quint
                                                            local easingDirection = inOut or Enum.EasingDirection.Out
                                                            tweenService:Create(instance18, newTweenInfo(v649, easingStyle, easingDirection, 0, false, 0 * pace), propertyTable):Play()
                                                            local propertyTable2 = {ImageTransparency = 1}
                                                            local quad2 = Enum.EasingStyle.Quad
                                                            local inValue = Enum.EasingDirection.In
                                                            local newTweenInfo2 = TweenInfo.new
                                                            local v656 = pace * 0.3
                                                            local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                                            local easingDirection2 = inValue or Enum.EasingDirection.Out
                                                            tweenService:Create(instance18, newTweenInfo2(v656, easingStyle2, easingDirection2, 0, false, 0.5 * pace), propertyTable2):Play()
                                                        end

                                                        task.delay(v382 * pace, v644)
                                                    end
                                                end
                                            end
                                        end
                                    end
                                else
                                    do
                                        local v659 = v391 and 1.12 or 1.75
                                        ui4.Scale = v402 * v659
                                        ui6.Scale = v402 * v659
                                        ui7.Scale = v402 * v659
                                        local v660 = v391 and 0.5 or 0.26
                                        local easingStyle7 = if v391 then Enum.EasingStyle.Quint else Enum.EasingStyle.Back
                                        v381 = v391 and 0.1 or 0.08

                                        for _, instance46 in {ui4, ui6, ui7} do
                                            tw(instance46, v660, {Scale = v402}, easingStyle7, Enum.EasingDirection.Out, v381)
                                        end
                                    end

                                    local propertyTable11 = {TextTransparency = 0}
                                    local quad7 = Enum.EasingStyle.Quad
                                    local out = Enum.EasingDirection.Out
                                    local newTweenInfo8 = TweenInfo.new

                                    do
                                        local v668 = pace * 0.12
                                        local easingStyle8 = quad7 or Enum.EasingStyle.Quint
                                        local out8 = out or Enum.EasingDirection.Out
                                        tweenService:Create(instance11, newTweenInfo8(v668, easingStyle8, out8, 0, false, (v381
                                            or 0) * pace), propertyTable11):Play()
                                    end

                                    local propertyTable12 = {TextTransparency = 0.55}
                                    local quad8 = Enum.EasingStyle.Quad
                                    local out9 = Enum.EasingDirection.Out
                                    newTweenInfo8 = TweenInfo.new
                                    local v674 = pace * 0.2
                                    local easingStyle9 = quad8 or Enum.EasingStyle.Quint

                                    do
                                        local out10 = out9 or Enum.EasingDirection.Out
                                        tweenService:Create(instance12, newTweenInfo8(v674, easingStyle9, out10, 0, false, (v381
                                            or 0) * pace), propertyTable12):Play()
                                        local v677 = v391 and 0.3 or 0.2
                                        v382 = v381 + v677

                                        do
                                            local v678 = function()
                                                --[[
                                                  line: 965
                                                  upvalues:
                                                    v389 (copy, index: 1)
                                                    count (ref,  index: 2)
                                                    v391 (copy, index: 3)
                                                    ui4 (copy, index: 4)
                                                    ui6 (copy, index: 5)
                                                    ui7 (copy, index: 6)
                                                    v402 (copy, index: 7)
                                                    tweenService (copy, index: 8)
                                                    pace (ref,  index: 9)
                                                    visible (copy, index: 10)
                                                    parent3 (copy, index: 11)
                                                    random (copy, index: 12)
                                                    runService (copy, index: 13)
                                                    instance9 (copy, index: 14)
                                                    instance10 (copy, index: 15)
                                                    v378 (copy, index: 16)
                                                    burst (copy, index: 17)
                                                    theme (copy, index: 18)
                                                    v376 (copy, index: 19)
                                                    instance5 (copy, index: 20)
                                                    instance4 (copy, index: 21)
                                                    v400 (copy, index: 22)
                                                    v401 (copy, index: 23)
                                                    colors (copy, index: 24)
                                                ]]
                                                if v389 ~= count then
                                                    return
                                                end

                                                if v391 then
                                                    instance4.ImageColor3 = v376:Lerp(colors.Void, 0.4)
                                                    instance4.Size = UDim2.fromOffset(v400 * 0.5, v401 * 1.8)
                                                    instance4.ImageTransparency = 0.6
                                                    local propertyTable = {ImageTransparency = 1}
                                                    local quad = Enum.EasingStyle.Quad
                                                    local newTweenInfo = TweenInfo.new
                                                    local v682 = pace * 1.2
                                                    local easingStyle = quad or Enum.EasingStyle.Quint
                                                    tweenService:Create(instance4, newTweenInfo(v682, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()

                                                    if visible then
                                                        local options = {sparkChance = 0, grav = 520, drag = 1.2, base = 0.35, lifeMult = 1.6}
                                                        burst(10, v376:Lerp(colors.Void, 0.3), 700, 80, 260, options)
                                                    end

                                                    return
                                                end

                                                for _, instance in {ui4, ui6, ui7} do
                                                    instance.Scale = v402 * 1.07
                                                    local propertyTable = {Scale = v402}
                                                    local back = Enum.EasingStyle.Back
                                                    local newTweenInfo = TweenInfo.new
                                                    local v690 = pace * 0.22
                                                    local easingStyle = back or Enum.EasingStyle.Quint
                                                    local tween = tweenService:Create(instance, newTweenInfo(v690, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
                                                    tween:Play()
                                                end

                                                local v693 = visible and 9 or 6
                                                local v694 = count
                                                local v695 = 0.22

                                                task.spawn(
                                                    function()
                                                        --[[
                                                          line: 702
                                                          upvalues:
                                                            v695 (copy, index: 1)
                                                            pace (ref,  index: 2)
                                                            v694 (copy, index: 3)
                                                            count (ref,  index: 4)
                                                            parent3 (copy, index: 5)
                                                            random (copy, index: 6)
                                                            v693 (copy, index: 7)
                                                            runService (copy, index: 8)
                                                        ]]
                                                        local timestamp = os.clock()

                                                        while os.clock() - timestamp < v695 * pace and v694 == count do
                                                            local v697 = 1 - (os.clock() - timestamp) / (v695 * pace)
                                                            parent3.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * v693) * v697, (random:NextNumber(-1, 1) * v693) * v697)
                                                            runService.RenderStepped:Wait()
                                                        end

                                                        parent3.Position = UDim2.new()
                                                    end
                                                )

                                                instance9.TextTransparency = 0.25
                                                instance10.Scale = v402 * 1.02
                                                local propertyTable = {Scale = v402 * 1.28}
                                                local quart = Enum.EasingStyle.Quart
                                                local newTweenInfo = TweenInfo.new
                                                local v701 = pace * 0.55
                                                local easingStyle = quart or Enum.EasingStyle.Quint
                                                tweenService:Create(instance10, newTweenInfo(v701, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                                local propertyTable2 = {TextTransparency = 1}
                                                local quad = Enum.EasingStyle.Quad
                                                local newTweenInfo2 = TweenInfo.new
                                                local v706 = pace * 0.55
                                                local easingStyle2 = quad or Enum.EasingStyle.Quint
                                                tweenService:Create(instance9, newTweenInfo2(v706, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
                                                local x = #v378 * 43 * v402
                                                local v709 = visible and 48 or 34
                                                local color = theme.Lighten(v376, 0.25)
                                                local y = 80 * v402
                                                local speed = visible and 1400 or 1150
                                                burst(v709, color, x, y, speed)
                                                instance5.ImageColor3 = theme.Lighten(v376, 0.3)
                                                instance5.Size = UDim2.fromOffset(120, 120)
                                                instance5.ImageTransparency = 0.25
                                                local propertyTable3 = {ImageTransparency = 1}
                                                local udim2FromOffset = UDim2.fromOffset
                                                local v715 = visible and 1700 or 1200
                                                local v716 = visible and 1700 or 1200
                                                propertyTable3.Size = udim2FromOffset(v715, v716)
                                                local quart2 = Enum.EasingStyle.Quart
                                                local newTweenInfo3 = TweenInfo.new
                                                local v719 = pace * 0.6
                                                local easingStyle3 = quart2 or Enum.EasingStyle.Quint
                                                tweenService:Create(instance5, newTweenInfo3(v719, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()
                                                instance4.ImageColor3 = v376
                                                instance4.Size = UDim2.fromOffset(v400 * 0.45, v401 * 1.6)
                                                instance4.ImageTransparency = 0.35
                                                local propertyTable4 = {ImageTransparency = 1, Size = UDim2.fromOffset(v400 * 0.7, v401 * 2.4)}
                                                local quad2 = Enum.EasingStyle.Quad
                                                local newTweenInfo4 = TweenInfo.new
                                                local v724 = pace * 0.7
                                                local easingStyle4 = quad2 or Enum.EasingStyle.Quint
                                                tweenService:Create(instance4, newTweenInfo4(v724, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable4):Play()
                                            end

                                            task.delay(v382 * pace, v678)
                                        end
                                    end
                                end
                            end

                            if v392 then
                                v383 = v382 + 0.08
                            else
                                local v726 = v391 and 0.55 or 0.34
                                v383 = v381 + v726
                            end

                            do
                                local v727 = v403 ~= "shine" and (v391 and 0.9 or 0.55) or 0.85

                                do
                                    local v728 = function()
                                        --[[
                                          line: 1205
                                          upvalues:
                                            v389 (copy, index: 1)
                                            count (ref,  index: 2)
                                            parent4 (copy, index: 3)
                                            v391 (copy, index: 4)
                                            instance13 (copy, index: 5)
                                            v727 (copy, index: 6)
                                            tweenService (copy, index: 7)
                                            pace (ref,  index: 8)
                                        ]]
                                        if v389 ~= count then
                                            return
                                        end

                                        parent4.MaxVisibleGraphemes = -1
                                        parent4.TextTransparency = v391 and 0.55 or 0
                                        instance13.Offset = Vector2.new(-1, 0)
                                        local propertyTable = {Offset = Vector2.new(1, 0)}
                                        local quad = Enum.EasingStyle.Quad
                                        local inOut = Enum.EasingDirection.InOut
                                        local newTweenInfo = TweenInfo.new
                                        local v733 = v727 * pace
                                        local easingStyle = quad or Enum.EasingStyle.Quint
                                        local easingDirection = inOut or Enum.EasingDirection.Out
                                        tweenService:Create(instance13, newTweenInfo(v733, easingStyle, easingDirection, 0, false, 0 * pace), propertyTable):Play()
                                        local v736 = v727 + 0.05

                                        local v737 = function()
                                            --[[
                                              line: 1213
                                              upvalues:
                                                v389 (copy, index: 1)
                                                count (ref,  index: 2)
                                                parent4 (copy, index: 3)
                                            ]]
                                            if v389 == count then
                                                parent4.TextTransparency = 1
                                            end
                                        end

                                        task.delay(v736 * pace, v737)
                                    end

                                    task.delay(v383 * pace, v728)
                                end
                            end

                            local v738 = -v401 / 2 - 8
                            instance14.AutoLocalize = a375 == nil

                            if a375 then
                                text2 = if v390 then a23.Loc.T("GUN GAME CHAMPION") else a23.Loc.T(string.upper((tostring(a375.winnerName
                                    or "?"))) .. " WINS")
                            elseif visible then
                                text2 = v390 and "MATCH WON" or v391 and "MATCH LOST" or "MATCH DRAWN"
                            elseif v392 then
                                text2 = v390 and "ROUND WON" or "ROUND LOST"
                            else
                                text2 = string.format("ROUND %d", a372 or 1)
                            end

                            instance14.Text = text2
                            instance14.TextColor3 = if v390 then theme.Lighten(v376, 0.45) else colors.TextDim
                            instance14.Position = UDim2.fromOffset(0, v738 + 14)
                            instance14.TextTransparency = 1
                            instance14.Visible = v393 == nil and (visible or not compact)
                            local propertyTable13 = {TextTransparency = 0, Position = UDim2.fromOffset(0, v738)}
                            local quint = Enum.EasingStyle.Quint
                            local out = Enum.EasingDirection.Out
                            local v742 = v381 + 0.3

                            do
                                local newTweenInfo9 = TweenInfo.new
                                local v744 = pace * 0.3
                                local quint4 = quint or Enum.EasingStyle.Quint
                                local out11 = out or Enum.EasingDirection.Out
                                tweenService:Create(instance14, newTweenInfo9(v744, quint4, out11, 0, false, (v742 or 0) * pace), propertyTable13):Play()
                                instance15.Transparency = 1

                                do
                                    local propertyTable14 = {Transparency = 0.5}
                                    local quint5 = Enum.EasingStyle.Quint
                                    local out12 = Enum.EasingDirection.Out
                                    local v750 = v381 + 0.3
                                    newTweenInfo9 = TweenInfo.new
                                    local v751 = pace * 0.3
                                    local quint6 = quint5 or Enum.EasingStyle.Quint
                                    local out13 = out12 or Enum.EasingDirection.Out
                                    tweenService:Create(instance15, newTweenInfo9(v751, quint6, out13, 0, false, (v750
                                        or 0) * pace), propertyTable14):Play()
                                end
                            end

                            local v754 = v401 / 2
                            local v755 = compact and 8 or 10

                            do
                                local v756 = v754 + v755

                                if v392 and options then
                                    do
                                        do
                                            local v757
                                            local v758 = options

                                            do
                                                local v759 = v382 + 0.12
                                                local named = v392.named

                                                if named then
                                                    do
                                                        v757 = {}
                                                        local v761 = if v758.id then state.FindMember(v758.id) else nil
                                                        v757[1] = v761
                                                            or {userId = false, id = options.id or "", name = options.name
                                                                or ""}
                                                    end
                                                else
                                                    local team = v758.team

                                                    local v763 = state.Match
                                                    v763 = v763 and v763.teams and v763.teams[team]
                                                    v757 = v763 and v763.members or {}
                                                end

                                                local v764
                                                local alpha3
                                                local backgroundTransparency
                                                local transparency

                                                for v768, v769 in v116 do
                                                    do
                                                        local v770 = v757[v768]
                                                        v769.holder.Visible = v770 ~= nil
                                                        v769.scale.Scale = 0

                                                        if v770 then
                                                            v769.stroke.Color = if v391 then v376:Lerp(colors.Void, 0.2) else v376

                                                            local v771 = v759 + (v768 - 1) * 0.06
                                                            local scale = v769.scale
                                                            local propertyTable15 = {Scale = 1}
                                                            local back = Enum.EasingStyle.Back
                                                            local out14 = Enum.EasingDirection.Out
                                                            local newTweenInfo10 = TweenInfo.new
                                                            local v777 = pace * 0.4
                                                            local easingStyle10 = back or Enum.EasingStyle.Quint
                                                            local out15 = out14 or Enum.EasingDirection.Out
                                                            tweenService:Create(scale, newTweenInfo10(v777, easingStyle10, out15, 0, false, (v771
                                                                or 0) * pace), propertyTable15):Play()

                                                            do
                                                                local img = v769.img
                                                                local color3 = if v391 then Color3.fromRGB(200, 200, 200) else Color3.new(1, 1, 1)
                                                                portraitWhenGrown(img, v770, color3, v771 + 0.42, v389)
                                                            end
                                                        end
                                                    end
                                                end

                                                instance21.Visible = named

                                                if named then
                                                    v764 = options.name

                                                    if not v764 then
                                                        local name = v757[1] and v757[1].name or ""
                                                        v764 = tostring(name)
                                                    end
                                                else
                                                    v764 = ""
                                                end

                                                instance21.Text = v764
                                                instance21.TextTransparency = 1
                                                instance22.Transparency = 1
                                                local propertyTable16 = {TextTransparency = 0}
                                                local quad9 = Enum.EasingStyle.Quad
                                                local out16 = Enum.EasingDirection.Out
                                                local v786 = v759 + 0.06
                                                local newTweenInfo11 = TweenInfo.new

                                                do
                                                    local v788 = pace * 0.3
                                                    local easingStyle11 = quad9 or Enum.EasingStyle.Quint
                                                    local out17 = out16 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance21, newTweenInfo11(v788, easingStyle11, out17, 0, false, (v786
                                                        or 0) * pace), propertyTable16):Play()
                                                end

                                                do
                                                    local propertyTable17 = {Transparency = 0.35}
                                                    local quad10 = Enum.EasingStyle.Quad
                                                    local out18 = Enum.EasingDirection.Out
                                                    local v794 = v759 + 0.06
                                                    newTweenInfo11 = TweenInfo.new
                                                    local v795 = pace * 0.3
                                                    local easingStyle12 = quad10 or Enum.EasingStyle.Quint
                                                    local out19 = out18 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance22, newTweenInfo11(v795, easingStyle12, out19, 0, false, (v794
                                                        or 0) * pace), propertyTable17):Play()
                                                    instance23.Visible = options.kind == "clutch"
                                                        and 2 <= options.vs
                                                end

                                                instance24.Text = "1v" .. tostring(options.vs)

                                                do
                                                    local void3 = colors.Void

                                                    if v391 then
                                                        alpha3 = 0.45
                                                    else
                                                        alpha3 = 0.15
                                                    end

                                                    instance23.BackgroundColor3 = v376:Lerp(void3, alpha3)
                                                    instance23.BackgroundTransparency = 1
                                                    instance24.TextTransparency = 1
                                                    instance25.Scale = 0.6
                                                end

                                                do
                                                    local propertyTable18 = {BackgroundTransparency = 0.05}
                                                    local quad11 = Enum.EasingStyle.Quad
                                                    local out20 = Enum.EasingDirection.Out
                                                    local v802 = v759 + 0.18
                                                    newTweenInfo11 = TweenInfo.new
                                                    local v803 = pace * 0.22
                                                    local easingStyle13 = quad11 or Enum.EasingStyle.Quint
                                                    local out21 = out20 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance23, newTweenInfo11(v803, easingStyle13, out21, 0, false, (v802
                                                        or 0) * pace), propertyTable18):Play()
                                                end

                                                do
                                                    local propertyTable19 = {TextTransparency = 0}
                                                    local quad12 = Enum.EasingStyle.Quad
                                                    local out22 = Enum.EasingDirection.Out
                                                    local v809 = v759 + 0.18
                                                    newTweenInfo11 = TweenInfo.new
                                                    local v810 = pace * 0.22
                                                    local easingStyle14 = quad12 or Enum.EasingStyle.Quint
                                                    local out23 = out22 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance24, newTweenInfo11(v810, easingStyle14, out23, 0, false, (v809
                                                        or 0) * pace), propertyTable19):Play()
                                                end

                                                do
                                                    local v813 = {Scale = 1}
                                                    local back = Enum.EasingStyle.Back
                                                    local out24 = Enum.EasingDirection.Out
                                                    local v816 = v759 + 0.18
                                                    newTweenInfo11 = TweenInfo.new
                                                    local v817 = pace * 0.35
                                                    local easingStyle15 = back or Enum.EasingStyle.Quint
                                                    local out25 = out24 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance25, newTweenInfo11(v817, easingStyle15, out25, 0, false, (v816
                                                        or 0) * pace), v813):Play()
                                                    v813 = UDim.new
                                                    local v820 = named and 24 or 6
                                                    v107.PaddingRight = v813(0, v820)
                                                    v107.PaddingLeft = UDim.new(0, 6)
                                                    instance19.BackgroundTransparency = 1
                                                    instance20.Color = v376
                                                    instance20.Transparency = 1
                                                end

                                                local propertyTable20 = {}

                                                if v391 then
                                                    backgroundTransparency = 0.3
                                                else
                                                    backgroundTransparency = 0.35
                                                end

                                                propertyTable20.BackgroundTransparency = backgroundTransparency
                                                local quad13 = Enum.EasingStyle.Quad
                                                local out26 = Enum.EasingDirection.Out

                                                do
                                                    local newTweenInfo12 = TweenInfo.new
                                                    local v825 = pace * 0.3
                                                    local easingStyle16 = quad13 or Enum.EasingStyle.Quint
                                                    local out27 = out26 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance19, newTweenInfo12(v825, easingStyle16, out27, 0, false, (v759
                                                        or 0) * pace), propertyTable20):Play()

                                                    do
                                                        local propertyTable21 = {}

                                                        if v391 then
                                                            transparency = 0.75
                                                        else
                                                            transparency = 0.55
                                                        end

                                                        propertyTable21.Transparency = transparency
                                                        local quad14 = Enum.EasingStyle.Quad
                                                        local out28 = Enum.EasingDirection.Out
                                                        newTweenInfo12 = TweenInfo.new

                                                        do
                                                            local v831 = pace * 0.3
                                                            local easingStyle17 = quad14 or Enum.EasingStyle.Quint
                                                            local out29 = out28 or Enum.EasingDirection.Out
                                                            tweenService:Create(instance20, newTweenInfo12(v831, easingStyle17, out29, 0, false, (v759
                                                                or 0) * pace), propertyTable21):Play()
                                                            instance19.Position = UDim2.fromOffset(0, v756 + 14)
                                                            instance19.Visible = true
                                                        end
                                                    end

                                                    do
                                                        local propertyTable22 = {Position = UDim2.fromOffset(0, v756)}
                                                        local quint7 = Enum.EasingStyle.Quint
                                                        local out30 = Enum.EasingDirection.Out
                                                        newTweenInfo12 = TweenInfo.new
                                                        local v837 = pace * 0.4
                                                        local quint8 = quint7 or Enum.EasingStyle.Quint
                                                        local out31 = out30 or Enum.EasingDirection.Out
                                                        tweenService:Create(instance19, newTweenInfo12(v837, quint8, out31, 0, false, (v759
                                                            or 0) * pace), propertyTable22):Play()
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end

                                instance16.Visible = not (v392 and compact) and (a375 == nil)

                                if v392 then
                                    v385 = v756 + 60 + 8
                                else
                                    local v840 = v401 / 2
                                    local v841 = compact and not visible and 0 or 6
                                    v385 = v840 + v841
                                end
                            end

                            local v842 = if v392 then v382 + 0.24 else v381 + 0.38
                            ui8.Scale = visible and 1.3 or 1
                            instance16.Position = UDim2.fromOffset(0, v385 + 16)

                            do
                                local ally = colors.Ally
                                instance40.Text = tostring(a370)
                                instance40.Position = UDim2.new()
                                instance40.TextColor3 = ally
                            end

                            instance40.TextTransparency = 0
                            instance41.Visible = false

                            do
                                local enemy = colors.Enemy
                                instance43.Text = tostring(a371)
                                instance43.Position = UDim2.new()
                                instance43.TextColor3 = enemy
                            end

                            instance43.TextTransparency = 0
                            instance44.Visible = false

                            for _, instance38 in {instance40, instance43} do
                                instance38.TextTransparency = 1

                                do
                                    local propertyTable23 = {TextTransparency = 0}
                                    local quad15 = Enum.EasingStyle.Quad
                                    local out32 = Enum.EasingDirection.Out
                                    local newTweenInfo13 = TweenInfo.new
                                    local v851 = pace * 0.3
                                    local easingStyle18 = quad15 or Enum.EasingStyle.Quint
                                    local out33 = out32 or Enum.EasingDirection.Out
                                    tweenService:Create(instance38, newTweenInfo13(v851, easingStyle18, out33, 0, false, (v842
                                        or 0) * pace), propertyTable23):Play()
                                end
                            end

                            instance17.BackgroundTransparency = 1

                            do
                                local propertyTable24 = {BackgroundTransparency = 0.2}
                                local quad16 = Enum.EasingStyle.Quad
                                local out34 = Enum.EasingDirection.Out
                                local newTweenInfo14 = TweenInfo.new
                                local v858 = pace * 0.3
                                local easingStyle19 = quad16 or Enum.EasingStyle.Quint
                                local out35 = out34 or Enum.EasingDirection.Out
                                tweenService:Create(instance17, newTweenInfo14(v858, easingStyle19, out35, 0, false, (v842
                                    or 0) * pace), propertyTable24):Play()
                            end

                            local propertyTable25 = {Position = UDim2.fromOffset(0, v385)}

                            do
                                local v862 = Enum.EasingStyle.Quint
                                local out36 = Enum.EasingDirection.Out
                                local newTweenInfo15 = TweenInfo.new
                                local v865 = pace * 0.34
                                local v866 = v862 or Enum.EasingStyle.Quint

                                do
                                    local out37 = out36 or Enum.EasingDirection.Out
                                    tweenService:Create(instance16, newTweenInfo15(v865, v866, out37, 0, false, (v842
                                        or 0) * pace), propertyTable25):Play()

                                    do
                                        local v868 = v842 + 0.24

                                        local v869 = function()
                                            --[[
                                              line: 1303
                                              upvalues:
                                                v389 (copy, index: 1)
                                                count (ref,  index: 2)
                                                a368 (copy, index: 3)
                                                a370 (copy, index: 4)
                                                rollDigit (copy, index: 5)
                                                v89 (copy, index: 6)
                                                instance40 (copy, index: 7)
                                                instance41 (copy, index: 8)
                                                instance42 (copy, index: 9)
                                                colors (copy, index: 10)
                                                a369 (copy, index: 11)
                                                a371 (copy, index: 12)
                                                v93 (copy, index: 13)
                                                instance43 (copy, index: 14)
                                                instance44 (copy, index: 15)
                                                instance45 (copy, index: 16)
                                            ]]
                                            if v389 ~= count then
                                                return
                                            end

                                            if a368 ~= a370 then
                                                rollDigit(v89, instance40, instance41, instance42, a368, colors.Ally)
                                            end

                                            if a369 ~= a371 then
                                                rollDigit(v93, instance43, instance44, instance45, a369, colors.Enemy)
                                            end
                                        end

                                        task.delay(v868 * pace, v869)
                                    end

                                    parent5.Visible = visible

                                    if visible then
                                        do
                                            local v870
                                            parent5.Position = UDim2.fromOffset(0, v385 + 116)

                                            do
                                                local v871 = state.Match
                                                v871 = v871 and v871.teams and v871.teams[state.MyTeam()]

                                                if a375 then
                                                    v870 = a375.podium
                                                else
                                                    v870 = v871 and v871.members or {}
                                                end
                                            end

                                            do
                                                local v872 = math.min(#v870, #v99)

                                                for v873, v874 in v99 do
                                                    do
                                                        local v875 = v870[v873]
                                                        v874.frame.Visible = v875 ~= nil

                                                        if v875 then
                                                            local v876

                                                            do
                                                                local v877
                                                                v874.name.Text = tostring((v875.name or "?"))

                                                                do
                                                                    local name = v874.name

                                                                    if v875.id == state.MyId() then
                                                                        v876 = theme.Lighten(colors.Accent, 0.2)
                                                                    else
                                                                        v876 = colors.Text
                                                                    end

                                                                    name.TextColor3 = v876
                                                                end

                                                                do
                                                                    local stroke = v874.stroke

                                                                    if a375 then
                                                                        if v875.id == state.MyId() then
                                                                            v877 = colors.Ally
                                                                        else
                                                                            v877 = if v875.id == a373 then colors.Gold else colors.Enemy
                                                                        end
                                                                    else
                                                                        v877 = if v391 then colors.TextMuted else v376
                                                                    end

                                                                    stroke.Color = v877
                                                                end
                                                            end

                                                            v874.star.Visible = a373 ~= nil
                                                                and v875.id == a373
                                                                and (not v391 or a375 ~= nil)
                                                            local position = UDim2.new(0.5, (v873 - ((v872 + 1) / 2)) * 150, 0, 0)
                                                            v874.frame.Position = position + UDim2.fromOffset(0, 60)
                                                            ui.GetScaleObj(v874.frame).Scale = 0
                                                            local frame = v874.frame
                                                            local propertyTable26 = {Position = position}
                                                            local back = Enum.EasingStyle.Back
                                                            local out38 = Enum.EasingDirection.Out
                                                            local v885 = v381 + 0.75 + v873 * 0.09

                                                            do
                                                                local newTweenInfo16 = TweenInfo.new
                                                                local v887 = pace * 0.5
                                                                local _ = back or Enum.EasingStyle.Quint
                                                                local out39 = out38 or Enum.EasingDirection.Out

                                                                do
                                                                    local v890
                                                                    tweenService:Create(frame, newTweenInfo16(v887, v890, out39, 0, false, (v885
                                                                        or 0) * pace), propertyTable26):Play()
                                                                end

                                                                do
                                                                    local instance39 = ui.GetScaleObj(v874.frame)
                                                                    local propertyTable27 = {Scale = 1}
                                                                    local back2 = Enum.EasingStyle.Back
                                                                    local out40 = Enum.EasingDirection.Out
                                                                    local v895 = v381 + 0.75 + v873 * 0.09
                                                                    newTweenInfo16 = TweenInfo.new
                                                                    local v896 = pace * 0.5
                                                                    local _ = back2 or Enum.EasingStyle.Quint
                                                                    out39 = out40 or Enum.EasingDirection.Out

                                                                    do
                                                                        local v898
                                                                        tweenService:Create(instance39, newTweenInfo16(v896, v898, out39, 0, false, (v895
                                                                            or 0) * pace), propertyTable27):Play()
                                                                    end
                                                                end
                                                            end

                                                            local img = v874.img
                                                            local color3 = if v391 then Color3.fromRGB(170, 170, 170) else Color3.new(1, 1, 1)
                                                            portraitWhenGrown(img, v875, color3, (v381 + 0.75 + (v873 * 0.09)) + 0.52, v389)
                                                        end
                                                    end
                                                end
                                            end
                                        end

                                        if v390 then
                                            do
                                                local v901 = function()
                                                    --[[
                                                      line: 1342
                                                      upvalues:
                                                        v389 (copy, index: 1)
                                                        count (ref,  index: 2)
                                                        burst (copy, index: 3)
                                                        colors (copy, index: 4)
                                                    ]]
                                                    if v389 == count then
                                                        burst(22, colors.Gold, 900, 120, 700, {sparkChance = 0.3, grav = 620, drag = 1.6, lifeMult = 1.5})
                                                    end
                                                end

                                                task.delay(pace * 1.05, v901)
                                            end
                                        end
                                    end
                                end

                                if v393 and options then
                                    do
                                        do
                                            local v902 = options
                                            local v903 = -v401 / 2 - 6
                                            instance28.Text = v393.text
                                            local newColorSequence = ColorSequence.new
                                            local text = colors.Text
                                            local lighten = theme.Lighten
                                            local v907 = v390 and 0.5 or 0.7
                                            ui13.Color = newColorSequence(text, lighten(v376, v907))
                                            instance28.TextTransparency = 1
                                            instance29.Transparency = 1

                                            do
                                                local propertyTable28 = {TextTransparency = 0}
                                                local quad17 = Enum.EasingStyle.Quad
                                                local out41 = Enum.EasingDirection.Out
                                                local newTweenInfo17 = TweenInfo.new
                                                local v912 = pace * 0.25
                                                local easingStyle20 = quad17 or Enum.EasingStyle.Quint
                                                local out42 = out41 or Enum.EasingDirection.Out
                                                tweenService:Create(instance28, newTweenInfo17(v912, easingStyle20, out42, 0, false, 0.7 * pace), propertyTable28):Play()
                                            end

                                            do
                                                local propertyTable29 = {Transparency = 0.4}
                                                local quad18 = Enum.EasingStyle.Quad
                                                local out43 = Enum.EasingDirection.Out
                                                newTweenInfo15 = TweenInfo.new
                                                local v918 = pace * 0.25
                                                local easingStyle21 = quad18 or Enum.EasingStyle.Quint
                                                local out44 = out43 or Enum.EasingDirection.Out
                                                tweenService:Create(instance29, newTweenInfo15(v918, easingStyle21, out44, 0, false, 0.7 * pace), propertyTable29):Play()
                                            end

                                            do
                                                local named = v393.named
                                                instance30.Visible = named
                                                v143.holder.Visible = named
                                                instance31.Visible = named
                                                local v922 = named
                                                if v922 then
                                                    local v923 = false
                                                    v922 = if v902.kind == "clutch" then 2 <= v902.vs else v923
                                                end

                                                instance33.Visible = v922

                                                if named then
                                                    instance30.BackgroundColor3 = v376
                                                    instance30.BackgroundTransparency = 1
                                                    local propertyTable30 = {BackgroundTransparency = 0.15}
                                                    local quad19 = Enum.EasingStyle.Quad
                                                    local out45 = Enum.EasingDirection.Out
                                                    local newTweenInfo18 = TweenInfo.new
                                                    local v928 = pace * 0.25
                                                    local easingStyle22 = quad19 or Enum.EasingStyle.Quint
                                                    local out46 = out45 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance30, newTweenInfo18(v928, easingStyle22, out46, 0, false, 0.7799999999999999 * pace), propertyTable30):Play()
                                                    local v931 = if v902.id then state.FindMember(v902.id) else nil
                                                    local v932 = v931
                                                        or {userId = false, id = v902.id or "", name = v902.name
                                                            or ""}
                                                    v143.stroke.Color = if v391 then v376:Lerp(colors.Void, 0.2) else v376
                                                    v143.scale.Scale = 0
                                                    local scale = v143.scale
                                                    local propertyTable31 = {Scale = 1}
                                                    local back = Enum.EasingStyle.Back
                                                    local out47 = Enum.EasingDirection.Out

                                                    local newTweenInfo19 = TweenInfo.new
                                                    local v938 = pace * 0.4
                                                    local easingStyle23 = back or Enum.EasingStyle.Quint
                                                    local out48 = out47 or Enum.EasingDirection.Out
                                                    tweenService:Create(scale, newTweenInfo19(v938, easingStyle23, out48, 0, false, 0.7999999999999999 * pace), propertyTable31):Play()

                                                    do
                                                        local img = v143.img
                                                        local color3 = if v391 then Color3.fromRGB(200, 200, 200) else Color3.new(1, 1, 1)

                                                        do
                                                            local alpha4
                                                            portraitWhenGrown(img, v932, color3, 1.22, v389)

                                                            do
                                                                local v944 = v902.name
                                                                    or tostring((v932.name or ""))
                                                                instance31.Text = v944
                                                                instance31.TextTransparency = 1
                                                                instance32.Transparency = 1
                                                            end

                                                            do
                                                                local propertyTable32 = {TextTransparency = 0}
                                                                local quad20 = Enum.EasingStyle.Quad
                                                                local out49 = Enum.EasingDirection.Out
                                                                newTweenInfo19 = TweenInfo.new
                                                                local v948 = pace * 0.3
                                                                local easingStyle24 = quad20 or Enum.EasingStyle.Quint
                                                                local out50 = out49 or Enum.EasingDirection.Out
                                                                tweenService:Create(instance31, newTweenInfo19(v948, easingStyle24, out50, 0, false, 0.84 * pace), propertyTable32):Play()
                                                            end

                                                            do
                                                                local propertyTable33 = {Transparency = 0.35}
                                                                local quad21 = Enum.EasingStyle.Quad
                                                                local out51 = Enum.EasingDirection.Out
                                                                newTweenInfo19 = TweenInfo.new
                                                                local v954 = pace * 0.3
                                                                local easingStyle25 = quad21 or Enum.EasingStyle.Quint
                                                                local out52 = out51 or Enum.EasingDirection.Out
                                                                tweenService:Create(instance32, newTweenInfo19(v954, easingStyle25, out52, 0, false, 0.84 * pace), propertyTable33):Play()
                                                                instance34.Text = "1v" .. tostring(v902.vs)
                                                            end

                                                            do
                                                                local void4 = colors.Void

                                                                if v391 then
                                                                    alpha4 = 0.45
                                                                else
                                                                    alpha4 = 0.15
                                                                end

                                                                instance33.BackgroundColor3 = v376:Lerp(void4, alpha4)
                                                                instance33.BackgroundTransparency = 1
                                                                instance34.TextTransparency = 1
                                                                instance35.Scale = 0.6
                                                            end
                                                        end

                                                        do
                                                            local propertyTable34 = {BackgroundTransparency = 0.05}
                                                            local quad22 = Enum.EasingStyle.Quad
                                                            local out53 = Enum.EasingDirection.Out
                                                            newTweenInfo19 = TweenInfo.new
                                                            local v961 = pace * 0.22
                                                            local easingStyle26 = quad22 or Enum.EasingStyle.Quint
                                                            local out54 = out53 or Enum.EasingDirection.Out
                                                            tweenService:Create(instance33, newTweenInfo19(v961, easingStyle26, out54, 0, false, 0.8999999999999999 * pace), propertyTable34):Play()
                                                        end

                                                        do
                                                            local propertyTable35 = {TextTransparency = 0}
                                                            local quad23 = Enum.EasingStyle.Quad
                                                            local out55 = Enum.EasingDirection.Out
                                                            newTweenInfo19 = TweenInfo.new
                                                            local v967 = pace * 0.22
                                                            local easingStyle27 = quad23 or Enum.EasingStyle.Quint
                                                            local out56 = out55 or Enum.EasingDirection.Out
                                                            tweenService:Create(instance34, newTweenInfo19(v967, easingStyle27, out56, 0, false, 0.8999999999999999 * pace), propertyTable35):Play()
                                                        end

                                                        do
                                                            local propertyTable36 = {Scale = 1}
                                                            local back3 = Enum.EasingStyle.Back
                                                            local out57 = Enum.EasingDirection.Out
                                                            local newTweenInfo20 = TweenInfo.new
                                                            local v974 = pace * 0.35
                                                            local easingStyle28 = back3 or Enum.EasingStyle.Quint

                                                            do
                                                                local out58 = out57 or Enum.EasingDirection.Out
                                                                tweenService:Create(instance35, newTweenInfo20(v974, easingStyle28, out58, 0, false, 0.8999999999999999 * pace), propertyTable36):Play()
                                                            end
                                                        end
                                                    end
                                                end

                                                instance27.Position = UDim2.fromOffset(0, v903 + 16)
                                                instance27.Visible = true
                                                v922 = {Position = UDim2.fromOffset(0, v903)}
                                                local quint9 = Enum.EasingStyle.Quint
                                                local out59 = Enum.EasingDirection.Out

                                                do
                                                    local newTweenInfo21 = TweenInfo.new
                                                    local v980 = pace * 0.4
                                                    local quint10 = quint9 or Enum.EasingStyle.Quint

                                                    do
                                                        local out60 = out59

                                                        if out60 then
                                                            v862 = v922
                                                        else
                                                            out60 = Enum.EasingDirection.Out
                                                            v862 = v922
                                                        end

                                                        tweenService:Create(instance27, newTweenInfo21(v980, quint10, out60, 0, false, 0.7 * pace), v862):Play()

                                                        do
                                                            local v983 = function()
                                                                --[[
                                                                  line: 1392
                                                                  upvalues:
                                                                    v389 (copy, index: 1)
                                                                    count (ref,  index: 2)
                                                                    instance27 (copy, index: 3)
                                                                    ui12 (copy, index: 4)
                                                                    instance26 (copy, index: 5)
                                                                    startValue (copy, index: 6)
                                                                    v376 (copy, index: 7)
                                                                    v903 (copy, index: 8)
                                                                    v391 (copy, index: 9)
                                                                    tweenService (copy, index: 10)
                                                                    pace (ref,  index: 11)
                                                                    v393 (copy, index: 12)
                                                                    named (copy, index: 13)
                                                                    burst (copy, index: 14)
                                                                    colors (copy, index: 15)
                                                                    theme (copy, index: 16)
                                                                    v902 (copy, index: 17)
                                                                    volume (copy, index: 18)
                                                                    result (ref,  index: 19)
                                                                ]]
                                                                local imageTransparency
                                                                local v985

                                                                if v389 ~= count then
                                                                    return
                                                                end

                                                                local v986 = instance27.AbsoluteSize.X / 900
                                                                local v987 = not (0 < v986) and 420
                                                                    or ui12.AbsoluteContentSize.X / v986
                                                                instance26.ImageColor3 = startValue:Lerp(v376, 0.25)
                                                                instance26.Position = UDim2.fromOffset(0, v903 - 42)
                                                                instance26.Size = UDim2.fromOffset(v987 * 0.5, 92)
                                                                instance26.ImageTransparency = 1
                                                                local propertyTable = {Size = UDim2.fromOffset(v987 + 260, 92)}

                                                                if v391 then
                                                                    imageTransparency = 0.3
                                                                    imageTransparency = v393
                                                                else
                                                                    imageTransparency = 0.15
                                                                    imageTransparency = v393
                                                                end

                                                                propertyTable.ImageTransparency = imageTransparency
                                                                tweenService:Create(instance26, TweenInfo.new(pace * 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                                                local v989 = imageTransparency.width * 0.58
                                                                local v990 = named and 260 or 0
                                                                local x = v989 + v990
                                                                local v992 = v391 and 6 or 16
                                                                local v993 = if v391 then v376:Lerp(colors.Void, 0.3) else theme.Lighten(v376, 0.3)

                                                                if v391 then
                                                                    v985 = 360
                                                                    v985 = v902
                                                                else
                                                                    v985 = 800
                                                                    v985 = v902
                                                                end

                                                                burst(v992, v993, x, 50, v985, {sparkChance = 0.7})
                                                                local kind = v985.kind
                                                                local volume2 = volume * 0.75

                                                                if kind ~= "ace" and kind ~= "teamace" then
                                                                    if kind ~= "clutch" then
                                                                        local v996 = {volume = volume2}

                                                                        if result then
                                                                            pcall(result.Play, "UI/Card_Reveal", nil, v996)
                                                                        end
                                                                    else
                                                                        local v997 = {volume = volume2 * 0.8}

                                                                        if result then
                                                                            pcall(result.Play, "Match/Final_Round", nil, v997)
                                                                        end
                                                                    end
                                                                else
                                                                    local v998 = {volume = volume2}

                                                                    if result then
                                                                        pcall(result.Play, "Kill_Triple", nil, v998)
                                                                    end
                                                                end
                                                            end

                                                            task.delay(pace * 0.7, v983)
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end

                            if visible then
                                v386 = 3.35
                            elseif v392 then
                                v386 = v391 and 2.95 or 2.85
                            else
                                v386 = v391 and 2.05 or 1.95
                            end

                            do
                                local v999 = function()
                                    --[[
                                      line: 1421
                                      upvalues:
                                        v389 (copy, index: 1)
                                        count (ref,  index: 2)
                                        instance6 (copy, index: 3)
                                        v400 (copy, index: 4)
                                        v401 (copy, index: 5)
                                        tweenService (copy, index: 6)
                                        pace (ref,  index: 7)
                                        instance8 (copy, index: 8)
                                        instance7 (copy, index: 9)
                                        instance11 (copy, index: 10)
                                        instance12 (copy, index: 11)
                                        instance14 (copy, index: 12)
                                        instance15 (copy, index: 13)
                                        instance40 (copy, index: 14)
                                        instance43 (copy, index: 15)
                                        instance17 (copy, index: 16)
                                        v392 (copy, index: 17)
                                        instance19 (copy, index: 18)
                                        v393 (copy, index: 19)
                                        ceremonyFade (copy, index: 20)
                                        visible (copy, index: 21)
                                        v99 (copy, index: 22)
                                        ui (copy, index: 23)
                                        instance (copy, index: 24)
                                        instance3 (copy, index: 25)
                                        screenFxOut (copy, index: 26)
                                        active (ref,  index: 27)
                                        v191 (ref,  index: 28)
                                        a23 (copy, index: 29)
                                        v150 (copy, index: 30)
                                        instance27 (copy, index: 31)
                                        instance18 (copy, index: 32)
                                        instance26 (copy, index: 33)
                                        parent4 (copy, index: 34)
                                        instance9 (copy, index: 35)
                                        parent (copy, index: 36)
                                        ui15 (ref,  index: 37)
                                        ui16 (ref,  index: 38)
                                    ]]
                                    if v389 ~= count then
                                        return
                                    end

                                    instance6.AnchorPoint = Vector2.new(1, 0.5)
                                    instance6.Position = UDim2.fromOffset(v400 / 2, 0)
                                    local propertyTable = {ImageTransparency = 0.6, Size = UDim2.fromOffset(0, v401)}
                                    local quint = Enum.EasingStyle.Quint
                                    local inValue = Enum.EasingDirection.In
                                    local newTweenInfo = TweenInfo.new
                                    local v1004 = pace * 0.28
                                    local quint2 = quint or Enum.EasingStyle.Quint
                                    local easingDirection = inValue or Enum.EasingDirection.Out
                                    tweenService:Create(instance6, newTweenInfo(v1004, quint2, easingDirection, 0, false, 0 * pace), propertyTable):Play()
                                    local propertyTable2 = {BackgroundTransparency = 1}
                                    local quad = Enum.EasingStyle.Quad
                                    local newTweenInfo2 = TweenInfo.new
                                    local v1010 = pace * 0.2
                                    local easingStyle = quad or Enum.EasingStyle.Quint
                                    tweenService:Create(instance8, newTweenInfo2(v1010, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
                                    local propertyTable3 = {ImageTransparency = 1, Size = UDim2.fromOffset(v400 * 1.3, v401 * 1.2)}
                                    local quad2 = Enum.EasingStyle.Quad
                                    local newTweenInfo3 = TweenInfo.new
                                    local v1015 = pace * 0.3
                                    local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                    tweenService:Create(instance7, newTweenInfo3(v1015, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()

                                    for _, instance2 in {instance11, instance12} do
                                        local propertyTable4 = {TextTransparency = 1, Position = instance2.Position - UDim2.fromOffset(0, 18)}
                                        local quint3 = Enum.EasingStyle.Quint
                                        local inValue2 = Enum.EasingDirection.In
                                        local newTweenInfo4 = TweenInfo.new
                                        local v1023 = pace * 0.24
                                        local quint4 = quint3 or Enum.EasingStyle.Quint
                                        local easingDirection2 = inValue2 or Enum.EasingDirection.Out
                                        tweenService:Create(instance2, newTweenInfo4(v1023, quint4, easingDirection2, 0, false, 0 * pace), propertyTable4):Play()
                                    end

                                    local propertyTable5 = {TextTransparency = 1}
                                    local quad3 = Enum.EasingStyle.Quad
                                    local newTweenInfo5 = TweenInfo.new
                                    local v1029 = pace * 0.2
                                    local easingStyle3 = quad3 or Enum.EasingStyle.Quint
                                    tweenService:Create(instance14, newTweenInfo5(v1029, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable5):Play()
                                    local propertyTable6 = {Transparency = 1}
                                    local quad4 = Enum.EasingStyle.Quad
                                    local newTweenInfo6 = TweenInfo.new
                                    local v1034 = pace * 0.2
                                    local easingStyle4 = quad4 or Enum.EasingStyle.Quint
                                    tweenService:Create(instance15, newTweenInfo6(v1034, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable6):Play()

                                    for _, instance4 in {instance40, instance43} do
                                        local easingStyle5
                                        local propertyTable7 = {TextTransparency = 1}
                                        local quad5 = Enum.EasingStyle.Quad
                                        local newTweenInfo7 = TweenInfo.new
                                        local v1042 = pace * 0.2
                                        easingStyle5 = if const quad6 = quad5 then quad6 else Enum.EasingStyle.Quint
                                        tweenService:Create(instance4, newTweenInfo7(v1042, easingStyle5, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable7):Play()
                                    end

                                    local propertyTable8 = {BackgroundTransparency = 1}
                                    local quad7 = Enum.EasingStyle.Quad
                                    local newTweenInfo8 = TweenInfo.new
                                    local v1047 = pace * 0.2
                                    local easingStyle6 = quad7 or Enum.EasingStyle.Quint
                                    tweenService:Create(instance17, newTweenInfo8(v1047, easingStyle6, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable8):Play()

                                    if v392 then
                                        local propertyTable9 = {Position = instance19.Position + UDim2.fromOffset(0, -10)}
                                        local quint5 = Enum.EasingStyle.Quint
                                        local inValue3 = Enum.EasingDirection.In
                                        v1047 = TweenInfo.new
                                        local v1052 = pace * 0.25
                                        local quint6 = quint5 or Enum.EasingStyle.Quint
                                        local easingDirection3 = inValue3 or Enum.EasingDirection.Out
                                        tweenService:Create(instance19, v1047(v1052, quint6, easingDirection3, 0, false, 0 * pace), propertyTable9):Play()
                                    end

                                    if v392 or v393 then
                                        ceremonyFade(0.25)
                                    end

                                    if visible then
                                        for _, v1056 in v99 do
                                            local frame = v1056.frame
                                            local propertyTable10 = {Position = v1056.frame.Position + UDim2.fromOffset(0, 40)}
                                            local quint7 = Enum.EasingStyle.Quint
                                            local inValue4 = Enum.EasingDirection.In
                                            local newTweenInfo9 = TweenInfo.new
                                            local v1062 = pace * 0.25
                                            local _ = quint7 or Enum.EasingStyle.Quint
                                            local easingDirection4 = inValue4 or Enum.EasingDirection.Out
                                            local v1065
                                            tweenService:Create(frame, newTweenInfo9(v1062, v1065, easingDirection4, 0, false, 0 * pace), propertyTable10):Play()
                                            local instance5 = ui.GetScaleObj(v1056.frame)
                                            local propertyTable11 = {Scale = 0}
                                            local quint8 = Enum.EasingStyle.Quint
                                            local inValue5 = Enum.EasingDirection.In
                                            newTweenInfo9 = TweenInfo.new
                                            local v1070 = pace * 0.25
                                            local _ = quint8 or Enum.EasingStyle.Quint
                                            local easingDirection5 = inValue5 or Enum.EasingDirection.Out
                                            local v1073
                                            tweenService:Create(instance5, newTweenInfo9(v1070, v1073, easingDirection5, 0, false, 0 * pace), propertyTable11):Play()
                                        end

                                        local propertyTable12 = {BackgroundTransparency = 1}
                                        local quad8 = Enum.EasingStyle.Quad
                                        local newTweenInfo10 = TweenInfo.new
                                        local v1077 = pace * 0.4
                                        local easingStyle7 = quad8 or Enum.EasingStyle.Quint
                                        tweenService:Create(instance, newTweenInfo10(v1077, easingStyle7, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable12):Play()
                                    end

                                    local propertyTable13 = {ImageTransparency = 1}
                                    local quad9 = Enum.EasingStyle.Quad
                                    local newTweenInfo11 = TweenInfo.new
                                    local v1082 = pace * 0.45
                                    local easingStyle8 = quad9 or Enum.EasingStyle.Quint
                                    tweenService:Create(instance3, newTweenInfo11(v1082, easingStyle8, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable13):Play()
                                    screenFxOut(0.45)

                                    local v1084 = function()
                                        --[[
                                          line: 1454
                                          upvalues:
                                            v389 (copy, index: 1)
                                            count (ref,  index: 2)
                                            active (ref,  index: 3)
                                            v191 (ref,  index: 4)
                                            a23 (copy, index: 5)
                                            v150 (copy, index: 6)
                                            instance19 (copy, index: 7)
                                            instance27 (copy, index: 8)
                                            instance18 (copy, index: 9)
                                            instance26 (copy, index: 10)
                                            instance11 (copy, index: 11)
                                            instance12 (copy, index: 12)
                                            parent4 (copy, index: 13)
                                            instance9 (copy, index: 14)
                                            parent (copy, index: 15)
                                            ui15 (ref,  index: 16)
                                            ui16 (ref,  index: 17)
                                        ]]
                                        if v389 == count then
                                            active = false

                                            if v191 then
                                                a23.SetHudHidden("Celebrate", false)
                                            end

                                            v191 = false
                                            v150:Clear()
                                            instance19.Visible = false
                                            instance27.Visible = false
                                            instance18.ImageTransparency = 1
                                            instance26.ImageTransparency = 1

                                            for _, v1086 in {instance11, instance12, parent4, instance9} do
                                                v1086.MaxVisibleGraphemes = -1
                                            end

                                            parent.Visible = false

                                            if ui15 then
                                                ui15:Destroy()
                                                ui15 = nil
                                            end

                                            if ui16 then
                                                ui16:Destroy()
                                                ui16 = nil
                                            end
                                        end
                                    end

                                    task.delay(pace * 0.48, v1084)
                                end

                                task.delay(v386 * pace, v999)
                            end
                        end
                    end
                end
            end
        end
    end

    a23.OnMatchEvent(
        function(a1087, a1088)
            --[[
              line: 1471
              upvalues:
                state (copy, index: 1)
                GunGame (copy, index: 2)
                pace (ref,  index: 3)
                play (copy, index: 4)
                readMoment (copy, index: 5)
                stop (copy, index: 6)
            ]]
            local v1089

            if type(a1088) ~= "table" then
                v1089 = {}
            else
                v1089 = a1088
            end

            if a1087 == "RoundEnd" and v1089.ffa == true then
                local placement
                local match = state.Match
                local v1092 = state.MyId()
                local v1093 = GunGame.Standings(state.AllMembers(match))

                for v1094, v1095 in v1093 do
                    if v1095.id == v1089.winnerId and 1 < v1094 then
                        table.remove(v1093, v1094)
                        table.insert(v1093, 1, v1095)
                        break
                    end
                end

                local length = #v1093
                placement = length

                for v1097, v1098 in v1093 do
                    if v1098.id == v1092 then
                        placement = v1097
                    end
                end

                local podium = {}

                for index = 1, math.min(3, #v1093) do
                    podium[index] = v1093[index]
                end

                local v1101 = v1089.winnerId == v1092
                pace = 1
                local v1102 = v1101 and "win" or "lose"
                play(v1102, true, 0, 0, 0, 0, 1, v1089.winnerId, nil, {winnerName = v1089.winnerName, placement = placement, podium = podium})

                return
            end

            if a1087 ~= "RoundEnd" then
                if a1087 == "PlayOfTheGame" or a1087 == "MatchEnd" or a1087 == "MatchStart" or a1087 == "RoundStart" then
                    stop(false)
                end

                return
            end

            local v1103, v1104
            local winnerTeam = v1089.winnerTeam
            local match = state.Match
            local teamKey = state.MyTeam()
            local v1108 = match and match.teams and match.teams[teamKey] and match.teams[teamKey].score or 0
            local v1109 = match
                and match.teams
                and match.teams[3 - teamKey]
                and match.teams[3 - teamKey].score
                or 0

            if match and match.phase ~= "RoundEnd" and (winnerTeam == 1 or winnerTeam == 2) then
                if winnerTeam ~= teamKey then
                    v1109 += 1
                    v1103, v1104 = v1108, v1109
                else
                    v1108 += 1
                    v1103, v1104 = v1108, v1109
                end
            elseif winnerTeam ~= teamKey then
                v1103, v1104 = v1108, if winnerTeam == 3 - teamKey then math.max(0, v1109 - 1) else v1109
            else
                v1103 = math.max(0, v1108 - 1)
                v1104 = v1109
            end

            local v1110 = winnerTeam == 0 and "draw"
                or winnerTeam ~= nil and (winnerTeam ~= teamKey and "lose" or "win")
                or "draw"
            local v1111 = state.RoundsToWin()
            local visible = v1111 <= v1108 or v1111 <= v1109
            pace = 1
            play(v1110, visible, v1108, v1109, v1103, v1104, (v1089.round or (match and match.round)), v1089.mvpId, (readMoment(v1089.moment)))
        end
    )

    state.PlayerStateChanged:Connect(
        function(a1113)
            --[[
              line: 1529
              upvalues:
                active (ref,  index: 1)
                count (ref,  index: 2)
                v191 (ref,  index: 3)
                a23 (copy, index: 4)
                v150 (copy, index: 5)
                instance19 (copy, index: 6)
                instance27 (copy, index: 7)
                instance18 (copy, index: 8)
                instance26 (copy, index: 9)
                instance11 (copy, index: 10)
                instance12 (copy, index: 11)
                parent4 (copy, index: 12)
                instance9 (copy, index: 13)
                parent (copy, index: 14)
                ui15 (ref,  index: 15)
                ui16 (ref,  index: 16)
            ]]
            if a1113 ~= "Match" then
                if not active then
                    return
                end

                count += 1
                active = false

                if v191 then
                    a23.SetHudHidden("Celebrate", false)
                end

                v191 = false
                v150:Clear()
                instance19.Visible = false
                instance27.Visible = false
                instance18.ImageTransparency = 1
                instance26.ImageTransparency = 1

                for _, v1115 in {instance11, instance12, parent4, instance9} do
                    v1115.MaxVisibleGraphemes = -1
                end

                parent.Visible = false

                if ui15 then
                    ui15:Destroy()
                    ui15 = nil
                end

                if ui16 then
                    ui16:Destroy()
                    ui16 = nil
                end
            end
        end
    )

    a23.Debug.celebrate = function(a1116, a1117, a1118, a1119, a1120)
        --[[
          line: 1536
          upvalues:
            pace (ref,  index: 1)
            play (copy, index: 2)
            state (copy, index: 3)
        ]]
        if type(a1120) ~= "number" or not (0 < a1120) then
            pace = 1
        else
            pace = a1120
        end

        local v1121 = a1116 ~= "lose" and a1116 ~= "draw" and "win" or a1116
        local v1122 = tonumber(a1118) or v1121 ~= "win" and 0 or 1
        local v1123 = tonumber(a1119) or v1121 ~= "lose" and 0 or 1
        local v1124 = if v1121 == "win" then math.max(0, v1122 - 1) else v1122
        local v1125 = if v1121 == "lose" then math.max(0, v1123 - 1) else v1123
        play(v1121, a1117 == true, v1122, v1123, v1124, v1125, 1, state.MyId())

        return true
    end

    a23.Debug.celebrateStop = function()
        --[[
          line: 1546
          upvalues:
            active (ref,  index: 1)
            count (ref,  index: 2)
            v191 (ref,  index: 3)
            a23 (copy, index: 4)
            v150 (copy, index: 5)
            instance19 (copy, index: 6)
            instance27 (copy, index: 7)
            instance18 (copy, index: 8)
            instance26 (copy, index: 9)
            instance11 (copy, index: 10)
            instance12 (copy, index: 11)
            parent4 (copy, index: 12)
            instance9 (copy, index: 13)
            parent (copy, index: 14)
            ui15 (ref,  index: 15)
            ui16 (ref,  index: 16)
        ]]
        if active then
            count += 1
            active = false

            if v191 then
                a23.SetHudHidden("Celebrate", false)
            end

            v191 = false
            v150:Clear()
            instance19.Visible = false
            instance27.Visible = false
            instance18.ImageTransparency = 1
            instance26.ImageTransparency = 1

            for _, v1127 in {instance11, instance12, parent4, instance9} do
                v1127.MaxVisibleGraphemes = -1
            end

            parent.Visible = false

            if ui15 then
                ui15:Destroy()
                ui15 = nil
            end

            if ui16 then
                ui16:Destroy()
                ui16 = nil
            end
        end

        return true
    end

    a23.Debug.ceremony = function(key, a1129, a1130, a1131)
        --[[
          line: 1553
          upvalues:
            pace (ref,  index: 1)
            v8 (copy, index: 2)
            state (copy, index: 3)
            readMoment (copy, index: 4)
            play (copy, index: 5)
        ]]
        local kind
        local v1133

        if type(a1131) ~= "number" or not (0 < a1131) then
            pace = 1
        else
            pace = a1131
        end

        if type(key) ~= "string" or not v8[key] then
            kind = "ace"
        else
            kind = key
        end

        local v1134 = state.MyTeam()
        local v1135 = if a1129 == "enemy" then 3 - v1134 else v1134
        local v1136 = state.Match
        v1136 = v1136 and v1136.teams and v1136.teams[v1135]
        local v1137 = v1136 and v1136.members or {}
        v1133 = nil

        for _, v1139 in v1137 do
            if v1133 == nil or v1139.id == state.MyId() then
                v1133 = v1139
            end
        end

        local match = state.Match
        local round = match and match.round or 2
        local v1142 = state.RoundsToWin()
        local v1143 = v1135 == v1134
        local v1144 = if a1130 and v1143 then v1142 else 1
        local v1145 = if a1130 and not v1143 then v1142 else 1
        local v1146 = {kind = kind, id = if v1133 then v1133.id else false}
        v1146.name = not v1133 and "Player" or v1133.name
        v1146.team = v1135
        v1146.vs = kind ~= "clutch" and 0 or 2
        local v1147 = readMoment(v1146)
        local v1148 = v1143 and "win" or "lose"
        local visible = a1130 == true
        local v1150 = if v1143 then v1144 - 1 else v1144
        local v1151 = if v1143 then v1145 else v1145 - 1
        play(v1148, visible, v1144, v1145, v1150, v1151, round, nil, v1147)

        return true
    end

    a23.Debug.ceremonyState = function()
        --[[
          line: 1581
          upvalues:
            active (ref,  index: 1)
            parent (copy, index: 2)
            instance11 (copy, index: 3)
            instance14 (copy, index: 4)
            instance19 (copy, index: 5)
            instance21 (copy, index: 6)
            instance23 (copy, index: 7)
            instance24 (copy, index: 8)
            instance27 (copy, index: 9)
            instance28 (copy, index: 10)
            instance31 (copy, index: 11)
        ]]
        local v1152 = {active = active, headline = if parent.Visible then instance11.Text else false, caption = if parent.Visible
            and instance14.Visible then instance14.Text else false}
        v1152.plate = instance19.Visible
        v1152.plateName = if instance19.Visible and instance21.Visible then instance21.Text else false
        v1152.vs = if instance19.Visible and instance23.Visible then instance24.Text else false
        v1152.accolade = if instance27.Visible then instance28.Text else false
        v1152.accoladeName = if instance27.Visible and instance31.Visible then instance31.Text else false
        return v1152
    end
end

return v5