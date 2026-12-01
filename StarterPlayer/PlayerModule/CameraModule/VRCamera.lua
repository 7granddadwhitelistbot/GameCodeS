local players = game:GetService("Players")
local vrService = game:GetService("VRService")
local VRCameraTeleportDetector = require(script.Parent:WaitForChild("VRCameraTeleportDetector"))
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local v5 = CommonUtils.get("FlagUtil")
local userFlag = v5.getUserFlag("UserVRRecenterOnExternalTeleport")
local userFlag2 = v5.getUserFlag("UserVRSkipOcclusionInFirstPerson")
local userFlag3 = v5.getUserFlag("UserFixVRImmersionAutoRotate")
local VRBaseCamera = require(script.Parent:WaitForChild("VRBaseCamera"))
local v10 = setmetatable({}, VRBaseCamera)
v10.__index = v10

function v10.new()
    --[[
      name: new
      line: 34
      upvalues:
        VRBaseCamera (copy, index: 1)
        v10 (copy, index: 2)
    ]]
    local v11 = setmetatable(VRBaseCamera.new(), v10)
    v11.lastUpdate = tick()
    v11.focusOffset = CFrame.new()
    v11:Reset()
    v11.controlModule = require(script.Parent.Parent:WaitForChild("ControlModule"))
    v11.savedAutoRotate = true
    v11.autoRotateOverridden = false

    return v11
end

function v10.Reset(self)
    --[[
      name: Reset
      line: 48
      upvalues:
        VRBaseCamera (copy, index: 1)
    ]]
    self.needsReset = true
    self.needsBlackout = true
    self.motionDetTime = 0
    self.blackOutTimer = 0
    self.lastCameraResetPosition = nil
    VRBaseCamera.Reset(self)
end

function v10.Update(a13, a14: number)
    --[[
      name: Update
      line: 57
      upvalues:
        players (copy, index: 1)
        userFlag2 (copy, index: 2)
        vrService (copy, index: 3)
    ]]
    local camera = workspace.CurrentCamera
    local v16 = camera.CFrame
    local v17 = camera.Focus
    local localPlayer = players.LocalPlayer

    if a13.lastUpdate == nil or 1 < a14 then
        a13.lastCameraTransform = nil
    end

    a13:UpdateFadeFromBlack(a14)
    local lastSubjectPosition = a13.lastSubjectPosition
    local subjectPosition = a13:GetSubjectPosition()

    if a13.needsBlackout then
        a13:StartFadeFromBlack()
        local clampedValue = math.clamp(a14, 1e-04, 0.1)
        a13.blackOutTimer += clampedValue

        if 0.1 < a13.blackOutTimer and game:IsLoaded() then
            a13.needsBlackout = false
            a13.needsReset = true
        end
    end

    if subjectPosition and localPlayer and camera then
        local lastCameraFocus
        local vrFocus = a13:GetVRFocus(subjectPosition, a14)

        if userFlag2 then
            local skipOcclusion = a13:IsInFirstPerson()
                and localPlayer.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.Invisicam
            a13.skipOcclusion = skipOcclusion
        end

        if a13:IsInFirstPerson() then
            if vrService.AvatarGestures then
                v16, lastCameraFocus = a13:UpdateImmersionCamera(a14, v16, vrFocus, lastSubjectPosition, subjectPosition)
            else
                v16, lastCameraFocus = a13:UpdateFirstPersonTransform(a14, v16, vrFocus)
            end
        elseif vrService.ThirdPersonFollowCamEnabled then
            v16, lastCameraFocus = a13:UpdateThirdPersonFollowTransform(a14, v16, vrFocus, lastSubjectPosition, subjectPosition)
        else
            v16, lastCameraFocus = a13:UpdateThirdPersonComfortTransform(a14, v16, vrFocus, lastSubjectPosition, subjectPosition)
        end

        a13.lastCameraTransform = v16
        a13.lastCameraFocus = lastCameraFocus
        v17 = lastCameraFocus
    end

    a13.lastUpdate = tick()

    return v16, v17
end

function v10.GetAvatarFeetWorldYValue(a25)
    --[[
      name: GetAvatarFeetWorldYValue
      line: 135
    ]]
    local camera = workspace.CurrentCamera
    local cameraSubject = camera.CameraSubject
    if not cameraSubject then
        return nil
    end

    if not cameraSubject:IsA("Humanoid") or not cameraSubject.RootPart then
        return nil
    end

    local rootPart = cameraSubject.RootPart

    return rootPart.Position.Y - (rootPart.Size.Y / 2) - cameraSubject.HipHeight
end

function v10.UpdateFirstPersonTransform(a29, a30, a31, a32)
    --[[
      name: UpdateFirstPersonTransform
      line: 150
    ]]
    if a29.needsReset then
        a29:StartFadeFromBlack()
        a29.needsReset = false
    end

    local position = a32.Position
    local cameraLookVector = a29:GetCameraLookVector()
    local unit = Vector3.new(cameraLookVector.X, 0, cameraLookVector.Z).Unit
    local x = a29:getRotation(a30)
    local v37 = a29:CalculateNewLookVectorFromArg(unit, Vector2.new(x, 0))

    return CFrame.new(position - (0.5 * v37), position), a32
end

function v10.UpdateImmersionCamera(a38, a39, a40, a41, a42, a43)
    --[[
      name: UpdateImmersionCamera
      line: 170
      upvalues:
        players (copy, index: 1)
        userFlag (copy, index: 2)
        userFlag3 (copy, index: 3)
        vrService (copy, index: 4)
        VRCameraTeleportDetector (copy, index: 5)
    ]]
    local v44
    local subjectCFrame = a38:GetSubjectCFrame()
    local camera = workspace.CurrentCamera
    local character = players.LocalPlayer.Character
    local humanoid = a38:GetHumanoid()
    if not humanoid then
        return camera.CFrame, camera.Focus
    end

    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then
        return camera.CFrame, camera.Focus
    end

    local v50 = nil

    if userFlag then
        v50 = not a42 and 0 or Vector3.new(a43.X - a42.X, 0, a43.Z - a42.Z).Magnitude
    end

    a38.characterOrientation = humanoidRootPart:FindFirstChild("CharacterAlignOrientation")

    if not a38.characterOrientation then
        local rootAttachment = humanoidRootPart:FindFirstChild("RootAttachment")
        if not rootAttachment then
            return
        end

        a38.characterOrientation = Instance.new("AlignOrientation")
        a38.characterOrientation.Name = "CharacterAlignOrientation"
        a38.characterOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
        a38.characterOrientation.Attachment0 = rootAttachment
        a38.characterOrientation.RigidityEnabled = true
        a38.characterOrientation.Parent = humanoidRootPart
    end

    if a38.characterOrientation.Enabled == false then
        a38.characterOrientation.Enabled = true
    end

    if a38.needsReset then
        a38.needsReset = false

        if userFlag3 then
            a38:updateImmersionAutoRotate()
        else
            a38.savedAutoRotate = humanoid.AutoRotate
            humanoid.AutoRotate = false
        end

        if userFlag then
            vrService:RecenterUserHeadCFrame()
            a38.lastTeleportRecenter = tick()
        end

        a38:StartFadeFromBlack()
        v44 = subjectCFrame
    elseif humanoid.Sit then
        v44 = subjectCFrame
    else
        local estimatedVrTorsoFrame = a38.controlModule:GetEstimatedVRTorsoFrame()
        a38.characterOrientation.CFrame = camera.CFrame * estimatedVrTorsoFrame

        if 0 < a38.controlModule.inputMoveVector.Magnitude then
            a38.motionDetTime = 0.1
        end

        if 0 < a38.controlModule.inputMoveVector.Magnitude or 0 < a38.motionDetTime then
            a38.motionDetTime -= a39
            local userCFrame = vrService:GetUserCFrame(Enum.UserCFrame.Head)
            local v54 = userCFrame.Rotation + userCFrame.Position * camera.HeadScale
            local humanoidRootPart2 = character.HumanoidRootPart
            local y = -0.7 * humanoidRootPart2.Size.Y / 2
            local v57 = camera.CFrame * v54 * CFrame.new(0, y, 0)
            local lookVector = humanoidRootPart2.CFrame.LookVector
            local v59 = a43 - (v57 - ((Vector3.new(lookVector.X, 0, lookVector.Z).Unit * humanoidRootPart2.Size.Y) * 0.125)).Position + camera.CFrame.Position
            local vector3 = Vector3.new(v59.X, a43.Y, v59.Z)
            v44 = camera.CFrame.Rotation + vector3
        elseif userFlag
            and VRCameraTeleportDetector.shouldRecenter(a38.prevSubjStep, v50, a38.lastTeleportRecenter, tick())
        then
            local userCFrame = vrService:GetUserCFrame(Enum.UserCFrame.Head)
            local v62 = userCFrame.Rotation + userCFrame.Position * camera.HeadScale
            local humanoidRootPart3 = character.HumanoidRootPart
            local y = -0.7 * humanoidRootPart3.Size.Y / 2
            local v65 = camera.CFrame * v62 * CFrame.new(0, y, 0)
            local lookVector = humanoidRootPart3.CFrame.LookVector
            local v67 = a43 - (v65 - ((Vector3.new(lookVector.X, 0, lookVector.Z).Unit * humanoidRootPart3.Size.Y) * 0.125)).Position + camera.CFrame.Position
            local vector3 = Vector3.new(v67.X, a43.Y, v67.Z)
            v44 = camera.CFrame.Rotation + vector3
            vrService:RecenterUserHeadCFrame()
            a38:StartFadeFromBlack()
            a38.lastTeleportRecenter = tick()
        else
            v44 = camera.CFrame.Rotation + Vector3.new(camera.CFrame.Position.X, a43.Y, camera.CFrame.Position.Z)
        end

        local rotation = a38:getRotation(a39)

        if 0 < math.abs(rotation) then
            local userCFrame = vrService:GetUserCFrame(Enum.UserCFrame.Head)
            local v71 = userCFrame.Rotation + userCFrame.Position * camera.HeadScale
            local v72 = v44 * v71
            v44 = (CFrame.new(v72.Position) * CFrame.Angles(0, -math.rad(rotation * 90), 0)) * v72.Rotation * v71:Inverse()
        end
    end

    if userFlag then
        a38.prevSubjStep = v50
    end

    return v44, v44 * CFrame.new(0, 0, -0.5)
end

function v10.UpdateThirdPersonComfortTransform(a73, a74, a75, a76, a77, lastCameraResetPosition)
    --[[
      name: UpdateThirdPersonComfortTransform
      line: 332
      upvalues:
        vrService (copy, index: 1)
    ]]
    local cameraToSubjectDistance = a73:GetCameraToSubjectDistance()

    if cameraToSubjectDistance < 0.5 then
        cameraToSubjectDistance = 0.5
    end

    if a77 ~= nil and a73.lastCameraFocus ~= nil then
        local v80 = a77 - lastCameraResetPosition
        local inputMoveVector = a73.controlModule.inputMoveVector
        local v82 = 0.01 < v80.magnitude or 0.01 < inputMoveVector.magnitude
        if v82 then
            a73.motionDetTime = 0.1
        end

        a73.motionDetTime -= a74

        if 0 < a73.motionDetTime then
            v82 = true
        end

        if v82 and not a73.needsReset then
            local lastCameraFocus = a73.lastCameraFocus
            a73.VRCameraFocusFrozen = true

            return a75, lastCameraFocus
        end

        local v84 = a73.lastCameraResetPosition == nil
            or 1 < (lastCameraResetPosition - a73.lastCameraResetPosition).Magnitude
        local rotation = a73:getRotation(a74)

        if 0 < math.abs(rotation) then
            local v86 = a76:ToObjectSpace(a75)
            a75 = a76 * CFrame.Angles(0, -rotation, 0) * v86
        end

        if a73.VRCameraFocusFrozen and v84 or a73.needsReset then
            vrService:RecenterUserHeadCFrame()
            a73.VRCameraFocusFrozen = false
            a73.needsReset = false
            a73.lastCameraResetPosition = lastCameraResetPosition
            a73:ResetZoom()
            a73:StartFadeFromBlack()
            local humanoid = a73:GetHumanoid()
            local v88 = humanoid.Torso and humanoid.Torso.CFrame.lookVector or Vector3.new(1, 0, 0)
            local vector3 = Vector3.new(v88.X, 0, v88.Z)
            local v90 = a76.Position - vector3 * cameraToSubjectDistance
            local vector32 = Vector3.new(a76.Position.X, v90.Y, a76.Position.Z)
            a75 = CFrame.new(v90, vector32)
        end
    end

    return a75, a76
end

function v10.UpdateThirdPersonFollowTransform(a92, a93, a94, a95, a96, a97)
    --[[
      name: UpdateThirdPersonFollowTransform
      line: 405
      upvalues:
        vrService (copy, index: 1)
    ]]
    local v98, v99, v100
    local v101 = false
    local camera = workspace.CurrentCamera
    local z = a92:GetCameraToSubjectDistance()
    local vrFocus = a92:GetVRFocus(a97, a93)

    if a92.needsReset then
        a92.needsReset = false
        vrService:RecenterUserHeadCFrame()
        a92:ResetZoom()
        a92:StartFadeFromBlack()
    end

    if a92.recentered then
        local subjectCFrame = a92:GetSubjectCFrame()
        if not subjectCFrame then
            return camera.CFrame, camera.Focus
        end

        local v106 = vrFocus * subjectCFrame.Rotation * CFrame.new(0, 0, z)
        a92.focusOffset = vrFocus:ToObjectSpace(v106)
        a92.recentered = false

        return v106, vrFocus
    end

    local startValue = vrFocus:ToWorldSpace(a92.focusOffset)
    local v108 = a96 - a97
    local controlModule = a92.controlModule
    local inputMoveVector = controlModule.inputMoveVector

    if 0.01 < v108.magnitude then
        v101 = true
    elseif not (0 < inputMoveVector.magnitude) then
        a94 = startValue
    else
        v101 = true
    end

    if v101 then
        local estimatedVrTorsoFrame = controlModule:GetEstimatedVRTorsoFrame()
        local v112 = estimatedVrTorsoFrame.Rotation + estimatedVrTorsoFrame.Position * camera.HeadScale
        v98 = camera.CFrame * v112
        local lookVector = v98.LookVector
        local v114 = Vector3.new(lookVector.X, 0, lookVector.Z).Unit * z
        v99 = vrFocus.Position - v114
        a94 = startValue:Lerp(CFrame.new(camera.CFrame.Position + v99 - v98.Position) * startValue.Rotation, 0.01)
    end

    local rotation = a92:getRotation(a93)

    if 0 < math.abs(rotation) then
        v100 = vrFocus:ToObjectSpace(a94)
        a94 = vrFocus * CFrame.Angles(0, -rotation, 0) * v100
    end

    a92.focusOffset = vrFocus:ToObjectSpace(a94)

    return a94, a94 * CFrame.new(0, 0, -z)
end

function v10.updateImmersionAutoRotate(a116)
    --[[
      name: updateImmersionAutoRotate
      line: 484
      upvalues:
        vrService (copy, index: 1)
    ]]
    local humanoid = a116:GetHumanoid()
    if not humanoid then
        return
    end

    if a116:IsInFirstPerson() and vrService.AvatarGestures then
        if not a116.autoRotateOverridden then
            a116.savedAutoRotate = humanoid.AutoRotate
            a116.autoRotateOverridden = true
        end

        humanoid.AutoRotate = false

        return
    end

    if a116.autoRotateOverridden then
        humanoid.AutoRotate = a116.savedAutoRotate
        a116.autoRotateOverridden = false
    end
end

function v10.OnEnabledChanged(a118)
    --[[
      name: OnEnabledChanged
      line: 504
      upvalues:
        VRBaseCamera (copy, index: 1)
        userFlag3 (copy, index: 2)
        vrService (copy, index: 3)
    ]]
    VRBaseCamera.OnEnabledChanged(a118)

    if not userFlag3 then
        return
    end

    if a118.enabled then
        if not a118.avatarGesturesChangedConn then
            a118.avatarGesturesChangedConn = vrService:GetPropertyChangedSignal("AvatarGestures"):Connect(
                function()
                    --[[
                      line: 513
                      upvalues:
                        a118 (copy, index: 1)
                    ]]
                    a118:updateImmersionAutoRotate()
                end
            )
        end
    elseif a118.avatarGesturesChangedConn then
        a118.avatarGesturesChangedConn:Disconnect()
        a118.avatarGesturesChangedConn = nil
    end
end

function v10.LeaveFirstPerson(a119)
    --[[
      name: LeaveFirstPerson
      line: 523
      upvalues:
        VRBaseCamera (copy, index: 1)
        userFlag3 (copy, index: 2)
    ]]
    VRBaseCamera.LeaveFirstPerson(a119)
    a119.needsReset = true

    if a119.VRBlur then
        a119.VRBlur.Visible = false
    end

    if a119.characterOrientation then
        a119.characterOrientation.Enabled = false
    end

    if userFlag3 then
        a119:updateImmersionAutoRotate()
        return
    elseif const humanoid = a119:GetHumanoid() then
        humanoid.AutoRotate = a119.savedAutoRotate
    end
end

return v10