local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local Sounds = require(shared:WaitForChild("Sounds"))
local Layers = require(script.Parent:WaitForChild("Layers"))
local Emitters = require(script.Parent:WaitForChild("Emitters"))
local HeartRule = require(script.Parent:WaitForChild("HeartRule"))
local v10 = {}
local localPlayer = players.LocalPlayer
local v12 = nil
local v13 = {inMatch = false, arena = nil, map = nil, phase = "", theme = "Lobby", music = nil, final = false}

local function myId()
    --[[
      name: myId
      line: 49
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    return "p" .. localPlayer.UserId
end

local function myTeam()
    --[[
      name: myTeam
      line: 53
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local team = localPlayer:GetAttribute("Team")

    if type(team) ~= "number" then
        return 0
    end

    return team
end

local function findArena()
    --[[
      name: findArena
      line: 58
      upvalues:
        localPlayer (copy, index: 1)
        workspace (copy, index: 2)
    ]]
    local v18 = localPlayer:GetAttribute("MatchId")

    if type(v18) ~= "string" or v18 == "" then
        return nil
    end

    local arenas = workspace:FindFirstChild("Arenas")

    return arenas and arenas:FindFirstChild(v18)
end

local function themeFor(child: Instance?, map: Instance?)
    --[[
      name: themeFor
      line: 67
      upvalues:
        Sounds (copy, index: 1)
    ]]
    local ambience = map and map:GetAttribute("Ambience")

    if type(ambience) == "string" and Sounds.THEMES[ambience] then
        return ambience
    end

    local mapId = child:GetAttribute("MapId")

    if type(mapId) == "string" and Sounds.MAP_THEMES[mapId] then
        return Sounds.MAP_THEMES[mapId]
    end

    local mapName = child:GetAttribute("MapName")
    local lowercaseText = string.lower(tostring((mapId or "")) .. " " .. tostring((mapName or "")))

    for _, themeKeyword in Sounds.THEME_KEYWORDS do
        if string.find(lowercaseText, themeKeyword[1], 1, true) then
            return themeKeyword[2]
        end
    end

    return "Default"
end

local function musicFor(themeKey, a31)
    --[[
      name: musicFor
      line: 87
      upvalues:
        v12 (ref,  index: 1)
        Sounds (copy, index: 2)
    ]]
    local music = a31 and a31:GetAttribute("Music")

    if type(music) == "string" and music ~= "" and v12.Has(music) then
        return music
    end

    local theme = Sounds.THEMES[themeKey]

    return theme and theme.music
end

local v34 = 0
local v35 = {}
local random = Random.new()

local function nextLobbyIndex()
    --[[
      name: nextLobbyIndex
      line: 104
      upvalues:
        v35 (copy, index: 1)
        Sounds (copy, index: 2)
        random (copy, index: 3)
        v34 (ref,  index: 4)
    ]]
    if #v35 == 0 then
        for index = 1, #Sounds.LOBBY_PLAYLIST do
            v35[index] = index
        end

        for index = #v35, 2, -1 do
            local v40 = random:NextInteger(1, index)
            v35[index], v35[v40] = v35[v40], v35[index]
        end

        if 1 < #v35 and v35[#v35] == v34 then
            v35[#v35], v35[1] = v35[1], v35[#v35]
        end
    end

    return (table.remove(v35))
end

local v41 = nil
local timestamp = 0
local v43 = false

local function trailerOn()
    --[[
      name: trailerOn
      line: 127
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    return localPlayer:GetAttribute("Trailer") == true
end

local function nextLobbyTrack()
    --[[
      name: nextLobbyTrack
      line: 131
      upvalues:
        v34 (ref,  index: 1)
        nextLobbyIndex (copy, index: 2)
        Sounds (copy, index: 3)
        Layers (copy, index: 4)
        v41 (ref,  index: 5)
        timestamp (ref,  index: 6)
    ]]
    v34 = nextLobbyIndex()
    local v46 = Sounds.LOBBY_PLAYLIST[v34]
    local v47 = "Music/Lobby" .. v34

    if const v48 = Layers.Get(v47, v46, 0.5) then
        v48.sound.Looped = false
        Layers.Restart(v47, 1)
        v41 = v47
        timestamp = os.clock()
    end
end

local v49 = {Loading = 0.5, Intro = 0.55, PreRound = 0.7, Live = 1, Overtime = 0, RoundEnd = 0.6, MatchEnd = 0}
local v50 = {PreRound = 0.8, Live = 1}

local function updateMusic()
    --[[
      name: updateMusic
      line: 148
      upvalues:
        v13 (copy, index: 1)
        v41 (ref,  index: 2)
        Layers (copy, index: 3)
        localPlayer (copy, index: 4)
        v43 (ref,  index: 5)
        timestamp (ref,  index: 6)
        nextLobbyTrack (copy, index: 7)
        v49 (copy, index: 8)
        v50 (copy, index: 9)
        v12 (ref,  index: 10)
    ]]
    if not v13.inMatch then
        local v52 = v41 and Layers.Find(v41)

        if localPlayer:GetAttribute("Trailer") == true then
            if v52 then
                Layers.SetTarget(v52.key, 0, 6)
            end

            Layers.FadeAll("Music/", {[v41 or ""] = true})
            v43 = v52 ~= nil

            return
        end

        if v43 then
            v43 = false

            if v52 and not v52.ended then
                Layers.SetTarget(v52.key, 1, 0.5)
                return
            end
        end

        if v52 and not v52.ended and 8 < os.clock() - timestamp and v52.sound.TimeLength <= 0 then
            v52.ended = true
        end

        if not v52 or v52.ended then
            nextLobbyTrack()
        elseif v52.target == 0 then
            Layers.Restart(v52.key, 1)
        end

        Layers.FadeAll("Music/", {[v41 or ""] = true})

        if v41 then
            Layers.SetTarget(v41, 1, 0.5)
        end

        return
    end

    Layers.FadeAll("Music/Lobby")
    local v53 = v49[v13.phase] or 0.8
    local v54 = if v13.final and localPlayer:GetAttribute("ReplayPlaying") ~= true then v50[v13.phase] else nil

    if v54 and not v12.Has("Music/Final_Round") then
        v54 = nil
    end

    if v13.music then
        if const v55 = Layers.Get("Music/Match", v13.music, 0.6) then
            v55.sound.Looped = true
            local setTarget = Layers.SetTarget
            local v57 = v54 and 0 or v53
            setTarget("Music/Match", v57, ((v13.phase ~= "Overtime" and (v54 and 1 or 0.6)) or 1.5))
        end
    end

    if const v58 = if v54 then Layers.Get("Music/Final", "Music/Final_Round", 0.9) else Layers.Find("Music/Final") then
        v58.sound.Looped = true

        if v54 then
            if v58.target == 0 then
                Layers.Restart("Music/Final", v54)
            end

            Layers.SetTarget("Music/Final", v54, 0.9)
        else
            local setTarget = Layers.SetTarget
            local v60 = v13.phase ~= "Overtime" and 0.6 or 1.5
            setTarget("Music/Final", 0, v60)
        end
    end

    if const v61 = Layers.Get("Music/Overtime", "Music/Overtime", 2) then
        v61.sound.Looped = false

        if v13.phase ~= "Overtime" then
            Layers.SetTarget("Music/Overtime", 0, 0.8)
        elseif v61.target == 0 then
            Layers.Restart("Music/Overtime", 1)
        end
    end
end

local v62 = 0

local function ringLevel()
    --[[
      name: ringLevel
      line: 227
      upvalues:
        v13 (copy, index: 1)
        localPlayer (copy, index: 2)
        workspace (copy, index: 3)
    ]]
    local arena = v13.arena

    if not arena or v13.phase ~= "Overtime" or localPlayer:GetAttribute("ReplayPlaying") == true then
        return 0
    end

    local ringRadius = arena:GetAttribute("RingRadius")
    local ringCenterX = arena:GetAttribute("RingCenterX")
    local ringCenterZ = arena:GetAttribute("RingCenterZ")
    local camera = workspace.CurrentCamera

    if type(ringRadius) ~= "number"
        or ringRadius <= 0
        or type(ringCenterX) ~= "number"
        or type(ringCenterZ) ~= "number"
        or not camera
    then
        return 0.35
    end

    local position = camera.Focus.Position
    local magnitude = Vector2.new(position.X - ringCenterX, position.Z - ringCenterZ).Magnitude

    if ringRadius <= magnitude then
        return 1
    end

    return (math.clamp(1 - ((ringRadius - magnitude) / 45), 0.25, 1))
end

local function updateAmbience()
    --[[
      name: updateAmbience
      line: 247
      upvalues:
        Sounds (copy, index: 1)
        v13 (copy, index: 2)
        localPlayer (copy, index: 3)
        v12 (ref,  index: 4)
        Layers (copy, index: 5)
        ringLevel (copy, index: 6)
        v62 (ref,  index: 7)
        workspace (copy, index: 8)
    ]]
    local v72 = Sounds.THEMES[v13.theme] or Sounds.THEMES.Default
    local v73 = {}
    local trailer = not v13.inMatch and localPlayer:GetAttribute("Trailer") == true
    local v75 = v13.phase ~= "MatchEnd" and (trailer and 0 or 1) or 0.6

    if trailer and v12 then
        v12.Duck("Ambient", 0, 0.6)
    end

    for _, bed in v72.beds do
        local v78 = "Amb/" .. bed[1]

        if const v79 = Layers.Get(v78, bed[1], 0.5) then
            v79.sound.Looped = true
            Layers.SetTarget(v78, bed[2] * v75, 0.5)
            v73[v78] = true
        end
    end

    local v80 = ringLevel()

    if 0 < v80 then
        if const v81 = Layers.Get("Amb/Ring", "Match/Ring_Fire_Loop", 1.5) then
            v81.sound.Looped = true
            Layers.SetTarget("Amb/Ring", v80, 1.5)
            v73["Amb/Ring"] = true
        end
    end

    Layers.FadeAll("Amb/", v73)
    local timestamp = os.clock()

    if v62 <= timestamp then
        local v83 = v72.every or {8, 16}
        v62 = timestamp + v83[1] + (math.random() * (v83[2] - v83[1]))
        local sweeteners = v72.sweeteners
        local camera = workspace.CurrentCamera

        if sweeteners and 0 < #sweeteners and camera and v13.phase ~= "MatchEnd" then
            local v86 = math.random() * math.pi * 2
            local v87 = 25 + math.random() * 35
            local vector3 = camera.Focus.Position + Vector3.new(math.cos(v86) * v87, 6 + (math.random() * 14), math.sin(v86) * v87)
            v12.Play(sweeteners[math.random(1, #sweeteners)], vector3)
        end
    end
end

local v89 = 0
local timestamp2 = 0
local count = 0

local function inGunGame()
    --[[
      name: inGunGame
      line: 301
      upvalues:
        v13 (copy, index: 1)
    ]]
    local arena = v13.arena
    return arena ~= nil and arena:GetAttribute("Mode") == "gungame"
end

local function duckForBanner(a95)
    --[[
      name: duckForBanner
      line: 306
      upvalues:
        v12 (ref, index: 1)
    ]]
    v12.Duck("Music", 0.35, a95)
    v12.Duck("Ambient", 0.6, a95)
end

local function onPhase(phase, phase2)
    --[[
      name: onPhase
      line: 311
      upvalues:
        count (ref,  index: 1)
        v13 (copy, index: 2)
        v12 (ref,  index: 3)
        v89 (ref,  index: 4)
        workspace (copy, index: 5)
    ]]
    count += 1
    local v99 = count
    local arena = v13.arena

    if phase == "Intro" then
        v12.Play("Match/Intro")
        v12.Duck("Music", 0.35, 3)
        v12.Duck("Ambient", 0.6, 3)

        return
    end

    if phase ~= "PreRound" then
        if phase == "Live" and phase2 == "PreRound" then
            v12.Play("Match/Fight")
            v12.Duck("Music", 0.35, 2.5)
            v12.Duck("Ambient", 0.6, 2.5)

            return
        end

        if phase == "Overtime" then
            v12.Play("Match/Overtime_Warning")
            v12.Duck("Music", 0.35, 3)
            v12.Duck("Ambient", 0.6, 3)
        end
    else
        v89 = 0
        v12.Play("Match/Spawn")
        local phaseEndsAt = arena and arena:GetAttribute("PhaseEndsAt")

        if type(phaseEndsAt) == "number" then
            local serverTimeNow = workspace:GetServerTimeNow()

            for index = 3, 1, -1 do
                local v104 = phaseEndsAt - index

                if serverTimeNow - 0.1 < v104 then
                    task.delay(
                        math.max(0, v104 - serverTimeNow),
                        function()
                            --[[
                              line: 327
                              upvalues:
                                count (ref,  index: 1)
                                v99 (copy, index: 2)
                                v12 (ref,  index: 3)
                                index (copy, index: 4)
                            ]]
                            if count == v99 then
                                v12.Play("Match/Countdown_" .. index)
                            end
                        end
                    )
                end
            end
        end
    end
end

local function onMatchEvent(a106, a107)
    --[[
      name: onMatchEvent
      line: 344
      upvalues:
        localPlayer (copy, index: 1)
        v12 (ref,  index: 2)
        v13 (copy, index: 3)
        timestamp2 (ref,  index: 4)
        v89 (ref,  index: 5)
    ]]
    if type(a107) ~= "table" then
        return
    end

    if a106 ~= "Elimination" then
        local play, winnerTeam, team, winnerTeam2, team2
        local team3
        local v114
        local team4
        local v116, v117, v118, v119 = false, false, false, false

        if a106 == "RoundEnd" then
            winnerTeam2 = a107.winnerTeam
            team2 = localPlayer:GetAttribute("Team")

            if type(team2) ~= "number" then
                team4 = 0
            else
                team4 = team2
            end

            v116 = true
        elseif a106 == "MatchEnd" then
            if type(a107.you) ~= "table" then
                v117 = true
            else
                v114 = true

                if a107.you.won == true then
                    v119 = true
                else
                    v117 = true
                end
            end
        end

        if v116 then
            if winnerTeam2 ~= 0 then
                if winnerTeam2 ~= team4 then
                    v12.Play("Match/Round_Lose")
                else
                    v12.Play("Match/Round_Win")
                end
            else
                v12.Play("Match/Round_Draw")
            end

            v12.Duck("Music", 0.35, 4)
            v12.Duck("Ambient", 0.6, 4)

            return
        end

        if v117 then
            v114 = false

            if a107.winnerTeam == nil then
                v119 = true
            else
                winnerTeam = a107.winnerTeam
                team = localPlayer:GetAttribute("Team")

                if type(team) ~= "number" then
                    team3 = 0
                else
                    team3 = team
                end

                v118 = true
            end
        end

        if v118 then
            v114 = winnerTeam == team3
            v119 = true
        end

        if v119 then
            local v120
            play = v12.Play

            if v114 then
                v120 = "Match/Victory"
            else
                v120 = "Match/Defeat"
            end

            play(v120)
            v12.Duck("Ambient", 0.5, 6)
        end
    else
        local team
        local v122 = "p" .. localPlayer.UserId
        local team5 = localPlayer:GetAttribute("Team")

        if type(team5) ~= "number" then
            team = 0
        else
            team = team5
        end

        if a107.victimId == v122 then
            v12.Play("Death")
            v12.Duck("Music", 0.35, 3)
            v12.Duck("Ambient", 0.6, 3)

            return
        end

        if a107.killerId ~= v122 then
            if team ~= 0 and a107.victimTeam == team then
                v12.Play("Teammate_Down")
                return
            end

            if team ~= 0 and a107.killerTeam == team then
                v12.Play("Kill_Ally")
            end
        else
            local arena = v13.arena
            local v125 = arena ~= nil and arena:GetAttribute("Mode") == "gungame"

            if v125 and 4 < os.clock() - timestamp2 then
                v89 = 0
            end

            timestamp2 = os.clock()
            v89 += 1
            v12.Play("Match/Elimination")

            if v89 == 2 then
                task.delay(0.35, v12.Play, "Kill_Double")
                return
            end

            if 3 <= v89 then
                task.delay(0.35, v12.Play, "Kill_Triple")
            end
        end
    end
end

local v126 = nil
local v127 = nil
local v128 = "init"
local teleporting = false
local character = nil

local function heartSnapshot()
    --[[
      name: heartSnapshot
      line: 400
      upvalues:
        localPlayer (copy, index: 1)
        v13 (copy, index: 2)
        character (ref,  index: 3)
        workspace (copy, index: 4)
        teleporting (ref,  index: 5)
    ]]
    local state = localPlayer:GetAttribute("State")
    local arena = v13.arena
    local phase = nil

    if state == "Match" and arena and arena.Parent then
        local matchId = localPlayer:GetAttribute("MatchId")

        if matchId == arena.Name then
            phase = arena:GetAttribute("Phase")
        end
    end

    local spectateMode = localPlayer:GetAttribute("SpectateMode")
    local character2 = localPlayer.Character
    local character3 = character2 ~= nil and character2 ~= character and character2:IsDescendantOf(workspace)
    local humanoid2 = if character3 and character2 then character2:FindFirstChildOfClass("Humanoid") else nil
    local humanoid = humanoid2 ~= nil and humanoid2:GetState() ~= Enum.HumanoidStateType.Dead
    local v141 = {state = state, phase = phase}
    local replayPlaying = localPlayer:GetAttribute("ReplayPlaying") == true
    v141.replay = replayPlaying
    local spectating = localPlayer:GetAttribute("Spectating") ~= nil
        or type(spectateMode) == "string" and spectateMode ~= "none"
    v141.spectating = spectating
    v141.teleporting = teleporting
    v141.alive = localPlayer:GetAttribute("Alive")
    v141.character = character3
    v141.humanoid = humanoid
    v141.health = not humanoid2 and 0 or humanoid2.Health
    v141.maxHealth = not humanoid2 and 0 or humanoid2.MaxHealth

    return v141
end

local function stopHeart(a145)
    --[[
      name: stopHeart
      line: 426
      upvalues:
        v126 (ref, index: 1)
        v127 (ref, index: 2)
    ]]
    if v126 then
        v126(a145)
    end

    v126 = nil
    v127 = nil
end

local function updateHeart()
    --[[
      name: updateHeart
      line: 434
      upvalues:
        HeartRule (copy, index: 1)
        heartSnapshot (copy, index: 2)
        v128 (ref,  index: 3)
        v127 (ref,  index: 4)
        v126 (ref,  index: 5)
        v12 (ref,  index: 6)
    ]]
    local v147, playbackSpeed, v149 = HeartRule.Eval((heartSnapshot()))
    v128 = v149

    if v127 and not v127.Parent then
        v126 = nil
        v127 = nil
    end

    if v147 then
        if not v126 then
            v126, v127 = v12.Loop("LowHealth_Heartbeat", nil, {fadeIn = 0.4})
        end

        local v150 = v127

        if v150 and 0.001 < math.abs(v150.PlaybackSpeed - playbackSpeed) then
            v150.PlaybackSpeed = playbackSpeed
        end
    elseif v126 then
        local v151 = HeartRule.FadeFor(v149)

        if v126 then
            v126(v151)
        end

        v126 = nil
        v127 = nil
    end
end

local phase = ""
local map = nil
local count2 = 0

local function refreshContext()
    --[[
      name: refreshContext
      line: 461
      upvalues:
        localPlayer (copy, index: 1)
        workspace (copy, index: 2)
        v13 (copy, index: 3)
        themeFor (copy, index: 4)
        v12 (ref,  index: 5)
        Sounds (copy, index: 6)
        map (ref,  index: 7)
        Emitters (copy, index: 8)
        phase (ref,  index: 9)
        onPhase (copy, index: 10)
    ]]
    local instance

    if localPlayer:GetAttribute("State") ~= "Match" then
        instance = nil
    else
        local v157 = localPlayer:GetAttribute("MatchId")

        if type(v157) ~= "string" or v157 == "" then
            instance = nil
        else
            local arenas = workspace:FindFirstChild("Arenas")
            instance = arenas and arenas:FindFirstChild(v157)
        end
    end

    v13.inMatch = instance ~= nil
    v13.arena = instance

    if instance then
        local phase2
        local music
        local map2 = instance:FindFirstChild("Map")
        v13.map = map2
        local phase3 = instance:GetAttribute("Phase")

        if type(phase3) ~= "string" then
            phase2 = ""
        else
            phase2 = phase3
        end

        v13.phase = phase2
        v13.theme = themeFor(instance, map2)
        local theme = v13.theme
        local music2 = map2 and map2:GetAttribute("Music")

        if type(music2) == "string" and music2 ~= "" and v12.Has(music2) then
            music = music2
        else
            local theme2 = Sounds.THEMES[theme]
            music = theme2 and theme2.music
        end

        v13.music = music
        local finalRound = localPlayer:GetAttribute("FinalRound") == true
        v13.final = finalRound

        if map2 ~= map then
            if map then
                Emitters.Unwatch(map)
            end

            map = map2

            if map2 then
                Emitters.Watch(map2)
            end
        end
    else
        v13.map = nil
        v13.phase = ""
        v13.theme = "Lobby"
        v13.music = nil
        v13.final = false

        if map then
            Emitters.Unwatch(map)
            map = nil
        end
    end

    if v13.phase ~= phase then
        local phase4 = phase
        phase = v13.phase

        if v13.inMatch then
            onPhase(v13.phase, phase4)
        end
    end
end

function v10.State()
    --[[
      name: State
      line: 503
      upvalues:
        v13 (copy, index: 1)
        Emitters (copy, index: 2)
        count2 (ref,  index: 3)
        v126 (ref,  index: 4)
        v128 (ref,  index: 5)
        Layers (copy, index: 6)
    ]]
    local v168
    local parts = {}
    local formattedText = string.format("inMatch=%s phase=%s theme=%s music=%s final=%s", tostring(v13.inMatch), v13.phase, v13.theme, tostring(v13.music), (tostring(v13.final)))
    local v171 = "emitters=" .. Emitters.Count() .. " ticks=" .. count2
    local v172 = v126 ~= nil
    local text = tostring(v172)

    if v128 == "" then
        v168 = ""
    else
        v168 = " (off: " .. v128 .. ")"
    end

    parts[1], parts[2], parts[3] = formattedText, v171, "heart=" .. text .. v168

    for _, v175 in Layers.Debug() do
        table.insert(parts, v175)
    end

    return table.concat(parts, "\n")
end

function v10.NowPlaying()
    --[[
      name: NowPlaying
      line: 517
      upvalues:
        Layers (copy, index: 1)
        Sounds (copy, index: 2)
    ]]
    local v176 = {}

    for _, v178 in Layers.Audible("Music/") do
        local v179 = Sounds.Get(v178.name)
        local v180 = {name = v178.name, src = v179 and v179.src}
        local number = v179 and tonumber(v179.id)
        v180.id = number
        v180.at = v178.sound.TimePosition
        v180.length = v178.sound.TimeLength
        table.insert(v176, v180)
    end

    return v176
end

function v10.Start(a182)
    --[[
      name: Start
      line: 526
      upvalues:
        v12 (ref,  index: 1)
        Layers (copy, index: 2)
        Emitters (copy, index: 3)
        workspace (copy, index: 4)
        replicatedStorage (copy, index: 5)
        onMatchEvent (copy, index: 6)
        localPlayer (copy, index: 7)
        teleporting (ref,  index: 8)
        HeartRule (copy, index: 9)
        v126 (ref,  index: 10)
        v127 (ref,  index: 11)
        character (ref,  index: 12)
        runService (copy, index: 13)
        updateHeart (copy, index: 14)
        v13 (copy, index: 15)
        phase (ref,  index: 16)
        refreshContext (copy, index: 17)
        count2 (ref,  index: 18)
        updateMusic (copy, index: 19)
        updateAmbience (copy, index: 20)
    ]]
    v12 = a182
    Layers.Init(a182)
    Emitters.Init(a182)

    workspace.ChildAdded:Connect(
        function(child: Instance)
            --[[
              name: maybeLobby
              line: 532
              upvalues:
                Emitters (copy, index: 1)
            ]]
            if child.Name == "Lobby" then
                Emitters.Watch(child)
            end
        end
    )

    local lobby = workspace:FindFirstChild("Lobby")

    if lobby and lobby.Name == "Lobby" then
        Emitters.Watch(lobby)
    end

    task.spawn(
        function()
            --[[
              line: 544
              upvalues:
                replicatedStorage (copy, index: 1)
                onMatchEvent (copy, index: 2)
            ]]
            local remotes = replicatedStorage:WaitForChild("Remotes", 60)
            local matchEvent = remotes and remotes:WaitForChild("MatchEvent", 60)

            if matchEvent and matchEvent:IsA("RemoteEvent") then
                matchEvent.OnClientEvent:Connect(
                    function(a187, a188)
                        --[[
                          line: 548
                          upvalues:
                            onMatchEvent (copy, index: 1)
                        ]]
                        local success, result = pcall(onMatchEvent, a187, a188)
                        if not success then
                            warn("[Audio] MatchEvent cue failed:", result)
                        end
                    end
                )
            end
        end
    )

    localPlayer.OnTeleport:Connect(
        function(teleportState: Enum.TeleportState)
            --[[
              line: 558
              upvalues:
                teleporting (ref,  index: 1)
                HeartRule (copy, index: 2)
                v126 (ref,  index: 3)
                v127 (ref,  index: 4)
            ]]
            teleporting = teleportState ~= Enum.TeleportState.Failed

            if teleporting then
                local fadeCut = HeartRule.FADE_CUT

                if v126 then
                    v126(fadeCut)
                end

                v126 = nil
                v127 = nil
            end
        end
    )

    localPlayer.CharacterRemoving:Connect(
        function(character2: Model)
            --[[
              line: 564
              upvalues:
                character (ref,  index: 1)
                HeartRule (copy, index: 2)
                v126 (ref,  index: 3)
                v127 (ref,  index: 4)
            ]]
            character = character2
            local fadeCut = HeartRule.FADE_CUT

            if v126 then
                v126(fadeCut)
            end

            v126 = nil
            v127 = nil
        end
    )

    local v195 = false

    runService.Heartbeat:Connect(
        function()
            --[[
              line: 571
              upvalues:
                updateHeart (copy, index: 1)
                v195 (ref,  index: 2)
                HeartRule (copy, index: 3)
                v126 (ref,  index: 4)
                v127 (ref,  index: 5)
                v13 (copy, index: 6)
                phase (ref,  index: 7)
                refreshContext (copy, index: 8)
            ]]
            local success, result = pcall(updateHeart)

            if not success and not v195 then
                v195 = true
                warn("[Audio] heartbeat guard failed:", result)
                local fadeCut = HeartRule.FADE_CUT

                if v126 then
                    v126(fadeCut)
                end

                v126 = nil
                v127 = nil
            end

            if const arena = v13.arena then
                local phase2 = arena:GetAttribute("Phase")

                if type(phase2) == "string" and phase2 ~= phase then
                    refreshContext()
                end
            end
        end
    )

    task.spawn(
        function()
            --[[
              line: 586
              upvalues:
                count2 (ref,  index: 1)
                refreshContext (copy, index: 2)
                updateMusic (copy, index: 3)
                updateAmbience (copy, index: 4)
                Emitters (copy, index: 5)
            ]]
            while true do
                count2 += 1

                local success, result = pcall(
                    function()
                        --[[
                          line: 589
                          upvalues:
                            refreshContext (copy, index: 1)
                            updateMusic (copy, index: 2)
                            updateAmbience (copy, index: 3)
                            Emitters (copy, index: 4)
                        ]]
                        refreshContext()
                        updateMusic()
                        updateAmbience()
                        Emitters.Update()
                    end
                )

                if not success then
                    warn("[Audio] director update failed:", result)
                end

                task.wait(0.25)
            end
        end
    )
end

return v10