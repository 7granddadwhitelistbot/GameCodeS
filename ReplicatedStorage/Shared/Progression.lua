local v1 = {
    MAX_LEVEL = 200,
    REWARDS = {participation = {xp = 40}, win = {xp = 60}, kill = {xp = 15}, assist = {xp = 5}, roundWon = {xp = 15}, mvp = {xp = 25}, streak = {xp = 8}},
    KILL_CAP = 12,
    ASSIST_CAP = 12,
    STREAK_CAP = 5,
    ROOKIE_MATCHES = 3,
    ROOKIE_XP_MULT = 1.5,
    XpToNext = (function(a2: number)
        --[[
          name: XpToNext
          line: 33
        ]]
        local v3 = math.max(1, (math.floor(a2))) - 1
        return math.floor((((v3 * 150) + 200 + ((v3 * 10) * v3)) / 5) + 0.5) * 5
    end)
}

function v1.AddXp(a4, xp, a6: number)
    --[[
      name: AddXp
      line: 46
      upvalues:
        v1 (copy, index: 1)
    ]]
    local level
    a4 = math.clamp(math.floor(a4), 1, v1.MAX_LEVEL)
    xp = math.max(0, (math.floor(xp))) + math.max(0, (math.floor(a6)))
    local count = 0

    while a4 < v1.MAX_LEVEL and v1.XpToNext(a4) <= xp do
        xp -= v1.XpToNext(a4)
        a4 += 1
        count += 1
    end

    if v1.MAX_LEVEL <= a4 then
        xp = math.min(xp, v1.XpToNext(a4))
    end

    return {level = level, xp = xp, levelsGained = count}
end

function v1.MatchRewards(a9)
    --[[
      name: MatchRewards
      line: 75
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v10
    local xp
    local rewards = v1.REWARDS
    local lines = {}

    local function add(label, a16, a17)
        --[[
          name: add
          line: 78
          upvalues:
            lines (copy, index: 1)
        ]]
        if 0 < a16 then
            table.insert(lines, {label = label, xp = a17.xp * a16})
        end
    end

    local participation = rewards.participation
    table.insert(lines, {label = "Match played", xp = participation.xp * 1})

    if a9.won then
        local win = rewards.win
        table.insert(lines, {label = "Victory", xp = win.xp * 1})
    end

    local clampedValue = math.clamp(math.floor(a9.kills), 0, v1.KILL_CAP)
    local kill = rewards.kill

    if 0 < clampedValue then
        table.insert(lines, {label = "Eliminations", xp = kill.xp * clampedValue})
    end

    local clampedValue2 = math.clamp(math.floor((a9.assists or 0)), 0, v1.ASSIST_CAP)
    local assist = rewards.assist

    if 0 < clampedValue2 then
        table.insert(lines, {label = "Assists", xp = assist.xp * clampedValue2})
    end

    local clampedValue3 = math.clamp(math.floor(a9.roundsWon), 0, 20)
    local roundWon = rewards.roundWon

    if 0 < clampedValue3 then
        table.insert(lines, {label = "Rounds won", xp = roundWon.xp * clampedValue3})
    end

    if a9.mvp then
        local mvp = rewards.mvp
        table.insert(lines, {label = "MVP", xp = mvp.xp * 1})
    end

    if a9.won and 2 <= a9.streak then
        local v27 = math.min(a9.streak, v1.STREAK_CAP)
        local streak = rewards.streak

        if 0 < v27 then
            table.insert(lines, {label = "Win streak", xp = streak.xp * v27})
        end
    end

    local v29 = 0
    v10 = v29

    for _, v31 in lines do
        v10 += v31.xp
    end

    if a9.matchesPlayed < v1.ROOKIE_MATCHES then
        local xp2 = math.floor(v10 * (v1.ROOKIE_XP_MULT - 1))
        table.insert(lines, {label = "Rookie bonus", xp = xp2})
        v10 += xp2
        xp = v10
    else
        xp = v10
    end

    return {xp = xp, lines = lines}
end

v1.GUN_PLACEMENT_XP = {80, 55, 40, 25, 15, 5}
v1.GUN_KILL = {xp = 8}
v1.GUN_KILL_CAP = 16

function v1.GunGameRewards(a33: number, a34: number, a35)
    --[[
      name: GunGameRewards
      line: 115
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v36
    local xp
    local rewards = v1.REWARDS
    local lines = {}
    table.insert(lines, {label = "Match played", xp = rewards.participation.xp})
    local clampedValue = math.clamp(math.floor(a33), 1, #v1.GUN_PLACEMENT_XP)
    local xp2 = v1.GUN_PLACEMENT_XP[clampedValue]

    if 0 < xp2 then
        local label
        local v43 = {}

        if clampedValue ~= 1 then
            label = "Placement"
        else
            label = "Victory"
        end

        v43.label = label
        v43.xp = xp2
        table.insert(lines, v43)
    end

    local clampedValue2 = math.clamp(math.floor(a34), 0, v1.GUN_KILL_CAP)

    if 0 < clampedValue2 then
        table.insert(lines, {label = "Eliminations", xp = clampedValue2 * v1.GUN_KILL.xp})
    end

    local v45 = 0
    v36 = v45

    for _, v47 in lines do
        v36 += v47.xp
    end

    if a35 < v1.ROOKIE_MATCHES then
        local xp3 = math.floor(v36 * (v1.ROOKIE_XP_MULT - 1))
        table.insert(lines, {label = "Rookie bonus", xp = xp3})
        v36 += xp3
        xp = v36
    else
        xp = v36
    end

    return {xp = xp, lines = lines}
end

v1.MMR_MIN = 0
v1.MMR_MAX = 4000

function v1.MmrDelta(a49, a50, a51, a52, a53)
    --[[
      name: MmrDelta
      line: 148
    ]]
    local v54
    local v55
    local clampedValue = math.clamp((a53 or 0), 0, 1)
    local clampedValue2 = math.clamp((a51 - a52) * 2, -10, 10)

    if a49 then
        v54 = (1 - (clampedValue * 0.35)) * 22 + clampedValue2
    else
        v54 = clampedValue2 * 0.5 + -18
    end

    local clampedValue3 = math.clamp((a50 - 1000) / 1500, -0.5, 0.5)

    if not (0 < v54) then
        v55 = v54 * (clampedValue3 + 1)
    else
        v55 = v54 * (1 - clampedValue3)
    end

    return (math.floor(v55 + 0.5))
end

function v1.GunMmrDelta(a59: number, a60: number, a61, a62)
    --[[
      name: GunMmrDelta
      line: 170
    ]]
    local v63
    local maxValue = math.max(2, (math.floor(a60)))
    local v65 = (1 - ((math.clamp(math.floor(a59), 1, maxValue) - 1) * 2 / (maxValue - 1))) * 20

    if 0 < v65 then
        v65 *= 1 - (math.clamp((a62 or 0), 0, 1) * 0.35)
    end

    local clampedValue = math.clamp((a61 - 1000) / 1500, -0.5, 0.5)

    if not (0 < v65) then
        v63 = v65 * (clampedValue + 1)
    else
        v63 = v65 * (1 - clampedValue)
    end

    return (math.floor(v63 + 0.5))
end

v1.FIRST_MATCH_BOT_DIFFICULTY = 0.03

function v1.BotDifficulty(a67, a68)
    --[[
      name: BotDifficulty
      line: 194
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v69 = a68 or 99

    if v69 < 1 then
        return v1.FIRST_MATCH_BOT_DIFFICULTY
    end

    if v69 < 3 then
        return 0.1
    end

    local v70 = math.clamp(((a67 - 1000) / 1400) + 0.3, 0.1, 0.95)

    if v69 < 6 then
        v70 = math.min(v70, 0.16)
    end

    return v70
end

return v1