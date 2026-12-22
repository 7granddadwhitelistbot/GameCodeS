local Config = require(script.Parent:WaitForChild("Config"))
local Rig = require(script.Parent:WaitForChild("Rig"))
local Spring = require(script.Parent:WaitForChild("Spring"))
local feel = Config.FEEL
local sway = Config.SWAY
local step = Config.STEP
local land = Config.LAND
local idle2 = Config.IDLE
local aim = Config.AIM
local kick = Config.KICK
local sprint = Config.SPRINT
local wall = Config.WALL
local v13 = {}
local v14 = {0, 0, 0, 0, 0, 0}

local function tune(weight, a17)
    --[[
      name: tune
      line: 74
      upvalues:
        aim (copy, index: 1)
        sprint (copy, index: 2)
        wall (copy, index: 3)
        Rig (copy, index: 4)
        feel (copy, index: 5)
    ]]
    local hz = aim.HZ
    local hz2 = sprint.HZ
    local hz3 = wall.HZ

    return {hand = Rig.tune(feel.hand, weight.hand), strike = Rig.tune(feel.hand, weight.hand * 3.2), sway = Rig.tune(feel.sway, weight.sway), arm = Rig.tune(feel.arm, weight.arm), gun = Rig.tune(feel.gun, weight.gun), pose = Rig.tune({hz = {hz[1] / a17, hz[2] / a17, hz2[1], hz2[2], hz3[1], hz3[2]}, damping = {aim.DAMPING[1], aim.DAMPING[2], sprint.DAMPING[1], sprint.DAMPING[2], wall.DAMPING[1], wall.DAMPING[2]}}, 1)}
end

function v13.new(kick, weight, a23, a24)
    --[[
      name: new
      line: 98
      upvalues:
        Rig (copy, index: 1)
        tune (copy, index: 2)
        v14 (copy, index: 3)
    ]]
    local hand = Rig.new()
    hand.at = table.clone(a24)

    return {
        clock = 0,
        left = 0,
        raised = 0,
        there = false,
        velocity = Vector3.new(0, 0, 0),
        grounded = true,
        crouched = false,
        fall = 0,
        phase = 0,
        stride = 0,
        moving = 0,
        shotAt = -math.huge,
        count = 0,
        kick = kick,
        weight = weight,
        tunings = tune(weight, a23),
        hand = hand,
        sway = Rig.new(),
        arm = Rig.new(),
        gun = Rig.new(),
        pose = Rig.new(),
        goal = table.clone(a24),
        old = table.clone(a24),
        new = table.clone(a24),
        oldPose = table.clone(v14),
        out = {offset = {0, 0, 0, 0, 0, 0}, aim = {0, 0}, sprint = {0, 0}, wall = {0, 0}}
    }
end

local function chance(a27)
    --[[
      name: chance
      line: 132
    ]]
    a27.count += 1
    local v28 = math.sin((a27.count * 12.9898) + 4.1) * 43758.5453

    return ((v28 - math.floor(v28)) * 2) - 1
end

local function about(a30, a31)
    --[[
      name: about
      line: 139
    ]]
    a30.count += 1
    local v32 = math.sin((a30.count * 12.9898) + 4.1) * 43758.5453

    return ((((v32 - math.floor(v32)) * 2) - 1) * a31) + 1
end

local function wave(a34: number, a35)
    --[[
      name: wave
      line: 143
    ]]
    return (math.clamp(math.noise(a34, (a35 * 7.31) + 0.5, 0.77) * 2, -1, 1))
end

function v13.shot(a36, a37)
    --[[
      name: shot
      line: 149
      upvalues:
        kick (copy, index: 1)
    ]]
    local kick2 = a36.kick
    local v39 = a36.clock - a36.shotAt
    local v40 = kick.PAUSE < v39
    a36.shotAt = a36.clock
    local v41 = if v40 then kick.FIRST else kick.REST
    local v42 = v41 * (a37 or 1)
    local v43 = kick2.side * 0.004
    a36.count += 1
    local v44 = math.sin((a36.count * 12.9898) + 4.1) * 43758.5453
    local v45 = v43 * (((v44 - math.floor(v44)) * 2) - 1)
    local rise = kick2.rise
    local noise = a36.weight.noise
    a36.count += 1
    local v48 = math.sin((a36.count * 12.9898) + 4.1) * 43758.5453
    local v49 = rise * (((((v48 - math.floor(v48)) * 2) - 1) * noise) + 1)
    local back = kick2.back
    local noise2 = a36.weight.noise
    a36.count += 1
    local v52 = math.sin((a36.count * 12.9898) + 4.1) * 43758.5453
    local v53 = back * (((((v52 - math.floor(v52)) * 2) - 1) * noise2) + 1)
    local up = kick2.up
    local noise3 = a36.weight.noise
    a36.count += 1
    local v56 = math.sin((a36.count * 12.9898) + 4.1) * 43758.5453
    local v57 = up * (((((v56 - math.floor(v56)) * 2) - 1) * noise3) + 1)
    local side = kick2.side
    a36.count += 1
    local v59 = math.sin((a36.count * 12.9898) + 4.1) * 43758.5453
    local v60 = side * (((v59 - math.floor(v59)) * 2) - 1)
    local roll = kick2.roll
    a36.count += 1
    local v62 = math.sin((a36.count * 12.9898) + 4.1) * 43758.5453
    local v63 = math.sign(((v62 - math.floor(v62)) * 2) - 1) * 0.35
    a36.count += 1
    local v64 = math.sin((a36.count * 12.9898) + 4.1) * 43758.5453
    local v65 = {v45, v49, v53, v57, v60, roll * (v63 + ((((v64 - math.floor(v64)) * 2) - 1) * 0.65))}
    local v66 = {kick2.side * 0.004, kick2.rise, kick2.back, kick2.up, kick2.side, kick2.roll}

    for index = 1, 6 do
        local maxValue = math.abs(v66[index]) * kick.MOST
        a36.arm.at[index] = math.clamp(a36.arm.at[index] + (v65[index] * v42), -maxValue, maxValue)
    end
end

function v13.knock(a69, knockKey, a71)
    --[[
      name: knock
      line: 171
      upvalues:
        Config (copy, index: 1)
        Rig (copy, index: 2)
    ]]
    if const knock2 = Config.KNOCKS[knockKey] then
        local v73 = a69.hand
        local v74 = a69.tunings.hand

        if knock2.gun then
            v73 = a69.gun
            v74 = a69.tunings.gun
        end

        local knock = Rig.knock
        local push = knock2.push
        local v77 = (a71 or 1) * a69.weight.knock
        local noise = a69.weight.noise
        a69.count += 1
        local v79 = math.sin((a69.count * 12.9898) + 4.1) * 43758.5453
        knock(v73, v74, push, v77 * (((((v79 - math.floor(v79)) * 2) - 1) * noise) + 1))
    end
end

local v80 = {0, 0, 0, 0, 0, 0}

local function heel(a82, a83: boolean)
    --[[
      name: heel
      line: 184
      upvalues:
        step (copy, index: 1)
        v80 (copy, index: 2)
        Rig (copy, index: 3)
    ]]
    local heel = step.HEEL
    local v85 = a83 and 1 or -1
    local v86 = math.min(a82.stride, step.MOST) * a82.weight.step
    local noise = step.NOISE
    a82.count += 1
    local v88 = math.sin((a82.count * 12.9898) + 4.1) * 43758.5453
    local v89 = v86 * (((((v88 - math.floor(v88)) * 2) - 1) * noise) + 1)

    if not a83 then
        v89 *= step.LEFT
    end

    v80[1], v80[2], v80[3] = heel[1] * v85, heel[2], heel[3]
    v80[4], v80[5], v80[6] = heel[4], heel[5] * v85, heel[6] * v85
    Rig.knock(a82.sway, a82.tunings.sway, v80, v89)
end

local function walk(a91, a92: number, step2, a94)
    --[[
      name: walk
      line: 199
      upvalues:
        step (copy, index: 1)
        Spring (copy, index: 2)
        heel (copy, index: 3)
    ]]
    local v95 = not a91.grounded and 0 or a92 / step.WALK
    a91.stride += ((v95 - a91.stride) * Spring.share(step.RATE, step2))
    a91.moving = math.min(a91.stride, 1)
    local phase = a91.phase

    if a94 then
        a91.phase = phase + ((a94 - phase) % math.tau)
    else
        a91.phase += (((a92 * step2) / 7) * math.tau)
    end

    if a91.grounded and 0.5 < a92 then
        if phase < math.pi and math.pi <= a91.phase then
            heel(a91, false)
        elseif math.tau <= a91.phase then
            heel(a91, true)
        end
    end

    a91.phase %= math.tau
end

local function changes(a98, a99)
    --[[
      name: changes
      line: 220
      upvalues:
        land (copy, index: 1)
        v80 (copy, index: 2)
        Rig (copy, index: 3)
        Config (copy, index: 4)
        sway (copy, index: 5)
    ]]
    local velocity = a99.velocity
    local velocity2 = a98.velocity
    local sway2 = a98.tunings.sway

    if a99.grounded and not a98.grounded then
        local v103 = math.min(a98.fall * land.AT, land.AT_MAX)
        local v104 = math.min(a98.fall * land.TURN, land.TURN_MAX)
        v80[1], v80[2] = 0, -v103
        v80[3] = 0
        local v105 = -v104
        local roll = land.ROLL
        a98.count += 1
        local v107 = math.sin((a98.count * 12.9898) + 4.1) * 43758.5453
        v80[4], v80[5], v80[6] = v105, 0, (roll * (((v107 - math.floor(v107)) * 2) - 1)) * math.min(a98.fall / 20, 1)
        Rig.knock(a98.sway, sway2, v80, 1)
    elseif not a99.grounded and a98.grounded and 1 < velocity.y then
        Rig.knock(a98.sway, sway2, Config.JUMP, 1)
    end

    a98.grounded = a99.grounded
    a98.fall = a99.grounded and 0 or math.max(0, -velocity.y)
    local hitch = sway.HITCH
    local clampedValue = math.clamp(velocity.x - velocity2.x, -30, 30)
    local clampedValue2 = math.clamp(velocity.z - velocity2.z, -30, 30)
    v80[1], v80[2], v80[3] = -clampedValue * hitch[1], 0, -clampedValue2 * hitch[2]
    v80[4], v80[5], v80[6] = -clampedValue2 * hitch[3], 0, -clampedValue * hitch[4]
    Rig.knock(a98.sway, sway2, v80, 1)
    a98.velocity = velocity

    if a99.crouched ~= a98.crouched then
        a98.crouched = a99.crouched
        local knock = Rig.knock
        local sway3 = a98.sway
        local crouch = Config.CROUCH
        local v114 = a99.crouched and 1 or -1
        knock(sway3, sway2, crouch, v114)
    end
end

local function ease(a116)
    --[[
      name: ease
      line: 248
    ]]
    return a116 * a116 * (3 - (a116 * 2))
end

local v117 = {0, 0, 0, 0, 0, 0}
local v118 = {0, 0, 0, 0, 0, 0}
local v119 = {0, 0, 0, 0, 0, 0}

local function swayGoal(a121, a122, clampedValue: number)
    --[[
      name: swayGoal
      line: 256
      upvalues:
        sway (copy, index: 1)
        v117 (copy, index: 2)
        step (copy, index: 3)
    ]]
    local v124 = a122.yaw / clampedValue
    local v125 = a122.pitch / clampedValue
    local v126 = v124 / (math.abs(v124) + sway.HALF)
    local v127 = v125 / (math.abs(v125) + sway.HALF)
    local lead = a121.weight.lead
    local velocity = a122.velocity
    local v130 = math.sin(a121.phase) * a121.stride
    v117[1] = v126 * sway.AT[1] - (velocity.x * sway.STRAFE) + (v130 * step.SIDE)
    v117[2] = -v127 * sway.AT[2] - (math.clamp(velocity.y, -sway.FALL_MAX, sway.FALL_MAX) * sway.FALL)
    v117[3] = 0
    v117[4] = (v127 * sway.TURN[1]) * lead
    v117[5] = (v126 * sway.TURN[2]) * lead + (velocity.x * sway.STRAFE_YAW)
    v117[6] = v126 * sway.ROLL - (velocity.x * sway.STRAFE_ROLL) + (v130 * step.ROLL)
end

local function idle(a132, a133, offset)
    --[[
      name: idle
      line: 272
      upvalues:
        idle2 (copy, index: 1)
    ]]
    local clock = a132.clock
    local v136 = 1 + (idle2.AIM_SHARE - 1) * a133.steady
    local v137 = not a133.crouched and 1 or idle2.CROUCH_SHARE
    local v138 = v136 * v137
    local v139 = v138 * (1 + (idle2.MOVING * a132.moving))
    local v140 = clock * idle2.BREATH_HZ * math.tau

    local function chest(a142: number)
        --[[
          name: chest
          line: 277
        ]]
        return (math.sin(a142) + (math.sin((a142 * 2) + 0.7) * 0.32)) / 1.2
    end

    local v143 = clock * idle2.DRIFT_HZ
    local v144 = clock * idle2.TREMBLE_HZ
    offset[1] += ((math.clamp(math.noise(v143, 7.81, 0.77) * 2, -1, 1) * idle2.DRIFT[1]) * v139)
    offset[2] += (((math.sin(v140) + (math.sin((v140 * 2) + 0.7) * 0.32)) / 1.2 * idle2.BREATH[1]) * v138 + ((math.clamp(math.noise(v143, 15.12, 0.77) * 2, -1, 1) * idle2.DRIFT[1]) * v139))
    local v145 = offset[4]
    local v146 = v140 - 0.6
    offset[4] = v145 + (((math.sin(v146) + (math.sin((v146 * 2) + 0.7) * 0.32)) / 1.2 * idle2.BREATH[2]) * v138)
    offset[4] += ((math.clamp(math.noise(v143, 22.43, 0.77) * 2, -1, 1) * idle2.DRIFT[2] + (math.clamp(math.noise(v144, 44.36, 0.77) * 2, -1, 1) * idle2.TREMBLE)) * v139)
    offset[5] += ((math.clamp(math.noise(v143, 29.74, 0.77) * 2, -1, 1) * idle2.DRIFT[2] + (math.clamp(math.noise(v144, 51.669999999999995, 0.77) * 2, -1, 1) * idle2.TREMBLE)) * v139)
    local v147 = offset[6]
    local v148 = v143 * 0.8
    offset[6] = v147 + (((math.clamp(math.noise(v148, 37.05, 0.77) * 2, -1, 1) * idle2.DRIFT[2]) * 1.4) * v139)
end

function v13.step(a149, a150, a151: number)
    --[[
      name: step
      line: 289
      upvalues:
        changes (copy, index: 1)
        swayGoal (copy, index: 2)
        sway (copy, index: 3)
        kick (copy, index: 4)
        v119 (copy, index: 5)
        Rig (copy, index: 6)
        aim (copy, index: 7)
        v118 (copy, index: 8)
        walk (copy, index: 9)
        v117 (copy, index: 10)
        v14 (copy, index: 11)
        v13 (copy, index: 12)
        idle (copy, index: 13)
    ]]
    local crouchShare
    local clampedValue = math.clamp(a151, 1e-04, 0.1)
    changes(a149, a150)
    swayGoal(a149, a150, clampedValue)
    local velocity = a150.velocity
    local v155 = math.min(math.sqrt(velocity.x * velocity.x + (velocity.z * velocity.z)), sway.MOST)
    local v156 = 1 + (sway.AIM_SHARE - 1) * a150.steady

    if a150.crouched then
        crouchShare = sway.CROUCH_SHARE
    else
        crouchShare = 1
    end

    local v157 = v156 * crouchShare
    local v158 = 1 + (kick.AIM_SHARE - 1) * a150.aim
    local v159 = 1 + (kick.MOVE_SHARE - 1) * a150.aim
    v119[3] = a150.sprinting and 1 or 0
    v119[4] = v119[3]
    v119[5], v119[6] = a150.blocked, a150.blocked
    local v160 = a149.phase
    local v161 = if a150.phase then (a150.phase - v160) % math.tau else nil

    if v161 and math.pi < v161 then
        v161 = 0
        v160 = a150.phase % math.tau
    end

    local tunings = a149.tunings
    local v163 = a149.left + clampedValue
    local flooredValue = math.floor(v163 / Rig.STEP)

    for index = 1, flooredValue do
        local v166
        local v167 = math.min((index * Rig.STEP - a149.left) / clampedValue, 1)
        local v168 = a149.raised + (a150.raised - a149.raised) * v167

        if a150.aims then
            v166 = math.min(v168 / aim.EARLY, 1)
        else
            v166 = math.max(((v168 - 1) / aim.EARLY) + 1, 0)
        end

        v119[1] = v166 * v166 * (3 - (v166 * 2))
        v119[2] = v119[1]

        for index2 = 1, 6 do
            v118[index2] = a149.goal[index2] + ((a150.goal[index2] - a149.goal[index2]) * v167)
        end

        local step = Rig.STEP
        local v171 = if v161 then v160 + v161 * v167 else nil
        walk(a149, v155, step, v171)

        if index == flooredValue then
            a149.oldPose = table.clone(a149.pose.at)
        end

        local tracked = a149.tracked

        if a150.strike then
            local v173

            if tracked then
                for index3 = 1, 6 do
                    local at = a149.hand.at
                    at[index3] += (v118[index3] - tracked[index3])
                end

                v173 = tracked
            else
                v173 = {}
                a149.tracked = v173
            end

            v173[1] = v118[1]
            v173[2] = v118[2]
            v173[3] = v118[3]
            v173[4] = v118[4]
            v173[5] = v118[5]
            v173[6] = v118[6]
        elseif tracked then
            a149.tracked = nil
        end

        if a150.still then
            table.clear(a149.hand.speed)
            a149.hand.speed[1] = 0
            a149.hand.speed[2] = 0
            a149.hand.speed[3] = 0
            a149.hand.speed[4] = 0
            a149.hand.speed[5] = 0
            a149.hand.speed[6] = 0
        else
            Rig.step(a149.hand, tunings.hand, v118)
        end

        Rig.step(a149.sway, tunings.sway, v117)
        Rig.step(a149.arm, tunings.arm, v14)
        Rig.step(a149.gun, tunings.gun, a149.arm.at)
        Rig.step(a149.pose, tunings.pose, v119)
        a149.old, a149.new = a149.new, a149.old

        for index4 = 1, 6 do
            a149.new[index4] = (a149.hand.at[index4] * v159) + (a149.sway.at[index4] * v157) + (a149.gun.at[index4] * v158)
        end
    end

    local there = a150.aims and aim.EARLY <= a150.raised

    if there and not a149.there then
        v13.knock(a149, "sights")
    end

    a149.there = there
    a149.left = v163 - (flooredValue * Rig.STEP)
    a149.clock += clampedValue
    a149.raised = a150.raised
    a149.goal = table.clone(a150.goal)
    local v178 = a149.left / Rig.STEP
    local out = a149.out
    local at = a149.pose.at
    local oldPose = a149.oldPose

    for index = 1, 6 do
        out.offset[index] = a149.old[index] + ((a149.new[index] - a149.old[index]) * v178)
    end

    for v183, v184 in {out.aim, out.sprint, out.wall} do
        local v185 = (v183 * 2) - 2 + 1
        v184[1] = oldPose[v185] + ((at[v185] - oldPose[v185]) * v178)
        local v186 = (v183 * 2) - 2 + 2
        v184[2] = oldPose[v186] + ((at[v186] - oldPose[v186]) * v178)
    end

    idle(a149, a150, out.offset)

    return out
end

return v13