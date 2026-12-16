local v1
local touch
local v3
local gamepad
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local workspace = game:GetService("Workspace")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local guiService = game:GetService("GuiService")
local Theme = require(script.Parent.Theme)
local Sounds = require(script.Parent.Sounds)
local Signal = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Signal"))
local Keybinds = require(replicatedStorage.Shared:WaitForChild("Keybinds"))
local Loc = require(replicatedStorage.Shared:WaitForChild("Loc"))
local v16 = {Icons = {}, WeaponArt = {}}

if const uiAssets = replicatedStorage.Shared:FindFirstChild("UIAssets") then
    local success, result = pcall(require, uiAssets)

    if success then
        v1 = result
    else
        v1 = v16
    end
else
    v1 = v16
end

local colors = Theme.Colors
local fonts = Theme.Fonts
local v22 = {Theme = Theme, Sounds = Sounds, Assets = v1}
local v23 = {
    Frame = {BackgroundTransparency = 1, BorderSizePixel = 0},
    TextLabel = {BackgroundTransparency = 1, BorderSizePixel = 0, TextSize = 18, RichText = false, TextColor3 = colors.Text, FontFace = fonts.Heavy},
    TextButton = {BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = ""},
    ImageLabel = {BackgroundTransparency = 1, BorderSizePixel = 0},
    ImageButton = {BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false},
    ScrollingFrame = {BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 6, ScrollBarImageTransparency = 0.2, ScrollBarImageColor3 = colors.StrokeSoft, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar},
    ViewportFrame = {BackgroundTransparency = 1, BorderSizePixel = 0},
    CanvasGroup = {BackgroundTransparency = 1, BorderSizePixel = 0}
}

function v22.new(key: string, properties)
    --[[
      name: new
      line: 71
      upvalues:
        v23 (copy, index: 1)
    ]]
    local parent = Instance.new(key)
    local v27 = v23[key]
    if v27 then
        for v28, v29 in v27 do
            parent[v28] = v29
        end
    end

    local parent2 = nil

    if properties then
        if v27 and properties.BackgroundColor3 ~= nil and properties.BackgroundTransparency == nil then
            parent.BackgroundTransparency = 0
        end

        for v31, v32 in properties do
            if v31 == "Parent" then
                parent2 = v32
            elseif type(v31) ~= "number" then
                parent[v31] = v32
            end
        end

        for _, v34 in ipairs(properties) do
            v34.Parent = parent
        end
    end

    if parent2 then
        parent.Parent = parent2
    end

    return parent
end

function v22.Corner(a35: number)
    --[[
      name: Corner
      line: 102
      upvalues:
        v22 (copy, index: 1)
        Theme (copy, index: 2)
    ]]
    local v36
    local v37 = a35

    if type(v37) ~= "number" then
        v36 = a35
    else
        v36 = UDim.new(0, v37)
    end

    return v22.new("UICorner", {CornerRadius = v36 or Theme.Radius.Medium})
end

function v22.Stroke(a38, a39, a40)
    --[[
      name: Stroke
      line: 110
      upvalues:
        v22 (copy, index: 1)
        colors (copy, index: 2)
    ]]
    return v22.new("UIStroke", {Color = a38 or colors.Stroke, Thickness = a39 or 2, Transparency = a40 or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Round})
end

function v22.TextStroke(a41, a42, a43)
    --[[
      name: TextStroke
      line: 121
      upvalues:
        v22 (copy, index: 1)
        colors (copy, index: 2)
    ]]
    return v22.new("UIStroke", {Color = a41 or colors.Void, Thickness = a42 or 2, Transparency = a43 or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, LineJoinMode = Enum.LineJoinMode.Round})
end

function v22.Gradient(a44, a45, a46, a47)
    --[[
      name: Gradient
      line: 131
      upvalues:
        v22 (copy, index: 1)
    ]]
    local color

    if typeof(a44) ~= "ColorSequence" then
        color = ColorSequence.new(a44, a45 or a44)
    else
        color = a44
    end

    local new = v22.new
    local v50 = {Color = color, Rotation = a46 or 90}
    local transparency = a47 or NumberSequence.new(0)
    v50.Transparency = transparency

    return new("UIGradient", v50)
end

function v22.Padding(a52: number, a53, a54, a55)
    --[[
      name: Padding
      line: 145
      upvalues:
        v22 (copy, index: 1)
    ]]
    local new = v22.new
    local v57 = {PaddingTop = UDim.new(0, a52), PaddingRight = UDim.new(0, a53 or a52), PaddingBottom = UDim.new(0, a54
        or a52)}
    local newUDim = UDim.new
    local v59 = a55 or a53 or a52
    v57.PaddingLeft = newUDim(0, v59)

    return new("UIPadding", v57)
end

function v22.List(a60, a61, a62, a63)
    --[[
      name: List
      line: 154
      upvalues:
        v22 (copy, index: 1)
    ]]
    local new = v22.new
    local v65 = {FillDirection = a60 or Enum.FillDirection.Vertical, Padding = UDim.new(0, a61 or 8), HorizontalAlignment = a62
        or Enum.HorizontalAlignment.Left, VerticalAlignment = a63 or Enum.VerticalAlignment.Top, SortOrder = Enum.SortOrder.LayoutOrder}

    return new("UIListLayout", v65)
end

function v22.DisplayText(a66)
    --[[
      name: DisplayText
      line: 165
      upvalues:
        colors (copy, index: 1)
        fonts (copy, index: 2)
        v22 (copy, index: 3)
    ]]
    local values = table.clone(a66)
    local v68 = math.min((values.StrokeThickness or 1.5), 2)
    local v69 = values.StrokeColor or colors.Void
    values.StrokeThickness = nil
    values.StrokeColor = nil
    values.FontFace = values.FontFace or fonts.Display
    local parent = v22.new("TextLabel", values)
    v22.TextStroke(v69, v68, 0.45).Parent = parent

    return parent
end

function v22.Image(a71, a72)
    --[[
      name: Image
      line: 178
      upvalues:
        v22 (copy, index: 1)
    ]]
    local v73 = not a72 and {} or table.clone(a72)
    v73.Image = a71 or ""
    v73.ScaleType = v73.ScaleType or Enum.ScaleType.Fit

    return v22.new("ImageLabel", v73)
end

function v22.Tween(instance: Instance, tweenInfo: TweenInfo, propertyTable)
    --[[
      name: Tween
      line: 189
      upvalues:
        tweenService (copy, index: 1)
    ]]
    local tween = tweenService:Create(instance, tweenInfo, propertyTable)
    tween:Play()

    return tween
end

v22.GetScaleObj = function(parent: Instance?, a79)
    --[[
      name: getScaleObj
      line: 195
    ]]
    local childName = a79 or "AnimScale"
    local child = parent:FindFirstChild(childName)

    if child and child:IsA("UIScale") then
        return child
    end

    local uiScale = Instance.new("UIScale")
    uiScale.Name = childName
    uiScale.Parent = parent
    return uiScale
end

local anchorPoint2 = Vector2.new(0.5, 0.5)
local v84 = {Fit = true, FitScale = true, Size = true, CanvasScale = true}

local function inLayout(a86)
    --[[
      name: inLayout
      line: 219
    ]]
    local parent = a86.Parent
    return parent ~= nil and parent:FindFirstChildWhichIsA("UIGridStyleLayout") ~= nil
end

local v88 = setmetatable({}, {__mode = "k"})

local function offCentre(key, a91)
    --[[
      name: offCentre
      line: 224
      upvalues:
        runService (copy, index: 1)
        v88 (copy, index: 2)
    ]]
    if runService:IsStudio() and not v88[key] then
        v88[key] = true
        warn((`[UI] {key:GetFullName()}: a scale effect on an object that isn't centred ({a91}): it grows from a corner`))
    end
end

local function centreTarget(a93)
    --[[
      name: centreTarget
      line: 230
      upvalues:
        anchorPoint2 (copy, index: 1)
        inLayout (copy, index: 2)
    ]]
    local scaler = a93:FindFirstChild("Scaler")

    if scaler and scaler:IsA("GuiObject") and scaler.AnchorPoint == anchorPoint2 then
        local fx = scaler:FindFirstChild("Fx")
        local v96 = if fx and fx:IsA("GuiObject") then fx else scaler

        return v96, true
    end

    local v97 = a93.AnchorPoint == anchorPoint2 and not inLayout(a93)

    return a93, v97
end

function v22.CenterScale(key, a99)
    --[[
      name: CenterScale
      line: 238
      upvalues:
        centreTarget (copy, index: 1)
        runService (copy, index: 2)
        v88 (copy, index: 3)
        v84 (copy, index: 4)
        inLayout (copy, index: 5)
    ]]
    local parent, v101 = centreTarget(key)
    if not v101 then
        local v102

        if inLayout(key) then
            v102 = "a list / grid child"
        else
            v102 = "AnchorPoint " .. tostring(key.AnchorPoint)
        end

        if runService:IsStudio() and not v88[key] then
            v88[key] = true
            warn((`[UI] {key:GetFullName()}: a scale effect on an object that isn't centred ({v102}): it grows from a corner`))
        end
    end

    for _, child in parent:GetChildren() do
        if child:IsA("UIScale") and not v84[child.Name] then
            return child
        end
    end

    local name = a99 or "AnimScale"
    local v106 = parent:FindFirstChild(name)

    if v106 and v106:IsA("UIScale") then
        return v106
    end

    v106 = Instance.new("UIScale")
    v106.Name = name
    v106.Parent = parent

    return v106
end

local v107 = setmetatable({}, {__mode = "k"})

local function chainScale(parent2: Instance?)
    --[[
      name: chainScale
      line: 253
    ]]
    local v110 = 1
    local parent = parent2.Parent

    while parent and not parent:IsA("LayerCollector") do
        if const uiScale = parent:FindFirstChildWhichIsA("UIScale") then
            v110 *= uiScale.Scale
        end

        parent = parent.Parent
    end

    return v110
end

local function popScale(parent: Instance?, a115)
    --[[
      name: popScale
      line: 265
      upvalues:
        centreTarget (copy, index: 1)
        v22 (copy, index: 2)
        runService (copy, index: 3)
        v88 (copy, index: 4)
        v107 (copy, index: 5)
        chainScale (copy, index: 6)
        anchorPoint2 (copy, index: 7)
    ]]
    local _, v117 = centreTarget(parent)
    if v117 then
        return v22.CenterScale(parent)
    end

    local parent2 = parent.Parent
    local v119 = parent2 ~= nil and parent2:FindFirstChildWhichIsA("UIGridStyleLayout") ~= nil
    if v119 then
        if runService:IsStudio() and not v88[parent] then
            v88[parent] = true
            warn((`[UI] {(parent:GetFullName())}: a scale effect on an object that isn't centred (a list / grid child): it grows from a corner`))
        end

        local animScale2 = parent:FindFirstChild("AnimScale")

        if animScale2 and animScale2:IsA("UIScale") then
            return animScale2
        end

        local animScale = Instance.new("UIScale")
        animScale.Name = "AnimScale"
        animScale.Parent = parent
        return animScale
    end

    local v122
    local v123 = v107[parent]

    if v123 then
        v122 = v123
    elseif not (0 < parent.AbsoluteSize.X) then
        v122 = v123
    elseif not (0 < parent.AbsoluteSize.Y) then
        v122 = v123
    else
        local uiScale = parent:FindFirstChildWhichIsA("UIScale")
        local v125 = chainScale(parent)
        local v126 = not uiScale and 1 or uiScale.Scale
        local v127 = math.max(v125 * v126, 0.001)
        local v128 = parent.AbsoluteSize / v127
        local anchorPoint = parent.AnchorPoint
        v122 = {n = 0, anchor = anchorPoint, base = parent.Position, pos = parent.Position + UDim2.fromOffset((0.5 - anchorPoint.X) * v128.X, (0.5 - anchorPoint.Y) * v128.Y)}
        v107[parent] = v122
        parent.AnchorPoint = anchorPoint2
        parent.Position = v122.pos
    end

    if v122 then
        local n2 = v122.n + 1
        v122.n = n2
        local n = v122.n

        task.delay(
            a115 + 0.05,
            function()
                --[[
                  line: 289
                  upvalues:
                    v107 (copy, index: 1)
                    parent (copy, index: 2)
                    v122 (ref,  index: 3)
                    n (copy, index: 4)
                ]]
                if v107[parent] == v122 and v122.n == n then
                    v107[parent] = nil
                    parent.AnchorPoint = v122.anchor

                    if parent.Position == v122.pos then
                        parent.Position = v122.base
                    end
                end
            end
        )
    end

    local centerScale = v22.CenterScale

    return centerScale(parent)
end

function v22.Pop(parent: Instance?, a134, a135)
    --[[
      name: Pop
      line: 304
      upvalues:
        Theme (copy, index: 1)
        popScale (copy, index: 2)
        v22 (copy, index: 3)
    ]]
    local v136 = a135 or Theme.Tween.Pop
    local v137 = popScale(parent, v136.Time + v136.DelayTime)
    v137.Scale = a134 or 0.6
    v22.Tween(v137, v136, {Scale = 1})
end

function v22.Bump(parent: Instance?, a139)
    --[[
      name: Bump
      line: 312
      upvalues:
        Theme (copy, index: 1)
        popScale (copy, index: 2)
        v22 (copy, index: 3)
    ]]
    local popSmall = Theme.Tween.PopSmall
    local v141 = popScale(parent, popSmall.Time + popSmall.DelayTime)
    v141.Scale = 1 + (a139 or 0.15)
    v22.Tween(v141, popSmall, {Scale = 1})
end

function v22.SlideIn(a142, a143, a144, a145)
    --[[
      name: SlideIn
      line: 320
      upvalues:
        v22 (copy, index: 1)
        Theme (copy, index: 2)
    ]]
    local v146

    if a145 then
        v146 = a145
    else
        local slideTarget = a142:GetAttribute("_slideTarget")

        if typeof(slideTarget) ~= "UDim2" then
            v146 = a142.Position
        else
            v146 = slideTarget
        end
    end

    local v148 = a143 or Vector2.new(0, 24)
    a142:SetAttribute("_slideTarget", v146)
    a142.Position = v146 + UDim2.fromOffset(v148.X, v148.Y)
    local v149 = v22.Tween(a142, (a144 or Theme.Tween.Smooth), {Position = v146})

    v149.Completed:Connect(
        function(a150)
            --[[
              line: 330
              upvalues:
                a142 (copy, index: 1)
            ]]
            if a150 == Enum.PlaybackState.Completed then
                a142:SetAttribute("_slideTarget", nil)
            end
        end
    )

    return v149
end

local function fadeProps(a152)
    --[[
      name: fadeProps
      line: 339
    ]]
    local v153 = {}

    if a152:IsA("GuiObject") then
        v153.BackgroundTransparency = a152.BackgroundTransparency
    end

    if a152:IsA("TextLabel") or a152:IsA("TextButton") or a152:IsA("TextBox") then
        v153.TextTransparency = a152.TextTransparency
    elseif a152:IsA("ImageLabel") or a152:IsA("ImageButton") or a152:IsA("ViewportFrame") then
        v153.ImageTransparency = a152.ImageTransparency
    elseif a152:IsA("UIStroke") then
        v153.Transparency = a152.Transparency
    end

    for v154, v155 in v153 do
        if 1 <= v155 then
            v153[v154] = nil
        end
    end

    if next(v153) then
        return v153
    end

    return nil
end

local v156 = setmetatable({}, {__mode = "k"})

local function capture(key)
    --[[
      name: capture
      line: 362
      upvalues:
        v156 (copy, index: 1)
        fadeProps (copy, index: 2)
    ]]
    if const v159 = v156[key] then
        return v159
    end

    local v160 = {}

    if const v161 = fadeProps(key) then
        v160[key] = v161
    end

    for _, descendant in key:GetDescendants() do
        if const v164 = fadeProps(descendant) then
            v160[descendant] = v164
        end
    end

    v156[key] = v160

    return v160
end

function v22.ResetFade(key)
    --[[
      name: ResetFade
      line: 382
      upvalues:
        v156 (copy, index: 1)
    ]]
    v156[key] = nil
end

function v22.FadeIn(key, a167)
    --[[
      name: FadeIn
      line: 387
      upvalues:
        Theme (copy, index: 1)
        capture (copy, index: 2)
        v22 (copy, index: 3)
    ]]
    local v168 = a167 or Theme.Tween.Smooth

    for v169, v170 in capture(key) do
        if v169 == key or v169:IsDescendantOf(key) then
            for v171 in v170 do
                v169[v171] = 1
            end

            v22.Tween(v169, v168, v170)
        end
    end
end

function v22.FadeOut(key, a173)
    --[[
      name: FadeOut
      line: 400
      upvalues:
        Theme (copy, index: 1)
        capture (copy, index: 2)
        v22 (copy, index: 3)
    ]]
    local v174 = a173 or Theme.Tween.Close

    for v175, v176 in capture(key) do
        if v175 == key or v175:IsDescendantOf(key) then
            local v177 = {}

            for v178 in v176 do
                v177[v178] = 1
            end

            v22.Tween(v175, v174, v177)
        end
    end
end

function v22.Unfade(key)
    --[[
      name: Unfade
      line: 414
      upvalues:
        capture (copy, index: 1)
    ]]
    for v180, v181 in capture(key) do
        if v180 == key or v180:IsDescendantOf(key) then
            for v182, v183 in v181 do
                v180[v182] = v183
            end
        end
    end
end

function v22.Enter(a184, a185, a186, a187)
    --[[
      name: Enter
      line: 425
      upvalues:
        v22 (copy, index: 1)
    ]]
    local v188 = a186 or 0
    v22.SlideIn(a184, a185, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v188), a187)
    v22.FadeIn(a184, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v188))
end

function v22.Shake(a189, a190)
    --[[
      name: Shake
      line: 432
    ]]
    local v191
    local shakeBase = a189:GetAttribute("_shakeBase")

    if shakeBase ~= nil then
        v191 = shakeBase
    else
        local v193
        local slideTarget = a189:GetAttribute("_slideTarget")

        if typeof(slideTarget) ~= "UDim2" then
            v193 = a189.Position
        else
            v193 = slideTarget
        end

        a189:SetAttribute("_shakeBase", v193)
        v191 = v193
    end

    local v195 = a190 or 8

    task.spawn(
        function()
            --[[
              line: 440
              upvalues:
                v195 (copy, index: 1)
                a189 (copy, index: 2)
                v191 (ref,  index: 3)
            ]]
            for _, v197 in {v195, -v195, v195 * 0.6, -v195 * 0.6, v195 * 0.3, 0} do
                a189.Position = v191 + UDim2.fromOffset(v197, 0)
                task.wait(0.03)
            end

            a189.Position = v191
            a189:SetAttribute("_shakeBase", nil)
        end
    )
end

function v22.CountUp(parent: Instance?, a199, a200)
    --[[
      name: CountUp
      line: 451
      upvalues:
        v22 (copy, index: 1)
    ]]
    local v201 = a199 or v22.FormatNumber
    local numberValue = Instance.new("NumberValue")
    numberValue.Parent = parent
    local v203 = 0

    numberValue.Changed:Connect(
        function(value: number)
            --[[
              line: 456
              upvalues:
                v203 (ref,  index: 1)
                parent (copy, index: 2)
                v201 (copy, index: 3)
            ]]
            v203 = value
            parent.Text = v201((math.floor(value + 0.5)))
        end
    )

    local v205 = nil

    return function(value: number, a207)
        --[[
          line: 461
          upvalues:
            v205 (ref,  index: 1)
            numberValue (copy, index: 2)
            parent (copy, index: 3)
            v201 (copy, index: 4)
            a200 (copy, index: 5)
            v203 (ref,  index: 6)
            v22 (copy, index: 7)
        ]]
        if v205 then
            v205:Cancel()
        end

        if a207 then
            numberValue.Value = value
            parent.Text = v201((math.floor(value + 0.5)))

            return
        end

        local v208 = a200 or math.clamp(math.abs(value - v203) / 400, 0.35, 1.2)
        v205 = v22.Tween(numberValue, TweenInfo.new(v208, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Value = value})
    end
end

function v22.FormatNumber(a209: number)
    --[[
      name: FormatNumber
      line: 475
    ]]
    local text = tostring((math.floor((math.abs(a209)))))
    local text2 = text:reverse():gsub("(%d%d%d)", "%1,"):reverse()

    if text2:sub(1, 1) == "," then
        text2 = text2:sub(2)
    end

    local v212 = not (a209 < 0) and "" or "-"

    return v212 .. text2
end

function v22.FormatCompact(a213: number)
    --[[
      name: FormatCompact
      line: 484
      upvalues:
        v22 (copy, index: 1)
    ]]
    local formattedText
    local absoluteValue = math.abs(a213)

    if not (1e+06 <= absoluteValue) then
        if not (10000 <= absoluteValue) then
            return v22.FormatNumber(a213)
        end

        formattedText = string.format("%.1fK", absoluteValue / 1000)
    else
        formattedText = string.format("%.2fM", absoluteValue / 1e+06)
    end

    local v216 = formattedText:gsub("%.0+([KM])$", "%1"):gsub("(%.%d)0([KM])$", "%1%2")
    local v217 = not (a213 < 0) and "" or "-"

    return v217 .. v216
end

function v22.FormatTime(a218: number)
    --[[
      name: FormatTime
      line: 498
    ]]
    local v219 = math.max(0, (math.ceil(a218)))
    return string.format("%d:%02d", v219 // 60, v219 % 60)
end

v22.Scale = 1
v22.ScaleChanged = Signal.new()
v22.BackdropCanvas = nil
v22.Touch = false
v22.Compact = false
v22.Tablet = false
v22.LayoutChanged = Signal.new()
v22.TouchChanged = Signal.new()
v22.COMPACT_DESIGN = Vector2.new(1280, 600)
v22.TV_DESIGN = Vector2.new(1280, 720)
v22.Gamepad = false
v22.GamepadChanged = Signal.new()
v22.TenFoot = false
v22.DebugDevice = nil

local function touchOnlyDevice()
    --[[
      name: touchOnlyDevice
      line: 531
      upvalues:
        userInputService (copy, index: 1)
    ]]
    return userInputService.TouchEnabled
        and not (userInputService.KeyboardEnabled and userInputService.MouseEnabled)
end

local function preferredTouch()
    --[[
      name: preferredTouch
      line: 535
      upvalues:
        userInputService (copy, index: 1)
    ]]
    local success, preferredInput = pcall(
        function()
            --[[
              line: 536
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput
        end
    )

    if not success or preferredInput == nil then
        return nil
    end

    local success2, isTouch = pcall(
        function()
            --[[
              line: 542
              upvalues:
                preferredInput (copy, index: 1)
            ]]
            return preferredInput == Enum.PreferredInput.Touch
        end
    )
    if success2 then
        return isTouch
    end

    return nil
end

local v226 = nil

local function decisive(lastInputType: Enum.UserInputType)
    --[[
      name: decisive
      line: 549
    ]]
    if lastInputType == Enum.UserInputType.Touch then
        return true
    end

    if lastInputType ~= Enum.UserInputType.Keyboard
        and lastInputType ~= Enum.UserInputType.MouseButton1
        and lastInputType ~= Enum.UserInputType.MouseButton2
        and lastInputType ~= Enum.UserInputType.MouseWheel
        and not string.find(lastInputType.Name, "Gamepad", 1, true)
    then
        return nil
    end

    return false
end

local function decideTouch()
    --[[
      name: decideTouch
      line: 560
      upvalues:
        userInputService (copy, index: 1)
        preferredTouch (copy, index: 2)
        v226 (ref,  index: 3)
        decisive (copy, index: 4)
    ]]
    if not userInputService.TouchEnabled then
        return false
    end

    local v230 = userInputService.TouchEnabled
        and not (userInputService.KeyboardEnabled and userInputService.MouseEnabled)
    if v230 then
        return true
    end

    local v231 = preferredTouch()
    if v231 ~= nil then
        return v231
    end

    if v226 == nil then
        v226 = decisive(userInputService:GetLastInputType()) == true
    end

    return v226
end

if userInputService.TouchEnabled then
    local v232 = userInputService.TouchEnabled
        and not (userInputService.KeyboardEnabled and userInputService.MouseEnabled)

    if v232 then
        touch = true
    else
        local v233 = preferredTouch()

        if v233 == nil then
            if v226 == nil then
                if decisive(userInputService:GetLastInputType()) == true then
                    v226 = true
                else
                    v226 = false
                end
            end

            touch = v226
        else
            touch = v233
        end
    end
else
    touch = false
end

v22.Touch = touch

local function computeScale()
    --[[
      name: computeScale
      line: 578
      upvalues:
        v22 (copy, index: 1)
        workspace (copy, index: 2)
        Theme (copy, index: 3)
    ]]
    local v235, v236, v237

    if const debugDevice = v22.DebugDevice then
        local compact = debugDevice.compact ~= false
        local tablet = compact and debugDevice.tablet == true
        v235 = debugDevice.scale
        v236, v237 = compact, tablet
    else
        local camera = workspace.CurrentCamera
        local v242 = camera and camera.ViewportSize or Theme.DesignSize

        if v242.X < 2 or v242.Y < 2 then
            return 1
        end

        local v243
        local maxValue
        local v245 = v22.Touch or v242.Y < 560
        local v246 = v245
        local v247 = v22.TenFoot and not v245

        if v245 then
            v243 = v22.COMPACT_DESIGN
        else
            v243 = if v247 then v22.TV_DESIGN else Theme.DesignSize
        end

        local v248 = math.min(v242.X / v243.X, v242.Y / v243.Y)

        if v247 then
            maxValue = 3.2
        else
            maxValue = 1.6
        end

        v235 = math.clamp(v248, 0.4, maxValue)
        local v249 = v245 and 760 <= v242.Y / v235
        v236, v237 = v246, v249
    end

    local compact = v22.Compact

    if v236 ~= compact or v237 ~= v22.Tablet then
        v22.Compact = v236
        v22.Tablet = v237
        task.defer(
            function()
                --[[
                  line: 601
                  upvalues:
                    v22 (copy, index: 1)
                    v236 (ref,  index: 2)
                ]]
                v22.LayoutChanged:Fire(v236)
            end
        )
    end

    return v235
end

local v251 = {}

local function applyScale()
    --[[
      name: applyScale
      line: 610
      upvalues:
        computeScale (copy, index: 1)
        v22 (copy, index: 2)
        workspace (copy, index: 3)
        Theme (copy, index: 4)
        v251 (copy, index: 5)
    ]]
    local scale = computeScale()
    v22.Scale = scale
    local debugDevice = v22.DebugDevice
    local camera = workspace.CurrentCamera
    local v256 = camera and camera.ViewportSize or Theme.DesignSize

    for _, v258 in v251 do
        v258.scale.Scale = scale

        if debugDevice then
            v258.frame.Size = UDim2.fromOffset(debugDevice.rect.X / scale, debugDevice.rect.Y / scale)
            v258.frame.Position = if debugDevice.topLeft then UDim2.new() else UDim2.fromOffset(math.floor((v256.X - debugDevice.rect.X) / 2), (math.floor((v256.Y - debugDevice.rect.Y) / 2)))
        else
            v258.frame.Size = UDim2.fromScale(1 / scale, 1 / scale)
            v258.frame.Position = UDim2.new()
        end
    end

    v22.ScaleChanged:Fire(scale)
end

local function setTouch(touch)
    --[[
      name: setTouch
      line: 631
      upvalues:
        v22 (copy, index: 1)
        applyScale (copy, index: 2)
    ]]
    if touch == v22.Touch then
        return
    end

    v22.Touch = touch
    applyScale()
    v22.TouchChanged:Fire(touch)
end

local count = 0
local v262 = nil

local function reconsiderTouch()
    --[[
      name: reconsiderTouch
      line: 642
      upvalues:
        v22 (copy, index: 1)
        userInputService (copy, index: 2)
        preferredTouch (copy, index: 3)
        v226 (ref,  index: 4)
        decisive (copy, index: 5)
        v262 (ref,  index: 6)
        count (ref,  index: 7)
        applyScale (copy, index: 8)
    ]]
    local touch

    if v22.DebugDevice then
        return
    end

    if userInputService.TouchEnabled then
        local v265 = userInputService.TouchEnabled
            and not (userInputService.KeyboardEnabled and userInputService.MouseEnabled)

        if v265 then
            touch = true
        else
            local v266 = preferredTouch()

            if v266 == nil then
                if v226 == nil then
                    v226 = decisive(userInputService:GetLastInputType()) == true
                end

                touch = v226
            else
                touch = v266
            end
        end
    else
        touch = false
    end

    if touch ~= v22.Touch then
        if v262 ~= touch then
            v262 = touch
            count += 1
            local v267 = count

            task.delay(
                0.3,
                function()
                    --[[
                      line: 660
                      upvalues:
                        v267 (copy, index: 1)
                        count (ref,  index: 2)
                        v262 (ref,  index: 3)
                        v22 (copy, index: 4)
                        userInputService (copy, index: 5)
                        preferredTouch (copy, index: 6)
                        v226 (ref,  index: 7)
                        decisive (copy, index: 8)
                        touch (copy, index: 9)
                        applyScale (copy, index: 10)
                    ]]
                    if v267 ~= count then
                        return
                    end

                    v262 = nil

                    if not v22.DebugDevice then
                        local v268

                        if userInputService.TouchEnabled then
                            local v269 = userInputService.TouchEnabled
                                and not (userInputService.KeyboardEnabled and userInputService.MouseEnabled)

                            if v269 then
                                v268 = true
                            else
                                local v270 = preferredTouch()

                                if v270 == nil then
                                    if v226 == nil then
                                        v226 = decisive(userInputService:GetLastInputType()) == true
                                    end

                                    v268 = v226
                                else
                                    v268 = v270
                                end
                            end
                        else
                            v268 = false
                        end

                        if v268 == touch then
                            if touch == v22.Touch then
                                return
                            end

                            v22.Touch = touch
                            applyScale()
                            v22.TouchChanged:Fire(touch)
                        end
                    end
                end
            )
        end
    elseif v262 ~= nil then
        v262 = nil
        count += 1
    end
end

userInputService.LastInputTypeChanged:Connect(
    function(lastInputType: Enum.UserInputType)
        --[[
          line: 670
          upvalues:
            decisive (copy, index: 1)
            v226 (ref,  index: 2)
            reconsiderTouch (copy, index: 3)
        ]]
        local v272 = decisive(lastInputType)
        if v272 ~= nil then
            v226 = v272
        end

        reconsiderTouch()
    end
)

pcall(
    function()
        --[[
          line: 677
          upvalues:
            userInputService (copy, index: 1)
            reconsiderTouch (copy, index: 2)
        ]]
        userInputService:GetPropertyChangedSignal("PreferredInput"):Connect(reconsiderTouch)
    end
)

for _, property in {"TouchEnabled", "KeyboardEnabled", "MouseEnabled"} do
    userInputService:GetPropertyChangedSignal(property):Connect(reconsiderTouch)
end

local v275 = nil

if string.find(userInputService:GetLastInputType().Name, "Gamepad", 1, true) ~= nil then
    v3 = true
else
    v3 = false
end

local function decideGamepad()
    --[[
      name: decideGamepad
      line: 689
      upvalues:
        v275 (ref,  index: 1)
        v22 (copy, index: 2)
        userInputService (copy, index: 3)
        v3 (ref,  index: 4)
    ]]
    if v275 ~= nil then
        return v275
    end

    if v22.Touch then
        return false
    end

    local success, isGamepad = pcall(
        function()
            --[[
              line: 696
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput == Enum.PreferredInput.Gamepad
        end
    )
    if not success then
        return v3 or v22.TenFoot and not userInputService.KeyboardEnabled
    end

    if isGamepad then
        return true
    end

    return v3 or v22.TenFoot and not userInputService.KeyboardEnabled
end

local function reconsiderGamepad()
    --[[
      name: reconsiderGamepad
      line: 705
      upvalues:
        v275 (ref,  index: 1)
        v22 (copy, index: 2)
        userInputService (copy, index: 3)
        v3 (ref,  index: 4)
    ]]
    local gamepad

    if v275 == nil then
        if v22.Touch then
            gamepad = false
        else
            local success, isGamepad = pcall(
                function()
                    --[[
                      line: 696
                      upvalues:
                        userInputService (copy, index: 1)
                    ]]
                    return userInputService.PreferredInput == Enum.PreferredInput.Gamepad
                end
            )
            gamepad = success and isGamepad and true or v3 or v22.TenFoot and not userInputService.KeyboardEnabled
        end
    else
        gamepad = v275
    end

    if gamepad ~= v22.Gamepad then
        v22.Gamepad = gamepad
        v22.GamepadChanged:Fire(gamepad)
    end
end

userInputService.LastInputTypeChanged:Connect(
    function(lastInputType: Enum.UserInputType)
        --[[
          line: 712
          upvalues:
            v3 (ref,  index: 1)
            decisive (copy, index: 2)
            v275 (ref,  index: 3)
            v22 (copy, index: 4)
            userInputService (copy, index: 5)
        ]]
        local gamepad

        if string.find(lastInputType.Name, "Gamepad", 1, true) then
            v3 = true
        elseif decisive(lastInputType) ~= nil then
            v3 = false
        end

        if v275 == nil then
            if v22.Touch then
                gamepad = false
            else
                local success, isGamepad = pcall(
                    function()
                        --[[
                          line: 696
                          upvalues:
                            userInputService (copy, index: 1)
                        ]]
                        return userInputService.PreferredInput == Enum.PreferredInput.Gamepad
                    end
                )
                gamepad = success and isGamepad and true
                    or v3
                    or v22.TenFoot and not userInputService.KeyboardEnabled
            end
        else
            gamepad = v275
        end

        if gamepad ~= v22.Gamepad then
            v22.Gamepad = gamepad
            v22.GamepadChanged:Fire(gamepad)
        end
    end
)

pcall(
    function()
        --[[
          line: 720
          upvalues:
            userInputService (copy, index: 1)
            reconsiderGamepad (copy, index: 2)
        ]]
        userInputService:GetPropertyChangedSignal("PreferredInput"):Connect(reconsiderGamepad)
    end
)
v22.TouchChanged:Connect(reconsiderGamepad)

function v22.SetDebugGamepad(debugGamepad)
    --[[
      name: SetDebugGamepad
      line: 724
      upvalues:
        runService (copy, index: 1)
        v275 (ref,  index: 2)
        v22 (copy, index: 3)
        userInputService (copy, index: 4)
        v3 (ref,  index: 5)
    ]]
    local gamepad

    if not runService:IsStudio() then
        return
    end

    v275 = debugGamepad

    if v275 == nil then
        if v22.Touch then
            gamepad = false
        else
            local success, isGamepad = pcall(
                function()
                    --[[
                      line: 696
                      upvalues:
                        userInputService (copy, index: 1)
                    ]]
                    return userInputService.PreferredInput == Enum.PreferredInput.Gamepad
                end
            )
            gamepad = success and isGamepad and true or v3 or v22.TenFoot and not userInputService.KeyboardEnabled
        end
    else
        gamepad = v275
    end

    if gamepad ~= v22.Gamepad then
        v22.Gamepad = gamepad
        v22.GamepadChanged:Fire(gamepad)
    end
end

local function setTenFoot(tenFoot)
    --[[
      name: setTenFoot
      line: 734
      upvalues:
        v22 (copy, index: 1)
        applyScale (copy, index: 2)
        v275 (ref,  index: 3)
        userInputService (copy, index: 4)
        v3 (ref,  index: 5)
    ]]
    if tenFoot ~= v22.TenFoot then
        local gamepad
        v22.TenFoot = tenFoot
        applyScale()

        if v275 == nil then
            if v22.Touch then
                gamepad = false
            else
                local success, isGamepad = pcall(
                    function()
                        --[[
                          line: 696
                          upvalues:
                            userInputService (copy, index: 1)
                        ]]
                        return userInputService.PreferredInput == Enum.PreferredInput.Gamepad
                    end
                )
                gamepad = success and isGamepad and true
                    or v3
                    or v22.TenFoot and not userInputService.KeyboardEnabled
            end
        else
            gamepad = v275
        end

        if gamepad ~= v22.Gamepad then
            v22.Gamepad = gamepad
            v22.GamepadChanged:Fire(gamepad)
        end

        v22.TouchChanged:Fire(v22.Touch)
    end
end

local success, isTenFootInterface = pcall(
    function()
        --[[
          line: 743
          upvalues:
            guiService (copy, index: 1)
        ]]
        return guiService:IsTenFootInterface()
    end
)
v22.TenFoot = success and (isTenFootInterface == true)

function v22.SetDebugTenFoot(debugTenFoot)
    --[[
      name: SetDebugTenFoot
      line: 748
      upvalues:
        v22 (copy, index: 1)
        applyScale (copy, index: 2)
        v275 (ref,  index: 3)
        userInputService (copy, index: 4)
        v3 (ref,  index: 5)
    ]]
    if debugTenFoot ~= v22.TenFoot then
        local gamepad
        v22.TenFoot = debugTenFoot
        applyScale()

        if v275 == nil then
            if v22.Touch then
                gamepad = false
            else
                local success, isGamepad = pcall(
                    function()
                        --[[
                          line: 696
                          upvalues:
                            userInputService (copy, index: 1)
                        ]]
                        return userInputService.PreferredInput == Enum.PreferredInput.Gamepad
                    end
                )
                gamepad = success and isGamepad and true
                    or v3
                    or v22.TenFoot and not userInputService.KeyboardEnabled
            end
        else
            gamepad = v275
        end

        if gamepad ~= v22.Gamepad then
            v22.Gamepad = gamepad
            v22.GamepadChanged:Fire(gamepad)
        end

        v22.TouchChanged:Fire(v22.Touch)
    end
end

if v275 == nil then
    if v22.Touch then
        gamepad = false
    else
        local success2, isGamepad = pcall(
            function()
                --[[
                  line: 696
                  upvalues:
                    userInputService (copy, index: 1)
                ]]
                return userInputService.PreferredInput == Enum.PreferredInput.Gamepad
            end
        )
        gamepad = success2 and isGamepad and true or v3 or v22.TenFoot and not userInputService.KeyboardEnabled
    end
else
    gamepad = v275
end

v22.Gamepad = gamepad

function v22.SetDebugDevice(debugDevice, a305)
    --[[
      name: SetDebugDevice
      line: 753
      upvalues:
        v22 (copy, index: 1)
        count (ref,  index: 2)
        v262 (ref,  index: 3)
        userInputService (copy, index: 4)
        preferredTouch (copy, index: 5)
        v226 (ref,  index: 6)
        decisive (copy, index: 7)
        applyScale (copy, index: 8)
    ]]
    local touch
    v22.DebugDevice = debugDevice
    count += 1
    v262 = nil

    if debugDevice then
        touch = a305 ~= false
    elseif userInputService.TouchEnabled then
        local v307 = userInputService.TouchEnabled
            and not (userInputService.KeyboardEnabled and userInputService.MouseEnabled)

        if v307 then
            touch = true
        else
            local v308 = preferredTouch()

            if v308 == nil then
                if v226 == nil then
                    v226 = decisive(userInputService:GetLastInputType()) == true
                end

                touch = v226
            else
                touch = v308
            end
        end
    else
        touch = false
    end

    if touch == v22.Touch then
        applyScale()
        return
    end

    if touch == v22.Touch then
        return
    end

    v22.Touch = touch
    applyScale()
    v22.TouchChanged:Fire(touch)
end

local viewportSizeChangedConnection = nil

local function hookCamera()
    --[[
      name: hookCamera
      line: 766
      upvalues:
        viewportSizeChangedConnection (ref,  index: 1)
        workspace (copy, index: 2)
        applyScale (copy, index: 3)
    ]]
    if viewportSizeChangedConnection then
        viewportSizeChangedConnection:Disconnect()
    end

    if const camera = workspace.CurrentCamera then
        viewportSizeChangedConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(applyScale)
    end

    applyScale()
end

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(hookCamera)

if viewportSizeChangedConnection then
    viewportSizeChangedConnection:Disconnect()
end

if const camera = workspace.CurrentCamera then
    viewportSizeChangedConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(applyScale)
end

applyScale()
local v313 = {}

v22.TouchChanged:Connect(
    function(a314)
        --[[
          line: 781
          upvalues:
            v313 (copy, index: 1)
            v22 (copy, index: 2)
        ]]
        for v315 in v313 do
            v315.ScreenInsets = if not a314 and not v22.TenFoot then Enum.ScreenInsets.None else Enum.ScreenInsets.DeviceSafeInsets
        end
    end
)

function v22.Screen(name, displayOrder, parent, a319)
    --[[
      name: Screen
      line: 788
      upvalues:
        v22 (copy, index: 1)
        v313 (copy, index: 2)
        v251 (copy, index: 3)
    ]]
    local fullBleed = a319 ~= nil and a319.fullBleed == true
    local parent2 = v22.new("ScreenGui", {ResetOnSpawn = false, IgnoreGuiInset = true, Name = name, DisplayOrder = displayOrder, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})
    parent2.ScreenInsets = if (v22.Touch or v22.TenFoot) and not fullBleed then Enum.ScreenInsets.DeviceSafeInsets else Enum.ScreenInsets.None

    if not fullBleed then
        v313[parent2] = true
        parent2.Destroying:Connect(
            function()
                --[[
                  line: 800
                  upvalues:
                    v313 (copy, index: 1)
                    parent2 (copy, index: 2)
                ]]
                v313[parent2] = nil
            end
        )
    end

    local v322 = v22.new("Frame", {Name = "Canvas", Size = UDim2.fromScale(1, 1), Parent = parent2})
    local scale = v22.new("UIScale", {Name = "CanvasScale", Parent = v322})
    table.insert(v251, {frame = v322, scale = scale})
    scale.Scale = v22.Scale
    v322.Size = UDim2.fromScale(1 / v22.Scale, 1 / v22.Scale)
    parent2.Parent = parent

    return parent2, v322
end

function v22.CanvasSize()
    --[[
      name: CanvasSize
      line: 814
      upvalues:
        v22 (copy, index: 1)
        workspace (copy, index: 2)
        Theme (copy, index: 3)
    ]]
    if const debugDevice = v22.DebugDevice then
        return debugDevice.rect / debugDevice.scale
    end

    local camera = workspace.CurrentCamera
    local v326 = camera and camera.ViewportSize or Theme.DesignSize

    return v326 / v22.Scale
end

v22.TopInsetChanged = Signal.new()

function v22.TopInset()
    --[[
      name: TopInset
      line: 826
      upvalues:
        v22 (copy, index: 1)
        guiService (copy, index: 2)
    ]]
    local y

    if const debugDevice = v22.DebugDevice then
        return (debugDevice.topInset or 60) + 4
    end

    local success, topbarInset = pcall(
        function()
            --[[
              line: 831
              upvalues:
                guiService (copy, index: 1)
            ]]
            return guiService.TopbarInset
        end
    )

    if not success or not topbarInset then
        y = 58
    else
        y = topbarInset.Max.Y
    end

    if y <= 0 then
        y = 58
    end

    return math.ceil(y / math.max(v22.Scale, 0.01)) + 4
end

function v22.TopCentreY(a331)
    --[[
      name: TopCentreY
      line: 842
      upvalues:
        v22 (copy, index: 1)
        guiService (copy, index: 2)
        workspace (copy, index: 3)
    ]]
    if v22.DebugDevice then
        return v22.TopInset()
    end

    local success, topbarInset = pcall(
        function()
            --[[
              line: 846
              upvalues:
                guiService (copy, index: 1)
            ]]
            return guiService.TopbarInset
        end
    )

    if not success or not topbarInset or topbarInset.Width <= 0 then
        return v22.TopInset()
    end

    local v335 = if const camera = workspace.CurrentCamera then camera.ViewportSize.X else 0
    local v336 = (a331 * math.max(v22.Scale, 0.01)) / 2 + 2
    local v337 = v335 / 2

    if (topbarInset.Min.X + v22.TopbarReserved) + 8 <= v337 - v336 and v337 + v336 <= topbarInset.Max.X then
        return 6
    end

    return v22.TopInset()
end

v22.TopbarReserved = 0
pcall(
    function()
        --[[
          line: 866
          upvalues:
            guiService (copy, index: 1)
            v22 (copy, index: 2)
        ]]
        guiService:GetPropertyChangedSignal("TopbarInset"):Connect(
            function()
                --[[
                  line: 867
                  upvalues:
                    v22 (copy, index: 1)
                ]]
                v22.TopInsetChanged:Fire()
            end
        )
    end
)
v22.ScaleChanged:Connect(
    function()
        --[[
          line: 871
          upvalues:
            v22 (copy, index: 1)
        ]]
        v22.TopInsetChanged:Fire()
    end
)

function v22.OnResize(callback)
    --[[
      name: OnResize
      line: 878
      upvalues:
        v22 (copy, index: 1)
    ]]
    local isBusy = false

    v22.ScaleChanged:Connect(
        function()
            --[[
              line: 880
              upvalues:
                isBusy (ref,  index: 1)
                callback (copy, index: 2)
            ]]
            if isBusy then
                return
            end

            isBusy = true

            task.defer(
                function()
                    --[[
                      line: 885
                      upvalues:
                        isBusy (ref,  index: 1)
                        callback (copy, index: 2)
                    ]]
                    isBusy = false
                    callback()
                end
            )
        end
    )
end

v22.ChatChanged = Signal.new()
v22.DebugChatRect = nil
local result = nil

local function unionRect(a342, absolutePosition, absoluteSize)
    --[[
      name: unionRect
      line: 907
    ]]
    if absoluteSize.X < 2 or absoluteSize.Y < 2 then
        return a342
    end

    if not a342 then
        return Rect.new(absolutePosition, absolutePosition + absoluteSize)
    end

    return Rect.new(math.min(a342.Min.X, absolutePosition.X), math.min(a342.Min.Y, absolutePosition.Y), math.max(a342.Max.X, absolutePosition.X + absoluteSize.X), (math.max(a342.Max.Y, absolutePosition.Y + absoluteSize.Y)))
end

local function readChatRect()
    --[[
      name: readChatRect
      line: 922
      upvalues:
        v22 (copy, index: 1)
        unionRect (copy, index: 2)
    ]]
    local v346

    if v22.DebugChatRect then
        return v22.DebugChatRect
    end

    local starterGui = game:GetService("StarterGui")

    if not starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
        return nil
    end

    local success, core = pcall(
        function()
            --[[
              line: 930
              upvalues:
                starterGui (copy, index: 1)
            ]]
            return starterGui:GetCore("ChatActive")
        end
    )

    if success and core == false then
        return nil
    end

    local textChatService = game:GetService("TextChatService")
    local v351 = nil
    v346 = if const chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration") then if chatWindowConfiguration.Enabled then unionRect(v351, chatWindowConfiguration.AbsolutePosition, chatWindowConfiguration.AbsoluteSize) else v351 else v351
    local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

    if chatInputBarConfiguration and chatInputBarConfiguration.Enabled then
        v346 = unionRect(v346, chatInputBarConfiguration.AbsolutePosition, chatInputBarConfiguration.AbsoluteSize)
    end

    if v346 then
        return v346
    end

    local localPlayer = game:GetService("Players").LocalPlayer
    local playerGui = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
    local chat = playerGui and playerGui:FindFirstChild("Chat")

    if not chat or not chat:IsA("ScreenGui") or not chat.Enabled then
        return nil
    end

    local frame = chat:FindFirstChild("Frame")

    if not frame or not frame:IsA("GuiObject") or not frame.Visible then
        return nil
    end

    local v358

    for _, child in frame:GetChildren() do
        if child:IsA("GuiObject") then
            if not child.Visible then
                continue
            end

            if not string.find(child.Name, "ParentFrame", 1, true) then
                continue
            end

            v358 = unionRect(v358, child.AbsolutePosition, child.AbsoluteSize)
        end
    end

    return v358
end

local function sameRect(result, result2)
    --[[
      name: sameRect
      line: 973
    ]]
    if result ~= nil and result2 ~= nil then
        local v364 = math.abs(result.Min.X - result2.Min.X) < 2
            and math.abs(result.Min.Y - result2.Min.Y) < 2
            and math.abs(result.Max.X - result2.Max.X) < 2
            and math.abs(result.Max.Y - result2.Max.Y) < 2
        return v364
    end

    return result == result2
end

local v365 = 0

runService.Heartbeat:Connect(
    function(deltaTime: number)
        --[[
          line: 982
          upvalues:
            v365 (ref,  index: 1)
            readChatRect (copy, index: 2)
            sameRect (copy, index: 3)
            result (ref,  index: 4)
            v22 (copy, index: 5)
        ]]
        local result2
        v365 += deltaTime

        if v365 < 0.2 then
            return
        end

        v365 = 0
        local success, result3 = pcall(readChatRect)

        if success then
            result2 = result3
        else
            result2 = nil
        end

        if not sameRect(result2, result) then
            result = result2
            v22.ChatChanged:Fire(result2)
        end
    end
)

function v22.ChatRect()
    --[[
      name: ChatRect
      line: 996
      upvalues:
        result (ref, index: 1)
    ]]
    return result
end

function v22.ChatRectIn(a370)
    --[[
      name: ChatRectIn
      line: 1000
      upvalues:
        result (ref,  index: 1)
        v22 (copy, index: 2)
    ]]
    local result2 = result
    if not result2 then
        return nil
    end

    local absolutePosition = a370.AbsolutePosition
    local v373 = math.max(v22.Scale, 0.01)

    return Rect.new((result2.Min - absolutePosition) / v373, (result2.Max - absolutePosition) / v373)
end

local vector2 = Vector2.zero

local function trackPointer(input: InputObject)
    --[[
      name: trackPointer
      line: 1012
      upvalues:
        vector2 (ref, index: 1)
    ]]
    local userInputType = input.UserInputType

    if userInputType == Enum.UserInputType.Touch
        or userInputType == Enum.UserInputType.MouseMovement
        or userInputType == Enum.UserInputType.MouseButton1
    then
        vector2 = Vector2.new(input.Position.X, input.Position.Y)
    end
end

userInputService.InputBegan:Connect(trackPointer)
userInputService.InputChanged:Connect(trackPointer)

function v22.PointerAbs()
    --[[
      name: PointerAbs
      line: 1020
      upvalues:
        vector2 (ref, index: 1)
    ]]
    return vector2
end

function v22.Panel(a378)
    --[[
      name: Panel
      line: 1030
      upvalues:
        colors (copy, index: 1)
        v22 (copy, index: 2)
        Theme (copy, index: 3)
    ]]
    local values = table.clone(a378)
    local radius = values.Radius
    local v381 = values.StrokeColor or colors.Stroke
    local strokeTransparency = values.StrokeTransparency or 0.9
    local noStroke = values.NoStroke
    local v384 = values.TopColor or colors.Panel
    local v385 = values.BottomColor or colors.PanelLo
    values.Radius = nil
    values.Trim = nil
    values.StrokeColor = nil
    values.StrokeTransparency = nil
    values.NoStroke = nil
    values.TopColor = nil
    values.BottomColor = nil
    local strokeThickness = values.StrokeThickness or 1
    values.StrokeThickness = nil
    values.BackgroundTransparency = values.BackgroundTransparency or 0.12
    values.BackgroundColor3 = Color3.new(1, 1, 1)
    local parent = v22.new("Frame", values)
    local corner = v22.Corner
    local v389 = radius or Theme.Radius.Large
    corner(v389).Parent = parent
    v22.Gradient(v384, v385, 90).Parent = parent

    if not noStroke then
        v22.Stroke(v381, strokeThickness, strokeTransparency).Parent = parent
    end

    return parent
end

function v22.TeethTrim(a390)
    --[[
      name: TeethTrim
      line: 1053
      upvalues:
        v22 (copy, index: 1)
    ]]
    return v22.new("Frame", {Name = "Trim", Visible = false, Size = UDim2.fromOffset(0, 0), Parent = a390.Parent})
end

function v22.DropShadow(parent, a392, a393, a394)
    --[[
      name: DropShadow
      line: 1058
      upvalues:
        v22 (copy, index: 1)
        colors (copy, index: 2)
    ]]
    for v395, v396 in {0, 4, 9} do
        v22.new("Frame", {Name = "Shadow" .. v395, BackgroundColor3 = colors.Void, BackgroundTransparency = 1 - ((a394
            or 0.5) / (v395 * 1.6)), Size = UDim2.new(1, v396 * 2, 1, v396 * 2), Position = UDim2.fromOffset(-v396, -v396 + (a393
            or 6)), ZIndex = 0, (v22.Corner((a392 or 14) + v396)), Parent = parent})
    end
end

function v22.Bar(options)
    --[[
      name: Bar
      line: 1077
      upvalues:
        v22 (copy, index: 1)
        colors (copy, index: 2)
        Theme (copy, index: 3)
    ]]
    local new = v22.new
    local v399 = {Name = options.Name or "Bar"}
    local v400 = options.Size or UDim2.fromOffset(200, 10)
    v399.Size = v400
    local v401 = options.Position or UDim2.new()
    v399.Position = v401
    v399.AnchorPoint = options.AnchorPoint or Vector2.zero
    v399.BackgroundColor3 = options.TrackColor or colors.Inset
    v399.BackgroundTransparency = options.TrackTransparency or 0.2
    v399.LayoutOrder = options.LayoutOrder or 0
    v399.ClipsDescendants = true
    v399[1] = (v22.Corner((options.Radius or Theme.Radius.Pill)))
    v399.Parent = options.Parent
    local v402 = new("Frame", v399)

    if options.Stroke ~= false then
        v22.Stroke(colors.Stroke, 1.5, 0.8).Parent = v402
    end

    local new2 = v22.new
    local v404 = {Name = "Fill", Size = UDim2.fromScale((options.Value or 0), 1), BackgroundColor3 = Color3.new(1, 1, 1), [1] = (v22.Corner((options.Radius
        or Theme.Radius.Pill))), Parent = v402}
    local v405 = new2("Frame", v404)
    local gradient = v22.Gradient
    local v407 = Theme.Lighten((options.Color or colors.Accent), 0.2)
    local v408 = gradient(v407, (options.Color or colors.Accent), 90)
    v408.Parent = v405
    local v409 = nil

    return {
        Frame = v402,
        Fill = v405,
        Set = (function(a410: number, a411, a412)
            --[[
              name: Set
              line: 1106
              upvalues:
                v409 (ref,  index: 1)
                v405 (copy, index: 2)
                v22 (copy, index: 3)
                Theme (copy, index: 4)
            ]]
            local clampedValue = math.clamp(a410, 0, 1)

            if v409 then
                v409:Cancel()
                v409 = nil
            end

            if a411 then
                v405.Size = UDim2.fromScale(clampedValue, 1)
                return
            end

            v409 = v22.Tween(v405, (a412 or Theme.Tween.Smooth), {Size = UDim2.fromScale(clampedValue, 1)})
        end),
        SetColor = (function(color)
            --[[
              name: SetColor
              line: 1118
              upvalues:
                v408 (copy, index: 1)
                Theme (copy, index: 2)
            ]]
            v408.Color = ColorSequence.new(Theme.Lighten(color, 0.2), color)
        end)
    }
end

local buttonStyles = {
    Primary = {top = Color3.fromRGB(64, 168, 255), bottom = Color3.fromRGB(28, 132, 246), lip = Color3.fromRGB(12, 70, 160), stroke = Color3.fromRGB(150, 210, 255), text = colors.Text},
    Success = {top = Color3.fromRGB(84, 224, 124), bottom = Color3.fromRGB(40, 184, 92), lip = Color3.fromRGB(16, 100, 48), stroke = Color3.fromRGB(170, 255, 200), text = colors.Text},
    Danger = {top = Color3.fromRGB(255, 92, 98), bottom = Color3.fromRGB(226, 52, 62), lip = Color3.fromRGB(120, 18, 28), stroke = Color3.fromRGB(255, 170, 176), text = colors.Text},
    Dark = {top = Color3.fromRGB(44, 48, 60), bottom = Color3.fromRGB(34, 37, 47), lip = Color3.fromRGB(16, 18, 24), stroke = Color3.fromRGB(96, 104, 124), text = colors.Text},
    Light = {top = Color3.fromRGB(250, 251, 253), bottom = Color3.fromRGB(226, 230, 238), lip = Color3.fromRGB(150, 156, 172), stroke = Color3.fromRGB(255, 255, 255), text = colors.TextDark},
    Disabled = {top = Color3.fromRGB(46, 49, 58), bottom = Color3.fromRGB(38, 41, 49), lip = Color3.fromRGB(20, 22, 28), stroke = Color3.fromRGB(70, 75, 88), text = Color3.fromRGB(130, 136, 150)}
}
buttonStyles.Ochre = buttonStyles.Primary
buttonStyles.Jade = buttonStyles.Success
buttonStyles.Ally = buttonStyles.Primary
v22.ButtonStyles = buttonStyles
local v416 = setmetatable({}, {__mode = "k"})
local v417 = setmetatable({}, {__mode = "k"})

function v22.TrackPress(key)
    --[[
      name: TrackPress
      line: 1176
      upvalues:
        v416 (copy, index: 1)
        v417 (copy, index: 2)
    ]]
    if v416[key] ~= nil then
        return
    end

    v416[key] = -math.huge
    v417[key] = -math.huge

    local function pointer(a420)
        --[[
          name: pointer
          line: 1181
        ]]
        return (a420.UserInputType == Enum.UserInputType.MouseButton1)
            or (a420.UserInputType == Enum.UserInputType.Touch)
    end

    key.MouseButton1Down:Connect(
        function()
            --[[
              line: 1184
              upvalues:
                v416 (copy, index: 1)
                key (copy, index: 2)
            ]]
            v416[key] = os.clock()
        end
    )

    key.InputBegan:Connect(
        function(a421)
            --[[
              line: 1187
              upvalues:
                v416 (copy, index: 1)
                key (copy, index: 2)
                pointer (copy, index: 3)
            ]]
            if pointer(a421) then
                v416[key] = os.clock()
            end
        end
    )

    key.MouseButton1Up:Connect(
        function()
            --[[
              line: 1192
              upvalues:
                v417 (copy, index: 1)
                key (copy, index: 2)
            ]]
            v417[key] = os.clock()
        end
    )

    key.InputEnded:Connect(
        function(a422)
            --[[
              line: 1195
              upvalues:
                v417 (copy, index: 1)
                key (copy, index: 2)
                pointer (copy, index: 3)
            ]]
            if pointer(a422) then
                v417[key] = os.clock()
            end
        end
    )
end

function v22.PressKind(a423, key)
    --[[
      name: PressKind
      line: 1202
      upvalues:
        guiService (copy, index: 1)
        v416 (copy, index: 2)
        v417 (copy, index: 3)
        v22 (copy, index: 4)
    ]]
    if typeof(a423) ~= "Instance" or not a423:IsA("InputObject") then
        if v22.Gamepad then
            return -1
        end

        return nil
    end

    local userInputType = a423.UserInputType

    if userInputType == Enum.UserInputType.Keyboard and key and guiService.SelectedObject ~= key then
        return nil
    end

    local v426 = key and v416[key]

    if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch or not v426 then
        return userInputType.Value
    end

    local v427 = v417[key]

    if v426 ~= -math.huge and (not (v426 <= v427) or not (3 < os.clock() - v427)) then
        return userInputType.Value
    end

    if userInputType == Enum.UserInputType.Touch then
        return -2
    end

    return nil
end

function v22.Button(options)
    --[[
      name: Button
      line: 1222
      upvalues:
        buttonStyles (copy, index: 1)
        v22 (copy, index: 2)
        fonts (copy, index: 3)
        colors (copy, index: 4)
        Signal (copy, index: 5)
        Theme (copy, index: 6)
        Sounds (copy, index: 7)
        Loc (copy, index: 8)
    ]]
    local v429
    local style = options.Style or "Primary"
    local v431 = buttonStyles[style] or buttonStyles.Primary
    local radius = options.Radius or 12
    local new = v22.new
    local v434 = {Selectable = true, Name = options.Name or "Button"}
    local v435 = options.Size or UDim2.fromOffset(220, 58)
    v434.Size = v435
    local v436 = options.Position or UDim2.new()
    v434.Position = v436
    v434.AnchorPoint = options.AnchorPoint or Vector2.zero
    v434.LayoutOrder = options.LayoutOrder or 0
    v434.ZIndex = options.ZIndex or 1
    v434.Visible = options.Visible ~= false
    local v437 = new("TextButton", v434)
    local parent = v22.new("Frame", {Name = "Scaler", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = v437})
    local hoverScale = parent:FindFirstChild("HoverScale")

    if not hoverScale or not hoverScale:IsA("UIScale") then
        v429 = Instance.new("UIScale")
        v429.Name = "HoverScale"
        v429.Parent = parent
    else
        v429 = hoverScale
    end

    local parent2 = v22.new("Frame", {Name = "Fx", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = parent})
    local v441 = v22.new("Frame", {Name = "Lip", BackgroundColor3 = v431.lip, Size = UDim2.new(1, 0, 1, -3), Position = UDim2.fromOffset(0, 3), (v22.Corner(radius)), Parent = parent2})
    local v442 = v22.new("Frame", {Name = "Face", BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, 0, 1, -3), (v22.Corner(radius)), Parent = parent2})
    local v443 = v22.Gradient(v431.top, v431.bottom, 90)
    v443.Parent = v442

    local v444 = v22.Stroke(v431.stroke, 1, 0.6)
    v444.Parent = v442
    local v445 = v22.new("Frame", {Name = "Glow", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), (v22.Corner(radius)), Parent = v442})
    local v446 = v22.new("Frame", {Name = "Content", Size = UDim2.fromScale(1, 1), (v22.List(Enum.FillDirection.Horizontal, options.Gap
        or 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v442})

    if options.Icon then
        options.Icon.LayoutOrder = 0
        options.Icon.Parent = v446
    end

    local new2 = v22.new
    local v448 = {Name = "Label", LayoutOrder = 1, Text = options.Text or "BUTTON", FontFace = options.Font
        or fonts.Display, TextSize = options.TextSize or 22, TextColor3 = v431.text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), Parent = v446}
    local v449 = new2("TextLabel", v448)
    local v450 = v22.TextStroke(colors.Void, 1, 1)
    v450.Parent = v449
    local textSize = v449.TextSize
    local v452 = false

    local function setSize(size)
        --[[
          name: setSize
          line: 1314
          upvalues:
            v452 (ref,  index: 1)
            v449 (copy, index: 2)
        ]]
        v452 = true
        v449.TextSize = size
        v452 = false
    end

    v449:GetPropertyChangedSignal("TextSize"):Connect(
        function()
            --[[
              line: 1319
              upvalues:
                v452 (ref,  index: 1)
                textSize (ref,  index: 2)
                v449 (copy, index: 3)
            ]]
            if not v452 then
                textSize = v449.TextSize
            end
        end
    )

    local function fitLabel()
        --[[
          name: fitLabel
          line: 1324
          upvalues:
            v442 (copy, index: 1)
            options (copy, index: 2)
            v446 (copy, index: 3)
            v449 (copy, index: 4)
            textSize (ref,  index: 5)
            v452 (ref,  index: 6)
        ]]
        local v456 = v442.AbsoluteSize.X * 0.92
        local icon = options.Icon

        if icon and icon.Parent == v446 and icon.Visible then
            v456 -= icon.AbsoluteSize.X + (options.Gap or 8)
        end

        local x = v449.AbsoluteSize.X
        local flooredValue = math.floor(textSize * 0.6)

        if 1 < v456 and v456 + 0.5 < x and flooredValue < v449.TextSize then
            local textSize2 = math.max(flooredValue, (math.floor((v449.TextSize * v456) / x)))
            v452 = true
            v449.TextSize = textSize2
            v452 = false
        end
    end

    local function refit()
        --[[
          name: refit
          line: 1336
          upvalues:
            v449 (copy, index: 1)
            textSize (ref,  index: 2)
            v452 (ref,  index: 3)
            fitLabel (copy, index: 4)
        ]]
        if v449.TextSize ~= textSize then
            v452 = true
            v449.TextSize = textSize
            v452 = false
        end

        task.defer(fitLabel)
    end

    v449:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLabel)
    v449:GetPropertyChangedSignal("Text"):Connect(refit)
    v442:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLabel)
    local v462 = {Instance = v437, Face = v442, Label = v449, Content = v446, Activated = Signal.new(), Enabled = options.Enabled ~= false, Style = style}
    local v463 = false
    local v464 = false

    local function applyStyle()
        --[[
          name: applyStyle
          line: 1360
          upvalues:
            v462 (copy, index: 1)
            buttonStyles (copy, index: 2)
            v443 (copy, index: 3)
            v441 (copy, index: 4)
            v444 (copy, index: 5)
            v449 (copy, index: 6)
            v450 (copy, index: 7)
        ]]
        local v466 = not v462.Enabled and "Disabled" or v462.Style
        local v467 = buttonStyles[v466] or buttonStyles.Primary
        v443.Color = ColorSequence.new(v467.top, v467.bottom)
        v441.BackgroundColor3 = v467.lip
        v444.Color = v467.stroke
        v449.TextColor3 = v467.text
        v450.Transparency = 1
    end

    local function refresh()
        --[[
          name: refresh
          line: 1370
          upvalues:
            v464 (ref,  index: 1)
            v22 (copy, index: 2)
            v442 (copy, index: 3)
            Theme (copy, index: 4)
            v463 (ref,  index: 5)
            v462 (copy, index: 6)
            v429 (copy, index: 7)
            v445 (copy, index: 8)
        ]]
        local backgroundTransparency
        local v470 = v464 and 2 or 0
        v22.Tween(v442, Theme.Tween.Instant, {Position = UDim2.fromOffset(0, v470)})
        local scale = v464 and 0.96 or v463 and (v462.Enabled and 1.04 or 1) or 1
        v22.Tween(v429, Theme.Tween.PopSmall, {Scale = scale})
        local tween = v22.Tween
        local fast = Theme.Tween.Fast
        local v474 = {}

        if v463 and v462.Enabled then
            backgroundTransparency = 0.86
        else
            backgroundTransparency = 1
        end

        v474.BackgroundTransparency = backgroundTransparency
        tween(v445, fast, v474)
    end

    v437.MouseEnter:Connect(
        function()
            --[[
              line: 1378
              upvalues:
                v463 (ref,  index: 1)
                v462 (copy, index: 2)
                v22 (copy, index: 3)
                Sounds (copy, index: 4)
                refresh (copy, index: 5)
            ]]
            v463 = true

            if v462.Enabled and not v22.Touch then
                Sounds.Play("Hover")
            end

            refresh()
        end
    )

    v437.MouseLeave:Connect(
        function()
            --[[
              line: 1385
              upvalues:
                v463 (ref,  index: 1)
                v464 (ref,  index: 2)
                refresh (copy, index: 3)
            ]]
            v463 = false
            v464 = false
            refresh()
        end
    )

    v22.TrackPress(v437)

    v437.MouseButton1Down:Connect(
        function()
            --[[
              line: 1391
              upvalues:
                v464 (ref,  index: 1)
                refresh (copy, index: 2)
            ]]
            v464 = true
            refresh()
        end
    )

    v437.MouseButton1Up:Connect(
        function()
            --[[
              line: 1395
              upvalues:
                v464 (ref,  index: 1)
                refresh (copy, index: 2)
            ]]
            v464 = false
            refresh()
        end
    )

    v437.Activated:Connect(
        function(a475, a476)
            --[[
              line: 1399
              upvalues:
                v462 (copy, index: 1)
                Sounds (copy, index: 2)
                v22 (copy, index: 3)
                v437 (copy, index: 4)
                options (copy, index: 5)
            ]]
            if v462.Enabled then
                if options.Sound ~= false then
                    Sounds.Play((options.Sound or "Click"))
                end

                if options.PassInput then
                    v462.Activated:Fire(a475, a476)
                else
                    v462.Activated:Fire()
                end

                if options.OnClick then
                    task.spawn(options.OnClick)
                end
            else
                Sounds.Play("Error")
                v22.Shake(v437, 5)

                if options.OnDisabledClick then
                    task.spawn(options.OnDisabledClick)
                end
            end
        end
    )

    function v462.SetText(a477, text: string)
        --[[
          name: SetText
          line: 1421
          upvalues:
            v449 (copy, index: 1)
            Loc (copy, index: 2)
        ]]
        local v479 = v449.RichText and string.find(text, "<", 1, true) ~= nil
        v449.AutoLocalize = not v479
        v449.Text = if v479 then Loc.T(text) else text
    end

    function v462.SetEnabled(enabled2, enabled)
        --[[
          name: SetEnabled
          line: 1428
          upvalues:
            v462 (copy, index: 1)
            buttonStyles (copy, index: 2)
            v443 (copy, index: 3)
            v441 (copy, index: 4)
            v444 (copy, index: 5)
            v449 (copy, index: 6)
            v450 (copy, index: 7)
            refresh (copy, index: 8)
        ]]
        enabled2.Enabled = enabled
        local v482 = not v462.Enabled and "Disabled" or v462.Style
        local v483 = buttonStyles[v482] or buttonStyles.Primary
        v443.Color = ColorSequence.new(v483.top, v483.bottom)
        v441.BackgroundColor3 = v483.lip
        v444.Color = v483.stroke
        v449.TextColor3 = v483.text
        v450.Transparency = 1
        refresh()
    end

    function v462.SetStyle(style2, style)
        --[[
          name: SetStyle
          line: 1433
          upvalues:
            v462 (copy, index: 1)
            buttonStyles (copy, index: 2)
            v443 (copy, index: 3)
            v441 (copy, index: 4)
            v444 (copy, index: 5)
            v449 (copy, index: 6)
            v450 (copy, index: 7)
        ]]
        style2.Style = style
        local v486 = not v462.Enabled and "Disabled" or v462.Style
        local v487 = buttonStyles[v486] or buttonStyles.Primary
        v443.Color = ColorSequence.new(v487.top, v487.bottom)
        v441.BackgroundColor3 = v487.lip
        v444.Color = v487.stroke
        v449.TextColor3 = v487.text
        v450.Transparency = 1
    end

    local v488 = not v462.Enabled and "Disabled" or v462.Style
    local v489 = buttonStyles[v488] or buttonStyles.Primary
    v443.Color = ColorSequence.new(v489.top, v489.bottom)
    v441.BackgroundColor3 = v489.lip
    v444.Color = v489.stroke
    v449.TextColor3 = v489.text
    v450.Transparency = 1

    if options.Parent then
        v437.Parent = options.Parent
    end

    return v462
end

function v22.IconButton(options)
    --[[
      name: IconButton
      line: 1447
      upvalues:
        v22 (copy, index: 1)
        anchorPoint2 (copy, index: 2)
        colors (copy, index: 3)
        fonts (copy, index: 4)
        Sounds (copy, index: 5)
        Theme (copy, index: 6)
    ]]
    local v491
    local v492 = options.Size or UDim2.fromOffset(44, 44)
    local new = v22.new
    local v494 = {BackgroundTransparency = 1, AutoButtonColor = false, Text = "", Name = options.Name or "IconButton", Size = v492}
    local v495 = options.Position or UDim2.new()
    v494.Position = v495
    v494.AnchorPoint = options.AnchorPoint or Vector2.zero
    v494.ZIndex = options.ZIndex or 1
    v494.LayoutOrder = options.LayoutOrder or 0
    v494.Visible = options.Visible ~= false
    v494.Parent = options.Parent
    local parent = new("TextButton", v494)
    local new2 = v22.new
    local v498 = {Name = "Scaler", AnchorPoint = anchorPoint2, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = options.Color
        or colors.Raised, BackgroundTransparency = options.Transparency or 0.1}
    v498.Text = options.IconName and "" or options.Text or ""
    v498.TextColor3 = options.TextColor or colors.Text
    v498.FontFace = options.Font or fonts.Display
    v498.TextSize = options.TextSize or 26
    v498.ZIndex = options.ZIndex or 1
    v498[1] = (v22.Corner((options.Radius or 10)))
    v498.Parent = parent
    local parent2 = new2("TextLabel", v498)
    local stroke = v22.Stroke
    local v501 = options.StrokeColor or colors.Stroke
    stroke(v501, 1, (options.StrokeTransparency or 0.85)).Parent = parent2

    if options.IconName then
        local flooredValue = math.floor(v492.Y.Offset * (options.IconScale or 0.5))
        v22.Icon(options.IconName, flooredValue, (options.TextColor or colors.Text), {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = options.ZIndex, Parent = parent2})
    end

    local hoverScale = parent2:FindFirstChild("HoverScale")

    if not hoverScale or not hoverScale:IsA("UIScale") then
        v491 = Instance.new("UIScale")
        v491.Name = "HoverScale"
        v491.Parent = parent2
    else
        v491 = hoverScale
    end

    local backgroundColor3 = parent2.BackgroundColor3

    parent.MouseEnter:Connect(
        function()
            --[[
              line: 1489
              upvalues:
                v22 (copy, index: 1)
                Sounds (copy, index: 2)
                v491 (copy, index: 3)
                Theme (copy, index: 4)
                parent2 (copy, index: 5)
                options (copy, index: 6)
                backgroundColor3 (copy, index: 7)
            ]]
            if not v22.Touch then
                Sounds.Play("Hover")
            end

            v22.Tween(v491, Theme.Tween.PopSmall, {Scale = 1.08})
            local tween = v22.Tween
            local fast = Theme.Tween.Fast
            local v507 = {}
            local v508 = options.HoverColor or Theme.Lighten(backgroundColor3, 0.15)
            v507.BackgroundColor3 = v508
            tween(parent2, fast, v507)
        end
    )

    parent.MouseLeave:Connect(
        function()
            --[[
              line: 1496
              upvalues:
                v22 (copy, index: 1)
                v491 (copy, index: 2)
                Theme (copy, index: 3)
                parent2 (copy, index: 4)
                backgroundColor3 (copy, index: 5)
            ]]
            v22.Tween(v491, Theme.Tween.PopSmall, {Scale = 1})
            v22.Tween(parent2, Theme.Tween.Fast, {BackgroundColor3 = backgroundColor3})
        end
    )

    parent.MouseButton1Down:Connect(
        function()
            --[[
              line: 1500
              upvalues:
                v22 (copy, index: 1)
                v491 (copy, index: 2)
                Theme (copy, index: 3)
            ]]
            v22.Tween(v491, Theme.Tween.Instant, {Scale = 0.9})
        end
    )
    parent.MouseButton1Up:Connect(
        function()
            --[[
              line: 1503
              upvalues:
                v22 (copy, index: 1)
                v491 (copy, index: 2)
                Theme (copy, index: 3)
            ]]
            v22.Tween(v491, Theme.Tween.PopSmall, {Scale = 1})
        end
    )

    parent.Activated:Connect(
        function()
            --[[
              line: 1506
              upvalues:
                options (copy, index: 1)
                Sounds (copy, index: 2)
            ]]
            if options.Sound ~= false then
                Sounds.Play((options.Sound or "Click"))
            end

            if options.OnClick then
                task.spawn(options.OnClick)
            end
        end
    )

    return parent
end

local backgroundColor3 = Color3.fromRGB(58, 63, 78)

function v22.Switch(options)
    --[[
      name: Switch
      line: 1526
      upvalues:
        v22 (copy, index: 1)
        backgroundColor3 (copy, index: 2)
        Theme (copy, index: 3)
        colors (copy, index: 4)
    ]]
    local v511 = options or {}
    local width = v511.Width or 60
    local v513 = v511.Height or math.floor((width * 0.53) + 0.5)
    local v514 = math.max(3, (math.floor((v513 * 0.12) + 0.5)))
    local v515 = v513 - v514 * 2
    local new = v22.new
    local v517 = {Name = v511.Name or "Switch", Size = UDim2.fromOffset(width, v513)}
    local v518 = v511.Position or UDim2.new()
    v517.Position = v518
    v517.AnchorPoint = v511.AnchorPoint or Vector2.zero
    v517.LayoutOrder = v511.LayoutOrder or 0
    v517.ZIndex = v511.ZIndex or 1
    v517.BackgroundColor3 = backgroundColor3
    v517[1] = (v22.Corner(Theme.Radius.Pill))
    v517.Parent = v511.Parent
    local v519 = new("Frame", v517)
    local v520 = v22.Stroke(colors.Stroke, 1, 0.88)
    v520.Parent = v519
    local parent = v22.new("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v514, 0.5, 0), Size = UDim2.fromOffset(v515, v515), BackgroundColor3 = colors.Bone, ZIndex = (v511.ZIndex
        or 1) + 1, v22.Corner(Theme.Radius.Pill), (v22.Stroke(colors.Void, 1, 0.8)), Parent = v519})
    local v522 = v22.Icon("check", math.floor(v515 * 0.56), colors.AccentDark, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Thickness = math.max(2, (math.floor((v515 * 0.12) + 0.5))), ZIndex = (v511.ZIndex
        or 1) + 2, Parent = parent})
    v522.Visible = false
    local v523 = {
        On = false,
        Instance = v519,
        Set = (function(a524, a525, a526)
            --[[
              name: Set
              line: 1565
              upvalues:
                v514 (copy, index: 1)
                v515 (copy, index: 2)
                colors (copy, index: 3)
                backgroundColor3 (copy, index: 4)
                parent (copy, index: 5)
                v519 (copy, index: 6)
                v520 (copy, index: 7)
                v522 (copy, index: 8)
                v22 (copy, index: 9)
                Theme (copy, index: 10)
            ]]
            local v527 = a525 ~= a524.On
            a524.On = a525
            local position = if a525 then UDim2.new(1, -(v514 + v515), 0.5, 0) else UDim2.new(0, v514, 0.5, 0)
            local v529 = if a525 then colors.Accent else backgroundColor3
            local transparency = a525 and 0.7 or 0.88

            if a526 then
                parent.Position = position
                v519.BackgroundColor3 = v529
                v520.Transparency = transparency
                v522.Visible = a525

                return
            end

            v22.Tween(parent, Theme.Tween.Smooth, {Position = position})
            v22.Tween(v519, Theme.Tween.Fast, {BackgroundColor3 = v529})
            v22.Tween(v520, Theme.Tween.Fast, {Transparency = transparency})
            v522.Visible = a525

            if a525 and v527 then
                v22.Pop(v522, 0.4, Theme.Tween.PopSmall)
            end
        end)
    }
    v523:Set(v511.On == true, true)

    return v523
end

function v22.Segmented(options)
    --[[
      name: Segmented
      line: 1604
      upvalues:
        v22 (copy, index: 1)
        backgroundColor3 (copy, index: 2)
        Theme (copy, index: 3)
        colors (copy, index: 4)
        anchorPoint2 (copy, index: 5)
        fonts (copy, index: 6)
    ]]
    local v532 = options.Options or {}
    local v533 = math.max(#v532, 1)
    local width = options.Width or 132
    local height = options.Height or 36
    local zIndex = options.ZIndex or 1
    local new = v22.new
    local v538 = {Name = options.Name or "Segmented", Size = UDim2.fromOffset(width, height)}
    local v539 = options.Position or UDim2.new()
    v538.Position = v539
    v538.AnchorPoint = options.AnchorPoint or Vector2.zero
    v538.LayoutOrder = options.LayoutOrder or 0
    v538.ZIndex = zIndex
    v538.Visible = options.Visible ~= false
    v538.BackgroundColor3 = backgroundColor3
    v538[1] = (v22.Corner(Theme.Radius.Pill))
    v538.Parent = options.Parent
    local v540 = new("Frame", v538)
    v22.Stroke(colors.Stroke, 1, 0.88).Parent = v540
    local v541 = (width - 6) / v533
    local v542 = v22.new("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(v541, height - 6), BackgroundColor3 = colors.Accent, ZIndex = zIndex + 1, v22.Corner(Theme.Radius.Pill), (v22.Stroke(colors.Void, 1, 0.8)), Parent = v540})
    local v543 = {Value = "", Enabled = true, Instance = v540, Buttons = {}}
    local v544 = {}
    local text = nil

    local function paintLabels()
        --[[
          name: paintLabels
          line: 1639
          upvalues:
            v544 (copy, index: 1)
            v543 (copy, index: 2)
            colors (copy, index: 3)
            text (ref,  index: 4)
        ]]
        for v547, v548 in v544 do
            local v549
            local v550 = v547 == v543.Value

            if v550 then
                v549 = colors.Text
            else
                v549 = if text == v547 and v543.Enabled then colors.Text else colors.TextDim
            end

            v548.TextColor3 = v549
            v548.TextTransparency = not v543.Enabled and not v550 and 0.3 or 0
        end
    end

    for v551, v552 in v532 do
        local text2 = tostring(v552.id)
        local parent = v22.new("TextButton", {Name = "Option_" .. text2, Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Position = UDim2.new(0, 3 + ((v551 - 1) * v541), 0, 0), Size = UDim2.new(0, v541, 1, 0), ZIndex = zIndex + 2, (v22.Corner(Theme.Radius.Pill)), Parent = v540})
        local new2 = v22.new
        local v556 = {Name = "Label", AnchorPoint = anchorPoint2, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = tostring((v552.text
            or text2)), FontFace = fonts.Heavy}
        local v557 = options.TextSize or math.floor((height * 0.47) + 0.5)
        v556.TextSize = v557
        v556.TextColor3 = colors.TextDim
        v556.ZIndex = zIndex + 3
        v556.Parent = parent
        v544[text2] = new2("TextLabel", v556)
        v543.Buttons[text2] = parent

        parent.MouseEnter:Connect(
            function()
                --[[
                  line: 1672
                  upvalues:
                    v22 (copy, index: 1)
                    text (ref,  index: 2)
                    text2 (copy, index: 3)
                    paintLabels (copy, index: 4)
                ]]
                if not v22.Touch then
                    text = text2
                    paintLabels()
                end
            end
        )

        parent.MouseLeave:Connect(
            function()
                --[[
                  line: 1678
                  upvalues:
                    text (ref,  index: 1)
                    text2 (copy, index: 2)
                    paintLabels (copy, index: 3)
                ]]
                if text == text2 then
                    text = nil
                    paintLabels()
                end
            end
        )

        parent.Activated:Connect(
            function()
                --[[
                  line: 1684
                  upvalues:
                    v543 (copy, index: 1)
                    text2 (copy, index: 2)
                    options (copy, index: 3)
                ]]
                if v543.Enabled and text2 ~= v543.Value and options.OnSelect then
                    options.OnSelect(text2)
                end
            end
        )
    end

    function v543.Set(a558, value, a560)
        --[[
          name: Set
          line: 1690
          upvalues:
            v532 (copy, index: 1)
            v541 (copy, index: 2)
            v542 (copy, index: 3)
            v22 (copy, index: 4)
            Theme (copy, index: 5)
            v544 (copy, index: 6)
            paintLabels (copy, index: 7)
        ]]
        local v561 = 1

        for v562, v563 in v532 do
            if tostring(v563.id) == value then
                v561 = v562
            end
        end

        local v564 = value ~= a558.Value
        a558.Value = value
        local position = UDim2.new(0, 3 + ((v561 - 1) * v541), 0.5, 0)

        if a560 then
            v542.Position = position
        else
            v22.Tween(v542, Theme.Tween.Smooth, {Position = position})

            if v564 then
                if const v566 = v544[value] then
                    v22.Pop(v566, 0.85, Theme.Tween.PopSmall)
                end
            end
        end

        paintLabels()
    end

    function v543.SetEnabled(enabled, a568)
        --[[
          name: SetEnabled
          line: 1713
          upvalues:
            v542 (copy, index: 1)
            paintLabels (copy, index: 2)
        ]]
        enabled.Enabled = a568

        for _, button in enabled.Buttons do
            button.Selectable = a568
        end

        v542.BackgroundTransparency = a568 and 0 or 0.35
        paintLabels()
    end

    local v571 = options.Selected or v532[1] and v532[1].id or ""
    v543:Set(tostring(v571), true)

    return v543
end

local v572 = {}
local v573 = {}
local v574 = {}
local capVisible = nil

v22.TouchChanged:Connect(
    function()
        --[[
          line: 1732
          upvalues:
            v572 (copy, index: 1)
            capVisible (ref,  index: 2)
        ]]
        for v576 in v572 do
            v576.Visible = capVisible(v576)
        end
    end
)

local v577 = {}

local function lastIsGamepad()
    --[[
      name: lastIsGamepad
      line: 1738
      upvalues:
        v22 (copy, index: 1)
    ]]
    return v22.Gamepad
end

local v579 = {}
v579[Enum.KeyCode.ButtonSelect] = "VIEW"
v579[Enum.KeyCode.ButtonStart] = "MENU"
v579[Enum.KeyCode.ButtonA] = "A"
v579[Enum.KeyCode.ButtonB] = "B"
v579[Enum.KeyCode.ButtonX] = "X"
v579[Enum.KeyCode.ButtonY] = "Y"
v579[Enum.KeyCode.ButtonL1] = "LB"
v579[Enum.KeyCode.ButtonR1] = "RB"
v579[Enum.KeyCode.ButtonL2] = "LT"
v579[Enum.KeyCode.ButtonR2] = "RT"
v579[Enum.KeyCode.ButtonL3] = "LS"
v579[Enum.KeyCode.ButtonR3] = "RS"
local v580 = {}
local v581 = {}
local v582 = {}

local function setCapBare(capBare, value)
    --[[
      name: setCapBare
      line: 1756
      upvalues:
        v581 (copy, index: 1)
        v580 (copy, index: 2)
        v582 (copy, index: 3)
    ]]
    v581[capBare] = value
    local v586 = value and 1 or v580[capBare] or 0.25
    capBare.BackgroundTransparency = v586 + ((1 - v586) * (v582[capBare] or 0))

    if const uiStroke = capBare:FindFirstChildOfClass("UIStroke") then
        uiStroke.Enabled = not value
    end
end

local function paintPadCap(key2, a590)
    --[[
      name: paintPadCap
      line: 1765
      upvalues:
        v22 (copy, index: 1)
        userInputService (copy, index: 2)
        v579 (copy, index: 3)
        v581 (copy, index: 4)
        v580 (copy, index: 5)
        v582 (copy, index: 6)
    ]]
    local key = key2:FindFirstChild("Key")
    local glyph = key2:FindFirstChild("Glyph")
    local mouse = key2:FindFirstChild("Mouse")

    if not key or not glyph then
        return
    end

    local v594
    local image = ""

    if v22.Gamepad then
        local success, imageForKeyCode = pcall(
            function()
                --[[
                  line: 1774
                  upvalues:
                    userInputService (copy, index: 1)
                    a590 (copy, index: 2)
                ]]
                return userInputService:GetImageForKeyCode(a590.code)
            end
        )

        if not success or type(imageForKeyCode) ~= "string" then
            image = ""
        else
            image = imageForKeyCode
        end

        if image == "" then
            key.Text = v579[a590.code] or a590.code.Name
        end
    else
        key.Text = a590.key
    end

    glyph.Image = image
    glyph.Visible = image ~= ""
    local visible = mouse ~= nil and image == ""

    if mouse then
        mouse.Visible = visible
    end

    key.Visible = image == "" and not visible
    local v599 = true
    local v600 = if image == "" then visible else v599
    v581[key2] = v600
    local v601 = v600 and 1 or v580[key2] or 0.25
    key2.BackgroundTransparency = v601 + ((1 - v601) * (v582[key2] or 0))

    if const uiStroke = key2:FindFirstChildOfClass("UIStroke") then
        uiStroke.Enabled = not v600
    end

    local offset = key2.Size.Y.Offset
    local udim2FromOffset = UDim2.fromOffset

    if image == "" then
        v594 = if visible then offset else math.max(offset, (#key.Text * (offset * 0.4)) + 12)
    else
        v594 = offset + 4
    end

    key2.Size = udim2FromOffset(v594, offset)
end

local function mouseImageFor(a606)
    --[[
      name: mouseImageFor
      line: 1801
      upvalues:
        v1 (ref, index: 1)
    ]]
    local mouse = v1.Mouse

    if type(mouse) ~= "table" then
        return nil
    end

    if a606 == "M1" then
        return mouse.Left
    end

    if a606 == "M2" then
        return mouse.Right
    end

    return nil
end

capVisible = function(key)
    --[[
      name: capVisible
      line: 1815
      upvalues:
        v22 (copy, index: 1)
        v577 (copy, index: 2)
        v574 (copy, index: 3)
        v573 (copy, index: 4)
    ]]
    if v22.Touch then
        return false
    end

    if v577[key] == nil then
        return not v573[key] and not v22.Gamepad
    end

    if v22.Gamepad then
        return not v574[key]
    end

    return not v573[key]
end

v22.GamepadChanged:Connect(
    function()
        --[[
          line: 1827
          upvalues:
            v577 (copy, index: 1)
            paintPadCap (copy, index: 2)
            v572 (copy, index: 3)
            capVisible (ref,  index: 4)
        ]]
        for key, v610 in v577 do
            paintPadCap(key, v610)
        end

        for v611 in v572 do
            v611.Visible = capVisible(v611)
        end
    end
)

function v22.KeyCap(a612, options)
    --[[
      name: KeyCap
      line: 1835
      upvalues:
        v1 (ref,  index: 1)
        v22 (copy, index: 2)
        colors (copy, index: 3)
        v580 (copy, index: 4)
        v581 (copy, index: 5)
        v582 (copy, index: 6)
        fonts (copy, index: 7)
        v572 (copy, index: 8)
        v577 (copy, index: 9)
        paintPadCap (copy, index: 10)
        capVisible (ref,  index: 11)
    ]]
    local v614
    local v615 = options or {}
    local height = v615.Height or 24
    local mouse = v1.Mouse

    if type(mouse) == "table" then
        if a612 ~= "M1" then
            v614 = if a612 == "M2" then mouse.Right else nil
        else
            v614 = mouse.Left
        end
    else
        v614 = nil
    end

    local new = v22.new
    local v619 = {Name = "KeyCap", Visible = not v22.Touch}
    local udim2FromOffset = UDim2.fromOffset
    local v621 = if v614 then height else math.max(height, (#a612 * (height * 0.4)) + 12)
    v619.Size = udim2FromOffset(v621, height)
    v619.BackgroundColor3 = v615.Color or colors.Void
    v619.BackgroundTransparency = v615.Transparency or 0.25
    local v622 = v615.Position or UDim2.new()
    v619.Position = v622
    v619.AnchorPoint = v615.AnchorPoint or Vector2.zero
    v619.LayoutOrder = v615.LayoutOrder or 0
    v619.ZIndex = v615.ZIndex or 1
    v619[1], v619[2] = v22.Corner((v615.Radius or 6)), (v22.Stroke(colors.Stroke, 1, 0.75))
    v619.Parent = v615.Parent
    local parent = new("Frame", v619)
    v580[parent] = v615.Transparency or 0.25

    parent.Destroying:Connect(
        function()
            --[[
              line: 1854
              upvalues:
                v580 (copy, index: 1)
                parent (copy, index: 2)
                v581 (copy, index: 3)
                v582 (copy, index: 4)
            ]]
            v580[parent] = nil
            v581[parent] = nil
            v582[parent] = nil
        end
    )

    local new2 = v22.new
    local v625 = {Name = "Key", AutoLocalize = false, Text = a612, FontFace = fonts.Heavy}
    local v626 = v615.TextSize or math.floor(height * 0.66)
    v625.TextSize = v626
    v625.TextColor3 = colors.Text
    v625.Size = UDim2.fromScale(1, 1)
    v625.ZIndex = v615.ZIndex or 1
    v625.Parent = parent
    new2("TextLabel", v625)

    if v614 then
        v22.new("ImageLabel", {Name = "Mouse", BackgroundTransparency = 1, Image = v614, Size = UDim2.fromOffset(height + 10, height + 10), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, ZIndex = v615.ZIndex
            or 1, Parent = parent})
        parent:FindFirstChild("Key").Visible = false
        v581[parent] = true
        parent.BackgroundTransparency = 1 + (0 * (v582[parent] or 0))

        if const uiStroke = parent:FindFirstChildOfClass("UIStroke") then
            uiStroke.Enabled = false
        end
    end

    if not v615.Managed then
        v572[parent] = true
        parent.Destroying:Connect(
            function()
                --[[
                  line: 1887
                  upvalues:
                    v572 (copy, index: 1)
                    parent (copy, index: 2)
                ]]
                v572[parent] = nil
            end
        )
    end

    if typeof(v615.Gamepad) ~= "EnumItem" then
        if not v615.Managed then
            parent.Visible = capVisible(parent)
        end
    else
        v22.new("ImageLabel", {Name = "Glyph", BackgroundTransparency = 1, Visible = false, Size = UDim2.new(1, 4, 1, 4), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, ZIndex = v615.ZIndex
            or 1, Parent = parent})
        local v628 = {key = a612, code = v615.Gamepad, width = parent.Size.X.Offset}
        v577[parent] = v628
        parent.Destroying:Connect(
            function()
                --[[
                  line: 1905
                  upvalues:
                    v577 (copy, index: 1)
                    parent (copy, index: 2)
                ]]
                v577[parent] = nil
            end
        )
        paintPadCap(parent, v628)
    end

    return parent
end

function v22.SetCapKey(capKey, a630)
    --[[
      name: SetCapKey
      line: 1917
      upvalues:
        v573 (copy, index: 1)
        capVisible (ref,  index: 2)
        v1 (ref,  index: 3)
        v22 (copy, index: 4)
        v582 (copy, index: 5)
        v577 (copy, index: 6)
        paintPadCap (copy, index: 7)
        v581 (copy, index: 8)
        v580 (copy, index: 9)
    ]]
    local v631

    if a630 == nil then
        v573[capKey] = true
        capKey.Visible = capVisible(capKey)

        return
    end

    if v573[capKey] then
        v573[capKey] = nil
        capKey.Visible = capVisible(capKey)
    end

    local offset = capKey.Size.Y.Offset
    local key = capKey:FindFirstChild("Key")
    local mouse = v1.Mouse

    if type(mouse) == "table" then
        if a630 ~= "M1" then
            v631 = if a630 == "M2" then mouse.Right else nil
        else
            v631 = mouse.Left
        end
    else
        v631 = nil
    end

    local v635 = capKey:FindFirstChild("Mouse")

    if v631 then
        v635 = v635
            or v22.new("ImageLabel", {Name = "Mouse", BackgroundTransparency = 1, ImageTransparency = v582[capKey] or 0, Size = UDim2.fromOffset(offset + 10, offset + 10), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, ZIndex = capKey.ZIndex, Parent = capKey})
        v635.Image = v631
    elseif v635 then
        v635:Destroy()
    end

    if key then
        key.Text = a630
    end

    if const v636 = v577[capKey] then
        v636.key = a630
        paintPadCap(capKey, v636)

        return
    end

    if key then
        key.Visible = v631 == nil
    end

    local v637 = v631 ~= nil
    v581[capKey] = v637
    local v638 = v637 and 1 or v580[capKey] or 0.25
    capKey.BackgroundTransparency = v638 + ((1 - v638) * (v582[capKey] or 0))

    if const uiStroke = capKey:FindFirstChildOfClass("UIStroke") then
        uiStroke.Enabled = not v637
    end

    local udim2FromOffset = UDim2.fromOffset
    local v641 = if v631 then offset else math.max(offset, (#a630 * (offset * 0.4)) + 12)
    capKey.Size = udim2FromOffset(v641, offset)
end

function v22.PadCap(gamepad, a643)
    --[[
      name: PadCap
      line: 1967
      upvalues:
        v22 (copy, index: 1)
    ]]
    local values = table.clone(a643 or {})
    values.Gamepad = gamepad
    local v645 = v22.KeyCap("", values)
    v22.SetCapKey(v645, nil)

    return v645
end

function v22.SetCapFade(capFade, a647: number)
    --[[
      name: SetCapFade
      line: 1978
      upvalues:
        v582 (copy, index: 1)
        v581 (copy, index: 2)
        v580 (copy, index: 3)
    ]]
    local clampedValue
    local clampedValue2 = math.clamp(a647, 0, 1)

    if not (0 < clampedValue2) then
        clampedValue = nil
    else
        clampedValue = clampedValue2
    end

    v582[capFade] = clampedValue
    local v650 = v581[capFade] == true
    v581[capFade] = v650
    local v651 = v650 and 1 or v580[capFade] or 0.25
    capFade.BackgroundTransparency = v651 + ((1 - v651) * (v582[capFade] or 0))

    if const uiStroke = capFade:FindFirstChildOfClass("UIStroke") then
        uiStroke.Enabled = not v650
    end

    if const uiStroke2 = capFade:FindFirstChildOfClass("UIStroke") then
        uiStroke2.Transparency = (clampedValue2 * 0.25) + 0.75
    end

    for _, child in capFade:GetChildren() do
        if child:IsA("TextLabel") then
            child.TextTransparency = clampedValue2
        elseif child:IsA("ImageLabel") then
            child.ImageTransparency = clampedValue2
        end
    end
end

function v22.SetCapPad(capPad, code)
    --[[
      name: SetCapPad
      line: 1997
      upvalues:
        v577 (copy, index: 1)
        v574 (copy, index: 2)
        paintPadCap (copy, index: 3)
        capVisible (ref,  index: 4)
    ]]
    local v658 = v577[capPad]
    if not v658 then
        return
    end

    v574[capPad] = not code or nil

    if code then
        v658.code = code
    end

    paintPadCap(capPad, v658)
    capPad.Visible = capVisible(capPad)
end

function v22.ActionCap(target, a660)
    --[[
      name: ActionCap
      line: 2013
      upvalues:
        Keybinds (copy, index: 1)
        v22 (copy, index: 2)
        v573 (copy, index: 3)
        v574 (copy, index: 4)
    ]]
    local v661
    local v662 = Keybinds.PadAction(target) ~= nil

    if v662 then
        v661 = table.clone(a660 or {})
        local v663 = Keybinds.PadCode(target) or v661.Gamepad or Enum.KeyCode.ButtonA
        v661.Gamepad = v663
    else
        v661 = a660
    end

    local v664 = v22.KeyCap((Keybinds.CapText(target) or "?"), v661)
    v22.SetCapKey(v664, Keybinds.CapText(target))

    if v662 then
        v22.SetCapPad(v664, Keybinds.PadCode(target))
    end

    local v665 = Keybinds.Changed:Connect(
        function(a666)
            --[[
              line: 2025
              upvalues:
                target (copy, index: 1)
                v22 (copy, index: 2)
                v664 (copy, index: 3)
                Keybinds (copy, index: 4)
            ]]
            if table.find(a666, target) then
                v22.SetCapKey(v664, Keybinds.CapText(target))
            end
        end
    )

    local v667 = if v662
        then Keybinds.PadChanged:Connect(
            function(a668)
                --[[
                  line: 2031
                  upvalues:
                    target (copy, index: 1)
                    v22 (copy, index: 2)
                    v664 (copy, index: 3)
                    Keybinds (copy, index: 4)
                ]]
                if table.find(a668, target) then
                    v22.SetCapPad(v664, Keybinds.PadCode(target))
                end
            end
        )
        else nil

    v664.Destroying:Connect(
        function()
            --[[
              line: 2037
              upvalues:
                v665 (copy, index: 1)
                v667 (copy, index: 2)
                v573 (copy, index: 3)
                v664 (copy, index: 4)
                v574 (copy, index: 5)
            ]]
            v665:Disconnect()

            if v667 then
                v667:Disconnect()
            end

            v573[v664] = nil
            v574[v664] = nil
        end
    )

    return v664
end

function v22.CapInfo(key)
    --[[
      name: CapInfo
      line: 2049
      upvalues:
        v577 (copy, index: 1)
        v572 (copy, index: 2)
        v574 (copy, index: 3)
        v573 (copy, index: 4)
    ]]
    local v670
    local v671 = v577[key]

    if not v671 and not v572[key] then
        return nil
    end

    local glyph = key:FindFirstChild("Glyph")
    local v673 = {}

    if v671 then
        v670 = v671.key
    else
        v670 = key:FindFirstChild("Key") and key:FindFirstChild("Key").Text
    end

    v673.key = v670
    v673.pad = if v671 then v671.code.Name else false
    v673.padUnbound = v574[key] == true
    v673.unbound = v573[key] == true
    v673.visible = key.Visible
    v673.glyph = if glyph and glyph.Visible then glyph.Image else false

    return v673
end

function v22.PadActionCap(target, a675)
    --[[
      name: PadActionCap
      line: 2067
      upvalues:
        v22 (copy, index: 1)
        Keybinds (copy, index: 2)
        v574 (copy, index: 3)
    ]]
    local v676 = v22.PadCap((Keybinds.PadCode(target) or Enum.KeyCode.ButtonA), a675)
    v22.SetCapPad(v676, Keybinds.PadCode(target))

    local v677 = Keybinds.PadChanged:Connect(
        function(a678)
            --[[
              line: 2070
              upvalues:
                target (copy, index: 1)
                v22 (copy, index: 2)
                v676 (copy, index: 3)
                Keybinds (copy, index: 4)
            ]]
            if table.find(a678, target) then
                v22.SetCapPad(v676, Keybinds.PadCode(target))
            end
        end
    )

    v676.Destroying:Connect(
        function()
            --[[
              line: 2075
              upvalues:
                v677 (copy, index: 1)
                v574 (copy, index: 2)
                v676 (copy, index: 3)
            ]]
            v677:Disconnect()
            v574[v676] = nil
        end
    )

    return v676
end

function v22.Pill(text: string, backgroundColor3, options)
    --[[
      name: Pill
      line: 2083
      upvalues:
        v22 (copy, index: 1)
        Theme (copy, index: 2)
        fonts (copy, index: 3)
        colors (copy, index: 4)
    ]]
    local v682 = options or {}
    local new = v22.new
    local v684 = {Name = v682.Name or "Pill", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, (v682.Height
        or 22))}
    local v685 = v682.Position or UDim2.new()
    v684.Position = v685
    v684.AnchorPoint = v682.AnchorPoint or Vector2.zero
    v684.BackgroundColor3 = backgroundColor3
    v684.BackgroundTransparency = v682.Transparency or 0.1
    v684.LayoutOrder = v682.LayoutOrder or 0
    v684.ZIndex = v682.ZIndex or 1
    v684[1], v684[2] = v22.Corner(Theme.Radius.Pill), (v22.Padding(0, v682.PadX or 9, 0, (v682.PadX or 9)))
    v684.Parent = v682.Parent
    local parent = new("Frame", v684)
    local new2 = v22.new
    local v688 = {Name = "Text", Text = string.upper(text), AutoLocalize = v682.AutoLocalize ~= false, FontFace = v682.Font
        or fonts.Heavy, TextSize = v682.TextSize or 14, TextColor3 = v682.TextColor or colors.Text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), ZIndex = v682.ZIndex
        or 1, Parent = parent}
    new2("TextLabel", v688)

    return parent
end

function v22.LevelBadge(a689, a690: number, options)
    --[[
      name: LevelBadge
      line: 2115
      upvalues:
        v22 (copy, index: 1)
        Theme (copy, index: 2)
        colors (copy, index: 3)
        fonts (copy, index: 4)
    ]]
    local v692
    local v693 = options or {}
    local new = v22.new
    local v695 = {Name = "LevelBadge", Size = UDim2.fromOffset(a690, a690)}
    local v696 = v693.Position or UDim2.new()
    v695.Position = v696
    v695.AnchorPoint = v693.AnchorPoint or Vector2.zero
    v695.LayoutOrder = v693.LayoutOrder or 0
    v695.ZIndex = v693.ZIndex or 1
    v695.Parent = v693.Parent
    local parent = new("Frame", v695)
    v22.new("Frame", {Name = "Disc", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.86, 0.86), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = v693.ZIndex
        or 1, v22.Corner(Theme.Radius.Pill), v22.Gradient(Theme.Lighten(colors.Accent, 0.12), colors.AccentDark, 90), (v22.Stroke(colors.Stroke, 1, 0.75)), Parent = parent})
    local new2 = v22.new
    local v699 = {Name = "Level", Size = UDim2.fromScale(1, 1), Text = tostring(a689), FontFace = fonts.Display}

    if not (100 <= a689) then
        v692 = 0.42
    else
        v692 = 0.34
    end

    v699.TextSize = math.floor(a690 * v692)
    v699.TextColor3 = colors.Text
    v699.ZIndex = (v693.ZIndex or 1) + 1
    v699.Parent = parent

    return parent, (new2("TextLabel", v699))
end

local function line(parent, a702: number, vector2: Vector2, vector22: Vector2, a705, backgroundColor3, zIndex)
    --[[
      name: line
      line: 2156
      upvalues:
        v22 (copy, index: 1)
        Theme (copy, index: 2)
    ]]
    local vector23 = vector2 * a702
    local vector24 = vector22 * a702
    local vector25 = (vector23 + vector24) / 2
    local vector26 = vector24 - vector23
    v22.new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(vector25.X, vector25.Y), Size = UDim2.fromOffset(vector26.Magnitude + a705, a705), Rotation = math.deg((math.atan2(vector26.Y, vector26.X))), BackgroundColor3 = backgroundColor3, ZIndex = zIndex
        or 1, (v22.Corner(Theme.Radius.Pill)), Parent = parent})
end

function v22.Icon(a712, a713: number, a714, options)
    --[[
      name: Icon
      line: 2173
      upvalues:
        colors (copy, index: 1)
        v22 (copy, index: 2)
        line (copy, index: 3)
        Theme (copy, index: 4)
    ]]
    local v716 = options or {}
    local v717 = a714 or colors.Text
    local v718 = v716.Thickness or math.max(2, (math.floor((a713 * 0.16) + 0.5)))
    local zIndex = v716.ZIndex or 1
    local new = v22.new
    local v721 = {Name = "Icon_" .. a712, Size = UDim2.fromOffset(a713, a713)}
    local v722 = v716.Position or UDim2.new()
    v721.Position = v722
    v721.AnchorPoint = v716.AnchorPoint or Vector2.zero
    v721.LayoutOrder = v716.LayoutOrder or 0
    v721.ZIndex = zIndex
    v721.Parent = v716.Parent
    local parent = new("Frame", v721)
    local newVector2 = Vector2.new

    if a712 == "cross" then
        line(parent, a713, newVector2(0.2, 0.2), newVector2(0.8, 0.8), v718, v717, zIndex)
        line(parent, a713, newVector2(0.8, 0.2), newVector2(0.2, 0.8), v718, v717, zIndex)

        return parent
    end

    if a712 == "check" then
        line(parent, a713, newVector2(0.18, 0.52), newVector2(0.42, 0.76), v718, v717, zIndex)
        line(parent, a713, newVector2(0.42, 0.76), newVector2(0.84, 0.26), v718, v717, zIndex)

        return parent
    end

    if a712 == "minus" then
        line(parent, a713, newVector2(0.18, 0.5), newVector2(0.82, 0.5), v718, v717, zIndex)
        return parent
    end

    if a712 == "plus" then
        line(parent, a713, newVector2(0.5, 0.16), newVector2(0.5, 0.84), v718, v717, zIndex)
        line(parent, a713, newVector2(0.16, 0.5), newVector2(0.84, 0.5), v718, v717, zIndex)

        return parent
    end

    if a712 == "chevLeft" then
        line(parent, a713, newVector2(0.64, 0.2), newVector2(0.34, 0.5), v718, v717, zIndex)
        line(parent, a713, newVector2(0.34, 0.5), newVector2(0.64, 0.8), v718, v717, zIndex)

        return parent
    end

    if a712 == "chevRight" then
        line(parent, a713, newVector2(0.36, 0.2), newVector2(0.66, 0.5), v718, v717, zIndex)
        line(parent, a713, newVector2(0.66, 0.5), newVector2(0.36, 0.8), v718, v717, zIndex)

        return parent
    end

    if a712 == "chevUp" then
        line(parent, a713, newVector2(0.22, 0.64), newVector2(0.5, 0.34), v718, v717, zIndex)
        line(parent, a713, newVector2(0.5, 0.34), newVector2(0.78, 0.64), v718, v717, zIndex)

        return parent
    end

    if a712 == "chevDown" then
        line(parent, a713, newVector2(0.22, 0.36), newVector2(0.5, 0.66), v718, v717, zIndex)
        line(parent, a713, newVector2(0.5, 0.66), newVector2(0.78, 0.36), v718, v717, zIndex)

        return parent
    end

    if a712 == "pencil" then
        line(parent, a713, newVector2(0.3, 0.7), newVector2(0.76, 0.24), v718 * 1.25, v717, zIndex)
        line(parent, a713, newVector2(0.22, 0.78), newVector2(0.3, 0.7), math.max(1, v718 * 0.7), v717, zIndex)
        line(parent, a713, newVector2(0.16, 0.9), newVector2(0.84, 0.9), math.max(1, v718 * 0.6), v717, zIndex)

        return parent
    end

    if a712 ~= "gear" then
        if a712 == "person" then
            v22.new("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.06), Size = UDim2.fromScale(0.42, 0.42), BackgroundColor3 = v717, ZIndex = zIndex, (v22.Corner(Theme.Radius.Pill)), Parent = parent})
            v22.new("Frame", {AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.fromScale(0.8, 0.44), BackgroundColor3 = v717, ZIndex = zIndex, (v22.Corner(UDim.new(0.45, 0))), Parent = parent})
        end

        return parent
    end

    for index = 0, 3 do
        local v726 = math.rad(index * 45)
        local vector2 = newVector2(math.cos(v726), (math.sin(v726))) * 0.4
        line(parent, a713, newVector2(0.5, 0.5) - vector2, newVector2(0.5, 0.5) + vector2, math.max(3, (math.floor(a713 * 0.2))), v717, zIndex)
    end

    v22.new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.62, 0.62), BackgroundColor3 = v717, ZIndex = zIndex, (v22.Corner(Theme.Radius.Pill)), Parent = parent})
    local new2 = v22.new
    local v729 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.26, 0.26)}
    local v730 = v716.HoleColor or colors.Panel
    v729.BackgroundColor3 = v730
    v729.ZIndex = zIndex
    v729[1] = (v22.Corner(Theme.Radius.Pill))
    v729.Parent = parent
    new2("Frame", v729)

    return parent
end

local fontFace = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Regular)

function v22.Glyph(text, textSize: number, a734, options)
    --[[
      name: Glyph
      line: 2268
      upvalues:
        v22 (copy, index: 1)
        fontFace (copy, index: 2)
        colors (copy, index: 3)
    ]]
    local v736 = options or {}
    local new = v22.new
    local v738 = {AutoLocalize = false, Name = v736.Name or "Glyph_" .. text, Text = text, FontFace = fontFace, TextSize = textSize, TextColor3 = a734
        or colors.Text, Size = UDim2.fromOffset(textSize, textSize)}
    local v739 = v736.Position or UDim2.new()
    v738.Position = v739
    v738.AnchorPoint = v736.AnchorPoint or Vector2.zero
    v738.LayoutOrder = v736.LayoutOrder or 0
    v738.ZIndex = v736.ZIndex or 1
    v738.Parent = v736.Parent
    local v740 = new("TextLabel", v738)

    task.spawn(
        function()
            --[[
              line: 2289
              upvalues:
                v740 (copy, index: 1)
            ]]
            local v741 = false

            for _, v743 in {2, 3, 5} do
                task.wait(v743)

                if not v740.Parent then
                    return
                end

                local x = v740.TextBounds.X
                local v745 = math.max(v740.AbsoluteSize.X, 1) * 1.6 < x

                if v745 and not v741 then
                    v741 = true
                    v740.TextTransparency = 1
                elseif not v745 and v741 then
                    v741 = false
                    v740.TextTransparency = 0
                end
            end
        end
    )

    return v740
end

function v22.SelectionRing(a746, a747)
    --[[
      name: SelectionRing
      line: 2312
      upvalues:
        v22 (copy, index: 1)
        colors (copy, index: 2)
    ]]
    local selectionImageObject = v22.new("Frame", {Name = "SelectionRing", Position = UDim2.fromOffset(-4, -4), Size = UDim2.new(1, 8, 1, 8), BackgroundTransparency = 1, v22.Corner((a747
        or 12) + 4), v22.Stroke(colors.Text, 3, 0)})

    for _, descendant in a746:GetDescendants() do
        if descendant:IsA("GuiButton") then
            if descendant.Selectable and descendant.SelectionImageObject == nil then
                descendant.SelectionImageObject = selectionImageObject
            end
        end
    end

    a746.DescendantAdded:Connect(
        function(a751)
            --[[
              name: apply
              line: 2322
              upvalues:
                selectionImageObject (copy, index: 1)
            ]]
            if a751:IsA("GuiButton") and a751.Selectable and a751.SelectionImageObject == nil then
                a751.SelectionImageObject = selectionImageObject
            end
        end
    )

    return selectionImageObject
end

local tweenInfo = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

function v22.WindowCloseSize()
    --[[
      name: WindowCloseSize
      line: 2357
      upvalues:
        v22 (copy, index: 1)
    ]]
    if v22.Touch then
        return 72
    end

    return 50
end

function v22.Window(options)
    --[[
      name: Window
      line: 2361
      upvalues:
        v22 (copy, index: 1)
        colors (copy, index: 2)
        fonts (copy, index: 3)
        Signal (copy, index: 4)
        Sounds (copy, index: 5)
        Theme (copy, index: 6)
        tweenInfo (copy, index: 7)
    ]]
    local v754
    local v755 = v22.new("Frame", {Visible = false, Name = options.Name or "Window", Size = UDim2.fromScale(1, 1), Parent = options.Parent})
    local new = v22.new
    local v757 = {BackgroundTransparency = 1, Modal = true, Selectable = false, Name = (options.Name or "Window") .. "Backdrop", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Visible = v22.BackdropCanvas == nil, Parent = v22.BackdropCanvas
        or v755}
    local v758 = new("TextButton", v757)

    if v22.BackdropCanvas then
        v755:GetPropertyChangedSignal("Visible"):Connect(
            function()
                --[[
                  line: 2379
                  upvalues:
                    v758 (copy, index: 1)
                    v755 (copy, index: 2)
                ]]
                v758.Visible = v755.Visible
            end
        )
    end

    local new2 = v22.new
    local v760 = {Name = "Holder", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
    local v761 = options.Size or UDim2.fromOffset(1000, 640)
    v760.Size = v761
    v760.Parent = v755
    local v762 = new2("Frame", v760)
    v22.DropShadow(v762, 16, 8, 0.55)

    pcall(
        function()
            --[[
              line: 2392
              upvalues:
                v762 (copy, index: 1)
            ]]
            v762.SelectionGroup = true
            v762.SelectionBehaviorUp, v762.SelectionBehaviorDown = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
            v762.SelectionBehaviorLeft, v762.SelectionBehaviorRight = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
        end
    )

    local fitScale = v762:FindFirstChild("FitScale")

    if not fitScale or not fitScale:IsA("UIScale") then
        v754 = Instance.new("UIScale")
        v754.Name = "FitScale"
        v754.Parent = v762
    else
        v754 = fitScale
    end

    local function applyFit()
        --[[
          name: applyFit
          line: 2399
          upvalues:
            v22 (copy, index: 1)
            v762 (copy, index: 2)
            v754 (copy, index: 3)
        ]]
        local v765 = v22.CanvasSize()
        local size = v762.Size
        local offset = size.X.Offset
        local offset2 = size.Y.Offset

        if not (offset <= 0) and not (offset2 <= 0) then
            local v769 = v22.TopInset()
            v754.Scale = math.min(1, (v765.X - 24) / offset, ((v765.Y - v769) - 12) / offset2)
            local v770 = offset2 * v754.Scale
            local v771 = math.max(v765.Y / 2, v769 + (v770 / 2))
            v762:SetAttribute("_base", UDim2.new(0.5, 0, 0, v771))

            if not v762:GetAttribute("_slideTarget") then
                v762.Position = UDim2.new(0.5, 0, 0, v771)
            end
        else
            v754.Scale = 1
        end
    end

    v22.ScaleChanged:Connect(applyFit)
    local v772 = v22.Panel({Name = "Body", Active = true, BackgroundTransparency = 0.04, StrokeTransparency = 0.88, Size = UDim2.fromScale(1, 1), Radius = UDim.new(0, 16), Parent = v762})
    local headerHeight = options.HeaderHeight or 78
    local v774 = v22.new("Frame", {Name = "Header", Size = UDim2.new(1, 0, 0, headerHeight), Parent = v772})
    local title = v22.DisplayText({Name = "Title", TextSize = 36, StrokeThickness = 0, Text = options.Title or "", TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(28, 14), Size = UDim2.new(1, -150, 0, 40), Parent = v774})
    local subtitle = v22.new("TextLabel", {Name = "Subtitle", TextSize = 17, Text = options.Subtitle or "", FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(30, 52), Size = UDim2.new(1, -150, 0, 20), Parent = v774})
    v22.new("Frame", {Name = "Divider", BackgroundColor3 = colors.Divider, BackgroundTransparency = 0.2, Size = UDim2.new(1, -48, 0, 2), Position = UDim2.new(0, 24, 1, -2), (v22.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0, NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.4), NumberSequenceKeypoint.new(1, 1)}))), Parent = v774})
    local v777 = {IsOpen = false, Root = v755, Holder = v762, Body = v772, Header = v774, Title = title, Subtitle = subtitle, Opened = Signal.new(), Closed = Signal.new(), Refit = applyFit}

    local function makeClose()
        --[[
          name: makeClose
          line: 2483
          upvalues:
            v22 (copy, index: 1)
            colors (copy, index: 2)
            v774 (copy, index: 3)
            options (copy, index: 4)
        ]]
        local v779 = v22.WindowCloseSize()
        return (v22.IconButton(
            {
                Name = "Close",
                IconName = "cross",
                Sound = "Close",
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -14, 0, 12),
                Size = UDim2.fromOffset(v779, v779),
                Color = colors.Raised,
                HoverColor = colors.Danger,
                Parent = v774,
                OnClick = (function()
                    --[[
                      name: OnClick
                      line: 2495
                      upvalues:
                        options (copy, index: 1)
                    ]]
                    if options.OnCloseRequested then
                        options.OnCloseRequested()
                    end
                end)
            }
        ))
    end

    if not options.NoClose then
        local closeButton = makeClose()
        v777.CloseButton = closeButton

        v22.TouchChanged:Connect(
            function()
                --[[
                  line: 2507
                  upvalues:
                    closeButton (ref,  index: 1)
                    makeClose (copy, index: 2)
                    v777 (copy, index: 3)
                ]]
                closeButton:Destroy()
                closeButton = makeClose()
                v777.CloseButton = closeButton
            end
        )
    end

    v777.Content = v22.new("Frame", {Name = "Content", Position = UDim2.fromOffset(0, headerHeight), Size = UDim2.new(1, 0, 1, -headerHeight), (v22.Padding(14, 22, 18, 22)), Parent = v772})
    local timestamp = 0
    local v782 = false

    v758.InputBegan:Connect(
        function(a783)
            --[[
              line: 2527
              upvalues:
                v782 (ref, index: 1)
            ]]
            local userInputType = a783.UserInputType

            if userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch then
                v782 = true
            end
        end
    )

    v758.Activated:Connect(
        function()
            --[[
              line: 2533
              upvalues:
                timestamp (ref,  index: 1)
                v782 (ref,  index: 2)
                options (copy, index: 3)
                Sounds (copy, index: 4)
            ]]
            if not (os.clock() - timestamp < 0.4)
                and v782
                and options.CloseOnBackdrop ~= false
                and options.OnCloseRequested
            then
                Sounds.Play("Close")
                options.OnCloseRequested()
            end
        end
    )

    local count = 0

    function v777.Open(a786)
        --[[
          name: Open
          line: 2545
          upvalues:
            timestamp (ref,  index: 1)
            v782 (ref,  index: 2)
            count (ref,  index: 3)
            v755 (copy, index: 4)
            v758 (copy, index: 5)
            v22 (copy, index: 6)
            Theme (copy, index: 7)
            options (copy, index: 8)
            applyFit (copy, index: 9)
            v762 (copy, index: 10)
            tweenInfo (copy, index: 11)
            Sounds (copy, index: 12)
        ]]
        local v787

        if a786.IsOpen then
            return
        end

        a786.IsOpen = true
        timestamp = os.clock()
        v782 = false
        count += 1
        v755.Visible = true
        v758.BackgroundTransparency = 1
        v22.Tween(v758, Theme.Tween.Smooth, {BackgroundTransparency = options.DimTransparency or 0.4})
        applyFit()
        local base = v762:GetAttribute("_base")
        local slideIn = v22.SlideIn
        local vector2 = Vector2.new(0, 50)

        if typeof(base) ~= "UDim2" then
            v787 = UDim2.fromScale(0.5, 0.5)
        else
            v787 = base
        end

        slideIn(v762, vector2, tweenInfo, v787)
        Sounds.Play((options.OpenSound or "Open"))
        a786.Opened:Fire()
    end

    function v777.Close(a791, a792)
        --[[
          name: Close
          line: 2562
          upvalues:
            count (ref,  index: 1)
            v755 (copy, index: 2)
            v22 (copy, index: 3)
            v758 (copy, index: 4)
            Theme (copy, index: 5)
            v762 (copy, index: 6)
        ]]
        local v793

        if not a791.IsOpen then
            return
        end

        a791.IsOpen = false
        count += 1
        local v794 = count
        a791.Closed:Fire()

        if a792 then
            v755.Visible = false
            return
        end

        v22.Tween(v758, Theme.Tween.Close, {BackgroundTransparency = 1})
        local base = v762:GetAttribute("_base")

        if typeof(base) ~= "UDim2" then
            v793 = UDim2.fromScale(0.5, 0.5)
        else
            v793 = base
        end

        v22.Tween(v762, Theme.Tween.Close, {Position = v793 + UDim2.fromOffset(0, 30)})

        task.delay(
            0.15,
            function()
                --[[
                  line: 2578
                  upvalues:
                    count (ref,  index: 1)
                    v794 (copy, index: 2)
                    v755 (copy, index: 3)
                ]]
                if count == v794 then
                    v755.Visible = false
                end
            end
        )
    end

    return v777
end

function v22.SectionTitle(text: string, options)
    --[[
      name: SectionTitle
      line: 2591
      upvalues:
        v22 (copy, index: 1)
        colors (copy, index: 2)
        fonts (copy, index: 3)
    ]]
    local v798 = options or {}
    local new = v22.new
    local v800 = {Name = "Section"}
    local v801 = v798.Size or UDim2.new(1, 0, 0, 24)
    v800.Size = v801
    local v802 = v798.Position or UDim2.new()
    v800.Position = v802
    v800.LayoutOrder = v798.LayoutOrder or 0
    v800.Parent = v798.Parent
    local parent = new("Frame", v800)
    local new2 = v22.new
    local v805 = {BackgroundColor3 = v798.Color or colors.Accent, Size = UDim2.fromOffset(4, 16), Position = UDim2.fromOffset(0, 4), [1] = (v22.Corner(2)), Parent = parent}
    new2("Frame", v805)
    local new3 = v22.new
    local v807 = {Name = "Text", Text = string.upper(text), FontFace = fonts.Heavy, TextSize = v798.TextSize or 16, TextColor3 = v798.TextColor
        or colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -12, 1, 0), Parent = parent}
    new3("TextLabel", v807)

    return parent
end

function v22.Every(a808, a809, callback)
    --[[
      name: Every
      line: 2622
      upvalues:
        runService (copy, index: 1)
    ]]
    local v811 = 0
    local heartbeatConnection = nil

    heartbeatConnection = runService.Heartbeat:Connect(
        function(deltaTime: number)
            --[[
              line: 2625
              upvalues:
                a808 (copy, index: 1)
                heartbeatConnection (ref,  index: 2)
                v811 (ref,  index: 3)
                a809 (copy, index: 4)
                callback (copy, index: 5)
            ]]
            if not a808.Parent then
                heartbeatConnection:Disconnect()
                return
            end

            v811 += deltaTime

            if a809 <= v811 then
                v811 = 0
                callback()
            end
        end
    )

    return heartbeatConnection
end

return v22