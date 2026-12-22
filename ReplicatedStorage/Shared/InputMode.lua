local guiService = game:GetService("GuiService")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local Signal = require(script.Parent:WaitForChild("Signal"))
local v5 = {Changed = Signal.new(), DeviceChanged = Signal.new()}
local v6 = nil
local v7 = nil
local v8 = nil
local kind = "keyboard"

function v5.TouchDevice()
    --[[
      name: TouchDevice
      line: 45
      upvalues:
        v7 (ref,  index: 1)
        userInputService (copy, index: 2)
    ]]
    if v7 ~= nil then
        return v7
    end

    return userInputService.TouchEnabled
        and not (userInputService.KeyboardEnabled and userInputService.MouseEnabled)
end

local function preferred()
    --[[
      name: preferred
      line: 52
      upvalues:
        userInputService (copy, index: 1)
    ]]
    local success, preferredInput = pcall(
        function()
            --[[
              line: 53
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput
        end
    )

    if not success or typeof(preferredInput) ~= "EnumItem" then
        return nil
    end

    local name = preferredInput.Name

    if name == "Touch" then
        return "touch"
    end

    if name == "Gamepad" then
        return "gamepad"
    end

    if name == "KeyboardAndMouse" then
        return "keyboard"
    end

    return nil
end

local function padConnected()
    --[[
      name: padConnected
      line: 70
      upvalues:
        userInputService (copy, index: 1)
    ]]
    local success, connectedGamepads = pcall(
        function()
            --[[
              line: 71
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService:GetConnectedGamepads()
        end
    )
    return success and type(connectedGamepads) == "table" and 0 < #connectedGamepads
end

local function isPadType(a18)
    --[[
      name: isPadType
      line: 77
    ]]
    return string.find(a18.Name, "Gamepad", 1, true) ~= nil
end

local function tenFoot()
    --[[
      name: tenFoot
      line: 81
      upvalues:
        guiService (copy, index: 1)
    ]]
    local success, isTenFootInterface = pcall(
        function()
            --[[
              line: 82
              upvalues:
                guiService (copy, index: 1)
            ]]
            return guiService:IsTenFootInterface()
        end
    )
    return success and (isTenFootInterface == true)
end

local function decide()
    --[[
      name: decide
      line: 88
      upvalues:
        v6 (ref,  index: 1)
        userInputService (copy, index: 2)
        v5 (copy, index: 3)
        v8 (ref,  index: 4)
        guiService (copy, index: 5)
    ]]
    local v23

    if v6 ~= nil then
        return v6
    end

    local success, preferredInput = pcall(
        function()
            --[[
              line: 53
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput
        end
    )

    if success and typeof(preferredInput) == "EnumItem" then
        local name = preferredInput.Name
        v23 = name == "Touch" and "touch"
            or name == "Gamepad" and "gamepad"
            or name == "KeyboardAndMouse" and "keyboard"
            or nil
    else
        v23 = nil
    end

    if v5.TouchDevice() then
        if v8 ~= "gamepad" and (v8 ~= nil or v23 ~= "gamepad") then
            return "touch"
        end

        local success2, connectedGamepads = pcall(
            function()
                --[[
                  line: 71
                  upvalues:
                    userInputService (copy, index: 1)
                ]]
                return userInputService:GetConnectedGamepads()
            end
        )
        local v29 = success2 and type(connectedGamepads) == "table" and 0 < #connectedGamepads
        if v29 then
            return "gamepad"
        end

        return "touch"
    end

    if userInputService.TouchEnabled and (v23 == "touch" or v23 == nil and v8 == "touch") then
        return "touch"
    end

    if v23 == "gamepad" or v8 == "gamepad" then
        return "gamepad"
    end

    local v30, isTenFootInterface = pcall(
        function()
            --[[
              line: 82
              upvalues:
                guiService (copy, index: 1)
            ]]
            return guiService:IsTenFootInterface()
        end
    )
    v30 = v30 and isTenFootInterface == true

    if v30 and not userInputService.KeyboardEnabled then
        return "gamepad"
    end

    return "keyboard"
end

local function reconsider()
    --[[
      name: reconsider
      line: 113
      upvalues:
        decide (copy, index: 1)
        kind (ref,  index: 2)
        v5 (copy, index: 3)
    ]]
    local v33 = decide()

    if v33 ~= kind then
        kind = v33
        v5.Changed:Fire(v33)
    end
end

local function setLast(last)
    --[[
      name: setLast
      line: 121
      upvalues:
        v8 (ref,  index: 1)
        decide (copy, index: 2)
        kind (ref,  index: 3)
        v5 (copy, index: 4)
    ]]
    if v8 ~= last then
        v8 = last
        local v36 = decide()

        if v36 ~= kind then
            kind = v36
            v5.Changed:Fire(v36)
        end
    end
end

function v5.Get()
    --[[
      name: Get
      line: 128
      upvalues:
        kind (ref, index: 1)
    ]]
    return kind
end

function v5.IsTouch()
    --[[
      name: IsTouch
      line: 132
      upvalues:
        kind (ref, index: 1)
    ]]
    return kind == "touch"
end

function v5.IsGamepad()
    --[[
      name: IsGamepad
      line: 136
      upvalues:
        kind (ref, index: 1)
    ]]
    return kind == "gamepad"
end

function v5.SetDebug(debug)
    --[[
      name: SetDebug
      line: 141
      upvalues:
        runService (copy, index: 1)
        v6 (ref,  index: 2)
        decide (copy, index: 3)
        kind (ref,  index: 4)
        v5 (copy, index: 5)
    ]]
    if not runService:IsStudio() then
        return
    end

    v6 = debug
    local v38 = decide()

    if v38 ~= kind then
        kind = v38
        v5.Changed:Fire(v38)
    end
end

function v5.SetDebugTouchDevice(debugTouchDevice)
    --[[
      name: SetDebugTouchDevice
      line: 151
      upvalues:
        runService (copy, index: 1)
        v7 (ref,  index: 2)
        decide (copy, index: 3)
        kind (ref,  index: 4)
        v5 (copy, index: 5)
    ]]
    if not runService:IsStudio() then
        return
    end

    v7 = debugTouchDevice
    local v40 = decide()

    if v40 ~= kind then
        kind = v40
        v5.Changed:Fire(v40)
    end

    v5.DeviceChanged:Fire()
end

function v5.Debug()
    --[[
      name: Debug
      line: 160
      upvalues:
        kind (ref,  index: 1)
        v6 (ref,  index: 2)
        v8 (ref,  index: 3)
        userInputService (copy, index: 4)
        v5 (copy, index: 5)
    ]]
    local v41
    local v42 = {kind = kind, forced = v6 or false, last = v8 or false}
    local success, preferredInput = pcall(
        function()
            --[[
              line: 53
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput
        end
    )

    if success and typeof(preferredInput) == "EnumItem" then
        local name = preferredInput.Name
        v41 = name == "Touch" and "touch"
            or name == "Gamepad" and "gamepad"
            or name == "KeyboardAndMouse" and "keyboard"
            or nil
    else
        v41 = nil
    end

    v42.preferred = v41 or false
    v42.touchDevice = v5.TouchDevice()
    local success2, connectedGamepads = pcall(
        function()
            --[[
              line: 71
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService:GetConnectedGamepads()
        end
    )
    v42.padConnected = success2 and type(connectedGamepads) == "table" and 0 < #connectedGamepads

    return v42
end

if runService:IsClient() then
    local success, lastInputType = pcall(
        function()
            --[[
              line: 172
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService:GetLastInputType()
        end
    )

    if success and typeof(lastInputType) == "EnumItem" then
        if lastInputType ~= Enum.UserInputType.Touch then
            if isPadType(lastInputType) and not v5.TouchDevice() then
                v8 = "gamepad"
            end
        else
            v8 = "touch"
        end
    end

    kind = decide()

    userInputService.LastInputTypeChanged:Connect(
        function(lastInputType: Enum.UserInputType)
            --[[
              line: 184
              upvalues:
                v8 (ref,  index: 1)
                decide (copy, index: 2)
                kind (ref,  index: 3)
                v5 (copy, index: 4)
                isPadType (copy, index: 5)
            ]]
            if lastInputType ~= Enum.UserInputType.Touch then
                if lastInputType == Enum.UserInputType.Keyboard
                    or lastInputType == Enum.UserInputType.MouseButton1
                    or lastInputType == Enum.UserInputType.MouseButton2
                    or lastInputType == Enum.UserInputType.MouseWheel
                then
                    if v8 ~= "keyboard" then
                        v8 = "keyboard"
                        local v51 = decide()

                        if v51 ~= kind then
                            kind = v51
                            v5.Changed:Fire(v51)
                        end
                    end
                else
                    local isPadType2 = isPadType(lastInputType)

                    if isPadType2 and not v5.TouchDevice() and v8 ~= "gamepad" then
                        v8 = "gamepad"
                        local v53 = decide()

                        if v53 ~= kind then
                            kind = v53
                            v5.Changed:Fire(v53)
                        end
                    end
                end
            elseif v8 ~= "touch" then
                v8 = "touch"
                local v54 = decide()

                if v54 ~= kind then
                    kind = v54
                    v5.Changed:Fire(v54)
                end
            end
        end
    )

    userInputService.InputBegan:Connect(
        function(input: InputObject)
            --[[
              line: 196
              upvalues:
                v8 (ref,  index: 1)
                decide (copy, index: 2)
                kind (ref,  index: 3)
                v5 (copy, index: 4)
                isPadType (copy, index: 5)
            ]]
            local userInputType = input.UserInputType

            if userInputType ~= Enum.UserInputType.Touch then
                if isPadType(userInputType)
                    and (string.sub(input.KeyCode.Name, 1, 10) ~= "Thumbstick"
                        or 0.5 < input.Position.Magnitude)
                    and v8 ~= "gamepad"
                then
                    v8 = "gamepad"
                    local v57 = decide()

                    if v57 ~= kind then
                        kind = v57
                        v5.Changed:Fire(v57)
                    end
                end
            elseif v8 ~= "touch" then
                v8 = "touch"
                local v58 = decide()

                if v58 ~= kind then
                    kind = v58
                    v5.Changed:Fire(v58)
                end
            end
        end
    )

    userInputService.InputChanged:Connect(
        function(input: InputObject)
            --[[
              line: 207
              upvalues:
                v8 (ref,  index: 1)
                decide (copy, index: 2)
                kind (ref,  index: 3)
                v5 (copy, index: 4)
                isPadType (copy, index: 5)
            ]]
            if v8 == "gamepad" or not isPadType(input.UserInputType) then
                return
            end

            local keyCode = input.KeyCode

            if keyCode == Enum.KeyCode.Thumbstick1 or keyCode == Enum.KeyCode.Thumbstick2 then
                if 0.5 < Vector2.new(input.Position.X, input.Position.Y).Magnitude and v8 ~= "gamepad" then
                    v8 = "gamepad"
                    local v61 = decide()

                    if v61 ~= kind then
                        kind = v61
                        v5.Changed:Fire(v61)
                    end
                end
            elseif (keyCode == Enum.KeyCode.ButtonL2 or keyCode == Enum.KeyCode.ButtonR2)
                and 0.5 < input.Position.Z
                and v8 ~= "gamepad"
            then
                v8 = "gamepad"
                local v62 = decide()

                if v62 ~= kind then
                    kind = v62
                    v5.Changed:Fire(v62)
                end
            end
        end
    )

    pcall(
        function()
            --[[
              line: 222
              upvalues:
                userInputService (copy, index: 1)
                v5 (copy, index: 2)
                v8 (ref,  index: 3)
                decide (copy, index: 4)
                kind (ref,  index: 5)
            ]]
            userInputService:GetPropertyChangedSignal("PreferredInput"):Connect(
                function()
                    --[[
                      line: 223
                      upvalues:
                        v5 (copy, index: 1)
                        userInputService (copy, index: 2)
                        v8 (ref,  index: 3)
                        decide (copy, index: 4)
                        kind (ref,  index: 5)
                    ]]
                    if v5.TouchDevice() then
                        local v63
                        local success, preferredInput = pcall(
                            function()
                                --[[
                                  line: 53
                                  upvalues:
                                    userInputService (copy, index: 1)
                                ]]
                                return userInputService.PreferredInput
                            end
                        )

                        if success then
                            if typeof(preferredInput) == "EnumItem" then
                                local name = preferredInput.Name
                                v63 = name == "Touch" and "touch"
                                    or name == "Gamepad" and "gamepad"
                                    or name == "KeyboardAndMouse" and "keyboard"
                                    or nil
                            else
                                v63 = nil
                            end
                        else
                            v63 = nil
                        end

                        if v63 == "gamepad" then
                            local success2, connectedGamepads = pcall(
                                function()
                                    --[[
                                      line: 71
                                      upvalues:
                                        userInputService (copy, index: 1)
                                    ]]
                                    return userInputService:GetConnectedGamepads()
                                end
                            )
                            local v69 = success2 and type(connectedGamepads) == "table" and 0 < #connectedGamepads
                            if v69 then
                                if v8 ~= "gamepad" then
                                    v8 = "gamepad"
                                    local v70 = decide()

                                    if v70 ~= kind then
                                        kind = v70
                                        v5.Changed:Fire(v70)
                                    end
                                end

                                return
                            end
                        end

                        if v63 == "touch" then
                            if v8 ~= "touch" then
                                v8 = "touch"
                                local v71 = decide()

                                if v71 ~= kind then
                                    kind = v71
                                    v5.Changed:Fire(v71)
                                end
                            end

                            return
                        end
                    end

                    local v72 = decide()

                    if v72 ~= kind then
                        kind = v72
                        v5.Changed:Fire(v72)
                    end
                end
            )
        end
    )
    userInputService.GamepadConnected:Connect(reconsider)
    userInputService.GamepadDisconnected:Connect(reconsider)

    for _, property in {"TouchEnabled", "KeyboardEnabled", "MouseEnabled"} do
        userInputService:GetPropertyChangedSignal(property):Connect(
            function()
                --[[
                  line: 241
                  upvalues:
                    decide (copy, index: 1)
                    kind (ref,  index: 2)
                    v5 (copy, index: 3)
                ]]
                local v75 = decide()

                if v75 ~= kind then
                    kind = v75
                    v5.Changed:Fire(v75)
                end

                v5.DeviceChanged:Fire()
            end
        )
    end
end

return v5