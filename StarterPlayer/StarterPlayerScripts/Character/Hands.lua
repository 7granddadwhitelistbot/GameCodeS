local Arms = require(script:WaitForChild("Arms"))
local Config = require(script:WaitForChild("Config"))
local Feel = require(script:WaitForChild("Feel"))
local Hip = require(script:WaitForChild("Hip"))
local Holds = require(script:WaitForChild("Holds"))
local Moves = require(script:WaitForChild("Moves"))
local Spring = require(script:WaitForChild("Spring"))
local Track = require(script:WaitForChild("Track"))
local v9 = {}
local shrink = Config.SHRINK
local hands = Config.HANDS
local v12 = math.tan((math.rad(Config.FOV / 2)))
local color = Color3.fromRGB(92, 62, 40)
local parts = {}
local v15 = nil
local v16 = nil
local feel = nil
local v18 = nil
local v19 = nil
local move = ""
local v21 = 0
local moveTime = 1
local v23 = 0
local v24 = 0
local v25 = 0
local v26 = nil
local v27 = 0
local v28 = 1
local v29 = -1
local v30 = 0
local v31 = false
local v32 = nil
local v33 = {}
local v34 = 0
local v35 = nil
local v36 = nil
local clampedValue = 1
local total = 0
local v39 = 0
local now = nil
local movers = {}
local v42 = {}
local v43 = {0, 0, 0, 0, 0, 0}
local v44 = nil
local v45 = nil
local raised = 0
local v47 = 0
local v48 = 0
local v49 = CFrame.identity
local v50 = CFrame.identity
local alpha = 0
local alpha2 = 0
local v53 = CFrame.identity
local fx = {}
local v55 = {}
local v56 = nil
local rootY = nil
local share = 0
local part2 = nil
local v60 = {}
local v61 = {}
local v62 = math.huge
local v63 = math.huge
local v64 = 0
local count = 0
local v66 = 0
local leftOut = false
local v68 = 0
local v69 = false
local cframe = nil
local v71 = {0, 0, 0, 0, 0, 0}
local cframe2 = CFrame.new(0.55, -1.15, -0.55)
local v73 = 0.13 / shrink
local v74 = 0
local v75 = 0
local v76 = 1

local function vec3(a78)
    --[[
      name: vec3
      line: 162
    ]]
    return (Vector3.new(a78[1], a78[2], a78[3]))
end

local function turned(a80, a81, a82)
    --[[
      name: turned
      line: 166
    ]]
    return CFrame.Angles(0, math.rad(a81), 0) * CFrame.Angles(math.rad(a80), 0, 0) * CFrame.Angles(0, 0, (math.rad(a82)))
end

function v9.Owns(a83, a84)
    --[[
      name: Owns
      line: 171
      upvalues:
        Holds (copy, index: 1)
    ]]
    return Holds.get(a83, a84) ~= nil
end

function v9.Len(a85, a86)
    --[[
      name: Len
      line: 176
      upvalues:
        Holds (copy, index: 1)
        shrink (copy, index: 2)
    ]]
    return if const v87 = Holds.get(a85, a86) then v87.len * shrink else nil
end

local function canonicalOf(a89)
    --[[
      name: canonicalOf
      line: 182
    ]]
    return a89.model:GetPivot() * (a89.norm * a89.gripInv * a89.pivotRel):Inverse()
end

local function measure(a91, a92)
    --[[
      name: measure
      line: 186
      upvalues:
        shrink (copy, index: 1)
        parts (copy, index: 2)
    ]]
    local v93 = a91.model:GetPivot() * (a91.norm * a91.gripInv * a91.pivotRel):Inverse()

    local function at(a95)
        --[[
          name: at
          line: 188
          upvalues:
            v93 (copy, index: 1)
            shrink (copy, index: 2)
        ]]
        if a95 then
            return v93:PointToObjectSpace(a95.WorldPosition) / shrink
        end

        return nil
    end

    local v97 = if const muzzle = a91.muzzle then v93:PointToObjectSpace(muzzle.WorldPosition) / shrink else nil

    if not v97 then
        v97 = if const tipAtt = a91.tipAtt then v93:PointToObjectSpace(tipAtt.WorldPosition) / shrink else nil
    end

    if not v97 then
        local boundingBox, v100 = a91.model:GetBoundingBox()
        local v101 = v93:PointToObjectSpace(boundingBox.Position) / shrink
        v97 = if a92.gun then Vector3.new(0, v101.Y, (-v100.Magnitude / shrink) * 0.5) else Vector3.new(0, (v100.Magnitude / shrink) * 0.5, 0)
    end

    local muzzle2 = v97
    local support = a92.support
    local v104 = math.max(muzzle2.Y, 0)
    local back = 0
    table.clear(parts)

    for _, descendant in a91.model:GetDescendants() do
        if descendant:IsA("BasePart") then
            if descendant.Transparency < 0.95 and descendant:GetAttribute("OffHand") ~= true then
                local v108 = v93:ToObjectSpace(descendant.CFrame)
                local v109 = descendant.Size / 2
                local v110 = Vector3.new(1e+09, 1e+09, 1e+09)
                local v111 = Vector3.new(-1e+09, -1e+09, -1e+09)

                for _, v113 in {-1, 1} do
                    for _, v115 in {-1, 1} do
                        for _, v117 in {-1, 1} do
                            local v118 = v108 * Vector3.new(v113 * v109.X, v115 * v109.Y, v117 * v109.Z) / shrink
                            v110 = v110:Min(v118)
                            v111 = v111:Max(v118)
                        end
                    end
                end

                v104 = math.max(v104, v111.Y)
                back = math.max(back, v111.Z)
                table.insert(parts, string.format("%s y%.2f..%.2f z%.2f..%.2f x%.2f..%.2f", descendant.Name, v110.Y, v111.Y, v110.Z, v111.Z, v110.X, v111.X))
            end
        end
    end

    local v119 = {muzzle = muzzle2, support = if support then muzzle2 * support[1] - Vector3.new(0, support[2], 0) else nil}
    v119.sightY = v104 + a92.sight
    v119.back = back
    return v119
end

local function newFeel(a121, a122)
    --[[
      name: newFeel
      line: 231
      upvalues:
        feel (ref,  index: 1)
        Feel (copy, index: 2)
        Config (copy, index: 3)
    ]]
    local newFeel = Feel.new
    local kick = a121.kick
    local weight = a121.weight
    local v126 = not a121.gun and 0.2 or Config.AIM.TIME
    feel = newFeel(kick, weight, v126, a122)
end

local function start(a128: string, a129, a130, clampedValue: number)
    --[[
      name: start
      line: 235
      upvalues:
        v35 (ref,  index: 1)
        v36 (ref,  index: 2)
        move (ref,  index: 3)
        v19 (ref,  index: 4)
        v29 (ref,  index: 5)
        v30 (ref,  index: 6)
        v21 (ref,  index: 7)
        moveTime (ref,  index: 8)
        Moves (copy, index: 9)
        alpha (ref,  index: 10)
        v50 (ref,  index: 11)
        v49 (ref,  index: 12)
        v23 (ref,  index: 13)
        v26 (ref,  index: 14)
        v31 (ref,  index: 15)
        v32 (ref,  index: 16)
        v33 (copy, index: 17)
    ]]
    v35 = nil
    v36 = nil

    if a128 == "swing" and move == "swing" and v19 then
        local v132 = if not (a130 < v29) then math.clamp((a130 - v21) / moveTime, 0, 1) else v30
        v35 = Moves.body(v19, v132, {})

        if v19.leftBody then
            v36 = Moves.body({body = v19.leftBody}, v132, {})
        end
    end

    if move ~= "" and a128 ~= "shot" then
        alpha = 1
        v50 = v49
    end

    v19 = a129
    move = not a129 and "" or a128
    v21 = a130
    local v133 = clampedValue or a129 and a129.time or 1
    moveTime = math.max(v133, 0.05)
    v23 = -1e-06
    v26 = nil
    v29 = -1
    v31 = false
    v32 = nil
    table.clear(v33)
end

local function carried(a135, a136, a137)
    --[[
      name: carried
      line: 257
      upvalues:
        move (ref, index: 1)
    ]]
    if a136 and move == "swing" and a137 < 0.12 then
        local v138 = a137 / 0.12
        local v139 = 1 - v138 * v138 * (3 - (v138 * 2))
        a135[1] += (a136[1] * v139)
        a135[2] += (a136[2] * v139)
        a135[3] += (a136[3] * v139)
        a135[4] += (a136[4] * v139)
        a135[5] += (a136[5] * v139)
        a135[6] += (a136[6] * v139)
    end

    return a135
end

function v9.Begin(a140, a141)
    --[[
      name: Begin
      line: 269
      upvalues:
        total (ref,  index: 1)
        v15 (ref,  index: 2)
        Holds (copy, index: 3)
        v16 (ref,  index: 4)
        v18 (ref,  index: 5)
        measure (copy, index: 6)
        v24 (ref,  index: 7)
        v25 (ref,  index: 8)
        Hip (copy, index: 9)
        v42 (copy, index: 10)
        Moves (copy, index: 11)
        v43 (copy, index: 12)
        feel (ref,  index: 13)
        Feel (copy, index: 14)
        Config (copy, index: 15)
        v35 (ref,  index: 16)
        v36 (ref,  index: 17)
        move (ref,  index: 18)
        alpha (ref,  index: 19)
        v50 (ref,  index: 20)
        v49 (ref,  index: 21)
        v19 (ref,  index: 22)
        v21 (ref,  index: 23)
        moveTime (ref,  index: 24)
        v23 (ref,  index: 25)
        v26 (ref,  index: 26)
        v29 (ref,  index: 27)
        v31 (ref,  index: 28)
        v32 (ref,  index: 29)
        v33 (copy, index: 30)
        raised (ref,  index: 31)
        v47 (ref,  index: 32)
        v48 (ref,  index: 33)
        alpha2 (ref,  index: 34)
        v60 (copy, index: 35)
        v61 (copy, index: 36)
        v62 (ref,  index: 37)
        v63 (ref,  index: 38)
        v64 (ref,  index: 39)
        leftOut (ref,  index: 40)
        cframe (ref,  index: 41)
        v44 (ref,  index: 42)
        v45 (ref,  index: 43)
        v56 (ref,  index: 44)
        rootY (ref,  index: 45)
        fx (copy, index: 46)
    ]]
    a141 -= total
    v15 = a140
    local v142 = Holds.get(a140.kind, a140.id)
    v16 = v142

    if not v142 then
        return
    end

    v18 = measure(a140, v142)
    local v143 = v18
    v24 = 0
    v25 = 0

    if v142.gun then
        v24, v25 = Hip.turn(vector.create(v142.hip[1], v142.hip[2], v142.hip[3]), v143.muzzle.Y)
    end

    table.clear(v42)

    for v144, v145 in Moves.rest do
        v42[v144] = v145
    end

    local v146 = Moves.draw(a140.kind, a141)
    Moves.body(v146, 0, v43)
    local newFeel = Feel.new
    local kick = v142.kick
    local weight = v142.weight
    local v150 = not v142.gun and 0.2 or Config.AIM.TIME
    feel = newFeel(kick, weight, v150, v43)
    v35 = nil
    v36 = nil

    if move ~= "" then
        alpha = 1
        v50 = v49
    end

    v19 = v146
    move = v146 and "draw" or ""
    v21 = a141
    local time = v146 and v146.time or 1
    moveTime = math.max(time, 0.05)
    v23 = -1e-06
    v26 = nil
    v29 = -1
    v31 = false
    v32 = nil
    table.clear(v33)
    raised = 0
    v47 = 0
    v48 = 0
    alpha = 0
    alpha2 = 0
    table.clear(v60)
    table.clear(v61)
    v62 = math.huge
    v63 = math.huge
    v64 = 0
    leftOut = false
    cframe = nil
    v44 = nil
    v45 = nil
    v56 = nil
    rootY = nil
    table.clear(fx)
end

function v9.Reset()
    --[[
      name: Reset
      line: 301
      upvalues:
        v15 (ref,  index: 1)
        v16 (ref,  index: 2)
        feel (ref,  index: 3)
        v18 (ref,  index: 4)
        v19 (ref,  index: 5)
        move (ref,  index: 6)
        fx (copy, index: 7)
        v55 (copy, index: 8)
        v44 (ref,  index: 9)
        v45 (ref,  index: 10)
        v56 (ref,  index: 11)
        rootY (ref,  index: 12)
    ]]
    v15 = nil
    v16 = nil
    feel = nil
    v18 = nil
    v19 = nil
    move = ""
    table.clear(fx)
    table.clear(v55)
    v44 = nil
    v45 = nil
    v56 = nil
    rootY = nil
end

function v9.Event(a152, a153, a154)
    --[[
      name: Event
      line: 310
      upvalues:
        total (ref,  index: 1)
        v15 (ref,  index: 2)
        feel (ref,  index: 3)
        Feel (copy, index: 4)
        Moves (copy, index: 5)
        move (ref,  index: 6)
        v35 (ref,  index: 7)
        v36 (ref,  index: 8)
        v19 (ref,  index: 9)
        v21 (ref,  index: 10)
        moveTime (ref,  index: 11)
        v23 (ref,  index: 12)
        v26 (ref,  index: 13)
        v29 (ref,  index: 14)
        v31 (ref,  index: 15)
        v32 (ref,  index: 16)
        v33 (copy, index: 17)
        v55 (copy, index: 18)
        alpha (ref,  index: 19)
        v50 (ref,  index: 20)
        v49 (ref,  index: 21)
        count (ref,  index: 22)
        v34 (ref,  index: 23)
        v16 (ref,  index: 24)
        leftOut (ref,  index: 25)
        start (copy, index: 26)
        v27 (ref,  index: 27)
        v28 (ref,  index: 28)
        v60 (copy, index: 29)
        v62 (ref,  index: 30)
        v63 (ref,  index: 31)
        v61 (copy, index: 32)
        v66 (ref,  index: 33)
        Config (copy, index: 34)
    ]]
    a154 -= total
    local v155 = v15
    local feel2 = feel

    if not v155 or not feel2 then
        return
    end

    if a152 ~= "Fire" then
        if a152 == "Reload" then
            local v157 = math.max(0.2, (tonumber(a153.time) or 1.2))
            local v158 = Moves.reload(v155.kind, a154)
            v35 = nil
            v36 = nil

            if move ~= "" then
                alpha = 1
                v50 = v49
            end

            v19 = v158
            move = v158 and "reload" or ""
            v21 = a154
            local v159 = v157 or v158 and v158.time or 1
            moveTime = math.max(v159, 0.05)
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)

            return
        end

        if a152 ~= "ReloadEnd" then
            if a152 == "Swing" then
                local v160
                count += 1
                local number = tonumber(a153.hitDelay) or 0.12
                local v162 = tonumber(a153.step) or count
                v34 = v162

                if v16.dual then
                    local dual = Moves.dual
                    local kind = v155.kind
                    local finisher = a153.finisher == true
                    local v166 = a153.oneHanded == true or leftOut
                    v160 = dual(kind, v162, finisher, v166)
                else
                    v160 = Moves.swing(v155.kind, v162, a153.finisher == true)
                end

                start("swing", v160, a154, (math.clamp(number / Moves.BLOW, 0.36, 0.9)))

                return
            end

            if a152 ~= "Struck" then
                if a152 == "Heavy" then
                    v60.charge = false
                    local number = tonumber(a153.hitDelay) or 0.16
                    start("swing", Moves.heavy(v155.kind), a154, (math.clamp(number / Moves.BLOW, 0.45, 1)))

                    return
                end

                if a152 == "Lunge" then
                    v60.charge = false
                    local v168 = if v16.fists then Moves.dash() else Moves.lunge(v155.kind)
                    start("swing", v168, a154, (math.clamp((tonumber(a153.time) or 0.25) + 0.3, 0.4, 1)))

                    return
                end

                if a152 ~= "Hurl" then
                    if a152 == "Catch" then
                        if leftOut or move == "hurl" then
                            leftOut = false
                            local v169 = Moves.catch()
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v169
                            move = v169 and "catch" or ""
                            v21 = a154
                            local time = v169 and v169.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)
                        end
                    else
                        if a152 == "Draw" then
                            v60.draw = a153.on == true
                            return
                        end

                        if a152 == "Release" then
                            v60.draw = false
                            Feel.knock(feel2, "twang", (math.clamp(tonumber(a153.charge) or 1, 0.3, 1)))
                            local v171 = Moves.release(not v16.bow)
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v171
                            move = v171 and "release" or ""
                            v21 = a154
                            local time = v171 and v171.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a152 == "Charge" then
                            v60.charge = a153.on == true
                            local number = tonumber(a153.shakes)
                            local number2 = tonumber(a153.drops)

                            if not number or not number2 then
                                v62 = math.huge
                                v63 = math.huge

                                return
                            end

                            local v175 = a154 + number
                            local v176 = a154 + number2
                            v62 = v175
                            v63 = v176

                            return
                        end

                        if a152 == "Tired" then
                            local v177 = Moves.tired()
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v177
                            move = v177 and "tired" or ""
                            v21 = a154
                            local time = v177 and v177.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a152 == "Block" then
                            v60.block = a153.on == true
                            return
                        end

                        if a152 == "Parry" then
                            v60.parry = a153.on == true
                            return
                        end

                        if a152 == "Parried" then
                            v60.parry = false
                            Feel.knock(feel2, "block", 1.2)
                            table.insert(v55, {0, "block_spark", "Katana_Parry"})

                            return
                        end

                        if a152 == "Windup" then
                            v60.wind = a153.on == true
                            return
                        end

                        if a152 == "Throw" then
                            local v179 = v60.wind == true or v61.wind ~= nil and 0.5 < v61.wind[1]
                            v60.wind = false
                            local v180 = Moves.throw(v155.kind, v179)
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v180
                            move = v180 and "throw" or ""
                            v21 = a154
                            local time = v180 and v180.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a152 == "Place" then
                            local v182 = Moves.place()
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v182
                            move = v182 and "place" or ""
                            v21 = a154
                            local time = v182 and v182.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a152 == "Use" then
                            v60.use = a153.on == true
                            v66 = a154

                            if a153.done then
                                Feel.knock(feel2, "laid", 1)
                                table.insert(v55, {0, "sparkle"})
                            end
                        elseif a152 == "Hurt" then
                            local v184
                            local clampedValue = math.clamp((tonumber(a153.amount) or 10) / Config.HURT.AT, 0.2, Config.HURT.MOST)
                            local knock = Feel.knock

                            if a153.blocked then
                                v184 = "block"
                            else
                                v184 = "hurt"
                            end

                            knock(feel2, v184, clampedValue)
                        end
                    end
                elseif not leftOut then
                    local v187 = Moves.hurl()
                    v35 = nil
                    v36 = nil

                    if move ~= "" then
                        alpha = 1
                        v50 = v49
                    end

                    v19 = v187
                    move = v187 and "hurl" or ""
                    v21 = a154
                    local time = v187 and v187.time or 1
                    moveTime = math.max(time, 0.05)
                    v23 = -1e-06
                    v26 = nil
                    v29 = -1
                    v31 = false
                    v32 = nil
                    table.clear(v33)
                end
            else
                if move == "swing" then
                    local lean = Moves.lean
                    local v190 = v19
                    local v191, v192 = lean(v190, v155.kind, a153.finisher == true)
                    a153.lean = {v191, v192}
                end

                if move == "swing" and v19 and 0 < (tonumber(a153.hits) or 1) then
                    local v193 = (a154 - v21) / moveTime
                    local stopFor = Moves.stopFor
                    local kind = v155.kind
                    local v196 = a153.finisher == true or a153.heavy == true
                    v27, v28 = stopFor(kind, v196)

                    if v193 < Moves.BLOW + 0.02 then
                        v26 = Moves.BLOW
                        return
                    end

                    if v193 < 0.5 then
                        v26 = v193
                    end
                end
            end
        elseif move == "reload" and a154 - v21 < moveTime * 0.98 then
            v35 = nil
            v36 = nil

            if move ~= "" then
                alpha = 1
                v50 = v49
            end

            v19 = nil
            move = ""
            v21 = a154
            moveTime = 1
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)
        end
    else
        local clampedValue = math.clamp((tonumber(a153.kick) or 6) / 8, 0.6, 1.5)
        Feel.shot(feel2, clampedValue)
        local v198 = Moves.shot(v155.kind)

        if move ~= "draw" then
            v35 = nil
            v36 = nil
            v19 = v198
            move = v198 and "shot" or ""
            v21 = a154
            local time = v198 and v198.time or 1
            moveTime = math.max(time, 0.05)
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)

            return
        end

        if v198 and v198.fx then
            for _, v201 in v198.fx do
                table.insert(v55, v201)
            end
        end
    end
end

local function running(a203)
    --[[
      name: running
      line: 426
      upvalues:
        v19 (ref,  index: 1)
        v31 (ref,  index: 2)
        v29 (ref,  index: 3)
        v30 (ref,  index: 4)
        v21 (ref,  index: 5)
        moveTime (ref,  index: 6)
        v26 (ref,  index: 7)
        v27 (ref,  index: 8)
        v32 (ref,  index: 9)
        v42 (copy, index: 10)
        Track (copy, index: 11)
    ]]
    if not v19 then
        return nil, 0
    end

    v31 = a203 < v29

    if v31 then
        return v19, v30
    end

    local v204 = (a203 - v21) / moveTime

    if v26 and v26 <= v204 then
        v30 = v26
        v29 = a203 + v27
        v21 = v29 - (v30 * moveTime)
        v32 = v29
        v26 = nil
        v31 = true

        return v19, v30
    end

    if not (1 <= v204) then
        return v19, v204
    end

    if v19.movers then
        for v205, mover in v19.movers do
            v42[v205] = Track.sample(mover, 1)
        end
    end

    return v19, 1
end

local function tell(a208, a209, a210)
    --[[
      name: tell
      line: 460
      upvalues:
        feel (ref,  index: 1)
        Track (copy, index: 2)
        v31 (ref,  index: 3)
        v33 (copy, index: 4)
        Feel (copy, index: 5)
        fx (copy, index: 6)
    ]]
    local feel2 = feel

    if a208.knocks then
        for _, v213 in Track.crossed(a208.knocks, a209, a210) do
            if v31 then
                table.insert(v33, v213)
            else
                Feel.knock(feel2, v213)
            end
        end
    end

    if a208.fx then
        for _, v215 in a208.fx do
            local v216 = v215[1]

            if a209 < v216 and v216 <= a210 then
                table.insert(fx, v215)
            end
        end
    end
end

local function spotOf(a218, a219, a220, a221)
    --[[
      name: spotOf
      line: 482
      upvalues:
        v18 (ref,  index: 1)
        v16 (ref,  index: 2)
        Arms (copy, index: 3)
        hands (copy, index: 4)
        movers (copy, index: 5)
        alpha2 (ref,  index: 6)
    ]]
    local v222 = v18
    local v223 = v16
    local holding = Arms.holding
    local newCFrame = CFrame.new
    local belt = hands.BELT
    local startValue = holding(a218, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)

    if a219 == "belt" then
        return startValue
    end

    if a219 == "muzzle" then
        return Arms.holding(a218, "Left", (a220 * CFrame.new(v222.muzzle + Vector3.new(-0.30000001192092896, 0.019999999552965164, -0.14000000059604645))) * CFrame.Angles(-1.3962634015954636, 0, 0), false)
    end

    if a219 == "over" then
        return Arms.holding(a218, "Left", (a220 * CFrame.new(v222.muzzle + Vector3.new(-0.11999999731779099, 0.05999999865889549, -0.41999998688697815))) * CFrame.Angles(-1.3962634015954636, 0, 0), false)
    end

    if a219 == "pan" and a221.pan then
        return Arms.holding(a218, "Left", (a220 * CFrame.new(a221.pan + Vector3.new(0.019999999552965164, 0.05999999865889549, 0.03999999910593033))) * CFrame.Angles(0, 0, -1.0471975511965976), false)
    end

    if a219 == "rod" then
        local v228 = a221.rod
            or v222.muzzle + Vector3.new(0, 0, (-math.max((movers.rod or 2.6) - 2, 0.25) * 0.8) * v222.muzzle.Magnitude)
        return Arms.fist(a218, "Left", (a220 * CFrame.new(v228)) * CFrame.Angles(1.5707963267948966, 0, 0), 30, 0)
    end

    if a219 == "string" and a221.string then
        return Arms.holding(a218, "Left", (a220 * CFrame.new(a221.string)) * CFrame.Angles(0, 0, 1.5707963267948966), false)
    end

    if a219 == "rail" then
        return Arms.holding(a218, "Left", a220 * CFrame.new((v222.muzzle * 0.45) + Vector3.new(-0.07999999821186066, 0.10000000149011612, 0)), false)
    end

    if not v222.support then
        local holding2 = Arms.holding
        local newCFrame2 = CFrame.new
        local around = hands.AROUND

        return startValue:Lerp(holding2(a218, "Left", a220 * newCFrame2((Vector3.new(around[1], around[2], around[3]))), false), alpha2)
    end

    if v223.gun then
        return (Arms.holding(a218, "Left", a220 * CFrame.new(v222.support), true))
    end

    return (Arms.fist(a218, "Left", a220 * CFrame.new(v222.support), 0, 0))
end

local function leftOn(a233, a234, a235, a236)
    --[[
      name: leftOn
      line: 520
      upvalues:
        v19 (ref,  index: 1)
        spotOf (copy, index: 2)
        Track (copy, index: 3)
        Config (copy, index: 4)
    ]]
    local v237 = v19

    if not v237 or not v237.left then
        return spotOf(a233, "hold", a234, a236)
    end

    local v238, v239, alpha = Track.between(v237.left, a235)
    local startValue = spotOf(a233, v238, a234, a236)
    local targetValue = spotOf(a233, v239, a234, a236)
    local v243 = math.sin(math.pi * alpha)
    local magnitude = (targetValue.Position - startValue.Position).Magnitude
    local cframe = CFrame.Angles(0, math.rad(Config.LEFT.TWIST) * v243 * math.min(magnitude * 2, 1), 0)
    local v246 = startValue:Lerp(targetValue, alpha) * cframe
    local arc = Config.LEFT.ARC

    return v246 + (Vector3.new(arc[1], arc[2], arc[3]) * (magnitude * v243))
end

local function wrapAngle(a249)
    --[[
      name: wrapAngle
      line: 533
    ]]
    return ((a249 + math.pi) % math.tau) - math.pi
end

local function posed(a251, a252: number)
    --[[
      name: posed
      line: 538
      upvalues:
        v16 (ref,  index: 1)
        v61 (copy, index: 2)
        Spring (copy, index: 3)
        v60 (copy, index: 4)
    ]]
    local poses = v16 and v16.poses
    if not poses then
        return a251
    end

    for v254, pose in poses do
        local v256

        if const v257 = v61[v254] then
            v256 = v257
        else
            v256 = {0, 0}
            v61[v254] = v256
        end

        local follow = Spring.follow
        local v259 = v256[1]
        local v260 = v256[2]
        local v261 = v60[v254] and 1 or 0
        local v262, v263 = follow(v259, v260, v261, 16, a252)
        v256[1] = v262
        v256[2] = v263

        if 0.001 < v256[1] then
            for index = 1, 6 do
                a251[index] += (pose[index] * v256[1])
            end
        end
    end

    return a251
end

local function bowFrame(bow, offset, a268: number, a269, bowFull)
    --[[
      name: bowFrame
      line: 560
      upvalues:
        shrink (copy, index: 1)
        v74 (ref,  index: 2)
        v16 (ref,  index: 3)
        v73 (copy, index: 4)
        v12 (copy, index: 5)
        Config (copy, index: 6)
        turned (copy, index: 7)
    ]]
    local vector3
    local pitch
    local drop
    local cant
    local v275 = bow.rest / shrink
    local v276 = bow.top - bow.bottom
    local v277 = v276 - Vector3.new(-0, -0, -1) * v276:Dot(Vector3.new(-0, -0, -1))
    local v278 = not (1e-04 < v277.Magnitude) and Vector3.new(0, 1, 0) or v277.Unit
    local v279 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v278:Cross(Vector3.new(0, 0, 1)), v278, Vector3.new(0, 0, 1))
    local v280 = v74
    local v281 = if bowFull and 0 < bowFull then bowFull / shrink else 1.9
    local v282 = v16

    if v282 and v282.nock then
        local nock = v282.nock
        vector3 = Vector3.new(nock[1], nock[2], nock[3])
    else
        vector3 = Vector3.new(0, -0.25, -0.41999998688697815)
    end

    local vector32 = Vector3.new(vector3.X, math.min(vector3.Y, (-v73 * v12) / a268), vector3.Z)
    local vector33 = vector32 + Vector3.new(0, 0, -v281)
    local v286 = -vector33.Z

    if v282 and v282.pitch then
        pitch = v282.pitch
    else
        pitch = 20
    end

    local v287 = math.rad(pitch) * (1 - v280)
    local v288 = CFrame.fromAxisAngle(Vector3.new(1, 0, 0), -v287)
    local worldSpaceVector = v288:VectorToWorldSpace(Vector3.new(-0, -0, -1))

    if v282 and v282.drop then
        drop = v282.drop
    else
        drop = 0.1
    end

    local v290 = Vector3.new(0, (-drop * v286) * (v12 / a268), 0.2) * (1 - v280)
    local v291 = vector32 + v288:VectorToWorldSpace(vector33 - vector32) + v290

    if v282 and v282.cant then
        cant = v282.cant
    else
        cant = 24
    end

    local v292 = math.rad(40 + ((cant - 40) * v280))
    local vector34 = Vector3.new(math.sin(v292), math.cos(v292), 0)
    local unit = (vector34 - (worldSpaceVector * vector34:Dot(worldSpaceVector))).Unit
    local v295 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit:Cross(-worldSpaceVector), unit, -worldSpaceVector) * v279:Inverse()
    local v296 = v291 + Vector3.new(offset[1], offset[2] - (Config.PUT.DOWN * a269), offset[3])

    return (CFrame.new(v296) * turned(offset[4], offset[5], offset[6])) * v295 * CFrame.new(-v275)
end

function v9.Step(a297)
    --[[
      name: Step
      line: 602
      upvalues:
        v15 (ref,  index: 1)
        v16 (ref,  index: 2)
        feel (ref,  index: 3)
        v18 (ref,  index: 4)
        clampedValue (ref,  index: 5)
        now (ref,  index: 6)
        v39 (ref,  index: 7)
        total (ref,  index: 8)
        fx (copy, index: 9)
        v55 (copy, index: 10)
        v60 (copy, index: 11)
        Moves (copy, index: 12)
        v66 (ref,  index: 13)
        Feel (copy, index: 14)
        running (copy, index: 15)
        share (ref,  index: 16)
        tell (copy, index: 17)
        v23 (ref,  index: 18)
        v32 (ref,  index: 19)
        v33 (copy, index: 20)
        v28 (ref,  index: 21)
        v19 (ref,  index: 22)
        move (ref,  index: 23)
        alpha (ref,  index: 24)
        Config (copy, index: 25)
        movers (copy, index: 26)
        v42 (copy, index: 27)
        Track (copy, index: 28)
        v44 (ref,  index: 29)
        v45 (ref,  index: 30)
        rootY (ref,  index: 31)
        raised (ref,  index: 32)
        v74 (ref,  index: 33)
        posed (copy, index: 34)
        carried (copy, index: 35)
        v31 (ref,  index: 36)
        moveTime (ref,  index: 37)
        v43 (copy, index: 38)
        v35 (ref,  index: 39)
        v62 (ref,  index: 40)
        v63 (ref,  index: 41)
        v64 (ref,  index: 42)
        v12 (copy, index: 43)
        v76 (ref,  index: 44)
        alpha2 (ref,  index: 45)
        v47 (ref,  index: 46)
        v48 (ref,  index: 47)
        Spring (copy, index: 48)
        turned (copy, index: 49)
        v24 (ref,  index: 50)
        v25 (ref,  index: 51)
        v75 (ref,  index: 52)
        bowFrame (copy, index: 53)
        v53 (ref,  index: 54)
        cframe (ref,  index: 55)
        leftOut (ref,  index: 56)
        v68 (ref,  index: 57)
        v69 (ref,  index: 58)
        v71 (copy, index: 59)
        v36 (ref,  index: 60)
        shrink (copy, index: 61)
    ]]
    local v298 = v15
    local v299 = v16
    local feel2 = feel
    local v301 = v18

    if not v298 or not v299 or not feel2 or not v301 then
        return nil
    end

    local blocked
    local steady
    local v304
    local v305 = math.clamp(a297.dt, 0.004166666666666667, 0.1)

    if clampedValue < 1 then
        local now2 = a297.now
        local now3 = now or a297.now
        local v308 = math.max(now2 - now3, 0)
        local v309 = math.min(v308 * clampedValue, 0.1)

        if 0 < v39 then
            local v310 = math.min(v39, v308, 0.016666666666666666)
            v309 += v310
            v39 -= v310
        end

        total += (v308 - v309)
        v305 = math.max(v309, 1e-04)
    end

    now = a297.now
    local v311 = a297.now - total
    table.clear(fx)
    table.move(v55, 1, #v55, 1, fx)
    table.clear(v55)
    local v312 = v60.use and (Moves.USE[v298.id] or Moves.USE[v298.kind])

    if v312 and v66 <= v311 then
        v66 = v311 + v312.every
        table.insert(fx, v312.fx)
        Feel.knock(feel2, "bite", 0.5)
    end

    local v313, v314 = running(v311)
    share = 0

    if v313 then
        tell(v313, v23, v314)
        v23 = v314

        if v32 and v32 <= v311 then
            v32 = nil

            for _, v316 in v33 do
                Feel.knock(feel2, v316)
            end

            table.clear(v33)
            Feel.knock(feel2, "blow", v28)
        end

        if 1 <= v314 then
            v19 = nil
            move = ""
            v314 = 0
            v313 = nil
        end

        share = v314
    end

    alpha *= math.exp(-Config.LEFT.FADE * v305)
    table.clear(movers)

    for v317, v318 in v42 do
        movers[v317] = v318
    end

    if v313 and v313.movers then
        for v319, mover in v313.movers do
            movers[v319] = Track.sample(mover, v314)
        end
    end

    local lookVector = a297.cam.LookVector
    local rotationY = math.atan2(-lookVector.X, -lookVector.Z)
    local v323 = math.asin((math.clamp(lookVector.Y, -1, 1)))
    local v324 = 0
    local v325 = 0

    if v44 and v45 then
        v324 = ((rotationY - v44) + math.pi) % math.tau - math.pi
        v325 = v323 - v45

        if 1.2 < math.abs(v324) or 1.2 < math.abs(v325) then
            v324 = 0
            v325 = 0
        end
    end

    v44 = rotationY
    v45 = v323
    local v326 = a297.vel
    if not v326 then
        local y
        local v328 = not rootY and 0 or (a297.rootY - rootY) / v305

        if not (150 < math.abs(v328)) then
            y = v328
        else
            y = 0
        end

        v326 = Vector3.new(0, y, 0)
    end

    rootY = a297.rootY
    local objectSpaceVector = CFrame.Angles(0, rotationY, 0):VectorToObjectSpace(v326)
    local aims = a297.aiming and v299.gun and move ~= "reload"
    local v331 = not v299.gun and 0.2 or Config.AIM.TIME
    local clampedValue2 = raised
    local v333 = if aims then v305 else -v305
    raised = math.clamp(clampedValue2 + (v333 / v331), 0, 1)
    blocked = if const wall = a297.wall then math.clamp((Config.WALL.FAR - wall) / (Config.WALL.FAR - Config.WALL.NEAR), 0, 1) else 0
    local step = Feel.step
    local v336 = {yaw = math.deg(v324), pitch = math.deg(v325), velocity = vector.create(objectSpaceVector.X, objectSpaceVector.Y, objectSpaceVector.Z), grounded = a297.grounded, crouched = a297.sliding, aims = aims, raised = raised, aim = feel2.pose.at[1]}

    if v299.bow then
        steady = math.clamp(v74, 0, 1)
    else
        steady = feel2.pose.at[1]
    end

    v336.steady = steady
    v336.phase = a297.bobPhase % math.tau
    local body = Moves.body
    local v338 = if move == "swing" and not v31 then math.min(v314 + (0 / moveTime), 1) else v314
    v336.goal = posed(carried(body(v313, v338, v43), v35, v314), v305)
    v336.strike = move == "swing"
    v336.still = v31
    local sprinting = a297.sliding and move ~= "reload"
    v336.sprinting = sprinting
    v336.blocked = blocked
    local v340 = step(feel2, v336, v305)
    local offset = v340.offset
    local v342 = Vector3.new(0, 0, 0)
    local vector3 = Vector3.new(0, 0, 0)
    local strain = Config.STRAIN
    local v345 = if v60.charge and v62 < v311 then math.clamp((v311 - v62) / math.max(v63 - v62, 0.05), 0, 1) * 0.7 + 0.3 else 0
    v64 += ((v345 - v64) * (1 - math.exp(-strain.RATE * v305)))

    if 0.001 < v64 then
        local function tremor(a347)
            --[[
              name: tremor
              line: 722
              upvalues:
                v311 (copy, index: 1)
                strain (copy, index: 2)
                v64 (ref,  index: 3)
            ]]
            return math.clamp(math.noise(v311 * strain.HZ, (a347 * 7.31) + 0.5, 0.41) * 2, -1, 1) * v64
        end

        local v348 = v64 * v64
        v342 = Vector3.new(math.clamp(math.noise(v311 * strain.HZ, 7.81, 0.41) * 2, -1, 1) * v64, math.clamp(math.noise(v311 * strain.HZ, 15.12, 0.41) * 2, -1, 1) * v64, (math.clamp(math.noise(v311 * strain.HZ, 22.43, 0.41) * 2, -1, 1) * v64) * 0.5) * strain.AT + Vector3.new(0, 1, 0) * (strain.SINK[1] * v348)
        vector3 = Vector3.new(((math.clamp(math.noise(v311 * strain.HZ, 29.74, 0.41) * 2, -1, 1) * v64) * strain.TURN) + (strain.SINK[2] * v348), (math.clamp(math.noise(v311 * strain.HZ, 37.05, 0.41) * 2, -1, 1) * v64 * strain.TURN) * 0.7, (math.clamp(math.noise(v311 * strain.HZ, 44.36, 0.41) * 2, -1, 1) * v64) * strain.TURN)
    end

    local v349 = v12 / math.tan((math.rad(math.clamp(a297.fov, 20, 110) / 2)))
    v76 = v349
    local vector32 = Vector3.new(v299.hip[1], v299.hip[2], v299.hip[3] * v349)
    local y = -v301.sightY

    if v299.cheek then
        v304 = math.max(v301.back - v299.cheek, 0.6)
    else
        v304 = v299.eye * v349
    end

    local vector33 = Vector3.new(0, y, -v304)
    local v353 = v340.aim[1]
    local v354 = v340.aim[2]

    if not v299.gun then
        v353 = 0
        v354 = 0
    end

    local arc = Config.AIM.ARC
    local v356 = math.sin(math.pi * v353)
    local v357 = math.sin(math.pi * v354)
    local sprint = Config.SPRINT
    local wall2 = Config.WALL
    local v360 = 1 - math.clamp(v353, 0, 1)
    alpha2 = 1 - v360
    local v361 = v340.sprint[1] * v360
    local v362 = v340.sprint[2] * v360
    local v363 = vector32 + ((vector33 - vector32) * v353) + Vector3.new((offset[1] + (arc[1] * v356)) + (sprint.at[1] * v361), ((offset[2] + (arc[2] * v356)) + (sprint.at[2] * v361)) - (v340.wall[1] * wall2.DOWN), (offset[3] + (arc[3] * v356)) + (sprint.at[3] * v361) + (v340.wall[1] * wall2.BACK)) + v342

    if not v299.gun then
        v363 = Vector3.new(v363.X, v363.Y, (math.min(v363.Z, -(v299.near or 0.85) * v349)))
    end

    local v364 = 1 - v354
    local follow = Spring.follow
    local v366 = v47
    local v367 = v48
    local v368 = a297.dropping and 1 or 0
    local v369, v370 = follow(v366, v367, v368, Config.PUT.RATE, v305)
    v47 = v369
    v48 = v370
    local v371 = v363 - Vector3.new(0, 1, 0) * (Config.PUT.DOWN * v47)
    local v372 = 0

    if v299.gun then
        local v373 = math.max(-v301.muzzle.Z, 0.5)
        local v374 = v299.tilt
            or math.deg((math.asin((math.clamp((v301.sightY - v301.muzzle.Y - (v299.front or 0.05)) / v373, -0.07, 0.07)))))
        v372 = v374
    end

    local v375 = CFrame.new(v371)
        * turned((((((((v299.turn[1] + v24) * v364) + (v372 * v353)) + offset[4]) + (arc[4] * v357)) + (sprint.turn[1] * v362)) - (v340.wall[2] * wall2.PITCH) - (v47 * Config.PUT.PITCH)) + vector3.X, ((((((v299.turn[2] + v25) * v364) + (0 * v353)) + offset[5]) + (arc[5] * v357)) + (sprint.turn[2] * v362)) + vector3.Y, (((v299.turn[3] * v364) + offset[6]) + (arc[6] * v357)) + (sprint.turn[3] * v362) + (v340.wall[2] * wall2.ROLL) + vector3.Z)

    if v299.gun then
        local v376 = math.atan(((v299.clear or 0.08) * v12) / v349) * math.clamp(v353, 0, 1)
        v375 = CFrame.Angles(-v376, 0, 0) * v375
    end

    if v299.bow and v15 and v15.bow then
        local follow2 = Spring.follow
        local v378 = v74
        local v379 = v75
        local v380 = v60.draw and 1 or 0
        v74, v75 = follow2(v378, v379, v380, 9, v305)
        v375 = bowFrame(v15.bow, offset, v349, v47, a297.bowFull)
    end

    v53 = v375
    local v381 = v299.hideItem == true

    if v313 and v313.hide then
        v381 = v381 or v313.hide[1] <= v314 and v314 < v313.hide[2]
    end

    local left = nil
    cframe = nil

    if v299.dual then
        if v313 and move == "hurl" and v313.leftHide and v313.leftHide[1] <= v314 and not leftOut then
            leftOut = true
            v68 = v311
            v69 = false
        end

        local body2 = Moves.body
        local v384 = v313 and v313.leftBody and {body = v313.leftBody} or nil
        local v385 = body2(v384, v314, v71)
        local v386 = if v313 then v36 else nil
        local v387 = carried(v385, v386, v314)
        local vector34 = Vector3.new((-v299.hip[1] - (offset[1] - v43[1])) + v387[1], ((v299.hip[2] + (offset[2] - v43[2])) + v387[2]) - (Config.PUT.DOWN * v47), (v299.hip[3] * v349 + (offset[3] - v43[3])) + v387[3])
        local vector35 = Vector3.new(vector34.X, vector34.Y, (math.min(vector34.Z, -(v299.near or 0.85) * v349)))
        cframe = CFrame.new(vector35) * turned(((v299.turn[1] + (offset[4] - v43[4])) + v387[4]) - (v47 * Config.PUT.PITCH), (-v299.turn[2] - (offset[5] - v43[5])) + v387[5], -v299.turn[3] - (offset[6] - v43[6]) + v387[6])
        local v390 = leftOut
            or v313 ~= nil and v313.leftHide ~= nil and v313.leftHide[1] <= v314 and v314 < v313.leftHide[2]

        if not v390 and not v299.hideItem then
            local cframe2 = cframe
            left = CFrame.new(cframe2.Position * shrink) * cframe2.Rotation
        end

        if v390 then
            cframe = nil
        end
    end

    return {left = left, frame = CFrame.new(v375.Position * shrink) * v375.Rotation, movers = movers, hidden = v381, fx = fx}
end

local function gripOf(a393, key: string)
    --[[
      name: gripOf
      line: 845
    ]]
    local weld = a393[key].hand.weld
    local part1 = weld.Part1
    local v397 = part1 and part1:FindFirstChild(key .. "GripAttachment")

    if part1 and v397 and v397:IsA("Attachment") then
        return (a393.root.CFrame * weld.C0) * weld.C1:Inverse() * v397.CFrame
    end

    return nil
end

local function armScale(a399)
    --[[
      name: armScale
      line: 858
      upvalues:
        shrink (copy, index: 1)
        Config (copy, index: 2)
        v16 (ref,  index: 3)
    ]]
    local v400
    local number = tonumber(a399.viewScale)

    if number and 0 < number then
        v400 = math.clamp(number / shrink, 0.3, 0.8)
    else
        v400 = Config.HANDS.ARM_SCALE
    end

    local v402 = v16

    if v402 and (v402.gun or v402.bow) then
        return (math.min(v400, 0.42))
    end

    return v400
end

function v9.Draw(parent: Instance?, a404, a405, a406, a407)
    --[[
      name: Draw
      line: 866
      upvalues:
        v16 (ref,  index: 1)
        v18 (ref,  index: 2)
        v15 (ref,  index: 3)
        Arms (copy, index: 4)
        shrink (copy, index: 5)
        Config (copy, index: 6)
        v53 (ref,  index: 7)
        movers (copy, index: 8)
        v49 (ref,  index: 9)
        v76 (ref,  index: 10)
        cframe2 (copy, index: 11)
        turned (copy, index: 12)
        cframe (ref,  index: 13)
        hands (copy, index: 14)
        alpha2 (ref,  index: 15)
        leftOn (copy, index: 16)
        share (ref,  index: 17)
        v50 (ref,  index: 18)
        alpha (ref,  index: 19)
        v19 (ref,  index: 20)
        gripOf (copy, index: 21)
        part2 (ref,  index: 22)
        color (copy, index: 23)
    ]]
    local v408 = v16
    local v409 = v18

    if not v408 or not v409 or a405 ~= v15 then
        Arms.hideAll()
        return
    end

    local v410
    local v411
    local v412
    local v413 = Arms.of(a406)
    if not v413 then
        return
    end

    local resize = Arms.resize
    local number = tonumber(a405.viewScale)

    if number and 0 < number then
        v410 = math.clamp(number / shrink, 0.3, 0.8)
    else
        v410 = Config.HANDS.ARM_SCALE
    end

    local v416 = v16

    if not v416 or not v416.gun and not v416.bow then
        v411 = v410
    else
        v411 = math.min(v410, 0.42)
    end

    resize(v413, v411)
    local v417 = {}
    local v418 = a404 * CFrame.new(v53.Position * shrink) * v53.Rotation

    if a405.pan then
        v417.pan = v418:PointToObjectSpace(a405.pan.WorldPosition) / shrink
    end

    local part, worldSpaceFwd, size, position, v423
    local v424
    local v425, v426 = false, false
    local rod = a405.rod

    if rod and rod.part then
        part = rod.part
        worldSpaceFwd = a405.handle.CFrame:VectorToWorldSpace(rod.fwd)
        size = part.Size
        local x = size.X

        if not (size.Y <= x) then
            v425 = true
        else
            local x2 = size.X

            if not (size.Z <= x2) then
                v425 = true
            else
                v424 = part.CFrame.RightVector
                v426 = true
            end
        end
    end

    if v425 then
        local y = size.Y

        if not (size.Z <= y) then
            v424 = part.CFrame.LookVector
        else
            v424 = part.CFrame.UpVector
        end

        v426 = true
    end

    if v426 then
        local v431
        local v432 = math.max(size.X, size.Y, size.Z) / 2
        position = part.Position
        v423 = v424 * v432

        if not (0 <= v424:Dot(worldSpaceFwd)) then
            v431 = -1
        else
            v431 = 1
        end

        v417.rod = v418:PointToObjectSpace(position + (v423 * v431)) / shrink
    end

    if const xbow = a405.xbow then
        local string = movers.string or 0
        v417.string = xbow.nut:Lerp(xbow.brace, string) / shrink
    end

    if v408.bow then
        v49 = Arms.fist(v413, "Left", v53, 8, -6)
        local v435 = not a407 and Vector3.new(0, 0, 0) or (v53 * CFrame.new(a407 / shrink)).Position
        local v436 = v435 - Vector3.new(-0.10000000149011612, 0.550000011920929, 0) * (1 - math.clamp(((-v435.Z / v76) - 0.25) / 0.85, 0, 1))

        if a407 then
            v412 = Arms.fist(v413, "Right", CFrame.new(v436) * v53.Rotation, 0, 0)
        else
            v412 = Arms.fist(v413, "Right", cframe2 * v53.Rotation, 0, 0)
        end
    elseif v408.onLeft then
        local onLeft = v408.onLeft
        v49 = Arms.fist(v413, "Left", v53 * turned(onLeft[1], onLeft[2], onLeft[3]), 0, 0)
        local v438 = v53.Position - Vector3.new(v408.hip[1], v408.hip[2], v408.hip[3] * v76)
        v412 = Arms.fist(v413, "Right", CFrame.new(Vector3.new(0.6200000047683716, -0.7799999713897705, -1.149999976158142) + (v438 * 0.4)) * CFrame.Angles(-0.4363323129985824, 0.17453292519943295, 0), 0, 0)
    elseif v408.fists then
        v412 = Arms.fist(v413, "Right", v53, 0, 0)

        if const cframe3 = cframe then
            v49 = Arms.fist(v413, "Left", cframe3, 0, 0)
        else
            local holding = Arms.holding
            local newCFrame = CFrame.new
            local belt = hands.BELT
            v49 = holding(v413, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)
        end
    elseif v408.dual then
        v412 = Arms.holding(v413, "Right", v53, false)

        if const cframe4 = cframe then
            v49 = Arms.fist(v413, "Left", cframe4, 0, 0)
        else
            local holding = Arms.holding
            local newCFrame = CFrame.new
            local belt = hands.BELT
            v49 = holding(v413, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)
        end
    else
        local v447

        if not v408.aimRight or not (0 < alpha2) then
            v447 = v53
        else
            local v448 = v53
            local newCFrame = CFrame.new
            local aimRight = v408.aimRight
            v447 = v448 * newCFrame(Vector3.new(aimRight[1], aimRight[2], aimRight[3]) * alpha2)
        end

        v412 = Arms.holding(v413, "Right", v447, false)
        v49 = leftOn(v413, v53, share, v417):Lerp(v50, alpha)
    end

    v413.model.Parent = parent
    local v451 = v408.left
    local lsh = movers.lsh
    local v453 = v19

    if lsh and 0 < lsh and v453 and v453.leftFrom and v408.left then
        local left = v408.left
        local leftFrom = v453.leftFrom
        v451 = {left[1] + ((leftFrom[1] - left[1]) * lsh), left[2] + ((leftFrom[2] - left[2]) * lsh), left[3] + ((leftFrom[3] - left[3]) * lsh)}
    end

    Arms.draw(v413, a404, v412, v49, nil, v408.shoulder, shrink, v451)

    if v408.fists and not v408.hideItem then
        local v456 = gripOf(v413, "Right")

        if v456 and a405.model then
            a405.model:PivotTo(v456 * a405.gripInv * a405.pivotRel)
        end

        local leftFist = a405.leftFist
        local v458 = gripOf(v413, "Left")

        if leftFist and v458 then
            leftFist.part.CFrame = v458 * leftFist.rel

            for _, v460 in leftFist.extra do
                v460.part.CFrame = leftFist.part.CFrame * v460.rel
            end
        end
    end

    if 0.01 < (movers.rod or 0) and not a405.rod then
        local handsRamrod = part2
        if not handsRamrod then
            handsRamrod = Instance.new("Part")
            handsRamrod.Name = "HandsRamrod"
            handsRamrod.Shape = Enum.PartType.Cylinder
            handsRamrod.Anchored = true
            handsRamrod.CanCollide = false
            handsRamrod.CanQuery = false
            handsRamrod.CanTouch = false
            handsRamrod.CastShadow = false
            handsRamrod.Material = Enum.Material.Wood
            handsRamrod.Color = color
            part2 = handsRamrod
        end

        local x = 0.8 * v409.muzzle.Magnitude
        local position2 = (v49 * CFrame.new(v413.Left.grip)).Position
        local worldSpaceVector = v53:VectorToWorldSpace(Vector3.new(0, 0, 1))
        local v465 = position2 + worldSpaceVector * ((x / 2) - 0.05)
        local v466 = CFrame.fromMatrix(v465 * shrink, worldSpaceVector, worldSpaceVector:Cross(Vector3.new(1, 0, 0)).Unit)
        handsRamrod.Size = Vector3.new(x, 0.05, 0.05) * shrink
        handsRamrod.CFrame = a404 * v466
        handsRamrod.Parent = parent

        return
    end

    if part2 then
        part2.Parent = nil
    end
end

function v9.Hide()
    --[[
      name: Hide
      line: 989
      upvalues:
        Arms (copy, index: 1)
        part2 (ref,  index: 2)
    ]]
    Arms.hideAll()

    if part2 then
        part2.Parent = nil
    end
end

function v9.Start()
    --[[
      name: Start
      line: 996
      upvalues:
        Arms (copy, index: 1)
    ]]
    Arms.start()
    Arms.of(nil)
end

function v9.ReleaseIn(a467)
    --[[
      name: ReleaseIn
      line: 1002
      upvalues:
        total (ref, index: 1)
        v19 (ref, index: 2)
        move (ref, index: 3)
        v21 (ref, index: 4)
        moveTime (ref, index: 5)
    ]]
    a467 -= total
    local v468 = v19

    return if not v468 or move ~= "throw" and move ~= "place" and move ~= "hurl" then 0 elseif const v469 = v468.loose
        or v468.hide and v468.hide[1] then (math.max(0, (v21 + (v469 * moveTime)) - a467)) else 0
end

function v9.Throwing(a470)
    --[[
      name: Throwing
      line: 1013
      upvalues:
        v9 (copy, index: 1)
    ]]
    return 0 < v9.ReleaseIn(a470)
end

function v9.SetLeftOut(a471, a472)
    --[[
      name: SetLeftOut
      line: 1019
      upvalues:
        total (ref,  index: 1)
        v69 (ref,  index: 2)
        leftOut (ref,  index: 3)
        move (ref,  index: 4)
        v68 (ref,  index: 5)
        Moves (copy, index: 6)
        v35 (ref,  index: 7)
        v36 (ref,  index: 8)
        alpha (ref,  index: 9)
        v50 (ref,  index: 10)
        v49 (ref,  index: 11)
        v19 (ref,  index: 12)
        v21 (ref,  index: 13)
        moveTime (ref,  index: 14)
        v23 (ref,  index: 15)
        v26 (ref,  index: 16)
        v29 (ref,  index: 17)
        v31 (ref,  index: 18)
        v32 (ref,  index: 19)
        v33 (copy, index: 20)
    ]]
    local v473 = a472 - total

    if a471 then
        v69 = true

        if not leftOut and move ~= "hurl" then
            leftOut = true
            v68 = v473
        end
    elseif leftOut and move ~= "hurl" and (v69 or 1 < v473 - v68) then
        leftOut = false
        v69 = false
        local v474 = Moves.catch()
        v35 = nil
        v36 = nil

        if move ~= "" then
            alpha = 1
            v50 = v49
        end

        v19 = v474
        move = v474 and "catch" or ""
        v21 = v473
        local time = v474 and v474.time or 1
        moveTime = math.max(time, 0.05)
        v23 = -1e-06
        v26 = nil
        v29 = -1
        v31 = false
        v32 = nil
        table.clear(v33)
    end
end

function v9.State()
    --[[
      name: State
      line: 1033
      upvalues:
        v18 (ref,  index: 1)
        Arms (copy, index: 2)
        v15 (ref,  index: 3)
        move (ref,  index: 4)
        share (ref,  index: 5)
        moveTime (ref,  index: 6)
        v31 (ref,  index: 7)
        v26 (ref,  index: 8)
        total (ref,  index: 9)
        raised (ref,  index: 10)
        parts (copy, index: 11)
        v24 (ref,  index: 12)
        v25 (ref,  index: 13)
        v53 (ref,  index: 14)
        v34 (ref,  index: 15)
        leftOut (ref,  index: 16)
        v19 (ref,  index: 17)
    ]]
    local v476 = v18
    local v477 = Arms.of(nil)
    local v478 = {}
    v478.kind = v15 and v15.kind
    v478.move = move
    v478.share = share
    v478.moveTime = moveTime
    v478.stopping = v31
    v478.stopAt = v26
    v478.clock = os.clock() - total
    v478.muzzle = v476 and {v476.muzzle.X, v476.muzzle.Y, v476.muzzle.Z}
    v478.support = v476 and v476.support and {v476.support.X, v476.support.Y, v476.support.Z}
    v478.sightY = v476 and v476.sightY
    v478.raised = raised
    v478.back = v476 and v476.back
    v478.parts = parts
    v478.hipTurn = {v24, v25}
    v478.arms = v477 ~= nil
    v478.gun = {v53.X, v53.Y, v53.Z}
    v478.frame = v53
    v478.up = {v53.UpVector.X, v53.UpVector.Y, v53.UpVector.Z}
    v478.armScale = v477 and v477.scale
    v478.step = v34
    v478.leftOut = leftOut
    v478.lefty = v19 ~= nil and v19.leftBody ~= nil
    return v478
end

v9.SetHold = Holds.set

function v9.TryBlow(tryBody)
    --[[
      name: TryBlow
      line: 1066
      upvalues:
        Moves (copy, index: 1)
    ]]
    Moves.tryBody = tryBody
end

v9.BLOW = Moves.BLOW

function v9.SwingShare()
    --[[
      name: SwingShare
      line: 1072
      upvalues:
        move (ref, index: 1)
        share (ref, index: 2)
    ]]
    if move == "swing" then
        return share
    end

    return nil
end

function v9.Lost()
    --[[
      name: Lost
      line: 1077
      upvalues:
        total (ref, index: 1)
    ]]
    return total
end

function v9.SetClock(a480: number, a481)
    --[[
      name: SetClock
      line: 1082
      upvalues:
        clampedValue (ref, index: 1)
        v39 (ref, index: 2)
    ]]
    clampedValue = math.clamp(a480, 0, 1)

    if not (1 <= clampedValue) then
        v39 += math.max((a481 or 0), 0)
    else
        v39 = 0
    end
end

return v9