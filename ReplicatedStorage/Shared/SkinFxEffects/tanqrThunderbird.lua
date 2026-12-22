return {
    draw = (function(a1, a2, a3, a4)
        --[[
          name: draw
          line: 10
        ]]
        local success, tanqrStrike = pcall(
            function()
                --[[
                  line: 11
                ]]
                return (require((script.Parent:WaitForChild("tanqrStrike"))))
            end
        )

        if not success or type(tanqrStrike) ~= "table" then
            return
        end

        tanqrStrike.strike(a1, a2, a3, a4, true)
        local v7 = a2.size * 1.25
        local v8 = tanqrStrike.headOf(a2, a3, a4)
        local x = not (math.random() < 0.5) and 1 or -1
        local v10 = v8 + ((Vector3.new(x, 0, 0) * 4) * v7) + Vector3.new(0, 15 * v7, 0)
        local color3 = Color3.fromRGB(166, 226, 236)
        local color32 = Color3.fromRGB(0, 98, 143)
        tanqrStrike.bolt(a2, v10, v8, 9, 1 * v7, 0.1 * v7, color3, color32, 0.06, 0.15, 0.08)
    end),
    textures = {}
}