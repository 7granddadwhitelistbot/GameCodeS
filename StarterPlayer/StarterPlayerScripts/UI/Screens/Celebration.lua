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
    local parent5 = ui.new("Frame", {Name = "Score", AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(300, 80), Parent = parent3})
    local ui8 = ui.new("UIScale", {Parent = parent5})

    local function digitSlot(a85: number)
        --[[
          name: digitSlot
          line: 318
          upvalues:
            ui (copy, index: 1)
            parent5 (copy, index: 2)
            fontFace (copy, index: 3)
            colors (copy, index: 4)
        ]]
        local parent = ui.new("Frame", {ClipsDescendants = true, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, a85, 0.5, 0), Size = UDim2.fromOffset(90, 80), Parent = parent5})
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

    local v89, instance30, instance31, instance32 = digitSlot(-76)
    local v93, instance33, instance34, instance35 = digitSlot(76)
    local instance16 = ui.new("Frame", {Name = "Dash", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(34, 6), BackgroundColor3 = colors.TextDim, ZIndex = 6, (ui.Corner(3)), Parent = parent5})
    local parent6 = ui.new("Frame", {Name = "Team", Visible = false, AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(480, 170), Parent = parent3})
    local PlayerCard = require(script.Parent.Parent:WaitForChild("PlayerCard"))
    local v100 = {}

    for index = 1, 3 do
        local ui9 = ui.new("Frame", {ZIndex = 6, Name = "P" .. index, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, (index - 2) * 150, 0, 0), Size = UDim2.fromOffset(124, 168), Parent = parent6})
        local ui10 = ui.new("ImageLabel", {Name = "Img", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(112, 112), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.1, ScaleType = Enum.ScaleType.Crop, ZIndex = 6, (ui.Corner(theme.Radius.Pill)), Parent = ui9})
        local stroke = ui.Stroke(colors.Ally, 3, 0)
        stroke.Parent = ui10
        local ui11 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 20, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 120), Size = UDim2.fromOffset(150, 26), FontFace = fonts.Bold, TextColor3 = colors.Text, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui9})
        ui.TextStroke(colors.Void, 1.5, 0.4).Parent = ui11
        v100[index] = {
            frame = ui9,
            img = ui10,
            name = ui11,
            star = ui.Image(ui.Assets.Icons.Star, {Name = "Star", Visible = false, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 44, 0, 10), Size = UDim2.fromOffset(34, 34), ImageColor3 = colors.Gold, Parent = ui9}),
            stroke = stroke,
            title = PlayerCard.TitleLabel({Name = "Title", TextSize = 12, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 147), Size = UDim2.fromOffset(150, 15), TextXAlignment = Enum.TextXAlignment.Center, Parent = ui9})
        }
    end

    local instance17 = ui.new("ImageLabel", {Name = "CeremonyFlare", ImageTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(820, 56), Image = v31.Flare
        or "", Parent = parent3})
    local instance18 = ui.new("Frame", {Name = "CeremonyPlate", AnchorPoint = Vector2.new(0.5, 0), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 66), BackgroundColor3 = colors.Panel, BackgroundTransparency = 1, Visible = false, ZIndex = 5, (ui.Corner(theme.Radius.Pill)), Parent = parent3})
    local v108 = ui.Padding(0, 22, 0, 5)
    v108.Parent = instance18

    local instance19 = ui.Stroke(colors.Ally, 2, 1)
    instance19.Parent = instance18
    ui.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14), Parent = instance18})

    local function face(parent, a112: number, layoutOrder: number)
        --[[
          name: face
          line: 458
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
        ]]
        local ui2 = ui.new("Frame", {ZIndex = 6, Name = "Face" .. layoutOrder, Size = UDim2.fromOffset(a112, a112), LayoutOrder = layoutOrder, Parent = parent})
        local ui3 = ui.new("ImageLabel", {Name = "Img", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.1, ScaleType = Enum.ScaleType.Crop, ZIndex = 6, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local stroke = ui.Stroke(colors.Ally, 3, 0)
        stroke.Parent = ui3

        return {holder = ui2, img = ui3, stroke = stroke, scale = ui.new("UIScale", {Parent = ui2})}
    end

    local v117 = {[1] = face(instance18, 56, 1), [2] = face(instance18, 56, 2), [3] = face(instance18, 56, 3)}

    local function nameLabel(parent, textSize: number, layoutOrder: number)
        --[[
          name: nameLabel
          line: 478
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            colors (copy, index: 3)
        ]]
        local parent2 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextTransparency = 1, ZIndex = 6, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, textSize + 8), FontFace = fonts.Heavy, TextSize = textSize, TextColor3 = colors.Text, LayoutOrder = layoutOrder, Parent = parent})
        local v123 = ui.TextStroke(colors.Void, 2, 1)
        v123.Parent = parent2

        return parent2, v123
    end

    local function vsPill(parent, a126: number, textSize: number, layoutOrder: number)
        --[[
          name: vsPill
          line: 497
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
            fontFace (copy, index: 4)
        ]]
        local parent2 = ui.new("Frame", {Name = "Vs", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, a126), BackgroundColor3 = colors.Ally, BackgroundTransparency = 1, LayoutOrder = layoutOrder, ZIndex = 6, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 12, 0, 12)), Parent = parent})
        local ui2 = ui.new("TextLabel", {Name = "Text", Text = "", TextTransparency = 1, ZIndex = 7, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fontFace, TextSize = textSize, TextColor3 = colors.Text, Parent = parent2})
        local parent3 = parent2

        return parent3, ui2, ui.new("UIScale", {Parent = parent2})
    end

    local instance36, instance37 = nameLabel(instance18, 36, 4)
    local instance38, instance39, instance40 = vsPill(instance18, 34, 26, 5)
    local instance20 = ui.new("ImageLabel", {Name = "CeremonyRibbon", ImageTransparency = 1, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(0, 92), Image = v31.Band
        or "", ScaleType = Enum.ScaleType.Stretch, Parent = parent3})
    ui.new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.16, 0), NumberSequenceKeypoint.new(0.84, 0), NumberSequenceKeypoint.new(1, 1)}), Parent = instance20})
    local instance21 = ui.new("Frame", {Name = "CeremonyAccolade", Visible = false, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(900, 84), Parent = parent3})
    local ui12 = ui.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 20), Parent = instance21})
    local instance22 = ui.new("TextLabel", {Name = "Word", AutoLocalize = false, Text = "", TextSize = 80, TextTransparency = 1, LayoutOrder = 1, ZIndex = 6, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 84), FontFace = fontFace, TextColor3 = colors.Text, Parent = instance21})
    local ui13 = ui.new("UIGradient", {Rotation = 90, Parent = instance22})
    local instance23 = ui.TextStroke(colors.Void, 2, 1)
    instance23.Parent = instance22
    local instance24 = ui.new("Frame", {Name = "Bar", Size = UDim2.fromOffset(4, 46), BackgroundColor3 = colors.Ally, BackgroundTransparency = 1, LayoutOrder = 2, ZIndex = 6, (ui.Corner(2)), Parent = instance21})
    local v144 = face(instance21, 58, 3)
    local instance25, instance26 = nameLabel(instance21, 38, 4)
    local instance27, instance28, instance29 = vsPill(instance21, 34, 26, 5)
    local ui14 = ui.new("Frame", {Name = "Particles", ZIndex = 7, Size = UDim2.fromOffset(0, 0), Parent = parent3})
    local v151 = require(script.Parent.Parent.Fx).Pool(ui14, 72, 7)
    local random = Random.new()

    local function burst(a154, color, x, y, speed, options)
        --[[
          name: burst
          line: 602
          upvalues:
            v151 (copy, index: 1)
            pace (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        local v160 = options or {}
        v151.Pace = pace
        v151:Burst(a154, {mode = "box", whiteChance = 0.35, box = Vector2.new(x, y), speed = speed, color = color, white = colors.Text, sparkChance = v160.sparkChance
            or 0.55, grav = v160.grav, drag = v160.drag, base = v160.base, lifeMult = v160.lifeMult})
    end

    local function clearParticles()
        --[[
          name: clearParticles
          line: 619
          upvalues:
            v151 (copy, index: 1)
        ]]
        v151:Clear()
    end

    local ui15 = nil
    local ui16 = nil

    local function screenFx(a165, visible: boolean)
        --[[
          name: screenFx
          line: 626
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

        if a165 == "win" then
            local propertyTable = {Contrast = 0.12, Saturation = 0.18, TintColor = Color3.fromRGB(236, 244, 255)}
            tweenService:Create(instance, TweenInfo.new(pace * 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        elseif a165 == "lose" then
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

    local function screenFxOut(a174: number)
        --[[
          name: screenFxOut
          line: 651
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
            local v179 = a174 * pace
            local easingStyle = quad or Enum.EasingStyle.Quint
            local tween = tweenService:Create(instance, newTweenInfo(v179, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
            tween:Play()
        end

        if ui16 then
            local instance = ui16
            local propertyTable = {Size = 0}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v186 = a174 * pace
            local easingStyle = quad or Enum.EasingStyle.Quint
            local tween = tweenService:Create(instance, newTweenInfo(v186, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
            tween:Play()
        end
    end

    local function screenFxOff()
        --[[
          name: screenFxOff
          line: 659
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
    local v192 = false

    local function setDigits(digits, a195, a196, textColor3)
        --[[
          name: setDigits
          line: 675
        ]]
        digits.Text = tostring(a196)
        digits.Position = UDim2.new()
        digits.TextColor3 = textColor3
        digits.TextTransparency = 0
        a195.Visible = false
    end

    local function rollDigit(a199, instance, instance2, instance3, a203, textColor3)
        --[[
          name: rollDigit
          line: 683
          upvalues:
            tweenService (copy, index: 1)
            pace (ref,  index: 2)
        ]]
        instance2.Text = tostring(a203)
        instance2.TextColor3 = textColor3
        instance2.Visible = true
        instance2.TextTransparency = 0
        instance2.Position = UDim2.fromScale(0, 1)
        local propertyTable = {Position = UDim2.fromScale(0, -1)}
        local quint = Enum.EasingStyle.Quint
        local inValue = Enum.EasingDirection.In
        local newTweenInfo = TweenInfo.new
        local v209 = pace * 0.28
        local quint2 = quint or Enum.EasingStyle.Quint
        local easingDirection = inValue or Enum.EasingDirection.Out
        tweenService:Create(instance, newTweenInfo(v209, quint2, easingDirection, 0, false, 0 * pace), propertyTable):Play()
        local propertyTable2 = {Position = UDim2.new()}
        local back = Enum.EasingStyle.Back
        local out = Enum.EasingDirection.Out
        newTweenInfo = TweenInfo.new
        local v215 = pace * 0.34
        local easingStyle = back or Enum.EasingStyle.Quint
        local out2 = out or Enum.EasingDirection.Out
        tweenService:Create(instance2, newTweenInfo(v215, easingStyle, out2, 0, false, 0.08 * pace), propertyTable2):Play()

        local v218 = function()
            --[[
              line: 691
              upvalues:
                instance (copy, index: 1)
                a203 (copy, index: 2)
                textColor3 (copy, index: 3)
                instance2 (copy, index: 4)
                instance3 (copy, index: 5)
                tweenService (copy, index: 6)
                pace (ref,  index: 7)
            ]]
            instance.Text = tostring(a203)
            instance.TextColor3 = textColor3
            instance.Position = UDim2.new()
            instance2.Visible = false
            instance3.Scale = 1.35
            local propertyTable = {Scale = 1}
            local back = Enum.EasingStyle.Back
            local newTweenInfo = TweenInfo.new
            local v222 = pace * 0.35
            local easingStyle = back or Enum.EasingStyle.Quint
            tweenService:Create(instance3, newTweenInfo(v222, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        task.delay(pace * 0.42, v218)
    end

    local function shake(a225, a226)
        --[[
          name: shake
          line: 703
          upvalues:
            count (ref,  index: 1)
            pace (ref,  index: 2)
            parent3 (copy, index: 3)
            random (copy, index: 4)
            runService (copy, index: 5)
        ]]
        local v227 = count

        task.spawn(
            function()
                --[[
                  line: 705
                  upvalues:
                    a226 (copy, index: 1)
                    pace (ref,  index: 2)
                    v227 (copy, index: 3)
                    count (ref,  index: 4)
                    parent3 (copy, index: 5)
                    random (copy, index: 6)
                    a225 (copy, index: 7)
                    runService (copy, index: 8)
                ]]
                local timestamp = os.clock()

                while os.clock() - timestamp < a226 * pace and v227 == count do
                    local v229 = 1 - (os.clock() - timestamp) / (a226 * pace)
                    parent3.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * a225) * v229, (random:NextNumber(-1, 1) * a225) * v229)
                    runService.RenderStepped:Wait()
                end

                parent3.Position = UDim2.new()
            end
        )
    end

    local function ceremonyOff()
        --[[
          name: ceremonyOff
          line: 717
          upvalues:
            instance18 (copy, index: 1)
            instance21 (copy, index: 2)
            instance17 (copy, index: 3)
            instance20 (copy, index: 4)
            instance11 (copy, index: 5)
            instance12 (copy, index: 6)
            parent4 (copy, index: 7)
            instance9 (copy, index: 8)
        ]]
        instance18.Visible = false
        instance21.Visible = false
        instance17.ImageTransparency = 1
        instance20.ImageTransparency = 1

        for _, v232 in {instance11, instance12, parent4, instance9} do
            v232.MaxVisibleGraphemes = -1
        end
    end

    local function ceremonyFade(a234: number)
        --[[
          name: ceremonyFade
          line: 727
          upvalues:
            instance36 (copy, index: 1)
            instance39 (copy, index: 2)
            instance22 (copy, index: 3)
            instance25 (copy, index: 4)
            instance28 (copy, index: 5)
            tweenService (copy, index: 6)
            pace (ref,  index: 7)
            instance37 (copy, index: 8)
            instance23 (copy, index: 9)
            instance26 (copy, index: 10)
            instance38 (copy, index: 11)
            instance27 (copy, index: 12)
            instance24 (copy, index: 13)
            instance18 (copy, index: 14)
            instance19 (copy, index: 15)
            v117 (copy, index: 16)
            v144 (copy, index: 17)
            instance17 (copy, index: 18)
            instance20 (copy, index: 19)
        ]]
        for _, instance in {instance36, instance39, instance22, instance25, instance28} do
            local propertyTable = {TextTransparency = 1}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v240 = a234 * pace
            local easingStyle = quad or Enum.EasingStyle.Quint
            tweenService:Create(instance, newTweenInfo(v240, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        for _, instance in {instance37, instance23, instance26} do
            local easingStyle
            local propertyTable = {Transparency = 1}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v248 = a234 * pace
            easingStyle = if const quad2 = quad then quad2 else Enum.EasingStyle.Quint
            tweenService:Create(instance, newTweenInfo(v248, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        for _, instance in {instance38, instance27} do
            local easingStyle
            local propertyTable = {BackgroundTransparency = 1}
            local quad = Enum.EasingStyle.Quad
            local newTweenInfo = TweenInfo.new
            local v256 = a234 * pace
            easingStyle = if const quad3 = quad then quad3 else Enum.EasingStyle.Quint
            tweenService:Create(instance, newTweenInfo(v256, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        local propertyTable = {BackgroundTransparency = 1}
        local quad = Enum.EasingStyle.Quad
        local newTweenInfo = TweenInfo.new
        local v261 = a234 * pace
        local easingStyle = quad or Enum.EasingStyle.Quint
        tweenService:Create(instance24, newTweenInfo(v261, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        local propertyTable2 = {BackgroundTransparency = 1}
        local quad4 = Enum.EasingStyle.Quad
        local newTweenInfo2 = TweenInfo.new
        local v266 = a234 * pace
        local easingStyle2 = quad4 or Enum.EasingStyle.Quint
        tweenService:Create(instance18, newTweenInfo2(v266, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
        local propertyTable3 = {Transparency = 1}
        local quad5 = Enum.EasingStyle.Quad
        local newTweenInfo3 = TweenInfo.new
        local v271 = a234 * pace
        local easingStyle3 = quad5 or Enum.EasingStyle.Quint
        tweenService:Create(instance19, newTweenInfo3(v271, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()

        for _, v274 in {v117[1], v117[2], v117[3], v144} do
            local scale = v274.scale
            local propertyTable4 = {Scale = 0}
            local quint = Enum.EasingStyle.Quint
            local inValue = Enum.EasingDirection.In
            local newTweenInfo4 = TweenInfo.new
            local v280 = a234 * pace
            local quint2 = quint or Enum.EasingStyle.Quint
            local easingDirection = inValue or Enum.EasingDirection.Out
            local tween = tweenService:Create(scale, newTweenInfo4(v280, quint2, easingDirection, 0, false, 0 * pace), propertyTable4)
            tween:Play()
        end

        local propertyTable5 = {ImageTransparency = 1}
        local quad6 = Enum.EasingStyle.Quad
        local newTweenInfo5 = TweenInfo.new
        local v287 = a234 * pace
        local easingStyle4 = quad6 or Enum.EasingStyle.Quint
        tweenService:Create(instance17, newTweenInfo5(v287, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable5):Play()
        local propertyTable6 = {ImageTransparency = 1}
        local quad7 = Enum.EasingStyle.Quad
        local newTweenInfo6 = TweenInfo.new
        local v292 = a234 * pace
        local easingStyle5 = quad7 or Enum.EasingStyle.Quint
        tweenService:Create(instance20, newTweenInfo6(v292, easingStyle5, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable6):Play()
    end

    local function stop(a295: boolean)
        --[[
          name: stop
          line: 747
          upvalues:
            active (ref,  index: 1)
            count (ref,  index: 2)
            v192 (ref,  index: 3)
            a23 (copy, index: 4)
            v151 (copy, index: 5)
            instance18 (copy, index: 6)
            instance21 (copy, index: 7)
            instance17 (copy, index: 8)
            instance20 (copy, index: 9)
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
        local v296 = count
        active = false

        if v192 then
            a23.SetHudHidden("Celebrate", false)
        end

        v192 = false

        if a295 then
            v151:Clear()
            instance18.Visible = false
            instance21.Visible = false
            instance17.ImageTransparency = 1
            instance20.ImageTransparency = 1

            for _, v298 in {instance11, instance12, parent4, instance9} do
                v298.MaxVisibleGraphemes = -1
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
            local v304 = pace * 0.15
            local easingStyle = quad or Enum.EasingStyle.Quint
            tweenService:Create(instance2, newTweenInfo(v304, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        end

        local propertyTable = {Transparency = 1}
        local quad = Enum.EasingStyle.Quad
        local newTweenInfo = TweenInfo.new
        local v309 = pace * 0.15
        local easingStyle = quad or Enum.EasingStyle.Quint
        tweenService:Create(instance15, newTweenInfo(v309, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
        local propertyTable2 = {ImageTransparency = 1}
        local quad2 = Enum.EasingStyle.Quad
        local newTweenInfo2 = TweenInfo.new
        local v314 = pace * 0.15
        local easingStyle2 = quad2 or Enum.EasingStyle.Quint
        tweenService:Create(instance6, newTweenInfo2(v314, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
        local propertyTable3 = {ImageTransparency = 1}
        local quad3 = Enum.EasingStyle.Quad
        local newTweenInfo3 = TweenInfo.new
        local v319 = pace * 0.15
        local easingStyle3 = quad3 or Enum.EasingStyle.Quint
        tweenService:Create(instance7, newTweenInfo3(v319, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()
        local propertyTable4 = {ImageTransparency = 1}
        local quad4 = Enum.EasingStyle.Quad
        local newTweenInfo4 = TweenInfo.new
        local v324 = pace * 0.2
        local easingStyle4 = quad4 or Enum.EasingStyle.Quint
        tweenService:Create(instance3, newTweenInfo4(v324, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable4):Play()
        local propertyTable5 = {BackgroundTransparency = 1}
        local quad5 = Enum.EasingStyle.Quad
        local newTweenInfo5 = TweenInfo.new
        local v329 = pace * 0.2
        local easingStyle5 = quad5 or Enum.EasingStyle.Quint
        tweenService:Create(instance, newTweenInfo5(v329, easingStyle5, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable5):Play()
        ceremonyFade(0.15)
        screenFxOut(0.2)

        local v331 = function()
            --[[
              line: 776
              upvalues:
                v296 (copy, index: 1)
                count (ref,  index: 2)
                v151 (copy, index: 3)
                instance18 (copy, index: 4)
                instance21 (copy, index: 5)
                instance17 (copy, index: 6)
                instance20 (copy, index: 7)
                instance11 (copy, index: 8)
                instance12 (copy, index: 9)
                parent4 (copy, index: 10)
                instance9 (copy, index: 11)
                parent (copy, index: 12)
                ui15 (ref,  index: 13)
                ui16 (ref,  index: 14)
            ]]
            if v296 == count then
                v151:Clear()
                instance18.Visible = false
                instance21.Visible = false
                instance17.ImageTransparency = 1
                instance20.ImageTransparency = 1

                for _, v333 in {instance11, instance12, parent4, instance9} do
                    v333.MaxVisibleGraphemes = -1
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

        task.delay(pace * 0.22, v331)
    end

    local function momentMember(options)
        --[[
          name: momentMember
          line: 787
          upvalues:
            state (copy, index: 1)
        ]]
        local v336 = if options.id then state.FindMember(options.id) else nil
        return v336 or {userId = false, id = options.id or "", name = options.name or ""}
    end

    local function teamMembers(teamKey)
        --[[
          name: teamMembers
          line: 791
          upvalues:
            state (copy, index: 1)
        ]]
        local v339 = state.Match
        v339 = v339 and v339.teams and v339.teams[teamKey]

        return v339 and v339.members or {}
    end

    local function letterX(a341, centreKey, centreKey2, a344)
        --[[
          name: letterX
          line: 797
        ]]
        local centre = a341.centres[centreKey] or 0
        local v346 = a341.centres[centreKey2] or a341.width

        return ((centre + v346) / 2 - (a341.width / 2)) * a344
    end

    local function portraitWhenGrown(img, a349, color3: Color3, a351, a352: number)
        --[[
          name: portraitWhenGrown
          line: 805
          upvalues:
            portraits (copy, index: 1)
            count (ref,  index: 2)
            pace (ref,  index: 3)
        ]]
        local function apply()
            --[[
              name: apply
              line: 806
              upvalues:
                img (copy, index: 1)
                portraits (copy, index: 2)
                a349 (copy, index: 3)
                color3 (copy, index: 4)
            ]]
            for _, v355 in {"RigHead", "RigBack"} do
                if const v356 = img:FindFirstChild(v355) then
                    v356:Destroy()
                end
            end

            portraits.Apply(img, a349, 150)
            portraits.SetTint(img, color3, 0)
        end

        apply()

        if portraits.ThumbFor(a349, 150) == "" then
            local v357 = function()
                --[[
                  line: 818
                  upvalues:
                    a352 (copy, index: 1)
                    count (ref,  index: 2)
                    apply (copy, index: 3)
                ]]
                if a352 == count then
                    apply()
                end
            end

            task.delay(a351 * pace, v357)
        end
    end

    local function pointBurst(a359, color, x, y: number, speed, options)
        --[[
          name: pointBurst
          line: 825
          upvalues:
            v151 (copy, index: 1)
            pace (ref,  index: 2)
        ]]
        local v365 = options or {}
        v151.Pace = pace
        v151:Burst(a359, {mode = "point", at = Vector2.new(x, y), jitter = v365.jitter or 30, speed = speed, color = color, white = v365.white, whiteChance = v365.whiteChance
            or 0.3, sparkChance = v365.sparkChance or 0.75, kind = v365.kind, size = v365.size, grav = v365.grav, drag = v365.drag, lifeMult = v365.lifeMult})
    end

    local function play(a367, visible: boolean, a369, a370, a371, a372, a373, a374, a375, a376)
        --[[
          name: play
          line: 847
          upvalues:
            active (ref,  index: 1)
            count (ref,  index: 2)
            v192 (ref,  index: 3)
            a23 (copy, index: 4)
            v151 (copy, index: 5)
            instance18 (copy, index: 6)
            instance21 (copy, index: 7)
            instance17 (copy, index: 8)
            instance20 (copy, index: 9)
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
            v117 (copy, index: 52)
            portraitWhenGrown (copy, index: 53)
            instance36 (copy, index: 54)
            instance37 (copy, index: 55)
            instance38 (copy, index: 56)
            instance39 (copy, index: 57)
            instance40 (copy, index: 58)
            v108 (copy, index: 59)
            instance19 (copy, index: 60)
            parent5 (copy, index: 61)
            ui8 (copy, index: 62)
            instance30 (copy, index: 63)
            instance31 (copy, index: 64)
            instance33 (copy, index: 65)
            instance34 (copy, index: 66)
            instance16 (copy, index: 67)
            rollDigit (copy, index: 68)
            v89 (copy, index: 69)
            instance32 (copy, index: 70)
            v93 (copy, index: 71)
            instance35 (copy, index: 72)
            parent6 (copy, index: 73)
            v100 (copy, index: 74)
            PlayerCard (copy, index: 75)
            instance22 (copy, index: 76)
            ui13 (copy, index: 77)
            instance23 (copy, index: 78)
            instance24 (copy, index: 79)
            v144 (copy, index: 80)
            instance25 (copy, index: 81)
            instance27 (copy, index: 82)
            instance26 (copy, index: 83)
            instance28 (copy, index: 84)
            instance29 (copy, index: 85)
            ui12 (copy, index: 86)
            ceremonyFade (copy, index: 87)
            screenFxOut (copy, index: 88)
        ]]
        local v377
        local v378
        local v379
        local imageTransparency
        local pitch
        local v382, v383
        local v384
        local text2
        local v386
        local v387

        do
            local v388

            if active then
                count += 1
                active = false

                if v192 then
                    a23.SetHudHidden("Celebrate", false)
                end

                v192 = false
                v151:Clear()
                instance18.Visible = false
                instance21.Visible = false
                instance17.ImageTransparency = 1
                instance20.ImageTransparency = 1

                for _, v390 in {instance11, instance12, parent4, instance9} do
                    v390.MaxVisibleGraphemes = -1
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
                local v391 = count
                active = true
                v192 = visible
                local v392 = a367 == "win"
                local v393 = a367 == "lose"

                if not v392 and not v393 then
                    a375 = nil
                end

                local v394 = if a375 and not visible then v8[a375.kind] else nil
                local v395 = if a375 and visible then v8[a375.kind] else nil

                if v392 then
                    v377 = colors.Ally
                else
                    v377 = if v393 then colors.Enemy else colors.Bone
                end

                local void = colors.Void
                local alpha = v393 and 0.55 or 0.4
                local startValue = v377:Lerp(void, alpha)
                local compact = ui.Compact
                ui2.Scale = (compact and (v394 and 0.7 or 0.74)) or 1

                if visible then
                    if compact then
                        v378 = v395 and 0.36 or 0.33
                    else
                        v378 = v395 and 0.385 or 0.36
                    end
                elseif v394 then
                    v378 = compact and 0.2867 or 0.265
                else
                    v378 = compact and 0.27 or 0.29
                end

                parent2.Position = UDim2.fromScale(0.5, v378)
                parent3.Position = UDim2.new()
                instance18.Visible = false
                instance21.Visible = false
                instance17.ImageTransparency = 1
                instance20.ImageTransparency = 1

                for _, v401 in {instance11, instance12, parent4, instance9} do
                    v401.MaxVisibleGraphemes = -1
                end

                parent.Visible = true

                if visible then
                    a23.SetHudHidden("Celebrate", true)
                end

                do
                    local v402 = visible and 2000 or v394 and 1600 or 1500

                    do
                        local v403 = visible and 210 or v394 and (compact and 156 or 172) or 150
                        local v404 = visible and 2.35 or not v394 and 1.55 or v394.headS

                        if v394 then
                            v379 = v394.text
                        elseif a376 then
                            v379 = v392 and "VICTORY" or GunGame.Ordinal(a376.placement) .. " PLACE"
                        else
                            v379 = if visible then v392 and "VICTORY" or v393 and "DEFEAT" or "DRAW" else v392
                                and "ROUND WON"
                                or v393 and "ROUND LOST"
                                or "DRAW"
                        end

                        local v405 = if v394 then v394.style else nil
                        local volume = v393 and 0.6 or 1
                        instance.BackgroundTransparency = 1

                        if visible then
                            local backgroundTransparency

                            do
                                local propertyTable = {}

                                if v393 then
                                    backgroundTransparency = 0.4
                                else
                                    backgroundTransparency = 0.5
                                end

                                propertyTable.BackgroundTransparency = backgroundTransparency
                                tweenService:Create(instance, TweenInfo.new(pace * 0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                            end
                        end

                        instance2.BackgroundColor3 = v377
                        instance2.BackgroundTransparency = v393 and 0.84 or 0.6
                        local v409 = v393 and 0.6 or 0.45
                        local propertyTable = {BackgroundTransparency = 1}
                        local quad = Enum.EasingStyle.Quad
                        local newTweenInfo = TweenInfo.new
                        local v413 = v409 * pace
                        local easingStyle = quad or Enum.EasingStyle.Quint
                        tweenService:Create(instance2, newTweenInfo(v413, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                        local imageTransparency2 = v393 and 0.2 or 0.3
                        instance3.ImageColor3 = if v393 then v377:Lerp(colors.Void, 0.78) else v377:Lerp(colors.Void, 0.25)
                        instance3.ImageTransparency = 1

                        do
                            local v416 = {ImageTransparency = imageTransparency2}
                            tweenService:Create(instance3, TweenInfo.new(pace * 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), v416):Play()
                            screenFx(a367, visible)
                            instance6.ImageColor3 = Color3.new(1, 1, 1)
                            v416 = ColorSequence.new
                            local colorSequenceKeypoint = ColorSequenceKeypoint.new(0, startValue)
                            local newColorSequenceKeypoint = ColorSequenceKeypoint.new
                            local void2 = colors.Void
                            local alpha2 = v393 and 0.4 or 0.18
                            ui3.Color = v416({colorSequenceKeypoint, newColorSequenceKeypoint(0.35, v377:Lerp(void2, alpha2)), ColorSequenceKeypoint.new(0.65, startValue), ColorSequenceKeypoint.new(1, startValue:Lerp(colors.Void, 0.3))})
                            instance6.ImageTransparency = v393 and 0.18 or 0.04
                        end

                        instance7.ImageColor3 = startValue
                        instance7.Size = UDim2.fromOffset(v402 * 0.6, v403 * 1.55)
                        instance7.ImageTransparency = 1
                        local propertyTable2 = {Size = UDim2.fromOffset(v402 * 1.15, v403 * 1.55)}

                        if v393 then
                            imageTransparency = 0.7
                        else
                            imageTransparency = 0.55
                        end

                        propertyTable2.ImageTransparency = imageTransparency
                        tweenService:Create(instance7, TweenInfo.new(pace * 0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
                        instance6.AnchorPoint = Vector2.new(0, 0.5)
                        instance6.Position = UDim2.fromOffset(-v402 / 2, 0)
                        instance6.Size = UDim2.fromOffset(0, v403)
                        local v422 = not v393 and v405 ~= "hold" and 0.3 or 0.45

                        do
                            local propertyTable3 = {Size = UDim2.fromOffset(v402, v403)}
                            tweenService:Create(instance6, TweenInfo.new(v422 * pace, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()
                        end

                        instance8.BackgroundColor3 = theme.Lighten(v377, 0.25)
                        instance8.AnchorPoint = Vector2.new(1, 0.5)
                        instance8.Position = UDim2.fromOffset((v402 / 2) - 60, (v403 / 2) - 2)

                        do
                            local udim2FromOffset = UDim2.fromOffset
                            local v425 = visible and 6 or 5
                            instance8.Size = udim2FromOffset(0, v425)
                            instance8.BackgroundTransparency = 0
                        end

                        do
                            local propertyTable4 = {}
                            local udim2FromOffset = UDim2.fromOffset
                            local v428 = v402 * 0.8
                            local v429 = visible and 6 or 5
                            propertyTable4.Size = udim2FromOffset(v428, v429)
                            local quint = Enum.EasingStyle.Quint
                            local out = Enum.EasingDirection.Out

                            do
                                local newTweenInfo2 = TweenInfo.new
                                local v433 = pace * 0.35
                                local quint2 = quint or Enum.EasingStyle.Quint
                                local out2 = out or Enum.EasingDirection.Out
                                tweenService:Create(instance8, newTweenInfo2(v433, quint2, out2, 0, false, 0.06 * pace), propertyTable4):Play()
                            end
                        end

                        do
                            local play = a23.Sounds.Play
                            local v437 = {volume = 0.35}

                            if v393 then
                                pitch = 0.85
                            else
                                pitch = 1
                            end

                            v437.pitch = pitch
                            play("Whoosh", v437)

                            for _, v439 in {instance11, instance12, parent4, instance9} do
                                v439.AutoLocalize = v394 == nil
                                v439.Text = v379
                                v439.TextTransparency = 1
                                v439.Position = UDim2.fromOffset(0, 0)
                            end
                        end

                        instance9.TextColor3 = theme.Lighten(v377, 0.35)
                        instance12.Position = UDim2.fromOffset(0, 7)

                        do
                            local newColorSequence = ColorSequence.new
                            local text = colors.Text
                            local lighten = theme.Lighten
                            local v443 = v392 and 0.55 or 0.7
                            ui5.Color = newColorSequence(text, lighten(v377, v443))
                            instance13.Offset = Vector2.new(-1, 0)
                            instance10.Scale = v404
                            instance5.Position = UDim2.new()

                            if v394 then
                                do
                                    local v444 = a375
                                    local v445 = not v393

                                    local function ceremonyImpact(a447)
                                        --[[
                                          name: ceremonyImpact
                                          line: 1012
                                          upvalues:
                                            v444 (copy, index: 1)
                                            ui4 (copy, index: 2)
                                            ui6 (copy, index: 3)
                                            ui7 (copy, index: 4)
                                            v404 (copy, index: 5)
                                            v445 (copy, index: 6)
                                            tweenService (copy, index: 7)
                                            pace (ref,  index: 8)
                                            count (ref,  index: 9)
                                            parent3 (copy, index: 10)
                                            random (copy, index: 11)
                                            runService (copy, index: 12)
                                            instance9 (copy, index: 13)
                                            instance10 (copy, index: 14)
                                            v394 (copy, index: 15)
                                            v151 (copy, index: 16)
                                            theme (copy, index: 17)
                                            v377 (copy, index: 18)
                                            burst (copy, index: 19)
                                            colors (copy, index: 20)
                                            instance5 (copy, index: 21)
                                            instance4 (copy, index: 22)
                                            v402 (copy, index: 23)
                                            v403 (copy, index: 24)
                                            volume (copy, index: 25)
                                            result (ref,  index: 26)
                                        ]]
                                        local kind = v444.kind

                                        for _, instance in {ui4, ui6, ui7} do
                                            instance.Scale = v404 * ((kind ~= "flawless" and (v445 and 1.1 or 1.05))
                                                or 1.03)
                                            local propertyTable = {Scale = v404}
                                            local back = Enum.EasingStyle.Back
                                            local newTweenInfo = TweenInfo.new
                                            local v454 = pace * 0.26
                                            local easingStyle = back or Enum.EasingStyle.Quint
                                            tweenService:Create(instance, newTweenInfo(v454, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                        end

                                        if kind ~= "flawless" then
                                            local v456 = v445 and (kind ~= "clutch" and 10 or 13) or 3
                                            local v457 = kind ~= "clutch" and 0.24 or 0.32
                                            local v458 = count

                                            task.spawn(
                                                function()
                                                    --[[
                                                      line: 705
                                                      upvalues:
                                                        v457 (copy, index: 1)
                                                        pace (ref,  index: 2)
                                                        v458 (copy, index: 3)
                                                        count (ref,  index: 4)
                                                        parent3 (copy, index: 5)
                                                        random (copy, index: 6)
                                                        v456 (copy, index: 7)
                                                        runService (copy, index: 8)
                                                    ]]
                                                    local timestamp = os.clock()

                                                    while os.clock() - timestamp < v457 * pace and v458 == count do
                                                        local v460 = 1 - (os.clock() - timestamp) / (v457 * pace)
                                                        parent3.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * v456) * v460, (random:NextNumber(-1, 1) * v456) * v460)
                                                        runService.RenderStepped:Wait()
                                                    end

                                                    parent3.Position = UDim2.new()
                                                end
                                            )
                                        end

                                        instance9.MaxVisibleGraphemes = -1
                                        instance9.TextTransparency = v445 and 0.2 or 0.55
                                        instance10.Scale = v404 * 1.02
                                        local propertyTable = {}
                                        local v462 = v445 and 1.32 or 1.18
                                        propertyTable.Scale = v404 * v462
                                        local quart = Enum.EasingStyle.Quart
                                        local newTweenInfo = TweenInfo.new
                                        local v465 = pace * 0.6
                                        local easingStyle = quart or Enum.EasingStyle.Quint
                                        tweenService:Create(instance10, newTweenInfo(v465, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                        local propertyTable2 = {TextTransparency = 1}
                                        local v468 = Enum.EasingStyle.Quad
                                        local newTweenInfo2 = TweenInfo.new
                                        local v470 = pace * 0.6
                                        local v471 = v468 or Enum.EasingStyle.Quint
                                        tweenService:Create(instance9, newTweenInfo2(v470, v471, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
                                        local x = v394.width * v404

                                        if kind ~= "flawless" then
                                            local v473 = v445 and (kind ~= "clutch" and 44 or 50) or 14
                                            local v474 = if v445 then theme.Lighten(v377, 0.25) else v377:Lerp(colors.Void, 0.3)
                                            local y = 80 * v404
                                            local speed = v445 and 1500 or 700
                                            burst(v473, v474, x, y, speed)
                                        else
                                            v151.Pace = pace
                                            local v477 = v445 and 28 or 12
                                            v151:Burst(v477, {mode = "box", kind = "sparkle", size = 32, speed = 240, whiteChance = 0.45, grav = -60, drag = 1.5, lifeMult = 1.7, box = Vector2.new(x, 70 * v404), color = theme.Lighten(v377, 0.45), white = theme.Lighten(v377, 0.72)})
                                        end

                                        instance5.ImageColor3 = theme.Lighten(v377, 0.3)
                                        v468 = UDim2.fromOffset
                                        local v478 = if kind ~= "flawless" and kind ~= "clutch" then a447 else 0
                                        instance5.Position = v468(v478, 0)
                                        instance5.Size = UDim2.fromOffset(120, 120)
                                        instance5.ImageTransparency = v445 and 0.2 or 0.55
                                        local propertyTable3 = {ImageTransparency = 1, Size = UDim2.fromOffset(1500, 1500)}
                                        local quart2 = Enum.EasingStyle.Quart
                                        local newTweenInfo3 = TweenInfo.new
                                        local v482 = pace * 0.65
                                        local easingStyle2 = quart2 or Enum.EasingStyle.Quint
                                        tweenService:Create(instance5, newTweenInfo3(v482, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()
                                        instance4.ImageColor3 = v377
                                        instance4.Size = UDim2.fromOffset(v402 * 0.45, v403 * 1.6)
                                        instance4.ImageTransparency = v445 and 0.3 or 0.6
                                        local propertyTable4 = {ImageTransparency = 1, Size = UDim2.fromOffset(v402 * 0.7, v403 * 2.4)}
                                        local quad = Enum.EasingStyle.Quad
                                        local newTweenInfo4 = TweenInfo.new
                                        local v487 = pace * 0.8
                                        local easingStyle3 = quad or Enum.EasingStyle.Quint
                                        tweenService:Create(instance4, newTweenInfo4(v487, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable4):Play()

                                        if kind == "ace" then
                                            local v489 = {pitch = 1.16, volume = volume}

                                            if result then
                                                pcall(result.Play, "Match/Elimination", nil, v489)
                                            end

                                            local v490 = {volume = volume}

                                            if result then
                                                pcall(result.Play, "Kill_Triple", nil, v490)
                                            end
                                        elseif kind == "teamace" then
                                            local v491 = {pitch = 1.2, volume = volume}

                                            if result then
                                                pcall(result.Play, "Kill_Ally", nil, v491)
                                            end

                                            local v492 = {volume = volume}

                                            if result then
                                                pcall(result.Play, "Kill_Triple", nil, v492)
                                            end
                                        elseif kind == "clutch" then
                                            local v493 = {volume = volume}

                                            if result then
                                                pcall(result.Play, "Match/Final_Round", nil, v493)
                                            end
                                        else
                                            local v494 = {volume = volume}

                                            if result then
                                                pcall(result.Play, "UI/Card_Reveal", nil, v494)
                                            end
                                        end
                                    end

                                    if v394.style == "stamp" then
                                        do
                                            local v495 = {}

                                            for index = math.max(v394.lead, 1), #v394.ends do
                                                table.insert(v495, index)
                                            end

                                            v382 = 0.1

                                            for _, v498 in {ui4, ui6, ui7} do
                                                v498.Scale = v404
                                            end

                                            for _, v500 in {instance11, instance12, parent4, instance9} do
                                                v500.MaxVisibleGraphemes = 0
                                            end

                                            do
                                                local v501 = 0
                                                local v502
                                                v383, v383 = v382, v382

                                                for v503, v504 in v495 do
                                                    local maxVisibleGraphemes = v394.ends[v504]
                                                    v502 = v503 == 1 and 1 < v504
                                                    local v506 = v503 == #v495

                                                    do
                                                        local v507 = v501

                                                        local v508 = function()
                                                            --[[
                                                              line: 1098
                                                              upvalues:
                                                                v391 (copy, index: 1)
                                                                count (ref,  index: 2)
                                                                instance11 (copy, index: 3)
                                                                instance12 (copy, index: 4)
                                                                parent4 (copy, index: 5)
                                                                maxVisibleGraphemes (copy, index: 6)
                                                                v394 (copy, index: 7)
                                                                v507 (copy, index: 8)
                                                                v504 (copy, index: 9)
                                                                v404 (copy, index: 10)
                                                                v502 (copy, index: 11)
                                                                tweenService (copy, index: 12)
                                                                pace (ref,  index: 13)
                                                                ui4 (copy, index: 14)
                                                                ui6 (copy, index: 15)
                                                                v506 (copy, index: 16)
                                                                ceremonyImpact (copy, index: 17)
                                                                v445 (copy, index: 18)
                                                                parent3 (copy, index: 19)
                                                                random (copy, index: 20)
                                                                runService (copy, index: 21)
                                                                pointBurst (copy, index: 22)
                                                                theme (copy, index: 23)
                                                                v377 (copy, index: 24)
                                                                colors (copy, index: 25)
                                                                instance5 (copy, index: 26)
                                                                v444 (copy, index: 27)
                                                                volume (copy, index: 28)
                                                                v503 (copy, index: 29)
                                                                result (ref,  index: 30)
                                                            ]]
                                                            if v391 ~= count then
                                                                return
                                                            end

                                                            for _, v510 in {instance11, instance12, parent4} do
                                                                v510.MaxVisibleGraphemes = maxVisibleGraphemes
                                                            end

                                                            local v511 = v394
                                                            local centreKey = v507 + 1
                                                            local centre = v511.centres[centreKey] or 0
                                                            local v514 = v511.centres[v504] or v511.width
                                                            local x = ((centre + v514) / 2 - (v511.width / 2)) * v404

                                                            if v502 then
                                                                instance11.TextTransparency = 1
                                                                instance12.TextTransparency = 1
                                                                local propertyTable = {TextTransparency = 0}
                                                                local quad = Enum.EasingStyle.Quad
                                                                local newTweenInfo = TweenInfo.new
                                                                local v519 = pace * 0.12
                                                                local easingStyle = quad or Enum.EasingStyle.Quint
                                                                tweenService:Create(instance11, newTweenInfo(v519, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                                                local propertyTable2 = {TextTransparency = 0.55}
                                                                local quad2 = Enum.EasingStyle.Quad
                                                                local newTweenInfo2 = TweenInfo.new
                                                                local v524 = pace * 0.18
                                                                local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                                                tweenService:Create(instance12, newTweenInfo2(v524, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()

                                                                for _, instance in {ui4, ui6} do
                                                                    instance.Scale = v404 * 1.12
                                                                    local propertyTable3 = {Scale = v404}
                                                                    local quint = Enum.EasingStyle.Quint
                                                                    local newTweenInfo3 = TweenInfo.new
                                                                    local v531 = pace * 0.2
                                                                    local quint2 = quint or Enum.EasingStyle.Quint
                                                                    local tween = tweenService:Create(instance, newTweenInfo3(v531, quint2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3)
                                                                    tween:Play()
                                                                end

                                                                return
                                                            end

                                                            instance11.TextTransparency = 0
                                                            instance12.TextTransparency = 0.55

                                                            if v506 then
                                                                ceremonyImpact(x)
                                                                return
                                                            end

                                                            for _, instance in {ui4, ui6} do
                                                                local easingStyle
                                                                instance.Scale = v404 * 1.06
                                                                local propertyTable = {Scale = v404}
                                                                local back = Enum.EasingStyle.Back
                                                                local newTweenInfo = TweenInfo.new
                                                                local v540 = pace * 0.14
                                                                easingStyle = if const back2 = back then back2 else Enum.EasingStyle.Quint
                                                                local tween = tweenService:Create(instance, newTweenInfo(v540, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
                                                                tween:Play()
                                                            end

                                                            local v543 = v445 and 5 or 2
                                                            local v544 = count
                                                            local v545 = 0.12

                                                            task.spawn(
                                                                function()
                                                                    --[[
                                                                      line: 705
                                                                      upvalues:
                                                                        v545 (copy, index: 1)
                                                                        pace (ref,  index: 2)
                                                                        v544 (copy, index: 3)
                                                                        count (ref,  index: 4)
                                                                        parent3 (copy, index: 5)
                                                                        random (copy, index: 6)
                                                                        v543 (copy, index: 7)
                                                                        runService (copy, index: 8)
                                                                    ]]
                                                                    local timestamp = os.clock()

                                                                    while os.clock() - timestamp < v545 * pace
                                                                        and v544 == count
                                                                    do
                                                                        local v547 = 1 - (os.clock() - timestamp) / (v545 * pace)
                                                                        parent3.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * v543) * v547, (random:NextNumber(-1, 1) * v543) * v547)
                                                                        runService.RenderStepped:Wait()
                                                                    end

                                                                    parent3.Position = UDim2.new()
                                                                end
                                                            )

                                                            local v548 = v445 and 12 or 5
                                                            local v549 = if v445 then theme.Lighten(v377, 0.3) else v377:Lerp(colors.Void, 0.3)
                                                            local speed = v445 and 950 or 500
                                                            pointBurst(v548, v549, x, 0, speed, {jitter = 34 * v404, white = theme.Lighten(v377, 0.7)})
                                                            instance5.ImageColor3 = theme.Lighten(v377, 0.35)
                                                            instance5.Position = UDim2.fromOffset(x, 0)
                                                            instance5.Size = UDim2.fromOffset(60, 60)
                                                            instance5.ImageTransparency = v445 and 0.3 or 0.6
                                                            local propertyTable = {ImageTransparency = 1, Size = UDim2.fromOffset(380, 380)}
                                                            local quart = Enum.EasingStyle.Quart
                                                            local newTweenInfo = TweenInfo.new
                                                            local v554 = pace * 0.32
                                                            local easingStyle = quart or Enum.EasingStyle.Quint
                                                            tweenService:Create(instance5, newTweenInfo(v554, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()

                                                            if v444.kind ~= "teamace" then
                                                                v543 = "Match/Elimination"
                                                            else
                                                                local _ = "Kill_Ally"
                                                            end

                                                            local v557 = {volume = volume * 0.9, pitch = 0.9 + (0.08 * v503)}

                                                            if result then
                                                                pcall(result.Play, v543, nil, v557)
                                                            end
                                                        end

                                                        task.delay(v383 * pace, v508)
                                                    end

                                                    v501 = v504
                                                    local v558 = v502 and 0.2 or 0.15

                                                    do
                                                        local v559 = v383 + v558
                                                        v383 = v559
                                                    end
                                                end
                                            end
                                        end
                                    elseif v394.style == "hold" then
                                        local backgroundTransparency
                                        v382 = 0.02

                                        do
                                            local scale = v404 * 1.45

                                            for _, instance41 in {ui4, ui6, ui7} do
                                                instance41.Scale = v404 * 2.1
                                                tw(instance41, 0.34, {Scale = scale}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v382)
                                            end
                                        end

                                        tw(instance11, 0.3, {TextTransparency = 0.62}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v382)
                                        instance.BackgroundTransparency = 1

                                        do
                                            local propertyTable5 = {}

                                            if v445 then
                                                backgroundTransparency = 0.72
                                            else
                                                backgroundTransparency = 0.8
                                            end

                                            propertyTable5.BackgroundTransparency = backgroundTransparency
                                            local quad2 = Enum.EasingStyle.Quad

                                            do
                                                local newTweenInfo3 = TweenInfo.new
                                                local v567 = pace * 0.3
                                                local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                                tweenService:Create(instance, newTweenInfo3(v567, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable5):Play()

                                                do
                                                    local v569 = {volume = volume}

                                                    if result then
                                                        pcall(result.Play, "Match/Final_Heartbeat", nil, v569)
                                                    end
                                                end
                                            end
                                        end

                                        for _, v571 in {{0.04, 0.02}, {0.26, 0.08}} do
                                            do
                                                local v572 = v571[1]

                                                local v573 = function()
                                                    --[[
                                                      line: 1154
                                                      upvalues:
                                                        v391 (copy, index: 1)
                                                        count (ref,  index: 2)
                                                        instance3 (copy, index: 3)
                                                        v571 (copy, index: 4)
                                                        imageTransparency2 (copy, index: 5)
                                                        tweenService (copy, index: 6)
                                                        pace (ref,  index: 7)
                                                    ]]
                                                    if v391 == count then
                                                        instance3.ImageTransparency = v571[2]
                                                        local propertyTable = {ImageTransparency = imageTransparency2}
                                                        local quad = Enum.EasingStyle.Quad
                                                        local newTweenInfo = TweenInfo.new
                                                        local v577 = pace * 0.18
                                                        local easingStyle = quad or Enum.EasingStyle.Quint
                                                        local tween = tweenService:Create(instance3, newTweenInfo(v577, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
                                                        tween:Play()
                                                    end
                                                end

                                                task.delay(v572 * pace, v573)
                                            end
                                        end

                                        do
                                            local v580 = function()
                                                --[[
                                                  line: 1163
                                                  upvalues:
                                                    v391 (copy, index: 1)
                                                    count (ref,  index: 2)
                                                    ui4 (copy, index: 3)
                                                    ui6 (copy, index: 4)
                                                    ui7 (copy, index: 5)
                                                    v404 (copy, index: 6)
                                                    tweenService (copy, index: 7)
                                                    pace (ref,  index: 8)
                                                    instance11 (copy, index: 9)
                                                    instance12 (copy, index: 10)
                                                ]]
                                                if v391 ~= count then
                                                    return
                                                end

                                                for _, instance in {ui4, ui6, ui7} do
                                                    local propertyTable = {Scale = v404}
                                                    local quint = Enum.EasingStyle.Quint
                                                    local inValue = Enum.EasingDirection.In
                                                    local newTweenInfo = TweenInfo.new
                                                    local v587 = pace * 0.12
                                                    local quint2 = quint or Enum.EasingStyle.Quint
                                                    local easingDirection = inValue or Enum.EasingDirection.Out
                                                    local tween = tweenService:Create(instance, newTweenInfo(v587, quint2, easingDirection, 0, false, 0 * pace), propertyTable)
                                                    tween:Play()
                                                end

                                                local propertyTable = {TextTransparency = 0}
                                                local quad = Enum.EasingStyle.Quad
                                                local inValue = Enum.EasingDirection.In
                                                local newTweenInfo = TweenInfo.new
                                                local v595 = pace * 0.1
                                                local easingStyle = quad or Enum.EasingStyle.Quint
                                                local easingDirection = inValue or Enum.EasingDirection.Out
                                                tweenService:Create(instance11, newTweenInfo(v595, easingStyle, easingDirection, 0, false, 0 * pace), propertyTable):Play()
                                                local propertyTable2 = {TextTransparency = 0.55}
                                                local quad2 = Enum.EasingStyle.Quad
                                                local inValue2 = Enum.EasingDirection.In
                                                newTweenInfo = TweenInfo.new
                                                local v601 = pace * 0.12
                                                local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                                local easingDirection2 = inValue2 or Enum.EasingDirection.Out
                                                tweenService:Create(instance12, newTweenInfo(v601, easingStyle2, easingDirection2, 0, false, 0 * pace), propertyTable2):Play()
                                            end

                                            task.delay(pace * 0.42, v580)
                                        end

                                        v383 = 0.54

                                        do
                                            local v604 = function()
                                                --[[
                                                  line: 1174
                                                  upvalues:
                                                    v391 (copy, index: 1)
                                                    count (ref,  index: 2)
                                                    instance (copy, index: 3)
                                                    tweenService (copy, index: 4)
                                                    pace (ref,  index: 5)
                                                    ceremonyImpact (copy, index: 6)
                                                ]]
                                                if v391 == count then
                                                    local propertyTable = {BackgroundTransparency = 1}
                                                    local quad = Enum.EasingStyle.Quad
                                                    local newTweenInfo = TweenInfo.new
                                                    local v608 = pace * 0.35
                                                    local easingStyle = quad or Enum.EasingStyle.Quint
                                                    local tween = tweenService:Create(instance, newTweenInfo(v608, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
                                                    tween:Play()
                                                    ceremonyImpact(0)
                                                end
                                            end

                                            task.delay(v383 * pace, v604)
                                        end
                                    else
                                        v382 = 0.08

                                        for _, instance42 in {ui4, ui6, ui7} do
                                            instance42.Scale = v404 * 1.28
                                            tw(instance42, 0.42, {Scale = v404}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, v382)
                                        end

                                        tw(instance11, 0.22, {TextTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v382)
                                        tw(instance12, 0.3, {TextTransparency = 0.55}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v382)
                                        v383 = v382 + 0.24

                                        do
                                            local v613 = function()
                                                --[[
                                                  line: 1190
                                                  upvalues:
                                                    v391 (copy, index: 1)
                                                    count (ref,  index: 2)
                                                    ceremonyImpact (copy, index: 3)
                                                    instance17 (copy, index: 4)
                                                    theme (copy, index: 5)
                                                    v377 (copy, index: 6)
                                                    v402 (copy, index: 7)
                                                    v403 (copy, index: 8)
                                                    v445 (copy, index: 9)
                                                    tweenService (copy, index: 10)
                                                    pace (ref,  index: 11)
                                                ]]
                                                if v391 ~= count then
                                                    return
                                                end

                                                ceremonyImpact(0)
                                                instance17.ImageColor3 = theme.Lighten(v377, 0.55)
                                                instance17.Position = UDim2.fromOffset(-v402 * 0.32, (-v403 / 2) + 4)
                                                instance17.ImageTransparency = v445 and 0.25 or 0.6
                                                local propertyTable = {Position = UDim2.fromOffset(v402 * 0.32, (-v403 / 2) + 4)}
                                                local quad = Enum.EasingStyle.Quad
                                                local inOut = Enum.EasingDirection.InOut
                                                local newTweenInfo = TweenInfo.new
                                                local v618 = pace * 0.75
                                                local easingStyle = quad or Enum.EasingStyle.Quint
                                                local easingDirection = inOut or Enum.EasingDirection.Out
                                                tweenService:Create(instance17, newTweenInfo(v618, easingStyle, easingDirection, 0, false, 0 * pace), propertyTable):Play()
                                                local propertyTable2 = {ImageTransparency = 1}
                                                local quad2 = Enum.EasingStyle.Quad
                                                local inValue = Enum.EasingDirection.In
                                                local newTweenInfo2 = TweenInfo.new
                                                local v625 = pace * 0.3
                                                local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                                local easingDirection2 = inValue or Enum.EasingDirection.Out
                                                tweenService:Create(instance17, newTweenInfo2(v625, easingStyle2, easingDirection2, 0, false, 0.5 * pace), propertyTable2):Play()
                                            end

                                            task.delay(v383 * pace, v613)
                                        end
                                    end
                                end
                            else
                                do
                                    local v628 = v393 and 1.12 or 1.75
                                    ui4.Scale = v404 * v628
                                    ui6.Scale = v404 * v628
                                    ui7.Scale = v404 * v628
                                    local v629 = v393 and 0.5 or 0.26
                                    local easingStyle3 = if v393 then Enum.EasingStyle.Quint else Enum.EasingStyle.Back
                                    v382 = v393 and 0.1 or 0.08

                                    for _, instance43 in {ui4, ui6, ui7} do
                                        tw(instance43, v629, {Scale = v404}, easingStyle3, Enum.EasingDirection.Out, v382)
                                    end
                                end

                                do
                                    tw(instance11, 0.12, {TextTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v382)
                                    tw(instance12, 0.2, {TextTransparency = 0.55}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v382)
                                    local v633 = v393 and 0.3 or 0.2
                                    v383 = v382 + v633

                                    do
                                        local v634 = function()
                                            --[[
                                              line: 968
                                              upvalues:
                                                v391 (copy, index: 1)
                                                count (ref,  index: 2)
                                                v393 (copy, index: 3)
                                                ui4 (copy, index: 4)
                                                ui6 (copy, index: 5)
                                                ui7 (copy, index: 6)
                                                v404 (copy, index: 7)
                                                tweenService (copy, index: 8)
                                                pace (ref,  index: 9)
                                                visible (copy, index: 10)
                                                parent3 (copy, index: 11)
                                                random (copy, index: 12)
                                                runService (copy, index: 13)
                                                instance9 (copy, index: 14)
                                                instance10 (copy, index: 15)
                                                v379 (copy, index: 16)
                                                burst (copy, index: 17)
                                                theme (copy, index: 18)
                                                v377 (copy, index: 19)
                                                instance5 (copy, index: 20)
                                                instance4 (copy, index: 21)
                                                v402 (copy, index: 22)
                                                v403 (copy, index: 23)
                                                colors (copy, index: 24)
                                            ]]
                                            if v391 ~= count then
                                                return
                                            end

                                            if v393 then
                                                instance4.ImageColor3 = v377:Lerp(colors.Void, 0.4)
                                                instance4.Size = UDim2.fromOffset(v402 * 0.5, v403 * 1.8)
                                                instance4.ImageTransparency = 0.6
                                                local propertyTable = {ImageTransparency = 1}
                                                local quad = Enum.EasingStyle.Quad
                                                local newTweenInfo = TweenInfo.new
                                                local v638 = pace * 1.2
                                                local easingStyle = quad or Enum.EasingStyle.Quint
                                                tweenService:Create(instance4, newTweenInfo(v638, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()

                                                if visible then
                                                    local options = {sparkChance = 0, grav = 520, drag = 1.2, base = 0.35, lifeMult = 1.6}
                                                    burst(10, v377:Lerp(colors.Void, 0.3), 700, 80, 260, options)
                                                end

                                                return
                                            end

                                            for _, instance in {ui4, ui6, ui7} do
                                                instance.Scale = v404 * 1.07
                                                local propertyTable = {Scale = v404}
                                                local back = Enum.EasingStyle.Back
                                                local newTweenInfo = TweenInfo.new
                                                local v646 = pace * 0.22
                                                local easingStyle = back or Enum.EasingStyle.Quint
                                                local tween = tweenService:Create(instance, newTweenInfo(v646, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable)
                                                tween:Play()
                                            end

                                            local v649 = visible and 9 or 6
                                            local v650 = count
                                            local v651 = 0.22

                                            task.spawn(
                                                function()
                                                    --[[
                                                      line: 705
                                                      upvalues:
                                                        v651 (copy, index: 1)
                                                        pace (ref,  index: 2)
                                                        v650 (copy, index: 3)
                                                        count (ref,  index: 4)
                                                        parent3 (copy, index: 5)
                                                        random (copy, index: 6)
                                                        v649 (copy, index: 7)
                                                        runService (copy, index: 8)
                                                    ]]
                                                    local timestamp = os.clock()

                                                    while os.clock() - timestamp < v651 * pace and v650 == count do
                                                        local v653 = 1 - (os.clock() - timestamp) / (v651 * pace)
                                                        parent3.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * v649) * v653, (random:NextNumber(-1, 1) * v649) * v653)
                                                        runService.RenderStepped:Wait()
                                                    end

                                                    parent3.Position = UDim2.new()
                                                end
                                            )

                                            instance9.TextTransparency = 0.25
                                            instance10.Scale = v404 * 1.02
                                            local propertyTable = {Scale = v404 * 1.28}
                                            local quart = Enum.EasingStyle.Quart
                                            local newTweenInfo = TweenInfo.new
                                            local v657 = pace * 0.55
                                            local easingStyle = quart or Enum.EasingStyle.Quint
                                            tweenService:Create(instance10, newTweenInfo(v657, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                            local propertyTable2 = {TextTransparency = 1}
                                            local quad = Enum.EasingStyle.Quad
                                            local newTweenInfo2 = TweenInfo.new
                                            local v662 = pace * 0.55
                                            local easingStyle2 = quad or Enum.EasingStyle.Quint
                                            tweenService:Create(instance9, newTweenInfo2(v662, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
                                            local x = #v379 * 43 * v404
                                            local v665 = visible and 48 or 34
                                            local color = theme.Lighten(v377, 0.25)
                                            local y = 80 * v404
                                            local speed = visible and 1400 or 1150
                                            burst(v665, color, x, y, speed)
                                            instance5.ImageColor3 = theme.Lighten(v377, 0.3)
                                            instance5.Size = UDim2.fromOffset(120, 120)
                                            instance5.ImageTransparency = 0.25
                                            local propertyTable3 = {ImageTransparency = 1}
                                            local udim2FromOffset = UDim2.fromOffset
                                            local v671 = visible and 1700 or 1200
                                            local v672 = visible and 1700 or 1200
                                            propertyTable3.Size = udim2FromOffset(v671, v672)
                                            local quart2 = Enum.EasingStyle.Quart
                                            local newTweenInfo3 = TweenInfo.new
                                            local v675 = pace * 0.6
                                            local easingStyle3 = quart2 or Enum.EasingStyle.Quint
                                            tweenService:Create(instance5, newTweenInfo3(v675, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()
                                            instance4.ImageColor3 = v377
                                            instance4.Size = UDim2.fromOffset(v402 * 0.45, v403 * 1.6)
                                            instance4.ImageTransparency = 0.35
                                            local propertyTable4 = {ImageTransparency = 1, Size = UDim2.fromOffset(v402 * 0.7, v403 * 2.4)}
                                            local quad2 = Enum.EasingStyle.Quad
                                            local newTweenInfo4 = TweenInfo.new
                                            local v680 = pace * 0.7
                                            local easingStyle4 = quad2 or Enum.EasingStyle.Quint
                                            tweenService:Create(instance4, newTweenInfo4(v680, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable4):Play()
                                        end

                                        task.delay(v383 * pace, v634)
                                    end
                                end
                            end
                        end

                        if v394 then
                            v384 = v383 + 0.08
                        else
                            local v682 = v393 and 0.55 or 0.34
                            v384 = v382 + v682
                        end

                        do
                            local v683 = v405 ~= "shine" and (v393 and 0.9 or 0.55) or 0.85

                            do
                                local v684 = function()
                                    --[[
                                      line: 1208
                                      upvalues:
                                        v391 (copy, index: 1)
                                        count (ref,  index: 2)
                                        parent4 (copy, index: 3)
                                        v393 (copy, index: 4)
                                        instance13 (copy, index: 5)
                                        v683 (copy, index: 6)
                                        tweenService (copy, index: 7)
                                        pace (ref,  index: 8)
                                    ]]
                                    if v391 ~= count then
                                        return
                                    end

                                    parent4.MaxVisibleGraphemes = -1
                                    parent4.TextTransparency = v393 and 0.55 or 0
                                    instance13.Offset = Vector2.new(-1, 0)
                                    local propertyTable = {Offset = Vector2.new(1, 0)}
                                    local quad = Enum.EasingStyle.Quad
                                    local inOut = Enum.EasingDirection.InOut
                                    local newTweenInfo = TweenInfo.new
                                    local v689 = v683 * pace
                                    local easingStyle = quad or Enum.EasingStyle.Quint
                                    local easingDirection = inOut or Enum.EasingDirection.Out
                                    tweenService:Create(instance13, newTweenInfo(v689, easingStyle, easingDirection, 0, false, 0 * pace), propertyTable):Play()
                                    local v692 = v683 + 0.05

                                    local v693 = function()
                                        --[[
                                          line: 1216
                                          upvalues:
                                            v391 (copy, index: 1)
                                            count (ref,  index: 2)
                                            parent4 (copy, index: 3)
                                        ]]
                                        if v391 == count then
                                            parent4.TextTransparency = 1
                                        end
                                    end

                                    task.delay(v692 * pace, v693)
                                end

                                task.delay(v384 * pace, v684)
                            end
                        end

                        do
                            local v694 = -v403 / 2 - 8
                            instance14.AutoLocalize = a376 == nil

                            if a376 then
                                text2 = if v392 then a23.Loc.T("GUN GAME CHAMPION") else a23.Loc.T(string.upper((tostring(a376.winnerName
                                    or "?"))) .. " WINS")
                            elseif visible then
                                text2 = v392 and "MATCH WON" or v393 and "MATCH LOST" or "MATCH DRAWN"
                            elseif v394 then
                                text2 = v392 and "ROUND WON" or "ROUND LOST"
                            else
                                text2 = string.format("ROUND %d", a373 or 1)
                            end

                            instance14.Text = text2
                            instance14.TextColor3 = if v392 then theme.Lighten(v377, 0.45) else colors.TextDim
                            instance14.Position = UDim2.fromOffset(0, v694 + 14)
                            instance14.TextTransparency = 1
                            instance14.Visible = v395 == nil and (visible or not compact)
                            tw(instance14, 0.3, {TextTransparency = 0, Position = UDim2.fromOffset(0, v694)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, v382 + 0.3)
                            instance15.Transparency = 1
                            tw(instance15, 0.3, {Transparency = 0.5}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, v382 + 0.3)
                        end

                        local v695 = v403 / 2
                        local v696 = compact and 8 or 10

                        do
                            local v697 = v695 + v696

                            if v394 and a375 then
                                do
                                    do
                                        local v698
                                        local v699 = a375

                                        do
                                            local v700 = v383 + 0.12
                                            local named = v394.named

                                            if named then
                                                do
                                                    v698 = {}
                                                    local v702 = if v699.id then state.FindMember(v699.id) else nil
                                                    v698[1] = v702
                                                        or {userId = false, id = v699.id or "", name = v699.name
                                                            or ""}
                                                end
                                            else
                                                local team = v699.team
                                                local match = state.Match
                                                local team2 = match and match.teams and match.teams[team]
                                                v698 = team2 and team2.members or {}
                                            end

                                            local v706
                                            local alpha3
                                            local backgroundTransparency

                                            do
                                                local transparency

                                                for v710, v711 in v117 do
                                                    do
                                                        local v712 = v698[v710]
                                                        v711.holder.Visible = v712 ~= nil
                                                        v711.scale.Scale = 0

                                                        if v712 then
                                                            v711.stroke.Color = if v393 then v377:Lerp(colors.Void, 0.2) else v377

                                                            local v713 = v700 + (v710 - 1) * 0.06
                                                            tw(v711.scale, 0.4, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, v713)
                                                            local img = v711.img
                                                            local color3 = if v393 then Color3.fromRGB(200, 200, 200) else Color3.new(1, 1, 1)
                                                            portraitWhenGrown(img, v712, color3, v713 + 0.42, v391)
                                                        end
                                                    end
                                                end

                                                instance36.Visible = named

                                                if named then
                                                    v706 = a375.name

                                                    if not v706 then
                                                        local name = v698[1] and v698[1].name or ""
                                                        v706 = tostring(name)
                                                    end
                                                else
                                                    v706 = ""
                                                end

                                                instance36.Text = v706
                                                instance36.TextTransparency = 1
                                                instance37.Transparency = 1
                                                tw(instance36, 0.3, {TextTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v700 + 0.06)
                                                tw(instance37, 0.3, {Transparency = 0.35}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v700 + 0.06)
                                                instance38.Visible = a375.kind == "clutch" and 2 <= a375.vs
                                                instance39.Text = "1v" .. tostring(a375.vs)

                                                do
                                                    local void3 = colors.Void

                                                    if v393 then
                                                        alpha3 = 0.45
                                                    else
                                                        alpha3 = 0.15
                                                    end

                                                    instance38.BackgroundColor3 = v377:Lerp(void3, alpha3)
                                                    instance38.BackgroundTransparency = 1
                                                    instance39.TextTransparency = 1
                                                    instance40.Scale = 0.6
                                                    tw(instance38, 0.22, {BackgroundTransparency = 0.05}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v700 + 0.18)
                                                    tw(instance39, 0.22, {TextTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v700 + 0.18)
                                                    tw(instance40, 0.35, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, v700 + 0.18)
                                                end

                                                do
                                                    local newUDim = UDim.new
                                                    local v719 = named and 24 or 6
                                                    v108.PaddingRight = newUDim(0, v719)
                                                    v108.PaddingLeft = UDim.new(0, 6)
                                                    instance18.BackgroundTransparency = 1
                                                    instance19.Color = v377
                                                    instance19.Transparency = 1
                                                end

                                                do
                                                    local propertyTable15 = {}

                                                    if v393 then
                                                        backgroundTransparency = 0.3
                                                    else
                                                        backgroundTransparency = 0.35
                                                    end

                                                    propertyTable15.BackgroundTransparency = backgroundTransparency
                                                    tw(instance18, 0.3, propertyTable15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v700)
                                                end

                                                do
                                                    local propertyTable16 = {}

                                                    if v393 then
                                                        transparency = 0.75
                                                    else
                                                        transparency = 0.55
                                                    end

                                                    propertyTable16.Transparency = transparency
                                                    tw(instance19, 0.3, propertyTable16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v700)
                                                    instance18.Position = UDim2.fromOffset(0, v697 + 14)
                                                    instance18.Visible = true
                                                    tw(instance18, 0.4, {Position = UDim2.fromOffset(0, v697)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, v700)
                                                end
                                            end
                                        end
                                    end
                                end
                            end

                            parent5.Visible = not (v394 and compact) and (a376 == nil)

                            if v394 then
                                v386 = v697 + 60 + 8
                            else
                                local v722 = v403 / 2
                                local v723 = compact and not visible and 0 or 6
                                v386 = v722 + v723
                            end
                        end

                        do
                            local v724 = if v394 then v383 + 0.24 else v382 + 0.38
                            ui8.Scale = visible and 1.3 or 1
                            parent5.Position = UDim2.fromOffset(0, v386 + 16)

                            do
                                local ally = colors.Ally
                                instance30.Text = tostring(a371)
                                instance30.Position = UDim2.new()
                                instance30.TextColor3 = ally
                            end

                            instance30.TextTransparency = 0
                            instance31.Visible = false

                            do
                                local enemy = colors.Enemy
                                instance33.Text = tostring(a372)
                                instance33.Position = UDim2.new()
                                instance33.TextColor3 = enemy
                            end

                            instance33.TextTransparency = 0
                            instance34.Visible = false

                            for _, instance44 in {instance30, instance33} do
                                instance44.TextTransparency = 1
                                tw(instance44, 0.3, {TextTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v724)
                            end

                            instance16.BackgroundTransparency = 1
                            tw(instance16, 0.3, {BackgroundTransparency = 0.2}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v724)
                            tw(parent5, 0.34, {Position = UDim2.fromOffset(0, v386)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, v724)

                            do
                                local v729 = v724 + 0.24

                                local v730 = function()
                                    --[[
                                      line: 1306
                                      upvalues:
                                        v391 (copy, index: 1)
                                        count (ref,  index: 2)
                                        a369 (copy, index: 3)
                                        a371 (copy, index: 4)
                                        rollDigit (copy, index: 5)
                                        v89 (copy, index: 6)
                                        instance30 (copy, index: 7)
                                        instance31 (copy, index: 8)
                                        instance32 (copy, index: 9)
                                        colors (copy, index: 10)
                                        a370 (copy, index: 11)
                                        a372 (copy, index: 12)
                                        v93 (copy, index: 13)
                                        instance33 (copy, index: 14)
                                        instance34 (copy, index: 15)
                                        instance35 (copy, index: 16)
                                    ]]
                                    if v391 ~= count then
                                        return
                                    end

                                    if a369 ~= a371 then
                                        rollDigit(v89, instance30, instance31, instance32, a369, colors.Ally)
                                    end

                                    if a370 ~= a372 then
                                        rollDigit(v93, instance33, instance34, instance35, a370, colors.Enemy)
                                    end
                                end

                                task.delay(v729 * pace, v730)
                            end

                            parent6.Visible = visible

                            if visible then
                                do
                                    local v731

                                    do
                                        parent6.Position = UDim2.fromOffset(0, v386 + 116)
                                        local match = state.Match
                                        local team = match and match.teams and match.teams[state.MyTeam()]

                                        if a376 then
                                            v731 = a376.podium
                                        else
                                            v731 = team and team.members or {}
                                        end
                                    end

                                    do
                                        local v734 = math.min(#v731, #v100)

                                        for v735, v736 in v100 do
                                            do
                                                local v737 = v731[v735]
                                                v736.frame.Visible = v737 ~= nil

                                                if v737 then
                                                    local v738

                                                    do
                                                        local v739
                                                        v736.name.Text = tostring((v737.name or "?"))
                                                        PlayerCard.SetTitle(v736.title, PlayerCard.TitleOf(v737))

                                                        do
                                                            local name = v736.name

                                                            if v737.id == state.MyId() then
                                                                v738 = theme.Lighten(colors.Accent, 0.2)
                                                            else
                                                                v738 = colors.Text
                                                            end

                                                            name.TextColor3 = v738
                                                        end

                                                        do
                                                            local stroke = v736.stroke

                                                            if a376 then
                                                                if v737.id == state.MyId() then
                                                                    v739 = colors.Ally
                                                                else
                                                                    v739 = if v737.id == a374 then colors.Gold else colors.Enemy
                                                                end
                                                            else
                                                                v739 = if v393 then colors.TextMuted else v377
                                                            end

                                                            stroke.Color = v739
                                                        end
                                                    end

                                                    v736.star.Visible = a374 ~= nil
                                                        and v737.id == a374
                                                        and (not v393 or a376 ~= nil)

                                                    do
                                                        local position = UDim2.new(0.5, (v735 - ((v734 + 1) / 2)) * 150, 0, 0)
                                                        v736.frame.Position = position + UDim2.fromOffset(0, 60)
                                                        ui.GetScaleObj(v736.frame).Scale = 0
                                                        tw(v736.frame, 0.5, {Position = position}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, v382 + 0.75 + (v735 * 0.09))
                                                    end

                                                    do
                                                        local propertyTable17 = {Scale = 1}
                                                        tw(ui.GetScaleObj(v736.frame), 0.5, propertyTable17, Enum.EasingStyle.Back, Enum.EasingDirection.Out, v382 + 0.75 + (v735 * 0.09))
                                                    end

                                                    local img = v736.img
                                                    local color3 = if v393 then Color3.fromRGB(170, 170, 170) else Color3.new(1, 1, 1)
                                                    portraitWhenGrown(img, v737, color3, (v382 + 0.75 + (v735 * 0.09)) + 0.52, v391)
                                                end
                                            end
                                        end
                                    end
                                end

                                if v392 then
                                    do
                                        local v746 = function()
                                            --[[
                                              line: 1346
                                              upvalues:
                                                v391 (copy, index: 1)
                                                count (ref,  index: 2)
                                                burst (copy, index: 3)
                                                colors (copy, index: 4)
                                            ]]
                                            if v391 == count then
                                                burst(22, colors.Gold, 900, 120, 700, {sparkChance = 0.3, grav = 620, drag = 1.6, lifeMult = 1.5})
                                            end
                                        end

                                        task.delay(pace * 1.05, v746)
                                    end
                                end
                            end
                        end

                        if v395 and a375 then
                            do
                                do
                                    local v747 = a375
                                    local v748 = -v403 / 2 - 6
                                    instance22.Text = v395.text
                                    local newColorSequence = ColorSequence.new
                                    local text = colors.Text
                                    local lighten = theme.Lighten
                                    local v752 = v392 and 0.5 or 0.7
                                    ui13.Color = newColorSequence(text, lighten(v377, v752))
                                    instance22.TextTransparency = 1
                                    instance23.Transparency = 1
                                    local propertyTable6 = {TextTransparency = 0}
                                    local quad3 = Enum.EasingStyle.Quad
                                    local out = Enum.EasingDirection.Out

                                    do
                                        local newTweenInfo4 = TweenInfo.new
                                        local v757 = pace * 0.25
                                        local easingStyle4 = quad3 or Enum.EasingStyle.Quint
                                        local out3 = out or Enum.EasingDirection.Out
                                        tweenService:Create(instance22, newTweenInfo4(v757, easingStyle4, out3, 0, false, 0.7 * pace), propertyTable6):Play()

                                        do
                                            local propertyTable7 = {Transparency = 0.4}
                                            local quad4 = Enum.EasingStyle.Quad
                                            local out4 = Enum.EasingDirection.Out
                                            newTweenInfo4 = TweenInfo.new
                                            local v763 = pace * 0.25
                                            local easingStyle5 = quad4 or Enum.EasingStyle.Quint
                                            local out5 = out4 or Enum.EasingDirection.Out
                                            tweenService:Create(instance23, newTweenInfo4(v763, easingStyle5, out5, 0, false, 0.7 * pace), propertyTable7):Play()
                                        end
                                    end

                                    do
                                        local named = v395.named
                                        instance24.Visible = named
                                        v144.holder.Visible = named
                                        instance25.Visible = named
                                        local v767 = named
                                        if v767 then
                                            local v768 = false
                                            v767 = if v747.kind == "clutch" then 2 <= v747.vs else v768
                                        end

                                        instance27.Visible = v767

                                        if named then
                                            instance24.BackgroundColor3 = v377
                                            instance24.BackgroundTransparency = 1
                                            local propertyTable8 = {BackgroundTransparency = 0.15}
                                            local quad5 = Enum.EasingStyle.Quad
                                            local out6 = Enum.EasingDirection.Out
                                            local newTweenInfo5 = TweenInfo.new
                                            local v773 = pace * 0.25
                                            local easingStyle6 = quad5 or Enum.EasingStyle.Quint
                                            local out7 = out6 or Enum.EasingDirection.Out
                                            tweenService:Create(instance24, newTweenInfo5(v773, easingStyle6, out7, 0, false, 0.7799999999999999 * pace), propertyTable8):Play()
                                            local v776 = if v747.id then state.FindMember(v747.id) else nil
                                            local v777 = v776
                                                or {userId = false, id = v747.id or "", name = v747.name or ""}
                                            v144.stroke.Color = if v393 then v377:Lerp(colors.Void, 0.2) else v377
                                            v144.scale.Scale = 0
                                            local scale = v144.scale
                                            local propertyTable9 = {Scale = 1}
                                            local back = Enum.EasingStyle.Back
                                            local out8 = Enum.EasingDirection.Out

                                            local newTweenInfo6 = TweenInfo.new
                                            local v783 = pace * 0.4
                                            local easingStyle7 = back or Enum.EasingStyle.Quint
                                            local out9 = out8 or Enum.EasingDirection.Out
                                            tweenService:Create(scale, newTweenInfo6(v783, easingStyle7, out9, 0, false, 0.7999999999999999 * pace), propertyTable9):Play()

                                            do
                                                local img = v144.img
                                                local color3 = if v393 then Color3.fromRGB(200, 200, 200) else Color3.new(1, 1, 1)

                                                do
                                                    local alpha4
                                                    portraitWhenGrown(img, v777, color3, 1.22, v391)

                                                    do
                                                        local v789 = v747.name or tostring((v777.name or ""))
                                                        instance25.Text = v789
                                                        instance25.TextTransparency = 1
                                                        instance26.Transparency = 1
                                                    end

                                                    do
                                                        local propertyTable10 = {TextTransparency = 0}
                                                        local quad6 = Enum.EasingStyle.Quad
                                                        local out10 = Enum.EasingDirection.Out
                                                        newTweenInfo6 = TweenInfo.new
                                                        local v793 = pace * 0.3
                                                        local easingStyle8 = quad6 or Enum.EasingStyle.Quint
                                                        local out11 = out10 or Enum.EasingDirection.Out
                                                        tweenService:Create(instance25, newTweenInfo6(v793, easingStyle8, out11, 0, false, 0.84 * pace), propertyTable10):Play()
                                                    end

                                                    do
                                                        local propertyTable11 = {Transparency = 0.35}
                                                        local quad7 = Enum.EasingStyle.Quad
                                                        local out12 = Enum.EasingDirection.Out
                                                        newTweenInfo6 = TweenInfo.new
                                                        local v799 = pace * 0.3
                                                        local easingStyle9 = quad7 or Enum.EasingStyle.Quint
                                                        local out13 = out12 or Enum.EasingDirection.Out
                                                        tweenService:Create(instance26, newTweenInfo6(v799, easingStyle9, out13, 0, false, 0.84 * pace), propertyTable11):Play()
                                                        instance28.Text = "1v" .. tostring(v747.vs)
                                                    end

                                                    do
                                                        local void4 = colors.Void

                                                        if v393 then
                                                            alpha4 = 0.45
                                                        else
                                                            alpha4 = 0.15
                                                        end

                                                        instance27.BackgroundColor3 = v377:Lerp(void4, alpha4)
                                                        instance27.BackgroundTransparency = 1
                                                        instance28.TextTransparency = 1
                                                        instance29.Scale = 0.6
                                                    end
                                                end

                                                do
                                                    local propertyTable12 = {BackgroundTransparency = 0.05}
                                                    local quad8 = Enum.EasingStyle.Quad
                                                    local out14 = Enum.EasingDirection.Out
                                                    newTweenInfo6 = TweenInfo.new
                                                    local v806 = pace * 0.22
                                                    local easingStyle10 = quad8 or Enum.EasingStyle.Quint
                                                    local out15 = out14 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance27, newTweenInfo6(v806, easingStyle10, out15, 0, false, 0.8999999999999999 * pace), propertyTable12):Play()
                                                end

                                                do
                                                    local propertyTable13 = {TextTransparency = 0}
                                                    local quad9 = Enum.EasingStyle.Quad
                                                    local out16 = Enum.EasingDirection.Out
                                                    newTweenInfo6 = TweenInfo.new
                                                    local v812 = pace * 0.22
                                                    local easingStyle11 = quad9 or Enum.EasingStyle.Quint
                                                    local out17 = out16 or Enum.EasingDirection.Out
                                                    tweenService:Create(instance28, newTweenInfo6(v812, easingStyle11, out17, 0, false, 0.8999999999999999 * pace), propertyTable13):Play()
                                                end

                                                do
                                                    local propertyTable14 = {Scale = 1}
                                                    local back2 = Enum.EasingStyle.Back
                                                    local out18 = Enum.EasingDirection.Out
                                                    local newTweenInfo7 = TweenInfo.new
                                                    local v819 = pace * 0.35
                                                    local easingStyle12 = back2 or Enum.EasingStyle.Quint
                                                    tweenService:Create(instance29, newTweenInfo7(v819, easingStyle12, (out18
                                                        or Enum.EasingDirection.Out), 0, false, 0.8999999999999999 * pace), propertyTable14):Play()
                                                end
                                            end
                                        end

                                        instance21.Position = UDim2.fromOffset(0, v748 + 16)
                                        instance21.Visible = true
                                        v767 = {Position = UDim2.fromOffset(0, v748)}
                                        local quint = Enum.EasingStyle.Quint
                                        local out19 = Enum.EasingDirection.Out

                                        do
                                            local newTweenInfo8 = TweenInfo.new
                                            local v824 = pace * 0.4
                                            local quint3 = quint or Enum.EasingStyle.Quint

                                            do
                                                local out20 = out19

                                                if out20 then
                                                    v387 = v767
                                                else
                                                    out20 = Enum.EasingDirection.Out
                                                    v387 = v767
                                                end

                                                tweenService:Create(instance21, newTweenInfo8(v824, quint3, out20, 0, false, 0.7 * pace), v387):Play()

                                                do
                                                    local v827 = function()
                                                        --[[
                                                          line: 1396
                                                          upvalues:
                                                            v391 (copy, index: 1)
                                                            count (ref,  index: 2)
                                                            instance21 (copy, index: 3)
                                                            ui12 (copy, index: 4)
                                                            instance20 (copy, index: 5)
                                                            startValue (copy, index: 6)
                                                            v377 (copy, index: 7)
                                                            v748 (copy, index: 8)
                                                            v393 (copy, index: 9)
                                                            tweenService (copy, index: 10)
                                                            pace (ref,  index: 11)
                                                            v395 (copy, index: 12)
                                                            named (copy, index: 13)
                                                            burst (copy, index: 14)
                                                            colors (copy, index: 15)
                                                            theme (copy, index: 16)
                                                            v747 (copy, index: 17)
                                                            volume (copy, index: 18)
                                                            result (ref,  index: 19)
                                                        ]]
                                                        local imageTransparency
                                                        local v829

                                                        if v391 ~= count then
                                                            return
                                                        end

                                                        local v830 = instance21.AbsoluteSize.X / 900
                                                        local v831 = not (0 < v830) and 420
                                                            or ui12.AbsoluteContentSize.X / v830
                                                        instance20.ImageColor3 = startValue:Lerp(v377, 0.25)
                                                        instance20.Position = UDim2.fromOffset(0, v748 - 42)
                                                        instance20.Size = UDim2.fromOffset(v831 * 0.5, 92)
                                                        instance20.ImageTransparency = 1
                                                        local propertyTable = {Size = UDim2.fromOffset(v831 + 260, 92)}

                                                        if v393 then
                                                            imageTransparency = 0.3
                                                            imageTransparency = v395
                                                        else
                                                            imageTransparency = 0.15
                                                            imageTransparency = v395
                                                        end

                                                        propertyTable.ImageTransparency = imageTransparency
                                                        tweenService:Create(instance20, TweenInfo.new(pace * 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable):Play()
                                                        local v833 = imageTransparency.width * 0.58
                                                        local v834 = named and 260 or 0
                                                        local x = v833 + v834
                                                        local v836 = v393 and 6 or 16
                                                        local v837 = if v393 then v377:Lerp(colors.Void, 0.3) else theme.Lighten(v377, 0.3)

                                                        if v393 then
                                                            v829 = 360
                                                            v829 = v747
                                                        else
                                                            v829 = 800
                                                            v829 = v747
                                                        end

                                                        burst(v836, v837, x, 50, v829, {sparkChance = 0.7})
                                                        local kind = v829.kind
                                                        local volume2 = volume * 0.75

                                                        if kind ~= "ace" and kind ~= "teamace" then
                                                            if kind ~= "clutch" then
                                                                local v840 = {volume = volume2}

                                                                if result then
                                                                    pcall(result.Play, "UI/Card_Reveal", nil, v840)
                                                                end
                                                            else
                                                                local v841 = {volume = volume2 * 0.8}

                                                                if result then
                                                                    pcall(result.Play, "Match/Final_Round", nil, v841)
                                                                end
                                                            end
                                                        else
                                                            local v842 = {volume = volume2}

                                                            if result then
                                                                pcall(result.Play, "Kill_Triple", nil, v842)
                                                            end
                                                        end
                                                    end

                                                    task.delay(pace * 0.7, v827)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end

                        if visible then
                            v388 = 3.35
                        elseif v394 then
                            v388 = v393 and 2.95 or 2.85
                        else
                            v388 = v393 and 2.05 or 1.95
                        end

                        do
                            local v843 = function()
                                --[[
                                  line: 1425
                                  upvalues:
                                    v391 (copy, index: 1)
                                    count (ref,  index: 2)
                                    instance6 (copy, index: 3)
                                    v402 (copy, index: 4)
                                    v403 (copy, index: 5)
                                    tweenService (copy, index: 6)
                                    pace (ref,  index: 7)
                                    instance8 (copy, index: 8)
                                    instance7 (copy, index: 9)
                                    instance11 (copy, index: 10)
                                    instance12 (copy, index: 11)
                                    instance14 (copy, index: 12)
                                    instance15 (copy, index: 13)
                                    instance30 (copy, index: 14)
                                    instance33 (copy, index: 15)
                                    instance16 (copy, index: 16)
                                    v394 (copy, index: 17)
                                    instance18 (copy, index: 18)
                                    v395 (copy, index: 19)
                                    ceremonyFade (copy, index: 20)
                                    visible (copy, index: 21)
                                    v100 (copy, index: 22)
                                    ui (copy, index: 23)
                                    instance (copy, index: 24)
                                    instance3 (copy, index: 25)
                                    screenFxOut (copy, index: 26)
                                    active (ref,  index: 27)
                                    v192 (ref,  index: 28)
                                    a23 (copy, index: 29)
                                    v151 (copy, index: 30)
                                    instance21 (copy, index: 31)
                                    instance17 (copy, index: 32)
                                    instance20 (copy, index: 33)
                                    parent4 (copy, index: 34)
                                    instance9 (copy, index: 35)
                                    parent (copy, index: 36)
                                    ui15 (ref,  index: 37)
                                    ui16 (ref,  index: 38)
                                ]]
                                if v391 ~= count then
                                    return
                                end

                                instance6.AnchorPoint = Vector2.new(1, 0.5)
                                instance6.Position = UDim2.fromOffset(v402 / 2, 0)
                                local propertyTable = {ImageTransparency = 0.6, Size = UDim2.fromOffset(0, v403)}
                                local quint = Enum.EasingStyle.Quint
                                local inValue = Enum.EasingDirection.In
                                local newTweenInfo = TweenInfo.new
                                local v848 = pace * 0.28
                                local quint2 = quint or Enum.EasingStyle.Quint
                                local easingDirection = inValue or Enum.EasingDirection.Out
                                tweenService:Create(instance6, newTweenInfo(v848, quint2, easingDirection, 0, false, 0 * pace), propertyTable):Play()
                                local propertyTable2 = {BackgroundTransparency = 1}
                                local quad = Enum.EasingStyle.Quad
                                local newTweenInfo2 = TweenInfo.new
                                local v854 = pace * 0.2
                                local easingStyle = quad or Enum.EasingStyle.Quint
                                tweenService:Create(instance8, newTweenInfo2(v854, easingStyle, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable2):Play()
                                local propertyTable3 = {ImageTransparency = 1, Size = UDim2.fromOffset(v402 * 1.3, v403 * 1.2)}
                                local quad2 = Enum.EasingStyle.Quad
                                local newTweenInfo3 = TweenInfo.new
                                local v859 = pace * 0.3
                                local easingStyle2 = quad2 or Enum.EasingStyle.Quint
                                tweenService:Create(instance7, newTweenInfo3(v859, easingStyle2, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable3):Play()

                                for _, instance2 in {instance11, instance12} do
                                    local propertyTable4 = {TextTransparency = 1, Position = instance2.Position - UDim2.fromOffset(0, 18)}
                                    local quint3 = Enum.EasingStyle.Quint
                                    local inValue2 = Enum.EasingDirection.In
                                    local newTweenInfo4 = TweenInfo.new
                                    local v867 = pace * 0.24
                                    local quint4 = quint3 or Enum.EasingStyle.Quint
                                    local easingDirection2 = inValue2 or Enum.EasingDirection.Out
                                    tweenService:Create(instance2, newTweenInfo4(v867, quint4, easingDirection2, 0, false, 0 * pace), propertyTable4):Play()
                                end

                                local propertyTable5 = {TextTransparency = 1}
                                local quad3 = Enum.EasingStyle.Quad
                                local newTweenInfo5 = TweenInfo.new
                                local v873 = pace * 0.2
                                local easingStyle3 = quad3 or Enum.EasingStyle.Quint
                                tweenService:Create(instance14, newTweenInfo5(v873, easingStyle3, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable5):Play()
                                local propertyTable6 = {Transparency = 1}
                                local quad4 = Enum.EasingStyle.Quad
                                local newTweenInfo6 = TweenInfo.new
                                local v878 = pace * 0.2
                                local easingStyle4 = quad4 or Enum.EasingStyle.Quint
                                tweenService:Create(instance15, newTweenInfo6(v878, easingStyle4, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable6):Play()

                                for _, instance4 in {instance30, instance33} do
                                    local easingStyle5
                                    local propertyTable7 = {TextTransparency = 1}
                                    local quad5 = Enum.EasingStyle.Quad
                                    local newTweenInfo7 = TweenInfo.new
                                    local v886 = pace * 0.2
                                    easingStyle5 = if const quad6 = quad5 then quad6 else Enum.EasingStyle.Quint
                                    tweenService:Create(instance4, newTweenInfo7(v886, easingStyle5, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable7):Play()
                                end

                                local propertyTable8 = {BackgroundTransparency = 1}
                                local quad7 = Enum.EasingStyle.Quad
                                local newTweenInfo8 = TweenInfo.new
                                local v891 = pace * 0.2
                                local easingStyle6 = quad7 or Enum.EasingStyle.Quint
                                tweenService:Create(instance16, newTweenInfo8(v891, easingStyle6, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable8):Play()

                                if v394 then
                                    local propertyTable9 = {Position = instance18.Position + UDim2.fromOffset(0, -10)}
                                    local quint5 = Enum.EasingStyle.Quint
                                    local inValue3 = Enum.EasingDirection.In
                                    v891 = TweenInfo.new
                                    local v896 = pace * 0.25
                                    local quint6 = quint5 or Enum.EasingStyle.Quint
                                    local easingDirection3 = inValue3 or Enum.EasingDirection.Out
                                    tweenService:Create(instance18, v891(v896, quint6, easingDirection3, 0, false, 0 * pace), propertyTable9):Play()
                                end

                                if v394 or v395 then
                                    ceremonyFade(0.25)
                                end

                                if visible then
                                    for _, v900 in v100 do
                                        local frame = v900.frame
                                        local propertyTable10 = {Position = v900.frame.Position + UDim2.fromOffset(0, 40)}
                                        local quint7 = Enum.EasingStyle.Quint
                                        local inValue4 = Enum.EasingDirection.In
                                        local newTweenInfo9 = TweenInfo.new
                                        local v906 = pace * 0.25
                                        local _ = quint7 or Enum.EasingStyle.Quint
                                        local easingDirection4 = inValue4 or Enum.EasingDirection.Out
                                        local v909
                                        tweenService:Create(frame, newTweenInfo9(v906, v909, easingDirection4, 0, false, 0 * pace), propertyTable10):Play()
                                        local instance5 = ui.GetScaleObj(v900.frame)
                                        local propertyTable11 = {Scale = 0}
                                        local quint8 = Enum.EasingStyle.Quint
                                        local inValue5 = Enum.EasingDirection.In
                                        newTweenInfo9 = TweenInfo.new
                                        local v914 = pace * 0.25
                                        local _ = quint8 or Enum.EasingStyle.Quint
                                        local easingDirection5 = inValue5 or Enum.EasingDirection.Out
                                        local v917
                                        tweenService:Create(instance5, newTweenInfo9(v914, v917, easingDirection5, 0, false, 0 * pace), propertyTable11):Play()
                                    end

                                    local propertyTable12 = {BackgroundTransparency = 1}
                                    local quad8 = Enum.EasingStyle.Quad
                                    local newTweenInfo10 = TweenInfo.new
                                    local v921 = pace * 0.4
                                    local easingStyle7 = quad8 or Enum.EasingStyle.Quint
                                    tweenService:Create(instance, newTweenInfo10(v921, easingStyle7, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable12):Play()
                                end

                                local propertyTable13 = {ImageTransparency = 1}
                                local quad9 = Enum.EasingStyle.Quad
                                local newTweenInfo11 = TweenInfo.new
                                local v926 = pace * 0.45
                                local easingStyle8 = quad9 or Enum.EasingStyle.Quint
                                tweenService:Create(instance3, newTweenInfo11(v926, easingStyle8, Enum.EasingDirection.Out, 0, false, 0 * pace), propertyTable13):Play()
                                screenFxOut(0.45)

                                local v928 = function()
                                    --[[
                                      line: 1458
                                      upvalues:
                                        v391 (copy, index: 1)
                                        count (ref,  index: 2)
                                        active (ref,  index: 3)
                                        v192 (ref,  index: 4)
                                        a23 (copy, index: 5)
                                        v151 (copy, index: 6)
                                        instance18 (copy, index: 7)
                                        instance21 (copy, index: 8)
                                        instance17 (copy, index: 9)
                                        instance20 (copy, index: 10)
                                        instance11 (copy, index: 11)
                                        instance12 (copy, index: 12)
                                        parent4 (copy, index: 13)
                                        instance9 (copy, index: 14)
                                        parent (copy, index: 15)
                                        ui15 (ref,  index: 16)
                                        ui16 (ref,  index: 17)
                                    ]]
                                    if v391 == count then
                                        active = false

                                        if v192 then
                                            a23.SetHudHidden("Celebrate", false)
                                        end

                                        v192 = false
                                        v151:Clear()
                                        instance18.Visible = false
                                        instance21.Visible = false
                                        instance17.ImageTransparency = 1
                                        instance20.ImageTransparency = 1

                                        for _, v930 in {instance11, instance12, parent4, instance9} do
                                            v930.MaxVisibleGraphemes = -1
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

                                task.delay(pace * 0.48, v928)
                            end

                            task.delay(v388 * pace, v843)
                        end
                    end
                end
            end
        end
    end

    a23.OnMatchEvent(
        function(a931, a932)
            --[[
              line: 1475
              upvalues:
                state (copy, index: 1)
                GunGame (copy, index: 2)
                pace (ref,  index: 3)
                play (copy, index: 4)
                readMoment (copy, index: 5)
                stop (copy, index: 6)
            ]]
            local v933

            if type(a932) ~= "table" then
                v933 = {}
            else
                v933 = a932
            end

            if a931 == "RoundEnd" and v933.ffa == true then
                local placement
                local match = state.Match
                local v936 = state.MyId()
                local v937 = GunGame.Standings(state.AllMembers(match))

                for v938, v939 in v937 do
                    if v939.id == v933.winnerId and 1 < v938 then
                        table.remove(v937, v938)
                        table.insert(v937, 1, v939)
                        break
                    end
                end

                local length = #v937
                placement = length

                for v941, v942 in v937 do
                    if v942.id == v936 then
                        placement = v941
                    end
                end

                local podium = {}

                for index = 1, math.min(3, #v937) do
                    podium[index] = v937[index]
                end

                local v945 = v933.winnerId == v936
                pace = 1
                local v946 = v945 and "win" or "lose"
                play(v946, true, 0, 0, 0, 0, 1, v933.winnerId, nil, {winnerName = v933.winnerName, placement = placement, podium = podium})

                return
            end

            if a931 ~= "RoundEnd" then
                if a931 == "PlayOfTheGame" or a931 == "MatchEnd" or a931 == "MatchStart" or a931 == "RoundStart" then
                    stop(false)
                end

                return
            end

            local v947, v948, v949, v950
            local winnerTeam = v933.winnerTeam
            local match = state.Match
            local teamKey = state.MyTeam()
            local score = match and match.teams and match.teams[teamKey] and match.teams[teamKey].score or 0
            local score2 = match
                and match.teams
                and match.teams[3 - teamKey]
                and match.teams[3 - teamKey].score
                or 0

            if match and match.phase ~= "RoundEnd" and (winnerTeam == 1 or winnerTeam == 2) then
                if winnerTeam ~= teamKey then
                    v948 = score2 + 1
                    v947, v949, v950 = score, score, score2
                else
                    v947 = score + 1
                    v948, v949, v950 = score2, score, score2
                end
            elseif winnerTeam ~= teamKey then
                v947, v948, v949, v950 = score, score2, score, if winnerTeam == 3 - teamKey then math.max(0, score2 - 1) else score2
            else
                v949 = math.max(0, score - 1)
                v947, v948, v950 = score, score2, score2
            end

            local v956 = winnerTeam == 0 and "draw"
                or winnerTeam ~= nil and (winnerTeam ~= teamKey and "lose" or "win")
                or "draw"
            local v957 = state.RoundsToWin()
            local visible = v957 <= v947 or v957 <= v948
            pace = 1
            play(v956, visible, v947, v948, v949, v950, (v933.round or (match and match.round)), v933.mvpId, (readMoment(v933.moment)))
        end
    )

    state.PlayerStateChanged:Connect(
        function(a959)
            --[[
              line: 1533
              upvalues:
                active (ref,  index: 1)
                count (ref,  index: 2)
                v192 (ref,  index: 3)
                a23 (copy, index: 4)
                v151 (copy, index: 5)
                instance18 (copy, index: 6)
                instance21 (copy, index: 7)
                instance17 (copy, index: 8)
                instance20 (copy, index: 9)
                instance11 (copy, index: 10)
                instance12 (copy, index: 11)
                parent4 (copy, index: 12)
                instance9 (copy, index: 13)
                parent (copy, index: 14)
                ui15 (ref,  index: 15)
                ui16 (ref,  index: 16)
            ]]
            if a959 ~= "Match" then
                if not active then
                    return
                end

                count += 1
                active = false

                if v192 then
                    a23.SetHudHidden("Celebrate", false)
                end

                v192 = false
                v151:Clear()
                instance18.Visible = false
                instance21.Visible = false
                instance17.ImageTransparency = 1
                instance20.ImageTransparency = 1

                for _, v961 in {instance11, instance12, parent4, instance9} do
                    v961.MaxVisibleGraphemes = -1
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

    a23.Debug.celebrate = function(a962, a963, a964, a965, a966)
        --[[
          line: 1540
          upvalues:
            pace (ref,  index: 1)
            play (copy, index: 2)
            state (copy, index: 3)
        ]]
        if type(a966) ~= "number" or not (0 < a966) then
            pace = 1
        else
            pace = a966
        end

        local v967 = a962 ~= "lose" and a962 ~= "draw" and "win" or a962
        local v968 = tonumber(a964) or v967 ~= "win" and 0 or 1
        local v969 = tonumber(a965) or v967 ~= "lose" and 0 or 1
        local v970 = if v967 == "win" then math.max(0, v968 - 1) else v968
        local v971 = if v967 == "lose" then math.max(0, v969 - 1) else v969
        play(v967, a963 == true, v968, v969, v970, v971, 1, state.MyId())

        return true
    end

    a23.Debug.celebrateStop = function()
        --[[
          line: 1550
          upvalues:
            active (ref,  index: 1)
            count (ref,  index: 2)
            v192 (ref,  index: 3)
            a23 (copy, index: 4)
            v151 (copy, index: 5)
            instance18 (copy, index: 6)
            instance21 (copy, index: 7)
            instance17 (copy, index: 8)
            instance20 (copy, index: 9)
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

            if v192 then
                a23.SetHudHidden("Celebrate", false)
            end

            v192 = false
            v151:Clear()
            instance18.Visible = false
            instance21.Visible = false
            instance17.ImageTransparency = 1
            instance20.ImageTransparency = 1

            for _, v973 in {instance11, instance12, parent4, instance9} do
                v973.MaxVisibleGraphemes = -1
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

    a23.Debug.ceremony = function(key, a975, a976, a977)
        --[[
          line: 1557
          upvalues:
            pace (ref,  index: 1)
            v8 (copy, index: 2)
            state (copy, index: 3)
            readMoment (copy, index: 4)
            play (copy, index: 5)
        ]]
        local kind
        local v979

        if type(a977) ~= "number" or not (0 < a977) then
            pace = 1
        else
            pace = a977
        end

        if type(key) ~= "string" or not v8[key] then
            kind = "ace"
        else
            kind = key
        end

        local v980 = state.MyTeam()
        local v981 = if a975 == "enemy" then 3 - v980 else v980
        local v982 = state.Match
        v982 = v982 and v982.teams and v982.teams[v981]
        local v983 = v982 and v982.members or {}
        v979 = nil

        for _, v985 in v983 do
            if v979 == nil or v985.id == state.MyId() then
                v979 = v985
            end
        end

        local match = state.Match
        local round = match and match.round or 2
        local v988 = state.RoundsToWin()
        local v989 = v981 == v980
        local v990 = if a976 and v989 then v988 else 1
        local v991 = if a976 and not v989 then v988 else 1
        local v992 = {kind = kind, id = if v979 then v979.id else false}
        v992.name = not v979 and "Player" or v979.name
        v992.team = v981
        v992.vs = kind ~= "clutch" and 0 or 2
        local v993 = readMoment(v992)
        local v994 = v989 and "win" or "lose"
        local visible = a976 == true
        local v996 = if v989 then v990 - 1 else v990
        local v997 = if v989 then v991 else v991 - 1
        play(v994, visible, v990, v991, v996, v997, round, nil, v993)

        return true
    end

    a23.Debug.ceremonyState = function()
        --[[
          line: 1585
          upvalues:
            active (ref,  index: 1)
            parent (copy, index: 2)
            instance11 (copy, index: 3)
            instance14 (copy, index: 4)
            instance18 (copy, index: 5)
            instance36 (copy, index: 6)
            instance38 (copy, index: 7)
            instance39 (copy, index: 8)
            instance21 (copy, index: 9)
            instance22 (copy, index: 10)
            instance25 (copy, index: 11)
        ]]
        local v998 = {active = active, headline = if parent.Visible then instance11.Text else false, caption = if parent.Visible
            and instance14.Visible then instance14.Text else false}
        v998.plate = instance18.Visible
        v998.plateName = if instance18.Visible and instance36.Visible then instance36.Text else false
        v998.vs = if instance18.Visible and instance38.Visible then instance39.Text else false
        v998.accolade = if instance21.Visible then instance22.Text else false
        v998.accoladeName = if instance21.Visible and instance25.Visible then instance25.Text else false
        return v998
    end
end

return v5