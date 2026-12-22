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
local count = 0
local v63 = 0
local leftOut = false
local v65 = 0
local v66 = false
local cframe = nil
local v68 = {0, 0, 0, 0, 0, 0}
local cframe2 = CFrame.new(0.55, -1.15, -0.55)
local v70 = 0.13 / shrink
local v71 = 0
local v72 = 0
local v73 = 1

local function vec3(a75)
    --[[
      name: vec3
      line: 160
    ]]
    return (Vector3.new(a75[1], a75[2], a75[3]))
end

local function turned(a77, a78, a79)
    --[[
      name: turned
      line: 164
    ]]
    return CFrame.Angles(0, math.rad(a78), 0) * CFrame.Angles(math.rad(a77), 0, 0) * CFrame.Angles(0, 0, (math.rad(a79)))
end

function v9.Owns(a80, a81)
    --[[
      name: Owns
      line: 169
      upvalues:
        Holds (copy, index: 1)
    ]]
    return Holds.get(a80, a81) ~= nil
end

function v9.Len(a82, a83)
    --[[
      name: Len
      line: 174
      upvalues:
        Holds (copy, index: 1)
        shrink (copy, index: 2)
    ]]
    return if const v84 = Holds.get(a82, a83) then v84.len * shrink else nil
end

local function canonicalOf(a86)
    --[[
      name: canonicalOf
      line: 180
    ]]
    return a86.model:GetPivot() * (a86.norm * a86.gripInv * a86.pivotRel):Inverse()
end

local function measure(a88, a89)
    --[[
      name: measure
      line: 184
      upvalues:
        shrink (copy, index: 1)
        parts (copy, index: 2)
    ]]
    local v90 = a88.model:GetPivot() * (a88.norm * a88.gripInv * a88.pivotRel):Inverse()

    local function at(a92)
        --[[
          name: at
          line: 186
          upvalues:
            v90 (copy, index: 1)
            shrink (copy, index: 2)
        ]]
        if a92 then
            return v90:PointToObjectSpace(a92.WorldPosition) / shrink
        end

        return nil
    end

    local v94 = if const muzzle = a88.muzzle then v90:PointToObjectSpace(muzzle.WorldPosition) / shrink else nil

    if not v94 then
        v94 = if const tipAtt = a88.tipAtt then v90:PointToObjectSpace(tipAtt.WorldPosition) / shrink else nil
    end

    if not v94 then
        local boundingBox, v97 = a88.model:GetBoundingBox()
        local v98 = v90:PointToObjectSpace(boundingBox.Position) / shrink
        v94 = if a89.gun then Vector3.new(0, v98.Y, (-v97.Magnitude / shrink) * 0.5) else Vector3.new(0, (v97.Magnitude / shrink) * 0.5, 0)
    end

    local muzzle2 = v94
    local support = a89.support
    local v101 = math.max(muzzle2.Y, 0)
    local back = 0
    table.clear(parts)

    for _, descendant in a88.model:GetDescendants() do
        if descendant:IsA("BasePart") then
            if descendant.Transparency < 0.95 and descendant:GetAttribute("OffHand") ~= true then
                local v105 = v90:ToObjectSpace(descendant.CFrame)
                local v106 = descendant.Size / 2
                local v107 = Vector3.new(1e+09, 1e+09, 1e+09)
                local v108 = Vector3.new(-1e+09, -1e+09, -1e+09)

                for _, v110 in {-1, 1} do
                    for _, v112 in {-1, 1} do
                        for _, v114 in {-1, 1} do
                            local v115 = v105 * Vector3.new(v110 * v106.X, v112 * v106.Y, v114 * v106.Z) / shrink
                            v107 = v107:Min(v115)
                            v108 = v108:Max(v115)
                        end
                    end
                end

                v101 = math.max(v101, v108.Y)
                back = math.max(back, v108.Z)
                table.insert(parts, string.format("%s y%.2f..%.2f z%.2f..%.2f x%.2f..%.2f", descendant.Name, v107.Y, v108.Y, v107.Z, v108.Z, v107.X, v108.X))
            end
        end
    end

    local v116 = {muzzle = muzzle2, support = if support then muzzle2 * support[1] - Vector3.new(0, support[2], 0) else nil}
    v116.sightY = v101 + a89.sight
    v116.back = back
    return v116
end

local function newFeel(a118, a119)
    --[[
      name: newFeel
      line: 229
      upvalues:
        feel (ref,  index: 1)
        Feel (copy, index: 2)
        Config (copy, index: 3)
    ]]
    local newFeel = Feel.new
    local kick = a118.kick
    local weight = a118.weight
    local v123 = not a118.gun and 0.2 or Config.AIM.TIME
    feel = newFeel(kick, weight, v123, a119)
end

local function start(a125: string, a126, a127, clampedValue: number)
    --[[
      name: start
      line: 233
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

    if a125 == "swing" and move == "swing" and v19 then
        local v129 = if not (a127 < v29) then math.clamp((a127 - v21) / moveTime, 0, 1) else v30
        v35 = Moves.body(v19, v129, {})

        if v19.leftBody then
            v36 = Moves.body({body = v19.leftBody}, v129, {})
        end
    end

    if move ~= "" and a125 ~= "shot" then
        alpha = 1
        v50 = v49
    end

    v19 = a126
    move = not a126 and "" or a125
    v21 = a127
    local v130 = clampedValue or a126 and a126.time or 1
    moveTime = math.max(v130, 0.05)
    v23 = -1e-06
    v26 = nil
    v29 = -1
    v31 = false
    v32 = nil
    table.clear(v33)
end

local function carried(a132, a133, a134)
    --[[
      name: carried
      line: 255
      upvalues:
        move (ref, index: 1)
    ]]
    if a133 and move == "swing" and a134 < 0.12 then
        local v135 = a134 / 0.12
        local v136 = 1 - v135 * v135 * (3 - (v135 * 2))
        a132[1] += (a133[1] * v136)
        a132[2] += (a133[2] * v136)
        a132[3] += (a133[3] * v136)
        a132[4] += (a133[4] * v136)
        a132[5] += (a133[5] * v136)
        a132[6] += (a133[6] * v136)
    end

    return a132
end

function v9.Begin(a137, a138)
    --[[
      name: Begin
      line: 267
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
        leftOut (ref,  index: 37)
        cframe (ref,  index: 38)
        v44 (ref,  index: 39)
        v45 (ref,  index: 40)
        v56 (ref,  index: 41)
        rootY (ref,  index: 42)
        fx (copy, index: 43)
    ]]
    a138 -= total
    v15 = a137
    local v139 = Holds.get(a137.kind, a137.id)
    v16 = v139

    if not v139 then
        return
    end

    v18 = measure(a137, v139)
    local v140 = v18
    v24 = 0
    v25 = 0

    if v139.gun then
        v24, v25 = Hip.turn(vector.create(v139.hip[1], v139.hip[2], v139.hip[3]), v140.muzzle.Y)
    end

    table.clear(v42)

    for v141, v142 in Moves.rest do
        v42[v141] = v142
    end

    local v143 = Moves.draw(a137.kind, a138)
    Moves.body(v143, 0, v43)
    local newFeel = Feel.new
    local kick = v139.kick
    local weight = v139.weight
    local v147 = not v139.gun and 0.2 or Config.AIM.TIME
    feel = newFeel(kick, weight, v147, v43)
    v35 = nil
    v36 = nil

    if move ~= "" then
        alpha = 1
        v50 = v49
    end

    v19 = v143
    move = v143 and "draw" or ""
    v21 = a138
    local time = v143 and v143.time or 1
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
      line: 298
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

function v9.Event(a149, a150, a151)
    --[[
      name: Event
      line: 307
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
        v61 (copy, index: 30)
        v63 (ref,  index: 31)
        Config (copy, index: 32)
    ]]
    a151 -= total
    local v152 = v15
    local feel2 = feel

    if not v152 or not feel2 then
        return
    end

    if a149 ~= "Fire" then
        if a149 == "Reload" then
            local v154 = math.max(0.2, (tonumber(a150.time) or 1.2))
            local v155 = Moves.reload(v152.kind, a151)
            v35 = nil
            v36 = nil

            if move ~= "" then
                alpha = 1
                v50 = v49
            end

            v19 = v155
            move = v155 and "reload" or ""
            v21 = a151
            local v156 = v154 or v155 and v155.time or 1
            moveTime = math.max(v156, 0.05)
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)

            return
        end

        if a149 ~= "ReloadEnd" then
            if a149 == "Swing" then
                local v157
                count += 1
                local number = tonumber(a150.hitDelay) or 0.12
                local v159 = tonumber(a150.step) or count
                v34 = v159

                if v16.dual then
                    local dual = Moves.dual
                    local kind = v152.kind
                    local finisher = a150.finisher == true
                    local v163 = a150.oneHanded == true or leftOut
                    v157 = dual(kind, v159, finisher, v163)
                else
                    v157 = Moves.swing(v152.kind, v159, a150.finisher == true)
                end

                start("swing", v157, a151, (math.clamp(number / Moves.BLOW, 0.36, 0.9)))

                return
            end

            if a149 ~= "Struck" then
                if a149 == "Heavy" then
                    v60.charge = false
                    local number = tonumber(a150.hitDelay) or 0.16
                    start("swing", Moves.heavy(v152.kind), a151, (math.clamp(number / Moves.BLOW, 0.45, 1)))

                    return
                end

                if a149 == "Lunge" then
                    v60.charge = false
                    local v165 = if v16.fists then Moves.dash() else Moves.lunge(v152.kind)
                    start("swing", v165, a151, (math.clamp((tonumber(a150.time) or 0.25) + 0.3, 0.4, 1)))

                    return
                end

                if a149 ~= "Hurl" then
                    if a149 == "Catch" then
                        if leftOut or move == "hurl" then
                            leftOut = false
                            local v166 = Moves.catch()
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v166
                            move = v166 and "catch" or ""
                            v21 = a151
                            local time = v166 and v166.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)
                        end
                    else
                        if a149 == "Draw" then
                            v60.draw = a150.on == true
                            return
                        end

                        if a149 == "Release" then
                            v60.draw = false
                            Feel.knock(feel2, "twang", (math.clamp(tonumber(a150.charge) or 1, 0.3, 1)))
                            local v168 = Moves.release(not v16.bow)
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v168
                            move = v168 and "release" or ""
                            v21 = a151
                            local time = v168 and v168.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a149 == "Charge" then
                            v60.charge = a150.on == true
                            return
                        end

                        if a149 == "Block" then
                            v60.block = a150.on == true
                            return
                        end

                        if a149 == "Parry" then
                            v60.parry = a150.on == true
                            return
                        end

                        if a149 == "Parried" then
                            v60.parry = false
                            Feel.knock(feel2, "block", 1.2)
                            table.insert(v55, {0, "block_spark", "Katana_Parry"})

                            return
                        end

                        if a149 == "Windup" then
                            v60.wind = a150.on == true
                            return
                        end

                        if a149 == "Throw" then
                            local v170 = v60.wind == true or v61.wind ~= nil and 0.5 < v61.wind[1]
                            v60.wind = false
                            local v171 = Moves.throw(v152.kind, v170)
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v171
                            move = v171 and "throw" or ""
                            v21 = a151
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

                        if a149 == "Place" then
                            local v173 = Moves.place()
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v173
                            move = v173 and "place" or ""
                            v21 = a151
                            local time = v173 and v173.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a149 == "Use" then
                            v60.use = a150.on == true
                            v63 = a151

                            if a150.done then
                                Feel.knock(feel2, "laid", 1)
                                table.insert(v55, {0, "sparkle"})
                            end
                        elseif a149 == "Hurt" then
                            local v175
                            local clampedValue = math.clamp((tonumber(a150.amount) or 10) / Config.HURT.AT, 0.2, Config.HURT.MOST)
                            local knock = Feel.knock

                            if a150.blocked then
                                v175 = "block"
                            else
                                v175 = "hurt"
                            end

                            knock(feel2, v175, clampedValue)
                        end
                    end
                elseif not leftOut then
                    local v178 = Moves.hurl()
                    v35 = nil
                    v36 = nil

                    if move ~= "" then
                        alpha = 1
                        v50 = v49
                    end

                    v19 = v178
                    move = v178 and "hurl" or ""
                    v21 = a151
                    local time = v178 and v178.time or 1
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
                    local v181 = v19
                    local v182, v183 = lean(v181, v152.kind, a150.finisher == true)
                    a150.lean = {v182, v183}
                end

                if move == "swing" and v19 and 0 < (tonumber(a150.hits) or 1) then
                    local v184 = (a151 - v21) / moveTime
                    local stopFor = Moves.stopFor
                    local kind = v152.kind
                    local v187 = a150.finisher == true or a150.heavy == true
                    v27, v28 = stopFor(kind, v187)

                    if v184 < Moves.BLOW + 0.02 then
                        v26 = Moves.BLOW
                        return
                    end

                    if v184 < 0.5 then
                        v26 = v184
                    end
                end
            end
        elseif move == "reload" and a151 - v21 < moveTime * 0.98 then
            v35 = nil
            v36 = nil

            if move ~= "" then
                alpha = 1
                v50 = v49
            end

            v19 = nil
            move = ""
            v21 = a151
            moveTime = 1
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)
        end
    else
        local clampedValue = math.clamp((tonumber(a150.kick) or 6) / 8, 0.6, 1.5)
        Feel.shot(feel2, clampedValue)
        local v189 = Moves.shot(v152.kind)

        if move ~= "draw" then
            v35 = nil
            v36 = nil
            v19 = v189
            move = v189 and "shot" or ""
            v21 = a151
            local time = v189 and v189.time or 1
            moveTime = math.max(time, 0.05)
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)

            return
        end

        if v189 and v189.fx then
            for _, v192 in v189.fx do
                table.insert(v55, v192)
            end
        end
    end
end

local function running(a194)
    --[[
      name: running
      line: 414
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

    v31 = a194 < v29

    if v31 then
        return v19, v30
    end

    local v195 = (a194 - v21) / moveTime

    if v26 and v26 <= v195 then
        v30 = v26
        v29 = a194 + v27
        v21 = v29 - (v30 * moveTime)
        v32 = v29
        v26 = nil
        v31 = true

        return v19, v30
    end

    if not (1 <= v195) then
        return v19, v195
    end

    if v19.movers then
        for v196, mover in v19.movers do
            v42[v196] = Track.sample(mover, 1)
        end
    end

    return v19, 1
end

local function tell(a199, a200, a201)
    --[[
      name: tell
      line: 448
      upvalues:
        feel (ref,  index: 1)
        Track (copy, index: 2)
        v31 (ref,  index: 3)
        v33 (copy, index: 4)
        Feel (copy, index: 5)
        fx (copy, index: 6)
    ]]
    local feel2 = feel

    if a199.knocks then
        for _, v204 in Track.crossed(a199.knocks, a200, a201) do
            if v31 then
                table.insert(v33, v204)
            else
                Feel.knock(feel2, v204)
            end
        end
    end

    if a199.fx then
        for _, v206 in a199.fx do
            local v207 = v206[1]

            if a200 < v207 and v207 <= a201 then
                table.insert(fx, v206)
            end
        end
    end
end

local function spotOf(a209, a210, a211, a212)
    --[[
      name: spotOf
      line: 470
      upvalues:
        v18 (ref,  index: 1)
        v16 (ref,  index: 2)
        Arms (copy, index: 3)
        hands (copy, index: 4)
        movers (copy, index: 5)
        alpha2 (ref,  index: 6)
    ]]
    local v213 = v18
    local v214 = v16
    local holding = Arms.holding
    local newCFrame = CFrame.new
    local belt = hands.BELT
    local startValue = holding(a209, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)

    if a210 == "belt" then
        return startValue
    end

    if a210 == "muzzle" then
        return Arms.holding(a209, "Left", (a211 * CFrame.new(v213.muzzle + Vector3.new(-0.30000001192092896, 0.019999999552965164, -0.14000000059604645))) * CFrame.Angles(-1.3962634015954636, 0, 0), false)
    end

    if a210 == "over" then
        return Arms.holding(a209, "Left", (a211 * CFrame.new(v213.muzzle + Vector3.new(-0.11999999731779099, 0.05999999865889549, -0.41999998688697815))) * CFrame.Angles(-1.3962634015954636, 0, 0), false)
    end

    if a210 == "pan" and a212.pan then
        return Arms.holding(a209, "Left", (a211 * CFrame.new(a212.pan + Vector3.new(0.019999999552965164, 0.05999999865889549, 0.03999999910593033))) * CFrame.Angles(0, 0, -1.0471975511965976), false)
    end

    if a210 == "rod" then
        local v219 = a212.rod
            or v213.muzzle + Vector3.new(0, 0, (-math.max((movers.rod or 2.6) - 2, 0.25) * 0.8) * v213.muzzle.Magnitude)
        return Arms.fist(a209, "Left", (a211 * CFrame.new(v219)) * CFrame.Angles(1.5707963267948966, 0, 0), 30, 0)
    end

    if a210 == "string" and a212.string then
        return Arms.holding(a209, "Left", (a211 * CFrame.new(a212.string)) * CFrame.Angles(0, 0, 1.5707963267948966), false)
    end

    if a210 == "rail" then
        return Arms.holding(a209, "Left", a211 * CFrame.new((v213.muzzle * 0.45) + Vector3.new(-0.07999999821186066, 0.10000000149011612, 0)), false)
    end

    if not v213.support then
        local holding2 = Arms.holding
        local newCFrame2 = CFrame.new
        local around = hands.AROUND

        return startValue:Lerp(holding2(a209, "Left", a211 * newCFrame2((Vector3.new(around[1], around[2], around[3]))), false), alpha2)
    end

    if v214.gun then
        return (Arms.holding(a209, "Left", a211 * CFrame.new(v213.support), true))
    end

    return (Arms.fist(a209, "Left", a211 * CFrame.new(v213.support), 0, 0))
end

local function leftOn(a224, a225, a226, a227)
    --[[
      name: leftOn
      line: 508
      upvalues:
        v19 (ref,  index: 1)
        spotOf (copy, index: 2)
        Track (copy, index: 3)
        Config (copy, index: 4)
    ]]
    local v228 = v19

    if not v228 or not v228.left then
        return spotOf(a224, "hold", a225, a227)
    end

    local v229, v230, alpha = Track.between(v228.left, a226)
    local startValue = spotOf(a224, v229, a225, a227)
    local targetValue = spotOf(a224, v230, a225, a227)
    local v234 = math.sin(math.pi * alpha)
    local magnitude = (targetValue.Position - startValue.Position).Magnitude
    local cframe = CFrame.Angles(0, math.rad(Config.LEFT.TWIST) * v234 * math.min(magnitude * 2, 1), 0)
    local v237 = startValue:Lerp(targetValue, alpha) * cframe
    local arc = Config.LEFT.ARC

    return v237 + (Vector3.new(arc[1], arc[2], arc[3]) * (magnitude * v234))
end

local function wrapAngle(a240)
    --[[
      name: wrapAngle
      line: 521
    ]]
    return ((a240 + math.pi) % math.tau) - math.pi
end

local function posed(a242, a243: number)
    --[[
      name: posed
      line: 526
      upvalues:
        v16 (ref,  index: 1)
        v61 (copy, index: 2)
        Spring (copy, index: 3)
        v60 (copy, index: 4)
    ]]
    local poses = v16 and v16.poses
    if not poses then
        return a242
    end

    for v245, pose in poses do
        local v247

        if const v248 = v61[v245] then
            v247 = v248
        else
            v247 = {0, 0}
            v61[v245] = v247
        end

        local follow = Spring.follow
        local v250 = v247[1]
        local v251 = v247[2]
        local v252 = v60[v245] and 1 or 0
        local v253, v254 = follow(v250, v251, v252, 16, a243)
        v247[1] = v253
        v247[2] = v254

        if 0.001 < v247[1] then
            for index = 1, 6 do
                a242[index] += (pose[index] * v247[1])
            end
        end
    end

    return a242
end

local function bowFrame(bow, offset, a259: number, a260, bowFull)
    --[[
      name: bowFrame
      line: 548
      upvalues:
        shrink (copy, index: 1)
        v71 (ref,  index: 2)
        v16 (ref,  index: 3)
        v70 (copy, index: 4)
        v12 (copy, index: 5)
        Config (copy, index: 6)
        turned (copy, index: 7)
    ]]
    local vector3
    local pitch
    local drop
    local cant
    local v266 = bow.rest / shrink
    local v267 = bow.top - bow.bottom
    local v268 = v267 - Vector3.new(-0, -0, -1) * v267:Dot(Vector3.new(-0, -0, -1))
    local v269 = not (1e-04 < v268.Magnitude) and Vector3.new(0, 1, 0) or v268.Unit
    local v270 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v269:Cross(Vector3.new(0, 0, 1)), v269, Vector3.new(0, 0, 1))
    local v271 = v71
    local v272 = if bowFull and 0 < bowFull then bowFull / shrink else 1.9
    local v273 = v16

    if v273 and v273.nock then
        local nock = v273.nock
        vector3 = Vector3.new(nock[1], nock[2], nock[3])
    else
        vector3 = Vector3.new(0, -0.25, -0.41999998688697815)
    end

    local vector32 = Vector3.new(vector3.X, math.min(vector3.Y, (-v70 * v12) / a259), vector3.Z)
    local vector33 = vector32 + Vector3.new(0, 0, -v272)
    local v277 = -vector33.Z

    if v273 and v273.pitch then
        pitch = v273.pitch
    else
        pitch = 20
    end

    local v278 = math.rad(pitch) * (1 - v271)
    local v279 = CFrame.fromAxisAngle(Vector3.new(1, 0, 0), -v278)
    local worldSpaceVector = v279:VectorToWorldSpace(Vector3.new(-0, -0, -1))

    if v273 and v273.drop then
        drop = v273.drop
    else
        drop = 0.1
    end

    local v281 = Vector3.new(0, (-drop * v277) * (v12 / a259), 0.2) * (1 - v271)
    local v282 = vector32 + v279:VectorToWorldSpace(vector33 - vector32) + v281

    if v273 and v273.cant then
        cant = v273.cant
    else
        cant = 24
    end

    local v283 = math.rad(40 + ((cant - 40) * v271))
    local vector34 = Vector3.new(math.sin(v283), math.cos(v283), 0)
    local unit = (vector34 - (worldSpaceVector * vector34:Dot(worldSpaceVector))).Unit
    local v286 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit:Cross(-worldSpaceVector), unit, -worldSpaceVector) * v270:Inverse()
    local v287 = v282 + Vector3.new(offset[1], offset[2] - (Config.PUT.DOWN * a260), offset[3])

    return (CFrame.new(v287) * turned(offset[4], offset[5], offset[6])) * v286 * CFrame.new(-v266)
end

function v9.Step(a288)
    --[[
      name: Step
      line: 590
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
        v63 (ref,  index: 13)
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
        v71 (ref,  index: 33)
        posed (copy, index: 34)
        carried (copy, index: 35)
        v31 (ref,  index: 36)
        moveTime (ref,  index: 37)
        v43 (copy, index: 38)
        v35 (ref,  index: 39)
        v12 (copy, index: 40)
        v73 (ref,  index: 41)
        alpha2 (ref,  index: 42)
        v47 (ref,  index: 43)
        v48 (ref,  index: 44)
        Spring (copy, index: 45)
        turned (copy, index: 46)
        v24 (ref,  index: 47)
        v25 (ref,  index: 48)
        v72 (ref,  index: 49)
        bowFrame (copy, index: 50)
        v53 (ref,  index: 51)
        cframe (ref,  index: 52)
        leftOut (ref,  index: 53)
        v65 (ref,  index: 54)
        v66 (ref,  index: 55)
        v68 (copy, index: 56)
        v36 (ref,  index: 57)
        shrink (copy, index: 58)
    ]]
    local v289 = v15
    local v290 = v16
    local feel2 = feel
    local v292 = v18

    if not v289 or not v290 or not feel2 or not v292 then
        return nil
    end

    local blocked
    local steady
    local v295
    local v296 = math.clamp(a288.dt, 0.004166666666666667, 0.1)

    if clampedValue < 1 then
        local now2 = a288.now
        local now3 = now or a288.now
        local v299 = math.max(now2 - now3, 0)
        local v300 = math.min(v299 * clampedValue, 0.1)

        if 0 < v39 then
            local v301 = math.min(v39, v299, 0.016666666666666666)
            v300 += v301
            v39 -= v301
        end

        total += (v299 - v300)
        v296 = math.max(v300, 1e-04)
    end

    now = a288.now
    local v302 = a288.now - total
    table.clear(fx)
    table.move(v55, 1, #v55, 1, fx)
    table.clear(v55)
    local v303 = v60.use and (Moves.USE[v289.id] or Moves.USE[v289.kind])

    if v303 and v63 <= v302 then
        v63 = v302 + v303.every
        table.insert(fx, v303.fx)
        Feel.knock(feel2, "bite", 0.5)
    end

    local v304, v305 = running(v302)
    share = 0

    if v304 then
        tell(v304, v23, v305)
        v23 = v305

        if v32 and v32 <= v302 then
            v32 = nil

            for _, v307 in v33 do
                Feel.knock(feel2, v307)
            end

            table.clear(v33)
            Feel.knock(feel2, "blow", v28)
        end

        if 1 <= v305 then
            v19 = nil
            move = ""
            v305 = 0
            v304 = nil
        end

        share = v305
    end

    alpha *= math.exp(-Config.LEFT.FADE * v296)
    table.clear(movers)

    for v308, v309 in v42 do
        movers[v308] = v309
    end

    if v304 and v304.movers then
        for v310, mover in v304.movers do
            movers[v310] = Track.sample(mover, v305)
        end
    end

    local lookVector = a288.cam.LookVector
    local rotationY = math.atan2(-lookVector.X, -lookVector.Z)
    local v314 = math.asin((math.clamp(lookVector.Y, -1, 1)))
    local v315 = 0
    local v316 = 0

    if v44 and v45 then
        v315 = ((rotationY - v44) + math.pi) % math.tau - math.pi
        v316 = v314 - v45

        if 1.2 < math.abs(v315) or 1.2 < math.abs(v316) then
            v315 = 0
            v316 = 0
        end
    end

    v44 = rotationY
    v45 = v314
    local v317 = a288.vel
    if not v317 then
        local y
        local v319 = not rootY and 0 or (a288.rootY - rootY) / v296

        if not (150 < math.abs(v319)) then
            y = v319
        else
            y = 0
        end

        v317 = Vector3.new(0, y, 0)
    end

    rootY = a288.rootY
    local objectSpaceVector = CFrame.Angles(0, rotationY, 0):VectorToObjectSpace(v317)
    local aims = a288.aiming and v290.gun and move ~= "reload"
    local v322 = not v290.gun and 0.2 or Config.AIM.TIME
    local clampedValue2 = raised
    local v324 = if aims then v296 else -v296
    raised = math.clamp(clampedValue2 + (v324 / v322), 0, 1)
    blocked = if const wall = a288.wall then math.clamp((Config.WALL.FAR - wall) / (Config.WALL.FAR - Config.WALL.NEAR), 0, 1) else 0
    local step = Feel.step
    local v327 = {yaw = math.deg(v315), pitch = math.deg(v316), velocity = vector.create(objectSpaceVector.X, objectSpaceVector.Y, objectSpaceVector.Z), grounded = a288.grounded, crouched = a288.sliding, aims = aims, raised = raised, aim = feel2.pose.at[1]}

    if v290.bow then
        steady = math.clamp(v71, 0, 1)
    else
        steady = feel2.pose.at[1]
    end

    v327.steady = steady
    v327.phase = a288.bobPhase % math.tau
    local body = Moves.body
    local v329 = if move == "swing" and not v31 then math.min(v305 + (0 / moveTime), 1) else v305
    v327.goal = posed(carried(body(v304, v329, v43), v35, v305), v296)
    v327.strike = move == "swing"
    v327.still = v31
    local sprinting = a288.sliding and move ~= "reload"
    v327.sprinting = sprinting
    v327.blocked = blocked
    local v331 = step(feel2, v327, v296)
    local offset = v331.offset
    local v333 = v12 / math.tan((math.rad(math.clamp(a288.fov, 20, 110) / 2)))
    v73 = v333
    local vector3 = Vector3.new(v290.hip[1], v290.hip[2], v290.hip[3] * v333)
    local y = -v292.sightY

    if v290.cheek then
        v295 = math.max(v292.back - v290.cheek, 0.6)
    else
        v295 = v290.eye * v333
    end

    local vector32 = Vector3.new(0, y, -v295)
    local v337 = v331.aim[1]
    local v338 = v331.aim[2]

    if not v290.gun then
        v337 = 0
        v338 = 0
    end

    local arc = Config.AIM.ARC
    local v340 = math.sin(math.pi * v337)
    local v341 = math.sin(math.pi * v338)
    local sprint = Config.SPRINT
    local wall2 = Config.WALL
    local v344 = 1 - math.clamp(v337, 0, 1)
    alpha2 = 1 - v344
    local v345 = v331.sprint[1] * v344
    local v346 = v331.sprint[2] * v344
    local v347 = vector3 + ((vector32 - vector3) * v337) + Vector3.new((offset[1] + (arc[1] * v340)) + (sprint.at[1] * v345), ((offset[2] + (arc[2] * v340)) + (sprint.at[2] * v345)) - (v331.wall[1] * wall2.DOWN), (offset[3] + (arc[3] * v340)) + (sprint.at[3] * v345) + (v331.wall[1] * wall2.BACK))

    if not v290.gun then
        v347 = Vector3.new(v347.X, v347.Y, (math.min(v347.Z, -(v290.near or 0.85) * v333)))
    end

    local v348 = 1 - v338
    local follow = Spring.follow
    local v350 = v47
    local v351 = v48
    local v352 = a288.dropping and 1 or 0
    local v353, v354 = follow(v350, v351, v352, Config.PUT.RATE, v296)
    v47 = v353
    v48 = v354
    local v355 = v347 - Vector3.new(0, 1, 0) * (Config.PUT.DOWN * v47)
    local v356 = 0

    if v290.gun then
        local v357 = math.max(-v292.muzzle.Z, 0.5)
        local v358 = v290.tilt
            or math.deg((math.asin((math.clamp((v292.sightY - v292.muzzle.Y - (v290.front or 0.05)) / v357, -0.07, 0.07)))))
        v356 = v358
    end

    local v359 = CFrame.new(v355) * turned((((((((v290.turn[1] + v24) * v348) + (v356 * v337)) + offset[4]) + (arc[4] * v341)) + (sprint.turn[1] * v346)) - (v331.wall[2] * wall2.PITCH)) - (v47 * Config.PUT.PITCH), (((((v290.turn[2] + v25) * v348) + (0 * v337)) + offset[5]) + (arc[5] * v341)) + (sprint.turn[2] * v346), (((v290.turn[3] * v348) + offset[6]) + (arc[6] * v341)) + (sprint.turn[3] * v346) + (v331.wall[2] * wall2.ROLL))

    if v290.gun then
        local v360 = math.atan(((v290.clear or 0.08) * v12) / v333) * math.clamp(v337, 0, 1)
        v359 = CFrame.Angles(-v360, 0, 0) * v359
    end

    if v290.bow and v15 and v15.bow then
        local follow2 = Spring.follow
        local v362 = v71
        local v363 = v72
        local v364 = v60.draw and 1 or 0
        v71, v72 = follow2(v362, v363, v364, 9, v296)
        v359 = bowFrame(v15.bow, offset, v333, v47, a288.bowFull)
    end

    v53 = v359
    local v365 = v290.hideItem == true

    if v304 and v304.hide then
        v365 = v365 or v304.hide[1] <= v305 and v305 < v304.hide[2]
    end

    local left = nil
    cframe = nil

    if v290.dual then
        if v304 and move == "hurl" and v304.leftHide and v304.leftHide[1] <= v305 and not leftOut then
            leftOut = true
            v65 = v302
            v66 = false
        end

        local body2 = Moves.body
        local v368 = v304 and v304.leftBody and {body = v304.leftBody} or nil
        local v369 = body2(v368, v305, v68)
        local v370 = if v304 then v36 else nil
        local v371 = carried(v369, v370, v305)
        local vector33 = Vector3.new((-v290.hip[1] - (offset[1] - v43[1])) + v371[1], ((v290.hip[2] + (offset[2] - v43[2])) + v371[2]) - (Config.PUT.DOWN * v47), (v290.hip[3] * v333 + (offset[3] - v43[3])) + v371[3])
        local vector34 = Vector3.new(vector33.X, vector33.Y, (math.min(vector33.Z, -(v290.near or 0.85) * v333)))
        cframe = CFrame.new(vector34) * turned(((v290.turn[1] + (offset[4] - v43[4])) + v371[4]) - (v47 * Config.PUT.PITCH), (-v290.turn[2] - (offset[5] - v43[5])) + v371[5], -v290.turn[3] - (offset[6] - v43[6]) + v371[6])
        local v374 = leftOut
            or v304 ~= nil and v304.leftHide ~= nil and v304.leftHide[1] <= v305 and v305 < v304.leftHide[2]

        if not v374 and not v290.hideItem then
            local cframe2 = cframe
            left = CFrame.new(cframe2.Position * shrink) * cframe2.Rotation
        end

        if v374 then
            cframe = nil
        end
    end

    return {left = left, frame = CFrame.new(v359.Position * shrink) * v359.Rotation, movers = movers, hidden = v365, fx = fx}
end

local function gripOf(a377, key: string)
    --[[
      name: gripOf
      line: 815
    ]]
    local weld = a377[key].hand.weld
    local part1 = weld.Part1
    local v381 = part1 and part1:FindFirstChild(key .. "GripAttachment")

    if part1 and v381 and v381:IsA("Attachment") then
        return (a377.root.CFrame * weld.C0) * weld.C1:Inverse() * v381.CFrame
    end

    return nil
end

local function armScale(a383)
    --[[
      name: armScale
      line: 828
      upvalues:
        shrink (copy, index: 1)
        Config (copy, index: 2)
        v16 (ref,  index: 3)
    ]]
    local v384
    local number = tonumber(a383.viewScale)

    if number and 0 < number then
        v384 = math.clamp(number / shrink, 0.3, 0.8)
    else
        v384 = Config.HANDS.ARM_SCALE
    end

    local v386 = v16

    if v386 and (v386.gun or v386.bow) then
        return (math.min(v384, 0.42))
    end

    return v384
end

function v9.Draw(parent: Instance?, a388, a389, a390, a391)
    --[[
      name: Draw
      line: 836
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
        v73 (ref,  index: 10)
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
    local v392 = v16
    local v393 = v18

    if not v392 or not v393 or a389 ~= v15 then
        Arms.hideAll()
        return
    end

    local v394
    local v395
    local v396
    local v397 = Arms.of(a390)
    if not v397 then
        return
    end

    local resize = Arms.resize
    local number = tonumber(a389.viewScale)

    if number and 0 < number then
        v394 = math.clamp(number / shrink, 0.3, 0.8)
    else
        v394 = Config.HANDS.ARM_SCALE
    end

    local v400 = v16

    if not v400 or not v400.gun and not v400.bow then
        v395 = v394
    else
        v395 = math.min(v394, 0.42)
    end

    resize(v397, v395)
    local v401 = {}
    local v402 = a388 * CFrame.new(v53.Position * shrink) * v53.Rotation

    if a389.pan then
        v401.pan = v402:PointToObjectSpace(a389.pan.WorldPosition) / shrink
    end

    local part, worldSpaceFwd, size, position, v407
    local v408
    local v409, v410 = false, false
    local rod = a389.rod

    if rod and rod.part then
        part = rod.part
        worldSpaceFwd = a389.handle.CFrame:VectorToWorldSpace(rod.fwd)
        size = part.Size
        local x = size.X

        if not (size.Y <= x) then
            v409 = true
        else
            local x2 = size.X

            if not (size.Z <= x2) then
                v409 = true
            else
                v408 = part.CFrame.RightVector
                v410 = true
            end
        end
    end

    if v409 then
        local y = size.Y

        if not (size.Z <= y) then
            v408 = part.CFrame.LookVector
        else
            v408 = part.CFrame.UpVector
        end

        v410 = true
    end

    if v410 then
        local v415
        local v416 = math.max(size.X, size.Y, size.Z) / 2
        position = part.Position
        v407 = v408 * v416

        if not (0 <= v408:Dot(worldSpaceFwd)) then
            v415 = -1
        else
            v415 = 1
        end

        v401.rod = v402:PointToObjectSpace(position + (v407 * v415)) / shrink
    end

    if const xbow = a389.xbow then
        local string = movers.string or 0
        v401.string = xbow.nut:Lerp(xbow.brace, string) / shrink
    end

    if v392.bow then
        v49 = Arms.fist(v397, "Left", v53, 8, -6)
        local v419 = not a391 and Vector3.new(0, 0, 0) or (v53 * CFrame.new(a391 / shrink)).Position
        local v420 = v419 - Vector3.new(-0.10000000149011612, 0.550000011920929, 0) * (1 - math.clamp(((-v419.Z / v73) - 0.25) / 0.85, 0, 1))

        if a391 then
            v396 = Arms.fist(v397, "Right", CFrame.new(v420) * v53.Rotation, 0, 0)
        else
            v396 = Arms.fist(v397, "Right", cframe2 * v53.Rotation, 0, 0)
        end
    elseif v392.onLeft then
        local onLeft = v392.onLeft
        v49 = Arms.fist(v397, "Left", v53 * turned(onLeft[1], onLeft[2], onLeft[3]), 0, 0)
        local v422 = v53.Position - Vector3.new(v392.hip[1], v392.hip[2], v392.hip[3] * v73)
        v396 = Arms.fist(v397, "Right", CFrame.new(Vector3.new(0.6200000047683716, -0.7799999713897705, -1.149999976158142) + (v422 * 0.4)) * CFrame.Angles(-0.4363323129985824, 0.17453292519943295, 0), 0, 0)
    elseif v392.fists then
        v396 = Arms.fist(v397, "Right", v53, 0, 0)

        if const cframe3 = cframe then
            v49 = Arms.fist(v397, "Left", cframe3, 0, 0)
        else
            local holding = Arms.holding
            local newCFrame = CFrame.new
            local belt = hands.BELT
            v49 = holding(v397, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)
        end
    elseif v392.dual then
        v396 = Arms.holding(v397, "Right", v53, false)

        if const cframe4 = cframe then
            v49 = Arms.fist(v397, "Left", cframe4, 0, 0)
        else
            local holding = Arms.holding
            local newCFrame = CFrame.new
            local belt = hands.BELT
            v49 = holding(v397, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)
        end
    else
        local v431

        if not v392.aimRight or not (0 < alpha2) then
            v431 = v53
        else
            local v432 = v53
            local newCFrame = CFrame.new
            local aimRight = v392.aimRight
            v431 = v432 * newCFrame(Vector3.new(aimRight[1], aimRight[2], aimRight[3]) * alpha2)
        end

        v396 = Arms.holding(v397, "Right", v431, false)
        v49 = leftOn(v397, v53, share, v401):Lerp(v50, alpha)
    end

    v397.model.Parent = parent
    local v435 = v392.left
    local lsh = movers.lsh
    local v437 = v19

    if lsh and 0 < lsh and v437 and v437.leftFrom and v392.left then
        local left = v392.left
        local leftFrom = v437.leftFrom
        v435 = {left[1] + ((leftFrom[1] - left[1]) * lsh), left[2] + ((leftFrom[2] - left[2]) * lsh), left[3] + ((leftFrom[3] - left[3]) * lsh)}
    end

    Arms.draw(v397, a388, v396, v49, nil, v392.shoulder, shrink, v435)

    if v392.fists and not v392.hideItem then
        local v440 = gripOf(v397, "Right")

        if v440 and a389.model then
            a389.model:PivotTo(v440 * a389.gripInv * a389.pivotRel)
        end

        local leftFist = a389.leftFist
        local v442 = gripOf(v397, "Left")

        if leftFist and v442 then
            leftFist.part.CFrame = v442 * leftFist.rel

            for _, v444 in leftFist.extra do
                v444.part.CFrame = leftFist.part.CFrame * v444.rel
            end
        end
    end

    if 0.01 < (movers.rod or 0) and not a389.rod then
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

        local x = 0.8 * v393.muzzle.Magnitude
        local position2 = (v49 * CFrame.new(v397.Left.grip)).Position
        local worldSpaceVector = v53:VectorToWorldSpace(Vector3.new(0, 0, 1))
        local v449 = position2 + worldSpaceVector * ((x / 2) - 0.05)
        local v450 = CFrame.fromMatrix(v449 * shrink, worldSpaceVector, worldSpaceVector:Cross(Vector3.new(1, 0, 0)).Unit)
        handsRamrod.Size = Vector3.new(x, 0.05, 0.05) * shrink
        handsRamrod.CFrame = a388 * v450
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
      line: 959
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
      line: 966
      upvalues:
        Arms (copy, index: 1)
    ]]
    Arms.start()
    Arms.of(nil)
end

function v9.ReleaseIn(a451)
    --[[
      name: ReleaseIn
      line: 972
      upvalues:
        total (ref, index: 1)
        v19 (ref, index: 2)
        move (ref, index: 3)
        v21 (ref, index: 4)
        moveTime (ref, index: 5)
    ]]
    a451 -= total
    local v452 = v19

    return if not v452 or move ~= "throw" and move ~= "place" and move ~= "hurl" then 0 elseif const v453 = v452.loose
        or v452.hide and v452.hide[1] then (math.max(0, (v21 + (v453 * moveTime)) - a451)) else 0
end

function v9.Throwing(a454)
    --[[
      name: Throwing
      line: 983
      upvalues:
        v9 (copy, index: 1)
    ]]
    return 0 < v9.ReleaseIn(a454)
end

function v9.SetLeftOut(a455, a456)
    --[[
      name: SetLeftOut
      line: 989
      upvalues:
        total (ref,  index: 1)
        v66 (ref,  index: 2)
        leftOut (ref,  index: 3)
        move (ref,  index: 4)
        v65 (ref,  index: 5)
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
    local v457 = a456 - total

    if a455 then
        v66 = true

        if not leftOut and move ~= "hurl" then
            leftOut = true
            v65 = v457
        end
    elseif leftOut and move ~= "hurl" and (v66 or 1 < v457 - v65) then
        leftOut = false
        v66 = false
        local v458 = Moves.catch()
        v35 = nil
        v36 = nil

        if move ~= "" then
            alpha = 1
            v50 = v49
        end

        v19 = v458
        move = v458 and "catch" or ""
        v21 = v457
        local time = v458 and v458.time or 1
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
      line: 1003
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
    local v460 = v18
    local v461 = Arms.of(nil)
    local v462 = {}
    v462.kind = v15 and v15.kind
    v462.move = move
    v462.share = share
    v462.moveTime = moveTime
    v462.stopping = v31
    v462.stopAt = v26
    v462.clock = os.clock() - total
    v462.muzzle = v460 and {v460.muzzle.X, v460.muzzle.Y, v460.muzzle.Z}
    v462.support = v460 and v460.support and {v460.support.X, v460.support.Y, v460.support.Z}
    v462.sightY = v460 and v460.sightY
    v462.raised = raised
    v462.back = v460 and v460.back
    v462.parts = parts
    v462.hipTurn = {v24, v25}
    v462.arms = v461 ~= nil
    v462.gun = {v53.X, v53.Y, v53.Z}
    v462.frame = v53
    v462.up = {v53.UpVector.X, v53.UpVector.Y, v53.UpVector.Z}
    v462.armScale = v461 and v461.scale
    v462.step = v34
    v462.leftOut = leftOut
    v462.lefty = v19 ~= nil and v19.leftBody ~= nil
    return v462
end

v9.SetHold = Holds.set

function v9.TryBlow(tryBody)
    --[[
      name: TryBlow
      line: 1036
      upvalues:
        Moves (copy, index: 1)
    ]]
    Moves.tryBody = tryBody
end

v9.BLOW = Moves.BLOW

function v9.SwingShare()
    --[[
      name: SwingShare
      line: 1042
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
      line: 1047
      upvalues:
        total (ref, index: 1)
    ]]
    return total
end

function v9.SetClock(a464: number, a465)
    --[[
      name: SetClock
      line: 1052
      upvalues:
        clampedValue (ref, index: 1)
        v39 (ref, index: 2)
    ]]
    clampedValue = math.clamp(a464, 0, 1)

    if not (1 <= clampedValue) then
        v39 += math.max((a465 or 0), 0)
    else
        v39 = 0
    end
end

return v9