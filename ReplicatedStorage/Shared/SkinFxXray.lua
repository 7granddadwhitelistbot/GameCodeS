local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local _ = game:GetService("TweenService")
local v5 = {DELAY = 0.05, HOLD = 0.25}
local color3FromRGB = Color3.fromRGB
local color3 = color3FromRGB(35, 167, 199)
local color32 = color3FromRGB(166, 226, 236)
local color33 = color3FromRGB(206, 230, 236)
local backgroundColor3 = color3FromRGB(1, 28, 48)
local color = color3FromRGB(8, 11, 16)
local fillColor = color3FromRGB(214, 236, 242)
local v13 = {}

local function reducedMotion()
    --[[
      name: reducedMotion
      line: 47
    ]]
    local success, reducedMotionEnabled = pcall(
        function()
            --[[
              line: 48
            ]]
            return game:GetService("GuiService").ReducedMotionEnabled
        end
    )
    return success and (reducedMotionEnabled == true)
end

local function quality()
    --[[
      name: quality
      line: 54
      upvalues:
        players (copy, index: 1)
    ]]
    local instance = players.LocalPlayer
    instance = instance and instance:FindFirstChildOfClass("PlayerScripts")
    local combatQualityLevel = instance and instance:GetAttribute("CombatQualityLevel")

    if type(combatQualityLevel) ~= "string" then
        return "High"
    end

    return combatQualityLevel
end

local function sound(a21)
    --[[
      name: sound
      line: 61
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    pcall(
        function()
            --[[
              line: 62
              upvalues:
                replicatedStorage (copy, index: 1)
                a21 (copy, index: 2)
            ]]
            local Sfx = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Sfx"))

            if Sfx.Has("Skin/TanqrXray") then
                Sfx.Play("Skin/TanqrXray", a21)
            end
        end
    )
end

local function frame(parent: Frame, size: UDim2, position: UDim2, backgroundColor3: Color3, a28: number, a29: number?)
    --[[
      name: frame
      line: 70
    ]]
    local parent2 = Instance.new("Frame")
    parent2.AnchorPoint = Vector2.new(0.5, 0.5)
    parent2.Size = size
    parent2.Position = position
    parent2.BackgroundColor3 = backgroundColor3
    parent2.BorderSizePixel = 0
    parent2.ZIndex = a29 or 2

    if a28 then
        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(a28, 0)
        uiCorner.Parent = parent2
    end

    parent2.Parent = parent

    return parent2
end

local function outline(parent: Instance?, color: Color3, thickness: number)
    --[[
      name: outline
      line: 87
    ]]
    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = color
    uiStroke.Thickness = thickness
    uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke.Parent = parent
end

local function skull(parent: Frame, big: boolean)
    --[[
      name: skull
      line: 97
      upvalues:
        replicatedStorage (copy, index: 1)
        color3 (copy, index: 2)
        color33 (copy, index: 3)
        frame (copy, index: 4)
        backgroundColor3 (copy, index: 5)
        color32 (copy, index: 6)
    ]]
    local imageTransparency
    local success, UIAssets = pcall(
        function()
            --[[
              line: 98
              upvalues:
                replicatedStorage (copy, index: 1)
            ]]
            return (require(replicatedStorage:WaitForChild("Shared"):WaitForChild("UIAssets")))
        end
    )
    local tanqrSkull = success
        and type(UIAssets) == "table"
        and type(UIAssets.Fx) == "table"
        and UIAssets.Fx.TanqrSkull
        or nil
    local imageLabel = Instance.new("ImageLabel")
    imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    imageLabel.Position = UDim2.fromScale(0.5, 0.5)
    imageLabel.Size = UDim2.fromScale(1.9, 1.9)
    imageLabel.BackgroundTransparency = 1
    imageLabel.Image = "rbxassetid://120877893267841"
    imageLabel.ImageColor3 = color3

    if big then
        imageTransparency = 0.15
    else
        imageTransparency = 0.3
    end

    imageLabel.ImageTransparency = imageTransparency
    imageLabel.ZIndex = 1
    imageLabel.Parent = parent

    if type(tanqrSkull) == "string" and string.find(tanqrSkull, "^rbxassetid://%d+$") then
        local imageLabel2 = Instance.new("ImageLabel")
        imageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel2.Position = UDim2.fromScale(0.5, 0.5)
        imageLabel2.Size = UDim2.fromScale(1, 1)
        imageLabel2.BackgroundTransparency = 1
        imageLabel2.Image = tanqrSkull
        imageLabel2.ImageColor3 = color33
        imageLabel2.ZIndex = 2
        imageLabel2.Parent = parent

        return
    end

    local thickness = big and 3 or 2
    local parent2 = frame(parent, UDim2.fromScale(0.8, 0.66), UDim2.fromScale(0.5, 0.4), color33, 0.5)
    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = color3
    uiStroke.Thickness = thickness
    uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke.Parent = parent2
    local parent3 = frame(parent, UDim2.fromScale(0.5, 0.3), UDim2.fromScale(0.5, 0.74), color33, 0.3)
    local uiStroke2 = Instance.new("UIStroke")
    uiStroke2.Color = color3
    uiStroke2.Thickness = thickness
    uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke2.Parent = parent3
    local size = UDim2.fromScale(0.48, 0.14)
    local position = UDim2.fromScale(0.5, 0.64)
    local frame2 = Instance.new("Frame")
    frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    frame2.Size = size
    frame2.Position = position
    frame2.BackgroundColor3 = color33
    frame2.BorderSizePixel = 0
    frame2.ZIndex = 3
    frame2.Parent = parent

    for _, v55 in {0.35, 0.65} do
        frame(parent, UDim2.fromScale(0.22, 0.24), UDim2.fromScale(v55, 0.43), backgroundColor3, 0.5, 4)
        frame(parent, UDim2.fromScale(0.07, 0.07), UDim2.fromScale(v55, 0.43), color32, 0.5, 5)
    end

    frame(parent, UDim2.fromScale(0.08, 0.08), UDim2.fromScale(0.5, 0.58), backgroundColor3, 0.2, 4).Rotation = 45

    for index = 0, 3 do
        local size2 = UDim2.fromScale(0.03, 0.13)
        local position2 = UDim2.fromScale((index * 0.07) + 0.395, 0.75)
        local frame3 = Instance.new("Frame")
        frame3.AnchorPoint = Vector2.new(0.5, 0.5)
        frame3.Size = size2
        frame3.Position = position2
        frame3.BackgroundColor3 = backgroundColor3
        frame3.BorderSizePixel = 0
        frame3.ZIndex = 4
        frame3.Parent = parent
    end

    frame(parent, UDim2.fromScale(0.5, 0.04), UDim2.fromScale(0.5, 0.2), color32, 0.5, 4).BackgroundTransparency = 0.25
end

local function isAccessoryOfHead(child, head)
    --[[
      name: isAccessoryOfHead
      line: 145
    ]]
    local handle = child:FindFirstChild("Handle")

    if not handle or not handle:IsA("BasePart") then
        return false
    end

    for _, child2 in handle:GetChildren() do
        if not child2:IsA("Weld") and not child2:IsA("WeldConstraint") and not child2:IsA("Motor6D") then
            continue
        end

        if child2.Part0 ~= head and child2.Part1 ~= head then
            continue
        end

        return true
    end

    local v66 = (handle.Position - head.Position).Magnitude < head.Size.Magnitude
    return v66
end

local function headHeight(a68)
    --[[
      name: headHeight
      line: 160
    ]]
    local v70 = if const specialMesh = a68:FindFirstChildOfClass("SpecialMesh") then a68.Size.Y * specialMesh.Scale.Y else math.min(a68.Size.Y, a68.Size.X * 1.1)
    return (math.clamp(v70, 0.5, 4))
end

local function skull3d(head, big: boolean)
    --[[
      name: skull3d
      line: 168
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("VFX")
    local tanqrSkull = instance and instance:FindFirstChild("TanqrSkull")

    if not tanqrSkull or not tanqrSkull:IsA("Model") then
        return nil
    end

    local v76
    local tanqrSkull2 = tanqrSkull:Clone()
    local v79 = if const specialMesh = head:FindFirstChildOfClass("SpecialMesh") then head.Size.Y * specialMesh.Scale.Y else math.min(head.Size.Y, head.Size.X * 1.1)
    local clampedValue = math.clamp(v79, 0.5, 4)
    local number = tonumber(tanqrSkull2:GetAttribute("Height")) or 1.06

    if big then
        v76 = 0.84
    else
        v76 = 0.8
    end

    tanqrSkull2:ScaleTo((clampedValue * v76) / number)
    tanqrSkull2:PivotTo(head.CFrame * CFrame.new(0, clampedValue * -0.03, 0))
    tanqrSkull2.Parent = workspace.CurrentCamera

    return tanqrSkull2
end

local v82 = {Torso = "UpperTorso", ["Left Arm"] = "LeftUpperArm", ["Right Arm"] = "RightUpperArm", ["Left Leg"] = "LeftUpperLeg", ["Right Leg"] = "RightUpperLeg"}

local function fit(instance: Instance?, worldPivot, a86)
    --[[
      name: fit
      line: 197
    ]]
    local v87 = instance:GetAttribute("Size")

    if typeof(v87) ~= "Vector3" then
        local _
        _, v87 = instance:GetBoundingBox()
    end

    local vector3 = Vector3.new(a86.X / math.max(v87.X, 0.001), a86.Y / math.max(v87.Y, 0.001), a86.Z / math.max(v87.Z, 0.001))
    local pivot = instance:GetPivot()

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") then
            local v93 = pivot:ToObjectSpace(descendant.CFrame)
            local rotation = v93.Rotation
            local v95 = rotation.RightVector * vector3
            local v96 = rotation.UpVector * vector3
            local v97 = -rotation.LookVector * vector3
            local vector32 = Vector3.new(math.abs((v95.X + v95.Y) + v95.Z), math.abs((v96.X + v96.Y) + v96.Z), (math.abs((v97.X + v97.Y) + v97.Z)))
            descendant.Size *= vector32
            descendant.CFrame = (worldPivot * CFrame.new(v93.Position * vector3)) * rotation
        end
    end

    instance.WorldPivot = worldPivot
end

local function bone3d(child2)
    --[[
      name: bone3d
      line: 221
      upvalues:
        replicatedStorage (copy, index: 1)
        v82 (copy, index: 2)
        fit (copy, index: 3)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("VFX")
    local tanqrSkeleton = instance and instance:FindFirstChild("TanqrSkeleton")
    local instance2 = tanqrSkeleton
    if instance2 then
        local v104 = v82[child2.Name] or child2.Name
        instance2 = tanqrSkeleton:FindFirstChild(v104)
    end

    if not instance2 or not instance2:IsA("Model") then
        return nil
    end

    local instance3 = instance2:Clone()

    for _, child in instance3:GetChildren() do
        if child.Name == "Dark" then
            child:Destroy()
        end
    end

    fit(instance3, child2.CFrame, child2.Size * 0.96)

    return instance3
end

local function bonesOnTop(parent: Instance?, adornee: Instance?)
    --[[
      name: bonesOnTop
      line: 241
      upvalues:
        fillColor (copy, index: 1)
        color3 (copy, index: 2)
    ]]
    local tanqrXrayBones = Instance.new("Highlight")
    tanqrXrayBones.Name = "TanqrXrayBones"
    tanqrXrayBones.Adornee = adornee
    tanqrXrayBones.FillColor = fillColor
    tanqrXrayBones.FillTransparency = 0
    tanqrXrayBones.OutlineColor = color3
    tanqrXrayBones.OutlineTransparency = 0
    tanqrXrayBones.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    tanqrXrayBones.Parent = parent
end

local function relPath(a113, descendant)
    --[[
      name: relPath
      line: 259
    ]]
    local v115
    local parts = {}
    v115 = descendant

    while v115 and v115 ~= a113 do
        table.insert(parts, 1, v115.Name)
        v115 = v115.Parent
    end

    return table.concat(parts, "/")
end

local function ghostOf(instance)
    --[[
      name: ghostOf
      line: 268
    ]]
    local archivable = instance.Archivable
    instance.Archivable = true
    local success, result = pcall(
        function()
            --[[
              line: 271
              upvalues:
                instance (copy, index: 1)
            ]]
            return instance:Clone()
        end
    )
    instance.Archivable = archivable

    if not success or not result then
        return nil, function()
            --[[
              line: 276
            ]]
        end
    end

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") or descendant:IsA("Animator") or descendant:IsA("ForceField") then
            descendant:Destroy()
        elseif descendant:IsA("Humanoid") then
            descendant.EvaluateStateMachine = false
            descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            descendant.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        end
    end

    result.Name = instance.Name .. "_XrayGhost"
    local v124 = {}

    for _, descendant in instance:GetDescendants() do
        if not descendant:IsA("BasePart") and not descendant:IsA("Decal") then
            continue
        end

        local success2, localTransparencyModifier = pcall(
            function()
                --[[
                  line: 292
                  upvalues:
                    descendant (copy, index: 1)
                ]]
                return descendant.LocalTransparencyModifier
            end
        )

        if success2 and type(localTransparencyModifier) == "number" then
            table.insert(v124, {descendant, localTransparencyModifier})
            descendant.LocalTransparencyModifier = 1
        end
    end

    result.Parent = workspace
    local hasRun = false

    local function finish()
        --[[
          name: finish
          line: 303
          upvalues:
            hasRun (ref,  index: 1)
            v124 (copy, index: 2)
            result (copy, index: 3)
        ]]
        if hasRun then
            return
        end

        hasRun = true

        for _, v132 in v124 do
            pcall(
                function()
                    --[[
                      line: 309
                      upvalues:
                        v132 (copy, index: 1)
                    ]]
                    v132[1].LocalTransparencyModifier = v132[2]
                end
            )
        end

        result:Destroy()
    end

    instance.Destroying:Connect(finish)

    if const humanoid = instance:FindFirstChildOfClass("Humanoid") then
        humanoid.HealthChanged:Connect(
            function(a134)
                --[[
                  line: 319
                  upvalues:
                    finish (copy, index: 1)
                ]]
                if 0 < a134 then
                    finish()
                end
            end
        )
    end

    instance.AncestryChanged:Connect(
        function()
            --[[
              line: 325
              upvalues:
                instance (copy, index: 1)
                finish (copy, index: 2)
            ]]
            if not instance:IsDescendantOf(workspace) then
                finish()
            end
        end
    )

    task.delay(180, finish)

    return result, finish
end

local function isCorpse(instance)
    --[[
      name: isCorpse
      line: 336
    ]]
    if game:GetService("CollectionService"):HasTag(instance, "TrainingDummy") then
        return false
    end

    local humanoid = instance:FindFirstChildOfClass("Humanoid")

    if humanoid and 0 < humanoid.Health then
        return false
    end

    local v138 = instance:FindFirstChild("HumanoidRootPart") or instance.PrimaryPart
    local anchored = v138 and v138:IsA("BasePart") and v138.Anchored

    return not anchored
end

local v140 = setmetatable({}, {__mode = "k"})

function v5.Play(a141, options)
    --[[
      name: Play
      line: 353
      upvalues:
        players (copy, index: 1)
        v13 (copy, index: 2)
        v140 (copy, index: 3)
        v5 (copy, index: 4)
        relPath (copy, index: 5)
        isCorpse (copy, index: 6)
        ghostOf (copy, index: 7)
        runService (copy, index: 8)
        isAccessoryOfHead (copy, index: 9)
        bone3d (copy, index: 10)
        fillColor (copy, index: 11)
        color3 (copy, index: 12)
        color (copy, index: 13)
        skull3d (copy, index: 14)
        skull (copy, index: 15)
        replicatedStorage (copy, index: 16)
    ]]
    if typeof(a141) ~= "Instance" or not a141:IsA("Model") or not a141:IsDescendantOf(workspace) then
        return false
    end

    local localPlayer = players.LocalPlayer

    if localPlayer and localPlayer.Character == a141 or v13[a141] then
        return false
    end

    local success, reducedMotionEnabled = pcall(
        function()
            --[[
              line: 48
            ]]
            return game:GetService("GuiService").ReducedMotionEnabled
        end
    )
    local reducedMotionEnabled2 = success and reducedMotionEnabled == true
    if reducedMotionEnabled2 then
        return false
    end

    if v140[a141] then
        if os.clock() - v140[a141] < 1.5 then
            return false
        end
    end

    local timestamp = os.clock()
    v140[a141] = timestamp
    local head = a141:FindFirstChild("Head")

    if not head or not head:IsA("BasePart") then
        return false
    end

    local v149 = options or {}
    local big = v149.big == true
    local full = v149.full == true
    local v152 = tonumber(v149.delay) or v5.DELAY
    local v153 = tonumber(v149.hold) or v5.HOLD
    v13[a141] = true
    local instance = a141

    task.delay(
        v152,
        function()
            --[[
              line: 376
              upvalues:
                a141 (ref,  index: 1)
                head (ref,  index: 2)
                v13 (copy, index: 3)
                instance (copy, index: 4)
                relPath (copy, index: 5)
                isCorpse (copy, index: 6)
                ghostOf (copy, index: 7)
                runService (copy, index: 8)
                full (copy, index: 9)
                isAccessoryOfHead (copy, index: 10)
                bone3d (copy, index: 11)
                fillColor (copy, index: 12)
                color3 (copy, index: 13)
                color (copy, index: 14)
                skull3d (copy, index: 15)
                big (copy, index: 16)
                skull (copy, index: 17)
                replicatedStorage (copy, index: 18)
                v153 (copy, index: 19)
            ]]
            if not a141.Parent or not head.Parent then
                v13[instance] = nil
                return
            end

            local billboardGui
            local v156 = {}

            for _, descendant in instance:GetDescendants() do
                if descendant:IsA("BasePart") then
                    v156[relPath(instance, descendant)] = {descendant.AssemblyLinearVelocity, descendant.AssemblyAngularVelocity}
                end
            end

            local v159 = if isCorpse(instance) then ghostOf(instance) else nil
            if v159 then
                a141 = v159
                local head2 = v159:FindFirstChild("Head")

                if head2 and head2:IsA("BasePart") then
                    head = head2
                end
            end

            local v161 = {}

            for _, part in a141:GetDescendants() do
                if part:IsA("BasePart") then
                    local v164 = if v159 then v156[relPath(a141, part)] else nil
                    local v165 = {part = part, anchored = part.Anchored, cf = part.CFrame, v = if v164 then v164[1] else part.AssemblyLinearVelocity, w = if v164 then v164[2] else part.AssemblyAngularVelocity}
                    table.insert(v161, v165)
                end
            end

            for _, v167 in v161 do
                pcall(
                    function()
                        --[[
                          line: 406
                          upvalues:
                            v167 (copy, index: 1)
                        ]]
                        v167.part.Anchored = true
                    end
                )
            end

            local renderSteppedConnection = runService.RenderStepped:Connect(
                function()
                    --[[
                      line: 410
                      upvalues:
                        v161 (copy, index: 1)
                    ]]
                    for _, v170 in v161 do
                        if v170.part.Parent and v170.part.CFrame ~= v170.cf then
                            v170.part.CFrame = v170.cf
                        end
                    end
                end
            )

            local v171 = {}

            local function fade(a173, a174: number)
                --[[
                  name: fade
                  line: 420
                  upvalues:
                    v171 (copy, index: 1)
                ]]
                local success, localTransparencyModifier = pcall(
                    function()
                        --[[
                          line: 421
                          upvalues:
                            a173 (copy, index: 1)
                        ]]
                        return a173.LocalTransparencyModifier
                    end
                )

                if success and type(localTransparencyModifier) == "number" then
                    table.insert(v171, {a173, localTransparencyModifier})
                    a173.LocalTransparencyModifier = math.max(localTransparencyModifier, a174)
                end
            end

            local v177 = {}

            for _, child in head:GetChildren() do
                local child2 = child

                if child2:IsA("Decal") then
                    fade(child2, 1)
                elseif child2:IsA("SurfaceAppearance") then
                    local parent = child2.Parent
                    child2.Parent = nil

                    table.insert(
                        v177,
                        function()
                            --[[
                              line: 439
                              upvalues:
                                parent (copy, index: 1)
                                child (copy, index: 2)
                            ]]
                            if parent and parent.Parent then
                                child.Parent = parent
                            end
                        end
                    )
                end
            end

            if head:IsA("MeshPart") and head.TextureID ~= "" then
                local textureId = head.TextureID
                pcall(
                    function()
                        --[[
                          line: 448
                          upvalues:
                            head (ref, index: 1)
                        ]]
                        head.TextureID = ""
                    end
                )
                table.insert(
                    v177,
                    function()
                        --[[
                          line: 451
                          upvalues:
                            head (ref,  index: 1)
                            textureId (copy, index: 2)
                        ]]
                        pcall(
                            function()
                                --[[
                                  line: 452
                                  upvalues:
                                    head (ref,  index: 1)
                                    textureId (copy, index: 2)
                                ]]
                                head.TextureID = textureId
                            end
                        )
                    end
                )
            end

            local v183 = {}

            for _, child in a141:GetChildren() do
                if child:IsA("Accessory") then
                    if full then
                        continue
                    end

                    if not isAccessoryOfHead(child, head) then
                        continue
                    end

                    local handle = child:FindFirstChild("Handle")
                    if not handle then
                        continue
                    end

                    if handle:IsA("BasePart") and handle.Transparency < 1 then
                        table.insert(v183, handle)
                    end
                end
            end

            local v187 = {}

            if full then
                local tanqrXrayBones = Instance.new("Model")
                tanqrXrayBones.Name = "TanqrXrayBones"

                for _, child in a141:GetChildren() do
                    if child:IsA("BasePart") then
                        if child == head then
                            continue
                        end

                        if child.Name == "HumanoidRootPart" then
                            continue
                        end

                        local instance2 = bone3d(child)
                        if not instance2 then
                            continue
                        end

                        instance2.Parent = tanqrXrayBones
                    end
                end

                tanqrXrayBones.Parent = workspace.CurrentCamera
                table.insert(v187, tanqrXrayBones)
                local tanqrXrayBones2 = Instance.new("Highlight")
                tanqrXrayBones2.Name = "TanqrXrayBones"
                tanqrXrayBones2.Adornee = tanqrXrayBones
                tanqrXrayBones2.FillColor = fillColor
                tanqrXrayBones2.FillTransparency = 0
                tanqrXrayBones2.OutlineColor = color3
                tanqrXrayBones2.OutlineTransparency = 0
                tanqrXrayBones2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                tanqrXrayBones2.Parent = tanqrXrayBones
            end

            local tanqrXrayInk = Instance.new("Model")
            tanqrXrayInk.Name = "TanqrXrayInk"

            local function inkOf(a195)
                --[[
                  name: inkOf
                  line: 490
                  upvalues:
                    color (copy, index: 1)
                    tanqrXrayInk (copy, index: 2)
                    fade (copy, index: 3)
                ]]
                local v196 = a195:Clone()

                for _, child in v196:GetChildren() do
                    if child:IsA("SpecialMesh") then
                        child.TextureId = ""
                    else
                        child:Destroy()
                    end
                end

                pcall(
                    function()
                        --[[
                          line: 500
                          upvalues:
                            v196 (copy, index: 1)
                        ]]
                        v196.TextureID = ""
                    end
                )
                v196.Color = color
                v196.Material = Enum.Material.SmoothPlastic
                v196.Reflectance = 0
                v196.Transparency = 0
                v196.Anchored = true
                v196.CanCollide = false
                v196.CanQuery = false
                v196.CanTouch = false
                v196.CastShadow = false
                v196.CFrame = a195.CFrame
                v196.Parent = tanqrXrayInk
                fade(a195, 1)
            end

            if full then
                for _, descendant in a141:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        if descendant.Name ~= "HumanoidRootPart" and descendant.Transparency < 1 then
                            inkOf(descendant)
                        end
                    end
                end
            else
                inkOf(head)

                for _, v202 in v183 do
                    inkOf(v202)
                end
            end

            tanqrXrayInk.Parent = workspace.CurrentCamera
            table.insert(v187, tanqrXrayInk)
            local parent = skull3d(head, big)

            if parent then
                local instance3 = parent:FindFirstChild("Bone") or parent
                local tanqrXrayBones = Instance.new("Highlight")
                tanqrXrayBones.Name = "TanqrXrayBones"
                tanqrXrayBones.Adornee = instance3
                tanqrXrayBones.FillColor = fillColor
                tanqrXrayBones.FillTransparency = 0
                tanqrXrayBones.OutlineColor = color3
                tanqrXrayBones.OutlineTransparency = 0
                tanqrXrayBones.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                tanqrXrayBones.Parent = parent
                billboardGui = nil
            else
                local v206
                local tanqrXraySkull = Instance.new("BillboardGui")
                tanqrXraySkull.Name = "TanqrXraySkull"
                tanqrXraySkull.Adornee = head
                local v208 = math.max(head.Size.Y, 0.8)

                if big then
                    v206 = 1.05
                else
                    v206 = 0.95
                end

                local v209 = v208 * v206
                tanqrXraySkull.Size = UDim2.fromScale(v209, v209)
                tanqrXraySkull.AlwaysOnTop = true
                tanqrXraySkull.LightInfluence = 0
                tanqrXraySkull.MaxDistance = 200
                local frame = Instance.new("Frame")
                frame.Size = UDim2.fromScale(1, 1)
                frame.BackgroundTransparency = 1
                frame.Parent = tanqrXraySkull
                skull(frame, big)
                tanqrXraySkull.Parent = head
                billboardGui = tanqrXraySkull
            end

            local head3 = head

            pcall(
                function()
                    --[[
                      line: 62
                      upvalues:
                        replicatedStorage (copy, index: 1)
                        head3 (copy, index: 2)
                    ]]
                    local Sfx = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Sfx"))

                    if Sfx.Has("Skin/TanqrXray") then
                        Sfx.Play("Skin/TanqrXray", head3)
                    end
                end
            )

            local v213 = false

            local function show(a215: boolean)
                --[[
                  name: show
                  line: 558
                  upvalues:
                    v213 (ref,  index: 1)
                    v171 (copy, index: 2)
                    v187 (copy, index: 3)
                    parent (copy, index: 4)
                ]]
                if v213 then
                    return
                end

                for _, v217 in v171 do
                    pcall(
                        function()
                            --[[
                              line: 563
                              upvalues:
                                v217 (copy, index: 1)
                                a215 (copy, index: 2)
                            ]]
                            v217[1].LocalTransparencyModifier = a215 and 1 or v217[2]
                        end
                    )
                end

                local camera = workspace.CurrentCamera

                for _, model in v187 do
                    model.Parent = if a215 then camera else nil
                end

                if parent then
                    parent.Parent = if a215 then camera else nil
                end
            end

            task.delay(
                v153,
                function()
                    --[[
                      line: 577
                      upvalues:
                        show (copy, index: 1)
                        v213 (ref,  index: 2)
                        renderSteppedConnection (copy, index: 3)
                        v161 (copy, index: 4)
                        v171 (copy, index: 5)
                        v177 (copy, index: 6)
                        v187 (copy, index: 7)
                        parent (copy, index: 8)
                        billboardGui (ref,  index: 9)
                        v13 (copy, index: 10)
                        instance (copy, index: 11)
                    ]]
                    show(true)
                    v213 = true
                    renderSteppedConnection:Disconnect()

                    for _, v222 in v161 do
                        pcall(
                            function()
                                --[[
                                  line: 583
                                  upvalues:
                                    v222 (copy, index: 1)
                                ]]
                                if v222.part.Parent then
                                    v222.part.Anchored = v222.anchored

                                    if not v222.anchored then
                                        v222.part.AssemblyLinearVelocity = v222.v
                                        v222.part.AssemblyAngularVelocity = v222.w
                                    end
                                end
                            end
                        )
                    end

                    for _, v224 in v171 do
                        pcall(
                            function()
                                --[[
                                  line: 595
                                  upvalues:
                                    v224 (copy, index: 1)
                                ]]
                                v224[1].LocalTransparencyModifier = v224[2]
                            end
                        )
                    end

                    for _, v226 in v177 do
                        v226()
                    end

                    for _, model in v187 do
                        model:Destroy()
                    end

                    if parent then
                        parent:Destroy()
                    elseif billboardGui then
                        billboardGui:Destroy()
                    end

                    v13[instance] = nil
                end
            )
        end
    )

    return true
end

return v5