local replicatedStorage = game:GetService("ReplicatedStorage")
local shared = replicatedStorage:WaitForChild("Shared")
local v3 = {}
local v4 = nil
local v5 = {}
local v6 = {}
local v7 = {}
local v8 = {}
local v9 = {}
local v10 = {}
local v11 = {}
local v12 = {}
local v13 = {}
local v14 = 0
local v15 = "play"
local slow = 1
local v17 = -1
local v18 = false
local debt = 0
local v20 = 0
local v21 = 99
local timestamp = 0
local v23 = 0

local function track(key)
    --[[
      name: track
      line: 51
      upvalues:
        v6 (copy, index: 1)
        v17 (ref,  index: 2)
    ]]
    if key:IsA("ParticleEmitter") then
        v6[key] = true
        v17 = -1
    end
end

function v3.Open(a26)
    --[[
      name: Open
      line: 58
      upvalues:
        v3 (copy, index: 1)
        v4 (ref,  index: 2)
        v14 (ref,  index: 3)
        v15 (ref,  index: 4)
        v6 (copy, index: 5)
        v17 (ref,  index: 6)
        v5 (copy, index: 7)
        track (copy, index: 8)
        timestamp (ref,  index: 9)
    ]]
    v3.Close()
    v4 = a26
    v14 = 0
    v15 = a26.mode or "play"

    for _, descendant in a26.fx:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            v6[descendant] = true
            v17 = -1
        end
    end

    table.insert(v5, a26.fx.DescendantAdded:Connect(track))

    table.insert(
        v5,
        a26.fx.DescendantRemoving:Connect(
            function(key)
                --[[
                  line: 67
                  upvalues:
                    v6 (copy, index: 1)
                ]]
                if key:IsA("ParticleEmitter") then
                    v6[key] = nil
                end
            end
        )
    )

    timestamp = os.clock()
end

local function stopSounds()
    --[[
      name: stopSounds
      line: 75
      upvalues:
        v13 (copy, index: 1)
    ]]
    for _, v32 in v13 do
        pcall(
            function()
                --[[
                  line: 77
                  upvalues:
                    v32 (copy, index: 1)
                ]]
                v32.sound:Stop()
                v32.sound:Destroy()
            end
        )
    end

    table.clear(v13)
end

function v3.Close()
    --[[
      name: Close
      line: 85
      upvalues:
        v5 (copy, index: 1)
        stopSounds (copy, index: 2)
        v6 (copy, index: 3)
        v7 (copy, index: 4)
        v8 (copy, index: 5)
        v9 (copy, index: 6)
        v12 (copy, index: 7)
        debt (ref,  index: 8)
        v20 (ref,  index: 9)
        v21 (ref,  index: 10)
        v4 (ref,  index: 11)
    ]]
    for _, v34 in v5 do
        v34:Disconnect()
    end

    table.clear(v5)
    stopSounds()
    table.clear(v6)
    table.clear(v7)
    table.clear(v8)
    table.clear(v9)
    table.clear(v12)
    debt = 0
    v20 = 0
    v21 = 99
    v4 = nil
end

function v3.SetMode(mode)
    --[[
      name: SetMode
      line: 100
      upvalues:
        v15 (ref,  index: 1)
        stopSounds (copy, index: 2)
        debt (ref,  index: 3)
        v20 (ref,  index: 4)
    ]]
    v15 = mode

    if mode ~= "play" then
        stopSounds()
    end

    if mode ~= "capture" then
        debt = 0
        v20 = 0
    end
end

function v3.begin(a36, a37, a38, a39)
    --[[
      name: begin
      line: 111
      upvalues:
        v15 (ref,  index: 1)
        v3 (copy, index: 2)
        v14 (ref,  index: 3)
        slow (ref,  index: 4)
        v18 (ref,  index: 5)
        v4 (ref,  index: 6)
        v6 (copy, index: 7)
        v9 (copy, index: 8)
        stopSounds (copy, index: 9)
        v8 (copy, index: 10)
        v7 (copy, index: 11)
        v12 (copy, index: 12)
        debt (ref,  index: 13)
    ]]
    if a39 and a39 ~= v15 then
        v3.SetMode(a39)
    end

    v14 = a36
    slow = 1
    v18 = a38

    if a38 and v4 then
        pcall(
            function()
                --[[
                  line: 119
                  upvalues:
                    v4 (ref, index: 1)
                ]]
                v4.fx:ClearAllChildren()
            end
        )
        table.clear(v6)
        table.clear(v9)
        stopSounds()

        for v40, v41 in v8 do
            if a36 - 1 < v41 then
                v7[v40] = nil
            end
        end

        for v42 in v12 do
            v12[v42] = nil
        end

        debt = 0
    end
end

function v3.at(value, key, a45)
    --[[
      name: at
      line: 137
      upvalues:
        v8 (copy, index: 1)
        v7 (copy, index: 2)
        v14 (ref,  index: 3)
        v18 (ref,  index: 4)
    ]]
    v8[key] = value

    if v7[key] or v14 < value then
        return
    end

    v7[key] = true

    if v18 and 1 < v14 - value then
        return
    end

    local success, result = pcall(a45)
    if not success then
        warn("[Trailer] effect " .. key .. ": " .. tostring(result))
    end
end

function v3.after(a48, fn)
    --[[
      name: after
      line: 153
      upvalues:
        v9 (copy, index: 1)
        v14 (ref,  index: 2)
    ]]
    table.insert(v9, {due = v14 + (tonumber(a48) or 0), fn = fn})
end

function v3.slowmo(a50: number)
    --[[
      name: slowmo
      line: 157
      upvalues:
        slow (ref, index: 1)
    ]]
    if a50 < slow then
        slow = math.max(0, a50)
    end
end

function v3.sound(key, time: number, a53)
    --[[
      name: sound
      line: 163
      upvalues:
        v11 (copy, index: 1)
        v10 (copy, index: 2)
        v15 (ref,  index: 3)
        v12 (copy, index: 4)
        v14 (ref,  index: 5)
        shared (copy, index: 6)
        v13 (copy, index: 7)
    ]]
    local v54 = key .. "@" .. string.format("%.3f", time)

    if not v11[v54] then
        v11[v54] = true
        table.insert(v10, {time = time, key = key})
        table.sort(
            v10,
            function(left, right)
                --[[
                  line: 168
                ]]
                return left.time < right.time
            end
        )
    end

    if v15 ~= "play" or v12[v54] or v14 < time then
        return
    end

    local v57
    v12[v54] = true

    if 0.3 < v14 - time then
        return
    end

    if type(a53) ~= "table" then
        v57 = {}
    else
        v57 = a53
    end

    local success, result = pcall(
        function()
            --[[
              line: 180
              upvalues:
                shared (copy, index: 1)
                key (copy, index: 2)
                v57 (copy, index: 3)
            ]]
            local Sfx = require(shared:WaitForChild("Sfx"))
            return Sfx.Play(key, nil, {volume = v57.volume})
        end
    )

    if success and typeof(result) == "Instance" then
        local number

        if type(v57.fadeAt) ~= "table" then
            number = nil
        else
            number = tonumber(v57.fadeAt[1])
        end

        table.insert(v13, {sound = result, cutAt = number})
    end
end

function v3.Cues()
    --[[
      name: Cues
      line: 190
      upvalues:
        v10 (copy, index: 1)
    ]]
    return v10
end

function v3.S(a62, a63)
    --[[
      name: S
      line: 195
      upvalues:
        v3 (copy, index: 1)
    ]]
    return {keep = true, parent = a62.fx, scale = a62.quality or 1, size = a63 or 1, after = v3.after}
end

local SkinFxKit = nil

function v3.draw(a65, childName: string, a67, a68, a69)
    --[[
      name: draw
      line: 201
      upvalues:
        shared (copy, index: 1)
        SkinFxKit (ref,  index: 2)
        v3 (copy, index: 3)
    ]]
    local v70
    local skinFxEffects = shared:FindFirstChild("SkinFxEffects")
    local child2 = skinFxEffects and skinFxEffects:FindFirstChild(childName)
    if not child2 then
        return
    end

    SkinFxKit = SkinFxKit or require(shared:WaitForChild("SkinFxKit"))
    local child3 = child2
    local child = require(child3)

    if type(child) ~= "table" then
        v70 = child
    else
        v70 = child.draw
    end

    if type(v70) == "function" then
        v70(SkinFxKit, v3.S(a65, a69), a67, a68)
    end
end

function v3.Step(a75)
    --[[
      name: Step
      line: 216
      upvalues:
        v20 (ref, index: 1)
        v21 (ref, index: 2)
    ]]
    v20 += a75
    v21 = 0
end

function v3.Ready()
    --[[
      name: Ready
      line: 221
      upvalues:
        debt (ref, index: 1)
        v20 (ref, index: 2)
        v21 (ref, index: 3)
    ]]
    return debt <= 0.001 and v20 <= 0 and 2 <= v21
end

local function setScale(scale)
    --[[
      name: setScale
      line: 225
      upvalues:
        v17 (ref,  index: 1)
        v6 (copy, index: 2)
    ]]
    if math.abs(scale - v17) < 1e-04 then
        return
    end

    v17 = scale

    for v78 in v6 do
        if v78.Parent then
            v78.TimeScale = scale
        else
            v6[v78] = nil
        end
    end
end

function v3.frame(a79)
    --[[
      name: frame
      line: 240
      upvalues:
        v14 (ref,  index: 1)
        v9 (copy, index: 2)
        v13 (copy, index: 3)
        timestamp (ref,  index: 4)
        v15 (ref,  index: 5)
        debt (ref,  index: 6)
        v23 (ref,  index: 7)
        v20 (ref,  index: 8)
        slow (ref,  index: 9)
        v21 (ref,  index: 10)
        v17 (ref,  index: 11)
        v6 (copy, index: 12)
    ]]
    v14 = a79
    local readIndex = 1

    while readIndex <= #v9 do
        local v81 = v9[readIndex]

        if v81.due <= a79 then
            table.remove(v9, readIndex)
            local success, result = pcall(v81.fn)
            if not success then
                warn("[Trailer] delayed effect: " .. tostring(result))
            end
        else
            readIndex += 1
        end
    end

    local index = 1

    while index <= #v13 do
        local v85 = v13[index]
        local v86

        if v85.cutAt and v85.cutAt <= a79 then
            pcall(
                function()
                    --[[
                      line: 259
                      upvalues:
                        v85 (copy, index: 1)
                    ]]
                    v85.sound:Stop()
                    v85.sound:Destroy()
                end
            )

            table.remove(v13, index)
            v86 = index
            index = v86
        else
            if v85.sound.Parent then
                v86 = index + 1
            else
                table.remove(v13, index)
                v86 = index
            end

            index = v86
        end
    end

    local timestamp2 = os.clock()
    local clampedValue = math.clamp(timestamp2 - timestamp, 0.004166666666666667, 0.1)
    timestamp = timestamp2

    if v15 ~= "capture" then
        local timeScale = slow

        if math.abs(timeScale - v17) < 1e-04 then
            return
        end

        v17 = timeScale

        for v90 in v6 do
            if v90.Parent then
                v90.TimeScale = timeScale
            else
                v6[v90] = nil
            end
        end

        return
    end

    debt = math.max(0, debt - (v23 * clampedValue))

    if 0 < v20 then
        debt += (v20 * slow)
        v20 = 0
    end

    v23 = not (0.001 < debt) and 0 or math.clamp(debt / clampedValue, 0, 1)
    v21 += 1
    local timeScale = v23

    if math.abs(timeScale - v17) < 1e-04 then
        return
    end

    v17 = timeScale

    for v92 in v6 do
        if v92.Parent then
            v92.TimeScale = timeScale
        else
            v6[v92] = nil
        end
    end
end

function v3.State()
    --[[
      name: State
      line: 288
      upvalues:
        v6 (copy, index: 1)
        v9 (copy, index: 2)
        slow (ref,  index: 3)
        debt (ref,  index: 4)
        v3 (copy, index: 5)
        v10 (copy, index: 6)
    ]]
    local count = 0

    for _ in v6 do
        count += 1
    end

    return {emitters = count, pending = #v9, slow = slow, debt = debt, ready = v3.Ready(), cues = #v10}
end

return v3