local replicatedStorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local runService = game:GetService("RunService")
local shared = replicatedStorage:WaitForChild("Shared")
local v5 = "Signal"
local child = require(shared:WaitForChild(v5))
local childName = "Skins"
local child2 = require(shared:WaitForChild(childName))
local childName2 = "Weapons"
local child3 = require(shared:WaitForChild(childName2))
v5 = require(shared:WaitForChild("Wallet"))
local duplicateTickets = v5.DUPLICATE_TICKETS

return {
    Init = (function(a12)
        --[[
          name: Init
          line: 63
          upvalues:
            child2 (copy, index: 1)
            child (copy, index: 2)
            workspace (copy, index: 3)
            shared (copy, index: 4)
            child3 (copy, index: 5)
            duplicateTickets (copy, index: 6)
            replicatedStorage (copy, index: 7)
            runService (copy, index: 8)
        ]]
        local v13

        local function CrateProduct(a15, a16)
            --[[
              name: CrateProduct
              line: 327
            ]]
            local v17 = a16 and "_x3" or ""
            return "crate_" .. a15 .. v17
        end

        local state = a12.State
        local remotes = a12.Remotes
        local skins = {Data = child2, Changed = child.new(), KeysEarned = child.new(), RankNewChanged = child.new()}
        local v21 = nil
        a12.Skins = skins
        local v22 = nil

        local function cos()
            --[[
              name: cos
              line: 75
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
        end

        function skins.Keys()
            --[[
              name: Keys
              line: 85
              upvalues:
                state (copy, index: 1)
            ]]
            local v29 = state.Get("Keys")

            if type(v29) == "number" then
                return (math.max(0, (math.floor(v29))))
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

        local v33 = nil

        function skins.ShownKeys()
            --[[
              name: ShownKeys
              line: 94
              upvalues:
                v33 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            return v33 or skins.Keys()
        end

        function skins.HoldKeys(a34)
            --[[
              name: HoldKeys
              line: 97
              upvalues:
                v33 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            v33 = a34
            skins.Changed:Fire()
        end

        local v35 = {}

        function skins.Owns(skinKey)
            --[[
              name: Owns
              line: 104
              upvalues:
                v22 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            local cosmetics

            if v22 and type(skinKey) == "string" and v22.owned and v22.owned[skinKey] then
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
              line: 111
              upvalues:
                v35 (copy, index: 1)
                state (copy, index: 2)
                skins (copy, index: 3)
            ]]
            local v41 = v35[key]
            if v41 ~= nil then
                if type(v41) ~= "string" then
                    return nil
                end

                return v41
            end

            local cosmetics
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local v45 = cosmetics and type(cosmetics.equipped) == "table" and cosmetics.equipped[key] or nil

            if type(v45) == "string" and skins.Owns(v45) then
                return v45
            end

            return nil
        end

        function skins.Listed(a46)
            --[[
              name: Listed
              line: 122
              upvalues:
                child2 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v47 = {}

            for _, v49 in child2.ForWeapon(a46) do
                if skins.Obtainable(v49) or skins.Owns(v49.id) then
                    table.insert(v47, v49)
                end
            end

            return v47
        end

        function skins.Obtainable(a50)
            --[[
              name: Obtainable
              line: 133
              upvalues:
                skins (copy, index: 1)
                child2 (copy, index: 2)
            ]]
            if type(a50) ~= "table" then
                return false
            end

            if a50.crate and skins.ShopOn() then
                return child2.Crate(a50.crate) ~= nil
                    and not child2.CrateWithdrawn(a50.crate)
                    and skins.CrateState(a50.crate) == "open"
            end

            return child2.Obtainable(a50)
        end

        function skins.RankNew()
            --[[
              name: RankNew
              line: 145
              upvalues:
                v21 (ref,  index: 1)
                state (copy, index: 2)
                child2 (copy, index: 3)
            ]]
            local v51 = v21
            if v51 == nil then
                local cosmetics
                local profile = state.Profile
                local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

                if type(cosmetics2) ~= "table" then
                    cosmetics = nil
                else
                    cosmetics = cosmetics2
                end

                if not cosmetics or type(cosmetics.rankNew) ~= "table" then
                    v51 = {}
                else
                    v51 = cosmetics.rankNew
                end
            end

            local v55 = {}

            for _, v57 in v51 do
                if child2.Get(v57) then
                    table.insert(v55, v57)
                end
            end

            return v55
        end

        function skins.GunWins()
            --[[
              name: GunWins
              line: 160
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
              line: 165
              upvalues:
                child2 (copy, index: 1)
                state (copy, index: 2)
                skins (copy, index: 3)
            ]]
            local cosmetics
            local v63
            local v64 = child2.Challenge(challengeKey)
            if not v64 then
                return 0
            end

            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            if v64.kind ~= "gungame" then
                if not cosmetics or type(cosmetics.challenges) ~= "table" then
                    v63 = 0
                else
                    v63 = tonumber(cosmetics.challenges[challengeKey])
                    v63 = v63 or 0
                end
            else
                v63 = skins.GunWins()
            end

            return (math.clamp(math.floor((v63 or 0)), 0, v64.goal))
        end

        function skins.ChallengeDone(a67)
            --[[
              name: ChallengeDone
              line: 175
              upvalues:
                child2 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local v68 = child2.Challenge(a67)
            return v68 ~= nil and skins.Owns(v68.skin)
        end

        function skins.ChallengeStreak()
            --[[
              name: ChallengeStreak
              line: 180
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

        function skins.OwnedCount(a72)
            --[[
              name: OwnedCount
              line: 184
              upvalues:
                child2 (copy, index: 1)
                skins (copy, index: 2)
            ]]
            local count = 0
            local count2 = 0
            local v75 = {}

            if const v76 = a72 and child2.Crate(a72) then
                for _, skin in v76.skins do
                    if not child2.CrateWithdrawn(a72) or skins.Owns(skin) then
                        table.insert(v75, skin)
                    end
                end
            else
                for v79, skin in child2.SKINS do
                    if skins.Obtainable(skin) or skins.Owns(v79) then
                        table.insert(v75, v79)
                    end
                end
            end

            for _, v82 in v75 do
                count2 += 1

                if skins.Owns(v82) then
                    count += 1
                end
            end

            return count, count2
        end

        skins.Now = function()
            --[[
              name: now
              line: 211
              upvalues:
                workspace (copy, index: 1)
            ]]
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 212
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
              line: 218
              upvalues:
                state (copy, index: 1)
                workspace (copy, index: 2)
                child2 (copy, index: 3)
            ]]
            local cosmetics
            local v86
            local profile = state.Profile
            local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

            if type(cosmetics2) ~= "table" then
                cosmetics = nil
            else
                cosmetics = cosmetics2
            end

            local daily = cosmetics and cosmetics.daily

            if type(daily) == "table" and type(daily.items) == "table" and type(daily.endsAt) == "number" then
                local v90
                local success, serverTimeNow = pcall(
                    function()
                        --[[
                          line: 212
                          upvalues:
                            workspace (copy, index: 1)
                        ]]
                        return workspace:GetServerTimeNow()
                    end
                )

                if not success or type(serverTimeNow) ~= "number" then
                    v90 = os.time()
                else
                    v90 = serverTimeNow
                end

                if v90 < daily.endsAt + 5 then
                    return daily
                end
            end

            local day = child2.Day
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 212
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

            local day2 = day(v86)

            return {day = day2, items = child2.DailyPick(day2), endsAt = (day2 + 1) * 86400}
        end

        function skins.InDaily(target)
            --[[
              name: InDaily
              line: 228
              upvalues:
                skins (copy, index: 1)
            ]]
            return table.find(skins.Daily().items, target) ~= nil
        end

        function skins.DailyLeft()
            --[[
              name: DailyLeft
              line: 231
              upvalues:
                skins (copy, index: 1)
                workspace (copy, index: 2)
            ]]
            local v98
            local endsAt = skins.Daily().endsAt
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 212
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v98 = os.time()
            else
                v98 = serverTimeNow
            end

            return (math.max(0, endsAt - v98))
        end

        function skins.CanBuyKeys()
            --[[
              name: CanBuyKeys
              line: 234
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
              line: 247
              upvalues:
                v22 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            if type(mock) ~= "table" then
                v22 = nil
            else
                v22 = mock
            end

            skins.Changed:Fire()
        end

        function skins.Mock()
            --[[
              name: Mock
              line: 251
              upvalues:
                v22 (ref, index: 1)
            ]]
            return v22
        end

        local function prof()
            --[[
              name: prof
              line: 254
              upvalues:
                state (copy, index: 1)
            ]]
            local profile = state.Profile

            if type(profile) ~= "table" then
                return nil
            end

            return profile
        end

        local function count(a109: string, key: string)
            --[[
              name: count
              line: 258
              upvalues:
                v22 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            if v22 and type(v22[key]) == "number" then
                return v22[key]
            end

            local v111 = state.Get(a109)

            if type(v111) == "number" then
                return (math.max(0, (math.floor(v111))))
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
              line: 270
              upvalues:
                count (copy, index: 1)
            ]]
            return (count("Tickets", "tickets"))
        end

        local v115 = nil

        function skins.ShownTickets()
            --[[
              name: ShownTickets
              line: 275
              upvalues:
                v115 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            return v115 or skins.Tickets()
        end

        function skins.HoldTickets(a116)
            --[[
              name: HoldTickets
              line: 278
              upvalues:
                v115 (ref,  index: 1)
                skins (copy, index: 2)
            ]]
            v115 = a116
            skins.Changed:Fire()
        end

        function skins.ShopOn()
            --[[
              name: ShopOn
              line: 284
              upvalues:
                child2 (copy, index: 1)
                v22 (ref,  index: 2)
            ]]
            return child2.SHOP == true or child2.CRATES_ON == true or v22 ~= nil and v22.shop == true
        end

        local success, result = pcall(require, shared:WaitForChild("Wallet"))

        function skins.CratePrice(a119)
            --[[
              name: CratePrice
              line: 290
              upvalues:
                child2 (copy, index: 1)
                success (copy, index: 2)
                result (copy, index: 3)
            ]]
            local number
            local v121, v122 = false, false

            if const v123 = child2.Crate(a119) then
                number = tonumber(v123.tickets)

                if not number then
                    v121 = true
                end
            else
                v121 = true
            end

            if v121 then
                if success then
                    if type(result) ~= "table" then
                        v122 = true
                    else
                        number = tonumber(result.CRATE_TICKETS)

                        if not number then
                            v122 = true
                        end
                    end
                else
                    v122 = true
                end
            end

            if v122 then
                number = tonumber(child2.CRATE_TICKETS)
                number = number or 10
            end

            return (math.max(0, (math.floor(number))))
        end

        function skins.CanBuyCrates()
            --[[
              name: CanBuyCrates
              line: 300
              upvalues:
                v22 (ref,  index: 1)
                state (copy, index: 2)
                a12 (copy, index: 3)
            ]]
            local cosmetics

            if v22 then
                return v22.robux ~= false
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

            return a12.Economy ~= nil and a12.Economy.DropsAllowed() == true
        end

        local v127 = {longnight = {name = "LONG NIGHT CRATE", blurb = "Winter skins: birch, bone, rime ice and the Winter Wolf", accent = Color3.fromRGB(150, 200, 245)}, hearthfire = {name = "HEARTHFIRE CRATE", blurb = "The yule fires: warm wood, red wool, brass bells, ember glow", accent = Color3.fromRGB(236, 118, 62)}, aurora = {name = "AURORA CRATE", blurb = "Spirits of the northern lights: night blue, aurora green, star metal", accent = Color3.fromRGB(120, 214, 186)}}

        function skins.CrateLook(id: string)
            --[[
              name: CrateLook
              line: 317
              upvalues:
                child2 (copy, index: 1)
                v127 (copy, index: 2)
            ]]
            local v129
            local v130 = child2.Crate(id)
            local v131 = v127[id] or {}
            local v132 = false
            local v133 = {id = id}

            if v130 then
                v129 = v130.name

                if not v129 then
                    v132 = true
                end
            else
                v132 = true
            end

            if v132 then
                v129 = v131.name
                v129 = v129 or string.upper(id) .. " CRATE"
            end

            v133.name = v129
            v133.accent = v130 and v130.accent or v131.accent or Color3.fromRGB(255, 150, 60)
            v133.blurb = v130 and v130.blurb or v131.blurb or ""

            return v133
        end

        skins.CrateProduct = CrateProduct
        local v134 = nil

        if const season = shared:FindFirstChild("Season") then
            if season:IsA("ModuleScript") then
                local success2, result2 = pcall(require, season)

                if not success2 or type(result2) ~= "table" then
                    v13 = nil
                else
                    v13 = result2
                end
            else
                v13 = v134
            end
        else
            v13 = v134
        end

        local v138 = {id = "s1", name = "LONG NIGHT", days = 35, crates = {{id = "longnight", at = 0}, {id = "hearthfire", at = 0}, {id = "aurora", at = 604800}}}

        local function fallbackStart()
            --[[
              name: fallbackStart
              line: 346
              upvalues:
                workspace (copy, index: 1)
                v22 (ref,  index: 2)
                child2 (copy, index: 3)
            ]]
            local seasonStart = workspace:GetAttribute("SeasonStart")

            if type(seasonStart) == "number" then
                return seasonStart
            end

            local v141

            if v22 and type(v22.start) == "number" then
                return v22.start
            end

            local day = child2.Day
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 212
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v141 = os.time()
            else
                v141 = serverTimeNow
            end

            return day(v141) * 86400
        end

        function skins.Season()
            --[[
              name: Season
              line: 357
              upvalues:
                v13 (ref,  index: 1)
                workspace (copy, index: 2)
                v22 (ref,  index: 3)
                child2 (copy, index: 4)
                v138 (copy, index: 5)
            ]]
            local v145

            if v13 and type(v13.Get) == "function" then
                local success, result = pcall(v13.Get)

                if success and type(result) == "table" then
                    return result
                end
            end

            local seasonStart = workspace:GetAttribute("SeasonStart")

            if type(seasonStart) ~= "number" then
                if not v22 or type(v22.start) ~= "number" then
                    local v149
                    local day = child2.Day
                    local success, serverTimeNow = pcall(
                        function()
                            --[[
                              line: 212
                              upvalues:
                                workspace (copy, index: 1)
                            ]]
                            return workspace:GetServerTimeNow()
                        end
                    )

                    if not success or type(serverTimeNow) ~= "number" then
                        v149 = os.time()
                    else
                        v149 = serverTimeNow
                    end

                    v145 = day(v149) * 86400
                else
                    v145 = v22.start
                end
            else
                v145 = seasonStart
            end

            return {id = v138.id, name = v138.name, startsAt = v145, endsAt = v145 + (v138.days * 86400)}
        end

        function skins.SeasonLeft()
            --[[
              name: SeasonLeft
              line: 367
              upvalues:
                skins (copy, index: 1)
                workspace (copy, index: 2)
            ]]
            local v153
            local number = tonumber(skins.Season().endsAt) or 0
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 212
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v153 = os.time()
            else
                v153 = serverTimeNow
            end

            return (math.max(0, number - v153))
        end

        function skins.SeasonCrates()
            --[[
              name: SeasonCrates
              line: 374
              upvalues:
                skins (copy, index: 1)
                workspace (copy, index: 2)
                v22 (ref,  index: 3)
                child2 (copy, index: 4)
                v138 (copy, index: 5)
                v13 (ref,  index: 6)
            ]]
            local crates
            local v158
            local v159, state
            local v161 = skins.Season()

            if type(v161.crates) ~= "table" then
                crates = nil
            else
                crates = v161.crates
            end

            local v162 = tonumber(v161.startsAt)
            if not v162 then
                local seasonStart = workspace:GetAttribute("SeasonStart")

                if type(seasonStart) ~= "number" then
                    if not v22 or type(v22.start) ~= "number" then
                        local v164
                        local day = child2.Day
                        local success, serverTimeNow = pcall(
                            function()
                                --[[
                                  line: 212
                                  upvalues:
                                    workspace (copy, index: 1)
                                ]]
                                return workspace:GetServerTimeNow()
                            end
                        )

                        if not success or type(serverTimeNow) ~= "number" then
                            v164 = os.time()
                        else
                            v164 = serverTimeNow
                        end

                        v162 = day(v164) * 86400
                    else
                        v162 = v22.start
                    end
                else
                    v162 = seasonStart
                end
            end

            local v168 = {}
            local success, serverTimeNow = pcall(
                function()
                    --[[
                      line: 212
                      upvalues:
                        workspace (copy, index: 1)
                    ]]
                    return workspace:GetServerTimeNow()
                end
            )

            if not success or type(serverTimeNow) ~= "number" then
                v158 = os.time()
            else
                v158 = serverTimeNow
            end

            local crates2 = crates or v138.crates
            v159 = v168

            for _, crate in crates2 do
                local id = crate.id
                local v175 = if crates then tonumber(crate.at) or v162 else v162 + crate.at

                if child2.CrateWithdrawn(id) then
                    if const v176 = child2.Crate(id) then
                        if not v176.disabled then
                            continue
                        end

                        if v176.retired then
                            continue
                        end

                        local v177 = {state = "soon", teaser = true, id = id, opensAt = if v158 < v175 then v175 else nil}
                        table.insert(v159, v177)
                    end
                else
                    local v178 = not (v175 <= v158) and "soon" or "open"
                    local success2, result, v181
                    local v182 = false
                    local v183 = v175

                    if v13 and type(v13.CrateState) == "function" then
                        success2, result, v181 = pcall(v13.CrateState, id, v158)

                        if success2 then
                            if result == "open" then
                                v182 = true
                            elseif result == "soon" then
                                v182 = true
                            end
                        end
                    end

                    if v182 then
                        v183 = tonumber(v181) or v175
                        v178 = result
                    end

                    if v22 and type(v22.states) == "table" and v22.states[id] then
                        state = v22.states[id]

                        if state ~= "soon" then
                            v178 = state
                        elseif not (v183 <= v158) then
                            v178 = state
                        else
                            v183 = (v158 + 518400) + 18000 + 1234
                            v178 = state
                        end
                    end

                    table.insert(v159, {id = id, state = v178, opensAt = v183})
                end
            end

            return v159
        end

        function skins.CrateState(a184)
            --[[
              name: CrateState
              line: 408
              upvalues:
                skins (copy, index: 1)
                child2 (copy, index: 2)
            ]]
            for _, v186 in skins.SeasonCrates() do
                if v186.id == a184 then
                    if v186.teaser then
                        return "off", nil
                    end

                    return v186.state, v186.opensAt
                end
            end

            local v187 = child2.CrateState(a184)
            local v188 = v187 ~= "open" and v187 ~= "soon" and "off" or v187

            return v188, nil
        end

        function skins.SourceOf(a189)
            --[[
              name: SourceOf
              line: 423
              upvalues:
                child2 (copy, index: 1)
            ]]
            if type(a189) ~= "table" then
                return "other"
            end

            if a189.reward == "rank" then
                return "rank"
            end

            if child2.ChallengeFor(a189.id) then
                return "challenge"
            end

            if a189.crate then
                return "crate"
            end

            return "other"
        end

        local function newSkinText(a191)
            --[[
              name: newSkinText
              line: 438
              upvalues:
                a12 (copy, index: 1)
                child3 (copy, index: 2)
            ]]
            local loc = a12.Loc

            local function T(a194)
                --[[
                  name: T
                  line: 440
                  upvalues:
                    loc (copy, index: 1)
                ]]
                if loc then
                    return (loc.T(a194))
                end

                return a194
            end

            local v195 = child3.Get(a191.weapon)
            local stringFormat = string.format
            local formatString = "%s  ·  %s %s"
            local v198 = not loc and "NEW SKIN" or loc.T("NEW SKIN")
            local uppercaseText = string.upper(a191.name)
            local stringUpper = string.upper
            local v201 = v195 and v195.name or a191.weapon
            local uppercaseText2 = stringUpper(v201)
            local v203 = if loc then loc.T(uppercaseText2) else uppercaseText2

            return stringFormat(formatString, v198, uppercaseText, v203)
        end

        skins.CrateResults = child.new()
        skins.ResultsHandler = nil

        local function onResults(a205)
            --[[
              name: onResults
              line: 451
              upvalues:
                child2 (copy, index: 1)
                a12 (copy, index: 2)
                skins (copy, index: 3)
                newSkinText (copy, index: 4)
            ]]
            if type(a205) ~= "table" or type(a205.results) ~= "table" then
                return
            end

            local crate

            if type(a205.crate) ~= "string" then
                crate = ""
            else
                crate = a205.crate
            end

            local v207 = {}

            for _, result in a205.results do
                if type(result) == "table" and child2.Get(result.skin) then
                    table.insert(v207, result)
                end
            end

            if a12.Economy and a12.Economy.ClearPending then
                a12.Economy.ClearPending("crate_")
            end

            skins.Changed:Fire()

            if #v207 == 0 then
                return
            end

            skins.CrateResults:Fire(crate, v207)
            local resultsHandler = skins.ResultsHandler

            if resultsHandler and resultsHandler(crate, v207) then
                return
            end

            for _, v212 in v207 do
                local v213 = child2.Get(v212.skin)
                a12.Toast(newSkinText(v213), "success")
            end
        end

        skins.OnResults = onResults

        if a12.Economy and a12.Economy.Event then
            a12.Economy.Event:Connect(
                function(a214, a215)
                    --[[
                      line: 481
                      upvalues:
                        onResults (copy, index: 1)
                    ]]
                    if a214 == "CrateOpened" then
                        onResults(a215)
                    end
                end
            )
        end

        local busy = 0

        function skins.Busy()
            --[[
              name: Busy
              line: 490
              upvalues:
                busy (ref, index: 1)
            ]]
            return 0 < busy
        end

        local function invoke(...)
            --[[
              name: invoke
              line: 493
              upvalues:
                busy (ref,  index: 1)
                remotes (copy, index: 2)
                state (copy, index: 3)
            ]]
            busy += 1
            local v218, v219, v220 = remotes.Invoke("SkinAction", ...)
            busy -= 1

            if not v218 then
                return false, (tostring((v219 or "Server unavailable")))
            end

            if v219 == true then
                task.delay(0.6, state.Refresh)
                return true, v220
            end

            local v221 = false

            if type(v220) ~= "string" then
                return v221, "Try again"
            end

            return v221, v220
        end

        local random = Random.new()

        function skins.Open(a223)
            --[[
              name: Open
              line: 510
              upvalues:
                v22 (ref,  index: 1)
                skins (copy, index: 2)
                child2 (copy, index: 3)
                random (copy, index: 4)
                duplicateTickets (copy, index: 5)
                invoke (copy, index: 6)
            ]]
            if not v22 then
                local v224, v225 = invoke("Open", a223, "tickets")

                if v224 and type(v225) ~= "table" then
                    return false, "Try again"
                end

                return v224, v225
            end

            task.wait(0.25)
            local v226 = skins.CratePrice(a223)

            if (v22.tickets or 0) < v226 then
                return false, "Not enough tickets"
            end

            local skin = child2.Roll(a223, random)
            local v228 = child2.Get(skin)
            if not v228 then
                return false, "That crate isn't available"
            end

            local v229 = v22
            v229.tickets -= v226
            local v230 = v22
            local v231 = v22.owned or {}
            v230.owned = v231
            local duplicate = v22.owned[skin] == true
            v22.owned[skin] = true
            local refund = not duplicate and 0 or duplicateTickets[v228.rarity] or 1
            local v234 = v22
            v234.tickets += refund
            skins.Changed:Fire()

            return true, {refundKind = "tickets", skin = skin, rarity = v228.rarity, duplicate = duplicate, refund = refund, tickets = v22.tickets}
        end

        function skins.Buy(a235)
            --[[
              name: Buy
              line: 537
              upvalues:
                invoke (copy, index: 1)
            ]]
            return invoke("Buy", a235)
        end

        function skins.BuyCrate(crate, a237)
            --[[
              name: BuyCrate
              line: 542
              upvalues:
                v22 (ref,  index: 1)
                child2 (copy, index: 2)
                random (copy, index: 3)
                duplicateTickets (copy, index: 4)
                onResults (copy, index: 5)
                skins (copy, index: 6)
                a12 (copy, index: 7)
            ]]
            if v22 then
                task.delay(
                    0.6,
                    function()
                        --[[
                          line: 544
                          upvalues:
                            a237 (copy, index: 1)
                            child2 (copy, index: 2)
                            crate (copy, index: 3)
                            random (copy, index: 4)
                            v22 (ref,  index: 5)
                            duplicateTickets (copy, index: 6)
                            onResults (copy, index: 7)
                        ]]
                        local results = {}
                        local v239 = a237 and 3 or 1

                        for _ = 1, v239 do
                            local skin = child2.Roll(crate, random)

                            if const v242 = child2.Get(skin) then
                                local v243 = v22
                                local v244 = v22.owned or {}
                                v243.owned = v244
                                local duplicate = v22.owned[skin] == true
                                v22.owned[skin] = true
                                local v246 = {refundKind = "tickets", skin = skin, rarity = v242.rarity, duplicate = duplicate, refund = if duplicate then duplicateTickets[v242.rarity]
                                    or 1 else 0}
                                table.insert(results, v246)
                            end
                        end

                        onResults({crate = crate, results = results})
                    end
                )

                return true
            end

            if skins.CanBuyCrates() and a12.Economy then
                return a12.Economy.Buy(skins.CrateProduct(crate, a237))
            end

            return false
        end

        function skins.MarkRankSeen()
            --[[
              name: MarkRankSeen
              line: 566
              upvalues:
                v21 (ref,  index: 1)
                skins (copy, index: 2)
                invoke (copy, index: 3)
            ]]
            v21 = {}
            skins.RankNewChanged:Fire()
            task.spawn(invoke, "RankSeen")
        end

        function skins.Equip(key, value)
            --[[
              name: Equip
              line: 572
              upvalues:
                v35 (copy, index: 1)
                skins (copy, index: 2)
                invoke (copy, index: 3)
            ]]
            local v249 = v35[key]
            v35[key] = value
            skins.Changed:Fire()
            local v250, v251 = invoke("Equip", key, value)
            if not v250 then
                v35[key] = v249
                skins.Changed:Fire()

                return false, v251
            end

            return true, nil
        end

        state.ProfileChanged:Connect(
            function()
                --[[
                  line: 586
                  upvalues:
                    state (copy, index: 1)
                    v35 (copy, index: 2)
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

                local v255 = cosmetics and type(cosmetics.equipped) == "table" and cosmetics.equipped or {}

                for v256, v257 in v35 do
                    local v258 = v255[v256]

                    if v257 == false and v258 == nil or v258 == v257 then
                        v35[v256] = nil
                    end
                end

                skins.Changed:Fire()
            end
        )

        state.AttrChanged:Connect(
            function(a259)
                --[[
                  line: 597
                  upvalues:
                    skins (copy, index: 1)
                ]]
                if a259 == "Keys" or a259 == "Tickets" then
                    skins.Changed:Fire()
                end
            end
        )

        local function toastFor(a261, a262)
            --[[
              name: toastFor
              line: 604
              upvalues:
                state (copy, index: 1)
                child2 (copy, index: 2)
            ]]
            local cosmetics
            local number

            if a262 == "level" then
                return string.format("+%d KEYS  ·  LEVEL UP", a261)
            end

            if a262 == "firstWin" then
                return string.format("+%d KEYS  ·  FIRST WIN", a261)
            end

            if a262 ~= "login" then
                return string.format("+%d KEYS", a261)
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
                return string.format("DAILY LOGIN  ·  +%d KEYS", a261)
            end

            local loginLength = #child2.KEYS.login

            return string.format("DAY %d LOGIN  ·  +%d KEYS", ((number - 1) % loginLength) + 1, a261)
        end

        local function showToast(flooredValue: number, a270)
            --[[
              name: showToast
              line: 621
              upvalues:
                state (copy, index: 1)
                a12 (copy, index: 2)
                toastFor (copy, index: 3)
            ]]
            if (a270 == "level" or a270 == "firstWin") and state.InMatch() then
                return
            end

            if a270 == "login" then
                task.wait(1.2)
            end

            a12.Toast(toastFor(flooredValue, a270), "keys")
        end

        skins.ToastFor = toastFor

        remotes.On(
            "SkinEvent",
            function(a271, a272)
                --[[
                  line: 632
                  upvalues:
                    v21 (ref,  index: 1)
                    skins (copy, index: 2)
                    onResults (copy, index: 3)
                    child2 (copy, index: 4)
                    state (copy, index: 5)
                    a12 (copy, index: 6)
                    newSkinText (copy, index: 7)
                    showToast (copy, index: 8)
                ]]
                if a271 == "RankSkins" and type(a272) == "table" and type(a272.skins) == "table" then
                    v21 = {}

                    for _, skin in a272.skins do
                        if type(skin) == "string" then
                            table.insert(v21, skin)
                        end
                    end

                    skins.Changed:Fire()
                    skins.RankNewChanged:Fire()

                    return
                end

                if a271 == "Opened" then
                    onResults(a272)
                    return
                end

                if a271 == "Unlock" and type(a272) == "table" then
                    local v275 = child2.Get(a272.skin)

                    if v275 and a272.reason == "pass" then
                        skins.Changed:Fire()
                        return
                    end

                    if v275 then
                        skins.Changed:Fire()
                        local taskDelay = task.delay
                        local v277 = state.InMatch() and 6 or 0.5
                        taskDelay(
                            v277,
                            function()
                                --[[
                                  line: 656
                                  upvalues:
                                    a12 (copy, index: 1)
                                    newSkinText (copy, index: 2)
                                    v275 (copy, index: 3)
                                ]]
                                a12.Toast(newSkinText(v275), "success")
                            end
                        )
                    end

                    return
                end

                if a271 ~= "Keys" or type(a272) ~= "table" then
                    return
                end

                local reason
                local flooredValue = math.floor((tonumber(a272.amount) or 0))

                if type(a272.reason) ~= "string" then
                    reason = "dev"
                else
                    reason = a272.reason
                end

                if reason == "pack" and a12.Economy and a12.Economy.ClearPending then
                    a12.Economy.ClearPending("keys_")
                end

                local keysEarned = skins.KeysEarned
                local v281 = tonumber(a272.keys) or skins.Keys()
                keysEarned:Fire(flooredValue, reason, v281)
                skins.Changed:Fire()

                if 0 < flooredValue then
                    task.spawn(showToast, flooredValue, reason)
                end
            end
        )

        local contentProvider = game:GetService("ContentProvider")
        local v283 = {}

        local function warm()
            --[[
              name: warm
              line: 684
              upvalues:
                replicatedStorage (copy, index: 1)
                state (copy, index: 2)
                child2 (copy, index: 3)
                v283 (copy, index: 4)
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
            local v290 = child2.CHALLENGES or {}

            for _, v292 in v290 do
                table.insert(childNames, v292.skin)
            end

            if type(cosmetics.equipped) == "table" then
                for _, v294 in cosmetics.equipped do
                    if type(v294) == "string" then
                        table.insert(childNames, v294)
                    end
                end
            end

            local v295 = {}

            for _, childName in childNames do
                local child = skinLooks:FindFirstChild(childName)

                if child and not v283[childName] then
                    v283[childName] = true
                    table.insert(v295, child)
                end
            end

            if 0 < #v295 then
                task.spawn(
                    function()
                        --[[
                          line: 710
                          upvalues:
                            contentProvider (copy, index: 1)
                            v295 (copy, index: 2)
                        ]]
                        pcall(contentProvider.PreloadAsync, contentProvider, v295)
                    end
                )
            end
        end

        task.delay(4, warm)
        skins.Changed:Connect(
            function()
                --[[
                  line: 716
                  upvalues:
                    warm (copy, index: 1)
                ]]
                task.defer(warm)
            end
        )

        if runService:IsStudio() then
            a12.Debug.skins = function(a299, a300, a301)
                --[[
                  line: 722
                  upvalues:
                    state (copy, index: 1)
                    a12 (copy, index: 2)
                    toastFor (copy, index: 3)
                    skins (copy, index: 4)
                    v22 (ref,  index: 5)
                    busy (ref,  index: 6)
                ]]
                if a299 ~= "toast" then
                    local cosmetics
                    local profile = state.Profile
                    local cosmetics2 = type(profile) == "table" and profile.cosmetics or nil

                    if type(cosmetics2) ~= "table" then
                        cosmetics = nil
                    else
                        cosmetics = cosmetics2
                    end

                    local parts = {}
                    local v306 = cosmetics and cosmetics.skins or {}

                    for v307 in v306 do
                        table.insert(parts, v307)
                    end

                    table.sort(parts)
                    local v308 = {hasData = skins.HasData(), keys = skins.Keys(), shown = skins.ShownKeys(), owned = table.concat(parts, ","), daily = table.concat(skins.Daily().items, ","), dailyLeft = math.floor((skins.DailyLeft())), canBuyKeys = skins.CanBuyKeys(), tickets = skins.Tickets(), shopOn = skins.ShopOn()}
                    local mock = v22 ~= nil
                    v308.mock = mock
                    v308.busy = busy

                    return v308
                end

                local v310
                local v311, v312 = false, false
                local number = tonumber(a301) or 10

                if type(a300) ~= "string" then
                    v310 = "level"
                else
                    v310 = a300
                end

                if v310 == "level" then
                    v311 = true
                elseif v310 ~= "firstWin" then
                    v312 = true
                else
                    v311 = true
                end

                if v311 and not state.InMatch() then
                    v312 = true
                end

                if v312 then
                    if v310 == "login" then
                        task.wait(1.2)
                    end

                    a12.Toast(toastFor(number, v310), "keys")
                end

                return true
            end
        end
    end)
}