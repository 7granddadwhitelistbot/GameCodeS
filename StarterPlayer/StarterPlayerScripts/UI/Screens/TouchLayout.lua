local guiService = game:GetService("GuiService")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local starterGui = game:GetService("StarterGui")
local textChatService = game:GetService("TextChatService")
local userInputService = game:GetService("UserInputService")
local v7 = {}
local v8 = nil

local function hideChat()
    --[[
      name: hideChat
      line: 37
      upvalues:
        v8 (ref,  index: 1)
        textChatService (copy, index: 2)
        starterGui (copy, index: 3)
    ]]
    if v8 then
        return
    end

    local v10 = {}

    pcall(
        function()
            --[[
              line: 42
              upvalues:
                textChatService (copy, index: 1)
                v10 (copy, index: 2)
                starterGui (copy, index: 3)
            ]]
            local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
            local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

            if chatWindowConfiguration then
                v10.window = chatWindowConfiguration.Enabled
                chatWindowConfiguration.Enabled = false
            end

            if chatInputBarConfiguration then
                v10.bar = chatInputBarConfiguration.Enabled
                chatInputBarConfiguration.Enabled = false
            end

            v10.core = starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
            starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
        end
    )

    v8 = v10
end

local function restoreChat()
    --[[
      name: restoreChat
      line: 58
      upvalues:
        v8 (ref,  index: 1)
        textChatService (copy, index: 2)
        starterGui (copy, index: 3)
    ]]
    local v14 = v8
    if not v14 then
        return
    end

    v8 = nil

    pcall(
        function()
            --[[
              line: 64
              upvalues:
                textChatService (copy, index: 1)
                v14 (copy, index: 2)
                starterGui (copy, index: 3)
            ]]
            local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
            local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

            if chatWindowConfiguration and v14.window ~= nil then
                chatWindowConfiguration.Enabled = v14.window
            end

            if chatInputBarConfiguration and v14.bar ~= nil then
                chatInputBarConfiguration.Enabled = v14.bar
            end

            if v14.core ~= nil then
                starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, v14.core)
            end
        end
    )
end

local v17 = {
    {name = "Attack", gui = "CombatTouch", root = "Root", label = "ATTACK"},
    {name = "Secondary", gui = "CombatTouch", root = "Root", label = "ALT"},
    {name = "Reload", gui = "CombatTouch", root = "Root", label = "RELOAD"},
    {name = "Jump", gui = "CharacterTouch", root = "Buttons", label = "JUMP"},
    {name = "Slide", gui = "CharacterTouch", root = "Buttons", label = "SLIDE"},
    {name = "View", gui = "CharacterTouch", root = "Buttons", label = "1P / 3P"},
    {name = "Swap", gui = "CombatTouch", root = "Root", label = "SWAP"}
}

function v7.Init(a18)
    --[[
      name: Init
      line: 97
      upvalues:
        players (copy, index: 1)
        v17 (copy, index: 2)
        guiService (copy, index: 3)
        v8 (ref,  index: 4)
        textChatService (copy, index: 5)
        starterGui (copy, index: 6)
        runService (copy, index: 7)
        userInputService (copy, index: 8)
    ]]
    local ui = a18.UI
    local theme = a18.Theme
    local state = a18.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local _ = players.LocalPlayer
    local playerGui = a18.PlayerGui

    local function guiOf(a27)
        --[[
          name: guiOf
          line: 103
          upvalues:
            playerGui (copy, index: 1)
        ]]
        local v28 = playerGui:FindFirstChild(a27.gui)

        if v28 and v28:IsA("ScreenGui") then
            return v28
        end

        return nil
    end

    local function buttonOf(a30)
        --[[
          name: buttonOf
          line: 107
          upvalues:
            playerGui (copy, index: 1)
        ]]
        local v31 = playerGui:FindFirstChild(a30.gui)
        local v32 = if v31 and v31:IsA("ScreenGui") then v31 else nil
        local v33 = v32 and v32:FindFirstChild(a30.root)
        local v34 = v33 and v33:FindFirstChild(a30.name)

        if not v34 or not v34:IsA("GuiObject") or a30.name == "Swap" and not v34.Visible then
            return nil
        end

        return v34
    end

    local editing = false

    local function savedValue(a37)
        --[[
          name: savedValue
          line: 117
          upvalues:
            state (copy, index: 1)
        ]]
        local settings = state.Profile and state.Profile.settings
        local setting = type(settings) == "table" and settings["touch_" .. a37]

        if type(setting) ~= "string" then
            return ""
        end

        return setting
    end

    local v40 = ""

    local function setHotbar(hotbar)
        --[[
          name: setHotbar
          line: 123
          upvalues:
            v40 (ref,  index: 1)
            a18 (copy, index: 2)
        ]]
        if hotbar ~= v40 and a18.Hotbar and a18.Hotbar.SetLayout then
            v40 = hotbar
            a18.Hotbar.SetLayout(hotbar)
        end
    end

    local function applySaved()
        --[[
          name: applySaved
          line: 129
          upvalues:
            editing (ref,  index: 1)
            state (copy, index: 2)
            v40 (ref,  index: 3)
            a18 (copy, index: 4)
            v17 (copy, index: 5)
            playerGui (copy, index: 6)
        ]]
        local touchHotbar

        if editing then
            return
        end

        local settings = state.Profile and state.Profile.settings
        local touchHotbar2 = type(settings) == "table" and settings.touch_Hotbar

        if type(touchHotbar2) ~= "string" then
            touchHotbar = ""
        else
            touchHotbar = touchHotbar2
        end

        if touchHotbar ~= v40 and a18.Hotbar and a18.Hotbar.SetLayout then
            v40 = touchHotbar
            a18.Hotbar.SetLayout(touchHotbar)
        end

        for _, v48 in v17 do
            local v49 = playerGui:FindFirstChild(v48.gui)

            if not v49 or not v49:IsA("ScreenGui") then
                v49 = nil
            end

            if v49 then
                local setting
                local name = v48.name
                local settings2 = state.Profile and state.Profile.settings
                local setting2 = type(settings2) == "table" and settings2["touch_" .. name]

                if type(setting2) == "string" then
                    setting = setting2
                else
                    setting = ""
                end

                local v54 = if setting ~= "" then setting else nil

                if v49:GetAttribute("Override_" .. v48.name) == v54 then
                    continue
                end

                v49:SetAttribute("Override_" .. v48.name, v54)
            end
        end
    end

    state.ProfileChanged:Connect(applySaved)

    playerGui.ChildAdded:Connect(
        function(a55)
            --[[
              line: 146
              upvalues:
                applySaved (copy, index: 1)
            ]]
            if a55.Name == "CombatTouch" or a55.Name == "CharacterTouch" then
                task.defer(applySaved)
            end
        end
    )

    task.defer(applySaved)
    local screenGui = nil
    local ui2 = nil
    local v58 = {}
    local v59 = {}
    local v60 = {}
    local name2 = nil
    local ui3 = nil
    local text = ""
    local v64 = 0

    local function rootSize()
        --[[
          name: rootSize
          line: 166
          upvalues:
            ui2 (ref, index: 1)
        ]]
        return ui2.AbsoluteSize
    end

    local function encode(a67, a68)
        --[[
          name: encode
          line: 172
          upvalues:
            ui2 (ref, index: 1)
        ]]
        local absoluteSize = ui2.AbsoluteSize
        return string.format("%d,%d,%d", math.floor(((a67.x / absoluteSize.X) * 1000) + 0.5), math.floor(((a67.y / absoluteSize.Y) * 1000) + 0.5), (math.floor(((a67.d / math.max(a68, 1)) * 1000) + 0.5)))
    end

    local function encodeHotbar(a71)
        --[[
          name: encodeHotbar
          line: 176
          upvalues:
            ui2 (ref, index: 1)
        ]]
        local flooredValue = math.floor(((a71.k or 1) * 1000) + 0.5)

        if not a71.home then
            local absoluteSize = ui2.AbsoluteSize
            return string.format("%d,%d,%d", math.max(1, (math.floor(((a71.x / absoluteSize.X) * 1000) + 0.5))), math.max(1, (math.floor(((a71.y / absoluteSize.Y) * 1000) + 0.5))), flooredValue)
        end

        if flooredValue == 1000 then
            return ""
        end

        return "0,0," .. flooredValue
    end

    local function slotCount()
        --[[
          name: slotCount
          line: 185
          upvalues:
            state (copy, index: 1)
        ]]
        local v75
        local loadout = state.Profile and state.Profile.loadout
        local items = type(loadout) == "table" and loadout.items

        if type(items) ~= "table" then
            v75 = 4
        else
            v75 = #items
        end

        return (math.clamp(v75, 4, 6))
    end

    local function hotbarPx(a79)
        --[[
          name: hotbarPx
          line: 190
          upvalues:
            a18 (copy, index: 1)
            state (copy, index: 2)
            ui (copy, index: 3)
        ]]
        local v80

        if a18.HotbarSize then
            local v81
            local hotbarSize = a18.HotbarSize
            local loadout = state.Profile and state.Profile.loadout
            local items = type(loadout) == "table" and loadout.items

            if type(items) ~= "table" then
                v81 = 4
            else
                v81 = #items
            end

            v80 = hotbarSize(a79, (math.clamp(v81, 4, 6)))
        else
            v80 = Vector2.new(322, 88) * a79
        end

        return v80 * ui.Scale
    end

    local function homeHotbar(k)
        --[[
          name: homeHotbar
          line: 194
          upvalues:
            ui2 (ref,  index: 1)
            a18 (copy, index: 2)
            state (copy, index: 3)
            ui (copy, index: 4)
        ]]
        local v87
        local absoluteSize = ui2.AbsoluteSize

        if a18.HotbarSize then
            local v89
            local hotbarSize = a18.HotbarSize
            local loadout = state.Profile and state.Profile.loadout
            local items = type(loadout) == "table" and loadout.items

            if type(items) ~= "table" then
                v89 = 4
            else
                v89 = #items
            end

            v87 = hotbarSize(k, (math.clamp(v89, 4, 6)))
        else
            v87 = Vector2.new(322, 88) * k
        end

        local v93 = v87 * ui.Scale
        local v94 = {home = true, x = absoluteSize.X / 2}
        local y = absoluteSize.Y
        local v96 = ui.Compact and 8 or 18
        v94.y = y - (v96 * ui.Scale) - (v93.Y / 2)
        v94.d = v93.X
        v94.h = v93.Y
        v94.k = k

        return v94
    end

    local function readHotbar(a98)
        --[[
          name: readHotbar
          line: 198
          upvalues:
            a18 (copy, index: 1)
            ui2 (ref,  index: 2)
            state (copy, index: 3)
            ui (copy, index: 4)
            v59 (copy, index: 5)
            homeHotbar (copy, index: 6)
        ]]
        local v99 = if a18.Hotbar and a18.Hotbar.ParseLayout then a18.Hotbar.ParseLayout(a98) else nil

        if v99 and v99.free then
            local v100
            local absoluteSize = ui2.AbsoluteSize
            local k = v99.k

            if a18.HotbarSize then
                local v103
                local hotbarSize = a18.HotbarSize
                local loadout = state.Profile and state.Profile.loadout
                local items = type(loadout) == "table" and loadout.items

                if type(items) ~= "table" then
                    v103 = 4
                else
                    v103 = #items
                end

                v100 = hotbarSize(k, (math.clamp(v103, 4, 6)))
            else
                v100 = Vector2.new(322, 88) * k
            end

            local v107 = v100 * ui.Scale
            v59.Hotbar = {home = false, x = v99.x * absoluteSize.X, y = v99.y * absoluteSize.Y, d = v107.X, h = v107.Y, k = v99.k}

            return
        end

        local v108 = not v99 and 1 or v99.k
        v59.Hotbar = homeHotbar(v108)
    end

    local function push(a110)
        --[[
          name: push
          line: 207
          upvalues:
            v59 (copy, index: 1)
            encodeHotbar (copy, index: 2)
            v40 (ref,  index: 3)
            a18 (copy, index: 4)
            v17 (copy, index: 5)
            playerGui (copy, index: 6)
            buttonOf (copy, index: 7)
            encode (copy, index: 8)
        ]]
        local v111 = v59[a110]

        if a110 == "Hotbar" then
            if v111 then
                local v112 = encodeHotbar(v111)

                if v112 ~= v40 and a18.Hotbar and a18.Hotbar.SetLayout then
                    v40 = v112
                    a18.Hotbar.SetLayout(v112)
                end
            end

            return
        end

        for _, v114 in v17 do
            if v114.name == a110 then
                local v115 = playerGui:FindFirstChild(v114.gui)

                if not v115 or not v115:IsA("ScreenGui") then
                    v115 = nil
                end

                local v116 = buttonOf(v114)

                if not v115 then
                    continue
                end

                if not v116 then
                    continue
                end

                if not v111 then
                    continue
                end

                local v117 = v116:GetAttribute("DefaultSize")
                local v118 = "Override_" .. a110

                if type(v117) ~= "number" then
                    v117 = v111.d
                end

                v115:SetAttribute(v118, encode(v111, v117))
            end
        end
    end

    local function readLive()
        --[[
          name: readLive
          line: 227
          upvalues:
            ui2 (ref,  index: 1)
            v17 (copy, index: 2)
            buttonOf (copy, index: 3)
            v59 (copy, index: 4)
        ]]
        local ui = ui2

        for _, v122 in v17 do
            local v123 = buttonOf(v122)

            if v123 and 4 < v123.AbsoluteSize.X then
                local v124 = v123.AbsolutePosition + (v123.AbsoluteSize / 2) - ui.AbsolutePosition
                v59[v122.name] = {x = v124.X, y = v124.Y, d = v123.AbsoluteSize.X}
            elseif not v123 then
                v59[v122.name] = nil
            end
        end
    end

    local ui4 = nil
    local v126 = 0

    local function stripRect(a128: boolean)
        --[[
          name: stripRect
          line: 243
          upvalues:
            ui2 (ref,  index: 1)
            a18 (copy, index: 2)
            ui (copy, index: 3)
            v59 (copy, index: 4)
        ]]
        local absoluteSize = ui2.AbsoluteSize
        local v130 = not a18.HotbarWidth and 404 or a18.HotbarWidth()
        local x = v130 * ui.Scale + 16
        local v132 = 0

        if a128 then
            local hotbar = v59.Hotbar

            if hotbar and hotbar.home then
                v132 = (absoluteSize.Y - (hotbar.y - ((hotbar.h or 0) / 2))) / ui.Scale
            else
                v132 = not a18.HotbarTop and 84 or a18.HotbarTop()
            end

            local v134 = if hotbar and hotbar.home then hotbar.d else 0
            x = math.max(x, v134 + 16)
        end

        local y = (v132 + 58) * ui.Scale

        return Vector2.new((absoluteSize.X / 2) - (x / 2), absoluteSize.Y - y), Vector2.new(x, y)
    end

    local function hotbarRect()
        --[[
          name: hotbarRect
          line: 255
          upvalues:
            v59 (copy, index: 1)
            stripRect (copy, index: 2)
        ]]
        local hotbar = v59.Hotbar
        return stripRect(((hotbar == nil) or (hotbar.home == true)))
    end

    local function boxesHit(vector2: Vector2, vector22: Vector2, a141, a142)
        --[[
          name: boxesHit
          line: 259
        ]]
        return vector2.X < a141.X + a142.X
            and a141.X < vector2.X + vector22.X
            and vector2.Y < a141.Y + a142.Y
            and (a141.Y < vector2.Y + vector22.Y)
    end

    local function hitsBox(a144, a145, a146)
        --[[
          name: hitsBox
          line: 262
        ]]
        local x = math.clamp(a144.x, a145.X, a145.X + a146.X)
        local y = math.clamp(a144.y, a145.Y, a145.Y + a146.Y)

        return (Vector2.new(x, y) - Vector2.new(a144.x, a144.y)).Magnitude < a144.d / 2
    end

    local function validHotbar(a150)
        --[[
          name: validHotbar
          line: 268
          upvalues:
            ui2 (ref,  index: 1)
            ui4 (ref,  index: 2)
            guiService (copy, index: 3)
            v126 (ref,  index: 4)
            ui (copy, index: 5)
            a18 (copy, index: 6)
            v59 (copy, index: 7)
            v58 (copy, index: 8)
            hitsBox (copy, index: 9)
            boxesHit (copy, index: 10)
        ]]
        local absoluteSize = ui2.AbsoluteSize
        local vector2 = Vector2.new(a150.d, (a150.h or a150.d))
        local vector22 = Vector2.new(a150.x, a150.y) - vector2 / 2

        if not (vector22.X < 0) and not (vector22.Y < 0) then
            local v154 = vector22.X + vector2.X

            if not (absoluteSize.X < v154) then
                local v155 = vector22.Y + vector2.Y

                if not (absoluteSize.Y < v155) then
                    local ui3 = ui4

                    if ui3
                        and ui2
                        and boxesHit(vector22, vector2, ui3.AbsolutePosition - ui2.AbsolutePosition, ui3.AbsoluteSize)
                    then
                        return false
                    end

                    local topbarInset = guiService.TopbarInset
                    v126 = math.max(v126, topbarInset.Min.X)

                    if 0 < topbarInset.Height
                        and boxesHit(vector22, vector2, Vector2.zero, (Vector2.new(v126, topbarInset.Max.Y)))
                    then
                        return false
                    end

                    if a150.home then
                        vector22 -= Vector2.new(8, 58 * ui.Scale)
                        vector2 += Vector2.new(16, 58 * ui.Scale)
                    else
                        local absoluteSize2 = ui2.AbsoluteSize
                        local v159 = not a18.HotbarWidth and 404 or a18.HotbarWidth()
                        local x = v159 * ui.Scale + 16
                        local y = 58 * ui.Scale

                        if boxesHit(vector22, vector2, Vector2.new((absoluteSize2.X / 2) - (x / 2), absoluteSize2.Y - y), (Vector2.new(x, y))) then
                            return false
                        end
                    end

                    for v162, v163 in v59 do
                        if v162 ~= "Hotbar" then
                            if not v58[v162] then
                                continue
                            end

                            if not v58[v162].frame.Visible then
                                continue
                            end

                            local v164 = {x = v163.x, y = v163.y}
                            local d = v163.d
                            local v166 = a150.home and 0 or 12
                            v164.d = d + v166

                            if not hitsBox(v164, vector22, vector2) then
                                continue
                            end

                            return false
                        end
                    end

                    return true
                end
            end
        end

        return false
    end

    local function valid(a168, a169)
        --[[
          name: valid
          line: 301
          upvalues:
            validHotbar (copy, index: 1)
            ui2 (ref,  index: 2)
            ui4 (ref,  index: 3)
            hitsBox (copy, index: 4)
            v59 (copy, index: 5)
            stripRect (copy, index: 6)
            guiService (copy, index: 7)
            v126 (ref,  index: 8)
            v58 (copy, index: 9)
        ]]
        if a168 == "Hotbar" then
            return (validHotbar(a169))
        end

        local absoluteSize = ui2.AbsoluteSize
        local v171 = a169.d / 2

        if not (a169.x - v171 < 0) and not (a169.y - v171 < 0) then
            local v172 = a169.x + v171

            if not (absoluteSize.X < v172) then
                local v173 = a169.y + v171

                if not (absoluteSize.Y < v173) then
                    local ui = ui4

                    if ui
                        and ui2
                        and hitsBox(a169, ui.AbsolutePosition - ui2.AbsolutePosition, ui.AbsoluteSize)
                    then
                        return false
                    end

                    local hotbar = v59.Hotbar
                    local v176 = hotbar == nil or hotbar.home == true
                    local vector2, v178 = stripRect(v176)

                    if hitsBox(a169, vector2, v178) then
                        return false
                    end

                    local topbarInset = guiService.TopbarInset
                    v126 = math.max(v126, topbarInset.Min.X)

                    if 0 < topbarInset.Height
                        and hitsBox(a169, Vector2.zero, Vector2.new(v126, topbarInset.Max.Y))
                    then
                        return false
                    end

                    local hotbar2 = v59.Hotbar

                    if hotbar2 and not hotbar2.home then
                        local vector22 = Vector2.new(hotbar2.d, (hotbar2.h or hotbar2.d))

                        if hitsBox({x = a169.x, y = a169.y, d = a169.d + 12}, Vector2.new(hotbar2.x, hotbar2.y) - (vector22 / 2), vector22) then
                            return false
                        end
                    end

                    for v182, v183 in v59 do
                        if v182 ~= a168
                            and v182 ~= "Hotbar"
                            and v58[v182]
                            and v58[v182].frame.Visible
                            and (Vector2.new(a169.x, a169.y) - Vector2.new(v183.x, v183.y)).Magnitude < (v171 + (v183.d / 2)) + 6
                        then
                            return false
                        end
                    end

                    return true
                end
            end
        end

        return false
    end

    local function clampInside(a185)
        --[[
          name: clampInside
          line: 343
          upvalues:
            ui2 (ref, index: 1)
        ]]
        local absoluteSize = ui2.AbsoluteSize
        local minValue = a185.d / 2

        return {x = math.clamp(a185.x, minValue, absoluteSize.X - minValue), y = math.clamp(a185.y, minValue, absoluteSize.Y - minValue), d = a185.d}
    end

    local function hotbarAt(x, y, k)
        --[[
          name: hotbarAt
          line: 349
          upvalues:
            homeHotbar (copy, index: 1)
            ui2 (ref,  index: 2)
        ]]
        local v192 = homeHotbar(k)

        if (Vector2.new(x, y) - Vector2.new(v192.x, v192.y)).Magnitude < 30 then
            return v192
        end

        local absoluteSize = ui2.AbsoluteSize
        local v194 = v192.d / 2
        local v195 = (v192.h or 0) / 2

        return {home = false, x = math.clamp(x, math.min(v194, absoluteSize.X / 2), (math.max(absoluteSize.X - v194, absoluteSize.X / 2))), y = math.clamp(y, math.min(v195, absoluteSize.Y / 2), (math.max(absoluteSize.Y - v195, absoluteSize.Y / 2))), d = v192.d, h = v192.h, k = k}
    end

    local function snap(a197)
        --[[
          name: snap
          line: 362
        ]]
        return math.floor((a197 / 8) + 0.5) * 8
    end

    local function paintHandles()
        --[[
          name: paintHandles
          line: 366
          upvalues:
            v58 (copy, index: 1)
            v59 (copy, index: 2)
            state (copy, index: 3)
            name2 (ref,  index: 4)
            colors (copy, index: 5)
            ui3 (ref,  index: 6)
            v64 (ref,  index: 7)
            text (ref,  index: 8)
        ]]
        local _

        for v200, v201 in v58 do
            local v202 = v59[v200]
            v201.frame.Visible = v202 ~= nil

            if v202 then
                v201.frame.Position = UDim2.fromOffset(v202.x, v202.y)
                v201.frame.Size = UDim2.fromOffset(v202.d, (v202.h or v202.d))

                if v201.slots then
                    local v203
                    local loadout = state.Profile and state.Profile.loadout
                    local items = type(loadout) == "table" and loadout.items

                    if type(items) == "table" then
                        v203 = #items
                    else
                        v203 = 4
                    end

                    local v206 = math.max(math.clamp(v203, 4, 6), 1)
                    local v207 = (v202.h or 0) * 76 / 88

                    for v208, slot in v201.slots do
                        local v210
                        slot.Visible = v208 <= v206
                        slot.Size = UDim2.fromOffset(v207, v207)
                        local udim2FromOffset = UDim2.fromOffset
                        local v212 = v208 - 1

                        if 1 < v206 then
                            v210 = (v202.d - v207) / (v206 - 1)
                        else
                            v210 = 0
                        end

                        slot.Position = udim2FromOffset(v212 * v210, (v202.h or 0) - v207)
                    end
                end
            end

            local visible = v200 == name2
            v201.stroke.Color = if visible then colors.Accent else colors.Text
            v201.stroke.Transparency = visible and 0 or 0.35
            v201.stroke.Thickness = visible and 3 or 2
            v201.knob.Visible = visible
            v201.frame.BackgroundTransparency = visible and 0.8 or 0.9
        end

        if ui3 then
            local v214 = name2 and v59[name2]

            if os.clock() < v64 then
                ui3.Text = text
                ui3.TextColor3 = colors.Danger

                return
            end

            ui3.Text = not v214 and "TAP A BUTTON"
                or (if v214.k then string.format("%s  ·  %d%%", v58[name2].spec.label, (math.floor((v214.k * 100) + 0.5))) else string.format("%s  ·  %d", v58[name2].spec.label, (math.floor(v214.d))))
            ui3.TextColor3 = if v214 then colors.Text else colors.TextDim
        end
    end

    local function flash(a216)
        --[[
          name: flash
          line: 402
          upvalues:
            text (ref,  index: 1)
            v64 (ref,  index: 2)
            paintHandles (copy, index: 3)
        ]]
        local v217 = os.clock() + 1.2
        text = a216
        v64 = v217
        paintHandles()
    end

    local function tryMove(a219, a220)
        --[[
          name: tryMove
          line: 407
          upvalues:
            hotbarAt (copy, index: 1)
            clampInside (copy, index: 2)
            valid (copy, index: 3)
            text (ref,  index: 4)
            v64 (ref,  index: 5)
            paintHandles (copy, index: 6)
            v59 (copy, index: 7)
            push (copy, index: 8)
        ]]
        local v221 = if a219 == "Hotbar" then hotbarAt(math.floor((a220.x / 8) + 0.5) * 8, math.floor((a220.y / 8) + 0.5) * 8, (a220.k
            or 1)) else clampInside({x = math.floor((a220.x / 8) + 0.5) * 8, y = math.floor((a220.y / 8) + 0.5) * 8, d = a220.d})

        if not valid(a219, v221) then
            local v222 = os.clock() + 1.2
            text = "TOO CLOSE"
            v64 = v222
            paintHandles()

            return false
        end

        v59[a219] = v221
        push(a219)
        v64 = 0
        paintHandles()

        return true
    end

    local function tryResize(a224, a225)
        --[[
          name: tryResize
          line: 419
          upvalues:
            v59 (copy, index: 1)
            a18 (copy, index: 2)
            state (copy, index: 3)
            ui (copy, index: 4)
            homeHotbar (copy, index: 5)
            hotbarAt (copy, index: 6)
            clampInside (copy, index: 7)
            valid (copy, index: 8)
            text (ref,  index: 9)
            v64 (ref,  index: 10)
            paintHandles (copy, index: 11)
            push (copy, index: 12)
        ]]
        local v226
        local v227 = v59[a224]
        if not v227 then
            return false
        end

        if a224 ~= "Hotbar" then
            v226 = clampInside({x = v227.x, y = v227.y, d = math.clamp(math.floor((a225 / 4) + 0.5) * 4, 52, 170)})
        else
            local v228

            if a18.HotbarSize then
                local v229
                local hotbarSize = a18.HotbarSize
                local loadout = state.Profile and state.Profile.loadout
                local items = type(loadout) == "table" and loadout.items

                if type(items) ~= "table" then
                    v229 = 4
                else
                    v229 = #items
                end

                v228 = hotbarSize(1, (math.clamp(v229, 4, 6)))
            else
                v228 = Vector2.new(322, 88) * 1
            end

            local clampedValue = math.clamp(math.floor(((a225 / (v228 * ui.Scale).X) * 20) + 0.5) / 20, 0.6, 1.5)

            if v227.home then
                v226 = homeHotbar(clampedValue)
            else
                v226 = hotbarAt(v227.x, v227.y, clampedValue)
            end
        end

        if not valid(a224, v226) then
            local v234 = os.clock() + 1.2
            text = "NO ROOM"
            v64 = v234
            paintHandles()

            return false
        end

        v59[a224] = v226
        push(a224)
        paintHandles()

        return true
    end

    local v235 = nil

    local function pointerOf(a237)
        --[[
          name: pointerOf
          line: 443
          upvalues:
            ui2 (ref,  index: 1)
            ui (copy, index: 2)
        ]]
        local ui3 = ui2

        if a237.UserInputType == Enum.UserInputType.Touch then
            return Vector2.new(a237.Position.X, a237.Position.Y) - ui3.AbsolutePosition
        end

        return ui.PointerAbs() - ui3.AbsolutePosition
    end

    local function hideOthers(a240)
        --[[
          name: hideOthers
          line: 452
          upvalues:
            a18 (copy, index: 1)
            v8 (ref,  index: 2)
            textChatService (copy, index: 3)
            starterGui (copy, index: 4)
        ]]
        a18.SetHudHidden("TouchEditor", a240)

        if a18.TopbarSettings and a18.TopbarSettings.SetHidden then
            a18.TopbarSettings.SetHidden("TouchEditor", a240)
        end

        if a240 then
            if v8 then
                return
            end

            local v241 = {}

            pcall(
                function()
                    --[[
                      line: 42
                      upvalues:
                        textChatService (copy, index: 1)
                        v241 (copy, index: 2)
                        starterGui (copy, index: 3)
                    ]]
                    local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                    local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                    if chatWindowConfiguration then
                        v241.window = chatWindowConfiguration.Enabled
                        chatWindowConfiguration.Enabled = false
                    end

                    if chatInputBarConfiguration then
                        v241.bar = chatInputBarConfiguration.Enabled
                        chatInputBarConfiguration.Enabled = false
                    end

                    v241.core = starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
                    starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
                end
            )

            v8 = v241

            return
        end

        local v244 = v8
        if not v244 then
            return
        end

        v8 = nil

        pcall(
            function()
                --[[
                  line: 64
                  upvalues:
                    textChatService (copy, index: 1)
                    v244 (copy, index: 2)
                    starterGui (copy, index: 3)
                ]]
                local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                if chatWindowConfiguration and v244.window ~= nil then
                    chatWindowConfiguration.Enabled = v244.window
                end

                if chatInputBarConfiguration and v244.bar ~= nil then
                    chatInputBarConfiguration.Enabled = v244.bar
                end

                if v244.core ~= nil then
                    starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, v244.core)
                end
            end
        )
    end

    local v247 = nil

    local function build()
        --[[
          name: build
          line: 465
          upvalues:
            playerGui (copy, index: 1)
            screenGui (ref,  index: 2)
            ui (copy, index: 3)
            colors (copy, index: 4)
            ui2 (ref,  index: 5)
            name2 (ref,  index: 6)
            paintHandles (copy, index: 7)
            fonts (copy, index: 8)
            runService (copy, index: 9)
            editing (ref,  index: 10)
            v59 (copy, index: 11)
            stripRect (copy, index: 12)
            v17 (copy, index: 13)
            theme (copy, index: 14)
            v58 (copy, index: 15)
            v235 (ref,  index: 16)
            a18 (copy, index: 17)
            ui4 (ref,  index: 18)
            guiService (copy, index: 19)
            ui3 (ref,  index: 20)
            state (copy, index: 21)
            tryResize (copy, index: 22)
            v40 (ref,  index: 23)
            readHotbar (copy, index: 24)
            readLive (copy, index: 25)
            v247 (ref,  index: 26)
            userInputService (copy, index: 27)
            tryMove (copy, index: 28)
        ]]
        local trTouchEditor = Instance.new("ScreenGui")
        trTouchEditor.Name = "TR_TouchEditor"
        trTouchEditor.ResetOnSpawn = false
        trTouchEditor.IgnoreGuiInset = true
        trTouchEditor.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        trTouchEditor.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        trTouchEditor.DisplayOrder = 60
        trTouchEditor.Enabled = false
        trTouchEditor.Parent = playerGui
        screenGui = trTouchEditor
        local parent = ui.new("TextButton", {Name = "Root", BackgroundTransparency = 0.72, Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = trTouchEditor})
        ui2 = parent
        local parent2 = ui.new("Frame", {Name = "Grid", ClipsDescendants = true, Size = UDim2.fromScale(1, 1), Parent = parent})

        for index = 1, 60 do
            ui.new("Frame", {BackgroundTransparency = 0.94, BorderSizePixel = 0, Position = UDim2.fromOffset((index * 8) * 4, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = colors.Text, Parent = parent2})
            ui.new("Frame", {BackgroundTransparency = 0.94, BorderSizePixel = 0, Position = UDim2.fromOffset(0, (index * 8) * 4), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = colors.Text, Parent = parent2})
        end

        parent.Activated:Connect(
            function()
                --[[
                  line: 492
                  upvalues:
                    name2 (ref,  index: 1)
                    paintHandles (copy, index: 2)
                ]]
                name2 = nil
                paintHandles()
            end
        )

        local parent3 = ui.new("Frame", {Name = "HotbarZone", BackgroundColor3 = colors.Text, BackgroundTransparency = 0.9, ZIndex = 2, ui.Corner(10), (ui.Stroke(colors.Text, 1, 0.7)), Parent = parent})
        ui.new("TextLabel", {Text = "HEALTH", TextSize = 13, ZIndex = 2, Size = UDim2.fromScale(1, 1), TextYAlignment = Enum.TextYAlignment.Top, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent3})

        runService.Heartbeat:Connect(
            function()
                --[[
                  line: 515
                  upvalues:
                    editing (ref,  index: 1)
                    v59 (copy, index: 2)
                    stripRect (copy, index: 3)
                    parent3 (copy, index: 4)
                ]]
                if editing then
                    local hotbar = v59.Hotbar
                    local v255 = hotbar == nil or hotbar.home == true
                    local vector2, _ = stripRect(v255)
                    local vector22 = vector2
                    parent3.Position = UDim2.fromOffset(vector22.X, vector22.Y)
                    local v259
                    parent3.Size = UDim2.fromOffset(v259.X, v259.Y)
                end
            end
        )

        local values = table.clone(v17)
        table.insert(values, {name = "Hotbar", gui = "", root = "", label = "HOTBAR"})

        for _, spec in values do
            local slots
            local v264 = spec.name == "Hotbar"
            local newUi = ui.new
            local v266 = {Name = spec.name, AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = colors.Accent, BackgroundTransparency = 0.9, Text = "", AutoButtonColor = false, ZIndex = 5}
            local corner = ui.Corner
            local v268 = v264 and 12 or theme.Radius.Pill
            v266[1] = (corner(v268))
            v266.Parent = parent
            local ui5 = newUi("TextButton", v266)
            local stroke = ui.Stroke(colors.Text, 2, 0.35)
            stroke.Parent = ui5
            local newUi2 = ui.new
            local v272 = {TextSize = 12, ZIndex = 5}
            local newVector2 = Vector2.new
            local y = v264 and 0.5 or 0
            v272.AnchorPoint = newVector2(0.5, y)
            v272.Position = if v264 then UDim2.fromScale(0.5, 0.56) else UDim2.new(0.5, 0, 1, 4)
            v272.Size = UDim2.fromOffset(120, 16)
            v272.Text = spec.label
            v272.FontFace = fonts.Heavy
            v272.TextColor3 = colors.TextDim
            v272.Parent = ui5
            local ui6 = newUi2("TextLabel", v272)
            ui.TextStroke(colors.Void, 1, 0.3).Parent = ui6
            local newUi3 = ui.new
            local v277 = {Name = "Resize", AnchorPoint = Vector2.new(0.5, 0.5), Position = if v264 then UDim2.fromScale(1, 0) else UDim2.fromScale(0.854, 0.854)}
            v277.Size = UDim2.fromOffset(30, 30)
            v277.BackgroundColor3 = colors.Accent
            v277.Text = ""
            v277.AutoButtonColor = false
            v277.Visible = false
            v277.ZIndex = 7
            v277[1], v277[2] = ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Text, 2, 0))
            v277.Parent = ui5
            local knob = newUi3("TextButton", v277)

            if v264 then
                slots = {}

                for index = 1, 6 do
                    slots[index] = ui.new("Frame", {Name = "Slot" .. index, BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.35, ZIndex = 4, ui.Corner(8), (ui.Stroke(colors.Text, 1, 0.6)), Parent = ui5})
                end

                ui6.ZIndex = 6
                ui6.TextColor3 = colors.Text
            else
                slots = nil
            end

            v58[spec.name] = {spec = spec, frame = ui5, stroke = stroke, label = ui6, knob = knob, slots = slots}

            local function begin(input, mode: string)
                --[[
                  name: begin
                  line: 577
                  upvalues:
                    v235 (ref,  index: 1)
                    v59 (copy, index: 2)
                    spec (copy, index: 3)
                    name2 (ref,  index: 4)
                    ui2 (ref,  index: 5)
                    ui (copy, index: 6)
                    paintHandles (copy, index: 7)
                    a18 (copy, index: 8)
                ]]
                local userInputType = input.UserInputType

                if userInputType ~= Enum.UserInputType.Touch and userInputType ~= Enum.UserInputType.MouseButton1
                    or input.UserInputState ~= Enum.UserInputState.Begin
                    or v235
                then
                    return
                end

                local v284 = v59[spec.name]
                if not v284 then
                    return
                end

                name2 = spec.name
                local ui3 = ui2
                local v286 = if input.UserInputType == Enum.UserInputType.Touch then Vector2.new(input.Position.X, input.Position.Y) - ui3.AbsolutePosition else ui.PointerAbs() - ui3.AbsolutePosition
                local offset = v286 - Vector2.new(v284.x, v284.y)
                v235 = {input = input, name = spec.name, mode = mode, offset = offset, d0 = v284.d, dist0 = math.max(offset.Magnitude, 8)}
                paintHandles()
                a18.Sounds.Play("Select")
            end

            ui5.InputBegan:Connect(
                function(input)
                    --[[
                      line: 593
                      upvalues:
                        begin (copy, index: 1)
                    ]]
                    begin(input, "move")
                end
            )
            knob.InputBegan:Connect(
                function(input)
                    --[[
                      line: 596
                      upvalues:
                        begin (copy, index: 1)
                    ]]
                    begin(input, "resize")
                end
            )
        end

        local parent4 = ui.new("Frame", {Name = "Toolbar", AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(476, 44), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.08, ZIndex = 10, ui.Corner(14), ui.Stroke(colors.Stroke, 1, 0.88), ui.Padding(0, 4), (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent})
        ui4 = parent4
        local ui7 = ui.new("UIScale", {Parent = parent4})

        local function placeBar()
            --[[
              name: placeBar
              line: 618
              upvalues:
                parent (copy, index: 1)
                guiService (copy, index: 2)
                ui7 (copy, index: 3)
                parent4 (copy, index: 4)
            ]]
            local v293
            local absoluteSize = parent.AbsoluteSize
            local topbarInset = guiService.TopbarInset

            if not (1000 <= absoluteSize.X) then
                v293 = 1
            else
                v293 = 1.15
            end

            local v296 = 12
            local v297 = (v293 * 44) / 2 + 8
            local v298 = absoluteSize.X - 12

            if 0 < topbarInset.Height then
                v296 = topbarInset.Min.X + 8
                v297 = topbarInset.Min.Y + topbarInset.Height / 2
                v298 = math.min(v298, topbarInset.Max.X - 8)
            end

            local scale = math.min(v293, (v298 - v296) / 476)

            if 0.8 <= scale then
                ui7.Scale = scale
                parent4.Position = UDim2.fromOffset(v296, v297)

                return
            end

            local scale2 = math.min(v293, (absoluteSize.X - 24) / 476)
            ui7.Scale = scale2
            parent4.Position = UDim2.fromOffset((absoluteSize.X - (scale2 * 476)) / 2, math.max(v297 + 22, 44) + 6 + ((scale2 * 44) / 2))
        end

        placeBar()
        parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeBar)
        guiService:GetPropertyChangedSignal("TopbarInset"):Connect(placeBar)
        ui3 = ui.new("TextLabel", {Name = "Selected", Text = "", TextSize = 14, LayoutOrder = 1, ZIndex = 10, Size = UDim2.fromOffset(116, 36), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent4})

        local function stepBtn(name: string, iconName: string, layoutOrder: number, a305: number)
            --[[
              name: stepBtn
              line: 653
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
                parent4 (copy, index: 3)
                name2 (ref,  index: 4)
                v59 (copy, index: 5)
                a18 (copy, index: 6)
                state (copy, index: 7)
                tryResize (copy, index: 8)
            ]]
            local v306 = ui.IconButton({IconScale = 0.42, Transparency = 0.1, ZIndex = 10, Name = name, IconName = iconName, Size = UDim2.fromOffset(36, 36), Color = colors.Raised, LayoutOrder = layoutOrder, Parent = parent4})

            v306.Activated:Connect(
                function()
                    --[[
                      line: 665
                      upvalues:
                        name2 (ref,  index: 1)
                        v59 (copy, index: 2)
                        a18 (copy, index: 3)
                        state (copy, index: 4)
                        ui (copy, index: 5)
                        a305 (copy, index: 6)
                        tryResize (copy, index: 7)
                    ]]
                    if name2 and v59[name2] then
                        local v307
                        local v308 = v59[name2]

                        if v308.k then
                            local v309

                            if a18.HotbarSize then
                                local v310
                                local hotbarSize = a18.HotbarSize
                                local loadout = state.Profile and state.Profile.loadout
                                local items = type(loadout) == "table" and loadout.items

                                if type(items) ~= "table" then
                                    v310 = 4
                                else
                                    v310 = #items
                                end

                                v309 = hotbarSize(1, (math.clamp(v310, 4, 6)))
                            else
                                v309 = Vector2.new(322, 88) * 1
                            end

                            v307 = (v309 * ui.Scale).X * 0.05 * math.sign(a305)
                        else
                            v307 = a305
                        end

                        if tryResize(name2, v308.d + v307) then
                            local pitch
                            local play = a18.Sounds.Play
                            local v316 = {}

                            if not (0 < a305) then
                                pitch = 0.9
                            else
                                pitch = 1.15
                            end

                            v316.pitch = pitch
                            play("Tick", v316)

                            return
                        end

                        a18.Sounds.Play("Error")
                    end
                end
            )
        end

        stepBtn("Smaller", "minus", 2, -8)
        stepBtn("Bigger", "plus", 3, 8)
        ui.new("Frame", {Name = "Gap", LayoutOrder = 4, Size = UDim2.fromOffset(6, 1), Parent = parent4})

        local function action(name: string, text: string, style: string, a321: number, layoutOrder: number, a323)
            --[[
              name: action
              line: 680
              upvalues:
                ui (copy, index: 1)
                parent4 (copy, index: 2)
            ]]
            local v324 = ui.Button({TextSize = 15, Radius = 10, ZIndex = 10, Name = name, Text = text, Style = style, Size = UDim2.fromOffset(a321, 36), LayoutOrder = layoutOrder, Parent = parent4})
            v324.Activated:Connect(a323)
        end

        action(
            "Reset",
            "RESET",
            "Dark",
            80,
            5,
            function()
                --[[
                  line: 684
                  upvalues:
                    v17 (copy, index: 1)
                    playerGui (copy, index: 2)
                    v40 (ref,  index: 3)
                    a18 (copy, index: 4)
                    readHotbar (copy, index: 5)
                    readLive (copy, index: 6)
                    v59 (copy, index: 7)
                    paintHandles (copy, index: 8)
                ]]
                for _, v326 in v17 do
                    local v327 = playerGui:FindFirstChild(v326.gui)

                    if not v327 or not v327:IsA("ScreenGui") then
                        v327 = nil
                    end

                    if v327 then
                        v327:SetAttribute("Override_" .. v326.name, nil)
                    end
                end

                if v40 ~= "" and a18.Hotbar and a18.Hotbar.SetLayout then
                    v40 = ""
                    a18.Hotbar.SetLayout("")
                end

                readHotbar("")
                task.wait()
                task.wait()
                readLive()

                for v328 in v59 do
                    if v328 ~= "Hotbar" then
                        v59[v328].x = math.floor((v59[v328].x / 8) + 0.5) * 8
                        v59[v328].y = math.floor((v59[v328].y / 8) + 0.5) * 8
                    end
                end

                paintHandles()
            end
        )

        action(
            "Cancel",
            "CANCEL",
            "Dark",
            90,
            6,
            function()
                --[[
                  line: 705
                  upvalues:
                    v247 (ref, index: 1)
                ]]
                v247(false)
            end
        )
        action(
            "Save",
            "SAVE",
            "Primary",
            80,
            7,
            function()
                --[[
                  line: 708
                  upvalues:
                    v247 (ref, index: 1)
                ]]
                v247(true)
            end
        )

        userInputService.InputChanged:Connect(
            function(input2: InputObject)
                --[[
                  line: 713
                  upvalues:
                    v235 (ref,  index: 1)
                    ui2 (ref,  index: 2)
                    ui (copy, index: 3)
                    v59 (copy, index: 4)
                    tryMove (copy, index: 5)
                    tryResize (copy, index: 6)
                ]]
                local v330 = v235
                if not v330 then
                    return
                end

                if v330.input.UserInputType ~= Enum.UserInputType.Touch then
                    if input2.UserInputType ~= Enum.UserInputType.MouseMovement then
                        return
                    end
                elseif input2 ~= v330.input then
                    return
                end

                local input = v330.input
                local ui3 = ui2
                local v333 = if input.UserInputType == Enum.UserInputType.Touch then Vector2.new(input.Position.X, input.Position.Y) - ui3.AbsolutePosition else ui.PointerAbs() - ui3.AbsolutePosition
                local v334 = v59[v330.name]
                if not v334 then
                    return
                end

                if v330.mode == "move" then
                    tryMove(v330.name, {x = v333.X - v330.offset.X, y = v333.Y - v330.offset.Y, d = v334.d, h = v334.h, k = v334.k})
                    return
                end

                local magnitude = (v333 - Vector2.new(v334.x, v334.y)).Magnitude
                tryResize(v330.name, v330.d0 * magnitude / v330.dist0)
            end
        )

        local function ended(inputObject: InputObject)
            --[[
              name: ended
              line: 738
              upvalues:
                v235 (ref, index: 1)
            ]]
            local v338 = v235
            if not v338 then
                return
            end

            if v338.input.UserInputType ~= Enum.UserInputType.Touch then
                if inputObject.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end
            elseif inputObject ~= v338.input then
                return
            end

            v235 = nil
        end

        userInputService.InputEnded:Connect(ended)
        userInputService.TouchEnded:Connect(ended)

        runService.Heartbeat:Connect(
            function()
                --[[
                  line: 757
                  upvalues:
                    editing (ref,  index: 1)
                    v235 (ref,  index: 2)
                    v59 (copy, index: 3)
                    readLive (copy, index: 4)
                    paintHandles (copy, index: 5)
                ]]
                if not editing then
                    return
                end

                local name = v235 and v235.name
                local v340 = name and v59[name]
                readLive()

                if name and v340 then
                    v59[name] = v340
                end

                paintHandles()
            end
        )
    end

    local function open()
        --[[
          name: open
          line: 771
          upvalues:
            editing (ref,  index: 1)
            screenGui (ref,  index: 2)
            build (copy, index: 3)
            v126 (ref,  index: 4)
            guiService (copy, index: 5)
            a18 (copy, index: 6)
            v8 (ref,  index: 7)
            textChatService (copy, index: 8)
            starterGui (copy, index: 9)
            v60 (copy, index: 10)
            v17 (copy, index: 11)
            playerGui (copy, index: 12)
            v40 (ref,  index: 13)
            name2 (ref,  index: 14)
            v64 (ref,  index: 15)
            v59 (copy, index: 16)
            readHotbar (copy, index: 17)
            readLive (copy, index: 18)
            paintHandles (copy, index: 19)
        ]]
        if editing then
            return
        end

        if not screenGui then
            build()
        end

        editing = true
        v126 = guiService.TopbarInset.Min.X
        a18.MenuManager.CloseAll(true)
        a18.MenuManager.PushMouse("TouchEditor")
        a18.SetHudHidden("TouchEditor", true)

        if a18.TopbarSettings and a18.TopbarSettings.SetHidden then
            a18.TopbarSettings.SetHidden("TouchEditor", true)
        end

        if not v8 then
            local v342 = {}

            pcall(
                function()
                    --[[
                      line: 42
                      upvalues:
                        textChatService (copy, index: 1)
                        v342 (copy, index: 2)
                        starterGui (copy, index: 3)
                    ]]
                    local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                    local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                    if chatWindowConfiguration then
                        v342.window = chatWindowConfiguration.Enabled
                        chatWindowConfiguration.Enabled = false
                    end

                    if chatInputBarConfiguration then
                        v342.bar = chatInputBarConfiguration.Enabled
                        chatInputBarConfiguration.Enabled = false
                    end

                    v342.core = starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
                    starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
                end
            )

            v8 = v342
        end

        table.clear(v60)

        for _, v346 in v17 do
            local v347 = playerGui:FindFirstChild(v346.gui)

            if not v347 or not v347:IsA("ScreenGui") then
                v347 = nil
            end

            if v347 then
                v60[v346.name] = v347:GetAttribute("Override_" .. v346.name)
                v347:SetAttribute("EditPreview", true)
            end
        end

        v60.Hotbar = v40
        name2 = nil
        v64 = 0
        screenGui.Enabled = true
        task.wait()
        task.wait()
        table.clear(v59)
        readHotbar(v40)
        readLive()
        paintHandles()
        a18.Sounds.Play("Open")
    end

    v247 = function(a348)
        --[[
          line: 804
          upvalues:
            editing (ref,  index: 1)
            v235 (ref,  index: 2)
            v17 (copy, index: 3)
            playerGui (copy, index: 4)
            v60 (copy, index: 5)
            v40 (ref,  index: 6)
            a18 (copy, index: 7)
            screenGui (ref,  index: 8)
            v8 (ref,  index: 9)
            textChatService (copy, index: 10)
            starterGui (copy, index: 11)
            state (copy, index: 12)
            applySaved (copy, index: 13)
        ]]
        if not editing then
            return
        end

        v235 = nil
        local v349 = {}

        for _, v351 in v17 do
            local v352 = playerGui:FindFirstChild(v351.gui)

            if not v352 or not v352:IsA("ScreenGui") then
                v352 = nil
            end

            if v352 then
                local v353 = v352:GetAttribute("Override_" .. v351.name)
                local name = v351.name

                if type(v353) ~= "string" then
                    v353 = ""
                end

                v349[name] = v353

                if not a348 then
                    v352:SetAttribute("Override_" .. v351.name, v60[v351.name])
                end

                v352:SetAttribute("EditPreview", nil)
            end
        end

        v349.Hotbar = v40

        if not a348 then
            local hotbar = v60.Hotbar or ""

            if hotbar ~= v40 and a18.Hotbar and a18.Hotbar.SetLayout then
                v40 = hotbar
                a18.Hotbar.SetLayout(hotbar)
            end
        end

        screenGui.Enabled = false
        editing = false
        a18.MenuManager.PopMouse("TouchEditor")
        a18.SetHudHidden("TouchEditor", false)

        if a18.TopbarSettings and a18.TopbarSettings.SetHidden then
            a18.TopbarSettings.SetHidden("TouchEditor", false)
        end

        if const v356 = v8 then
            v8 = nil

            pcall(
                function()
                    --[[
                      line: 64
                      upvalues:
                        textChatService (copy, index: 1)
                        v356 (copy, index: 2)
                        starterGui (copy, index: 3)
                    ]]
                    local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                    local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                    if chatWindowConfiguration and v356.window ~= nil then
                        chatWindowConfiguration.Enabled = v356.window
                    end

                    if chatInputBarConfiguration and v356.bar ~= nil then
                        chatInputBarConfiguration.Enabled = v356.bar
                    end

                    if v356.core ~= nil then
                        starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, v356.core)
                    end
                end
            )
        end

        if not a348 then
            a18.Sounds.Play("Close")
            return
        end

        local v359
        a18.Sounds.Play("Equip")
        local settings = state.Profile.settings

        if type(settings) == "table" then
            v359 = settings
        else
            local settings2 = {}
            state.Profile.settings = settings2
            v359 = settings2
        end

        task.spawn(
            function()
                --[[
                  line: 836
                  upvalues:
                    v349 (copy, index: 1)
                    state (copy, index: 2)
                    a18 (copy, index: 3)
                    v359 (ref,  index: 4)
                    applySaved (copy, index: 5)
                ]]
                local v362 = true
                local v363 = {}
                local _

                for v365, v366 in v349 do
                    local setting
                    local settings = state.Profile and state.Profile.settings
                    local setting2 = type(settings) == "table" and settings["touch_" .. v365]

                    if type(setting2) == "string" then
                        setting = setting2
                    else
                        setting = ""
                    end

                    if setting ~= v366 then
                        v363["touch_" .. v365] = v366
                    end
                end

                if next(v363) ~= nil then
                    v362 = a18.ProfileAction("SetSettings", v363) == true

                    if v362 then
                        for v370, v371 in v363 do
                            v359[v370] = v371
                        end
                    end
                end

                local toast = a18.Toast
                local v373 = v362 and "Controls saved" or "Couldn't save every button"
                local v374 = v362 and "info" or "error"
                toast(v373, v374)
                applySaved()
            end
        )
    end

    state.PlayerStateChanged:Connect(
        function()
            --[[
              line: 862
              upvalues:
                editing (ref, index: 1)
                v247 (ref, index: 2)
            ]]
            if editing then
                v247(false)
            end
        end
    )

    a18.OpenTouchEditor = function()
        --[[
          line: 868
          upvalues:
            open (copy, index: 1)
        ]]
        task.spawn(open)
    end

    a18.Debug.touchEditor = function(a375, key, a377, a378)
        --[[
          line: 871
          upvalues:
            open (copy, index: 1)
            v247 (ref,  index: 2)
            v59 (copy, index: 3)
            tryMove (copy, index: 4)
            tryResize (copy, index: 5)
            ui4 (ref,  index: 6)
            guiService (copy, index: 7)
            editing (ref,  index: 8)
            name2 (ref,  index: 9)
            ui3 (ref,  index: 10)
        ]]
        if a375 == "open" then
            task.spawn(open)
        elseif a375 == "save" then
            v247(true)
        elseif a375 == "cancel" then
            v247(false)
        elseif a375 == "move" and type(key) == "string" and v59[key] then
            local v379 = {}
            local v380 = tonumber(a377) or v59[key].x
            v379.x = v380
            local v381 = tonumber(a378) or v59[key].y
            v379.y = v381
            v379.d = v59[key].d
            v379.h = v59[key].h
            v379.k = v59[key].k
            tryMove(key, v379)
        elseif a375 == "size" and type(key) == "string" then
            tryResize(key, (tonumber(a377) or 80))
        end

        local rects = {}

        for v383, v384 in v59 do
            local formattedText
            local formattedText2 = string.format("%d,%d,%d", v384.x, v384.y, v384.d)

            if v384.k then
                local stringFormat = string.format
                local h = v384.h or 0
                local k = v384.k
                local v390 = v384.home and "home" or "free"
                formattedText = stringFormat(",%d,%.2f,%s", h, k, v390)
            else
                formattedText = ""
            end

            rects[v383] = formattedText2 .. formattedText
        end

        local bar = if const ui = ui4 then {x = ui.AbsolutePosition.X, y = ui.AbsolutePosition.Y, w = ui.AbsoluteSize.X, h = ui.AbsoluteSize.Y} else nil
        local topbarInset = guiService.TopbarInset
        local v394 = {editing = editing, rects = rects, selected = name2, bar = bar, inset = {topbarInset.Min.X, topbarInset.Min.Y, topbarInset.Max.X, topbarInset.Max.Y}}
        v394.label = ui3 and ui3.Text
        return v394
    end
end

return v7