local players = game:GetService("Players")
local workspace = game:GetService("Workspace")
local replicatedStorage = game:GetService("ReplicatedStorage")
local shared = replicatedStorage:WaitForChild("Shared")
local Skins = require(shared:WaitForChild("Skins"))
local v6 = {}
local localPlayer = players.LocalPlayer
local color = Color3.fromRGB(26, 32, 52)
local v9 = nil

local function ids()
    --[[
      name: ids
      line: 29
      upvalues:
        v9 (ref,  index: 1)
        localPlayer (copy, index: 2)
    ]]
    if v9 == nil then
        v9 = false

        pcall(
            function()
                --[[
                  line: 32
                  upvalues:
                    localPlayer (copy, index: 1)
                    v9 (ref,  index: 2)
                ]]
                local v11 = localPlayer:WaitForChild("PlayerScripts", 5)
                v11 = v11 and v11:FindFirstChild("Character") and v11.Character:FindFirstChild("AnimationIds")

                if v11 then
                    local _ = v11
                    v9 = require(v11)
                end
            end
        )
    end

    return v9 or nil
end

local v13 = {}

local function animation(name)
    --[[
      name: animation
      line: 45
      upvalues:
        v13 (copy, index: 1)
        replicatedStorage (copy, index: 2)
        v9 (ref,  index: 3)
        localPlayer (copy, index: 4)
    ]]
    local animationId

    if const v17 = v13[name] then
        return v17
    end

    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("Animations")
    local child = instance and instance:FindFirstChild(name)

    if child and child:IsA("Animation") then
        v13[name] = child
        return child
    end

    if string.find(name, "^rbxassetid://") then
        animationId = name
    else
        if v9 == nil then
            v9 = false

            pcall(
                function()
                    --[[
                      line: 32
                      upvalues:
                        localPlayer (copy, index: 1)
                        v9 (ref,  index: 2)
                    ]]
                    local v20 = localPlayer:WaitForChild("PlayerScripts", 5)
                    v20 = v20 and v20:FindFirstChild("Character") and v20.Character:FindFirstChild("AnimationIds")

                    if v20 then
                        local _ = v20
                        v9 = require(v20)
                    end
                end
            )
        end

        if const v22 = v9 or nil then
            local v23 = v22.R15 and v22.R15[name] or v22.Emotes and v22.Emotes[name]
            animationId = v23
        else
            animationId = nil
        end
    end

    if not animationId then
        return nil
    end

    local animation = Instance.new("Animation")
    animation.Name = name
    animation.AnimationId = animationId
    v13[name] = animation

    return animation
end

local function collect(a26)
    --[[
      name: collect
      line: 77
    ]]
    local parts = {}

    for _, descendant in a26.model:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            table.insert(parts, descendant)
        end
    end

    a26._parts = parts
end

local function wrap(model, kind: string)
    --[[
      name: wrap
      line: 87
      upvalues:
        collect (copy, index: 1)
    ]]
    local humanoid = model:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart = model:FindFirstChild("HumanoidRootPart")
    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end

    local v36 = {weapon = nil, _vis = true, _feet = nil, model = model, root = humanoidRootPart, hum = humanoid, animator = animator, tracks = {}, kind = kind, _weapons = {}}
    collect(v36)

    return v36
end

local function prepare(a38)
    --[[
      name: prepare
      line: 112
    ]]
    for _, descendant in a38:GetDescendants() do
        if descendant:IsA("BaseScript")
            or descendant:IsA("Tool")
            or descendant:IsA("Sound")
            or descendant:IsA("ForceField")
            or descendant:IsA("BillboardGui")
            or descendant:IsA("Highlight")
        then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 0
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CanCollide = false
        end
    end

    if const humanoid = a38:FindFirstChildOfClass("Humanoid") then
        humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        humanoid.BreakJointsOnDeath = false
        humanoid.Health = humanoid.MaxHealth
        pcall(
            function()
                --[[
                  line: 129
                  upvalues:
                    humanoid (copy, index: 1)
                ]]
                humanoid.EvaluateStateMachine = false
            end
        )
    end

    if const humanoidRootPart = a38:FindFirstChild("HumanoidRootPart") then
        humanoidRootPart.Anchored = true
    end
end

local function fillLight(a44)
    --[[
      name: fillLight
      line: 140
    ]]
    local humanoidRootPart = a44:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart or not humanoidRootPart:IsA("BasePart") then
        return
    end

    local trailerFill = Instance.new("Attachment")
    trailerFill.Name = "TrailerFill"
    trailerFill.CFrame = CFrame.new(0.6, 1.4, -3.2)

    local pointLight = Instance.new("PointLight")
    pointLight.Brightness = 1.3
    pointLight.Range = 8
    pointLight.Color = Color3.fromRGB(214, 226, 255)
    pointLight.Shadows = false
    pointLight.Parent = trailerFill
    trailerFill.Parent = humanoidRootPart
end

function v6.Me(a48)
    --[[
      name: Me
      line: 157
      upvalues:
        workspace (copy, index: 1)
        localPlayer (copy, index: 2)
        prepare (copy, index: 3)
        fillLight (copy, index: 4)
        wrap (copy, index: 5)
    ]]
    local trailerHero = workspace:GetAttribute("TrailerHero")

    if type(trailerHero) == "number" then
        local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
        local trailerKit = playerGui and playerGui:FindFirstChild("TrailerKit")

        if const child = trailerKit
            and trailerKit:FindFirstChild("Cast")
            and trailerKit.Cast:FindFirstChild("Cast" .. trailerHero) then
            local trailerMe = child:Clone()
            trailerMe.Name = "TrailerMe"
            prepare(trailerMe)
            fillLight(trailerMe)
            trailerMe.Parent = a48.root

            return (wrap(trailerMe, "me"))
        end
    end

    local character = localPlayer.Character
    if not character then
        return nil
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")

    if not humanoid
        or humanoid.RigType ~= Enum.HumanoidRigType.R15
        or not character:FindFirstChild("HumanoidRootPart")
    then
        return nil
    end

    local archivable = character.Archivable
    character.Archivable = true
    local success, trailerMe = pcall(
        function()
            --[[
              line: 182
              upvalues:
                character (copy, index: 1)
            ]]
            return character:Clone()
        end
    )
    character.Archivable = archivable

    if not success or not trailerMe then
        return nil
    end

    trailerMe.Name = "TrailerMe"
    prepare(trailerMe)

    if not trailerMe:FindFirstChildOfClass("Humanoid") or not trailerMe:FindFirstChild("HumanoidRootPart") then
        trailerMe:Destroy()
        return nil
    end

    fillLight(trailerMe)
    trailerMe.Parent = a48.root

    return (wrap(trailerMe, "me"))
end

local v59 = {[21] = 1, [22] = 2, [23] = 3, [7] = 4}

local function castCopy(key)
    --[[
      name: castCopy
      line: 204
      upvalues:
        localPlayer (copy, index: 1)
        v59 (copy, index: 2)
    ]]
    local instance = localPlayer:FindFirstChildOfClass("PlayerGui")
    instance = instance and instance:FindFirstChild("TrailerKit")
    local cast = instance and instance:FindFirstChild("Cast")
    if not cast then
        return nil
    end

    local v64 = v59[key] or key % 4 + 1
    local child = cast:FindFirstChild("Cast" .. v64)

    if not child or not child:IsA("Model") then
        return nil
    end

    local success, child2 = pcall(
        function()
            --[[
              line: 216
              upvalues:
                child (copy, index: 1)
            ]]
            return child:Clone()
        end
    )

    if success and child2 then
        return child2
    end

    return nil
end

v6.castCopy = castCopy

function v6.Silhouette(a68, key, a70)
    --[[
      name: Silhouette
      line: 226
      upvalues:
        castCopy (copy, index: 1)
        prepare (copy, index: 2)
        wrap (copy, index: 3)
        color (copy, index: 4)
    ]]
    if const model2 = castCopy(key) then
        model2.Name = "TrailerCast" .. tostring(key)
        prepare(model2)

        if model2:FindFirstChildOfClass("Humanoid") and model2:FindFirstChild("HumanoidRootPart") then
            model2.Parent = a68.root
            return (wrap(model2, "cast"))
        end

        model2:Destroy()
    end

    local me = a68.me
    if not me then
        return nil
    end

    local model = me.model
    local v74 = {}

    for _, weapon in me._weapons do
        if typeof(weapon) == "Instance" and weapon.Parent then
            v74[weapon] = weapon.Parent
            weapon.Parent = nil
        end
    end

    local success, result = pcall(
        function()
            --[[
              line: 250
              upvalues:
                model (copy, index: 1)
            ]]
            return model:Clone()
        end
    )

    for v79, parent in v74 do
        v79.Parent = parent
    end

    if not success or not result then
        return nil
    end

    result.Name = "TrailerSilhouette" .. tostring(key)

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("Accessory")
            or descendant:IsA("Clothing")
            or descendant:IsA("ShirtGraphic")
            or descendant:IsA("BodyColors")
            or descendant:IsA("Decal")
            or descendant:IsA("SurfaceAppearance")
            or descendant:IsA("Texture")
        then
            descendant:Destroy()
        end
    end

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 0
            descendant.Color = color
            descendant.Material = Enum.Material.SmoothPlastic
            descendant.CastShadow = true

            if descendant:IsA("MeshPart") then
                pcall(
                    function()
                        --[[
                          line: 273
                          upvalues:
                            descendant (copy, index: 1)
                        ]]
                        descendant.TextureID = ""
                    end
                )
            end
        elseif descendant:IsA("SpecialMesh") then
            descendant.TextureId = ""
        end
    end

    local humanoidRootPart = result:FindFirstChild("HumanoidRootPart")

    if const v86 = result:FindFirstChild("UpperTorso") or humanoidRootPart then
        local rim = Instance.new("PointLight")
        rim.Name = "Rim"
        rim.Color = Color3.new(math.min(a70.R, 0.93), math.min(a70.G, 0.93), (math.min(a70.B, 0.93)))
        rim.Brightness = 0.6
        rim.Range = 8
        rim.Shadows = false
        rim.Parent = v86
    end

    local v88 = math.sin(key * 127.1) * 43758.5453
    local v89 = v88 - math.floor(v88)
    pcall(
        function()
            --[[
              line: 296
              upvalues:
                result (copy, index: 1)
                v89 (ref,  index: 2)
            ]]
            result:ScaleTo((v89 * 0.1) + 0.96)
        end
    )
    result.Parent = a68.root

    return (wrap(result, "silhouette"))
end

function v6.Corpse(a90, parent, a92)
    --[[
      name: Corpse
      line: 309
      upvalues:
        v6 (copy, index: 1)
        workspace (copy, index: 2)
    ]]
    if not a90 or type(a92) ~= "table" or type(a92.frames) ~= "table" or #a92.frames < 2 then
        return nil
    end

    local success, result = pcall(
        function()
            --[[
              line: 313
              upvalues:
                a90 (copy, index: 1)
            ]]
            return a90.model:Clone()
        end
    )

    if not success or not result then
        return nil
    end

    result.Name = a90.model.Name .. "_Corpse"

    if not result:FindFirstChild("HumanoidRootPart") then
        result:Destroy()
        return nil
    end

    local cFrame = a90.root.CFrame
    local v96 = {}
    local v97 = {}

    for v98, part in a92.parts do
        local v100 = result:FindFirstChild(part)

        if v100 and v100:IsA("BasePart") then
            v96[v100] = v98
            table.insert(v97, v100)
        end
    end

    local v101 = {}
    local v102 = {}

    for v103 in v96 do
        v102[v103] = true
    end

    local v104 = {}

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            table.insert(v104, {descendant.Part0, descendant.Part1})
        elseif descendant:IsA("RigidConstraint") then
            local attachment0 = descendant.Attachment0
            local attachment1 = descendant.Attachment1
            local parent2 = attachment0 and attachment0.Parent
            local parent3 = attachment1 and attachment1.Parent

            if not parent2 then
                continue
            end

            if not parent3 then
                continue
            end

            if parent2:IsA("BasePart") and parent3:IsA("BasePart") then
                table.insert(v104, {parent2, parent3})
            end
        end
    end

    local v111 = true

    while v111 do
        local v112
        local v113 = false
        v112 = v113

        for _, v115 in v104 do
            local v116 = v115[1]
            local v117 = v115[2]

            if v116 then
                if not v117 then
                    continue
                end

                for _, v119 in {{v116, v117}, {v117, v116}} do
                    local on = v119[1]
                    local part = v119[2]

                    if v102[on] then
                        if v102[part] then
                            continue
                        end

                        v102[part] = true
                        v112 = true
                        table.insert(v101, {part = part, on = on, off = on.CFrame:ToObjectSpace(part.CFrame)})
                    end
                end
            end
        end

        v111 = v112
    end

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("AnimationConstraint")
            or descendant:IsA("BallSocketConstraint")
            or descendant:IsA("JointInstance")
            or descendant:IsA("WeldConstraint")
            or descendant:IsA("RigidConstraint")
        then
            descendant.Enabled = false
        elseif descendant:IsA("Animator") then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    if const humanoid = result:FindFirstChildOfClass("Humanoid") then
        pcall(
            function()
                --[[
                  line: 386
                  upvalues:
                    humanoid (copy, index: 1)
                ]]
                humanoid.EvaluateStateMachine = false
            end
        )
    end

    result.Parent = parent
    v6.Visible(a90, false)
    local hz = a92.hz or 30
    local frames = a92.frames
    local partList = {}
    local cframeList = {}

    for _, v130 in v97 do
        table.insert(partList, v130)
    end

    for _, v132 in v101 do
        table.insert(partList, v132.part)
    end

    local function at(frame, key)
        --[[
          name: at
          line: 402
        ]]
        local v136
        local v137 = frame[key]
        local vector3 = Vector3.new(v137[4], v137[5], v137[6])
        local magnitude = vector3.Magnitude

        if not (1e-06 < magnitude) then
            v136 = CFrame.identity
        else
            v136 = CFrame.fromAxisAngle(vector3 / magnitude, magnitude)
        end

        return CFrame.new(v137[1], v137[2], v137[3]) * v136
    end

    local v140 = {}

    for _, v142 in v97 do
        v140[v142] = cFrame:ToObjectSpace(v142.CFrame)
    end

    local v143 = {
        model = result,
        pose = (function(a144: number)
            --[[
              name: pose
              line: 416
              upvalues:
                frames (copy, index: 1)
                hz (copy, index: 2)
                v97 (copy, index: 3)
                v96 (copy, index: 4)
                at (copy, index: 5)
                v140 (copy, index: 6)
                cFrame (copy, index: 7)
                cframeList (copy, index: 8)
                v101 (copy, index: 9)
                workspace (copy, index: 10)
                partList (copy, index: 11)
            ]]
            local v145
            local v146 = math.clamp(a144, 0, (#frames - 1) / hz) * hz
            local flooredValue = math.floor(v146)
            local v148 = math.min(flooredValue + 1, #frames - 1)
            local alpha = v146 - flooredValue
            local frame = frames[flooredValue + 1]
            local frame2 = frames[v148 + 1]
            local v152 = {}
            local v153 = 0
            v145 = v153

            for _, v155 in v97 do
                local key = v96[v155]
                local targetValue = at(frame, key):Lerp(at(frame2, key), alpha)

                if a144 < 0.12 then
                    local clampedValue = math.clamp(a144 / 0.12, 0, 1)
                    targetValue = v140[v155]:Lerp(targetValue, clampedValue * clampedValue * (3 - (clampedValue * 2)))
                end

                local v159 = cFrame * targetValue
                v152[v155] = v159
                local v160 = v145 + 1
                cframeList[v160] = v159
                v145 = v160
            end

            for _, v162 in v101 do
                local v163 = v152[v162.on]
                local _

                if not v163 then
                    _ = v162.on.CFrame
                end

                local v165 = v163 * v162.off
                v152[v162.part] = v165
                v145 += 1
                cframeList[v145] = v165
            end

            workspace:BulkMoveTo(partList, cframeList, Enum.BulkMoveMode.FireCFrameChanged)
        end)
    }
    v143.pose(0)

    return v143
end

function v6.Place(a166, a167)
    --[[
      name: Place
      line: 448
    ]]
    if not a166 then
        return
    end

    local at = a167 * CFrame.new(0, a166.hum.HipHeight + (a166.root.Size.Y / 2), 0)

    if a166._at ~= at then
        a166._at = at
        a166.model:PivotTo(at)
    end
end

function v6.Tip(a169, a170, a171: number)
    --[[
      name: Tip
      line: 459
      upvalues:
        v6 (copy, index: 1)
    ]]
    if not a169 then
        return
    end

    local v172 = a170 * CFrame.new(0, 0, 0.5) * CFrame.Angles(math.rad(a171), 0, 0) * CFrame.new(0, 0, -0.5)
    v6.Place(a169, v172)
end

function v6.Pose(a173, trackName: string, a175: number, a176)
    --[[
      name: Pose
      line: 469
      upvalues:
        animation (copy, index: 1)
    ]]
    if not a173 then
        return
    end

    local v177 = a173.tracks[trackName]

    if v177 == nil and a173.tracks[trackName] ~= false then
        if const v178 = animation(trackName) then
            local success, result = pcall(
                function()
                    --[[
                      line: 477
                      upvalues:
                        a173 (copy, index: 1)
                        v178 (copy, index: 2)
                    ]]
                    return a173.animator:LoadAnimation(v178)
                end
            )

            if success and result then
                a173.tracks[trackName] = result
                v177 = result
            end
        end

        if not v177 then
            a173.tracks[trackName] = false
            return
        end
    end

    if not v177 then
        return
    end

    local v181 = a176 or 1

    for v182, track in a173.tracks do
        if v182 ~= trackName then
            if track and track.IsPlaying then
                track:Stop(0)
            end
        end
    end

    if not v177.IsPlaying then
        v177:Play(0, v181, 0)
    end

    v177:AdjustSpeed(0)

    if 0.001 < math.abs(v177.WeightTarget - v181) then
        v177:AdjustWeight(v181, 0)
    end

    local length = v177.Length

    if 0 < length then
        local timePosition = if v177.Looped then a175 % length else math.clamp(a175, 0, length - 0.001)

        if 1e-04 < math.abs(v177.TimePosition - timePosition) then
            v177.TimePosition = timePosition
        end
    end
end

function v6.Layer(a186, a187)
    --[[
      name: Layer
      line: 518
      upvalues:
        animation (copy, index: 1)
    ]]
    if not a186 then
        return
    end

    local v188 = {}

    for _, v190 in a187 do
        v188[v190[1]] = true
    end

    for v191, track in a186.tracks do
        if not v188[v191] then
            if track and track.IsPlaying then
                track:Stop(0)
            end
        end
    end

    for _, v194 in a187 do
        local v195
        local trackKey = v194[1]
        local v197 = v194[2]
        local v198 = v194[3] or 1
        local track = a186.tracks[trackKey]

        if track == nil then
            if a186.tracks[trackKey] == false then
                v195 = track
            else
                local v200 = animation(trackKey)
                local success = false
                local result = nil

                if v200 then
                    success, result = pcall(
                        function()
                            --[[
                              line: 538
                              upvalues:
                                a186 (copy, index: 1)
                                v200 (copy, index: 2)
                            ]]
                            return a186.animator:LoadAnimation(v200)
                        end
                    )
                end

                if success and result then
                    a186.tracks[trackKey] = result
                    v195 = result
                else
                    a186.tracks[trackKey] = false
                    v195 = track
                end
            end
        else
            v195 = track
        end

        if v195 then
            local v203 = v195

            if not v203.IsPlaying then
                v203:Play(0, v198, 0)
            end

            v195:AdjustSpeed(0)

            if 0.001 < math.abs(v195.WeightTarget - v198) then
                v195:AdjustWeight(v198, 0)
            end

            local length = v195.Length

            if not (0 < length) then
                continue
            end

            local timePosition = if v195.Looped then v197 % length else math.clamp(v197, 0, length - 0.001)

            if not (1e-04 < math.abs(v195.TimePosition - timePosition)) then
                continue
            end

            v195.TimePosition = timePosition
        end
    end
end

local function weaponModel(a207, a208)
    --[[
      name: weaponModel
      line: 570
      upvalues:
        Skins (copy, index: 1)
    ]]
    local parent
    local v210 = Skins.Source(a207, a208, false)
    if not v210 then
        return nil
    end

    local v211 = v210:Clone()

    if v211:IsA("Model") then
        parent = v211
    else
        parent = Instance.new("Model")

        for _, child in v211:GetChildren() do
            child.Parent = parent
        end

        v211:Destroy()
    end

    parent.Name = "TrailerWeapon"

    if a208 then
        pcall(Skins.Apply, parent, a208, false)
    end

    for _, descendant in parent:GetDescendants() do
        if descendant:IsA("WeldConstraint") then
            if descendant.Part0 and descendant.Part1 then
                local weld = Instance.new("Weld")
                weld.Name = descendant.Name
                weld.Part0, weld.Part1 = descendant.Part0, descendant.Part1
                weld.C0 = descendant.Part0.CFrame:ToObjectSpace(descendant.Part1.CFrame)
                weld.Parent = descendant.Parent
                descendant:Destroy()
            end
        end
    end

    for _, descendant in parent:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = false
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.Massless = true
        elseif descendant:IsA("LuaSourceContainer") or descendant:IsA("Sound") then
            descendant:Destroy()
        end
    end

    return parent
end

function v6.Arm(a219, a220, a221)
    --[[
      name: Arm
      line: 614
      upvalues:
        weaponModel (copy, index: 1)
        collect (copy, index: 2)
    ]]
    local rightHand

    if not a219 then
        return
    end

    local v223 = if a220 then a220 .. "/" .. (a221 or "") else nil

    if a219._armed == v223 then
        return
    end

    a219._armed = v223

    for _, weapon in a219._weapons do
        if typeof(weapon) == "Instance" then
            weapon.Parent = nil
        end
    end

    a219.weapon = nil

    if not a220 or not v223 then
        return
    end

    local success, result, handle, trailerGrip, rightGripAttachment
    local v231
    local v232
    local v233, v234, v235, v236, v237, v238 = false, false, false, false, false, false
    local v239 = a219._weapons[v223]
    if v239 == nil then
        success, result = pcall(weaponModel, a220, a221)

        if success then
            if result then
                rightHand = a219.model:FindFirstChild("RightHand")
                handle = result:FindFirstChild("Handle", true)

                if rightHand then
                    if handle then
                        trailerGrip = Instance.new("Weld")
                        trailerGrip.Name = "TrailerGrip"
                        trailerGrip.Part0 = rightHand
                        trailerGrip.Part1 = handle
                        local rightGripAttachment2 = rightHand:FindFirstChild("RightGripAttachment")
                        rightGripAttachment = handle:FindFirstChild("RightGripAttachment", true)

                        if rightGripAttachment2 then
                            if rightGripAttachment2:IsA("Attachment") then
                                v232 = rightGripAttachment2.CFrame
                                v235 = true
                            else
                                v234 = true
                            end
                        else
                            v234 = true
                        end
                    else
                        v238 = true
                    end
                else
                    v238 = true
                end
            else
                v233 = true
            end
        else
            v233 = true
        end
    end

    if v233 then
        if not success then
            warn("[Trailer] weapon " .. tostring(v223) .. ": " .. tostring(result))
        end

        a219._weapons[v223] = false

        return
    end

    if v234 then
        v232 = CFrame.new(0, -rightHand.Size.Y / 2, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
        v235 = true
    end

    if v235 then
        trailerGrip.C0 = v232

        if rightGripAttachment then
            if rightGripAttachment:IsA("Attachment") then
                v231 = rightGripAttachment.CFrame
                v237 = true
            else
                v236 = true
            end
        else
            v236 = true
        end
    end

    if v236 then
        v231 = CFrame.identity
        v237 = true
    end

    if v237 then
        trailerGrip.C1 = v231
        trailerGrip.Parent = handle
        v238 = true
    end

    if v238 then
        a219._weapons[v223] = result
        v239 = result
    end

    if v239 then
        v239.Parent = a219.model
        a219.weapon = v239

        if a219._vis == false then
            for _, descendant in v239:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.LocalTransparencyModifier = 1
                end
            end
        end

        collect(a219)
    end
end

function v6.Visible(a243, a244)
    --[[
      name: Visible
      line: 672
    ]]
    if not a243 or a243._vis == a244 then
        return
    end

    a243._vis = a244
    local localTransparencyModifier = a244 and 0 or 1

    for _, part in a243._parts do
        if part.Parent then
            part.LocalTransparencyModifier = localTransparencyModifier
        end
    end

    for _, descendant in a243.model:GetDescendants() do
        if descendant:IsA("Light") then
            descendant.Enabled = a244
        end
    end
end

return v6