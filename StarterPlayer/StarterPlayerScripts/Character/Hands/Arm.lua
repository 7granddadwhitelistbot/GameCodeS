local Config = require(script.Parent:WaitForChild("Config"))
local hands = Config.HANDS

return {
    solve = (function(a3, a4, a5, a6, a7)
        --[[
          name: solve
          line: 11
          upvalues:
            hands (copy, index: 1)
        ]]
        local v8
        local v9
        local v10 = (a5 + a6) * hands.STRETCH

        if v10 < vector.magnitude(a3 - a4) then
            v8 = a4 + vector.normalize(vector.create(a3.x, math.min(a3.y, hands.LOWER), a3.z) - a4) * v10
        else
            v8 = a3
        end

        local v11 = a4 - v8
        local v12 = math.max(vector.magnitude(v11), math.abs(a5 - a6) + 0.001)
        local v13 = vector.normalize(v11)
        local v14 = a7 - v13 * vector.dot(a7, v13)

        if not (1e-04 < vector.magnitude(v14)) then
            v9 = Vector3.new(0, -1, 0)
        else
            v9 = vector.normalize(v14)
        end

        local v15 = (((a5 * a5) - (a6 * a6)) + (v12 * v12)) / (v12 * 2)
        local v16 = math.sqrt((math.max((a5 * a5) - (v15 * v15), 0)))

        return v8, v8 + (v13 * v15) + (v9 * v16)
    end)
}