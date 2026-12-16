local v1 = {
    DAILY = {{id = "d_play", kind = "play", goal = 3, tickets = 0, xp = 150, title = "PLAY %d MATCHES", sub = "Any mode counts"}, {id = "d_elims", kind = "elims", goal = 10, tickets = 0, xp = 150, title = "GET %d ELIMINATIONS", sub = "Any weapon, any mode"}, {id = "d_wins", kind = "wins", goal = 2, tickets = 0, xp = 150, title = "WIN %d MATCHES", sub = "A gun game counts when you place 1st"}},
    WEEKLY = {
        {id = "w_play", kind = "play", goal = 20, tickets = 1, xp = 400, title = "PLAY %d MATCHES", sub = "Any mode counts"},
        {id = "w_elims", kind = "elims", goal = 60, tickets = 1, xp = 450, title = "GET %d ELIMINATIONS", sub = "Any weapon, any mode"},
        {id = "w_wins", kind = "wins", goal = 10, tickets = 1, xp = 500, title = "WIN %d MATCHES", sub = "A gun game counts when you place 1st"},
        {id = "w_mvp", kind = "mvp", goal = 4, tickets = 1, xp = 600, title = "BE MVP %d TIMES", sub = "Top your team's score"},
        {id = "w_sets", kind = "dailySets", goal = 5, tickets = 2, xp = 800, title = "FINISH ALL DAILIES ON %d DAYS", sub = "All three daily quests, on five days this week"}
    },
    DAILY_SET_TICKETS = 1
}
local v2 = {}

for _, v4 in v1.DAILY do
    v2[v4.id] = v4
end

for _, v6 in v1.WEEKLY do
    v2[v6.id] = v6
end

function v1.Def(key)
    --[[
      name: Def
      line: 48
      upvalues:
        v2 (copy, index: 1)
    ]]
    if type(key) ~= "string" then
        return nil
    end

    return v2[key]
end

function v1.Title(a8)
    --[[
      name: Title
      line: 52
    ]]
    return string.format(a8.title, a8.goal)
end

function v1.Gain(a9, a10)
    --[[
      name: Gain
      line: 56
    ]]
    if a9 == "play" then
        return 1
    end

    if a9 == "elims" then
        return (math.max(0, (math.floor((tonumber(a10.kills) or 0)))))
    end

    if a9 == "wins" then
        if a10.won == true then
            return 1
        end

        return 0
    end

    if a9 ~= "mvp" then
        return 0
    end

    if a10.mvp == true then
        return 1
    end

    return 0
end

function v1.Fresh(a11)
    --[[
      name: Fresh
      line: 69
    ]]
    local v12 = {}

    for _, v14 in a11 do
        table.insert(v12, {progress = 0, done = false, claimed = false, id = v14.id, goal = v14.goal, reward = {tickets = v14.tickets, xp = v14.xp}})
    end

    return v12
end

return v1