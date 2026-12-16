local collectionService = game:GetService("CollectionService")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local shared = replicatedStorage:WaitForChild("Shared")
local childName = "Weapons"
local child = require(shared:WaitForChild(childName))
local v8 = {}
local localPlayer = players.LocalPlayer
local v10 = {"LinearVelocity", "VectorForce", "AlignOrientation", "AlignPosition", "AngularVelocity", "BodyVelocity", "BodyGyro", "BodyPosition", "BodyForce", "BodyAngularVelocity", "Torque"}
local v11 = {}

for _, v13 in v10 do
    v11[v13] = true
end

local v14 = {Tool = true, ForceField = true, Highlight = true, BillboardGui = true, SurfaceGui = true, Sound = true, SelectionBox = true, ProximityPrompt = true, ClickDetector = true, Explosion = true, Fire = true, Smoke = true, Sparkles = true}

local function strip(result)
    --[[
      name: strip
      line: 101
      upvalues:
        v14 (copy, index: 1)
        v11 (copy, index: 2)
    ]]
    for _, tag in result:GetTags() do
        result:RemoveTag(tag)
    end

    for _, v20 in {"MatchId", "Team", "CombatantId", "IsBot", "Frozen", "Blocking", "ShotNonce"} do
        result:SetAttribute(v20, nil)
    end

    for _, descendant in result:GetDescendants() do
        local v23
        local v24 = false
        local className = descendant.ClassName

        if descendant:IsA("ParticleEmitter") then
            v24 = true
        elseif descendant:IsA("Trail") then
            v24 = true
        elseif descendant:IsA("Beam") then
            v24 = true
        else
            v23 = descendant:IsA("Light")

            if v23 then
                v24 = true
            end
        end

        if v24 then
            v23 = descendant:FindFirstAncestorOfClass("Accessory") == nil
        end

        if descendant:IsA("LuaSourceContainer") or v14[className] or v11[className] or v23 then
            descendant:Destroy()
        else
            for _, tag in descendant:GetTags() do
                descendant:RemoveTag(tag)
            end

            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.LocalTransparencyModifier = 0
            elseif descendant:IsA("Decal") then
                descendant.LocalTransparencyModifier = 0
            end
        end
    end
end

local function rigidJoints(result)
    --[[
      name: rigidJoints
      line: 137
    ]]
    for _, descendant in result:GetDescendants() do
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
                jointInstance.C0 = attachment0.CFrame
                jointInstance.C1 = attachment1.CFrame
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
end

local function hasBody(a38)
    --[[
      name: hasBody
      line: 164
    ]]
    local head = a38:FindFirstChild("Head")
    local v40 = a38:FindFirstChild("UpperTorso") or a38:FindFirstChild("Torso")

    return head ~= nil and head:IsA("BasePart") and v40 ~= nil and v40:IsA("BasePart")
end

function v8.Snapshot(a41)
    --[[
      name: Snapshot
      line: 172
      upvalues:
        hasBody (copy, index: 1)
        strip (copy, index: 2)
        rigidJoints (copy, index: 3)
    ]]
    if not a41.Parent then
        return nil, "gone"
    end

    if not a41:FindFirstChildOfClass("Humanoid") then
        return nil, "nohum"
    end

    if not a41:FindFirstChild("HumanoidRootPart") then
        return nil, "noroot"
    end

    if not hasBody(a41) then
        return nil, "nobody"
    end

    local archivable = a41.Archivable
    a41.Archivable = true
    local success, result = pcall(
        function()
            --[[
              line: 184
              upvalues:
                a41 (copy, index: 1)
            ]]
            return a41:Clone()
        end
    )
    a41.Archivable = archivable

    if not success or not result then
        return nil, "noclone"
    end

    if not hasBody(result) or not result:FindFirstChild("HumanoidRootPart") then
        result:Destroy()
        return nil, "noclone"
    end

    strip(result)
    rigidJoints(result)

    return result, nil
end

local function aliveWithBody(a46)
    --[[
      name: aliveWithBody
      line: 202
      upvalues:
        hasBody (copy, index: 1)
    ]]
    local humanoid = a46:FindFirstChildOfClass("Humanoid")
    return humanoid ~= nil and 0 < humanoid.Health and a46:FindFirstChild("HumanoidRootPart") ~= nil and hasBody(a46)
end

function v8.FindLive(a48)
    --[[
      name: FindLive
      line: 208
      upvalues:
        collectionService (copy, index: 1)
        players (copy, index: 2)
    ]]
    for _, combatant in collectionService:GetTagged("Combatant") do
        if combatant:IsA("Model") and combatant:GetAttribute("CombatantId") == a48 and combatant.Parent then
            return combatant
        end
    end

    local character

    for _, player in players:GetPlayers() do
        character = player.Character

        if character and character:GetAttribute("CombatantId") == a48 and character.Parent then
            return character
        end
    end

    return nil
end

local v54 = {}
local matchId = ""
local v56 = {}
local v57 = {}
local isBusy = false

local function pump()
    --[[
      name: pump
      line: 231
      upvalues:
        isBusy (ref,  index: 1)
        v56 (copy, index: 2)
        v57 (copy, index: 3)
        v8 (copy, index: 4)
        hasBody (copy, index: 5)
        v54 (copy, index: 6)
    ]]
    if isBusy then
        return
    end

    isBusy = true

    task.spawn(
        function()
            --[[
              line: 236
              upvalues:
                v56 (copy, index: 1)
                v57 (copy, index: 2)
                v8 (copy, index: 3)
                hasBody (copy, index: 4)
                v54 (copy, index: 5)
                isBusy (ref,  index: 6)
            ]]
            local v60
            v60 = v56

            while 0 < #v60 do
                local removedValue = table.remove(v60, 1)
                v57[removedValue] = nil

                if const live = v8.FindLive(removedValue) then
                    local humanoid = live:FindFirstChildOfClass("Humanoid")

                    if humanoid ~= nil
                        and 0 < humanoid.Health
                        and live:FindFirstChild("HumanoidRootPart") ~= nil
                        and hasBody(live)
                    then
                        if const v64 = v8.Snapshot(live) then
                            local v65 = v54[removedValue]
                            v54[removedValue] = v64

                            if v65 then
                                v65:Destroy()
                            end
                        end
                    end
                end

                task.wait()
                v60 = v56
            end

            isBusy = false
        end
    )
end

local function clearCache()
    --[[
      name: clearCache
      line: 259
      upvalues:
        v54 (copy, index: 1)
        v56 (copy, index: 2)
        v57 (copy, index: 3)
    ]]
    for _, v68 in v54 do
        v68:Destroy()
    end

    table.clear(v54)
    table.clear(v56)
    table.clear(v57)
end

function v8.CacheMatch()
    --[[
      name: CacheMatch
      line: 270
      upvalues:
        localPlayer (copy, index: 1)
        matchId (ref,  index: 2)
        v54 (copy, index: 3)
        v56 (copy, index: 4)
        v57 (copy, index: 5)
        collectionService (copy, index: 6)
        players (copy, index: 7)
        isBusy (ref,  index: 8)
        v8 (copy, index: 9)
        hasBody (copy, index: 10)
    ]]
    local matchId2 = localPlayer:GetAttribute("MatchId")

    if type(matchId2) ~= "string" or matchId2 == "" then
        return
    end

    if matchId2 ~= matchId then
        for _, v71 in v54 do
            v71:Destroy()
        end

        table.clear(v54)
        table.clear(v56)
        table.clear(v57)
        matchId = matchId2
    end

    local function consider(instance: Instance?)
        --[[
          name: consider
          line: 279
          upvalues:
            matchId2 (copy, index: 1)
            v57 (copy, index: 2)
            v56 (copy, index: 3)
        ]]
        if instance and instance:IsA("Model") and instance:GetAttribute("MatchId") == matchId2 then
            local combatantId = instance:GetAttribute("CombatantId")

            if type(combatantId) == "string" and combatantId ~= "" and not v57[combatantId] then
                v57[combatantId] = true
                table.insert(v56, combatantId)
            end
        end
    end

    for _, combatant in collectionService:GetTagged("Combatant") do
        consider(combatant)
    end

    for _, player in players:GetPlayers() do
        consider(player.Character)
    end

    if isBusy then
        return
    end

    isBusy = true

    task.spawn(
        function()
            --[[
              line: 236
              upvalues:
                v56 (copy, index: 1)
                v57 (copy, index: 2)
                v8 (copy, index: 3)
                hasBody (copy, index: 4)
                v54 (copy, index: 5)
                isBusy (ref,  index: 6)
            ]]
            local v79
            v79 = v56

            while 0 < #v79 do
                local removedValue = table.remove(v79, 1)
                v57[removedValue] = nil

                if const live = v8.FindLive(removedValue) then
                    local humanoid = live:FindFirstChildOfClass("Humanoid")

                    if humanoid ~= nil
                        and 0 < humanoid.Health
                        and live:FindFirstChild("HumanoidRootPart") ~= nil
                        and hasBody(live)
                    then
                        if const v83 = v8.Snapshot(live) then
                            local v84 = v54[removedValue]
                            v54[removedValue] = v83

                            if v84 then
                                v84:Destroy()
                            end
                        end
                    end
                end

                task.wait()
                v79 = v56
            end

            isBusy = false
        end
    )
end

function v8.ClearCache()
    --[[
      name: ClearCache
      line: 298
      upvalues:
        v54 (copy, index: 1)
        v56 (copy, index: 2)
        v57 (copy, index: 3)
        matchId (ref,  index: 4)
    ]]
    for _, v86 in v54 do
        v86:Destroy()
    end

    table.clear(v54)
    table.clear(v56)
    table.clear(v57)
    matchId = ""
end

local weapons = nil

local function weaponModel(childName: string)
    --[[
      name: weaponModel
      line: 306
      upvalues:
        weapons (ref,  index: 1)
        replicatedStorage (copy, index: 2)
    ]]
    if not weapons or not weapons.Parent then
        local assets = replicatedStorage:FindFirstChild("Assets")
        weapons = assets and assets:FindFirstChild("Weapons")
    end

    return weapons and weapons:FindFirstChild(childName)
end

local function makeTool(a92: string)
    --[[
      name: makeTool
      line: 314
      upvalues:
        child (copy, index: 1)
        weapons (ref,  index: 2)
        replicatedStorage (copy, index: 3)
    ]]
    local v93 = child.Get(a92)

    if not weapons or not weapons.Parent then
        local assets = replicatedStorage:FindFirstChild("Assets")
        weapons = assets and assets:FindFirstChild("Weapons")
    end

    local child3 = weapons and weapons:FindFirstChild(a92)

    if not v93 or not child3 or v93.hotbar == false then
        return nil
    end

    local parent = Instance.new("Tool")
    parent.Name = v93.name or a92
    parent.CanBeDropped = false
    parent.ManualActivationOnly = true
    parent.RequiresHandle = true
    parent:SetAttribute("WeaponId", a92)
    parent:SetAttribute("Kind", v93.kind)
    local child4 = child3:Clone()

    for _, child2 in child4:GetChildren() do
        child2.Parent = parent
    end

    child4:Destroy()
    local handle = parent:FindFirstChild("Handle")

    if not handle or not handle:IsA("BasePart") then
        parent:Destroy()
        return nil
    end

    local rightGripAttachment = handle:FindFirstChild("RightGripAttachment")

    if rightGripAttachment and rightGripAttachment:IsA("Attachment") then
        parent.Grip = rightGripAttachment.CFrame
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
        elseif descendant:IsA("LuaSourceContainer") then
            descendant:Destroy()
        end
    end

    return parent
end

local function attach(item, tool)
    --[[
      name: attach
      line: 368
    ]]
    local rightHand = item.rightHand
    local handle = tool:FindFirstChild("Handle")

    if not rightHand or not handle then
        return
    end

    if not handle:FindFirstChild("ReplayGrip") then
        local replayGrip = Instance.new("Weld")
        replayGrip.Name = "ReplayGrip"
        replayGrip.Part0 = rightHand
        replayGrip.Part1 = handle
        local rightGripAttachment = rightHand:FindFirstChild("RightGripAttachment")
        replayGrip.C0 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then rightGripAttachment.CFrame else CFrame.new(0, -rightHand.Size.Y / 2, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
        replayGrip.C1 = tool.Grip
        replayGrip.Parent = handle
    end

    tool.Parent = item.model
end

function v8.SetItem(item, itemId: string)
    --[[
      name: SetItem
      line: 389
      upvalues:
        makeTool (copy, index: 1)
        attach (copy, index: 2)
    ]]
    if item.itemId == itemId then
        return false
    elseif const tool = item.itemId and item.tools[item.itemId] then
        tool.Parent = nil
    end

    item.itemId = itemId

    if itemId then
        local tool2 = item.tools[itemId]
        if tool2 == nil then
            tool2 = makeTool(itemId) or false
            item.tools[itemId] = tool2
        end

        if tool2 then
            attach(item, tool2)
        end
    end

    return true
end

local function findPart(a119, a120)
    --[[
      name: findPart
      line: 413
    ]]
    local v121 = a119:FindFirstChild(a120)

    if v121 and v121:IsA("BasePart") then
        return v121
    end

    local v122 = a119:FindFirstChild(a120, true)

    if v122 and v122:IsA("BasePart") then
        return v122
    end

    return nil
end

local function greyCopy(a124, a125: boolean)
    --[[
      name: greyCopy
      line: 425
      upvalues:
        v8 (copy, index: 1)
    ]]
    local v126

    if not a124 then
        return nil
    end

    if a124.Parent and not a125 then
        v126 = v8.Snapshot(a124)
    else
        local success, result = pcall(
            function()
                --[[
                  line: 433
                  upvalues:
                    a124 (copy, index: 1)
                ]]
                local archivable = a124.Archivable
                a124.Archivable = true
                local v130 = a124:Clone()
                a124.Archivable = archivable

                return v130
            end
        )

        if success then
            v126 = result
        else
            v126 = nil
        end

        if v126 and a125 then
            for _, descendant in v126:GetDescendants() do
                if descendant:IsA("Tool") or descendant:IsA("Highlight") then
                    descendant:Destroy()
                end
            end
        end
    end

    if not v126 then
        return nil
    end

    for _, descendant in v126:GetDescendants() do
        if descendant:IsA("Accessory")
            or descendant:IsA("Clothing")
            or descendant:IsA("ShirtGraphic")
            or descendant:IsA("Decal") and descendant.Name ~= "face"
        then
            descendant:Destroy()
        elseif descendant:IsA("BodyColors") then
            local color3 = Color3.fromRGB(150, 150, 156)
            descendant.HeadColor3 = color3
            descendant.TorsoColor3 = color3
            descendant.LeftArmColor3 = color3
            descendant.RightArmColor3 = color3
            descendant.LeftLegColor3 = color3
            descendant.RightLegColor3 = color3
        end
    end

    return v126
end

local function standIn()
    --[[
      name: standIn
      line: 464
      upvalues:
        localPlayer (copy, index: 1)
        greyCopy (copy, index: 2)
        v54 (copy, index: 3)
    ]]
    local character = localPlayer.Character

    if const v138 = if character and character.Parent then greyCopy(character, false) else nil then
        return v138
    end

    local v139

    for _, v139 in v54 do
        return (greyCopy(v139, true))
    end

    return nil
end

local function assemble(model, index, id: string, name, team, folder)
    --[[
      name: assemble
      line: 477
    ]]
    local humanoidRootPart = model:FindFirstChild("HumanoidRootPart")
    local humanoid = model:FindFirstChildOfClass("Humanoid")

    if humanoidRootPart and humanoidRootPart:IsA("BasePart") and humanoid then
        pcall(
            function()
                --[[
                  line: 485
                  upvalues:
                    humanoid (copy, index: 1)
                ]]
                humanoid.EvaluateStateMachine = false
            end
        )
        humanoid.BreakJointsOnDeath = false
        humanoid.RequiresNeck = false

        if humanoid.MaxHealth <= 0 then
            humanoid.MaxHealth = 100
        end

        humanoid.Health = humanoid.MaxHealth
        humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        humanoidRootPart.Anchored = true
        humanoidRootPart.Transparency = 1
        local animator = humanoid:FindFirstChildOfClass("Animator")
        if not animator then
            animator = Instance.new("Animator")
            animator.Parent = humanoid
        end

        model.Name = `ReplayPuppet_{index}`
        model:SetAttribute("ReplayPuppet", id)
        model:SetAttribute("DisplayName", name)
        local parts = {}

        for _, child in model:GetChildren() do
            if child:IsA("BasePart") then
                parts[child.Name] = child
            end
        end

        local v154 = parts.RightHand or parts["Right Arm"]

        return {itemId = nil, hold = nil, visible = false, alive = true, blocking = false, loco = nil, standIn = false, src = "", liveParts = -1, index = index, id = id, name = name, team = team, model = model, root = humanoidRootPart, hum = humanoid, animator = animator, rightHand = v154, parts = parts, tools = {}, folder = folder}, nil
    end

    model:Destroy()
    local v155 = nil

    if humanoid then
        return v155, "noroot"
    end

    return v155, "nohum"
end

local function isBody(a157, a158)
    --[[
      name: isBody
      line: 540
    ]]
    if not a157:IsA("BasePart") or a157.Name == "HumanoidRootPart" or a157.Name == "TribesHull" then
        return false
    end

    local firstAncestorOfClass = a157:FindFirstAncestorOfClass("Tool")

    return firstAncestorOfClass == nil or not firstAncestorOfClass:IsDescendantOf(a158)
end

local function bodyCount(live)
    --[[
      name: bodyCount
      line: 548
    ]]
    local count = 0

    for _, descendant in live:GetDescendants() do
        local v165

        if not descendant:IsA("BasePart")
            or descendant.Name == "HumanoidRootPart"
            or descendant.Name == "TribesHull"
        then
            v165 = false
        else
            local firstAncestorOfClass = descendant:FindFirstAncestorOfClass("Tool")
            v165 = firstAncestorOfClass == nil or not firstAncestorOfClass:IsDescendantOf(live)
        end

        if v165 then
            count += 1
        end
    end

    return count
end

local isStudio = runService:IsStudio()

local function debugBreak(a169, text: string)
    --[[
      name: debugBreak
      line: 562
      upvalues:
        isStudio (copy, index: 1)
    ]]
    if not isStudio or string.sub(text, 1, 1) ~= "p" then
        return nil
    end

    local replayDiagBreak = workspace:GetAttribute("ReplayDiagBreak")

    if type(replayDiagBreak) ~= "string" or replayDiagBreak == "" then
        return nil
    end

    if replayDiagBreak ~= "noroot" then
        if replayDiagBreak ~= "tr" and replayDiagBreak ~= "ltm" then
            if replayDiagBreak ~= "loose" and replayDiagBreak ~= "far" then
                return replayDiagBreak
            end

            for _, descendant in a169:GetDescendants() do
                if descendant:IsA("JointInstance") and descendant.Name == "Root"
                    or descendant:IsA("Attachment") and descendant.Name == "RootRigAttachment"
                then
                    descendant:Destroy()
                end
            end

            if replayDiagBreak == "far" then
                for _, descendant in a169:GetDescendants() do
                    local v176

                    if not descendant:IsA("BasePart")
                        or descendant.Name == "HumanoidRootPart"
                        or descendant.Name == "TribesHull"
                    then
                        v176 = false
                    else
                        local firstAncestorOfClass = descendant:FindFirstAncestorOfClass("Tool")
                        v176 = firstAncestorOfClass == nil or not firstAncestorOfClass:IsDescendantOf(a169)
                    end

                    if v176 then
                        descendant.Anchored = true
                        descendant.CFrame += Vector3.new(0, 60, 0)
                    end
                end
            end

            return replayDiagBreak
        end

        for _, descendant in a169:GetDescendants() do
            local v180

            if not descendant:IsA("BasePart")
                or descendant.Name == "HumanoidRootPart"
                or descendant.Name == "TribesHull"
            then
                v180 = false
            else
                local firstAncestorOfClass = descendant:FindFirstAncestorOfClass("Tool")
                v180 = firstAncestorOfClass == nil or not firstAncestorOfClass:IsDescendantOf(a169)
            end

            if v180 then
                if replayDiagBreak == "tr" then
                    descendant.Transparency = 1
                else
                    descendant.LocalTransparencyModifier = 1
                end
            end
        end

        return replayDiagBreak
    elseif const humanoidRootPart = a169:FindFirstChild("HumanoidRootPart") then
        humanoidRootPart:Destroy()
        return replayDiagBreak
    end

    return replayDiagBreak
end

local v183 = {"live", "cache", "standin", "donor"}
local v184 = {"cache", "live", "standin", "donor"}

function v8.Build(index, key: string, name, team, folder, a190, a191)
    --[[
      name: Build
      line: 613
      upvalues:
        v8 (copy, index: 1)
        bodyCount (copy, index: 2)
        v54 (copy, index: 3)
        hasBody (copy, index: 4)
        v184 (copy, index: 5)
        v183 (copy, index: 6)
        standIn (copy, index: 7)
        greyCopy (copy, index: 8)
        debugBreak (copy, index: 9)
        assemble (copy, index: 10)
    ]]
    local v192
    local src, v194, skipped, v196
    local live = v8.FindLive(key)
    local liveParts = not live and -1 or bodyCount(live)

    if live and v54[key] then
        local humanoid = live:FindFirstChildOfClass("Humanoid")

        if humanoid ~= nil
            and 0 < humanoid.Health
            and live:FindFirstChild("HumanoidRootPart") ~= nil
            and hasBody(live)
        then
            v192 = v183
        else
            v192 = v184
        end
    else
        v192 = v183
    end

    local v200 = 1

    if a190 then
        for v201, v202 in v192 do
            if v202 == a190 then
                v200 = v201 + 1
            end
        end
    end

    skipped = nil

    for index2 = v200, #v192 do
        local v204
        src = v192[index2]
        local v205 = nil
        local v206 = nil

        if src == "live" then
            if live then
                local v207
                v207, v206 = v8.Snapshot(live)
                v205 = v207
            end
        elseif src == "cache" then
            v205 = if const v208 = v54[key] then v208:Clone() else nil
        elseif src ~= "standin" then
            if a191 then
                v205 = greyCopy(a191, true)
            end
        else
            v205 = standIn()
        end

        local v209 = nil

        if v205 then
            v196 = if src == "live" then debugBreak(v205, key) else v209
        else
            v196 = v209
        end

        v194 = nil

        if v205 then
            local v210
            v194, v210 = assemble(v205, index, key, name, team, folder)
            v204 = v210
        else
            v204 = v206
        end

        if v204 then
            skipped = skipped or v204 .. ":" .. src
        end

        if v194 then
            v194.skipped = skipped
            v194.src = src
            v194.standIn = src == "standin" or src == "donor"
            v194.liveParts = liveParts

            if v196 == "unparent" then
                v194.debugUnparent = true
            end

            return v194, skipped, liveParts
        end
    end

    return nil, skipped, liveParts
end

function v8.Inspect(a211, a212)
    --[[
      name: Inspect
      line: 669
    ]]
    local model = a211.model
    local position = a211.root.Position
    local parented = model:IsDescendantOf(workspace)
    local v216 = {parts = 0, vis = 0, tr = 0, ltm = 0, far = 0, loose = 0, wrap = 0, parented = parented}

    for _, descendant in model:GetDescendants() do
        if descendant:IsA("WrapLayer") then
            v216.wrap += 1
        else
            local v219

            if not descendant:IsA("BasePart")
                or descendant.Name == "HumanoidRootPart"
                or descendant.Name == "TribesHull"
            then
                v219 = false
            else
                local firstAncestorOfClass = descendant:FindFirstAncestorOfClass("Tool")
                v219 = firstAncestorOfClass == nil or not firstAncestorOfClass:IsDescendantOf(model)
            end

            if v219 then
                local v221
                v216.parts += 1
                local v222 = false

                if 0.95 <= descendant.Transparency then
                    v216.tr += 1
                    v222 = true
                end

                if not (0.95 <= descendant.LocalTransparencyModifier) then
                    v221 = v222
                else
                    v216.ltm += 1
                    v221 = true
                end

                if not v221 then
                    v216.vis += 1
                end

                if a212 < (descendant.Position - position).Magnitude then
                    v216.far += 1
                end

                if parented and not descendant:IsGrounded() then
                    v216.loose += 1
                end
            end
        end
    end

    return v216
end

function v8.SetVisible(visible2, visible)
    --[[
      name: SetVisible
      line: 703
    ]]
    if visible2.visible == visible then
        return
    end

    visible2.visible = visible
    visible2.model.Parent = if visible then visible2.folder else nil
end

function v8.Part(a225, partKey)
    --[[
      name: Part
      line: 712
    ]]
    if partKey == "Handle" then
        return a225.parts.Head or a225.root
    end

    local v227 = a225.parts[partKey]
    if not v227 then
        local model = a225.model
        local v229 = model:FindFirstChild(partKey)

        if v229 and v229:IsA("BasePart") then
            v227 = v229
        else
            local v230 = model:FindFirstChild(partKey, true)
            v227 = if v230 and v230:IsA("BasePart") then v230 else nil
        end

        return v227 or a225.parts.UpperTorso or a225.root
    end

    return v227
end

function v8.Destroy(a231)
    --[[
      name: Destroy
      line: 719
    ]]
    for _, tool in a231.tools do
        if tool then
            tool:Destroy()
        end
    end

    a231.model:Destroy()
end

return v8