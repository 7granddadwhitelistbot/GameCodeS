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
local RankFx = require(script.Parent.RankFx)
local v23 = {Melee = require(script.Parent.Handlers.Melee), Bow = require(script.Parent.Handlers.Bow), Gun = require(script.Parent.Handlers.Gun), Throw = require(script.Parent.Handlers.Throw), Use = require(script.Parent.Handlers.Use)}
local v24 = {Fists = "Melee", Sword = "Melee", Axe = "Melee", Spear = "Melee", Dagger = "Melee", Club = "Melee", Shield = "Melee", Gauntlets = "Melee", Scythe = "Melee", Katana = "Melee", Hatchets = "Melee", Bow = "Bow", Crossbow = "Gun", Musket = "Gun", Pistol = "Gun", Blunderbuss = "Gun", Knives = "Throw", Javelin = "Throw", Sling = "Throw", Bomb = "Throw", Herbs = "Use", Trap = "Use", Horn = "Use"}
local v25 = {}
local localPlayer = players.LocalPlayer
local v27 = nil
local v28 = {char = nil, hum = nil, root = nil, animator = nil, handler = nil, tool = nil, kind = nil, baseSpeed = 1, shotId = 0, lastSpeed = -1, killStreak = 0, lastKillAt = 0, pressed = {}, speed = {}, conns = {}}

local function alive()
    --[[
      name: alive
      line: 112
      upvalues:
        v28 (copy, index: 1)
    ]]
    return v28.hum ~= nil and 0 < v28.hum.Health and v28.char ~= nil and (v28.char.Parent ~= nil)
end

local function combatMode()
    --[[
      name: combatMode
      line: 118
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local combatMode = localPlayer:GetAttribute("CombatMode")
    if combatMode == nil then
        return localPlayer:GetAttribute("State") == "Match"
    end

    return combatMode == true
end

local v32 = nil
local count = 0
local timestamp = 0
local timestamp2 = 0
local v36 = setmetatable({}, {__mode = "k"})
local v37 = {requests = 0, stale = 0, adopted = 0, resent = 0, reasked = 0, denied = 0}
local timestamp3 = -math.huge
local InputStats = nil

local _ = setmetatable(
    {},
    {
        __index = (function(self, key)
            --[[
              name: __index
              line: 154
              upvalues:
                InputStats (ref,  index: 1)
                v28 (copy, index: 2)
            ]]
            if InputStats then
                InputStats.Note(128)
            end

            return v28[key]
        end),
        __newindex = (function(self, key, value)
            --[[
              name: __newindex
              line: 160
              upvalues:
                InputStats (ref,  index: 1)
                v28 (copy, index: 2)
            ]]
            if InputStats then
                InputStats.Note(128)
            end

            v28[key] = value
        end)
    }
)

local v46 = {}
local v47 = {}
local v48 = {shotId = 0, speed = {[v47] = true}}
local v49 = {shotId = 0, speed = {[v47] = true}}
local v50 = {shotId = 0, speed = {[v47] = true}}
local v51 = {shotId = 0, speed = {[v47] = true}}
local v52 = {shotId = 0, speed = {[v47] = true}}
local v53 = {shotId = 0, speed = {[v47] = true}}
local v54 = {shotId = 0, speed = {[v47] = true}}
local v55 = {shotId = 0, speed = {[v47] = true}}
local v56 = {shotId = 0, speed = {[v47] = true}}
local v57 = {shotId = 0, speed = {[v47] = true}}
local v58 = {shotId = 0, speed = {[v47] = true}}
local v59 = {v56, v51, v58, v54, v48, v52, v55, v57, v49, v53, v50}
local v60 = {shotId = 0}

local function copyDecoy()
    --[[
      name: copyDecoy
      line: 195
      upvalues:
        v46 (copy, index: 1)
        v60 (copy, index: 2)
        v28 (copy, index: 3)
        v59 (copy, index: 4)
        v47 (copy, index: 5)
        InputStats (ref,  index: 6)
    ]]
    local v62 = v46.lastSwing ~= v60.lastSwing or v46.holding ~= v60.holding
    local handler = v28.handler
    v46.lastSwing = if handler then rawget(handler, "lastSwing") else nil
    v46.holding = if handler then rawget(handler, "holding") else nil

    for _, v65 in v59 do
        if v65.handler ~= v60.handler or v65.shotId ~= v60.shotId or v65.speed[v47] ~= true then
            v62 = true
            v65.speed[v47] = true
        end

        v65.handler = if handler then v46 else nil
        v65.shotId = v28.shotId
    end

    if v62 and InputStats then
        InputStats.Note(256)
    end

    v60.handler = if handler then v46 else nil
    v60.shotId = v28.shotId
    v60.lastSwing = v46.lastSwing
    v60.holding = v46.holding
end

local function send(a67, a68)
    --[[
      name: send
      line: 217
      upvalues:
        InputStats (ref,  index: 1)
        v36 (copy, index: 2)
        v27 (ref,  index: 3)
    ]]
    if InputStats then
        InputStats.Caller(8192)
    end

    local tool = a68.tool

    if tool and v36[tool] then
        a68.eq = v36[tool]
    end

    a68.ct = os.clock()
    local dir = a68.dir

    if typeof(dir) == "Vector3" then
        a68.q = (dir.X * 3) + (dir.Y * 5) + (dir.Z * 7)
    end

    v27:FireServer(a67, a68)
end

local function nextId()
    --[[
      name: nextId
      line: 237
      upvalues:
        v28 (copy, index: 1)
    ]]
    v28.shotId += 1
    return v28.shotId
end

local v72 = {Aim = "Aim", Draw = "Charge", Throw = "Charge", Charge = "Charge", Block = "Block", Reload = "Reload", Use = "Use"}

local function applySpeed()
    --[[
      name: applySpeed
      line: 248
      upvalues:
        v28 (copy, index: 1)
        v72 (copy, index: 2)
        Simulation (copy, index: 3)
    ]]
    local v74 = {Aim = false, Charge = false, Block = false, Reload = false, Use = false}

    for v75 in v28.speed do
        if const v76 = v72[v75] then
            v74[v76] = true
        end
    end

    for v77, v78 in v74 do
        Simulation.SetInput(v77, v78)
    end
end

local function setSpeed(key, value)
    --[[
      name: setSpeed
      line: 261
      upvalues:
        Util (copy, index: 1)
        v28 (copy, index: 2)
        applySpeed (copy, index: 3)
    ]]
    local v82 = Util.Probe(key, value)
    if v82 ~= nil then
        return v82
    end

    v28.speed[key] = value
    applySpeed()
    return if const v83 = Util.ProbeValues() then v83.k * (value or 1) else nil
end

local v84 = {}

local function emitView(a86, a87)
    --[[
      name: emitView
      line: 277
      upvalues:
        v84 (copy, index: 1)
    ]]
    for _, v89 in v84 do
        local success, result = pcall(v89, a86, a87)
        if not success then
            warn("[Combat] view event listener error:", result)
        end
    end
end

function v25.OnViewEvent(target)
    --[[
      name: OnViewEvent
      line: 287
      upvalues:
        v84 (copy, index: 1)
    ]]
    table.insert(v84, target)
    return function()
        --[[
          line: 289
          upvalues:
            v84 (copy, index: 1)
            target (copy, index: 2)
        ]]
        if const index = table.find(v84, target) then
            table.remove(v84, index)
        end
    end
end

local function presetFor(a95, a96)
    --[[
      name: presetFor
      line: 297
      upvalues:
        Presentation (copy, index: 1)
    ]]
    return Presentation.For(a96, a95)
end

local function modelOf(a98)
    --[[
      name: modelOf
      line: 301
    ]]
    if typeof(a98) ~= "Instance" then
        return nil
    end

    if a98:IsA("Player") then
        return a98.Character
    end

    if a98:IsA("Model") then
        return a98
    end

    return nil
end

local function rootOf(a100)
    --[[
      name: rootOf
      line: 314
    ]]
    local v101

    if typeof(a100) == "Instance" then
        if a100:IsA("Player") then
            v101 = a100.Character
        else
            v101 = if a100:IsA("Model") then a100 else nil
        end
    else
        v101 = nil
    end

    local humanoidRootPart = v101 and v101:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
        return humanoidRootPart
    end

    return nil
end

local function toolOf(a104)
    --[[
      name: toolOf
      line: 320
    ]]
    return a104 and a104:FindFirstChildOfClass("Tool") or nil
end

local function isFar(a106)
    --[[
      name: isFar
      line: 324
      upvalues:
        Effects (copy, index: 1)
    ]]
    return a106 ~= nil and Effects.NEAR < Effects.CamDistance(a106)
end

local function nameOf(character)
    --[[
      name: nameOf
      line: 328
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
      line: 345
      upvalues:
        v28 (copy, index: 1)
        applySpeed (copy, index: 2)
    ]]
    if const handler = v28.handler then
        v28.handler = nil
        pcall(
            function()
                --[[
                  line: 349
                  upvalues:
                    handler (copy, index: 1)
                ]]
                handler:Unequip()
            end
        )
    end

    table.clear(v28.pressed)
    table.clear(v28.speed)
    applySpeed()
end

local function refreshEquipped()
    --[[
      name: refreshEquipped
      line: 358
      upvalues:
        v28 (copy, index: 1)
        localPlayer (copy, index: 2)
        dropHandler (copy, index: 3)
        Hud (copy, index: 4)
        Touch (copy, index: 5)
        v32 (ref,  index: 6)
        Combat (copy, index: 7)
        Weapons (copy, index: 8)
        applySpeed (copy, index: 9)
        v23 (copy, index: 10)
        v24 (copy, index: 11)
        Presentation (copy, index: 12)
        send (copy, index: 13)
        nextId (copy, index: 14)
        setSpeed (copy, index: 15)
        alive (copy, index: 16)
        emitView (copy, index: 17)
        Util (copy, index: 18)
    ]]
    local char = v28.char

    if char and v28.hum ~= nil and 0 < v28.hum.Health and v28.char ~= nil and v28.char.Parent ~= nil then
        local combatMode = localPlayer:GetAttribute("CombatMode")
        local v116 = if combatMode == nil then localPlayer:GetAttribute("State") == "Match" else combatMode == true
        if v116 then
            local v117 = if v32 and v32.Parent == char then v32 else char:FindFirstChildOfClass("Tool")

            if v117 == v28.tool then
                if v28.handler then
                    return
                end
            end

            dropHandler()
            v28.tool = v117
            local v118 = Combat.FISTS_ID

            if v117 then
                v118 = v117:GetAttribute("WeaponId")

                if type(v118) ~= "string" or not Weapons.Get(v118) then
                    Hud.SetStyle("Dot")
                    return
                end
            end

            local def = Weapons.Get(v118)
            local tuning = Combat.Tuning(v118)
            local kind = Combat.Kind(v118) or "Fists"
            v28.kind = kind
            v28.baseSpeed = tuning.speedMult or 1
            applySpeed()
            local v122 = v23[v24[kind] or ""]
            if not v122 then
                Hud.SetStyle("Dot")
                return
            end

            local v123 = {player = localPlayer, char = char, hum = v28.hum, root = v28.root, animator = v28.animator, tool = v117, weaponId = v118, def = def, tuning = tuning, kind = kind, preset = Presentation.For(v118, kind), send = send, nextId = nextId, setSpeed = setSpeed, alive = alive, emit = emitView}
            local handler = v122.new(v123)
            v28.handler = handler
            Hud.SetPips(0, 0)
            Hud.SetArc(nil)
            local setWeapon = Touch.SetWeapon
            local v126 = if v117 then kind else nil
            setWeapon(v126, tuning)
            local success, result = pcall(
                function()
                    --[[
                      line: 420
                      upvalues:
                        handler (copy, index: 1)
                    ]]
                    handler:Equip()
                end
            )
            if not success then
                warn("[Combat] equip error:", result)
            end

            local v129 = Util.GuardRecovery(v117)

            if 0 < v129 then
                Hud.SetArc(v129, Color3.fromRGB(150, 196, 236))
            end

            return
        end
    end

    v28.baseSpeed = 1
    dropHandler()
    v28.tool = nil
    v28.kind = nil
    Hud.SetStyle("Dot")
    Hud.SetPips(0, 0)
    Hud.SetArc(nil)
    Touch.SetWeapon(nil)
end

local function isWeaponTool(a131)
    --[[
      name: isWeaponTool
      line: 435
    ]]
    return a131 ~= nil and a131:IsA("Tool") and type(a131:GetAttribute("WeaponId")) == "string"
end

local function backpack()
    --[[
      name: backpack
      line: 442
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
      line: 458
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
      line: 464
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
      line: 468
      upvalues:
        v28 (copy, index: 1)
        backpack (copy, index: 2)
    ]]
    local v146 = {v28.char, (backpack())}

    for _, v148 in v146 do
        if v148 then
            for _, child in v148:GetChildren() do
                local v151 = child ~= nil and child:IsA("Tool") and type(child:GetAttribute("WeaponId")) == "string"

                if v151 and child:GetAttribute("SlotIndex") == equipSlot then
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
      line: 482
      upvalues:
        v28 (copy, index: 1)
        v32 (ref,  index: 2)
        backpack (copy, index: 3)
    ]]
    local char = v28.char
    local hum = v28.hum
    local v155 = v32

    if not char or not hum or hum.Health <= 0 or not v155 then
        return
    end

    local parent = backpack()

    if v155.Parent ~= char and v155.Parent ~= parent then
        v32 = nil
        return
    end

    if v155.Parent ~= char then
        hum:EquipTool(v155)
    end

    if parent then
        for _, child in char:GetChildren() do
            if child ~= v155 then
                local v159 = child ~= nil and child:IsA("Tool") and type(child:GetAttribute("WeaponId")) == "string"
                if not v159 then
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
      line: 504
      upvalues:
        v32 (ref,  index: 1)
        v27 (ref,  index: 2)
        timestamp2 (ref,  index: 3)
        send (copy, index: 4)
        count (ref,  index: 5)
    ]]
    local v161 = v32

    if v161 and v27 then
        timestamp2 = os.clock()
        send("Equip", {tool = v161, seq = count})
    end
end

local function requestEquip(key)
    --[[
      name: requestEquip
      line: 513
      upvalues:
        v32 (ref,  index: 1)
        count (ref,  index: 2)
        v36 (copy, index: 3)
        timestamp (ref,  index: 4)
        v37 (copy, index: 5)
        enforceWant (copy, index: 6)
        v27 (ref,  index: 7)
        timestamp2 (ref,  index: 8)
        send (copy, index: 9)
    ]]
    v32 = key
    count += 1
    v36[key] = count
    timestamp = os.clock()
    v37.requests += 1
    enforceWant()
    local v164 = v32

    if v164 and v27 then
        timestamp2 = os.clock()
        send("Equip", {tool = v164, seq = count})
    end
end

local function reconcileEquip()
    --[[
      name: reconcileEquip
      line: 524
      upvalues:
        v28 (copy, index: 1)
        backpack (copy, index: 2)
        v32 (ref,  index: 3)
        localPlayer (copy, index: 4)
        count (ref,  index: 5)
        timestamp (ref,  index: 6)
        enforceWant (copy, index: 7)
        toolInSlot (copy, index: 8)
        v37 (copy, index: 9)
        v36 (copy, index: 10)
        timestamp3 (ref,  index: 11)
        v27 (ref,  index: 12)
        timestamp2 (ref,  index: 13)
        send (copy, index: 14)
    ]]
    local char = v28.char
    local hum = v28.hum

    if not char or not hum or hum.Health <= 0 then
        return
    end

    local equipAck
    local v169
    local instance = backpack()

    if v32 and v32.Parent ~= char and v32.Parent ~= instance then
        v32 = nil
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
        v169 = toolInSlot(equipSlot)
    else
        v169 = nil
    end

    if v169 then
        if v32 ~= v169 then
            if v32 ~= nil then
                v37.adopted += 1
            end

            v32 = v169
            local v173 = v36[v169] or count
            v36[v169] = v173
        end

        enforceWant()

        return
    end

    if v32 and 2 < os.clock() - timestamp3 then
        timestamp3 = os.clock()
        v37.reasked += 1
        local v174 = v32
        v32 = v174
        count += 1
        v36[v174] = count
        timestamp = os.clock()
        v37.requests += 1
        enforceWant()
        local v175 = v32

        if v175 and v27 then
            timestamp2 = os.clock()
            send("Equip", {tool = v175, seq = count})
        end
    end
end

local isBusy = false

local function queueReconcile()
    --[[
      name: queueReconcile
      line: 558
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
              line: 563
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

local function onToolAdded(a179)
    --[[
      name: onToolAdded
      line: 574
      upvalues:
        v32 (ref,  index: 1)
        v28 (copy, index: 2)
        v37 (copy, index: 3)
        isBusy (ref,  index: 4)
        reconcileEquip (copy, index: 5)
        refreshEquipped (copy, index: 6)
    ]]
    if a179 ~= v32 and a179.Parent == v28.char then
        local v180 = a179 ~= nil and a179:IsA("Tool") and type(a179:GetAttribute("WeaponId")) == "string"
        if v180 then
            v37.stale += 1

            if not isBusy then
                isBusy = true

                task.defer(
                    function()
                        --[[
                          line: 563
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

function v25.Equip(key)
    --[[
      name: Equip
      line: 584
      upvalues:
        v28 (copy, index: 1)
        backpack (copy, index: 2)
        v32 (ref,  index: 3)
        count (ref,  index: 4)
        v36 (copy, index: 5)
        timestamp (ref,  index: 6)
        v37 (copy, index: 7)
        enforceWant (copy, index: 8)
        v27 (ref,  index: 9)
        timestamp2 (ref,  index: 10)
        send (copy, index: 11)
        refreshEquipped (copy, index: 12)
    ]]
    local char = v28.char
    local hum = v28.hum

    if key and char and hum and not (hum.Health <= 0) then
        local v184 = key ~= nil and key:IsA("Tool") and type(key:GetAttribute("WeaponId")) == "string"
        if v184 then
            local instance = backpack()

            if key.Parent ~= char and key.Parent ~= instance then
                return false
            end

            if key == v32 then
                if key.Parent == char then
                    return true
                end
            end

            v32 = key
            count += 1
            v36[key] = count
            timestamp = os.clock()
            v37.requests += 1
            enforceWant()
            local v186 = v32

            if v186 and v27 then
                timestamp2 = os.clock()
                send("Equip", {tool = v186, seq = count})
            end

            refreshEquipped()

            return true
        end
    end

    return false
end

function v25.Wanted()
    --[[
      name: Wanted
      line: 602
      upvalues:
        v32 (ref, index: 1)
    ]]
    return v32
end

local function onCharacter(char: Model?)
    --[[
      name: onCharacter
      line: 606
      upvalues:
        v28 (copy, index: 1)
        dropHandler (copy, index: 2)
        v32 (ref,  index: 3)
        Util (copy, index: 4)
        Combat (copy, index: 5)
        v27 (ref,  index: 6)
        v37 (copy, index: 7)
        isBusy (ref,  index: 8)
        reconcileEquip (copy, index: 9)
        refreshEquipped (copy, index: 10)
        Hud (copy, index: 11)
        Touch (copy, index: 12)
        applySpeed (copy, index: 13)
    ]]
    for _, conn in v28.conns do
        conn:Disconnect()
    end

    table.clear(v28.conns)
    dropHandler()
    v28.char = char
    v32 = nil
    v28.tool = nil
    v28.lastSpeed = -1
    v28.killStreak = 0
    local humanoid = char:WaitForChild("Humanoid", 10)
    local instance = char:WaitForChild("HumanoidRootPart", 10)

    if not humanoid or not instance then
        return
    end

    v28.hum = humanoid
    v28.root = instance
    local animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 5)
    v28.animator = if animator and animator:IsA("Animator") then animator else nil

    if v28.animator then
        task.spawn(Util.Preload, v28.animator)
    end

    table.insert(
        v28.conns,
        char.ChildAdded:Connect(
            function(child: Instance)
                --[[
                  line: 632
                  upvalues:
                    Combat (copy, index: 1)
                    char (copy, index: 2)
                    v27 (ref,  index: 3)
                    v32 (ref,  index: 4)
                    v28 (copy, index: 5)
                    v37 (copy, index: 6)
                    isBusy (ref,  index: 7)
                    reconcileEquip (copy, index: 8)
                    refreshEquipped (copy, index: 9)
                ]]
                if child:IsA("Tool") then
                    Combat.BindOffHand(child, char)

                    if v27 then
                        local v195 = child ~= nil
                            and child:IsA("Tool")
                            and type(child:GetAttribute("WeaponId")) == "string"

                        if v195 and child ~= v32 and child.Parent == v28.char then
                            local v196 = child ~= nil
                                and child:IsA("Tool")
                                and type(child:GetAttribute("WeaponId")) == "string"
                            if v196 then
                                v37.stale += 1

                                if not isBusy then
                                    isBusy = true

                                    task.defer(
                                        function()
                                            --[[
                                              line: 563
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
        v28.conns,
        char.ChildRemoved:Connect(
            function(child: Instance)
                --[[
                  line: 641
                  upvalues:
                    v32 (ref,  index: 1)
                    isBusy (ref,  index: 2)
                    reconcileEquip (copy, index: 3)
                    refreshEquipped (copy, index: 4)
                ]]
                if child:IsA("Tool") then
                    if child == v32 and not isBusy then
                        isBusy = true

                        task.defer(
                            function()
                                --[[
                                  line: 563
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
        v28.conns,
        humanoid.Died:Connect(
            function()
                --[[
                  line: 649
                  upvalues:
                    dropHandler (copy, index: 1)
                    Hud (copy, index: 2)
                    Touch (copy, index: 3)
                ]]
                dropHandler()
                Hud.SetStyle("Dot")
                Hud.SetPips(0, 0)
                Hud.SetArc(nil)
                Touch.SetWeapon(nil)
            end
        )
    )

    applySpeed()
    instance = char:FindFirstChildOfClass("Tool")

    if instance and v27 then
        local v198 = instance ~= nil and instance:IsA("Tool") and type(instance:GetAttribute("WeaponId")) == "string"

        if v198 and instance ~= v32 and instance.Parent == v28.char then
            local v199 = instance ~= nil
                and instance:IsA("Tool")
                and type(instance:GetAttribute("WeaponId")) == "string"
            if v199 then
                v37.stale += 1

                if not isBusy then
                    isBusy = true

                    task.defer(
                        function()
                            --[[
                              line: 563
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
      line: 671
      upvalues:
        v28 (copy, index: 1)
        backpack (copy, index: 2)
    ]]
    local child
    local v205 = {v28.char, (backpack())}

    for _, v207 in v205 do
        if v207 then
            for _, child2 in v207:GetChildren() do
                local v210 = child2 ~= nil and child2:IsA("Tool") and type(child2:GetAttribute("WeaponId")) == "string"
                if v210 then
                    if child2:GetAttribute("DrawToken") ~= combatDrawToken then
                        continue
                    end

                    if type(combatDrawSlot) == "string" then
                        if child2:GetAttribute("Slot") == combatDrawSlot then
                            return child2
                        end
                    end

                    if type(combatDrawSlot) == "number" then
                        if child2:GetAttribute("SlotIndex") == combatDrawSlot then
                            return child2
                        end
                    end

                    local slotIndex = child2:GetAttribute("SlotIndex")
                    local slotIndex2 = child and child:GetAttribute("SlotIndex")

                    if child then
                        if type(slotIndex) ~= "number" then
                            continue
                        end

                        if type(slotIndex2) ~= "number" then
                            continue
                        end

                        if slotIndex < slotIndex2 then
                            child = child2
                            continue
                        end

                        continue
                    end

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
      line: 696
      upvalues:
        localPlayer (copy, index: 1)
        combatDrawToken (ref,  index: 2)
        v28 (copy, index: 3)
        count (ref,  index: 4)
        timestamp (ref,  index: 5)
        v32 (ref,  index: 6)
        v36 (copy, index: 7)
        v37 (copy, index: 8)
        enforceWant (copy, index: 9)
        v27 (ref,  index: 10)
        timestamp2 (ref,  index: 11)
        send (copy, index: 12)
        drawTool (copy, index: 13)
        v25 (copy, index: 14)
    ]]
    local combatDrawToken2 = localPlayer:GetAttribute("CombatDrawToken")

    if type(combatDrawToken2) ~= "number" or combatDrawToken2 == combatDrawToken then
        return
    end

    combatDrawToken = combatDrawToken2

    task.spawn(
        function()
            --[[
              line: 702
              upvalues:
                localPlayer (copy, index: 1)
                combatDrawToken2 (copy, index: 2)
                v28 (copy, index: 3)
                count (ref,  index: 4)
                timestamp (ref,  index: 5)
                v32 (ref,  index: 6)
                v36 (copy, index: 7)
                v37 (copy, index: 8)
                enforceWant (copy, index: 9)
                v27 (ref,  index: 10)
                timestamp2 (ref,  index: 11)
                send (copy, index: 12)
                drawTool (copy, index: 13)
                v25 (copy, index: 14)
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

                local char = v28.char
                local hum = v28.hum

                if char
                    and hum
                    and 0 < hum.Health
                    and char == localPlayer.Character
                    and char:IsDescendantOf(workspace)
                then
                    local tool = char:FindFirstChildOfClass("Tool")
                    local v221 = false

                    if tool ~= nil then
                        v221 = tool ~= nil and tool:IsA("Tool") and type(tool:GetAttribute("WeaponId")) == "string"
                        v221 = v221 and tool:GetAttribute("DrawToken") == combatDrawToken2
                    end

                    if v221 then
                        local v222 = false
                        local equipAck = localPlayer:GetAttribute("EquipAck")

                        if type(equipAck) ~= "number" then
                            equipAck = 0
                        end

                        if equipAck < count then
                            v222 = os.clock() - timestamp < 4
                        end

                        if not v222 then
                            local equipSlot = localPlayer:GetAttribute("EquipSlot")

                            if type(equipSlot) == "number" then
                                if 0 < equipSlot then
                                    return
                                end
                            end

                            if 0.5 < os.clock() - timestamp4 then
                                local timestamp5 = os.clock()
                                v32 = tool
                                count += 1
                                v36[tool] = count
                                timestamp = os.clock()
                                v37.requests += 1
                                enforceWant()

                                if const v226 = v32 then
                                    if v27 then
                                        timestamp2 = os.clock()
                                        send("Equip", {tool = v226, seq = count})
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

                    if not v221 then
                        if type(combatDrawSlot) ~= "number" and type(combatDrawSlot) ~= "string" then
                            combatDrawSlot = 1
                        end

                        if const v227 = drawTool(combatDrawSlot, combatDrawToken2) then
                            v25.Equip(v227)
                        end
                    end
                end

                task.wait(0.1)
            end
        end
    )
end

local v228 = {Attack = "Primary", Aim = "Secondary", Reload = "Reload"}

local function mapInput(a230)
    --[[
      name: mapInput
      line: 744
      upvalues:
        Keybinds (copy, index: 1)
        v228 (copy, index: 2)
    ]]
    local v231

    for _, v233 in Keybinds.PadActionsOf(a230) do
        v231 = v228[v233]

        if v231 then
            return v231
        end
    end

    local userInputType = a230.UserInputType

    if userInputType ~= Enum.UserInputType.Keyboard
        and userInputType ~= Enum.UserInputType.MouseButton1
        and userInputType ~= Enum.UserInputType.MouseButton2
    then
        if userInputType ~= Enum.UserInputType.MouseButton3 then
            return nil
        end
    end

    return if const v235 = Keybinds.ActionOf(a230) then v228[v235] else nil
end

local v236 = {n = 0, last = ""}

local function handlerInput(a238, a239)
    --[[
      name: handlerInput
      line: 765
      upvalues:
        v28 (copy, index: 1)
        v236 (copy, index: 2)
    ]]
    local handler = v28.handler
    if not handler then
        return
    end

    v236.n += 1
    local v241 = a239 and "+" or "-"
    v236.last = a238 .. v241
    local success, result = pcall(
        function()
            --[[
              line: 772
              upvalues:
                handler (copy, index: 1)
                a238 (copy, index: 2)
                a239 (copy, index: 3)
            ]]
            handler:Input(a238, a239)
        end
    )
    if not success then
        warn("[Combat] input error:", result)
    end
end

local function onInputBegan(a245, a246)
    --[[
      name: onInputBegan
      line: 780
      upvalues:
        mapInput (copy, index: 1)
        v28 (copy, index: 2)
        Util (copy, index: 3)
        Keybinds (copy, index: 4)
        handlerInput (copy, index: 5)
    ]]
    if a246 then
        return
    end

    local v247 = mapInput(a245)

    if v247
        and v28.handler
        and v28.hum ~= nil
        and 0 < v28.hum.Health
        and v28.char ~= nil
        and (v28.char.Parent ~= nil)
        and not Util.IsMouseUnlocked()
        and (not Keybinds.PadBlocked() or not (0 < #Keybinds.PadActionsOf(a245)))
    then
        v28.pressed[v247] = true
        handlerInput(v247, true)
    end
end

local function onInputEnded(a249, a250)
    --[[
      name: onInputEnded
      line: 795
      upvalues:
        mapInput (copy, index: 1)
        v28 (copy, index: 2)
        handlerInput (copy, index: 3)
    ]]
    local v251 = mapInput(a249)

    if not v251 or not v28.pressed[v251] then
        return
    end

    v28.pressed[v251] = nil
    handlerInput(v251, false)
end

local function dispatch(key, a254)
    --[[
      name: dispatch
      line: 805
      upvalues:
        InputStats (ref,  index: 1)
        v28 (copy, index: 2)
        Util (copy, index: 3)
        handlerInput (copy, index: 4)
    ]]
    local v255 = false

    if InputStats then
        InputStats.Caller(8192)
    end

    if a254 then
        if v28.handler then
            if v28.hum ~= nil
                and 0 < v28.hum.Health
                and v28.char ~= nil
                and (v28.char.Parent ~= nil)
                and not Util.IsMouseUnlocked()
            then
                v28.pressed[key] = true
            else
                v255 = true
            end
        else
            v255 = true
        end
    else
        if not v28.pressed[key] then
            return
        end

        v28.pressed[key] = nil
    end

    if v255 then
        return
    end

    handlerInput(key, a254)
end

v25.Dispatch = dispatch
local v256 = false

local function interrupt()
    --[[
      name: interrupt
      line: 828
      upvalues:
        v256 (ref,  index: 1)
        v28 (copy, index: 2)
    ]]
    if v256 then
        return
    end

    local handler = v28.handler

    if handler and type(handler.Interrupt) == "function" then
        pcall(
            function()
                --[[
                  line: 834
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
      line: 847
      upvalues:
        v28 (copy, index: 1)
        v256 (ref,  index: 2)
        handlerInput (copy, index: 3)
    ]]
    if next(v28.pressed) == nil then
        return
    end

    if not v256 then
        local handler = v28.handler

        if handler and type(handler.Interrupt) == "function" then
            pcall(
                function()
                    --[[
                      line: 834
                      upvalues:
                        handler (copy, index: 1)
                    ]]
                    handler:Interrupt()
                end
            )
        end
    end

    for _, v262 in {"Primary", "Secondary", "Reload"} do
        if v28.pressed[v262] then
            v28.pressed[v262] = nil
            handlerInput(v262, false)
        end
    end

    table.clear(v28.pressed)
end

local timestamp4 = 0

local function onHitConfirm(a265)
    --[[
      name: onHitConfirm
      line: 865
      upvalues:
        Util (copy, index: 1)
        Hud (copy, index: 2)
        Effects (copy, index: 3)
        Combat (copy, index: 4)
        v28 (copy, index: 5)
        nameOf (copy, index: 6)
        Loc (copy, index: 7)
        Presentation (copy, index: 8)
        timestamp4 (ref,  index: 9)
    ]]
    if type(a265) ~= "table" then
        return
    end

    local position

    if typeof(a265.position) ~= "Vector3" then
        position = nil
    else
        position = a265.position
    end

    local number = tonumber(a265.amount) or 0
    local v268 = a265.headshot == true or a265.crit == true
    local victim = a265.victim
    local number2 = tonumber(a265.armor) or 0

    if a265.armorBroken then
        Util.Sound("Shield_Break")
    end

    if position and 0 < number then
        local v271 = a265.dot and "dot"
            or a265.killed and "kill"
            or v268 and "crit"
            or a265.blocked and "blocked"
            or 0 < number2 and (number - number2 < 0.5 and "armor" or "health")
            or "health"
        local v272 = if a265.dot then nil else a265.headshot and "HEADSHOT"
            or a265.crit and "BACKSTAB"
            or a265.blocked and "BLOCKED"
            or a265.armorBroken and "ARMOR BROKEN"
            or nil
        Hud.DamageNumber(position, number, v271, victim, v272)
    end

    if a265.dot then
        return
    end

    local v273 = Effects.ConsumePrediction(victim)
    local timestamp = os.clock()
    local v275 = Combat.Kind(a265.weaponId)
    local isMelee = Combat.IsMelee(v275)

    if a265.killed then
        Hud.Hitmarker("kill")
        local sound = Util.Sound
        local v278 = a265.headshot and "Kill_Confirm_Headshot" or "Kill_Confirm"
        sound(v278)
        v28.killStreak = not (timestamp - v28.lastKillAt <= 4) and 1 or v28.killStreak + 1
        v28.lastKillAt = timestamp
        local v280 = if const text = nameOf(victim) then string.upper(text) else nil

        if not (2 <= v28.killStreak) then
            local killBanner = Hud.KillBanner
            local v282 = not v280 and "ELIMINATED" or `ELIMINATED {v280}`
            local v283 = if a265.headshot then Loc.T("HEADSHOT") else nil
            killBanner(v282, v283)
        else
            local v284
            local v285 = v28.killStreak ~= 2 and "TRIPLE ELIMINATION" or "DOUBLE ELIMINATION"

            if v280 and a265.headshot then
                v284 = `{v280} · {(Loc.T("HEADSHOT"))}`
            else
                v284 = v280 or (if a265.headshot then Loc.T("HEADSHOT") else nil)
            end

            Hud.KillBanner(v285, v284)
        end

        Util.Shake(0.35, 0.18)
    else
        local hitmarker = Hud.Hitmarker
        local v287 = v268 and "crit" or "hit"
        hitmarker(v287)

        if a265.headshot then
            Util.Sound("Hitmarker_Headshot")
        elseif a265.crit then
            local sound = Util.Sound
            local weaponId = a265.weaponId
            sound((Presentation.For(weaponId, v275).critSound or "Hitmarker_Crit"))
        elseif 0.06 < timestamp - timestamp4 then
            timestamp4 = timestamp
            local sound = Util.Sound
            local v291 = isMelee and "Hitmarker" or "Hitmarker_Ranged"
            sound(v291)
        end
    end

    if position and isMelee and not v273 then
        local weaponId = a265.weaponId
        local v293 = Presentation.For(weaponId, v275)
        local sound = Util.Sound
        local hitSound = v293.hitSound or "Hit_Melee"
        sound(hitSound, position)
    end
end

local function onDamageTaken(a297)
    --[[
      name: onDamageTaken
      line: 936
      upvalues:
        Hud (copy, index: 1)
        RankFx (copy, index: 2)
        Util (copy, index: 3)
        v256 (ref,  index: 4)
        v28 (copy, index: 5)
        emitView (copy, index: 6)
        Guard (copy, index: 7)
    ]]
    if type(a297) ~= "table" then
        return
    end

    local number = tonumber(a297.amount) or 0
    local fromPosition = a297.fromPosition

    if a297.damageType == "Burn" then
        Hud.Hurt(0.2, Color3.fromRGB(255, 120, 40))
        return
    end

    if a297.damageType == "World" or a297.weaponId == "ring" then
        Hud.Hurt(0.25, Color3.fromRGB(255, 110, 40))
        return
    end

    if a297.damageType == "Sting" then
        Hud.Hurt(0.18, Color3.fromRGB(220, 160, 40))
        RankFx.Stung()
        Util.Sound("Damage_Receive", nil, {Volume = 0.6, PlaybackSpeed = 1.18})

        if a297.interrupted then
            if not v256 then
                local handler = v28.handler

                if handler and type(handler.Interrupt) == "function" then
                    pcall(
                        function()
                            --[[
                              line: 834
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

    local number2 = tonumber(a297.armor) or 0

    if not v256 then
        emitView("Hurt", {amount = number, blocked = a297.blocked == true})
    end

    if a297.interrupted then
        if not v256 then
            local handler = v28.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 834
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

    if a297.armorBroken then
        Util.Sound("Shield_Break")
        Hud.Toast("ARMOR BROKEN", Color3.fromRGB(200, 210, 225), 1.1)
    end

    if a297.guardBroken then
        if not v256 then
            local handler = v28.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 834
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

    if a297.blocked then
        Hud.Hurt(math.min(0.35, number / 60), Color3.fromRGB(110, 190, 255))
        Hud.BlockPulse()

        if not v256 then
            Guard.Impact(v28.char, true)
        end
    elseif 0 < number2 and number - number2 < 0.5 then
        Hud.Hurt(math.min(0.3, number / 70), Color3.fromRGB(170, 185, 205))
        Util.Shake(math.clamp(number / 70, 0.15, 0.6), 0.2)
        Util.Sound("Impact_Metal")
    else
        local v304
        Hud.Hurt(number / 35, nil)
        Util.Shake(math.clamp(number / 45, 0.2, 1.1), 0.28)
        Util.Recoil(math.clamp(number / 12, 0.5, 4), (math.random() - 0.5) * 3)
        local sound = Util.Sound

        if not (30 <= number) then
            v304 = "Damage_Receive"
        else
            v304 = "Damage_Receive_Heavy"
        end

        sound(v304)
    end

    if type(a297.stagger) == "number" and 0 < a297.stagger then
        if not v256 then
            local handler = v28.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 834
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Interrupt()
                    end
                )
            end
        end

        Hud.Toast("STAGGERED", Color3.fromRGB(255, 170, 90), a297.stagger + 0.2)
    end

    if a297.damageType == "Trap" then
        if not v256 then
            local handler = v28.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 834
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

local v308 = {}
local v309 = {}

task.spawn(
    function()
        --[[
          line: 1013
          upvalues:
            v308 (copy, index: 1)
            v309 (copy, index: 2)
        ]]
        while true do
            task.wait(10)

            for v310 in v308 do
                if not v310.Parent then
                    v308[v310] = nil
                end
            end

            for v311 in v309 do
                if not v311.Parent then
                    v309[v311] = nil
                end
            end
        end
    end
)

local function onCombatFX(a313, a314)
    --[[
      name: onCombatFX
      line: 1029
      upvalues:
        v28 (copy, index: 1)
        Effects (copy, index: 2)
        Combat (copy, index: 3)
        Presentation (copy, index: 4)
        Util (copy, index: 5)
        Quality (copy, index: 6)
        Poses (copy, index: 7)
        v308 (copy, index: 8)
        Hud (copy, index: 9)
        RankFx (copy, index: 10)
        v256 (ref,  index: 11)
        emitView (copy, index: 12)
        Guard (copy, index: 13)
        v309 (copy, index: 14)
        v37 (copy, index: 15)
        v32 (ref,  index: 16)
        localPlayer (copy, index: 17)
        count (ref,  index: 18)
        timestamp (ref,  index: 19)
        v36 (copy, index: 20)
        enforceWant (copy, index: 21)
        v27 (ref,  index: 22)
        timestamp2 (ref,  index: 23)
        send (copy, index: 24)
    ]]
    repeat
        if type(a313) ~= "string" or type(a314) ~= "table" then
            return
        end

        do
            local char = v28.char

            if a313 == "Swing" then
                do
                    local v316

                    do
                        local attacker = a314.attacker

                        if typeof(attacker) == "Instance" then
                            if attacker:IsA("Player") then
                                v316 = attacker.Character
                            else
                                v316 = if attacker:IsA("Model") then attacker else nil
                            end
                        else
                            v316 = nil
                        end
                    end

                    if not v316 or v316 == char then
                        return
                    end

                    do
                        local v318
                        local v319

                        if typeof(v316) == "Instance" then
                            if v316:IsA("Player") then
                                v318 = v316.Character
                            else
                                v318 = if v316:IsA("Model") then v316 else nil
                            end
                        else
                            v318 = nil
                        end

                        local humanoidRootPart = v318 and v318:FindFirstChild("HumanoidRootPart")
                        local v321 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil

                        do
                            local v322

                            do
                                local v323, v324 = false, false

                                if v321 then
                                    do
                                        local position = v321.Position
                                        v322 = false

                                        if position ~= nil then
                                            local v326 = Effects.CamDistance(position)
                                            v322 = Effects.NEAR < v326
                                        end
                                    end

                                    v323 = true
                                else
                                    v324 = true
                                end

                                if v323 and v322 then
                                    v324 = true
                                end

                                if v324 then
                                    return
                                end
                            end
                        end

                        local v327 = Combat.Kind(a314.weaponId) or "Fists"
                        local weaponId = a314.weaponId

                        do
                            local v329 = Presentation.For(weaponId, v327)

                            if a314.heavy ~= true then
                                if a314.lunge ~= true then
                                    v319 = v329.swingSound
                                else
                                    v319 = v329.lungeSound or v329.swingSound
                                end
                            else
                                v319 = v329.heavySound or v329.swingSound
                            end

                            Util.Sound(v319 or "Swing_Sword", v321)

                            if v329.trail and 0 < v329.trail and Quality.layers then
                                do
                                    do
                                        local trail = Effects.Trail
                                        local tool = v316 and v316:FindFirstChildOfClass("Tool") or nil
                                        trail(tool, v329.trail)
                                    end
                                end
                            end

                            if not v329.noSlash then
                                Effects.Slash(v316, (tonumber(a314.step) or 1), a314.heavy == true, v329.slashColor)

                                if a314.heavy == true then
                                    Effects.GroundScuff(v321.Position + (v321.CFrame.LookVector * 4) - Vector3.new(0, 2.799999952316284, 0))
                                    return
                                end
                            end
                        end
                    end
                end
            elseif a313 == "Projectile" then
                do
                    local v332

                    do
                        local shooter = a314.shooter

                        if typeof(shooter) == "Instance" then
                            if shooter:IsA("Player") then
                                v332 = shooter.Character
                            else
                                v332 = if shooter:IsA("Model") then shooter else nil
                            end
                        else
                            v332 = nil
                        end
                    end

                    do
                        do
                            local v334

                            do
                                local v335, v336, v337, v338 = false, false, false, false

                                if v332 and v332 == char and a314.deflected ~= true then
                                    return
                                end

                                if typeof(a314.origin) ~= "Vector3"
                                    or typeof(a314.velocity) ~= "Vector3"
                                    or type(a314.key) ~= "string"
                                then
                                    return
                                end

                                do
                                    local number = tonumber(a314.gravity) or 0

                                    if const number2 = tonumber(a314.pellets) then
                                        if not (1 < number2) then
                                            v335 = true
                                        else
                                            local velocity = a314.velocity
                                            Effects.Pellets(a314.key, a314.kind, a314.origin, velocity.Unit, velocity.Magnitude, number, number2, (tonumber(a314.spread)
                                                or 6), (tonumber(a314.seed) or 0), v332)
                                        end
                                    else
                                        v335 = true
                                    end

                                    if v335 then
                                        Effects.Projectile(a314.key, a314.kind, a314.origin, a314.velocity, number, v332)
                                    end
                                end

                                local v342 = Combat.Kind(a314.weaponId)
                                local weaponId = a314.weaponId

                                do
                                    local v344 = Presentation.For(weaponId, v342 or "Bow")
                                    local origin = a314.origin
                                    local v346 = false

                                    if origin ~= nil then
                                        local v347 = Effects.CamDistance(origin)
                                        v346 = Effects.NEAR < v347
                                    end

                                    do
                                        local v348 = not v346
                                        if v348 then
                                            if v344.flash then
                                                v336 = true
                                            elseif v344.puff then
                                                v336 = true
                                            end
                                        end

                                        if v336 then
                                            local muzzle = Effects.Muzzle
                                            local cframe = CFrame.lookAt(a314.origin, a314.origin + a314.velocity)
                                            local v351 = v342 ~= "Pistol"
                                            muzzle(cframe, v351, v344.puff ~= false)
                                        end

                                        if v332 and v344.kick then
                                            Poses.Kick(v332, v344.kick * 5)
                                        end

                                        do
                                            local timestamp3 = os.clock()
                                            local v353 = v332 or workspace

                                            if 0.08 < timestamp3 - (v308[v353] or 0) then
                                                v308[v353] = timestamp3
                                                v334 = v344.fireSound

                                                if not v334 then
                                                    v334 = v344.throwSound
                                                    v334 = v334 or "Bow_Release"
                                                end

                                                v337 = true
                                            end
                                        end

                                        if v337 then
                                            if v348 then
                                                v338 = true
                                            elseif v344.flash then
                                                v338 = true
                                            end
                                        end
                                    end
                                end

                                if v338 then
                                    Util.Sound(v334, a314.origin)
                                    return
                                end
                            end
                        end
                    end
                end
            else
                if a313 == "ProjectileHit" then
                    Effects.ResolveProjectile(a314)
                    return
                end

                if a313 == "Explosion" then
                    if typeof(a314.position) == "Vector3" then
                        Effects.Explosion(a314.position, (tonumber(a314.radius) or 10), tonumber(a314.zoneRadius), (tonumber(a314.zoneTime)))
                        return
                    end
                elseif a313 == "Smoke" then
                    if typeof(a314.position) == "Vector3" then
                        do
                            local number = tonumber(a314.duration) or 7
                            Effects.SmokeCloud(a314.position, (tonumber(a314.radius) or 13), number)

                            if a314.hiss == true then
                                do
                                    local smokeHiss = Instance.new("Part")
                                    smokeHiss.Name = "SmokeHiss"
                                    smokeHiss.Anchored = true
                                    smokeHiss.CanCollide = false
                                    smokeHiss.CanQuery = false
                                    smokeHiss.CanTouch = false
                                    smokeHiss.Transparency = 1
                                    smokeHiss.Size = Vector3.new(1, 1, 1)
                                    smokeHiss.CFrame = CFrame.new(a314.position)
                                    smokeHiss.Parent = workspace
                                    local v356 = Util.Loop("Smoke_Hiss_Loop", smokeHiss)

                                    task.delay(
                                        number,
                                        function()
                                            --[[
                                              line: 1114
                                              upvalues:
                                                v356 (copy, index: 1)
                                                smokeHiss (copy, index: 2)
                                            ]]
                                            pcall(v356, 1)
                                            task.delay(
                                                1.2,
                                                function()
                                                    --[[
                                                      line: 1116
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
                elseif a313 == "Horn" then
                    do
                        local v357
                        local position

                        do
                            local attacker = a314.attacker

                            if typeof(attacker) == "Instance" then
                                if attacker:IsA("Player") then
                                    v357 = attacker.Character
                                else
                                    v357 = if attacker:IsA("Model") then attacker else nil
                                end
                            else
                                v357 = nil
                            end
                        end

                        if typeof(a314.position) ~= "Vector3" then
                            position = nil
                        else
                            position = a314.position
                        end

                        if not position then
                            return
                        end

                        Util.Sound("War_Horn", position)
                        Effects.HornBlast(position)

                        if v357 ~= nil and (v357 == char or Util.IsTeammate(v357)) then
                            if type(a314.enemies) == "table" then
                                for _, enemy in a314.enemies do
                                    do
                                        local v362

                                        if typeof(enemy) == "Instance" then
                                            if enemy:IsA("Player") then
                                                v362 = enemy.Character
                                            else
                                                v362 = if enemy:IsA("Model") then enemy else nil
                                            end
                                        else
                                            v362 = nil
                                        end

                                        if v362 then
                                            Effects.Reveal(v362, (tonumber(a314.reveal) or 3))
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

                        if v357 ~= nil and char ~= nil and Util.IsEnemy(v357) then
                            Hud.DamageFrom(position, true, Color3.fromRGB(240, 180, 70), (tonumber(a314.reveal) or 3))
                            Hud.Toast("ENEMY HORN", Color3.fromRGB(240, 180, 70), 1.6)

                            return
                        end
                    end
                elseif a313 == "Chakram" then
                    do
                        local v363

                        do
                            local shooter = a314.shooter

                            if typeof(shooter) == "Instance" then
                                if shooter:IsA("Player") then
                                    v363 = shooter.Character
                                else
                                    v363 = if shooter:IsA("Model") then shooter else nil
                                end
                            else
                                v363 = nil
                            end
                        end

                        if v363 == char
                            or typeof(a314.origin) ~= "Vector3"
                            or typeof(a314.dir) ~= "Vector3"
                            or type(a314.key) ~= "string"
                        then
                            return
                        end

                        do
                            Effects.Chakram(a314.key, a314.origin, a314.dir, (tonumber(a314.speed) or 110), (tonumber(a314.range)
                                or 45), (tonumber(a314.catch) or 4.5), v363)
                            local origin = a314.origin
                            local v366 = origin ~= nil and Effects.NEAR < Effects.CamDistance(origin)
                            if not v366 then
                                Util.Sound("Knife_Throw", a314.origin)
                                return
                            end
                        end
                    end
                elseif a313 == "ChakramTurn" then
                    if type(a314.key) == "string" and typeof(a314.position) == "Vector3" then
                        Effects.ChakramTurn(a314.key, a314.position)
                        return
                    end
                elseif a313 == "ChakramEnd" then
                    if type(a314.key) == "string" then
                        do
                            local position

                            do
                                local chakramEnd = Effects.ChakramEnd
                                local key = a314.key
                                local caught = a314.caught == true

                                if typeof(a314.position) ~= "Vector3" then
                                    position = nil
                                else
                                    position = a314.position
                                end

                                chakramEnd(key, caught, position)

                                return
                            end
                        end
                    end
                elseif a313 == "FirePatch" then
                    if typeof(a314.position) == "Vector3" then
                        Effects.FirePatch(a314.position, (tonumber(a314.radius) or 3.5), (tonumber(a314.duration)
                            or 1.5))
                        return
                    end
                elseif a313 == "Wall" then
                    if typeof(a314.position) == "Vector3" then
                        Effects.Wall(a314.position, tostring(a314.op), (tonumber(a314.width) or 6), (tonumber(a314.height)
                            or 5))
                        return
                    end
                elseif a313 == "HealPool" then
                    if typeof(a314.position) == "Vector3" then
                        Effects.HealPool(a314.position, (tonumber(a314.radius) or 10), (tonumber(a314.duration) or 3))
                        return
                    end
                else
                    if a313 == "Caltrops" then
                        Effects.Caltrops(a314)
                        return
                    end

                    if a313 ~= "CaltropsEnd" then
                        if a313 == "Swarm" then
                            RankFx.Swarm(a314)
                            return
                        end

                        if a313 == "SwarmTarget" then
                            RankFx.SwarmTarget(a314)
                            return
                        end

                        if a313 == "SwarmSync" then
                            RankFx.SwarmSync(a314)
                            return
                        end

                        if a313 == "SwarmEnd" then
                            RankFx.SwarmEnd(a314)
                            return
                        end

                        if a313 == "HatchetDrop" then
                            RankFx.HatchetDrop(a314)
                            return
                        end

                        if a313 == "HatchetEnd" then
                            RankFx.HatchetEnd(a314)
                            return
                        end

                        if a313 == "ParryStart" then
                            RankFx.ParryStart(a314)
                            return
                        end

                        if a313 == "Parry" then
                            local v371

                            do
                                local v372
                                RankFx.Parried(a314)

                                do
                                    local target = a314.target

                                    if typeof(target) == "Instance" then
                                        if target:IsA("Player") then
                                            v371 = target.Character
                                        else
                                            v371 = if target:IsA("Model") then target else nil
                                        end
                                    else
                                        v371 = nil
                                    end
                                end

                                do
                                    local attacker = a314.attacker

                                    if typeof(attacker) == "Instance" then
                                        if attacker:IsA("Player") then
                                            v372 = attacker.Character
                                        else
                                            v372 = if attacker:IsA("Model") then attacker else nil
                                        end
                                    else
                                        v372 = nil
                                    end
                                end

                                if v371 ~= nil and v371 == char and not v256 then
                                    do
                                        Hud.Flash(Color3.fromRGB(150, 196, 236), 0.5, 0.25)

                                        do
                                            local toast = Hud.Toast
                                            local v376 = a314.ranged and "DEFLECTED" or "PARRIED"
                                            toast(v376, Color3.fromRGB(170, 214, 245), 0.9)
                                            Util.Shake(0.25, 0.12)
                                        end

                                        emitView("Parried", {ranged = a314.ranged == true})

                                        do
                                            local handler = v28.handler

                                            if not handler or type(handler.ParryUsed) ~= "function" then
                                                return
                                            end

                                            pcall(
                                                function()
                                                    --[[
                                                      line: 1215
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

                                if v372 ~= nil and v372 == char and not v256 then
                                    if not a314.staggered then
                                        Hud.Toast("PARRIED", Color3.fromRGB(255, 170, 90), 0.9)
                                        return
                                    end

                                    if not v256 then
                                        do
                                            local handler = v28.handler

                                            if handler and type(handler.Interrupt) == "function" then
                                                pcall(
                                                    function()
                                                        --[[
                                                          line: 834
                                                          upvalues:
                                                            handler (copy, index: 1)
                                                        ]]
                                                        handler:Interrupt()
                                                    end
                                                )
                                            end
                                        end
                                    end

                                    Hud.Toast("PARRIED · STAGGERED", Color3.fromRGB(255, 170, 90), (tonumber(a314.stagger)
                                        or 0.5) + 0.3)
                                    Util.Shake(0.4, 0.18)

                                    return
                                end
                            end
                        elseif a313 == "TrapSnap" then
                            if typeof(a314.position) == "Vector3" then
                                Effects.TrapSnap(a314.position)
                                return
                            end
                        elseif a313 == "Hit" then
                            do
                                local v379
                                local position
                                local v381

                                do
                                    local target = a314.target

                                    if typeof(target) == "Instance" then
                                        if target:IsA("Player") then
                                            v379 = target.Character
                                        else
                                            v379 = if target:IsA("Model") then target else nil
                                        end
                                    else
                                        v379 = nil
                                    end
                                end

                                if typeof(a314.position) ~= "Vector3" then
                                    position = nil
                                else
                                    position = a314.position
                                end

                                do
                                    local attacker = a314.attacker

                                    if typeof(attacker) == "Instance" then
                                        if attacker:IsA("Player") then
                                            v381 = attacker.Character
                                        else
                                            v381 = if attacker:IsA("Model") then attacker else nil
                                        end
                                    else
                                        v381 = nil
                                    end
                                end

                                if (v381 == nil or v381 ~= char) and (v379 == nil or v379 ~= char) then
                                    do
                                        local v384 = position ~= nil
                                            and Effects.NEAR < Effects.CamDistance(position)
                                        if v384 then
                                            return
                                        end
                                    end
                                end

                                if a314.damageType ~= "Burn" and v379 ~= char then
                                    do
                                        do
                                            local hitFlash = Effects.HitFlash
                                            local color3 = if a314.blocked then Color3.fromRGB(110, 190, 255) else nil
                                            hitFlash(v379, color3)
                                        end
                                    end
                                end

                                if position and a314.damageType ~= "Burn" then
                                    local unit

                                    if typeof(a314.source) ~= "Vector3"
                                        or not (0.1 < (position - a314.source).Magnitude)
                                    then
                                        unit = nil
                                    else
                                        unit = (position - a314.source).Unit
                                    end

                                    do
                                        local v388 = a314.blocked and "blocked"
                                            or a314.headshot and "headshot"
                                            or a314.crit and "headshot"
                                            or "health"
                                        Effects.CharacterImpact(position, unit, ((a314.headshot == true)
                                            or (a314.killed == true)), v388)
                                    end
                                end

                                if a314.blocked and v379 and v379 ~= char then
                                    Guard.Impact(v379, false)

                                    if a314.guardBroken and position then
                                        Util.Sound("Shield_Break", position)
                                    end
                                end

                                if position and a314.armor then
                                    Effects.ArmorHit(position, a314.armorBroken == true)
                                end

                                if position and v381 ~= char and v379 ~= char and a314.damageType == "Melee" then
                                    do
                                        local v389 = Combat.Kind(a314.weaponId) or "Sword"
                                        local weaponId = a314.weaponId
                                        local v391 = Presentation.For(weaponId, v389)
                                        Util.Sound((v391.hitSound or "Hit_Melee"), position)
                                    end

                                    return
                                end
                            end
                        elseif a313 == "Death" then
                            if typeof(a314.position) == "Vector3" then
                                local v392

                                do
                                    local weaponId

                                    do
                                        local death = Effects.Death
                                        local position = a314.position
                                        local killer = a314.killer

                                        if typeof(killer) == "Instance" then
                                            if killer:IsA("Player") then
                                                v392 = killer.Character
                                            else
                                                v392 = if killer:IsA("Model") then killer else nil
                                            end
                                        else
                                            v392 = nil
                                        end

                                        do
                                            local v397 = v392 == char and char ~= nil

                                            if type(a314.weaponId) ~= "string" then
                                                weaponId = nil
                                            else
                                                weaponId = a314.weaponId
                                            end

                                            death(position, v397, weaponId, a314.headshot == true)

                                            return
                                        end
                                    end
                                end
                            end
                        else
                            if a313 == "Heal" then
                                do
                                    local v398
                                    local v399

                                    do
                                        local target = a314.target

                                        if typeof(target) == "Instance" then
                                            if target:IsA("Player") then
                                                v398 = target.Character
                                            else
                                                v398 = if target:IsA("Model") then target else nil
                                            end
                                        else
                                            v398 = nil
                                        end
                                    end

                                    if typeof(v398) == "Instance" then
                                        if v398:IsA("Player") then
                                            v399 = v398.Character
                                        else
                                            v399 = if v398:IsA("Model") then v398 else nil
                                        end
                                    else
                                        v399 = nil
                                    end

                                    do
                                        local humanoidRootPart = v399 and v399:FindFirstChild("HumanoidRootPart")
                                        local v402 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                        local v403

                                        do
                                            local v404, v405 = false, false

                                            if v398 ~= char then
                                                if v402 then
                                                    do
                                                        local position = v402.Position
                                                        v403 = false

                                                        if position ~= nil then
                                                            local v407 = Effects.CamDistance(position)
                                                            v403 = Effects.NEAR < v407
                                                        end
                                                    end

                                                    v404 = true
                                                else
                                                    v405 = true
                                                end
                                            end

                                            if v404 and v403 then
                                                v405 = true
                                            end

                                            if v405 then
                                                return
                                            end
                                        end
                                    end

                                    Effects.Heal(v398, (tonumber(a314.duration) or 3))

                                    return
                                end
                            end

                            if a313 == "Status" then
                                do
                                    local v408
                                    local v409

                                    do
                                        local target = a314.target

                                        if typeof(target) == "Instance" then
                                            if target:IsA("Player") then
                                                v408 = target.Character
                                            else
                                                v408 = if target:IsA("Model") then target else nil
                                            end
                                        else
                                            v408 = nil
                                        end
                                    end

                                    if typeof(v408) == "Instance" then
                                        if v408:IsA("Player") then
                                            v409 = v408.Character
                                        else
                                            v409 = if v408:IsA("Model") then v408 else nil
                                        end
                                    else
                                        v409 = nil
                                    end

                                    do
                                        local humanoidRootPart = v409 and v409:FindFirstChild("HumanoidRootPart")
                                        local v412 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil

                                        if v408 ~= char then
                                            if not v412 then
                                                break
                                            end

                                            do
                                                local position = v412.Position
                                                local v414 = position ~= nil
                                                    and Effects.NEAR < Effects.CamDistance(position)
                                                if v414 then
                                                    break
                                                end
                                            end
                                        end
                                    end

                                    if a314.status == "Caltrops" then
                                        if v408 and v408:IsA("Model") then
                                            Effects.CaltropStep(v408)
                                        end

                                        if v408 == char then
                                            Hud.Toast("CALTROPS", Color3.fromRGB(214, 180, 140), 0.9)
                                        end

                                        return
                                    end

                                    Effects.Status(v408, a314.status, (tonumber(a314.duration) or 1))

                                    if v408 == char and a314.status == "Burn" then
                                        Hud.Toast("BURNING", Color3.fromRGB(255, 140, 60), 1)
                                        return
                                    end

                                    if v408 == char and a314.status == "Snare" then
                                        Hud.Toast("SNARED", Color3.fromRGB(226, 196, 140), 1.2)
                                        return
                                    end
                                end
                            elseif a313 == "Charge" then
                                do
                                    local v415

                                    do
                                        local attacker = a314.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v415 = attacker.Character
                                            else
                                                v415 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v415 = nil
                                        end
                                    end

                                    if v415 and v415 ~= char and a314.on then
                                        local v417

                                        if typeof(v415) == "Instance" then
                                            if v415:IsA("Player") then
                                                v417 = v415.Character
                                            else
                                                v417 = if v415:IsA("Model") then v415 else nil
                                            end
                                        else
                                            v417 = nil
                                        end

                                        local humanoidRootPart = v417 and v417:FindFirstChild("HumanoidRootPart")
                                        local v419 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                        local v420 = Combat.Kind(a314.weaponId)
                                        local weaponId = a314.weaponId

                                        do
                                            local v422 = Presentation.For(weaponId, v420)

                                            if a314.kind == "Draw" then
                                                Util.Sound((v422.drawSound or "Bow_Draw"), v419)
                                                return
                                            end

                                            if a314.kind == "Heavy" or a314.kind == "Lunge" then
                                                Util.Sound((v422.chargeSound or "Charge_Up"), v419)
                                                return
                                            end

                                            if a314.kind == "Throw" then
                                                Util.Sound((v422.windupSound or "Throw_Windup"), v419)
                                                return
                                            end
                                        end
                                    end
                                end
                            elseif a313 == "Reload" then
                                do
                                    local v423

                                    do
                                        local attacker = a314.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v423 = attacker.Character
                                            else
                                                v423 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v423 = nil
                                        end
                                    end

                                    if v423 and v423 ~= char then
                                        do
                                            local v425 = Combat.Kind(a314.weaponId) or "Crossbow"
                                            local weaponId = a314.weaponId
                                            local v427 = Presentation.For(weaponId, v425)

                                            task.delay(
                                                0.5,
                                                function()
                                                    --[[
                                                      line: 1314
                                                      upvalues:
                                                        Util (copy, index: 1)
                                                        v427 (copy, index: 2)
                                                        v423 (copy, index: 3)
                                                    ]]
                                                    local v428
                                                    local sound = Util.Sound
                                                    local reloadSound = v427.reloadSound or "Crossbow_Reload"

                                                    if typeof(v423) == "Instance" then
                                                        if v423:IsA("Player") then
                                                            v428 = v423.Character
                                                        else
                                                            v428 = if v423:IsA("Model") then v423 else nil
                                                        end
                                                    else
                                                        v428 = nil
                                                    end

                                                    local humanoidRootPart = v428
                                                        and v428:FindFirstChild("HumanoidRootPart")
                                                    local v432 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound(reloadSound, v432)
                                                end
                                            )
                                        end

                                        return
                                    end
                                end
                            elseif a313 == "Block" then
                                do
                                    local v433

                                    do
                                        local attacker = a314.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v433 = attacker.Character
                                            else
                                                v433 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v433 = nil
                                        end
                                    end

                                    if v433 and v433 ~= char and a314.on then
                                        do
                                            local timestamp4 = os.clock()

                                            if 0.5 <= timestamp4 - (v309[v433] or -math.huge) then
                                                local v436
                                                v309[v433] = timestamp4

                                                do
                                                    local sound = Util.Sound

                                                    if typeof(v433) == "Instance" then
                                                        if v433:IsA("Player") then
                                                            v436 = v433.Character
                                                        else
                                                            v436 = if v433:IsA("Model") then v433 else nil
                                                        end
                                                    else
                                                        v436 = nil
                                                    end

                                                    local humanoidRootPart = v436
                                                        and v436:FindFirstChild("HumanoidRootPart")
                                                    local v439 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound("Block_Up", v439)

                                                    return
                                                end
                                            end
                                        end
                                    end
                                end
                            elseif a313 == "Use" then
                                do
                                    local v440

                                    do
                                        local attacker = a314.attacker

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
                                            local v442
                                            local v443 = Combat.Kind(a314.weaponId) or "Herbs"
                                            local weaponId = a314.weaponId
                                            local v445 = Presentation.For(weaponId, v443)

                                            if v443 == "Trap" and not Util.IsTeammate(v440) then
                                                return
                                            end

                                            do
                                                local sound = Util.Sound
                                                local useSound = v445.useSound or "Bandage_Wrap"

                                                if typeof(a314.position) ~= "Vector3" then
                                                    local v448

                                                    if typeof(v440) == "Instance" then
                                                        if v440:IsA("Player") then
                                                            v448 = v440.Character
                                                        else
                                                            v448 = if v440:IsA("Model") then v440 else nil
                                                        end
                                                    else
                                                        v448 = nil
                                                    end

                                                    do
                                                        local humanoidRootPart = v448
                                                            and v448:FindFirstChild("HumanoidRootPart")
                                                        v442 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    end
                                                else
                                                    v442 = a314.position
                                                end

                                                sound(useSound, v442)

                                                return
                                            end
                                        end
                                    end
                                end
                            elseif a313 == "Equip" then
                                do
                                    local v450

                                    do
                                        local attacker = a314.attacker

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

                                    if v450 and v450 ~= char then
                                        local v452
                                        local v453 = Combat.Kind(a314.weaponId) or "Sword"
                                        local weaponId = a314.weaponId
                                        local v455 = Presentation.For(weaponId, v453)

                                        do
                                            local sound = Util.Sound
                                            local equip = v455.equip or "Equip_Item"

                                            if typeof(v450) == "Instance" then
                                                if v450:IsA("Player") then
                                                    v452 = v450.Character
                                                else
                                                    v452 = if v450:IsA("Model") then v450 else nil
                                                end
                                            else
                                                v452 = nil
                                            end

                                            local humanoidRootPart = v452 and v452:FindFirstChild("HumanoidRootPart")
                                            local v459 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                            sound(equip, v459, {Volume = 0.7})

                                            return
                                        end
                                    end
                                end
                            elseif a313 == "Denied" then
                                if a314.reason == "NotEquipped" then
                                    v37.denied += 1

                                    do
                                        local v460 = v32

                                        if v460 and v460.Parent == v28.char then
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
                                                v32 = v460
                                                count += 1
                                                v36[v460] = count
                                                timestamp = os.clock()
                                                v37.requests += 1
                                                enforceWant()

                                                local v463 = v32

                                                if v463 and v27 then
                                                    timestamp2 = os.clock()
                                                    send("Equip", {tool = v463, seq = count})
                                                end
                                            end
                                        end
                                    end

                                    return
                                end

                                do
                                    local handler = v28.handler

                                    if handler and type(handler.OnDenied) == "function" then
                                        handler:OnDenied(a314.reason)
                                        return
                                    end
                                end

                                if a314.reason == "NoCharges" then
                                    Hud.Toast("NONE LEFT THIS ROUND", Color3.fromRGB(255, 120, 90))
                                end
                            end
                        end
                    else
                        do
                            if const number = tonumber(a314.id) then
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

function v25.Start()
    --[[
      name: Start
      line: 1364
      upvalues:
        Net (copy, index: 1)
        v27 (ref,  index: 2)
        v28 (copy, index: 3)
        Hud (copy, index: 4)
        Guard (copy, index: 5)
        Poses (copy, index: 6)
        World (copy, index: 7)
        Quality (copy, index: 8)
        Touch (copy, index: 9)
        dispatch (copy, index: 10)
        onHitConfirm (copy, index: 11)
        onDamageTaken (copy, index: 12)
        onCombatFX (copy, index: 13)
        Metrics (copy, index: 14)
        Util (copy, index: 15)
        players (copy, index: 16)
        localPlayer (copy, index: 17)
        Combat (copy, index: 18)
        Presentation (copy, index: 19)
        Keybinds (copy, index: 20)
        onInputBegan (copy, index: 21)
        onInputEnded (copy, index: 22)
        userInputService (copy, index: 23)
        releaseHeld (copy, index: 24)
        runService (copy, index: 25)
        count (ref,  index: 26)
        timestamp (ref,  index: 27)
        isBusy (ref,  index: 28)
        reconcileEquip (copy, index: 29)
        refreshEquipped (copy, index: 30)
        timestamp2 (ref,  index: 31)
        v32 (ref,  index: 32)
        v37 (copy, index: 33)
        send (copy, index: 34)
        queueReconcile (copy, index: 35)
        copyDecoy (copy, index: 36)
        v256 (ref,  index: 37)
        onCharacter (copy, index: 38)
        autoDraw (copy, index: 39)
        combatDrawToken (ref,  index: 40)
        v36 (copy, index: 41)
        enforceWant (copy, index: 42)
        drawTool (copy, index: 43)
        v25 (copy, index: 44)
        InputStats (ref,  index: 45)
        v23 (copy, index: 46)
        setSpeed (copy, index: 47)
    ]]
    local v466 = false
    local fx2 = nil
    local v468 = Net.UnreliableEvent("CombatFXU")

    v468.OnClientEvent:Connect(
        function(a469, a470)
            --[[
              line: 1370
              upvalues:
                v466 (ref, index: 1)
                fx2 (ref, index: 2)
            ]]
            if v466 and fx2 then
                fx2(a469, a470)
            end
        end
    )

    v27 = Net.Event("WeaponAction")
    local v471 = Net.Event("HitConfirm")
    local v472 = Net.Event("DamageTaken")
    local v473 = Net.Event("CombatFX")
    v28.shotId = math.floor((workspace:GetServerTimeNow() % 1e+05) * 10)
    Hud.Init()
    Guard.Init()
    Poses.Init()
    World.Init()
    Quality.Start()
    Touch.Start(dispatch)

    v471.OnClientEvent:Connect(
        function(a474)
            --[[
              line: 1389
              upvalues:
                onHitConfirm (copy, index: 1)
            ]]
            local success, result = pcall(onHitConfirm, a474)
            if not success then
                warn("[Combat] HitConfirm error:", result)
            end
        end
    )

    v472.OnClientEvent:Connect(
        function(a477)
            --[[
              line: 1395
              upvalues:
                onDamageTaken (copy, index: 1)
            ]]
            local success, result = pcall(onDamageTaken, a477)
            if not success then
                warn("[Combat] DamageTaken error:", result)
            end
        end
    )

    local function fx(a481, a482)
        --[[
          name: fx
          line: 1401
          upvalues:
            onCombatFX (copy, index: 1)
            Metrics (copy, index: 2)
        ]]
        local v483
        local timestamp = os.clock()
        local success, result = pcall(onCombatFX, a481, a482)
        local addFx = Metrics.AddFx
        local elapsedTime = os.clock() - timestamp

        if type(a481) ~= "string" then
            v483 = nil
        else
            v483 = a481
        end

        addFx(elapsedTime, v483)

        if not success then
            warn("[Combat] CombatFX error:", a481, result)
        end
    end

    v473.OnClientEvent:Connect(fx)
    fx2 = fx
    v466 = true
    local v489 = Net.Event("AnimRelay")
    Util.SetAnimRelay(v489)

    v489.OnClientEvent:Connect(
        function(a490, a491, a492, a493, a494, a495)
            --[[
              line: 1417
              upvalues:
                v28 (copy, index: 1)
                Util (copy, index: 2)
            ]]
            if typeof(a490) ~= "Instance" or not a490:IsA("Model") or a490 == v28.char or type(a492) ~= "string" then
                return
            end

            local humanoid = a490:FindFirstChildOfClass("Humanoid")
            local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")

            if not animator or not a490:IsDescendantOf(workspace) then
                return
            end

            local v498

            if type(a493) ~= "number" then
                v498 = 1
            else
                v498 = a493
            end

            if a491 == "Play" then
                Util.PlayAnim(animator, a492, v498, tonumber(a494), (tonumber(a495)))
                return
            end

            if a491 == "Hold" then
                Util.PlayHold(animator, a492, v498)
                return
            end

            if a491 == "Stop" then
                Util.StopAnim(animator, a492, (tonumber(a494)))
            end
        end
    )

    local v499 = {}

    task.spawn(
        function()
            --[[
              line: 1438
              upvalues:
                players (copy, index: 1)
                localPlayer (copy, index: 2)
                Combat (copy, index: 3)
                Presentation (copy, index: 4)
                v499 (copy, index: 5)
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
                                local v512 = Combat.Kind(weaponId)
                                hold = Presentation.For(weaponId, v512).hold
                            end
                        else
                            hold = nil
                        end

                        local v513 = false
                        local v514 = v499[character]

                        if v514 and v514 ~= hold then
                            Util.StopAnim(instance, v514, 0.15)
                            v499[character] = nil
                        end

                        if hold then
                            local track = Util.GetTrack(instance, hold)

                            if track and not track.IsPlaying then
                                Util.PlayAnim(instance, hold, 1, 0.2)
                            end

                            v513 = true
                        end

                        if v513 then
                            v499[character] = hold
                        end
                    end
                end

                for v516 in v499 do
                    if not v516.Parent then
                        v499[v516] = nil
                    end
                end
            end
        end
    )

    Keybinds.OnInput("Began", onInputBegan)
    Keybinds.OnInput("Ended", onInputEnded)
    userInputService.WindowFocusReleased:Connect(releaseHeld)
    local v517 = 0

    runService.Heartbeat:Connect(
        function()
            --[[
              line: 1484
              upvalues:
                count (ref,  index: 1)
                localPlayer (copy, index: 2)
                v517 (ref,  index: 3)
                timestamp (ref,  index: 4)
                isBusy (ref,  index: 5)
                reconcileEquip (copy, index: 6)
                refreshEquipped (copy, index: 7)
                timestamp2 (ref,  index: 8)
                v32 (ref,  index: 9)
                v28 (copy, index: 10)
                v37 (copy, index: 11)
                v27 (ref,  index: 12)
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

                if not (count <= equipAck) and v517 ~= count then
                    local timestamp3 = os.clock()

                    if not (4 <= timestamp3 - timestamp) then
                        if 1 <= timestamp3 - timestamp2
                            and v32
                            and v28.hum ~= nil
                            and 0 < v28.hum.Health
                            and v28.char ~= nil
                            and (v28.char.Parent ~= nil)
                        then
                            v37.resent += 1
                            local v521 = v32

                            if v521 and v27 then
                                timestamp2 = os.clock()
                                send("Equip", {tool = v521, seq = count})
                            end
                        end
                    else
                        v517 = count

                        if not isBusy then
                            isBusy = true

                            task.defer(
                                function()
                                    --[[
                                      line: 563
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

    local v524 = false

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 1502
              upvalues:
                copyDecoy (copy, index: 1)
                v256 (ref,  index: 2)
                v28 (copy, index: 3)
                Util (copy, index: 4)
                v524 (ref,  index: 5)
                Hud (copy, index: 6)
                localPlayer (copy, index: 7)
                Touch (copy, index: 8)
            ]]
            local v526
            copyDecoy()

            if v256 then
                return
            end

            local handler = v28.handler

            if handler
                and v28.hum ~= nil
                and 0 < v28.hum.Health
                and v28.char ~= nil
                and v28.char.Parent ~= nil
            then
                local success, result = pcall(
                    function()
                        --[[
                          line: 1511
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

            local v530 = not Util.CanAct()

            if v530 ~= v524 then
                v524 = v530
                Hud.SetFrozen(v530)

                if v530 and not v256 then
                    local handler2 = v28.handler

                    if handler2 and type(handler2.Interrupt) == "function" then
                        pcall(
                            function()
                                --[[
                                  line: 834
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
                v526 = combatMode == true
            else
                v526 = localPlayer:GetAttribute("State") == "Match"
            end

            local v533 = not Util.IsMouseUnlocked() and localPlayer:GetAttribute("MenuOpen") ~= true
            local setVisible = Hud.SetVisible
            local v535 = v533
                and v28.hum ~= nil
                and 0 < v28.hum.Health
                and v28.char ~= nil
                and v28.char.Parent ~= nil
                and v526
            setVisible(v535)
            Touch.SetVisible(v533 and v526)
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
                  line: 702
                  upvalues:
                    localPlayer (copy, index: 1)
                    combatDrawToken2 (copy, index: 2)
                    v28 (copy, index: 3)
                    count (ref,  index: 4)
                    timestamp (ref,  index: 5)
                    v32 (ref,  index: 6)
                    v36 (copy, index: 7)
                    v37 (copy, index: 8)
                    enforceWant (copy, index: 9)
                    v27 (ref,  index: 10)
                    timestamp2 (ref,  index: 11)
                    send (copy, index: 12)
                    drawTool (copy, index: 13)
                    v25 (copy, index: 14)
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

                    local char = v28.char
                    local hum = v28.hum

                    if char
                        and hum
                        and 0 < hum.Health
                        and char == localPlayer.Character
                        and char:IsDescendantOf(workspace)
                    then
                        local tool = char:FindFirstChildOfClass("Tool")
                        local v543 = false

                        if tool ~= nil then
                            v543 = tool ~= nil and tool:IsA("Tool") and type(tool:GetAttribute("WeaponId")) == "string"
                            v543 = v543 and tool:GetAttribute("DrawToken") == combatDrawToken2
                        end

                        if v543 then
                            local v544 = false
                            local equipAck = localPlayer:GetAttribute("EquipAck")

                            if type(equipAck) ~= "number" then
                                equipAck = 0
                            end

                            if equipAck < count then
                                v544 = os.clock() - timestamp < 4
                            end

                            if not v544 then
                                local equipSlot = localPlayer:GetAttribute("EquipSlot")

                                if type(equipSlot) == "number" then
                                    if 0 < equipSlot then
                                        return
                                    end
                                end

                                if 0.5 < os.clock() - timestamp4 then
                                    local timestamp5 = os.clock()
                                    v32 = tool
                                    count += 1
                                    v36[tool] = count
                                    timestamp = os.clock()
                                    v37.requests += 1
                                    enforceWant()

                                    if const v548 = v32 then
                                        if v27 then
                                            timestamp2 = os.clock()
                                            send("Equip", {tool = v548, seq = count})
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

                        if not v543 then
                            if type(combatDrawSlot) ~= "number" and type(combatDrawSlot) ~= "string" then
                                combatDrawSlot = 1
                            end

                            if const v549 = drawTool(combatDrawSlot, combatDrawToken2) then
                                v25.Equip(v549)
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
                  line: 1541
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
              line: 1547
              upvalues:
                localPlayer (copy, index: 1)
                InputStats (ref,  index: 2)
                Util (copy, index: 3)
                v25 (copy, index: 4)
                v23 (copy, index: 5)
                setSpeed (copy, index: 6)
            ]]
            local core = localPlayer:WaitForChild("PlayerScripts"):WaitForChild("Core", 30)
            local inputStats = core and core:WaitForChild("InputStats", 30)

            if inputStats and inputStats:IsA("ModuleScript") then
                local inputStats2 = inputStats
                local InputStats2 = require(inputStats2)
                InputStats = InputStats2
                InputStats2.Watch(Util, 512)
                InputStats2.Watch(v25, 1024)

                for _, v557 in v23 do
                    InputStats2.Watch(v557, 1024)
                end

                local probe = InputStats2.PROBE
                InputStats2.Hooked(Util.Recoil, probe.n, 1)
                InputStats2.Hooked(v23.Melee.Detect, probe.t, 1, 2, 3)
                InputStats2.Hooked(Util.AimDirection, probe.v)
                InputStats2.Hooked(setSpeed, probe.s, 1)
                InputStats2.Hooked(Util.RecoilSlow, probe.n, 1)
                InputStats2.Hooked(Util.Shake, probe.n, 1)
                probe.m = setmetatable({lastSwing = os.clock()}, v23.Melee)
                probe.ml = rawget(probe.m, "lastSwing")
            end
        end
    )
end

function v25.PlayFX(a559, a560)
    --[[
      name: PlayFX
      line: 1575
      upvalues:
        onCombatFX (copy, index: 1)
    ]]
    local success, result = pcall(onCombatFX, a559, a560)
    if not success then
        warn("[Combat] replay FX error:", a559, result)
    end
end

function v25.SetReplayHud(replayHud)
    --[[
      name: SetReplayHud
      line: 1585
      upvalues:
        v256 (ref,  index: 1)
        Touch (copy, index: 2)
        dropHandler (copy, index: 3)
        v28 (copy, index: 4)
        refreshEquipped (copy, index: 5)
    ]]
    if v256 == replayHud then
        return
    end

    v256 = replayHud

    if replayHud then
        Touch.SetVisible(false)
        return
    end

    pcall(dropHandler)
    v28.tool = nil
    pcall(refreshEquipped)
end

function v25.ReplayHitConfirm(a564)
    --[[
      name: ReplayHitConfirm
      line: 1599
      upvalues:
        onHitConfirm (copy, index: 1)
    ]]
    local success, result = pcall(onHitConfirm, a564)
    if not success then
        warn("[Combat] replay HitConfirm error:", result)
    end
end

function v25.ReplayDamageTaken(a567)
    --[[
      name: ReplayDamageTaken
      line: 1606
      upvalues:
        onDamageTaken (copy, index: 1)
    ]]
    local success, result = pcall(onDamageTaken, a567)
    if not success then
        warn("[Combat] replay DamageTaken error:", result)
    end
end

function v25.State()
    --[[
      name: State
      line: 1614
      upvalues:
        v32 (ref,  index: 13)
        v28 (copy, index: 14)
        count (ref,  index: 15)
        localPlayer (copy, index: 16)
        timestamp (ref,  index: 17)
        v37 (copy, index: 18)
        v236 (copy, index: 19)
    ]]
    local equipAck
    local equipAck2
    local v572 = v32
    local v573 = v28
    local v574 = {kind = v573.kind, speed = if v573.hum then v573.hum.WalkSpeed else nil}
    v574.shotId = v573.shotId
    v574.tool = v573.tool and v573.tool.Name or nil
    v574.wantSlot = not v572 and 0 or v572:GetAttribute("SlotIndex")
    v574.equipSeq = count
    local equipAck3 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck3) ~= "number" then
        equipAck = 0
    else
        equipAck = equipAck3
    end

    v574.equipAck = equipAck
    local equipAck4 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck4) ~= "number" then
        equipAck2 = 0
    else
        equipAck2 = equipAck4
    end

    local equipPending = equipAck2 < count and os.clock() - timestamp < 4
    v574.equipPending = equipPending
    v574.equipStats = table.clone(v37)
    v574.inputs = v236.n
    v574.lastInput = v236.last

    return v574
end

return v25