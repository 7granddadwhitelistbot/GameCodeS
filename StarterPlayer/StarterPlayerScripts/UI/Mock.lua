local players = game:GetService("Players")
local workspace = game:GetService("Workspace")

return {
    Init = (function(a3)
        --[[
          name: Init
          line: 24
          upvalues:
            players (copy, index: 1)
            workspace (copy, index: 2)
        ]]
        local state = a3.State
        local localPlayer = players.LocalPlayer
        local mvpId = state.MyId()
        local count = 0

        local function mockProfile()
            --[[
              name: mockProfile
              line: 30
              upvalues:
                state (copy, index: 1)
            ]]
            local loadout = {armor = false, items = {"longbow", "obsidian_dagger", "bandage", "smoke_bomb"}, ammo = {arrows = 2}}
            local _ = {}
            state.SetProfile(
                {
                    level = 7,
                    xp = 340,
                    xpToNext = 505,
                    activeLoadout = 1,
                    owned = {},
                    loadout = loadout,
                    loadouts = {{armor = false, items = {"longbow", "obsidian_dagger", "bandage", "smoke_bomb"}, ammo = {arrows = 2}}, {armor = false, items = {"short_bow", "bronze_sword", "throwing_knives", "bandage", "smoke_bomb"}, ammo = {arrows = 1}}, {armor = "hide_armor", items = {"battle_axe", "throwing_knives", "fire_bomb"}}, {armor = "bronze_armor", items = {"war_club", "bandage"}}, {armor = false, items = {"short_bow", "healing_tonic", "smoke_bomb", "bear_trap"}, ammo = {arrows = 1}}},
                    loadoutNames = {"Sniper", "", "Brawler", "Tank", "Support"},
                    stats = {matches = 12, wins = 7, losses = 5, kills = 41, deaths = 22, streak = 2, bestStreak = 4, roundsWon = 38},
                    settings = {}
                }
            )
            state.SetMockAttr("Level", 7)
            state.SetMockAttr("XP", 340)
        end

        local v11 = {"Grimtooth", "Ashfang", "Mossback", "Redhawk", "Stonejaw", "Quickreed", "Emberly", "Thornwick"}
        local v12 = {}
        v12[mvpId] = {"s1_wolf", "s1_legend"}
        v12.b1 = {"s1_frost", "s1_nightwalker"}
        v12.p1 = {"default", ""}
        v12.b2 = {"s1_aurora", "s1_frostborn"}
        v12.b3 = {"s1_diamond", "s1_diamond"}
        v12.p2 = {"s1_longnight", "s1_longnight"}

        local function member(id, name: string, userId, isBot: boolean, kills: number, deaths: number, damage: number, level: number)
            --[[
              name: member
              line: 65
              upvalues:
                v12 (copy, index: 1)
            ]]
            local v22 = v12[id] or {"default", ""}
            return {alive = true, connected = true, assists = 1, banner = v22[1], title = v22[2], id = id, name = name, userId = userId, isBot = isBot, kills = kills, deaths = deaths, damage = damage, level = level, device = ({"pc", "phone", "tablet", "console"})[(#name % 4) + 1], loadout = {armor = "iron_armor", items = {"short_bow", "throwing_knives", "bronze_sword", "fire_bomb"}}}
        end

        local v23 = nil

        local function newSnapshot()
            --[[
              name: newSnapshot
              line: 87
              upvalues:
                v23 (ref,  index: 1)
                state (copy, index: 2)
                member (copy, index: 3)
                mvpId (copy, index: 4)
                localPlayer (copy, index: 5)
                v11 (copy, index: 6)
            ]]
            v23 = {
                matchId = "mock",
                mapId = "SunstoneTemple",
                mapName = "Sunstone Temple",
                mapThumb = "",
                phase = "Intro",
                round = 1,
                roundsToWin = 3,
                ringRadius = 0,
                ringCenter = false,
                phaseEndsAt = state.Now() + 4,
                teams = {{name = "Wolf", score = 0, members = {member(mvpId, localPlayer.DisplayName, localPlayer.UserId, false, 0, 0, 0, 7), member("b1", v11[1], false, true, 0, 0, 0, 5), (member("p1", "Roblox", 1, false, 0, 0, 0, 12))}}, {name = "Raven", score = 0, members = {member("b2", v11[2], false, true, 0, 0, 0, 6), member("b3", v11[3], false, true, 0, 0, 0, 4), (member("p2", "builderman", 156, false, 0, 0, 0, 9))}}}
            }
            return v23
        end

        local function push()
            --[[
              name: push
              line: 122
              upvalues:
                state (copy, index: 1)
                v23 (ref,  index: 2)
            ]]
            state.InjectSnapshot(v23)
        end

        local function setPhase(phase, a28)
            --[[
              name: setPhase
              line: 125
              upvalues:
                v23 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            v23.phase = phase
            v23.phaseEndsAt = state.Now() + a28
            state.InjectSnapshot(v23)
        end

        local function find(a30)
            --[[
              name: find
              line: 130
              upvalues:
                v23 (ref, index: 1)
            ]]
            for teamKey = 1, 2 do
                for _, member in v23.teams[teamKey].members do
                    if member.id == a30 then
                        return member, teamKey
                    end
                end
            end

            return nil, nil
        end

        local function eliminate(a35, victimId, a37: string, a38: boolean)
            --[[
              name: eliminate
              line: 140
              upvalues:
                find (copy, index: 1)
                state (copy, index: 2)
                v23 (ref,  index: 3)
                mvpId (copy, index: 4)
            ]]
            local v39, victimTeam = find(victimId)
            local v41 = if a35 then find(a35) else nil

            if not v39 then
                return
            end

            v39.alive = false
            v39.deaths += 1

            if v41 then
                v41.kills += 1
                v41.damage += 100
            end

            local injectEvent = state.InjectEvent
            local v43 = {assistId = false, killerTeam = 0, killerId = a35 or false, victimId = victimId, weaponId = a37
                or false, headshot = a38 == true, killerName = if v41 then v41.name else false}
            v43.victimName = v39.name
            v43.victimTeam = victimTeam
            injectEvent("Elimination", v43)
            state.InjectSnapshot(v23)

            if victimId == mvpId then
                state.SetMockAttr("Alive", false)
            end
        end

        local function resetAlive()
            --[[
              name: resetAlive
              line: 168
              upvalues:
                v23 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            for _, member in v23.teams[1].members do
                member.alive = true
            end

            for _, member in v23.teams[2].members do
                member.alive = true
            end

            state.SetMockAttr("Alive", true)
            state.SetMockAttr("SpectateMode", "none")
        end

        local v49 = {
            intro = (function()
                --[[
                  line: 179
                  upvalues:
                    newSnapshot (copy, index: 1)
                    state (copy, index: 2)
                    v23 (ref,  index: 3)
                ]]
                newSnapshot()
                state.SetMockAttr("State", "Match")
                state.SetMockAttr("MatchId", "mock")
                state.SetMockAttr("Team", 1)
                state.SetMockAttr("Alive", true)
                state.InjectSnapshot(v23)
                state.InjectEvent("MatchStart", {matchId = "mock", mapName = v23.mapName, mapThumb = v23.mapThumb, teams = v23.teams})
            end)
        }

        v49.preround = function()
            --[[
              line: 188
              upvalues:
                v23 (ref,  index: 1)
                v49 (copy, index: 2)
                resetAlive (copy, index: 3)
                state (copy, index: 4)
            ]]
            if not v23 then
                v49.intro()
            end

            resetAlive()
            v23.phase = "PreRound"
            v23.phaseEndsAt = state.Now() + 8
            state.InjectSnapshot(v23)
            state.InjectEvent("RoundStart", {round = v23.round})
        end

        v49.live = function()
            --[[
              line: 196
              upvalues:
                v23 (ref,  index: 1)
                v49 (copy, index: 2)
                state (copy, index: 3)
            ]]
            if not v23 then
                v49.intro()
            end

            v23.phase = "Live"
            v23.phaseEndsAt = state.Now() + 75
            state.InjectSnapshot(v23)
        end

        v49.feed = function()
            --[[
              line: 202
              upvalues:
                eliminate (copy, index: 1)
            ]]
            eliminate("b2", "b1", "longbow", false)
            task.wait(0.4)
            eliminate("p1", "b3", "throwing_knives", true)
            task.wait(0.4)
            eliminate("p2", "p1", "war_club", false)
        end

        v49.mykill = function(a50)
            --[[
              line: 209
              upvalues:
                eliminate (copy, index: 1)
                mvpId (copy, index: 2)
            ]]
            eliminate(mvpId, (a50 or "b2"), "short_bow", true)
        end

        v49.death = function()
            --[[
              line: 212
              upvalues:
                eliminate (copy, index: 1)
                mvpId (copy, index: 2)
                state (copy, index: 3)
            ]]
            eliminate("p2", mvpId, "musket", true)
            state.SetMockAttr("SpectateMode", "death")
        end

        v49.follow = function()
            --[[
              line: 216
              upvalues:
                state (copy, index: 1)
                v11 (copy, index: 2)
            ]]
            state.SetMockAttr("SpectateMode", "follow")
            state.SetMockAttr("SpectateTargetId", "b1")
            state.SetMockAttr("SpectateTargetName", v11[1])
        end

        v49.roundend = function(a51)
            --[[
              line: 221
              upvalues:
                v23 (ref,  index: 1)
                state (copy, index: 2)
                mvpId (copy, index: 3)
            ]]
            local v52 = a51 or 1
            local team = v23.teams[v52]
            team.score += 1
            v23.phase = "RoundEnd"
            v23.phaseEndsAt = state.Now() + 4
            state.InjectSnapshot(v23)
            state.InjectEvent("RoundEnd", {round = v23.round, winnerTeam = v52, mvpId = mvpId})
        end

        v49.overtime = function()
            --[[
              line: 227
              upvalues:
                v23 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            v23.phase = "Overtime"
            v23.phaseEndsAt = state.Now() + 25
            state.InjectSnapshot(v23)
            v23.ringRadius = 90
            state.InjectEvent("Overtime", {})
        end

        local function line(id, progress, goal, gained, a59)
            --[[
              name: line
              line: 234
            ]]
            return {claimed = false, id = id, progress = progress, goal = goal, gained = gained, done = goal <= progress, justDone = a59 == true}
        end

        local function mockQuests(a61)
            --[[
              name: mockQuests
              line: 237
            ]]
            if a61 == "none" or a61 == false then
                return {spin = false, spins = 0, set = 0, daily = {{id = "d_play", progress = 3, goal = 3, gained = 0, done = true, justDone = false, claimed = false}, {id = "d_elims", progress = 10, goal = 10, gained = 0, done = true, justDone = false, claimed = false}, {id = "d_wins", progress = 2, goal = 2, gained = 0, done = true, justDone = false, claimed = false}}, weekly = {{id = "w_play", progress = 20, goal = 20, gained = 0, done = true, justDone = false, claimed = false}}}
            end

            if a61 == "full" then
                return {
                    spin = true,
                    spins = 1,
                    set = 1,
                    daily = {{id = "d_play", progress = 3, goal = 3, gained = 1, done = true, justDone = true, claimed = false}, {id = "d_elims", progress = 10, goal = 10, gained = 0, done = true, justDone = false, claimed = false}, {id = "d_wins", progress = 2, goal = 2, gained = 1, done = true, justDone = true, claimed = false}},
                    weekly = {
                        {id = "w_play", progress = 14, goal = 20, gained = 1, done = false, justDone = false, claimed = false},
                        {id = "w_elims", progress = 41, goal = 60, gained = 9, done = false, justDone = false, claimed = false},
                        {id = "w_wins", progress = 7, goal = 10, gained = 1, done = false, justDone = false, claimed = false},
                        {id = "w_mvp", progress = 3, goal = 4, gained = 1, done = false, justDone = false, claimed = false},
                        {id = "w_sets", progress = 3, goal = 5, gained = 1, done = false, justDone = false, claimed = false}
                    }
                }
            end

            return {spin = true, spins = 1, set = 1, daily = {{id = "d_play", progress = 3, goal = 3, gained = 0, done = true, justDone = false, claimed = false}, {id = "d_elims", progress = 10, goal = 10, gained = 0, done = true, justDone = false, claimed = false}, {id = "d_wins", progress = 2, goal = 2, gained = 1, done = true, justDone = true, claimed = false}}, weekly = {{id = "w_wins", progress = 6, goal = 10, gained = 1, done = false, justDone = false, claimed = false}}}
        end

        v49.matchend = function(a62, a63)
            --[[
              line: 257
              upvalues:
                v23 (ref,  index: 1)
                v49 (copy, index: 2)
                find (copy, index: 3)
                mvpId (copy, index: 4)
                state (copy, index: 5)
                mockQuests (copy, index: 6)
            ]]
            local state2
            local winnerTeam
            local streak
            local after

            if not v23 then
                v49.intro()
            end

            local won = a62 ~= false
            local botMatch = a62 == "bots"

            if const v70 = find(mvpId) then
                v70.kills = 9
                v70.deaths = 3
                v70.damage = 1240
            end

            if const v71 = find("b1") then
                v71.kills = 4
                v71.damage = 610
            end

            if const v72 = find("p2") then
                v72.kills = 7
                v72.damage = 980
            end

            v23.teams[1].score = won and 2 or 1
            local team = v23.teams[2]

            if won then
                state2 = 1
                state2 = state
            else
                state2 = 2
                state2 = state
            end

            team.score = state2
            v23.phase = "MatchEnd"
            v23.phaseEndsAt = state2.Now() + 10
            state2.InjectSnapshot(v23)
            local injectEvent = state2.InjectEvent
            local v75 = {}

            if won then
                winnerTeam = 1
            else
                winnerTeam = 2
            end

            v75.winnerTeam = winnerTeam
            v75.mvpId = mvpId
            local you = {kills = 9, deaths = 3, assists = 2, damage = 1240, xp = 420, levelBefore = 7, levelAfter = 8, xpBefore = 340, xpAfter = 255, xpToNextBefore = 505, xpToNextAfter = 605}

            if won then
                streak = 3
            else
                streak = 0
            end

            you.streak = streak
            you.won = won
            you.quests = if botMatch then nil else mockQuests(a63)
            local trophies = {before = 0, rankBefore = 1, rankAfter = 1, floor = false}

            if won then
                after = 30
            else
                after = 0
            end

            trophies.after = after
            trophies.delta = won and 30 or 0
            you.trophies = trophies
            you.tribe = {tag = "SURF", renown = 3, mates = 1}
            you.keys = {levelUp = 10, firstWin = 5}
            you.gunReward = {wins = 3, goal = 5, skin = "crossbow_champion", won = true, counted = true, unlocked = false}
            you.season = not botMatch
                and {xp = 235, before = 7900, after = 8135, levelBefore = 7, levelAfter = 8, boosted = false, perLevel = 1150, levels = 40, bonus = 200, bonusN = 3, bonusMax = 6, bonusLeft = 3}
                or false
            you.botMatch = botMatch
            you.lines = {{label = "Match played", xp = 40}, {label = "Victory", xp = 60}, {label = "Eliminations", xp = 120}, {label = "Assists", xp = 5}, {label = "Rounds won", xp = 45}, {label = "MVP", xp = 25}, {label = "Win streak", xp = 24}, {label = "Rookie bonus", xp = 159}}
            v75.you = you
            injectEvent("MatchEnd", v75)
        end

        local count2 = 0

        v49.unqueue = function()
            --[[
              line: 320
              upvalues:
                count2 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            count2 += 1
            state.SetMockAttr("QueueFound", false)
            state.SetMockAttr("QueuedAt", 0)
            state.SetMockAttr("Queued", false)
        end

        v49.found = function()
            --[[
              line: 326
              upvalues:
                state (copy, index: 1)
            ]]
            state.SetMockAttr("QueueFound", true)
        end

        v49.queue = function(a79)
            --[[
              line: 329
              upvalues:
                count2 (ref,  index: 1)
                state (copy, index: 2)
                v49 (copy, index: 3)
            ]]
            count2 += 1
            local v80 = count2
            state.SetMockAttr("QueueFound", false)
            state.SetMockAttr("QueuedAt", state.Now())
            state.SetMockAttr("Queued", true)

            if a79 and 0 < a79 then
                task.delay(
                    a79,
                    function()
                        --[[
                          line: 336
                          upvalues:
                            v80 (copy, index: 1)
                            count2 (ref,  index: 2)
                            state (copy, index: 3)
                            v49 (copy, index: 4)
                        ]]
                        if v80 == count2 and state.Mock then
                            v49.found()
                        end
                    end
                )
            end
        end

        v49.lowhp = function(a81)
            --[[
              line: 343
              upvalues:
                localPlayer (copy, index: 1)
            ]]
            local instance = localPlayer.Character
            instance = instance and instance:FindFirstChildOfClass("Humanoid")

            if instance then
                instance.Health = a81 or 22
            end
        end

        local function stop()
            --[[
              name: stop
              line: 351
              upvalues:
                count (ref,  index: 1)
                state (copy, index: 2)
                a3 (copy, index: 3)
                v23 (ref,  index: 4)
            ]]
            count += 1
            state.Mock = nil
            a3.Fighters.TrustAllUserIds = false
            v23 = nil
            state.ClearMockAttrs()
            state.InjectSnapshot(nil)
            state.Refresh()
            state.FetchMatch()
        end

        local function run(mock)
            --[[
              name: run
              line: 362
              upvalues:
                state (copy, index: 1)
                count (ref,  index: 2)
                a3 (copy, index: 3)
                v23 (ref,  index: 4)
                mockProfile (copy, index: 5)
                localPlayer (copy, index: 6)
                v11 (copy, index: 7)
                v49 (copy, index: 8)
            ]]
            if mock ~= nil and mock ~= "" then
                count += 1
                local v86 = count
                state.Mock = mock
                a3.Fighters.TrustAllUserIds = true
                state.ClearMockAttrs()
                mockProfile()

                if mock == "lobby" then
                    state.SetMockAttr("State", "Lobby")

                    local function board(a88: number)
                        --[[
                          name: board
                          line: 377
                          upvalues:
                            localPlayer (copy, index: 1)
                            v11 (copy, index: 2)
                        ]]
                        local v89 = {}

                        for index = 1, 10 do
                            local v91
                            local v92 = {}

                            if index == 3 then
                                v91 = localPlayer.UserId
                            else
                                v91 = index % 3 == 0 and 1 or -index
                            end

                            v92.userId = v91
                            v92.name = if index == 3 then localPlayer.DisplayName else v11[((index + a88) % #v11) + 1]
                            v92.value = math.floor(900 / index) + a88
                            v89[index] = v92
                        end

                        return v89
                    end

                    state.InjectLeaderboards({Wins = board(0), Kills = board(3), Level = board(5)})

                    return
                end

                if mock == "match" then
                    task.spawn(
                        function()
                            --[[
                              line: 386
                              upvalues:
                                v49 (copy, index: 1)
                                v86 (copy, index: 2)
                                count (ref,  index: 3)
                                v23 (ref,  index: 4)
                            ]]
                            v49.intro()
                            task.wait(4)

                            if v86 ~= count then
                                return
                            end

                            v49.preround()
                            task.wait(3)

                            if v86 ~= count then
                                return
                            end

                            v49.live()
                            task.wait(2)

                            if v86 ~= count then
                                return
                            end

                            v49.mykill("b2")
                            task.wait(2.5)

                            if v86 ~= count then
                                return
                            end

                            v49.feed()
                            task.wait(2)

                            if v86 ~= count then
                                return
                            end

                            v49.mykill("b3")
                            task.wait(3)

                            if v86 ~= count then
                                return
                            end

                            v49.roundend(1)
                            task.wait(4)

                            if v86 ~= count then
                                return
                            end

                            local v93 = v23
                            v93.round += 1
                            v49.preround()
                            task.wait(3)

                            if v86 ~= count then
                                return
                            end

                            v49.live()
                        end
                    )

                    return
                end

                if mock == "matchend" or mock == "matchend_noquests" or mock == "matchend_fullquests" then
                    v49.intro()
                    a3.SetHudHidden("Intro", false)
                    v49.live()
                    v49.matchend(true, ((mock ~= "matchend_noquests"
                        and (mock ~= "matchend_fullquests" and "some" or "full"))
                        or "none"))
                end
            elseif state.Mock then
                count += 1
                state.Mock = nil
                a3.Fighters.TrustAllUserIds = false
                v23 = nil
                state.ClearMockAttrs()
                state.InjectSnapshot(nil)
                state.Refresh()
                state.FetchMatch()
            end
        end

        a3.Debug._mockProfileAction = function(a94, activeLoadout, a96)
            --[[
              line: 439
              upvalues:
                state (copy, index: 1)
            ]]
            local profile = state.Profile
            local substring = nil

            if a94 == "SetLoadout" then
                if type(activeLoadout) == "table" then
                    local ammo
                    local v100
                    local loadout = {items = table.clone((activeLoadout.items or {})), armor = activeLoadout.armor
                        or false}

                    if type(activeLoadout.ammo) ~= "table" then
                        ammo = nil
                    else
                        ammo = table.clone(activeLoadout.ammo)
                    end

                    loadout.ammo = ammo

                    if type(a96) ~= "number" then
                        v100 = profile.activeLoadout or 1
                    else
                        v100 = a96
                    end

                    if type(profile.loadouts) == "table" then
                        profile.loadouts[v100] = loadout
                    end

                    if v100 == (profile.activeLoadout or 1) then
                        profile.loadout = loadout
                    end
                end
            elseif a94 == "SelectLoadout" then
                if type(profile.loadouts) ~= "table"
                    or type(activeLoadout) ~= "number"
                    or not profile.loadouts[activeLoadout]
                then
                    return false, "Bad slot"
                end

                profile.activeLoadout = activeLoadout
                profile.loadout = profile.loadouts[activeLoadout]
            elseif a94 == "RenameLoadout" then
                if type(profile.loadoutNames) ~= "table" or type(activeLoadout) ~= "number" then
                    return false, "Bad slot"
                end

                substring = string.sub(tostring((a96 or "")), 1, 16)
                profile.loadoutNames[activeLoadout] = substring
            end

            task.defer(
                function()
                    --[[
                      line: 467
                      upvalues:
                        state (copy, index: 1)
                        profile (copy, index: 2)
                    ]]
                    state.ProfileChanged:Fire(profile)
                end
            )

            return true, nil, substring
        end

        a3.Debug._mockQueueAction = function(a102)
            --[[
              line: 474
              upvalues:
                v49 (copy, index: 1)
                count2 (ref,  index: 2)
                state (copy, index: 3)
                count (ref,  index: 4)
                a3 (copy, index: 5)
                mockProfile (copy, index: 6)
                v23 (ref,  index: 7)
                run (copy, index: 8)
            ]]
            if a102 == "Queue" or a102 == "PlayAgain" then
                v49.queue(2.5)
                local v103 = count2

                task.delay(
                    3.7,
                    function()
                        --[[
                          line: 478
                          upvalues:
                            v103 (copy, index: 1)
                            count2 (ref,  index: 2)
                            state (copy, index: 3)
                            v49 (copy, index: 4)
                            count (ref,  index: 5)
                            a3 (copy, index: 6)
                            mockProfile (copy, index: 7)
                            v23 (ref,  index: 8)
                        ]]
                        if v103 == count2 and state.Mock and state.Get("QueueFound") == true then
                            v49.unqueue()
                            count += 1
                            local v104 = count
                            state.Mock = "match"
                            a3.Fighters.TrustAllUserIds = true
                            state.ClearMockAttrs()
                            mockProfile()

                            task.spawn(
                                function()
                                    --[[
                                      line: 386
                                      upvalues:
                                        v49 (copy, index: 1)
                                        v104 (copy, index: 2)
                                        count (ref,  index: 3)
                                        v23 (ref,  index: 4)
                                    ]]
                                    v49.intro()
                                    task.wait(4)

                                    if v104 ~= count then
                                        return
                                    end

                                    v49.preround()
                                    task.wait(3)

                                    if v104 ~= count then
                                        return
                                    end

                                    v49.live()
                                    task.wait(2)

                                    if v104 ~= count then
                                        return
                                    end

                                    v49.mykill("b2")
                                    task.wait(2.5)

                                    if v104 ~= count then
                                        return
                                    end

                                    v49.feed()
                                    task.wait(2)

                                    if v104 ~= count then
                                        return
                                    end

                                    v49.mykill("b3")
                                    task.wait(3)

                                    if v104 ~= count then
                                        return
                                    end

                                    v49.roundend(1)
                                    task.wait(4)

                                    if v104 ~= count then
                                        return
                                    end

                                    local v105 = v23
                                    v105.round += 1
                                    v49.preround()
                                    task.wait(3)

                                    if v104 ~= count then
                                        return
                                    end

                                    v49.live()
                                end
                            )
                        end
                    end
                )
            elseif a102 == "Cancel" then
                v49.unqueue()
            elseif a102 == "LeaveMatch" then
                run("lobby")
            end

            return true, nil
        end

        a3.Debug.mock = function(mock)
            --[[
              line: 492
              upvalues:
                run (copy, index: 1)
                state (copy, index: 2)
            ]]
            run(mock)
            return state.Mock or "off"
        end

        a3.Debug.mockStep = function(key, ...)
            --[[
              line: 496
              upvalues:
                v49 (copy, index: 1)
                state (copy, index: 2)
                a3 (copy, index: 3)
                mockProfile (copy, index: 4)
                count (ref,  index: 5)
            ]]
            local v108 = v49[key]
            if not v108 then
                return "unknown step " .. tostring(key)
            end

            if not state.Mock then
                state.Mock = "match"
                a3.Fighters.TrustAllUserIds = true
                mockProfile()
            end

            count += 1
            v108(...)

            return true
        end

        local function fromAttr()
            --[[
              name: fromAttr
              line: 511
              upvalues:
                workspace (copy, index: 1)
                run (copy, index: 2)
            ]]
            local uiMock
            local uiMock2 = workspace:GetAttribute("UIMock")

            if type(uiMock2) ~= "string" then
                uiMock = nil
            else
                uiMock = uiMock2
            end

            run(uiMock)
        end

        workspace:GetAttributeChangedSignal("UIMock"):Connect(fromAttr)

        if workspace:GetAttribute("UIMock") then
            task.delay(1, fromAttr)
        end
    end)
}