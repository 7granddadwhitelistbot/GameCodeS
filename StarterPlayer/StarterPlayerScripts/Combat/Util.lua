local collectionService = game:GetService("CollectionService")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local soundService = game:GetService("SoundService")
game:GetService("UserInputService")
local Metrics = require(script.Parent.Metrics)
local Quality = require(script.Parent.Quality)
local v8 = {}
local localPlayer = players.LocalPlayer
local InputStats = nil

local function stats()
    --[[
      name: stats
      line: 22
      upvalues:
        InputStats (ref,  index: 1)
        localPlayer (copy, index: 2)
    ]]
    if not InputStats then
        local core = localPlayer:FindFirstChild("PlayerScripts") and localPlayer.PlayerScripts:FindFirstChild("Core")
        local inputStats = core and core:FindFirstChild("InputStats")

        if inputStats and inputStats:IsA("ModuleScript") then
            local inputStats2 = inputStats
            InputStats = require(inputStats2)
        end
    end

    return InputStats
end

local function notes()
    --[[
      name: notes
      line: 32
      upvalues:
        stats (copy, index: 1)
    ]]
    return if const v16 = stats() then (v16.Take()) else 0
end

function v8.Probe(a17, a18)
    --[[
      name: Probe
      line: 39
      upvalues:
        InputStats (ref,  index: 1)
        stats (copy, index: 2)
    ]]
    local v19 = InputStats or stats()
    local probe = v19 and v19.PROBE

    if not probe
        or a17 == nil
        or a17 ~= probe.n
            and a17 ~= probe.s
            and a17 ~= probe.t
            and a17 ~= probe.v
            and a17 ~= probe.m
            and a17 ~= probe.at
    then
        return nil
    end

    if a18 ~= nil and a18 ~= 1 then
        return false
    end

    return a17
end

function v8.ProbeValues()
    --[[
      name: ProbeValues
      line: 49
      upvalues:
        InputStats (ref,  index: 1)
        stats (copy, index: 2)
    ]]
    local v21 = InputStats or stats()
    return v21 and v21.PROBE
end

function v8.Hooked()
    --[[
      name: Hooked
      line: 53
      upvalues:
        InputStats (ref,  index: 1)
        stats (copy, index: 2)
    ]]
    if const v22 = InputStats or stats() then
        v22.Note(256)
    end
end

local function caller(a24)
    --[[
      name: caller
      line: 60
      upvalues:
        stats (copy, index: 1)
    ]]
    if const v25 = stats() then
        v25.Caller(a24)
    end
end

local assets = replicatedStorage:WaitForChild("Assets", 30)
v8.Assets = assets
local shared = replicatedStorage:WaitForChild("Shared")
local childName = "Combat"
local child = require(shared:WaitForChild(childName))
local childName2 = "ShotPass"
local child2 = require(shared:WaitForChild(childName2))
local result = nil
local result2 = nil

task.spawn(
    function()
        --[[
          line: 77
          upvalues:
            shared (copy, index: 1)
            result (ref,  index: 2)
        ]]
        local camera = shared:WaitForChild("Camera", 12)

        if camera and camera:IsA("ModuleScript") then
            local success, result2 = pcall(require, camera)

            if success and type(result2) == "table" then
                result = result2
                return
            end

            warn("[Combat] Shared.Camera failed to load, using fallback camera helpers:", result2)
        end
    end
)

task.spawn(
    function()
        --[[
          line: 88
          upvalues:
            shared (copy, index: 1)
            result2 (ref,  index: 2)
        ]]
        local sfx = shared:WaitForChild("Sfx", 20)

        if sfx and sfx:IsA("ModuleScript") then
            local success, result = pcall(require, sfx)

            if success and type(result) == "table" and type(result.Play) == "function" then
                result2 = result
            end
        end
    end
)

function v8.Camera()
    --[[
      name: Camera
      line: 98
      upvalues:
        result (ref, index: 1)
    ]]
    return result
end

function v8.Drawn(a40)
    --[[
      name: Drawn
      line: 107
      upvalues:
        result (ref, index: 1)
    ]]
    local result2 = result

    if a40 and result2 and type(result2.Drawn) == "function" then
        local success, result3 = pcall(result2.Drawn, a40)

        if success and typeof(result3) == "Instance" then
            return result3
        end
    end

    return a40
end

function v8.InFirstPerson()
    --[[
      name: InFirstPerson
      line: 121
      upvalues:
        result (ref, index: 1)
    ]]
    return result ~= nil and type(result.InFirstPerson) == "function" and result.InFirstPerson() == true
end

function v8.GetAimRay()
    --[[
      name: GetAimRay
      line: 125
      upvalues:
        result (ref, index: 1)
    ]]
    if result and type(result.GetAimRay) == "function" then
        local success, result2 = pcall(result.GetAimRay)

        if success and typeof(result2) == "Ray" then
            return result2
        end
    end

    local camera = workspace.CurrentCamera
    local viewportSize = camera.ViewportSize

    return camera:ViewportPointToRay(viewportSize.X / 2, viewportSize.Y / 2)
end

function v8.SetAiming(a48, a49)
    --[[
      name: SetAiming
      line: 137
      upvalues:
        result (ref, index: 1)
    ]]
    if result and type(result.SetAiming) == "function" then
        pcall(result.SetAiming, a48, a49)
        return
    end

    local camera = workspace.CurrentCamera
    local tweenService = game:GetService("TweenService")
    local tweenInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local propertyTable = {FieldOfView = if a48 then a49 or 55 else 70}
    tweenService:Create(camera, tweenInfo, propertyTable):Play()
end

function v8.FovKick(a54, a55, a56)
    --[[
      name: FovKick
      line: 149
      upvalues:
        result (ref, index: 1)
    ]]
    if result and type(result.FovKick) == "function" then
        pcall(result.FovKick, a54, a55, a56)
    end
end

function v8.Shake(a57, a58)
    --[[
      name: Shake
      line: 155
      upvalues:
        v8 (copy, index: 1)
        result (ref,  index: 2)
    ]]
    local v59 = v8.Probe(a57, a58)
    if v59 ~= nil then
        return v59
    end

    if result and type(result.Shake) == "function" then
        pcall(result.Shake, a57, a58)
    end
end

function v8.RecoilSlow(a60, a61, a62, a63)
    --[[
      name: RecoilSlow
      line: 167
      upvalues:
        v8 (copy, index: 1)
        result (ref,  index: 2)
    ]]
    local v64 = v8.Probe(a60, a61)
    if v64 ~= nil then
        return v64
    end

    if result and type(result.RecoilSlow) == "function" then
        pcall(result.RecoilSlow, a60, a61, a62, a63)
        return
    end

    v8.Recoil(a60 * 5, (a61 or 0) * 5)
end

function v8.Recoil(a65, a66)
    --[[
      name: Recoil
      line: 180
      upvalues:
        v8 (copy, index: 1)
        result (ref,  index: 2)
    ]]
    local v67 = v8.Probe(a65, a66)
    if v67 ~= nil then
        return v67
    end

    if result and type(result.Recoil) == "function" then
        pcall(result.Recoil, a65, a66)
    end
end

function v8.IsMouseUnlocked()
    --[[
      name: IsMouseUnlocked
      line: 190
      upvalues:
        result (ref, index: 1)
    ]]
    if not result or type(result.IsMouseUnlocked) ~= "function" then
        return false
    end

    local success, result2 = pcall(result.IsMouseUnlocked)

    return success and (result2 == true)
end

function v8.FaceCamera()
    --[[
      name: FaceCamera
      line: 199
      upvalues:
        result (ref, index: 1)
    ]]
    if result and type(result.FaceCamera) == "function" then
        pcall(result.FaceCamera)
    end
end

function v8.SetCameraModifier(a70, a71)
    --[[
      name: SetCameraModifier
      line: 206
      upvalues:
        result (ref, index: 1)
    ]]
    if result and type(result.SetModifier) == "function" then
        if a71 and a71.pivot and type(result.GetShoulderSide) == "function" then
            local success, result2 = pcall(result.GetShoulderSide)

            if success and type(result2) == "number" then
                local pivot = a71.pivot
                a71 = table.clone(a71)
                a71.pivot = Vector3.new(pivot.X * result2, pivot.Y, pivot.Z)
            end
        end

        pcall(result.SetModifier, a70, a71)
    end
end

function v8.GetFOV()
    --[[
      name: GetFOV
      line: 220
    ]]
    return workspace.CurrentCamera.FieldOfView
end

local function matchOf(a76)
    --[[
      name: matchOf
      line: 226
    ]]
    local matchId = a76 and a76:GetAttribute("MatchId")

    if type(matchId) ~= "string" then
        return ""
    end

    return matchId
end

function v8.InMatch()
    --[[
      name: InMatch
      line: 232
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local v78
    local v79 = localPlayer.Character
    v79 = v79 and v79:GetAttribute("MatchId")

    if type(v79) ~= "string" then
        v78 = ""
    else
        v78 = v79
    end

    return v78 ~= ""
end

local function phaseLive(childName: string)
    --[[
      name: phaseLive
      line: 236
    ]]
    local instance = workspace:FindFirstChild("Arenas")
    instance = instance
    instance = instance and instance:FindFirstChild(childName)
    local phase = instance and instance:GetAttribute("Phase")

    return phase == "Live" or phase == "Overtime"
end

function v8.IsEnemy(a84)
    --[[
      name: IsEnemy
      line: 244
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local character = localPlayer.Character

    if not a84 or not character or a84 == character then
        return false
    end

    local matchId
    local matchId2 = character and character:GetAttribute("MatchId")

    if type(matchId2) ~= "string" then
        matchId = ""
    else
        matchId = matchId2
    end

    if matchId ~= "" then
        local matchId3
        local matchId4 = a84 and a84:GetAttribute("MatchId")

        if type(matchId4) ~= "string" then
            matchId3 = ""
        else
            matchId3 = matchId4
        end

        if matchId3 == matchId then
            local team = character:GetAttribute("Team")
            local team2 = a84:GetAttribute("Team")

            return team ~= nil and team2 ~= nil and (team ~= team2)
        end
    end

    return false
end

function v8.IsTeammate(a92)
    --[[
      name: IsTeammate
      line: 257
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local character = localPlayer.Character

    if not a92 or not character or a92 == character then
        return false
    end

    local matchId
    local matchId2 = character and character:GetAttribute("MatchId")

    if type(matchId2) ~= "string" then
        matchId = ""
    else
        matchId = matchId2
    end

    local v96 = false

    if matchId ~= "" then
        local matchId3
        v96 = false
        local matchId4 = a92 and a92:GetAttribute("MatchId")

        if type(matchId4) ~= "string" then
            matchId3 = ""
        else
            matchId3 = matchId4
        end

        if matchId3 == matchId then
            v96 = a92:GetAttribute("Team") == character:GetAttribute("Team")
        end
    end

    return v96
end

local result3 = nil

function v8.ItemBonus(key)
    --[[
      name: ItemBonus
      line: 270
      upvalues:
        localPlayer (copy, index: 1)
        result3 (ref,  index: 2)
        shared (copy, index: 3)
    ]]
    local character = localPlayer.Character

    if not character or type(key) ~= "string" then
        return 1
    end

    local itemLevels = character:GetAttribute("ItemLevels")

    if type(itemLevels) ~= "string" or itemLevels == "" then
        return 1
    end

    if result3 == nil then
        local success, result = pcall(require, (shared:FindFirstChild("Shards")))

        if not success or type(result) ~= "table" then
            result3 = false
        else
            result3 = result
        end
    end

    if not result3 then
        return 1
    end

    return result3.Bonus((result3.DecodeLevels(itemLevels)[key] or 1))
end

local v105 = nil

function v8.ParryFacing(a106, a107)
    --[[
      name: ParryFacing
      line: 296
      upvalues:
        v105 (ref,  index: 1)
        child (copy, index: 2)
    ]]
    if not a106 or a106:GetAttribute("Parrying") ~= true then
        return false
    end

    local humanoidRootPart = a106:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart or not humanoidRootPart:IsA("BasePart") then
        return false
    end

    if v105 == nil then
        local arc
        local success, result = pcall(child.Tuning, "katana")

        if not success or type(result) ~= "table" or type(result.parry) ~= "table" then
            arc = 150
        else
            arc = result.parry.arc or 150
        end

        v105 = math.cos((math.rad((math.min(179, (arc / 2) + 20)))))
    end

    local v112 = a107 * Vector3.new(1, 0, 1)
    local v113 = humanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)

    if v112.Magnitude < 0.05 or v113.Magnitude < 0.05 then
        return true
    end

    local v114 = (-v112.Unit):Dot(v113.Unit)

    return v105 <= v114
end

function v8.CanPredictHit(instance: Instance)
    --[[
      name: CanPredictHit
      line: 318
      upvalues:
        localPlayer (copy, index: 1)
        collectionService (copy, index: 2)
        v8 (copy, index: 3)
    ]]
    if not instance then
        return false
    end

    local character = localPlayer.Character

    if collectionService:HasTag(instance, "TrainingDummy") then
        local matchId
        local matchId2 = character and character:GetAttribute("MatchId")

        if type(matchId2) ~= "string" then
            matchId = ""
        else
            matchId = matchId2
        end

        return matchId == ""
    end

    local isEnemy = v8.IsEnemy(instance)
    if isEnemy then
        local v120
        local matchId = character and character:GetAttribute("MatchId")

        if type(matchId) ~= "string" then
            v120 = ""
        else
            v120 = matchId
        end

        local arenas = workspace:FindFirstChild("Arenas")
        local child = arenas and arenas:FindFirstChild(v120)
        local phase = child and child:GetAttribute("Phase")

        return phase == "Live" or phase == "Overtime"
    end

    return isEnemy
end

local timestamp = -math.huge
local v126 = nil
local v127 = 0

function v8.GuardDown(a128, a129)
    --[[
      name: GuardDown
      line: 335
      upvalues:
        timestamp (ref, index: 1)
        v126 (ref, index: 2)
        v127 (ref, index: 3)
    ]]
    if type(a129) == "number" and 0 < a129 then
        timestamp = os.clock()
        v126 = a128
        v127 = a129
    end
end

function v8.GuardRecovery(a130)
    --[[
      name: GuardRecovery
      line: 341
      upvalues:
        v126 (ref, index: 1)
        timestamp (ref, index: 2)
        v127 (ref, index: 3)
    ]]
    if a130 ~= nil and a130 ~= v126 then
        return (math.max(0, (timestamp + v127) - os.clock()))
    end

    return 0
end

function v8.CanAct()
    --[[
      name: CanAct
      line: 348
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local v131

    if localPlayer:GetAttribute("Frozen") == true then
        return false
    end

    local character = localPlayer.Character

    if character and character:GetAttribute("Frozen") == true then
        return false
    end

    local staggerUntil = character and character:GetAttribute("StaggerUntil")

    if type(staggerUntil) == "number" and workspace:GetServerTimeNow() < staggerUntil then
        return false
    end

    local matchId = character and character:GetAttribute("MatchId")

    if type(matchId) ~= "string" then
        v131 = ""
    else
        v131 = matchId
    end

    local v135 = true

    if v131 ~= "" then
        local instance = workspace:FindFirstChild("Arenas")
        instance = instance and instance:FindFirstChild(v131)
        local phase = instance and instance:GetAttribute("Phase")

        return phase == "Live" or phase == "Overtime"
    end

    return v135
end

local function fxFolders()
    --[[
      name: fxFolders
      line: 368
    ]]
    local v139 = {}

    for _, childName in {"FX", "Projectiles"} do
        if const child = workspace:FindFirstChild(childName) then
            table.insert(v139, child)
        end
    end

    return v139
end

function v8.Targets()
    --[[
      name: Targets
      line: 380
      upvalues:
        localPlayer (copy, index: 1)
        players (copy, index: 2)
        collectionService (copy, index: 3)
    ]]
    local v143 = {}
    local character = localPlayer.Character

    for _, player in players:GetPlayers() do
        if const character2 = player.Character then
            if character2 ~= character and character2:IsDescendantOf(workspace) then
                table.insert(v143, character2)
            end
        end
    end

    local v148 = {}

    for _, v150 in v143 do
        v148[v150] = true
    end

    for _, tag in {"Combatant", "Bot", "TrainingDummy"} do
        for _, instance in collectionService:GetTagged(tag) do
            if instance:IsA("Model") then
                if instance == character then
                    continue
                end

                if not v148[instance] and instance:IsDescendantOf(workspace) then
                    v148[instance] = true
                    table.insert(v143, instance)
                end
            end
        end
    end

    return v143
end

function v8.Teammates()
    --[[
      name: Teammates
      line: 406
      upvalues:
        v8 (copy, index: 1)
    ]]
    local v155 = {}

    for _, v157 in v8.Targets() do
        if v8.IsTeammate(v157) then
            table.insert(v155, v157)
        end
    end

    return v155
end

function v8.WorldParams(a158)
    --[[
      name: WorldParams
      line: 416
      upvalues:
        fxFolders (copy, index: 1)
        localPlayer (copy, index: 2)
        child2 (copy, index: 3)
    ]]
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    local filterDescendantsInstances = fxFolders()

    if const character = localPlayer.Character then
        table.insert(filterDescendantsInstances, character)
    end

    if a158 then
        for _, v163 in a158 do
            table.insert(filterDescendantsInstances, v163)
        end
    end

    raycastParams.FilterDescendantsInstances = filterDescendantsInstances
    raycastParams.IgnoreWater = true

    return child2.Apply(raycastParams)
end

function v8.AimPoint(a164)
    --[[
      name: AimPoint
      line: 436
      upvalues:
        stats (copy, index: 1)
        result (ref,  index: 2)
        fxFolders (copy, index: 3)
        v8 (copy, index: 4)
    ]]
    if const v165 = stats() then
        v165.Caller(16384)
    end

    if result and type(result.GetAimPoint) == "function" then
        local v166
        local v167 = fxFolders()

        for _, v169 in v8.Teammates() do
            table.insert(v167, v169)
        end

        local success, result2
        success, result2, v166 = pcall(result.GetAimPoint, a164, v167)

        if success then
            if typeof(result2) == "Vector3" then
                return result2, v166
            end
        end
    end

    local aimRay = v8.GetAimRay()
    local v173 = a164 or 1000

    if const raycastResult = workspace:Raycast(aimRay.Origin, aimRay.Direction.Unit * v173, v8.WorldParams(v8.Teammates())) then
        return raycastResult.Position, raycastResult
    end

    return aimRay.Origin + (aimRay.Direction.Unit * v173), nil
end

function v8.AimDirection(a175, ...)
    --[[
      name: AimDirection
      line: 459
      upvalues:
        v8 (copy, index: 1)
        stats (copy, index: 2)
    ]]
    local v176 = v8.Probe(a175, ...)
    if v176 ~= nil then
        return v176
    elseif const v177 = stats() then
        v177.Caller(16384)
    end

    local aimRay = v8.GetAimRay()
    local v179 = v8.AimPoint() - a175

    if not (v179.Magnitude < 2) and not (v179.Unit:Dot(aimRay.Direction.Unit) < 0.2) then
        return v179.Unit
    end

    return aimRay.Direction.Unit
end

v8.ASSIST_MAGNET = {touch = {ranged = 2.5, aimed = 2.5, scoped = 1.5}, gamepad = {ranged = 1.5, aimed = 1.5, scoped = 1.5}}
v8.MELEE_NUDGE = {touch = {cone = 50, max = 20, reach = 1.5}, gamepad = {cone = 40, max = 12, reach = 1}}

local function countAssist(attributeName: string)
    --[[
      name: countAssist
      line: 500
      upvalues:
        runService (copy, index: 1)
        localPlayer (copy, index: 2)
    ]]
    if runService:IsStudio() then
        local v182
        local v183 = localPlayer:GetAttribute(attributeName)

        if type(v183) ~= "number" then
            v182 = 0
        else
            v182 = v183
        end

        localPlayer:SetAttribute(attributeName, v182 + 1)
    end
end

local function camCall(key: string, ...)
    --[[
      name: camCall
      line: 507
      upvalues:
        result (ref, index: 1)
    ]]
    local v186 = result and result[key]

    if type(v186) ~= "function" then
        return nil
    end

    local success, result2 = pcall(v186, ...)
    if success then
        return result2
    end

    return nil
end

function v8.AssistActive()
    --[[
      name: AssistActive
      line: 517
      upvalues:
        result (ref,  index: 1)
        camCall (copy, index: 2)
    ]]
    if result and camCall("GetAimAssistEnabled") ~= false then
        return camCall("IsAssistedInput") == true
    end

    return false
end

local function rawHitsBody(origin: Vector3, a191, model, a193)
    --[[
      name: rawHitsBody
      line: 526
    ]]
    local v194 = model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChild("UpperTorso")
        or model:FindFirstChild("Torso")
    local head = model:FindFirstChild("Head")

    if not v194 or not v194:IsA("BasePart") then
        return false
    end

    if a193 then
        local vector3 = Vector3.new(a191.X, 0, a191.Z)

        if vector3.Magnitude < 0.001 then
            return false
        end

        local unit = vector3.Unit
        local vector32 = Vector3.new(v194.Position.X - origin.X, 0, v194.Position.Z - origin.Z)
        local v199 = vector32:Dot(unit)

        return 0 < v199 and (vector32 - (unit * v199)).Magnitude <= 1.1
    end

    local v200 = v194.Position - Vector3.new(0, 2.200000047683716, 0)
    local v201 = if head and head:IsA("BasePart") then head.Position + Vector3.new(0, 0.4000000059604645, 0) else v194.Position + Vector3.new(0, 2.200000047683716, 0)
    local unit = a191.Unit
    local v203 = v201 - v200
    local v204 = v200 - origin
    local v205 = v203:Dot(v203)
    local v206 = v203:Dot(unit)
    local v207 = v205 - v206 * v206
    local v208 = not (1e-06 < v207) and 0 or math.clamp((v206 * unit:Dot(v204) - v203:Dot(v204)) / v207, 0, 1)
    local v209 = v200 + v203 * v208
    local v210 = (v209 - origin):Dot(unit)

    return (0 < v210) and ((v209 - origin - (unit * v210)).Magnitude <= 1.1)
end

function v8.AssistDirection(origin: Vector3, a212, a213)
    --[[
      name: AssistDirection
      line: 558
      upvalues:
        stats (copy, index: 1)
        v8 (copy, index: 2)
        camCall (copy, index: 3)
        rawHitsBody (copy, index: 4)
        child (copy, index: 5)
        runService (copy, index: 6)
        localPlayer (copy, index: 7)
    ]]
    if const v214 = stats() then
        v214.Caller(16384)
    end

    if not v8.AssistActive() then
        return a212
    end

    local v215 = camCall("GetAimAssistShot")

    if type(v215) ~= "table"
        or not v215.torsoVisible
        or typeof(v215.point) ~= "Vector3"
        or typeof(v215.model) ~= "Instance"
    then
        return a212
    end

    local model = v215.model
    local point = v215.point
    local v218 = v8.ASSIST_MAGNET[v215.input] or v8.ASSIST_MAGNET.touch
    local v219 = v218[v215.class]

    if type(v219) ~= "number" or rawHitsBody(origin, a212, model, a213) then
        return a212
    end

    if child.SmokeBlocks(origin, point) then
        return a212
    end

    local raycastResult = workspace:Raycast(origin, point - origin, v8.WorldParams(v8.Targets()))

    if raycastResult and not raycastResult.Instance:IsDescendantOf(model) then
        return a212
    end

    local unit = (point - origin).Unit
    local vector3

    if a213 then
        vector3 = Vector3.new(unit.X, 0, unit.Z)
        local v223 = math.sqrt(a212.X * a212.X + (a212.Z * a212.Z))

        if vector3.Magnitude < 0.001 or v223 < 0.001 then
            return a212
        end

        vector3 = vector3.Unit * v223
        unit = Vector3.new(vector3.X, a212.Y, vector3.Z).Unit
    end

    local unit2 = a212.Unit
    local v225 = math.acos((math.clamp(unit2:Dot(unit), -1, 1)))
    local v226 = math.rad(v219)

    if runService:IsStudio() then
        local qaAssistBends
        local qaAssistBends2 = localPlayer:GetAttribute("QA_AssistBends")

        if type(qaAssistBends2) ~= "number" then
            qaAssistBends = 0
        else
            qaAssistBends = qaAssistBends2
        end

        localPlayer:SetAttribute("QA_AssistBends", qaAssistBends + 1)
    end

    if v225 <= v226 or v225 < 1e-04 then
        return unit
    end

    local v229 = v226 / v225
    local v230 = math.sin(v225)

    return (unit2 * (math.sin((1 - v229) * v225) / v230) + (unit * (math.sin(v229 * v225) / v230))).Unit
end

function v8.MeleeAssist(a231, a232)
    --[[
      name: MeleeAssist
      line: 610
      upvalues:
        v8 (copy, index: 1)
        camCall (copy, index: 2)
        localPlayer (copy, index: 3)
        child (copy, index: 4)
        runService (copy, index: 5)
    ]]
    if not v8.AssistActive() then
        return 0
    end

    local v233 = camCall("GetAimAssistInput")
    local v234 = v8.MELEE_NUDGE[v233]
    local character = localPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not v234 or not humanoidRootPart or not humanoidRootPart:IsA("BasePart") then
        return 0
    end

    local head = character:FindFirstChild("Head")
    local position = if head and head:IsA("BasePart") then head.Position else humanoidRootPart.Position
    local aimRay = v8.GetAimRay()
    local vector3 = Vector3.new(aimRay.Direction.X, 0, aimRay.Direction.Z)

    if vector3.Magnitude < 0.05 then
        return 0
    end

    local position2
    local unit = vector3.Unit
    local v243 = math.cos((math.rad(v234.cone)))
    local v244 = v8.Targets()
    local v245 = math.huge
    local v246
    v246, position2 = nil, nil

    for _, v248 in v244 do
        if v8.CanPredictHit(v248) then
            local humanoid = v248:FindFirstChildOfClass("Humanoid")
            local humanoidRootPart2 = v248:FindFirstChild("HumanoidRootPart")

            if not humanoid then
                continue
            end

            if humanoid.Health <= 0 then
                continue
            end

            if not humanoidRootPart2 then
                continue
            end

            if not humanoidRootPart2:IsA("BasePart") then
                continue
            end

            local v251 = humanoidRootPart2.Position - humanoidRootPart.Position
            local vector32 = Vector3.new(v251.X, 0, v251.Z)
            local magnitude = vector32.Magnitude

            if a231 + v234.reach < magnitude then
                continue
            end

            if magnitude < 0.5 then
                continue
            end

            if 6 < math.abs(v251.Y) then
                continue
            end

            local v254 = vector32.Unit:Dot(unit)

            if v254 < v243 then
                continue
            end

            local v255 = (1 - v254) * 10 + magnitude * 0.05

            if v245 <= v255 then
                continue
            end

            if child.SmokeBlocks(position, humanoidRootPart2.Position) then
                continue
            end

            local raycastParams = v246 or v8.WorldParams(v244)
            local raycastParams2 = raycastParams

            if workspace:Raycast(position, humanoidRootPart2.Position - position, raycastParams2) then
                v246 = raycastParams2
            else
                position2 = humanoidRootPart2.Position
                v245, v246 = v255, raycastParams2
            end
        end
    end

    if not position2 then
        return 0
    end

    local unit2 = Vector3.new(position2.X - humanoidRootPart.Position.X, 0, position2.Z - humanoidRootPart.Position.Z).Unit
    local v259 = ((math.atan2(-unit2.X, -unit2.Z) - math.atan2(-unit.X, -unit.Z)) + math.pi) % math.tau - math.pi

    if math.abs(v259) < 0.05235987755982989 then
        return 0
    end

    local v260
    local clampedValue = math.clamp(v259, -math.rad(v234.max), (math.rad(v234.max)))

    if a232 then
        v260 = 0
    else
        v260 = 0.08
    end

    camCall("Nudge", clampedValue, v260)

    if runService:IsStudio() then
        local qaAssistMelee
        local qaAssistMelee2 = localPlayer:GetAttribute("QA_AssistMelee")

        if type(qaAssistMelee2) ~= "number" then
            qaAssistMelee = 0
        else
            qaAssistMelee = qaAssistMelee2
        end

        localPlayer:SetAttribute("QA_AssistMelee", qaAssistMelee + 1)
    end

    return (math.deg(clampedValue))
end

v8.AMMO_NOUN = {arrows = "ARROWS", shot = "BULLETS", fire_arrows = "FIRE ARROWS"}
v8.AMMO_OUT = {arrows = "OUT OF ARROWS", shot = "OUT OF BULLETS"}
local result4 = nil

local function altAmmo(a266)
    --[[
      name: altAmmo
      line: 686
      upvalues:
        result4 (ref,  index: 1)
        shared (copy, index: 2)
    ]]
    if result4 == nil then
        local success, result = pcall(require, shared:WaitForChild("Weapons"))

        if success then
            result4 = result
        else
            result4 = false
        end
    end

    local result = result4

    if result and type(result.AltAmmo) == "function" then
        return (result.AltAmmo(a266))
    end

    return {}
end

local function poolOf(a271, a272)
    --[[
      name: poolOf
      line: 695
    ]]
    local v273 = a271:GetAttribute("Ammo_" .. a272)

    if type(v273) ~= "number" then
        return 0
    end

    return v273
end

function v8.AmmoFree(a274, a275)
    --[[
      name: AmmoFree
      line: 703
    ]]
    return a274 ~= nil and a274:GetAttribute("AmmoFree") == true and not (a275 and type(a275.returns) == "table")
end

function v8.AmmoLeft(a276, a277)
    --[[
      name: AmmoLeft
      line: 708
      upvalues:
        altAmmo (copy, index: 1)
    ]]
    if not a276 or type(a277) ~= "string" or a276:GetAttribute("AmmoFree") == true then
        return math.huge
    end

    local v278
    local v279 = a276:GetAttribute("Ammo_" .. a277)

    if type(v279) ~= "number" then
        v278 = 0
    else
        v278 = v279
    end

    for _, v281 in altAmmo(a277) do
        local v282 = a276:GetAttribute("Ammo_" .. v281)

        if type(v282) ~= "number" then
            v282 = 0
        end

        v278 += v282
    end

    return v278
end

function v8.AmmoNext(a283, a284)
    --[[
      name: AmmoNext
      line: 720
      upvalues:
        altAmmo (copy, index: 1)
    ]]
    if not a283 or type(a284) ~= "string" then
        return nil
    end

    for _, v286 in altAmmo(a284) do
        local v287 = a283:GetAttribute("Ammo_" .. v286)

        if type(v287) ~= "number" then
            v287 = 0
        end

        if 1 <= v287 then
            return v286
        end
    end

    return nil
end

function v8.AmmoShown(a288, key)
    --[[
      name: AmmoShown
      line: 734
      upvalues:
        v8 (copy, index: 1)
    ]]
    local v290 = v8.AmmoNext(a288, key)

    if not v290 or not a288 then
        return v8.AmmoLeft(a288, key), v8.AMMO_NOUN[key]
    end

    local v291
    local v292 = a288:GetAttribute("Ammo_" .. v290)

    if type(v292) ~= "number" then
        v291 = 0
    else
        v291 = v292
    end

    local v293 = v8.AMMO_NOUN[v290] or v8.AMMO_NOUN[key]

    return v291, v293
end

function v8.ShotKind(a294, a295, a296)
    --[[
      name: ShotKind
      line: 743
      upvalues:
        v8 (copy, index: 1)
    ]]
    if v8.AmmoNext(a294, a295) == "fire_arrows" then
        return "Fire" .. a296
    end

    return a296
end

function v8.WatchAmmo(a297, a298, a299)
    --[[
      name: WatchAmmo
      line: 748
      upvalues:
        altAmmo (copy, index: 1)
    ]]
    local v300 = {a297:GetAttributeChangedSignal("Ammo_" .. a298):Connect(a299)}

    for _, v302 in altAmmo(a298) do
        table.insert(v300, a297:GetAttributeChangedSignal("Ammo_" .. v302):Connect(a299))
    end

    return v300
end

local sounds = assets:WaitForChild("Sounds", 10)
local v304 = {}

local function findSound(childName: string)
    --[[
      name: findSound
      line: 760
      upvalues:
        v304 (copy, index: 1)
        sounds (copy, index: 2)
    ]]
    local v307
    local v308 = v304[childName]
    if v308 ~= nil then
        return v308 or nil
    end

    if not sounds then
        return nil
    end

    v307 = sounds

    for v309 in string.gmatch(childName, "[^/]+") do
        v307 = v307 and v307:FindFirstChild(v309)
    end

    v307 = v307 or sounds:FindFirstChild(childName, true)
    local v310 = if v307 and v307:IsA("Sound") then v307 else nil
    v304[childName] = v310 or false

    return v310
end

local sounds2 = 0
local v312 = {}

local function soundPos(a314)
    --[[
      name: soundPos
      line: 786
    ]]
    if typeof(a314) == "Vector3" then
        return a314
    end

    if typeof(a314) == "Instance" then
        if a314:IsA("BasePart") then
            return a314.Position
        end

        if a314:IsA("Attachment") then
            return a314.WorldPosition
        end
    end

    return nil
end

function v8.Sound(key: string, vector3: Vector3, a317)
    --[[
      name: Sound
      line: 802
      upvalues:
        findSound (copy, index: 1)
        localPlayer (copy, index: 2)
        sounds2 (ref,  index: 3)
        Quality (copy, index: 4)
        v312 (copy, index: 5)
        Metrics (copy, index: 6)
        result2 (ref,  index: 7)
        soundService (copy, index: 8)
    ]]
    local v318
    local pitchVary
    local sound = findSound(key)

    if typeof(vector3) ~= "Vector3" then
        if typeof(vector3) ~= "Instance" then
            v318 = nil
        elseif vector3:IsA("BasePart") then
            v318 = vector3.Position
        elseif vector3:IsA("Attachment") then
            v318 = vector3.WorldPosition
        else
            v318 = nil
        end
    else
        v318 = vector3
    end

    if v318 then
        local camera = workspace.CurrentCamera
        local character = localPlayer.Character
        local isDescendantOf = character ~= nil and typeof(vector3) == "Instance" and vector3:IsDescendantOf(character)
        local v324 = not camera and 0 or (camera.CFrame.Position - v318).Magnitude

        if not isDescendantOf then
            local v325 = not sound and 200 or math.clamp(sound.RollOffMaxDistance, 60, 250)

            if v325 < v324 then
                return nil
            end

            local v326 = sounds2

            if Quality.maxSounds <= v326 and 25 < v324 then
                return nil
            end

            local timestamp = os.clock()
            local v328 = v312[key]

            if v328 and timestamp - v328.t < 0.035 and (v328.p - v318).Magnitude < 8 then
                return nil
            end

            v312[key] = {t = timestamp, p = v318}
        end
    end

    local playbackSpeed = a317 and a317.PlaybackSpeed or 1
    local volume = a317 and a317.Volume or 1

    if v318 then
        sounds2 += 1
        Metrics.sounds = sounds2
        local v331 = if sound and 0 < sound.TimeLength then sound.TimeLength / math.max(0.05, playbackSpeed) else 1.5

        task.delay(
            math.min(v331 + 0.2, 6),
            function()
                --[[
                  line: 832
                  upvalues:
                    sounds2 (ref,  index: 1)
                    Metrics (copy, index: 2)
                ]]
                sounds2 -= 1
                Metrics.sounds = sounds2
            end
        )
    end

    if result2 then
        local v332

        if a317 then
            local v333 = {volume = volume, pitch = if a317.PlaybackSpeed then playbackSpeed else nil}
            v332 = v333
        else
            v332 = nil
        end

        local success, result = pcall(result2.Play, key, vector3, v332)
        if success then
            if typeof(result) == "Instance" and result:IsA("Sound") then
                return result
            end

            return nil
        end
    end

    if not sound then
        return nil
    end

    local pitchVary2 = sound:GetAttribute("PitchVary")
    local v337 = math.random() * 2 - 1

    if type(pitchVary2) ~= "number" then
        pitchVary = 0.05
    else
        pitchVary = pitchVary2
    end

    local v338 = playbackSpeed * (1 + (v337 * pitchVary))
    local v339 = sound:Clone()
    v339.PlaybackSpeed *= v338
    v339.Volume *= volume
    local sfx = soundService:FindFirstChild("SFX")

    if sfx and sfx:IsA("SoundGroup") then
        v339.SoundGroup = sfx
    end

    local attachment = nil

    if typeof(vector3) ~= "Vector3" then
        if typeof(vector3) ~= "Instance" or not vector3:IsA("BasePart") and not vector3:IsA("Attachment") then
            v339.Parent = soundService
        else
            v339.Parent = vector3
        end
    else
        local parent = Instance.new("Attachment")
        parent.WorldPosition = vector3
        parent.Parent = workspace.Terrain
        v339.Parent = parent
        attachment = parent
    end

    v339:Play()
    local v343 = not (0 < v339.TimeLength) and 3 or v339.TimeLength / math.max(0.05, v339.PlaybackSpeed)
    local v344 = v343 + 0.2

    task.delay(
        math.min(v344, 12),
        function()
            --[[
              line: 871
              upvalues:
                v339 (copy, index: 1)
                attachment (ref,  index: 2)
            ]]
            v339:Destroy()

            if attachment then
                attachment:Destroy()
            end
        end
    )

    return v339
end

function v8.Loop(childName: string, a346)
    --[[
      name: Loop
      line: 881
      upvalues:
        result2 (ref,  index: 1)
        findSound (copy, index: 2)
        soundService (copy, index: 3)
    ]]
    if result2 and type(result2.Loop) == "function" then
        local success, result = pcall(result2.Loop, childName, a346)

        if success and type(result) == "function" then
            return function(a349)
                --[[
                  line: 885
                  upvalues:
                    result (copy, index: 1)
                ]]
                pcall(result, a349)
            end
        end
    end

    local sound = findSound(childName)
    if not sound then
        return function()
            --[[
              line: 892
            ]]
        end
    end

    local v351 = sound:Clone()
    v351.Looped = true
    v351.Parent = a346 or soundService
    v351:Play()

    return function()
        --[[
          line: 898
          upvalues:
            v351 (copy, index: 1)
        ]]
        v351:Destroy()
    end
end

local animations = assets:WaitForChild("Animations", 10)
local v353 = {}

function v8.GetTrack(key, childName: string)
    --[[
      name: GetTrack
      line: 909
      upvalues:
        animations (copy, index: 1)
        v353 (copy, index: 2)
    ]]
    if not key or not animations then
        return nil
    end

    local v356 = v353[key]
    if not v356 then
        local v357 = {}
        v353[key] = v357
        key.Destroying:Once(
            function()
                --[[
                  line: 917
                  upvalues:
                    v353 (copy, index: 1)
                    key (copy, index: 2)
                ]]
                v353[key] = nil
            end
        )

        key.AncestryChanged:Connect(
            function()
                --[[
                  line: 924
                  upvalues:
                    key (copy, index: 1)
                    v353 (copy, index: 2)
                    v357 (ref,  index: 3)
                ]]
                if key:IsDescendantOf(game) or v353[key] ~= v357 then
                    return
                end

                task.delay(
                    20,
                    function()
                        --[[
                          line: 928
                          upvalues:
                            v353 (copy, index: 1)
                            key (copy, index: 2)
                            v357 (ref,  index: 3)
                        ]]
                        if v353[key] ~= v357 or key:IsDescendantOf(game) then
                            return
                        end

                        v353[key] = nil

                        for _, v359 in v357 do
                            pcall(
                                function()
                                    --[[
                                      line: 934
                                      upvalues:
                                        v359 (copy, index: 1)
                                    ]]
                                    v359:Stop(0)
                                    v359:Destroy()
                                end
                            )
                        end
                    end
                )
            end
        )

        v356 = v357
    end

    if const v360 = v356[childName] then
        return v360
    end

    local child = animations:FindFirstChild(childName)

    if not child or not child:IsA("Animation") then
        return nil
    end

    local success, result = pcall(
        function()
            --[[
              line: 950
              upvalues:
                key (copy, index: 1)
                child (copy, index: 2)
            ]]
            return key:LoadAnimation(child)
        end
    )

    if not success or not result then
        return nil
    end

    local priority = child:GetAttribute("Priority")

    if type(priority) ~= "string" or not Enum.AnimationPriority[priority] then
        result.Priority = Enum.AnimationPriority.Action
    else
        result.Priority = Enum.AnimationPriority[priority]
    end

    local looped = child:GetAttribute("Looped")

    if type(looped) == "boolean" then
        result.Looped = looped
    end

    v356[childName] = result

    return result
end

local v366 = nil

function v8.SetAnimRelay(animRelay)
    --[[
      name: SetAnimRelay
      line: 973
      upvalues:
        v366 (ref, index: 1)
    ]]
    v366 = animRelay
end

local function relay(a369, a370, a371, a372, a373, a374)
    --[[
      name: relay
      line: 977
      upvalues:
        v366 (ref,  index: 1)
        localPlayer (copy, index: 2)
        stats (copy, index: 3)
    ]]
    local v375 = v366
    local character = localPlayer.Character

    if v375 and a369 and character and a369:IsDescendantOf(character) then
        local v378 = if const v377 = stats() then v377.Take() else 0
        v375:FireServer(a370, a371, a372 or 1, a373 or 0.08, a374 or 1, v378)
    end
end

local function playAnim(a380, childName: string, a382, a383, a384)
    --[[
      name: playAnim
      line: 985
      upvalues:
        v8 (copy, index: 1)
        animations (copy, index: 2)
    ]]
    if not childName then
        return nil
    end

    local track = v8.GetTrack(a380, childName)
    if not track then
        return nil
    end

    local v386 = a382 or 1
    local child = animations and animations:FindFirstChild(childName)
    local speed = child and child:GetAttribute("Speed")

    if type(speed) == "number" then
        v386 *= speed
    end

    track:Play(a383 or 0.08, a384 or 1, v386)

    return track
end

function v8.PlayAnim(a389, childName: string, a391, a392, a393)
    --[[
      name: PlayAnim
      line: 1003
      upvalues:
        stats (copy, index: 1)
        playAnim (copy, index: 2)
        v366 (ref,  index: 3)
        localPlayer (copy, index: 4)
    ]]
    if const v394 = stats() then
        v394.Caller(8192)
    end

    local v395 = playAnim(a389, childName, a391, a392, a393)

    if v395 and childName then
        local v396 = v366
        local character = localPlayer.Character

        if v396 and a389 and character and a389:IsDescendantOf(character) then
            local v399 = if const v398 = stats() then v398.Take() else 0
            v396:FireServer("Play", childName, a391 or 1, a392 or 0.08, a393 or 1, v399)
        end
    end

    return v395
end

function v8.PlayHold(a400, childName: string, a402)
    --[[
      name: PlayHold
      line: 1013
      upvalues:
        playAnim (copy, index: 1)
        v366 (ref,  index: 2)
        localPlayer (copy, index: 3)
        stats (copy, index: 4)
    ]]
    local v403 = playAnim(a400, childName, a402, 0.08)
    if not v403 then
        return nil
    end

    local v404 = v366
    local character = localPlayer.Character

    if v404 and a400 and character and a400:IsDescendantOf(character) then
        local v407 = if const v406 = stats() then v406.Take() else 0
        v404:FireServer("Hold", childName, a402 or 1, 0.08, 1, v407)
    end

    local function freeze()
        --[[
          name: freeze
          line: 1020
          upvalues:
            v403 (copy, index: 1)
        ]]
        if v403.IsPlaying then
            v403.TimePosition = math.max(0, v403.Length - 0.03)
            v403:AdjustSpeed(0)
        end
    end

    task.spawn(
        function()
            --[[
              line: 1026
              upvalues:
                v403 (copy, index: 1)
            ]]
            local timestamp = os.clock()

            while v403.Length == 0 and os.clock() - timestamp < 2 do
                task.wait()
            end

            local v410 = math.max(0.05, v403.Speed)
            task.wait((math.max(0, (v403.Length / v410) - 0.04)))

            if v403.IsPlaying then
                v403.TimePosition = math.max(0, v403.Length - 0.03)
                v403:AdjustSpeed(0)
            end
        end
    )

    return v403
end

function v8.StopAnim(key, key2, a413)
    --[[
      name: StopAnim
      line: 1038
      upvalues:
        v353 (copy, index: 1)
        v366 (ref,  index: 2)
        localPlayer (copy, index: 3)
        stats (copy, index: 4)
    ]]
    if not key or not key2 then
        return
    end

    local v414 = v353[key]
    v414 = v414 and v414[key2]

    if v414 and v414.IsPlaying then
        v414:Stop(a413 or 0.12)
        local v415 = v366
        local character = localPlayer.Character

        if v415 and key and character and key:IsDescendantOf(character) then
            local v418 = if const v417 = stats() then v417.Take() else 0
            v415:FireServer("Stop", key2, 1, a413 or 0.12 or 0.08, 1, v418)
        end
    end
end

function v8.Preload(a419)
    --[[
      name: Preload
      line: 1050
      upvalues:
        animations (copy, index: 1)
        v8 (copy, index: 2)
    ]]
    if not animations then
        return
    end

    for _, child in animations:GetChildren() do
        if child:IsA("Animation") then
            v8.GetTrack(a419, child.Name)
        end
    end
end

function v8.ToolPoint(a422, a423)
    --[[
      name: ToolPoint
      line: 1064
    ]]
    if not a422 then
        return nil
    end

    local v424 = a422:FindFirstChild(a423, true)

    if v424 and v424:IsA("Attachment") then
        return v424.WorldPosition
    end

    local handle = a422:FindFirstChild("Handle")

    if handle and handle:IsA("BasePart") then
        return handle.Position
    end

    return nil
end

local function eyePoint()
    --[[
      name: eyePoint
      line: 1096
    ]]
    return workspace.CurrentCamera.CFrame.Position
end

function v8.ShotOrigin(a427, a428)
    --[[
      name: ShotOrigin
      line: 1102
      upvalues:
        localPlayer (copy, index: 1)
        v8 (copy, index: 2)
    ]]
    local v429
    local character = localPlayer.Character
    local head = character and character:FindFirstChild("Head")
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if head then
        v429 = head.Position
    else
        v429 = not humanoidRootPart and Vector3.new(0, 0, 0) or humanoidRootPart.Position + Vector3.new(0, 1.5, 0)
    end

    if v8.InFirstPerson() then
        local position = workspace.CurrentCamera.CFrame.Position

        if not (3 < (position - v429).Magnitude)
            and not workspace:Raycast(v429, position - v429, v8.WorldParams(v8.Targets()))
        then
            return position
        end

        return v429
    end

    local v434 = v8.ToolPoint(a427, a428 or "Muzzle")

    if not v434 or 7 < (v434 - v429).Magnitude then
        return v429
    end

    if workspace:Raycast(v429, v434 - v429, v8.WorldParams(v8.Targets())) then
        return v429
    end

    return v434
end

local v435 = {world = nil, aim = nil, rebuildAt = 0, phase = 0, point = nil, headSees = true, hit = nil}

function v8.TrueAim(a436, a437)
    --[[
      name: TrueAim
      line: 1141
      upvalues:
        localPlayer (copy, index: 1)
        v435 (copy, index: 2)
        v8 (copy, index: 3)
    ]]
    if localPlayer:GetAttribute("TrueAimOff") == true then
        v435.hit = nil
        return nil
    end

    local character = localPlayer.Character
    local head = character and character:FindFirstChild("Head")
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart or not humanoidRootPart:IsA("BasePart") then
        v435.hit = nil
        return nil
    end

    local v441
    local v442 = if head and head:IsA("BasePart") then head.Position else humanoidRootPart.Position + Vector3.new(0, 1.5, 0)
    local timestamp = os.clock()

    if not v435.world or not v435.aim or v435.rebuildAt <= timestamp then
        v435.rebuildAt = timestamp + 0.5
        v435.world = v8.WorldParams(v8.Targets())
        v435.aim = v8.WorldParams(v8.Teammates())
    end

    local v444 = v8.InFirstPerson()

    if v444 then
        v441 = workspace.CurrentCamera.CFrame.Position
    else
        v441 = v8.ToolPoint(a436, a437 or "Muzzle")
    end

    local v445 = v444 and 3 or 7
    v435.phase = (v435.phase + 1) % 3

    if v435.phase == 0 or not v435.point then
        local cFrame = workspace.CurrentCamera.CFrame
        local lookVector = cFrame.LookVector
        local vector3 = cFrame.Position
        local v449 = (humanoidRootPart.Position - vector3):Dot(lookVector)

        if 0 < v449 then
            vector3 += lookVector * math.max(0, v449 - 1.5)
        end

        local raycastResult = workspace:Raycast(vector3, lookVector * 1000, v435.aim)
        v435.point = if raycastResult then raycastResult.Position else vector3 + lookVector * 1000
    else
        local position
        local v452
        local v453, v454, v455, v456, v457 = false, false, false, false, false

        if v435.phase ~= 1 then
            if v441 then
                if v435.headSees then
                    v452 = v441
                    v454 = true
                else
                    v453 = true
                end
            else
                v453 = true
            end
        else
            local headSees = v441 ~= nil
                and (v441 - v442).Magnitude <= v445
                and not workspace:Raycast(v442, v441 - v442, v435.world)
            v435.headSees = headSees
        end

        if v453 then
            v452 = v442
            v454 = true
        end

        if v454 then
            local point = v435.point
            local v460 = point - v452
            local magnitude = v460.Magnitude
            local lookVector = workspace.CurrentCamera.CFrame.LookVector

            if magnitude < 3.5 then
                v457 = true
            elseif not (v460:Dot(lookVector) < 0.2 * magnitude) then
                if const raycastResult = workspace:Raycast(v452, v460 * ((magnitude - 1.5) / magnitude), v435.world) then
                    if not (2 < (raycastResult.Position - point).Magnitude) then
                        v455 = true
                    else
                        position = raycastResult.Position
                        v456 = true
                    end
                else
                    v455 = true
                end
            else
                v457 = true
            end
        end

        if v455 then
            position = nil
            v456 = true
        end

        if v456 then
            v435.hit = position
        end

        if v457 then
            v435.hit = nil
        end
    end

    return v435.hit
end

return v8