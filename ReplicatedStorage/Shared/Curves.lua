local v1 = {}

local function harmonic(a3, a4, a5, a6)
    --[[
      name: harmonic
      line: 46
    ]]
    if a3 * a4 <= 0 then
        return 0
    end

    return (a5 + a6) * 3 / (((a6 * 2) + a5) / a3 + ((a6 + (a5 * 2)) / a4))
end

function v1.prepare(times, rows, loop, a10, a11)
    --[[
      name: prepare
      line: 53
    ]]
    local endIndex = #times
    local count = not rows[1] and 0 or #rows[1]
    local mIn = {}
    local mOut = {}
    local tau = {}

    for index = 1, endIndex do
        mIn[index], mOut[index], tau[index] = table.create(count, 0), table.create(count, 0), table.create(count, 0)
    end

    for index = 1, count do
        local v19 = {}
        local v20 = {}

        for index2 = 1, endIndex - 1 do
            v20[index2] = math.max(times[index2 + 1] - times[index2], 1e-04)
            v19[index2] = (rows[index2 + 1][index] - rows[index2][index]) / v20[index2]
        end

        for index3 = 2, endIndex - 1 do
            local v23 = v19[index3 - 1]
            local v24 = v19[index3]
            local v25 = v20[index3 - 1]
            local v26 = v20[index3]
            local v27 = v23 * v24 <= 0 and 0 or (v25 + v26) * 3 / (((v26 * 2) + v25) / v23 + ((v26 + (v25 * 2)) / v24))
            local v28 = mIn[index3]
            local v29 = mOut[index3]
            v28[index] = v27
            v29[index] = v27
        end

        if loop and 3 <= endIndex then
            local v30 = v19[endIndex - 1]
            local v31 = v19[1]
            local v32 = v20[endIndex - 1]
            local v33 = v20[1]
            local v34 = v30 * v31 <= 0 and 0 or (v32 + v33) * 3 / (((v33 * 2) + v32) / v30 + ((v33 + (v32 * 2)) / v31))
            local v35 = mIn[1]
            local v36 = mOut[1]
            local v37 = mIn[endIndex]
            local v38 = mOut[endIndex]
            v35[index] = v34
            v36[index] = v34
            v37[index] = v34
            v38[index] = v34
        elseif not loop then
            for index4 = 2, endIndex do
                local v40 = rows[index4][index] - rows[index4 - 1][index]
                local v41 = index4 == endIndex
                    or math.abs(rows[index4 + 1][index] - rows[index4][index]) < a10.PLATEAU
                local _ = index4 < endIndex and v19[index4] * v19[index4 - 1] < 0
                local absoluteValue = math.abs(v40)

                if a10.SETTLE_MIN <= absoluteValue then
                    if v41 or v44 then
                        mIn[index4][index] = a10.SETTLE * v19[index4 - 1]
                        mOut[index4][index] = 0
                        local v45 = not (index4 < endIndex) and math.huge or v20[index4] / 5
                        tau[index4][index] = math.min(a10.SETTLE_TAU, v45)
                    end
                end
            end
        end

        if a11 then
            local hit = a10.HIT or 2.4

            for index5 = 2, endIndex do
                if a11[index5] == "hit" then
                    mIn[index5][index] = hit * v19[index5 - 1]
                    mOut[index5][index] = if index5 < endIndex and 0 < v19[index5] * v19[index5 - 1] then v19[index5] else 0
                    tau[index5][index] = 0
                end
            end

            for index6 = 1, endIndex - 1 do
                if a11[index6] == "snap" then
                    mOut[index6][index] = hit * v19[index6]
                end
            end
        end
    end

    return {times = times, rows = rows, loop = loop, length = times[endIndex], count = count, mIn = mIn, mOut = mOut, tau = tau}
end

local function segmentOf(a50, a51)
    --[[
      name: segmentOf
      line: 126
    ]]
    local length = #a50

    if a51 < a50[1] then
        return 0
    end

    if a50[length] <= a51 then
        return length
    end

    for index = 1, length - 1 do
        if a51 < a50[index + 1] then
            return index
        end
    end

    return length
end

local function at(a55, a56, key)
    --[[
      name: at
      line: 141
    ]]
    local v58
    local v59
    local times = a55.times
    local rows = a55.rows
    local rowKey = #times

    if a55.loop and 0 < a55.length then
        a56 %= a55.length
    end

    local timeKey = #times

    if a56 < times[1] then
        v58 = 0
    elseif times[timeKey] <= a56 then
        v58 = timeKey
    else
        v58 = timeKey

        for index = 1, timeKey - 1 do
            if a56 < times[index + 1] then
                v58 = index
                break
            end
        end
    end

    if v58 == 0 then
        return rows[1][key]
    end

    if v58 ~= rowKey then
        local v65 = times[v58 + 1] - times[v58]
        local v66 = (a56 - times[v58]) / math.max(v65, 1e-06)
        local v67 = v66 * v66
        local v68 = v66 * v66 * v66
        local v69 = rows[v58][key]
        local v70 = rows[v58 + 1][key]
        local v71 = a55.mOut[v58][key] * v65
        local v72 = a55.mIn[v58 + 1][key] * v65
        v59 = (((v68 * 2 - (v67 * 3)) + 1) * v69) + (((v68 - (v67 * 2)) + v66) * v71) + ((v68 * -2 + (v67 * 3)) * v70) + (v68 - v67) * v72
    else
        v59 = rows[rowKey][key]
    end

    local v73 = a55.tau[v58][key]

    if 0 < v73 then
        local v74 = a56 - times[v58]
        v59 += a55.mIn[v58][key] * v74 * math.exp(-v74 / v73)
    end

    return v59
end

function v1.value(a75, a76, key)
    --[[
      name: value
      line: 171
      upvalues:
        at (copy, index: 1)
    ]]
    return (at(a75, a76, key))
end

function v1.add(a78, a79, a80, a81, a82: number, a83)
    --[[
      name: add
      line: 175
      upvalues:
        at (copy, index: 1)
    ]]
    for index = 1, math.min(a82, a78.count) do
        local v85 = not a83 and 0 or a83[index] or 0
        a81[index] += (at(a78, a79 - v85, index) * a80)
    end
end

return v1