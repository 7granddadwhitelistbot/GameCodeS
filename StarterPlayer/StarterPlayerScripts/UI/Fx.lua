local runService = game:GetService("RunService")
local v2 = {}
local v3 = {spark = 1, shard = 2, sparkle = 3, dust = 4, orb = 5}
local v4 = nil

local function images()
    --[[
      name: images
      line: 78
      upvalues:
        v4 (ref, index: 1)
    ]]
    if not v4 then
        local success, UIAssets = pcall(
            function()
                --[[
                  line: 80
                ]]
                return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("UIAssets")))
            end
        )

        if not success or type(UIAssets) ~= "table" then
            v4 = {Fx = {}}
        else
            v4 = UIAssets
        end
    end

    return v4.Fx or {}
end

local function glowImage()
    --[[
      name: glowImage
      line: 87
      upvalues:
        images (copy, index: 1)
        v4 (ref,  index: 2)
    ]]
    images()
    return v4.Icons and v4.Icons.Glow or ""
end

local Class = {}
Class.__index = Class

function v2.Pool(instance: Instance?, endIndex: number, a12)
    --[[
      name: Pool
      line: 109
      upvalues:
        Class (copy, index: 1)
    ]]
    local v13 = setmetatable({Pace = 1, _conn = nil, Layer = instance, _free = {}, _live = {}, _spare = {}, _emitters = {}, _rng = Random.new()}, Class)

    for index = 1, endIndex do
        local imageLabel = Instance.new("ImageLabel")
        imageLabel.Name = "P" .. index
        imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel.Size = UDim2.fromOffset(20, 20)
        imageLabel.BackgroundTransparency = 1
        imageLabel.BorderSizePixel = 0
        imageLabel.ImageTransparency = 1
        imageLabel.Visible = false
        imageLabel.ZIndex = a12 or instance.ZIndex
        imageLabel.Parent = instance
        v13._free[index] = imageLabel
    end

    return v13
end

local function stepPool(self, deltaTime: number)
    --[[
      name: stepPool
      line: 136
    ]]
    local v19 = deltaTime / math.max(self.Pace, 0.01)

    for emitterKey = #self._emitters, 1, -1 do
        local emitter = self._emitters[emitterKey]

        if emitter.alive then
            emitter.acc += (emitter.rate * v19)

            if 1 <= emitter.acc then
                local flooredValue = math.floor(emitter.acc)
                emitter.acc -= flooredValue
                self:Burst(flooredValue, emitter.opts)
            end
        else
            self._emitters[emitterKey] = self._emitters[#self._emitters]
            self._emitters[#self._emitters] = nil
        end
    end

    local live = self._live
    local index = 1

    while index <= #live do
        local v25 = live[index]
        v25.age += v19
        local v26 = v25.age / v25.life

        if not (1 <= v26) then
            local v27 = math.max(0, 1 - (v25.drag * v19))
            v25.vx *= v27
            v25.vy = v25.vy * v27 + (v25.grav * v19)
            v25.px += (v25.vx * v19)
            v25.py += (v25.vy * v19)
            local img = v25.img
            img.Position = UDim2.fromOffset(v25.px, v25.py)
            local kind = v25.kind

            if kind == 1 then
                img.Rotation = math.deg((math.atan2(v25.vy, v25.vx)))
                local clampedValue = math.clamp(math.sqrt(v25.vx * v25.vx + (v25.vy * v25.vy)) / 900, 0.35, 1.4)
                img.Size = UDim2.fromOffset(v25.w * clampedValue, v25.h)
                img.ImageTransparency = v25.base + ((1 - v25.base) * (v26 * v26))
            elseif kind == 3 then
                local v31 = (1 - (v26 * v26)) * ((math.sin(v25.phase + (v25.age * 26)) * 0.25) + 0.75)
                img.Size = UDim2.fromOffset(v25.w * v31, v25.w * v31)
                v25.rot += (v25.spin * v19)
                img.Rotation = v25.rot
                img.ImageTransparency = v25.base + ((1 - v25.base) * ((function(...) return (...) ^ 3 end)((v26))))
            elseif kind == 5 then
                local v32 = 1 - (0.35 * v26) * v26
                img.Size = UDim2.fromOffset(v25.w * v32, v25.h * v32)
                img.ImageTransparency = v25.base + ((1 - v25.base) * (v26 ^ 1.6))
            elseif kind ~= 4 then
                v25.rot += (v25.spin * v19)
                img.Rotation = v25.rot
                img.ImageTransparency = v25.base + ((1 - v25.base) * (v26 * v26))
            else
                local v33 = 1 + (v25.grow - 1) * (1 - ((1 - v26) * (1 - v26)))
                img.Size = UDim2.fromOffset(v25.w * v33, v25.h * v33)
                img.ImageTransparency = v25.base + ((1 - v25.base) * v26)
            end

            index += 1
        else
            v25.img.Visible = false
            table.insert(self._free, v25.img)
            table.insert(self._spare, v25)
            live[index] = live[#live]
            live[#live] = nil
        end
    end

    if #live == 0 and #self._emitters == 0 and self._conn then
        self._conn:Disconnect()
        self._conn = nil
    end
end

function Class.Burst(self, a35: number, options)
    --[[
      name: Burst
      line: 209
      upvalues:
        images (copy, index: 1)
        v3 (copy, index: 2)
        v4 (ref,  index: 3)
        runService (copy, index: 4)
        stepPool (copy, index: 5)
    ]]
    local v37 = options or {}
    local v38 = images()
    local rng = self._rng
    local v40 = v37.mode or v37.dir and "point" or "box"
    local v41 = v37.box or Vector2.zero
    local v42 = v37.at or Vector2.zero
    local speed = v37.speed or 600
    local v44 = v37.whiteChance == nil and 0.35 or v37.whiteChance
    local v45 = v37.white or Color3.fromRGB(255, 244, 220)
    local rng2 = rng

    for _ = 1, a35 do
        local kind
        local px, py, v51, v52
        local w, h
        local v55
        local img = table.remove(self._free)
        if not img then
            break
        end

        if v37.kind then
            kind = v3[v37.kind] or 2
        else
            kind = not (rng2:NextNumber() < (v37.sparkChance or 0.55)) and 2 or 1
        end

        if v40 == "box" then
            local v57 = rng2:NextNumber(-v41.X / 2, v41.X / 2)
            local v58 = rng2:NextNumber(-v41.Y / 2, v41.Y / 2)
            v51 = (v57 / math.max(v41.X / 2, 1)) * 1.3 + rng2:NextNumber(-0.4, 0.4)
            v52 = v58 / math.max(v41.Y / 2, 1) + rng2:NextNumber(-0.9, 0.9)
            px = v42.X + v57
            py = v42.Y + v58
        else
            local v59
            local jitter = v37.jitter or 0
            local v61 = rng2:NextNumber(0, math.tau)
            local v62 = jitter * math.sqrt((rng2:NextNumber()))
            px = v42.X + math.cos(v61) * v62
            py = v42.Y + math.sin(v61) * v62
            local v63 = math.rad((v37.dir or 0))

            if v37.spread == nil then
                v59 = v37.dir and 30 or 180
            else
                v59 = v37.spread
            end

            local v64 = math.rad(v59)
            local v65 = v63 + rng2:NextNumber(-v64, v64)
            v51 = math.cos(v65)
            v52 = math.sin(v65)
        end

        local v66 = math.sqrt((v51 * v51) + (v52 * v52))

        if v66 < 0.01 then
            v51 = 1
            v52 = 0
            v66 = 1
        end

        local v67 = v51 / v66
        local v68 = v52 / v66
        local v69 = if v37.speedMin and v37.speedMax then rng2:NextNumber(v37.speedMin, v37.speedMax) else speed * rng2:NextNumber(0.5, 1.15)
        local size = v37.size

        if kind == 1 then
            local v71

            if const sparkLen = v37.sparkLen then
                v71 = sparkLen
            else
                if v37.kind ~= "spark" then
                    size = nil
                end

                v71 = size or 160
            end

            w = rng2:NextNumber(v71 * 0.7, v71 * 1.3)
            h = rng2:NextNumber(10, 16) * (function(...) return (...) ^ 0.5 end)(((v71 / 160)))
            img.Image = v38.Spark or ""
        elseif kind == 2 then
            local v73 = rng2:NextNumber(0.6, 1.4) * (size or 24)
            img.Image = v38.Shard or ""
            w, h = v73, v73
        elseif kind == 3 then
            local v74 = rng2:NextNumber(0.6, 1.3) * (size or 30)
            img.Image = v38.Sparkle or ""
            w, h = v74, v74
        elseif kind ~= 5 then
            w = rng2:NextNumber(0.7, 1.3) * (size or 60)
            h = w * rng2:NextNumber(0.7, 0.9)
            img.Image = v38.Dust or ""
        else
            local v75 = rng2:NextNumber(0.6, 1.4) * (size or 24)
            images()
            img.Image = v4.Icons and v4.Icons.Glow or ""
            w, h = v75, v75
        end

        if v37.colors and 0 < #v37.colors then
            v55 = v37.colors[rng2:NextInteger(1, #v37.colors)]
        else
            v55 = v37.color or Color3.fromRGB(255, 200, 80)
        end

        img.ImageColor3 = if kind ~= 4 and kind ~= 5 and rng2:NextNumber() < v44 then v45 else v55
        img.Size = UDim2.fromOffset(w, h)
        img.Position = UDim2.fromOffset(px, py)
        img.Rotation = 0
        img.ImageTransparency = v37.base or 0
        img.Visible = true
        local v76 = if v37.lifeMin and v37.lifeMax then rng2:NextNumber(v37.lifeMin, v37.lifeMax) else (v37.life or 1) * rng2:NextNumber(0.55, 1)
        local v77 = table.remove(self._spare) or {}
        v77.img = img
        v77.px = px
        v77.py = py
        v77.vx, v77.vy = v67 * v69, v68 * v69
        v77.rot = rng2:NextNumber(0, 360)
        v77.spin = rng2:NextNumber(-1, 1) * (v37.spin or 540)
        v77.age = 0
        v77.life = v76 * (v37.lifeMult or 1)
        v77.w = w
        v77.h = h
        v77.kind = kind
        v77.drag = v37.drag or 2.6
        v77.grav = v37.grav == nil and 420 or v37.grav
        v77.base = v37.base or 0
        v77.grow = v37.grow or kind ~= 4 and 1 or 2.2
        v77.phase = rng2:NextNumber(0, 6.28)
        table.insert(self._live, v77)
    end

    if not (self._conn) and (0 < #self._live or 0 < #self._emitters) then
        self._conn = runService.RenderStepped:Connect(
            function(deltaTime: number)
                --[[
                  line: 297
                  upvalues:
                    stepPool (copy, index: 1)
                    self (copy, index: 2)
                ]]
                stepPool(self, deltaTime)
            end
        )
    end
end

function Class.Emit(self, rate, a81)
    --[[
      name: Emit
      line: 304
      upvalues:
        runService (copy, index: 1)
        stepPool (copy, index: 2)
    ]]
    local v82 = {acc = 0, alive = true, rate = rate, opts = a81 or {}}
    table.insert(self._emitters, v82)

    if not self._conn then
        self._conn = runService.RenderStepped:Connect(
            function(deltaTime: number)
                --[[
                  line: 308
                  upvalues:
                    stepPool (copy, index: 1)
                    self (copy, index: 2)
                ]]
                stepPool(self, deltaTime)
            end
        )
    end

    return function()
        --[[
          line: 312
          upvalues:
            v82 (copy, index: 1)
        ]]
        v82.alive = false
    end
end

function Class.Clear(self)
    --[[
      name: Clear
      line: 317
    ]]
    for _, emitter in self._emitters do
        emitter.alive = false
    end

    table.clear(self._emitters)

    for _, v88 in self._live do
        v88.img.Visible = false
        table.insert(self._free, v88.img)
        table.insert(self._spare, v88)
    end

    table.clear(self._live)

    if self._conn then
        self._conn:Disconnect()
        self._conn = nil
    end
end

function Class.Count(self)
    --[[
      name: Count
      line: 334
    ]]
    return #self._live
end

return v2