local Spring = require(script.Parent:WaitForChild("Spring"))
local v2 = {STEP = 0.004166666666666667}

function v2.tune(a3, a4)
    --[[
      name: tune
      line: 20
      upvalues:
        Spring (copy, index: 1)
        v2 (copy, index: 2)
    ]]
    local v5 = {}

    for index = 1, 6 do
        local v7, v8 = Spring.numbers(a3.hz[index] * a4, a3.damping[index])
        local xx, vx = Spring.swing(1, 0, v7, v8, v2.STEP)
        local xv, vv = Spring.swing(0, 1, v7, v8, v2.STEP)
        v5[index] = {xx = xx, xv = xv, vx = vx, vv = vv, push = Spring.impulse(v7, v8)}
    end

    return v5
end

function v2.new()
    --[[
      name: new
      line: 31
    ]]
    return {at = {0, 0, 0, 0, 0, 0}, speed = {0, 0, 0, 0, 0, 0}}
end

function v2.step(a13, a14, a15)
    --[[
      name: step
      line: 36
    ]]
    local at = a13.at
    local speed = a13.speed

    for index = 1, 6 do
        local v19 = a14[index]
        local v20 = at[index] - a15[index]
        local v21 = speed[index]
        at[index] = a15[index] + (v19.xx * v20) + (v19.xv * v21)
        speed[index] = v19.vx * v20 + (v19.vv * v21)
    end
end

function v2.knock(a22, a23, a24, a25)
    --[[
      name: knock
      line: 47
    ]]
    for index = 1, 6 do
        local speed = a22.speed
        speed[index] += (a24[index] * a25 * a23[index].push)
    end
end

return v2