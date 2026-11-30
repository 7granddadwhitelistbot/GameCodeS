local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
game:GetService("GuiService")
local Ranks = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Ranks"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local v6 = {}
local color3 = Color3.fromRGB(120, 132, 156)

function v6.Init(a8)
    --[[
      name: Init
      line: 29
      upvalues:
        Fx (copy, index: 1)
        color3 (copy, index: 2)
        runService (copy, index: 3)
        userInputService (copy, index: 4)
        SkinArt (copy, index: 5)
        Ranks (copy, index: 6)
    ]]
    local ui = a8.UI
    local theme = a8.Theme
    local weaponInfo = a8.WeaponInfo
    local weaponIcon = a8.WeaponIcon
    local skins = a8.Skins
    local data = skins.Data
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local v18 = ui.Window(
        {
            Name = "SkinLocker",
            Title = "SKINS",
            Subtitle = "Cosmetic only: a skin never changes a weapon's stats",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = udim2FromOffset(1360, 800),
            Parent = a8.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 44
                  upvalues:
                    a8 (copy, index: 1)
                ]]
                a8.MenuManager.Close("Skins")
            end)
        }
    )
    local content = v18.Content
    local flooredValue = 840
    local v21 = 684
    local parent = ui.new("Frame", {Name = "Stage", Position = udim2FromOffset(18, 6), Size = udim2FromOffset(840, v21), BackgroundColor3 = Color3.fromRGB(8, 9, 13), ClipsDescendants = true, (ui.Corner(16)), Parent = content})
    local v23 = ui.Stroke(colors.Stroke, 1.5, 0.85)
    v23.Parent = parent

    local v24 = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 90)
    v24.Parent = parent
    local v25 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = udim2FromOffset(980, 760), Parent = parent})
    local v26 = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.86, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = udim2FromOffset(1100, 1100), Parent = parent})
    local v27 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 0.9, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = udim2FromOffset(900, 900), Parent = parent})
    local v28 = ui.Image(ui.Assets.Fx.Beam, {Name = "Beam", ImageTransparency = 0.86, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1.08, 0), Size = udim2FromOffset(460, 760), Parent = parent})
    local v29 = ui.Image(ui.Assets.Icons.Glow, {Name = "Floor", ImageTransparency = 0.6, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.62), Size = udim2FromOffset(720, 90), Parent = parent})
    local ui2 = ui.new("Frame", {Name = "Sparkles", ZIndex = 4, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), Parent = parent})
    local v31 = Fx.Pool(ui2, 40, 4)
    local parent2 = ui.new("ViewportFrame", {Name = "Model", BackgroundTransparency = 1, LightDirection = Vector3.new(-0.550000011920929, -0.800000011920929, -0.3499999940395355), ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = udim2FromOffset(840, v21 * 0.78), Ambient = Color3.fromRGB(178, 176, 190), LightColor = Color3.fromRGB(255, 250, 240), Parent = parent})
    local currentCamera = Instance.new("Camera")
    currentCamera.FieldOfView = 26
    currentCamera.Parent = parent2
    parent2.CurrentCamera = currentCamera

    for _, rotation in {0, 90} do
        local parent3 = ui.new("Frame", {Name = "Shade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0, ZIndex = 5, (ui.Corner(16)), Parent = parent})
        local uiGradient = Instance.new("UIGradient")
        uiGradient.Rotation = rotation
        uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.22, 1), NumberSequenceKeypoint.new(0.78, 1), NumberSequenceKeypoint.new(1, 0.25)})
        uiGradient.Parent = parent3
    end

    local ui3 = ui.new("TextButton", {Name = "Turn", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 6, Size = UDim2.fromScale(1, 1), Parent = parent})
    local ui4 = ui.new("TextLabel", {Name = "DragHint", Text = "DRAG TO ROTATE", TextSize = 13, ZIndex = 7, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 14), Size = udim2FromOffset(240, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent})
    local parent4 = ui.new("Frame", {Name = "Info", ZIndex = 8, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 30, 1, -26), Size = udim2FromOffset(780, 210), Parent = parent})
    local parent5 = ui.new("Frame", {Name = "PillHolder", ZIndex = 8, Size = udim2FromOffset(400, 28), Parent = parent4})
    local parent6 = ui.new("TextLabel", {Name = "SkinName", AutoLocalize = false, Text = "", TextSize = 68, ZIndex = 8, Position = udim2FromOffset(0, 30), Size = udim2FromOffset(780, 72), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent4})
    ui.TextStroke(colors.Void, 2, 0.4).Parent = parent6
    local ui5 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 18, ZIndex = 8, Position = udim2FromOffset(2, 100), Size = udim2FromOffset(780, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent4})
    local parent7 = ui.new("Frame", {Name = "Action", ZIndex = 8, Position = udim2FromOffset(0, 138), Size = udim2FromOffset(780, 66), Parent = parent4})
    local icon = ui.Icon("check", 22, colors.Text, {LayoutOrder = 0, ZIndex = 10})
    icon.Visible = false
    local v46 = ui.Button({Name = "Equip", Text = "EQUIP", TextSize = 24, Style = "Primary", ZIndex = 9, Size = udim2FromOffset(260, 62), Icon = icon, Parent = parent7})
    local parent8 = ui.new("Frame", {Name = "Goal", Size = udim2FromOffset(520, 62), BackgroundColor3 = Color3.fromRGB(12, 12, 18), BackgroundTransparency = 0.15, Visible = false, ZIndex = 8, (ui.Corner(14)), Parent = parent7})
    local v48 = ui.Stroke(colors.Stroke, 1.5, 0.6)
    v48.Parent = parent8
    ui.Image(ui.Assets.Icons.Lock, {ZIndex = 9, Position = udim2FromOffset(16, 19), Size = udim2FromOffset(22, 22), ImageColor3 = colors.TextDim, Parent = parent8})
    local ui6 = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 17, ZIndex = 9, Position = udim2FromOffset(50, 9), Size = udim2FromOffset(330, 22), FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent8})
    local parent9 = ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(50, 36), Size = udim2FromOffset(280, 12), BackgroundColor3 = Color3.fromRGB(34, 34, 46), ZIndex = 9, (ui.Corner(6)), Parent = parent8})
    local ui7 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 10, (ui.Corner(6)), Parent = parent9})
    local ui8 = ui.new("TextLabel", {Name = "Count", Text = "", TextSize = 18, ZIndex = 9, Position = udim2FromOffset(338, 30), Size = udim2FromOffset(60, 24), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent8})
    local v53 = ui.Button({Name = "Play", Text = "PLAY", TextSize = 18, Style = "Success", ZIndex = 10, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = udim2FromOffset(104, 44), Parent = parent8})
    local parent10 = ui.new("Frame", {Name = "Column", Position = udim2FromOffset(878, 6), Size = udim2FromOffset(464, v21), Parent = content})
    local parent11 = ui.new("Frame", {Name = "Weapon", Size = udim2FromOffset(464, 56), Parent = parent10})
    local v56 = ui.IconButton({Name = "Prev", IconName = "chevLeft", Size = udim2FromOffset(44, 44), Position = udim2FromOffset(0, 6), Parent = parent11})
    local v57 = ui.IconButton({Name = "Next", IconName = "chevRight", Size = udim2FromOffset(44, 44), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 6), Parent = parent11})
    local ui9 = ui.new("TextLabel", {Name = "Name", Text = "", TextSize = 28, ZIndex = 2, Position = udim2FromOffset(54, 4), Size = udim2FromOffset(356, 30), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent11})
    local ui10 = ui.new("TextLabel", {Name = "Owned", Text = "", TextSize = 14, ZIndex = 2, Position = udim2FromOffset(54, 34), Size = udim2FromOffset(356, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = parent11})
    local parent12 = ui.new("ScrollingFrame", {Name = "Cards", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, Position = udim2FromOffset(0, 70), Size = udim2FromOffset(464, v21 - 70), VerticalScrollBarInset = Enum.ScrollBarInset.Always, ScrollBarImageColor3 = colors.TextMuted, CanvasSize = udim2FromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Parent = parent10})
    local ui11 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(212, 270), CellPadding = udim2FromOffset(12, 12), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent12})

    local function layoutCards(a63)
        --[[
          name: layoutCards
          line: 161
        ]]
    end

    ui.Padding(6, 6, 10, 6).Parent = parent12
    local v64 = 270

    local function layout()
        --[[
          name: layout
          line: 169
          upvalues:
            ui (copy, index: 1)
            v18 (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            v21 (ref,  index: 4)
            flooredValue (ref,  index: 5)
            parent (copy, index: 6)
            parent2 (copy, index: 7)
            v28 (copy, index: 8)
            v26 (copy, index: 9)
            v27 (copy, index: 10)
            v25 (copy, index: 11)
            v29 (copy, index: 12)
            parent4 (copy, index: 13)
            parent5 (copy, index: 14)
            parent6 (copy, index: 15)
            ui5 (copy, index: 16)
            parent7 (copy, index: 17)
            v46 (copy, index: 18)
            parent8 (copy, index: 19)
            ui6 (copy, index: 20)
            parent9 (copy, index: 21)
            ui8 (copy, index: 22)
            v53 (copy, index: 23)
            ui4 (copy, index: 24)
            parent10 (copy, index: 25)
            parent11 (copy, index: 26)
            ui9 (copy, index: 27)
            ui10 (copy, index: 28)
            parent12 (copy, index: 29)
            v64 (ref,  index: 30)
            ui11 (copy, index: 31)
        ]]
        local flooredValue2, flooredValue3
        local v68
        local v69
        local v70
        local textSize
        local v72
        local v73
        local v74 = ui.CanvasSize()
        local v75 = ui.TopInset()
        local compact = ui.Compact

        if compact then
            flooredValue2 = math.floor((math.clamp(v74.X - 24, 640, 1360)))
            flooredValue3 = math.floor((math.clamp((v74.Y - v75) - 12, 360, 800)))
        else
            flooredValue2 = math.floor((math.clamp(v74.X - 160, 1100, 1360)))
            flooredValue3 = math.floor((math.clamp((v74.Y - v75) - 40, 640, 800)))
        end

        v18.Holder.Size = udim2FromOffset(flooredValue2, flooredValue3)
        v18.Subtitle.Visible = not compact
        local v77 = flooredValue2 - 44
        local v78 = v77 - 36
        local v79 = flooredValue3 - 80 - 32
        local v80 = compact and 16 or 8
        v21 = v79 - v80
        local v81 = compact and 0.6 or 0.64
        flooredValue = math.floor(v78 * v81)
        parent.Size = udim2FromOffset(flooredValue, v21)
        local flooredValue4 = flooredValue
        local v83 = v21

        if compact then
            v68 = 0.62
        else
            v68 = 0.78
        end

        parent2.Size = udim2FromOffset(flooredValue4, (math.floor(v83 * v68)))
        local udim2FromScale = UDim2.fromScale

        if compact then
            v69 = 0.31
            v69 = udim2FromOffset
        else
            v69 = 0.42
            v69 = udim2FromOffset
        end

        parent2.Position = udim2FromScale(0.5, v69)
        v28.Visible = not compact
        local v85 = math.max(flooredValue, v21) * 1.45
        v26.Size = v69(v85, v85)
        v27.Size = v69(v85 * 0.82, v85 * 0.82)
        v25.Size = v69(flooredValue * 1.2, v21 * 1.05)
        v28.Size = v69(flooredValue * 0.55, v21 * 1.1)
        v29.Size = v69(flooredValue * 0.85, v21 * 0.13)

        if compact then
            v70 = 0.86
        else
            v70 = 1
        end

        parent4.Position = UDim2.new(0, math.floor(v70 * 30), 1, -math.floor(v70 * 24))
        parent4.Size = v69(flooredValue - 40, (math.floor(v70 * 210)))
        parent5.Size = v69(400, (math.floor(v70 * 28)))
        parent6.Position = v69(0, (math.floor(v70 * 30)))
        parent6.Size = v69(flooredValue - 40, (math.floor(v70 * 72)))
        parent6.TextSize = math.floor(v70 * 68)
        ui5.Position = v69(2, (math.floor(v70 * 100)))

        if compact then
            textSize = 15
        else
            textSize = 18
        end

        ui5.TextSize = textSize
        parent7.Position = v69(0, (math.floor(v70 * 138)))
        parent7.Size = v69(flooredValue - 40, (math.floor(v70 * 66)))
        v46.Instance.Size = v69(math.floor(v70 * 260), (math.floor(v70 * 62)))
        local v86 = flooredValue - 60

        if compact then
            v72 = 600
        else
            v72 = 520
        end

        local v87 = math.min(v86, v72)

        if compact then
            v73 = 72
        else
            v73 = 62
        end

        local v88 = compact and 132 or 104
        parent8.Size = udim2FromOffset(v87, v73)
        parent7.Size = udim2FromOffset(flooredValue - 40, v73 + 4)
        ui6.TextSize = compact and 18 or 17
        local v89 = compact and 10 or 9
        ui6.Position = udim2FromOffset(50, v89)
        ui6.Size = udim2FromOffset(((v87 - 50) - v88) - 20, 24)
        local v90 = compact and 44 or 36
        parent9.Position = udim2FromOffset(50, v90)
        parent9.Size = udim2FromOffset((((v87 - 50) - v88) - 20) - 56, 12)
        local v91 = ((((v87 - 50) - v88) - 20) - 56) + 50 + 8
        local v92 = compact and 36 or 30
        ui8.Position = udim2FromOffset(v91, v92)
        ui8.TextSize = compact and 20 or 18
        local instance = v53.Instance
        local v94 = compact and 56 or 44
        instance.Size = udim2FromOffset(v88, v94)
        v53.Label.TextSize = compact and 22 or 18
        ui4.Visible = ui4.Visible and not compact
        local v95 = compact and 14 or 20
        local v96 = flooredValue + 18 + v95
        local v97 = v77 - v96
        parent10.Position = udim2FromOffset(v96, 6)
        parent10.Size = udim2FromOffset(v97, v21)
        parent11.Size = udim2FromOffset(v97, 56)
        ui9.Size = udim2FromOffset(v97 - 108, 30)
        ui9.TextSize = compact and 24 or 28
        ui10.Size = udim2FromOffset(v97 - 108, 18)
        local v98 = compact and 62 or 70
        parent12.Position = udim2FromOffset(0, v98)
        local v99 = v21
        local v100 = compact and 62 or 70
        parent12.Size = udim2FromOffset(v97, v99 - v100)
        v64 = compact and 200 or 270
        ui11.CellSize = udim2FromOffset(math.floor(((v97 - 28) - 12) / 2), v64)
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 245
              upvalues:
                v18 (copy, index: 1)
                layout (copy, index: 2)
            ]]
            if v18.Root.Visible then
                layout()
            end
        end
    )

    local v101 = nil
    local v102 = false
    local v103 = {}

    local function colorOf(a105)
        --[[
          name: colorOf
          line: 257
          upvalues:
            color3 (copy, index: 1)
            data (copy, index: 2)
        ]]
        return if a105 == false then color3 elseif const v106 = data.Get(a105) then data.Rarity(v106.rarity).color else color3
    end

    local function weaponLabel(a108)
        --[[
          name: weaponLabel
          line: 264
          upvalues:
            weaponInfo (copy, index: 1)
        ]]
        local v109 = weaponInfo.Get(a108)
        local stringUpper = string.upper
        local v111 = if v109 and v109.name then v109.name else a108

        return stringUpper(v111)
    end

    local function weaponsWithSkins()
        --[[
          name: weaponsWithSkins
          line: 268
          upvalues:
            weaponInfo (copy, index: 1)
            skins (copy, index: 2)
        ]]
        local v113 = {}

        for _, v115 in weaponInfo.AllItems() do
            if 0 < #skins.Listed(v115.id) then
                table.insert(v113, v115.id)
            end
        end

        return v113
    end

    local v116 = nil
    local count = 0
    local v118 = CFrame.new()
    local v119 = 2
    local rotationY = 0
    local v121 = 0
    local v122 = false
    local x = 0
    local timestamp = -100
    local timestamp2 = os.clock()

    local function frameCamera()
        --[[
          name: frameCamera
          line: 288
          upvalues:
            v119 (ref,  index: 1)
            currentCamera (copy, index: 2)
        ]]
        local v127 = v119 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
        currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v127, Vector3.new(0, 0, 0))
    end

    local function showModel(a129, a130)
        --[[
          name: showModel
          line: 295
          upvalues:
            count (ref,  index: 1)
            weaponIcon (copy, index: 2)
            data (copy, index: 3)
            v118 (ref,  index: 4)
            v119 (ref,  index: 5)
            v116 (ref,  index: 6)
            rotationY (ref,  index: 7)
            v121 (ref,  index: 8)
            parent2 (copy, index: 9)
            currentCamera (copy, index: 10)
            ui (copy, index: 11)
        ]]
        count += 1
        local v131 = count
        local v132 = if a130 == false then nil else a130

        task.spawn(
            function()
                --[[
                  line: 299
                  upvalues:
                    v132 (copy, index: 1)
                    weaponIcon (copy, index: 2)
                    a129 (copy, index: 3)
                    v131 (copy, index: 4)
                    count (ref,  index: 5)
                    data (copy, index: 6)
                    v118 (ref,  index: 7)
                    v119 (ref,  index: 8)
                    v116 (ref,  index: 9)
                    rotationY (ref,  index: 10)
                    v121 (ref,  index: 11)
                    parent2 (copy, index: 12)
                    currentCamera (copy, index: 13)
                    ui (copy, index: 14)
                ]]
                local parent
                local v134

                if v132 then
                    weaponIcon.Preload(a129, v132, 6)
                end

                if v131 ~= count then
                    return
                end

                local v135 = data.Source(a129, v132, false)
                if not v135 then
                    return
                end

                local v136 = v135:Clone()

                if v132 then
                    data.Apply(v136, v132, false)
                end

                if v136:IsA("Model") then
                    parent = v136
                else
                    parent = Instance.new("Model")

                    for _, child in v136:GetChildren() do
                        child.Parent = parent
                    end

                    v136:Destroy()
                end

                for _, descendant in parent:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true
                        local v141 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                        if v141 then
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

                local parent3 = Instance.new("Model")
                local v143 = {}

                for _, descendant in parent:GetDescendants() do
                    if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                        table.insert(v143, {descendant, descendant.Parent})
                        descendant.Parent = parent3
                    end
                end

                local boundingBox, vector3 = parent3:GetBoundingBox()

                for _, v149 in v143 do
                    v149[1].Parent = v149[2]
                end

                parent3:Destroy()
                local v150 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                local v151 = v150[1]
                v134 = v151

                for _, v153 in v150 do
                    local v154 = v153[2]

                    if v134[2] < v154 then
                        v134 = v153
                    end
                end

                local v155 = v134[1]

                if 0.8 < math.abs((v155:Dot(Vector3.new(0, 1, 0)))) then
                    local v156

                    for _, v158 in v150 do
                        if v158 ~= v134 then
                            if v156 then
                                local v159 = v158[2]

                                if not (v156[2] < v159) then
                                    continue
                                end
                            end

                            v156 = v158
                        end
                    end

                    v155 = v156[1]
                end

                local vector32 = Vector3.new(v155.X, 0, v155.Z)

                if vector32.Magnitude < 0.01 then
                    vector32 = Vector3.new(1, 0, 0)
                end

                local unit = vector32.Unit
                v118 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                v119 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                if v116 then
                    v116:Destroy()
                end

                v116 = parent
                rotationY = 0
                v121 = 0
                parent:PivotTo(v118)
                parent.Parent = parent2
                local v162 = v119 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v162, Vector3.new(0, 0, 0))
                ui.Pop(parent2, 0.9)
            end
        )
    end

    local function stepModel(deltaTime: number)
        --[[
          name: stepModel
          line: 390
          upvalues:
            v116 (ref,  index: 1)
            v18 (copy, index: 2)
            timestamp2 (copy, index: 3)
            v122 (ref,  index: 4)
            rotationY (ref,  index: 5)
            v121 (ref,  index: 6)
            timestamp (ref,  index: 7)
            v119 (ref,  index: 8)
            v118 (ref,  index: 9)
            v26 (copy, index: 10)
            v27 (copy, index: 11)
        ]]
        local v165 = v116

        if not v165 or not v18.Root.Visible then
            return
        end

        local elapsedTime = os.clock() - timestamp2

        if not v122 then
            rotationY += (v121 * deltaTime)
            v121 *= math.exp(-deltaTime * 3)
            local v167 = os.clock() - timestamp
            local v168 = math.sin(elapsedTime * 0.55) * 0.4886921905584123 + -0.4188790204786391
            local clampedValue = math.clamp((v167 - 0.8) / 1.5, 0, 1)

            if math.abs(v121) < 0.3 and 0 < clampedValue then
                local v170 = ((v168 - rotationY) + math.pi) % math.tau - math.pi
                rotationY += (v170 * math.min(1, (deltaTime * 2.2) * clampedValue))
            end
        end

        local y = math.sin(elapsedTime * 1.3) * v119 * 0.03
        v165:PivotTo(CFrame.new(0, y, 0) * CFrame.Angles(0, rotationY, 0) * v118)
        v26.Rotation += (deltaTime * 6)
        v27.Rotation -= (deltaTime * 3.5)
    end

    runService.RenderStepped:Connect(stepModel)

    ui3.InputBegan:Connect(
        function(a172)
            --[[
              line: 418
              upvalues:
                v122 (ref,  index: 1)
                x (ref,  index: 2)
                v121 (ref,  index: 3)
                ui4 (copy, index: 4)
            ]]
            if a172.UserInputType == Enum.UserInputType.MouseButton1
                or a172.UserInputType == Enum.UserInputType.Touch
            then
                v122 = true
                x = a172.Position.X
                v121 = 0
                ui4.Visible = false
            end
        end
    )

    userInputService.InputChanged:Connect(
        function(input: InputObject)
            --[[
              line: 426
              upvalues:
                v122 (ref, index: 1)
                x (ref, index: 2)
                rotationY (ref, index: 3)
                v121 (ref, index: 4)
            ]]
            if v122
                and (input.UserInputType == Enum.UserInputType.MouseMovement
                    or input.UserInputType == Enum.UserInputType.Touch)
            then
                local v174 = input.Position.X - x
                x = input.Position.X
                local v175 = math.rad(v174 * 0.45)
                rotationY += v175
                v121 = (v175 / 0.016666666666666666) * 0.6
            end
        end
    )

    userInputService.InputEnded:Connect(
        function(input: InputObject)
            --[[
              line: 435
              upvalues:
                v122 (ref, index: 1)
                timestamp (ref, index: 2)
            ]]
            if v122
                and (input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch)
            then
                v122 = false
                timestamp = os.clock()
            end
        end
    )

    local v177 = nil

    local function paintStage()
        --[[
          name: paintStage
          line: 444
          upvalues:
            v101 (ref,  index: 1)
            v102 (ref,  index: 2)
            color3 (copy, index: 3)
            data (copy, index: 4)
            v24 (copy, index: 5)
            ui (copy, index: 6)
            v25 (copy, index: 7)
            v26 (copy, index: 8)
            v27 (copy, index: 9)
            v28 (copy, index: 10)
            v29 (copy, index: 11)
            v23 (copy, index: 12)
            v177 (ref,  index: 13)
            v31 (copy, index: 14)
            flooredValue (ref,  index: 15)
            v21 (ref,  index: 16)
            parent5 (copy, index: 17)
            SkinArt (copy, index: 18)
            parent6 (copy, index: 19)
            ui5 (copy, index: 20)
            weaponInfo (copy, index: 21)
            skins (copy, index: 22)
            v46 (copy, index: 23)
            parent8 (copy, index: 24)
            icon (copy, index: 25)
            ui6 (copy, index: 26)
            ui8 (copy, index: 27)
            ui7 (copy, index: 28)
            v48 (copy, index: 29)
            v53 (copy, index: 30)
            Ranks (copy, index: 31)
            a8 (copy, index: 32)
        ]]
        local v179
        local v180 = v101
        if not v180 then
            return
        end

        local v181 = v102

        if v181 ~= false then
            v179 = if const v182 = data.Get(v181) then data.Rarity(v182.rarity).color else color3
        else
            v179 = color3
        end

        local v183 = if v102 then data.Get(v102) else nil
        local v184 = if v183 then data.Rarity(v183.rarity) else nil
        v24.Color = ColorSequence.new(v179:Lerp(Color3.fromRGB(8, 9, 13), 0.72), Color3.fromRGB(6, 7, 10))
        ui.Tween(v25, TweenInfo.new(0.4), {ImageColor3 = v179})
        v26.ImageColor3 = v179
        v27.ImageColor3 = v179
        v28.ImageColor3 = v179
        v29.ImageColor3 = v179
        local v185 = not v184 and 0 or v184.rank
        v26.ImageTransparency = not (3 <= v185) and 0.88 or 0.8
        v27.ImageTransparency = not (3 <= v185) and 0.92 or 0.84
        v23.Color = v179
        v23.Transparency = v183 and 0.55 or 0.85

        if v177 then
            v177()
            v177 = nil
        end

        if v183 then
            local v186 = not (3 <= v185) and 6 or 10
            v177 = v31:Emit(v186, {mode = "box", kind = "sparkle", size = 26, speed = 22, grav = -26, drag = 0.4, lifeMin = 1.4, lifeMax = 2.6, box = Vector2.new(flooredValue * 0.7, v21 * 0.55), at = Vector2.new(0, -v21 * 0.08), color = v179, white = v179:Lerp(Color3.new(1, 1, 1), 0.6)})
        end

        for _, child in parent5:GetChildren() do
            child:Destroy()
        end

        if v183 then
            SkinArt.RarityPill(v183.rarity, {Height = 26, TextSize = 14, PadX = 12, Parent = parent5})
        else
            ui.Pill("STANDARD", color3, {Height = 26, TextSize = 14, PadX = 12, Transparency = 0, Parent = parent5})
        end

        parent6.Text = not v183 and "DEFAULT" or string.upper(v183.name)
        local v189 = weaponInfo.Get(v180)
        local stringUpper = string.upper
        local v191 = if v189 and v189.name then v189.name else v180
        ui5.Text = stringUpper(v191) .. "  SKIN"
        local visible = v102 == false or skins.Owns(v102)
        local v193 = skins.Equipped(v180)
        local visible2 = not (v102 ~= false or v193 ~= nil) or v102 ~= false and v102 == v193
        v46.Instance.Visible = visible
        parent8.Visible = not visible

        if visible then
            local text = visible2 and "EQUIPPED" or "EQUIP"
            v46:SetText(text)
            local style = visible2 and "Dark" or "Primary"
            v46:SetStyle(style)
            icon.Visible = visible2

            return
        end

        if v183 and data.ChallengeFor(v183.id) then
            local v197 = data.ChallengeFor(v183.id)
            local v198 = skins.ChallengeValue(v197.id)
            ui6.Text = string.format(v197.title, v197.goal)
            ui8.Text = string.format("%d/%d", v198, v197.goal)
            ui7.BackgroundColor3 = v179
            ui.Tween(ui7, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.fromScale(v198 / v197.goal, 1)})
            v48.Color = v179
            v53.Instance.Visible = true

            return
        end

        if not v183 or v183.reward ~= "rank" or not v183.rank then
            ui6.Text = "NOT AVAILABLE YET"
            ui8.Text = ""
            ui7.Size = UDim2.fromScale(0, 1)
            v53.Instance.Visible = false

            return
        end

        local trophies = Ranks.Get(v183.rank).trophies
        local v200 = a8.State.Profile or {}
        local number = tonumber(v200.trophies)
        if not number then
            number = tonumber(a8.State.Get("Trophies"))
            number = number or 0
        end

        local v202 = math.max(0, (math.floor(number)))
        ui6.Text = string.format("REACH %s RANK", string.upper(Ranks.Get(v183.rank).name))
        ui8.Text = string.format("%s/%s", ui.FormatNumber((math.min(v202, trophies))), ui.FormatNumber(trophies))
        ui7.BackgroundColor3 = v179
        ui.Tween(ui7, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.fromScale(math.clamp(v202 / math.max(1, trophies), 0, 1), 1)})
        v48.Color = v179
        v53.Instance.Visible = true
    end

    local function paintCards()
        --[[
          name: paintCards
          line: 530
          upvalues:
            v101 (ref,  index: 1)
            skins (copy, index: 2)
            v103 (copy, index: 3)
            v102 (ref,  index: 4)
            weaponIcon (copy, index: 5)
            ui (copy, index: 6)
            theme (copy, index: 7)
            ui10 (copy, index: 8)
        ]]
        local v204 = v101
        if not v204 then
            return
        end

        local v205 = skins.Equipped(v204)
        local count = 0
        local count2 = 0

        for _, v209 in v103 do
            local v210 = v209.id == false or skins.Owns(v209.id)
            count2 += 1

            if v210 then
                count += 1
            end

            local visible = not (v209.id ~= false or v205 ~= nil) or v209.id ~= false and v209.id == v205
            local v212 = v209.id == v102
            v209.check.Visible = visible
            v209.lock.Visible = not v210
            weaponIcon.SetDim(v209.icon, not v210)
            v209.stroke.Color = v209.color
            v209.stroke.Thickness = v212 and 3 or 1.5
            v209.stroke.Transparency = v212 and 0 or v210 and 0.6 or 0.8
            v209.glow.ImageTransparency = v212 and 0.35 or 0.62
            ui.Tween(v209.scale, theme.Tween.PopSmall, {Scale = v209.rest()})
        end

        ui10.Text = string.format("%d / %d OWNED", count, count2)
    end

    local function select(a214, a215)
        --[[
          name: select
          line: 558
          upvalues:
            v101 (ref,  index: 1)
            v102 (ref,  index: 2)
            v116 (ref,  index: 3)
            count (ref,  index: 4)
            weaponIcon (copy, index: 5)
            data (copy, index: 6)
            v118 (ref,  index: 7)
            v119 (ref,  index: 8)
            rotationY (ref,  index: 9)
            v121 (ref,  index: 10)
            parent2 (copy, index: 11)
            currentCamera (copy, index: 12)
            ui (copy, index: 13)
            paintStage (copy, index: 14)
            paintCards (copy, index: 15)
            a8 (copy, index: 16)
        ]]
        if not v101 then
            return
        end

        local v216 = a214 ~= v102
        v102 = a214

        if v216 or not v116 then
            local v217 = v101
            count += 1
            local v218 = count
            local v219 = if a214 == false then nil else a214

            task.spawn(
                function()
                    --[[
                      line: 299
                      upvalues:
                        v219 (copy, index: 1)
                        weaponIcon (copy, index: 2)
                        v217 (copy, index: 3)
                        v218 (copy, index: 4)
                        count (ref,  index: 5)
                        data (copy, index: 6)
                        v118 (ref,  index: 7)
                        v119 (ref,  index: 8)
                        v116 (ref,  index: 9)
                        rotationY (ref,  index: 10)
                        v121 (ref,  index: 11)
                        parent2 (copy, index: 12)
                        currentCamera (copy, index: 13)
                        ui (copy, index: 14)
                    ]]
                    local parent
                    local v221

                    if v219 then
                        weaponIcon.Preload(v217, v219, 6)
                    end

                    if v218 ~= count then
                        return
                    end

                    local v222 = data.Source(v217, v219, false)
                    if not v222 then
                        return
                    end

                    local v223 = v222:Clone()

                    if v219 then
                        data.Apply(v223, v219, false)
                    end

                    if v223:IsA("Model") then
                        parent = v223
                    else
                        parent = Instance.new("Model")

                        for _, child in v223:GetChildren() do
                            child.Parent = parent
                        end

                        v223:Destroy()
                    end

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true
                            local v228 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                            if v228 then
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

                    local parent3 = Instance.new("Model")
                    local v230 = {}

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            table.insert(v230, {descendant, descendant.Parent})
                            descendant.Parent = parent3
                        end
                    end

                    local boundingBox, vector3 = parent3:GetBoundingBox()

                    for _, v236 in v230 do
                        v236[1].Parent = v236[2]
                    end

                    parent3:Destroy()
                    local v237 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                    local v238 = v237[1]
                    v221 = v238

                    for _, v240 in v237 do
                        local v241 = v240[2]

                        if v221[2] < v241 then
                            v221 = v240
                        end
                    end

                    local v242 = v221[1]

                    if 0.8 < math.abs((v242:Dot(Vector3.new(0, 1, 0)))) then
                        local v243

                        for _, v245 in v237 do
                            if v245 ~= v221 then
                                if v243 then
                                    local v246 = v245[2]

                                    if not (v243[2] < v246) then
                                        continue
                                    end
                                end

                                v243 = v245
                            end
                        end

                        v242 = v243[1]
                    end

                    local vector32 = Vector3.new(v242.X, 0, v242.Z)

                    if vector32.Magnitude < 0.01 then
                        vector32 = Vector3.new(1, 0, 0)
                    end

                    local unit = vector32.Unit
                    v118 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                    v119 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                    if v116 then
                        v116:Destroy()
                    end

                    v116 = parent
                    rotationY = 0
                    v121 = 0
                    parent:PivotTo(v118)
                    parent.Parent = parent2
                    local v249 = v119 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                    currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v249, Vector3.new(0, 0, 0))
                    ui.Pop(parent2, 0.9)
                end
            )
        end

        paintStage()
        paintCards()

        if not a215 and v216 then
            a8.Sounds.Play("Click")
        end
    end

    local function makeCard(id, layoutOrder)
        --[[
          name: makeCard
          line: 574
          upvalues:
            data (copy, index: 1)
            color3 (copy, index: 2)
            ui (copy, index: 3)
            parent12 (copy, index: 4)
            weaponIcon (copy, index: 5)
            v101 (ref,  index: 6)
            fonts (copy, index: 7)
            colors (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            SkinArt (copy, index: 10)
            theme (copy, index: 11)
            v102 (ref,  index: 12)
            a8 (copy, index: 13)
            v116 (ref,  index: 14)
            count (ref,  index: 15)
            v118 (ref,  index: 16)
            v119 (ref,  index: 17)
            rotationY (ref,  index: 18)
            v121 (ref,  index: 19)
            parent2 (copy, index: 20)
            currentCamera (copy, index: 21)
            paintStage (copy, index: 22)
            paintCards (copy, index: 23)
        ]]
        local v253
        local v254
        local v255 = if id then data.Get(id) else nil

        if id ~= false then
            v253 = if const v256 = data.Get(id) then data.Rarity(v256.rarity).color else color3
        else
            v253 = color3
        end

        local ui2 = ui.new("TextButton", {Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Name = id
            or "default", LayoutOrder = layoutOrder, Parent = parent12})
        local ui3 = ui.new("Frame", {Name = "Body", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = ui2})
        local ui4 = ui.new("Frame", {Name = "Inner", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 1, -10), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(14)), Parent = ui3})
        local scale = ui.GetScaleObj(ui3, "Sel")
        local grad = ui.Gradient(v253:Lerp(Color3.fromRGB(14, 15, 20), 0.55), Color3.fromRGB(14, 15, 20), 90)
        grad.Parent = ui4
        local parent = ui.new("Frame", {Name = "Ring", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 1, -10), BackgroundTransparency = 1, ZIndex = 3, (ui.Corner(14)), Parent = ui3})
        local stroke = ui.Stroke(v253, 1.5, 0.6)
        stroke.Parent = parent
        local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.62, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromScale(0.98, 0.72), ImageColor3 = v253, Parent = ui4})
        local icon = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 30), Size = UDim2.new(1, -8, 1, -100), Parent = ui4})
        weaponIcon.Set(icon, v101, {outline = false, glow = false, skin = id or nil})
        local newUi = ui.new
        local v267 = {Name = "SkinName", AutoLocalize = false, TextSize = 19, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -36), Size = UDim2.new(1, -28, 0, 24)}

        if v255 then
            v254 = string.upper(v255.name)
            v254 = udim2FromOffset
        else
            v254 = "DEFAULT"
            v254 = udim2FromOffset
        end

        v267.Text = v254
        v267.FontFace = fonts.Display
        v267.TextColor3 = colors.Text
        v267.TextXAlignment = Enum.TextXAlignment.Left
        v267.TextTruncate = Enum.TextTruncate.AtEnd
        v267.Parent = ui4
        local name = newUi("TextLabel", v267)
        local parent3 = ui.new("Frame", {Name = "Strip", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = v253, (ui.Corner(14)), Parent = ui4})
        ui.new("Frame", {Name = "Cap", BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 14), BackgroundColor3 = v253, Parent = parent3})
        local newUi2 = ui.new
        local v271 = {Name = "Rarity", ZIndex = 2, TextSize = 13, Position = v254(14, 0), Size = UDim2.new(1, -28, 1, 0), Text = if v255 then data.Rarity(v255.rarity).name else "STANDARD"}
        v271.FontFace = fonts.Heavy
        v271.TextColor3 = SkinArt.TextOn(v253)
        v271.TextXAlignment = Enum.TextXAlignment.Left
        v271.Parent = parent3
        local tag = newUi2("TextLabel", v271)
        local ui5 = ui.new("Frame", {Name = "Lock", Position = v254(10, 10), Size = v254(30, 30), BackgroundColor3 = Color3.fromRGB(10, 10, 14), BackgroundTransparency = 0.25, (ui.Corner(theme.Radius.Pill)), Parent = ui4})
        ui.Image(ui.Assets.Icons.Lock, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(16, 16), ImageColor3 = colors.TextDim, Parent = ui5})
        local ui6 = ui.new("Frame", {Name = "Equipped", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = v254(30, 30), BackgroundColor3 = colors.Success, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = ui4})
        ui.Icon("check", 16, colors.TextDark, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui6})
        local v275 = {hover = false, id = id, button = ui2, inner = ui4, scale = scale, stroke = stroke, grad = grad, glow = glow, icon = icon, lock = ui5, check = ui6, name = name, tag = tag, color = v253, body = ui3}

        function v275.rest()
            --[[
              name: rest
              line: 605
              upvalues:
                v275 (copy, index: 1)
                v102 (ref,  index: 2)
            ]]
            if v275.hover then
                return 1.04
            end

            if v275.id == v102 then
                return 1.025
            end

            return 1
        end

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 609
                  upvalues:
                    ui (copy, index: 1)
                    v275 (copy, index: 2)
                    a8 (copy, index: 3)
                    scale (copy, index: 4)
                    theme (copy, index: 5)
                    v102 (ref,  index: 6)
                    glow (copy, index: 7)
                    icon (copy, index: 8)
                ]]
                if ui.Touch then
                    return
                end

                v275.hover = true
                a8.Sounds.Play("Hover")
                local tween = ui.Tween
                local popSmall = theme.Tween.PopSmall
                local v278 = {}
                v278.Scale = v275.hover and 1.04 or v275.id ~= v102 and 1 or 1.025
                tween(scale, popSmall, v278)
                local v279 = {ImageTransparency = 0.3}
                ui.Tween(glow, TweenInfo.new(0.15), v279)
                ui.Tween(icon, TweenInfo.new(0.25, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, 0, 0, 24)})
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 619
                  upvalues:
                    v275 (copy, index: 1)
                    ui (copy, index: 2)
                    scale (copy, index: 3)
                    theme (copy, index: 4)
                    v102 (ref,  index: 5)
                    glow (copy, index: 6)
                    icon (copy, index: 7)
                ]]
                local imageTransparency
                v275.hover = false
                local tween = ui.Tween
                local fast = theme.Tween.Fast
                local v283 = {}
                local scale2 = v275.hover and 1.04 or v275.id ~= v102 and 1 or 1.025
                v283.Scale = scale2
                tween(scale, fast, v283)
                local tween2 = ui.Tween
                local tweenInfo = TweenInfo.new(0.2)
                local v287 = {}

                if v275.id ~= v102 then
                    imageTransparency = 0.62
                else
                    imageTransparency = 0.35
                end

                v287.ImageTransparency = imageTransparency
                tween2(glow, tweenInfo, v287)
                ui.Tween(icon, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {Position = UDim2.new(0.5, 0, 0, 30)})
            end
        )

        ui2.MouseButton1Down:Connect(
            function()
                --[[
                  line: 625
                  upvalues:
                    ui (copy, index: 1)
                    scale (copy, index: 2)
                    theme (copy, index: 3)
                ]]
                ui.Tween(scale, theme.Tween.Instant, {Scale = 0.96})
            end
        )

        ui2.MouseButton1Up:Connect(
            function()
                --[[
                  line: 628
                  upvalues:
                    ui (copy, index: 1)
                    scale (copy, index: 2)
                    theme (copy, index: 3)
                    v275 (copy, index: 4)
                    v102 (ref,  index: 5)
                ]]
                local tween = ui.Tween
                local popSmall = theme.Tween.PopSmall
                local v290 = {}
                v290.Scale = v275.hover and 1.04 or v275.id ~= v102 and 1 or 1.025
                tween(scale, popSmall, v290)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 631
                  upvalues:
                    id (copy, index: 1)
                    v101 (ref,  index: 2)
                    v102 (ref,  index: 3)
                    v116 (ref,  index: 4)
                    count (ref,  index: 5)
                    weaponIcon (copy, index: 6)
                    data (copy, index: 7)
                    v118 (ref,  index: 8)
                    v119 (ref,  index: 9)
                    rotationY (ref,  index: 10)
                    v121 (ref,  index: 11)
                    parent2 (copy, index: 12)
                    currentCamera (copy, index: 13)
                    ui (copy, index: 14)
                    paintStage (copy, index: 15)
                    paintCards (copy, index: 16)
                    a8 (copy, index: 17)
                ]]
                local id2 = id

                if not v101 then
                    return
                end

                local v292 = id2 ~= v102
                v102 = id2

                if v292 or not v116 then
                    local v293 = v101
                    count += 1
                    local v294 = count
                    local v295 = if id2 == false then nil else id2

                    task.spawn(
                        function()
                            --[[
                              line: 299
                              upvalues:
                                v295 (copy, index: 1)
                                weaponIcon (copy, index: 2)
                                v293 (copy, index: 3)
                                v294 (copy, index: 4)
                                count (ref,  index: 5)
                                data (copy, index: 6)
                                v118 (ref,  index: 7)
                                v119 (ref,  index: 8)
                                v116 (ref,  index: 9)
                                rotationY (ref,  index: 10)
                                v121 (ref,  index: 11)
                                parent2 (copy, index: 12)
                                currentCamera (copy, index: 13)
                                ui (copy, index: 14)
                            ]]
                            local parent
                            local v297

                            if v295 then
                                weaponIcon.Preload(v293, v295, 6)
                            end

                            if v294 ~= count then
                                return
                            end

                            local v298 = data.Source(v293, v295, false)
                            if not v298 then
                                return
                            end

                            local v299 = v298:Clone()

                            if v295 then
                                data.Apply(v299, v295, false)
                            end

                            if v299:IsA("Model") then
                                parent = v299
                            else
                                parent = Instance.new("Model")

                                for _, child in v299:GetChildren() do
                                    child.Parent = parent
                                end

                                v299:Destroy()
                            end

                            for _, descendant in parent:GetDescendants() do
                                if descendant:IsA("BasePart") then
                                    descendant.Anchored = true
                                    local v304 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                                    if v304 then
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

                            local parent3 = Instance.new("Model")
                            local v306 = {}

                            for _, descendant in parent:GetDescendants() do
                                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                                    table.insert(v306, {descendant, descendant.Parent})
                                    descendant.Parent = parent3
                                end
                            end

                            local boundingBox, vector3 = parent3:GetBoundingBox()

                            for _, v312 in v306 do
                                v312[1].Parent = v312[2]
                            end

                            parent3:Destroy()
                            local v313 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                            local v314 = v313[1]
                            v297 = v314

                            for _, v316 in v313 do
                                local v317 = v316[2]

                                if v297[2] < v317 then
                                    v297 = v316
                                end
                            end

                            local v318 = v297[1]

                            if 0.8 < math.abs((v318:Dot(Vector3.new(0, 1, 0)))) then
                                local v319

                                for _, v321 in v313 do
                                    if v321 ~= v297 then
                                        if v319 then
                                            local v322 = v321[2]

                                            if not (v319[2] < v322) then
                                                continue
                                            end
                                        end

                                        v319 = v321
                                    end
                                end

                                v318 = v319[1]
                            end

                            local vector32 = Vector3.new(v318.X, 0, v318.Z)

                            if vector32.Magnitude < 0.01 then
                                vector32 = Vector3.new(1, 0, 0)
                            end

                            local unit = vector32.Unit
                            v118 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                            v119 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                            if v116 then
                                v116:Destroy()
                            end

                            v116 = parent
                            rotationY = 0
                            v121 = 0
                            parent:PivotTo(v118)
                            parent.Parent = parent2
                            local v325 = v119 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                            currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v325, Vector3.new(0, 0, 0))
                            ui.Pop(parent2, 0.9)
                        end
                    )
                end

                paintStage()
                paintCards()

                if v292 then
                    a8.Sounds.Play("Click")
                end
            end
        )

        return v275
    end

    local function buildCards()
        --[[
          name: buildCards
          line: 637
          upvalues:
            v103 (copy, index: 1)
            v101 (ref,  index: 2)
            makeCard (copy, index: 3)
            skins (copy, index: 4)
            ui (copy, index: 5)
            ui9 (copy, index: 6)
            weaponInfo (copy, index: 7)
            weaponsWithSkins (copy, index: 8)
            v56 (copy, index: 9)
            v57 (copy, index: 10)
        ]]
        for _, v328 in v103 do
            v328.button:Destroy()
        end

        table.clear(v103)
        local v329 = v101
        table.insert(v103, (makeCard(false, 0)))

        for layoutOrder, v331 in skins.Listed(v329) do
            table.insert(v103, (makeCard(v331.id, layoutOrder)))
        end

        local _ = #v103

        for v333, v334 in v103 do
            local body = v334.body
            body.Position = UDim2.new(0.5, 0, 0.5, 18)
            v334.scale.Scale = 0.94
            local v336 = math.min((v333 - 1) * 0.05, 0.3)
            ui.Tween(body, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, v336), {Position = UDim2.fromScale(0.5, 0.5)})
            ui.Tween(v334.scale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v336), {Scale = v334.rest()})
        end

        local v337 = weaponInfo.Get(v329)
        local stringUpper = string.upper
        local v339 = if v337 and v337.name then v337.name else v329
        ui9.Text = stringUpper(v339)
        local v340 = weaponsWithSkins()
        v56.Visible = 1 < #v340
        v57.Visible = 1 < #v340
    end

    local function setWeapon(a342, a343)
        --[[
          name: setWeapon
          line: 662
          upvalues:
            v101 (ref,  index: 1)
            buildCards (copy, index: 2)
            skins (copy, index: 3)
            v102 (ref,  index: 4)
            v116 (ref,  index: 5)
            count (ref,  index: 6)
            weaponIcon (copy, index: 7)
            data (copy, index: 8)
            v118 (ref,  index: 9)
            v119 (ref,  index: 10)
            rotationY (ref,  index: 11)
            v121 (ref,  index: 12)
            parent2 (copy, index: 13)
            currentCamera (copy, index: 14)
            ui (copy, index: 15)
            paintStage (copy, index: 16)
            paintCards (copy, index: 17)
        ]]
        v101 = a342
        buildCards()
        local v344 = if a343 ~= nil then a343 else skins.Equipped(a342) or false
        v102 = not v344

        if not v101 then
            return
        end

        local v345 = v344 ~= v102
        v102 = v344

        if v345 or not v116 then
            local v346 = v101
            count += 1
            local v347 = count
            local v348 = if v344 == false then nil else v344

            task.spawn(
                function()
                    --[[
                      line: 299
                      upvalues:
                        v348 (copy, index: 1)
                        weaponIcon (copy, index: 2)
                        v346 (copy, index: 3)
                        v347 (copy, index: 4)
                        count (ref,  index: 5)
                        data (copy, index: 6)
                        v118 (ref,  index: 7)
                        v119 (ref,  index: 8)
                        v116 (ref,  index: 9)
                        rotationY (ref,  index: 10)
                        v121 (ref,  index: 11)
                        parent2 (copy, index: 12)
                        currentCamera (copy, index: 13)
                        ui (copy, index: 14)
                    ]]
                    local parent
                    local v350

                    if v348 then
                        weaponIcon.Preload(v346, v348, 6)
                    end

                    if v347 ~= count then
                        return
                    end

                    local v351 = data.Source(v346, v348, false)
                    if not v351 then
                        return
                    end

                    local v352 = v351:Clone()

                    if v348 then
                        data.Apply(v352, v348, false)
                    end

                    if v352:IsA("Model") then
                        parent = v352
                    else
                        parent = Instance.new("Model")

                        for _, child in v352:GetChildren() do
                            child.Parent = parent
                        end

                        v352:Destroy()
                    end

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true
                            local v357 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                            if v357 then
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

                    local parent3 = Instance.new("Model")
                    local v359 = {}

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            table.insert(v359, {descendant, descendant.Parent})
                            descendant.Parent = parent3
                        end
                    end

                    local boundingBox, vector3 = parent3:GetBoundingBox()

                    for _, v365 in v359 do
                        v365[1].Parent = v365[2]
                    end

                    parent3:Destroy()
                    local v366 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                    local v367 = v366[1]
                    v350 = v367

                    for _, v369 in v366 do
                        local v370 = v369[2]

                        if v350[2] < v370 then
                            v350 = v369
                        end
                    end

                    local v371 = v350[1]

                    if 0.8 < math.abs((v371:Dot(Vector3.new(0, 1, 0)))) then
                        local v372

                        for _, v374 in v366 do
                            if v374 ~= v350 then
                                if v372 then
                                    local v375 = v374[2]

                                    if not (v372[2] < v375) then
                                        continue
                                    end
                                end

                                v372 = v374
                            end
                        end

                        v371 = v372[1]
                    end

                    local vector32 = Vector3.new(v371.X, 0, v371.Z)

                    if vector32.Magnitude < 0.01 then
                        vector32 = Vector3.new(1, 0, 0)
                    end

                    local unit = vector32.Unit
                    v118 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                    v119 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                    if v116 then
                        v116:Destroy()
                    end

                    v116 = parent
                    rotationY = 0
                    v121 = 0
                    parent:PivotTo(v118)
                    parent.Parent = parent2
                    local v378 = v119 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                    currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v378, Vector3.new(0, 0, 0))
                    ui.Pop(parent2, 0.9)
                end
            )
        end

        paintStage()
        paintCards()
    end

    local function cycle(a380: number)
        --[[
          name: cycle
          line: 670
          upvalues:
            weaponsWithSkins (copy, index: 1)
            v101 (ref,  index: 2)
            a8 (copy, index: 3)
            buildCards (copy, index: 4)
            skins (copy, index: 5)
            v102 (ref,  index: 6)
            v116 (ref,  index: 7)
            count (ref,  index: 8)
            weaponIcon (copy, index: 9)
            data (copy, index: 10)
            v118 (ref,  index: 11)
            v119 (ref,  index: 12)
            rotationY (ref,  index: 13)
            v121 (ref,  index: 14)
            parent2 (copy, index: 15)
            currentCamera (copy, index: 16)
            ui (copy, index: 17)
            paintStage (copy, index: 18)
            paintCards (copy, index: 19)
        ]]
        local v381 = weaponsWithSkins()

        if #v381 < 2 or not v101 then
            return
        end

        local v382 = (((table.find(v381, v101) or 1) - 1) + a380) % #v381 + 1
        a8.Sounds.Play("Click")
        local v383 = v381[v382]
        v101 = v383
        buildCards()
        local v384 = skins.Equipped(v383) or false
        v102 = not v384

        if not v101 then
            return
        end

        local v385 = v384 ~= v102
        v102 = v384

        if v385 or not v116 then
            local v386 = v101
            count += 1
            local v387 = count
            local v388 = if v384 == false then nil else v384

            task.spawn(
                function()
                    --[[
                      line: 299
                      upvalues:
                        v388 (copy, index: 1)
                        weaponIcon (copy, index: 2)
                        v386 (copy, index: 3)
                        v387 (copy, index: 4)
                        count (ref,  index: 5)
                        data (copy, index: 6)
                        v118 (ref,  index: 7)
                        v119 (ref,  index: 8)
                        v116 (ref,  index: 9)
                        rotationY (ref,  index: 10)
                        v121 (ref,  index: 11)
                        parent2 (copy, index: 12)
                        currentCamera (copy, index: 13)
                        ui (copy, index: 14)
                    ]]
                    local parent
                    local v390

                    if v388 then
                        weaponIcon.Preload(v386, v388, 6)
                    end

                    if v387 ~= count then
                        return
                    end

                    local v391 = data.Source(v386, v388, false)
                    if not v391 then
                        return
                    end

                    local v392 = v391:Clone()

                    if v388 then
                        data.Apply(v392, v388, false)
                    end

                    if v392:IsA("Model") then
                        parent = v392
                    else
                        parent = Instance.new("Model")

                        for _, child in v392:GetChildren() do
                            child.Parent = parent
                        end

                        v392:Destroy()
                    end

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true
                            local v397 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                            if v397 then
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

                    local parent3 = Instance.new("Model")
                    local v399 = {}

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            table.insert(v399, {descendant, descendant.Parent})
                            descendant.Parent = parent3
                        end
                    end

                    local boundingBox, vector3 = parent3:GetBoundingBox()

                    for _, v405 in v399 do
                        v405[1].Parent = v405[2]
                    end

                    parent3:Destroy()
                    local v406 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                    local v407 = v406[1]
                    v390 = v407

                    for _, v409 in v406 do
                        local v410 = v409[2]

                        if v390[2] < v410 then
                            v390 = v409
                        end
                    end

                    local v411 = v390[1]

                    if 0.8 < math.abs((v411:Dot(Vector3.new(0, 1, 0)))) then
                        local v412

                        for _, v414 in v406 do
                            if v414 ~= v390 then
                                if v412 then
                                    local v415 = v414[2]

                                    if not (v412[2] < v415) then
                                        continue
                                    end
                                end

                                v412 = v414
                            end
                        end

                        v411 = v412[1]
                    end

                    local vector32 = Vector3.new(v411.X, 0, v411.Z)

                    if vector32.Magnitude < 0.01 then
                        vector32 = Vector3.new(1, 0, 0)
                    end

                    local unit = vector32.Unit
                    v118 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                    v119 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                    if v116 then
                        v116:Destroy()
                    end

                    v116 = parent
                    rotationY = 0
                    v121 = 0
                    parent:PivotTo(v118)
                    parent.Parent = parent2
                    local v418 = v119 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                    currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v418, Vector3.new(0, 0, 0))
                    ui.Pop(parent2, 0.9)
                end
            )
        end

        paintStage()
        paintCards()
    end

    v56.Activated:Connect(
        function()
            --[[
              line: 680
              upvalues:
                cycle (copy, index: 1)
            ]]
            cycle(-1)
        end
    )
    v57.Activated:Connect(
        function()
            --[[
              line: 683
              upvalues:
                cycle (copy, index: 1)
            ]]
            cycle(1)
        end
    )

    v46.Instance.Activated:Connect(
        function()
            --[[
              line: 687
              upvalues:
                v101 (ref,  index: 1)
                skins (copy, index: 2)
                v102 (ref,  index: 3)
                a8 (copy, index: 4)
                paintStage (copy, index: 5)
                paintCards (copy, index: 6)
                ui (copy, index: 7)
                v46 (copy, index: 8)
                v31 (copy, index: 9)
                color3 (copy, index: 10)
                data (copy, index: 11)
            ]]
            local v419 = v101
            if not v419 then
                return
            end

            local v420 = skins.Equipped(v419)
            local v421 = v102

            if v421 == false and v420 == nil or v421 == v420 then
                return
            end

            local v422
            local v423
            a8.Sounds.Play("Click")

            task.spawn(
                function()
                    --[[
                      line: 698
                      upvalues:
                        skins (copy, index: 1)
                        v419 (copy, index: 2)
                        v421 (copy, index: 3)
                        a8 (copy, index: 4)
                    ]]
                    local v424, v425 = skins.Equip(v419, v421)

                    if not v424 and v425 then
                        a8.Toast(tostring(v425), "error")
                    end
                end
            )

            paintStage()
            paintCards()
            ui.Bump(v46.Instance, 0.08)
            local v426 = {mode = "point", kind = "sparkle", size = 22, speed = 260, grav = 60, at = Vector2.new(0, 0)}

            if v421 ~= false then
                v422 = if const v427 = data.Get(v421) then data.Rarity(v427.rarity).color else color3
            else
                v422 = color3
            end

            v426.color = v422

            if v421 ~= false then
                v423 = if const v428 = data.Get(v421) then data.Rarity(v428.rarity).color else color3
            else
                v423 = color3
            end

            v426.white = v423:Lerp(Color3.new(1, 1, 1), 0.6)
            v31:Burst(18, v426)
        end
    )

    v53.Instance.Activated:Connect(
        function()
            --[[
              line: 709
              upvalues:
                a8 (copy, index: 1)
            ]]
            a8.MenuManager.Close("Skins")
            task.delay(
                0.1,
                function()
                    --[[
                      line: 711
                      upvalues:
                        a8 (copy, index: 1)
                    ]]
                    a8.MenuManager.Open("Mode")
                end
            )
        end
    )

    skins.Changed:Connect(
        function()
            --[[
              line: 716
              upvalues:
                v18 (copy, index: 1)
                v101 (ref,  index: 2)
                paintStage (copy, index: 3)
                paintCards (copy, index: 4)
            ]]
            if v18.Root.Visible and v101 then
                paintStage()
                paintCards()
            end
        end
    )

    a8.MenuManager.Register(
        "Skins",
        {
            open = (function(a429)
                --[[
                  name: open
                  line: 724
                  upvalues:
                    weaponsWithSkins (copy, index: 1)
                    layout (copy, index: 2)
                    v18 (copy, index: 3)
                    v101 (ref,  index: 4)
                    buildCards (copy, index: 5)
                    skins (copy, index: 6)
                    v102 (ref,  index: 7)
                    v116 (ref,  index: 8)
                    count (ref,  index: 9)
                    weaponIcon (copy, index: 10)
                    data (copy, index: 11)
                    v118 (ref,  index: 12)
                    v119 (ref,  index: 13)
                    rotationY (ref,  index: 14)
                    v121 (ref,  index: 15)
                    parent2 (copy, index: 16)
                    currentCamera (copy, index: 17)
                    ui (copy, index: 18)
                    paintStage (copy, index: 19)
                    paintCards (copy, index: 20)
                    ui4 (copy, index: 21)
                ]]
                local v430 = type(a429) == "table" and type(a429.weapon) == "string" and a429.weapon or nil
                v430 = v430 or weaponsWithSkins()[1]
                layout()
                v18:Open()

                if v430 then
                    local skin

                    skin = if type(a429) ~= "table" or type(a429.skin) ~= "string" and a429.skin ~= false then nil elseif const skin2 = a429.skin then skin2 else nil

                    v101 = v430
                    buildCards()
                    local v433 = if skin ~= nil then skin else skins.Equipped(v430) or false
                    v102 = not v433

                    if v101 then
                        local v434 = v433 ~= v102
                        v102 = v433

                        if v434 or not v116 then
                            local v435 = v101
                            count += 1
                            local v436 = count
                            local v437 = if v433 == false then nil else v433

                            task.spawn(
                                function()
                                    --[[
                                      line: 299
                                      upvalues:
                                        v437 (copy, index: 1)
                                        weaponIcon (copy, index: 2)
                                        v435 (copy, index: 3)
                                        v436 (copy, index: 4)
                                        count (ref,  index: 5)
                                        data (copy, index: 6)
                                        v118 (ref,  index: 7)
                                        v119 (ref,  index: 8)
                                        v116 (ref,  index: 9)
                                        rotationY (ref,  index: 10)
                                        v121 (ref,  index: 11)
                                        parent2 (copy, index: 12)
                                        currentCamera (copy, index: 13)
                                        ui (copy, index: 14)
                                    ]]
                                    local parent
                                    local v439

                                    if v437 then
                                        weaponIcon.Preload(v435, v437, 6)
                                    end

                                    if v436 ~= count then
                                        return
                                    end

                                    local v440 = data.Source(v435, v437, false)
                                    if not v440 then
                                        return
                                    end

                                    local v441 = v440:Clone()

                                    if v437 then
                                        data.Apply(v441, v437, false)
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

                                    local parent3 = Instance.new("Model")
                                    local v448 = {}

                                    for _, descendant in parent:GetDescendants() do
                                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                                            table.insert(v448, {descendant, descendant.Parent})
                                            descendant.Parent = parent3
                                        end
                                    end

                                    local boundingBox, vector3 = parent3:GetBoundingBox()

                                    for _, v454 in v448 do
                                        v454[1].Parent = v454[2]
                                    end

                                    parent3:Destroy()
                                    local v455 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                                    local v456 = v455[1]
                                    v439 = v456

                                    for _, v458 in v455 do
                                        local v459 = v458[2]

                                        if v439[2] < v459 then
                                            v439 = v458
                                        end
                                    end

                                    local v460 = v439[1]

                                    if 0.8 < math.abs((v460:Dot(Vector3.new(0, 1, 0)))) then
                                        local v461

                                        for _, v463 in v455 do
                                            if v463 ~= v439 then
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

                                    local vector32 = Vector3.new(v460.X, 0, v460.Z)

                                    if vector32.Magnitude < 0.01 then
                                        vector32 = Vector3.new(1, 0, 0)
                                    end

                                    local unit = vector32.Unit
                                    v118 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                                    v119 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                                    if v116 then
                                        v116:Destroy()
                                    end

                                    v116 = parent
                                    rotationY = 0
                                    v121 = 0
                                    parent:PivotTo(v118)
                                    parent.Parent = parent2
                                    local v467 = v119 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                                    currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v467, Vector3.new(0, 0, 0))
                                    ui.Pop(parent2, 0.9)
                                end
                            )
                        end

                        paintStage()
                        paintCards()
                    end
                end

                ui4.Visible = not ui.Compact
            end),
            close = (function(a468)
                --[[
                  name: close
                  line: 737
                  upvalues:
                    v177 (ref,  index: 1)
                    v31 (copy, index: 2)
                    v18 (copy, index: 3)
                ]]
                if v177 then
                    v177()
                    v177 = nil
                end

                v31:Clear()
                v18:Close(a468)
            end)
        }
    )

    if runService:IsStudio() and a8.Debug then
        a8.Debug.skinLocker = function(weapon, skin)
            --[[
              line: 749
              upvalues:
                a8 (copy, index: 1)
            ]]
            a8.MenuManager.Open("Skins", {weapon = weapon, skin = skin})
            return true
        end
    end
end

return v6