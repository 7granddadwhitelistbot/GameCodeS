local v1 = {}
local color3FromRGB = Color3.fromRGB
local color3 = color3FromRGB(166, 226, 236)
local arc = color3FromRGB(137, 217, 233)
local edge = color3FromRGB(82, 194, 222)

local function T(skin, weapon, a9)
    --[[
      name: T
      line: 46
      upvalues:
        color3 (copy, index: 1)
        edge (copy, index: 2)
        arc (copy, index: 3)
    ]]
    local v10 = {tracer = false, crunch = "Skin/TanqrHit_Legendary", crunchKill = "Skin/TanqrKill_Legendary", skin = skin, weapon = weapon, core = color3, edge = edge, arc = arc, spark = color3}

    for v11, v12 in a9 do
        v10[v11] = v12
    end

    return v10
end

local v13 = {}
local v14 = {fireSound = "Skin/TanqrFire_Musket", tracer = true, crunch = "Skin/TanqrHit_Mythical", crunchKill = "Skin/TanqrKill_Mythical"}
local v15 = {skin = "musket_tanqr", weapon = "musket", tracer = false, crunch = "Skin/TanqrHit_Legendary", crunchKill = "Skin/TanqrKill_Legendary", core = color3, edge = edge, arc = arc, spark = color3}

for v16, v17 in v14 do
    local v18 = v17
    v15[v16] = v18
end

local v19 = {fireSound = "Skin/TanqrFire_Crossbow", tracer = true, crunch = "Skin/TanqrHit_Mythical", crunchKill = "Skin/TanqrKill_Mythical"}
local v20 = {skin = "crossbow_tanqr", weapon = "crossbow", tracer = false, crunch = "Skin/TanqrHit_Legendary", crunchKill = "Skin/TanqrKill_Legendary", core = color3, edge = edge, arc = arc, spark = color3}

for v21, v22 in v19 do
    local v23 = v21
    v20[v23] = v22
end

local v24 = {fireSound = "Skin/TanqrFire_Flintlock"}
local v25 = {skin = "flintlock_tanqr", weapon = "flintlock", tracer = false, crunch = "Skin/TanqrHit_Legendary", crunchKill = "Skin/TanqrKill_Legendary", core = color3, edge = edge, arc = arc, spark = color3}

for v26, v27 in v24 do
    v25[v26] = v27
end

local v28 = {fireSound = "Skin/TanqrFire_Blunderbuss"}
local v29 = {skin = "blunderbuss_tanqr", weapon = "blunderbuss", tracer = false, crunch = "Skin/TanqrHit_Legendary", crunchKill = "Skin/TanqrKill_Legendary", core = color3, edge = edge, arc = arc, spark = color3}

for v30, v31 in v28 do
    v29[v30] = v31
end

local v32 = {fireSound = "Skin/TanqrFire_ShortBow"}
local v33 = {skin = "short_bow_tanqr", weapon = "short_bow", tracer = false, crunch = "Skin/TanqrHit_Legendary", crunchKill = "Skin/TanqrKill_Legendary", core = color3, edge = edge, arc = arc, spark = color3}

for v34, v35 in v32 do
    v33[v34] = v35
end

v13[1], v13[2], v13[3], v13[4], v13[5] = v15, v20, v25, v29, v33
v1.DEFS = {}

for _, v37 in v13 do
    v1.DEFS[v37.skin] = v37
end

function v1.Get(defKey)
    --[[
      name: Get
      line: 78
      upvalues:
        v1 (copy, index: 1)
    ]]
    if type(defKey) ~= "string" then
        return nil
    end

    return v1.DEFS[defKey]
end

function v1.For(a39, a40)
    --[[
      name: For
      line: 82
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v41 = v1.Get(a39)

    if not v41 or a40 ~= nil and v41.weapon ~= a40 then
        v41 = nil
    end

    return v41
end

function v1.OfTool(a42)
    --[[
      name: OfTool
      line: 90
      upvalues:
        v1 (copy, index: 1)
    ]]
    if typeof(a42) ~= "Instance" or not a42:IsA("Tool") then
        return nil
    end

    local v43 = v1.Get(a42:GetAttribute("SkinId"))
    local weaponId = a42:GetAttribute("WeaponId")

    if not v43 then
        return nil
    end

    if weaponId ~= nil and weaponId ~= v43.weapon then
        v43 = nil
    end

    return v43
end

function v1.OfModel(a45, a46)
    --[[
      name: OfModel
      line: 103
      upvalues:
        v1 (copy, index: 1)
    ]]
    if typeof(a45) ~= "Instance" then
        return nil
    end

    local v47

    for _, child in a45:GetChildren() do
        if child:IsA("Tool") then
            v47 = v1.OfTool(child)

            if not v47 then
                continue
            end

            if type(a46) == "string" and v47.weapon ~= a46 then
                continue
            end

            return v47
        end
    end

    return nil
end

function v1.ViewTint(a50)
    --[[
      name: ViewTint
      line: 118
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v51 = v1.Get(a50)
    if not v51 then
        return nil, nil
    end

    return v51.core, v51.edge
end

local v52 = nil

local function sfx()
    --[[
      name: sfx
      line: 129
      upvalues:
        v52 (ref, index: 1)
    ]]
    if v52 == nil then
        local success, Sfx = pcall(
            function()
                --[[
                  line: 131
                ]]
                return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Sfx")))
            end
        )

        if not success or type(Sfx) ~= "table" then
            v52 = false
        else
            v52 = Sfx
        end
    end

    return v52 or nil
end

local function has(a57)
    --[[
      name: has
      line: 139
      upvalues:
        v52 (ref, index: 1)
    ]]
    if type(a57) ~= "string" or a57 == "" then
        return false
    end

    if v52 == nil then
        local success, Sfx = pcall(
            function()
                --[[
                  line: 131
                ]]
                return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Sfx")))
            end
        )

        if not success or type(Sfx) ~= "table" then
            v52 = false
        else
            v52 = Sfx
        end
    end

    local v60 = v52 or nil
    if not v60 then
        return false
    end

    local success, result = pcall(v60.Has, a57)

    return success and (result == true)
end

function v1.FireSound(a63, a64)
    --[[
      name: FireSound
      line: 151
      upvalues:
        v52 (ref, index: 1)
    ]]
    if a63 then
        local v65
        local fireSound = a63.fireSound

        if type(fireSound) ~= "string" or fireSound == "" then
            v65 = false
        else
            if v52 == nil then
                local success, Sfx = pcall(
                    function()
                        --[[
                          line: 131
                        ]]
                        return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Sfx")))
                    end
                )

                if not success or type(Sfx) ~= "table" then
                    v52 = false
                else
                    v52 = Sfx
                end
            end

            if const v69 = v52 or nil then
                local success, result = pcall(v69.Has, fireSound)
                v65 = success
                v65 = v65 and result == true
            else
                v65 = false
            end
        end

        if v65 then
            return a63.fireSound
        end
    end

    return a64
end

function v1.Crunch(a72, a73)
    --[[
      name: Crunch
      line: 158
      upvalues:
        v52 (ref, index: 1)
    ]]
    local v74
    local crunchKill, success, Sfx
    local v78
    local v79
    local v80, v81, v82, v83, v84, v85 = false, false, false, false, false, false

    local v86 = function()
        --[[
          line: 131
        ]]
        return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Sfx")))
    end

    if a72 then
        if a73 then
            crunchKill = a72.crunchKill

            if type(crunchKill) ~= "string" then
                v83 = true
            elseif crunchKill ~= "" then
                if v52 ~= nil then
                    v82 = true
                else
                    success, Sfx = pcall(v86)

                    if success then
                        if type(Sfx) ~= "table" then
                            v80 = true
                        else
                            v78 = Sfx
                            v81 = true
                        end
                    else
                        v80 = true
                    end
                end
            else
                v83 = true
            end
        else
            v85 = true
        end
    else
        v85 = true
    end

    if v80 then
        v78 = false
        v81 = true
    end

    if v81 then
        v52 = v78
        v82 = true
    end

    if v82 then
        if const v87 = v52 or nil then
            local success2, result = pcall(v87.Has, crunchKill)
            v79 = success2
            v79 = v79 and result == true
        else
            v79 = false
        end

        v84 = true
    end

    if v83 then
        v79 = false
        v84 = true
    end

    if v84 then
        if v79 then
            v74 = a72.crunchKill
        else
            v85 = true
        end
    end

    if v85 then
        if a72 then
            v74 = a72.crunch
        else
            v74 = nil
        end
    end

    if v74 then
        local v90

        if type(v74) ~= "string" or v74 == "" then
            v90 = false
        else
            if v52 == nil then
                local success3, Sfx2 = pcall(v86)

                if not success3 or type(Sfx2) ~= "table" then
                    v52 = false
                else
                    v52 = Sfx2
                end
            end

            if const v93 = v52 or nil then
                local success4, result = pcall(v93.Has, v74)
                v90 = success4
                v90 = v90 and result == true
            else
                v90 = false
            end
        end

        if v90 then
            if v52 == nil then
                local success5, Sfx3 = pcall(v86)

                if not success5 or type(Sfx3) ~= "table" then
                    v52 = false
                else
                    v52 = Sfx3
                end
            end

            pcall((v52 or nil).Play, v74, nil, {priority = true})
        end
    end
end

local v98 = nil

local function kit()
    --[[
      name: kit
      line: 166
      upvalues:
        v98 (ref, index: 1)
    ]]
    if v98 == nil then
        local success, SkinFxKit = pcall(
            function()
                --[[
                  line: 168
                ]]
                return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("SkinFxKit")))
            end
        )

        if not success or type(SkinFxKit) ~= "table" then
            v98 = false
        else
            v98 = SkinFxKit
        end
    end

    return v98 or nil
end

local v102 = {High = 1, Medium = 0.7, Low = 0.4}

local function stage()
    --[[
      name: stage
      line: 178
      upvalues:
        v102 (copy, index: 1)
    ]]
    local combatQualityLevel
    local instance = game:GetService("Players").LocalPlayer
    instance = instance and instance:FindFirstChildOfClass("PlayerScripts")
    local combatQualityLevel2 = instance and instance:GetAttribute("CombatQualityLevel")
    local v107 = {size = 1}

    if type(combatQualityLevel2) ~= "string" then
        combatQualityLevel = "High"
    else
        combatQualityLevel = combatQualityLevel2
    end

    v107.scale = v102[combatQualityLevel] or 1

    return v107
end

function v1.Muzzle(a108, a109, a110)
    --[[
      name: Muzzle
      line: 194
      upvalues:
        v98 (ref,  index: 1)
        stage (copy, index: 2)
    ]]
    if v98 == nil then
        local success, SkinFxKit = pcall(
            function()
                --[[
                  line: 168
                ]]
                return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("SkinFxKit")))
            end
        )

        if not success or type(SkinFxKit) ~= "table" then
            v98 = false
        else
            v98 = SkinFxKit
        end
    end

    local v113 = v98 or nil
    if not v113 then
        return
    end

    local v114 = stage()
    local v115 = a110 ~= "big" and (a110 ~= "bow" and 1 or 0.7) or 1.4
    local nseq = v113.nseq
    local cseq = v113.cseq
    local cFrame = a109 * CFrame.new(0, 0, v115 * -0.25)

    if a110 ~= "bow" then
        v113.emitter(v114, cFrame, 1, {Texture = "rbxassetid://132385497945381", LightEmission = 0.35, ZOffset = 0.5, FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2, FlipbookMode = Enum.ParticleFlipbookMode.Random, Color = cseq(a108.core, a108.edge), Size = nseq({0, v115 * 0.9, 0, 0.4, v115 * 1.3, 0, 1, v115 * 0.8, 0}), Transparency = nseq({0, 0.05, 0, 0.6, 0.3, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.07), Speed = NumberRange.new(0), Rotation = NumberRange.new(0, 360)})
        v113.emitter(v114, cFrame, 1, {Texture = "rbxassetid://120877893267841", LightEmission = 0.3, Color = cseq(a108.edge), Size = nseq({0, v115 * 1.6, 0, 1, v115 * 2.8, 0}), Transparency = nseq({0, 0.45, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.14), Speed = NumberRange.new(0)})
        local emitter = v113.emitter
        local v120 = {Texture = "rbxassetid://106505437894279", LightEmission = 0.4, Drag = 8, Color = cseq(a108.core, a108.edge), Orientation = Enum.ParticleOrientation.VelocityParallel, EmissionDirection = Enum.NormalId.Front, Size = nseq({0, v115 * 0.3, 0, 1, v115 * 0.06, 0}), Squash = nseq({0, 1.8, 0, 1, 1, 0}), Transparency = nseq({0, 0, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.08, 0.18), Speed = NumberRange.new(v115 * 18, v115 * 34)}
        local newVector2 = Vector2.new
        local x = a110 ~= "big" and 12 or 26
        local y = a110 ~= "big" and 12 or 26
        v120.SpreadAngle = newVector2(x, y)
        v120.Rotation = NumberRange.new(90)
        emitter(v114, cFrame, 9, v120)
        local skinShotLight = Instance.new("Part")
        skinShotLight.Name = "SkinShotLight"
        skinShotLight.Anchored = true
        skinShotLight.CanCollide = false
        skinShotLight.CanQuery = false
        skinShotLight.CanTouch = false
        skinShotLight.CastShadow = false
        skinShotLight.Transparency = 1
        skinShotLight.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
        skinShotLight.CFrame = cFrame

        local instance = Instance.new("PointLight")
        instance.Color = a108.edge
        instance.Brightness = 1
        instance.Range = v115 * 10
        instance.Shadows = false
        instance.Parent = skinShotLight
        local instance2 = workspace:FindFirstChild("FX") or workspace
        skinShotLight.Parent = instance2
        local propertyTable = {Brightness = 0}
        game:GetService("TweenService"):Create(instance, TweenInfo.new(0.09), propertyTable):Play()
        game:GetService("Debris"):AddItem(skinShotLight, 0.15)
    end

    local emitter = v113.emitter
    local v129 = a110 ~= "bow" and 5 or 6
    emitter(v114, cFrame, v129, {Texture = "rbxassetid://106505437894279", LightEmission = 0.4, Color = cseq(a108.arc, a108.edge), Orientation = Enum.ParticleOrientation.VelocityParallel, Size = nseq({0, v115 * 0.22, 0, 1, v115 * 0.05, 0}), Squash = nseq({0, 2, 0, 1, 2.6, 0}), Transparency = nseq({0, 0, 0, 0.6, 0.3, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.05, 0.11), Speed = NumberRange.new(v115 * 6, v115 * 13), SpreadAngle = Vector2.new(180, 180), Rotation = NumberRange.new(90)})
end

local random = nil

local function jagged(a132, a133, a134, a135)
    --[[
      name: jagged
      line: 264
      upvalues:
        random (ref, index: 1)
    ]]
    local vector3
    local v137 = a133 - a132
    local magnitude = v137.Magnitude

    if magnitude < 0.05 then
        return {a132, a133}
    end

    local v139 = v137 / magnitude

    if not (0.95 < math.abs(v139.Y)) then
        vector3 = Vector3.new(0, 1, 0)
    else
        vector3 = Vector3.new(1, 0, 0)
    end

    local unit = v139:Cross(vector3).Unit
    local unit2 = unit:Cross(v139).Unit
    local random2 = random or Random.new()
    random = random2
    local v143 = {a132}

    for index = 1, a134 - 1 do
        local v145 = index / a134
        local v146 = unit * random2:NextNumber(-a135, a135) + unit2 * random2:NextNumber(-a135, a135)
        table.insert(v143, a132 + (v137 * v145) + (v146 * ((function(...) return (...) ^ 0.5 end)((math.sin(v145 * math.pi))))))
    end

    table.insert(v143, a133)

    return v143
end

v1.Jagged = jagged

function v1.Bolt(parent: Instance?, a148, a149: number, a150, a151)
    --[[
      name: Bolt
      line: 288
    ]]
    local skinBolt = Instance.new("Part")
    skinBolt.Name = "SkinBolt"
    skinBolt.Anchored = true
    skinBolt.CanCollide = false
    skinBolt.CanQuery = false
    skinBolt.CanTouch = false
    skinBolt.CastShadow = false
    skinBolt.Transparency = 1
    skinBolt.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
    skinBolt.CFrame = CFrame.new(a148[1])
    local v153 = {}

    for v154, worldPosition in a148 do
        local attachment = Instance.new("Attachment")
        attachment.Name = "P" .. v154
        attachment.Parent = skinBolt
        attachment.WorldPosition = worldPosition
        v153[v154] = attachment
    end

    local v157 = {}

    for index = 1, #a148 - 1 do
        for index2 = 1, 2 do
            local beam = Instance.new("Beam")
            beam.Attachment0 = v153[index]
            beam.Attachment1 = v153[index + 1]
            beam.FaceCamera = true
            beam.Segments = 1
            beam.LightInfluence = 0
            beam.LightEmission = 0.25

            if index2 == 1 then
                beam.Name = "Core"
                beam.Color = ColorSequence.new(a150)
                beam.Width0 = a149
                beam.Width1 = a149
                beam.Transparency = NumberSequence.new(0.05)
                beam.ZOffset = 0.1
            else
                beam.Name = "Halo"
                beam.Color = ColorSequence.new(a151)
                beam.Width0, beam.Width1 = a149 * 5, a149 * 5
                beam.Transparency = NumberSequence.new(0.72)
            end

            beam.Parent = skinBolt
            table.insert(v157, beam)
        end
    end

    skinBolt.Parent = parent

    return v157,
        function(a161)
            --[[
              name: move
              line: 334
              upvalues:
                v153 (copy, index: 1)
            ]]
            for v162, v163 in v153 do
                if const worldPosition = a161[v162] then
                    v163.WorldPosition = worldPosition
                end
            end
        end, skinBolt
end

function v1.FadeBolt(a165, a166, a167, a168, callback, callback2)
    --[[
      name: FadeBolt
      line: 347
    ]]
    local runService = game:GetService("RunService")
    local timestamp = os.clock()
    local v173 = timestamp + 0.045
    local heartbeatConnection = nil

    heartbeatConnection = runService.Heartbeat:Connect(
        function()
            --[[
              line: 352
              upvalues:
                timestamp (copy, index: 1)
                a166 (copy, index: 2)
                a167 (copy, index: 3)
                a168 (copy, index: 4)
                heartbeatConnection (ref,  index: 5)
                callback (copy, index: 6)
                callback2 (copy, index: 7)
                v173 (ref,  index: 8)
                a165 (copy, index: 9)
            ]]
            local elapsedTime = os.clock() - timestamp

            if a166.Parent and not (a167 + a168 < elapsedTime) then
                if callback and callback2 and elapsedTime < a167 then
                    local timestamp2 = os.clock()

                    if v173 <= timestamp2 then
                        v173 = os.clock() + 0.05
                        callback2(callback())
                    end
                end

                local clampedValue = math.clamp((elapsedTime - a167) / a168, 0, 1)

                for _, v179 in a165 do
                    local v180 = v179.Name ~= "Core" and 0.72 or 0.05
                    v179.Transparency = NumberSequence.new(v180 + ((1 - v180) * clampedValue))
                end

                return
            end

            if heartbeatConnection then
                heartbeatConnection:Disconnect()
            end

            a166:Destroy()
        end
    )
end

function v1.Tracer(a181, a182, a183, a184, a185)
    --[[
      name: Tracer
      line: 375
      upvalues:
        jagged (copy, index: 1)
        v1 (copy, index: 2)
    ]]
    if not a181.tracer or a183.Magnitude < 1 then
        return
    end

    local v186, raycastResult
    local workspace = game:GetService("Workspace")
    local instance = workspace:FindFirstChild("FX") or workspace
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    local filterDescendantsInstances = {instance}

    if a185 then
        table.insert(filterDescendantsInstances, a185)
    end

    raycastParams.FilterDescendantsInstances = filterDescendantsInstances
    raycastParams.IgnoreWater = true
    local v192 = {a182}
    local total = 0
    local v194 = 6 / a183.Magnitude
    local total2 = 0
    v186 = a182

    while total < 140 do
        total2 += v194
        local v196 = a182 + (a183 * total2) - Vector3.new(0, ((0.5 * (a184 or 0)) * total2) * total2, 0)
        raycastResult = workspace:Raycast(v186, v196 - v186, raycastParams)

        if raycastResult then
            table.insert(v192, raycastResult.Position)
            break
        end

        table.insert(v192, v196)
        total += (v196 - v186).Magnitude
        v186 = v196
    end

    if #v192 < 2 then
        return
    end

    local function build()
        --[[
          name: build
          line: 413
          upvalues:
            v192 (copy, index: 1)
            jagged (copy, index: 2)
        ]]
        local v198 = {v192[1]}

        for index = 2, #v192 do
            local v200 = jagged(v192[index - 1], v192[index], 2, 0.45)

            for index2 = 2, #v200 do
                table.insert(v198, v200[index2])
            end
        end

        return v198
    end

    local v202, v203, v204 = v1.Bolt(instance, build(), 0.09, a181.core, a181.edge)
    v1.FadeBolt(v202, v204, 0.06, 0.22, build, v203)
end

function v1.HitSpark(a205, vector3: Vector3)
    --[[
      name: HitSpark
      line: 428
      upvalues:
        v98 (ref,  index: 1)
        stage (copy, index: 2)
    ]]
    if v98 == nil then
        local success, SkinFxKit = pcall(
            function()
                --[[
                  line: 168
                ]]
                return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("SkinFxKit")))
            end
        )

        if not success or type(SkinFxKit) ~= "table" then
            v98 = false
        else
            v98 = SkinFxKit
        end
    end

    local v209 = v98 or nil
    if not v209 then
        return
    end

    local v210 = stage()
    local nseq = v209.nseq
    local cseq = v209.cseq
    v209.emitter(v210, CFrame.new(vector3), 1, {Texture = "rbxassetid://121298090783218", LightEmission = 0.4, ZOffset = 1, Color = cseq(a205.spark, a205.edge), Size = nseq({0, 0.4, 0, 0.3, 1.5, 0, 1, 0.2, 0}), Transparency = nseq({0, 0, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.16), Speed = NumberRange.new(0), Rotation = NumberRange.new(0, 360)})
    v209.emitter(
        v210,
        CFrame.new(vector3),
        9,
        {Texture = "rbxassetid://106505437894279", LightEmission = 0.4, Drag = 5, Acceleration = Vector3.new(0, -12, 0), Color = cseq(a205.spark, a205.edge), Orientation = Enum.ParticleOrientation.VelocityParallel, Size = nseq({0, 0.28, 0, 1, 0.05, 0}), Squash = nseq({0, 1.6, 0, 1, 2.2, 0}), Transparency = nseq({0, 0, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.12, 0.24), Speed = NumberRange.new(6, 13), SpreadAngle = Vector2.new(180, 180), Rotation = NumberRange.new(90)}
    )
    v209.emitter(v210, CFrame.new(vector3), 4, {Texture = "rbxassetid://106505437894279", LightEmission = 0.4, Color = cseq(a205.arc, a205.edge), Orientation = Enum.ParticleOrientation.VelocityParallel, Size = nseq({0, 0.2, 0, 1, 0.04, 0}), Squash = nseq({0, 2.4, 0, 1, 2.4, 0}), Lifetime = NumberRange.new(0.05, 0.1), Speed = NumberRange.new(4, 8), SpreadAngle = Vector2.new(180, 180), Rotation = NumberRange.new(90)})
end

return v1