local replicatedStorage = game:GetService("ReplicatedStorage")
local soundService = game:GetService("SoundService")
local Signal = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Signal"))
local Keybinds = require(replicatedStorage.Shared:WaitForChild("Keybinds"))
local Crosshair = require(replicatedStorage.Shared:WaitForChild("Crosshair"))
local v6 = {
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
local v7 = {}

for _, setting in Crosshair.SETTINGS do
    v6.DEFAULTS[setting.key] = setting.default
    v6.RANGES[setting.key] = {setting.min, setting.max}
    v7[setting.key] = setting.attribute
end

local values = table.clone(v6.DEFAULTS)
local v11 = false
local v12 = nil

local function shared(childName: string)
    --[[
      name: shared
      line: 75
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

local v18 = {}

local function setGroup(childName: string, a21)
    --[[
      name: setGroup
      line: 87
      upvalues:
        soundService (copy, index: 1)
        v18 (copy, index: 2)
    ]]
    local child = soundService:FindFirstChild(childName)

    if child and child:IsA("SoundGroup") then
        if not v18[child] then
            v18[child] = child.Volume
        end

        child.Volume = v18[child] * a21
    end
end

local function apply(valueKey)
    --[[
      name: apply
      line: 97
      upvalues:
        values (copy, index: 1)
        replicatedStorage (copy, index: 2)
        v7 (copy, index: 3)
        soundService (copy, index: 4)
        v18 (copy, index: 5)
    ]]
    local result
    local value = values[valueKey]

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

                    local touchAttackLookOff = value < 0.5 or nil
                    localPlayer:SetAttribute("TouchAttackLookOff", touchAttackLookOff)

                    return
                end

                if valueKey == "swapButton" then
                    local localPlayer = game:GetService("Players").LocalPlayer
                    if not localPlayer then
                        return
                    end

                    local touchSwap
                    local flooredValue = math.floor(value + 0.5)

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
                    if v7[valueKey] then
                        if const localPlayer = game:GetService("Players").LocalPlayer then
                            localPlayer:SetAttribute(v7[valueKey], value)
                            return
                        end

                        return
                    end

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

                                if not v18[child] then
                                    v18[child] = child.Volume
                                end

                                child.Volume = v18[child] * value
                            end
                        else
                            pcall(result4.SetVolume, childName, value)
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
                    localPlayer:SetAttribute(attribute, (math.floor(value + 0.5)))

                    return
                end

                local attribute = valueKey ~= "crosshair" and "TrueAimOff" or "CrosshairOff"
                local value2 = value < 0.5 or nil
                localPlayer:SetAttribute(attribute, value2)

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

            local v50 = result3
            if v50 then
                if valueKey ~= "firstPerson" then
                    v50 = if valueKey == "aimAssist" then result3.SetAimAssist else result3.SetViewBobbing
                else
                    v50 = result3.SetFirstPerson
                end
            end

            if type(v50) ~= "function" then
                return
            end

            pcall(v50, 0.5 <= value)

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
            pcall(padLook.SetSensitivity, value)
            return
        end

        pcall(padLook.SetInvertY, 0.5 <= value)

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

    local v58 = result
    if v58 then
        if valueKey == "sensitivity" then
            v58 = result.SetSensitivity
        elseif valueKey == "fov" then
            v58 = result.SetFOV
        else
            v58 = if valueKey == "aimZoom" then result.SetAimZoom else result.SetAimSensitivity
        end
    end

    if type(v58) ~= "function" then
        return
    end

    pcall(v58, value)
end

function v6.Get(defaultKey)
    --[[
      name: Get
      line: 162
      upvalues:
        values (copy, index: 1)
        v6 (copy, index: 2)
    ]]
    return values[defaultKey] or v6.DEFAULTS[defaultKey] or 0
end

local v60 = {}
local queueSettings = nil

local function savedValue(valueKey)
    --[[
      name: savedValue
      line: 168
      upvalues:
        values (copy, index: 1)
    ]]
    return math.floor((values[valueKey] * 1000) + 0.5) / 1000
end

function v6.Set(rangeKey, a65, a66)
    --[[
      name: Set
      line: 174
      upvalues:
        v6 (copy, index: 1)
        values (copy, index: 2)
        apply (copy, index: 3)
        v12 (ref,  index: 4)
        v60 (copy, index: 5)
        queueSettings (ref,  index: 6)
    ]]
    if const range = v6.RANGES[rangeKey] then
        a65 = math.clamp(a65, range[1], range[2])
    end

    values[rangeKey] = a65
    apply(rangeKey)
    v6.Changed:Fire(rangeKey, a65)

    if a66 and v12 then
        v60[rangeKey] = (v60[rangeKey] or 0) + 1

        if a66 == "batch" then
            queueSettings("", {rangeKey})
            return
        end

        local v68 = v60[rangeKey]

        local function send()
            --[[
              name: send
              line: 189
              upvalues:
                v60 (copy, index: 1)
                rangeKey (copy, index: 2)
                v68 (copy, index: 3)
                v12 (ref,  index: 4)
                values (copy, index: 5)
            ]]
            if v60[rangeKey] == v68 and not v12.State.Mock then
                v12.Remotes.Invoke("ProfileAction", "SetSetting", rangeKey, math.floor((values[rangeKey] * 1000) + 0.5) / 1000)
            end
        end

        if a66 ~= "now" then
            task.delay(0.8, send)
        else
            task.spawn(send)
        end
    end
end

local v70 = {}
local v71 = false
local timestamp = -math.huge

local function flushKeybinds()
    --[[
      name: flushKeybinds
      line: 206
      upvalues:
        v71 (ref,  index: 1)
        v12 (ref,  index: 2)
        v70 (copy, index: 3)
        timestamp (ref,  index: 4)
        flushKeybinds (copy, index: 5)
        values (copy, index: 6)
        Keybinds (copy, index: 7)
    ]]
    v71 = false

    if not v12 or v12.State.Mock or next(v70) == nil then
        table.clear(v70)
        return
    end

    local v74 = 2.2 - (os.clock() - timestamp)

    if 0 < v74 then
        v71 = true
        task.delay(v74, flushKeybinds)

        return
    end

    local v75 = {}
    local v76 = {}

    for valueKey in v70 do
        v75[valueKey] = if values[valueKey] ~= nil then math.floor((values[valueKey] * 1000) + 0.5) / 1000 else Keybinds.SettingValueFor(valueKey)
        table.insert(v76, valueKey)

        if 24 <= #v76 then
            break
        end
    end

    for _, v79 in v76 do
        v70[v79] = nil
    end

    timestamp = os.clock()
    local v80, v81 = v12.Remotes.Invoke("ProfileAction", "SetSettings", v75)

    if next(v70) ~= nil and not v71 then
        v71 = true
        task.delay(2.3, flushKeybinds)
    end

    if not v80 or v81 ~= true then
        for _, v83 in v76 do
            v70[v83] = true
        end

        if not v71 then
            v71 = true
            task.delay(3, flushKeybinds)
        end
    end
end

local timestamp2 = -math.huge

queueSettings = function(a85, a86)
    --[[
      name: queueSettings
      line: 248
      upvalues:
        v70 (copy, index: 1)
        v71 (ref,  index: 2)
        flushKeybinds (copy, index: 3)
    ]]
    for _, v88 in a86 do
        v70[a85 .. v88] = true
    end

    if not v71 then
        v71 = true
        task.delay(0.6, flushKeybinds)
    end
end

local function queueKeys(a90, a91)
    --[[
      name: queueKeys
      line: 257
      upvalues:
        timestamp2 (ref, index: 1)
        queueSettings (ref, index: 2)
    ]]
    timestamp2 = os.clock()
    queueSettings(a90, a91)
end

function v6.SaveKeybinds(a92)
    --[[
      name: SaveKeybinds
      line: 261
      upvalues:
        Keybinds (copy, index: 1)
        timestamp2 (ref,  index: 2)
        queueSettings (ref,  index: 3)
    ]]
    local prefix = Keybinds.PREFIX
    timestamp2 = os.clock()
    queueSettings(prefix, a92)
end

function v6.SavePadBinds(a94)
    --[[
      name: SavePadBinds
      line: 265
      upvalues:
        Keybinds (copy, index: 1)
        timestamp2 (ref,  index: 2)
        queueSettings (ref,  index: 3)
    ]]
    local padPrefix = Keybinds.PAD_PREFIX
    timestamp2 = os.clock()
    queueSettings(padPrefix, a94)
end

function v6.PendingKeys()
    --[[
      name: PendingKeys
      line: 269
      upvalues:
        v70 (copy, index: 1)
    ]]
    local v96 = {}

    for v97 in v70 do
        table.insert(v96, v97)
    end

    table.sort(v96)

    return v96
end

function v6.Init(a98)
    --[[
      name: Init
      line: 278
      upvalues:
        v12 (ref,  index: 1)
        v11 (ref,  index: 2)
        Keybinds (copy, index: 3)
        v6 (copy, index: 4)
        values (copy, index: 5)
        apply (copy, index: 6)
        v70 (copy, index: 7)
        v71 (ref,  index: 8)
        timestamp2 (ref,  index: 9)
        replicatedStorage (copy, index: 10)
    ]]
    local result
    v12 = a98

    local function fromProfile(a101)
        --[[
          name: fromProfile
          line: 280
          upvalues:
            v11 (ref,  index: 1)
            Keybinds (copy, index: 2)
            v6 (copy, index: 3)
            values (copy, index: 4)
            apply (copy, index: 5)
        ]]
        if v11 or type(a101) ~= "table" or type(a101.settings) ~= "table" then
            return
        end

        v11 = true
        Keybinds.Load(a101.settings)

        for settingKey in v6.DEFAULTS do
            local setting = a101.settings[settingKey]

            if type(setting) == "number" then
                values[settingKey] = setting
            end
        end

        for valueKey in v6.DEFAULTS do
            apply(valueKey)
            v6.Changed:Fire(valueKey, values[valueKey])
        end
    end

    a98.State.ProfileChanged:Connect(fromProfile)

    if a98.State.HasProfile then
        fromProfile(a98.State.Profile)
    end

    a98.State.ProfileChanged:Connect(
        function(a105)
            --[[
              line: 303
              upvalues:
                v11 (ref,  index: 1)
                v70 (copy, index: 2)
                v71 (ref,  index: 3)
                timestamp2 (ref,  index: 4)
                Keybinds (copy, index: 5)
            ]]
            if v11
                and type(a105) == "table"
                and type(a105.settings) == "table"
                and next(v70) == nil
                and not v71
                and 6 < os.clock() - timestamp2
            then
                Keybinds.Load(a105.settings)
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
            function(a109)
                --[[
                  line: 313
                  upvalues:
                    v6 (copy, index: 1)
                ]]
                local v110 = 0.5 <= v6.Get("firstPerson")

                if v110 ~= a109 then
                    local set = v6.Set
                    local v112 = a109 and 1 or 0
                    set("firstPerson", v112, true)
                end
            end
        )
    end

    task.delay(
        3,
        function()
            --[[
              line: 320
              upvalues:
                v6 (copy, index: 1)
                apply (copy, index: 2)
            ]]
            for valueKey in v6.DEFAULTS do
                apply(valueKey)
            end
        end
    )
end

return v6