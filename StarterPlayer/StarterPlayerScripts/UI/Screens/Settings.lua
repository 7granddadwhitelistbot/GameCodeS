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
    {title = "CONTROLS", touchOnly = true, items = {{kind = "action", label = "BUTTON LAYOUT", desc = "Move and resize your on-screen buttons"}, {key = "attackAim", kind = "switch", label = "AIM WITH ATTACK BUTTON", desc = "Drag the attack button to turn the camera"}}},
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
local v19 = {winW = 720, rowH = 64, pad = 18, label = 19, desc = 16, title = 16, cap = 22, switchW = 58, trackW = 236, trackH = 8, knob = 22, valueW = 64, value = 19, sectionGap = 18, titleGap = 8, footerBtn = 52, footerTop = 16, button = 20, kbRowH = 52, chipW = 124, chipH = 36, chipText = 16, chipGap = 8, itemGap = 6, kbHeader = 34}
local v20 = {winW = 880, rowH = 74, pad = 20, label = 22, desc = 17, title = 18, cap = 24, switchW = 70, trackW = 272, trackH = 10, knob = 28, valueW = 78, value = 22, sectionGap = 18, titleGap = 8, footerBtn = 58, footerTop = 14, button = 22, kbRowH = 60, chipW = 136, chipH = 42, chipText = 18, chipGap = 8, itemGap = 6, kbHeader = 38}
local backgroundColor3 = Color3.fromRGB(58, 63, 78)
local textColor3 = Color3.fromRGB(142, 149, 166)

function v7.Init(a23)
    --[[
      name: Init
      line: 191
      upvalues:
        v19 (copy, index: 1)
        players (copy, index: 2)
        guiService (copy, index: 3)
        userInputService (copy, index: 4)
        textColor3 (copy, index: 5)
        backgroundColor3 (copy, index: 6)
        Keybinds (copy, index: 7)
        v20 (copy, index: 8)
        v10 (copy, index: 9)
        runService (copy, index: 10)
    ]]
    local ui = a23.UI
    local theme = a23.Theme
    local state = a23.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local SettingsStore = require(script.Parent.Parent.SettingsStore)
    local v30 = ui.Window(
        {
            Name = "Settings",
            Title = "SETTINGS",
            Size = UDim2.fromOffset(v19.winW, 640),
            Parent = a23.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 201
                  upvalues:
                    a23 (copy, index: 1)
                ]]
                a23.MenuManager.Close("Settings")
            end)
        }
    )
    local content = v30.Content
    local v32 = {}
    local v33 = {}
    local v34 = {}
    local v35 = {}
    local selectedObject = nil
    local ui2 = nil
    local ui3 = nil
    local v39 = nil
    local v40 = nil
    local v41 = 640
    local v42 = v19
    local v43 = nil
    local timestamp = 0
    local v45 = false
    local count = 0
    local v47 = {}
    local v48 = {}
    local v49 = nil

    local function addNav(items, a52)
        --[[
          name: addNav
          line: 231
          upvalues:
            v47 (ref, index: 1)
        ]]
        table.insert(v47, {items = items, land = a52 or items[1]})

        for v53, v54 in items do
            pcall(
                function()
                    --[[
                      line: 234
                      upvalues:
                        v54 (copy, index: 1)
                        v53 (copy, index: 2)
                        items (copy, index: 3)
                    ]]
                    if v53 == 1 then
                        v54.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                    end

                    if v53 == #items then
                        v54.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
                    end
                end
            )
        end
    end

    local function leaveCost()
        --[[
          name: leaveCost
          line: 249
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

        local v62 = "You'll forfeit: it counts as a loss with no XP, and a bot takes your place."
        local number = tonumber(players.LocalPlayer:GetAttribute("Streak")) or 0

        if 2 <= number then
            v62 ..= string.format("\nYour 🔥 %d win streak ends.", number)
        end

        return v62, true
    end

    local v64 = nil

    local function closeConfirm()
        --[[
          name: closeConfirm
          line: 277
          upvalues:
            v64 (ref, index: 1)
        ]]
        if v64 then
            v64.layer.Visible = false
        end
    end

    local function openConfirm()
        --[[
          name: openConfirm
          line: 282
          upvalues:
            v64 (ref,  index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            theme (copy, index: 4)
            v30 (copy, index: 5)
            closeConfirm (copy, index: 6)
            fonts (copy, index: 7)
            a23 (copy, index: 8)
            leaveCost (copy, index: 9)
            guiService (copy, index: 10)
        ]]
        if not v64 then
            local newUi = ui.new
            local v68 = {Name = "LeaveConfirm", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 40, [1] = (ui.Corner((theme.Radius.Window
                or UDim.new(0, 18)))), Parent = v30.Holder}
            local ui2 = newUi("TextButton", v68)
            ui2.Activated:Connect(closeConfirm)
            local v70 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(470, 250), Radius = UDim.new(0, 16), Parent = ui2})
            ui.new("TextButton", {Name = "Sink", BackgroundTransparency = 1, Text = "", Selectable = false, ZIndex = 41, Size = UDim2.fromScale(1, 1), Parent = v70})

            pcall(
                function()
                    --[[
                      line: 308
                      upvalues:
                        v70 (copy, index: 1)
                    ]]
                    v70.SelectionGroup = true
                    v70.SelectionBehaviorUp, v70.SelectionBehaviorDown = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
                    v70.SelectionBehaviorLeft, v70.SelectionBehaviorRight = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
                end
            )

            ui.DisplayText({Name = "Title", Text = "LEAVE MATCH?", TextSize = 36, ZIndex = 42, Position = UDim2.fromOffset(0, 24), Size = UDim2.new(1, 0, 0, 40), TextColor3 = colors.Text, Parent = v70})

            v64 = {
                layer = ui2,
                card = v70,
                body = ui.new("TextLabel", {Name = "Body", Text = "", TextSize = 19, TextWrapped = true, ZIndex = 42, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 74), Size = UDim2.new(1, -56, 0, 70), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = v70}),
                stay = ui.Button({Name = "Stay", Text = "STAY", TextSize = 22, Style = "Dark", ZIndex = 43, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 28, 1, -24), Size = UDim2.fromOffset(196, 58), Parent = v70, OnClick = closeConfirm}),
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
                        Parent = v70,
                        OnClick = (function()
                            --[[
                              name: OnClick
                              line: 359
                              upvalues:
                                v64 (ref,  index: 1)
                                a23 (copy, index: 2)
                            ]]
                            if v64 then
                                v64.layer.Visible = false
                            end

                            a23.MenuManager.Close("Settings")
                            a23.QueueAction("LeaveMatch")
                        end)
                    }
                )
            }
        end

        local v71 = v64
        local text, v73 = leaveCost()
        v71.body.Text = text
        v71.body.TextColor3 = if v73 then colors.Text else colors.TextDim
        v71.layer.Visible = true
        ui.Enter(v71.card, Vector2.new(0, 16), 0, UDim2.fromScale(0.5, 0.5))

        if ui.Gamepad then
            guiService.SelectedObject = v71.stay.Instance
        end
    end

    local function showControls()
        --[[
          name: showControls
          line: 378
          upvalues:
            ui (copy, index: 1)
            a23 (copy, index: 2)
        ]]
        return ui.Touch and (a23.OpenTouchEditor ~= nil)
    end

    local function lastIsGamepad()
        --[[
          name: lastIsGamepad
          line: 381
          upvalues:
            ui (copy, index: 1)
        ]]
        return ui.Gamepad
    end

    local function showKeybinds()
        --[[
          name: showKeybinds
          line: 385
          upvalues:
            ui (copy, index: 1)
            userInputService (copy, index: 2)
        ]]
        return not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
    end

    local v77 = false

    local function showAssist()
        --[[
          name: showAssist
          line: 390
          upvalues:
            ui (copy, index: 1)
            v77 (ref,  index: 2)
        ]]
        return ui.Touch or ui.Gamepad or v77
    end

    local function modeKey()
        --[[
          name: modeKey
          line: 393
          upvalues:
            ui (copy, index: 1)
            a23 (copy, index: 2)
            userInputService (copy, index: 3)
            v77 (ref,  index: 4)
        ]]
        local v80 = ui.Compact and "c" or "d"
        local v81 = ui.Touch and a23.OpenTouchEditor ~= nil
        local v82 = v81 and "t" or ""
        local v83 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v84 = v83 and "k" or ""
        local v85 = ui.Touch or ui.Gamepad or v77
        local v86 = v85 and "a" or ""
        local v87 = ui.Gamepad and "p" or ""

        return v80 .. v82 .. v84 .. v86 .. v87
    end

    local selectionImageObject = ui.new("Frame", {Name = "SettingsSelection", Size = UDim2.fromScale(1, 1), ui.Corner(12), ui.Stroke(colors.Accent, 2, 0)})

    local function setHighlight(a90, backgroundTransparency)
        --[[
          name: setHighlight
          line: 407
          upvalues:
            ui (copy, index: 1)
            theme (copy, index: 2)
        ]]
        ui.Tween(a90, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
    end

    local v92 = nil

    local function hookRowFeedback(a94, a95)
        --[[
          name: hookRowFeedback
          line: 412
          upvalues:
            ui (copy, index: 1)
            theme (copy, index: 2)
            v92 (ref,  index: 3)
        ]]
        local v96 = false

        a94.MouseEnter:Connect(
            function()
                --[[
                  line: 414
                  upvalues:
                    ui (copy, index: 1)
                    v96 (ref,  index: 2)
                    a95 (copy, index: 3)
                    theme (copy, index: 4)
                ]]
                if not ui.Touch then
                    v96 = true
                    ui.Tween(a95, theme.Tween.Fast, {BackgroundTransparency = 0.955})
                end
            end
        )

        a94.MouseLeave:Connect(
            function()
                --[[
                  line: 420
                  upvalues:
                    v96 (ref,  index: 1)
                    a95 (copy, index: 2)
                    v92 (ref,  index: 3)
                    ui (copy, index: 4)
                    theme (copy, index: 5)
                ]]
                v96 = false
                local backgroundTransparency = v92 ~= a95 and 1 or 0.94
                ui.Tween(a95, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
            end
        )

        if a94:IsA("GuiButton") then
            a94.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 425
                      upvalues:
                        a95 (copy, index: 1)
                        ui (copy, index: 2)
                        theme (copy, index: 3)
                    ]]
                    local v98 = a95
                    ui.Tween(v98, theme.Tween.Fast, {BackgroundTransparency = 0.93})
                end
            )

            a94.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 428
                      upvalues:
                        a95 (copy, index: 1)
                        v96 (ref,  index: 2)
                        ui (copy, index: 3)
                        theme (copy, index: 4)
                    ]]
                    local backgroundTransparency = v96 and 0.955 or 1
                    ui.Tween(a95, theme.Tween.Fast, {BackgroundTransparency = backgroundTransparency})
                end
            )
        end
    end

    local function tick(a101)
        --[[
          name: tick
          line: 434
          upvalues:
            timestamp (ref,  index: 1)
            a23 (copy, index: 2)
        ]]
        if 0.06 < os.clock() - timestamp then
            timestamp = os.clock()
            a23.Sounds.Play("Tick", {volume = 0.2, pitch = (a101 * 0.6) + 0.8})
        end
    end

    local function setSlider(slider, a104)
        --[[
          name: setSlider
          line: 441
          upvalues:
            SettingsStore (copy, index: 1)
            tick (copy, index: 2)
        ]]
        local key = slider.key
        local range = SettingsStore.RANGES[key]

        if slider.round then
            a104 = math.floor(a104 + 0.5)
        elseif slider.step then
            a104 = math.floor((a104 / slider.step) + 0.5) * slider.step
        end

        SettingsStore.Set(key, a104, true)
        tick((SettingsStore.Get(key) - range[1]) / (range[2] - range[1]))
    end

    local function textBlock(parent, a109, a110)
        --[[
          name: textBlock
          line: 454
          upvalues:
            ui (copy, index: 1)
            v42 (ref,  index: 2)
            fonts (copy, index: 3)
            colors (copy, index: 4)
            textColor3 (copy, index: 5)
        ]]
        local parent2 = ui.new("Frame", {Name = "Text", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v42.pad, 0.5, 0), Size = UDim2.new(1, -(((v42.pad * 2) + a110) + 16), 0, v42.label + 4 + v42.desc), Parent = parent})
        local parent3 = ui.new("Frame", {Name = "Line", Size = UDim2.new(1, 0, 0, v42.label), (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})
        ui.new("TextLabel", {Name = "Label", LayoutOrder = 1, Text = a109.label, FontFace = fonts.Heavy, TextSize = v42.label, TextColor3 = colors.Text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Left, Parent = parent3})

        if a109.capAction then
            ui.ActionCap(a109.capAction, {LayoutOrder = 2, Height = v42.cap, TextSize = v42.cap - 8, Gamepad = a109.pad, Parent = parent3})
        elseif a109.cap then
            ui.KeyCap(a109.cap, {LayoutOrder = 2, Height = v42.cap, TextSize = v42.cap - 8, Gamepad = a109.pad, Parent = parent3})
        end

        ui.new("TextLabel", {Name = "Desc", Text = a109.desc, FontFace = fonts.SemiBold, TextSize = v42.desc, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(0, v42.label + 4), Size = UDim2.new(1, 0, 0, v42.desc), Parent = parent2})
    end

    local function rowBase(a114: string, parent, layoutOrder, item)
        --[[
          name: rowBase
          line: 499
          upvalues:
            ui (copy, index: 1)
            v42 (ref,  index: 2)
            colors (copy, index: 3)
            selectionImageObject (copy, index: 4)
            v35 (ref,  index: 5)
            addNav (copy, index: 6)
        ]]
        local newUi = ui.new
        local v119 = {Name = item.key or item.label, Size = UDim2.new(1, 0, 0, v42.rowH), LayoutOrder = layoutOrder, Parent = parent}
        local parent2 = newUi(a114, v119)

        if 1 < layoutOrder then
            ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v42.pad, 0), Size = UDim2.new(1, -v42.pad * 2, 0, 1), Parent = parent2})
        end

        local ui2 = ui.new("Frame", {Name = "Highlight", BackgroundColor3 = colors.White, BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, -8, 1, -8), (ui.Corner(9)), Parent = parent2})
        parent2.SelectionImageObject = selectionImageObject
        v35[parent2] = ui2
        addNav({parent2})

        return parent2, ui2
    end

    local function sliderRow(ui3, layoutOrder, item)
        --[[
          name: sliderRow
          line: 531
          upvalues:
            SettingsStore (copy, index: 1)
            v42 (ref,  index: 2)
            rowBase (copy, index: 3)
            textBlock (copy, index: 4)
            ui (copy, index: 5)
            fonts (copy, index: 6)
            colors (copy, index: 7)
            backgroundColor3 (copy, index: 8)
            theme (copy, index: 9)
            v34 (ref,  index: 10)
            hookRowFeedback (copy, index: 11)
            selectedObject (ref,  index: 12)
            v32 (ref,  index: 13)
            v43 (ref,  index: 14)
            ui2 (ref,  index: 15)
        ]]
        local key = item.key
        local range = SettingsStore.RANGES[key]
        local v128 = v42.trackW + 16 + v42.valueW
        local parent, v130 = rowBase("Frame", ui3, layoutOrder, item)
        textBlock(parent, item, v128)
        local parent2 = ui.new("Frame", {Name = "Control", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -v42.pad, 0, 0), Size = UDim2.new(0, v128, 1, 0), Parent = parent})
        local ui4 = ui.new("TextLabel", {Name = "Value", Text = "", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(v42.valueW, v42.value + 4), FontFace = fonts.Heavy, TextSize = v42.value, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent2})
        local ui5 = ui.new("Frame", {Name = "Track", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(v42.trackW, v42.trackH), BackgroundColor3 = backgroundColor3, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
        local ui6 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Accent, (ui.Corner(theme.Radius.Pill)), Parent = ui5})
        local knob = ui.new("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(v42.knob, v42.knob), BackgroundColor3 = colors.Bone, ZIndex = 2, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.AccentDark, 2, 0.1)), Parent = ui5})
        local ui7 = ui.new("TextButton", {Name = "Hit", ZIndex = 5, Selectable = false, Position = UDim2.fromOffset(-14, 0), Size = UDim2.new(1, 14 + v42.pad, 1, 0), Parent = parent2})
        parent.Selectable = true

        pcall(
            function()
                --[[
                  line: 594
                  upvalues:
                    parent (copy, index: 1)
                ]]
                parent.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                parent.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
            end
        )

        v34[parent] = item
        hookRowFeedback(ui7, v130)
        selectedObject = selectedObject or parent

        v32[key] = function(a137, a138)
            --[[
              line: 601
              upvalues:
                range (copy, index: 1)
                ui4 (copy, index: 2)
                item (copy, index: 3)
                ui6 (copy, index: 4)
                knob (copy, index: 5)
                ui (copy, index: 6)
                theme (copy, index: 7)
            ]]
            local clampedValue = math.clamp((a137 - range[1]) / (range[2] - range[1]), 0, 1)
            ui4.Text = item.fmt(a137)

            if item.tint then
                local v140 = item.tint(a137)
                ui4.TextColor3 = v140
                ui6.BackgroundColor3 = v140
            end

            if a138 then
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
                  line: 617
                  upvalues:
                    v43 (ref,  index: 1)
                    item (copy, index: 2)
                    ui5 (copy, index: 3)
                    knob (copy, index: 4)
                    ui2 (ref,  index: 5)
                    ui (copy, index: 6)
                    theme (copy, index: 7)
                ]]
                v43 = {item = item, track = ui5, knob = knob}

                if ui2 then
                    ui2.ScrollingEnabled = false
                end

                ui.Tween(ui.GetScaleObj(knob), theme.Tween.PopSmall, {Scale = 1.2})
            end
        )
    end

    local function sessionSwitch(a142)
        --[[
          name: sessionSwitch
          line: 627
          upvalues:
            a23 (copy, index: 1)
        ]]
        if a142 == "moveDebug" then
            return a23.MoveDebugShown, a23.MoveDebugToggle
        end

        if a142 == "bodySmoothing" then
            return a23.BodySmoothingOn, a23.BodySmoothingToggle
        end

        if a142 == "premiumTest" then
            return a23.PremiumTestOn, a23.PremiumTestToggle
        end

        return nil, nil
    end

    local function switchRow(ui2, layoutOrder, item)
        --[[
          name: switchRow
          line: 638
          upvalues:
            rowBase (copy, index: 1)
            ui (copy, index: 2)
            v42 (ref,  index: 3)
            textBlock (copy, index: 4)
            hookRowFeedback (copy, index: 5)
            selectedObject (ref,  index: 6)
            v32 (ref,  index: 7)
            a23 (copy, index: 8)
            SettingsStore (copy, index: 9)
            v33 (ref,  index: 10)
        ]]
        local key = item.key
        local parent, v149 = rowBase("TextButton", ui2, layoutOrder, item)
        local v150 = ui.Switch({Width = v42.switchW, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v42.pad, 0.5, 0), Parent = parent})
        textBlock(parent, item, v42.switchW)
        hookRowFeedback(parent, v149)
        selectedObject = selectedObject or parent

        v32[key] = function(a151, a152)
            --[[
              line: 651
              upvalues:
                item (copy, index: 1)
                key (copy, index: 2)
                a23 (copy, index: 3)
                v150 (copy, index: 4)
            ]]
            local v153

            if not item.session then
                v150:Set(0.5 <= a151, a152)
                return
            end

            local key2 = key

            if key2 == "moveDebug" then
                v153 = a23.MoveDebugShown
                local _ = a23.MoveDebugToggle
            elseif key2 == "bodySmoothing" then
                v153 = a23.BodySmoothingOn
                local _ = a23.BodySmoothingToggle
            elseif key2 == "premiumTest" then
                v153 = a23.PremiumTestOn
                local _ = a23.PremiumTestToggle
            else
                v153 = nil
            end

            local v158 = v153 ~= nil and v153() == true
            v150:Set(v158, a152)
        end

        local function flip()
            --[[
              name: flip
              line: 659
              upvalues:
                item (copy, index: 1)
                key (copy, index: 2)
                a23 (copy, index: 3)
                v150 (copy, index: 4)
                SettingsStore (copy, index: 5)
            ]]
            if not item.session then
                local pitch
                local v161 = SettingsStore.Get(key) < 0.5
                local set = SettingsStore.Set
                local v163 = v161 and 1 or 0
                set(key, v163, true)
                local play = a23.Sounds.Play
                local v165 = {}

                if v161 then
                    pitch = 1.08
                else
                    pitch = 0.94
                end

                v165.pitch = pitch
                play("Click", v165)

                return
            end

            local v166, v167
            local pitch
            local key2 = key

            if key2 == "moveDebug" then
                v167 = a23.MoveDebugShown
                v166 = a23.MoveDebugToggle
            elseif key2 == "bodySmoothing" then
                v167 = a23.BodySmoothingOn
                v166 = a23.BodySmoothingToggle
            elseif key2 == "premiumTest" then
                v167 = a23.PremiumTestOn
                v166 = a23.PremiumTestToggle
            else
                v166, v167 = nil, nil
            end

            if v166 then
                v166()
            end

            local v170 = false

            if v167 == nil then
                v170 = a23
            else
                v170 = v167() == true
                v170 = a23
            end

            v150:Set(v170, false)
            local play = v170.Sounds.Play
            local v172 = {}

            if v170 then
                pitch = 1.08
            else
                pitch = 0.94
            end

            v172.pitch = pitch
            play("Click", v172)
        end

        v33[key] = flip
        parent.Activated:Connect(flip)
    end

    local function actionRow(ui2, layoutOrder, item)
        --[[
          name: actionRow
          line: 678
          upvalues:
            rowBase (copy, index: 1)
            ui (copy, index: 2)
            v42 (ref,  index: 3)
            fonts (copy, index: 4)
            colors (copy, index: 5)
            textBlock (copy, index: 6)
            hookRowFeedback (copy, index: 7)
            selectedObject (ref,  index: 8)
            a23 (copy, index: 9)
        ]]
        local parent, v178 = rowBase("TextButton", ui2, layoutOrder, item)
        local v179 = item.button and 120 or 90
        local parent2 = ui.new("Frame", {Name = "Edit", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v42.pad, 0.5, 0), Size = UDim2.fromOffset(v179, v42.label + 8), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent})
        ui.new("TextLabel", {Name = "Text", LayoutOrder = 1, Text = item.button or "EDIT", FontFace = fonts.Heavy, TextSize = v42.value, TextColor3 = colors.Accent, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), Parent = parent2})
        ui.Icon("chevRight", v42.value, colors.Accent, {LayoutOrder = 2, Parent = parent2})
        textBlock(parent, item, v179)
        hookRowFeedback(parent, v178)
        selectedObject = selectedObject or parent

        parent.Activated:Connect(
            function()
                --[[
                  line: 704
                  upvalues:
                    a23 (copy, index: 1)
                    item (copy, index: 2)
                ]]
                a23.Sounds.Play("Click")

                if item.run ~= "replayNewPlayer" and item.run ~= "replayFullHub" then
                    if item.run == "showNews" then
                        a23.MenuManager.Open("News")
                        return
                    end

                    if item.run == "showTrailer" then
                        a23.MenuManager.Open("Trailer")
                        return
                    end

                    if a23.OpenTouchEditor then
                        a23.OpenTouchEditor()
                    end

                    return
                end

                if a23.ReplayNewPlayer then
                    task.spawn(a23.ReplayNewPlayer, item.run == "replayFullHub")
                end
            end
        )
    end

    local v181 = {}
    local v182 = nil

    for _, action in Keybinds.ACTIONS do
        if action.group ~= "items" or action.max ~= 1 then
            table.insert(v181, {items = false, label = action.label, ids = {action.id}})
        else
            if not v182 then
                v182 = {label = "ITEMS", items = true, ids = {}}
                table.insert(v181, v182)
            end

            table.insert(v182.ids, action.id)
        end
    end

    local v185 = {}
    local v186 = nil
    local ui4 = nil
    local count2 = 0
    local void = colors.Void
    local ui5 = nil

    local function paintChip(a192)
        --[[
          name: paintChip
          line: 746
          upvalues:
            Keybinds (copy, index: 1)
            colors (copy, index: 2)
            ui5 (ref,  index: 3)
        ]]
        local v193 = Keybinds.Get(a192.id)
        local v194 = v193[a192.slot]
        a192.label.Text = not v194 and "—"
            or (if a192.items then Keybinds.CapFor(v194) or "?" else Keybinds.Display(v194))
        a192.label.TextColor3 = if v194 then colors.Text else colors.TextMuted
        a192.button.BackgroundTransparency = v194 and 0.35 or 0.72

        if ui5 ~= a192.button then
            a192.stroke.Color = colors.Stroke
            a192.stroke.Transparency = v194 and 0.8 or 0.9
        end
    end

    local function paintKeybinds()
        --[[
          name: paintKeybinds
          line: 756
          upvalues:
            v185 (ref,  index: 1)
            paintChip (copy, index: 2)
            v186 (ref,  index: 3)
            Keybinds (copy, index: 4)
        ]]
        for _, v197 in v185 do
            for _, v199 in v197 do
                paintChip(v199)
            end
        end

        if v186 then
            v186:SetEnabled(not Keybinds.AllDefault())
        end
    end

    local function flashChips(a201)
        --[[
          name: flashChips
          line: 766
          upvalues:
            v185 (ref,  index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
            void (copy, index: 4)
            paintChip (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local v202 = v185[a201] or {}

        for _, v204 in v202 do
            v204.button.BackgroundColor3 = colors.AccentDark
            v204.button.BackgroundTransparency = 0.05
            ui.Tween(v204.button, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = void})

            task.delay(
                0.7,
                function()
                    --[[
                      line: 771
                      upvalues:
                        v204 (copy, index: 1)
                        paintChip (copy, index: 2)
                    ]]
                    if v204.button.Parent then
                        paintChip(v204)
                    end
                end
            )

            ui.Pop(v204.button, 0.25, theme.Tween.PopSmall)
        end
    end

    local function notice(text)
        --[[
          name: notice
          line: 779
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
        local v208 = count2
        ui2.Text = text
        ui2.TextTransparency = 0

        task.delay(
            4,
            function()
                --[[
                  line: 788
                  upvalues:
                    v208 (copy, index: 1)
                    count2 (ref,  index: 2)
                    ui2 (copy, index: 3)
                    ui (copy, index: 4)
                    theme (copy, index: 5)
                ]]
                if v208 == count2 and ui2.Parent then
                    ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                end
            end
        )
    end

    local function actionLabel(a210)
        --[[
          name: actionLabel
          line: 794
          upvalues:
            Keybinds (copy, index: 1)
        ]]
        return if const v211 = Keybinds.Action(a210) then v211.label else a210
    end

    local v212 = nil
    local v213 = nil
    local count3 = 0
    local sel = nil
    local v216 = 0

    local function releaseSink()
        --[[
          name: releaseSink
          line: 816
          upvalues:
            v212 (ref, index: 1)
        ]]
        local v218 = v212

        if v218 and v218.box:IsFocused() then
            v218.box:ReleaseFocus()
        end
    end

    local function closeCapture()
        --[[
          name: closeCapture
          line: 822
          upvalues:
            v213 (ref,  index: 1)
            count3 (ref,  index: 2)
            a23 (copy, index: 3)
            v212 (ref,  index: 4)
            v216 (ref,  index: 5)
            sel (ref,  index: 6)
            v30 (copy, index: 7)
            ui (copy, index: 8)
            guiService (copy, index: 9)
        ]]
        local v220 = v213
        v213 = nil
        count3 += 1
        a23.PadCapturing = false

        if v212 then
            v212.layer.Visible = false
        end

        local v221 = v212

        if v221 and v221.box:IsFocused() then
            v221.box:ReleaseFocus()
        end

        if v220 and v220.pad then
            v216 = os.clock() + 0.25
            local sel2 = v220.sel
            sel = sel2

            if sel2 and v30.IsOpen and ui.Gamepad and sel2.Parent and guiService.SelectedObject == nil then
                guiService.SelectedObject = sel2
            end
        end
    end

    local function padIdle()
        --[[
          name: padIdle
          line: 841
          upvalues:
            v212 (ref,  index: 1)
            v213 (ref,  index: 2)
            colors (copy, index: 3)
        ]]
        local v224 = v212
        local pad = v213 ~= nil and v213.pad == true
        v224.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v224.line1.TextColor3 = colors.Text
        v224.line2.Text = "or click here with a mouse button"
        v224.line2.Visible = not pad
        v224.holdHint.Visible = pad
        v224.padStroke.Color = colors.Accent
    end

    local function refuse(text)
        --[[
          name: refuse
          line: 851
          upvalues:
            v212 (ref,  index: 1)
            count3 (ref,  index: 2)
            v213 (ref,  index: 3)
            colors (copy, index: 4)
            ui (copy, index: 5)
            a23 (copy, index: 6)
        ]]
        local v228 = v212
        count3 += 1
        local v229 = count3
        local pad = v213 ~= nil and v213.pad == true
        v228.line1.Text = string.upper(text)
        v228.line1.TextColor3 = colors.Danger
        v228.line2.Text = pad and "Pick another button" or "Pick another key"
        v228.line2.Visible = true
        v228.holdHint.Visible = false
        v228.padStroke.Color = colors.Danger
        ui.Shake(v228.pad, 6)
        a23.Sounds.Play("Error")

        task.delay(
            1.8,
            function()
                --[[
                  line: 864
                  upvalues:
                    v229 (copy, index: 1)
                    count3 (ref,  index: 2)
                    v213 (ref,  index: 3)
                    v212 (ref,  index: 4)
                    colors (copy, index: 5)
                ]]
                if v229 == count3 and v213 then
                    local v231 = v212
                    local pad = v213 ~= nil and v213.pad == true
                    v231.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
                    v231.line1.TextColor3 = colors.Text
                    v231.line2.Text = "or click here with a mouse button"
                    v231.line2.Visible = not pad
                    v231.holdHint.Visible = pad
                    v231.padStroke.Color = colors.Accent
                end
            end
        )
    end

    local function commit(name: string)
        --[[
          name: commit
          line: 870
          upvalues:
            v213 (ref,  index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            a23 (copy, index: 4)
            SettingsStore (copy, index: 5)
            flashChips (copy, index: 6)
            ui4 (ref,  index: 7)
            count2 (ref,  index: 8)
            ui (copy, index: 9)
            theme (copy, index: 10)
        ]]
        local v235 = v213
        if not v235 then
            return
        end

        closeCapture()
        local v236, v237, v238 = Keybinds.Assign(v235.id, v235.slot, name)

        if #v236 == 0 then
            a23.Sounds.Play("Click")
            return
        end

        SettingsStore.SaveKeybinds(v236)
        a23.Sounds.Play("Select")
        flashChips(v235.id)

        if v237 then
            flashChips(v237)
            local v239 = v238 or {}

            if #v239 == 0 then
                local stringFormat = string.format
                local v242 = if const v241 = Keybinds.Action(v237) then v241.label else v237
                local text = stringFormat("%s IS NOW UNBOUND", v242)
                local ui2 = ui4
                if not ui2 then
                    return
                end

                count2 += 1
                local v245 = count2
                ui2.Text = text
                ui2.TextTransparency = 0

                task.delay(
                    4,
                    function()
                        --[[
                          line: 788
                          upvalues:
                            v245 (copy, index: 1)
                            count2 (ref,  index: 2)
                            ui2 (copy, index: 3)
                            ui (copy, index: 4)
                            theme (copy, index: 5)
                        ]]
                        if v245 == count2 and ui2.Parent then
                            ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                        end
                    end
                )

                return
            end

            local stringFormat = string.format
            local v248 = if const v247 = Keybinds.Action(v237) then v247.label else v237
            local text = stringFormat("SWAPPED · %s NOW USES %s", v248, Keybinds.Display(v239[1]))
            local ui3 = ui4
            if not ui3 then
                return
            end

            count2 += 1
            local v251 = count2
            ui3.Text = text
            ui3.TextTransparency = 0

            task.delay(
                4,
                function()
                    --[[
                      line: 788
                      upvalues:
                        v251 (copy, index: 1)
                        count2 (ref,  index: 2)
                        ui3 (copy, index: 3)
                        ui (copy, index: 4)
                        theme (copy, index: 5)
                    ]]
                    if v251 == count2 and ui3.Parent then
                        ui.Tween(ui3, theme.Tween.Smooth, {TextTransparency = 1})
                    end
                end
            )
        end
    end

    local function buildCapture()
        --[[
          name: buildCapture
          line: 894
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
            v30 (copy, index: 4)
            closeCapture (copy, index: 5)
            fonts (copy, index: 6)
            v213 (ref,  index: 7)
            Keybinds (copy, index: 8)
            SettingsStore (copy, index: 9)
            flashChips (copy, index: 10)
        ]]
        local newUi = ui.new
        local v254 = {Name = "KeyCapture", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 50, [1] = (ui.Corner((theme.Radius.Window
            or UDim.new(0, 18)))), Parent = v30.Holder}
        local ui2 = newUi("TextButton", v254)
        ui2.Activated:Connect(closeCapture)
        local v256 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(480, 330), Radius = UDim.new(0, 16), Parent = ui2})
        ui.new("TextButton", {Name = "Sink", BackgroundTransparency = 1, Text = "", Selectable = false, ZIndex = 51, Size = UDim2.fromScale(1, 1), Parent = v256})
        local eyebrow = ui.new("TextLabel", {Name = "Eyebrow", Text = "REBIND", TextSize = 15, ZIndex = 52, Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Parent = v256})
        local title = ui.DisplayText({Name = "Title", Text = "", TextSize = 34, ZIndex = 52, Position = UDim2.fromOffset(0, 42), Size = UDim2.new(1, 0, 0, 38), TextColor3 = colors.Text, Parent = v256})
        local now = ui.new("TextLabel", {Name = "Now", Text = "", TextSize = 16, RichText = true, ZIndex = 52, Position = UDim2.fromOffset(0, 82), Size = UDim2.new(1, 0, 0, 20), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = v256})
        local ui3 = ui.new("Frame", {Name = "NowPad", Position = UDim2.fromOffset(0, 80), Size = UDim2.new(1, 0, 0, 24), Visible = false, (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v256})
        ui.new("TextLabel", {Name = "Label", Text = "NOW", TextSize = 16, LayoutOrder = 1, ZIndex = 52, FontFace = fonts.Bold, TextColor3 = colors.TextDim, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), Parent = ui3})
        local nowCap = ui.PadCap(Enum.KeyCode.ButtonA, {Height = 24, LayoutOrder = 2, ZIndex = 52, Parent = ui3})
        local ui4 = ui.new("Frame", {Name = "Pad", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 114), Size = UDim2.new(1, -56, 0, 112), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.4, ZIndex = 52, (ui.Corner(14)), Parent = v256})
        local padStroke = ui.Stroke(colors.Accent, 2, 0.1)
        padStroke.Parent = ui4
        local v264 = ui.DisplayText({Name = "Line1", Text = "PRESS A KEY", TextSize = 28, TextScaled = true, ZIndex = 53, Position = UDim2.fromOffset(12, 26), Size = UDim2.new(1, -24, 0, 32), TextColor3 = colors.Text, Parent = ui4})
        ui.new("UITextSizeConstraint", {MaxTextSize = 28, MinTextSize = 12, Parent = v264})
        local line2 = ui.new("TextLabel", {Name = "Line2", Text = "", TextSize = 17, ZIndex = 53, Position = UDim2.fromOffset(12, 64), Size = UDim2.new(1, -24, 0, 20), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "HoldHint", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 62), Size = UDim2.new(1, -24, 0, 26), Visible = false, (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui4})

        local function hintText(text: string, layoutOrder: number)
            --[[
              name: hintText
              line: 1020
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
                Parent = v256,
                OnClick = (function()
                    --[[
                      name: OnClick
                      line: 1067
                      upvalues:
                        v213 (ref,  index: 1)
                        closeCapture (copy, index: 2)
                        Keybinds (copy, index: 3)
                        SettingsStore (copy, index: 4)
                        flashChips (copy, index: 5)
                    ]]
                    local v274 = v213
                    if not v274 then
                        return
                    end

                    closeCapture()
                    local v275 = Keybinds.Get(v274.id)

                    if v275[v274.slot] then
                        Keybinds.Clear(v274.id, v274.slot)
                        SettingsStore.SaveKeybinds({v274.id})
                        flashChips(v274.id)
                    end
                end)
            }
        )

        local cancel = ui.Button({Name = "Cancel", Text = "CANCEL", TextSize = 20, Style = "Dark", ZIndex = 53, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -28, 1, -24), Size = UDim2.fromOffset(200, 54), Parent = v256, OnClick = closeCapture})
        local box = ui.new("TextBox", {Name = "KeySink", BackgroundTransparency = 1, TextTransparency = 1, Text = "", ClearTextOnFocus = true, Selectable = false, ZIndex = 50, Size = UDim2.fromOffset(1, 1), Parent = ui2})
        box.FocusLost:Connect(
            function()
                --[[
                  line: 1105
                  upvalues:
                    v213 (ref,  index: 1)
                    ui2 (copy, index: 2)
                    box (copy, index: 3)
                ]]
                task.defer(
                    function()
                        --[[
                          line: 1106
                          upvalues:
                            v213 (ref,  index: 1)
                            ui2 (copy, index: 2)
                            box (copy, index: 3)
                        ]]
                        if v213 and not v213.pad and ui2.Visible and not box:IsFocused() then
                            box:CaptureFocus()
                        end
                    end
                )
            end
        )

        box:GetPropertyChangedSignal("Text"):Connect(
            function()
                --[[
                  line: 1112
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
                  line: 1117
                  upvalues:
                    ui2 (copy, index: 1)
                    v213 (ref,  index: 2)
                    padStroke (copy, index: 3)
                ]]
                if ui2.Visible and v213 then
                    padStroke.Transparency = (((math.sin(os.clock() * 5) * 0.5) + 0.5) * 0.35) + 0.15
                end
            end
        )

        return {layer = ui2, card = v256, eyebrow = eyebrow, title = title, now = now, pad = ui4, padStroke = padStroke, line1 = v264, line2 = line2, clear = clear, cancel = cancel, box = box, nowPad = ui3, nowCap = nowCap, holdHint = ui5, holdCap = holdCap, hold = ui6, holdFill = holdFill}
    end

    local function openCapture(id, a280)
        --[[
          name: openCapture
          line: 1128
          upvalues:
            v212 (ref,  index: 1)
            buildCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            v213 (ref,  index: 4)
            count3 (ref,  index: 5)
            a23 (copy, index: 6)
            colors (copy, index: 7)
            ui (copy, index: 8)
        ]]
        local text
        v212 = v212 or buildCapture()
        local v282 = v212
        local v283 = Keybinds.Get(id)
        local slot = math.clamp(a280, 1, #v283 + 1)
        v213 = {id = id, slot = slot, at = os.clock()}
        count3 += 1
        local v285 = Keybinds.Action(id)
        local eyebrow = v282.eyebrow

        if not (1 < slot) then
            text = "REBIND"
        else
            text = "SECOND KEY FOR"
        end

        eyebrow.Text = text
        v282.title.Text = if v285 then v285.label else id
        local v287 = v283[slot]
        local rich = a23.Loc.Rich
        local now = v282.now
        local v290 = not v287 and "NOT BOUND"
            or string.format("NOW  <font color=\"#FFFFFF\">%s</font>", Keybinds.Display(v287))
        rich(now, v290)
        v282.now.Visible = true
        v282.nowPad.Visible = false
        v282.hold.Visible = false
        v282.cancel.Instance.Visible = true
        v282.card.Size = UDim2.fromOffset(480, 330)
        local v291 = v212
        local pad = v213 ~= nil and v213.pad == true
        v291.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v291.line1.TextColor3 = colors.Text
        v291.line2.Text = "or click here with a mouse button"
        v291.line2.Visible = not pad
        v291.holdHint.Visible = pad
        v291.padStroke.Color = colors.Accent
        local visible = v287 ~= nil
        v282.clear.Instance.Visible = visible
        v282.cancel.Instance.AnchorPoint = if visible then Vector2.new(1, 1) else Vector2.new(0.5, 1)
        v282.cancel.Instance.Position = if visible then UDim2.new(1, -28, 1, -24) else UDim2.new(0.5, 0, 1, -24)
        v282.layer.Visible = true
        ui.Enter(v282.card, Vector2.new(0, 14), 0, UDim2.fromScale(0.5, 0.5))
        a23.Sounds.Play("Click")

        task.defer(
            function()
                --[[
                  line: 1155
                  upvalues:
                    v213 (ref,  index: 1)
                    v282 (copy, index: 2)
                ]]
                if v213 and not v282.box:IsFocused() then
                    v282.box:CaptureFocus()
                end
            end
        )
    end

    local function inside(a295, vector2: Vector2)
        --[[
          name: inside
          line: 1161
        ]]
        if not a295.Visible then
            return false
        end

        local absolutePosition = a295.AbsolutePosition
        local absoluteSize = a295.AbsoluteSize
        local v299 = false
        local x = vector2.X

        if absolutePosition.X <= x then
            v299 = false
            local y = vector2.Y

            if absolutePosition.Y <= y then
                return vector2.X <= absolutePosition.X + absoluteSize.X
                    and vector2.Y <= absolutePosition.Y + absoluteSize.Y
            end
        end

        return v299
    end

    userInputService.InputBegan:Connect(
        function(input: InputObject)
            --[[
              line: 1168
              upvalues:
                v212 (ref,  index: 1)
                v213 (ref,  index: 2)
                Keybinds (copy, index: 3)
                commit (copy, index: 4)
                refuse (copy, index: 5)
                closeCapture (copy, index: 6)
                inside (copy, index: 7)
            ]]
            local v303 = v212

            if not v213 or not v303 or v213.pad then
                return
            end

            local userInputType = input.UserInputType

            if userInputType == Enum.UserInputType.Keyboard then
                if input.KeyCode == Enum.KeyCode.Unknown then
                    return
                end

                local name = input.KeyCode.Name
                local v306, v307 = Keybinds.Bindable(name)
                if v306 then
                    commit(name)
                    return
                end

                refuse((v307 or "That key can't be used"))

                return
            end

            if userInputType == Enum.UserInputType.MouseButton1
                or userInputType == Enum.UserInputType.MouseButton2
                or userInputType == Enum.UserInputType.MouseButton3
            then
                local vector2 = Vector2.new(input.Position.X, input.Position.Y)

                if inside(v303.pad, vector2) then
                    commit(userInputType.Name)
                    return
                end

                if inside(v303.card, vector2) then
                    return
                end

                if userInputType ~= Enum.UserInputType.MouseButton1 then
                    closeCapture()
                end
            end
        end
    )

    local function keyChip(parent, id, slot: number, a313, items: boolean, layoutOrder)
        --[[
          name: keyChip
          line: 1198
          upvalues:
            ui (copy, index: 1)
            v42 (ref,  index: 2)
            void (copy, index: 3)
            colors (copy, index: 4)
            fonts (copy, index: 5)
            ui5 (ref,  index: 6)
            theme (copy, index: 7)
            Keybinds (copy, index: 8)
            openCapture (copy, index: 9)
            v185 (ref,  index: 10)
            paintChip (copy, index: 11)
        ]]
        local ui2 = ui.new("TextButton", {Name = id .. "_" .. slot, Size = UDim2.fromOffset(a313, v42.chipH), BackgroundColor3 = void, BackgroundTransparency = 0.35, AutoButtonColor = false, Text = "", Selectable = false, LayoutOrder = layoutOrder, (ui.Corner(8)), Parent = parent})
        local stroke = ui.Stroke(colors.Stroke, 1, 0.8)
        stroke.Parent = ui2
        local ui3 = ui.new("TextLabel", {Name = "Key", AutoLocalize = false, Text = "", TextScaled = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 0, v42.chipText + 2), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = ui2})
        ui.new("UITextSizeConstraint", {MinTextSize = 9, MaxTextSize = v42.chipText, Parent = ui3})
        local v319 = {button = ui2, label = ui3, stroke = stroke, id = id, slot = slot, items = items}

        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 1227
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
                  line: 1231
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
                local v323 = {Color = colors.Stroke}

                if Keybinds.Get(id)[slot] then
                    transparency = 0.8
                else
                    transparency = 0.9
                end

                v323.Transparency = transparency
                tween(stroke, fast, v323)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 1237
                  upvalues:
                    openCapture (copy, index: 1)
                    id (copy, index: 2)
                    slot (copy, index: 3)
                ]]
                openCapture(id, slot)
            end
        )
        local v324 = v185
        local v325 = v185[id] or {}
        v324[id] = v325
        table.insert(v185[id], v319)
        paintChip(v319)

        return v319
    end

    local function keybindSection(parent, layoutOrder: number)
        --[[
          name: keybindSection
          line: 1246
          upvalues:
            v185 (ref,  index: 1)
            v42 (ref,  index: 2)
            v181 (copy, index: 3)
            ui (copy, index: 4)
            v186 (ref,  index: 5)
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
        v185 = {}
        local kbHeader = v42.kbHeader
        local v332 = #v181 * v42.kbRowH
        local parent2 = ui.new("Frame", {Name = "KEYBINDS", Size = UDim2.new(1, 0, 0, (kbHeader + v42.titleGap) + v332), LayoutOrder = layoutOrder, Parent = parent})
        local v334 = v42.title + 8
        ui.SectionTitle("CONTROLS", {Position = UDim2.fromOffset(0, kbHeader - v334), Size = UDim2.new(1, 0, 0, v334), TextSize = v42.title, Parent = parent2})
        local button = ui.Button
        local v336 = {Name = "ResetKeys", Text = "RESET TO DEFAULTS", Style = "Dark", Radius = 9}

        if ui.Compact then
            textSize = 16
        else
            textSize = 14
        end

        v336.TextSize = textSize
        v336.AnchorPoint = Vector2.new(1, 1)
        v336.Position = UDim2.new(1, 0, 0, kbHeader)
        local udim2FromOffset = UDim2.fromOffset
        local v338 = ui.Compact and 214 or 186
        v336.Size = udim2FromOffset(v338, kbHeader - 2)
        v336.Parent = parent2

        function v336.OnClick()
            --[[
              name: OnClick
              line: 1273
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
            local v339 = Keybinds.ResetAll()

            if 0 < #v339 then
                SettingsStore.SaveKeybinds(v339)

                for _, v341 in v339 do
                    flashChips(v341)
                end

                local ui2 = ui4
                if not ui2 then
                    return
                end

                count2 += 1
                local v343 = count2
                ui2.Text = "EVERY KEY IS BACK TO ITS DEFAULT"
                ui2.TextTransparency = 0

                task.delay(
                    4,
                    function()
                        --[[
                          line: 788
                          upvalues:
                            v343 (copy, index: 1)
                            count2 (ref,  index: 2)
                            ui2 (copy, index: 3)
                            ui (copy, index: 4)
                            theme (copy, index: 5)
                        ]]
                        if v343 == count2 and ui2.Parent then
                            ui.Tween(ui2, theme.Tween.Smooth, {TextTransparency = 1})
                        end
                    end
                )
            end
        end

        v186 = button(v336)
        local newUi = ui.new
        local v345 = "TextLabel"
        local v346 = {Name = "Notice", Text = "", TextTransparency = 1, AnchorPoint = Vector2.new(1, 1)}
        local newUDim2 = UDim2.new
        local v348 = ui.Compact and 214 or 186
        v346.Position = newUDim2(1, -(v348 + 12), 0, kbHeader - 4)
        newUDim2 = UDim2.new
        local v349 = ui.Compact and 214 or 186
        v346.Size = newUDim2(1, -((v349 + 12) + 150), 0, v334)
        v346.FontFace = fonts.Heavy

        if ui.Compact then
            colors2 = 15
            colors2 = colors
        else
            colors2 = 13
            colors2 = colors
        end

        v346.TextSize = colors2
        v346.TextColor3 = colors2.Warning
        v346.TextXAlignment = Enum.TextXAlignment.Right
        v346.TextTruncate = Enum.TextTruncate.AtEnd
        v346.Parent = parent2
        ui4 = newUi(v345, v346)
        local parent3 = ui.new("Frame", {Name = "Card", Position = UDim2.fromOffset(0, kbHeader + v42.titleGap), Size = UDim2.new(1, 0, 0, v332), BackgroundColor3 = colors2.PanelHi, BackgroundTransparency = 0.3, ui.Corner(12), ui.Stroke(colors2.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0)), Parent = parent2})
        local v351 = v42.chipW * 2 + v42.chipGap

        for layoutOrder2, v353 in v181 do
            local parent4 = ui.new("Frame", {Name = v353.ids[1], Size = UDim2.new(1, 0, 0, v42.kbRowH), LayoutOrder = layoutOrder2, Parent = parent3})

            if 1 < layoutOrder2 then
                ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v42.pad, 0), Size = UDim2.new(1, -v42.pad * 2, 0, 1), Parent = parent4})
            end

            ui.new("TextLabel", {Name = "Label", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, v42.pad, 0.5, 0), Size = UDim2.new(1, -(((v42.pad * 2) + v351) + 12), 0, v42.label + 4), Text = v353.label, FontFace = fonts.Heavy, TextSize = v42.label, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent4})
            local newUi2 = ui.new
            local v356 = {Name = "Keys", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v42.pad, 0.5, 0), Size = UDim2.fromOffset(v351, v42.chipH)}
            local list = ui.List
            local horizontal = Enum.FillDirection.Horizontal
            local v359 = if v353.items then v42.itemGap else v42.chipGap
            v356[1] = (list(horizontal, v359, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center))
            v356.Parent = parent4
            local ui2 = newUi2("Frame", v356)

            if v353.items then
                local idsLength = #v353.ids
                local flooredValue = math.floor((v351 - ((idsLength - 1) * v42.itemGap)) / idsLength)

                for layoutOrder3, id in v353.ids do
                    keyChip(ui2, id, 1, flooredValue, true, layoutOrder3)
                end
            else
                local v365 = Keybinds.Action(v353.ids[1])

                for index = 1, v365.max do
                    keyChip(ui2, v365.id, index, v42.chipW, false, index)
                end
            end
        end

        paintKeybinds()

        return parent2
    end

    Keybinds.Changed:Connect(paintKeybinds)
    local v367 = {}
    local v368 = {}
    local v369 = nil
    local ui6 = nil
    local ui7 = nil
    local v372 = nil
    local count4 = 0
    local selectionImageObject2 = ui.new("Frame", {Name = "ChipSelection", Position = UDim2.fromOffset(-4, -4), Size = UDim2.new(1, 8, 1, 8), BackgroundTransparency = 1, ui.Corner(12), ui.Stroke(colors.Accent, 2, 0)})

    local function padCode(key)
        --[[
          name: padCode
          line: 1387
        ]]
        if not key then
            return nil
        end

        local success, result = pcall(
            function()
                --[[
                  line: 1391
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

    local function padLabel(a380)
        --[[
          name: padLabel
          line: 1396
          upvalues:
            Keybinds (copy, index: 1)
        ]]
        return if const v381 = Keybinds.PadAction(a380) then v381.label else a380
    end

    local function paintPadChip(a383)
        --[[
          name: paintPadChip
          line: 1400
          upvalues:
            Keybinds (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local result
        local v385 = Keybinds.PadGet(a383.id)
        local v386 = v385[a383.slot]
        local setCapPad = ui.SetCapPad
        local cap = a383.cap

        if v386 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1391
                      upvalues:
                        v386 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v386]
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
        a383.dash.Visible = v386 == nil
        a383.button.BackgroundTransparency = v386 and 0.35 or 0.72
        a383.stroke.Transparency = v386 and 0.8 or 0.9
    end

    local function firstPadChip()
        --[[
          name: firstPadChip
          line: 1407
          upvalues:
            Keybinds (copy, index: 1)
            v367 (ref,  index: 2)
        ]]
        local padAction = Keybinds.PAD_ACTIONS[1]
        local v393 = padAction and v367[padAction.id]

        if v393 and 0 < #v393 then
            return v393[#v393].button
        end

        return nil
    end

    local function paintPadBinds()
        --[[
          name: paintPadBinds
          line: 1412
          upvalues:
            v367 (ref,  index: 1)
            Keybinds (copy, index: 2)
            ui (copy, index: 3)
            v369 (ref,  index: 4)
            guiService (copy, index: 5)
            selectedObject (ref,  index: 6)
        ]]
        for _, v396 in v367 do
            for _, v398 in v396 do
                local result
                local v400 = Keybinds.PadGet(v398.id)
                local v401 = v400[v398.slot]
                local setCapPad = ui.SetCapPad
                local cap = v398.cap

                if v401 then
                    local success, result2 = pcall(
                        function()
                            --[[
                              line: 1391
                              upvalues:
                                v401 (copy, index: 1)
                            ]]
                            return Enum.KeyCode[v401]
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
                v398.dash.Visible = v401 == nil
                v398.button.BackgroundTransparency = v401 and 0.35 or 0.72
                v398.stroke.Transparency = v401 and 0.8 or 0.9
            end
        end

        if v369 then
            local enabled = not Keybinds.PadAllDefault()
            v369:SetEnabled(enabled)
            v369.Instance.Selectable = enabled

            if not enabled and guiService.SelectedObject == v369.Instance then
                local padAction = Keybinds.PAD_ACTIONS[1]
                local v408 = padAction and v367[padAction.id]
                local v409 = if v408 and 0 < #v408 then v408[#v408].button else nil
                guiService.SelectedObject = v409 or selectedObject
            end
        end
    end

    local function flashPadChips(a411)
        --[[
          name: flashPadChips
          line: 1428
          upvalues:
            v367 (ref,  index: 1)
            colors (copy, index: 2)
            ui (copy, index: 3)
            void (copy, index: 4)
            Keybinds (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local v412 = v367[a411] or {}

        for _, v414 in v412 do
            v414.button.BackgroundColor3 = colors.AccentDark
            v414.button.BackgroundTransparency = 0.05
            ui.Tween(v414.button, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = void})

            task.delay(
                0.7,
                function()
                    --[[
                      line: 1433
                      upvalues:
                        v414 (copy, index: 1)
                        Keybinds (copy, index: 2)
                        ui (copy, index: 3)
                    ]]
                    if v414.button.Parent then
                        local result
                        local v416 = v414
                        local v417 = Keybinds.PadGet(v416.id)
                        local v418 = v417[v416.slot]
                        local setCapPad = ui.SetCapPad
                        local cap = v416.cap

                        if v418 then
                            local success, result2 = pcall(
                                function()
                                    --[[
                                      line: 1391
                                      upvalues:
                                        v418 (copy, index: 1)
                                    ]]
                                    return Enum.KeyCode[v418]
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
                        v416.dash.Visible = v418 == nil
                        v416.button.BackgroundTransparency = v418 and 0.35 or 0.72
                        v416.stroke.Transparency = v418 and 0.8 or 0.9
                    end
                end
            )

            ui.Pop(v414.button, 0.25, theme.Tween.PopSmall)
        end
    end

    local function padNote(text, a425)
        --[[
          name: padNote
          line: 1442
          upvalues:
            ui6 (ref,  index: 1)
            ui7 (ref,  index: 2)
            v372 (ref,  index: 3)
            count4 (ref,  index: 4)
            ui (copy, index: 5)
            theme (copy, index: 6)
        ]]
        local ui2 = ui6
        local ui3 = ui7
        local v428 = v372

        if not ui2 or not ui3 or not v428 then
            return
        end

        count4 += 1
        local v429 = count4
        ui3.Text = text
        ui3.TextTransparency = 0
        ui.SetCapFade(v428, 0)
        ui.SetCapPad(v428, a425)
        ui2.Visible = true
        ui2.BackgroundTransparency = 0.1
        ui.Pop(ui2, 0.85, theme.Tween.PopSmall)

        task.delay(
            4,
            function()
                --[[
                  line: 1456
                  upvalues:
                    v429 (copy, index: 1)
                    count4 (ref,  index: 2)
                    ui2 (copy, index: 3)
                    ui (copy, index: 4)
                    ui3 (copy, index: 5)
                    theme (copy, index: 6)
                    v428 (copy, index: 7)
                ]]
                if v429 == count4 and ui2.Parent then
                    ui.Tween(ui3, theme.Tween.Smooth, {TextTransparency = 1})
                    ui.Tween(ui2, theme.Tween.Smooth, {BackgroundTransparency = 1})
                    ui.SetCapFade(v428, 0.6)

                    task.delay(
                        0.35,
                        function()
                            --[[
                              line: 1461
                              upvalues:
                                v429 (copy, index: 1)
                                count4 (ref,  index: 2)
                                ui2 (copy, index: 3)
                            ]]
                            if v429 == count4 and ui2.Parent then
                                ui2.Visible = false
                            end
                        end
                    )
                end
            end
        )
    end

    local function noteMoves(a431)
        --[[
          name: noteMoves
          line: 1471
          upvalues:
            Keybinds (copy, index: 1)
            padNote (copy, index: 2)
        ]]
        if #a431 == 0 then
            return
        end

        local v432 = a431[1].now[1]
        local parts = {}
        local id = a431[1].id
        local v435 = Keybinds.PadAction(id)
        parts[1] = if v435 then v435.label else id
        local count = 0

        for index = 2, #a431 do
            if a431[index].now[1] == v432 then
                local v438 = a431[index].id

                if const v439 = Keybinds.PadAction(v438) then
                    v438 = v439.label
                end

                table.insert(parts, v438)
            else
                count += 1
            end
        end

        local text = table.concat(parts, " AND ")
        local v441 = not (0 < count) and "" or string.format(" (+%d)", count)
        local v442 = text .. v441
        local v443 = 1 < #parts

        if v432 == nil then
            local stringFormat = string.format
            local v445 = v443 and "ARE" or "IS"
            padNote(stringFormat("%s %s NOW UNBOUND", v442, v445), nil)

            return
        end

        local result
        local stringFormat = string.format
        local v448 = v443 and "USE" or "USES"
        local formattedText = stringFormat("SWAPPED · %s NOW %s", v442, v448)

        if v432 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1391
                      upvalues:
                        v432 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v432]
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

    local function openPadCapture(id, a454, a455)
        --[[
          name: openPadCapture
          line: 1495
          upvalues:
            Keybinds (copy, index: 1)
            v212 (ref,  index: 2)
            buildCapture (copy, index: 3)
            v213 (ref,  index: 4)
            guiService (copy, index: 5)
            count3 (ref,  index: 6)
            a23 (copy, index: 7)
            ui (copy, index: 8)
            colors (copy, index: 9)
            sel (ref,  index: 10)
        ]]
        local result
        local v457 = Keybinds.PadAction(id)
        if not v457 then
            return
        end

        v212 = v212 or buildCapture()
        local v458 = v212
        local v459 = Keybinds.PadGet(id)
        local slot = math.clamp(a454, 1, (math.min(v457.max, #v459 + 1)))
        v213 = {pad = true, id = id, slot = slot, sel = a455 or guiService.SelectedObject, at = os.clock()}
        count3 += 1
        a23.PadCapturing = true
        v458.eyebrow.Text = not (1 < slot) and "REBIND" or "SECOND BUTTON FOR"
        v458.title.Text = v457.label
        local v461 = v459[slot]
        a23.Loc.Rich(v458.now, "NOT BOUND")
        v458.now.Visible = v461 == nil
        v458.nowPad.Visible = v461 ~= nil
        local setCapPad = ui.SetCapPad
        local nowCap = v458.nowCap

        if v461 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1391
                      upvalues:
                        v461 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v461]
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
        ui.SetCapPad(v458.holdCap, Enum.KeyCode.ButtonB)
        v458.hold.Visible = false
        v458.holdFill.Size = UDim2.fromScale(0, 1)
        v458.clear.Instance.Visible = false
        v458.cancel.Instance.Visible = false
        v458.card.Size = UDim2.fromOffset(480, 262)
        local v466 = v212
        local pad = v213 ~= nil and v213.pad == true
        v466.line1.Text = pad and "PRESS A BUTTON" or "PRESS A KEY"
        v466.line1.TextColor3 = colors.Text
        v466.line2.Text = "or click here with a mouse button"
        v466.line2.Visible = not pad
        v466.holdHint.Visible = pad
        v466.padStroke.Color = colors.Accent
        v458.layer.Visible = true
        ui.Enter(v458.card, Vector2.new(0, 14), 0, UDim2.fromScale(0.5, 0.5))
        a23.Sounds.Play("Click")
        sel = nil
        guiService.SelectedObject = nil
    end

    local function padCommit(name)
        --[[
          name: padCommit
          line: 1531
          upvalues:
            v213 (ref,  index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            a23 (copy, index: 4)
            SettingsStore (copy, index: 5)
            flashPadChips (copy, index: 6)
            noteMoves (copy, index: 7)
        ]]
        local v470 = v213

        if not v470 or not v470.pad then
            return
        end

        closeCapture()
        local v471, v472 = Keybinds.PadAssign(v470.id, v470.slot, name)

        if #v471 == 0 then
            a23.Sounds.Play("Click")
            return
        end

        SettingsStore.SavePadBinds(v471)
        a23.Sounds.Play("Select")

        for _, v474 in v471 do
            flashPadChips(v474)
        end

        noteMoves(v472)
    end

    local function padUnbind(a476)
        --[[
          name: padUnbind
          line: 1550
          upvalues:
            Keybinds (copy, index: 1)
            SettingsStore (copy, index: 2)
            a23 (copy, index: 3)
            flashPadChips (copy, index: 4)
            padNote (copy, index: 5)
        ]]
        local v477 = Keybinds.PadGet(a476.id)

        if not v477[a476.slot] then
            return
        end

        Keybinds.PadClear(a476.id, a476.slot)
        SettingsStore.SavePadBinds({a476.id})
        a23.Sounds.Play("Click", {pitch = 0.9})
        flashPadChips(a476.id)
        local v478 = Keybinds.PadGet(a476.id)

        if #v478 == 0 then
            local stringFormat = string.format
            local id = a476.id
            local v482 = if const v481 = Keybinds.PadAction(id) then v481.label else id
            padNote(stringFormat("%s IS NOW UNBOUND", v482), nil)

            return
        end

        local result
        local v484 = string.format
        local id = a476.id
        local v487 = if const v486 = Keybinds.PadAction(id) then v486.label else id
        v484 = v484("%s NOW USES", v487)

        if const v488 = v478[1] then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1391
                      upvalues:
                        v488 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v488]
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

        padNote(v484, result)
    end

    Keybinds.OnInput(
        "Began",
        function(a491)
            --[[
              line: 1568
              upvalues:
                v213 (ref,  index: 1)
                v30 (copy, index: 2)
                ui (copy, index: 3)
                guiService (copy, index: 4)
                v368 (ref,  index: 5)
                padUnbind (copy, index: 6)
                closeCapture (copy, index: 7)
                v212 (ref,  index: 8)
                a23 (copy, index: 9)
                Keybinds (copy, index: 10)
                refuse (copy, index: 11)
                colors (copy, index: 12)
            ]]
            local userInputType = a491.UserInputType
            local keyCode = a491.KeyCode
            local v494 = string.sub(userInputType.Name, 1, 7) == "Gamepad"
            local v495 = v213
            if not v495 then
                if v494 and keyCode == Enum.KeyCode.ButtonX and v30.IsOpen and ui.Gamepad then
                    local selectedObject = guiService.SelectedObject

                    if const v497 = selectedObject and v368[selectedObject] then
                        padUnbind(v497)
                    end
                end

                return
            end

            if v495.pad and v30.IsOpen then
                if userInputType ~= Enum.UserInputType.Keyboard then
                    if v494
                        and keyCode ~= Enum.KeyCode.Unknown
                        and string.sub(keyCode.Name, 1, 10) ~= "Thumbstick"
                        and not (os.clock() - v495.at < 0.15)
                        and not v495.down
                    then
                        local name = keyCode.Name
                        local v499 = v212

                        if name == "ButtonB" then
                            v495.down, v495.bAt = name, os.clock()
                            v499.hold.Visible = true

                            task.spawn(
                                function()
                                    --[[
                                      line: 1605
                                      upvalues:
                                        v213 (ref,  index: 1)
                                        v495 (copy, index: 2)
                                        v499 (copy, index: 3)
                                        a23 (copy, index: 4)
                                        closeCapture (copy, index: 5)
                                    ]]
                                    while v213 == v495 and v495.bAt do
                                        local v500 = (os.clock() - v495.bAt) / 0.6
                                        v499.holdFill.Size = UDim2.fromScale(math.clamp(v500, 0, 1), 1)

                                        if 1 <= v500 then
                                            a23.Sounds.Play("Close")
                                            closeCapture()

                                            return
                                        end

                                        task.wait()
                                    end
                                end
                            )

                            return
                        end

                        local v501, v502 = Keybinds.PadBindable(name)

                        if v501 then
                            v495.down = name
                            v499.padStroke.Color = colors.Text
                        else
                            refuse((v502 or "That button can't be used"))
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
        function(a503)
            --[[
              line: 1627
              upvalues:
                v213 (ref,  index: 1)
                padCommit (copy, index: 2)
            ]]
            local v504 = v213
            local name = a503.KeyCode.Name

            if not v504 or not v504.pad or v504.down ~= name then
                return
            end

            if name == "ButtonB" then
                local timestamp = os.clock()
                local v507 = v504.bAt or os.clock()
                local v508 = timestamp - v507
                v504.bAt = nil

                if 0.6 <= v508 then
                    return
                end
            end

            padCommit(name)
        end
    )

    local function padChip(parent, id, slot: number, layoutOrder: number)
        --[[
          name: padChip
          line: 1643
          upvalues:
            ui (copy, index: 1)
            v42 (ref,  index: 2)
            void (copy, index: 3)
            selectionImageObject2 (copy, index: 4)
            colors (copy, index: 5)
            fonts (copy, index: 6)
            theme (copy, index: 7)
            Keybinds (copy, index: 8)
            v213 (ref,  index: 9)
            v216 (ref,  index: 10)
            openPadCapture (copy, index: 11)
            v367 (ref,  index: 12)
            v368 (ref,  index: 13)
        ]]
        local result
        local ui2 = ui.new("TextButton", {Name = id .. "_" .. slot, Size = UDim2.fromOffset(v42.chipW, v42.chipH), BackgroundColor3 = void, BackgroundTransparency = 0.35, AutoButtonColor = false, Text = "", Selectable = true, SelectionImageObject = selectionImageObject2, LayoutOrder = layoutOrder, (ui.Corner(8)), Parent = parent})
        local stroke = ui.Stroke(colors.Stroke, 1, 0.8)
        stroke.Parent = ui2
        local v517 = {
            button = ui2,
            cap = ui.PadCap(Enum.KeyCode.ButtonA, {ZIndex = 2, Height = v42.chipH - 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui2}),
            dash = ui.new("TextLabel", {Name = "Empty", Text = "—", Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 0, v42.chipText + 2), FontFace = fonts.Heavy, TextSize = v42.chipText, TextColor3 = colors.TextMuted, Parent = ui2}),
            stroke = stroke,
            id = id,
            slot = slot
        }
        ui2.MouseEnter:Connect(
            function()
                --[[
                  line: 1679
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
                  line: 1682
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
                local v521 = {Color = colors.Stroke}

                if Keybinds.PadGet(id)[slot] then
                    transparency = 0.8
                else
                    transparency = 0.9
                end

                v521.Transparency = transparency
                tween(stroke, fast, v521)
            end
        )

        ui2.Activated:Connect(
            function()
                --[[
                  line: 1685
                  upvalues:
                    v213 (ref,  index: 1)
                    v216 (ref,  index: 2)
                    openPadCapture (copy, index: 3)
                    id (copy, index: 4)
                    slot (copy, index: 5)
                    ui2 (copy, index: 6)
                ]]
                if v213 or os.clock() < v216 then
                    return
                end

                openPadCapture(id, slot, ui2)
            end
        )

        local v522 = v367
        local v523 = v367[id] or {}
        v522[id] = v523
        table.insert(v367[id], v517)
        v368[ui2] = v517
        local v524 = Keybinds.PadGet(v517.id)
        local v525 = v524[v517.slot]
        local setCapPad = ui.SetCapPad
        local cap = v517.cap

        if v525 then
            local success, result2 = pcall(
                function()
                    --[[
                      line: 1391
                      upvalues:
                        v525 (copy, index: 1)
                    ]]
                    return Enum.KeyCode[v525]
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
        v517.dash.Visible = v525 == nil
        v517.button.BackgroundTransparency = v525 and 0.35 or 0.72
        v517.stroke.Transparency = v525 and 0.8 or 0.9

        return v517
    end

    local function padSection(parent, layoutOrder: number)
        --[[
          name: padSection
          line: 1698
          upvalues:
            v367 (ref,  index: 1)
            v368 (ref,  index: 2)
            v42 (ref,  index: 3)
            Keybinds (copy, index: 4)
            ui (copy, index: 5)
            v369 (ref,  index: 6)
            v213 (ref,  index: 7)
            closeCapture (copy, index: 8)
            SettingsStore (copy, index: 9)
            flashPadChips (copy, index: 10)
            padNote (copy, index: 11)
            addNav (copy, index: 12)
            v48 (ref,  index: 13)
            colors (copy, index: 14)
            textBlock (copy, index: 15)
            padChip (copy, index: 16)
            v35 (ref,  index: 17)
            fonts (copy, index: 18)
            textColor3 (copy, index: 19)
            paintPadBinds (copy, index: 20)
        ]]
        local textSize
        local v534 = {}
        local v535 = {}
        v367 = v534
        v368 = v535
        local kbHeader = v42.kbHeader
        local v537 = #Keybinds.PAD_ACTIONS * v42.rowH
        local v538 = v42.desc + 22
        local parent2 = ui.new("Frame", {Name = "CONTROLLER", Size = UDim2.new(1, 0, 0, ((kbHeader + v42.titleGap) + v537) + v538), LayoutOrder = layoutOrder, Parent = parent})
        local v540 = v42.title + 8
        ui.SectionTitle("CONTROLLER", {Position = UDim2.fromOffset(0, kbHeader - v540), Size = UDim2.new(1, 0, 0, v540), TextSize = v42.title, Parent = parent2})
        local v541 = ui.Compact and 214 or 186
        local button = ui.Button
        local v543 = {Name = "ResetPad", Text = "RESET TO DEFAULTS", Style = "Dark", Radius = 9}

        if ui.Compact then
            textSize = 16
        else
            textSize = 14
        end

        v543.TextSize = textSize
        v543.AnchorPoint = Vector2.new(1, 1)
        v543.Position = UDim2.new(1, 0, 0, kbHeader)
        v543.Size = UDim2.fromOffset(v541, kbHeader - 2)
        v543.Parent = parent2

        function v543.OnClick()
            --[[
              name: OnClick
              line: 1727
              upvalues:
                v213 (ref,  index: 1)
                closeCapture (copy, index: 2)
                Keybinds (copy, index: 3)
                SettingsStore (copy, index: 4)
                flashPadChips (copy, index: 5)
                padNote (copy, index: 6)
            ]]
            if v213 then
                closeCapture()
            end

            local v544 = Keybinds.PadResetAll()

            if 0 < #v544 then
                SettingsStore.SavePadBinds(v544)

                for _, v546 in v544 do
                    flashPadChips(v546)
                end

                padNote("EVERY BUTTON IS BACK TO ITS DEFAULT", nil)
            end
        end

        v369 = button(v543)
        addNav({v369.Instance})
        v48[v369.Instance] = parent2
        local v547 = ui.new
        local v548 = {Name = "Card", Position = UDim2.fromOffset(0, kbHeader + v42.titleGap), Size = UDim2.new(1, 0, 0, v537), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.3}
        v548[1], v548[2], v548[3] = ui.Corner(12), ui.Stroke(colors.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0))
        v548.Parent = parent2
        local parent3 = v547("Frame", v548)
        local v550 = v42.chipW * 2 + v42.chipGap

        for layoutOrder2, padAction in Keybinds.PAD_ACTIONS do
            local parent4 = ui.new("Frame", {Name = padAction.id, Size = UDim2.new(1, 0, 0, v42.rowH), LayoutOrder = layoutOrder2, Parent = parent3})

            if 1 < layoutOrder2 then
                ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.93, BackgroundColor3 = colors.Stroke, Position = UDim2.fromOffset(v42.pad, 0), Size = UDim2.new(1, -v42.pad * 2, 0, 1), Parent = parent4})
            end

            local ui2 = ui.new("Frame", {Name = "Highlight", BackgroundColor3 = colors.White, BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, -8, 1, -8), (ui.Corner(9)), Parent = parent4})
            textBlock(parent4, {kind = "padbind", label = padAction.label, desc = padAction.desc}, v550)
            local ui3 = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -v42.pad, 0.5, 0), Size = UDim2.fromOffset(v550, v42.chipH), (ui.List(Enum.FillDirection.Horizontal, v42.chipGap, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent4})
            local items = {}

            for index = 1, padAction.max do
                local v558 = padChip(ui3, padAction.id, index, index)
                v35[v558.button] = ui2
                table.insert(items, v558.button)
            end

            addNav(items, items[#items])

            if layoutOrder2 == 1 then
                v48[items[#items]] = parent2
            end
        end

        v547 = ui.new("Frame", {Name = "Legend", Position = UDim2.fromOffset(v42.pad, ((kbHeader + v42.titleGap) + v537) + 10), Size = UDim2.new(1, -v42.pad * 2, 0, v42.desc + 6), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent2})

        local function legendText(text: string, layoutOrder: number, a562: boolean)
            --[[
              name: legendText
              line: 1810
              upvalues:
                ui (copy, index: 1)
                fonts (copy, index: 2)
                v42 (ref,  index: 3)
                colors (copy, index: 4)
                textColor3 (copy, index: 5)
                v547 (copy, index: 6)
            ]]
            local newUi = ui.new
            local v564 = {Name = "T" .. layoutOrder, Text = text, FontFace = if a562 then fonts.Heavy else fonts.SemiBold}
            v564.TextSize = v42.desc
            v564.TextColor3 = if a562 then colors.TextDim else textColor3
            v564.AutomaticSize = Enum.AutomaticSize.X
            v564.Size = UDim2.fromOffset(0, v42.desc + 4)
            v564.LayoutOrder = layoutOrder
            v564.Parent = v547
            newUi("TextLabel", v564)
        end

        ui.PadCap(Enum.KeyCode.ButtonA, {LayoutOrder = 1, Height = v42.desc + 6, Parent = v547})
        legendText("CHANGE", 2, true)
        legendText("  ", 3, false)
        ui.PadCap(Enum.KeyCode.ButtonX, {LayoutOrder = 4, Height = v42.desc + 6, Parent = v547})
        legendText("UNBIND", 5, true)
        legendText("   ·   Menu buttons can't be changed", 6, false)
        paintPadBinds()

        return parent2
    end

    Keybinds.PadChanged:Connect(paintPadBinds)

    local function updateFade()
        --[[
          name: updateFade
          line: 1835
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
          line: 1844
          upvalues:
            content (copy, index: 1)
            v32 (ref,  index: 2)
            v33 (ref,  index: 3)
            v34 (ref,  index: 4)
            v35 (ref,  index: 5)
            selectedObject (ref,  index: 6)
            v92 (ref,  index: 7)
            v43 (ref,  index: 8)
            v47 (ref,  index: 9)
            v48 (ref,  index: 10)
            v49 (ref,  index: 11)
            sel (ref,  index: 12)
            closeCapture (copy, index: 13)
            v212 (ref,  index: 14)
            v185 (ref,  index: 15)
            v186 (ref,  index: 16)
            ui4 (ref,  index: 17)
            v367 (ref,  index: 18)
            v368 (ref,  index: 19)
            v369 (ref,  index: 20)
            ui6 (ref,  index: 21)
            ui7 (ref,  index: 22)
            v372 (ref,  index: 23)
            v42 (ref,  index: 24)
            ui (copy, index: 25)
            v20 (copy, index: 26)
            v19 (copy, index: 27)
            v40 (ref,  index: 28)
            a23 (copy, index: 29)
            userInputService (copy, index: 30)
            v77 (ref,  index: 31)
            ui2 (ref,  index: 32)
            v10 (copy, index: 33)
            keybindSection (copy, index: 34)
            padSection (copy, index: 35)
            colors (copy, index: 36)
            sliderRow (copy, index: 37)
            switchRow (copy, index: 38)
            actionRow (copy, index: 39)
            v41 (ref,  index: 40)
            ui3 (ref,  index: 41)
            updateFade (copy, index: 42)
            SettingsStore (copy, index: 43)
            v39 (ref,  index: 44)
            state (copy, index: 45)
            v45 (ref,  index: 46)
            openConfirm (copy, index: 47)
            theme (copy, index: 48)
            fonts (copy, index: 49)
            v64 (ref,  index: 50)
        ]]
        local v569

        for _, child in content:GetChildren() do
            if not child:IsA("UIPadding") then
                child:Destroy()
            end
        end

        local v572 = {}
        local v573 = {}
        local v574 = {}
        local v575 = {}
        v32 = v572
        v33 = v573
        v34 = v574
        v35 = v575
        selectedObject = nil
        v92 = nil
        v43 = nil
        local v576 = {}
        local v577 = {}
        v47 = v576
        v48 = v577
        v49 = nil
        sel = nil
        closeCapture()

        if v212 then
            v212.layer:Destroy()
            v212 = nil
        end

        v185 = {}
        v186 = nil
        ui4 = nil
        local v578 = {}
        local v579 = {}
        v367 = v578
        v368 = v579
        v369 = nil
        ui6 = nil
        ui7 = nil
        v372 = nil
        v42 = if ui.Compact then v20 else v19
        local v580 = ui.Compact and "c" or "d"
        local v581 = ui.Touch and a23.OpenTouchEditor ~= nil
        local v582 = v581 and "t" or ""
        local v583 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v584 = v583 and "k" or ""
        local v585 = ui.Touch or ui.Gamepad or v77
        local v586 = v585 and "a" or ""
        local v587 = ui.Gamepad and "p" or ""
        v40 = v580 .. v582 .. v584 .. v586 .. v587
        local v588 = ui.Touch and a23.OpenTouchEditor ~= nil
        local v589 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v590 = ui.Touch or ui.Gamepad or v77
        local v591 = v42.footerTop + v42.footerBtn
        local parent = ui.new("ScrollingFrame", {Name = "Scroll", ScrollBarThickness = 5, Selectable = false, Size = UDim2.new(1, 14, 1, -(v591 + 14)), AutomaticCanvasSize = Enum.AutomaticSize.None, VerticalScrollBarInset = Enum.ScrollBarInset.None, Parent = content})
        ui2 = parent
        local parent2 = ui.new("Frame", {Name = "List", Size = UDim2.new(1, -14, 1, 0), (ui.List(Enum.FillDirection.Vertical, v42.sectionGap)), Parent = parent})
        local total = 0
        local count = 0

        for layoutOrder, v597 in v10 do
            if v597.touchOnly and not v588 then
                continue
            end

            if v597.keyboardOnly and not v589 then
                continue
            end

            if v597.staging and not a23.ReplayNewPlayer then
                continue
            end

            if v597.keybinds then
                total += keybindSection(parent2, layoutOrder).Size.Y.Offset
                count += 1
            elseif v597.padbinds then
                if ui.Gamepad then
                    total += padSection(parent2, layoutOrder).Size.Y.Offset
                    count += 1
                end
            else
                local v598 = {}
                local gamepad = ui.Gamepad

                for _, item in v597.items do
                    if not v590 and item.assistOnly then
                        continue
                    end

                    if not gamepad and item.padOnly then
                        continue
                    end

                    if not gamepad or not item.notPad then
                        table.insert(v598, item)
                    end
                end

                local v602 = #v598 * v42.rowH
                local v603 = v42.title + 8
                local parent3 = ui.new("Frame", {Name = v597.title, Size = UDim2.new(1, 0, 0, (v603 + v42.titleGap) + v602), LayoutOrder = layoutOrder, Parent = parent2})
                ui.SectionTitle(v597.title, {Size = UDim2.new(1, 0, 0, v603), TextSize = v42.title, Parent = parent3})
                local ui5 = ui.new("Frame", {Name = "Card", Position = UDim2.fromOffset(0, v603 + v42.titleGap), Size = UDim2.new(1, 0, 0, v602), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.3, ui.Corner(12), ui.Stroke(colors.Stroke, 1, 0.92), (ui.List(Enum.FillDirection.Vertical, 0)), Parent = parent3})
                local length = #v47

                for layoutOrder2, item in v598 do
                    if item.kind == "slider" then
                        sliderRow(ui5, layoutOrder2, item)
                    elseif item.kind ~= "switch" then
                        actionRow(ui5, layoutOrder2, item)
                    else
                        switchRow(ui5, layoutOrder2, item)
                    end
                end

                if const v609 = v47[length + 1] then
                    v48[v609.land] = parent3
                end

                total += parent3.Size.Y.Offset
                count += 1
            end
        end

        local v610 = total + ((math.max(0, count - 1) * v42.sectionGap) + 4)
        parent.CanvasSize = UDim2.fromOffset(0, v610)
        v41 = (((v610 + 92) + 14) + v591) + 18
        ui3 = ui.new("Frame", {Name = "Fade", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -(v591 + 14)), Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = colors.PanelLo, ZIndex = 4, Visible = false, (ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 90, NumberSequence.new(1, 0.05))), Parent = content})
        parent:GetPropertyChangedSignal("CanvasPosition"):Connect(updateFade)
        parent:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateFade)
        parent:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateFade)
        local parent4 = ui.new("Frame", {Name = "Footer", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, v591), Parent = content})
        ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.92, BackgroundColor3 = colors.Stroke, Size = UDim2.new(1, 0, 0, 1), Parent = parent4})
        local button = ui.Button
        local v613 = {Name = "Reset", Text = "DEFAULTS", Style = "Dark", TextSize = v42.button, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1)}
        local udim2FromOffset = UDim2.fromOffset

        if ui.Compact then
            v569 = 210
        else
            v569 = 190
        end

        v613.Size = udim2FromOffset(v569, v42.footerBtn)
        v613.Parent = parent4

        function v613.OnClick()
            --[[
              name: OnClick
              line: 1998
              upvalues:
                SettingsStore (copy, index: 1)
            ]]
            for v615, default in SettingsStore.DEFAULTS do
                if not SettingsStore.MEMORY[v615] then
                    SettingsStore.Set(v615, default, true)
                end
            end
        end

        local v617 = button(v613)
        local button2 = ui.Button
        local v619 = {Name = "LeaveMatch", Text = "LEAVE MATCH", Style = "Danger", TextSize = v42.button, AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1)}
        udim2FromOffset = UDim2.fromOffset
        local v620 = ui.Compact and 250 or 230
        v619.Size = udim2FromOffset(v620, v42.footerBtn)
        v619.Visible = state.InMatch()
        v619.Parent = parent4
        v39 = button2(v619)
        v45 = false
        v39.Activated:Connect(openConfirm)
        v49 = {items = {v617.Instance, v39.Instance}, land = v617.Instance}

        if ui.Gamepad then
            local textSize
            local v622 = ui.Compact and 36 or 32
            local parent5 = ui.new(
                "Frame",
                {
                    Name = "PadNotice",
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -((v591 + 14) + 8)),
                    Size = UDim2.fromOffset(0, v622),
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
            local v625 = {Name = "Text", Text = "", LayoutOrder = 1, ZIndex = 9, FontFace = fonts.Heavy}

            if ui.Compact then
                textSize = 16
            else
                textSize = 14
            end

            v625.TextSize = textSize
            v625.TextColor3 = colors.Warning
            v625.AutomaticSize = Enum.AutomaticSize.X
            v625.Size = UDim2.fromOffset(0, v622)
            v625.Parent = parent5
            ui7 = newUi("TextLabel", v625)
            v372 = ui.PadCap(Enum.KeyCode.ButtonA, {LayoutOrder = 2, ZIndex = 9, Height = v622 - 8, Parent = parent5})
            ui6 = parent5
        end

        pcall(
            function()
                --[[
                  line: 2055
                  upvalues:
                    v617 (copy, index: 1)
                    v39 (ref,  index: 2)
                ]]
                local instance = v617.Instance
                local instance2 = v39.Instance
                instance.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                instance2.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
                instance.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
                instance2.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
            end
        )

        a23.Debug.leaveConfirm = function()
            --[[
              line: 2063
              upvalues:
                openConfirm (copy, index: 1)
                v64 (ref,  index: 2)
            ]]
            openConfirm()
            local v628 = v64

            return {visible = v628 and v628.layer.Visible, body = v628 and v628.body.Text}
        end

        for v629, v630 in v32 do
            v630(SettingsStore.Get(v629), true)
        end
    end

    local function resize()
        --[[
          name: resize
          line: 2075
          upvalues:
            ui (copy, index: 1)
            v41 (ref,  index: 2)
            v42 (ref,  index: 3)
            v30 (copy, index: 4)
            updateFade (copy, index: 5)
        ]]
        local v632 = ui.CanvasSize()
        local v633 = v632.Y - ui.TopInset() - 12
        local v634 = math.max(math.min(v41, v633), (math.min(v41, 360)))
        local v635 = math.min(v42.winW, v632.X - 24)
        v30.Holder.Size = UDim2.fromOffset(v635, v634)
        v30.Refit()
        task.defer(updateFade)
    end

    local function relayout()
        --[[
          name: relayout
          line: 2085
          upvalues:
            v30 (copy, index: 1)
            ui (copy, index: 2)
            a23 (copy, index: 3)
            userInputService (copy, index: 4)
            v77 (ref,  index: 5)
            v40 (ref,  index: 6)
            build (copy, index: 7)
            resize (copy, index: 8)
        ]]
        if not v30.IsOpen then
            return
        end

        local v637 = ui.Compact and "c" or "d"
        local v638 = ui.Touch and a23.OpenTouchEditor ~= nil
        local v639 = v638 and "t" or ""
        local v640 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
        local v641 = v640 and "k" or ""
        local v642 = ui.Touch or ui.Gamepad or v77
        local v643 = v642 and "a" or ""
        local v644 = ui.Gamepad and "p" or ""

        if v637 .. v639 .. v641 .. v643 .. v644 ~= v40 then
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
              line: 2099
              upvalues:
                v30 (copy, index: 1)
                v213 (ref,  index: 2)
                ui (copy, index: 3)
                a23 (copy, index: 4)
                userInputService (copy, index: 5)
                v77 (ref,  index: 6)
                v40 (ref,  index: 7)
                build (copy, index: 8)
                resize (copy, index: 9)
            ]]
            if v30.IsOpen and not v213 then
                local v645 = ui.Compact and "c" or "d"
                local v646 = ui.Touch and a23.OpenTouchEditor ~= nil
                local v647 = v646 and "t" or ""
                local v648 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v649 = v648 and "k" or ""
                local v650 = ui.Touch or ui.Gamepad or v77
                local v651 = v650 and "a" or ""
                local v652 = ui.Gamepad and "p" or ""

                if v645 .. v647 .. v649 .. v651 .. v652 ~= v40 then
                    if not v30.IsOpen then
                        return
                    end

                    local v653 = ui.Compact and "c" or "d"
                    local v654 = ui.Touch and a23.OpenTouchEditor ~= nil
                    local v655 = v654 and "t" or ""
                    local v656 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                    local v657 = v656 and "k" or ""
                    local v658 = ui.Touch or ui.Gamepad or v77
                    local v659 = v658 and "a" or ""
                    local v660 = ui.Gamepad and "p" or ""

                    if v653 .. v655 .. v657 .. v659 .. v660 ~= v40 then
                        build()
                    end

                    resize()
                end
            end
        end
    )

    SettingsStore.Changed:Connect(
        function(key, a662)
            --[[
              line: 2106
              upvalues:
                v32 (ref,  index: 1)
                v30 (copy, index: 2)
                v43 (ref,  index: 3)
            ]]
            if const v663 = v32[key] then
                v663(a662, not v30.IsOpen or v43 ~= nil and v43.item.key == key)
            end
        end
    )

    local function endDrag()
        --[[
          name: endDrag
          line: 2113
          upvalues:
            v43 (ref,  index: 1)
            ui2 (ref,  index: 2)
            ui (copy, index: 3)
            theme (copy, index: 4)
        ]]
        local v665 = v43
        if not v665 then
            return
        end

        v43 = nil

        if ui2 then
            ui2.ScrollingEnabled = true
        end

        ui.Tween(ui.GetScaleObj(v665.knob), theme.Tween.PopSmall, {Scale = 1})
    end

    userInputService.InputEnded:Connect(
        function(input: InputObject)
            --[[
              line: 2124
              upvalues:
                v43 (ref,  index: 1)
                ui2 (ref,  index: 2)
                ui (copy, index: 3)
                theme (copy, index: 4)
            ]]
            if v43 then
                if input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch
                then
                    local v667 = v43
                    if not v667 then
                        return
                    end

                    v43 = nil

                    if ui2 then
                        ui2.ScrollingEnabled = true
                    end

                    ui.Tween(ui.GetScaleObj(v667.knob), theme.Tween.PopSmall, {Scale = 1})
                end
            end
        end
    )

    runService.RenderStepped:Connect(
        function()
            --[[
              line: 2129
              upvalues:
                v43 (ref,  index: 1)
                v30 (copy, index: 2)
                ui2 (ref,  index: 3)
                ui (copy, index: 4)
                theme (copy, index: 5)
                SettingsStore (copy, index: 6)
                tick (copy, index: 7)
            ]]
            local v668 = v43
            if not v668 then
                return
            end

            if not v30.IsOpen then
                local v669 = v43
                if not v669 then
                    return
                end

                v43 = nil

                if ui2 then
                    ui2.ScrollingEnabled = true
                end

                ui.Tween(ui.GetScaleObj(v669.knob), theme.Tween.PopSmall, {Scale = 1})

                return
            end

            local key = v668.item.key
            local range = SettingsStore.RANGES[key]
            local v672 = ui.PointerAbs()
            local clampedValue = math.clamp((v672.X - v668.track.AbsolutePosition.X) / math.max(1, v668.track.AbsoluteSize.X), 0, 1)
            local v674 = range[1] + clampedValue * (range[2] - range[1])

            if v668.item.round then
                v674 = math.floor(v674 + 0.5)
            end

            if v674 ~= SettingsStore.Get(key) then
                SettingsStore.Set(key, v674, true)
                tick(clampedValue)
            end
        end
    )

    local v675 = {token = 0, dir = 0, source = nil, steps = 0}

    local function stopNudge(a677)
        --[[
          name: stopNudge
          line: 2159
          upvalues:
            v675 (copy, index: 1)
        ]]
        if a677 == nil or v675.source == a677 then
            v675.token += 1
            v675.dir = 0
            v675.source = nil
        end
    end

    local function startNudge(dir, source: string)
        --[[
          name: startNudge
          line: 2165
          upvalues:
            guiService (copy, index: 1)
            v34 (ref,  index: 2)
            v30 (copy, index: 3)
            v213 (ref,  index: 4)
            v675 (copy, index: 5)
            setSlider (copy, index: 6)
            SettingsStore (copy, index: 7)
        ]]
        local selectedObject = guiService.SelectedObject
        local slider = selectedObject and v34[selectedObject]

        if not slider or not v30.IsOpen or v213 then
            return false
        end

        if v675.dir == dir and v675.source == source then
            return true
        end

        v675.token += 1
        local token = v675.token
        v675.dir = dir
        v675.source = source
        local key = slider.key
        local step = slider.step or 0.05
        setSlider(slider, SettingsStore.Get(key) + (dir * step))
        v675.steps += 1

        task.spawn(
            function()
                --[[
                  line: 2181
                  upvalues:
                    token (copy, index: 1)
                    v675 (copy, index: 2)
                    v30 (copy, index: 3)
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

                while token == v675.token and v30.IsOpen do
                    if guiService.SelectedObject ~= selectedObject then
                        break
                    end

                    setSlider(slider, SettingsStore.Get(key) + (dir * step))
                    v675.steps += 1
                    local clampedValue = math.clamp((os.clock() - timestamp) / 1, 0, 1)
                    task.wait((clampedValue * -0.06) + 0.09)
                end
            end
        )

        return true
    end

    Keybinds.OnInput(
        "Began",
        function(a688)
            --[[
              line: 2193
              upvalues:
                v30 (copy, index: 1)
                startNudge (copy, index: 2)
            ]]
            local dir = a688.KeyCode ~= Enum.KeyCode.DPadLeft
                and (a688.KeyCode ~= Enum.KeyCode.DPadRight and 0 or 1)
                or -1

            if dir ~= 0 and v30.IsOpen then
                startNudge(dir, "dpad")
            end
        end
    )

    Keybinds.OnInput(
        "Ended",
        function(a690)
            --[[
              line: 2199
              upvalues:
                v675 (copy, index: 1)
            ]]
            if a690.KeyCode == Enum.KeyCode.DPadLeft or a690.KeyCode == Enum.KeyCode.DPadRight then
                if v675.source == "dpad" then
                    v675.token += 1
                    v675.dir = 0
                    v675.source = nil
                end
            elseif a690.KeyCode == Enum.KeyCode.Thumbstick1 and v675.source == "stick" then
                v675.token += 1
                v675.dir = 0
                v675.source = nil
            end
        end
    )

    Keybinds.OnInput(
        "Changed",
        function(a691)
            --[[
              line: 2206
              upvalues:
                v30 (copy, index: 1)
                startNudge (copy, index: 2)
                v675 (copy, index: 3)
            ]]
            if a691.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                return
            end

            local x = a691.Position.X
            local y = a691.Position.Y
            local absoluteValue = math.abs(x)

            if not (0.5 <= absoluteValue) or not (math.abs(y) < absoluteValue) then
                if (absoluteValue < 0.35 or absoluteValue < math.abs(y)) and v675.source == "stick" then
                    v675.token += 1
                    v675.dir = 0
                    v675.source = nil
                end
            else
                if v30.IsOpen then
                    local dir = not (0 < x) and -1 or 1

                    if startNudge(dir, "stick") then
                        return
                    end
                end

                if v675.source == "stick" then
                    v675.token += 1
                    v675.dir = 0
                    v675.source = nil
                end
            end
        end
    )

    local function navUsable(a697)
        --[[
          name: navUsable
          line: 2223
        ]]
        if not a697 or not a697.Parent or not a697.Selectable then
            return false
        end

        local v698
        v698 = a697

        while v698 and not v698:IsA("LayerCollector") do
            if v698:IsA("GuiObject") and not v698.Visible then
                return false
            end

            v698 = v698.Parent
        end

        local v699 = v698 ~= nil
        return v699
    end

    local function navChain()
        --[[
          name: navChain
          line: 2237
          upvalues:
            navUsable (copy, index: 1)
            v30 (copy, index: 2)
            v47 (ref,  index: 3)
            v49 (ref,  index: 4)
        ]]
        local v701 = {}

        local function add(a703)
            --[[
              name: add
              line: 2239
              upvalues:
                navUsable (copy, index: 1)
                v701 (copy, index: 2)
            ]]
            local items = {}

            for _, item in a703.items do
                if navUsable(item) then
                    table.insert(items, item)
                end
            end

            if 0 < #items then
                local v707 = {items = items, land = if table.find(items, a703.land) then a703.land else items[#items]}
                table.insert(v701, v707)
            end
        end

        add({items = {v30.CloseButton}, land = v30.CloseButton})

        for _, v709 in v47 do
            add(v709)
        end

        if v49 then
            add(v49)
        end

        return v701
    end

    local function wireNav(selectedObject: GuiObject?)
        --[[
          name: wireNav
          line: 2261
          upvalues:
            navChain (copy, index: 1)
        ]]
        local v712 = navChain()
        local index

        for v714, v715 in v712 do
            index = table.find(v715.items, selectedObject)

            if index then
                local v716 = v712[v714 - 1]
                local v717 = v712[v714 + 1]

                pcall(
                    function()
                        --[[
                          line: 2267
                          upvalues:
                            selectedObject (copy, index: 1)
                            v716 (copy, index: 2)
                            v717 (copy, index: 3)
                            v715 (copy, index: 4)
                            index (copy, index: 5)
                        ]]
                        local land
                        local selectedObject2 = selectedObject

                        if v716 then
                            land = v716.land
                        else
                            land = nil
                        end

                        selectedObject2.NextSelectionUp = land
                        selectedObject2.NextSelectionDown = if v717 then v717.land else nil
                        selectedObject2.NextSelectionLeft = v715.items[index - 1]
                        selectedObject2.NextSelectionRight = v715.items[index + 1]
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
          line: 2281
          upvalues:
            ui2 (ref,  index: 1)
            ui (copy, index: 2)
            v48 (ref,  index: 3)
            theme (copy, index: 4)
        ]]
        local ancestor = ui2

        if not ancestor or not selectedObject:IsDescendantOf(ancestor) then
            return
        end

        local v723
        local y = ancestor.AbsoluteWindowSize.Y
        local v725 = if 0 < selectedObject.Size.Y.Offset and selectedObject.Size.Y.Scale == 0 then selectedObject.AbsoluteSize.Y / selectedObject.Size.Y.Offset else ui.Scale
        local v726 = selectedObject.AbsolutePosition.Y - ancestor.AbsolutePosition.Y
        local v727 = v726 + selectedObject.AbsoluteSize.Y

        if const v728 = v48[selectedObject] then
            v726 = math.min(v726, v728.AbsolutePosition.Y - ancestor.AbsolutePosition.Y)
        end

        local y2 = ancestor.CanvasPosition.Y

        if v726 < 6 * v725 then
            v723 = y2 + v726 - 6 * v725
        else
            v723 = if y - (48 * v725) < v727 then y2 + v727 - (y - (48 * v725)) else y2
        end

        local y3 = math.clamp(v723, 0, (math.max(0, ancestor.AbsoluteCanvasSize.Y - y)))

        if 1 < math.abs(y3 - y2) then
            ui.Tween(ancestor, theme.Tween.Fast, {CanvasPosition = Vector2.new(0, y3)})
        end
    end

    guiService:GetPropertyChangedSignal("SelectedObject"):Connect(
        function()
            --[[
              line: 2307
              upvalues:
                guiService (copy, index: 1)
                v35 (ref,  index: 2)
                v92 (ref,  index: 3)
                ui (copy, index: 4)
                theme (copy, index: 5)
                v30 (copy, index: 6)
                wireNav (copy, index: 7)
                revealSelected (copy, index: 8)
            ]]
            local selectedObject = guiService.SelectedObject
            local v732 = selectedObject and v35[selectedObject]

            if v92 and v92 ~= v732 then
                ui.Tween(v92, theme.Tween.Fast, {BackgroundTransparency = 1})
            end

            v92 = v732

            if v732 then
                ui.Tween(v732, theme.Tween.Fast, {BackgroundTransparency = 0.94})
            end

            if selectedObject and v30.IsOpen and selectedObject:IsDescendantOf(v30.Root) then
                wireNav(selectedObject)
                revealSelected(selectedObject)
            end
        end
    )

    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 2323
              upvalues:
                v39 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            if v39 then
                v39.Instance.Visible = state.InMatch()
            end
        end
    )

    a23.Debug.aimAssistRow = function(a733, a734)
        --[[
          line: 2332
          upvalues:
            v33 (ref,  index: 1)
            v77 (ref,  index: 2)
            v30 (copy, index: 3)
            ui (copy, index: 4)
            a23 (copy, index: 5)
            userInputService (copy, index: 6)
            v40 (ref,  index: 7)
            build (copy, index: 8)
            resize (copy, index: 9)
            content (copy, index: 10)
            SettingsStore (copy, index: 11)
        ]]
        local camera

        if a733 == "flip" then
            if const aimAssist = v33.aimAssist then
                aimAssist()
            end
        elseif a733 == "show" then
            v77 = a734 == true

            if v30.IsOpen then
                local v737 = ui.Compact and "c" or "d"
                local v738 = ui.Touch and a23.OpenTouchEditor ~= nil
                local v739 = v738 and "t" or ""
                local v740 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v741 = v740 and "k" or ""
                local v742 = ui.Touch or ui.Gamepad or v77
                local v743 = v742 and "a" or ""
                local v744 = ui.Gamepad and "p" or ""

                if v737 .. v739 .. v741 .. v743 .. v744 ~= v40 then
                    build()
                end

                resize()
            end
        end

        local aimAssist = content:FindFirstChild("aimAssist", true)
        local shown = false

        if aimAssist and aimAssist:IsA("GuiObject") and v30.IsOpen then
            local v747
            shown = true
            v747 = aimAssist

            while v747 do
                if v747 ~= content then
                    if v747:IsA("GuiObject") and not v747.Visible then
                        shown = false
                    end

                    v747 = v747.Parent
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

    a23.Debug.keybinds = function(a750, id, a752)
        --[[
          line: 2362
          upvalues:
            openCapture (copy, index: 1)
            closeCapture (copy, index: 2)
            Keybinds (copy, index: 3)
            SettingsStore (copy, index: 4)
            v212 (ref,  index: 5)
            v213 (ref,  index: 6)
            ui4 (ref,  index: 7)
            v185 (ref,  index: 8)
        ]]
        if a750 == "capture" and type(id) == "string" then
            openCapture(id, (a752 or 1))
        elseif a750 == "cancel" then
            closeCapture()
        elseif a750 == "reset" then
            local v753 = Keybinds.ResetAll()
            SettingsStore.SaveKeybinds(v753)

            return v753
        end

        local v754 = {}

        for _, action in Keybinds.ACTIONS do
            v754[action.id] = table.concat(Keybinds.Get(action.id), ",")
        end

        local v757 = v212
        v754._capturing = if v213 then v213.id .. "#" .. v213.slot else false
        v754._card = v757 ~= nil and v757.layer.Visible
        v754._pad = if v757 then v757.line1.Text else nil
        v754._focus = v757 ~= nil and v757.box:IsFocused()
        v754._notice = if ui4 then ui4.Text else nil
        local section = next(v185) ~= nil
        v754._section = section

        return v754
    end

    local function guiName(key)
        --[[
          name: guiName
          line: 2393
          upvalues:
            v368 (ref, index: 1)
        ]]
        return if not key then nil elseif const v761 = v368[key] then "chip:" .. v761.id .. "#" .. v761.slot else key.Name
    end

    a23.Debug.padSettings = function(a762, key, a764)
        --[[
          line: 2403
          upvalues:
            v367 (ref,  index: 1)
            guiService (copy, index: 2)
            ui2 (ref,  index: 3)
            openPadCapture (copy, index: 4)
            v369 (ref,  index: 5)
            Keybinds (copy, index: 6)
            SettingsStore (copy, index: 7)
            paintPadBinds (copy, index: 8)
            v30 (copy, index: 9)
            ui (copy, index: 10)
            v368 (ref,  index: 11)
            v34 (ref,  index: 12)
            v675 (copy, index: 13)
            navChain (copy, index: 14)
            v212 (ref,  index: 15)
            v213 (ref,  index: 16)
            ui6 (ref,  index: 17)
            ui7 (ref,  index: 18)
            a23 (copy, index: 19)
        ]]
        local v765
        local capturing
        local v767

        if a762 == "select" and type(key) == "string" then
            local v768 = v367[key]

            if const v769 = v768 and v768[math.clamp((a764 or 1), 1, #v768)] then
                guiService.SelectedObject = v769.button
            end
        elseif a762 == "row" and type(key) == "string" then
            local selectedObject = ui2 and ui2:FindFirstChild(key, true)

            if selectedObject and selectedObject:IsA("GuiObject") then
                guiService.SelectedObject = selectedObject
            end
        elseif a762 == "nav" and type(key) == "string" then
            local selectedObject = guiService.SelectedObject

            if const selectedObject2 = selectedObject and selectedObject["NextSelection" .. key] then
                guiService.SelectedObject = selectedObject2
            end
        elseif a762 == "capture" and type(key) == "string" then
            local v773 = v367[key]
            local v774 = v773 and v773[math.clamp((a764 or 1), 1, (math.max(1, #v773)))]
            openPadCapture(key, (a764 or 1), (v774 and v774.button))
        elseif a762 == "reset" and v369 then
            local v775 = Keybinds.PadResetAll()
            SettingsStore.SavePadBinds(v775)
            paintPadBinds()
        end

        local selectedObject = guiService.SelectedObject
        local v777 = {open = v30.IsOpen, gamepad = ui.Gamepad}

        if selectedObject then
            v765 = if const v778 = v368[selectedObject] then "chip:" .. v778.id .. "#" .. v778.slot else selectedObject.Name
        else
            v765 = nil
        end

        v777.selected = v765 or false
        local v779 = selectedObject and v34[selectedObject]
        v777.slider = v779 and {key = v779.key, value = SettingsStore.Get(v779.key)} or false
        v777.nudgeSteps = v675.steps
        local chain = {}

        for _, v782 in navChain() do
            local parts = {}

            for _, item in v782.items do
                local v786

                if item then
                    v786 = if const v787 = v368[item] then "chip:" .. v787.id .. "#" .. v787.slot else item.Name
                else
                    v786 = nil
                end

                table.insert(parts, v786)
            end

            table.insert(chain, table.concat(parts, "|"))
        end

        v777.chain = chain

        if ui2 then
            v777.canvasY = math.floor(ui2.CanvasPosition.Y + 0.5)
            v777.view = math.floor(ui2.AbsoluteWindowSize.Y + 0.5)
            v777.canvasH = math.floor(ui2.AbsoluteCanvasSize.Y + 0.5)

            if selectedObject and selectedObject:IsDescendantOf(ui2) then
                local v788 = selectedObject.AbsolutePosition.Y - ui2.AbsolutePosition.Y
                v777.selTop, v777.selBottom = math.floor(v788 + 0.5), math.floor((v788 + selectedObject.AbsoluteSize.Y) + 0.5)
            end
        end

        local v789 = v212

        if v213 then
            local id = v213.id
            local slot = v213.slot
            local v792 = v213.pad and " pad" or " kb"
            capturing = id .. "#" .. slot .. v792
        else
            capturing = false
        end

        v777._capturing = capturing
        v777._card = v789 ~= nil and v789.layer.Visible
        v777._pad = if v789 then v789.line1.Text else nil

        if v789 then
            v767 = v789.holdHint.Visible and "hold B to cancel" or v789.line2.Text
        else
            v767 = nil
        end

        v777._hint = v767
        v777._notice = if ui6 and ui6.Visible and ui7 then ui7.Text else false
        local section = next(v367) ~= nil
        v777._section = section
        v777._resetEnabled = if v369 then v369.Instance.Selectable else nil
        v777._padCapturing = a23.PadCapturing == true
        local rows = {}

        for v795, v796 in v367 do
            local parts = {}

            for _, v799 in v796 do
                local glyph = v799.cap:FindFirstChild("Glyph")
                local v801 = v799.dash.Visible and "-"
                    or glyph and glyph.Visible and "img"
                    or v799.cap:FindFirstChild("Key").Text
                table.insert(parts, v801)
            end

            rows[v795] = table.concat(Keybinds.PadGet(v795), ",") .. " [" .. table.concat(parts, ",") .. "]"
        end

        v777.rows = rows

        return v777
    end

    a23.Debug.settingsOpen = function(a802, a803)
        --[[
          line: 2479
          upvalues:
            SettingsStore (copy, index: 1)
            a23 (copy, index: 2)
            content (copy, index: 3)
        ]]
        if type(a802) == "string" and type(a803) == "number" then
            SettingsStore.Set(a802, a803)
        end

        a23.MenuManager.Open("Settings")

        if type(a802) == "string" then
            task.wait(0.5)
            local v804 = content:FindFirstChild(a802, true)
            local v805 = content:FindFirstAncestorWhichIsA("ScrollingFrame") or content

            if v804 and v804:IsA("GuiObject") and v805:IsA("ScrollingFrame") then
                v805.CanvasPosition = Vector2.new(0, (math.max(0, (v804.AbsolutePosition.Y - v805.AbsolutePosition.Y + v805.CanvasPosition.Y) - 120)))
            end
        end

        return a23.MenuManager.IsOpen("Settings")
    end

    a23.MenuManager.Register(
        "Settings",
        {
            open = (function()
                --[[
                  name: open
                  line: 2496
                  upvalues:
                    ui (copy, index: 1)
                    a23 (copy, index: 2)
                    userInputService (copy, index: 3)
                    v77 (ref,  index: 4)
                    v40 (ref,  index: 5)
                    build (copy, index: 6)
                    v32 (ref,  index: 7)
                    SettingsStore (copy, index: 8)
                    v39 (ref,  index: 9)
                    state (copy, index: 10)
                    v64 (ref,  index: 11)
                    v45 (ref,  index: 12)
                    count (ref,  index: 13)
                    ui2 (ref,  index: 14)
                    resize (copy, index: 15)
                    v30 (copy, index: 16)
                    selectedObject (ref,  index: 17)
                    guiService (copy, index: 18)
                ]]
                local v806 = ui.Compact and "c" or "d"
                local v807 = ui.Touch and a23.OpenTouchEditor ~= nil
                local v808 = v807 and "t" or ""
                local v809 = not ui.Touch and userInputService.KeyboardEnabled and not ui.Gamepad
                local v810 = v809 and "k" or ""
                local v811 = ui.Touch or ui.Gamepad or v77
                local v812 = v811 and "a" or ""
                local v813 = ui.Gamepad and "p" or ""

                if v806 .. v808 .. v810 .. v812 .. v813 ~= v40 then
                    build()
                end

                for v814, v815 in v32 do
                    v815(SettingsStore.Get(v814), true)
                end

                v39.Instance.Visible = state.InMatch()

                if v64 then
                    v64.layer.Visible = false
                end

                v45 = false
                count += 1
                v39:SetText("LEAVE MATCH")

                if ui2 then
                    ui2.CanvasPosition = Vector2.zero
                end

                resize()
                v30:Open()

                if selectedObject and ui.Gamepad then
                    guiService.SelectedObject = selectedObject
                end
            end),
            close = (function(a816)
                --[[
                  name: close
                  line: 2517
                  upvalues:
                    v64 (ref,  index: 1)
                    closeCapture (copy, index: 2)
                    sel (ref,  index: 3)
                    v675 (copy, index: 4)
                    v43 (ref,  index: 5)
                    ui2 (ref,  index: 6)
                    ui (copy, index: 7)
                    theme (copy, index: 8)
                    guiService (copy, index: 9)
                    v30 (copy, index: 10)
                ]]
                if v64 then
                    v64.layer.Visible = false
                end

                closeCapture()
                sel = nil
                v675.token += 1
                v675.dir = 0
                v675.source = nil

                if const v817 = v43 then
                    v43 = nil

                    if ui2 then
                        ui2.ScrollingEnabled = true
                    end

                    ui.Tween(ui.GetScaleObj(v817.knob), theme.Tween.PopSmall, {Scale = 1})
                end

                local selectedObject = guiService.SelectedObject

                if selectedObject and selectedObject:IsDescendantOf(v30.Root) then
                    guiService.SelectedObject = nil
                end

                v30:Close(a816)
            end),
            select = (function()
                --[[
                  name: select
                  line: 2529
                  upvalues:
                    v213 (ref,  index: 1)
                    sel (ref,  index: 2)
                    navUsable (copy, index: 3)
                    selectedObject (ref,  index: 4)
                ]]
                if v213 and v213.pad then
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
                  line: 2540
                  upvalues:
                    v213 (ref,  index: 1)
                    closeCapture (copy, index: 2)
                    v64 (ref,  index: 3)
                    v39 (ref,  index: 4)
                    ui (copy, index: 5)
                    guiService (copy, index: 6)
                ]]
                if v213 then
                    if not v213.pad then
                        closeCapture()
                    end

                    return true
                end

                if not v64 or not v64.layer.Visible then
                    return false
                end

                if v64 then
                    v64.layer.Visible = false
                end

                if v39 and ui.Gamepad then
                    guiService.SelectedObject = v39.Instance
                end

                return true
            end)
        }
    )
end

return v7