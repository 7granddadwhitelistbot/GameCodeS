local replicatedStorage = game:GetService("ReplicatedStorage")
local Signal = require(replicatedStorage.Shared.Signal)
local Remotes = require(script.Parent.Remotes)
local v4 = {Changed = Signal.new()}
local v5 = nil
local v6 = -math.huge
local v7 = false
local v8 = {}

function v4.Peek()
    --[[
      name: Peek
      line: 23
      upvalues:
        v5 (ref, index: 1)
    ]]
    return v5
end

function v4.Get(a9)
    --[[
      name: Get
      line: 27
      upvalues:
        v5 (ref,  index: 1)
        v6 (ref,  index: 2)
        v7 (ref,  index: 3)
        v8 (ref,  index: 4)
        Remotes (copy, index: 5)
        v4 (copy, index: 6)
    ]]
    if v5 and os.clock() - v6 < (a9 or 30) then
        return v5
    end

    if v7 then
        table.insert(v8, coroutine.running())
        coroutine.yield()

        return v5
    end

    v7 = true
    local v10, v11 = Remotes.Invoke("SeasonTop")
    v7 = false

    if v10 and type(v11) == "table" and type(v11.list) == "table" then
        v5 = v11
        v6 = os.clock()
        v4.Changed:Fire(v11)
    end

    local v12 = v8
    v8 = {}

    for _, v14 in v12 do
        task.spawn(v14)
    end

    return v5
end

function v4.PlaceOf(a15, a16)
    --[[
      name: PlaceOf
      line: 52
    ]]
    if type(a15) ~= "table" or type(a15.list) ~= "table" then
        return nil, nil
    end

    for v17, v18 in a15.list do
        if type(v18) == "table" and tonumber(v18.userId) == a16 then
            return v17, v18
        end
    end

    return nil, nil
end

function v4.SetMock(mock)
    --[[
      name: SetMock
      line: 65
      upvalues:
        v5 (ref,  index: 1)
        v6 (ref,  index: 2)
        v4 (copy, index: 3)
    ]]
    v5 = mock
    v6 = not mock and -math.huge or os.clock() + 1e+06

    if mock then
        v4.Changed:Fire(mock)
    end
end

return v4