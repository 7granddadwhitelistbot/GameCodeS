local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
game:GetService("GuiService")
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local v5 = {}
local color3 = Color3.fromRGB(120, 132, 156)

function v5.Init(a7)
    --[[
      name: Init
      line: 28
      upvalues:
        Fx (copy, index: 1)
        color3 (copy, index: 2)
        runService (copy, index: 3)
        userInputService (copy, index: 4)
        SkinArt (copy, index: 5)
    ]]
    local ui = a7.UI
    local theme = a7.Theme
    local weaponInfo = a7.WeaponInfo
    local weaponIcon = a7.WeaponIcon
    local skins = a7.Skins
    local data = skins.Data
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local v17 = ui.Window(
        {
            Name = "SkinLocker",
            Title = "SKINS",
            Subtitle = "Cosmetic only: a skin never changes a weapon's stats",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = udim2FromOffset(1360, 800),
            Parent = a7.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 43
                  upvalues:
                    a7 (copy, index: 1)
                ]]
                a7.MenuManager.Close("Skins")
            end)
        }
    )
    local content = v17.Content
    local flooredValue = 840
    local v20 = 684
    local parent = ui.new("Frame", {Name = "Stage", Position = udim2FromOffset(18, 6), Size = udim2FromOffset(840, v20), BackgroundColor3 = Color3.fromRGB(8, 9, 13), ClipsDescendants = true, (ui.Corner(16)), Parent = content})
    local v22 = ui.Stroke(colors.Stroke, 1.5, 0.85)
    v22.Parent = parent

    local v23 = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 90)
    v23.Parent = parent
    local v24 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = udim2FromOffset(980, 760), Parent = parent})
    local v25 = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.86, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = udim2FromOffset(1100, 1100), Parent = parent})
    local v26 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 0.9, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = udim2FromOffset(900, 900), Parent = parent})
    local v27 = ui.Image(ui.Assets.Fx.Beam, {Name = "Beam", ImageTransparency = 0.86, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1.08, 0), Size = udim2FromOffset(460, 760), Parent = parent})
    local v28 = ui.Image(ui.Assets.Icons.Glow, {Name = "Floor", ImageTransparency = 0.6, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.62), Size = udim2FromOffset(720, 90), Parent = parent})
    local ui2 = ui.new("Frame", {Name = "Sparkles", ZIndex = 4, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), Parent = parent})
    local v30 = Fx.Pool(ui2, 40, 4)
    local parent2 = ui.new("ViewportFrame", {Name = "Model", BackgroundTransparency = 1, LightDirection = Vector3.new(-0.550000011920929, -0.800000011920929, -0.3499999940395355), ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = udim2FromOffset(840, v20 * 0.78), Ambient = Color3.fromRGB(178, 176, 190), LightColor = Color3.fromRGB(255, 250, 240), Parent = parent})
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
    local v45 = ui.Button({Name = "Equip", Text = "EQUIP", TextSize = 24, Style = "Primary", ZIndex = 9, Size = udim2FromOffset(260, 62), Icon = icon, Parent = parent7})
    local parent8 = ui.new("Frame", {Name = "Goal", Size = udim2FromOffset(520, 62), BackgroundColor3 = Color3.fromRGB(12, 12, 18), BackgroundTransparency = 0.15, Visible = false, ZIndex = 8, (ui.Corner(14)), Parent = parent7})
    local v47 = ui.Stroke(colors.Stroke, 1.5, 0.6)
    v47.Parent = parent8
    ui.Image(ui.Assets.Icons.Lock, {ZIndex = 9, Position = udim2FromOffset(16, 19), Size = udim2FromOffset(22, 22), ImageColor3 = colors.TextDim, Parent = parent8})
    local ui6 = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 17, ZIndex = 9, Position = udim2FromOffset(50, 9), Size = udim2FromOffset(330, 22), FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent8})
    local parent9 = ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(50, 36), Size = udim2FromOffset(280, 12), BackgroundColor3 = Color3.fromRGB(34, 34, 46), ZIndex = 9, (ui.Corner(6)), Parent = parent8})
    local ui7 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 10, (ui.Corner(6)), Parent = parent9})
    local ui8 = ui.new("TextLabel", {Name = "Count", Text = "", TextSize = 18, ZIndex = 9, Position = udim2FromOffset(338, 30), Size = udim2FromOffset(60, 24), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent8})
    local v52 = ui.Button({Name = "Play", Text = "PLAY", TextSize = 18, Style = "Success", ZIndex = 10, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = udim2FromOffset(104, 44), Parent = parent8})
    local parent10 = ui.new("Frame", {Name = "Column", Position = udim2FromOffset(878, 6), Size = udim2FromOffset(464, v20), Parent = content})
    local parent11 = ui.new("Frame", {Name = "Weapon", Size = udim2FromOffset(464, 56), Parent = parent10})
    local v55 = ui.IconButton({Name = "Prev", IconName = "chevLeft", Size = udim2FromOffset(44, 44), Position = udim2FromOffset(0, 6), Parent = parent11})
    local v56 = ui.IconButton({Name = "Next", IconName = "chevRight", Size = udim2FromOffset(44, 44), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 6), Parent = parent11})
    local ui9 = ui.new("TextLabel", {Name = "Name", Text = "", TextSize = 28, ZIndex = 2, Position = udim2FromOffset(54, 4), Size = udim2FromOffset(356, 30), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent11})
    local ui10 = ui.new("TextLabel", {Name = "Owned", Text = "", TextSize = 14, ZIndex = 2, Position = udim2FromOffset(54, 34), Size = udim2FromOffset(356, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = parent11})
    local parent12 = ui.new("ScrollingFrame", {Name = "Cards", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, Position = udim2FromOffset(0, 70), Size = udim2FromOffset(464, v20 - 70), VerticalScrollBarInset = Enum.ScrollBarInset.Always, ScrollBarImageColor3 = colors.TextMuted, CanvasSize = udim2FromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Parent = parent10})
    local ui11 = ui.new("UIGridLayout", {CellSize = udim2FromOffset(212, 270), CellPadding = udim2FromOffset(12, 12), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent12})

    local function layoutCards(a62)
        --[[
          name: layoutCards
          line: 160
        ]]
    end

    ui.Padding(6, 6, 10, 6).Parent = parent12
    local v63 = 270

    local function layout()
        --[[
          name: layout
          line: 168
          upvalues:
            ui (copy, index: 1)
            v17 (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            v20 (ref,  index: 4)
            flooredValue (ref,  index: 5)
            parent (copy, index: 6)
            parent2 (copy, index: 7)
            v27 (copy, index: 8)
            v25 (copy, index: 9)
            v26 (copy, index: 10)
            v24 (copy, index: 11)
            v28 (copy, index: 12)
            parent4 (copy, index: 13)
            parent5 (copy, index: 14)
            parent6 (copy, index: 15)
            ui5 (copy, index: 16)
            parent7 (copy, index: 17)
            v45 (copy, index: 18)
            parent8 (copy, index: 19)
            ui6 (copy, index: 20)
            parent9 (copy, index: 21)
            ui8 (copy, index: 22)
            v52 (copy, index: 23)
            ui4 (copy, index: 24)
            parent10 (copy, index: 25)
            parent11 (copy, index: 26)
            ui9 (copy, index: 27)
            ui10 (copy, index: 28)
            parent12 (copy, index: 29)
            v63 (ref,  index: 30)
            ui11 (copy, index: 31)
        ]]
        local flooredValue2, flooredValue3
        local v67
        local v68
        local v69
        local textSize
        local v71
        local v72
        local v73 = ui.CanvasSize()
        local v74 = ui.TopInset()
        local compact = ui.Compact

        if compact then
            flooredValue2 = math.floor((math.clamp(v73.X - 24, 640, 1360)))
            flooredValue3 = math.floor((math.clamp((v73.Y - v74) - 12, 360, 800)))
        else
            flooredValue2 = math.floor((math.clamp(v73.X - 160, 1100, 1360)))
            flooredValue3 = math.floor((math.clamp((v73.Y - v74) - 40, 640, 800)))
        end

        v17.Holder.Size = udim2FromOffset(flooredValue2, flooredValue3)
        v17.Subtitle.Visible = not compact
        local v76 = flooredValue2 - 44
        local v77 = v76 - 36
        local v78 = flooredValue3 - 80 - 32
        local v79 = compact and 16 or 8
        v20 = v78 - v79
        local v80 = compact and 0.6 or 0.64
        flooredValue = math.floor(v77 * v80)
        parent.Size = udim2FromOffset(flooredValue, v20)
        local flooredValue4 = flooredValue
        local v82 = v20

        if compact then
            v67 = 0.62
        else
            v67 = 0.78
        end

        parent2.Size = udim2FromOffset(flooredValue4, (math.floor(v82 * v67)))
        local udim2FromScale = UDim2.fromScale

        if compact then
            v68 = 0.31
            v68 = udim2FromOffset
        else
            v68 = 0.42
            v68 = udim2FromOffset
        end

        parent2.Position = udim2FromScale(0.5, v68)
        v27.Visible = not compact
        local v84 = math.max(flooredValue, v20) * 1.45
        v25.Size = v68(v84, v84)
        v26.Size = v68(v84 * 0.82, v84 * 0.82)
        v24.Size = v68(flooredValue * 1.2, v20 * 1.05)
        v27.Size = v68(flooredValue * 0.55, v20 * 1.1)
        v28.Size = v68(flooredValue * 0.85, v20 * 0.13)

        if compact then
            v69 = 0.86
        else
            v69 = 1
        end

        parent4.Position = UDim2.new(0, math.floor(v69 * 30), 1, -math.floor(v69 * 24))
        parent4.Size = v68(flooredValue - 40, (math.floor(v69 * 210)))
        parent5.Size = v68(400, (math.floor(v69 * 28)))
        parent6.Position = v68(0, (math.floor(v69 * 30)))
        parent6.Size = v68(flooredValue - 40, (math.floor(v69 * 72)))
        parent6.TextSize = math.floor(v69 * 68)
        ui5.Position = v68(2, (math.floor(v69 * 100)))

        if compact then
            textSize = 15
        else
            textSize = 18
        end

        ui5.TextSize = textSize
        parent7.Position = v68(0, (math.floor(v69 * 138)))
        parent7.Size = v68(flooredValue - 40, (math.floor(v69 * 66)))
        v45.Instance.Size = v68(math.floor(v69 * 260), (math.floor(v69 * 62)))
        local v85 = flooredValue - 60

        if compact then
            v71 = 600
        else
            v71 = 520
        end

        local v86 = math.min(v85, v71)

        if compact then
            v72 = 72
        else
            v72 = 62
        end

        local v87 = compact and 132 or 104
        parent8.Size = udim2FromOffset(v86, v72)
        parent7.Size = udim2FromOffset(flooredValue - 40, v72 + 4)
        ui6.TextSize = compact and 18 or 17
        local v88 = compact and 10 or 9
        ui6.Position = udim2FromOffset(50, v88)
        ui6.Size = udim2FromOffset(((v86 - 50) - v87) - 20, 24)
        local v89 = compact and 44 or 36
        parent9.Position = udim2FromOffset(50, v89)
        parent9.Size = udim2FromOffset((((v86 - 50) - v87) - 20) - 56, 12)
        local v90 = ((((v86 - 50) - v87) - 20) - 56) + 50 + 8
        local v91 = compact and 36 or 30
        ui8.Position = udim2FromOffset(v90, v91)
        ui8.TextSize = compact and 20 or 18
        local instance = v52.Instance
        local v93 = compact and 56 or 44
        instance.Size = udim2FromOffset(v87, v93)
        v52.Label.TextSize = compact and 22 or 18
        ui4.Visible = ui4.Visible and not compact
        local v94 = compact and 14 or 20
        local v95 = flooredValue + 18 + v94
        local v96 = v76 - v95
        parent10.Position = udim2FromOffset(v95, 6)
        parent10.Size = udim2FromOffset(v96, v20)
        parent11.Size = udim2FromOffset(v96, 56)
        ui9.Size = udim2FromOffset(v96 - 108, 30)
        ui9.TextSize = compact and 24 or 28
        ui10.Size = udim2FromOffset(v96 - 108, 18)
        local v97 = compact and 62 or 70
        parent12.Position = udim2FromOffset(0, v97)
        local v98 = v20
        local v99 = compact and 62 or 70
        parent12.Size = udim2FromOffset(v96, v98 - v99)
        v63 = compact and 200 or 270
        ui11.CellSize = udim2FromOffset(math.floor(((v96 - 28) - 12) / 2), v63)
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 244
              upvalues:
                v17 (copy, index: 1)
                layout (copy, index: 2)
            ]]
            if v17.Root.Visible then
                layout()
            end
        end
    )

    local v100 = nil
    local v101 = false
    local v102 = {}

    local function colorOf(a104)
        --[[
          name: colorOf
          line: 256
          upvalues:
            color3 (copy, index: 1)
            data (copy, index: 2)
        ]]
        return if a104 == false then color3 elseif const v105 = data.Get(a104) then data.Rarity(v105.rarity).color else color3
    end

    local function weaponLabel(a107)
        --[[
          name: weaponLabel
          line: 263
          upvalues:
            weaponInfo (copy, index: 1)
        ]]
        local v108 = weaponInfo.Get(a107)
        local stringUpper = string.upper
        local v110 = if v108 and v108.name then v108.name else a107

        return stringUpper(v110)
    end

    local function weaponsWithSkins()
        --[[
          name: weaponsWithSkins
          line: 267
          upvalues:
            weaponInfo (copy, index: 1)
            skins (copy, index: 2)
        ]]
        local v112 = {}

        for _, v114 in weaponInfo.AllItems() do
            if 0 < #skins.Listed(v114.id) then
                table.insert(v112, v114.id)
            end
        end

        return v112
    end

    local v115 = nil
    local count = 0
    local v117 = CFrame.new()
    local v118 = 2
    local rotationY = 0
    local v120 = 0
    local v121 = false
    local x = 0
    local timestamp = -100
    local timestamp2 = os.clock()

    local function frameCamera()
        --[[
          name: frameCamera
          line: 287
          upvalues:
            v118 (ref,  index: 1)
            currentCamera (copy, index: 2)
        ]]
        local v126 = v118 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
        currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v126, Vector3.new(0, 0, 0))
    end

    local function showModel(a128, a129)
        --[[
          name: showModel
          line: 294
          upvalues:
            count (ref,  index: 1)
            weaponIcon (copy, index: 2)
            data (copy, index: 3)
            v117 (ref,  index: 4)
            v118 (ref,  index: 5)
            v115 (ref,  index: 6)
            rotationY (ref,  index: 7)
            v120 (ref,  index: 8)
            parent2 (copy, index: 9)
            currentCamera (copy, index: 10)
            ui (copy, index: 11)
        ]]
        count += 1
        local v130 = count
        local v131 = if a129 == false then nil else a129

        task.spawn(
            function()
                --[[
                  line: 298
                  upvalues:
                    v131 (copy, index: 1)
                    weaponIcon (copy, index: 2)
                    a128 (copy, index: 3)
                    v130 (copy, index: 4)
                    count (ref,  index: 5)
                    data (copy, index: 6)
                    v117 (ref,  index: 7)
                    v118 (ref,  index: 8)
                    v115 (ref,  index: 9)
                    rotationY (ref,  index: 10)
                    v120 (ref,  index: 11)
                    parent2 (copy, index: 12)
                    currentCamera (copy, index: 13)
                    ui (copy, index: 14)
                ]]
                local parent
                local v133

                if v131 then
                    weaponIcon.Preload(a128, v131, 6)
                end

                if v130 ~= count then
                    return
                end

                local v134 = data.Source(a128, v131, false)
                if not v134 then
                    return
                end

                local v135 = v134:Clone()

                if v131 then
                    data.Apply(v135, v131, false)
                end

                if v135:IsA("Model") then
                    parent = v135
                else
                    parent = Instance.new("Model")

                    for _, child in v135:GetChildren() do
                        child.Parent = parent
                    end

                    v135:Destroy()
                end

                for _, descendant in parent:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true
                        local v140 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                        if v140 then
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
                local v142 = {}

                for _, descendant in parent:GetDescendants() do
                    if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                        table.insert(v142, {descendant, descendant.Parent})
                        descendant.Parent = parent3
                    end
                end

                local boundingBox, vector3 = parent3:GetBoundingBox()

                for _, v148 in v142 do
                    v148[1].Parent = v148[2]
                end

                parent3:Destroy()
                local v149 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                local v150 = v149[1]
                v133 = v150

                for _, v152 in v149 do
                    local v153 = v152[2]

                    if v133[2] < v153 then
                        v133 = v152
                    end
                end

                local v154 = v133[1]

                if 0.8 < math.abs((v154:Dot(Vector3.new(0, 1, 0)))) then
                    local v155

                    for _, v157 in v149 do
                        if v157 ~= v133 then
                            if v155 then
                                local v158 = v157[2]

                                if not (v155[2] < v158) then
                                    continue
                                end
                            end

                            v155 = v157
                        end
                    end

                    v154 = v155[1]
                end

                local vector32 = Vector3.new(v154.X, 0, v154.Z)

                if vector32.Magnitude < 0.01 then
                    vector32 = Vector3.new(1, 0, 0)
                end

                local unit = vector32.Unit
                v117 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                v118 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                if v115 then
                    v115:Destroy()
                end

                v115 = parent
                rotationY = 0
                v120 = 0
                parent:PivotTo(v117)
                parent.Parent = parent2
                local v161 = v118 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v161, Vector3.new(0, 0, 0))
                ui.Pop(parent2, 0.9)
            end
        )
    end

    local function stepModel(deltaTime: number)
        --[[
          name: stepModel
          line: 389
          upvalues:
            v115 (ref,  index: 1)
            v17 (copy, index: 2)
            timestamp2 (copy, index: 3)
            v121 (ref,  index: 4)
            rotationY (ref,  index: 5)
            v120 (ref,  index: 6)
            timestamp (ref,  index: 7)
            v118 (ref,  index: 8)
            v117 (ref,  index: 9)
            v25 (copy, index: 10)
            v26 (copy, index: 11)
        ]]
        local v164 = v115

        if not v164 or not v17.Root.Visible then
            return
        end

        local elapsedTime = os.clock() - timestamp2

        if not v121 then
            rotationY += (v120 * deltaTime)
            v120 *= math.exp(-deltaTime * 3)
            local v166 = os.clock() - timestamp
            local v167 = math.sin(elapsedTime * 0.55) * 0.4886921905584123 + -0.4188790204786391
            local clampedValue = math.clamp((v166 - 0.8) / 1.5, 0, 1)

            if math.abs(v120) < 0.3 and 0 < clampedValue then
                local v169 = ((v167 - rotationY) + math.pi) % math.tau - math.pi
                rotationY += (v169 * math.min(1, (deltaTime * 2.2) * clampedValue))
            end
        end

        local y = math.sin(elapsedTime * 1.3) * v118 * 0.03
        v164:PivotTo(CFrame.new(0, y, 0) * CFrame.Angles(0, rotationY, 0) * v117)
        v25.Rotation += (deltaTime * 6)
        v26.Rotation -= (deltaTime * 3.5)
    end

    runService.RenderStepped:Connect(stepModel)

    ui3.InputBegan:Connect(
        function(a171)
            --[[
              line: 417
              upvalues:
                v121 (ref,  index: 1)
                x (ref,  index: 2)
                v120 (ref,  index: 3)
                ui4 (copy, index: 4)
            ]]
            if a171.UserInputType == Enum.UserInputType.MouseButton1
                or a171.UserInputType == Enum.UserInputType.Touch
            then
                v121 = true
                x = a171.Position.X
                v120 = 0
                ui4.Visible = false
            end
        end
    )

    userInputService.InputChanged:Connect(
        function(input: InputObject)
            --[[
              line: 425
              upvalues:
                v121 (ref, index: 1)
                x (ref, index: 2)
                rotationY (ref, index: 3)
                v120 (ref, index: 4)
            ]]
            if v121
                and (input.UserInputType == Enum.UserInputType.MouseMovement
                    or input.UserInputType == Enum.UserInputType.Touch)
            then
                local v173 = input.Position.X - x
                x = input.Position.X
                local v174 = math.rad(v173 * 0.45)
                rotationY += v174
                v120 = (v174 / 0.016666666666666666) * 0.6
            end
        end
    )

    userInputService.InputEnded:Connect(
        function(input: InputObject)
            --[[
              line: 434
              upvalues:
                v121 (ref, index: 1)
                timestamp (ref, index: 2)
            ]]
            if v121
                and (input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch)
            then
                v121 = false
                timestamp = os.clock()
            end
        end
    )

    local v176 = nil

    local function paintStage()
        --[[
          name: paintStage
          line: 443
          upvalues:
            v100 (ref,  index: 1)
            v101 (ref,  index: 2)
            color3 (copy, index: 3)
            data (copy, index: 4)
            v23 (copy, index: 5)
            ui (copy, index: 6)
            v24 (copy, index: 7)
            v25 (copy, index: 8)
            v26 (copy, index: 9)
            v27 (copy, index: 10)
            v28 (copy, index: 11)
            v22 (copy, index: 12)
            v176 (ref,  index: 13)
            v30 (copy, index: 14)
            flooredValue (ref,  index: 15)
            v20 (ref,  index: 16)
            parent5 (copy, index: 17)
            SkinArt (copy, index: 18)
            parent6 (copy, index: 19)
            ui5 (copy, index: 20)
            weaponInfo (copy, index: 21)
            skins (copy, index: 22)
            v45 (copy, index: 23)
            parent8 (copy, index: 24)
            icon (copy, index: 25)
            ui6 (copy, index: 26)
            ui8 (copy, index: 27)
            ui7 (copy, index: 28)
            v47 (copy, index: 29)
            v52 (copy, index: 30)
        ]]
        local v178
        local v179 = v100
        if not v179 then
            return
        end

        local v180 = v101

        if v180 ~= false then
            v178 = if const v181 = data.Get(v180) then data.Rarity(v181.rarity).color else color3
        else
            v178 = color3
        end

        local v182 = if v101 then data.Get(v101) else nil
        local v183 = if v182 then data.Rarity(v182.rarity) else nil
        v23.Color = ColorSequence.new(v178:Lerp(Color3.fromRGB(8, 9, 13), 0.72), Color3.fromRGB(6, 7, 10))
        ui.Tween(v24, TweenInfo.new(0.4), {ImageColor3 = v178})
        v25.ImageColor3 = v178
        v26.ImageColor3 = v178
        v27.ImageColor3 = v178
        v28.ImageColor3 = v178
        local v184 = not v183 and 0 or v183.rank
        v25.ImageTransparency = not (3 <= v184) and 0.88 or 0.8
        v26.ImageTransparency = not (3 <= v184) and 0.92 or 0.84
        v22.Color = v178
        v22.Transparency = v182 and 0.55 or 0.85

        if v176 then
            v176()
            v176 = nil
        end

        if v182 then
            local v185 = not (3 <= v184) and 6 or 10
            v176 = v30:Emit(v185, {mode = "box", kind = "sparkle", size = 26, speed = 22, grav = -26, drag = 0.4, lifeMin = 1.4, lifeMax = 2.6, box = Vector2.new(flooredValue * 0.7, v20 * 0.55), at = Vector2.new(0, -v20 * 0.08), color = v178, white = v178:Lerp(Color3.new(1, 1, 1), 0.6)})
        end

        for _, child in parent5:GetChildren() do
            child:Destroy()
        end

        if v182 then
            SkinArt.RarityPill(v182.rarity, {Height = 26, TextSize = 14, PadX = 12, Parent = parent5})
        else
            ui.Pill("STANDARD", color3, {Height = 26, TextSize = 14, PadX = 12, Transparency = 0, Parent = parent5})
        end

        parent6.Text = not v182 and "DEFAULT" or string.upper(v182.name)
        local v188 = weaponInfo.Get(v179)
        local stringUpper = string.upper
        local v190 = if v188 and v188.name then v188.name else v179
        ui5.Text = stringUpper(v190) .. "  SKIN"
        local visible = v101 == false or skins.Owns(v101)
        local v192 = skins.Equipped(v179)
        local visible2 = not (v101 ~= false or v192 ~= nil) or v101 ~= false and v101 == v192
        v45.Instance.Visible = visible
        parent8.Visible = not visible

        if visible then
            local text = visible2 and "EQUIPPED" or "EQUIP"
            v45:SetText(text)
            local style = visible2 and "Dark" or "Primary"
            v45:SetStyle(style)
            icon.Visible = visible2

            return
        end

        if not v182 or not data.ChallengeFor(v182.id) then
            ui6.Text = "NOT AVAILABLE YET"
            ui8.Text = ""
            ui7.Size = UDim2.fromScale(0, 1)
            v52.Instance.Visible = false

            return
        end

        local v196 = data.ChallengeFor(v182.id)
        local v197 = skins.ChallengeValue(v196.id)
        ui6.Text = string.format(v196.title, v196.goal)
        ui8.Text = string.format("%d/%d", v197, v196.goal)
        ui7.BackgroundColor3 = v178
        ui.Tween(ui7, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.fromScale(v197 / v196.goal, 1)})
        v47.Color = v178
        v52.Instance.Visible = true
    end

    local function paintCards()
        --[[
          name: paintCards
          line: 518
          upvalues:
            v100 (ref,  index: 1)
            skins (copy, index: 2)
            v102 (copy, index: 3)
            v101 (ref,  index: 4)
            weaponIcon (copy, index: 5)
            ui (copy, index: 6)
            theme (copy, index: 7)
            ui10 (copy, index: 8)
        ]]
        local v199 = v100
        if not v199 then
            return
        end

        local v200 = skins.Equipped(v199)
        local count = 0
        local count2 = 0

        for _, v204 in v102 do
            local v205 = v204.id == false or skins.Owns(v204.id)
            count2 += 1

            if v205 then
                count += 1
            end

            local visible = not (v204.id ~= false or v200 ~= nil) or v204.id ~= false and v204.id == v200
            local v207 = v204.id == v101
            v204.check.Visible = visible
            v204.lock.Visible = not v205
            weaponIcon.SetDim(v204.icon, not v205)
            v204.stroke.Color = v204.color
            v204.stroke.Thickness = v207 and 3 or 1.5
            v204.stroke.Transparency = v207 and 0 or v205 and 0.6 or 0.8
            v204.glow.ImageTransparency = v207 and 0.35 or 0.62
            ui.Tween(v204.scale, theme.Tween.PopSmall, {Scale = v204.rest()})
        end

        ui10.Text = string.format("%d / %d OWNED", count, count2)
    end

    local function select(a209, a210)
        --[[
          name: select
          line: 546
          upvalues:
            v100 (ref,  index: 1)
            v101 (ref,  index: 2)
            v115 (ref,  index: 3)
            count (ref,  index: 4)
            weaponIcon (copy, index: 5)
            data (copy, index: 6)
            v117 (ref,  index: 7)
            v118 (ref,  index: 8)
            rotationY (ref,  index: 9)
            v120 (ref,  index: 10)
            parent2 (copy, index: 11)
            currentCamera (copy, index: 12)
            ui (copy, index: 13)
            paintStage (copy, index: 14)
            paintCards (copy, index: 15)
            a7 (copy, index: 16)
        ]]
        if not v100 then
            return
        end

        local v211 = a209 ~= v101
        v101 = a209

        if v211 or not v115 then
            local v212 = v100
            count += 1
            local v213 = count
            local v214 = if a209 == false then nil else a209

            task.spawn(
                function()
                    --[[
                      line: 298
                      upvalues:
                        v214 (copy, index: 1)
                        weaponIcon (copy, index: 2)
                        v212 (copy, index: 3)
                        v213 (copy, index: 4)
                        count (ref,  index: 5)
                        data (copy, index: 6)
                        v117 (ref,  index: 7)
                        v118 (ref,  index: 8)
                        v115 (ref,  index: 9)
                        rotationY (ref,  index: 10)
                        v120 (ref,  index: 11)
                        parent2 (copy, index: 12)
                        currentCamera (copy, index: 13)
                        ui (copy, index: 14)
                    ]]
                    local parent
                    local v216

                    if v214 then
                        weaponIcon.Preload(v212, v214, 6)
                    end

                    if v213 ~= count then
                        return
                    end

                    local v217 = data.Source(v212, v214, false)
                    if not v217 then
                        return
                    end

                    local v218 = v217:Clone()

                    if v214 then
                        data.Apply(v218, v214, false)
                    end

                    if v218:IsA("Model") then
                        parent = v218
                    else
                        parent = Instance.new("Model")

                        for _, child in v218:GetChildren() do
                            child.Parent = parent
                        end

                        v218:Destroy()
                    end

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true
                            local v223 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                            if v223 then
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
                    local v225 = {}

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            table.insert(v225, {descendant, descendant.Parent})
                            descendant.Parent = parent3
                        end
                    end

                    local boundingBox, vector3 = parent3:GetBoundingBox()

                    for _, v231 in v225 do
                        v231[1].Parent = v231[2]
                    end

                    parent3:Destroy()
                    local v232 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                    local v233 = v232[1]
                    v216 = v233

                    for _, v235 in v232 do
                        local v236 = v235[2]

                        if v216[2] < v236 then
                            v216 = v235
                        end
                    end

                    local v237 = v216[1]

                    if 0.8 < math.abs((v237:Dot(Vector3.new(0, 1, 0)))) then
                        local v238

                        for _, v240 in v232 do
                            if v240 ~= v216 then
                                if v238 then
                                    local v241 = v240[2]

                                    if not (v238[2] < v241) then
                                        continue
                                    end
                                end

                                v238 = v240
                            end
                        end

                        v237 = v238[1]
                    end

                    local vector32 = Vector3.new(v237.X, 0, v237.Z)

                    if vector32.Magnitude < 0.01 then
                        vector32 = Vector3.new(1, 0, 0)
                    end

                    local unit = vector32.Unit
                    v117 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                    v118 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                    if v115 then
                        v115:Destroy()
                    end

                    v115 = parent
                    rotationY = 0
                    v120 = 0
                    parent:PivotTo(v117)
                    parent.Parent = parent2
                    local v244 = v118 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                    currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v244, Vector3.new(0, 0, 0))
                    ui.Pop(parent2, 0.9)
                end
            )
        end

        paintStage()
        paintCards()

        if not a210 and v211 then
            a7.Sounds.Play("Click")
        end
    end

    local function makeCard(id, layoutOrder)
        --[[
          name: makeCard
          line: 562
          upvalues:
            data (copy, index: 1)
            color3 (copy, index: 2)
            ui (copy, index: 3)
            parent12 (copy, index: 4)
            weaponIcon (copy, index: 5)
            v100 (ref,  index: 6)
            fonts (copy, index: 7)
            colors (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            SkinArt (copy, index: 10)
            theme (copy, index: 11)
            v101 (ref,  index: 12)
            a7 (copy, index: 13)
            v115 (ref,  index: 14)
            count (ref,  index: 15)
            v117 (ref,  index: 16)
            v118 (ref,  index: 17)
            rotationY (ref,  index: 18)
            v120 (ref,  index: 19)
            parent2 (copy, index: 20)
            currentCamera (copy, index: 21)
            paintStage (copy, index: 22)
            paintCards (copy, index: 23)
        ]]
        local v248
        local v249
        local v250 = if id then data.Get(id) else nil

        if id ~= false then
            v248 = if const v251 = data.Get(id) then data.Rarity(v251.rarity).color else color3
        else
            v248 = color3
        end

        local ui2 = ui.new("TextButton", {Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Name = id
            or "default", LayoutOrder = layoutOrder, Parent = parent12})
        local ui3 = ui.new("Frame", {Name = "Body", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = ui2})
        local ui4 = ui.new("Frame", {Name = "Inner", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 1, -10), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(14)), Parent = ui3})
        local scale = ui.GetScaleObj(ui3, "Sel")
        local grad = ui.Gradient(v248:Lerp(Color3.fromRGB(14, 15, 20), 0.55), Color3.fromRGB(14, 15, 20), 90)
        grad.Parent = ui4
        local parent = ui.new("Frame", {Name = "Ring", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 1, -10), BackgroundTransparency = 1, ZIndex = 3, (ui.Corner(14)), Parent = ui3})
        local stroke = ui.Stroke(v248, 1.5, 0.6)
        stroke.Parent = parent
        local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.62, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromScale(0.98, 0.72), ImageColor3 = v248, Parent = ui4})
        local icon = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 30), Size = UDim2.new(1, -8, 1, -100), Parent = ui4})
        weaponIcon.Set(icon, v100, {outline = false, glow = false, skin = id or nil})
        local newUi = ui.new
        local v262 = {Name = "SkinName", AutoLocalize = false, TextSize = 19, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -36), Size = UDim2.new(1, -28, 0, 24)}

        if v250 then
            v249 = string.upper(v250.name)
            v249 = udim2FromOffset
        else
            v249 = "DEFAULT"
            v249 = udim2FromOffset
        end

        v262.Text = v249
        v262.FontFace = fonts.Display
        v262.TextColor3 = colors.Text
        v262.TextXAlignment = Enum.TextXAlignment.Left
        v262.TextTruncate = Enum.TextTruncate.AtEnd
        v262.Parent = ui4
        local name = newUi("TextLabel", v262)
        local parent3 = ui.new("Frame", {Name = "Strip", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = v248, (ui.Corner(14)), Parent = ui4})
        ui.new("Frame", {Name = "Cap", BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 14), BackgroundColor3 = v248, Parent = parent3})
        local newUi2 = ui.new
        local v266 = {Name = "Rarity", ZIndex = 2, TextSize = 13, Position = v249(14, 0), Size = UDim2.new(1, -28, 1, 0), Text = if v250 then data.Rarity(v250.rarity).name else "STANDARD"}
        v266.FontFace = fonts.Heavy
        v266.TextColor3 = SkinArt.TextOn(v248)
        v266.TextXAlignment = Enum.TextXAlignment.Left
        v266.Parent = parent3
        local tag = newUi2("TextLabel", v266)
        local ui5 = ui.new("Frame", {Name = "Lock", Position = v249(10, 10), Size = v249(30, 30), BackgroundColor3 = Color3.fromRGB(10, 10, 14), BackgroundTransparency = 0.25, (ui.Corner(theme.Radius.Pill)), Parent = ui4})
        ui.Image(ui.Assets.Icons.Lock, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(16, 16), ImageColor3 = colors.TextDim, Parent = ui5})
        local ui6 = ui.new("Frame", {Name = "Equipped", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = v249(30, 30), BackgroundColor3 = colors.Success, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 2, 0.2)), Parent = ui4})
        ui.Icon("check", 16, colors.TextDark, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui6})
        local v270 = {hover = false, id = id, button = ui2, inner = ui4, scale = scale, stroke = stroke, grad = grad, glow = glow, icon = icon, lock = ui5, check = ui6, name = name, tag = tag, color = v248, body = ui3}

        function v270.rest()
            --[[
              name: rest
              line: 593
              upvalues:
                v270 (copy, index: 1)
                v101 (ref,  index: 2)
            ]]
            if v270.hover then
                return 1.04
            end

            if v270.id == v101 then
                return 1.025
            end

            return 1
        end

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 597
                  upvalues:
                    ui (copy, index: 1)
                    v270 (copy, index: 2)
                    a7 (copy, index: 3)
                    scale (copy, index: 4)
                    theme (copy, index: 5)
                    v101 (ref,  index: 6)
                    glow (copy, index: 7)
                    icon (copy, index: 8)
                ]]
                if ui.Touch then
                    return
                end

                v270.hover = true
                a7.Sounds.Play("Hover")
                local tween = ui.Tween
                local popSmall = theme.Tween.PopSmall
                local v273 = {}
                v273.Scale = v270.hover and 1.04 or v270.id ~= v101 and 1 or 1.025
                tween(scale, popSmall, v273)
                local v274 = {ImageTransparency = 0.3}
                ui.Tween(glow, TweenInfo.new(0.15), v274)
                ui.Tween(icon, TweenInfo.new(0.25, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, 0, 0, 24)})
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 607
                  upvalues:
                    v270 (copy, index: 1)
                    ui (copy, index: 2)
                    scale (copy, index: 3)
                    theme (copy, index: 4)
                    v101 (ref,  index: 5)
                    glow (copy, index: 6)
                    icon (copy, index: 7)
                ]]
                local imageTransparency
                v270.hover = false
                local tween = ui.Tween
                local fast = theme.Tween.Fast
                local v278 = {}
                local scale2 = v270.hover and 1.04 or v270.id ~= v101 and 1 or 1.025
                v278.Scale = scale2
                tween(scale, fast, v278)
                local tween2 = ui.Tween
                local tweenInfo = TweenInfo.new(0.2)
                local v282 = {}

                if v270.id ~= v101 then
                    imageTransparency = 0.62
                else
                    imageTransparency = 0.35
                end

                v282.ImageTransparency = imageTransparency
                tween2(glow, tweenInfo, v282)
                ui.Tween(icon, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {Position = UDim2.new(0.5, 0, 0, 30)})
            end
        )

        ui2.MouseButton1Down:Connect(
            function()
                --[[
                  line: 613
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
                  line: 616
                  upvalues:
                    ui (copy, index: 1)
                    scale (copy, index: 2)
                    theme (copy, index: 3)
                    v270 (copy, index: 4)
                    v101 (ref,  index: 5)
                ]]
                local tween = ui.Tween
                local popSmall = theme.Tween.PopSmall
                local v285 = {}
                v285.Scale = v270.hover and 1.04 or v270.id ~= v101 and 1 or 1.025
                tween(scale, popSmall, v285)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 619
                  upvalues:
                    id (copy, index: 1)
                    v100 (ref,  index: 2)
                    v101 (ref,  index: 3)
                    v115 (ref,  index: 4)
                    count (ref,  index: 5)
                    weaponIcon (copy, index: 6)
                    data (copy, index: 7)
                    v117 (ref,  index: 8)
                    v118 (ref,  index: 9)
                    rotationY (ref,  index: 10)
                    v120 (ref,  index: 11)
                    parent2 (copy, index: 12)
                    currentCamera (copy, index: 13)
                    ui (copy, index: 14)
                    paintStage (copy, index: 15)
                    paintCards (copy, index: 16)
                    a7 (copy, index: 17)
                ]]
                local id2 = id

                if not v100 then
                    return
                end

                local v287 = id2 ~= v101
                v101 = id2

                if v287 or not v115 then
                    local v288 = v100
                    count += 1
                    local v289 = count
                    local v290 = if id2 == false then nil else id2

                    task.spawn(
                        function()
                            --[[
                              line: 298
                              upvalues:
                                v290 (copy, index: 1)
                                weaponIcon (copy, index: 2)
                                v288 (copy, index: 3)
                                v289 (copy, index: 4)
                                count (ref,  index: 5)
                                data (copy, index: 6)
                                v117 (ref,  index: 7)
                                v118 (ref,  index: 8)
                                v115 (ref,  index: 9)
                                rotationY (ref,  index: 10)
                                v120 (ref,  index: 11)
                                parent2 (copy, index: 12)
                                currentCamera (copy, index: 13)
                                ui (copy, index: 14)
                            ]]
                            local parent
                            local v292

                            if v290 then
                                weaponIcon.Preload(v288, v290, 6)
                            end

                            if v289 ~= count then
                                return
                            end

                            local v293 = data.Source(v288, v290, false)
                            if not v293 then
                                return
                            end

                            local v294 = v293:Clone()

                            if v290 then
                                data.Apply(v294, v290, false)
                            end

                            if v294:IsA("Model") then
                                parent = v294
                            else
                                parent = Instance.new("Model")

                                for _, child in v294:GetChildren() do
                                    child.Parent = parent
                                end

                                v294:Destroy()
                            end

                            for _, descendant in parent:GetDescendants() do
                                if descendant:IsA("BasePart") then
                                    descendant.Anchored = true
                                    local v299 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                                    if v299 then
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
                            local v301 = {}

                            for _, descendant in parent:GetDescendants() do
                                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                                    table.insert(v301, {descendant, descendant.Parent})
                                    descendant.Parent = parent3
                                end
                            end

                            local boundingBox, vector3 = parent3:GetBoundingBox()

                            for _, v307 in v301 do
                                v307[1].Parent = v307[2]
                            end

                            parent3:Destroy()
                            local v308 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                            local v309 = v308[1]
                            v292 = v309

                            for _, v311 in v308 do
                                local v312 = v311[2]

                                if v292[2] < v312 then
                                    v292 = v311
                                end
                            end

                            local v313 = v292[1]

                            if 0.8 < math.abs((v313:Dot(Vector3.new(0, 1, 0)))) then
                                local v314

                                for _, v316 in v308 do
                                    if v316 ~= v292 then
                                        if v314 then
                                            local v317 = v316[2]

                                            if not (v314[2] < v317) then
                                                continue
                                            end
                                        end

                                        v314 = v316
                                    end
                                end

                                v313 = v314[1]
                            end

                            local vector32 = Vector3.new(v313.X, 0, v313.Z)

                            if vector32.Magnitude < 0.01 then
                                vector32 = Vector3.new(1, 0, 0)
                            end

                            local unit = vector32.Unit
                            v117 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                            v118 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                            if v115 then
                                v115:Destroy()
                            end

                            v115 = parent
                            rotationY = 0
                            v120 = 0
                            parent:PivotTo(v117)
                            parent.Parent = parent2
                            local v320 = v118 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                            currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v320, Vector3.new(0, 0, 0))
                            ui.Pop(parent2, 0.9)
                        end
                    )
                end

                paintStage()
                paintCards()

                if v287 then
                    a7.Sounds.Play("Click")
                end
            end
        )

        return v270
    end

    local function buildCards()
        --[[
          name: buildCards
          line: 625
          upvalues:
            v102 (copy, index: 1)
            v100 (ref,  index: 2)
            makeCard (copy, index: 3)
            skins (copy, index: 4)
            ui (copy, index: 5)
            ui9 (copy, index: 6)
            weaponInfo (copy, index: 7)
            weaponsWithSkins (copy, index: 8)
            v55 (copy, index: 9)
            v56 (copy, index: 10)
        ]]
        for _, v323 in v102 do
            v323.button:Destroy()
        end

        table.clear(v102)
        local v324 = v100
        table.insert(v102, (makeCard(false, 0)))

        for layoutOrder, v326 in skins.Listed(v324) do
            table.insert(v102, (makeCard(v326.id, layoutOrder)))
        end

        local _ = #v102

        for v328, v329 in v102 do
            local body = v329.body
            body.Position = UDim2.new(0.5, 0, 0.5, 18)
            v329.scale.Scale = 0.94
            local v331 = math.min((v328 - 1) * 0.05, 0.3)
            ui.Tween(body, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, v331), {Position = UDim2.fromScale(0.5, 0.5)})
            ui.Tween(v329.scale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v331), {Scale = v329.rest()})
        end

        local v332 = weaponInfo.Get(v324)
        local stringUpper = string.upper
        local v334 = if v332 and v332.name then v332.name else v324
        ui9.Text = stringUpper(v334)
        local v335 = weaponsWithSkins()
        v55.Visible = 1 < #v335
        v56.Visible = 1 < #v335
    end

    local function setWeapon(a337, a338)
        --[[
          name: setWeapon
          line: 650
          upvalues:
            v100 (ref,  index: 1)
            buildCards (copy, index: 2)
            skins (copy, index: 3)
            v101 (ref,  index: 4)
            v115 (ref,  index: 5)
            count (ref,  index: 6)
            weaponIcon (copy, index: 7)
            data (copy, index: 8)
            v117 (ref,  index: 9)
            v118 (ref,  index: 10)
            rotationY (ref,  index: 11)
            v120 (ref,  index: 12)
            parent2 (copy, index: 13)
            currentCamera (copy, index: 14)
            ui (copy, index: 15)
            paintStage (copy, index: 16)
            paintCards (copy, index: 17)
        ]]
        v100 = a337
        buildCards()
        local v339 = if a338 ~= nil then a338 else skins.Equipped(a337) or false
        v101 = not v339

        if not v100 then
            return
        end

        local v340 = v339 ~= v101
        v101 = v339

        if v340 or not v115 then
            local v341 = v100
            count += 1
            local v342 = count
            local v343 = if v339 == false then nil else v339

            task.spawn(
                function()
                    --[[
                      line: 298
                      upvalues:
                        v343 (copy, index: 1)
                        weaponIcon (copy, index: 2)
                        v341 (copy, index: 3)
                        v342 (copy, index: 4)
                        count (ref,  index: 5)
                        data (copy, index: 6)
                        v117 (ref,  index: 7)
                        v118 (ref,  index: 8)
                        v115 (ref,  index: 9)
                        rotationY (ref,  index: 10)
                        v120 (ref,  index: 11)
                        parent2 (copy, index: 12)
                        currentCamera (copy, index: 13)
                        ui (copy, index: 14)
                    ]]
                    local parent
                    local v345

                    if v343 then
                        weaponIcon.Preload(v341, v343, 6)
                    end

                    if v342 ~= count then
                        return
                    end

                    local v346 = data.Source(v341, v343, false)
                    if not v346 then
                        return
                    end

                    local v347 = v346:Clone()

                    if v343 then
                        data.Apply(v347, v343, false)
                    end

                    if v347:IsA("Model") then
                        parent = v347
                    else
                        parent = Instance.new("Model")

                        for _, child in v347:GetChildren() do
                            child.Parent = parent
                        end

                        v347:Destroy()
                    end

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true
                            local v352 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                            if v352 then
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
                    local v354 = {}

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            table.insert(v354, {descendant, descendant.Parent})
                            descendant.Parent = parent3
                        end
                    end

                    local boundingBox, vector3 = parent3:GetBoundingBox()

                    for _, v360 in v354 do
                        v360[1].Parent = v360[2]
                    end

                    parent3:Destroy()
                    local v361 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                    local v362 = v361[1]
                    v345 = v362

                    for _, v364 in v361 do
                        local v365 = v364[2]

                        if v345[2] < v365 then
                            v345 = v364
                        end
                    end

                    local v366 = v345[1]

                    if 0.8 < math.abs((v366:Dot(Vector3.new(0, 1, 0)))) then
                        local v367

                        for _, v369 in v361 do
                            if v369 ~= v345 then
                                if v367 then
                                    local v370 = v369[2]

                                    if not (v367[2] < v370) then
                                        continue
                                    end
                                end

                                v367 = v369
                            end
                        end

                        v366 = v367[1]
                    end

                    local vector32 = Vector3.new(v366.X, 0, v366.Z)

                    if vector32.Magnitude < 0.01 then
                        vector32 = Vector3.new(1, 0, 0)
                    end

                    local unit = vector32.Unit
                    v117 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                    v118 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                    if v115 then
                        v115:Destroy()
                    end

                    v115 = parent
                    rotationY = 0
                    v120 = 0
                    parent:PivotTo(v117)
                    parent.Parent = parent2
                    local v373 = v118 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                    currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v373, Vector3.new(0, 0, 0))
                    ui.Pop(parent2, 0.9)
                end
            )
        end

        paintStage()
        paintCards()
    end

    local function cycle(a375: number)
        --[[
          name: cycle
          line: 658
          upvalues:
            weaponsWithSkins (copy, index: 1)
            v100 (ref,  index: 2)
            a7 (copy, index: 3)
            buildCards (copy, index: 4)
            skins (copy, index: 5)
            v101 (ref,  index: 6)
            v115 (ref,  index: 7)
            count (ref,  index: 8)
            weaponIcon (copy, index: 9)
            data (copy, index: 10)
            v117 (ref,  index: 11)
            v118 (ref,  index: 12)
            rotationY (ref,  index: 13)
            v120 (ref,  index: 14)
            parent2 (copy, index: 15)
            currentCamera (copy, index: 16)
            ui (copy, index: 17)
            paintStage (copy, index: 18)
            paintCards (copy, index: 19)
        ]]
        local v376 = weaponsWithSkins()

        if #v376 < 2 or not v100 then
            return
        end

        local v377 = (((table.find(v376, v100) or 1) - 1) + a375) % #v376 + 1
        a7.Sounds.Play("Click")
        local v378 = v376[v377]
        v100 = v378
        buildCards()
        local v379 = skins.Equipped(v378) or false
        v101 = not v379

        if not v100 then
            return
        end

        local v380 = v379 ~= v101
        v101 = v379

        if v380 or not v115 then
            local v381 = v100
            count += 1
            local v382 = count
            local v383 = if v379 == false then nil else v379

            task.spawn(
                function()
                    --[[
                      line: 298
                      upvalues:
                        v383 (copy, index: 1)
                        weaponIcon (copy, index: 2)
                        v381 (copy, index: 3)
                        v382 (copy, index: 4)
                        count (ref,  index: 5)
                        data (copy, index: 6)
                        v117 (ref,  index: 7)
                        v118 (ref,  index: 8)
                        v115 (ref,  index: 9)
                        rotationY (ref,  index: 10)
                        v120 (ref,  index: 11)
                        parent2 (copy, index: 12)
                        currentCamera (copy, index: 13)
                        ui (copy, index: 14)
                    ]]
                    local parent
                    local v385

                    if v383 then
                        weaponIcon.Preload(v381, v383, 6)
                    end

                    if v382 ~= count then
                        return
                    end

                    local v386 = data.Source(v381, v383, false)
                    if not v386 then
                        return
                    end

                    local v387 = v386:Clone()

                    if v383 then
                        data.Apply(v387, v383, false)
                    end

                    if v387:IsA("Model") then
                        parent = v387
                    else
                        parent = Instance.new("Model")

                        for _, child in v387:GetChildren() do
                            child.Parent = parent
                        end

                        v387:Destroy()
                    end

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true
                            local v392 = descendant.Name == "Handle" and 1 <= descendant.Transparency
                            if v392 then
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
                    local v394 = {}

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            table.insert(v394, {descendant, descendant.Parent})
                            descendant.Parent = parent3
                        end
                    end

                    local boundingBox, vector3 = parent3:GetBoundingBox()

                    for _, v400 in v394 do
                        v400[1].Parent = v400[2]
                    end

                    parent3:Destroy()
                    local v401 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                    local v402 = v401[1]
                    v385 = v402

                    for _, v404 in v401 do
                        local v405 = v404[2]

                        if v385[2] < v405 then
                            v385 = v404
                        end
                    end

                    local v406 = v385[1]

                    if 0.8 < math.abs((v406:Dot(Vector3.new(0, 1, 0)))) then
                        local v407

                        for _, v409 in v401 do
                            if v409 ~= v385 then
                                if v407 then
                                    local v410 = v409[2]

                                    if not (v407[2] < v410) then
                                        continue
                                    end
                                end

                                v407 = v409
                            end
                        end

                        v406 = v407[1]
                    end

                    local vector32 = Vector3.new(v406.X, 0, v406.Z)

                    if vector32.Magnitude < 0.01 then
                        vector32 = Vector3.new(1, 0, 0)
                    end

                    local unit = vector32.Unit
                    v117 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                    v118 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                    if v115 then
                        v115:Destroy()
                    end

                    v115 = parent
                    rotationY = 0
                    v120 = 0
                    parent:PivotTo(v117)
                    parent.Parent = parent2
                    local v413 = v118 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                    currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v413, Vector3.new(0, 0, 0))
                    ui.Pop(parent2, 0.9)
                end
            )
        end

        paintStage()
        paintCards()
    end

    v55.Activated:Connect(
        function()
            --[[
              line: 668
              upvalues:
                cycle (copy, index: 1)
            ]]
            cycle(-1)
        end
    )
    v56.Activated:Connect(
        function()
            --[[
              line: 671
              upvalues:
                cycle (copy, index: 1)
            ]]
            cycle(1)
        end
    )

    v45.Instance.Activated:Connect(
        function()
            --[[
              line: 675
              upvalues:
                v100 (ref,  index: 1)
                skins (copy, index: 2)
                v101 (ref,  index: 3)
                a7 (copy, index: 4)
                paintStage (copy, index: 5)
                paintCards (copy, index: 6)
                ui (copy, index: 7)
                v45 (copy, index: 8)
                v30 (copy, index: 9)
                color3 (copy, index: 10)
                data (copy, index: 11)
            ]]
            local v414 = v100
            if not v414 then
                return
            end

            local v415 = skins.Equipped(v414)
            local v416 = v101

            if v416 == false and v415 == nil or v416 == v415 then
                return
            end

            local v417
            local v418
            a7.Sounds.Play("Click")

            task.spawn(
                function()
                    --[[
                      line: 686
                      upvalues:
                        skins (copy, index: 1)
                        v414 (copy, index: 2)
                        v416 (copy, index: 3)
                        a7 (copy, index: 4)
                    ]]
                    local v419, v420 = skins.Equip(v414, v416)

                    if not v419 and v420 then
                        a7.Toast(tostring(v420), "error")
                    end
                end
            )

            paintStage()
            paintCards()
            ui.Bump(v45.Instance, 0.08)
            local v421 = {mode = "point", kind = "sparkle", size = 22, speed = 260, grav = 60, at = Vector2.new(0, 0)}

            if v416 ~= false then
                v417 = if const v422 = data.Get(v416) then data.Rarity(v422.rarity).color else color3
            else
                v417 = color3
            end

            v421.color = v417

            if v416 ~= false then
                v418 = if const v423 = data.Get(v416) then data.Rarity(v423.rarity).color else color3
            else
                v418 = color3
            end

            v421.white = v418:Lerp(Color3.new(1, 1, 1), 0.6)
            v30:Burst(18, v421)
        end
    )

    v52.Instance.Activated:Connect(
        function()
            --[[
              line: 697
              upvalues:
                a7 (copy, index: 1)
            ]]
            a7.MenuManager.Close("Skins")
            task.delay(
                0.1,
                function()
                    --[[
                      line: 699
                      upvalues:
                        a7 (copy, index: 1)
                    ]]
                    a7.MenuManager.Open("Mode")
                end
            )
        end
    )

    skins.Changed:Connect(
        function()
            --[[
              line: 704
              upvalues:
                v17 (copy, index: 1)
                v100 (ref,  index: 2)
                paintStage (copy, index: 3)
                paintCards (copy, index: 4)
            ]]
            if v17.Root.Visible and v100 then
                paintStage()
                paintCards()
            end
        end
    )

    a7.MenuManager.Register(
        "Skins",
        {
            open = (function(a424)
                --[[
                  name: open
                  line: 712
                  upvalues:
                    weaponsWithSkins (copy, index: 1)
                    layout (copy, index: 2)
                    v17 (copy, index: 3)
                    v100 (ref,  index: 4)
                    buildCards (copy, index: 5)
                    skins (copy, index: 6)
                    v101 (ref,  index: 7)
                    v115 (ref,  index: 8)
                    count (ref,  index: 9)
                    weaponIcon (copy, index: 10)
                    data (copy, index: 11)
                    v117 (ref,  index: 12)
                    v118 (ref,  index: 13)
                    rotationY (ref,  index: 14)
                    v120 (ref,  index: 15)
                    parent2 (copy, index: 16)
                    currentCamera (copy, index: 17)
                    ui (copy, index: 18)
                    paintStage (copy, index: 19)
                    paintCards (copy, index: 20)
                    ui4 (copy, index: 21)
                ]]
                local v425 = type(a424) == "table" and type(a424.weapon) == "string" and a424.weapon or nil
                v425 = v425 or weaponsWithSkins()[1]
                layout()
                v17:Open()

                if v425 then
                    local skin

                    skin = if type(a424) ~= "table" or type(a424.skin) ~= "string" and a424.skin ~= false then nil elseif const skin2 = a424.skin then skin2 else nil

                    v100 = v425
                    buildCards()
                    local v428 = if skin ~= nil then skin else skins.Equipped(v425) or false
                    v101 = not v428

                    if v100 then
                        local v429 = v428 ~= v101
                        v101 = v428

                        if v429 or not v115 then
                            local v430 = v100
                            count += 1
                            local v431 = count
                            local v432 = if v428 == false then nil else v428

                            task.spawn(
                                function()
                                    --[[
                                      line: 298
                                      upvalues:
                                        v432 (copy, index: 1)
                                        weaponIcon (copy, index: 2)
                                        v430 (copy, index: 3)
                                        v431 (copy, index: 4)
                                        count (ref,  index: 5)
                                        data (copy, index: 6)
                                        v117 (ref,  index: 7)
                                        v118 (ref,  index: 8)
                                        v115 (ref,  index: 9)
                                        rotationY (ref,  index: 10)
                                        v120 (ref,  index: 11)
                                        parent2 (copy, index: 12)
                                        currentCamera (copy, index: 13)
                                        ui (copy, index: 14)
                                    ]]
                                    local parent
                                    local v434

                                    if v432 then
                                        weaponIcon.Preload(v430, v432, 6)
                                    end

                                    if v431 ~= count then
                                        return
                                    end

                                    local v435 = data.Source(v430, v432, false)
                                    if not v435 then
                                        return
                                    end

                                    local v436 = v435:Clone()

                                    if v432 then
                                        data.Apply(v436, v432, false)
                                    end

                                    if v436:IsA("Model") then
                                        parent = v436
                                    else
                                        parent = Instance.new("Model")

                                        for _, child in v436:GetChildren() do
                                            child.Parent = parent
                                        end

                                        v436:Destroy()
                                    end

                                    for _, descendant in parent:GetDescendants() do
                                        if descendant:IsA("BasePart") then
                                            descendant.Anchored = true
                                            local v441 = descendant.Name == "Handle"
                                                and 1 <= descendant.Transparency
                                            if v441 then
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
                                    local v443 = {}

                                    for _, descendant in parent:GetDescendants() do
                                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                                            table.insert(v443, {descendant, descendant.Parent})
                                            descendant.Parent = parent3
                                        end
                                    end

                                    local boundingBox, vector3 = parent3:GetBoundingBox()

                                    for _, v449 in v443 do
                                        v449[1].Parent = v449[2]
                                    end

                                    parent3:Destroy()
                                    local v450 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                                    local v451 = v450[1]
                                    v434 = v451

                                    for _, v453 in v450 do
                                        local v454 = v453[2]

                                        if v434[2] < v454 then
                                            v434 = v453
                                        end
                                    end

                                    local v455 = v434[1]

                                    if 0.8 < math.abs((v455:Dot(Vector3.new(0, 1, 0)))) then
                                        local v456

                                        for _, v458 in v450 do
                                            if v458 ~= v434 then
                                                if v456 then
                                                    local v459 = v458[2]

                                                    if not (v456[2] < v459) then
                                                        continue
                                                    end
                                                end

                                                v456 = v458
                                            end
                                        end

                                        v455 = v456[1]
                                    end

                                    local vector32 = Vector3.new(v455.X, 0, v455.Z)

                                    if vector32.Magnitude < 0.01 then
                                        vector32 = Vector3.new(1, 0, 0)
                                    end

                                    local unit = vector32.Unit
                                    v117 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                                    v118 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5

                                    if v115 then
                                        v115:Destroy()
                                    end

                                    v115 = parent
                                    rotationY = 0
                                    v120 = 0
                                    parent:PivotTo(v117)
                                    parent.Parent = parent2
                                    local v462 = v118 / math.sin((math.rad(currentCamera.FieldOfView / 2))) * 0.95
                                    currentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v462, Vector3.new(0, 0, 0))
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
            close = (function(a463)
                --[[
                  name: close
                  line: 725
                  upvalues:
                    v176 (ref,  index: 1)
                    v30 (copy, index: 2)
                    v17 (copy, index: 3)
                ]]
                if v176 then
                    v176()
                    v176 = nil
                end

                v30:Clear()
                v17:Close(a463)
            end)
        }
    )

    if runService:IsStudio() and a7.Debug then
        a7.Debug.skinLocker = function(weapon, skin)
            --[[
              line: 737
              upvalues:
                a7 (copy, index: 1)
            ]]
            a7.MenuManager.Open("Skins", {weapon = weapon, skin = skin})
            return true
        end
    end
end

return v5