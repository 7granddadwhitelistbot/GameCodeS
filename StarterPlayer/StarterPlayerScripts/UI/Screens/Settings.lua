local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local guiService = game:GetService("GuiService")
local Keybinds = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Keybinds"))
local HudColors = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("HudColors"))
local Crosshair = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Crosshair"))
local v8 = {}

local function pct(a10)
    --[[
      name: pct
      line: 75
    ]]
    return string.format("%d%%", (math.floor((a10 * 100) + 0.5)))
end

local function whole(a12)
    --[[
      name: whole
      line: 78
    ]]
    return (tostring((math.floor(a12 + 0.5))))
end

local v13 = {
    {
        title = "CAMERA",
        items = {
            {
                key = "sensitivity",
                kind = "slider",
                label = "CAMERA SENSITIVITY",
                desc = "How fast the camera turns",
                step = 0.05,
                notPad = true,
                fmt = (function(a14: number)
                    --[[
                      name: fmt
                      line: 86
                    ]]
                    return string.format("%.2fx", a14)
                end)
            },
            {
                key = "padSensitivity",
                kind = "slider",
                label = "CONTROLLER SENSITIVITY",
                desc = "How fast the right stick turns the camera",
                step = 0.05,
                padOnly = true,
                fmt = (function(a15: number)
                    --[[
                      name: fmt
                      line: 89
                    ]]
                    return string.format("%.2fx", a15)
                end)
            },
            {key = "padInvertY", kind = "switch", label = "INVERT Y", desc = "Push the stick up to look down", padOnly = true},
            {
                key = "fov",
                kind = "slider",
                label = "FIELD OF VIEW",
                desc = "How much of the map you see",
                step = 1,
                round = true,
                fmt = (function(a16)
                    --[[
                      name: fmt
                      line: 93
                    ]]
                    return (tostring((math.floor(a16 + 0.5))))
                end)
            },
            {key = "aimZoom", kind = "slider", label = "AIM ZOOM", desc = "How far aiming zooms in", step = 0.05, fmt = pct},
            {
                key = "aimSensitivity",
                kind = "slider",
                label = "AIM SENSITIVITY",
                desc = "How fast the camera turns while aiming",
                step = 0.05,
                fmt = (function(a17: number)
                    --[[
                      name: fmt
                      line: 99
                    ]]
                    return string.format("%.2fx", a17)
                end)
            },
            {key = "aimAssist", kind = "switch", label = "AIM ASSIST", desc = "Helps your aim stay on enemies", assistOnly = true},
            {key = "firstPerson", kind = "switch", label = "FIRST PERSON", desc = "Start in first person", capAction = "View", pad = Enum.KeyCode.DPadUp},
            {key = "viewBobbing", kind = "switch", label = "VIEW BOBBING", desc = "Camera bounce as you walk in first person"}
        }
    },
    {
        title = "CROSSHAIR",
        preview = true,
        items = {
            {key = "crosshair", kind = "switch", label = "CROSSHAIR", desc = "Off: no crosshair (for your own overlay)"},
            {
                key = "crosshairShape",
                kind = "slider",
                label = "CROSSHAIR SHAPE",
                desc = "Auto: every weapon has its own",
                step = 1,
                round = true,
                fmt = (function(a18)
                    --[[
                      name: fmt
                      line: 115
                      upvalues:
                        Crosshair (copy, index: 1)
                    ]]
                    return Crosshair.SHAPES[math.floor(a18 + 0.5) + 1] or Crosshair.SHAPES[1]
                end)
            },
            {
                key = "crosshairColor",
                kind = "slider",
                label = "CROSSHAIR COLOR",
                desc = "The colour of your crosshair",
                step = 1,
                round = true,
                fmt = (function(a19)
                    --[[
                      name: fmt
                      line: 118
                      upvalues:
                        HudColors (copy, index: 1)
                    ]]
                    return HudColors.Pick(HudColors.CROSSHAIR, a19).name
                end),
                tint = (function(a20)
                    --[[
                      name: tint
                      line: 120
                      upvalues:
                        HudColors (copy, index: 1)
                    ]]
                    return HudColors.Pick(HudColors.CROSSHAIR, a20).color
                end)
            },
            {key = "crosshairLength", kind = "slider", label = "LINE LENGTH", desc = "Longer lines, or a bigger circle", step = 1, round = true, fmt = whole},
            {key = "crosshairThickness", kind = "slider", label = "LINE THICKNESS", desc = "How thick the lines are", step = 1, round = true, fmt = whole},
            {key = "crosshairGap", kind = "slider", label = "CENTER GAP", desc = "Space between the center and the lines", step = 1, round = true, fmt = whole},
            {key = "crosshairDot", kind = "slider", label = "CENTER DOT", desc = "The size of the middle dot, 0 = none", step = 1, round = true, fmt = whole},
            {key = "crosshairOutline", kind = "switch", label = "DARK OUTLINE", desc = "Easier to see on bright ground"},
            {key = "crosshairOpacity", kind = "slider", label = "OPACITY", desc = "Lower: the crosshair is see-through", step = 0.05, fmt = pct},
            {key = "trueAim", kind = "switch", label = "TRUE AIM DOT", desc = "The dot moves to where a blocked shot lands"},
            {
                key = "outlineColor",
                kind = "slider",
                label = "ENEMY OUTLINE",
                desc = "The colour enemies are outlined in",
                step = 1,
                round = true,
                fmt = (function(a21)
                    --[[
                      name: fmt
                      line: 131
                      upvalues:
                        HudColors (copy, index: 1)
                    ]]
                    return HudColors.Pick(HudColors.OUTLINE, a21).name
                end),
                tint = (function(a22)
                    --[[
                      name: tint
                      line: 133
                      upvalues:
                        HudColors (copy, index: 1)
                    ]]
                    return HudColors.Pick(HudColors.OUTLINE, a22).color
                end)
            }
        }
    },
    {title = "AUDIO", items = {{key = "music", kind = "slider", label = "MUSIC", desc = "Lobby and match music", step = 0.05, fmt = pct}, {key = "sfx", kind = "slider", label = "SOUND EFFECTS", desc = "Combat, menus and ambience", step = 0.05, fmt = pct}}},
    {title = "PARTY", items = {{key = "friendsOnlyInvites", kind = "switch", label = "FRIENDS-ONLY INVITES", desc = "Only your Roblox friends can invite you to a party"}}},
    {
        title = "CONTROLS",
        touchOnly = true,
        items = {
            {kind = "action", label = "BUTTON LAYOUT", desc = "Move and resize your buttons and the hotbar"},
            {key = "attackAim", kind = "switch", label = "AIM WITH ATTACK BUTTON", desc = "Drag the attack button to turn the camera"},
            {
                key = "swapButton",
                kind = "slider",
                label = "QUICK SWAP BUTTON",
                desc = "An extra button: last or next weapon",
                step = 1,
                round = true,
                fmt = (function(a23)
                    --[[
                      name: fmt
                      line: 162
                    ]]
                    if 1.5 <= a23 then
                        return "NEXT"
                    end

                    if 0.5 <= a23 then
                        return "LAST"
                    end

                    return "NONE"
                end)
            }
        }
    },
    {title = "CONTROLS", keyboardOnly = true, keybinds = true, items = {}},
    {title = "CONTROLLER", padbinds = true, items = {}},
    {
        title = "STAGING",
        staging = true,
        items = {
            {kind = "action", run = "replayNewPlayer", button = "REPLAY", label = "REPLAY NEW-PLAYER FLOW", desc = "Welcome card, first match and starter loadouts again"},
            {kind = "action", run = "replayFullHub", button = "REPLAY", label = "REPLAY WITH A FULL HUB", desc = "New player again; FIGHT sends you to a match server"},
            {kind = "action", run = "showTrailer", button = "PLAY", label = "PLAY SEASON TRAILER", desc = "The season intro returning players see first"},
            {kind = "action", run = "showNews", button = "SHOW", label = "SHOW SEASON HUB", desc = "The season hub (after the trailer)"},
            {key = "moveDebug", kind = "switch", session = true, label = "MOVEMENT DEBUG", desc = "Overlay: fps, rollbacks, corrections per stop"},
            {key = "bodySmoothing", kind = "switch", session = true, label = "BODY SMOOTHING", desc = "On: a smooth visual copy; off: your character at 60 Hz steps"},
            {key = "premiumTest", kind = "switch", session = true, label = "PREMIUM QUEUE ACCESS", desc = "Count as a paying player with an old account (test)"}
        }
    }
}
local v24 = {winW = 720, rowH = 64, pad = 18, label = 19, desc = 16, title = 16, cap = 22, switchW = 58, trackW = 236, trackH = 8, knob = 22, valueW = 64, value = 19, sectionGap = 18, titleGap = 8, footerBtn = 52, footerTop = 16, button = 20, preview = 116, kbRowH = 52, chipW = 124, chipH = 36, chipText = 16, chipGap = 8, itemGap = 6, kbHeader = 34}
local v25 = {winW = 880, rowH = 74, pad = 20, label = 22, desc = 17, title = 18, cap = 24, switchW = 70, trackW = 272, trackH = 10, knob = 28, valueW = 78, value = 22, sectionGap = 18, titleGap = 8, footerBtn = 58, footerTop = 14, button = 22, preview = 112, kbRowH = 60, chipW = 136, chipH = 42, chipText = 18, chipGap = 8, itemGap = 6, kbHeader = 38}
local backgroundColor3 = Color3.fromRGB(58, 63, 78)
local textColor3 = Color3.fromRGB(142, 149, 166)

function v8.Init(a28)
    --[[
      name: Init
      line: 211
      upvalues:
        v24 (copy, index: 1)
        players (copy, index: 2)
        guiService (copy, index: 3)
        userInputService (copy, index: 4)
        textColor3 (copy, index: 5)
        backgroundColor3 (copy, index: 6)
        Keybinds (copy, index: 7)
        Crosshair (copy, index: 8)
        HudColors (copy, index: 9)
        v25 (copy, index: 10)
        v13 (copy, index: 11)
        runService (copy, index: 12)
    ]]
    local ui = a28.UI
    local theme = a28.Theme
    local state = a28.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local SettingsStore = require(script.Parent.Parent.SettingsStore)
    local v35 = ui.Window(
        {
            Name = "Settings",
            Title = "SETTINGS",
            Size = UDim2.fromOffset(v24.winW, 640),
            Parent = a28.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 221
                  upvalues:
                    a28 (copy, index: 1)
                ]]
                a28.MenuManager.Close("Settings")
            end)
        }
    )
    local content = v35.Content
    local v37 = {}
    local v38 = {}
    local v39 = {}
    local v40 = {}
    local selectedObject = nil
    local ui2 = nil
    local ui3 = nil
    local v44 = nil
    local v45 = nil
    local v46 = 640
    local v47 = v24
    local v48 = nil
    local timestamp = 0
    local v50 = false
    local count = 0
    local v52 = {}
    local v53 = {}
    local v54 = nil

    local function addNav(items, a57)
        --[[
          name: addNav
          line: 251
          upvalues:
            v52 (ref, index: 1)
        ]]
        table.insert(v52, {items = items, land = a57 or items[1]})

        for v58, v59 in items do
            pcall(
                function()
                    --[[
                      line: 254
                      upvalues:
                        v59 (copy, index: 1)
                        v58 (copy, index: 2)
                        items (copy, index: 3)
                    ]]
                    if v58 == 1 then
                        v59.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                    end

                    if v58 == #items then
                        v59.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
                    end
                end
            )
        end
    end

    local function leaveCost()
        --[[
          name: leaveCost
          line: 269
          upvalues:
            state (copy, index: 1)
            players (copy, index: 2)
        ]]
        local match = state.Match
        local phase = match and match.phase

        if workspace:GetAttribute("CustomServer") == true then
            return "You'll wait in this server's lobby until the next match.", false
        end

        if phase == "MatchEnd" then
            return "The match is over. Your result and rewards are kept.", false
        end

        if phase == "RoundEnd" and match and type(match.teams) == "table" then
            for _, team in match.teams do
                if type(team) == "table" then
                    local number = tonumber(team.score) or 0

                    if not (state.RoundsToWin() <= number) then
                        continue
                    end

                    return "The match is decided. Your result and rewards are kept.", false
                end
            end
        end

        if phase == "Intro" then
            local round = match and match.round

            if (tonumber(round) or 1) <= 1 then
                return "The match hasn't started yet. Nothing is recorded.", false
            end
        end

        local v67 = "You'll forfeit: it counts as a loss with no XP, and a bot takes your place."
        local number = tonumber(players.LocalPlayer:GetAttribute("Streak")) or 0

        if 2 <= number then
            v67 ..= string.format("\nYour 🔥 %d win streak ends.", number)
        end

        return v67, true
    end

    local v69 = nil

    local function closeConfirm()
        --[[
          name: closeConfirm
          line: 297
          upvalues:
            v69 (ref, index: 1)
        ]]
        if v69 then
            v69.layer.Visible = false
        end
    end

    local function openConfirm()
        --[[
          name: openConfirm
          line: 302
          upvalues:
            v69 (ref,  index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            v35 (copy, index: 5)
            closeConfirm (copy, index: 6)
            fonts (copy, index: 7)
            a28 (copy, index: 8)
            leaveCost (copy, index: 9)
            guiService (copy, index: 10)
        ]]
        if not v69 then
            local newUi = ui.new
            local v73 = {Name = "LeaveConfirm", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 40, [1] = (ui.Corner((theme.Radius.Window
                or UDim.new(0, 18)))), Parent = v35.Holder}
            local ui2 = newUi("TextButton", v73)
            ui2.Activated:Connect(closeConfirm)
            local v75 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(470, 250), Radius = UDim.new(0, 16), Parent = ui2})
            ui.new("TextButton", {Name = "Sink", BackgroundTransparency = 1, Text = "", Selectable = false, ZIndex = 41, Size = UDim2.fromScale(1, 1), Parent = v75})

            pcall(
                function()
                    --[[
                      line: 328
                      upvalues:
                        v75 (copy, index: 1)
                    ]]
                    v75.SelectionGroup = true
                    v75.SelectionBehaviorUp, v75.SelectionBehaviorDown = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
                    v75.SelectionBehaviorLeft, v75.SelectionBehaviorRight = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
                end
            )

            ui.DisplayText({Name = "Title", Text = "LEAVE MATCH?", TextSize = 36, ZIndex = 42, Position = UDim2.fromOffset(0, 24), Size = UDim2.new(1, 0, 0, 40), TextColor3 = colors.Text, Parent = v75})

            v69 = {
                layer = ui2,
                card = v75,
                body = ui.new("TextLabel", {Name = "Body", Text = "", TextSize = 19, TextWrapped = true, ZIndex = 42, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 74), Size = UDim2.new(1, -56, 0, 70), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = v75}),
                stay = ui.Button({Name = "Stay", Text = "STAY", TextSize = 22, Style = "Dark", ZIndex = 43, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 28, 1, -24), Size = UDim2.fromOffset(196, 58), Parent = v75, OnClick = closeConfirm}),
                go = ui.Button(
                    {
                        Name = "Leave",
                        Text = "LEAVE",
                        TextSize = 22,
                        Style = "Danger",
                        ZIndex = 43,
                        AnchorPoint = Vector2.new(1, 1),
                        Position = UDim2.new(1, -28, 1, -24),
                        Size = UDim2.fromOffset(196, 58),
                        Parent = v75,
                        OnClick = (function()
                            --[[
                              name: OnClick
                              line: 379
                              upvalues:
                                v69 (ref,  index: 1)
                                a28 (copy, index: 2)
                            ]]
                            if v69 then
                                v69.layer.Visible = false
                            end

                            a28.MenuManager.Close("Settings")
                            a28.QueueAction("LeaveMatch")
                        end)
                    }
                )
            }
        end

        local v76 = v69
        local text, v78 = leaveCost()
        v76.body.Text = text
        v76.body.TextColor3 = if v78 then colors.Text else colors.TextDim
        v76.layer.Visible = true
        ui.Enter(v76.card, Vector2.new(0, 16), 0, UDim2.fromScale(0.5, 0.5))

        if ui.Gamepad then
            guiService.SelectedObject = v76.stay.Instance
        end
    end

    local function showControls()
        --[[
          name: showControls
          line: 398
          upvalues:
            ui (copy, index: 1)
            a28 (copy, index: 2)
        ]]
        return ui.Touch and (a28.OpenTouchEditor ~= nil)
    end

    local function lastIsGamepad()
        --[[
          name: lastIsGamepad
          line: 401
          upvalues:
            ui (copy, index: 1)
        ]]
        return ui.Gamepad
    end

    local function showKeybinds()
        --[[
          name: showKeybinds
          line: 405
          upvalues:
            ui (copy, index: 1)
            userInputService (copy, index: 2)
        ]]
        return not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
    end

    local v82 = false

    local function showAssist()
        --[[
          name: showAssist
          line: 410
          upvalues:
            ui (copy, index: 1)
            v82 (ref,  index: 2)
        ]]
        return ui.Touch or ui.Gamepad or v82
    end

    local function modeKey()
        --[[
          name: modeKey
          line: 413
          upvalues:
            ui (copy, index: 1)
            a28 (copy, index: 2)
            userInputService (copy, index: 3)
            v82 (ref,  index: 4)
        ]]
        local v85 = ui.Compact and "c" or "d"
        local v86 = ui.Touch and a28.OpenTouchEditor ~= nil
        local v87 = v86 and "t" or ""
        local v88 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v89 = v88 and "k" or ""
        local v90 = ui.Touch or ui.Gamepad or v82
        local v91 = v90 and "a" or ""
        local v92 = ui.Gamepad and "p" or ""

        return v85 .. v87 .. v89 .. v91 .. v92
    end

    local selectionImageObject = ui.new("Frame", {Name = "SettingsSelection", Size = UDim2.fromScale(1, 1), ui.Corner(12), ui.Stroke(colors.Accent, 2, 0)})

    local function setHighlight(a95, backgroundTransparency)
        --[[
          name: setHighlight
          line: 427
          upvalues:
            ui (copy, index: 1)
            theme (copy, index: 2)
        ]]
        ui.Tween(a95, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
    end

    local v97 = nil

    local function hookRowFeedback(a99, a100)
        --[[
          name: hookRowFeedback
          line: 432
          upvalues:
            ui (copy, index: 1)
            theme (copy, index: 2)
            v97 (ref,  index: 3)
        ]]
        local v101 = false

        a99.MouseEnter:Connect(
            function()
                --[[
                  line: 434
                  upvalues:
                    ui (copy, index: 1)
                    v101 (ref,  index: 2)
                    a100 (copy, index: 3)
                    theme (copy, index: 4)
                ]]
                if not ui.Touch then
                    v101 = true
                    ui.Tween(a100, theme.Tween.Fast, {BackgroundTransparency = 0.955})
                end
            end
        )

        a99.MouseLeave:Connect(
            function()
                --[[
                  line: 440
                  upvalues:
                    v101 (ref,  index: 1)
                    a100 (copy, index: 2)
                    v97 (ref,  index: 3)
                    ui (copy, index: 4)
                    theme (copy, index: 5)
                ]]
                v101 = false
                local backgroundTransparency = v97 ~= a100 and 1 or 0.94
                ui.Tween(a100, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
            end
        )

        if a99:IsA("GuiButton") then
            a99.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 445
                      upvalues:
                        a100 (copy, index: 1)
                        ui (copy, index: 2)
                        theme (copy, index: 3)
                    ]]
                    local v103 = a100
                    ui.Tween(v103, theme.Tween.Fast, {BackgroundTransparency = 0.93})
                end
            )

            a99.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 448
                      upvalues:
                        a100 (copy, index: 1)
                        v101 (ref,  index: 2)
                        ui (copy, index: 3)
                        theme (copy, index: 4)
                    ]]
                    local backgroundTransparency = v101 and 0.955 or 1
                    ui.Tween(a100, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
                end
            )
        end
    end

    local function tick(a106)
        --[[
          name: tick
          line: 454
          upvalues:
            timestamp (ref,  index: 1)
            a28 (copy, index: 2)
        ]]
        if 0.06 < os.clock() - timestamp then
            timestamp = os.clock()
            a28.Sounds.Play("Tick", {volume = 0.2, pitch = (a106 * 0.6) + 0.8})
        end
    end

    local function setSlider(slider, a109)
        --[[
          name: setSlider
          line: 461
          upvalues:
            SettingsStore (copy, index: 1)
            tick (copy, index: 2)
        ]]
        local key = slider.key
        local range = SettingsStore.RANGES[key]

        if slider.round then
            a109 = math.floor(a109 + 0.5)
        elseif slider.step then
            a109 = math.floor((a109 / slider.step) + 0.5) * slider.step
        end

        SettingsStore.Set(key, a109, "batch")
        tick((SettingsStore.Get(key) - range[1]) / (range[2] - range[1]))
    end

    local function textBlock(parent, a114, a115)
        --[[
          name: textBlock
          line: 474
          upvalues:
            ui (copy, index: 1)
            v47 (ref,  index: 2)
            fonts (copy, index: 3)
            colors (copy, index: 4)
            textColor3 (copy, index: 5)
        ]]
        local parent2 = ui.new("Frame", {Name = "Text", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v47.pad, 0.5, 0), Size = UDim2.new(1, -(((v47.pad * 2) + a115) + 16), 0, v47.label + 4 + v47.desc), Parent = parent})
        local parent3 = ui.new("Frame", {Name = "Line", Size = UDim2.new(1, 0, 0, v47.label), (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
        ui.new("TextLabel", {Name = "Label", LayoutOrder = 1, Text = a114.label, FontFace = fonts.Heavy, TextSize = v47.label, TextColor3 = colors.Text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Left, Parent = parent3})

        if a114.capAction then
            ui.ActionCap(a114.capAction, {LayoutOrder = 2, Height = v47.cap, TextSize = v47.cap - 8, Gamepad = a114.pad, Parent = parent3})
        elseif a114.cap then
            ui.KeyCap(a114.cap, {LayoutOrder = 2, Height = v47.cap, TextSize = v47.cap - 8, Gamepad = a114.pad, Parent = parent3})
        end

        ui.new("TextLabel", {Name = "Desc", Text = a114.desc, FontFace = fonts.SemiBold, TextSize = v47.desc, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(0, v47.label + 4), Size = UDim2.new(1, 0, 0, v47.desc), Parent = parent2})
    end

    local function rowBase(a119: string, parent, layoutOrder, item)
        --[[
          name: rowBase
          line: 519
          upvalues:
            ui (copy, index: 1)
            v47 (ref,  index: 2)
            colors (copy, index: 3)
            selectionImageObject (copy, index: 4)
            v40 (ref,  index: 5)
            addNav (copy, index: 6)
        ]]
        local newUi = ui.new
        local v124 = {Name = item.key or item.label, Size = UDim2.new(1, 0, 0, v47.rowH), LayoutOrder = layoutOrder, Parent = parent}
        local parent2 = newUi(a119, v124)

        if 1 < layoutOrder then
            ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v47.pad, 0), Size = UDim2.new(1, -v47.pad * 2, 0, 1), Parent = parent2})
        end

        local ui2 = ui.new("Frame", {Name = "Highlight", BackgroundColor3 = colors.White, BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, -8, 1, -8), (ui.Corner(9)), Parent = parent2})
        parent2.SelectionImageObject = selectionImageObject
        v40[parent2] = ui2
        addNav({parent2})

        return parent2, ui2
    end

    local function sliderRow(ui3, layoutOrder, item)
        --[[
          name: sliderRow
          line: 551
          upvalues:
            SettingsStore (copy, index: 1)
            v47 (ref,  index: 2)
            rowBase (copy, index: 3)
            textBlock (copy, index: 4)
            ui (copy, index: 5)
            fonts (copy, index: 6)
            colors (copy, index: 7)
            backgroundColor3 (copy, index: 8)
            theme (copy, index: 9)
            v39 (ref,  index: 10)
            hookRowFeedback (copy, index: 11)
            selectedObject (ref,  index: 12)
            v37 (ref,  index: 13)
            v48 (ref,  index: 14)
            ui2 (ref,  index: 15)
        ]]
        local key = item.key
        local range = SettingsStore.RANGES[key]
        local v133 = v47.trackW + 16 + v47.valueW
        local parent, v135 = rowBase("Frame", ui3, layoutOrder, item)
        textBlock(parent, item, v133)
        local parent2 = ui.new("Frame", {Name = "Control", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -v47.pad, 0, 0), Size = UDim2.new(0, v133, 1, 0), Parent = parent})
        local ui4 = ui.new("TextLabel", {Name = "Value", Text = "", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(v47.valueW, v47.value + 4), FontFace = fonts.Heavy, TextSize = v47.value, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent2})
        local ui5 = ui.new("Frame", {Name = "Track", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(v47.trackW, v47.trackH), BackgroundColor3 = backgroundColor3, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
        local ui6 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Accent, (ui.Corner(theme.Radius.Pill)), Parent = ui5})
        local knob = ui.new("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(v47.knob, v47.knob), BackgroundColor3 = colors.Bone, ZIndex = 2, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.AccentDark, 2, 0.1)), Parent = ui5})
        local ui7 = ui.new("TextButton", {Name = "Hit", ZIndex = 5, Selectable = false, Position = UDim2.fromOffset(-14, 0), Size = UDim2.new(1, 14 + v47.pad, 1, 0), Parent = parent2})
        parent.Selectable = true

        pcall(
            function()
                --[[
                  line: 614
                  upvalues:
                    parent (copy, index: 1)
                ]]
                parent.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                parent.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
            end
        )

        v39[parent] = item
        hookRowFeedback(ui7, v135)
        selectedObject = selectedObject or parent

        v37[key] = function(a142, a143)
            --[[
              line: 621
              upvalues:
                range (copy, index: 1)
                ui4 (copy, index: 2)
                item (copy, index: 3)
                ui6 (copy, index: 4)
                knob (copy, index: 5)
                ui (copy, index: 6)
                theme (copy, index: 7)
            ]]
            local clampedValue = math.clamp((a142 - range[1]) / (range[2] - range[1]), 0, 1)
            ui4.Text = item.fmt(a142)

            if item.tint then
                local v145 = item.tint(a142)
                ui4.TextColor3 = v145
                ui6.BackgroundColor3 = v145
            end

            if a143 then
                ui6.Size = UDim2.fromScale(clampedValue, 1)
                knob.Position = UDim2.fromScale(clampedValue, 0.5)

                return
            end

            ui.Tween(ui6, theme.Tween.Fast, {Size = UDim2.fromScale(clampedValue, 1)})
            ui.Tween(knob, theme.Tween.Fast, {Position = UDim2.fromScale(clampedValue, 0.5)})
        end

        ui7.MouseButton1Down:Connect(
            function()
                --[[
                  line: 637
                  upvalues:
                    v48 (ref,  index: 1)
                    item (copy, index: 2)
                    ui5 (copy, index: 3)
                    knob (copy, index: 4)
                    ui2 (ref,  index: 5)
                    ui (copy, index: 6)
                    theme (copy, index: 7)
                ]]
                v48 = {item = item, track = ui5, knob = knob}

                if ui2 then
                    ui2.ScrollingEnabled = false
                end

                ui.Tween(ui.GetScaleObj(knob), theme.Tween.PopSmall, {Scale = 1.2})
            end
        )
    end

    local function sessionSwitch(a147)
        --[[
          name: sessionSwitch
          line: 647
          upvalues:
            a28 (copy, index: 1)
        ]]
        if a147 == "moveDebug" then
            return a28.MoveDebugShown, a28.MoveDebugToggle
        end

        if a147 == "bodySmoothing" then
            return a28.BodySmoothingOn, a28.BodySmoothingToggle
        end

        if a147 == "premiumTest" then
            return a28.PremiumTestOn, a28.PremiumTestToggle
        end

        return nil, nil
    end

    local function switchRow(ui2, layoutOrder, item)
        --[[
          name: switchRow
          line: 658
          upvalues:
            rowBase (copy, index: 1)
            ui (copy, index: 2)
            v47 (ref,  index: 3)
            textBlock (copy, index: 4)
            hookRowFeedback (copy, index: 5)
            selectedObject (ref,  index: 6)
            v37 (ref,  index: 7)
            a28 (copy, index: 8)
            SettingsStore (copy, index: 9)
            v38 (ref,  index: 10)
        ]]
        local key = item.key
        local parent, v154 = rowBase("TextButton", ui2, layoutOrder, item)
        local v155 = ui.Switch({Width = v47.switchW, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v47.pad, 0.5, 0), Parent = parent})
        textBlock(parent, item, v47.switchW)
        hookRowFeedback(parent, v154)
        selectedObject = selectedObject or parent

        v37[key] = function(a156, a157)
            --[[
              line: 671
              upvalues:
                item (copy, index: 1)
                key (copy, index: 2)
                a28 (copy, index: 3)
                v155 (copy, index: 4)
            ]]
            local v158

            if not item.session then
                v155:Set(0.5 <= a156, a157)
                return
            end

            local key2 = key

            if key2 == "moveDebug" then
                v158 = a28.MoveDebugShown
                local _ = a28.MoveDebugToggle
            elseif key2 == "bodySmoothing" then
                v158 = a28.BodySmoothingOn
                local _ = a28.BodySmoothingToggle
            elseif key2 == "premiumTest" then
                v158 = a28.PremiumTestOn
                local _ = a28.PremiumTestToggle
            else
                v158 = nil
            end

            local v163 = v158 ~= nil and v158() == true
            v155:Set(v163, a157)
        end

        local function flip()
            --[[
              name: flip
              line: 679
              upvalues:
                item (copy, index: 1)
                key (copy, index: 2)
                a28 (copy, index: 3)
                v155 (copy, index: 4)
                SettingsStore (copy, index: 5)
            ]]
            if not item.session then
                local pitch
                local v166 = SettingsStore.Get(key) < 0.5
                local set = SettingsStore.Set
                local v168 = v166 and 1 or 0
                set(key, v168, "batch")
                local play = a28.Sounds.Play
                local v170 = {}

                if v166 then
                    pitch = 1.08
                else
                    pitch = 0.94
                end

                v170.pitch = pitch
                play("Click", v170)

                return
            end

            local v171, v172
            local pitch
            local key2 = key

            if key2 == "moveDebug" then
                v172 = a28.MoveDebugShown
                v171 = a28.MoveDebugToggle
            elseif key2 == "bodySmoothing" then
                v172 = a28.BodySmoothingOn
                v171 = a28.BodySmoothingToggle
            elseif key2 == "premiumTest" then
                v172 = a28.PremiumTestOn
                v171 = a28.PremiumTestToggle
            else
                v171, v172 = nil, nil
            end

            if v171 then
                v171()
            end

            local v175 = false

            if v172 == nil then
                v175 = a28
            else
                v175 = v172() == true
                v175 = a28
            end

            v155:Set(v175, false)
            local play = v175.Sounds.Play
            local v177 = {}

            if v175 then
                pitch = 1.08
            else
                pitch = 0.94
            end

            v177.pitch = pitch
            play("Click", v177)
        end

        v38[key] = flip
        parent.Activated:Connect(flip)
    end

    local function actionRow(ui2, layoutOrder, item)
        --[[
          name: actionRow
          line: 698
          upvalues:
            rowBase (copy, index: 1)
            ui (copy, index: 2)
            v47 (ref,  index: 3)
            fonts (copy, index: 4)
            colors (copy, index: 5)
            textBlock (copy, index: 6)
            hookRowFeedback (copy, index: 7)
            selectedObject (ref,  index: 8)
            a28 (copy, index: 9)
        ]]
        local parent, v183 = rowBase("TextButton", ui2, layoutOrder, item)
        local v184 = item.button and 120 or 90
        local parent2 = ui.new("Frame", {Name = "Edit", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v47.pad, 0.5, 0), Size = UDim2.fromOffset(v184, v47.label + 8), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent})
        ui.new("TextLabel", {Name = "Text", LayoutOrder = 1, Text = item.button or "EDIT", FontFace = fonts.Heavy, TextSize = v47.value, TextColor3 = colors.Accent, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), Parent = parent2})
        ui.Icon("chevRight", v47.value, colors.Accent, {LayoutOrder = 2, Parent = parent2})
        textBlock(parent, item, v184)
        hookRowFeedback(parent, v183)
        selectedObject = selectedObject or parent

        parent.Activated:Connect(
            function()
                --[[
                  line: 724
                  upvalues:
                    a28 (copy, index: 1)
                    item (copy, index: 2)
                ]]
                a28.Sounds.Play("Click")

                if item.run ~= "replayNewPlayer" and item.run ~= "replayFullHub" then
                    if item.run == "showNews" then
                        a28.MenuManager.Open("News")
                        return
                    end

                    if item.run == "showTrailer" then
                        a28.MenuManager.Open("Trailer")
                        return
                    end

                    if a28.OpenTouchEditor then
                        a28.OpenTouchEditor()
                    end

                    return
                end

                if a28.ReplayNewPlayer then
                    task.spawn(a28.ReplayNewPlayer, item.run == "replayFullHub")
                end
            end
        )
    end

    local v186 = {}
    local v187 = nil

    for _, action in Keybinds.ACTIONS do
        if action.group ~= "items" or action.max ~= 1 then
            table.insert(v186, {items = false, label = action.label, ids = {action.id}})
        else
            if not v187 then
                v187 = {label = "ITEMS", items = true, ids = {}}
                table.insert(v186, v187)
            end

            table.insert(v187.ids, action.id)
        end
    end

    local v190 = {}
    local v191 = nil
    local ui4 = nil
    local count2 = 0
    local void = colors.Void
    local ui5 = nil

    local function paintChip(a197)
        --[[
          name: paintChip
          line: 766
          upvalues:
            Keybinds (copy, index: 1)
            colors (copy, index: 2)
            ui5 (ref,  index: 3)
        ]]
        local v198 = Keybinds.Get(a197.id)
        local v199 = v198[a197.slot]
        a197.label.Text = not v199 and "—"
            or (if a197.items then Keybinds.CapFor(v199) or "?" else Keybinds.Display(v199))
        a197.label.TextColor3 = if v199 then colors.Text else colors.TextMuted
        a197.button.BackgroundTransparency = v199 and 0.35 or 0.72

        if ui5 ~= a197.button then
            a197.stroke.Color = colors.Stroke
            a197.stroke.Transparency = v199 and 0.8 or 0.9
        end
    end

    local function paintKeybinds()
        --[[
          name: paintKeybinds
          line: 776
          upvalues:
            v190 (ref,  index: 1)
            paintChip (copy, index: 2)
            v191 (ref,  index: 3)
            Keybinds (copy, index: 4)
        ]]
        for _, v202 in v190 do
            for _, v204 in v202 do
                paintChip(v204)
            end
        end

        if v191 then
            v191:SetEnabled(not Keybinds.AllDefault())
        end
    end

    local function flashChips(a206)
        --[[
          name: flashChips
          line: 786
          upvalues:
            v190 (ref,  index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
            void (copy, index: 4)
            paintChip (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local v207 = v190[a206] or {}

        for _, v209 in v207 do
            v209.button.BackgroundColor3 = colors.AccentDark
            v209.button.BackgroundTransparency = 0.05
            ui.Tween(v209.button, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = void})

            task.delay(
                0.7,
                function()
                    --[[
                      line: 791
                      upvalues:
                        v209 (copy, index: 1)
                        paintChip (copy, index: 2)
                    ]]
                    if v209.button.Parent then
                        paintChip(v209)
                    end
                end
            )

            ui.Pop(v209.button, 0.25, theme.Tween.PopSmall)
        end
    end

    local function notice(text)
        --[[
          name: notice
          line: 799
          upvalues:
            ui4 (ref,  index: 1)
            count2 (ref,  index: 2)
            ui (copy, index: 3)
            theme (copy, index: 4)
        ]]
        local ui2 = ui4
        if not ui2 then
            return
        end

        count2 += 1
        local v213 = count2
        ui2.Text = text
        ui2.TextTransparency = 0

        task.delay(
            4,
            function()
                --[[
                  line: 808
                  upvalues:
                    v213 (copy, index: 1)
                    count2 (ref,  index: 2)
                    ui2 (copy, index: 3)
                    ui (copy, index: 4)
                    theme (copy, index: 5)
                ]]
                if v213 == count2 and ui2.Parent then
                    ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                end
            end
        )
    end

    local function actionLabel(a215)
        --[[
          name: actionLabel
          line: 814
          upvalues:
            Keybinds (copy, index: 1)
        ]]
        return if const v216 = Keybinds.Action(a215) then v216.label else a215
    end

    local v217 = nil
    local v218 = nil
    local count3 = 0
    local sel = nil
    local v221 = 0

    local function releaseSink()
        --[[
          name: releaseSink
          line: 836
          upvalues:
            v217 (ref, index: 1)
        ]]
        local v223 = v217

        if v223 and v223.box:IsFocused() then
            v223.box:ReleaseFocus()
        end
    end

    local function closeCapture()
        --[[
          name: closeCapture
          line: 842
          upvalues:
            v218 (ref,  index: 1)
            count3 (ref,  index: 2)
            a28 (copy, index: 3)
            v217 (ref,  index: 4)
            v221 (ref,  index: 5)
            sel (ref,  index: 6)
            v35 (copy, index: 7)
            ui (copy, index: 8)
            guiService (copy, index: 9)
        ]]
        local v225 = v218
        v218 = nil
        count3 += 1
        a28.PadCapturing = false

        if v217 then
            v217.layer.Visible = false
        end

        local v226 = v217

        if v226 and v226.box:IsFocused() then
            v226.box:ReleaseFocus()
        end

        if v225 and v225.pad then
            v221 = os.clock() + 0.25
            local sel2 = v225.sel
            sel = sel2

            if sel2 and v35.IsOpen and ui.Gamepad and sel2.Parent and guiService.SelectedObject == nil then
                guiService.SelectedObject = sel2
            end
        end
    end

    local function padIdle()
        --[[
          name: padIdle
          line: 861
          upvalues:
            v217 (ref,  index: 1)
            v218 (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        local v229 = v217
        local pad = v218 ~= nil and v218.pad == true
        v229.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v229.line1.TextColor3 = colors.Text
        v229.line2.Text = "or click here with a mouse button"
        v229.line2.Visible = not pad
        v229.holdHint.Visible = pad
        v229.padStroke.Color = colors.Accent
    end

    local function refuse(text)
        --[[
          name: refuse
          line: 871
          upvalues:
            v217 (ref,  index: 1)
            count3 (ref,  index: 2)
            v218 (ref,  index: 3)
            colors (copy, index: 4)
            ui (copy, index: 5)
            a28 (copy, index: 6)
        ]]
        local v233 = v217
        count3 += 1
        local v234 = count3
        local pad = v218 ~= nil and v218.pad == true
        v233.line1.Text = string.upper(text)
        v233.line1.TextColor3 = colors.Danger
        v233.line2.Text = pad and "Pick another button" or "Pick another key"
        v233.line2.Visible = true
        v233.holdHint.Visible = false
        v233.padStroke.Color = colors.Danger
        ui.Shake(v233.pad, 6)
        a28.Sounds.Play("Error")

        task.delay(
            1.8,
            function()
                --[[
                  line: 884
                  upvalues:
                    v234 (copy, index: 1)
                    count3 (ref,  index: 2)
                    v218 (ref,  index: 3)
                    v217 (ref,  index: 4)
                    colors (copy, index: 5)
                ]]
                if v234 == count3 and v218 then
                    local v236 = v217
                    local pad = v218 ~= nil and v218.pad == true
                    v236.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
                    v236.line1.TextColor3 = colors.Text
                    v236.line2.Text = "or click here with a mouse button"
                    v236.line2.Visible = not pad
                    v236.holdHint.Visible = pad
                    v236.padStroke.Color = colors.Accent
                end
            end
        )
    end

    local function commit(name: string)
        --[[
          name: commit
          line: 890
          upvalues:
            v218 (ref,  index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            a28 (copy, index: 4)
            SettingsStore (copy, index: 5)
            flashChips (copy, index: 6)
            ui4 (ref,  index: 7)
            count2 (ref,  index: 8)
            ui (copy, index: 9)
            theme (copy, index: 10)
        ]]
        local v240 = v218
        if not v240 then
            return
        end

        closeCapture()
        local v241, v242, v243 = Keybinds.Assign(v240.id, v240.slot, name)

        if #v241 == 0 then
            a28.Sounds.Play("Click")
            return
        end

        SettingsStore.SaveKeybinds(v241)
        a28.Sounds.Play("Select")
        flashChips(v240.id)

        if v242 then
            flashChips(v242)
            local v244 = v243 or {}

            if #v244 == 0 then
                local stringFormat = string.format
                local v247 = if const v246 = Keybinds.Action(v242) then v246.label else v242
                local text = stringFormat("%s IS NOW UNBOUND", v247)
                local ui2 = ui4
                if not ui2 then
                    return
                end

                count2 += 1
                local v250 = count2
                ui2.Text = text
                ui2.TextTransparency = 0

                task.delay(
                    4,
                    function()
                        --[[
                          line: 808
                          upvalues:
                            v250 (copy, index: 1)
                            count2 (ref,  index: 2)
                            ui2 (copy, index: 3)
                            ui (copy, index: 4)
                            theme (copy, index: 5)
                        ]]
                        if v250 == count2 and ui2.Parent then
                            ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                        end
                    end
                )

                return
            end

            local stringFormat = string.format
            local v253 = if const v252 = Keybinds.Action(v242) then v252.label else v242
            local text = stringFormat("SWAPPED · %s NOW USES %s", v253, Keybinds.Display(v244[1]))
            local ui3 = ui4
            if not ui3 then
                return
            end

            count2 += 1
            local v256 = count2
            ui3.Text = text
            ui3.TextTransparency = 0

            task.delay(
                4,
                function()
                    --[[
                      line: 808
                      upvalues:
                        v256 (copy, index: 1)
                        count2 (ref,  index: 2)
                        ui3 (copy, index: 3)
                        ui (copy, index: 4)
                        theme (copy, index: 5)
                    ]]
                    if v256 == count2 and ui3.Parent then
                        ui.Tween(ui3, theme.Tween.Smooth, {TextTransparency = 1})
                    end
                end
            )
        end
    end

    local function buildCapture()
        --[[
          name: buildCapture
          line: 914
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
            v35 (copy, index: 4)
            closeCapture (copy, index: 5)
            fonts (copy, index: 6)
            v218 (ref,  index: 7)
            Keybinds (copy, index: 8)
            SettingsStore (copy, index: 9)
            flashChips (copy, index: 10)
        ]]
        local newUi = ui.new
        local v259 = {Name = "KeyCapture", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 50, [1] = (ui.Corner((theme.Radius.Window
            or UDim.new(0, 18)))), Parent = v35.Holder}
        local ui2 = newUi("TextButton", v259)
        ui2.Activated:Connect(closeCapture)
        local v261 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(480, 330), Radius = UDim.new(0, 16), Parent = ui2})
        ui.new("TextButton", {Name = "Sink", BackgroundTransparency = 1, Text = "", Selectable = false, ZIndex = 51, Size = UDim2.fromScale(1, 1), Parent = v261})
        local eyebrow = ui.new("TextLabel", {Name = "Eyebrow", Text = "REBIND", TextSize = 15, ZIndex = 52, Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = v261})
        local title = ui.DisplayText({Name = "Title", Text = "", TextSize = 34, ZIndex = 52, Position = UDim2.fromOffset(0, 42), Size = UDim2.new(1, 0, 0, 38), TextColor3 = colors.Text, Parent = v261})
        local now = ui.new("TextLabel", {Name = "Now", Text = "", TextSize = 16, RichText = true, ZIndex = 52, Position = UDim2.fromOffset(0, 82), Size = UDim2.new(1, 0, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = v261})
        local ui3 = ui.new("Frame", {Name = "NowPad", Position = UDim2.fromOffset(0, 80), Size = UDim2.new(1, 0, 0, 24), Visible = false, (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v261})
        ui.new("TextLabel", {Name = "Label", Text = "NOW", TextSize = 16, LayoutOrder = 1, ZIndex = 52, FontFace = fonts.Bold, TextColor3 = colors.TextDim, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), Parent = ui3})
        local nowCap = ui.PadCap(Enum.KeyCode.ButtonA, {Height = 24, LayoutOrder = 2, ZIndex = 52, Parent = ui3})
        local ui4 = ui.new("Frame", {Name = "Pad", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 114), Size = UDim2.new(1, -56, 0, 112), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.4, ZIndex = 52, (ui.Corner(14)), Parent = v261})
        local padStroke = ui.Stroke(colors.Accent, 2, 0.1)
        padStroke.Parent = ui4
        local v269 = ui.DisplayText({Name = "Line1", Text = "PRESS A KEY", TextSize = 28, TextScaled = true, ZIndex = 53, Position = UDim2.fromOffset(12, 26), Size = UDim2.new(1, -24, 0, 32), TextColor3 = colors.Text, Parent = ui4})
        ui.new("UITextSizeConstraint", {MaxTextSize = 28, MinTextSize = 12, Parent = v269})
        local line2 = ui.new("TextLabel", {Name = "Line2", Text = "", TextSize = 17, ZIndex = 53, Position = UDim2.fromOffset(12, 64), Size = UDim2.new(1, -24, 0, 20), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "HoldHint", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 62), Size = UDim2.new(1, -24, 0, 26), Visible = false, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui4})

        local function hintText(text: string, layoutOrder: number)
            --[[
              name: hintText
              line: 1040
              upvalues:
                ui (copy, index: 1)
                fonts (copy, index: 2)
                colors (copy, index: 3)
                ui5 (copy, index: 4)
            ]]
            ui.new("TextLabel", {TextSize = 17, ZIndex = 53, Name = "T" .. layoutOrder, Text = text, FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), LayoutOrder = layoutOrder, Parent = ui5})
        end

        hintText("Hold", 1)
        local holdCap = ui.PadCap(Enum.KeyCode.ButtonB, {Height = 24, LayoutOrder = 2, ZIndex = 53, Parent = ui5})
        hintText("to cancel", 3)
        local ui6 = ui.new("Frame", {Name = "Hold", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -8), Size = UDim2.new(1, -40, 0, 4), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.5, Visible = false, ZIndex = 53, (ui.Corner(theme.Radius.Pill)), Parent = ui4})
        local holdFill = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Danger, ZIndex = 54, (ui.Corner(theme.Radius.Pill)), Parent = ui6})

        local clear = ui.Button(
            {
                Name = "Clear",
                Text = "CLEAR",
                TextSize = 20,
                Style = "Dark",
                ZIndex = 53,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 28, 1, -24),
                Size = UDim2.fromOffset(200, 54),
                Parent = v261,
                OnClick = (function()
                    --[[
                      name: OnClick
                      line: 1087
                      upvalues:
                        v218 (ref,  index: 1)
                        closeCapture (copy, index: 2)
                        Keybinds (copy, index: 3)
                        SettingsStore (copy, index: 4)
                        flashChips (copy, index: 5)
                    ]]
                    local v279 = v218
                    if not v279 then
                        return
                    end

                    closeCapture()
                    local v280 = Keybinds.Get(v279.id)

                    if v280[v279.slot] then
                        Keybinds.Clear(v279.id, v279.slot)
                        SettingsStore.SaveKeybinds({v279.id})
                        flashChips(v279.id)
                    end
                end)
            }
        )

        local cancel = ui.Button({Name = "Cancel", Text = "CANCEL", TextSize = 20, Style = "Dark", ZIndex = 53, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -28, 1, -24), Size = UDim2.fromOffset(200, 54), Parent = v261, OnClick = closeCapture})
        local box = ui.new("TextBox", {Name = "KeySink", BackgroundTransparency = 1, TextTransparency = 1, Text = "", ClearTextOnFocus = true, Selectable = false, ZIndex = 50, Size = UDim2.fromOffset(1, 1), Parent = ui2})
        box.FocusLost:Connect(
            function()
                --[[
                  line: 1125
                  upvalues:
                    v218 (ref,  index: 1)
                    ui2 (copy, index: 2)
                    box (copy, index: 3)
                ]]
                task.defer(
                    function()
                        --[[
                          line: 1126
                          upvalues:
                            v218 (ref,  index: 1)
                            ui2 (copy, index: 2)
                            box (copy, index: 3)
                        ]]
                        if v218 and not v218.pad and ui2.Visible and not box:IsFocused() then
                            box:CaptureFocus()
                        end
                    end
                )
            end
        )

        box:GetPropertyChangedSignal("Text"):Connect(
            function()
                --[[
                  line: 1132
                  upvalues:
                    box (copy, index: 1)
                ]]
                if box.Text ~= "" then
                    box.Text = ""
                end
            end
        )

        ui.Every(
            ui2,
            0.03333333333333333,
            function()
                --[[
                  line: 1137
                  upvalues:
                    ui2 (copy, index: 1)
                    v218 (ref,  index: 2)
                    padStroke (copy, index: 3)
                ]]
                if ui2.Visible and v218 then
                    padStroke.Transparency = (((math.sin(os.clock() * 5) * 0.5) + 0.5) * 0.35) + 0.15
                end
            end
        )

        return {layer = ui2, card = v261, eyebrow = eyebrow, title = title, now = now, pad = ui4, padStroke = padStroke, line1 = v269, line2 = line2, clear = clear, cancel = cancel, box = box, nowPad = ui3, nowCap = nowCap, holdHint = ui5, holdCap = holdCap, hold = ui6, holdFill = holdFill}
    end

    local function openCapture(id, a285)
        --[[
          name: openCapture
          line: 1148
          upvalues:
            v217 (ref,  index: 1)
            buildCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            v218 (ref,  index: 4)
            count3 (ref,  index: 5)
            a28 (copy, index: 6)
            colors (copy, index: 7)
            ui (copy, index: 8)
        ]]
        local text
        v217 = v217 or buildCapture()
        local v287 = v217
        local v288 = Keybinds.Get(id)
        local slot = math.clamp(a285, 1, #v288 + 1)
        v218 = {id = id, slot = slot, at = os.clock()}
        count3 += 1
        local v290 = Keybinds.Action(id)
        local eyebrow = v287.eyebrow

        if not (1 < slot) then
            text = "REBIND"
        else
            text = "SECOND KEY FOR"
        end

        eyebrow.Text = text
        v287.title.Text = if v290 then v290.label else id
        local v292 = v288[slot]
        local rich = a28.Loc.Rich
        local now = v287.now
        local v295 = not v292 and "NOT BOUND"
            or string.format("NOW  <font color=\"#FFFFFF\">%s</font>", Keybinds.Display(v292))
        rich(now, v295)
        v287.now.Visible = true
        v287.nowPad.Visible = false
        v287.hold.Visible = false
        v287.cancel.Instance.Visible = true
        v287.card.Size = UDim2.fromOffset(480, 330)
        local v296 = v217
        local pad = v218 ~= nil and v218.pad == true
        v296.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v296.line1.TextColor3 = colors.Text
        v296.line2.Text = "or click here with a mouse button"
        v296.line2.Visible = not pad
        v296.holdHint.Visible = pad
        v296.padStroke.Color = colors.Accent
        local visible = v292 ~= nil
        v287.clear.Instance.Visible = visible
        v287.cancel.Instance.AnchorPoint = if visible then Vector2.new(1, 1) else Vector2.new(0.5, 1)
        v287.cancel.Instance.Position = if visible then UDim2.new(1, -28, 1, -24) else UDim2.new(0.5, 0, 1, -24)
        v287.layer.Visible = true
        ui.Enter(v287.card, Vector2.new(0, 14), 0, UDim2.fromScale(0.5, 0.5))
        a28.Sounds.Play("Click")

        task.defer(
            function()
                --[[
                  line: 1175
                  upvalues:
                    v218 (ref,  index: 1)
                    v287 (copy, index: 2)
                ]]
                if v218 and not v287.box:IsFocused() then
                    v287.box:CaptureFocus()
                end
            end
        )
    end

    local function inside(a300, vector2: Vector2)
        --[[
          name: inside
          line: 1181
        ]]
        if not a300.Visible then
            return false
        end

        local absolutePosition = a300.AbsolutePosition
        local absoluteSize = a300.AbsoluteSize
        local v304 = false
        local x = vector2.X

        if absolutePosition.X <= x then
            v304 = false
            local y = vector2.Y

            if absolutePosition.Y <= y then
                return vector2.X <= absolutePosition.X + absoluteSize.X
                    and vector2.Y <= absolutePosition.Y + absoluteSize.Y
            end
        end

        return v304
    end

    userInputService.InputBegan:Connect(
        function(input: InputObject)
            --[[
              line: 1188
              upvalues:
                v217 (ref,  index: 1)
                v218 (ref,  index: 2)
                Keybinds (copy, index: 3)
                commit (copy, index: 4)
                refuse (copy, index: 5)
                closeCapture (copy, index: 6)
                inside (copy, index: 7)
            ]]
            local v308 = v217

            if not v218 or not v308 or v218.pad then
                return
            end

            local userInputType = input.UserInputType

            if userInputType == Enum.UserInputType.Keyboard then
                if input.KeyCode == Enum.KeyCode.Unknown then
                    return
                end

                local name = input.KeyCode.Name
                local v311, v312 = Keybinds.Bindable(name)
                if v311 then
                    commit(name)
                    return
                end

                refuse((v312 or "That key can't be used"))

                return
            end

            if userInputType == Enum.UserInputType.MouseButton1
                or userInputType == Enum.UserInputType.MouseButton2
                or userInputType == Enum.UserInputType.MouseButton3
            then
                local vector2 = Vector2.new(input.Position.X, input.Position.Y)

                if inside(v308.pad, vector2) then
                    commit(userInputType.Name)
                    return
                end

                if inside(v308.card, vector2) then
                    return
                end

                if userInputType ~= Enum.UserInputType.MouseButton1 then
                    closeCapture()
                end
            end
        end
    )

    local function keyChip(parent, id, slot: number, a318, items: boolean, layoutOrder)
        --[[
          name: keyChip
          line: 1218
          upvalues:
            ui (copy, index: 1)
            v47 (ref,  index: 2)
            void (copy, index: 3)
            colors (copy, index: 4)
            fonts (copy, index: 5)
            ui5 (ref,  index: 6)
            theme (copy, index: 7)
            Keybinds (copy, index: 8)
            openCapture (copy, index: 9)
            v190 (ref,  index: 10)
            paintChip (copy, index: 11)
        ]]
        local ui2 = ui.new("TextButton", {Name = id .. "_" .. slot, Size = UDim2.fromOffset(a318, v47.chipH), BackgroundColor3 = void, BackgroundTransparency = 0.35, AutoButtonColor = false, Text = "", Selectable = false, LayoutOrder = layoutOrder, (ui.Corner(8)), Parent = parent})
        local stroke = ui.Stroke(colors.Stroke, 1, 0.8)
        stroke.Parent = ui2
        local ui3 = ui.new("TextLabel", {Name = "Key", AutoLocalize = false, Text = "", TextScaled = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 0, v47.chipText + 2), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = ui2})
        ui.new("UITextSizeConstraint", {MinTextSize = 9, MaxTextSize = v47.chipText, Parent = ui3})
        local v324 = {button = ui2, label = ui3, stroke = stroke, id = id, slot = slot, items = items}

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 1247
                  upvalues:
                    ui5 (ref,  index: 1)
                    ui2 (copy, index: 2)
                    ui (copy, index: 3)
                    stroke (copy, index: 4)
                    theme (copy, index: 5)
                    colors (copy, index: 6)
                ]]
                ui5 = ui2
                ui.Tween(stroke, theme.Tween.Fast, {Transparency = 0.1, Color = colors.Accent})
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 1251
                  upvalues:
                    ui5 (ref,  index: 1)
                    ui2 (copy, index: 2)
                    ui (copy, index: 3)
                    stroke (copy, index: 4)
                    theme (copy, index: 5)
                    colors (copy, index: 6)
                    Keybinds (copy, index: 7)
                    id (copy, index: 8)
                    slot (copy, index: 9)
                ]]
                local transparency

                if ui5 == ui2 then
                    ui5 = nil
                end

                local tween = ui.Tween
                local fast = theme.Tween.Fast
                local v328 = {Color = colors.Stroke}

                if Keybinds.Get(id)[slot] then
                    transparency = 0.8
                else
                    transparency = 0.9
                end

                v328.Transparency = transparency
                tween(stroke, fast, v328)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 1257
                  upvalues:
                    openCapture (copy, index: 1)
                    id (copy, index: 2)
                    slot (copy, index: 3)
                ]]
                openCapture(id, slot)
            end
        )
        local v329 = v190
        local v330 = v190[id] or {}
        v329[id] = v330
        table.insert(v190[id], v324)
        paintChip(v324)

        return v324
    end

    local function keybindSection(parent, layoutOrder: number)
        --[[
          name: keybindSection
          line: 1266
          upvalues:
            v190 (ref,  index: 1)
            v47 (ref,  index: 2)
            v186 (copy, index: 3)
            ui (copy, index: 4)
            v191 (ref,  index: 5)
            closeCapture (copy, index: 6)
            Keybinds (copy, index: 7)
            SettingsStore (copy, index: 8)
            flashChips (copy, index: 9)
            ui4 (ref,  index: 10)
            count2 (ref,  index: 11)
            theme (copy, index: 12)
            fonts (copy, index: 13)
            colors (copy, index: 14)
            keyChip (copy, index: 15)
            paintKeybinds (copy, index: 16)
        ]]
        local textSize
        local colors2
        v190 = {}
        local kbHeader = v47.kbHeader
        local v337 = #v186 * v47.kbRowH
        local parent2 = ui.new("Frame", {Name = "KEYBINDS", Size = UDim2.new(1, 0, 0, (kbHeader + v47.titleGap) + v337), LayoutOrder = layoutOrder, Parent = parent})
        local v339 = v47.title + 8
        ui.SectionTitle("CONTROLS", {Position = UDim2.fromOffset(0, kbHeader - v339), Size = UDim2.new(1, 0, 0, v339), TextSize = v47.title, Parent = parent2})
        local button = ui.Button
        local v341 = {Name = "ResetKeys", Text = "RESET TO DEFAULTS", Style = "Dark", Radius = 9}

        if ui.Compact then
            textSize = 16
        else
            textSize = 14
        end

        v341.TextSize = textSize
        v341.AnchorPoint = Vector2.new(1, 1)
        v341.Position = UDim2.new(1, 0, 0, kbHeader)
        local udim2FromOffset = UDim2.fromOffset
        local v343 = ui.Compact and 214 or 186
        v341.Size = udim2FromOffset(v343, kbHeader - 2)
        v341.Parent = parent2

        function v341.OnClick()
            --[[
              name: OnClick
              line: 1293
              upvalues:
                closeCapture (copy, index: 1)
                Keybinds (copy, index: 2)
                SettingsStore (copy, index: 3)
                flashChips (copy, index: 4)
                ui4 (ref,  index: 5)
                count2 (ref,  index: 6)
                ui (copy, index: 7)
                theme (copy, index: 8)
            ]]
            closeCapture()
            local v344 = Keybinds.ResetAll()

            if 0 < #v344 then
                SettingsStore.SaveKeybinds(v344)

                for _, v346 in v344 do
                    flashChips(v346)
                end

                local ui2 = ui4
                if not ui2 then
                    return
                end

                count2 += 1
                local v348 = count2
                ui2.Text = "EVERY KEY IS BACK TO ITS DEFAULT"
                ui2.TextTransparency = 0

                task.delay(
                    4,
                    function()
                        --[[
                          line: 808
                          upvalues:
                            v348 (copy, index: 1)
                            count2 (ref,  index: 2)
                            ui2 (copy, index: 3)
                            ui (copy, index: 4)
                            theme (copy, index: 5)
                        ]]
                        if v348 == count2 and ui2.Parent then
                            ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                        end
                    end
                )
            end
        end

        v191 = button(v341)
        local newUi = ui.new
        local v350 = "TextLabel"
        local v351 = {Name = "Notice", Text = "", TextTransparency = 1, AnchorPoint = Vector2.new(1, 1)}
        local newUDim2 = UDim2.new
        local v353 = ui.Compact and 214 or 186
        v351.Position = newUDim2(1, -(v353 + 12), 0, kbHeader - 4)
        newUDim2 = UDim2.new
        local v354 = ui.Compact and 214 or 186
        v351.Size = newUDim2(1, -((v354 + 12) + 150), 0, v339)
        v351.FontFace = fonts.Heavy

        if ui.Compact then
            colors2 = 15
            colors2 = colors
        else
            colors2 = 13
            colors2 = colors
        end

        v351.TextSize = colors2
        v351.TextColor3 = colors2.Warning
        v351.TextXAlignment = Enum.TextXAlignment.Right
        v351.TextTruncate = Enum.TextTruncate.AtEnd
        v351.Parent = parent2
        ui4 = newUi(v350, v351)
        local parent3 = ui.new("Frame", {Name = "Card", Position = UDim2.fromOffset(0, kbHeader + v47.titleGap), Size = UDim2.new(1, 0, 0, v337), BackgroundColor3 = colors2.PanelHi, BackgroundTransparency = 0.3, ui.Corner(12), ui.Stroke(colors2.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0)), Parent = parent2})
        local v356 = v47.chipW * 2 + v47.chipGap

        for layoutOrder2, v358 in v186 do
            local parent4 = ui.new("Frame", {Name = v358.ids[1], Size = UDim2.new(1, 0, 0, v47.kbRowH), LayoutOrder = layoutOrder2, Parent = parent3})

            if 1 < layoutOrder2 then
                ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v47.pad, 0), Size = UDim2.new(1, -v47.pad * 2, 0, 1), Parent = parent4})
            end

            ui.new("TextLabel", {Name = "Label", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v47.pad, 0.5, 0), Size = UDim2.new(1, -(((v47.pad * 2) + v356) + 12), 0, v47.label + 4), Text = v358.label, FontFace = fonts.Heavy, TextSize = v47.label, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent4})
            local newUi2 = ui.new
            local v361 = {Name = "Keys", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v47.pad, 0.5, 0), Size = UDim2.fromOffset(v356, v47.chipH)}
            local list = ui.List
            local horizontal = Enum.FillDirection.Horizontal
            local v364 = if v358.items then v47.itemGap else v47.chipGap
            v361[1] = (list(horizontal, v364, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center))
            v361.Parent = parent4
            local ui2 = newUi2("Frame", v361)

            if v358.items then
                local idsLength = #v358.ids
                local flooredValue = math.floor((v356 - ((idsLength - 1) * v47.itemGap)) / idsLength)

                for layoutOrder3, id in v358.ids do
                    keyChip(ui2, id, 1, flooredValue, true, layoutOrder3)
                end
            else
                local v370 = Keybinds.Action(v358.ids[1])

                for index = 1, v370.max do
                    keyChip(ui2, v370.id, index, v47.chipW, false, index)
                end
            end
        end

        paintKeybinds()

        return parent2
    end

    Keybinds.Changed:Connect(paintKeybinds)
    local v372 = {}
    local v373 = {}
    local v374 = nil
    local ui6 = nil
    local ui7 = nil
    local v377 = nil
    local count4 = 0
    local selectionImageObject2 = ui.new("Frame", {Name = "ChipSelection", Position = UDim2.fromOffset(-4, -4), Size = UDim2.new(1, 8, 1, 8), BackgroundTransparency = 1, ui.Corner(12), ui.Stroke(colors.Accent, 2, 0)})

    local function padCode(key)
        --[[
          name: padCode
          line: 1407
        ]]
        if not key then
            return nil
        end

        local success, result = pcall(
            function()
                --[[
                  line: 1411
                  upvalues:
                    key (copy, index: 1)
                ]]
                return Enum.KeyCode[key]
            end
        )
        if success then
            return result
        end

        return nil
    end

    local function padLabel(a385)
        --[[
          name: padLabel
          line: 1416
          upvalues:
            Keybinds (copy, index: 1)
        ]]
        return if const v386 = Keybinds.PadAction(a385) then v386.label else a385
    end

    local function paintPadChip(a388)
        --[[
          name: paintPadChip
          line: 1420
          upvalues:
            Keybinds (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local result
        local v390 = Keybinds.PadGet(a388.id)
        local v391 = v390[a388.slot]
        local setCapPad = ui.SetCapPad
        local cap = a388.cap

        if v391 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1411
                      upvalues:
                        v391 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v391]
                end
            )

            if success then
                result = result2
            else
                result = nil
            end
        else
            result = nil
        end

        setCapPad(cap, result)
        a388.dash.Visible = v391 == nil
        a388.button.BackgroundTransparency = v391 and 0.35 or 0.72
        a388.stroke.Transparency = v391 and 0.8 or 0.9
    end

    local function firstPadChip()
        --[[
          name: firstPadChip
          line: 1427
          upvalues:
            Keybinds (copy, index: 1)
            v372 (ref,  index: 2)
        ]]
        local padAction = Keybinds.PAD_ACTIONS[1]
        local v398 = padAction and v372[padAction.id]

        if v398 and 0 < #v398 then
            return v398[#v398].button
        end

        return nil
    end

    local function paintPadBinds()
        --[[
          name: paintPadBinds
          line: 1432
          upvalues:
            v372 (ref,  index: 1)
            Keybinds (copy, index: 2)
            ui (copy, index: 3)
            v374 (ref,  index: 4)
            guiService (copy, index: 5)
            selectedObject (ref,  index: 6)
        ]]
        for _, v401 in v372 do
            for _, v403 in v401 do
                local result
                local v405 = Keybinds.PadGet(v403.id)
                local v406 = v405[v403.slot]
                local setCapPad = ui.SetCapPad
                local cap = v403.cap

                if v406 then
                    local success, result2 = pcall(
                        function()
                            --[[
                              line: 1411
                              upvalues:
                                v406 (copy, index: 1)
                            ]]
                            return Enum.KeyCode[v406]
                        end
                    )

                    if success then
                        result = result2
                    else
                        result = nil
                    end
                else
                    result = nil
                end

                setCapPad(cap, result)
                v403.dash.Visible = v406 == nil
                v403.button.BackgroundTransparency = v406 and 0.35 or 0.72
                v403.stroke.Transparency = v406 and 0.8 or 0.9
            end
        end

        if v374 then
            local enabled = not Keybinds.PadAllDefault()
            v374:SetEnabled(enabled)
            v374.Instance.Selectable = enabled

            if not enabled and guiService.SelectedObject == v374.Instance then
                local padAction = Keybinds.PAD_ACTIONS[1]
                local v413 = padAction and v372[padAction.id]
                local v414 = if v413 and 0 < #v413 then v413[#v413].button else nil
                guiService.SelectedObject = v414 or selectedObject
            end
        end
    end

    local function flashPadChips(a416)
        --[[
          name: flashPadChips
          line: 1448
          upvalues:
            v372 (ref,  index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
            void (copy, index: 4)
            Keybinds (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local v417 = v372[a416] or {}

        for _, v419 in v417 do
            v419.button.BackgroundColor3 = colors.AccentDark
            v419.button.BackgroundTransparency = 0.05
            ui.Tween(v419.button, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = void})

            task.delay(
                0.7,
                function()
                    --[[
                      line: 1453
                      upvalues:
                        v419 (copy, index: 1)
                        Keybinds (copy, index: 2)
                        ui (copy, index: 3)
                    ]]
                    if v419.button.Parent then
                        local result
                        local v421 = v419
                        local v422 = Keybinds.PadGet(v421.id)
                        local v423 = v422[v421.slot]
                        local setCapPad = ui.SetCapPad
                        local cap = v421.cap

                        if v423 then
                            local success, result2 = pcall(
                                function()
                                    --[[
                                      line: 1411
                                      upvalues:
                                        v423 (copy, index: 1)
                                    ]]
                                    return Enum.KeyCode[v423]
                                end
                            )

                            if success then
                                result = result2
                            else
                                result = nil
                            end
                        else
                            result = nil
                        end

                        setCapPad(cap, result)
                        v421.dash.Visible = v423 == nil
                        v421.button.BackgroundTransparency = v423 and 0.35 or 0.72
                        v421.stroke.Transparency = v423 and 0.8 or 0.9
                    end
                end
            )

            ui.Pop(v419.button, 0.25, theme.Tween.PopSmall)
        end
    end

    local function padNote(text, a430)
        --[[
          name: padNote
          line: 1462
          upvalues:
            ui6 (ref,  index: 1)
            ui7 (ref,  index: 2)
            v377 (ref,  index: 3)
            count4 (ref,  index: 4)
            ui (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local ui2 = ui6
        local ui3 = ui7
        local v433 = v377

        if not ui2 or not ui3 or not v433 then
            return
        end

        count4 += 1
        local v434 = count4
        ui3.Text = text
        ui3.TextTransparency = 0
        ui.SetCapFade(v433, 0)
        ui.SetCapPad(v433, a430)
        ui2.Visible = true
        ui2.BackgroundTransparency = 0.1
        ui.Pop(ui2, 0.85, theme.Tween.PopSmall)

        task.delay(
            4,
            function()
                --[[
                  line: 1476
                  upvalues:
                    v434 (copy, index: 1)
                    count4 (ref,  index: 2)
                    ui2 (copy, index: 3)
                    ui (copy, index: 4)
                    ui3 (copy, index: 5)
                    theme (copy, index: 6)
                    v433 (copy, index: 7)
                ]]
                if v434 == count4 and ui2.Parent then
                    ui.Tween(ui3, theme.Tween.Smooth, {TextTransparency = 1})
                    ui.Tween(ui2, theme.Tween.Smooth, {BackgroundTransparency = 1})
                    ui.SetCapFade(v433, 0.6)

                    task.delay(
                        0.35,
                        function()
                            --[[
                              line: 1481
                              upvalues:
                                v434 (copy, index: 1)
                                count4 (ref,  index: 2)
                                ui2 (copy, index: 3)
                            ]]
                            if v434 == count4 and ui2.Parent then
                                ui2.Visible = false
                            end
                        end
                    )
                end
            end
        )
    end

    local function noteMoves(a436)
        --[[
          name: noteMoves
          line: 1491
          upvalues:
            Keybinds (copy, index: 1)
            padNote (copy, index: 2)
        ]]
        if #a436 == 0 then
            return
        end

        local v437 = a436[1].now[1]
        local parts = {}
        local id = a436[1].id
        local v440 = Keybinds.PadAction(id)
        parts[1] = if v440 then v440.label else id
        local count = 0

        for index = 2, #a436 do
            if a436[index].now[1] == v437 then
                local v443 = a436[index].id

                if const v444 = Keybinds.PadAction(v443) then
                    v443 = v444.label
                end

                table.insert(parts, v443)
            else
                count += 1
            end
        end

        local text = table.concat(parts, " AND ")
        local v446 = not (0 < count) and "" or string.format(" (+%d)", count)
        local v447 = text .. v446
        local v448 = 1 < #parts

        if v437 == nil then
            local stringFormat = string.format
            local v450 = v448 and "ARE" or "IS"
            padNote(stringFormat("%s %s NOW UNBOUND", v447, v450), nil)

            return
        end

        local result
        local stringFormat = string.format
        local v453 = v448 and "USE" or "USES"
        local formattedText = stringFormat("SWAPPED · %s NOW %s", v447, v453)

        if v437 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1411
                      upvalues:
                        v437 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v437]
                end
            )

            if success then
                result = result2
            else
                result = nil
            end
        else
            result = nil
        end

        padNote(formattedText, result)
    end

    local function openPadCapture(id, a459, a460)
        --[[
          name: openPadCapture
          line: 1515
          upvalues:
            Keybinds (copy, index: 1)
            v217 (ref,  index: 2)
            buildCapture (copy, index: 3)
            v218 (ref,  index: 4)
            guiService (copy, index: 5)
            count3 (ref,  index: 6)
            a28 (copy, index: 7)
            ui (copy, index: 8)
            colors (copy, index: 9)
            sel (ref,  index: 10)
        ]]
        local result
        local v462 = Keybinds.PadAction(id)
        if not v462 then
            return
        end

        v217 = v217 or buildCapture()
        local v463 = v217
        local v464 = Keybinds.PadGet(id)
        local slot = math.clamp(a459, 1, (math.min(v462.max, #v464 + 1)))
        v218 = {pad = true, id = id, slot = slot, sel = a460 or guiService.SelectedObject, at = os.clock()}
        count3 += 1
        a28.PadCapturing = true
        v463.eyebrow.Text = not (1 < slot) and "REBIND" or "SECOND BUTTON FOR"
        v463.title.Text = v462.label
        local v466 = v464[slot]
        a28.Loc.Rich(v463.now, "NOT BOUND")
        v463.now.Visible = v466 == nil
        v463.nowPad.Visible = v466 ~= nil
        local setCapPad = ui.SetCapPad
        local nowCap = v463.nowCap

        if v466 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1411
                      upvalues:
                        v466 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v466]
                end
            )

            if success then
                result = result2
            else
                result = nil
            end
        else
            result = nil
        end

        setCapPad(nowCap, result)
        ui.SetCapPad(v463.holdCap, Enum.KeyCode.ButtonB)
        v463.hold.Visible = false
        v463.holdFill.Size = UDim2.fromScale(0, 1)
        v463.clear.Instance.Visible = false
        v463.cancel.Instance.Visible = false
        v463.card.Size = UDim2.fromOffset(480, 262)
        local v471 = v217
        local pad = v218 ~= nil and v218.pad == true
        v471.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v471.line1.TextColor3 = colors.Text
        v471.line2.Text = "or click here with a mouse button"
        v471.line2.Visible = not pad
        v471.holdHint.Visible = pad
        v471.padStroke.Color = colors.Accent
        v463.layer.Visible = true
        ui.Enter(v463.card, Vector2.new(0, 14), 0, UDim2.fromScale(0.5, 0.5))
        a28.Sounds.Play("Click")
        sel = nil
        guiService.SelectedObject = nil
    end

    local function padCommit(name)
        --[[
          name: padCommit
          line: 1551
          upvalues:
            v218 (ref,  index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            a28 (copy, index: 4)
            SettingsStore (copy, index: 5)
            flashPadChips (copy, index: 6)
            noteMoves (copy, index: 7)
        ]]
        local v475 = v218

        if not v475 or not v475.pad then
            return
        end

        closeCapture()
        local v476, v477 = Keybinds.PadAssign(v475.id, v475.slot, name)

        if #v476 == 0 then
            a28.Sounds.Play("Click")
            return
        end

        SettingsStore.SavePadBinds(v476)
        a28.Sounds.Play("Select")

        for _, v479 in v476 do
            flashPadChips(v479)
        end

        noteMoves(v477)
    end

    local function padUnbind(a481)
        --[[
          name: padUnbind
          line: 1570
          upvalues:
            Keybinds (copy, index: 1)
            SettingsStore (copy, index: 2)
            a28 (copy, index: 3)
            flashPadChips (copy, index: 4)
            padNote (copy, index: 5)
        ]]
        local v482 = Keybinds.PadGet(a481.id)

        if not v482[a481.slot] then
            return
        end

        Keybinds.PadClear(a481.id, a481.slot)
        SettingsStore.SavePadBinds({a481.id})
        a28.Sounds.Play("Click", {pitch = 0.9})
        flashPadChips(a481.id)
        local v483 = Keybinds.PadGet(a481.id)

        if #v483 == 0 then
            local stringFormat = string.format
            local id = a481.id
            local v487 = if const v486 = Keybinds.PadAction(id) then v486.label else id
            padNote(stringFormat("%s IS NOW UNBOUND", v487), nil)

            return
        end

        local result
        local v489 = string.format
        local id = a481.id
        local v492 = if const v491 = Keybinds.PadAction(id) then v491.label else id
        v489 = v489("%s NOW USES", v492)

        if const v493 = v483[1] then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1411
                      upvalues:
                        v493 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v493]
                end
            )

            if success then
                result = result2
            else
                result = nil
            end
        else
            result = nil
        end

        padNote(v489, result)
    end

    Keybinds.OnInput(
        "Began",
        function(a496)
            --[[
              line: 1588
              upvalues:
                v218 (ref,  index: 1)
                v35 (copy, index: 2)
                ui (copy, index: 3)
                guiService (copy, index: 4)
                v373 (ref,  index: 5)
                padUnbind (copy, index: 6)
                closeCapture (copy, index: 7)
                v217 (ref,  index: 8)
                a28 (copy, index: 9)
                Keybinds (copy, index: 10)
                refuse (copy, index: 11)
                colors (copy, index: 12)
            ]]
            local userInputType = a496.UserInputType
            local keyCode = a496.KeyCode
            local v499 = string.sub(userInputType.Name, 1, 7) == "Gamepad"
            local v500 = v218
            if not v500 then
                if v499 and keyCode == Enum.KeyCode.ButtonX and v35.IsOpen and ui.Gamepad then
                    local selectedObject = guiService.SelectedObject

                    if const v502 = selectedObject and v373[selectedObject] then
                        padUnbind(v502)
                    end
                end

                return
            end

            if v500.pad and v35.IsOpen then
                if userInputType ~= Enum.UserInputType.Keyboard then
                    if v499
                        and keyCode ~= Enum.KeyCode.Unknown
                        and string.sub(keyCode.Name, 1, 10) ~= "Thumbstick"
                        and not (os.clock() - v500.at < 0.15)
                        and not v500.down
                    then
                        local name = keyCode.Name
                        local v504 = v217

                        if name == "ButtonB" then
                            v500.down, v500.bAt = name, os.clock()
                            v504.hold.Visible = true

                            task.spawn(
                                function()
                                    --[[
                                      line: 1625
                                      upvalues:
                                        v218 (ref,  index: 1)
                                        v500 (copy, index: 2)
                                        v504 (copy, index: 3)
                                        a28 (copy, index: 4)
                                        closeCapture (copy, index: 5)
                                    ]]
                                    while v218 == v500 and v500.bAt do
                                        local v505 = (os.clock() - v500.bAt) / 0.6
                                        v504.holdFill.Size = UDim2.fromScale(math.clamp(v505, 0, 1), 1)

                                        if 1 <= v505 then
                                            a28.Sounds.Play("Close")
                                            closeCapture()

                                            return
                                        end

                                        task.wait()
                                    end
                                end
                            )

                            return
                        end

                        local v506, v507 = Keybinds.PadBindable(name)

                        if v506 then
                            v500.down = name
                            v504.padStroke.Color = colors.Text
                        else
                            refuse((v507 or "That button can't be used"))
                        end
                    end
                elseif keyCode ~= Enum.KeyCode.Unknown then
                    closeCapture()
                end
            end
        end
    )

    Keybinds.OnInput(
        "Ended",
        function(a508)
            --[[
              line: 1647
              upvalues:
                v218 (ref,  index: 1)
                padCommit (copy, index: 2)
            ]]
            local v509 = v218
            local name = a508.KeyCode.Name

            if not v509 or not v509.pad or v509.down ~= name then
                return
            end

            if name == "ButtonB" then
                local timestamp = os.clock()
                local v512 = v509.bAt or os.clock()
                local v513 = timestamp - v512
                v509.bAt = nil

                if 0.6 <= v513 then
                    return
                end
            end

            padCommit(name)
        end
    )

    local function padChip(parent, id, slot: number, layoutOrder: number)
        --[[
          name: padChip
          line: 1663
          upvalues:
            ui (copy, index: 1)
            v47 (ref,  index: 2)
            void (copy, index: 3)
            selectionImageObject2 (copy, index: 4)
            colors (copy, index: 5)
            fonts (copy, index: 6)
            theme (copy, index: 7)
            Keybinds (copy, index: 8)
            v218 (ref,  index: 9)
            v221 (ref,  index: 10)
            openPadCapture (copy, index: 11)
            v372 (ref,  index: 12)
            v373 (ref,  index: 13)
        ]]
        local result
        local ui2 = ui.new("TextButton", {Name = id .. "_" .. slot, Size = UDim2.fromOffset(v47.chipW, v47.chipH), BackgroundColor3 = void, BackgroundTransparency = 0.35, AutoButtonColor = false, Text = "", Selectable = true, SelectionImageObject = selectionImageObject2, LayoutOrder = layoutOrder, (ui.Corner(8)), Parent = parent})
        local stroke = ui.Stroke(colors.Stroke, 1, 0.8)
        stroke.Parent = ui2
        local v522 = {
            button = ui2,
            cap = ui.PadCap(Enum.KeyCode.ButtonA, {ZIndex = 2, Height = v47.chipH - 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui2}),
            dash = ui.new("TextLabel", {Name = "Empty", Text = "—", Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 0, v47.chipText + 2), FontFace = fonts.Heavy, TextSize = v47.chipText, TextColor3 = colors.TextMuted, Parent = ui2}),
            stroke = stroke,
            id = id,
            slot = slot
        }
        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 1699
                  upvalues:
                    ui (copy, index: 1)
                    stroke (copy, index: 2)
                    theme (copy, index: 3)
                    colors (copy, index: 4)
                ]]
                ui.Tween(stroke, theme.Tween.Fast, {Transparency = 0.1, Color = colors.Accent})
            end
        )

        ui2.MouseLeave:Connect(
            function()
                --[[
                  line: 1702
                  upvalues:
                    ui (copy, index: 1)
                    stroke (copy, index: 2)
                    theme (copy, index: 3)
                    colors (copy, index: 4)
                    Keybinds (copy, index: 5)
                    id (copy, index: 6)
                    slot (copy, index: 7)
                ]]
                local transparency
                local tween = ui.Tween
                local fast = theme.Tween.Fast
                local v526 = {Color = colors.Stroke}

                if Keybinds.PadGet(id)[slot] then
                    transparency = 0.8
                else
                    transparency = 0.9
                end

                v526.Transparency = transparency
                tween(stroke, fast, v526)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 1705
                  upvalues:
                    v218 (ref,  index: 1)
                    v221 (ref,  index: 2)
                    openPadCapture (copy, index: 3)
                    id (copy, index: 4)
                    slot (copy, index: 5)
                    ui2 (copy, index: 6)
                ]]
                if v218 or os.clock() < v221 then
                    return
                end

                openPadCapture(id, slot, ui2)
            end
        )

        local v527 = v372
        local v528 = v372[id] or {}
        v527[id] = v528
        table.insert(v372[id], v522)
        v373[ui2] = v522
        local v529 = Keybinds.PadGet(v522.id)
        local v530 = v529[v522.slot]
        local setCapPad = ui.SetCapPad
        local cap = v522.cap

        if v530 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1411
                      upvalues:
                        v530 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v530]
                end
            )

            if success then
                result = result2
            else
                result = nil
            end
        else
            result = nil
        end

        setCapPad(cap, result)
        v522.dash.Visible = v530 == nil
        v522.button.BackgroundTransparency = v530 and 0.35 or 0.72
        v522.stroke.Transparency = v530 and 0.8 or 0.9

        return v522
    end

    local function padSection(parent, layoutOrder: number)
        --[[
          name: padSection
          line: 1718
          upvalues:
            v372 (ref,  index: 1)
            v373 (ref,  index: 2)
            v47 (ref,  index: 3)
            Keybinds (copy, index: 4)
            ui (copy, index: 5)
            v374 (ref,  index: 6)
            v218 (ref,  index: 7)
            closeCapture (copy, index: 8)
            SettingsStore (copy, index: 9)
            flashPadChips (copy, index: 10)
            padNote (copy, index: 11)
            addNav (copy, index: 12)
            v53 (ref,  index: 13)
            colors (copy, index: 14)
            textBlock (copy, index: 15)
            padChip (copy, index: 16)
            v40 (ref,  index: 17)
            fonts (copy, index: 18)
            textColor3 (copy, index: 19)
            paintPadBinds (copy, index: 20)
        ]]
        local textSize
        local v539 = {}
        local v540 = {}
        v372 = v539
        v373 = v540
        local kbHeader = v47.kbHeader
        local v542 = #Keybinds.PAD_ACTIONS * v47.rowH
        local v543 = v47.desc + 22
        local parent2 = ui.new("Frame", {Name = "CONTROLLER", Size = UDim2.new(1, 0, 0, ((kbHeader + v47.titleGap) + v542) + v543), LayoutOrder = layoutOrder, Parent = parent})
        local v545 = v47.title + 8
        ui.SectionTitle("CONTROLLER", {Position = UDim2.fromOffset(0, kbHeader - v545), Size = UDim2.new(1, 0, 0, v545), TextSize = v47.title, Parent = parent2})
        local v546 = ui.Compact and 214 or 186
        local button = ui.Button
        local v548 = {Name = "ResetPad", Text = "RESET TO DEFAULTS", Style = "Dark", Radius = 9}

        if ui.Compact then
            textSize = 16
        else
            textSize = 14
        end

        v548.TextSize = textSize
        v548.AnchorPoint = Vector2.new(1, 1)
        v548.Position = UDim2.new(1, 0, 0, kbHeader)
        v548.Size = UDim2.fromOffset(v546, kbHeader - 2)
        v548.Parent = parent2

        function v548.OnClick()
            --[[
              name: OnClick
              line: 1747
              upvalues:
                v218 (ref,  index: 1)
                closeCapture (copy, index: 2)
                Keybinds (copy, index: 3)
                SettingsStore (copy, index: 4)
                flashPadChips (copy, index: 5)
                padNote (copy, index: 6)
            ]]
            if v218 then
                closeCapture()
            end

            local v549 = Keybinds.PadResetAll()

            if 0 < #v549 then
                SettingsStore.SavePadBinds(v549)

                for _, v551 in v549 do
                    flashPadChips(v551)
                end

                padNote("EVERY BUTTON IS BACK TO ITS DEFAULT", nil)
            end
        end

        v374 = button(v548)
        addNav({v374.Instance})
        v53[v374.Instance] = parent2
        local v552 = ui.new
        local v553 = {Name = "Card", Position = UDim2.fromOffset(0, kbHeader + v47.titleGap), Size = UDim2.new(1, 0, 0, v542), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.3}
        v553[1], v553[2], v553[3] = ui.Corner(12), ui.Stroke(colors.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0))
        v553.Parent = parent2
        local parent3 = v552("Frame", v553)
        local v555 = v47.chipW * 2 + v47.chipGap

        for layoutOrder2, padAction in Keybinds.PAD_ACTIONS do
            local parent4 = ui.new("Frame", {Name = padAction.id, Size = UDim2.new(1, 0, 0, v47.rowH), LayoutOrder = layoutOrder2, Parent = parent3})

            if 1 < layoutOrder2 then
                ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v47.pad, 0), Size = UDim2.new(1, -v47.pad * 2, 0, 1), Parent = parent4})
            end

            local ui2 = ui.new("Frame", {Name = "Highlight", BackgroundColor3 = colors.White, BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, -8, 1, -8), (ui.Corner(9)), Parent = parent4})
            textBlock(parent4, {kind = "padbind", label = padAction.label, desc = padAction.desc}, v555)
            local ui3 = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v47.pad, 0.5, 0), Size = UDim2.fromOffset(v555, v47.chipH), (ui.List(Enum.FillDirection.Horizontal, v47.chipGap, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent4})
            local items = {}

            for index = 1, padAction.max do
                local v563 = padChip(ui3, padAction.id, index, index)
                v40[v563.button] = ui2
                table.insert(items, v563.button)
            end

            addNav(items, items[#items])

            if layoutOrder2 == 1 then
                v53[items[#items]] = parent2
            end
        end

        v552 = ui.new("Frame", {Name = "Legend", Position = UDim2.fromOffset(v47.pad, ((kbHeader + v47.titleGap) + v542) + 10), Size = UDim2.new(1, -v47.pad * 2, 0, v47.desc + 6), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})

        local function legendText(text: string, layoutOrder: number, a567: boolean)
            --[[
              name: legendText
              line: 1830
              upvalues:
                ui (copy, index: 1)
                fonts (copy, index: 2)
                v47 (ref,  index: 3)
                colors (copy, index: 4)
                textColor3 (copy, index: 5)
                v552 (copy, index: 6)
            ]]
            local newUi = ui.new
            local v569 = {Name = "T" .. layoutOrder, Text = text, FontFace = if a567 then fonts.Heavy else fonts.SemiBold}
            v569.TextSize = v47.desc
            v569.TextColor3 = if a567 then colors.TextDim else textColor3
            v569.AutomaticSize = Enum.AutomaticSize.X
            v569.Size = UDim2.fromOffset(0, v47.desc + 4)
            v569.LayoutOrder = layoutOrder
            v569.Parent = v552
            newUi("TextLabel", v569)
        end

        ui.PadCap(Enum.KeyCode.ButtonA, {LayoutOrder = 1, Height = v47.desc + 6, Parent = v552})
        legendText("CHANGE", 2, true)
        legendText("  ", 3, false)
        ui.PadCap(Enum.KeyCode.ButtonX, {LayoutOrder = 4, Height = v47.desc + 6, Parent = v552})
        legendText("UNBIND", 5, true)
        legendText("   ·   Menu buttons can't be changed", 6, false)
        paintPadBinds()

        return parent2
    end

    Keybinds.PadChanged:Connect(paintPadBinds)
    local ui8 = nil
    local v571 = nil

    local function crossPreview(parent, minValue, a575, ui2)
        --[[
          name: crossPreview
          line: 1861
          upvalues:
            ui (copy, index: 1)
            v47 (ref,  index: 2)
            colors (copy, index: 3)
            fonts (copy, index: 4)
            Crosshair (copy, index: 5)
            ui8 (ref,  index: 6)
            v571 (ref,  index: 7)
            players (copy, index: 8)
            HudColors (copy, index: 9)
        ]]
        local parent2 = ui.new("Frame", {Name = "Preview", BackgroundTransparency = 1, ZIndex = 3, Position = UDim2.fromOffset(0, minValue), Size = UDim2.new(1, 0, 0, v47.preview + 8), BackgroundColor3 = colors.PanelLo, Parent = parent})
        local parent3 = ui.new("Frame", {Name = "Card", Size = UDim2.new(1, 0, 0, v47.preview), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, ui.Corner(12), (ui.Stroke(colors.Stroke, 1, 0.92)), Parent = parent2})
        ui.new("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(112, 150, 178)), ColorSequenceKeypoint.new(0.499, Color3.fromRGB(176, 196, 200)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(92, 100, 66)), ColorSequenceKeypoint.new(1, Color3.fromRGB(56, 62, 44))}), Parent = parent3})
        local v579 = {}

        for v580, v581 in {{"Melee", "MELEE"}, {"Bow", "BOWS"}, {"Gun", "GUNS"}} do
            local ui3 = ui.new("Frame", {Name = v581[1], Size = UDim2.fromScale(0.3333333333333333, 1), Position = UDim2.fromScale((v580 - 1) / 3, 0), Parent = parent3})
            local caption = ui.new("TextLabel", {Name = "Caption", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -4), Size = UDim2.new(1, 0, 0, v47.desc), Text = v581[2], FontFace = fonts.Heavy, TextSize = v47.desc - 3, TextColor3 = colors.TextDim, Parent = ui3})
            local parent4 = ui.new("Frame", {Name = "Spot", Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(), Parent = ui3})
            local scale = ui.new("UIScale", {Parent = parent4})
            table.insert(v579, {style = v581[1], cell = ui3, caption = caption, scale = scale, drawing = Crosshair.New(parent4)})
        end

        ui8 = parent

        v571 = function()
            --[[
              line: 1914
              upvalues:
                players (copy, index: 1)
                Crosshair (copy, index: 2)
                HudColors (copy, index: 3)
                ui (copy, index: 4)
                v579 (copy, index: 5)
            ]]
            local localPlayer = players.LocalPlayer
            local v587 = Crosshair.Read(localPlayer)
            local color = HudColors.Pick(HudColors.CROSSHAIR, localPlayer:GetAttribute("CrosshairColor")).color
            local v589 = localPlayer:GetAttribute("CrosshairOff") ~= true
            local debugDevice = ui.DebugDevice
            local screenScale = Crosshair.ScreenScale
            local v592 = if debugDevice then debugDevice.rect else workspace.CurrentCamera.ViewportSize
            local v593 = screenScale(v592)

            for v594, v595 in v579 do
                local v596 = Crosshair.Rest(v587, v595.style)
                v595.cell.Visible = v589 and (not v596.own or v594 == 2)
                v595.caption.Visible = not v596.own
                v595.scale.Scale = v593 / math.max(ui.Scale, 0.01)
                Crosshair.Paint(v595.drawing, v587, v596, v593, color)
                local gap = v596.gap
                local v598 = v595.style == "Gun" and not v596.own and 16 or 0
                local v599 = gap + v598
                Crosshair.Place(v595.drawing, v599, v596.ring, v596.ringThickness, v596.ringFade, color, false, 0, 0)
                Crosshair.Dot(v595.drawing, 0, 0, color, 0)
            end
        end

        local function stick()
            --[[
              name: stick
              line: 1933
              upvalues:
                ui2 (copy, index: 1)
                ui (copy, index: 2)
                a575 (copy, index: 3)
                minValue (copy, index: 4)
                parent (copy, index: 5)
                v47 (ref,  index: 6)
                parent2 (copy, index: 7)
            ]]
            local backgroundTransparency
            local clampedValue = math.clamp((ui2.CanvasPosition.Y / math.max(ui.Scale, 0.01)) - a575, minValue, (math.max(minValue, (parent.Size.Y.Offset - v47.preview) - 8)))
            parent2.Position = UDim2.fromOffset(0, clampedValue)

            if minValue < clampedValue then
                backgroundTransparency = 0
            else
                backgroundTransparency = 1
            end

            parent2.BackgroundTransparency = backgroundTransparency
        end

        ui2:GetPropertyChangedSignal("CanvasPosition"):Connect(stick)
        stick()
    end

    local function updateFade()
        --[[
          name: updateFade
          line: 1944
          upvalues:
            ui2 (ref, index: 1)
            ui3 (ref, index: 2)
        ]]
        local ui = ui2
        local ui4 = ui3

        if not ui or not ui4 then
            return
        end

        ui4.Visible = 2 < (ui.AbsoluteCanvasSize.Y - (ui.CanvasPosition.Y + ui.AbsoluteWindowSize.Y))
    end

    local function build()
        --[[
          name: build
          line: 1953
          upvalues:
            content (copy, index: 1)
            v37 (ref,  index: 2)
            v38 (ref,  index: 3)
            v39 (ref,  index: 4)
            v40 (ref,  index: 5)
            selectedObject (ref,  index: 6)
            v97 (ref,  index: 7)
            v48 (ref,  index: 8)
            v52 (ref,  index: 9)
            v53 (ref,  index: 10)
            v54 (ref,  index: 11)
            sel (ref,  index: 12)
            ui8 (ref,  index: 13)
            v571 (ref,  index: 14)
            closeCapture (copy, index: 15)
            v217 (ref,  index: 16)
            v190 (ref,  index: 17)
            v191 (ref,  index: 18)
            ui4 (ref,  index: 19)
            v372 (ref,  index: 20)
            v373 (ref,  index: 21)
            v374 (ref,  index: 22)
            ui6 (ref,  index: 23)
            ui7 (ref,  index: 24)
            v377 (ref,  index: 25)
            v47 (ref,  index: 26)
            ui (copy, index: 27)
            v25 (copy, index: 28)
            v24 (copy, index: 29)
            v45 (ref,  index: 30)
            a28 (copy, index: 31)
            userInputService (copy, index: 32)
            v82 (ref,  index: 33)
            ui2 (ref,  index: 34)
            v13 (copy, index: 35)
            keybindSection (copy, index: 36)
            padSection (copy, index: 37)
            crossPreview (copy, index: 38)
            colors (copy, index: 39)
            sliderRow (copy, index: 40)
            switchRow (copy, index: 41)
            actionRow (copy, index: 42)
            v46 (ref,  index: 43)
            ui3 (ref,  index: 44)
            updateFade (copy, index: 45)
            SettingsStore (copy, index: 46)
            v44 (ref,  index: 47)
            state (copy, index: 48)
            v50 (ref,  index: 49)
            openConfirm (copy, index: 50)
            theme (copy, index: 51)
            fonts (copy, index: 52)
            v69 (ref,  index: 53)
        ]]
        local v607

        for _, child in content:GetChildren() do
            if not child:IsA("UIPadding") then
                child:Destroy()
            end
        end

        local v610 = {}
        local v611 = {}
        local v612 = {}
        local v613 = {}
        v37 = v610
        v38 = v611
        v39 = v612
        v40 = v613
        selectedObject = nil
        v97 = nil
        v48 = nil
        local v614 = {}
        local v615 = {}
        v52 = v614
        v53 = v615
        v54 = nil
        sel = nil
        ui8 = nil
        v571 = nil
        closeCapture()

        if v217 then
            v217.layer:Destroy()
            v217 = nil
        end

        v190 = {}
        v191 = nil
        ui4 = nil
        local v616 = {}
        local v617 = {}
        v372 = v616
        v373 = v617
        v374 = nil
        ui6 = nil
        ui7 = nil
        v377 = nil
        v47 = if ui.Compact then v25 else v24
        local v618 = ui.Compact and "c" or "d"
        local v619 = ui.Touch and a28.OpenTouchEditor ~= nil
        local v620 = v619 and "t" or ""
        local v621 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v622 = v621 and "k" or ""
        local v623 = ui.Touch or ui.Gamepad or v82
        local v624 = v623 and "a" or ""
        local v625 = ui.Gamepad and "p" or ""
        v45 = v618 .. v620 .. v622 .. v624 .. v625
        local v626 = ui.Touch and a28.OpenTouchEditor ~= nil
        local v627 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v628 = ui.Touch or ui.Gamepad or v82
        local v629 = v47.footerTop + v47.footerBtn
        local parent = ui.new("ScrollingFrame", {Name = "Scroll", ScrollBarThickness = 5, Selectable = false, Size = UDim2.new(1, 14, 1, -(v629 + 14)), AutomaticCanvasSize = Enum.AutomaticSize.None, VerticalScrollBarInset = Enum.ScrollBarInset.None, Parent = content})
        ui2 = parent
        local parent2 = ui.new("Frame", {Name = "List", Size = UDim2.new(1, -14, 1, 0), (ui.List(Enum.FillDirection.Vertical, v47.sectionGap)), Parent = parent})
        local total = 0
        local count = 0

        for layoutOrder, v635 in v13 do
            if v635.touchOnly and not v626 then
                continue
            end

            if v635.keyboardOnly and not v627 then
                continue
            end

            if v635.staging and not a28.ReplayNewPlayer then
                continue
            end

            if v635.keybinds then
                total += keybindSection(parent2, layoutOrder).Size.Y.Offset
                count += 1
            elseif v635.padbinds then
                if ui.Gamepad then
                    total += padSection(parent2, layoutOrder).Size.Y.Offset
                    count += 1
                end
            else
                local v636 = {}
                local gamepad = ui.Gamepad

                for _, item in v635.items do
                    if not v628 and item.assistOnly then
                        continue
                    end

                    if not gamepad and item.padOnly then
                        continue
                    end

                    if not gamepad or not item.notPad then
                        table.insert(v636, item)
                    end
                end

                local v640 = #v636 * v47.rowH
                local v641 = v47.title + 8
                local v642 = v641 + v47.titleGap
                local v643 = not v635.preview and 0 or v47.preview + 8
                local v644 = v642 + v643
                local parent3 = ui.new("Frame", {Name = v635.title, Size = UDim2.new(1, 0, 0, v644 + v640), LayoutOrder = layoutOrder, Parent = parent2})

                if v635.preview then
                    crossPreview(parent3, v641 + v47.titleGap, total + (count * v47.sectionGap), parent)
                end

                ui.SectionTitle(v635.title, {Size = UDim2.new(1, 0, 0, v641), TextSize = v47.title, Parent = parent3})
                local ui5 = ui.new("Frame", {Name = "Card", Position = UDim2.fromOffset(0, v644), Size = UDim2.new(1, 0, 0, v640), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.3, ui.Corner(12), ui.Stroke(colors.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0)), Parent = parent3})
                local length = #v52

                for layoutOrder2, item in v636 do
                    if item.kind == "slider" then
                        sliderRow(ui5, layoutOrder2, item)
                    elseif item.kind ~= "switch" then
                        actionRow(ui5, layoutOrder2, item)
                    else
                        switchRow(ui5, layoutOrder2, item)
                    end
                end

                if const v650 = v52[length + 1] then
                    v53[v650.land] = parent3
                end

                total += parent3.Size.Y.Offset
                count += 1
            end
        end

        local v651 = total + ((math.max(0, count - 1) * v47.sectionGap) + 4)
        parent.CanvasSize = UDim2.fromOffset(0, v651)
        v46 = (((v651 + 92) + 14) + v629) + 18
        ui3 = ui.new("Frame", {Name = "Fade", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -(v629 + 14)), Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = colors.PanelLo, ZIndex = 4, Visible = false, (ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 90, NumberSequence.new(1, 0.05))), Parent = content})
        parent:GetPropertyChangedSignal("CanvasPosition"):Connect(updateFade)
        parent:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateFade)
        parent:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateFade)
        local parent4 = ui.new("Frame", {Name = "Footer", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, v629), Parent = content})
        ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.92, BackgroundColor3 = colors.Stroke, Size = UDim2.new(1, 0, 0, 1), Parent = parent4})
        local button = ui.Button
        local v654 = {Name = "Reset", Text = "DEFAULTS", Style = "Dark", TextSize = v47.button, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1)}
        local udim2FromOffset = UDim2.fromOffset

        if ui.Compact then
            v607 = 210
        else
            v607 = 190
        end

        v654.Size = udim2FromOffset(v607, v47.footerBtn)
        v654.Parent = parent4

        function v654.OnClick()
            --[[
              name: OnClick
              line: 2112
              upvalues:
                SettingsStore (copy, index: 1)
            ]]
            for v656, default in SettingsStore.DEFAULTS do
                if not SettingsStore.MEMORY[v656] then
                    SettingsStore.Set(v656, default, "batch")
                end
            end
        end

        local v658 = button(v654)
        local button2 = ui.Button
        local v660 = {Name = "LeaveMatch", Text = "LEAVE MATCH", Style = "Danger", TextSize = v47.button, AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1)}
        udim2FromOffset = UDim2.fromOffset
        local v661 = ui.Compact and 250 or 230
        v660.Size = udim2FromOffset(v661, v47.footerBtn)
        v660.Visible = state.InMatch()
        v660.Parent = parent4
        v44 = button2(v660)
        v50 = false
        v44.Activated:Connect(openConfirm)
        v54 = {items = {v658.Instance, v44.Instance}, land = v658.Instance}

        if ui.Gamepad then
            local textSize
            local v663 = ui.Compact and 36 or 32
            local parent5 = ui.new(
                "Frame",
                {
                    Name = "PadNotice",
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -((v629 + 14) + 8)),
                    Size = UDim2.fromOffset(0, v663),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = colors.Void,
                    BackgroundTransparency = 0.1,
                    Visible = false,
                    ZIndex = 8,
                    ui.Corner(theme.Radius.Pill),
                    ui.Stroke(colors.Warning, 1, 0.55),
                    ui.Padding(0, 16, 0, 16),
                    (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)),
                    Parent = content
                }
            )
            local newUi = ui.new
            local v666 = {Name = "Text", Text = "", LayoutOrder = 1, ZIndex = 9, FontFace = fonts.Heavy}

            if ui.Compact then
                textSize = 16
            else
                textSize = 14
            end

            v666.TextSize = textSize
            v666.TextColor3 = colors.Warning
            v666.AutomaticSize = Enum.AutomaticSize.X
            v666.Size = UDim2.fromOffset(0, v663)
            v666.Parent = parent5
            ui7 = newUi("TextLabel", v666)
            v377 = ui.PadCap(Enum.KeyCode.ButtonA, {LayoutOrder = 2, ZIndex = 9, Height = v663 - 8, Parent = parent5})
            ui6 = parent5
        end

        pcall(
            function()
                --[[
                  line: 2169
                  upvalues:
                    v658 (copy, index: 1)
                    v44 (ref,  index: 2)
                ]]
                local instance = v658.Instance
                local instance2 = v44.Instance
                instance.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                instance2.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
                instance.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
                instance2.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
            end
        )

        a28.Debug.leaveConfirm = function()
            --[[
              line: 2177
              upvalues:
                openConfirm (copy, index: 1)
                v69 (ref,  index: 2)
            ]]
            openConfirm()
            local v669 = v69

            return {visible = v669 and v669.layer.Visible, body = v669 and v669.body.Text}
        end

        for v670, v671 in v37 do
            v671(SettingsStore.Get(v670), true)
        end
    end

    local function resize()
        --[[
          name: resize
          line: 2189
          upvalues:
            ui (copy, index: 1)
            v46 (ref,  index: 2)
            v47 (ref,  index: 3)
            v35 (copy, index: 4)
            v571 (ref,  index: 5)
            updateFade (copy, index: 6)
        ]]
        local v673 = ui.CanvasSize()
        local v674 = v673.Y - ui.TopInset() - 12
        local v675 = math.max(math.min(v46, v674), (math.min(v46, 360)))
        local v676 = math.min(v47.winW, v673.X - 24)
        v35.Holder.Size = UDim2.fromOffset(v676, v675)
        v35.Refit()

        if v571 then
            v571()
        end

        task.defer(updateFade)
    end

    local function relayout()
        --[[
          name: relayout
          line: 2202
          upvalues:
            v35 (copy, index: 1)
            ui (copy, index: 2)
            a28 (copy, index: 3)
            userInputService (copy, index: 4)
            v82 (ref,  index: 5)
            v45 (ref,  index: 6)
            build (copy, index: 7)
            resize (copy, index: 8)
        ]]
        if not v35.IsOpen then
            return
        end

        local v678 = ui.Compact and "c" or "d"
        local v679 = ui.Touch and a28.OpenTouchEditor ~= nil
        local v680 = v679 and "t" or ""
        local v681 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v682 = v681 and "k" or ""
        local v683 = ui.Touch or ui.Gamepad or v82
        local v684 = v683 and "a" or ""
        local v685 = ui.Gamepad and "p" or ""

        if v678 .. v680 .. v682 .. v684 .. v685 ~= v45 then
            build()
        end

        resize()
    end

    ui.ScaleChanged:Connect(relayout)
    ui.LayoutChanged:Connect(relayout)
    ui.TouchChanged:Connect(relayout)
    ui.TopInsetChanged:Connect(relayout)

    ui.GamepadChanged:Connect(
        function()
            --[[
              line: 2216
              upvalues:
                v35 (copy, index: 1)
                v218 (ref,  index: 2)
                ui (copy, index: 3)
                a28 (copy, index: 4)
                userInputService (copy, index: 5)
                v82 (ref,  index: 6)
                v45 (ref,  index: 7)
                build (copy, index: 8)
                resize (copy, index: 9)
            ]]
            if v35.IsOpen and not v218 then
                local v686 = ui.Compact and "c" or "d"
                local v687 = ui.Touch and a28.OpenTouchEditor ~= nil
                local v688 = v687 and "t" or ""
                local v689 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v690 = v689 and "k" or ""
                local v691 = ui.Touch or ui.Gamepad or v82
                local v692 = v691 and "a" or ""
                local v693 = ui.Gamepad and "p" or ""

                if v686 .. v688 .. v690 .. v692 .. v693 ~= v45 then
                    if not v35.IsOpen then
                        return
                    end

                    local v694 = ui.Compact and "c" or "d"
                    local v695 = ui.Touch and a28.OpenTouchEditor ~= nil
                    local v696 = v695 and "t" or ""
                    local v697 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                    local v698 = v697 and "k" or ""
                    local v699 = ui.Touch or ui.Gamepad or v82
                    local v700 = v699 and "a" or ""
                    local v701 = ui.Gamepad and "p" or ""

                    if v694 .. v696 .. v698 .. v700 .. v701 ~= v45 then
                        build()
                    end

                    resize()
                end
            end
        end
    )

    SettingsStore.Changed:Connect(
        function(text, a703)
            --[[
              line: 2223
              upvalues:
                v37 (ref,  index: 1)
                v35 (copy, index: 2)
                v48 (ref,  index: 3)
                v571 (ref,  index: 4)
            ]]
            if const v704 = v37[text] then
                v704(a703, not v35.IsOpen or v48 ~= nil and v48.item.key == text)
            end

            if v571 and v35.IsOpen and string.sub(text, 1, 9) == "crosshair" then
                v571()
            end
        end
    )

    local function endDrag()
        --[[
          name: endDrag
          line: 2233
          upvalues:
            v48 (ref,  index: 1)
            ui2 (ref,  index: 2)
            ui (copy, index: 3)
            theme (copy, index: 4)
        ]]
        local v706 = v48
        if not v706 then
            return
        end

        v48 = nil

        if ui2 then
            ui2.ScrollingEnabled = true
        end

        ui.Tween(ui.GetScaleObj(v706.knob), theme.Tween.PopSmall, {Scale = 1})
    end

    userInputService.InputEnded:Connect(
        function(input: InputObject)
            --[[
              line: 2244
              upvalues:
                v48 (ref,  index: 1)
                ui2 (ref,  index: 2)
                ui (copy, index: 3)
                theme (copy, index: 4)
            ]]
            if v48 then
                if input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch
                then
                    local v708 = v48
                    if not v708 then
                        return
                    end

                    v48 = nil

                    if ui2 then
                        ui2.ScrollingEnabled = true
                    end

                    ui.Tween(ui.GetScaleObj(v708.knob), theme.Tween.PopSmall, {Scale = 1})
                end
            end
        end
    )

    runService.RenderStepped:Connect(
        function()
            --[[
              line: 2249
              upvalues:
                v48 (ref,  index: 1)
                v35 (copy, index: 2)
                ui2 (ref,  index: 3)
                ui (copy, index: 4)
                theme (copy, index: 5)
                SettingsStore (copy, index: 6)
                tick (copy, index: 7)
            ]]
            local v709 = v48
            if not v709 then
                return
            end

            if not v35.IsOpen then
                local v710 = v48
                if not v710 then
                    return
                end

                v48 = nil

                if ui2 then
                    ui2.ScrollingEnabled = true
                end

                ui.Tween(ui.GetScaleObj(v710.knob), theme.Tween.PopSmall, {Scale = 1})

                return
            end

            local key = v709.item.key
            local range = SettingsStore.RANGES[key]
            local v713 = ui.PointerAbs()
            local clampedValue = math.clamp((v713.X - v709.track.AbsolutePosition.X) / math.max(1, v709.track.AbsoluteSize.X), 0, 1)
            local v715 = range[1] + clampedValue * (range[2] - range[1])

            if v709.item.round then
                v715 = math.floor(v715 + 0.5)
            end

            if v715 ~= SettingsStore.Get(key) then
                SettingsStore.Set(key, v715, "batch")
                tick(clampedValue)
            end
        end
    )

    local v716 = {token = 0, dir = 0, source = nil, steps = 0}

    local function stopNudge(a718)
        --[[
          name: stopNudge
          line: 2279
          upvalues:
            v716 (copy, index: 1)
        ]]
        if a718 == nil or v716.source == a718 then
            v716.token += 1
            v716.dir = 0
            v716.source = nil
        end
    end

    local function startNudge(dir, source: string)
        --[[
          name: startNudge
          line: 2285
          upvalues:
            guiService (copy, index: 1)
            v39 (ref,  index: 2)
            v35 (copy, index: 3)
            v218 (ref,  index: 4)
            v716 (copy, index: 5)
            setSlider (copy, index: 6)
            SettingsStore (copy, index: 7)
        ]]
        local selectedObject = guiService.SelectedObject
        local slider = selectedObject and v39[selectedObject]

        if not slider or not v35.IsOpen or v218 then
            return false
        end

        if v716.dir == dir and v716.source == source then
            return true
        end

        v716.token += 1
        local token = v716.token
        v716.dir = dir
        v716.source = source
        local key = slider.key
        local step = slider.step or 0.05
        setSlider(slider, SettingsStore.Get(key) + (dir * step))
        v716.steps += 1

        task.spawn(
            function()
                --[[
                  line: 2301
                  upvalues:
                    token (copy, index: 1)
                    v716 (copy, index: 2)
                    v35 (copy, index: 3)
                    guiService (copy, index: 4)
                    selectedObject (copy, index: 5)
                    setSlider (copy, index: 6)
                    slider (copy, index: 7)
                    SettingsStore (copy, index: 8)
                    key (copy, index: 9)
                    dir (copy, index: 10)
                    step (copy, index: 11)
                ]]
                task.wait(0.35)
                local timestamp = os.clock()

                while token == v716.token and v35.IsOpen do
                    if guiService.SelectedObject ~= selectedObject then
                        break
                    end

                    setSlider(slider, SettingsStore.Get(key) + (dir * step))
                    v716.steps += 1
                    local clampedValue = math.clamp((os.clock() - timestamp) / 1, 0, 1)
                    task.wait((clampedValue * -0.06) + 0.09)
                end
            end
        )

        return true
    end

    Keybinds.OnInput(
        "Began",
        function(a729)
            --[[
              line: 2313
              upvalues:
                v35 (copy, index: 1)
                startNudge (copy, index: 2)
            ]]
            local dir = a729.KeyCode ~= Enum.KeyCode.DPadLeft
                and (a729.KeyCode ~= Enum.KeyCode.DPadRight and 0 or 1)
                or -1

            if dir ~= 0 and v35.IsOpen then
                startNudge(dir, "dpad")
            end
        end
    )

    Keybinds.OnInput(
        "Ended",
        function(a731)
            --[[
              line: 2319
              upvalues:
                v716 (copy, index: 1)
            ]]
            if a731.KeyCode == Enum.KeyCode.DPadLeft or a731.KeyCode == Enum.KeyCode.DPadRight then
                if v716.source == "dpad" then
                    v716.token += 1
                    v716.dir = 0
                    v716.source = nil
                end
            elseif a731.KeyCode == Enum.KeyCode.Thumbstick1 and v716.source == "stick" then
                v716.token += 1
                v716.dir = 0
                v716.source = nil
            end
        end
    )

    Keybinds.OnInput(
        "Changed",
        function(a732)
            --[[
              line: 2326
              upvalues:
                v35 (copy, index: 1)
                startNudge (copy, index: 2)
                v716 (copy, index: 3)
            ]]
            if a732.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                return
            end

            local x = a732.Position.X
            local y = a732.Position.Y
            local absoluteValue = math.abs(x)

            if not (0.5 <= absoluteValue) or not (math.abs(y) < absoluteValue) then
                if (absoluteValue < 0.35 or absoluteValue < math.abs(y)) and v716.source == "stick" then
                    v716.token += 1
                    v716.dir = 0
                    v716.source = nil
                end
            else
                if v35.IsOpen then
                    local dir = not (0 < x) and -1 or 1

                    if startNudge(dir, "stick") then
                        return
                    end
                end

                if v716.source == "stick" then
                    v716.token += 1
                    v716.dir = 0
                    v716.source = nil
                end
            end
        end
    )

    local function navUsable(a738)
        --[[
          name: navUsable
          line: 2343
        ]]
        if not a738 or not a738.Parent or not a738.Selectable then
            return false
        end

        local v739
        v739 = a738

        while v739 and not v739:IsA("LayerCollector") do
            if v739:IsA("GuiObject") and not v739.Visible then
                return false
            end

            v739 = v739.Parent
        end

        local v740 = v739 ~= nil
        return v740
    end

    local function navChain()
        --[[
          name: navChain
          line: 2357
          upvalues:
            navUsable (copy, index: 1)
            v35 (copy, index: 2)
            v52 (ref,  index: 3)
            v54 (ref,  index: 4)
        ]]
        local v742 = {}

        local function add(a744)
            --[[
              name: add
              line: 2359
              upvalues:
                navUsable (copy, index: 1)
                v742 (copy, index: 2)
            ]]
            local items = {}

            for _, item in a744.items do
                if navUsable(item) then
                    table.insert(items, item)
                end
            end

            if 0 < #items then
                local v748 = {items = items, land = if table.find(items, a744.land) then a744.land else items[#items]}
                table.insert(v742, v748)
            end
        end

        add({items = {v35.CloseButton}, land = v35.CloseButton})

        for _, v750 in v52 do
            add(v750)
        end

        if v54 then
            add(v54)
        end

        return v742
    end

    local function wireNav(selectedObject: GuiObject?)
        --[[
          name: wireNav
          line: 2381
          upvalues:
            navChain (copy, index: 1)
        ]]
        local v753 = navChain()
        local index

        for v755, v756 in v753 do
            index = table.find(v756.items, selectedObject)

            if index then
                local v757 = v753[v755 - 1]
                local v758 = v753[v755 + 1]

                pcall(
                    function()
                        --[[
                          line: 2387
                          upvalues:
                            selectedObject (copy, index: 1)
                            v757 (copy, index: 2)
                            v758 (copy, index: 3)
                            v756 (copy, index: 4)
                            index (copy, index: 5)
                        ]]
                        local land
                        local selectedObject2 = selectedObject

                        if v757 then
                            land = v757.land
                        else
                            land = nil
                        end

                        selectedObject2.NextSelectionUp = land
                        selectedObject2.NextSelectionDown = if v758 then v758.land else nil
                        selectedObject2.NextSelectionLeft = v756.items[index - 1]
                        selectedObject2.NextSelectionRight = v756.items[index + 1]
                    end
                )

                return true
            end
        end

        return false
    end

    local function revealSelected(selectedObject: GuiObject?)
        --[[
          name: revealSelected
          line: 2401
          upvalues:
            ui2 (ref,  index: 1)
            ui (copy, index: 2)
            v53 (ref,  index: 3)
            ui8 (ref,  index: 4)
            v47 (ref,  index: 5)
            theme (copy, index: 6)
        ]]
        local ancestor = ui2

        if not ancestor or not selectedObject:IsDescendantOf(ancestor) then
            return
        end

        local v764
        local y = ancestor.AbsoluteWindowSize.Y
        local v766 = if 0 < selectedObject.Size.Y.Offset and selectedObject.Size.Y.Scale == 0 then selectedObject.AbsoluteSize.Y / selectedObject.Size.Y.Offset else ui.Scale
        local v767 = selectedObject.AbsolutePosition.Y - ancestor.AbsolutePosition.Y
        local v768 = v767 + selectedObject.AbsoluteSize.Y
        local v769 = v53[selectedObject]
        if v769 then
            v767 = math.min(v767, v769.AbsolutePosition.Y - ancestor.AbsolutePosition.Y)
        end

        local v770 = 6 * v766

        if not v769 and ui8 and selectedObject:IsDescendantOf(ui8) then
            v770 += (v47.preview + 8) * v766
        end

        local y2 = ancestor.CanvasPosition.Y

        if v767 < v770 then
            v764 = y2 + v767 - v770
        else
            v764 = if y - (48 * v766) < v768 then y2 + v768 - (y - (48 * v766)) else y2
        end

        local y3 = math.clamp(v764, 0, (math.max(0, ancestor.AbsoluteCanvasSize.Y - y)))

        if 1 < math.abs(y3 - y2) then
            ui.Tween(ancestor, theme.Tween.Fast, {CanvasPosition = Vector2.new(0, y3)})
        end
    end

    guiService:GetPropertyChangedSignal("SelectedObject"):Connect(
        function()
            --[[
              line: 2432
              upvalues:
                guiService (copy, index: 1)
                v40 (ref,  index: 2)
                v97 (ref,  index: 3)
                ui (copy, index: 4)
                theme (copy, index: 5)
                v35 (copy, index: 6)
                wireNav (copy, index: 7)
                revealSelected (copy, index: 8)
            ]]
            local selectedObject = guiService.SelectedObject
            local v774 = selectedObject and v40[selectedObject]

            if v97 and v97 ~= v774 then
                ui.Tween(v97, theme.Tween.Fast, {BackgroundTransparency = 1})
            end

            v97 = v774

            if v774 then
                ui.Tween(v774, theme.Tween.Fast, {BackgroundTransparency = 0.94})
            end

            if selectedObject and v35.IsOpen and selectedObject:IsDescendantOf(v35.Root) then
                wireNav(selectedObject)
                revealSelected(selectedObject)
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 2448
              upvalues:
                v44 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            if v44 then
                v44.Instance.Visible = state.InMatch()
            end
        end
    )

    a28.Debug.aimAssistRow = function(a775, a776)
        --[[
          line: 2457
          upvalues:
            v38 (ref,  index: 1)
            v82 (ref,  index: 2)
            v35 (copy, index: 3)
            ui (copy, index: 4)
            a28 (copy, index: 5)
            userInputService (copy, index: 6)
            v45 (ref,  index: 7)
            build (copy, index: 8)
            resize (copy, index: 9)
            content (copy, index: 10)
            SettingsStore (copy, index: 11)
        ]]
        local camera

        if a775 == "flip" then
            if const aimAssist = v38.aimAssist then
                aimAssist()
            end
        elseif a775 == "show" then
            v82 = a776 == true

            if v35.IsOpen then
                local v779 = ui.Compact and "c" or "d"
                local v780 = ui.Touch and a28.OpenTouchEditor ~= nil
                local v781 = v780 and "t" or ""
                local v782 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v783 = v782 and "k" or ""
                local v784 = ui.Touch or ui.Gamepad or v82
                local v785 = v784 and "a" or ""
                local v786 = ui.Gamepad and "p" or ""

                if v779 .. v781 .. v783 .. v785 .. v786 ~= v45 then
                    build()
                end

                resize()
            end
        end

        local aimAssist = content:FindFirstChild("aimAssist", true)
        local shown = false

        if aimAssist and aimAssist:IsA("GuiObject") and v35.IsOpen then
            local v789
            shown = true
            v789 = aimAssist

            while v789 do
                if v789 ~= content then
                    if v789:IsA("GuiObject") and not v789.Visible then
                        shown = false
                    end

                    v789 = v789.Parent
                    continue
                end

                break
            end
        end

        local success, result = pcall(require, (game:GetService("ReplicatedStorage").Shared:FindFirstChild("Camera")))

        if not success or type(result) ~= "table" or type(result.GetAimAssistEnabled) ~= "function" then
            camera = nil
        else
            camera = result.GetAimAssistEnabled()
        end

        return {shown = shown, row = aimAssist ~= nil, value = SettingsStore.Get("aimAssist"), camera = camera, touch = ui.Touch}
    end

    a28.Debug.keybinds = function(a792, id, a794)
        --[[
          line: 2487
          upvalues:
            openCapture (copy, index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            SettingsStore (copy, index: 4)
            v217 (ref,  index: 5)
            v218 (ref,  index: 6)
            ui4 (ref,  index: 7)
            v190 (ref,  index: 8)
        ]]
        if a792 == "capture" and type(id) == "string" then
            openCapture(id, (a794 or 1))
        elseif a792 == "cancel" then
            closeCapture()
        elseif a792 == "reset" then
            local v795 = Keybinds.ResetAll()
            SettingsStore.SaveKeybinds(v795)

            return v795
        end

        local v796 = {}

        for _, action in Keybinds.ACTIONS do
            v796[action.id] = table.concat(Keybinds.Get(action.id), ",")
        end

        local v799 = v217
        v796._capturing = if v218 then v218.id .. "#" .. v218.slot else false
        v796._card = v799 ~= nil and v799.layer.Visible
        v796._pad = if v799 then v799.line1.Text else nil
        v796._focus = v799 ~= nil and v799.box:IsFocused()
        v796._notice = if ui4 then ui4.Text else nil
        local section = next(v190) ~= nil
        v796._section = section

        return v796
    end

    local function guiName(key)
        --[[
          name: guiName
          line: 2518
          upvalues:
            v373 (ref, index: 1)
        ]]
        return if not key then nil elseif const v803 = v373[key] then "chip:" .. v803.id .. "#" .. v803.slot else key.Name
    end

    a28.Debug.padSettings = function(a804, key, a806)
        --[[
          line: 2528
          upvalues:
            v372 (ref,  index: 1)
            guiService (copy, index: 2)
            ui2 (ref,  index: 3)
            openPadCapture (copy, index: 4)
            v374 (ref,  index: 5)
            Keybinds (copy, index: 6)
            SettingsStore (copy, index: 7)
            paintPadBinds (copy, index: 8)
            v35 (copy, index: 9)
            ui (copy, index: 10)
            v373 (ref,  index: 11)
            v39 (ref,  index: 12)
            v716 (copy, index: 13)
            navChain (copy, index: 14)
            v217 (ref,  index: 15)
            v218 (ref,  index: 16)
            ui6 (ref,  index: 17)
            ui7 (ref,  index: 18)
            a28 (copy, index: 19)
        ]]
        local v807
        local capturing
        local v809

        if a804 == "select" and type(key) == "string" then
            local v810 = v372[key]

            if const v811 = v810 and v810[math.clamp((a806 or 1), 1, #v810)] then
                guiService.SelectedObject = v811.button
            end
        elseif a804 == "row" and type(key) == "string" then
            local selectedObject = ui2 and ui2:FindFirstChild(key, true)

            if selectedObject and selectedObject:IsA("GuiObject") then
                guiService.SelectedObject = selectedObject
            end
        elseif a804 == "nav" and type(key) == "string" then
            local selectedObject = guiService.SelectedObject

            if const selectedObject2 = selectedObject and selectedObject["NextSelection" .. key] then
                guiService.SelectedObject = selectedObject2
            end
        elseif a804 == "capture" and type(key) == "string" then
            local v815 = v372[key]
            local v816 = v815 and v815[math.clamp((a806 or 1), 1, (math.max(1, #v815)))]
            openPadCapture(key, (a806 or 1), (v816 and v816.button))
        elseif a804 == "reset" and v374 then
            local v817 = Keybinds.PadResetAll()
            SettingsStore.SavePadBinds(v817)
            paintPadBinds()
        end

        local selectedObject = guiService.SelectedObject
        local v819 = {open = v35.IsOpen, gamepad = ui.Gamepad}

        if selectedObject then
            v807 = if const v820 = v373[selectedObject] then "chip:" .. v820.id .. "#" .. v820.slot else selectedObject.Name
        else
            v807 = nil
        end

        v819.selected = v807 or false
        local v821 = selectedObject and v39[selectedObject]
        v819.slider = v821 and {key = v821.key, value = SettingsStore.Get(v821.key)} or false
        v819.nudgeSteps = v716.steps
        local chain = {}

        for _, v824 in navChain() do
            local parts = {}

            for _, item in v824.items do
                local v828

                if item then
                    v828 = if const v829 = v373[item] then "chip:" .. v829.id .. "#" .. v829.slot else item.Name
                else
                    v828 = nil
                end

                table.insert(parts, v828)
            end

            table.insert(chain, table.concat(parts, "|"))
        end

        v819.chain = chain

        if ui2 then
            v819.canvasY = math.floor(ui2.CanvasPosition.Y + 0.5)
            v819.view = math.floor(ui2.AbsoluteWindowSize.Y + 0.5)
            v819.canvasH = math.floor(ui2.AbsoluteCanvasSize.Y + 0.5)

            if selectedObject and selectedObject:IsDescendantOf(ui2) then
                local v830 = selectedObject.AbsolutePosition.Y - ui2.AbsolutePosition.Y
                v819.selTop, v819.selBottom = math.floor(v830 + 0.5), math.floor((v830 + selectedObject.AbsoluteSize.Y) + 0.5)
            end
        end

        local v831 = v217

        if v218 then
            local id = v218.id
            local slot = v218.slot
            local v834 = v218.pad and " pad" or " kb"
            capturing = id .. "#" .. slot .. v834
        else
            capturing = false
        end

        v819._capturing = capturing
        v819._card = v831 ~= nil and v831.layer.Visible
        v819._pad = if v831 then v831.line1.Text else nil

        if v831 then
            v809 = v831.holdHint.Visible and "hold B to cancel" or v831.line2.Text
        else
            v809 = nil
        end

        v819._hint = v809
        v819._notice = if ui6 and ui6.Visible and ui7 then ui7.Text else false
        local section = next(v372) ~= nil
        v819._section = section
        v819._resetEnabled = if v374 then v374.Instance.Selectable else nil
        v819._padCapturing = a28.PadCapturing == true
        local rows = {}

        for v837, v838 in v372 do
            local parts = {}

            for _, v841 in v838 do
                local glyph = v841.cap:FindFirstChild("Glyph")
                local v843 = v841.dash.Visible and "-"
                    or glyph and glyph.Visible and "img"
                    or v841.cap:FindFirstChild("Key").Text
                table.insert(parts, v843)
            end

            rows[v837] = table.concat(Keybinds.PadGet(v837), ",") .. " [" .. table.concat(parts, ",") .. "]"
        end

        v819.rows = rows

        return v819
    end

    a28.Debug.settingsOpen = function(a844, a845)
        --[[
          line: 2604
          upvalues:
            SettingsStore (copy, index: 1)
            a28 (copy, index: 2)
            content (copy, index: 3)
        ]]
        if type(a844) == "string" and type(a845) == "number" then
            SettingsStore.Set(a844, a845)
        end

        a28.MenuManager.Open("Settings")

        if type(a844) == "string" then
            task.wait(0.5)
            local v846 = content:FindFirstChild(a844, true)
            local v847 = content:FindFirstAncestorWhichIsA("ScrollingFrame") or content

            if v846 and v846:IsA("GuiObject") and v847:IsA("ScrollingFrame") then
                v847.CanvasPosition = Vector2.new(0, (math.max(0, (v846.AbsolutePosition.Y - v847.AbsolutePosition.Y + v847.CanvasPosition.Y) - 120)))
            end
        end

        return a28.MenuManager.IsOpen("Settings")
    end

    a28.MenuManager.Register(
        "Settings",
        {
            open = (function()
                --[[
                  name: open
                  line: 2621
                  upvalues:
                    ui (copy, index: 1)
                    a28 (copy, index: 2)
                    userInputService (copy, index: 3)
                    v82 (ref,  index: 4)
                    v45 (ref,  index: 5)
                    build (copy, index: 6)
                    v37 (ref,  index: 7)
                    SettingsStore (copy, index: 8)
                    v44 (ref,  index: 9)
                    state (copy, index: 10)
                    v69 (ref,  index: 11)
                    v50 (ref,  index: 12)
                    count (ref,  index: 13)
                    ui2 (ref,  index: 14)
                    resize (copy, index: 15)
                    v35 (copy, index: 16)
                    selectedObject (ref,  index: 17)
                    guiService (copy, index: 18)
                ]]
                local v848 = ui.Compact and "c" or "d"
                local v849 = ui.Touch and a28.OpenTouchEditor ~= nil
                local v850 = v849 and "t" or ""
                local v851 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v852 = v851 and "k" or ""
                local v853 = ui.Touch or ui.Gamepad or v82
                local v854 = v853 and "a" or ""
                local v855 = ui.Gamepad and "p" or ""

                if v848 .. v850 .. v852 .. v854 .. v855 ~= v45 then
                    build()
                end

                for v856, v857 in v37 do
                    v857(SettingsStore.Get(v856), true)
                end

                v44.Instance.Visible = state.InMatch()

                if v69 then
                    v69.layer.Visible = false
                end

                v50 = false
                count += 1
                v44:SetText("LEAVE MATCH")

                if ui2 then
                    ui2.CanvasPosition = Vector2.zero
                end

                resize()
                v35:Open()

                if selectedObject and ui.Gamepad then
                    guiService.SelectedObject = selectedObject
                end
            end),
            close = (function(a858)
                --[[
                  name: close
                  line: 2642
                  upvalues:
                    v69 (ref,  index: 1)
                    closeCapture (copy, index: 2)
                    sel (ref,  index: 3)
                    v716 (copy, index: 4)
                    v48 (ref,  index: 5)
                    ui2 (ref,  index: 6)
                    ui (copy, index: 7)
                    theme (copy, index: 8)
                    guiService (copy, index: 9)
                    v35 (copy, index: 10)
                ]]
                if v69 then
                    v69.layer.Visible = false
                end

                closeCapture()
                sel = nil
                v716.token += 1
                v716.dir = 0
                v716.source = nil

                if const v859 = v48 then
                    v48 = nil

                    if ui2 then
                        ui2.ScrollingEnabled = true
                    end

                    ui.Tween(ui.GetScaleObj(v859.knob), theme.Tween.PopSmall, {Scale = 1})
                end

                local selectedObject = guiService.SelectedObject

                if selectedObject and selectedObject:IsDescendantOf(v35.Root) then
                    guiService.SelectedObject = nil
                end

                v35:Close(a858)
            end),
            select = (function()
                --[[
                  name: select
                  line: 2654
                  upvalues:
                    v218 (ref,  index: 1)
                    sel (ref,  index: 2)
                    navUsable (copy, index: 3)
                    selectedObject (ref,  index: 4)
                ]]
                if v218 and v218.pad then
                    return nil
                end

                if sel and navUsable(sel) then
                    return sel
                end

                return selectedObject
            end),
            back = (function()
                --[[
                  name: back
                  line: 2665
                  upvalues:
                    v218 (ref,  index: 1)
                    closeCapture (copy, index: 2)
                    v69 (ref,  index: 3)
                    v44 (ref,  index: 4)
                    ui (copy, index: 5)
                    guiService (copy, index: 6)
                ]]
                if v218 then
                    if not v218.pad then
                        closeCapture()
                    end

                    return true
                end

                if not v69 or not v69.layer.Visible then
                    return false
                end

                if v69 then
                    v69.layer.Visible = false
                end

                if v44 and ui.Gamepad then
                    guiService.SelectedObject = v44.Instance
                end

                return true
            end)
        }
    )
end

return v8