return {
    follow = (function(a1, a2, a3, a4, a5)
        --[[
          name: follow
          line: 7
        ]]
        local v6 = a1 - a3
        local v7 = math.exp(-a4 * a5)
        local v8 = (a2 + (a4 * v6)) * a5

        return a3 + ((v6 + v8) * v7), (a2 - (a4 * v8)) * v7
    end),
    swing = (function(a9, a10, a11, a12, a13)
        --[[
          name: swing
          line: 15
        ]]
        local v14 = a12 / 2
        local v15 = math.sqrt((math.max(a11 - (v14 * v14), 1e-06)))
        local v16 = math.exp(-v14 * a13)
        local v17 = math.cos(v15 * a13)
        local v18 = math.sin(v15 * a13)
        local v19 = (a10 + (v14 * a9)) / v15

        return v16 * (a9 * v17 + (v19 * v18)), v16 * (a10 * v17 - ((v14 * v19 + (v15 * a9)) * v18))
    end),
    impulse = (function(a20, a21)
        --[[
          name: impulse
          line: 24
        ]]
        local v22 = a21 / 2
        local v23 = math.sqrt((math.max(a20 - (v22 * v22), 1e-06)))
        local v24 = math.atan2(v23, v22) / v23

        return v23 / (math.exp(-v22 * v24) * math.sin(v23 * v24))
    end),
    numbers = (function(a25, a26: number)
        --[[
          name: numbers
          line: 32
        ]]
        local v27 = math.tau * a25
        return v27 * v27, (math.min(a26, 0.999) * 2) * v27
    end),
    share = (function(a28, a29)
        --[[
          name: share
          line: 38
        ]]
        return 1 - math.exp(-a28 * a29)
    end)
}