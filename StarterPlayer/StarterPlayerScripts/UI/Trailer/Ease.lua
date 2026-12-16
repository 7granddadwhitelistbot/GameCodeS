local TrailerCut = require(script.Parent.Parent:WaitForChild("TrailerCut"))
local v2 = {}
local beats = TrailerCut.BEATS
local hold = TrailerCut.GAP[1]
local final = TrailerCut.FINAL
v2.CUE = table.freeze({kick = 9.87, cta = 14, land = 15.6, hit = TrailerCut.HIT, stab = TrailerCut.STAB, pass = beats[5], cards = table.freeze({beats[6], beats[7], beats[8]}), crates = beats[9], crate2 = beats[9] + 0.1, ticketsIn = beats[10], tickets = beats[11], duo = beats[13], duoFoes = beats[13] + 0.14, duoLine = beats[14], duoPump = beats[15], ranked = beats[17], ranked2 = beats[18], fall = TrailerCut.FALL, hold = hold, final = final})

function v2.clamp01(a6: number)
    --[[
      name: clamp01
      line: 38
    ]]
    return (math.clamp(a6, 0, 1))
end

local clamp01 = v2.clamp01

function v2.seg(a8, a9, a10)
    --[[
      name: seg
      line: 44
      upvalues:
        clamp01 (copy, index: 1)
    ]]
    return clamp01((a8 - a9) / a10)
end

local seg = v2.seg

function v2.lerp(a12, a13, a14)
    --[[
      name: lerp
      line: 49
    ]]
    return a12 + ((a13 - a12) * a14)
end

local lerp = v2.lerp

function v2.outBack(a16, a17)
    --[[
      name: outBack
      line: 54
    ]]
    local v18 = a17 or 1.70158
    local v19 = v18 + 1
    local v20 = a16 - 1

    return 1 + (((v19 * v20) * v20) * v20) + ((v18 * v20) * v20)
end

local outBack = v2.outBack

function v2.outQuint(a22)
    --[[
      name: outQuint
      line: 62
    ]]
    return 1 - ((1 - a22) ^ 5)
end

function v2.outCubic(a23)
    --[[
      name: outCubic
      line: 65
    ]]
    return 1 - ((1 - a23) ^ 3)
end

function v2.outQuad(a24)
    --[[
      name: outQuad
      line: 68
    ]]
    return 1 - ((1 - a24) * (1 - a24))
end

function v2.inOutQuad(a25)
    --[[
      name: inOutQuad
      line: 71
    ]]
    if a25 < 0.5 then
        return (a25 * 2) * a25
    end

    return 1 - ((((a25 * -2) + 2) ^ 2) / 2)
end

function v2.inOutCubic(a26)
    --[[
      name: inOutCubic
      line: 74
    ]]
    if a26 < 0.5 then
        return ((a26 * 4) * a26) * a26
    end

    return 1 - ((((a26 * -2) + 2) ^ 3) / 2)
end

function v2.outExpo(a27)
    --[[
      name: outExpo
      line: 77
    ]]
    if 1 <= a27 then
        return 1
    end

    return 1 - (2 ^ (a27 * -10))
end

function v2.smooth(a28)
    --[[
      name: smooth
      line: 80
    ]]
    return a28 * a28 * (3 - (a28 * 2))
end

function v2.slam(a29, a30, a31, a32)
    --[[
      name: slam
      line: 85
      upvalues:
        seg (copy, index: 1)
        lerp (copy, index: 2)
        outBack (copy, index: 3)
    ]]
    local v33 = seg(a29, a30, (a32 or 0.26))
    return lerp((a31 or 1.9), 1, outBack(v33, 2.2))
end

function v2.window(a34, a35, a36, a37, a38)
    --[[
      name: window
      line: 91
      upvalues:
        clamp01 (copy, index: 1)
    ]]
    if a34 < a35 or a36 <= a34 then
        return 0
    end

    local v39 = not (0 < a37) and 1 or clamp01((a34 - a35) / a37)
    local v40 = not (0 < a38) and 1 or clamp01((a36 - a34) / a38)

    return (math.min(v39, v40))
end

function v2.exitGrow(a41, a42)
    --[[
      name: exitGrow
      line: 101
      upvalues:
        clamp01 (copy, index: 1)
    ]]
    return 1 + (0.14 * (1 - clamp01((a42 - a41) / 0.1)))
end

function v2.hash(a43, a44)
    --[[
      name: hash
      line: 106
    ]]
    local v45 = math.sin((a43 * 127.1) + (a44 * 311.7)) * 43758.5453
    return v45 - math.floor(v45)
end

function v2.still(a46)
    --[[
      name: still
      line: 112
      upvalues:
        hold (copy, index: 1)
        final (copy, index: 2)
    ]]
    if a46 < hold then
        return a46
    end

    if a46 < final then
        return hold
    end

    return a46 - (final - hold)
end

function v2.frozen(a47)
    --[[
      name: frozen
      line: 122
      upvalues:
        hold (copy, index: 1)
        final (copy, index: 2)
    ]]
    return (hold <= a47) and (a47 < final)
end

v2.SHAKE_LIFE = 0.4

function v2.shake(a48, a49)
    --[[
      name: shake
      line: 129
      upvalues:
        v2 (copy, index: 1)
    ]]
    if not a49 then
        return CFrame.identity
    end

    local v50 = 0
    local v51 = 0
    local v52 = 0
    local v53 = 0
    local v54 = 0

    for _, v56 in a49 do
        local v57 = a48 - v56.at

        if 0 <= v57 and v57 < v2.SHAKE_LIFE then
            local v58 = v56.k * math.exp(-v57 * 8) * (1 - (v57 / v2.SHAKE_LIFE))
            local v59 = v56.at * 7.3
            v50 += v58 * 0.015707963267948967 * math.sin((v57 * 38) + v59)
            v51 += v58 * 0.012217304763960306 * math.cos((v57 * 31) + (v59 * 1.7))
            v52 += v58 * 0.008726646259971648 * math.sin((v57 * 26) + (v59 * 2.3))
            v53 += v58 * 0.12 * math.sin((v57 * 41) + (v59 * 0.6))
            v54 += v58 * 0.09 * math.cos((v57 * 35) + (v59 * 1.1))
        end
    end

    if v50 == 0 and v51 == 0 and v52 == 0 then
        return CFrame.identity
    end

    return CFrame.new(v53, v54, 0) * CFrame.Angles(v50, v51, v52)
end

function v2.look(vector3: Vector3, vector32: Vector3, a62: number)
    --[[
      name: look
      line: 153
    ]]
    local cframe = CFrame.lookAt(vector3, vector32)

    if a62 and a62 ~= 0 then
        return cframe * CFrame.Angles(0, 0, (math.rad(a62)))
    end

    return cframe
end

return v2