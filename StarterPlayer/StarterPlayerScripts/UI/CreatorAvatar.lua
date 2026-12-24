local function onHead(a2, a3)
    --[[
      name: onHead
      line: 282
    ]]
    local handle = a2:FindFirstChild("Handle")

    if not handle or not handle:IsA("BasePart") then
        return false
    end

    for _, child in handle:GetChildren() do
        if child:IsA("JointInstance") then
            if child.Part0 ~= a3 and child.Part1 ~= a3 then
                continue
            end

            return true
        end
    end

    local v7 = (handle.Position - a3.Position).Magnitude < a3.Size.Magnitude
    return v7
end

local contentProvider = game:GetService("ContentProvider")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local runService = game:GetService("RunService")
local Skins = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Skins"))
local R15Anim = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("R15Anim"))
local v15 = {}
local color3FromRGB = Color3.fromRGB
local color = color3FromRGB(35, 167, 199)
local color32 = color3FromRGB(166, 226, 236)
local color2 = color3FromRGB(214, 236, 242)
local color3 = color3FromRGB(8, 11, 16)
local color33 = color3FromRGB(1, 28, 48)
local ambient = color3FromRGB(140, 150, 168)
local lightColor = color3FromRGB(255, 248, 240)
local v24 = {ForceField = true, Sound = true, BillboardGui = true, SurfaceGui = true, ProximityPrompt = true, Highlight = true, SelectionBox = true, ClickDetector = true, Fire = true, Smoke = true, Sparkles = true, BodyGyro = true, BodyPosition = true, BodyVelocity = true, AlignPosition = true, AlignOrientation = true, LinearVelocity = true, AngularVelocity = true, VectorForce = true}
local v25 = {scythe = "Scythe_Hold", crossbow = "Crossbow_Aim", musket = "Crossbow_Aim", blunderbuss = "Crossbow_Aim", katana = "Katana_Hold", gauntlets = "Gauntlets_Hold", short_bow = "Hold_Bow", longbow = "Hold_Bow", spear = "Hold_Spear", bronze_sword = "Hold_Sword", obsidian_dagger = "Hold_Sword", battle_axe = "Hold_Heavy", war_club = "Hold_Heavy", twin_hatchets = "Hatchets_Hold", flintlock = "Pistol_Hold"}
v15.HERO = table.freeze({anim = "Katana_Slash3", at = 0.5, joints = {Root = {0, 15, 0, -0.5}, Waist = {-6, 10, 0}, Neck = {10, 0, 0}, RightHip = {35, 0, 12}, RightKnee = {-45, 0, 0}, RightAnkle = {22, 0, 0}, LeftHip = {-30, 0, -12}, LeftKnee = {-35, 0, 0}, LeftAnkle = {17, 0, 0}}})

local function arm(parent, a28)
    --[[
      name: arm
      line: 66
      upvalues:
        Skins (copy, index: 1)
        replicatedStorage (copy, index: 2)
    ]]
    local v29 = Skins.Get(a28)
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("Weapons")
    local child = v29 and instance and instance:FindFirstChild(v29.weapon)
    local v32 = parent:FindFirstChild("RightHand") or parent:FindFirstChild("Right Arm")

    if not child or not v32 or not v32:IsA("BasePart") then
        return nil
    end

    local v33 = child:Clone()
    pcall(Skins.Apply, v33, a28, false)
    local handle = v33:FindFirstChild("Handle")

    if not handle or not handle:IsA("BasePart") then
        v33:Destroy()
        return nil
    end

    for _, descendant in v33:GetDescendants() do
        if descendant:IsA("LuaSourceContainer")
            or descendant:IsA("Sound")
            or descendant:IsA("ParticleEmitter")
            or descendant:IsA("Light")
            or descendant:IsA("Beam")
            or descendant:IsA("Trail")
        then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = false
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.Massless = true
            descendant.CastShadow = false
        end
    end

    for _, descendant in v33:GetDescendants() do
        if descendant:IsA("WeldConstraint") then
            local part0 = descendant.Part0
            local part1 = descendant.Part1

            if part0 and part1 then
                local weld = Instance.new("Weld")
                weld.Part0 = part0
                weld.Part1 = part1
                weld.C0 = part0.CFrame:ToObjectSpace(part1.CFrame)
                weld.Parent = part1
            end

            descendant:Destroy()
        end
    end

    local grip = Instance.new("Weld")
    grip.Name = "Grip"
    grip.Part0 = v32
    grip.Part1 = handle
    local rightGripAttachment = v32:FindFirstChild("RightGripAttachment")
    local rightGripAttachment2 = handle:FindFirstChild("RightGripAttachment")
    grip.C0 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then rightGripAttachment.CFrame else CFrame.new(0, -v32.Size.Y / 2, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
    grip.C1 = if rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then rightGripAttachment2.CFrame else CFrame.identity
    grip.Parent = handle
    v33.Name = "Weapon"
    v33.Parent = parent

    return v33
end

local v45 = {}
local v46 = {}
local v47 = {}

local function snapshot(userId)
    --[[
      name: snapshot
      line: 123
      upvalues:
        v47 (copy, index: 1)
        v46 (copy, index: 2)
        v45 (copy, index: 3)
        players (copy, index: 4)
        v24 (copy, index: 5)
    ]]
    local v50
    local v51 = nil
    local v52

    if userId then
        while v47[userId] do
            task.wait()
        end

        v52 = v46[userId]

        if v52 then
            return v52.model:Clone(), v52.idle
        end

        v47[userId] = true
        local v53 = v45[userId]

        for index = 1, 3 do
            if v53 then
                break
            end

            if 1 < index then
                task.wait(0.6)
            end

            local success, humanoidDescription = pcall(
                function()
                    --[[
                      line: 141
                      upvalues:
                        players (copy, index: 1)
                        userId (copy, index: 2)
                    ]]
                    return players:GetHumanoidDescriptionFromUserId(userId)
                end
            )

            if success and humanoidDescription then
                v45[userId] = humanoidDescription
                v53 = humanoidDescription
            end
        end

        if v53 then
            local success, humanoidModel = pcall(
                function()
                    --[[
                      line: 150
                      upvalues:
                        players (copy, index: 1)
                        v53 (ref,  index: 2)
                    ]]
                    return players:CreateHumanoidModelFromDescription(v53, Enum.HumanoidRigType.R15)
                end
            )

            if success and humanoidModel then
                v51 = humanoidModel
            end
        end

        v47[userId] = nil
    end

    local v59 = v51 ~= nil

    if not v51 and userId then
        return nil, nil
    end

    if not v51 then
        local localPlayer = players.LocalPlayer
        local character = localPlayer and localPlayer.Character

        if not character
            or not character.Parent
            or not character:FindFirstChildOfClass("Humanoid")
            or not character:FindFirstChild("HumanoidRootPart")
            or not character:FindFirstChild("Head")
        then
            return nil, nil
        end

        local archivable = character.Archivable
        character.Archivable = true
        local success
        success, v51 = pcall(
            function()
                --[[
                  line: 172
                  upvalues:
                    character (copy, index: 1)
                ]]
                return character:Clone()
            end
        )
        character.Archivable = archivable

        if not success or not v51 then
            return nil, nil
        end
    end

    local v64 = v51
    local v65 = nil
    local animate = v64:FindFirstChild("Animate")

    if const idle = animate and animate:FindFirstChild("idle") then
        v50 = v65

        for _, child in idle:GetChildren() do
            if child:IsA("Animation") and child.AnimationId ~= "" then
                v50 = child.AnimationId
                break
            end
        end
    else
        v50 = v65
    end

    for _, tag in v64:GetTags() do
        v64:RemoveTag(tag)
    end

    for v72 in v64:GetAttributes() do
        v64:SetAttribute(v72, nil)
    end

    for _, descendant in v64:GetDescendants() do
        if descendant.Parent then
            local v75

            if descendant:IsA("ParticleEmitter") then
                v75 = descendant:FindFirstAncestorOfClass("Accessory") == nil
            elseif descendant:IsA("Trail") then
                v75 = descendant:FindFirstAncestorOfClass("Accessory") == nil
            elseif descendant:IsA("Beam") then
                v75 = descendant:FindFirstAncestorOfClass("Accessory") == nil
            else
                v75 = descendant:IsA("Light")
                v75 = v75 and descendant:FindFirstAncestorOfClass("Accessory") == nil
            end

            if descendant:IsA("LuaSourceContainer") or descendant:IsA("Tool") or v24[descendant.ClassName] or v75 then
                descendant:Destroy()
            elseif descendant:IsA("BasePart") then
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.CastShadow = false
                descendant.LocalTransparencyModifier = 0
            elseif descendant:IsA("Decal") then
                descendant.LocalTransparencyModifier = 0
            end
        end
    end

    for _, descendant in v64:GetDescendants() do
        if descendant:IsA("AnimationConstraint") or descendant:IsA("RigidConstraint") then
            local attachment0 = descendant.Attachment0
            local attachment1 = descendant.Attachment1
            local parent = attachment0 and attachment0.Parent
            local parent2 = attachment1 and attachment1.Parent

            if not attachment0
                or not attachment1
                or not parent
                or not parent2
                or not parent:IsA("BasePart")
                or not parent2:IsA("BasePart")
            then
                descendant:Destroy()
            else
                local jointInstance = if descendant:IsA("AnimationConstraint") then Instance.new("Motor6D") else Instance.new("Weld")
                jointInstance.Name = descendant.Name
                jointInstance.Part0 = parent
                jointInstance.Part1 = parent2
                jointInstance.C0, jointInstance.C1 = attachment0.CFrame, attachment1.CFrame
                jointInstance.Parent = parent2
                descendant:Destroy()
            end
        elseif descendant:IsA("BallSocketConstraint")
            or descendant:IsA("HingeConstraint")
            or descendant:IsA("NoCollisionConstraint")
        then
            descendant:Destroy()
        elseif descendant:IsA("Motor6D") then
            descendant.Transform = CFrame.identity
        end
    end

    local humanoid = v64:FindFirstChildOfClass("Humanoid")
    pcall(
        function()
            --[[
              line: 236
              upvalues:
                humanoid (copy, index: 1)
            ]]
            humanoid.EvaluateStateMachine = false
        end
    )
    humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    humanoid.BreakJointsOnDeath = false
    local humanoidRootPart = v64:FindFirstChild("HumanoidRootPart")
    humanoidRootPart.Anchored = true
    humanoidRootPart.Transparency = 1

    if const tribesHull = v64:FindFirstChild("TribesHull") then
        tribesHull:Destroy()
    end

    v64.Name = "Creator"
    local v86 = v50
        or humanoid.RigType ~= Enum.HumanoidRigType.R6 and "rbxassetid://507766666"
        or "rbxassetid://180435571"

    if userId and v59 then
        v46[userId] = {model = v64:Clone(), idle = v86}
    end

    return v64, v86
end

function v15.Preload(userId, a88)
    --[[
      name: Preload
      line: 258
      upvalues:
        snapshot (copy, index: 1)
        arm (copy, index: 2)
        replicatedStorage (copy, index: 3)
        contentProvider (copy, index: 4)
    ]]
    local parent = snapshot(userId)
    local v90 = {"rbxassetid://97800992243662"}

    if parent then
        if a88 then
            pcall(arm, parent, a88)
        end

        table.insert(v90, parent)
    end

    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("VFX")

    for _, childName in {"TanqrSkeleton", "TanqrSkull"} do
        if const child = instance and instance:FindFirstChild(childName) then
            table.insert(v90, child)
        end
    end

    pcall(contentProvider.PreloadAsync, contentProvider, v90)

    if parent then
        parent:Destroy()
    end
end

local function inkOf(descendant, parent: Model)
    --[[
      name: inkOf
      line: 296
      upvalues:
        color3 (copy, index: 1)
    ]]
    local v98 = descendant:Clone()

    for _, child in v98:GetChildren() do
        if child:IsA("SpecialMesh") then
            child.TextureId = ""
        else
            child:Destroy()
        end
    end

    pcall(
        function()
            --[[
              line: 305
              upvalues:
                v98 (copy, index: 1)
            ]]
            v98.TextureID = ""
        end
    )
    v98.Color = color3
    v98.Material = Enum.Material.SmoothPlastic
    v98.Reflectance = 0
    v98.Transparency = 0
    v98.Anchored = true
    v98.CFrame = descendant.CFrame
    v98.Parent = parent
end

local v101 = {Torso = "UpperTorso", ["Left Arm"] = "LeftUpperArm", ["Right Arm"] = "RightUpperArm", ["Left Leg"] = "LeftUpperLeg", ["Right Leg"] = "RightUpperLeg"}

local function fit(instance: Instance?, worldPivot, a105)
    --[[
      name: fit
      line: 320
    ]]
    local v106 = instance:GetAttribute("Size")

    if typeof(v106) ~= "Vector3" then
        local _
        _, v106 = instance:GetBoundingBox()
    end

    local vector3 = Vector3.new(a105.X / math.max(v106.X, 0.001), a105.Y / math.max(v106.Y, 0.001), a105.Z / math.max(v106.Z, 0.001))
    local pivot = instance:GetPivot()

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") then
            local v112 = pivot:ToObjectSpace(descendant.CFrame)
            local rotation = v112.Rotation
            local v114 = rotation.RightVector * vector3
            local v115 = rotation.UpVector * vector3
            local v116 = -rotation.LookVector * vector3
            descendant.Size *= Vector3.new(math.abs((v114.X + v114.Y) + v114.Z), math.abs((v115.X + v115.Y) + v115.Z), (math.abs((v116.X + v116.Y) + v116.Z)))
            descendant.CFrame = (worldPivot * CFrame.new(v112.Position * vector3)) * rotation
        end
    end

    instance.WorldPivot = worldPivot
end

local function boneFor(descendant)
    --[[
      name: boneFor
      line: 339
      upvalues:
        replicatedStorage (copy, index: 1)
        v101 (copy, index: 2)
        fit (copy, index: 3)
    ]]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("VFX")
    local tanqrSkeleton = instance and instance:FindFirstChild("TanqrSkeleton")
    local instance2 = tanqrSkeleton
    if instance2 then
        local v122 = v101[descendant.Name] or descendant.Name
        instance2 = tanqrSkeleton:FindFirstChild(v122)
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

    fit(instance3, descendant.CFrame, descendant.Size * 0.96)

    return instance3
end

local function frame(properties)
    --[[
      name: frame
      line: 357
    ]]
    local frame = Instance.new("Frame")
    frame.BorderSizePixel = 0

    for v129, v130 in properties do
        frame[v129] = v130
    end

    return frame
end

function v15.new(parent, options)
    --[[
      name: new
      line: 366
      upvalues:
        ambient (copy, index: 1)
        lightColor (copy, index: 2)
        color3FromRGB (copy, index: 3)
        color32 (copy, index: 4)
        snapshot (copy, index: 5)
        arm (copy, index: 6)
        Skins (copy, index: 7)
        v25 (copy, index: 8)
        replicatedStorage (copy, index: 9)
        contentProvider (copy, index: 10)
        R15Anim (copy, index: 11)
        color (copy, index: 12)
        tweenService (copy, index: 13)
        inkOf (copy, index: 14)
        boneFor (copy, index: 15)
        color2 (copy, index: 16)
        color33 (copy, index: 17)
        runService (copy, index: 18)
        players (copy, index: 19)
    ]]
    local pose
    local v134 = options or {}
    local number = tonumber(v134.zIndex) or 1
    local number2 = tonumber(v134.yaw) or 18
    local number3 = tonumber(v134.fill) or 0.9
    local v138 = {Name = "CreatorAvatar", BackgroundTransparency = 1, ZIndex = number, Parent = parent}
    local frame = Instance.new("Frame")
    frame.BorderSizePixel = 0

    for v140, v141 in v138 do
        frame[v140] = v141
    end

    local function vpf(name: string, zIndex: number)
        --[[
          name: vpf
          line: 372
          upvalues:
            ambient (copy, index: 1)
            lightColor (copy, index: 2)
            frame (copy, index: 3)
        ]]
        local viewportFrame = Instance.new("ViewportFrame")
        viewportFrame.Name = name
        viewportFrame.BackgroundTransparency = 1
        viewportFrame.Size = UDim2.fromScale(1, 1)
        viewportFrame.ZIndex = zIndex
        viewportFrame.Ambient = ambient
        viewportFrame.LightColor = lightColor
        viewportFrame.LightDirection = Vector3.new(-0.44999998807907104, -1, -0.699999988079071)
        viewportFrame.Parent = frame
        return viewportFrame
    end

    local body = Instance.new("ViewportFrame")
    body.Name = "Body"
    body.BackgroundTransparency = 1
    body.Size = UDim2.fromScale(1, 1)
    body.ZIndex = number
    body.Ambient = ambient
    body.LightColor = lightColor
    body.LightDirection = Vector3.new(-0.44999998807907104, -1, -0.699999988079071)
    body.Parent = frame

    if typeof(v134.ambient) == "Color3" then
        body.Ambient = v134.ambient
    end

    local zIndex = number + 1
    local skull = Instance.new("ViewportFrame")
    skull.Name = "Skull"
    skull.BackgroundTransparency = 1
    skull.Size = UDim2.fromScale(1, 1)
    skull.ZIndex = zIndex
    skull.Ambient = ambient
    skull.LightColor = lightColor
    skull.LightDirection = Vector3.new(-0.44999998807907104, -1, -0.699999988079071)
    skull.Parent = frame
    skull.Ambient = color3FromRGB(200, 210, 215)
    skull.LightColor = color3FromRGB(255, 255, 255)
    local v149 = {Name = "Fx", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = number + 2, Parent = frame}
    local parent2 = Instance.new("Frame")
    parent2.BorderSizePixel = 0

    for v151, v152 in v149 do
        local v153 = v152
        parent2[v151] = v153
    end

    local flash = Instance.new("ImageLabel")
    flash.Name = "Flash"
    flash.BackgroundTransparency = 1
    flash.Image = "rbxassetid://97800992243662"
    flash.ImageColor3 = color32
    flash.ImageTransparency = 1
    flash.AnchorPoint = Vector2.new(0.5, 0.5)
    flash.ZIndex = number + 2
    flash.Parent = parent2

    local currentCamera = Instance.new("Camera")
    currentCamera.FieldOfView = 24
    currentCamera.Parent = body
    body.CurrentCamera = currentCamera
    local currentCamera2 = Instance.new("Camera")
    currentCamera2.FieldOfView = 24
    currentCamera2.Parent = skull
    skull.CurrentCamera = currentCamera2
    local parent3 = Instance.new("WorldModel")
    parent3.Parent = body
    local v158 = {Ready = false, Loaded = false, Frame = frame}
    local v159 = true
    local v160 = false
    local v161 = nil
    local head = nil
    local humanoidRootPart = nil
    local v164 = CFrame.identity
    local v165 = nil
    local speed = 1

    if type(v134.pose) ~= "table" then
        pose = nil
    else
        pose = v134.pose
    end

    local instance = Instance.new("NumberValue")

    instance.Changed:Connect(
        function(value: number)
            --[[
              line: 424
              upvalues:
                humanoidRootPart (ref, index: 1)
                v164 (ref, index: 2)
            ]]
            if humanoidRootPart and humanoidRootPart.Parent then
                humanoidRootPart.CFrame = v164 * CFrame.new(0, 0, value * 0.35) * CFrame.Angles(math.rad(value * 9), 0, (math.rad(value * -3)))
            end
        end
    )

    local function build()
        --[[
          name: build
          line: 430
          upvalues:
            snapshot (copy, index: 1)
            v134 (copy, index: 2)
            number2 (copy, index: 3)
            arm (copy, index: 4)
            Skins (copy, index: 5)
            v25 (copy, index: 6)
            parent3 (copy, index: 7)
            v164 (ref,  index: 8)
            v158 (copy, index: 9)
            number3 (copy, index: 10)
            currentCamera (copy, index: 11)
            currentCamera2 (copy, index: 12)
            replicatedStorage (copy, index: 13)
            v165 (ref,  index: 14)
            v161 (ref,  index: 15)
            head (ref,  index: 16)
            humanoidRootPart (ref,  index: 17)
            contentProvider (copy, index: 18)
            R15Anim (copy, index: 19)
            pose (copy, index: 20)
        ]]
        local parent, animationId = snapshot((tonumber(v134.userId)))
        if not parent then
            return false
        end

        local weapon
        local head2 = parent:FindFirstChild("Head")
        local humanoidRootPart2 = parent:FindFirstChild("HumanoidRootPart")
        local humanoid = parent:FindFirstChildOfClass("Humanoid")
        parent:PivotTo(CFrame.Angles(0, math.pi + math.rad(number2), 0))
        local childName = nil

        if type(v134.weapon) ~= "string" then
            weapon = nil
        else
            weapon = v134.weapon
        end

        if weapon and arm(parent, weapon) then
            local v177 = Skins.Get(weapon)
            childName = v177 and v25[v177.weapon]
        end

        parent.Parent = parent3
        v164 = humanoidRootPart2.CFrame

        v158._frame = function()
            --[[
              line: 450
              upvalues:
                parent (copy, index: 1)
                humanoidRootPart2 (copy, index: 2)
                humanoid (copy, index: 3)
                head2 (copy, index: 4)
                number3 (copy, index: 5)
                v134 (copy, index: 6)
                currentCamera (copy, index: 7)
                currentCamera2 (copy, index: 8)
            ]]
            local v178 = math.huge

            for _, v180 in {"LeftFoot", "RightFoot", "Left Leg", "Right Leg"} do
                if const v181 = parent:FindFirstChild(v180) then
                    if not v181:IsA("BasePart") then
                        continue
                    end

                    v178 = math.min(v178, v181.Position.Y - (v181.Size.Y / 2))
                end
            end

            local v182 = if v178 < math.huge then v178 else humanoidRootPart2.Position.Y - (humanoidRootPart2.Size.Y / 2) - humanoid.HipHeight
            local v183 = head2.Position.Y + head2.Size.Y * 0.75
            local v184 = math.max(2, v183 - v182)
            local z = (v184 / number3) / 2 / 0.21255656167002213
            local vector3 = Vector3.new(humanoidRootPart2.Position.X, (v182 + v183) / 2, humanoidRootPart2.Position.Z)

            if tonumber(v134.top) then
                local v187 = v184 / number3
                vector3 = Vector3.new(humanoidRootPart2.Position.X, (v183 + (v187 * tonumber(v134.top))) - (v187 / 2), humanoidRootPart2.Position.Z)
            elseif v134.feet then
                local v188 = v184 / number3
                vector3 = Vector3.new(humanoidRootPart2.Position.X, (v182 - (v188 * 0.02)) + (v188 / 2), humanoidRootPart2.Position.Z)
            end

            currentCamera.CFrame = CFrame.lookAt(vector3 + Vector3.new(0, 0, z), vector3)
            currentCamera2.CFrame = currentCamera.CFrame
        end

        local v189 = humanoidRootPart2.Position.Y - (humanoidRootPart2.Size.Y / 2) - humanoid.HipHeight
        local v190 = head2.Position.Y + head2.Size.Y * 0.75
        local v191 = math.max(2, v190 - v189)
        local z = (v191 / number3) / 2 / 0.21255656167002213
        local vector3 = Vector3.new(humanoidRootPart2.Position.X, (v189 + v190) / 2, humanoidRootPart2.Position.Z)

        if tonumber(v134.top) then
            local v194 = v191 / number3
            vector3 = Vector3.new(humanoidRootPart2.Position.X, (v190 + (v194 * tonumber(v134.top))) - (v194 / 2), humanoidRootPart2.Position.Z)
        elseif v134.feet then
            local v195 = v191 / number3
            vector3 = Vector3.new(humanoidRootPart2.Position.X, (v189 - (v195 * 0.02)) + (v195 / 2), humanoidRootPart2.Position.Z)
        end

        currentCamera.CFrame = CFrame.lookAt(vector3 + Vector3.new(0, 0, z), vector3)
        currentCamera2.CFrame = currentCamera.CFrame
        local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator")
        animator.Parent = humanoid
        local animations = replicatedStorage:FindFirstChild("Assets")
            and replicatedStorage.Assets:FindFirstChild("Animations")
        v191 = childName and animations and animations:FindFirstChild(childName)

        if v191 and v191:IsA("Animation") then
            pcall(
                function()
                    --[[
                      line: 495
                      upvalues:
                        animator (copy, index: 1)
                        v191 (copy, index: 2)
                        v165 (ref,  index: 3)
                    ]]
                    local v198 = animator:LoadAnimation(v191)
                    v198.Looped = true
                    v198:Play(0)
                    v165 = v198
                end
            )
        elseif animationId then
            pcall(
                function()
                    --[[
                      line: 502
                      upvalues:
                        animationId (copy, index: 1)
                        animator (copy, index: 2)
                        v165 (ref,  index: 3)
                    ]]
                    local animation = Instance.new("Animation")
                    animation.AnimationId = animationId

                    local v200 = animator:LoadAnimation(animation)
                    v200.Looped = true
                    v200:Play(0)
                    v165 = v200
                end
            )
        end

        v161 = parent
        head = head2
        humanoidRootPart = humanoidRootPart2
        v158.Ready = true

        task.spawn(
            function()
                --[[
                  line: 513
                  upvalues:
                    contentProvider (copy, index: 1)
                    parent (copy, index: 2)
                    v158 (copy, index: 3)
                ]]
                pcall(contentProvider.PreloadAsync, contentProvider, {parent})
                v158.Loaded = true
            end
        )

        if type(v134.moves) == "table" then
            if v165 then
                v165:Stop(0)
                v165 = nil
            end

            local driver = R15Anim.new(parent)
            driver:SetBase(v134.moves[v134.base or "guard"])
            driver:Start()
            v158.Driver = driver

            task.defer(
                function()
                    --[[
                      line: 528
                      upvalues:
                        driver (copy, index: 1)
                        v158 (copy, index: 2)
                        v164 (ref,  index: 3)
                        humanoidRootPart2 (copy, index: 4)
                    ]]
                    driver:Step(0)
                    v158._frame()
                    v164 = humanoidRootPart2.CFrame
                end
            )
        end

        if pose then
            local joints = pose.joints

            if type(joints) == "table" then
                for _, descendant in parent:GetDescendants() do
                    local joint = joints[descendant.Name]

                    if descendant:IsA("Motor6D") and joint then
                        descendant.C0 = descendant.C0 * CFrame.new(0, joint[4] or 0, (joint[5] or 0)) * CFrame.Angles(math.rad((joint[1]
                            or 0)), math.rad((joint[2] or 0)), (math.rad(joint[3] or 0)))
                    end
                end
            end

            task.spawn(
                function()
                    --[[
                      line: 547
                      upvalues:
                        v158 (copy, index: 1)
                        pose (copy, index: 2)
                        v164 (ref,  index: 3)
                        humanoidRootPart2 (copy, index: 4)
                    ]]
                    task.wait(0.3)
                    v158:Play(pose.anim, {fade = 0, freeze = pose.at})
                    task.wait()
                    v158._frame()
                    v164 = humanoidRootPart2.CFrame
                end
            )
        end

        return true
    end

    local function project(position)
        --[[
          name: project
          line: 559
          upvalues:
            frame (copy, index: 1)
            currentCamera (copy, index: 2)
        ]]
        local absoluteSize = frame.AbsoluteSize
        local objectSpacePosition = currentCamera.CFrame:PointToObjectSpace(position)
        local v210 = math.tan((math.rad(currentCamera.FieldOfView / 2)))
        local v211 = math.max(-objectSpacePosition.Z, 0.01)
        local v212 = objectSpacePosition.Y / (v211 * v210)
        local v213 = objectSpacePosition.X / (v211 * v210 * (absoluteSize.X / math.max(absoluteSize.Y, 1)))

        return Vector2.new(((v213 + 1) / 2) * absoluteSize.X, (1 - v212) / 2 * absoluteSize.Y)
    end

    local function bolt(vector2: Vector2, vector22: Vector2, a217: number, a218: number, a219)
        --[[
          name: bolt
          line: 571
          upvalues:
            frame (copy, index: 1)
            color (copy, index: 2)
            color32 (copy, index: 3)
            number (copy, index: 4)
            parent2 (copy, index: 5)
        ]]
        local absoluteSize = frame.AbsoluteSize
        local vector23 = vector22 - vector2
        local magnitude = vector23.Magnitude

        if magnitude < 1 then
            return
        end

        local vector24 = Vector2.new(-vector23.Y, vector23.X) / magnitude
        local v224 = {vector2}

        for index = 1, a217 - 1 do
            table.insert(v224, (vector2 + (vector23 * (index / a217))) + ((((vector24 * (math.random() - 0.5)) * magnitude) / a217) * 1.1))
        end

        table.insert(v224, vector22)

        for index = 1, #v224 - 1 do
            local vector25 = v224[index]
            local vector26 = v224[index + 1]
            local v229 = vector26 - vector25
            local v230 = a218 * (1 - ((index / #v224) * 0.45))

            for index2 = 1, 2 do
                local backgroundColor3
                local v233 = index2 == 1
                local v234 = {Name = "Bolt", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(((vector25.X + vector26.X) / 2) / absoluteSize.X, (vector25.Y + vector26.Y) / 2 / absoluteSize.Y)}
                local udim2FromScale = UDim2.fromScale
                local v236 = (v229.Magnitude + v230) / absoluteSize.X
                local v237 = if v233 then v230 * 3.2 else v230
                v234.Size = udim2FromScale(v236, v237 / absoluteSize.Y)
                v234.Rotation = math.deg((math.atan2(v229.Y, v229.X)))

                if v233 then
                    backgroundColor3 = color
                else
                    backgroundColor3 = color32
                end

                v234.BackgroundColor3 = backgroundColor3
                v234.BackgroundTransparency = v233 and 0.55 or 0
                v234.ZIndex = number + 2
                v234.Parent = parent2
                local parent = Instance.new("Frame")
                parent.BorderSizePixel = 0

                for v239, v240 in v234 do
                    parent[v239] = v240
                end

                local uiCorner = Instance.new("UICorner")
                uiCorner.CornerRadius = UDim.new(1, 0)
                uiCorner.Parent = parent
                table.insert(a219, parent)
            end
        end
    end

    function v158.Zap(a242, a243, a244)
        --[[
          name: Zap
          line: 611
          upvalues:
            v160 (ref,  index: 1)
            v159 (ref,  index: 2)
            v161 (ref,  index: 3)
            head (ref,  index: 4)
            humanoidRootPart (ref,  index: 5)
            v134 (copy, index: 6)
            frame (copy, index: 7)
            project (copy, index: 8)
            bolt (copy, index: 9)
            flash (copy, index: 10)
            tweenService (copy, index: 11)
            body (copy, index: 12)
            color32 (copy, index: 13)
            color3FromRGB (copy, index: 14)
            lightColor (copy, index: 15)
            ambient (copy, index: 16)
            instance (copy, index: 17)
            v165 (ref,  index: 18)
            v158 (copy, index: 19)
            inkOf (copy, index: 20)
            boneFor (copy, index: 21)
            color2 (copy, index: 22)
            skull (copy, index: 23)
            parent3 (copy, index: 24)
            replicatedStorage (copy, index: 25)
            color33 (copy, index: 26)
            color (copy, index: 27)
            currentCamera (copy, index: 28)
            speed (ref,  index: 29)
        ]]
        if v160 or not v159 or not v161 or not head or not humanoidRootPart then
            return
        end

        local head2 = head
        local v246 = v161
        v160 = true

        if v134.onZap then
            task.spawn(v134.onZap)
        end

        local absoluteSize = frame.AbsoluteSize
        local vector2 = project(head2.Position)

        task.spawn(
            function()
                --[[
                  line: 623
                  upvalues:
                    vector2 (copy, index: 1)
                    absoluteSize (copy, index: 2)
                    bolt (copy, index: 3)
                ]]
                local vector22 = Vector2.new(vector2.X + (((math.random() - 0.5) * absoluteSize.X) * 0.35), -absoluteSize.Y * 0.08)

                for _ = 1, 3 do
                    local v251 = {}
                    bolt(vector22, vector2, 9, math.max(3, absoluteSize.Y * 0.012), v251)

                    for _ = 1, 3 do
                        local v253 = math.rad((math.random(20, 160)))
                        local v254 = absoluteSize.Y * (0.05 + (math.random() * 0.05))
                        bolt(vector2, vector2 + (Vector2.new(math.cos(v253), (math.sin(v253))) * v254), 4, math.max(2, absoluteSize.Y * 0.005), v251)
                    end

                    task.wait(0.05)

                    for _, frame in v251 do
                        frame:Destroy()
                    end
                end
            end
        )

        flash.Position = UDim2.fromScale(vector2.X / absoluteSize.X, vector2.Y / absoluteSize.Y)
        flash.Size = UDim2.fromScale((absoluteSize.Y * 0.45) / absoluteSize.X, 0.45)
        flash.ImageTransparency = 0.05
        local propertyTable = {ImageTransparency = 1}
        tweenService:Create(flash, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable):Play()
        body.LightColor = color32
        body.Ambient = color3FromRGB(70, 140, 165)
        local propertyTable2 = {LightColor = lightColor, Ambient = ambient}
        tweenService:Create(body, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable2):Play()
        local propertyTable3 = {Value = 1}
        tweenService:Create(instance, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable3):Play()

        task.delay(
            0.05,
            function()
                --[[
                  line: 649
                  upvalues:
                    v159 (ref,  index: 1)
                    head2 (copy, index: 2)
                    v160 (ref,  index: 3)
                    v165 (ref,  index: 4)
                    v158 (copy, index: 5)
                    inkOf (copy, index: 6)
                    v246 (copy, index: 7)
                    boneFor (copy, index: 8)
                    color2 (copy, index: 9)
                    skull (copy, index: 10)
                    parent3 (copy, index: 11)
                    replicatedStorage (copy, index: 12)
                    color33 (copy, index: 13)
                    color (copy, index: 14)
                    currentCamera (copy, index: 15)
                    a243 (copy, index: 16)
                    speed (ref,  index: 17)
                    a244 (copy, index: 18)
                    v134 (copy, index: 19)
                    tweenService (copy, index: 20)
                    instance (copy, index: 21)
                ]]
                if not v159 or not head2.Parent then
                    v160 = false
                    return
                end

                local instance2

                if v165 then
                    v165:AdjustSpeed(0)
                end

                if v158.Driver then
                    v158.Driver:Freeze(true)
                end

                local v261 = {}
                local ink = Instance.new("Model")
                ink.Name = "Ink"

                local bones = Instance.new("Model")
                bones.Name = "Bones"

                for _, descendant in v246:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        if descendant.Name == "HumanoidRootPart" then
                            continue
                        end

                        if descendant.Transparency < 1 and not descendant:FindFirstAncestor("Weapon") then
                            local v266 = descendant.Parent == v246
                            ;(function(descendant)
                                --[[
                                  name: hide
                                  line: 664
                                  upvalues:
                                    v261 (copy, index: 1)
                                    inkOf (copy, index: 2)
                                    ink (copy, index: 3)
                                ]]
                                table.insert(v261, {descendant, descendant.Transparency})
                                inkOf(descendant, ink)
                                descendant.Transparency = 1

                                for _, child in descendant:GetChildren() do
                                    if child:IsA("Decal") then
                                        table.insert(v261, {child, child.Transparency})
                                        child.Transparency = 1
                                    end
                                end
                            end)(descendant)

                            if v266 then
                                if descendant == head2 then
                                    continue
                                end

                                local instance3 = boneFor(descendant)
                                if not instance3 then
                                    continue
                                end

                                instance3.Parent = bones
                            end
                        end
                    end
                end

                for _, descendant in bones:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true
                        descendant.Color = color2
                        descendant.Material = Enum.Material.SmoothPlastic
                    end
                end

                bones.Parent = skull
                ink.Parent = parent3
                local v273 = nil
                local assets = replicatedStorage:FindFirstChild("Assets")
                local vfx = assets and assets:FindFirstChild("VFX")

                if const tanqrSkull = vfx and vfx:FindFirstChild("TanqrSkull") then
                    if tanqrSkull:IsA("Model") then
                        local tanqrSkull2 = tanqrSkull:Clone()
                        local v279 = if const specialMesh = head2:FindFirstChildOfClass("SpecialMesh") then head2.Size.Y * specialMesh.Scale.Y else math.min(head2.Size.Y, head2.Size.X * 1.1)
                        tanqrSkull2:ScaleTo(v279 * 0.84 / (tonumber(tanqrSkull2:GetAttribute("Height")) or 1))
                        tanqrSkull2:PivotTo(head2.CFrame * CFrame.new(0, -0.03 * v279, 0))

                        for _, descendant in tanqrSkull2:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                descendant.Anchored = true
                                descendant.Color = if descendant.Name == "Bone" then color2 else color33
                                descendant.Material = Enum.Material.SmoothPlastic
                            end
                        end

                        local bone = tanqrSkull2:FindFirstChild("Bone")

                        if bone and bone:IsA("BasePart") then
                            local rim = bone:Clone()
                            rim.Name = "Rim"
                            rim.Size = bone.Size * 1.12
                            rim.Color = color
                            rim.Material = Enum.Material.Neon
                            rim.CFrame = bone.CFrame + ((bone.Position - currentCamera.CFrame.Position).Unit * 0.08)
                            rim.Parent = tanqrSkull2
                        end

                        tanqrSkull2.Parent = skull
                        instance2 = tanqrSkull2
                    else
                        instance2 = v273
                    end
                else
                    instance2 = v273
                end

                task.delay(
                    (a243 or 0.3),
                    function()
                        --[[
                          line: 732
                          upvalues:
                            v261 (copy, index: 1)
                            ink (copy, index: 2)
                            bones (copy, index: 3)
                            instance2 (ref,  index: 4)
                            v165 (ref,  index: 5)
                            speed (ref,  index: 6)
                            v158 (copy, index: 7)
                            a244 (copy, index: 8)
                            v134 (copy, index: 9)
                            tweenService (copy, index: 10)
                            instance (copy, index: 11)
                            v160 (ref,  index: 12)
                        ]]
                        for _, v285 in v261 do
                            pcall(
                                function()
                                    --[[
                                      line: 734
                                      upvalues:
                                        v285 (copy, index: 1)
                                    ]]
                                    v285[1].Transparency = v285[2]
                                end
                            )
                        end

                        ink:Destroy()
                        bones:Destroy()

                        if instance2 then
                            instance2:Destroy()
                        end

                        if v165 then
                            v165:AdjustSpeed(speed)
                        end

                        if v158.Driver then
                            v158.Driver:Freeze(false)

                            if a244 and v134.moves and v134.moves.struck then
                                v158.Driver:Play(v134.moves.struck, 0.04)
                            end
                        end

                        local propertyTable = {Value = 0}
                        tweenService:Create(instance, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
                        task.wait(0.5)
                        v160 = false
                    end
                )
            end
        )
    end

    function v158.Play(a287, childName: string, options)
        --[[
          name: Play
          line: 761
          upvalues:
            v158 (copy, index: 1)
            v134 (copy, index: 2)
            v161 (ref,  index: 3)
            replicatedStorage (copy, index: 4)
            v165 (ref,  index: 5)
            speed (ref,  index: 6)
            v159 (ref,  index: 7)
            pose (copy, index: 8)
        ]]
        local v290 = options or {}
        local driver = v158.Driver

        if driver and type(v134.moves) == "table" and v134.moves[childName] then
            if v290.freeze then
                driver:Pose(v134.moves[childName], v290.freeze)
                return 0
            elseif const v292 = v134.moves.TRAIL and v134.moves.TRAIL[childName] then
                v158:Trail({delay = v292[1], dur = v292[2] - v292[1], color = v158.TrailColor, life = v158.TrailLife})
            end

            return driver:Play(v134.moves[childName], v290.fade)
        end

        local v293 = v161
        local humanoid = v293 and v293:FindFirstChildOfClass("Humanoid")
        local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
        local animations = replicatedStorage:FindFirstChild("Assets")
            and replicatedStorage.Assets:FindFirstChild("Animations")
        local child = animations and animations:FindFirstChild(childName)

        if not animator or not child or not child:IsA("Animation") then
            return 0
        end

        local success, result = pcall(
            function()
                --[[
                  line: 783
                  upvalues:
                    animator (copy, index: 1)
                    child (copy, index: 2)
                ]]
                return animator:LoadAnimation(child)
            end
        )

        if not success or not result then
            return 0
        end

        local fade
        result.Looped = v290.looped == true
        result.Priority = Enum.AnimationPriority.Action4

        if v290.freeze then
            fade = 0
        else
            fade = v290.fade or 0.08
        end

        for _, playingAnimationTrack in animator:GetPlayingAnimationTracks() do
            if playingAnimationTrack ~= result then
                playingAnimationTrack:Stop(fade)
            end
        end

        result:Play(fade, 1, v290.speed or 1)
        v165 = result
        speed = v290.speed or 1
        local timestamp = os.clock()

        while result.Length <= 0 and os.clock() - timestamp < 2 do
            task.wait()
        end

        if v290.freeze then
            result.TimePosition = result.Length * v290.freeze
            result:AdjustWeight(1, 0)
            result:AdjustSpeed(0)
            speed = 0
        elseif not result.Looped then
            result.Stopped:Once(
                function()
                    --[[
                      line: 811
                      upvalues:
                        v159 (ref,  index: 1)
                        v165 (ref,  index: 2)
                        result (copy, index: 3)
                        pose (copy, index: 4)
                        v158 (copy, index: 5)
                    ]]
                    if v159 and v165 == result and pose then
                        v158:Play(pose.anim, {fade = 0.15, freeze = pose.at})
                    end
                end
            )
        end

        return result.Length / math.max(v290.speed or 1, 0.01)
    end

    function v158.Silhouette(a304, a305, a306)
        --[[
          name: Silhouette
          line: 820
          upvalues:
            body (copy, index: 1)
        ]]
        local imageColor3

        if a305 then
            imageColor3 = a306 or Color3.new(0, 0, 0)
        else
            imageColor3 = Color3.new(1, 1, 1)
        end

        body.ImageColor3 = imageColor3
    end

    function v158.Tip(a308)
        --[[
          name: Tip
          line: 824
          upvalues:
            v161 (ref,  index: 1)
            frame (copy, index: 2)
            project (copy, index: 3)
        ]]
        local v309 = v161
        local weapon = v309 and v309:FindFirstChild("Weapon")

        if not weapon or not weapon:IsA("Model") or frame.AbsoluteSize.X < 2 then
            return nil
        end

        local descendant
        local rightHand = v309:FindFirstChild("RightHand")
        local magnitude = -1

        for _, descendant2 in weapon:GetDescendants() do
            if descendant2:IsA("BasePart") then
                if not rightHand then
                    continue
                end

                local magnitude2 = (descendant2.Position - rightHand.Position).Magnitude

                if not (magnitude < magnitude2) then
                    continue
                end

                magnitude, descendant = magnitude2, descendant2
            end
        end

        if not descendant then
            return nil
        end

        return project(descendant.Position) / frame.AbsoluteSize
    end

    function v158.Trail(a317, options)
        --[[
          name: Trail
          line: 852
          upvalues:
            v161 (ref,  index: 1)
            parent3 (copy, index: 2)
            v159 (ref,  index: 3)
            runService (copy, index: 4)
        ]]
        local v319 = v161
        local weapon = v319 and v319:FindFirstChild("Weapon")
        local rightHand = v319 and v319:FindFirstChild("RightHand")

        if not weapon or not rightHand or not rightHand:IsA("BasePart") then
            return
        end

        local worldSpacePoint
        local maxMagnitude = -1

        for _, descendant in weapon:GetDescendants() do
            if descendant:IsA("BasePart") then
                local v326 = descendant.Size / 2

                for _, vector3 in {Vector3.new(1, 1, 1), Vector3.new(-1, 1, 1), Vector3.new(1, -1, 1), Vector3.new(1, 1, -1), Vector3.new(-1, -1, 1), Vector3.new(-1, 1, -1), Vector3.new(1, -1, -1), Vector3.new(-1, -1, -1)} do
                    local worldSpacePoint2 = descendant.CFrame:PointToWorldSpace(v326 * vector3)
                    local magnitude = (worldSpacePoint2 - rightHand.Position).Magnitude

                    if maxMagnitude < magnitude then
                        maxMagnitude, worldSpacePoint = magnitude, worldSpacePoint2
                    end
                end
            end
        end

        if not worldSpacePoint then
            return
        end

        local objectSpacePoint = rightHand.CFrame:PointToObjectSpace(worldSpacePoint)
        local width = options.width or 0.32
        local v333 = {1 - width, 1 - (width * 0.55), 1 - (width * 0.18), 1}
        local v334 = options.color or Color3.fromRGB(120, 220, 245)
        local life = options.life or 0.16
        local v336 = {v334, v334:Lerp(Color3.new(1, 1, 1), 0.3), Color3.new(1, 1, 1)}
        local v337 = {0.6, 0.25, 0}
        local trail = Instance.new("Folder")
        trail.Name = "Trail"
        trail.Parent = parent3
        local v339 = {}

        local function wedge(a341, a342, a343, color, a345)
            --[[
              name: wedge
              line: 890
              upvalues:
                trail (copy, index: 1)
                v339 (ref,  index: 2)
            ]]
            local v346 = false
            local v347 = a342 - a341
            local v348 = a343 - a341
            local v349 = a343 - a342
            local v350 = v347:Dot(v347)
            local v351 = v348:Dot(v348)
            local v352 = v349:Dot(v349)

            if not (v351 < v350) then
                v346 = true
            elseif not (v352 < v350) then
                v346 = true
            else
                a341, a343 = a343, a341
            end

            if v346 and v352 < v351 and v350 < v351 then
                a342, a341 = a341, a342
            end

            local v353 = a342 - a341
            local v354 = a343 - a341
            local v355 = a343 - a342
            local v356 = v354:Cross(v353)

            if v356.Magnitude < 1e-04 or v355.Magnitude < 1e-04 then
                return
            end

            local unit = v356.Unit
            local unit2 = v355:Cross(unit).Unit
            local unit3 = v355.Unit
            local y = math.abs((v353:Dot(unit2)))

            for index = 1, 2 do
                local part = Instance.new("WedgePart")
                part.Anchored = true
                part.CanCollide = false
                part.CanQuery = false
                part.CastShadow = false
                part.Material = Enum.Material.Neon
                part.Color = color
                part.Transparency = a345

                if index == 1 then
                    part.Size = Vector3.new(0.002, y, (math.abs((v353:Dot(unit3)))))
                    part.CFrame = CFrame.fromMatrix((a341 + a342) / 2, unit, unit2, unit3)
                else
                    part.Size = Vector3.new(0.002, y, (math.abs((v354:Dot(unit3)))))
                    part.CFrame = CFrame.fromMatrix((a341 + a343) / 2, -unit, unit2, -unit3)
                end

                part.Parent = trail
                table.insert(v339, {part = part, born = os.clock(), t0 = a345})
            end
        end

        task.spawn(
            function()
                --[[
                  line: 925
                  upvalues:
                    options (copy, index: 1)
                    v319 (copy, index: 2)
                    rightHand (copy, index: 3)
                    v159 (ref,  index: 4)
                    trail (copy, index: 5)
                    v333 (copy, index: 6)
                    objectSpacePoint (copy, index: 7)
                    wedge (copy, index: 8)
                    v336 (copy, index: 9)
                    v337 (copy, index: 10)
                    v339 (ref,  index: 11)
                    life (copy, index: 12)
                    runService (copy, index: 13)
                ]]
                if options.delay and 0 < options.delay then
                    task.wait(options.delay)
                end

                local timestamp = os.clock()
                local rightShoulder = v319 and v319:FindFirstChild("RightShoulder", true)
                local rightUpperArm = v319 and v319:FindFirstChild("RightUpperArm")

                local function pivot()
                    --[[
                      name: pivot
                      line: 934
                      upvalues:
                        rightShoulder (copy, index: 1)
                        rightUpperArm (copy, index: 2)
                        rightHand (copy, index: 3)
                    ]]
                    if rightShoulder
                        and rightShoulder:IsA("Motor6D")
                        and rightUpperArm
                        and rightUpperArm:IsA("BasePart")
                    then
                        return (rightUpperArm.CFrame * rightShoulder.C1).Position
                    end

                    return rightHand.Position
                end

                local v367 = nil
                local position = nil

                while v159 and trail.Parent do
                    local timestamp2 = os.clock()

                    if timestamp2 - timestamp <= options.dur then
                        local cFrame = rightHand.CFrame
                        local position2 = if rightShoulder
                            and rightShoulder:IsA("Motor6D")
                            and rightUpperArm
                            and rightUpperArm:IsA("BasePart") then (rightUpperArm.CFrame * rightShoulder.C1).Position else rightHand.Position
                        local v372 = {}

                        for v373, v374 in v333 do
                            v372[v373] = cFrame:PointToWorldSpace(objectSpacePoint * v374)
                        end

                        if v367 and position then
                            local v375 = v367[4] - position
                            local v376 = v372[4] - position2
                            local clampedValue = math.clamp(math.ceil(math.deg((math.acos((math.clamp(v375.Unit:Dot(v376.Unit), -1, 1))))) / 5), 1, 12)

                            local function at(alpha: number)
                                --[[
                                  name: at
                                  line: 954
                                  upvalues:
                                    v372 (copy, index: 1)
                                    position (ref,  index: 2)
                                    position2 (copy, index: 3)
                                    v367 (ref,  index: 4)
                                ]]
                                if 1 <= alpha then
                                    return v372
                                end

                                local interpolatedValue = position:Lerp(position2, alpha)
                                local v381 = {}

                                for index = 1, 4 do
                                    local v383
                                    local v384 = v367[index] - position
                                    local v385 = v372[index] - position2
                                    local v386 = v384:Cross(v385)
                                    local v387 = math.acos((math.clamp(v384.Unit:Dot(v385.Unit), -1, 1)))

                                    if not (1e-05 < v386.Magnitude) then
                                        v383 = v384.Unit
                                    else
                                        v383 = CFrame.fromAxisAngle(v386.Unit, v387 * alpha):VectorToWorldSpace(v384.Unit)
                                    end

                                    v381[index] = interpolatedValue + (v383 * (v384.Magnitude + ((v385.Magnitude - v384.Magnitude) * alpha)))
                                end

                                return v381
                            end

                            local v388 = v367
                            local v389

                            for index = 1, clampedValue do
                                v389 = at(index / clampedValue)

                                for index2 = 1, 3 do
                                    wedge(v388[index2], v388[index2 + 1], v389[index2 + 1], v336[index2], v337[index2])
                                    wedge(v388[index2], v389[index2 + 1], v389[index2], v336[index2], v337[index2])
                                end

                                v388 = v389
                            end
                        end

                        v367 = v372
                        position = position2
                    end

                    local v392 = {}

                    for _, v394 in v339 do
                        local v395 = (timestamp2 - v394.born) / life

                        if not (1 <= v395) then
                            v394.part.Transparency = v394.t0 + (((1 - v394.t0) * v395) * v395)
                            table.insert(v392, v394)
                        else
                            v394.part:Destroy()
                        end
                    end

                    v339 = v392
                    local elapsedTime = timestamp2 - timestamp

                    if options.dur < elapsedTime and #v339 == 0 then
                        break
                    end

                    runService.RenderStepped:Wait()
                end

                trail:Destroy()
            end
        )
    end

    function v158.Destroy(a397)
        --[[
          name: Destroy
          line: 1002
          upvalues:
            v159 (ref,  index: 1)
            v158 (copy, index: 2)
            frame (copy, index: 3)
            instance (copy, index: 4)
        ]]
        v159 = false

        if v158.Driver then
            v158.Driver:Destroy()
        end

        frame:Destroy()
        instance:Destroy()
    end

    task.spawn(
        function()
            --[[
              line: 1012
              upvalues:
                players (copy, index: 1)
                v159 (ref,  index: 2)
                build (copy, index: 3)
                v134 (copy, index: 4)
                frame (copy, index: 5)
                v158 (copy, index: 6)
            ]]
            local _ = players.LocalPlayer
            local count = 0

            while v159 and not build() do
                count += 1

                if 30 < count then
                    return
                end

                task.wait(1)
            end

            local number = tonumber(v134.every)
            if not number then
                return
            end

            task.wait(1.6)
            local count2 = 0

            while v159 do
                local v402

                if v134.active then
                    v402 = v134.active()
                    v402 = v402 and 2 < frame.AbsoluteSize.X
                else
                    v402 = 2 < frame.AbsoluteSize.X
                end

                if v402 then
                    v158:Zap(nil, true)
                end

                task.wait(number / 2)

                if not v402 or not v158.Driver or not v159 then
                    task.wait(number / 2)
                else
                    count2 += 1
                    local v403 = count2 % 2 ~= 1 and "sweep" or "slash"
                    v158:Play(v403)
                    task.wait(number / 2)
                end
            end
        end
    )

    return v158
end

return v15