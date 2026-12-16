local players = game:GetService("Players")
local runService = game:GetService("RunService")

return {
    Init = (function(a3)
        --[[
          name: Init
          line: 29
          upvalues:
            players (copy, index: 1)
            runService (copy, index: 2)
        ]]
        local ui = a3.UI
        local theme = a3.Theme
        local state = a3.State
        local wallet = a3.Wallet
        local colors = theme.Colors
        local fonts = theme.Fonts
        local udim2FromOffset = UDim2.fromOffset
        local lobbyHud = a3.LobbyHud
        local localPlayer = players.LocalPlayer

        if not wallet or not lobbyHud then
            return
        end

        local function matches()
            --[[
              name: matches
              line: 41
              upvalues:
                state (copy, index: 1)
            ]]
            local stats

            if state.Mock then
                return 99
            end

            local profile = state.Profile

            if type(profile) ~= "table" then
                stats = nil
            else
                stats = profile.stats
            end

            if type(stats) ~= "table" then
                return 0
            end

            return tonumber(stats.matches) or 0
        end

        local v16 = false

        local function firstHint()
            --[[
              name: firstHint
              line: 54
              upvalues:
                v16 (ref,  index: 1)
                state (copy, index: 2)
                wallet (copy, index: 3)
                lobbyHud (copy, index: 4)
                a3 (copy, index: 5)
            ]]
            if not v16 and not state.Mock then
                local number

                if state.Mock then
                    number = 99
                else
                    local stats
                    local profile = state.Profile

                    if type(profile) ~= "table" then
                        stats = nil
                    else
                        stats = profile.stats
                    end

                    if type(stats) ~= "table" then
                        number = 0
                    else
                        number = tonumber(stats.matches) or 0
                    end
                end

                if number == 1 and wallet.HasData() then
                    v16 = true

                    task.delay(
                        1.5,
                        function()
                            --[[
                              line: 59
                              upvalues:
                                lobbyHud (copy, index: 1)
                                state (copy, index: 2)
                                a3 (copy, index: 3)
                            ]]
                            if lobbyHud.Root.Visible and not state.InMatch() then
                                a3.Toast("Quests earn crate tickets", "tickets")
                            end
                        end
                    )
                end
            end
        end

        state.ProfileChanged:Connect(firstHint)
        wallet.Changed:Connect(firstHint)
        firstHint()
        local menuManager = a3.MenuManager

        local function menuHud()
            --[[
              name: menuHud
              line: 74
              upvalues:
                a3 (copy, index: 1)
                menuManager (copy, index: 2)
                state (copy, index: 3)
            ]]
            local setHudHidden = a3.SetHudHidden
            local v24 = menuManager.IsOpen() and not state.SeesMatch()
            setHudHidden("Menu", v24)
        end

        menuManager.Changed:Connect(menuHud)
        state.PlayerStateChanged:Connect(menuHud)
        local setHudHidden = a3.SetHudHidden
        local v26 = menuManager.IsOpen() and not state.SeesMatch()
        setHudHidden("Menu", v26)

        local function buildReveal(name, title: string, subtitle: string, text: string, callback)
            --[[
              name: buildReveal
              line: 83
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                a3 (copy, index: 3)
                wallet (copy, index: 4)
                fonts (copy, index: 5)
                colors (copy, index: 6)
            ]]
            local win = ui.Window(
                {
                    HeaderHeight = 80,
                    OpenSound = "Fanfare",
                    Name = name,
                    Title = title,
                    Subtitle = subtitle,
                    Size = udim2FromOffset(640, 500),
                    Parent = a3.Canvas.Menus,
                    OnCloseRequested = (function()
                        --[[
                          name: OnCloseRequested
                          line: 92
                          upvalues:
                            a3 (copy, index: 1)
                            name (copy, index: 2)
                        ]]
                        a3.MenuManager.Close(name)
                    end)
                }
            )
            local parent = ui.new("Frame", {Name = "Stage", ClipsDescendants = true, Size = UDim2.new(1, 0, 1, -76), Parent = win.Content})
            local v35 = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = udim2FromOffset(520, 520), ImageColor3 = wallet.COLORS.tickets, Parent = parent})
            local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = udim2FromOffset(260, 260), ImageColor3 = wallet.COLORS.tickets, Parent = parent})
            local icon = wallet.Icon("tickets", 120, {ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Parent = parent})
            local parent2 = ui.new("TextLabel", {Name = "Amount", AutoLocalize = false, Text = "+0", TextSize = 56, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.62, 0), Size = udim2FromOffset(560, 56), FontFace = fonts.Display, TextColor3 = wallet.COLORS.tickets, Parent = parent})
            ui.TextStroke(colors.Void, 2, 0.3).Parent = parent2
            local why = ui.new("TextLabel", {Name = "Why", TextSize = 17, TextWrapped = true, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.62, 62), Size = udim2FromOffset(560, 44), Text = text, FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = parent})
            local v40 = ui.Button({Name = "Ok", Text = "AWESOME", TextSize = 22, Style = "Success", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -6), Size = udim2FromOffset(280, 60), Parent = win.Content})

            local setAmount = ui.CountUp(
                parent2,
                function(a42)
                    --[[
                      line: 104
                      upvalues:
                        a3 (copy, index: 1)
                    ]]
                    local t = a3.Loc.T
                    local v44 = a42 == 1 and "+1 CRATE TICKET" or string.format("+%d CRATE TICKETS", a42)

                    return t(v44)
                end,
                1.6
            )

            v40.Instance.Activated:Connect(
                function()
                    --[[
                      line: 108
                      upvalues:
                        a3 (copy, index: 1)
                        name (copy, index: 2)
                    ]]
                    a3.MenuManager.Close(name)
                end
            )

            ui.Every(
                v35,
                0.03333333333333333,
                function()
                    --[[
                      line: 111
                      upvalues:
                        win (copy, index: 1)
                        v35 (copy, index: 2)
                    ]]
                    if win.Root.Visible then
                        v35.Rotation += 0.3
                    end
                end
            )

            local v45 = {tickets = 0, demo = false, win = win, setAmount = setAmount, icon = icon, glow = glow, why = why}

            a3.MenuManager.Register(
                name,
                {
                    open = (function()
                        --[[
                          name: open
                          line: 118
                          upvalues:
                            win (copy, index: 1)
                            v45 (copy, index: 2)
                            ui (copy, index: 3)
                            a3 (copy, index: 4)
                        ]]
                        win:Open()
                        v45.setAmount(0, true)
                        ui.Pop(v45.icon, 0.4)

                        task.delay(
                            0.35,
                            function()
                                --[[
                                  line: 122
                                  upvalues:
                                    v45 (copy, index: 1)
                                    a3 (copy, index: 2)
                                ]]
                                v45.setAmount(v45.tickets)
                                a3.Sounds.Play("Coin")
                            end
                        )
                    end),
                    close = (function(a46)
                        --[[
                          name: close
                          line: 127
                          upvalues:
                            win (copy, index: 1)
                            callback (copy, index: 2)
                            v45 (copy, index: 3)
                        ]]
                        win:Close(a46)
                        callback(v45)
                    end)
                }
            )

            return v45
        end

        local v47 = nil
        local v48 = false

        local function buildVeteran()
            --[[
              name: buildVeteran
              line: 137
              upvalues:
                v47 (ref,  index: 1)
                buildReveal (copy, index: 2)
                wallet (copy, index: 3)
                v48 (ref,  index: 4)
            ]]
            v47 = v47
                or buildReveal(
                    "Veteran",
                    "VETERAN BONUS",
                    "Thanks for fighting with us before Season 1",
                    "25% of the shards you invested, back as crate tickets. Open crates in the SHOP!",
                    function(a50)
                        --[[
                          line: 140
                          upvalues:
                            wallet (copy, index: 1)
                            v48 (ref,  index: 2)
                        ]]
                        if not a50.demo then
                            wallet.VeteranSeen()
                        end

                        v48 = false
                    end
                )

            return v47
        end

        local function joinTaken()
            --[[
              name: joinTaken
              line: 152
              upvalues:
                localPlayer (copy, index: 1)
            ]]
            local joinPopup = localPlayer:GetAttribute("JoinPopup")
            return joinPopup ~= nil and joinPopup ~= "Veteran" and (joinPopup ~= "News")
        end

        local function tryVeteran()
            --[[
              name: tryVeteran
              line: 156
              upvalues:
                wallet (copy, index: 1)
                v48 (ref,  index: 2)
                localPlayer (copy, index: 3)
                state (copy, index: 4)
                a3 (copy, index: 5)
                v47 (ref,  index: 6)
                buildReveal (copy, index: 7)
            ]]
            local v54 = wallet.Veteran()

            if not v48 and v54 and not v54.seen then
                local joinPopup = localPlayer:GetAttribute("JoinPopup")

                if joinPopup == nil or joinPopup == "Veteran" or joinPopup == "News" then
                    v48 = true

                    task.spawn(
                        function()
                            --[[
                              line: 162
                              upvalues:
                                wallet (copy, index: 1)
                                localPlayer (copy, index: 2)
                                v48 (ref,  index: 3)
                                state (copy, index: 4)
                                a3 (copy, index: 5)
                                v47 (ref,  index: 6)
                                buildReveal (copy, index: 7)
                                v54 (copy, index: 8)
                            ]]
                            local v56 = 0

                            while v56 < 2 do
                                local v57
                                local v58, v59, v60 = false, false, false
                                task.wait(0.5)

                                if const v61 = wallet.Veteran() then
                                    if v61.seen then
                                        v60 = true
                                    else
                                        local joinPopup = localPlayer:GetAttribute("JoinPopup")

                                        if joinPopup ~= nil and joinPopup ~= "Veteran" and (joinPopup ~= "News") then
                                            v60 = true
                                        elseif state.InMatch() then
                                            v58 = true
                                        elseif a3.MenuManager.Current() ~= nil then
                                            v58 = true
                                        elseif a3.HudHidden then
                                            v58 = true
                                        elseif time() < 8 then
                                            v58 = true
                                        elseif localPlayer:GetAttribute("News") == nil then
                                            v57 = v56 + 0.5
                                            v59 = true
                                        else
                                            v58 = true
                                        end
                                    end
                                else
                                    v60 = true
                                end

                                if v58 then
                                    v57 = 0
                                    v59 = true
                                end

                                if v59 then
                                    v56 = v57
                                end

                                if v60 then
                                    v48 = false
                                    return
                                end
                            end

                            local joinPopup = localPlayer:GetAttribute("JoinPopup")
                            local v64 = joinPopup ~= nil and joinPopup ~= "Veteran" and joinPopup ~= "News"
                            if v64 then
                                return
                            end

                            localPlayer:SetAttribute("JoinPopup", "Veteran")

                            v47 = v47
                                or buildReveal(
                                    "Veteran",
                                    "VETERAN BONUS",
                                    "Thanks for fighting with us before Season 1",
                                    "25% of the shards you invested, back as crate tickets. Open crates in the SHOP!",
                                    function(a65)
                                        --[[
                                          line: 140
                                          upvalues:
                                            wallet (copy, index: 1)
                                            v48 (ref,  index: 2)
                                        ]]
                                        if not a65.demo then
                                            wallet.VeteranSeen()
                                        end

                                        v48 = false
                                    end
                                )

                            local v66 = v47
                            v66.tickets = math.floor((tonumber(v54.tickets) or 0))
                            v66.demo = false
                            a3.MenuManager.Open("Veteran")
                        end
                    )
                end
            end
        end

        wallet.Changed:Connect(tryVeteran)
        tryVeteran()
        local v67 = {}
        local v68 = {tickets = 0, place = 0, waiting = false}

        local function veteranFirst()
            --[[
              name: veteranFirst
              line: 203
              upvalues:
                wallet (copy, index: 1)
                v48 (ref,  index: 2)
            ]]
            local v70 = wallet.Veteran()
            return v48 and v70 ~= nil and not v70.seen
        end

        local function buildGift(key)
            --[[
              name: buildGift
              line: 207
              upvalues:
                v67 (copy, index: 1)
                buildReveal (copy, index: 2)
            ]]
            local v73 = v67[key]
            if not v73 then
                v67[key] = buildReveal("TribeGift" .. key, `#{key} TRIBE OF THE WEEK`, "Your tribe placed on the weekly Glory board", "A gift for every member who fought for it. Open crates in the SHOP!", function()
                    --[[
                      line: 211
                    ]]
                end)
            end

            return v67[key]
        end

        local function showGift()
            --[[
              name: showGift
              line: 215
              upvalues:
                v68 (copy, index: 1)
                state (copy, index: 2)
                a3 (copy, index: 3)
                localPlayer (copy, index: 4)
                wallet (copy, index: 5)
                v48 (ref,  index: 6)
                v67 (copy, index: 7)
                buildReveal (copy, index: 8)
            ]]
            if v68.waiting or v68.tickets <= 0 then
                return
            end

            v68.waiting = true

            task.spawn(
                function()
                    --[[
                      line: 220
                      upvalues:
                        state (copy, index: 1)
                        a3 (copy, index: 2)
                        localPlayer (copy, index: 3)
                        wallet (copy, index: 4)
                        v48 (ref,  index: 5)
                        v68 (copy, index: 6)
                        v67 (copy, index: 7)
                        buildReveal (copy, index: 8)
                    ]]
                    local v75 = 0

                    while v75 < 2 do
                        local v76
                        task.wait(0.5)

                        if state.InMatch()
                            or a3.MenuManager.Current() ~= nil
                            or a3.HudHidden
                            or time() < 8
                            or localPlayer:GetAttribute("News") ~= nil
                        then
                            v76 = 0
                        else
                            local v77 = wallet.Veteran()
                            local v78 = v48 and v77 ~= nil and not v77.seen

                            if v78 then
                                v76 = 0
                            else
                                v76 = v75 + 0.5
                            end
                        end

                        v75 = v76
                    end

                    local clampedValue = math.clamp(v68.place, 1, 3)

                    if not v67[clampedValue] then
                        v67[clampedValue] = buildReveal("TribeGift" .. clampedValue, `#{clampedValue} TRIBE OF THE WEEK`, "Your tribe placed on the weekly Glory board", "A gift for every member who fought for it. Open crates in the SHOP!", function()
                            --[[
                              line: 211
                            ]]
                        end)
                    end

                    v67[clampedValue].tickets = v68.tickets
                    v68.tickets = 0
                    v68.place = 0
                    v68.waiting = false
                    a3.MenuManager.Open("TribeGift" .. clampedValue)
                end
            )
        end

        wallet.Granted:Connect(
            function(a80, a81, a82)
                --[[
                  line: 239
                  upvalues:
                    v68 (copy, index: 1)
                    state (copy, index: 2)
                    a3 (copy, index: 3)
                    localPlayer (copy, index: 4)
                    wallet (copy, index: 5)
                    v48 (ref,  index: 6)
                    v67 (copy, index: 7)
                    buildReveal (copy, index: 8)
                ]]
                local number = tonumber(string.match(tostring(a81), "^tribeTop(%d)$"))

                if not number or type(a80) ~= "table" or a80.kind ~= "tickets" then
                    return
                end

                local amount = type(a82) == "table" and a82.amount
                local flooredValue = math.floor((tonumber(amount) or tonumber(a80.amount) or 0))

                if flooredValue <= 0 then
                    return
                end

                v68.tickets += flooredValue
                v68.place = if v68.place == 0 then number else math.min(v68.place, number)

                if not v68.waiting and not (v68.tickets <= 0) then
                    v68.waiting = true

                    task.spawn(
                        function()
                            --[[
                              line: 220
                              upvalues:
                                state (copy, index: 1)
                                a3 (copy, index: 2)
                                localPlayer (copy, index: 3)
                                wallet (copy, index: 4)
                                v48 (ref,  index: 5)
                                v68 (copy, index: 6)
                                v67 (copy, index: 7)
                                buildReveal (copy, index: 8)
                            ]]
                            local v86 = 0

                            while v86 < 2 do
                                local v87
                                task.wait(0.5)

                                if state.InMatch()
                                    or a3.MenuManager.Current() ~= nil
                                    or a3.HudHidden
                                    or time() < 8
                                    or localPlayer:GetAttribute("News") ~= nil
                                then
                                    v87 = 0
                                else
                                    local v88 = wallet.Veteran()
                                    local v89 = v48 and v88 ~= nil and not v88.seen

                                    if v89 then
                                        v87 = 0
                                    else
                                        v87 = v86 + 0.5
                                    end
                                end

                                v86 = v87
                            end

                            local clampedValue = math.clamp(v68.place, 1, 3)

                            if not v67[clampedValue] then
                                v67[clampedValue] = buildReveal("TribeGift" .. clampedValue, `#{clampedValue} TRIBE OF THE WEEK`, "Your tribe placed on the weekly Glory board", "A gift for every member who fought for it. Open crates in the SHOP!", function()
                                    --[[
                                      line: 211
                                    ]]
                                end)
                            end

                            v67[clampedValue].tickets = v68.tickets
                            v68.tickets = 0
                            v68.place = 0
                            v68.waiting = false
                            a3.MenuManager.Open("TribeGift" .. clampedValue)
                        end
                    )
                end
            end
        )

        if runService:IsStudio() and a3.Debug then
            a3.Debug.walletHud = function(a91, a92)
                --[[
                  line: 254
                  upvalues:
                    v47 (ref,  index: 1)
                    buildReveal (copy, index: 2)
                    wallet (copy, index: 3)
                    v48 (ref,  index: 4)
                    a3 (copy, index: 5)
                    v67 (copy, index: 6)
                    localPlayer (copy, index: 7)
                ]]
                if a91 == "veteran" then
                    v47 = v47
                        or buildReveal(
                            "Veteran",
                            "VETERAN BONUS",
                            "Thanks for fighting with us before Season 1",
                            "25% of the shards you invested, back as crate tickets. Open crates in the SHOP!",
                            function(a93)
                                --[[
                                  line: 140
                                  upvalues:
                                    wallet (copy, index: 1)
                                    v48 (ref,  index: 2)
                                ]]
                                if not a93.demo then
                                    wallet.VeteranSeen()
                                end

                                v48 = false
                            end
                        )

                    local v94 = v47
                    v94.tickets = tonumber(a92) or 12
                    v94.demo = true
                    a3.MenuManager.Open("Veteran")

                    return true
                end

                if a91 ~= "tribeGift" then
                    return {daily = wallet.DailySummary(), joinPopup = localPlayer:GetAttribute("JoinPopup") or false}
                end

                local clampedValue = math.clamp((tonumber(a92) or 1), 1, 3)

                if not v67[clampedValue] then
                    v67[clampedValue] = buildReveal("TribeGift" .. clampedValue, `#{clampedValue} TRIBE OF THE WEEK`, "Your tribe placed on the weekly Glory board", "A gift for every member who fought for it. Open crates in the SHOP!", function()
                        --[[
                          line: 211
                        ]]
                    end)
                end

                v67[clampedValue].tickets = 30
                a3.MenuManager.Open("TribeGift" .. math.clamp(tonumber(a92) or 1, 1, 3))

                return true
            end
        end
    end)
}