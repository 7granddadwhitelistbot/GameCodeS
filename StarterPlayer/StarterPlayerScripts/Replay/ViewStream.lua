local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local childName = "ReplayCodec"
local child = require(shared:WaitForChild(childName))
local childName2 = "Net"
local child2 = require(shared:WaitForChild(childName2))
local v10 = {}
local localPlayer = players.LocalPlayer
local v12 = 1 / child.VIEW_HZ
local result = nil

task.spawn(
    function()
        --[[
          line: 28
          upvalues:
            shared (copy, index: 1)
            result (ref,  index: 2)
        ]]
        local camera = shared:WaitForChild("Camera", 20)

        if camera and camera:IsA("ModuleScript") then
            local success, result2 = pcall(require, camera)

            if success and type(result2) == "table" then
                result = result2
            end
        end
    end
)

local v17 = buffer.create(child.VIEW_FORMAT_BYTES)
local count = 0
local v19 = 0
local v20 = 0
local v21 = 0
local v22 = -1
local clampedValue = 0
local timestamp = -math.huge
local v25 = 0

local function live()
    --[[
      name: live
      line: 43
      upvalues:
        localPlayer (copy, index: 1)
        runService (copy, index: 2)
        workspace (copy, index: 3)
        result (ref,  index: 4)
    ]]
    if localPlayer:GetAttribute("State") ~= "Match" or localPlayer:GetAttribute("ReplayPlaying") == true then
        return false
    end

    if runService:IsStudio() and workspace:GetAttribute("ReplayViewOff") == true then
        return false
    end

    local instance = localPlayer.Character
    instance = instance and instance:FindFirstChildOfClass("Humanoid")

    if not instance or instance.Health <= 0 or localPlayer:GetAttribute("CombatMode") == false then
        return false
    end

    local result2 = result
    if not result2 then
        return false
    end

    if result2.IsEnabled and not result2.IsEnabled() then
        return false
    end

    if result2.GetSpectateMode and result2.GetSpectateMode() ~= "none" then
        return false
    end

    return true
end

function v10.Start()
    --[[
      name: Start
      line: 68
      upvalues:
        child2 (copy, index: 1)
        runService (copy, index: 2)
        v25 (ref,  index: 3)
        v12 (copy, index: 4)
        live (copy, index: 5)
        v22 (ref,  index: 6)
        workspace (copy, index: 7)
        result (ref,  index: 8)
        child (copy, index: 9)
        v19 (ref,  index: 10)
        v20 (ref,  index: 11)
        v21 (ref,  index: 12)
        clampedValue (ref,  index: 13)
        timestamp (ref,  index: 14)
        v17 (copy, index: 15)
        count (ref,  index: 16)
    ]]
    local v29 = child2.UnreliableEvent("ReplayView")

    runService.Heartbeat:Connect(
        function(deltaTime: number)
            --[[
              line: 70
              upvalues:
                v25 (ref,  index: 1)
                v12 (copy, index: 2)
                live (copy, index: 3)
                v22 (ref,  index: 4)
                workspace (copy, index: 5)
                result (ref,  index: 6)
                child (copy, index: 7)
                v19 (ref,  index: 8)
                v20 (ref,  index: 9)
                v21 (ref,  index: 10)
                clampedValue (ref,  index: 11)
                timestamp (ref,  index: 12)
                v17 (copy, index: 13)
                v29 (copy, index: 14)
                count (ref,  index: 15)
            ]]
            local v31
            v25 += deltaTime

            if v25 < v12 then
                return
            end

            v25 = 0

            if not live() then
                v22 = -1
                return
            end

            local camera = workspace.CurrentCamera
            if not camera then
                return
            end

            local lookVector = camera.CFrame.LookVector
            local v34 = math.atan2(-lookVector.X, -lookVector.Z)
            local v35 = math.asin((math.clamp(lookVector.Y, -1, 1)))
            local v36 = math.clamp(math.floor(camera.FieldOfView + 0.5), 20, 120)

            if result.GetViewBobbing and result.GetViewBobbing() == true then
                v36 += 128
            end

            local v37 = 0

            if result.InFirstPerson then
                v31 = if result.InFirstPerson() == true then v37 + child.F_FIRST else v37
            else
                v31 = v37
            end

            if result.IsAiming and result.IsAiming() == true then
                v31 += child.F_AIMCAM
            end

            if result.GetShoulderSide and result.GetShoulderSide() < 0 then
                v31 += child.V_LEFT
            end

            local v38 = not result.GetZoom and 10.5 or result.GetZoom()
            local clampedValue2 = math.clamp(math.round(v38 * 10), 70, 140)
            local timestamp2 = os.clock()

            if math.abs((((v34 - v19) + math.pi) % math.tau) - math.pi) < 0.004363323129985824
                and math.abs(v35 - v20) < 0.004363323129985824
                and v36 == v21
                and v31 == v22
                and clampedValue2 == clampedValue
            then
                if timestamp2 - timestamp < 0.4 then
                    return
                end
            end

            v19 = v34
            v20 = v35
            v21 = v36
            v22 = v31
            clampedValue = clampedValue2
            timestamp = timestamp2
            buffer.writei16(v17, 0, child.Q16(v34, child.ROT_Q))
            buffer.writei16(v17, 2, child.Q16(v35, child.ROT_Q))
            buffer.writeu8(v17, 4, v36)
            buffer.writeu8(v17, 5, v31)
            buffer.writeu8(v17, 6, clampedValue2)
            v29:FireServer(v17)
            count += 1
        end
    )
end

function v10.Sent()
    --[[
      name: Sent
      line: 119
      upvalues:
        count (ref, index: 1)
    ]]
    return count
end

return v10