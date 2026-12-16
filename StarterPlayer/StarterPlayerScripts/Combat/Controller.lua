local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local shared = replicatedStorage:WaitForChild("Shared")
local Net = require(shared.Net)
local Simulation = require(shared:WaitForChild("Simulation"))
local Weapons = require(shared.Weapons)
local Combat = require(shared.Combat)
local Keybinds = require(shared:WaitForChild("Keybinds"))
local Loc = require(shared:WaitForChild("Loc"))
local SkinFx = require(shared:WaitForChild("SkinFx"))
local Util = require(script.Parent.Util)
local Hud = require(script.Parent.Hud)
local Effects = require(script.Parent.Effects)
local Presentation = require(script.Parent.Presentation)
local Guard = require(script.Parent.Guard)
local Poses = require(script.Parent.Poses)
local Metrics = require(script.Parent.Metrics)
local Touch = require(script.Parent.Touch)
local Quality = require(script.Parent.Quality)
local World = require(script.Parent.World)
local Slosh = require(script.Parent.Slosh)
local RankFx = require(script.Parent.RankFx)
local v25 = {Melee = require(script.Parent.Handlers.Melee), Bow = require(script.Parent.Handlers.Bow), Gun = require(script.Parent.Handlers.Gun), Throw = require(script.Parent.Handlers.Throw), Use = require(script.Parent.Handlers.Use)}
local v26 = {Fists = "Melee", Sword = "Melee", Axe = "Melee", Spear = "Melee", Dagger = "Melee", Club = "Melee", Shield = "Melee", Gauntlets = "Melee", Scythe = "Melee", Katana = "Melee", Hatchets = "Melee", Bow = "Bow", Crossbow = "Gun", Musket = "Gun", Pistol = "Gun", Blunderbuss = "Gun", Knives = "Throw", Javelin = "Throw", Sling = "Throw", Bomb = "Throw", Herbs = "Use", Trap = "Use", Horn = "Use"}
local v27 = {}
local localPlayer = players.LocalPlayer
local v29 = nil
local v30 = {char = nil, hum = nil, root = nil, animator = nil, handler = nil, tool = nil, kind = nil, baseSpeed = 1, shotId = 0, lastSpeed = -1, killStreak = 0, lastKillAt = 0, pressed = {}, speed = {}, conns = {}}

local function alive()
    --[[
      name: alive
      line: 114
      upvalues:
        v30 (copy, index: 1)
    ]]
    return v30.hum ~= nil and 0 < v30.hum.Health and v30.char ~= nil and (v30.char.Parent ~= nil)
end

local function combatMode()
    --[[
      name: combatMode
      line: 120
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local combatMode = localPlayer:GetAttribute("CombatMode")
    if combatMode == nil then
        return localPlayer:GetAttribute("State") == "Match"
    end

    return combatMode == true
end

local v34 = nil
local count = 0
local timestamp = 0
local timestamp2 = 0
local v38 = setmetatable({}, {__mode = "k"})
local v39 = {requests = 0, stale = 0, adopted = 0, resent = 0, reasked = 0, denied = 0}
local timestamp3 = -math.huge
local InputStats = nil

local _ = setmetatable(
    {},
    {
        __index = (function(self, key)
            --[[
              name: __index
              line: 156
              upvalues:
                InputStats (ref,  index: 1)
                v30 (copy, index: 2)
            ]]
            if InputStats then
                InputStats.Note(128)
            end

            return v30[key]
        end),
        __newindex = (function(self, key, value)
            --[[
              name: __newindex
              line: 162
              upvalues:
                InputStats (ref,  index: 1)
                v30 (copy, index: 2)
            ]]
            if InputStats then
                InputStats.Note(128)
            end

            v30[key] = value
        end)
    }
)

local v48 = {}
local v49 = {}
local v50 = {shotId = 0, speed = {[v49] = true}}
local v51 = {shotId = 0, speed = {[v49] = true}}
local v52 = {shotId = 0, speed = {[v49] = true}}
local v53 = {shotId = 0, speed = {[v49] = true}}
local v54 = {shotId = 0, speed = {[v49] = true}}
local v55 = {shotId = 0, speed = {[v49] = true}}
local v56 = {shotId = 0, speed = {[v49] = true}}
local v57 = {shotId = 0, speed = {[v49] = true}}
local v58 = {shotId = 0, speed = {[v49] = true}}
local v59 = {shotId = 0, speed = {[v49] = true}}
local v60 = {shotId = 0, speed = {[v49] = true}}
local v61 = {v58, v53, v60, v56, v50, v54, v57, v59, v51, v55, v52}
local v62 = {shotId = 0}

local function copyDecoy()
    --[[
      name: copyDecoy
      line: 197
      upvalues:
        v48 (copy, index: 1)
        v62 (copy, index: 2)
        v30 (copy, index: 3)
        v61 (copy, index: 4)
        v49 (copy, index: 5)
        InputStats (ref,  index: 6)
    ]]
    local v64 = v48.lastSwing ~= v62.lastSwing or v48.holding ~= v62.holding
    local handler = v30.handler
    v48.lastSwing = if handler then rawget(handler, "lastSwing") else nil
    v48.holding = if handler then rawget(handler, "holding") else nil

    for _, v67 in v61 do
        if v67.handler ~= v62.handler or v67.shotId ~= v62.shotId or v67.speed[v49] ~= true then
            v64 = true
            v67.speed[v49] = true
        end

        v67.handler = if handler then v48 else nil
        v67.shotId = v30.shotId
    end

    if v64 and InputStats then
        InputStats.Note(256)
    end

    v62.handler = if handler then v48 else nil
    v62.shotId = v30.shotId
    v62.lastSwing = v48.lastSwing
    v62.holding = v48.holding
end

local function send(a69, a70)
    --[[
      name: send
      line: 219
      upvalues:
        InputStats (ref,  index: 1)
        v38 (copy, index: 2)
        v29 (ref,  index: 3)
    ]]
    if InputStats then
        InputStats.Caller(8192)
    end

    local tool = a70.tool

    if tool and v38[tool] then
        a70.eq = v38[tool]
    end

    a70.ct = os.clock()
    local dir = a70.dir

    if typeof(dir) == "Vector3" then
        a70.q = (dir.X * 3) + (dir.Y * 5) + (dir.Z * 7)
    end

    v29:FireServer(a69, a70)
end

local function nextId()
    --[[
      name: nextId
      line: 239
      upvalues:
        v30 (copy, index: 1)
    ]]
    v30.shotId += 1
    return v30.shotId
end

local v74 = {Aim = "Aim", Draw = "Charge", Throw = "Charge", Charge = "Charge", Block = "Block", Reload = "Reload", Use = "Use"}

local function applySpeed()
    --[[
      name: applySpeed
      line: 250
      upvalues:
        v30 (copy, index: 1)
        v74 (copy, index: 2)
        Simulation (copy, index: 3)
    ]]
    local v76 = {Aim = false, Charge = false, Block = false, Reload = false, Use = false}

    for v77 in v30.speed do
        if const v78 = v74[v77] then
            v76[v78] = true
        end
    end

    for v79, v80 in v76 do
        Simulation.SetInput(v79, v80)
    end
end

local function setSpeed(key, value)
    --[[
      name: setSpeed
      line: 263
      upvalues:
        Util (copy, index: 1)
        v30 (copy, index: 2)
        applySpeed (copy, index: 3)
    ]]
    local v84 = Util.Probe(key, value)
    if v84 ~= nil then
        return v84
    end

    v30.speed[key] = value
    applySpeed()
    return if const v85 = Util.ProbeValues() then v85.k * (value or 1) else nil
end

local v86 = {}

local function emitView(a88, a89)
    --[[
      name: emitView
      line: 279
      upvalues:
        v86 (copy, index: 1)
    ]]
    for _, v91 in v86 do
        local success, result = pcall(v91, a88, a89)
        if not success then
            warn("[Combat] view event listener error:", result)
        end
    end
end

function v27.OnViewEvent(target)
    --[[
      name: OnViewEvent
      line: 289
      upvalues:
        v86 (copy, index: 1)
    ]]
    table.insert(v86, target)
    return function()
        --[[
          line: 291
          upvalues:
            v86 (copy, index: 1)
            target (copy, index: 2)
        ]]
        if const index = table.find(v86, target) then
            table.remove(v86, index)
        end
    end
end

local function presetFor(a97, a98)
    --[[
      name: presetFor
      line: 299
      upvalues:
        Presentation (copy, index: 1)
    ]]
    return Presentation.For(a98, a97)
end

local function modelOf(a100)
    --[[
      name: modelOf
      line: 303
    ]]
    if typeof(a100) ~= "Instance" then
        return nil
    end

    if a100:IsA("Player") then
        return a100.Character
    end

    if a100:IsA("Model") then
        return a100
    end

    return nil
end

local function rootOf(a102)
    --[[
      name: rootOf
      line: 316
    ]]
    local v103

    if typeof(a102) == "Instance" then
        if a102:IsA("Player") then
            v103 = a102.Character
        else
            v103 = if a102:IsA("Model") then a102 else nil
        end
    else
        v103 = nil
    end

    local humanoidRootPart = v103 and v103:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
        return humanoidRootPart
    end

    return nil
end

local function toolOf(a106)
    --[[
      name: toolOf
      line: 322
    ]]
    return a106 and a106:FindFirstChildOfClass("Tool") or nil
end

local function isFar(a108)
    --[[
      name: isFar
      line: 326
      upvalues:
        Effects (copy, index: 1)
    ]]
    return a108 ~= nil and Effects.NEAR < Effects.CamDistance(a108)
end

local function nameOf(character)
    --[[
      name: nameOf
      line: 330
      upvalues:
        players (copy, index: 1)
    ]]
    if not character then
        return nil
    end

    local displayName = character:GetAttribute("DisplayName")

    return if type(displayName) == "string" and displayName ~= "" then displayName elseif const player = players:GetPlayerFromCharacter(character) then player.DisplayName elseif character:HasTag("TrainingDummy") then "Dummy" else character.Name
end

local function dropHandler()
    --[[
      name: dropHandler
      line: 347
      upvalues:
        v30 (copy, index: 1)
        applySpeed (copy, index: 2)
    ]]
    if const handler = v30.handler then
        v30.handler = nil
        pcall(
            function()
                --[[
                  line: 351
                  upvalues:
                    handler (copy, index: 1)
                ]]
                handler:Unequip()
            end
        )
    end

    table.clear(v30.pressed)
    table.clear(v30.speed)
    applySpeed()
end

local function refreshEquipped()
    --[[
      name: refreshEquipped
      line: 360
      upvalues:
        v30 (copy, index: 1)
        localPlayer (copy, index: 2)
        applySpeed (copy, index: 3)
        Hud (copy, index: 4)
        Touch (copy, index: 5)
        v34 (ref,  index: 6)
        Combat (copy, index: 7)
        Weapons (copy, index: 8)
        v25 (copy, index: 9)
        v26 (copy, index: 10)
        Presentation (copy, index: 11)
        send (copy, index: 12)
        nextId (copy, index: 13)
        setSpeed (copy, index: 14)
        alive (copy, index: 15)
        emitView (copy, index: 16)
        Util (copy, index: 17)
    ]]
    local char = v30.char

    if char and v30.hum ~= nil and 0 < v30.hum.Health and v30.char ~= nil and (v30.char.Parent ~= nil) then
        local combatMode = localPlayer:GetAttribute("CombatMode")
        local v118 = if combatMode == nil then localPlayer:GetAttribute("State") == "Match" else combatMode == true
        if v118 then
            local v119 = if v34 and v34.Parent == char then v34 else char:FindFirstChildOfClass("Tool")

            if v119 == v30.tool and v30.handler then
                return
            elseif const handler = v30.handler then
                v30.handler = nil
                pcall(
                    function()
                        --[[
                          line: 351
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Unequip()
                    end
                )
            end

            table.clear(v30.pressed)
            table.clear(v30.speed)
            applySpeed()
            v30.tool = v119
            local v121 = Combat.FISTS_ID

            if v119 then
                v121 = v119:GetAttribute("WeaponId")

                if type(v121) ~= "string" or not Weapons.Get(v121) then
                    Hud.SetStyle("Dot")
                    return
                end
            end

            local def = Weapons.Get(v121)
            local tuning = Combat.Tuning(v121)
            local kind = Combat.Kind(v121) or "Fists"
            v30.kind = kind
            v30.baseSpeed = tuning.speedMult or 1
            applySpeed()
            local v125 = v25[v26[kind] or ""]
            if not v125 then
                Hud.SetStyle("Dot")
                return
            end

            local v126 = {player = localPlayer, char = char, hum = v30.hum, root = v30.root, animator = v30.animator, tool = v119, weaponId = v121, def = def, tuning = tuning, kind = kind, preset = Presentation.For(v121, kind), send = send, nextId = nextId, setSpeed = setSpeed, alive = alive, emit = emitView}
            local handler2 = v125.new(v126)
            v30.handler = handler2
            Hud.SetPips(0, 0)
            Hud.SetArc(nil)
            local setWeapon = Touch.SetWeapon
            local v129 = if v119 then kind else nil
            setWeapon(v129, tuning)
            local success, result = pcall(
                function()
                    --[[
                      line: 422
                      upvalues:
                        handler2 (copy, index: 1)
                    ]]
                    handler2:Equip()
                end
            )
            if not success then
                warn("[Combat] equip error:", result)
            end

            local v132 = Util.GuardRecovery(v119)

            if 0 < v132 then
                Hud.SetArc(v132, Color3.fromRGB(150, 196, 236))
            end

            return
        end
    end

    v30.baseSpeed = 1

    if const handler = v30.handler then
        v30.handler = nil
        pcall(
            function()
                --[[
                  line: 351
                  upvalues:
                    handler (copy, index: 1)
                ]]
                handler:Unequip()
            end
        )
    end

    table.clear(v30.pressed)
    table.clear(v30.speed)
    applySpeed()
    v30.tool = nil
    v30.kind = nil
    Hud.SetStyle("Dot")
    Hud.SetPips(0, 0)
    Hud.SetArc(nil)
    Touch.SetWeapon(nil)
end

local function isWeaponTool(a135)
    --[[
      name: isWeaponTool
      line: 437
    ]]
    return a135 ~= nil and a135:IsA("Tool") and type(a135:GetAttribute("WeaponId")) == "string"
end

local function backpack()
    --[[
      name: backpack
      line: 444
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local instance
    local combatDrawToken = localPlayer:GetAttribute("CombatDrawToken")

    for _, child in localPlayer:GetChildren() do
        if child:IsA("Backpack") then
            instance = instance or child

            for _, child2 in child:GetChildren() do
                if child2:GetAttribute("DrawToken") == combatDrawToken then
                    return child
                end
            end
        end
    end

    return instance
end

local function acked()
    --[[
      name: acked
      line: 460
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local equipAck = localPlayer:GetAttribute("EquipAck")

    if type(equipAck) ~= "number" then
        return 0
    end

    return equipAck
end

local function equipPending()
    --[[
      name: equipPending
      line: 466
      upvalues:
        localPlayer (copy, index: 1)
        count (ref,  index: 2)
        timestamp (ref,  index: 3)
    ]]
    local equipAck
    local equipAck2 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck2) ~= "number" then
        equipAck = 0
    else
        equipAck = equipAck2
    end

    return equipAck < count and os.clock() - timestamp < 4
end

local function toolInSlot(equipSlot)
    --[[
      name: toolInSlot
      line: 470
      upvalues:
        v30 (copy, index: 1)
        backpack (copy, index: 2)
    ]]
    local v150 = {v30.char, (backpack())}

    for _, v152 in v150 do
        if v152 then
            for _, child in v152:GetChildren() do
                local v155 = child ~= nil and child:IsA("Tool") and type(child:GetAttribute("WeaponId")) == "string"

                if v155 and child:GetAttribute("SlotIndex") == equipSlot then
                    return child
                end
            end
        end
    end

    return nil
end

local function enforceWant()
    --[[
      name: enforceWant
      line: 484
      upvalues:
        v30 (copy, index: 1)
        v34 (ref,  index: 2)
        backpack (copy, index: 3)
    ]]
    local char = v30.char
    local hum = v30.hum
    local v159 = v34

    if not char or not hum or hum.Health <= 0 or not v159 then
        return
    end

    local parent = backpack()

    if v159.Parent ~= char and v159.Parent ~= parent then
        v34 = nil
        return
    end

    if v159.Parent ~= char then
        hum:EquipTool(v159)
    end

    if parent then
        for _, child in char:GetChildren() do
            if child ~= v159 then
                local v163 = child ~= nil and child:IsA("Tool") and type(child:GetAttribute("WeaponId")) == "string"
                if not v163 then
                    continue
                end

                child.Parent = parent
            end
        end
    end
end

local function sendEquip()
    --[[
      name: sendEquip
      line: 506
      upvalues:
        v34 (ref,  index: 1)
        v29 (ref,  index: 2)
        timestamp2 (ref,  index: 3)
        send (copy, index: 4)
        count (ref,  index: 5)
    ]]
    local v165 = v34

    if v165 and v29 then
        timestamp2 = os.clock()
        send("Equip", {tool = v165, seq = count})
    end
end

local function requestEquip(key)
    --[[
      name: requestEquip
      line: 515
      upvalues:
        v34 (ref,  index: 1)
        count (ref,  index: 2)
        v38 (copy, index: 3)
        timestamp (ref,  index: 4)
        v39 (copy, index: 5)
        enforceWant (copy, index: 6)
        v29 (ref,  index: 7)
        timestamp2 (ref,  index: 8)
        send (copy, index: 9)
    ]]
    v34 = key
    count += 1
    v38[key] = count
    timestamp = os.clock()
    v39.requests += 1
    enforceWant()
    local v168 = v34

    if v168 and v29 then
        timestamp2 = os.clock()
        send("Equip", {tool = v168, seq = count})
    end
end

local function reconcileEquip()
    --[[
      name: reconcileEquip
      line: 526
      upvalues:
        v30 (copy, index: 1)
        backpack (copy, index: 2)
        v34 (ref,  index: 3)
        localPlayer (copy, index: 4)
        count (ref,  index: 5)
        timestamp (ref,  index: 6)
        enforceWant (copy, index: 7)
        toolInSlot (copy, index: 8)
        v39 (copy, index: 9)
        v38 (copy, index: 10)
        timestamp3 (ref,  index: 11)
        v29 (ref,  index: 12)
        timestamp2 (ref,  index: 13)
        send (copy, index: 14)
    ]]
    local char = v30.char
    local hum = v30.hum

    if not char or not hum or hum.Health <= 0 then
        return
    end

    local equipAck
    local v173
    local instance = backpack()

    if v34 and v34.Parent ~= char and v34.Parent ~= instance then
        v34 = nil
    end

    local equipAck2 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck2) ~= "number" then
        equipAck = 0
    else
        equipAck = equipAck2
    end

    if equipAck < count and os.clock() - timestamp < 4 then
        enforceWant()
        return
    end

    local equipSlot = localPlayer:GetAttribute("EquipSlot")

    if type(equipSlot) == "number" and 0 < equipSlot then
        v173 = toolInSlot(equipSlot)
    else
        v173 = nil
    end

    if v173 then
        if v34 ~= v173 then
            if v34 ~= nil then
                v39.adopted += 1
            end

            v34 = v173
            local v177 = v38[v173] or count
            v38[v173] = v177
        end

        enforceWant()

        return
    end

    if v34 and 2 < os.clock() - timestamp3 then
        timestamp3 = os.clock()
        v39.reasked += 1
        local v178 = v34
        v34 = v178
        count += 1
        v38[v178] = count
        timestamp = os.clock()
        v39.requests += 1
        enforceWant()
        local v179 = v34

        if v179 and v29 then
            timestamp2 = os.clock()
            send("Equip", {tool = v179, seq = count})
        end
    end
end

local isBusy = false

local function queueReconcile()
    --[[
      name: queueReconcile
      line: 560
      upvalues:
        isBusy (ref,  index: 1)
        reconcileEquip (copy, index: 2)
        refreshEquipped (copy, index: 3)
    ]]
    if isBusy then
        return
    end

    isBusy = true

    task.defer(
        function()
            --[[
              line: 565
              upvalues:
                isBusy (ref,  index: 1)
                reconcileEquip (copy, index: 2)
                refreshEquipped (copy, index: 3)
            ]]
            isBusy = false
            reconcileEquip()
            refreshEquipped()
        end
    )
end

local function onToolAdded(a183)
    --[[
      name: onToolAdded
      line: 576
      upvalues:
        v34 (ref,  index: 1)
        v30 (copy, index: 2)
        v39 (copy, index: 3)
        isBusy (ref,  index: 4)
        reconcileEquip (copy, index: 5)
        refreshEquipped (copy, index: 6)
    ]]
    if a183 ~= v34 and a183.Parent == v30.char then
        local v184 = a183 ~= nil and a183:IsA("Tool") and type(a183:GetAttribute("WeaponId")) == "string"
        if v184 then
            v39.stale += 1

            if not isBusy then
                isBusy = true

                task.defer(
                    function()
                        --[[
                          line: 565
                          upvalues:
                            isBusy (ref,  index: 1)
                            reconcileEquip (copy, index: 2)
                            refreshEquipped (copy, index: 3)
                        ]]
                        isBusy = false
                        reconcileEquip()
                        refreshEquipped()
                    end
                )
            end
        end
    end
end

function v27.Equip(key)
    --[[
      name: Equip
      line: 586
      upvalues:
        v30 (copy, index: 1)
        backpack (copy, index: 2)
        v34 (ref,  index: 3)
        count (ref,  index: 4)
        v38 (copy, index: 5)
        timestamp (ref,  index: 6)
        v39 (copy, index: 7)
        enforceWant (copy, index: 8)
        v29 (ref,  index: 9)
        timestamp2 (ref,  index: 10)
        send (copy, index: 11)
        refreshEquipped (copy, index: 12)
    ]]
    local char = v30.char
    local hum = v30.hum

    if key and char and hum and not (hum.Health <= 0) then
        local v188 = key ~= nil and key:IsA("Tool") and type(key:GetAttribute("WeaponId")) == "string"
        if v188 then
            local instance = backpack()

            if key.Parent ~= char and key.Parent ~= instance then
                return false
            end

            if key == v34 then
                if key.Parent == char then
                    return true
                end
            end

            v34 = key
            count += 1
            v38[key] = count
            timestamp = os.clock()
            v39.requests += 1
            enforceWant()
            local v190 = v34

            if v190 and v29 then
                timestamp2 = os.clock()
                send("Equip", {tool = v190, seq = count})
            end

            refreshEquipped()

            return true
        end
    end

    return false
end

function v27.Wanted()
    --[[
      name: Wanted
      line: 604
      upvalues:
        v34 (ref, index: 1)
    ]]
    return v34
end

local function onCharacter(char: Model?)
    --[[
      name: onCharacter
      line: 608
      upvalues:
        v30 (copy, index: 1)
        applySpeed (copy, index: 2)
        v34 (ref,  index: 3)
        Util (copy, index: 4)
        Combat (copy, index: 5)
        v29 (ref,  index: 6)
        v39 (copy, index: 7)
        isBusy (ref,  index: 8)
        reconcileEquip (copy, index: 9)
        refreshEquipped (copy, index: 10)
        Hud (copy, index: 11)
        Touch (copy, index: 12)
    ]]
    for _, conn in v30.conns do
        conn:Disconnect()
    end

    table.clear(v30.conns)

    if const handler = v30.handler then
        v30.handler = nil
        pcall(
            function()
                --[[
                  line: 351
                  upvalues:
                    handler (copy, index: 1)
                ]]
                handler:Unequip()
            end
        )
    end

    table.clear(v30.pressed)
    table.clear(v30.speed)
    applySpeed()
    v30.char = char
    v34 = nil
    v30.tool = nil
    v30.lastSpeed = -1
    v30.killStreak = 0
    local humanoid = char:WaitForChild("Humanoid", 10)
    local instance = char:WaitForChild("HumanoidRootPart", 10)

    if not humanoid or not instance then
        return
    end

    v30.hum = humanoid
    v30.root = instance
    local animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 5)
    v30.animator = if animator and animator:IsA("Animator") then animator else nil

    if v30.animator then
        task.spawn(Util.Preload, v30.animator)
    end

    table.insert(
        v30.conns,
        char.ChildAdded:Connect(
            function(child: Instance)
                --[[
                  line: 634
                  upvalues:
                    Combat (copy, index: 1)
                    char (copy, index: 2)
                    v29 (ref,  index: 3)
                    v34 (ref,  index: 4)
                    v30 (copy, index: 5)
                    v39 (copy, index: 6)
                    isBusy (ref,  index: 7)
                    reconcileEquip (copy, index: 8)
                    refreshEquipped (copy, index: 9)
                ]]
                if child:IsA("Tool") then
                    Combat.BindOffHand(child, char)

                    if v29 then
                        local v200 = child ~= nil
                            and child:IsA("Tool")
                            and type(child:GetAttribute("WeaponId")) == "string"

                        if v200 and child ~= v34 and child.Parent == v30.char then
                            local v201 = child ~= nil
                                and child:IsA("Tool")
                                and type(child:GetAttribute("WeaponId")) == "string"
                            if v201 then
                                v39.stale += 1

                                if not isBusy then
                                    isBusy = true

                                    task.defer(
                                        function()
                                            --[[
                                              line: 565
                                              upvalues:
                                                isBusy (ref,  index: 1)
                                                reconcileEquip (copy, index: 2)
                                                refreshEquipped (copy, index: 3)
                                            ]]
                                            isBusy = false
                                            reconcileEquip()
                                            refreshEquipped()
                                        end
                                    )
                                end
                            end
                        end
                    end

                    task.defer(refreshEquipped)
                end
            end
        )
    )

    table.insert(
        v30.conns,
        char.ChildRemoved:Connect(
            function(child: Instance)
                --[[
                  line: 643
                  upvalues:
                    v34 (ref,  index: 1)
                    isBusy (ref,  index: 2)
                    reconcileEquip (copy, index: 3)
                    refreshEquipped (copy, index: 4)
                ]]
                if child:IsA("Tool") then
                    if child == v34 and not isBusy then
                        isBusy = true

                        task.defer(
                            function()
                                --[[
                                  line: 565
                                  upvalues:
                                    isBusy (ref,  index: 1)
                                    reconcileEquip (copy, index: 2)
                                    refreshEquipped (copy, index: 3)
                                ]]
                                isBusy = false
                                reconcileEquip()
                                refreshEquipped()
                            end
                        )
                    end

                    task.defer(refreshEquipped)
                end
            end
        )
    )

    table.insert(
        v30.conns,
        humanoid.Died:Connect(
            function()
                --[[
                  line: 651
                  upvalues:
                    v30 (copy, index: 1)
                    applySpeed (copy, index: 2)
                    Hud (copy, index: 3)
                    Touch (copy, index: 4)
                ]]
                if const handler = v30.handler then
                    v30.handler = nil
                    pcall(
                        function()
                            --[[
                              line: 351
                              upvalues:
                                handler (copy, index: 1)
                            ]]
                            handler:Unequip()
                        end
                    )
                end

                table.clear(v30.pressed)
                table.clear(v30.speed)
                applySpeed()
                Hud.SetStyle("Dot")
                Hud.SetPips(0, 0)
                Hud.SetArc(nil)
                Touch.SetWeapon(nil)
            end
        )
    )

    applySpeed()
    instance = char:FindFirstChildOfClass("Tool")

    if instance and v29 then
        local v204 = instance ~= nil and instance:IsA("Tool") and type(instance:GetAttribute("WeaponId")) == "string"

        if v204 and instance ~= v34 and instance.Parent == v30.char then
            local v205 = instance ~= nil
                and instance:IsA("Tool")
                and type(instance:GetAttribute("WeaponId")) == "string"
            if v205 then
                v39.stale += 1

                if not isBusy then
                    isBusy = true

                    task.defer(
                        function()
                            --[[
                              line: 565
                              upvalues:
                                isBusy (ref,  index: 1)
                                reconcileEquip (copy, index: 2)
                                refreshEquipped (copy, index: 3)
                            ]]
                            isBusy = false
                            reconcileEquip()
                            refreshEquipped()
                        end
                    )
                end
            end
        end
    end

    refreshEquipped()
end

local combatDrawToken = nil

local function drawTool(combatDrawSlot, combatDrawToken)
    --[[
      name: drawTool
      line: 673
      upvalues:
        v30 (copy, index: 1)
        backpack (copy, index: 2)
    ]]
    local child
    local v211 = {v30.char, (backpack())}

    for _, v213 in v211 do
        if v213 then
            for _, child2 in v213:GetChildren() do
                local v216 = child2 ~= nil and child2:IsA("Tool") and type(child2:GetAttribute("WeaponId")) == "string"
                local slotIndex, v218
                local child3
                local v220, v221, v222, v223 = false, false, false, false

                if v216 and child2:GetAttribute("DrawToken") == combatDrawToken then
                    if type(combatDrawSlot) ~= "string" then
                        v220 = true
                    elseif child2:GetAttribute("Slot") == combatDrawSlot then
                        v221 = true
                    else
                        v220 = true
                    end
                end

                if v220 then
                    if type(combatDrawSlot) ~= "number" then
                        child3 = child2
                        v222 = true
                    elseif child2:GetAttribute("SlotIndex") ~= combatDrawSlot then
                        child3 = child2
                        v222 = true
                    else
                        v221 = true
                    end
                end

                if v221 then
                    return child2
                end

                if v222 then
                    slotIndex = child3:GetAttribute("SlotIndex")
                    v218 = child
                    v218 = v218 and child:GetAttribute("SlotIndex")

                    if child then
                        if type(slotIndex) == "number" and type(v218) == "number" and slotIndex < v218 then
                            v223 = true
                        end
                    else
                        v223 = true
                    end
                end

                if v223 then
                    child = child2
                end
            end
        end
    end

    return child
end

local function autoDraw()
    --[[
      name: autoDraw
      line: 698
      upvalues:
        localPlayer (copy, index: 1)
        combatDrawToken (ref,  index: 2)
        v30 (copy, index: 3)
        count (ref,  index: 4)
        timestamp (ref,  index: 5)
        v34 (ref,  index: 6)
        v38 (copy, index: 7)
        v39 (copy, index: 8)
        enforceWant (copy, index: 9)
        v29 (ref,  index: 10)
        timestamp2 (ref,  index: 11)
        send (copy, index: 12)
        drawTool (copy, index: 13)
        v27 (copy, index: 14)
    ]]
    local combatDrawToken2 = localPlayer:GetAttribute("CombatDrawToken")

    if type(combatDrawToken2) ~= "number" or combatDrawToken2 == combatDrawToken then
        return
    end

    combatDrawToken = combatDrawToken2

    task.spawn(
        function()
            --[[
              line: 704
              upvalues:
                localPlayer (copy, index: 1)
                combatDrawToken2 (copy, index: 2)
                v30 (copy, index: 3)
                count (ref,  index: 4)
                timestamp (ref,  index: 5)
                v34 (ref,  index: 6)
                v38 (copy, index: 7)
                v39 (copy, index: 8)
                enforceWant (copy, index: 9)
                v29 (ref,  index: 10)
                timestamp2 (ref,  index: 11)
                send (copy, index: 12)
                drawTool (copy, index: 13)
                v27 (copy, index: 14)
            ]]
            local timestamp3 = os.clock()
            local timestamp4 = -math.huge

            while os.clock() - timestamp3 < 10 do
                if localPlayer:GetAttribute("CombatDrawToken") ~= combatDrawToken2 then
                    return
                end

                local combatDrawSlot = localPlayer:GetAttribute("CombatDrawSlot")

                if combatDrawSlot == 0 then
                    return
                end

                local char = v30.char
                local hum = v30.hum

                if char
                    and hum
                    and 0 < hum.Health
                    and char == localPlayer.Character
                    and char:IsDescendantOf(workspace)
                then
                    local tool = char:FindFirstChildOfClass("Tool")
                    local v232 = false

                    if tool ~= nil then
                        v232 = tool ~= nil and tool:IsA("Tool") and type(tool:GetAttribute("WeaponId")) == "string"
                        v232 = v232 and tool:GetAttribute("DrawToken") == combatDrawToken2
                    end

                    if v232 then
                        local v233 = false
                        local equipAck = localPlayer:GetAttribute("EquipAck")

                        if type(equipAck) ~= "number" then
                            equipAck = 0
                        end

                        if equipAck < count then
                            v233 = os.clock() - timestamp < 4
                        end

                        if not v233 then
                            local equipSlot = localPlayer:GetAttribute("EquipSlot")

                            if type(equipSlot) == "number" then
                                if 0 < equipSlot then
                                    return
                                end
                            end

                            if 0.5 < os.clock() - timestamp4 then
                                local timestamp5 = os.clock()
                                v34 = tool
                                count += 1
                                v38[tool] = count
                                timestamp = os.clock()
                                v39.requests += 1
                                enforceWant()

                                if const v237 = v34 then
                                    if v29 then
                                        timestamp2 = os.clock()
                                        send("Equip", {tool = v237, seq = count})
                                        timestamp4 = timestamp5
                                    else
                                        timestamp4 = timestamp5
                                    end
                                else
                                    timestamp4 = timestamp5
                                end
                            end
                        end
                    end

                    if not v232 then
                        if type(combatDrawSlot) ~= "number" and type(combatDrawSlot) ~= "string" then
                            combatDrawSlot = 1
                        end

                        if const v238 = drawTool(combatDrawSlot, combatDrawToken2) then
                            v27.Equip(v238)
                        end
                    end
                end

                task.wait(0.1)
            end
        end
    )
end

local v239 = {Attack = "Primary", Aim = "Secondary", Reload = "Reload"}

local function mapInput(a241)
    --[[
      name: mapInput
      line: 746
      upvalues:
        Keybinds (copy, index: 1)
        v239 (copy, index: 2)
    ]]
    local v242

    for _, v244 in Keybinds.PadActionsOf(a241) do
        v242 = v239[v244]

        if v242 then
            return v242
        end
    end

    local userInputType = a241.UserInputType

    if userInputType ~= Enum.UserInputType.Keyboard
        and userInputType ~= Enum.UserInputType.MouseButton1
        and userInputType ~= Enum.UserInputType.MouseButton2
    then
        if userInputType ~= Enum.UserInputType.MouseButton3 then
            return nil
        end
    end

    return if const v246 = Keybinds.ActionOf(a241) then v239[v246] else nil
end

local v247 = {n = 0, last = ""}

local function handlerInput(a249, a250)
    --[[
      name: handlerInput
      line: 767
      upvalues:
        v30 (copy, index: 1)
        v247 (copy, index: 2)
    ]]
    local handler = v30.handler
    if not handler then
        return
    end

    v247.n += 1
    local v252 = a250 and "+" or "-"
    v247.last = a249 .. v252
    local success, result = pcall(
        function()
            --[[
              line: 774
              upvalues:
                handler (copy, index: 1)
                a249 (copy, index: 2)
                a250 (copy, index: 3)
            ]]
            handler:Input(a249, a250)
        end
    )
    if not success then
        warn("[Combat] input error:", result)
    end
end

local function onInputBegan(a256, a257)
    --[[
      name: onInputBegan
      line: 782
      upvalues:
        mapInput (copy, index: 1)
        v30 (copy, index: 2)
        Util (copy, index: 3)
        Keybinds (copy, index: 4)
        handlerInput (copy, index: 5)
    ]]
    if a257 then
        return
    end

    local v258 = mapInput(a256)

    if v258
        and v30.handler
        and v30.hum ~= nil
        and 0 < v30.hum.Health
        and v30.char ~= nil
        and (v30.char.Parent ~= nil)
        and not Util.IsMouseUnlocked()
        and (not Keybinds.PadBlocked() or not (0 < #Keybinds.PadActionsOf(a256)))
    then
        v30.pressed[v258] = true
        handlerInput(v258, true)
    end
end

local function onInputEnded(a260, a261)
    --[[
      name: onInputEnded
      line: 797
      upvalues:
        mapInput (copy, index: 1)
        v30 (copy, index: 2)
        handlerInput (copy, index: 3)
    ]]
    local v262 = mapInput(a260)

    if not v262 or not v30.pressed[v262] then
        return
    end

    v30.pressed[v262] = nil
    handlerInput(v262, false)
end

local function dispatch(key, a265)
    --[[
      name: dispatch
      line: 807
      upvalues:
        InputStats (ref,  index: 1)
        v30 (copy, index: 2)
        Util (copy, index: 3)
        handlerInput (copy, index: 4)
    ]]
    local v266 = false

    if InputStats then
        InputStats.Caller(8192)
    end

    if a265 then
        if v30.handler then
            if v30.hum ~= nil
                and 0 < v30.hum.Health
                and v30.char ~= nil
                and (v30.char.Parent ~= nil)
                and not Util.IsMouseUnlocked()
            then
                v30.pressed[key] = true
            else
                v266 = true
            end
        else
            v266 = true
        end
    else
        if not v30.pressed[key] then
            return
        end

        v30.pressed[key] = nil
    end

    if v266 then
        return
    end

    handlerInput(key, a265)
end

v27.Dispatch = dispatch
local v267 = false

local function interrupt()
    --[[
      name: interrupt
      line: 830
      upvalues:
        v267 (ref,  index: 1)
        v30 (copy, index: 2)
    ]]
    if v267 then
        return
    end

    local handler = v30.handler

    if handler and type(handler.Interrupt) == "function" then
        pcall(
            function()
                --[[
                  line: 836
                  upvalues:
                    handler (copy, index: 1)
                ]]
                handler:Interrupt()
            end
        )
    end
end

local function releaseHeld()
    --[[
      name: releaseHeld
      line: 849
      upvalues:
        v30 (copy, index: 1)
        v267 (ref,  index: 2)
        handlerInput (copy, index: 3)
    ]]
    if next(v30.pressed) == nil then
        return
    end

    if not v267 then
        local handler = v30.handler

        if handler and type(handler.Interrupt) == "function" then
            pcall(
                function()
                    --[[
                      line: 836
                      upvalues:
                        handler (copy, index: 1)
                    ]]
                    handler:Interrupt()
                end
            )
        end
    end

    for _, v273 in {"Primary", "Secondary", "Reload"} do
        if v30.pressed[v273] then
            v30.pressed[v273] = nil
            handlerInput(v273, false)
        end
    end

    table.clear(v30.pressed)
end

local timestamp4 = 0

local function onHitConfirm(a276)
    --[[
      name: onHitConfirm
      line: 867
      upvalues:
        Util (copy, index: 1)
        Hud (copy, index: 2)
        Effects (copy, index: 3)
        Combat (copy, index: 4)
        v30 (copy, index: 5)
        nameOf (copy, index: 6)
        Loc (copy, index: 7)
        Presentation (copy, index: 8)
        timestamp4 (ref,  index: 9)
    ]]
    if type(a276) ~= "table" then
        return
    end

    local position

    if typeof(a276.position) ~= "Vector3" then
        position = nil
    else
        position = a276.position
    end

    local number = tonumber(a276.amount) or 0
    local v279 = a276.headshot == true or a276.crit == true
    local victim = a276.victim
    local number2 = tonumber(a276.armor) or 0

    if a276.armorBroken then
        Util.Sound("Shield_Break")
    end

    if position and 0 < number then
        local v282 = a276.dot and "dot"
            or a276.killed and "kill"
            or v279 and "crit"
            or a276.blocked and "blocked"
            or 0 < number2 and (number - number2 < 0.5 and "armor" or "health")
            or "health"
        local v283 = if a276.dot then nil else a276.headshot and "HEADSHOT"
            or a276.crit and "BACKSTAB"
            or a276.blocked and "BLOCKED"
            or a276.armorBroken and "ARMOR BROKEN"
            or nil
        Hud.DamageNumber(position, number, v282, victim, v283)
    end

    if a276.dot then
        return
    end

    local v284 = Effects.ConsumePrediction(victim)
    local timestamp = os.clock()
    local v286 = Combat.Kind(a276.weaponId)
    local isMelee = Combat.IsMelee(v286)

    if a276.killed then
        Hud.Hitmarker("kill")
        local sound = Util.Sound
        local v289 = a276.headshot and "Kill_Confirm_Headshot" or "Kill_Confirm"
        sound(v289)
        v30.killStreak = not (timestamp - v30.lastKillAt <= 4) and 1 or v30.killStreak + 1
        v30.lastKillAt = timestamp
        local v291 = if const text = nameOf(victim) then string.upper(text) else nil

        if not (2 <= v30.killStreak) then
            local killBanner = Hud.KillBanner
            local v293 = not v291 and "ELIMINATED" or `ELIMINATED {v291}`
            local v294 = if a276.headshot then Loc.T("HEADSHOT") else nil
            killBanner(v293, v294)
        else
            local v295
            local v296 = v30.killStreak ~= 2 and "TRIPLE ELIMINATION" or "DOUBLE ELIMINATION"

            if v291 and a276.headshot then
                v295 = `{v291} · {(Loc.T("HEADSHOT"))}`
            else
                v295 = v291 or (if a276.headshot then Loc.T("HEADSHOT") else nil)
            end

            Hud.KillBanner(v296, v295)
        end

        Util.Shake(0.35, 0.18)
    else
        local hitmarker = Hud.Hitmarker
        local v298 = v279 and "crit" or "hit"
        hitmarker(v298)

        if a276.headshot then
            Util.Sound("Hitmarker_Headshot")
        elseif a276.crit then
            local sound = Util.Sound
            local weaponId = a276.weaponId
            sound((Presentation.For(weaponId, v286).critSound or "Hitmarker_Crit"))
        elseif 0.06 < timestamp - timestamp4 then
            timestamp4 = timestamp
            local sound = Util.Sound
            local v302 = isMelee and "Hitmarker" or "Hitmarker_Ranged"
            sound(v302)
        end
    end

    if position and isMelee and not v284 then
        local weaponId = a276.weaponId
        local v304 = Presentation.For(weaponId, v286)
        local sound = Util.Sound
        local hitSound = v304.hitSound or "Hit_Melee"
        sound(hitSound, position)
    end
end

local function onDamageTaken(a308)
    --[[
      name: onDamageTaken
      line: 938
      upvalues:
        Hud (copy, index: 1)
        RankFx (copy, index: 2)
        Util (copy, index: 3)
        v267 (ref,  index: 4)
        v30 (copy, index: 5)
        emitView (copy, index: 6)
        Guard (copy, index: 7)
    ]]
    if type(a308) ~= "table" then
        return
    end

    local number = tonumber(a308.amount) or 0
    local fromPosition = a308.fromPosition

    if a308.damageType == "Burn" then
        Hud.Hurt(0.2, Color3.fromRGB(255, 120, 40))
        return
    end

    if a308.damageType == "World" or a308.weaponId == "ring" then
        Hud.Hurt(0.25, Color3.fromRGB(255, 110, 40))
        return
    end

    if a308.damageType == "Sting" then
        Hud.Hurt(0.18, Color3.fromRGB(220, 160, 40))
        RankFx.Stung()
        Util.Sound("Damage_Receive", nil, {Volume = 0.6, PlaybackSpeed = 1.18})

        if a308.interrupted then
            if not v267 then
                local handler = v30.handler

                if handler and type(handler.Interrupt) == "function" then
                    pcall(
                        function()
                            --[[
                              line: 836
                              upvalues:
                                handler (copy, index: 1)
                            ]]
                            handler:Interrupt()
                        end
                    )
                end
            end

            Hud.Toast("INTERRUPTED", Color3.fromRGB(255, 150, 90), 0.9)
        end

        return
    end

    if typeof(fromPosition) == "Vector3" then
        Hud.DamageFrom(fromPosition, 40 <= number)
    end

    local number2 = tonumber(a308.armor) or 0

    if not v267 then
        emitView("Hurt", {amount = number, blocked = a308.blocked == true})
    end

    if a308.interrupted then
        if not v267 then
            local handler = v30.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 836
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Interrupt()
                    end
                )
            end
        end

        Hud.Toast("INTERRUPTED", Color3.fromRGB(255, 150, 90), 0.9)
    end

    if a308.armorBroken then
        Util.Sound("Shield_Break")
        Hud.Toast("ARMOR BROKEN", Color3.fromRGB(200, 210, 225), 1.1)
    end

    if a308.guardBroken then
        if not v267 then
            local handler = v30.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 836
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Interrupt()
                    end
                )
            end
        end

        Util.Sound("Shield_Break")
        Hud.Toast("SHIELD BROKEN", Color3.fromRGB(110, 190, 255), 1.3)
    end

    if a308.blocked then
        Hud.Hurt(math.min(0.35, number / 60), Color3.fromRGB(110, 190, 255))
        Hud.BlockPulse()

        if not v267 then
            Guard.Impact(v30.char, true)
        end
    elseif 0 < number2 and number - number2 < 0.5 then
        Hud.Hurt(math.min(0.3, number / 70), Color3.fromRGB(170, 185, 205))
        Util.Shake(math.clamp(number / 70, 0.15, 0.6), 0.2)
        Util.Sound("Impact_Metal")
    else
        local v315
        Hud.Hurt(number / 35, nil)
        Util.Shake(math.clamp(number / 45, 0.2, 1.1), 0.28)
        Util.Recoil(math.clamp(number / 12, 0.5, 4), (math.random() - 0.5) * 3)
        local sound = Util.Sound

        if not (30 <= number) then
            v315 = "Damage_Receive"
        else
            v315 = "Damage_Receive_Heavy"
        end

        sound(v315)
    end

    if type(a308.stagger) == "number" and 0 < a308.stagger then
        if not v267 then
            local handler = v30.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 836
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Interrupt()
                    end
                )
            end
        end

        Hud.Toast("STAGGERED", Color3.fromRGB(255, 170, 90), a308.stagger + 0.2)
    end

    if a308.damageType == "Trap" then
        if not v267 then
            local handler = v30.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 836
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Interrupt()
                    end
                )
            end
        end

        Hud.Toast("TRAPPED!", Color3.fromRGB(255, 120, 90), 1.4)
    end
end

local v319 = {}
local v320 = {}

task.spawn(
    function()
        --[[
          line: 1015
          upvalues:
            v319 (copy, index: 1)
            v320 (copy, index: 2)
        ]]
        while true do
            task.wait(10)

            for v321 in v319 do
                if not v321.Parent then
                    v319[v321] = nil
                end
            end

            for v322 in v320 do
                if not v322.Parent then
                    v320[v322] = nil
                end
            end
        end
    end
)

local function onCombatFX(a324, a325)
    --[[
      name: onCombatFX
      line: 1031
      upvalues:
        v30 (copy, index: 1)
        Effects (copy, index: 2)
        Combat (copy, index: 3)
        Presentation (copy, index: 4)
        Util (copy, index: 5)
        Quality (copy, index: 6)
        Poses (copy, index: 7)
        v319 (copy, index: 8)
        Hud (copy, index: 9)
        RankFx (copy, index: 10)
        v267 (ref,  index: 11)
        emitView (copy, index: 12)
        Guard (copy, index: 13)
        SkinFx (copy, index: 14)
        v320 (copy, index: 15)
        v39 (copy, index: 16)
        v34 (ref,  index: 17)
        localPlayer (copy, index: 18)
        count (ref,  index: 19)
        timestamp (ref,  index: 20)
        v38 (copy, index: 21)
        enforceWant (copy, index: 22)
        v29 (ref,  index: 23)
        timestamp2 (ref,  index: 24)
        send (copy, index: 25)
    ]]
    repeat
        if type(a324) ~= "string" or type(a325) ~= "table" then
            return
        end

        do
            local char = v30.char

            if a324 == "Swing" then
                do
                    local v327

                    do
                        local attacker = a325.attacker

                        if typeof(attacker) == "Instance" then
                            if attacker:IsA("Player") then
                                v327 = attacker.Character
                            else
                                v327 = if attacker:IsA("Model") then attacker else nil
                            end
                        else
                            v327 = nil
                        end
                    end

                    if not v327 or v327 == char then
                        return
                    end

                    do
                        local v329
                        local v330

                        if typeof(v327) == "Instance" then
                            if v327:IsA("Player") then
                                v329 = v327.Character
                            else
                                v329 = if v327:IsA("Model") then v327 else nil
                            end
                        else
                            v329 = nil
                        end

                        local humanoidRootPart = v329 and v329:FindFirstChild("HumanoidRootPart")
                        local v332 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil

                        do
                            local v333

                            do
                                local v334, v335 = false, false

                                if v332 then
                                    do
                                        local position = v332.Position
                                        v333 = false

                                        if position ~= nil then
                                            local v337 = Effects.CamDistance(position)
                                            v333 = Effects.NEAR < v337
                                        end
                                    end

                                    v334 = true
                                else
                                    v335 = true
                                end

                                if v334 and v333 then
                                    v335 = true
                                end

                                if v335 then
                                    return
                                end
                            end
                        end

                        local v338 = Combat.Kind(a325.weaponId) or "Fists"
                        local weaponId = a325.weaponId

                        do
                            local v340 = Presentation.For(weaponId, v338)

                            if a325.heavy ~= true then
                                if a325.lunge ~= true then
                                    v330 = v340.swingSound
                                else
                                    v330 = v340.lungeSound or v340.swingSound
                                end
                            else
                                v330 = v340.heavySound or v340.swingSound
                            end

                            Util.Sound(v330 or "Swing_Sword", v332)

                            if v340.trail and 0 < v340.trail and Quality.layers then
                                do
                                    do
                                        local trail = Effects.Trail
                                        local tool = v327 and v327:FindFirstChildOfClass("Tool") or nil
                                        trail(tool, v340.trail)
                                    end
                                end
                            end

                            if not v340.noSlash then
                                Effects.Slash(v327, (tonumber(a325.step) or 1), a325.heavy == true, v340.slashColor)

                                if a325.heavy == true then
                                    Effects.GroundScuff(v332.Position + (v332.CFrame.LookVector * 4) - Vector3.new(0, 2.799999952316284, 0))
                                    return
                                end
                            end
                        end
                    end
                end
            elseif a324 == "Projectile" then
                do
                    local v343

                    do
                        local shooter = a325.shooter

                        if typeof(shooter) == "Instance" then
                            if shooter:IsA("Player") then
                                v343 = shooter.Character
                            else
                                v343 = if shooter:IsA("Model") then shooter else nil
                            end
                        else
                            v343 = nil
                        end
                    end

                    do
                        do
                            local v345

                            do
                                local v346, v347, v348, v349 = false, false, false, false

                                if v343 and v343 == char and a325.deflected ~= true then
                                    return
                                end

                                if typeof(a325.origin) ~= "Vector3"
                                    or typeof(a325.velocity) ~= "Vector3"
                                    or type(a325.key) ~= "string"
                                then
                                    return
                                end

                                do
                                    local number = tonumber(a325.gravity) or 0

                                    if const number2 = tonumber(a325.pellets) then
                                        if not (1 < number2) then
                                            v346 = true
                                        else
                                            local velocity = a325.velocity
                                            Effects.Pellets(a325.key, a325.kind, a325.origin, velocity.Unit, velocity.Magnitude, number, number2, (tonumber(a325.spread)
                                                or 6), (tonumber(a325.seed) or 0), v343)
                                        end
                                    else
                                        v346 = true
                                    end

                                    if v346 then
                                        Effects.Projectile(a325.key, a325.kind, a325.origin, a325.velocity, number, v343)
                                    end
                                end

                                local v353 = Combat.Kind(a325.weaponId)
                                local weaponId = a325.weaponId

                                do
                                    local v355 = Presentation.For(weaponId, v353 or "Bow")
                                    local origin = a325.origin
                                    local v357 = false

                                    if origin ~= nil then
                                        local v358 = Effects.CamDistance(origin)
                                        v357 = Effects.NEAR < v358
                                    end

                                    do
                                        local v359 = not v357
                                        if v359 then
                                            if v355.flash then
                                                v347 = true
                                            elseif v355.puff then
                                                v347 = true
                                            end
                                        end

                                        if v347 then
                                            local muzzle = Effects.Muzzle
                                            local cframe = CFrame.lookAt(a325.origin, a325.origin + a325.velocity)
                                            local v362 = v353 ~= "Pistol"
                                            muzzle(cframe, v362, v355.puff ~= false)
                                        end

                                        if v343 and v355.kick then
                                            Poses.Kick(v343, v355.kick * 5)
                                        end

                                        do
                                            local timestamp3 = os.clock()
                                            local v364 = v343 or workspace

                                            if 0.08 < timestamp3 - (v319[v364] or 0) then
                                                v319[v364] = timestamp3
                                                v345 = v355.fireSound

                                                if not v345 then
                                                    v345 = v355.throwSound
                                                    v345 = v345 or "Bow_Release"
                                                end

                                                v348 = true
                                            end
                                        end

                                        if v348 then
                                            if v359 then
                                                v349 = true
                                            elseif v355.flash then
                                                v349 = true
                                            end
                                        end
                                    end
                                end

                                if v349 then
                                    Util.Sound(v345, a325.origin)
                                    return
                                end
                            end
                        end
                    end
                end
            else
                if a324 == "ProjectileHit" then
                    Effects.ResolveProjectile(a325)
                    return
                end

                if a324 == "Explosion" then
                    if typeof(a325.position) == "Vector3" then
                        Effects.Explosion(a325.position, (tonumber(a325.radius) or 10), tonumber(a325.zoneRadius), (tonumber(a325.zoneTime)))
                        return
                    end
                elseif a324 == "Smoke" then
                    if typeof(a325.position) == "Vector3" then
                        do
                            local number = tonumber(a325.duration) or 7
                            Effects.SmokeCloud(a325.position, (tonumber(a325.radius) or 13), number)

                            if a325.hiss == true then
                                do
                                    local smokeHiss = Instance.new("Part")
                                    smokeHiss.Name = "SmokeHiss"
                                    smokeHiss.Anchored = true
                                    smokeHiss.CanCollide = false
                                    smokeHiss.CanQuery = false
                                    smokeHiss.CanTouch = false
                                    smokeHiss.Transparency = 1
                                    smokeHiss.Size = Vector3.new(1, 1, 1)
                                    smokeHiss.CFrame = CFrame.new(a325.position)
                                    smokeHiss.Parent = workspace
                                    local v367 = Util.Loop("Smoke_Hiss_Loop", smokeHiss)

                                    task.delay(
                                        number,
                                        function()
                                            --[[
                                              line: 1116
                                              upvalues:
                                                v367 (copy, index: 1)
                                                smokeHiss (copy, index: 2)
                                            ]]
                                            pcall(v367, 1)
                                            task.delay(
                                                1.2,
                                                function()
                                                    --[[
                                                      line: 1118
                                                      upvalues:
                                                        smokeHiss (copy, index: 1)
                                                    ]]
                                                    smokeHiss:Destroy()
                                                end
                                            )
                                        end
                                    )
                                end

                                return
                            end
                        end
                    end
                elseif a324 == "Horn" then
                    do
                        local v368
                        local position

                        do
                            local attacker = a325.attacker

                            if typeof(attacker) == "Instance" then
                                if attacker:IsA("Player") then
                                    v368 = attacker.Character
                                else
                                    v368 = if attacker:IsA("Model") then attacker else nil
                                end
                            else
                                v368 = nil
                            end
                        end

                        if typeof(a325.position) ~= "Vector3" then
                            position = nil
                        else
                            position = a325.position
                        end

                        if not position then
                            return
                        end

                        Util.Sound("War_Horn", position)
                        Effects.HornBlast(position)

                        if v368 ~= nil and (v368 == char or Util.IsTeammate(v368)) then
                            if type(a325.enemies) == "table" then
                                for _, enemy in a325.enemies do
                                    do
                                        local v373

                                        if typeof(enemy) == "Instance" then
                                            if enemy:IsA("Player") then
                                                v373 = enemy.Character
                                            else
                                                v373 = if enemy:IsA("Model") then enemy else nil
                                            end
                                        else
                                            v373 = nil
                                        end

                                        if v373 then
                                            Effects.Reveal(v373, (tonumber(a325.reveal) or 3))
                                        end
                                    end
                                end
                            end

                            if Util.InMatch() then
                                Hud.Toast("TRIBE RALLIED", Color3.fromRGB(226, 190, 110), 1.6)
                                return
                            end

                            return
                        end

                        if v368 ~= nil and char ~= nil and Util.IsEnemy(v368) then
                            Hud.DamageFrom(position, true, Color3.fromRGB(240, 180, 70), (tonumber(a325.reveal) or 3))
                            Hud.Toast("ENEMY HORN", Color3.fromRGB(240, 180, 70), 1.6)

                            return
                        end
                    end
                elseif a324 == "Chakram" then
                    do
                        local v374

                        do
                            local shooter = a325.shooter

                            if typeof(shooter) == "Instance" then
                                if shooter:IsA("Player") then
                                    v374 = shooter.Character
                                else
                                    v374 = if shooter:IsA("Model") then shooter else nil
                                end
                            else
                                v374 = nil
                            end
                        end

                        if v374 == char
                            or typeof(a325.origin) ~= "Vector3"
                            or typeof(a325.dir) ~= "Vector3"
                            or type(a325.key) ~= "string"
                        then
                            return
                        end

                        do
                            Effects.Chakram(a325.key, a325.origin, a325.dir, (tonumber(a325.speed) or 110), (tonumber(a325.range)
                                or 45), (tonumber(a325.catch) or 4.5), v374)
                            local origin = a325.origin
                            local v377 = origin ~= nil and Effects.NEAR < Effects.CamDistance(origin)
                            if not v377 then
                                Util.Sound("Knife_Throw", a325.origin)
                                return
                            end
                        end
                    end
                elseif a324 == "ChakramTurn" then
                    if type(a325.key) == "string" and typeof(a325.position) == "Vector3" then
                        Effects.ChakramTurn(a325.key, a325.position)
                        return
                    end
                elseif a324 == "ChakramEnd" then
                    if type(a325.key) == "string" then
                        do
                            local position

                            do
                                local chakramEnd = Effects.ChakramEnd
                                local key = a325.key
                                local caught = a325.caught == true

                                if typeof(a325.position) ~= "Vector3" then
                                    position = nil
                                else
                                    position = a325.position
                                end

                                chakramEnd(key, caught, position)

                                return
                            end
                        end
                    end
                elseif a324 == "FirePatch" then
                    if typeof(a325.position) == "Vector3" then
                        Effects.FirePatch(a325.position, (tonumber(a325.radius) or 3.5), (tonumber(a325.duration)
                            or 1.5))
                        return
                    end
                elseif a324 == "Wall" then
                    if typeof(a325.position) == "Vector3" then
                        Effects.Wall(a325.position, tostring(a325.op), (tonumber(a325.width) or 6), (tonumber(a325.height)
                            or 5))
                        return
                    end
                elseif a324 == "HealPool" then
                    if typeof(a325.position) == "Vector3" then
                        Effects.HealPool(a325.position, (tonumber(a325.radius) or 10), (tonumber(a325.duration) or 3))
                        return
                    end
                else
                    if a324 == "Caltrops" then
                        Effects.Caltrops(a325)
                        return
                    end

                    if a324 ~= "CaltropsEnd" then
                        if a324 == "Swarm" then
                            RankFx.Swarm(a325)
                            return
                        end

                        if a324 == "SwarmTarget" then
                            RankFx.SwarmTarget(a325)
                            return
                        end

                        if a324 == "SwarmSync" then
                            RankFx.SwarmSync(a325)
                            return
                        end

                        if a324 == "SwarmEnd" then
                            RankFx.SwarmEnd(a325)
                            return
                        end

                        if a324 == "HatchetDrop" then
                            RankFx.HatchetDrop(a325)
                            return
                        end

                        if a324 == "HatchetEnd" then
                            RankFx.HatchetEnd(a325)
                            return
                        end

                        if a324 == "ParryStart" then
                            RankFx.ParryStart(a325)
                            return
                        end

                        if a324 == "Parry" then
                            local v382

                            do
                                local v383
                                RankFx.Parried(a325)

                                do
                                    local target = a325.target

                                    if typeof(target) == "Instance" then
                                        if target:IsA("Player") then
                                            v382 = target.Character
                                        else
                                            v382 = if target:IsA("Model") then target else nil
                                        end
                                    else
                                        v382 = nil
                                    end
                                end

                                do
                                    local attacker = a325.attacker

                                    if typeof(attacker) == "Instance" then
                                        if attacker:IsA("Player") then
                                            v383 = attacker.Character
                                        else
                                            v383 = if attacker:IsA("Model") then attacker else nil
                                        end
                                    else
                                        v383 = nil
                                    end
                                end

                                if v382 ~= nil and v382 == char and not v267 then
                                    do
                                        Hud.Flash(Color3.fromRGB(150, 196, 236), 0.5, 0.25)

                                        do
                                            local toast = Hud.Toast
                                            local v387 = a325.ranged and "DEFLECTED" or "PARRIED"
                                            toast(v387, Color3.fromRGB(170, 214, 245), 0.9)
                                            Util.Shake(0.25, 0.12)
                                        end

                                        emitView("Parried", {ranged = a325.ranged == true})

                                        do
                                            local handler = v30.handler

                                            if not handler or type(handler.ParryUsed) ~= "function" then
                                                return
                                            end

                                            pcall(
                                                function()
                                                    --[[
                                                      line: 1217
                                                      upvalues:
                                                        handler (copy, index: 1)
                                                    ]]
                                                    handler:ParryUsed()
                                                end
                                            )

                                            return
                                        end
                                    end
                                end

                                if v383 ~= nil and v383 == char and not v267 then
                                    if not a325.staggered then
                                        Hud.Toast("PARRIED", Color3.fromRGB(255, 170, 90), 0.9)
                                        return
                                    end

                                    if not v267 then
                                        do
                                            local handler = v30.handler

                                            if handler and type(handler.Interrupt) == "function" then
                                                pcall(
                                                    function()
                                                        --[[
                                                          line: 836
                                                          upvalues:
                                                            handler (copy, index: 1)
                                                        ]]
                                                        handler:Interrupt()
                                                    end
                                                )
                                            end
                                        end
                                    end

                                    Hud.Toast("PARRIED · STAGGERED", Color3.fromRGB(255, 170, 90), (tonumber(a325.stagger)
                                        or 0.5) + 0.3)
                                    Util.Shake(0.4, 0.18)

                                    return
                                end
                            end
                        elseif a324 == "TrapSnap" then
                            if typeof(a325.position) == "Vector3" then
                                Effects.TrapSnap(a325.position)
                                return
                            end
                        elseif a324 == "Hit" then
                            do
                                local v390
                                local position
                                local v392

                                do
                                    local target = a325.target

                                    if typeof(target) == "Instance" then
                                        if target:IsA("Player") then
                                            v390 = target.Character
                                        else
                                            v390 = if target:IsA("Model") then target else nil
                                        end
                                    else
                                        v390 = nil
                                    end
                                end

                                if typeof(a325.position) ~= "Vector3" then
                                    position = nil
                                else
                                    position = a325.position
                                end

                                do
                                    local attacker = a325.attacker

                                    if typeof(attacker) == "Instance" then
                                        if attacker:IsA("Player") then
                                            v392 = attacker.Character
                                        else
                                            v392 = if attacker:IsA("Model") then attacker else nil
                                        end
                                    else
                                        v392 = nil
                                    end
                                end

                                if (v392 == nil or v392 ~= char) and (v390 == nil or v390 ~= char) then
                                    do
                                        local v395 = position ~= nil
                                            and Effects.NEAR < Effects.CamDistance(position)
                                        if v395 then
                                            return
                                        end
                                    end
                                end

                                if a325.damageType ~= "Burn" and v390 ~= char then
                                    do
                                        do
                                            local hitFlash = Effects.HitFlash
                                            local v397 = if a325.blocked then Color3.fromRGB(110, 190, 255) else nil
                                            hitFlash(v390, v397)
                                        end
                                    end
                                end

                                if position and a325.damageType ~= "Burn" then
                                    local unit

                                    if typeof(a325.source) ~= "Vector3"
                                        or not (0.1 < (position - a325.source).Magnitude)
                                    then
                                        unit = nil
                                    else
                                        unit = (position - a325.source).Unit
                                    end

                                    do
                                        local v399 = a325.blocked and "blocked"
                                            or a325.headshot and "headshot"
                                            or a325.crit and "headshot"
                                            or "health"
                                        Effects.CharacterImpact(position, unit, ((a325.headshot == true)
                                            or (a325.killed == true)), v399)
                                    end
                                end

                                if a325.blocked and v390 and v390 ~= char then
                                    Guard.Impact(v390, false)

                                    if a325.guardBroken and position then
                                        Util.Sound("Shield_Break", position)
                                    end
                                end

                                if position and a325.armor then
                                    Effects.ArmorHit(position, a325.armorBroken == true)
                                end

                                if position and v392 ~= char and v390 ~= char and a325.damageType == "Melee" then
                                    do
                                        local v400 = Combat.Kind(a325.weaponId) or "Sword"
                                        local weaponId = a325.weaponId
                                        local v402 = Presentation.For(weaponId, v400)
                                        Util.Sound((v402.hitSound or "Hit_Melee"), position)
                                    end

                                    return
                                end
                            end
                        elseif a324 == "Death" then
                            if typeof(a325.position) == "Vector3" then
                                do
                                    local v403
                                    local weaponId

                                    do
                                        local killer = a325.killer

                                        if typeof(killer) == "Instance" then
                                            if killer:IsA("Player") then
                                                v403 = killer.Character
                                            else
                                                v403 = if killer:IsA("Model") then killer else nil
                                            end
                                        else
                                            v403 = nil
                                        end
                                    end

                                    do
                                        local death = Effects.Death
                                        local position = a325.position
                                        local v408 = v403 == char and char ~= nil

                                        if type(a325.weaponId) ~= "string" then
                                            weaponId = nil
                                        else
                                            weaponId = a325.weaponId
                                        end

                                        death(position, v408, weaponId, a325.headshot == true)

                                        if type(a325.skinFx) == "string" then
                                            do
                                                local v409

                                                do
                                                    local v410 = if v267 then a325.skinFxOwn == true else char ~= nil
                                                        and v403 == char

                                                    do
                                                        local play = SkinFx.Play
                                                        local skinFx = a325.skinFx
                                                        local v413 = {position = a325.position}
                                                        local target = a325.target

                                                        if typeof(target) == "Instance" then
                                                            if target:IsA("Player") then
                                                                v409 = target.Character
                                                            else
                                                                v409 = if target:IsA("Model") then target else nil
                                                            end
                                                        else
                                                            v409 = nil
                                                        end

                                                        v413.victim = v409
                                                        v413.killer = v403
                                                        v413.own = v410
                                                        play(skinFx, v413)

                                                        return
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            if a324 == "Heal" then
                                do
                                    local v415
                                    local v416

                                    do
                                        local target = a325.target

                                        if typeof(target) == "Instance" then
                                            if target:IsA("Player") then
                                                v415 = target.Character
                                            else
                                                v415 = if target:IsA("Model") then target else nil
                                            end
                                        else
                                            v415 = nil
                                        end
                                    end

                                    if typeof(v415) == "Instance" then
                                        if v415:IsA("Player") then
                                            v416 = v415.Character
                                        else
                                            v416 = if v415:IsA("Model") then v415 else nil
                                        end
                                    else
                                        v416 = nil
                                    end

                                    do
                                        local humanoidRootPart = v416 and v416:FindFirstChild("HumanoidRootPart")
                                        local v419 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                        local v420

                                        do
                                            local v421, v422 = false, false

                                            if v415 ~= char then
                                                if v419 then
                                                    do
                                                        local position = v419.Position
                                                        v420 = false

                                                        if position ~= nil then
                                                            local v424 = Effects.CamDistance(position)
                                                            v420 = Effects.NEAR < v424
                                                        end
                                                    end

                                                    v421 = true
                                                else
                                                    v422 = true
                                                end
                                            end

                                            if v421 and v420 then
                                                v422 = true
                                            end

                                            if v422 then
                                                return
                                            end
                                        end
                                    end

                                    Effects.Heal(v415, (tonumber(a325.duration) or 3))

                                    return
                                end
                            end

                            if a324 == "Status" then
                                do
                                    local v425
                                    local v426

                                    do
                                        local target = a325.target

                                        if typeof(target) == "Instance" then
                                            if target:IsA("Player") then
                                                v425 = target.Character
                                            else
                                                v425 = if target:IsA("Model") then target else nil
                                            end
                                        else
                                            v425 = nil
                                        end
                                    end

                                    if typeof(v425) == "Instance" then
                                        if v425:IsA("Player") then
                                            v426 = v425.Character
                                        else
                                            v426 = if v425:IsA("Model") then v425 else nil
                                        end
                                    else
                                        v426 = nil
                                    end

                                    do
                                        local humanoidRootPart = v426 and v426:FindFirstChild("HumanoidRootPart")
                                        local v429 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil

                                        if v425 ~= char then
                                            if not v429 then
                                                break
                                            end

                                            do
                                                local position = v429.Position
                                                local v431 = position ~= nil
                                                    and Effects.NEAR < Effects.CamDistance(position)
                                                if v431 then
                                                    break
                                                end
                                            end
                                        end
                                    end

                                    if a325.status == "Caltrops" then
                                        if v425 and v425:IsA("Model") then
                                            Effects.CaltropStep(v425)
                                        end

                                        if v425 == char then
                                            Hud.Toast("CALTROPS", Color3.fromRGB(214, 180, 140), 0.9)
                                        end

                                        return
                                    end

                                    Effects.Status(v425, a325.status, (tonumber(a325.duration) or 1))

                                    if v425 == char and a325.status == "Burn" then
                                        Hud.Toast("BURNING", Color3.fromRGB(255, 140, 60), 1)
                                        return
                                    end

                                    if v425 == char and a325.status == "Snare" then
                                        Hud.Toast("SNARED", Color3.fromRGB(226, 196, 140), 1.2)
                                        return
                                    end
                                end
                            elseif a324 == "Charge" then
                                do
                                    local v432

                                    do
                                        local attacker = a325.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v432 = attacker.Character
                                            else
                                                v432 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v432 = nil
                                        end
                                    end

                                    if v432 and v432 ~= char and a325.on then
                                        local v434

                                        if typeof(v432) == "Instance" then
                                            if v432:IsA("Player") then
                                                v434 = v432.Character
                                            else
                                                v434 = if v432:IsA("Model") then v432 else nil
                                            end
                                        else
                                            v434 = nil
                                        end

                                        local humanoidRootPart = v434 and v434:FindFirstChild("HumanoidRootPart")
                                        local v436 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                        local v437 = Combat.Kind(a325.weaponId)
                                        local weaponId = a325.weaponId

                                        do
                                            local v439 = Presentation.For(weaponId, v437)

                                            if a325.kind == "Draw" then
                                                Util.Sound((v439.drawSound or "Bow_Draw"), v436)
                                                return
                                            end

                                            if a325.kind == "Heavy" or a325.kind == "Lunge" then
                                                Util.Sound((v439.chargeSound or "Charge_Up"), v436)
                                                return
                                            end

                                            if a325.kind == "Throw" then
                                                Util.Sound((v439.windupSound or "Throw_Windup"), v436)
                                                return
                                            end
                                        end
                                    end
                                end
                            elseif a324 == "Reload" then
                                do
                                    local v440

                                    do
                                        local attacker = a325.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v440 = attacker.Character
                                            else
                                                v440 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v440 = nil
                                        end
                                    end

                                    if v440 and v440 ~= char then
                                        do
                                            local v442 = Combat.Kind(a325.weaponId) or "Crossbow"
                                            local weaponId = a325.weaponId
                                            local v444 = Presentation.For(weaponId, v442)

                                            task.delay(
                                                0.5,
                                                function()
                                                    --[[
                                                      line: 1324
                                                      upvalues:
                                                        Util (copy, index: 1)
                                                        v444 (copy, index: 2)
                                                        v440 (copy, index: 3)
                                                    ]]
                                                    local v445
                                                    local sound = Util.Sound
                                                    local reloadSound = v444.reloadSound or "Crossbow_Reload"

                                                    if typeof(v440) == "Instance" then
                                                        if v440:IsA("Player") then
                                                            v445 = v440.Character
                                                        else
                                                            v445 = if v440:IsA("Model") then v440 else nil
                                                        end
                                                    else
                                                        v445 = nil
                                                    end

                                                    local humanoidRootPart = v445
                                                        and v445:FindFirstChild("HumanoidRootPart")
                                                    local v449 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound(reloadSound, v449)
                                                end
                                            )
                                        end

                                        return
                                    end
                                end
                            elseif a324 == "Block" then
                                do
                                    local v450

                                    do
                                        local attacker = a325.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v450 = attacker.Character
                                            else
                                                v450 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v450 = nil
                                        end
                                    end

                                    if v450 and v450 ~= char and a325.on then
                                        do
                                            local timestamp4 = os.clock()

                                            if 0.5 <= timestamp4 - (v320[v450] or -math.huge) then
                                                local v453
                                                v320[v450] = timestamp4

                                                do
                                                    local sound = Util.Sound

                                                    if typeof(v450) == "Instance" then
                                                        if v450:IsA("Player") then
                                                            v453 = v450.Character
                                                        else
                                                            v453 = if v450:IsA("Model") then v450 else nil
                                                        end
                                                    else
                                                        v453 = nil
                                                    end

                                                    local humanoidRootPart = v453
                                                        and v453:FindFirstChild("HumanoidRootPart")
                                                    local v456 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound("Block_Up", v456)

                                                    return
                                                end
                                            end
                                        end
                                    end
                                end
                            elseif a324 == "Use" then
                                do
                                    local v457

                                    do
                                        local attacker = a325.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v457 = attacker.Character
                                            else
                                                v457 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v457 = nil
                                        end
                                    end

                                    if v457 and v457 ~= char then
                                        do
                                            local v459
                                            local v460 = Combat.Kind(a325.weaponId) or "Herbs"
                                            local weaponId = a325.weaponId
                                            local v462 = Presentation.For(weaponId, v460)

                                            if v460 == "Trap" and not Util.IsTeammate(v457) then
                                                return
                                            end

                                            do
                                                local sound = Util.Sound
                                                local useSound = v462.useSound or "Bandage_Wrap"

                                                if typeof(a325.position) ~= "Vector3" then
                                                    local v465

                                                    if typeof(v457) == "Instance" then
                                                        if v457:IsA("Player") then
                                                            v465 = v457.Character
                                                        else
                                                            v465 = if v457:IsA("Model") then v457 else nil
                                                        end
                                                    else
                                                        v465 = nil
                                                    end

                                                    do
                                                        local humanoidRootPart = v465
                                                            and v465:FindFirstChild("HumanoidRootPart")
                                                        v459 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    end
                                                else
                                                    v459 = a325.position
                                                end

                                                sound(useSound, v459)

                                                return
                                            end
                                        end
                                    end
                                end
                            elseif a324 == "Equip" then
                                do
                                    local v467

                                    do
                                        local attacker = a325.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v467 = attacker.Character
                                            else
                                                v467 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v467 = nil
                                        end
                                    end

                                    if v467 and v467 ~= char then
                                        local v469
                                        local v470 = Combat.Kind(a325.weaponId) or "Sword"
                                        local weaponId = a325.weaponId
                                        local v472 = Presentation.For(weaponId, v470)

                                        do
                                            local sound = Util.Sound
                                            local equip = v472.equip or "Equip_Item"

                                            if typeof(v467) == "Instance" then
                                                if v467:IsA("Player") then
                                                    v469 = v467.Character
                                                else
                                                    v469 = if v467:IsA("Model") then v467 else nil
                                                end
                                            else
                                                v469 = nil
                                            end

                                            local humanoidRootPart = v469 and v469:FindFirstChild("HumanoidRootPart")
                                            local v476 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                            sound(equip, v476, {Volume = 0.7})

                                            return
                                        end
                                    end
                                end
                            elseif a324 == "Denied" then
                                if a325.reason == "NotEquipped" then
                                    v39.denied += 1

                                    do
                                        local v477 = v34

                                        if v477 and v477.Parent == v30.char then
                                            local equipAck

                                            do
                                                local equipAck2 = localPlayer:GetAttribute("EquipAck")

                                                if type(equipAck2) ~= "number" then
                                                    equipAck = 0
                                                else
                                                    equipAck = equipAck2
                                                end
                                            end

                                            if not (equipAck < count) or not (os.clock() - timestamp < 4) then
                                                v34 = v477
                                                count += 1
                                                v38[v477] = count
                                                timestamp = os.clock()
                                                v39.requests += 1
                                                enforceWant()

                                                local v480 = v34

                                                if v480 and v29 then
                                                    timestamp2 = os.clock()
                                                    send("Equip", {tool = v480, seq = count})
                                                end
                                            end
                                        end
                                    end

                                    return
                                end

                                do
                                    local handler = v30.handler

                                    if handler and type(handler.OnDenied) == "function" then
                                        handler:OnDenied(a325.reason)
                                        return
                                    end
                                end

                                if a325.reason == "NoCharges" then
                                    Hud.Toast("NONE LEFT THIS ROUND", Color3.fromRGB(255, 120, 90))
                                end
                            end
                        end
                    else
                        do
                            if const number = tonumber(a325.id) then
                                Effects.CaltropsEnd(number)
                                return
                            end
                        end
                    end
                end
            end
        end

        return
    until true
end

function v27.Start()
    --[[
      name: Start
      line: 1374
      upvalues:
        SkinFx (copy, index: 1)
        Net (copy, index: 2)
        v29 (ref,  index: 3)
        v30 (copy, index: 4)
        Hud (copy, index: 5)
        Guard (copy, index: 6)
        Poses (copy, index: 7)
        World (copy, index: 8)
        Slosh (copy, index: 9)
        Quality (copy, index: 10)
        Touch (copy, index: 11)
        dispatch (copy, index: 12)
        onHitConfirm (copy, index: 13)
        onDamageTaken (copy, index: 14)
        onCombatFX (copy, index: 15)
        Metrics (copy, index: 16)
        Util (copy, index: 17)
        players (copy, index: 18)
        localPlayer (copy, index: 19)
        Combat (copy, index: 20)
        Presentation (copy, index: 21)
        Keybinds (copy, index: 22)
        onInputBegan (copy, index: 23)
        onInputEnded (copy, index: 24)
        userInputService (copy, index: 25)
        releaseHeld (copy, index: 26)
        runService (copy, index: 27)
        count (ref,  index: 28)
        timestamp (ref,  index: 29)
        isBusy (ref,  index: 30)
        reconcileEquip (copy, index: 31)
        refreshEquipped (copy, index: 32)
        timestamp2 (ref,  index: 33)
        v34 (ref,  index: 34)
        v39 (copy, index: 35)
        send (copy, index: 36)
        queueReconcile (copy, index: 37)
        copyDecoy (copy, index: 38)
        v267 (ref,  index: 39)
        onCharacter (copy, index: 40)
        autoDraw (copy, index: 41)
        combatDrawToken (ref,  index: 42)
        v38 (copy, index: 43)
        enforceWant (copy, index: 44)
        drawTool (copy, index: 45)
        v27 (copy, index: 46)
        InputStats (ref,  index: 47)
        v25 (copy, index: 48)
        setSpeed (copy, index: 49)
    ]]
    task.delay(
        6,
        function()
            --[[
              line: 1376
              upvalues:
                SkinFx (copy, index: 1)
            ]]
            SkinFx.Preload(nil)
        end
    )
    local v483 = false
    local fx2 = nil
    local v485 = Net.UnreliableEvent("CombatFXU")

    v485.OnClientEvent:Connect(
        function(a486, a487)
            --[[
              line: 1384
              upvalues:
                v483 (ref, index: 1)
                fx2 (ref, index: 2)
            ]]
            if v483 and fx2 then
                fx2(a486, a487)
            end
        end
    )

    v29 = Net.Event("WeaponAction")
    local v488 = Net.Event("HitConfirm")
    local v489 = Net.Event("DamageTaken")
    local v490 = Net.Event("CombatFX")
    v30.shotId = math.floor((workspace:GetServerTimeNow() % 1e+05) * 10)
    Hud.Init()
    Guard.Init()
    Poses.Init()
    World.Init()
    Slosh.Init()
    Quality.Start()
    Touch.Start(dispatch)

    v488.OnClientEvent:Connect(
        function(a491)
            --[[
              line: 1404
              upvalues:
                onHitConfirm (copy, index: 1)
            ]]
            local success, result = pcall(onHitConfirm, a491)
            if not success then
                warn("[Combat] HitConfirm error:", result)
            end
        end
    )

    v489.OnClientEvent:Connect(
        function(a494)
            --[[
              line: 1410
              upvalues:
                onDamageTaken (copy, index: 1)
            ]]
            local success, result = pcall(onDamageTaken, a494)
            if not success then
                warn("[Combat] DamageTaken error:", result)
            end
        end
    )

    local function fx(a498, a499)
        --[[
          name: fx
          line: 1416
          upvalues:
            onCombatFX (copy, index: 1)
            Metrics (copy, index: 2)
        ]]
        local v500
        local timestamp = os.clock()
        local success, result = pcall(onCombatFX, a498, a499)
        local addFx = Metrics.AddFx
        local elapsedTime = os.clock() - timestamp

        if type(a498) ~= "string" then
            v500 = nil
        else
            v500 = a498
        end

        addFx(elapsedTime, v500)

        if not success then
            warn("[Combat] CombatFX error:", a498, result)
        end
    end

    v490.OnClientEvent:Connect(fx)
    fx2 = fx
    v483 = true
    local v506 = Net.Event("AnimRelay")
    Util.SetAnimRelay(v506)

    v506.OnClientEvent:Connect(
        function(a507, a508, a509, a510, a511, a512)
            --[[
              line: 1432
              upvalues:
                v30 (copy, index: 1)
                Util (copy, index: 2)
            ]]
            if typeof(a507) ~= "Instance" or not a507:IsA("Model") or a507 == v30.char or type(a509) ~= "string" then
                return
            end

            local humanoid = a507:FindFirstChildOfClass("Humanoid")
            local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")

            if not animator or not a507:IsDescendantOf(workspace) then
                return
            end

            local v515

            if type(a510) ~= "number" then
                v515 = 1
            else
                v515 = a510
            end

            if a508 == "Play" then
                Util.PlayAnim(animator, a509, v515, tonumber(a511), (tonumber(a512)))
                return
            end

            if a508 == "Hold" then
                Util.PlayHold(animator, a509, v515)
                return
            end

            if a508 == "Stop" then
                Util.StopAnim(animator, a509, (tonumber(a511)))
            end
        end
    )

    local v516 = {}

    task.spawn(
        function()
            --[[
              line: 1453
              upvalues:
                players (copy, index: 1)
                localPlayer (copy, index: 2)
                Combat (copy, index: 3)
                Presentation (copy, index: 4)
                v516 (copy, index: 5)
                Util (copy, index: 6)
            ]]
            local vector3

            while true do
                task.wait(0.5)
                vector3 = if const camera = workspace.CurrentCamera then camera.CFrame.Position else Vector3.new(0, 0, 0)

                for _, player in players:GetPlayers() do
                    local character = player.Character

                    if player ~= localPlayer then
                        if not character then
                            continue
                        end

                        local instance
                        local tool
                        local hold
                        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                        local humanoid = character:FindFirstChildOfClass("Humanoid")
                        local humanoid2 = humanoid

                        if humanoid2 then
                            instance = humanoid:FindFirstChildOfClass("Animator")
                        else
                            instance = humanoid2
                        end

                        if not humanoidRootPart then
                            continue
                        end

                        if not humanoidRootPart:IsA("BasePart") then
                            continue
                        end

                        if not instance then
                            continue
                        end

                        if 160 < (humanoidRootPart.Position - vector3).Magnitude then
                            continue
                        end

                        if character then
                            tool = character:FindFirstChildOfClass("Tool")
                            tool = tool or nil
                        else
                            tool = nil
                        end

                        local weaponId = tool and tool:GetAttribute("WeaponId")

                        if type(weaponId) == "string" then
                            if not (0 < humanoid.Health) then
                                hold = nil
                            else
                                local v529 = Combat.Kind(weaponId)
                                hold = Presentation.For(weaponId, v529).hold
                            end
                        else
                            hold = nil
                        end

                        local v530 = false
                        local v531 = v516[character]

                        if v531 and v531 ~= hold then
                            Util.StopAnim(instance, v531, 0.15)
                            v516[character] = nil
                        end

                        if hold then
                            local track = Util.GetTrack(instance, hold)

                            if track and not track.IsPlaying then
                                Util.PlayAnim(instance, hold, 1, 0.2)
                            end

                            v530 = true
                        end

                        if v530 then
                            v516[character] = hold
                        end
                    end
                end

                for v533 in v516 do
                    if not v533.Parent then
                        v516[v533] = nil
                    end
                end
            end
        end
    )

    Keybinds.OnInput("Began", onInputBegan)
    Keybinds.OnInput("Ended", onInputEnded)
    userInputService.WindowFocusReleased:Connect(releaseHeld)
    local v534 = 0

    runService.Heartbeat:Connect(
        function()
            --[[
              line: 1499
              upvalues:
                count (ref,  index: 1)
                localPlayer (copy, index: 2)
                v534 (ref,  index: 3)
                timestamp (ref,  index: 4)
                isBusy (ref,  index: 5)
                reconcileEquip (copy, index: 6)
                refreshEquipped (copy, index: 7)
                timestamp2 (ref,  index: 8)
                v34 (ref,  index: 9)
                v30 (copy, index: 10)
                v39 (copy, index: 11)
                v29 (ref,  index: 12)
                send (copy, index: 13)
            ]]
            if count ~= 0 then
                local equipAck
                local equipAck2 = localPlayer:GetAttribute("EquipAck")

                if type(equipAck2) ~= "number" then
                    equipAck = 0
                else
                    equipAck = equipAck2
                end

                if not (count <= equipAck) and v534 ~= count then
                    local timestamp3 = os.clock()

                    if not (4 <= timestamp3 - timestamp) then
                        if 1 <= timestamp3 - timestamp2
                            and v34
                            and v30.hum ~= nil
                            and 0 < v30.hum.Health
                            and v30.char ~= nil
                            and (v30.char.Parent ~= nil)
                        then
                            v39.resent += 1
                            local v538 = v34

                            if v538 and v29 then
                                timestamp2 = os.clock()
                                send("Equip", {tool = v538, seq = count})
                            end
                        end
                    else
                        v534 = count

                        if not isBusy then
                            isBusy = true

                            task.defer(
                                function()
                                    --[[
                                      line: 565
                                      upvalues:
                                        isBusy (ref,  index: 1)
                                        reconcileEquip (copy, index: 2)
                                        refreshEquipped (copy, index: 3)
                                    ]]
                                    isBusy = false
                                    reconcileEquip()
                                    refreshEquipped()
                                end
                            )
                        end
                    end
                end
            end
        end
    )

    for _, attribute in {"EquipAck", "EquipSlot"} do
        localPlayer:GetAttributeChangedSignal(attribute):Connect(queueReconcile)
    end

    local v541 = false

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 1517
              upvalues:
                copyDecoy (copy, index: 1)
                v267 (ref,  index: 2)
                v30 (copy, index: 3)
                Util (copy, index: 4)
                v541 (ref,  index: 5)
                Hud (copy, index: 6)
                localPlayer (copy, index: 7)
                Touch (copy, index: 8)
            ]]
            local v543
            copyDecoy()

            if v267 then
                return
            end

            local handler = v30.handler

            if handler
                and v30.hum ~= nil
                and 0 < v30.hum.Health
                and v30.char ~= nil
                and v30.char.Parent ~= nil
            then
                local success, result = pcall(
                    function()
                        --[[
                          line: 1526
                          upvalues:
                            handler (copy, index: 1)
                            deltaTime (copy, index: 2)
                        ]]
                        handler:Update(deltaTime)
                    end
                )
                if not success then
                    warn("[Combat] update error:", result)
                end
            end

            local v547 = not Util.CanAct()

            if v547 ~= v541 then
                v541 = v547
                Hud.SetFrozen(v547)

                if v547 and not v267 then
                    local handler2 = v30.handler

                    if handler2 and type(handler2.Interrupt) == "function" then
                        pcall(
                            function()
                                --[[
                                  line: 836
                                  upvalues:
                                    handler2 (copy, index: 1)
                                ]]
                                handler2:Interrupt()
                            end
                        )
                    end
                end
            end

            local combatMode = localPlayer:GetAttribute("CombatMode")

            if combatMode ~= nil then
                v543 = combatMode == true
            else
                v543 = localPlayer:GetAttribute("State") == "Match"
            end

            local v550 = not Util.IsMouseUnlocked() and localPlayer:GetAttribute("MenuOpen") ~= true
            local setVisible = Hud.SetVisible
            local v552 = v550
                and v30.hum ~= nil
                and 0 < v30.hum.Health
                and v30.char ~= nil
                and v30.char.Parent ~= nil
                and v543
            setVisible(v552)
            Touch.SetVisible(v550 and v543)
        end
    )

    localPlayer.CharacterAdded:Connect(onCharacter)

    if localPlayer.Character then
        task.spawn(onCharacter, localPlayer.Character)
    end

    localPlayer:GetAttributeChangedSignal("CombatDrawToken"):Connect(autoDraw)
    local combatDrawToken2 = localPlayer:GetAttribute("CombatDrawToken")

    if type(combatDrawToken2) == "number" and combatDrawToken2 ~= combatDrawToken then
        combatDrawToken = combatDrawToken2

        task.spawn(
            function()
                --[[
                  line: 704
                  upvalues:
                    localPlayer (copy, index: 1)
                    combatDrawToken2 (copy, index: 2)
                    v30 (copy, index: 3)
                    count (ref,  index: 4)
                    timestamp (ref,  index: 5)
                    v34 (ref,  index: 6)
                    v38 (copy, index: 7)
                    v39 (copy, index: 8)
                    enforceWant (copy, index: 9)
                    v29 (ref,  index: 10)
                    timestamp2 (ref,  index: 11)
                    send (copy, index: 12)
                    drawTool (copy, index: 13)
                    v27 (copy, index: 14)
                ]]
                local timestamp3 = os.clock()
                local timestamp4 = -math.huge

                while os.clock() - timestamp3 < 10 do
                    if localPlayer:GetAttribute("CombatDrawToken") ~= combatDrawToken2 then
                        return
                    end

                    local combatDrawSlot = localPlayer:GetAttribute("CombatDrawSlot")

                    if combatDrawSlot == 0 then
                        return
                    end

                    local char = v30.char
                    local hum = v30.hum

                    if char
                        and hum
                        and 0 < hum.Health
                        and char == localPlayer.Character
                        and char:IsDescendantOf(workspace)
                    then
                        local tool = char:FindFirstChildOfClass("Tool")
                        local v560 = false

                        if tool ~= nil then
                            v560 = tool ~= nil and tool:IsA("Tool") and type(tool:GetAttribute("WeaponId")) == "string"
                            v560 = v560 and tool:GetAttribute("DrawToken") == combatDrawToken2
                        end

                        if v560 then
                            local v561 = false
                            local equipAck = localPlayer:GetAttribute("EquipAck")

                            if type(equipAck) ~= "number" then
                                equipAck = 0
                            end

                            if equipAck < count then
                                v561 = os.clock() - timestamp < 4
                            end

                            if not v561 then
                                local equipSlot = localPlayer:GetAttribute("EquipSlot")

                                if type(equipSlot) == "number" then
                                    if 0 < equipSlot then
                                        return
                                    end
                                end

                                if 0.5 < os.clock() - timestamp4 then
                                    local timestamp5 = os.clock()
                                    v34 = tool
                                    count += 1
                                    v38[tool] = count
                                    timestamp = os.clock()
                                    v39.requests += 1
                                    enforceWant()

                                    if const v565 = v34 then
                                        if v29 then
                                            timestamp2 = os.clock()
                                            send("Equip", {tool = v565, seq = count})
                                            timestamp4 = timestamp5
                                        else
                                            timestamp4 = timestamp5
                                        end
                                    else
                                        timestamp4 = timestamp5
                                    end
                                end
                            end
                        end

                        if not v560 then
                            if type(combatDrawSlot) ~= "number" and type(combatDrawSlot) ~= "string" then
                                combatDrawSlot = 1
                            end

                            if const v566 = drawTool(combatDrawSlot, combatDrawToken2) then
                                v27.Equip(v566)
                            end
                        end
                    end

                    task.wait(0.1)
                end
            end
        )
    end

    for _, attribute in {"CombatMode", "State"} do
        localPlayer:GetAttributeChangedSignal(attribute):Connect(
            function()
                --[[
                  line: 1556
                  upvalues:
                    refreshEquipped (copy, index: 1)
                ]]
                task.defer(refreshEquipped)
            end
        )
    end

    task.spawn(
        function()
            --[[
              line: 1562
              upvalues:
                localPlayer (copy, index: 1)
                InputStats (ref,  index: 2)
                Util (copy, index: 3)
                v27 (copy, index: 4)
                v25 (copy, index: 5)
                setSpeed (copy, index: 6)
            ]]
            local core = localPlayer:WaitForChild("PlayerScripts"):WaitForChild("Core", 30)
            local inputStats = core and core:WaitForChild("InputStats", 30)

            if inputStats and inputStats:IsA("ModuleScript") then
                local inputStats2 = inputStats
                local InputStats2 = require(inputStats2)
                InputStats = InputStats2
                InputStats2.Watch(Util, 512)
                InputStats2.Watch(v27, 1024)

                for _, v574 in v25 do
                    InputStats2.Watch(v574, 1024)
                end

                local probe = InputStats2.PROBE
                InputStats2.Hooked(Util.Recoil, probe.n, 1)
                InputStats2.Hooked(v25.Melee.Detect, probe.t, 1, 2, 3)
                InputStats2.Hooked(Util.AimDirection, probe.v)
                InputStats2.Hooked(setSpeed, probe.s, 1)
                InputStats2.Hooked(Util.RecoilSlow, probe.n, 1)
                InputStats2.Hooked(Util.Shake, probe.n, 1)
                probe.m = setmetatable({lastSwing = os.clock()}, v25.Melee)
                probe.ml = rawget(probe.m, "lastSwing")
            end
        end
    )
end

function v27.PlayFX(a576, a577)
    --[[
      name: PlayFX
      line: 1590
      upvalues:
        onCombatFX (copy, index: 1)
    ]]
    local success, result = pcall(onCombatFX, a576, a577)
    if not success then
        warn("[Combat] replay FX error:", a576, result)
    end
end

function v27.SetReplayHud(replayHud)
    --[[
      name: SetReplayHud
      line: 1600
      upvalues:
        v267 (ref,  index: 1)
        Touch (copy, index: 2)
        dropHandler (copy, index: 3)
        v30 (copy, index: 4)
        refreshEquipped (copy, index: 5)
    ]]
    if v267 == replayHud then
        return
    end

    v267 = replayHud

    if replayHud then
        Touch.SetVisible(false)
        return
    end

    pcall(dropHandler)
    v30.tool = nil
    pcall(refreshEquipped)
end

function v27.ReplayHitConfirm(a581)
    --[[
      name: ReplayHitConfirm
      line: 1614
      upvalues:
        onHitConfirm (copy, index: 1)
    ]]
    local success, result = pcall(onHitConfirm, a581)
    if not success then
        warn("[Combat] replay HitConfirm error:", result)
    end
end

function v27.ReplayDamageTaken(a584)
    --[[
      name: ReplayDamageTaken
      line: 1621
      upvalues:
        onDamageTaken (copy, index: 1)
    ]]
    local success, result = pcall(onDamageTaken, a584)
    if not success then
        warn("[Combat] replay DamageTaken error:", result)
    end
end

function v27.State()
    --[[
      name: State
      line: 1629
      upvalues:
        v34 (ref,  index: 13)
        v30 (copy, index: 14)
        count (ref,  index: 15)
        localPlayer (copy, index: 16)
        timestamp (ref,  index: 17)
        v39 (copy, index: 18)
        v247 (copy, index: 19)
    ]]
    local equipAck
    local equipAck2
    local v589 = v34
    local v590 = v30
    local v591 = {kind = v590.kind, speed = if v590.hum then v590.hum.WalkSpeed else nil}
    v591.shotId = v590.shotId
    v591.tool = v590.tool and v590.tool.Name or nil
    v591.wantSlot = not v589 and 0 or v589:GetAttribute("SlotIndex")
    v591.equipSeq = count
    local equipAck3 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck3) ~= "number" then
        equipAck = 0
    else
        equipAck = equipAck3
    end

    v591.equipAck = equipAck
    local equipAck4 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck4) ~= "number" then
        equipAck2 = 0
    else
        equipAck2 = equipAck4
    end

    local equipPending = equipAck2 < count and os.clock() - timestamp < 4
    v591.equipPending = equipPending
    v591.equipStats = table.clone(v39)
    v591.inputs = v247.n
    v591.lastInput = v247.last

    return v591
end

return v27