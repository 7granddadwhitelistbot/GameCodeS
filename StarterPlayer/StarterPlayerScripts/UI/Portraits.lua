local _ = game:GetService("Players")
local contentProvider = game:GetService("ContentProvider")
local v3 = {}
local v4 = nil
local v5 = nil
local v6 = {}
local v7 = setmetatable({}, {__mode = "k"})
local texts = setmetatable({}, {__mode = "k"})
local v9 = {Head = true, UpperTorso = true, Torso = true}

local function cloneOf(a11)
    --[[
      name: cloneOf
      line: 36
    ]]
    local success, result = pcall(
        function()
            --[[
              line: 37
              upvalues:
                a11 (copy, index: 1)
            ]]
            local archivable = a11.Archivable
            a11.Archivable = true
            local v15 = a11:Clone()
            a11.Archivable = archivable

            return v15
        end
    )

    if success then
        return result
    end

    return nil
end

local function stripPart(a17)
    --[[
      name: stripPart
      line: 47
    ]]
    a17.LocalTransparencyModifier = 0

    for _, descendant in a17:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 0
        elseif descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0
        end
    end

    for _, descendant in a17:GetDescendants() do
        if descendant:IsA("JointInstance")
            or descendant:IsA("Constraint")
            or descendant:IsA("LuaSourceContainer")
            or descendant:IsA("Sound")
            or descendant:IsA("ParticleEmitter")
            or descendant:IsA("Light")
            or descendant:IsA("Trail")
            or descendant:IsA("Beam")
            or descendant:IsA("BillboardGui")
            or descendant:IsA("ProximityPrompt")
            or descendant:IsA("Highlight")
        then
            descendant:Destroy()
        end
    end

    a17.Anchored = true
    a17.CanCollide = false
    a17.CanQuery = false
    a17.CanTouch = false
end

local rerender = nil
local prepare = nil
local capture = nil

capture = function(key, rig)
    --[[
      name: capture
      line: 78
      upvalues:
        v9 (copy, index: 1)
        stripPart (copy, index: 2)
        v6 (copy, index: 3)
        prepare (ref,  index: 4)
        rerender (ref,  index: 5)
        v5 (ref,  index: 6)
        capture (ref,  index: 7)
    ]]
    local head = rig:FindFirstChild("Head")
    local v28 = rig:FindFirstChild("UpperTorso") or rig:FindFirstChild("Torso")

    if not head or not head:IsA("BasePart") or not v28 or not v28:IsA("BasePart") then
        return nil
    end

    if 0.9 <= head.Transparency or 0.9 <= v28.Transparency then
        return nil
    end

    local vector3
    local portrait = Instance.new("Model")
    portrait.Name = "Portrait"
    local lookVector = v28.CFrame.LookVector
    local vector32 = Vector3.new(lookVector.X, 0, lookVector.Z)

    if not (0.01 < vector32.Magnitude) then
        vector3 = Vector3.new(0, 0, -1)
    else
        vector3 = vector32.Unit
    end

    local head2 = CFrame.lookAt(head.Position, head.Position + vector3)

    for _, child in rig:GetChildren() do
        if child:IsA("BasePart") and v9[child.Name] then
            local result

            local success, result2 = pcall(
                function()
                    --[[
                      line: 37
                      upvalues:
                        child (copy, index: 1)
                    ]]
                    local archivable = child.Archivable
                    child.Archivable = true
                    local v40 = child:Clone()
                    child.Archivable = archivable

                    return v40
                end
            )

            if success then
                result = result2
            else
                result = nil
            end

            if result then
                stripPart(result)
                result.CFrame = child.CFrame
                result.Parent = portrait
            end
        elseif child:IsA("Accessory") or child:IsA("Accoutrement") then
            if const handle = child:FindFirstChild("Handle") then
                local result

                if not handle:IsA("BasePart") then
                    continue
                end

                if not ((handle.Position - head2.Position).Magnitude < 3.2) then
                    continue
                end

                local success, result3 = pcall(
                    function()
                        --[[
                          line: 37
                          upvalues:
                            child (copy, index: 1)
                        ]]
                        local archivable = child.Archivable
                        child.Archivable = true
                        local v46 = child:Clone()
                        child.Archivable = archivable

                        return v46
                    end
                )

                if success then
                    result = result3
                else
                    result = nil
                end

                if not result then
                    continue
                end

                if const handle2 = result:FindFirstChild("Handle") then
                    stripPart(handle2)
                    handle2.CFrame = handle.CFrame
                end

                result.Parent = portrait
            end
        elseif child:IsA("Shirt")
            or child:IsA("Pants")
            or child:IsA("ShirtGraphic")
            or child:IsA("BodyColors")
            or child:IsA("CharacterMesh")
        then
            local result

            local success, result4 = pcall(
                function()
                    --[[
                      line: 37
                      upvalues:
                        child (copy, index: 1)
                    ]]
                    local archivable = child.Archivable
                    child.Archivable = true
                    local v52 = child:Clone()
                    child.Archivable = archivable

                    return v52
                end
            )

            if success then
                result = result4
            else
                result = nil
            end

            if result then
                result.Parent = portrait
            end
        end
    end

    local humanoid = Instance.new("Humanoid")
    humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    humanoid.Parent = portrait
    local v54 = {ready = false, readyAt = 0, model = portrait, head = head2, at = os.clock(), rig = rig}
    local v55 = v6[key]
    v6[key] = v54

    if v55 then
        v55.model:Destroy()
    end

    prepare(key, v54)

    if v55 then
        rerender(key)
        return v54
    end

    task.delay(
        2.5,
        function()
            --[[
              line: 138
              upvalues:
                v6 (copy, index: 1)
                key (copy, index: 2)
                v54 (copy, index: 3)
                v5 (ref,  index: 4)
                rig (copy, index: 5)
                capture (ref,  index: 6)
            ]]
            if v6[key] ~= v54 then
                return
            end

            local v56 = v5.Find(key) or rig

            if v56 and v56.Parent then
                capture(key, v56)
            end
        end
    )

    return v54
end

local function clearRender(a58)
    --[[
      name: clearRender
      line: 151
    ]]
    for _, v60 in {"RigHead", "RigBack"} do
        if const v61 = a58:FindFirstChild(v60) then
            v61:Destroy()
        end
    end
end

local function silhouette(parent, a64: boolean?)
    --[[
      name: silhouette
      line: 160
      upvalues:
        clearRender (copy, index: 1)
        v4 (ref,  index: 2)
    ]]
    local name

    if not a64 then
        clearRender(parent)
    end

    local new = v4.new
    local v67 = {BackgroundTransparency = 0.2}

    if a64 then
        name = "RigBack"
    else
        name = "RigHead"
    end

    v67.Name = name
    v67.Size = UDim2.fromScale(1, 1)
    v67.BackgroundColor3 = Color3.fromRGB(44, 48, 60)
    v67.ZIndex = parent.ZIndex
    v67.Parent = parent
    local parent2 = new("Frame", v67)

    if const uiCorner = parent:FindFirstChildOfClass("UICorner") then
        uiCorner:Clone().Parent = parent2
    end

    local icon = v4.Icon
    local color3 = Color3.fromRGB(110, 118, 136)
    local v72 = {AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), ZIndex = parent.ZIndex, Parent = parent2}
    icon("person", 0, color3, v72).Size = UDim2.fromScale(0.72, 0.8)
end

local function watchCard(a74, a75, a76, a77)
    --[[
      name: watchCard
      line: 191
    ]]
    local cFrame = a76.CFrame

    task.spawn(
        function()
            --[[
              line: 193
              upvalues:
                a75 (copy, index: 1)
                a74 (copy, index: 2)
                a76 (copy, index: 3)
                cFrame (copy, index: 4)
                a77 (copy, index: 5)
            ]]
            local v79, v80, rigBack
            local timestamp = os.clock()
            local count = 0
            v79, v80 = a75, a74

            while v79.Parent == v80 and a76.Parent == v79 do
                count += 1
                local newCFrame = CFrame.new
                local z = count % 2 ~= 0 and 4e-04 or 0
                a76.CFrame = cFrame * newCFrame(0, 0, z)

                if a77.ready and 0.5 < os.clock() - a77.readyAt then
                    if 0.5 < os.clock() - timestamp then
                        rigBack = v80:FindFirstChild("RigBack")

                        if rigBack then
                            rigBack:Destroy()
                        end

                        for index = 1, 4 do
                            task.wait(0.5)

                            if v79.Parent == v80 then
                                local newCFrame2 = CFrame.new
                                local z2 = index % 2 ~= 0 and 4e-04 or 0
                                a76.CFrame = cFrame * newCFrame2(0, 0, z2)
                            end
                        end

                        return
                    end
                end

                if 15 < os.clock() - timestamp then
                    return
                end

                task.wait(0.2)
                v79, v80 = a75, a74
            end
        end
    )
end

local function renderTemplate(parent, a91)
    --[[
      name: renderTemplate
      line: 221
      upvalues:
        clearRender (copy, index: 1)
        silhouette (copy, index: 2)
        v4 (ref,  index: 3)
    ]]
    clearRender(parent)
    silhouette(parent, true)
    local new = v4.new
    local v93 = {Name = "RigHead", Size = UDim2.fromScale(1, 1), Ambient = Color3.fromRGB(150, 150, 150), LightColor = Color3.fromRGB(235, 232, 226), ZIndex = parent.ZIndex}
    local v94 = parent:GetAttribute("PortraitTint") or Color3.new(1, 1, 1)
    v93.ImageColor3 = v94
    v93.ImageTransparency = parent:GetAttribute("PortraitFade") or 0
    v93.Parent = parent
    local parent2 = new("ViewportFrame", v93)

    if const uiCorner = parent:FindFirstChildOfClass("UICorner") then
        uiCorner:Clone().Parent = parent2
    end

    a91.model:Clone().Parent = parent2
    local head = a91.head
    local v98 = head.Position - head.UpVector * 0.15
    local v99 = (head.Position + (head.LookVector * 3.9)) + (head.RightVector * 0.8) + head.UpVector * 0.35
    local currentCamera = Instance.new("Camera")
    currentCamera.FieldOfView = 30
    currentCamera.CFrame = CFrame.lookAt(v99, v98)
    currentCamera.Parent = parent2
    parent2.CurrentCamera = currentCamera
    parent2.LightDirection = (v98 - v99).Unit + Vector3.new(0, -0.6000000238418579, 0)
    local cFrame = currentCamera.CFrame

    task.spawn(
        function()
            --[[
              line: 193
              upvalues:
                parent2 (copy, index: 1)
                parent (copy, index: 2)
                currentCamera (copy, index: 3)
                cFrame (copy, index: 4)
                a91 (copy, index: 5)
            ]]
            local v102, v103, rigBack
            local timestamp = os.clock()
            local count = 0
            v102, v103 = parent2, parent

            while v102.Parent == v103 and currentCamera.Parent == v102 do
                count += 1
                local newCFrame = CFrame.new
                local z = count % 2 ~= 0 and 4e-04 or 0
                currentCamera.CFrame = cFrame * newCFrame(0, 0, z)

                if a91.ready and 0.5 < os.clock() - a91.readyAt then
                    if 0.5 < os.clock() - timestamp then
                        rigBack = v103:FindFirstChild("RigBack")

                        if rigBack then
                            rigBack:Destroy()
                        end

                        for index = 1, 4 do
                            task.wait(0.5)

                            if v102.Parent == v103 then
                                local newCFrame2 = CFrame.new
                                local z2 = index % 2 ~= 0 and 4e-04 or 0
                                currentCamera.CFrame = cFrame * newCFrame2(0, 0, z2)
                            end
                        end

                        return
                    end
                end

                if 15 < os.clock() - timestamp then
                    return
                end

                task.wait(0.2)
                v102, v103 = parent2, parent
            end
        end
    )
end

rerender = function(key)
    --[[
      name: rerender
      line: 255
      upvalues:
        v6 (copy, index: 1)
        texts (copy, index: 2)
        renderTemplate (ref,  index: 3)
    ]]
    local v113 = v6[key]
    if not v113 then
        return
    end

    local v114 = "rig:" .. key

    for parent, v116 in texts do
        if v116 == v114 and parent.Parent then
            renderTemplate(parent, v113)
        end
    end
end

local function contentIds(model)
    --[[
      name: contentIds
      line: 268
    ]]
    local v119 = {}
    local v120 = {}

    local function add(key)
        --[[
          name: add
          line: 271
          upvalues:
            v119 (copy, index: 1)
            v120 (copy, index: 2)
        ]]
        if type(key) == "string" and key ~= "" and not v119[key] then
            v119[key] = true
            table.insert(v120, key)
        end
    end

    for _, descendant in model:GetDescendants() do
        pcall(
            function()
                --[[
                  line: 278
                  upvalues:
                    descendant (copy, index: 1)
                    v119 (copy, index: 2)
                    v120 (copy, index: 3)
                ]]
                if descendant:IsA("MeshPart") then
                    local meshId = descendant.MeshId

                    if type(meshId) == "string" and meshId ~= "" and not v119[meshId] then
                        v119[meshId] = true
                        table.insert(v120, meshId)
                    end

                    local textureId = descendant.TextureID

                    if type(textureId) == "string" and textureId ~= "" and not v119[textureId] then
                        v119[textureId] = true
                        table.insert(v120, textureId)
                    end
                elseif descendant:IsA("SpecialMesh") then
                    local meshId = descendant.MeshId

                    if type(meshId) == "string" and meshId ~= "" and not v119[meshId] then
                        v119[meshId] = true
                        table.insert(v120, meshId)
                    end

                    local textureId = descendant.TextureId

                    if type(textureId) == "string" and textureId ~= "" and not v119[textureId] then
                        v119[textureId] = true
                        table.insert(v120, textureId)
                    end
                elseif descendant:IsA("Decal") then
                    local texture = descendant.Texture

                    if type(texture) == "string" and texture ~= "" and not v119[texture] then
                        v119[texture] = true
                        table.insert(v120, texture)
                    end
                elseif descendant:IsA("Shirt") then
                    local shirtTemplate = descendant.ShirtTemplate

                    if type(shirtTemplate) == "string" and shirtTemplate ~= "" and not v119[shirtTemplate] then
                        v119[shirtTemplate] = true
                        table.insert(v120, shirtTemplate)
                    end
                elseif descendant:IsA("Pants") then
                    local pantsTemplate = descendant.PantsTemplate

                    if type(pantsTemplate) == "string" and pantsTemplate ~= "" and not v119[pantsTemplate] then
                        v119[pantsTemplate] = true
                        table.insert(v120, pantsTemplate)
                    end
                elseif descendant:IsA("ShirtGraphic") then
                    local graphic = descendant.Graphic

                    if type(graphic) == "string" and graphic ~= "" and not v119[graphic] then
                        v119[graphic] = true
                        table.insert(v120, graphic)
                    end
                end
            end
        )
    end

    return v120
end

local v133 = {}
v133[Enum.AssetFetchStatus.Success] = true
v133[Enum.AssetFetchStatus.Failure] = true
v133[Enum.AssetFetchStatus.TimedOut] = true

prepare = function(a134, a135)
    --[[
      name: prepare
      line: 302
      upvalues:
        contentIds (copy, index: 1)
        contentProvider (copy, index: 2)
        v133 (copy, index: 3)
    ]]
    task.spawn(
        function()
            --[[
              line: 303
              upvalues:
                contentIds (copy, index: 1)
                a135 (copy, index: 2)
                contentProvider (copy, index: 3)
                v133 (copy, index: 4)
            ]]
            local contentIdList = contentIds(a135.model)

            if 0 < #contentIdList then
                task.spawn(
                    function()
                        --[[
                          line: 306
                          upvalues:
                            contentProvider (copy, index: 1)
                            contentIdList (copy, index: 2)
                        ]]
                        pcall(
                            function()
                                --[[
                                  line: 307
                                  upvalues:
                                    contentProvider (copy, index: 1)
                                    contentIdList (copy, index: 2)
                                ]]
                                contentProvider:PreloadAsync(contentIdList)
                            end
                        )
                    end
                )
                local timestamp = os.clock()

                while os.clock() - timestamp < 8 do
                    local v138 = true

                    for _, contentId in contentIdList do
                        local success, assetFetchStatus = pcall(
                            function()
                                --[[
                                  line: 315
                                  upvalues:
                                    contentProvider (copy, index: 1)
                                    contentId (copy, index: 2)
                                ]]
                                return contentProvider:GetAssetFetchStatus(contentId)
                            end
                        )

                        if success and not v133[assetFetchStatus] then
                            v138 = false
                            break
                        end
                    end

                    if v138 then
                        break
                    end

                    task.wait(0.15)
                end
            end

            a135.ready = true
            a135.readyAt = os.clock()
        end
    )
end

function v3.SetTint(tint, imageColor3, imageTransparency)
    --[[
      name: SetTint
      line: 335
    ]]
    tint:SetAttribute("PortraitTint", imageColor3)
    tint:SetAttribute("PortraitFade", imageTransparency)
    tint.ImageColor3 = imageColor3
    tint.ImageTransparency = imageTransparency
    local rigHead = tint:FindFirstChild("RigHead")

    if rigHead and rigHead:IsA("ViewportFrame") then
        rigHead.ImageColor3 = imageColor3
        rigHead.ImageTransparency = imageTransparency
    end
end

function v3.ThumbFor(a147, a148)
    --[[
      name: ThumbFor
      line: 348
      upvalues:
        v5 (ref, index: 1)
    ]]
    local v149

    if type(a147) ~= "table" then
        v149 = a147
    else
        v149 = a147.userId
    end

    if not v5.IsRealUserId(v149) and (not v5.TrustAllUserIds or type(v149) ~= "number" or not (0 < v149)) then
        return ""
    end

    local v150 = a148 or 150
    local v151 = v150 <= 48 and 48 or v150 <= 60 and 60 or v150 <= 150 and 150 or 420

    return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=%d&h=%d", v149, v151, v151)
end

function v3.ImageFor(a152, a153)
    --[[
      name: ImageFor
      line: 359
      upvalues:
        v3 (copy, index: 1)
    ]]
    return v3.ThumbFor(a152, a153)
end

function v3.Apply(key, value, a156)
    --[[
      name: Apply
      line: 364
      upvalues:
        v3 (copy, index: 1)
        texts (copy, index: 2)
        v7 (copy, index: 3)
        clearRender (copy, index: 4)
        silhouette (copy, index: 5)
        v6 (copy, index: 6)
        v5 (ref,  index: 7)
        capture (ref,  index: 8)
        renderTemplate (ref,  index: 9)
    ]]
    local image = v3.ThumbFor(value, a156)
    local id = type(value) == "table" and value.id or nil
    local v159 = if image ~= "" then image else "rig:" .. tostring(id)

    if texts[key] == v159 then
        if image ~= "" then
            return
        end

        if key:FindFirstChild("RigHead") then
            if not v7[key] then
                return
            end
        end
    end

    texts[key] = v159
    v7[key] = nil
    key.ScaleType = Enum.ScaleType.Crop

    if image ~= "" then
        clearRender(key)
        key.Image = image

        return
    end

    key.Image = ""

    if type(id) ~= "string" then
        silhouette(key)
        return
    end

    local v160 = v6[id]
    if not v160 then
        if const v161 = v5.Find(id) then
            v160 = capture(id, v161)
        end
    end

    if v160 then
        renderTemplate(key, v160)
        return
    end

    silhouette(key)
    v7[key] = value
end

function v3.Reset()
    --[[
      name: Reset
      line: 406
      upvalues:
        v6 (copy, index: 1)
        texts (copy, index: 2)
    ]]
    for _, v163 in v6 do
        v163.model:Destroy()
    end

    table.clear(v6)
    local v164 = {}

    for v165, text in texts do
        if string.sub(text, 1, 4) == "rig:" then
            table.insert(v164, v165)
        end
    end

    for _, v168 in v164 do
        texts[v168] = nil
    end
end

function v3.Init(a169, a170)
    --[[
      name: Init
      line: 423
      upvalues:
        v4 (ref,  index: 1)
        v5 (ref,  index: 2)
        v7 (copy, index: 3)
        v3 (copy, index: 4)
        v6 (copy, index: 5)
        capture (ref,  index: 6)
        texts (copy, index: 7)
    ]]
    v4 = a169
    v5 = a170

    task.spawn(
        function()
            --[[
              line: 427
              upvalues:
                v7 (copy, index: 1)
                v3 (copy, index: 2)
            ]]
            while true do
                task.wait(1)

                if next(v7) then
                    local v171 = {}

                    for v172, v173 in v7 do
                        table.insert(v171, {v172, v173})
                    end

                    for _, v175 in v171 do
                        if v175[1].Parent then
                            v3.Apply(v175[1], v175[2])
                        else
                            v7[v175[1]] = nil
                        end
                    end
                end
            end
        end
    )

    v5.Added:Connect(
        function(key, a177)
            --[[
              line: 446
              upvalues:
                v6 (copy, index: 1)
                capture (ref,  index: 2)
                v7 (copy, index: 3)
                texts (copy, index: 4)
                v3 (copy, index: 5)
            ]]
            local v178 = v6[key]

            if v178 and v178.rig ~= a177 then
                task.delay(
                    0.6,
                    function()
                        --[[
                          line: 450
                          upvalues:
                            v6 (copy, index: 1)
                            key (copy, index: 2)
                            v178 (copy, index: 3)
                            a177 (copy, index: 4)
                            capture (ref,  index: 5)
                        ]]
                        if v6[key] == v178 and a177.Parent then
                            capture(key, a177)
                        end
                    end
                )
            end

            local v179 = false

            for _, v181 in v7 do
                if type(v181) == "table" and v181.id == key then
                    v179 = true
                    break
                end
            end

            if not v179 then
                return
            end

            task.delay(
                0.4,
                function()
                    --[[
                      line: 467
                      upvalues:
                        v6 (copy, index: 1)
                        key (copy, index: 2)
                        a177 (copy, index: 3)
                        capture (ref,  index: 4)
                        v7 (copy, index: 5)
                        texts (copy, index: 6)
                        v3 (copy, index: 7)
                    ]]
                    if not v6[key] and a177.Parent then
                        capture(key, a177)
                    end

                    local v182 = {}

                    for v183, v184 in v7 do
                        if type(v184) == "table" then
                            if v184.id == key and v183.Parent then
                                table.insert(v182, {v183, v184})
                            end
                        end
                    end

                    for _, v186 in v182 do
                        v7[v186[1]] = nil
                        texts[v186[1]] = nil
                        v3.Apply(v186[1], v186[2])
                    end
                end
            )
        end
    )
end

return v3