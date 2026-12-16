local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local childName = "Signal"
local child = require(shared:WaitForChild(childName))
local Wallet = require(shared:WaitForChild("Wallet"))
local Quests = require(shared:WaitForChild("Quests"))
local childName2 = "Cosmetics"
local child2 = require(shared:WaitForChild(childName2))
local v11 = {}
local colors2 = {tickets = Color3.fromRGB(255, 172, 62), shards = Color3.fromRGB(110, 180, 255)}
colors2.fangs = colors2.tickets
local v13 = {daily = "QUEST", weekly = "WEEKLY QUEST", pass = "SEASON PASS", season = "SEASON", ranked = "RANKED SEASON", robux = "PURCHASE", duplicate = "DUPLICATE", advent = "LONG NIGHT GIFT", tribeTop1 = "#1 TRIBE OF THE WEEK", tribeTop2 = "#2 TRIBE OF THE WEEK", tribeTop3 = "#3 TRIBE OF THE WEEK", dev = ""}
local v14 = {wheel = true, overflow = true, veteran = true, drop = true, crate = true, refund = true}

function v11.Init(a15)
    --[[
      name: Init
      line: 77
      upvalues:
        Wallet (copy, index: 1)
        Quests (copy, index: 2)
        colors2 (copy, index: 3)
        child (copy, index: 4)
        workspace (copy, index: 5)
        v13 (copy, index: 6)
        child2 (copy, index: 7)
        v14 (copy, index: 8)
        runService (copy, index: 9)
    ]]
    local state = a15.State
    local remotes = a15.Remotes
    local ui = a15.UI
    local theme = a15.Theme
    local colors = theme.Colors
    local fonts = theme.Fonts
    local wallet = {Rules = Wallet, QuestDefs = Quests, COLORS = colors2, Changed = child.new(), Granted = child.new()}
    a15.Wallet = wallet

    wallet.Payload = function()
        --[[
          name: data
          line: 89
          upvalues:
            state (copy, index: 1)
        ]]
        local profile = state.Profile
        local wallet = type(profile) == "table" and profile.wallet or nil

        if type(wallet) ~= "table" then
            return nil
        end

        return wallet
    end

    function wallet.HasData()
        --[[
          name: HasData
          line: 96
          upvalues:
            state (copy, index: 1)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        return wallet ~= nil
    end

    local function count(a29, key)
        --[[
          name: count
          line: 100
          upvalues:
            state (copy, index: 1)
        ]]
        local v31 = state.Get(a29)

        if type(v31) == "number" then
            return (math.max(0, (math.floor(v31))))
        end

        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        if wallet then
            return (math.max(0, (math.floor((tonumber(wallet[key]) or 0)))))
        end

        return 0
    end

    function wallet.Fangs()
        --[[
          name: Fangs
          line: 108
        ]]
        return 0
    end

    function wallet.Tickets()
        --[[
          name: Tickets
          line: 111
          upvalues:
            state (copy, index: 1)
        ]]
        local v35 = state.Get("Tickets")

        if type(v35) == "number" then
            return (math.max(0, (math.floor(v35))))
        end

        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        if wallet then
            return (math.max(0, (math.floor((tonumber(wallet.tickets) or 0)))))
        end

        return 0
    end

    local v39 = {}

    function wallet.Shown(key)
        --[[
          name: Shown
          line: 115
          upvalues:
            v39 (copy, index: 1)
            wallet (copy, index: 2)
        ]]
        return if const v41 = v39[key] then v41 elseif key == "tickets" then (wallet.Tickets()) else 0
    end

    function wallet.Hold(key, value)
        --[[
          name: Hold
          line: 122
          upvalues:
            v39 (copy, index: 1)
            wallet (copy, index: 2)
        ]]
        v39[key] = value
        wallet.Changed:Fire()
    end

    local function quests(a45)
        --[[
          name: quests
          line: 127
          upvalues:
            Quests (copy, index: 1)
        ]]
        local v46 = {}
        local v47 = type(a45) == "table" and type(a45.quests) == "table" and a45.quests or {}

        for _, v49 in v47 do
            local v50, tickets
            local v52
            local v53
            local v54, v55, v56, v57 = false, false, false, false
            local def = Quests.Def(v49.id)
            if def then
                local goal = math.max(1, (tonumber(v49.goal) or def.goal))
                v50 = {id = v49.id, def = def, title = string.format(def.title, goal), sub = def.sub or "", progress = math.clamp(math.floor((tonumber(v49.progress)
                    or 0)), 0, goal), goal = goal}

                if type(v49.reward) ~= "table" then
                    v54 = true
                else
                    v53 = tonumber(v49.reward.tickets)

                    if v53 then
                        v55 = true
                    else
                        v54 = true
                    end
                end
            end

            if v54 then
                tickets = def.tickets

                if tickets then
                    v53 = tickets
                else
                    v53 = 0
                end

                v55 = true
            end

            if v55 then
                v50.tickets = v53

                if type(v49.reward) ~= "table" then
                    v56 = true
                else
                    v52 = tonumber(v49.reward.xp)

                    if v52 then
                        v57 = true
                    else
                        v56 = true
                    end
                end
            end

            if v56 then
                v52 = def.xp
                v57 = true
            end

            if v57 then
                v50.xp = v52
                v50.done = v49.done == true
                v50.claimed = v49.claimed == true
                table.insert(v46, v50)
            end
        end

        return v46
    end

    function wallet.Daily()
        --[[
          name: Daily
          line: 150
          upvalues:
            state (copy, index: 1)
            quests (copy, index: 2)
            Quests (copy, index: 3)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        local v63 = quests((wallet and wallet.daily))

        if #v63 == 0 then
            for _, def in Quests.DAILY do
                table.insert(v63, {progress = 0, done = false, claimed = false, id = def.id, def = def, title = string.format(def.title, def.goal), sub = def.sub
                    or "", goal = def.goal, tickets = def.tickets or 0, xp = def.xp})
            end
        end

        return v63
    end

    function wallet.Weekly()
        --[[
          name: Weekly
          line: 161
          upvalues:
            state (copy, index: 1)
            quests (copy, index: 2)
            Quests (copy, index: 3)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        local v69 = quests((wallet and wallet.weekly))

        if #v69 == 0 then
            for _, def in Quests.WEEKLY do
                table.insert(v69, {progress = 0, done = false, claimed = false, id = def.id, def = def, title = string.format(def.title, def.goal), sub = def.sub
                    or "", goal = def.goal, tickets = def.tickets or 0, xp = def.xp})
            end
        end

        return v69
    end

    function wallet.Claimable()
        --[[
          name: Claimable
          line: 171
          upvalues:
            wallet (copy, index: 1)
        ]]
        local count = 0
        local total = 0
        local v74 = {wallet.Daily(), wallet.Weekly()}

        for _, v76 in v74 do
            for _, v78 in v76 do
                if v78.done and not v78.claimed then
                    count += 1
                    total += v78.tickets
                end
            end
        end

        return count, total
    end

    function wallet.SetTickets()
        --[[
          name: SetTickets
          line: 183
          upvalues:
            state (copy, index: 1)
            Quests (copy, index: 2)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        local v82 = tonumber((wallet and wallet.setTickets)) or Quests.DAILY_SET_TICKETS or 0

        return (math.max(0, (math.floor(v82))))
    end

    function wallet.SetDone()
        --[[
          name: SetDone
          line: 187
          upvalues:
            state (copy, index: 1)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        local daily = wallet and wallet.daily

        return type(daily) == "table" and daily.set == true
    end

    function wallet.Spins()
        --[[
          name: Spins
          line: 192
          upvalues:
            state (copy, index: 1)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        if wallet then
            return (math.max(0, (math.floor((tonumber(wallet.spins) or 0)))))
        end

        return 0
    end

    function wallet.SpinsEarned()
        --[[
          name: SpinsEarned
          line: 196
          upvalues:
            state (copy, index: 1)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        if wallet then
            return (math.max(0, (math.floor((tonumber(wallet.spinsEarned) or 0)))))
        end

        return 0
    end

    local function now()
        --[[
          name: now
          line: 200
          upvalues:
            workspace (copy, index: 1)
        ]]
        return workspace:GetServerTimeNow()
    end

    function wallet.DayLeft()
        --[[
          name: DayLeft
          line: 203
          upvalues:
            state (copy, index: 1)
            Wallet (copy, index: 2)
            now (copy, index: 3)
            workspace (copy, index: 4)
        ]]
        local wallet
        local v95
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        if not wallet or type(wallet.dayEndsAt) ~= "number" then
            v95 = Wallet.DayEndsAt(now())
        else
            v95 = wallet.dayEndsAt
        end

        return (math.max(0, v95 - workspace:GetServerTimeNow()))
    end

    function wallet.WeekLeft()
        --[[
          name: WeekLeft
          line: 208
          upvalues:
            state (copy, index: 1)
            Wallet (copy, index: 2)
            now (copy, index: 3)
            workspace (copy, index: 4)
        ]]
        local wallet
        local v99
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        if not wallet or type(wallet.weekEndsAt) ~= "number" then
            v99 = Wallet.WeekEndsAt(now())
        else
            v99 = wallet.weekEndsAt
        end

        return (math.max(0, v99 - workspace:GetServerTimeNow()))
    end

    function wallet.DailySummary()
        --[[
          name: DailySummary
          line: 216
          upvalues:
            wallet (copy, index: 1)
        ]]
        local count = 0
        local count2 = 0

        for _, v105 in wallet.Daily() do
            count2 += 1

            if v105.done then
                count += 1
            end
        end

        local ready = wallet.Claimable()
        local spins = wallet.Spins()
        local v108 = {done = count, total = count2, ready = ready}
        local spinReady = 0 < spins
        v108.spinReady = spinReady
        v108.spins = spins
        v108.resetIn = wallet.DayLeft()

        return v108
    end

    function wallet.CanBuyCrates()
        --[[
          name: CanBuyCrates
          line: 228
          upvalues:
            state (copy, index: 1)
        ]]
        local profile = state.Profile
        local cosmetics = type(profile) == "table" and profile.cosmetics or nil

        return type(cosmetics) == "table" and cosmetics.canBuyCrates == true
    end

    function wallet.Veteran()
        --[[
          name: Veteran
          line: 233
          upvalues:
            state (copy, index: 1)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        local veteran = wallet and wallet.veteran

        if type(veteran) == "table" and 0 < (tonumber(veteran.tickets) or 0) then
            return veteran
        end

        return nil
    end

    local v116 = 0

    function wallet.Busy()
        --[[
          name: Busy
          line: 241
          upvalues:
            v116 (ref, index: 1)
        ]]
        return 0 < v116
    end

    local function invoke(...)
        --[[
          name: invoke
          line: 244
          upvalues:
            v116 (ref,  index: 1)
            remotes (copy, index: 2)
            state (copy, index: 3)
        ]]
        v116 += 1
        local v118, v119, v120 = remotes.Invoke("WalletAction", ...)
        v116 -= 1

        if not v118 then
            return false, (tostring((v119 or "Server unavailable")))
        end

        if v119 == true then
            task.delay(0.3, state.Refresh)
            return true, v120
        end

        local v121 = false

        if type(v120) ~= "string" then
            return v121, "Try again"
        end

        return v121, v120
    end

    function wallet.Claim(a122)
        --[[
          name: Claim
          line: 257
          upvalues:
            invoke (copy, index: 1)
        ]]
        return invoke("Claim", a122)
    end

    function wallet.Spin()
        --[[
          name: Spin
          line: 260
          upvalues:
            wallet (copy, index: 1)
            invoke (copy, index: 2)
            v39 (copy, index: 3)
        ]]
        local v123 = wallet.Tickets()
        local v124, v125 = invoke("Spin")

        if v124 and type(v125) == "table" then
            v39.tickets = v39.tickets or v123
            wallet.Changed:Fire()
        end

        return v124, v125
    end

    function wallet.VeteranSeen()
        --[[
          name: VeteranSeen
          line: 270
          upvalues:
            state (copy, index: 1)
            invoke (copy, index: 2)
        ]]
        local wallet
        local profile = state.Profile
        local wallet2 = type(profile) == "table" and profile.wallet or nil

        if type(wallet2) ~= "table" then
            wallet = nil
        else
            wallet = wallet2
        end

        if wallet and type(wallet.veteran) == "table" then
            wallet.veteran.seen = true
        end

        task.spawn(invoke, "VeteranSeen")
    end

    state.ProfileChanged:Connect(
        function()
            --[[
              line: 278
              upvalues:
                wallet (copy, index: 1)
            ]]
            wallet.Changed:Fire()
        end
    )

    state.AttrChanged:Connect(
        function(a129)
            --[[
              line: 281
              upvalues:
                wallet (copy, index: 1)
            ]]
            if a129 == "Tickets" then
                wallet.Changed:Fire()
            end
        end
    )

    local function art(a131)
        --[[
          name: art
          line: 290
          upvalues:
            ui (copy, index: 1)
        ]]
        local assets = ui.Assets
        local ticket = type(assets.Icons) == "table" and assets.Icons.Ticket or assets.Ticket

        if type(ticket) == "string" and ticket ~= "" then
            return ticket
        end

        return nil
    end

    function wallet.Icon(a134, a135: number, options)
        --[[
          name: Icon
          line: 295
          upvalues:
            ui (copy, index: 1)
            colors2 (copy, index: 2)
            colors (copy, index: 3)
        ]]
        local v137 = options or {}
        local zIndex = v137.ZIndex or 1
        local newUi = ui.new
        local v140 = {}
        local v141 = v137.Name or a134 ~= "shards" and "TicketIcon" or "ShardIcon"
        v140.Name = v141
        v140.Size = UDim2.fromOffset(a135, a135)
        local v142 = v137.Position or UDim2.new()
        v140.Position = v142
        v140.AnchorPoint = v137.AnchorPoint or Vector2.zero
        v140.LayoutOrder = v137.LayoutOrder or 0
        v140.ZIndex = zIndex
        v140.Parent = v137.Parent
        local parent = newUi("Frame", v140)
        local parent2 = ui.new("Frame", {Name = "Scaler", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ZIndex = zIndex, Parent = parent})

        if a134 == "shards" then
            local itemShards = ui.Assets.Icons and ui.Assets.Icons.ItemShards
            local collectionGem = ui.Assets.Icons and ui.Assets.Icons.CollectionGem

            if type(itemShards) == "string" and itemShards ~= "" then
                ui.new("ImageLabel", {Name = "Art", BackgroundTransparency = 1, Image = itemShards, ScaleType = Enum.ScaleType.Fit, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.15, 1.15), ZIndex = zIndex, Parent = parent2})
                return parent
            end

            if type(collectionGem) == "string" and collectionGem ~= "" then
                ui.new("ImageLabel", {Name = "Art", BackgroundTransparency = 1, Image = collectionGem, ScaleType = Enum.ScaleType.Fit, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.1, 1.1), ZIndex = zIndex, Parent = parent2})
                return parent
            end

            ui.Image(ui.Assets.Fx.Gem, {Name = "Art", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ImageColor3 = colors2.shards, ZIndex = zIndex, Parent = parent2})

            return parent
        end

        local ticket
        local assets = ui.Assets
        local ticket2 = type(assets.Icons) == "table" and assets.Icons.Ticket or assets.Ticket

        if type(ticket2) ~= "string" or ticket2 == "" then
            ticket = nil
        else
            ticket = ticket2
        end

        if ticket then
            ui.new("ImageLabel", {Name = "Art", Image = ticket, ScaleType = Enum.ScaleType.Fit, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.15, 1.15), ZIndex = zIndex, Parent = parent2})
            return parent
        end

        local parent3 = ui.new("Frame", {Name = "Ticket", Rotation = -14, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.96, 0.62), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = zIndex, Parent = parent2})
        ui.Corner((math.max(2, (math.floor(a135 * 0.12))))).Parent = parent3
        ui.Gradient(colors2.tickets:Lerp(Color3.new(1, 1, 1), 0.12), colors2.tickets:Lerp(colors.Void, 0.25), 90).Parent = parent3
        ui.Stroke(colors.Void, math.max(1, a135 / 18), 0.35).Parent = parent3
        ui.new("Frame", {Name = "Stub", BackgroundTransparency = 0.2, Position = UDim2.fromScale(0.3, 0.14), Size = UDim2.new(0, math.max(1, (math.floor(a135 / 16))), 0.72, 0), BackgroundColor3 = colors2.tickets:Lerp(colors.Void, 0.5), ZIndex = zIndex, Parent = parent3})
        ui.new("Frame", {Name = "Star", Rotation = 45, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.66, 0.5), Size = UDim2.fromScale(0.2, 0.32), BackgroundColor3 = Color3.fromRGB(255, 244, 214), ZIndex = zIndex, Parent = parent3})

        return parent
    end

    function wallet.Amount(a151, options)
        --[[
          name: Amount
          line: 342
          upvalues:
            ui (copy, index: 1)
            wallet (copy, index: 2)
            fonts (copy, index: 3)
            colors (copy, index: 4)
        ]]
        local size = options.Size or 18
        local zIndex = options.ZIndex or 1
        local newUi = ui.new
        local v156 = {}
        local v157 = options.Name or a151 ~= "shards" and "Tickets" or "Shards"
        v156.Name = v157
        v156.AutomaticSize = Enum.AutomaticSize.X
        v156.Size = UDim2.fromOffset(0, math.max(size, options.IconSize or size) + 2)
        local v158 = options.Position or UDim2.new()
        v156.Position = v158
        v156.AnchorPoint = options.AnchorPoint or Vector2.zero
        v156.LayoutOrder = options.LayoutOrder or 0
        v156.ZIndex = zIndex
        v156[1] = (ui.List(Enum.FillDirection.Horizontal, (options.Gap or math.floor((size * 0.25) + 0.5)), Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center))
        v156.Parent = options.Parent
        local ui2 = newUi("Frame", v156)
        local icon = wallet.Icon(a151, (options.IconSize or math.floor((size * 1.1) + 0.5)), {LayoutOrder = 1, ZIndex = zIndex, Parent = ui2})
        local newUi2 = ui.new
        local v162 = {Name = "Amount", AutoLocalize = false, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = ui.FormatNumber((options.Value
            or 0)), FontFace = options.Font or fonts.Display, TextSize = size, TextColor3 = options.TextColor
            or colors.Text, ZIndex = zIndex, Parent = ui2}
        local ui3 = newUi2("TextLabel", v162)

        if options.Stroke then
            ui.TextStroke(colors.Void, 1.2, options.Stroke).Parent = ui3
        end

        return {
            Frame = ui2,
            Label = ui3,
            Icon = icon,
            Set = (function(a164)
                --[[
                  name: Set
                  line: 377
                  upvalues:
                    ui3 (copy, index: 1)
                    ui (copy, index: 2)
                ]]
                ui3.Text = ui.FormatNumber(a164)
            end)
        }
    end

    function wallet.Left(a165: number, a166)
        --[[
          name: Left
          line: 388
          upvalues:
            a15 (copy, index: 1)
        ]]
        local text
        local v168 = math.max(0, (math.floor(a165)))
        local v169 = a15.Loc and a15.Loc.Lang() ~= "en" and "%d" or "%02d"

        if not (86400 <= v168) then
            text = if 3600 <= v168 then string.format("%dH " .. v169 .. "M", v168 // 3600, (v168 % 3600) // 60) else string.format("%dM " .. v169 .. "S", v168 // 60, v168 % 60)
        else
            text = string.format("%dD %dH", v168 // 86400, (v168 % 86400) // 3600)
        end

        if a166 then
            return text
        elseif const loc = a15.Loc then
            text = loc.T(text)
        end

        return (string.gsub(text, " ", "\194\160"))
    end

    wallet.XP_COLOR = Color3.fromRGB(118, 236, 196)

    function wallet.ReadyBadge(a171, options)
        --[[
          name: ReadyBadge
          line: 414
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
        ]]
        local v173 = options or {}
        return (ui.Pill(a171, colors.Success, {Transparency = 0, Name = v173.Name or "Ready", Height = v173.Height
            or 22, TextSize = v173.TextSize or 12, PadX = v173.PadX or 9, ZIndex = v173.ZIndex, LayoutOrder = v173.LayoutOrder, AnchorPoint = v173.AnchorPoint, Position = v173.Position, Parent = v173.Parent}))
    end

    function wallet.Counters(parent, options)
        --[[
          name: Counters
          line: 429
          upvalues:
            ui (copy, index: 1)
            wallet (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            a15 (copy, index: 5)
        ]]
        local v176 = options or {}
        local zIndex = v176.ZIndex or 1
        local ui2 = ui.new("Frame", {Name = "Counters", AnchorPoint = Vector2.new(1, 0.5), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 48), ZIndex = zIndex, (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent})
        local v179 = {Frame = ui2}
        local v180 = {tickets = v176.plus and v176.plus.tickets}

        local function getter(key)
            --[[
              name: getter
              line: 443
              upvalues:
                v176 (copy, index: 1)
                wallet (copy, index: 2)
            ]]
            local v183 = v176.get and v176.get[key]

            if type(v183) ~= "function" then
                return function()
                    --[[
                      line: 445
                      upvalues:
                        wallet (copy, index: 1)
                        key (copy, index: 2)
                    ]]
                    return wallet.Shown(key)
                end
            end

            return v183
        end

        v179.Tickets = (function(key: string, layoutOrder: number)
            --[[
              name: slot
              line: 449
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
                zIndex (copy, index: 3)
                theme (copy, index: 4)
                ui2 (copy, index: 5)
                wallet (copy, index: 6)
                v180 (copy, index: 7)
                a15 (copy, index: 8)
                v176 (copy, index: 9)
            ]]
            local get
            local ui3 = ui.new("TextButton", {Name = "Tickets", Text = "", AutoButtonColor = false, Selectable = false, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 40), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.2, LayoutOrder = layoutOrder, ZIndex = zIndex, ui.Corner(theme.Radius.Pill), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui2})
            ui.Stroke(colors.Stroke, 1.5, 0.3).Parent = ui3
            local pad = ui.Padding(0, 14, 0, 12)
            pad.Parent = ui3
            local amount = wallet.Amount(key, {Size = 22, LayoutOrder = 1, ZIndex = zIndex, Parent = ui3})
            amount.Frame.Size = UDim2.new(0, 0, 1, 0)
            local ui4 = ui.new("Frame", {Name = "Plus", Size = UDim2.fromOffset(24, 24), BackgroundColor3 = colors.Raised, LayoutOrder = 2, ZIndex = zIndex, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
            ui.Icon("plus", 12, colors.Text, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = zIndex, Parent = ui4})
            ui.TrackPress(ui3)

            ui3.Activated:Connect(
                function()
                    --[[
                      line: 476
                      upvalues:
                        v180 (copy, index: 1)
                        key (copy, index: 2)
                        a15 (copy, index: 3)
                    ]]
                    if const v191 = v180[key] then
                        a15.Sounds.Play("Click")
                        task.spawn(v191)
                    end
                end
            )

            ui3.MouseEnter:Connect(
                function()
                    --[[
                      line: 483
                      upvalues:
                        v180 (copy, index: 1)
                        key (copy, index: 2)
                        ui (copy, index: 3)
                        ui3 (copy, index: 4)
                        theme (copy, index: 5)
                        ui4 (copy, index: 6)
                        colors (copy, index: 7)
                    ]]
                    if v180[key] and not ui.Touch then
                        ui.Tween(ui3, theme.Tween.Fast, {BackgroundTransparency = 0})
                        ui.Tween(ui4, theme.Tween.Fast, {BackgroundColor3 = colors.Accent})
                    end
                end
            )

            ui3.MouseLeave:Connect(
                function()
                    --[[
                      line: 489
                      upvalues:
                        ui (copy, index: 1)
                        ui3 (copy, index: 2)
                        theme (copy, index: 3)
                        ui4 (copy, index: 4)
                        colors (copy, index: 5)
                    ]]
                    ui.Tween(ui3, theme.Tween.Fast, {BackgroundTransparency = 0.2})
                    ui.Tween(ui4, theme.Tween.Fast, {BackgroundColor3 = colors.Raised})
                end
            )

            local v192 = {Pill = ui3, Amount = amount, Plus = ui4, Pad = pad, set = ui.CountUp(amount.Label, ui.FormatNumber, 0.6)}
            local v193 = v176.get and v176.get[key]

            if type(v193) ~= "function" then
                get = function()
                    --[[
                      line: 445
                      upvalues:
                        wallet (copy, index: 1)
                        key (copy, index: 2)
                    ]]
                    return wallet.Shown(key)
                end
            else
                get = v193
            end

            v192.get = get

            return v192
        end)("tickets", 1)

        local function paintPlus()
            --[[
              name: paintPlus
              line: 497
              upvalues:
                ui (copy, index: 1)
                v179 (copy, index: 2)
                v180 (copy, index: 3)
            ]]
            local v195 = ui.Touch or ui.Compact

            for v196, v197 in {tickets = v179.Tickets} do
                local v198 = v180[v196] ~= nil
                local v199 = v195 and 26 or 24
                v197.Plus.Size = UDim2.fromOffset(v199, v199)
                local pill = v197.Pill
                local udim2FromOffset = UDim2.fromOffset
                local v202 = v195 and 48 or 40
                pill.Size = udim2FromOffset(0, v202)
                v197.Plus.Visible = v198
                v197.Pill.Active = v198
                v197.Pill.Selectable = v198

                if v198 then
                    v197.Pad.PaddingLeft = UDim.new(0, 14)
                    v197.Pad.PaddingRight = UDim.new(0, 6)
                else
                    local flooredValue = math.floor(((v199 + 20) + 8) / 2)
                    v197.Pad.PaddingLeft = UDim.new(0, flooredValue)
                    v197.Pad.PaddingRight = UDim.new(0, ((v199 + 20) + 8) - flooredValue)
                end
            end
        end

        paintPlus()

        function v179.SetPlus(key, value)
            --[[
              name: SetPlus
              line: 520
              upvalues:
                v180 (copy, index: 1)
                paintPlus (copy, index: 2)
            ]]
            v180[key] = value
            paintPlus()
        end

        function v179.Set(a206, a207, a208)
            --[[
              name: Set
              line: 524
              upvalues:
                v179 (copy, index: 1)
            ]]
            if a206 == "tickets" then
                v179.Tickets.set(a207, a208)
            end
        end

        function v179.Refresh(a209)
            --[[
              name: Refresh
              line: 529
              upvalues:
                v179 (copy, index: 1)
            ]]
            v179.Tickets.set(v179.Tickets.get(), a209)
        end

        function v179.Bump(a210)
            --[[
              name: Bump
              line: 532
              upvalues:
                ui (copy, index: 1)
                v179 (copy, index: 2)
            ]]
            if a210 == "tickets" then
                ui.Bump(v179.Tickets.Pill, 0.12)
            end
        end

        local v211 = nil

        function v179.Place(a212)
            --[[
              name: Place
              line: 538
              upvalues:
                v211 (ref,  index: 1)
                ui (copy, index: 2)
                ui2 (copy, index: 3)
                paintPlus (copy, index: 4)
            ]]
            v211 = a212
            local closeButton = a212.CloseButton
            local v214 = if closeButton and closeButton.Parent then closeButton.Size.X.Offset else 0
            local v215 = 0 < v214 and (ui.Touch and 16 or 12) or 0
            local newUDim2 = UDim2.new
            local v217 = -((14 + v214) + v215)
            local v218 = not (0 < v214) and 40 or 12 + v214 / 2
            ui2.Position = newUDim2(1, v217, 0, v218)
            paintPlus()
        end

        ui.TouchChanged:Connect(
            function()
                --[[
                  line: 547
                  upvalues:
                    v211 (ref,  index: 1)
                    ui2 (copy, index: 2)
                    v179 (copy, index: 3)
                ]]
                task.defer(
                    function()
                        --[[
                          line: 549
                          upvalues:
                            v211 (ref,  index: 1)
                            ui2 (copy, index: 2)
                            v179 (copy, index: 3)
                        ]]
                        if v211 and ui2.Parent then
                            v179.Place(v211)
                        end
                    end
                )
            end
        )
        v179.Refresh(true)

        return v179
    end

    local function toastFor(a220, key)
        --[[
          name: toastFor
          line: 560
          upvalues:
            v13 (copy, index: 1)
            child2 (copy, index: 2)
        ]]
        local v222
        local v223
        local flooredValue = math.floor((tonumber(a220.amount) or 0))
        local v225 = v13[key]

        if v225 and v225 ~= "" then
            v222 = "  ·  " .. v225
        else
            v222 = ""
        end

        if a220.kind == "tickets" and 0 < flooredValue then
            local stringFormat = string.format
            local v227 = flooredValue ~= 1 and "TICKETS" or "TICKET"

            return stringFormat("+%d %s", flooredValue, v227) .. v222, "tickets"
        end

        if a220.kind == "shards" and 0 < flooredValue then
            return string.format("+%d ITEM SHARDS", flooredValue) .. v222, "shards"
        end

        if a220.kind == "xpBoost" and 0 < flooredValue then
            return string.format("XP BOOST  ·  %d MATCHES", flooredValue), "success"
        end

        if a220.kind ~= "banner" and a220.kind ~= "title" then
            return nil, nil
        elseif const v228 = child2.Get(a220.kind, a220.id) then
            v223 = v228.name or v228.text
        else
            v223 = string.upper((tostring(a220.id)))
        end

        local stringFormat = string.format
        local v230 = a220.kind ~= "banner" and "NEW TITLE" or "NEW BANNER"

        return stringFormat("%s  ·  %s", v230, v223), "cosmetic"
    end

    wallet.ToastFor = toastFor

    remotes.On(
        "EconomyEvent",
        function(a231, a232)
            --[[
              line: 580
              upvalues:
                wallet (copy, index: 1)
                v14 (copy, index: 2)
                toastFor (copy, index: 3)
                a15 (copy, index: 4)
                state (copy, index: 5)
            ]]
            if a231 ~= "Granted" or type(a232) ~= "table" or type(a232.reward) ~= "table" then
                return
            end

            local reason
            local v234

            if type(a232.reason) ~= "string" then
                reason = "dev"
            else
                reason = a232.reason
            end

            wallet.Granted:Fire(a232.reward, reason, a232.result)
            wallet.Changed:Fire()

            if v14[reason] then
                return
            end

            local v235, v236 = toastFor(a232.reward, reason)
            local kind = a232.reward.kind

            if kind == "banner" or kind == "title" then
                if type(a232.result) == "table" and a232.result.new == false then
                    return
                end

                local id = a232.reward.id
                v234 = {
                    text = "EQUIP",
                    go = (function()
                        --[[
                          name: go
                          line: 601
                          upvalues:
                            a15 (copy, index: 1)
                            kind (copy, index: 2)
                            id (copy, index: 3)
                        ]]
                        a15.MenuManager.Open("Profile", {tab = kind, select = id})
                    end)
                }
            else
                v234 = nil
            end

            if v235 then
                task.spawn(
                    function()
                        --[[
                          line: 608
                          upvalues:
                            state (copy, index: 1)
                            a15 (copy, index: 2)
                            v235 (copy, index: 3)
                            v236 (copy, index: 4)
                            v234 (ref,  index: 5)
                        ]]
                        local timestamp = os.clock()

                        while state.InMatch() and os.clock() - timestamp < 30 do
                            task.wait(1)
                        end

                        a15.Toast(v235, v236, nil, v234)
                    end
                )
            end
        end
    )

    if runService:IsStudio() then
        a15.Debug.wallet = function(a240, a241, a242, a243)
            --[[
              line: 619
              upvalues:
                toastFor (copy, index: 1)
                a15 (copy, index: 2)
                wallet (copy, index: 3)
            ]]
            if a240 ~= "toast" then
                local tickets
                local claimable, claimableTickets = wallet.Claimable()

                local function line(a248)
                    --[[
                      name: line
                      line: 628
                    ]]
                    local parts = {}

                    for _, v251 in a248 do
                        table.insert(parts, string.format("%s %d/%d%s", v251.id, v251.progress, v251.goal, v251.claimed
                            and " claimed"
                            or v251.done and " DONE"
                            or ""))
                    end

                    return table.concat(parts, ", ")
                end

                local v252 = {
                    hasData = wallet.HasData(),
                    tickets = wallet.Tickets(),
                    shownTickets = wallet.Shown("tickets"),
                    setTickets = wallet.SetTickets(),
                    setDone = wallet.SetDone(),
                    spins = wallet.Spins(),
                    spinsEarned = wallet.SpinsEarned(),
                    claimable = claimable,
                    claimableTickets = claimableTickets,
                    daily = line(wallet.Daily()),
                    weekly = line(wallet.Weekly()),
                    dayLeft = math.floor((wallet.DayLeft())),
                    weekLeft = math.floor((wallet.WeekLeft())),
                    canBuyCrates = wallet.CanBuyCrates()
                }

                if wallet.Veteran() then
                    tickets = wallet.Veteran().tickets
                    tickets = tickets or false
                else
                    tickets = false
                end

                v252.veteran = tickets

                return v252
            end

            local kind
            local v254
            local v255 = {}

            if type(a241) ~= "string" then
                kind = "tickets"
            else
                kind = a241
            end

            v255.kind = kind
            v255.amount = tonumber(a242) or 10

            if type(a243) ~= "string" then
                v254 = "daily"
            else
                v254 = a243
            end

            local v256, v257 = toastFor(v255, v254)
            if v256 then
                a15.Toast(v256, v257)
            end

            return v256 or false
        end
    end
end

return v11