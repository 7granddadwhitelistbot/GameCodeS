local v1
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
local InputMode = require(replicatedStorage.Shared:WaitForChild("InputMode"))
local v15 = {Icons = {}, WeaponArt = {}}

if const uiAssets = replicatedStorage.Shared:FindFirstChild("UIAssets") then
    local success, result = pcall(require, uiAssets)

    if success then
        v1 = result
    else
        v1 = v15
    end
else
    v1 = v15
end

local colors = Theme.Colors
local fonts = Theme.Fonts
local v21 = {Theme = Theme, Sounds = Sounds, Assets = v1}
local v22 = {
    Frame = {BackgroundTransparency = 1, BorderSizePixel = 0},
    TextLabel = {BackgroundTransparency = 1, BorderSizePixel = 0, TextSize = 18, RichText = false, TextColor3 = colors.Text, FontFace = fonts.Heavy},
    TextButton = {BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = ""},
    ImageLabel = {BackgroundTransparency = 1, BorderSizePixel = 0},
    ImageButton = {BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false},
    ScrollingFrame = {BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 6, ScrollBarImageTransparency = 0.2, ScrollBarImageColor3 = colors.StrokeSoft, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar},
    ViewportFrame = {BackgroundTransparency = 1, BorderSizePixel = 0},
    CanvasGroup = {BackgroundTransparency = 1, BorderSizePixel = 0}
}

function v21.new(key: string, properties)
    --[[
      name: new
      line: 72
      upvalues:
        v22 (copy, index: 1)
    ]]
    local parent = Instance.new(key)
    local v26 = v22[key]
    if v26 then
        for v27, v28 in v26 do
            parent[v27] = v28
        end
    end

    local parent2 = nil

    if properties then
        if v26 and properties.BackgroundColor3 ~= nil and properties.BackgroundTransparency == nil then
            parent.BackgroundTransparency = 0
        end

        for v30, v31 in properties do
            if v30 == "Parent" then
                parent2 = v31
            elseif type(v30) ~= "number" then
                parent[v30] = v31
            end
        end

        for _, v33 in ipairs(properties) do
            v33.Parent = parent
        end
    end

    if parent2 then
        parent.Parent = parent2
    end

    return parent
end

function v21.Corner(a34: number)
    --[[
      name: Corner
      line: 103
      upvalues:
        v21 (copy, index: 1)
        Theme (copy, index: 2)
    ]]
    local v35
    local v36 = a34

    if type(v36) ~= "number" then
        v35 = a34
    else
        v35 = UDim.new(0, v36)
    end

    return v21.new("UICorner", {CornerRadius = v35 or Theme.Radius.Medium})
end

function v21.Stroke(a37, a38, a39)
    --[[
      name: Stroke
      line: 111
      upvalues:
        v21 (copy, index: 1)
        colors (copy, index: 2)
    ]]
    return v21.new("UIStroke", {Color = a37 or colors.Stroke, Thickness = a38 or 2, Transparency = a39 or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Round})
end

function v21.TextStroke(a40, a41, a42)
    --[[
      name: TextStroke
      line: 122
      upvalues:
        v21 (copy, index: 1)
        colors (copy, index: 2)
    ]]
    return v21.new("UIStroke", {Color = a40 or colors.Void, Thickness = a41 or 2, Transparency = a42 or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, LineJoinMode = Enum.LineJoinMode.Round})
end

function v21.Gradient(a43, a44, a45, a46)
    --[[
      name: Gradient
      line: 132
      upvalues:
        v21 (copy, index: 1)
    ]]
    local color

    if typeof(a43) ~= "ColorSequence" then
        color = ColorSequence.new(a43, a44 or a43)
    else
        color = a43
    end

    local new = v21.new
    local v49 = {Color = color, Rotation = a45 or 90}
    local transparency = a46 or NumberSequence.new(0)
    v49.Transparency = transparency

    return new("UIGradient", v49)
end

function v21.Padding(a51: number, a52, a53, a54)
    --[[
      name: Padding
      line: 146
      upvalues:
        v21 (copy, index: 1)
    ]]
    local new = v21.new
    local v56 = {PaddingTop = UDim.new(0, a51), PaddingRight = UDim.new(0, a52 or a51), PaddingBottom = UDim.new(0, a53
        or a51)}
    local newUDim = UDim.new
    local v58 = a54 or a52 or a51
    v56.PaddingLeft = newUDim(0, v58)

    return new("UIPadding", v56)
end

function v21.List(a59, a60, a61, a62)
    --[[
      name: List
      line: 155
      upvalues:
        v21 (copy, index: 1)
    ]]
    local new = v21.new
    local v64 = {FillDirection = a59 or Enum.FillDirection.Vertical, Padding = UDim.new(0, a60 or 8), HorizontalAlignment = a61
        or Enum.HorizontalAlignment.Left, VerticalAlignment = a62 or Enum.VerticalAlignment.Top, SortOrder = Enum.SortOrder.LayoutOrder}

    return new("UIListLayout", v64)
end

function v21.DisplayText(a65)
    --[[
      name: DisplayText
      line: 166
      upvalues:
        colors (copy, index: 1)
        fonts (copy, index: 2)
        v21 (copy, index: 3)
    ]]
    local values = table.clone(a65)
    local v67 = math.min((values.StrokeThickness or 1.5), 2)
    local v68 = values.StrokeColor or colors.Void
    values.StrokeThickness = nil
    values.StrokeColor = nil
    values.FontFace = values.FontFace or fonts.Display
    local parent = v21.new("TextLabel", values)
    v21.TextStroke(v68, v67, 0.45).Parent = parent

    return parent
end

function v21.Image(a70, a71)
    --[[
      name: Image
      line: 179
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v72 = not a71 and {} or table.clone(a71)
    v72.Image = a70 or ""
    v72.ScaleType = v72.ScaleType or Enum.ScaleType.Fit

    return v21.new("ImageLabel", v72)
end

function v21.Tween(instance: Instance, tweenInfo: TweenInfo, propertyTable)
    --[[
      name: Tween
      line: 190
      upvalues:
        tweenService (copy, index: 1)
    ]]
    local tween = tweenService:Create(instance, tweenInfo, propertyTable)
    tween:Play()

    return tween
end

v21.GetScaleObj = function(parent: Instance?, a78)
    --[[
      name: getScaleObj
      line: 196
    ]]
    local childName = a78 or "AnimScale"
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
local v83 = {Fit = true, FitScale = true, Size = true, CanvasScale = true}

local function inLayout(a85)
    --[[
      name: inLayout
      line: 220
    ]]
    local parent = a85.Parent
    return parent ~= nil and parent:FindFirstChildWhichIsA("UIGridStyleLayout") ~= nil
end

local v87 = setmetatable({}, {__mode = "k"})

local function offCentre(key, a90)
    --[[
      name: offCentre
      line: 225
      upvalues:
        runService (copy, index: 1)
        v87 (copy, index: 2)
    ]]
    if runService:IsStudio() and not v87[key] then
        v87[key] = true
        warn((`[UI] {key:GetFullName()}: a scale effect on an object that isn't centred ({a90}): it grows from a corner`))
    end
end

local function centreTarget(a92)
    --[[
      name: centreTarget
      line: 231
      upvalues:
        anchorPoint2 (copy, index: 1)
        inLayout (copy, index: 2)
    ]]
    local scaler = a92:FindFirstChild("Scaler")

    if scaler and scaler:IsA("GuiObject") and scaler.AnchorPoint == anchorPoint2 then
        local fx = scaler:FindFirstChild("Fx")
        local v95 = if fx and fx:IsA("GuiObject") then fx else scaler

        return v95, true
    end

    local v96 = a92.AnchorPoint == anchorPoint2 and not inLayout(a92)

    return a92, v96
end

function v21.CenterScale(key, a98)
    --[[
      name: CenterScale
      line: 239
      upvalues:
        centreTarget (copy, index: 1)
        runService (copy, index: 2)
        v87 (copy, index: 3)
        v83 (copy, index: 4)
        inLayout (copy, index: 5)
    ]]
    local parent, v100 = centreTarget(key)
    if not v100 then
        local v101

        if inLayout(key) then
            v101 = "a list / grid child"
        else
            v101 = "AnchorPoint " .. tostring(key.AnchorPoint)
        end

        if runService:IsStudio() and not v87[key] then
            v87[key] = true
            warn((`[UI] {key:GetFullName()}: a scale effect on an object that isn't centred ({v101}): it grows from a corner`))
        end
    end

    for _, child in parent:GetChildren() do
        if child:IsA("UIScale") and not v83[child.Name] then
            return child
        end
    end

    local name = a98 or "AnimScale"
    local v105 = parent:FindFirstChild(name)

    if v105 and v105:IsA("UIScale") then
        return v105
    end

    v105 = Instance.new("UIScale")
    v105.Name = name
    v105.Parent = parent

    return v105
end

local v106 = setmetatable({}, {__mode = "k"})

local function chainScale(parent2: Instance?)
    --[[
      name: chainScale
      line: 254
    ]]
    local v109 = 1
    local parent = parent2.Parent

    while parent and not parent:IsA("LayerCollector") do
        if const uiScale = parent:FindFirstChildWhichIsA("UIScale") then
            v109 *= uiScale.Scale
        end

        parent = parent.Parent
    end

    return v109
end

local function popScale(parent: Instance?, a114)
    --[[
      name: popScale
      line: 266
      upvalues:
        centreTarget (copy, index: 1)
        v21 (copy, index: 2)
        runService (copy, index: 3)
        v87 (copy, index: 4)
        v106 (copy, index: 5)
        chainScale (copy, index: 6)
        anchorPoint2 (copy, index: 7)
    ]]
    local _, v116 = centreTarget(parent)
    if v116 then
        return v21.CenterScale(parent)
    end

    local parent2 = parent.Parent
    local v118 = parent2 ~= nil and parent2:FindFirstChildWhichIsA("UIGridStyleLayout") ~= nil
    if v118 then
        if runService:IsStudio() and not v87[parent] then
            v87[parent] = true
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

    local v121
    local v122 = v106[parent]

    if v122 then
        v121 = v122
    elseif not (0 < parent.AbsoluteSize.X) then
        v121 = v122
    elseif not (0 < parent.AbsoluteSize.Y) then
        v121 = v122
    else
        local uiScale = parent:FindFirstChildWhichIsA("UIScale")
        local v124 = chainScale(parent)
        local v125 = not uiScale and 1 or uiScale.Scale
        local v126 = math.max(v124 * v125, 0.001)
        local v127 = parent.AbsoluteSize / v126
        local anchorPoint = parent.AnchorPoint
        v121 = {n = 0, anchor = anchorPoint, base = parent.Position, pos = parent.Position + UDim2.fromOffset((0.5 - anchorPoint.X) * v127.X, (0.5 - anchorPoint.Y) * v127.Y)}
        v106[parent] = v121
        parent.AnchorPoint = anchorPoint2
        parent.Position = v121.pos
    end

    if v121 then
        local n2 = v121.n + 1
        v121.n = n2
        local n = v121.n

        task.delay(
            a114 + 0.05,
            function()
                --[[
                  line: 290
                  upvalues:
                    v106 (copy, index: 1)
                    parent (copy, index: 2)
                    v121 (ref,  index: 3)
                    n (copy, index: 4)
                ]]
                if v106[parent] == v121 and v121.n == n then
                    v106[parent] = nil
                    parent.AnchorPoint = v121.anchor

                    if parent.Position == v121.pos then
                        parent.Position = v121.base
                    end
                end
            end
        )
    end

    local centerScale = v21.CenterScale

    return centerScale(parent)
end

function v21.Pop(parent: Instance?, a133, a134)
    --[[
      name: Pop
      line: 305
      upvalues:
        Theme (copy, index: 1)
        popScale (copy, index: 2)
        v21 (copy, index: 3)
    ]]
    local v135 = a134 or Theme.Tween.Pop
    local v136 = popScale(parent, v135.Time + v135.DelayTime)
    v136.Scale = a133 or 0.6
    v21.Tween(v136, v135, {Scale = 1})
end

function v21.Bump(parent: Instance?, a138)
    --[[
      name: Bump
      line: 313
      upvalues:
        Theme (copy, index: 1)
        popScale (copy, index: 2)
        v21 (copy, index: 3)
    ]]
    local popSmall = Theme.Tween.PopSmall
    local v140 = popScale(parent, popSmall.Time + popSmall.DelayTime)
    v140.Scale = 1 + (a138 or 0.15)
    v21.Tween(v140, popSmall, {Scale = 1})
end

function v21.SlideIn(a141, a142, a143, a144)
    --[[
      name: SlideIn
      line: 321
      upvalues:
        v21 (copy, index: 1)
        Theme (copy, index: 2)
    ]]
    local v145

    if a144 then
        v145 = a144
    else
        local slideTarget = a141:GetAttribute("_slideTarget")

        if typeof(slideTarget) ~= "UDim2" then
            v145 = a141.Position
        else
            v145 = slideTarget
        end
    end

    local v147 = a142 or Vector2.new(0, 24)
    a141:SetAttribute("_slideTarget", v145)
    a141.Position = v145 + UDim2.fromOffset(v147.X, v147.Y)
    local v148 = v21.Tween(a141, (a143 or Theme.Tween.Smooth), {Position = v145})

    v148.Completed:Connect(
        function(a149)
            --[[
              line: 331
              upvalues:
                a141 (copy, index: 1)
            ]]
            if a149 == Enum.PlaybackState.Completed then
                a141:SetAttribute("_slideTarget", nil)
            end
        end
    )

    return v148
end

local function fadeProps(a151)
    --[[
      name: fadeProps
      line: 340
    ]]
    local v152 = {}

    if a151:IsA("GuiObject") then
        v152.BackgroundTransparency = a151.BackgroundTransparency
    end

    if a151:IsA("TextLabel") or a151:IsA("TextButton") or a151:IsA("TextBox") then
        v152.TextTransparency = a151.TextTransparency
    elseif a151:IsA("ImageLabel") or a151:IsA("ImageButton") or a151:IsA("ViewportFrame") then
        v152.ImageTransparency = a151.ImageTransparency
    elseif a151:IsA("UIStroke") then
        v152.Transparency = a151.Transparency
    end

    for v153, v154 in v152 do
        if 1 <= v154 then
            v152[v153] = nil
        end
    end

    if next(v152) then
        return v152
    end

    return nil
end

local v155 = setmetatable({}, {__mode = "k"})

local function capture(key)
    --[[
      name: capture
      line: 363
      upvalues:
        v155 (copy, index: 1)
        fadeProps (copy, index: 2)
    ]]
    if const v158 = v155[key] then
        return v158
    end

    local v159 = {}

    if const v160 = fadeProps(key) then
        v159[key] = v160
    end

    for _, descendant in key:GetDescendants() do
        if const v163 = fadeProps(descendant) then
            v159[descendant] = v163
        end
    end

    v155[key] = v159

    return v159
end

function v21.ResetFade(key)
    --[[
      name: ResetFade
      line: 383
      upvalues:
        v155 (copy, index: 1)
    ]]
    v155[key] = nil
end

function v21.FadeIn(key, a166)
    --[[
      name: FadeIn
      line: 388
      upvalues:
        Theme (copy, index: 1)
        capture (copy, index: 2)
        v21 (copy, index: 3)
    ]]
    local v167 = a166 or Theme.Tween.Smooth

    for v168, v169 in capture(key) do
        if v168 == key or v168:IsDescendantOf(key) then
            for v170 in v169 do
                v168[v170] = 1
            end

            v21.Tween(v168, v167, v169)
        end
    end
end

function v21.FadeOut(key, a172)
    --[[
      name: FadeOut
      line: 401
      upvalues:
        Theme (copy, index: 1)
        capture (copy, index: 2)
        v21 (copy, index: 3)
    ]]
    local v173 = a172 or Theme.Tween.Close

    for v174, v175 in capture(key) do
        if v174 == key or v174:IsDescendantOf(key) then
            local v176 = {}

            for v177 in v175 do
                v176[v177] = 1
            end

            v21.Tween(v174, v173, v176)
        end
    end
end

function v21.Unfade(key)
    --[[
      name: Unfade
      line: 415
      upvalues:
        capture (copy, index: 1)
    ]]
    for v179, v180 in capture(key) do
        if v179 == key or v179:IsDescendantOf(key) then
            for v181, v182 in v180 do
                v179[v181] = v182
            end
        end
    end
end

function v21.Enter(a183, a184, a185, a186)
    --[[
      name: Enter
      line: 426
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v187 = a185 or 0
    v21.SlideIn(a183, a184, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v187), a186)
    v21.FadeIn(a183, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v187))
end

function v21.Shake(a188, a189)
    --[[
      name: Shake
      line: 433
    ]]
    local v190
    local shakeBase = a188:GetAttribute("_shakeBase")

    if shakeBase ~= nil then
        v190 = shakeBase
    else
        local v192
        local slideTarget = a188:GetAttribute("_slideTarget")

        if typeof(slideTarget) ~= "UDim2" then
            v192 = a188.Position
        else
            v192 = slideTarget
        end

        a188:SetAttribute("_shakeBase", v192)
        v190 = v192
    end

    local v194 = a189 or 8

    task.spawn(
        function()
            --[[
              line: 441
              upvalues:
                v194 (copy, index: 1)
                a188 (copy, index: 2)
                v190 (ref,  index: 3)
            ]]
            for _, v196 in {v194, -v194, v194 * 0.6, -v194 * 0.6, v194 * 0.3, 0} do
                a188.Position = v190 + UDim2.fromOffset(v196, 0)
                task.wait(0.03)
            end

            a188.Position = v190
            a188:SetAttribute("_shakeBase", nil)
        end
    )
end

function v21.CountUp(parent: Instance?, a198, a199)
    --[[
      name: CountUp
      line: 452
      upvalues:
        v21 (copy, index: 1)
    ]]
    local v200 = a198 or v21.FormatNumber
    local numberValue = Instance.new("NumberValue")
    numberValue.Parent = parent
    local v202 = 0

    numberValue.Changed:Connect(
        function(value: number)
            --[[
              line: 457
              upvalues:
                v202 (ref,  index: 1)
                parent (copy, index: 2)
                v200 (copy, index: 3)
            ]]
            v202 = value
            parent.Text = v200((math.floor(value + 0.5)))
        end
    )

    local v204 = nil

    return function(value: number, a206)
        --[[
          line: 462
          upvalues:
            v204 (ref,  index: 1)
            numberValue (copy, index: 2)
            parent (copy, index: 3)
            v200 (copy, index: 4)
            a199 (copy, index: 5)
            v202 (ref,  index: 6)
            v21 (copy, index: 7)
        ]]
        if v204 then
            v204:Cancel()
        end

        if a206 then
            numberValue.Value = value
            parent.Text = v200((math.floor(value + 0.5)))

            return
        end

        local v207 = a199 or math.clamp(math.abs(value - v202) / 400, 0.35, 1.2)
        v204 = v21.Tween(numberValue, TweenInfo.new(v207, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Value = value})
    end
end

function v21.FormatNumber(a208: number)
    --[[
      name: FormatNumber
      line: 476
    ]]
    local text = tostring((math.floor((math.abs(a208)))))
    local text2 = text:reverse():gsub("(%d%d%d)", "%1,"):reverse()

    if text2:sub(1, 1) == "," then
        text2 = text2:sub(2)
    end

    local v211 = not (a208 < 0) and "" or "-"

    return v211 .. text2
end

function v21.FormatCompact(a212: number)
    --[[
      name: FormatCompact
      line: 485
      upvalues:
        v21 (copy, index: 1)
    ]]
    local formattedText
    local absoluteValue = math.abs(a212)

    if not (1e+06 <= absoluteValue) then
        if not (10000 <= absoluteValue) then
            return v21.FormatNumber(a212)
        end

        formattedText = string.format("%.1fK", absoluteValue / 1000)
    else
        formattedText = string.format("%.2fM", absoluteValue / 1e+06)
    end

    local v215 = formattedText:gsub("%.0+([KM])$", "%1"):gsub("(%.%d)0([KM])$", "%1%2")
    local v216 = not (a212 < 0) and "" or "-"

    return v216 .. v215
end

function v21.FormatTime(a217: number)
    --[[
      name: FormatTime
      line: 499
    ]]
    local v218 = math.max(0, (math.ceil(a217)))
    return string.format("%d:%02d", v218 // 60, v218 % 60)
end

v21.Scale = 1
v21.ScaleChanged = Signal.new()
v21.BackdropCanvas = nil
v21.Touch = false
v21.Compact = false
v21.Tablet = false
v21.LayoutChanged = Signal.new()
v21.TouchChanged = Signal.new()
v21.COMPACT_DESIGN = Vector2.new(1280, 600)
v21.TV_DESIGN = Vector2.new(1280, 720)
v21.Gamepad = false
v21.GamepadChanged = Signal.new()
v21.TenFoot = false
v21.DebugDevice = nil
v21.TouchDevice = InputMode.TouchDevice()

local function decideTouch()
    --[[
      name: decideTouch
      line: 539
      upvalues:
        InputMode (copy, index: 1)
    ]]
    return InputMode.Get() == "touch"
end

local touch = InputMode.Get() == "touch"
v21.Touch = touch

local function computeScale()
    --[[
      name: computeScale
      line: 544
      upvalues:
        v21 (copy, index: 1)
        workspace (copy, index: 2)
        Theme (copy, index: 3)
    ]]
    local v222, v223, v224

    if const debugDevice = v21.DebugDevice then
        local compact = debugDevice.compact ~= false
        local tablet = compact and debugDevice.tablet == true
        v222 = debugDevice.scale
        v223, v224 = compact, tablet
    else
        local camera = workspace.CurrentCamera
        local v229 = camera and camera.ViewportSize or Theme.DesignSize

        if v229.X < 2 or v229.Y < 2 then
            return 1
        end

        local v230
        local maxValue
        local v232 = v21.Touch or v21.TouchDevice or v229.Y < 560
        local v233 = v232
        local v234 = v21.TenFoot and not v232

        if v232 then
            v230 = v21.COMPACT_DESIGN
        else
            v230 = if v234 then v21.TV_DESIGN else Theme.DesignSize
        end

        local v235 = math.min(v229.X / v230.X, v229.Y / v230.Y)

        if v234 then
            maxValue = 3.2
        else
            maxValue = 1.6
        end

        v222 = math.clamp(v235, 0.4, maxValue)
        local v236 = v232 and 760 <= v229.Y / v222
        v223, v224 = v233, v236
    end

    local compact = v21.Compact

    if v223 ~= compact or v224 ~= v21.Tablet then
        v21.Compact = v223
        v21.Tablet = v224
        task.defer(
            function()
                --[[
                  line: 567
                  upvalues:
                    v21 (copy, index: 1)
                    v223 (ref,  index: 2)
                ]]
                v21.LayoutChanged:Fire(v223)
            end
        )
    end

    return v222
end

local v238 = {}

local function applyScale()
    --[[
      name: applyScale
      line: 576
      upvalues:
        computeScale (copy, index: 1)
        v21 (copy, index: 2)
        workspace (copy, index: 3)
        Theme (copy, index: 4)
        v238 (copy, index: 5)
    ]]
    local scale = computeScale()
    v21.Scale = scale
    local debugDevice = v21.DebugDevice
    local camera = workspace.CurrentCamera
    local v243 = camera and camera.ViewportSize or Theme.DesignSize

    for _, v245 in v238 do
        v245.scale.Scale = scale

        if debugDevice then
            v245.frame.Size = UDim2.fromOffset(debugDevice.rect.X / scale, debugDevice.rect.Y / scale)
            v245.frame.Position = if debugDevice.topLeft then UDim2.new() else UDim2.fromOffset(math.floor((v243.X - debugDevice.rect.X) / 2), (math.floor((v243.Y - debugDevice.rect.Y) / 2)))
        else
            v245.frame.Size = UDim2.fromScale(1 / scale, 1 / scale)
            v245.frame.Position = UDim2.new()
        end
    end

    v21.ScaleChanged:Fire(scale)
end

local function setTouch(touch)
    --[[
      name: setTouch
      line: 597
      upvalues:
        v21 (copy, index: 1)
        applyScale (copy, index: 2)
    ]]
    if touch == v21.Touch then
        return
    end

    v21.Touch = touch
    applyScale()
    v21.TouchChanged:Fire(touch)
end

local count = 0
local v249 = nil

local function reconsiderTouch()
    --[[
      name: reconsiderTouch
      line: 608
      upvalues:
        v21 (copy, index: 1)
        InputMode (copy, index: 2)
        v249 (ref,  index: 3)
        count (ref,  index: 4)
        applyScale (copy, index: 5)
    ]]
    if v21.DebugDevice then
        return
    end

    local touch = InputMode.Get() == "touch"

    if touch ~= v21.Touch then
        if v249 ~= touch then
            v249 = touch
            count += 1
            local v252 = count

            task.delay(
                0.3,
                function()
                    --[[
                      line: 626
                      upvalues:
                        v252 (copy, index: 1)
                        count (ref,  index: 2)
                        v249 (ref,  index: 3)
                        v21 (copy, index: 4)
                        InputMode (copy, index: 5)
                        touch (copy, index: 6)
                        applyScale (copy, index: 7)
                    ]]
                    if v252 ~= count then
                        return
                    end

                    v249 = nil

                    if not v21.DebugDevice then
                        local v253 = InputMode.Get() == "touch"

                        if v253 == touch then
                            local touch2 = touch

                            if touch2 ~= v21.Touch then
                                v21.Touch = touch2
                                applyScale()
                                v21.TouchChanged:Fire(touch2)
                            end
                        end
                    end
                end
            )
        end
    elseif v249 ~= nil then
        v249 = nil
        count += 1
    end
end

InputMode.DeviceChanged:Connect(
    function()
        --[[
          name: onDevice
          line: 638
          upvalues:
            InputMode (copy, index: 1)
            v21 (copy, index: 2)
            applyScale (copy, index: 3)
        ]]
        local touchDevice = InputMode.TouchDevice()

        if touchDevice ~= v21.TouchDevice then
            v21.TouchDevice = touchDevice
            applyScale()
            v21.TouchChanged:Fire(v21.Touch)
        end
    end
)

local v256 = nil

local function decideGamepad()
    --[[
      name: decideGamepad
      line: 654
      upvalues:
        v256 (ref,  index: 1)
        v21 (copy, index: 2)
        InputMode (copy, index: 3)
        userInputService (copy, index: 4)
    ]]
    if v256 ~= nil then
        return v256
    end

    if v21.Touch then
        return false
    end

    if v21.TouchDevice and not v21.DebugDevice and InputMode.Get() ~= "keyboard" then
        return true
    end

    return InputMode.Get() == "gamepad" or v21.TenFoot and not userInputService.KeyboardEnabled
end

local function reconsiderGamepad()
    --[[
      name: reconsiderGamepad
      line: 667
      upvalues:
        v256 (ref,  index: 1)
        v21 (copy, index: 2)
        InputMode (copy, index: 3)
        userInputService (copy, index: 4)
    ]]
    local gamepad

    if v256 == nil then
        gamepad = not v21.Touch
            and (v21.TouchDevice and not v21.DebugDevice and InputMode.Get() ~= "keyboard"
                or InputMode.Get() == "gamepad"
                or v21.TenFoot and not userInputService.KeyboardEnabled)
    else
        gamepad = v256
    end

    if gamepad ~= v21.Gamepad then
        v21.Gamepad = gamepad
        v21.GamepadChanged:Fire(gamepad)
    end
end

InputMode.Changed:Connect(
    function()
        --[[
          line: 674
          upvalues:
            reconsiderTouch (copy, index: 1)
            v256 (ref,  index: 2)
            v21 (copy, index: 3)
            InputMode (copy, index: 4)
            userInputService (copy, index: 5)
        ]]
        local gamepad
        reconsiderTouch()

        if v256 == nil then
            gamepad = not v21.Touch
                and (v21.TouchDevice and not v21.DebugDevice and InputMode.Get() ~= "keyboard"
                    or InputMode.Get() == "gamepad"
                    or v21.TenFoot and not userInputService.KeyboardEnabled)
        else
            gamepad = v256
        end

        if gamepad ~= v21.Gamepad then
            v21.Gamepad = gamepad
            v21.GamepadChanged:Fire(gamepad)
        end
    end
)

v21.TouchChanged:Connect(reconsiderGamepad)

function v21.SetDebugGamepad(debugGamepad)
    --[[
      name: SetDebugGamepad
      line: 679
      upvalues:
        runService (copy, index: 1)
        v256 (ref,  index: 2)
        v21 (copy, index: 3)
        InputMode (copy, index: 4)
        userInputService (copy, index: 5)
    ]]
    local gamepad

    if not runService:IsStudio() then
        return
    end

    v256 = debugGamepad

    if v256 == nil then
        gamepad = not v21.Touch
            and (v21.TouchDevice and not v21.DebugDevice and InputMode.Get() ~= "keyboard"
                or InputMode.Get() == "gamepad"
                or v21.TenFoot and not userInputService.KeyboardEnabled)
    else
        gamepad = v256
    end

    if gamepad ~= v21.Gamepad then
        v21.Gamepad = gamepad
        v21.GamepadChanged:Fire(gamepad)
    end
end

local function setTenFoot(tenFoot)
    --[[
      name: setTenFoot
      line: 689
      upvalues:
        v21 (copy, index: 1)
        applyScale (copy, index: 2)
        v256 (ref,  index: 3)
        InputMode (copy, index: 4)
        userInputService (copy, index: 5)
    ]]
    if tenFoot ~= v21.TenFoot then
        local gamepad
        v21.TenFoot = tenFoot
        applyScale()

        if v256 == nil then
            gamepad = not v21.Touch
                and (v21.TouchDevice and not v21.DebugDevice and InputMode.Get() ~= "keyboard"
                    or InputMode.Get() == "gamepad"
                    or v21.TenFoot and not userInputService.KeyboardEnabled)
        else
            gamepad = v256
        end

        if gamepad ~= v21.Gamepad then
            v21.Gamepad = gamepad
            v21.GamepadChanged:Fire(gamepad)
        end

        v21.TouchChanged:Fire(v21.Touch)
    end
end

local success, isTenFootInterface = pcall(
    function()
        --[[
          line: 698
          upvalues:
            guiService (copy, index: 1)
        ]]
        return guiService:IsTenFootInterface()
    end
)
v21.TenFoot = success and (isTenFootInterface == true)

function v21.SetDebugTenFoot(debugTenFoot)
    --[[
      name: SetDebugTenFoot
      line: 703
      upvalues:
        v21 (copy, index: 1)
        applyScale (copy, index: 2)
        v256 (ref,  index: 3)
        InputMode (copy, index: 4)
        userInputService (copy, index: 5)
    ]]
    if debugTenFoot ~= v21.TenFoot then
        local gamepad
        v21.TenFoot = debugTenFoot
        applyScale()

        if v256 == nil then
            gamepad = not v21.Touch
                and (v21.TouchDevice and not v21.DebugDevice and InputMode.Get() ~= "keyboard"
                    or InputMode.Get() == "gamepad"
                    or v21.TenFoot and not userInputService.KeyboardEnabled)
        else
            gamepad = v256
        end

        if gamepad ~= v21.Gamepad then
            v21.Gamepad = gamepad
            v21.GamepadChanged:Fire(gamepad)
        end

        v21.TouchChanged:Fire(v21.Touch)
    end
end

if v256 == nil then
    gamepad = not v21.Touch
        and (v21.TouchDevice and not v21.DebugDevice and InputMode.Get() ~= "keyboard"
            or InputMode.Get() == "gamepad"
            or v21.TenFoot and not userInputService.KeyboardEnabled)
else
    gamepad = v256
end

v21.Gamepad = gamepad

function v21.SetDebugDevice(debugDevice, a271)
    --[[
      name: SetDebugDevice
      line: 708
      upvalues:
        v21 (copy, index: 1)
        count (ref,  index: 2)
        v249 (ref,  index: 3)
        InputMode (copy, index: 4)
        applyScale (copy, index: 5)
    ]]
    v21.DebugDevice = debugDevice
    count += 1
    v249 = nil
    local touch = if debugDevice then a271 ~= false else InputMode.Get() == "touch"

    if touch == v21.Touch then
        applyScale()
        return
    end

    if touch == v21.Touch then
        return
    end

    v21.Touch = touch
    applyScale()
    v21.TouchChanged:Fire(touch)
end

local viewportSizeChangedConnection = nil

local function hookCamera()
    --[[
      name: hookCamera
      line: 721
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
local v277 = {}

v21.TouchChanged:Connect(
    function(a278)
        --[[
          line: 737
          upvalues:
            v277 (copy, index: 1)
            v21 (copy, index: 2)
        ]]
        for v279 in v277 do
            v279.ScreenInsets = if not a278 and not v21.TouchDevice and not v21.TenFoot then Enum.ScreenInsets.None else Enum.ScreenInsets.DeviceSafeInsets
        end
    end
)

function v21.Screen(name, displayOrder, parent, a283)
    --[[
      name: Screen
      line: 744
      upvalues:
        v21 (copy, index: 1)
        v277 (copy, index: 2)
        v238 (copy, index: 3)
    ]]
    local fullBleed = a283 ~= nil and a283.fullBleed == true
    local parent2 = v21.new("ScreenGui", {ResetOnSpawn = false, IgnoreGuiInset = true, Name = name, DisplayOrder = displayOrder, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})
    parent2.ScreenInsets = if (v21.Touch or v21.TouchDevice or v21.TenFoot) and not fullBleed then Enum.ScreenInsets.DeviceSafeInsets else Enum.ScreenInsets.None

    if not fullBleed then
        v277[parent2] = true
        parent2.Destroying:Connect(
            function()
                --[[
                  line: 756
                  upvalues:
                    v277 (copy, index: 1)
                    parent2 (copy, index: 2)
                ]]
                v277[parent2] = nil
            end
        )
    end

    local v286 = v21.new("Frame", {Name = "Canvas", Size = UDim2.fromScale(1, 1), Parent = parent2})
    local scale = v21.new("UIScale", {Name = "CanvasScale", Parent = v286})
    table.insert(v238, {frame = v286, scale = scale})
    scale.Scale = v21.Scale
    v286.Size = UDim2.fromScale(1 / v21.Scale, 1 / v21.Scale)
    parent2.Parent = parent

    return parent2, v286
end

function v21.CanvasSize()
    --[[
      name: CanvasSize
      line: 770
      upvalues:
        v21 (copy, index: 1)
        workspace (copy, index: 2)
        Theme (copy, index: 3)
    ]]
    if const debugDevice = v21.DebugDevice then
        return debugDevice.rect / debugDevice.scale
    end

    local camera = workspace.CurrentCamera
    local v290 = camera and camera.ViewportSize or Theme.DesignSize

    return v290 / v21.Scale
end

v21.TopInsetChanged = Signal.new()

function v21.TopInset()
    --[[
      name: TopInset
      line: 782
      upvalues:
        v21 (copy, index: 1)
        guiService (copy, index: 2)
    ]]
    local y

    if const debugDevice = v21.DebugDevice then
        return (debugDevice.topInset or 60) + 4
    end

    local success, topbarInset = pcall(
        function()
            --[[
              line: 787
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

    return math.ceil(y / math.max(v21.Scale, 0.01)) + 4
end

function v21.TopCentreY(a295)
    --[[
      name: TopCentreY
      line: 798
      upvalues:
        v21 (copy, index: 1)
        guiService (copy, index: 2)
        workspace (copy, index: 3)
    ]]
    if v21.DebugDevice then
        return v21.TopInset()
    end

    local success, topbarInset = pcall(
        function()
            --[[
              line: 802
              upvalues:
                guiService (copy, index: 1)
            ]]
            return guiService.TopbarInset
        end
    )

    if not success or not topbarInset or topbarInset.Width <= 0 then
        return v21.TopInset()
    end

    local v299 = if const camera = workspace.CurrentCamera then camera.ViewportSize.X else 0
    local v300 = (a295 * math.max(v21.Scale, 0.01)) / 2 + 2
    local v301 = v299 / 2

    if (topbarInset.Min.X + v21.TopbarReserved) + 8 <= v301 - v300 and v301 + v300 <= topbarInset.Max.X then
        return 6
    end

    return v21.TopInset()
end

v21.TopbarReserved = 0
pcall(
    function()
        --[[
          line: 822
          upvalues:
            guiService (copy, index: 1)
            v21 (copy, index: 2)
        ]]
        guiService:GetPropertyChangedSignal("TopbarInset"):Connect(
            function()
                --[[
                  line: 823
                  upvalues:
                    v21 (copy, index: 1)
                ]]
                v21.TopInsetChanged:Fire()
            end
        )
    end
)
v21.ScaleChanged:Connect(
    function()
        --[[
          line: 827
          upvalues:
            v21 (copy, index: 1)
        ]]
        v21.TopInsetChanged:Fire()
    end
)

function v21.OnResize(callback)
    --[[
      name: OnResize
      line: 834
      upvalues:
        v21 (copy, index: 1)
    ]]
    local isBusy = false

    v21.ScaleChanged:Connect(
        function()
            --[[
              line: 836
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
                      line: 841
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

v21.ChatChanged = Signal.new()
v21.DebugChatRect = nil
local result = nil

local function unionRect(a306, absolutePosition, absoluteSize)
    --[[
      name: unionRect
      line: 863
    ]]
    if absoluteSize.X < 2 or absoluteSize.Y < 2 then
        return a306
    end

    if not a306 then
        return Rect.new(absolutePosition, absolutePosition + absoluteSize)
    end

    return Rect.new(math.min(a306.Min.X, absolutePosition.X), math.min(a306.Min.Y, absolutePosition.Y), math.max(a306.Max.X, absolutePosition.X + absoluteSize.X), (math.max(a306.Max.Y, absolutePosition.Y + absoluteSize.Y)))
end

local function readChatRect()
    --[[
      name: readChatRect
      line: 878
      upvalues:
        v21 (copy, index: 1)
        unionRect (copy, index: 2)
    ]]
    local v310

    if v21.DebugChatRect then
        return v21.DebugChatRect
    end

    local starterGui = game:GetService("StarterGui")

    if not starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
        return nil
    end

    local success, core = pcall(
        function()
            --[[
              line: 886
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
    local v315 = nil
    v310 = if const chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration") then if chatWindowConfiguration.Enabled then unionRect(v315, chatWindowConfiguration.AbsolutePosition, chatWindowConfiguration.AbsoluteSize) else v315 else v315
    local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

    if chatInputBarConfiguration and chatInputBarConfiguration.Enabled then
        v310 = unionRect(v310, chatInputBarConfiguration.AbsolutePosition, chatInputBarConfiguration.AbsoluteSize)
    end

    if v310 then
        return v310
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

    local v322

    for _, child in frame:GetChildren() do
        if child:IsA("GuiObject") then
            if not child.Visible then
                continue
            end

            if not string.find(child.Name, "ParentFrame", 1, true) then
                continue
            end

            v322 = unionRect(v322, child.AbsolutePosition, child.AbsoluteSize)
        end
    end

    return v322
end

local function sameRect(result, result2)
    --[[
      name: sameRect
      line: 929
    ]]
    if result ~= nil and result2 ~= nil then
        local v328 = math.abs(result.Min.X - result2.Min.X) < 2
            and math.abs(result.Min.Y - result2.Min.Y) < 2
            and math.abs(result.Max.X - result2.Max.X) < 2
            and math.abs(result.Max.Y - result2.Max.Y) < 2
        return v328
    end

    return result == result2
end

local v329 = 0

runService.Heartbeat:Connect(
    function(deltaTime: number)
        --[[
          line: 938
          upvalues:
            v329 (ref,  index: 1)
            readChatRect (copy, index: 2)
            sameRect (copy, index: 3)
            result (ref,  index: 4)
            v21 (copy, index: 5)
        ]]
        local result2
        v329 += deltaTime

        if v329 < 0.2 then
            return
        end

        v329 = 0
        local success, result3 = pcall(readChatRect)

        if success then
            result2 = result3
        else
            result2 = nil
        end

        if not sameRect(result2, result) then
            result = result2
            v21.ChatChanged:Fire(result2)
        end
    end
)

function v21.ChatRect()
    --[[
      name: ChatRect
      line: 952
      upvalues:
        result (ref, index: 1)
    ]]
    return result
end

function v21.ChatRectIn(a334)
    --[[
      name: ChatRectIn
      line: 956
      upvalues:
        result (ref,  index: 1)
        v21 (copy, index: 2)
    ]]
    local result2 = result
    if not result2 then
        return nil
    end

    local absolutePosition = a334.AbsolutePosition
    local v337 = math.max(v21.Scale, 0.01)

    return Rect.new((result2.Min - absolutePosition) / v337, (result2.Max - absolutePosition) / v337)
end

local vector2 = Vector2.zero

local function trackPointer(input: InputObject)
    --[[
      name: trackPointer
      line: 968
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

function v21.PointerAbs()
    --[[
      name: PointerAbs
      line: 976
      upvalues:
        vector2 (ref, index: 1)
    ]]
    return vector2
end

function v21.Panel(a342)
    --[[
      name: Panel
      line: 986
      upvalues:
        colors (copy, index: 1)
        v21 (copy, index: 2)
        Theme (copy, index: 3)
    ]]
    local values = table.clone(a342)
    local radius = values.Radius
    local v345 = values.StrokeColor or colors.Stroke
    local strokeTransparency = values.StrokeTransparency or 0.9
    local noStroke = values.NoStroke
    local v348 = values.TopColor or colors.Panel
    local v349 = values.BottomColor or colors.PanelLo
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
    local parent = v21.new("Frame", values)
    local corner = v21.Corner
    local v353 = radius or Theme.Radius.Large
    corner(v353).Parent = parent
    v21.Gradient(v348, v349, 90).Parent = parent

    if not noStroke then
        v21.Stroke(v345, strokeThickness, strokeTransparency).Parent = parent
    end

    return parent
end

function v21.TeethTrim(a354)
    --[[
      name: TeethTrim
      line: 1009
      upvalues:
        v21 (copy, index: 1)
    ]]
    return v21.new("Frame", {Name = "Trim", Visible = false, Size = UDim2.fromOffset(0, 0), Parent = a354.Parent})
end

function v21.DropShadow(parent, a356, a357, a358)
    --[[
      name: DropShadow
      line: 1014
      upvalues:
        v21 (copy, index: 1)
        colors (copy, index: 2)
    ]]
    for v359, v360 in {0, 4, 9} do
        v21.new("Frame", {Name = "Shadow" .. v359, BackgroundColor3 = colors.Void, BackgroundTransparency = 1 - ((a358
            or 0.5) / (v359 * 1.6)), Size = UDim2.new(1, v360 * 2, 1, v360 * 2), Position = UDim2.fromOffset(-v360, -v360 + (a357
            or 6)), ZIndex = 0, (v21.Corner((a356 or 14) + v360)), Parent = parent})
    end
end

function v21.Bar(options)
    --[[
      name: Bar
      line: 1033
      upvalues:
        v21 (copy, index: 1)
        colors (copy, index: 2)
        Theme (copy, index: 3)
    ]]
    local new = v21.new
    local v363 = {Name = options.Name or "Bar"}
    local v364 = options.Size or UDim2.fromOffset(200, 10)
    v363.Size = v364
    local v365 = options.Position or UDim2.new()
    v363.Position = v365
    v363.AnchorPoint = options.AnchorPoint or Vector2.zero
    v363.BackgroundColor3 = options.TrackColor or colors.Inset
    v363.BackgroundTransparency = options.TrackTransparency or 0.2
    v363.LayoutOrder = options.LayoutOrder or 0
    v363.ClipsDescendants = true
    v363[1] = (v21.Corner((options.Radius or Theme.Radius.Pill)))
    v363.Parent = options.Parent
    local v366 = new("Frame", v363)

    if options.Stroke ~= false then
        v21.Stroke(colors.Stroke, 1.5, 0.8).Parent = v366
    end

    local new2 = v21.new
    local v368 = {Name = "Fill", Size = UDim2.fromScale((options.Value or 0), 1), BackgroundColor3 = Color3.new(1, 1, 1), [1] = (v21.Corner((options.Radius
        or Theme.Radius.Pill))), Parent = v366}
    local v369 = new2("Frame", v368)
    local gradient = v21.Gradient
    local v371 = Theme.Lighten((options.Color or colors.Accent), 0.2)
    local v372 = gradient(v371, (options.Color or colors.Accent), 90)
    v372.Parent = v369
    local v373 = nil

    return {
        Frame = v366,
        Fill = v369,
        Set = (function(a374: number, a375, a376)
            --[[
              name: Set
              line: 1062
              upvalues:
                v373 (ref,  index: 1)
                v369 (copy, index: 2)
                v21 (copy, index: 3)
                Theme (copy, index: 4)
            ]]
            local clampedValue = math.clamp(a374, 0, 1)

            if v373 then
                v373:Cancel()
                v373 = nil
            end

            if a375 then
                v369.Size = UDim2.fromScale(clampedValue, 1)
                return
            end

            v373 = v21.Tween(v369, (a376 or Theme.Tween.Smooth), {Size = UDim2.fromScale(clampedValue, 1)})
        end),
        SetColor = (function(color)
            --[[
              name: SetColor
              line: 1074
              upvalues:
                v372 (copy, index: 1)
                Theme (copy, index: 2)
            ]]
            v372.Color = ColorSequence.new(Theme.Lighten(color, 0.2), color)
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
v21.ButtonStyles = buttonStyles
local v380 = setmetatable({}, {__mode = "k"})
local v381 = setmetatable({}, {__mode = "k"})

function v21.TrackPress(key)
    --[[
      name: TrackPress
      line: 1132
      upvalues:
        v380 (copy, index: 1)
        v381 (copy, index: 2)
    ]]
    if v380[key] ~= nil then
        return
    end

    v380[key] = -math.huge
    v381[key] = -math.huge

    local function pointer(a384)
        --[[
          name: pointer
          line: 1137
        ]]
        return (a384.UserInputType == Enum.UserInputType.MouseButton1)
            or (a384.UserInputType == Enum.UserInputType.Touch)
    end

    key.MouseButton1Down:Connect(
        function()
            --[[
              line: 1140
              upvalues:
                v380 (copy, index: 1)
                key (copy, index: 2)
            ]]
            v380[key] = os.clock()
        end
    )

    key.InputBegan:Connect(
        function(a385)
            --[[
              line: 1143
              upvalues:
                v380 (copy, index: 1)
                key (copy, index: 2)
                pointer (copy, index: 3)
            ]]
            if pointer(a385) then
                v380[key] = os.clock()
            end
        end
    )

    key.MouseButton1Up:Connect(
        function()
            --[[
              line: 1148
              upvalues:
                v381 (copy, index: 1)
                key (copy, index: 2)
            ]]
            v381[key] = os.clock()
        end
    )

    key.InputEnded:Connect(
        function(a386)
            --[[
              line: 1151
              upvalues:
                v381 (copy, index: 1)
                key (copy, index: 2)
                pointer (copy, index: 3)
            ]]
            if pointer(a386) then
                v381[key] = os.clock()
            end
        end
    )
end

function v21.PressKind(a387, key)
    --[[
      name: PressKind
      line: 1158
      upvalues:
        guiService (copy, index: 1)
        v380 (copy, index: 2)
        v381 (copy, index: 3)
        v21 (copy, index: 4)
    ]]
    if typeof(a387) ~= "Instance" or not a387:IsA("InputObject") then
        if v21.Gamepad then
            return -1
        end

        return nil
    end

    local userInputType = a387.UserInputType

    if userInputType == Enum.UserInputType.Keyboard and key and guiService.SelectedObject ~= key then
        return nil
    end

    local v390 = key and v380[key]

    if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch or not v390 then
        return userInputType.Value
    end

    local v391 = v381[key]

    if v390 ~= -math.huge and (not (v390 <= v391) or not (3 < os.clock() - v391)) then
        return userInputType.Value
    end

    if userInputType == Enum.UserInputType.Touch then
        return -2
    end

    return nil
end

function v21.Button(options)
    --[[
      name: Button
      line: 1178
      upvalues:
        buttonStyles (copy, index: 1)
        v21 (copy, index: 2)
        fonts (copy, index: 3)
        colors (copy, index: 4)
        Signal (copy, index: 5)
        Theme (copy, index: 6)
        Sounds (copy, index: 7)
        Loc (copy, index: 8)
    ]]
    local v393
    local style = options.Style or "Primary"
    local v395 = buttonStyles[style] or buttonStyles.Primary
    local radius = options.Radius or 12
    local new = v21.new
    local v398 = {Selectable = true, Name = options.Name or "Button"}
    local v399 = options.Size or UDim2.fromOffset(220, 58)
    v398.Size = v399
    local v400 = options.Position or UDim2.new()
    v398.Position = v400
    v398.AnchorPoint = options.AnchorPoint or Vector2.zero
    v398.LayoutOrder = options.LayoutOrder or 0
    v398.ZIndex = options.ZIndex or 1
    v398.Visible = options.Visible ~= false
    local v401 = new("TextButton", v398)
    local parent = v21.new("Frame", {Name = "Scaler", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = v401})
    local hoverScale = parent:FindFirstChild("HoverScale")

    if not hoverScale or not hoverScale:IsA("UIScale") then
        v393 = Instance.new("UIScale")
        v393.Name = "HoverScale"
        v393.Parent = parent
    else
        v393 = hoverScale
    end

    local parent2 = v21.new("Frame", {Name = "Fx", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = parent})
    local v405 = v21.new("Frame", {Name = "Lip", BackgroundColor3 = v395.lip, Size = UDim2.new(1, 0, 1, -3), Position = UDim2.fromOffset(0, 3), (v21.Corner(radius)), Parent = parent2})
    local v406 = v21.new("Frame", {Name = "Face", BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, 0, 1, -3), (v21.Corner(radius)), Parent = parent2})
    local v407 = v21.Gradient(v395.top, v395.bottom, 90)
    v407.Parent = v406

    local v408 = v21.Stroke(v395.stroke, 1, 0.6)
    v408.Parent = v406
    local v409 = v21.new("Frame", {Name = "Glow", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), (v21.Corner(radius)), Parent = v406})
    local v410 = v21.new("Frame", {Name = "Content", Size = UDim2.fromScale(1, 1), (v21.List(Enum.FillDirection.Horizontal, options.Gap
        or 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v406})

    if options.Icon then
        options.Icon.LayoutOrder = 0
        options.Icon.Parent = v410
    end

    local new2 = v21.new
    local v412 = {Name = "Label", LayoutOrder = 1, Text = options.Text or "BUTTON", FontFace = options.Font
        or fonts.Display, TextSize = options.TextSize or 22, TextColor3 = v395.text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), Parent = v410}
    local v413 = new2("TextLabel", v412)
    local v414 = v21.TextStroke(colors.Void, 1, 1)
    v414.Parent = v413
    local textSize = v413.TextSize
    local v416 = false

    local function setSize(size)
        --[[
          name: setSize
          line: 1270
          upvalues:
            v416 (ref,  index: 1)
            v413 (copy, index: 2)
        ]]
        v416 = true
        v413.TextSize = size
        v416 = false
    end

    v413:GetPropertyChangedSignal("TextSize"):Connect(
        function()
            --[[
              line: 1275
              upvalues:
                v416 (ref,  index: 1)
                textSize (ref,  index: 2)
                v413 (copy, index: 3)
            ]]
            if not v416 then
                textSize = v413.TextSize
            end
        end
    )

    local function fitLabel()
        --[[
          name: fitLabel
          line: 1280
          upvalues:
            v406 (copy, index: 1)
            options (copy, index: 2)
            v410 (copy, index: 3)
            v413 (copy, index: 4)
            textSize (ref,  index: 5)
            v416 (ref,  index: 6)
        ]]
        local v420 = v406.AbsoluteSize.X * 0.92
        local icon = options.Icon

        if icon and icon.Parent == v410 and icon.Visible then
            v420 -= icon.AbsoluteSize.X + (options.Gap or 8)
        end

        local x = v413.AbsoluteSize.X
        local flooredValue = math.floor(textSize * 0.6)

        if 1 < v420 and v420 + 0.5 < x and flooredValue < v413.TextSize then
            local textSize2 = math.max(flooredValue, (math.floor((v413.TextSize * v420) / x)))
            v416 = true
            v413.TextSize = textSize2
            v416 = false
        end
    end

    local function refit()
        --[[
          name: refit
          line: 1292
          upvalues:
            v413 (copy, index: 1)
            textSize (ref,  index: 2)
            v416 (ref,  index: 3)
            fitLabel (copy, index: 4)
        ]]
        if v413.TextSize ~= textSize then
            v416 = true
            v413.TextSize = textSize
            v416 = false
        end

        task.defer(fitLabel)
    end

    v413:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLabel)
    v413:GetPropertyChangedSignal("Text"):Connect(refit)
    v406:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLabel)
    local v426 = {Instance = v401, Face = v406, Label = v413, Content = v410, Activated = Signal.new(), Enabled = options.Enabled ~= false, Style = style}
    local v427 = false
    local v428 = false

    local function applyStyle()
        --[[
          name: applyStyle
          line: 1316
          upvalues:
            v426 (copy, index: 1)
            buttonStyles (copy, index: 2)
            v407 (copy, index: 3)
            v405 (copy, index: 4)
            v408 (copy, index: 5)
            v413 (copy, index: 6)
            v414 (copy, index: 7)
        ]]
        local v430 = not v426.Enabled and "Disabled" or v426.Style
        local v431 = buttonStyles[v430] or buttonStyles.Primary
        v407.Color = ColorSequence.new(v431.top, v431.bottom)
        v405.BackgroundColor3 = v431.lip
        v408.Color = v431.stroke
        v413.TextColor3 = v431.text
        v414.Transparency = 1
    end

    local function refresh()
        --[[
          name: refresh
          line: 1326
          upvalues:
            v428 (ref,  index: 1)
            v21 (copy, index: 2)
            v406 (copy, index: 3)
            Theme (copy, index: 4)
            v427 (ref,  index: 5)
            v426 (copy, index: 6)
            v393 (copy, index: 7)
            v409 (copy, index: 8)
        ]]
        local backgroundTransparency
        local v434 = v428 and 2 or 0
        v21.Tween(v406, Theme.Tween.Instant, {Position = UDim2.fromOffset(0, v434)})
        local scale = v428 and 0.96 or v427 and (v426.Enabled and 1.04 or 1) or 1
        v21.Tween(v393, Theme.Tween.PopSmall, {Scale = scale})
        local tween = v21.Tween
        local fast = Theme.Tween.Fast
        local v438 = {}

        if v427 and v426.Enabled then
            backgroundTransparency = 0.86
        else
            backgroundTransparency = 1
        end

        v438.BackgroundTransparency = backgroundTransparency
        tween(v409, fast, v438)
    end

    v401.MouseEnter:Connect(
        function()
            --[[
              line: 1334
              upvalues:
                v427 (ref,  index: 1)
                v426 (copy, index: 2)
                v21 (copy, index: 3)
                Sounds (copy, index: 4)
                refresh (copy, index: 5)
            ]]
            v427 = true

            if v426.Enabled and not v21.Touch then
                Sounds.Play("Hover")
            end

            refresh()
        end
    )

    v401.MouseLeave:Connect(
        function()
            --[[
              line: 1341
              upvalues:
                v427 (ref,  index: 1)
                v428 (ref,  index: 2)
                refresh (copy, index: 3)
            ]]
            v427 = false
            v428 = false
            refresh()
        end
    )

    v21.TrackPress(v401)

    v401.MouseButton1Down:Connect(
        function()
            --[[
              line: 1347
              upvalues:
                v428 (ref,  index: 1)
                refresh (copy, index: 2)
            ]]
            v428 = true
            refresh()
        end
    )

    v401.MouseButton1Up:Connect(
        function()
            --[[
              line: 1351
              upvalues:
                v428 (ref,  index: 1)
                refresh (copy, index: 2)
            ]]
            v428 = false
            refresh()
        end
    )

    v401.Activated:Connect(
        function(a439, a440)
            --[[
              line: 1355
              upvalues:
                v426 (copy, index: 1)
                Sounds (copy, index: 2)
                v21 (copy, index: 3)
                v401 (copy, index: 4)
                options (copy, index: 5)
            ]]
            if v426.Enabled then
                if options.Sound ~= false then
                    Sounds.Play((options.Sound or "Click"))
                end

                if options.PassInput then
                    v426.Activated:Fire(a439, a440)
                else
                    v426.Activated:Fire()
                end

                if options.OnClick then
                    task.spawn(options.OnClick)
                end
            else
                Sounds.Play("Error")
                v21.Shake(v401, 5)

                if options.OnDisabledClick then
                    task.spawn(options.OnDisabledClick)
                end
            end
        end
    )

    function v426.SetText(a441, text: string)
        --[[
          name: SetText
          line: 1377
          upvalues:
            v413 (copy, index: 1)
            Loc (copy, index: 2)
        ]]
        local v443 = v413.RichText and string.find(text, "<", 1, true) ~= nil
        v413.AutoLocalize = not v443
        v413.Text = if v443 then Loc.T(text) else text
    end

    function v426.SetEnabled(enabled2, enabled)
        --[[
          name: SetEnabled
          line: 1384
          upvalues:
            v426 (copy, index: 1)
            buttonStyles (copy, index: 2)
            v407 (copy, index: 3)
            v405 (copy, index: 4)
            v408 (copy, index: 5)
            v413 (copy, index: 6)
            v414 (copy, index: 7)
            refresh (copy, index: 8)
        ]]
        enabled2.Enabled = enabled
        local v446 = not v426.Enabled and "Disabled" or v426.Style
        local v447 = buttonStyles[v446] or buttonStyles.Primary
        v407.Color = ColorSequence.new(v447.top, v447.bottom)
        v405.BackgroundColor3 = v447.lip
        v408.Color = v447.stroke
        v413.TextColor3 = v447.text
        v414.Transparency = 1
        refresh()
    end

    function v426.SetStyle(style2, style)
        --[[
          name: SetStyle
          line: 1389
          upvalues:
            v426 (copy, index: 1)
            buttonStyles (copy, index: 2)
            v407 (copy, index: 3)
            v405 (copy, index: 4)
            v408 (copy, index: 5)
            v413 (copy, index: 6)
            v414 (copy, index: 7)
        ]]
        style2.Style = style
        local v450 = not v426.Enabled and "Disabled" or v426.Style
        local v451 = buttonStyles[v450] or buttonStyles.Primary
        v407.Color = ColorSequence.new(v451.top, v451.bottom)
        v405.BackgroundColor3 = v451.lip
        v408.Color = v451.stroke
        v413.TextColor3 = v451.text
        v414.Transparency = 1
    end

    local v452 = not v426.Enabled and "Disabled" or v426.Style
    local v453 = buttonStyles[v452] or buttonStyles.Primary
    v407.Color = ColorSequence.new(v453.top, v453.bottom)
    v405.BackgroundColor3 = v453.lip
    v408.Color = v453.stroke
    v413.TextColor3 = v453.text
    v414.Transparency = 1

    if options.Parent then
        v401.Parent = options.Parent
    end

    return v426
end

function v21.IconButton(options)
    --[[
      name: IconButton
      line: 1403
      upvalues:
        v21 (copy, index: 1)
        anchorPoint2 (copy, index: 2)
        colors (copy, index: 3)
        fonts (copy, index: 4)
        Sounds (copy, index: 5)
        Theme (copy, index: 6)
    ]]
    local v455
    local v456 = options.Size or UDim2.fromOffset(44, 44)
    local new = v21.new
    local v458 = {BackgroundTransparency = 1, AutoButtonColor = false, Text = "", Name = options.Name or "IconButton", Size = v456}
    local v459 = options.Position or UDim2.new()
    v458.Position = v459
    v458.AnchorPoint = options.AnchorPoint or Vector2.zero
    v458.ZIndex = options.ZIndex or 1
    v458.LayoutOrder = options.LayoutOrder or 0
    v458.Visible = options.Visible ~= false
    v458.Parent = options.Parent
    local parent = new("TextButton", v458)
    local new2 = v21.new
    local v462 = {Name = "Scaler", AnchorPoint = anchorPoint2, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = options.Color
        or colors.Raised, BackgroundTransparency = options.Transparency or 0.1}
    v462.Text = options.IconName and "" or options.Text or ""
    v462.TextColor3 = options.TextColor or colors.Text
    v462.FontFace = options.Font or fonts.Display
    v462.TextSize = options.TextSize or 26
    v462.ZIndex = options.ZIndex or 1
    v462[1] = (v21.Corner((options.Radius or 10)))
    v462.Parent = parent
    local parent2 = new2("TextLabel", v462)
    local stroke = v21.Stroke
    local v465 = options.StrokeColor or colors.Stroke
    stroke(v465, 1, (options.StrokeTransparency or 0.85)).Parent = parent2

    if options.IconName then
        local flooredValue = math.floor(v456.Y.Offset * (options.IconScale or 0.5))
        v21.Icon(options.IconName, flooredValue, (options.TextColor or colors.Text), {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = options.ZIndex, Parent = parent2})
    end

    local hoverScale = parent2:FindFirstChild("HoverScale")

    if not hoverScale or not hoverScale:IsA("UIScale") then
        v455 = Instance.new("UIScale")
        v455.Name = "HoverScale"
        v455.Parent = parent2
    else
        v455 = hoverScale
    end

    local backgroundColor3 = parent2.BackgroundColor3

    parent.MouseEnter:Connect(
        function()
            --[[
              line: 1445
              upvalues:
                v21 (copy, index: 1)
                Sounds (copy, index: 2)
                v455 (copy, index: 3)
                Theme (copy, index: 4)
                parent2 (copy, index: 5)
                options (copy, index: 6)
                backgroundColor3 (copy, index: 7)
            ]]
            if not v21.Touch then
                Sounds.Play("Hover")
            end

            v21.Tween(v455, Theme.Tween.PopSmall, {Scale = 1.08})
            local tween = v21.Tween
            local fast = Theme.Tween.Fast
            local v471 = {}
            local v472 = options.HoverColor or Theme.Lighten(backgroundColor3, 0.15)
            v471.BackgroundColor3 = v472
            tween(parent2, fast, v471)
        end
    )

    parent.MouseLeave:Connect(
        function()
            --[[
              line: 1452
              upvalues:
                v21 (copy, index: 1)
                v455 (copy, index: 2)
                Theme (copy, index: 3)
                parent2 (copy, index: 4)
                backgroundColor3 (copy, index: 5)
            ]]
            v21.Tween(v455, Theme.Tween.PopSmall, {Scale = 1})
            v21.Tween(parent2, Theme.Tween.Fast, {BackgroundColor3 = backgroundColor3})
        end
    )

    parent.MouseButton1Down:Connect(
        function()
            --[[
              line: 1456
              upvalues:
                v21 (copy, index: 1)
                v455 (copy, index: 2)
                Theme (copy, index: 3)
            ]]
            v21.Tween(v455, Theme.Tween.Instant, {Scale = 0.9})
        end
    )
    parent.MouseButton1Up:Connect(
        function()
            --[[
              line: 1459
              upvalues:
                v21 (copy, index: 1)
                v455 (copy, index: 2)
                Theme (copy, index: 3)
            ]]
            v21.Tween(v455, Theme.Tween.PopSmall, {Scale = 1})
        end
    )

    parent.Activated:Connect(
        function()
            --[[
              line: 1462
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

function v21.Switch(options)
    --[[
      name: Switch
      line: 1482
      upvalues:
        v21 (copy, index: 1)
        backgroundColor3 (copy, index: 2)
        Theme (copy, index: 3)
        colors (copy, index: 4)
    ]]
    local v475 = options or {}
    local width = v475.Width or 60
    local v477 = v475.Height or math.floor((width * 0.53) + 0.5)
    local v478 = math.max(3, (math.floor((v477 * 0.12) + 0.5)))
    local v479 = v477 - v478 * 2
    local new = v21.new
    local v481 = {Name = v475.Name or "Switch", Size = UDim2.fromOffset(width, v477)}
    local v482 = v475.Position or UDim2.new()
    v481.Position = v482
    v481.AnchorPoint = v475.AnchorPoint or Vector2.zero
    v481.LayoutOrder = v475.LayoutOrder or 0
    v481.ZIndex = v475.ZIndex or 1
    v481.BackgroundColor3 = backgroundColor3
    v481[1] = (v21.Corner(Theme.Radius.Pill))
    v481.Parent = v475.Parent
    local v483 = new("Frame", v481)
    local v484 = v21.Stroke(colors.Stroke, 1, 0.88)
    v484.Parent = v483
    local parent = v21.new("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v478, 0.5, 0), Size = UDim2.fromOffset(v479, v479), BackgroundColor3 = colors.Bone, ZIndex = (v475.ZIndex
        or 1) + 1, v21.Corner(Theme.Radius.Pill), (v21.Stroke(colors.Void, 1, 0.8)), Parent = v483})
    local v486 = v21.Icon("check", math.floor(v479 * 0.56), colors.AccentDark, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Thickness = math.max(2, (math.floor((v479 * 0.12) + 0.5))), ZIndex = (v475.ZIndex
        or 1) + 2, Parent = parent})
    v486.Visible = false
    local v487 = {
        On = false,
        Instance = v483,
        Set = (function(a488, a489, a490)
            --[[
              name: Set
              line: 1521
              upvalues:
                v478 (copy, index: 1)
                v479 (copy, index: 2)
                colors (copy, index: 3)
                backgroundColor3 (copy, index: 4)
                parent (copy, index: 5)
                v483 (copy, index: 6)
                v484 (copy, index: 7)
                v486 (copy, index: 8)
                v21 (copy, index: 9)
                Theme (copy, index: 10)
            ]]
            local v491 = a489 ~= a488.On
            a488.On = a489
            local position = if a489 then UDim2.new(1, -(v478 + v479), 0.5, 0) else UDim2.new(0, v478, 0.5, 0)
            local v493 = if a489 then colors.Accent else backgroundColor3
            local transparency = a489 and 0.7 or 0.88

            if a490 then
                parent.Position = position
                v483.BackgroundColor3 = v493
                v484.Transparency = transparency
                v486.Visible = a489

                return
            end

            v21.Tween(parent, Theme.Tween.Smooth, {Position = position})
            v21.Tween(v483, Theme.Tween.Fast, {BackgroundColor3 = v493})
            v21.Tween(v484, Theme.Tween.Fast, {Transparency = transparency})
            v486.Visible = a489

            if a489 and v491 then
                v21.Pop(v486, 0.4, Theme.Tween.PopSmall)
            end
        end)
    }
    v487:Set(v475.On == true, true)

    return v487
end

function v21.Segmented(options)
    --[[
      name: Segmented
      line: 1560
      upvalues:
        v21 (copy, index: 1)
        backgroundColor3 (copy, index: 2)
        Theme (copy, index: 3)
        colors (copy, index: 4)
        anchorPoint2 (copy, index: 5)
        fonts (copy, index: 6)
    ]]
    local v496 = options.Options or {}
    local v497 = math.max(#v496, 1)
    local width = options.Width or 132
    local height = options.Height or 36
    local zIndex = options.ZIndex or 1
    local new = v21.new
    local v502 = {Name = options.Name or "Segmented", Size = UDim2.fromOffset(width, height)}
    local v503 = options.Position or UDim2.new()
    v502.Position = v503
    v502.AnchorPoint = options.AnchorPoint or Vector2.zero
    v502.LayoutOrder = options.LayoutOrder or 0
    v502.ZIndex = zIndex
    v502.Visible = options.Visible ~= false
    v502.BackgroundColor3 = backgroundColor3
    v502[1] = (v21.Corner(Theme.Radius.Pill))
    v502.Parent = options.Parent
    local v504 = new("Frame", v502)
    v21.Stroke(colors.Stroke, 1, 0.88).Parent = v504
    local v505 = (width - 6) / v497
    local v506 = v21.new("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(v505, height - 6), BackgroundColor3 = colors.Accent, ZIndex = zIndex + 1, v21.Corner(Theme.Radius.Pill), (v21.Stroke(colors.Void, 1, 0.8)), Parent = v504})
    local v507 = {Value = "", Enabled = true, Instance = v504, Buttons = {}}
    local v508 = {}
    local text = nil

    local function paintLabels()
        --[[
          name: paintLabels
          line: 1595
          upvalues:
            v508 (copy, index: 1)
            v507 (copy, index: 2)
            colors (copy, index: 3)
            text (ref,  index: 4)
        ]]
        for v511, v512 in v508 do
            local v513
            local v514 = v511 == v507.Value

            if v514 then
                v513 = colors.Text
            else
                v513 = if text == v511 and v507.Enabled then colors.Text else colors.TextDim
            end

            v512.TextColor3 = v513
            v512.TextTransparency = not v507.Enabled and not v514 and 0.3 or 0
        end
    end

    for v515, v516 in v496 do
        local text2 = tostring(v516.id)
        local parent = v21.new("TextButton", {Name = "Option_" .. text2, Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Position = UDim2.new(0, 3 + ((v515 - 1) * v505), 0, 0), Size = UDim2.new(0, v505, 1, 0), ZIndex = zIndex + 2, (v21.Corner(Theme.Radius.Pill)), Parent = v504})
        local new2 = v21.new
        local v520 = {Name = "Label", AnchorPoint = anchorPoint2, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = tostring((v516.text
            or text2)), FontFace = fonts.Heavy}
        local v521 = options.TextSize or math.floor((height * 0.47) + 0.5)
        v520.TextSize = v521
        v520.TextColor3 = colors.TextDim
        v520.ZIndex = zIndex + 3
        v520.Parent = parent
        v508[text2] = new2("TextLabel", v520)
        v507.Buttons[text2] = parent

        parent.MouseEnter:Connect(
            function()
                --[[
                  line: 1628
                  upvalues:
                    v21 (copy, index: 1)
                    text (ref,  index: 2)
                    text2 (copy, index: 3)
                    paintLabels (copy, index: 4)
                ]]
                if not v21.Touch then
                    text = text2
                    paintLabels()
                end
            end
        )

        parent.MouseLeave:Connect(
            function()
                --[[
                  line: 1634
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
                  line: 1640
                  upvalues:
                    v507 (copy, index: 1)
                    text2 (copy, index: 2)
                    options (copy, index: 3)
                ]]
                if v507.Enabled and text2 ~= v507.Value and options.OnSelect then
                    options.OnSelect(text2)
                end
            end
        )
    end

    function v507.Set(a522, value, a524)
        --[[
          name: Set
          line: 1646
          upvalues:
            v496 (copy, index: 1)
            v505 (copy, index: 2)
            v506 (copy, index: 3)
            v21 (copy, index: 4)
            Theme (copy, index: 5)
            v508 (copy, index: 6)
            paintLabels (copy, index: 7)
        ]]
        local v525 = 1

        for v526, v527 in v496 do
            if tostring(v527.id) == value then
                v525 = v526
            end
        end

        local v528 = value ~= a522.Value
        a522.Value = value
        local position = UDim2.new(0, 3 + ((v525 - 1) * v505), 0.5, 0)

        if a524 then
            v506.Position = position
        else
            v21.Tween(v506, Theme.Tween.Smooth, {Position = position})

            if v528 then
                if const v530 = v508[value] then
                    v21.Pop(v530, 0.85, Theme.Tween.PopSmall)
                end
            end
        end

        paintLabels()
    end

    function v507.SetEnabled(enabled, a532)
        --[[
          name: SetEnabled
          line: 1669
          upvalues:
            v506 (copy, index: 1)
            paintLabels (copy, index: 2)
        ]]
        enabled.Enabled = a532

        for _, button in enabled.Buttons do
            button.Selectable = a532
        end

        v506.BackgroundTransparency = a532 and 0 or 0.35
        paintLabels()
    end

    local v535 = options.Selected or v496[1] and v496[1].id or ""
    v507:Set(tostring(v535), true)

    return v507
end

local v536 = {}
local v537 = {}
local v538 = {}
local capVisible = nil

v21.TouchChanged:Connect(
    function()
        --[[
          line: 1688
          upvalues:
            v536 (copy, index: 1)
            capVisible (ref,  index: 2)
        ]]
        for v540 in v536 do
            v540.Visible = capVisible(v540)
        end
    end
)

local v541 = {}

local function lastIsGamepad()
    --[[
      name: lastIsGamepad
      line: 1694
      upvalues:
        v21 (copy, index: 1)
    ]]
    return v21.Gamepad
end

local v543 = {}
v543[Enum.KeyCode.ButtonSelect] = "VIEW"
v543[Enum.KeyCode.ButtonStart] = "MENU"
v543[Enum.KeyCode.ButtonA] = "A"
v543[Enum.KeyCode.ButtonB] = "B"
v543[Enum.KeyCode.ButtonX] = "X"
v543[Enum.KeyCode.ButtonY] = "Y"
v543[Enum.KeyCode.ButtonL1] = "LB"
v543[Enum.KeyCode.ButtonR1] = "RB"
v543[Enum.KeyCode.ButtonL2] = "LT"
v543[Enum.KeyCode.ButtonR2] = "RT"
v543[Enum.KeyCode.ButtonL3] = "LS"
v543[Enum.KeyCode.ButtonR3] = "RS"
local v544 = {}
local v545 = {}
local v546 = {}

local function setCapBare(capBare, value)
    --[[
      name: setCapBare
      line: 1712
      upvalues:
        v545 (copy, index: 1)
        v544 (copy, index: 2)
        v546 (copy, index: 3)
    ]]
    v545[capBare] = value
    local v550 = value and 1 or v544[capBare] or 0.25
    capBare.BackgroundTransparency = v550 + ((1 - v550) * (v546[capBare] or 0))

    if const uiStroke = capBare:FindFirstChildOfClass("UIStroke") then
        uiStroke.Enabled = not value
    end
end

local function paintPadCap(key2, a554)
    --[[
      name: paintPadCap
      line: 1721
      upvalues:
        v21 (copy, index: 1)
        userInputService (copy, index: 2)
        v543 (copy, index: 3)
        v545 (copy, index: 4)
        v544 (copy, index: 5)
        v546 (copy, index: 6)
    ]]
    local key = key2:FindFirstChild("Key")
    local glyph = key2:FindFirstChild("Glyph")
    local mouse = key2:FindFirstChild("Mouse")

    if not key or not glyph then
        return
    end

    local v558
    local image = ""

    if v21.Gamepad then
        local success, imageForKeyCode = pcall(
            function()
                --[[
                  line: 1730
                  upvalues:
                    userInputService (copy, index: 1)
                    a554 (copy, index: 2)
                ]]
                return userInputService:GetImageForKeyCode(a554.code)
            end
        )

        if not success or type(imageForKeyCode) ~= "string" then
            image = ""
        else
            image = imageForKeyCode
        end

        if image == "" then
            key.Text = v543[a554.code] or a554.code.Name
        end
    else
        key.Text = a554.key
    end

    glyph.Image = image
    glyph.Visible = image ~= ""
    local visible = mouse ~= nil and image == ""

    if mouse then
        mouse.Visible = visible
    end

    key.Visible = image == "" and not visible
    local v563 = true
    local v564 = if image == "" then visible else v563
    v545[key2] = v564
    local v565 = v564 and 1 or v544[key2] or 0.25
    key2.BackgroundTransparency = v565 + ((1 - v565) * (v546[key2] or 0))

    if const uiStroke = key2:FindFirstChildOfClass("UIStroke") then
        uiStroke.Enabled = not v564
    end

    local offset = key2.Size.Y.Offset
    local udim2FromOffset = UDim2.fromOffset

    if image == "" then
        v558 = if visible then offset else math.max(offset, (#key.Text * (offset * 0.4)) + 12)
    else
        v558 = offset + 4
    end

    key2.Size = udim2FromOffset(v558, offset)
end

local function mouseImageFor(a570)
    --[[
      name: mouseImageFor
      line: 1757
      upvalues:
        v1 (ref, index: 1)
    ]]
    local mouse = v1.Mouse

    if type(mouse) ~= "table" then
        return nil
    end

    if a570 == "M1" then
        return mouse.Left
    end

    if a570 == "M2" then
        return mouse.Right
    end

    return nil
end

capVisible = function(key)
    --[[
      name: capVisible
      line: 1771
      upvalues:
        v21 (copy, index: 1)
        v541 (copy, index: 2)
        v538 (copy, index: 3)
        v537 (copy, index: 4)
    ]]
    if v21.Touch then
        return false
    end

    if v541[key] == nil then
        return not v537[key] and not v21.Gamepad
    end

    if v21.Gamepad then
        return not v538[key]
    end

    return not v537[key]
end

v21.GamepadChanged:Connect(
    function()
        --[[
          line: 1783
          upvalues:
            v541 (copy, index: 1)
            paintPadCap (copy, index: 2)
            v536 (copy, index: 3)
            capVisible (ref,  index: 4)
        ]]
        for key, v574 in v541 do
            paintPadCap(key, v574)
        end

        for v575 in v536 do
            v575.Visible = capVisible(v575)
        end
    end
)

function v21.KeyCap(a576, options)
    --[[
      name: KeyCap
      line: 1791
      upvalues:
        v1 (ref,  index: 1)
        v21 (copy, index: 2)
        colors (copy, index: 3)
        v544 (copy, index: 4)
        v545 (copy, index: 5)
        v546 (copy, index: 6)
        fonts (copy, index: 7)
        v536 (copy, index: 8)
        v541 (copy, index: 9)
        paintPadCap (copy, index: 10)
        capVisible (ref,  index: 11)
    ]]
    local v578
    local v579 = options or {}
    local height = v579.Height or 24
    local mouse = v1.Mouse

    if type(mouse) == "table" then
        if a576 ~= "M1" then
            v578 = if a576 == "M2" then mouse.Right else nil
        else
            v578 = mouse.Left
        end
    else
        v578 = nil
    end

    local new = v21.new
    local v583 = {Name = "KeyCap", Visible = not v21.Touch}
    local udim2FromOffset = UDim2.fromOffset
    local v585 = if v578 then height else math.max(height, (#a576 * (height * 0.4)) + 12)
    v583.Size = udim2FromOffset(v585, height)
    v583.BackgroundColor3 = v579.Color or colors.Void
    v583.BackgroundTransparency = v579.Transparency or 0.25
    local v586 = v579.Position or UDim2.new()
    v583.Position = v586
    v583.AnchorPoint = v579.AnchorPoint or Vector2.zero
    v583.LayoutOrder = v579.LayoutOrder or 0
    v583.ZIndex = v579.ZIndex or 1
    v583[1], v583[2] = v21.Corner((v579.Radius or 6)), (v21.Stroke(colors.Stroke, 1, 0.75))
    v583.Parent = v579.Parent
    local parent = new("Frame", v583)
    v544[parent] = v579.Transparency or 0.25

    parent.Destroying:Connect(
        function()
            --[[
              line: 1810
              upvalues:
                v544 (copy, index: 1)
                parent (copy, index: 2)
                v545 (copy, index: 3)
                v546 (copy, index: 4)
            ]]
            v544[parent] = nil
            v545[parent] = nil
            v546[parent] = nil
        end
    )

    local new2 = v21.new
    local v589 = {Name = "Key", AutoLocalize = false, Text = a576, FontFace = fonts.Heavy}
    local v590 = v579.TextSize or math.floor(height * 0.66)
    v589.TextSize = v590
    v589.TextColor3 = colors.Text
    v589.Size = UDim2.fromScale(1, 1)
    v589.ZIndex = v579.ZIndex or 1
    v589.Parent = parent
    new2("TextLabel", v589)

    if v578 then
        v21.new("ImageLabel", {Name = "Mouse", BackgroundTransparency = 1, Image = v578, Size = UDim2.fromOffset(height + 10, height + 10), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, ZIndex = v579.ZIndex
            or 1, Parent = parent})
        parent:FindFirstChild("Key").Visible = false
        v545[parent] = true
        parent.BackgroundTransparency = 1 + (0 * (v546[parent] or 0))

        if const uiStroke = parent:FindFirstChildOfClass("UIStroke") then
            uiStroke.Enabled = false
        end
    end

    if not v579.Managed then
        v536[parent] = true
        parent.Destroying:Connect(
            function()
                --[[
                  line: 1843
                  upvalues:
                    v536 (copy, index: 1)
                    parent (copy, index: 2)
                ]]
                v536[parent] = nil
            end
        )
    end

    if typeof(v579.Gamepad) ~= "EnumItem" then
        if not v579.Managed then
            parent.Visible = capVisible(parent)
        end
    else
        v21.new("ImageLabel", {Name = "Glyph", BackgroundTransparency = 1, Visible = false, Size = UDim2.new(1, 4, 1, 4), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, ZIndex = v579.ZIndex
            or 1, Parent = parent})
        local v592 = {key = a576, code = v579.Gamepad, width = parent.Size.X.Offset}
        v541[parent] = v592
        parent.Destroying:Connect(
            function()
                --[[
                  line: 1861
                  upvalues:
                    v541 (copy, index: 1)
                    parent (copy, index: 2)
                ]]
                v541[parent] = nil
            end
        )
        paintPadCap(parent, v592)
    end

    return parent
end

function v21.SetCapKey(capKey, a594)
    --[[
      name: SetCapKey
      line: 1873
      upvalues:
        v537 (copy, index: 1)
        capVisible (ref,  index: 2)
        v1 (ref,  index: 3)
        v21 (copy, index: 4)
        v546 (copy, index: 5)
        v541 (copy, index: 6)
        paintPadCap (copy, index: 7)
        v545 (copy, index: 8)
        v544 (copy, index: 9)
    ]]
    local v595

    if a594 == nil then
        v537[capKey] = true
        capKey.Visible = capVisible(capKey)

        return
    end

    if v537[capKey] then
        v537[capKey] = nil
        capKey.Visible = capVisible(capKey)
    end

    local offset = capKey.Size.Y.Offset
    local key = capKey:FindFirstChild("Key")
    local mouse = v1.Mouse

    if type(mouse) == "table" then
        if a594 ~= "M1" then
            v595 = if a594 == "M2" then mouse.Right else nil
        else
            v595 = mouse.Left
        end
    else
        v595 = nil
    end

    local v599 = capKey:FindFirstChild("Mouse")

    if v595 then
        v599 = v599
            or v21.new("ImageLabel", {Name = "Mouse", BackgroundTransparency = 1, ImageTransparency = v546[capKey] or 0, Size = UDim2.fromOffset(offset + 10, offset + 10), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), ScaleType = Enum.ScaleType.Fit, ZIndex = capKey.ZIndex, Parent = capKey})
        v599.Image = v595
    elseif v599 then
        v599:Destroy()
    end

    if key then
        key.Text = a594
    end

    if const v600 = v541[capKey] then
        v600.key = a594
        paintPadCap(capKey, v600)

        return
    end

    if key then
        key.Visible = v595 == nil
    end

    local v601 = v595 ~= nil
    v545[capKey] = v601
    local v602 = v601 and 1 or v544[capKey] or 0.25
    capKey.BackgroundTransparency = v602 + ((1 - v602) * (v546[capKey] or 0))

    if const uiStroke = capKey:FindFirstChildOfClass("UIStroke") then
        uiStroke.Enabled = not v601
    end

    local udim2FromOffset = UDim2.fromOffset
    local v605 = if v595 then offset else math.max(offset, (#a594 * (offset * 0.4)) + 12)
    capKey.Size = udim2FromOffset(v605, offset)
end

function v21.PadCap(gamepad, a607)
    --[[
      name: PadCap
      line: 1923
      upvalues:
        v21 (copy, index: 1)
    ]]
    local values = table.clone(a607 or {})
    values.Gamepad = gamepad
    local v609 = v21.KeyCap("", values)
    v21.SetCapKey(v609, nil)

    return v609
end

function v21.SetCapFade(capFade, a611: number)
    --[[
      name: SetCapFade
      line: 1934
      upvalues:
        v546 (copy, index: 1)
        v545 (copy, index: 2)
        v544 (copy, index: 3)
    ]]
    local clampedValue
    local clampedValue2 = math.clamp(a611, 0, 1)

    if not (0 < clampedValue2) then
        clampedValue = nil
    else
        clampedValue = clampedValue2
    end

    v546[capFade] = clampedValue
    local v614 = v545[capFade] == true
    v545[capFade] = v614
    local v615 = v614 and 1 or v544[capFade] or 0.25
    capFade.BackgroundTransparency = v615 + ((1 - v615) * (v546[capFade] or 0))

    if const uiStroke = capFade:FindFirstChildOfClass("UIStroke") then
        uiStroke.Enabled = not v614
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

function v21.SetCapPad(capPad, code)
    --[[
      name: SetCapPad
      line: 1953
      upvalues:
        v541 (copy, index: 1)
        v538 (copy, index: 2)
        paintPadCap (copy, index: 3)
        capVisible (ref,  index: 4)
    ]]
    local v622 = v541[capPad]
    if not v622 then
        return
    end

    v538[capPad] = not code or nil

    if code then
        v622.code = code
    end

    paintPadCap(capPad, v622)
    capPad.Visible = capVisible(capPad)
end

function v21.ActionCap(target, a624)
    --[[
      name: ActionCap
      line: 1969
      upvalues:
        Keybinds (copy, index: 1)
        v21 (copy, index: 2)
        v537 (copy, index: 3)
        v538 (copy, index: 4)
    ]]
    local v625
    local v626 = Keybinds.PadAction(target) ~= nil

    if v626 then
        v625 = table.clone(a624 or {})
        local v627 = Keybinds.PadCode(target) or v625.Gamepad or Enum.KeyCode.ButtonA
        v625.Gamepad = v627
    else
        v625 = a624
    end

    local v628 = v21.KeyCap((Keybinds.CapText(target) or "?"), v625)
    v21.SetCapKey(v628, Keybinds.CapText(target))

    if v626 then
        v21.SetCapPad(v628, Keybinds.PadCode(target))
    end

    local v629 = Keybinds.Changed:Connect(
        function(a630)
            --[[
              line: 1981
              upvalues:
                target (copy, index: 1)
                v21 (copy, index: 2)
                v628 (copy, index: 3)
                Keybinds (copy, index: 4)
            ]]
            if table.find(a630, target) then
                v21.SetCapKey(v628, Keybinds.CapText(target))
            end
        end
    )

    local v631 = if v626
        then Keybinds.PadChanged:Connect(
            function(a632)
                --[[
                  line: 1987
                  upvalues:
                    target (copy, index: 1)
                    v21 (copy, index: 2)
                    v628 (copy, index: 3)
                    Keybinds (copy, index: 4)
                ]]
                if table.find(a632, target) then
                    v21.SetCapPad(v628, Keybinds.PadCode(target))
                end
            end
        )
        else nil

    v628.Destroying:Connect(
        function()
            --[[
              line: 1993
              upvalues:
                v629 (copy, index: 1)
                v631 (copy, index: 2)
                v537 (copy, index: 3)
                v628 (copy, index: 4)
                v538 (copy, index: 5)
            ]]
            v629:Disconnect()

            if v631 then
                v631:Disconnect()
            end

            v537[v628] = nil
            v538[v628] = nil
        end
    )

    return v628
end

function v21.CapInfo(key)
    --[[
      name: CapInfo
      line: 2005
      upvalues:
        v541 (copy, index: 1)
        v536 (copy, index: 2)
        v538 (copy, index: 3)
        v537 (copy, index: 4)
    ]]
    local v634
    local v635 = v541[key]

    if not v635 and not v536[key] then
        return nil
    end

    local glyph = key:FindFirstChild("Glyph")
    local v637 = {}

    if v635 then
        v634 = v635.key
    else
        v634 = key:FindFirstChild("Key") and key:FindFirstChild("Key").Text
    end

    v637.key = v634
    v637.pad = if v635 then v635.code.Name else false
    v637.padUnbound = v538[key] == true
    v637.unbound = v537[key] == true
    v637.visible = key.Visible
    v637.glyph = if glyph and glyph.Visible then glyph.Image else false

    return v637
end

function v21.PadActionCap(target, a639)
    --[[
      name: PadActionCap
      line: 2023
      upvalues:
        v21 (copy, index: 1)
        Keybinds (copy, index: 2)
        v538 (copy, index: 3)
    ]]
    local v640 = v21.PadCap((Keybinds.PadCode(target) or Enum.KeyCode.ButtonA), a639)
    v21.SetCapPad(v640, Keybinds.PadCode(target))

    local v641 = Keybinds.PadChanged:Connect(
        function(a642)
            --[[
              line: 2026
              upvalues:
                target (copy, index: 1)
                v21 (copy, index: 2)
                v640 (copy, index: 3)
                Keybinds (copy, index: 4)
            ]]
            if table.find(a642, target) then
                v21.SetCapPad(v640, Keybinds.PadCode(target))
            end
        end
    )

    v640.Destroying:Connect(
        function()
            --[[
              line: 2031
              upvalues:
                v641 (copy, index: 1)
                v538 (copy, index: 2)
                v640 (copy, index: 3)
            ]]
            v641:Disconnect()
            v538[v640] = nil
        end
    )

    return v640
end

function v21.Pill(text: string, backgroundColor3, options)
    --[[
      name: Pill
      line: 2039
      upvalues:
        v21 (copy, index: 1)
        Theme (copy, index: 2)
        fonts (copy, index: 3)
        colors (copy, index: 4)
    ]]
    local v646 = options or {}
    local new = v21.new
    local v648 = {Name = v646.Name or "Pill", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, (v646.Height
        or 22))}
    local v649 = v646.Position or UDim2.new()
    v648.Position = v649
    v648.AnchorPoint = v646.AnchorPoint or Vector2.zero
    v648.BackgroundColor3 = backgroundColor3
    v648.BackgroundTransparency = v646.Transparency or 0.1
    v648.LayoutOrder = v646.LayoutOrder or 0
    v648.ZIndex = v646.ZIndex or 1
    v648[1], v648[2] = v21.Corner(Theme.Radius.Pill), (v21.Padding(0, v646.PadX or 9, 0, (v646.PadX or 9)))
    v648.Parent = v646.Parent
    local parent = new("Frame", v648)
    local new2 = v21.new
    local v652 = {Name = "Text", Text = string.upper(text), AutoLocalize = v646.AutoLocalize ~= false, FontFace = v646.Font
        or fonts.Heavy, TextSize = v646.TextSize or 14, TextColor3 = v646.TextColor or colors.Text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), ZIndex = v646.ZIndex
        or 1, Parent = parent}
    new2("TextLabel", v652)

    return parent
end

function v21.LevelBadge(a653, a654: number, options)
    --[[
      name: LevelBadge
      line: 2071
      upvalues:
        v21 (copy, index: 1)
        Theme (copy, index: 2)
        colors (copy, index: 3)
        fonts (copy, index: 4)
    ]]
    local v656
    local v657 = options or {}
    local new = v21.new
    local v659 = {Name = "LevelBadge", Size = UDim2.fromOffset(a654, a654)}
    local v660 = v657.Position or UDim2.new()
    v659.Position = v660
    v659.AnchorPoint = v657.AnchorPoint or Vector2.zero
    v659.LayoutOrder = v657.LayoutOrder or 0
    v659.ZIndex = v657.ZIndex or 1
    v659.Parent = v657.Parent
    local parent = new("Frame", v659)
    v21.new("Frame", {Name = "Disc", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.86, 0.86), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = v657.ZIndex
        or 1, v21.Corner(Theme.Radius.Pill), v21.Gradient(Theme.Lighten(colors.Accent, 0.12), colors.AccentDark, 90), (v21.Stroke(colors.Stroke, 1, 0.75)), Parent = parent})
    local new2 = v21.new
    local v663 = {Name = "Level", Size = UDim2.fromScale(1, 1), Text = tostring(a653), FontFace = fonts.Display}

    if not (100 <= a653) then
        v656 = 0.42
    else
        v656 = 0.34
    end

    v663.TextSize = math.floor(a654 * v656)
    v663.TextColor3 = colors.Text
    v663.ZIndex = (v657.ZIndex or 1) + 1
    v663.Parent = parent

    return parent, (new2("TextLabel", v663))
end

local function line(parent, a666: number, vector2: Vector2, vector22: Vector2, a669, backgroundColor3, zIndex)
    --[[
      name: line
      line: 2112
      upvalues:
        v21 (copy, index: 1)
        Theme (copy, index: 2)
    ]]
    local vector23 = vector2 * a666
    local vector24 = vector22 * a666
    local vector25 = (vector23 + vector24) / 2
    local vector26 = vector24 - vector23
    v21.new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(vector25.X, vector25.Y), Size = UDim2.fromOffset(vector26.Magnitude + a669, a669), Rotation = math.deg((math.atan2(vector26.Y, vector26.X))), BackgroundColor3 = backgroundColor3, ZIndex = zIndex
        or 1, (v21.Corner(Theme.Radius.Pill)), Parent = parent})
end

function v21.Icon(a676, a677: number, a678, options)
    --[[
      name: Icon
      line: 2129
      upvalues:
        colors (copy, index: 1)
        v21 (copy, index: 2)
        line (copy, index: 3)
        Theme (copy, index: 4)
    ]]
    local v680 = options or {}
    local v681 = a678 or colors.Text
    local v682 = v680.Thickness or math.max(2, (math.floor((a677 * 0.16) + 0.5)))
    local zIndex = v680.ZIndex or 1
    local new = v21.new
    local v685 = {Name = "Icon_" .. a676, Size = UDim2.fromOffset(a677, a677)}
    local v686 = v680.Position or UDim2.new()
    v685.Position = v686
    v685.AnchorPoint = v680.AnchorPoint or Vector2.zero
    v685.LayoutOrder = v680.LayoutOrder or 0
    v685.ZIndex = zIndex
    v685.Parent = v680.Parent
    local parent = new("Frame", v685)
    local newVector2 = Vector2.new

    if a676 == "cross" then
        line(parent, a677, newVector2(0.2, 0.2), newVector2(0.8, 0.8), v682, v681, zIndex)
        line(parent, a677, newVector2(0.8, 0.2), newVector2(0.2, 0.8), v682, v681, zIndex)

        return parent
    end

    if a676 == "check" then
        line(parent, a677, newVector2(0.18, 0.52), newVector2(0.42, 0.76), v682, v681, zIndex)
        line(parent, a677, newVector2(0.42, 0.76), newVector2(0.84, 0.26), v682, v681, zIndex)

        return parent
    end

    if a676 == "minus" then
        line(parent, a677, newVector2(0.18, 0.5), newVector2(0.82, 0.5), v682, v681, zIndex)
        return parent
    end

    if a676 == "plus" then
        line(parent, a677, newVector2(0.5, 0.16), newVector2(0.5, 0.84), v682, v681, zIndex)
        line(parent, a677, newVector2(0.16, 0.5), newVector2(0.84, 0.5), v682, v681, zIndex)

        return parent
    end

    if a676 == "chevLeft" then
        line(parent, a677, newVector2(0.64, 0.2), newVector2(0.34, 0.5), v682, v681, zIndex)
        line(parent, a677, newVector2(0.34, 0.5), newVector2(0.64, 0.8), v682, v681, zIndex)

        return parent
    end

    if a676 == "chevRight" then
        line(parent, a677, newVector2(0.36, 0.2), newVector2(0.66, 0.5), v682, v681, zIndex)
        line(parent, a677, newVector2(0.66, 0.5), newVector2(0.36, 0.8), v682, v681, zIndex)

        return parent
    end

    if a676 == "chevUp" then
        line(parent, a677, newVector2(0.22, 0.64), newVector2(0.5, 0.34), v682, v681, zIndex)
        line(parent, a677, newVector2(0.5, 0.34), newVector2(0.78, 0.64), v682, v681, zIndex)

        return parent
    end

    if a676 == "chevDown" then
        line(parent, a677, newVector2(0.22, 0.36), newVector2(0.5, 0.66), v682, v681, zIndex)
        line(parent, a677, newVector2(0.5, 0.66), newVector2(0.78, 0.36), v682, v681, zIndex)

        return parent
    end

    if a676 == "pencil" then
        line(parent, a677, newVector2(0.3, 0.7), newVector2(0.76, 0.24), v682 * 1.25, v681, zIndex)
        line(parent, a677, newVector2(0.22, 0.78), newVector2(0.3, 0.7), math.max(1, v682 * 0.7), v681, zIndex)
        line(parent, a677, newVector2(0.16, 0.9), newVector2(0.84, 0.9), math.max(1, v682 * 0.6), v681, zIndex)

        return parent
    end

    if a676 ~= "gear" then
        if a676 == "person" then
            v21.new("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.06), Size = UDim2.fromScale(0.42, 0.42), BackgroundColor3 = v681, ZIndex = zIndex, (v21.Corner(Theme.Radius.Pill)), Parent = parent})
            v21.new("Frame", {AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.fromScale(0.8, 0.44), BackgroundColor3 = v681, ZIndex = zIndex, (v21.Corner(UDim.new(0.45, 0))), Parent = parent})
        end

        return parent
    end

    for index = 0, 3 do
        local v690 = math.rad(index * 45)
        local vector2 = newVector2(math.cos(v690), (math.sin(v690))) * 0.4
        line(parent, a677, newVector2(0.5, 0.5) - vector2, newVector2(0.5, 0.5) + vector2, math.max(3, (math.floor(a677 * 0.2))), v681, zIndex)
    end

    v21.new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.62, 0.62), BackgroundColor3 = v681, ZIndex = zIndex, (v21.Corner(Theme.Radius.Pill)), Parent = parent})
    local new2 = v21.new
    local v693 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.26, 0.26)}
    local v694 = v680.HoleColor or colors.Panel
    v693.BackgroundColor3 = v694
    v693.ZIndex = zIndex
    v693[1] = (v21.Corner(Theme.Radius.Pill))
    v693.Parent = parent
    new2("Frame", v693)

    return parent
end

local fontFace = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Regular)

function v21.Glyph(text, textSize: number, a698, options)
    --[[
      name: Glyph
      line: 2224
      upvalues:
        v21 (copy, index: 1)
        fontFace (copy, index: 2)
        colors (copy, index: 3)
    ]]
    local v700 = options or {}
    local new = v21.new
    local v702 = {AutoLocalize = false, Name = v700.Name or "Glyph_" .. text, Text = text, FontFace = fontFace, TextSize = textSize, TextColor3 = a698
        or colors.Text, Size = UDim2.fromOffset(textSize, textSize)}
    local v703 = v700.Position or UDim2.new()
    v702.Position = v703
    v702.AnchorPoint = v700.AnchorPoint or Vector2.zero
    v702.LayoutOrder = v700.LayoutOrder or 0
    v702.ZIndex = v700.ZIndex or 1
    v702.Parent = v700.Parent
    local v704 = new("TextLabel", v702)

    task.spawn(
        function()
            --[[
              line: 2245
              upvalues:
                v704 (copy, index: 1)
            ]]
            local v705 = false

            for _, v707 in {2, 3, 5} do
                task.wait(v707)

                if not v704.Parent then
                    return
                end

                local x = v704.TextBounds.X
                local v709 = math.max(v704.AbsoluteSize.X, 1) * 1.6 < x

                if v709 and not v705 then
                    v705 = true
                    v704.TextTransparency = 1
                elseif not v709 and v705 then
                    v705 = false
                    v704.TextTransparency = 0
                end
            end
        end
    )

    return v704
end

function v21.SelectionRing(a710, a711)
    --[[
      name: SelectionRing
      line: 2268
      upvalues:
        v21 (copy, index: 1)
        colors (copy, index: 2)
    ]]
    local selectionImageObject = v21.new("Frame", {Name = "SelectionRing", Position = UDim2.fromOffset(-4, -4), Size = UDim2.new(1, 8, 1, 8), BackgroundTransparency = 1, v21.Corner((a711
        or 12) + 4), v21.Stroke(colors.Text, 3, 0)})

    for _, descendant in a710:GetDescendants() do
        if descendant:IsA("GuiButton") then
            if descendant.Selectable and descendant.SelectionImageObject == nil then
                descendant.SelectionImageObject = selectionImageObject
            end
        end
    end

    a710.DescendantAdded:Connect(
        function(a715)
            --[[
              name: apply
              line: 2278
              upvalues:
                selectionImageObject (copy, index: 1)
            ]]
            if a715:IsA("GuiButton") and a715.Selectable and a715.SelectionImageObject == nil then
                a715.SelectionImageObject = selectionImageObject
            end
        end
    )

    return selectionImageObject
end

local tweenInfo = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

function v21.WindowCloseSize()
    --[[
      name: WindowCloseSize
      line: 2313
      upvalues:
        v21 (copy, index: 1)
    ]]
    if v21.Touch then
        return 72
    end

    return 50
end

function v21.Window(options)
    --[[
      name: Window
      line: 2317
      upvalues:
        v21 (copy, index: 1)
        colors (copy, index: 2)
        fonts (copy, index: 3)
        Signal (copy, index: 4)
        Sounds (copy, index: 5)
        Theme (copy, index: 6)
        tweenInfo (copy, index: 7)
    ]]
    local v718
    local v719 = v21.new("Frame", {Visible = false, Name = options.Name or "Window", Size = UDim2.fromScale(1, 1), Parent = options.Parent})
    local new = v21.new
    local v721 = {BackgroundTransparency = 1, Modal = true, Selectable = false, Name = (options.Name or "Window") .. "Backdrop", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Visible = v21.BackdropCanvas == nil, Parent = v21.BackdropCanvas
        or v719}
    local v722 = new("TextButton", v721)

    if v21.BackdropCanvas then
        v719:GetPropertyChangedSignal("Visible"):Connect(
            function()
                --[[
                  line: 2335
                  upvalues:
                    v722 (copy, index: 1)
                    v719 (copy, index: 2)
                ]]
                v722.Visible = v719.Visible
            end
        )
    end

    local new2 = v21.new
    local v724 = {Name = "Holder", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
    local v725 = options.Size or UDim2.fromOffset(1000, 640)
    v724.Size = v725
    v724.Parent = v719
    local v726 = new2("Frame", v724)
    v21.DropShadow(v726, 16, 8, 0.55)

    pcall(
        function()
            --[[
              line: 2348
              upvalues:
                v726 (copy, index: 1)
            ]]
            v726.SelectionGroup = true
            v726.SelectionBehaviorUp, v726.SelectionBehaviorDown = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
            v726.SelectionBehaviorLeft, v726.SelectionBehaviorRight = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
        end
    )

    local fitScale = v726:FindFirstChild("FitScale")

    if not fitScale or not fitScale:IsA("UIScale") then
        v718 = Instance.new("UIScale")
        v718.Name = "FitScale"
        v718.Parent = v726
    else
        v718 = fitScale
    end

    local function applyFit()
        --[[
          name: applyFit
          line: 2355
          upvalues:
            v21 (copy, index: 1)
            v726 (copy, index: 2)
            v718 (copy, index: 3)
        ]]
        local v729 = v21.CanvasSize()
        local size = v726.Size
        local offset = size.X.Offset
        local offset2 = size.Y.Offset

        if not (offset <= 0) and not (offset2 <= 0) then
            local v733 = v21.TopInset()
            v718.Scale = math.min(1, (v729.X - 24) / offset, ((v729.Y - v733) - 12) / offset2)
            local v734 = offset2 * v718.Scale
            local v735 = math.max(v729.Y / 2, v733 + (v734 / 2))
            v726:SetAttribute("_base", UDim2.new(0.5, 0, 0, v735))

            if not v726:GetAttribute("_slideTarget") then
                v726.Position = UDim2.new(0.5, 0, 0, v735)
            end
        else
            v718.Scale = 1
        end
    end

    v21.ScaleChanged:Connect(applyFit)
    local v736 = v21.Panel({Name = "Body", Active = true, BackgroundTransparency = 0.04, StrokeTransparency = 0.88, Size = UDim2.fromScale(1, 1), Radius = UDim.new(0, 16), Parent = v726})
    local headerHeight = options.HeaderHeight or 78
    local v738 = v21.new("Frame", {Name = "Header", Size = UDim2.new(1, 0, 0, headerHeight), Parent = v736})
    local title = v21.DisplayText({Name = "Title", TextSize = 36, StrokeThickness = 0, Text = options.Title or "", TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(28, 14), Size = UDim2.new(1, -150, 0, 40), Parent = v738})
    local subtitle = v21.new("TextLabel", {Name = "Subtitle", TextSize = 17, Text = options.Subtitle or "", FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(30, 52), Size = UDim2.new(1, -150, 0, 20), Parent = v738})
    v21.new("Frame", {Name = "Divider", BackgroundColor3 = colors.Divider, BackgroundTransparency = 0.2, Size = UDim2.new(1, -48, 0, 2), Position = UDim2.new(0, 24, 1, -2), (v21.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0, NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.4), NumberSequenceKeypoint.new(1, 1)}))), Parent = v738})
    local v741 = {IsOpen = false, Root = v719, Holder = v726, Body = v736, Header = v738, Title = title, Subtitle = subtitle, Opened = Signal.new(), Closed = Signal.new(), Refit = applyFit}

    local function makeClose()
        --[[
          name: makeClose
          line: 2439
          upvalues:
            v21 (copy, index: 1)
            colors (copy, index: 2)
            v738 (copy, index: 3)
            options (copy, index: 4)
        ]]
        local v743 = v21.WindowCloseSize()
        return (v21.IconButton(
            {
                Name = "Close",
                IconName = "cross",
                Sound = "Close",
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -14, 0, 12),
                Size = UDim2.fromOffset(v743, v743),
                Color = colors.Raised,
                HoverColor = colors.Danger,
                Parent = v738,
                OnClick = (function()
                    --[[
                      name: OnClick
                      line: 2451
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
        v741.CloseButton = closeButton

        v21.TouchChanged:Connect(
            function()
                --[[
                  line: 2463
                  upvalues:
                    closeButton (ref,  index: 1)
                    makeClose (copy, index: 2)
                    v741 (copy, index: 3)
                ]]
                closeButton:Destroy()
                closeButton = makeClose()
                v741.CloseButton = closeButton
            end
        )
    end

    v741.Content = v21.new("Frame", {Name = "Content", Position = UDim2.fromOffset(0, headerHeight), Size = UDim2.new(1, 0, 1, -headerHeight), (v21.Padding(14, 22, 18, 22)), Parent = v736})
    local timestamp = 0
    local v746 = false

    v722.InputBegan:Connect(
        function(a747)
            --[[
              line: 2483
              upvalues:
                v746 (ref, index: 1)
            ]]
            local userInputType = a747.UserInputType

            if userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch then
                v746 = true
            end
        end
    )

    v722.Activated:Connect(
        function()
            --[[
              line: 2489
              upvalues:
                timestamp (ref,  index: 1)
                v746 (ref,  index: 2)
                options (copy, index: 3)
                Sounds (copy, index: 4)
            ]]
            if not (os.clock() - timestamp < 0.4)
                and v746
                and options.CloseOnBackdrop ~= false
                and options.OnCloseRequested
            then
                Sounds.Play("Close")
                options.OnCloseRequested()
            end
        end
    )

    local count = 0

    function v741.Open(a750)
        --[[
          name: Open
          line: 2501
          upvalues:
            timestamp (ref,  index: 1)
            v746 (ref,  index: 2)
            count (ref,  index: 3)
            v719 (copy, index: 4)
            v722 (copy, index: 5)
            v21 (copy, index: 6)
            Theme (copy, index: 7)
            options (copy, index: 8)
            applyFit (copy, index: 9)
            v726 (copy, index: 10)
            tweenInfo (copy, index: 11)
            Sounds (copy, index: 12)
        ]]
        local v751

        if a750.IsOpen then
            return
        end

        a750.IsOpen = true
        timestamp = os.clock()
        v746 = false
        count += 1
        v719.Visible = true
        v722.BackgroundTransparency = 1
        v21.Tween(v722, Theme.Tween.Smooth, {BackgroundTransparency = options.DimTransparency or 0.4})
        applyFit()
        local base = v726:GetAttribute("_base")
        local slideIn = v21.SlideIn
        local vector2 = Vector2.new(0, 50)

        if typeof(base) ~= "UDim2" then
            v751 = UDim2.fromScale(0.5, 0.5)
        else
            v751 = base
        end

        slideIn(v726, vector2, tweenInfo, v751)
        Sounds.Play((options.OpenSound or "Open"))
        a750.Opened:Fire()
    end

    function v741.Close(a755, a756)
        --[[
          name: Close
          line: 2518
          upvalues:
            count (ref,  index: 1)
            v719 (copy, index: 2)
            v21 (copy, index: 3)
            v722 (copy, index: 4)
            Theme (copy, index: 5)
            v726 (copy, index: 6)
        ]]
        local v757

        if not a755.IsOpen then
            return
        end

        a755.IsOpen = false
        count += 1
        local v758 = count
        a755.Closed:Fire()

        if a756 then
            v719.Visible = false
            return
        end

        v21.Tween(v722, Theme.Tween.Close, {BackgroundTransparency = 1})
        local base = v726:GetAttribute("_base")

        if typeof(base) ~= "UDim2" then
            v757 = UDim2.fromScale(0.5, 0.5)
        else
            v757 = base
        end

        v21.Tween(v726, Theme.Tween.Close, {Position = v757 + UDim2.fromOffset(0, 30)})

        task.delay(
            0.15,
            function()
                --[[
                  line: 2534
                  upvalues:
                    count (ref,  index: 1)
                    v758 (copy, index: 2)
                    v719 (copy, index: 3)
                ]]
                if count == v758 then
                    v719.Visible = false
                end
            end
        )
    end

    return v741
end

function v21.SectionTitle(text: string, options)
    --[[
      name: SectionTitle
      line: 2547
      upvalues:
        v21 (copy, index: 1)
        colors (copy, index: 2)
        fonts (copy, index: 3)
    ]]
    local v762 = options or {}
    local new = v21.new
    local v764 = {Name = "Section"}
    local v765 = v762.Size or UDim2.new(1, 0, 0, 24)
    v764.Size = v765
    local v766 = v762.Position or UDim2.new()
    v764.Position = v766
    v764.LayoutOrder = v762.LayoutOrder or 0
    v764.Parent = v762.Parent
    local parent = new("Frame", v764)
    local new2 = v21.new
    local v769 = {BackgroundColor3 = v762.Color or colors.Accent, Size = UDim2.fromOffset(4, 16), Position = UDim2.fromOffset(0, 4), [1] = (v21.Corner(2)), Parent = parent}
    new2("Frame", v769)
    local new3 = v21.new
    local v771 = {Name = "Text", Text = string.upper(text), FontFace = fonts.Heavy, TextSize = v762.TextSize or 16, TextColor3 = v762.TextColor
        or colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -12, 1, 0), Parent = parent}
    new3("TextLabel", v771)

    return parent
end

function v21.Every(a772, a773, callback)
    --[[
      name: Every
      line: 2578
      upvalues:
        runService (copy, index: 1)
    ]]
    local v775 = 0
    local heartbeatConnection = nil

    heartbeatConnection = runService.Heartbeat:Connect(
        function(deltaTime: number)
            --[[
              line: 2581
              upvalues:
                a772 (copy, index: 1)
                heartbeatConnection (ref,  index: 2)
                v775 (ref,  index: 3)
                a773 (copy, index: 4)
                callback (copy, index: 5)
            ]]
            if not a772.Parent then
                heartbeatConnection:Disconnect()
                return
            end

            v775 += deltaTime

            if a773 <= v775 then
                v775 = 0
                callback()
            end
        end
    )

    return heartbeatConnection
end

return v21