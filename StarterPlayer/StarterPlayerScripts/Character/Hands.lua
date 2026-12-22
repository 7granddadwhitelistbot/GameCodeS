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
local v70 = 0
local v71 = 0
local v72 = 1

local function vec3(a74)
    --[[
      name: vec3
      line: 154
    ]]
    return (Vector3.new(a74[1], a74[2], a74[3]))
end

local function turned(a76, a77, a78)
    --[[
      name: turned
      line: 158
    ]]
    return CFrame.Angles(0, math.rad(a77), 0) * CFrame.Angles(math.rad(a76), 0, 0) * CFrame.Angles(0, 0, (math.rad(a78)))
end

function v9.Owns(a79, a80)
    --[[
      name: Owns
      line: 163
      upvalues:
        Holds (copy, index: 1)
    ]]
    return Holds.get(a79, a80) ~= nil
end

function v9.Len(a81, a82)
    --[[
      name: Len
      line: 168
      upvalues:
        Holds (copy, index: 1)
        shrink (copy, index: 2)
    ]]
    return if const v83 = Holds.get(a81, a82) then v83.len * shrink else nil
end

local function canonicalOf(a85)
    --[[
      name: canonicalOf
      line: 174
    ]]
    return a85.model:GetPivot() * (a85.norm * a85.gripInv * a85.pivotRel):Inverse()
end

local function measure(a87, a88)
    --[[
      name: measure
      line: 178
      upvalues:
        shrink (copy, index: 1)
        parts (copy, index: 2)
    ]]
    local v89 = a87.model:GetPivot() * (a87.norm * a87.gripInv * a87.pivotRel):Inverse()

    local function at(a91)
        --[[
          name: at
          line: 180
          upvalues:
            v89 (copy, index: 1)
            shrink (copy, index: 2)
        ]]
        if a91 then
            return v89:PointToObjectSpace(a91.WorldPosition) / shrink
        end

        return nil
    end

    local v93 = if const muzzle = a87.muzzle then v89:PointToObjectSpace(muzzle.WorldPosition) / shrink else nil

    if not v93 then
        v93 = if const tipAtt = a87.tipAtt then v89:PointToObjectSpace(tipAtt.WorldPosition) / shrink else nil
    end

    if not v93 then
        local boundingBox, v96 = a87.model:GetBoundingBox()
        local v97 = v89:PointToObjectSpace(boundingBox.Position) / shrink
        v93 = if a88.gun then Vector3.new(0, v97.Y, (-v96.Magnitude / shrink) * 0.5) else Vector3.new(0, (v96.Magnitude / shrink) * 0.5, 0)
    end

    local muzzle2 = v93
    local support = a88.support
    local v100 = math.max(muzzle2.Y, 0)
    local back = 0
    table.clear(parts)

    for _, descendant in a87.model:GetDescendants() do
        if descendant:IsA("BasePart") then
            if descendant.Transparency < 0.95 and descendant:GetAttribute("OffHand") ~= true then
                local v104 = v89:ToObjectSpace(descendant.CFrame)
                local v105 = descendant.Size / 2
                local v106 = Vector3.new(1e+09, 1e+09, 1e+09)
                local v107 = Vector3.new(-1e+09, -1e+09, -1e+09)

                for _, v109 in {-1, 1} do
                    for _, v111 in {-1, 1} do
                        for _, v113 in {-1, 1} do
                            local v114 = v104 * Vector3.new(v109 * v105.X, v111 * v105.Y, v113 * v105.Z) / shrink
                            v106 = v106:Min(v114)
                            v107 = v107:Max(v114)
                        end
                    end
                end

                v100 = math.max(v100, v107.Y)
                back = math.max(back, v107.Z)
                table.insert(parts, string.format("%s y%.2f..%.2f z%.2f..%.2f x%.2f..%.2f", descendant.Name, v106.Y, v107.Y, v106.Z, v107.Z, v106.X, v107.X))
            end
        end
    end

    local v115 = {muzzle = muzzle2, support = if support then muzzle2 * support[1] - Vector3.new(0, support[2], 0) else nil}
    v115.sightY = v100 + a88.sight
    v115.back = back
    return v115
end

local function newFeel(a117, a118)
    --[[
      name: newFeel
      line: 223
      upvalues:
        feel (ref,  index: 1)
        Feel (copy, index: 2)
        Config (copy, index: 3)
    ]]
    local newFeel = Feel.new
    local kick = a117.kick
    local weight = a117.weight
    local v122 = not a117.gun and 0.2 or Config.AIM.TIME
    feel = newFeel(kick, weight, v122, a118)
end

local function start(a124: string, a125, a126, clampedValue: number)
    --[[
      name: start
      line: 227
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

    if a124 == "swing" and move == "swing" and v19 then
        local v128 = if not (a126 < v29) then math.clamp((a126 - v21) / moveTime, 0, 1) else v30
        v35 = Moves.body(v19, v128, {})

        if v19.leftBody then
            v36 = Moves.body({body = v19.leftBody}, v128, {})
        end
    end

    if move ~= "" and a124 ~= "shot" then
        alpha = 1
        v50 = v49
    end

    v19 = a125
    move = not a125 and "" or a124
    v21 = a126
    local v129 = clampedValue or a125 and a125.time or 1
    moveTime = math.max(v129, 0.05)
    v23 = -1e-06
    v26 = nil
    v29 = -1
    v31 = false
    v32 = nil
    table.clear(v33)
end

local function carried(a131, a132, a133)
    --[[
      name: carried
      line: 249
      upvalues:
        move (ref, index: 1)
    ]]
    if a132 and move == "swing" and a133 < 0.12 then
        local v134 = a133 / 0.12
        local v135 = 1 - v134 * v134 * (3 - (v134 * 2))
        a131[1] += (a132[1] * v135)
        a131[2] += (a132[2] * v135)
        a131[3] += (a132[3] * v135)
        a131[4] += (a132[4] * v135)
        a131[5] += (a132[5] * v135)
        a131[6] += (a132[6] * v135)
    end

    return a131
end

function v9.Begin(a136, a137)
    --[[
      name: Begin
      line: 261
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
    a137 -= total
    v15 = a136
    local v138 = Holds.get(a136.kind, a136.id)
    v16 = v138

    if not v138 then
        return
    end

    v18 = measure(a136, v138)
    local v139 = v18
    v24 = 0
    v25 = 0

    if v138.gun then
        v24, v25 = Hip.turn(vector.create(v138.hip[1], v138.hip[2], v138.hip[3]), v139.muzzle.Y)
    end

    table.clear(v42)

    for v140, v141 in Moves.rest do
        v42[v140] = v141
    end

    local v142 = Moves.draw(a136.kind, a137)
    Moves.body(v142, 0, v43)
    local newFeel = Feel.new
    local kick = v138.kick
    local weight = v138.weight
    local v146 = not v138.gun and 0.2 or Config.AIM.TIME
    feel = newFeel(kick, weight, v146, v43)
    v35 = nil
    v36 = nil

    if move ~= "" then
        alpha = 1
        v50 = v49
    end

    v19 = v142
    move = v142 and "draw" or ""
    v21 = a137
    local time = v142 and v142.time or 1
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
      line: 292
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

function v9.Event(a148, a149, a150)
    --[[
      name: Event
      line: 301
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
    a150 -= total
    local v151 = v15
    local feel2 = feel

    if not v151 or not feel2 then
        return
    end

    if a148 ~= "Fire" then
        if a148 == "Reload" then
            local v153 = math.max(0.2, (tonumber(a149.time) or 1.2))
            local v154 = Moves.reload(v151.kind, a150)
            v35 = nil
            v36 = nil

            if move ~= "" then
                alpha = 1
                v50 = v49
            end

            v19 = v154
            move = v154 and "reload" or ""
            v21 = a150
            local v155 = v153 or v154 and v154.time or 1
            moveTime = math.max(v155, 0.05)
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)

            return
        end

        if a148 ~= "ReloadEnd" then
            if a148 == "Swing" then
                local v156
                count += 1
                local number = tonumber(a149.hitDelay) or 0.12
                local v158 = tonumber(a149.step) or count
                v34 = v158

                if v16.dual then
                    local dual = Moves.dual
                    local kind = v151.kind
                    local finisher = a149.finisher == true
                    local v162 = a149.oneHanded == true or leftOut
                    v156 = dual(kind, v158, finisher, v162)
                else
                    v156 = Moves.swing(v151.kind, v158, a149.finisher == true)
                end

                start("swing", v156, a150, (math.clamp(number / Moves.BLOW, 0.36, 0.9)))

                return
            end

            if a148 ~= "Struck" then
                if a148 == "Heavy" then
                    v60.charge = false
                    local number = tonumber(a149.hitDelay) or 0.16
                    start("swing", Moves.heavy(v151.kind), a150, (math.clamp(number / Moves.BLOW, 0.45, 1)))

                    return
                end

                if a148 == "Lunge" then
                    v60.charge = false
                    local v164 = if v16.fists then Moves.dash() else Moves.lunge(v151.kind)
                    start("swing", v164, a150, (math.clamp((tonumber(a149.time) or 0.25) + 0.3, 0.4, 1)))

                    return
                end

                if a148 ~= "Hurl" then
                    if a148 == "Catch" then
                        if leftOut or move == "hurl" then
                            leftOut = false
                            local v165 = Moves.catch()
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v165
                            move = v165 and "catch" or ""
                            v21 = a150
                            local time = v165 and v165.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)
                        end
                    else
                        if a148 == "Draw" then
                            v60.draw = a149.on == true
                            return
                        end

                        if a148 == "Release" then
                            v60.draw = false
                            Feel.knock(feel2, "twang", (math.clamp(tonumber(a149.charge) or 1, 0.3, 1)))
                            local v167 = Moves.release(not v16.bow)
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v167
                            move = v167 and "release" or ""
                            v21 = a150
                            local time = v167 and v167.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a148 == "Charge" then
                            v60.charge = a149.on == true
                            return
                        end

                        if a148 == "Block" then
                            v60.block = a149.on == true
                            return
                        end

                        if a148 == "Parry" then
                            v60.parry = a149.on == true
                            return
                        end

                        if a148 == "Parried" then
                            v60.parry = false
                            Feel.knock(feel2, "block", 1.2)
                            table.insert(v55, {0, "block_spark", "Katana_Parry"})

                            return
                        end

                        if a148 == "Windup" then
                            v60.wind = a149.on == true
                            return
                        end

                        if a148 == "Throw" then
                            local v169 = v60.wind == true or v61.wind ~= nil and 0.5 < v61.wind[1]
                            v60.wind = false
                            local v170 = Moves.throw(v151.kind, v169)
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v170
                            move = v170 and "throw" or ""
                            v21 = a150
                            local time = v170 and v170.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a148 == "Place" then
                            local v172 = Moves.place()
                            v35 = nil
                            v36 = nil

                            if move ~= "" then
                                alpha = 1
                                v50 = v49
                            end

                            v19 = v172
                            move = v172 and "place" or ""
                            v21 = a150
                            local time = v172 and v172.time or 1
                            moveTime = math.max(time, 0.05)
                            v23 = -1e-06
                            v26 = nil
                            v29 = -1
                            v31 = false
                            v32 = nil
                            table.clear(v33)

                            return
                        end

                        if a148 == "Use" then
                            v60.use = a149.on == true
                            v63 = a150

                            if a149.done then
                                Feel.knock(feel2, "laid", 1)
                                table.insert(v55, {0, "sparkle"})
                            end
                        elseif a148 == "Hurt" then
                            local v174
                            local clampedValue = math.clamp((tonumber(a149.amount) or 10) / Config.HURT.AT, 0.2, Config.HURT.MOST)
                            local knock = Feel.knock

                            if a149.blocked then
                                v174 = "block"
                            else
                                v174 = "hurt"
                            end

                            knock(feel2, v174, clampedValue)
                        end
                    end
                elseif not leftOut then
                    local v177 = Moves.hurl()
                    v35 = nil
                    v36 = nil

                    if move ~= "" then
                        alpha = 1
                        v50 = v49
                    end

                    v19 = v177
                    move = v177 and "hurl" or ""
                    v21 = a150
                    local time = v177 and v177.time or 1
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
                    local v180 = v19
                    local v181, v182 = lean(v180, v151.kind, a149.finisher == true)
                    a149.lean = {v181, v182}
                end

                if move == "swing" and v19 and 0 < (tonumber(a149.hits) or 1) then
                    local v183 = (a150 - v21) / moveTime
                    local stopFor = Moves.stopFor
                    local kind = v151.kind
                    local v186 = a149.finisher == true or a149.heavy == true
                    v27, v28 = stopFor(kind, v186)

                    if v183 < Moves.BLOW + 0.02 then
                        v26 = Moves.BLOW
                        return
                    end

                    if v183 < 0.5 then
                        v26 = v183
                    end
                end
            end
        elseif move == "reload" and a150 - v21 < moveTime * 0.98 then
            v35 = nil
            v36 = nil

            if move ~= "" then
                alpha = 1
                v50 = v49
            end

            v19 = nil
            move = ""
            v21 = a150
            moveTime = 1
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)
        end
    else
        local clampedValue = math.clamp((tonumber(a149.kick) or 6) / 8, 0.6, 1.5)
        Feel.shot(feel2, clampedValue)
        local v188 = Moves.shot(v151.kind)

        if move ~= "draw" then
            v35 = nil
            v36 = nil
            v19 = v188
            move = v188 and "shot" or ""
            v21 = a150
            local time = v188 and v188.time or 1
            moveTime = math.max(time, 0.05)
            v23 = -1e-06
            v26 = nil
            v29 = -1
            v31 = false
            v32 = nil
            table.clear(v33)

            return
        end

        if v188 and v188.fx then
            for _, v191 in v188.fx do
                table.insert(v55, v191)
            end
        end
    end
end

local function running(a193)
    --[[
      name: running
      line: 408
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

    v31 = a193 < v29

    if v31 then
        return v19, v30
    end

    local v194 = (a193 - v21) / moveTime

    if v26 and v26 <= v194 then
        v30 = v26
        v29 = a193 + v27
        v21 = v29 - (v30 * moveTime)
        v32 = v29
        v26 = nil
        v31 = true

        return v19, v30
    end

    if not (1 <= v194) then
        return v19, v194
    end

    if v19.movers then
        for v195, mover in v19.movers do
            v42[v195] = Track.sample(mover, 1)
        end
    end

    return v19, 1
end

local function tell(a198, a199, a200)
    --[[
      name: tell
      line: 442
      upvalues:
        feel (ref,  index: 1)
        Track (copy, index: 2)
        v31 (ref,  index: 3)
        v33 (copy, index: 4)
        Feel (copy, index: 5)
        fx (copy, index: 6)
    ]]
    local feel2 = feel

    if a198.knocks then
        for _, v203 in Track.crossed(a198.knocks, a199, a200) do
            if v31 then
                table.insert(v33, v203)
            else
                Feel.knock(feel2, v203)
            end
        end
    end

    if a198.fx then
        for _, v205 in a198.fx do
            local v206 = v205[1]

            if a199 < v206 and v206 <= a200 then
                table.insert(fx, v205)
            end
        end
    end
end

local function spotOf(a208, a209, a210, a211)
    --[[
      name: spotOf
      line: 464
      upvalues:
        v18 (ref,  index: 1)
        v16 (ref,  index: 2)
        Arms (copy, index: 3)
        hands (copy, index: 4)
        movers (copy, index: 5)
        alpha2 (ref,  index: 6)
    ]]
    local v212 = v18
    local v213 = v16
    local holding = Arms.holding
    local newCFrame = CFrame.new
    local belt = hands.BELT
    local startValue = holding(a208, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)

    if a209 == "belt" then
        return startValue
    end

    if a209 == "muzzle" then
        return Arms.holding(a208, "Left", (a210 * CFrame.new(v212.muzzle + Vector3.new(-0.30000001192092896, 0.019999999552965164, -0.14000000059604645))) * CFrame.Angles(-1.3962634015954636, 0, 0), false)
    end

    if a209 == "over" then
        return Arms.holding(a208, "Left", (a210 * CFrame.new(v212.muzzle + Vector3.new(-0.11999999731779099, 0.05999999865889549, -0.41999998688697815))) * CFrame.Angles(-1.3962634015954636, 0, 0), false)
    end

    if a209 == "pan" and a211.pan then
        return Arms.holding(a208, "Left", (a210 * CFrame.new(a211.pan + Vector3.new(0.019999999552965164, 0.05999999865889549, 0.03999999910593033))) * CFrame.Angles(0, 0, -1.0471975511965976), false)
    end

    if a209 == "rod" then
        local v218 = a211.rod
            or v212.muzzle + Vector3.new(0, 0, (-math.max((movers.rod or 2.6) - 2, 0.25) * 0.8) * v212.muzzle.Magnitude)
        return Arms.fist(a208, "Left", (a210 * CFrame.new(v218)) * CFrame.Angles(1.5707963267948966, 0, 0), 30, 0)
    end

    if a209 == "string" and a211.string then
        return Arms.holding(a208, "Left", (a210 * CFrame.new(a211.string)) * CFrame.Angles(0, 0, 1.5707963267948966), false)
    end

    if a209 == "rail" then
        return Arms.holding(a208, "Left", a210 * CFrame.new((v212.muzzle * 0.45) + Vector3.new(-0.07999999821186066, 0.10000000149011612, 0)), false)
    end

    if not v212.support then
        local holding2 = Arms.holding
        local newCFrame2 = CFrame.new
        local around = hands.AROUND

        return startValue:Lerp(holding2(a208, "Left", a210 * newCFrame2((Vector3.new(around[1], around[2], around[3]))), false), alpha2)
    end

    if v213.gun then
        return (Arms.holding(a208, "Left", a210 * CFrame.new(v212.support), true))
    end

    return (Arms.fist(a208, "Left", a210 * CFrame.new(v212.support), 0, 0))
end

local function leftOn(a223, a224, a225, a226)
    --[[
      name: leftOn
      line: 502
      upvalues:
        v19 (ref,  index: 1)
        spotOf (copy, index: 2)
        Track (copy, index: 3)
        Config (copy, index: 4)
    ]]
    local v227 = v19

    if not v227 or not v227.left then
        return spotOf(a223, "hold", a224, a226)
    end

    local v228, v229, alpha = Track.between(v227.left, a225)
    local startValue = spotOf(a223, v228, a224, a226)
    local targetValue = spotOf(a223, v229, a224, a226)
    local v233 = math.sin(math.pi * alpha)
    local magnitude = (targetValue.Position - startValue.Position).Magnitude
    local cframe = CFrame.Angles(0, math.rad(Config.LEFT.TWIST) * v233 * math.min(magnitude * 2, 1), 0)
    local v236 = startValue:Lerp(targetValue, alpha) * cframe
    local arc = Config.LEFT.ARC

    return v236 + (Vector3.new(arc[1], arc[2], arc[3]) * (magnitude * v233))
end

local function wrapAngle(a239)
    --[[
      name: wrapAngle
      line: 515
    ]]
    return ((a239 + math.pi) % math.tau) - math.pi
end

local function posed(a241, a242: number)
    --[[
      name: posed
      line: 520
      upvalues:
        v16 (ref,  index: 1)
        v61 (copy, index: 2)
        Spring (copy, index: 3)
        v60 (copy, index: 4)
    ]]
    local poses = v16 and v16.poses
    if not poses then
        return a241
    end

    for v244, pose in poses do
        local v246

        if const v247 = v61[v244] then
            v246 = v247
        else
            v246 = {0, 0}
            v61[v244] = v246
        end

        local follow = Spring.follow
        local v249 = v246[1]
        local v250 = v246[2]
        local v251 = v60[v244] and 1 or 0
        local v252, v253 = follow(v249, v250, v251, 16, a242)
        v246[1] = v252
        v246[2] = v253

        if 0.001 < v246[1] then
            for index = 1, 6 do
                a241[index] += (pose[index] * v246[1])
            end
        end
    end

    return a241
end

local function bowFrame(bow, offset, a258: number, a259, bowFull)
    --[[
      name: bowFrame
      line: 542
      upvalues:
        shrink (copy, index: 1)
        v70 (ref,  index: 2)
        v16 (ref,  index: 3)
        v12 (copy, index: 4)
        Config (copy, index: 5)
        turned (copy, index: 6)
    ]]
    local vector3
    local pitch
    local drop
    local cant
    local v265 = bow.rest / shrink
    local v266 = bow.top - bow.bottom
    local v267 = v266 - Vector3.new(-0, -0, -1) * v266:Dot(Vector3.new(-0, -0, -1))
    local v268 = not (1e-04 < v267.Magnitude) and Vector3.new(0, 1, 0) or v267.Unit
    local v269 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v268:Cross(Vector3.new(0, 0, 1)), v268, Vector3.new(0, 0, 1))
    local v270 = v70
    local v271 = if bowFull and 0 < bowFull then bowFull / shrink else 1.9
    local v272 = v16

    if v272 and v272.nock then
        local nock = v272.nock
        vector3 = Vector3.new(nock[1], nock[2], nock[3])
    else
        vector3 = Vector3.new(0, -0.25, -0.41999998688697815)
    end

    local v274 = vector3 + Vector3.new(0, 0, -v271)
    local v275 = -v274.Z

    if v272 and v272.pitch then
        pitch = v272.pitch
    else
        pitch = 20
    end

    local v276 = math.rad(pitch) * (1 - v270)
    local v277 = CFrame.fromAxisAngle(Vector3.new(1, 0, 0), -v276)
    local worldSpaceVector = v277:VectorToWorldSpace(Vector3.new(-0, -0, -1))

    if v272 and v272.drop then
        drop = v272.drop
    else
        drop = 0.1
    end

    local v279 = Vector3.new(0, (-drop * v275) * (v12 / a258), 0.2) * (1 - v270)
    local v280 = vector3 + v277:VectorToWorldSpace(v274 - vector3) + v279

    if v272 and v272.cant then
        cant = v272.cant
    else
        cant = 24
    end

    local v281 = math.rad(40 + ((cant - 40) * v270))
    local vector32 = Vector3.new(math.sin(v281), math.cos(v281), 0)
    local unit = (vector32 - (worldSpaceVector * vector32:Dot(worldSpaceVector))).Unit
    local v284 = CFrame.fromMatrix(Vector3.new(0, 0, 0), unit:Cross(-worldSpaceVector), unit, -worldSpaceVector) * v269:Inverse()
    local v285 = v280 + Vector3.new(offset[1], offset[2] - (Config.PUT.DOWN * a259), offset[3])

    return (CFrame.new(v285) * turned(offset[4], offset[5], offset[6])) * v284 * CFrame.new(-v265)
end

function v9.Step(a286)
    --[[
      name: Step
      line: 583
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
        posed (copy, index: 33)
        carried (copy, index: 34)
        v31 (ref,  index: 35)
        moveTime (ref,  index: 36)
        v43 (copy, index: 37)
        v35 (ref,  index: 38)
        v12 (copy, index: 39)
        v72 (ref,  index: 40)
        alpha2 (ref,  index: 41)
        v47 (ref,  index: 42)
        v48 (ref,  index: 43)
        Spring (copy, index: 44)
        turned (copy, index: 45)
        v24 (ref,  index: 46)
        v25 (ref,  index: 47)
        v70 (ref,  index: 48)
        v71 (ref,  index: 49)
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
    local v287 = v15
    local v288 = v16
    local feel2 = feel
    local v290 = v18

    if not v287 or not v288 or not feel2 or not v290 then
        return nil
    end

    local blocked
    local v292
    local v293
    local v294 = math.clamp(a286.dt, 0.004166666666666667, 0.1)

    if clampedValue < 1 then
        local now2 = a286.now
        local now3 = now or a286.now
        local v297 = math.max(now2 - now3, 0)
        local v298 = math.min(v297 * clampedValue, 0.1)

        if 0 < v39 then
            local v299 = math.min(v39, v297, 0.016666666666666666)
            v298 += v299
            v39 -= v299
        end

        total += (v297 - v298)
        v294 = math.max(v298, 1e-04)
    end

    now = a286.now
    local v300 = a286.now - total
    table.clear(fx)
    table.move(v55, 1, #v55, 1, fx)
    table.clear(v55)
    local v301 = v60.use and (Moves.USE[v287.id] or Moves.USE[v287.kind])

    if v301 and v63 <= v300 then
        v63 = v300 + v301.every
        table.insert(fx, v301.fx)
        Feel.knock(feel2, "bite", 0.5)
    end

    local v302, v303 = running(v300)
    share = 0

    if v302 then
        tell(v302, v23, v303)
        v23 = v303

        if v32 and v32 <= v300 then
            v32 = nil

            for _, v305 in v33 do
                Feel.knock(feel2, v305)
            end

            table.clear(v33)
            Feel.knock(feel2, "blow", v28)
        end

        if 1 <= v303 then
            v19 = nil
            move = ""
            v303 = 0
            v302 = nil
        end

        share = v303
    end

    alpha *= math.exp(-Config.LEFT.FADE * v294)
    table.clear(movers)

    for v306, v307 in v42 do
        movers[v306] = v307
    end

    if v302 and v302.movers then
        for v308, mover in v302.movers do
            movers[v308] = Track.sample(mover, v303)
        end
    end

    local lookVector = a286.cam.LookVector
    local rotationY = math.atan2(-lookVector.X, -lookVector.Z)
    local v312 = math.asin((math.clamp(lookVector.Y, -1, 1)))
    local v313 = 0
    local v314 = 0

    if v44 and v45 then
        v313 = ((rotationY - v44) + math.pi) % math.tau - math.pi
        v314 = v312 - v45

        if 1.2 < math.abs(v313) or 1.2 < math.abs(v314) then
            v313 = 0
            v314 = 0
        end
    end

    v44 = rotationY
    v45 = v312
    local v315 = a286.vel
    if not v315 then
        local y
        local v317 = not rootY and 0 or (a286.rootY - rootY) / v294

        if not (150 < math.abs(v317)) then
            y = v317
        else
            y = 0
        end

        v315 = Vector3.new(0, y, 0)
    end

    rootY = a286.rootY
    local objectSpaceVector = CFrame.Angles(0, rotationY, 0):VectorToObjectSpace(v315)
    local aims = a286.aiming and v288.gun and move ~= "reload"
    local v320 = not v288.gun and 0.2 or Config.AIM.TIME
    local clampedValue2 = raised
    local v322 = if aims then v294 else -v294
    raised = math.clamp(clampedValue2 + (v322 / v320), 0, 1)
    blocked = if const wall = a286.wall then math.clamp((Config.WALL.FAR - wall) / (Config.WALL.FAR - Config.WALL.NEAR), 0, 1) else 0
    local step = Feel.step
    local v325 = {yaw = math.deg(v313), pitch = math.deg(v314), velocity = vector.create(objectSpaceVector.X, objectSpaceVector.Y, objectSpaceVector.Z), grounded = a286.grounded, crouched = a286.sliding, aims = aims, raised = raised, aim = feel2.pose.at[1], phase = a286.bobPhase % math.tau}
    local body = Moves.body

    if move == "swing" and not v31 then
        v292 = math.min(v303 + (0 / moveTime), 1)
    else
        v292 = v303
    end

    v325.goal = posed(carried(body(v302, v292, v43), v35, v303), v294)
    v325.strike = move == "swing"
    v325.still = v31
    v325.sprinting = a286.sliding and move ~= "reload"
    v325.blocked = blocked
    local v327 = step(feel2, v325, v294)
    local offset = v327.offset
    local v329 = v12 / math.tan((math.rad(math.clamp(a286.fov, 20, 110) / 2)))
    v72 = v329
    local vector3 = Vector3.new(v288.hip[1], v288.hip[2], v288.hip[3] * v329)
    local y = -v290.sightY

    if v288.cheek then
        v293 = math.max(v290.back - v288.cheek, 0.6)
    else
        v293 = v288.eye * v329
    end

    local vector32 = Vector3.new(0, y, -v293)
    local v333 = v327.aim[1]
    local v334 = v327.aim[2]

    if not v288.gun then
        v333 = 0
        v334 = 0
    end

    local arc = Config.AIM.ARC
    local v336 = math.sin(math.pi * v333)
    local v337 = math.sin(math.pi * v334)
    local sprint = Config.SPRINT
    local wall2 = Config.WALL
    local v340 = 1 - math.clamp(v333, 0, 1)
    alpha2 = 1 - v340
    local v341 = v327.sprint[1] * v340
    local v342 = v327.sprint[2] * v340
    local v343 = vector3 + ((vector32 - vector3) * v333) + Vector3.new((offset[1] + (arc[1] * v336)) + (sprint.at[1] * v341), ((offset[2] + (arc[2] * v336)) + (sprint.at[2] * v341)) - (v327.wall[1] * wall2.DOWN), (offset[3] + (arc[3] * v336)) + (sprint.at[3] * v341) + (v327.wall[1] * wall2.BACK))

    if not v288.gun then
        v343 = Vector3.new(v343.X, v343.Y, (math.min(v343.Z, -(v288.near or 0.85) * v329)))
    end

    local v344 = 1 - v334
    local follow = Spring.follow
    local v346 = v47
    local v347 = v48
    local v348 = a286.dropping and 1 or 0
    local v349, v350 = follow(v346, v347, v348, Config.PUT.RATE, v294)
    v47 = v349
    v48 = v350
    local v351 = v343 - Vector3.new(0, 1, 0) * (Config.PUT.DOWN * v47)
    local v352 = 0

    if v288.gun then
        local v353 = math.max(-v290.muzzle.Z, 0.5)
        local v354 = v288.tilt
            or math.deg((math.asin((math.clamp((v290.sightY - v290.muzzle.Y - (v288.front or 0.05)) / v353, -0.07, 0.07)))))
        v352 = v354
    end

    local v355 = CFrame.new(v351) * turned((((((((v288.turn[1] + v24) * v344) + (v352 * v333)) + offset[4]) + (arc[4] * v337)) + (sprint.turn[1] * v342)) - (v327.wall[2] * wall2.PITCH)) - (v47 * Config.PUT.PITCH), (((((v288.turn[2] + v25) * v344) + (0 * v333)) + offset[5]) + (arc[5] * v337)) + (sprint.turn[2] * v342), (((v288.turn[3] * v344) + offset[6]) + (arc[6] * v337)) + (sprint.turn[3] * v342) + (v327.wall[2] * wall2.ROLL))

    if v288.bow and v15 and v15.bow then
        local follow2 = Spring.follow
        local v357 = v70
        local v358 = v71
        local v359 = v60.draw and 1 or 0
        v70, v71 = follow2(v357, v358, v359, 9, v294)
        v355 = bowFrame(v15.bow, offset, v329, v47, a286.bowFull)
    end

    v53 = v355
    local v360 = v288.hideItem == true

    if v302 and v302.hide then
        v360 = v360 or v302.hide[1] <= v303 and v303 < v302.hide[2]
    end

    local left = nil
    cframe = nil

    if v288.dual then
        if v302 and move == "hurl" and v302.leftHide and v302.leftHide[1] <= v303 and not leftOut then
            leftOut = true
            v65 = v300
            v66 = false
        end

        local body2 = Moves.body
        local v363 = v302 and v302.leftBody and {body = v302.leftBody} or nil
        local v364 = body2(v363, v303, v68)
        local v365 = if v302 then v36 else nil
        local v366 = carried(v364, v365, v303)
        local vector33 = Vector3.new((-v288.hip[1] - (offset[1] - v43[1])) + v366[1], ((v288.hip[2] + (offset[2] - v43[2])) + v366[2]) - (Config.PUT.DOWN * v47), (v288.hip[3] * v329 + (offset[3] - v43[3])) + v366[3])
        local vector34 = Vector3.new(vector33.X, vector33.Y, (math.min(vector33.Z, -(v288.near or 0.85) * v329)))
        cframe = CFrame.new(vector34) * turned(((v288.turn[1] + (offset[4] - v43[4])) + v366[4]) - (v47 * Config.PUT.PITCH), (-v288.turn[2] - (offset[5] - v43[5])) + v366[5], -v288.turn[3] - (offset[6] - v43[6]) + v366[6])
        local v369 = leftOut
            or v302 ~= nil and v302.leftHide ~= nil and v302.leftHide[1] <= v303 and v303 < v302.leftHide[2]

        if not v369 and not v288.hideItem then
            local cframe2 = cframe
            left = CFrame.new(cframe2.Position * shrink) * cframe2.Rotation
        end

        if v369 then
            cframe = nil
        end
    end

    return {left = left, frame = CFrame.new(v355.Position * shrink) * v355.Rotation, movers = movers, hidden = v360, fx = fx}
end

local function gripOf(a372, key: string)
    --[[
      name: gripOf
      line: 801
    ]]
    local weld = a372[key].hand.weld
    local part1 = weld.Part1
    local v376 = part1 and part1:FindFirstChild(key .. "GripAttachment")

    if part1 and v376 and v376:IsA("Attachment") then
        return (a372.root.CFrame * weld.C0) * weld.C1:Inverse() * v376.CFrame
    end

    return nil
end

local function armScale(a378)
    --[[
      name: armScale
      line: 814
      upvalues:
        shrink (copy, index: 1)
        Config (copy, index: 2)
        v16 (ref,  index: 3)
    ]]
    local v379
    local number = tonumber(a378.viewScale)

    if number and 0 < number then
        v379 = math.clamp(number / shrink, 0.3, 0.8)
    else
        v379 = Config.HANDS.ARM_SCALE
    end

    local v381 = v16

    if v381 and (v381.gun or v381.bow) then
        return (math.min(v379, 0.42))
    end

    return v379
end

function v9.Draw(parent: Instance?, a383, a384, a385, a386)
    --[[
      name: Draw
      line: 822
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
        v72 (ref,  index: 10)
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
    local v387 = v16
    local v388 = v18

    if not v387 or not v388 or a384 ~= v15 then
        Arms.hideAll()
        return
    end

    local v389
    local v390
    local v391
    local v392 = Arms.of(a385)
    if not v392 then
        return
    end

    local resize = Arms.resize
    local number = tonumber(a384.viewScale)

    if number and 0 < number then
        v389 = math.clamp(number / shrink, 0.3, 0.8)
    else
        v389 = Config.HANDS.ARM_SCALE
    end

    local v395 = v16

    if not v395 or not v395.gun and not v395.bow then
        v390 = v389
    else
        v390 = math.min(v389, 0.42)
    end

    resize(v392, v390)
    local v396 = {}
    local v397 = a383 * CFrame.new(v53.Position * shrink) * v53.Rotation

    if a384.pan then
        v396.pan = v397:PointToObjectSpace(a384.pan.WorldPosition) / shrink
    end

    local part, worldSpaceFwd, size, position, v402
    local v403
    local v404, v405 = false, false
    local rod = a384.rod

    if rod and rod.part then
        part = rod.part
        worldSpaceFwd = a384.handle.CFrame:VectorToWorldSpace(rod.fwd)
        size = part.Size
        local x = size.X

        if not (size.Y <= x) then
            v404 = true
        else
            local x2 = size.X

            if not (size.Z <= x2) then
                v404 = true
            else
                v403 = part.CFrame.RightVector
                v405 = true
            end
        end
    end

    if v404 then
        local y = size.Y

        if not (size.Z <= y) then
            v403 = part.CFrame.LookVector
        else
            v403 = part.CFrame.UpVector
        end

        v405 = true
    end

    if v405 then
        local v410
        local v411 = math.max(size.X, size.Y, size.Z) / 2
        position = part.Position
        v402 = v403 * v411

        if not (0 <= v403:Dot(worldSpaceFwd)) then
            v410 = -1
        else
            v410 = 1
        end

        v396.rod = v397:PointToObjectSpace(position + (v402 * v410)) / shrink
    end

    if const xbow = a384.xbow then
        local string = movers.string or 0
        v396.string = xbow.nut:Lerp(xbow.brace, string) / shrink
    end

    if v387.bow then
        v49 = Arms.fist(v392, "Left", v53, 8, -6)
        local v414 = not a386 and Vector3.new(0, 0, 0) or (v53 * CFrame.new(a386 / shrink)).Position
        local v415 = v414 - Vector3.new(-0.10000000149011612, 0.550000011920929, 0) * (1 - math.clamp(((-v414.Z / v72) - 0.25) / 0.85, 0, 1))

        if a386 then
            v391 = Arms.fist(v392, "Right", CFrame.new(v415) * v53.Rotation, 0, 0)
        else
            v391 = Arms.fist(v392, "Right", cframe2 * v53.Rotation, 0, 0)
        end
    elseif v387.onLeft then
        local onLeft = v387.onLeft
        v49 = Arms.fist(v392, "Left", v53 * turned(onLeft[1], onLeft[2], onLeft[3]), 0, 0)
        local v417 = v53.Position - Vector3.new(v387.hip[1], v387.hip[2], v387.hip[3] * v72)
        v391 = Arms.fist(v392, "Right", CFrame.new(Vector3.new(0.6200000047683716, -0.7799999713897705, -1.149999976158142) + (v417 * 0.4)) * CFrame.Angles(-0.4363323129985824, 0.17453292519943295, 0), 0, 0)
    elseif v387.fists then
        v391 = Arms.fist(v392, "Right", v53, 0, 0)

        if const cframe3 = cframe then
            v49 = Arms.fist(v392, "Left", cframe3, 0, 0)
        else
            local holding = Arms.holding
            local newCFrame = CFrame.new
            local belt = hands.BELT
            v49 = holding(v392, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)
        end
    elseif v387.dual then
        v391 = Arms.holding(v392, "Right", v53, false)

        if const cframe4 = cframe then
            v49 = Arms.fist(v392, "Left", cframe4, 0, 0)
        else
            local holding = Arms.holding
            local newCFrame = CFrame.new
            local belt = hands.BELT
            v49 = holding(v392, "Left", newCFrame((Vector3.new(belt[1], belt[2], belt[3]))), false)
        end
    else
        local v426

        if not v387.aimRight or not (0 < alpha2) then
            v426 = v53
        else
            local v427 = v53
            local newCFrame = CFrame.new
            local aimRight = v387.aimRight
            v426 = v427 * newCFrame(Vector3.new(aimRight[1], aimRight[2], aimRight[3]) * alpha2)
        end

        v391 = Arms.holding(v392, "Right", v426, false)
        v49 = leftOn(v392, v53, share, v396):Lerp(v50, alpha)
    end

    v392.model.Parent = parent
    local v430 = v387.left
    local lsh = movers.lsh
    local v432 = v19

    if lsh and 0 < lsh and v432 and v432.leftFrom and v387.left then
        local left = v387.left
        local leftFrom = v432.leftFrom
        v430 = {left[1] + ((leftFrom[1] - left[1]) * lsh), left[2] + ((leftFrom[2] - left[2]) * lsh), left[3] + ((leftFrom[3] - left[3]) * lsh)}
    end

    Arms.draw(v392, a383, v391, v49, nil, v387.shoulder, shrink, v430)

    if v387.fists and not v387.hideItem then
        local v435 = gripOf(v392, "Right")

        if v435 and a384.model then
            a384.model:PivotTo(v435 * a384.gripInv * a384.pivotRel)
        end

        local leftFist = a384.leftFist
        local v437 = gripOf(v392, "Left")

        if leftFist and v437 then
            leftFist.part.CFrame = v437 * leftFist.rel

            for _, v439 in leftFist.extra do
                v439.part.CFrame = leftFist.part.CFrame * v439.rel
            end
        end
    end

    if 0.01 < (movers.rod or 0) and not a384.rod then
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

        local x = 0.8 * v388.muzzle.Magnitude
        local position2 = (v49 * CFrame.new(v392.Left.grip)).Position
        local worldSpaceVector = v53:VectorToWorldSpace(Vector3.new(0, 0, 1))
        local v444 = position2 + worldSpaceVector * ((x / 2) - 0.05)
        local v445 = CFrame.fromMatrix(v444 * shrink, worldSpaceVector, worldSpaceVector:Cross(Vector3.new(1, 0, 0)).Unit)
        handsRamrod.Size = Vector3.new(x, 0.05, 0.05) * shrink
        handsRamrod.CFrame = a383 * v445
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
      line: 945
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
      line: 952
      upvalues:
        Arms (copy, index: 1)
    ]]
    Arms.start()
    Arms.of(nil)
end

function v9.ReleaseIn(a446)
    --[[
      name: ReleaseIn
      line: 958
      upvalues:
        total (ref, index: 1)
        v19 (ref, index: 2)
        move (ref, index: 3)
        v21 (ref, index: 4)
        moveTime (ref, index: 5)
    ]]
    a446 -= total
    local v447 = v19

    return if not v447 or move ~= "throw" and move ~= "place" and move ~= "hurl" then 0 elseif const v448 = v447.loose
        or v447.hide and v447.hide[1] then (math.max(0, (v21 + (v448 * moveTime)) - a446)) else 0
end

function v9.Throwing(a449)
    --[[
      name: Throwing
      line: 969
      upvalues:
        v9 (copy, index: 1)
    ]]
    return 0 < v9.ReleaseIn(a449)
end

function v9.SetLeftOut(a450, a451)
    --[[
      name: SetLeftOut
      line: 975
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
    local v452 = a451 - total

    if a450 then
        v66 = true

        if not leftOut and move ~= "hurl" then
            leftOut = true
            v65 = v452
        end
    elseif leftOut and move ~= "hurl" and (v66 or 1 < v452 - v65) then
        leftOut = false
        v66 = false
        local v453 = Moves.catch()
        v35 = nil
        v36 = nil

        if move ~= "" then
            alpha = 1
            v50 = v49
        end

        v19 = v453
        move = v453 and "catch" or ""
        v21 = v452
        local time = v453 and v453.time or 1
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
      line: 989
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
    local v455 = v18
    local v456 = Arms.of(nil)
    local v457 = {}
    v457.kind = v15 and v15.kind
    v457.move = move
    v457.share = share
    v457.moveTime = moveTime
    v457.stopping = v31
    v457.stopAt = v26
    v457.clock = os.clock() - total
    v457.muzzle = v455 and {v455.muzzle.X, v455.muzzle.Y, v455.muzzle.Z}
    v457.support = v455 and v455.support and {v455.support.X, v455.support.Y, v455.support.Z}
    v457.sightY = v455 and v455.sightY
    v457.raised = raised
    v457.back = v455 and v455.back
    v457.parts = parts
    v457.hipTurn = {v24, v25}
    v457.arms = v456 ~= nil
    v457.gun = {v53.X, v53.Y, v53.Z}
    v457.up = {v53.UpVector.X, v53.UpVector.Y, v53.UpVector.Z}
    v457.armScale = v456 and v456.scale
    v457.step = v34
    v457.leftOut = leftOut
    v457.lefty = v19 ~= nil and v19.leftBody ~= nil
    return v457
end

v9.SetHold = Holds.set

function v9.TryBlow(tryBody)
    --[[
      name: TryBlow
      line: 1021
      upvalues:
        Moves (copy, index: 1)
    ]]
    Moves.tryBody = tryBody
end

v9.BLOW = Moves.BLOW

function v9.SwingShare()
    --[[
      name: SwingShare
      line: 1027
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
      line: 1032
      upvalues:
        total (ref, index: 1)
    ]]
    return total
end

function v9.SetClock(a459: number, a460)
    --[[
      name: SetClock
      line: 1037
      upvalues:
        clampedValue (ref, index: 1)
        v39 (ref, index: 2)
    ]]
    clampedValue = math.clamp(a459, 0, 1)

    if not (1 <= clampedValue) then
        v39 += math.max((a460 or 0), 0)
    else
        v39 = 0
    end
end

return v9