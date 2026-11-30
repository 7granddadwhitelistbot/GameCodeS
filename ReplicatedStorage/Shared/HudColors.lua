return {
    CROSSHAIR = table.freeze({{name = "WHITE", color = Color3.fromRGB(250, 248, 242)}, {name = "GREEN", color = Color3.fromRGB(70, 255, 120)}, {name = "CYAN", color = Color3.fromRGB(60, 230, 255)}, {name = "YELLOW", color = Color3.fromRGB(255, 232, 40)}, {name = "PINK", color = Color3.fromRGB(255, 100, 220)}, {name = "RED", color = Color3.fromRGB(255, 70, 70)}}),
    OUTLINE = table.freeze({{name = "RED", color = Color3.fromRGB(255, 72, 72)}, {name = "YELLOW", color = Color3.fromRGB(255, 226, 40)}, {name = "ORANGE", color = Color3.fromRGB(255, 150, 30)}, {name = "PURPLE", color = Color3.fromRGB(190, 90, 255)}, {name = "PINK", color = Color3.fromRGB(255, 90, 210)}, {name = "CYAN", color = Color3.fromRGB(60, 230, 255)}, {name = "GREEN", color = Color3.fromRGB(70, 255, 120)}, {name = "WHITE", color = Color3.fromRGB(255, 255, 255)}}),
    Pick = (function(a1, a2)
        --[[
          name: Pick
          line: 32
        ]]
        local flooredValue

        if type(a2) ~= "number" then
            flooredValue = 0
        else
            flooredValue = math.floor(a2 + 0.5)
        end

        return a1[flooredValue + 1] or a1[1]
    end)
}