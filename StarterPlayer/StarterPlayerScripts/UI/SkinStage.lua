local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local UI = require(script.Parent:WaitForChild("UI"))
local Theme = require(script.Parent:WaitForChild("Theme"))
local Fx = require(script.Parent:WaitForChild("Fx"))
local WeaponIcon = require(script.Parent:WaitForChild("WeaponIcon"))
local Skins = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Skins"))
local colors = Theme.Colors
local udim2FromOffset = UDim2.fromOffset

return {
    new = (function(options)
        --[[
          name: new
          line: 53
          upvalues:
            UI (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            Fx (copy, index: 4)
            WeaponIcon (copy, index: 5)
            Skins (copy, index: 6)
            runService (copy, index: 7)
            userInputService (copy, index: 8)
        ]]
        local v12 = function()
            --[[
              line: 55
            ]]
            return true
        end

        local zIndex = options.ZIndex or 1
        local v14 = options.IsShown or v12
        local ui = UI.new("Frame", {Name = options.Name or "Stage", Size = udim2FromOffset(400, 360), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, ZIndex = zIndex, (UI.Corner(12)), Parent = options.Parent})
        local v16 = UI.Stroke(colors.Stroke, 1.5, 0.85)
        v16.Parent = ui

        local v17 = UI.Gradient(colors.Inset, colors.Inset, 90)
        v17.Parent = ui
        local v18 = UI.Image(UI.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(600, 500), ZIndex = zIndex, Parent = ui})
        local v19 = UI.Image(UI.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.92, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(800, 800), ZIndex = zIndex, Parent = ui})
        local v20 = UI.Image(UI.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 0.95, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(660, 660), ZIndex = zIndex, Parent = ui})
        local v21 = UI.Image(UI.Assets.Icons.Glow, {Name = "Floor", ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.8), Size = udim2FromOffset(340, 44), ZIndex = zIndex + 1, Parent = ui})
        local ui2 = UI.new("Frame", {Name = "Sparkles", Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), ZIndex = zIndex + 3, Parent = ui})
        local v23 = Fx.Pool(ui2, 40, zIndex + 3)
        local ui3 = UI.new("ViewportFrame", {Name = "Model", BackgroundTransparency = 1, LightDirection = Vector3.new(-0.550000011920929, -0.800000011920929, -0.3499999940395355), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Ambient = Color3.fromRGB(178, 176, 190), LightColor = Color3.fromRGB(255, 250, 240), ZIndex = zIndex + 2, Parent = ui})
        local camera = Instance.new("Camera")
        camera.FieldOfView = 26
        camera.Parent = ui3
        ui3.CurrentCamera = camera

        for _, rotation in {0, 90} do
            local rotation2 = rotation
            local parent = UI.new("Frame", {Name = "Shade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0, ZIndex = zIndex + 4, (UI.Corner(12)), Parent = ui})
            local uiGradient = Instance.new("UIGradient")
            uiGradient.Rotation = rotation2
            uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(0.2, 1), NumberSequenceKeypoint.new(0.8, 1), NumberSequenceKeypoint.new(1, 0.4)})
            uiGradient.Parent = parent
        end

        local ui4 = UI.new("TextButton", {Name = "Turn", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, Size = UDim2.fromScale(1, 1), ZIndex = zIndex + 5, Parent = ui})
        local chips = UI.new("Frame", {Name = "Chips", Position = udim2FromOffset(12, 12), Size = udim2FromOffset(300, 28), ZIndex = zIndex + 6, (UI.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui})
        local corner = UI.new("Frame", {Name = "Corner", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), Size = udim2FromOffset(200, 28), ZIndex = zIndex + 6, (UI.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = ui})
        local foot = UI.new("Frame", {Name = "Foot", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -12, 1, -12), Size = udim2FromOffset(200, 46), ZIndex = zIndex + 6, Parent = ui})
        local v35 = {OnModel = nil, Frame = ui, Chips = chips, Corner = corner, Foot = foot, Viewport = ui3, Camera = camera}
        local v36 = nil
        local count = 0
        local v38 = CFrame.new()
        local v39 = 2
        local v40 = 1
        local v41 = 2
        local rotationY = -0.5235987755982988
        local v43 = 0.42
        local v44 = false
        local x = 0
        local timestamp = 0
        local v47 = 1
        local timestamp2 = os.clock()
        local v49 = nil
        local v50 = 400
        local v51 = 360

        local function frameCamera()
            --[[
              name: frameCamera
              line: 130
              upvalues:
                camera (copy, index: 1)
                v47 (ref,  index: 2)
                v41 (ref,  index: 3)
                v40 (ref,  index: 4)
                v39 (ref,  index: 5)
            ]]
            local v53 = math.tan((math.rad(camera.FieldOfView / 2)))
            local v54 = math.max((v41 / math.sin((math.atan(v53 * v47)))) * 1.1, ((v40 / v53) * 1.25) + (v41 * 0.35), v39 * 1.4)
            camera.CFrame = CFrame.lookAt(Vector3.new(0, 0.24192190170288086, 0.9702957272529602) * v54, Vector3.new(0, 0, 0))
        end

        function v35.Model(a55)
            --[[
              name: Model
              line: 142
              upvalues:
                v36 (ref, index: 1)
            ]]
            return v36
        end

        function v35.Clear(a56)
            --[[
              name: Clear
              line: 146
              upvalues:
                count (ref,  index: 1)
                v36 (ref,  index: 2)
                v49 (ref,  index: 3)
                v23 (copy, index: 4)
            ]]
            count += 1

            if v36 then
                v36:Destroy()
                v36 = nil
            end

            if v49 then
                v49()
                v49 = nil
            end

            v23:Clear()
        end

        function v35.Show(a57, a58, a59)
            --[[
              name: Show
              line: 159
              upvalues:
                count (ref,  index: 1)
                WeaponIcon (copy, index: 2)
                Skins (copy, index: 3)
                v38 (ref,  index: 4)
                v39 (ref,  index: 5)
                v40 (ref,  index: 6)
                v41 (ref,  index: 7)
                v36 (ref,  index: 8)
                rotationY (ref,  index: 9)
                v43 (ref,  index: 10)
                ui3 (copy, index: 11)
                frameCamera (copy, index: 12)
                UI (copy, index: 13)
                v35 (copy, index: 14)
            ]]
            count += 1
            local v60 = count

            task.spawn(
                function()
                    --[[
                      line: 162
                      upvalues:
                        a59 (copy, index: 1)
                        WeaponIcon (copy, index: 2)
                        a58 (copy, index: 3)
                        v60 (copy, index: 4)
                        count (ref,  index: 5)
                        Skins (copy, index: 6)
                        v38 (ref,  index: 7)
                        v39 (ref,  index: 8)
                        v40 (ref,  index: 9)
                        v41 (ref,  index: 10)
                        v36 (ref,  index: 11)
                        rotationY (ref,  index: 12)
                        v43 (ref,  index: 13)
                        ui3 (copy, index: 14)
                        frameCamera (copy, index: 15)
                        UI (copy, index: 16)
                        v35 (copy, index: 17)
                    ]]
                    local parent
                    local v62
                    local v63

                    if a59 then
                        WeaponIcon.Preload(a58, a59, 6)
                    end

                    if v60 ~= count then
                        return
                    end

                    local v64 = Skins.Source(a58, a59, false)
                    if not v64 then
                        return
                    end

                    local v65 = v64:Clone()

                    if a59 then
                        Skins.Apply(v65, a59, false)
                    end

                    if v65:IsA("Model") then
                        parent = v65
                    else
                        parent = Instance.new("Model")

                        for _, child in v65:GetChildren() do
                            child.Parent = parent
                        end

                        v65:Destroy()
                    end

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true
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
                    local v71 = {}

                    for _, descendant in parent:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            table.insert(v71, {descendant, descendant.Parent})
                            descendant.Parent = parent2
                        end
                    end

                    if #v71 == 0 then
                        parent2:Destroy()
                        parent:Destroy()

                        return
                    end

                    local boundingBox, vector3 = parent2:GetBoundingBox()

                    for _, v77 in v71 do
                        v77[1].Parent = v77[2]
                    end

                    parent2:Destroy()
                    local v78 = {{boundingBox.RightVector, vector3.X}, {boundingBox.UpVector, vector3.Y}, {boundingBox.LookVector, vector3.Z}}
                    local v79 = v78[1]
                    v62 = v79

                    for _, v81 in v78 do
                        local v82 = v81[2]

                        if v62[2] < v82 then
                            v62 = v81
                        end
                    end

                    local v83 = v62[1]

                    if 0.8 < math.abs((v83:Dot(Vector3.new(0, 1, 0)))) then
                        local v84

                        for _, v86 in v78 do
                            if v86 ~= v62 then
                                if v84 then
                                    local v87 = v86[2]

                                    if not (v84[2] < v87) then
                                        continue
                                    end
                                end

                                v84 = v86
                            end
                        end

                        v83 = v84[1]
                    end

                    local vector32 = Vector3.new(v83.X, 0, v83.Z)

                    if vector32.Magnitude < 0.01 then
                        vector32 = Vector3.new(1, 0, 0)
                    end

                    local unit = vector32.Unit
                    v38 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, Vector3.new(0, 1, 0)):Inverse() * (CFrame.new(-boundingBox.Position) * parent:GetPivot())
                    v39 = math.max(vector3.X, vector3.Y, vector3.Z) * 0.5
                    local v90 = 0
                    v63 = v90

                    for _, v92 in v78 do
                        v63 += math.abs((v92[1]:Dot(Vector3.new(0, 1, 0)))) * v92[2]
                    end

                    v40 = v63 * 0.5
                    v41 = math.sqrt((math.max(0.01, ((vector3.X * vector3.X) + (vector3.Y * vector3.Y) + (vector3.Z * vector3.Z)) - (v63 * v63)))) * 0.5

                    if v60 == count then
                        if v36 then
                            v36:Destroy()
                        end

                        v36 = parent
                        rotationY = -0.5235987755982988
                        v43 = 0.42
                        parent:PivotTo(CFrame.Angles(0, rotationY, 0) * v38)
                        parent.Parent = ui3
                        frameCamera()
                        UI.Pop(ui3, 0.9)

                        if const onModel = v35.OnModel then
                            task.spawn(onModel, parent, a58, a59)
                        end
                    else
                        parent:Destroy()
                    end
                end
            )
        end

        function v35.SetColor(a94, startValue, a96)
            --[[
              name: SetColor
              line: 266
              upvalues:
                v17 (copy, index: 1)
                colors (copy, index: 2)
                UI (copy, index: 3)
                v18 (copy, index: 4)
                v19 (copy, index: 5)
                v20 (copy, index: 6)
                v21 (copy, index: 7)
                v16 (copy, index: 8)
                v49 (ref,  index: 9)
                v23 (copy, index: 10)
                v50 (ref,  index: 11)
                v51 (ref,  index: 12)
            ]]
            local imageTransparency
            local v98 = a96 or 0
            v17.Color = ColorSequence.new(startValue:Lerp(colors.Inset, 0.72), colors.Inset)
            UI.Tween(v18, TweenInfo.new(0.4), {ImageColor3 = startValue})
            v19.ImageColor3 = startValue
            v20.ImageColor3 = startValue
            v21.ImageColor3 = startValue

            if not (3 <= v98) then
                imageTransparency = 0.92
            else
                imageTransparency = 0.88
            end

            v19.ImageTransparency = imageTransparency
            v20.ImageTransparency = not (3 <= v98) and 0.95 or 0.92
            v16.Color = startValue
            v16.Transparency = 0.55

            if v49 then
                v49()
                v49 = nil
            end

            local v99 = not (3 <= v98) and 5 or 8
            v49 = v23:Emit(v99, {mode = "box", kind = "sparkle", size = 24, speed = 22, grav = -26, drag = 0.4, lifeMin = 1.4, lifeMax = 2.6, box = Vector2.new(v50 * 0.7, v51 * 0.45), at = Vector2.new(0, 0), color = startValue, white = startValue:Lerp(Color3.new(1, 1, 1), 0.6)})
        end

        function v35.Layout(a100, a101: number, a102: number, a103)
            --[[
              name: Layout
              line: 297
              upvalues:
                v50 (ref,  index: 1)
                v51 (ref,  index: 2)
                ui (copy, index: 3)
                udim2FromOffset (copy, index: 4)
                ui3 (copy, index: 5)
                v18 (copy, index: 6)
                v19 (copy, index: 7)
                v20 (copy, index: 8)
                ui2 (copy, index: 9)
                v21 (copy, index: 10)
                chips (copy, index: 11)
                corner (copy, index: 12)
                v47 (ref,  index: 13)
                frameCamera (copy, index: 14)
            ]]
            v50 = a101
            v51 = a102
            ui.Size = udim2FromOffset(a101, a102)
            local v104 = (a103 or 28) + 8
            local v105 = math.max(60, (a102 - v104) - 8)
            local v106 = v104 + v105 / 2
            ui3.Position = UDim2.new(0.5, 0, 0, v106)
            ui3.Size = udim2FromOffset(a101, v105)
            v18.Position = UDim2.new(0.5, 0, 0, v106)
            v19.Position = UDim2.new(0.5, 0, 0, v106)
            v20.Position = UDim2.new(0.5, 0, 0, v106)
            ui2.Position = UDim2.new(0.5, 0, 0, v106)
            v21.Position = UDim2.new(0.5, 0, 0, v104 + (v105 * 0.86))
            local v107 = math.max(a101, a102) * 1.6
            v19.Size = udim2FromOffset(v107, v107)
            v20.Size = udim2FromOffset(v107 * 0.82, v107 * 0.82)
            v18.Size = udim2FromOffset(a101 * 1.2, v105 * 1.1)
            v21.Size = udim2FromOffset(a101 * 0.85, (math.max(30, a102 * 0.11)))
            chips.Size = udim2FromOffset(math.max(100, a101 - 24), a103 or 28)
            corner.Size = udim2FromOffset(math.max(100, (math.floor(a101 * 0.5))), a103 or 28)
            v47 = a101 / math.max(1, v105)
            frameCamera()
        end

        runService.RenderStepped:Connect(
            function(deltaTime: number)
                --[[
                  line: 322
                  upvalues:
                    v36 (ref,  index: 1)
                    ui (copy, index: 2)
                    v14 (copy, index: 3)
                    v44 (ref,  index: 4)
                    v43 (ref,  index: 5)
                    rotationY (ref,  index: 6)
                    timestamp2 (copy, index: 7)
                    v39 (ref,  index: 8)
                    v38 (ref,  index: 9)
                    v19 (copy, index: 10)
                    v20 (copy, index: 11)
                ]]
                local v109 = v36

                if not v109 or not ui.Parent or not v14() then
                    return
                end

                if not v44 then
                    v43 += ((0.42 - v43) * math.min(1, deltaTime * 1.6))
                    rotationY += (v43 * deltaTime)
                end

                local y = math.sin((os.clock() - timestamp2) * 1.3) * v39 * 0.03
                v109:PivotTo(CFrame.new(0, y, 0) * CFrame.Angles(0, rotationY, 0) * v38)
                v19.Rotation += (deltaTime * 6)
                v20.Rotation -= (deltaTime * 3.5)
            end
        )

        ui4.InputBegan:Connect(
            function(a111)
                --[[
                  line: 338
                  upvalues:
                    v44 (ref, index: 1)
                    x (ref, index: 2)
                    timestamp (ref, index: 3)
                    v43 (ref, index: 4)
                ]]
                if a111.UserInputType == Enum.UserInputType.MouseButton1
                    or a111.UserInputType == Enum.UserInputType.Touch
                then
                    v44 = true
                    x = a111.Position.X
                    timestamp = os.clock()
                    v43 = 0
                end
            end
        )

        userInputService.InputChanged:Connect(
            function(input: InputObject)
                --[[
                  line: 346
                  upvalues:
                    v44 (ref, index: 1)
                    x (ref, index: 2)
                    rotationY (ref, index: 3)
                    v43 (ref, index: 4)
                    timestamp (ref, index: 5)
                ]]
                if v44
                    and (input.UserInputType == Enum.UserInputType.MouseMovement
                        or input.UserInputType == Enum.UserInputType.Touch)
                then
                    local v113 = input.Position.X - x
                    x = input.Position.X
                    local timestamp2 = os.clock()
                    local v115 = math.rad(v113 * 0.45)
                    rotationY += v115
                    v43 = math.clamp(v115 / math.max(0.008333333333333333, timestamp2 - timestamp), -12, 12)
                    timestamp = timestamp2
                end
            end
        )

        userInputService.InputEnded:Connect(
            function(input: InputObject)
                --[[
                  line: 357
                  upvalues:
                    v44 (ref, index: 1)
                    timestamp (ref, index: 2)
                    v43 (ref, index: 3)
                ]]
                if v44
                    and (input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.Touch)
                then
                    v44 = false

                    if 0.1 < os.clock() - timestamp then
                        v43 = 0
                    end
                end
            end
        )

        return v35
    end)
}