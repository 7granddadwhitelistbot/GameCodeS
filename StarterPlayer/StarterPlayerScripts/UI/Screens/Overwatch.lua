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
      line: 60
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
          line: 72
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
          line: 80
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
          line: 93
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
          line: 99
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
                  line: 107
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
          line: 120
        ]]
    end

    local function askMod()
        --[[
          name: askMod
          line: 159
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
                  line: 164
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
    local party = nil
    local v71 = false
    local v72 = nil
    local playerScripts = script:FindFirstAncestorWhichIsA("PlayerScripts")
        or players.LocalPlayer:FindFirstChildOfClass("PlayerScripts")
    local replay = playerScripts and playerScripts:FindFirstChild("Replay")

    if const livePov = replay and replay:FindFirstChild("LivePov") then
        if livePov:IsA("ModuleScript") then
            local success, result = pcall(require, livePov)

            if success then
                if type(result) ~= "table" then
                    v9 = v72
                else
                    pcall(result.Start)
                    v9 = result
                end
            else
                v9 = v72
            end
        else
            v9 = v72
        end
    else
        v9 = v72
    end

    local v78 = nil
    local v79 = 0

    local function W_()
        --[[
          name: W_
          line: 208
          upvalues:
            ui (copy, index: 1)
        ]]
        if ui.Compact then
            return 312
        end

        return 360
    end

    local function ago(a82: number)
        --[[
          name: ago
          line: 212
        ]]
        local v83 = math.max(0, (math.floor(a82)))

        if v83 < 60 then
            return "just now"
        end

        if v83 < 3600 then
            return (`{v83 // 60}m ago`)
        end

        if v83 < 86400 then
            return (`{v83 // 3600}h ago`)
        end

        return (`{v83 // 86400}d ago`)
    end

    local function ageText(a85)
        --[[
          name: ageText
          line: 224
        ]]
        local number = tonumber(a85)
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

    local function cell(name, a89, a90: number, a91, text)
        --[[
          name: cell
          line: 237
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            v59 (ref,  index: 4)
            fonts (copy, index: 5)
        ]]
        local parent = ui.new("Frame", {Name = name, Position = udim2FromOffset(a89, a90), Size = udim2FromOffset(a91, 56), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, (ui.Corner(10)), Parent = v59.body})
        local v94 = {Name = "Title", TextSize = 11, Text = text, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, Position = udim2FromOffset(10, 6), Size = UDim2.new(1, -20, 0, 13), Parent = parent, AutoLocalize = false, BackgroundTransparency = 1}
        v94.TextXAlignment = v94.TextXAlignment or Enum.TextXAlignment.Left
        v94.TextColor3 = v94.TextColor3 or colors.Text
        ui.new("TextLabel", v94)
        local v95 = {Name = "Value", Text = "", TextSize = 22, FontFace = fonts.Display, Position = udim2FromOffset(10, 19), Size = UDim2.new(1, -20, 0, 22), TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent, AutoLocalize = false, BackgroundTransparency = 1}
        v95.TextXAlignment = v95.TextXAlignment or Enum.TextXAlignment.Left
        v95.TextColor3 = v95.TextColor3 or colors.Text
        local ui2 = ui.new("TextLabel", v95)
        local v97 = {Name = "Sub", Text = "", TextSize = 11, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Position = udim2FromOffset(10, 40), Size = UDim2.new(1, -20, 0, 12), TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent, AutoLocalize = false, BackgroundTransparency = 1}
        v97.TextXAlignment = v97.TextXAlignment or Enum.TextXAlignment.Left
        v97.TextColor3 = v97.TextColor3 or colors.Text

        return ui2, (ui.new("TextLabel", v97))
    end

    local layoutCard = nil
    local paint = nil
    local press = nil
    local applyPov = nil
    local v102 = nil

    local function canvas()
        --[[
          name: canvas
          line: 254
          upvalues:
            a8 (copy, index: 1)
        ]]
        return a8.Canvas.HUD
    end

    local function savePrefs()
        --[[
          name: savePrefs
          line: 258
          upvalues:
            v66 (ref,  index: 1)
            a8 (copy, index: 2)
            v65 (ref,  index: 3)
            v64 (ref,  index: 4)
            v71 (ref,  index: 5)
        ]]
        v66 = true
        local taskSpawn = task.spawn
        local invoke = a8.Remotes.Invoke
        local v107 = "OverwatchAction"
        local v108 = "Prefs"
        local v109 = {x = if v65 then v65.x else 0}
        v109.y = not v65 and 0 or v65.y
        v109.h = v64
        local set = v65 ~= nil
        v109.set = set
        v109.p = v71
        taskSpawn(invoke, v107, v108, v109)
    end

    local function placeCard()
        --[[
          name: placeCard
          line: 264
          upvalues:
            v58 (ref,  index: 1)
            v65 (ref,  index: 2)
            a8 (copy, index: 3)
        ]]
        local v112 = v58
        if not v112 then
            return
        end

        if not v65 then
            v112.AnchorPoint = Vector2.new(0, 0.5)
            v112.Position = UDim2.new(0, 16, 0.5, 0)

            return
        end

        local hud = a8.Canvas.HUD
        local absoluteSize = hud.AbsoluteSize
        local absoluteSize2 = v112.AbsoluteSize

        if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
            return
        end

        local maxValue = math.max(0, 1 - (absoluteSize2.X / absoluteSize.X))
        local maxValue2 = math.max(0, 1 - (absoluteSize2.Y / absoluteSize.Y))
        v65.x = math.clamp(v65.x, 0, maxValue)
        v65.y = math.clamp(v65.y, 0, maxValue2)
        v112.AnchorPoint = Vector2.new(0, 0)
        v112.Position = UDim2.fromScale(v65.x, v65.y)
    end

    local function dragTo(absolutePosition, a120)
        --[[
          name: dragTo
          line: 288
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

        local v123 = absolutePosition + a120 - hud.AbsolutePosition
        v65 = {x = v123.X / absoluteSize.X, y = v123.Y / absoluteSize.Y}
        placeCard()
    end

    local function resetPos()
        --[[
          name: resetPos
          line: 303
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
    local v126 = Vector2.zero

    local function hookDrag(ui)
        --[[
          name: hookDrag
          line: 312
          upvalues:
            v59 (ref,  index: 1)
            timestamp3 (ref,  index: 2)
            v126 (ref,  index: 3)
            v65 (ref,  index: 4)
            placeCard (ref,  index: 5)
            savePrefs (copy, index: 6)
            v58 (ref,  index: 7)
            userInputService (copy, index: 8)
            dragTo (copy, index: 9)
        ]]
        ui.InputBegan:Connect(
            function(a129)
                --[[
                  line: 313
                  upvalues:
                    v59 (ref,  index: 1)
                    timestamp3 (ref,  index: 2)
                    v126 (ref,  index: 3)
                    v65 (ref,  index: 4)
                    placeCard (ref,  index: 5)
                    savePrefs (copy, index: 6)
                    v58 (ref,  index: 7)
                    userInputService (copy, index: 8)
                    dragTo (copy, index: 9)
                ]]
                local userInputType = a129.UserInputType

                if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
                    return
                end

                local vector2 = Vector2.new(a129.Position.X, a129.Position.Y)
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

                if os.clock() - timestamp3 < 0.35 and (vector2 - v126).Magnitude < 16 then
                    timestamp3 = -math.huge
                    v65 = nil
                    placeCard()
                    savePrefs()

                    return
                end

                timestamp3 = os.clock()
                v126 = vector2
                local v137 = v58
                if not v137 then
                    return
                end

                local absolutePosition = v137.AbsolutePosition
                local v139 = false
                local inputEndedConnection = nil

                local inputChangedConnection = userInputService.InputChanged:Connect(
                    function(input: InputObject)
                        --[[
                          line: 340
                          upvalues:
                            a129 (copy, index: 1)
                            userInputType (copy, index: 2)
                            vector2 (copy, index: 3)
                            v139 (ref,  index: 4)
                            dragTo (copy, index: 5)
                            absolutePosition (copy, index: 6)
                        ]]
                        if (input == a129)
                            or (userInputType == Enum.UserInputType.MouseButton1
                                and input.UserInputType == Enum.UserInputType.MouseMovement)
                        then
                            local v143 = Vector2.new(input.Position.X, input.Position.Y) - vector2

                            if v139 or 4 < v143.Magnitude then
                                v139 = true
                                dragTo(absolutePosition, v143)
                            end
                        end
                    end
                )

                inputEndedConnection = userInputService.InputEnded:Connect(
                    function(input: InputObject)
                        --[[
                          line: 350
                          upvalues:
                            a129 (copy, index: 1)
                            userInputType (copy, index: 2)
                            inputChangedConnection (ref,  index: 3)
                            inputEndedConnection (ref,  index: 4)
                            v139 (ref,  index: 5)
                            savePrefs (copy, index: 6)
                        ]]
                        if input == a129
                            or userInputType == Enum.UserInputType.MouseButton1
                                and input.UserInputType == Enum.UserInputType.MouseButton1
                        then
                            inputChangedConnection:Disconnect()
                            inputEndedConnection:Disconnect()

                            if v139 then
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
          line: 364
          upvalues:
            v78 (ref,  index: 1)
            v64 (ref,  index: 2)
            a8 (copy, index: 3)
            buildTab (ref,  index: 4)
            v60 (ref,  index: 5)
            v79 (ref,  index: 6)
            colors (copy, index: 7)
        ]]
        if not v78 then
            if not v64 or not a8.OverwatchActive then
                return
            end

            buildTab()
        end

        local overwatchActive = v64 and a8.OverwatchActive == true
        v78.Instance.Visible = overwatchActive

        if not overwatchActive then
            return
        end

        local v148 = if v60 then tostring(v60.display or v60.name or "") else ""
        local label = v78.label

        if os.clock() < v79 then
            return
        end

        label.Text = v148 == "" and "OVERWATCH" or `OVERWATCH · {v148}`
        label.TextColor3 = colors.Text
    end

    local function flashTab(text, textColor3)
        --[[
          name: flashTab
          line: 385
          upvalues:
            v78 (ref,  index: 1)
            v64 (ref,  index: 2)
            v79 (ref,  index: 3)
            ui (copy, index: 4)
            paintTab (copy, index: 5)
        ]]
        if not v78 or not v64 then
            return
        end

        v79 = os.clock() + 3
        v78.label.Text = text
        v78.label.TextColor3 = textColor3
        ui.Pop(v78.Instance, 0.94)
        task.delay(3.05, paintTab)
    end

    buildTab = function()
        --[[
          name: buildTab
          line: 396
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            a8 (copy, index: 4)
            fonts (copy, index: 5)
            press (ref,  index: 6)
            v78 (ref,  index: 7)
        ]]
        local newUi = ui.new
        local v154 = {Name = "OverwatchTab", Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0)}
        local v155 = ui.Compact and 168 or 196
        v154.Size = udim2FromOffset(v155, 48)
        v154.BackgroundColor3 = colors.Panel
        v154.BackgroundTransparency = 0.15
        v154.Visible = false
        v154.ZIndex = 30
        v154[1] = (ui.Corner(12))
        v154.Parent = a8.Canvas.HUD
        local parent = newUi("TextButton", v154)
        ui.Stroke(colors.Accent, 1.5, 0.35).Parent = parent
        ui.Glyph("eye", 18, colors.Accent, {ZIndex = 31, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Parent = parent})
        local v157 = {Name = "Text", Text = "OVERWATCH", TextSize = 12, ZIndex = 31, FontFace = fonts.Heavy, Position = udim2FromOffset(38, 0), Size = UDim2.new(1, -72, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent, AutoLocalize = false, BackgroundTransparency = 1}
        v157.TextXAlignment = v157.TextXAlignment or Enum.TextXAlignment.Left
        v157.TextColor3 = v157.TextColor3 or colors.Text
        local label = ui.new("TextLabel", v157)
        ui.KeyCap("O", {Height = 20, TextSize = 11, ZIndex = 31, Gamepad = Enum.KeyCode.DPadLeft, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Parent = parent})
        parent.Activated:Connect(
            function()
                --[[
                  line: 415
                  upvalues:
                    press (ref, index: 1)
                ]]
                press("hide")
            end
        )
        v78 = {Instance = parent, label = label}
    end

    local function setHidden(hidden)
        --[[
          name: setHidden
          line: 421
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
          line: 434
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
          line: 440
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
            v102 (ref,  index: 22)
            layoutCard (ref,  index: 23)
        ]]
        if v58 then
            v58:Destroy()
        end

        v59 = {}
        local v166 = ui.Compact and 312 or 360
        local parent = ui.Panel({Name = "OverwatchCard", BackgroundTransparency = 0.1, Visible = false, ZIndex = 30, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Size = udim2FromOffset(v166, 100), Trim = colors.Accent, Parent = a8.Canvas.HUD})
        v58 = parent
        local ui2 = ui.new("Frame", {Name = "Head", Active = true, Position = udim2FromOffset(14, 8), Size = UDim2.new(1, -28, 0, 36), Parent = parent})
        v59.headBar = ui2
        ui.Glyph("eye", 18, colors.Accent, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Parent = ui2})
        local v169 = v59
        local v170 = {Name = "Tag", Text = "OVERWATCH", TextSize = 13, FontFace = fonts.Heavy, TextColor3 = colors.Accent, Position = udim2FromOffset(24, 0), Size = UDim2.new(1, -228, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2, AutoLocalize = false, BackgroundTransparency = 1}
        v170.TextXAlignment = v170.TextXAlignment or Enum.TextXAlignment.Left
        v170.TextColor3 = v170.TextColor3 or colors.Text
        v169.tag = ui.new("TextLabel", v170)
        local v171 = v59
        local v172 = {Name = "Timer", Text = "0:00", TextSize = 20, FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -74, 0.5, 0), Size = udim2FromOffset(58, 30), Parent = ui2, AutoLocalize = false, BackgroundTransparency = 1}
        v172.TextXAlignment = v172.TextXAlignment or Enum.TextXAlignment.Left
        v172.TextColor3 = v172.TextColor3 or colors.Text
        v171.timer = ui.new("TextLabel", v172)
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
                      line: 465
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
                  line: 475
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
        local v175 = v166 - 28
        v59.head = ui.new("ImageLabel", {Name = "Headshot", Position = udim2FromOffset(0, 0), Size = udim2FromOffset(64, 64), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
        v59.headStroke = ui.Stroke(colors.Ally, 2.5, 0.1)
        v59.headStroke.Parent = v59.head
        local v176 = v59
        local v177 = {Name = "Name", Text = "", TextSize = 24, FontFace = fonts.Display, Position = udim2FromOffset(76, 2), Size = UDim2.new(1, -76, 0, 28), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v177.TextXAlignment = v177.TextXAlignment or Enum.TextXAlignment.Left
        v177.TextColor3 = v177.TextColor3 or colors.Text
        v176.name = ui.new("TextLabel", v177)
        local v178 = v59
        local v179 = {Name = "Handle", Text = "", TextSize = 14, FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, Position = udim2FromOffset(76, 30), Size = UDim2.new(1, -76, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v179.TextXAlignment = v179.TextXAlignment or Enum.TextXAlignment.Left
        v179.TextColor3 = v179.TextColor3 or colors.Text
        v178.handle = ui.new("TextLabel", v179)
        local v180 = v59
        local v181 = {Name = "Team", Text = "", TextSize = 12, FontFace = fonts.Heavy, TextColor3 = colors.Ally, Position = udim2FromOffset(76, 48), Size = UDim2.new(1, -76, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v181.TextXAlignment = v181.TextXAlignment or Enum.TextXAlignment.Left
        v181.TextColor3 = v181.TextColor3 or colors.Text
        v180.team = ui.new("TextLabel", v181)
        v59.strip = ui.new("Frame", {Name = "Strip", Position = udim2FromOffset(0, 74), Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = colors.Warning, BackgroundTransparency = 0.8, Visible = false, (ui.Corner(8)), Parent = ui3})
        local v182 = v59
        local v183 = {Name = "Text", Text = "", TextSize = 13, FontFace = fonts.Heavy, TextColor3 = colors.Warning, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = v59.strip, AutoLocalize = false, BackgroundTransparency = 1}
        v183.TextXAlignment = v183.TextXAlignment or Enum.TextXAlignment.Left
        v183.TextColor3 = v183.TextColor3 or colors.Text
        v182.stripText = ui.new("TextLabel", v183)
        local v184 = (v175 - 8) // 2
        v59.grid = ui.new("Frame", {Name = "Grid", Position = udim2FromOffset(0, 74), Size = UDim2.new(1, 0, 0, 120), Parent = ui3})

        local function gcell(name, a187: number, a188: number, text)
            --[[
              name: gcell
              line: 497
              upvalues:
                v59 (ref,  index: 1)
                cell (copy, index: 2)
                v184 (copy, index: 3)
            ]]
            local body = v59.body
            v59.body = v59.grid
            local v191, v192 = cell(name, a187, a188, v184, text)
            v59.body = body

            return v191, v192
        end

        local v193 = v59
        local v194 = v59
        local body = v59.body
        v59.body = v59.grid
        local reports, reportsSub = cell("Reports", 0, 0, v184, "REPORTS")
        v59.body = body
        v193.reports = reports
        v194.reportsSub = reportsSub
        local v198 = v59
        local v199 = v59
        local v200 = v184 + 8
        local body2 = v59.body
        v59.body = v59.grid
        local punish, punishSub = cell("Punishments", v200, 0, v184, "PUNISHMENTS")
        v59.body = body2
        v198.punish = punish
        v199.punishSub = punishSub
        local v204 = v59
        local v205 = v59
        local body3 = v59.body
        v59.body = v59.grid
        local age, ageSub = cell("Account", 0, 64, v184, "ACCOUNT AGE")
        v59.body = body3
        v204.age = age
        v205.ageSub = ageSub
        local v209 = v59
        local v210 = v59
        local v211 = v184 + 8
        local body4 = v59.body
        v59.body = v59.grid
        local kd, kdSub = cell("KD", v211, 64, v184, "K / D")
        v59.body = body4
        v209.kd = kd
        v210.kdSub = kdSub
        local v215 = v59
        local v216 = {Name = "Reasons", Text = "", TextSize = 13, FontFace = fonts.Bold, TextColor3 = colors.TextDim, Position = udim2FromOffset(0, 202), Size = UDim2.new(1, 0, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v216.TextXAlignment = v216.TextXAlignment or Enum.TextXAlignment.Left
        v216.TextColor3 = v216.TextColor3 or colors.Text
        v215.reasons = ui.new("TextLabel", v216)
        local v217 = v59
        local v218 = {Name = "Party", Text = "", TextSize = 12, TextWrapped = true, FontFace = fonts.Bold, TextColor3 = colors.TextDim, Position = udim2FromOffset(0, 222), Size = UDim2.new(1, -124, 0, 30), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v218.TextXAlignment = v218.TextXAlignment or Enum.TextXAlignment.Left
        v218.TextColor3 = v218.TextColor3 or colors.Text
        v217.party = ui.new("TextLabel", v218)
        v59.history = ui.Button({Name = "History", Text = "MATCH HISTORY", TextSize = 11, Style = "Dark", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 222), Size = udim2FromOffset(116, 30), Parent = ui3})
        local text2 = v59.history.Instance:FindFirstChild("Text", true)

        if text2 and text2:IsA("TextLabel") then
            text2.AutoLocalize = false
        end

        v59.history.Activated:Connect(
            function()
                --[[
                  line: 516
                  upvalues:
                    press (ref, index: 1)
                ]]
                press("history")
            end
        )
        v59.gear = ui.new("Frame", {Name = "Loadout", Position = udim2FromOffset(0, 258), Size = UDim2.new(1, 0, 0, 36), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui3})
        local v220 = v59
        local v221 = {Name = "Times", Text = "", TextSize = 12, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Position = udim2FromOffset(0, 300), Size = UDim2.new(1, 0, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3, AutoLocalize = false, BackgroundTransparency = 1}
        v221.TextXAlignment = v221.TextXAlignment or Enum.TextXAlignment.Left
        v221.TextColor3 = v221.TextColor3 or colors.Text
        v220.times = ui.new("TextLabel", v221)
        local v222 = (v175 - 16) // 3

        local function vbutton(name: string, text: string, style: string, a227, a228: string)
            --[[
              name: vbutton
              line: 523
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                v222 (copy, index: 3)
                ui3 (copy, index: 4)
                press (ref,  index: 5)
            ]]
            local textSize
            local button = ui.Button
            local v231 = {Name = name, Text = text}

            if ui.Compact then
                textSize = 14
            else
                textSize = 15
            end

            v231.TextSize = textSize
            v231.Style = style
            v231.Position = udim2FromOffset(a227, 324)
            v231.Size = udim2FromOffset(v222, 46)
            v231.Parent = ui3
            local v232 = button(v231)
            local text2 = v232.Instance:FindFirstChild("Text", true)

            if text2 and text2:IsA("TextLabel") then
                text2.AutoLocalize = false
            end

            v232.Activated:Connect(
                function()
                    --[[
                      line: 529
                      upvalues:
                        press (ref,  index: 1)
                        a228 (copy, index: 2)
                    ]]
                    press(a228)
                end
            )

            return v232
        end

        v59.ban = vbutton("Ban", "BAN", "Danger", 0, "ban")
        v59.skip = vbutton("Skip", "SKIP", "Primary", v222 + 8, "skip")
        v59.innocent = vbutton("Innocent", "INNOCENT", "Success", (v222 + 8) * 2, "innocent")

        for v234, v235 in v5 do
            local v236

            if v235 == "ban" then
                v236 = v59.ban
            elseif v235 ~= "skip" then
                v236 = if v235 == "innocent" then v59.innocent else nil
            else
                v236 = v59.skip
            end

            if v236 then
                ui.PadCap(v234, {Height = 20, ZIndex = 35, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0), Parent = v236.Instance})
            end
        end

        local v237 = v59
        local button = ui.Button
        local v239 = {Name = "Back", Text = "BACK TO SUSPECT", TextSize = 11, Style = "Primary", Visible = false, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -3, 0.5, 0)}
        local v240 = ui.Compact and 118 or 130
        v239.Size = udim2FromOffset(v240, 24)
        v239.Parent = v59.strip
        v237.back = button(v239)
        local text3 = v59.back.Instance:FindFirstChild("Text", true)

        if text3 and text3:IsA("TextLabel") then
            text3.AutoLocalize = false
        end

        v59.back.Activated:Connect(
            function()
                --[[
                  line: 550
                  upvalues:
                    press (ref, index: 1)
                ]]
                press("back")
            end
        )
        ui.PadCap(Enum.KeyCode.DPadUp, {Height = 18, ZIndex = 35, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, -4, 0.5, 0), Parent = v59.back.Instance})

        local function sbutton(name: string, text: string, style: string, a246: number, a247: string)
            --[[
              name: sbutton
              line: 555
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                v59 (ref,  index: 3)
                press (ref,  index: 4)
            ]]
            local button = ui.Button
            local v249 = {TextSize = 11, Visible = false, Name = name, Text = text, Style = style, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, a246)}
            local v250 = ui.Compact and 104 or 116
            v249.Size = udim2FromOffset(v250, 28)
            v249.Parent = v59.strip
            local v251 = button(v249)
            local text2 = v251.Instance:FindFirstChild("Text", true)

            if text2 and text2:IsA("TextLabel") then
                text2.AutoLocalize = false
            end

            v251.Activated:Connect(
                function()
                    --[[
                      line: 561
                      upvalues:
                        press (ref,  index: 1)
                        a247 (copy, index: 2)
                    ]]
                    press(a247)
                end
            )

            return v251
        end

        v59.wait = sbutton("Wait", "KEEP WAITING", "Primary", 4, "wait")
        v59.nextCase = sbutton("NextCase", "NEXT CASE", "Dark", 36, "next")
        v59.totalH = 434

        ui.Every(
            parent,
            0.5,
            function()
                --[[
                  line: 569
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
                    v102 (ref,  index: 12)
                ]]
                if parent.Visible and v60 then
                    local v253
                    local v254 = if v62 == "follow" then number else math.max(0, (math.floor(os.clock() - v61)))
                    applyPov()
                    v59.timer.Text = string.format("%d:%02d", v254 // 60, v254 % 60)
                    local v255 = offSuspect()
                    local v256 = v255

                    if v256 then
                        local member = v60 and state.FindMember(v60.fighter)
                        v253 = member ~= nil and member.alive == false
                    else
                        v253 = v256
                    end

                    if `{v255}{v253}` ~= formattedText then
                        paint()
                    end

                    if v62 == "left" and v102 then
                        paint()
                    end

                    if v62 == "" or v62 == "follow" then
                        local v258 = 20 - v254
                        local innocent = v59.innocent
                        local v260 = not (0 < v258) and "INNOCENT" or `INNOCENT {v258}`
                        innocent:SetText(v260)
                        local innocent2 = v59.innocent
                        innocent2:SetEnabled(v258 <= 0)
                    end
                end
            end
        )

        layoutCard()
    end

    layoutCard = function()
        --[[
          name: layoutCard
          line: 592
          upvalues:
            v58 (ref,  index: 1)
            v59 (ref,  index: 2)
            udim2FromOffset (copy, index: 3)
            ui (copy, index: 4)
            placeCard (ref,  index: 5)
        ]]
        local v262 = v58
        if not v262 then
            return
        end

        local v263 = not v59.strip.Visible and 0 or v59.strip.Size.Y.Offset + 8
        v59.grid.Position = udim2FromOffset(0, 74 + v263)
        v59.reasons.Position = udim2FromOffset(0, 202 + v263)
        v59.party.Position = udim2FromOffset(0, 222 + v263)
        v59.history.Instance.Position = UDim2.new(1, 0, 0, 222 + v263)
        v59.gear.Position = udim2FromOffset(0, 258 + v263)
        v59.times.Position = udim2FromOffset(0, 300 + v263)

        for _, v265 in {v59.ban, v59.skip, v59.innocent} do
            v265.Instance.Position = UDim2.fromOffset(v265.Instance.Position.X.Offset, 324 + v263)
        end

        v59.body.Visible = true
        local v266 = ui.Compact and 312 or 360
        v262.Size = udim2FromOffset(v266, v59.totalH + v263)
        placeCard()
    end

    local function teamColor(a268)
        --[[
          name: teamColor
          line: 613
          upvalues:
            colors (copy, index: 1)
        ]]
        if a268 == 2 then
            return colors.Enemy
        end

        return colors.Ally
    end

    offSuspect = function()
        --[[
          name: offSuspect
          line: 618
          upvalues:
            state (copy, index: 1)
            v60 (ref,  index: 2)
            v62 (ref,  index: 3)
        ]]
        local v269 = state.Get("SpectateTargetId")
        return v60 ~= nil
            and v62 ~= "left"
            and type(v269) == "string"
            and v269 ~= ""
            and v269 ~= tostring(v60.fighter)
    end

    local function paintLive()
        --[[
          name: paintLive
          line: 624
          upvalues:
            v60 (ref,  index: 1)
            v58 (ref,  index: 2)
            state (copy, index: 3)
            v67 (ref,  index: 4)
            v59 (ref,  index: 5)
            v62 (ref,  index: 6)
            v68 (ref,  index: 7)
            party (ref,  index: 8)
            colors (copy, index: 9)
        ]]
        if not v60 or not v58 then
            return
        end

        local number
        local number2
        local v273
        local v274
        local v275
        local tot
        local member, v278 = state.FindMember(v60.fighter)
        local v279 = v67

        if v279 then
            number = tonumber(v279.k) or 0
        else
            number = if member then tonumber(member.kills) or 0 else tonumber(v60.kills) or 0
        end

        if v279 then
            number2 = tonumber(v279.d) or 0
        else
            number2 = if member then tonumber(member.deaths) or 0 else tonumber(v60.deaths) or 0
        end

        if v279 then
            v273 = tonumber(v279.a) or 0
        else
            v273 = not member and 0 or tonumber(member.assists) or 0
        end

        if v279 then
            v274 = tonumber(v279.dmg) or 0
        else
            v274 = not member and 0 or tonumber(member.damage) or 0
        end

        v59.kd.Text = `{number} / {number2}`

        if v279 and 0 < (tonumber(v279.team) or 0) then
            v275 = tonumber(v279.team)
        else
            v275 = nil
        end

        if not v275 then
            v275 = v278

            if not v275 then
                v275 = tonumber(v60.team)
                v275 = v275 or 0
            end
        end

        local v280 = if v279 then v279.alive ~= false else member == nil or member.alive ~= false
        local v281 = (v62 == "left" or member and member.connected == false) and " · left"
            or v280 and ""
            or " · down"
        v59.kdSub.Text = `{v273} A · {math.floor(v274)} DMG{v281}`

        if not v279 or type(v279.tot) ~= "table" then
            tot = nil
        else
            tot = v279.tot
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

        local v282 = not tot and 0 or tonumber(tot.n) or 0

        if v62 ~= "follow" then
            if 0 < v282 and tot then
                v59.kdSub.Text = `{v273} A · {math.floor(v274)} DMG · all {v282 + 1}: {number + (tonumber(tot.k)
                    or 0)}/{number2 + (tonumber(tot.d) or 0)}{v281}`
            end
        else
            local v283 = not tot and 0 or tonumber(tot.k) or 0
            local v284 = not tot and 0 or tonumber(tot.d) or 0
            v59.kd.Text = `{v283} / {v284}`
            local kdSub = v59.kdSub
            local v286 = v282 ~= 1 and "es" or ""
            local v287 = not tot and 0 or tonumber(tot.a) or 0
            local v288 = not tot and 0 or tonumber(tot.dmg) or 0
            kdSub.Text = `{v282} match{v286} · {v287} A · {(math.floor(v288))} DMG`
        end

        if v279 and type(v279.party) == "table" then
            party = v279.party
        end

        if party ~= nil then
            if #party ~= 0 then
                local parts = {}

                for _, v291 in party do
                    local text = tostring(v291.n)
                    local v293 = not v291.here and v62 ~= "follow" and " (not in this match)" or ""
                    table.insert(parts, text .. v293)
                end

                v59.party.Text = "PARTY  ·  " .. table.concat(parts, ", ")
            else
                v59.party.Text = "PARTY  ·  none, playing alone"
            end
        else
            v59.party.Text = "PARTY  ·  not known yet"
        end

        v59.party.TextColor3 = if party ~= nil and 0 < #party then colors.Accent else colors.TextDim

        if v279 and type(v279.w) == "table" and 0 < v275 then
            local v294
            local number3 = tonumber(v279.w[v275]) or 0
            local v296 = 0
            v294 = v296

            for v297, v298 in v279.w do
                if v297 ~= v275 then
                    v294 = math.max(v294, (tonumber(v298) or 0))
                end
            end

            v59.tag.Text = `ROUND {tonumber(v279.rd) or 0}  ·  {number3}–{v294}`
        end

        if v62 == "follow" then
            v59.tag.Text = "OVERWATCH  ·  FOLLOWING"
        end

        local v299 = if v275 == 2 then colors.Enemy else colors.Ally
        v59.headStroke.Color = v299
        local text = if 0 < v275 and state.Match and state.Match.teams and state.Match.teams[v275] then tostring((state.Match.teams[v275].name
            or "")) else tostring((v60.teamName or ""))
        v59.team.Text = text == "" and "" or string.upper(text)
        v59.team.TextColor3 = v299:Lerp(colors.Text, 0.15)
    end

    paint = function()
        --[[
          name: paint
          line: 686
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
            v102 (ref,  index: 12)
            v68 (ref,  index: 13)
            offSuspect (ref,  index: 14)
            formattedText (ref,  index: 15)
            localPlayer (copy, index: 16)
            v71 (ref,  index: 17)
            paintLive (copy, index: 18)
            layoutCard (ref,  index: 19)
        ]]
        local formattedText2
        local v302
        local v303
        local formattedText3
        local formattedText4
        local v306
        local text3
        local v308
        local formattedText5
        local formattedText6
        local v311
        local v312

        if not v58 then
            buildCard()
        end

        local v313 = v60
        if not v313 then
            return
        end

        local number = tonumber(v313.uid) or 0
        local head = v59.head

        if not (0 < number) then
            formattedText2 = ""
        else
            formattedText2 = `rbxthumb://type=AvatarHeadShot&id={number}&w=150&h=150`
        end

        head.Image = formattedText2
        local member = state.FindMember(v313.fighter)

        if number <= 0 and member then
            portraits.Apply(v59.head, member, 150)
        end

        local name = v59.name
        name.Text = tostring((v313.display or v313.name or "?"))
        v59.handle.Text = `@{tostring((v313.name or "?"))}  ·  {number}`

        if v313.studio == true and string.sub(tostring(v313.fighter), 1, 1) == "b" and member then
            local handle = v59.handle
            local text = handle.Text
            local v320 = member.name or v313.fighter
            handle.Text = text .. `  ·  stand-in {(tostring(v320))}`
        end

        v59.tag.Text = "OVERWATCH"
        v59.reports.Text = tostring((tonumber(v313.reports) or 0))
        local reportsSub = v59.reportsSub
        local number2 = tonumber(v313.total) or 0
        local number3 = tonumber(v313.matches) or 0

        if (tonumber(v313.matches) or 0) ~= 1 then
            v302 = "es"
        else
            v302 = ""
        end

        reportsSub.Text = `{number2} total · {number3} match{v302}`
        local number4 = tonumber(v313.punish) or 0
        v59.punish.Text = tostring(number4)
        local punish = v59.punish

        if not (0 < number4) then
            v303 = colors.Text
        else
            v303 = colors.Danger
        end

        punish.TextColor3 = v303
        local punishSub = v59.punishSub

        if not (0 < (tonumber(v313.innocent) or 0)) then
            formattedText3 = "past bans"
        else
            formattedText3 = `past bans · {v313.innocent}× innocent`
        end

        punishSub.Text = formattedText3
        local age = v59.age

        if const number5 = tonumber(v313.age) then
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

        if not tonumber(v313.age) or not (tonumber(v313.age) < 14) then
            v306 = colors.Text
        else
            v306 = colors.Warning
        end

        age2.TextColor3 = v306
        local ageSub = v59.ageSub

        if not tonumber(v313.age) or not (tonumber(v313.age) < 14) then
            text3 = "Roblox account"
        else
            text3 = "a new account"
        end

        ageSub.Text = text3

        if type(v313.reasons) ~= "table" then
            v308 = {}
        else
            v308 = v313.reasons
        end

        local parts = {}

        for _, v333 in {{"c", "Cheating"}, {"e", "Exploiting"}, {"g", "Teaming / griefing"}} do
            local number6 = tonumber(v308[v333[1]]) or 0

            if 0 < number6 then
                table.insert(parts, (`{v333[2]} {number6}`))
            end
        end

        v59.reasons.Text = not (0 < #parts) and "No reasons given" or table.concat(parts, "  ·  ")
        local number7 = tonumber(v313.now) or 0
        local times = v59.times
        local v337 = math.max(0, (math.floor(number7 - (tonumber(v313.first) or number7))))

        if not (v337 < 60) then
            if not (v337 < 3600) then
                formattedText5 = if v337 < 86400 then `{v337 // 3600}h ago` else `{v337 // 86400}d ago`
            else
                formattedText5 = `{v337 // 60}m ago`
            end
        else
            formattedText5 = "just now"
        end

        local v338 = math.max(0, (math.floor(number7 - (tonumber(v313.last) or number7))))

        if not (v338 < 60) then
            if not (v338 < 3600) then
                formattedText6 = if v338 < 86400 then `{v338 // 3600}h ago` else `{v338 // 86400}d ago`
            else
                formattedText6 = `{v338 // 60}m ago`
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

        if type(v313.loadout) ~= "table" then
            v311 = {}
        else
            v311 = v313.loadout
        end

        local tableClone = table.clone

        if type(v311.items) ~= "table" then
            v312 = {}
        else
            v312 = v311.items
        end

        local values = tableClone(v312)

        if type(v311.armor) == "string" then
            table.insert(values, v311.armor)
        end

        for layoutOrder, value in values do
            if 7 < layoutOrder then
                break
            end

            local parent = ui.new("Frame", {Name = "G" .. layoutOrder, Size = udim2FromOffset(36, 36), LayoutOrder = layoutOrder, BackgroundColor3 = colors.Raised, BackgroundTransparency = 0.4, (ui.Corner(8)), Parent = v59.gear})
            local ui2 = ui.new("Frame", {Name = "Icon", Size = UDim2.fromScale(1, 1), Parent = parent})
            weaponIcon.Set(ui2, value, {glow = false})
        end

        local v347 = ""
        local v348 = colors.Warning

        if v62 == "left" then
            v347 = if const v349 = if v102 then math.max(0, (math.ceil(v102 - os.clock()))) else nil then `LEFT THE MATCH  ·  NEXT CASE IN {v349}s` else "LEFT THE MATCH"
            v348 = colors.Warning
        elseif v62 == "ban" then
            v347 = "BANNED  ·  FINDING THE NEXT CASE…"
            v348 = colors.Danger
        elseif v62 == "innocent" then
            v347 = "MARKED INNOCENT  ·  FINDING THE NEXT CASE…"
            v348 = colors.Success
        elseif v62 == "skip" or v62 == "left-next" then
            v347 = "SKIPPED  ·  FINDING THE NEXT CASE…"
            v348 = colors.Accent
        elseif v62 == "wait" then
            v347 = "FINDING THE NEXT CASE…"
            v348 = colors.Accent
        elseif v62 == "ended" then
            v347 = "MATCH ENDED  ·  FINDING THE NEXT CASE…"
            v348 = colors.Accent
        elseif v62 == "follow" and v68 then
            v347 = tostring((v68.text or ""))

            if v68.st == "offline" or v68.st == "failed" or v68.st == "custom" then
                v348 = colors.Warning
            else
                v348 = colors.Accent
            end
        end

        local ask = v62 == "follow" and v68 ~= nil and v68.ask == true
        local v351 = v347 == "" and offSuspect()
        local v352 = v351
        if v352 then
            local member2 = v60 and state.FindMember(v60.fighter)
            v352 = member2 ~= nil and member2.alive == false
        end

        formattedText = `{v351}{v352}`

        if v352 then
            v347 = "SUSPECT DOWN · BACK ON THEM WHEN THEY RESPAWN"
            v348 = colors.Accent

            if localPlayer:GetAttribute("SpectateFollow") ~= tostring(v313.fighter) then
                localPlayer:SetAttribute("SpectateFollow", (tostring(v313.fighter)))
            end
        elseif v351 then
            local v354
            local v355 = state.Get("SpectateTargetName")
            local stringUpper = string.upper

            if type(v355) ~= "string" or v355 == "" then
                v354 = "someone else"
            else
                v354 = v355
            end

            v347 = `NOT THE SUSPECT · {(stringUpper((tostring(v354))))}`
            v348 = colors.Warning
        end

        local visible = v351 and not v352
        local visible2 = visible
        v59.back.Instance.Visible = visible2
        local stripText = v59.stripText
        stripText.TextXAlignment = if visible2 then Enum.TextXAlignment.Left else Enum.TextXAlignment.Center
        local stripText2 = v59.stripText
        local v361 = visible2 and 10 or 0
        stripText2.Position = udim2FromOffset(v361, 0)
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
                local v366 = ui.Compact and 118 or 130
                size = newUDim2(1, -v366, 1, 0)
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
        strip2.Visible = v347 ~= ""
        v59.stripText.Text = v347
        v59.stripText.TextColor3 = v348
        v59.strip.BackgroundColor3 = v348
        local v369 = v62 ~= "" and v62 ~= "left" and v62 ~= "follow"
        v59.ban:SetEnabled(not v369)
        v59.skip:SetEnabled(not v369)
        local skip = v59.skip
        local text = v62 ~= "left" and "SKIP" or "NEXT"
        skip:SetText(text)
        local pov = v59.pov
        local text2 = v71 and "CAM" or "POV"
        pov:SetText(text2)
        local pov2 = v59.pov
        local style = v71 and "Dark" or "Primary"
        pov2:SetStyle(style)
        local instance = v59.pov.Instance
        local v377 = v62 ~= "follow"
        instance.Visible = v377
        local tag = v59.tag
        v377 = UDim2.new
        local v379 = v62 ~= "follow" and -228 or -160
        tag.Size = v377(1, v379, 1, 0)

        if v369 or v62 == "left" then
            v59.innocent:SetText("INNOCENT")
            v59.innocent:SetEnabled(false)
        end

        paintLive()
        layoutCard()
    end

    local function onPad(userInputState: Enum.UserInputState, a382)
        --[[
          name: onPad
          line: 819
          upvalues:
            v5 (copy, index: 1)
            a8 (copy, index: 2)
            v60 (ref,  index: 3)
            menuManager (copy, index: 4)
            press (ref,  index: 5)
        ]]
        local v383 = v5[a382]

        if not v383 or not a8.OverwatchActive or not v60 or menuManager.Current() ~= nil then
            return Enum.ContextActionResult.Pass
        end

        if userInputState == Enum.UserInputState.Begin then
            press(v383)
        end

        return Enum.ContextActionResult.Sink
    end

    local function show(overwatchActive: boolean)
        --[[
          name: show
          line: 830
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
        local v386 = v58
        local overwatchActive2 = a8.OverwatchActive == true
        a8.OverwatchActive = overwatchActive

        if v386 then
            if overwatchActive and not v386.Visible and not v64 then
                v386.Visible = true
                placeCard()
                ui.Unfade(v386)
                ui.SlideIn(v386, Vector2.new(-30, 0), theme.Tween.PopSmall)
            elseif not overwatchActive then
                v386.Visible = false
            end
        end

        paintTab()

        if overwatchActive ~= overwatchActive2 then
            if overwatchActive then
                menuManager.PushMouse("Overwatch")
                local v388 = {}

                for v389 in v5 do
                    table.insert(v388, v389)
                end

                contextActionService:BindActionAtPriority(
                    "TribesOverwatchPad",
                    function(actionName: string, inputState: Enum.UserInputState, inputObject: InputObject)
                        --[[
                          line: 852
                          upvalues:
                            onPad (copy, index: 1)
                        ]]
                        return (onPad(inputState, inputObject.KeyCode))
                    end,
                    false,
                    Enum.ContextActionPriority.High.Value + 120,
                    table.unpack(v388)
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

    local number2 = nil

    local function closeHistory()
        --[[
          name: closeHistory
          line: 868
          upvalues:
            number2 (ref,  index: 1)
            menuManager (copy, index: 2)
        ]]
        if number2 and menuManager.IsOpen("History") then
            menuManager.Close("History")
        end

        number2 = nil
    end

    press = function(a395)
        --[[
          name: press
          line: 875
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
            v60 (ref,  index: 11)
            number2 (ref,  index: 12)
            menuManager (copy, index: 13)
            v71 (ref,  index: 14)
            applyPov (ref,  index: 15)
            paint (ref,  index: 16)
            colors (copy, index: 17)
            v78 (ref,  index: 18)
            v79 (ref,  index: 19)
            offSuspect (ref,  index: 20)
            localPlayer (copy, index: 21)
            v63 (ref,  index: 22)
            v62 (ref,  index: 23)
            v68 (ref,  index: 24)
            contextActionService (copy, index: 25)
            refreshLobby (ref,  index: 26)
        ]]
        if a395 == "hide" then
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

        if a395 == "next" then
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
                      line: 107
                      upvalues:
                        a8 (copy, index: 1)
                        isBusy (ref,  index: 2)
                        v31 (ref,  index: 3)
                        v22 (ref,  index: 4)
                    ]]
                    local v396, v397, v398
                    local v399, v400, v401 = a8.Remotes.Invoke("OverwatchAction", "Next")

                    if v399 then
                        v396 = true
                        v397, v398 = v401, v400
                    else
                        v396 = false
                        v398 = false
                        v397 = "Couldn't reach the server. Try again."
                    end

                    isBusy = false

                    if v31 then
                        local v402 = v31
                        local v403 = not (0 < v22) and "OVERWATCH" or `OVERWATCH  ·  {v22}`
                        v402:SetText(v403)
                    end

                    if type(v397) == "string" and v397 ~= "" then
                        local toast = a8.Toast
                        local v405 = v396 and v398 == true and "info" or "warning"
                        toast(v397, v405)
                    end
                end
            )

            return
        end

        if a395 == "history" then
            if v60 then
                local number = tonumber(v60.uid) or 0
                number2 = number

                menuManager.Open(
                    "History",
                    {
                        uid = number,
                        name = tostring((v60.name or "?")),
                        fetch = (function()
                            --[[
                              name: fetch
                              line: 892
                              upvalues:
                                a8 (copy, index: 1)
                                number (copy, index: 2)
                            ]]
                            local v407, v408, v409
                            local v410, v411, v412 = a8.Remotes.Invoke("OverwatchAction", "History")

                            if v410 then
                                v407 = true
                                v408, v409 = v411, v412
                            else
                                v407 = false
                                v408 = false
                                v409 = "Couldn't reach the server. Try again."
                            end

                            if v407 and v408 == true and type(v409) == "table" and tonumber(v409.uid) == number then
                                return true, v409.list
                            end

                            return false, nil
                        end)
                    }
                )
            end

            return
        end

        if a395 == "pov" then
            v71 = not v71
            savePrefs()
            applyPov()

            if v58 and v60 then
                paint()
            end

            local text = v71 and "POV OFF · SPECTATE CAMERA" or "POV · THEIR OWN VIEW"
            local accent = colors.Accent

            if v78 and v64 then
                v79 = os.clock() + 3
                v78.label.Text = text
                v78.label.TextColor3 = accent
                ui.Pop(v78.Instance, 0.94)
                task.delay(3.05, paintTab)
            end

            return
        end

        if a395 == "back" then
            if v60 and offSuspect() then
                localPlayer:SetAttribute("SpectateFollow", (tostring(v60.fighter)))
            end

            return
        end

        if v63 or not v60 then
            return
        end

        local v415

        if a395 == "ban" then
            v415 = "Ban"
        elseif a395 == "skip" then
            v415 = v62 ~= "left" and "Skip" or "Left"
        else
            v415 = a395 == "innocent" and "Innocent" or a395 == "stop" and "Stop" or a395 == "wait" and "Wait" or nil
        end

        if not v415 then
            return
        end

        v63 = true

        task.spawn(
            function()
                --[[
                  line: 931
                  upvalues:
                    v415 (copy, index: 1)
                    a8 (copy, index: 2)
                    v63 (ref,  index: 3)
                    v60 (ref,  index: 4)
                    v68 (ref,  index: 5)
                    number2 (ref,  index: 6)
                    menuManager (copy, index: 7)
                    v58 (ref,  index: 8)
                    paintTab (copy, index: 9)
                    contextActionService (copy, index: 10)
                    refreshLobby (ref,  index: 11)
                    applyPov (ref,  index: 12)
                ]]
                local v416, v417, v418
                local v419, v420, v421 = a8.Remotes.Invoke("OverwatchAction", v415)

                if v419 then
                    v416 = true
                    v417, v418 = v420, v421
                else
                    v416 = false
                    v417 = false
                    v418 = "Couldn't reach the server. Try again."
                end

                v63 = false

                if not v416 or v417 ~= true then
                    if type(v418) == "string" and v418 ~= "" then
                        a8.Toast(v418, "error")
                    end
                elseif v415 == "Stop" then
                    v60 = nil
                    v68 = nil

                    if number2 and menuManager.IsOpen("History") then
                        menuManager.Close("History")
                    end

                    number2 = nil
                    local v422 = v58
                    local overwatchActive = a8.OverwatchActive == true
                    a8.OverwatchActive = false

                    if v422 then
                        v422.Visible = false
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
          line: 949
          upvalues:
            v9 (ref,  index: 1)
            v60 (ref,  index: 2)
            v71 (ref,  index: 3)
            v62 (ref,  index: 4)
            state (copy, index: 5)
            offSuspect (ref,  index: 6)
        ]]
        if not v9 then
            return
        end

        local v424 = if v60 then v60.fighter else nil
        local v425 = v60 ~= nil
            and not v71
            and v62 ~= "follow"
            and type(v424) == "string"
            and v424 ~= ""
            and state.Watching()
            and not offSuspect()
        if v425 then
            v9.Watch(v424)
            return
        end

        if v9.IsOn() then
            v9.Stop()
        end
    end

    local function onEvent(a427, a428)
        --[[
          name: onEvent
          line: 963
          upvalues:
            mod (ref,  index: 1)
            v60 (ref,  index: 2)
            number2 (ref,  index: 3)
            menuManager (copy, index: 4)
            party (ref,  index: 5)
            localPlayer (copy, index: 6)
            v61 (ref,  index: 7)
            v62 (ref,  index: 8)
            v67 (ref,  index: 9)
            v102 (ref,  index: 10)
            v68 (ref,  index: 11)
            number (ref,  index: 12)
            v66 (ref,  index: 13)
            v64 (ref,  index: 14)
            v65 (ref,  index: 15)
            v71 (ref,  index: 16)
            v58 (ref,  index: 17)
            buildCard (copy, index: 18)
            paint (ref,  index: 19)
            show (copy, index: 20)
            ui (copy, index: 21)
            colors (copy, index: 22)
            v78 (ref,  index: 23)
            v79 (ref,  index: 24)
            paintTab (copy, index: 25)
            applyPov (ref,  index: 26)
            paintLive (copy, index: 27)
            a8 (copy, index: 28)
            contextActionService (copy, index: 29)
            refreshLobby (ref,  index: 30)
        ]]
        if a427 == "Case" and type(a428) == "table" then
            mod = true
            local v429 = v60 ~= nil and tonumber(v60.uid) == tonumber(a428.uid)
            v60 = a428

            if not v429 then
                if number2 and menuManager.IsOpen("History") then
                    menuManager.Close("History")
                end

                number2 = nil
                party = nil
            end

            if type(a428.party) == "table" then
                party = a428.party
            end

            if type(a428.fighter) == "string" and a428.fighter ~= "" then
                localPlayer:SetAttribute("SpectateFollow", a428.fighter)
            end

            v61 = os.clock() - (tonumber(a428.watched) or 0)

            if a428.left ~= true then
                v62 = ""
            else
                v62 = "left"
            end

            v67 = nil
            v102 = nil

            if type(a428.follow) ~= "table" then
                v68 = nil
            else
                v68 = a428.follow
            end

            if v68 then
                v62 = "follow"
                number = tonumber(a428.watched) or 0
            end

            local ui2 = a428.ui

            if type(ui2) == "table" and not v66 then
                v64 = ui2.h == true

                if ui2.set ~= true then
                    v65 = nil
                else
                    v65 = {x = tonumber(ui2.x) or 0, y = tonumber(ui2.y) or 0}
                end

                v71 = ui2.p == true
                v66 = true
            end

            if not v58 then
                buildCard()
            end

            paint()
            show(true)

            if v58 and not v64 and not v429 then
                ui.Pop(v58, 0.97)
            end

            if v429 then
                local text = v68 and "FOLLOWING" or "WATCHING THEIR MATCH"
                local accent = colors.Accent

                if v78 and v64 then
                    v79 = os.clock() + 3
                    v78.label.Text = text
                    v78.label.TextColor3 = accent
                    ui.Pop(v78.Instance, 0.94)
                    task.delay(3.05, paintTab)
                end
            else
                local v433 = a428.display or a428.name or ""
                local formattedText = `NEW CASE · {(tostring(v433))}`
                local accent = colors.Accent

                if v78 and v64 then
                    v79 = os.clock() + 3
                    v78.label.Text = formattedText
                    v78.label.TextColor3 = accent
                    ui.Pop(v78.Instance, 0.94)
                    task.delay(3.05, paintTab)
                end
            end

            applyPov()

            return
        end

        if a427 == "Follow" and type(a428) == "table" then
            if v60 then
                v68 = a428
                v62 = "follow"
                number = tonumber(a428.watched) or number
                v67 = nil
                paint()
                applyPov()
                local text = tostring(a428.st)
                local text2 = text ~= "joining"
                    and (text ~= "offline" and (text ~= "ended" and "FOLLOWING" or "MATCH ENDED · FOLLOWING")
                        or "OFFLINE")
                    or "JOINING THEIR MATCH"
                local accent = colors.Accent

                if v78 then
                    if not v64 then
                        return
                    end

                    v79 = os.clock() + 3
                    v78.label.Text = text2
                    v78.label.TextColor3 = accent
                    ui.Pop(v78.Instance, 0.94)
                    task.delay(3.05, paintTab)
                end
            end
        elseif a427 == "Stats" and type(a428) == "table" then
            if v60 then
                v67 = a428
                paintLive()
            end
        elseif a427 ~= "Left" then
            if a427 == "Verdict" and type(a428) == "table" then
                if v60 then
                    local v439
                    v62 = a428.kind == "left" and "left-next" or tostring(a428.kind)
                    paint()
                    local text = tostring(a428.kind)
                    local text3 = text ~= "ban"
                        and (text ~= "innocent" and (text ~= "skip" and "NEXT CASE…" or "SKIPPED")
                            or "MARKED INNOCENT")
                        or "BANNED"

                    if text ~= "ban" then
                        v439 = if text == "innocent" then colors.Success else colors.Accent
                    else
                        v439 = colors.Danger
                    end

                    if v78 then
                        if not v64 then
                            return
                        end

                        v79 = os.clock() + 3
                        v78.label.Text = text3
                        v78.label.TextColor3 = v439
                        ui.Pop(v78.Instance, 0.94)
                        task.delay(3.05, paintTab)
                    end
                end
            elseif a427 == "Done" then
                v60 = nil
                v68 = nil

                if number2 and menuManager.IsOpen("History") then
                    menuManager.Close("History")
                end

                number2 = nil
                local v442 = v58
                local overwatchActive = a8.OverwatchActive == true
                a8.OverwatchActive = false

                if v442 then
                    v442.Visible = false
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

                if type(a428) == "string" and a428 ~= "" then
                    a8.Toast(a428, "info")
                end
            elseif a427 == "End" then
                if type(a428) == "table" and a428.next == true and a428.why ~= "stop" then
                    if v60 then
                        v62 = "ended"
                        paint()
                        local accent = colors.Accent

                        if v78 and v64 then
                            v79 = os.clock() + 3
                            v78.label.Text = "MATCH ENDED"
                            v78.label.TextColor3 = accent
                            ui.Pop(v78.Instance, 0.94)
                            task.delay(3.05, paintTab)
                        end
                    end
                elseif v62 == "" or v62 == "left" or v62 == "follow" or type(a428) == "table" and a428.why == "stop" then
                    v60 = nil
                    v68 = nil

                    if number2 and menuManager.IsOpen("History") then
                        menuManager.Close("History")
                    end

                    number2 = nil
                    local v445 = v58
                    local overwatchActive = a8.OverwatchActive == true
                    a8.OverwatchActive = false

                    if v445 then
                        v445.Visible = false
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
            v102 = if type(a428) ~= "table" then nil else if tonumber(a428.next) then os.clock() + tonumber(a428.next) else nil
            paint()
            local warning = colors.Warning

            if v78 then
                if not v64 then
                    return
                end

                v79 = os.clock() + 3
                v78.label.Text = "LEFT THE MATCH"
                v78.label.TextColor3 = warning
                ui.Pop(v78.Instance, 0.94)
                task.delay(3.05, paintTab)
            end
        end
    end

    a8.Remotes.On("OverwatchEvent", onEvent)

    refreshLobby = function()
        --[[
          name: refreshLobby
          line: 1072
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
              line: 1084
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
              line: 1090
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
              line: 1101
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
              line: 1109
              upvalues:
                v78 (ref,  index: 1)
                paintTab (copy, index: 2)
                v58 (ref,  index: 3)
                buildCard (copy, index: 4)
                v60 (ref,  index: 5)
                paint (ref,  index: 6)
                v64 (ref,  index: 7)
                placeCard (ref,  index: 8)
            ]]
            if v78 then
                v78.Instance:Destroy()
                v78 = nil
                paintTab()
            end

            if v58 then
                local visible = v58.Visible
                buildCard()

                if v60 then
                    paint()
                end

                local v453 = v58
                v453.Visible = visible and not v64
                placeCard()
            end
        end
    )

    task.delay(4, askMod)
    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 1126
              upvalues:
                askMod (copy, index: 1)
            ]]
            askMod()
        end
    )
    local text = ""

    a8.Debug.overwatch = function(a455, key, a457)
        --[[
          line: 1132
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
            v71 (ref,  index: 20)
            v9 (ref,  index: 21)
            offSuspect (ref,  index: 22)
            contextActionService (copy, index: 23)
            v64 (ref,  index: 24)
            v78 (ref,  index: 25)
            v67 (ref,  index: 26)
        ]]
        if a455 == "mod" then
            mod = key == true

            if mod then
                buildLobby()

                if v31 then
                    local v458 = v31
                    local v459 = not (0 < v22) and "OVERWATCH" or `OVERWATCH  ·  {v22}`
                    v458:SetText(v459)
                end
            end

            refreshLobby()
        elseif a455 == "case" then
            local v460

            if type(key) ~= "table" then
                v460 = {uid = 156, fighter = "p156", name = "builderman", display = "Builderman", team = 2, teamName = "Raven", reports = 6, total = 9, matches = 4, first = 1000, last = 9400, now = 9640, punish = 1, innocent = 0, age = 9, kills = 7, deaths = 1, left = false, watched = 4, reasons = {c = 7, e = 1, g = 1}, loadout = {armor = "hide_armor", items = {"bronze_sword", "short_bow", "bandage"}}, party = {{n = "@PineNeedle", here = true}, {n = "@FrostBiteKid", here = false}}}
            else
                v460 = key
            end

            onEvent("Case", v460)
        elseif a455 == "press" and type(key) == "string" then
            press(key)
        elseif a455 == "event" then
            onEvent(key, a457)
        elseif a455 == "key" then
            press("hide")
        elseif a455 == "move" then
            if v58 then
                dragTo(v58.AbsolutePosition, Vector2.new(tonumber(key) or 0, tonumber(a457) or 0))
                savePrefs()
            end
        elseif a455 == "reset" then
            v65 = nil
            placeCard()
            savePrefs()
        elseif a455 == "pad" and type(key) == "string" then
            local v461 = Enum.KeyCode[key]
            text = tostring((onPad(Enum.UserInputState.Begin, v461)))
        end

        local v462 = {folded = false, mod = mod, lobby = if v31 then v31.Instance.Visible else false, card = if v58 then v58.Visible else false, name = if v59.name then v59.name.Text else false}
        v462.state = v62
        v462.timer = if v59.timer then v59.timer.Text else false
        v462.kd = if v59.kd then v59.kd.Text else false
        v462.target = state.Get("SpectateTargetId") or false
        v462.fighter = if v60 then v60.fighter else false
        v462.follow = v68 or false
        v462.povOff = v71
        v462.pov = if v9 then v9.Stats() else false
        v462.stripText = if v59.stripText then v59.stripText.Text else false
        v462.away = if v58 and v60 then offSuspect() else false
        v462.strip = if v59.stripText and v59.strip.Visible then v59.stripText.Text else false
        v462.handle = if v59.handle then v59.handle.Text else false
        local padBound = contextActionService:GetBoundActionInfo("TribesOverwatchPad").priorityLevel ~= nil
        v462.padBound = padBound
        v462.hidden = v64
        v462.tab = if v78 then v78.Instance.Visible else false
        v462.tabText = if v78 then v78.label.Text else false
        v462.pos = if v65 then string.format("%.3f,%.3f", v65.x, v65.y) else false
        v462.cardAt = if v58 then string.format("%d,%d", v58.AbsolutePosition.X, v58.AbsolutePosition.Y) else false
        v462.tag = if v59.tag then v59.tag.Text else false
        v462.kdSub = if v59.kdSub then v59.kdSub.Text else false
        v462.live = v67 ~= nil
        v462.party = if v59.party then v59.party.Text else false
        v462.pad = text

        return v462
    end
end

return v4