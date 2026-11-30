local replicatedStorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local runService = game:GetService("RunService")
local shared = replicatedStorage:WaitForChild("Shared")
local Signal = require(shared:WaitForChild("Signal"))
local Skins = require(shared:WaitForChild("Skins"))
local Weapons = require(shared:WaitForChild("Weapons"))

return {
    Init = (function(a8)
        --[[
          name: Init
          line: 45
          upvalues:
            Skins (copy, index: 1)
            Signal (copy, index: 2)
            workspace (copy, index: 3)
            Weapons (copy, index: 4)
            replicatedStorage (copy, index: 5)
            runService (copy, index: 6)
        ]]
        local state = a8.State
        local remotes = a8.Remotes
        local skins = {Data = Skins, Changed = Signal.new(), KeysEarned = Signal.new(), RankNewChanged = Signal.new()}
        local v12 = nil
        a8.Skins = skins

        local function cos()
            --[[
              name: cos
              line: 56
              upvalues:
                state (copy, index: 1)
            ]]
            local profile = state.Profile
            local cosmetics = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics) ~= "table" then
                return nil
            end

            return cosmetics
        end

        function skins.HasData()
            --[[
              name: HasData
              line: 62
              upvalues:
                state (copy, index: 1)
            ]]
            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            return cosmetics ~= nil
        end

        function skins.Keys()
            --[[
              name: Keys
              line: 66
              upvalues:
                state (copy, index: 1)
            ]]
            local v19 = state.Get("Keys")

            if type(v19) == "number" then
                return (math.max(0, (math.floor(v19))))
            end

            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if cosmetics then
                return (math.max(0, (math.floor((tonumber(cosmetics.keys) or 0)))))
            end

            return 0
        end

        local v23 = nil

        function skins.ShownKeys()
            --[[
              name: ShownKeys
              line: 75
              upvalues:
                v23 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            return v23 or skins.Keys()
        end

        function skins.HoldKeys(a24)
            --[[
              name: HoldKeys
              line: 78
              upvalues:
                v23 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            v23 = a24
            skins.Changed:Fire()
        end

        local v25 = {}

        function skins.Owns(skinKey)
            --[[
              name: Owns
              line: 85
              upvalues:
                state (copy, index: 1)
            ]]
            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            return cosmetics ~= nil
                and type(skinKey) == "string"
                and type(cosmetics.skins) == "table"
                and cosmetics.skins[skinKey] == true
        end

        function skins.Equipped(key)
            --[[
              name: Equipped
              line: 89
              upvalues:
                v25 (copy, index: 1)
                state (copy, index: 2)
                skins (copy, index: 3)
            ]]
            local v31 = v25[key]
            if v31 ~= nil then
                if type(v31) ~= "string" then
                    return nil
                end

                return v31
            end

            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local v35 = cosmetics and type(cosmetics.equipped) == "table" and cosmetics.equipped[key] or nil

            if type(v35) == "string" and skins.Owns(v35) then
                return v35
            end

            return nil
        end

        function skins.Listed(a36)
            --[[
              name: Listed
              line: 100
              upvalues:
                Skins (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v37 = {}

            for _, v39 in Skins.ForWeapon(a36) do
                if Skins.Obtainable(v39) or skins.Owns(v39.id) then
                    table.insert(v37, v39)
                end
            end

            return v37
        end

        function skins.RankNew()
            --[[
              name: RankNew
              line: 110
              upvalues:
                v12 (ref,  index: 1)
                state (copy, index: 2)
                Skins (copy, index: 3)
            ]]
            local v40 = v12
            if v40 == nil then
                local cosmetics
                local profile = state.Profile
                local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

                if type(cosmetics2) ~= "table" then
                    cosmetics = nil
                else
                    cosmetics = cosmetics2
                end

                if not cosmetics or type(cosmetics.rankNew) ~= "table" then
                    v40 = {}
                else
                    v40 = cosmetics.rankNew
                end
            end

            local v44 = {}

            for _, v46 in v40 do
                if Skins.Get(v46) then
                    table.insert(v44, v46)
                end
            end

            return v44
        end

        function skins.GunWins()
            --[[
              name: GunWins
              line: 125
              upvalues:
                state (copy, index: 1)
            ]]
            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if cosmetics then
                return (math.max(0, (math.floor((tonumber(cosmetics.gungameWins) or 0)))))
            end

            return 0
        end

        function skins.ChallengeValue(challengeKey)
            --[[
              name: ChallengeValue
              line: 130
              upvalues:
                Skins (copy, index: 1)
                state (copy, index: 2)
                skins (copy, index: 3)
            ]]
            local cosmetics
            local v52
            local v53 = Skins.Challenge(challengeKey)
            if not v53 then
                return 0
            end

            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if v53.kind ~= "gungame" then
                if not cosmetics or type(cosmetics.challenges) ~= "table" then
                    v52 = 0
                else
                    v52 = tonumber(cosmetics.challenges[challengeKey])
                    v52 = v52 or 0
                end
            else
                v52 = skins.GunWins()
            end

            return (math.clamp(math.floor((v52 or 0)), 0, v53.goal))
        end

        function skins.ChallengeDone(a56)
            --[[
              name: ChallengeDone
              line: 140
              upvalues:
                Skins (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v57 = Skins.Challenge(a56)
            return v57 ~= nil and skins.Owns(v57.skin)
        end

        function skins.ChallengeStreak()
            --[[
              name: ChallengeStreak
              line: 145
              upvalues:
                state (copy, index: 1)
            ]]
            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if cosmetics then
                return (math.max(0, (math.floor((tonumber(cosmetics.challengeStreak) or 0)))))
            end

            return 0
        end

        function skins.OwnedCount(a61)
            --[[
              name: OwnedCount
              line: 149
              upvalues:
                Skins (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v62
            local count = 0
            local count2 = 0
            local v65 = {}

            if const v66 = a61 and Skins.Crate(a61) then
                v62 = v66.skins
            else
                for v67, skin in Skins.SKINS do
                    if Skins.Obtainable(skin) or skins.Owns(v67) then
                        table.insert(v65, v67)
                    end
                end

                v62 = v65
            end

            for _, v70 in v62 do
                count2 += 1

                if skins.Owns(v70) then
                    count += 1
                end
            end

            return count, count2
        end

        skins.Now = function()
            --[[
              name: now
              line: 171
              upvalues:
                workspace (copy, index: 1)
            ]]
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 172
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if success and type(serverTimeNow) == "number" then
                return serverTimeNow
            end

            return (os.time())
        end

        function skins.Daily()
            --[[
              name: Daily
              line: 178
              upvalues:
                state (copy, index: 1)
                workspace (copy, index: 2)
                Skins (copy, index: 3)
            ]]
            local cosmetics
            local v74
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local daily = cosmetics and cosmetics.daily

            if type(daily) == "table" and type(daily.items) == "table" and type(daily.endsAt) == "number" then
                local v78
                local success, serverTimeNow = pcall(
                    function()
                        --[[
                          line: 172
                          upvalues:
                            workspace (copy, index: 1)
                        ]]
                        return workspace:GetServerTimeNow()
                    end
                )

                if not success or type(serverTimeNow) ~= "number" then
                    v78 = os.time()
                else
                    v78 = serverTimeNow
                end

                if v78 < daily.endsAt + 5 then
                    return daily
                end
            end

            local day = Skins.Day
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 172
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v74 = os.time()
            else
                v74 = serverTimeNow
            end

            local day2 = day(v74)

            return {day = day2, items = Skins.DailyPick(day2), endsAt = (day2 + 1) * 86400}
        end

        function skins.InDaily(target)
            --[[
              name: InDaily
              line: 188
              upvalues:
                skins (copy, index: 1)
            ]]
            return table.find(skins.Daily().items, target) ~= nil
        end

        function skins.DailyLeft()
            --[[
              name: DailyLeft
              line: 191
              upvalues:
                skins (copy, index: 1)
                workspace (copy, index: 2)
            ]]
            local v86
            local endsAt = skins.Daily().endsAt
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 172
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v86 = os.time()
            else
                v86 = serverTimeNow
            end

            return (math.max(0, endsAt - v86))
        end

        function skins.CanBuyKeys()
            --[[
              name: CanBuyKeys
              line: 194
              upvalues:
                state (copy, index: 1)
            ]]
            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            return (cosmetics ~= nil) and (cosmetics.canBuyKeys == true)
        end

        local busy = 0

        function skins.Busy()
            --[[
              name: Busy
              line: 201
              upvalues:
                busy (ref, index: 1)
            ]]
            return 0 < busy
        end

        local function invoke(...)
            --[[
              name: invoke
              line: 204
              upvalues:
                busy (ref,  index: 1)
                remotes (copy, index: 2)
                state (copy, index: 3)
            ]]
            busy += 1
            local v95, v96, v97 = remotes.Invoke("SkinAction", ...)
            busy -= 1

            if not v95 then
                return false, (tostring((v96 or "Server unavailable")))
            end

            if v96 == true then
                task.delay(0.6, state.Refresh)
                return true, v97
            end

            local v98 = false

            if type(v97) ~= "string" then
                return v98, "Try again"
            end

            return v98, v97
        end

        function skins.Open(a99)
            --[[
              name: Open
              line: 217
              upvalues:
                invoke (copy, index: 1)
            ]]
            local v100, v101 = invoke("Open", a99)

            if v100 and type(v101) ~= "table" then
                return false, "Try again"
            end

            return v100, v101
        end

        function skins.Buy(a102)
            --[[
              name: Buy
              line: 224
              upvalues:
                invoke (copy, index: 1)
            ]]
            return invoke("Buy", a102)
        end

        function skins.MarkRankSeen()
            --[[
              name: MarkRankSeen
              line: 228
              upvalues:
                v12 (ref,  index: 1)
                skins (copy, index: 2)
                invoke (copy, index: 3)
            ]]
            v12 = {}
            skins.RankNewChanged:Fire()
            task.spawn(invoke, "RankSeen")
        end

        function skins.Equip(key, value)
            --[[
              name: Equip
              line: 234
              upvalues:
                v25 (copy, index: 1)
                skins (copy, index: 2)
                invoke (copy, index: 3)
            ]]
            local v105 = v25[key]
            v25[key] = value
            skins.Changed:Fire()
            local v106, v107 = invoke("Equip", key, value)
            if not v106 then
                v25[key] = v105
                skins.Changed:Fire()

                return false, v107
            end

            return true, nil
        end

        state.ProfileChanged:Connect(
            function()
                --[[
                  line: 248
                  upvalues:
                    state (copy, index: 1)
                    v25 (copy, index: 2)
                    skins (copy, index: 3)
                ]]
                local cosmetics
                local profile = state.Profile
                local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

                if type(cosmetics2) ~= "table" then
                    cosmetics = nil
                else
                    cosmetics = cosmetics2
                end

                local v111 = cosmetics and type(cosmetics.equipped) == "table" and cosmetics.equipped or {}

                for v112, v113 in v25 do
                    local v114 = v111[v112]

                    if v113 == false and v114 == nil or v114 == v113 then
                        v25[v112] = nil
                    end
                end

                skins.Changed:Fire()
            end
        )

        state.AttrChanged:Connect(
            function(a115)
                --[[
                  line: 259
                  upvalues:
                    skins (copy, index: 1)
                ]]
                if a115 == "Keys" then
                    skins.Changed:Fire()
                end
            end
        )

        local function toastFor(a117, a118)
            --[[
              name: toastFor
              line: 266
              upvalues:
                state (copy, index: 1)
                Skins (copy, index: 2)
            ]]
            local cosmetics
            local number

            if a118 == "level" then
                return string.format("+%d KEYS  ·  LEVEL UP", a117)
            end

            if a118 == "firstWin" then
                return string.format("+%d KEYS  ·  FIRST WIN", a117)
            end

            if a118 ~= "login" then
                return string.format("+%d KEYS", a117)
            end

            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if not cosmetics or type(cosmetics.login) ~= "table" then
                number = nil
            else
                number = tonumber(cosmetics.login.streak)
                number = number or nil
            end

            if not number or not (0 < number) then
                return string.format("DAILY LOGIN  ·  +%d KEYS", a117)
            end

            local loginLength = #Skins.KEYS.login

            return string.format("DAY %d LOGIN  ·  +%d KEYS", ((number - 1) % loginLength) + 1, a117)
        end

        local function showToast(flooredValue: number, a126)
            --[[
              name: showToast
              line: 283
              upvalues:
                state (copy, index: 1)
                a8 (copy, index: 2)
                toastFor (copy, index: 3)
            ]]
            if (a126 == "level" or a126 == "firstWin") and state.InMatch() then
                return
            end

            if a126 == "login" then
                task.wait(1.2)
            end

            a8.Toast(toastFor(flooredValue, a126), "keys")
        end

        skins.ToastFor = toastFor

        remotes.On(
            "SkinEvent",
            function(a127, a128)
                --[[
                  line: 294
                  upvalues:
                    v12 (ref,  index: 1)
                    skins (copy, index: 2)
                    Skins (copy, index: 3)
                    state (copy, index: 4)
                    a8 (copy, index: 5)
                    Weapons (copy, index: 6)
                    showToast (copy, index: 7)
                ]]
                if a127 == "RankSkins" and type(a128) == "table" and type(a128.skins) == "table" then
                    v12 = {}

                    for _, skin in a128.skins do
                        if type(skin) == "string" then
                            table.insert(v12, skin)
                        end
                    end

                    skins.Changed:Fire()
                    skins.RankNewChanged:Fire()

                    return
                end

                if a127 == "Unlock" and type(a128) == "table" then
                    if const v131 = Skins.Get(a128.skin) then
                        skins.Changed:Fire()
                        local taskDelay = task.delay
                        local v133 = state.InMatch() and 6 or 0.5

                        taskDelay(
                            v133,
                            function()
                                --[[
                                  line: 311
                                  upvalues:
                                    a8 (copy, index: 1)
                                    v131 (copy, index: 2)
                                    Weapons (copy, index: 3)
                                ]]
                                local toast = a8.Toast
                                local stringFormat = string.format
                                local uppercaseText = string.upper(v131.name)
                                local stringUpper = string.upper
                                local v138 = Weapons.Get(v131.weapon) and Weapons.Get(v131.weapon).name
                                    or v131.weapon
                                toast(stringFormat("NEW SKIN  ·  %s %s", uppercaseText, stringUpper(v138)), "success")
                            end
                        )
                    end

                    return
                end

                if a127 ~= "Keys" or type(a128) ~= "table" then
                    return
                end

                local reason
                local flooredValue = math.floor((tonumber(a128.amount) or 0))

                if type(a128.reason) ~= "string" then
                    reason = "dev"
                else
                    reason = a128.reason
                end

                if reason == "pack" and a8.Economy and a8.Economy.ClearPending then
                    a8.Economy.ClearPending("keys_")
                end

                local keysEarned = skins.KeysEarned
                local v142 = tonumber(a128.keys) or skins.Keys()
                keysEarned:Fire(flooredValue, reason, v142)
                skins.Changed:Fire()

                if 0 < flooredValue then
                    task.spawn(showToast, flooredValue, reason)
                end
            end
        )

        local contentProvider = game:GetService("ContentProvider")
        local v144 = {}

        local function warm()
            --[[
              name: warm
              line: 339
              upvalues:
                replicatedStorage (copy, index: 1)
                state (copy, index: 2)
                Skins (copy, index: 3)
                v144 (copy, index: 4)
                contentProvider (copy, index: 5)
            ]]
            local cosmetics
            local skinLooks = replicatedStorage:FindFirstChild("Assets")
                and replicatedStorage.Assets:FindFirstChild("SkinLooks")
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if not skinLooks or not cosmetics then
                return
            end

            local childNames = {}
            local v151 = Skins.CHALLENGES or {}

            for _, v153 in v151 do
                table.insert(childNames, v153.skin)
            end

            if type(cosmetics.equipped) == "table" then
                for _, v155 in cosmetics.equipped do
                    if type(v155) == "string" then
                        table.insert(childNames, v155)
                    end
                end
            end

            local v156 = {}

            for _, childName in childNames do
                local child = skinLooks:FindFirstChild(childName)

                if child and not v144[childName] then
                    v144[childName] = true
                    table.insert(v156, child)
                end
            end

            if 0 < #v156 then
                task.spawn(
                    function()
                        --[[
                          line: 365
                          upvalues:
                            contentProvider (copy, index: 1)
                            v156 (copy, index: 2)
                        ]]
                        pcall(contentProvider.PreloadAsync, contentProvider, v156)
                    end
                )
            end
        end

        task.delay(4, warm)
        skins.Changed:Connect(
            function()
                --[[
                  line: 371
                  upvalues:
                    warm (copy, index: 1)
                ]]
                task.defer(warm)
            end
        )

        if runService:IsStudio() then
            a8.Debug.skins = function(a160, a161, a162)
                --[[
                  line: 377
                  upvalues:
                    state (copy, index: 1)
                    a8 (copy, index: 2)
                    toastFor (copy, index: 3)
                    skins (copy, index: 4)
                    busy (ref,  index: 5)
                ]]
                if a160 ~= "toast" then
                    local cosmetics
                    local profile = state.Profile
                    local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

                    if type(cosmetics2) ~= "table" then
                        cosmetics = nil
                    else
                        cosmetics = cosmetics2
                    end

                    local parts = {}
                    local v167 = cosmetics and cosmetics.skins or {}

                    for v168 in v167 do
                        table.insert(parts, v168)
                    end

                    table.sort(parts)

                    return {hasData = skins.HasData(), keys = skins.Keys(), shown = skins.ShownKeys(), owned = table.concat(parts, ","), daily = table.concat(skins.Daily().items, ","), dailyLeft = math.floor((skins.DailyLeft())), canBuyKeys = skins.CanBuyKeys(), busy = busy}
                end

                local v169
                local v170, v171 = false, false
                local number = tonumber(a162) or 10

                if type(a161) ~= "string" then
                    v169 = "level"
                else
                    v169 = a161
                end

                if v169 == "level" then
                    v170 = true
                elseif v169 ~= "firstWin" then
                    v171 = true
                else
                    v170 = true
                end

                if v170 and not state.InMatch() then
                    v171 = true
                end

                if v171 then
                    if v169 == "login" then
                        task.wait(1.2)
                    end

                    a8.Toast(toastFor(number, v169), "keys")
                end

                return true
            end
        end
    end)
}