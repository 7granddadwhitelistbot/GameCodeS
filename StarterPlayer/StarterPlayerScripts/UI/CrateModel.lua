local contentProvider = game:GetService("ContentProvider")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local UIAssets = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("UIAssets"))
local v5 = {}
local childNames = {tanqr = "TanqrCrate"}
local color3FromRGB = Color3.fromRGB
local startValue = color3FromRGB(186, 192, 204)
local startValue2 = color3FromRGB(170, 168, 164)

local function template(key)
    --[[
      name: template
      line: 34
      upvalues:
        childNames (copy, index: 1)
        replicatedStorage (copy, index: 2)
    ]]
    local childName = childNames[key]
    local instance = replicatedStorage:FindFirstChild("Assets")
    instance = instance and instance:FindFirstChild("VFX")
    local child = childName and instance and instance:FindFirstChild(childName)

    if child and child:IsA("Model") and child:FindFirstChild("Body") and child:FindFirstChild("Lid") then
        return child
    end

    return nil
end

function v5.Has(key)
    --[[
      name: Has
      line: 45
      upvalues:
        template (copy, index: 1)
    ]]
    return template(key) ~= nil
end

function v5.Preload(key)
    --[[
      name: Preload
      line: 49
      upvalues:
        template (copy, index: 1)
        contentProvider (copy, index: 2)
        UIAssets (copy, index: 3)
    ]]
    if const v17 = template(key) then
        pcall(contentProvider.PreloadAsync, contentProvider, {v17, UIAssets.Icons.Glow, UIAssets.Fx.Beam})
    end
end

function v5.new(parent: Instance?, key, options)
    --[[
      name: new
      line: 56
      upvalues:
        template (copy, index: 1)
        color3FromRGB (copy, index: 2)
        startValue (copy, index: 3)
        startValue2 (copy, index: 4)
        UIAssets (copy, index: 5)
        runService (copy, index: 6)
    ]]
    local v21
    local v22 = template(key)
    if not v22 then
        return nil
    end

    local v23 = options or {}
    local v24 = v23.color or color3FromRGB(70, 200, 232)
    local crate3d = Instance.new("ViewportFrame")
    crate3d.Name = "Crate3D"
    crate3d.BackgroundTransparency = 1
    crate3d.AnchorPoint = Vector2.new(0.5, 0.5)
    crate3d.Position = UDim2.fromScale(0.5, 0.5)
    crate3d.Size = UDim2.fromScale(2.6, 2.6)
    crate3d.ZIndex = v23.zIndex or 1
    crate3d.Ambient = startValue
    crate3d.LightColor = startValue2
    crate3d.ImageTransparency = 0.985
    crate3d.LightDirection = Vector3.new(-0.3499999940395355, -1, 0.8999999761581421)
    crate3d.Parent = parent

    local currentCamera = Instance.new("Camera")
    currentCamera.FieldOfView = 20
    currentCamera.CFrame = CFrame.lookAt(Vector3.new(-8.937045097351074, 6.600008964538574, -16.808135986328125), Vector3.new(0, 0.7799999713897705, 0))
    currentCamera.Parent = crate3d
    crate3d.CurrentCamera = currentCamera
    local v27 = v22:Clone()
    local body = v27:FindFirstChild("Body")
    local lid = v27:FindFirstChild("Lid")
    local hinge = v27:GetAttribute("Hinge")
    local v31 = CFrame.new

    if typeof(hinge) ~= "Vector3" then
        v21 = Vector3.new(0, 1, 0.6499999761581421)
    else
        v21 = hinge
    end

    v31 = v31(v21)
    local cFrame = body.CFrame
    local v33 = v31:Inverse() * lid.CFrame
    v27.Parent = crate3d

    local function plate(name: string, texture: string, x: number, y: number, color3: Color3)
        --[[
          name: plate
          line: 92
          upvalues:
            crate3d (copy, index: 1)
        ]]
        local parent = Instance.new("Part")
        parent.Name = name
        parent.Anchored = true
        parent.CanCollide = false
        parent.CanQuery = false
        parent.CastShadow = false
        parent.Transparency = 1
        parent.Size = Vector3.new(x, y, 0.05)

        local decal = Instance.new("Decal")
        decal.Face = Enum.NormalId.Front
        decal.Texture = texture
        decal.Color3 = color3
        decal.Transparency = 1
        decal.Parent = parent
        parent.Parent = crate3d

        return parent, decal
    end

    local glow = UIAssets.Icons.Glow
    local pool = Instance.new("Part")
    pool.Name = "Pool"
    pool.Anchored = true
    pool.CanCollide = false
    pool.CanQuery = false
    pool.CastShadow = false
    pool.Transparency = 1
    pool.Size = Vector3.new(2.299999952316284, 1.7000000476837158, 0.05000000074505806)

    local decal = Instance.new("Decal")
    decal.Face = Enum.NormalId.Front
    decal.Texture = glow
    decal.Color3 = v24
    decal.Transparency = 1
    decal.Parent = pool
    pool.Parent = crate3d
    local glow2 = UIAssets.Icons.Glow
    local color3 = v24:Lerp(Color3.new(1, 1, 1), 0.35)
    local core = Instance.new("Part")
    core.Name = "Core"
    core.Anchored = true
    core.CanCollide = false
    core.CanQuery = false
    core.CastShadow = false
    core.Transparency = 1
    core.Size = Vector3.new(2, 1.100000023841858, 0.05000000074505806)

    local decal2 = Instance.new("Decal")
    decal2.Face = Enum.NormalId.Front
    decal2.Texture = glow2
    decal2.Color3 = color3
    decal2.Transparency = 1
    decal2.Parent = core
    core.Parent = crate3d

    local function over(name: string, image: string, imageColor3: Color3, zIndex: number)
        --[[
          name: over
          line: 111
          upvalues:
            crate3d (copy, index: 1)
        ]]
        local imageLabel = Instance.new("ImageLabel")
        imageLabel.Name = name
        imageLabel.BackgroundTransparency = 1
        imageLabel.Image = image
        imageLabel.ImageColor3 = imageColor3
        imageLabel.ImageTransparency = 1
        imageLabel.ZIndex = zIndex
        imageLabel.Parent = crate3d
        return imageLabel
    end

    local glow3 = UIAssets.Icons.Glow
    local zIndex = crate3d.ZIndex + 1
    local halo = Instance.new("ImageLabel")
    halo.Name = "Halo"
    halo.BackgroundTransparency = 1
    halo.Image = glow3
    halo.ImageColor3 = v24
    halo.ImageTransparency = 1
    halo.ZIndex = zIndex
    halo.Parent = crate3d
    halo.AnchorPoint = Vector2.new(0.5, 0.5)
    local beam2 = UIAssets.Fx.Beam
    local imageColor3 = v24:Lerp(Color3.new(1, 1, 1), 0.25)
    local zIndex2 = crate3d.ZIndex + 1
    local beam = Instance.new("ImageLabel")
    beam.Name = "Beam"
    beam.BackgroundTransparency = 1
    beam.Image = beam2
    beam.ImageColor3 = imageColor3
    beam.ImageTransparency = 1
    beam.ZIndex = zIndex2
    beam.Parent = crate3d
    beam.AnchorPoint = Vector2.new(0.5, 1)

    local function project(a63)
        --[[
          name: project
          line: 127
          upvalues:
            currentCamera (copy, index: 1)
        ]]
        local objectSpacePoint = currentCamera.CFrame:PointToObjectSpace(a63)
        local v65 = 0.17632698070846498 * -objectSpacePoint.Z

        return UDim2.fromScale(((objectSpacePoint.X / v65) + 1) / 2, (1 - (objectSpacePoint.Y / v65)) / 2)
    end

    local unit = (Vector3.new(-0.4489578902721405, 0, -0.8443669676780701)).Unit
    local v67 = {}

    for index = 1, 14 do
        local mote = Instance.new("Part")
        mote.Name = "Mote"
        mote.Shape = Enum.PartType.Ball
        mote.Anchored = true
        mote.CanCollide = false
        mote.CanQuery = false
        mote.CastShadow = false
        mote.Material = Enum.Material.Neon
        mote.Color = v24:Lerp(Color3.new(1, 1, 1), math.random() * 0.5)
        mote.Transparency = 1
        mote.Size = Vector3.new(1, 1, 1) * (0.035 + (math.random() * 0.04))
        mote.Parent = crate3d
        v67[index] = {part = mote, t = math.random() * 1.6, life = 1.2 + math.random(), x = (math.random() - 0.5) * 1.5, z = (math.random() - 0.5) * 0.8, v = 0.8 + (math.random() * 0.8)}
    end

    local v70 = {Frame = crate3d}
    local v71 = true
    local v72 = false
    local hasRun = false
    local y = 0
    local v75 = 0
    local v76 = false
    local v77 = nil
    local v78 = 0
    local rotationZ = 0
    local v80 = 0
    local v81 = 0
    local v82 = 0
    local v83 = 0
    local v84 = 0
    local total = 0

    local function draw()
        --[[
          name: draw
          line: 158
          upvalues:
            y (ref,  index: 1)
            v78 (ref,  index: 2)
            rotationZ (ref,  index: 3)
            body (copy, index: 4)
            cFrame (copy, index: 5)
            lid (copy, index: 6)
            v31 (copy, index: 7)
            v82 (ref,  index: 8)
            v33 (copy, index: 9)
            hasRun (ref,  index: 10)
            total (ref,  index: 11)
            v84 (ref,  index: 12)
            pool (copy, index: 13)
            unit (copy, index: 14)
            core (copy, index: 15)
            currentCamera (copy, index: 16)
            beam (copy, index: 17)
            halo (copy, index: 18)
            decal (copy, index: 19)
            decal2 (copy, index: 20)
            v72 (ref,  index: 21)
            crate3d (copy, index: 22)
            startValue (copy, index: 23)
            v24 (copy, index: 24)
            startValue2 (copy, index: 25)
            color3FromRGB (copy, index: 26)
        ]]
        local v87
        local v88
        local cframe = CFrame.new(0, y, 0) * CFrame.Angles(v78, 0, rotationZ)
        body.CFrame = cframe * cFrame
        lid.CFrame = (cframe * v31 * CFrame.Angles(math.rad(v82), 0, 0)) * v33
        local clampedValue = math.clamp(v82 / 14, 0, 1)

        if hasRun then
            v87 = math.clamp(v82 / 70, 0, 1) * ((math.sin(total * 2.3) * 0.08) + 0.86 + v84)
        else
            v87 = clampedValue * 0.8
        end

        local vector3 = cframe * Vector3.new(0, 1.0199999809265137, 0)
        pool.CFrame = CFrame.lookAt(vector3, vector3 + unit)
        core.CFrame = CFrame.lookAt(vector3 + (unit * 0.02), vector3 + unit)
        local v92 = not hasRun and 0 or math.clamp(v82 / 90, 0, 1)
        local objectSpacePoint = currentCamera.CFrame:PointToObjectSpace(vector3)
        local v94 = 0.17632698070846498 * -objectSpacePoint.Z
        local position = UDim2.fromScale(((objectSpacePoint.X / v94) + 1) / 2, (1 - (objectSpacePoint.Y / v94)) / 2)
        beam.Position = position
        beam.Size = UDim2.fromScale(((v84 * 0.5) + 2.1) / 7.0200000000000005, (((v84 * 1.7) + 2.3) * v92) / 7.0200000000000005)
        halo.Position = position
        halo.Size = UDim2.fromScale(((v84 * 2.2) + 3.4) / 7.0200000000000005, ((v84 * 1.8) + 2.2) / 7.0200000000000005)
        decal.Transparency = 1 - math.clamp(v87 * 0.62, 0, 0.95)
        decal2.Transparency = 1 - math.clamp(v87 * 0.6, 0, 0.95)

        if v72 then
            v88 = 1
            v88 = crate3d
        else
            v88 = 0
            v88 = crate3d
        end

        beam.ImageTransparency = 1 - (math.clamp((v87 * 0.4) * v92, 0, 0.8) * v88)
        halo.ImageTransparency = 1 - (math.clamp(v87 * 0.27, 0, 0.75) * v88)
        local alpha = math.clamp(v87 * 0.35, 0, 0.6)
        v88.Ambient = startValue:Lerp(v24, alpha)
        v88.LightColor = startValue2:Lerp(color3FromRGB(130, 176, 188), alpha)
    end

    local function step(a98: number)
        --[[
          name: step
          line: 184
          upvalues:
            total (ref,  index: 1)
            v76 (ref,  index: 2)
            y (ref,  index: 3)
            v75 (ref,  index: 4)
            v80 (ref,  index: 5)
            v81 (ref,  index: 6)
            v83 (ref,  index: 7)
            v77 (ref,  index: 8)
            v78 (ref,  index: 9)
            rotationZ (ref,  index: 10)
            hasRun (ref,  index: 11)
            v82 (ref,  index: 12)
            v84 (ref,  index: 13)
            draw (copy, index: 14)
            v67 (copy, index: 15)
        ]]
        local v99 = math.min(a98, 0.05)
        total += v99

        if v76 or 0 < y or v75 ~= 0 then
            v75 -= (v99 * 46)
            y += (v75 * v99)

            if y <= 0 then
                y = 0
                local v100 = -v75

                if v76 then
                    v76 = false
                    v80 += 2.2
                    v81 -= 1.6
                    v83 += 190
                    local v101 = v77
                    v77 = nil

                    if v101 then
                        task.spawn(v101)
                    end
                end

                v75 = not (3 < v100) and 0 or v100 * 0.28
            end
        end

        for _ = 1, 2 do
            local v103 = v99 / 2
            v80 += ((-v78 * 260 - (v80 * 13)) * v103)
            v81 += ((-rotationZ * 260 - (v81 * 13)) * v103)
            v78 += (v80 * v103)
            rotationZ += (v81 * v103)
            local v104 = hasRun and 104 or 0
            local v105 = v83
            local v106 = v104 - v82
            local v107 = hasRun and 130 or 420
            local v108 = v106 * v107
            local v109 = v83
            local v110 = hasRun and 11 or 16
            v83 = v105 + ((v108 - (v109 * v110)) * v103)
            v82 += (v83 * v103)

            if v82 < 0 then
                v82 = 0
                v83 = not (v83 < -60) and 0 or -v83 * 0.25
            end

            if 118 < v82 then
                local v111 = -v83 * 0.2
                v82 = 118
                v83 = v111
            end
        end

        v84 = math.max(0, v84 - (v99 * 1.1 * math.max(0.25, v84)))
        draw()

        for _, v113 in v67 do
            local transparency
            v113.t += v99
            local t = v113.t

            if v113.life <= t then
                v113.t = 0
                v113.life = 1.1 + (math.random() * 1.2)
                v113.x, v113.z = (math.random() - 0.5) * 1.5, (math.random() - 0.5) * 0.8
                v113.v = 0.7 + (math.random() * 0.9) + v84
            end

            local v116 = v113.t / v113.life
            v113.part.Position = Vector3.new((v113.x * ((v116 * 0.35) + 1)) + (math.sin((total * 2) + (v113.v * 9)) * 0.05), (v113.v * v113.t) + 0.95, v113.z)
            local part = v113.part

            if hasRun then
                transparency = 1 - math.sin(math.pi * v116) * 0.9
            else
                transparency = 1
            end

            part.Transparency = transparency
        end
    end

    draw()

    local renderSteppedConnection = runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 240
              upvalues:
                v71 (ref,  index: 1)
                v70 (copy, index: 2)
                step (copy, index: 3)
            ]]
            if v71 and not v70.Held then
                step(deltaTime)
            end
        end
    )

    v70.Step = step

    function v70.Show(a120, a121)
        --[[
          name: Show
          line: 247
          upvalues:
            v72 (ref,  index: 1)
            crate3d (copy, index: 2)
        ]]
        local imageTransparency
        v72 = a121 ~= false

        if v72 then
            imageTransparency = 0
        else
            imageTransparency = 0.985
        end

        crate3d.ImageTransparency = imageTransparency
    end

    function v70.Drop(a123, a124)
        --[[
          name: Drop
          line: 251
          upvalues:
            y (ref,  index: 1)
            v75 (ref,  index: 2)
            v76 (ref,  index: 3)
            v77 (ref,  index: 4)
            rotationZ (ref,  index: 5)
            v70 (copy, index: 6)
        ]]
        y = 4.2
        v75 = -6
        v76 = true
        v77 = a124
        rotationZ = 0.14
        v70:Show(true)
    end

    function v70.Rattle(a125, a126)
        --[[
          name: Rattle
          line: 257
          upvalues:
            v75 (ref, index: 1)
            y (ref, index: 2)
            v81 (ref, index: 3)
            v80 (ref, index: 4)
            v83 (ref, index: 5)
        ]]
        local v127
        local v128 = a126 or 1
        v75 = math.max(v75, 2.6 * v128)
        y = math.max(y, 0.001)
        local v129 = v81

        if not (math.random() < 0.5) then
            v127 = 1
        else
            v127 = -1
        end

        v81 = v129 + ((v127 * 4.2) * v128)
        v80 += (((math.random() - 0.3) * 3) * v128)
        v83 += (260 * v128)
    end

    function v70.Open(a130)
        --[[
          name: Open
          line: 265
          upvalues:
            hasRun (ref,  index: 1)
            v70 (copy, index: 2)
            v84 (ref,  index: 3)
            v83 (ref,  index: 4)
            v75 (ref,  index: 5)
            y (ref,  index: 6)
            v80 (ref,  index: 7)
        ]]
        if hasRun then
            return
        end

        hasRun = true
        v70.Opened = true
        v84 = 1
        v83 = 620
        local v131 = math.max(y, 0.001)
        v75 = 3.2
        y = v131
        v80 += 2.4
    end

    function v70.Destroy(a132)
        --[[
          name: Destroy
          line: 276
          upvalues:
            v71 (ref,  index: 1)
            renderSteppedConnection (copy, index: 2)
            crate3d (copy, index: 3)
        ]]
        v71 = false
        renderSteppedConnection:Disconnect()
        crate3d:Destroy()
    end

    crate3d.Destroying:Once(
        function()
            --[[
              line: 281
              upvalues:
                v71 (ref,  index: 1)
                renderSteppedConnection (copy, index: 2)
            ]]
            v71 = false
            renderSteppedConnection:Disconnect()
        end
    )

    return v70
end

return v5