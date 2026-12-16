local workspace = game:GetService("Workspace")
local v2 = {}
local v3 = 1
local v4 = {yaw = 0, pitch = -0.13962634015954636, fov = 70, pivotY = 0, aimW = 0, aimFovW = 0, punch = 0, deadAt = nil, orbit = 0, duration = 10, seg = 1, arm = 1, offset = Vector3.new(2.9000000953674316, 0, 10.5), action = 0, actionWant = 0, aimed = false, fpW = 0, firstPerson = false, segments = {}}
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Include
params.IgnoreWater = true

local function yawOf(a7)
    --[[
      name: yawOf
      line: 105
    ]]
    local lookVector = a7.LookVector
    return (math.atan2(-lookVector.X, -lookVector.Z))
end

local function wrap(a10)
    --[[
      name: wrap
      line: 110
    ]]
    return ((a10 + math.pi) % math.tau) - math.pi
end

local function ease(a12: number)
    --[[
      name: ease
      line: 114
    ]]
    return 1 - ((function(...) return (...) ^ 3 end)(((1 - math.clamp(a12, 0, 1)))))
end

local function yawPitchOf(a14)
    --[[
      name: yawPitchOf
      line: 119
    ]]
    local unit = a14.Unit
    return math.atan2(-unit.X, -unit.Z), (math.asin((math.clamp(unit.Y, -1, 1))))
end

function v2.SetWorld(world)
    --[[
      name: SetWorld
      line: 125
      upvalues:
        params (copy, index: 1)
    ]]
    params.FilterDescendantsInstances = world
end

function v2.SetSegments(segments)
    --[[
      name: SetSegments
      line: 130
      upvalues:
        v4 (copy, index: 1)
    ]]
    table.sort(
        segments,
        function(left, right)
            --[[
              line: 131
            ]]
            return left.t0 < right.t0
        end
    )
    v4.segments = segments
    v4.seg = 1
end

function v2.SetShoulderSide(shoulderSide)
    --[[
      name: SetShoulderSide
      line: 138
      upvalues:
        v3 (ref, index: 1)
    ]]
    v3 = not (shoulderSide < 0) and 1 or -1
end

function v2.Begin(a21, duration)
    --[[
      name: Begin
      line: 142
      upvalues:
        v4 (copy, index: 1)
    ]]
    local lookVector = a21.LookVector
    v4.yaw = math.atan2(-lookVector.X, -lookVector.Z)
    v4.pitch = -0.13962634015954636
    v4.fov = 70
    v4.pivotY = a21.Position.Y + 3.1
    v4.aimW = 0
    v4.aimFovW = 0
    v4.punch = 0
    v4.deadAt = nil
    v4.orbit = 0
    v4.duration = duration
    v4.seg = 1
    v4.arm = 1
    v4.offset = Vector3.new(2.9000000953674316, 0, 10.5)
    v4.action = 0
    v4.actionWant = 0
    v4.aimed = false
    v4.fpW = 0
    v4.firstPerson = false
end

function v2.InFirstPerson()
    --[[
      name: InFirstPerson
      line: 164
      upvalues:
        v4 (copy, index: 1)
    ]]
    return v4.firstPerson
end

function v2.SetAction(action: number)
    --[[
      name: SetAction
      line: 169
      upvalues:
        v4 (copy, index: 1)
    ]]
    v4.actionWant = math.clamp(action, 0, 1)
end

function v2.SetAimed(aimed)
    --[[
      name: SetAimed
      line: 174
      upvalues:
        v4 (copy, index: 1)
    ]]
    v4.aimed = aimed
end

function v2.OnKill()
    --[[
      name: OnKill
      line: 178
      upvalues:
        v4 (copy, index: 1)
    ]]
    v4.punch = 1
end

function v2.OnShot(a26, a27)
    --[[
      name: OnShot
      line: 183
    ]]
end

local function aimAt(deadAt)
    --[[
      name: aimAt
      line: 186
      upvalues:
        v4 (copy, index: 1)
    ]]
    local segment
    local segments = v4.segments

    while v4.seg <= #segments and segments[v4.seg].t1 < deadAt do
        v4.seg += 1
    end

    local v32 = 0
    segment = nil

    for segmentKey = math.max(1, v4.seg - 1), math.min(#segments, v4.seg + 1) do
        local v34
        local segment2 = segments[segmentKey]
        local v36 = 0

        if segment2.t0 <= deadAt then
            if deadAt <= segment2.t1 then
                local v37 = (deadAt - segment2.t0) / 0.28
                local v38 = (segment2.t1 - deadAt) / 0.4
                local v39 = not (deadAt <= segment2.shot) and 0 or 1
                v34 = math.clamp(math.min(1, v37, v38 + v39), 0, 1)
            else
                v34 = v36
            end
        else
            v34 = v36
        end

        if v32 < v34 then
            v32, segment = v34, segment2
        end
    end

    if segment then
        return v32, segment.point
    end

    return v32, nil
end

local function candidate(a41, x: number, z: number)
    --[[
      name: candidate
      line: 207
    ]]
    if a41 == 1 then
        return (Vector3.new(x, 0, z))
    end

    if a41 == 2 then
        return (Vector3.new(-x, 0, z))
    end

    if a41 == 3 then
        return (Vector3.new(x * 0.7, -1.6, z * 0.8))
    end

    return (Vector3.new(x * 0.7, 2.2, z * 0.85))
end

local function freeLength(position: Vector3, direction: Vector3)
    --[[
      name: freeLength
      line: 219
      upvalues:
        workspace (copy, index: 1)
        params (copy, index: 2)
    ]]
    local magnitude = direction.Magnitude

    return if magnitude < 0.001 then 0 elseif const raycastResult = workspace:Spherecast(position, 0.6, direction, params) then raycastResult.Distance else magnitude
end

function v2.Update(a49, a50, deadAt, a52, a53, a54)
    --[[
      name: Update
      line: 229
      upvalues:
        v4 (copy, index: 1)
        workspace (copy, index: 2)
        params (copy, index: 3)
        aimAt (copy, index: 4)
        v3 (ref,  index: 5)
    ]]
    local v55
    local aimW, v57
    local v58
    local v59
    local v60
    local v61 = if a52 then a52.Position else nil

    if v61 and a53 then
        v4.deadAt = nil
        local v62 = v61.Y + 3.1
        local position = v61 + Vector3.new(0, 1.5, 0)

        if const raycastResult = workspace:Spherecast(position, 0.4, Vector3.new(0, 1.600000023841858, 0), params) then
            v62 = position.Y + math.max(0, raycastResult.Distance - 0.4)
        end

        v4.pivotY += ((v62 - v4.pivotY) * (1 - math.exp(a50 * -10)))
    elseif v61 and not v4.deadAt then
        v4.deadAt = deadAt
    end

    local v65 = if v61 then Vector3.new(v61.X, v4.pivotY, v61.Z) else a49.CFrame.Position

    if v4.deadAt and v61 then
        v65 = v61 + Vector3.new(0, 1.2000000476837158, 0)
    end

    local v66 = a54 ~= nil and a54.valid and a53

    if a52 and a53 then
        local lookVector = a52.LookVector
        v55 = math.atan2(-lookVector.X, -lookVector.Z)
    else
        v55 = v4.yaw
    end

    aimW, v57 = aimAt(deadAt)

    if v66 then
        aimW = 0
        v57 = nil
    end

    v4.aimW = aimW
    local v68 = v55
    local v69 = -0.13962634015954636
    local v70 = v4
    local aimFovW = v70.aimFovW
    local v72 = v4.aimed and a53 and 1 or 0
    v70.aimFovW = aimFovW + ((v72 - v4.aimFovW) * (1 - math.exp(a50 * -8)))
    v4.action += ((v4.actionWant - v4.action) * (1 - math.exp(a50 * -3)))

    if v4.deadAt then
        v58 = 0
    else
        v58 = v4.action * (1 - aimW)
    end

    local x = v3 * ((v4.aimFovW * -0.10000000000000009) + 2.9 + (v58 * 0.8))
    local v74 = v4.aimFovW * -2.5 + 10.5

    if v57 and 0 < aimW then
        local v75 = v4.yaw
        local v76 = v4.pitch

        for _ = 1, 2 do
            local unit = (v57 - (v65 + CFrame.fromEulerAnglesYXZ(v76, v75, 0):VectorToWorldSpace(v4.offset))).Unit
            v75 = math.atan2(-unit.X, -unit.Z)
            v76 = math.asin((math.clamp(unit.Y, -1, 1)))
        end

        v68 = v55 + ((((v75 - v55) + math.pi) % math.tau) - math.pi) * aimW
        v69 = (v76 - -0.13962634015954636) * aimW + -0.13962634015954636
    end

    if v4.deadAt then
        v4.yaw += (a50 * 0.35)
        v68 = v4.yaw
        v69 = -0.4188790204786391
    end

    if v66 then
        v4.yaw, v4.pitch = a54.yaw, math.clamp(a54.pitch, -1.3962634015954636, 1.361356816555577)
    else
        local v79
        local v80 = not (0 < aimW) and 9 or 16
        v4.yaw += (((((v68 - v4.yaw) + math.pi) % math.tau) - math.pi) * (1 - math.exp(-v80 * a50)))
        local v81 = v4
        local pitch = v81.pitch
        local v83 = v69 - v4.pitch

        if not (0 < aimW) then
            v79 = 6
        else
            v79 = 14
        end

        v81.pitch = pitch + (v83 * (1 - math.exp(-v79 * a50)))
        v4.pitch = math.clamp(v4.pitch, -1.2217304763960306, 1.0471975511965976)
    end

    local v84 = 1 - (function(...) return (...) ^ 3 end)(((1 - math.clamp(deadAt / 1, 0, 1))))
    local v85 = (17 - v74) * (1 - v84)
    local v86 = (1 - v84) * 4.5
    local v87 = (1 - v84) * 0.5235987755982988
    v4.punch = math.max(0, v4.punch - (a50 * 1.6))

    if not (0.85 < v4.punch) then
        v59 = v4.punch / 0.85
    else
        v59 = (1 - v4.punch) / 0.15
    end

    local fieldOfView = if v66 then a54.fov - v59 * 4 else (v4.aimFovW * -20) + 70 - v59 * 6

    if v4.deadAt then
        v74 += math.min(3, (deadAt - v4.deadAt) * 2)
    end

    local v89 = CFrame.fromEulerAnglesYXZ(v4.pitch - ((1 - v84) * 0.10471975511965978), v4.yaw + v87, 0)
    local values = table.create(4, 0)
    local values2 = table.create(4, Vector3.new(0, 0, 0))

    for valueKey = 1, 4 do
        local vector3
        local z = v74 + v85

        if valueKey == 1 then
            vector3 = Vector3.new(x, 0, z)
        elseif valueKey ~= 2 then
            vector3 = if valueKey == 3 then Vector3.new(x * 0.7, -1.6, z * 0.8) else Vector3.new(x * 0.7, 2.2, z * 0.85)
        else
            vector3 = Vector3.new(-x, 0, z)
        end

        local v95 = vector3 + Vector3.new(0, v86 + (v58 * 0.5), 0)
        values2[valueKey] = v95
        local direction = v89:VectorToWorldSpace(v95)
        local v97 = direction.Magnitude

        if not (v97 < 0.001) then
            if const raycastResult = workspace:Spherecast(v65, 0.6, direction, params) then
                v97 = raycastResult.Distance
            end
        else
            v97 = 0
        end

        values[valueKey] = v97 / v95.Magnitude
    end

    local arm = v4.arm

    if not (0.92 <= values[1]) then
        if values[arm] < 0.92 then
            local arm2 = arm
            local value = values[1]

            if values[arm2] + 0.15 < value then
                arm2 = 1
            end

            local value2 = values[2]

            if values[arm2] + 0.15 < value2 then
                arm2 = 2
            end

            local value3 = values[3]

            if values[arm2] + 0.15 < value3 then
                arm2 = 3
            end

            local value4 = values[4]

            if values[arm2] + 0.15 < value4 then
                arm2 = 4
            end

            arm = arm2
        end
    else
        arm = 1
    end

    v4.arm = arm
    v4.offset = v4.offset:Lerp(values2[arm], 1 - math.exp(a50 * -7))
    local direction = v89:VectorToWorldSpace(v4.offset)
    local magnitude = direction.Magnitude

    if not (magnitude < 0.001) then
        v60 = if const raycastResult = workspace:Spherecast(v65, 0.6, direction, params) then raycastResult.Distance else magnitude
    else
        v60 = 0
    end

    local v108 = math.max(math.min(v60 - 0.2, direction.Magnitude), (math.min(3.2, direction.Magnitude)))
    local v109 = v65 + direction.Unit * v108
    local startValue = CFrame.lookAt(v109, v109 + v89.LookVector)
    local v111 = v66 and a54 and a54.first and a54.eye and 0.7 <= deadAt and 1 or 0

    if v4.fpW < v111 then
        v4.fpW = math.min(v111, v4.fpW + (a50 / 0.2))
    elseif v111 < v4.fpW then
        v4.fpW = math.max(v111, v4.fpW - (a50 / 0.2))
    end

    v4.firstPerson = 0.5 <= v4.fpW

    if 0 < v4.fpW and a54 and a54.eye then
        local targetValue = CFrame.new(a54.eye + Vector3.new(0, a54.bobY, 0)) * CFrame.fromEulerAnglesYXZ(math.clamp(a54.pitch, -1.3962634015954636, 1.361356816555577), a54.yaw, 0) * CFrame.Angles(0, 0, a54.bobRoll)
        local alpha = v4.fpW * v4.fpW * (3 - (v4.fpW * 2))

        if not (1 <= alpha) then
            startValue = startValue:Lerp(targetValue, alpha)
        else
            startValue = targetValue
        end
    end

    a49.CFrame = startValue
    a49.FieldOfView = fieldOfView
end

function v2.Stats()
    --[[
      name: Stats
      line: 354
      upvalues:
        v4 (copy, index: 1)
    ]]
    return {aimW = v4.aimW, arm = v4.arm, offset = v4.offset, pivotY = v4.pivotY, segments = #v4.segments}
end

return v2