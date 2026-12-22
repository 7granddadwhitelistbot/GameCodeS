local v1 = {SNAP = 1, WHIP = 2, THROW = 3, HOLD = 4}
local v2 = {[1] = 2.2, [2] = 3}

local function slope(a4, a5)
    --[[
      name: slope
      line: 21
    ]]
    return (a5[2] - a4[2]) / math.max(a5[1] - a4[1], 1e-06)
end

local function speedAt(a7, key)
    --[[
      name: speedAt
      line: 27
      upvalues:
        v2 (copy, index: 1)
    ]]
    local v9 = a7[key - 1]
    local v10 = a7[key]
    local v11 = a7[key + 1]

    if not v9 or not v11 then
        return 0
    end

    local v12 = (v10[2] - v9[2]) / math.max(v10[1] - v9[1], 1e-06)
    local v13 = (v11[2] - v10[2]) / math.max(v11[1] - v10[1], 1e-06)

    if v10[3] ~= 2 then
        if v10[3] ~= nil then
            return 0
        end
    else
        v12 *= v2[2]
    end

    if v11[3] ~= nil or v12 * v13 <= 0 then
        return 0
    end

    local v14 = v10[1] - v9[1]
    local v15 = v11[1] - v10[1]
    local v16 = (v14 + v15) * 3 / (((v15 * 2) + v14) / v12 + ((v15 + (v14 * 2)) / v13))

    return math.sign(v16) * math.min(math.abs(v16), math.abs(v13) * 3)
end

function v1.sample(a17, a18)
    --[[
      name: sample
      line: 46
      upvalues:
        v2 (copy, index: 1)
        speedAt (copy, index: 2)
    ]]
    local readIndex
    local length = #a17

    if a18 <= a17[1][1] then
        return a17[1][2]
    end

    if a17[length][1] <= a18 then
        return a17[length][2]
    end

    readIndex = 2

    while a17[readIndex][1] < a18 do
        readIndex += 1
    end

    local v21 = a17[readIndex - 1]
    local v22 = a17[readIndex]
    local v23 = v22[1] - v21[1]
    local v24 = (a18 - v21[1]) / v23
    local v25 = v22[3]
    local v26 = v22[2] - v21[2]

    if v25 == 4 then
        if v24 < 1 then
            return v21[2]
        end

        return v22[2]
    end

    if v25 == 3 then
        return v21[2] + (v26 * (1 - ((1 - v24) ^ 2.6)))
    end

    if v25 then
        return v21[2] + (v26 * (v24 ^ (function(...) return ... end)((v2[v25]))))
    end

    local v27 = speedAt(a17, readIndex - 1) * v23
    local v28 = speedAt(a17, readIndex) * v23
    local v29 = v24 * v24
    local v30 = v24 * v24 * v24

    return (v21[2] + (v26 * (v29 * 3 - (v30 * 2)))) + (v27 * ((v30 - (v29 * 2)) + v24)) + (v28 * (v30 - v29))
end

local function reach(a32)
    --[[
      name: reach
      line: 74
    ]]
    a32 ^= 0.75
    return (a32 * a32) * a32 * ((a32 * ((a32 * 6) - 15)) + 10)
end

function v1.between(a33, a34)
    --[[
      name: between
      line: 80
      upvalues:
        v2 (copy, index: 1)
    ]]
    local v35 = a33[1]
    local v36 = a33[1]

    for _, v38 in a33 do
        v36 = v38

        if a34 <= v38.at then
            break
        end

        v35 = v38
    end

    local v39 = v36.at - v35.at
    local v40 = not (0 < v39) and 1 or math.clamp((a34 - v35.at) / v39, 0, 1)
    local name = v35.name
    local name2 = v36.name

    if v36.how == "snap" then
        return name, name2, v40 ^ (function(...) return ... end)((v2[1]))
    end

    local v43 = v40 ^ 0.75

    return name, name2, (v43 * v43) * v43 * ((v43 * ((v43 * 6) - 15)) + 10)
end

function v1.crossed(a44, a45, a46)
    --[[
      name: crossed
      line: 95
    ]]
    local v47 = {}

    for _, v49 in a44 do
        if a45 < v49.at and v49.at <= a46 then
            table.insert(v47, v49.name)
        end
    end

    return v47
end

return v1