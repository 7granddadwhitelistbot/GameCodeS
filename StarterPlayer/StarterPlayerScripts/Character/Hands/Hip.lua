local Config = require(script.Parent:WaitForChild("Config"))
return {
    turn = (function(a2, a3)
        --[[
          name: turn
          line: 9
          upvalues:
            Config (copy, index: 1)
        ]]
        local v4 = 0
        local v5 = 0

        for _ = 1, 3 do
            local v7 = a3 * math.sin(v4)
            local v8 = a2.x + v7 * math.sin(v5)
            local v9 = a2.y + a3 * math.cos(v4)
            local v10 = a2.z + v7 * math.cos(v5)
            local v11 = Config.HANDS.CONVERGE + v10
            v5 = math.atan2(v8, v11)
            v4 = math.atan2(-v9, (math.sqrt((v8 * v8) + (v11 * v11))))
        end

        return math.deg(v4), (math.deg(v5))
    end)
}