local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local Ranks = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Ranks"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local Cards = require(script.Parent.Parent:WaitForChild("Cards"))
local v7 = {}
local backgroundColor3 = Color3.fromRGB(100, 104, 112)

function v7.Init(a9)
    --[[
      name: Init
      line: 32
      upvalues:
        Fx (copy, index: 1)
        backgroundColor3 (copy, index: 2)
        runService (copy, index: 3)
        userInputService (copy, index: 4)
        Cards (copy, index: 5)
        SkinArt (copy, index: 6)
        Ranks (copy, index: 7)
    ]]
    local v10 = function()
        --[[
          line: 486
        ]]
    end

    local v11 = function()
        --[[
          line: 203
        ]]
    end

    local _ = function()
        --[[
          line: 196
        ]]
    end

    local ui = a9.UI
    local theme = a9.Theme
    local weaponInfo = a9.WeaponInfo
    local weaponIcon = a9.WeaponIcon
    local skins = a9.Skins
    local data = skins.Data
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset

    local function titleCase(text: string)
        --[[
          name: titleCase
          line: 39
        ]]
        return (string.gsub(
            string.lower(text),
            "(%a)([%w']*)",
            function(capture: string, capture2: string)
                --[[
                  line: 40
                ]]
                return string.upper(capture) .. capture2
            end
        ))
    end

    local v26 = ui.Window(
        {
            Name = "SkinLocker",
            Title = "SKINS",
            Subtitle = "Cosmetic only",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = udim2FromOffset(1280, 720),
            Parent = a9.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 53
                  upvalues:
                    a9 (copy, index: 1)
                ]]
                a9.MenuManager.Close("Skins")
            end)
        }
    )
    local content = v26.Content
    local parent = ui.Panel({Name = "StagePanel", BackgroundTransparency = 0.06, Size = udim2FromOffset(440, 608), Radius = UDim.new(0, 14), Parent = content})
    local v29 = 408
    local v30 = 400
    local parent2 = ui.new("Frame", {Name = "Stage", Position = udim2FromOffset(16, 16), Size = udim2FromOffset(v29, v30), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (ui.Corner(12)), Parent = parent})
    local v32 = ui.Stroke(colors.Stroke, 1.5, 0.85)
    v32.Parent = parent2

    local v33 = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 90)
    v33.Parent = parent2
    local v34 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(600, 500), Parent = parent2})
    local v35 = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.92, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(800, 800), Parent = parent2})
    local v36 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 0.95, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(660, 660), Parent = parent2})
    local v37 = ui.Image(ui.Assets.Icons.Glow, {Name = "Floor", ImageTransparency = 0.6, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.8), Size = udim2FromOffset(340, 44), Parent = parent2})
    local ui2 = ui.new("Frame", {Name = "Sparkles", ZIndex = 4, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), Parent = parent2})
    local v39 = Fx.Pool(ui2, 40, 4)
    local parent3 = ui.new("ViewportFrame", {Name = "Model", BackgroundTransparency = 1, LightDirection = Vector3.new(-0.550000011920929, -0.800000011920929, -0.3499999940395355), ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(v29, v30), Ambient = Color3.fromRGB(178, 176, 190), LightColor = Color3.fromRGB(255, 250, 240), Parent = parent2})
    local currentCamera = Instance.new("Camera")
    currentCamera.FieldOfView = 26
    currentCamera.Parent = parent3
    parent3.CurrentCamera = currentCamera

    for _, rotation in {0, 90} do
        local parent4 = ui.new("Frame", {Name = "Shade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0, ZIndex = 5, (ui.Corner(12)), Parent = parent2})
        local uiGradient = Instance.new("UIGradient")
        uiGradient.Rotation = rotation
        uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(0.2, 1), NumberSequenceKeypoint.new(0.8, 1), NumberSequenceKeypoint.new(1, 0.4)})
        uiGradient.Parent = parent4
    end

    local ui3 = ui.new("TextButton", {Name = "Turn", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 6, Size = UDim2.fromScale(1, 1), Parent = parent2})
    local parent5 = ui.new("Frame", {Name = "PillHolder", Position = udim2FromOffset(12, 12), Size = udim2FromOffset(380, 28), ZIndex = 8, (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
    local ui4 = ui.new("TextLabel", {Name = "SkinName", AutoLocalize = false, Text = "", TextSize = 40, Size = udim2FromOffset(408, 48), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
    local ui5 = ui.new("TextLabel", {Name = "Meta", AutoLocalize = false, Text = "", TextSize = 15, Size = udim2FromOffset(408, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
    local icon = ui.Icon("check", 22, colors.Text, {LayoutOrder = 0, ZIndex = 10})
    icon.Visible = false
    local v51 = ui.Button({Name = "Action", Text = "EQUIP", TextSize = 21, Style = "Primary", Size = udim2FromOffset(408, 60), Icon = icon, Parent = parent})
    local v52 = "equip"
    local crate = nil
    local SkinFx = nil
    pcall(
        function()
            --[[
              line: 134
              upvalues:
                SkinFx (ref, index: 1)
            ]]
            SkinFx = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("SkinFx"))
        end
    )
    local v55 = ui.Button({Name = "PreviewEffect", Text = "PREVIEW EFFECT", TextSize = 14, Style = "Dark", ZIndex = 9, Size = udim2FromOffset(176, 40), AnchorPoint = Vector2.new(1, 1), Parent = parent2})
    v55.Instance.Visible = false
    local v56 = nil
    local parent6 = ui.new("Frame", {Name = "Column", Position = udim2FromOffset(460, 0), Size = udim2FromOffset(776, 608), Parent = content})
    local parent7 = ui.new("ScrollingFrame", {Name = "Weapons", Size = udim2FromOffset(776, 92), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = udim2FromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollingDirection = Enum.ScrollingDirection.X, ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center), (ui.Padding(4, 4, 4, 4)), Parent = parent6})
    local parent8 = ui.new("Frame", {Name = "Fade", ZIndex = 5, Visible = false, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = udim2FromOffset(96, 92), BackgroundColor3 = colors.Panel, Parent = parent6})
    local uiGradient = Instance.new("UIGradient")
    uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5833333333333334, 0), NumberSequenceKeypoint.new(1, 0)})
    uiGradient.Parent = parent8

    local function paintStripFade()
        --[[
          name: paintStripFade
          line: 164
          upvalues:
            parent7 (copy, index: 1)
            parent8 (copy, index: 2)
        ]]
        parent8.Visible = 4 < (parent7.AbsoluteCanvasSize.X - parent7.AbsoluteWindowSize.X - parent7.CanvasPosition.X)
    end

    parent7:GetPropertyChangedSignal("CanvasPosition"):Connect(paintStripFade)
    parent7:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(paintStripFade)
    local parent9 = ui.new("Frame", {Name = "Title", Position = udim2FromOffset(0, 106), Size = udim2FromOffset(776, 28), Parent = parent6})
    local text = ui.SectionTitle("", {TextSize = 18, Parent = parent9, Size = UDim2.new(1, -160, 0, 24), TextColor = colors.Text}):FindFirstChild("Text")
    text.AutoLocalize = false
    text.TextTruncate = Enum.TextTruncate.AtEnd
    local ui6 = ui.new("TextLabel", {Name = "Owned", AutoLocalize = false, Text = "", TextSize = 14, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = udim2FromOffset(160, 24), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent9})
    local parent10 = ui.new("ScrollingFrame", {Name = "Cards", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, Position = udim2FromOffset(0, 146), Size = udim2FromOffset(776, 462), VerticalScrollBarInset = Enum.ScrollBarInset.Always, ScrollBarImageColor3 = colors.TextMuted, CanvasSize = udim2FromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Parent = parent6})
    local ui7 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(182, 212), CellPadding = udim2FromOffset(12, 12), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent10})
    ui.Padding(4, 4, 10, 4).Parent = parent10
    local v67 = 1
    local v68 = nil
    local v69 = false
    local v70 = {}
    local v71 = v11
    local v72 = 776

    local function colorOf(a74)
        --[[
          name: colorOf
          line: 206
          upvalues:
            backgroundColor3 (copy, index: 1)
            data (copy, index: 2)
        ]]
        return if a74 == false then backgroundColor3 elseif const v75 = data.Get(a74) then data.Rarity(v75.rarity).color else backgroundColor3
    end

    local function weaponLabel(a77)
        --[[
          name: weaponLabel
          line: 213
          upvalues:
            weaponInfo (copy, index: 1)
        ]]
        local v78 = weaponInfo.Get(a77)
        local stringUpper = string.upper
        local v80 = if v78 and v78.name then v78.name else a77

        return stringUpper(v80)
    end

    local function weaponTitle(a82)
        --[[
          name: weaponTitle
          line: 218
          upvalues:
            weaponInfo (copy, index: 1)
        ]]
        local v83 = weaponInfo.Get(a82)

        if v83 and v83.name then
            return v83.name
        end

        return a82
    end

    local function sourceText(a85)
        --[[
          name: sourceText
          line: 224
          upvalues:
            skins (copy, index: 1)
        ]]
        if not a85 then
            return nil
        end

        local v86 = skins.SourceOf(a85)

        if v86 == "crate" then
            return "CRATE"
        end

        if v86 == "rank" then
            return "RANK"
        end

        if v86 == "challenge" then
            return "CHALLENGE"
        end

        if a85.reward == "gungame" then
            return "GUN GAME"
        end

        if a85.reward == "season" then
            return "PASS"
        end

        return nil
    end

    local function repeatsBand(a88, a89)
        --[[
          name: repeatsBand
          line: 243
          upvalues:
            data (copy, index: 1)
        ]]
        return data.Rarity(a88.rarity).name == a89 or a89 == "CHALLENGE" and a88.rarity == "exclusive"
    end

    local function sourceChip(a91, textSize: number, a93)
        --[[
          name: sourceChip
          line: 247
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
        ]]
        local parent = ui.Pill(a91, colors.Void, {Name = "Source", PadX = 8, Transparency = 0.3, Height = textSize + 9, TextSize = textSize, TextColor = colors.TextDim, Position = a93.Position, LayoutOrder = a93.LayoutOrder, ZIndex = a93.ZIndex, Parent = a93.Parent})
        ui.Stroke(colors.Stroke, 1, 0.82).Parent = parent

        return parent
    end

    local function weaponsWithSkins()
        --[[
          name: weaponsWithSkins
          line: 252
          upvalues:
            weaponInfo (copy, index: 1)
            skins (copy, index: 2)
        ]]
        local v96 = {}

        for _, v98 in weaponInfo.AllItems() do
            if 0 < #skins.Listed(v98.id) then
                table.insert(v96, v98.id)
            end
        end

        return v96
    end

    local v99 = nil
    local count = 0
    local v101 = CFrame.new()
    local v102 = 2
    local v103 = 1
    local v104 = 2
    local rotationY = 0
    local v106 = 0
    local v107 = false
    local x = 0
    local timestamp = -100
    local timestamp2 = os.clock()

    local v111 = function()
        --[[
          line: 273
          upvalues:
            currentCamera (copy, index: 1)
            v67 (ref,  index: 2)
            v104 (ref,  index: 3)
            v103 (ref,  index: 4)
            v102 (ref,  index: 5)
        ]]
        local v112 = math.tan((math.rad(currentCamera.FieldOfView / 2)))
        local v113 = math.max((v104 / math.sin((math.atan(v112 * v67)))) * 1.1, ((v103 / v112) * 1.25) + (v104 * 0.35), v102 * 1.4)
        currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v113, Vector3.new(0, 0, 0))
    end

    local function showModel(a115, a116)
        --[[
          name: showModel
          line: 286
          upvalues:
            count (ref,  index: 1)
            weaponIcon (copy, index: 2)
            data (copy, index: 3)
            v101 (ref,  index: 4)
            v102 (ref,  index: 5)
            v103 (ref,  index: 6)
            v104 (ref,  index: 7)
            v99 (ref,  index: 8)
            rotationY (ref,  index: 9)
            v106 (ref,  index: 10)
            parent3 (copy, index: 11)
            v111 (ref,  index: 12)
            ui (copy, index: 13)
        ]]
        count += 1
        local v117 = count
        local v118 = if a116 == false then nil else a116

        task.spawn(
            function()
                --[[
                  line: 290
                  upvalues:
                    v118 (copy, index: 1)
                    weaponIcon (copy, index: 2)
                    a115 (copy, index: 3)
                    v117 (copy, index: 4)
                    count (ref,  index: 5)
                    data (copy, index: 6)
                    v101 (ref,  index: 7)
                    v102 (ref,  index: 8)
                    v103 (ref,  index: 9)
                    v104 (ref,  index: 10)
                    v99 (ref,  index: 11)
                    rotationY (ref,  index: 12)
                    v106 (ref,  index: 13)
                    parent3 (copy, index: 14)
                    v111 (ref,  index: 15)
                    ui (copy, index: 16)
                ]]
                local parent
                local v120
                local v121

                if v118 then
                    weaponIcon.Preload(a115, v118, 6)
                end

                if v117 ~= count then
                    return
                end

                local v122 = data.Source(a115, v118, false)
                if not v122 then
                    return
                end

                local v123 = v122:Clone()

                if v118 then
                    data.Apply(v123, v118, false)
                end

                if v123:IsA("Model") then
                    parent = v123
                else
                    parent = Instance.new("Model")

                    for _, child in v123:GetChildren() do
                        child.Parent = parent
                    end

                    v123:Destroy()
                end

                for _, descendant in parent:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true
                        local v128 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                        if v128 then
                            descendant.Transparency = 1
                        end
                    elseif descendant:IsA("Script")
                        or descendant:IsA("LocalScript")
                        or descendant:IsA("Sound")
                        or descendant:IsA("ParticleEmitter")
                        or descendant:IsA("Trail")
                        or descendant:IsA("Beam")
                    then
                        descendant:Destroy()
                    end
                end

                local parent2 = Instance.new("Model")
                local v130 = {}

                for _, descendant in parent:GetDescendants() do
                    if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                        table.insert(v130, {descendant, descendant.Parent})
                        descendant.Parent = parent2
                    end
                end

                local boundingBox, vector3 = parent2:GetBoundingBox()

                for _, v136 in v130 do
                    v136[1].Parent = v136[2]
                end

                parent2:Destroy()
                local v137 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                local v138 = v137[1]
                v120 = v138

                for _, v140 in v137 do
                    local v141 = v140[2]

                    if v120[2] < v141 then
                        v120 = v140
                    end
                end

                local v142 = v120[1]

                if 0.8 < math.abs((v142:Dot(Vector3.new(0, 1, 0)))) then
                    local v143

                    for _, v145 in v137 do
                        if v145 ~= v120 then
                            if v143 then
                                local v146 = v145[2]

                                if not (v143[2] < v146) then
                                    continue
                                end
                            end

                            v143 = v145
                        end
                    end

                    v142 = v143[1]
                end

                local vector32 = Vector3.new(v142.X, 0, v142.Z)

                if vector32.Magnitude < 0.01 then
                    vector32 = Vector3.new(1, 0, 0)
                end

                local unit = vector32.Unit
                v101 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                v102 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5
                local v149 = 0
                v121 = v149

                for _, v151 in v137 do
                    v121 += math.abs((v151[1]:Dot(Vector3.new(0, 1, 0)))) * v151[2]
                end

                v103 = v121 * 0.5
                v104 = math.sqrt((math.max(0.01, ((vector3.X * vector3.X) + (vector3.Y * vector3.Y) + (vector3.Z * vector3.Z)) - (v121 * v121)))) * 0.5

                if v99 then
                    v99:Destroy()
                end

                v99 = parent
                rotationY = 0
                v106 = 0
                parent:PivotTo(v101)
                parent.Parent = parent3
                v111()
                ui.Pop(parent3, 0.9)
            end
        )
    end

    local function stepModel(deltaTime: number)
        --[[
          name: stepModel
          line: 388
          upvalues:
            v99 (ref,  index: 1)
            v26 (copy, index: 2)
            timestamp2 (copy, index: 3)
            v107 (ref,  index: 4)
            rotationY (ref,  index: 5)
            v106 (ref,  index: 6)
            timestamp (ref,  index: 7)
            v102 (ref,  index: 8)
            v101 (ref,  index: 9)
            v35 (copy, index: 10)
            v36 (copy, index: 11)
        ]]
        local v154 = v99

        if not v154 or not v26.Root.Visible then
            return
        end

        local elapsedTime = os.clock() - timestamp2

        if not v107 then
            rotationY += (v106 * deltaTime)
            v106 *= math.exp(-deltaTime * 3)
            local v156 = os.clock() - timestamp
            local v157 = math.sin(elapsedTime * 0.55) * 0.4886921905584123 + -0.4188790204786391
            local clampedValue = math.clamp((v156 - 0.8) / 1.5, 0, 1)

            if math.abs(v106) < 0.3 and 0 < clampedValue then
                local v159 = ((v157 - rotationY) + math.pi) % math.tau - math.pi
                rotationY += (v159 * math.min(1, (deltaTime * 2.2) * clampedValue))
            end
        end

        local y = math.sin(elapsedTime * 1.3) * v102 * 0.03
        v154:PivotTo(CFrame.new(0, y, 0) * CFrame.Angles(0, rotationY, 0) * v101)
        v35.Rotation += (deltaTime * 6)
        v36.Rotation -= (deltaTime * 3.5)
    end

    runService.RenderStepped:Connect(stepModel)

    local function stopFx()
        --[[
          name: stopFx
          line: 416
          upvalues:
            v56 (ref,  index: 1)
            v55 (copy, index: 2)
        ]]
        local v162 = v56
        v56 = nil

        if v162 then
            pcall(
                function()
                    --[[
                      line: 420
                      upvalues:
                        v162 (copy, index: 1)
                    ]]
                    v162:Stop()
                end
            )
        end

        v55:SetText("PREVIEW EFFECT")
    end

    local function startFx()
        --[[
          name: startFx
          line: 426
          upvalues:
            v56 (ref,  index: 1)
            v55 (copy, index: 2)
            v99 (ref,  index: 3)
            SkinFx (ref,  index: 4)
            v69 (ref,  index: 5)
            a9 (copy, index: 6)
        ]]
        local v164 = v56
        v56 = nil

        if v164 then
            pcall(
                function()
                    --[[
                      line: 420
                      upvalues:
                        v164 (copy, index: 1)
                    ]]
                    v164:Stop()
                end
            )
        end

        v55:SetText("PREVIEW EFFECT")

        if SkinFx and v99 and v69 ~= false then
            local SkinFxShowcase = require(script.Parent.Parent:WaitForChild("SkinFxShowcase"))
            local success, result = pcall(SkinFxShowcase.Open, a9, v69)
            if not success then
                warn("[SkinLocker] SkinFxShowcase failed: " .. tostring(result))
            end
        end
    end

    v55.Activated:Connect(
        function()
            --[[
              line: 439
              upvalues:
                a9 (copy, index: 1)
                v56 (ref,  index: 2)
                v55 (copy, index: 3)
                startFx (copy, index: 4)
            ]]
            a9.Sounds.Play("Click")

            if not v56 then
                startFx()
                return
            end

            local v168 = v56
            v56 = nil

            if v168 then
                pcall(
                    function()
                        --[[
                          line: 420
                          upvalues:
                            v168 (copy, index: 1)
                        ]]
                        v168:Stop()
                    end
                )
            end

            v55:SetText("PREVIEW EFFECT")
        end
    )

    ui3.InputBegan:Connect(
        function(a169)
            --[[
              line: 448
              upvalues:
                v107 (ref, index: 1)
                x (ref, index: 2)
                v106 (ref, index: 3)
            ]]
            if a169.UserInputType == Enum.UserInputType.MouseButton1
                or a169.UserInputType == Enum.UserInputType.Touch
            then
                v107 = true
                x = a169.Position.X
                v106 = 0
            end
        end
    )

    userInputService.InputChanged:Connect(
        function(input: InputObject)
            --[[
              line: 455
              upvalues:
                v107 (ref, index: 1)
                x (ref, index: 2)
                rotationY (ref, index: 3)
                v106 (ref, index: 4)
            ]]
            if v107
                and (input.UserInputType == Enum.UserInputType.MouseMovement
                    or input.UserInputType == Enum.UserInputType.Touch)
            then
                local v171 = input.Position.X - x
                x = input.Position.X
                local v172 = math.rad(v171 * 0.45)
                rotationY += v172
                v106 = (v172 / 0.016666666666666666) * 0.6
            end
        end
    )

    userInputService.InputEnded:Connect(
        function(input: InputObject)
            --[[
              line: 464
              upvalues:
                v107 (ref, index: 1)
                timestamp (ref, index: 2)
            ]]
            if v107
                and (input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch)
            then
                v107 = false
                timestamp = os.clock()
            end
        end
    )

    local function layoutCards()
        --[[
          name: layoutCards
          line: 473
          upvalues:
            ui (copy, index: 1)
            v72 (ref,  index: 2)
            ui7 (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            v70 (copy, index: 5)
        ]]
        local clampedValue
        local v176 = ui.Compact and 3 or 4
        local flooredValue = math.floor(((v72 - 8) - 8 - ((v176 - 1) * 12)) / v176)

        if ui.Compact then
            clampedValue = math.clamp(math.floor(flooredValue * 0.66), 150, 190)
        else
            clampedValue = math.clamp(math.floor(flooredValue * 1.165), 190, 260)
        end

        ui7.CellSize = udim2FromOffset(flooredValue, clampedValue)

        for _, v179 in v70 do
            v179.item:Layout(flooredValue, clampedValue)
            v179.item.Name.TextSize = ui.Compact and 18 or 17
        end
    end

    local v180 = {}
    local v181 = v10

    local function layout()
        --[[
          name: layout
          line: 487
          upvalues:
            ui (copy, index: 1)
            Cards (copy, index: 2)
            v26 (copy, index: 3)
            parent (copy, index: 4)
            udim2FromOffset (copy, index: 5)
            v29 (ref,  index: 6)
            v30 (ref,  index: 7)
            parent2 (copy, index: 8)
            v55 (copy, index: 9)
            parent3 (copy, index: 10)
            v34 (copy, index: 11)
            v35 (copy, index: 12)
            v36 (copy, index: 13)
            ui2 (copy, index: 14)
            v37 (copy, index: 15)
            parent5 (copy, index: 16)
            ui4 (copy, index: 17)
            ui5 (copy, index: 18)
            v51 (copy, index: 19)
            parent6 (copy, index: 20)
            parent7 (copy, index: 21)
            parent8 (copy, index: 22)
            parent9 (copy, index: 23)
            parent10 (copy, index: 24)
            v72 (ref,  index: 25)
            layoutCards (copy, index: 26)
            v180 (copy, index: 27)
            v181 (ref,  index: 28)
            paintStripFade (copy, index: 29)
            v67 (ref,  index: 30)
            v111 (ref,  index: 31)
        ]]
        local size
        local ui3
        local textSize
        local compact = ui.Compact
        local v187, v188 = Cards.LargeWindow(v26, 1280, 720)
        v26.Subtitle.Visible = true
        v26.Subtitle.TextSize = compact and 15 or 17
        v26.Refit()
        local v189 = v187 - 44
        local v190 = v188 - 80 - 32
        local v191 = compact and 340 or math.clamp(math.floor(v189 * 0.34), 420, 500)
        local v192 = compact and 14 or 20
        parent.Size = udim2FromOffset(v191, v190)
        local v193 = compact and 12 or 16
        local v194 = v191 - v193 * 2
        local v195 = compact and 56 or 60
        local v196 = compact and 34 or 48
        v29 = v194
        v30 = math.max(140, ((((((v190 - v193) - 12) - v196) - 20) - 16) - v195) - v193)
        parent2.Position = udim2FromOffset(v193, v193)
        parent2.Size = udim2FromOffset(v29, v30)
        v55.Instance.Position = udim2FromOffset(v29 - 10, v30 - 10)
        local instance = v55.Instance

        if compact then
            size = udim2FromOffset(150, 34)
        else
            size = udim2FromOffset(176, 40)
        end

        instance.Size = size
        v55.Label.TextSize = compact and 12 or 14
        local v198 = compact and 30 or 36
        local v199 = v30 - v198 - 8
        parent3.AnchorPoint = Vector2.new(0.5, 0)
        parent3.Position = UDim2.new(0.5, 0, 0, v198)
        parent3.Size = udim2FromOffset(v29, v199)
        local v200 = v198 + v199 / 2
        v34.Position = UDim2.new(0.5, 0, 0, v200)
        v35.Position = UDim2.new(0.5, 0, 0, v200)
        v36.Position = UDim2.new(0.5, 0, 0, v200)
        ui2.Position = UDim2.new(0.5, 0, 0, v200)
        v37.Position = UDim2.new(0.5, 0, 0, v198 + (v199 * 0.86))
        local v201 = math.max(v29, v30) * 1.6
        v35.Size = udim2FromOffset(v201, v201)
        v36.Size = udim2FromOffset(v201 * 0.82, v201 * 0.82)
        v34.Size = udim2FromOffset(v29 * 1.2, v199 * 1.1)
        v37.Size = udim2FromOffset(v29 * 0.85, (math.max(30, v30 * 0.11)))
        local v202 = v29 - 24

        if compact then
            ui3 = 26
            ui3 = ui4
        else
            ui3 = 28
            ui3 = ui4
        end

        parent5.Size = udim2FromOffset(v202, ui3)
        local v203 = v193 + v30 + 12
        ui3.Position = udim2FromOffset(v193, v203)
        ui3.Size = udim2FromOffset(v194, v196)
        ui3.TextSize = compact and 28 or 40
        ui5.Position = udim2FromOffset(v193, v203 + v196)
        ui5.Size = udim2FromOffset(v194, 20)

        if compact then
            textSize = 14
            textSize = v51
        else
            textSize = 15
            textSize = v51
        end

        ui5.TextSize = textSize
        textSize.Instance.Position = udim2FromOffset(v193, (v190 - v193) - v195)
        textSize.Instance.Size = udim2FromOffset(v194, v195)
        textSize.Label.TextSize = compact and 19 or 21
        local v204 = v191 + v192
        local v205 = v189 - v204
        parent6.Position = udim2FromOffset(v204, 0)
        parent6.Size = udim2FromOffset(v205, v190)
        local v206 = compact and 72 or 84
        local v207 = v206 + 8
        parent7.Size = udim2FromOffset(v205, v207)
        parent8.Size = udim2FromOffset(96, v207)
        local v208 = compact and 8 or 14
        local v209 = v207 + v208
        parent9.Position = udim2FromOffset(0, v209)
        parent9.Size = udim2FromOffset(v205, 28)
        local v210 = v209 + 28
        local v211 = compact and 6 or 12
        local v212 = v210 + v211
        parent10.Position = udim2FromOffset(0, v212)
        parent10.Size = udim2FromOffset(v205, v190 - v212)
        v72 = v205
        layoutCards()

        for _, v214 in v180 do
            v181(v214)
        end

        task.defer(paintStripFade)
        v67 = v29 / math.max(1, v199)
        v111()
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 562
              upvalues:
                v26 (copy, index: 1)
                layout (copy, index: 2)
                v71 (ref,  index: 3)
            ]]
            if v26.Root.Visible then
                layout()
                v71()
            end
        end
    )

    local v215 = nil

    local function paintStage()
        --[[
          name: paintStage
          line: 571
          upvalues:
            v68 (ref,  index: 1)
            v69 (ref,  index: 2)
            backgroundColor3 (copy, index: 3)
            data (copy, index: 4)
            v33 (copy, index: 5)
            colors (copy, index: 6)
            ui (copy, index: 7)
            v34 (copy, index: 8)
            v35 (copy, index: 9)
            v36 (copy, index: 10)
            v37 (copy, index: 11)
            v32 (copy, index: 12)
            v215 (ref,  index: 13)
            v39 (copy, index: 14)
            v29 (ref,  index: 15)
            v30 (ref,  index: 16)
            parent5 (copy, index: 17)
            SkinArt (copy, index: 18)
            skins (copy, index: 19)
            sourceChip (copy, index: 20)
            v55 (copy, index: 21)
            SkinFx (ref,  index: 22)
            ui4 (copy, index: 23)
            a9 (copy, index: 24)
            weaponInfo (copy, index: 25)
            icon (copy, index: 26)
            crate (ref,  index: 27)
            v52 (ref,  index: 28)
            Ranks (copy, index: 29)
            ui5 (copy, index: 30)
            v51 (copy, index: 31)
        ]]
        local v217
        local text
        local v219 = v68
        if not v219 then
            return
        end

        local v220 = v69

        if v220 ~= false then
            v217 = if const v221 = data.Get(v220) then data.Rarity(v221.rarity).color else backgroundColor3
        else
            v217 = backgroundColor3
        end

        local v222 = if v69 then data.Get(v69) else nil
        local v223 = if v222 then data.Rarity(v222.rarity) else nil
        v33.Color = ColorSequence.new(v217:Lerp(colors.Inset, 0.72), colors.Inset)
        ui.Tween(v34, TweenInfo.new(0.4), {ImageColor3 = v217})
        v35.ImageColor3 = v217
        v36.ImageColor3 = v217
        v37.ImageColor3 = v217
        local v224 = not v223 and 0 or v223.rank
        v35.ImageTransparency = not (3 <= v224) and 0.92 or 0.88
        v36.ImageTransparency = not (3 <= v224) and 0.95 or 0.92
        v32.Color = v217
        v32.Transparency = v222 and 0.55 or 0.85

        if v215 then
            v215()
            v215 = nil
        end

        if v222 then
            local v225 = not (3 <= v224) and 5 or 8
            v215 = v39:Emit(v225, {mode = "box", kind = "sparkle", size = 24, speed = 22, grav = -26, drag = 0.4, lifeMin = 1.4, lifeMax = 2.6, box = Vector2.new(v29 * 0.7, v30 * 0.45), at = Vector2.new(0, 0), color = v217, white = v217:Lerp(Color3.new(1, 1, 1), 0.6)})
        end

        for _, child in parent5:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        if v222 then
            local v228
            SkinArt.RarityPill(v222.rarity, {Height = 26, TextSize = 14, PadX = 12, LayoutOrder = 1, ZIndex = 8, Parent = parent5})

            if v222 then
                local v229 = skins.SourceOf(v222)
                v228 = v229 == "crate" and "CRATE"
                    or v229 == "rank" and "RANK"
                    or v229 == "challenge" and "CHALLENGE"
                    or v222.reward == "gungame" and "GUN GAME"
                    or v222.reward == "season" and "PASS"
                    or nil
            else
                v228 = nil
            end

            if v228
                and data.Rarity(v222.rarity).name ~= v228
                and (v228 ~= "CHALLENGE" or v222.rarity ~= "exclusive")
            then
                sourceChip(v228, 13, {LayoutOrder = 2, ZIndex = 8, Parent = parent5})
            end
        else
            ui.Pill("STANDARD", backgroundColor3, {Height = 26, TextSize = 14, PadX = 12, Transparency = 0, LayoutOrder = 1, ZIndex = 8, Parent = parent5})
        end

        local instance = v55.Instance
        local visible = SkinFx ~= nil and v222 ~= nil and SkinFx.Has(v222.id)
        instance.Visible = visible
        ui4.Text = if v222 then string.upper(v222.name) else a9.Loc.T("DEFAULT")
        local stringFormat = string.format
        local t = a9.Loc.T
        local v234 = weaponInfo.Get(v219)
        local v235 = if v234 and v234.name then v234.name else v219
        local v236 = t(v235)
        local t2 = a9.Loc.T
        local v238 = not v223 and "STANDARD" or v223.name
        local text2 = stringFormat(
            "%s  ·  %s",
            v236,
            t2(
                (string.gsub(
                    string.lower(v238),
                    "(%a)([%w']*)",
                    function(capture: string, capture2: string)
                        --[[
                          line: 40
                        ]]
                        return string.upper(capture) .. capture2
                    end
                ))
            )
        )
        local v242 = v69 == false or skins.Owns(v69)
        local v243 = skins.Equipped(v219)
        local visible2 = not (v69 ~= false or v243 ~= nil) or v69 ~= false and v69 == v243
        local style = "Primary"
        local enabled = true
        icon.Visible = false
        crate = nil

        if v242 then
            v52 = visible2 and "equipped" or "equip"
            text = visible2 and "EQUIPPED" or "EQUIP"
            style = visible2 and "Dark" or "Primary"
            icon.Visible = visible2
        elseif v222 and data.CHALLENGES_ON ~= false and data.ChallengeFor(v222.id) then
            local v247 = data.ChallengeFor(v222.id)
            local v248 = skins.ChallengeValue(v247.id)
            text2 ..= string.format("  ·  %d / %d", math.min(v248, v247.goal), v247.goal)
            v52 = "challenges"
            text = string.upper(string.format(v247.title, v247.goal)) .. "  ›"
        elseif v222 and v222.reward == "rank" and v222.rank then
            local number
            local trophies = Ranks.Get(v222.rank).trophies
            local v251 = a9.State.Profile or {}
            number = if const number2 = tonumber(v251.trophies) then number2 elseif const number3 = tonumber(a9.State.Get("Trophies")) then number3 else 0
            local v254 = math.max(0, (math.floor(number)))
            text2 ..= string.format("  ·  %s / %s", ui.FormatNumber((math.min(v254, trophies))), ui.FormatNumber(trophies))
            v52 = "mode"
            text = string.format("REACH %s  ›", string.upper(Ranks.Get(v222.rank).name))
        elseif v222 and v222.crate then
            local v255 = skins.CrateLook(v222.crate)
            local v256, v257 = skins.CrateState(v222.crate)

            if v256 ~= "open" and v257 then
                local v258
                local v259 = math.max(0, v257 - skins.Now())
                local flooredValue = math.floor(v259 / 86400)
                v52 = "none"
                local stringFormat2 = string.format
                local name = v255.name
                local v263 = a9.Loc.T("OPENS IN")

                if not (1 <= flooredValue) then
                    v258 = ui.FormatTime(v259)
                else
                    v258 = a9.Loc.T(flooredValue .. "D")
                end

                text = stringFormat2("%s  ·  %s %s", name, v263, v258)
                style = "Dark"
                enabled = false
            elseif skins.ShopOn() and v256 == "open" then
                local crate2 = v222.crate
                v52 = "shop"
                crate = crate2
                text = string.format("FIND IN %s  ›", v255.name)
            elseif v256 ~= "off" then
                v52 = "none"
                text = "FOUND IN THE " .. v255.name
                style = "Dark"
                enabled = false
            else
                v52 = "none"
                text = "NO LONGER AVAILABLE"
                style = "Dark"
                enabled = false
            end
        elseif not v222 or v222.reward ~= "season" then
            v52 = "none"
            text = "NOT AVAILABLE YET"
            style = "Dark"
            enabled = false
        else
            v52 = "season"
            text = "SEASON PASS REWARD  ›"
        end

        ui5.Text = text2
        v51:SetText(text)
        v51:SetStyle(style)
        v51:SetEnabled(enabled)
    end

    local function paintCards()
        --[[
          name: paintCards
          line: 691
          upvalues:
            v68 (ref,  index: 1)
            skins (copy, index: 2)
            v70 (copy, index: 3)
            weaponIcon (copy, index: 4)
            v69 (ref,  index: 5)
            ui6 (copy, index: 6)
            a9 (copy, index: 7)
        ]]
        local v266 = v68
        if not v266 then
            return
        end

        local v267 = skins.Equipped(v266)
        local v268 = 1
        local v269 = 1

        for _, v271 in skins.Listed(v266) do
            v269 += 1

            if skins.Owns(v271.id) then
                v268 += 1
            end
        end

        for _, v273 in v70 do
            local v274 = v273.id == false or skins.Owns(v273.id)
            local visible = v273.id == false and v267 == nil or v273.id ~= false and v273.id == v267
            v273.check.Visible = visible
            v273.lock.Visible = not v274
            weaponIcon.SetDim(v273.icon, not v274)
            local item = v273.item
            item:SetSelected(v273.id == v69)
        end

        ui6.Text = a9.Loc.T(string.format("%d / %d OWNED", v268, v269))
    end

    local function select(a278, a279: nil)
        --[[
          name: select
          line: 716
          upvalues:
            v68 (ref,  index: 1)
            v69 (ref,  index: 2)
            v56 (ref,  index: 3)
            v55 (copy, index: 4)
            v99 (ref,  index: 5)
            count (ref,  index: 6)
            weaponIcon (copy, index: 7)
            data (copy, index: 8)
            v101 (ref,  index: 9)
            v102 (ref,  index: 10)
            v103 (ref,  index: 11)
            v104 (ref,  index: 12)
            rotationY (ref,  index: 13)
            v106 (ref,  index: 14)
            parent3 (copy, index: 15)
            v111 (ref,  index: 16)
            ui (copy, index: 17)
            paintStage (copy, index: 18)
            paintCards (copy, index: 19)
            a9 (copy, index: 20)
        ]]
        if not v68 then
            return
        end

        local v280 = a278 ~= v69
        v69 = a278

        if v280 then
            local v281 = v56
            v56 = nil

            if v281 then
                pcall(
                    function()
                        --[[
                          line: 420
                          upvalues:
                            v281 (copy, index: 1)
                        ]]
                        v281:Stop()
                    end
                )
            end

            v55:SetText("PREVIEW EFFECT")
        end

        if v280 or not v99 then
            local v282 = v68
            count += 1
            local v283 = count
            local v284 = if a278 == false then nil else a278

            task.spawn(
                function()
                    --[[
                      line: 290
                      upvalues:
                        v284 (copy, index: 1)
                        weaponIcon (copy, index: 2)
                        v282 (copy, index: 3)
                        v283 (copy, index: 4)
                        count (ref,  index: 5)
                        data (copy, index: 6)
                        v101 (ref,  index: 7)
                        v102 (ref,  index: 8)
                        v103 (ref,  index: 9)
                        v104 (ref,  index: 10)
                        v99 (ref,  index: 11)
                        rotationY (ref,  index: 12)
                        v106 (ref,  index: 13)
                        parent3 (copy, index: 14)
                        v111 (ref,  index: 15)
                        ui (copy, index: 16)
                    ]]
                    local parent
                    local v286
                    local v287

                    if v284 then
                        weaponIcon.Preload(v282, v284, 6)
                    end

                    if v283 ~= count then
                        return
                    end

                    local v288 = data.Source(v282, v284, false)
                    if not v288 then
                        return
                    end

                    local v289 = v288:Clone()

                    if v284 then
                        data.Apply(v289, v284, false)
                    end

                    if v289:IsA("Model") then
                        parent = v289
                    else
                        parent = Instance.new("Model")

                        for _, child in v289:GetChildren() do
                            child.Parent = parent
                        end

                        v289:Destroy()
                    end

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true
                            local v294 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                            if v294 then
                                descendant.Transparency = 1
                            end
                        elseif descendant:IsA("Script")
                            or descendant:IsA("LocalScript")
                            or descendant:IsA("Sound")
                            or descendant:IsA("ParticleEmitter")
                            or descendant:IsA("Trail")
                            or descendant:IsA("Beam")
                        then
                            descendant:Destroy()
                        end
                    end

                    local parent2 = Instance.new("Model")
                    local v296 = {}

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            table.insert(v296, {descendant, descendant.Parent})
                            descendant.Parent = parent2
                        end
                    end

                    local boundingBox, vector3 = parent2:GetBoundingBox()

                    for _, v302 in v296 do
                        v302[1].Parent = v302[2]
                    end

                    parent2:Destroy()
                    local v303 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                    local v304 = v303[1]
                    v286 = v304

                    for _, v306 in v303 do
                        local v307 = v306[2]

                        if v286[2] < v307 then
                            v286 = v306
                        end
                    end

                    local v308 = v286[1]

                    if 0.8 < math.abs((v308:Dot(Vector3.new(0, 1, 0)))) then
                        local v309

                        for _, v311 in v303 do
                            if v311 ~= v286 then
                                if v309 then
                                    local v312 = v311[2]

                                    if not (v309[2] < v312) then
                                        continue
                                    end
                                end

                                v309 = v311
                            end
                        end

                        v308 = v309[1]
                    end

                    local vector32 = Vector3.new(v308.X, 0, v308.Z)

                    if vector32.Magnitude < 0.01 then
                        vector32 = Vector3.new(1, 0, 0)
                    end

                    local unit = vector32.Unit
                    v101 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                    v102 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5
                    local v315 = 0
                    v287 = v315

                    for _, v317 in v303 do
                        v287 += math.abs((v317[1]:Dot(Vector3.new(0, 1, 0)))) * v317[2]
                    end

                    v103 = v287 * 0.5
                    v104 = math.sqrt((math.max(0.01, ((vector3.X * vector3.X) + (vector3.Y * vector3.Y) + (vector3.Z * vector3.Z)) - (v287 * v287)))) * 0.5

                    if v99 then
                        v99:Destroy()
                    end

                    v99 = parent
                    rotationY = 0
                    v106 = 0
                    parent:PivotTo(v101)
                    parent.Parent = parent3
                    v111()
                    ui.Pop(parent3, 0.9)
                end
            )
        end

        paintStage()
        paintCards()

        if not a279 and v280 then
            a9.Sounds.Play("Click")
        end
    end

    local function makeCard(id, layoutOrder)
        --[[
          name: makeCard
          line: 736
          upvalues:
            data (copy, index: 1)
            backgroundColor3 (copy, index: 2)
            Cards (copy, index: 3)
            parent10 (copy, index: 4)
            a9 (copy, index: 5)
            colors (copy, index: 6)
            ui (copy, index: 7)
            theme (copy, index: 8)
            weaponIcon (copy, index: 9)
            v68 (ref,  index: 10)
            udim2FromOffset (copy, index: 11)
            select (copy, index: 12)
        ]]
        local v321
        local v322 = if id then data.Get(id) else nil

        if id ~= false then
            v321 = if const v323 = data.Get(id) then data.Rarity(v323.rarity).color else backgroundColor3
        else
            v321 = backgroundColor3
        end

        local item = Cards.Item
        local v325 = {Name = id or "default", Parent = parent10, Color = v321, LayoutOrder = layoutOrder}
        v325.Text = if v322
            then string.gsub(
                string.lower(v322.name),
                "(%a)([%w']*)",
                function(capture: string, capture2: string)
                    --[[
                      line: 40
                    ]]
                    return string.upper(capture) .. capture2
                end
            )
            else a9.Loc.T("Default")
        local item2 = item(v325)
        item2.Name.AutoLocalize = false
        item2.Level.Visible = false
        item2.Price.Visible = false
        item2.Meta.Visible = false
        item2:SetBar(nil)
        item2.Name.Position = UDim2.new(0, 12, 1, -46)
        item2.Name.Size = UDim2.new(1, -24, 0, 22)
        item2.Sub.Position = UDim2.new(0, 12, 1, -24)
        item2.Sub.Size = UDim2.new(1, -24, 0, 15)
        item2.Sub.Text = not v322 and "STANDARD" or data.Rarity(v322.rarity).name
        item2.Sub.TextColor3 = if v322 then v321:Lerp(Color3.new(1, 1, 1), 0.15) else colors.TextMuted
        item2.Art.Size = UDim2.new(1, -28, 1, -64)
        ui.new("Frame", {Name = "RarityLine", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -3), Size = UDim2.new(1, -28, 0, 3), BackgroundColor3 = v321, ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = item2.Inner})
        weaponIcon.Set(item2.Art, v68, {outline = false, glow = false, skin = id or nil})
        local lock = item2.Lock
        lock.AnchorPoint = Vector2.new(1, 0)
        lock.Position = UDim2.new(1, -8, 0, 8)
        local lockGold = ui.Assets.Icons.LockGold or ""
        local imageLabel = lock:FindFirstChildWhichIsA("ImageLabel")

        if imageLabel and lockGold ~= "" then
            imageLabel.Image = lockGold
            imageLabel.ImageColor3 = Color3.new(1, 1, 1)
            imageLabel.Size = udim2FromOffset(20, 20)
        end

        local ui2 = ui.new("Frame", {Name = "Equipped", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = udim2FromOffset(26, 26), BackgroundColor3 = colors.Accent, ZIndex = 4, (ui.Corner(theme.Radius.Pill)), Parent = item2.Inner})
        ui.Icon("check", 15, colors.Text, {ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui2})
        local v333 = {id = id, item = item2, icon = item2.Art, lock = lock, check = ui2, color = v321}
        item2.Activated:Connect(
            function()
                --[[
                  line: 771
                  upvalues:
                    select (copy, index: 1)
                    id (copy, index: 2)
                ]]
                select(id)
            end
        )

        return v333
    end

    local function sortedSkins(a335)
        --[[
          name: sortedSkins
          line: 778
          upvalues:
            skins (copy, index: 1)
            data (copy, index: 2)
        ]]
        local values = table.clone(skins.Listed(a335))
        local v337 = {}

        for v338, value in values do
            v337[value] = v338
        end

        table.sort(
            values,
            function(left, right)
                --[[
                  line: 784
                  upvalues:
                    skins (copy, index: 1)
                    data (copy, index: 2)
                    v337 (copy, index: 3)
                ]]
                local v342 = skins.Owns(left.id)

                if v342 ~= skins.Owns(right.id) then
                    return v342
                end

                local rank = data.Rarity(left.rarity).rank or 0
                local rank2 = data.Rarity(right.rarity).rank or 0

                if rank ~= rank2 then
                    return rank2 < rank
                end

                return v337[left] < v337[right]
            end
        )

        return values
    end

    local v345 = ""

    local function ownKey(a347)
        --[[
          name: ownKey
          line: 798
          upvalues:
            skins (copy, index: 1)
        ]]
        local v348
        v348 = a347

        for _, v350 in skins.Listed(a347) do
            local v351 = skins.Owns(v350.id) and "1" or "0"
            v348 ..= v351
        end

        return v348
    end

    local function buildCards()
        --[[
          name: buildCards
          line: 806
          upvalues:
            v70 (copy, index: 1)
            v68 (ref,  index: 2)
            v345 (ref,  index: 3)
            ownKey (copy, index: 4)
            makeCard (copy, index: 5)
            sortedSkins (copy, index: 6)
            layoutCards (copy, index: 7)
            ui (copy, index: 8)
            text (copy, index: 9)
            a9 (copy, index: 10)
            weaponLabel (copy, index: 11)
        ]]
        for _, v354 in v70 do
            v354.item.Holder:Destroy()
        end

        table.clear(v70)
        local v355 = v68
        v345 = ownKey(v355)
        table.insert(v70, (makeCard(false, 0)))

        for layoutOrder, v357 in sortedSkins(v355) do
            table.insert(v70, (makeCard(v357.id, layoutOrder)))
        end

        layoutCards()

        for v358, v359 in v70 do
            v359.item.Scale.Scale = 0.94
            local v360 = math.min((v358 - 1) * 0.04, 0.3)
            local v361 = {Scale = 1}
            ui.Tween(v359.item.Scale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v360), v361)
        end

        text.Text = a9.Loc.T(weaponLabel(v355))
    end

    local function setWeapon(a363, a364)
        --[[
          name: setWeapon
          line: 826
          upvalues:
            v68 (ref,  index: 1)
            buildCards (copy, index: 2)
            parent10 (copy, index: 3)
            skins (copy, index: 4)
            v69 (ref,  index: 5)
            v56 (ref,  index: 6)
            v55 (copy, index: 7)
            v99 (ref,  index: 8)
            count (ref,  index: 9)
            weaponIcon (copy, index: 10)
            data (copy, index: 11)
            v101 (ref,  index: 12)
            v102 (ref,  index: 13)
            v103 (ref,  index: 14)
            v104 (ref,  index: 15)
            rotationY (ref,  index: 16)
            v106 (ref,  index: 17)
            parent3 (copy, index: 18)
            v111 (ref,  index: 19)
            ui (copy, index: 20)
            paintStage (copy, index: 21)
            paintCards (copy, index: 22)
            v71 (ref,  index: 23)
        ]]
        v68 = a363
        buildCards()
        parent10.CanvasPosition = Vector2.zero
        local v365 = if a364 ~= nil then a364 else skins.Equipped(a363) or false
        v69 = not v365

        if v68 then
            local v366 = v365 ~= v69
            v69 = v365

            if v366 then
                local v367 = v56
                v56 = nil

                if v367 then
                    pcall(
                        function()
                            --[[
                              line: 420
                              upvalues:
                                v367 (copy, index: 1)
                            ]]
                            v367:Stop()
                        end
                    )
                end

                v55:SetText("PREVIEW EFFECT")
            end

            if v366 or not v99 then
                local v368 = v68
                count += 1
                local v369 = count
                local v370 = if v365 == false then nil else v365

                task.spawn(
                    function()
                        --[[
                          line: 290
                          upvalues:
                            v370 (copy, index: 1)
                            weaponIcon (copy, index: 2)
                            v368 (copy, index: 3)
                            v369 (copy, index: 4)
                            count (ref,  index: 5)
                            data (copy, index: 6)
                            v101 (ref,  index: 7)
                            v102 (ref,  index: 8)
                            v103 (ref,  index: 9)
                            v104 (ref,  index: 10)
                            v99 (ref,  index: 11)
                            rotationY (ref,  index: 12)
                            v106 (ref,  index: 13)
                            parent3 (copy, index: 14)
                            v111 (ref,  index: 15)
                            ui (copy, index: 16)
                        ]]
                        local parent
                        local v372
                        local v373

                        if v370 then
                            weaponIcon.Preload(v368, v370, 6)
                        end

                        if v369 ~= count then
                            return
                        end

                        local v374 = data.Source(v368, v370, false)
                        if not v374 then
                            return
                        end

                        local v375 = v374:Clone()

                        if v370 then
                            data.Apply(v375, v370, false)
                        end

                        if v375:IsA("Model") then
                            parent = v375
                        else
                            parent = Instance.new("Model")

                            for _, child in v375:GetChildren() do
                                child.Parent = parent
                            end

                            v375:Destroy()
                        end

                        for _, descendant in parent:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                descendant.Anchored = true
                                local v380 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                                if v380 then
                                    descendant.Transparency = 1
                                end
                            elseif descendant:IsA("Script")
                                or descendant:IsA("LocalScript")
                                or descendant:IsA("Sound")
                                or descendant:IsA("ParticleEmitter")
                                or descendant:IsA("Trail")
                                or descendant:IsA("Beam")
                            then
                                descendant:Destroy()
                            end
                        end

                        local parent2 = Instance.new("Model")
                        local v382 = {}

                        for _, descendant in parent:GetDescendants() do
                            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                                table.insert(v382, {descendant, descendant.Parent})
                                descendant.Parent = parent2
                            end
                        end

                        local boundingBox, vector3 = parent2:GetBoundingBox()

                        for _, v388 in v382 do
                            v388[1].Parent = v388[2]
                        end

                        parent2:Destroy()
                        local v389 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                        local v390 = v389[1]
                        v372 = v390

                        for _, v392 in v389 do
                            local v393 = v392[2]

                            if v372[2] < v393 then
                                v372 = v392
                            end
                        end

                        local v394 = v372[1]

                        if 0.8 < math.abs((v394:Dot(Vector3.new(0, 1, 0)))) then
                            local v395

                            for _, v397 in v389 do
                                if v397 ~= v372 then
                                    if v395 then
                                        local v398 = v397[2]

                                        if not (v395[2] < v398) then
                                            continue
                                        end
                                    end

                                    v395 = v397
                                end
                            end

                            v394 = v395[1]
                        end

                        local vector32 = Vector3.new(v394.X, 0, v394.Z)

                        if vector32.Magnitude < 0.01 then
                            vector32 = Vector3.new(1, 0, 0)
                        end

                        local unit = vector32.Unit
                        v101 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                        v102 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5
                        local v401 = 0
                        v373 = v401

                        for _, v403 in v389 do
                            v373 += math.abs((v403[1]:Dot(Vector3.new(0, 1, 0)))) * v403[2]
                        end

                        v103 = v373 * 0.5
                        v104 = math.sqrt((math.max(0.01, ((vector3.X * vector3.X) + (vector3.Y * vector3.Y) + (vector3.Z * vector3.Z)) - (v373 * v373)))) * 0.5

                        if v99 then
                            v99:Destroy()
                        end

                        v99 = parent
                        rotationY = 0
                        v106 = 0
                        parent:PivotTo(v101)
                        parent.Parent = parent3
                        v111()
                        ui.Pop(parent3, 0.9)
                    end
                )
            end

            paintStage()
            paintCards()
        end

        v71()
    end

    v181 = function(a404)
        --[[
          line: 839
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
        ]]
        local compact = ui.Compact
        a404.button.Size = if compact then udim2FromOffset(96, 72) else udim2FromOffset(120, 84)
        a404.icon.Size = UDim2.new(1, -16, 0.7, -4)
        a404.name.TextSize = 13
    end

    local function makeTile(a407, layoutOrder)
        --[[
          name: makeTile
          line: 845
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            parent7 (copy, index: 3)
            colors (copy, index: 4)
            weaponInfo (copy, index: 5)
            fonts (copy, index: 6)
            backgroundColor3 (copy, index: 7)
            theme (copy, index: 8)
            v68 (ref,  index: 9)
            a9 (copy, index: 10)
            buildCards (copy, index: 11)
            parent10 (copy, index: 12)
            skins (copy, index: 13)
            v69 (ref,  index: 14)
            v56 (ref,  index: 15)
            v55 (copy, index: 16)
            v99 (ref,  index: 17)
            count (ref,  index: 18)
            weaponIcon (copy, index: 19)
            data (copy, index: 20)
            v101 (ref,  index: 21)
            v102 (ref,  index: 22)
            v103 (ref,  index: 23)
            v104 (ref,  index: 24)
            rotationY (ref,  index: 25)
            v106 (ref,  index: 26)
            parent3 (copy, index: 27)
            v111 (ref,  index: 28)
            paintStage (copy, index: 29)
            paintCards (copy, index: 30)
            v71 (ref,  index: 31)
            v181 (ref,  index: 32)
        ]]
        local ui2 = ui.new("TextButton", {Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Name = a407, LayoutOrder = layoutOrder, Size = udim2FromOffset(120, 84), Parent = parent7})
        local ui3 = ui.new("Frame", {Name = "Inner", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(12)), Parent = ui2})
        ui.Gradient(colors.PanelHi, colors.PanelLo, 90).Parent = ui3
        local scale = ui.CenterScale(ui3, "Sel")
        local stroke = ui.Stroke(colors.Stroke, 1, 0.88)
        stroke.Parent = ui3
        local icon = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 5), Parent = ui3})
        local newUi = ui.new
        local v415 = {Name = "WeaponName", TextSize = 13, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -8), Size = UDim2.new(1, -10, 0, 15)}
        local v416 = weaponInfo.Get(a407)
        v415.Text = if v416 and v416.name then v416.name else a407
        v415.FontFace = fonts.Heavy
        v415.TextTruncate = Enum.TextTruncate.AtEnd
        v415.TextColor3 = colors.TextDim
        v415.Parent = ui3
        local name = newUi("TextLabel", v415)
        local line = ui.new("Frame", {Name = "Rarity", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -3), Size = UDim2.new(1, -24, 0, 3), BackgroundColor3 = backgroundColor3, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
        local v419 = {shown = nil, hover = false, id = a407, button = ui2, inner = ui3, scale = scale, stroke = stroke, icon = icon, name = name, line = line}

        local function rest()
            --[[
              name: rest
              line: 857
              upvalues:
                v419 (copy, index: 1)
                a407 (copy, index: 2)
                v68 (ref,  index: 3)
            ]]
            if v419.hover then
                return 1.04
            end

            if a407 == v68 then
                return 1.03
            end

            return 1
        end

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 860
                  upvalues:
                    ui (copy, index: 1)
                    v419 (copy, index: 2)
                    a9 (copy, index: 3)
                    scale (copy, index: 4)
                    theme (copy, index: 5)
                    a407 (copy, index: 6)
                    v68 (ref,  index: 7)
                ]]
                if ui.Touch then
                    return
                end

                v419.hover = true
                a9.Sounds.Play("Hover")
                local tween = ui.Tween
                local popSmall = theme.Tween.PopSmall
                local v423 = {}
                v423.Scale = v419.hover and 1.04 or a407 ~= v68 and 1 or 1.03
                tween(scale, popSmall, v423)
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 868
                  upvalues:
                    v419 (copy, index: 1)
                    ui (copy, index: 2)
                    scale (copy, index: 3)
                    theme (copy, index: 4)
                    a407 (copy, index: 5)
                    v68 (ref,  index: 6)
                ]]
                v419.hover = false
                local tween = ui.Tween
                local fast = theme.Tween.Fast
                local v426 = {}
                v426.Scale = v419.hover and 1.04 or a407 ~= v68 and 1 or 1.03
                tween(scale, fast, v426)
            end
        )

        ui2.MouseButton1Down:Connect(
            function()
                --[[
                  line: 872
                  upvalues:
                    ui (copy, index: 1)
                    scale (copy, index: 2)
                    theme (copy, index: 3)
                ]]
                ui.Tween(scale, theme.Tween.Instant, {Scale = 0.95})
            end
        )

        ui2.MouseButton1Up:Connect(
            function()
                --[[
                  line: 875
                  upvalues:
                    ui (copy, index: 1)
                    scale (copy, index: 2)
                    theme (copy, index: 3)
                    v419 (copy, index: 4)
                    a407 (copy, index: 5)
                    v68 (ref,  index: 6)
                ]]
                local tween = ui.Tween
                local popSmall = theme.Tween.PopSmall
                local v429 = {}
                v429.Scale = v419.hover and 1.04 or a407 ~= v68 and 1 or 1.03
                tween(scale, popSmall, v429)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 878
                  upvalues:
                    a407 (copy, index: 1)
                    v68 (ref,  index: 2)
                    a9 (copy, index: 3)
                    buildCards (copy, index: 4)
                    parent10 (copy, index: 5)
                    skins (copy, index: 6)
                    v69 (ref,  index: 7)
                    v56 (ref,  index: 8)
                    v55 (copy, index: 9)
                    v99 (ref,  index: 10)
                    count (ref,  index: 11)
                    weaponIcon (copy, index: 12)
                    data (copy, index: 13)
                    v101 (ref,  index: 14)
                    v102 (ref,  index: 15)
                    v103 (ref,  index: 16)
                    v104 (ref,  index: 17)
                    rotationY (ref,  index: 18)
                    v106 (ref,  index: 19)
                    parent3 (copy, index: 20)
                    v111 (ref,  index: 21)
                    ui (copy, index: 22)
                    paintStage (copy, index: 23)
                    paintCards (copy, index: 24)
                    v71 (ref,  index: 25)
                ]]
                if a407 ~= v68 then
                    a9.Sounds.Play("Click")
                    local v430 = a407
                    v68 = v430
                    buildCards()
                    parent10.CanvasPosition = Vector2.zero
                    local v431 = skins.Equipped(v430) or false
                    v69 = not v431

                    if v68 then
                        local v432 = v431 ~= v69
                        v69 = v431

                        if v432 then
                            local v433 = v56
                            v56 = nil

                            if v433 then
                                pcall(
                                    function()
                                        --[[
                                          line: 420
                                          upvalues:
                                            v433 (copy, index: 1)
                                        ]]
                                        v433:Stop()
                                    end
                                )
                            end

                            v55:SetText("PREVIEW EFFECT")
                        end

                        if v432 or not v99 then
                            local v434 = v68
                            count += 1
                            local v435 = count
                            local v436 = if v431 == false then nil else v431

                            task.spawn(
                                function()
                                    --[[
                                      line: 290
                                      upvalues:
                                        v436 (copy, index: 1)
                                        weaponIcon (copy, index: 2)
                                        v434 (copy, index: 3)
                                        v435 (copy, index: 4)
                                        count (ref,  index: 5)
                                        data (copy, index: 6)
                                        v101 (ref,  index: 7)
                                        v102 (ref,  index: 8)
                                        v103 (ref,  index: 9)
                                        v104 (ref,  index: 10)
                                        v99 (ref,  index: 11)
                                        rotationY (ref,  index: 12)
                                        v106 (ref,  index: 13)
                                        parent3 (copy, index: 14)
                                        v111 (ref,  index: 15)
                                        ui (copy, index: 16)
                                    ]]
                                    local parent
                                    local v438
                                    local v439

                                    if v436 then
                                        weaponIcon.Preload(v434, v436, 6)
                                    end

                                    if v435 ~= count then
                                        return
                                    end

                                    local v440 = data.Source(v434, v436, false)
                                    if not v440 then
                                        return
                                    end

                                    local v441 = v440:Clone()

                                    if v436 then
                                        data.Apply(v441, v436, false)
                                    end

                                    if v441:IsA("Model") then
                                        parent = v441
                                    else
                                        parent = Instance.new("Model")

                                        for _, child in v441:GetChildren() do
                                            child.Parent = parent
                                        end

                                        v441:Destroy()
                                    end

                                    for _, descendant in parent:GetDescendants() do
                                        if descendant:IsA("BasePart") then
                                            descendant.Anchored = true
                                            local v446 = descendant.Name == "Handle"
                                                and 1 <= descendant.Transparency
                                            if v446 then
                                                descendant.Transparency = 1
                                            end
                                        elseif descendant:IsA("Script")
                                            or descendant:IsA("LocalScript")
                                            or descendant:IsA("Sound")
                                            or descendant:IsA("ParticleEmitter")
                                            or descendant:IsA("Trail")
                                            or descendant:IsA("Beam")
                                        then
                                            descendant:Destroy()
                                        end
                                    end

                                    local parent2 = Instance.new("Model")
                                    local v448 = {}

                                    for _, descendant in parent:GetDescendants() do
                                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                                            table.insert(v448, {descendant, descendant.Parent})
                                            descendant.Parent = parent2
                                        end
                                    end

                                    local boundingBox, v452 = parent2:GetBoundingBox()

                                    for _, v454 in v448 do
                                        v454[1].Parent = v454[2]
                                    end

                                    parent2:Destroy()
                                    local v455 = {{boundingBox.RightVector, v452.X}, {boundingBox.UpVector, v452.Y}, {boundingBox.LookVector, v452.Z}}
                                    local v456 = v455[1]
                                    v438 = v456

                                    for _, v458 in v455 do
                                        local v459 = v458[2]

                                        if v438[2] < v459 then
                                            v438 = v458
                                        end
                                    end

                                    local v460 = v438[1]

                                    if 0.8 < math.abs((v460:Dot(Vector3.new(0, 1, 0)))) then
                                        local v461

                                        for _, v463 in v455 do
                                            if v463 ~= v438 then
                                                if v461 then
                                                    local v464 = v463[2]

                                                    if not (v461[2] < v464) then
                                                        continue
                                                    end
                                                end

                                                v461 = v463
                                            end
                                        end

                                        v460 = v461[1]
                                    end

                                    local v465 = Vector3.new(v460.X, 0, v460.Z)

                                    if v465.Magnitude < 0.01 then
                                        v465 = Vector3.new(1, 0, 0)
                                    end

                                    local unit = v465.Unit
                                    v101 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                                    v102 = math.max(v452.X, v452.Y, v452.Z) * 0.5
                                    local v467 = 0
                                    v439 = v467

                                    for _, v469 in v455 do
                                        v439 += math.abs((v469[1]:Dot(Vector3.new(0, 1, 0)))) * v469[2]
                                    end

                                    v103 = v439 * 0.5
                                    v104 = math.sqrt((math.max(0.01, ((v452.X * v452.X) + (v452.Y * v452.Y) + (v452.Z * v452.Z)) - (v439 * v439)))) * 0.5

                                    if v99 then
                                        v99:Destroy()
                                    end

                                    v99 = parent
                                    rotationY = 0
                                    v106 = 0
                                    parent:PivotTo(v101)
                                    parent.Parent = parent3
                                    v111()
                                    ui.Pop(parent3, 0.9)
                                end
                            )
                        end

                        paintStage()
                        paintCards()
                    end

                    v71()
                end
            end
        )

        v181(v419)

        return v419
    end

    local function buildTiles()
        --[[
          name: buildTiles
          line: 888
          upvalues:
            weaponsWithSkins (copy, index: 1)
            v180 (copy, index: 2)
            makeTile (copy, index: 3)
            v181 (ref,  index: 4)
            weaponIcon (copy, index: 5)
        ]]
        local v471 = weaponsWithSkins()
        local v472 = {}

        for layoutOrder, v474 in v471 do
            local v475
            v472[v474] = true

            if const v476 = v180[v474] then
                v475 = v476
            else
                v475 = makeTile(v474, layoutOrder)
                v180[v474] = v475
            end

            v475.button.LayoutOrder = layoutOrder
            v181(v475)
        end

        for v477, v478 in v180 do
            if not v472[v477] then
                weaponIcon.Set(v478.icon, nil)
                v478.button:Destroy()
                v180[v477] = nil
            end
        end
    end

    v71 = function()
        --[[
          line: 909
          upvalues:
            v180 (copy, index: 1)
            skins (copy, index: 2)
            weaponIcon (copy, index: 3)
            v68 (ref,  index: 4)
            backgroundColor3 (copy, index: 5)
            data (copy, index: 6)
            colors (copy, index: 7)
            ui (copy, index: 8)
            theme (copy, index: 9)
        ]]
        for v479, v480 in v180 do
            local v481
            local skin = skins.Equipped(v479)
            local shown = skin or false

            if v480.shown ~= shown then
                v480.shown = shown
                weaponIcon.Set(v480.icon, v479, {outline = false, glow = false, skin = skin})
            end

            local v484 = v479 == v68
            local line = v480.line

            if shown == false then
                v481 = backgroundColor3
            else
                v481 = if const v486 = data.Get(shown) then data.Rarity(v486.rarity).color else backgroundColor3
            end

            line.BackgroundColor3 = v481
            v480.line.Visible = skin ~= nil
            v480.stroke.Color = if v484 then colors.Accent else colors.Stroke
            v480.stroke.Thickness = v484 and 2.5 or 1
            v480.stroke.Transparency = v484 and 0 or 0.88
            v480.name.TextColor3 = if v484 then colors.Text else colors.TextDim
            ui.Tween(v480.scale, theme.Tween.PopSmall, {Scale = v480.hover and 1.04 or v484 and 1.03 or 1})
        end
    end

    local function revealTile(key)
        --[[
          name: revealTile
          line: 929
          upvalues:
            v180 (copy, index: 1)
            parent7 (copy, index: 2)
        ]]
        local v489 = v180[key]
        if not v489 then
            return
        end

        task.defer(
            function()
                --[[
                  line: 934
                  upvalues:
                    parent7 (copy, index: 1)
                    v489 (copy, index: 2)
                ]]
                local v490 = false
                local absolutePosition = parent7.AbsolutePosition
                local absoluteSize = parent7.AbsoluteSize
                local absolutePosition2 = v489.button.AbsolutePosition
                local absoluteSize2 = v489.button.AbsoluteSize
                local canvasPosition = parent7.CanvasPosition
                local v496 = absolutePosition2.X - absolutePosition.X

                if v496 < 0 then
                    v490 = true
                else
                    local v497 = v496 + absoluteSize2.X

                    if absoluteSize.X < v497 then
                        v490 = true
                    end
                end

                if v490 then
                    parent7.CanvasPosition = Vector2.new(math.max(0, canvasPosition.X + v496 - ((absoluteSize.X - absoluteSize2.X) / 2)), 0)
                end
            end
        )
    end

    v51.Activated:Connect(
        function()
            --[[
              line: 945
              upvalues:
                v68 (ref,  index: 1)
                v52 (ref,  index: 2)
                v69 (ref,  index: 3)
                a9 (copy, index: 4)
                skins (copy, index: 5)
                paintStage (copy, index: 6)
                paintCards (copy, index: 7)
                v71 (ref,  index: 8)
                ui (copy, index: 9)
                v51 (copy, index: 10)
                v39 (copy, index: 11)
                backgroundColor3 (copy, index: 12)
                data (copy, index: 13)
                crate (ref,  index: 14)
            ]]
            local v498 = v68
            if not v498 then
                return
            end

            local v499 = v52

            if v499 ~= "equip" then
                if v499 == "shop" or v499 == "challenges" or v499 == "season" or v499 == "mode" then
                    local v500
                    local crate2 = crate

                    if type(v69) ~= "string" then
                        v500 = nil
                    else
                        v500 = v69
                    end

                    a9.MenuManager.Close("Skins")

                    task.delay(
                        0.1,
                        function()
                            --[[
                              line: 969
                              upvalues:
                                v499 (copy, index: 1)
                                a9 (copy, index: 2)
                                crate2 (copy, index: 3)
                                v500 (copy, index: 4)
                            ]]
                            if v499 == "shop" then
                                a9.MenuManager.Open("Shop", {crate = crate2, skin = v500})
                                return
                            end

                            if v499 == "challenges" then
                                a9.MenuManager.Open("Challenges")
                                return
                            end

                            if v499 == "season" then
                                a9.MenuManager.Open("Season")
                                return
                            end

                            a9.MenuManager.Open("Mode")
                        end
                    )
                end

                return
            end

            local v502
            local v503
            local v504 = v69
            a9.Sounds.Play("Click")

            task.spawn(
                function()
                    --[[
                      line: 954
                      upvalues:
                        skins (copy, index: 1)
                        v498 (copy, index: 2)
                        v504 (copy, index: 3)
                        a9 (copy, index: 4)
                    ]]
                    local v505, v506 = skins.Equip(v498, v504)

                    if not v505 and v506 then
                        a9.Toast(tostring(v506), "error")
                    end
                end
            )

            paintStage()
            paintCards()
            v71()
            ui.Bump(v51.Instance, 0.08)
            local v507 = {mode = "point", kind = "sparkle", size = 22, speed = 260, grav = 60, at = Vector2.new(0, 0)}

            if v504 ~= false then
                v502 = if const v508 = data.Get(v504) then data.Rarity(v508.rarity).color else backgroundColor3
            else
                v502 = backgroundColor3
            end

            v507.color = v502

            if v504 ~= false then
                v503 = if const v509 = data.Get(v504) then data.Rarity(v509.rarity).color else backgroundColor3
            else
                v503 = backgroundColor3
            end

            v507.white = v503:Lerp(Color3.new(1, 1, 1), 0.6)
            v39:Burst(18, v507)
        end
    )

    skins.Changed:Connect(
        function()
            --[[
              line: 983
              upvalues:
                v26 (copy, index: 1)
                v68 (ref,  index: 2)
                ownKey (copy, index: 3)
                v345 (ref,  index: 4)
                buildCards (copy, index: 5)
                paintStage (copy, index: 6)
                paintCards (copy, index: 7)
                v71 (ref,  index: 8)
            ]]
            if v26.Root.Visible and v68 then
                if ownKey(v68) ~= v345 then
                    buildCards()
                end

                paintStage()
                paintCards()
                v71()
            end
        end
    )

    a9.MenuManager.Register(
        "Skins",
        {
            open = (function(a510)
                --[[
                  name: open
                  line: 996
                  upvalues:
                    weaponsWithSkins (copy, index: 1)
                    layout (copy, index: 2)
                    buildTiles (copy, index: 3)
                    v26 (copy, index: 4)
                    v68 (ref,  index: 5)
                    buildCards (copy, index: 6)
                    parent10 (copy, index: 7)
                    skins (copy, index: 8)
                    v69 (ref,  index: 9)
                    v56 (ref,  index: 10)
                    v55 (copy, index: 11)
                    v99 (ref,  index: 12)
                    count (ref,  index: 13)
                    weaponIcon (copy, index: 14)
                    data (copy, index: 15)
                    v101 (ref,  index: 16)
                    v102 (ref,  index: 17)
                    v103 (ref,  index: 18)
                    v104 (ref,  index: 19)
                    rotationY (ref,  index: 20)
                    v106 (ref,  index: 21)
                    parent3 (copy, index: 22)
                    v111 (ref,  index: 23)
                    ui (copy, index: 24)
                    paintStage (copy, index: 25)
                    paintCards (copy, index: 26)
                    v71 (ref,  index: 27)
                    v180 (copy, index: 28)
                    parent7 (copy, index: 29)
                ]]
                local v511 = type(a510) == "table" and type(a510.weapon) == "string" and a510.weapon or nil
                v511 = v511 or weaponsWithSkins()[1]
                layout()
                buildTiles()
                v26:Open()

                if v511 then
                    local skin

                    if type(a510) ~= "table" then
                        skin = nil
                    elseif type(a510.skin) == "string" or a510.skin == false then
                        skin = if const skin2 = a510.skin then skin2 else nil
                    else
                        skin = nil
                    end

                    v68 = v511
                    buildCards()
                    parent10.CanvasPosition = Vector2.zero
                    local v514 = if skin ~= nil then skin else skins.Equipped(v511) or false
                    v69 = not v514

                    if v68 then
                        local v515 = v514 ~= v69
                        v69 = v514

                        if v515 then
                            local v516 = v56
                            v56 = nil

                            if v516 then
                                pcall(
                                    function()
                                        --[[
                                          line: 420
                                          upvalues:
                                            v516 (copy, index: 1)
                                        ]]
                                        v516:Stop()
                                    end
                                )
                            end

                            v55:SetText("PREVIEW EFFECT")
                        end

                        if v515 or not v99 then
                            local v517 = v68
                            count += 1
                            local v518 = count
                            local v519 = if v514 == false then nil else v514

                            task.spawn(
                                function()
                                    --[[
                                      line: 290
                                      upvalues:
                                        v519 (copy, index: 1)
                                        weaponIcon (copy, index: 2)
                                        v517 (copy, index: 3)
                                        v518 (copy, index: 4)
                                        count (ref,  index: 5)
                                        data (copy, index: 6)
                                        v101 (ref,  index: 7)
                                        v102 (ref,  index: 8)
                                        v103 (ref,  index: 9)
                                        v104 (ref,  index: 10)
                                        v99 (ref,  index: 11)
                                        rotationY (ref,  index: 12)
                                        v106 (ref,  index: 13)
                                        parent3 (copy, index: 14)
                                        v111 (ref,  index: 15)
                                        ui (copy, index: 16)
                                    ]]
                                    local parent
                                    local v521
                                    local v522

                                    if v519 then
                                        weaponIcon.Preload(v517, v519, 6)
                                    end

                                    if v518 ~= count then
                                        return
                                    end

                                    local v523 = data.Source(v517, v519, false)
                                    if not v523 then
                                        return
                                    end

                                    local v524 = v523:Clone()

                                    if v519 then
                                        data.Apply(v524, v519, false)
                                    end

                                    if v524:IsA("Model") then
                                        parent = v524
                                    else
                                        parent = Instance.new("Model")

                                        for _, child in v524:GetChildren() do
                                            child.Parent = parent
                                        end

                                        v524:Destroy()
                                    end

                                    for _, descendant in parent:GetDescendants() do
                                        if descendant:IsA("BasePart") then
                                            descendant.Anchored = true
                                            local v529 = descendant.Name == "Handle"
                                                and 1 <= descendant.Transparency
                                            if v529 then
                                                descendant.Transparency = 1
                                            end
                                        elseif descendant:IsA("Script")
                                            or descendant:IsA("LocalScript")
                                            or descendant:IsA("Sound")
                                            or descendant:IsA("ParticleEmitter")
                                            or descendant:IsA("Trail")
                                            or descendant:IsA("Beam")
                                        then
                                            descendant:Destroy()
                                        end
                                    end

                                    local parent2 = Instance.new("Model")
                                    local v531 = {}

                                    for _, descendant in parent:GetDescendants() do
                                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                                            table.insert(v531, {descendant, descendant.Parent})
                                            descendant.Parent = parent2
                                        end
                                    end

                                    local boundingBox, vector3 = parent2:GetBoundingBox()

                                    for _, v537 in v531 do
                                        v537[1].Parent = v537[2]
                                    end

                                    parent2:Destroy()
                                    local v538 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                                    local v539 = v538[1]
                                    v521 = v539

                                    for _, v541 in v538 do
                                        local v542 = v541[2]

                                        if v521[2] < v542 then
                                            v521 = v541
                                        end
                                    end

                                    local v543 = v521[1]

                                    if 0.8 < math.abs((v543:Dot(Vector3.new(0, 1, 0)))) then
                                        local v544

                                        for _, v546 in v538 do
                                            if v546 ~= v521 then
                                                if v544 then
                                                    local v547 = v546[2]

                                                    if not (v544[2] < v547) then
                                                        continue
                                                    end
                                                end

                                                v544 = v546
                                            end
                                        end

                                        v543 = v544[1]
                                    end

                                    local vector32 = Vector3.new(v543.X, 0, v543.Z)

                                    if vector32.Magnitude < 0.01 then
                                        vector32 = Vector3.new(1, 0, 0)
                                    end

                                    local unit = vector32.Unit
                                    v101 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                                    v102 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5
                                    local v550 = 0
                                    v522 = v550

                                    for _, v552 in v538 do
                                        v522 += math.abs((v552[1]:Dot(Vector3.new(0, 1, 0)))) * v552[2]
                                    end

                                    v103 = v522 * 0.5
                                    v104 = math.sqrt((math.max(0.01, ((vector3.X * vector3.X) + (vector3.Y * vector3.Y) + (vector3.Z * vector3.Z)) - (v522 * v522)))) * 0.5

                                    if v99 then
                                        v99:Destroy()
                                    end

                                    v99 = parent
                                    rotationY = 0
                                    v106 = 0
                                    parent:PivotTo(v101)
                                    parent.Parent = parent3
                                    v111()
                                    ui.Pop(parent3, 0.9)
                                end
                            )
                        end

                        paintStage()
                        paintCards()
                    end

                    v71()
                    local v553 = v180[v511]
                    if not v553 then
                        return
                    end

                    task.defer(
                        function()
                            --[[
                              line: 934
                              upvalues:
                                parent7 (copy, index: 1)
                                v553 (copy, index: 2)
                            ]]
                            local v554 = false
                            local absolutePosition = parent7.AbsolutePosition
                            local absoluteSize = parent7.AbsoluteSize
                            local absolutePosition2 = v553.button.AbsolutePosition
                            local absoluteSize2 = v553.button.AbsoluteSize
                            local canvasPosition = parent7.CanvasPosition
                            local v560 = absolutePosition2.X - absolutePosition.X

                            if v560 < 0 then
                                v554 = true
                            else
                                local v561 = v560 + absoluteSize2.X

                                if absoluteSize.X < v561 then
                                    v554 = true
                                end
                            end

                            if v554 then
                                parent7.CanvasPosition = Vector2.new(math.max(0, canvasPosition.X + v560 - ((absoluteSize.X - absoluteSize2.X) / 2)), 0)
                            end
                        end
                    )
                end
            end),
            close = (function(a562)
                --[[
                  name: close
                  line: 1010
                  upvalues:
                    v56 (ref,  index: 1)
                    v55 (copy, index: 2)
                    v215 (ref,  index: 3)
                    v39 (copy, index: 4)
                    v26 (copy, index: 5)
                ]]
                local v563 = v56
                v56 = nil

                if v563 then
                    pcall(
                        function()
                            --[[
                              line: 420
                              upvalues:
                                v563 (copy, index: 1)
                            ]]
                            v563:Stop()
                        end
                    )
                end

                v55:SetText("PREVIEW EFFECT")

                if v215 then
                    v215()
                    v215 = nil
                end

                v39:Clear()
                v26:Close(a562)
            end),
            select = (function()
                --[[
                  name: select
                  line: 1019
                  upvalues:
                    v51 (copy, index: 1)
                ]]
                return v51.Instance
            end)
        }
    )

    if runService:IsStudio() and a9.Debug then
        a9.Debug.skinFxPreview = function(a564)
            --[[
              line: 1028
              upvalues:
                v56 (ref,  index: 1)
                v55 (copy, index: 2)
                data (copy, index: 3)
                SkinFx (ref,  index: 4)
                a9 (copy, index: 5)
                v99 (ref,  index: 6)
                startFx (copy, index: 7)
            ]]
            if a564 == false then
                local v565 = v56
                v56 = nil

                if v565 then
                    pcall(
                        function()
                            --[[
                              line: 420
                              upvalues:
                                v565 (copy, index: 1)
                            ]]
                            v565:Stop()
                        end
                    )
                end

                v55:SetText("PREVIEW EFFECT")

                return {playing = false}
            end

            local v566 = data.Get(a564)
            if not v566 then
                return "unknown skin " .. tostring(a564)
            end

            if not SkinFx or not SkinFx.Has(a564) then
                return "no kill effect for " .. tostring(a564)
            end

            a9.MenuManager.Open("Skins", {weapon = v566.weapon, skin = v566.id})

            for _ = 1, 60 do
                if v99 then
                    break
                end

                task.wait(0.05)
            end

            startFx()
            local v568 = {}
            local playing = v56 ~= nil
            v568.playing = playing
            v568.skin = v566.id
            v568.weapon = v566.weapon
            v568.button = v55.Instance.Visible

            return v568
        end

        a9.Debug.skinLocker = function(weapon, skin)
            --[[
              line: 1051
              upvalues:
                a9 (copy, index: 1)
                v180 (copy, index: 2)
                v70 (copy, index: 3)
                v26 (copy, index: 4)
                v68 (ref,  index: 5)
                v69 (ref,  index: 6)
                ui7 (copy, index: 7)
                ui6 (copy, index: 8)
                ui5 (copy, index: 9)
                v52 (ref,  index: 10)
                v51 (copy, index: 11)
            ]]
            local viewports

            if weapon ~= "state" then
                a9.MenuManager.Open("Skins", {weapon = weapon, skin = skin})
            end

            local parts = {}

            for v574 in v180 do
                table.insert(parts, v574)
            end

            table.sort(parts)
            local parts2 = {}

            for _, v577 in v70 do
                local v578 = not v577.id and "default" or v577.id
                table.insert(parts2, v578)
            end

            local v579 = 0
            viewports = v579

            for _, descendant in v26.Root:GetDescendants() do
                if descendant:IsA("ViewportFrame") then
                    viewports += 1
                end
            end

            local v582 = {
                open = v26.Root.Visible,
                weapon = v68 or false,
                selected = v69,
                cards = #v70,
                order = table.concat(parts2, ", "),
                cell = string.format("%dx%d", ui7.CellSize.X.Offset, ui7.CellSize.Y.Offset),
                window = string.format("%dx%d", v26.Holder.Size.X.Offset, v26.Holder.Size.Y.Offset),
                owned = ui6.Text,
                tiles = table.concat(parts, ", "),
                meta = ui5.Text,
                action = v52 .. " [" .. v51.Label.Text .. "]",
                goal = if v52 ~= "equip" and v52 ~= "equipped" then v51.Label.Text else false
            }
            v582.viewports = viewports
            return v582
        end
    end
end

return v7