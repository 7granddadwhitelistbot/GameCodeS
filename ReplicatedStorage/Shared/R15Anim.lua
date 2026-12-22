local runService = game:GetService("RunService")
local Curves = require(script.Parent:WaitForChild("Curves"))
local v3 = {JOINTS = {"Root", "Waist", "Neck", "RightShoulder", "RightElbow", "RightWrist", "LeftShoulder", "LeftElbow", "LeftWrist", "RightHip", "RightKnee", "RightAnkle", "LeftHip", "LeftKnee", "LeftAnkle"}}
local v4 = {Root = "body", Waist = "body", Neck = "neck", RightShoulder = "arms", RightElbow = "arms", RightWrist = "arms", LeftShoulder = "arms", LeftElbow = "arms", LeftWrist = "arms", RightHip = "hips", RightKnee = "hips", RightAnkle = "hips", LeftHip = "hips", LeftKnee = "hips", LeftAnkle = "hips"}
v3.LEADS = {body = {body = 0, hips = 0.02, arms = 0.05, neck = 0.09}, arms = {arms = 0, body = 0.04, hips = 0.06, neck = 0.08}, strike = {arms = 0, body = 0, neck = 0.03, hips = 0.08}, whip = {body = 0, hips = 0.03, arms = 0.085, neck = 0.13}}
local v5 = {RightElbow = {-0.02, 1.5}, LeftElbow = {0.02, -1.5}, RightWrist = {-0.012, 1}, LeftWrist = {0.012, -1}, RightKnee = {-0.02, -1.5}, LeftKnee = {0.02, 1.5}, RightAnkle = {-0.012, -1}, LeftAnkle = {0.012, 1}}
local v6 = {SETTLE = 0.3, SETTLE_MIN = 3, SETTLE_TAU = 0.07, PLATEAU = 0.6, HIT = 2.4}
local endIndex = #v3.JOINTS
local size = endIndex * 6
local v9 = setmetatable({}, {__mode = "k"})

function v3.compile(key)
    --[[
      name: compile
      line: 73
      upvalues:
        v9 (copy, index: 1)
        size (copy, index: 2)
        v3 (copy, index: 3)
        v4 (copy, index: 4)
        Curves (copy, index: 5)
        v6 (copy, index: 6)
    ]]
    if const v11 = v9[key] then
        return v11
    end

    local v12 = {}
    local v13 = {}
    local v14 = {}

    for v15, key2 in key.keys do
        v12[v15] = key2[1]
        local v17 = key2[2] or {}
        local values = table.create(size, 0)

        for v19, joint in v3.JOINTS do
            if const v21 = v17[joint] then
                for index = 1, 6 do
                    local valueKey = (v19 - 1) * 6 + index
                    local v24 = v21[index] or 0
                    local v25 = not (3 < index) and 1 or 20
                    values[valueKey] = v24 * v25
                end
            end
        end

        v13[v15] = values

        if key2[3] then
            v14[v15] = key2[3]
        end
    end

    local v26 = v3.LEADS[key.lead or "body"] or v3.LEADS.body
    local lag = table.create(size, 0)

    for v28, joint in v3.JOINTS do
        for index = 1, 6 do
            lag[((v28 - 1) * 6) + index] = v26[v4[joint]] or 0
        end
    end

    local v31 = {}
    local prepare = Curves.prepare
    local loop = key.loop == true
    v31.curve = prepare(v12, v13, loop, v6, v14)
    v31.lag = lag
    v31.length = v12[#v12]
    v31.loop = key.loop == true
    v31.hold = key.hold == true
    v9[key] = v31

    return v31
end

local function life(a35, values, life)
    --[[
      name: life
      line: 115
    ]]
    if life <= 0 then
        return
    end

    local v38 = math.sin(((a35 * 2) * math.pi) / 3.4)
    local v39 = math.sin(((a35 * 2) * math.pi) / 5.7)
    local v40 = math.sin((a35 * 0.83) + 1.3)
    local v41 = math.sin((a35 * 0.41) + 0.2)

    local function add(a43, a44, a45)
        --[[
          name: add
          line: 122
          upvalues:
            values (copy, index: 1)
            life (copy, index: 2)
        ]]
        local valueKey = (a43 - 1) * 6 + a44
        local values2 = values
        local value = values2[valueKey]
        local v49 = a45 * life
        local v50 = not (3 < a44) and 1 or 20
        values2[valueKey] = value + (v49 * v50)
    end

    local v51 = v38 * 1.6
    values[7] += ((v51 * life) * 1)
    local v52 = v38 * -1.1
    values[13] += ((v52 * life) * 1)
    local v53 = v38 * 0.025
    values[23] += ((v53 * life) * 20)
    local v54 = v38 * 0.025
    values[41] += ((v54 * life) * 20)
    local v55 = (1 - v38) * -0.02 * 0.5
    values[5] += ((v55 * life) * 20)
    local v56 = v39 * 1.4
    values[3] += ((v56 * life) * 1)
    local v57 = v39 * 0.04
    values[4] += ((v57 * life) * 20)
    local v58 = v39 * -1.4
    values[57] += ((v58 * life) * 1)
    local v59 = v39 * -1.4
    values[75] += ((v59 * life) * 1)
    local v60 = v40 * 3 + v41 * 1.5
    values[14] += ((v60 * life) * 1)
    local v61 = v41 * 1.2
    values[15] += ((v61 * life) * 1)
end

function v3.new(a62)
    --[[
      name: new
      line: 150
      upvalues:
        v3 (copy, index: 1)
        size (copy, index: 2)
        v5 (copy, index: 3)
        endIndex (copy, index: 4)
        Curves (copy, index: 5)
        life (copy, index: 6)
        runService (copy, index: 7)
    ]]
    local v63 = {}

    for v64, joint in v3.JOINTS do
        local v66 = v64
        local joint2 = joint

        for _, descendant in a62:GetDescendants() do
            if descendant:IsA("Motor6D") and descendant.Name == joint2 then
                v63[v66] = descendant
                break
            end
        end
    end

    for _, descendant in a62:GetDescendants() do
        local descendant2 = descendant

        if descendant2:IsA("Animator") then
            descendant2:Destroy()
        end
    end

    local v73 = nil
    local v74 = nil
    local v75 = 0
    local v76 = 0.1
    local v77 = 0
    local total = 0
    local v79 = false
    local v80 = nil
    local renderSteppedConnection = nil
    local values = table.create(size, 0)
    local values2 = table.create(size, 0)
    local v84 = {life = 1}
    local v85 = {}

    for v86, joint in v3.JOINTS do
        v85[v86] = v5[joint]
    end

    local function apply()
        --[[
          name: apply
          line: 181
          upvalues:
            endIndex (copy, index: 1)
            v63 (copy, index: 2)
            v85 (copy, index: 3)
            values (copy, index: 4)
        ]]
        for index = 1, endIndex do
            if v63[index] then
                local v90, v91
                local v92 = (index - 1) * 6
                local v93 = v85[index]
                local v94 = not v93 and 0 or v93[1]

                if v93 then
                    v90 = v93[2]
                    v91 = v63[index]
                else
                    v90 = 0
                    v91 = v63[index]
                end

                v91.Transform = CFrame.new((values[v92 + 4] / 20) + v94, values[v92 + 5] / 20, values[v92 + 6] / 20) * CFrame.fromEulerAnglesYXZ(math.rad(values[v92 + 1]), math.rad(values[v92 + 2] + v90), (math.rad(values[v92 + 3])))
            end
        end
    end

    local function sample(a96, a97, a98)
        --[[
          name: sample
          line: 194
          upvalues:
            size (copy, index: 1)
            Curves (copy, index: 2)
        ]]
        for index = 1, size do
            a98[index] = 0
        end

        Curves.add(a96.curve, a97, 1, a98, size, a96.lag)
    end

    function v84.SetBase(a100, a101)
        --[[
          name: SetBase
          line: 201
          upvalues:
            v73 (ref,  index: 1)
            v3 (copy, index: 2)
            v77 (ref,  index: 3)
        ]]
        v73 = if a101 then v3.compile(a101) else nil
        v77 = 0
    end

    function v84.Play(a102, a103, a104)
        --[[
          name: Play
          line: 205
          upvalues:
            v74 (ref,  index: 1)
            v3 (copy, index: 2)
            v75 (ref,  index: 3)
            v76 (ref,  index: 4)
            v80 (ref,  index: 5)
            v79 (ref,  index: 6)
        ]]
        v74 = v3.compile(a103)
        v75 = 0
        v76 = a104 or 0.1
        v80 = nil
        v79 = false

        return v74.length
    end

    function v84.Pose(a105, a106, t)
        --[[
          name: Pose
          line: 213
          upvalues:
            v80 (ref,  index: 1)
            v3 (copy, index: 2)
        ]]
        v80 = {c = v3.compile(a106), t = t}
    end

    function v84.Freeze(a108, a109)
        --[[
          name: Freeze
          line: 216
          upvalues:
            v79 (ref, index: 1)
        ]]
        v79 = a109
    end

    function v84.Step(a110, a111)
        --[[
          name: Step
          line: 219
          upvalues:
            v80 (ref,  index: 1)
            values (copy, index: 2)
            size (copy, index: 3)
            Curves (copy, index: 4)
            apply (copy, index: 5)
            v79 (ref,  index: 6)
            total (ref,  index: 7)
            v77 (ref,  index: 8)
            v73 (ref,  index: 9)
            v74 (ref,  index: 10)
            v75 (ref,  index: 11)
            v76 (ref,  index: 12)
            values2 (copy, index: 13)
            life (copy, index: 14)
            v84 (copy, index: 15)
        ]]
        if v80 then
            local c = v80.c
            local t = v80.t

            for valueKey = 1, size do
                values[valueKey] = 0
            end

            Curves.add(c.curve, t, 1, values, size, c.lag)
            apply()

            return
        end

        local v115, v116

        if v79 then
            return
        end

        total += a111
        v77 += a111

        for valueKey = 1, size do
            values[valueKey] = 0
        end

        if v73 then
            local v118 = v73
            v116 = v77

            for valueKey = 1, size do
                values[valueKey] = 0
            end

            Curves.add(v118.curve, v116, 1, values, size, v118.lag)
        end

        if const v120 = v74 then
            v75 += a111
            local v121 = 1

            if v75 < v76 then
                v121 = v75 / v76
            end

            if not v120.hold and not v120.loop then
                local v122 = v120.length - v75

                if v122 < v76 then
                    v121 = math.min(v121, (math.max(0, v122 / v76)))
                end

                if v120.length <= v75 then
                    v74 = nil
                    v121 = 0
                end
            end

            if 0 < v121 then
                local v123 = v121 * v121 * (3 - (v121 * 2))
                v115 = v75

                for valueKey = 1, size do
                    values2[valueKey] = 0
                end

                Curves.add(v120.curve, v115, 1, values2, size, v120.lag)

                for valueKey = 1, size do
                    values[valueKey] = values[valueKey] * (1 - v123) + (values2[valueKey] * v123)
                end
            end
        end

        life(total, values, v84.life)
        apply()
    end

    function v84.Start(a126)
        --[[
          name: Start
          line: 264
          upvalues:
            renderSteppedConnection (ref,  index: 1)
            runService (copy, index: 2)
            v84 (copy, index: 3)
        ]]
        if renderSteppedConnection then
            return
        end

        renderSteppedConnection = runService.RenderStepped:Connect(
            function(deltaTime: number)
                --[[
                  line: 268
                  upvalues:
                    v84 (copy, index: 1)
                ]]
                v84:Step(deltaTime)
            end
        )
    end

    function v84.Destroy(a128)
        --[[
          name: Destroy
          line: 272
          upvalues:
            renderSteppedConnection (ref, index: 1)
        ]]
        if renderSteppedConnection then
            renderSteppedConnection:Disconnect()
            renderSteppedConnection = nil
        end
    end

    return v84
end

return v3