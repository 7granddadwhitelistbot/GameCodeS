local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local v2 = CommonUtils.get("FlagUtil")
local starterPlayer = game:GetService("StarterPlayer")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local InputReplication = require(script.Parent:WaitForChild("InputReplication"))
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"))
local v9 = AvatarAbilitiesInterface.get(players.LocalPlayer)
local userFlag = v2.getUserFlag("UserPlayerScriptsPlayerControlState2")
    or v2.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local userFlag2 = v2.getUserFlag("UserAbilitiesUserInterfaceB")
local userFlag3 = v2.getUserFlag("UserPSUseBindToAnimation")
local v13 = userFlag2 and "ControlState" or "PlayerControlState"
local Class = {}
Class.__index = Class
local v15 = {}
local v16 = {}
local v17 = {}
local count = 0
local v19 = {}
local v20 = {}
local v21 = {}
local bindableEvent = Instance.new("BindableEvent")
local v23 = 0
local bindableEvent2 = Instance.new("BindableEvent")

local function shallow_equal(a26, a27)
    --[[
      name: shallow_equal
      line: 43
    ]]
    if a26 == a27 then
        return true
    end

    for v28, v29 in a26 do
        if a27[v28] ~= v29 then
            return false
        end
    end

    for v30, _ in a27 do
        if a26[v30] == nil then
            return false
        end
    end

    return true
end

local function findInSparseTable(a33, a34)
    --[[
      name: findInSparseTable
      line: 60
    ]]
    for v35, v36 in a33 do
        if v36 == a34 then
            return v35
        end
    end

    return nil
end

local v37 = {"ButtonAssetId", "ButtonPressedAssetId", "ButtonInvalidAssetId"}

local function updateAbilityActionMetadata()
    --[[
      name: updateAbilityActionMetadata
      line: 71
      upvalues:
        v19 (copy, index: 1)
        v15 (copy, index: 2)
        v9 (copy, index: 3)
        v37 (copy, index: 4)
        v20 (copy, index: 5)
    ]]
    local v39

    for index = 1, 11 do
        if const v41 = v19[index] then
            local displayName
            v39 = v15[index]
            local enabled = v39 ~= nil and v39 ~= ""
            local v44 = not enabled and "" or v39

            if enabled then
                displayName = v9:GetAbilityDisplayName(v39)

                if type(displayName) == "string" then
                    if displayName == "" then
                        displayName = v44
                    end
                else
                    displayName = v44
                end
            else
                displayName = v44
            end

            local v45 = if enabled then v9:GetAbilityConfig(v39) else nil

            local function updateAction(a47)
                --[[
                  name: updateAction
                  line: 86
                  upvalues:
                    enabled (copy, index: 1)
                    displayName (ref,  index: 2)
                    v37 (copy, index: 3)
                    v45 (copy, index: 4)
                ]]
                a47.Enabled = enabled
                a47.DisplayName = displayName

                for _, v49 in v37 do
                    local v50
                    local v51 = if v45 then v45[v49] else nil

                    if type(v51) == "string" then
                        v50 = v51
                    else
                        v50 = ""
                    end

                    a47:SetAttribute(v49, v50)
                end
            end

            updateAction(v41)
            local v52 = v20[index]

            if v52 and v52 ~= v41 then
                updateAction(v52)
            end
        end
    end
end

function Class.GetNumAbilitySlots()
    --[[
      name: GetNumAbilitySlots
      line: 107
    ]]
    return 11
end

function Class.GetNumOverflowSlots()
    --[[
      name: GetNumOverflowSlots
      line: 111
    ]]
    return 3
end

function Class.getOverflowScrollIndex()
    --[[
      name: getOverflowScrollIndex
      line: 115
      upvalues:
        v23 (ref, index: 1)
    ]]
    return v23
end

function Class.setOverflowScrollIndex(overflowScrollIndex: number)
    --[[
      name: setOverflowScrollIndex
      line: 119
      upvalues:
        v23 (ref,  index: 1)
        v16 (ref,  index: 2)
        bindableEvent2 (copy, index: 3)
    ]]
    local v54 = v23
    v23 = math.max(0, (math.min(#v16 - 3, overflowScrollIndex)))

    if v23 ~= v54 then
        bindableEvent2:Fire()
    end
end

function Class.getScrollIndexChangedEvent()
    --[[
      name: getScrollIndexChangedEvent
      line: 127
      upvalues:
        bindableEvent2 (copy, index: 1)
    ]]
    return bindableEvent2.Event
end

function Class.setupSlotActions(a55, a56, a57)
    --[[
      name: setupSlotActions
      line: 131
      upvalues:
        userFlag (copy, index: 1)
        userFlag3 (copy, index: 2)
        runService (copy, index: 3)
        v9 (copy, index: 4)
        InputReplication (copy, index: 5)
        v15 (copy, index: 6)
        v16 (ref,  index: 7)
        userInputService (copy, index: 8)
        starterPlayer (copy, index: 9)
        v17 (copy, index: 10)
        count (ref,  index: 11)
        Class (copy, index: 12)
        updateAbilityActionMetadata (copy, index: 13)
        bindableEvent (copy, index: 14)
        userFlag2 (copy, index: 15)
        v13 (copy, index: 16)
        v19 (copy, index: 17)
        v20 (copy, index: 18)
        v21 (copy, index: 19)
        v23 (ref,  index: 20)
    ]]
    local function getAbilityAction(a59)
        --[[
          name: getAbilityAction
          line: 132
          upvalues:
            userFlag (copy, index: 1)
            a56 (ref,  index: 2)
            a55 (copy, index: 3)
        ]]
        if not a59 then
            return nil
        end

        local inputContexts = if userFlag and not a56 then script.Parent.Parent:FindFirstChild("InputContexts") else a55:FindFirstChild("InputContexts")
        return if not inputContexts then nil elseif const characterContext = inputContexts:FindFirstChild("CharacterContext") then (characterContext:FindFirstChild(a59 .. "Action")) else nil
    end

    if not userFlag then
        if userFlag3 then
            runService:BindToAnimation(
                function(a62)
                    --[[
                      line: 153
                      upvalues:
                        v9 (copy, index: 1)
                        InputReplication (copy, index: 2)
                        a55 (copy, index: 3)
                    ]]
                    if v9:isEnabled() then
                        InputReplication.FireCustomInputs(a55)
                        InputReplication.SendInputToCCLCharacter(a55)
                    end
                end,
                Enum.StepFrequency.Hz60
            )
        else
            runService:BindToSimulation(
                function(a63)
                    --[[
                      line: 160
                      upvalues:
                        v9 (copy, index: 1)
                        InputReplication (copy, index: 2)
                        a55 (copy, index: 3)
                    ]]
                    if v9:isEnabled() then
                        InputReplication.FireCustomInputs(a55)
                        InputReplication.SendInputToCCLCharacter(a55)
                    end
                end,
                Enum.StepFrequency.Hz60
            )
        end
    end

    local v64 = {}

    local function updateSlotMap()
        --[[
          name: updateSlotMap
          line: 171
          upvalues:
            v15 (copy, index: 1)
            v16 (ref,  index: 2)
            v9 (copy, index: 3)
            userInputService (copy, index: 4)
            starterPlayer (copy, index: 5)
            v64 (copy, index: 6)
            v17 (copy, index: 7)
            count (ref,  index: 8)
            Class (copy, index: 9)
            updateAbilityActionMetadata (copy, index: 10)
            bindableEvent (copy, index: 11)
        ]]
        local v66
        local v67
        local values = table.clone(v15)
        local values2 = table.clone(v16)
        local abilities = v9:GetAbilities()
        local endIndex = userInputService.PreferredInput ~= Enum.PreferredInput.Touch and 11 or 7

        for v72, v73 in v15 do
            local v74

            for v75, ability in abilities do
                if ability == v73 then
                    v74 = v75
                    break
                end
            end

            if not v74 or endIndex < v72 then
                v15[v72] = nil
            end
        end

        v16 = {}
        local targets = {}

        for _, ability in abilities do
            local v80

            for v81, v82 in v15 do
                if v82 == ability then
                    v80 = v81
                    break
                end
            end

            if not v80 then
                table.insert(targets, ability)
            end
        end

        local abilitySlotConflictFifo = starterPlayer:FindFirstChild("AbilitySlotConflictFifo")
        local value = abilitySlotConflictFifo ~= nil
            and abilitySlotConflictFifo:IsA("BoolValue")
            and abilitySlotConflictFifo.Value

        for _, target in targets do
            if const abilityConfig = v9:GetAbilityConfig(target) then
                local v88
                local number = tonumber(abilityConfig.Slot)

                if not (0 < number) then
                    continue
                end

                local v90 = v15[number]
                v88 = nil

                for v91, value2 in values do
                    if value2 == target then
                        v88 = v91
                        break
                    end
                end

                local v93 = not v88 and not table.find(values2, target)

                if number <= endIndex and not v90 then
                    v15[number] = target
                elseif not (number <= endIndex) or not value or not v93 then
                    table.insert(v16, target)
                else
                    table.insert(v16, v90)
                    v15[number] = target
                end
            end
        end

        for _, v95 in targets do
            if const abilityConfig = v9:GetAbilityConfig(v95) then
                if tonumber(abilityConfig.Slot) ~= 0 then
                    continue
                end

                if const v97 = v64[v95] then
                    if not (v97 <= endIndex) or v15[v97] then
                        table.insert(v16, v95)
                    else
                        v15[v97] = v95
                    end
                else
                    local v98 = -1

                    for index = 1, endIndex do
                        if not v15[index] then
                            v98 = index
                            break
                        end
                    end

                    if v98 == -1 then
                        table.insert(v16, v95)
                    else
                        v15[v98] = v95
                        v64[v95] = v98
                    end
                end
            end
        end

        local v100 = {}

        for _, v102 in v16 do
            v100[v102] = true

            if v17[v102] == nil then
                count += 1
                v17[v102] = count
            end
        end

        for v103 in v17 do
            if not v100[v103] then
                v17[v103] = nil
            end
        end

        table.sort(
            v16,
            function(left, right)
                --[[
                  line: 268
                  upvalues:
                    v17 (copy, index: 1)
                ]]
                return v17[left] < v17[right]
            end
        )
        local v106 = v16

        if v106 ~= values2 then
            do
                local v107 = true

                for valueKey, v109 in v106 do
                    if values2[valueKey] ~= v109 then
                        v66 = false
                        v107 = false
                        break
                    end
                end

                if v107 then
                    v66 = true

                    for v110, _ in values2 do
                        if v106[v110] == nil then
                            v66 = false
                            break
                        end
                    end
                end
            end
        else
            v66 = true
        end

        local v112 = not v66

        if v112 then
            Class.setOverflowScrollIndex(#v16 - 3)
        else
            Class.setOverflowScrollIndex(Class.getOverflowScrollIndex())
        end

        local v113 = v15

        if v113 ~= values then
            do
                local v114 = true

                for valueKey, v116 in v113 do
                    if values[valueKey] ~= v116 then
                        v67 = false
                        v114 = false
                        break
                    end
                end

                if v114 then
                    v67 = true

                    for v117, _ in values do
                        if v15[v117] == nil then
                            v67 = false
                            break
                        end
                    end
                end
            end
        else
            v67 = true
        end

        if not v67 or v112 then
            updateAbilityActionMetadata()
            bindableEvent:Fire()
        end
    end

    v9:GetAbilitiesChangedSignal():Connect(updateSlotMap)
    userInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updateSlotMap)
    updateSlotMap()
    local v119 = {}

    local function watchAbilityDisplayNames()
        --[[
          name: watchAbilityDisplayNames
          line: 291
          upvalues:
            v9 (copy, index: 1)
            v119 (copy, index: 2)
            updateAbilityActionMetadata (copy, index: 3)
        ]]
        for _, ability in v9:GetAbilities() do
            if not v119[ability] then
                v119[ability] = v9:GetAbilityDisplayNameChangedSignal(ability):Connect(updateAbilityActionMetadata)
            end
        end
    end

    v9:GetAbilitiesChangedSignal():Connect(
        function()
            --[[
              line: 301
              upvalues:
                watchAbilityDisplayNames (copy, index: 1)
                updateAbilityActionMetadata (copy, index: 2)
            ]]
            watchAbilityDisplayNames()
            updateAbilityActionMetadata()
        end
    )

    watchAbilityDisplayNames()

    local function UpdateAbilityInPCS(a124, a125, a126)
        --[[
          name: UpdateAbilityInPCS
          line: 307
          upvalues:
            userFlag2 (copy, index: 1)
            v13 (copy, index: 2)
        ]]
        local character = a124.Character
        if not character then
            return
        end

        local v128 = if userFlag2 then character:FindFirstChildOfClass(v13) else character:FindFirstChild(v13)
        if not v128 then
            return
        end

        v128:UpdateFields({[a125] = a126})
    end

    local v129 = {}
    local v130 = {}

    local function resolveHeldAbility(a132, key, value, a135)
        --[[
          name: resolveHeldAbility
          line: 328
        ]]
        if a135 then
            a132[key] = value
            return value
        end

        local v136 = a132[key]
        a132[key] = nil

        if v136 ~= nil then
            return v136
        end

        return value
    end

    local v137 = {}
    local count2 = 0

    local function resolveAndWireActions()
        --[[
          name: resolveAndWireActions
          line: 340
          upvalues:
            count2 (ref,  index: 1)
            v137 (copy, index: 2)
            userFlag (copy, index: 3)
            a56 (ref,  index: 4)
            a55 (copy, index: 5)
            v19 (copy, index: 6)
            v20 (copy, index: 7)
            v129 (copy, index: 8)
            v15 (copy, index: 9)
            UpdateAbilityInPCS (copy, index: 10)
            getAbilityAction (copy, index: 11)
            updateAbilityActionMetadata (copy, index: 12)
            v21 (copy, index: 13)
            v130 (copy, index: 14)
            v16 (ref,  index: 15)
            v23 (ref,  index: 16)
            bindableEvent (copy, index: 17)
        ]]
        local inputContexts
        count2 += 1
        local v141 = count2

        for _, v143 in v137 do
            v143:Disconnect()
        end

        table.clear(v137)

        if not userFlag or a56 then
            inputContexts = a55:WaitForChild("InputContexts", math.huge)
        else
            inputContexts = script.Parent.Parent:WaitForChild("InputContexts", math.huge)
        end

        local characterContext = inputContexts:WaitForChild("CharacterContext")

        if v141 ~= count2 then
            return
        end

        local inputContexts2 = script.Parent.Parent:FindFirstChild("InputContexts")
        local characterContext2 = inputContexts2 and inputContexts2:FindFirstChild("CharacterContext")

        for index = 1, 11 do
            local v148 = characterContext:WaitForChild("AbilityAction" .. tostring(index))

            if v141 ~= count2 then
                return
            end

            v19[index] = v148
            v20[index] = if characterContext2 then characterContext2:FindFirstChild("AbilityAction" .. tostring(index)) else nil

            table.insert(
                v137,
                v148.StateChanged:Connect(
                    function(a149)
                        --[[
                          line: 374
                          upvalues:
                            v129 (copy, index: 1)
                            index (copy, index: 2)
                            v15 (copy, index: 3)
                            userFlag (copy, index: 4)
                            UpdateAbilityInPCS (copy, index: 5)
                            a55 (copy, index: 6)
                            getAbilityAction (copy, index: 7)
                        ]]
                        local v150
                        local v151 = index
                        local v152 = v15[index]

                        if a149 then
                            v129[v151] = v152
                            v150 = v152
                        else
                            local v153 = v129[v151]
                            v129[v151] = nil
                            v150 = if v153 ~= nil then v153 else v152
                        end

                        if userFlag then
                            if v150 ~= nil and v150 ~= "" then
                                UpdateAbilityInPCS(a55, v150, a149)
                            end
                        elseif const abilityAction = getAbilityAction(v150) then
                            if const scriptableBinding = abilityAction:FindFirstChild("ScriptableBinding") then
                                scriptableBinding:Fire(a149)
                            end
                        end
                    end
                )
            )
        end

        updateAbilityActionMetadata()

        if userFlag then
            for index = 1, 3 do
                local v157 = characterContext:WaitForChild("OverflowAction" .. tostring(index))

                if v141 ~= count2 then
                    return
                end

                v21[index] = v157

                table.insert(
                    v137,
                    v157.StateChanged:Connect(
                        function(a158)
                            --[[
                              line: 404
                              upvalues:
                                v130 (copy, index: 1)
                                index (copy, index: 2)
                                v16 (ref,  index: 3)
                                v23 (ref,  index: 4)
                                UpdateAbilityInPCS (copy, index: 5)
                                a55 (copy, index: 6)
                            ]]
                            local v159
                            local v160 = index
                            local v161 = v16[index + v23]

                            if a158 then
                                v130[v160] = v161
                                v159 = v161
                            else
                                local v162 = v130[v160]
                                v130[v160] = nil
                                v159 = if v162 ~= nil then v162 else v161
                            end

                            if v159 ~= nil and v159 ~= "" then
                                UpdateAbilityInPCS(a55, v159, a158)
                            end
                        end
                    )
                )
            end
        end

        bindableEvent:Fire()
    end

    task.spawn(resolveAndWireActions)

    if a57 then
        a57:subscribe("SERVER_AUTHORITY_CHANGED"):Connect(
            function(a163)
                --[[
                  line: 425
                  upvalues:
                    a56 (ref,  index: 1)
                    resolveAndWireActions (copy, index: 2)
                ]]
                if a163 == a56 then
                    return
                end

                a56 = a163
                task.spawn(resolveAndWireActions)
            end
        )
    end
end

function Class.GetSlotMapChangedSignal()
    --[[
      name: GetSlotMapChangedSignal
      line: 435
      upvalues:
        bindableEvent (copy, index: 1)
    ]]
    return bindableEvent.Event
end

function Class.GetSlotMap()
    --[[
      name: GetSlotMap
      line: 439
      upvalues:
        v15 (copy, index: 1)
    ]]
    return v15
end

function Class.GetAbilitiesInOverflow()
    --[[
      name: GetAbilitiesInOverflow
      line: 443
      upvalues:
        v16 (ref, index: 1)
    ]]
    return v16
end

function Class.GetActionInSlot(key)
    --[[
      name: GetActionInSlot
      line: 447
      upvalues:
        v19 (copy, index: 1)
    ]]
    return v19[key]
end

function Class.GetOverflowAction(key)
    --[[
      name: GetOverflowAction
      line: 451
      upvalues:
        v21 (copy, index: 1)
    ]]
    return v21[key]
end

return Class