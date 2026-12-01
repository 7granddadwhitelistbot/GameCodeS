local DynamicThumbstick
local AvatarAbilitiesInterface, v3
local Class = {}
Class.__index = Class
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local guiService = game:GetService("GuiService")
local workspace2 = game:GetService("Workspace")
local starterPlayer = game:GetService("StarterPlayer")
local v11 = UserSettings():GetService("UserGameSettings")
local vrService = game:GetService("VRService")
local contextActionService = game:GetService("ContextActionService")
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"))
local v15 = CommonUtils.get("FlagUtil")
local userFlag = v15.getUserFlag("UserVRFixCameraCloseArticulation")
local userFlag2 = v15.getUserFlag("UserPlayerScriptsCCLIntegrationD")
    or v15.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local userFlag3 = v15.getUserFlag("UserPlayerScriptsBindActivateOnIAS")
local userFlag4 = v15.getUserFlag("UserPlayerScriptsPlayerControlState2")
    or v15.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local userFlag5 = v15.getUserFlag("UserPlayerScriptsTaskDeferSimulation")
local userFlag6 = v15.getUserFlag("UserPlayerScriptsFixSAuthRenderStepMove")
local userFlag7 = v15.getUserFlag("UserPlayerScriptsSupportMicroGamepad")
local userFlag8 = v15.getUserFlag("UserAbilitiesUserInterfaceA")
local userFlag9 = v15.getUserFlag("UserAbilitiesUserInterfaceC")
local userFlag10 = v15.getUserFlag("UserPSUseBindToAnimation")
local userFlag11 = v15.getUserFlag("UserServerAuthorityDontSetAutoRotate")
local userFlag12 = v15.getUserFlag("UserPlayerModuleEngineAPI")
local userFlag13 = v15.getUserFlag("UserControlModuleDisabledUpdate")
local ActionController = require(script:WaitForChild("ActionController"))
local v30 = if not userFlag2 and not userFlag4 then nil else require(script:WaitForChild("InputReplication"))
local v31 = if userFlag2 then require(script:WaitForChild("InputSlots")) else nil

if runService:IsClient() then
    DynamicThumbstick = require(script:WaitForChild("DynamicThumbstick"))
else
    DynamicThumbstick = nil
end

local ClassicThumbstick = require(script:WaitForChild("ClassicThumbstick"))
local ClickToMoveController = require(script:WaitForChild("ClickToMoveController"))
local TouchJump = require(script:WaitForChild("TouchJump"))
local v35 = if userFlag2 then require(script:WaitForChild("TouchAbilities")) else nil
local v36 = if userFlag2 then require(script:WaitForChild("AbilitiesOverflowMenu")) else nil
local v37 = if userFlag2 then require(script:WaitForChild("AbilitiesKeybindBar")) else nil
local VehicleController = require(script:WaitForChild("VehicleController"))

if userFlag2 then
    AvatarAbilitiesInterface = require(script:WaitForChild("AvatarAbilitiesInterface"))
    v3 = AvatarAbilitiesInterface.get(players.LocalPlayer)
else
    v3, AvatarAbilitiesInterface = nil, nil
end

local cameraRotationAction = script.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraRotationAction")
local v40 = CommonUtils.get("VRFirstPersonState")
local v41 = {}
v41[Enum.TouchMovementMode.DPad] = DynamicThumbstick
v41[Enum.DevTouchMovementMode.DPad] = DynamicThumbstick
v41[Enum.TouchMovementMode.Thumbpad] = DynamicThumbstick
v41[Enum.DevTouchMovementMode.Thumbpad] = DynamicThumbstick
v41[Enum.TouchMovementMode.Thumbstick] = ClassicThumbstick
v41[Enum.DevTouchMovementMode.Thumbstick] = ClassicThumbstick
v41[Enum.TouchMovementMode.DynamicThumbstick] = DynamicThumbstick
v41[Enum.DevTouchMovementMode.DynamicThumbstick] = DynamicThumbstick
v41[Enum.TouchMovementMode.ClickToMove] = ClickToMoveController
v41[Enum.DevTouchMovementMode.ClickToMove] = ClickToMoveController
v41[Enum.TouchMovementMode.Default] = DynamicThumbstick
v41[Enum.ComputerMovementMode.Default] = ActionController
v41[Enum.ComputerMovementMode.KeyboardMouse] = ActionController
v41[Enum.DevComputerMovementMode.KeyboardMouse] = ActionController
v41[Enum.DevComputerMovementMode.Scriptable] = nil
v41[Enum.ComputerMovementMode.ClickToMove] = ClickToMoveController
v41[Enum.DevComputerMovementMode.ClickToMove] = ClickToMoveController

function Class.new()
    --[[
      name: new
      line: 122
      upvalues:
        Class (copy, index: 1)
        runService (copy, index: 2)
        players (copy, index: 3)
        VehicleController (copy, index: 4)
        userFlag12 (copy, index: 5)
        v11 (copy, index: 6)
        userFlag2 (copy, index: 7)
        v3 (ref,  index: 8)
        guiService (copy, index: 9)
        userInputService (copy, index: 10)
        userFlag3 (copy, index: 11)
        contextActionService (copy, index: 12)
    ]]
    local v42 = setmetatable({}, Class)

    if not runService:IsServer() then
        v42.controllers = {}
        v42.activeControlModule = nil
        v42.activeController = nil
        v42.touchJumpController = nil
        v42.touchAbilitiesController = nil
        v42.abilitiesOverflowController = nil
        v42.abilitiesKeybindBarController = nil
        v42.moveFunction = players.LocalPlayer.Move
        v42.humanoid = nil
        v42.controlsEnabled = true
        v42.enabled = false
        v42.humanoidSeatedConn = nil
        v42.vehicleController = nil
        v42.touchControlFrame = nil
        v42.abilitiesGui = nil
        v42.abilitiesFrame = nil
        v42.currentTorsoAngle = 0
        v42.inputMoveVector = Vector3.new(0, 0, 0)
        v42.renderedRotationOverride = nil
        v42.vehicleController = VehicleController.new()

        if not userFlag12 then
            players.LocalPlayer.CharacterAdded:Connect(
                function(character: Model)
                    --[[
                      line: 160
                      upvalues:
                        v42 (copy, index: 1)
                    ]]
                    v42:OnCharacterAdded(character)
                end
            )
            players.LocalPlayer.CharacterRemoving:Connect(
                function(character: Model)
                    --[[
                      line: 163
                      upvalues:
                        v42 (copy, index: 1)
                    ]]
                    v42:OnCharacterRemoving(character)
                end
            )

            if players.LocalPlayer.Character then
                v42:OnCharacterAdded(players.LocalPlayer.Character)
            end
        end

        v11:GetPropertyChangedSignal("TouchMovementMode"):Connect(
            function()
                --[[
                  line: 171
                  upvalues:
                    v42 (copy, index: 1)
                ]]
                v42:UpdateMovementMode()
            end
        )
        players.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(
            function()
                --[[
                  line: 174
                  upvalues:
                    v42 (copy, index: 1)
                ]]
                v42:UpdateMovementMode()
            end
        )
        v11:GetPropertyChangedSignal("ComputerMovementMode"):Connect(
            function()
                --[[
                  line: 178
                  upvalues:
                    v42 (copy, index: 1)
                ]]
                v42:UpdateMovementMode()
            end
        )
        players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(
            function()
                --[[
                  line: 181
                  upvalues:
                    v42 (copy, index: 1)
                ]]
                v42:UpdateMovementMode()
            end
        )

        if userFlag2 then
            v3:GetEnabledChangedSignal():Connect(
                function()
                    --[[
                      line: 185
                      upvalues:
                        v42 (copy, index: 1)
                    ]]
                    v42:UpdateAbilitiesControllers()
                end
            )
        end

        v42.playerGui = nil
        v42.touchGui = nil
        v42.playerGuiAddedConn = nil

        guiService:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(
            function()
                --[[
                  line: 196
                  upvalues:
                    v42 (copy, index: 1)
                ]]
                v42:UpdateMovementMode()
                v42:UpdateActiveControlModuleEnabled()
            end
        )

        userInputService:GetPropertyChangedSignal("PreferredInput"):Connect(
            function()
                --[[
                  line: 201
                  upvalues:
                    v42 (copy, index: 1)
                ]]
                v42:UpdateMovementMode()
            end
        )
        v42.playerGui = players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not v42.playerGui then
            v42.playerGuiAddedConn = players.LocalPlayer.ChildAdded:Connect(
                function(child: Instance)
                    --[[
                      line: 207
                      upvalues:
                        v42 (copy, index: 1)
                        userFlag2 (copy, index: 2)
                    ]]
                    if child:IsA("PlayerGui") then
                        v42.playerGui = child
                        v42.playerGuiAddedConn:Disconnect()
                        v42.playerGuiAddedConn = nil
                        v42:UpdateMovementMode()

                        if userFlag2 then
                            v42:UpdateAbilitiesControllers()
                        end
                    end
                end
            )
        end

        if userFlag3 then
            contextActionService:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)
        end
    end

    return v42
end

local function _fireCustomInputs(localPlayer: Player?)
    --[[
      name: _fireCustomInputs
      line: 228
      upvalues:
        userFlag13 (copy, index: 1)
        v11 (copy, index: 2)
    ]]
    assert(not userFlag13)
    local inputContexts = localPlayer:FindFirstChild("InputContexts")
    if inputContexts ~= nil then
        local characterContext = inputContexts:FindFirstChild("CharacterContext")
        if characterContext == nil then
            return
        elseif const rotationAction = characterContext:FindFirstChild("RotationAction") then
            if const rotationScriptableBinding = rotationAction:FindFirstChild("RotationScriptableBinding") then
                rotationScriptableBinding:Fire(v11.RotationType == Enum.RotationType.CameraRelative)
            end
        end
    end
end

function Class.restoreSimulatedRotation(self)
    --[[
      name: restoreSimulatedRotation
      line: 249
    ]]
    local renderedRotationOverride = self.renderedRotationOverride
    if renderedRotationOverride == nil then
        return
    end

    if renderedRotationOverride.rootPart.Parent ~= nil then
        renderedRotationOverride.rootPart.CFrame = CFrame.new(renderedRotationOverride.rootPart.CFrame.Position) * renderedRotationOverride.simulatedRotation
    end

    self.renderedRotationOverride = nil
end

function Class.applyRenderedRotation(self)
    --[[
      name: applyRenderedRotation
      line: 260
      upvalues:
        workspace2 (copy, index: 1)
    ]]
    local camera = workspace2.CurrentCamera
    local humanoid = self.humanoid
    local rootPart = humanoid and humanoid.RootPart

    if camera == nil
        or rootPart == nil
        or humanoid.Sit
        or humanoid.SeatPart ~= nil
        or rootPart:IsGrounded()
        or humanoid:GetState() == Enum.HumanoidStateType.Swimming
    then
        return
    end

    local lookVector = camera.CFrame.LookVector
    local vector3 = Vector3.new(lookVector.X, 0, lookVector.Z)

    if vector3.Magnitude < 0.001 then
        return
    end

    if self.renderedRotationOverride ~= nil and self.renderedRotationOverride.rootPart ~= rootPart then
        self:restoreSimulatedRotation()
    end

    if self.renderedRotationOverride == nil then
        self.renderedRotationOverride = {rootPart = rootPart, simulatedRotation = rootPart.CFrame.Rotation}
    end

    local position = rootPart.CFrame.Position
    rootPart.CFrame = CFrame.lookAt(position, position + vector3)
end

local function _cloneInputs(player: Player)
    --[[
      name: _cloneInputs
      line: 292
      upvalues:
        starterPlayer (copy, index: 1)
    ]]
    local inputContexts = starterPlayer.PlayerModule.InputContexts:Clone()
    inputContexts.CharacterContext.Enabled = true
    inputContexts.CameraContext.Enabled = true
    inputContexts.Parent = player
end

function Class.InitializeServerAuthority(self)
    --[[
      name: InitializeServerAuthority
      line: 299
      upvalues:
        runService (copy, index: 1)
        userFlag2 (copy, index: 2)
        players (copy, index: 3)
        v30 (copy, index: 4)
        starterPlayer (copy, index: 5)
        _cloneInputs (copy, index: 6)
        userFlag4 (copy, index: 7)
        userFlag5 (copy, index: 8)
        AvatarAbilitiesInterface (ref,  index: 9)
        userFlag10 (copy, index: 10)
        userFlag11 (copy, index: 11)
        userFlag13 (copy, index: 12)
        _fireCustomInputs (copy, index: 13)
        v11 (copy, index: 14)
        v3 (ref,  index: 15)
    ]]
    if runService:IsServer() then
        if userFlag2 then
            for _, player in players:GetPlayers() do
                v30.CloneInputsIfAbsent(player)
            end

            players.PlayerAdded:Connect(v30.CloneInputsIfAbsent)
        else
            for _, player in players:GetPlayers() do
                local inputContexts = starterPlayer.PlayerModule.InputContexts:Clone()
                inputContexts.CharacterContext.Enabled = true
                inputContexts.CameraContext.Enabled = true
                inputContexts.Parent = player
            end

            players.PlayerAdded:Connect(_cloneInputs)
        end

        if userFlag4 then
            for _, player in players:GetPlayers() do
                v30.createPlayerControlState(player)
            end

            players.PlayerAdded:Connect(v30.createPlayerControlState)
        end

        if userFlag2 and userFlag5 then
            for _, player in players:GetPlayers() do
                AvatarAbilitiesInterface.get(player)
            end

            players.PlayerAdded:Connect(
                function(player: Player)
                    --[[
                      line: 324
                      upvalues:
                        AvatarAbilitiesInterface (ref, index: 1)
                    ]]
                    AvatarAbilitiesInterface.get(player)
                end
            )
        end

        if userFlag10 then
            runService:BindToAnimation(
                function(a75)
                    --[[
                      line: 330
                      upvalues:
                        players (copy, index: 1)
                        self (copy, index: 2)
                    ]]
                    for _, player in players:GetPlayers() do
                        self:ProcessInputs(player)
                    end
                end,
                Enum.StepFrequency.Hz60
            )
        else
            runService:BindToSimulation(
                function(a78)
                    --[[
                      line: 336
                      upvalues:
                        players (copy, index: 1)
                        self (copy, index: 2)
                    ]]
                    for _, player in players:GetPlayers() do
                        self:ProcessInputs(player)
                    end
                end,
                Enum.StepFrequency.Hz60
            )
        end
    else
        if userFlag4 then
            v30.watchForPlayerControlState(players.LocalPlayer)
        end

        if userFlag11 then
            runService.PreAnimation:Connect(
                function()
                    --[[
                      line: 348
                      upvalues:
                        self (copy, index: 1)
                    ]]
                    self:restoreSimulatedRotation()
                end
            )
        end

        runService:BindToRenderStep(
            "CameraInput",
            Enum.RenderPriority.Last.Value,
            function()
                --[[
                  line: 353
                  upvalues:
                    userFlag13 (copy, index: 1)
                    userFlag4 (copy, index: 2)
                    v30 (copy, index: 3)
                    players (copy, index: 4)
                    self (copy, index: 5)
                    userFlag2 (copy, index: 6)
                    _fireCustomInputs (copy, index: 7)
                    userFlag11 (copy, index: 8)
                    v11 (copy, index: 9)
                    v3 (ref,  index: 10)
                ]]
                if not userFlag13 then
                    if userFlag4 then
                        v30.writeInputToCS(players.LocalPlayer, self)
                    elseif userFlag2 then
                        v30.FireCustomInputs(players.LocalPlayer)
                    else
                        _fireCustomInputs(players.LocalPlayer)
                    end
                end

                if userFlag11
                    and v11.RotationType == Enum.RotationType.CameraRelative
                    and (not userFlag2 or not v3:isEnabled())
                then
                    self:applyRenderedRotation()
                end
            end
        )

        if userFlag10 then
            runService:BindToAnimation(
                function(a81)
                    --[[
                      line: 373
                      upvalues:
                        self (copy, index: 1)
                        players (copy, index: 2)
                    ]]
                    self:ProcessInputs(players.LocalPlayer)
                end,
                Enum.StepFrequency.Hz60
            )
        else
            runService:BindToSimulation(
                function(a82)
                    --[[
                      line: 377
                      upvalues:
                        self (copy, index: 1)
                        players (copy, index: 2)
                    ]]
                    self:ProcessInputs(players.LocalPlayer)
                end,
                Enum.StepFrequency.Hz60
            )
        end
    end

    if self.data and self.data.eventBus then
        self.data.isServerAuthority = true
        self.data.eventBus:publish("SERVER_AUTHORITY_CHANGED", true)
    end
end

local function NormalizeAngle(a84)
    --[[
      name: NormalizeAngle
      line: 389
    ]]
    local v85 = (a84 + 12.566370614359172) % math.tau

    if math.pi < v85 then
        v85 -= math.tau
    end

    return v85
end

local function AverageAngle(a87, a88)
    --[[
      name: AverageAngle
      line: 397
    ]]
    local v89 = ((a88 - a87) + 12.566370614359172) % math.tau

    if math.pi < v89 then
        v89 -= math.tau
    end

    local v90 = ((a87 + (v89 / 2)) + 12.566370614359172) % math.tau

    if math.pi < v90 then
        v90 -= math.tau
    end

    return v90
end

function Class.GetEstimatedVRTorsoFrame(self)
    --[[
      name: GetEstimatedVRTorsoFrame
      line: 402
      upvalues:
        vrService (copy, index: 1)
    ]]
    local userCFrame = vrService:GetUserCFrame(Enum.UserCFrame.Head)
    local _, v94 = userCFrame:ToEulerAnglesYXZ()
    local currentTorsoAngle = -v94

    if not vrService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand)
        or not vrService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)
    then
        self.currentTorsoAngle = currentTorsoAngle
    else
        local userCFrame2 = vrService:GetUserCFrame(Enum.UserCFrame.LeftHand)
        local userCFrame3 = vrService:GetUserCFrame(Enum.UserCFrame.RightHand)
        local displacement = userCFrame.Position - userCFrame2.Position
        local displacement2 = userCFrame.Position - userCFrame3.Position
        local v100 = -math.atan2(displacement.X, displacement.Z)
        local v101 = ((-math.atan2(displacement2.X, displacement2.Z) - v100) + 12.566370614359172) % math.tau

        if math.pi < v101 then
            v101 -= math.tau
        end

        local v102 = ((v100 + (v101 / 2)) + 12.566370614359172) % math.tau

        if math.pi < v102 then
            v102 -= math.tau
        end

        local v103 = ((currentTorsoAngle - self.currentTorsoAngle) + 12.566370614359172) % math.tau

        if math.pi < v103 then
            v103 -= math.tau
        end

        local v104 = ((v102 - self.currentTorsoAngle) + 12.566370614359172) % math.tau

        if math.pi < v104 then
            v104 -= math.tau
        end

        local v105 = -1.5707963267948966 < v104 and v104 < 1.5707963267948966
        local v106 = if not v105 then v103 else v104
        local v107 = math.min(v106, v103)
        local v108 = math.max(v106, v103)
        local v109 = 0

        if not (0 < v107) then
            if v108 < 0 then
                v109 = v108
            end
        else
            v109 = v107
        end

        self.currentTorsoAngle = v109 + self.currentTorsoAngle
    end

    return CFrame.new(userCFrame.Position) * CFrame.fromEulerAnglesYXZ(0, -self.currentTorsoAngle, 0)
end

function Class.GetActiveController(self)
    --[[
      name: GetActiveController
      line: 447
    ]]
    return self.activeController
end

function Class.UpdateAbilitiesControllers(self)
    --[[
      name: UpdateAbilitiesControllers
      line: 451
      upvalues:
        userInputService (copy, index: 1)
        ClickToMoveController (copy, index: 2)
        ClassicThumbstick (copy, index: 3)
        DynamicThumbstick (ref,  index: 4)
        v3 (ref,  index: 5)
        TouchJump (copy, index: 6)
        v35 (copy, index: 7)
        userFlag8 (copy, index: 8)
        userFlag9 (copy, index: 9)
        v36 (copy, index: 10)
        v37 (copy, index: 11)
    ]]
    local v112 = self.enabled
        and self.touchControlFrame
        and userInputService.PreferredInput == Enum.PreferredInput.Touch
        and (self.activeControlModule == ClickToMoveController
            or self.activeControlModule == ClassicThumbstick
            or self.activeControlModule == DynamicThumbstick)
    local v113 = v112 and not v3:isEnabled()
    local isEnabled = v112 and v3:isEnabled()

    if v113 then
        if not self.controllers[TouchJump] then
            self.controllers[TouchJump] = TouchJump.new(self.data)
        end

        self.touchJumpController = self.controllers[TouchJump]
        self.touchJumpController:Enable(true, self.touchControlFrame)
    elseif self.touchJumpController then
        if isEnabled then
            self.touchJumpController:Destroy()
            self.controllers[TouchJump] = nil
            self.touchJumpController = nil
        else
            self.touchJumpController:Enable(false)
        end
    end

    if isEnabled then
        if not self.controllers[v35] then
            self.controllers[v35] = v35.new(self.touchControlFrame)
        end

        self.touchAbilitiesController = self.controllers[v35]
        self.touchAbilitiesController:Enable(true)
    elseif self.touchAbilitiesController then
        if v113 then
            self.touchAbilitiesController:Destroy()
            self.controllers[v35] = nil
            self.touchAbilitiesController = nil
        else
            self.touchAbilitiesController:Enable(false)
        end
    end

    local isEnabled2 = self.enabled and userFlag8 and userFlag9 and v3:isEnabled()

    if isEnabled2 then
        if not self.abilitiesGui then
            self:CreateAbilitiesGuiContainer()
        end

        if self.abilitiesGui then
            if not self.controllers[v36] then
                self.controllers[v36] = v36.new(self.abilitiesFrame)
            end

            self.abilitiesOverflowController = self.controllers[v36]
            self.abilitiesOverflowController:Enable(true)

            if v37 then
                if not self.controllers[v37] then
                    self.controllers[v37] = v37.new(self.abilitiesGui)
                end

                self.abilitiesKeybindBarController = self.controllers[v37]
                self.abilitiesKeybindBarController:Enable(true)
            end

            self.abilitiesGui.Enabled = true
        end
    else
        if self.abilitiesOverflowController then
            self.abilitiesOverflowController:Enable(false)
        end

        if self.abilitiesKeybindBarController then
            self.abilitiesKeybindBarController:Enable(false)
        end

        if self.abilitiesGui then
            self.abilitiesGui.Enabled = false
        end
    end
end

function Class.UpdateActiveControlModuleEnabled(self)
    --[[
      name: UpdateActiveControlModuleEnabled
      line: 532
      upvalues:
        userFlag2 (copy, index: 1)
        v3 (ref,  index: 2)
        players (copy, index: 3)
        userInputService (copy, index: 4)
        ClickToMoveController (copy, index: 5)
        ClassicThumbstick (copy, index: 6)
        DynamicThumbstick (ref,  index: 7)
        TouchJump (copy, index: 8)
        guiService (copy, index: 9)
    ]]
    local v117 = function()
        --[[
          line: 534
          upvalues:
            userFlag2 (copy, index: 1)
            self (copy, index: 2)
            v3 (ref,  index: 3)
            players (copy, index: 4)
        ]]
        if userFlag2 then
            self.enabled = false
        end

        self.activeController:Enable(false)

        if userFlag2 then
            self:UpdateAbilitiesControllers()
        elseif self.touchJumpController then
            self.touchJumpController:Enable(false)
        end

        if self.moveFunction and (not userFlag2 or not v3:isEnabled()) then
            self.moveFunction(players.LocalPlayer, Vector3.new(0, 0, 0), true)
        end
    end

    local v118 = function()
        --[[
          line: 554
          upvalues:
            userFlag2 (copy, index: 1)
            self (copy, index: 2)
            userInputService (copy, index: 3)
            ClickToMoveController (copy, index: 4)
            ClassicThumbstick (copy, index: 5)
            DynamicThumbstick (ref,  index: 6)
            TouchJump (copy, index: 7)
            players (copy, index: 8)
        ]]
        local v119, v120 = false, false

        if userFlag2 then
            self.enabled = true
            self:UpdateAbilitiesControllers()
        elseif self.touchControlFrame then
            if userInputService.PreferredInput ~= Enum.PreferredInput.Touch then
                v120 = true
            elseif self.activeControlModule == ClickToMoveController then
                v119 = true
            elseif self.activeControlModule == ClassicThumbstick then
                v119 = true
            elseif self.activeControlModule ~= DynamicThumbstick then
                v120 = true
            else
                v119 = true
            end
        else
            v120 = true
        end

        if v119 then
            if not self.controllers[TouchJump] then
                self.controllers[TouchJump] = TouchJump.new(self.data)
            end

            self.touchJumpController = self.controllers[TouchJump]
            self.touchJumpController:Enable(true, self.touchControlFrame)
        end

        if v120 and self.touchJumpController then
            self.touchJumpController:Enable(false)
        end

        if self.activeControlModule == ClickToMoveController then
            self.activeController:Enable(true, players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, self.touchJumpController)
            return
        end

        if self.touchControlFrame then
            self.activeController:Enable(true, self.touchControlFrame)
            return
        end

        self.activeController:Enable(true)
    end

    if not self.activeController then
        return
    end

    if not self.controlsEnabled then
        v117()
        return
    end

    if guiService.TouchControlsEnabled
        or userInputService.PreferredInput ~= Enum.PreferredInput.Touch
        or self.activeControlModule ~= ClickToMoveController
            and self.activeControlModule ~= ClassicThumbstick
            and self.activeControlModule ~= DynamicThumbstick
    then
        v118()
        return
    end

    v117()
end

function Class.Enable(self, controlsEnabled)
    --[[
      name: Enable
      line: 627
      upvalues:
        userFlag13 (copy, index: 1)
    ]]
    if userFlag13 then
        warn("ControlModule:Enable() and ControlModule:Disable() are deprecated and will be removed soon; set require(\"@rbx/PlayerModule\").ControlModule.Enabled instead")
        return
    end

    if controlsEnabled == nil then
        controlsEnabled = true
    end

    if self.controlsEnabled == controlsEnabled then
        return
    end

    self.controlsEnabled = controlsEnabled

    if not self.activeController then
        return
    end

    self:UpdateActiveControlModuleEnabled()
end

function Class.Disable(self)
    --[[
      name: Disable
      line: 650
    ]]
    self:Enable(false)
end

function Class.SelectComputerMovementModule(self)
    --[[
      name: SelectComputerMovementModule
      line: 655
      upvalues:
        userFlag7 (copy, index: 1)
        userInputService (copy, index: 2)
        ActionController (copy, index: 3)
        players (copy, index: 4)
        v11 (copy, index: 5)
        ClickToMoveController (copy, index: 6)
        v41 (copy, index: 7)
    ]]
    local v125
    local isMicroGamepad = false

    if userFlag7 then
        pcall(
            function()
                --[[
                  line: 658
                  upvalues:
                    isMicroGamepad (ref,  index: 1)
                    userInputService (copy, index: 2)
                ]]
                isMicroGamepad = userInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
            end
        )
    end

    if userInputService.PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse
        and userInputService.PreferredInput ~= Enum.PreferredInput.Gamepad
    then
        if not isMicroGamepad then
            return nil, false
        end
    end

    local devComputerMovementMode = players.LocalPlayer.DevComputerMovementMode

    if devComputerMovementMode ~= Enum.DevComputerMovementMode.UserChoice then
        v125 = v41[devComputerMovementMode]

        if not v125 and devComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
            warn("No character control module is associated with DevComputerMovementMode ", devComputerMovementMode)
        end
    else
        v125 = if v11.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then ClickToMoveController else ActionController
    end

    if v125 then
        return v125, true
    end

    if devComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
        return nil, true
    end

    return nil, false
end

function Class.SelectTouchModule(self)
    --[[
      name: SelectTouchModule
      line: 704
      upvalues:
        players (copy, index: 1)
        v41 (copy, index: 2)
        v11 (copy, index: 3)
    ]]
    local v129
    local devTouchMovementMode = players.LocalPlayer.DevTouchMovementMode

    if devTouchMovementMode ~= Enum.DevTouchMovementMode.UserChoice then
        if devTouchMovementMode == Enum.DevTouchMovementMode.Scriptable then
            return nil, true
        end

        v129 = v41[devTouchMovementMode]
    else
        v129 = v41[v11.TouchMovementMode]
    end

    return v129, true
end

function Class.calculateRawMoveVector(self, a132, a133)
    --[[
      name: calculateRawMoveVector
      line: 717
      upvalues:
        workspace2 (copy, index: 1)
        vrService (copy, index: 2)
        cameraRotationAction (copy, index: 3)
    ]]
    local camera = workspace2.CurrentCamera
    if not camera then
        return a133
    end

    local v135 = camera.CFrame

    if vrService.VREnabled and a132.RootPart then
        local estimatedVrTorsoFrame = self:GetEstimatedVRTorsoFrame()
        v135 = if (camera.Focus.Position - v135.Position).Magnitude < 3 then v135 * estimatedVrTorsoFrame else camera.CFrame * (estimatedVrTorsoFrame.Rotation + (estimatedVrTorsoFrame.Position * camera.HeadScale))
    end

    local state = a132:GetState()

    if state ~= Enum.HumanoidStateType.Swimming then
        local v138, v139
        local _, _, _, v143, v144, v145, _, _, v148, _, _, v151 = v135:GetComponents()

        if not (v148 < 1) or not (-1 < v148) then
            v138 = -v144 * math.sign(v148)
            v139 = v143
        else
            v139, v138 = v151, v145
        end

        local v152 = math.sqrt((v139 * v139) + (v138 * v138))

        return (Vector3.new((v139 * a133.X + (v138 * a133.Z)) / v152, 0, (v139 * a133.Z - (v138 * a133.X)) / v152))
    end

    if not vrService.VREnabled then
        return v135:VectorToWorldSpace(a133)
    end

    local vector3 = Vector3.new(a133.X, 0, a133.Z)

    if vector3.Magnitude < 0.01 then
        return Vector3.new(0, 0, 0)
    end

    local v154 = 0

    if cameraRotationAction and cameraRotationAction.Enabled then
        v154 = -cameraRotationAction:GetState().Y / 2.31
    end

    local v155 = math.atan2(-vector3.X, -vector3.Z)
    local _, v157 = v135:ToEulerAnglesYXZ()
    local v158 = v155 + v157
    local v159 = CFrame.fromEulerAnglesYXZ(v154, v158, 0)

    return v159.LookVector
end

function Class.initialize(self, data)
    --[[
      name: initialize
      line: 778
      upvalues:
        userFlag12 (copy, index: 1)
        ActionController (copy, index: 2)
        userFlag2 (copy, index: 3)
        v31 (copy, index: 4)
    ]]
    self.data = data
    self:UpdateMovementMode()

    if not userFlag12 then
        ActionController.initializeActions(self.data)
    end

    if userFlag2 then
        v31.setupSlotActions(self.data.engineInterface.player, self.data.isServerAuthority, self.data.eventBus)
    end
end

function Class.Update(self, a163, a164)
    --[[
      name: Update
      line: 791
      upvalues:
        userFlag12 (copy, index: 1)
        userFlag13 (copy, index: 2)
        ActionController (copy, index: 3)
        vrService (copy, index: 4)
    ]]
    assert(a163.engineInterface.player)
    local controlModule = a163.controlModule
    local controlModule2 = a163.playerModule.ControlModule
    local engineInterface = a163.engineInterface

    if userFlag12 then
        local humanoid = engineInterface.humanoid

        if engineInterface.characterChanged then
            self:OnCharacterChanged(humanoid)
        end

        if not userFlag13 then
            if not humanoid then
                return
            end
        end
    else
        assert(engineInterface.character)

        if not userFlag13 then
            if not self.humanoid then
                return
            end
        end
    end

    local enabled = controlModule2.Enabled

    if userFlag13 then
        controlModule.enabled = enabled

        if enabled == self.controlsEnabled then
            if not enabled then
                return
            end
        else
            self.controlsEnabled = enabled
            self:UpdateActiveControlModuleEnabled()
        end
    end

    repeat
        if not enabled then
            controlModule.isJumping = false
            controlModule.moveVector = Vector2.new()
            controlModule.worldMoveVector = Vector3.new()
            ActionController.update(a163)
            self.inputMoveVector = Vector3.new()

            if self.vehicleController then
                self.vehicleController:Update(Vector3.new(), true)
            end

            self:characterMove(a163)

            return
        end

        if userFlag13 and not self.humanoid then
            return
        end

        ActionController.initializeActions(a163)

        if userFlag13 then
            if not controlModule.actions.MoveAction then
                break
            end

            if not controlModule.actions.JumpAction then
                break
            end
        end

        if self.activeController and self.activeController.enabled and self.humanoid then
            ActionController.update(a163)
            local clickToMoveController = self:GetClickToMoveController()
            clickToMoveController:Update(a163, a164)
            local v171 = Vector3.new(controlModule.moveVector.X, 0, -controlModule.moveVector.Y)

            if self.vehicleController then
                local v172
                v171, v172 = self.vehicleController:Update(v171, true)
                _ = v172
            end

            local v173 = self:calculateRawMoveVector(self.humanoid, v171)
            self.inputMoveVector = v173

            if vrService.VREnabled then
                v173 = self:updateVRMoveVector(v173)
            end

            controlModule.worldMoveVector = v173
            self:characterMove(a163)
        end

        return
    until true
end

function Class.characterMove(self, a175)
    --[[
      name: characterMove
      line: 882
      upvalues:
        userFlag13 (copy, index: 1)
        userFlag4 (copy, index: 2)
        userFlag2 (copy, index: 3)
        v3 (ref,  index: 4)
        v30 (copy, index: 5)
        players (copy, index: 6)
        userFlag6 (copy, index: 7)
    ]]
    if userFlag13 and not self.humanoid then
        return
    end

    local controlModule = a175.controlModule

    if userFlag4 then
        if not a175.isServerAuthority then
            if not userFlag2 or not v3:isEnabled() then
                self.moveFunction(players.LocalPlayer, controlModule.worldMoveVector, false)
                self.humanoid.Jump = controlModule.isJumping

                return
            end

            if not userFlag13 then
                v30.writeInputToCS(players.LocalPlayer, self)
            end
        end
    elseif (not userFlag6 or not a175.isServerAuthority) and (not userFlag2 or not v3:isEnabled()) then
        self.moveFunction(players.LocalPlayer, controlModule.worldMoveVector, false)
        self.humanoid.Jump = controlModule.isJumping
    end
end

function Class.updateVRMoveVector(self, a178)
    --[[
      name: updateVRMoveVector
      line: 912
      upvalues:
        userFlag (copy, index: 1)
        v40 (copy, index: 2)
        vrService (copy, index: 3)
    ]]
    local camera = workspace.CurrentCamera
    local displacement = camera.Focus.Position - camera.CFrame.Position
    local v181 = if userFlag then v40.inFirstPerson else displacement.Magnitude < 5

    if a178.Magnitude ~= 0
        or not v181
        or not vrService.AvatarGestures
        or not self.humanoid
        or self.humanoid.Sit
    then
        return a178
    end

    local userCFrame = vrService:GetUserCFrame(Enum.UserCFrame.Head)
    local v183 = userCFrame.Rotation + userCFrame.Position * camera.HeadScale
    local y = -0.7 * self.humanoid.RootPart.Size.Y / 2
    local v185 = (camera.CFrame * v183 * CFrame.new(0, y, 0)).Position - self.humanoid.RootPart.CFrame.Position
    local vector3 = Vector3.new(v185.x, 0, v185.z)

    if userFlag then
        local distance = (camera.Focus.Position - camera.CFrame.Position).Magnitude

        if math.max(4 * camera.HeadScale, 1) < distance then
            return a178
        end
    end

    return vector3
end

function Class.OnHumanoidSeated(self, a189, a190)
    --[[
      name: OnHumanoidSeated
      line: 962
    ]]
    if a189 then
        if a190 and a190:IsA("VehicleSeat") then
            if not self.vehicleController then
                self.vehicleController = self.vehicleController.new()
            end

            self.vehicleController:Enable(true, a190)
        end
    elseif self.vehicleController then
        self.vehicleController:Enable(false, a190)
    end
end

if userFlag12 then
    function Class.OnCharacterChanged(self, humanoid)
        --[[
          name: OnCharacterChanged
          line: 978
        ]]
        self.humanoid = humanoid
        self:UpdateMovementMode()

        if not humanoid then
            return
        end

        if self.humanoidSeatedConn then
            self.humanoidSeatedConn:Disconnect()
            self.humanoidSeatedConn = nil
        end

        self.humanoidSeatedConn = humanoid.Seated:Connect(
            function(a193, a194)
                --[[
                  line: 989
                  upvalues:
                    self (copy, index: 1)
                ]]
                self:OnHumanoidSeated(a193, a194)
            end
        )
    end
else
    function Class.OnCharacterAdded(self, a196)
        --[[
          name: OnCharacterAdded
          line: 994
        ]]
        self.humanoid = a196:FindFirstChildOfClass("Humanoid")

        while not self.humanoid do
            a196.ChildAdded:wait()
            self.humanoid = a196:FindFirstChildOfClass("Humanoid")
        end

        if self.humanoidSeatedConn then
            self.humanoidSeatedConn:Disconnect()
            self.humanoidSeatedConn = nil
        end

        self.humanoidSeatedConn = self.humanoid.Seated:Connect(
            function(a197, a198)
                --[[
                  line: 1005
                  upvalues:
                    self (copy, index: 1)
                ]]
                self:OnHumanoidSeated(a197, a198)
            end
        )
        self:UpdateMovementMode()
    end

    function Class.OnCharacterRemoving(self, a200)
        --[[
          name: OnCharacterRemoving
          line: 1012
        ]]
        self.humanoid = nil
        self:UpdateMovementMode()
    end
end

function Class.UpdateTouchGuiVisibility(self)
    --[[
      name: UpdateTouchGuiVisibility
      line: 1019
      upvalues:
        guiService (copy, index: 1)
        userInputService (copy, index: 2)
    ]]
    local isTouch = self.humanoid
        and guiService.TouchControlsEnabled
        and userInputService.PreferredInput == Enum.PreferredInput.Touch

    if isTouch and not self.touchGui then
        self:CreateTouchGuiContainer()
    end

    if self.touchGui then
        self.touchGui.Enabled = not not isTouch
    end
end

function Class.SwitchToController(self, activeControlModule)
    --[[
      name: SwitchToController
      line: 1040
    ]]
    if not activeControlModule then
        if self.activeController then
            self.activeController:Enable(false)
        end

        self.activeController = nil
        self.activeControlModule = nil

        return
    end

    if not self.controllers[activeControlModule] then
        self.controllers[activeControlModule] = activeControlModule.new(self.data)
    end

    if self.activeController ~= self.controllers[activeControlModule] then
        if self.activeController then
            self.activeController:Enable(false)
        end

        self.activeController = self.controllers[activeControlModule]
        self.activeControlModule = activeControlModule
        self:UpdateActiveControlModuleEnabled()
    end
end

function Class.UpdateMovementMode(self)
    --[[
      name: UpdateMovementMode
      line: 1080
      upvalues:
        userInputService (copy, index: 1)
    ]]
    self:UpdateTouchGuiVisibility()

    if userInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        self:SwitchToController((self:SelectComputerMovementModule()))
    else
        local v206, v207 = self:SelectTouchModule()

        if v207 and self.touchControlFrame then
            self:SwitchToController(v206)
        end
    end
end

function Class.CreateTouchGuiContainer(self)
    --[[
      name: CreateTouchGuiContainer
      line: 1096
      upvalues:
        userFlag2 (copy, index: 1)
        userFlag9 (copy, index: 2)
    ]]
    if not self.playerGui then
        return
    end

    if self.touchGui then
        self.touchGui:Destroy()
    end

    self.touchGui = Instance.new("ScreenGui")
    self.touchGui.Name = "TouchGui"
    self.touchGui.ResetOnSpawn = false
    self.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    if userFlag2 and userFlag9 then
        self.touchGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    end

    self.touchGui.ClipToDeviceSafeArea = false
    self.touchControlFrame = Instance.new("Frame")
    self.touchControlFrame.Name = "TouchControlFrame"
    self.touchControlFrame.Size = UDim2.fromScale(1, 1)
    self.touchControlFrame.BackgroundTransparency = 1
    self.touchControlFrame.Parent = self.touchGui
    self.touchGui.Parent = self.playerGui
end

function Class.CreateAbilitiesGuiContainer(self)
    --[[
      name: CreateAbilitiesGuiContainer
      line: 1127
    ]]
    if not self.playerGui then
        return
    end

    if self.abilitiesGui then
        self.abilitiesGui:Destroy()
    end

    self.abilitiesGui = Instance.new("ScreenGui")
    self.abilitiesGui.Name = "AbilitiesGui"
    self.abilitiesGui.ResetOnSpawn = false
    self.abilitiesGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    self.abilitiesGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    self.abilitiesGui.ClipToDeviceSafeArea = false
    self.abilitiesFrame = Instance.new("Frame")
    self.abilitiesFrame.Name = "AbilitiesFrame"
    self.abilitiesFrame.Size = UDim2.fromScale(1, 1)
    self.abilitiesFrame.BackgroundTransparency = 1
    self.abilitiesFrame.Parent = self.abilitiesGui
    self.abilitiesGui.Parent = self.playerGui
end

function Class.GetClickToMoveController(self)
    --[[
      name: GetClickToMoveController
      line: 1152
      upvalues:
        ClickToMoveController (copy, index: 1)
    ]]
    if not self.controllers[ClickToMoveController] then
        self.controllers[ClickToMoveController] = ClickToMoveController.new()
    end

    return self.controllers[ClickToMoveController]
end

function Class.ProcessInputs(self, a212)
    --[[
      name: ProcessInputs
      line: 1159
      upvalues:
        userFlag2 (copy, index: 1)
        AvatarAbilitiesInterface (ref,  index: 2)
        userFlag4 (copy, index: 3)
        v30 (copy, index: 4)
    ]]
    if userFlag2 then
        local v213 = AvatarAbilitiesInterface.get(a212)

        if not v213:isEnabled() then
            if userFlag4 then
                v30.processPCSInputs(a212)
                return
            end

            v30.SendInputToHumanoidForServerAuth(a212)
        end
    else
        if userFlag4 then
            v30.processPCSInputs(a212)
            return
        end

        local character = a212.Character
        if character == nil then
            return
        end

        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid == nil then
            return
        end

        local inputContexts = a212:FindFirstChild("InputContexts")
        if inputContexts == nil then
            return
        end

        local characterContext = inputContexts:FindFirstChild("CharacterContext")
        if characterContext == nil then
            return
        end

        local moveAction = characterContext.MoveAction
        local rotationAction = characterContext.RotationAction
        local jumpAction = characterContext.JumpAction

        local function isValidInput2D(a222)
            --[[
              name: isValidInput2D
              line: 1195
            ]]
            return not (a222.X ~= a222.X
                or a222.Y ~= a222.Y
                or a222.X == math.huge
                or (a222.Y == math.huge))
        end

        local function isValidInput3D(a224)
            --[[
              name: isValidInput3D
              line: 1204
            ]]
            return not (a224.X ~= a224.X
                or a224.Y ~= a224.Y
                or a224.Z ~= a224.Z
                or a224.X == math.huge
                or a224.Y == math.huge
                or (a224.Z == math.huge))
        end

        local v225 = if moveAction ~= nil then moveAction:GetState() else Vector2.new(0, 0)
        local v226 = a212:GetCameraState().CFrame.LookVector

        if v225.X == v225.X
            and v225.Y == v225.Y
            and v225.X ~= math.huge
            and v225.Y ~= math.huge
            and v226.X == v226.X
            and v226.Y == v226.Y
            and v226.Z == v226.Z
            and v226.X ~= math.huge
            and v226.Y ~= math.huge
            and v226.Z ~= math.huge
            and 0 < v226.Magnitude
        then
            local state = humanoid:GetState()

            if state ~= Enum.HumanoidStateType.Swimming then
                v226 = Vector3.new(v226.X, 0, v226.Z).Unit
            end

            local unit = v226:Cross(Vector3.new(0, 1, 0)).Unit
            humanoid:Move(v226 * v225.Y + (unit * v225.X))

            if rotationAction:GetState() then
                humanoid.AutoRotate = false

                if humanoid.SeatPart == nil
                    and humanoid.RootPart ~= nil
                    and not humanoid.Sit
                    and not humanoid.RootPart:IsGrounded()
                then
                    humanoid.RootPart.CFrame = CFrame.new(humanoid.RootPart.CFrame.Position, humanoid.RootPart.CFrame.Position + v226)
                end
            else
                humanoid.AutoRotate = true
            end
        end

        humanoid.Jump = if jumpAction ~= nil then jumpAction:GetState() else false
    end
end

if runService:IsClient() then
    local newClass = Class.new
    return newClass()
end

return Class