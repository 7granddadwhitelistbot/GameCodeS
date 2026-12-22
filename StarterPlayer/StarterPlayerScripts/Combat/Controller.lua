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
local SkinShot = require(shared:WaitForChild("SkinShot"))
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
local v26 = {Melee = require(script.Parent.Handlers.Melee), Bow = require(script.Parent.Handlers.Bow), Gun = require(script.Parent.Handlers.Gun), Throw = require(script.Parent.Handlers.Throw), Use = require(script.Parent.Handlers.Use)}
local v27 = {Fists = "Melee", Sword = "Melee", Axe = "Melee", Spear = "Melee", Dagger = "Melee", Club = "Melee", Shield = "Melee", Gauntlets = "Melee", Scythe = "Melee", Katana = "Melee", Hatchets = "Melee", Bow = "Bow", Crossbow = "Gun", Musket = "Gun", Pistol = "Gun", Blunderbuss = "Gun", Knives = "Throw", Javelin = "Throw", Sling = "Throw", Bomb = "Throw", Herbs = "Use", Trap = "Use", Horn = "Use"}
local v28 = {}
local localPlayer = players.LocalPlayer
local v30 = nil
local v31 = {char = nil, hum = nil, root = nil, animator = nil, handler = nil, tool = nil, kind = nil, baseSpeed = 1, shotId = 0, lastSpeed = -1, killStreak = 0, lastKillAt = 0, pressed = {}, speed = {}, conns = {}}

local function alive()
    --[[
      name: alive
      line: 115
      upvalues:
        v31 (copy, index: 1)
    ]]
    return v31.hum ~= nil and 0 < v31.hum.Health and v31.char ~= nil and (v31.char.Parent ~= nil)
end

local function combatMode()
    --[[
      name: combatMode
      line: 121
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    local combatMode = localPlayer:GetAttribute("CombatMode")
    if combatMode == nil then
        return localPlayer:GetAttribute("State") == "Match"
    end

    return combatMode == true
end

local v35 = nil
local count = 0
local timestamp = 0
local timestamp2 = 0
local v39 = setmetatable({}, {__mode = "k"})
local v40 = {requests = 0, stale = 0, adopted = 0, resent = 0, reasked = 0, denied = 0}
local timestamp3 = -math.huge
local InputStats = nil

local _ = setmetatable(
    {},
    {
        __index = (function(self, key)
            --[[
              name: __index
              line: 157
              upvalues:
                InputStats (ref,  index: 1)
                v31 (copy, index: 2)
            ]]
            if InputStats then
                InputStats.Note(128)
            end

            return v31[key]
        end),
        __newindex = (function(self, key, value)
            --[[
              name: __newindex
              line: 163
              upvalues:
                InputStats (ref,  index: 1)
                v31 (copy, index: 2)
            ]]
            if InputStats then
                InputStats.Note(128)
            end

            v31[key] = value
        end)
    }
)

local v49 = {}
local v50 = {}
local v51 = {shotId = 0, speed = {[v50] = true}}
local v52 = {shotId = 0, speed = {[v50] = true}}
local v53 = {shotId = 0, speed = {[v50] = true}}
local v54 = {shotId = 0, speed = {[v50] = true}}
local v55 = {shotId = 0, speed = {[v50] = true}}
local v56 = {shotId = 0, speed = {[v50] = true}}
local v57 = {shotId = 0, speed = {[v50] = true}}
local v58 = {shotId = 0, speed = {[v50] = true}}
local v59 = {shotId = 0, speed = {[v50] = true}}
local v60 = {shotId = 0, speed = {[v50] = true}}
local v61 = {shotId = 0, speed = {[v50] = true}}
local v62 = {v59, v54, v61, v57, v51, v55, v58, v60, v52, v56, v53}
local v63 = {shotId = 0}

local function copyDecoy()
    --[[
      name: copyDecoy
      line: 198
      upvalues:
        v49 (copy, index: 1)
        v63 (copy, index: 2)
        v31 (copy, index: 3)
        v62 (copy, index: 4)
        v50 (copy, index: 5)
        InputStats (ref,  index: 6)
    ]]
    local v65 = v49.lastSwing ~= v63.lastSwing or v49.holding ~= v63.holding
    local handler = v31.handler
    v49.lastSwing = if handler then rawget(handler, "lastSwing") else nil
    v49.holding = if handler then rawget(handler, "holding") else nil

    for _, v68 in v62 do
        if v68.handler ~= v63.handler or v68.shotId ~= v63.shotId or v68.speed[v50] ~= true then
            v65 = true
            v68.speed[v50] = true
        end

        v68.handler = if handler then v49 else nil
        v68.shotId = v31.shotId
    end

    if v65 and InputStats then
        InputStats.Note(256)
    end

    v63.handler = if handler then v49 else nil
    v63.shotId = v31.shotId
    v63.lastSwing = v49.lastSwing
    v63.holding = v49.holding
end

local function send(a70, a71)
    --[[
      name: send
      line: 220
      upvalues:
        InputStats (ref,  index: 1)
        v39 (copy, index: 2)
        v30 (ref,  index: 3)
    ]]
    if InputStats then
        InputStats.Caller(8192)
    end

    local tool = a71.tool

    if tool and v39[tool] then
        a71.eq = v39[tool]
    end

    a71.ct = os.clock()
    local dir = a71.dir

    if typeof(dir) == "Vector3" then
        a71.q = (dir.X * 3) + (dir.Y * 5) + (dir.Z * 7)
    end

    v30:FireServer(a70, a71)
end

local function nextId()
    --[[
      name: nextId
      line: 240
      upvalues:
        v31 (copy, index: 1)
    ]]
    v31.shotId += 1
    return v31.shotId
end

local v75 = {Aim = "Aim", Draw = "Charge", Throw = "Charge", Charge = "Charge", Block = "Block", Reload = "Reload", Use = "Use"}

local function applySpeed()
    --[[
      name: applySpeed
      line: 251
      upvalues:
        v31 (copy, index: 1)
        v75 (copy, index: 2)
        Simulation (copy, index: 3)
    ]]
    local v77 = {Aim = false, Charge = false, Block = false, Reload = false, Use = false}

    for v78 in v31.speed do
        if const v79 = v75[v78] then
            v77[v79] = true
        end
    end

    for v80, v81 in v77 do
        Simulation.SetInput(v80, v81)
    end
end

local function setSpeed(key, value)
    --[[
      name: setSpeed
      line: 264
      upvalues:
        Util (copy, index: 1)
        v31 (copy, index: 2)
        applySpeed (copy, index: 3)
    ]]
    local v85 = Util.Probe(key, value)
    if v85 ~= nil then
        return v85
    end

    v31.speed[key] = value
    applySpeed()
    return if const v86 = Util.ProbeValues() then v86.k * (value or 1) else nil
end

local v87 = {}

local function emitView(a89, a90)
    --[[
      name: emitView
      line: 280
      upvalues:
        v87 (copy, index: 1)
    ]]
    for _, v92 in v87 do
        local success, result = pcall(v92, a89, a90)
        if not success then
            warn("[Combat] view event listener error:", result)
        end
    end
end

function v28.OnViewEvent(target)
    --[[
      name: OnViewEvent
      line: 290
      upvalues:
        v87 (copy, index: 1)
    ]]
    table.insert(v87, target)
    return function()
        --[[
          line: 292
          upvalues:
            v87 (copy, index: 1)
            target (copy, index: 2)
        ]]
        if const index = table.find(v87, target) then
            table.remove(v87, index)
        end
    end
end

local function presetFor(a98, a99)
    --[[
      name: presetFor
      line: 300
      upvalues:
        Presentation (copy, index: 1)
    ]]
    return Presentation.For(a99, a98)
end

local function modelOf(a101)
    --[[
      name: modelOf
      line: 304
    ]]
    if typeof(a101) ~= "Instance" then
        return nil
    end

    if a101:IsA("Player") then
        return a101.Character
    end

    if a101:IsA("Model") then
        return a101
    end

    return nil
end

local function rootOf(a103)
    --[[
      name: rootOf
      line: 317
    ]]
    local v104

    if typeof(a103) == "Instance" then
        if a103:IsA("Player") then
            v104 = a103.Character
        else
            v104 = if a103:IsA("Model") then a103 else nil
        end
    else
        v104 = nil
    end

    local humanoidRootPart = v104 and v104:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
        return humanoidRootPart
    end

    return nil
end

local function toolOf(a107)
    --[[
      name: toolOf
      line: 323
    ]]
    return a107 and a107:FindFirstChildOfClass("Tool") or nil
end

local function isFar(a109)
    --[[
      name: isFar
      line: 327
      upvalues:
        Effects (copy, index: 1)
    ]]
    return a109 ~= nil and Effects.NEAR < Effects.CamDistance(a109)
end

local function nameOf(character)
    --[[
      name: nameOf
      line: 331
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
      line: 348
      upvalues:
        v31 (copy, index: 1)
        applySpeed (copy, index: 2)
    ]]
    if const handler = v31.handler then
        v31.handler = nil
        pcall(
            function()
                --[[
                  line: 352
                  upvalues:
                    handler (copy, index: 1)
                ]]
                handler:Unequip()
            end
        )
    end

    table.clear(v31.pressed)
    table.clear(v31.speed)
    applySpeed()
end

local function refreshEquipped()
    --[[
      name: refreshEquipped
      line: 361
      upvalues:
        v31 (copy, index: 1)
        localPlayer (copy, index: 2)
        applySpeed (copy, index: 3)
        Hud (copy, index: 4)
        Touch (copy, index: 5)
        v35 (ref,  index: 6)
        Combat (copy, index: 7)
        Weapons (copy, index: 8)
        v26 (copy, index: 9)
        v27 (copy, index: 10)
        Presentation (copy, index: 11)
        send (copy, index: 12)
        nextId (copy, index: 13)
        setSpeed (copy, index: 14)
        alive (copy, index: 15)
        emitView (copy, index: 16)
        Util (copy, index: 17)
    ]]
    local char = v31.char

    if char and v31.hum ~= nil and 0 < v31.hum.Health and v31.char ~= nil and (v31.char.Parent ~= nil) then
        local combatMode = localPlayer:GetAttribute("CombatMode")
        local v119 = if combatMode == nil then localPlayer:GetAttribute("State") == "Match" else combatMode == true
        if v119 then
            local v120 = if v35 and v35.Parent == char then v35 else char:FindFirstChildOfClass("Tool")

            if v120 == v31.tool and v31.handler then
                return
            elseif const handler = v31.handler then
                v31.handler = nil
                pcall(
                    function()
                        --[[
                          line: 352
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Unequip()
                    end
                )
            end

            table.clear(v31.pressed)
            table.clear(v31.speed)
            applySpeed()
            v31.tool = v120
            local v122 = Combat.FISTS_ID

            if v120 then
                v122 = v120:GetAttribute("WeaponId")

                if type(v122) ~= "string" or not Weapons.Get(v122) then
                    Hud.SetStyle("Dot")
                    return
                end
            end

            local def = Weapons.Get(v122)
            local tuning = Combat.Tuning(v122)
            local kind = Combat.Kind(v122) or "Fists"
            v31.kind = kind
            v31.baseSpeed = tuning.speedMult or 1
            applySpeed()
            local v126 = v26[v27[kind] or ""]
            if not v126 then
                Hud.SetStyle("Dot")
                return
            end

            local v127 = {player = localPlayer, char = char, hum = v31.hum, root = v31.root, animator = v31.animator, tool = v120, weaponId = v122, def = def, tuning = tuning, kind = kind, preset = Presentation.For(v122, kind), send = send, nextId = nextId, setSpeed = setSpeed, alive = alive, emit = emitView}
            local handler2 = v126.new(v127)
            v31.handler = handler2
            Hud.SetPips(0, 0)
            Hud.SetArc(nil)
            local setWeapon = Touch.SetWeapon
            local v130 = if v120 then kind else nil
            setWeapon(v130, tuning)
            local success, result = pcall(
                function()
                    --[[
                      line: 423
                      upvalues:
                        handler2 (copy, index: 1)
                    ]]
                    handler2:Equip()
                end
            )
            if not success then
                warn("[Combat] equip error:", result)
            end

            local v133 = Util.GuardRecovery(v120)

            if 0 < v133 then
                Hud.SetArc(v133, Color3.fromRGB(150, 196, 236))
            end

            return
        end
    end

    v31.baseSpeed = 1

    if const handler = v31.handler then
        v31.handler = nil
        pcall(
            function()
                --[[
                  line: 352
                  upvalues:
                    handler (copy, index: 1)
                ]]
                handler:Unequip()
            end
        )
    end

    table.clear(v31.pressed)
    table.clear(v31.speed)
    applySpeed()
    v31.tool = nil
    v31.kind = nil
    Hud.SetStyle("Dot")
    Hud.SetPips(0, 0)
    Hud.SetArc(nil)
    Touch.SetWeapon(nil)
end

local function isWeaponTool(a136)
    --[[
      name: isWeaponTool
      line: 438
    ]]
    return a136 ~= nil and a136:IsA("Tool") and type(a136:GetAttribute("WeaponId")) == "string"
end

local function backpack()
    --[[
      name: backpack
      line: 445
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
      line: 461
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
      line: 467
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
      line: 471
      upvalues:
        v31 (copy, index: 1)
        backpack (copy, index: 2)
    ]]
    local v151 = {v31.char, (backpack())}

    for _, v153 in v151 do
        if v153 then
            for _, child in v153:GetChildren() do
                local v156 = child ~= nil and child:IsA("Tool") and type(child:GetAttribute("WeaponId")) == "string"

                if v156 and child:GetAttribute("SlotIndex") == equipSlot then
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
      line: 485
      upvalues:
        v31 (copy, index: 1)
        v35 (ref,  index: 2)
        backpack (copy, index: 3)
    ]]
    local char = v31.char
    local hum = v31.hum
    local v160 = v35

    if not char or not hum or hum.Health <= 0 or not v160 then
        return
    end

    local parent = backpack()

    if v160.Parent ~= char and v160.Parent ~= parent then
        v35 = nil
        return
    end

    if v160.Parent ~= char then
        hum:EquipTool(v160)
    end

    if parent then
        for _, child in char:GetChildren() do
            if child ~= v160 then
                local v164 = child ~= nil and child:IsA("Tool") and type(child:GetAttribute("WeaponId")) == "string"
                if not v164 then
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
      line: 507
      upvalues:
        v35 (ref,  index: 1)
        v30 (ref,  index: 2)
        timestamp2 (ref,  index: 3)
        send (copy, index: 4)
        count (ref,  index: 5)
    ]]
    local v166 = v35

    if v166 and v30 then
        timestamp2 = os.clock()
        send("Equip", {tool = v166, seq = count})
    end
end

local function requestEquip(key)
    --[[
      name: requestEquip
      line: 516
      upvalues:
        v35 (ref,  index: 1)
        count (ref,  index: 2)
        v39 (copy, index: 3)
        timestamp (ref,  index: 4)
        v40 (copy, index: 5)
        enforceWant (copy, index: 6)
        v30 (ref,  index: 7)
        timestamp2 (ref,  index: 8)
        send (copy, index: 9)
    ]]
    v35 = key
    count += 1
    v39[key] = count
    timestamp = os.clock()
    v40.requests += 1
    enforceWant()
    local v169 = v35

    if v169 and v30 then
        timestamp2 = os.clock()
        send("Equip", {tool = v169, seq = count})
    end
end

local function reconcileEquip()
    --[[
      name: reconcileEquip
      line: 527
      upvalues:
        v31 (copy, index: 1)
        backpack (copy, index: 2)
        v35 (ref,  index: 3)
        localPlayer (copy, index: 4)
        count (ref,  index: 5)
        timestamp (ref,  index: 6)
        enforceWant (copy, index: 7)
        toolInSlot (copy, index: 8)
        v40 (copy, index: 9)
        v39 (copy, index: 10)
        timestamp3 (ref,  index: 11)
        v30 (ref,  index: 12)
        timestamp2 (ref,  index: 13)
        send (copy, index: 14)
    ]]
    local char = v31.char
    local hum = v31.hum

    if not char or not hum or hum.Health <= 0 then
        return
    end

    local equipAck
    local v174
    local instance = backpack()

    if v35 and v35.Parent ~= char and v35.Parent ~= instance then
        v35 = nil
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
        v174 = toolInSlot(equipSlot)
    else
        v174 = nil
    end

    if v174 then
        if v35 ~= v174 then
            if v35 ~= nil then
                v40.adopted += 1
            end

            v35 = v174
            local v178 = v39[v174] or count
            v39[v174] = v178
        end

        enforceWant()

        return
    end

    if v35 and 2 < os.clock() - timestamp3 then
        timestamp3 = os.clock()
        v40.reasked += 1
        local v179 = v35
        v35 = v179
        count += 1
        v39[v179] = count
        timestamp = os.clock()
        v40.requests += 1
        enforceWant()
        local v180 = v35

        if v180 and v30 then
            timestamp2 = os.clock()
            send("Equip", {tool = v180, seq = count})
        end
    end
end

local isBusy = false

local function queueReconcile()
    --[[
      name: queueReconcile
      line: 561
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
              line: 566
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

local function onToolAdded(a184)
    --[[
      name: onToolAdded
      line: 577
      upvalues:
        v35 (ref,  index: 1)
        v31 (copy, index: 2)
        v40 (copy, index: 3)
        isBusy (ref,  index: 4)
        reconcileEquip (copy, index: 5)
        refreshEquipped (copy, index: 6)
    ]]
    if a184 ~= v35 and a184.Parent == v31.char then
        local v185 = a184 ~= nil and a184:IsA("Tool") and type(a184:GetAttribute("WeaponId")) == "string"
        if v185 then
            v40.stale += 1

            if not isBusy then
                isBusy = true

                task.defer(
                    function()
                        --[[
                          line: 566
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

function v28.Equip(key)
    --[[
      name: Equip
      line: 587
      upvalues:
        v31 (copy, index: 1)
        backpack (copy, index: 2)
        v35 (ref,  index: 3)
        count (ref,  index: 4)
        v39 (copy, index: 5)
        timestamp (ref,  index: 6)
        v40 (copy, index: 7)
        enforceWant (copy, index: 8)
        v30 (ref,  index: 9)
        timestamp2 (ref,  index: 10)
        send (copy, index: 11)
        refreshEquipped (copy, index: 12)
    ]]
    local char = v31.char
    local hum = v31.hum

    if key and char and hum and not (hum.Health <= 0) then
        local v189 = key ~= nil and key:IsA("Tool") and type(key:GetAttribute("WeaponId")) == "string"
        if v189 then
            local instance = backpack()

            if key.Parent ~= char and key.Parent ~= instance then
                return false
            end

            if key == v35 then
                if key.Parent == char then
                    return true
                end
            end

            v35 = key
            count += 1
            v39[key] = count
            timestamp = os.clock()
            v40.requests += 1
            enforceWant()
            local v191 = v35

            if v191 and v30 then
                timestamp2 = os.clock()
                send("Equip", {tool = v191, seq = count})
            end

            refreshEquipped()

            return true
        end
    end

    return false
end

function v28.Wanted()
    --[[
      name: Wanted
      line: 605
      upvalues:
        v35 (ref, index: 1)
    ]]
    return v35
end

local function onCharacter(char: Model?)
    --[[
      name: onCharacter
      line: 609
      upvalues:
        v31 (copy, index: 1)
        applySpeed (copy, index: 2)
        v35 (ref,  index: 3)
        Util (copy, index: 4)
        Combat (copy, index: 5)
        v30 (ref,  index: 6)
        v40 (copy, index: 7)
        isBusy (ref,  index: 8)
        reconcileEquip (copy, index: 9)
        refreshEquipped (copy, index: 10)
        Hud (copy, index: 11)
        Touch (copy, index: 12)
    ]]
    for _, conn in v31.conns do
        conn:Disconnect()
    end

    table.clear(v31.conns)

    if const handler = v31.handler then
        v31.handler = nil
        pcall(
            function()
                --[[
                  line: 352
                  upvalues:
                    handler (copy, index: 1)
                ]]
                handler:Unequip()
            end
        )
    end

    table.clear(v31.pressed)
    table.clear(v31.speed)
    applySpeed()
    v31.char = char
    v35 = nil
    v31.tool = nil
    v31.lastSpeed = -1
    v31.killStreak = 0
    local humanoid = char:WaitForChild("Humanoid", 10)
    local instance = char:WaitForChild("HumanoidRootPart", 10)

    if not humanoid or not instance then
        return
    end

    v31.hum = humanoid
    v31.root = instance
    local animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 5)
    v31.animator = if animator and animator:IsA("Animator") then animator else nil

    if v31.animator then
        task.spawn(Util.Preload, v31.animator)
    end

    table.insert(
        v31.conns,
        char.ChildAdded:Connect(
            function(child: Instance)
                --[[
                  line: 635
                  upvalues:
                    Combat (copy, index: 1)
                    char (copy, index: 2)
                    v30 (ref,  index: 3)
                    v35 (ref,  index: 4)
                    v31 (copy, index: 5)
                    v40 (copy, index: 6)
                    isBusy (ref,  index: 7)
                    reconcileEquip (copy, index: 8)
                    refreshEquipped (copy, index: 9)
                ]]
                if child:IsA("Tool") then
                    Combat.BindOffHand(child, char)

                    if v30 then
                        local v201 = child ~= nil
                            and child:IsA("Tool")
                            and type(child:GetAttribute("WeaponId")) == "string"

                        if v201 and child ~= v35 and child.Parent == v31.char then
                            local v202 = child ~= nil
                                and child:IsA("Tool")
                                and type(child:GetAttribute("WeaponId")) == "string"
                            if v202 then
                                v40.stale += 1

                                if not isBusy then
                                    isBusy = true

                                    task.defer(
                                        function()
                                            --[[
                                              line: 566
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
        v31.conns,
        char.ChildRemoved:Connect(
            function(child: Instance)
                --[[
                  line: 644
                  upvalues:
                    v35 (ref,  index: 1)
                    isBusy (ref,  index: 2)
                    reconcileEquip (copy, index: 3)
                    refreshEquipped (copy, index: 4)
                ]]
                if child:IsA("Tool") then
                    if child == v35 and not isBusy then
                        isBusy = true

                        task.defer(
                            function()
                                --[[
                                  line: 566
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
        v31.conns,
        humanoid.Died:Connect(
            function()
                --[[
                  line: 652
                  upvalues:
                    v31 (copy, index: 1)
                    applySpeed (copy, index: 2)
                    Hud (copy, index: 3)
                    Touch (copy, index: 4)
                ]]
                if const handler = v31.handler then
                    v31.handler = nil
                    pcall(
                        function()
                            --[[
                              line: 352
                              upvalues:
                                handler (copy, index: 1)
                            ]]
                            handler:Unequip()
                        end
                    )
                end

                table.clear(v31.pressed)
                table.clear(v31.speed)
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

    if instance and v30 then
        local v205 = instance ~= nil and instance:IsA("Tool") and type(instance:GetAttribute("WeaponId")) == "string"

        if v205 and instance ~= v35 and instance.Parent == v31.char then
            local v206 = instance ~= nil
                and instance:IsA("Tool")
                and type(instance:GetAttribute("WeaponId")) == "string"
            if v206 then
                v40.stale += 1

                if not isBusy then
                    isBusy = true

                    task.defer(
                        function()
                            --[[
                              line: 566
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
      line: 674
      upvalues:
        v31 (copy, index: 1)
        backpack (copy, index: 2)
    ]]
    local child
    local v212 = {v31.char, (backpack())}

    for _, v214 in v212 do
        if v214 then
            for _, child2 in v214:GetChildren() do
                local v217 = child2 ~= nil and child2:IsA("Tool") and type(child2:GetAttribute("WeaponId")) == "string"
                local slotIndex, v219
                local child3
                local v221, v222, v223, v224 = false, false, false, false

                if v217 and child2:GetAttribute("DrawToken") == combatDrawToken then
                    if type(combatDrawSlot) ~= "string" then
                        v221 = true
                    elseif child2:GetAttribute("Slot") == combatDrawSlot then
                        v222 = true
                    else
                        v221 = true
                    end
                end

                if v221 then
                    if type(combatDrawSlot) ~= "number" then
                        child3 = child2
                        v223 = true
                    elseif child2:GetAttribute("SlotIndex") ~= combatDrawSlot then
                        child3 = child2
                        v223 = true
                    else
                        v222 = true
                    end
                end

                if v222 then
                    return child2
                end

                if v223 then
                    slotIndex = child3:GetAttribute("SlotIndex")
                    v219 = child
                    v219 = v219 and child:GetAttribute("SlotIndex")

                    if child then
                        if type(slotIndex) == "number" and type(v219) == "number" and slotIndex < v219 then
                            v224 = true
                        end
                    else
                        v224 = true
                    end
                end

                if v224 then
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
      line: 699
      upvalues:
        localPlayer (copy, index: 1)
        combatDrawToken (ref,  index: 2)
        v31 (copy, index: 3)
        count (ref,  index: 4)
        timestamp (ref,  index: 5)
        v35 (ref,  index: 6)
        v39 (copy, index: 7)
        v40 (copy, index: 8)
        enforceWant (copy, index: 9)
        v30 (ref,  index: 10)
        timestamp2 (ref,  index: 11)
        send (copy, index: 12)
        drawTool (copy, index: 13)
        v28 (copy, index: 14)
    ]]
    local combatDrawToken2 = localPlayer:GetAttribute("CombatDrawToken")

    if type(combatDrawToken2) ~= "number" or combatDrawToken2 == combatDrawToken then
        return
    end

    combatDrawToken = combatDrawToken2

    task.spawn(
        function()
            --[[
              line: 705
              upvalues:
                localPlayer (copy, index: 1)
                combatDrawToken2 (copy, index: 2)
                v31 (copy, index: 3)
                count (ref,  index: 4)
                timestamp (ref,  index: 5)
                v35 (ref,  index: 6)
                v39 (copy, index: 7)
                v40 (copy, index: 8)
                enforceWant (copy, index: 9)
                v30 (ref,  index: 10)
                timestamp2 (ref,  index: 11)
                send (copy, index: 12)
                drawTool (copy, index: 13)
                v28 (copy, index: 14)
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

                local char = v31.char
                local hum = v31.hum

                if char
                    and hum
                    and 0 < hum.Health
                    and char == localPlayer.Character
                    and char:IsDescendantOf(workspace)
                then
                    local tool = char:FindFirstChildOfClass("Tool")
                    local v233 = false

                    if tool ~= nil then
                        v233 = tool ~= nil and tool:IsA("Tool") and type(tool:GetAttribute("WeaponId")) == "string"
                        v233 = v233 and tool:GetAttribute("DrawToken") == combatDrawToken2
                    end

                    if v233 then
                        local v234 = false
                        local equipAck = localPlayer:GetAttribute("EquipAck")

                        if type(equipAck) ~= "number" then
                            equipAck = 0
                        end

                        if equipAck < count then
                            v234 = os.clock() - timestamp < 4
                        end

                        if not v234 then
                            local equipSlot = localPlayer:GetAttribute("EquipSlot")

                            if type(equipSlot) == "number" then
                                if 0 < equipSlot then
                                    return
                                end
                            end

                            if 0.5 < os.clock() - timestamp4 then
                                local timestamp5 = os.clock()
                                v35 = tool
                                count += 1
                                v39[tool] = count
                                timestamp = os.clock()
                                v40.requests += 1
                                enforceWant()

                                if const v238 = v35 then
                                    if v30 then
                                        timestamp2 = os.clock()
                                        send("Equip", {tool = v238, seq = count})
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

                    if not v233 then
                        if type(combatDrawSlot) ~= "number" and type(combatDrawSlot) ~= "string" then
                            combatDrawSlot = 1
                        end

                        if const v239 = drawTool(combatDrawSlot, combatDrawToken2) then
                            v28.Equip(v239)
                        end
                    end
                end

                task.wait(0.1)
            end
        end
    )
end

local v240 = {Attack = "Primary", Aim = "Secondary", Reload = "Reload"}

local function mapInput(a242)
    --[[
      name: mapInput
      line: 747
      upvalues:
        Keybinds (copy, index: 1)
        v240 (copy, index: 2)
    ]]
    local v243

    for _, v245 in Keybinds.PadActionsOf(a242) do
        v243 = v240[v245]

        if v243 then
            return v243
        end
    end

    local userInputType = a242.UserInputType

    if userInputType ~= Enum.UserInputType.Keyboard
        and userInputType ~= Enum.UserInputType.MouseButton1
        and userInputType ~= Enum.UserInputType.MouseButton2
    then
        if userInputType ~= Enum.UserInputType.MouseButton3 then
            return nil
        end
    end

    return if const v247 = Keybinds.ActionOf(a242) then v240[v247] else nil
end

local v248 = {n = 0, last = ""}

local function handlerInput(a250, a251)
    --[[
      name: handlerInput
      line: 768
      upvalues:
        v31 (copy, index: 1)
        v248 (copy, index: 2)
    ]]
    local handler = v31.handler
    if not handler then
        return
    end

    v248.n += 1
    local v253 = a251 and "+" or "-"
    v248.last = a250 .. v253
    local success, result = pcall(
        function()
            --[[
              line: 775
              upvalues:
                handler (copy, index: 1)
                a250 (copy, index: 2)
                a251 (copy, index: 3)
            ]]
            handler:Input(a250, a251)
        end
    )
    if not success then
        warn("[Combat] input error:", result)
    end
end

local function onInputBegan(a257, a258)
    --[[
      name: onInputBegan
      line: 783
      upvalues:
        mapInput (copy, index: 1)
        v31 (copy, index: 2)
        Util (copy, index: 3)
        Keybinds (copy, index: 4)
        handlerInput (copy, index: 5)
    ]]
    if a258 then
        return
    end

    local v259 = mapInput(a257)

    if v259
        and v31.handler
        and v31.hum ~= nil
        and 0 < v31.hum.Health
        and v31.char ~= nil
        and (v31.char.Parent ~= nil)
        and not Util.IsMouseUnlocked()
        and (not Keybinds.PadBlocked() or not (0 < #Keybinds.PadActionsOf(a257)))
    then
        v31.pressed[v259] = true
        handlerInput(v259, true)
    end
end

local function onInputEnded(a261, a262)
    --[[
      name: onInputEnded
      line: 798
      upvalues:
        mapInput (copy, index: 1)
        v31 (copy, index: 2)
        handlerInput (copy, index: 3)
    ]]
    local v263 = mapInput(a261)

    if not v263 or not v31.pressed[v263] then
        return
    end

    v31.pressed[v263] = nil
    handlerInput(v263, false)
end

local function dispatch(key, a266)
    --[[
      name: dispatch
      line: 808
      upvalues:
        InputStats (ref,  index: 1)
        v31 (copy, index: 2)
        Util (copy, index: 3)
        handlerInput (copy, index: 4)
    ]]
    local v267 = false

    if InputStats then
        InputStats.Caller(8192)
    end

    if a266 then
        if v31.handler then
            if v31.hum ~= nil
                and 0 < v31.hum.Health
                and v31.char ~= nil
                and (v31.char.Parent ~= nil)
                and not Util.IsMouseUnlocked()
            then
                v31.pressed[key] = true
            else
                v267 = true
            end
        else
            v267 = true
        end
    else
        if not v31.pressed[key] then
            return
        end

        v31.pressed[key] = nil
    end

    if v267 then
        return
    end

    handlerInput(key, a266)
end

v28.Dispatch = dispatch
local v268 = false

local function interrupt()
    --[[
      name: interrupt
      line: 831
      upvalues:
        v268 (ref,  index: 1)
        v31 (copy, index: 2)
    ]]
    if v268 then
        return
    end

    local handler = v31.handler

    if handler and type(handler.Interrupt) == "function" then
        pcall(
            function()
                --[[
                  line: 837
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
      line: 850
      upvalues:
        v31 (copy, index: 1)
        v268 (ref,  index: 2)
        handlerInput (copy, index: 3)
    ]]
    if next(v31.pressed) == nil then
        return
    end

    if not v268 then
        local handler = v31.handler

        if handler and type(handler.Interrupt) == "function" then
            pcall(
                function()
                    --[[
                      line: 837
                      upvalues:
                        handler (copy, index: 1)
                    ]]
                    handler:Interrupt()
                end
            )
        end
    end

    for _, v274 in {"Primary", "Secondary", "Reload"} do
        if v31.pressed[v274] then
            v31.pressed[v274] = nil
            handlerInput(v274, false)
        end
    end

    table.clear(v31.pressed)
end

local timestamp4 = 0

local function onHitConfirm(a277)
    --[[
      name: onHitConfirm
      line: 868
      upvalues:
        Util (copy, index: 1)
        Hud (copy, index: 2)
        Effects (copy, index: 3)
        Combat (copy, index: 4)
        SkinShot (copy, index: 5)
        v268 (ref,  index: 6)
        v31 (copy, index: 7)
        nameOf (copy, index: 8)
        Loc (copy, index: 9)
        Presentation (copy, index: 10)
        timestamp4 (ref,  index: 11)
    ]]
    if type(a277) ~= "table" then
        return
    end

    local position

    if typeof(a277.position) ~= "Vector3" then
        position = nil
    else
        position = a277.position
    end

    local number = tonumber(a277.amount) or 0
    local v280 = a277.headshot == true or a277.crit == true
    local victim = a277.victim
    local number2 = tonumber(a277.armor) or 0

    if a277.armorBroken then
        Util.Sound("Shield_Break")
    end

    if position and 0 < number then
        local v283 = a277.dot and "dot"
            or a277.killed and "kill"
            or v280 and "crit"
            or a277.blocked and "blocked"
            or 0 < number2 and (number - number2 < 0.5 and "armor" or "health")
            or "health"
        local v284 = if a277.dot then nil else a277.headshot and "HEADSHOT"
            or a277.crit and "BACKSTAB"
            or a277.blocked and "BLOCKED"
            or a277.armorBroken and "ARMOR BROKEN"
            or nil
        Hud.DamageNumber(position, number, v283, victim, v284)
    end

    if a277.dot then
        return
    end

    local v285 = Effects.ConsumePrediction(victim)
    local timestamp = os.clock()
    local v287 = Combat.Kind(a277.weaponId)
    local isMelee = Combat.IsMelee(v287)

    if a277.killed then
        Hud.Hitmarker("kill")
        local sound = Util.Sound
        local v290 = a277.headshot and "Kill_Confirm_Headshot" or "Kill_Confirm"
        sound(v290)

        if a277.headshot then
            local crunch = SkinShot.Crunch
            local v292 = if v268 then nil else SkinShot.OfModel(v31.char, a277.weaponId)
            crunch(v292, true)
        end

        v31.killStreak = not (timestamp - v31.lastKillAt <= 4) and 1 or v31.killStreak + 1
        v31.lastKillAt = timestamp
        local v294 = if const text = nameOf(victim) then string.upper(text) else nil

        if not (2 <= v31.killStreak) then
            local killBanner = Hud.KillBanner
            local v296 = not v294 and "ELIMINATED" or `ELIMINATED {v294}`
            local v297 = if a277.headshot then Loc.T("HEADSHOT") else nil
            killBanner(v296, v297)
        else
            local v298
            local v299 = v31.killStreak ~= 2 and "TRIPLE ELIMINATION" or "DOUBLE ELIMINATION"

            if v294 and a277.headshot then
                v298 = `{v294} · {(Loc.T("HEADSHOT"))}`
            else
                v298 = v294 or (if a277.headshot then Loc.T("HEADSHOT") else nil)
            end

            Hud.KillBanner(v299, v298)
        end

        Util.Shake(0.35, 0.18)
    else
        local hitmarker = Hud.Hitmarker
        local v301 = v280 and "crit" or "hit"
        hitmarker(v301)

        if a277.headshot then
            Util.Sound("Hitmarker_Headshot")
            local crunch = SkinShot.Crunch
            local v303 = if v268 then nil else SkinShot.OfModel(v31.char, a277.weaponId)
            crunch(v303)
        elseif a277.crit then
            local sound = Util.Sound
            local weaponId = a277.weaponId
            sound((Presentation.For(weaponId, v287).critSound or "Hitmarker_Crit"))
        elseif 0.06 < timestamp - timestamp4 then
            timestamp4 = timestamp
            local sound = Util.Sound
            local v307 = isMelee and "Hitmarker" or "Hitmarker_Ranged"
            sound(v307)
        end
    end

    if position and isMelee and not v285 then
        local weaponId = a277.weaponId
        local v309 = Presentation.For(weaponId, v287)
        local sound = Util.Sound
        local hitSound = v309.hitSound or "Hit_Melee"
        sound(hitSound, position)
    end
end

local function onDamageTaken(a313)
    --[[
      name: onDamageTaken
      line: 946
      upvalues:
        Hud (copy, index: 1)
        RankFx (copy, index: 2)
        Util (copy, index: 3)
        v268 (ref,  index: 4)
        v31 (copy, index: 5)
        emitView (copy, index: 6)
        Guard (copy, index: 7)
    ]]
    if type(a313) ~= "table" then
        return
    end

    local number = tonumber(a313.amount) or 0
    local fromPosition = a313.fromPosition

    if a313.damageType == "Burn" then
        Hud.Hurt(0.2, Color3.fromRGB(255, 120, 40))
        return
    end

    if a313.damageType == "World" or a313.weaponId == "ring" then
        Hud.Hurt(0.25, Color3.fromRGB(255, 110, 40))
        return
    end

    if a313.damageType == "Sting" then
        Hud.Hurt(0.18, Color3.fromRGB(220, 160, 40))
        RankFx.Stung()
        Util.Sound("Damage_Receive", nil, {Volume = 0.6, PlaybackSpeed = 1.18})

        if a313.interrupted then
            if not v268 then
                local handler = v31.handler

                if handler and type(handler.Interrupt) == "function" then
                    pcall(
                        function()
                            --[[
                              line: 837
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

    local number2 = tonumber(a313.armor) or 0

    if not v268 then
        emitView("Hurt", {amount = number, blocked = a313.blocked == true})
    end

    if a313.interrupted then
        if not v268 then
            local handler = v31.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 837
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

    if a313.armorBroken then
        Util.Sound("Shield_Break")
        Hud.Toast("ARMOR BROKEN", Color3.fromRGB(200, 210, 225), 1.1)
    end

    if a313.guardBroken then
        if not v268 then
            local handler = v31.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 837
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

    if a313.blocked then
        Hud.Hurt(math.min(0.35, number / 60), Color3.fromRGB(110, 190, 255))
        Hud.BlockPulse()

        if not v268 then
            Guard.Impact(v31.char, true)
        end
    elseif 0 < number2 and number - number2 < 0.5 then
        Hud.Hurt(math.min(0.3, number / 70), Color3.fromRGB(170, 185, 205))
        Util.Shake(math.clamp(number / 70, 0.15, 0.6), 0.2)
        Util.Sound("Impact_Metal")
    else
        local v320
        Hud.Hurt(number / 35, nil)
        Util.Shake(math.clamp(number / 45, 0.2, 1.1), 0.28)
        Util.Recoil(math.clamp(number / 12, 0.5, 4), (math.random() - 0.5) * 3)
        local sound = Util.Sound

        if not (30 <= number) then
            v320 = "Damage_Receive"
        else
            v320 = "Damage_Receive_Heavy"
        end

        sound(v320)
    end

    if type(a313.stagger) == "number" and 0 < a313.stagger then
        if not v268 then
            local handler = v31.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 837
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Interrupt()
                    end
                )
            end
        end

        Hud.Toast("STAGGERED", Color3.fromRGB(255, 170, 90), a313.stagger + 0.2)
    end

    if a313.damageType == "Trap" then
        if not v268 then
            local handler = v31.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 837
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

local v324 = {}
local v325 = {}

task.spawn(
    function()
        --[[
          line: 1023
          upvalues:
            v324 (copy, index: 1)
            v325 (copy, index: 2)
        ]]
        while true do
            task.wait(10)

            for v326 in v324 do
                if not v326.Parent then
                    v324[v326] = nil
                end
            end

            for v327 in v325 do
                if not v327.Parent then
                    v325[v327] = nil
                end
            end
        end
    end
)

local function onCombatFX(a329, a330)
    --[[
      name: onCombatFX
      line: 1039
      upvalues:
        v31 (copy, index: 1)
        Effects (copy, index: 2)
        Combat (copy, index: 3)
        Presentation (copy, index: 4)
        Util (copy, index: 5)
        Quality (copy, index: 6)
        SkinShot (copy, index: 7)
        Poses (copy, index: 8)
        v324 (copy, index: 9)
        Hud (copy, index: 10)
        RankFx (copy, index: 11)
        v268 (ref,  index: 12)
        emitView (copy, index: 13)
        Guard (copy, index: 14)
        SkinFx (copy, index: 15)
        v325 (copy, index: 16)
        v40 (copy, index: 17)
        v35 (ref,  index: 18)
        localPlayer (copy, index: 19)
        count (ref,  index: 20)
        timestamp (ref,  index: 21)
        v39 (copy, index: 22)
        enforceWant (copy, index: 23)
        v30 (ref,  index: 24)
        timestamp2 (ref,  index: 25)
        send (copy, index: 26)
    ]]
    repeat
        if type(a329) ~= "string" or type(a330) ~= "table" then
            return
        end

        do
            local char = v31.char

            if a329 == "Swing" then
                do
                    local v332

                    do
                        local attacker = a330.attacker

                        if typeof(attacker) == "Instance" then
                            if attacker:IsA("Player") then
                                v332 = attacker.Character
                            else
                                v332 = if attacker:IsA("Model") then attacker else nil
                            end
                        else
                            v332 = nil
                        end
                    end

                    if not v332 or v332 == char then
                        return
                    end

                    do
                        local v334
                        local v335

                        if typeof(v332) == "Instance" then
                            if v332:IsA("Player") then
                                v334 = v332.Character
                            else
                                v334 = if v332:IsA("Model") then v332 else nil
                            end
                        else
                            v334 = nil
                        end

                        local humanoidRootPart = v334 and v334:FindFirstChild("HumanoidRootPart")
                        local v337 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil

                        do
                            local v338

                            do
                                local v339, v340 = false, false

                                if v337 then
                                    do
                                        local position = v337.Position
                                        v338 = false

                                        if position ~= nil then
                                            local v342 = Effects.CamDistance(position)
                                            v338 = Effects.NEAR < v342
                                        end
                                    end

                                    v339 = true
                                else
                                    v340 = true
                                end

                                if v339 and v338 then
                                    v340 = true
                                end

                                if v340 then
                                    return
                                end
                            end
                        end

                        local v343 = Combat.Kind(a330.weaponId) or "Fists"
                        local weaponId = a330.weaponId

                        do
                            local v345 = Presentation.For(weaponId, v343)

                            if a330.heavy ~= true then
                                if a330.lunge ~= true then
                                    v335 = v345.swingSound
                                else
                                    v335 = v345.lungeSound or v345.swingSound
                                end
                            else
                                v335 = v345.heavySound or v345.swingSound
                            end

                            Util.Sound(v335 or "Swing_Sword", v337)

                            if v345.trail and 0 < v345.trail and Quality.layers then
                                do
                                    do
                                        local trail = Effects.Trail
                                        local tool = v332 and v332:FindFirstChildOfClass("Tool") or nil
                                        trail(tool, v345.trail)
                                    end
                                end
                            end

                            if not v345.noSlash then
                                Effects.Slash(v332, (tonumber(a330.step) or 1), a330.heavy == true, v345.slashColor)

                                if a330.heavy == true then
                                    Effects.GroundScuff(v337.Position + (v337.CFrame.LookVector * 4) - Vector3.new(0, 2.799999952316284, 0))
                                    return
                                end
                            end
                        end
                    end
                end
            elseif a329 == "Projectile" then
                do
                    local v348

                    do
                        local shooter = a330.shooter

                        if typeof(shooter) == "Instance" then
                            if shooter:IsA("Player") then
                                v348 = shooter.Character
                            else
                                v348 = if shooter:IsA("Model") then shooter else nil
                            end
                        else
                            v348 = nil
                        end
                    end

                    do
                        do
                            local v350
                            local v351

                            do
                                local v352, v353, v354 = false, false, false

                                if v348 and v348 == char and a330.deflected ~= true then
                                    return
                                end

                                if typeof(a330.origin) ~= "Vector3"
                                    or typeof(a330.velocity) ~= "Vector3"
                                    or type(a330.key) ~= "string"
                                then
                                    return
                                end

                                local number = tonumber(a330.gravity) or 0

                                do
                                    if const number2 = tonumber(a330.pellets) then
                                        if not (1 < number2) then
                                            v352 = true
                                        else
                                            local velocity = a330.velocity
                                            Effects.Pellets(a330.key, a330.kind, a330.origin, velocity.Unit, velocity.Magnitude, number, number2, (tonumber(a330.spread)
                                                or 6), (tonumber(a330.seed) or 0), v348)
                                        end
                                    else
                                        v352 = true
                                    end
                                end

                                if v352 then
                                    Effects.Projectile(a330.key, a330.kind, a330.origin, a330.velocity, number, v348)
                                end

                                local v358 = Combat.Kind(a330.weaponId)
                                local weaponId = a330.weaponId

                                do
                                    local v360 = Presentation.For(weaponId, v358 or "Bow")
                                    local origin = a330.origin
                                    local v362 = false

                                    if origin ~= nil then
                                        local v363 = Effects.CamDistance(origin)
                                        v362 = Effects.NEAR < v363
                                    end

                                    do
                                        local v364 = not v362

                                        if a330.deflected ~= true then
                                            v351 = SkinShot.OfModel(v348, a330.weaponId)
                                        else
                                            v351 = nil
                                        end

                                        do
                                            local cframe = CFrame.lookAt(a330.origin, a330.origin + a330.velocity)

                                            if v364 then
                                                if v360.flash then
                                                    v353 = true
                                                elseif v360.puff then
                                                    v353 = true
                                                end
                                            end

                                            if v353 then
                                                local muzzle = Effects.Muzzle
                                                local v367 = v358 ~= "Pistol"
                                                muzzle(cframe, v367, v360.puff ~= false, ((v351 ~= nil)
                                                    and (v360.flash == true)))
                                            end

                                            if v364 and v351 then
                                                SkinShot.Muzzle(v351, cframe, ((v360.flash
                                                    and (v358 ~= "Blunderbuss" and "gun" or "big"))
                                                    or "bow"))
                                                SkinShot.Tracer(v351, a330.origin, a330.velocity, number, v348)
                                            end
                                        end

                                        if v348 and v360.kick then
                                            Poses.Kick(v348, v360.kick * 5)
                                        end

                                        do
                                            local timestamp3 = os.clock()
                                            local v369 = v348 or workspace

                                            if 0.08 < timestamp3 - (v324[v369] or 0) then
                                                v324[v369] = timestamp3
                                                v350 = SkinShot.FireSound(v351, (v360.fireSound
                                                    or v360.throwSound
                                                    or "Bow_Release"))

                                                if v364 then
                                                    v354 = true
                                                elseif v360.flash then
                                                    v354 = true
                                                end
                                            end
                                        end
                                    end
                                end

                                if v354 then
                                    Util.Sound(v350, a330.origin)
                                    return
                                end
                            end
                        end
                    end
                end
            else
                if a329 == "ProjectileHit" then
                    Effects.ResolveProjectile(a330)
                    return
                end

                if a329 == "Explosion" then
                    if typeof(a330.position) == "Vector3" then
                        Effects.Explosion(a330.position, (tonumber(a330.radius) or 10), tonumber(a330.zoneRadius), (tonumber(a330.zoneTime)))
                        return
                    end
                elseif a329 == "Smoke" then
                    if typeof(a330.position) == "Vector3" then
                        do
                            local number = tonumber(a330.duration) or 7
                            Effects.SmokeCloud(a330.position, (tonumber(a330.radius) or 13), number)

                            if a330.hiss == true then
                                do
                                    local smokeHiss = Instance.new("Part")
                                    smokeHiss.Name = "SmokeHiss"
                                    smokeHiss.Anchored = true
                                    smokeHiss.CanCollide = false
                                    smokeHiss.CanQuery = false
                                    smokeHiss.CanTouch = false
                                    smokeHiss.Transparency = 1
                                    smokeHiss.Size = Vector3.new(1, 1, 1)
                                    smokeHiss.CFrame = CFrame.new(a330.position)
                                    smokeHiss.Parent = workspace
                                    local v372 = Util.Loop("Smoke_Hiss_Loop", smokeHiss)

                                    task.delay(
                                        number,
                                        function()
                                            --[[
                                              line: 1132
                                              upvalues:
                                                v372 (copy, index: 1)
                                                smokeHiss (copy, index: 2)
                                            ]]
                                            pcall(v372, 1)
                                            task.delay(
                                                1.2,
                                                function()
                                                    --[[
                                                      line: 1134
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
                elseif a329 == "Horn" then
                    do
                        local v373
                        local position

                        do
                            local attacker = a330.attacker

                            if typeof(attacker) == "Instance" then
                                if attacker:IsA("Player") then
                                    v373 = attacker.Character
                                else
                                    v373 = if attacker:IsA("Model") then attacker else nil
                                end
                            else
                                v373 = nil
                            end
                        end

                        if typeof(a330.position) ~= "Vector3" then
                            position = nil
                        else
                            position = a330.position
                        end

                        if not position then
                            return
                        end

                        Util.Sound("War_Horn", position)
                        Effects.HornBlast(position)

                        if v373 ~= nil and (v373 == char or Util.IsTeammate(v373)) then
                            if type(a330.enemies) == "table" then
                                for _, enemy in a330.enemies do
                                    do
                                        local v378

                                        if typeof(enemy) == "Instance" then
                                            if enemy:IsA("Player") then
                                                v378 = enemy.Character
                                            else
                                                v378 = if enemy:IsA("Model") then enemy else nil
                                            end
                                        else
                                            v378 = nil
                                        end

                                        if v378 then
                                            Effects.Reveal(v378, (tonumber(a330.reveal) or 3))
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

                        if v373 ~= nil and char ~= nil and Util.IsEnemy(v373) then
                            Hud.DamageFrom(position, true, Color3.fromRGB(240, 180, 70), (tonumber(a330.reveal) or 3))
                            Hud.Toast("ENEMY HORN", Color3.fromRGB(240, 180, 70), 1.6)

                            return
                        end
                    end
                elseif a329 == "Chakram" then
                    do
                        local v379

                        do
                            local shooter = a330.shooter

                            if typeof(shooter) == "Instance" then
                                if shooter:IsA("Player") then
                                    v379 = shooter.Character
                                else
                                    v379 = if shooter:IsA("Model") then shooter else nil
                                end
                            else
                                v379 = nil
                            end
                        end

                        if v379 == char
                            or typeof(a330.origin) ~= "Vector3"
                            or typeof(a330.dir) ~= "Vector3"
                            or type(a330.key) ~= "string"
                        then
                            return
                        end

                        do
                            Effects.Chakram(a330.key, a330.origin, a330.dir, (tonumber(a330.speed) or 110), (tonumber(a330.range)
                                or 45), (tonumber(a330.catch) or 4.5), v379)
                            local origin = a330.origin
                            local v382 = origin ~= nil and Effects.NEAR < Effects.CamDistance(origin)
                            if not v382 then
                                Util.Sound("Knife_Throw", a330.origin)
                                return
                            end
                        end
                    end
                elseif a329 == "ChakramTurn" then
                    if type(a330.key) == "string" and typeof(a330.position) == "Vector3" then
                        Effects.ChakramTurn(a330.key, a330.position)
                        return
                    end
                elseif a329 == "ChakramEnd" then
                    if type(a330.key) == "string" then
                        do
                            local position

                            do
                                local chakramEnd = Effects.ChakramEnd
                                local key = a330.key
                                local caught = a330.caught == true

                                if typeof(a330.position) ~= "Vector3" then
                                    position = nil
                                else
                                    position = a330.position
                                end

                                chakramEnd(key, caught, position)

                                return
                            end
                        end
                    end
                elseif a329 == "FirePatch" then
                    if typeof(a330.position) == "Vector3" then
                        Effects.FirePatch(a330.position, (tonumber(a330.radius) or 3.5), (tonumber(a330.duration)
                            or 1.5))
                        return
                    end
                elseif a329 == "Wall" then
                    if typeof(a330.position) == "Vector3" then
                        Effects.Wall(a330.position, tostring(a330.op), (tonumber(a330.width) or 6), (tonumber(a330.height)
                            or 5))
                        return
                    end
                elseif a329 == "HealPool" then
                    if typeof(a330.position) == "Vector3" then
                        Effects.HealPool(a330.position, (tonumber(a330.radius) or 10), (tonumber(a330.duration) or 3))
                        return
                    end
                else
                    if a329 == "Caltrops" then
                        Effects.Caltrops(a330)
                        return
                    end

                    if a329 ~= "CaltropsEnd" then
                        if a329 == "Swarm" then
                            RankFx.Swarm(a330)
                            return
                        end

                        if a329 == "SwarmTarget" then
                            RankFx.SwarmTarget(a330)
                            return
                        end

                        if a329 == "SwarmSync" then
                            RankFx.SwarmSync(a330)
                            return
                        end

                        if a329 == "SwarmEnd" then
                            RankFx.SwarmEnd(a330)
                            return
                        end

                        if a329 == "HatchetDrop" then
                            RankFx.HatchetDrop(a330)
                            return
                        end

                        if a329 == "HatchetEnd" then
                            RankFx.HatchetEnd(a330)
                            return
                        end

                        if a329 == "ParryStart" then
                            RankFx.ParryStart(a330)
                            return
                        end

                        if a329 == "Parry" then
                            local v387

                            do
                                local v388
                                RankFx.Parried(a330)

                                do
                                    local target = a330.target

                                    if typeof(target) == "Instance" then
                                        if target:IsA("Player") then
                                            v387 = target.Character
                                        else
                                            v387 = if target:IsA("Model") then target else nil
                                        end
                                    else
                                        v387 = nil
                                    end
                                end

                                do
                                    local attacker = a330.attacker

                                    if typeof(attacker) == "Instance" then
                                        if attacker:IsA("Player") then
                                            v388 = attacker.Character
                                        else
                                            v388 = if attacker:IsA("Model") then attacker else nil
                                        end
                                    else
                                        v388 = nil
                                    end
                                end

                                if v387 ~= nil and v387 == char and not v268 then
                                    do
                                        Hud.Flash(Color3.fromRGB(150, 196, 236), 0.5, 0.25)

                                        do
                                            local toast = Hud.Toast
                                            local v392 = a330.ranged and "DEFLECTED" or "PARRIED"
                                            toast(v392, Color3.fromRGB(170, 214, 245), 0.9)
                                            Util.Shake(0.25, 0.12)
                                        end

                                        emitView("Parried", {ranged = a330.ranged == true})

                                        do
                                            local handler = v31.handler

                                            if not handler or type(handler.ParryUsed) ~= "function" then
                                                return
                                            end

                                            pcall(
                                                function()
                                                    --[[
                                                      line: 1233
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

                                if v388 ~= nil and v388 == char and not v268 then
                                    if not a330.staggered then
                                        Hud.Toast("PARRIED", Color3.fromRGB(255, 170, 90), 0.9)
                                        return
                                    end

                                    if not v268 then
                                        do
                                            local handler = v31.handler

                                            if handler and type(handler.Interrupt) == "function" then
                                                pcall(
                                                    function()
                                                        --[[
                                                          line: 837
                                                          upvalues:
                                                            handler (copy, index: 1)
                                                        ]]
                                                        handler:Interrupt()
                                                    end
                                                )
                                            end
                                        end
                                    end

                                    Hud.Toast("PARRIED · STAGGERED", Color3.fromRGB(255, 170, 90), (tonumber(a330.stagger)
                                        or 0.5) + 0.3)
                                    Util.Shake(0.4, 0.18)

                                    return
                                end
                            end
                        elseif a329 == "TrapSnap" then
                            if typeof(a330.position) == "Vector3" then
                                Effects.TrapSnap(a330.position)
                                return
                            end
                        elseif a329 == "Hit" then
                            do
                                local v395
                                local position
                                local v397

                                do
                                    local target = a330.target

                                    if typeof(target) == "Instance" then
                                        if target:IsA("Player") then
                                            v395 = target.Character
                                        else
                                            v395 = if target:IsA("Model") then target else nil
                                        end
                                    else
                                        v395 = nil
                                    end
                                end

                                if typeof(a330.position) ~= "Vector3" then
                                    position = nil
                                else
                                    position = a330.position
                                end

                                do
                                    local attacker = a330.attacker

                                    if typeof(attacker) == "Instance" then
                                        if attacker:IsA("Player") then
                                            v397 = attacker.Character
                                        else
                                            v397 = if attacker:IsA("Model") then attacker else nil
                                        end
                                    else
                                        v397 = nil
                                    end
                                end

                                if (v397 == nil or v397 ~= char) and (v395 == nil or v395 ~= char) then
                                    do
                                        local v400 = position ~= nil
                                            and Effects.NEAR < Effects.CamDistance(position)
                                        if v400 then
                                            return
                                        end
                                    end
                                end

                                if a330.damageType ~= "Burn" and v395 ~= char then
                                    do
                                        do
                                            local hitFlash = Effects.HitFlash
                                            local v402 = if a330.blocked then Color3.fromRGB(110, 190, 255) else nil
                                            hitFlash(v395, v402)
                                        end
                                    end
                                end

                                if position and a330.damageType ~= "Burn" then
                                    local unit

                                    if typeof(a330.source) ~= "Vector3"
                                        or not (0.1 < (position - a330.source).Magnitude)
                                    then
                                        unit = nil
                                    else
                                        unit = (position - a330.source).Unit
                                    end

                                    do
                                        local v404 = a330.blocked and "blocked"
                                            or a330.headshot and "headshot"
                                            or a330.crit and "headshot"
                                            or "health"
                                        Effects.CharacterImpact(position, unit, ((a330.headshot == true)
                                            or (a330.killed == true)), v404)
                                    end
                                end

                                if a330.blocked and v395 and v395 ~= char then
                                    Guard.Impact(v395, false)

                                    if a330.guardBroken and position then
                                        Util.Sound("Shield_Break", position)
                                    end
                                end

                                if position and a330.armor then
                                    Effects.ArmorHit(position, a330.armorBroken == true)
                                end

                                if position and a330.headshot and not a330.killed and not a330.blocked then
                                    if const v405 = SkinShot.OfModel(v397, a330.weaponId) then
                                        SkinShot.HitSpark(v405, position)
                                    end
                                end

                                if position and v397 ~= char and v395 ~= char and a330.damageType == "Melee" then
                                    do
                                        local v406 = Combat.Kind(a330.weaponId) or "Sword"
                                        local weaponId = a330.weaponId
                                        local v408 = Presentation.For(weaponId, v406)
                                        Util.Sound((v408.hitSound or "Hit_Melee"), position)
                                    end

                                    return
                                end
                            end
                        elseif a329 == "Death" then
                            if typeof(a330.position) == "Vector3" then
                                do
                                    local v409
                                    local weaponId

                                    do
                                        local killer = a330.killer

                                        if typeof(killer) == "Instance" then
                                            if killer:IsA("Player") then
                                                v409 = killer.Character
                                            else
                                                v409 = if killer:IsA("Model") then killer else nil
                                            end
                                        else
                                            v409 = nil
                                        end
                                    end

                                    do
                                        local death = Effects.Death
                                        local position = a330.position
                                        local v414 = v409 == char and char ~= nil

                                        if type(a330.weaponId) ~= "string" then
                                            weaponId = nil
                                        else
                                            weaponId = a330.weaponId
                                        end

                                        death(position, v414, weaponId, a330.headshot == true)

                                        if type(a330.skinFx) == "string" then
                                            do
                                                local v415

                                                do
                                                    local v416 = if v268 then a330.skinFxOwn == true else char ~= nil
                                                        and v409 == char

                                                    do
                                                        local play = SkinFx.Play
                                                        local skinFx = a330.skinFx
                                                        local v419 = {position = a330.position}
                                                        local target = a330.target

                                                        if typeof(target) == "Instance" then
                                                            if target:IsA("Player") then
                                                                v415 = target.Character
                                                            else
                                                                v415 = if target:IsA("Model") then target else nil
                                                            end
                                                        else
                                                            v415 = nil
                                                        end

                                                        v419.victim = v415
                                                        v419.killer = v409
                                                        v419.own = v416
                                                        play(skinFx, v419)

                                                        return
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            if a329 == "Heal" then
                                do
                                    local v421
                                    local v422

                                    do
                                        local target = a330.target

                                        if typeof(target) == "Instance" then
                                            if target:IsA("Player") then
                                                v421 = target.Character
                                            else
                                                v421 = if target:IsA("Model") then target else nil
                                            end
                                        else
                                            v421 = nil
                                        end
                                    end

                                    if typeof(v421) == "Instance" then
                                        if v421:IsA("Player") then
                                            v422 = v421.Character
                                        else
                                            v422 = if v421:IsA("Model") then v421 else nil
                                        end
                                    else
                                        v422 = nil
                                    end

                                    do
                                        local humanoidRootPart = v422 and v422:FindFirstChild("HumanoidRootPart")
                                        local v425 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                        local v426

                                        do
                                            local v427, v428 = false, false

                                            if v421 ~= char then
                                                if v425 then
                                                    do
                                                        local position = v425.Position
                                                        v426 = false

                                                        if position ~= nil then
                                                            local v430 = Effects.CamDistance(position)
                                                            v426 = Effects.NEAR < v430
                                                        end
                                                    end

                                                    v427 = true
                                                else
                                                    v428 = true
                                                end
                                            end

                                            if v427 and v426 then
                                                v428 = true
                                            end

                                            if v428 then
                                                return
                                            end
                                        end
                                    end

                                    Effects.Heal(v421, (tonumber(a330.duration) or 3))

                                    return
                                end
                            end

                            if a329 == "Status" then
                                do
                                    local v431
                                    local v432

                                    do
                                        local target = a330.target

                                        if typeof(target) == "Instance" then
                                            if target:IsA("Player") then
                                                v431 = target.Character
                                            else
                                                v431 = if target:IsA("Model") then target else nil
                                            end
                                        else
                                            v431 = nil
                                        end
                                    end

                                    if typeof(v431) == "Instance" then
                                        if v431:IsA("Player") then
                                            v432 = v431.Character
                                        else
                                            v432 = if v431:IsA("Model") then v431 else nil
                                        end
                                    else
                                        v432 = nil
                                    end

                                    do
                                        local humanoidRootPart = v432 and v432:FindFirstChild("HumanoidRootPart")
                                        local v435 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil

                                        if v431 ~= char then
                                            if not v435 then
                                                break
                                            end

                                            do
                                                local position = v435.Position
                                                local v437 = position ~= nil
                                                    and Effects.NEAR < Effects.CamDistance(position)
                                                if v437 then
                                                    break
                                                end
                                            end
                                        end
                                    end

                                    if a330.status == "Caltrops" then
                                        if v431 and v431:IsA("Model") then
                                            Effects.CaltropStep(v431)
                                        end

                                        if v431 == char then
                                            Hud.Toast("CALTROPS", Color3.fromRGB(214, 180, 140), 0.9)
                                        end

                                        return
                                    end

                                    Effects.Status(v431, a330.status, (tonumber(a330.duration) or 1))

                                    if v431 == char and a330.status == "Burn" then
                                        Hud.Toast("BURNING", Color3.fromRGB(255, 140, 60), 1)
                                        return
                                    end

                                    if v431 == char and a330.status == "Snare" then
                                        Hud.Toast("SNARED", Color3.fromRGB(226, 196, 140), 1.2)
                                        return
                                    end
                                end
                            elseif a329 == "Charge" then
                                do
                                    local v438

                                    do
                                        local attacker = a330.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v438 = attacker.Character
                                            else
                                                v438 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v438 = nil
                                        end
                                    end

                                    if v438 and v438 ~= char and a330.on then
                                        local v440

                                        if typeof(v438) == "Instance" then
                                            if v438:IsA("Player") then
                                                v440 = v438.Character
                                            else
                                                v440 = if v438:IsA("Model") then v438 else nil
                                            end
                                        else
                                            v440 = nil
                                        end

                                        local humanoidRootPart = v440 and v440:FindFirstChild("HumanoidRootPart")
                                        local v442 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                        local v443 = Combat.Kind(a330.weaponId)
                                        local weaponId = a330.weaponId

                                        do
                                            local v445 = Presentation.For(weaponId, v443)

                                            if a330.kind == "Draw" then
                                                Util.Sound((v445.drawSound or "Bow_Draw"), v442)
                                                return
                                            end

                                            if a330.kind == "Heavy" or a330.kind == "Lunge" then
                                                Util.Sound((v445.chargeSound or "Charge_Up"), v442)
                                                return
                                            end

                                            if a330.kind == "Throw" then
                                                Util.Sound((v445.windupSound or "Throw_Windup"), v442)
                                                return
                                            end
                                        end
                                    end
                                end
                            elseif a329 == "Reload" then
                                do
                                    local v446

                                    do
                                        local attacker = a330.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v446 = attacker.Character
                                            else
                                                v446 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v446 = nil
                                        end
                                    end

                                    if v446 and v446 ~= char then
                                        do
                                            local v448 = Combat.Kind(a330.weaponId) or "Crossbow"
                                            local weaponId = a330.weaponId
                                            local v450 = Presentation.For(weaponId, v448)

                                            task.delay(
                                                0.5,
                                                function()
                                                    --[[
                                                      line: 1348
                                                      upvalues:
                                                        Util (copy, index: 1)
                                                        v450 (copy, index: 2)
                                                        v446 (copy, index: 3)
                                                    ]]
                                                    local v451
                                                    local sound = Util.Sound
                                                    local reloadSound = v450.reloadSound or "Crossbow_Reload"

                                                    if typeof(v446) == "Instance" then
                                                        if v446:IsA("Player") then
                                                            v451 = v446.Character
                                                        else
                                                            v451 = if v446:IsA("Model") then v446 else nil
                                                        end
                                                    else
                                                        v451 = nil
                                                    end

                                                    local humanoidRootPart = v451
                                                        and v451:FindFirstChild("HumanoidRootPart")
                                                    local v455 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound(reloadSound, v455)
                                                end
                                            )
                                        end

                                        return
                                    end
                                end
                            elseif a329 == "Block" then
                                do
                                    local v456

                                    do
                                        local attacker = a330.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v456 = attacker.Character
                                            else
                                                v456 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v456 = nil
                                        end
                                    end

                                    if v456 and v456 ~= char and a330.on then
                                        do
                                            local timestamp4 = os.clock()

                                            if 0.5 <= timestamp4 - (v325[v456] or -math.huge) then
                                                local v459
                                                v325[v456] = timestamp4

                                                do
                                                    local sound = Util.Sound

                                                    if typeof(v456) == "Instance" then
                                                        if v456:IsA("Player") then
                                                            v459 = v456.Character
                                                        else
                                                            v459 = if v456:IsA("Model") then v456 else nil
                                                        end
                                                    else
                                                        v459 = nil
                                                    end

                                                    local humanoidRootPart = v459
                                                        and v459:FindFirstChild("HumanoidRootPart")
                                                    local v462 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound("Block_Up", v462)

                                                    return
                                                end
                                            end
                                        end
                                    end
                                end
                            elseif a329 == "Use" then
                                do
                                    local v463

                                    do
                                        local attacker = a330.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v463 = attacker.Character
                                            else
                                                v463 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v463 = nil
                                        end
                                    end

                                    if v463 and v463 ~= char then
                                        do
                                            local v465
                                            local v466 = Combat.Kind(a330.weaponId) or "Herbs"
                                            local weaponId = a330.weaponId
                                            local v468 = Presentation.For(weaponId, v466)

                                            if v466 == "Trap" and not Util.IsTeammate(v463) then
                                                return
                                            end

                                            do
                                                local sound = Util.Sound
                                                local useSound = v468.useSound or "Bandage_Wrap"

                                                if typeof(a330.position) ~= "Vector3" then
                                                    local v471

                                                    if typeof(v463) == "Instance" then
                                                        if v463:IsA("Player") then
                                                            v471 = v463.Character
                                                        else
                                                            v471 = if v463:IsA("Model") then v463 else nil
                                                        end
                                                    else
                                                        v471 = nil
                                                    end

                                                    do
                                                        local humanoidRootPart = v471
                                                            and v471:FindFirstChild("HumanoidRootPart")
                                                        v465 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    end
                                                else
                                                    v465 = a330.position
                                                end

                                                sound(useSound, v465)

                                                return
                                            end
                                        end
                                    end
                                end
                            elseif a329 == "Equip" then
                                do
                                    local v473

                                    do
                                        local attacker = a330.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v473 = attacker.Character
                                            else
                                                v473 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v473 = nil
                                        end
                                    end

                                    if v473 and v473 ~= char then
                                        local v475
                                        local v476 = Combat.Kind(a330.weaponId) or "Sword"
                                        local weaponId = a330.weaponId
                                        local v478 = Presentation.For(weaponId, v476)

                                        do
                                            local sound = Util.Sound
                                            local equip = v478.equip or "Equip_Item"

                                            if typeof(v473) == "Instance" then
                                                if v473:IsA("Player") then
                                                    v475 = v473.Character
                                                else
                                                    v475 = if v473:IsA("Model") then v473 else nil
                                                end
                                            else
                                                v475 = nil
                                            end

                                            local humanoidRootPart = v475 and v475:FindFirstChild("HumanoidRootPart")
                                            local v482 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                            sound(equip, v482, {Volume = 0.7})

                                            return
                                        end
                                    end
                                end
                            elseif a329 == "Denied" then
                                if a330.reason == "NotEquipped" then
                                    v40.denied += 1

                                    do
                                        local v483 = v35

                                        if v483 and v483.Parent == v31.char then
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
                                                v35 = v483
                                                count += 1
                                                v39[v483] = count
                                                timestamp = os.clock()
                                                v40.requests += 1
                                                enforceWant()

                                                local v486 = v35

                                                if v486 and v30 then
                                                    timestamp2 = os.clock()
                                                    send("Equip", {tool = v486, seq = count})
                                                end
                                            end
                                        end
                                    end

                                    return
                                end

                                do
                                    local handler = v31.handler

                                    if handler and type(handler.OnDenied) == "function" then
                                        handler:OnDenied(a330.reason)
                                        return
                                    end
                                end

                                if a330.reason == "NoCharges" then
                                    Hud.Toast("NONE LEFT THIS ROUND", Color3.fromRGB(255, 120, 90))
                                end
                            end
                        end
                    else
                        do
                            if const number = tonumber(a330.id) then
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

function v28.Start()
    --[[
      name: Start
      line: 1398
      upvalues:
        SkinFx (copy, index: 1)
        Net (copy, index: 2)
        v30 (ref,  index: 3)
        v31 (copy, index: 4)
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
        v35 (ref,  index: 34)
        v40 (copy, index: 35)
        send (copy, index: 36)
        queueReconcile (copy, index: 37)
        copyDecoy (copy, index: 38)
        v268 (ref,  index: 39)
        onCharacter (copy, index: 40)
        autoDraw (copy, index: 41)
        combatDrawToken (ref,  index: 42)
        v39 (copy, index: 43)
        enforceWant (copy, index: 44)
        drawTool (copy, index: 45)
        v28 (copy, index: 46)
        InputStats (ref,  index: 47)
        v26 (copy, index: 48)
        setSpeed (copy, index: 49)
    ]]
    task.delay(
        6,
        function()
            --[[
              line: 1400
              upvalues:
                SkinFx (copy, index: 1)
            ]]
            SkinFx.Preload(nil)
        end
    )
    local v489 = false
    local fx2 = nil
    local v491 = Net.UnreliableEvent("CombatFXU")

    v491.OnClientEvent:Connect(
        function(a492, a493)
            --[[
              line: 1408
              upvalues:
                v489 (ref, index: 1)
                fx2 (ref, index: 2)
            ]]
            if v489 and fx2 then
                fx2(a492, a493)
            end
        end
    )

    v30 = Net.Event("WeaponAction")
    local v494 = Net.Event("HitConfirm")
    local v495 = Net.Event("DamageTaken")
    local v496 = Net.Event("CombatFX")
    v31.shotId = math.floor((workspace:GetServerTimeNow() % 1e+05) * 10)
    Hud.Init()
    Guard.Init()
    Poses.Init()
    World.Init()
    Slosh.Init()
    Quality.Start()
    Touch.Start(dispatch)

    v494.OnClientEvent:Connect(
        function(a497)
            --[[
              line: 1428
              upvalues:
                onHitConfirm (copy, index: 1)
            ]]
            local success, result = pcall(onHitConfirm, a497)
            if not success then
                warn("[Combat] HitConfirm error:", result)
            end
        end
    )

    v495.OnClientEvent:Connect(
        function(a500)
            --[[
              line: 1434
              upvalues:
                onDamageTaken (copy, index: 1)
            ]]
            local success, result = pcall(onDamageTaken, a500)
            if not success then
                warn("[Combat] DamageTaken error:", result)
            end
        end
    )

    local function fx(a504, a505)
        --[[
          name: fx
          line: 1440
          upvalues:
            onCombatFX (copy, index: 1)
            Metrics (copy, index: 2)
        ]]
        local v506
        local timestamp = os.clock()
        local success, result = pcall(onCombatFX, a504, a505)
        local addFx = Metrics.AddFx
        local elapsedTime = os.clock() - timestamp

        if type(a504) ~= "string" then
            v506 = nil
        else
            v506 = a504
        end

        addFx(elapsedTime, v506)

        if not success then
            warn("[Combat] CombatFX error:", a504, result)
        end
    end

    v496.OnClientEvent:Connect(fx)
    fx2 = fx
    v489 = true
    local v512 = Net.Event("AnimRelay")
    Util.SetAnimRelay(v512)

    v512.OnClientEvent:Connect(
        function(a513, a514, a515, a516, a517, a518)
            --[[
              line: 1456
              upvalues:
                v31 (copy, index: 1)
                Util (copy, index: 2)
            ]]
            if typeof(a513) ~= "Instance" or not a513:IsA("Model") or a513 == v31.char or type(a515) ~= "string" then
                return
            end

            local humanoid = a513:FindFirstChildOfClass("Humanoid")
            local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")

            if not animator or not a513:IsDescendantOf(workspace) then
                return
            end

            local v521

            if type(a516) ~= "number" then
                v521 = 1
            else
                v521 = a516
            end

            if a514 == "Play" then
                Util.PlayAnim(animator, a515, v521, tonumber(a517), (tonumber(a518)))
                return
            end

            if a514 == "Hold" then
                Util.PlayHold(animator, a515, v521)
                return
            end

            if a514 == "Stop" then
                Util.StopAnim(animator, a515, (tonumber(a517)))
            end
        end
    )

    local v522 = {}

    task.spawn(
        function()
            --[[
              line: 1477
              upvalues:
                players (copy, index: 1)
                localPlayer (copy, index: 2)
                Combat (copy, index: 3)
                Presentation (copy, index: 4)
                v522 (copy, index: 5)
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
                                local v535 = Combat.Kind(weaponId)
                                hold = Presentation.For(weaponId, v535).hold
                            end
                        else
                            hold = nil
                        end

                        local v536 = false
                        local v537 = v522[character]

                        if v537 and v537 ~= hold then
                            Util.StopAnim(instance, v537, 0.15)
                            v522[character] = nil
                        end

                        if hold then
                            local track = Util.GetTrack(instance, hold)

                            if track and not track.IsPlaying then
                                Util.PlayAnim(instance, hold, 1, 0.2)
                            end

                            v536 = true
                        end

                        if v536 then
                            v522[character] = hold
                        end
                    end
                end

                for v539 in v522 do
                    if not v539.Parent then
                        v522[v539] = nil
                    end
                end
            end
        end
    )

    Keybinds.OnInput("Began", onInputBegan)
    Keybinds.OnInput("Ended", onInputEnded)
    userInputService.WindowFocusReleased:Connect(releaseHeld)
    local v540 = 0

    runService.Heartbeat:Connect(
        function()
            --[[
              line: 1523
              upvalues:
                count (ref,  index: 1)
                localPlayer (copy, index: 2)
                v540 (ref,  index: 3)
                timestamp (ref,  index: 4)
                isBusy (ref,  index: 5)
                reconcileEquip (copy, index: 6)
                refreshEquipped (copy, index: 7)
                timestamp2 (ref,  index: 8)
                v35 (ref,  index: 9)
                v31 (copy, index: 10)
                v40 (copy, index: 11)
                v30 (ref,  index: 12)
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

                if not (count <= equipAck) and v540 ~= count then
                    local timestamp3 = os.clock()

                    if not (4 <= timestamp3 - timestamp) then
                        if 1 <= timestamp3 - timestamp2
                            and v35
                            and v31.hum ~= nil
                            and 0 < v31.hum.Health
                            and v31.char ~= nil
                            and (v31.char.Parent ~= nil)
                        then
                            v40.resent += 1
                            local v544 = v35

                            if v544 and v30 then
                                timestamp2 = os.clock()
                                send("Equip", {tool = v544, seq = count})
                            end
                        end
                    else
                        v540 = count

                        if not isBusy then
                            isBusy = true

                            task.defer(
                                function()
                                    --[[
                                      line: 566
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

    local v547 = false

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 1541
              upvalues:
                copyDecoy (copy, index: 1)
                v268 (ref,  index: 2)
                v31 (copy, index: 3)
                Util (copy, index: 4)
                v547 (ref,  index: 5)
                Hud (copy, index: 6)
                localPlayer (copy, index: 7)
                Touch (copy, index: 8)
            ]]
            local v549
            copyDecoy()

            if v268 then
                return
            end

            local handler = v31.handler

            if handler
                and v31.hum ~= nil
                and 0 < v31.hum.Health
                and v31.char ~= nil
                and v31.char.Parent ~= nil
            then
                local success, result = pcall(
                    function()
                        --[[
                          line: 1550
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

            local v553 = not Util.CanAct()

            if v553 ~= v547 then
                v547 = v553
                Hud.SetFrozen(v553)

                if v553 and not v268 then
                    local handler2 = v31.handler

                    if handler2 and type(handler2.Interrupt) == "function" then
                        pcall(
                            function()
                                --[[
                                  line: 837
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
                v549 = combatMode == true
            else
                v549 = localPlayer:GetAttribute("State") == "Match"
            end

            local v556 = not Util.IsMouseUnlocked() and localPlayer:GetAttribute("MenuOpen") ~= true
            local setVisible = Hud.SetVisible
            local v558 = v556
                and v31.hum ~= nil
                and 0 < v31.hum.Health
                and v31.char ~= nil
                and v31.char.Parent ~= nil
                and v549
            setVisible(v558)
            Touch.SetVisible(v556 and v549)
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
                  line: 705
                  upvalues:
                    localPlayer (copy, index: 1)
                    combatDrawToken2 (copy, index: 2)
                    v31 (copy, index: 3)
                    count (ref,  index: 4)
                    timestamp (ref,  index: 5)
                    v35 (ref,  index: 6)
                    v39 (copy, index: 7)
                    v40 (copy, index: 8)
                    enforceWant (copy, index: 9)
                    v30 (ref,  index: 10)
                    timestamp2 (ref,  index: 11)
                    send (copy, index: 12)
                    drawTool (copy, index: 13)
                    v28 (copy, index: 14)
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

                    local char = v31.char
                    local hum = v31.hum

                    if char
                        and hum
                        and 0 < hum.Health
                        and char == localPlayer.Character
                        and char:IsDescendantOf(workspace)
                    then
                        local tool = char:FindFirstChildOfClass("Tool")
                        local v566 = false

                        if tool ~= nil then
                            v566 = tool ~= nil and tool:IsA("Tool") and type(tool:GetAttribute("WeaponId")) == "string"
                            v566 = v566 and tool:GetAttribute("DrawToken") == combatDrawToken2
                        end

                        if v566 then
                            local v567 = false
                            local equipAck = localPlayer:GetAttribute("EquipAck")

                            if type(equipAck) ~= "number" then
                                equipAck = 0
                            end

                            if equipAck < count then
                                v567 = os.clock() - timestamp < 4
                            end

                            if not v567 then
                                local equipSlot = localPlayer:GetAttribute("EquipSlot")

                                if type(equipSlot) == "number" then
                                    if 0 < equipSlot then
                                        return
                                    end
                                end

                                if 0.5 < os.clock() - timestamp4 then
                                    local timestamp5 = os.clock()
                                    v35 = tool
                                    count += 1
                                    v39[tool] = count
                                    timestamp = os.clock()
                                    v40.requests += 1
                                    enforceWant()

                                    if const v571 = v35 then
                                        if v30 then
                                            timestamp2 = os.clock()
                                            send("Equip", {tool = v571, seq = count})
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

                        if not v566 then
                            if type(combatDrawSlot) ~= "number" and type(combatDrawSlot) ~= "string" then
                                combatDrawSlot = 1
                            end

                            if const v572 = drawTool(combatDrawSlot, combatDrawToken2) then
                                v28.Equip(v572)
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
                  line: 1580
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
              line: 1586
              upvalues:
                localPlayer (copy, index: 1)
                InputStats (ref,  index: 2)
                Util (copy, index: 3)
                v28 (copy, index: 4)
                v26 (copy, index: 5)
                setSpeed (copy, index: 6)
            ]]
            local core = localPlayer:WaitForChild("PlayerScripts"):WaitForChild("Core", 30)
            local inputStats = core and core:WaitForChild("InputStats", 30)

            if inputStats and inputStats:IsA("ModuleScript") then
                local inputStats2 = inputStats
                local InputStats2 = require(inputStats2)
                InputStats = InputStats2
                InputStats2.Watch(Util, 512)
                InputStats2.Watch(v28, 1024)

                for _, v580 in v26 do
                    InputStats2.Watch(v580, 1024)
                end

                local probe = InputStats2.PROBE
                InputStats2.Hooked(Util.Recoil, probe.n, 1)
                InputStats2.Hooked(v26.Melee.Detect, probe.t, 1, 2, 3)
                InputStats2.Hooked(Util.AimDirection, probe.v)
                InputStats2.Hooked(setSpeed, probe.s, 1)
                InputStats2.Hooked(Util.RecoilSlow, probe.n, 1)
                InputStats2.Hooked(Util.Shake, probe.n, 1)
                probe.m = setmetatable({lastSwing = os.clock()}, v26.Melee)
                probe.ml = rawget(probe.m, "lastSwing")
            end
        end
    )
end

function v28.PlayFX(a582, a583)
    --[[
      name: PlayFX
      line: 1614
      upvalues:
        onCombatFX (copy, index: 1)
    ]]
    local success, result = pcall(onCombatFX, a582, a583)
    if not success then
        warn("[Combat] replay FX error:", a582, result)
    end
end

function v28.SetReplayHud(replayHud)
    --[[
      name: SetReplayHud
      line: 1624
      upvalues:
        v268 (ref,  index: 1)
        Touch (copy, index: 2)
        dropHandler (copy, index: 3)
        v31 (copy, index: 4)
        refreshEquipped (copy, index: 5)
    ]]
    if v268 == replayHud then
        return
    end

    v268 = replayHud

    if replayHud then
        Touch.SetVisible(false)
        return
    end

    pcall(dropHandler)
    v31.tool = nil
    pcall(refreshEquipped)
end

function v28.ReplayHitConfirm(a587)
    --[[
      name: ReplayHitConfirm
      line: 1638
      upvalues:
        onHitConfirm (copy, index: 1)
    ]]
    local success, result = pcall(onHitConfirm, a587)
    if not success then
        warn("[Combat] replay HitConfirm error:", result)
    end
end

function v28.ReplayDamageTaken(a590)
    --[[
      name: ReplayDamageTaken
      line: 1645
      upvalues:
        onDamageTaken (copy, index: 1)
    ]]
    local success, result = pcall(onDamageTaken, a590)
    if not success then
        warn("[Combat] replay DamageTaken error:", result)
    end
end

function v28.State()
    --[[
      name: State
      line: 1653
      upvalues:
        v35 (ref,  index: 13)
        v31 (copy, index: 14)
        count (ref,  index: 15)
        localPlayer (copy, index: 16)
        timestamp (ref,  index: 17)
        v40 (copy, index: 18)
        v248 (copy, index: 19)
    ]]
    local equipAck
    local equipAck2
    local v595 = v35
    local v596 = v31
    local v597 = {kind = v596.kind, speed = if v596.hum then v596.hum.WalkSpeed else nil}
    v597.shotId = v596.shotId
    v597.tool = v596.tool and v596.tool.Name or nil
    v597.wantSlot = not v595 and 0 or v595:GetAttribute("SlotIndex")
    v597.equipSeq = count
    local equipAck3 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck3) ~= "number" then
        equipAck = 0
    else
        equipAck = equipAck3
    end

    v597.equipAck = equipAck
    local equipAck4 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck4) ~= "number" then
        equipAck2 = 0
    else
        equipAck2 = equipAck4
    end

    local equipPending = equipAck2 < count and os.clock() - timestamp < 4
    v597.equipPending = equipPending
    v597.equipStats = table.clone(v40)
    v597.inputs = v248.n
    v597.lastInput = v248.last

    return v597
end

return v28