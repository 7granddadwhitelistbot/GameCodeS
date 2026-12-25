local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local guiService = game:GetService("GuiService")
local Keybinds = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Keybinds"))
local HudColors = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("HudColors"))
local v7 = {}

local function pct(a9)
    --[[
      name: pct
      line: 73
    ]]
    return string.format("%d%%", (math.floor((a9 * 100) + 0.5)))
end

local v10 = {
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
                fmt = (function(a11: number)
                    --[[
                      name: fmt
                      line: 81
                    ]]
                    return string.format("%.2fx", a11)
                end)
            },
            {
                key = "padSensitivity",
                kind = "slider",
                label = "CONTROLLER SENSITIVITY",
                desc = "How fast the right stick turns the camera",
                step = 0.05,
                padOnly = true,
                fmt = (function(a12: number)
                    --[[
                      name: fmt
                      line: 84
                    ]]
                    return string.format("%.2fx", a12)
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
                fmt = (function(a13)
                    --[[
                      name: fmt
                      line: 88
                    ]]
                    return (tostring((math.floor(a13 + 0.5))))
                end)
            },
            {key = "aimZoom", kind = "slider", label = "AIM ZOOM", desc = "How far aiming zooms in", step = 0.05, fmt = pct},
            {
                key = "aimSensitivity",
                kind = "slider",
                label = "AIM SENSITIVITY",
                desc = "How fast the camera turns while aiming",
                step = 0.05,
                fmt = (function(a14: number)
                    --[[
                      name: fmt
                      line: 94
                    ]]
                    return string.format("%.2fx", a14)
                end)
            },
            {key = "aimAssist", kind = "switch", label = "AIM ASSIST", desc = "Helps your aim stay on enemies", assistOnly = true},
            {key = "firstPerson", kind = "switch", label = "FIRST PERSON", desc = "Start in first person", capAction = "View", pad = Enum.KeyCode.DPadUp},
            {key = "viewBobbing", kind = "switch", label = "VIEW BOBBING", desc = "Camera bounce as you walk in first person"}
        }
    },
    {
        title = "CROSSHAIR",
        items = {
            {key = "crosshair", kind = "switch", label = "CROSSHAIR", desc = "Off: no crosshair (for your own overlay)"},
            {key = "trueAim", kind = "switch", label = "TRUE AIM DOT", desc = "The dot moves to where a blocked shot lands"},
            {
                key = "crosshairColor",
                kind = "slider",
                label = "CROSSHAIR COLOR",
                desc = "The colour of your crosshair",
                step = 1,
                round = true,
                fmt = (function(a15)
                    --[[
                      name: fmt
                      line: 110
                      upvalues:
                        HudColors (copy, index: 1)
                    ]]
                    return HudColors.Pick(HudColors.CROSSHAIR, a15).name
                end),
                tint = (function(a16)
                    --[[
                      name: tint
                      line: 112
                      upvalues:
                        HudColors (copy, index: 1)
                    ]]
                    return HudColors.Pick(HudColors.CROSSHAIR, a16).color
                end)
            },
            {
                key = "outlineColor",
                kind = "slider",
                label = "ENEMY OUTLINE",
                desc = "The colour enemies are outlined in",
                step = 1,
                round = true,
                fmt = (function(a17)
                    --[[
                      name: fmt
                      line: 115
                      upvalues:
                        HudColors (copy, index: 1)
                    ]]
                    return HudColors.Pick(HudColors.OUTLINE, a17).name
                end),
                tint = (function(a18)
                    --[[
                      name: tint
                      line: 117
                      upvalues:
                        HudColors (copy, index: 1)
                    ]]
                    return HudColors.Pick(HudColors.OUTLINE, a18).color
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
                fmt = (function(a19)
                    --[[
                      name: fmt
                      line: 146
                    ]]
                    if 1.5 <= a19 then
                        return "NEXT"
                    end

                    if 0.5 <= a19 then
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
local v20 = {winW = 720, rowH = 64, pad = 18, label = 19, desc = 16, title = 16, cap = 22, switchW = 58, trackW = 236, trackH = 8, knob = 22, valueW = 64, value = 19, sectionGap = 18, titleGap = 8, footerBtn = 52, footerTop = 16, button = 20, kbRowH = 52, chipW = 124, chipH = 36, chipText = 16, chipGap = 8, itemGap = 6, kbHeader = 34}
local v21 = {winW = 880, rowH = 74, pad = 20, label = 22, desc = 17, title = 18, cap = 24, switchW = 70, trackW = 272, trackH = 10, knob = 28, valueW = 78, value = 22, sectionGap = 18, titleGap = 8, footerBtn = 58, footerTop = 14, button = 22, kbRowH = 60, chipW = 136, chipH = 42, chipText = 18, chipGap = 8, itemGap = 6, kbHeader = 38}
local backgroundColor3 = Color3.fromRGB(58, 63, 78)
local textColor3 = Color3.fromRGB(142, 149, 166)

function v7.Init(a24)
    --[[
      name: Init
      line: 195
      upvalues:
        v20 (copy, index: 1)
        players (copy, index: 2)
        guiService (copy, index: 3)
        userInputService (copy, index: 4)
        textColor3 (copy, index: 5)
        backgroundColor3 (copy, index: 6)
        Keybinds (copy, index: 7)
        v21 (copy, index: 8)
        v10 (copy, index: 9)
        runService (copy, index: 10)
    ]]
    local ui = a24.UI
    local theme = a24.Theme
    local state = a24.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local SettingsStore = require(script.Parent.Parent.SettingsStore)
    local v31 = ui.Window(
        {
            Name = "Settings",
            Title = "SETTINGS",
            Size = UDim2.fromOffset(v20.winW, 640),
            Parent = a24.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 205
                  upvalues:
                    a24 (copy, index: 1)
                ]]
                a24.MenuManager.Close("Settings")
            end)
        }
    )
    local content = v31.Content
    local v33 = {}
    local v34 = {}
    local v35 = {}
    local v36 = {}
    local selectedObject = nil
    local ui2 = nil
    local ui3 = nil
    local v40 = nil
    local v41 = nil
    local v42 = 640
    local v43 = v20
    local v44 = nil
    local timestamp = 0
    local v46 = false
    local count = 0
    local v48 = {}
    local v49 = {}
    local v50 = nil

    local function addNav(items, a53)
        --[[
          name: addNav
          line: 235
          upvalues:
            v48 (ref, index: 1)
        ]]
        table.insert(v48, {items = items, land = a53 or items[1]})

        for v54, v55 in items do
            pcall(
                function()
                    --[[
                      line: 238
                      upvalues:
                        v55 (copy, index: 1)
                        v54 (copy, index: 2)
                        items (copy, index: 3)
                    ]]
                    if v54 == 1 then
                        v55.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                    end

                    if v54 == #items then
                        v55.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
                    end
                end
            )
        end
    end

    local function leaveCost()
        --[[
          name: leaveCost
          line: 253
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

        local v63 = "You'll forfeit: it counts as a loss with no XP, and a bot takes your place."
        local number = tonumber(players.LocalPlayer:GetAttribute("Streak")) or 0

        if 2 <= number then
            v63 ..= string.format("\nYour 🔥 %d win streak ends.", number)
        end

        return v63, true
    end

    local v65 = nil

    local function closeConfirm()
        --[[
          name: closeConfirm
          line: 281
          upvalues:
            v65 (ref, index: 1)
        ]]
        if v65 then
            v65.layer.Visible = false
        end
    end

    local function openConfirm()
        --[[
          name: openConfirm
          line: 286
          upvalues:
            v65 (ref,  index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            v31 (copy, index: 5)
            closeConfirm (copy, index: 6)
            fonts (copy, index: 7)
            a24 (copy, index: 8)
            leaveCost (copy, index: 9)
            guiService (copy, index: 10)
        ]]
        if not v65 then
            local newUi = ui.new
            local v69 = {Name = "LeaveConfirm", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 40, [1] = (ui.Corner((theme.Radius.Window
                or UDim.new(0, 18)))), Parent = v31.Holder}
            local ui2 = newUi("TextButton", v69)
            ui2.Activated:Connect(closeConfirm)
            local v71 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(470, 250), Radius = UDim.new(0, 16), Parent = ui2})
            ui.new("TextButton", {Name = "Sink", BackgroundTransparency = 1, Text = "", Selectable = false, ZIndex = 41, Size = UDim2.fromScale(1, 1), Parent = v71})

            pcall(
                function()
                    --[[
                      line: 312
                      upvalues:
                        v71 (copy, index: 1)
                    ]]
                    v71.SelectionGroup = true
                    v71.SelectionBehaviorUp, v71.SelectionBehaviorDown = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
                    v71.SelectionBehaviorLeft, v71.SelectionBehaviorRight = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
                end
            )

            ui.DisplayText({Name = "Title", Text = "LEAVE MATCH?", TextSize = 36, ZIndex = 42, Position = UDim2.fromOffset(0, 24), Size = UDim2.new(1, 0, 0, 40), TextColor3 = colors.Text, Parent = v71})

            v65 = {
                layer = ui2,
                card = v71,
                body = ui.new("TextLabel", {Name = "Body", Text = "", TextSize = 19, TextWrapped = true, ZIndex = 42, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 74), Size = UDim2.new(1, -56, 0, 70), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = v71}),
                stay = ui.Button({Name = "Stay", Text = "STAY", TextSize = 22, Style = "Dark", ZIndex = 43, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 28, 1, -24), Size = UDim2.fromOffset(196, 58), Parent = v71, OnClick = closeConfirm}),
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
                        Parent = v71,
                        OnClick = (function()
                            --[[
                              name: OnClick
                              line: 363
                              upvalues:
                                v65 (ref,  index: 1)
                                a24 (copy, index: 2)
                            ]]
                            if v65 then
                                v65.layer.Visible = false
                            end

                            a24.MenuManager.Close("Settings")
                            a24.QueueAction("LeaveMatch")
                        end)
                    }
                )
            }
        end

        local v72 = v65
        local text, v74 = leaveCost()
        v72.body.Text = text
        v72.body.TextColor3 = if v74 then colors.Text else colors.TextDim
        v72.layer.Visible = true
        ui.Enter(v72.card, Vector2.new(0, 16), 0, UDim2.fromScale(0.5, 0.5))

        if ui.Gamepad then
            guiService.SelectedObject = v72.stay.Instance
        end
    end

    local function showControls()
        --[[
          name: showControls
          line: 382
          upvalues:
            ui (copy, index: 1)
            a24 (copy, index: 2)
        ]]
        return ui.Touch and (a24.OpenTouchEditor ~= nil)
    end

    local function lastIsGamepad()
        --[[
          name: lastIsGamepad
          line: 385
          upvalues:
            ui (copy, index: 1)
        ]]
        return ui.Gamepad
    end

    local function showKeybinds()
        --[[
          name: showKeybinds
          line: 389
          upvalues:
            ui (copy, index: 1)
            userInputService (copy, index: 2)
        ]]
        return not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
    end

    local v78 = false

    local function showAssist()
        --[[
          name: showAssist
          line: 394
          upvalues:
            ui (copy, index: 1)
            v78 (ref,  index: 2)
        ]]
        return ui.Touch or ui.Gamepad or v78
    end

    local function modeKey()
        --[[
          name: modeKey
          line: 397
          upvalues:
            ui (copy, index: 1)
            a24 (copy, index: 2)
            userInputService (copy, index: 3)
            v78 (ref,  index: 4)
        ]]
        local v81 = ui.Compact and "c" or "d"
        local v82 = ui.Touch and a24.OpenTouchEditor ~= nil
        local v83 = v82 and "t" or ""
        local v84 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v85 = v84 and "k" or ""
        local v86 = ui.Touch or ui.Gamepad or v78
        local v87 = v86 and "a" or ""
        local v88 = ui.Gamepad and "p" or ""

        return v81 .. v83 .. v85 .. v87 .. v88
    end

    local selectionImageObject = ui.new("Frame", {Name = "SettingsSelection", Size = UDim2.fromScale(1, 1), ui.Corner(12), ui.Stroke(colors.Accent, 2, 0)})

    local function setHighlight(a91, backgroundTransparency)
        --[[
          name: setHighlight
          line: 411
          upvalues:
            ui (copy, index: 1)
            theme (copy, index: 2)
        ]]
        ui.Tween(a91, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
    end

    local v93 = nil

    local function hookRowFeedback(a95, a96)
        --[[
          name: hookRowFeedback
          line: 416
          upvalues:
            ui (copy, index: 1)
            theme (copy, index: 2)
            v93 (ref,  index: 3)
        ]]
        local v97 = false

        a95.MouseEnter:Connect(
            function()
                --[[
                  line: 418
                  upvalues:
                    ui (copy, index: 1)
                    v97 (ref,  index: 2)
                    a96 (copy, index: 3)
                    theme (copy, index: 4)
                ]]
                if not ui.Touch then
                    v97 = true
                    ui.Tween(a96, theme.Tween.Fast, {BackgroundTransparency = 0.955})
                end
            end
        )

        a95.MouseLeave:Connect(
            function()
                --[[
                  line: 424
                  upvalues:
                    v97 (ref,  index: 1)
                    a96 (copy, index: 2)
                    v93 (ref,  index: 3)
                    ui (copy, index: 4)
                    theme (copy, index: 5)
                ]]
                v97 = false
                local backgroundTransparency = v93 ~= a96 and 1 or 0.94
                ui.Tween(a96, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
            end
        )

        if a95:IsA("GuiButton") then
            a95.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 429
                      upvalues:
                        a96 (copy, index: 1)
                        ui (copy, index: 2)
                        theme (copy, index: 3)
                    ]]
                    local v99 = a96
                    ui.Tween(v99, theme.Tween.Fast, {BackgroundTransparency = 0.93})
                end
            )

            a95.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 432
                      upvalues:
                        a96 (copy, index: 1)
                        v97 (ref,  index: 2)
                        ui (copy, index: 3)
                        theme (copy, index: 4)
                    ]]
                    local backgroundTransparency = v97 and 0.955 or 1
                    ui.Tween(a96, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
                end
            )
        end
    end

    local function tick(a102)
        --[[
          name: tick
          line: 438
          upvalues:
            timestamp (ref,  index: 1)
            a24 (copy, index: 2)
        ]]
        if 0.06 < os.clock() - timestamp then
            timestamp = os.clock()
            a24.Sounds.Play("Tick", {volume = 0.2, pitch = (a102 * 0.6) + 0.8})
        end
    end

    local function setSlider(slider, a105)
        --[[
          name: setSlider
          line: 445
          upvalues:
            SettingsStore (copy, index: 1)
            tick (copy, index: 2)
        ]]
        local key = slider.key
        local range = SettingsStore.RANGES[key]

        if slider.round then
            a105 = math.floor(a105 + 0.5)
        elseif slider.step then
            a105 = math.floor((a105 / slider.step) + 0.5) * slider.step
        end

        SettingsStore.Set(key, a105, true)
        tick((SettingsStore.Get(key) - range[1]) / (range[2] - range[1]))
    end

    local function textBlock(parent, a110, a111)
        --[[
          name: textBlock
          line: 458
          upvalues:
            ui (copy, index: 1)
            v43 (ref,  index: 2)
            fonts (copy, index: 3)
            colors (copy, index: 4)
            textColor3 (copy, index: 5)
        ]]
        local parent2 = ui.new("Frame", {Name = "Text", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v43.pad, 0.5, 0), Size = UDim2.new(1, -(((v43.pad * 2) + a111) + 16), 0, v43.label + 4 + v43.desc), Parent = parent})
        local parent3 = ui.new("Frame", {Name = "Line", Size = UDim2.new(1, 0, 0, v43.label), (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
        ui.new("TextLabel", {Name = "Label", LayoutOrder = 1, Text = a110.label, FontFace = fonts.Heavy, TextSize = v43.label, TextColor3 = colors.Text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Left, Parent = parent3})

        if a110.capAction then
            ui.ActionCap(a110.capAction, {LayoutOrder = 2, Height = v43.cap, TextSize = v43.cap - 8, Gamepad = a110.pad, Parent = parent3})
        elseif a110.cap then
            ui.KeyCap(a110.cap, {LayoutOrder = 2, Height = v43.cap, TextSize = v43.cap - 8, Gamepad = a110.pad, Parent = parent3})
        end

        ui.new("TextLabel", {Name = "Desc", Text = a110.desc, FontFace = fonts.SemiBold, TextSize = v43.desc, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(0, v43.label + 4), Size = UDim2.new(1, 0, 0, v43.desc), Parent = parent2})
    end

    local function rowBase(a115: string, parent, layoutOrder, item)
        --[[
          name: rowBase
          line: 503
          upvalues:
            ui (copy, index: 1)
            v43 (ref,  index: 2)
            colors (copy, index: 3)
            selectionImageObject (copy, index: 4)
            v36 (ref,  index: 5)
            addNav (copy, index: 6)
        ]]
        local newUi = ui.new
        local v120 = {Name = item.key or item.label, Size = UDim2.new(1, 0, 0, v43.rowH), LayoutOrder = layoutOrder, Parent = parent}
        local parent2 = newUi(a115, v120)

        if 1 < layoutOrder then
            ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v43.pad, 0), Size = UDim2.new(1, -v43.pad * 2, 0, 1), Parent = parent2})
        end

        local ui2 = ui.new("Frame", {Name = "Highlight", BackgroundColor3 = colors.White, BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, -8, 1, -8), (ui.Corner(9)), Parent = parent2})
        parent2.SelectionImageObject = selectionImageObject
        v36[parent2] = ui2
        addNav({parent2})

        return parent2, ui2
    end

    local function sliderRow(ui3, layoutOrder, item)
        --[[
          name: sliderRow
          line: 535
          upvalues:
            SettingsStore (copy, index: 1)
            v43 (ref,  index: 2)
            rowBase (copy, index: 3)
            textBlock (copy, index: 4)
            ui (copy, index: 5)
            fonts (copy, index: 6)
            colors (copy, index: 7)
            backgroundColor3 (copy, index: 8)
            theme (copy, index: 9)
            v35 (ref,  index: 10)
            hookRowFeedback (copy, index: 11)
            selectedObject (ref,  index: 12)
            v33 (ref,  index: 13)
            v44 (ref,  index: 14)
            ui2 (ref,  index: 15)
        ]]
        local key = item.key
        local range = SettingsStore.RANGES[key]
        local v129 = v43.trackW + 16 + v43.valueW
        local parent, v131 = rowBase("Frame", ui3, layoutOrder, item)
        textBlock(parent, item, v129)
        local parent2 = ui.new("Frame", {Name = "Control", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -v43.pad, 0, 0), Size = UDim2.new(0, v129, 1, 0), Parent = parent})
        local ui4 = ui.new("TextLabel", {Name = "Value", Text = "", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(v43.valueW, v43.value + 4), FontFace = fonts.Heavy, TextSize = v43.value, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent2})
        local ui5 = ui.new("Frame", {Name = "Track", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(v43.trackW, v43.trackH), BackgroundColor3 = backgroundColor3, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
        local ui6 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Accent, (ui.Corner(theme.Radius.Pill)), Parent = ui5})
        local knob = ui.new("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(v43.knob, v43.knob), BackgroundColor3 = colors.Bone, ZIndex = 2, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.AccentDark, 2, 0.1)), Parent = ui5})
        local ui7 = ui.new("TextButton", {Name = "Hit", ZIndex = 5, Selectable = false, Position = UDim2.fromOffset(-14, 0), Size = UDim2.new(1, 14 + v43.pad, 1, 0), Parent = parent2})
        parent.Selectable = true

        pcall(
            function()
                --[[
                  line: 598
                  upvalues:
                    parent (copy, index: 1)
                ]]
                parent.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                parent.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
            end
        )

        v35[parent] = item
        hookRowFeedback(ui7, v131)
        selectedObject = selectedObject or parent

        v33[key] = function(a138, a139)
            --[[
              line: 605
              upvalues:
                range (copy, index: 1)
                ui4 (copy, index: 2)
                item (copy, index: 3)
                ui6 (copy, index: 4)
                knob (copy, index: 5)
                ui (copy, index: 6)
                theme (copy, index: 7)
            ]]
            local clampedValue = math.clamp((a138 - range[1]) / (range[2] - range[1]), 0, 1)
            ui4.Text = item.fmt(a138)

            if item.tint then
                local v141 = item.tint(a138)
                ui4.TextColor3 = v141
                ui6.BackgroundColor3 = v141
            end

            if a139 then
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
                  line: 621
                  upvalues:
                    v44 (ref,  index: 1)
                    item (copy, index: 2)
                    ui5 (copy, index: 3)
                    knob (copy, index: 4)
                    ui2 (ref,  index: 5)
                    ui (copy, index: 6)
                    theme (copy, index: 7)
                ]]
                v44 = {item = item, track = ui5, knob = knob}

                if ui2 then
                    ui2.ScrollingEnabled = false
                end

                ui.Tween(ui.GetScaleObj(knob), theme.Tween.PopSmall, {Scale = 1.2})
            end
        )
    end

    local function sessionSwitch(a143)
        --[[
          name: sessionSwitch
          line: 631
          upvalues:
            a24 (copy, index: 1)
        ]]
        if a143 == "moveDebug" then
            return a24.MoveDebugShown, a24.MoveDebugToggle
        end

        if a143 == "bodySmoothing" then
            return a24.BodySmoothingOn, a24.BodySmoothingToggle
        end

        if a143 == "premiumTest" then
            return a24.PremiumTestOn, a24.PremiumTestToggle
        end

        return nil, nil
    end

    local function switchRow(ui2, layoutOrder, item)
        --[[
          name: switchRow
          line: 642
          upvalues:
            rowBase (copy, index: 1)
            ui (copy, index: 2)
            v43 (ref,  index: 3)
            textBlock (copy, index: 4)
            hookRowFeedback (copy, index: 5)
            selectedObject (ref,  index: 6)
            v33 (ref,  index: 7)
            a24 (copy, index: 8)
            SettingsStore (copy, index: 9)
            v34 (ref,  index: 10)
        ]]
        local key = item.key
        local parent, v150 = rowBase("TextButton", ui2, layoutOrder, item)
        local v151 = ui.Switch({Width = v43.switchW, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v43.pad, 0.5, 0), Parent = parent})
        textBlock(parent, item, v43.switchW)
        hookRowFeedback(parent, v150)
        selectedObject = selectedObject or parent

        v33[key] = function(a152, a153)
            --[[
              line: 655
              upvalues:
                item (copy, index: 1)
                key (copy, index: 2)
                a24 (copy, index: 3)
                v151 (copy, index: 4)
            ]]
            local v154

            if not item.session then
                v151:Set(0.5 <= a152, a153)
                return
            end

            local key2 = key

            if key2 == "moveDebug" then
                v154 = a24.MoveDebugShown
                local _ = a24.MoveDebugToggle
            elseif key2 == "bodySmoothing" then
                v154 = a24.BodySmoothingOn
                local _ = a24.BodySmoothingToggle
            elseif key2 == "premiumTest" then
                v154 = a24.PremiumTestOn
                local _ = a24.PremiumTestToggle
            else
                v154 = nil
            end

            local v159 = v154 ~= nil and v154() == true
            v151:Set(v159, a153)
        end

        local function flip()
            --[[
              name: flip
              line: 663
              upvalues:
                item (copy, index: 1)
                key (copy, index: 2)
                a24 (copy, index: 3)
                v151 (copy, index: 4)
                SettingsStore (copy, index: 5)
            ]]
            if not item.session then
                local pitch
                local v162 = SettingsStore.Get(key) < 0.5
                local set = SettingsStore.Set
                local v164 = v162 and 1 or 0
                set(key, v164, true)
                local play = a24.Sounds.Play
                local v166 = {}

                if v162 then
                    pitch = 1.08
                else
                    pitch = 0.94
                end

                v166.pitch = pitch
                play("Click", v166)

                return
            end

            local v167, v168
            local pitch
            local key2 = key

            if key2 == "moveDebug" then
                v168 = a24.MoveDebugShown
                v167 = a24.MoveDebugToggle
            elseif key2 == "bodySmoothing" then
                v168 = a24.BodySmoothingOn
                v167 = a24.BodySmoothingToggle
            elseif key2 == "premiumTest" then
                v168 = a24.PremiumTestOn
                v167 = a24.PremiumTestToggle
            else
                v167, v168 = nil, nil
            end

            if v167 then
                v167()
            end

            local v171 = false

            if v168 == nil then
                v171 = a24
            else
                v171 = v168() == true
                v171 = a24
            end

            v151:Set(v171, false)
            local play = v171.Sounds.Play
            local v173 = {}

            if v171 then
                pitch = 1.08
            else
                pitch = 0.94
            end

            v173.pitch = pitch
            play("Click", v173)
        end

        v34[key] = flip
        parent.Activated:Connect(flip)
    end

    local function actionRow(ui2, layoutOrder, item)
        --[[
          name: actionRow
          line: 682
          upvalues:
            rowBase (copy, index: 1)
            ui (copy, index: 2)
            v43 (ref,  index: 3)
            fonts (copy, index: 4)
            colors (copy, index: 5)
            textBlock (copy, index: 6)
            hookRowFeedback (copy, index: 7)
            selectedObject (ref,  index: 8)
            a24 (copy, index: 9)
        ]]
        local parent, v179 = rowBase("TextButton", ui2, layoutOrder, item)
        local v180 = item.button and 120 or 90
        local parent2 = ui.new("Frame", {Name = "Edit", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v43.pad, 0.5, 0), Size = UDim2.fromOffset(v180, v43.label + 8), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent})
        ui.new("TextLabel", {Name = "Text", LayoutOrder = 1, Text = item.button or "EDIT", FontFace = fonts.Heavy, TextSize = v43.value, TextColor3 = colors.Accent, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), Parent = parent2})
        ui.Icon("chevRight", v43.value, colors.Accent, {LayoutOrder = 2, Parent = parent2})
        textBlock(parent, item, v180)
        hookRowFeedback(parent, v179)
        selectedObject = selectedObject or parent

        parent.Activated:Connect(
            function()
                --[[
                  line: 708
                  upvalues:
                    a24 (copy, index: 1)
                    item (copy, index: 2)
                ]]
                a24.Sounds.Play("Click")

                if item.run ~= "replayNewPlayer" and item.run ~= "replayFullHub" then
                    if item.run == "showNews" then
                        a24.MenuManager.Open("News")
                        return
                    end

                    if item.run == "showTrailer" then
                        a24.MenuManager.Open("Trailer")
                        return
                    end

                    if a24.OpenTouchEditor then
                        a24.OpenTouchEditor()
                    end

                    return
                end

                if a24.ReplayNewPlayer then
                    task.spawn(a24.ReplayNewPlayer, item.run == "replayFullHub")
                end
            end
        )
    end

    local v182 = {}
    local v183 = nil

    for _, action in Keybinds.ACTIONS do
        if action.group ~= "items" or action.max ~= 1 then
            table.insert(v182, {items = false, label = action.label, ids = {action.id}})
        else
            if not v183 then
                v183 = {label = "ITEMS", items = true, ids = {}}
                table.insert(v182, v183)
            end

            table.insert(v183.ids, action.id)
        end
    end

    local v186 = {}
    local v187 = nil
    local ui4 = nil
    local count2 = 0
    local void = colors.Void
    local ui5 = nil

    local function paintChip(a193)
        --[[
          name: paintChip
          line: 750
          upvalues:
            Keybinds (copy, index: 1)
            colors (copy, index: 2)
            ui5 (ref,  index: 3)
        ]]
        local v194 = Keybinds.Get(a193.id)
        local v195 = v194[a193.slot]
        a193.label.Text = not v195 and "—"
            or (if a193.items then Keybinds.CapFor(v195) or "?" else Keybinds.Display(v195))
        a193.label.TextColor3 = if v195 then colors.Text else colors.TextMuted
        a193.button.BackgroundTransparency = v195 and 0.35 or 0.72

        if ui5 ~= a193.button then
            a193.stroke.Color = colors.Stroke
            a193.stroke.Transparency = v195 and 0.8 or 0.9
        end
    end

    local function paintKeybinds()
        --[[
          name: paintKeybinds
          line: 760
          upvalues:
            v186 (ref,  index: 1)
            paintChip (copy, index: 2)
            v187 (ref,  index: 3)
            Keybinds (copy, index: 4)
        ]]
        for _, v198 in v186 do
            for _, v200 in v198 do
                paintChip(v200)
            end
        end

        if v187 then
            v187:SetEnabled(not Keybinds.AllDefault())
        end
    end

    local function flashChips(a202)
        --[[
          name: flashChips
          line: 770
          upvalues:
            v186 (ref,  index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
            void (copy, index: 4)
            paintChip (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local v203 = v186[a202] or {}

        for _, v205 in v203 do
            v205.button.BackgroundColor3 = colors.AccentDark
            v205.button.BackgroundTransparency = 0.05
            ui.Tween(v205.button, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = void})

            task.delay(
                0.7,
                function()
                    --[[
                      line: 775
                      upvalues:
                        v205 (copy, index: 1)
                        paintChip (copy, index: 2)
                    ]]
                    if v205.button.Parent then
                        paintChip(v205)
                    end
                end
            )

            ui.Pop(v205.button, 0.25, theme.Tween.PopSmall)
        end
    end

    local function notice(text)
        --[[
          name: notice
          line: 783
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
        local v209 = count2
        ui2.Text = text
        ui2.TextTransparency = 0

        task.delay(
            4,
            function()
                --[[
                  line: 792
                  upvalues:
                    v209 (copy, index: 1)
                    count2 (ref,  index: 2)
                    ui2 (copy, index: 3)
                    ui (copy, index: 4)
                    theme (copy, index: 5)
                ]]
                if v209 == count2 and ui2.Parent then
                    ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                end
            end
        )
    end

    local function actionLabel(a211)
        --[[
          name: actionLabel
          line: 798
          upvalues:
            Keybinds (copy, index: 1)
        ]]
        return if const v212 = Keybinds.Action(a211) then v212.label else a211
    end

    local v213 = nil
    local v214 = nil
    local count3 = 0
    local sel = nil
    local v217 = 0

    local function releaseSink()
        --[[
          name: releaseSink
          line: 820
          upvalues:
            v213 (ref, index: 1)
        ]]
        local v219 = v213

        if v219 and v219.box:IsFocused() then
            v219.box:ReleaseFocus()
        end
    end

    local function closeCapture()
        --[[
          name: closeCapture
          line: 826
          upvalues:
            v214 (ref,  index: 1)
            count3 (ref,  index: 2)
            a24 (copy, index: 3)
            v213 (ref,  index: 4)
            v217 (ref,  index: 5)
            sel (ref,  index: 6)
            v31 (copy, index: 7)
            ui (copy, index: 8)
            guiService (copy, index: 9)
        ]]
        local v221 = v214
        v214 = nil
        count3 += 1
        a24.PadCapturing = false

        if v213 then
            v213.layer.Visible = false
        end

        local v222 = v213

        if v222 and v222.box:IsFocused() then
            v222.box:ReleaseFocus()
        end

        if v221 and v221.pad then
            v217 = os.clock() + 0.25
            local sel2 = v221.sel
            sel = sel2

            if sel2 and v31.IsOpen and ui.Gamepad and sel2.Parent and guiService.SelectedObject == nil then
                guiService.SelectedObject = sel2
            end
        end
    end

    local function padIdle()
        --[[
          name: padIdle
          line: 845
          upvalues:
            v213 (ref,  index: 1)
            v214 (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        local v225 = v213
        local pad = v214 ~= nil and v214.pad == true
        v225.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v225.line1.TextColor3 = colors.Text
        v225.line2.Text = "or click here with a mouse button"
        v225.line2.Visible = not pad
        v225.holdHint.Visible = pad
        v225.padStroke.Color = colors.Accent
    end

    local function refuse(text)
        --[[
          name: refuse
          line: 855
          upvalues:
            v213 (ref,  index: 1)
            count3 (ref,  index: 2)
            v214 (ref,  index: 3)
            colors (copy, index: 4)
            ui (copy, index: 5)
            a24 (copy, index: 6)
        ]]
        local v229 = v213
        count3 += 1
        local v230 = count3
        local pad = v214 ~= nil and v214.pad == true
        v229.line1.Text = string.upper(text)
        v229.line1.TextColor3 = colors.Danger
        v229.line2.Text = pad and "Pick another button" or "Pick another key"
        v229.line2.Visible = true
        v229.holdHint.Visible = false
        v229.padStroke.Color = colors.Danger
        ui.Shake(v229.pad, 6)
        a24.Sounds.Play("Error")

        task.delay(
            1.8,
            function()
                --[[
                  line: 868
                  upvalues:
                    v230 (copy, index: 1)
                    count3 (ref,  index: 2)
                    v214 (ref,  index: 3)
                    v213 (ref,  index: 4)
                    colors (copy, index: 5)
                ]]
                if v230 == count3 and v214 then
                    local v232 = v213
                    local pad = v214 ~= nil and v214.pad == true
                    v232.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
                    v232.line1.TextColor3 = colors.Text
                    v232.line2.Text = "or click here with a mouse button"
                    v232.line2.Visible = not pad
                    v232.holdHint.Visible = pad
                    v232.padStroke.Color = colors.Accent
                end
            end
        )
    end

    local function commit(name: string)
        --[[
          name: commit
          line: 874
          upvalues:
            v214 (ref,  index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            a24 (copy, index: 4)
            SettingsStore (copy, index: 5)
            flashChips (copy, index: 6)
            ui4 (ref,  index: 7)
            count2 (ref,  index: 8)
            ui (copy, index: 9)
            theme (copy, index: 10)
        ]]
        local v236 = v214
        if not v236 then
            return
        end

        closeCapture()
        local v237, v238, v239 = Keybinds.Assign(v236.id, v236.slot, name)

        if #v237 == 0 then
            a24.Sounds.Play("Click")
            return
        end

        SettingsStore.SaveKeybinds(v237)
        a24.Sounds.Play("Select")
        flashChips(v236.id)

        if v238 then
            flashChips(v238)
            local v240 = v239 or {}

            if #v240 == 0 then
                local stringFormat = string.format
                local v243 = if const v242 = Keybinds.Action(v238) then v242.label else v238
                local text = stringFormat("%s IS NOW UNBOUND", v243)
                local ui2 = ui4
                if not ui2 then
                    return
                end

                count2 += 1
                local v246 = count2
                ui2.Text = text
                ui2.TextTransparency = 0

                task.delay(
                    4,
                    function()
                        --[[
                          line: 792
                          upvalues:
                            v246 (copy, index: 1)
                            count2 (ref,  index: 2)
                            ui2 (copy, index: 3)
                            ui (copy, index: 4)
                            theme (copy, index: 5)
                        ]]
                        if v246 == count2 and ui2.Parent then
                            ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                        end
                    end
                )

                return
            end

            local stringFormat = string.format
            local v249 = if const v248 = Keybinds.Action(v238) then v248.label else v238
            local text = stringFormat("SWAPPED · %s NOW USES %s", v249, Keybinds.Display(v240[1]))
            local ui3 = ui4
            if not ui3 then
                return
            end

            count2 += 1
            local v252 = count2
            ui3.Text = text
            ui3.TextTransparency = 0

            task.delay(
                4,
                function()
                    --[[
                      line: 792
                      upvalues:
                        v252 (copy, index: 1)
                        count2 (ref,  index: 2)
                        ui3 (copy, index: 3)
                        ui (copy, index: 4)
                        theme (copy, index: 5)
                    ]]
                    if v252 == count2 and ui3.Parent then
                        ui.Tween(ui3, theme.Tween.Smooth, {TextTransparency = 1})
                    end
                end
            )
        end
    end

    local function buildCapture()
        --[[
          name: buildCapture
          line: 898
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
            v31 (copy, index: 4)
            closeCapture (copy, index: 5)
            fonts (copy, index: 6)
            v214 (ref,  index: 7)
            Keybinds (copy, index: 8)
            SettingsStore (copy, index: 9)
            flashChips (copy, index: 10)
        ]]
        local newUi = ui.new
        local v255 = {Name = "KeyCapture", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 50, [1] = (ui.Corner((theme.Radius.Window
            or UDim.new(0, 18)))), Parent = v31.Holder}
        local ui2 = newUi("TextButton", v255)
        ui2.Activated:Connect(closeCapture)
        local v257 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(480, 330), Radius = UDim.new(0, 16), Parent = ui2})
        ui.new("TextButton", {Name = "Sink", BackgroundTransparency = 1, Text = "", Selectable = false, ZIndex = 51, Size = UDim2.fromScale(1, 1), Parent = v257})
        local eyebrow = ui.new("TextLabel", {Name = "Eyebrow", Text = "REBIND", TextSize = 15, ZIndex = 52, Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = v257})
        local title = ui.DisplayText({Name = "Title", Text = "", TextSize = 34, ZIndex = 52, Position = UDim2.fromOffset(0, 42), Size = UDim2.new(1, 0, 0, 38), TextColor3 = colors.Text, Parent = v257})
        local now = ui.new("TextLabel", {Name = "Now", Text = "", TextSize = 16, RichText = true, ZIndex = 52, Position = UDim2.fromOffset(0, 82), Size = UDim2.new(1, 0, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = v257})
        local ui3 = ui.new("Frame", {Name = "NowPad", Position = UDim2.fromOffset(0, 80), Size = UDim2.new(1, 0, 0, 24), Visible = false, (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v257})
        ui.new("TextLabel", {Name = "Label", Text = "NOW", TextSize = 16, LayoutOrder = 1, ZIndex = 52, FontFace = fonts.Bold, TextColor3 = colors.TextDim, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), Parent = ui3})
        local nowCap = ui.PadCap(Enum.KeyCode.ButtonA, {Height = 24, LayoutOrder = 2, ZIndex = 52, Parent = ui3})
        local ui4 = ui.new("Frame", {Name = "Pad", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 114), Size = UDim2.new(1, -56, 0, 112), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.4, ZIndex = 52, (ui.Corner(14)), Parent = v257})
        local padStroke = ui.Stroke(colors.Accent, 2, 0.1)
        padStroke.Parent = ui4
        local v265 = ui.DisplayText({Name = "Line1", Text = "PRESS A KEY", TextSize = 28, TextScaled = true, ZIndex = 53, Position = UDim2.fromOffset(12, 26), Size = UDim2.new(1, -24, 0, 32), TextColor3 = colors.Text, Parent = ui4})
        ui.new("UITextSizeConstraint", {MaxTextSize = 28, MinTextSize = 12, Parent = v265})
        local line2 = ui.new("TextLabel", {Name = "Line2", Text = "", TextSize = 17, ZIndex = 53, Position = UDim2.fromOffset(12, 64), Size = UDim2.new(1, -24, 0, 20), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "HoldHint", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 62), Size = UDim2.new(1, -24, 0, 26), Visible = false, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui4})

        local function hintText(text: string, layoutOrder: number)
            --[[
              name: hintText
              line: 1024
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
                Parent = v257,
                OnClick = (function()
                    --[[
                      name: OnClick
                      line: 1071
                      upvalues:
                        v214 (ref,  index: 1)
                        closeCapture (copy, index: 2)
                        Keybinds (copy, index: 3)
                        SettingsStore (copy, index: 4)
                        flashChips (copy, index: 5)
                    ]]
                    local v275 = v214
                    if not v275 then
                        return
                    end

                    closeCapture()
                    local v276 = Keybinds.Get(v275.id)

                    if v276[v275.slot] then
                        Keybinds.Clear(v275.id, v275.slot)
                        SettingsStore.SaveKeybinds({v275.id})
                        flashChips(v275.id)
                    end
                end)
            }
        )

        local cancel = ui.Button({Name = "Cancel", Text = "CANCEL", TextSize = 20, Style = "Dark", ZIndex = 53, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -28, 1, -24), Size = UDim2.fromOffset(200, 54), Parent = v257, OnClick = closeCapture})
        local box = ui.new("TextBox", {Name = "KeySink", BackgroundTransparency = 1, TextTransparency = 1, Text = "", ClearTextOnFocus = true, Selectable = false, ZIndex = 50, Size = UDim2.fromOffset(1, 1), Parent = ui2})
        box.FocusLost:Connect(
            function()
                --[[
                  line: 1109
                  upvalues:
                    v214 (ref,  index: 1)
                    ui2 (copy, index: 2)
                    box (copy, index: 3)
                ]]
                task.defer(
                    function()
                        --[[
                          line: 1110
                          upvalues:
                            v214 (ref,  index: 1)
                            ui2 (copy, index: 2)
                            box (copy, index: 3)
                        ]]
                        if v214 and not v214.pad and ui2.Visible and not box:IsFocused() then
                            box:CaptureFocus()
                        end
                    end
                )
            end
        )

        box:GetPropertyChangedSignal("Text"):Connect(
            function()
                --[[
                  line: 1116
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
                  line: 1121
                  upvalues:
                    ui2 (copy, index: 1)
                    v214 (ref,  index: 2)
                    padStroke (copy, index: 3)
                ]]
                if ui2.Visible and v214 then
                    padStroke.Transparency = (((math.sin(os.clock() * 5) * 0.5) + 0.5) * 0.35) + 0.15
                end
            end
        )

        return {layer = ui2, card = v257, eyebrow = eyebrow, title = title, now = now, pad = ui4, padStroke = padStroke, line1 = v265, line2 = line2, clear = clear, cancel = cancel, box = box, nowPad = ui3, nowCap = nowCap, holdHint = ui5, holdCap = holdCap, hold = ui6, holdFill = holdFill}
    end

    local function openCapture(id, a281)
        --[[
          name: openCapture
          line: 1132
          upvalues:
            v213 (ref,  index: 1)
            buildCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            v214 (ref,  index: 4)
            count3 (ref,  index: 5)
            a24 (copy, index: 6)
            colors (copy, index: 7)
            ui (copy, index: 8)
        ]]
        local text
        v213 = v213 or buildCapture()
        local v283 = v213
        local v284 = Keybinds.Get(id)
        local slot = math.clamp(a281, 1, #v284 + 1)
        v214 = {id = id, slot = slot, at = os.clock()}
        count3 += 1
        local v286 = Keybinds.Action(id)
        local eyebrow = v283.eyebrow

        if not (1 < slot) then
            text = "REBIND"
        else
            text = "SECOND KEY FOR"
        end

        eyebrow.Text = text
        v283.title.Text = if v286 then v286.label else id
        local v288 = v284[slot]
        local rich = a24.Loc.Rich
        local now = v283.now
        local v291 = not v288 and "NOT BOUND"
            or string.format("NOW  <font color=\"#FFFFFF\">%s</font>", Keybinds.Display(v288))
        rich(now, v291)
        v283.now.Visible = true
        v283.nowPad.Visible = false
        v283.hold.Visible = false
        v283.cancel.Instance.Visible = true
        v283.card.Size = UDim2.fromOffset(480, 330)
        local v292 = v213
        local pad = v214 ~= nil and v214.pad == true
        v292.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v292.line1.TextColor3 = colors.Text
        v292.line2.Text = "or click here with a mouse button"
        v292.line2.Visible = not pad
        v292.holdHint.Visible = pad
        v292.padStroke.Color = colors.Accent
        local visible = v288 ~= nil
        v283.clear.Instance.Visible = visible
        v283.cancel.Instance.AnchorPoint = if visible then Vector2.new(1, 1) else Vector2.new(0.5, 1)
        v283.cancel.Instance.Position = if visible then UDim2.new(1, -28, 1, -24) else UDim2.new(0.5, 0, 1, -24)
        v283.layer.Visible = true
        ui.Enter(v283.card, Vector2.new(0, 14), 0, UDim2.fromScale(0.5, 0.5))
        a24.Sounds.Play("Click")

        task.defer(
            function()
                --[[
                  line: 1159
                  upvalues:
                    v214 (ref,  index: 1)
                    v283 (copy, index: 2)
                ]]
                if v214 and not v283.box:IsFocused() then
                    v283.box:CaptureFocus()
                end
            end
        )
    end

    local function inside(a296, vector2: Vector2)
        --[[
          name: inside
          line: 1165
        ]]
        if not a296.Visible then
            return false
        end

        local absolutePosition = a296.AbsolutePosition
        local absoluteSize = a296.AbsoluteSize
        local v300 = false
        local x = vector2.X

        if absolutePosition.X <= x then
            v300 = false
            local y = vector2.Y

            if absolutePosition.Y <= y then
                return vector2.X <= absolutePosition.X + absoluteSize.X
                    and vector2.Y <= absolutePosition.Y + absoluteSize.Y
            end
        end

        return v300
    end

    userInputService.InputBegan:Connect(
        function(input: InputObject)
            --[[
              line: 1172
              upvalues:
                v213 (ref,  index: 1)
                v214 (ref,  index: 2)
                Keybinds (copy, index: 3)
                commit (copy, index: 4)
                refuse (copy, index: 5)
                closeCapture (copy, index: 6)
                inside (copy, index: 7)
            ]]
            local v304 = v213

            if not v214 or not v304 or v214.pad then
                return
            end

            local userInputType = input.UserInputType

            if userInputType == Enum.UserInputType.Keyboard then
                if input.KeyCode == Enum.KeyCode.Unknown then
                    return
                end

                local name = input.KeyCode.Name
                local v307, v308 = Keybinds.Bindable(name)
                if v307 then
                    commit(name)
                    return
                end

                refuse((v308 or "That key can't be used"))

                return
            end

            if userInputType == Enum.UserInputType.MouseButton1
                or userInputType == Enum.UserInputType.MouseButton2
                or userInputType == Enum.UserInputType.MouseButton3
            then
                local vector2 = Vector2.new(input.Position.X, input.Position.Y)

                if inside(v304.pad, vector2) then
                    commit(userInputType.Name)
                    return
                end

                if inside(v304.card, vector2) then
                    return
                end

                if userInputType ~= Enum.UserInputType.MouseButton1 then
                    closeCapture()
                end
            end
        end
    )

    local function keyChip(parent, id, slot: number, a314, items: boolean, layoutOrder)
        --[[
          name: keyChip
          line: 1202
          upvalues:
            ui (copy, index: 1)
            v43 (ref,  index: 2)
            void (copy, index: 3)
            colors (copy, index: 4)
            fonts (copy, index: 5)
            ui5 (ref,  index: 6)
            theme (copy, index: 7)
            Keybinds (copy, index: 8)
            openCapture (copy, index: 9)
            v186 (ref,  index: 10)
            paintChip (copy, index: 11)
        ]]
        local ui2 = ui.new("TextButton", {Name = id .. "_" .. slot, Size = UDim2.fromOffset(a314, v43.chipH), BackgroundColor3 = void, BackgroundTransparency = 0.35, AutoButtonColor = false, Text = "", Selectable = false, LayoutOrder = layoutOrder, (ui.Corner(8)), Parent = parent})
        local stroke = ui.Stroke(colors.Stroke, 1, 0.8)
        stroke.Parent = ui2
        local ui3 = ui.new("TextLabel", {Name = "Key", AutoLocalize = false, Text = "", TextScaled = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 0, v43.chipText + 2), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = ui2})
        ui.new("UITextSizeConstraint", {MinTextSize = 9, MaxTextSize = v43.chipText, Parent = ui3})
        local v320 = {button = ui2, label = ui3, stroke = stroke, id = id, slot = slot, items = items}

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 1231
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
                  line: 1235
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
                local v324 = {Color = colors.Stroke}

                if Keybinds.Get(id)[slot] then
                    transparency = 0.8
                else
                    transparency = 0.9
                end

                v324.Transparency = transparency
                tween(stroke, fast, v324)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 1241
                  upvalues:
                    openCapture (copy, index: 1)
                    id (copy, index: 2)
                    slot (copy, index: 3)
                ]]
                openCapture(id, slot)
            end
        )
        local v325 = v186
        local v326 = v186[id] or {}
        v325[id] = v326
        table.insert(v186[id], v320)
        paintChip(v320)

        return v320
    end

    local function keybindSection(parent, layoutOrder: number)
        --[[
          name: keybindSection
          line: 1250
          upvalues:
            v186 (ref,  index: 1)
            v43 (ref,  index: 2)
            v182 (copy, index: 3)
            ui (copy, index: 4)
            v187 (ref,  index: 5)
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
        v186 = {}
        local kbHeader = v43.kbHeader
        local v333 = #v182 * v43.kbRowH
        local parent2 = ui.new("Frame", {Name = "KEYBINDS", Size = UDim2.new(1, 0, 0, (kbHeader + v43.titleGap) + v333), LayoutOrder = layoutOrder, Parent = parent})
        local v335 = v43.title + 8
        ui.SectionTitle("CONTROLS", {Position = UDim2.fromOffset(0, kbHeader - v335), Size = UDim2.new(1, 0, 0, v335), TextSize = v43.title, Parent = parent2})
        local button = ui.Button
        local v337 = {Name = "ResetKeys", Text = "RESET TO DEFAULTS", Style = "Dark", Radius = 9}

        if ui.Compact then
            textSize = 16
        else
            textSize = 14
        end

        v337.TextSize = textSize
        v337.AnchorPoint = Vector2.new(1, 1)
        v337.Position = UDim2.new(1, 0, 0, kbHeader)
        local udim2FromOffset = UDim2.fromOffset
        local v339 = ui.Compact and 214 or 186
        v337.Size = udim2FromOffset(v339, kbHeader - 2)
        v337.Parent = parent2

        function v337.OnClick()
            --[[
              name: OnClick
              line: 1277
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
            local v340 = Keybinds.ResetAll()

            if 0 < #v340 then
                SettingsStore.SaveKeybinds(v340)

                for _, v342 in v340 do
                    flashChips(v342)
                end

                local ui2 = ui4
                if not ui2 then
                    return
                end

                count2 += 1
                local v344 = count2
                ui2.Text = "EVERY KEY IS BACK TO ITS DEFAULT"
                ui2.TextTransparency = 0

                task.delay(
                    4,
                    function()
                        --[[
                          line: 792
                          upvalues:
                            v344 (copy, index: 1)
                            count2 (ref,  index: 2)
                            ui2 (copy, index: 3)
                            ui (copy, index: 4)
                            theme (copy, index: 5)
                        ]]
                        if v344 == count2 and ui2.Parent then
                            ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                        end
                    end
                )
            end
        end

        v187 = button(v337)
        local newUi = ui.new
        local v346 = "TextLabel"
        local v347 = {Name = "Notice", Text = "", TextTransparency = 1, AnchorPoint = Vector2.new(1, 1)}
        local newUDim2 = UDim2.new
        local v349 = ui.Compact and 214 or 186
        v347.Position = newUDim2(1, -(v349 + 12), 0, kbHeader - 4)
        newUDim2 = UDim2.new
        local v350 = ui.Compact and 214 or 186
        v347.Size = newUDim2(1, -((v350 + 12) + 150), 0, v335)
        v347.FontFace = fonts.Heavy

        if ui.Compact then
            colors2 = 15
            colors2 = colors
        else
            colors2 = 13
            colors2 = colors
        end

        v347.TextSize = colors2
        v347.TextColor3 = colors2.Warning
        v347.TextXAlignment = Enum.TextXAlignment.Right
        v347.TextTruncate = Enum.TextTruncate.AtEnd
        v347.Parent = parent2
        ui4 = newUi(v346, v347)
        local parent3 = ui.new("Frame", {Name = "Card", Position = UDim2.fromOffset(0, kbHeader + v43.titleGap), Size = UDim2.new(1, 0, 0, v333), BackgroundColor3 = colors2.PanelHi, BackgroundTransparency = 0.3, ui.Corner(12), ui.Stroke(colors2.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0)), Parent = parent2})
        local v352 = v43.chipW * 2 + v43.chipGap

        for layoutOrder2, v354 in v182 do
            local parent4 = ui.new("Frame", {Name = v354.ids[1], Size = UDim2.new(1, 0, 0, v43.kbRowH), LayoutOrder = layoutOrder2, Parent = parent3})

            if 1 < layoutOrder2 then
                ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v43.pad, 0), Size = UDim2.new(1, -v43.pad * 2, 0, 1), Parent = parent4})
            end

            ui.new("TextLabel", {Name = "Label", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v43.pad, 0.5, 0), Size = UDim2.new(1, -(((v43.pad * 2) + v352) + 12), 0, v43.label + 4), Text = v354.label, FontFace = fonts.Heavy, TextSize = v43.label, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent4})
            local newUi2 = ui.new
            local v357 = {Name = "Keys", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v43.pad, 0.5, 0), Size = UDim2.fromOffset(v352, v43.chipH)}
            local list = ui.List
            local horizontal = Enum.FillDirection.Horizontal
            local v360 = if v354.items then v43.itemGap else v43.chipGap
            v357[1] = (list(horizontal, v360, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center))
            v357.Parent = parent4
            local ui2 = newUi2("Frame", v357)

            if v354.items then
                local idsLength = #v354.ids
                local flooredValue = math.floor((v352 - ((idsLength - 1) * v43.itemGap)) / idsLength)

                for layoutOrder3, id in v354.ids do
                    keyChip(ui2, id, 1, flooredValue, true, layoutOrder3)
                end
            else
                local v366 = Keybinds.Action(v354.ids[1])

                for index = 1, v366.max do
                    keyChip(ui2, v366.id, index, v43.chipW, false, index)
                end
            end
        end

        paintKeybinds()

        return parent2
    end

    Keybinds.Changed:Connect(paintKeybinds)
    local v368 = {}
    local v369 = {}
    local v370 = nil
    local ui6 = nil
    local ui7 = nil
    local v373 = nil
    local count4 = 0
    local selectionImageObject2 = ui.new("Frame", {Name = "ChipSelection", Position = UDim2.fromOffset(-4, -4), Size = UDim2.new(1, 8, 1, 8), BackgroundTransparency = 1, ui.Corner(12), ui.Stroke(colors.Accent, 2, 0)})

    local function padCode(key)
        --[[
          name: padCode
          line: 1391
        ]]
        if not key then
            return nil
        end

        local success, result = pcall(
            function()
                --[[
                  line: 1395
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

    local function padLabel(a381)
        --[[
          name: padLabel
          line: 1400
          upvalues:
            Keybinds (copy, index: 1)
        ]]
        return if const v382 = Keybinds.PadAction(a381) then v382.label else a381
    end

    local function paintPadChip(a384)
        --[[
          name: paintPadChip
          line: 1404
          upvalues:
            Keybinds (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local result
        local v386 = Keybinds.PadGet(a384.id)
        local v387 = v386[a384.slot]
        local setCapPad = ui.SetCapPad
        local cap = a384.cap

        if v387 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1395
                      upvalues:
                        v387 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v387]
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
        a384.dash.Visible = v387 == nil
        a384.button.BackgroundTransparency = v387 and 0.35 or 0.72
        a384.stroke.Transparency = v387 and 0.8 or 0.9
    end

    local function firstPadChip()
        --[[
          name: firstPadChip
          line: 1411
          upvalues:
            Keybinds (copy, index: 1)
            v368 (ref,  index: 2)
        ]]
        local padAction = Keybinds.PAD_ACTIONS[1]
        local v394 = padAction and v368[padAction.id]

        if v394 and 0 < #v394 then
            return v394[#v394].button
        end

        return nil
    end

    local function paintPadBinds()
        --[[
          name: paintPadBinds
          line: 1416
          upvalues:
            v368 (ref,  index: 1)
            Keybinds (copy, index: 2)
            ui (copy, index: 3)
            v370 (ref,  index: 4)
            guiService (copy, index: 5)
            selectedObject (ref,  index: 6)
        ]]
        for _, v397 in v368 do
            for _, v399 in v397 do
                local result
                local v401 = Keybinds.PadGet(v399.id)
                local v402 = v401[v399.slot]
                local setCapPad = ui.SetCapPad
                local cap = v399.cap

                if v402 then
                    local success, result2 = pcall(
                        function()
                            --[[
                              line: 1395
                              upvalues:
                                v402 (copy, index: 1)
                            ]]
                            return Enum.KeyCode[v402]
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
                v399.dash.Visible = v402 == nil
                v399.button.BackgroundTransparency = v402 and 0.35 or 0.72
                v399.stroke.Transparency = v402 and 0.8 or 0.9
            end
        end

        if v370 then
            local enabled = not Keybinds.PadAllDefault()
            v370:SetEnabled(enabled)
            v370.Instance.Selectable = enabled

            if not enabled and guiService.SelectedObject == v370.Instance then
                local padAction = Keybinds.PAD_ACTIONS[1]
                local v409 = padAction and v368[padAction.id]
                local v410 = if v409 and 0 < #v409 then v409[#v409].button else nil
                guiService.SelectedObject = v410 or selectedObject
            end
        end
    end

    local function flashPadChips(a412)
        --[[
          name: flashPadChips
          line: 1432
          upvalues:
            v368 (ref,  index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
            void (copy, index: 4)
            Keybinds (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local v413 = v368[a412] or {}

        for _, v415 in v413 do
            v415.button.BackgroundColor3 = colors.AccentDark
            v415.button.BackgroundTransparency = 0.05
            ui.Tween(v415.button, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = void})

            task.delay(
                0.7,
                function()
                    --[[
                      line: 1437
                      upvalues:
                        v415 (copy, index: 1)
                        Keybinds (copy, index: 2)
                        ui (copy, index: 3)
                    ]]
                    if v415.button.Parent then
                        local result
                        local v417 = v415
                        local v418 = Keybinds.PadGet(v417.id)
                        local v419 = v418[v417.slot]
                        local setCapPad = ui.SetCapPad
                        local cap = v417.cap

                        if v419 then
                            local success, result2 = pcall(
                                function()
                                    --[[
                                      line: 1395
                                      upvalues:
                                        v419 (copy, index: 1)
                                    ]]
                                    return Enum.KeyCode[v419]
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
                        v417.dash.Visible = v419 == nil
                        v417.button.BackgroundTransparency = v419 and 0.35 or 0.72
                        v417.stroke.Transparency = v419 and 0.8 or 0.9
                    end
                end
            )

            ui.Pop(v415.button, 0.25, theme.Tween.PopSmall)
        end
    end

    local function padNote(text, a426)
        --[[
          name: padNote
          line: 1446
          upvalues:
            ui6 (ref,  index: 1)
            ui7 (ref,  index: 2)
            v373 (ref,  index: 3)
            count4 (ref,  index: 4)
            ui (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local ui2 = ui6
        local ui3 = ui7
        local v429 = v373

        if not ui2 or not ui3 or not v429 then
            return
        end

        count4 += 1
        local v430 = count4
        ui3.Text = text
        ui3.TextTransparency = 0
        ui.SetCapFade(v429, 0)
        ui.SetCapPad(v429, a426)
        ui2.Visible = true
        ui2.BackgroundTransparency = 0.1
        ui.Pop(ui2, 0.85, theme.Tween.PopSmall)

        task.delay(
            4,
            function()
                --[[
                  line: 1460
                  upvalues:
                    v430 (copy, index: 1)
                    count4 (ref,  index: 2)
                    ui2 (copy, index: 3)
                    ui (copy, index: 4)
                    ui3 (copy, index: 5)
                    theme (copy, index: 6)
                    v429 (copy, index: 7)
                ]]
                if v430 == count4 and ui2.Parent then
                    ui.Tween(ui3, theme.Tween.Smooth, {TextTransparency = 1})
                    ui.Tween(ui2, theme.Tween.Smooth, {BackgroundTransparency = 1})
                    ui.SetCapFade(v429, 0.6)

                    task.delay(
                        0.35,
                        function()
                            --[[
                              line: 1465
                              upvalues:
                                v430 (copy, index: 1)
                                count4 (ref,  index: 2)
                                ui2 (copy, index: 3)
                            ]]
                            if v430 == count4 and ui2.Parent then
                                ui2.Visible = false
                            end
                        end
                    )
                end
            end
        )
    end

    local function noteMoves(a432)
        --[[
          name: noteMoves
          line: 1475
          upvalues:
            Keybinds (copy, index: 1)
            padNote (copy, index: 2)
        ]]
        if #a432 == 0 then
            return
        end

        local v433 = a432[1].now[1]
        local parts = {}
        local id = a432[1].id
        local v436 = Keybinds.PadAction(id)
        parts[1] = if v436 then v436.label else id
        local count = 0

        for index = 2, #a432 do
            if a432[index].now[1] == v433 then
                local v439 = a432[index].id

                if const v440 = Keybinds.PadAction(v439) then
                    v439 = v440.label
                end

                table.insert(parts, v439)
            else
                count += 1
            end
        end

        local text = table.concat(parts, " AND ")
        local v442 = not (0 < count) and "" or string.format(" (+%d)", count)
        local v443 = text .. v442
        local v444 = 1 < #parts

        if v433 == nil then
            local stringFormat = string.format
            local v446 = v444 and "ARE" or "IS"
            padNote(stringFormat("%s %s NOW UNBOUND", v443, v446), nil)

            return
        end

        local result
        local stringFormat = string.format
        local v449 = v444 and "USE" or "USES"
        local formattedText = stringFormat("SWAPPED · %s NOW %s", v443, v449)

        if v433 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1395
                      upvalues:
                        v433 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v433]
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

    local function openPadCapture(id, a455, a456)
        --[[
          name: openPadCapture
          line: 1499
          upvalues:
            Keybinds (copy, index: 1)
            v213 (ref,  index: 2)
            buildCapture (copy, index: 3)
            v214 (ref,  index: 4)
            guiService (copy, index: 5)
            count3 (ref,  index: 6)
            a24 (copy, index: 7)
            ui (copy, index: 8)
            colors (copy, index: 9)
            sel (ref,  index: 10)
        ]]
        local result
        local v458 = Keybinds.PadAction(id)
        if not v458 then
            return
        end

        v213 = v213 or buildCapture()
        local v459 = v213
        local v460 = Keybinds.PadGet(id)
        local slot = math.clamp(a455, 1, (math.min(v458.max, #v460 + 1)))
        v214 = {pad = true, id = id, slot = slot, sel = a456 or guiService.SelectedObject, at = os.clock()}
        count3 += 1
        a24.PadCapturing = true
        v459.eyebrow.Text = not (1 < slot) and "REBIND" or "SECOND BUTTON FOR"
        v459.title.Text = v458.label
        local v462 = v460[slot]
        a24.Loc.Rich(v459.now, "NOT BOUND")
        v459.now.Visible = v462 == nil
        v459.nowPad.Visible = v462 ~= nil
        local setCapPad = ui.SetCapPad
        local nowCap = v459.nowCap

        if v462 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1395
                      upvalues:
                        v462 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v462]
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
        ui.SetCapPad(v459.holdCap, Enum.KeyCode.ButtonB)
        v459.hold.Visible = false
        v459.holdFill.Size = UDim2.fromScale(0, 1)
        v459.clear.Instance.Visible = false
        v459.cancel.Instance.Visible = false
        v459.card.Size = UDim2.fromOffset(480, 262)
        local v467 = v213
        local pad = v214 ~= nil and v214.pad == true
        v467.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v467.line1.TextColor3 = colors.Text
        v467.line2.Text = "or click here with a mouse button"
        v467.line2.Visible = not pad
        v467.holdHint.Visible = pad
        v467.padStroke.Color = colors.Accent
        v459.layer.Visible = true
        ui.Enter(v459.card, Vector2.new(0, 14), 0, UDim2.fromScale(0.5, 0.5))
        a24.Sounds.Play("Click")
        sel = nil
        guiService.SelectedObject = nil
    end

    local function padCommit(name)
        --[[
          name: padCommit
          line: 1535
          upvalues:
            v214 (ref,  index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            a24 (copy, index: 4)
            SettingsStore (copy, index: 5)
            flashPadChips (copy, index: 6)
            noteMoves (copy, index: 7)
        ]]
        local v471 = v214

        if not v471 or not v471.pad then
            return
        end

        closeCapture()
        local v472, v473 = Keybinds.PadAssign(v471.id, v471.slot, name)

        if #v472 == 0 then
            a24.Sounds.Play("Click")
            return
        end

        SettingsStore.SavePadBinds(v472)
        a24.Sounds.Play("Select")

        for _, v475 in v472 do
            flashPadChips(v475)
        end

        noteMoves(v473)
    end

    local function padUnbind(a477)
        --[[
          name: padUnbind
          line: 1554
          upvalues:
            Keybinds (copy, index: 1)
            SettingsStore (copy, index: 2)
            a24 (copy, index: 3)
            flashPadChips (copy, index: 4)
            padNote (copy, index: 5)
        ]]
        local v478 = Keybinds.PadGet(a477.id)

        if not v478[a477.slot] then
            return
        end

        Keybinds.PadClear(a477.id, a477.slot)
        SettingsStore.SavePadBinds({a477.id})
        a24.Sounds.Play("Click", {pitch = 0.9})
        flashPadChips(a477.id)
        local v479 = Keybinds.PadGet(a477.id)

        if #v479 == 0 then
            local stringFormat = string.format
            local id = a477.id
            local v483 = if const v482 = Keybinds.PadAction(id) then v482.label else id
            padNote(stringFormat("%s IS NOW UNBOUND", v483), nil)

            return
        end

        local result
        local v485 = string.format
        local id = a477.id
        local v488 = if const v487 = Keybinds.PadAction(id) then v487.label else id
        v485 = v485("%s NOW USES", v488)

        if const v489 = v479[1] then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1395
                      upvalues:
                        v489 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v489]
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

        padNote(v485, result)
    end

    Keybinds.OnInput(
        "Began",
        function(a492)
            --[[
              line: 1572
              upvalues:
                v214 (ref,  index: 1)
                v31 (copy, index: 2)
                ui (copy, index: 3)
                guiService (copy, index: 4)
                v369 (ref,  index: 5)
                padUnbind (copy, index: 6)
                closeCapture (copy, index: 7)
                v213 (ref,  index: 8)
                a24 (copy, index: 9)
                Keybinds (copy, index: 10)
                refuse (copy, index: 11)
                colors (copy, index: 12)
            ]]
            local userInputType = a492.UserInputType
            local keyCode = a492.KeyCode
            local v495 = string.sub(userInputType.Name, 1, 7) == "Gamepad"
            local v496 = v214
            if not v496 then
                if v495 and keyCode == Enum.KeyCode.ButtonX and v31.IsOpen and ui.Gamepad then
                    local selectedObject = guiService.SelectedObject

                    if const v498 = selectedObject and v369[selectedObject] then
                        padUnbind(v498)
                    end
                end

                return
            end

            if v496.pad and v31.IsOpen then
                if userInputType ~= Enum.UserInputType.Keyboard then
                    if v495
                        and keyCode ~= Enum.KeyCode.Unknown
                        and string.sub(keyCode.Name, 1, 10) ~= "Thumbstick"
                        and not (os.clock() - v496.at < 0.15)
                        and not v496.down
                    then
                        local name = keyCode.Name
                        local v500 = v213

                        if name == "ButtonB" then
                            v496.down, v496.bAt = name, os.clock()
                            v500.hold.Visible = true

                            task.spawn(
                                function()
                                    --[[
                                      line: 1609
                                      upvalues:
                                        v214 (ref,  index: 1)
                                        v496 (copy, index: 2)
                                        v500 (copy, index: 3)
                                        a24 (copy, index: 4)
                                        closeCapture (copy, index: 5)
                                    ]]
                                    while v214 == v496 and v496.bAt do
                                        local v501 = (os.clock() - v496.bAt) / 0.6
                                        v500.holdFill.Size = UDim2.fromScale(math.clamp(v501, 0, 1), 1)

                                        if 1 <= v501 then
                                            a24.Sounds.Play("Close")
                                            closeCapture()

                                            return
                                        end

                                        task.wait()
                                    end
                                end
                            )

                            return
                        end

                        local v502, v503 = Keybinds.PadBindable(name)

                        if v502 then
                            v496.down = name
                            v500.padStroke.Color = colors.Text
                        else
                            refuse((v503 or "That button can't be used"))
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
        function(a504)
            --[[
              line: 1631
              upvalues:
                v214 (ref,  index: 1)
                padCommit (copy, index: 2)
            ]]
            local v505 = v214
            local name = a504.KeyCode.Name

            if not v505 or not v505.pad or v505.down ~= name then
                return
            end

            if name == "ButtonB" then
                local timestamp = os.clock()
                local v508 = v505.bAt or os.clock()
                local v509 = timestamp - v508
                v505.bAt = nil

                if 0.6 <= v509 then
                    return
                end
            end

            padCommit(name)
        end
    )

    local function padChip(parent, id, slot: number, layoutOrder: number)
        --[[
          name: padChip
          line: 1647
          upvalues:
            ui (copy, index: 1)
            v43 (ref,  index: 2)
            void (copy, index: 3)
            selectionImageObject2 (copy, index: 4)
            colors (copy, index: 5)
            fonts (copy, index: 6)
            theme (copy, index: 7)
            Keybinds (copy, index: 8)
            v214 (ref,  index: 9)
            v217 (ref,  index: 10)
            openPadCapture (copy, index: 11)
            v368 (ref,  index: 12)
            v369 (ref,  index: 13)
        ]]
        local result
        local ui2 = ui.new("TextButton", {Name = id .. "_" .. slot, Size = UDim2.fromOffset(v43.chipW, v43.chipH), BackgroundColor3 = void, BackgroundTransparency = 0.35, AutoButtonColor = false, Text = "", Selectable = true, SelectionImageObject = selectionImageObject2, LayoutOrder = layoutOrder, (ui.Corner(8)), Parent = parent})
        local stroke = ui.Stroke(colors.Stroke, 1, 0.8)
        stroke.Parent = ui2
        local v518 = {
            button = ui2,
            cap = ui.PadCap(Enum.KeyCode.ButtonA, {ZIndex = 2, Height = v43.chipH - 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui2}),
            dash = ui.new("TextLabel", {Name = "Empty", Text = "—", Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 0, v43.chipText + 2), FontFace = fonts.Heavy, TextSize = v43.chipText, TextColor3 = colors.TextMuted, Parent = ui2}),
            stroke = stroke,
            id = id,
            slot = slot
        }
        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 1683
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
                  line: 1686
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
                local v522 = {Color = colors.Stroke}

                if Keybinds.PadGet(id)[slot] then
                    transparency = 0.8
                else
                    transparency = 0.9
                end

                v522.Transparency = transparency
                tween(stroke, fast, v522)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 1689
                  upvalues:
                    v214 (ref,  index: 1)
                    v217 (ref,  index: 2)
                    openPadCapture (copy, index: 3)
                    id (copy, index: 4)
                    slot (copy, index: 5)
                    ui2 (copy, index: 6)
                ]]
                if v214 or os.clock() < v217 then
                    return
                end

                openPadCapture(id, slot, ui2)
            end
        )

        local v523 = v368
        local v524 = v368[id] or {}
        v523[id] = v524
        table.insert(v368[id], v518)
        v369[ui2] = v518
        local v525 = Keybinds.PadGet(v518.id)
        local v526 = v525[v518.slot]
        local setCapPad = ui.SetCapPad
        local cap = v518.cap

        if v526 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1395
                      upvalues:
                        v526 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v526]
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
        v518.dash.Visible = v526 == nil
        v518.button.BackgroundTransparency = v526 and 0.35 or 0.72
        v518.stroke.Transparency = v526 and 0.8 or 0.9

        return v518
    end

    local function padSection(parent, layoutOrder: number)
        --[[
          name: padSection
          line: 1702
          upvalues:
            v368 (ref,  index: 1)
            v369 (ref,  index: 2)
            v43 (ref,  index: 3)
            Keybinds (copy, index: 4)
            ui (copy, index: 5)
            v370 (ref,  index: 6)
            v214 (ref,  index: 7)
            closeCapture (copy, index: 8)
            SettingsStore (copy, index: 9)
            flashPadChips (copy, index: 10)
            padNote (copy, index: 11)
            addNav (copy, index: 12)
            v49 (ref,  index: 13)
            colors (copy, index: 14)
            textBlock (copy, index: 15)
            padChip (copy, index: 16)
            v36 (ref,  index: 17)
            fonts (copy, index: 18)
            textColor3 (copy, index: 19)
            paintPadBinds (copy, index: 20)
        ]]
        local textSize
        local v535 = {}
        local v536 = {}
        v368 = v535
        v369 = v536
        local kbHeader = v43.kbHeader
        local v538 = #Keybinds.PAD_ACTIONS * v43.rowH
        local v539 = v43.desc + 22
        local parent2 = ui.new("Frame", {Name = "CONTROLLER", Size = UDim2.new(1, 0, 0, ((kbHeader + v43.titleGap) + v538) + v539), LayoutOrder = layoutOrder, Parent = parent})
        local v541 = v43.title + 8
        ui.SectionTitle("CONTROLLER", {Position = UDim2.fromOffset(0, kbHeader - v541), Size = UDim2.new(1, 0, 0, v541), TextSize = v43.title, Parent = parent2})
        local v542 = ui.Compact and 214 or 186
        local button = ui.Button
        local v544 = {Name = "ResetPad", Text = "RESET TO DEFAULTS", Style = "Dark", Radius = 9}

        if ui.Compact then
            textSize = 16
        else
            textSize = 14
        end

        v544.TextSize = textSize
        v544.AnchorPoint = Vector2.new(1, 1)
        v544.Position = UDim2.new(1, 0, 0, kbHeader)
        v544.Size = UDim2.fromOffset(v542, kbHeader - 2)
        v544.Parent = parent2

        function v544.OnClick()
            --[[
              name: OnClick
              line: 1731
              upvalues:
                v214 (ref,  index: 1)
                closeCapture (copy, index: 2)
                Keybinds (copy, index: 3)
                SettingsStore (copy, index: 4)
                flashPadChips (copy, index: 5)
                padNote (copy, index: 6)
            ]]
            if v214 then
                closeCapture()
            end

            local v545 = Keybinds.PadResetAll()

            if 0 < #v545 then
                SettingsStore.SavePadBinds(v545)

                for _, v547 in v545 do
                    flashPadChips(v547)
                end

                padNote("EVERY BUTTON IS BACK TO ITS DEFAULT", nil)
            end
        end

        v370 = button(v544)
        addNav({v370.Instance})
        v49[v370.Instance] = parent2
        local v548 = ui.new
        local v549 = {Name = "Card", Position = UDim2.fromOffset(0, kbHeader + v43.titleGap), Size = UDim2.new(1, 0, 0, v538), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.3}
        v549[1], v549[2], v549[3] = ui.Corner(12), ui.Stroke(colors.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0))
        v549.Parent = parent2
        local parent3 = v548("Frame", v549)
        local v551 = v43.chipW * 2 + v43.chipGap

        for layoutOrder2, padAction in Keybinds.PAD_ACTIONS do
            local parent4 = ui.new("Frame", {Name = padAction.id, Size = UDim2.new(1, 0, 0, v43.rowH), LayoutOrder = layoutOrder2, Parent = parent3})

            if 1 < layoutOrder2 then
                ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v43.pad, 0), Size = UDim2.new(1, -v43.pad * 2, 0, 1), Parent = parent4})
            end

            local ui2 = ui.new("Frame", {Name = "Highlight", BackgroundColor3 = colors.White, BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, -8, 1, -8), (ui.Corner(9)), Parent = parent4})
            textBlock(parent4, {kind = "padbind", label = padAction.label, desc = padAction.desc}, v551)
            local ui3 = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v43.pad, 0.5, 0), Size = UDim2.fromOffset(v551, v43.chipH), (ui.List(Enum.FillDirection.Horizontal, v43.chipGap, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent4})
            local items = {}

            for index = 1, padAction.max do
                local v559 = padChip(ui3, padAction.id, index, index)
                v36[v559.button] = ui2
                table.insert(items, v559.button)
            end

            addNav(items, items[#items])

            if layoutOrder2 == 1 then
                v49[items[#items]] = parent2
            end
        end

        v548 = ui.new("Frame", {Name = "Legend", Position = UDim2.fromOffset(v43.pad, ((kbHeader + v43.titleGap) + v538) + 10), Size = UDim2.new(1, -v43.pad * 2, 0, v43.desc + 6), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})

        local function legendText(text: string, layoutOrder: number, a563: boolean)
            --[[
              name: legendText
              line: 1814
              upvalues:
                ui (copy, index: 1)
                fonts (copy, index: 2)
                v43 (ref,  index: 3)
                colors (copy, index: 4)
                textColor3 (copy, index: 5)
                v548 (copy, index: 6)
            ]]
            local newUi = ui.new
            local v565 = {Name = "T" .. layoutOrder, Text = text, FontFace = if a563 then fonts.Heavy else fonts.SemiBold}
            v565.TextSize = v43.desc
            v565.TextColor3 = if a563 then colors.TextDim else textColor3
            v565.AutomaticSize = Enum.AutomaticSize.X
            v565.Size = UDim2.fromOffset(0, v43.desc + 4)
            v565.LayoutOrder = layoutOrder
            v565.Parent = v548
            newUi("TextLabel", v565)
        end

        ui.PadCap(Enum.KeyCode.ButtonA, {LayoutOrder = 1, Height = v43.desc + 6, Parent = v548})
        legendText("CHANGE", 2, true)
        legendText("  ", 3, false)
        ui.PadCap(Enum.KeyCode.ButtonX, {LayoutOrder = 4, Height = v43.desc + 6, Parent = v548})
        legendText("UNBIND", 5, true)
        legendText("   ·   Menu buttons can't be changed", 6, false)
        paintPadBinds()

        return parent2
    end

    Keybinds.PadChanged:Connect(paintPadBinds)

    local function updateFade()
        --[[
          name: updateFade
          line: 1839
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
          line: 1848
          upvalues:
            content (copy, index: 1)
            v33 (ref,  index: 2)
            v34 (ref,  index: 3)
            v35 (ref,  index: 4)
            v36 (ref,  index: 5)
            selectedObject (ref,  index: 6)
            v93 (ref,  index: 7)
            v44 (ref,  index: 8)
            v48 (ref,  index: 9)
            v49 (ref,  index: 10)
            v50 (ref,  index: 11)
            sel (ref,  index: 12)
            closeCapture (copy, index: 13)
            v213 (ref,  index: 14)
            v186 (ref,  index: 15)
            v187 (ref,  index: 16)
            ui4 (ref,  index: 17)
            v368 (ref,  index: 18)
            v369 (ref,  index: 19)
            v370 (ref,  index: 20)
            ui6 (ref,  index: 21)
            ui7 (ref,  index: 22)
            v373 (ref,  index: 23)
            v43 (ref,  index: 24)
            ui (copy, index: 25)
            v21 (copy, index: 26)
            v20 (copy, index: 27)
            v41 (ref,  index: 28)
            a24 (copy, index: 29)
            userInputService (copy, index: 30)
            v78 (ref,  index: 31)
            ui2 (ref,  index: 32)
            v10 (copy, index: 33)
            keybindSection (copy, index: 34)
            padSection (copy, index: 35)
            colors (copy, index: 36)
            sliderRow (copy, index: 37)
            switchRow (copy, index: 38)
            actionRow (copy, index: 39)
            v42 (ref,  index: 40)
            ui3 (ref,  index: 41)
            updateFade (copy, index: 42)
            SettingsStore (copy, index: 43)
            v40 (ref,  index: 44)
            state (copy, index: 45)
            v46 (ref,  index: 46)
            openConfirm (copy, index: 47)
            theme (copy, index: 48)
            fonts (copy, index: 49)
            v65 (ref,  index: 50)
        ]]
        local v570

        for _, child in content:GetChildren() do
            if not child:IsA("UIPadding") then
                child:Destroy()
            end
        end

        local v573 = {}
        local v574 = {}
        local v575 = {}
        local v576 = {}
        v33 = v573
        v34 = v574
        v35 = v575
        v36 = v576
        selectedObject = nil
        v93 = nil
        v44 = nil
        local v577 = {}
        local v578 = {}
        v48 = v577
        v49 = v578
        v50 = nil
        sel = nil
        closeCapture()

        if v213 then
            v213.layer:Destroy()
            v213 = nil
        end

        v186 = {}
        v187 = nil
        ui4 = nil
        local v579 = {}
        local v580 = {}
        v368 = v579
        v369 = v580
        v370 = nil
        ui6 = nil
        ui7 = nil
        v373 = nil
        v43 = if ui.Compact then v21 else v20
        local v581 = ui.Compact and "c" or "d"
        local v582 = ui.Touch and a24.OpenTouchEditor ~= nil
        local v583 = v582 and "t" or ""
        local v584 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v585 = v584 and "k" or ""
        local v586 = ui.Touch or ui.Gamepad or v78
        local v587 = v586 and "a" or ""
        local v588 = ui.Gamepad and "p" or ""
        v41 = v581 .. v583 .. v585 .. v587 .. v588
        local v589 = ui.Touch and a24.OpenTouchEditor ~= nil
        local v590 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v591 = ui.Touch or ui.Gamepad or v78
        local v592 = v43.footerTop + v43.footerBtn
        local parent = ui.new("ScrollingFrame", {Name = "Scroll", ScrollBarThickness = 5, Selectable = false, Size = UDim2.new(1, 14, 1, -(v592 + 14)), AutomaticCanvasSize = Enum.AutomaticSize.None, VerticalScrollBarInset = Enum.ScrollBarInset.None, Parent = content})
        ui2 = parent
        local parent2 = ui.new("Frame", {Name = "List", Size = UDim2.new(1, -14, 1, 0), (ui.List(Enum.FillDirection.Vertical, v43.sectionGap)), Parent = parent})
        local total = 0
        local count = 0

        for layoutOrder, v598 in v10 do
            if v598.touchOnly and not v589 then
                continue
            end

            if v598.keyboardOnly and not v590 then
                continue
            end

            if v598.staging and not a24.ReplayNewPlayer then
                continue
            end

            if v598.keybinds then
                total += keybindSection(parent2, layoutOrder).Size.Y.Offset
                count += 1
            elseif v598.padbinds then
                if ui.Gamepad then
                    total += padSection(parent2, layoutOrder).Size.Y.Offset
                    count += 1
                end
            else
                local v599 = {}
                local gamepad = ui.Gamepad

                for _, item in v598.items do
                    if not v591 and item.assistOnly then
                        continue
                    end

                    if not gamepad and item.padOnly then
                        continue
                    end

                    if not gamepad or not item.notPad then
                        table.insert(v599, item)
                    end
                end

                local v603 = #v599 * v43.rowH
                local v604 = v43.title + 8
                local parent3 = ui.new("Frame", {Name = v598.title, Size = UDim2.new(1, 0, 0, (v604 + v43.titleGap) + v603), LayoutOrder = layoutOrder, Parent = parent2})
                ui.SectionTitle(v598.title, {Size = UDim2.new(1, 0, 0, v604), TextSize = v43.title, Parent = parent3})
                local ui5 = ui.new("Frame", {Name = "Card", Position = UDim2.fromOffset(0, v604 + v43.titleGap), Size = UDim2.new(1, 0, 0, v603), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.3, ui.Corner(12), ui.Stroke(colors.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0)), Parent = parent3})
                local length = #v48

                for layoutOrder2, item in v599 do
                    if item.kind == "slider" then
                        sliderRow(ui5, layoutOrder2, item)
                    elseif item.kind ~= "switch" then
                        actionRow(ui5, layoutOrder2, item)
                    else
                        switchRow(ui5, layoutOrder2, item)
                    end
                end

                if const v610 = v48[length + 1] then
                    v49[v610.land] = parent3
                end

                total += parent3.Size.Y.Offset
                count += 1
            end
        end

        local v611 = total + ((math.max(0, count - 1) * v43.sectionGap) + 4)
        parent.CanvasSize = UDim2.fromOffset(0, v611)
        v42 = (((v611 + 92) + 14) + v592) + 18
        ui3 = ui.new("Frame", {Name = "Fade", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -(v592 + 14)), Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = colors.PanelLo, ZIndex = 4, Visible = false, (ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 90, NumberSequence.new(1, 0.05))), Parent = content})
        parent:GetPropertyChangedSignal("CanvasPosition"):Connect(updateFade)
        parent:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateFade)
        parent:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateFade)
        local parent4 = ui.new("Frame", {Name = "Footer", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, v592), Parent = content})
        ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.92, BackgroundColor3 = colors.Stroke, Size = UDim2.new(1, 0, 0, 1), Parent = parent4})
        local button = ui.Button
        local v614 = {Name = "Reset", Text = "DEFAULTS", Style = "Dark", TextSize = v43.button, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1)}
        local udim2FromOffset = UDim2.fromOffset

        if ui.Compact then
            v570 = 210
        else
            v570 = 190
        end

        v614.Size = udim2FromOffset(v570, v43.footerBtn)
        v614.Parent = parent4

        function v614.OnClick()
            --[[
              name: OnClick
              line: 2002
              upvalues:
                SettingsStore (copy, index: 1)
            ]]
            for v616, default in SettingsStore.DEFAULTS do
                if not SettingsStore.MEMORY[v616] then
                    SettingsStore.Set(v616, default, true)
                end
            end
        end

        local v618 = button(v614)
        local button2 = ui.Button
        local v620 = {Name = "LeaveMatch", Text = "LEAVE MATCH", Style = "Danger", TextSize = v43.button, AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1)}
        udim2FromOffset = UDim2.fromOffset
        local v621 = ui.Compact and 250 or 230
        v620.Size = udim2FromOffset(v621, v43.footerBtn)
        v620.Visible = state.InMatch()
        v620.Parent = parent4
        v40 = button2(v620)
        v46 = false
        v40.Activated:Connect(openConfirm)
        v50 = {items = {v618.Instance, v40.Instance}, land = v618.Instance}

        if ui.Gamepad then
            local textSize
            local v623 = ui.Compact and 36 or 32
            local parent5 = ui.new(
                "Frame",
                {
                    Name = "PadNotice",
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -((v592 + 14) + 8)),
                    Size = UDim2.fromOffset(0, v623),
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
            local v626 = {Name = "Text", Text = "", LayoutOrder = 1, ZIndex = 9, FontFace = fonts.Heavy}

            if ui.Compact then
                textSize = 16
            else
                textSize = 14
            end

            v626.TextSize = textSize
            v626.TextColor3 = colors.Warning
            v626.AutomaticSize = Enum.AutomaticSize.X
            v626.Size = UDim2.fromOffset(0, v623)
            v626.Parent = parent5
            ui7 = newUi("TextLabel", v626)
            v373 = ui.PadCap(Enum.KeyCode.ButtonA, {LayoutOrder = 2, ZIndex = 9, Height = v623 - 8, Parent = parent5})
            ui6 = parent5
        end

        pcall(
            function()
                --[[
                  line: 2059
                  upvalues:
                    v618 (copy, index: 1)
                    v40 (ref,  index: 2)
                ]]
                local instance = v618.Instance
                local instance2 = v40.Instance
                instance.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                instance2.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
                instance.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
                instance2.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
            end
        )

        a24.Debug.leaveConfirm = function()
            --[[
              line: 2067
              upvalues:
                openConfirm (copy, index: 1)
                v65 (ref,  index: 2)
            ]]
            openConfirm()
            local v629 = v65

            return {visible = v629 and v629.layer.Visible, body = v629 and v629.body.Text}
        end

        for v630, v631 in v33 do
            v631(SettingsStore.Get(v630), true)
        end
    end

    local function resize()
        --[[
          name: resize
          line: 2079
          upvalues:
            ui (copy, index: 1)
            v42 (ref,  index: 2)
            v43 (ref,  index: 3)
            v31 (copy, index: 4)
            updateFade (copy, index: 5)
        ]]
        local v633 = ui.CanvasSize()
        local v634 = v633.Y - ui.TopInset() - 12
        local v635 = math.max(math.min(v42, v634), (math.min(v42, 360)))
        local v636 = math.min(v43.winW, v633.X - 24)
        v31.Holder.Size = UDim2.fromOffset(v636, v635)
        v31.Refit()
        task.defer(updateFade)
    end

    local function relayout()
        --[[
          name: relayout
          line: 2089
          upvalues:
            v31 (copy, index: 1)
            ui (copy, index: 2)
            a24 (copy, index: 3)
            userInputService (copy, index: 4)
            v78 (ref,  index: 5)
            v41 (ref,  index: 6)
            build (copy, index: 7)
            resize (copy, index: 8)
        ]]
        if not v31.IsOpen then
            return
        end

        local v638 = ui.Compact and "c" or "d"
        local v639 = ui.Touch and a24.OpenTouchEditor ~= nil
        local v640 = v639 and "t" or ""
        local v641 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v642 = v641 and "k" or ""
        local v643 = ui.Touch or ui.Gamepad or v78
        local v644 = v643 and "a" or ""
        local v645 = ui.Gamepad and "p" or ""

        if v638 .. v640 .. v642 .. v644 .. v645 ~= v41 then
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
              line: 2103
              upvalues:
                v31 (copy, index: 1)
                v214 (ref,  index: 2)
                ui (copy, index: 3)
                a24 (copy, index: 4)
                userInputService (copy, index: 5)
                v78 (ref,  index: 6)
                v41 (ref,  index: 7)
                build (copy, index: 8)
                resize (copy, index: 9)
            ]]
            if v31.IsOpen and not v214 then
                local v646 = ui.Compact and "c" or "d"
                local v647 = ui.Touch and a24.OpenTouchEditor ~= nil
                local v648 = v647 and "t" or ""
                local v649 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v650 = v649 and "k" or ""
                local v651 = ui.Touch or ui.Gamepad or v78
                local v652 = v651 and "a" or ""
                local v653 = ui.Gamepad and "p" or ""

                if v646 .. v648 .. v650 .. v652 .. v653 ~= v41 then
                    if not v31.IsOpen then
                        return
                    end

                    local v654 = ui.Compact and "c" or "d"
                    local v655 = ui.Touch and a24.OpenTouchEditor ~= nil
                    local v656 = v655 and "t" or ""
                    local v657 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                    local v658 = v657 and "k" or ""
                    local v659 = ui.Touch or ui.Gamepad or v78
                    local v660 = v659 and "a" or ""
                    local v661 = ui.Gamepad and "p" or ""

                    if v654 .. v656 .. v658 .. v660 .. v661 ~= v41 then
                        build()
                    end

                    resize()
                end
            end
        end
    )

    SettingsStore.Changed:Connect(
        function(key, a663)
            --[[
              line: 2110
              upvalues:
                v33 (ref,  index: 1)
                v31 (copy, index: 2)
                v44 (ref,  index: 3)
            ]]
            if const v664 = v33[key] then
                v664(a663, not v31.IsOpen or v44 ~= nil and v44.item.key == key)
            end
        end
    )

    local function endDrag()
        --[[
          name: endDrag
          line: 2117
          upvalues:
            v44 (ref,  index: 1)
            ui2 (ref,  index: 2)
            ui (copy, index: 3)
            theme (copy, index: 4)
        ]]
        local v666 = v44
        if not v666 then
            return
        end

        v44 = nil

        if ui2 then
            ui2.ScrollingEnabled = true
        end

        ui.Tween(ui.GetScaleObj(v666.knob), theme.Tween.PopSmall, {Scale = 1})
    end

    userInputService.InputEnded:Connect(
        function(input: InputObject)
            --[[
              line: 2128
              upvalues:
                v44 (ref,  index: 1)
                ui2 (ref,  index: 2)
                ui (copy, index: 3)
                theme (copy, index: 4)
            ]]
            if v44 then
                if input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch
                then
                    local v668 = v44
                    if not v668 then
                        return
                    end

                    v44 = nil

                    if ui2 then
                        ui2.ScrollingEnabled = true
                    end

                    ui.Tween(ui.GetScaleObj(v668.knob), theme.Tween.PopSmall, {Scale = 1})
                end
            end
        end
    )

    runService.RenderStepped:Connect(
        function()
            --[[
              line: 2133
              upvalues:
                v44 (ref,  index: 1)
                v31 (copy, index: 2)
                ui2 (ref,  index: 3)
                ui (copy, index: 4)
                theme (copy, index: 5)
                SettingsStore (copy, index: 6)
                tick (copy, index: 7)
            ]]
            local v669 = v44
            if not v669 then
                return
            end

            if not v31.IsOpen then
                local v670 = v44
                if not v670 then
                    return
                end

                v44 = nil

                if ui2 then
                    ui2.ScrollingEnabled = true
                end

                ui.Tween(ui.GetScaleObj(v670.knob), theme.Tween.PopSmall, {Scale = 1})

                return
            end

            local key = v669.item.key
            local range = SettingsStore.RANGES[key]
            local v673 = ui.PointerAbs()
            local clampedValue = math.clamp((v673.X - v669.track.AbsolutePosition.X) / math.max(1, v669.track.AbsoluteSize.X), 0, 1)
            local v675 = range[1] + clampedValue * (range[2] - range[1])

            if v669.item.round then
                v675 = math.floor(v675 + 0.5)
            end

            if v675 ~= SettingsStore.Get(key) then
                SettingsStore.Set(key, v675, true)
                tick(clampedValue)
            end
        end
    )

    local v676 = {token = 0, dir = 0, source = nil, steps = 0}

    local function stopNudge(a678)
        --[[
          name: stopNudge
          line: 2163
          upvalues:
            v676 (copy, index: 1)
        ]]
        if a678 == nil or v676.source == a678 then
            v676.token += 1
            v676.dir = 0
            v676.source = nil
        end
    end

    local function startNudge(dir, source: string)
        --[[
          name: startNudge
          line: 2169
          upvalues:
            guiService (copy, index: 1)
            v35 (ref,  index: 2)
            v31 (copy, index: 3)
            v214 (ref,  index: 4)
            v676 (copy, index: 5)
            setSlider (copy, index: 6)
            SettingsStore (copy, index: 7)
        ]]
        local selectedObject = guiService.SelectedObject
        local slider = selectedObject and v35[selectedObject]

        if not slider or not v31.IsOpen or v214 then
            return false
        end

        if v676.dir == dir and v676.source == source then
            return true
        end

        v676.token += 1
        local token = v676.token
        v676.dir = dir
        v676.source = source
        local key = slider.key
        local step = slider.step or 0.05
        setSlider(slider, SettingsStore.Get(key) + (dir * step))
        v676.steps += 1

        task.spawn(
            function()
                --[[
                  line: 2185
                  upvalues:
                    token (copy, index: 1)
                    v676 (copy, index: 2)
                    v31 (copy, index: 3)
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

                while token == v676.token and v31.IsOpen do
                    if guiService.SelectedObject ~= selectedObject then
                        break
                    end

                    setSlider(slider, SettingsStore.Get(key) + (dir * step))
                    v676.steps += 1
                    local clampedValue = math.clamp((os.clock() - timestamp) / 1, 0, 1)
                    task.wait((clampedValue * -0.06) + 0.09)
                end
            end
        )

        return true
    end

    Keybinds.OnInput(
        "Began",
        function(a689)
            --[[
              line: 2197
              upvalues:
                v31 (copy, index: 1)
                startNudge (copy, index: 2)
            ]]
            local dir = a689.KeyCode ~= Enum.KeyCode.DPadLeft
                and (a689.KeyCode ~= Enum.KeyCode.DPadRight and 0 or 1)
                or -1

            if dir ~= 0 and v31.IsOpen then
                startNudge(dir, "dpad")
            end
        end
    )

    Keybinds.OnInput(
        "Ended",
        function(a691)
            --[[
              line: 2203
              upvalues:
                v676 (copy, index: 1)
            ]]
            if a691.KeyCode == Enum.KeyCode.DPadLeft or a691.KeyCode == Enum.KeyCode.DPadRight then
                if v676.source == "dpad" then
                    v676.token += 1
                    v676.dir = 0
                    v676.source = nil
                end
            elseif a691.KeyCode == Enum.KeyCode.Thumbstick1 and v676.source == "stick" then
                v676.token += 1
                v676.dir = 0
                v676.source = nil
            end
        end
    )

    Keybinds.OnInput(
        "Changed",
        function(a692)
            --[[
              line: 2210
              upvalues:
                v31 (copy, index: 1)
                startNudge (copy, index: 2)
                v676 (copy, index: 3)
            ]]
            if a692.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                return
            end

            local x = a692.Position.X
            local y = a692.Position.Y
            local absoluteValue = math.abs(x)

            if not (0.5 <= absoluteValue) or not (math.abs(y) < absoluteValue) then
                if (absoluteValue < 0.35 or absoluteValue < math.abs(y)) and v676.source == "stick" then
                    v676.token += 1
                    v676.dir = 0
                    v676.source = nil
                end
            else
                if v31.IsOpen then
                    local dir = not (0 < x) and -1 or 1

                    if startNudge(dir, "stick") then
                        return
                    end
                end

                if v676.source == "stick" then
                    v676.token += 1
                    v676.dir = 0
                    v676.source = nil
                end
            end
        end
    )

    local function navUsable(a698)
        --[[
          name: navUsable
          line: 2227
        ]]
        if not a698 or not a698.Parent or not a698.Selectable then
            return false
        end

        local v699
        v699 = a698

        while v699 and not v699:IsA("LayerCollector") do
            if v699:IsA("GuiObject") and not v699.Visible then
                return false
            end

            v699 = v699.Parent
        end

        local v700 = v699 ~= nil
        return v700
    end

    local function navChain()
        --[[
          name: navChain
          line: 2241
          upvalues:
            navUsable (copy, index: 1)
            v31 (copy, index: 2)
            v48 (ref,  index: 3)
            v50 (ref,  index: 4)
        ]]
        local v702 = {}

        local function add(a704)
            --[[
              name: add
              line: 2243
              upvalues:
                navUsable (copy, index: 1)
                v702 (copy, index: 2)
            ]]
            local items = {}

            for _, item in a704.items do
                if navUsable(item) then
                    table.insert(items, item)
                end
            end

            if 0 < #items then
                local v708 = {items = items, land = if table.find(items, a704.land) then a704.land else items[#items]}
                table.insert(v702, v708)
            end
        end

        add({items = {v31.CloseButton}, land = v31.CloseButton})

        for _, v710 in v48 do
            add(v710)
        end

        if v50 then
            add(v50)
        end

        return v702
    end

    local function wireNav(selectedObject: GuiObject?)
        --[[
          name: wireNav
          line: 2265
          upvalues:
            navChain (copy, index: 1)
        ]]
        local v713 = navChain()
        local index

        for v715, v716 in v713 do
            index = table.find(v716.items, selectedObject)

            if index then
                local v717 = v713[v715 - 1]
                local v718 = v713[v715 + 1]

                pcall(
                    function()
                        --[[
                          line: 2271
                          upvalues:
                            selectedObject (copy, index: 1)
                            v717 (copy, index: 2)
                            v718 (copy, index: 3)
                            v716 (copy, index: 4)
                            index (copy, index: 5)
                        ]]
                        local land
                        local selectedObject2 = selectedObject

                        if v717 then
                            land = v717.land
                        else
                            land = nil
                        end

                        selectedObject2.NextSelectionUp = land
                        selectedObject2.NextSelectionDown = if v718 then v718.land else nil
                        selectedObject2.NextSelectionLeft = v716.items[index - 1]
                        selectedObject2.NextSelectionRight = v716.items[index + 1]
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
          line: 2285
          upvalues:
            ui2 (ref,  index: 1)
            ui (copy, index: 2)
            v49 (ref,  index: 3)
            theme (copy, index: 4)
        ]]
        local ancestor = ui2

        if not ancestor or not selectedObject:IsDescendantOf(ancestor) then
            return
        end

        local v724
        local y = ancestor.AbsoluteWindowSize.Y
        local v726 = if 0 < selectedObject.Size.Y.Offset and selectedObject.Size.Y.Scale == 0 then selectedObject.AbsoluteSize.Y / selectedObject.Size.Y.Offset else ui.Scale
        local v727 = selectedObject.AbsolutePosition.Y - ancestor.AbsolutePosition.Y
        local v728 = v727 + selectedObject.AbsoluteSize.Y

        if const v729 = v49[selectedObject] then
            v727 = math.min(v727, v729.AbsolutePosition.Y - ancestor.AbsolutePosition.Y)
        end

        local y2 = ancestor.CanvasPosition.Y

        if v727 < 6 * v726 then
            v724 = y2 + v727 - 6 * v726
        else
            v724 = if y - (48 * v726) < v728 then y2 + v728 - (y - (48 * v726)) else y2
        end

        local y3 = math.clamp(v724, 0, (math.max(0, ancestor.AbsoluteCanvasSize.Y - y)))

        if 1 < math.abs(y3 - y2) then
            ui.Tween(ancestor, theme.Tween.Fast, {CanvasPosition = Vector2.new(0, y3)})
        end
    end

    guiService:GetPropertyChangedSignal("SelectedObject"):Connect(
        function()
            --[[
              line: 2311
              upvalues:
                guiService (copy, index: 1)
                v36 (ref,  index: 2)
                v93 (ref,  index: 3)
                ui (copy, index: 4)
                theme (copy, index: 5)
                v31 (copy, index: 6)
                wireNav (copy, index: 7)
                revealSelected (copy, index: 8)
            ]]
            local selectedObject = guiService.SelectedObject
            local v733 = selectedObject and v36[selectedObject]

            if v93 and v93 ~= v733 then
                ui.Tween(v93, theme.Tween.Fast, {BackgroundTransparency = 1})
            end

            v93 = v733

            if v733 then
                ui.Tween(v733, theme.Tween.Fast, {BackgroundTransparency = 0.94})
            end

            if selectedObject and v31.IsOpen and selectedObject:IsDescendantOf(v31.Root) then
                wireNav(selectedObject)
                revealSelected(selectedObject)
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 2327
              upvalues:
                v40 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            if v40 then
                v40.Instance.Visible = state.InMatch()
            end
        end
    )

    a24.Debug.aimAssistRow = function(a734, a735)
        --[[
          line: 2336
          upvalues:
            v34 (ref,  index: 1)
            v78 (ref,  index: 2)
            v31 (copy, index: 3)
            ui (copy, index: 4)
            a24 (copy, index: 5)
            userInputService (copy, index: 6)
            v41 (ref,  index: 7)
            build (copy, index: 8)
            resize (copy, index: 9)
            content (copy, index: 10)
            SettingsStore (copy, index: 11)
        ]]
        local camera

        if a734 == "flip" then
            if const aimAssist = v34.aimAssist then
                aimAssist()
            end
        elseif a734 == "show" then
            v78 = a735 == true

            if v31.IsOpen then
                local v738 = ui.Compact and "c" or "d"
                local v739 = ui.Touch and a24.OpenTouchEditor ~= nil
                local v740 = v739 and "t" or ""
                local v741 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v742 = v741 and "k" or ""
                local v743 = ui.Touch or ui.Gamepad or v78
                local v744 = v743 and "a" or ""
                local v745 = ui.Gamepad and "p" or ""

                if v738 .. v740 .. v742 .. v744 .. v745 ~= v41 then
                    build()
                end

                resize()
            end
        end

        local aimAssist = content:FindFirstChild("aimAssist", true)
        local shown = false

        if aimAssist and aimAssist:IsA("GuiObject") and v31.IsOpen then
            local v748
            shown = true
            v748 = aimAssist

            while v748 do
                if v748 ~= content then
                    if v748:IsA("GuiObject") and not v748.Visible then
                        shown = false
                    end

                    v748 = v748.Parent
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

    a24.Debug.keybinds = function(a751, id, a753)
        --[[
          line: 2366
          upvalues:
            openCapture (copy, index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            SettingsStore (copy, index: 4)
            v213 (ref,  index: 5)
            v214 (ref,  index: 6)
            ui4 (ref,  index: 7)
            v186 (ref,  index: 8)
        ]]
        if a751 == "capture" and type(id) == "string" then
            openCapture(id, (a753 or 1))
        elseif a751 == "cancel" then
            closeCapture()
        elseif a751 == "reset" then
            local v754 = Keybinds.ResetAll()
            SettingsStore.SaveKeybinds(v754)

            return v754
        end

        local v755 = {}

        for _, action in Keybinds.ACTIONS do
            v755[action.id] = table.concat(Keybinds.Get(action.id), ",")
        end

        local v758 = v213
        v755._capturing = if v214 then v214.id .. "#" .. v214.slot else false
        v755._card = v758 ~= nil and v758.layer.Visible
        v755._pad = if v758 then v758.line1.Text else nil
        v755._focus = v758 ~= nil and v758.box:IsFocused()
        v755._notice = if ui4 then ui4.Text else nil
        local section = next(v186) ~= nil
        v755._section = section

        return v755
    end

    local function guiName(key)
        --[[
          name: guiName
          line: 2397
          upvalues:
            v369 (ref, index: 1)
        ]]
        return if not key then nil elseif const v762 = v369[key] then "chip:" .. v762.id .. "#" .. v762.slot else key.Name
    end

    a24.Debug.padSettings = function(a763, key, a765)
        --[[
          line: 2407
          upvalues:
            v368 (ref,  index: 1)
            guiService (copy, index: 2)
            ui2 (ref,  index: 3)
            openPadCapture (copy, index: 4)
            v370 (ref,  index: 5)
            Keybinds (copy, index: 6)
            SettingsStore (copy, index: 7)
            paintPadBinds (copy, index: 8)
            v31 (copy, index: 9)
            ui (copy, index: 10)
            v369 (ref,  index: 11)
            v35 (ref,  index: 12)
            v676 (copy, index: 13)
            navChain (copy, index: 14)
            v213 (ref,  index: 15)
            v214 (ref,  index: 16)
            ui6 (ref,  index: 17)
            ui7 (ref,  index: 18)
            a24 (copy, index: 19)
        ]]
        local v766
        local capturing
        local v768

        if a763 == "select" and type(key) == "string" then
            local v769 = v368[key]

            if const v770 = v769 and v769[math.clamp((a765 or 1), 1, #v769)] then
                guiService.SelectedObject = v770.button
            end
        elseif a763 == "row" and type(key) == "string" then
            local selectedObject = ui2 and ui2:FindFirstChild(key, true)

            if selectedObject and selectedObject:IsA("GuiObject") then
                guiService.SelectedObject = selectedObject
            end
        elseif a763 == "nav" and type(key) == "string" then
            local selectedObject = guiService.SelectedObject

            if const selectedObject2 = selectedObject and selectedObject["NextSelection" .. key] then
                guiService.SelectedObject = selectedObject2
            end
        elseif a763 == "capture" and type(key) == "string" then
            local v774 = v368[key]
            local v775 = v774 and v774[math.clamp((a765 or 1), 1, (math.max(1, #v774)))]
            openPadCapture(key, (a765 or 1), (v775 and v775.button))
        elseif a763 == "reset" and v370 then
            local v776 = Keybinds.PadResetAll()
            SettingsStore.SavePadBinds(v776)
            paintPadBinds()
        end

        local selectedObject = guiService.SelectedObject
        local v778 = {open = v31.IsOpen, gamepad = ui.Gamepad}

        if selectedObject then
            v766 = if const v779 = v369[selectedObject] then "chip:" .. v779.id .. "#" .. v779.slot else selectedObject.Name
        else
            v766 = nil
        end

        v778.selected = v766 or false
        local v780 = selectedObject and v35[selectedObject]
        v778.slider = v780 and {key = v780.key, value = SettingsStore.Get(v780.key)} or false
        v778.nudgeSteps = v676.steps
        local chain = {}

        for _, v783 in navChain() do
            local parts = {}

            for _, item in v783.items do
                local v787

                if item then
                    v787 = if const v788 = v369[item] then "chip:" .. v788.id .. "#" .. v788.slot else item.Name
                else
                    v787 = nil
                end

                table.insert(parts, v787)
            end

            table.insert(chain, table.concat(parts, "|"))
        end

        v778.chain = chain

        if ui2 then
            v778.canvasY = math.floor(ui2.CanvasPosition.Y + 0.5)
            v778.view = math.floor(ui2.AbsoluteWindowSize.Y + 0.5)
            v778.canvasH = math.floor(ui2.AbsoluteCanvasSize.Y + 0.5)

            if selectedObject and selectedObject:IsDescendantOf(ui2) then
                local v789 = selectedObject.AbsolutePosition.Y - ui2.AbsolutePosition.Y
                v778.selTop, v778.selBottom = math.floor(v789 + 0.5), math.floor((v789 + selectedObject.AbsoluteSize.Y) + 0.5)
            end
        end

        local v790 = v213

        if v214 then
            local id = v214.id
            local slot = v214.slot
            local v793 = v214.pad and " pad" or " kb"
            capturing = id .. "#" .. slot .. v793
        else
            capturing = false
        end

        v778._capturing = capturing
        v778._card = v790 ~= nil and v790.layer.Visible
        v778._pad = if v790 then v790.line1.Text else nil

        if v790 then
            v768 = v790.holdHint.Visible and "hold B to cancel" or v790.line2.Text
        else
            v768 = nil
        end

        v778._hint = v768
        v778._notice = if ui6 and ui6.Visible and ui7 then ui7.Text else false
        local section = next(v368) ~= nil
        v778._section = section
        v778._resetEnabled = if v370 then v370.Instance.Selectable else nil
        v778._padCapturing = a24.PadCapturing == true
        local rows = {}

        for v796, v797 in v368 do
            local parts = {}

            for _, v800 in v797 do
                local glyph = v800.cap:FindFirstChild("Glyph")
                local v802 = v800.dash.Visible and "-"
                    or glyph and glyph.Visible and "img"
                    or v800.cap:FindFirstChild("Key").Text
                table.insert(parts, v802)
            end

            rows[v796] = table.concat(Keybinds.PadGet(v796), ",") .. " [" .. table.concat(parts, ",") .. "]"
        end

        v778.rows = rows

        return v778
    end

    a24.Debug.settingsOpen = function(a803, a804)
        --[[
          line: 2483
          upvalues:
            SettingsStore (copy, index: 1)
            a24 (copy, index: 2)
            content (copy, index: 3)
        ]]
        if type(a803) == "string" and type(a804) == "number" then
            SettingsStore.Set(a803, a804)
        end

        a24.MenuManager.Open("Settings")

        if type(a803) == "string" then
            task.wait(0.5)
            local v805 = content:FindFirstChild(a803, true)
            local v806 = content:FindFirstAncestorWhichIsA("ScrollingFrame") or content

            if v805 and v805:IsA("GuiObject") and v806:IsA("ScrollingFrame") then
                v806.CanvasPosition = Vector2.new(0, (math.max(0, (v805.AbsolutePosition.Y - v806.AbsolutePosition.Y + v806.CanvasPosition.Y) - 120)))
            end
        end

        return a24.MenuManager.IsOpen("Settings")
    end

    a24.MenuManager.Register(
        "Settings",
        {
            open = (function()
                --[[
                  name: open
                  line: 2500
                  upvalues:
                    ui (copy, index: 1)
                    a24 (copy, index: 2)
                    userInputService (copy, index: 3)
                    v78 (ref,  index: 4)
                    v41 (ref,  index: 5)
                    build (copy, index: 6)
                    v33 (ref,  index: 7)
                    SettingsStore (copy, index: 8)
                    v40 (ref,  index: 9)
                    state (copy, index: 10)
                    v65 (ref,  index: 11)
                    v46 (ref,  index: 12)
                    count (ref,  index: 13)
                    ui2 (ref,  index: 14)
                    resize (copy, index: 15)
                    v31 (copy, index: 16)
                    selectedObject (ref,  index: 17)
                    guiService (copy, index: 18)
                ]]
                local v807 = ui.Compact and "c" or "d"
                local v808 = ui.Touch and a24.OpenTouchEditor ~= nil
                local v809 = v808 and "t" or ""
                local v810 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v811 = v810 and "k" or ""
                local v812 = ui.Touch or ui.Gamepad or v78
                local v813 = v812 and "a" or ""
                local v814 = ui.Gamepad and "p" or ""

                if v807 .. v809 .. v811 .. v813 .. v814 ~= v41 then
                    build()
                end

                for v815, v816 in v33 do
                    v816(SettingsStore.Get(v815), true)
                end

                v40.Instance.Visible = state.InMatch()

                if v65 then
                    v65.layer.Visible = false
                end

                v46 = false
                count += 1
                v40:SetText("LEAVE MATCH")

                if ui2 then
                    ui2.CanvasPosition = Vector2.zero
                end

                resize()
                v31:Open()

                if selectedObject and ui.Gamepad then
                    guiService.SelectedObject = selectedObject
                end
            end),
            close = (function(a817)
                --[[
                  name: close
                  line: 2521
                  upvalues:
                    v65 (ref,  index: 1)
                    closeCapture (copy, index: 2)
                    sel (ref,  index: 3)
                    v676 (copy, index: 4)
                    v44 (ref,  index: 5)
                    ui2 (ref,  index: 6)
                    ui (copy, index: 7)
                    theme (copy, index: 8)
                    guiService (copy, index: 9)
                    v31 (copy, index: 10)
                ]]
                if v65 then
                    v65.layer.Visible = false
                end

                closeCapture()
                sel = nil
                v676.token += 1
                v676.dir = 0
                v676.source = nil

                if const v818 = v44 then
                    v44 = nil

                    if ui2 then
                        ui2.ScrollingEnabled = true
                    end

                    ui.Tween(ui.GetScaleObj(v818.knob), theme.Tween.PopSmall, {Scale = 1})
                end

                local selectedObject = guiService.SelectedObject

                if selectedObject and selectedObject:IsDescendantOf(v31.Root) then
                    guiService.SelectedObject = nil
                end

                v31:Close(a817)
            end),
            select = (function()
                --[[
                  name: select
                  line: 2533
                  upvalues:
                    v214 (ref,  index: 1)
                    sel (ref,  index: 2)
                    navUsable (copy, index: 3)
                    selectedObject (ref,  index: 4)
                ]]
                if v214 and v214.pad then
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
                  line: 2544
                  upvalues:
                    v214 (ref,  index: 1)
                    closeCapture (copy, index: 2)
                    v65 (ref,  index: 3)
                    v40 (ref,  index: 4)
                    ui (copy, index: 5)
                    guiService (copy, index: 6)
                ]]
                if v214 then
                    if not v214.pad then
                        closeCapture()
                    end

                    return true
                end

                if not v65 or not v65.layer.Visible then
                    return false
                end

                if v65 then
                    v65.layer.Visible = false
                end

                if v40 and ui.Gamepad then
                    guiService.SelectedObject = v40.Instance
                end

                return true
            end)
        }
    )
end

return v7