local lighting = game:GetService("Lighting")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local contextActionService = game:GetService("ContextActionService")
local proximityPromptService = game:GetService("ProximityPromptService")
local workspace = game:GetService("Workspace")
local v9 = {}
local fontFace = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Bold)
local color3FromRGB = Color3.fromRGB
local v12 = {
    drop = {title = "DROP", model = "Drop", fit = 0.84, rays = 0.8, burst = 20, sparkle = 5, idle = 1.2, wiggle = 5, primary = color3FromRGB(116, 158, 222), deep = color3FromRGB(16, 28, 54), light = color3FromRGB(186, 212, 246)},
    victory = {title = "VICTORY DROP", model = "Victory", fit = 1, rays = 0.68, burst = 30, sparkle = 8, idle = 1.2, wiggle = 6, primary = color3FromRGB(40, 150, 255), deep = color3FromRGB(8, 32, 84), light = color3FromRGB(148, 206, 255)},
    golden = {title = "GOLDEN DROP", model = "Golden", fit = 0.98, rays = 0.52, burst = 54, sparkle = 16, idle = 1.55, wiggle = 8, legendary = true, primary = color3FromRGB(255, 186, 46), deep = color3FromRGB(92, 50, 4), light = color3FromRGB(255, 226, 150)},
    pass = {title = "SEASON PASS", model = "Drop", fit = 1, rays = 0.66, burst = 30, sparkle = 8, idle = 0, wiggle = 0, noChest = true, primary = color3FromRGB(40, 150, 128), deep = color3FromRGB(14, 22, 52), light = color3FromRGB(150, 232, 204)}
}
local v13 = {fall = 0.42, settle = 0.5, openCrouch = 0.1, openHold = 0.6, toCards = 0.42, cardFly = 0.32, flip = 0.2, count = 0.42, bar = 0.5, dwell = 0.45, cardOut = 0.16, newItem = 2, ticketFly = 0.28, ticketWin = 0.34, ticketMiss = 0.24, passIn = 0.4, passTickets = 0.5, passItem = 1.1, hold = 0.55, ticketFlips = {0.05, 0.05, 0.07, 0.09}, summaryAuto = {match = 15, lobby = 20, robux = 20, pass = 8}}
local v14 = {stageH = 780, stageW = 1200, titleY = -335, chestY = 20, chestCardY = 290, chestCardScale = 0.46, cardY = -64, cardW = 232, cardH = 322, barY = 128, barW = 330, promptY = 332}
local vector2 = Vector2.new(0, 470)
local v16 = {small = 10, medium = 20, large = 40, starter = 0}
local v17 = {small = {10, 20, 40, 80}, medium = {20, 40, 80, 160}, large = {40, 80, 160, 320}, starter = {10, 20, 40, 80}}

function v9.Init(a18)
    --[[
      name: Init
      line: 127
      upvalues:
        color3FromRGB (copy, index: 1)
        replicatedStorage (copy, index: 2)
        players (copy, index: 3)
        v16 (copy, index: 4)
        v17 (copy, index: 5)
        tweenService (copy, index: 6)
        fontFace (copy, index: 7)
        lighting (copy, index: 8)
        v13 (copy, index: 9)
        vector2 (copy, index: 10)
        v14 (copy, index: 11)
        workspace (copy, index: 12)
        proximityPromptService (copy, index: 13)
        v12 (copy, index: 14)
        runService (copy, index: 15)
        contextActionService (copy, index: 16)
    ]]
    local v19
    local v20
    local buildChest
    local v22
    local v23
    local ui = a18.UI
    local theme = a18.Theme
    local state = a18.State
    local weaponInfo = a18.WeaponInfo
    local weaponIcon = a18.WeaponIcon
    local colors = theme.Colors
    local fonts = theme.Fonts
    local v31 = ui.Assets.Fx or {}
    local Fx = require(script.Parent.Parent.Fx)

    do
        local v33 = nil

        if const skinArt = script.Parent.Parent:FindFirstChild("SkinArt") then
            local success, result = pcall(require, skinArt)

            if success then
                if type(result) ~= "table" then
                    v19 = v33
                else
                    v19 = result
                end
            else
                v19 = v33
            end
        else
            v19 = v33
        end
    end

    if not v19 or typeof(v19.TICKET_COLOR) ~= "Color3" then
        v20 = color3FromRGB(255, 140, 78)
    else
        v20 = v19.TICKET_COLOR
    end

    local Signal = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Signal"))
    local localPlayer = players.LocalPlayer
    local dropReveal = {Changed = Signal.new()}
    a18.DropReveal = dropReveal
    local shared = replicatedStorage:WaitForChild("Shared")
    local result = nil
    local timestamp = -math.huge

    local function shards()
        --[[
          name: shards
          line: 156
          upvalues:
            result (ref,  index: 1)
            timestamp (ref,  index: 2)
            shared (copy, index: 3)
        ]]
        if not result then
            if os.clock() - timestamp < 5 then
                return nil
            end

            timestamp = os.clock()
            local shards = shared:FindFirstChild("Shards")

            if shards and shards:IsA("ModuleScript") then
                local success, result2 = pcall(require, shards)

                if success and type(result2) == "table" then
                    result = result2
                end
            end
        end

        return result
    end

    local v47 = nil

    local function sizeOf(a49)
        --[[
          name: sizeOf
          line: 174
          upvalues:
            v47 (ref,  index: 1)
            shared (copy, index: 2)
        ]]
        if not v47 then
            local success, result = pcall(require, (shared:FindFirstChild("Unlocks")))

            if not success or type(result) ~= "table" then
                v47 = {}
            else
                v47 = result
            end
        end

        if type(v47.SizeOf) == "function" then
            local success, result = pcall(v47.SizeOf, a49)

            if success and type(result) == "string" then
                return result
            end
        end

        return "medium"
    end

    do
        local function unlockCost(a55)
            --[[
              name: unlockCost
              line: 188
              upvalues:
                shards (copy, index: 1)
                v16 (copy, index: 2)
                sizeOf (copy, index: 3)
            ]]
            local v56 = shards()

            if v56 and type(v56.UnlockCost) == "function" then
                local success, result = pcall(v56.UnlockCost, a55)

                if success and type(result) == "number" then
                    return result
                end
            end

            return v16[sizeOf(a55)] or 20
        end
    end

    local function upgradeCost(item, key: number)
        --[[
          name: upgradeCost
          line: 198
          upvalues:
            shards (copy, index: 1)
            v17 (copy, index: 2)
            sizeOf (copy, index: 3)
        ]]
        local v62 = shards()

        if v62 and type(v62.UpgradeCost) == "function" then
            local success, result = pcall(v62.UpgradeCost, item, key)
            if success then
                if type(result) ~= "number" then
                    return nil
                end

                return result
            end
        end

        local v65 = v17[sizeOf(item)] or v17.medium

        return v65[key]
    end

    local function catColor(item)
        --[[
          name: catColor
          line: 209
          upvalues:
            a18 (copy, index: 1)
            weaponInfo (copy, index: 2)
            colors (copy, index: 3)
        ]]
        local economy = a18.Economy

        if economy and type(economy.CategoryColor) == "function" then
            local success, result = pcall(economy.CategoryColor, item)

            if success and typeof(result) == "Color3" then
                return result
            end
        end

        local v71 = weaponInfo.Get(item)

        return v71 and weaponInfo.CATEGORY_COLORS and weaponInfo.CATEGORY_COLORS[v71.category]
            or colors.Accent
    end

    do
        local function catWord(a73)
            --[[
              name: catWord
              line: 220
              upvalues:
                weaponInfo (copy, index: 1)
            ]]
            local v74 = weaponInfo.Get(a73)
            return v74 and weaponInfo.CATEGORY_SINGULAR and weaponInfo.CATEGORY_SINGULAR[v74.category]
                or "ITEM"
        end
    end

    local function normStack(stack)
        --[[
          name: normStack
          line: 239
          upvalues:
            shards (copy, index: 1)
            v16 (copy, index: 2)
            sizeOf (copy, index: 3)
            upgradeCost (copy, index: 4)
        ]]
        if type(stack) ~= "table" or type(stack.item) ~= "string" then
            return nil
        end

        local v77
        local item = stack.item
        local shards2 = math.max(0, (math.floor((tonumber(stack.shards) or 0))))
        local before = math.max(0, (math.floor((tonumber(stack.before) or 0))))
        local levelBefore = math.max(0, (math.floor((tonumber(stack.levelBefore) or 0))))
        local v82 = {unlocked = false, ready = false, surplus = 0, needAfter = nil, item = item, shards = shards2, before = before, levelBefore = levelBefore, total = before + shards2, bonus = stack.bonus == true}
        local number = tonumber(stack.need)

        if levelBefore <= 0 then
            local v84

            if number then
                if not (0 < number) then
                    local v85 = shards()

                    if not v85 or type(v85.UnlockCost) ~= "function" then
                        v84 = v16[sizeOf(item)] or 20
                    else
                        local success, result = pcall(v85.UnlockCost, item)

                        if not success or type(result) ~= "number" then
                            v84 = v16[sizeOf(item)] or 20
                        else
                            v84 = result
                        end
                    end
                else
                    v84 = number
                end
            else
                local v85 = shards()

                if not v85 or type(v85.UnlockCost) ~= "function" then
                    v84 = v16[sizeOf(item)] or 20
                else
                    local success, result = pcall(v85.UnlockCost, item)

                    if not success or type(result) ~= "number" then
                        v84 = v16[sizeOf(item)] or 20
                    else
                        v84 = result
                    end
                end
            end

            v82.need = math.max(1, v84)
            v82.unlocked = stack.unlocked == true or v82.need <= v82.total

            if not v82.unlocked then
                return v82
            end

            v82.surplus = math.max(0, v82.total - v82.need)
            v82.needAfter = upgradeCost(item, 1)
            local v88 = stack.ready == true

            if v88 or v82.needAfter == nil then
                v82.ready = v88
                return v82
            end

            local surplus = v82.surplus
            v88 = v82.needAfter <= surplus
            v82.ready = v88

            return v82
        end

        if number == nil then
            v82.need = upgradeCost(item, levelBefore)
        else
            v82.need = if 0 < number then number else nil
        end

        local number2 = tonumber(stack.after)

        if number2 and before <= number2 then
            v82.total = number2
        end

        local v91 = stack.ready == true

        if not v91 and v82.need ~= nil then
            local total = v82.total
            v91 = v82.need <= total
        end

        v82.ready = v91
        v77 = v82

        return v77
    end

    local function normReveal(raw)
        --[[
          name: normReveal
          line: 277
          upvalues:
            normStack (copy, index: 1)
        ]]
        if type(raw) ~= "table" then
            return nil
        end

        local source
        local pass
        local v97 = raw.kind ~= "golden" and raw.kind ~= "victory" and raw.kind ~= "pass" and "drop"
            or raw.kind
        local stacks = {}

        if type(raw.stacks) == "table" then
            for _, stack in raw.stacks do
                if const v101 = normStack(stack) then
                    table.insert(stacks, v101)
                end
            end
        end

        local ticket = nil

        if type(raw.ticket) == "table" then
            local number = tonumber(raw.ticket.chance) or 0

            if 0 < number then
                local v104 = math.max(0, (math.floor((tonumber(raw.ticket.count) or 0))))
                local v105 = raw.ticket.won == true or 0 < v104
                ticket = {chance = number, won = v105}
                ticket.count = if v105 then math.max(1, v104) else 0
            end
        end

        local v106 = {id = tostring((raw.id or "")), kind = v97}

        if type(raw.source) ~= "string" then
            source = "match"
        else
            source = raw.source
        end

        v106.source = source
        v106.stacks = stacks
        v106.xp = tonumber(raw.xp)
        v106.overflow = tonumber(raw.overflow)
        v106.ticket = ticket

        if v97 == "pass" and type(raw.pass) == "table" then
            pass = raw.pass
        else
            pass = nil
        end

        v106.pass = pass
        v106.raw = raw

        return v106
    end

    dropReveal.Normalize = normReveal

    do
        local v107 = nil

        if const dropModels = script.Parent.Parent:FindFirstChild("DropModels") then
            local success, result2 = pcall(require, dropModels)

            if success then
                if type(result2) ~= "table" then
                    v22 = v107
                else
                    v22 = result2
                end
            else
                v22 = v107
            end
        else
            v22 = v107
        end
    end

    local pace = 1
    local hasRun = false
    local v113 = {}
    local v114 = nil
    local count = 0
    local v116 = false

    local function strokeFor(a118, a119)
        --[[
          name: strokeFor
          line: 338
        ]]
        local v120 = if a118:IsA("TextLabel") then a118:FindFirstChildWhichIsA("UIStroke") else nil
        if not v120 then
            return nil, 1
        end

        local v121 = v120:GetAttribute("Authored")

        if type(v121) ~= "number" then
            v121 = v120.Transparency
            v120:SetAttribute("Authored", v121)
        end

        if 0.99 <= a119 then
            return v120, 1
        end

        return v120, v121 + ((1 - v121) * a119)
    end

    do
        local function setTT(tt, textTransparency)
            --[[
              name: setTT
              line: 350
              upvalues:
                strokeFor (copy, index: 1)
            ]]
            tt.TextTransparency = textTransparency
            local v125, transparency = strokeFor(tt, textTransparency)
            if v125 then
                v125.Transparency = transparency
            end
        end
    end

    local function tw(instance, a129, propertyTable, easingStyle: Enum.EasingStyle?, easingDirection: Enum.EasingDirection?, a133)
        --[[
          name: tw
          line: 357
          upvalues:
            pace (ref,  index: 1)
            tweenService (copy, index: 2)
            v114 (ref,  index: 3)
            strokeFor (copy, index: 4)
        ]]
        local easingStyle2
        local v135 = TweenInfo.new
        local v136 = math.max(0, a129 * pace)

        if easingStyle then
            easingStyle2 = easingStyle
        else
            easingStyle2 = Enum.EasingStyle.Quint
        end

        v135 = v135(v136, easingStyle2, (easingDirection or Enum.EasingDirection.Out), 0, false, (a133 or 0) * pace)
        local tween = tweenService:Create(instance, v135, propertyTable)
        tween:Play()

        if v114 and v114.group then
            table.insert(v114.group, {tween, instance, propertyTable})
        end

        if propertyTable.TextTransparency ~= nil then
            local instance2, transparency = strokeFor(instance, propertyTable.TextTransparency)
            if instance2 then
                local propertyTable2 = {Transparency = transparency}
                tweenService:Create(instance2, v135, propertyTable2):Play()

                if v114 and v114.group then
                    table.insert(v114.group, {nil, instance2, propertyTable2})
                end
            end
        end

        return tween
    end

    local function finishGroup()
        --[[
          name: finishGroup
          line: 377
          upvalues:
            v114 (ref, index: 1)
        ]]
        if not v114 or not v114.group then
            return
        end

        for _, v143 in v114.group do
            if v143[1] then
                v143[1]:Cancel()
            end

            for v144, v145 in v143[3] do
                pcall(
                    function()
                        --[[
                          line: 386
                          upvalues:
                            v143 (copy, index: 1)
                            v144 (copy, index: 2)
                            v145 (copy, index: 3)
                        ]]
                        v143[2][v144] = v145
                    end
                )
            end
        end

        table.clear(v114.group)
    end

    local v146 = {y = 0, yaw = 0, roll = 0, pitch = 0, sq = 0, lid = 0, s = 1, raysSpin = 8, glow = 0}
    local v147 = {}
    local v148 = {
        linear = (function(a149)
            --[[
              name: linear
              line: 398
            ]]
            return a149
        end),
        outQuad = (function(a150)
            --[[
              name: outQuad
              line: 401
            ]]
            return 1 - ((1 - a150) * (1 - a150))
        end),
        inQuad = (function(a151)
            --[[
              name: inQuad
              line: 404
            ]]
            return a151 * a151
        end),
        outCubic = (function(a152)
            --[[
              name: outCubic
              line: 407
            ]]
            return 1 - ((function(...) return (...) ^ 3 end)(((1 - a152))))
        end),
        inOutSine = (function(a153)
            --[[
              name: inOutSine
              line: 410
            ]]
            return -(math.cos(math.pi * a153) - 1) / 2
        end),
        outBack = (function(a154)
            --[[
              name: outBack
              line: 413
            ]]
            return 1 + (2.9 * ((function(...) return (...) ^ 3 end)(((a154 - 1))))) + (1.9 * ((function(...) return (...) ^ 2 end)(((a154 - 1)))))
        end)
    }

    local function animate(key: string, a157)
        --[[
          name: animate
          line: 419
          upvalues:
            v148 (copy, index: 1)
            v147 (copy, index: 2)
        ]]
        local v158 = {}

        for _, v160 in a157 do
            local v161 = {t = 0, from = nil, to = v160[1], dur = math.max(0.001, v160[2]), ease = v148[v160[3]
                or "outQuad"]
                or v148.outQuad}
            v161.delay = v160[4] or 0
            table.insert(v158, v161)
        end

        v147[key] = v158
    end

    do
        local function snapAnims()
            --[[
              name: snapAnims
              line: 426
              upvalues:
                v147 (copy, index: 1)
                v146 (copy, index: 2)
            ]]
            for v163, v164 in v147 do
                if const v165 = v164[#v164] then
                    v146[v163] = v165.to
                end
            end

            table.clear(v147)
        end
    end

    local function stepAnims(a167)
        --[[
          name: stepAnims
          line: 435
          upvalues:
            v147 (copy, index: 1)
            v146 (copy, index: 2)
        ]]
        for v168, v169 in v147 do
            local v170 = false
            local v171 = v169[1]

            if v171 then
                if not (0 < v171.delay) then
                    v170 = true
                else
                    v171.delay -= a167

                    if not (0 < v171.delay) then
                        a167 = -v171.delay
                        v171.delay = 0
                        v170 = true
                    end
                end
            else
                v147[v168] = nil
            end

            if v170 then
                if v171.from == nil then
                    v171.from = v146[v168]
                end

                v171.t += a167
                local v172 = math.min(1, v171.t / v171.dur)
                v146[v168] = v171.from + ((v171.to - v171.from) * v171.ease(v172))

                if 1 <= v172 then
                    table.remove(v169, 1)

                    if #v169 == 0 then
                        v147[v168] = nil
                    end
                end
            end
        end
    end

    local v173 = {}
    local v174 = nil
    local cframe = CFrame.new()
    local cframe2 = CFrame.new()
    local cFrame = CFrame.lookAt(Vector3.new(0, 4.800000190734863, -14), Vector3.new(0, 2.799999952316284, 0))

    local function build()
        --[[
          name: build
          line: 474
          upvalues:
            hasRun (ref,  index: 1)
            ui (copy, index: 2)
            a18 (copy, index: 3)
            v113 (copy, index: 4)
            colors (copy, index: 5)
            v31 (copy, index: 6)
            Fx (copy, index: 7)
            color3FromRGB (copy, index: 8)
            cFrame (copy, index: 9)
            theme (copy, index: 10)
            fonts (copy, index: 11)
            fontFace (copy, index: 12)
            v19 (ref,  index: 13)
        ]]
        local transparency, v180
        local transparency2, v182
        local transparency3, v184
        local v185
        local transparency4, v187
        local transparency5, v189
        local transparency6, v191

        if hasRun then
            return
        end

        hasRun = true
        local gui, v193 = ui.Screen("TR_Reveal", 30, a18.PlayerGui, {fullBleed = true})
        gui.Enabled = true
        v113.gui = gui
        v113.canvas = v193
        local ui2 = ui.new("Frame", {Name = "Reveal", Visible = false, Size = UDim2.fromScale(1, 1), Parent = v193})
        v113.root = ui2
        v113.dim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = ui2})
        v113.tint = ui.new("ImageLabel", {Name = "Tint", ImageTransparency = 1, ZIndex = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.3, 1.6), Image = ui.Assets.Icons.Glow
            or "", Parent = ui2})
        v113.vignette = ui.new("ImageLabel", {Name = "Vignette", ImageTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1), Image = v31.Vignette
            or "", ImageColor3 = colors.Void, ScaleType = Enum.ScaleType.Stretch, Parent = ui2})
        v113.flash = ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, ZIndex = 20, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Accent, Parent = ui2})
        v113.catcher = ui.new("TextButton", {Name = "Input", Modal = true, Selectable = false, ZIndex = 3, Size = UDim2.fromScale(1, 1), Parent = ui2})
        local ui3 = ui.new("Frame", {Name = "Stage", ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(0, 0), Parent = ui2})
        v113.stage = ui3
        v113.stageScale = ui.new("UIScale", {Parent = ui3})
        local ui4 = ui.new("Frame", {Name = "Shaker", ZIndex = 4, Size = UDim2.fromOffset(0, 0), Parent = ui3})
        v113.shaker = ui4

        local function img(name: string, a199, zIndex: number, options)
            --[[
              name: img
              line: 518
              upvalues:
                ui4 (copy, index: 1)
                ui (copy, index: 2)
            ]]
            local v202 = options or {}
            v202.Name = name
            local v203 = v202.AnchorPoint or Vector2.new(0.5, 0.5)
            v202.AnchorPoint = v203
            v202.Image = a199 or ""
            v202.ImageTransparency = v202.ImageTransparency == nil and 1 or v202.ImageTransparency
            v202.ZIndex = zIndex
            v202.Parent = v202.Parent or ui4

            return ui.new("ImageLabel", v202)
        end

        v113.raysHolder = ui.new("Frame", {Name = "RaysHolder", ZIndex = 4, Size = UDim2.fromOffset(0, 0), Parent = ui4})
        v113.raysScale = ui.new("UIScale", {Parent = v113.raysHolder})
        v113.raysA = img("RaysA", v31.Rays, 4, {Size = UDim2.fromOffset(1100, 1100), Parent = v113.raysHolder})
        v113.raysB = img("RaysB", v31.RaysThin, 4, {Size = UDim2.fromOffset(1250, 1250), Parent = v113.raysHolder})
        v113.halo = img("Halo", ui.Assets.Icons.Glow, 5, {Size = UDim2.fromOffset(620, 620), Parent = v113.raysHolder})
        v113.backLayer = ui.new("Frame", {Name = "BackFx", ZIndex = 6, Size = UDim2.fromOffset(0, 0), Parent = ui4})
        v113.backPool = Fx.Pool(v113.backLayer, 60, 6)
        v113.floorRing = img("FloorRing", v31.GlowRing, 6, {Size = UDim2.fromOffset(200, 50)})
        v113.shadow = img("Shadow", ui.Assets.Icons.Glow, 6, {Size = UDim2.fromOffset(380, 76), ImageColor3 = colors.Void})
        v113.beam = img("Beam", v31.Beam, 7, {AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(220, 620)})
        v113.chestHolder = ui.new("Frame", {Name = "Chest", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(600, 600), Parent = ui4})
        v113.chestScale = ui.new("UIScale", {Parent = v113.chestHolder})
        v113.chestGlow = img("ChestGlow", ui.Assets.Icons.Glow, 7, {Size = UDim2.fromOffset(540, 460), Position = UDim2.fromScale(0.5, 0.6), Parent = v113.chestHolder})
        local ui5 = ui.new("ViewportFrame", {Name = "View", LightDirection = Vector3.new(0.44999998807907104, -1, 0.550000011920929), ZIndex = 8, Size = UDim2.fromScale(1, 1), Ambient = color3FromRGB(150, 146, 150), LightColor = color3FromRGB(255, 244, 228), Parent = v113.chestHolder})
        v113.vpf = ui5
        local camera = Instance.new("Camera")
        camera.FieldOfView = 28
        camera.CFrame = cFrame
        camera.Parent = ui5
        ui5.CurrentCamera = camera
        v113.cam = camera
        v113.leak = img("Leak", ui.Assets.Icons.Glow, 9, {Size = UDim2.fromOffset(300, 90), Parent = v113.chestHolder})
        v113.leakFlare = img("LeakFlare", v31.Flare, 9, {Size = UDim2.fromOffset(420, 44), Parent = v113.chestHolder})
        v113.counter = ui.new("Frame", {Name = "Counter", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(74, 50), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.05, Visible = false, ZIndex = 10, (ui.Corner(theme.Radius.Pill)), Parent = ui4})
        v113.counterStroke = ui.Stroke(colors.Accent, 2, 0.2)
        v113.counterStroke.Parent = v113.counter
        v113.counterText = ui.new("TextLabel", {Text = "x3", TextSize = 30, ZIndex = 11, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = v113.counter})
        v113.frontLayer = ui.new("Frame", {Name = "FrontFx", ZIndex = 14, Size = UDim2.fromOffset(0, 0), Parent = ui4})
        v113.frontPool = Fx.Pool(v113.frontLayer, 120, 14)

        local function headline(name: string, textSize: number, zIndex: number)
            --[[
              name: headline
              line: 588
              upvalues:
                ui (copy, index: 1)
                fontFace (copy, index: 2)
                colors (copy, index: 3)
                ui4 (copy, index: 4)
            ]]
            return ui.new("TextLabel", {Text = "", TextTransparency = 1, Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(1200, textSize * 1.2), FontFace = fontFace, TextSize = textSize, TextColor3 = colors.Text, ZIndex = zIndex, Parent = ui4})
        end

        v113.titleShadow = headline("TitleShadow", 64, 15)
        v113.titleShadow.TextColor3 = colors.Void
        v113.title = headline("Title", 64, 16)
        v113.titleScale = ui.new("UIScale", {Parent = v113.title})
        v113.titleShadowScale = ui.new("UIScale", {Parent = v113.titleShadow})
        v113.titleGrad = ui.new("UIGradient", {Rotation = 90, Parent = v113.title})
        v113.subtitle = ui.new("TextLabel", {Name = "Subtitle", Text = "", TextSize = 22, TextTransparency = 1, ZIndex = 16, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(800, 30), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = ui4})
        ui.TextStroke(colors.Void, 1.5, 0.5).Parent = v113.subtitle
        local subtitle = v113.subtitle
        subtitle.TextTransparency = 1

        if const v211 = if subtitle:IsA("TextLabel") then subtitle:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v211:GetAttribute("Authored"))) ~= "number" then
                v211:SetAttribute("Authored", v211.Transparency)
            end

            transparency = 1
            v180 = v211
        else
            transparency = 1
            v180 = nil
        end

        if v180 then
            v180.Transparency = transparency
        end

        v113.prompt = ui.new("Frame", {Name = "OpenPrompt", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(190, 52), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.15, Visible = false, ZIndex = 16, ClipsDescendants = true, (ui.Corner(theme.Radius.Pill)), Parent = ui4})
        v113.promptScale = ui.GetScaleObj(v113.prompt, "AnimScale")
        v113.promptStroke = ui.Stroke(colors.Accent, 2, 0.25)
        v113.promptStroke.Parent = v113.prompt
        v113.promptFill = ui.new("Frame", {Name = "Auto", BackgroundTransparency = 0.55, ZIndex = 16, Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Accent, Parent = v113.prompt})
        v113.promptText = ui.new("TextLabel", {Text = "OPEN", TextSize = 26, ZIndex = 17, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = v113.prompt})
        local ui6 = ui.new("Frame", {Name = "Card", Visible = false, ZIndex = 12, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(232, 322), Parent = ui4})
        v113.card = ui6
        v113.cardScale = ui.new("UIScale", {Parent = ui6})
        v113.cardGlow = img("CardGlow", ui.Assets.Icons.Glow, 11, {Size = UDim2.fromOffset(487.20000000000005, 611.8), Position = UDim2.fromScale(0.5, 0.5), Parent = ui6})
        local ui7 = ui.new("Frame", {Name = "Back", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 12, (ui.Corner(18)), Parent = ui6})
        v113.backGrad = ui.new("UIGradient", {Rotation = 90, Parent = ui7})
        v113.backStroke = ui.Stroke(colors.Accent, 3, 0.1)
        v113.backStroke.Parent = ui7
        v113.backArt = img("Art", v31.CardBack, 13, {ImageTransparency = 0.15, AnchorPoint = Vector2.zero, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Stretch, Parent = ui7})
        v113.back = ui7
        local ui8 = ui.new("Frame", {Name = "Face", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), Visible = false, ZIndex = 12, (ui.Corner(18)), Parent = ui6})
        v113.faceGrad = ui.new("UIGradient", {Rotation = 90, Parent = ui8})
        v113.faceStroke = ui.Stroke(colors.Accent, 3, 0.05)
        v113.faceStroke.Parent = ui8
        v113.face = ui8
        local ui9 = ui.new("Frame", {Name = "Well", Position = UDim2.fromOffset(10, 10), Size = UDim2.new(1, -20, 0, 206), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = 13, (ui.Corner(12)), Parent = ui8})
        v113.well = ui9
        v113.wellGlow = img("WellGlow", ui.Assets.Icons.Glow, 13, {ImageTransparency = 0.5, Size = UDim2.fromScale(1.1, 1.1), Position = UDim2.fromScale(0.5, 0.5), Parent = ui9})
        v113.icon = ui.new("Frame", {Name = "Icon", ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(196, 196), Parent = ui9})
        v113.iconScale = ui.new("UIScale", {Parent = v113.icon})
        v113.tag = ui.new("Frame", {Name = "Tag", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 6), Size = UDim2.fromOffset(74, 26), BackgroundColor3 = colors.Gold, ZIndex = 15, (ui.Corner(theme.Radius.Pill)), Parent = ui9})
        v113.tagText = ui.new("TextLabel", {Text = "NEW", TextSize = 16, ZIndex = 16, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.TextDark, Parent = v113.tag})
        v113.cat = ui.new("TextLabel", {Name = "Category", Text = "BOW", TextSize = 14, ZIndex = 16, Position = UDim2.fromOffset(10, 8), Size = UDim2.fromOffset(150, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = ui9})
        v113.name = ui.new("TextLabel", {Name = "ItemName", Text = "", TextSize = 26, ZIndex = 14, Position = UDim2.fromOffset(12, 222), Size = UDim2.new(1, -24, 0, 30), FontFace = fonts.Display, TextColor3 = colors.Text, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui8})
        ui.TextStroke(colors.Void, 1.5, 0.4).Parent = v113.name
        v113.count = ui.new("Frame", {Name = "Count", ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 258), Size = UDim2.fromOffset(160, 50), Parent = ui8})
        v113.countScale = ui.new("UIScale", {Parent = v113.count})
        v113.gem = img("Gem", v31.Gem, 15, {ImageTransparency = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(40, 40), Parent = v113.count})
        v113.countText = ui.new("TextLabel", {Name = "N", Text = "x0", TextSize = 40, ZIndex = 15, Position = UDim2.fromOffset(54, 0), Size = UDim2.new(1, -54, 1, 0), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Left, Parent = v113.count})
        ui.TextStroke(colors.Void, 2, 0.35).Parent = v113.countText
        v113.sheen = ui.new("Frame", {Name = "Sheen", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, ZIndex = 17, (ui.Corner(18)), Parent = ui6})
        v113.sheenGrad = ui.new("UIGradient", {Rotation = 25, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.42, 1), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(0.58, 1), NumberSequenceKeypoint.new(1, 1)}), Offset = Vector2.new(-1, 0), Parent = v113.sheen})
        v113.stamp = ui.new("Frame", {Name = "Stamp", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 158), Size = UDim2.fromOffset(250, 52), BackgroundColor3 = colors.Success, Rotation = -8, Visible = false, ZIndex = 18, (ui.Corner(12)), Parent = ui6})
        ui.Gradient(theme.Lighten(colors.Success, 0.12), colors.SuccessDark, 90).Parent = v113.stamp
        ui.Stroke(color3FromRGB(200, 255, 214), 3, 0.15).Parent = v113.stamp
        v113.stampScale = ui.new("UIScale", {Parent = v113.stamp})
        ui.Icon("chevUp", 26, colors.Text, {ZIndex = 19, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, -1), Parent = v113.stamp})
        ui.new("TextLabel", {Text = "UPGRADE READY", TextSize = 25, ZIndex = 19, Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -46, 1, 0), FontFace = fonts.Display, Parent = v113.stamp})
        local ui10 = ui.new("Frame", {Name = "Bar", Visible = false, ZIndex = 12, AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(330, 62), Parent = ui4})
        v113.barBox = ui10
        v113.barCaption = ui.new("TextLabel", {Name = "Caption", Text = "", RichText = true, TextSize = 17, ZIndex = 12, Size = UDim2.new(1, 0, 0, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = ui10})
        ui.TextStroke(colors.Void, 1.5, 0.45).Parent = v113.barCaption
        local ui11 = ui.new("Frame", {Name = "Track", Position = UDim2.fromOffset(0, 28), Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, ClipsDescendants = true, ZIndex = 12, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Stroke, 1.5, 0.75)), Parent = ui10})
        v113.track = ui11
        v113.barFill = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 13, (ui.Corner(theme.Radius.Pill)), Parent = ui11})
        v113.barGrad = ui.new("UIGradient", {Rotation = 90, Parent = v113.barFill})
        v113.barText = ui.new("TextLabel", {Name = "N", Text = "", TextSize = 20, ZIndex = 15, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = ui11})
        ui.TextStroke(colors.Void, 2, 0.3).Parent = v113.barText
        v113.barHead = img("Head", v31.Sparkle, 14, {Position = UDim2.fromOffset(0, 43), Size = UDim2.fromOffset(54, 54), Parent = ui10})
        v113.barFlash = ui.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Gold, BackgroundTransparency = 1, ZIndex = 14, (ui.Corner(theme.Radius.Pill)), Parent = ui11})
        local ui12 = ui.new("Frame", {Name = "NewItem", Visible = false, ZIndex = 13, Size = UDim2.fromOffset(0, 0), Parent = ui4})
        v113.newRoot = ui12
        v113.newDim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 20, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(6000, 4000), BackgroundColor3 = colors.Void, Parent = ui12})
        v113.newRaysA = img("RaysA", v31.Rays, 21, {Size = UDim2.fromOffset(1300, 1300), Position = UDim2.fromOffset(0, -40), Parent = ui12})
        v113.newRaysB = img("RaysB", v31.RaysThin, 21, {Size = UDim2.fromOffset(1500, 1500), Position = UDim2.fromOffset(0, -40), Parent = ui12})
        v113.newGlow = img("Glow", ui.Assets.Icons.Glow, 22, {Size = UDim2.fromOffset(760, 760), Position = UDim2.fromOffset(0, -40), Parent = ui12})
        v113.newRing = img("Ring", v31.GlowRing, 22, {Size = UDim2.fromOffset(200, 200), Position = UDim2.fromOffset(0, -40), Parent = ui12})
        v113.newFlare = img("Flare", v31.Flare, 25, {Size = UDim2.fromOffset(1400, 140), Position = UDim2.fromOffset(0, -270), Parent = ui12})
        v113.newItem = ui.new("Frame", {Name = "Item", ZIndex = 23, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, -40), Size = UDim2.fromOffset(400, 400), Parent = ui12})
        v113.newItemScale = ui.new("UIScale", {Parent = v113.newItem})

        local function newText(name: string, textSize: number, zIndex: number, a223)
            --[[
              name: newText
              line: 820
              upvalues:
                ui (copy, index: 1)
                fontFace (copy, index: 2)
                colors (copy, index: 3)
                ui12 (copy, index: 4)
            ]]
            local v224
            local newUi = ui.new
            local v226 = {Text = "", TextTransparency = 1, Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(1400, textSize * 1.25)}

            if a223 then
                v224 = a223
            else
                v224 = fontFace
            end

            v226.FontFace = v224
            v226.TextSize = textSize
            v226.TextColor3 = colors.Text
            v226.ZIndex = zIndex
            v226.Parent = ui12

            return newUi("TextLabel", v226)
        end

        v113.newAura = newText("Aura", 104, 24)
        v113.newAuraScale = ui.new("UIScale", {Parent = v113.newAura})
        v113.newShadow = newText("Shadow", 104, 24)
        v113.newShadow.TextColor3 = colors.Void
        v113.newShadowScale = ui.new("UIScale", {Parent = v113.newShadow})
        v113.newHead = newText("Headline", 104, 26)
        v113.newHeadScale = ui.new("UIScale", {Parent = v113.newHead})
        v113.newHeadGrad = ui.new("UIGradient", {Rotation = 90, Parent = v113.newHead})
        v113.newName = newText("ItemName", 50, 26, fonts.Display)
        ui.TextStroke(colors.Void, 2, 0.35).Parent = v113.newName
        v113.newSub = newText("Sub", 20, 26, fonts.Heavy)
        v113.newSub.TextColor3 = colors.TextDim
        ui.TextStroke(colors.Void, 1.5, 0.45).Parent = v113.newSub
        local newName = v113.newName
        newName.TextTransparency = 1

        if const v228 = if newName:IsA("TextLabel") then newName:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v228:GetAttribute("Authored"))) ~= "number" then
                v228:SetAttribute("Authored", v228.Transparency)
            end

            transparency2 = 1
            v182 = v228
        else
            transparency2 = 1
            v182 = nil
        end

        if v182 then
            v182.Transparency = transparency2
        end

        local newSub = v113.newSub
        newSub.TextTransparency = 1

        if const v230 = if newSub:IsA("TextLabel") then newSub:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v230:GetAttribute("Authored"))) ~= "number" then
                v230:SetAttribute("Authored", v230.Transparency)
            end

            transparency3 = 1
            v184 = v230
        else
            transparency3 = 1
            v184 = nil
        end

        if v184 then
            v184.Transparency = transparency3
        end

        local ui13 = ui.new("Frame", {Name = "TicketRoll", Visible = false, ZIndex = 12, Size = UDim2.fromOffset(0, 0), Parent = ui4})
        v113.tkRoot = ui13
        v113.tkGlow = img("TicketGlow", ui.Assets.Icons.Glow, 12, {Size = UDim2.fromOffset(420, 420), Parent = ui13})
        v113.tkGroup = ui.new("CanvasGroup", {Name = "Ticket", ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(190, 190), Parent = ui13})
        v113.tkScale = ui.new("UIScale", {Parent = v113.tkGroup})
        v113.tkFlip = ui.new("Frame", {Name = "Flip", ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.82, 0.82), Parent = v113.tkGroup})
        local v232 = nil

        if v19 then
            if v19.TicketIcon then
                local success, result = pcall(v19.TicketIcon, 190, nil, {ZIndex = 13})

                if success then
                    if typeof(result) ~= "Instance" then
                        v185 = v232
                    else
                        v185 = result
                    end
                else
                    v185 = v232
                end
            else
                v185 = v232
            end
        else
            v185 = v232
        end

        if not v185 and a18.Wallet and a18.Wallet.Icon then
            local success, result = pcall(a18.Wallet.Icon, "tickets", 190, {ZIndex = 13})

            if success and typeof(result) == "Instance" then
                v185 = result
            end
        end

        v185 = v185 or ui.Image((ui.Assets.Icons.Ticket or ""), {ZIndex = 13})
        local v237 = v185
        v237.AnchorPoint = Vector2.new(0.5, 0.5)
        v237.Position = UDim2.fromScale(0.5, 0.5)
        v237.Size = UDim2.fromScale(1, 1)
        v237.Parent = v113.tkFlip

        for _, descendant in v237:GetDescendants() do
            if descendant:IsA("ImageLabel") then
                descendant.ScaleType = Enum.ScaleType.Stretch
            end
        end

        if v185:IsA("ImageLabel") then
            v185.ScaleType = Enum.ScaleType.Stretch
        end

        v113.tkChance = ui.new("TextLabel", {AutoLocalize = false, Name = "Chance", Text = "", TextSize = 34, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(300, 40), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = ui13})
        ui.TextStroke(colors.Void, 2, 0.35).Parent = v113.tkChance
        local tkChance = v113.tkChance
        tkChance.TextTransparency = 1

        if const v241 = if tkChance:IsA("TextLabel") then tkChance:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v241:GetAttribute("Authored"))) ~= "number" then
                v241:SetAttribute("Authored", v241.Transparency)
            end

            transparency4 = 1
            v187 = v241
        else
            transparency4 = 1
            v187 = nil
        end

        if v187 then
            v187.Transparency = transparency4
        end

        v113.tkWin = ui.new("TextLabel", {AutoLocalize = false, Name = "Won", Text = "", TextSize = 54, Visible = false, ZIndex = 15, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(600, 64), FontFace = fontFace, TextColor3 = colors.Gold, Parent = ui13})
        ui.TextStroke(colors.Void, 3, 0.25).Parent = v113.tkWin
        v113.tkWinScale = ui.new("UIScale", {Parent = v113.tkWin})
        local tkWin = v113.tkWin
        tkWin.TextTransparency = 1

        if const v243 = if tkWin:IsA("TextLabel") then tkWin:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v243:GetAttribute("Authored"))) ~= "number" then
                v243:SetAttribute("Authored", v243.Transparency)
            end

            transparency5 = 1
            v189 = v243
        else
            transparency5 = 1
            v189 = nil
        end

        if v189 then
            v189.Transparency = transparency5
        end

        local ui14 = ui.new("Frame", {Name = "Summary", Visible = false, ZIndex = 12, Size = UDim2.fromOffset(0, 0), Parent = ui4})
        v113.sumRoot = ui14
        v113.sumRow = ui.new("Frame", {Name = "Row", ZIndex = 12, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, -40), Size = UDim2.fromOffset(0, 0), Parent = ui14})
        v113.sumTotals = ui.new("TextLabel", {AutoLocalize = false, Name = "Totals", Text = "", RichText = true, TextSize = 28, ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, 150), Size = UDim2.fromOffset(900, 34), FontFace = fonts.Display, Parent = ui14})
        ui.TextStroke(colors.Void, 2, 0.35).Parent = v113.sumTotals
        local sumTotals = v113.sumTotals
        sumTotals.TextTransparency = 1

        if const v246 = if sumTotals:IsA("TextLabel") then sumTotals:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v246:GetAttribute("Authored"))) ~= "number" then
                v246:SetAttribute("Authored", v246.Transparency)
            end

            transparency6 = 1
            v191 = v246
        else
            transparency6 = 1
            v191 = nil
        end

        if v191 then
            v191.Transparency = transparency6
        end

        v113.cont = ui.new("TextButton", {Name = "Continue", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, 236), Size = UDim2.fromOffset(280, 60), BackgroundColor3 = colors.Accent, ClipsDescendants = true, ZIndex = 16, (ui.Corner(theme.Radius.Pill)), Parent = ui14})
        v113.contGrad = ui.Gradient(theme.Lighten(colors.Accent, 0.12), colors.AccentDark, 90)
        v113.contGrad.Parent = v113.cont
        v113.contScale = ui.new("UIScale", {Parent = v113.cont})
        v113.contFill = ui.new("Frame", {Name = "Auto", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.8, ZIndex = 16, (ui.Corner(theme.Radius.Pill)), Parent = v113.cont})
        v113.contFillGrad = ui.new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.501, 1), NumberSequenceKeypoint.new(1, 1)}), Offset = Vector2.new(-0.5, 0), Parent = v113.contFill})
        ui.new("TextLabel", {Text = "CONTINUE", TextSize = 28, ZIndex = 17, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = v113.cont})
        v113.tiles = {}
        v113.skip = ui.new("TextButton", {Name = "Skip", AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(128, 52), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.12, Text = "", Visible = false, ZIndex = 30, ClipsDescendants = true, ui.Corner(10), (ui.Stroke(colors.Text, 1, 0.8)), Parent = ui2})
        v113.skipScale = ui.new("UIScale", {Parent = v113.skip})
        v113.skipFill = ui.new("Frame", {Name = "Hold", Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Text, BackgroundTransparency = 0.82, ZIndex = 30, (ui.Corner(10)), Parent = v113.skip})
        ui.new("TextLabel", {Text = "SKIP  ›", TextSize = 22, ZIndex = 31, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v113.skip})
        v113.safe = ui.new("ScreenGui", {Name = "TR_RevealSafe", IgnoreGuiInset = true, ResetOnSpawn = false, Parent = a18.PlayerGui})
        pcall(
            function()
                --[[
                  line: 993
                  upvalues:
                    v113 (copy, index: 1)
                ]]
                v113.safe.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
            end
        )
    end

    local function layout()
        --[[
          name: layout
          line: 999
          upvalues:
            hasRun (ref,  index: 1)
            ui (copy, index: 2)
            v113 (copy, index: 3)
        ]]
        local clampedValue
        local textSize

        if not hasRun then
            return
        end

        local v250 = ui.CanvasSize()
        local v251 = ui.TopInset()
        local scale = math.min(1, ((v250.Y - (v251 * 0.5)) - 6) / 780, (v250.X - 20) / 1200)
        v113.stageScale.Scale = scale
        v113.stage.Position = UDim2.new(0.5, 0, 0.5, (math.floor(v251 * 0.25)))
        local v253 = v250 * ui.Scale

        if not (v253.Y < 560) then
            clampedValue = math.clamp(v253.Y / 900, 0.6, 1.4)
        else
            clampedValue = math.clamp(v253.Y / 620, 0.5, 1)
        end

        local v254 = math.floor((clampedValue * 50) + 0.5) * 0.5
        local v255 = 0
        local v256 = 0

        if not ui.DebugDevice and 0 < v113.safe.AbsoluteSize.X then
            local v257 = v113.gui.AbsolutePosition + v113.gui.AbsoluteSize
            local v258 = v113.safe.AbsolutePosition + v113.safe.AbsoluteSize
            v255 = math.max(0, v257.X - v258.X)
            v256 = math.max(0, v257.Y - v258.Y)
        end

        local v259 = v255 + math.floor(math.clamp(v253.X * 0.0225, 12, 44) + 0.5) + v254
        local v260 = v256 + math.floor(math.clamp(v253.Y * 0.03, 10, 30) + 0.5) + v254
        v113.skip.Position = UDim2.new(1, -v259 / ui.Scale, 1, -v260 / ui.Scale)
        v113.skipScale.Scale = clampedValue / ui.Scale

        if v113.passPill then
            v113.passPill.Frame.Position = UDim2.new(1, -math.floor((v255 / ui.Scale) + 24), 0, (math.floor(v251 + 34)))
        end

        local compact = ui.Compact
        local subtitle = v113.subtitle

        if compact then
            textSize = 28
            textSize = v113
        else
            textSize = 22
            textSize = v113
        end

        subtitle.TextSize = textSize
        textSize.barCaption.TextSize = compact and 23 or 17
        textSize.barText.TextSize = compact and 25 or 20
        textSize.cat.TextSize = compact and 18 or 14
        textSize.tagText.TextSize = compact and 19 or 16
        textSize.tag.Size = if compact then UDim2.fromOffset(92, 30) else UDim2.fromOffset(74, 26)
        textSize.sumTotals.TextSize = compact and 34 or 28
        textSize.newSub.TextSize = compact and 26 or 20
    end

    do
        local function clearChest()
            --[[
              name: clearChest
              line: 1043
              upvalues:
                v173 (copy, index: 1)
                v174 (ref,  index: 2)
            ]]
            for _, v265 in v173 do
                v265.part:Destroy()
            end

            table.clear(v173)
            v174 = nil
        end
    end

    buildChest = function(model, fit)
        --[[
          name: buildChest
          line: 1050
          upvalues:
            v173 (copy, index: 1)
            v174 (ref,  index: 2)
            v22 (ref,  index: 3)
            cframe (ref,  index: 4)
            cframe2 (ref,  index: 5)
            color3FromRGB (copy, index: 6)
            v113 (copy, index: 7)
        ]]
        for _, v269 in v173 do
            v269.part:Destroy()
        end

        table.clear(v173)
        v174 = nil
        local v270 = v22 and v22[model]
        v270 = v270
            or {size = {5, 3.6, 3.4}, hinge = {0, 2.2, 1.7}, parts = {{lid = false, mesh = "", tex = "", material = "Wood", size = {5, 2.2, 3.4}, scale = {1, 1, 1}, cf = {0, 1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1}, color = {150, 96, 52}}, {lid = true, mesh = "", tex = "", material = "Wood", size = {5.1, 1.4, 3.5}, scale = {1, 1, 1}, cf = {0, 2.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1}, color = {172, 112, 60}}}}
        v174 = v270
        cframe = CFrame.new(v270.hinge[1] * fit, v270.hinge[2] * fit, v270.hinge[3] * fit)
        cframe2 = cframe:Inverse()

        for _, part in v270.parts do
            local mesh
            local part2 = Instance.new("Part")
            part2.Anchored = true
            part2.CanCollide = false
            part2.CanQuery = false
            part2.CanTouch = false
            part2.CastShadow = false
            part2.Size = Vector3.new(part.size[1] * fit, part.size[2] * fit, part.size[3] * fit)
            part2.Color = color3FromRGB(part.color[1], part.color[2], part.color[3])
            pcall(
                function()
                    --[[
                      line: 1077
                      upvalues:
                        part2 (copy, index: 1)
                        part (copy, index: 2)
                    ]]
                    part2.Material = Enum.Material[part.material]
                end
            )
            part2.TopSurface = Enum.SurfaceType.Smooth
            part2.BottomSurface = Enum.SurfaceType.Smooth
            local cframe3 = CFrame.new(table.unpack(part.cf))
            local cf = cframe3.Rotation + cframe3.Position * fit
            local scale = Vector3.new(part.scale[1], part.scale[2], part.scale[3]) * fit

            if part.mesh == "" then
                mesh = nil
            else
                local specialMesh = Instance.new("SpecialMesh")
                specialMesh.MeshType = Enum.MeshType.FileMesh
                specialMesh.MeshId = part.mesh
                specialMesh.TextureId = part.tex
                specialMesh.Scale = scale
                specialMesh.Parent = part2
                mesh = specialMesh
            end

            part2.Parent = v113.vpf
            table.insert(v173, {part = part2, mesh = mesh, cf = cf, lid = part.lid == true, scale = scale, size = part2.Size})
        end
    end

    local function applyPose()
        --[[
          name: applyPose
          line: 1100
          upvalues:
            v174 (ref,  index: 1)
            v146 (copy, index: 2)
            v173 (copy, index: 3)
            cframe (ref,  index: 4)
            cframe2 (ref,  index: 5)
        ]]
        if not v174 then
            return
        end

        local sq = v146.sq
        local v281 = (1 - sq) * v146.s
        local v282 = (1 + (sq * 0.55)) * v146.s
        local cframe3 = CFrame.new(0, v146.y, 0) * CFrame.Angles(0, 0.4188790204786391 + v146.yaw, 0) * CFrame.Angles(v146.pitch, 0, v146.roll)
        local cframe4 = CFrame.Angles(math.rad(v146.lid), 0, 0)
        local cf

        for _, v287 in v173 do
            cf = v287.cf
            local v288 = if v287.lid then cframe * cframe4 * cframe2 * cf else cf
            local position = v288.Position
            local rotation = v288.Rotation
            v287.part.CFrame = cframe3 * (CFrame.new(position.X * v282, position.Y * v281, position.Z * v282) * rotation)
            local rightVector = rotation.RightVector
            local upVector = rotation.UpVector
            local lookVector = rotation.LookVector
            local x = math.abs(rightVector.Y) * v281 + (1 - math.abs(rightVector.Y)) * v282
            local y = math.abs(upVector.Y) * v281 + (1 - math.abs(upVector.Y)) * v282
            local z = math.abs(lookVector.Y) * v281 + (1 - math.abs(lookVector.Y)) * v282

            if v287.mesh then
                v287.mesh.Scale = v287.scale * Vector3.new(x, y, z)
            else
                v287.part.Size = v287.size * Vector3.new(x, y, z)
            end
        end
    end

    local function project(a298)
        --[[
          name: project
          line: 1130
          upvalues:
            v146 (copy, index: 1)
            cFrame (copy, index: 2)
            v113 (copy, index: 3)
        ]]
        local objectSpacePoint = cFrame:PointToObjectSpace((CFrame.new(0, v146.y, 0) * CFrame.Angles(0, 0.4188790204786391 + v146.yaw, 0)) * a298)
        local size = v113.chestHolder.Size
        local offset = size.X.Offset
        local offset2 = size.Y.Offset
        local v303 = math.max(-objectSpacePoint.Z, 0.1)
        local v304 = objectSpacePoint.X / (v303 * 0.24932800284318068 * (offset / offset2))
        local v305 = objectSpacePoint.Y / (v303 * 0.24932800284318068)

        return Vector2.new((v304 * offset) / 2, (-v305 * offset2) / 2)
    end

    do
        local function chestHeight()
            --[[
              name: chestHeight
              line: 1142
              upvalues:
                v174 (ref, index: 1)
                v114 (ref, index: 2)
            ]]
            local v307 = v174
            if not v307 then
                return 4
            end

            local v308 = v307.size[2]
            local fit = v114 and v114.look.fit or 1

            return v308 * fit
        end
    end

    do
        local function frontZ()
            --[[
              name: frontZ
              line: 1146
              upvalues:
                v174 (ref, index: 1)
                v114 (ref, index: 2)
            ]]
            local v311

            if const v312 = v174 then
                local v313 = v312.size[3]
                local fit = v114 and v114.look.fit or 1
                v311 = v313 * fit / 2
            else
                v311 = 1.7
            end

            return -v311
        end
    end

    do
        local function seamPoint()
            --[[
              name: seamPoint
              line: 1151
              upvalues:
                cframe (ref, index: 1)
                v174 (ref, index: 2)
                v114 (ref, index: 3)
            ]]
            local v316
            local y = cframe.Position.Y

            if const v318 = v174 then
                local v319 = v318.size[3]
                local fit = v114 and v114.look.fit or 1
                v316 = v319 * fit / 2
            else
                v316 = 1.7
            end

            return (Vector3.new(0, y, -v316))
        end
    end

    do
        local function mouthPoint()
            --[[
              name: mouthPoint
              line: 1154
              upvalues:
                cframe (ref, index: 1)
            ]]
            return (Vector3.new(0, cframe.Position.Y + 0.2, 0))
        end
    end

    do
        local function stagePoint(a323, a324, a325)
            --[[
              name: stagePoint
              line: 1158
              upvalues:
                project (copy, index: 1)
                v113 (copy, index: 2)
            ]]
            local vector2 = project(a323)
            local position = v113.chestHolder.Position
            local v328 = a325 or v113.chestScale.Scale
            local newVector2 = Vector2.new
            local x = position.X.Offset + vector2.X * v328
            local v331 = a324 or position.Y.Offset

            return newVector2(x, v331 + (vector2.Y * v328))
        end
    end

    local ui2 = nil
    local ui3 = nil

    local function gradeIn(a335)
        --[[
          name: gradeIn
          line: 1168
          upvalues:
            ui2 (ref,  index: 1)
            ui (copy, index: 2)
            lighting (copy, index: 3)
            ui3 (ref,  index: 4)
            tw (copy, index: 5)
        ]]
        local saturation
        ui2 = ui2 or ui.new("ColorCorrectionEffect", {Name = "TR_RevealCC", Parent = lighting})
        ui3 = ui3 or ui.new("BlurEffect", {Name = "TR_RevealBlur", Size = 0, Parent = lighting})
        local ui4 = ui2
        ui4.Brightness, ui4.Contrast, ui4.Saturation, ui4.TintColor = 0, 0, 0, Color3.new(1, 1, 1)
        local propertyTable = {Contrast = 0.1, Brightness = -0.02}

        if a335.legendary then
            saturation = 0.22
        else
            saturation = 0.14
        end

        propertyTable.Saturation = saturation
        propertyTable.TintColor = a335.light:Lerp(Color3.new(1, 1, 1), 0.85)
        tw(ui4, 0.4, propertyTable)
        ui3.Size = 0
        tw(ui3, 0.45, {Size = 14})
    end

    do
        local function gradePulse(saturation)
            --[[
              name: gradePulse
              line: 1182
              upvalues:
                ui2 (ref,  index: 1)
                tw (copy, index: 2)
            ]]
            if ui2 then
                local ui = ui2
                ui.Saturation = saturation
                tw(ui, 0.6, {Saturation = 0.16}, Enum.EasingStyle.Quad)
            end
        end
    end

    local function gradeOut(a343: number)
        --[[
          name: gradeOut
          line: 1189
          upvalues:
            ui2 (ref,  index: 1)
            tw (copy, index: 2)
            ui3 (ref,  index: 3)
        ]]
        if ui2 then
            tw(ui2, a343, {Contrast = 0, Saturation = 0, Brightness = 0, TintColor = Color3.new(1, 1, 1)}, Enum.EasingStyle.Quad)
        end

        if ui3 then
            tw(ui3, a343, {Size = 0}, Enum.EasingStyle.Quad)
        end
    end

    do
        local function gradeOff()
            --[[
              name: gradeOff
              line: 1197
              upvalues:
                ui2 (ref, index: 1)
                ui3 (ref, index: 2)
            ]]
            if ui2 then
                ui2:Destroy()
                ui2 = nil
            end

            if ui3 then
                ui3:Destroy()
                ui3 = nil
            end
        end
    end

    local renderSteppedConnection = nil
    local random = Random.new()
    local v347 = 0
    local v348 = 0
    local v349 = 0

    do
        local function shake(a351, a352)
            --[[
              name: shake
              line: 1212
              upvalues:
                v347 (ref, index: 1)
                v348 (ref, index: 2)
                v349 (ref, index: 3)
            ]]
            v347 = a351
            v348 = 0
            v349 = a352
        end
    end

    local v353 = {on = false, t = 0, nextWiggle = 0.5, wiggleT = -1, interval = 0.9, build = 0}

    local function onRender(deltaTime: number)
        --[[
          name: onRender
          line: 1216
          upvalues:
            pace (ref,  index: 1)
            stepAnims (copy, index: 2)
            v114 (ref,  index: 3)
            v353 (copy, index: 4)
            a18 (copy, index: 5)
            random (copy, index: 6)
            v113 (copy, index: 7)
            cframe (ref,  index: 8)
            v174 (ref,  index: 9)
            project (copy, index: 10)
            v146 (copy, index: 11)
            applyPose (copy, index: 12)
            v347 (ref,  index: 13)
            v348 (ref,  index: 14)
            v349 (ref,  index: 15)
            v13 (copy, index: 16)
            dropReveal (copy, index: 17)
        ]]
        local v356 = deltaTime / pace
        stepAnims(v356)

        if not v114 then
            return
        end

        local look = v114.look

        if v353.on then
            local v358
            local v359
            local v360 = v353
            v360.t += v356
            v353.build = math.min(1, v353.build + (v356 / math.max(look.idle, 0.1)))
            local v361 = math.sin(v353.t * 2.4) * 0.07
            local roll = 0
            local lid = 0
            local t = v353.t

            if v353.nextWiggle <= t and v353.wiggleT < 0 then
                local v365
                v353.wiggleT = 0
                a18.Sounds.Play("Drop_Rattle", {pitch = 0.95 + (random:NextNumber() * 0.1) + (v353.build * 0.08)})
                local backPool = v113.backPool
                local v367 = look.legendary and 5 or 3
                local v368 = {mode = "point", jitter = 60, dir = -90, spread = 55, speedMin = 90, speedMax = 220, kind = "sparkle", size = 26, grav = 120, drag = 1.6, lifeMin = 0.45, lifeMax = 0.8, whiteChance = 0}
                local y = cframe.Position.Y

                if const v370 = v174 then
                    local v371 = v370.size[3]
                    local fit = v114 and v114.look.fit or 1
                    v365 = v371 * fit / 2
                else
                    v365 = 1.7
                end

                local vector2 = project((Vector3.new(0, y, -v365)))
                local position = v113.chestHolder.Position
                local scale = v113.chestScale.Scale
                v368.at = Vector2.new(position.X.Offset + (vector2.X * scale), position.Y.Offset + (vector2.Y * scale))
                v368.colors = {look.light, look.primary}
                backPool:Burst(v367, v368)
            end

            if 0 <= v353.wiggleT then
                local v376 = v353
                v376.wiggleT += v356
                local v377 = v353.wiggleT / 0.36

                if not (1 <= v377) then
                    local v378
                    local v379
                    local v380 = math.rad(look.wiggle)
                    local build = v353.build

                    if look.legendary then
                        v378 = 0.8
                    else
                        v378 = 0.2
                    end

                    local v382 = v380 * (1 + (build * v378))
                    roll = math.sin((v377 * math.pi) * 5) * (1 - v377) * v382
                    local v383 = math.sin(v377 * math.pi)

                    if look.legendary then
                        v379 = 9
                    else
                        v379 = 5
                    end

                    lid = v383 * v379
                else
                    v353.wiggleT = -1
                    v353.interval = not look.legendary and 0.9 or math.max(0.32, 0.9 - (v353.build * 0.6))
                    v353.nextWiggle = v353.t + v353.interval
                end
            end

            local v384 = not look.legendary and 0 or v353.build * 0.25
            v146.y = v361 + v384
            v146.roll = roll
            v146.yaw = roll * 0.6
            v146.lid = lid
            local y = cframe.Position.Y

            if const v386 = v174 then
                local v387 = v386.size[3]
                local fit = v114 and v114.look.fit or 1
                v358 = v387 * fit / 2
            else
                v358 = 1.7
            end

            local vector2 = project((Vector3.new(0, y, -v358)))
            v113.leak.Position = UDim2.new(0.5, vector2.X, 0.5, vector2.Y)
            v113.leakFlare.Position = v113.leak.Position
            local clampedValue = math.clamp(lid / 9, 0, 1)
            v113.leak.ImageTransparency = 1 - (clampedValue * 0.75)
            v113.leakFlare.ImageTransparency = 1 - (clampedValue * 0.6)
            local v391 = math.sin(v353.t * 4.2) * 0.5 + 0.5
            local chestGlow = v113.chestGlow
            local v393 = 0.62 - v391 * 0.14
            local build = v353.build

            if look.legendary then
                v359 = 0.2
            else
                v359 = 0.05
            end

            chestGlow.ImageTransparency = v393 - (build * v359)
            v113.promptScale.Scale = (v391 * 0.04) + 1

            if look.legendary then
                v113.raysA.ImageTransparency = 1 - (v353.build * 0.28)
                v113.raysB.ImageTransparency = 1 - (v353.build * 0.22)
            end
        end

        v113.raysA.Rotation = (v113.raysA.Rotation + (v356 * v146.raysSpin)) % 360
        v113.raysB.Rotation = (v113.raysB.Rotation - ((v356 * v146.raysSpin) * 0.6)) % 360

        if v113.newRoot.Visible then
            v113.newRaysA.Rotation = (v113.newRaysA.Rotation + ((v356 * v146.raysSpin) * 1.6)) % 360
            v113.newRaysB.Rotation = (v113.newRaysB.Rotation - (v356 * v146.raysSpin)) % 360
        end

        if v113.chestHolder.Visible then
            applyPose()
        end

        if 0 < v347 then
            v348 += v356
            local v395 = 1 - v348 / math.max(v349, 0.001)

            if not (v395 <= 0) then
                v113.shaker.Position = UDim2.fromOffset((random:NextNumber(-1, 1) * v347) * v395, (random:NextNumber(-1, 1) * v347) * v395)
            else
                v347 = 0
                v113.shaker.Position = UDim2.new()
            end
        end

        if v114.barNeed and v113.barBox.Visible then
            local barShown = math.clamp(math.floor((v113.barFill.Size.X.Scale * v114.barNeed) + 0.5), v114.barMin, v114.barMax)

            if barShown ~= v114.barShown then
                v114.barShown = barShown
                v113.barText.Text = string.format("%d / %d", barShown, v114.barNeed)
            end
        end

        if v114.fallOpts then
            v114.fallOpts.at = Vector2.new(0, v113.chestHolder.Position.Y.Offset + 40)
        end

        if v114.headOpts then
            v114.headOpts.at = Vector2.new(-165 + (v113.barFill.Size.X.Scale * 330), 171)
        end

        if v114.holdAt then
            local v397 = os.clock() - v114.holdAt
            v113.skipFill.Size = UDim2.fromScale(math.clamp(v397 / v13.hold, 0, 1), 1)

            if v13.hold <= v397 and not v114.skip and v114.phase ~= "summary" then
                v114.holdAt = nil
                v113.skipFill.Size = UDim2.fromScale(0, 1)
                dropReveal.Skip()
            end
        end
    end

    do
        local function alive(a399)
            --[[
              name: alive
              line: 1317
              upvalues:
                v114 (ref, index: 1)
            ]]
            return v114 ~= nil and v114.token == a399
        end
    end

    local function sleep(a401, a402, a403)
        --[[
          name: sleep
          line: 1321
          upvalues:
            pace (ref, index: 1)
            v114 (ref, index: 2)
        ]]
        local timestamp = os.clock()
        local v405 = a402 * pace

        while os.clock() - timestamp < v405 do
            local v406 = v114 ~= nil and v114.token == a401
            if v406 then
                if v114.skip then
                    return false
                end

                if v114.hurry and a403 ~= false then
                    return true
                end

                if a403 and v114.tapped then
                    v114.tapped = false
                    return true
                end

                task.wait()
                continue
            end

            return false
        end

        local v407 = v114 ~= nil and v114.token == a401

        return v407 and not v114.skip
    end

    local function paletteOf(a409)
        --[[
          name: paletteOf
          line: 1341
          upvalues:
            v113 (copy, index: 1)
            colors (copy, index: 2)
        ]]
        v113.backGrad.Color = ColorSequence.new(a409.primary:Lerp(colors.Void, 0.25), a409.deep)
        v113.backStroke.Color = a409.light
        v113.backArt.ImageColor3 = a409.light
        v113.counterStroke.Color = a409.primary
        v113.promptStroke.Color = a409.primary
        v113.promptFill.BackgroundColor3 = a409.primary
        v113.cont.BackgroundColor3 = a409.primary
        v113.contGrad.Color = ColorSequence.new(a409.primary:Lerp(Color3.new(1, 1, 1), 0.08), a409.primary:Lerp(colors.Void, 0.35))
        v113.flash.BackgroundColor3 = a409.primary
        v113.tint.ImageColor3 = a409.primary
        v113.halo.ImageColor3 = a409.primary
        v113.raysA.ImageColor3 = a409.light:Lerp(a409.primary, 0.35)
        v113.raysB.ImageColor3 = a409.primary
        v113.chestGlow.ImageColor3 = a409.primary
        v113.leak.ImageColor3 = a409.light
        v113.leakFlare.ImageColor3 = a409.light
        v113.beam.ImageColor3 = a409.light
        v113.floorRing.ImageColor3 = a409.light
        v113.titleGrad.Color = ColorSequence.new(a409.light:Lerp(Color3.new(1, 1, 1), 0.3), a409.primary)
    end

    local function titleIn(text, text2)
        --[[
          name: titleIn
          line: 1363
          upvalues:
            v113 (copy, index: 1)
            tw (copy, index: 2)
        ]]
        local transparency, v414
        local title = v113.title
        local titleShadow = v113.titleShadow
        local subtitle = v113.subtitle
        title.Visible = true
        titleShadow.Visible = true
        subtitle.Visible = true

        for _, v419 in {v113.title, v113.titleShadow} do
            v419.Text = text
            v419.TextTransparency = 1
        end

        v113.title.Position = UDim2.fromOffset(0, -335)
        v113.titleShadow.Position = UDim2.fromOffset(0, -330)
        v113.titleScale.Scale = 1.8
        v113.titleShadowScale.Scale = 1.8
        tw(v113.titleScale, 0.3, {Scale = 1}, Enum.EasingStyle.Back)
        tw(v113.titleShadowScale, 0.3, {Scale = 1}, Enum.EasingStyle.Back)
        tw(v113.title, 0.12, {TextTransparency = 0}, Enum.EasingStyle.Quad)
        tw(v113.titleShadow, 0.2, {TextTransparency = 0.55}, Enum.EasingStyle.Quad)
        v113.subtitle.Text = text2
        v113.subtitle.Position = UDim2.fromOffset(0, -279)
        local subtitle2 = v113.subtitle
        subtitle2.TextTransparency = 1

        if const v421 = if subtitle2:IsA("TextLabel") then subtitle2:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v421:GetAttribute("Authored"))) ~= "number" then
                v421:SetAttribute("Authored", v421.Transparency)
            end

            transparency = 1
            v414 = v421
        else
            transparency = 1
            v414 = nil
        end

        if v414 then
            v414.Transparency = transparency
        end

        tw(v113.subtitle, 0.3, {TextTransparency = 0, Position = UDim2.fromOffset(0, -289)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0.15)
    end

    do
        local function setCounter(a423, a424)
            --[[
              name: setCounter
              line: 1383
              upvalues:
                v114 (ref,  index: 1)
                v113 (copy, index: 2)
                ui (copy, index: 3)
            ]]
            if v114 and v114.look.noChest then
                v113.counter.Visible = false
                return
            end

            v113.counter.Visible = 0 < a423
            v113.counterText.Text = "x" .. a423

            if a424 then
                ui.Pop(v113.counter, 1.35)
            end
        end
    end

    do
        local function placeCounter()
            --[[
              name: placeCounter
              line: 1394
              upvalues:
                v113 (copy, index: 1)
            ]]
            v113.counter.Position = UDim2.fromOffset(128, 228)
        end
    end

    local function phaseLand(token: number)
        --[[
          name: phaseLand
          line: 1400
          upvalues:
            v114 (ref,  index: 1)
            v146 (copy, index: 2)
            applyPose (copy, index: 3)
            v113 (copy, index: 4)
            tw (copy, index: 5)
            v13 (copy, index: 6)
            animate (copy, index: 7)
            a18 (copy, index: 8)
            project (copy, index: 9)
            sleep (copy, index: 10)
            v347 (ref,  index: 11)
            v348 (ref,  index: 12)
            v349 (ref,  index: 13)
            v174 (ref,  index: 14)
            colors (copy, index: 15)
            titleIn (copy, index: 16)
        ]]
        local pitch
        local v429
        local look = v114.look
        v114.phase = "land"
        v146.y = 0
        v146.yaw = -0.24434609527920614
        v146.roll = 0
        v146.pitch = 0
        v146.sq = -0.16
        v146.lid = 0
        v146.s = 1
        applyPose()
        v113.chestHolder.Visible = true
        v113.chestHolder.Position = UDim2.fromOffset(0, -800)
        v113.chestScale.Scale = 1
        tw(v113.chestHolder, v13.fall, {Position = UDim2.fromOffset(0, 20)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        animate("yaw", {{0, v13.fall + 0.25, "outQuad"}})
        a18.Sounds.Play("Whoosh", {volume = 0.3, pitch = 0.75})
        v114.fallOpts = {mode = "point", jitter = 150, dir = -90, spread = 3, speedMin = 1100, speedMax = 1700, kind = "spark", size = 190, grav = 0, drag = 0, lifeMin = 0.12, lifeMax = 0.22, whiteChance = 0, base = 0.55, at = Vector2.new(0, -800), colors = {look.light}}
        local v431 = v113.backPool:Emit(40, v114.fallOpts)
        local vector2 = project(Vector3.new(0, 0, 0))
        local position = v113.chestHolder.Position
        local vector22 = Vector2.new(position.X.Offset + (vector2.X * 1), 20 + (vector2.Y * 1))
        v113.shadow.Position = UDim2.fromOffset(vector22.X, vector22.Y + 4)
        v113.shadow.Size = UDim2.fromOffset(120, 24)
        v113.shadow.ImageTransparency = 0.9
        tw(v113.shadow, v13.fall, {ImageTransparency = 0.35, Size = UDim2.fromOffset(420, 84)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local v435 = sleep(token, v13.fall, false)
        v431()

        if v114 then
            v114.fallOpts = nil
        end

        if not v435 then
            return false
        end

        local play = a18.Sounds.Play
        local v437 = {}

        if look.legendary then
            pitch = 0.9
        else
            pitch = 1
        end

        v437.pitch = pitch
        play("Drop_Land", v437)
        animate("sq", {{0.3, 0.06, "outQuad"}, {-0.12, 0.13, "inOutSine"}, {0.05, 0.12, "inOutSine"}, {0, 0.14, "outQuad"}})
        v347 = look.legendary and 16 or 11
        v348 = 0
        v349 = 0.32
        local vector23 = project(Vector3.new(0, 0.10000000149011612, 0))
        local position2 = v113.chestHolder.Position
        local scale = v113.chestScale.Scale
        local vector24 = Vector2.new(position2.X.Offset + (vector23.X * scale), position2.Y.Offset + (vector23.Y * scale))

        if const v442 = v174 then
            local v443 = v442.size[3]
            local fit = v114 and v114.look.fit or 1
            v429 = v443 * fit / 2
        else
            v429 = 1.7
        end

        local vector25 = project((Vector3.new(0, 0, -v429)))
        local position3 = v113.chestHolder.Position
        local scale2 = v113.chestScale.Scale
        local vector26 = Vector2.new(position3.X.Offset + (vector25.X * scale2), position3.Y.Offset + (vector25.Y * scale2))

        for _, v450 in {180, 0} do
            local x, dir
            local frontPool = v113.frontPool
            local v454 = look.legendary and 9 or 7
            local v455 = {mode = "point", jitter = 30, spread = 14, speedMin = 180, speedMax = 480, kind = "dust", size = 70, grav = -40, drag = 3.2, lifeMin = 0.5, lifeMax = 0.9, base = 0.6, grow = 2.6}
            local newVector2 = Vector2.new

            if v450 == 0 then
                x = 120
                dir = v450
            else
                x = -120
                dir = v450
            end

            v455.at = vector26 + newVector2(x, -6)
            v455.dir = dir
            v455.color = look.light:Lerp(colors.TextDim, 0.55)
            frontPool:Burst(v454, v455)
        end

        local frontPool = v113.frontPool
        local v458 = look.legendary and 16 or 9
        frontPool:Burst(v458, {mode = "point", jitter = 120, dir = -90, spread = 70, speedMin = 260, speedMax = 620, kind = "sparkle", size = 24, grav = 900, drag = 1.2, lifeMin = 0.4, lifeMax = 0.75, whiteChance = 0, at = vector24 + Vector2.new(0, -20), colors = {look.light, look.primary}})
        v113.floorRing.Position = UDim2.fromOffset(vector24.X, vector24.Y + 4)
        v113.floorRing.Size = UDim2.fromOffset(160, 40)
        v113.floorRing.ImageTransparency = 0.2
        tw(v113.floorRing, 0.55, {ImageTransparency = 1, Size = UDim2.fromOffset(900, 210)}, Enum.EasingStyle.Quart)
        v113.halo.ImageTransparency = 1
        v113.raysHolder.Position = UDim2.fromOffset(0, 0)
        tw(v113.halo, 0.5, {ImageTransparency = 0.55}, Enum.EasingStyle.Quad)
        titleIn(look.title, v114.subtitle)

        return (sleep(token, v13.settle, false))
    end

    local function phaseIdle(token: number)
        --[[
          name: phaseIdle
          line: 1450
          upvalues:
            v114 (ref,  index: 1)
            v353 (copy, index: 2)
            v113 (copy, index: 3)
            tw (copy, index: 4)
            v174 (ref,  index: 5)
            project (copy, index: 6)
            a18 (copy, index: 7)
            v146 (copy, index: 8)
            sleep (copy, index: 9)
            pace (ref,  index: 10)
        ]]
        local v461
        local look = v114.look
        v114.phase = "idle"
        v353.on = true
        v353.t = 0
        v353.nextWiggle = 0.18
        v353.wiggleT = -1
        v353.build = 0
        v113.prompt.Visible = true
        v113.prompt.Position = UDim2.fromOffset(0, 332)
        v113.promptFill.Size = UDim2.fromScale(0, 1)
        local autoOpen = v114.opts.autoOpen == true
        local v464 = not autoOpen and 86400 or look.idle

        if autoOpen then
            tw(v113.promptFill, v464, {Size = UDim2.fromScale(1, 1)}, Enum.EasingStyle.Linear)
        end

        local v465 = v114
        local backPool = v113.backPool
        local sparkle = look.sparkle
        local v468 = {mode = "point", jitter = 170, dir = -90, spread = 15, speedMin = 26, speedMax = 70, grav = -30, drag = 0.2, kind = "sparkle", size = 24, lifeMin = 0.9, lifeMax = 1.6, whiteChance = 0}

        if const v469 = v174 then
            local v470 = v469.size[2]
            local fit = v114 and v114.look.fit or 1
            v461 = v470 * fit
        else
            v461 = 4
        end

        local vector3 = Vector3.new(0, v461 * 0.5, 0)
        local vector2 = project(vector3)
        local position = v113.chestHolder.Position
        local scale = v113.chestScale.Scale
        v468.at = Vector2.new(position.X.Offset + (vector2.X * scale), position.Y.Offset + (vector2.Y * scale))
        v468.colors = {look.light, look.primary}
        v465.stopSparkles = backPool:Emit(sparkle, v468)

        if look.legendary then
            a18.Sounds.Play("Drop_BuildUp")
            v113.raysHolder.Position = UDim2.fromOffset(0, 0)
            v113.raysScale.Scale = 0.75
            tw(v113.raysScale, look.idle, {Scale = 0.95}, Enum.EasingStyle.Quad)
            v146.raysSpin = 14
            tw(v113.vignette, look.idle, {ImageTransparency = 0.25, ImageColor3 = look.deep}, Enum.EasingStyle.Quad)
        end

        if v114.tapped then
            v114.tapped = false

            if sleep(token, 0.15, false) == false then
                return false
            end
        elseif not sleep(token, v464, true) then
            return false
        end

        v353.on = false
        v146.roll = 0
        v146.yaw = 0
        v146.lid = 0
        v113.leak.ImageTransparency = 1
        v113.leakFlare.ImageTransparency = 1
        tw(v113.prompt, 0.15, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)

        task.delay(
            pace * 0.16,
            function()
                --[[
                  line: 1489
                  upvalues:
                    v113 (copy, index: 1)
                ]]
                if v113.prompt then
                    v113.prompt.Visible = false
                    v113.prompt.BackgroundTransparency = 0.15
                end
            end
        )

        return true
    end

    local function phaseOpen(token: number)
        --[[
          name: phaseOpen
          line: 1498
          upvalues:
            v114 (ref,  index: 1)
            animate (copy, index: 2)
            v13 (copy, index: 3)
            sleep (copy, index: 4)
            a18 (copy, index: 5)
            v347 (ref,  index: 6)
            v348 (ref,  index: 7)
            v349 (ref,  index: 8)
            ui2 (ref,  index: 9)
            tw (copy, index: 10)
            v113 (copy, index: 11)
            cframe (ref,  index: 12)
            project (copy, index: 13)
            v146 (copy, index: 14)
            colors (copy, index: 15)
        ]]
        local scale2
        local scale3
        local raysSpin
        local look = v114.look
        v114.phase = "open"
        animate("sq", {{0.2, v13.openCrouch, "outQuad"}})

        if not sleep(token, v13.openCrouch, false) then
            return false
        end

        animate("sq", {{-0.14, 0.1, "outQuad"}, {0.06, 0.14, "inOutSine"}, {0, 0.2, "outQuad"}})
        animate("y", {{0.45, 0.12, "outQuad"}, {0, 0.26, "inQuad"}})
        local v482 = look.model ~= "Drop" and 118 or 140
        animate("lid", {{v482, 0.34, "outBack"}})
        animate("s", {{1.06, 0.1, "outQuad"}, {1, 0.3, "outQuad"}})
        a18.Sounds.Play("Drop_Open")

        if look.legendary then
            a18.Sounds.Play("Drop_Open_Golden")
        end

        v347 = look.legendary and 20 or 13
        v348 = 0
        v349 = 0.4
        local saturation = look.legendary and 0.45 or 0.32

        if ui2 then
            local ui = ui2
            ui.Saturation = saturation
            tw(ui, 0.6, {Saturation = 0.16}, Enum.EasingStyle.Quad)
        end

        v113.flash.BackgroundTransparency = look.legendary and 0.55 or 0.64
        tw(v113.flash, 0.45, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)
        tw(v113.dim, 0.3, {BackgroundTransparency = 0.12}, Enum.EasingStyle.Quad)
        v113.tint.ImageTransparency = 0.45
        tw(v113.tint, 1.2, {ImageTransparency = 0.72}, Enum.EasingStyle.Quad)
        local vector2 = project((Vector3.new(0, cframe.Position.Y + 0.2, 0)))
        local position = v113.chestHolder.Position
        local scale = v113.chestScale.Scale
        local at = Vector2.new(position.X.Offset + (vector2.X * scale), position.Y.Offset + (vector2.Y * scale))
        v113.raysHolder.Position = UDim2.fromOffset(at.X, at.Y)
        local raysScale = v113.raysScale

        if look.legendary then
            scale2 = 0.8
        else
            scale2 = 0.25
        end

        raysScale.Scale = scale2
        local raysScale2 = v113.raysScale
        local propertyTable = {}

        if look.legendary then
            scale3 = 1.15
        else
            scale3 = 1
        end

        propertyTable.Scale = scale3
        tw(raysScale2, 0.55, propertyTable, Enum.EasingStyle.Back)
        v113.raysA.ImageTransparency = look.legendary and 0.3 or 0.5
        v113.raysB.ImageTransparency = look.legendary and 0.4 or 0.6
        tw(v113.raysA, 1.1, {ImageTransparency = look.rays}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.3)
        tw(v113.raysB, 1.1, {ImageTransparency = math.min(0.92, look.rays + 0.12)}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.3)

        if look.legendary then
            raysSpin = 60
        else
            raysSpin = 40
        end

        v146.raysSpin = raysSpin
        local v492 = look.legendary and 12 or 8
        animate("raysSpin", {{v492, 1.4, "outQuad"}})
        v113.halo.ImageTransparency = 0.2
        v113.halo.Size = UDim2.fromOffset(380, 380)
        tw(v113.halo, 0.8, {ImageTransparency = 0.5, Size = UDim2.fromOffset(720, 720)}, Enum.EasingStyle.Quart)
        v113.beam.Position = UDim2.fromOffset(at.X, at.Y + 30)
        v113.beam.Size = UDim2.fromOffset(120, 300)
        v113.beam.ImageTransparency = 0.25
        tw(v113.beam, 0.25, {Size = UDim2.fromOffset(260, 760)}, Enum.EasingStyle.Quart)
        tw(v113.beam, 0.9, {ImageTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0.15)
        v113.floorRing.Position = UDim2.fromOffset(at.X, at.Y)
        v113.floorRing.Size = UDim2.fromOffset(160, 160)
        v113.floorRing.ImageTransparency = 0.15
        tw(v113.floorRing, 0.6, {ImageTransparency = 1, Size = UDim2.fromOffset(1500, 1500)}, Enum.EasingStyle.Quart)
        v113.frontPool:Burst(look.burst, {mode = "point", jitter = 50, dir = -90, spread = 62, speedMin = 700, speedMax = 1500, sparkChance = 0.7, sparkLen = 170, size = 26, grav = 900, drag = 1.5, lifeMin = 0.5, lifeMax = 1, whiteChance = 0.3, at = at, colors = {look.primary, look.light}, white = look.light})
        v113.frontPool:Burst(math.floor(look.burst * 0.6), {mode = "point", jitter = 70, dir = -90, spread = 80, speedMin = 250, speedMax = 700, kind = "sparkle", size = 32, grav = 500, drag = 1.4, lifeMin = 0.7, lifeMax = 1.3, whiteChance = 0, at = at, colors = {look.light, look.primary}})

        if look.legendary then
            v113.frontPool:Burst(24, {mode = "point", jitter = 40, speedMin = 500, speedMax = 1100, kind = "shard", size = 26, grav = 700, drag = 1.2, lifeMin = 0.6, lifeMax = 1.2, whiteChance = 0, at = at, colors = {colors.Gold, look.light}})
        end

        v113.chestGlow.ImageTransparency = 0.25
        tw(v113.chestGlow, 0.9, {ImageTransparency = 0.55}, Enum.EasingStyle.Quad)

        if v114.stopSparkles then
            v114.stopSparkles()
            v114.stopSparkles = nil
        end

        if not sleep(token, v13.openHold, false) then
            return false
        end

        return true
    end

    local function chestToCards()
        --[[
          name: chestToCards
          line: 1564
          upvalues:
            tw (copy, index: 1)
            v113 (copy, index: 2)
            v13 (copy, index: 3)
            project (copy, index: 4)
        ]]
        tw(v113.chestHolder, v13.toCards, {Position = UDim2.fromOffset(0, 290)})
        tw(v113.chestScale, v13.toCards, {Scale = 0.46})
        local vector2 = project(Vector3.new(0, 0, 0))
        local position = v113.chestHolder.Position
        local vector22 = Vector2.new(position.X.Offset + (vector2.X * 0.46), 290 + (vector2.Y * 0.46))
        tw(v113.shadow, v13.toCards, {Position = UDim2.fromOffset(vector22.X, vector22.Y + 3), Size = UDim2.fromOffset(250, 50)})
        tw(v113.raysHolder, v13.toCards + 0.1, {Position = UDim2.fromOffset(0, -64)})
        tw(v113.halo, v13.toCards, {ImageTransparency = 0.6}, Enum.EasingStyle.Quad)
    end

    local function paintBar(stack, a499, barNeed, a501, startValue, a503)
        --[[
          name: paintBar
          line: 1573
          upvalues:
            v113 (copy, index: 1)
            v114 (ref,  index: 2)
            colors (copy, index: 3)
            a18 (copy, index: 4)
            weaponInfo (copy, index: 5)
        ]]
        if barNeed then
            v113.barText.Text = string.format("%d / %d", a499, barNeed)
        else
            v113.barText.Text = "MAX"
        end

        if v114 then
            v114.barNeed = barNeed
            v114.barMin = a499
            v114.barMax = math.max(a499, (a503 or a499))
            v114.barShown = a499
        end

        v113.barGrad.Color = ColorSequence.new(startValue:Lerp(Color3.new(1, 1, 1), 0.18), startValue:Lerp(colors.Void, 0.18))

        if a501 <= 0 then
            a18.Loc.Rich(v113.barCaption, string.format("<font color=\"#%s\">UNLOCK</font>  %s", colors.Gold:ToHex(), string.upper(weaponInfo.Name(stack.item))))
            return
        end

        if barNeed then
            a18.Loc.Rich(v113.barCaption, string.format("LEVEL %d  <font color=\"#%s\">›</font>  %d", a501, startValue:Lerp(Color3.new(1, 1, 1), 0.3):ToHex(), a501 + 1))
            return
        end

        a18.Loc.Rich(v113.barCaption, string.format("LEVEL %d  ·  MAX", a501))
    end

    local function setBar(a505, a506: boolean, a507: nil)
        --[[
          name: setBar
          line: 1594
          upvalues:
            v113 (copy, index: 1)
            tw (copy, index: 2)
            v13 (copy, index: 3)
        ]]
        local clampedValue = math.clamp(a505, 0, 1)

        if a506 then
            v113.barFill.Size = UDim2.fromScale(clampedValue, 1)
            v113.barHead.Position = UDim2.fromOffset(clampedValue * 330, 43)

            return
        end

        tw(v113.barFill, (a507 or v13.bar), {Size = UDim2.fromScale(clampedValue, 1)}, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        tw(v113.barHead, (a507 or v13.bar), {Position = UDim2.fromOffset(clampedValue * 330, 43)}, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
    end

    local function paintFace(stack)
        --[[
          name: paintFace
          line: 1606
          upvalues:
            catColor (copy, index: 1)
            v113 (copy, index: 2)
            colors (copy, index: 3)
            weaponInfo (copy, index: 4)
        ]]
        local text
        local startValue = catColor(stack.item)
        v113.faceGrad.Color = ColorSequence.new(startValue:Lerp(Color3.new(1, 1, 1), 0.1), startValue:Lerp(colors.Void, 0.55))
        v113.faceStroke.Color = startValue:Lerp(Color3.new(1, 1, 1), 0.45)
        v113.wellGlow.ImageColor3 = startValue
        local cat = v113.cat

        if stack.bonus then
            local item = stack.item
            local v515 = weaponInfo.Get(item)
            local v516 = v515 and weaponInfo.CATEGORY_SINGULAR and weaponInfo.CATEGORY_SINGULAR[v515.category]
                or "ITEM"
            text = v516 .. "  ·  MVP BONUS"
        else
            local item = stack.item
            local v518 = weaponInfo.Get(item)
            text = v518 and weaponInfo.CATEGORY_SINGULAR and weaponInfo.CATEGORY_SINGULAR[v518.category]
                or "ITEM"
        end

        cat.Text = text
        v113.name.Text = string.upper(weaponInfo.Name(stack.item))
        v113.countText.Text = "x0"
        v113.gem.ImageColor3 = startValue:Lerp(Color3.new(1, 1, 1), 0.25)
        v113.cardGlow.ImageColor3 = startValue

        if not (stack.levelBefore <= 0) then
            v113.tag.Visible = true
            v113.tag.BackgroundColor3 = colors.Raised
            v113.tagText.Text = "LV " .. stack.levelBefore
            v113.tagText.TextColor3 = colors.Text
        else
            v113.tag.Visible = true
            v113.tag.BackgroundColor3 = colors.Raised
            v113.tagText.Text = "LOCKED"
            v113.tagText.TextColor3 = colors.TextDim
        end

        v113.stamp.Visible = false
    end

    local function phaseNewItem(token: number, stack)
        --[[
          name: phaseNewItem
          line: 1632
          upvalues:
            v114 (ref,  index: 1)
            catColor (copy, index: 2)
            v113 (copy, index: 3)
            tw (copy, index: 4)
            v146 (copy, index: 5)
            animate (copy, index: 6)
            ui2 (ref,  index: 7)
            weaponIcon (copy, index: 8)
            colors (copy, index: 9)
            weaponInfo (copy, index: 10)
            a18 (copy, index: 11)
            pace (ref,  index: 12)
            sleep (copy, index: 13)
            v347 (ref,  index: 14)
            v348 (ref,  index: 15)
            v349 (ref,  index: 16)
            v13 (copy, index: 17)
        ]]
        local transparency, v523
        local transparency2, v525
        v114.phase = "newitem"
        local startValue = catColor(stack.item)
        local interpolatedValue = startValue:Lerp(Color3.new(1, 1, 1), 0.4)
        v113.newRoot.Visible = true
        v113.newRoot.Position = UDim2.fromOffset(0, 0)
        local card = v113.card
        local barBox = v113.barBox
        local counter = v113.counter
        card.Visible = false
        barBox.Visible = false
        counter.Visible = false
        v113.newDim.BackgroundTransparency = 1
        tw(v113.newDim, 0.25, {BackgroundTransparency = 0.18}, Enum.EasingStyle.Quad)
        v113.newRaysA.ImageColor3 = interpolatedValue
        v113.newRaysB.ImageColor3 = startValue
        local newRaysA = v113.newRaysA
        local newRaysB = v113.newRaysB
        newRaysA.ImageTransparency = 0.25
        newRaysB.ImageTransparency = 0.35
        v113.newRaysA.Size = UDim2.fromOffset(300, 300)
        v113.newRaysB.Size = UDim2.fromOffset(300, 300)
        tw(v113.newRaysA, 0.6, {ImageTransparency = 0.5, Size = UDim2.fromOffset(1300, 1300)}, Enum.EasingStyle.Back)
        tw(v113.newRaysB, 0.7, {ImageTransparency = 0.62, Size = UDim2.fromOffset(1500, 1500)}, Enum.EasingStyle.Back)
        v146.raysSpin = 70
        animate("raysSpin", {{10, 1.6, "outQuad"}})
        v113.newGlow.ImageColor3 = startValue
        v113.newGlow.ImageTransparency = 0.4
        v113.newGlow.Size = UDim2.fromOffset(300, 300)
        tw(v113.newGlow, 0.7, {ImageTransparency = 0.55, Size = UDim2.fromOffset(820, 820)}, Enum.EasingStyle.Quart)
        v113.newRing.ImageColor3 = startValue
        v113.newRing.Size = UDim2.fromOffset(200, 200)
        v113.newRing.ImageTransparency = 0.3
        tw(v113.newRing, 0.7, {ImageTransparency = 1, Size = UDim2.fromOffset(1700, 1700)}, Enum.EasingStyle.Quart)
        v113.flash.BackgroundColor3 = startValue
        v113.flash.BackgroundTransparency = 0.7
        tw(v113.flash, 0.5, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)

        if ui2 then
            local ui = ui2
            ui.Saturation = 0.5
            tw(ui, 0.6, {Saturation = 0.16}, Enum.EasingStyle.Quad)
        end

        weaponIcon.Set(v113.newItem, stack.item, {spin = true, outline = true, glow = false, outlineScale = 1.04, outlineTransparency = 0.4, outlineColor = interpolatedValue})
        v113.newItemScale.Scale = 0.2
        tw(v113.newItemScale, 0.55, {Scale = 1}, Enum.EasingStyle.Back)

        for _, v535 in {v113.newHead, v113.newShadow, v113.newAura} do
            v535.Text = "NEW ITEM!"
            v535.TextTransparency = 1
            v535.Position = UDim2.fromOffset(0, -300)
        end

        v113.newShadow.Position = UDim2.fromOffset(0, -293)
        v113.newHeadGrad.Color = ColorSequence.new(colors.Text, interpolatedValue)
        v113.newAura.TextColor3 = interpolatedValue
        v113.newHeadScale.Scale = 2.2
        v113.newShadowScale.Scale = 2.2
        tw(v113.newHeadScale, 0.26, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0.08)
        tw(v113.newShadowScale, 0.26, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0.08)
        tw(v113.newHead, 0.1, {TextTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.08)
        tw(v113.newShadow, 0.2, {TextTransparency = 0.5}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.08)
        v113.newName.AutoLocalize = true
        v113.newName.Text = string.upper(weaponInfo.Name(stack.item))
        v113.newName.Position = UDim2.fromOffset(0, 230)
        local newName = v113.newName
        newName.TextTransparency = 1

        if const v537 = if newName:IsA("TextLabel") then newName:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v537:GetAttribute("Authored"))) ~= "number" then
                v537:SetAttribute("Authored", v537.Transparency)
            end

            transparency = 1
            v523 = v537
        else
            transparency = 1
            v523 = nil
        end

        if v523 then
            v523.Transparency = transparency
        end

        tw(v113.newName, 0.35, {TextTransparency = 0, Position = UDim2.fromOffset(0, 210)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0.3)
        local newSub = v113.newSub
        local stringFormat = string.format
        local item = stack.item
        local v541 = weaponInfo.Get(item)
        local v542 = v541 and weaponInfo.CATEGORY_SINGULAR and weaponInfo.CATEGORY_SINGULAR[v541.category]
            or "ITEM"
        newSub.Text = stringFormat("%s  ·  UNLOCKED  ·  EQUIP IT IN YOUR LOADOUT", v542)
        v113.newSub.Position = UDim2.fromOffset(0, 272)
        local newSub2 = v113.newSub
        newSub2.TextTransparency = 1

        if const v544 = if newSub2:IsA("TextLabel") then newSub2:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v544:GetAttribute("Authored"))) ~= "number" then
                v544:SetAttribute("Authored", v544.Transparency)
            end

            transparency2 = 1
            v525 = v544
        else
            transparency2 = 1
            v525 = nil
        end

        if v525 then
            v525.Transparency = transparency2
        end

        tw(v113.newSub, 0.35, {TextTransparency = 0, Position = UDim2.fromOffset(0, 256)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0.42)
        a18.Sounds.Play("NewItem_Fanfare")

        for _, instance in {v113.title, v113.titleShadow, v113.subtitle} do
            tw(instance, 0.15, {TextTransparency = 1}, Enum.EasingStyle.Quad)
        end

        task.delay(
            pace * 0.16,
            function()
                --[[
                  line: 1697
                  upvalues:
                    token (copy, index: 1)
                    v114 (ref,  index: 2)
                    v113 (copy, index: 3)
                ]]
                local v547 = v114 ~= nil and v114.token == token

                if v547 and v114.phase == "newitem" then
                    local title = v113.title
                    local titleShadow = v113.titleShadow
                    local subtitle = v113.subtitle
                    title.Visible = false
                    titleShadow.Visible = false
                    subtitle.Visible = false
                end
            end
        )

        if not sleep(token, 0.3, false) then
            return false
        end

        v347 = 18
        v348 = 0
        v349 = 0.35
        v113.newHeadScale.Scale = 1.08
        tw(v113.newHeadScale, 0.22, {Scale = 1}, Enum.EasingStyle.Back)
        v113.newAura.TextTransparency = 0.3
        v113.newAuraScale.Scale = 1.02
        tw(v113.newAuraScale, 0.6, {Scale = 1.35}, Enum.EasingStyle.Quart)
        tw(v113.newAura, 0.6, {TextTransparency = 1}, Enum.EasingStyle.Quad)
        v113.newFlare.ImageColor3 = interpolatedValue
        v113.newFlare.ImageTransparency = 0.2
        v113.newFlare.Size = UDim2.fromOffset(300, 120)
        tw(v113.newFlare, 0.5, {ImageTransparency = 1, Size = UDim2.fromOffset(1600, 150)}, Enum.EasingStyle.Quart)
        v113.frontPool:Burst(40, {mode = "box", speed = 1300, sparkChance = 0.6, whiteChance = 0.3, box = Vector2.new(560, 90), at = Vector2.new(0, -300), colors = {startValue, interpolatedValue}, white = interpolatedValue})
        local frontPool = v113.frontPool
        local v552 = {mode = "point", jitter = 90, speedMin = 500, speedMax = 1300, sparkChance = 0.55, sparkLen = 150, size = 26, grav = 500, drag = 1.6, lifeMin = 0.6, lifeMax = 1.2, whiteChance = 0, at = Vector2.new(0, -40), colors = {startValue, interpolatedValue, colors.Gold}}
        frontPool:Burst(36, v552)
        local frontPool2 = v113.frontPool
        local v554 = {mode = "point", jitter = 160, speedMin = 60, speedMax = 260, kind = "sparkle", size = 36, grav = -60, drag = 0.8, lifeMin = 1, lifeMax = 1.8, whiteChance = 0, at = Vector2.new(0, -40), colors = {interpolatedValue, colors.Gold}}
        frontPool2:Burst(20, v554)

        if not sleep(token, 0.5, false) then
            return false
        end

        v114.tapped = false
        sleep(token, v13.newItem - 0.8, true)
        local v555 = v114 ~= nil and v114.token == token

        if not v555 or v114.skip then
            return false
        end

        tw(v113.newItemScale, 0.25, {Scale = 0}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

        for _, instance in {v113.newHead, v113.newShadow, v113.newName, v113.newSub} do
            tw(instance, 0.2, {TextTransparency = 1}, Enum.EasingStyle.Quad)
        end

        tw(v113.newRaysA, 0.3, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
        tw(v113.newRaysB, 0.3, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
        tw(v113.newGlow, 0.3, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
        tw(v113.newDim, 0.3, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)
        local title = v113.title
        local titleShadow = v113.titleShadow
        local subtitle = v113.subtitle
        title.Visible = true
        titleShadow.Visible = true
        subtitle.Visible = true
        tw(v113.title, 0.25, {TextTransparency = 0}, Enum.EasingStyle.Quad)
        tw(v113.titleShadow, 0.25, {TextTransparency = 0.55}, Enum.EasingStyle.Quad)
        tw(v113.subtitle, 0.25, {TextTransparency = 0}, Enum.EasingStyle.Quad)
        sleep(token, 0.22, false)
        v113.newRoot.Visible = false
        weaponIcon.Set(v113.newItem, nil)
        local card2 = v113.card
        local barBox2 = v113.barBox
        card2.Visible = true
        barBox2.Visible = true
        local v563 = #v114.reveal.stacks - (v114.cardIndex or 0)

        if v114 and v114.look.noChest then
            v113.counter.Visible = false
        else
            v113.counter.Visible = 0 < v563
            v113.counterText.Text = "x" .. v563
        end

        v146.raysSpin = 8
        local v564 = v114 ~= nil and v114.token == token

        return v564 and not v114.skip
    end

    local function phaseCard(token: number, cardIndex, stack)
        --[[
          name: phaseCard
          line: 1752
          upvalues:
            v114 (ref,  index: 1)
            catColor (copy, index: 2)
            paintFace (copy, index: 3)
            vector2 (copy, index: 4)
            cframe (ref,  index: 5)
            project (copy, index: 6)
            v113 (copy, index: 7)
            weaponIcon (copy, index: 8)
            a18 (copy, index: 9)
            random (copy, index: 10)
            ui (copy, index: 11)
            animate (copy, index: 12)
            tw (copy, index: 13)
            v13 (copy, index: 14)
            sleep (copy, index: 15)
            paintBar (copy, index: 16)
            v14 (copy, index: 17)
            pace (ref,  index: 18)
            setBar (copy, index: 19)
            finishGroup (copy, index: 20)
            colors (copy, index: 21)
            phaseNewItem (copy, index: 22)
            v347 (ref,  index: 23)
            v348 (ref,  index: 24)
            v349 (ref,  index: 25)
            theme (copy, index: 26)
        ]]
        local at
        local v570
        local rotation
        local v572
        local v573
        local v574
        local v575
        local look = v114.look
        v114.phase = "card"
        v114.cardIndex = cardIndex
        v114.hurry = false
        v114.tapped = false
        v114.group = {}
        local startValue = catColor(stack.item)
        paintFace(stack)

        if look.noChest then
            at = vector2
        else
            local vector22 = project((Vector3.new(0, cframe.Position.Y + 0.2, 0)))
            local position = v113.chestHolder.Position
            at = Vector2.new(position.X.Offset + (vector22.X * 0.46), 290 + (vector22.Y * 0.46))
        end

        if look.noChest then
            v570 = not (3 <= #v114.reveal.stacks) and 0.78 or 0.68
        else
            v570 = not (4 <= #v114.reveal.stacks) and 1 or 0.82
        end

        local card = v113.card
        card.Visible = true
        v113.back.Visible = true
        v113.face.Visible = false
        card.Size = UDim2.fromOffset(232, 322)
        card.Position = UDim2.fromOffset(at.X, at.Y)

        if cardIndex % 2 ~= 0 then
            rotation = 200
        else
            rotation = -200
        end

        card.Rotation = rotation
        v113.cardScale.Scale = 0.22799999999999998
        v113.cardGlow.ImageTransparency = 1
        v113.sheen.BackgroundTransparency = 1
        weaponIcon.Set(v113.icon, nil)
        a18.Sounds.Play("Card_Whoosh", {pitch = 0.95 + (random:NextNumber() * 0.1)})
        local v581 = #v114.reveal.stacks - cardIndex

        if v114 and v114.look.noChest then
            v113.counter.Visible = false
        else
            v113.counter.Visible = 0 < v581
            v113.counterText.Text = "x" .. v581
            ui.Pop(v113.counter, 1.35)
        end

        animate("sq", {{0.1, 0.06, "outQuad"}, {0, 0.16, "outQuad"}})
        v113.chestGlow.ImageTransparency = 0.3
        tw(v113.chestGlow, 0.5, {ImageTransparency = 0.6}, Enum.EasingStyle.Quad)
        v113.backPool:Burst(8, {mode = "point", jitter = 30, dir = -90, spread = 40, speedMin = 250, speedMax = 600, kind = "sparkle", size = 26, grav = 700, drag = 1.3, lifeMin = 0.4, lifeMax = 0.8, whiteChance = 0, at = at, colors = {look.light, look.primary}})
        tw(card, v13.cardFly * v570, {Position = UDim2.fromOffset(0, -64)}, Enum.EasingStyle.Quint)
        tw(card, v13.cardFly * v570, {Rotation = 0}, Enum.EasingStyle.Quart)
        tw(v113.cardScale, v13.cardFly * v570, {Scale = 1.14}, Enum.EasingStyle.Back)
        v113.barBox.Visible = false

        if not sleep(token, v13.cardFly * v570, true) then
            return false
        end

        a18.Sounds.Play("Card_Flip")
        tw(card, v13.flip / 2, {Size = UDim2.fromOffset(0, 322)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tw(v113.cardScale, v13.flip / 2, {Scale = 1.254}, Enum.EasingStyle.Quad)

        if not sleep(token, v13.flip / 2, true) then
            return false
        end

        v113.back.Visible = false
        v113.face.Visible = true
        local well = v113.well
        local name = v113.name
        local count = v113.count
        well.Visible = false
        name.Visible = false
        count.Visible = false
        tw(card, v13.flip / 2, {Size = UDim2.fromOffset(232, 322)}, Enum.EasingStyle.Quad)
        tw(v113.cardScale, 0.3, {Scale = 1.14}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, v13.flip / 2)
        v113.icon.Visible = false
        weaponIcon.Set(v113.icon, stack.item, {spin = true, outline = true, glow = false, outlineScale = 1.04, outlineTransparency = 0.45, outlineColor = startValue:Lerp(Color3.new(1, 1, 1), 0.5)})

        if not sleep(token, v13.flip / 2, true) then
            return false
        end

        local well2 = v113.well
        local name2 = v113.name
        local count2 = v113.count
        well2.Visible = true
        name2.Visible = true
        count2.Visible = true
        v113.icon.Visible = true
        v113.iconScale.Scale = 0.6
        tw(v113.iconScale, 0.3, {Scale = 1}, Enum.EasingStyle.Back)
        a18.Sounds.Play("Card_Reveal", {pitch = (math.min(cardIndex - 1, 4) * 0.04) + 1})
        v113.sheen.BackgroundTransparency = 0.55
        v113.sheenGrad.Offset = Vector2.new(-1, 0)
        tw(v113.sheenGrad, 0.45, {Offset = Vector2.new(1, 0)}, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        v113.cardGlow.ImageTransparency = 0.35
        tw(v113.cardGlow, 0.8, {ImageTransparency = 0.62}, Enum.EasingStyle.Quad)
        v113.frontPool:Burst(14, {mode = "point", jitter = 130, speedMin = 250, speedMax = 700, sparkChance = 0.5, sparkLen = 110, size = 20, grav = 400, drag = 2, lifeMin = 0.4, lifeMax = 0.8, whiteChance = 0, at = Vector2.new(0, -64), colors = {startValue, startValue:Lerp(Color3.new(1, 1, 1), 0.4)}})
        local levelBefore = stack.levelBefore
        local need = stack.need
        local before = stack.before
        local total = stack.total
        v572 = if const need2 = need then need2 else stack.total
        paintBar(stack, before, need, levelBefore, startValue, (math.min(total, v572)))

        if need then
            v573 = stack.before / need
        else
            v573 = 1
        end

        local clampedValue = math.clamp(v573, 0, 1)
        v113.barFill.Size = UDim2.fromScale(clampedValue, 1)
        v113.barHead.Position = UDim2.fromOffset(clampedValue * v14.barW, 43)
        v113.barBox.Visible = true
        v113.barBox.Position = UDim2.fromOffset(0, 128)
        ui.FadeIn(v113.barBox, TweenInfo.new(pace * 0.18))
        local shards = stack.shards

        task.spawn(
            function()
                --[[
                  line: 1830
                  upvalues:
                    shards (copy, index: 1)
                    v13 (copy, index: 2)
                    token (copy, index: 3)
                    v114 (ref,  index: 4)
                    v113 (copy, index: 5)
                    a18 (copy, index: 6)
                    pace (ref,  index: 7)
                    tw (copy, index: 8)
                ]]
                local v595 = math.min(shards, 12)
                local v596 = v13.count / math.max(v595, 1)

                for index = 1, v595 do
                    local v598 = v114 ~= nil and v114.token == token
                    if not v598 then
                        break
                    end

                    if v114.hurry then
                        break
                    end

                    if v114.skip then
                        break
                    end

                    v113.countText.Text = "x" .. math.floor(((shards * index) / v595) + 0.5)
                    a18.Sounds.Play("Tick", {volume = 0.8, pitch = (index * 0.045) + 1})
                    task.wait(v596 * pace)
                end

                local v599 = v114 ~= nil and v114.token == token
                if v599 then
                    v113.countText.Text = "x" .. shards
                    v113.countScale.Scale = 1.35
                    tw(v113.countScale, 0.25, {Scale = 1}, Enum.EasingStyle.Back)
                end
            end
        )

        a18.Sounds.Play("XP_Tick", {volume = 0.9})

        if need then
            v574 = math.min(1, stack.total / need)
        else
            v574 = 1
        end

        v113.barHead.ImageColor3 = startValue:Lerp(Color3.new(1, 1, 1), 0.45)
        v113.barHead.ImageTransparency = 0.05
        setBar(v574, false)
        tw(v113.barHead, v13.bar + 0.25, {ImageTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0.1)
        local v600 = v114
        local headOpts = {mode = "point", jitter = 6, dir = -90, spread = 70, speedMin = 60, speedMax = 200, kind = "sparkle", size = 16, grav = 300, drag = 1, lifeMin = 0.3, lifeMax = 0.6, whiteChance = 0}
        local newVector2 = Vector2.new

        if need then
            v575 = stack.before / need
            v575 = sleep
        else
            v575 = 0
            v575 = sleep
        end

        headOpts.at = newVector2(-165 + (330 * v575), 171)
        headOpts.colors = {startValue:Lerp(Color3.new(1, 1, 1), 0.4)}
        v600.headOpts = headOpts
        local v603 = v113.frontPool:Emit(34, v114.headOpts)
        local v604 = v575(token, math.max(v13.bar, v13.count) * v570, true)
        v603()

        if v114 then
            v114.headOpts = nil
        end

        if not v604 then
            return false
        end

        v113.countText.Text = "x" .. shards
        finishGroup()
        v114.group = nil
        v114.hurry = false
        v114.tapped = false

        if stack.unlocked then
            local v605
            v113.barFlash.BackgroundColor3 = colors.Gold
            v113.barFlash.BackgroundTransparency = 0.2
            tw(v113.barFlash, 0.4, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)

            if not sleep(token, 0.18, false) then
                return false
            end

            if not phaseNewItem(token, stack) then
                return false
            end

            v114.phase = "card"
            v113.tag.BackgroundColor3 = colors.Gold
            v113.tagText.Text = "NEW"
            v113.tagText.TextColor3 = colors.TextDark
            ui.Pop(v113.tag, 1.6)
            paintBar(stack, stack.surplus, stack.needAfter, 1, startValue, stack.surplus)

            if stack.needAfter then
                v605 = stack.surplus / stack.needAfter
                v605 = v14
            else
                v605, v605 = 1, v14
            end

            local clampedValue2 = math.clamp(v605, 0, 1)
            v113.barFill.Size = UDim2.fromScale(clampedValue2, 1)
            v113.barHead.Position = UDim2.fromOffset(clampedValue2 * v605.barW, 43)
        end

        if stack.ready then
            v113.stamp.Visible = true
            v113.stampScale.Scale = 2.4
            v113.stamp.Rotation = -18
            tw(v113.stampScale, 0.22, {Scale = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            tw(v113.stamp, 0.22, {Rotation = -8}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            a18.Sounds.Play("Upgrade_Ready")

            if not sleep(token, 0.22, false) then
                return false
            end

            v347 = 8
            v348 = 0
            v349 = 0.2
            v113.barGrad.Color = ColorSequence.new(theme.Lighten(colors.Success, 0.15), colors.SuccessDark)
            v113.barFlash.BackgroundColor3 = colors.Success
            v113.barFlash.BackgroundTransparency = 0.25
            tw(v113.barFlash, 0.4, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)
            v113.frontPool:Burst(16, {mode = "point", jitter = 110, speedMin = 250, speedMax = 650, sparkChance = 0.5, sparkLen = 110, size = 20, grav = 500, drag = 1.8, lifeMin = 0.4, lifeMax = 0.8, whiteChance = 0, at = Vector2.new(0, -67.42), colors = {colors.Success, theme.Lighten(colors.Success, 0.4)}})
        end

        v114.hurry = false
        v114.tapped = false
        local v607 = v13.dwell * v570
        local v608 = stack.ready and 0.35 or 0
        sleep(token, v607 + v608, true)
        local v609 = v114 ~= nil and v114.token == token

        if not v609 or v114.skip then
            return false
        end

        if cardIndex ~= #v114.reveal.stacks then
            local cardOut = v13.cardOut
            local propertyTable = {}
            local udim2FromOffset = UDim2.fromOffset
            local v613 = cardIndex % 2 ~= 0 and -520 or 520
            propertyTable.Position = udim2FromOffset(v613, -104)
            propertyTable.Rotation = cardIndex % 2 ~= 0 and -14 or 14
            tw(card, cardOut, propertyTable, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            tw(v113.cardScale, v13.cardOut, {Scale = 0.6839999999999999}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            ui.FadeOut(v113.barBox, TweenInfo.new(v13.cardOut * 0.8 * pace))

            if not sleep(token, v13.cardOut, false) then
                return false
            end

            card.Visible = false
            ui.Unfade(v113.barBox)
            v113.barBox.Visible = false
        end

        return true
    end

    do
        local function chanceText(a615)
            --[[
              name: chanceText
              line: 1932
            ]]
            if 1 <= a615 then
                return "100%"
            end

            local v616 = a615 * 100

            if v616 < 1 then
                return "<1%"
            end

            local flooredValue = math.floor(v616 + 0.5)

            if not (100 <= flooredValue) then
                return flooredValue .. "%"
            end

            return ">99%"
        end
    end

    local function ticketWord(a619)
        --[[
          name: ticketWord
          line: 1943
        ]]
        local stringFormat = string.format
        local v621 = a619 ~= 1 and "TICKETS" or "TICKET"

        return stringFormat("+%d %s", a619, v621)
    end

    local function ticketOut(a623: number)
        --[[
          name: ticketOut
          line: 1947
          upvalues:
            v113 (copy, index: 1)
            count (ref,  index: 2)
            pace (ref,  index: 3)
            tweenService (copy, index: 4)
        ]]
        if not v113.tkRoot or not v113.tkRoot.Visible then
            return
        end

        local v624 = count
        local tweenInfo = TweenInfo.new(a623 * pace, Enum.EasingStyle.Quad)
        tweenService:Create(v113.tkGroup, tweenInfo, {GroupTransparency = 1}):Play()
        tweenService:Create(v113.tkScale, tweenInfo, {Scale = 0.75}):Play()
        tweenService:Create(v113.tkGlow, tweenInfo, {ImageTransparency = 1}):Play()

        for _, instance in {v113.tkChance, v113.tkWin} do
            local v628
            tweenService:Create(instance, tweenInfo, {TextTransparency = 1}):Play()

            if const v629 = if instance:IsA("TextLabel") then instance:FindFirstChildWhichIsA("UIStroke") else nil then
                if type((v629:GetAttribute("Authored"))) ~= "number" then
                    v629:SetAttribute("Authored", v629.Transparency)
                end

                v628 = v629
            else
                v628 = nil
            end

            if v628 then
                tweenService:Create(v628, tweenInfo, {Transparency = 1}):Play()
            end
        end

        task.delay(
            (a623 * pace) + 0.05,
            function()
                --[[
                  line: 1963
                  upvalues:
                    count (ref,  index: 1)
                    v624 (copy, index: 2)
                    v113 (copy, index: 3)
                ]]
                if count == v624 then
                    v113.tkRoot.Visible = false
                end
            end
        )
    end

    local function phaseTicket(token: number)
        --[[
          name: phaseTicket
          line: 1972
          upvalues:
            v114 (ref,  index: 1)
            v113 (copy, index: 2)
            tw (copy, index: 3)
            v13 (copy, index: 4)
            ui (copy, index: 5)
            pace (ref,  index: 6)
            vector2 (copy, index: 7)
            cframe (ref,  index: 8)
            project (copy, index: 9)
            v20 (copy, index: 10)
            colors (copy, index: 11)
            a18 (copy, index: 12)
            animate (copy, index: 13)
            tweenService (copy, index: 14)
            sleep (copy, index: 15)
            finishGroup (copy, index: 16)
            v147 (copy, index: 17)
            v146 (copy, index: 18)
            v347 (ref,  index: 19)
            v348 (ref,  index: 20)
            v349 (ref,  index: 21)
            color3FromRGB (copy, index: 22)
        ]]
        local ticket = v114.reveal.ticket

        if not ticket or not (0 < ticket.chance) then
            return true
        end

        local at
        local rotation
        local text
        local transparency, v637
        local transparency2, v639
        local v640
        v114.phase = "ticket"
        v114.hurry = false
        v114.tapped = false
        v114.group = {}
        local stackCount = #v114.reveal.stacks
        local size = UDim2.fromScale(0.82, 0.82)
        local visible = v113.card.Visible
        if visible then
            local v644 = stackCount % 2 ~= 0 and -1 or 1
            tw(v113.card, v13.cardOut, {Position = UDim2.fromOffset(v644 * 520, -104), Rotation = v644 * 14}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            tw(v113.cardScale, v13.cardOut, {Scale = 0.6839999999999999}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

            if v113.barBox.Visible then
                ui.FadeOut(v113.barBox, TweenInfo.new(v13.cardOut * 0.8 * pace))
            end
        end

        if v114.look.noChest then
            at = vector2
        else
            local vector22 = project((Vector3.new(0, cframe.Position.Y + 0.2, 0)))
            local position = v113.chestHolder.Position
            at = Vector2.new(position.X.Offset + (vector22.X * 0.46), 290 + (vector22.Y * 0.46))
        end

        local tkGroup = v113.tkGroup
        v113.tkRoot.Visible = true
        tkGroup.Position = UDim2.fromOffset(at.X, at.Y)

        if stackCount % 2 ~= 0 then
            rotation = 200
        else
            rotation = -200
        end

        tkGroup.Rotation = rotation
        tkGroup.GroupTransparency = 0
        tkGroup.GroupColor3 = Color3.new(1, 1, 1)
        v113.tkScale.Scale = 0.2
        v113.tkFlip.Size = size
        v113.tkGlow.Position = UDim2.fromOffset(0, -64)
        v113.tkGlow.Size = UDim2.fromOffset(420, 420)
        v113.tkGlow.ImageColor3 = v20
        v113.tkGlow.ImageTransparency = 1
        local tkChance = v113.tkChance
        local chance = ticket.chance

        if not (1 <= chance) then
            local v650 = chance * 100

            if not (v650 < 1) then
                local flooredValue = math.floor(v650 + 0.5)

                if not (100 <= flooredValue) then
                    text = flooredValue .. "%"
                else
                    text = ">99%"
                end
            else
                text = "<1%"
            end
        else
            text = "100%"
        end

        tkChance.Text = text
        v113.tkChance.TextColor3 = colors.Text
        v113.tkChance.Position = UDim2.fromOffset(0, 66)
        local tkChance2 = v113.tkChance
        tkChance2.TextTransparency = 1

        if const v653 = if tkChance2:IsA("TextLabel") then tkChance2:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v653:GetAttribute("Authored"))) ~= "number" then
                v653:SetAttribute("Authored", v653.Transparency)
            end

            transparency = 1
            v637 = v653
        else
            transparency = 1
            v637 = nil
        end

        if v637 then
            v637.Transparency = transparency
        end

        v113.tkWin.Visible = false
        local tkWin = v113.tkWin
        tkWin.TextTransparency = 1

        if const v655 = if tkWin:IsA("TextLabel") then tkWin:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v655:GetAttribute("Authored"))) ~= "number" then
                v655:SetAttribute("Authored", v655.Transparency)
            end

            transparency2 = 1
            v639 = v655
        else
            transparency2 = 1
            v639 = nil
        end

        if v639 then
            v639.Transparency = transparency2
        end

        a18.Sounds.Play("Card_Whoosh", {pitch = 1.08})
        animate("sq", {{0.1, 0.06, "outQuad"}, {0, 0.16, "outQuad"}})
        v113.backPool:Burst(8, {mode = "point", jitter = 30, dir = -90, spread = 40, speedMin = 250, speedMax = 600, kind = "sparkle", size = 24, grav = 700, drag = 1.3, lifeMin = 0.4, lifeMax = 0.8, whiteChance = 0, at = at, colors = {v20, v20:Lerp(Color3.new(1, 1, 1), 0.35)}})
        tw(tkGroup, v13.ticketFly, {Position = UDim2.fromOffset(0, -64)}, Enum.EasingStyle.Quint)
        tw(tkGroup, v13.ticketFly, {Rotation = 0}, Enum.EasingStyle.Quart)
        tw(v113.tkScale, v13.ticketFly, {Scale = 1}, Enum.EasingStyle.Back)
        tw(v113.tkGlow, v13.ticketFly, {ImageTransparency = 0.62}, Enum.EasingStyle.Quad)
        tw(v113.tkChance, 0.2, {TextTransparency = 0, Position = UDim2.fromOffset(0, 52)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0.1)
        local v656 = v13.ticketFly * 0.8
        local tween = nil

        task.spawn(
            function()
                --[[
                  line: 2026
                  upvalues:
                    v656 (copy, index: 1)
                    pace (ref,  index: 2)
                    v13 (copy, index: 3)
                    token (copy, index: 4)
                    v114 (ref,  index: 5)
                    a18 (copy, index: 6)
                    tweenService (copy, index: 7)
                    v113 (copy, index: 8)
                    size (copy, index: 9)
                    tween (ref,  index: 10)
                ]]
                task.wait(v656 * pace)

                for v658, ticketFlip in v13.ticketFlips do
                    local v660 = v114 ~= nil and v114.token == token

                    if not v660 or v114.hurry or v114.skip or v114.phase ~= "ticket" then
                        return
                    end

                    local v661 = v658 % 2 == 1

                    if v658 == 1 then
                        a18.Sounds.Play("Card_Flip", {pitch = 1.12})
                    elseif not v661 then
                        a18.Sounds.Play("Tick", {volume = 0.7, pitch = 1 + (v658 * 0.06)})
                    end

                    local tkFlip = v113.tkFlip
                    local v663 = TweenInfo.new
                    local v664 = ticketFlip * pace
                    local quad = Enum.EasingStyle.Quad
                    local easingDirection = if v661 then Enum.EasingDirection.In else Enum.EasingDirection.Out
                    v663 = v663(v664, quad, easingDirection)
                    local propertyTable = {Size = if v661 then UDim2.fromScale(0, 0.82) else size}
                    local tween2 = tweenService:Create(tkFlip, v663, propertyTable)
                    tween = tween2
                    tween2:Play()
                    task.wait(ticketFlip * pace)
                end
            end
        )

        local v669 = v656

        for _, ticketFlip in v13.ticketFlips do
            v669 += ticketFlip
        end

        local v672 = sleep(token, math.max(v13.ticketFly, v669), true)

        if visible then
            local v673 = v114 ~= nil and v114.token == token
            if v673 then
                v113.card.Visible = false
                ui.Unfade(v113.barBox)
                v113.barBox.Visible = false
            end
        end

        if not v672 then
            return false
        end

        if v114.hurry then
            finishGroup()

            for v674, v675 in v147 do
                if const v676 = v675[#v675] then
                    v146[v674] = v676.to
                end
            end

            table.clear(v147)
        end

        if tween then
            tween:Cancel()
        end

        v113.tkFlip.Size = size
        v114.hurry = false
        v114.tapped = false
        v114.group = {}

        if ticket.won then
            local v677
            a18.Sounds.Play("Coin")
            a18.Sounds.Play("Card_Reveal", {pitch = 1.12})
            v113.tkScale.Scale = 1.32
            tw(v113.tkScale, 0.3, {Scale = 1}, Enum.EasingStyle.Back)
            v113.tkGlow.ImageColor3 = colors.Gold
            v113.tkGlow.ImageTransparency = 0.12
            v113.tkGlow.Size = UDim2.fromOffset(240, 240)
            tw(v113.tkGlow, 0.45, {ImageTransparency = 0.5, Size = UDim2.fromOffset(480, 480)}, Enum.EasingStyle.Quart)
            v113.frontPool:Burst(18, {mode = "point", jitter = 50, speedMin = 250, speedMax = 650, sparkChance = 0.5, sparkLen = 100, size = 22, grav = 500, drag = 1.8, lifeMin = 0.4, lifeMax = 0.8, whiteChance = 0, at = Vector2.new(0, -64), colors = {colors.Gold, colors.Gold:Lerp(Color3.new(1, 1, 1), 0.4)}})
            v347 = 6
            v348 = 0
            v349 = 0.18
            local count = ticket.count
            local stringFormat = string.format

            if count ~= 1 then
                v677 = "TICKETS"
            else
                v677 = "TICKET"
            end

            local formattedText = stringFormat("+%d %s", count, v677)
            v113.tkWin.Text = if a18.Loc and a18.Loc.T then a18.Loc.T(formattedText) else formattedText
            v113.tkWin.Position = UDim2.fromOffset(0, 52)
            v113.tkWin.Visible = true
            v113.tkWinScale.Scale = 1.8
            tw(v113.tkWinScale, 0.24, {Scale = 1}, Enum.EasingStyle.Back)
            tw(v113.tkWin, 0.1, {TextTransparency = 0}, Enum.EasingStyle.Quad)
            tw(v113.tkChance, 0.2, {TextTransparency = 0.35, Position = UDim2.fromOffset(0, 96)}, Enum.EasingStyle.Quint)
            v640 = v13.ticketWin
        else
            a18.Sounds.Play("Tick", {pitch = 0.72, volume = 0.45})
            tw(tkGroup, 0.16, {GroupTransparency = 0.4, Rotation = 7, GroupColor3 = color3FromRGB(112, 116, 128), Position = UDim2.fromOffset(0, -56)}, Enum.EasingStyle.Quad)
            tw(v113.tkGlow, 0.16, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
            tw(v113.tkChance, 0.16, {TextTransparency = 0.25, TextColor3 = colors.TextMuted}, Enum.EasingStyle.Quad)
            v640 = v13.ticketMiss
        end

        sleep(token, v640, true)

        if v114 and v114.token == token then
            v114.group = nil
            v114.hurry = false
            v114.tapped = false
        end

        local v681 = v114 ~= nil and v114.token == token

        return v681 and not v114.skip
    end

    local v682 = nil

    do
        local function skinData()
            --[[
              name: skinData
              line: 2115
              upvalues:
                v682 (ref,  index: 1)
                shared (copy, index: 2)
            ]]
            if v682 == nil then
                local success, Skins = pcall(
                    function()
                        --[[
                          line: 2117
                          upvalues:
                            shared (copy, index: 1)
                        ]]
                        return require((shared:WaitForChild("Skins")))
                    end
                )

                if not success or type(Skins) ~= "table" then
                    v682 = false
                else
                    v682 = Skins
                end
            end

            return v682 or nil
        end
    end

    local v686 = nil

    local function cosmeticOf(kind, id)
        --[[
          name: cosmeticOf
          line: 2125
          upvalues:
            v686 (ref,  index: 1)
            shared (copy, index: 2)
        ]]
        if v686 == nil then
            local success, Cosmetics = pcall(
                function()
                    --[[
                      line: 2127
                      upvalues:
                        shared (copy, index: 1)
                    ]]
                    return require((shared:WaitForChild("Cosmetics")))
                end
            )

            if not success or type(Cosmetics) ~= "table" then
                v686 = false
            else
                v686 = Cosmetics
            end
        end

        if not v686 or type(id) ~= "string" then
            return nil
        end

        local success, result = pcall(v686.Get, kind, id)
        if success then
            return result
        end

        return nil
    end

    local v694 = nil

    local function playerCard()
        --[[
          name: playerCard
          line: 2139
          upvalues:
            v694 (ref, index: 1)
        ]]
        if v694 == nil then
            local playerCard = script.Parent.Parent:FindFirstChild("PlayerCard")

            local success, PlayerCard = pcall(
                function()
                    --[[
                      line: 2142
                      upvalues:
                        playerCard (copy, index: 1)
                    ]]
                    local playerCard2 = playerCard
                    return require(playerCard2)
                end
            )

            if not success or type(PlayerCard) ~= "table" then
                v694 = false
            else
                v694 = PlayerCard
            end
        end

        return v694 or nil
    end

    do
        local function skinOf(a701)
            --[[
              name: skinOf
              line: 2149
              upvalues:
                v682 (ref,  index: 1)
                shared (copy, index: 2)
            ]]
            if v682 == nil then
                local success, Skins = pcall(
                    function()
                        --[[
                          line: 2117
                          upvalues:
                            shared (copy, index: 1)
                        ]]
                        return require((shared:WaitForChild("Skins")))
                    end
                )

                if not success or type(Skins) ~= "table" then
                    v682 = false
                else
                    v682 = Skins
                end
            end

            local v704 = v682 or nil

            if v704 and type(a701) == "string" then
                return (v704.Get(a701))
            end

            return nil
        end
    end

    local v705 = {banner = color3FromRGB(88, 124, 220), title = color3FromRGB(176, 160, 236), xpBoost = color3FromRGB(118, 236, 196)}

    local function passColor(a707)
        --[[
          name: passColor
          line: 2155
          upvalues:
            v682 (ref,  index: 1)
            shared (copy, index: 2)
            colors (copy, index: 3)
            v705 (copy, index: 4)
        ]]
        local v708

        if a707.kind ~= "skin" then
            return v705[a707.kind] or colors.Accent
        end

        local id = a707.id

        if v682 == nil then
            local success, Skins = pcall(
                function()
                    --[[
                      line: 2117
                      upvalues:
                        shared (copy, index: 1)
                    ]]
                    return require((shared:WaitForChild("Skins")))
                end
            )

            if not success or type(Skins) ~= "table" then
                v682 = false
            else
                v682 = Skins
            end
        end

        local v712 = v682 or nil

        if v712 and type(id) == "string" then
            v708 = v712.Get(id)
        else
            v708 = nil
        end

        if v682 == nil then
            local success, Skins = pcall(
                function()
                    --[[
                      line: 2117
                      upvalues:
                        shared (copy, index: 1)
                    ]]
                    return require((shared:WaitForChild("Skins")))
                end
            )

            if not success or type(Skins) ~= "table" then
                v682 = false
            else
                v682 = Skins
            end
        end

        local v715 = v682 or nil
        local v716 = v708 and v715 and v715.Rarity(v708.rarity)

        if v716 and typeof(v716.color) == "Color3" then
            return v716.color
        end

        return colors.Gold
    end

    do
        local function passHeadline(a718)
            --[[
              name: passHeadline
              line: 2164
            ]]
            if a718.duplicate then
                return "DUPLICATE"
            end

            if a718.kind == "skin" then
                return "NEW SKIN"
            end

            if a718.kind == "banner" then
                return "NEW BANNER"
            end

            if a718.kind == "title" then
                return "NEW TITLE"
            end

            if a718.kind == "xpBoost" then
                return "2X SEASON XP"
            end

            return "NEW"
        end
    end

    local function passName(a720)
        --[[
          name: passName
          line: 2170
          upvalues:
            v682 (ref,  index: 1)
            shared (copy, index: 2)
            weaponInfo (copy, index: 3)
            cosmeticOf (copy, index: 4)
        ]]
        local id, success, Skins
        local v724
        local v725
        local v726
        local v727, v728, v729, v730, v731, v732 = false, false, false, false, false, false

        if a720.kind == "skin" then
            id = a720.id

            if v682 ~= nil then
                v729 = true
            else
                success, Skins = pcall(
                    function()
                        --[[
                          line: 2117
                          upvalues:
                            shared (copy, index: 1)
                        ]]
                        return require((shared:WaitForChild("Skins")))
                    end
                )

                if success then
                    if type(Skins) ~= "table" then
                        v727 = true
                    else
                        v726 = Skins
                        v728 = true
                    end
                else
                    v727 = true
                end
            end
        elseif a720.kind ~= "banner" and a720.kind ~= "title" then
            if a720.kind ~= "xpBoost" then
                return ""
            end

            return string.format("NEXT %d MATCHES", (math.floor(tonumber(a720.amount) or 0)))
        end

        if v727 then
            v726 = false
            v728 = true
        end

        if v728 then
            v682 = v726
            v729 = true
        end

        if v729 then
            if const v733 = v682 or nil then
                if type(id) ~= "string" then
                    v730 = true
                else
                    v725 = v733.Get(id)
                    v731 = true
                end
            else
                v730 = true
            end
        end

        if v730 then
            v725 = nil
            v731 = true
        end

        if v731 then
            if v725 then
                return (string.upper(v725.name .. " " .. weaponInfo.Name(v725.weapon)))
            end

            return (string.upper((tostring(a720.id))))
        end

        local v734 = cosmeticOf(a720.kind, a720.id)
        local stringUpper = string.upper

        if v734 then
            v724 = v734.name

            if not v724 then
                v724 = v734.text

                if not v724 then
                    v732 = true
                end
            end
        else
            v732 = true
        end

        if v732 then
            v724 = a720.id
        end

        return stringUpper((tostring(v724)))
    end

    local function passNameShown(a737)
        --[[
          name: passNameShown
          line: 2184
          upvalues:
            a18 (copy, index: 1)
            v682 (ref,  index: 2)
            shared (copy, index: 3)
            weaponInfo (copy, index: 4)
            passName (copy, index: 5)
        ]]
        local v738 = if a18.Loc and a18.Loc.T
            then a18.Loc.T
            else function(a739)
                --[[
                  line: 2185
                ]]
                return a739
            end

        if a737.kind ~= "skin" then
            if a737.kind == "xpBoost" then
                return v738(passName(a737))
            end

            return passName(a737)
        end

        local v740
        local id = a737.id

        if v682 == nil then
            local success, Skins = pcall(
                function()
                    --[[
                      line: 2117
                      upvalues:
                        shared (copy, index: 1)
                    ]]
                    return require((shared:WaitForChild("Skins")))
                end
            )

            if not success or type(Skins) ~= "table" then
                v682 = false
            else
                v682 = Skins
            end
        end

        local v744 = v682 or nil

        if v744 and type(id) == "string" then
            v740 = v744.Get(id)
        else
            v740 = nil
        end

        if v740 then
            return string.upper(v740.name) .. " " .. v738(string.upper(weaponInfo.Name(v740.weapon)))
        end

        return (string.upper((tostring(a737.id))))
    end

    local function passSub(a746)
        --[[
          name: passSub
          line: 2196
          upvalues:
            ticketWord (copy, index: 1)
            v682 (ref,  index: 2)
            shared (copy, index: 3)
        ]]
        local v747 = not a746.level and "" or string.format("TIER %d", a746.level)

        local function with(a749)
            --[[
              name: with
              line: 2198
              upvalues:
                v747 (copy, index: 1)
            ]]
            if v747 ~= "" then
                return a749 .. "  ·  " .. v747
            end

            return a749
        end

        if a746.duplicate then
            return string.format("ALREADY YOURS  ·  %s INSTEAD", ticketWord((math.max(1, (math.floor((tonumber(a746.tickets)
                or 1)))))))
        end

        if a746.kind ~= "skin" then
            if a746.kind == "banner" then
                if v747 ~= "" then
                    return "YOUR CARD'S BACKGROUND" .. "  ·  " .. v747
                end

                return "YOUR CARD'S BACKGROUND"
            end

            if a746.kind == "title" then
                if v747 ~= "" then
                    return "SHOWS UNDER YOUR NAME" .. "  ·  " .. v747
                end

                return "SHOWS UNDER YOUR NAME"
            end

            if a746.kind ~= "xpBoost" then
                return v747
            end

            if v747 ~= "" then
                return "DOUBLE SEASON XP" .. "  ·  " .. v747
            end

            return "DOUBLE SEASON XP"
        end

        local v750
        local id = a746.id

        if v682 == nil then
            local success, Skins = pcall(
                function()
                    --[[
                      line: 2117
                      upvalues:
                        shared (copy, index: 1)
                    ]]
                    return require((shared:WaitForChild("Skins")))
                end
            )

            if not success or type(Skins) ~= "table" then
                v682 = false
            else
                v682 = Skins
            end
        end

        local v754 = v682 or nil

        if v754 and type(id) == "string" then
            v750 = v754.Get(id)
        else
            v750 = nil
        end

        if v682 == nil then
            local success, Skins = pcall(
                function()
                    --[[
                      line: 2117
                      upvalues:
                        shared (copy, index: 1)
                    ]]
                    return require((shared:WaitForChild("Skins")))
                end
            )

            if not success or type(Skins) ~= "table" then
                v682 = false
            else
                v682 = Skins
            end
        end

        local v757 = v682 or nil
        local v758 = v750 and v757 and v757.Rarity(v750.rarity)
        local v759 = string.upper
        local name = v758 and v758.name or "SKIN"
        v759 = v759(name)

        if v747 ~= "" then
            return v759 .. "  ·  " .. v747
        end

        return v759
    end

    local function clearPassArt(a762)
        --[[
          name: clearPassArt
          line: 2218
        ]]
        for _, child in a762:GetChildren() do
            if child.Name == "PassArt" then
                child:Destroy()
            end
        end
    end

    local function passArt(parent, a767, zIndex: number)
        --[[
          name: passArt
          line: 2225
          upvalues:
            clearPassArt (copy, index: 1)
            ui (copy, index: 2)
            playerCard (copy, index: 3)
            passColor (copy, index: 4)
            colors (copy, index: 5)
            fontFace (copy, index: 6)
            a18 (copy, index: 7)
        ]]
        local xpBoost
        local v770, v771, v772 = false, false, false
        clearPassArt(parent)
        local parent2 = ui.new("Frame", {Name = "PassArt", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ZIndex = zIndex, Parent = parent})
        local v774 = playerCard()

        if a767.kind ~= "banner" then
            v770 = true
        elseif v774 then
            local parent3 = ui.new("Frame", {Name = "Plate", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.15, 0.58), ZIndex = zIndex, Parent = parent2})
            local success, result = pcall(v774.Art, {Scrim = "none", Parent = parent3, Banner = a767.id, Corner = UDim.new(0, 10), ZIndex = zIndex})

            if success and type(result) == "table" then
                if result.Frame then
                    ui.Stroke(passColor(a767):Lerp(Color3.new(1, 1, 1), 0.25), 2, 0.3).Parent = result.Frame
                    return parent2
                end
            end
        else
            v770 = true
        end

        if v770 then
            if a767.kind == "title" and v774 then
                local parent4 = ui.new("Frame", {Name = "Plate", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.15, 0.36), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.15, ZIndex = zIndex, (ui.Corner(10)), Parent = parent2})
                ui.Stroke(passColor(a767), 2, 0.35).Parent = parent4

                pcall(
                    function()
                        --[[
                          line: 2238
                          upvalues:
                            v774 (copy, index: 1)
                            parent (copy, index: 2)
                            zIndex (copy, index: 3)
                            parent4 (copy, index: 4)
                            a767 (copy, index: 5)
                        ]]
                        local v779 = v774.TitleLabel({Name = "Title", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -16, 1, -8), TextSize = math.max(14, (math.floor(parent.AbsoluteSize.Y * 0.12))), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = zIndex + 1, Parent = parent4})
                        v779.TextScaled = true
                        v774.SetTitle(v779, (a767.id or ""))
                    end
                )

                return parent2
            end

            if a767.kind == "xpBoost" then
                if type(ui.Assets.Season) ~= "table" then
                    v771 = true
                else
                    xpBoost = ui.Assets.Season.XpBoost

                    if xpBoost then
                        v772 = true
                    else
                        v771 = true
                    end
                end
            elseif a767.kind == "tickets" and a18.Wallet and a18.Wallet.Icon then
                local icon = a18.Wallet.Icon
                local v781 = {Name = "Ticket", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = zIndex, Parent = parent2}
                icon("tickets", 120, v781).Size = UDim2.fromScale(0.8, 0.8)
            end
        end

        if v771 then
            xpBoost = ""
            v772 = true
        end

        if v772 then
            if type(xpBoost) == "string" then
                if xpBoost ~= "" then
                    ui.Image(xpBoost, {Name = "Token", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.8, 0.8), ScaleType = Enum.ScaleType.Fit, ZIndex = zIndex, Parent = parent2})
                    return parent2
                end
            end

            local parent5 = ui.new("TextLabel", {Name = "Token", Text = "2X", TextScaled = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.9, 0.6), FontFace = fontFace, TextColor3 = passColor(a767), ZIndex = zIndex, Parent = parent2})
            ui.TextStroke(colors.Void, 3, 0.25).Parent = parent5

            return parent2
        end

        return parent2
    end

    local function passTiles(reveal)
        --[[
          name: passTiles
          line: 2258
        ]]
        local v785 = {}
        local v786 = reveal.pass or {}
        local v787 = v786.items or {}

        for _, cos in v787 do
            table.insert(v785, {cos = cos})
        end

        local tickets = math.max(0, (math.floor((tonumber(v786.tickets) or 0))))

        if 0 < tickets then
            table.insert(v785, {tickets = tickets})
        end

        return v785
    end

    local function paintPassTile(a792, a793)
        --[[
          name: paintPassTile
          line: 2270
          upvalues:
            passColor (copy, index: 1)
            v20 (copy, index: 2)
            colors (copy, index: 3)
            weaponIcon (copy, index: 4)
            v682 (ref,  index: 5)
            shared (copy, index: 6)
            passArt (copy, index: 7)
            passNameShown (copy, index: 8)
            a18 (copy, index: 9)
        ]]
        local v794
        local text
        local text2
        local v797
        local cos = a793.cos
        local v799 = if cos then passColor(cos) else v20
        a792.grad.Color = ColorSequence.new(v799:Lerp(colors.Void, 0.2), v799:Lerp(colors.Void, 0.7))
        a792.stroke.Color = v799:Lerp(Color3.new(1, 1, 1), 0.4)
        a792.bar.Visible = false
        weaponIcon.Set(a792.icon, nil)

        if not cos or cos.kind ~= "skin" then
            v794 = nil
        else
            local id = cos.id

            if v682 == nil then
                local success, Skins = pcall(
                    function()
                        --[[
                          line: 2117
                          upvalues:
                            shared (copy, index: 1)
                        ]]
                        return require((shared:WaitForChild("Skins")))
                    end
                )

                if not success or type(Skins) ~= "table" then
                    v682 = false
                else
                    v682 = Skins
                end
            end

            local v803 = v682 or nil

            if v803 and type(id) == "string" then
                v794 = v803.Get(id)
            else
                v794 = nil
            end
        end

        if v794 then
            weaponIcon.Set(a792.icon, v794.weapon, {outline = false, glow = false, skin = v794.id})
        else
            passArt(a792.icon, cos or {kind = "tickets"}, 15)
        end

        a792.name.AutoLocalize = false
        local name = a792.name

        if cos then
            text = passNameShown(cos)
        else
            text = if a18.Loc and a18.Loc.T then a18.Loc.T("CRATE TICKETS") else "CRATE TICKETS"
        end

        name.Text = text
        local count = a792.count

        if a793.tickets then
            text2 = "+" .. tostring(a793.tickets)
        else
            text2 = if cos and cos.duplicate then "+" .. tostring(cos.tickets or 1) else ""
        end

        count.Text = text2
        local count2 = a792.count

        if a793.tickets or cos and cos.duplicate then
            v797 = v20
        else
            v797 = colors.Text
        end

        count2.TextColor3 = v797
        a792.tag.Visible = true

        if cos and cos.duplicate then
            a792.tag.BackgroundColor3 = colors.Raised
            a792.tagText.Text = "DUPLICATE"
            a792.tagText.TextColor3 = colors.TextDim

            return
        end

        if cos then
            a792.tag.BackgroundColor3 = colors.Gold
            a792.tagText.Text = (cos.kind ~= "skin"
                and (cos.kind ~= "banner" and (cos.kind ~= "title" and "BOOST" or "TITLE") or "BANNER"))
                or "NEW SKIN"
            a792.tagText.TextColor3 = colors.TextDark

            return
        end

        a792.tag.BackgroundColor3 = v20
        a792.tagText.Text = "TICKETS"
        a792.tagText.TextColor3 = colors.TextDark
    end

    local hasRun2 = false
    local v808 = 0
    local v809 = nil

    do
        local function setEquip(text, active)
            --[[
              name: setEquip
              line: 2307
              upvalues:
                v113 (copy, index: 1)
                colors (copy, index: 2)
            ]]
            v113.passEquipText.Text = text
            v113.passEquip.Active = active
            v113.passEquip.AutoButtonColor = false
            v113.passEquip.BackgroundColor3 = if active then colors.Accent else colors.Raised
        end
    end

    local function buildPass()
        --[[
          name: buildPass
          line: 2313
          upvalues:
            hasRun2 (ref,  index: 1)
            v113 (copy, index: 2)
            ui (copy, index: 3)
            colors (copy, index: 4)
            theme (copy, index: 5)
            fonts (copy, index: 6)
            v809 (ref,  index: 7)
            a18 (copy, index: 8)
            v114 (ref,  index: 9)
            v682 (ref,  index: 10)
            shared (copy, index: 11)
            v808 (ref,  index: 12)
            layout (copy, index: 13)
        ]]
        if hasRun2 then
            return
        end

        hasRun2 = true
        v113.newArt = ui.new("Frame", {Name = "Art", BackgroundTransparency = 1, Visible = false, ZIndex = 23, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, -40), Size = UDim2.fromOffset(520, 300), Parent = v113.newRoot})
        v113.newArtScale = ui.new("UIScale", {Parent = v113.newArt})
        local ui2 = ui.new("TextButton", {Name = "Equip", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, 330), Size = UDim2.fromOffset(240, 60), BackgroundColor3 = colors.Accent, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 27, (ui.Corner(theme.Radius.Pill)), Parent = v113.newRoot})
        ui.Stroke(colors.Text, 1.5, 0.75).Parent = ui2
        v113.passEquip = ui2
        v113.passEquipScale = ui.new("UIScale", {Parent = ui2})
        v113.passEquipText = ui.new("TextLabel", {Name = "Text", Text = "EQUIP", TextSize = 26, ZIndex = 28, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = ui2})

        ui2.Activated:Connect(
            function()
                --[[
                  line: 2326
                  upvalues:
                    v809 (ref,  index: 1)
                    ui2 (copy, index: 2)
                    a18 (copy, index: 3)
                    v113 (copy, index: 4)
                    colors (copy, index: 5)
                    v114 (ref,  index: 6)
                    v682 (ref,  index: 7)
                    shared (copy, index: 8)
                    ui (copy, index: 9)
                ]]
                local v815 = v809

                if not v815 or not ui2.Active then
                    return
                end

                a18.Sounds.Play("Click")
                v113.passEquipText.Text = "…"
                v113.passEquip.Active = false
                v113.passEquip.AutoButtonColor = false
                v113.passEquip.BackgroundColor3 = colors.Raised

                if v114 then
                    v114.tapped = false
                end

                task.spawn(
                    function()
                        --[[
                          line: 2336
                          upvalues:
                            v815 (copy, index: 1)
                            v682 (ref,  index: 2)
                            shared (copy, index: 3)
                            a18 (copy, index: 4)
                            v809 (ref,  index: 5)
                            v113 (copy, index: 6)
                            colors (copy, index: 7)
                            ui (copy, index: 8)
                            ui2 (copy, index: 9)
                        ]]
                        local v816 = false
                        local v817 = nil

                        if v815.kind ~= "skin" then
                            if (v815.kind == "banner" or v815.kind == "title") and a18.Remotes then
                                local v818, v819, v820 = a18.Remotes.Invoke("CosmeticAction", "Equip", v815.kind, v815.id)
                                v816 = v818 == true and v819 == true

                                if v816 then
                                    v817 = nil
                                elseif type(v820) ~= "string" then
                                    v817 = nil
                                else
                                    v817 = v820
                                end
                            end
                        else
                            local v821
                            local id = v815.id

                            if v682 == nil then
                                local success, Skins = pcall(
                                    function()
                                        --[[
                                          line: 2117
                                          upvalues:
                                            shared (copy, index: 1)
                                        ]]
                                        return require((shared:WaitForChild("Skins")))
                                    end
                                )

                                if not success or type(Skins) ~= "table" then
                                    v682 = false
                                else
                                    v682 = Skins
                                end
                            end

                            local v825 = v682 or nil

                            if v825 and type(id) == "string" then
                                v821 = v825.Get(id)
                            else
                                v821 = nil
                            end

                            if v821 and a18.Skins and a18.Skins.Equip then
                                local v826
                                v816, v826 = a18.Skins.Equip(v821.weapon, v821.id)
                                v817 = v826
                            end
                        end

                        if v809 ~= v815 then
                            return
                        end

                        if v816 then
                            v113.passEquipText.Text = "EQUIPPED"
                            v113.passEquip.Active = false
                            v113.passEquip.AutoButtonColor = false
                            v113.passEquip.BackgroundColor3 = colors.Raised
                            ui.Pop(ui2, 1.12)
                            a18.Sounds.Play("Select")

                            return
                        end

                        v113.passEquipText.Text = "EQUIP"
                        v113.passEquip.Active = true
                        v113.passEquip.AutoButtonColor = false
                        v113.passEquip.BackgroundColor3 = colors.Accent

                        if v817 then
                            a18.Toast(tostring(v817), "error")
                        end
                    end
                )
            end
        )

        if a18.Wallet and a18.Wallet.Counters then
            local success, result = pcall(
                a18.Wallet.Counters,
                v113.root,
                {
                    ZIndex = 31,
                    get = {
                        tickets = (function()
                            --[[
                              name: tickets
                              line: 2365
                              upvalues:
                                v808 (ref, index: 1)
                            ]]
                            return v808
                        end)
                    }
                }
            )

            if success and result then
                v113.passPill = result
                result.Frame.Visible = false
            end
        end

        layout()
    end

    do
        local function hidePass()
            --[[
              name: hidePass
              line: 2375
              upvalues:
                v809 (ref,  index: 1)
                v113 (copy, index: 2)
                clearPassArt (copy, index: 3)
            ]]
            v809 = nil

            if v113.passEquip then
                v113.passEquip.Visible = false
            end

            if v113.newArt then
                clearPassArt(v113.newArt)
                v113.newArt.Visible = false
            end

            if v113.passPill then
                v113.passPill.Frame.Visible = false
            end
        end
    end

    local function phasePassIn(token: number)
        --[[
          name: phasePassIn
          line: 2390
          upvalues:
            v114 (ref,  index: 1)
            v113 (copy, index: 2)
            tw (copy, index: 3)
            v146 (copy, index: 4)
            animate (copy, index: 5)
            ui2 (ref,  index: 6)
            titleIn (copy, index: 7)
            a18 (copy, index: 8)
            sleep (copy, index: 9)
            v13 (copy, index: 10)
        ]]
        local look = v114.look
        v114.phase = "passin"
        v113.raysHolder.Position = UDim2.fromOffset(0, -64)
        v113.raysScale.Scale = 0.3
        tw(v113.raysScale, 0.5, {Scale = 1}, Enum.EasingStyle.Back)
        local raysA = v113.raysA
        local raysB = v113.raysB
        raysA.ImageTransparency = 0.45
        raysB.ImageTransparency = 0.55
        tw(v113.raysA, 0.9, {ImageTransparency = look.rays}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.2)
        tw(v113.raysB, 0.9, {ImageTransparency = math.min(0.92, look.rays + 0.12)}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.2)
        v146.raysSpin = 34
        animate("raysSpin", {{8, 1.2, "outQuad"}})
        v113.halo.ImageTransparency = 0.3
        v113.halo.Size = UDim2.fromOffset(380, 380)
        tw(v113.halo, 0.6, {ImageTransparency = 0.55, Size = UDim2.fromOffset(760, 760)}, Enum.EasingStyle.Quart)
        v113.flash.BackgroundColor3 = look.primary
        v113.flash.BackgroundTransparency = 0.72
        tw(v113.flash, 0.4, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)

        if ui2 then
            local ui = ui2
            ui.Saturation = 0.3
            tw(ui, 0.6, {Saturation = 0.16}, Enum.EasingStyle.Quad)
        end

        titleIn(look.title, v114.subtitle)
        a18.Sounds.Play("Whoosh", {volume = 0.35, pitch = 1.1})
        v113.frontPool:Burst(16, {mode = "point", jitter = 160, speedMin = 60, speedMax = 260, kind = "sparkle", size = 28, grav = -60, drag = 0.8, lifeMin = 0.7, lifeMax = 1.3, whiteChance = 0, at = Vector2.new(0, -64), colors = {look.light, look.primary}})

        return (sleep(token, v13.passIn, true))
    end

    local function phasePassTickets(token: number, a838: number, a839: number)
        --[[
          name: phasePassTickets
          line: 2415
          upvalues:
            v114 (ref,  index: 1)
            v113 (copy, index: 2)
            vector2 (copy, index: 3)
            v20 (copy, index: 4)
            a18 (copy, index: 5)
            tw (copy, index: 6)
            v13 (copy, index: 7)
            sleep (copy, index: 8)
            finishGroup (copy, index: 9)
            v147 (copy, index: 10)
            v146 (copy, index: 11)
            colors (copy, index: 12)
            v347 (ref,  index: 13)
            v348 (ref,  index: 14)
            v349 (ref,  index: 15)
            v808 (ref,  index: 16)
            ticketOut (copy, index: 17)
        ]]
        local transparency, v841
        local transparency2, v843
        v114.phase = "ticket"
        v114.hurry = false
        v114.tapped = false
        v114.group = {}
        local tkGroup = v113.tkGroup
        v113.tkRoot.Visible = true
        tkGroup.Position = UDim2.fromOffset(vector2.X, vector2.Y)
        tkGroup.Rotation = 200
        tkGroup.GroupTransparency = 0
        tkGroup.GroupColor3 = Color3.new(1, 1, 1)
        v113.tkScale.Scale = 0.2
        v113.tkFlip.Size = UDim2.fromScale(0.82, 0.82)
        v113.tkGlow.Position = UDim2.fromOffset(0, -64)
        v113.tkGlow.Size = UDim2.fromOffset(420, 420)
        v113.tkGlow.ImageColor3 = v20
        v113.tkGlow.ImageTransparency = 1
        v113.tkChance.Text = ""
        local tkChance = v113.tkChance
        tkChance.TextTransparency = 1

        if const v846 = if tkChance:IsA("TextLabel") then tkChance:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v846:GetAttribute("Authored"))) ~= "number" then
                v846:SetAttribute("Authored", v846.Transparency)
            end

            transparency = 1
            v841 = v846
        else
            transparency = 1
            v841 = nil
        end

        if v841 then
            v841.Transparency = transparency
        end

        v113.tkWin.Visible = false
        local tkWin = v113.tkWin
        tkWin.TextTransparency = 1

        if const v848 = if tkWin:IsA("TextLabel") then tkWin:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v848:GetAttribute("Authored"))) ~= "number" then
                v848:SetAttribute("Authored", v848.Transparency)
            end

            transparency2 = 1
            v843 = v848
        else
            transparency2 = 1
            v843 = nil
        end

        if v843 then
            v843.Transparency = transparency2
        end

        a18.Sounds.Play("Card_Whoosh", {pitch = 1.08})
        tw(tkGroup, v13.ticketFly, {Position = UDim2.fromOffset(0, -64)}, Enum.EasingStyle.Quint)
        tw(tkGroup, v13.ticketFly, {Rotation = 0}, Enum.EasingStyle.Quart)
        tw(v113.tkScale, v13.ticketFly, {Scale = 1}, Enum.EasingStyle.Back)
        tw(v113.tkGlow, v13.ticketFly, {ImageTransparency = 0.62}, Enum.EasingStyle.Quad)

        if not sleep(token, v13.ticketFly, true) then
            return false
        end

        if v114.hurry then
            finishGroup()

            for v849, v850 in v147 do
                if const v851 = v850[#v850] then
                    v146[v849] = v851.to
                end
            end

            table.clear(v147)
        end

        v114.hurry = false
        v114.tapped = false
        v114.group = {}
        a18.Sounds.Play("Coin")
        a18.Sounds.Play("Card_Reveal", {pitch = 1.12})
        v113.tkScale.Scale = 1.32
        tw(v113.tkScale, 0.3, {Scale = 1}, Enum.EasingStyle.Back)
        v113.tkGlow.ImageColor3 = colors.Gold
        v113.tkGlow.ImageTransparency = 0.12
        v113.tkGlow.Size = UDim2.fromOffset(240, 240)
        tw(v113.tkGlow, 0.45, {ImageTransparency = 0.5, Size = UDim2.fromOffset(480, 480)}, Enum.EasingStyle.Quart)
        v113.frontPool:Burst(18, {mode = "point", jitter = 50, speedMin = 250, speedMax = 650, sparkChance = 0.5, sparkLen = 100, size = 22, grav = 500, drag = 1.8, lifeMin = 0.4, lifeMax = 0.8, whiteChance = 0, at = Vector2.new(0, -64), colors = {colors.Gold, colors.Gold:Lerp(Color3.new(1, 1, 1), 0.4)}})
        v347 = 6
        v348 = 0
        v349 = 0.18
        local stringFormat = string.format
        local v853 = a838 ~= 1 and "TICKETS" or "TICKET"
        local formattedText = stringFormat("+%d %s", a838, v853)
        v113.tkWin.Text = if a18.Loc and a18.Loc.T then a18.Loc.T(formattedText) else formattedText
        v113.tkWin.Position = UDim2.fromOffset(0, 52)
        v113.tkWin.Visible = true
        v113.tkWinScale.Scale = 1.8
        tw(v113.tkWinScale, 0.24, {Scale = 1}, Enum.EasingStyle.Back)
        tw(v113.tkWin, 0.1, {TextTransparency = 0}, Enum.EasingStyle.Quad)

        if v113.passPill then
            v808 = a839
            v113.passPill.Set("tickets", a839)
            v113.passPill.Bump("tickets")
        end

        sleep(token, v13.passTickets, true)
        local v855 = v114 ~= nil and v114.token == token

        if not v855 or v114.skip then
            return false
        end

        v114.group = nil
        ticketOut(0.18)

        return (sleep(token, 0.24, false))
    end

    local function phaseCosmetic(token: number, a858)
        --[[
          name: phaseCosmetic
          line: 2486
          upvalues:
            v114 (ref,  index: 1)
            passColor (copy, index: 2)
            v113 (copy, index: 3)
            tw (copy, index: 4)
            v13 (copy, index: 5)
            ui (copy, index: 6)
            pace (ref,  index: 7)
            sleep (copy, index: 8)
            v146 (copy, index: 9)
            animate (copy, index: 10)
            ui2 (ref,  index: 11)
            v682 (ref,  index: 12)
            shared (copy, index: 13)
            weaponIcon (copy, index: 14)
            passArt (copy, index: 15)
            colors (copy, index: 16)
            passNameShown (copy, index: 17)
            passSub (copy, index: 18)
            v809 (ref,  index: 19)
            a18 (copy, index: 20)
            v347 (ref,  index: 21)
            v348 (ref,  index: 22)
            v349 (ref,  index: 23)
            clearPassArt (copy, index: 24)
        ]]
        local v859
        local transparency, v861
        local transparency2, v863
        v114.phase = "cosmetic"
        v114.hurry = false
        v114.tapped = false
        local startValue = passColor(a858)
        local interpolatedValue = startValue:Lerp(Color3.new(1, 1, 1), 0.4)

        if v113.card.Visible then
            tw(v113.card, v13.cardOut, {Rotation = -14, Position = UDim2.fromOffset(-520, -104)}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            tw(v113.cardScale, v13.cardOut, {Scale = 0.6839999999999999}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

            if v113.barBox.Visible then
                ui.FadeOut(v113.barBox, TweenInfo.new(v13.cardOut * 0.8 * pace))
            end

            if not sleep(token, v13.cardOut, false) then
                return false
            end

            v113.card.Visible = false
            ui.Unfade(v113.barBox)
            v113.barBox.Visible = false
        end

        v113.newRoot.Visible = true
        v113.newRoot.Position = UDim2.fromOffset(0, 0)
        v113.newDim.BackgroundTransparency = 1
        tw(v113.newDim, 0.2, {BackgroundTransparency = 0.2}, Enum.EasingStyle.Quad)
        v113.newRaysA.ImageColor3 = interpolatedValue
        v113.newRaysB.ImageColor3 = startValue
        local newRaysA = v113.newRaysA
        local newRaysB = v113.newRaysB
        newRaysA.ImageTransparency = 0.3
        newRaysB.ImageTransparency = 0.4
        v113.newRaysA.Size = UDim2.fromOffset(300, 300)
        v113.newRaysB.Size = UDim2.fromOffset(300, 300)
        tw(v113.newRaysA, 0.5, {ImageTransparency = 0.55, Size = UDim2.fromOffset(1300, 1300)}, Enum.EasingStyle.Back)
        tw(v113.newRaysB, 0.6, {ImageTransparency = 0.66, Size = UDim2.fromOffset(1500, 1500)}, Enum.EasingStyle.Back)
        v146.raysSpin = 50
        animate("raysSpin", {{10, 1.2, "outQuad"}})
        v113.newGlow.ImageColor3 = startValue
        v113.newGlow.ImageTransparency = 0.4
        v113.newGlow.Size = UDim2.fromOffset(300, 300)
        tw(v113.newGlow, 0.6, {ImageTransparency = 0.58, Size = UDim2.fromOffset(780, 780)}, Enum.EasingStyle.Quart)
        v113.newRing.ImageColor3 = startValue
        v113.newRing.Size = UDim2.fromOffset(200, 200)
        v113.newRing.ImageTransparency = 0.3
        tw(v113.newRing, 0.6, {ImageTransparency = 1, Size = UDim2.fromOffset(1500, 1500)}, Enum.EasingStyle.Quart)
        v113.flash.BackgroundColor3 = startValue
        v113.flash.BackgroundTransparency = 0.74
        tw(v113.flash, 0.45, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)

        if ui2 then
            local ui3 = ui2
            ui3.Saturation = 0.4
            tw(ui3, 0.6, {Saturation = 0.16}, Enum.EasingStyle.Quad)
        end

        if a858.kind ~= "skin" then
            v859 = nil
        else
            local id = a858.id

            if v682 == nil then
                local success, Skins = pcall(
                    function()
                        --[[
                          line: 2117
                          upvalues:
                            shared (copy, index: 1)
                        ]]
                        return require((shared:WaitForChild("Skins")))
                    end
                )

                if not success or type(Skins) ~= "table" then
                    v682 = false
                else
                    v682 = Skins
                end
            end

            local v872 = v682 or nil

            if v872 and type(id) == "string" then
                v859 = v872.Get(id)
            else
                v859 = nil
            end
        end

        if v859 then
            v113.newArt.Visible = false
            weaponIcon.Set(v113.newItem, v859.weapon, {spin = true, outline = true, glow = false, outlineScale = 1.04, outlineTransparency = 0.4, skin = v859.id, outlineColor = interpolatedValue})
            v113.newItemScale.Scale = 0.2
            tw(v113.newItemScale, 0.45, {Scale = 1}, Enum.EasingStyle.Back)
        else
            weaponIcon.Set(v113.newItem, nil)
            v113.newArt.Visible = true
            passArt(v113.newArt, a858, 24)
            v113.newArtScale.Scale = 0.2
            tw(v113.newArtScale, 0.45, {Scale = 1}, Enum.EasingStyle.Back)
        end

        local text = a858.duplicate and "DUPLICATE"
            or a858.kind ~= "skin"
                and (a858.kind ~= "banner"
                    and (a858.kind ~= "title" and (a858.kind ~= "xpBoost" and "NEW" or "2X SEASON XP")
                        or "NEW TITLE")
                    or "NEW BANNER")
            or "NEW SKIN"

        for _, v875 in {v113.newHead, v113.newShadow, v113.newAura} do
            v875.Text = text
            v875.TextTransparency = 1
            v875.Position = UDim2.fromOffset(0, -300)
        end

        v113.newShadow.Position = UDim2.fromOffset(0, -293)
        v113.newHeadGrad.Color = ColorSequence.new(colors.Text, interpolatedValue)
        v113.newAura.TextColor3 = interpolatedValue
        v113.newHeadScale.Scale = 2
        v113.newShadowScale.Scale = 2
        tw(v113.newHeadScale, 0.24, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0.06)
        tw(v113.newShadowScale, 0.24, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0.06)
        tw(v113.newHead, 0.1, {TextTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.06)
        tw(v113.newShadow, 0.2, {TextTransparency = 0.5}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.06)
        v113.newName.AutoLocalize = false
        v113.newName.Text = passNameShown(a858)
        v113.newName.Position = UDim2.fromOffset(0, 230)
        local newName = v113.newName
        newName.TextTransparency = 1

        if const v877 = if newName:IsA("TextLabel") then newName:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v877:GetAttribute("Authored"))) ~= "number" then
                v877:SetAttribute("Authored", v877.Transparency)
            end

            transparency = 1
            v861 = v877
        else
            transparency = 1
            v861 = nil
        end

        if v861 then
            v861.Transparency = transparency
        end

        tw(v113.newName, 0.3, {TextTransparency = 0, Position = UDim2.fromOffset(0, 210)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0.2)
        v113.newSub.Text = passSub(a858)
        v113.newSub.Position = UDim2.fromOffset(0, 272)
        local newSub = v113.newSub
        newSub.TextTransparency = 1

        if const v879 = if newSub:IsA("TextLabel") then newSub:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v879:GetAttribute("Authored"))) ~= "number" then
                v879:SetAttribute("Authored", v879.Transparency)
            end

            transparency2 = 1
            v863 = v879
        else
            transparency2 = 1
            v863 = nil
        end

        if v863 then
            v863.Transparency = transparency2
        end

        tw(v113.newSub, 0.3, {TextTransparency = 0, Position = UDim2.fromOffset(0, 256)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0.3)
        local visible = not a858.duplicate
            and (not (a858.kind ~= "skin" or v859 == nil) or a858.kind == "banner" or a858.kind == "title")
        v809 = if visible then a858 else nil
        v113.passEquip.Visible = visible

        if visible then
            v113.passEquipText.Text = "EQUIP"
            v113.passEquip.Active = true
            v113.passEquip.AutoButtonColor = false
            v113.passEquip.BackgroundColor3 = colors.Accent
            v113.passEquipScale.Scale = 0
            tw(v113.passEquipScale, 0.3, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0.4)
        end

        if a858.duplicate then
            a18.Sounds.Play("Card_Reveal", {pitch = 0.95})
            a18.Sounds.Play("Coin")
        else
            local play = a18.Sounds.Play
            local v882 = a858.kind ~= "xpBoost" and "NewItem_Fanfare" or "Upgrade_Ready"
            play(v882)
        end

        for _, instance in {v113.title, v113.titleShadow, v113.subtitle} do
            tw(instance, 0.15, {TextTransparency = 1}, Enum.EasingStyle.Quad)
        end

        if not sleep(token, 0.26, false) then
            return false
        end

        v347 = a858.duplicate and 6 or 14
        v348 = 0
        v349 = 0.3
        v113.newHeadScale.Scale = 1.08
        tw(v113.newHeadScale, 0.22, {Scale = 1}, Enum.EasingStyle.Back)
        v113.newAura.TextTransparency = 0.3
        v113.newAuraScale.Scale = 1.02
        tw(v113.newAuraScale, 0.55, {Scale = 1.35}, Enum.EasingStyle.Quart)
        tw(v113.newAura, 0.55, {TextTransparency = 1}, Enum.EasingStyle.Quad)

        if not a858.duplicate then
            v113.frontPool:Burst(32, {mode = "box", speed = 1200, sparkChance = 0.6, whiteChance = 0.3, box = Vector2.new(520, 90), at = Vector2.new(0, -300), colors = {startValue, interpolatedValue}, white = interpolatedValue})
            v113.frontPool:Burst(28, {mode = "point", jitter = 90, speedMin = 450, speedMax = 1200, sparkChance = 0.55, sparkLen = 140, size = 24, grav = 500, drag = 1.6, lifeMin = 0.6, lifeMax = 1.1, whiteChance = 0, at = Vector2.new(0, -40), colors = {startValue, interpolatedValue, colors.Gold}})
        end

        v114.tapped = false
        sleep(token, v13.passItem, true)
        local v885 = v114 ~= nil and v114.token == token

        if not v885 or v114.skip then
            return false
        end

        v809 = nil
        tw(v113.newItemScale, 0.22, {Scale = 0}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        tw(v113.newArtScale, 0.22, {Scale = 0}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        tw(v113.passEquipScale, 0.18, {Scale = 0}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

        for _, instance in {v113.newHead, v113.newShadow, v113.newName, v113.newSub} do
            tw(instance, 0.2, {TextTransparency = 1}, Enum.EasingStyle.Quad)
        end

        tw(v113.newRaysA, 0.28, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
        tw(v113.newRaysB, 0.28, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
        tw(v113.newGlow, 0.28, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
        tw(v113.newDim, 0.28, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad)
        local title = v113.title
        local titleShadow = v113.titleShadow
        local subtitle = v113.subtitle
        title.Visible = true
        titleShadow.Visible = true
        subtitle.Visible = true
        tw(v113.title, 0.25, {TextTransparency = 0}, Enum.EasingStyle.Quad)
        tw(v113.titleShadow, 0.25, {TextTransparency = 0.55}, Enum.EasingStyle.Quad)
        tw(v113.subtitle, 0.25, {TextTransparency = 0}, Enum.EasingStyle.Quad)
        sleep(token, 0.22, false)
        v113.newRoot.Visible = false
        v113.passEquip.Visible = false
        v113.newArt.Visible = false
        clearPassArt(v113.newArt)
        weaponIcon.Set(v113.newItem, nil)
        v146.raysSpin = 8
        local v891 = v114 ~= nil and v114.token == token

        return v891 and not v114.skip
    end

    local function tileFor(tileKey: number)
        --[[
          name: tileFor
          line: 2637
          upvalues:
            v113 (copy, index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            fonts (copy, index: 4)
            theme (copy, index: 5)
        ]]
        if const tile = v113.tiles[tileKey] then
            return tile
        end

        local ui2 = ui.new("Frame", {Name = "Tile" .. tileKey, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(168, 236), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 12, (ui.Corner(14)), Parent = v113.sumRow})
        local grad = ui.new("UIGradient", {Rotation = 90, Parent = ui2})
        local stroke = ui.Stroke(colors.Accent, 2.5, 0.1)
        stroke.Parent = ui2
        local scale = ui.new("UIScale", {Parent = ui2})
        local parent = ui.new("Frame", {Position = UDim2.fromOffset(8, 8), Size = UDim2.new(1, -16, 0, 132), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.45, ZIndex = 13, (ui.Corner(10)), Parent = ui2})
        local icon = ui.new("Frame", {ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(126, 126), Parent = parent})
        local ui3 = ui.new("TextLabel", {Text = "", TextSize = 17, ZIndex = 14, Position = UDim2.fromOffset(8, 146), Size = UDim2.new(1, -16, 0, 22), FontFace = fonts.Heavy, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
        ui.TextStroke(colors.Void, 1.5, 0.45).Parent = ui3
        local ui4 = ui.new("TextLabel", {Text = "", TextSize = 28, ZIndex = 14, Position = UDim2.fromOffset(8, 168), Size = UDim2.new(1, -16, 0, 30), FontFace = fonts.Display, Parent = ui2})
        ui.TextStroke(colors.Void, 1.5, 0.4).Parent = ui4
        local ui5 = ui.new("Frame", {Position = UDim2.fromOffset(12, 206), Size = UDim2.new(1, -24, 0, 12), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, ClipsDescendants = true, ZIndex = 14, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local barFill = ui.new("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors.Accent, ZIndex = 15, (ui.Corner(theme.Radius.Pill)), Parent = ui5})
        local ui6 = ui.new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(120, 28), BackgroundColor3 = colors.Gold, ZIndex = 16, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
        local v906 = {frame = ui2, grad = grad, stroke = stroke, scale = scale, icon = icon, name = ui3, count = ui4, bar = ui5, barFill = barFill, tag = ui6, tagText = ui.new("TextLabel", {Text = "NEW", TextSize = 16, ZIndex = 17, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.TextDark, Parent = ui6})}
        v113.tiles[tileKey] = v906

        return v906
    end

    local function phaseSummary(token: number)
        --[[
          name: phaseSummary
          line: 2661
          upvalues:
            v114 (ref,  index: 1)
            v353 (copy, index: 2)
            v113 (copy, index: 3)
            ticketOut (copy, index: 4)
            weaponIcon (copy, index: 5)
            tw (copy, index: 6)
            titleIn (copy, index: 7)
            v146 (copy, index: 8)
            passTiles (copy, index: 9)
            clearPassArt (copy, index: 10)
            tileFor (copy, index: 11)
            paintPassTile (copy, index: 12)
            catColor (copy, index: 13)
            colors (copy, index: 14)
            weaponInfo (copy, index: 15)
            theme (copy, index: 16)
            passColor (copy, index: 17)
            v20 (copy, index: 18)
            ticketWord (copy, index: 19)
            a18 (copy, index: 20)
            v13 (copy, index: 21)
            sleep (copy, index: 22)
        ]]
        local v909
        local parts
        local transparency, v912
        local reveal = v114.reveal
        local look = v114.look
        v114.phase = "summary"
        v114.skip = false
        v114.hurry = false
        v114.tapped = false
        v353.on = false

        if v114.stopSparkles then
            v114.stopSparkles()
            v114.stopSparkles = nil
        end

        v113.card.Visible = false
        v113.barBox.Visible = false
        v113.newRoot.Visible = false
        ticketOut(0.18)
        weaponIcon.Set(v113.newItem, nil)
        weaponIcon.Set(v113.icon, nil)
        v113.prompt.Visible = false
        v113.counter.Visible = false
        v113.skip.Visible = false
        v113.leak.ImageTransparency = 1
        v113.leakFlare.ImageTransparency = 1
        v113.beam.ImageTransparency = 1

        if not v114.summaryOnly and not look.noChest then
            tw(v113.chestHolder, 0.3, {Position = UDim2.fromOffset(0, 350)}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            tw(v113.vpf, 0.25, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
            tw(v113.chestGlow, 0.25, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
            tw(v113.shadow, 0.25, {ImageTransparency = 1}, Enum.EasingStyle.Quad)
        end

        if 0.5 < v113.title.TextTransparency then
            titleIn(look.title, v114.subtitle)
        end

        tw(v113.dim, 0.3, {BackgroundTransparency = 0.12}, Enum.EasingStyle.Quad)
        v113.raysHolder.Position = UDim2.fromOffset(0, -40)
        v113.raysScale.Scale = 1
        tw(v113.raysA, 0.4, {ImageTransparency = math.min(0.9, look.rays + 0.1)}, Enum.EasingStyle.Quad)
        tw(v113.raysB, 0.4, {ImageTransparency = math.min(0.94, look.rays + 0.2)}, Enum.EasingStyle.Quad)
        tw(v113.halo, 0.4, {ImageTransparency = 0.62, Size = UDim2.fromOffset(900, 700)}, Enum.EasingStyle.Quad)
        v146.raysSpin = 6

        if reveal.pass then
            v909 = passTiles(reveal)
        else
            v909 = {}
        end

        local v915 = #reveal.stacks + #v909
        local scale = math.min(1.14, 1040 / math.max(1, (v915 * 186) - 18))

        for v917 = 1, math.max(v915, #v113.tiles) do
            local stack = reveal.stacks[v917]

            if const tile = v113.tiles[v917] then
                clearPassArt(tile.icon)
                tile.bar.Visible = true
            end

            if const v920 = if not stack then v909[v917 - #reveal.stacks] else nil then
                local v921 = tileFor(v917)
                v921.frame.Visible = true
                paintPassTile(v921, v920)
                local v922 = (v917 - 1 - ((v915 - 1) / 2)) * 186 * scale
                v921.frame.Position = UDim2.fromOffset(v922, 60)
                v921.scale.Scale = 0
                tw(v921.frame, 0.4, {Position = UDim2.fromOffset(v922, 0)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, ((v917 - 1) * 0.07) + 0.05)
                tw(v921.scale, 0.4, {Scale = scale}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, ((v917 - 1) * 0.07) + 0.05)
            elseif stack then
                local levelBefore, v924, v925
                local v926 = tileFor(v917)
                local v927 = catColor(stack.item)
                v926.frame.Visible = true
                v926.grad.Color = ColorSequence.new(v927:Lerp(colors.Void, 0.2), v927:Lerp(colors.Void, 0.7))
                v926.stroke.Color = v927:Lerp(Color3.new(1, 1, 1), 0.4)
                v926.name.AutoLocalize = true
                v926.name.Text = string.upper(weaponInfo.Name(stack.item))
                v926.count.Text = "x" .. stack.shards
                local levelBefore2 = stack.levelBefore
                local total = stack.total
                local need = stack.need

                if stack.unlocked then
                    levelBefore = 1
                    v924 = stack.surplus
                    v925 = stack.needAfter
                else
                    v925, v924, levelBefore = need, total, levelBefore2
                end

                local barFill = v926.barFill
                local udim2FromScale = UDim2.fromScale
                local v933 = not v925 and 1 or math.clamp(v924 / v925, 0, 1)
                barFill.Size = udim2FromScale(v933, 1)
                local barFill2 = v926.barFill

                if stack.ready then
                    v927 = colors.Success
                end

                barFill2.BackgroundColor3 = v927

                if stack.unlocked then
                    v926.tag.Visible = true
                    v926.tag.BackgroundColor3 = colors.Gold
                    v926.tagText.Text = "NEW ITEM"
                    v926.tagText.TextColor3 = colors.TextDark
                elseif stack.ready then
                    v926.tag.Visible = true
                    v926.tag.BackgroundColor3 = colors.Success
                    v926.tagText.Text = "UPGRADE"
                    v926.tagText.TextColor3 = colors.Text
                elseif not (levelBefore <= 0) then
                    v926.tag.Visible = true
                    v926.tag.BackgroundColor3 = colors.Raised
                    v926.tagText.Text = "LV " .. levelBefore
                    v926.tagText.TextColor3 = colors.Text
                else
                    v926.tag.Visible = true
                    v926.tag.BackgroundColor3 = colors.Raised
                    v926.tagText.Text = string.format("%d / %d", v924, v925 or 0)
                    v926.tagText.TextColor3 = colors.TextDim
                end

                weaponIcon.Set(v926.icon, stack.item, {outline = false, glow = false})
                local v935 = (v917 - 1 - ((v915 - 1) / 2)) * 186 * scale
                v926.frame.Position = UDim2.fromOffset(v935, 60)
                v926.scale.Scale = 0
                tw(v926.frame, 0.4, {Position = UDim2.fromOffset(v935, 0)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, ((v917 - 1) * 0.07) + 0.05)
                tw(v926.scale, 0.4, {Scale = scale}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, ((v917 - 1) * 0.07) + 0.05)
            elseif const tile2 = v113.tiles[v917] then
                tile2.frame.Visible = false
                weaponIcon.Set(tile2.icon, nil)
            end
        end

        local total = 0
        local count = 0
        local count2 = 0

        for _, stack in reveal.stacks do
            total += stack.shards

            if stack.unlocked then
                count += 1
            end

            if stack.ready then
                count2 += 1
            end
        end

        local v942 = {string.format("<font color=\"#%s\">+%d</font> SHARDS", look.light:ToHex(), total)}

        if 0 < count then
            local stringFormat = string.format
            local v944 = colors.Gold:ToHex()
            local v945 = not (1 < count) and "" or "S"
            table.insert(v942, stringFormat("<font color=\"#%s\">%d NEW ITEM%s</font>", v944, count, v945))
        end

        if 0 < count2 then
            local stringFormat = string.format
            local v947 = theme.Lighten(colors.Success, 0.2):ToHex()
            local v948 = not (1 < count2) and "" or "S"
            table.insert(v942, stringFormat("<font color=\"#%s\">%d UPGRADE%s READY</font>", v947, count2, v948))
        end

        local v949 = if reveal.ticket and reveal.ticket.won then reveal.ticket.count else 0

        if reveal.pass then
            v949 += math.max(0, (math.floor((tonumber(reveal.pass.tickets) or 0))))

            if #reveal.stacks ~= 0 then
                parts = v942
            else
                parts = not (0 < (reveal.overflow or 0)) and {} or {"EVERYTHING MAXED"}
            end

            local v950 = reveal.pass.items or {}

            for _, v952 in v950 do
                if not v952.duplicate then
                    local stringFormat = string.format
                    local v954 = passColor(v952):Lerp(Color3.new(1, 1, 1), 0.25):ToHex()
                    table.insert(parts, stringFormat("<font color=\"#%s\">%s</font>", v954, v952.duplicate
                        and "DUPLICATE"
                        or v952.kind ~= "skin"
                            and (v952.kind ~= "banner"
                                and (v952.kind ~= "title" and (v952.kind ~= "xpBoost" and "NEW" or "2X SEASON XP")
                                    or "NEW TITLE")
                                or "NEW BANNER")
                        or "NEW SKIN"))
                end
            end
        elseif v915 ~= 0 then
            parts = v942
        else
            local v955 = {}
            v955[1] = if v949 == 0 and reveal.xp and 0 < reveal.xp then string.format("EVERYTHING MAXED  ·  +%d XP", reveal.xp) else "EVERYTHING MAXED"
            parts = v955
        end

        if 0 < v949 then
            table.insert(parts, string.format("<font color=\"#%s\">%s</font>", v20:ToHex(), ticketWord(v949)))
        end

        for v956, v957 in parts do
            parts[v956] = a18.Loc.T(v957)
        end

        v113.sumTotals.Text = table.concat(parts, "   ·   ")
        local sumTotals = v113.sumTotals
        sumTotals.TextTransparency = 1

        if const v959 = if sumTotals:IsA("TextLabel") then sumTotals:FindFirstChildWhichIsA("UIStroke") else nil then
            if type((v959:GetAttribute("Authored"))) ~= "number" then
                v959:SetAttribute("Authored", v959.Transparency)
            end

            transparency = 1
            v912 = v959
        else
            transparency = 1
            v912 = nil
        end

        if v912 then
            v912.Transparency = transparency
        end

        tw(v113.sumTotals, 0.3, {TextTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, (v915 * 0.07) + 0.25)
        v113.sumRoot.Visible = true
        v113.cont.Visible = true
        v113.contScale.Scale = 0
        tw(v113.contScale, 0.35, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out, (v915 * 0.07) + 0.35)
        a18.Sounds.Play("Reward")
        local frontPool = v113.frontPool
        local v961 = look.legendary and 34 or 20
        frontPool:Burst(v961, {mode = "point", jitter = 380, speedMin = 40, speedMax = 180, kind = "sparkle", size = 28, grav = -40, drag = 0.6, lifeMin = 0.9, lifeMax = 1.7, whiteChance = 0, at = Vector2.new(0, -40), colors = {look.light, look.primary}})
        local v962 = v114.opts.autoContinue or v13.summaryAuto[v114.source] or 6
        v113.contFillGrad.Offset = Vector2.new(-0.5, 0)
        tw(v113.contFillGrad, v962, {Offset = Vector2.new(0.5, 0)}, Enum.EasingStyle.Linear)

        if not sleep(token, 0.45, false) then
            return
        end

        sleep(token, v962 - 0.45, true)
    end

    local function hideAll()
        --[[
          name: hideAll
          line: 2837
          upvalues:
            v113 (copy, index: 1)
            weaponIcon (copy, index: 2)
            clearPassArt (copy, index: 3)
            v809 (ref,  index: 4)
            v173 (copy, index: 5)
            v174 (ref,  index: 6)
        ]]
        v113.root.Visible = false
        v113.card.Visible = false
        v113.barBox.Visible = false
        v113.newRoot.Visible = false
        v113.sumRoot.Visible = false
        v113.prompt.Visible = false
        v113.counter.Visible = false
        v113.skip.Visible = false
        v113.chestHolder.Visible = false
        v113.tkRoot.Visible = false
        weaponIcon.Set(v113.icon, nil)
        weaponIcon.Set(v113.newItem, nil)

        for _, tile in v113.tiles do
            weaponIcon.Set(tile.icon, nil)
            clearPassArt(tile.icon)
            tile.frame.Visible = false
        end

        v809 = nil

        if v113.passEquip then
            v113.passEquip.Visible = false
        end

        if v113.newArt then
            clearPassArt(v113.newArt)
            v113.newArt.Visible = false
        end

        if v113.passPill then
            v113.passPill.Frame.Visible = false
        end

        v113.backPool:Clear()
        v113.frontPool:Clear()

        for _, v967 in v173 do
            v967.part:Destroy()
        end

        table.clear(v173)
        v174 = nil
    end

    local v968 = {}

    do
        local function cancelOut()
            --[[
              name: cancelOut
              line: 2863
              upvalues:
                v968 (copy, index: 1)
            ]]
            for _, v971 in v968 do
                v971:Cancel()
            end

            table.clear(v968)
        end
    end

    local function fadeOut(a973: number)
        --[[
          name: fadeOut
          line: 2869
          upvalues:
            v968 (copy, index: 1)
            tweenService (copy, index: 2)
            v113 (copy, index: 3)
        ]]
        for _, v975 in v968 do
            v975:Cancel()
        end

        table.clear(v968)
        local tweenInfo = TweenInfo.new(a973, Enum.EasingStyle.Quad)

        local function add(instance: Instance, propertyTable)
            --[[
              name: add
              line: 2872
              upvalues:
                tweenService (copy, index: 1)
                tweenInfo (copy, index: 2)
                v968 (copy, index: 3)
            ]]
            local tween = tweenService:Create(instance, tweenInfo, propertyTable)
            tween:Play()
            table.insert(v968, tween)
        end

        local tween = tweenService:Create(v113.dim, tweenInfo, {BackgroundTransparency = 1})
        tween:Play()
        table.insert(v968, tween)
        local tween2 = tweenService:Create(v113.vignette, tweenInfo, {ImageTransparency = 1})
        tween2:Play()
        table.insert(v968, tween2)
        local tween3 = tweenService:Create(v113.tint, tweenInfo, {ImageTransparency = 1})
        tween3:Play()
        table.insert(v968, tween3)
        local tween4 = tweenService:Create(v113.flash, tweenInfo, {BackgroundTransparency = 1})
        tween4:Play()
        table.insert(v968, tween4)

        for _, instance in {v113.raysA, v113.raysB, v113.halo, v113.vpf, v113.chestGlow, v113.shadow} do
            local tween5 = tweenService:Create(instance, tweenInfo, {ImageTransparency = 1})
            tween5:Play()
            table.insert(v968, tween5)
        end

        for _, instance in {v113.title, v113.titleShadow, v113.subtitle, v113.sumTotals} do
            local uiStroke
            local uiStroke2
            local tween6 = tweenService:Create(instance, tweenInfo, {TextTransparency = 1})
            tween6:Play()
            table.insert(v968, tween6)

            if instance:IsA("TextLabel") then
                uiStroke = instance:FindFirstChildWhichIsA("UIStroke")
            else
                uiStroke = nil
            end

            if uiStroke then
                if type((uiStroke:GetAttribute("Authored"))) ~= "number" then
                    uiStroke:SetAttribute("Authored", uiStroke.Transparency)
                end

                uiStroke2 = uiStroke
            else
                uiStroke2 = nil
            end

            if uiStroke2 then
                local tween7 = tweenService:Create(uiStroke2, tweenInfo, {Transparency = 1})
                tween7:Play()
                table.insert(v968, tween7)
            end
        end

        local tween8 = tweenService:Create(v113.contScale, tweenInfo, {Scale = 0})
        tween8:Play()
        table.insert(v968, tween8)
        local tween9 = tweenService:Create(v113.cardScale, tweenInfo, {Scale = 0})
        tween9:Play()
        table.insert(v968, tween9)
        local tween10 = tweenService:Create(v113.tkGroup, tweenInfo, {GroupTransparency = 1})
        tween10:Play()
        table.insert(v968, tween10)
        local tween11 = tweenService:Create(v113.tkGlow, tweenInfo, {ImageTransparency = 1})
        tween11:Play()
        table.insert(v968, tween11)

        for _, instance in {v113.tkChance, v113.tkWin} do
            local uiStroke
            local uiStroke3
            local tween12 = tweenService:Create(instance, tweenInfo, {TextTransparency = 1})
            tween12:Play()
            table.insert(v968, tween12)

            if instance:IsA("TextLabel") then
                uiStroke = instance:FindFirstChildWhichIsA("UIStroke")
            else
                uiStroke = nil
            end

            if uiStroke then
                if type((uiStroke:GetAttribute("Authored"))) ~= "number" then
                    uiStroke:SetAttribute("Authored", uiStroke.Transparency)
                end

                uiStroke3 = uiStroke
            else
                uiStroke3 = nil
            end

            if uiStroke3 then
                local tween13 = tweenService:Create(uiStroke3, tweenInfo, {Transparency = 1})
                tween13:Play()
                table.insert(v968, tween13)
            end
        end

        local tween14 = tweenService:Create(v113.skip, tweenInfo, {BackgroundTransparency = 1})
        tween14:Play()
        table.insert(v968, tween14)

        for _, tile in v113.tiles do
            local tween15 = tweenService:Create(tile.scale, tweenInfo, {Scale = 0})
            tween15:Play()
            table.insert(v968, tween15)
        end
    end

    do
        local function snap(instance: Instance, propertyTable)
            --[[
              name: snap
              line: 2908
              upvalues:
                tweenService (copy, index: 1)
            ]]
            tweenService:Create(instance, TweenInfo.new(0), propertyTable):Play()

            for v1011, v1012 in propertyTable do
                instance[v1011] = v1012
            end
        end
    end

    local v1013 = {TR_RevealSafe = true, TR_TopbarSettings = true, CombatHUD = true, CombatTouch = true, CharacterTouch = true, TouchGui = true, Chat = true, BubbleChat = true}
    local v1014 = {TR_Replay = true, TR_ReplayFrame = true, TR_ReplayHud = true}
    local v1015 = {}
    local v1016 = {}
    local v1017 = false

    local function hideCollector(descendant)
        --[[
          name: hideCollector
          line: 2934
          upvalues:
            v113 (copy, index: 1)
            v1013 (copy, index: 2)
            a18 (copy, index: 3)
            v1014 (copy, index: 4)
            v1015 (copy, index: 5)
            v1016 (copy, index: 6)
        ]]
        repeat
            if descendant == v113.gui or v1013[descendant.Name] then
                return
            elseif const firstAncestorWhichIsA = descendant:FindFirstAncestorWhichIsA("ScreenGui") then
                if firstAncestorWhichIsA.Name == "Chat" then
                    break
                end

                if firstAncestorWhichIsA.Name == "BubbleChat" then
                    break
                end
            end

            if descendant:IsA("ScreenGui") then
                if descendant.Parent == a18.PlayerGui and descendant.Enabled then
                    descendant.Enabled = false

                    if not v1014[descendant.Name] then
                        v1015[descendant] = true
                        return
                    end
                end
            elseif (descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui")) and v1016[descendant] == nil then
                pcall(
                    function()
                        --[[
                          line: 2950
                          upvalues:
                            descendant (copy, index: 1)
                            v1016 (copy, index: 2)
                        ]]
                        descendant.MaxDistance, v1016[descendant] = 0.001, descendant.MaxDistance
                    end
                )
            end

            return
        until true
    end

    local function sweepUi()
        --[[
          name: sweepUi
          line: 2957
          upvalues:
            a18 (copy, index: 1)
            hideCollector (copy, index: 2)
            workspace (copy, index: 3)
        ]]
        for _, descendant in a18.PlayerGui:GetDescendants() do
            if descendant:IsA("LayerCollector") then
                hideCollector(descendant)
            end
        end

        if const trContractDisplay = workspace:FindFirstChild("TR_ContractDisplay") then
            for _, descendant in trContractDisplay:GetDescendants() do
                if descendant:IsA("LayerCollector") then
                    hideCollector(descendant)
                end
            end
        end
    end

    local function setAllUiHidden(allUiHidden: boolean)
        --[[
          name: setAllUiHidden
          line: 2972
          upvalues:
            v1017 (ref,  index: 1)
            sweepUi (copy, index: 2)
            proximityPromptService (copy, index: 3)
            v1015 (copy, index: 4)
            v1016 (copy, index: 5)
            a18 (copy, index: 6)
        ]]
        if v1017 == allUiHidden then
            return
        end

        v1017 = allUiHidden

        if allUiHidden then
            sweepUi()
            proximityPromptService.Enabled = false

            return
        end

        for v1029 in v1015 do
            if v1029.Parent then
                v1029.Enabled = true
            end
        end

        table.clear(v1015)

        for v1030, maxDistance in v1016 do
            if v1030.Parent then
                pcall(
                    function()
                        --[[
                          line: 2989
                          upvalues:
                            v1030 (copy, index: 1)
                            maxDistance (copy, index: 2)
                        ]]
                        v1030.MaxDistance = maxDistance
                    end
                )
            end
        end

        table.clear(v1016)
        proximityPromptService.Enabled = not a18.MenuManager.IsOpen()
    end

    dropReveal._SweepUi = function()
        --[[
          line: 2998
          upvalues:
            v1017 (ref,  index: 1)
            sweepUi (copy, index: 2)
        ]]
        if v1017 then
            sweepUi()
        end
    end

    local v1032 = nil
    local v1033 = false

    local function setPlaying(playing: boolean)
        --[[
          name: setPlaying
          line: 3006
          upvalues:
            v116 (ref,  index: 1)
            a18 (copy, index: 2)
            v1033 (ref,  index: 3)
            dropReveal (copy, index: 4)
            setAllUiHidden (copy, index: 5)
        ]]
        if v116 == playing then
            return
        end

        v116 = playing
        a18.SetHudHidden("Reveal", playing)
        a18.MenuManager.HoldChat("Reveal", playing)

        if playing then
            a18.MenuManager.PushMouse("DropReveal")

            if a18.Canvas.Menus.Visible then
                a18.Canvas.Menus.Visible = false
                v1033 = true
            end
        else
            a18.MenuManager.PopMouse("DropReveal")

            if v1033 then
                a18.Canvas.Menus.Visible = true
                v1033 = false
            end
        end

        dropReveal.Changed:Fire(playing)

        if a18.TopbarSettings and type(a18.TopbarSettings.SetHidden) == "function" then
            pcall(a18.TopbarSettings.SetHidden, "Reveal", playing)
        end

        setAllUiHidden(playing)
        local economy = a18.Economy

        if economy and type(economy.SetRevealShowing) == "function" then
            pcall(economy.SetRevealShowing, playing)
        end
    end

    local function finish(a1038, a1039: boolean?)
        --[[
          name: finish
          line: 3041
          upvalues:
            v114 (ref,  index: 1)
            count (ref,  index: 2)
            v353 (copy, index: 3)
            v147 (copy, index: 4)
            v1032 (ref,  index: 5)
            hideAll (copy, index: 6)
            ui2 (ref,  index: 7)
            ui3 (ref,  index: 8)
            renderSteppedConnection (ref,  index: 9)
            pace (ref,  index: 10)
            fadeOut (copy, index: 11)
            gradeOut (copy, index: 12)
            setPlaying (copy, index: 13)
            dropReveal (copy, index: 14)
        ]]
        if not v114 then
            return
        end

        local v1040 = v114
        v114 = nil
        count += 1
        local v1041 = count
        v353.on = false
        table.clear(v147)

        if v1032 then
            v1032()
            v1032 = nil
        end

        local function tail()
            --[[
              name: tail
              line: 3055
              upvalues:
                v1041 (copy, index: 1)
                count (ref,  index: 2)
                hideAll (copy, index: 3)
                ui2 (ref,  index: 4)
                ui3 (ref,  index: 5)
                renderSteppedConnection (ref,  index: 6)
                pace (ref,  index: 7)
            ]]
            if v1041 ~= count then
                return
            end

            hideAll()

            if ui2 then
                ui2:Destroy()
                ui2 = nil
            end

            if ui3 then
                ui3:Destroy()
                ui3 = nil
            end

            if renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil
            end

            pace = 1
        end

        if a1039 then
            if v1041 == count then
                hideAll()

                if ui2 then
                    ui2:Destroy()
                    ui2 = nil
                end

                if ui3 then
                    ui3:Destroy()
                    ui3 = nil
                end

                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                    renderSteppedConnection = nil
                end

                pace = 1
            end
        else
            fadeOut(0.28)
            gradeOut(0.3)

            task.delay(
                0.3,
                function()
                    --[[
                      line: 3072
                      upvalues:
                        v1041 (copy, index: 1)
                        count (ref,  index: 2)
                        hideAll (copy, index: 3)
                        ui2 (ref,  index: 4)
                        ui3 (ref,  index: 5)
                        renderSteppedConnection (ref,  index: 6)
                        pace (ref,  index: 7)
                    ]]
                    if v1041 == count then
                        if v1041 ~= count then
                            return
                        end

                        hideAll()

                        if ui2 then
                            ui2:Destroy()
                            ui2 = nil
                        end

                        if ui3 then
                            ui3:Destroy()
                            ui3 = nil
                        end

                        if renderSteppedConnection then
                            renderSteppedConnection:Disconnect()
                            renderSteppedConnection = nil
                        end

                        pace = 1
                    end
                end
            )
        end

        setPlaying(false)

        if v1040.opts.onDone then
            task.spawn(v1040.opts.onDone, a1038, v1040.reveal.raw)
        end

        if a1038 ~= "interrupted" and v1040.reveal.id ~= "" and not v1040.summaryOnly then
            dropReveal._Seen(v1040.reveal.id)
        end

        dropReveal._Pump()
    end

    function dropReveal.Skip()
        --[[
          name: Skip
          line: 3088
          upvalues:
            v114 (ref,  index: 1)
            a18 (copy, index: 2)
        ]]
        if v114 and v114.phase ~= "summary" and not v114.skip then
            v114.skip = true
            a18.Sounds.Play("Click")
        end
    end

    local function tap()
        --[[
          name: tap
          line: 3094
          upvalues:
            v114 (ref,  index: 1)
            pace (ref,  index: 2)
            finishGroup (copy, index: 3)
            v147 (copy, index: 4)
            v146 (copy, index: 5)
        ]]
        if not v114 then
            return
        end

        if v114.phase == "land" then
            v114.tapped = true
            return
        end

        if v114.phase ~= "summary" then
            if v114.phase == "ticket" then
                v114.hurry = true
                return
            end

            if v114.phase == "card" then
                if v114.hurry or not v114.group then
                    v114.tapped = true
                    return
                end

                v114.hurry = true
                finishGroup()

                for v1044, v1045 in v147 do
                    if const v1046 = v1045[#v1045] then
                        v146[v1044] = v1046.to
                    end
                end

                table.clear(v147)

                return
            end

            v114.tapped = true
        else
            local v1047 = os.clock() - (v114.summaryAt or 0)

            if pace * 0.35 < v1047 then
                v114.tapped = true
            end
        end
    end

    dropReveal.Tap = tap

    do
        local function runPass(token: number)
            --[[
              name: runPass
              line: 3124
              upvalues:
                v114 (ref,  index: 1)
                v808 (ref,  index: 2)
                v113 (copy, index: 3)
                phasePassIn (copy, index: 4)
                phasePassTickets (copy, index: 5)
                phaseCard (copy, index: 6)
                phaseTicket (copy, index: 7)
                phaseCosmetic (copy, index: 8)
                phaseSummary (copy, index: 9)
                sleep (copy, index: 10)
                finish (copy, index: 11)
            ]]
            local reveal = v114.reveal
            local v1051 = reveal.pass or {}
            local v1052 = math.max(0, (math.floor((tonumber(v1051.after) or 0))))
            local v1053 = math.max(0, (math.floor((tonumber(v1051.before) or v1052))))
            v808 = v1053

            if v113.passPill then
                v113.passPill.Set("tickets", v1053, true)
                v113.passPill.Frame.Visible = true
            end

            local v1054 = phasePassIn(token)
            local v1055 = math.max(0, (math.floor((tonumber(v1051.tickets) or 0))))

            if v1054 and 0 < v1055 then
                local v1056 = if reveal.ticket and reveal.ticket.won then reveal.ticket.count else 0
                v1054 = phasePassTickets(token, v1055, (math.max(v1053, v1052 - v1056)))
            end

            if v1054 then
                for cardIndex, stack in reveal.stacks do
                    if not phaseCard(token, cardIndex, stack) then
                        v1054 = false
                        break
                    end
                end
            end

            if v1054 and reveal.ticket and 0 < reveal.ticket.chance then
                local v1059 = v114 ~= nil and v114.token == token

                if v1059 and not v114.skip then
                    v1054 = phaseTicket(token)
                end
            end

            if v1054 then
                local v1060 = v1051.items or {}

                for _, v1062 in v1060 do
                    if not phaseCosmetic(token, v1062) then
                        break
                    end
                end
            end

            local v1063 = v114 ~= nil and v114.token == token
            if not v1063 then
                return
            end

            local skip = v114.skip

            if v113.passPill and v808 ~= v1052 then
                v808 = v1052
                v113.passPill.Set("tickets", v1052)
            end

            local stackCount = #reveal.stacks
            local v1066 = v1051.items or {}
            local v1067 = stackCount + #v1066
            local v1068 = not (0 < v1055) and 0 or 1
            local v1069 = v1067 + v1068
            local v1070 = reveal.ticket and reveal.ticket.won and 1 or 0

            if 2 <= v1069 + v1070 or skip then
                v114.summaryAt = os.clock()
                phaseSummary(token)
            else
                sleep(token, 0.3, false)
            end

            if v114 ~= nil and v114.token == token then
                local v1071 = skip and "skipped" or "done"
                finish(v1071)
            end
        end

        function dropReveal.Play(raw, options)
            --[[
              name: Play
              line: 3182
              upvalues:
                normReveal (copy, index: 1)
                a18 (copy, index: 2)
                dropReveal (copy, index: 3)
                v114 (ref,  index: 4)
                count (ref,  index: 5)
                v353 (copy, index: 6)
                v147 (copy, index: 7)
                v1032 (ref,  index: 8)
                hideAll (copy, index: 9)
                ui2 (ref,  index: 10)
                ui3 (ref,  index: 11)
                renderSteppedConnection (ref,  index: 12)
                pace (ref,  index: 13)
                setPlaying (copy, index: 14)
                build (copy, index: 15)
                layout (copy, index: 16)
                v113 (copy, index: 17)
                v12 (copy, index: 18)
                v968 (copy, index: 19)
                v146 (copy, index: 20)
                tweenService (copy, index: 21)
                colors (copy, index: 22)
                v347 (ref,  index: 23)
                paletteOf (copy, index: 24)
                v173 (copy, index: 25)
                v174 (ref,  index: 26)
                buildPass (copy, index: 27)
                v809 (ref,  index: 28)
                clearPassArt (copy, index: 29)
                buildChest (copy, index: 30)
                tw (copy, index: 31)
                gradeIn (copy, index: 32)
                runService (copy, index: 33)
                onRender (copy, index: 34)
                contextActionService (copy, index: 35)
                tap (copy, index: 36)
                runPass (copy, index: 37)
                titleIn (copy, index: 38)
                phaseSummary (copy, index: 39)
                finish (copy, index: 40)
                phaseLand (copy, index: 41)
                phaseIdle (copy, index: 42)
                phaseOpen (copy, index: 43)
                chestToCards (copy, index: 44)
                v14 (copy, index: 45)
                sleep (copy, index: 46)
                v13 (copy, index: 47)
                phaseCard (copy, index: 48)
                phaseTicket (copy, index: 49)
            ]]
            local reveal = normReveal(raw)
            if not reveal then
                return false
            end

            local opts = options or {}

            if reveal.source == "rank" and opts.rankShown ~= true then
                if not a18.RankUp then
                    a18.EnsureScreen("RankUp")
                end

                if a18.RankUp then
                    local values = table.clone(opts)
                    values.rankShown = true

                    return a18.RankUp.Play(
                        raw,
                        function(a1077)
                            --[[
                              line: 3196
                              upvalues:
                                values (copy, index: 1)
                                raw (copy, index: 2)
                                dropReveal (copy, index: 3)
                            ]]
                            if a1077 ~= "interrupted" then
                                dropReveal.Play(raw, values)
                                return
                            end

                            if values.onDone then
                                values.onDone("interrupted", raw)
                            end
                        end
                    )
                end
            end

            if v114 and v114 then
                local v1078 = v114
                v114 = nil
                count += 1
                local v1079 = count
                v353.on = false
                table.clear(v147)

                if v1032 then
                    v1032()
                    v1032 = nil
                end

                local function tail()
                    --[[
                      name: tail
                      line: 3055
                      upvalues:
                        v1079 (copy, index: 1)
                        count (ref,  index: 2)
                        hideAll (copy, index: 3)
                        ui2 (ref,  index: 4)
                        ui3 (ref,  index: 5)
                        renderSteppedConnection (ref,  index: 6)
                        pace (ref,  index: 7)
                    ]]
                    if v1079 ~= count then
                        return
                    end

                    hideAll()

                    if ui2 then
                        ui2:Destroy()
                        ui2 = nil
                    end

                    if ui3 then
                        ui3:Destroy()
                        ui3 = nil
                    end

                    if renderSteppedConnection then
                        renderSteppedConnection:Disconnect()
                        renderSteppedConnection = nil
                    end

                    pace = 1
                end

                if v1079 == count then
                    hideAll()

                    if ui2 then
                        ui2:Destroy()
                        ui2 = nil
                    end

                    if ui3 then
                        ui3:Destroy()
                        ui3 = nil
                    end

                    if renderSteppedConnection then
                        renderSteppedConnection:Disconnect()
                        renderSteppedConnection = nil
                    end

                    pace = 1
                end

                setPlaying(false)

                if v1078.opts.onDone then
                    task.spawn(v1078.opts.onDone, "interrupted", v1078.reveal.raw)
                end

                dropReveal._Pump()
            end

            build()
            layout()

            if type(opts.pace) ~= "number" or not (0 < opts.pace) then
                pace = 1
            else
                pace = opts.pace
            end

            v113.backPool.Pace = pace
            v113.frontPool.Pace = pace
            count += 1
            local token = count
            local v1082 = v12[reveal.kind] or v12.drop

            if reveal.source == "rank" then
                v1082 = table.clone(v1082)
                v1082.title = "RANK REWARD"
            end

            local total = 0

            for _, stack in reveal.stacks do
                total += stack.shards
            end

            local v1086 = {phase = "start", tapped = false, skip = false, hurry = false, token = token, reveal = reveal, look = v1082, opts = opts}
            local source = opts.source or reveal.source or "lobby"
            v1086.source = source
            v1086.summaryOnly = opts.summaryOnly == true
            local stringFormat = string.format
            local stackCount = #reveal.stacks
            local v1090 = #reveal.stacks ~= 1 and "S" or ""
            v1086.subtitle = stringFormat("%d ITEM%s  ·  %d SHARDS", stackCount, v1090, total)
            v114 = v1086

            if reveal.pass then
                local v1091
                local v1092 = math.max(1, (math.floor((tonumber(reveal.pass.rewards) or 1))))
                local v1093 = v114
                stringFormat = string.format
                local text = tostring((reveal.pass.tiers or ""))

                if v1092 ~= 1 then
                    v1091 = "S"
                else
                    v1091 = ""
                end

                v1093.subtitle = stringFormat("%s  ·  %d REWARD%s", text, v1092, v1091)
            end

            for _, v1096 in v968 do
                v1096:Cancel()
            end

            table.clear(v968)
            table.clear(v147)
            v146.y = 0
            v146.yaw = 0
            v146.roll = 0
            v146.pitch = 0
            v146.sq = 0
            v146.lid = 0
            v146.s = 1
            v146.raysSpin = 8
            v113.backPool:Clear()
            v113.frontPool:Clear()
            v113.root.Visible = true
            local dim = v113.dim
            local propertyTable = {BackgroundTransparency = 1}
            tweenService:Create(dim, TweenInfo.new(0), propertyTable):Play()

            for v1099, v1100 in propertyTable do
                dim[v1099] = v1100
            end

            local flash = v113.flash
            local propertyTable2 = {BackgroundTransparency = 1}
            tweenService:Create(flash, TweenInfo.new(0), propertyTable2):Play()

            for v1103, v1104 in propertyTable2 do
                flash[v1103] = v1104
            end

            local vignette = v113.vignette
            local propertyTable3 = {ImageTransparency = 1, ImageColor3 = colors.Void}
            tweenService:Create(vignette, TweenInfo.new(0), propertyTable3):Play()

            for v1107, v1108 in propertyTable3 do
                vignette[v1107] = v1108
            end

            local skip = v113.skip
            local propertyTable4 = {BackgroundTransparency = 0.12}
            tweenService:Create(skip, TweenInfo.new(0), propertyTable4):Play()

            for v1111, v1112 in propertyTable4 do
                skip[v1111] = v1112
            end

            for _, instance in {v113.tint, v113.raysA, v113.raysB, v113.halo, v113.beam, v113.floorRing, v113.shadow, v113.leak, v113.leakFlare, v113.chestGlow} do
                local propertyTable5 = {ImageTransparency = 1}
                tweenService:Create(instance, TweenInfo.new(0), propertyTable5):Play()

                for v1116, v1117 in propertyTable5 do
                    instance[v1116] = v1117
                end
            end

            local vpf = v113.vpf
            local propertyTable6 = {ImageTransparency = 0}
            tweenService:Create(vpf, TweenInfo.new(0), propertyTable6):Play()

            for v1120, v1121 in propertyTable6 do
                vpf[v1120] = v1121
            end

            for _, instance in {v113.title, v113.titleShadow, v113.subtitle, v113.sumTotals} do
                local v1124
                local propertyTable7 = {TextTransparency = 1}
                tweenService:Create(instance, TweenInfo.new(0), propertyTable7):Play()

                for v1126, v1127 in propertyTable7 do
                    instance[v1126] = v1127
                end

                if const v1128 = if instance:IsA("TextLabel") then instance:FindFirstChildWhichIsA("UIStroke") else nil then
                    if type((v1128:GetAttribute("Authored"))) ~= "number" then
                        v1128:SetAttribute("Authored", v1128.Transparency)
                    end

                    v1124 = v1128
                else
                    v1124 = nil
                end

                if v1124 then
                    local propertyTable8 = {Transparency = 1}
                    tweenService:Create(v1124, TweenInfo.new(0), propertyTable8):Play()

                    for v1130, v1131 in propertyTable8 do
                        v1124[v1130] = v1131
                    end
                end
            end

            local raysScale = v113.raysScale
            local propertyTable9 = {Scale = 1}
            tweenService:Create(raysScale, TweenInfo.new(0), propertyTable9):Play()

            for v1134, v1135 in propertyTable9 do
                raysScale[v1134] = v1135
            end

            local contScale = v113.contScale
            local propertyTable10 = {Scale = 0}
            tweenService:Create(contScale, TweenInfo.new(0), propertyTable10):Play()

            for v1138, v1139 in propertyTable10 do
                contScale[v1138] = v1139
            end

            local cardScale = v113.cardScale
            local propertyTable11 = {Scale = 1.14}
            tweenService:Create(cardScale, TweenInfo.new(0), propertyTable11):Play()

            for v1142, v1143 in propertyTable11 do
                cardScale[v1142] = v1143
            end

            local card = v113.card
            local barBox = v113.barBox
            local newRoot = v113.newRoot
            local sumRoot = v113.sumRoot
            card.Visible = false
            barBox.Visible = false
            newRoot.Visible = false
            sumRoot.Visible = false
            local prompt = v113.prompt
            local counter = v113.counter
            prompt.Visible = false
            counter.Visible = false
            v113.tkRoot.Visible = false
            local tkGroup = v113.tkGroup
            local propertyTable12 = {GroupTransparency = 0, GroupColor3 = Color3.new(1, 1, 1)}
            tweenService:Create(tkGroup, TweenInfo.new(0), propertyTable12):Play()

            for v1152, v1153 in propertyTable12 do
                tkGroup[v1152] = v1153
            end

            local tkScale = v113.tkScale
            local propertyTable13 = {Scale = 1}
            tweenService:Create(tkScale, TweenInfo.new(0), propertyTable13):Play()

            for v1156, v1157 in propertyTable13 do
                tkScale[v1156] = v1157
            end

            v113.shaker.Position = UDim2.new()
            v347 = 0
            v113.chestHolder.Visible = false
            paletteOf(v1082)

            if v1082.noChest then
                for _, v1159 in v173 do
                    v1159.part:Destroy()
                end

                table.clear(v173)
                v174 = nil
                buildPass()
                v809 = nil

                if v113.passEquip then
                    v113.passEquip.Visible = false
                end

                if v113.newArt then
                    clearPassArt(v113.newArt)
                    v113.newArt.Visible = false
                end

                if v113.passPill then
                    v113.passPill.Frame.Visible = false
                end
            else
                buildChest(v1082.model, v1082.fit)
            end

            setPlaying(true)
            tw(v113.dim, 0.35, {BackgroundTransparency = 0.2}, Enum.EasingStyle.Quad)
            tw(v113.vignette, 0.4, {ImageTransparency = 0.25}, Enum.EasingStyle.Quad)
            tw(v113.tint, 0.6, {ImageTransparency = 0.8}, Enum.EasingStyle.Quad)
            gradeIn(v1082)
            renderSteppedConnection = renderSteppedConnection or runService.RenderStepped:Connect(onRender)
            v113.skip.Visible = not v114.summaryOnly
            v113.skipFill.Size = UDim2.fromScale(0, 1)

            contextActionService:BindActionAtPriority(
                "TR_RevealKeys",
                function(actionName: string, inputState: Enum.UserInputState, inputObject: InputObject)
                    --[[
                      line: 3298
                      upvalues:
                        dropReveal (copy, index: 1)
                        tap (copy, index: 2)
                    ]]
                    if inputState ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Sink
                    end

                    if inputObject.KeyCode == Enum.KeyCode.ButtonB or inputObject.KeyCode == Enum.KeyCode.ButtonY then
                        dropReveal.Skip()
                    else
                        tap()
                    end

                    return Enum.ContextActionResult.Sink
                end,
                false,
                Enum.ContextActionPriority.High.Value + 50,
                Enum.KeyCode.Space,
                Enum.KeyCode.Return,
                Enum.KeyCode.ButtonA,
                Enum.KeyCode.ButtonB,
                Enum.KeyCode.ButtonY
            )

            v1032 = function()
                --[[
                  line: 3309
                  upvalues:
                    contextActionService (copy, index: 1)
                ]]
                contextActionService:UnbindAction("TR_RevealKeys")
            end

            task.spawn(
                xpcall,
                function()
                    --[[
                      line: 3313
                      upvalues:
                        v114 (ref,  index: 1)
                        runPass (copy, index: 2)
                        token (copy, index: 3)
                        titleIn (copy, index: 4)
                        v1082 (ref,  index: 5)
                        phaseSummary (copy, index: 6)
                        finish (copy, index: 7)
                        phaseLand (copy, index: 8)
                        phaseIdle (copy, index: 9)
                        phaseOpen (copy, index: 10)
                        reveal (copy, index: 11)
                        chestToCards (copy, index: 12)
                        v113 (copy, index: 13)
                        v14 (copy, index: 14)
                        sleep (copy, index: 15)
                        v13 (copy, index: 16)
                        phaseCard (copy, index: 17)
                        phaseTicket (copy, index: 18)
                    ]]
                    if v114 and v114.reveal.kind == "pass" and not v114.summaryOnly then
                        runPass(token)
                        return
                    end

                    if v114 and v114.summaryOnly then
                        titleIn(v1082.title, v114.subtitle)
                        v114.summaryAt = os.clock()
                        phaseSummary(token)
                        local v1163 = v114 ~= nil and v114.token == token
                        if v1163 then
                            finish("done")
                        end

                        return
                    end

                    local v1164 = phaseLand(token) and phaseIdle(token)
                    v1164 = v1164 and phaseOpen(token)

                    if v1164 and 0 < #reveal.stacks then
                        chestToCards()
                        local stackCount = #reveal.stacks

                        if v114 and v114.look.noChest then
                            v113.counter.Visible = false
                        else
                            v113.counter.Visible = 0 < stackCount
                            v113.counterText.Text = "x" .. stackCount
                        end

                        if v114 then
                            v113.counter.Position = UDim2.fromOffset(128, v14.chestCardY - 62)
                        end

                        if sleep(token, v13.toCards * 0.6, false) then
                            for cardIndex, stack in reveal.stacks do
                                if not phaseCard(token, cardIndex, stack) then
                                    v1164 = false
                                    break
                                end
                            end
                        else
                            v1164 = false
                        end
                    end

                    if v1164 and reveal.ticket and 0 < reveal.ticket.chance then
                        local v1168 = v114 ~= nil and v114.token == token

                        if v1168 and not v114.skip then
                            if #reveal.stacks == 0 then
                                chestToCards()
                                v1164 = sleep(token, v13.toCards * 0.6, false)
                            end

                            if v1164 then
                                phaseTicket(token)
                            end
                        end
                    end

                    local v1169 = v114 ~= nil and v114.token == token
                    if not v1169 then
                        return
                    end

                    local skip = v114.skip
                    v114.summaryAt = os.clock()
                    phaseSummary(token)
                    local v1171 = v114 ~= nil and v114.token == token
                    if v1171 then
                        local v1172 = skip and "skipped" or "done"
                        finish(v1172)
                    end
                end,
                function(a1173)
                    --[[
                      line: 3373
                      upvalues:
                        v114 (ref,  index: 1)
                        token (copy, index: 2)
                        count (ref,  index: 3)
                        v353 (copy, index: 4)
                        v147 (copy, index: 5)
                        v1032 (ref,  index: 6)
                        hideAll (copy, index: 7)
                        ui2 (ref,  index: 8)
                        ui3 (ref,  index: 9)
                        renderSteppedConnection (ref,  index: 10)
                        pace (ref,  index: 11)
                        setPlaying (copy, index: 12)
                        dropReveal (copy, index: 13)
                    ]]
                    warn("[DropReveal] " .. tostring(a1173) .. "\n" .. debug.traceback())

                    if v114 and v114.token == token then
                        if not v114 then
                            return
                        end

                        local v1174 = v114
                        v114 = nil
                        count += 1
                        local v1175 = count
                        v353.on = false
                        table.clear(v147)

                        if v1032 then
                            v1032()
                            v1032 = nil
                        end

                        local function tail()
                            --[[
                              name: tail
                              line: 3055
                              upvalues:
                                v1175 (copy, index: 1)
                                count (ref,  index: 2)
                                hideAll (copy, index: 3)
                                ui2 (ref,  index: 4)
                                ui3 (ref,  index: 5)
                                renderSteppedConnection (ref,  index: 6)
                                pace (ref,  index: 7)
                            ]]
                            if v1175 ~= count then
                                return
                            end

                            hideAll()

                            if ui2 then
                                ui2:Destroy()
                                ui2 = nil
                            end

                            if ui3 then
                                ui3:Destroy()
                                ui3 = nil
                            end

                            if renderSteppedConnection then
                                renderSteppedConnection:Disconnect()
                                renderSteppedConnection = nil
                            end

                            pace = 1
                        end

                        if v1175 == count then
                            hideAll()

                            if ui2 then
                                ui2:Destroy()
                                ui2 = nil
                            end

                            if ui3 then
                                ui3:Destroy()
                                ui3 = nil
                            end

                            if renderSteppedConnection then
                                renderSteppedConnection:Disconnect()
                                renderSteppedConnection = nil
                            end

                            pace = 1
                        end

                        setPlaying(false)

                        if v1174.opts.onDone then
                            task.spawn(v1174.opts.onDone, "interrupted", v1174.reveal.raw)
                        end

                        dropReveal._Pump()
                    end
                end
            )

            return true
        end
    end

    function dropReveal.ShowSummary(a1177, a1178)
        --[[
          name: ShowSummary
          line: 3383
          upvalues:
            dropReveal (copy, index: 1)
        ]]
        local v1179 = a1178 and table.clone(a1178) or {}
        v1179.summaryOnly = true

        return dropReveal.Play(a1177, v1179)
    end

    do
        local v1180 = {xpBoost = 1, title = 2, banner = 3, skin = 4}

        do
            local function stackRank(a1182)
                --[[
                  name: stackRank
                  line: 3396
                ]]
                if a1182.unlocked then
                    return 3
                end

                if (tonumber(a1182.levelBefore) or 0) <= 0 then
                    return 2
                end

                if a1182.ready then
                    return 1
                end

                return 0
            end
        end

        function dropReveal.PassRecord(a1183)
            --[[
              name: PassRecord
              line: 3406
              upvalues:
                v1180 (copy, index: 1)
            ]]
            if type(a1183) ~= "table" then
                return nil
            end

            local v1184
            local v1185
            local stacks = {}

            if type(a1183.stacks) ~= "table" then
                v1184 = {}
            else
                v1184 = a1183.stacks
            end

            for _, v1188 in v1184 do
                if type(v1188) == "table" and type(v1188.item) == "string" then
                    table.insert(stacks, v1188)
                end
            end

            local v1189 = {}

            for v1190, v1191 in stacks do
                v1189[v1191] = v1190
            end

            table.sort(
                stacks,
                function(left, right)
                    --[[
                      line: 3420
                      upvalues:
                        v1189 (copy, index: 1)
                    ]]
                    local v1194 = left.unlocked and 3
                        or (tonumber(left.levelBefore) or 0) <= 0 and 2
                        or left.ready and 1
                        or 0
                    local v1195 = right.unlocked and 3
                        or (tonumber(right.levelBefore) or 0) <= 0 and 2
                        or right.ready and 1
                        or 0

                    if v1194 ~= v1195 then
                        return v1194 < v1195
                    end

                    return v1189[left] < v1189[right]
                end
            )

            local items = {}
            local v1197 = math.huge
            local v1198 = 0
            local count = 0

            if type(a1183.paid) ~= "table" then
                v1185 = {}
            else
                v1185 = a1183.paid
            end

            for _, v1201 in v1185 do
                if type(v1201) == "table" then
                    if type(v1201.reward) ~= "table" then
                        continue
                    end

                    count += 1
                    local level = math.floor((tonumber(v1201.level) or 0))
                    local v1203 = math.min(v1197, level)
                    local v1204 = math.max(v1198, level)
                    local reward = v1201.reward

                    if type(v1201.duplicate) == "table" and v1201.duplicate.kind == "skin" then
                        table.insert(items, {kind = "skin", duplicate = true, id = v1201.duplicate.id, tickets = tonumber(reward.amount)
                            or 1, level = level, track = v1201.track})
                        v1197, v1198 = v1203, v1204
                    elseif v1180[reward.kind] then
                        table.insert(items, {kind = reward.kind, id = reward.id, amount = reward.amount, level = level, track = v1201.track})
                        v1197, v1198 = v1203, v1204
                    else
                        v1197, v1198 = v1203, v1204
                    end
                end
            end

            table.sort(
                items,
                function(left, right)
                    --[[
                      line: 3444
                      upvalues:
                        v1180 (copy, index: 1)
                    ]]
                    local v1208 = v1180[left.kind] or 0
                    local v1209 = v1180[right.kind] or 0

                    if v1208 ~= v1209 then
                        return v1208 < v1209
                    end

                    local duplicate = left.duplicate == true

                    if duplicate == (right.duplicate == true) then
                        return (left.level or 0) < (right.level or 0)
                    end

                    return left.duplicate == true
                end
            )

            local tiers = count == 0 and ""
                or (if v1197 == v1198 then string.format("TIER %d", v1197) else string.format("TIERS %d-%d", v1197, v1198))

            return {id = "", kind = "pass", source = "pass", stacks = stacks, ticket = a1183.ticket, overflow = tonumber(a1183.overflow)
                or 0, pass = {tickets = math.max(0, (math.floor((tonumber(a1183.tickets) or 0)))), before = tonumber(a1183.ticketsBefore), after = tonumber(a1183.ticketsAfter), items = items, tiers = tiers, rewards = count}}
        end
    end

    function dropReveal.PlayPass(a1212, a1213)
        --[[
          name: PlayPass
          line: 3472
          upvalues:
            dropReveal (copy, index: 1)
        ]]
        local v1214 = dropReveal.PassRecord(a1212)
        if not v1214 then
            return false
        end

        local v1215 = not a1213 and {} or table.clone(a1213)
        v1215.source = "pass"

        return dropReveal.Play(v1214, v1215)
    end

    function dropReveal.Stop(a1216)
        --[[
          name: Stop
          line: 3481
          upvalues:
            v114 (ref,  index: 1)
            finish (copy, index: 2)
        ]]
        if v114 then
            finish("interrupted", a1216 ~= false)
        end
    end

    function dropReveal.IsPlaying()
        --[[
          name: IsPlaying
          line: 3486
          upvalues:
            v114 (ref, index: 1)
        ]]
        return v114 ~= nil
    end

    function dropReveal.State()
        --[[
          name: State
          line: 3489
          upvalues:
            v114 (ref,  index: 1)
            pace (ref,  index: 2)
            v113 (copy, index: 3)
        ]]
        local ticket
        local v1218 = {}
        local playing = v114 ~= nil
        v1218.playing = playing
        local v1220 = v114 and v114.phase or nil
        v1218.phase = v1220
        v1220 = v114 and v114.reveal.id or nil
        v1218.id = v1220
        v1218.kind = v114 and v114.reveal.kind or nil
        v1218.pace = pace

        if not v114 or not v114.reveal.ticket then
            ticket = nil
        else
            local v1221 = {chance = v114.reveal.ticket.chance, won = v114.reveal.ticket.won, count = v114.reveal.ticket.count, text = if v113.tkChance then v113.tkChance.Text else nil}
            v1221.shown = v113.tkRoot ~= nil and v113.tkRoot.Visible
            ticket = v1221
        end

        v1218.ticket = ticket

        return v1218
    end

    do
        local v1222 = false

        local function wire()
            --[[
              name: wire
              line: 3503
              upvalues:
                v1222 (ref,  index: 1)
                hasRun (ref,  index: 2)
                v113 (copy, index: 3)
                v114 (ref,  index: 4)
                tap (copy, index: 5)
                dropReveal (copy, index: 6)
                ui (copy, index: 7)
                layout (copy, index: 8)
            ]]
            if v1222 or not hasRun then
                return
            end

            v1222 = true

            v113.catcher.InputBegan:Connect(
                function(a1224)
                    --[[
                      line: 3512
                      upvalues:
                        v114 (ref, index: 1)
                    ]]
                    local userInputType = a1224.UserInputType

                    if (userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch)
                        and v114
                    then
                        v114.holdAt = os.clock()
                    end
                end
            )

            v113.catcher.InputEnded:Connect(
                function(a1226)
                    --[[
                      line: 3520
                      upvalues:
                        v114 (ref,  index: 1)
                        v113 (copy, index: 2)
                        tap (copy, index: 3)
                    ]]
                    local userInputType = a1226.UserInputType

                    if (userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch)
                        and v114
                        and v114.holdAt
                    then
                        v114.holdAt = nil
                        v113.skipFill.Size = UDim2.fromScale(0, 1)
                        tap()
                    end
                end
            )

            v113.skip.Activated:Connect(
                function()
                    --[[
                      line: 3530
                      upvalues:
                        dropReveal (copy, index: 1)
                    ]]
                    dropReveal.Skip()
                end
            )

            v113.cont.Activated:Connect(
                function()
                    --[[
                      line: 3533
                      upvalues:
                        v114 (ref, index: 1)
                    ]]
                    if v114 and v114.phase == "summary" then
                        v114.tapped = true
                    end
                end
            )

            ui.ScaleChanged:Connect(layout)
            ui.TopInsetChanged:Connect(layout)
            v113.safe:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
        end

        local play = dropReveal.Play

        dropReveal.Play = function(a1229, a1230)
            --[[
              line: 3543
              upvalues:
                play (copy, index: 1)
                wire (copy, index: 2)
            ]]
            local v1231 = play(a1229, a1230)
            if v1231 then
                wire()
            end

            return v1231
        end
    end

    state.MatchEvent:Connect(
        function(a1232)
            --[[
              line: 3552
              upvalues:
                v114 (ref,  index: 1)
                count (ref,  index: 2)
                v353 (copy, index: 3)
                v147 (copy, index: 4)
                v1032 (ref,  index: 5)
                hideAll (copy, index: 6)
                ui2 (ref,  index: 7)
                ui3 (ref,  index: 8)
                renderSteppedConnection (ref,  index: 9)
                pace (ref,  index: 10)
                setPlaying (copy, index: 11)
                dropReveal (copy, index: 12)
            ]]
            if a1232 == "MatchStart" and v114 then
                if not v114 then
                    return
                end

                local v1233 = v114
                v114 = nil
                count += 1
                local v1234 = count
                v353.on = false
                table.clear(v147)

                if v1032 then
                    v1032()
                    v1032 = nil
                end

                local function tail()
                    --[[
                      name: tail
                      line: 3055
                      upvalues:
                        v1234 (copy, index: 1)
                        count (ref,  index: 2)
                        hideAll (copy, index: 3)
                        ui2 (ref,  index: 4)
                        ui3 (ref,  index: 5)
                        renderSteppedConnection (ref,  index: 6)
                        pace (ref,  index: 7)
                    ]]
                    if v1234 ~= count then
                        return
                    end

                    hideAll()

                    if ui2 then
                        ui2:Destroy()
                        ui2 = nil
                    end

                    if ui3 then
                        ui3:Destroy()
                        ui3 = nil
                    end

                    if renderSteppedConnection then
                        renderSteppedConnection:Disconnect()
                        renderSteppedConnection = nil
                    end

                    pace = 1
                end

                if v1234 == count then
                    hideAll()

                    if ui2 then
                        ui2:Destroy()
                        ui2 = nil
                    end

                    if ui3 then
                        ui3:Destroy()
                        ui3 = nil
                    end

                    if renderSteppedConnection then
                        renderSteppedConnection:Disconnect()
                        renderSteppedConnection = nil
                    end

                    pace = 1
                end

                setPlaying(false)

                if v1233.opts.onDone then
                    task.spawn(v1233.opts.onDone, "interrupted", v1233.reveal.raw)
                end

                dropReveal._Pump()
            end
        end
    )

    do
        local function blocked()
            --[[
              name: blocked
              line: 3557
              upvalues:
                localPlayer (copy, index: 1)
                a18 (copy, index: 2)
            ]]
            return localPlayer:GetAttribute("ReplayPlaying") == true
                or a18.IsHudHiddenFor("Intro")
                or a18.IsHudHiddenFor("Celebrate")
        end
    end

    task.spawn(
        function()
            --[[
              line: 3560
              upvalues:
                v114 (ref,  index: 1)
                localPlayer (copy, index: 2)
                a18 (copy, index: 3)
                count (ref,  index: 4)
                v353 (copy, index: 5)
                v147 (copy, index: 6)
                v1032 (ref,  index: 7)
                hideAll (copy, index: 8)
                ui2 (ref,  index: 9)
                ui3 (ref,  index: 10)
                renderSteppedConnection (ref,  index: 11)
                pace (ref,  index: 12)
                setPlaying (copy, index: 13)
                dropReveal (copy, index: 14)
            ]]
            while true do
                task.wait(0.25)
                local isHudHiddenFor

                if v114 then
                    local isHudHiddenFor2 = true

                    if localPlayer:GetAttribute("ReplayPlaying") ~= true then
                        isHudHiddenFor = a18.IsHudHiddenFor("Intro")

                        if isHudHiddenFor then
                            isHudHiddenFor2 = isHudHiddenFor
                        else
                            isHudHiddenFor2 = a18.IsHudHiddenFor("Celebrate")
                        end
                    end

                    if isHudHiddenFor2 then
                        if not v114 then
                            continue
                        end

                        local v1239 = v114
                        v114 = nil
                        count += 1
                        local v1240 = count
                        v353.on = false
                        table.clear(v147)

                        if v1032 then
                            v1032()
                            v1032 = nil
                        end

                        local function tail()
                            --[[
                              name: tail
                              line: 3055
                              upvalues:
                                v1240 (copy, index: 1)
                                count (ref,  index: 2)
                                hideAll (copy, index: 3)
                                ui2 (ref,  index: 4)
                                ui3 (ref,  index: 5)
                                renderSteppedConnection (ref,  index: 6)
                                pace (ref,  index: 7)
                            ]]
                            if v1240 ~= count then
                                return
                            end

                            hideAll()

                            if ui2 then
                                ui2:Destroy()
                                ui2 = nil
                            end

                            if ui3 then
                                ui3:Destroy()
                                ui3 = nil
                            end

                            if renderSteppedConnection then
                                renderSteppedConnection:Disconnect()
                                renderSteppedConnection = nil
                            end

                            pace = 1
                        end

                        if v1240 == count then
                            hideAll()

                            if ui2 then
                                ui2:Destroy()
                                ui2 = nil
                            end

                            if ui3 then
                                ui3:Destroy()
                                ui3 = nil
                            end

                            if renderSteppedConnection then
                                renderSteppedConnection:Disconnect()
                                renderSteppedConnection = nil
                            end

                            pace = 1
                        end

                        setPlaying(false)

                        if v1239.opts.onDone then
                            task.spawn(v1239.opts.onDone, "interrupted", v1239.reveal.raw)
                        end

                        dropReveal._Pump()
                        continue
                    end
                end

                if v114 then
                    dropReveal._SweepUi()
                end
            end
        end
    )

    do
        local v1242 = {}
        local v1243 = {}
        local v1244 = {}
        local v1245 = {}

        if state.GetPlayerState() ~= "Lobby" then
            v23 = math.huge
        else
            v23 = os.clock()
        end

        do
            local function tryAck(a1247)
                --[[
                  name: tryAck
                  line: 3577
                  upvalues:
                    v1243 (copy, index: 1)
                    v1244 (copy, index: 2)
                    state (copy, index: 3)
                    players (copy, index: 4)
                    a18 (copy, index: 5)
                ]]
                if v1243[a1247] or 4 <= (v1244[a1247] or 0) or state.Mock then
                    return
                end

                if state.GetPlayerState() ~= "Lobby" and 0 < (v1244[a1247] or 0) then
                    return
                end

                v1244[a1247] = (v1244[a1247] or 0) + 1

                task.spawn(
                    function()
                        --[[
                          line: 3585
                          upvalues:
                            players (copy, index: 1)
                            a18 (copy, index: 2)
                            a1247 (copy, index: 3)
                            v1243 (copy, index: 4)
                        ]]
                        local core = players.LocalPlayer:FindFirstChild("PlayerScripts")
                            and players.LocalPlayer.PlayerScripts:FindFirstChild("Core")
                        local inputStats = core and core:FindFirstChild("InputStats")
                        local v1250 = if inputStats and inputStats:IsA("ModuleScript") then require(inputStats).Take() else 0
                        local v1251, v1252 = a18.Remotes.Invoke("ProfileAction", "AckReveal", a1247, v1250)

                        if v1251 and v1252 == true then
                            v1243[a1247] = true
                        end
                    end
                )
            end

            function dropReveal._Seen(key)
                --[[
                  name: _Seen
                  line: 3596
                  upvalues:
                    v1242 (copy, index: 1)
                    tryAck (copy, index: 2)
                ]]
                v1242[key] = true
                tryAck(key)
            end

            local function canPlayLobby(a1255: boolean)
                --[[
                  name: canPlayLobby
                  line: 3600
                  upvalues:
                    v114 (ref,  index: 1)
                    state (copy, index: 2)
                    localPlayer (copy, index: 3)
                    a18 (copy, index: 4)
                    v23 (ref,  index: 5)
                ]]
                if not v114 and state.GetPlayerState() == "Lobby" then
                    local v1256 = localPlayer:GetAttribute("ReplayPlaying") == true
                        or a18.IsHudHiddenFor("Intro")
                        or a18.IsHudHiddenFor("Celebrate")
                    if not v1256 then
                        if a18.RankUp and a18.RankUp.IsPlaying() then
                            return false
                        end

                        if a18.LossForgiven and a18.LossForgiven.IsPlaying() then
                            return false
                        end

                        if a18.IsHudHiddenFor("MatchEnd") then
                            return false
                        end

                        if not a1255 then
                            if a18.MenuManager.IsOpen() or os.clock() - v23 < 1.5 or not localPlayer.Character then
                                return false
                            end

                            if state.Get("CombatMode") == true then
                                return false
                            end
                        end

                        return true
                    end
                end

                return false
            end

            local function pump()
                --[[
                  name: pump
                  line: 3623
                  upvalues:
                    v114 (ref,  index: 1)
                    v1245 (copy, index: 2)
                    state (copy, index: 3)
                    localPlayer (copy, index: 4)
                    a18 (copy, index: 5)
                    dropReveal (copy, index: 6)
                    canPlayLobby (copy, index: 7)
                    v1242 (copy, index: 8)
                    v1243 (copy, index: 9)
                    tryAck (copy, index: 10)
                ]]
                if v114 then
                    return
                end

                local isHudHiddenFor
                local v1259
                local v1260, v1261, v1262, v1263, v1264 = false, false, false, false, false

                if 0 < #v1245 then
                    if v114 then
                        v1263 = true
                    elseif state.GetPlayerState() ~= "Lobby" then
                        v1263 = true
                    else
                        isHudHiddenFor = true

                        if localPlayer:GetAttribute("ReplayPlaying") ~= true then
                            isHudHiddenFor = a18.IsHudHiddenFor("Intro")
                            isHudHiddenFor = isHudHiddenFor or a18.IsHudHiddenFor("Celebrate")
                        end

                        v1260 = true
                    end
                end

                if v1260 then
                    if isHudHiddenFor then
                        v1263 = true
                    elseif a18.RankUp then
                        if a18.RankUp.IsPlaying() then
                            v1259 = false
                            v1264 = true
                        else
                            v1261 = true
                        end
                    else
                        v1261 = true
                    end
                end

                if v1261 then
                    if a18.LossForgiven then
                        if a18.LossForgiven.IsPlaying() then
                            v1259 = false
                            v1264 = true
                        else
                            v1262 = true
                        end
                    else
                        v1262 = true
                    end
                end

                if v1262 then
                    v1259 = not a18.IsHudHiddenFor("MatchEnd")
                    v1264 = true
                end

                if v1263 then
                    v1259 = false
                    v1264 = true
                end

                if v1264 and v1259 then
                    local removedValue = table.remove(v1245, 1)
                    dropReveal.Play(removedValue, {source = "robux"})

                    return
                end

                if not canPlayLobby(false) then
                    return
                end

                local reveals = state.Profile and state.Profile.reveals

                if type(reveals) ~= "table" then
                    return
                end

                for _, reveal in reveals do
                    local text

                    if type(reveal) ~= "table" or reveal.id == nil then
                        text = nil
                    else
                        text = tostring(reveal.id)
                        text = text or nil
                    end

                    if text and not v1242[text] then
                        dropReveal.Play(reveal, {source = "lobby"})
                        return
                    end

                    if text then
                        if v1242[text] and not v1243[text] then
                            tryAck(text)
                        end
                    end
                end
            end

            dropReveal._Pump = function()
                --[[
                  line: 3649
                  upvalues:
                    pump (copy, index: 1)
                ]]
                task.delay(0.6, pump)
            end

            function dropReveal.Queue(a1270)
                --[[
                  name: Queue
                  line: 3652
                  upvalues:
                    v1245 (copy, index: 1)
                    pump (copy, index: 2)
                ]]
                if type(a1270) == "table" then
                    table.insert(v1245, a1270)
                    pump()
                end
            end

            state.PlayerStateChanged:Connect(
                function(a1271)
                    --[[
                      line: 3658
                      upvalues:
                        v23 (ref,  index: 1)
                        pump (copy, index: 2)
                    ]]
                    v23 = a1271 ~= "Lobby" and math.huge or os.clock()

                    if a1271 == "Lobby" then
                        task.delay(1.6, pump)
                    end
                end
            )

            state.ProfileChanged:Connect(
                function()
                    --[[
                      line: 3664
                      upvalues:
                        pump (copy, index: 1)
                    ]]
                    task.defer(pump)
                end
            )
            a18.MenuManager.Changed:Connect(
                function()
                    --[[
                      line: 3667
                      upvalues:
                        pump (copy, index: 1)
                    ]]
                    task.defer(pump)
                end
            )

            task.spawn(
                function()
                    --[[
                      line: 3670
                      upvalues:
                        pump (copy, index: 1)
                    ]]
                    while true do
                        task.wait(1)
                        pump()
                    end
                end
            )
        end

        ;(function()
            --[[
              name: hookEconomy
              line: 3677
              upvalues:
                a18 (copy, index: 1)
                dropReveal (copy, index: 2)
            ]]
            local economy = a18.Economy

            if economy and economy.Event then
                economy.Event:Connect(
                    function(a1273, a1274)
                        --[[
                          line: 3680
                          upvalues:
                            dropReveal (copy, index: 1)
                        ]]
                        if a1273 ~= "Drop" or type(a1274) ~= "table" then
                            return
                        end

                        if type(a1274.reveals) ~= "table" then
                            dropReveal.Queue(a1274)
                            return
                        end

                        for _, reveal in a1274.reveals do
                            dropReveal.Queue(reveal)
                        end
                    end
                )
            end
        end)()

        do
            local v1277 = {
                drop = {kind = "drop", stacks = {{item = "crossbow", shards = 6, before = 4, levelBefore = 0}, {item = "bronze_sword", shards = 4, before = 6, levelBefore = 1}}},
                victory = {kind = "victory", stacks = {{item = "spear", shards = 8, before = 3, levelBefore = 0}, {item = "short_bow", shards = 7, before = 1, levelBefore = 2}, {item = "throwing_knives", shards = 5, before = 1, levelBefore = 1}}},
                golden = {kind = "golden", stacks = {{item = "longbow", shards = 18, before = 26, levelBefore = 0}, {item = "battle_axe", shards = 16, before = 2, levelBefore = 0}, {item = "fire_bomb", shards = 14, before = 0, levelBefore = 0}, {item = "bandage", shards = 12, before = 3, levelBefore = 1}}},
                newitem = {kind = "victory", stacks = {{item = "crossbow", shards = 9, before = 14, levelBefore = 0}, {item = "war_club", shards = 6, before = 2, levelBefore = 1}, {item = "sling", shards = 5, before = 12, levelBefore = 2}}},
                ticket = {kind = "victory", ticket = {chance = 0.075, won = true, count = 1}, stacks = {{item = "spear", shards = 8, before = 3, levelBefore = 0}, {item = "short_bow", shards = 7, before = 1, levelBefore = 2}}},
                ticketmiss = {kind = "drop", ticket = {chance = 0.075, won = false, count = 0}, stacks = {{item = "crossbow", shards = 6, before = 4, levelBefore = 0}, {item = "bronze_sword", shards = 4, before = 6, levelBefore = 1}}},
                maxed = {kind = "victory", overflow = 120, ticket = {chance = 2, won = true, count = 2}, stacks = {}}
            }

            dropReveal.Mock = function(a1278)
                --[[
                  line: 3754
                  upvalues:
                    v1277 (copy, index: 1)
                ]]
                local v1279 = v1277[a1278 or "victory"] or v1277.victory
                local values = table.clone(v1279)
                values.id = "mock-" .. tostring((a1278 or "victory")) .. "-" .. tostring((math.floor(os.clock() * 1000)))
                values.source = "match"
                values.stacks = table.clone(v1279.stacks)

                for stackKey, stack in values.stacks do
                    local values2 = table.clone(stack)
                    values2.after = values2.before + values2.shards
                    values.stacks[stackKey] = values2
                end

                return values
            end
        end

        a18.Debug.reveal = function(a1284, a1285, a1286)
            --[[
              line: 3767
              upvalues:
                dropReveal (copy, index: 1)
            ]]
            local v1287
            local v1288

            if type(a1284) ~= "table" then
                local v1289
                local mock = dropReveal.Mock

                if type(a1284) ~= "string" then
                    v1289 = "victory"
                else
                    v1289 = a1284
                end

                v1287 = mock(v1289)
            else
                v1287 = a1284
            end

            if type(a1286) ~= "table" then
                v1288 = {}
            else
                v1288 = table.clone(a1286)
            end

            v1288.pace = tonumber(a1285) or 1
            v1288.source = v1288.source or "lobby"

            return dropReveal.Play(v1287, v1288)
        end

        a18.Debug.revealTicket = function(a1291, a1292, a1293, a1294, a1295)
            --[[
              line: 3776
              upvalues:
                dropReveal (copy, index: 1)
            ]]
            local v1296
            local number
            local mock = dropReveal.Mock

            if type(a1295) ~= "string" then
                v1296 = "victory"
            else
                v1296 = a1295
            end

            local v1299 = mock(v1296)
            local won = a1291 ~= false
            local ticket = {chance = tonumber(a1292) or 0.075, won = won}

            if won then
                number = tonumber(a1293) or 1
            else
                number = 0
            end

            ticket.count = number
            v1299.ticket = ticket

            return dropReveal.Play(v1299, {source = "lobby", pace = tonumber(a1294) or 1})
        end

        do
            local function st(item: string, shards: number, before: number, levelBefore: number, need: number)
                --[[
                  name: st
                  line: 3785
                ]]
                local level
                local after = before + shards
                local unlocked = levelBefore == 0 and need <= after
                local v1311 = {item = item, shards = shards, before = before, after = after, need = need, levelBefore = levelBefore}

                if unlocked then
                    level = 1
                else
                    level = levelBefore
                end

                v1311.level = level
                v1311.unlocked = unlocked
                v1311.ready = (1 <= levelBefore) and (need <= after)

                return v1311
            end

            local function paid(level: number, track: string, kind: string, a1316, a1317)
                --[[
                  name: paid
                  line: 3790
                ]]
                local v1318 = {level = level, track = track, reward = if kind == "tickets"
                    or kind == "shards"
                    or kind == "xpBoost" then {kind = kind, amount = a1316} else {kind = kind, id = a1316}}

                if a1317 then
                    for v1319, v1320 in a1317 do
                        v1318[v1319] = v1320
                    end
                end

                return v1318
            end

            local v1321 = {
                tickets = {tickets = 2, ticketsBefore = 4, ticketsAfter = 6, paid = {paid(3, "free", "tickets", 1), (paid(3, "premium", "tickets", 1))}, stacks = {}},
                shards = {tickets = 0, ticketsBefore = 4, ticketsAfter = 4, paid = {paid(1, "free", "shards", 5), (paid(2, "premium", "shards", 20))}, stacks = {st("bronze_sword", 9, 3, 1, 10), (st("crossbow", 16, 6, 0, 20))}},
                skin = {tickets = 0, ticketsBefore = 4, ticketsAfter = 4, paid = {(paid(40, "premium", "skin", "musket_winter_wolf"))}, stacks = {}},
                banner = {tickets = 0, ticketsBefore = 4, ticketsAfter = 4, paid = {(paid(12, "free", "banner", "s1_longnight"))}, stacks = {}},
                title = {tickets = 0, ticketsBefore = 4, ticketsAfter = 4, paid = {(paid(12, "premium", "title", "s1_nightwalker"))}, stacks = {}},
                boost = {tickets = 0, ticketsBefore = 4, ticketsAfter = 4, paid = {(paid(5, "premium", "xpBoost", 5))}, stacks = {}},
                dup = {tickets = 2, ticketsBefore = 4, ticketsAfter = 6, paid = {(paid(10, "premium", "tickets", 2, {duplicate = {kind = "skin", id = "crossbow_hearth"}}))}, stacks = {}},
                maxed = {overflow = 50, tickets = 0, ticketsBefore = 4, ticketsAfter = 5, paid = {(paid(29, "premium", "shards", 50))}, stacks = {}, ticket = {chance = 0.5555555555555556, won = true, count = 1}},
                free = {tickets = 1, ticketsBefore = 4, ticketsAfter = 5, paid = {paid(1, "free", "shards", 5), paid(2, "free", "shards", 5), (paid(3, "free", "tickets", 1))}, stacks = {(st("short_bow", 10, 4, 2, 40))}},
                all = {tickets = 2, ticketsBefore = 4, ticketsAfter = 6, paid = {paid(1, "free", "shards", 5), paid(1, "premium", "skin", "twin_hatchets_cold_iron"), paid(2, "free", "shards", 5), paid(2, "premium", "shards", 20), paid(3, "free", "tickets", 1), (paid(3, "premium", "tickets", 1))}, stacks = {st("crossbow", 15, 7, 0, 20), (st("short_bow", 15, 4, 2, 40))}}
            }

            a18.Debug.passClaim = function(a1322, a1323)
                --[[
                  line: 3817
                  upvalues:
                    v1321 (copy, index: 1)
                    a18 (copy, index: 2)
                    dropReveal (copy, index: 3)
                ]]
                local v1324

                if type(a1322) ~= "string" then
                    v1324 = "all"
                else
                    v1324 = a1322
                end

                local v1325 = v1321[v1324] or v1321.all
                local wallet = a18.Wallet

                if wallet and wallet.Hold then
                    wallet.Hold("tickets", v1325.ticketsBefore)
                end

                local timestamp = os.clock()

                local ok = dropReveal.PlayPass(
                    v1325,
                    {
                        pace = tonumber(a1323) or 1,
                        onDone = (function(a1329)
                            --[[
                              name: onDone
                              line: 3826
                              upvalues:
                                wallet (copy, index: 1)
                                a1322 (copy, index: 2)
                                timestamp (copy, index: 3)
                            ]]
                            if wallet and wallet.Hold then
                                wallet.Hold("tickets", nil)
                            end

                            print(string.format("[DropReveal] passClaim %s: %s in %.2f s", tostring(a1322), a1329, os.clock() - timestamp))
                        end)
                    }
                )

                return {ok = ok, state = dropReveal.State()}
            end
        end

        a18.Debug.revealStop = function()
            --[[
              line: 3835
              upvalues:
                dropReveal (copy, index: 1)
            ]]
            dropReveal.Stop(true)
            return true
        end

        a18.Debug.revealTap = function()
            --[[
              line: 3839
              upvalues:
                tap (copy, index: 1)
                dropReveal (copy, index: 2)
            ]]
            tap()
            return dropReveal.State()
        end

        a18.Debug.revealSkip = function()
            --[[
              line: 3843
              upvalues:
                dropReveal (copy, index: 1)
            ]]
            dropReveal.Skip()
            return dropReveal.State()
        end

        a18.Debug.revealState = function()
            --[[
              line: 3847
              upvalues:
                dropReveal (copy, index: 1)
                v1245 (copy, index: 2)
                v1242 (copy, index: 3)
            ]]
            local v1330 = dropReveal.State()
            v1330.queue = #v1245
            local seen = {}

            for v1332 in v1242 do
                table.insert(seen, v1332)
            end

            v1330.seen = seen

            return v1330
        end

        a18.Debug.revealSummary = function(a1333)
            --[[
              line: 3857
              upvalues:
                dropReveal (copy, index: 1)
            ]]
            local v1334

            if type(a1333) ~= "table" then
                local v1335
                local mock = dropReveal.Mock

                if type(a1333) ~= "string" then
                    v1335 = "victory"
                else
                    v1335 = a1333
                end

                v1334 = mock(v1335)
            else
                v1334 = a1333
            end

            return dropReveal.ShowSummary(v1334, {source = "lobby"})
        end
    end
end

return v9