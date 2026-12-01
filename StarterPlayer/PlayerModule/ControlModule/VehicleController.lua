local inputContexts = script.Parent.Parent:WaitForChild("InputContexts")
local vehicleContext = inputContexts:WaitForChild("VehicleContext")
local throttleAction = vehicleContext:WaitForChild("ThrottleAction")
local steerAction = vehicleContext:WaitForChild("SteerAction")
local Class = {}
Class.__index = Class

function Class.new()
    --[[
      name: new
      line: 20
      upvalues:
        Class (copy, index: 1)
    ]]
    local v6 = setmetatable({}, Class)
    v6.enabled = false
    v6.vehicleSeat = nil
    return v6
end

function Class.Enable(self, enabled, vehicleSeat)
    --[[
      name: Enable
      line: 29
      upvalues:
        vehicleContext (copy, index: 1)
    ]]
    if enabled == self.enabled and vehicleSeat == self.vehicleSeat then
        return
    end

    self.enabled = enabled

    if not enabled then
        vehicleContext.Enabled = false
        self.vehicleSeat = nil

        return
    end

    if not vehicleSeat then
        return
    end

    self.vehicleSeat = vehicleSeat
    vehicleContext.Enabled = true
end

function Class.Update(self, a11, a12)
    --[[
      name: Update
      line: 50
      upvalues:
        throttleAction (copy, index: 1)
        steerAction (copy, index: 2)
    ]]
    if not self.vehicleSeat then
        return a11, false
    end

    if a12 then
        local state = throttleAction:GetState()
        a11 += Vector3.new(steerAction:GetState(), 0, -state)
        self.vehicleSeat.ThrottleFloat = -a11.Z
        self.vehicleSeat.SteerFloat = a11.X

        return a11, true
    end

    local objectSpaceVector = self.vehicleSeat.Occupant.RootPart.CFrame:VectorToObjectSpace(a11)
    self.vehicleSeat.ThrottleFloat = self:ComputeThrottle(objectSpaceVector)
    self.vehicleSeat.SteerFloat = self:ComputeSteer(objectSpaceVector)

    return Vector3.new(0, 0, 0), true
end

function Class.ComputeThrottle(self, a16)
    --[[
      name: ComputeThrottle
      line: 77
    ]]
    if a16 ~= Vector3.new(0, 0, 0) then
        return -a16.Z
    end

    return 0
end

function Class.ComputeSteer(self, a18)
    --[[
      name: ComputeSteer
      line: 85
    ]]
    if a18 ~= Vector3.new(0, 0, 0) then
        return -math.atan2(-a18.x, -a18.z) * 57.29577951308232
    end

    return 0
end

return Class