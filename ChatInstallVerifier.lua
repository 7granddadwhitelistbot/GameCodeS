local players = game:GetService("Players")
local starterPlayer = game:GetService("StarterPlayer")

local function waitForChildOfClass(instance: Instance?, className: string)
    --[[
      name: waitForChildOfClass
      line: 10
    ]]
    local instance2 = instance:FindFirstChildOfClass(className)

    while not instance2 or instance2.ClassName ~= className do
        instance2 = instance.ChildAdded:Wait()
    end

    return instance2
end

local parent = waitForChildOfClass(players.LocalPlayer, "PlayerScripts")
local childOfClass = waitForChildOfClass(starterPlayer, "StarterPlayerScripts")

function VerifyScriptExistence()
    --[[
      name: VerifyScriptExistence
      line: 22
      upvalues:
        parent (copy, index: 1)
        childOfClass (copy, index: 2)
    ]]
    local scriptToVerify = script:WaitForChild("ScriptToVerify")
    local v10 = scriptToVerify.Value

    if not parent:FindFirstChild(v10) then
        if const child = childOfClass:FindFirstChild(v10) then
            local archivable = child.Archivable
            child.Archivable = true
            child:Clone().Parent = parent
            child.Archivable = archivable
        end
    end
end

VerifyScriptExistence()
script:Destroy()