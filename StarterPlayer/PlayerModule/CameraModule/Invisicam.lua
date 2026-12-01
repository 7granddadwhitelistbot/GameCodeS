local players = game:GetService("Players")
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local v3 = CommonUtils.get("FlagUtil")
local userFlag = v3.getUserFlag("UserPlayerModuleEngineAPI")
local v5 = {LIMBS = 2, MOVEMENT = 3, CORNERS = 4, CIRCLE1 = 5, CIRCLE2 = 6, LIMBMOVE = 7, SMART_CIRCLE = 8, CHAR_OUTLINE = 9}
local v6 = {Head = true, ["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true, LeftLowerArm = true, RightLowerArm = true, LeftUpperLeg = true, RightUpperLeg = true}
local v7 = {Vector3.new(1, 1, -1), Vector3.new(1, -1, -1), Vector3.new(-1, -1, -1), Vector3.new(-1, 1, -1)}
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude

local raycastParams2 = RaycastParams.new()
raycastParams2.FilterType = Enum.RaycastFilterType.Include

local function AssertTypes(mode, ...)
    --[[
      name: AssertTypes
      line: 74
    ]]
    local v12 = {}
    local v13 = ""

    for _, v15 in pairs({...}) do
        v12[v15] = true
        local v16 = v13 ~= "" and " or " or ""
        v13 ..= v16 .. v15
    end

    local valueType = type(mode)
    assert(v12[valueType], v13 .. " type expected, got: " .. valueType)
end

local function Det3x3(a19, a20, a21, a22, a23, a24, a25, a26, a27)
    --[[
      name: Det3x3
      line: 86
    ]]
    return (a19 * (a23 * a27 - (a24 * a26))) - (a20 * (a22 * a27 - (a24 * a25))) + (a21 * (a22 * a26 - (a23 * a25)))
end

local function RayIntersection(a29, unit, a31, a32)
    --[[
      name: RayIntersection
      line: 104
    ]]
    local v33 = unit:Cross(a32)
    local v34 = a31.X - a29.X
    local v35 = a31.Y - a29.Y
    local v36 = a31.Z - a29.Z
    local x = unit.X
    local v38 = -a32.X
    local x2 = v33.X
    local y = unit.Y
    local v41 = -a32.Y
    local y2 = v33.Y
    local z = unit.Z
    local v44 = -a32.Z
    local z2 = v33.Z
    local v46 = (x * (v41 * z2 - (y2 * v44))) - (v38 * (y * z2 - (y2 * z))) + x2 * (y * v44 - (v41 * z))

    if v46 == 0 then
        return Vector3.new(0, 0, 0)
    end

    local v47 = -a32.X
    local x3 = v33.X
    local v49 = -a32.Y
    local y3 = v33.Y
    local v51 = -a32.Z
    local z3 = v33.Z
    local v53 = ((v34 * (v49 * z3 - (y3 * v51))) - (v47 * (v35 * z3 - (y3 * v36))) + (x3 * (v35 * v51 - (v49 * v36)))) / v46
    local x4 = unit.X
    local x5 = v33.X
    local y4 = unit.Y
    local y5 = v33.Y
    local z4 = unit.Z
    local z5 = v33.Z
    local v60 = ((x4 * (v35 * z5 - (y5 * v36))) - (v34 * (y4 * z5 - (y5 * z4))) + (x5 * (y4 * v36 - (v35 * z4)))) / v46
    local v61 = a29 + v53 * unit
    local v62 = a31 + v60 * a32
    local v63 = v61 + (v62 - v61) * 0.5

    if (v62 - v61).Magnitude < 0.25 then
        return v63
    end

    return Vector3.new(0, 0, 0)
end

local BaseOcclusion = require(script.Parent:WaitForChild("BaseOcclusion"))
local v65 = setmetatable({}, BaseOcclusion)
v65.__index = v65

function v65.new()
    --[[
      name: new
      line: 136
      upvalues:
        BaseOcclusion (copy, index: 1)
        v65 (copy, index: 2)
        v5 (copy, index: 3)
    ]]
    local v66 = setmetatable(BaseOcclusion.new(), v65)
    v66.char = nil
    v66.humanoidRootPart = nil
    v66.torsoPart = nil
    v66.headPart = nil
    v66.childAddedConn = nil
    v66.childRemovedConn = nil
    v66.behaviors = {}
    v66.behaviors[v5.LIMBS] = v66.LimbBehavior
    v66.behaviors[v5.MOVEMENT] = v66.MoveBehavior
    v66.behaviors[v5.CORNERS] = v66.CornerBehavior
    v66.behaviors[v5.CIRCLE1] = v66.CircleBehavior
    v66.behaviors[v5.CIRCLE2] = v66.CircleBehavior
    v66.behaviors[v5.LIMBMOVE] = v66.LimbMoveBehavior
    v66.behaviors[v5.SMART_CIRCLE] = v66.SmartCircleBehavior
    v66.behaviors[v5.CHAR_OUTLINE] = v66.CharacterOutlineBehavior
    v66.mode = v5.SMART_CIRCLE
    v66.behaviorFunction = v66.SmartCircleBehavior
    v66.savedHits = {}
    v66.trackedLimbs = {}
    v66.camera = game.Workspace.CurrentCamera
    v66.enabled = false

    return v66
end

function v65.Enable(a67, enabled)
    --[[
      name: Enable
      line: 169
    ]]
    a67.enabled = enabled

    if not enabled then
        a67:Cleanup()
    end
end

function v65.GetOcclusionMode(a69)
    --[[
      name: GetOcclusionMode
      line: 177
    ]]
    return Enum.DevCameraOcclusionMode.Invisicam
end

function v65.LimbBehavior(a70, a71)
    --[[
      name: LimbBehavior
      line: 183
    ]]
    for key, _ in pairs(a70.trackedLimbs) do
        a71[#a71 + 1] = key.Position
    end
end

function v65.MoveBehavior(a74, a75)
    --[[
      name: MoveBehavior
      line: 189
    ]]
    for index = 1, 3 do
        local position = a74.humanoidRootPart.Position
        local velocity = a74.humanoidRootPart.Velocity
        local v79 = Vector3.new(velocity.X, 0, velocity.Z).Magnitude / 2
        local v80 = (index - 1) * a74.humanoidRootPart.CFrame.lookVector * v79
        a75[#a75 + 1] = position + v80
    end
end

function v65.CornerBehavior(a81, a82)
    --[[
      name: CornerBehavior
      line: 198
      upvalues:
        v7 (copy, index: 1)
    ]]
    local cFrame = a81.humanoidRootPart.CFrame
    local position = cFrame.Position
    local v85 = cFrame - position
    local v86 = a81.char:GetExtentsSize() / 2
    a82[#a82 + 1] = position

    for index = 1, #v7 do
        a82[#a82 + 1] = position + (v85 * (v86 * v7[index]))
    end
end

function v65.CircleBehavior(a88, a89)
    --[[
      name: CircleBehavior
      line: 209
      upvalues:
        v5 (copy, index: 1)
    ]]
    local v90

    if a88.mode ~= v5.CIRCLE1 then
        local coordinateFrame = a88.camera.CoordinateFrame
        v90 = coordinateFrame - coordinateFrame.Position + a88.humanoidRootPart.Position
    else
        v90 = a88.humanoidRootPart.CFrame
    end

    a89[#a89 + 1] = v90.Position

    for index = 0, 9 do
        local v93 = 0.6283185307179586 * index
        local vector3 = Vector3.new(math.cos(v93), math.sin(v93), 0) * 3
        a89[#a89 + 1] = v90 * vector3
    end
end

function v65.LimbMoveBehavior(a95, a96)
    --[[
      name: LimbMoveBehavior
      line: 225
    ]]
    a95:LimbBehavior(a96)
    a95:MoveBehavior(a96)
end

function v65.CharacterOutlineBehavior(a97, a98)
    --[[
      name: CharacterOutlineBehavior
      line: 230
      upvalues:
        raycastParams2 (copy, index: 1)
    ]]
    local unit = a97.torsoPart.CFrame.upVector.unit
    local unit2 = a97.torsoPart.CFrame.rightVector.unit
    a98[#a98 + 1] = a97.torsoPart.CFrame.Position
    a98[#a98 + 1] = a97.torsoPart.CFrame.Position + unit
    a98[#a98 + 1] = a97.torsoPart.CFrame.Position - unit
    a98[#a98 + 1] = a97.torsoPart.CFrame.Position + unit2
    a98[#a98 + 1] = a97.torsoPart.CFrame.Position - unit2

    if a97.headPart then
        a98[#a98 + 1] = a97.headPart.CFrame.Position
    end

    local cframe = CFrame.new(Vector3.new(0, 0, 0), (Vector3.new(a97.camera.CoordinateFrame.lookVector.X, 0, a97.camera.CoordinateFrame.lookVector.Z)))
    local position = a97.torsoPart and a97.torsoPart.Position or a97.humanoidRootPart.Position
    local filterDescendantsInstances = {a97.torsoPart}

    if a97.headPart then
        filterDescendantsInstances[#filterDescendantsInstances + 1] = a97.headPart
    end

    for index = 1, 24 do
        local v105 = math.tau * index / 24
        local vector3 = cframe * (Vector3.new(math.cos(v105), math.sin(v105), 0) * 3)
        local vector32 = Vector3.new(vector3.X, math.max(vector3.Y, -2.25), vector3.Z)
        raycastParams2.FilterDescendantsInstances = filterDescendantsInstances

        if const raycastResult = game.Workspace:Raycast(position + vector32, -3 * vector32, raycastParams2) then
            local position2 = raycastResult.Position
            a98[#a98 + 1] = position2 + (0.2 * (position - position2).unit)
        end
    end
end

function v65.SmartCircleBehavior(a110, a111)
    --[[
      name: SmartCircleBehavior
      line: 273
      upvalues:
        raycastParams (copy, index: 1)
        RayIntersection (copy, index: 2)
    ]]
    local unit = a110.torsoPart.CFrame.upVector.unit
    local unit2 = a110.torsoPart.CFrame.rightVector.unit
    a111[#a111 + 1] = a110.torsoPart.CFrame.Position
    a111[#a111 + 1] = a110.torsoPart.CFrame.Position + unit
    a111[#a111 + 1] = a110.torsoPart.CFrame.Position - unit
    a111[#a111 + 1] = a110.torsoPart.CFrame.Position + unit2
    a111[#a111 + 1] = a110.torsoPart.CFrame.Position - unit2

    if a110.headPart then
        a111[#a111 + 1] = a110.headPart.CFrame.Position
    end

    local v114 = a110.camera.CFrame - a110.camera.CFrame.Position
    local position = a110.torsoPart and a110.torsoPart.Position or a110.humanoidRootPart.Position
    local origin = Vector3.new(0, 0.5, 0) + position
    local v117

    for index = 1, 24 do
        local v119 = 0.2617993877991494 * index - 1.5707963267948966
        local v120 = origin + v114 * (Vector3.new(math.cos(v119), math.sin(v119), 0) * 2.5)
        local v121 = v120 - a110.camera.CFrame.Position
        raycastParams.FilterDescendantsInstances = {a110.char}

        if const raycastResult = game.Workspace:Raycast(origin, v120 - origin, raycastParams) then
            local position2 = raycastResult.Position
            local normal = raycastResult.Normal
            v117 = position2 + 0.1 * normal.unit
            local v125 = v117 - origin
            local unit3 = v125:Cross(v121).unit
            local unit4 = unit3:Cross(normal).unit
            local unit5 = (v117 - a110.camera.CFrame.Position).unit

            if v125.unit:Dot(-unit4) < v125.unit:Dot(unit5) then
                local v129 = RayIntersection(v117, unit4, v120, v121)

                if not (0 < v129.Magnitude) then
                    v120 = v117
                else
                    v120 = if const raycastResult2 = game.Workspace:Raycast(v117, v129 - v117, raycastParams) then raycastResult2.Position + (0.1 * raycastResult2.Normal.Unit) else v129
                end
            else
                v120 = v117
            end

            if const raycastResult3 = game.Workspace:Raycast(origin, v120 - origin, raycastParams) then
                v120 = raycastResult3.Position - (0.1 * (v120 - origin).unit)
            end
        end

        a111[#a111 + 1] = v120
    end
end

function v65.CheckTorsoReference(a132)
    --[[
      name: CheckTorsoReference
      line: 359
    ]]
    if a132.char then
        a132.torsoPart = a132.char:FindFirstChild("Torso")

        if not a132.torsoPart then
            a132.torsoPart = a132.char:FindFirstChild("UpperTorso")

            if not a132.torsoPart then
                a132.torsoPart = a132.char:FindFirstChild("HumanoidRootPart")
            end
        end

        a132.headPart = a132.char:FindFirstChild("Head")
    end
end

function v65.CharacterAdded(a133, char, a135)
    --[[
      name: CharacterAdded
      line: 373
      upvalues:
        players (copy, index: 1)
        v6 (copy, index: 2)
    ]]
    if a135 ~= players.LocalPlayer then
        return
    end

    if a133.childAddedConn then
        a133.childAddedConn:Disconnect()
        a133.childAddedConn = nil
    end

    if a133.childRemovedConn then
        a133.childRemovedConn:Disconnect()
        a133.childRemovedConn = nil
    end

    a133.char = char
    a133.trackedLimbs = {}

    a133.childAddedConn = char.ChildAdded:Connect(
        function(a136)
            --[[
              name: childAdded
              line: 391
              upvalues:
                v6 (copy, index: 1)
                a133 (copy, index: 2)
            ]]
            if a136:IsA("BasePart") then
                if v6[a136.Name] then
                    a133.trackedLimbs[a136] = true
                end

                if a136.Name == "Torso" or a136.Name == "UpperTorso" then
                    a133.torsoPart = a136
                end

                if a136.Name == "Head" then
                    a133.headPart = a136
                end
            end
        end
    )

    a133.childRemovedConn = char.ChildRemoved:Connect(
        function(trackedLimbKey)
            --[[
              name: childRemoved
              line: 407
              upvalues:
                a133 (copy, index: 1)
            ]]
            a133.trackedLimbs[trackedLimbKey] = nil
            a133:CheckTorsoReference()
        end
    )

    for _, child in pairs(a133.char:GetChildren()) do
        if child:IsA("BasePart") then
            if v6[child.Name] then
                a133.trackedLimbs[child] = true
            end

            if child.Name == "Torso" or child.Name == "UpperTorso" then
                a133.torsoPart = child
            end

            if child.Name ~= "Head" then
                continue
            end

            a133.headPart = child
        end
    end
end

function v65.SetMode(mode2, mode)
    --[[
      name: SetMode
      line: 421
      upvalues:
        AssertTypes (copy, index: 1)
        v5 (copy, index: 2)
    ]]
    AssertTypes(mode, "number")

    for _, v143 in pairs(v5) do
        if v143 == mode then
            mode2.mode = mode
            mode2.behaviorFunction = mode2.behaviors[mode2.mode]

            return
        end
    end

    error("Invalid mode number")
end

function v65.GetObscuredParts(a144)
    --[[
      name: GetObscuredParts
      line: 433
    ]]
    return a144.savedHits
end

function v65.Cleanup(a145)
    --[[
      name: Cleanup
      line: 438
    ]]
    for key, localTransparencyModifier in pairs(a145.savedHits) do
        key.LocalTransparencyModifier = localTransparencyModifier
    end
end

function v65.Update(a148, a149, a150, a151, a152)
    --[[
      name: Update
      line: 444
      upvalues:
        userFlag (copy, index: 1)
    ]]
    local engineInterface = a152.engineInterface
    local player = engineInterface.player
    local character = engineInterface.character

    if userFlag and engineInterface.characterChanged and player and character then
        a148:CharacterAdded(character, player)
    end

    if not a148.enabled or not a148.char then
        return a150, a151
    end

    local v156
    a148.camera = game.Workspace.CurrentCamera

    if not a148.humanoidRootPart then
        local humanoid = a148.char:FindFirstChildOfClass("Humanoid")

        if not humanoid or not humanoid.RootPart then
            a148.humanoidRootPart = a148.char:FindFirstChild("HumanoidRootPart")

            if not a148.humanoidRootPart then
                return a150, a151
            end
        else
            a148.humanoidRootPart = humanoid.RootPart
        end

        local v158 = nil

        v158 = a148.humanoidRootPart.AncestryChanged:Connect(
            function(a159, a160)
                --[[
                  line: 477
                  upvalues:
                    a148 (copy, index: 1)
                    v158 (ref,  index: 2)
                ]]
                if a159 == a148.humanoidRootPart and not a160 then
                    a148.humanoidRootPart = nil

                    if v158 and v158.Connected then
                        v158:Disconnect()
                        v158 = nil
                    end
                end
            end
        )
    end

    if not a148.torsoPart then
        a148:CheckTorsoReference()

        if not a148.torsoPart then
            return a150, a151
        end
    end

    local v161 = {}
    a148.behaviorFunction(a148, v161)
    local v162 = {}
    local v163 = {a148.char}

    local function add(savedHitKey)
        --[[
          name: add
          line: 503
          upvalues:
            v162 (copy, index: 1)
            a148 (copy, index: 2)
        ]]
        v162[savedHitKey] = true

        if not a148.savedHits[savedHitKey] then
            a148.savedHits[savedHitKey] = savedHitKey.LocalTransparencyModifier
        end
    end

    local v166 = 0
    local v167 = {}
    local v168 = 0.75
    local v169 = 0.75
    local v170 = a148.headPart and a148.headPart.CFrame.Position or v161[1]
    local v171 = a148.torsoPart and a148.torsoPart.CFrame.Position or v161[2]
    local partsObscuringTarget = a148.camera:GetPartsObscuringTarget({v170, v171}, v163)
    v156 = v166

    for index = 1, #partsObscuringTarget do
        local v174 = partsObscuringTarget[index]
        v156 += 1
        v167[v174] = true

        for _, child in pairs(v174:GetChildren()) do
            if child:IsA("Decal") or child:IsA("Texture") then
                v156 += 1
                break
            end
        end
    end

    if 0 < v156 then
        v168 = math.pow((0.375 / v156) + 0.375, 1 / v156)
        v169 = math.pow((0.25 / v156) + 0.25, 1 / v156)
    end

    local partsObscuringTarget2 = a148.camera:GetPartsObscuringTarget(v161, v163)
    local v178 = {}

    for index = 1, #partsObscuringTarget2 do
        local savedHitKey = partsObscuringTarget2[index]
        v178[savedHitKey] = v167[savedHitKey] and v168 or v169

        if savedHitKey.Transparency < v178[savedHitKey] then
            v162[savedHitKey] = true

            if not a148.savedHits[savedHitKey] then
                a148.savedHits[savedHitKey] = savedHitKey.LocalTransparencyModifier
            end
        end

        for _, savedHitKey2 in pairs(savedHitKey:GetChildren()) do
            if not savedHitKey2:IsA("Decal") and not savedHitKey2:IsA("Texture") then
                continue
            end

            if savedHitKey2.Transparency < v178[savedHitKey] then
                v178[savedHitKey2] = v178[savedHitKey]
                v162[savedHitKey2] = true

                if a148.savedHits[savedHitKey2] then
                    continue
                end

                a148.savedHits[savedHitKey2] = savedHitKey2.LocalTransparencyModifier
            end
        end
    end

    for savedHitKey, localTransparencyModifier in pairs(a148.savedHits) do
        if v162[savedHitKey] then
            savedHitKey.LocalTransparencyModifier = savedHitKey.Transparency < 1
                and (v178[savedHitKey] - savedHitKey.Transparency) / (1 - savedHitKey.Transparency)
                or 0
        else
            savedHitKey.LocalTransparencyModifier = localTransparencyModifier
            a148.savedHits[savedHitKey] = nil
        end
    end

    return a150, a151
end

return v65