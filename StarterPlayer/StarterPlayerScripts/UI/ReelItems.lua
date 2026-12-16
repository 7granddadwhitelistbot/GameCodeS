local v1 = {GAP = 3, MIN_FOR_GAP = 6}

local function sortedIds(a3)
    --[[
      name: sortedIds
      line: 21
    ]]
    local v4 = {}

    for v5 in a3 do
        table.insert(v4, v5)
    end

    table.sort(v4)

    return v4
end

function v1.Gap(a6)
    --[[
      name: Gap
      line: 30
      upvalues:
        v1 (copy, index: 1)
    ]]
    local count = 0

    for _ in a6 do
        count += 1
    end

    if v1.MIN_FOR_GAP <= count then
        return v1.GAP
    end

    if 2 <= count then
        return 1
    end

    return 0
end

function v1.Make(a9, callback, value, startIndex: number, endIndex: number, key2, callback2)
    --[[
      name: Make
      line: 40
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v16 = {}

    for v17 in a9 do
        table.insert(v16, v17)
    end

    table.sort(v16)
    local v18 = {}
    local v19 = {}

    for _, v21 in v16 do
        local v22
        local key = callback(v21)

        if const v24 = v19[key] then
            v22 = v24
        else
            v22 = {weight = 0, key = key, ids = {}}
            v19[key] = v22
            table.insert(v18, v22)
        end

        v22.weight += a9[v21]
        table.insert(v22.ids, v21)
    end

    table.sort(
        v18,
        function(left, right)
            --[[
              line: 55
            ]]
            return left.key < right.key
        end
    )
    local v27 = {}
    v27[key2] = value

    if #v16 == 0 then
        for index = startIndex, endIndex do
            v27[index] = value
        end

        return v27
    end

    local v29
    local v30 = v1.Gap(a9)

    local function near(a32, a33, a34)
        --[[
          name: near
          line: 68
          upvalues:
            v27 (copy, index: 1)
        ]]
        for index = a32 - a34, a32 + a34 do
            if index ~= a32 and v27[index] == a33 then
                return true
            end
        end

        return false
    end

    local v36 = {}
    local v37 = {}
    local v38 = 0
    v29 = v38

    for _, v40 in v18 do
        v29 += v40.weight
    end

    for index = startIndex, endIndex do
        if index ~= key2 then
            local v42
            local v43 = nil
            local v44 = callback2() * v29
            local v45 = 0
            v42 = v30

            for v46, v47 in v18 do
                v45 = v46
                v44 -= v47.weight

                if v44 < 0 then
                    v42 = v30
                    break
                end
            end

            while not v43 do
                local total = 0

                for v49, v50 in v18 do
                    local v51 = v36[v49] or {}
                    table.clear(v51)
                    v36[v49] = v51

                    for _, v53 in v50.ids do
                        if not (v42 <= 0) then
                            local v54
                            v54 = false

                            for index2 = index - v42, index + v42 do
                                if index2 ~= index and v27[index2] == v53 then
                                    v54 = true
                                    break
                                end
                            end

                            if v54 then
                                continue
                            end
                        end

                        table.insert(v51, v53)
                    end

                    if 0 < #v51 then
                        total += v50.weight
                    end
                end

                if not (0 < total) then
                    v42 -= 1
                else
                    local v56
                    local v57

                    if #v36[v45] == 0 then
                        v37[v45] = (v37[v45] or 0) + 1
                        local v58 = {}

                        for v59 in v18 do
                            v58[v59] = 0 < #v36[v59]
                        end

                        v45 = (function(a60, a61)
                            --[[
                              name: drawGroup
                              line: 78
                              upvalues:
                                callback2 (copy, index: 1)
                                v18 (copy, index: 2)
                            ]]
                            local v62 = callback2() * a60
                            local v63 = 0

                            for v64, v65 in v18 do
                                if a61 and not a61[v64] then
                                    continue
                                end

                                v63 = v64
                                v62 -= v65.weight

                                if v62 < 0 then
                                    break
                                end
                            end

                            return v63
                        end)(total, v58)
                        v56 = v45
                    else
                        v56 = v45

                        for v66 in v18 do
                            if 0 < (v37[v66] or 0) and v66 ~= v45 and 0 < #v36[v66] and callback2() < 0.5 then
                                v37[v66] -= 1
                                v56 = v66
                                break
                            end
                        end
                    end

                    local v67 = v36[v56]
                    local v68 = 0
                    v57 = v68

                    for _, v70 in v67 do
                        v57 += a9[v70]
                    end

                    local v71 = callback2() * v57
                    local v72 = v67[#v67]
                    v43 = v72

                    for _, v74 in v67 do
                        v71 -= a9[v74]

                        if v71 < 0 then
                            v43 = v74
                            break
                        end
                    end
                end
            end

            v27[index] = v43
        end
    end

    return v27
end

return v1