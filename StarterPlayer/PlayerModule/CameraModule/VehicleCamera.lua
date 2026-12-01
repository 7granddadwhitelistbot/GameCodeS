local v1 = {0, 15, 30}
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local VehicleCameraCore = require(script:WaitForChild("VehicleCameraCore"))
local VehicleCameraConfig = require(script:WaitForChild("VehicleCameraConfig"))
local localPlayer = players.LocalPlayer
local spring = CameraUtils.Spring
local mapClamp = CameraUtils.mapClamp
local sanitizeAngle = CameraUtils.sanitizeAngle

local function pitchVelocity(a14, a15)
    --[[
      name: pitchVelocity
      line: 28
    ]]
    return (math.abs((a15.XVector:Dot(a14))))
end

local function yawVelocity(a17, a18)
    --[[
      name: yawVelocity
      line: 33
    ]]
    return (math.abs((a18.YVector:Dot(a17))))
end

local deltaTime = 0.016666666666666666
runService.Stepped:Connect(
    function(time: number, deltaTime2: number)
        --[[
          line: 39
          upvalues:
            deltaTime (ref, index: 1)
        ]]
        deltaTime = deltaTime2
    end
)
local v22 = setmetatable({}, BaseCamera)
v22.__index = v22

function v22.new()
    --[[
      name: new
      line: 46
      upvalues:
        BaseCamera (copy, index: 1)
        v22 (copy, index: 2)
    ]]
    local v23 = setmetatable(BaseCamera.new(), v22)
    v23:Reset()

    return v23
end

function v22.Reset(self)
    --[[
      name: Reset
      line: 52
      upvalues:
        VehicleCameraCore (copy, index: 1)
        spring (copy, index: 2)
        VehicleCameraConfig (copy, index: 3)
        CameraUtils (copy, index: 4)
        v1 (copy, index: 5)
    ]]
    local instance
    self.vehicleCameraCore = VehicleCameraCore.new(self:GetSubjectCFrame())
    self.pitchSpring = spring.new(0, -math.rad(VehicleCameraConfig.pitchBaseAngle))
    self.yawSpring = spring.new(0, 0)
    self.lastPanTick = 0
    local camera = workspace.CurrentCamera
    local camera2 = camera

    if camera2 then
        instance = camera.CameraSubject
    else
        instance = camera2
    end

    assert(camera)
    assert(instance)
    assert(instance:IsA("VehicleSeat"))
    local connectedParts = instance:GetConnectedParts(true)
    local looseBoundingSphere, v30 = CameraUtils.getLooseBoundingSphere(connectedParts)
    self.assemblyRadius = math.max(v30, 5)
    self.assemblyOffset = instance.CFrame:Inverse() * looseBoundingSphere
    self.gamepadZoomLevels = {}

    for _, v32 in v1 do
        table.insert(self.gamepadZoomLevels, (v32 * self.assemblyRadius) / 10)
    end

    self:SetCameraToSubjectDistance(self.gamepadZoomLevels[#self.gamepadZoomLevels])
end

function v22._StepRotation(a33, a34, a35)
    --[[
      name: _StepRotation
      line: 82
      upvalues:
        CameraInput (copy, index: 1)
        sanitizeAngle (copy, index: 2)
        VehicleCameraConfig (copy, index: 3)
        mapClamp (copy, index: 4)
    ]]
    local yawSpring = a33.yawSpring
    local pitchSpring = a33.pitchSpring
    local rotation = CameraInput.getRotation(a34)
    local v39 = -rotation.X
    local v40 = -rotation.Y
    yawSpring.pos = sanitizeAngle(yawSpring.pos + v39)
    pitchSpring.pos = sanitizeAngle((math.clamp(pitchSpring.pos + v40, -1.3962634015954636, 1.3962634015954636)))

    if CameraInput.getRotationActivated() then
        a33.lastPanTick = os.clock()
    end

    local goal = -math.rad(VehicleCameraConfig.pitchBaseAngle)
    local v42 = math.rad(VehicleCameraConfig.pitchDeadzoneAngle)
    local v43 = os.clock() - a33.lastPanTick

    if VehicleCameraConfig.autocorrectDelay < v43 then
        local freq = mapClamp(a35, VehicleCameraConfig.autocorrectMinCarSpeed, VehicleCameraConfig.autocorrectMaxCarSpeed, 0, VehicleCameraConfig.autocorrectResponse)
        yawSpring.freq = freq
        pitchSpring.freq = freq

        if yawSpring.freq < 0.001 then
            yawSpring.vel = 0
        end

        if pitchSpring.freq < 0.001 then
            pitchSpring.vel = 0
        end

        if math.abs((sanitizeAngle(goal - pitchSpring.pos))) <= v42 then
            pitchSpring.goal = pitchSpring.pos
        else
            pitchSpring.goal = goal
        end
    else
        yawSpring.freq = 0
        yawSpring.vel = 0
        pitchSpring.freq = 0
        pitchSpring.vel = 0
        pitchSpring.goal = goal
    end

    return CFrame.fromEulerAnglesYXZ(pitchSpring:step(a34), yawSpring:step(a34), 0)
end

function v22._GetThirdPersonLocalOffset(a45)
    --[[
      name: _GetThirdPersonLocalOffset
      line: 141
      upvalues:
        VehicleCameraConfig (copy, index: 1)
    ]]
    return a45.assemblyOffset + Vector3.new(0, a45.assemblyRadius * VehicleCameraConfig.verticalCenterOffset, 0)
end

function v22._GetFirstPersonLocalOffset(a46, a47)
    --[[
      name: _GetFirstPersonLocalOffset
      line: 145
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local character = localPlayer.Character

    if character and character.Parent then
        local head = character:FindFirstChild("Head")

        if head and head:IsA("BasePart") then
            return a47:Inverse() * head.Position
        end
    end

    return a46:_GetThirdPersonLocalOffset()
end

function v22.Update(a50)
    --[[
      name: Update
      line: 159
      upvalues:
        deltaTime (ref,  index: 1)
        mapClamp (copy, index: 2)
    ]]
    local camera = workspace.CurrentCamera
    local cameraSubject = camera and camera.CameraSubject
    local vehicleCameraCore = a50.vehicleCameraCore
    assert(camera)
    assert(cameraSubject)
    assert(cameraSubject:IsA("VehicleSeat"))
    local deltaTime2 = deltaTime
    deltaTime = 0
    local transform = a50:GetSubjectCFrame()
    local subjectVelocity = a50:GetSubjectVelocity()
    local subjectRotVelocity = a50:GetSubjectRotVelocity()
    local absoluteValue = math.abs((subjectVelocity:Dot(transform.ZVector)))
    local absoluteValue2 = math.abs((transform.YVector:Dot(subjectRotVelocity)))
    local absoluteValue3 = math.abs((transform.XVector:Dot(subjectRotVelocity)))
    local z = a50:StepZoom(deltaTime2)
    local v62 = a50:_StepRotation(deltaTime2, absoluteValue)
    local alpha = mapClamp(z, 0.5, a50.assemblyRadius, 1, 0)
    local startValue = a50:_GetThirdPersonLocalOffset()
    local interpolatedValue = startValue:Lerp(a50:_GetFirstPersonLocalOffset(transform), alpha)
    vehicleCameraCore:setTransform(transform)
    local v66 = vehicleCameraCore:step(deltaTime2, absoluteValue3, absoluteValue2, alpha)
    local v67 = CFrame.new(transform * interpolatedValue) * v66 * v62

    return v67 * CFrame.new(0, 0, z), v67
end

return v22