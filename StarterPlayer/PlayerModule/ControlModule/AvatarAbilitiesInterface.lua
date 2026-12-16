local v1

local function GetAbilityValidChangedSignal(self, a4)
    --[[
      name: GetAbilityValidChangedSignal
      line: 457
    ]]
    return self:GetAbilityAttributeChangedSignal(a4, "IsValid")
end

local function GetAbilityValid(self, a7)
    --[[
      name: GetAbilityValid
      line: 453
    ]]
    return self:GetAbilityAttribute(a7, "IsValid", true)
end

local function GetAbilityActiveChangedSignal(self, a10)
    --[[
      name: GetAbilityActiveChangedSignal
      line: 449
    ]]
    return self:GetAbilityAttributeChangedSignal(a10, "Active")
end

local function GetAbilityActive(self, a13)
    --[[
      name: GetAbilityActive
      line: 445
    ]]
    return self:GetAbilityAttribute(a13, "Active", false)
end

local function destroy(self)
    --[[
      name: destroy
      line: 500
    ]]
    if self._characterAddedConnection then
        self._characterAddedConnection:Disconnect()
        self._characterAddedConnection = nil
    end

    if self._evaluateStateMachineChangedConnection then
        self._evaluateStateMachineChangedConnection:Disconnect()
        self._evaluateStateMachineChangedConnection = nil
    end

    if self._disconnectAbilitiesChanged then
        self._disconnectAbilitiesChanged()
        self._disconnectAbilitiesChanged = nil
    end

    for _, abilityChangedConnection in self._abilityChangedConnections do
        for _, v19 in abilityChangedConnection do
            v19:Disconnect()
        end
    end

    self._abilityChangedConnections = {}
end

local function GetAbilityConfig(self, key)
    --[[
      name: GetAbilityConfig
      line: 474
    ]]
    local v23 = {Slot = -1}

    if const v24 = self._abilitiesByInputName[key] then
        if const actionSlot = v24:GetAttribute("ActionSlot") then
            local number = tonumber(actionSlot)
            local customIcon = v24:GetAttribute("CustomIcon")
            local customIconActive = v24:GetAttribute("CustomIconActive")
            local customIconInvalid = v24:GetAttribute("CustomIconInvalid")

            return {Slot = number, ButtonAssetId = customIcon, ButtonPressedAssetId = customIconActive, ButtonInvalidAssetId = customIconInvalid}
        end
    end

    return v23
end

local function GetAbilitiesChangedSignal(self)
    --[[
      name: GetAbilitiesChangedSignal
      line: 470
    ]]
    return self._abilitiesChangedEvent.Event
end

local function GetAbilities(self)
    --[[
      name: GetAbilities
      line: 462
    ]]
    local v34 = {}

    for v35 in self._abilitiesByInputName do
        table.insert(v34, v35)
    end

    return v34
end

local function GetAbilityDisplayNameChangedSignal(self, a38)
    --[[
      name: GetAbilityDisplayNameChangedSignal
      line: 440
    ]]
    return self:GetAbilityAttributeChangedSignal(a38, "DisplayName")
end

local function GetAbilityDisplayName(self, a41)
    --[[
      name: GetAbilityDisplayName
      line: 436
    ]]
    return self:GetAbilityAttribute(a41, "DisplayName", nil)
end

local function GetAbilityUIStateChangedSignal(self, a44)
    --[[
      name: GetAbilityUIStateChangedSignal
      line: 432
    ]]
    return self:GetAbilityAttributeChangedSignal(a44, "UIState")
end

local function GetAbilityUIState(self, a47)
    --[[
      name: GetAbilityUIState
      line: 428
    ]]
    return self:GetAbilityAttribute(a47, "UIState", nil)
end

local function GetAbilityAttributeChangedSignal(self, key, abilityChangedEventKey)
    --[[
      name: GetAbilityAttributeChangedSignal
      line: 412
    ]]
    if not self._abilityChangedEvents[abilityChangedEventKey] then
        self._abilityChangedEvents[abilityChangedEventKey] = {}
    end

    if self._abilityChangedEvents[abilityChangedEventKey][key] then
        return self._abilityChangedEvents[abilityChangedEventKey][key].Event
    end

    local bindableEvent = Instance.new("BindableEvent")
    self._abilityChangedEvents[abilityChangedEventKey][key] = bindableEvent
    self:_hookUpAbilityChangedEvent(key, abilityChangedEventKey)

    return bindableEvent.Event
end

local function GetAbilityAttribute(self, key, a56, a57)
    --[[
      name: GetAbilityAttribute
      line: 396
    ]]
    local v58 = self._abilitiesByInputName[key]
    if not v58 then
        return a57
    end

    local syncedState = v58:FindFirstChild("SyncedState")
    if not syncedState then
        return a57
    end

    local v60 = syncedState:GetAttribute(a56)
    if v60 == nil then
        return a57
    end

    return v60
end

local function SendInput(self, key, value)
    --[[
      name: SendInput
      line: 385
    ]]
    if not self:isEnabled() then
        return
    end

    if value ~= self._data[key] then
        self._data[key] = value
        self._avatarAbilities().setAbilityManagerCommand(self._character, key, value)
    end
end

local function GetEnabledChangedSignal(self)
    --[[
      name: GetEnabledChangedSignal
      line: 381
    ]]
    return self._enabledChangedEvent.Event
end

local function isEnabled(self)
    --[[
      name: isEnabled
      line: 377
    ]]
    return (self._humanoid ~= nil) and not self._humanoid.EvaluateStateMachine
end

local function _hookUpAbilityChangedEvent(self, key, a72)
    --[[
      name: _hookUpAbilityChangedEvent
      line: 231
    ]]
    local v73 = self._abilitiesByInputName[key]
    if not v73 then
        return
    end

    local syncedState = v73:FindFirstChild("SyncedState")
    if not syncedState then
        return
    end

    if not self._abilityChangedConnections[a72] then
        self._abilityChangedConnections[a72] = {}
    end

    if self._abilityChangedConnections[a72][key] then
        self._abilityChangedConnections[a72][key]:Disconnect()
        self._abilityChangedConnections[a72][key] = nil
    end

    self._abilityChangedConnections[a72][key] = syncedState:GetAttributeChangedSignal(a72):Connect(
        function()
            --[[
              line: 251
              upvalues:
                self (copy, index: 1)
                a72 (copy, index: 2)
                key (copy, index: 3)
            ]]
            self._abilityChangedEvents[a72][key]:Fire()
        end
    )
end

local function createAbilitiesByInputNameTable(a76)
    --[[
      name: createAbilitiesByInputNameTable
      line: 139
    ]]
    local v77 = {}

    for _, child in a76:GetChildren() do
        if child:IsA("Configuration") then
            local inputName = child:GetAttribute("InputName")
            if not inputName then
                continue
            end

            v77[inputName] = child
        end
    end

    return v77
end

local players = game:GetService("Players")
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local v83 = CommonUtils.get("FlagUtil")
local userFlag = v83.getUserFlag("UserPlayerScriptsCCLIntegrationD")
    or v83.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local userFlag2 = v83.getUserFlag("UserPlayerScriptsPlayerControlState2")
    or v83.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local userFlag3 = v83.getUserFlag("UserPlayerScriptsTaskDeferSimulation")
local userFlag4 = v83.getUserFlag("UserPlayerScriptsImportWaitForAbilitiesFolder")
local userFlag5 = v83.getUserFlag("UserAbilitiesUserInterfaceD")

if userFlag4 then
    v1 = nil
else
    local function waitForChildren(a90, a91, a92)
        --[[
          name: waitForChildren
          line: 26
        ]]
        if #a91 == 0 then
            return nil
        end

        local v93

        for _, v95 in a91 do
            v93 = a90:FindFirstChild(v95)

            if v93 then
                return v93
            end
        end

        local v96 = coroutine.running()
        local v97 = nil
        local hasRun = false

        local function settle(a100)
            --[[
              name: settle
              line: 45
              upvalues:
                hasRun (ref,  index: 1)
                v97 (ref,  index: 2)
                v96 (copy, index: 3)
            ]]
            if hasRun then
                return
            end

            hasRun = true
            v97 = a100
            task.spawn(v96)
        end

        local v101 = a90.ChildAdded:Connect(
            function(a102)
                --[[
                  line: 58
                  upvalues:
                    a91 (copy, index: 1)
                    hasRun (ref,  index: 2)
                    v97 (ref,  index: 3)
                    v96 (copy, index: 4)
                ]]
                if table.find(a91, a102.Name) and not hasRun then
                    hasRun = true
                    v97 = a102
                    task.spawn(v96)
                end
            end
        )

        local v103 = if a92
            then task.delay(
                a92,
                function()
                    --[[
                      line: 65
                      upvalues:
                        hasRun (ref,  index: 1)
                        v97 (ref,  index: 2)
                        v96 (copy, index: 3)
                    ]]
                    if hasRun then
                        return
                    end

                    hasRun = true
                    v97 = nil
                    task.spawn(v96)
                end
            )
            else nil
        coroutine.yield()
        v101:Disconnect()

        if v103 and coroutine.status(v103) == "suspended" then
            task.cancel(v103)
        end

        return v97
    end

    v1 = function(a104, a105)
        --[[
          line: 89
          upvalues:
            waitForChildren (copy, index: 1)
        ]]
        if not a104 then
            return nil
        end

        local v106 = if a105 then time() + a105 else nil

        local function getRemainingTime()
            --[[
              name: getRemainingTime
              line: 96
              upvalues:
                v106 (copy, index: 1)
            ]]
            if v106 then
                return (math.max(v106 - time(), 0))
            end

            return nil
        end

        local v108 = {"AbilityManagerActor", "Abilities"}
        local v109 = if v106 then math.max(v106 - time(), 0) else nil
        local children = waitForChildren(a104, v108, v109)
        if not children then
            return nil
        end

        if children.Name == "Abilities" then
            if children:IsA("Folder") then
                return children
            end

            return nil
        end

        local abilities = if const v111 = if v106 then math.max(v106 - time(), 0) else nil then children:WaitForChild("Abilities", v111) else children:WaitForChild("Abilities")

        if abilities and abilities:IsA("Folder") then
            return abilities
        end

        return nil
    end
end

if not userFlag then
    local v113 = {}
    local abilityManagerActor = nil
    local humanoid = nil
    local bindableEvent = Instance.new("BindableEvent")
    local v117 = nil
    local hasRun = false

    local function characterAdded(a120)
        --[[
          name: characterAdded
          line: 530
          upvalues:
            abilityManagerActor (ref,  index: 1)
            humanoid (ref,  index: 2)
            v117 (ref,  index: 3)
            bindableEvent (copy, index: 4)
        ]]
        abilityManagerActor = nil
        humanoid = nil

        if v117 then
            v117:Disconnect()
            v117 = nil
        end

        if a120 then
            abilityManagerActor = a120:FindFirstChild("AbilityManagerActor")
            humanoid = a120:FindFirstChildOfClass("Humanoid")

            while not humanoid do
                a120.ChildAdded:wait()
                humanoid = a120:FindFirstChildOfClass("Humanoid")
            end

            bindableEvent:Fire()
            v117 = humanoid:GetPropertyChangedSignal("EvaluateStateMachine"):Connect(
                function()
                    --[[
                      line: 549
                      upvalues:
                        bindableEvent (copy, index: 1)
                    ]]
                    bindableEvent:Fire()
                end
            )
        end
    end

    local function lazyInit()
        --[[
          name: lazyInit
          line: 555
          upvalues:
            hasRun (ref,  index: 1)
            players (copy, index: 2)
            characterAdded (copy, index: 3)
        ]]
        if hasRun then
            return
        end

        hasRun = true

        if const localPlayer = players.LocalPlayer then
            localPlayer.characterAdded:Connect(characterAdded)

            if localPlayer.Character then
                characterAdded(localPlayer.Character)
            end
        end
    end

    function v113.isEnabled()
        --[[
          name: isEnabled
          line: 570
          upvalues:
            hasRun (ref,  index: 1)
            players (copy, index: 2)
            characterAdded (copy, index: 3)
            abilityManagerActor (ref,  index: 4)
            humanoid (ref,  index: 5)
        ]]
        if not hasRun then
            hasRun = true

            if const localPlayer = players.LocalPlayer then
                localPlayer.characterAdded:Connect(characterAdded)

                if localPlayer.Character then
                    characterAdded(localPlayer.Character)
                end
            end
        end

        return abilityManagerActor ~= nil and humanoid and not humanoid.EvaluateStateMachine
    end

    function v113.GetEnabledChangedSignal()
        --[[
          name: GetEnabledChangedSignal
          line: 575
          upvalues:
            hasRun (ref,  index: 1)
            players (copy, index: 2)
            characterAdded (copy, index: 3)
            bindableEvent (copy, index: 4)
        ]]
        if not hasRun then
            hasRun = true

            if const localPlayer = players.LocalPlayer then
                localPlayer.characterAdded:Connect(characterAdded)

                if localPlayer.Character then
                    characterAdded(localPlayer.Character)
                end
            end
        end

        return bindableEvent.Event
    end

    return v113
end

local Class = {}
Class.__index = Class
local v126 = {}

players.PlayerRemoving:Connect(
    function(player: Player)
        --[[
          line: 129
          upvalues:
            v126 (copy, index: 1)
        ]]
        wait(1)

        if const v128 = v126[player.UserId] then
            v128:destroy()
            v126[player.UserId] = nil
        end
    end
)

local function notifyAbilitiesChanged(a130, callback)
    --[[
      name: notifyAbilitiesChanged
      line: 152
    ]]
    local v132 = a130.ChildAdded:Connect(
        function(value)
            --[[
              line: 153
              upvalues:
                callback (copy, index: 1)
            ]]
            if value:IsA("Configuration") then
                callback(value, "added")
            end
        end
    )

    local v134 = a130.ChildRemoved:Connect(
        function(value)
            --[[
              line: 158
              upvalues:
                callback (copy, index: 1)
            ]]
            if value:IsA("Configuration") then
                callback(value, "removed")
            end
        end
    )

    return function()
        --[[
          line: 163
          upvalues:
            v132 (copy, index: 1)
            v134 (copy, index: 2)
        ]]
        v132:Disconnect()
        v134:Disconnect()
    end
end

function Class._new(player)
    --[[
      name: _new
      line: 169
      upvalues:
        Class (copy, index: 1)
        userFlag2 (copy, index: 2)
        userFlag3 (copy, index: 3)
    ]]
    local v137 = setmetatable({}, Class)
    v137._player = player
    v137._data = {}
    v137._character = nil
    v137._humanoid = nil
    v137._enabledChangedEvent = Instance.new("BindableEvent")
    v137._abilitiesChangedEvent = Instance.new("BindableEvent")
    v137._evaluateStateMachineChangedConnection = nil
    v137._abilityChangedEvents = {}
    v137._abilityChangedConnections = {}
    v137._abilitiesByInputName = {}
    v137._disconnectAbilitiesChanged = nil

    if not userFlag2 or userFlag3 then
        v137._characterAddedConnection = player.CharacterAdded:Connect(
            function(a138)
                --[[
                  line: 192
                  upvalues:
                    v137 (copy, index: 1)
                ]]
                v137:_onCharacterAdded(a138)
            end
        )
    else
        task.spawn(
            function()
                --[[
                  line: 186
                  upvalues:
                    v137 (copy, index: 1)
                    player (copy, index: 2)
                ]]
                v137._characterAddedConnection = player.CharacterAdded:Connect(
                    function(a139)
                        --[[
                          line: 187
                          upvalues:
                            v137 (copy, index: 1)
                        ]]
                        v137:_onCharacterAdded(a139)
                    end
                )
            end
        )
    end

    if player.Character then
        v137:_onCharacterAdded(player.Character)
    end

    return v137
end

local v140 = nil

function Class._avatarAbilities()
    --[[
      name: _avatarAbilities
      line: 206
      upvalues:
        v140 (ref, index: 1)
    ]]
    if not v140 then
        local instance = if const packages = game:GetService("ReplicatedStorage"):FindFirstChild("Packages") then packages:FindFirstChild("AvatarAbilities") else nil
        v140 = if instance then require(instance) else nil
        v140 = v140 or require("@rbx/AvatarAbilities")
    end

    return v140
end

function Class.get(a143)
    --[[
      name: get
      line: 219
      upvalues:
        v126 (copy, index: 1)
        Class (copy, index: 2)
    ]]
    if not a143 or a143.UserId == 0 then
        return nil
    end

    local v144 = v126[a143.UserId]
    if not v144 then
        v144 = Class._new(a143)
        v126[a143.UserId] = v144
    end

    return v144
end

Class._hookUpAbilityChangedEvent = _hookUpAbilityChangedEvent

function Class._onCharacterAdded(self, character)
    --[[
      name: _onCharacterAdded
      line: 256
      upvalues:
        userFlag4 (copy, index: 1)
        v1 (ref,  index: 2)
        notifyAbilitiesChanged (copy, index: 3)
        createAbilitiesByInputNameTable (copy, index: 4)
    ]]
    self._humanoid = nil
    self._character = character
    self._abilitiesByInputName = {}
    self._data = {}

    if self._disconnectAbilitiesChanged then
        self._disconnectAbilitiesChanged()
        self._disconnectAbilitiesChanged = nil
    end

    for _, abilityChangedConnection in self._abilityChangedConnections do
        for _, v150 in abilityChangedConnection do
            v150:Disconnect()
        end
    end

    self._abilityChangedConnections = {}

    if self._evaluateStateMachineChangedConnection then
        self._evaluateStateMachineChangedConnection:Disconnect()
        self._evaluateStateMachineChangedConnection = nil
    end

    if not self._character then
        return
    end

    local function isStale()
        --[[
          name: isStale
          line: 283
          upvalues:
            self (copy, index: 1)
            character (copy, index: 2)
        ]]
        return self._character ~= character
    end

    task.spawn(
        function()
            --[[
              line: 288
              upvalues:
                userFlag4 (copy, index: 1)
                self (copy, index: 2)
                character (copy, index: 3)
                v1 (ref,  index: 4)
                notifyAbilitiesChanged (copy, index: 5)
                createAbilitiesByInputNameTable (copy, index: 6)
            ]]
            local v152 = if userFlag4 then self._avatarAbilities().waitForAbilitiesFolder(character) else v1(character)

            if v152 and self._character == character then
                local enabledChanged
                local v154
                self._humanoid = character:FindFirstChildOfClass("Humanoid")
                v154 = v152

                while not self._humanoid do
                    character.ChildAdded:Wait()

                    if self._character ~= character then
                        return
                    end

                    self._humanoid = character:FindFirstChildOfClass("Humanoid")
                end

                if self._evaluateStateMachineChangedConnection then
                    self._evaluateStateMachineChangedConnection:Disconnect()
                    self._evaluateStateMachineChangedConnection = nil
                end

                enabledChanged = function()
                    --[[
                      name: enabledChanged
                      line: 313
                      upvalues:
                        self (copy, index: 1)
                        notifyAbilitiesChanged (copy, index: 2)
                        v154 (ref,  index: 3)
                        createAbilitiesByInputNameTable (copy, index: 4)
                    ]]
                    if self._disconnectAbilitiesChanged then
                        self._disconnectAbilitiesChanged()
                        self._disconnectAbilitiesChanged = nil
                    end

                    if self:isEnabled() then
                        self._disconnectAbilitiesChanged = notifyAbilitiesChanged(
                            v154,
                            function(value, a156: string)
                                --[[
                                  line: 320
                                  upvalues:
                                    self (copy, index: 1)
                                ]]
                                local inputName = value:GetAttribute("InputName")
                                if not inputName then
                                    return
                                end

                                if a156 ~= "added" then
                                    if self._abilitiesByInputName[inputName] == value then
                                        self._abilitiesByInputName[inputName] = nil

                                        for _, abilityChangedConnection in self._abilityChangedConnections do
                                            if const v160 = abilityChangedConnection[inputName] then
                                                v160:Disconnect()
                                                abilityChangedConnection[inputName] = nil
                                            end
                                        end
                                    end
                                else
                                    self._abilitiesByInputName[inputName] = value

                                    for v161, abilityChangedEvent in self._abilityChangedEvents do
                                        if abilityChangedEvent[inputName] then
                                            self:_hookUpAbilityChangedEvent(inputName, v161)
                                        end
                                    end
                                end

                                self._abilitiesChangedEvent:Fire()
                            end
                        )

                        self._abilitiesByInputName = createAbilitiesByInputNameTable(v154)
                        self._abilitiesChangedEvent:Fire()

                        for v163, abilityChangedEvent in self._abilityChangedEvents do
                            for v165, v166 in abilityChangedEvent do
                                v166:Fire()
                                self:_hookUpAbilityChangedEvent(v165, v163)
                            end
                        end
                    end

                    self._enabledChangedEvent:Fire()
                end

                self._evaluateStateMachineChangedConnection = self._humanoid:GetPropertyChangedSignal("EvaluateStateMachine"):Connect(
                    function()
                        --[[
                          line: 370
                          upvalues:
                            enabledChanged (copy, index: 1)
                        ]]
                        enabledChanged()
                    end
                )
                enabledChanged()
            end
        end
    )
end

Class.isEnabled = isEnabled
Class.GetEnabledChangedSignal = GetEnabledChangedSignal
Class.SendInput = SendInput
Class.GetAbilityAttribute = GetAbilityAttribute
Class.GetAbilityAttributeChangedSignal = GetAbilityAttributeChangedSignal
Class.GetAbilityUIState = GetAbilityUIState
Class.GetAbilityUIStateChangedSignal = GetAbilityUIStateChangedSignal
Class.GetAbilityDisplayName = GetAbilityDisplayName
Class.GetAbilityDisplayNameChangedSignal = GetAbilityDisplayNameChangedSignal

if not userFlag5 then
    Class.GetAbilityActive = GetAbilityActive
    Class.GetAbilityActiveChangedSignal = GetAbilityActiveChangedSignal
    Class.GetAbilityValid = GetAbilityValid
    Class.GetAbilityValidChangedSignal = GetAbilityValidChangedSignal
end

Class.GetAbilities = GetAbilities
Class.GetAbilitiesChangedSignal = GetAbilitiesChangedSignal
Class.GetAbilityConfig = GetAbilityConfig
Class.destroy = destroy

return Class