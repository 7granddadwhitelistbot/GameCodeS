local v1
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local parent = script.Parent.Parent
local parent2 = parent.Parent
local Ease = require(parent:WaitForChild("Ease"))
local Stage = require(parent:WaitForChild("Stage"))
local Titles = require(parent:WaitForChild("Titles"))
local childName = "SkinFxKit"
local child = require(shared:WaitForChild(childName))
local childName2 = "Skins"
local child2 = require(shared:WaitForChild(childName2))
local childName3 = "TrailerCut"
local child3 = require(parent2:WaitForChild(childName3))
local v16 = nil

if const fx = parent:FindFirstChild("Fx") then
    local success, result = pcall(require, fx)

    if success then
        if type(result) ~= "table" then
            v1 = v16
        else
            v1 = result.after
        end
    else
        v1 = v16
    end
else
    v1 = v16
end

local cue = Ease.CUE
local seg = Ease.seg
local easeLerp = Ease.lerp
local outBack = Ease.outBack
local outCubic = Ease.outCubic
local outQuad = Ease.outQuad
local outExpo = Ease.outExpo
local hash = Ease.hash
local crates2 = cue.crates
local duo = cue.duo
local ticketsIn = cue.ticketsIn
local tickets = cue.tickets
local beat = child3.BEATS[12] or 7.663
local v33 = tickets + 0.14

local function cap(a35)
    --[[
      name: cap
      line: 67
    ]]
    return Color3.new(math.min(a35.R, 0.93), math.min(a35.G, 0.93), (math.min(a35.B, 0.93)))
end

local color3FromRGB = Color3.fromRGB
local color32 = color3FromRGB(206, 226, 246)
local color = Color3.new(math.min(color32.R, 0.93), math.min(color32.G, 0.93), (math.min(color32.B, 0.93)))
local color2 = color3FromRGB(255, 172, 62)
local color3 = Color3.new(math.min(color2.R, 0.93), math.min(color2.G, 0.93), (math.min(color2.B, 0.93)))
color2 = color3FromRGB(206, 216, 230)
local color33 = color3FromRGB(186, 206, 232)
local glow = color3FromRGB(232, 128, 58)
local color34 = color3FromRGB(196, 60, 30)
local v44 = {puff = "rbxassetid://85124883019399", dot = "rbxassetid://102595397968095", sparkle = "rbxassetid://70763690119372", spark = "rbxassetid://115579620500137", ember = "rbxassetid://76540356410120", flake = {"rbxassetid://117458831166313", "rbxassetid://88303756681576", "rbxassetid://109755544613814"}}
local cframe = CFrame.new(90, 0, 0)
local hinge = CFrame.new(0, 2, 1.5)
local v47 = {
    longnight = {gap = color3FromRGB(38, 44, 60), wood = color3FromRGB(92, 104, 128), woodMat = Enum.Material.WoodPlanks, metal = color3FromRGB(120, 132, 150), lid = color3FromRGB(92, 104, 128), lidMat = Enum.Material.WoodPlanks, liner = color3FromRGB(110, 140, 190), glow = color3FromRGB(150, 200, 245)},
    hearthfire = {gap = color3FromRGB(54, 32, 20), wood = color3FromRGB(118, 72, 44), woodMat = Enum.Material.Wood, metal = color3FromRGB(190, 150, 70), lid = color3FromRGB(150, 40, 36), lidMat = Enum.Material.WoodPlanks, liner = color3FromRGB(140, 36, 34), glow = glow}
}

local function newPart(a49: string, size: Vector3, color: Color3, material: Enum.Material)
    --[[
      name: newPart
      line: 137
    ]]
    local formFactorPart

    if a49 ~= "wedge" then
        formFactorPart = Instance.new("Part")

        if a49 == "cyl" then
            formFactorPart.Shape = Enum.PartType.Cylinder
        elseif a49 == "ball" then
            formFactorPart.Shape = Enum.PartType.Ball
        end
    else
        formFactorPart = Instance.new("WedgePart")
    end

    formFactorPart.Anchored = true
    formFactorPart.CanCollide = false
    formFactorPart.CanQuery = false
    formFactorPart.CanTouch = false
    formFactorPart.Massless = true
    formFactorPart.Size = size
    formFactorPart.Color = color
    formFactorPart.Material = material
    formFactorPart.TopSurface = Enum.SurfaceType.Smooth
    formFactorPart.BottomSurface = Enum.SurfaceType.Smooth

    return formFactorPart
end

local function facOf(a55, a56, a57, a58)
    --[[
      name: facOf
      line: 164
    ]]
    local function f(a60)
        --[[
          name: f
          line: 165
          upvalues:
            a56 (copy, index: 1)
            a57 (copy, index: 2)
            a58 (copy, index: 3)
        ]]
        return Vector3.new(a60.X * a56, a60.Y * a57, a60.Z * a58).Magnitude
    end

    local xVector = a55.XVector
    local magnitude = Vector3.new(xVector.X * a56, xVector.Y * a57, xVector.Z * a58).Magnitude
    local yVector = a55.YVector
    local magnitude2 = Vector3.new(yVector.X * a56, yVector.Y * a57, yVector.Z * a58).Magnitude
    local zVector = a55.ZVector

    return (Vector3.new(magnitude, magnitude2, Vector3.new(zVector.X * a56, zVector.Y * a57, zVector.Z * a58).Magnitude))
end

local function add(a67, lid: boolean, a69: string, size: Vector3, rel, color3: Color3, material: Enum.Material, a74)
    --[[
      name: add
      line: 171
      upvalues:
        newPart (copy, index: 1)
    ]]
    local name
    local part = newPart(a69, size, color3, material)

    if lid then
        name = "Lid"
    else
        name = "Body"
    end

    part.Name = name

    if a74 then
        if a74.transparency then
            part.Transparency = a74.transparency
        end

        if a74.shadow == false then
            part.CastShadow = false
        end

        if a74.name then
            part.Name = a74.name
        end
    end

    part.CFrame = if lid then a67.hinge * rel else rel
    part.Parent = a67.model
    table.insert(a67.parts, {part = part, rel = rel, size = size, lid = lid})

    return part
end

local cframe2 = CFrame.Angles(0, 1.5707963267948966, 0)
local cframe3 = CFrame.Angles(0, -1.5707963267948966, 0)
local cframe4 = CFrame.Angles(0, 0, math.pi)
local cframe5 = CFrame.Angles(0, 0, 0.7853981633974483)

local function buildBody(a82, a83)
    --[[
      name: buildBody
      line: 196
      upvalues:
        add (copy, index: 1)
    ]]
    local _ = Vector3.new
    local smoothPlastic = Enum.Material.SmoothPlastic
    local metal = Enum.Material.Metal
    local cframe = CFrame.new(0, 0.99, 0)
    local gap = a83.gap
    local body = Instance.new("Part")
    body.Anchored = true
    body.CanCollide = false
    body.CanQuery = false
    body.CanTouch = false
    body.Massless = true
    body.Size = Vector3.new(3.8399999141693115, 1.9600000381469727, 2.8399999141693115)
    body.Color = gap
    body.Material = smoothPlastic
    body.TopSurface = Enum.SurfaceType.Smooth
    body.BottomSurface = Enum.SurfaceType.Smooth
    local body2 = body
    body2.Name = "Body"
    body2.CFrame = cframe
    body2.Parent = a82.model
    table.insert(a82.parts, {size = Vector3.new(3.8399999141693115, 1.9600000381469727, 2.8399999141693115), lid = false, part = body2, rel = cframe})

    for index = 0, 2 do
        local cframe2 = CFrame.new(0, (index * 0.665) + 0.33, -1.38)
        local wood = a83.wood
        local woodMat = a83.woodMat
        local body3 = Instance.new("Part")
        body3.Anchored = true
        body3.CanCollide = false
        body3.CanQuery = false
        body3.CanTouch = false
        body3.Massless = true
        body3.Size = Vector3.new(3.4200000762939453, 0.5199999809265137, 0.20000000298023224)
        body3.Color = wood
        body3.Material = woodMat
        body3.TopSurface = Enum.SurfaceType.Smooth
        body3.BottomSurface = Enum.SurfaceType.Smooth
        local body4 = body3
        body4.Name = "Body"
        body4.CFrame = cframe2
        body4.Parent = a82.model
        table.insert(a82.parts, {size = Vector3.new(3.4200000762939453, 0.5199999809265137, 0.20000000298023224), lid = false, part = body4, rel = cframe2})
    end

    for _, v98 in {-1, 1} do
        for index = 0, 1 do
            local cframe3 = CFrame.new(v98 * 1.88, (index * 0.98) + 0.5, 0)
            local wood = a83.wood
            local woodMat = a83.woodMat
            local body5 = Instance.new("Part")
            body5.Anchored = true
            body5.CanCollide = false
            body5.CanQuery = false
            body5.CanTouch = false
            body5.Massless = true
            body5.Size = Vector3.new(0.20000000298023224, 0.8999999761581421, 2.5)
            body5.Color = wood
            body5.Material = woodMat
            body5.TopSurface = Enum.SurfaceType.Smooth
            body5.BottomSurface = Enum.SurfaceType.Smooth
            local body6 = body5
            body6.Name = "Body"
            body6.CFrame = cframe3
            body6.Parent = a82.model
            table.insert(a82.parts, {size = Vector3.new(0.20000000298023224, 0.8999999761581421, 2.5), lid = false, part = body6, rel = cframe3})
        end
    end

    for _, v106 in {-1, 1} do
        for _, v108 in {-1, 1} do
            local cframe4 = CFrame.new(v106 * 1.84, 1.02, v108 * 1.33)
            local metal2 = a83.metal
            local body7 = Instance.new("Part")
            body7.Anchored = true
            body7.CanCollide = false
            body7.CanQuery = false
            body7.CanTouch = false
            body7.Massless = true
            body7.Size = Vector3.new(0.3799999952316284, 2.0399999618530273, 0.3799999952316284)
            body7.Color = metal2
            body7.Material = metal
            body7.TopSurface = Enum.SurfaceType.Smooth
            body7.BottomSurface = Enum.SurfaceType.Smooth
            local body8 = body7
            body8.Name = "Body"
            body8.CFrame = cframe4
            body8.Parent = a82.model
            table.insert(a82.parts, {size = Vector3.new(0.3799999952316284, 2.0399999618530273, 0.3799999952316284), lid = false, part = body8, rel = cframe4})
        end

        local cframe5 = CFrame.new(v106 * 1.25, 1.02, -1.52)
        local metal3 = a83.metal
        local body9 = Instance.new("Part")
        body9.Anchored = true
        body9.CanCollide = false
        body9.CanQuery = false
        body9.CanTouch = false
        body9.Massless = true
        body9.Size = Vector3.new(0.30000001192092896, 1.659999966621399, 0.10000000149011612)
        body9.Color = metal3
        body9.Material = metal
        body9.TopSurface = Enum.SurfaceType.Smooth
        body9.BottomSurface = Enum.SurfaceType.Smooth
        local body10 = body9
        body10.Name = "Body"
        body10.CFrame = cframe5
        body10.Parent = a82.model
        table.insert(a82.parts, {size = Vector3.new(0.30000001192092896, 1.659999966621399, 0.10000000149011612), lid = false, part = body10, rel = cframe5})
    end

    local cframe6 = CFrame.new(0, 0.12, -1.42)
    local metal4 = a83.metal
    local body11 = Instance.new("Part")
    body11.Anchored = true
    body11.CanCollide = false
    body11.CanQuery = false
    body11.CanTouch = false
    body11.Massless = true
    body11.Size = Vector3.new(3.4000000953674316, 0.20000000298023224, 0.25999999046325684)
    body11.Color = metal4
    body11.Material = metal
    body11.TopSurface = Enum.SurfaceType.Smooth
    body11.BottomSurface = Enum.SurfaceType.Smooth
    local body12 = body11
    body12.Name = "Body"
    body12.CFrame = cframe6
    body12.Parent = a82.model
    table.insert(a82.parts, {size = Vector3.new(3.4000000953674316, 0.20000000298023224, 0.25999999046325684), lid = false, part = body12, rel = cframe6})
    local cframe7 = CFrame.new(0, 1.94, -1.42)
    local metal5 = a83.metal
    local body13 = Instance.new("Part")
    body13.Anchored = true
    body13.CanCollide = false
    body13.CanQuery = false
    body13.CanTouch = false
    body13.Massless = true
    body13.Size = Vector3.new(3.4000000953674316, 0.20000000298023224, 0.25999999046325684)
    body13.Color = metal5
    body13.Material = metal
    body13.TopSurface = Enum.SurfaceType.Smooth
    body13.BottomSurface = Enum.SurfaceType.Smooth
    local body14 = body13
    body14.Name = "Body"
    body14.CFrame = cframe7
    body14.Parent = a82.model
    table.insert(a82.parts, {size = Vector3.new(3.4000000953674316, 0.20000000298023224, 0.25999999046325684), lid = false, part = body14, rel = cframe7})
    local cframe8 = CFrame.new(0, 1.99, 0)
    local glow = a83.glow
    local formFactorPart = add(a82, false, "block", Vector3.new(3.5, 0.07999999821186066, 2.5), cframe8, Color3.new(math.min(glow.R, 0.93), math.min(glow.G, 0.93), (math.min(glow.B, 0.93))), Enum.Material.Glass, {transparency = 0.45, shadow = false, name = "Glow"})
    local light = Instance.new("PointLight")
    local glow2 = a83.glow
    light.Color = Color3.new(math.min(glow2.R, 0.93), math.min(glow2.G, 0.93), (math.min(glow2.B, 0.93)))
    light.Brightness = 0
    light.Range = 10
    light.Shadows = false
    light.Parent = formFactorPart
    a82.glow = formFactorPart
    a82.light = light
end

local function buildLid(a131, a132)
    --[[
      name: buildLid
      line: 234
      upvalues:
        add (copy, index: 1)
    ]]
    local _ = Vector3.new
    local metal = Enum.Material.Metal
    local rel = CFrame.new(0, 0.225, -1.5)
    local lid19 = a132.lid
    local lidMat = a132.lidMat
    local lid = Instance.new("Part")
    lid.Anchored = true
    lid.CanCollide = false
    lid.CanQuery = false
    lid.CanTouch = false
    lid.Massless = true
    lid.Size = Vector3.new(4.099999904632568, 0.44999998807907104, 3.0999999046325684)
    lid.Color = lid19
    lid.Material = lidMat
    lid.TopSurface = Enum.SurfaceType.Smooth
    lid.BottomSurface = Enum.SurfaceType.Smooth
    local lid2 = lid
    lid2.Name = "Lid"
    lid2.CFrame = a131.hinge * rel
    lid2.Parent = a131.model
    table.insert(a131.parts, {size = Vector3.new(4.099999904632568, 0.44999998807907104, 3.0999999046325684), lid = true, part = lid2, rel = rel})
    local rel2 = CFrame.new(0, 0.7, -1.5)
    local lid20 = a132.lid
    local lidMat2 = a132.lidMat
    local lid3 = Instance.new("Part")
    lid3.Anchored = true
    lid3.CanCollide = false
    lid3.CanQuery = false
    lid3.CanTouch = false
    lid3.Massless = true
    lid3.Size = Vector3.new(4.099999904632568, 0.5, 1.5)
    lid3.Color = lid20
    lid3.Material = lidMat2
    lid3.TopSurface = Enum.SurfaceType.Smooth
    lid3.BottomSurface = Enum.SurfaceType.Smooth
    local lid4 = lid3
    lid4.Name = "Lid"
    lid4.CFrame = a131.hinge * rel2
    lid4.Parent = a131.model
    table.insert(a131.parts, {size = Vector3.new(4.099999904632568, 0.5, 1.5), lid = true, part = lid4, rel = rel2})
    local rel3 = CFrame.new(0, 0.7, -2.65)
    local lid21 = a132.lid
    local lidMat3 = a132.lidMat
    local lid5 = Instance.new("WedgePart")
    lid5.Anchored = true
    lid5.CanCollide = false
    lid5.CanQuery = false
    lid5.CanTouch = false
    lid5.Massless = true
    lid5.Size = Vector3.new(4.099999904632568, 0.5, 0.800000011920929)
    lid5.Color = lid21
    lid5.Material = lidMat3
    lid5.TopSurface = Enum.SurfaceType.Smooth
    lid5.BottomSurface = Enum.SurfaceType.Smooth
    local lid6 = lid5
    lid6.Name = "Lid"
    lid6.CFrame = a131.hinge * rel3
    lid6.Parent = a131.model
    table.insert(a131.parts, {size = Vector3.new(4.099999904632568, 0.5, 0.800000011920929), lid = true, part = lid6, rel = rel3})
    local rel4 = CFrame.new(0, 0.7, -0.3500000000000001) * CFrame.Angles(0, math.pi, 0)
    local lid22 = a132.lid
    local lidMat4 = a132.lidMat
    local lid7 = Instance.new("WedgePart")
    lid7.Anchored = true
    lid7.CanCollide = false
    lid7.CanQuery = false
    lid7.CanTouch = false
    lid7.Massless = true
    lid7.Size = Vector3.new(4.099999904632568, 0.5, 0.800000011920929)
    lid7.Color = lid22
    lid7.Material = lidMat4
    lid7.TopSurface = Enum.SurfaceType.Smooth
    lid7.BottomSurface = Enum.SurfaceType.Smooth
    local lid8 = lid7
    lid8.Name = "Lid"
    lid8.CFrame = a131.hinge * rel4
    lid8.Parent = a131.model
    table.insert(a131.parts, {size = Vector3.new(4.099999904632568, 0.5, 0.800000011920929), lid = true, part = lid8, rel = rel4})
    add(a131, true, "block", Vector3.new(3.5999999046325684, 0.03999999910593033, 2.700000047683716), CFrame.new(0, -0.015, -1.5), a132.liner, Enum.Material.Fabric, {shadow = false})

    for _, v156 in {-1, 1} do
        local x = v156 * 1.25
        local rel5 = CFrame.new(x, 0.225, -1.5)
        local metal2 = a132.metal
        local lid9 = Instance.new("Part")
        lid9.Anchored = true
        lid9.CanCollide = false
        lid9.CanQuery = false
        lid9.CanTouch = false
        lid9.Massless = true
        lid9.Size = Vector3.new(0.3400000035762787, 0.4699999988079071, 3.1600000858306885)
        lid9.Color = metal2
        lid9.Material = metal
        lid9.TopSurface = Enum.SurfaceType.Smooth
        lid9.BottomSurface = Enum.SurfaceType.Smooth
        local lid10 = lid9
        lid10.Name = "Lid"
        lid10.CFrame = a131.hinge * rel5
        lid10.Parent = a131.model
        table.insert(a131.parts, {size = Vector3.new(0.3400000035762787, 0.4699999988079071, 3.1600000858306885), lid = true, part = lid10, rel = rel5})
        local rel6 = CFrame.new(x, 0.72, -1.5)
        local metal3 = a132.metal
        local lid11 = Instance.new("Part")
        lid11.Anchored = true
        lid11.CanCollide = false
        lid11.CanQuery = false
        lid11.CanTouch = false
        lid11.Massless = true
        lid11.Size = Vector3.new(0.3400000035762787, 0.5400000214576721, 1.5)
        lid11.Color = metal3
        lid11.Material = metal
        lid11.TopSurface = Enum.SurfaceType.Smooth
        lid11.BottomSurface = Enum.SurfaceType.Smooth
        local lid12 = lid11
        lid12.Name = "Lid"
        lid12.CFrame = a131.hinge * rel6
        lid12.Parent = a131.model
        table.insert(a131.parts, {size = Vector3.new(0.3400000035762787, 0.5400000214576721, 1.5), lid = true, part = lid12, rel = rel6})
        local rel7 = CFrame.new(x, 0.72, -2.66)
        local metal4 = a132.metal
        local lid13 = Instance.new("WedgePart")
        lid13.Anchored = true
        lid13.CanCollide = false
        lid13.CanQuery = false
        lid13.CanTouch = false
        lid13.Massless = true
        lid13.Size = Vector3.new(0.3400000035762787, 0.5400000214576721, 0.8399999737739563)
        lid13.Color = metal4
        lid13.Material = metal
        lid13.TopSurface = Enum.SurfaceType.Smooth
        lid13.BottomSurface = Enum.SurfaceType.Smooth
        local lid14 = lid13
        lid14.Name = "Lid"
        lid14.CFrame = a131.hinge * rel7
        lid14.Parent = a131.model
        table.insert(a131.parts, {size = Vector3.new(0.3400000035762787, 0.5400000214576721, 0.8399999737739563), lid = true, part = lid14, rel = rel7})
        local rel8 = CFrame.new(x, 0.72, -0.3400000000000001) * CFrame.Angles(0, math.pi, 0)
        local metal5 = a132.metal
        local lid15 = Instance.new("WedgePart")
        lid15.Anchored = true
        lid15.CanCollide = false
        lid15.CanQuery = false
        lid15.CanTouch = false
        lid15.Massless = true
        lid15.Size = Vector3.new(0.3400000035762787, 0.5400000214576721, 0.8399999737739563)
        lid15.Color = metal5
        lid15.Material = metal
        lid15.TopSurface = Enum.SurfaceType.Smooth
        lid15.BottomSurface = Enum.SurfaceType.Smooth
        local lid16 = lid15
        lid16.Name = "Lid"
        lid16.CFrame = a131.hinge * rel8
        lid16.Parent = a131.model
        table.insert(a131.parts, {size = Vector3.new(0.3400000035762787, 0.5400000214576721, 0.8399999737739563), lid = true, part = lid16, rel = rel8})
    end

    local rel9 = CFrame.new(0, 0.07, -3.08)
    local metal6 = a132.metal
    local lid17 = Instance.new("Part")
    lid17.Anchored = true
    lid17.CanCollide = false
    lid17.CanQuery = false
    lid17.CanTouch = false
    lid17.Massless = true
    lid17.Size = Vector3.new(4.119999885559082, 0.14000000059604645, 0.10000000149011612)
    lid17.Color = metal6
    lid17.Material = metal
    lid17.TopSurface = Enum.SurfaceType.Smooth
    lid17.BottomSurface = Enum.SurfaceType.Smooth
    local lid18 = lid17
    lid18.Name = "Lid"
    lid18.CFrame = a131.hinge * rel9
    lid18.Parent = a131.model
    table.insert(a131.parts, {size = Vector3.new(4.119999885559082, 0.14000000059604645, 0.10000000149011612), lid = true, part = lid18, rel = rel9})
end

local function buildLongNight(a179)
    --[[
      name: buildLongNight
      line: 256
      upvalues:
        v47 (copy, index: 1)
        buildBody (copy, index: 2)
        buildLid (copy, index: 3)
        color2 (copy, index: 4)
        color3FromRGB (copy, index: 5)
        add (copy, index: 6)
        cframe4 (copy, index: 7)
        cframe2 (copy, index: 8)
        cframe3 (copy, index: 9)
    ]]
    local longnight = v47.longnight
    buildBody(a179, longnight)
    buildLid(a179, longnight)
    local newVector3 = Vector3.new
    local smoothPlastic = Enum.Material.SmoothPlastic
    local rel = CFrame.new(0, 1.04, -1.5)
    local snow = Enum.Material.Snow
    local lid = Instance.new("Part")
    lid.Anchored = true
    lid.CanCollide = false
    lid.CanQuery = false
    lid.CanTouch = false
    lid.Massless = true
    lid.Size = Vector3.new(2.0999999046325684, 0.2199999988079071, 1.559999942779541)
    lid.Color = color2
    lid.Material = snow
    lid.TopSurface = Enum.SurfaceType.Smooth
    lid.BottomSurface = Enum.SurfaceType.Smooth
    local lid2 = lid
    lid2.Name = "Lid"
    lid2.CFrame = a179.hinge * rel
    lid2.Parent = a179.model
    table.insert(a179.parts, {size = Vector3.new(2.0999999046325684, 0.2199999988079071, 1.559999942779541), lid = true, part = lid2, rel = rel})
    local rel2 = CFrame.new(0, 0.86, -2.62)
    local snow2 = Enum.Material.Snow
    local lid3 = Instance.new("WedgePart")
    lid3.Anchored = true
    lid3.CanCollide = false
    lid3.CanQuery = false
    lid3.CanTouch = false
    lid3.Massless = true
    lid3.Size = Vector3.new(2.0999999046325684, 0.5, 0.800000011920929)
    lid3.Color = color2
    lid3.Material = snow2
    lid3.TopSurface = Enum.SurfaceType.Smooth
    lid3.BottomSurface = Enum.SurfaceType.Smooth
    local lid4 = lid3
    lid4.Name = "Lid"
    lid4.CFrame = a179.hinge * rel2
    lid4.Parent = a179.model
    table.insert(a179.parts, {size = Vector3.new(2.0999999046325684, 0.5, 0.800000011920929), lid = true, part = lid4, rel = rel2})

    for _, v192 in {-1, 1} do
        local rel3 = CFrame.new(v192 * 1.73, 1.02, -1.5 + (v192 * 0.06))
        local snow3 = Enum.Material.Snow
        local lid5 = Instance.new("Part")
        lid5.Anchored = true
        lid5.CanCollide = false
        lid5.CanQuery = false
        lid5.CanTouch = false
        lid5.Massless = true
        lid5.Size = Vector3.new(0.550000011920929, 0.20000000298023224, 1.2999999523162842)
        lid5.Color = color2
        lid5.Material = snow3
        lid5.TopSurface = Enum.SurfaceType.Smooth
        lid5.BottomSurface = Enum.SurfaceType.Smooth
        local lid6 = lid5
        lid6.Name = "Lid"
        lid6.CFrame = a179.hinge * rel3
        lid6.Parent = a179.model
        table.insert(a179.parts, {size = Vector3.new(0.550000011920929, 0.20000000298023224, 1.2999999523162842), lid = true, part = lid6, rel = rel3})
    end

    local color3 = color3FromRGB(160, 200, 235)

    for v198, x in {-1.65, -0.75, 0.75, 1.6} do
        local cframe
        local y = ({0.5, 0.34, 0.44, 0.3})[v198]
        local vector3 = newVector3(0.12, y, 0.2)
        local cframe5 = CFrame.new(x, -y / 2, -3.1) * cframe4

        if v198 % 2 == 0 then
            cframe = cframe2
        else
            cframe = cframe3
        end

        add(a179, true, "wedge", vector3, cframe5 * cframe, color3, Enum.Material.Ice, {transparency = 0.15, shadow = false})
    end

    local cframe = CFrame.new(0, 1.82, -1.6) * cframe2
    local color = color3FromRGB(150, 170, 200)
    local metal = Enum.Material.Metal
    local body = Instance.new("Part")
    body.Shape = Enum.PartType.Cylinder
    local body2 = body
    body2.Anchored = true
    body2.CanCollide = false
    body2.CanQuery = false
    body2.CanTouch = false
    body2.Massless = true
    body2.Size = Vector3.new(0.18000000715255737, 1.2000000476837158, 1.2000000476837158)
    body2.Color = color
    body2.Material = metal
    body2.TopSurface = Enum.SurfaceType.Smooth
    body2.BottomSurface = Enum.SurfaceType.Smooth
    local body3 = body2
    body3.Name = "Body"
    body3.CFrame = cframe
    body3.Parent = a179.model
    table.insert(a179.parts, {size = Vector3.new(0.18000000715255737, 1.2000000476837158, 1.2000000476837158), lid = false, part = body3, rel = cframe})
    local v210 = {shadow = false}
    add(a179, false, "cyl", Vector3.new(0.05999999865889549, 0.9200000166893005, 0.9200000166893005), CFrame.new(0, 1.82, -1.71) * cframe2, color3FromRGB(196, 210, 228), smoothPlastic, v210)
    local color32 = color3FromRGB(30, 36, 52)
    local v212 = {shadow = false}
    add(a179, false, "block", Vector3.new(0.41999998688697815, 0.25999999046325684, 0.03999999910593033), CFrame.new(0, 1.85, -1.75), color32, smoothPlastic, v212)
    local v213 = {shadow = false}
    add(a179, false, "block", Vector3.new(0.18000000715255737, 0.1599999964237213, 0.03999999910593033), CFrame.new(0, 1.66, -1.75), color32, smoothPlastic, v213)
    local v214 = {shadow = false}
    add(a179, false, "wedge", Vector3.new(0.03999999910593033, 0.2199999988079071, 0.15000000596046448), CFrame.new(0.13, 2.08, -1.75) * cframe2, color32, smoothPlastic, v214)
    local v215 = {shadow = false}
    add(a179, false, "wedge", Vector3.new(0.03999999910593033, 0.2199999988079071, 0.15000000596046448), CFrame.new(-0.13, 2.08, -1.75) * cframe3, color32, smoothPlastic, v215)
end

local function buildHearthfire(a217)
    --[[
      name: buildHearthfire
      line: 287
      upvalues:
        v47 (copy, index: 1)
        buildBody (copy, index: 2)
        buildLid (copy, index: 3)
        add (copy, index: 4)
        glow (copy, index: 5)
        cframe5 (copy, index: 6)
        cframe2 (copy, index: 7)
        color3FromRGB (copy, index: 8)
    ]]
    local hearthfire = v47.hearthfire
    buildBody(a217, hearthfire)
    buildLid(a217, hearthfire)
    local _ = Vector3.new
    local smoothPlastic = Enum.Material.SmoothPlastic
    local v221 = {shadow = false, name = "Seam"}
    a217.seam = add(a217, false, "block", Vector3.new(3.299999952316284, 0.05000000074505806, 0.03999999910593033), CFrame.new(0, 2, -1.66), glow, smoothPlastic, v221)
    local metal = hearthfire.metal
    local rel = CFrame.new(0, 0.02, -3.1399999999999997)
    local metal2 = Enum.Material.Metal
    local lid = Instance.new("Part")
    lid.Anchored = true
    lid.CanCollide = false
    lid.CanQuery = false
    lid.CanTouch = false
    lid.Massless = true
    lid.Size = Vector3.new(0.8600000143051147, 0.6000000238418579, 0.11999999731779099)
    lid.Color = metal
    lid.Material = metal2
    lid.TopSurface = Enum.SurfaceType.Smooth
    lid.BottomSurface = Enum.SurfaceType.Smooth
    local lid2 = lid
    lid2.Name = "Lid"
    lid2.CFrame = a217.hinge * rel
    lid2.Parent = a217.model
    table.insert(a217.parts, {size = Vector3.new(0.8600000143051147, 0.6000000238418579, 0.11999999731779099), lid = true, part = lid2, rel = rel})
    local rel2 = CFrame.new(0, -0.28, -3.1399999999999997) * cframe5
    local metal3 = Enum.Material.Metal
    local lid3 = Instance.new("Part")
    lid3.Anchored = true
    lid3.CanCollide = false
    lid3.CanQuery = false
    lid3.CanTouch = false
    lid3.Massless = true
    lid3.Size = Vector3.new(0.6000000238418579, 0.6000000238418579, 0.11999999731779099)
    lid3.Color = metal
    lid3.Material = metal3
    lid3.TopSurface = Enum.SurfaceType.Smooth
    lid3.BottomSurface = Enum.SurfaceType.Smooth
    local lid4 = lid3
    lid4.Name = "Lid"
    lid4.CFrame = a217.hinge * rel2
    lid4.Parent = a217.model
    table.insert(a217.parts, {size = Vector3.new(0.6000000238418579, 0.6000000238418579, 0.11999999731779099), lid = true, part = lid4, rel = rel2})
    local v231 = {shadow = false}
    add(a217, true, "block", Vector3.new(0.30000001192092896, 0.30000001192092896, 0.03999999910593033), CFrame.new(0, -0.14, -3.2199999999999998) * cframe5, glow, smoothPlastic, v231)
    local v232 = {shadow = false}
    add(a217, true, "wedge", Vector3.new(0.03999999910593033, 0.30000001192092896, 0.20000000298023224), CFrame.new(0.05, 0.12, -3.2199999999999998) * cframe2, glow, smoothPlastic, v232)
    local v233 = {shadow = false}
    add(a217, true, "block", Vector3.new(0.12999999523162842, 0.12999999523162842, 0.03999999910593033), CFrame.new(0, -0.15, -3.25) * cframe5, color3FromRGB(236, 196, 96), smoothPlastic, v233)
    local color = color3FromRGB(44, 120, 60)
    local color2 = color3FromRGB(176, 30, 36)

    for v236, v237 in {20, 115, 230} do
        local v238 = math.rad(v237)
        local x = math.cos(v238) * 0.28 + -1.5
        local z = math.sin(v238) * 0.22 + -0.72
        local rel3 = CFrame.new(x, 0.98 + (v236 * 0.01), z) * CFrame.Angles(0.13962634015954636, -v238, 0.10471975511965978)
        local part = Instance.new("Part")
        part.Anchored = true
        part.CanCollide = false
        part.CanQuery = false
        part.CanTouch = false
        part.Massless = true
        part.Size = Vector3.new(0.5600000023841858, 0.07000000029802322, 0.25999999046325684)
        part.Color = color
        part.Material = smoothPlastic
        part.TopSurface = Enum.SurfaceType.Smooth
        part.BottomSurface = Enum.SurfaceType.Smooth
        local v243
        v243.Name = "Lid"
        v243.CFrame = a217.hinge * rel3
        v243.Parent = a217.model
        table.insert(a217.parts, {size = Vector3.new(0.5600000023841858, 0.07000000029802322, 0.25999999046325684), lid = true, part = part, rel = rel3})
    end

    local rel4 = CFrame.new(-1.48, 1.08, -0.7)
    local lid5 = Instance.new("Part")
    lid5.Shape = Enum.PartType.Ball
    local lid6 = lid5
    lid6.Anchored = true
    lid6.CanCollide = false
    lid6.CanQuery = false
    lid6.CanTouch = false
    lid6.Massless = true
    lid6.Size = Vector3.new(0.2199999988079071, 0.2199999988079071, 0.2199999988079071)
    lid6.Color = color2
    lid6.Material = smoothPlastic
    lid6.TopSurface = Enum.SurfaceType.Smooth
    lid6.BottomSurface = Enum.SurfaceType.Smooth
    local lid7 = lid6
    lid7.Name = "Lid"
    lid7.CFrame = a217.hinge * rel4
    lid7.Parent = a217.model
    table.insert(a217.parts, {size = Vector3.new(0.2199999988079071, 0.2199999988079071, 0.2199999988079071), lid = true, part = lid7, rel = rel4})
    rel4 = CFrame.new(-1.32, 1.07, -0.84)
    local lid8 = Instance.new("Part")
    lid8.Shape = Enum.PartType.Ball
    local lid9 = lid8
    lid9.Anchored = true
    lid9.CanCollide = false
    lid9.CanQuery = false
    lid9.CanTouch = false
    lid9.Massless = true
    lid9.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
    lid9.Color = color2
    lid9.Material = smoothPlastic
    lid9.TopSurface = Enum.SurfaceType.Smooth
    lid9.BottomSurface = Enum.SurfaceType.Smooth
    local lid10 = lid9
    lid10.Name = "Lid"
    lid10.CFrame = a217.hinge * rel4
    lid10.Parent = a217.model
    table.insert(a217.parts, {size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224), lid = true, part = lid10, rel = rel4})
end

local v251 = {longnight_body = Vector3.new(0, 0.6650000214576721, -0.026399999856948853), longnight_lid = Vector3.new(0, 1.2044999599456787, -0.007499999832361937), hearthfire_body = Vector3.new(0, 0.6536999940872192, -0.028999999165534973), hearthfire_lid = Vector3.new(0.15729999542236328, 1.385200023651123, 0)}

local function buildMesh(a253, id: string)
    --[[
      name: buildMesh
      line: 327
      upvalues:
        Stage (copy, index: 1)
        v251 (copy, index: 2)
        v47 (copy, index: 3)
        add (copy, index: 4)
    ]]
    local v255 = Stage.Kit()
    v255 = v255 and v255:FindFirstChild("Crates")
    local v256 = v255 and v255:FindFirstChild(id .. "_body")
    local v257 = v255 and v255:FindFirstChild(id .. "_lid")

    if not v256 or not v257 or not v256:IsA("MeshPart") or not v257:IsA("MeshPart") then
        return false
    end

    a253.hinge = CFrame.new(Vector3.new(0, 2, 1.2999999523162842))

    for _, v259 in {{v256, false}, {v257, true}} do
        local name
        local part = v259[1]:Clone()
        local lid = v259[2]
        local size = part.Size * 2
        part.Size = size

        if lid then
            name = "Lid"
        else
            name = "Body"
        end

        part.Name = name
        local v264 = v251[v259[1].Name] * 2
        local rel = if lid then CFrame.new(v264 - Vector3.new(0, 2, 1.2999999523162842)) else CFrame.new(v264)
        part.CFrame = if lid then a253.hinge * rel else rel
        part.Parent = a253.model
        table.insert(a253.parts, {part = part, rel = rel, size = size, lid = lid})
    end

    local v266 = v47[id]
    local cframe = CFrame.new(0, 1.98, 0)
    local glow = v266.glow
    local formFactorPart = add(a253, false, "block", Vector3.new(3.5999999046325684, 0.05999999865889549, 2.200000047683716), cframe, Color3.new(math.min(glow.R, 0.93), math.min(glow.G, 0.93), (math.min(glow.B, 0.93))), Enum.Material.Glass, {transparency = 0.45, shadow = false, name = "Glow"})
    local light = Instance.new("PointLight")
    local glow2 = v266.glow
    light.Color = Color3.new(math.min(glow2.R, 0.93), math.min(glow2.G, 0.93), (math.min(glow2.B, 0.93)))
    light.Brightness = 0
    light.Range = 10
    light.Shadows = false
    light.Parent = formFactorPart
    a253.glow = formFactorPart
    a253.light = light

    return true
end

local function buildWeapon(a273, weapon2: string, skin: string)
    --[[
      name: buildWeapon
      line: 368
      upvalues:
        child2 (copy, index: 1)
    ]]
    local success, result = pcall(child2.Source, weapon2, skin, false)

    if not success or not result then
        return
    end

    local weapon
    local descendant
    local v280 = result:Clone()
    pcall(child2.Apply, v280, skin, false)

    if v280:IsA("Model") then
        weapon = v280
    else
        local parent = Instance.new("Model")

        for _, child in v280:GetChildren() do
            child.Parent = parent
        end

        v280:Destroy()
        weapon = parent
    end

    local name = "Mythical_" .. skin
    weapon.Name = name
    descendant = nil

    for _, descendant2 in weapon:GetDescendants() do
        if descendant2:IsA("BaseScript")
            or descendant2:IsA("Sound")
            or descendant2:IsA("ProximityPrompt")
            or descendant2:IsA("ClickDetector")
        then
            descendant2:Destroy()
        elseif descendant2:IsA("BasePart") then
            descendant2.Anchored = true
            descendant2.CanCollide = false
            descendant2.CanQuery = false
            descendant2.CanTouch = false
            descendant2.CastShadow = false
            descendant2.Massless = true

            if descendant2.Name ~= "Handle" then
                continue
            end

            if descendant then
                continue
            end

            descendant = descendant2
        end
    end

    if not weapon.PrimaryPart then
        if const v287 = descendant or weapon:FindFirstChildWhichIsA("BasePart", true) then
            pcall(
                function()
                    --[[
                      line: 405
                      upvalues:
                        weapon (ref,  index: 1)
                        v287 (copy, index: 2)
                    ]]
                    weapon.PrimaryPart = v287
                end
            )
        end
    end

    local success2, _, v290 = pcall(weapon.GetBoundingBox, weapon)
    if not success2 then
        weapon:Destroy()
        return
    end

    local v291 = math.max(v290.X, v290.Y, v290.Z)

    if 0.01 < v291 then
        pcall(
            function()
                --[[
                  line: 417
                  upvalues:
                    weapon (ref,  index: 1)
                    v291 (copy, index: 2)
                ]]
                weapon:ScaleTo((weapon:GetScale() * 4.8) / v291)
            end
        )
    end

    local boundingBox, v293 = weapon:GetBoundingBox()
    local v294 = boundingBox:ToObjectSpace(weapon:GetPivot())
    local v295 = {{v = Vector3.new(1, 0, 0), n = v293.X}, {v = Vector3.new(0, 1, 0), n = v293.Y}, {v = Vector3.new(0, 0, 1), n = v293.Z}}

    table.sort(
        v295,
        function(left, right)
            --[[
              line: 429
            ]]
            local n = left.n
            return right.n < n
        end
    )

    local vector3 = v295[1].v
    local v = v295[2].v

    if descendant and 0 < boundingBox:PointToObjectSpace(descendant.Position):Dot(vector3) then
        vector3 = -vector3
    end

    local v301 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v, vector3)
    a273.wOffset = v301:Inverse() * v294
    a273.weapon = weapon
    weapon.Parent = nil
end

local v302 = {folder = nil, kicker = nil, offer = nil, base = CFrame.new(), crates = {}, snow = {}, snowSeed = {}, moveParts = {}, moveCFs = {}, cues = {}}
local v303 = {
    {key = "Impact_Wood", time = crates2, opts = {volume = 1}},
    {key = "UI/Drop_Land", time = crates2, opts = {volume = 0.8}},
    {key = "Impact_Wood", time = ticketsIn, opts = {volume = 1}},
    {key = "UI/Drop_Land", time = ticketsIn, opts = {volume = 0.8}},
    {key = "UI/Drop_Rattle", time = 6.75, opts = {volume = 0.6, fadeAt = {tickets}}},
    {key = "UI/Drop_Open", time = tickets, opts = {volume = 1}},
    {key = "UI/Drop_Open_Golden", time = tickets, opts = {volume = 0.8}},
    {key = "Skin/YuleGoatFlare", time = tickets, opts = {volume = 0.8}},
    {key = "Skin/WinterWolfFrost", time = tickets, opts = {volume = 0.6}}
}

local function word(a305, a306, a307, a308, a309)
    --[[
      name: word
      line: 485
    ]]
    if a305 then
        a305.set(a306, a307, a308, a309)
    end
end

local function stage(a311)
    --[[
      name: stage
      line: 491
      upvalues:
        v1 (ref, index: 1)
    ]]
    return {size = 1, body = 1, keep = true, parent = a311.fx, scale = a311.quality or 1, after = v1}
end

local function crateName(a313, a314)
    --[[
      name: crateName
      line: 503
      upvalues:
        child2 (copy, index: 1)
    ]]
    local success, result = pcall(child2.Crate, a313)

    if success and type(result) == "table" and type(result.name) == "string" then
        return (string.upper(result.name))
    end

    return a314
end

local function withdrawn(a318)
    --[[
      name: withdrawn
      line: 508
      upvalues:
        child2 (copy, index: 1)
    ]]
    local success, result = pcall(child2.CrateWithdrawn, a318)
    return success and (result == true)
end

local function crateAt(crate, a323)
    --[[
      name: crateAt
      line: 514
      upvalues:
        outBack (copy, index: 1)
        seg (copy, index: 2)
        tickets (copy, index: 3)
        v302 (copy, index: 4)
    ]]
    local v324
    local y = 0

    if a323 < crate.land then
        local v326 = crate.land - a323
        y = v326 * 75 * v326

        if not (v326 < 0.25) then
            v324 = 1
        else
            v324 = 1.06
        end
    else
        v324 = 0.84 + 0.16 * outBack(seg(a323, crate.land, 0.3), 3)
    end

    local x = 0

    if 6.75 <= a323 and a323 < tickets then
        x = 0.035 * ((function(...) return (...) ^ 2 end)((seg(a323, 6.75, tickets - 6.75)))) * math.sin((a323 * 61) + crate.phase)
    end

    if tickets <= a323 then
        local v328 = seg(a323, tickets, 0.32)

        if v328 < 1 then
            local v329 = math.sin(math.pi * v328)
            y += v329 * 0.5
            v324 *= (v329 * 0.07) + 1
        end
    end

    local v330 = v302.base * CFrame.new(crate.pos + Vector3.new(x, y, 0)) * CFrame.Angles(0, crate.yaw, 0)
    local v331 = 1 / math.sqrt(v324)

    return v330, v331, v324, v331
end

local function lidAt(crate, a334)
    --[[
      name: lidAt
      line: 542
      upvalues:
        tickets (copy, index: 1)
        seg (copy, index: 2)
    ]]
    if not (a334 < tickets) then
        local v335 = a334 - tickets
        return (1 - (math.exp(v335 * -15) * math.cos(v335 * 22))) * 1.9547687622336491
    end

    if a334 < 6.75 then
        return 0
    end

    return 0.06981317007977318 * ((function(...) return (...) ^ 2 end)((seg(a334, 6.75, tickets - 6.75)))) * ((math.sin((a334 * 47) + crate.phase) * 0.5) + 0.5)
end

local v336 = {
    name = "Crates",
    from = crates2,
    to = duo,
    preload = {"musket_winter_wolf", "scythe_yule_goat"},
    build = (function(a337)
        --[[
          name: build
          line: 562
          upvalues:
            v302 (copy, index: 1)
            Stage (copy, index: 2)
            cframe (copy, index: 3)
            crates2 (copy, index: 4)
            buildLongNight (copy, index: 5)
            ticketsIn (copy, index: 6)
            buildHearthfire (copy, index: 7)
            child2 (copy, index: 8)
            hinge (copy, index: 9)
            buildMesh (copy, index: 10)
            buildWeapon (copy, index: 11)
            Titles (copy, index: 12)
            v47 (copy, index: 13)
            hash (copy, index: 14)
            color2 (copy, index: 15)
            color (copy, index: 16)
            color3 (copy, index: 17)
            tickets (copy, index: 18)
            v1 (ref,  index: 19)
            child (copy, index: 20)
            v44 (copy, index: 21)
            color33 (copy, index: 22)
            glow (copy, index: 23)
            color34 (copy, index: 24)
            color3FromRGB (copy, index: 25)
            shared (copy, index: 26)
        ]]
        local crates = Instance.new("Folder")
        crates.Name = "Crates"
        v302.folder = crates
        v302.base = Stage.Spot(a337, "Crates", cframe)
        v302.crates = {}

        for v339, v340 in {{id = "longnight", pos = Vector3.new(-3, 0, -0.4000000059604645), weapon = "musket", skin = "musket_winter_wolf", lean = 8, fallback = "LONG NIGHT CRATE", land = crates2, build = buildLongNight}, {id = "hearthfire", pos = Vector3.new(3.299999952316284, 0, 0.8999999761581421), weapon = "scythe", skin = "scythe_yule_goat", lean = -8, fallback = "HEARTHFIRE CRATE", land = ticketsIn, build = buildHearthfire}} do
            local id = v340.id
            local v342, result = pcall(child2.CrateWithdrawn, id)
            v342 = v342 and result == true

            if not v342 then
                local model = Instance.new("Model")
                model.Name = "Crate_" .. v340.id
                local v345 = {yaw = 0.4188790204786391, glow = nil, light = nil, seam = nil, squashed = true, label = nil, weapon = nil, wShown = false, id = v340.id, model = model, pos = v340.pos, land = v340.land, phase = v339 * 1.7, parts = {}, hinge = hinge}
                local id2 = v340.id
                local v347 = v340.fallback
                local success, result2 = pcall(child2.Crate, id2)

                if success and type(result2) == "table" and type(result2.name) == "string" then
                    v347 = string.upper(result2.name)
                end

                v345.name = v347
                v345.wOffset = CFrame.identity
                v345.lean = math.rad(v340.lean)

                if not buildMesh(v345, v340.id) then
                    v340.build(v345)
                end

                model.Parent = crates
                pcall(buildWeapon, v345, v340.weapon, v340.skin)

                if v345.weapon then
                    v345.weapon.Parent = nil
                end

                local word = Titles.word
                local v351 = "CratesName" .. v339
                local name = v345.name
                local v353 = {size = 40, font = "Display", tracking = 0.12, raw = true}
                local interpolatedValue = v47[v340.id].glow:Lerp(Color3.new(1, 1, 1), 0.3)
                v353.color = Color3.new(math.min(interpolatedValue.R, 0.93), math.min(interpolatedValue.G, 0.93), (math.min(interpolatedValue.B, 0.93)))
                v353.anchor = Vector2.new(0.5, 0)
                v345.label = word(v351, name, v353)
                table.insert(v302.crates, v345)
            end
        end

        v302.snow, v302.snowSeed = {}, {}

        for index = 1, #v302.crates * 20 do
            local v356 = 0.22 + 0.34 * hash(index, 3)
            local size = Vector3.new(v356, v356, v356)
            local snow = Enum.Material.Snow
            local snowChunk = Instance.new("Part")
            snowChunk.Shape = Enum.PartType.Ball
            local snowChunk2 = snowChunk
            snowChunk2.Anchored = true
            snowChunk2.CanCollide = false
            snowChunk2.CanQuery = false
            snowChunk2.CanTouch = false
            snowChunk2.Massless = true
            snowChunk2.Size = size
            snowChunk2.Color = color2
            snowChunk2.Material = snow
            snowChunk2.TopSurface = Enum.SurfaceType.Smooth
            snowChunk2.BottomSurface = Enum.SurfaceType.Smooth
            local snowChunk3 = snowChunk2
            snowChunk3.Name = "SnowChunk"
            snowChunk3.CastShadow = false
            snowChunk3.CFrame = v302.base * CFrame.new(0, -40, 0)
            snowChunk3.Parent = crates
            local v362 = math.tau * ((index % 20) / 20) + hash(index, 1) * 0.7
            table.insert(v302.snow, snowChunk3)
            table.insert(v302.snowSeed, {x = math.cos(v362), z = math.sin(v362), v = 4 + (7 * hash(index, 2)), up = 5 + (7 * hash(index, 4)), s = v356, w = Vector3.new(hash(index, 5) - 0.5, hash(index, 6) - 0.5, hash(index, 7) - 0.5) * 22})
        end

        v302.moveParts, v302.moveCFs = {}, {}

        for _, crate in v302.crates do
            for _, part in crate.parts do
                table.insert(v302.moveParts, part.part)
                table.insert(v302.moveCFs, part.part.CFrame)
            end
        end

        for _, v368 in v302.snow do
            table.insert(v302.moveParts, v368)
            table.insert(v302.moveCFs, v368.CFrame)
        end

        v302.kicker = Titles.word("CratesKicker", "NEW CRATES", {font = "Heavy", tracking = 0.16, size = Titles.KICK, color = color, anchor = Vector2.new(0.5, 0.5)})
        v302.offer = Titles.word("CratesOffer", "OPEN WITH TICKETS", {font = "Heavy", tracking = 0.08, size = Titles.LINE, color = color3, anchor = Vector2.new(0.5, 0.5)})
        local kicker = v302.kicker
        local udim2 = UDim2.fromScale(0.5, Titles.KICK_Y)

        if kicker then
            kicker.set(0, udim2, 1, 1)
        end

        local offer = v302.offer
        local udim22 = UDim2.fromScale(0.5, Titles.LINE_Y)

        if offer then
            offer.set(0, udim22, 1, 1)
        end

        for _, crate in v302.crates do
            local label = crate.label
            local udim23 = UDim2.fromScale(0.5, 0.75)

            if label then
                label.set(0, udim23, 1, 1)
            end
        end

        a337.shake(0.6, crates2)
        a337.shake(0.5, ticketsIn)
        a337.shake(0.85, tickets)
        v302.cues = {}

        for v377, crate in v302.crates do
            local v379 = v302.base * CFrame.new(crate.pos) * CFrame.Angles(0, crate.yaw, 0)

            table.insert(
                v302.cues,
                {
                    time = crate.land,
                    key = "crates.land" .. v377,
                    fn = (function()
                        --[[
                          name: fn
                          line: 651
                          upvalues:
                            a337 (copy, index: 1)
                            v1 (ref,  index: 2)
                            child (copy, index: 3)
                            v379 (copy, index: 4)
                            v44 (copy, index: 5)
                            color33 (copy, index: 6)
                            crate (copy, index: 7)
                            glow (copy, index: 8)
                            color34 (copy, index: 9)
                        ]]
                        local v380 = {size = 1, body = 1, keep = true, parent = a337.fx, scale = a337.quality or 1, after = v1}
                        pcall(
                            child.emitter,
                            v380,
                            v379 * CFrame.new(0, 0.15, 0),
                            9,
                            {
                                LightEmission = 0,
                                box = Vector3.new(4.400000095367432, 0.20000000298023224, 3.4000000953674316),
                                Drag = 4,
                                Acceleration = Vector3.new(0, -2, 0),
                                Texture = v44.puff,
                                Color = child.cseq(color33),
                                Size = child.nseq({0, 1.1, 0, 1, 3.2, 0}),
                                Transparency = child.nseq({0, 0.4, 0, 0.6, 0.7, 0, 1, 1, 0}),
                                Lifetime = NumberRange.new(0.6, 0.95),
                                Speed = NumberRange.new(5, 9),
                                SpreadAngle = Vector2.new(70, 70),
                                Rotation = NumberRange.new(0, 360),
                                RotSpeed = NumberRange.new(-60, 60)
                            }
                        )

                        if crate.id == "hearthfire" then
                            pcall(child.emitter, v380, v379 * CFrame.new(0, 2.6, 0), 16, {LightEmission = 0.3, Acceleration = Vector3.new(0, -18, 0), Drag = 1, Texture = v44.spark, Color = child.cseq(glow, color34), Size = child.nseq({0, 0.24, 0, 1, 0, 0}), Lifetime = NumberRange.new(0.4, 0.8), Speed = NumberRange.new(6, 13), SpreadAngle = Vector2.new(55, 55)})
                        end
                    end)
                }
            )

            table.insert(
                v302.cues,
                {
                    time = tickets,
                    key = "crates.open" .. v377,
                    fn = (function()
                        --[[
                          name: fn
                          line: 670
                          upvalues:
                            a337 (copy, index: 1)
                            v1 (ref,  index: 2)
                            v379 (copy, index: 3)
                            crate (copy, index: 4)
                            child (copy, index: 5)
                            v44 (copy, index: 6)
                            color3FromRGB (copy, index: 7)
                            shared (copy, index: 8)
                            v302 (copy, index: 9)
                            glow (copy, index: 10)
                            color34 (copy, index: 11)
                        ]]
                        local v381 = {size = 1, body = 1, keep = true, parent = a337.fx, scale = a337.quality or 1, after = v1}
                        local v382 = v379 * CFrame.new(0, 2.1, 0)

                        if crate.id == "longnight" then
                            pcall(
                                child.emitter,
                                v381,
                                v382,
                                10,
                                {
                                    LightEmission = 0.1,
                                    box = Vector3.new(2.5999999046325684, 0.20000000298023224, 1.7999999523162842),
                                    Drag = 2.5,
                                    Texture = v44.puff,
                                    Color = child.cseq(color3FromRGB(170, 205, 240)),
                                    Size = child.nseq({0, 1, 0, 1, 3.6, 0}),
                                    Transparency = child.nseq({0, 0.3, 0, 0.5, 0.55, 0, 1, 1, 0}),
                                    Lifetime = NumberRange.new(0.7, 1.1),
                                    Speed = NumberRange.new(8, 14),
                                    SpreadAngle = Vector2.new(14, 14),
                                    Rotation = NumberRange.new(0, 360),
                                    RotSpeed = NumberRange.new(-90, 90)
                                }
                            )

                            for v383, texture in v44.flake do
                                pcall(
                                    child.emitter,
                                    v381,
                                    v382,
                                    9,
                                    {
                                        LightEmission = 0.2,
                                        box = Vector3.new(2.4000000953674316, 0.20000000298023224, 1.600000023841858),
                                        Acceleration = Vector3.new(0, -9, 0),
                                        Drag = 0.6,
                                        Texture = texture,
                                        Color = child.cseq(color3FromRGB(196, 222, 244), color3FromRGB(150, 200, 245)),
                                        Size = child.nseq({0, 0.34, 0, 1, 0.22, 0}),
                                        Lifetime = NumberRange.new(1, 1.6),
                                        Speed = NumberRange.new(9, 18),
                                        SpreadAngle = Vector2.new(28, 28),
                                        Rotation = NumberRange.new(0, 360),
                                        RotSpeed = NumberRange.new(-200 + (v383 * 40), 200)
                                    }
                                )
                            end

                            pcall(child.emitter, v381, v382, 10, {LightEmission = 0.35, Drag = 1, Texture = v44.sparkle, Color = child.cseq(color3FromRGB(150, 200, 245)), Size = child.nseq({0, 0.6, 0, 1, 0, 0}), Lifetime = NumberRange.new(0.5, 0.9), Speed = NumberRange.new(4, 10), SpreadAngle = Vector2.new(35, 35)})
                            pcall(child.emitter, v381, v382, 1, {LightEmission = 0.05, Rate = 14, stream = 0.5, box = Vector3.new(2.5999999046325684, 0.20000000298023224, 1.7999999523162842), Drag = 1.5, Texture = v44.puff, Color = child.cseq(color3FromRGB(170, 205, 240)), Size = child.nseq({0, 0.8, 0, 1, 2.6, 0}), Transparency = child.nseq({0, 0.55, 0, 1, 1, 0}), Lifetime = NumberRange.new(0.8, 1.2), Speed = NumberRange.new(3, 6), SpreadAngle = Vector2.new(20, 20)})

                            return
                        end

                        local skinFxEffects = shared:FindFirstChild("SkinFxEffects")

                        if const yuleGoat = skinFxEffects and skinFxEffects:FindFirstChild("yuleGoat") then
                            local success, result = pcall(require, yuleGoat)

                            if success and type(result) == "table" and type(result.draw) == "function" then
                                local worldSpaceVector = v302.base:VectorToWorldSpace(Vector3.new(0, 0, 1))
                                pcall(result.draw, child, v381, (v382 * CFrame.new(0, 0.2, 0)).Position + (worldSpaceVector * 2.5), crate.model)
                            end
                        end

                        pcall(child.emitter, v381, v382, 1, {LightEmission = 0.3, Rate = 26, stream = 0.6, box = Vector3.new(2.4000000953674316, 0.20000000298023224, 1.600000023841858), Acceleration = Vector3.new(0, 4, 0), Drag = 1, Texture = v44.ember, Color = child.cseq(glow, color34), Size = child.nseq({0, 0.26, 0, 1, 0, 0}), Lifetime = NumberRange.new(0.6, 1), Speed = NumberRange.new(7, 12), SpreadAngle = Vector2.new(18, 18)})
                    end)
                }
            )
        end
    end),
    show = (function(a390, a391)
        --[[
          name: show
          line: 726
          upvalues:
            v302 (copy, index: 1)
            Titles (copy, index: 2)
        ]]
        if v302.folder then
            v302.folder.Parent = if a391 then a390.root else nil
        end

        if not a391 then
            local kicker = v302.kicker
            local udim2 = UDim2.fromScale(0.5, Titles.KICK_Y)

            if kicker then
                kicker.set(0, udim2, 1, 1)
            end

            local offer = v302.offer
            local udim22 = UDim2.fromScale(0.5, Titles.LINE_Y)

            if offer then
                offer.set(0, udim22, 1, 1)
            end

            for _, crate in v302.crates do
                local label = crate.label
                local udim23 = UDim2.fromScale(0.5, 0.75)

                if label then
                    label.set(0, udim23, 1, 1)
                end

                if crate.light then
                    crate.light.Enabled = false
                end
            end
        end
    end)
}

local function project(a401)
    --[[
      name: project
      line: 743
      upvalues:
        Titles (copy, index: 1)
    ]]
    local success, result, v404 = pcall(Titles.project, a401)

    if success and typeof(result) == "UDim2" and v404 ~= false then
        return result
    end

    return nil
end

local function enter(a406, a407)
    --[[
      name: enter
      line: 749
      upvalues:
        seg (copy, index: 1)
        easeLerp (copy, index: 2)
        outCubic (copy, index: 3)
    ]]
    local v408 = seg(a406, a407, 0.12)
    return v408, easeLerp(1.3, 1, outCubic(v408))
end

function v336.render(a409, a410, a411)
    --[[
      name: render
      line: 754
      upvalues:
        v303 (copy, index: 1)
        v302 (copy, index: 2)
        crateAt (copy, index: 3)
        lidAt (copy, index: 4)
        seg (copy, index: 5)
        tickets (copy, index: 6)
        easeLerp (copy, index: 7)
        outExpo (copy, index: 8)
        workspace (copy, index: 9)
        v33 (copy, index: 10)
        Ease (copy, index: 11)
        outCubic (copy, index: 12)
        outQuad (copy, index: 13)
        beat (copy, index: 14)
        duo (copy, index: 15)
        crates2 (copy, index: 16)
        Titles (copy, index: 17)
        ticketsIn (copy, index: 18)
    ]]
    local writeIndex
    local fov

    for _, v415 in v303 do
        a409.sound(v415.key, v415.time, v415.opts)
    end

    for _, cue in v302.cues do
        a409.at(cue.time, cue.key, cue.fn)
    end

    local base = v302.base
    local moveCFs = v302.moveCFs
    local v420 = 0
    writeIndex = v420

    for _, crate in v302.crates do
        local v423, v424, v425, v426 = crateAt(crate, a410)
        local v427 = crate.hinge * CFrame.Angles(lidAt(crate, a410), 0, 0)
        local squashed = 1e-04 < math.abs(v425 - 1)

        for _, part in crate.parts do
            local v431 = if part.lid then v427 * part.rel else part.rel
            writeIndex += 1

            if squashed then
                local position = v431.Position
                moveCFs[writeIndex] = v423 * CFrame.new(position.X * v424, position.Y * v425, position.Z * v426) * v431.Rotation
                local rotation = v431.Rotation

                local function f(a435)
                    --[[
                      name: f
                      line: 165
                      upvalues:
                        v424 (copy, index: 1)
                        v425 (copy, index: 2)
                        v426 (copy, index: 3)
                    ]]
                    return Vector3.new(a435.X * v424, a435.Y * v425, a435.Z * v426).Magnitude
                end

                local xVector = rotation.XVector
                local magnitude = Vector3.new(xVector.X * v424, xVector.Y * v425, xVector.Z * v426).Magnitude
                local yVector = rotation.YVector
                local magnitude2 = Vector3.new(yVector.X * v424, yVector.Y * v425, yVector.Z * v426).Magnitude
                local zVector = rotation.ZVector
                local vector3 = Vector3.new(magnitude, magnitude2, Vector3.new(zVector.X * v424, zVector.Y * v425, zVector.Z * v426).Magnitude)
                part.part.Size = part.size * vector3
            else
                moveCFs[writeIndex] = v423 * v431

                if crate.squashed then
                    part.part.Size = part.size
                end
            end
        end

        crate.squashed = squashed

        if crate.light then
            local v442 = not (6.75 <= a410) and 0
                or 0.35 * (function(...) return (...) ^ 2 end)((seg(a410, 6.75, tickets - 6.75)))
            local brightness = if tickets <= a410 then easeLerp(v442, 0.9, outExpo(seg(a410, tickets, 0.15))) else v442
            crate.light.Brightness = brightness
            crate.light.Enabled = 0.01 < brightness
        end

        if crate.seam then
            local v444 = tickets <= a410 and 0.85 or seg(a410, 6.75, tickets - 6.75)
            crate.seam.Transparency = easeLerp(0.6, 0, v444)
        end
    end

    local v445 = base * CFrame.new(0, -40, 0)

    for v446, _ in v302.snow do
        writeIndex += 1
        local crateKey = (v446 - 1) // 20 + 1
        local crate = v302.crates[crateKey]
        local v450 = v302.snowSeed[v446]
        local v451 = not crate and -1 or a410 - crate.land

        if v451 < 0 or 1.4 < v451 then
            moveCFs[writeIndex] = v445
        else
            local v452 = (v450.v * (1 - math.exp(v451 * -2.2))) / 2.2 + 2.1
            local v453 = math.min(v451, v450.up / 19)
            local y = math.max(v450.s / 2, ((v450.up * v453) + 0.2) - ((v453 * 19) * v453)) - v450.s * seg(v451, 0.95, 0.45)
            local v455 = crate.pos + Vector3.new((v450.x * v452) * 1.1, y, (v450.z * v452) * 0.85)
            local v456 = v450.w * v453
            moveCFs[writeIndex] = base * CFrame.new(v455) * CFrame.Angles(v456.X, v456.Y, v456.Z)
        end
    end

    if 0 < writeIndex then
        workspace:BulkMoveTo(v302.moveParts, moveCFs, Enum.BulkMoveMode.FireCFrameChanged)
    end

    for _, crate in v302.crates do
        if const weapon = crate.weapon then
            local wShown = v33 <= a410

            if wShown ~= crate.wShown then
                weapon.Parent = if wShown then v302.folder else nil
                crate.wShown = wShown
            end

            if not wShown then
                continue
            end

            local v461 = a410 - v33
            local v462 = seg(a410, v33, 0.8)
            local interpolatedValue = easeLerp(0.4, 4.75, Ease.outQuint(v462))
            local v464 = math.sin((v461 * 3.1) + crate.phase) * 0.08
            local rotationY = easeLerp(-1.9, 0, outCubic(seg(a410, v33, 1))) + math.sin((v461 * 1.7) + crate.phase) * 0.1
            weapon:PivotTo((base * CFrame.new(crate.pos + Vector3.new(0, interpolatedValue + v464, 0))) * CFrame.Angles(0, rotationY, 0) * CFrame.Angles(0, 0, crate.lean * outCubic(v462)) * crate.wOffset)
        end
    end

    local v466 = 3 * outQuad(seg(a410, beat, duo - beat))
    local vector3 = Vector3.new(0, 0.8 + (0.2 * v466), (-11.5 + (0.4 * seg(a410, crates2, tickets - crates2))) + v466)
    local vector32 = Vector3.new(0, 2.3 + (1.4 * Ease.smooth(seg(a410, v33 - 0.1, 1.2))), 0.3)
    local position = (base * CFrame.new(vector3)).Position
    local position2 = (base * CFrame.new(vector32)).Position
    local v471 = 55

    if tickets <= a410 then
        fov = (55 - (8 * outExpo(seg(a410, tickets, 0.09)))) + (4 * outCubic(seg(a410, tickets + 0.09, 0.45))) - 1 * seg(a410, beat, duo - beat)
    else
        fov = v471
    end

    local v472 = seg(a410, crates2, 0.12)
    local interpolatedValue = easeLerp(1.3, 1, outCubic(v472))
    local kicker = v302.kicker
    local udim2 = UDim2.fromScale(0.5, Titles.KICK_Y)

    if kicker then
        kicker.set(v472, udim2, 1, interpolatedValue)
    end

    for _, crate in v302.crates do
        local label = crate.label
        local udim22 = UDim2.fromScale(0.5, 0.75)

        if label then
            label.set(0, udim22, 1, 1)
        end
    end

    if ticketsIn + 0.12 <= a410 then
        local v480 = seg(a410, ticketsIn + 0.12, 0.12)
        local interpolatedValue2 = easeLerp(1.3, 1, outCubic(v480))
        local offer = v302.offer
        local udim23 = UDim2.fromScale(0.5, Titles.LINE_Y)

        if offer then
            offer.set(v480, udim23, 1, interpolatedValue2)
        end
    else
        local offer = v302.offer
        local udim24 = UDim2.fromScale(0.5, Titles.LINE_Y)

        if offer then
            offer.set(0, udim24, 1, 1)
        end
    end

    return {cf = Ease.look(position, position2), fov = fov, dof = {radius = 7, focus = (position2 - position).Magnitude}}
end

function v336.cleanup(a486)
    --[[
      name: cleanup
      line: 875
      upvalues:
        v302 (copy, index: 1)
    ]]
    for _, crate in v302.crates do
        if crate.weapon then
            crate.weapon:Destroy()
        end
    end

    if v302.folder then
        v302.folder:Destroy()
    end

    v302.folder = nil
    v302.crates, v302.snow, v302.snowSeed, v302.moveParts, v302.moveCFs = {}, {}, {}, {}, {}
    v302.kicker, v302.offer, v302.cues = nil, nil, {}
end

return v336