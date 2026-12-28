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
local v42 = {burst = 3, gap = 0.3, debt = -1, tokens = 3, at = 0, timer = false, waited = 0, pick = nil, schedule = nil, press = {}}
local InputStats = nil

local _ = setmetatable(
    {},
    {
        __index = (function(self, key)
            --[[
              name: __index
              line: 170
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
              line: 176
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

local v50 = {}
local v51 = {}
local v52 = {shotId = 0, speed = {[v51] = true}}
local v53 = {shotId = 0, speed = {[v51] = true}}
local v54 = {shotId = 0, speed = {[v51] = true}}
local v55 = {shotId = 0, speed = {[v51] = true}}
local v56 = {shotId = 0, speed = {[v51] = true}}
local v57 = {shotId = 0, speed = {[v51] = true}}
local v58 = {shotId = 0, speed = {[v51] = true}}
local v59 = {shotId = 0, speed = {[v51] = true}}
local v60 = {shotId = 0, speed = {[v51] = true}}
local v61 = {shotId = 0, speed = {[v51] = true}}
local v62 = {shotId = 0, speed = {[v51] = true}}
local v63 = {v60, v55, v62, v58, v52, v56, v59, v61, v53, v57, v54}
local v64 = {shotId = 0}

local function copyDecoy()
    --[[
      name: copyDecoy
      line: 211
      upvalues:
        v50 (copy, index: 1)
        v64 (copy, index: 2)
        v31 (copy, index: 3)
        v63 (copy, index: 4)
        v51 (copy, index: 5)
        InputStats (ref,  index: 6)
    ]]
    local v66 = v50.lastSwing ~= v64.lastSwing or v50.holding ~= v64.holding
    local handler = v31.handler
    v50.lastSwing = if handler then rawget(handler, "lastSwing") else nil
    v50.holding = if handler then rawget(handler, "holding") else nil

    for _, v69 in v63 do
        if v69.handler ~= v64.handler or v69.shotId ~= v64.shotId or v69.speed[v51] ~= true then
            v66 = true
            v69.speed[v51] = true
        end

        v69.handler = if handler then v50 else nil
        v69.shotId = v31.shotId
    end

    if v66 and InputStats then
        InputStats.Note(256)
    end

    v64.handler = if handler then v50 else nil
    v64.shotId = v31.shotId
    v64.lastSwing = v50.lastSwing
    v64.holding = v50.holding
end

local function send(a71, a72)
    --[[
      name: send
      line: 233
      upvalues:
        InputStats (ref,  index: 1)
        v39 (copy, index: 2)
        v30 (ref,  index: 3)
    ]]
    if InputStats then
        InputStats.Caller(8192)
    end

    local tool = a72.tool

    if tool and v39[tool] then
        a72.eq = v39[tool]
    end

    a72.ct = os.clock()
    local dir = a72.dir

    if typeof(dir) == "Vector3" then
        a72.q = (dir.X * 3) + (dir.Y * 5) + (dir.Z * 7)
    end

    v30:FireServer(a71, a72)
end

local function nextId()
    --[[
      name: nextId
      line: 253
      upvalues:
        v31 (copy, index: 1)
    ]]
    v31.shotId += 1
    return v31.shotId
end

local v76 = {Aim = "Aim", Draw = "Charge", Throw = "Charge", Charge = "Charge", Block = "Block", Reload = "Reload", Use = "Use"}

local function applySpeed()
    --[[
      name: applySpeed
      line: 264
      upvalues:
        v31 (copy, index: 1)
        v76 (copy, index: 2)
        Simulation (copy, index: 3)
    ]]
    local v78 = {Aim = false, Charge = false, Block = false, Reload = false, Use = false}

    for v79 in v31.speed do
        if const v80 = v76[v79] then
            v78[v80] = true
        end
    end

    for v81, v82 in v78 do
        Simulation.SetInput(v81, v82)
    end
end

local function setSpeed(key, value)
    --[[
      name: setSpeed
      line: 277
      upvalues:
        Util (copy, index: 1)
        v31 (copy, index: 2)
        applySpeed (copy, index: 3)
    ]]
    local v86 = Util.Probe(key, value)
    if v86 ~= nil then
        return v86
    end

    v31.speed[key] = value
    applySpeed()
    return if const v87 = Util.ProbeValues() then v87.k * (value or 1) else nil
end

local v88 = {}

local function emitView(a90, a91)
    --[[
      name: emitView
      line: 293
      upvalues:
        v88 (copy, index: 1)
    ]]
    for _, v93 in v88 do
        local success, result = pcall(v93, a90, a91)
        if not success then
            warn("[Combat] view event listener error:", result)
        end
    end
end

function v28.OnViewEvent(target)
    --[[
      name: OnViewEvent
      line: 303
      upvalues:
        v88 (copy, index: 1)
    ]]
    table.insert(v88, target)
    return function()
        --[[
          line: 305
          upvalues:
            v88 (copy, index: 1)
            target (copy, index: 2)
        ]]
        if const index = table.find(v88, target) then
            table.remove(v88, index)
        end
    end
end

local function presetFor(a99, a100)
    --[[
      name: presetFor
      line: 313
      upvalues:
        Presentation (copy, index: 1)
    ]]
    return Presentation.For(a100, a99)
end

local function modelOf(a102)
    --[[
      name: modelOf
      line: 317
    ]]
    if typeof(a102) ~= "Instance" then
        return nil
    end

    if a102:IsA("Player") then
        return a102.Character
    end

    if a102:IsA("Model") then
        return a102
    end

    return nil
end

local function rootOf(a104)
    --[[
      name: rootOf
      line: 330
    ]]
    local v105

    if typeof(a104) == "Instance" then
        if a104:IsA("Player") then
            v105 = a104.Character
        else
            v105 = if a104:IsA("Model") then a104 else nil
        end
    else
        v105 = nil
    end

    local humanoidRootPart = v105 and v105:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
        return humanoidRootPart
    end

    return nil
end

local function toolOf(a108)
    --[[
      name: toolOf
      line: 336
    ]]
    return a108 and a108:FindFirstChildOfClass("Tool") or nil
end

local function isFar(a110)
    --[[
      name: isFar
      line: 340
      upvalues:
        Effects (copy, index: 1)
    ]]
    return a110 ~= nil and Effects.NEAR < Effects.CamDistance(a110)
end

local function nameOf(character)
    --[[
      name: nameOf
      line: 344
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
      line: 361
      upvalues:
        v31 (copy, index: 1)
        applySpeed (copy, index: 2)
    ]]
    if const handler = v31.handler then
        v31.handler = nil
        pcall(
            function()
                --[[
                  line: 365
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
      line: 374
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
        local v120 = if combatMode == nil then localPlayer:GetAttribute("State") == "Match" else combatMode == true
        if v120 then
            local v121 = if v35 and v35.Parent == char then v35 else char:FindFirstChildOfClass("Tool")

            if v121 == v31.tool and v31.handler then
                return
            elseif const handler = v31.handler then
                v31.handler = nil
                pcall(
                    function()
                        --[[
                          line: 365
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
            v31.tool = v121
            local v123 = Combat.FISTS_ID

            if v121 then
                v123 = v121:GetAttribute("WeaponId")

                if type(v123) ~= "string" or not Weapons.Get(v123) then
                    Hud.SetStyle("Dot")
                    return
                end
            end

            local def = Weapons.Get(v123)
            local tuning = Combat.Tuning(v123)
            local kind = Combat.Kind(v123) or "Fists"
            v31.kind = kind
            v31.baseSpeed = tuning.speedMult or 1
            applySpeed()
            local v127 = v26[v27[kind] or ""]
            if not v127 then
                Hud.SetStyle("Dot")
                return
            end

            local v128 = {player = localPlayer, char = char, hum = v31.hum, root = v31.root, animator = v31.animator, tool = v121, weaponId = v123, def = def, tuning = tuning, kind = kind, preset = Presentation.For(v123, kind), send = send, nextId = nextId, setSpeed = setSpeed, alive = alive, emit = emitView}
            local handler2 = v127.new(v128)
            v31.handler = handler2
            Hud.SetPips(0, 0)
            Hud.SetArc(nil)
            local setWeapon = Touch.SetWeapon
            local v131 = if v121 then kind else nil
            setWeapon(v131, tuning)
            local success, result = pcall(
                function()
                    --[[
                      line: 436
                      upvalues:
                        handler2 (copy, index: 1)
                    ]]
                    handler2:Equip()
                end
            )
            if not success then
                warn("[Combat] equip error:", result)
            end

            local v134 = Util.GuardRecovery(v121)

            if 0 < v134 then
                Hud.SetArc(v134, Color3.fromRGB(150, 196, 236))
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
                  line: 365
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

local function isWeaponTool(a137)
    --[[
      name: isWeaponTool
      line: 451
    ]]
    return a137 ~= nil and a137:IsA("Tool") and type(a137:GetAttribute("WeaponId")) == "string"
end

local function backpack()
    --[[
      name: backpack
      line: 458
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
      line: 474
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
      line: 480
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
      line: 484
      upvalues:
        v31 (copy, index: 1)
        backpack (copy, index: 2)
    ]]
    local v152 = {v31.char, (backpack())}

    for _, v154 in v152 do
        if v154 then
            for _, child in v154:GetChildren() do
                local v157 = child ~= nil and child:IsA("Tool") and type(child:GetAttribute("WeaponId")) == "string"

                if v157 and child:GetAttribute("SlotIndex") == equipSlot then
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
      line: 498
      upvalues:
        v31 (copy, index: 1)
        v35 (ref,  index: 2)
        backpack (copy, index: 3)
    ]]
    local char = v31.char
    local hum = v31.hum
    local v161 = v35

    if not char or not hum or hum.Health <= 0 or not v161 then
        return
    end

    local parent = backpack()

    if v161.Parent ~= char and v161.Parent ~= parent then
        v35 = nil
        return
    end

    if v161.Parent ~= char then
        hum:EquipTool(v161)
    end

    if parent then
        for _, child in char:GetChildren() do
            if child ~= v161 then
                local v165 = child ~= nil and child:IsA("Tool") and type(child:GetAttribute("WeaponId")) == "string"
                if not v165 then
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
      line: 520
      upvalues:
        v35 (ref,  index: 1)
        v30 (ref,  index: 2)
        timestamp2 (ref,  index: 3)
        send (copy, index: 4)
        count (ref,  index: 5)
    ]]
    local v167 = v35

    if v167 and v30 then
        timestamp2 = os.clock()
        send("Equip", {tool = v167, seq = count})
    end
end

local function requestEquip(key)
    --[[
      name: requestEquip
      line: 529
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
    local v170 = v35

    if v170 and v30 then
        timestamp2 = os.clock()
        send("Equip", {tool = v170, seq = count})
    end
end

local function reconcileEquip()
    --[[
      name: reconcileEquip
      line: 540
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
    local v175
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
        v175 = toolInSlot(equipSlot)
    else
        v175 = nil
    end

    if v175 then
        if v35 ~= v175 then
            if v35 ~= nil then
                v40.adopted += 1
            end

            v35 = v175
            local v179 = v39[v175] or count
            v39[v175] = v179
        end

        enforceWant()

        return
    end

    if v35 and 2 < os.clock() - timestamp3 then
        timestamp3 = os.clock()
        v40.reasked += 1
        local v180 = v35
        v35 = v180
        count += 1
        v39[v180] = count
        timestamp = os.clock()
        v40.requests += 1
        enforceWant()
        local v181 = v35

        if v181 and v30 then
            timestamp2 = os.clock()
            send("Equip", {tool = v181, seq = count})
        end
    end
end

local isBusy = false

local function queueReconcile()
    --[[
      name: queueReconcile
      line: 574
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
              line: 579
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

local function onToolAdded(a185)
    --[[
      name: onToolAdded
      line: 590
      upvalues:
        v35 (ref,  index: 1)
        v31 (copy, index: 2)
        v40 (copy, index: 3)
        isBusy (ref,  index: 4)
        reconcileEquip (copy, index: 5)
        refreshEquipped (copy, index: 6)
    ]]
    if a185 ~= v35 and a185.Parent == v31.char then
        local v186 = a185 ~= nil and a185:IsA("Tool") and type(a185:GetAttribute("WeaponId")) == "string"
        if v186 then
            v40.stale += 1

            if not isBusy then
                isBusy = true

                task.defer(
                    function()
                        --[[
                          line: 579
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

local function paceTokens()
    --[[
      name: paceTokens
      line: 598
      upvalues:
        v42 (copy, index: 1)
    ]]
    local timestamp = os.clock()
    v42.tokens = math.min(v42.burst, v42.tokens + ((timestamp - v42.at) / v42.gap))
    v42.at = timestamp

    return v42.tokens
end

local function takePick()
    --[[
      name: takePick
      line: 606
      upvalues:
        v42 (copy, index: 1)
        v31 (copy, index: 2)
        backpack (copy, index: 3)
        v35 (ref,  index: 4)
        count (ref,  index: 5)
        v39 (copy, index: 6)
        timestamp (ref,  index: 7)
        v40 (copy, index: 8)
        enforceWant (copy, index: 9)
        v30 (ref,  index: 10)
        timestamp2 (ref,  index: 11)
        send (copy, index: 12)
        refreshEquipped (copy, index: 13)
    ]]
    local pick = v42.pick
    v42.pick = nil

    if pick
        and v31.hum ~= nil
        and 0 < v31.hum.Health
        and v31.char ~= nil
        and (v31.char.Parent ~= nil)
        and (pick.Parent == v31.char or pick.Parent == backpack())
    then
        v42.tokens -= 1
        v35 = pick
        count += 1
        v39[pick] = count
        timestamp = os.clock()
        v40.requests += 1
        enforceWant()
        local v191 = v35

        if v191 and v30 then
            timestamp2 = os.clock()
            send("Equip", {tool = v191, seq = count})
        end

        refreshEquipped()
    end
end

function v28.Equip(pick)
    --[[
      name: Equip
      line: 618
      upvalues:
        v31 (copy, index: 1)
        backpack (copy, index: 2)
        v35 (ref,  index: 3)
        v42 (copy, index: 4)
        count (ref,  index: 5)
        v39 (copy, index: 6)
        timestamp (ref,  index: 7)
        v40 (copy, index: 8)
        enforceWant (copy, index: 9)
        v30 (ref,  index: 10)
        timestamp2 (ref,  index: 11)
        send (copy, index: 12)
        refreshEquipped (copy, index: 13)
    ]]
    local char = v31.char
    local hum = v31.hum

    if pick and char and hum and not (hum.Health <= 0) then
        local v195 = pick ~= nil and pick:IsA("Tool") and type(pick:GetAttribute("WeaponId")) == "string"
        if v195 then
            local instance = backpack()

            if pick.Parent ~= char and pick.Parent ~= instance then
                return false
            end

            if pick == v35 then
                if pick.Parent == char then
                    v42.pick = nil
                    return true
                end
            end

            local timestamp3 = os.clock()
            v42.tokens = math.min(v42.burst, v42.tokens + ((timestamp3 - v42.at) / v42.gap))
            v42.at = timestamp3

            if v42.tokens < 1 and v35 ~= nil then
                if v42.schedule then
                    v42.pick = pick
                    v42.waited += 1
                    v42.schedule()

                    return true
                end
            end

            v42.pick = nil
            v42.tokens -= 1
            v35 = pick
            count += 1
            v39[pick] = count
            timestamp = os.clock()
            v40.requests += 1
            enforceWant()
            local v198 = v35

            if v198 and v30 then
                timestamp2 = os.clock()
                send("Equip", {tool = v198, seq = count})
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
      line: 646
      upvalues:
        v42 (copy, index: 1)
        v35 (ref,  index: 2)
    ]]
    return v42.pick or v35
end

local function onCharacter(char: Model?)
    --[[
      name: onCharacter
      line: 650
      upvalues:
        v31 (copy, index: 1)
        applySpeed (copy, index: 2)
        v42 (copy, index: 3)
        v35 (ref,  index: 4)
        Util (copy, index: 5)
        Combat (copy, index: 6)
        v30 (ref,  index: 7)
        v40 (copy, index: 8)
        isBusy (ref,  index: 9)
        reconcileEquip (copy, index: 10)
        refreshEquipped (copy, index: 11)
        Hud (copy, index: 12)
        Touch (copy, index: 13)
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
                  line: 365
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
    v42.pick = nil
    table.clear(v42.press)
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
                  line: 678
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
                        local v208 = child ~= nil
                            and child:IsA("Tool")
                            and type(child:GetAttribute("WeaponId")) == "string"

                        if v208 and child ~= v35 and child.Parent == v31.char then
                            local v209 = child ~= nil
                                and child:IsA("Tool")
                                and type(child:GetAttribute("WeaponId")) == "string"
                            if v209 then
                                v40.stale += 1

                                if not isBusy then
                                    isBusy = true

                                    task.defer(
                                        function()
                                            --[[
                                              line: 579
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
                  line: 687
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
                                  line: 579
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
                  line: 695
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
                              line: 365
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
        local v212 = instance ~= nil and instance:IsA("Tool") and type(instance:GetAttribute("WeaponId")) == "string"

        if v212 and instance ~= v35 and instance.Parent == v31.char then
            local v213 = instance ~= nil
                and instance:IsA("Tool")
                and type(instance:GetAttribute("WeaponId")) == "string"
            if v213 then
                v40.stale += 1

                if not isBusy then
                    isBusy = true

                    task.defer(
                        function()
                            --[[
                              line: 579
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
      line: 717
      upvalues:
        v31 (copy, index: 1)
        backpack (copy, index: 2)
    ]]
    local child
    local v219 = {v31.char, (backpack())}

    for _, v221 in v219 do
        if v221 then
            for _, child2 in v221:GetChildren() do
                local v224 = child2 ~= nil and child2:IsA("Tool") and type(child2:GetAttribute("WeaponId")) == "string"
                local slotIndex, v226
                local child3
                local v228, v229, v230, v231 = false, false, false, false

                if v224 and child2:GetAttribute("DrawToken") == combatDrawToken then
                    if type(combatDrawSlot) ~= "string" then
                        v228 = true
                    elseif child2:GetAttribute("Slot") == combatDrawSlot then
                        v229 = true
                    else
                        v228 = true
                    end
                end

                if v228 then
                    if type(combatDrawSlot) ~= "number" then
                        child3 = child2
                        v230 = true
                    elseif child2:GetAttribute("SlotIndex") ~= combatDrawSlot then
                        child3 = child2
                        v230 = true
                    else
                        v229 = true
                    end
                end

                if v229 then
                    return child2
                end

                if v230 then
                    slotIndex = child3:GetAttribute("SlotIndex")
                    v226 = child
                    v226 = v226 and child:GetAttribute("SlotIndex")

                    if child then
                        if type(slotIndex) == "number" and type(v226) == "number" and slotIndex < v226 then
                            v231 = true
                        end
                    else
                        v231 = true
                    end
                end

                if v231 then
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
      line: 742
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
              line: 748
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
                    local v240 = false

                    if tool ~= nil then
                        v240 = tool ~= nil and tool:IsA("Tool") and type(tool:GetAttribute("WeaponId")) == "string"
                        v240 = v240 and tool:GetAttribute("DrawToken") == combatDrawToken2
                    end

                    if v240 then
                        local v241 = false
                        local equipAck = localPlayer:GetAttribute("EquipAck")

                        if type(equipAck) ~= "number" then
                            equipAck = 0
                        end

                        if equipAck < count then
                            v241 = os.clock() - timestamp < 4
                        end

                        if not v241 then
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

                                if const v245 = v35 then
                                    if v30 then
                                        timestamp2 = os.clock()
                                        send("Equip", {tool = v245, seq = count})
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

                    if not v240 then
                        if type(combatDrawSlot) ~= "number" and type(combatDrawSlot) ~= "string" then
                            combatDrawSlot = 1
                        end

                        if const v246 = drawTool(combatDrawSlot, combatDrawToken2) then
                            v28.Equip(v246)
                        end
                    end
                end

                task.wait(0.1)
            end
        end
    )
end

local v247 = {Attack = "Primary", Aim = "Secondary", Reload = "Reload"}

local function mapInput(a249)
    --[[
      name: mapInput
      line: 790
      upvalues:
        Keybinds (copy, index: 1)
        v247 (copy, index: 2)
    ]]
    local v250

    for _, v252 in Keybinds.PadActionsOf(a249) do
        v250 = v247[v252]

        if v250 then
            return v250
        end
    end

    local userInputType = a249.UserInputType

    if userInputType ~= Enum.UserInputType.Keyboard
        and userInputType ~= Enum.UserInputType.MouseButton1
        and userInputType ~= Enum.UserInputType.MouseButton2
    then
        if userInputType ~= Enum.UserInputType.MouseButton3 then
            return nil
        end
    end

    return if const v254 = Keybinds.ActionOf(a249) then v247[v254] else nil
end

local v255 = {n = 0, last = ""}

local function handlerInput(key, a258)
    --[[
      name: handlerInput
      line: 811
      upvalues:
        v42 (copy, index: 1)
        v31 (copy, index: 2)
        backpack (copy, index: 3)
        v35 (ref,  index: 4)
        count (ref,  index: 5)
        v39 (copy, index: 6)
        timestamp (ref,  index: 7)
        v40 (copy, index: 8)
        enforceWant (copy, index: 9)
        v30 (ref,  index: 10)
        timestamp2 (ref,  index: 11)
        send (copy, index: 12)
        refreshEquipped (copy, index: 13)
        v255 (copy, index: 14)
    ]]
    local pick
    local v260, v261, v262 = false, false, false

    if v42.pick then
        if a258 then
            local timestamp3 = os.clock()
            v42.tokens = math.min(v42.burst, v42.tokens + ((timestamp3 - v42.at) / v42.gap))
            v42.at = timestamp3
            local tokens = v42.tokens

            if not (v42.debt < tokens) then
                v262 = true
            else
                pick = v42.pick
                v42.pick = nil

                if pick then
                    if v31.hum ~= nil
                        and 0 < v31.hum.Health
                        and v31.char ~= nil
                        and v31.char.Parent ~= nil
                    then
                        if pick.Parent == v31.char then
                            v260 = true
                        elseif pick.Parent ~= backpack() then
                            v261 = true
                        else
                            v260 = true
                        end
                    else
                        v261 = true
                    end
                else
                    v261 = true
                end
            end
        else
            v262 = true
        end
    end

    if v260 then
        v42.tokens -= 1
        v35 = pick
        count += 1
        v39[pick] = count
        timestamp = os.clock()
        v40.requests += 1
        enforceWant()
        local v265 = v35

        if v265 and v30 then
            timestamp2 = os.clock()
            send("Equip", {tool = v265, seq = count})
        end

        refreshEquipped()
        v261 = true
    end

    if v261 then
        table.clear(v42.press)
        v31.pressed[key] = true
    end

    if v262 then
        if a258 then
            v42.press[key] = "down"
            return
        end

        if v42.press[key] then
            v42.press[key] = "tap"
            return
        end
    end

    local handler = v31.handler
    if not handler then
        return
    end

    v255.n += 1
    local v267 = a258 and "+" or "-"
    v255.last = key .. v267
    local success, result = pcall(
        function()
            --[[
              line: 832
              upvalues:
                handler (copy, index: 1)
                key (copy, index: 2)
                a258 (copy, index: 3)
            ]]
            handler:Input(key, a258)
        end
    )
    if not success then
        warn("[Combat] input error:", result)
    end
end

v42.schedule = function()
    --[[
      line: 840
      upvalues:
        v42 (copy, index: 1)
        v31 (copy, index: 2)
        backpack (copy, index: 3)
        v35 (ref,  index: 4)
        count (ref,  index: 5)
        v39 (copy, index: 6)
        timestamp (ref,  index: 7)
        v40 (copy, index: 8)
        enforceWant (copy, index: 9)
        v30 (ref,  index: 10)
        timestamp2 (ref,  index: 11)
        send (copy, index: 12)
        refreshEquipped (copy, index: 13)
        Util (copy, index: 14)
        handlerInput (copy, index: 15)
        v255 (copy, index: 16)
    ]]
    if v42.timer then
        return
    end

    v42.timer = true

    task.delay(
        math.max(1 - v42.tokens, 0) * v42.gap,
        function()
            --[[
              line: 845
              upvalues:
                v42 (copy, index: 1)
                v31 (copy, index: 2)
                backpack (copy, index: 3)
                v35 (ref,  index: 4)
                count (ref,  index: 5)
                v39 (copy, index: 6)
                timestamp (ref,  index: 7)
                v40 (copy, index: 8)
                enforceWant (copy, index: 9)
                v30 (ref,  index: 10)
                timestamp2 (ref,  index: 11)
                send (copy, index: 12)
                refreshEquipped (copy, index: 13)
                Util (copy, index: 14)
                handlerInput (copy, index: 15)
                v255 (copy, index: 16)
            ]]
            v42.timer = false

            if not v42.pick then
                table.clear(v42.press)
                return
            end

            local timestamp3 = os.clock()
            v42.tokens = math.min(v42.burst, v42.tokens + ((timestamp3 - v42.at) / v42.gap))
            v42.at = timestamp3

            if v42.tokens < 0.99 then
                v42.schedule()
                return
            end

            local pick = v42.pick
            v42.pick = nil

            if pick then
                local v272 = v31.hum ~= nil
                    and 0 < v31.hum.Health
                    and v31.char ~= nil
                    and v31.char.Parent ~= nil

                if v272 and (pick.Parent == v31.char or pick.Parent == backpack()) then
                    v272.tokens -= 1
                    v35 = pick
                    count += 1
                    v39[pick] = count
                    timestamp = os.clock()
                    v40.requests += 1
                    enforceWant()
                    local v273 = v35

                    if v273 and v30 then
                        timestamp2 = os.clock()
                        send("Equip", {tool = v273, seq = count})
                    end

                    refreshEquipped()
                end
            end

            local values = table.clone(v42.press)
            table.clear(v42.press)

            for key, value in values do
                if v31.handler then
                    if v31.hum == nil
                        or not (0 < v31.hum.Health)
                        or v31.char == nil
                        or v31.char.Parent == nil
                    then
                        continue
                    end

                    if Util.IsMouseUnlocked() then
                        continue
                    end

                    v31.pressed[key] = true
                    handlerInput(key, true)

                    if value ~= "tap" then
                        continue
                    end

                    v31.pressed[key] = nil

                    if v42.pick and v42.press[key] then
                        v42.press[key] = "tap"
                    elseif const handler = v31.handler then
                        v255.n += 1
                        v255.last = key .. "-"
                        local v278 = false
                        local success, result = pcall(
                            function()
                                --[[
                                  line: 832
                                  upvalues:
                                    handler (copy, index: 1)
                                    key (copy, index: 2)
                                    v278 (copy, index: 3)
                                ]]
                                handler:Input(key, v278)
                            end
                        )
                        if not success then
                            warn("[Combat] input error:", result)
                        end
                    end
                end
            end
        end
    )
end

local function onInputBegan(a282, a283)
    --[[
      name: onInputBegan
      line: 871
      upvalues:
        mapInput (copy, index: 1)
        v31 (copy, index: 2)
        Util (copy, index: 3)
        Keybinds (copy, index: 4)
        handlerInput (copy, index: 5)
    ]]
    if a283 then
        return
    end

    local key = mapInput(a282)

    if key
        and v31.handler
        and v31.hum ~= nil
        and 0 < v31.hum.Health
        and v31.char ~= nil
        and (v31.char.Parent ~= nil)
        and not Util.IsMouseUnlocked()
        and (not Keybinds.PadBlocked() or not (0 < #Keybinds.PadActionsOf(a282)))
    then
        v31.pressed[key] = true
        handlerInput(key, true)
    end
end

local function onInputEnded(a286, a287)
    --[[
      name: onInputEnded
      line: 886
      upvalues:
        mapInput (copy, index: 1)
        v31 (copy, index: 2)
        v42 (copy, index: 3)
        v255 (copy, index: 4)
    ]]
    local v288 = mapInput(a286)

    if not v288 or not v31.pressed[v288] then
        return
    end

    v31.pressed[v288] = nil

    if v42.pick and v42.press[v288] then
        v42.press[v288] = "tap"
        return
    end

    local handler = v31.handler
    if not handler then
        return
    end

    v255.n += 1
    v255.last = v288 .. "-"
    local v290 = false
    local success, result = pcall(
        function()
            --[[
              line: 832
              upvalues:
                handler (copy, index: 1)
                v288 (copy, index: 2)
                v290 (copy, index: 3)
            ]]
            handler:Input(v288, v290)
        end
    )
    if not success then
        warn("[Combat] input error:", result)
    end
end

local function dispatch(key, a295)
    --[[
      name: dispatch
      line: 896
      upvalues:
        InputStats (ref,  index: 1)
        v31 (copy, index: 2)
        Util (copy, index: 3)
        handlerInput (copy, index: 4)
    ]]
    local v296 = false

    if InputStats then
        InputStats.Caller(8192)
    end

    if a295 then
        if v31.handler then
            if v31.hum ~= nil
                and 0 < v31.hum.Health
                and v31.char ~= nil
                and (v31.char.Parent ~= nil)
                and not Util.IsMouseUnlocked()
            then
                v31.pressed[key] = true
            else
                v296 = true
            end
        else
            v296 = true
        end
    else
        if not v31.pressed[key] then
            return
        end

        v31.pressed[key] = nil
    end

    if v296 then
        return
    end

    handlerInput(key, a295)
end

v28.Dispatch = dispatch
local v297 = false

local function interrupt()
    --[[
      name: interrupt
      line: 919
      upvalues:
        v297 (ref,  index: 1)
        v31 (copy, index: 2)
    ]]
    if v297 then
        return
    end

    local handler = v31.handler

    if handler and type(handler.Interrupt) == "function" then
        pcall(
            function()
                --[[
                  line: 925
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
      line: 938
      upvalues:
        v42 (copy, index: 1)
        v31 (copy, index: 2)
        v297 (ref,  index: 3)
        v255 (copy, index: 4)
    ]]
    table.clear(v42.press)

    if next(v31.pressed) == nil then
        return
    end

    if not v297 then
        local handler = v31.handler

        if handler and type(handler.Interrupt) == "function" then
            pcall(
                function()
                    --[[
                      line: 925
                      upvalues:
                        handler (copy, index: 1)
                    ]]
                    handler:Interrupt()
                end
            )
        end
    end

    for _, v303 in {"Primary", "Secondary", "Reload"} do
        if v31.pressed[v303] then
            v31.pressed[v303] = nil

            if v42.pick and v42.press[v303] then
                v42.press[v303] = "tap"
            elseif const handler = v31.handler then
                v255.n += 1
                v255.last = v303 .. "-"
                local v305 = false
                local success, result = pcall(
                    function()
                        --[[
                          line: 832
                          upvalues:
                            handler (copy, index: 1)
                            v303 (copy, index: 2)
                            v305 (copy, index: 3)
                        ]]
                        handler:Input(v303, v305)
                    end
                )
                if success then
                    continue
                end

                warn("[Combat] input error:", result)
            end
        end
    end

    table.clear(v31.pressed)
end

local timestamp4 = 0

local function onHitConfirm(a310)
    --[[
      name: onHitConfirm
      line: 957
      upvalues:
        Util (copy, index: 1)
        Hud (copy, index: 2)
        Effects (copy, index: 3)
        Combat (copy, index: 4)
        SkinShot (copy, index: 5)
        v297 (ref,  index: 6)
        v31 (copy, index: 7)
        nameOf (copy, index: 8)
        Loc (copy, index: 9)
        Presentation (copy, index: 10)
        timestamp4 (ref,  index: 11)
    ]]
    if type(a310) ~= "table" then
        return
    end

    local position

    if typeof(a310.position) ~= "Vector3" then
        position = nil
    else
        position = a310.position
    end

    local number = tonumber(a310.amount) or 0
    local v313 = a310.headshot == true or a310.crit == true
    local victim = a310.victim
    local number2 = tonumber(a310.armor) or 0

    if a310.armorBroken then
        Util.Sound("Shield_Break")
    end

    if position and 0 < number then
        local v316 = a310.dot and "dot"
            or a310.killed and "kill"
            or v313 and "crit"
            or a310.blocked and "blocked"
            or 0 < number2 and (number - number2 < 0.5 and "armor" or "health")
            or "health"
        local v317 = if a310.dot then nil else a310.headshot and "HEADSHOT"
            or a310.crit and "BACKSTAB"
            or a310.blocked and "BLOCKED"
            or a310.armorBroken and "ARMOR BROKEN"
            or nil
        Hud.DamageNumber(position, number, v316, victim, v317)
    end

    if a310.dot then
        return
    end

    local v318 = Effects.ConsumePrediction(victim)
    local timestamp = os.clock()
    local v320 = Combat.Kind(a310.weaponId)
    local isMelee = Combat.IsMelee(v320)

    if a310.killed then
        Hud.Hitmarker("kill")
        local sound = Util.Sound
        local v323 = a310.headshot and "Kill_Confirm_Headshot" or "Kill_Confirm"
        sound(v323)

        if a310.headshot then
            local crunch = SkinShot.Crunch
            local v325 = if v297 then nil else SkinShot.OfModel(v31.char, a310.weaponId)
            crunch(v325, true)
        end

        v31.killStreak = not (timestamp - v31.lastKillAt <= 4) and 1 or v31.killStreak + 1
        v31.lastKillAt = timestamp
        local v327 = if const text = nameOf(victim) then string.upper(text) else nil

        if not (2 <= v31.killStreak) then
            local killBanner = Hud.KillBanner
            local v329 = not v327 and "ELIMINATED" or `ELIMINATED {v327}`
            local v330 = if a310.headshot then Loc.T("HEADSHOT") else nil
            killBanner(v329, v330)
        else
            local v331
            local v332 = v31.killStreak ~= 2 and "TRIPLE ELIMINATION" or "DOUBLE ELIMINATION"

            if v327 and a310.headshot then
                v331 = `{v327} · {(Loc.T("HEADSHOT"))}`
            else
                v331 = v327 or (if a310.headshot then Loc.T("HEADSHOT") else nil)
            end

            Hud.KillBanner(v332, v331)
        end

        Util.Shake(0.35, 0.18)
    else
        local hitmarker = Hud.Hitmarker
        local v334 = v313 and "crit" or "hit"
        hitmarker(v334)

        if a310.headshot then
            Util.Sound("Hitmarker_Headshot")
            local crunch = SkinShot.Crunch
            local v336 = if v297 then nil else SkinShot.OfModel(v31.char, a310.weaponId)
            crunch(v336)
        elseif a310.crit then
            local sound = Util.Sound
            local weaponId = a310.weaponId
            sound((Presentation.For(weaponId, v320).critSound or "Hitmarker_Crit"))
        elseif 0.06 < timestamp - timestamp4 then
            timestamp4 = timestamp
            local sound = Util.Sound
            local v340 = isMelee and "Hitmarker" or "Hitmarker_Ranged"
            sound(v340)
        end
    end

    if position and isMelee and not v318 then
        local weaponId = a310.weaponId
        local v342 = Presentation.For(weaponId, v320)
        local sound = Util.Sound
        local hitSound = v342.hitSound or "Hit_Melee"
        sound(hitSound, position)
    end
end

local function onDamageTaken(a346)
    --[[
      name: onDamageTaken
      line: 1035
      upvalues:
        Hud (copy, index: 1)
        RankFx (copy, index: 2)
        Util (copy, index: 3)
        v297 (ref,  index: 4)
        v31 (copy, index: 5)
        emitView (copy, index: 6)
        Guard (copy, index: 7)
    ]]
    if type(a346) ~= "table" then
        return
    end

    local number = tonumber(a346.amount) or 0
    local fromPosition = a346.fromPosition

    if a346.damageType == "Burn" then
        Hud.Hurt(0.2, Color3.fromRGB(255, 120, 40))
        return
    end

    if a346.damageType == "World" or a346.weaponId == "ring" then
        Hud.Hurt(0.25, Color3.fromRGB(255, 110, 40))
        return
    end

    if a346.damageType == "Sting" then
        Hud.Hurt(0.18, Color3.fromRGB(220, 160, 40))
        RankFx.Stung()
        Util.Sound("Damage_Receive", nil, {Volume = 0.6, PlaybackSpeed = 1.18})

        if a346.interrupted then
            if not v297 then
                local handler = v31.handler

                if handler and type(handler.Interrupt) == "function" then
                    pcall(
                        function()
                            --[[
                              line: 925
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

    local number2 = tonumber(a346.armor) or 0

    if not v297 then
        emitView("Hurt", {amount = number, blocked = a346.blocked == true})
    end

    if a346.interrupted then
        if not v297 then
            local handler = v31.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 925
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

    if a346.armorBroken then
        Util.Sound("Shield_Break")
        Hud.Toast("ARMOR BROKEN", Color3.fromRGB(200, 210, 225), 1.1)
    end

    if a346.guardBroken then
        if not v297 then
            local handler = v31.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 925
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

    if a346.blocked then
        Hud.Hurt(math.min(0.35, number / 60), Color3.fromRGB(110, 190, 255))
        Hud.BlockPulse()

        if not v297 then
            Guard.Impact(v31.char, true)
        end
    elseif 0 < number2 and number - number2 < 0.5 then
        Hud.Hurt(math.min(0.3, number / 70), Color3.fromRGB(170, 185, 205))
        Util.Shake(math.clamp(number / 70, 0.15, 0.6), 0.2)
        Util.Sound("Impact_Metal")
    else
        local v353
        Hud.Hurt(number / 35, nil)
        Util.Shake(math.clamp(number / 45, 0.2, 1.1), 0.28)
        Util.Recoil(math.clamp(number / 12, 0.5, 4), (math.random() - 0.5) * 3)
        local sound = Util.Sound

        if not (30 <= number) then
            v353 = "Damage_Receive"
        else
            v353 = "Damage_Receive_Heavy"
        end

        sound(v353)
    end

    if type(a346.stagger) == "number" and 0 < a346.stagger then
        if not v297 then
            local handler = v31.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 925
                          upvalues:
                            handler (copy, index: 1)
                        ]]
                        handler:Interrupt()
                    end
                )
            end
        end

        Hud.Toast("STAGGERED", Color3.fromRGB(255, 170, 90), a346.stagger + 0.2)
    end

    if a346.damageType == "Trap" then
        if not v297 then
            local handler = v31.handler

            if handler and type(handler.Interrupt) == "function" then
                pcall(
                    function()
                        --[[
                          line: 925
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

local v357 = {}
local v358 = {}

task.spawn(
    function()
        --[[
          line: 1112
          upvalues:
            v357 (copy, index: 1)
            v358 (copy, index: 2)
        ]]
        while true do
            task.wait(10)

            for v359 in v357 do
                if not v359.Parent then
                    v357[v359] = nil
                end
            end

            for v360 in v358 do
                if not v360.Parent then
                    v358[v360] = nil
                end
            end
        end
    end
)

local function onCombatFX(a362, a363)
    --[[
      name: onCombatFX
      line: 1128
      upvalues:
        v31 (copy, index: 1)
        Effects (copy, index: 2)
        Combat (copy, index: 3)
        Presentation (copy, index: 4)
        Util (copy, index: 5)
        Quality (copy, index: 6)
        SkinShot (copy, index: 7)
        Poses (copy, index: 8)
        v357 (copy, index: 9)
        Hud (copy, index: 10)
        RankFx (copy, index: 11)
        v297 (ref,  index: 12)
        emitView (copy, index: 13)
        Guard (copy, index: 14)
        SkinFx (copy, index: 15)
        v358 (copy, index: 16)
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
        if type(a362) ~= "string" or type(a363) ~= "table" then
            return
        end

        do
            local char = v31.char

            if a362 == "Swing" then
                do
                    local v365

                    do
                        local attacker = a363.attacker

                        if typeof(attacker) == "Instance" then
                            if attacker:IsA("Player") then
                                v365 = attacker.Character
                            else
                                v365 = if attacker:IsA("Model") then attacker else nil
                            end
                        else
                            v365 = nil
                        end
                    end

                    if not v365 or v365 == char then
                        return
                    end

                    do
                        local v367
                        local v368

                        if typeof(v365) == "Instance" then
                            if v365:IsA("Player") then
                                v367 = v365.Character
                            else
                                v367 = if v365:IsA("Model") then v365 else nil
                            end
                        else
                            v367 = nil
                        end

                        local humanoidRootPart = v367 and v367:FindFirstChild("HumanoidRootPart")
                        local v370 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil

                        do
                            local v371

                            do
                                local v372, v373 = false, false

                                if v370 then
                                    do
                                        local position = v370.Position
                                        v371 = false

                                        if position ~= nil then
                                            local v375 = Effects.CamDistance(position)
                                            v371 = Effects.NEAR < v375
                                        end
                                    end

                                    v372 = true
                                else
                                    v373 = true
                                end

                                if v372 and v371 then
                                    v373 = true
                                end

                                if v373 then
                                    return
                                end
                            end
                        end

                        local v376 = Combat.Kind(a363.weaponId) or "Fists"
                        local weaponId = a363.weaponId

                        do
                            local v378 = Presentation.For(weaponId, v376)

                            if a363.heavy ~= true then
                                if a363.lunge ~= true then
                                    v368 = v378.swingSound
                                else
                                    v368 = v378.lungeSound or v378.swingSound
                                end
                            else
                                v368 = v378.heavySound or v378.swingSound
                            end

                            Util.Sound(v368 or "Swing_Sword", v370)

                            if v378.trail and 0 < v378.trail and Quality.layers then
                                do
                                    do
                                        local trail = Effects.Trail
                                        local tool = v365 and v365:FindFirstChildOfClass("Tool") or nil
                                        trail(tool, v378.trail)
                                    end
                                end
                            end

                            if not v378.noSlash then
                                Effects.Slash(v365, (tonumber(a363.step) or 1), a363.heavy == true, v378.slashColor)

                                if a363.heavy == true then
                                    Effects.GroundScuff(v370.Position + (v370.CFrame.LookVector * 4) - Vector3.new(0, 2.799999952316284, 0))
                                    return
                                end
                            end
                        end
                    end
                end
            elseif a362 == "Projectile" then
                do
                    local v381

                    do
                        local shooter = a363.shooter

                        if typeof(shooter) == "Instance" then
                            if shooter:IsA("Player") then
                                v381 = shooter.Character
                            else
                                v381 = if shooter:IsA("Model") then shooter else nil
                            end
                        else
                            v381 = nil
                        end
                    end

                    do
                        do
                            local v383
                            local v384

                            do
                                local v385, v386, v387 = false, false, false

                                if v381 and v381 == char and a363.deflected ~= true then
                                    return
                                end

                                if typeof(a363.origin) ~= "Vector3"
                                    or typeof(a363.velocity) ~= "Vector3"
                                    or type(a363.key) ~= "string"
                                then
                                    return
                                end

                                local number = tonumber(a363.gravity) or 0

                                do
                                    if const number2 = tonumber(a363.pellets) then
                                        if not (1 < number2) then
                                            v385 = true
                                        else
                                            local velocity = a363.velocity
                                            Effects.Pellets(a363.key, a363.kind, a363.origin, velocity.Unit, velocity.Magnitude, number, number2, (tonumber(a363.spread)
                                                or 6), (tonumber(a363.seed) or 0), v381)
                                        end
                                    else
                                        v385 = true
                                    end
                                end

                                if v385 then
                                    Effects.Projectile(a363.key, a363.kind, a363.origin, a363.velocity, number, v381)
                                end

                                local v391 = Combat.Kind(a363.weaponId)
                                local weaponId = a363.weaponId

                                do
                                    local v393 = Presentation.For(weaponId, v391 or "Bow")
                                    local origin = a363.origin
                                    local v395 = false

                                    if origin ~= nil then
                                        local v396 = Effects.CamDistance(origin)
                                        v395 = Effects.NEAR < v396
                                    end

                                    do
                                        local v397 = not v395

                                        if a363.deflected ~= true then
                                            v384 = SkinShot.OfModel(v381, a363.weaponId)
                                        else
                                            v384 = nil
                                        end

                                        do
                                            local cframe = CFrame.lookAt(a363.origin, a363.origin + a363.velocity)

                                            if v397 then
                                                if v393.flash then
                                                    v386 = true
                                                elseif v393.puff then
                                                    v386 = true
                                                end
                                            end

                                            if v386 then
                                                local muzzle = Effects.Muzzle
                                                local v400 = v391 ~= "Pistol"
                                                muzzle(cframe, v400, v393.puff ~= false, ((v384 ~= nil)
                                                    and (v393.flash == true)))
                                            end

                                            if v397 and v384 then
                                                SkinShot.Muzzle(v384, cframe, ((v393.flash
                                                    and (v391 ~= "Blunderbuss" and "gun" or "big"))
                                                    or "bow"))
                                                SkinShot.Tracer(v384, a363.origin, a363.velocity, number, v381)
                                            end
                                        end

                                        if v381 and v393.kick then
                                            Poses.Kick(v381, v393.kick * 5)
                                        end

                                        do
                                            local timestamp3 = os.clock()
                                            local v402 = v381 or workspace

                                            if 0.08 < timestamp3 - (v357[v402] or 0) then
                                                v357[v402] = timestamp3
                                                v383 = SkinShot.FireSound(v384, (v393.fireSound
                                                    or v393.throwSound
                                                    or "Bow_Release"))

                                                if v397 then
                                                    v387 = true
                                                elseif v393.flash then
                                                    v387 = true
                                                end
                                            end
                                        end
                                    end
                                end

                                if v387 then
                                    Util.Sound(v383, a363.origin)
                                    return
                                end
                            end
                        end
                    end
                end
            else
                if a362 == "ProjectileHit" then
                    Effects.ResolveProjectile(a363)
                    return
                end

                if a362 == "Explosion" then
                    if typeof(a363.position) == "Vector3" then
                        Effects.Explosion(a363.position, (tonumber(a363.radius) or 10), tonumber(a363.zoneRadius), (tonumber(a363.zoneTime)))
                        return
                    end
                elseif a362 == "Smoke" then
                    if typeof(a363.position) == "Vector3" then
                        do
                            local number = tonumber(a363.duration) or 7
                            Effects.SmokeCloud(a363.position, (tonumber(a363.radius) or 13), number)

                            if a363.hiss == true then
                                do
                                    local smokeHiss = Instance.new("Part")
                                    smokeHiss.Name = "SmokeHiss"
                                    smokeHiss.Anchored = true
                                    smokeHiss.CanCollide = false
                                    smokeHiss.CanQuery = false
                                    smokeHiss.CanTouch = false
                                    smokeHiss.Transparency = 1
                                    smokeHiss.Size = Vector3.new(1, 1, 1)
                                    smokeHiss.CFrame = CFrame.new(a363.position)
                                    smokeHiss.Parent = workspace
                                    local v405 = Util.Loop("Smoke_Hiss_Loop", smokeHiss)

                                    task.delay(
                                        number,
                                        function()
                                            --[[
                                              line: 1221
                                              upvalues:
                                                v405 (copy, index: 1)
                                                smokeHiss (copy, index: 2)
                                            ]]
                                            pcall(v405, 1)
                                            task.delay(
                                                1.2,
                                                function()
                                                    --[[
                                                      line: 1223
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
                elseif a362 == "Horn" then
                    do
                        local v406
                        local position

                        do
                            local attacker = a363.attacker

                            if typeof(attacker) == "Instance" then
                                if attacker:IsA("Player") then
                                    v406 = attacker.Character
                                else
                                    v406 = if attacker:IsA("Model") then attacker else nil
                                end
                            else
                                v406 = nil
                            end
                        end

                        if typeof(a363.position) ~= "Vector3" then
                            position = nil
                        else
                            position = a363.position
                        end

                        if not position then
                            return
                        end

                        Util.Sound("War_Horn", position)
                        Effects.HornBlast(position)

                        if v406 ~= nil and (v406 == char or Util.IsTeammate(v406)) then
                            if type(a363.enemies) == "table" then
                                for _, enemy in a363.enemies do
                                    do
                                        local v411

                                        if typeof(enemy) == "Instance" then
                                            if enemy:IsA("Player") then
                                                v411 = enemy.Character
                                            else
                                                v411 = if enemy:IsA("Model") then enemy else nil
                                            end
                                        else
                                            v411 = nil
                                        end

                                        if v411 then
                                            Effects.Reveal(v411, (tonumber(a363.reveal) or 3))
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

                        if v406 ~= nil and char ~= nil and Util.IsEnemy(v406) then
                            Hud.DamageFrom(position, true, Color3.fromRGB(240, 180, 70), (tonumber(a363.reveal) or 3))
                            Hud.Toast("ENEMY HORN", Color3.fromRGB(240, 180, 70), 1.6)

                            return
                        end
                    end
                elseif a362 == "Chakram" then
                    do
                        local v412

                        do
                            local shooter = a363.shooter

                            if typeof(shooter) == "Instance" then
                                if shooter:IsA("Player") then
                                    v412 = shooter.Character
                                else
                                    v412 = if shooter:IsA("Model") then shooter else nil
                                end
                            else
                                v412 = nil
                            end
                        end

                        if v412 == char
                            or typeof(a363.origin) ~= "Vector3"
                            or typeof(a363.dir) ~= "Vector3"
                            or type(a363.key) ~= "string"
                        then
                            return
                        end

                        do
                            Effects.Chakram(a363.key, a363.origin, a363.dir, (tonumber(a363.speed) or 110), (tonumber(a363.range)
                                or 45), (tonumber(a363.catch) or 4.5), v412)
                            local origin = a363.origin
                            local v415 = origin ~= nil and Effects.NEAR < Effects.CamDistance(origin)
                            if not v415 then
                                Util.Sound("Knife_Throw", a363.origin)
                                return
                            end
                        end
                    end
                elseif a362 == "ChakramTurn" then
                    if type(a363.key) == "string" and typeof(a363.position) == "Vector3" then
                        Effects.ChakramTurn(a363.key, a363.position)
                        return
                    end
                elseif a362 == "ChakramEnd" then
                    if type(a363.key) == "string" then
                        do
                            local position

                            do
                                local chakramEnd = Effects.ChakramEnd
                                local key = a363.key
                                local caught = a363.caught == true

                                if typeof(a363.position) ~= "Vector3" then
                                    position = nil
                                else
                                    position = a363.position
                                end

                                chakramEnd(key, caught, position)

                                return
                            end
                        end
                    end
                elseif a362 == "FirePatch" then
                    if typeof(a363.position) == "Vector3" then
                        Effects.FirePatch(a363.position, (tonumber(a363.radius) or 3.5), (tonumber(a363.duration)
                            or 1.5))
                        return
                    end
                elseif a362 == "Wall" then
                    if typeof(a363.position) == "Vector3" then
                        Effects.Wall(a363.position, tostring(a363.op), (tonumber(a363.width) or 6), (tonumber(a363.height)
                            or 5))
                        return
                    end
                elseif a362 == "HealPool" then
                    if typeof(a363.position) == "Vector3" then
                        Effects.HealPool(a363.position, (tonumber(a363.radius) or 10), (tonumber(a363.duration) or 3))
                        return
                    end
                else
                    if a362 == "Caltrops" then
                        Effects.Caltrops(a363)
                        return
                    end

                    if a362 ~= "CaltropsEnd" then
                        if a362 == "Swarm" then
                            RankFx.Swarm(a363)
                            return
                        end

                        if a362 == "SwarmTarget" then
                            RankFx.SwarmTarget(a363)
                            return
                        end

                        if a362 == "SwarmSync" then
                            RankFx.SwarmSync(a363)
                            return
                        end

                        if a362 == "SwarmEnd" then
                            RankFx.SwarmEnd(a363)
                            return
                        end

                        if a362 == "HatchetDrop" then
                            RankFx.HatchetDrop(a363)
                            return
                        end

                        if a362 == "HatchetEnd" then
                            RankFx.HatchetEnd(a363)
                            return
                        end

                        if a362 == "ParryStart" then
                            RankFx.ParryStart(a363)
                            return
                        end

                        if a362 == "Parry" then
                            local v420

                            do
                                local v421
                                RankFx.Parried(a363)

                                do
                                    local target = a363.target

                                    if typeof(target) == "Instance" then
                                        if target:IsA("Player") then
                                            v420 = target.Character
                                        else
                                            v420 = if target:IsA("Model") then target else nil
                                        end
                                    else
                                        v420 = nil
                                    end
                                end

                                do
                                    local attacker = a363.attacker

                                    if typeof(attacker) == "Instance" then
                                        if attacker:IsA("Player") then
                                            v421 = attacker.Character
                                        else
                                            v421 = if attacker:IsA("Model") then attacker else nil
                                        end
                                    else
                                        v421 = nil
                                    end
                                end

                                if v420 ~= nil and v420 == char and not v297 then
                                    do
                                        Hud.Flash(Color3.fromRGB(150, 196, 236), 0.5, 0.25)

                                        do
                                            local toast = Hud.Toast
                                            local v425 = a363.ranged and "DEFLECTED" or "PARRIED"
                                            toast(v425, Color3.fromRGB(170, 214, 245), 0.9)
                                            Util.Shake(0.25, 0.12)
                                        end

                                        emitView("Parried", {ranged = a363.ranged == true})

                                        do
                                            local handler = v31.handler

                                            if not handler or type(handler.ParryUsed) ~= "function" then
                                                return
                                            end

                                            pcall(
                                                function()
                                                    --[[
                                                      line: 1322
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

                                if v421 ~= nil and v421 == char and not v297 then
                                    if not a363.staggered then
                                        Hud.Toast("PARRIED", Color3.fromRGB(255, 170, 90), 0.9)
                                        return
                                    end

                                    if not v297 then
                                        do
                                            local handler = v31.handler

                                            if handler and type(handler.Interrupt) == "function" then
                                                pcall(
                                                    function()
                                                        --[[
                                                          line: 925
                                                          upvalues:
                                                            handler (copy, index: 1)
                                                        ]]
                                                        handler:Interrupt()
                                                    end
                                                )
                                            end
                                        end
                                    end

                                    Hud.Toast("PARRIED · STAGGERED", Color3.fromRGB(255, 170, 90), (tonumber(a363.stagger)
                                        or 0.5) + 0.3)
                                    Util.Shake(0.4, 0.18)

                                    return
                                end
                            end
                        elseif a362 == "TrapSnap" then
                            if typeof(a363.position) == "Vector3" then
                                Effects.TrapSnap(a363.position)
                                return
                            end
                        elseif a362 == "Hit" then
                            do
                                local v428
                                local position
                                local v430

                                do
                                    local target = a363.target

                                    if typeof(target) == "Instance" then
                                        if target:IsA("Player") then
                                            v428 = target.Character
                                        else
                                            v428 = if target:IsA("Model") then target else nil
                                        end
                                    else
                                        v428 = nil
                                    end
                                end

                                if typeof(a363.position) ~= "Vector3" then
                                    position = nil
                                else
                                    position = a363.position
                                end

                                do
                                    local attacker = a363.attacker

                                    if typeof(attacker) == "Instance" then
                                        if attacker:IsA("Player") then
                                            v430 = attacker.Character
                                        else
                                            v430 = if attacker:IsA("Model") then attacker else nil
                                        end
                                    else
                                        v430 = nil
                                    end
                                end

                                if (v430 == nil or v430 ~= char) and (v428 == nil or v428 ~= char) then
                                    do
                                        local v433 = position ~= nil
                                            and Effects.NEAR < Effects.CamDistance(position)
                                        if v433 then
                                            return
                                        end
                                    end
                                end

                                if a363.damageType ~= "Burn" and v428 ~= char then
                                    do
                                        do
                                            local hitFlash = Effects.HitFlash
                                            local v435 = if a363.blocked then Color3.fromRGB(110, 190, 255) else nil
                                            hitFlash(v428, v435)
                                        end
                                    end
                                end

                                if position and a363.damageType ~= "Burn" then
                                    local unit

                                    if typeof(a363.source) ~= "Vector3"
                                        or not (0.1 < (position - a363.source).Magnitude)
                                    then
                                        unit = nil
                                    else
                                        unit = (position - a363.source).Unit
                                    end

                                    do
                                        local v437 = a363.blocked and "blocked"
                                            or a363.headshot and "headshot"
                                            or a363.crit and "headshot"
                                            or "health"
                                        Effects.CharacterImpact(position, unit, ((a363.headshot == true)
                                            or (a363.killed == true)), v437)
                                    end
                                end

                                if a363.blocked and v428 and v428 ~= char then
                                    Guard.Impact(v428, false)

                                    if a363.guardBroken and position then
                                        Util.Sound("Shield_Break", position)
                                    end
                                end

                                if position and a363.armor then
                                    Effects.ArmorHit(position, a363.armorBroken == true)
                                end

                                if position and a363.headshot and not a363.killed and not a363.blocked then
                                    if const v438 = SkinShot.OfModel(v430, a363.weaponId) then
                                        SkinShot.HitSpark(v438, position)
                                    end
                                end

                                if position and v430 ~= char and v428 ~= char and a363.damageType == "Melee" then
                                    do
                                        local v439 = Combat.Kind(a363.weaponId) or "Sword"
                                        local weaponId = a363.weaponId
                                        local v441 = Presentation.For(weaponId, v439)
                                        Util.Sound((v441.hitSound or "Hit_Melee"), position)
                                    end

                                    return
                                end
                            end
                        elseif a362 == "Death" then
                            if typeof(a363.position) == "Vector3" then
                                do
                                    local v442
                                    local weaponId

                                    do
                                        local killer = a363.killer

                                        if typeof(killer) == "Instance" then
                                            if killer:IsA("Player") then
                                                v442 = killer.Character
                                            else
                                                v442 = if killer:IsA("Model") then killer else nil
                                            end
                                        else
                                            v442 = nil
                                        end
                                    end

                                    do
                                        local death = Effects.Death
                                        local position = a363.position
                                        local v447 = v442 == char and char ~= nil

                                        if type(a363.weaponId) ~= "string" then
                                            weaponId = nil
                                        else
                                            weaponId = a363.weaponId
                                        end

                                        death(position, v447, weaponId, a363.headshot == true)

                                        if type(a363.skinFx) == "string" then
                                            do
                                                local v448

                                                do
                                                    local v449 = if v297 then a363.skinFxOwn == true else char ~= nil
                                                        and v442 == char

                                                    do
                                                        local play = SkinFx.Play
                                                        local skinFx = a363.skinFx
                                                        local v452 = {position = a363.position}
                                                        local target = a363.target

                                                        if typeof(target) == "Instance" then
                                                            if target:IsA("Player") then
                                                                v448 = target.Character
                                                            else
                                                                v448 = if target:IsA("Model") then target else nil
                                                            end
                                                        else
                                                            v448 = nil
                                                        end

                                                        v452.victim = v448
                                                        v452.killer = v442
                                                        v452.own = v449
                                                        play(skinFx, v452)

                                                        return
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            if a362 == "Heal" then
                                do
                                    local v454
                                    local v455

                                    do
                                        local target = a363.target

                                        if typeof(target) == "Instance" then
                                            if target:IsA("Player") then
                                                v454 = target.Character
                                            else
                                                v454 = if target:IsA("Model") then target else nil
                                            end
                                        else
                                            v454 = nil
                                        end
                                    end

                                    if typeof(v454) == "Instance" then
                                        if v454:IsA("Player") then
                                            v455 = v454.Character
                                        else
                                            v455 = if v454:IsA("Model") then v454 else nil
                                        end
                                    else
                                        v455 = nil
                                    end

                                    do
                                        local humanoidRootPart = v455 and v455:FindFirstChild("HumanoidRootPart")
                                        local v458 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                        local v459

                                        do
                                            local v460, v461 = false, false

                                            if v454 ~= char then
                                                if v458 then
                                                    do
                                                        local position = v458.Position
                                                        v459 = false

                                                        if position ~= nil then
                                                            local v463 = Effects.CamDistance(position)
                                                            v459 = Effects.NEAR < v463
                                                        end
                                                    end

                                                    v460 = true
                                                else
                                                    v461 = true
                                                end
                                            end

                                            if v460 and v459 then
                                                v461 = true
                                            end

                                            if v461 then
                                                return
                                            end
                                        end
                                    end

                                    Effects.Heal(v454, (tonumber(a363.duration) or 3))

                                    return
                                end
                            end

                            if a362 == "Status" then
                                do
                                    local v464
                                    local v465

                                    do
                                        local target = a363.target

                                        if typeof(target) == "Instance" then
                                            if target:IsA("Player") then
                                                v464 = target.Character
                                            else
                                                v464 = if target:IsA("Model") then target else nil
                                            end
                                        else
                                            v464 = nil
                                        end
                                    end

                                    if typeof(v464) == "Instance" then
                                        if v464:IsA("Player") then
                                            v465 = v464.Character
                                        else
                                            v465 = if v464:IsA("Model") then v464 else nil
                                        end
                                    else
                                        v465 = nil
                                    end

                                    do
                                        local humanoidRootPart = v465 and v465:FindFirstChild("HumanoidRootPart")
                                        local v468 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil

                                        if v464 ~= char then
                                            if not v468 then
                                                break
                                            end

                                            do
                                                local position = v468.Position
                                                local v470 = position ~= nil
                                                    and Effects.NEAR < Effects.CamDistance(position)
                                                if v470 then
                                                    break
                                                end
                                            end
                                        end
                                    end

                                    if a363.status == "Caltrops" then
                                        if v464 and v464:IsA("Model") then
                                            Effects.CaltropStep(v464)
                                        end

                                        if v464 == char then
                                            Hud.Toast("CALTROPS", Color3.fromRGB(214, 180, 140), 0.9)
                                        end

                                        return
                                    end

                                    Effects.Status(v464, a363.status, (tonumber(a363.duration) or 1))

                                    if v464 == char and a363.status == "Burn" then
                                        Hud.Toast("BURNING", Color3.fromRGB(255, 140, 60), 1)
                                        return
                                    end

                                    if v464 == char and a363.status == "Snare" then
                                        Hud.Toast("SNARED", Color3.fromRGB(226, 196, 140), 1.2)
                                        return
                                    end
                                end
                            elseif a362 == "Charge" then
                                do
                                    local v471

                                    do
                                        local attacker = a363.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v471 = attacker.Character
                                            else
                                                v471 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v471 = nil
                                        end
                                    end

                                    if v471 and v471 ~= char and a363.tired then
                                        do
                                            local v473 = Combat.Kind(a363.weaponId)
                                            local weaponId = a363.weaponId
                                            local v475 = Presentation.For(weaponId, v473)

                                            task.delay(
                                                (v475.tiredHit or 0),
                                                function()
                                                    --[[
                                                      line: 1424
                                                      upvalues:
                                                        Util (copy, index: 1)
                                                        v475 (copy, index: 2)
                                                        v471 (copy, index: 3)
                                                    ]]
                                                    local v476
                                                    local sound = Util.Sound
                                                    local tiredSound = v475.tiredSound or "Spear_Tired"

                                                    if typeof(v471) == "Instance" then
                                                        if v471:IsA("Player") then
                                                            v476 = v471.Character
                                                        else
                                                            v476 = if v471:IsA("Model") then v471 else nil
                                                        end
                                                    else
                                                        v476 = nil
                                                    end

                                                    local humanoidRootPart = v476
                                                        and v476:FindFirstChild("HumanoidRootPart")
                                                    local v480 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound(tiredSound, v480)
                                                end
                                            )
                                        end

                                        return
                                    end

                                    if v471 and v471 ~= char and a363.on then
                                        local v481

                                        if typeof(v471) == "Instance" then
                                            if v471:IsA("Player") then
                                                v481 = v471.Character
                                            else
                                                v481 = if v471:IsA("Model") then v471 else nil
                                            end
                                        else
                                            v481 = nil
                                        end

                                        local humanoidRootPart = v481 and v481:FindFirstChild("HumanoidRootPart")
                                        local v483 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                        local v484 = Combat.Kind(a363.weaponId)
                                        local weaponId = a363.weaponId

                                        do
                                            local v486 = Presentation.For(weaponId, v484)

                                            if a363.kind == "Draw" then
                                                Util.Sound((v486.drawSound or "Bow_Draw"), v483)
                                                return
                                            end

                                            if a363.kind == "Heavy" or a363.kind == "Lunge" then
                                                Util.Sound((v486.chargeSound or "Charge_Up"), v483)
                                                return
                                            end

                                            if a363.kind == "Throw" then
                                                Util.Sound((v486.windupSound or "Throw_Windup"), v483)
                                                return
                                            end
                                        end
                                    end
                                end
                            elseif a362 == "Reload" then
                                do
                                    local v487

                                    do
                                        local attacker = a363.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v487 = attacker.Character
                                            else
                                                v487 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v487 = nil
                                        end
                                    end

                                    if v487 and v487 ~= char then
                                        do
                                            local v489 = Combat.Kind(a363.weaponId) or "Crossbow"
                                            local weaponId = a363.weaponId
                                            local v491 = Presentation.For(weaponId, v489)

                                            task.delay(
                                                0.5,
                                                function()
                                                    --[[
                                                      line: 1443
                                                      upvalues:
                                                        Util (copy, index: 1)
                                                        v491 (copy, index: 2)
                                                        v487 (copy, index: 3)
                                                    ]]
                                                    local v492
                                                    local sound = Util.Sound
                                                    local reloadSound = v491.reloadSound or "Crossbow_Reload"

                                                    if typeof(v487) == "Instance" then
                                                        if v487:IsA("Player") then
                                                            v492 = v487.Character
                                                        else
                                                            v492 = if v487:IsA("Model") then v487 else nil
                                                        end
                                                    else
                                                        v492 = nil
                                                    end

                                                    local humanoidRootPart = v492
                                                        and v492:FindFirstChild("HumanoidRootPart")
                                                    local v496 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound(reloadSound, v496)
                                                end
                                            )
                                        end

                                        return
                                    end
                                end
                            elseif a362 == "Block" then
                                do
                                    local v497

                                    do
                                        local attacker = a363.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v497 = attacker.Character
                                            else
                                                v497 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v497 = nil
                                        end
                                    end

                                    if v497 and v497 ~= char and a363.on then
                                        do
                                            local timestamp4 = os.clock()
                                            local v500 = v358[v497] or -math.huge

                                            if 0.5 <= timestamp4 - v500 then
                                                local v501
                                                v358[v497] = timestamp4

                                                do
                                                    local sound = Util.Sound

                                                    if typeof(v497) == "Instance" then
                                                        if v497:IsA("Player") then
                                                            v501 = v497.Character
                                                        else
                                                            v501 = if v497:IsA("Model") then v497 else nil
                                                        end
                                                    else
                                                        v501 = nil
                                                    end

                                                    local humanoidRootPart = v501
                                                        and v501:FindFirstChild("HumanoidRootPart")
                                                    local v504 = if humanoidRootPart
                                                        and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    sound("Block_Up", v504)

                                                    return
                                                end
                                            end
                                        end
                                    end
                                end
                            elseif a362 == "Use" then
                                do
                                    local v505

                                    do
                                        local attacker = a363.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v505 = attacker.Character
                                            else
                                                v505 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v505 = nil
                                        end
                                    end

                                    if v505 and v505 ~= char then
                                        do
                                            local v507
                                            local v508 = Combat.Kind(a363.weaponId) or "Herbs"
                                            local weaponId = a363.weaponId
                                            local v510 = Presentation.For(weaponId, v508)

                                            if v508 == "Trap" and not Util.IsTeammate(v505) then
                                                return
                                            end

                                            do
                                                local sound = Util.Sound
                                                local useSound = v510.useSound or "Bandage_Wrap"

                                                if typeof(a363.position) ~= "Vector3" then
                                                    local v513

                                                    if typeof(v505) == "Instance" then
                                                        if v505:IsA("Player") then
                                                            v513 = v505.Character
                                                        else
                                                            v513 = if v505:IsA("Model") then v505 else nil
                                                        end
                                                    else
                                                        v513 = nil
                                                    end

                                                    do
                                                        local humanoidRootPart = v513
                                                            and v513:FindFirstChild("HumanoidRootPart")
                                                        v507 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                                    end
                                                else
                                                    v507 = a363.position
                                                end

                                                sound(useSound, v507)

                                                return
                                            end
                                        end
                                    end
                                end
                            elseif a362 == "Equip" then
                                do
                                    local v515

                                    do
                                        local attacker = a363.attacker

                                        if typeof(attacker) == "Instance" then
                                            if attacker:IsA("Player") then
                                                v515 = attacker.Character
                                            else
                                                v515 = if attacker:IsA("Model") then attacker else nil
                                            end
                                        else
                                            v515 = nil
                                        end
                                    end

                                    if v515 and v515 ~= char then
                                        local v517
                                        local v518 = Combat.Kind(a363.weaponId) or "Sword"
                                        local weaponId = a363.weaponId
                                        local v520 = Presentation.For(weaponId, v518)

                                        do
                                            local sound = Util.Sound
                                            local equip = v520.equip or "Equip_Item"

                                            if typeof(v515) == "Instance" then
                                                if v515:IsA("Player") then
                                                    v517 = v515.Character
                                                else
                                                    v517 = if v515:IsA("Model") then v515 else nil
                                                end
                                            else
                                                v517 = nil
                                            end

                                            local humanoidRootPart = v517 and v517:FindFirstChild("HumanoidRootPart")
                                            local v524 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart else nil
                                            sound(equip, v524, {Volume = 0.7})

                                            return
                                        end
                                    end
                                end
                            elseif a362 == "Denied" then
                                if a363.reason == "NotEquipped" then
                                    v40.denied += 1

                                    do
                                        local v525 = v35

                                        if v525 and v525.Parent == v31.char then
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
                                                v35 = v525
                                                count += 1
                                                v39[v525] = count
                                                timestamp = os.clock()
                                                v40.requests += 1
                                                enforceWant()

                                                local v528 = v35

                                                if v528 and v30 then
                                                    timestamp2 = os.clock()
                                                    send("Equip", {tool = v528, seq = count})
                                                end
                                            end
                                        end
                                    end

                                    return
                                end

                                do
                                    local handler = v31.handler

                                    if handler and type(handler.OnDenied) == "function" then
                                        handler:OnDenied(a363.reason)
                                        return
                                    end
                                end

                                if a363.reason == "NoCharges" then
                                    Hud.Toast("NONE LEFT THIS ROUND", Color3.fromRGB(255, 120, 90))
                                end
                            end
                        end
                    else
                        do
                            if const number = tonumber(a363.id) then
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
      line: 1493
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
        v297 (ref,  index: 39)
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
              line: 1495
              upvalues:
                SkinFx (copy, index: 1)
            ]]
            SkinFx.Preload(nil)
        end
    )
    local v531 = false
    local fx2 = nil
    local v533 = Net.UnreliableEvent("CombatFXU")

    v533.OnClientEvent:Connect(
        function(a534, a535)
            --[[
              line: 1503
              upvalues:
                v531 (ref, index: 1)
                fx2 (ref, index: 2)
            ]]
            if v531 and fx2 then
                fx2(a534, a535)
            end
        end
    )

    v30 = Net.Event("WeaponAction")
    local v536 = Net.Event("HitConfirm")
    local v537 = Net.Event("DamageTaken")
    local v538 = Net.Event("CombatFX")
    v31.shotId = math.floor((workspace:GetServerTimeNow() % 1e+05) * 10)
    Hud.Init()
    Guard.Init()
    Poses.Init()
    World.Init()
    Slosh.Init()
    Quality.Start()
    Touch.Start(dispatch)

    v536.OnClientEvent:Connect(
        function(a539)
            --[[
              line: 1523
              upvalues:
                onHitConfirm (copy, index: 1)
            ]]
            local success, result = pcall(onHitConfirm, a539)
            if not success then
                warn("[Combat] HitConfirm error:", result)
            end
        end
    )

    v537.OnClientEvent:Connect(
        function(a542)
            --[[
              line: 1529
              upvalues:
                onDamageTaken (copy, index: 1)
            ]]
            local success, result = pcall(onDamageTaken, a542)
            if not success then
                warn("[Combat] DamageTaken error:", result)
            end
        end
    )

    local function fx(a546, a547)
        --[[
          name: fx
          line: 1535
          upvalues:
            onCombatFX (copy, index: 1)
            Metrics (copy, index: 2)
        ]]
        local v548
        local timestamp = os.clock()
        local success, result = pcall(onCombatFX, a546, a547)
        local addFx = Metrics.AddFx
        local elapsedTime = os.clock() - timestamp

        if type(a546) ~= "string" then
            v548 = nil
        else
            v548 = a546
        end

        addFx(elapsedTime, v548)

        if not success then
            warn("[Combat] CombatFX error:", a546, result)
        end
    end

    v538.OnClientEvent:Connect(fx)
    fx2 = fx
    v531 = true
    local v554 = Net.Event("AnimRelay")
    Util.SetAnimRelay(v554)

    v554.OnClientEvent:Connect(
        function(a555, a556, a557, a558, a559, a560)
            --[[
              line: 1551
              upvalues:
                v31 (copy, index: 1)
                Util (copy, index: 2)
            ]]
            if typeof(a555) ~= "Instance" or not a555:IsA("Model") or a555 == v31.char or type(a557) ~= "string" then
                return
            end

            local humanoid = a555:FindFirstChildOfClass("Humanoid")
            local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")

            if not animator or not a555:IsDescendantOf(workspace) then
                return
            end

            local v563

            if type(a558) ~= "number" then
                v563 = 1
            else
                v563 = a558
            end

            if a556 == "Play" then
                Util.PlayAnim(animator, a557, v563, tonumber(a559), (tonumber(a560)))
                return
            end

            if a556 == "Hold" then
                Util.PlayHold(animator, a557, v563)
                return
            end

            if a556 == "Stop" then
                Util.StopAnim(animator, a557, (tonumber(a559)))
            end
        end
    )

    local v564 = {}

    task.spawn(
        function()
            --[[
              line: 1572
              upvalues:
                players (copy, index: 1)
                localPlayer (copy, index: 2)
                Combat (copy, index: 3)
                Presentation (copy, index: 4)
                v564 (copy, index: 5)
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
                                local v577 = Combat.Kind(weaponId)
                                hold = Presentation.For(weaponId, v577).hold
                            end
                        else
                            hold = nil
                        end

                        local v578 = false
                        local v579 = v564[character]

                        if v579 and v579 ~= hold then
                            Util.StopAnim(instance, v579, 0.15)
                            v564[character] = nil
                        end

                        if hold then
                            local track = Util.GetTrack(instance, hold)

                            if track and not track.IsPlaying then
                                Util.PlayAnim(instance, hold, 1, 0.2)
                            end

                            v578 = true
                        end

                        if v578 then
                            v564[character] = hold
                        end
                    end
                end

                for v581 in v564 do
                    if not v581.Parent then
                        v564[v581] = nil
                    end
                end
            end
        end
    )

    Keybinds.OnInput("Began", onInputBegan)
    Keybinds.OnInput("Ended", onInputEnded)
    userInputService.WindowFocusReleased:Connect(releaseHeld)
    local v582 = 0

    runService.Heartbeat:Connect(
        function()
            --[[
              line: 1618
              upvalues:
                count (ref,  index: 1)
                localPlayer (copy, index: 2)
                v582 (ref,  index: 3)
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

                if not (count <= equipAck) and v582 ~= count then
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
                            local v586 = v35

                            if v586 and v30 then
                                timestamp2 = os.clock()
                                send("Equip", {tool = v586, seq = count})
                            end
                        end
                    else
                        v582 = count

                        if not isBusy then
                            isBusy = true

                            task.defer(
                                function()
                                    --[[
                                      line: 579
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

    local v589 = false

    runService.RenderStepped:Connect(
        function(deltaTime: number)
            --[[
              line: 1636
              upvalues:
                copyDecoy (copy, index: 1)
                v297 (ref,  index: 2)
                v31 (copy, index: 3)
                Util (copy, index: 4)
                v589 (ref,  index: 5)
                Hud (copy, index: 6)
                localPlayer (copy, index: 7)
                Touch (copy, index: 8)
            ]]
            local v591
            copyDecoy()

            if v297 then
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
                          line: 1645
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

            local v595 = not Util.CanAct()

            if v595 ~= v589 then
                v589 = v595
                Hud.SetFrozen(v595)

                if v595 and not v297 then
                    local handler2 = v31.handler

                    if handler2 and type(handler2.Interrupt) == "function" then
                        pcall(
                            function()
                                --[[
                                  line: 925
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
                v591 = combatMode == true
            else
                v591 = localPlayer:GetAttribute("State") == "Match"
            end

            local v598 = not Util.IsMouseUnlocked() and localPlayer:GetAttribute("MenuOpen") ~= true
            local setVisible = Hud.SetVisible
            local v600 = v598
                and v31.hum ~= nil
                and 0 < v31.hum.Health
                and v31.char ~= nil
                and v31.char.Parent ~= nil
                and v591
            setVisible(v600)
            Touch.SetVisible(v598 and v591)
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
                  line: 748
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
                        local v608 = false

                        if tool ~= nil then
                            v608 = tool ~= nil and tool:IsA("Tool") and type(tool:GetAttribute("WeaponId")) == "string"
                            v608 = v608 and tool:GetAttribute("DrawToken") == combatDrawToken2
                        end

                        if v608 then
                            local v609 = false
                            local equipAck = localPlayer:GetAttribute("EquipAck")

                            if type(equipAck) ~= "number" then
                                equipAck = 0
                            end

                            if equipAck < count then
                                v609 = os.clock() - timestamp < 4
                            end

                            if not v609 then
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

                                    if const v613 = v35 then
                                        if v30 then
                                            timestamp2 = os.clock()
                                            send("Equip", {tool = v613, seq = count})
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

                        if not v608 then
                            if type(combatDrawSlot) ~= "number" and type(combatDrawSlot) ~= "string" then
                                combatDrawSlot = 1
                            end

                            if const v614 = drawTool(combatDrawSlot, combatDrawToken2) then
                                v28.Equip(v614)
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
                  line: 1675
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
              line: 1681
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

                for _, v622 in v26 do
                    InputStats2.Watch(v622, 1024)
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

function v28.PlayFX(a624, a625)
    --[[
      name: PlayFX
      line: 1709
      upvalues:
        onCombatFX (copy, index: 1)
    ]]
    local success, result = pcall(onCombatFX, a624, a625)
    if not success then
        warn("[Combat] replay FX error:", a624, result)
    end
end

function v28.SetReplayHud(replayHud)
    --[[
      name: SetReplayHud
      line: 1719
      upvalues:
        v297 (ref,  index: 1)
        Touch (copy, index: 2)
        dropHandler (copy, index: 3)
        v31 (copy, index: 4)
        refreshEquipped (copy, index: 5)
    ]]
    if v297 == replayHud then
        return
    end

    v297 = replayHud

    if replayHud then
        Touch.SetVisible(false)
        return
    end

    pcall(dropHandler)
    v31.tool = nil
    pcall(refreshEquipped)
end

function v28.ReplayHitConfirm(a629)
    --[[
      name: ReplayHitConfirm
      line: 1733
      upvalues:
        onHitConfirm (copy, index: 1)
    ]]
    local success, result = pcall(onHitConfirm, a629)
    if not success then
        warn("[Combat] replay HitConfirm error:", result)
    end
end

function v28.ReplayDamageTaken(a632)
    --[[
      name: ReplayDamageTaken
      line: 1740
      upvalues:
        onDamageTaken (copy, index: 1)
    ]]
    local success, result = pcall(onDamageTaken, a632)
    if not success then
        warn("[Combat] replay DamageTaken error:", result)
    end
end

function v28.State()
    --[[
      name: State
      line: 1748
      upvalues:
        v35 (ref,  index: 13)
        v31 (copy, index: 14)
        count (ref,  index: 15)
        localPlayer (copy, index: 16)
        timestamp (ref,  index: 17)
        v40 (copy, index: 18)
        v255 (copy, index: 19)
    ]]
    local equipAck
    local equipAck2
    local v637 = v35
    local v638 = v31
    local v639 = {kind = v638.kind, speed = if v638.hum then v638.hum.WalkSpeed else nil}
    v639.shotId = v638.shotId
    v639.tool = v638.tool and v638.tool.Name or nil
    v639.wantSlot = not v637 and 0 or v637:GetAttribute("SlotIndex")
    v639.equipSeq = count
    local equipAck3 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck3) ~= "number" then
        equipAck = 0
    else
        equipAck = equipAck3
    end

    v639.equipAck = equipAck
    local equipAck4 = localPlayer:GetAttribute("EquipAck")

    if type(equipAck4) ~= "number" then
        equipAck2 = 0
    else
        equipAck2 = equipAck4
    end

    local equipPending = equipAck2 < count and os.clock() - timestamp < 4
    v639.equipPending = equipPending
    v639.equipStats = table.clone(v40)
    v639.inputs = v255.n
    v639.lastInput = v255.last

    return v639
end

return v28