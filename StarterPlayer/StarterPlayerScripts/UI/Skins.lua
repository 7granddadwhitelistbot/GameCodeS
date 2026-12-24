local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local runService = game:GetService("RunService")
local shared = replicatedStorage:WaitForChild("Shared")
local v6 = "Signal"
local child = require(shared:WaitForChild(v6))
local childName = "Skins"
local child2 = require(shared:WaitForChild(childName))
local childName2 = "Weapons"
local child3 = require(shared:WaitForChild(childName2))
v6 = require(shared:WaitForChild("Wallet"))
local duplicateTickets = v6.DUPLICATE_TICKETS

return {
    Init = (function(a13)
        --[[
          name: Init
          line: 73
          upvalues:
            child2 (copy, index: 1)
            child (copy, index: 2)
            workspace (copy, index: 3)
            shared (copy, index: 4)
            players (copy, index: 5)
            child3 (copy, index: 6)
            duplicateTickets (copy, index: 7)
            replicatedStorage (copy, index: 8)
            runService (copy, index: 9)
        ]]
        local v14

        local function CrateProduct(a16, a17)
            --[[
              name: CrateProduct
              line: 338
            ]]
            local v18 = a17 and "_x3" or ""
            return "crate_" .. a16 .. v18
        end

        local state = a13.State
        local remotes = a13.Remotes
        local skins = {Data = child2, Changed = child.new(), KeysEarned = child.new(), RankNewChanged = child.new()}
        local v22 = nil
        a13.Skins = skins
        local v23 = nil

        local function cos()
            --[[
              name: cos
              line: 85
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
              line: 91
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
              line: 95
              upvalues:
                state (copy, index: 1)
            ]]
            local v30 = state.Get("Keys")

            if type(v30) == "number" then
                return (math.max(0, (math.floor(v30))))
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

        local v34 = nil

        function skins.ShownKeys()
            --[[
              name: ShownKeys
              line: 104
              upvalues:
                v34 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            return v34 or skins.Keys()
        end

        function skins.HoldKeys(a35)
            --[[
              name: HoldKeys
              line: 107
              upvalues:
                v34 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            v34 = a35
            skins.Changed:Fire()
        end

        local v36 = {}

        function skins.Owns(skinKey)
            --[[
              name: Owns
              line: 114
              upvalues:
                v23 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            local cosmetics

            if v23 and type(skinKey) == "string" and v23.owned and v23.owned[skinKey] then
                return true
            end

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
              line: 121
              upvalues:
                v36 (copy, index: 1)
                state (copy, index: 2)
                skins (copy, index: 3)
            ]]
            local v42 = v36[key]
            if v42 ~= nil then
                if type(v42) ~= "string" then
                    return nil
                end

                return v42
            end

            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local v46 = cosmetics and type(cosmetics.equipped) == "table" and cosmetics.equipped[key] or nil

            if type(v46) == "string" and skins.Owns(v46) then
                return v46
            end

            return nil
        end

        function skins.Listed(a47)
            --[[
              name: Listed
              line: 132
              upvalues:
                child2 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v48 = {}

            for _, v50 in child2.ForWeapon(a47) do
                if skins.Obtainable(v50) or skins.Owns(v50.id) then
                    table.insert(v48, v50)
                end
            end

            return v48
        end

        function skins.Obtainable(a51)
            --[[
              name: Obtainable
              line: 143
              upvalues:
                skins (copy, index: 1)
                child2 (copy, index: 2)
            ]]
            if type(a51) ~= "table" then
                return false
            end

            if a51.crate and skins.ShopOn() then
                return child2.Crate(a51.crate) ~= nil
                    and not skins.CrateWithdrawn(a51.crate)
                    and skins.CrateState(a51.crate) == "open"
            end

            return child2.Obtainable(a51)
        end

        function skins.RankNew()
            --[[
              name: RankNew
              line: 155
              upvalues:
                v22 (ref,  index: 1)
                state (copy, index: 2)
                child2 (copy, index: 3)
            ]]
            local v52 = v22
            if v52 == nil then
                local cosmetics
                local profile = state.Profile
                local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

                if type(cosmetics2) ~= "table" then
                    cosmetics = nil
                else
                    cosmetics = cosmetics2
                end

                if not cosmetics or type(cosmetics.rankNew) ~= "table" then
                    v52 = {}
                else
                    v52 = cosmetics.rankNew
                end
            end

            local v56 = {}

            for _, v58 in v52 do
                if child2.Get(v58) then
                    table.insert(v56, v58)
                end
            end

            return v56
        end

        function skins.GunWins()
            --[[
              name: GunWins
              line: 170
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
              line: 175
              upvalues:
                child2 (copy, index: 1)
                state (copy, index: 2)
                skins (copy, index: 3)
            ]]
            local cosmetics
            local v64
            local v65 = child2.Challenge(challengeKey)
            if not v65 then
                return 0
            end

            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if v65.kind ~= "gungame" then
                if not cosmetics or type(cosmetics.challenges) ~= "table" then
                    v64 = 0
                else
                    v64 = tonumber(cosmetics.challenges[challengeKey])
                    v64 = v64 or 0
                end
            else
                v64 = skins.GunWins()
            end

            return (math.clamp(math.floor((v64 or 0)), 0, v65.goal))
        end

        function skins.ChallengeDone(a68)
            --[[
              name: ChallengeDone
              line: 185
              upvalues:
                child2 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v69 = child2.Challenge(a68)
            return v69 ~= nil and skins.Owns(v69.skin)
        end

        function skins.ChallengeStreak()
            --[[
              name: ChallengeStreak
              line: 190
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

        function skins.OwnedCount(a73)
            --[[
              name: OwnedCount
              line: 194
              upvalues:
                child2 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local count = 0
            local count2 = 0
            local v76 = {}

            if const v77 = a73 and child2.Crate(a73) then
                for _, skin in v77.skins do
                    if not skins.CrateWithdrawn(a73) or skins.Owns(skin) then
                        table.insert(v76, skin)
                    end
                end
            else
                for v80, skin in child2.SKINS do
                    if skins.Obtainable(skin) or skins.Owns(v80) then
                        table.insert(v76, v80)
                    end
                end
            end

            for _, v83 in v76 do
                count2 += 1

                if skins.Owns(v83) then
                    count += 1
                end
            end

            return count, count2
        end

        skins.Now = function()
            --[[
              name: now
              line: 221
              upvalues:
                workspace (copy, index: 1)
            ]]
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 222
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
              line: 228
              upvalues:
                state (copy, index: 1)
                workspace (copy, index: 2)
                child2 (copy, index: 3)
            ]]
            local cosmetics
            local v87
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local daily = cosmetics and cosmetics.daily

            if type(daily) == "table" and type(daily.items) == "table" and type(daily.endsAt) == "number" then
                local v91
                local success, serverTimeNow = pcall(
                    function()
                        --[[
                          line: 222
                          upvalues:
                            workspace (copy, index: 1)
                        ]]
                        return workspace:GetServerTimeNow()
                    end
                )

                if not success or type(serverTimeNow) ~= "number" then
                    v91 = os.time()
                else
                    v91 = serverTimeNow
                end

                if v91 < daily.endsAt + 5 then
                    return daily
                end
            end

            local day = child2.Day
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 222
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v87 = os.time()
            else
                v87 = serverTimeNow
            end

            local day2 = day(v87)

            return {day = day2, items = child2.DailyPick(day2), endsAt = (day2 + 1) * 86400}
        end

        function skins.InDaily(target)
            --[[
              name: InDaily
              line: 238
              upvalues:
                skins (copy, index: 1)
            ]]
            return table.find(skins.Daily().items, target) ~= nil
        end

        function skins.DailyLeft()
            --[[
              name: DailyLeft
              line: 241
              upvalues:
                skins (copy, index: 1)
                workspace (copy, index: 2)
            ]]
            local v99
            local endsAt = skins.Daily().endsAt
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 222
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v99 = os.time()
            else
                v99 = serverTimeNow
            end

            return (math.max(0, endsAt - v99))
        end

        function skins.CanBuyKeys()
            --[[
              name: CanBuyKeys
              line: 244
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

        function skins.SetMock(mock)
            --[[
              name: SetMock
              line: 257
              upvalues:
                v23 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            if type(mock) ~= "table" then
                v23 = nil
            else
                v23 = mock
            end

            skins.Changed:Fire()
        end

        function skins.Mock()
            --[[
              name: Mock
              line: 261
              upvalues:
                v23 (ref, index: 1)
            ]]
            return v23
        end

        local function prof()
            --[[
              name: prof
              line: 264
              upvalues:
                state (copy, index: 1)
            ]]
            local profile = state.Profile

            if type(profile) ~= "table" then
                return nil
            end

            return profile
        end

        local function count(a110: string, key: string)
            --[[
              name: count
              line: 268
              upvalues:
                v23 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            if v23 and type(v23[key]) == "number" then
                return v23[key]
            end

            local v112 = state.Get(a110)

            if type(v112) == "number" then
                return (math.max(0, (math.floor(v112))))
            end

            local profile
            local profile2 = state.Profile

            if type(profile2) ~= "table" then
                profile = nil
            else
                profile = profile2
            end

            return if const number = profile and tonumber(profile[key]) then (math.max(0, (math.floor(number)))) else 0
        end

        function skins.Tickets()
            --[[
              name: Tickets
              line: 280
              upvalues:
                count (copy, index: 1)
            ]]
            return (count("Tickets", "tickets"))
        end

        local v116 = nil

        function skins.ShownTickets()
            --[[
              name: ShownTickets
              line: 285
              upvalues:
                v116 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            return v116 or skins.Tickets()
        end

        function skins.HoldTickets(a117)
            --[[
              name: HoldTickets
              line: 288
              upvalues:
                v116 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            v116 = a117
            skins.Changed:Fire()
        end

        function skins.ShopOn()
            --[[
              name: ShopOn
              line: 294
              upvalues:
                child2 (copy, index: 1)
                v23 (ref,  index: 2)
            ]]
            return child2.SHOP == true or child2.CRATES_ON == true or v23 ~= nil and v23.shop == true
        end

        local success, result = pcall(require, shared:WaitForChild("Wallet"))

        function skins.CratePrice(a120)
            --[[
              name: CratePrice
              line: 300
              upvalues:
                child2 (copy, index: 1)
                success (copy, index: 2)
                result (copy, index: 3)
            ]]
            local number
            local v122, v123 = false, false

            if const v124 = child2.Crate(a120) then
                number = tonumber(v124.tickets)

                if not number then
                    v122 = true
                end
            else
                v122 = true
            end

            if v122 then
                if success then
                    if type(result) ~= "table" then
                        v123 = true
                    else
                        number = tonumber(result.CRATE_TICKETS)

                        if not number then
                            v123 = true
                        end
                    end
                else
                    v123 = true
                end
            end

            if v123 then
                number = tonumber(child2.CRATE_TICKETS)
                number = number or 10
            end

            return (math.max(0, (math.floor(number))))
        end

        function skins.CanBuyCrates()
            --[[
              name: CanBuyCrates
              line: 310
              upvalues:
                v23 (ref,  index: 1)
                state (copy, index: 2)
                a13 (copy, index: 3)
            ]]
            local cosmetics

            if v23 then
                return v23.robux ~= false
            end

            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if cosmetics then
                if type(cosmetics.canBuyCrates) == "boolean" then
                    return cosmetics.canBuyCrates
                end
            end

            return a13.Economy ~= nil and a13.Economy.DropsAllowed() == true
        end

        local v128 = {
            longnight = {name = "LONG NIGHT CRATE", blurb = "Winter skins: birch, bone, rime ice and the Winter Wolf", accent = Color3.fromRGB(150, 200, 245)},
            hearthfire = {name = "HEARTHFIRE CRATE", blurb = "The yule fires: warm wood, red wool, brass bells, ember glow", accent = Color3.fromRGB(236, 118, 62)},
            secret = {name = "SECRET", blurb = "", accent = Color3.fromRGB(150, 140, 190)},
            aurora = {name = "AURORA CRATE", blurb = "Spirits of the northern lights: night blue, aurora green, star metal", accent = Color3.fromRGB(120, 214, 186)}
        }

        function skins.CrateLook(id: string)
            --[[
              name: CrateLook
              line: 328
              upvalues:
                child2 (copy, index: 1)
                v128 (copy, index: 2)
            ]]
            local v130
            local v131 = child2.Crate(id)
            local v132 = v128[id] or {}
            local v133 = false
            local v134 = {id = id}

            if v131 then
                v130 = v131.name

                if not v130 then
                    v133 = true
                end
            else
                v133 = true
            end

            if v133 then
                v130 = v132.name
                v130 = v130 or string.upper(id) .. " CRATE"
            end

            v134.name = v130
            v134.accent = v131 and v131.accent or v132.accent or Color3.fromRGB(255, 150, 60)
            v134.blurb = v131 and v131.blurb or v132.blurb or ""

            return v134
        end

        skins.CrateProduct = CrateProduct

        function skins.CanBuyCrate(a135)
            --[[
              name: CanBuyCrate
              line: 343
              upvalues:
                skins (copy, index: 1)
                a13 (copy, index: 2)
                v23 (ref,  index: 3)
            ]]
            if not skins.CanBuyCrates() or 0 < skins.FreeOpens(a135) then
                return false
            end

            local economy = a13.Economy

            return v23 ~= nil
                or economy == nil
                or type(economy.ProductId) ~= "function"
                or 0 < economy.ProductId(skins.CrateProduct(a135))
        end

        local v137 = nil

        if const season = shared:FindFirstChild("Season") then
            if season:IsA("ModuleScript") then
                local success2, result2 = pcall(require, season)

                if not success2 or type(result2) ~= "table" then
                    v14 = nil
                else
                    v14 = result2
                end
            else
                v14 = v137
            end
        else
            v14 = v137
        end

        local v141 = {id = "s1", name = "LONG NIGHT", days = 35, crates = {{id = "aurora", at = 604800}, {id = "longnight", at = 0}, {id = "hearthfire", at = 0}}}

        local function fallbackStart()
            --[[
              name: fallbackStart
              line: 366
              upvalues:
                workspace (copy, index: 1)
                v23 (ref,  index: 2)
                child2 (copy, index: 3)
            ]]
            local seasonStart = workspace:GetAttribute("SeasonStart")

            if type(seasonStart) == "number" then
                return seasonStart
            end

            local v144

            if v23 and type(v23.start) == "number" then
                return v23.start
            end

            local day = child2.Day
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 222
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v144 = os.time()
            else
                v144 = serverTimeNow
            end

            return day(v144) * 86400
        end

        function skins.Season()
            --[[
              name: Season
              line: 377
              upvalues:
                v14 (ref,  index: 1)
                workspace (copy, index: 2)
                v23 (ref,  index: 3)
                child2 (copy, index: 4)
                v141 (copy, index: 5)
            ]]
            local v148

            if v14 and type(v14.Get) == "function" then
                local success, result = pcall(v14.Get)

                if success and type(result) == "table" then
                    return result
                end
            end

            local seasonStart = workspace:GetAttribute("SeasonStart")

            if type(seasonStart) ~= "number" then
                if not v23 or type(v23.start) ~= "number" then
                    local v152
                    local day = child2.Day
                    local success, serverTimeNow = pcall(
                        function()
                            --[[
                              line: 222
                              upvalues:
                                workspace (copy, index: 1)
                            ]]
                            return workspace:GetServerTimeNow()
                        end
                    )

                    if not success or type(serverTimeNow) ~= "number" then
                        v152 = os.time()
                    else
                        v152 = serverTimeNow
                    end

                    v148 = day(v152) * 86400
                else
                    v148 = v23.start
                end
            else
                v148 = seasonStart
            end

            return {id = v141.id, name = v141.name, startsAt = v148, endsAt = v148 + (v141.days * 86400)}
        end

        function skins.SeasonLeft()
            --[[
              name: SeasonLeft
              line: 387
              upvalues:
                skins (copy, index: 1)
                workspace (copy, index: 2)
            ]]
            local v156
            local number = tonumber(skins.Season().endsAt) or 0
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 222
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v156 = os.time()
            else
                v156 = serverTimeNow
            end

            return (math.max(0, number - v156))
        end

        function skins.SeasonCrates()
            --[[
              name: SeasonCrates
              line: 394
              upvalues:
                skins (copy, index: 1)
                workspace (copy, index: 2)
                v23 (ref,  index: 3)
                child2 (copy, index: 4)
                v141 (copy, index: 5)
                v14 (ref,  index: 6)
            ]]
            local crates
            local v161
            local v162, state
            local v164 = skins.Season()

            if type(v164.crates) ~= "table" then
                crates = nil
            else
                crates = v164.crates
            end

            local v165 = tonumber(v164.startsAt)
            if not v165 then
                local seasonStart = workspace:GetAttribute("SeasonStart")

                if type(seasonStart) ~= "number" then
                    if not v23 or type(v23.start) ~= "number" then
                        local v167
                        local day = child2.Day
                        local success, serverTimeNow = pcall(
                            function()
                                --[[
                                  line: 222
                                  upvalues:
                                    workspace (copy, index: 1)
                                ]]
                                return workspace:GetServerTimeNow()
                            end
                        )

                        if not success or type(serverTimeNow) ~= "number" then
                            v167 = os.time()
                        else
                            v167 = serverTimeNow
                        end

                        v165 = day(v167) * 86400
                    else
                        v165 = v23.start
                    end
                else
                    v165 = seasonStart
                end
            end

            local v171 = {}
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 222
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v161 = os.time()
            else
                v161 = serverTimeNow
            end

            local crates2 = crates or v141.crates
            v162 = v171

            for _, crate in crates2 do
                local id = crate.id
                local v178 = if crates then tonumber(crate.at) or v165 else v165 + crate.at

                if child2.CrateWithdrawn(id) then
                    if const v179 = child2.Crate(id) then
                        if not v179.disabled then
                            continue
                        end

                        if v179.retired then
                            continue
                        end

                        local v180 = {state = "soon", teaser = true, id = id, opensAt = if v161 < v178 then v178 else nil}
                        table.insert(v162, v180)
                    end
                else
                    local v181 = not (v178 <= v161) and "soon" or "open"
                    local success2, result, v184
                    local v185 = false
                    local v186 = v178

                    if v14 and type(v14.CrateState) == "function" then
                        success2, result, v184 = pcall(v14.CrateState, id, v161)

                        if success2 then
                            if result == "open" then
                                v185 = true
                            elseif result == "soon" then
                                v185 = true
                            end
                        end
                    end

                    if v185 then
                        v186 = tonumber(v184) or v178
                        v181 = result
                    end

                    if v23 and type(v23.states) == "table" and v23.states[id] then
                        state = v23.states[id]

                        if state ~= "soon" then
                            v181 = state
                        elseif not (v186 <= v161) then
                            v181 = state
                        else
                            v186 = (v161 + 518400) + 18000 + 1234
                            v181 = state
                        end
                    end

                    table.insert(v162, {id = id, state = v181, opensAt = v186})
                end
            end

            return v162
        end

        function skins.CrateState(stateKey)
            --[[
              name: CrateState
              line: 428
              upvalues:
                skins (copy, index: 1)
                child2 (copy, index: 2)
                v23 (ref,  index: 3)
            ]]
            for _, v189 in skins.SeasonCrates() do
                if v189.id == stateKey then
                    if v189.teaser then
                        return "off", nil
                    end

                    return v189.state, v189.opensAt
                end
            end

            if skins.Creator(stateKey) then
                return "open", nil
            end

            if child2.RobuxOnly(stateKey) and not skins.CanBuyCrates() then
                return "off", nil
            end

            if v23
                and type(v23.states) == "table"
                and v23.states[stateKey]
                and child2.RobuxOnly(stateKey)
                and not child2.CrateWithdrawn(stateKey)
            then
                return v23.states[stateKey], nil
            end

            local v190 = child2.CrateState(stateKey)
            local v191 = v190 ~= "open" and v190 ~= "soon" and "off" or v190

            return v191, nil
        end

        function skins.Creator(a192)
            --[[
              name: Creator
              line: 455
              upvalues:
                players (copy, index: 1)
                child2 (copy, index: 2)
            ]]
            local v193 = players.LocalPlayer
            v193 = v193 and v193:GetAttribute("CreatorCrate")

            return type(v193) == "string" and a192 ~= nil and v193 == a192 and child2.Crate(v193) ~= nil
        end

        function skins.FreeOpens(a194)
            --[[
              name: FreeOpens
              line: 461
              upvalues:
                skins (copy, index: 1)
                state (copy, index: 2)
            ]]
            local cosmetics

            if not skins.Creator(a194) then
                return 0
            end

            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local creatorOpens = cosmetics and cosmetics.creatorOpens

            return (math.max(0, (tonumber(creatorOpens) or 0)))
        end

        local v199 = {}

        function skins.CreatorRevealed(key)
            --[[
              name: CreatorRevealed
              line: 470
              upvalues:
                v199 (copy, index: 1)
            ]]
            return v199[key] == true
        end

        function skins.SetCreatorRevealed(key, a202)
            --[[
              name: SetCreatorRevealed
              line: 473
              upvalues:
                v199 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            v199[key] = a202 and true or nil
            skins.Changed:Fire()
        end

        function skins.CrateWithdrawn(a203)
            --[[
              name: CrateWithdrawn
              line: 478
              upvalues:
                skins (copy, index: 1)
                child2 (copy, index: 2)
            ]]
            if skins.Creator(a203) then
                return false
            end

            return child2.CrateWithdrawn(a203) == true
        end

        function skins.RobuxOnly(a204)
            --[[
              name: RobuxOnly
              line: 485
              upvalues:
                child2 (copy, index: 1)
            ]]
            return child2.RobuxOnly(a204) == true
        end

        function skins.ShopCrates()
            --[[
              name: ShopCrates
              line: 490
              upvalues:
                child2 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v205
            local v206 = {}

            for _, crate in child2.CRATES do
                if crate.robuxOnly and skins.CrateState(crate.id) == "open" then
                    local creator = skins.Creator(crate.id)
                    local v210 = {state = "open", robuxOnly = true, id = crate.id, creator = creator}
                    local free = 0 < skins.FreeOpens(crate.id)
                    v210.free = free
                    local plate = creator and not skins.CreatorRevealed(crate.id)
                    v210.plate = plate
                    table.insert(v206, v210)
                end
            end

            for _, v214 in skins.SeasonCrates() do
                table.insert(v206, v214)
            end

            local v215 = false
            v205 = v215

            for _, crate in child2.CRATES do
                local v218 = v205 or crate.robuxOnly == true and skins.CrateWithdrawn(crate.id)
                v205 = v218
            end

            if v205 then
                table.insert(v206, {id = "secret", state = "soon", secret = true})
            end

            return v206
        end

        function skins.SourceOf(a219)
            --[[
              name: SourceOf
              line: 516
              upvalues:
                child2 (copy, index: 1)
            ]]
            if type(a219) ~= "table" then
                return "other"
            end

            if a219.reward == "rank" then
                return "rank"
            end

            if child2.ChallengeFor(a219.id) then
                return "challenge"
            end

            if a219.crate then
                return "crate"
            end

            return "other"
        end

        local function newSkinText(a221)
            --[[
              name: newSkinText
              line: 531
              upvalues:
                a13 (copy, index: 1)
                child3 (copy, index: 2)
            ]]
            local loc = a13.Loc

            local function T(a224)
                --[[
                  name: T
                  line: 533
                  upvalues:
                    loc (copy, index: 1)
                ]]
                if loc then
                    return (loc.T(a224))
                end

                return a224
            end

            local v225 = child3.Get(a221.weapon)
            local stringFormat = string.format
            local formatString = "%s  ·  %s %s"
            local v228 = not loc and "NEW SKIN" or loc.T("NEW SKIN")
            local uppercaseText = string.upper(a221.name)
            local stringUpper = string.upper
            local v231 = v225 and v225.name or a221.weapon
            local uppercaseText2 = stringUpper(v231)
            local v233 = if loc then loc.T(uppercaseText2) else uppercaseText2

            return stringFormat(formatString, v228, uppercaseText, v233)
        end

        skins.CrateResults = child.new()
        skins.ResultsHandler = nil

        local function onResults(a235)
            --[[
              name: onResults
              line: 544
              upvalues:
                child2 (copy, index: 1)
                a13 (copy, index: 2)
                skins (copy, index: 3)
                newSkinText (copy, index: 4)
            ]]
            if type(a235) ~= "table" or type(a235.results) ~= "table" then
                return
            end

            local crate

            if type(a235.crate) ~= "string" then
                crate = ""
            else
                crate = a235.crate
            end

            local v237 = {}

            for _, result in a235.results do
                if type(result) == "table" and child2.Get(result.skin) then
                    table.insert(v237, result)
                end
            end

            if a13.Economy and a13.Economy.ClearPending then
                a13.Economy.ClearPending("crate_")
            end

            skins.Changed:Fire()

            if #v237 == 0 then
                return
            end

            skins.CrateResults:Fire(crate, v237)
            local resultsHandler = skins.ResultsHandler

            if resultsHandler and resultsHandler(crate, v237) then
                return
            end

            for _, v242 in v237 do
                local v243 = child2.Get(v242.skin)
                a13.Toast(newSkinText(v243), "success")
            end
        end

        skins.OnResults = onResults

        if a13.Economy and a13.Economy.Event then
            a13.Economy.Event:Connect(
                function(a244, a245)
                    --[[
                      line: 574
                      upvalues:
                        onResults (copy, index: 1)
                    ]]
                    if a244 == "CrateOpened" then
                        onResults(a245)
                    end
                end
            )
        end

        local busy = 0

        function skins.Busy()
            --[[
              name: Busy
              line: 583
              upvalues:
                busy (ref, index: 1)
            ]]
            return 0 < busy
        end

        local function invoke(...)
            --[[
              name: invoke
              line: 586
              upvalues:
                busy (ref,  index: 1)
                remotes (copy, index: 2)
                state (copy, index: 3)
            ]]
            busy += 1
            local v248, v249, v250 = remotes.Invoke("SkinAction", ...)
            busy -= 1

            if not v248 then
                return false, (tostring((v249 or "Server unavailable")))
            end

            if v249 == true then
                task.delay(0.6, state.Refresh)
                return true, v250
            end

            local v251 = false

            if type(v250) ~= "string" then
                return v251, "Try again"
            end

            return v251, v250
        end

        local random = Random.new()

        function skins.Open(a253)
            --[[
              name: Open
              line: 603
              upvalues:
                v23 (ref,  index: 1)
                skins (copy, index: 2)
                child2 (copy, index: 3)
                random (copy, index: 4)
                duplicateTickets (copy, index: 5)
                invoke (copy, index: 6)
            ]]
            if not v23 then
                local v254, v255 = invoke("Open", a253, "tickets")

                if v254 and type(v255) ~= "table" then
                    return false, "Try again"
                end

                return v254, v255
            end

            task.wait(0.25)
            local v256 = skins.CratePrice(a253)

            if (v23.tickets or 0) < v256 then
                return false, "Not enough tickets"
            end

            local skin = child2.Roll(a253, random)
            local v258 = child2.Get(skin)
            if not v258 then
                return false, "That crate isn't available"
            end

            local v259 = v23
            v259.tickets -= v256
            local v260 = v23
            local v261 = v23.owned or {}
            v260.owned = v261
            local duplicate = v23.owned[skin] == true
            v23.owned[skin] = true
            local refund = not duplicate and 0 or duplicateTickets[v258.rarity] or 1
            local v264 = v23
            v264.tickets += refund
            skins.Changed:Fire()

            return true, {refundKind = "tickets", skin = skin, rarity = v258.rarity, duplicate = duplicate, refund = refund, tickets = v23.tickets}
        end

        function skins.Buy(a265)
            --[[
              name: Buy
              line: 630
              upvalues:
                invoke (copy, index: 1)
            ]]
            return invoke("Buy", a265)
        end

        function skins.BuyCrate(crate, a267)
            --[[
              name: BuyCrate
              line: 635
              upvalues:
                v23 (ref,  index: 1)
                child2 (copy, index: 2)
                random (copy, index: 3)
                duplicateTickets (copy, index: 4)
                onResults (copy, index: 5)
                skins (copy, index: 6)
                a13 (copy, index: 7)
            ]]
            if v23 then
                task.delay(
                    0.6,
                    function()
                        --[[
                          line: 637
                          upvalues:
                            a267 (copy, index: 1)
                            child2 (copy, index: 2)
                            crate (copy, index: 3)
                            random (copy, index: 4)
                            v23 (ref,  index: 5)
                            duplicateTickets (copy, index: 6)
                            onResults (copy, index: 7)
                        ]]
                        local results = {}
                        local v269 = a267 and 3 or 1

                        for _ = 1, v269 do
                            local skin = child2.Roll(crate, random)

                            if const v272 = child2.Get(skin) then
                                local v273 = v23
                                local v274 = v23.owned or {}
                                v273.owned = v274
                                local duplicate = v23.owned[skin] == true
                                v23.owned[skin] = true
                                local v276 = {refundKind = "tickets", skin = skin, rarity = v272.rarity, duplicate = duplicate, refund = if duplicate then duplicateTickets[v272.rarity]
                                    or 1 else 0}
                                table.insert(results, v276)
                            end
                        end

                        onResults({crate = crate, results = results})
                    end
                )

                return true
            end

            if skins.CanBuyCrates() and a13.Economy then
                return a13.Economy.Buy(skins.CrateProduct(crate, a267))
            end

            return false
        end

        function skins.MarkRankSeen()
            --[[
              name: MarkRankSeen
              line: 659
              upvalues:
                v22 (ref,  index: 1)
                skins (copy, index: 2)
                invoke (copy, index: 3)
            ]]
            v22 = {}
            skins.RankNewChanged:Fire()
            task.spawn(invoke, "RankSeen")
        end

        function skins.Equip(key, value)
            --[[
              name: Equip
              line: 665
              upvalues:
                v36 (copy, index: 1)
                skins (copy, index: 2)
                invoke (copy, index: 3)
            ]]
            local v279 = v36[key]
            v36[key] = value
            skins.Changed:Fire()
            local v280, v281 = invoke("Equip", key, value)
            if not v280 then
                v36[key] = v279
                skins.Changed:Fire()

                return false, v281
            end

            return true, nil
        end

        state.ProfileChanged:Connect(
            function()
                --[[
                  line: 679
                  upvalues:
                    state (copy, index: 1)
                    v36 (copy, index: 2)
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

                local v285 = cosmetics and type(cosmetics.equipped) == "table" and cosmetics.equipped or {}

                for v286, v287 in v36 do
                    local v288 = v285[v286]

                    if v287 == false and v288 == nil or v288 == v287 then
                        v36[v286] = nil
                    end
                end

                skins.Changed:Fire()
            end
        )

        state.AttrChanged:Connect(
            function(a289)
                --[[
                  line: 690
                  upvalues:
                    skins (copy, index: 1)
                ]]
                if a289 == "Keys" or a289 == "Tickets" then
                    skins.Changed:Fire()
                end
            end
        )

        if players.LocalPlayer then
            players.LocalPlayer:GetAttributeChangedSignal("CreatorCrate"):Connect(
                function()
                    --[[
                      line: 698
                      upvalues:
                        v199 (copy, index: 1)
                        skins (copy, index: 2)
                    ]]
                    table.clear(v199)
                    skins.Changed:Fire()
                end
            )
        end

        local function toastFor(a291, a292)
            --[[
              name: toastFor
              line: 705
              upvalues:
                state (copy, index: 1)
                child2 (copy, index: 2)
            ]]
            local cosmetics
            local number

            if a292 == "level" then
                return string.format("+%d KEYS  ·  LEVEL UP", a291)
            end

            if a292 == "firstWin" then
                return string.format("+%d KEYS  ·  FIRST WIN", a291)
            end

            if a292 ~= "login" then
                return string.format("+%d KEYS", a291)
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
                return string.format("DAILY LOGIN  ·  +%d KEYS", a291)
            end

            local loginLength = #child2.KEYS.login

            return string.format("DAY %d LOGIN  ·  +%d KEYS", ((number - 1) % loginLength) + 1, a291)
        end

        local function showToast(flooredValue: number, a300)
            --[[
              name: showToast
              line: 722
              upvalues:
                state (copy, index: 1)
                a13 (copy, index: 2)
                toastFor (copy, index: 3)
            ]]
            if (a300 == "level" or a300 == "firstWin") and state.InMatch() then
                return
            end

            if a300 == "login" then
                task.wait(1.2)
            end

            a13.Toast(toastFor(flooredValue, a300), "keys")
        end

        skins.ToastFor = toastFor

        remotes.On(
            "SkinEvent",
            function(a301, a302)
                --[[
                  line: 733
                  upvalues:
                    v22 (ref,  index: 1)
                    skins (copy, index: 2)
                    onResults (copy, index: 3)
                    child2 (copy, index: 4)
                    state (copy, index: 5)
                    a13 (copy, index: 6)
                    newSkinText (copy, index: 7)
                    showToast (copy, index: 8)
                ]]
                if a301 == "RankSkins" and type(a302) == "table" and type(a302.skins) == "table" then
                    v22 = {}

                    for _, skin in a302.skins do
                        if type(skin) == "string" then
                            table.insert(v22, skin)
                        end
                    end

                    skins.Changed:Fire()
                    skins.RankNewChanged:Fire()

                    return
                end

                if a301 == "Opened" then
                    onResults(a302)
                    return
                end

                if a301 == "Unlock" and type(a302) == "table" then
                    local v305 = child2.Get(a302.skin)

                    if v305 and a302.reason == "pass" then
                        skins.Changed:Fire()
                        return
                    end

                    if v305 then
                        skins.Changed:Fire()
                        local taskDelay = task.delay
                        local v307 = state.InMatch() and 6 or 0.5
                        taskDelay(
                            v307,
                            function()
                                --[[
                                  line: 757
                                  upvalues:
                                    a13 (copy, index: 1)
                                    newSkinText (copy, index: 2)
                                    v305 (copy, index: 3)
                                ]]
                                a13.Toast(newSkinText(v305), "success")
                            end
                        )
                    end

                    return
                end

                if a301 ~= "Keys" or type(a302) ~= "table" then
                    return
                end

                local reason
                local flooredValue = math.floor((tonumber(a302.amount) or 0))

                if type(a302.reason) ~= "string" then
                    reason = "dev"
                else
                    reason = a302.reason
                end

                if reason == "pack" and a13.Economy and a13.Economy.ClearPending then
                    a13.Economy.ClearPending("keys_")
                end

                local keysEarned = skins.KeysEarned
                local v311 = tonumber(a302.keys) or skins.Keys()
                keysEarned:Fire(flooredValue, reason, v311)
                skins.Changed:Fire()

                if 0 < flooredValue then
                    task.spawn(showToast, flooredValue, reason)
                end
            end
        )

        local contentProvider = game:GetService("ContentProvider")
        local v313 = {}

        local function warm()
            --[[
              name: warm
              line: 785
              upvalues:
                replicatedStorage (copy, index: 1)
                state (copy, index: 2)
                child2 (copy, index: 3)
                v313 (copy, index: 4)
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
            local v320 = child2.CHALLENGES or {}

            for _, v322 in v320 do
                table.insert(childNames, v322.skin)
            end

            if type(cosmetics.equipped) == "table" then
                for _, v324 in cosmetics.equipped do
                    if type(v324) == "string" then
                        table.insert(childNames, v324)
                    end
                end
            end

            local v325 = {}

            for _, childName in childNames do
                local child = skinLooks:FindFirstChild(childName)

                if child and not v313[childName] then
                    v313[childName] = true
                    table.insert(v325, child)
                end
            end

            if 0 < #v325 then
                task.spawn(
                    function()
                        --[[
                          line: 811
                          upvalues:
                            contentProvider (copy, index: 1)
                            v325 (copy, index: 2)
                        ]]
                        pcall(contentProvider.PreloadAsync, contentProvider, v325)
                    end
                )
            end
        end

        task.delay(4, warm)
        skins.Changed:Connect(
            function()
                --[[
                  line: 817
                  upvalues:
                    warm (copy, index: 1)
                ]]
                task.defer(warm)
            end
        )

        if runService:IsStudio() then
            a13.Debug.skins = function(a329, a330, a331)
                --[[
                  line: 823
                  upvalues:
                    state (copy, index: 1)
                    a13 (copy, index: 2)
                    toastFor (copy, index: 3)
                    skins (copy, index: 4)
                    v23 (ref,  index: 5)
                    busy (ref,  index: 6)
                ]]
                if a329 ~= "toast" then
                    local cosmetics
                    local profile = state.Profile
                    local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

                    if type(cosmetics2) ~= "table" then
                        cosmetics = nil
                    else
                        cosmetics = cosmetics2
                    end

                    local parts = {}
                    local v336 = cosmetics and cosmetics.skins or {}

                    for v337 in v336 do
                        table.insert(parts, v337)
                    end

                    table.sort(parts)
                    local v338 = {hasData = skins.HasData(), keys = skins.Keys(), shown = skins.ShownKeys(), owned = table.concat(parts, ","), daily = table.concat(skins.Daily().items, ","), dailyLeft = math.floor((skins.DailyLeft())), canBuyKeys = skins.CanBuyKeys(), tickets = skins.Tickets(), shopOn = skins.ShopOn()}
                    local mock = v23 ~= nil
                    v338.mock = mock
                    v338.busy = busy

                    return v338
                end

                local v340
                local v341, v342 = false, false
                local number = tonumber(a331) or 10

                if type(a330) ~= "string" then
                    v340 = "level"
                else
                    v340 = a330
                end

                if v340 == "level" then
                    v341 = true
                elseif v340 ~= "firstWin" then
                    v342 = true
                else
                    v341 = true
                end

                if v341 and not state.InMatch() then
                    v342 = true
                end

                if v342 then
                    if v340 == "login" then
                        task.wait(1.2)
                    end

                    a13.Toast(toastFor(number, v340), "keys")
                end

                return true
            end
        end
    end)
}