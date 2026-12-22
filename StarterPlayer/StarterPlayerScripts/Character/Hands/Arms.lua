local players = game:GetService("Players")
local Arm = require(script.Parent:WaitForChild("Arm"))
local Config = require(script.Parent:WaitForChild("Config"))
local v4 = {}
local hands = Config.HANDS
local v6 = {}
v6[Enum.AccessoryType.TShirt] = true
v6[Enum.AccessoryType.Shirt] = true
v6[Enum.AccessoryType.Sweater] = true
v6[Enum.AccessoryType.Jacket] = true
local cframe = CFrame.Angles(1.5707963267948966, 0, 0)
local unit = (Vector3.new(0.15000000596046448, -0.5, 0.8500000238418579)).Unit
local v9 = CFrame.fromMatrix(Vector3.new(0, 0, 0), (Vector3.new(0, 1, 0) - (unit * unit.Y)).Unit, unit)
local color = Color3.fromRGB(214, 203, 178)
local v11 = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(1, 0, 0), (Vector3.new(0, -0.3499999940395355, 0.9399999976158142)).Unit)
local support = Config.HANDS.SUPPORT
local unit2 = Vector3.new(support.WRIST[1], support.WRIST[2], support.WRIST[3]).Unit
local vector3 = Vector3.new(support.PALM[1], support.PALM[2], support.PALM[3])
local v15 = CFrame.fromMatrix(Vector3.new(0, 0, 0), (vector3 - (unit2 * vector3:Dot(unit2))).Unit, unit2)
local localPlayer = players.LocalPlayer
local v17 = {}

local function spot(a19, a20)
    --[[
      name: spot
      line: 62
    ]]
    local v21 = a19:FindFirstChild(a20)

    if v21 and v21:IsA("Attachment") then
        return v21.Position
    end

    return nil
end

local function sideOf(model, part0, a25: string)
    --[[
      name: sideOf
      line: 67
    ]]
    local v26 = model:FindFirstChild(a25 .. "UpperArm")
    local v27 = model:FindFirstChild(a25 .. "LowerArm")
    local v28 = model:FindFirstChild(a25 .. "Hand")

    if not v26 or not v27 or not v28 then
        return nil
    end

    local function bone(a30, a31: string, a32: string)
        --[[
          name: bone
          line: 74
          upvalues:
            part0 (copy, index: 1)
            a25 (copy, index: 2)
        ]]
        local v33
        local vector3 = Vector3.new(0, a30.Size.Y / 2, 0)
        local weld = Instance.new("Weld")
        weld.Part0 = part0
        weld.Part1 = a30
        weld.Parent = a30
        local v36 = a30:FindFirstChild(a25 .. a32 .. "RigAttachment")

        if v36 and v36:IsA("Attachment") then
            v33 = v36.Position
        else
            v33 = nil
        end

        v33 = v33 or -vector3
        local v37 = a30:FindFirstChild(a25 .. a31 .. "RigAttachment")
        local v38 = if v37 and v37:IsA("Attachment") then v37.Position else nil
        local v39 = v38 or vector3

        if a31 == "Shoulder" then
            v39 = Vector3.new(v33.X, v39.Y, v33.Z)
        end

        local unit = (v39 - v33).Unit
        local unit2 = (Vector3.new(1, 0, 0) - (unit * unit.X)).Unit

        return {weld = weld, from = v39, to = v33, line = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit2, unit):Inverse()}
    end

    local v42 = {upperLength = 0, lowerLength = 0, upper = bone(v26, "Shoulder", "Elbow"), lower = bone(v27, "Elbow", "Wrist"), hand = bone(v28, "Wrist", "Grip")}
    local v43 = v28:FindFirstChild(a25 .. "GripAttachment")
    local v44 = if v43 and v43:IsA("Attachment") then v43.Position else nil
    local v45 = v44 or Vector3.new(0, -v28.Size.Y / 2, 0)
    v42.grip = v45
    v42.upperLength = (v42.upper.from - v42.upper.to).Magnitude
    v42.lowerLength = (v42.lower.from - v42.lower.to).Magnitude

    return v42
end

local function bandOf(leftLowerArm)
    --[[
      name: bandOf
      line: 102
      upvalues:
        color (copy, index: 1)
    ]]
    if not leftLowerArm or not leftLowerArm:IsA("BasePart") then
        return nil
    end

    local v48 = leftLowerArm:Clone()

    for _, descendant in v48:GetDescendants() do
        if not descendant:IsA("DataModelMesh") then
            descendant:Destroy()
        end
    end

    if v48:IsA("MeshPart") then
        v48.TextureID = ""
    end

    v48.Name = "Bandage"
    v48.Color = color
    v48.Material = Enum.Material.Fabric

    return v48
end

local v51 = {"LuaSourceContainer", "Animator", "Sound", "Decal", "Tool", "ParticleEmitter", "Trail", "Beam", "Light", "Highlight", "BillboardGui", "SurfaceGui", "ForceField", "Fire", "Smoke", "Sparkles", "Constraint", "BodyMover", "ProximityPrompt", "ClickDetector", "SelectionBox"}

local function stripped(a53)
    --[[
      name: stripped
      line: 146
      upvalues:
        v51 (copy, index: 1)
    ]]
    for _, v55 in v51 do
        if a53:IsA(v55) then
            return true
        end
    end

    return false
end

local function build(a57)
    --[[
      name: build
      line: 155
      upvalues:
        v51 (copy, index: 1)
        v6 (copy, index: 2)
        hands (copy, index: 3)
        bandOf (copy, index: 4)
        sideOf (copy, index: 5)
    ]]
    if not a57.Archivable then
        a57.Archivable = true
    end

    local model = a57:Clone()
    local humanoidRootPart = model:FindFirstChild("HumanoidRootPart")
    local humanoid = model:FindFirstChildOfClass("Humanoid")

    if not humanoidRootPart or not humanoid or not model:FindFirstChild("UpperTorso") then
        model:Destroy()
        return nil
    end

    humanoid.EvaluateStateMachine = false
    humanoid.AutomaticScalingEnabled = false
    humanoid.RequiresNeck = false
    humanoid.BreakJointsOnDeath = false
    humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff

    for _, descendant in model:GetDescendants() do
        for _, tag in descendant:GetTags() do
            descendant:RemoveTag(tag)
        end
    end

    for _, tag in model:GetTags() do
        model:RemoveTag(tag)
    end

    for v67 in model:GetAttributes() do
        model:SetAttribute(v67, nil)
    end

    for _, descendant in model:GetDescendants() do
        if descendant.Parent then
            local v70
            v70 = false

            for _, v72 in v51 do
                if descendant:IsA(v72) then
                    v70 = true
                    break
                end
            end

            if v70
                or descendant:IsA("Model") and descendant.Parent == model
                or descendant:IsA("Accessory") and not v6[descendant.AccessoryType]
            then
                descendant:Destroy()
            end
        end
    end

    model:ScaleTo(hands.ARM_SCALE * model:GetScale())

    for _, descendant in model:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false
            descendant.Massless = true
            descendant.Anchored = descendant == humanoidRootPart
            descendant.LocalTransparencyModifier = 0
            local v75 = descendant.Parent == model
            local startIndex = string.find(descendant.Name, "Arm") or string.find(descendant.Name, "Hand")

            if v75 and not startIndex then
                descendant.Transparency = 1
            end
        end
    end

    for _, descendant in model:GetDescendants() do
        if not descendant:IsA("JointInstance") and not descendant:IsA("Constraint") then
            continue
        end

        if descendant.Parent then
            if descendant.Parent.Parent ~= model then
                continue
            end

            local parent = descendant.Parent

            if parent:IsA("BasePart") and parent ~= humanoidRootPart then
                descendant:Destroy()
            end
        end
    end

    for _, child in model:GetChildren() do
        if child:IsA("BasePart") then
            if child == humanoidRootPart then
                continue
            end

            local startIndex = string.find(child.Name, "Arm") or string.find(child.Name, "Hand")
            if startIndex then
                continue
            end

            local weld = Instance.new("Weld")
            weld.Part0 = humanoidRootPart
            weld.Part1 = child
            weld.C0 = humanoidRootPart.CFrame:ToObjectSpace(child.CFrame)
            weld.Parent = child
        end
    end

    local band = bandOf(model:FindFirstChild("LeftLowerArm"))
    local left = sideOf(model, humanoidRootPart, "Left")
    local right = sideOf(model, humanoidRootPart, "Right")
    local upperTorso = model:FindFirstChild("UpperTorso")

    if not left or not right or not band then
        model:Destroy()
        return nil
    end

    local rightShoulderRigAttachment = upperTorso:FindFirstChild("RightShoulderRigAttachment")
    local v89 = if rightShoulderRigAttachment and rightShoulderRigAttachment:IsA("Attachment") then humanoidRootPart.CFrame:PointToObjectSpace(rightShoulderRigAttachment.WorldPosition) else Vector3.new(upperTorso.Size.X / 2, upperTorso.Size.Y / 2, 0)
    model.Name = "OwnArms"

    return {grown = 1, model = model, root = humanoidRootPart, Left = left, Right = right, shoulders = Vector3.new(0, v89.Y, v89.Z), band = band, bands = {}, size = model:GetScale(), scale = hands.ARM_SCALE}
end

local function forget(key)
    --[[
      name: forget
      line: 257
      upvalues:
        v17 (copy, index: 1)
    ]]
    if const v92 = v17[key] then
        for _, connection in v92.connections do
            connection:Disconnect()
        end

        if v92.current then
            v92.current.model:Destroy()
        end

        v17[key] = nil
    end
end

local function watch(a96)
    --[[
      name: watch
      line: 270
      upvalues:
        v17 (copy, index: 1)
    ]]
    local v97 = {current = nil, changedAt = os.clock(), connections = {}}
    v17[a96] = v97

    local function changed(a99)
        --[[
          name: changed
          line: 273
          upvalues:
            v97 (copy, index: 1)
        ]]
        if a99:IsA("BasePart")
            or a99:IsA("Clothing")
            or a99:IsA("BodyColors")
            or a99:IsA("SurfaceAppearance")
            or a99:IsA("Accessory")
        then
            v97.changedAt = os.clock()
        end
    end

    table.insert(v97.connections, a96.DescendantAdded:Connect(changed))
    table.insert(v97.connections, a96.DescendantRemoving:Connect(changed))

    table.insert(
        v97.connections,
        a96.AncestryChanged:Connect(
            function()
                --[[
                  line: 280
                  upvalues:
                    a96 (copy, index: 1)
                    v17 (copy, index: 2)
                ]]
                if not a96:IsDescendantOf(game) then
                    if const v100 = v17[a96] then
                        for _, connection in v100.connections do
                            connection:Disconnect()
                        end

                        if v100.current then
                            v100.current.model:Destroy()
                        end

                        v17[a96] = nil
                    end
                end
            end
        )
    )

    return v97
end

function v4.start()
    --[[
      name: start
      line: 288
      upvalues:
        localPlayer (copy, index: 1)
        v17 (copy, index: 2)
    ]]
    localPlayer.CharacterAdded:Connect(
        function(character: Model)
            --[[
              line: 289
              upvalues:
                v17 (copy, index: 1)
            ]]
            for v104 in v17 do
                if v104 ~= character then
                    if v104:IsDescendantOf(game) then
                        continue
                    end

                    local v105 = v17[v104]
                    if not v105 then
                        continue
                    end

                    for _, connection in v105.connections do
                        connection:Disconnect()
                    end

                    if v105.current then
                        v105.current.model:Destroy()
                    end

                    v17[v104] = nil
                end
            end
        end
    )
end

function v4.of(a108)
    --[[
      name: of
      line: 300
      upvalues:
        localPlayer (copy, index: 1)
        v17 (copy, index: 2)
        watch (copy, index: 3)
        build (copy, index: 4)
    ]]
    local v109 = a108 or localPlayer.Character

    if not v109 or not v109.Parent then
        return nil
    end

    local v110 = v17[v109] or watch(v109)
    local changedAt = v110.changedAt

    if changedAt and 0.5 <= os.clock() - changedAt then
        if const current = build(v109) then
            if v110.current then
                v110.current.model:Destroy()
            end

            v110.current = current
            v110.changedAt = nil
        else
            v110.changedAt = os.clock()
        end
    end

    return v110.current
end

function v4.hideAll()
    --[[
      name: hideAll
      line: 322
      upvalues:
        v17 (copy, index: 1)
    ]]
    for _, v114 in v17 do
        if v114.current then
            v114.current.model.Parent = nil
        end
    end
end

local function vec(a116, a117)
    --[[
      name: vec
      line: 330
    ]]
    return (Vector3.new(a116[1] * a117, a116[2], a116[3]))
end

local function along(a119, a120, a121, a122)
    --[[
      name: along
      line: 335
    ]]
    local unit = (a120 - a121).Unit
    local v124 = CFrame.fromMatrix(Vector3.new(0, 0, 0), a122, unit) * a119.line

    return v124 + (a120 - (v124 * a119.from))
end

local function place(a126, key: string, a128, cframe: CFrame, a130, a131, a132)
    --[[
      name: place
      line: 341
      upvalues:
        Arm (copy, index: 1)
        hands (copy, index: 2)
    ]]
    local v133
    local v134
    local v135 = a126[key]
    local v136 = key ~= "Left" and 1 or -1
    local v137 = a128 * v135.hand.from
    local solve = Arm.solve
    local v139 = a131 or hands.SHOULDER
    local vector3 = Vector3.new(v139[1] * v136, v139[2], v139[3])
    local upperLength = v135.upperLength
    local lowerLength = v135.lowerLength

    if a132 then
        v133 = a132
    else
        v133 = hands.ELBOW
    end

    local v143, v144 = solve(vector3, v137, upperLength, lowerLength, (Vector3.new(v133[1] * v136, v133[2], v133[3])))
    local v145 = v143
    local v146 = v144
    local unit = (v146 - v145):Cross(v137 - v146).Unit

    if a130 then
        v146 = a130.elbow
        v134 = -a130.over
        local shoulderHeld = hands.SHOULDER_HELD
        v145 = v146 + (Vector3.new(shoulderHeld[1] * v136, shoulderHeld[2], shoulderHeld[3]) - v146).Unit * v135.upperLength
        unit = (v146 - v145):Cross(v137 - v146).Unit
    else
        v134 = unit
    end

    local weld = v135.upper.weld
    local upper = v135.upper
    local unit2 = (v145 - v146).Unit
    local v152 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit, unit2) * upper.line
    weld.C0 = cframe * (v152 + (v145 - (v152 * upper.from)))
    local weld2 = v135.lower.weld
    local lower = v135.lower
    local unit3 = (v146 - v137).Unit
    local v156 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v134, unit3) * lower.line
    weld2.C0 = cframe * (v156 + (v146 - (v156 * lower.from)))
    v135.hand.weld.C0 = cframe * a128
end

function v4.holding(a157, key, a159, a160)
    --[[
      name: holding
      line: 374
      upvalues:
        cframe (copy, index: 1)
        v9 (copy, index: 2)
        v11 (copy, index: 3)
    ]]
    local v161

    if key ~= "Right" then
        v161 = if a160 then v9 else v11
    else
        v161 = cframe
    end

    return a159 * v161 * CFrame.new(-a157[key].grip)
end

function v4.supporting(a162, a163)
    --[[
      name: supporting
      line: 380
      upvalues:
        v15 (copy, index: 1)
    ]]
    return a163 * v15 * CFrame.new(-a162.Left.grip)
end

function v4.fist(a164, key, a166, a167, a168: number)
    --[[
      name: fist
      line: 385
      upvalues:
        cframe (copy, index: 1)
    ]]
    local cframeAngles = CFrame.Angles
    local v170 = if key == "Left" then -a167 else a167

    return (a166 * (cframeAngles(0, math.rad(v170), 0) * CFrame.Angles(math.rad(a168), 0, 0))) * cframe * CFrame.new(-a164[key].grip)
end

function v4.forearm(a171, elbow, a173, over, a175)
    --[[
      name: forearm
      line: 392
    ]]
    local left = a171.Left
    local v177 = elbow + a173 * left.lowerLength
    local v178 = CFrame.fromMatrix(Vector3.new(0, 0, 0), -over, -a173) * CFrame.Angles(0, 0, (math.rad(-a175)))

    return {hand = v178 + (v177 - (v178 * left.hand.from)), elbow = elbow, over = over}
end

function v4.half(a179)
    --[[
      name: half
      line: 400
    ]]
    return a179.band.Size.X / 2
end

local function newBand(a181)
    --[[
      name: newBand
      line: 404
    ]]
    local v182 = a181.band:Clone()
    local weld = Instance.new("Weld")
    weld.Part0 = a181.root
    weld.Part1 = v182
    weld.Parent = v182
    v182.Parent = a181.model

    return v182
end

function v4.wrap(a184, a185, a186)
    --[[
      name: wrap
      line: 414
    ]]
    local lower = a184.Left.lower
    local weld = lower.weld

    for bandKey, v190 in a185 do
        local v191

        if const band = a184.bands[bandKey] then
            v191 = band
        else
            v191 = a184.band:Clone()
            local weld3 = Instance.new("Weld")
            weld3.Part0 = a184.root
            weld3.Part1 = v191
            weld3.Parent = v191
            v191.Parent = a184.model
        end

        a184.bands[bandKey] = v191
        v191.LocalTransparencyModifier = 0
        v191.Size = Vector3.new(a184.band.Size.X * a186, v190.wide, a184.band.Size.Z * a186)
        local weld2 = v191:FindFirstChildOfClass("Weld")
        local v195 = lower.from + (lower.to - lower.from).Unit * v190.at
        weld2.C0 = weld.C0 * CFrame.new(v195) * CFrame.Angles(0, 0, (math.rad(v190.tilt)))
    end

    for bandKey = #a185 + 1, #a184.bands do
        a184.bands[bandKey].LocalTransparencyModifier = 1
    end
end

function v4.resize(a197, scale)
    --[[
      name: resize
      line: 436
    ]]
    if math.abs(a197.scale - scale) < 1e-04 then
        return
    end

    local v199 = scale / a197.scale
    a197.scale = scale

    for _, v201 in {a197.Left, a197.Right} do
        for _, v203 in {v201.upper, v201.lower, v201.hand} do
            v203.from *= v199
            v203.to *= v199
        end

        v201.grip *= v199
        v201.upperLength *= v199
        v201.lowerLength *= v199
    end

    a197.shoulders *= v199
    local band = a197.band
    band.Size *= v199
    a197.size *= v199
    a197.grown = -1
end

function v4.draw(a205, a206, a207, a208, a209, a210, a211, a212, a213)
    --[[
      name: draw
      line: 462
      upvalues:
        hands (copy, index: 1)
        place (copy, index: 2)
    ]]
    local grown = a211 or 1

    if a205.grown ~= grown then
        a205.grown = grown
        a205.model:ScaleTo(a205.size * grown)
    end

    local shoulder = hands.SHOULDER
    local v216 = Vector3.new(shoulder[1] * 0, shoulder[2], shoulder[3]) - a205.shoulders
    a205.root.CFrame = a206 * CFrame.new(v216 * grown)
    local cframe = CFrame.new(-v216)
    place(a205, "Right", a207, cframe, nil, a210, a213)
    place(a205, "Left", a208, cframe, a209, a212)

    if grown ~= 1 then
        for _, v219 in {a205.Right, a205.Left} do
            for _, v221 in {v219.upper, v219.lower, v219.hand} do
                local c0 = v221.weld.C0
                v221.weld.C0 = c0.Rotation + (c0.Position * grown)
            end
        end
    end
end

return v4