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
          line: 43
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
        local skins = {Data = Skins, Changed = Signal.new(), KeysEarned = Signal.new()}
        a8.Skins = skins

        local function cos()
            --[[
              name: cos
              line: 52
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
              line: 58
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
              line: 62
              upvalues:
                state (copy, index: 1)
            ]]
            local v18 = state.Get("Keys")

            if type(v18) == "number" then
                return (math.max(0, (math.floor(v18))))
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

        local v22 = nil

        function skins.ShownKeys()
            --[[
              name: ShownKeys
              line: 71
              upvalues:
                v22 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            return v22 or skins.Keys()
        end

        function skins.HoldKeys(a23)
            --[[
              name: HoldKeys
              line: 74
              upvalues:
                v22 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            v22 = a23
            skins.Changed:Fire()
        end

        local v24 = {}

        function skins.Owns(skinKey)
            --[[
              name: Owns
              line: 81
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
              line: 85
              upvalues:
                v24 (copy, index: 1)
                state (copy, index: 2)
                skins (copy, index: 3)
            ]]
            local v30 = v24[key]
            if v30 ~= nil then
                if type(v30) ~= "string" then
                    return nil
                end

                return v30
            end

            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local v34 = cosmetics and type(cosmetics.equipped) == "table" and cosmetics.equipped[key] or nil

            if type(v34) == "string" and skins.Owns(v34) then
                return v34
            end

            return nil
        end

        function skins.Listed(a35)
            --[[
              name: Listed
              line: 96
              upvalues:
                Skins (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v36 = {}

            for _, v38 in Skins.ForWeapon(a35) do
                if Skins.Obtainable(v38) or skins.Owns(v38.id) then
                    table.insert(v36, v38)
                end
            end

            return v36
        end

        function skins.GunWins()
            --[[
              name: GunWins
              line: 106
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
              line: 111
              upvalues:
                Skins (copy, index: 1)
                state (copy, index: 2)
                skins (copy, index: 3)
            ]]
            local cosmetics
            local v44
            local v45 = Skins.Challenge(challengeKey)
            if not v45 then
                return 0
            end

            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if v45.kind ~= "gungame" then
                if not cosmetics or type(cosmetics.challenges) ~= "table" then
                    v44 = 0
                else
                    v44 = tonumber(cosmetics.challenges[challengeKey])
                    v44 = v44 or 0
                end
            else
                v44 = skins.GunWins()
            end

            return (math.clamp(math.floor((v44 or 0)), 0, v45.goal))
        end

        function skins.ChallengeDone(a48)
            --[[
              name: ChallengeDone
              line: 121
              upvalues:
                Skins (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v49 = Skins.Challenge(a48)
            return v49 ~= nil and skins.Owns(v49.skin)
        end

        function skins.ChallengeStreak()
            --[[
              name: ChallengeStreak
              line: 126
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

        function skins.OwnedCount(a53)
            --[[
              name: OwnedCount
              line: 130
              upvalues:
                Skins (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v54
            local count = 0
            local count2 = 0
            local v57 = {}

            if const v58 = a53 and Skins.Crate(a53) then
                v54 = v58.skins
            else
                for v59, skin in Skins.SKINS do
                    if Skins.Obtainable(skin) or skins.Owns(v59) then
                        table.insert(v57, v59)
                    end
                end

                v54 = v57
            end

            for _, v62 in v54 do
                count2 += 1

                if skins.Owns(v62) then
                    count += 1
                end
            end

            return count, count2
        end

        skins.Now = function()
            --[[
              name: now
              line: 152
              upvalues:
                workspace (copy, index: 1)
            ]]
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 153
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
              line: 159
              upvalues:
                state (copy, index: 1)
                workspace (copy, index: 2)
                Skins (copy, index: 3)
            ]]
            local cosmetics
            local v66
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local daily = cosmetics and cosmetics.daily

            if type(daily) == "table" and type(daily.items) == "table" and type(daily.endsAt) == "number" then
                local v70
                local success, serverTimeNow = pcall(
                    function()
                        --[[
                          line: 153
                          upvalues:
                            workspace (copy, index: 1)
                        ]]
                        return workspace:GetServerTimeNow()
                    end
                )

                if not success or type(serverTimeNow) ~= "number" then
                    v70 = os.time()
                else
                    v70 = serverTimeNow
                end

                if v70 < daily.endsAt + 5 then
                    return daily
                end
            end

            local day = Skins.Day
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 153
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v66 = os.time()
            else
                v66 = serverTimeNow
            end

            local day2 = day(v66)

            return {day = day2, items = Skins.DailyPick(day2), endsAt = (day2 + 1) * 86400}
        end

        function skins.InDaily(target)
            --[[
              name: InDaily
              line: 169
              upvalues:
                skins (copy, index: 1)
            ]]
            return table.find(skins.Daily().items, target) ~= nil
        end

        function skins.DailyLeft()
            --[[
              name: DailyLeft
              line: 172
              upvalues:
                skins (copy, index: 1)
                workspace (copy, index: 2)
            ]]
            local v78
            local endsAt = skins.Daily().endsAt
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 153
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

            return (math.max(0, endsAt - v78))
        end

        function skins.CanBuyKeys()
            --[[
              name: CanBuyKeys
              line: 175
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
              line: 182
              upvalues:
                busy (ref, index: 1)
            ]]
            return 0 < busy
        end

        local function invoke(...)
            --[[
              name: invoke
              line: 185
              upvalues:
                busy (ref,  index: 1)
                remotes (copy, index: 2)
                state (copy, index: 3)
            ]]
            busy += 1
            local v87, v88, v89 = remotes.Invoke("SkinAction", ...)
            busy -= 1

            if not v87 then
                return false, (tostring((v88 or "Server unavailable")))
            end

            if v88 == true then
                task.delay(0.6, state.Refresh)
                return true, v89
            end

            local v90 = false

            if type(v89) ~= "string" then
                return v90, "Try again"
            end

            return v90, v89
        end

        function skins.Open(a91)
            --[[
              name: Open
              line: 198
              upvalues:
                invoke (copy, index: 1)
            ]]
            local v92, v93 = invoke("Open", a91)

            if v92 and type(v93) ~= "table" then
                return false, "Try again"
            end

            return v92, v93
        end

        function skins.Buy(a94)
            --[[
              name: Buy
              line: 205
              upvalues:
                invoke (copy, index: 1)
            ]]
            return invoke("Buy", a94)
        end

        function skins.Equip(key, value)
            --[[
              name: Equip
              line: 208
              upvalues:
                v24 (copy, index: 1)
                skins (copy, index: 2)
                invoke (copy, index: 3)
            ]]
            local v97 = v24[key]
            v24[key] = value
            skins.Changed:Fire()
            local v98, v99 = invoke("Equip", key, value)
            if not v98 then
                v24[key] = v97
                skins.Changed:Fire()

                return false, v99
            end

            return true, nil
        end

        state.ProfileChanged:Connect(
            function()
                --[[
                  line: 222
                  upvalues:
                    state (copy, index: 1)
                    v24 (copy, index: 2)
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

                local v103 = cosmetics and type(cosmetics.equipped) == "table" and cosmetics.equipped or {}

                for v104, v105 in v24 do
                    local v106 = v103[v104]

                    if v105 == false and v106 == nil or v106 == v105 then
                        v24[v104] = nil
                    end
                end

                skins.Changed:Fire()
            end
        )

        state.AttrChanged:Connect(
            function(a107)
                --[[
                  line: 233
                  upvalues:
                    skins (copy, index: 1)
                ]]
                if a107 == "Keys" then
                    skins.Changed:Fire()
                end
            end
        )

        local function toastFor(a109, a110)
            --[[
              name: toastFor
              line: 240
              upvalues:
                state (copy, index: 1)
                Skins (copy, index: 2)
            ]]
            local cosmetics
            local number

            if a110 == "level" then
                return string.format("+%d KEYS  ·  LEVEL UP", a109)
            end

            if a110 == "firstWin" then
                return string.format("+%d KEYS  ·  FIRST WIN", a109)
            end

            if a110 ~= "login" then
                return string.format("+%d KEYS", a109)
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
                return string.format("DAILY LOGIN  ·  +%d KEYS", a109)
            end

            local loginLength = #Skins.KEYS.login

            return string.format("DAY %d LOGIN  ·  +%d KEYS", ((number - 1) % loginLength) + 1, a109)
        end

        local function showToast(flooredValue: number, a118)
            --[[
              name: showToast
              line: 257
              upvalues:
                state (copy, index: 1)
                a8 (copy, index: 2)
                toastFor (copy, index: 3)
            ]]
            if (a118 == "level" or a118 == "firstWin") and state.InMatch() then
                return
            end

            if a118 == "login" then
                task.wait(1.2)
            end

            a8.Toast(toastFor(flooredValue, a118), "keys")
        end

        skins.ToastFor = toastFor

        remotes.On(
            "SkinEvent",
            function(a119, a120)
                --[[
                  line: 268
                  upvalues:
                    Skins (copy, index: 1)
                    skins (copy, index: 2)
                    state (copy, index: 3)
                    a8 (copy, index: 4)
                    Weapons (copy, index: 5)
                    showToast (copy, index: 6)
                ]]
                if a119 == "Unlock" and type(a120) == "table" then
                    if const v121 = Skins.Get(a120.skin) then
                        skins.Changed:Fire()
                        local taskDelay = task.delay
                        local v123 = state.InMatch() and 6 or 0.5

                        taskDelay(
                            v123,
                            function()
                                --[[
                                  line: 274
                                  upvalues:
                                    a8 (copy, index: 1)
                                    v121 (copy, index: 2)
                                    Weapons (copy, index: 3)
                                ]]
                                local toast = a8.Toast
                                local stringFormat = string.format
                                local uppercaseText = string.upper(v121.name)
                                local stringUpper = string.upper
                                local v128 = Weapons.Get(v121.weapon) and Weapons.Get(v121.weapon).name
                                    or v121.weapon
                                toast(stringFormat("NEW SKIN  ·  %s %s", uppercaseText, stringUpper(v128)), "success")
                            end
                        )
                    end

                    return
                end

                if a119 ~= "Keys" or type(a120) ~= "table" then
                    return
                end

                local reason
                local flooredValue = math.floor((tonumber(a120.amount) or 0))

                if type(a120.reason) ~= "string" then
                    reason = "dev"
                else
                    reason = a120.reason
                end

                if reason == "pack" and a8.Economy and a8.Economy.ClearPending then
                    a8.Economy.ClearPending("keys_")
                end

                local keysEarned = skins.KeysEarned
                local v132 = tonumber(a120.keys) or skins.Keys()
                keysEarned:Fire(flooredValue, reason, v132)
                skins.Changed:Fire()

                if 0 < flooredValue then
                    task.spawn(showToast, flooredValue, reason)
                end
            end
        )

        local contentProvider = game:GetService("ContentProvider")
        local v134 = {}

        local function warm()
            --[[
              name: warm
              line: 302
              upvalues:
                replicatedStorage (copy, index: 1)
                state (copy, index: 2)
                Skins (copy, index: 3)
                v134 (copy, index: 4)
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
            local v141 = Skins.CHALLENGES or {}

            for _, v143 in v141 do
                table.insert(childNames, v143.skin)
            end

            if type(cosmetics.equipped) == "table" then
                for _, v145 in cosmetics.equipped do
                    if type(v145) == "string" then
                        table.insert(childNames, v145)
                    end
                end
            end

            local v146 = {}

            for _, childName in childNames do
                local child = skinLooks:FindFirstChild(childName)

                if child and not v134[childName] then
                    v134[childName] = true
                    table.insert(v146, child)
                end
            end

            if 0 < #v146 then
                task.spawn(
                    function()
                        --[[
                          line: 328
                          upvalues:
                            contentProvider (copy, index: 1)
                            v146 (copy, index: 2)
                        ]]
                        pcall(contentProvider.PreloadAsync, contentProvider, v146)
                    end
                )
            end
        end

        task.delay(4, warm)
        skins.Changed:Connect(
            function()
                --[[
                  line: 334
                  upvalues:
                    warm (copy, index: 1)
                ]]
                task.defer(warm)
            end
        )

        if runService:IsStudio() then
            a8.Debug.skins = function(a150, a151, a152)
                --[[
                  line: 340
                  upvalues:
                    state (copy, index: 1)
                    a8 (copy, index: 2)
                    toastFor (copy, index: 3)
                    skins (copy, index: 4)
                    busy (ref,  index: 5)
                ]]
                if a150 ~= "toast" then
                    local cosmetics
                    local profile = state.Profile
                    local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

                    if type(cosmetics2) ~= "table" then
                        cosmetics = nil
                    else
                        cosmetics = cosmetics2
                    end

                    local parts = {}
                    local v157 = cosmetics and cosmetics.skins or {}

                    for v158 in v157 do
                        table.insert(parts, v158)
                    end

                    table.sort(parts)

                    return {hasData = skins.HasData(), keys = skins.Keys(), shown = skins.ShownKeys(), owned = table.concat(parts, ","), daily = table.concat(skins.Daily().items, ","), dailyLeft = math.floor((skins.DailyLeft())), canBuyKeys = skins.CanBuyKeys(), busy = busy}
                end

                local v159
                local v160, v161 = false, false
                local number = tonumber(a152) or 10

                if type(a151) ~= "string" then
                    v159 = "level"
                else
                    v159 = a151
                end

                if v159 == "level" then
                    v160 = true
                elseif v159 ~= "firstWin" then
                    v161 = true
                else
                    v160 = true
                end

                if v160 and not state.InMatch() then
                    v161 = true
                end

                if v161 then
                    if v159 == "login" then
                        task.wait(1.2)
                    end

                    a8.Toast(toastFor(number, v159), "keys")
                end

                return true
            end
        end
    end)
}