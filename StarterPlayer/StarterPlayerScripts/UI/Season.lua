local replicatedStorage = game:GetService("ReplicatedStorage")
local shared = replicatedStorage:WaitForChild("Shared")
local Signal = require(shared:WaitForChild("Signal"))
local Season = require(shared:WaitForChild("Season"))

return {
    Init = (function(a5)
        --[[
          name: Init
          line: 40
          upvalues:
            Season (copy, index: 1)
            Signal (copy, index: 2)
        ]]
        local state = a5.State
        local remotes = a5.Remotes
        local season3 = {Data = Season, Changed = Signal.new(), Gained = Signal.new(), PremiumBought = Signal.new(), ClaimDone = Signal.new()}
        a5.Season = season3
        local values = nil

        local function toSet(a11)
            --[[
              name: toSet
              line: 51
            ]]
            local v12 = {}

            if type(a11) == "table" then
                for v13, v14 in a11 do
                    local v15

                    if type(v14) == "number" then
                        v15 = v14
                    else
                        v15 = if v14 == true then tonumber(v13) else nil
                    end

                    if v15 then
                        v12[v15] = true
                    end
                end
            end

            return v12
        end

        local v16 = nil
        local v17 = nil

        local function rec()
            --[[
              name: rec
              line: 65
              upvalues:
                values (ref,  index: 1)
                state (copy, index: 2)
                v17 (ref,  index: 3)
                v16 (ref,  index: 4)
                toSet (copy, index: 5)
            ]]
            local v19 = values
            if not v19 then
                local profile = state.Profile
                v19 = type(profile) == "table" and profile.season or nil
            end

            if type(v19) ~= "table" then
                return nil
            end

            if v19 ~= v17 then
                v17 = v19
                local v21 = {xp = math.max(0, (math.floor((tonumber(v19.xp) or 0)))), premium = v19.premium == true, boost = math.max(0, (math.floor((tonumber(v19.boost)
                    or 0)))), seen = math.max(1, (math.floor((tonumber(v19.seen) or 1)))), bonusDay = math.floor((tonumber(v19.bonusDay)
                    or 0)), bonusN = math.max(0, (math.floor((tonumber(v19.bonusN) or 0))))}
                local free = type(v19.claimed) == "table" and v19.claimed.free
                v21.free = toSet(free)
                local premium = type(v19.claimed) == "table" and v19.claimed.premium
                v21.prem = toSet(premium)
                v16 = v21
            end

            return v16
        end

        function season3.HasData()
            --[[
              name: HasData
              line: 90
              upvalues:
                rec (copy, index: 1)
            ]]
            return rec() ~= nil
        end

        function season3.Xp()
            --[[
              name: Xp
              line: 93
              upvalues:
                rec (copy, index: 1)
            ]]
            return if const v24 = rec() then v24.xp else 0
        end

        function season3.Level()
            --[[
              name: Level
              line: 97
              upvalues:
                Season (copy, index: 1)
                season3 (copy, index: 2)
            ]]
            return Season.LevelOf(season3.Xp())
        end

        function season3.Premium()
            --[[
              name: Premium
              line: 100
              upvalues:
                rec (copy, index: 1)
            ]]
            local v25 = rec()
            return v25 ~= nil and v25.premium
        end

        function season3.Boost()
            --[[
              name: Boost
              line: 104
              upvalues:
                rec (copy, index: 1)
            ]]
            return if const v26 = rec() then v26.boost else 0
        end

        function season3.BonusLeft()
            --[[
              name: BonusLeft
              line: 108
              upvalues:
                Season (copy, index: 1)
                rec (copy, index: 2)
            ]]
            return Season.BonusLeft((rec())), Season.XP.bonusMatches
        end

        function season3.BonusResetsIn()
            --[[
              name: BonusResetsIn
              line: 111
              upvalues:
                Season (copy, index: 1)
            ]]
            return Season.BonusResetsIn()
        end

        function season3.Seen()
            --[[
              name: Seen
              line: 114
              upvalues:
                rec (copy, index: 1)
            ]]
            return if const v27 = rec() then v27.seen else 1
        end

        function season3.Progress()
            --[[
              name: Progress
              line: 118
              upvalues:
                Season (copy, index: 1)
                season3 (copy, index: 2)
            ]]
            return Season.Progress(season3.Xp())
        end

        function season3.Fraction()
            --[[
              name: Fraction
              line: 121
              upvalues:
                Season (copy, index: 1)
                season3 (copy, index: 2)
            ]]
            local v28, v29 = Season.Progress(season3.Xp())

            if 0 < v29 then
                return (math.clamp(v28 / v29, 0, 1))
            end

            return 1
        end

        local v30 = {free = {}, premium = {}}

        function season3.Claimed(a31, key)
            --[[
              name: Claimed
              line: 127
              upvalues:
                rec (copy, index: 1)
                v30 (ref,  index: 2)
            ]]
            local v33 = rec()
            if not v33 then
                return false
            end

            local v34 = if a31 == "premium" then v30.premium else v30.free

            if v34[key] then
                return true
            end

            local v35 = if a31 == "premium" then v33.prem else v33.free

            return v35[key] == true
        end

        local function view()
            --[[
              name: view
              line: 138
              upvalues:
                rec (copy, index: 1)
                v30 (ref,  index: 2)
            ]]
            local v37 = rec()
            if not v37 then
                return nil
            end

            local free = table.clone(v37.free)
            local premium = table.clone(v37.prem)

            for valueKey in v30.free do
                free[valueKey] = true
            end

            for valueKey in v30.premium do
                premium[valueKey] = true
            end

            return {xp = v37.xp, premium = v37.premium, claimed = {free = free, premium = premium}}
        end

        function season3.Claimable(a42, a43)
            --[[
              name: Claimable
              line: 152
              upvalues:
                Season (copy, index: 1)
                view (copy, index: 2)
            ]]
            return Season.Claimable(view(), a42, a43)
        end

        function season3.Pending()
            --[[
              name: Pending
              line: 155
              upvalues:
                Season (copy, index: 1)
                view (copy, index: 2)
            ]]
            return Season.Pending((view()))
        end

        function season3.PendingCount()
            --[[
              name: PendingCount
              line: 158
              upvalues:
                season3 (copy, index: 1)
            ]]
            return #season3.Pending()
        end

        function season3.Reached(a44)
            --[[
              name: Reached
              line: 161
              upvalues:
                season3 (copy, index: 1)
            ]]
            return a44 <= season3.Level()
        end

        function season3.Phase()
            --[[
              name: Phase
              line: 164
              upvalues:
                Season (copy, index: 1)
                state (copy, index: 2)
            ]]
            local flooredValue
            local phase = Season.Phase

            if state.Now then
                flooredValue = math.floor((state.Now()))
                flooredValue = flooredValue or nil
            else
                flooredValue = nil
            end

            return phase(flooredValue)
        end

        function season3.TimeLeft()
            --[[
              name: TimeLeft
              line: 167
              upvalues:
                Season (copy, index: 1)
            ]]
            return Season.TimeLeft()
        end

        function season3.StartsIn()
            --[[
              name: StartsIn
              line: 170
              upvalues:
                Season (copy, index: 1)
            ]]
            return (math.max(0, Season.StartsAt() - os.time()))
        end

        local v47 = 0

        function season3.MarkSeen(a48: number)
            --[[
              name: MarkSeen
              line: 174
              upvalues:
                values (ref,  index: 1)
                v17 (ref,  index: 2)
                season3 (copy, index: 3)
                v47 (ref,  index: 4)
                remotes (copy, index: 5)
            ]]
            if values then
                values.seen = math.max((tonumber(values.seen) or 1), a48)
                v17 = nil

                return
            end

            if a48 <= math.max(season3.Seen(), v47) then
                return
            end

            v47 = a48
            task.spawn(
                function()
                    --[[
                      line: 184
                      upvalues:
                        remotes (copy, index: 1)
                        a48 (copy, index: 2)
                    ]]
                    remotes.Invoke("SeasonAction", "Seen", a48)
                end
            )
        end

        local v49 = {"crossbow", "short_bow", "spear", "bronze_sword"}

        local function mockResult(a51)
            --[[
              name: mockResult
              line: 190
              upvalues:
                Season (copy, index: 1)
                v49 (copy, index: 2)
                a5 (copy, index: 3)
            ]]
            local paid = {}
            local total = 0
            local total2 = 0

            for _, v56 in a51 do
                if const v57 = Season.Resolve(Season.Reward(v56.level, v56.track)) then
                    table.insert(paid, {level = v56.level, track = v56.track, reward = {kind = v57.kind, amount = v57.amount, id = v57.id}})

                    if v57.kind == "shards" then
                        total += v57.amount or 0
                    elseif v57.kind == "tickets" then
                        total2 += v57.amount or 0
                    end
                end
            end

            local stacks = {}
            local endIndex = not (0 < total) and 0
                or math.clamp(math.ceil(total / Season.SHARD_STACK), 1, Season.SHARD_STACKS_MAX)

            for index = 1, endIndex do
                local v61 = total // endIndex
                local v62 = not (index <= total % endIndex) and 0 or 1
                local shards = v61 + v62
                table.insert(stacks, {before = 2, need = 20, levelBefore = 1, level = 1, unlocked = false, item = v49[index], shards = shards, after = shards + 2, ready = 20 <= (shards + 2)})
            end

            local ticketsBefore = a5.Wallet and a5.Wallet.Tickets() or 0

            return {overflow = 0, pending = 0, paid = paid, stacks = stacks, tickets = total2, ticketsBefore = ticketsBefore, ticketsAfter = ticketsBefore + total2}
        end

        local claiming = false

        function season3.Claiming()
            --[[
              name: Claiming
              line: 213
              upvalues:
                claiming (ref, index: 1)
            ]]
            return claiming
        end

        function season3.Claim(level, a67)
            --[[
              name: Claim
              line: 216
              upvalues:
                claiming (ref,  index: 1)
                season3 (copy, index: 2)
                a5 (copy, index: 3)
                values (ref,  index: 4)
                mockResult (copy, index: 5)
                remotes (copy, index: 6)
                v30 (ref,  index: 7)
            ]]
            local v68

            if claiming then
                return false
            end

            local v69 = {}

            if level == nil or level == "all" then
                v68 = season3.Pending()
            elseif type(level) ~= "number" then
                v68 = v69
            else
                local v70 = a67 and {a67} or {"free", "premium"}

                for _, track in v70 do
                    if season3.Claimable(track, level) then
                        table.insert(v69, {level = level, track = track})
                    end
                end

                v68 = v69
            end

            if #v68 == 0 then
                return false
            end

            claiming = true
            season3.Changed:Fire()
            local wallet = a5.Wallet

            if wallet and wallet.Hold then
                wallet.Hold("tickets", wallet.Tickets())
            end

            local function release()
                --[[
                  name: release
                  line: 241
                  upvalues:
                    wallet (copy, index: 1)
                ]]
                if wallet and wallet.Hold then
                    wallet.Hold("tickets", nil)
                end
            end

            task.spawn(
                function()
                    --[[
                      line: 246
                      upvalues:
                        values (ref,  index: 1)
                        mockResult (copy, index: 2)
                        v68 (ref,  index: 3)
                        remotes (copy, index: 4)
                        level (copy, index: 5)
                        a67 (copy, index: 6)
                        claiming (ref,  index: 7)
                        wallet (copy, index: 8)
                        a5 (copy, index: 9)
                        season3 (copy, index: 10)
                        v30 (ref,  index: 11)
                        release (copy, index: 12)
                    ]]
                    local v75, v76

                    if values then
                        v75 = true
                        v76 = mockResult(v68)
                    else
                        local invoke = remotes.Invoke
                        local v78 = level == nil and "all" or level
                        local v79, v80, v81 = invoke("SeasonAction", "Claim", v78, a67)
                        v75 = (v79 == true) and (v80 == true)

                        if v75 then
                            v76 = v81
                        elseif type(v81) ~= "string" then
                            v76 = v79 and "Try again" or "Server unavailable"
                        else
                            v76 = v81
                        end
                    end

                    claiming = false

                    if v75 and type(v76) == "table" then
                        local v82

                        if type(v76.paid) ~= "table" then
                            v82 = {}
                        else
                            v82 = v76.paid
                        end

                        for _, v84 in v82 do
                            local v85 = if v84.track == "premium" then v30.premium else v30.free

                            if const number = tonumber(v84.level) then
                                v85[number] = true
                            end
                        end

                        local v87, v88 = false, false
                        season3.ClaimDone:Fire(v76)
                        season3.Changed:Fire()

                        if type(v76.paid) == "table" and #v76.paid ~= 0 then
                            if const dropReveal = a5.DropReveal then
                                if dropReveal.PlayPass then
                                    if dropReveal.PlayPass(v76, {onDone = release}) then
                                        v88 = true
                                    else
                                        v87 = true
                                    end
                                else
                                    v87 = true
                                end
                            else
                                v87 = true
                            end
                        end

                        if v87 then
                            if wallet and wallet.Hold then
                                wallet.Hold("tickets", nil)
                            end

                            v88 = true
                        end

                        if v88 then
                            return
                        end

                        if wallet and wallet.Hold then
                            wallet.Hold("tickets", nil)
                        end

                        return
                    end

                    if wallet and wallet.Hold then
                        wallet.Hold("tickets", nil)
                    end

                    a5.Toast(tostring((v76 or "Try again")), "error")
                    season3.Changed:Fire()
                end
            )

            return true
        end

        local function key()
            --[[
              name: key
              line: 283
              upvalues:
                Season (copy, index: 1)
            ]]
            return Season.CURRENT.premiumProduct
        end

        function season3.BuyPremium()
            --[[
              name: BuyPremium
              line: 286
              upvalues:
                season3 (copy, index: 1)
                values (ref,  index: 2)
                v17 (ref,  index: 3)
                a5 (copy, index: 4)
                Season (copy, index: 5)
            ]]
            if season3.Premium() then
                return false
            end

            if values then
                values.premium = true
                v17 = nil
                season3.Changed:Fire()
                season3.PremiumBought:Fire({rewards = {}})

                return true
            end

            local economy = a5.Economy

            return economy ~= nil and economy.Buy(Season.CURRENT.premiumProduct)
        end

        function season3.TicketPrice()
            --[[
              name: TicketPrice
              line: 301
              upvalues:
                Season (copy, index: 1)
            ]]
            return tonumber(Season.CURRENT.premiumTickets) or 0
        end

        local v92 = false

        function season3.BuyWithTickets()
            --[[
              name: BuyWithTickets
              line: 305
              upvalues:
                season3 (copy, index: 1)
                v92 (ref,  index: 2)
                values (ref,  index: 3)
                v17 (ref,  index: 4)
                remotes (copy, index: 5)
            ]]
            if season3.Premium() or v92 then
                return false, nil
            end

            if values then
                values.premium = true
                v17 = nil
                season3.Changed:Fire()
                season3.PremiumBought:Fire({rewards = {}})

                return true, nil
            end

            v92 = true
            local v93, v94, v95 = remotes.Invoke("SeasonAction", "BuyTickets")
            v92 = false

            if v93 and v94 then
                return true, nil
            end

            local v96 = false

            if v93 and type(v95) == "string" then
                return v96, v95
            end

            return v96, "Try again"
        end

        function season3.PremiumPending()
            --[[
              name: PremiumPending
              line: 324
              upvalues:
                a5 (copy, index: 1)
                Season (copy, index: 2)
            ]]
            local economy = a5.Economy
            return economy ~= nil and economy.Pending(Season.CURRENT.premiumProduct) == true
        end

        function season3.PriceText()
            --[[
              name: PriceText
              line: 328
              upvalues:
                a5 (copy, index: 1)
                Season (copy, index: 2)
            ]]
            local economy = a5.Economy
            local v99 = economy and economy.Price(Season.CURRENT.premiumProduct)
            if v99 then
                return economy.PriceText(Season.CURRENT.premiumProduct)
            end

            return "\238\128\130 " .. tostring(Season.CURRENT.premiumPrice)
        end

        local season = nil

        state.ProfileChanged:Connect(
            function()
                --[[
                  line: 339
                  upvalues:
                    state (copy, index: 1)
                    season (ref,  index: 2)
                    v30 (ref,  index: 3)
                    season3 (copy, index: 4)
                ]]
                local profile = state.Profile
                local season2 = type(profile) == "table" and profile.season or nil

                if season2 ~= season then
                    v30 = {free = {}, premium = {}}
                    season = season2
                    season3.Changed:Fire()
                end
            end
        )

        if a5.Economy and a5.Economy.Changed then
            a5.Economy.Changed:Connect(
                function()
                    --[[
                      line: 350
                      upvalues:
                        season3 (copy, index: 1)
                    ]]
                    season3.Changed:Fire()
                end
            )
        end

        local v103 = {daily = "DAILY QUEST", weekly = "WEEKLY QUEST", dev = "STUDIO"}

        remotes.On(
            "SeasonEvent",
            function(a104, a105)
                --[[
                  line: 356
                  upvalues:
                    season3 (copy, index: 1)
                    v103 (copy, index: 2)
                    a5 (copy, index: 3)
                ]]
                if type(a105) ~= "table" then
                    return
                end

                if a104 == "Xp" then
                    season3.Gained:Fire(a105)
                    local flooredValue = math.floor((tonumber(a105.xp) or 0))

                    if 0 < flooredValue then
                        local v107
                        local v108 = v103[tostring(a105.reason)] or ""
                        local toast = a5.Toast
                        local stringFormat = string.format
                        local v111 = a5.UI.FormatNumber(flooredValue)

                        if v108 == "" then
                            v107 = ""
                        else
                            v107 = "  ·  " .. v108
                        end

                        toast(stringFormat("+%s SEASON XP%s", v111, v107), "success")
                    end

                    local number = tonumber(a105.levelBefore) or 1
                    local number2 = tonumber(a105.levelAfter) or 1

                    if number < number2 then
                        task.delay(
                            0.6,
                            function()
                                --[[
                                  line: 369
                                  upvalues:
                                    a5 (copy, index: 1)
                                    number2 (copy, index: 2)
                                ]]
                                a5.Toast(string.format("SEASON TIER %d", number2), "success")
                            end
                        )
                    end
                elseif a104 == "Premium" then
                    if a5.Economy and a5.Economy.ClearPending then
                        a5.Economy.ClearPending("pass_")
                    end

                    season3.PremiumBought:Fire(a105)
                    season3.Changed:Fire()
                end
            end
        )

        if a5.Debug then
            a5.Debug.season = function(a114, a115)
                --[[
                  line: 383
                  upvalues:
                    values (ref,  index: 1)
                    v30 (ref,  index: 2)
                    v17 (ref,  index: 3)
                    season3 (copy, index: 4)
                    a5 (copy, index: 5)
                    Season (copy, index: 6)
                    claiming (ref,  index: 7)
                ]]
                if a114 == "mock" then
                    if type(a115) ~= "table" then
                        values = nil
                    else
                        values = table.clone(a115)
                    end

                    if values and not values.claimed then
                        values.claimed = {free = {}, premium = {}}
                    end

                    v30 = {free = {}, premium = {}}
                    v17 = nil
                    season3.Changed:Fire()
                elseif a114 == "gain" then
                    local v116

                    if type(a115) ~= "table" then
                        v116 = {xp = 150, reason = "daily", levelBefore = season3.Level(), levelAfter = season3.Level()}
                    else
                        v116 = a115
                    end

                    season3.Gained:Fire(v116)
                    a5.Toast(string.format("+%d SEASON XP  ·  DAILY QUEST", (tonumber(v116.xp) or 0)), "success")
                end

                local v117 = {has = season3.HasData(), xp = season3.Xp(), level = season3.Level(), premium = season3.Premium(), boost = season3.Boost(), seen = season3.Seen(), bonusLeft = season3.BonusLeft(), phase = season3.Phase(), timeLeft = Season.TimeLeftText(season3.TimeLeft()), price = season3.PriceText(), pending = season3.PremiumPending()}
                v117.mock = values ~= nil
                v117.toClaim = season3.PendingCount()
                v117.claiming = claiming
                return v117
            end
        end
    end)
}