local vrService = game:GetService("VRService")
local lighting = game:GetService("Lighting")
local runService = game:GetService("RunService")
local v4 = UserSettings():GetService("UserGameSettings")
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local ZoomController = require(script.Parent:WaitForChild("ZoomController"))
local inputContexts = script.Parent.Parent:WaitForChild("InputContexts")
local cameraContext = inputContexts:WaitForChild("CameraContext")
local cameraGamepadResetAction = cameraContext:WaitForChild("CameraGamepadResetAction")
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local v11 = setmetatable({}, BaseCamera)
v11.__index = v11

function v11.new()
    --[[
      name: new
      line: 34
      upvalues:
        BaseCamera (copy, index: 1)
        v11 (copy, index: 2)
        cameraGamepadResetAction (copy, index: 3)
    ]]
    local v12 = setmetatable(BaseCamera.new(), v11)
    v12.gamepadZoomLevels = {0, 7}
    v12.headScale = 1
    v12:SetCameraToSubjectDistance(7)
    v12.VRFadeResetTimer = 0
    v12.VREdgeBlurTimer = 0
    v12.needsReset = true
    v12.recentered = false
    v12.gamepadResetConnection = cameraGamepadResetAction.Pressed:Connect(
        function()
            --[[
              line: 53
              upvalues:
                v12 (copy, index: 1)
            ]]
            v12:GamepadReset()
        end
    )
    v12:Reset()

    return v12
end

function v11.Reset(self)
    --[[
      name: Reset
      line: 63
    ]]
    self.stepRotateTimeout = 0
end

function v11.GetModuleName(a14)
    --[[
      name: GetModuleName
      line: 67
    ]]
    return "VRBaseCamera"
end

function v11.GamepadZoomPress(a15)
    --[[
      name: GamepadZoomPress
      line: 71
      upvalues:
        BaseCamera (copy, index: 1)
    ]]
    BaseCamera.GamepadZoomPress(a15)
    a15:GamepadReset()
    a15:ResetZoom()
end

function v11.GamepadReset(self)
    --[[
      name: GamepadReset
      line: 79
    ]]
    self.stepRotateTimeout = 0
    self.needsReset = true
end

function v11.ResetZoom(a17)
    --[[
      name: ResetZoom
      line: 84
      upvalues:
        ZoomController (copy, index: 1)
    ]]
    ZoomController.SetZoomParameters(a17.currentSubjectDistance, 0)
    ZoomController.ReleaseSpring()
end

function v11.OnEnabledChanged(a18)
    --[[
      name: OnEnabledChanged
      line: 89
      upvalues:
        BaseCamera (copy, index: 1)
        cameraGamepadResetAction (copy, index: 2)
        vrService (copy, index: 3)
        lighting (copy, index: 4)
    ]]
    BaseCamera.OnEnabledChanged(a18)

    if a18.enabled then
        cameraGamepadResetAction.Enabled = true
        a18.thirdPersonOptionChanged = vrService:GetPropertyChangedSignal("ThirdPersonFollowCamEnabled"):Connect(
            function()
                --[[
                  line: 97
                  upvalues:
                    a18 (copy, index: 1)
                ]]
                a18:Reset()
            end
        )

        a18.vrRecentered = vrService.UserCFrameChanged:Connect(
            function(type: Enum.UserCFrame, value: CFrame)
                --[[
                  line: 101
                  upvalues:
                    a18 (copy, index: 1)
                ]]
                if type == Enum.UserCFrame.Floor then
                    a18.recentered = true
                end
            end
        )

        return
    end

    if a18.inFirstPerson then
        a18:GamepadZoomPress()
    end

    if a18.thirdPersonOptionChanged then
        a18.thirdPersonOptionChanged:Disconnect()
        a18.thirdPersonOptionChanged = nil
    end

    if a18.vrRecentered then
        a18.vrRecentered:Disconnect()
        a18.vrRecentered = nil
    end

    if a18.cameraHeadScaleChangedConn then
        a18.cameraHeadScaleChangedConn:Disconnect()
        a18.cameraHeadScaleChangedConn = nil
    end

    cameraGamepadResetAction.Enabled = false

    if const vrFade = lighting:FindFirstChild("VRFade") then
        vrFade.Brightness = 0
    end
end

function v11.OnCurrentCameraChanged(a22)
    --[[
      name: OnCurrentCameraChanged
      line: 138
      upvalues:
        BaseCamera (copy, index: 1)
    ]]
    BaseCamera.OnCurrentCameraChanged(a22)

    if a22.cameraHeadScaleChangedConn then
        a22.cameraHeadScaleChangedConn:Disconnect()
        a22.cameraHeadScaleChangedConn = nil
    end

    if const camera = workspace.CurrentCamera then
        a22.cameraHeadScaleChangedConn = camera:GetPropertyChangedSignal("HeadScale"):Connect(
            function()
                --[[
                  line: 150
                  upvalues:
                    a22 (copy, index: 1)
                ]]
                a22:OnHeadScaleChanged()
            end
        )
        a22:OnHeadScaleChanged()
    end
end

function v11.OnHeadScaleChanged(a24)
    --[[
      name: OnHeadScaleChanged
      line: 157
    ]]
    local camera = workspace.CurrentCamera
    local headScale = camera.HeadScale

    for gamepadZoomLevelKey, gamepadZoomLevel in a24.gamepadZoomLevels do
        a24.gamepadZoomLevels[gamepadZoomLevelKey] = gamepadZoomLevel * headScale / a24.headScale
    end

    a24:SetCameraToSubjectDistance(a24:GetCameraToSubjectDistance() * headScale / a24.headScale)
    a24.headScale = headScale
end

function v11.GetVRFocus(a29, a30, a31)
    --[[
      name: GetVRFocus
      line: 172
    ]]
    local v32 = a29.lastCameraFocus or a30
    a29.cameraTranslationConstraints = Vector3.new(a29.cameraTranslationConstraints.x, math.min(1, a29.cameraTranslationConstraints.y + a31), a29.cameraTranslationConstraints.z)
    local vector3 = Vector3.new(0, a29:GetCameraHeight(), 0)

    return (CFrame.new(Vector3.new(a30.x, v32.y, a30.z):Lerp(a30 + vector3, a29.cameraTranslationConstraints.y)))
end

function v11.StartFadeFromBlack(a34)
    --[[
      name: StartFadeFromBlack
      line: 191
      upvalues:
        v4 (copy, index: 1)
        lighting (copy, index: 2)
    ]]
    if v4.VignetteEnabled == false then
        return
    end

    local vrFade = lighting:FindFirstChild("VRFade")
    if not vrFade then
        vrFade = Instance.new("ColorCorrectionEffect")
        vrFade.Name = "VRFade"
        vrFade.Parent = lighting
    end

    vrFade.Brightness = -1
    a34.VRFadeResetTimer = 0.1
end

function v11.UpdateFadeFromBlack(a36, a37)
    --[[
      name: UpdateFadeFromBlack
      line: 206
      upvalues:
        lighting (copy, index: 1)
    ]]
    local vrFade = lighting:FindFirstChild("VRFade")

    if not (0 < a36.VRFadeResetTimer) then
        if vrFade then
            vrFade.Brightness = 0
        end
    else
        a36.VRFadeResetTimer = math.max(a36.VRFadeResetTimer - a37, 0)

        if vrFade and vrFade.Brightness < 0 then
            vrFade.Brightness = math.min(vrFade.Brightness + (a37 * 10), 0)
        end
    end
end

function v11.StartVREdgeBlur(a39, a40, a41)
    --[[
      name: StartVREdgeBlur
      line: 221
      upvalues:
        v4 (copy, index: 1)
        runService (copy, index: 2)
        vrService (copy, index: 3)
    ]]
    if not a41 and v4.VignetteEnabled == false then
        return
    end

    local instance = workspace.CurrentCamera:FindFirstChild("VRBlurPart")
    if not instance then
        local vrBlurPart = Instance.new("Part")
        vrBlurPart.Name = "VRBlurPart"
        local camera = workspace.CurrentCamera
        vrBlurPart.Parent = camera
        vrBlurPart.CanTouch = false
        vrBlurPart.CanCollide = false
        vrBlurPart.CanQuery = false
        vrBlurPart.Anchored = true
        vrBlurPart.Size = Vector3.new(0.4399999976158142, 0.4699999988079071, 1)
        vrBlurPart.Transparency = 1
        vrBlurPart.CastShadow = false

        runService.RenderStepped:Connect(
            function(deltaTime: number)
                --[[
                  line: 241
                  upvalues:
                    vrService (copy, index: 1)
                    vrBlurPart (ref,  index: 2)
                ]]
                local userCFrame = vrService:GetUserCFrame(Enum.UserCFrame.Head)
                local v47 = workspace.CurrentCamera.CFrame * (CFrame.new(userCFrame.Position * workspace.CurrentCamera.HeadScale) * (userCFrame - userCFrame.Position))
                vrBlurPart.CFrame = v47 * CFrame.Angles(0, math.pi, 0) + (v47.LookVector * (1.05 * workspace.CurrentCamera.HeadScale))
                vrBlurPart.Size = Vector3.new(0.4399999976158142, 0.4699999988079071, 1) * workspace.CurrentCamera.HeadScale
            end
        )

        instance = vrBlurPart
    end

    local v48 = a40.PlayerGui:FindFirstChild("VRBlurScreen")
    local v49 = nil

    if v48 then
        v49 = v48:FindFirstChild("VRBlur")
    end

    if not v49 then
        v48 = v48 or Instance.new("SurfaceGui")
        v48.Name = "VRBlurScreen"
        v48.Parent = a40.PlayerGui
        v48.Adornee = instance
        v49 = Instance.new("ImageLabel")
        v49.Name = "VRBlur"
        v49.Parent = v48
        v49.Image = "rbxasset://textures/ui/VR/edgeBlur.png"
        v49.AnchorPoint = Vector2.new(0.5, 0.5)
        v49.Position = UDim2.fromScale(0.5, 0.5)
        local v50 = workspace.CurrentCamera.ViewportSize.X * 2.3 / 512
        local v51 = workspace.CurrentCamera.ViewportSize.Y * 2.3 / 512
        v49.Size = UDim2.fromScale(v50, v51)
        v49.BackgroundTransparency = 1
        v49.Active = true
        v49.ScaleType = Enum.ScaleType.Stretch
    end

    v49.Visible = true
    v49.ImageTransparency = 0
    a39.VREdgeBlurTimer = 0.14
end

function v11.UpdateEdgeBlur(a52, a53, a54)
    --[[
      name: UpdateEdgeBlur
      line: 295
    ]]
    local vrBlurScreen = a53.PlayerGui:FindFirstChild("VRBlurScreen")
    local vrBlur = nil

    if vrBlurScreen then
        vrBlur = vrBlurScreen:FindFirstChild("VRBlur")
    end

    if vrBlur then
        if not (0 < a52.VREdgeBlurTimer) then
            vrBlur.Visible = false
        else
            a52.VREdgeBlurTimer -= a54
            vrBlur.ImageTransparency = 1 - (math.clamp(a52.VREdgeBlurTimer, 0.01, 0.14) * 7.142857142857142)
        end
    end
end

function v11.GetCameraHeight(a57)
    --[[
      name: GetCameraHeight
      line: 315
    ]]
    if not a57.inFirstPerson then
        return 0.25881904510252074 * a57.currentSubjectDistance
    end

    return 0
end

function v11.GetSubjectCFrame(a58)
    --[[
      name: GetSubjectCFrame
      line: 322
      upvalues:
        BaseCamera (copy, index: 1)
    ]]
    local v59 = BaseCamera.GetSubjectCFrame(a58)
    local v60 = workspace.CurrentCamera
    v60 = v60 and v60.CameraSubject

    if not v60 then
        return v59
    end

    if v60:IsA("Humanoid") then
        local state = v60:GetState()

        if state == Enum.HumanoidStateType.Dead and v60 == a58.lastSubject then
            v59 = a58.lastSubjectCFrame
        end
    end

    if v59 then
        a58.lastSubjectCFrame = v59
    end

    return v59
end

function v11.GetSubjectPosition(a62)
    --[[
      name: GetSubjectPosition
      line: 348
      upvalues:
        BaseCamera (copy, index: 1)
    ]]
    local v63 = BaseCamera.GetSubjectPosition(a62)
    local v64 = game.Workspace.CurrentCamera
    v64 = v64 and v64.CameraSubject

    if not v64 then
        return nil
    end

    if v64:IsA("Humanoid") then
        local state = v64:GetState()

        if state == Enum.HumanoidStateType.Dead and v64 == a62.lastSubject then
            v63 = a62.lastSubjectPosition
        end
    elseif v64:IsA("VehicleSeat") then
        v63 = v64.CFrame.Position + v64.CFrame:vectorToWorldSpace(Vector3.new(0, 4, 0))
    end

    a62.lastSubjectPosition = v63

    return v63
end

function v11.getRotation(a66, a67)
    --[[
      name: getRotation
      line: 377
      upvalues:
        CameraInput (copy, index: 1)
        v4 (copy, index: 2)
    ]]
    local rotation = CameraInput.getRotation(a67)

    if v4.VRSmoothRotationEnabled then
        return rotation.X
    end

    if not (0.03 < math.abs(rotation.X)) then
        if math.abs(rotation.X) < 0.02 then
            a66.stepRotateTimeout = 0
        end
    else
        if 0 < a66.stepRotateTimeout then
            a66.stepRotateTimeout -= a67
        end

        if a66.stepRotateTimeout <= 0 then
            local v69 = 1

            if rotation.X < 0 then
                v69 = -1
            end

            local v70 = v69 * 0.5235987755982988
            a66:StartFadeFromBlack()
            a66.stepRotateTimeout = 0.25

            return v70
        end
    end

    return 0
end

function v11.HandleSubjectDistance(a71, a72)
    --[[
      name: HandleSubjectDistance
      line: 411
    ]]
    if a72 and a72.IsInFirstPerson and a72:IsInFirstPerson() then
        a71:SetCameraToSubjectDistance(0)
    end
end

return v11