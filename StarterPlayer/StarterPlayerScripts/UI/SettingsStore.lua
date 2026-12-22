local replicatedStorage = game:GetService("ReplicatedStorage")
local soundService = game:GetService("SoundService")
local Signal = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Signal"))
local Keybinds = require(replicatedStorage.Shared:WaitForChild("Keybinds"))
local v5 = {
    Changed = Signal.new(),
    DEFAULTS = {sensitivity = 1, padSensitivity = 1, padInvertY = 0, fov = 70, aimZoom = 1, aimSensitivity = 1, music = 0.6, sfx = 1, firstPerson = 0, viewBobbing = 1, friendsOnlyInvites = 0, aimAssist = 1, attackAim = 1, crosshair = 1, trueAim = 1, crosshairColor = 0, outlineColor = 0, mmNoBots = 0, mmAutoRegion = 1, mmRegions = 0, mmPremium = 0, mmRanked = 1, modeSel = 0, shopSeen = 0},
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
      line: 60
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
      line: 72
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
      line: 82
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

            local v42 = result3
            if v42 then
                if valueKey ~= "firstPerson" then
                    v42 = if valueKey == "aimAssist" then result3.SetAimAssist else result3.SetViewBobbing
                else
                    v42 = result3.SetFirstPerson
                end
            end

            if type(v42) ~= "function" then
                return
            end

            pcall(v42, 0.5 <= value2)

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

    local v50 = result
    if v50 then
        if valueKey == "sensitivity" then
            v50 = result.SetSensitivity
        elseif valueKey == "fov" then
            v50 = result.SetFOV
        else
            v50 = if valueKey == "aimZoom" then result.SetAimZoom else result.SetAimSensitivity
        end
    end

    if type(v50) ~= "function" then
        return
    end

    pcall(v50, value2)
end

function v5.Get(defaultKey)
    --[[
      name: Get
      line: 136
      upvalues:
        values (copy, index: 1)
        v5 (copy, index: 2)
    ]]
    return values[defaultKey] or v5.DEFAULTS[defaultKey] or 0
end

local v52 = {}

function v5.Set(rangeKey, a54, a55)
    --[[
      name: Set
      line: 143
      upvalues:
        v5 (copy, index: 1)
        values (copy, index: 2)
        apply (copy, index: 3)
        v8 (ref,  index: 4)
        v52 (copy, index: 5)
    ]]
    if const range = v5.RANGES[rangeKey] then
        a54 = math.clamp(a54, range[1], range[2])
    end

    values[rangeKey] = a54
    apply(rangeKey)
    v5.Changed:Fire(rangeKey, a54)

    if a55 and v8 then
        v52[rangeKey] = (v52[rangeKey] or 0) + 1
        local v57 = v52[rangeKey]

        local function send()
            --[[
              name: send
              line: 154
              upvalues:
                v52 (copy, index: 1)
                rangeKey (copy, index: 2)
                v57 (copy, index: 3)
                v8 (ref,  index: 4)
                values (copy, index: 5)
            ]]
            if v52[rangeKey] == v57 and not v8.State.Mock then
                v8.Remotes.Invoke("ProfileAction", "SetSetting", rangeKey, math.floor((values[rangeKey] * 1000) + 0.5) / 1000)
            end
        end

        if a55 ~= "now" then
            task.delay(0.8, send)
        else
            task.spawn(send)
        end
    end
end

local v59 = {}
local v60 = false
local timestamp = -math.huge

local function flushKeybinds()
    --[[
      name: flushKeybinds
      line: 171
      upvalues:
        v60 (ref,  index: 1)
        v8 (ref,  index: 2)
        v59 (copy, index: 3)
        timestamp (ref,  index: 4)
        flushKeybinds (copy, index: 5)
        Keybinds (copy, index: 6)
    ]]
    v60 = false

    if not v8 or v8.State.Mock or next(v59) == nil then
        table.clear(v59)
        return
    end

    local v63 = 2.2 - (os.clock() - timestamp)

    if 0 < v63 then
        v60 = true
        task.delay(v63, flushKeybinds)

        return
    end

    local v64 = {}
    local v65 = {}

    for v66 in v59 do
        v64[v66] = Keybinds.SettingValueFor(v66)
        table.insert(v65, v66)

        if 24 <= #v65 then
            break
        end
    end

    for _, v68 in v65 do
        v59[v68] = nil
    end

    timestamp = os.clock()
    local v69, v70 = v8.Remotes.Invoke("ProfileAction", "SetSettings", v64)

    if next(v59) ~= nil and not v60 then
        v60 = true
        task.delay(2.3, flushKeybinds)
    end

    if not v69 or v70 ~= true then
        for _, v72 in v65 do
            v59[v72] = true
        end

        if not v60 then
            v60 = true
            task.delay(3, flushKeybinds)
        end
    end
end

local timestamp2 = -math.huge

local function queueKeys(a75, a76)
    --[[
      name: queueKeys
      line: 213
      upvalues:
        timestamp2 (ref,  index: 1)
        v59 (copy, index: 2)
        v60 (ref,  index: 3)
        flushKeybinds (copy, index: 4)
    ]]
    timestamp2 = os.clock()

    for _, v78 in a76 do
        v59[a75 .. v78] = true
    end

    if not v60 then
        v60 = true
        task.delay(0.6, flushKeybinds)
    end
end

function v5.SaveKeybinds(a79)
    --[[
      name: SaveKeybinds
      line: 223
      upvalues:
        Keybinds (copy, index: 1)
        timestamp2 (ref,  index: 2)
        v59 (copy, index: 3)
        v60 (ref,  index: 4)
        flushKeybinds (copy, index: 5)
    ]]
    local prefix = Keybinds.PREFIX
    timestamp2 = os.clock()

    for _, v82 in a79 do
        v59[prefix .. v82] = true
    end

    if not v60 then
        v60 = true
        task.delay(0.6, flushKeybinds)
    end
end

function v5.SavePadBinds(a83)
    --[[
      name: SavePadBinds
      line: 227
      upvalues:
        Keybinds (copy, index: 1)
        timestamp2 (ref,  index: 2)
        v59 (copy, index: 3)
        v60 (ref,  index: 4)
        flushKeybinds (copy, index: 5)
    ]]
    local padPrefix = Keybinds.PAD_PREFIX
    timestamp2 = os.clock()

    for _, v86 in a83 do
        v59[padPrefix .. v86] = true
    end

    if not v60 then
        v60 = true
        task.delay(0.6, flushKeybinds)
    end
end

function v5.PendingKeys()
    --[[
      name: PendingKeys
      line: 231
      upvalues:
        v59 (copy, index: 1)
    ]]
    local v87 = {}

    for v88 in v59 do
        table.insert(v87, v88)
    end

    table.sort(v87)

    return v87
end

function v5.Init(a89)
    --[[
      name: Init
      line: 240
      upvalues:
        v8 (ref,  index: 1)
        v7 (ref,  index: 2)
        Keybinds (copy, index: 3)
        v5 (copy, index: 4)
        values (copy, index: 5)
        apply (copy, index: 6)
        v59 (copy, index: 7)
        v60 (ref,  index: 8)
        timestamp2 (ref,  index: 9)
        replicatedStorage (copy, index: 10)
    ]]
    local result
    v8 = a89

    local function fromProfile(a92)
        --[[
          name: fromProfile
          line: 242
          upvalues:
            v7 (ref,  index: 1)
            Keybinds (copy, index: 2)
            v5 (copy, index: 3)
            values (copy, index: 4)
            apply (copy, index: 5)
        ]]
        if v7 or type(a92) ~= "table" or type(a92.settings) ~= "table" then
            return
        end

        v7 = true
        Keybinds.Load(a92.settings)

        for settingKey in v5.DEFAULTS do
            local setting = a92.settings[settingKey]

            if type(setting) == "number" then
                values[settingKey] = setting
            end
        end

        for valueKey in v5.DEFAULTS do
            apply(valueKey)
            v5.Changed:Fire(valueKey, values[valueKey])
        end
    end

    a89.State.ProfileChanged:Connect(fromProfile)

    if a89.State.HasProfile then
        fromProfile(a89.State.Profile)
    end

    a89.State.ProfileChanged:Connect(
        function(a96)
            --[[
              line: 265
              upvalues:
                v7 (ref,  index: 1)
                v59 (copy, index: 2)
                v60 (ref,  index: 3)
                timestamp2 (ref,  index: 4)
                Keybinds (copy, index: 5)
            ]]
            if v7
                and type(a96) == "table"
                and type(a96.settings) == "table"
                and next(v59) == nil
                and not v60
                and 6 < os.clock() - timestamp2
            then
                Keybinds.Load(a96.settings)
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
            function(a100)
                --[[
                  line: 275
                  upvalues:
                    v5 (copy, index: 1)
                ]]
                local v101 = 0.5 <= v5.Get("firstPerson")

                if v101 ~= a100 then
                    local set = v5.Set
                    local v103 = a100 and 1 or 0
                    set("firstPerson", v103, true)
                end
            end
        )
    end

    task.delay(
        3,
        function()
            --[[
              line: 282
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