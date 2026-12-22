local guiService = game:GetService("GuiService")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local userInputService = game:GetService("UserInputService")
local workspace = game:GetService("Workspace")
local v7 = {}

local function platform()
    --[[
      name: platform
      line: 20
      upvalues:
        guiService (copy, index: 1)
        userInputService (copy, index: 2)
        workspace (copy, index: 3)
    ]]
    if guiService:IsTenFootInterface() then
        return "Console"
    end

    if not userInputService.TouchEnabled or userInputService.MouseEnabled then
        return "Desktop"
    end

    local camera = workspace.CurrentCamera
    local timestamp = os.clock()

    while (not camera or camera.ViewportSize.X <= 1) and os.clock() - timestamp < 5 do
        task.wait(0.1)
        camera = workspace.CurrentCamera
    end

    local vector2 = if camera then camera.ViewportSize else Vector2.zero

    if not (600 <= math.min(vector2.X, vector2.Y)) then
        return "Phone"
    end

    return "Tablet"
end

function v7.Start()
    --[[
      name: Start
      line: 39
      upvalues:
        replicatedStorage (copy, index: 1)
        platform (copy, index: 2)
        players (copy, index: 3)
        runService (copy, index: 4)
    ]]
    local Net = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Net"))
    local InputStats = require(script.Parent:WaitForChild("InputStats"))
    InputStats.Start()
    local v14 = Net.Event("AnalyticsReport")
    v14:FireServer("Platform", (platform()))
    local InputMode = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("InputMode"))
    local v16 = {touch = "Touch", gamepad = "Gamepad", keyboard = "Keyboard"}
    local v17 = "Touch"
    local v18 = 0

    local function reportInput()
        --[[
          name: reportInput
          line: 54
          upvalues:
            v18 (ref,  index: 1)
            InputMode (copy, index: 2)
            v16 (copy, index: 3)
            v17 (ref,  index: 4)
            v14 (copy, index: 5)
        ]]
        v18 += 1
        local v20 = v18

        task.delay(
            2,
            function()
                --[[
                  line: 57
                  upvalues:
                    v20 (copy, index: 1)
                    v18 (ref,  index: 2)
                    InputMode (copy, index: 3)
                    v16 (copy, index: 4)
                    v17 (ref,  index: 5)
                    v14 (copy, index: 6)
                ]]
                if v20 == v18 and InputMode.TouchDevice() then
                    local v21 = v16[InputMode.Get()] or "Touch"

                    if v21 ~= v17 then
                        v17 = v21
                        v14:FireServer("Input", v21)
                    end
                end
            end
        )
    end

    InputMode.Changed:Connect(reportInput)
    v18 += 1
    local v22 = v18

    task.delay(
        2,
        function()
            --[[
              line: 57
              upvalues:
                v22 (copy, index: 1)
                v18 (ref,  index: 2)
                InputMode (copy, index: 3)
                v16 (copy, index: 4)
                v17 (ref,  index: 5)
                v14 (copy, index: 6)
            ]]
            if v22 == v18 and InputMode.TouchDevice() then
                local v23 = v16[InputMode.Get()] or "Touch"

                if v23 ~= v17 then
                    v17 = v23
                    v14:FireServer("Input", v23)
                end
            end
        end
    )

    local localPlayer = players.LocalPlayer
    local v25 = 0
    local v26 = 0

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 74
              upvalues:
                localPlayer (copy, index: 1)
                v25 (ref,  index: 2)
                v26 (ref,  index: 3)
            ]]
            if localPlayer:GetAttribute("State") == "Match"
                and localPlayer:GetAttribute("Alive") == true
                and localPlayer:GetAttribute("ReplayPlaying") ~= true
            then
                v25 += 1
                v26 += deltaTime
            end
        end
    )

    Net.Event("MatchEvent").OnClientEvent:Connect(
        function(a28)
            --[[
              line: 80
              upvalues:
                v25 (ref,  index: 1)
                v26 (ref,  index: 2)
                v14 (copy, index: 3)
                InputStats (copy, index: 4)
            ]]
            if a28 == "RoundStart" then
                v25 = 0
                v26 = 0

                return
            end

            if a28 == "RoundEnd" then
                if 10 <= v26 then
                    v14:FireServer("Fps", math.floor(((v25 / v26) * 10) + 0.5) / 10, InputStats.Take())
                end

                v25 = 0
                v26 = 0
            end
        end
    )
end

return v7