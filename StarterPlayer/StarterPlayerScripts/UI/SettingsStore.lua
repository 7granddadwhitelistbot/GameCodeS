local replicatedStorage = game:GetService("ReplicatedStorage")
local soundService = game:GetService("SoundService")
local Signal = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Signal"))
local Keybinds = require(replicatedStorage.Shared:WaitForChild("Keybinds"))
local v5 = {
    Changed = Signal.new(),
    DEFAULTS = {sensitivity = 1, padSensitivity = 1, padInvertY = 0, fov = 70, aimZoom = 1, aimSensitivity = 1, music = 0.6, sfx = 1, firstPerson = 0, viewBobbing = 1, friendsOnlyInvites = 0, aimAssist = 1, attackAim = 1, swapButton = 0, crosshair = 1, trueAim = 1, crosshairColor = 0, outlineColor = 0, mmNoBots = 0, mmAutoRegion = 1, mmRegions = 0, mmPremium = 0, mmRanked = 1, modeSel = 0, shopSeen = 0},
    MEMORY = {modeSel = true, shopSeen = true},
    RANGES = {
        sensitivity = {0.05, 3},
        padSensitivity = {0.2, 3},
        padInvertY = {0, 1},
        fov = {60, 100},
        aimZoom = {0, 1},
        aimSensitivity = {0.2, 3},
        music = {0, 1},
        sfx = {0, 1},
        firstPerson = {0, 1},
        viewBobbing = {0, 1},
        friendsOnlyInvites = {0, 1},
        aimAssist = {0, 1},
        attackAim = {0, 1},
        swapButton = {0, 2},
        crosshair = {0, 1},
        trueAim = {0, 1},
        crosshairColor = {0, 5},
        outlineColor = {0, 7},
        mmNoBots = {0, 1},
        mmAutoRegion = {0, 1},
        mmRegions = {0, 63},
        mmPremium = {0, 1},
        mmRanked = {0, 1},
        modeSel = {0, 63},
        shopSeen = {0, 1}
    }
}
local values = table.clone(v5.DEFAULTS)
local v7 = false
local v8 = nil

local function shared(childName: string)
    --[[
      name: shared
      line: 62
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local child = replicatedStorage.Shared:FindFirstChild(childName)

    if child and child:IsA("ModuleScript") then
        local success, result = pcall(require, child)

        if success and type(result) == "table" then
            return result
        end
    end

    return nil
end

local v14 = {}

local function setGroup(childName: string, a17)
    --[[
      name: setGroup
      line: 74
      upvalues:
        soundService (copy, index: 1)
        v14 (copy, index: 2)
    ]]
    local child = soundService:FindFirstChild(childName)

    if child and child:IsA("SoundGroup") then
        if not v14[child] then
            v14[child] = child.Volume
        end

        child.Volume = v14[child] * a17
    end
end

local function apply(valueKey)
    --[[
      name: apply
      line: 84
      upvalues:
        values (copy, index: 1)
        replicatedStorage (copy, index: 2)
        soundService (copy, index: 3)
        v14 (copy, index: 4)
    ]]
    local result
    local value2 = values[valueKey]

    if valueKey ~= "sensitivity" and valueKey ~= "fov" and valueKey ~= "aimZoom" and valueKey ~= "aimSensitivity" then
        local result2

        if valueKey ~= "padSensitivity" and valueKey ~= "padInvertY" then
            local result3

            if valueKey ~= "firstPerson" and valueKey ~= "viewBobbing" and valueKey ~= "aimAssist" then
                if valueKey == "attackAim" then
                    local localPlayer = game:GetService("Players").LocalPlayer
                    if not localPlayer then
                        return
                    end

                    local touchAttackLookOff = value2 < 0.5 or nil
                    localPlayer:SetAttribute("TouchAttackLookOff", touchAttackLookOff)

                    return
                end

                if valueKey == "swapButton" then
                    local localPlayer = game:GetService("Players").LocalPlayer
                    if not localPlayer then
                        return
                    end

                    local touchSwap
                    local flooredValue = math.floor(value2 + 0.5)

                    if not (0 < flooredValue) then
                        touchSwap = nil
                    else
                        touchSwap = flooredValue
                    end

                    localPlayer:SetAttribute("TouchSwap", touchSwap)

                    return
                end

                if valueKey ~= "crosshair"
                    and valueKey ~= "trueAim"
                    and valueKey ~= "crosshairColor"
                    and valueKey ~= "outlineColor"
                then
                    if valueKey ~= "music" and valueKey ~= "sfx" then
                        return
                    end

                    local result4

                    if const sfx = replicatedStorage.Shared:FindFirstChild("Sfx") then
                        if sfx:IsA("ModuleScript") then
                            local success, result5 = pcall(require, sfx)

                            if not success or type(result5) ~= "table" then
                                result4 = nil
                            else
                                result4 = result5
                            end
                        else
                            result4 = nil
                        end
                    else
                        result4 = nil
                    end

                    local childNames = valueKey ~= "music" and {"SFX", "UI", "Ambient"} or {"Music"}

                    for _, childName in childNames do
                        if not result4 or type(result4.SetVolume) ~= "function" then
                            if const child = soundService:FindFirstChild(childName) then
                                if not child:IsA("SoundGroup") then
                                    continue
                                end

                                if not v14[child] then
                                    v14[child] = child.Volume
                                end

                                child.Volume = v14[child] * value2
                            end
                        else
                            pcall(result4.SetVolume, childName, value2)
                        end
                    end

                    return
                end

                local localPlayer = game:GetService("Players").LocalPlayer
                if not localPlayer then
                    return
                end

                if valueKey ~= "crosshair" and valueKey ~= "trueAim" then
                    local attribute = valueKey ~= "crosshairColor" and "OutlineColor" or "CrosshairColor"
                    localPlayer:SetAttribute(attribute, (math.floor(value2 + 0.5)))

                    return
                end

                local attribute = valueKey ~= "crosshair" and "TrueAimOff" or "CrosshairOff"
                local value = value2 < 0.5 or nil
                localPlayer:SetAttribute(attribute, value)

                return
            elseif const camera = replicatedStorage.Shared:FindFirstChild("Camera") then
                if camera:IsA("ModuleScript") then
                    local success, result6 = pcall(require, camera)

                    if not success or type(result6) ~= "table" then
                        result3 = nil
                    else
                        result3 = result6
                    end
                else
                    result3 = nil
                end
            else
                result3 = nil
            end

            local v45 = result3
            if v45 then
                if valueKey ~= "firstPerson" then
                    v45 = if valueKey == "aimAssist" then result3.SetAimAssist else result3.SetViewBobbing
                else
                    v45 = result3.SetFirstPerson
                end
            end

            if type(v45) ~= "function" then
                return
            end

            pcall(v45, 0.5 <= value2)

            return
        elseif const camera = replicatedStorage.Shared:FindFirstChild("Camera") then
            if camera:IsA("ModuleScript") then
                local success, result7 = pcall(require, camera)

                if not success or type(result7) ~= "table" then
                    result2 = nil
                else
                    result2 = result7
                end
            else
                result2 = nil
            end
        else
            result2 = nil
        end

        local padLook = result2 and result2.PadLook

        if type(padLook) ~= "table" then
            return
        end

        if valueKey == "padSensitivity" then
            pcall(padLook.SetSensitivity, value2)
            return
        end

        pcall(padLook.SetInvertY, 0.5 <= value2)

        return
    end

    local camera = replicatedStorage.Shared:FindFirstChild("Camera")

    if not camera or not camera:IsA("ModuleScript") then
        result = nil
    else
        local success, result8 = pcall(require, camera)

        if not success or type(result8) ~= "table" then
            result = nil
        else
            result = result8
        end
    end

    local v53 = result
    if v53 then
        if valueKey == "sensitivity" then
            v53 = result.SetSensitivity
        elseif valueKey == "fov" then
            v53 = result.SetFOV
        else
            v53 = if valueKey == "aimZoom" then result.SetAimZoom else result.SetAimSensitivity
        end
    end

    if type(v53) ~= "function" then
        return
    end

    pcall(v53, value2)
end

function v5.Get(defaultKey)
    --[[
      name: Get
      line: 144
      upvalues:
        values (copy, index: 1)
        v5 (copy, index: 2)
    ]]
    return values[defaultKey] or v5.DEFAULTS[defaultKey] or 0
end

local v55 = {}

function v5.Set(rangeKey, a57, a58)
    --[[
      name: Set
      line: 151
      upvalues:
        v5 (copy, index: 1)
        values (copy, index: 2)
        apply (copy, index: 3)
        v8 (ref,  index: 4)
        v55 (copy, index: 5)
    ]]
    if const range = v5.RANGES[rangeKey] then
        a57 = math.clamp(a57, range[1], range[2])
    end

    values[rangeKey] = a57
    apply(rangeKey)
    v5.Changed:Fire(rangeKey, a57)

    if a58 and v8 then
        v55[rangeKey] = (v55[rangeKey] or 0) + 1
        local v60 = v55[rangeKey]

        local function send()
            --[[
              name: send
              line: 162
              upvalues:
                v55 (copy, index: 1)
                rangeKey (copy, index: 2)
                v60 (copy, index: 3)
                v8 (ref,  index: 4)
                values (copy, index: 5)
            ]]
            if v55[rangeKey] == v60 and not v8.State.Mock then
                v8.Remotes.Invoke("ProfileAction", "SetSetting", rangeKey, math.floor((values[rangeKey] * 1000) + 0.5) / 1000)
            end
        end

        if a58 ~= "now" then
            task.delay(0.8, send)
        else
            task.spawn(send)
        end
    end
end

local v62 = {}
local v63 = false
local timestamp = -math.huge

local function flushKeybinds()
    --[[
      name: flushKeybinds
      line: 179
      upvalues:
        v63 (ref,  index: 1)
        v8 (ref,  index: 2)
        v62 (copy, index: 3)
        timestamp (ref,  index: 4)
        flushKeybinds (copy, index: 5)
        Keybinds (copy, index: 6)
    ]]
    v63 = false

    if not v8 or v8.State.Mock or next(v62) == nil then
        table.clear(v62)
        return
    end

    local v66 = 2.2 - (os.clock() - timestamp)

    if 0 < v66 then
        v63 = true
        task.delay(v66, flushKeybinds)

        return
    end

    local v67 = {}
    local v68 = {}

    for v69 in v62 do
        v67[v69] = Keybinds.SettingValueFor(v69)
        table.insert(v68, v69)

        if 24 <= #v68 then
            break
        end
    end

    for _, v71 in v68 do
        v62[v71] = nil
    end

    timestamp = os.clock()
    local v72, v73 = v8.Remotes.Invoke("ProfileAction", "SetSettings", v67)

    if next(v62) ~= nil and not v63 then
        v63 = true
        task.delay(2.3, flushKeybinds)
    end

    if not v72 or v73 ~= true then
        for _, v75 in v68 do
            v62[v75] = true
        end

        if not v63 then
            v63 = true
            task.delay(3, flushKeybinds)
        end
    end
end

local timestamp2 = -math.huge

local function queueKeys(a78, a79)
    --[[
      name: queueKeys
      line: 221
      upvalues:
        timestamp2 (ref,  index: 1)
        v62 (copy, index: 2)
        v63 (ref,  index: 3)
        flushKeybinds (copy, index: 4)
    ]]
    timestamp2 = os.clock()

    for _, v81 in a79 do
        v62[a78 .. v81] = true
    end

    if not v63 then
        v63 = true
        task.delay(0.6, flushKeybinds)
    end
end

function v5.SaveKeybinds(a82)
    --[[
      name: SaveKeybinds
      line: 231
      upvalues:
        Keybinds (copy, index: 1)
        timestamp2 (ref,  index: 2)
        v62 (copy, index: 3)
        v63 (ref,  index: 4)
        flushKeybinds (copy, index: 5)
    ]]
    local prefix = Keybinds.PREFIX
    timestamp2 = os.clock()

    for _, v85 in a82 do
        v62[prefix .. v85] = true
    end

    if not v63 then
        v63 = true
        task.delay(0.6, flushKeybinds)
    end
end

function v5.SavePadBinds(a86)
    --[[
      name: SavePadBinds
      line: 235
      upvalues:
        Keybinds (copy, index: 1)
        timestamp2 (ref,  index: 2)
        v62 (copy, index: 3)
        v63 (ref,  index: 4)
        flushKeybinds (copy, index: 5)
    ]]
    local padPrefix = Keybinds.PAD_PREFIX
    timestamp2 = os.clock()

    for _, v89 in a86 do
        v62[padPrefix .. v89] = true
    end

    if not v63 then
        v63 = true
        task.delay(0.6, flushKeybinds)
    end
end

function v5.PendingKeys()
    --[[
      name: PendingKeys
      line: 239
      upvalues:
        v62 (copy, index: 1)
    ]]
    local v90 = {}

    for v91 in v62 do
        table.insert(v90, v91)
    end

    table.sort(v90)

    return v90
end

function v5.Init(a92)
    --[[
      name: Init
      line: 248
      upvalues:
        v8 (ref,  index: 1)
        v7 (ref,  index: 2)
        Keybinds (copy, index: 3)
        v5 (copy, index: 4)
        values (copy, index: 5)
        apply (copy, index: 6)
        v62 (copy, index: 7)
        v63 (ref,  index: 8)
        timestamp2 (ref,  index: 9)
        replicatedStorage (copy, index: 10)
    ]]
    local result
    v8 = a92

    local function fromProfile(a95)
        --[[
          name: fromProfile
          line: 250
          upvalues:
            v7 (ref,  index: 1)
            Keybinds (copy, index: 2)
            v5 (copy, index: 3)
            values (copy, index: 4)
            apply (copy, index: 5)
        ]]
        if v7 or type(a95) ~= "table" or type(a95.settings) ~= "table" then
            return
        end

        v7 = true
        Keybinds.Load(a95.settings)

        for settingKey in v5.DEFAULTS do
            local setting = a95.settings[settingKey]

            if type(setting) == "number" then
                values[settingKey] = setting
            end
        end

        for valueKey in v5.DEFAULTS do
            apply(valueKey)
            v5.Changed:Fire(valueKey, values[valueKey])
        end
    end

    a92.State.ProfileChanged:Connect(fromProfile)

    if a92.State.HasProfile then
        fromProfile(a92.State.Profile)
    end

    a92.State.ProfileChanged:Connect(
        function(a99)
            --[[
              line: 273
              upvalues:
                v7 (ref,  index: 1)
                v62 (copy, index: 2)
                v63 (ref,  index: 3)
                timestamp2 (ref,  index: 4)
                Keybinds (copy, index: 5)
            ]]
            if v7
                and type(a99) == "table"
                and type(a99.settings) == "table"
                and next(v62) == nil
                and not v63
                and 6 < os.clock() - timestamp2
            then
                Keybinds.Load(a99.settings)
            end
        end
    )

    local camera = replicatedStorage.Shared:FindFirstChild("Camera")

    if not camera or not camera:IsA("ModuleScript") then
        result = nil
    else
        local success, result2 = pcall(require, camera)

        if not success or type(result2) ~= "table" then
            result = nil
        else
            result = result2
        end
    end

    if result and typeof(result.FirstPersonChanged) == "RBXScriptSignal" then
        result.FirstPersonChanged:Connect(
            function(a103)
                --[[
                  line: 283
                  upvalues:
                    v5 (copy, index: 1)
                ]]
                local v104 = 0.5 <= v5.Get("firstPerson")

                if v104 ~= a103 then
                    local set = v5.Set
                    local v106 = a103 and 1 or 0
                    set("firstPerson", v106, true)
                end
            end
        )
    end

    task.delay(
        3,
        function()
            --[[
              line: 290
              upvalues:
                v5 (copy, index: 1)
                apply (copy, index: 2)
            ]]
            for valueKey in v5.DEFAULTS do
                apply(valueKey)
            end
        end
    )
end

return v5