local players = game:GetService("Players")
local contextActionService = game:GetService("ContextActionService")
local userInputService = game:GetService("UserInputService")
local v4 = {}
local v5 = {}
v5[Enum.KeyCode.ButtonX] = "ban"
v5[Enum.KeyCode.ButtonY] = "skip"
v5[Enum.KeyCode.DPadRight] = "innocent"
v5[Enum.KeyCode.DPadUp] = "back"
v5[Enum.KeyCode.DPadLeft] = "hide"
v5[Enum.KeyCode.ButtonR3] = "pov"
local o = Enum.KeyCode.O
local p = Enum.KeyCode.P

function v4.Init(a8)
    --[[
      name: Init
      line: 58
      upvalues:
        players (copy, index: 1)
        userInputService (copy, index: 2)
        v5 (copy, index: 3)
        contextActionService (copy, index: 4)
        p (copy, index: 5)
        o (copy, index: 6)
    ]]
    local v9
    local ui = a8.UI
    local theme = a8.Theme
    local state = a8.State
    local portraits = a8.Portraits
    local weaponIcon = a8.WeaponIcon
    local colors = theme.Colors
    local fonts = theme.Fonts
    local menuManager = a8.MenuManager
    local localPlayer = players.LocalPlayer
    local udim2FromOffset = UDim2.fromOffset
    local mod = false
    local timestamp = -math.huge
    local v22 = 0
    local timestamp2 = -math.huge

    local function txt(a25)
        --[[
          name: txt
          line: 70
          upvalues:
            colors (copy, index: 1)
            ui (copy, index: 2)
        ]]
        a25.AutoLocalize = false
        a25.BackgroundTransparency = 1
        a25.TextXAlignment = a25.TextXAlignment or Enum.TextXAlignment.Left
        a25.TextColor3 = a25.TextColor3 or colors.Text

        return ui.new("TextLabel", a25)
    end

    local function invoke(a27)
        --[[
          name: invoke
          line: 78
          upvalues:
            a8 (copy, index: 1)
        ]]
        local v28, v29, v30 = a8.Remotes.Invoke("OverwatchAction", a27)
        if not v28 then
            return false, false, "Couldn't reach the server. Try again."
        end

        return true, v29, v30
    end

    local v31 = nil
    local isBusy = false
    local refreshLobby = nil

    local function setCountText()
        --[[
          name: setCountText
          line: 91
          upvalues:
            v31 (ref, index: 1)
            v22 (ref, index: 2)
        ]]
        if v31 then
            local v35 = v31
            local v36 = not (0 < v22) and "OVERWATCH" or `OVERWATCH  ·  {v22}`
            v35:SetText(v36)
        end
    end

    local function pressNext()
        --[[
          name: pressNext
          line: 97
          upvalues:
            isBusy (ref,  index: 1)
            v31 (ref,  index: 2)
            a8 (copy, index: 3)
            v22 (ref,  index: 4)
        ]]
        if isBusy then
            return
        end

        isBusy = true

        if v31 then
            v31:SetText("FINDING A CASE…")
        end

        task.spawn(
            function()
                --[[
                  line: 105
                  upvalues:
                    a8 (copy, index: 1)
                    isBusy (ref,  index: 2)
                    v31 (ref,  index: 3)
                    v22 (ref,  index: 4)
                ]]
                local v38, v39, v40
                local v41, v42, v43 = a8.Remotes.Invoke("OverwatchAction", "Next")

                if v41 then
                    v38 = true
                    v39, v40 = v43, v42
                else
                    v38 = false
                    v40 = false
                    v39 = "Couldn't reach the server. Try again."
                end

                isBusy = false

                if v31 then
                    local v44 = v31
                    local v45 = not (0 < v22) and "OVERWATCH" or `OVERWATCH  ·  {v22}`
                    v44:SetText(v45)
                end

                if type(v39) == "string" and v39 ~= "" then
                    local toast = a8.Toast
                    local v47 = v38 and v40 == true and "info" or "warning"
                    toast(v39, v47)
                end
            end
        )
    end

    local function buildLobby()
        --[[
          name: buildLobby
          line: 118
        ]]
    end

    local function askMod()
        --[[
          name: askMod
          line: 157
          upvalues:
            mod (ref,  index: 1)
            timestamp (ref,  index: 2)
            a8 (copy, index: 3)
            v22 (ref,  index: 4)
            timestamp2 (ref,  index: 5)
            buildLobby (copy, index: 6)
            v31 (ref,  index: 7)
        ]]
        if mod or os.clock() - timestamp < 300 then
            return
        end

        timestamp = os.clock()

        task.spawn(
            function()
                --[[
                  line: 162
                  upvalues:
                    a8 (copy, index: 1)
                    mod (ref,  index: 2)
                    v22 (ref,  index: 3)
                    timestamp2 (ref,  index: 4)
                    buildLobby (copy, index: 5)
                    v31 (ref,  index: 6)
                ]]
                local v50, v51, v52
                local v53, v54, v55 = a8.Remotes.Invoke("OverwatchAction", "Status")

                if v53 then
                    v50 = true
                    v51, v52 = v54, v55
                else
                    v50 = false
                    v51 = false
                    v52 = "Couldn't reach the server. Try again."
                end

                if v50 and v51 == true then
                    mod = true
                    v22 = type(v52) ~= "table" and 0 or tonumber(v52.open) or 0
                    timestamp2 = os.clock()
                    buildLobby()

                    if v31 then
                        local v56 = v31
                        local v57 = not (0 < v22) and "OVERWATCH" or `OVERWATCH  ·  {v22}`
                        v56:SetText(v57)
                    end
                end
            end
        )
    end

    local v58 = nil
    local v59 = {}
    local v60 = nil
    local v61 = 0
    local v62 = ""
    local v63 = false
    local v64 = false
    local v65 = nil
    local v66 = false
    local v67 = nil
    local v68 = nil
    local number = 0
    local v70 = false
    local v71 = nil
    local playerScripts = script:FindFirstAncestorWhichIsA("PlayerScripts")
        or players.LocalPlayer:FindFirstChildOfClass("PlayerScripts")
    local replay = playerScripts and playerScripts:FindFirstChild("Replay")

    if const livePov = replay and replay:FindFirstChild("LivePov") then
        if livePov:IsA("ModuleScript") then
            local success, result = pcall(require, livePov)

            if success then
                if type(result) ~= "table" then
                    v9 = v71
                else
                    pcall(result.Start)
                    v9 = result
                end
            else
                v9 = v71
            end
        else
            v9 = v71
        end
    else
        v9 = v71
    end

    local v77 = nil
    local v78 = 0

    local function W_()
        --[[
          name: W_
          line: 205
          upvalues:
            ui (copy, index: 1)
        ]]
        if ui.Compact then
            return 312
        end

        return 360
    end

    local function ago(a81: number)
        --[[
          name: ago
          line: 209
        ]]
        local v82 = math.max(0, (math.floor(a81)))

        if v82 < 60 then
            return "just now"
        end

        if v82 < 3600 then
            return (`{v82 // 60}m ago`)
        end

        if v82 < 86400 then
            return (`{v82 // 3600}h ago`)
        end

        return (`{v82 // 86400}d ago`)
    end

    local function ageText(a84)
        --[[
          name: ageText
          line: 221
        ]]
        local number = tonumber(a84)
        if not number then
            return "?"
        end

        if number < 60 then
            return (`{(math.floor(number))} d`)
        end

        if number < 730 then
            return (`{(math.floor(number / 30.4))} mo`)
        end

        return string.format("%.1f y", number / 365)
    end

    local function cell(name, a88, a89: number, a90, text)
        --[[
          name: cell
          line: 234
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            v59 (ref,  index: 4)
            fonts (copy, index: 5)
        ]]
        local parent = ui.new("Frame", {Name = name, Position = udim2FromOffset(a88, a89), Size = udim2FromOffset(a90, 56), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, (ui.Corner(10)), Parent = v59.body})
        local v93 = {Name = "Title", TextSize = 11, Text = text, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Position = udim2FromOffset(10, 6), Size = UDim2.new(1, -20, 0, 13), Parent = parent, AutoLocalize = false, BackgroundTransparency = 1}
        v93.TextXAlignment = v93.TextXAlignment or Enum.TextXAlignment.Left
        v93.TextColor3 = v93.TextColor3 or colors.Text
        ui.new("TextLabel", v93)
        local v94 = {Name = "Value", Text = "", TextSize = 22, FontFace = fonts.Display, Position = udim2FromOffset(10, 19), Size = UDim2.new(1, -20, 0, 22), TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent, AutoLocalize = false, BackgroundTransparency = 1}
        v94.TextXAlignment = v94.TextXAlignment or Enum.TextXAlignment.Left
        v94.TextColor3 = v94.TextColor3 or colors.Text
        local ui2 = ui.new("TextLabel", v94)
        local v96 = {Name = "Sub", Text = "", TextSize = 11, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Position = udim2FromOffset(10, 40), Size = UDim2.new(1, -20, 0, 12), TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent, AutoLocalize = false, BackgroundTransparency = 1}
        v96.TextXAlignment = v96.TextXAlignment or Enum.TextXAlignment.Left
        v96.TextColor3 = v96.TextColor3 or colors.Text

        return ui2, (ui.new("TextLabel", v96))
    end

    local layoutCard = nil
    local paint = nil
    local press = nil
    local applyPov = nil
    local v101 = nil

    local function canvas()
        --[[
          name: canvas
          line: 251
          upvalues:
            a8 (copy, index: 1)
        ]]
        return a8.Canvas.HUD
    end

    local function savePrefs()
        --[[
          name: savePrefs
          line: 255
          upvalues:
            v66 (ref,  index: 1)
            a8 (copy, index: 2)
            v65 (ref,  index: 3)
            v64 (ref,  index: 4)
            v70 (ref,  index: 5)
        ]]
        v66 = true
        local taskSpawn = task.spawn
        local invoke = a8.Remotes.Invoke
        local v106 = "OverwatchAction"
        local v107 = "Prefs"
        local v108 = {x = if v65 then v65.x else 0}
        v108.y = not v65 and 0 or v65.y
        v108.h = v64
        local set = v65 ~= nil
        v108.set = set
        v108.p = v70
        taskSpawn(invoke, v106, v107, v108)
    end

    local function placeCard()
        --[[
          name: placeCard
          line: 261
          upvalues:
            v58 (ref,  index: 1)
            v65 (ref,  index: 2)
            a8 (copy, index: 3)
        ]]
        local v111 = v58
        if not v111 then
            return
        end

        if not v65 then
            v111.AnchorPoint = Vector2.new(0, 0.5)
            v111.Position = UDim2.new(0, 16, 0.5, 0)

            return
        end

        local hud = a8.Canvas.HUD
        local absoluteSize = hud.AbsoluteSize
        local absoluteSize2 = v111.AbsoluteSize

        if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
            return
        end

        local maxValue = math.max(0, 1 - (absoluteSize2.X / absoluteSize.X))
        local maxValue2 = math.max(0, 1 - (absoluteSize2.Y / absoluteSize.Y))
        v65.x = math.clamp(v65.x, 0, maxValue)
        v65.y = math.clamp(v65.y, 0, maxValue2)
        v111.AnchorPoint = Vector2.new(0, 0)
        v111.Position = UDim2.fromScale(v65.x, v65.y)
    end

    local function dragTo(absolutePosition, a119)
        --[[
          name: dragTo
          line: 285
          upvalues:
            v58 (ref,  index: 1)
            a8 (copy, index: 2)
            v65 (ref,  index: 3)
            placeCard (ref,  index: 4)
        ]]
        if not v58 then
            return
        end

        local hud = a8.Canvas.HUD
        local absoluteSize = hud.AbsoluteSize

        if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
            return
        end

        local v122 = absolutePosition + a119 - hud.AbsolutePosition
        v65 = {x = v122.X / absoluteSize.X, y = v122.Y / absoluteSize.Y}
        placeCard()
    end

    local function resetPos()
        --[[
          name: resetPos
          line: 300
          upvalues:
            v65 (ref,  index: 1)
            placeCard (ref,  index: 2)
            savePrefs (copy, index: 3)
        ]]
        v65 = nil
        placeCard()
        savePrefs()
    end

    local timestamp3 = -math.huge
    local v125 = Vector2.zero

    local function hookDrag(ui)
        --[[
          name: hookDrag
          line: 309
          upvalues:
            v59 (ref,  index: 1)
            timestamp3 (ref,  index: 2)
            v125 (ref,  index: 3)
            v65 (ref,  index: 4)
            placeCard (ref,  index: 5)
            savePrefs (copy, index: 6)
            v58 (ref,  index: 7)
            userInputService (copy, index: 8)
            dragTo (copy, index: 9)
        ]]
        ui.InputBegan:Connect(
            function(a128)
                --[[
                  line: 310
                  upvalues:
                    v59 (ref,  index: 1)
                    timestamp3 (ref,  index: 2)
                    v125 (ref,  index: 3)
                    v65 (ref,  index: 4)
                    placeCard (ref,  index: 5)
                    savePrefs (copy, index: 6)
                    v58 (ref,  index: 7)
                    userInputService (copy, index: 8)
                    dragTo (copy, index: 9)
                ]]
                local userInputType = a128.UserInputType

                if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
                    return
                end

                local vector2 = Vector2.new(a128.Position.X, a128.Position.Y)
                local hide = v59.hide

                if hide and hide.Visible then
                    local absolutePosition = hide.AbsolutePosition
                    local absoluteSize = hide.AbsoluteSize
                    local x = vector2.X

                    if absolutePosition.X <= x and vector2.X <= absolutePosition.X + absoluteSize.X then
                        local y = vector2.Y

                        if absolutePosition.Y <= y and vector2.Y <= absolutePosition.Y + absoluteSize.Y then
                            return
                        end
                    end
                end

                if os.clock() - timestamp3 < 0.35 and (vector2 - v125).Magnitude < 16 then
                    timestamp3 = -math.huge
                    v65 = nil
                    placeCard()
                    savePrefs()

                    return
                end

                timestamp3 = os.clock()
                v125 = vector2
                local v136 = v58
                if not v136 then
                    return
                end

                local absolutePosition = v136.AbsolutePosition
                local v138 = false
                local inputEndedConnection = nil

                local inputChangedConnection = userInputService.InputChanged:Connect(
                    function(input: InputObject)
                        --[[
                          line: 337
                          upvalues:
                            a128 (copy, index: 1)
                            userInputType (copy, index: 2)
                            vector2 (copy, index: 3)
                            v138 (ref,  index: 4)
                            dragTo (copy, index: 5)
                            absolutePosition (copy, index: 6)
                        ]]
                        if (input == a128)
                            or (userInputType == Enum.UserInputType.MouseButton1
                                and input.UserInputType == Enum.UserInputType.MouseMovement)
                        then
                            local v142 = Vector2.new(input.Position.X, input.Position.Y) - vector2

                            if v138 or 4 < v142.Magnitude then
                                v138 = true
                                dragTo(absolutePosition, v142)
                            end
                        end
                    end
                )

                inputEndedConnection = userInputService.InputEnded:Connect(
                    function(input: InputObject)
                        --[[
                          line: 347
                          upvalues:
                            a128 (copy, index: 1)
                            userInputType (copy, index: 2)
                            inputChangedConnection (ref,  index: 3)
                            inputEndedConnection (ref,  index: 4)
                            v138 (ref,  index: 5)
                            savePrefs (copy, index: 6)
                        ]]
                        if input == a128
                            or userInputType == Enum.UserInputType.MouseButton1
                                and input.UserInputType == Enum.UserInputType.MouseButton1
                        then
                            inputChangedConnection:Disconnect()
                            inputEndedConnection:Disconnect()

                            if v138 then
                                savePrefs()
                            end
                        end
                    end
                )
            end
        )
    end

    local buildTab = nil

    local function paintTab()
        --[[
          name: paintTab
          line: 361
          upvalues:
            v77 (ref,  index: 1)
            v64 (ref,  index: 2)
            a8 (copy, index: 3)
            buildTab (ref,  index: 4)
            v60 (ref,  index: 5)
            v78 (ref,  index: 6)
            colors (copy, index: 7)
        ]]
        if not v77 then
            if not v64 or not a8.OverwatchActive then
                return
            end

            buildTab()
        end

        local overwatchActive = v64 and a8.OverwatchActive == true
        v77.Instance.Visible = overwatchActive

        if not overwatchActive then
            return
        end

        local v147 = if v60 then tostring(v60.display or v60.name or "") else ""
        local label = v77.label

        if os.clock() < v78 then
            return
        end

        label.Text = v147 == "" and "OVERWATCH" or `OVERWATCH · {v147}`
        label.TextColor3 = colors.Text
    end

    local function flashTab(text, textColor3)
        --[[
          name: flashTab
          line: 382
          upvalues:
            v77 (ref,  index: 1)
            v64 (ref,  index: 2)
            v78 (ref,  index: 3)
            ui (copy, index: 4)
            paintTab (copy, index: 5)
        ]]
        if not v77 or not v64 then
            return
        end

        v78 = os.clock() + 3
        v77.label.Text = text
        v77.label.TextColor3 = textColor3
        ui.Pop(v77.Instance, 0.94)
        task.delay(3.05, paintTab)
    end

    buildTab = function()
        --[[
          name: buildTab
          line: 393
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            a8 (copy, index: 4)
            fonts (copy, index: 5)
            press (ref,  index: 6)
            v77 (ref,  index: 7)
        ]]
        local newUi = ui.new
        local v153 = {Name = "OverwatchTab", Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0)}
        local v154 = ui.Compact and 168 or 196
        v153.Size = udim2FromOffset(v154, 48)
        v153.BackgroundColor3 = colors.Panel
        v153.BackgroundTransparency = 0.15
        v153.Visible = false
        v153.ZIndex = 30
        v153[1] = (ui.Corner(12))
        v153.Parent = a8.Canvas.HUD
        local parent = newUi("TextButton", v153)
        ui.Stroke(colors.Accent, 1.5, 0.35).Parent = parent
        ui.Glyph("eye", 18, colors.Accent, {ZIndex = 31, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Parent = parent})
        local v156 = {Name = "Text", Text = "OVERWATCH", TextSize = 12, ZIndex = 31, FontFace = fonts.Heavy, Position = udim2FromOffset(38, 0), Size = UDim2.new(1, -72, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent, AutoLocalize = false, BackgroundTransparency = 1}
        v156.TextXAlignment = v156.TextXAlignment or Enum.TextXAlignment.Left
        v156.TextColor3 = v156.TextColor3 or colors.Text
        local label = ui.new("TextLabel", v156)
        ui.KeyCap("O", {Height = 20, TextSize = 11, ZIndex = 31, Gamepad = Enum.KeyCode.DPadLeft, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Parent = parent})
        parent.Activated:Connect(
            function()
                --[[
                  line: 412
                  upvalues:
                    press (ref, index: 1)
                ]]
                press("hide")
            end
        )
        v77 = {Instance = parent, label = label}
    end

    local function setHidden(hidden)
        --[[
          name: setHidden
          line: 418
          upvalues:
            v64 (ref,  index: 1)
            v58 (ref,  index: 2)
            a8 (copy, index: 3)
            placeCard (ref,  index: 4)
            ui (copy, index: 5)
            paintTab (copy, index: 6)
        ]]
        v64 = hidden

        if v58 then
            v58.Visible = a8.OverwatchActive == true and not v64

            if v58.Visible then
                placeCard()
                ui.Unfade(v58)
            end
        end

        paintTab()
    end

    local offSuspect = nil
    local formattedText = ""

    local function suspectDown()
        --[[
          name: suspectDown
          line: 431
          upvalues:
            v60 (ref,  index: 1)
            state (copy, index: 2)
        ]]
        local member = v60 and state.FindMember(v60.fighter)
        return member ~= nil and member.alive == false
    end

    local function buildCard()
        --[[
          name: buildCard
          line: 437
          upvalues:
            v58 (ref,  index: 1)
            v59 (ref,  index: 2)
            ui (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            colors (copy, index: 5)
            a8 (copy, index: 6)
            fonts (copy, index: 7)
            press (ref,  index: 8)
            hookDrag (ref,  index: 9)
            theme (copy, index: 10)
            cell (copy, index: 11)
            v5 (copy, index: 12)
            v60 (ref,  index: 13)
            v62 (ref,  index: 14)
            number (ref,  index: 15)
            v61 (ref,  index: 16)
            applyPov (ref,  index: 17)
            offSuspect (ref,  index: 18)
            state (copy, index: 19)
            formattedText (ref,  index: 20)
            paint (ref,  index: 21)
            v101 (ref,  index: 22)
            layoutCard (ref,  index: 23)
        ]]
        if v58 then
            v58:Destroy()
        end

        v59 = {}
        local v165 = ui.Compact and 312 or 360
        local parent = ui.Panel({Name = "OverwatchCard", BackgroundTransparency = 0.1, Visible = false, ZIndex = 30, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Size = udim2FromOffset(v165, 100), Trim = colors.Accent, Parent = a8.Canvas.HUD})
        v58 = parent
        local ui2 = ui.new("Frame", {Name = "Head", Active = true, Position = udim2FromOffset(14, 8), Size = UDim2.new(1, -28, 0, 36), Parent = parent})
        v59.headBar = ui2
        ui.Glyph("eye", 18, colors.Accent, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Parent = ui2})
        local v168 = v59
        local v169 = {Name = "Tag", Text = "OVERWATCH", TextSize = 13, FontFace = fonts.Heavy, TextColor3 = colors.Accent, Position = udim2FromOffset(24, 0), Size = UDim2.new(1, -228, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2, AutoLocalize = false, BackgroundTransparency = 1}
        v169.TextXAlignment = v169.TextXAlignment or Enum.TextXAlignment.Left
        v169.TextColor3 = v169.TextColor3 or colors.Text
        v168.tag = ui.new("TextLabel", v169)
        local v170 = v59
        local v171 = {Name = "Timer", Text = "0:00", TextSize = 20, FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -74, 0.5, 0), Size = udim2FromOffset(58, 30), Parent = ui2, AutoLocalize = false, BackgroundTransparency = 1}
        v171.TextXAlignment = v171.TextXAlignment or Enum.TextXAlignment.Left
        v171.TextColor3 = v171.TextColor3 or colors.Text
        v170.timer = ui.new("TextLabel", v171)
        v59.keyHint = ui.KeyCap("O", {Height = 20, TextSize = 11, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -44, 0.5, 0), Parent = ui2})
        v59.hide = ui.IconButton(
            {
                Name = "Hide",
                IconName = "cross",
                IconScale = 0.5,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = udim2FromOffset(36, 36),
                Color = colors.Raised,
                Parent = ui2,
                OnClick = (function()
                    --[[
                      name: OnClick
                      line: 462
                      upvalues:
                        press (ref, index: 1)
                    ]]
                    press("hide")
                end)
            }
        )
        ui.PadCap(Enum.KeyCode.DPadLeft, {Height = 18, ZIndex = 35, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, -4, 0.5, 0), Parent = v59.hide})
        v59.pov = ui.Button({Name = "Pov", Text = "POV", TextSize = 11, Style = "Primary", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -136, 0.5, 0), Size = udim2FromOffset(64, 30), Parent = ui2})
        local text = v59.pov.Instance:FindFirstChild("Text", true)

        if text and text:IsA("TextLabel") then
            text.AutoLocalize = false
        end

        v59.pov.Activated:Connect(
            function()
                --[[
                  line: 472
                  upvalues:
                    press (ref, index: 1)
                ]]
                press("pov")
            end
        )
        ui.PadCap(Enum.KeyCode.ButtonR3, {Height = 18, ZIndex = 35, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0), Parent = v59.pov.Instance})
        hookDrag(ui2)
        local ui3 = ui.new("Frame", {Name = "Body", Position = udim2FromOffset(14, 50), Size = UDim2.new(1, -28, 0, 10), Parent = parent})
        v59.body = ui3
        local v174 = v165 - 28
        v59.head = ui.new("ImageLabel", {Name = "Headshot", Position = udim2FromOffset(0, 0), Size = udim2FromOffset(64, 64), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
        v59.headStroke = ui.Stroke(colors.Ally, 2.5, 0.1)
        v59.headStroke.Parent = v59.head
        local v175 = v59
        local v176 = {Name = "Name", Text = "", TextSize = 24, FontFace = fonts.Display, Position = udim2FromOffset(76, 2), Size = UDim2.new(1, -76, 0, 28), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v176.TextXAlignment = v176.TextXAlignment or Enum.TextXAlignment.Left
        v176.TextColor3 = v176.TextColor3 or colors.Text
        v175.name = ui.new("TextLabel", v176)
        local v177 = v59
        local v178 = {Name = "Handle", Text = "", TextSize = 14, FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Position = udim2FromOffset(76, 30), Size = UDim2.new(1, -76, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v178.TextXAlignment = v178.TextXAlignment or Enum.TextXAlignment.Left
        v178.TextColor3 = v178.TextColor3 or colors.Text
        v177.handle = ui.new("TextLabel", v178)
        local v179 = v59
        local v180 = {Name = "Team", Text = "", TextSize = 12, FontFace = fonts.Heavy, TextColor3 = colors.Ally, Position = udim2FromOffset(76, 48), Size = UDim2.new(1, -76, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v180.TextXAlignment = v180.TextXAlignment or Enum.TextXAlignment.Left
        v180.TextColor3 = v180.TextColor3 or colors.Text
        v179.team = ui.new("TextLabel", v180)
        v59.strip = ui.new("Frame", {Name = "Strip", Position = udim2FromOffset(0, 74), Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = colors.Warning, BackgroundTransparency = 0.8, Visible = false, (ui.Corner(8)), Parent = ui3})
        local v181 = v59
        local v182 = {Name = "Text", Text = "", TextSize = 13, FontFace = fonts.Heavy, TextColor3 = colors.Warning, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = v59.strip, AutoLocalize = false, BackgroundTransparency = 1}
        v182.TextXAlignment = v182.TextXAlignment or Enum.TextXAlignment.Left
        v182.TextColor3 = v182.TextColor3 or colors.Text
        v181.stripText = ui.new("TextLabel", v182)
        local v183 = (v174 - 8) // 2
        v59.grid = ui.new("Frame", {Name = "Grid", Position = udim2FromOffset(0, 74), Size = UDim2.new(1, 0, 0, 120), Parent = ui3})

        local function gcell(name, a186: number, a187: number, text)
            --[[
              name: gcell
              line: 494
              upvalues:
                v59 (ref,  index: 1)
                cell (copy, index: 2)
                v183 (copy, index: 3)
            ]]
            local body = v59.body
            v59.body = v59.grid
            local v190, v191 = cell(name, a186, a187, v183, text)
            v59.body = body

            return v190, v191
        end

        local v192 = v59
        local v193 = v59
        local body = v59.body
        v59.body = v59.grid
        local reports, reportsSub = cell("Reports", 0, 0, v183, "REPORTS")
        v59.body = body
        v192.reports = reports
        v193.reportsSub = reportsSub
        local v197 = v59
        local v198 = v59
        local v199 = v183 + 8
        local body2 = v59.body
        v59.body = v59.grid
        local punish, punishSub = cell("Punishments", v199, 0, v183, "PUNISHMENTS")
        v59.body = body2
        v197.punish = punish
        v198.punishSub = punishSub
        local v203 = v59
        local v204 = v59
        local body3 = v59.body
        v59.body = v59.grid
        local age, ageSub = cell("Account", 0, 64, v183, "ACCOUNT AGE")
        v59.body = body3
        v203.age = age
        v204.ageSub = ageSub
        local v208 = v59
        local v209 = v59
        local v210 = v183 + 8
        local body4 = v59.body
        v59.body = v59.grid
        local kd, kdSub = cell("KD", v210, 64, v183, "K / D")
        v59.body = body4
        v208.kd = kd
        v209.kdSub = kdSub
        local v214 = v59
        local v215 = {Name = "Reasons", Text = "", TextSize = 13, FontFace = fonts.Bold, TextColor3 = colors.TextDim, Position = udim2FromOffset(0, 202), Size = UDim2.new(1, 0, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v215.TextXAlignment = v215.TextXAlignment or Enum.TextXAlignment.Left
        v215.TextColor3 = v215.TextColor3 or colors.Text
        v214.reasons = ui.new("TextLabel", v215)
        v59.gear = ui.new("Frame", {Name = "Loadout", Position = udim2FromOffset(0, 224), Size = UDim2.new(1, 0, 0, 36), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui3})
        local v216 = v59
        local v217 = {Name = "Times", Text = "", TextSize = 12, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Position = udim2FromOffset(0, 266), Size = UDim2.new(1, 0, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v217.TextXAlignment = v217.TextXAlignment or Enum.TextXAlignment.Left
        v217.TextColor3 = v217.TextColor3 or colors.Text
        v216.times = ui.new("TextLabel", v217)
        local v218 = (v174 - 16) // 3

        local function vbutton(name: string, text: string, style: string, a223, a224: string)
            --[[
              name: vbutton
              line: 510
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                v218 (copy, index: 3)
                ui3 (copy, index: 4)
                press (ref,  index: 5)
            ]]
            local textSize
            local button = ui.Button
            local v227 = {Name = name, Text = text}

            if ui.Compact then
                textSize = 14
            else
                textSize = 15
            end

            v227.TextSize = textSize
            v227.Style = style
            v227.Position = udim2FromOffset(a223, 290)
            v227.Size = udim2FromOffset(v218, 46)
            v227.Parent = ui3
            local v228 = button(v227)
            local text2 = v228.Instance:FindFirstChild("Text", true)

            if text2 and text2:IsA("TextLabel") then
                text2.AutoLocalize = false
            end

            v228.Activated:Connect(
                function()
                    --[[
                      line: 516
                      upvalues:
                        press (ref,  index: 1)
                        a224 (copy, index: 2)
                    ]]
                    press(a224)
                end
            )

            return v228
        end

        v59.ban = vbutton("Ban", "BAN", "Danger", 0, "ban")
        v59.skip = vbutton("Skip", "SKIP", "Primary", v218 + 8, "skip")
        v59.innocent = vbutton("Innocent", "INNOCENT", "Success", (v218 + 8) * 2, "innocent")

        for v230, v231 in v5 do
            local v232

            if v231 == "ban" then
                v232 = v59.ban
            elseif v231 ~= "skip" then
                v232 = if v231 == "innocent" then v59.innocent else nil
            else
                v232 = v59.skip
            end

            if v232 then
                ui.PadCap(v230, {Height = 20, ZIndex = 35, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0), Parent = v232.Instance})
            end
        end

        local v233 = v59
        local button = ui.Button
        local v235 = {Name = "Back", Text = "BACK TO SUSPECT", TextSize = 11, Style = "Primary", Visible = false, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -3, 0.5, 0)}
        local v236 = ui.Compact and 118 or 130
        v235.Size = udim2FromOffset(v236, 24)
        v235.Parent = v59.strip
        v233.back = button(v235)
        local text2 = v59.back.Instance:FindFirstChild("Text", true)

        if text2 and text2:IsA("TextLabel") then
            text2.AutoLocalize = false
        end

        v59.back.Activated:Connect(
            function()
                --[[
                  line: 537
                  upvalues:
                    press (ref, index: 1)
                ]]
                press("back")
            end
        )
        ui.PadCap(Enum.KeyCode.DPadUp, {Height = 18, ZIndex = 35, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, -4, 0.5, 0), Parent = v59.back.Instance})

        local function sbutton(name: string, text: string, style: string, a242: number, a243: string)
            --[[
              name: sbutton
              line: 542
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                v59 (ref,  index: 3)
                press (ref,  index: 4)
            ]]
            local button = ui.Button
            local v245 = {TextSize = 11, Visible = false, Name = name, Text = text, Style = style, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, a242)}
            local v246 = ui.Compact and 104 or 116
            v245.Size = udim2FromOffset(v246, 28)
            v245.Parent = v59.strip
            local v247 = button(v245)
            local text2 = v247.Instance:FindFirstChild("Text", true)

            if text2 and text2:IsA("TextLabel") then
                text2.AutoLocalize = false
            end

            v247.Activated:Connect(
                function()
                    --[[
                      line: 548
                      upvalues:
                        press (ref,  index: 1)
                        a243 (copy, index: 2)
                    ]]
                    press(a243)
                end
            )

            return v247
        end

        v59.wait = sbutton("Wait", "KEEP WAITING", "Primary", 4, "wait")
        v59.nextCase = sbutton("NextCase", "NEXT CASE", "Dark", 36, "next")
        v59.totalH = 400

        ui.Every(
            parent,
            0.5,
            function()
                --[[
                  line: 556
                  upvalues:
                    parent (copy, index: 1)
                    v60 (ref,  index: 2)
                    v62 (ref,  index: 3)
                    number (ref,  index: 4)
                    v61 (ref,  index: 5)
                    applyPov (ref,  index: 6)
                    v59 (ref,  index: 7)
                    offSuspect (ref,  index: 8)
                    state (copy, index: 9)
                    formattedText (ref,  index: 10)
                    paint (ref,  index: 11)
                    v101 (ref,  index: 12)
                ]]
                if parent.Visible and v60 then
                    local v249
                    local v250 = if v62 == "follow" then number else math.max(0, (math.floor(os.clock() - v61)))
                    applyPov()
                    v59.timer.Text = string.format("%d:%02d", v250 // 60, v250 % 60)
                    local v251 = offSuspect()
                    local v252 = v251

                    if v252 then
                        local member = v60 and state.FindMember(v60.fighter)
                        v249 = member ~= nil and member.alive == false
                    else
                        v249 = v252
                    end

                    if `{v251}{v249}` ~= formattedText then
                        paint()
                    end

                    if v62 == "left" and v101 then
                        paint()
                    end

                    if v62 == "" or v62 == "follow" then
                        local v254 = 20 - v250
                        local innocent = v59.innocent
                        local v256 = not (0 < v254) and "INNOCENT" or `INNOCENT {v254}`
                        innocent:SetText(v256)
                        local innocent2 = v59.innocent
                        innocent2:SetEnabled(v254 <= 0)
                    end
                end
            end
        )

        layoutCard()
    end

    layoutCard = function()
        --[[
          name: layoutCard
          line: 579
          upvalues:
            v58 (ref,  index: 1)
            v59 (ref,  index: 2)
            udim2FromOffset (copy, index: 3)
            ui (copy, index: 4)
            placeCard (ref,  index: 5)
        ]]
        local v258 = v58
        if not v258 then
            return
        end

        local v259 = not v59.strip.Visible and 0 or v59.strip.Size.Y.Offset + 8
        v59.grid.Position = udim2FromOffset(0, 74 + v259)
        v59.reasons.Position = udim2FromOffset(0, 202 + v259)
        v59.gear.Position = udim2FromOffset(0, 224 + v259)
        v59.times.Position = udim2FromOffset(0, 266 + v259)

        for _, v261 in {v59.ban, v59.skip, v59.innocent} do
            v261.Instance.Position = UDim2.fromOffset(v261.Instance.Position.X.Offset, 290 + v259)
        end

        v59.body.Visible = true
        local v262 = ui.Compact and 312 or 360
        v258.Size = udim2FromOffset(v262, v59.totalH + v259)
        placeCard()
    end

    local function teamColor(a264)
        --[[
          name: teamColor
          line: 598
          upvalues:
            colors (copy, index: 1)
        ]]
        if a264 == 2 then
            return colors.Enemy
        end

        return colors.Ally
    end

    offSuspect = function()
        --[[
          name: offSuspect
          line: 603
          upvalues:
            state (copy, index: 1)
            v60 (ref,  index: 2)
            v62 (ref,  index: 3)
        ]]
        local v265 = state.Get("SpectateTargetId")
        return v60 ~= nil
            and v62 ~= "left"
            and type(v265) == "string"
            and v265 ~= ""
            and v265 ~= tostring(v60.fighter)
    end

    local function paintLive()
        --[[
          name: paintLive
          line: 609
          upvalues:
            v60 (ref,  index: 1)
            v58 (ref,  index: 2)
            state (copy, index: 3)
            v67 (ref,  index: 4)
            v59 (ref,  index: 5)
            v62 (ref,  index: 6)
            v68 (ref,  index: 7)
            colors (copy, index: 8)
        ]]
        if not v60 or not v58 then
            return
        end

        local number
        local number2
        local v269
        local v270
        local v271
        local tot
        local member, v274 = state.FindMember(v60.fighter)
        local v275 = v67

        if v275 then
            number = tonumber(v275.k) or 0
        else
            number = if member then tonumber(member.kills) or 0 else tonumber(v60.kills) or 0
        end

        if v275 then
            number2 = tonumber(v275.d) or 0
        else
            number2 = if member then tonumber(member.deaths) or 0 else tonumber(v60.deaths) or 0
        end

        if v275 then
            v269 = tonumber(v275.a) or 0
        else
            v269 = not member and 0 or tonumber(member.assists) or 0
        end

        if v275 then
            v270 = tonumber(v275.dmg) or 0
        else
            v270 = not member and 0 or tonumber(member.damage) or 0
        end

        v59.kd.Text = `{number} / {number2}`

        if v275 and 0 < (tonumber(v275.team) or 0) then
            v271 = tonumber(v275.team)
        else
            v271 = nil
        end

        if not v271 then
            v271 = v274

            if not v271 then
                v271 = tonumber(v60.team)
                v271 = v271 or 0
            end
        end

        local v276 = if v275 then v275.alive ~= false else member == nil or member.alive ~= false
        local v277 = (v62 == "left" or member and member.connected == false) and " · left"
            or v276 and ""
            or " · down"
        v59.kdSub.Text = `{v269} A · {math.floor(v270)} DMG{v277}`

        if not v275 or type(v275.tot) ~= "table" then
            tot = nil
        else
            tot = v275.tot
        end

        if not tot then
            if not v68 or type(v68.tot) ~= "table" then
                tot = nil
            else
                tot = v68.tot
            end

            if not tot then
                if type(v60.tot) ~= "table" then
                    tot = nil
                else
                    tot = v60.tot
                end
            end
        end

        local v278 = not tot and 0 or tonumber(tot.n) or 0

        if v62 ~= "follow" then
            if 0 < v278 and tot then
                v59.kdSub.Text = `{v269} A · {math.floor(v270)} DMG · all {v278 + 1}: {number + (tonumber(tot.k)
                    or 0)}/{number2 + (tonumber(tot.d) or 0)}{v277}`
            end
        else
            local v279 = not tot and 0 or tonumber(tot.k) or 0
            local v280 = not tot and 0 or tonumber(tot.d) or 0
            v59.kd.Text = `{v279} / {v280}`
            local kdSub = v59.kdSub
            local v282 = v278 ~= 1 and "es" or ""
            local v283 = not tot and 0 or tonumber(tot.a) or 0
            local v284 = not tot and 0 or tonumber(tot.dmg) or 0
            kdSub.Text = `{v278} match{v282} · {v283} A · {(math.floor(v284))} DMG`
        end

        if v275 and type(v275.w) == "table" and 0 < v271 then
            local v285
            local number3 = tonumber(v275.w[v271]) or 0
            local v287 = 0
            v285 = v287

            for v288, v289 in v275.w do
                if v288 ~= v271 then
                    v285 = math.max(v285, (tonumber(v289) or 0))
                end
            end

            v59.tag.Text = `ROUND {tonumber(v275.rd) or 0}  ·  {number3}–{v285}`
        end

        if v62 == "follow" then
            v59.tag.Text = "OVERWATCH  ·  FOLLOWING"
        end

        local v290 = if v271 == 2 then colors.Enemy else colors.Ally
        v59.headStroke.Color = v290
        local text = if 0 < v271 and state.Match and state.Match.teams and state.Match.teams[v271] then tostring((state.Match.teams[v271].name
            or "")) else tostring((v60.teamName or ""))
        v59.team.Text = text == "" and "" or string.upper(text)
        v59.team.TextColor3 = v290:Lerp(colors.Text, 0.15)
    end

    paint = function()
        --[[
          name: paint
          line: 656
          upvalues:
            v58 (ref,  index: 1)
            buildCard (copy, index: 2)
            v60 (ref,  index: 3)
            v59 (ref,  index: 4)
            state (copy, index: 5)
            portraits (copy, index: 6)
            colors (copy, index: 7)
            ui (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            weaponIcon (copy, index: 10)
            v62 (ref,  index: 11)
            v101 (ref,  index: 12)
            v68 (ref,  index: 13)
            offSuspect (ref,  index: 14)
            formattedText (ref,  index: 15)
            localPlayer (copy, index: 16)
            v70 (ref,  index: 17)
            paintLive (copy, index: 18)
            layoutCard (ref,  index: 19)
        ]]
        local formattedText2
        local v293
        local v294
        local formattedText3
        local formattedText4
        local v297
        local text3
        local v299
        local formattedText5
        local formattedText6
        local v302
        local v303

        if not v58 then
            buildCard()
        end

        local v304 = v60
        if not v304 then
            return
        end

        local number = tonumber(v304.uid) or 0
        local head = v59.head

        if not (0 < number) then
            formattedText2 = ""
        else
            formattedText2 = `rbxthumb://type=AvatarHeadShot&id={number}&w=150&h=150`
        end

        head.Image = formattedText2
        local member = state.FindMember(v304.fighter)

        if number <= 0 and member then
            portraits.Apply(v59.head, member, 150)
        end

        local name = v59.name
        name.Text = tostring((v304.display or v304.name or "?"))
        v59.handle.Text = `@{tostring((v304.name or "?"))}  ·  {number}`

        if v304.studio == true and string.sub(tostring(v304.fighter), 1, 1) == "b" and member then
            local handle = v59.handle
            local text = handle.Text
            local v311 = member.name or v304.fighter
            handle.Text = text .. `  ·  stand-in {(tostring(v311))}`
        end

        v59.tag.Text = "OVERWATCH"
        v59.reports.Text = tostring((tonumber(v304.reports) or 0))
        local reportsSub = v59.reportsSub
        local number2 = tonumber(v304.total) or 0
        local number3 = tonumber(v304.matches) or 0

        if (tonumber(v304.matches) or 0) ~= 1 then
            v293 = "es"
        else
            v293 = ""
        end

        reportsSub.Text = `{number2} total · {number3} match{v293}`
        local number4 = tonumber(v304.punish) or 0
        v59.punish.Text = tostring(number4)
        local punish = v59.punish

        if not (0 < number4) then
            v294 = colors.Text
        else
            v294 = colors.Danger
        end

        punish.TextColor3 = v294
        local punishSub = v59.punishSub

        if not (0 < (tonumber(v304.innocent) or 0)) then
            formattedText3 = "past bans"
        else
            formattedText3 = `past bans · {v304.innocent}× innocent`
        end

        punishSub.Text = formattedText3
        local age = v59.age

        if const number5 = tonumber(v304.age) then
            if not (number5 < 60) then
                formattedText4 = if number5 < 730 then `{(math.floor(number5 / 30.4))} mo` else string.format("%.1f y", number5 / 365)
            else
                formattedText4 = `{(math.floor(number5))} d`
            end
        else
            formattedText4 = "?"
        end

        age.Text = formattedText4
        local age2 = v59.age

        if not tonumber(v304.age) or not (tonumber(v304.age) < 14) then
            v297 = colors.Text
        else
            v297 = colors.Warning
        end

        age2.TextColor3 = v297
        local ageSub = v59.ageSub

        if not tonumber(v304.age) or not (tonumber(v304.age) < 14) then
            text3 = "Roblox account"
        else
            text3 = "a new account"
        end

        ageSub.Text = text3

        if type(v304.reasons) ~= "table" then
            v299 = {}
        else
            v299 = v304.reasons
        end

        local parts = {}

        for _, v324 in {{"c", "Cheating"}, {"e", "Exploiting"}, {"g", "Teaming / griefing"}} do
            local number6 = tonumber(v299[v324[1]]) or 0

            if 0 < number6 then
                table.insert(parts, (`{v324[2]} {number6}`))
            end
        end

        v59.reasons.Text = not (0 < #parts) and "No reasons given" or table.concat(parts, "  ·  ")
        local number7 = tonumber(v304.now) or 0
        local times = v59.times
        local v328 = math.max(0, (math.floor(number7 - (tonumber(v304.first) or number7))))

        if not (v328 < 60) then
            if not (v328 < 3600) then
                formattedText5 = if v328 < 86400 then `{v328 // 3600}h ago` else `{v328 // 86400}d ago`
            else
                formattedText5 = `{v328 // 60}m ago`
            end
        else
            formattedText5 = "just now"
        end

        local v329 = math.max(0, (math.floor(number7 - (tonumber(v304.last) or number7))))

        if not (v329 < 60) then
            if not (v329 < 3600) then
                formattedText6 = if v329 < 86400 then `{v329 // 3600}h ago` else `{v329 // 86400}d ago`
            else
                formattedText6 = `{v329 // 60}m ago`
            end
        else
            formattedText6 = "just now"
        end

        times.Text = `First reported {formattedText5}  ·  last {formattedText6}`

        for _, child in v59.gear:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        if type(v304.loadout) ~= "table" then
            v302 = {}
        else
            v302 = v304.loadout
        end

        local tableClone = table.clone

        if type(v302.items) ~= "table" then
            v303 = {}
        else
            v303 = v302.items
        end

        local values = tableClone(v303)

        if type(v302.armor) == "string" then
            table.insert(values, v302.armor)
        end

        for layoutOrder, value in values do
            if 7 < layoutOrder then
                break
            end

            local parent = ui.new("Frame", {Name = "G" .. layoutOrder, Size = udim2FromOffset(36, 36), LayoutOrder = layoutOrder, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.4, (ui.Corner(8)), Parent = v59.gear})
            local ui2 = ui.new("Frame", {Name = "Icon", Size = UDim2.fromScale(1, 1), Parent = parent})
            weaponIcon.Set(ui2, value, {glow = false})
        end

        local v338 = ""
        local v339 = colors.Warning

        if v62 == "left" then
            v338 = if const v340 = if v101 then math.max(0, (math.ceil(v101 - os.clock()))) else nil then `LEFT THE MATCH  ·  NEXT CASE IN {v340}s` else "LEFT THE MATCH"
            v339 = colors.Warning
        elseif v62 == "ban" then
            v338 = "BANNED  ·  FINDING THE NEXT CASE…"
            v339 = colors.Danger
        elseif v62 == "innocent" then
            v338 = "MARKED INNOCENT  ·  FINDING THE NEXT CASE…"
            v339 = colors.Success
        elseif v62 == "skip" or v62 == "left-next" then
            v338 = "SKIPPED  ·  FINDING THE NEXT CASE…"
            v339 = colors.Accent
        elseif v62 == "wait" then
            v338 = "FINDING THE NEXT CASE…"
            v339 = colors.Accent
        elseif v62 == "ended" then
            v338 = "MATCH ENDED  ·  FINDING THE NEXT CASE…"
            v339 = colors.Accent
        elseif v62 == "follow" and v68 then
            v338 = tostring((v68.text or ""))

            if v68.st == "offline" or v68.st == "failed" or v68.st == "custom" then
                v339 = colors.Warning
            else
                v339 = colors.Accent
            end
        end

        local ask = v62 == "follow" and v68 ~= nil and v68.ask == true
        local v342 = v338 == "" and offSuspect()
        local v343 = v342
        if v343 then
            local member2 = v60 and state.FindMember(v60.fighter)
            v343 = member2 ~= nil and member2.alive == false
        end

        formattedText = `{v342}{v343}`

        if v343 then
            v338 = "SUSPECT DOWN · BACK ON THEM WHEN THEY RESPAWN"
            v339 = colors.Accent

            if localPlayer:GetAttribute("SpectateFollow") ~= tostring(v304.fighter) then
                localPlayer:SetAttribute("SpectateFollow", (tostring(v304.fighter)))
            end
        elseif v342 then
            local v345
            local v346 = state.Get("SpectateTargetName")
            local stringUpper = string.upper

            if type(v346) ~= "string" or v346 == "" then
                v345 = "someone else"
            else
                v345 = v346
            end

            v338 = `NOT THE SUSPECT · {(stringUpper((tostring(v345))))}`
            v339 = colors.Warning
        end

        local visible = v342 and not v343
        local visible2 = visible
        v59.back.Instance.Visible = visible2
        local stripText = v59.stripText
        stripText.TextXAlignment = if visible2 then Enum.TextXAlignment.Left else Enum.TextXAlignment.Center
        local stripText2 = v59.stripText
        local v352 = visible2 and 10 or 0
        stripText2.Position = udim2FromOffset(v352, 0)
        v59.stripText.Size = if visible2 then UDim2.new(1, -150, 1, 0) else UDim2.fromScale(1, 1)
        v59.stripText.TextTruncate = Enum.TextTruncate.AtEnd
        local textWrapped = v62 == "follow" and not visible2
        v59.stripText.TextWrapped = textWrapped
        v59.stripText.TextSize = textWrapped and 12 or 13

        if textWrapped then
            local size
            v59.stripText.TextXAlignment = Enum.TextXAlignment.Left
            v59.stripText.Position = udim2FromOffset(10, 0)
            local stripText3 = v59.stripText

            if ask then
                local newUDim2 = UDim2.new
                local v357 = ui.Compact and 118 or 130
                size = newUDim2(1, -v357, 1, 0)
            else
                size = UDim2.new(1, -20, 1, 0)
            end

            stripText3.Size = size
        end

        v59.wait.Instance.Visible = ask
        v59.nextCase.Instance.Visible = ask
        local strip = v59.strip
        strip.Size = UDim2.new(1, 0, 0, ask and 68 or textWrapped and 44 or 30)
        local strip2 = v59.strip
        strip2.Visible = v338 ~= ""
        v59.stripText.Text = v338
        v59.stripText.TextColor3 = v339
        v59.strip.BackgroundColor3 = v339
        local v360 = v62 ~= "" and v62 ~= "left" and v62 ~= "follow"
        v59.ban:SetEnabled(not v360)
        v59.skip:SetEnabled(not v360)
        local skip = v59.skip
        local text = v62 ~= "left" and "SKIP" or "NEXT"
        skip:SetText(text)
        local pov = v59.pov
        local text2 = v70 and "CAM" or "POV"
        pov:SetText(text2)
        local pov2 = v59.pov
        local style = v70 and "Dark" or "Primary"
        pov2:SetStyle(style)
        local instance = v59.pov.Instance
        local v368 = v62 ~= "follow"
        instance.Visible = v368
        local tag = v59.tag
        v368 = UDim2.new
        local v370 = v62 ~= "follow" and -228 or -160
        tag.Size = v368(1, v370, 1, 0)

        if v360 or v62 == "left" then
            v59.innocent:SetText("INNOCENT")
            v59.innocent:SetEnabled(false)
        end

        paintLive()
        layoutCard()
    end

    local function onPad(userInputState: Enum.UserInputState, a373)
        --[[
          name: onPad
          line: 789
          upvalues:
            v5 (copy, index: 1)
            a8 (copy, index: 2)
            v60 (ref,  index: 3)
            menuManager (copy, index: 4)
            press (ref,  index: 5)
        ]]
        local v374 = v5[a373]

        if not v374 or not a8.OverwatchActive or not v60 or menuManager.Current() ~= nil then
            return Enum.ContextActionResult.Pass
        end

        if userInputState == Enum.UserInputState.Begin then
            press(v374)
        end

        return Enum.ContextActionResult.Sink
    end

    local function show(overwatchActive: boolean)
        --[[
          name: show
          line: 800
          upvalues:
            v58 (ref,  index: 1)
            a8 (copy, index: 2)
            v64 (ref,  index: 3)
            placeCard (ref,  index: 4)
            ui (copy, index: 5)
            theme (copy, index: 6)
            paintTab (copy, index: 7)
            menuManager (copy, index: 8)
            v5 (copy, index: 9)
            contextActionService (copy, index: 10)
            onPad (copy, index: 11)
            refreshLobby (ref,  index: 12)
        ]]
        local v377 = v58
        local overwatchActive2 = a8.OverwatchActive == true
        a8.OverwatchActive = overwatchActive

        if v377 then
            if overwatchActive and not v377.Visible and not v64 then
                v377.Visible = true
                placeCard()
                ui.Unfade(v377)
                ui.SlideIn(v377, Vector2.new(-30, 0), theme.Tween.PopSmall)
            elseif not overwatchActive then
                v377.Visible = false
            end
        end

        paintTab()

        if overwatchActive ~= overwatchActive2 then
            if overwatchActive then
                menuManager.PushMouse("Overwatch")
                local v379 = {}

                for v380 in v5 do
                    table.insert(v379, v380)
                end

                contextActionService:BindActionAtPriority(
                    "TribesOverwatchPad",
                    function(actionName: string, inputState: Enum.UserInputState, inputObject: InputObject)
                        --[[
                          line: 822
                          upvalues:
                            onPad (copy, index: 1)
                        ]]
                        return (onPad(inputState, inputObject.KeyCode))
                    end,
                    false,
                    Enum.ContextActionPriority.High.Value + 120,
                    table.unpack(v379)
                )
            else
                menuManager.PopMouse("Overwatch")
                contextActionService:UnbindAction("TribesOverwatchPad")
            end

            if a8.RefreshSpectate then
                a8.RefreshSpectate()
            end
        end

        refreshLobby()
    end

    press = function(a384)
        --[[
          name: press
          line: 836
          upvalues:
            a8 (copy, index: 1)
            v64 (ref,  index: 2)
            v58 (ref,  index: 3)
            placeCard (ref,  index: 4)
            ui (copy, index: 5)
            paintTab (copy, index: 6)
            savePrefs (copy, index: 7)
            isBusy (ref,  index: 8)
            v31 (ref,  index: 9)
            v22 (ref,  index: 10)
            v70 (ref,  index: 11)
            applyPov (ref,  index: 12)
            v60 (ref,  index: 13)
            paint (ref,  index: 14)
            colors (copy, index: 15)
            v77 (ref,  index: 16)
            v78 (ref,  index: 17)
            offSuspect (ref,  index: 18)
            localPlayer (copy, index: 19)
            v63 (ref,  index: 20)
            v62 (ref,  index: 21)
            v68 (ref,  index: 22)
            menuManager (copy, index: 23)
            contextActionService (copy, index: 24)
            refreshLobby (ref,  index: 25)
        ]]
        if a384 == "hide" then
            if a8.OverwatchActive then
                v64 = not v64

                if v58 then
                    v58.Visible = a8.OverwatchActive == true and not v64

                    if v58.Visible then
                        placeCard()
                        ui.Unfade(v58)
                    end
                end

                paintTab()
                savePrefs()
            end

            return
        end

        if a384 == "next" then
            if isBusy then
                return
            end

            isBusy = true

            if v31 then
                v31:SetText("FINDING A CASE…")
            end

            task.spawn(
                function()
                    --[[
                      line: 105
                      upvalues:
                        a8 (copy, index: 1)
                        isBusy (ref,  index: 2)
                        v31 (ref,  index: 3)
                        v22 (ref,  index: 4)
                    ]]
                    local v385, v386, v387
                    local v388, v389, v390 = a8.Remotes.Invoke("OverwatchAction", "Next")

                    if v388 then
                        v385 = true
                        v386, v387 = v390, v389
                    else
                        v385 = false
                        v387 = false
                        v386 = "Couldn't reach the server. Try again."
                    end

                    isBusy = false

                    if v31 then
                        local v391 = v31
                        local v392 = not (0 < v22) and "OVERWATCH" or `OVERWATCH  ·  {v22}`
                        v391:SetText(v392)
                    end

                    if type(v386) == "string" and v386 ~= "" then
                        local toast = a8.Toast
                        local v394 = v385 and v387 == true and "info" or "warning"
                        toast(v386, v394)
                    end
                end
            )

            return
        end

        if a384 == "pov" then
            v70 = not v70
            savePrefs()
            applyPov()

            if v58 and v60 then
                paint()
            end

            local text = v70 and "POV OFF · SPECTATE CAMERA" or "POV · THEIR OWN VIEW"
            local accent = colors.Accent

            if v77 and v64 then
                v78 = os.clock() + 3
                v77.label.Text = text
                v77.label.TextColor3 = accent
                ui.Pop(v77.Instance, 0.94)
                task.delay(3.05, paintTab)
            end

            return
        end

        if a384 == "back" then
            if v60 and offSuspect() then
                localPlayer:SetAttribute("SpectateFollow", (tostring(v60.fighter)))
            end

            return
        end

        if v63 or not v60 then
            return
        end

        local v397

        if a384 == "ban" then
            v397 = "Ban"
        elseif a384 == "skip" then
            v397 = v62 ~= "left" and "Skip" or "Left"
        else
            v397 = a384 == "innocent" and "Innocent" or a384 == "stop" and "Stop" or a384 == "wait" and "Wait" or nil
        end

        if not v397 then
            return
        end

        v63 = true

        task.spawn(
            function()
                --[[
                  line: 874
                  upvalues:
                    v397 (copy, index: 1)
                    a8 (copy, index: 2)
                    v63 (ref,  index: 3)
                    v60 (ref,  index: 4)
                    v68 (ref,  index: 5)
                    v58 (ref,  index: 6)
                    paintTab (copy, index: 7)
                    menuManager (copy, index: 8)
                    contextActionService (copy, index: 9)
                    refreshLobby (ref,  index: 10)
                    applyPov (ref,  index: 11)
                ]]
                local v398, v399, v400
                local v401, v402, v403 = a8.Remotes.Invoke("OverwatchAction", v397)

                if v401 then
                    v398 = true
                    v399, v400 = v402, v403
                else
                    v398 = false
                    v399 = false
                    v400 = "Couldn't reach the server. Try again."
                end

                v63 = false

                if not v398 or v399 ~= true then
                    if type(v400) == "string" and v400 ~= "" then
                        a8.Toast(v400, "error")
                    end
                elseif v397 == "Stop" then
                    v60 = nil
                    v68 = nil
                    local v404 = v58
                    local overwatchActive = a8.OverwatchActive == true
                    a8.OverwatchActive = false

                    if v404 then
                        v404.Visible = false
                    end

                    paintTab()

                    if overwatchActive ~= false then
                        menuManager.PopMouse("Overwatch")
                        contextActionService:UnbindAction("TribesOverwatchPad")

                        if a8.RefreshSpectate then
                            a8.RefreshSpectate()
                        end
                    end

                    refreshLobby()
                    applyPov()
                end
            end
        )
    end

    applyPov = function()
        --[[
          name: applyPov
          line: 891
          upvalues:
            v9 (ref,  index: 1)
            v60 (ref,  index: 2)
            v70 (ref,  index: 3)
            v62 (ref,  index: 4)
            state (copy, index: 5)
            offSuspect (ref,  index: 6)
        ]]
        if not v9 then
            return
        end

        local v406 = if v60 then v60.fighter else nil
        local v407 = v60 ~= nil
            and not v70
            and v62 ~= "follow"
            and type(v406) == "string"
            and v406 ~= ""
            and state.Watching()
            and not offSuspect()
        if v407 then
            v9.Watch(v406)
            return
        end

        if v9.IsOn() then
            v9.Stop()
        end
    end

    local function onEvent(a409, a410)
        --[[
          name: onEvent
          line: 905
          upvalues:
            mod (ref,  index: 1)
            v60 (ref,  index: 2)
            localPlayer (copy, index: 3)
            v61 (ref,  index: 4)
            v62 (ref,  index: 5)
            v67 (ref,  index: 6)
            v101 (ref,  index: 7)
            v68 (ref,  index: 8)
            number (ref,  index: 9)
            v66 (ref,  index: 10)
            v64 (ref,  index: 11)
            v65 (ref,  index: 12)
            v70 (ref,  index: 13)
            v58 (ref,  index: 14)
            buildCard (copy, index: 15)
            paint (ref,  index: 16)
            show (copy, index: 17)
            ui (copy, index: 18)
            colors (copy, index: 19)
            v77 (ref,  index: 20)
            v78 (ref,  index: 21)
            paintTab (copy, index: 22)
            applyPov (ref,  index: 23)
            paintLive (copy, index: 24)
            a8 (copy, index: 25)
            menuManager (copy, index: 26)
            contextActionService (copy, index: 27)
            refreshLobby (ref,  index: 28)
        ]]
        if a409 == "Case" and type(a410) == "table" then
            mod = true
            local v411 = v60 ~= nil and tonumber(v60.uid) == tonumber(a410.uid)
            v60 = a410

            if type(a410.fighter) == "string" and a410.fighter ~= "" then
                localPlayer:SetAttribute("SpectateFollow", a410.fighter)
            end

            v61 = os.clock() - (tonumber(a410.watched) or 0)

            if a410.left ~= true then
                v62 = ""
            else
                v62 = "left"
            end

            v67 = nil
            v101 = nil

            if type(a410.follow) ~= "table" then
                v68 = nil
            else
                v68 = a410.follow
            end

            if v68 then
                v62 = "follow"
                number = tonumber(a410.watched) or 0
            end

            local ui2 = a410.ui

            if type(ui2) == "table" and not v66 then
                v64 = ui2.h == true

                if ui2.set ~= true then
                    v65 = nil
                else
                    v65 = {x = tonumber(ui2.x) or 0, y = tonumber(ui2.y) or 0}
                end

                v70 = ui2.p == true
                v66 = true
            end

            if not v58 then
                buildCard()
            end

            paint()
            show(true)

            if v58 and not v64 and not v411 then
                ui.Pop(v58, 0.97)
            end

            if v411 then
                local text = v68 and "FOLLOWING" or "WATCHING THEIR MATCH"
                local accent = colors.Accent

                if v77 and v64 then
                    v78 = os.clock() + 3
                    v77.label.Text = text
                    v77.label.TextColor3 = accent
                    ui.Pop(v77.Instance, 0.94)
                    task.delay(3.05, paintTab)
                end
            else
                local v415 = a410.display or a410.name or ""
                local formattedText = `NEW CASE · {(tostring(v415))}`
                local accent = colors.Accent

                if v77 and v64 then
                    v78 = os.clock() + 3
                    v77.label.Text = formattedText
                    v77.label.TextColor3 = accent
                    ui.Pop(v77.Instance, 0.94)
                    task.delay(3.05, paintTab)
                end
            end

            applyPov()

            return
        end

        if a409 == "Follow" and type(a410) == "table" then
            if v60 then
                v68 = a410
                v62 = "follow"
                number = tonumber(a410.watched) or number
                v67 = nil
                paint()
                applyPov()
                local text = tostring(a410.st)
                local text2 = text ~= "joining"
                    and (text ~= "offline" and (text ~= "ended" and "FOLLOWING" or "MATCH ENDED · FOLLOWING")
                        or "OFFLINE")
                    or "JOINING THEIR MATCH"
                local accent = colors.Accent

                if v77 then
                    if not v64 then
                        return
                    end

                    v78 = os.clock() + 3
                    v77.label.Text = text2
                    v77.label.TextColor3 = accent
                    ui.Pop(v77.Instance, 0.94)
                    task.delay(3.05, paintTab)
                end
            end
        elseif a409 == "Stats" and type(a410) == "table" then
            if v60 then
                v67 = a410
                paintLive()
            end
        elseif a409 ~= "Left" then
            if a409 == "Verdict" and type(a410) == "table" then
                if v60 then
                    local v421
                    v62 = a410.kind == "left" and "left-next" or tostring(a410.kind)
                    paint()
                    local text = tostring(a410.kind)
                    local text3 = text ~= "ban"
                        and (text ~= "innocent" and (text ~= "skip" and "NEXT CASE…" or "SKIPPED")
                            or "MARKED INNOCENT")
                        or "BANNED"

                    if text ~= "ban" then
                        v421 = if text == "innocent" then colors.Success else colors.Accent
                    else
                        v421 = colors.Danger
                    end

                    if v77 then
                        if not v64 then
                            return
                        end

                        v78 = os.clock() + 3
                        v77.label.Text = text3
                        v77.label.TextColor3 = v421
                        ui.Pop(v77.Instance, 0.94)
                        task.delay(3.05, paintTab)
                    end
                end
            elseif a409 == "Done" then
                v60 = nil
                v68 = nil
                local v424 = v58
                local overwatchActive = a8.OverwatchActive == true
                a8.OverwatchActive = false

                if v424 then
                    v424.Visible = false
                end

                paintTab()

                if overwatchActive ~= false then
                    menuManager.PopMouse("Overwatch")
                    contextActionService:UnbindAction("TribesOverwatchPad")

                    if a8.RefreshSpectate then
                        a8.RefreshSpectate()
                    end
                end

                refreshLobby()
                applyPov()

                if type(a410) == "string" and a410 ~= "" then
                    a8.Toast(a410, "info")
                end
            elseif a409 == "End" then
                if type(a410) == "table" and a410.next == true and a410.why ~= "stop" then
                    if v60 then
                        v62 = "ended"
                        paint()
                        local accent = colors.Accent

                        if v77 and v64 then
                            v78 = os.clock() + 3
                            v77.label.Text = "MATCH ENDED"
                            v77.label.TextColor3 = accent
                            ui.Pop(v77.Instance, 0.94)
                            task.delay(3.05, paintTab)
                        end
                    end
                elseif v62 == "" or v62 == "left" or v62 == "follow" or type(a410) == "table" and a410.why == "stop" then
                    v60 = nil
                    v68 = nil
                    local v427 = v58
                    local overwatchActive = a8.OverwatchActive == true
                    a8.OverwatchActive = false

                    if v427 then
                        v427.Visible = false
                    end

                    paintTab()

                    if overwatchActive ~= false then
                        menuManager.PopMouse("Overwatch")
                        contextActionService:UnbindAction("TribesOverwatchPad")

                        if a8.RefreshSpectate then
                            a8.RefreshSpectate()
                        end
                    end

                    refreshLobby()
                end

                applyPov()
            end
        elseif v60 and v62 == "" then
            v62 = "left"
            v101 = if type(a410) ~= "table" then nil else if tonumber(a410.next) then os.clock() + tonumber(a410.next) else nil
            paint()
            local warning = colors.Warning

            if v77 then
                if not v64 then
                    return
                end

                v78 = os.clock() + 3
                v77.label.Text = "LEFT THE MATCH"
                v77.label.TextColor3 = warning
                ui.Pop(v77.Instance, 0.94)
                task.delay(3.05, paintTab)
            end
        end
    end

    a8.Remotes.On("OverwatchEvent", onEvent)

    refreshLobby = function()
        --[[
          name: refreshLobby
          line: 1005
          upvalues:
            v31 (ref,  index: 1)
            mod (ref,  index: 2)
            state (copy, index: 3)
            a8 (copy, index: 4)
            menuManager (copy, index: 5)
            localPlayer (copy, index: 6)
        ]]
        if not v31 then
            return
        end

        local visible = mod
            and state.GetPlayerState() == "Lobby"
            and not state.Watching()
            and not a8.OverwatchActive
            and menuManager.Current() == nil
            and localPlayer:GetAttribute("Teleporting") ~= true
        v31.Instance.Visible = visible
    end

    localPlayer:GetAttributeChangedSignal("SpectateTargetId"):Connect(
        function()
            --[[
              line: 1017
              upvalues:
                v60 (ref, index: 1)
                v58 (ref, index: 2)
                paint (ref, index: 3)
            ]]
            if v60 and v58 and v58.Visible then
                paint()
            end
        end
    )

    state.PlayerStateChanged:Connect(refreshLobby)

    state.WatchChanged:Connect(
        function()
            --[[
              line: 1023
              upvalues:
                refreshLobby (ref,  index: 1)
                applyPov (ref,  index: 2)
                state (copy, index: 3)
                v60 (ref,  index: 4)
                v62 (ref,  index: 5)
            ]]
            refreshLobby()
            applyPov()

            do
                local _ = not state.Watching() and v60 and not (v62 == "") and not (v62 == "left")
            end
        end
    )

    menuManager.Changed:Connect(refreshLobby)
    localPlayer:GetAttributeChangedSignal("Teleporting"):Connect(refreshLobby)

    userInputService.InputBegan:Connect(
        function(input: InputObject, gameProcessedEvent: boolean)
            --[[
              line: 1034
              upvalues:
                p (copy, index: 1)
                a8 (copy, index: 2)
                v60 (ref,  index: 3)
                userInputService (copy, index: 4)
                press (ref,  index: 5)
                o (copy, index: 6)
            ]]
            if input.KeyCode == p
                and not gameProcessedEvent
                and a8.OverwatchActive
                and v60
                and not userInputService:GetFocusedTextBox()
            then
                press("pov")
            end

            if input.KeyCode == o
                and not gameProcessedEvent
                and a8.OverwatchActive
                and not userInputService:GetFocusedTextBox()
            then
                press("hide")
            end
        end
    )

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 1042
              upvalues:
                v77 (ref,  index: 1)
                paintTab (copy, index: 2)
                v58 (ref,  index: 3)
                buildCard (copy, index: 4)
                v60 (ref,  index: 5)
                paint (ref,  index: 6)
                v64 (ref,  index: 7)
                placeCard (ref,  index: 8)
            ]]
            if v77 then
                v77.Instance:Destroy()
                v77 = nil
                paintTab()
            end

            if v58 then
                local visible = v58.Visible
                buildCard()

                if v60 then
                    paint()
                end

                local v435 = v58
                v435.Visible = visible and not v64
                placeCard()
            end
        end
    )

    task.delay(4, askMod)
    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 1059
              upvalues:
                askMod (copy, index: 1)
            ]]
            askMod()
        end
    )
    local text = ""

    a8.Debug.overwatch = function(a437, key, a439)
        --[[
          line: 1065
          upvalues:
            mod (ref,  index: 1)
            buildLobby (copy, index: 2)
            v31 (ref,  index: 3)
            v22 (ref,  index: 4)
            refreshLobby (ref,  index: 5)
            onEvent (copy, index: 6)
            press (ref,  index: 7)
            v58 (ref,  index: 8)
            dragTo (copy, index: 9)
            savePrefs (copy, index: 10)
            v65 (ref,  index: 11)
            placeCard (ref,  index: 12)
            text (ref,  index: 13)
            onPad (copy, index: 14)
            v59 (ref,  index: 15)
            v62 (ref,  index: 16)
            state (copy, index: 17)
            v60 (ref,  index: 18)
            v68 (ref,  index: 19)
            v70 (ref,  index: 20)
            v9 (ref,  index: 21)
            offSuspect (ref,  index: 22)
            contextActionService (copy, index: 23)
            v64 (ref,  index: 24)
            v77 (ref,  index: 25)
            v67 (ref,  index: 26)
        ]]
        if a437 == "mod" then
            mod = key == true

            if mod then
                buildLobby()

                if v31 then
                    local v440 = v31
                    local v441 = not (0 < v22) and "OVERWATCH" or `OVERWATCH  ·  {v22}`
                    v440:SetText(v441)
                end
            end

            refreshLobby()
        elseif a437 == "case" then
            local v442

            if type(key) ~= "table" then
                v442 = {uid = 156, fighter = "p156", name = "builderman", display = "Builderman", team = 2, teamName = "Raven", reports = 6, total = 9, matches = 4, first = 1000, last = 9400, now = 9640, punish = 1, innocent = 0, age = 9, kills = 7, deaths = 1, left = false, watched = 4, reasons = {c = 7, e = 1, g = 1}, loadout = {armor = "hide_armor", items = {"bronze_sword", "short_bow", "bandage"}}}
            else
                v442 = key
            end

            onEvent("Case", v442)
        elseif a437 == "press" and type(key) == "string" then
            press(key)
        elseif a437 == "event" then
            onEvent(key, a439)
        elseif a437 == "key" then
            press("hide")
        elseif a437 == "move" then
            if v58 then
                dragTo(v58.AbsolutePosition, Vector2.new(tonumber(key) or 0, tonumber(a439) or 0))
                savePrefs()
            end
        elseif a437 == "reset" then
            v65 = nil
            placeCard()
            savePrefs()
        elseif a437 == "pad" and type(key) == "string" then
            local v443 = Enum.KeyCode[key]
            text = tostring((onPad(Enum.UserInputState.Begin, v443)))
        end

        local v444 = {folded = false, mod = mod, lobby = if v31 then v31.Instance.Visible else false, card = if v58 then v58.Visible else false, name = if v59.name then v59.name.Text else false}
        v444.state = v62
        v444.timer = if v59.timer then v59.timer.Text else false
        v444.kd = if v59.kd then v59.kd.Text else false
        v444.target = state.Get("SpectateTargetId") or false
        v444.fighter = if v60 then v60.fighter else false
        v444.follow = v68 or false
        v444.povOff = v70
        v444.pov = if v9 then v9.Stats() else false
        v444.stripText = if v59.stripText then v59.stripText.Text else false
        v444.away = if v58 and v60 then offSuspect() else false
        v444.strip = if v59.stripText and v59.strip.Visible then v59.stripText.Text else false
        v444.handle = if v59.handle then v59.handle.Text else false
        local padBound = contextActionService:GetBoundActionInfo("TribesOverwatchPad").priorityLevel ~= nil
        v444.padBound = padBound
        v444.hidden = v64
        v444.tab = if v77 then v77.Instance.Visible else false
        v444.tabText = if v77 then v77.label.Text else false
        v444.pos = if v65 then string.format("%.3f,%.3f", v65.x, v65.y) else false
        v444.cardAt = if v58 then string.format("%d,%d", v58.AbsolutePosition.X, v58.AbsolutePosition.Y) else false
        v444.tag = if v59.tag then v59.tag.Text else false
        v444.kdSub = if v59.kdSub then v59.kdSub.Text else false
        v444.live = v67 ~= nil
        v444.pad = text

        return v444
    end
end

return v4