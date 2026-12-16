local contentProvider = game:GetService("ContentProvider")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local Skins = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Skins"))
local v5 = {}
local v6 = nil
local v7 = nil
local instance = nil
local color3 = Color3.fromRGB(128, 132, 142)
local v10 = setmetatable({}, {__mode = "k"})
local v11 = {}
local childNames = {ammo_arrows = "Arrow", ammo_shot = "Ball", ammo_fire_arrows = "FireArrow", fire_arrows = "FireArrow"}
local v13 = {shield = true, palisade = true, harpoon = true, scythe = true}
local v14 = {war_horn = true}
local v15 = {crossbow = true}
local v16 = {bow = "CrossedArrows", gun = "CrossedArrows", melee = "Sword", throwable = "Sword", utility = "Fire", healing = "Star", armor = "Shield"}

local function findWeaponsFolder()
    --[[
      name: findWeaponsFolder
      line: 46
      upvalues:
        instance (ref,  index: 1)
        replicatedStorage (copy, index: 2)
    ]]
    if instance and instance.Parent then
        return instance
    end

    local instance2 = replicatedStorage:FindFirstChild("Assets")
    instance2 = instance2 and instance2:FindFirstChild("Weapons")

    if instance2 then
        instance = instance2
    end

    return instance2
end

local function modelSource(childName)
    --[[
      name: modelSource
      line: 58
      upvalues:
        instance (ref,  index: 1)
        replicatedStorage (copy, index: 2)
        childNames (copy, index: 3)
    ]]
    local instance2

    if instance and instance.Parent then
        instance2 = instance
    else
        local instance3 = replicatedStorage:FindFirstChild("Assets")
        instance3 = instance3 and instance3:FindFirstChild("Weapons")

        if instance3 then
            instance = instance3
        end

        instance2 = instance3
    end

    local child = instance2 and instance2:FindFirstChild(childName)
    if not child then
        local instance4 = replicatedStorage:FindFirstChild("Assets")
        local armor = instance4 and instance4:FindFirstChild("Armor")
        child = armor and armor:FindFirstChild(childName)
        local childName2 = childNames[childName]

        if not child and childName2 then
            instance4 = instance4 and instance4:FindFirstChild("VFX")
            local projectiles = instance4 and instance4:FindFirstChild("Projectiles")
            child = projectiles and projectiles:FindFirstChild(childName2)
        end
    end

    if child and child:GetAttribute("BareHands") == true then
        local assets = replicatedStorage:FindFirstChild("Assets")
        local viewModels = assets and assets:FindFirstChild("ViewModels")

        if const child2 = viewModels
            and (viewModels:FindFirstChild(childName .. "_icon") or viewModels:FindFirstChild(childName)) then
            child = child2
        end
    end

    if child and (child:IsA("Model") or child:IsA("Tool") or child:IsA("BasePart") or child:IsA("Folder")) then
        return child
    end

    return nil
end

local function isArmorSource(a32)
    --[[
      name: isArmorSource
      line: 95
    ]]
    return a32:GetAttribute("Armor") == true
end

local function armorIconPart(a34)
    --[[
      name: armorIconPart
      line: 98
    ]]
    return string.find(string.lower(a34.Name), "boots", 1, true) == nil
end

local function cloneVisual(a36)
    --[[
      name: cloneVisual
      line: 103
    ]]
    local armor = a36:GetAttribute("Armor") == true
    local parent = Instance.new("Model")
    local v39 = false

    local function copyPart(a41)
        --[[
          name: copyPart
          line: 107
          upvalues:
            parent (copy, index: 1)
            v39 (ref,  index: 2)
        ]]
        local success, result = pcall(
            function()
                --[[
                  line: 108
                  upvalues:
                    a41 (copy, index: 1)
                ]]
                return a41:Clone()
            end
        )

        if success and result then
            for _, descendant in result:GetDescendants() do
                if not descendant:IsA("DataModelMesh") then
                    if descendant:IsA("Decal") then
                        continue
                    end

                    if descendant:IsA("Texture") then
                        continue
                    end

                    if not descendant:IsA("SurfaceAppearance") and not descendant:IsA("Attachment") then
                        descendant:Destroy()
                    end
                end
            end

            result.Anchored = true
            result.CanCollide = false
            result.CanQuery = false
            result.CanTouch = false
            result.Parent = parent
            v39 = true
        end
    end

    if a36:IsA("BasePart") then
        copyPart(a36)
    end

    for _, descendant in a36:GetDescendants() do
        if descendant:IsA("BasePart") then
            if not (descendant.Transparency < 1) then
                continue
            end

            if not armor or string.find(string.lower(descendant.Name), "boots", 1, true) == nil then
                if descendant:GetAttribute("NoIcon") ~= true then
                    copyPart(descendant)
                end
            end
        end
    end

    if not v39 then
        parent:Destroy()
        return nil
    end

    if a36:GetAttribute("IconFront") == true and (a36:IsA("Model") or a36:IsA("Tool")) then
        parent.WorldPivot = a36:GetPivot()
    end

    if armor then
        for _, child in parent:GetChildren() do
            if child:IsA("BasePart") then
                if not string.find(string.lower(child.Name), "shoulder", 1, true) then
                    continue
                end

                local x = not (0 < child.Position.X) and 0.5 or -0.5
                child.CFrame += Vector3.new(x, -0.12, 0)
            end
        end
    end

    return parent
end

local function computeArmorFraming(id, model: Model?, a54, a55, a56)
    --[[
      name: computeArmorFraming
      line: 160
      upvalues:
        v11 (copy, index: 1)
    ]]
    local boundingBox, vector3 = model:GetBoundingBox()
    local position = boundingBox.Position
    local v60 = not a56 and Vector3.new(0, 0, 0) or model:GetPivot():VectorToWorldSpace(a56)
    local v61 = position + v60
    local v62 = math.rad((a54 or 24))
    local v63 = math.rad((a55 or 10))
    local vector32 = Vector3.new(math.sin(v62) * math.cos(v63), math.sin(v63), -math.cos(v62) * math.cos(v63))
    local dist = ((math.max(vector3.X * 0.92, vector3.Y * 1.05) * 0.5) * 1.04) / 0.2679491924311227 + vector3.Z
    local v66 = v61 + vector32 * dist
    local pivotInv = model:GetPivot():Inverse()
    v11[id] = {axis = Vector3.new(0, 1, 0), cf = pivotInv * CFrame.lookAt(v66, v61, Vector3.new(0, 1, 0)), dist = dist, center = pivotInv * v61, pivotInv = pivotInv}
end

local function computeFraming(id, model: Model?, a71, a72)
    --[[
      name: computeFraming
      line: 183
      upvalues:
        computeArmorFraming (copy, index: 1)
        v13 (copy, index: 2)
        v15 (copy, index: 3)
        v14 (copy, index: 4)
        v11 (copy, index: 5)
        isArmorSource (copy, index: 6)
    ]]
    if isArmorSource(a71) then
        computeArmorFraming(id, model)
        return
    end

    if a71:GetAttribute("IconFront") == true then
        local iconYaw
        local iconPitch
        local iconOffset
        local iconYaw2 = a71:GetAttribute("IconYaw")
        local iconPitch2 = a71:GetAttribute("IconPitch")
        local iconOffset2 = a71:GetAttribute("IconOffset")

        if type(iconYaw2) ~= "number" then
            iconYaw = 18
        else
            iconYaw = iconYaw2
        end

        if type(iconPitch2) ~= "number" then
            iconPitch = 32
        else
            iconPitch = iconPitch2
        end

        if typeof(iconOffset2) ~= "Vector3" then
            iconOffset = nil
        else
            iconOffset = iconOffset2
        end

        computeArmorFraming(id, model, iconYaw, iconPitch, iconOffset)

        return
    end

    local boundingBox, vector3 = model:GetBoundingBox()
    local v81 = {boundingBox.RightVector, boundingBox.UpVector, boundingBox.LookVector}
    local v82 = {vector3.X, vector3.Y, vector3.Z}
    local v83 = {1, 2, 3}

    table.sort(
        v83,
        function(left: number, right: number)
            --[[
              line: 205
              upvalues:
                v82 (copy, index: 1)
            ]]
            local v86 = v82[left]
            return v82[right] < v86
        end
    )

    local v87 = v81[v83[1]]
    local v88 = v81[v83[2]]
    local handle = a71:FindFirstChild("Handle", true)
    local v90 = if v13[id] and handle then handle:FindFirstChild("Tip") else nil

    if v90 and v90:IsA("Attachment") then
        if (v90.WorldPosition - boundingBox.Position):Dot(v87) < 0 then
            v87 = -v87
        end

        local v91 = -handle.CFrame.LookVector

        if 0 < (v87 - v88):Cross(v87 + v88):Dot(v91) then
            v88 = -v88
        end
    elseif handle and handle:IsA("BasePart") and 0 < (handle.Position - boundingBox.Position):Dot(v87) then
        v87 = -v87
    end

    if v15[id] and handle and handle:IsA("BasePart") and v87:Cross(v88):Dot(handle.CFrame.UpVector) < 0 then
        v88 = -v88
    end

    local v92 = (v87 - v88).Unit
    local unit = (v87 + v88).Unit

    if v14[id] then
        v92 = -v92
    end

    local unit2 = v92:Cross(unit).Unit
    local dist = ((((v82[v83[1]] + v82[v83[2]]) / math.sqrt2) * 0.5) / 0.2679491924311227) * 1 + v82[v83[3]]
    local pivotInv = model:GetPivot():Inverse()
    v11[a72 or id] = {cf = pivotInv * CFrame.fromMatrix(boundingBox.Position + (unit2 * dist), v92, unit, unit2), dist = dist, center = pivotInv * boundingBox.Position, pivotInv = pivotInv}
end

local function clearHolder(parent, a99)
    --[[
      name: clearHolder
      line: 250
    ]]
    if a99.spinConn then
        a99.spinConn:Disconnect()
        a99.spinConn = nil
    end

    for _, v101 in {"WeaponIcon", "WeaponOutline", "WeaponGlow"} do
        if const v102 = parent:FindFirstChild(v101) then
            v102:Destroy()
        end
    end

    a99.vpf = nil
    a99.model = nil
    a99.kind = nil
    a99.outlineCam = nil
end

local function addGlow(parent, a105)
    --[[
      name: addGlow
      line: 268
      upvalues:
        v6 (ref, index: 1)
    ]]
    if a105.opts.glow == false or not v6.Assets.Icons.Glow then
        return
    end

    local new = v6.new
    local v107 = {Name = "WeaponGlow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.25, 1.25), Image = v6.Assets.Icons.Glow}
    local v108 = a105.opts.glowColor or Color3.fromRGB(96, 108, 132)
    v107.ImageColor3 = v108
    v107.ImageTransparency = a105.opts.glowTransparency or 0.25
    v107.ZIndex = parent.ZIndex
    v107.Parent = parent
    new("ImageLabel", v107)
end

local color32 = Color3.fromRGB(226, 232, 242)

local function addOutline(parent, a112, model: Model?, cFrame)
    --[[
      name: addOutline
      line: 288
      upvalues:
        v6 (ref,  index: 1)
        color32 (copy, index: 2)
    ]]
    local v115

    if a112.opts.outline == false then
        return
    end

    local model2 = model:Clone()

    for _, descendant in model2:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Color = Color3.new(1, 1, 1)
            descendant.Material = Enum.Material.SmoothPlastic

            if descendant:IsA("MeshPart") then
                pcall(
                    function()
                        --[[
                          line: 298
                          upvalues:
                            descendant (copy, index: 1)
                        ]]
                        descendant.TextureID = ""
                    end
                )
            end
        elseif descendant:IsA("SpecialMesh") then
            descendant.TextureId = ""
        elseif descendant:IsA("Decal") or descendant:IsA("Texture") or descendant:IsA("SurfaceAppearance") then
            descendant:Destroy()
        end
    end

    local new = v6.new
    local v120 = {Name = "WeaponOutline", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale((a112.opts.outlineScale
        or 1.06), (a112.opts.outlineScale or 1.06)), Ambient = Color3.new(1, 1, 1), LightColor = Color3.new(0, 0, 0)}

    if a112.dim then
        local v121 = a112.opts.outlineColor or color32
        v115 = v121:Lerp(Color3.new(0, 0, 0), 0.4)
    else
        v115 = a112.opts.outlineColor or color32
    end

    v120.ImageColor3 = v115
    v120.ImageTransparency = a112.opts.outlineTransparency or 0.15
    v120.ZIndex = parent.ZIndex
    v120.Parent = parent
    local parent2 = new("ViewportFrame", v120)
    local camera = Instance.new("Camera")
    camera.FieldOfView = 30
    camera.CFrame = cFrame
    camera.Parent = parent2
    parent2.CurrentCamera = camera
    model2.Parent = parent2
    a112.outlineCam = camera
end

local v124 = {0.05, 0.2, 0.45, 0.8, 1.3, 2, 3, 4.5, 6.5}

local function keepRedrawing(a126, a127, model: Model?)
    --[[
      name: keepRedrawing
      line: 336
      upvalues:
        v124 (copy, index: 1)
        contentProvider (copy, index: 2)
    ]]
    local function nudge(a130)
        --[[
          name: nudge
          line: 337
          upvalues:
            a126 (copy, index: 1)
            a127 (copy, index: 2)
        ]]
        if not a126.Parent then
            return
        end

        for _, v132 in a127 do
            if v132.Parent then
                v132.CFrame *= CFrame.new(0, 0, a130 * 4e-04)
            end
        end
    end

    for v133, v134 in v124 do
        local taskDelay = task.delay
        local v136 = v133 % 2 ~= 0 and 1 or -1
        taskDelay(v134, nudge, v136)
    end

    if model then
        task.spawn(
            function()
                --[[
                  line: 351
                  upvalues:
                    contentProvider (copy, index: 1)
                    model (copy, index: 2)
                    nudge (copy, index: 3)
                ]]
                pcall(contentProvider.PreloadAsync, contentProvider, {model})
                nudge(1)
                task.wait(0.1)
                nudge(-1)
            end
        )
    end
end

local function renderModel(parent, a139, id, a141, a142)
    --[[
      name: renderModel
      line: 360
      upvalues:
        cloneVisual (copy, index: 1)
        Skins (copy, index: 2)
        v11 (copy, index: 3)
        computeFraming (copy, index: 4)
        addGlow (copy, index: 5)
        addOutline (copy, index: 6)
        v6 (ref,  index: 7)
        color3 (copy, index: 8)
        keepRedrawing (copy, index: 9)
        runService (copy, index: 10)
    ]]
    local model = cloneVisual(a141)
    if not model then
        return false
    end

    if a139.skin then
        Skins.Apply(model, a139.skin, false)
    end

    model:PivotTo(CFrame.new())
    local v144 = a142 or id

    if not v11[v144] then
        computeFraming(id, model, a141, v144)
    end

    local v145 = v11[v144]
    addGlow(parent, a139)
    addOutline(parent, a139, model, v145.cf)
    local unit = (v145.cf.LookVector - (v145.cf.UpVector * 0.8) + (v145.cf.RightVector * 0.5)).Unit
    local v147 = v145.axis ~= nil
    local new = v6.new
    local v149 = {Name = "WeaponIcon", Size = UDim2.fromScale(1, 1), Ambient = if v147 then Color3.fromRGB(112, 116, 128) else Color3.fromRGB(176, 180, 192), LightColor = if v147 then Color3.fromRGB(255, 248, 238) else Color3.fromRGB(255, 250, 242)}
    v149.LightDirection = unit
    v149.ImageTransparency = a139.opts.transparency or 0
    v149.ImageColor3 = a139.dim and color3 or Color3.new(1, 1, 1)
    v149.ZIndex = parent.ZIndex
    v149.Parent = parent
    local v150 = new("ViewportFrame", v149)
    local currentCamera = Instance.new("Camera")
    currentCamera.FieldOfView = 30
    currentCamera.CFrame = v145.cf
    currentCamera.Parent = v150
    v150.CurrentCamera = currentCamera
    model.Parent = v150
    a139.vpf = v150
    a139.model = model
    a139.kind = "model"

    if not a139.opts.spin then
        local v152 = {currentCamera}

        if a139.outlineCam then
            table.insert(v152, a139.outlineCam)
        end

        keepRedrawing(v150, v152, model)
    end

    if a139.opts.spin then
        local cframe = CFrame.new(v145.center)
        local elapsedTime = 0

        a139.spinConn = runService.RenderStepped:Connect(
            function(deltaTime: number)
                --[[
                  line: 412
                  upvalues:
                    v150 (copy, index: 1)
                    parent (copy, index: 2)
                    elapsedTime (ref,  index: 3)
                    cframe (copy, index: 4)
                    v145 (copy, index: 5)
                    currentCamera (copy, index: 6)
                    a139 (copy, index: 7)
                ]]
                if not v150.Parent then
                    return
                end

                if not parent.Visible or not parent:IsDescendantOf(game) then
                    return
                end

                local v156
                elapsedTime += deltaTime
                local v157 = cframe:Inverse() * v145.cf
                local cframeFromAxisAngle = CFrame.fromAxisAngle
                local v159 = v145.axis or v145.cf.UpVector
                local v160 = math.sin(elapsedTime * 0.9)

                if v145.axis then
                    v156 = 0.6
                    v156 = a139
                else
                    v156 = 0.87
                    v156 = a139
                end

                currentCamera.CFrame = (cframe * cframeFromAxisAngle(v159, v160 * v156)) * v157

                if const outlineCam = v156.outlineCam then
                    outlineCam.CFrame = currentCamera.CFrame
                end
            end
        )
    end

    return true
end

local function renderImage(parent, a164, image, a166, a167: number?)
    --[[
      name: renderImage
      line: 432
      upvalues:
        v6 (ref, index: 1)
    ]]
    local v168
    local v169 = a167 or 0
    local new = v6.new
    local v171 = {Name = "WeaponIcon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1 - v169, 0, 1 - v169, 0), Image = image}

    if a164.dim then
        local startValue = a166 or Color3.new(1, 1, 1)
        v168 = startValue:Lerp(Color3.new(0, 0, 0), 0.45)
    else
        v168 = a166 or Color3.new(1, 1, 1)
    end

    v171.ImageColor3 = v168
    v171.ImageTransparency = a164.opts.transparency or 0
    v171.ScaleType = Enum.ScaleType.Fit
    v171.ZIndex = parent.ZIndex
    v171.Parent = parent
    new("ImageLabel", v171)
end

local function sourceFor(childName: string, a175)
    --[[
      name: sourceFor
      line: 449
      upvalues:
        modelSource (copy, index: 1)
        Skins (copy, index: 2)
    ]]
    local instance = modelSource(childName)

    if instance and a175 then
        local v177 = Skins.Source(childName, a175, false)

        if v177 and v177 ~= instance then
            return v177, childName .. "@" .. a175
        end
    end

    return instance, nil
end

local function render(parent, a180)
    --[[
      name: render
      line: 460
      upvalues:
        clearHolder (copy, index: 1)
        modelSource (copy, index: 2)
        Skins (copy, index: 3)
        renderModel (copy, index: 4)
        v7 (ref,  index: 5)
        renderImage (copy, index: 6)
        v6 (ref,  index: 7)
        v16 (copy, index: 8)
    ]]
    local v181, v182
    clearHolder(parent, a180)
    local id = a180.id
    if not id then
        return
    end

    local skin = a180.skin
    local instance = modelSource(id)

    if instance then
        if skin then
            local v186 = Skins.Source(id, skin, false)

            if v186 and v186 ~= instance then
                v182 = id .. "@" .. skin
                v181 = v186
            else
                v181, v182 = instance, nil
            end
        else
            v181, v182 = instance, nil
        end
    else
        v181, v182 = instance, nil
    end

    if v181 and not a180.opts.noModel and renderModel(parent, a180, id, v181, v182) then
        return
    end

    local v187 = v7.Get(id)
    local icon = v187 and v187.icon

    if type(icon) == "string" and icon ~= "" then
        renderImage(parent, a180, icon)
        a180.kind = "icon"

        return
    elseif const image = v6.Assets.WeaponArt and v6.Assets.WeaponArt[id] then
        renderImage(parent, a180, image, nil, 0.06)
        a180.kind = "art"

        return
    end

    local icons = v6.Assets.Icons
    local category = v187 and v187.category or "melee"

    if const icon2 = icons[v16[category] or "Sword"] then
        renderImage(parent, a180, icon2, v6.Theme.Colors.TextMuted, 0.4)
    end

    a180.kind = "glyph"
end

local v193 = {}
local v194 = {}

local function fetchKey(a196, a197)
    --[[
      name: fetchKey
      line: 494
    ]]
    if a197 then
        return a196 .. "@" .. a197
    end

    return a196
end

function v5.Preload(childName: string, a199, a200)
    --[[
      name: Preload
      line: 497
      upvalues:
        v193 (copy, index: 1)
        v194 (copy, index: 2)
        modelSource (copy, index: 3)
        Skins (copy, index: 4)
        cloneVisual (copy, index: 5)
        contentProvider (copy, index: 6)
    ]]
    local v201 = if a199 then childName .. "@" .. a199 else childName

    if v193[v201] then
        return true
    end

    if not v194[v201] then
        local v202
        local instance = modelSource(childName)

        if instance then
            if a199 then
                local v204 = Skins.Source(childName, a199, false)

                if v204 and v204 ~= instance then
                    local _ = childName .. "@" .. a199
                    v202 = v204
                else
                    v202 = instance
                end
            else
                v202 = instance
            end
        else
            v202 = instance
        end

        local v206 = v202 and cloneVisual(v202)
        if not v206 then
            return false
        end

        if a199 then
            Skins.Apply(v206, a199, false)
        end

        v194[v201] = true

        task.spawn(
            function()
                --[[
                  line: 512
                  upvalues:
                    contentProvider (copy, index: 1)
                    v206 (copy, index: 2)
                    v193 (copy, index: 3)
                    v201 (copy, index: 4)
                    v194 (copy, index: 5)
                ]]
                pcall(contentProvider.PreloadAsync, contentProvider, {v206})
                v206:Destroy()
                v193[v201] = true
                v194[v201] = nil
            end
        )
    end

    local timestamp = os.clock()

    while not v193[v201] and os.clock() - timestamp < (a200 or 3) do
        task.wait()
    end

    local v208 = v193[v201] == true
    return v208
end

function v5.IsFetched(a209, a210)
    --[[
      name: IsFetched
      line: 528
      upvalues:
        v193 (copy, index: 1)
    ]]
    local v211 = if a210 then a209 .. "@" .. a210 else a209
    return v193[v211] == true
end

function v5.PreloadSkins(a212)
    --[[
      name: PreloadSkins
      line: 533
      upvalues:
        Skins (copy, index: 1)
        v5 (copy, index: 2)
    ]]
    for _, v214 in a212 do
        if const v215 = Skins.Get(v214) then
            v5.Preload(v215.weapon, v215.id, 0)
        end
    end
end

function v5.Set(key, id, a218)
    --[[
      name: Set
      line: 543
      upvalues:
        v10 (copy, index: 1)
        v193 (copy, index: 2)
        v5 (copy, index: 3)
        render (copy, index: 4)
    ]]
    local skin
    local v220 = v10[key]

    if a218 and type(a218.skin) == "string" then
        skin = a218.skin
    else
        skin = nil
    end

    if v220
        and v220.id == id
        and v220.skin == skin
        and v220.kind ~= nil
        and v220.kind ~= "glyph"
        and v220.kind ~= "art"
    then
        return
    end

    if not v220 then
        v220 = {id = id, opts = a218 or {}}
        v10[key] = v220

        key.Destroying:Connect(
            function()
                --[[
                  line: 552
                  upvalues:
                    v10 (copy, index: 1)
                    key (copy, index: 2)
                ]]
                local v221 = v10[key]

                if v221 and v221.spinConn then
                    v221.spinConn:Disconnect()
                end

                v10[key] = nil
            end
        )
    end

    v220.id = id
    v220.skin = skin
    v220.opts = a218 or v220.opts or {}

    if id and skin and not v220.opts.noModel then
        local v222 = if skin then id .. "@" .. skin else id

        if not v193[v222] then
            task.spawn(
                function()
                    --[[
                      line: 566
                      upvalues:
                        v5 (copy, index: 1)
                        id (copy, index: 2)
                        skin (copy, index: 3)
                        v10 (copy, index: 4)
                        key (copy, index: 5)
                        v220 (copy, index: 6)
                        render (copy, index: 7)
                    ]]
                    v5.Preload(id, skin, 6)

                    if v10[key] == v220 and v220.id == id and v220.skin == skin and key.Parent then
                        render(key, v220)
                    end
                end
            )

            return
        end
    end

    render(key, v220)
end

function v5.SetDim(key, dim)
    --[[
      name: SetDim
      line: 578
      upvalues:
        v10 (copy, index: 1)
        color32 (copy, index: 2)
        color3 (copy, index: 3)
    ]]
    local v225 = v10[key]
    if v225 then
        v225.dim = dim
    end

    local weaponOutline = key:FindFirstChild("WeaponOutline")

    if weaponOutline and weaponOutline:IsA("ViewportFrame") then
        local v227 = v225 and v225.opts and v225.opts.outlineColor or color32
        weaponOutline.ImageColor3 = if dim then v227:Lerp(Color3.new(0, 0, 0), 0.4) else v227
    end

    local weaponIcon = key:FindFirstChild("WeaponIcon")

    if weaponIcon and weaponIcon:IsA("ViewportFrame") then
        weaponIcon.ImageColor3 = if dim then color3 else Color3.new(1, 1, 1)
        return
    end

    if weaponIcon and weaponIcon:IsA("ImageLabel") then
        local v229 = weaponIcon:GetAttribute("BaseColor")

        if typeof(v229) ~= "Color3" then
            v229 = weaponIcon.ImageColor3
            weaponIcon:SetAttribute("BaseColor", v229)
        end

        weaponIcon.ImageColor3 = if dim then v229:Lerp(Color3.new(0, 0, 0), 0.45) else v229
    end
end

function v5.SetTransparency(a230, imageTransparency)
    --[[
      name: SetTransparency
      line: 601
    ]]
    local weaponIcon = a230:FindFirstChild("WeaponIcon")

    if weaponIcon and (weaponIcon:IsA("ViewportFrame") or weaponIcon:IsA("ImageLabel")) then
        weaponIcon.ImageTransparency = imageTransparency
    end
end

function v5.Init(a233, a234)
    --[[
      name: Init
      line: 608
      upvalues:
        v6 (ref,  index: 1)
        v7 (ref,  index: 2)
        v11 (copy, index: 3)
        v10 (copy, index: 4)
        render (copy, index: 5)
        instance (ref,  index: 6)
        replicatedStorage (copy, index: 7)
        contentProvider (copy, index: 8)
        modelSource (copy, index: 9)
    ]]
    local instance2
    v6 = a233
    v7 = a234

    local function hook(a237)
        --[[
          name: hook
          line: 612
          upvalues:
            v11 (copy, index: 1)
            v10 (copy, index: 2)
            render (copy, index: 3)
        ]]
        a237.ChildAdded:Connect(
            function(a238)
                --[[
                  line: 613
                  upvalues:
                    v11 (copy, index: 1)
                    v10 (copy, index: 2)
                    render (copy, index: 3)
                ]]
                v11[a238.Name] = nil

                for parent, v240 in v10 do
                    if v240.id == a238.Name and v240.kind ~= "model" then
                        task.defer(render, parent, v240)
                    end
                end
            end
        )
    end

    task.delay(
        3,
        function()
            --[[
              line: 624
              upvalues:
                instance (ref,  index: 1)
                replicatedStorage (copy, index: 2)
                contentProvider (copy, index: 3)
            ]]
            local instance2

            if instance and instance.Parent then
                instance2 = instance
            else
                local instance3 = replicatedStorage:FindFirstChild("Assets")
                instance3 = instance3 and instance3:FindFirstChild("Weapons")

                if instance3 then
                    instance = instance3
                end

                instance2 = instance3
            end

            if not instance2 then
                return
            end

            local v243 = {}

            for _, child in instance2:GetChildren() do
                if child:FindFirstChildWhichIsA("SurfaceAppearance", true) then
                    table.insert(v243, child)
                end
            end

            if 0 < #v243 then
                pcall(contentProvider.PreloadAsync, contentProvider, v243)
            end
        end
    )

    if instance and instance.Parent then
        instance2 = instance
    else
        local assets = replicatedStorage:FindFirstChild("Assets")
        local weapons = assets and assets:FindFirstChild("Weapons")
        if weapons then
            instance = weapons
        end

        instance2 = weapons
    end

    if instance2 then
        instance2.ChildAdded:Connect(
            function(child)
                --[[
                  line: 613
                  upvalues:
                    v11 (copy, index: 1)
                    v10 (copy, index: 2)
                    render (copy, index: 3)
                ]]
                v11[child.Name] = nil

                for parent, v250 in v10 do
                    if v250.id == child.Name and v250.kind ~= "model" then
                        task.defer(render, parent, v250)
                    end
                end
            end
        )

        return
    end

    task.spawn(
        function()
            --[[
              line: 643
              upvalues:
                replicatedStorage (copy, index: 1)
                instance (ref,  index: 2)
                v11 (copy, index: 3)
                v10 (copy, index: 4)
                render (copy, index: 5)
                modelSource (copy, index: 6)
            ]]
            local assets = replicatedStorage:WaitForChild("Assets", 30)
            if not assets then
                return
            elseif const weapons = assets:FindFirstChild("Weapons") or assets:WaitForChild("Weapons", 120) then
                instance = weapons

                weapons.ChildAdded:Connect(
                    function(child: Instance)
                        --[[
                          line: 613
                          upvalues:
                            v11 (copy, index: 1)
                            v10 (copy, index: 2)
                            render (copy, index: 3)
                        ]]
                        v11[child.Name] = nil

                        for parent, v255 in v10 do
                            if v255.id == child.Name and v255.kind ~= "model" then
                                task.defer(render, parent, v255)
                            end
                        end
                    end
                )

                for parent, v257 in v10 do
                    if v257.kind ~= "model" and modelSource((v257.id or "")) then
                        task.defer(render, parent, v257)
                    end
                end
            end
        end
    )
end

return v5