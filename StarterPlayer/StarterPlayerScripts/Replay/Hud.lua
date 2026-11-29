local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local shared = replicatedStorage:WaitForChild("Shared")
local ReplayCodec = require(shared:WaitForChild("ReplayCodec"))
local Combat = require(shared:WaitForChild("Combat"))
local Weapons = require(shared:WaitForChild("Weapons"))
local HudBridge = require(script.Parent.HudBridge)
local v9 = {}
local parent = script.Parent.Parent
local color3 = Color3.fromRGB(228, 232, 240)
local color32 = Color3.fromRGB(150, 200, 255)
local v13 = {}

local function mod(childName: string)
    --[[
      name: mod
      line: 35
      upvalues:
        v13 (copy, index: 1)
        parent (copy, index: 2)
    ]]
    local v16 = v13[childName]
    if v16 == nil then
        local instance = parent:FindFirstChild("Combat")
        instance = instance and instance:FindFirstChild(childName)
        v16 = false

        if instance and instance:IsA("ModuleScript") then
            local success, result = pcall(require, instance)

            if success and type(result) == "table" then
                v16 = result
            end
        end

        v13[childName] = v16
    end

    return v16 or nil
end

local v20 = {active = false, src = nil, hum = nil, heldId = nil, style = "Dot", charge = nil, aiming = false, blocking = false, hp = -1, armor = -1, ui = false, alive = true, items = {}, slots = {}}

local function now()
    --[[
      name: now
      line: 88
      upvalues:
        workspace (copy, index: 1)
    ]]
    return workspace:GetServerTimeNow()
end

local function presetOf(a23)
    --[[
      name: presetOf
      line: 92
      upvalues:
        mod (copy, index: 1)
        Combat (copy, index: 2)
    ]]
    local v24 = mod("Presentation")
    if not v24 then
        return {}
    end

    local success, result = pcall(v24.For, a23, Combat.Kind(a23))

    if success and type(result) == "table" then
        return result
    end

    return {}
end

local function tuningOf(a28)
    --[[
      name: tuningOf
      line: 101
      upvalues:
        Combat (copy, index: 1)
    ]]
    local success, result = pcall(Combat.Tuning, a28)

    if success and type(result) == "table" then
        return result
    end

    return {}
end

local function heldSlot()
    --[[
      name: heldSlot
      line: 108
      upvalues:
        v20 (copy, index: 1)
    ]]
    for _, slot in v20.slots do
        if slot.id == v20.heldId then
            return slot
        end
    end

    return nil
end

local function refreshPips()
    --[[
      name: refreshPips
      line: 117
      upvalues:
        mod (copy, index: 1)
        v20 (copy, index: 2)
        Combat (copy, index: 3)
        presetOf (copy, index: 4)
        Weapons (copy, index: 5)
    ]]
    local v35 = mod("Hud")

    if not v35 or not v20.src then
        return
    end

    local slot
    local ammo
    local maxAmmo
    local charges
    local maxCharges
    local v41
    local heldId = v20.heldId

    for _, slot2 in v20.slots do
        if slot2.id == v20.heldId then
            slot = slot2
            break
        end
    end

    local v45 = Combat.Kind(heldId) or "Fists"
    local tool = slot and slot.tool

    local function num(a48)
        --[[
          name: num
          line: 126
          upvalues:
            tool (copy, index: 1)
        ]]
        local v49 = tool and tool:GetAttribute(a48)

        if type(v49) ~= "number" then
            return nil
        end

        return v49
    end

    local ammo2 = tool and tool:GetAttribute("Ammo")

    if type(ammo2) ~= "number" then
        ammo = nil
    else
        ammo = ammo2
    end

    local maxAmmo2 = tool and tool:GetAttribute("MaxAmmo")

    if type(maxAmmo2) ~= "number" then
        maxAmmo = nil
    else
        maxAmmo = maxAmmo2
    end

    local charges2 = tool and tool:GetAttribute("Charges")

    if type(charges2) ~= "number" then
        charges = nil
    else
        charges = charges2
    end

    local maxCharges2 = tool and tool:GetAttribute("MaxCharges")

    if type(maxCharges2) ~= "number" then
        maxCharges = nil
    else
        maxCharges = maxCharges2
    end

    if Combat.UsesAmmo(v45) and ammo and maxAmmo then
        v35.SetPips(ammo, maxAmmo)
    elseif not charges or not maxCharges or v45 == "Bow" then
        v35.SetPips(0, 0)
    else
        local setPips = v35.SetPips
        local v55 = if v45 ~= "Herbs" and v45 ~= "Trap" then nil else presetOf(heldId).color
        setPips(charges, maxCharges, v55)
    end

    local text = heldId and Weapons.AmmoOf and Weapons.AmmoOf(heldId)
    local model = v20.src.model

    if type(text) ~= "string" then
        v41 = nil
    else
        v41 = model:GetAttribute("Ammo_" .. text)
    end

    local v58 = mod("Util")

    if model:GetAttribute("AmmoFree") == true then
        v35.SetAmmoCount(nil)
        return
    end

    if type(text) == "string" and v58 and v58.AmmoShown and 0 < v58.AmmoLeft(model, text) then
        v35.SetAmmoCount(v58.AmmoShown(model, text))
        return
    end

    if type(v41) ~= "number" then
        v35.SetAmmoCount(nil)
        return
    end

    local setAmmoCount = v35.SetAmmoCount
    local v60 = v58 and v58.AMMO_NOUN and v58.AMMO_NOUN[text] or string.upper(text)
    setAmmoCount(v41, v60)
end

local function refreshArc()
    --[[
      name: refreshArc
      line: 158
      upvalues:
        mod (copy, index: 1)
        v20 (copy, index: 2)
        workspace (copy, index: 3)
        Combat (copy, index: 4)
        color3 (copy, index: 5)
        color32 (copy, index: 6)
    ]]
    local slot
    local v63 = mod("Hud")

    for _, slot2 in v20.slots do
        if slot2.id == v20.heldId then
            slot = slot2
            break
        end
    end

    if not v63 or not slot then
        return
    end

    local v66
    local tool = slot.tool
    local serverTimeNow = workspace:GetServerTimeNow()
    local reloadEndsAt = tool:GetAttribute("ReloadEndsAt")

    if tool:GetAttribute("Reloading") == true and type(reloadEndsAt) == "number" then
        if serverTimeNow < reloadEndsAt then
            local v70
            local v71 = false
            local id = slot.id
            local success, result = pcall(Combat.Tuning, id)

            if success then
                if type(result) ~= "table" then
                    v71 = true
                else
                    v70 = result
                end
            else
                v71 = true
            end

            if v71 then
                v70 = {}
            end

            local v75 = v70.reloadTime or reloadEndsAt - serverTimeNow
            v63.SetArc(v75, color3, (math.max(0, v75 - (reloadEndsAt - serverTimeNow))))

            return
        end
    end

    local nextCharge = tool:GetAttribute("NextCharge")
    local id = slot.id
    local success, result = pcall(Combat.Tuning, id)

    if not success or type(result) ~= "table" then
        v66 = {}
    else
        v66 = result
    end

    local regen = v66.regen

    if type(nextCharge) == "number" and serverTimeNow < nextCharge and type(regen) == "number" then
        v63.SetArc(regen, color32, (math.max(0, regen - (nextCharge - serverTimeNow))))
    end
end

local function setHeld(held)
    --[[
      name: setHeld
      line: 179
      upvalues:
        v20 (copy, index: 1)
        mod (copy, index: 2)
        presetOf (copy, index: 3)
        Combat (copy, index: 4)
        refreshPips (copy, index: 5)
        refreshArc (copy, index: 6)
    ]]
    v20.heldId = held
    v20.charge = nil
    local v83 = mod("Hud")

    if const src = v20.src then
        for _, slot in v20.slots do
            local v87 = if slot.id == held then src.character else src.backpack

            if slot.tool.Parent ~= v87 then
                slot.tool.Parent = v87
            end
        end
    end

    if v83 then
        local v88 = held or Combat.FISTS_ID
        local crosshair = presetOf(v88).crosshair or "Dot"
        v20.style = crosshair
        v83.SetStyle(crosshair)
        v83.SetArc(nil)
        v83.SetBlocking(v20.blocking)
    end

    refreshPips()
    refreshArc()
end

local function applyInv(a91)
    --[[
      name: applyInv
      line: 205
      upvalues:
        v20 (copy, index: 1)
        workspace (copy, index: 2)
        ReplayCodec (copy, index: 3)
        Weapons (copy, index: 4)
        Combat (copy, index: 5)
        refreshPips (copy, index: 6)
        refreshArc (copy, index: 7)
    ]]
    local src = v20.src
    if not src then
        return
    end

    local items = a91.items
    local serverTimeNow = workspace:GetServerTimeNow()
    local v95 = {}

    if type(items) == "string" then
        for index = 0, (#items // ReplayCodec.INV_BYTES) - 1 do
            local success, result, slotIndex, v100, v101, v102, v103, v104, v105, v106 = pcall(string.unpack, ReplayCodec.INV_FORMAT, items, (index * ReplayCodec.INV_BYTES) + 1)
            if not success then
                break
            end

            local weaponId = v20.items[result]

            if weaponId and not (slotIndex < 1) and not (6 < slotIndex) then
                local v108
                v95[slotIndex] = true
                local slot = v20.slots[slotIndex]

                if not slot or slot.id ~= weaponId then
                    if slot then
                        slot.tool:Destroy()
                    end

                    local tool = Instance.new("Tool")
                    local v111 = Weapons.Get(weaponId)
                    tool.Name = if v111 then v111.name else weaponId
                    tool.RequiresHandle = false
                    tool.CanBeDropped = false
                    tool:SetAttribute("WeaponId", weaponId)
                    tool:SetAttribute("SlotIndex", slotIndex)
                    tool:SetAttribute("Kind", Combat.Kind(weaponId))
                    tool.Parent = if weaponId == v20.heldId then src.character else src.backpack
                    v108 = {tool = tool, id = weaponId}
                    v20.slots[slotIndex] = v108
                else
                    v108 = slot
                end

                local tool = v108.tool

                local function set(a114, a115)
                    --[[
                      name: set
                      line: 243
                      upvalues:
                        tool (copy, index: 1)
                    ]]
                    local v116 = if 0 < a115 then a115 - 1 else nil

                    if tool:GetAttribute(a114) ~= v116 then
                        tool:SetAttribute(a114, v116)
                    end
                end

                local ammo = if 0 < v100 then v100 - 1 else nil

                if tool:GetAttribute("Ammo") ~= ammo then
                    tool:SetAttribute("Ammo", ammo)
                end

                local maxAmmo = if 0 < v101 then v101 - 1 else nil

                if tool:GetAttribute("MaxAmmo") ~= maxAmmo then
                    tool:SetAttribute("MaxAmmo", maxAmmo)
                end

                local charges = if 0 < v102 then v102 - 1 else nil

                if tool:GetAttribute("Charges") ~= charges then
                    tool:SetAttribute("Charges", charges)
                end

                local maxCharges = if 0 < v103 then v103 - 1 else nil

                if tool:GetAttribute("MaxCharges") ~= maxCharges then
                    tool:SetAttribute("MaxCharges", maxCharges)
                end

                tool:SetAttribute("Reloading", 0 < v104)
                local reloadEndsAt = not (0 < v104) and 0 or serverTimeNow + v104 / 100
                tool:SetAttribute("ReloadEndsAt", reloadEndsAt)
                local cooldown = not (0 < v105) and 0 or serverTimeNow + v105 / 100
                tool:SetAttribute("Cooldown", cooldown)
                local nextCharge = not (0 < v106) and 0 or serverTimeNow + v106 / 100
                tool:SetAttribute("NextCharge", nextCharge)
            end
        end
    end

    for slotKey, slot in v20.slots do
        if not v95[slotKey] then
            slot.tool:Destroy()
            v20.slots[slotKey] = nil
        end
    end

    for text, v127 in a91 do
        if type(text) == "string" then
            if string.sub(text, 1, 4) == "Ammo" and type(v127) == "number" then
                src.model:SetAttribute(text, v127)
            end
        end
    end

    if type(a91.maxArmor) == "number" then
        src.model:SetAttribute("MaxArmor", a91.maxArmor)
    end

    refreshPips()
    refreshArc()
end

function v9.Begin(items)
    --[[
      name: Begin
      line: 279
      upvalues:
        v9 (copy, index: 1)
        v20 (copy, index: 2)
        players (copy, index: 3)
        workspace (copy, index: 4)
        mod (copy, index: 5)
        HudBridge (copy, index: 6)
    ]]
    local child
    v9.End()
    v20.active = true
    v20.items = items
    v20.slots = {}
    v20.heldId = nil
    v20.charge = nil
    v20.aiming = false
    v20.blocking = false
    v20.hp = -1
    v20.armor = -1
    v20.alive = true
    local replayHudSource = Instance.new("Model")
    replayHudSource.Name = "ReplayHudSource"

    local hum = Instance.new("Humanoid")
    hum.MaxHealth = 100
    hum.Health = 100
    hum.Parent = replayHudSource
    replayHudSource:SetAttribute("Armor", 0)
    replayHudSource:SetAttribute("MaxArmor", 0)
    local v132 = players.LocalPlayer:GetAttribute("MatchId")
    local arenas = workspace:FindFirstChild("Arenas")

    if type(v132) ~= "string" or v132 == "" or not arenas then
        child = nil
    else
        child = arenas:FindFirstChild(v132)
    end

    if child and child:GetAttribute("Mode") == "gungame" then
        replayHudSource:SetAttribute("AmmoFree", true)
    end

    local backpack = Instance.new("Folder")
    backpack.Name = "Backpack"
    backpack.Parent = replayHudSource

    local character = Instance.new("Folder")
    character.Name = "Character"
    character.Parent = replayHudSource
    v20.src = {backpack = backpack, character = character, model = replayHudSource}
    v20.hum = hum
    local v136 = mod("Controller")

    if v136 and type(v136.SetReplayHud) == "function" then
        pcall(v136.SetReplayHud, true)
    end

    if const v137 = mod("Hud") then
        v137.SetVisible(true)
        v137.SetStyle("Dot")
        v137.SetPips(0, 0)
        v137.SetArc(nil)
        v137.SetAmmoCount(nil)
        v137.SetFrozen(false)
    end

    v20.ui = false

    if const ui = HudBridge.ui then
        v20.ui = pcall(ui.Enter, v20.src)
    end
end

function v9.Active()
    --[[
      name: Active
      line: 335
      upvalues:
        v20 (copy, index: 1)
    ]]
    return v20.active
end

function v9.UiShown()
    --[[
      name: UiShown
      line: 339
      upvalues:
        v20 (copy, index: 1)
    ]]
    return v20.ui
end

function v9.End()
    --[[
      name: End
      line: 343
      upvalues:
        v20 (copy, index: 1)
        mod (copy, index: 2)
        HudBridge (copy, index: 3)
    ]]
    if not v20.active then
        return
    end

    v20.active = false

    if const v139 = mod("Hud") then
        pcall(v139.StopChannel)
        pcall(v139.SetCharge, 0)
        pcall(v139.SetArc, nil)
        pcall(v139.SetAmmoCount, nil)
        pcall(v139.SetVisible, false)
    end

    local ui = HudBridge.ui

    if v20.ui and ui then
        pcall(ui.Leave)
    end

    v20.ui = false
    local v141 = mod("Controller")

    if v141 and type(v141.SetReplayHud) == "function" then
        pcall(v141.SetReplayHud, false)
    end

    if v20.src then
        v20.src.model:Destroy()
    end

    v20.src = nil
    v20.hum = nil
    v20.slots = {}
end

function v9.Update(a142, held, hp: number, armor, a146: number)
    --[[
      name: Update
      line: 376
      upvalues:
        v20 (copy, index: 1)
        mod (copy, index: 2)
        setHeld (copy, index: 3)
        ReplayCodec (copy, index: 4)
        Combat (copy, index: 5)
    ]]
    if not v20.active then
        return
    end

    local v147 = mod("Hud")
    local hum = v20.hum

    if hum and 0.5 <= math.abs(hp - v20.hp) then
        v20.hp = hp
        hum.Health = math.clamp(hp, 0, 100)
    end

    if v20.src and 0.5 <= math.abs(armor - v20.armor) then
        v20.armor = armor
        v20.src.model:SetAttribute("Armor", armor)
    end

    if held ~= v20.heldId then
        setHeld(held)
    end

    if not v147 then
        return
    end

    local alive = bit32.btest(a146, ReplayCodec.F_ALIVE)

    if alive ~= v20.alive then
        v20.alive = alive
        v147.SetVisible(alive)

        if not alive then
            v147.StopChannel()
            v147.SetCharge(0)
            v20.charge = nil
        end
    end

    local blocking = bit32.btest(a146, ReplayCodec.F_BLOCKING)

    if blocking ~= v20.blocking then
        v20.blocking = blocking
        v147.SetBlocking(blocking)
    end

    v20.aiming = bit32.btest(a146, ReplayCodec.F_AIMING)

    if const charge = v20.charge then
        v147.SetCharge((math.clamp((a142 - charge.start) / math.max(0.05, charge.time), 0, 1)))
    end

    if v20.style == "Gun" or v20.style == "Spread" then
        local v152
        local v153
        local v154 = v20.heldId
        local success, result = pcall(Combat.Tuning, v154)

        if not success or type(result) ~= "table" then
            v152 = {}
        else
            v152 = result
        end

        v154 = Combat.Kind(v20.heldId)

        if v154 ~= "Blunderbuss" then
            v153 = v154 == "Crossbow" and 0.4
                or (if v20.aiming then v152.spreadAim or 0 else v152.spreadHip or 0)
        elseif v20.aiming then
            v153 = v152.spreadAim or v152.spread or 6
        else
            v153 = v152.spread or 6
        end

        v147.SetSpread(v153)
    end
end

function v9.ChargeAt(a157)
    --[[
      name: ChargeAt
      line: 429
      upvalues:
        v20 (copy, index: 1)
    ]]
    return if const charge = v20.charge then (math.clamp((a157 - charge.start) / math.max(0.05, charge.time), 0, 1)) else 1
end

function v9.HeldCharges()
    --[[
      name: HeldCharges
      line: 438
      upvalues:
        v20 (copy, index: 1)
    ]]
    local slot

    for _, slot2 in v20.slots do
        if slot2.id == v20.heldId then
            slot = slot2
            break
        end
    end

    if not slot then
        return nil
    end

    local maxCharges = slot.tool:GetAttribute("MaxCharges")
    local charges = slot.tool:GetAttribute("Charges")

    if type(maxCharges) == "number" and 0 < maxCharges and type(charges) == "number" then
        return charges
    end

    return nil
end

function v9.OnFighterEvent(a164, a165, start)
    --[[
      name: OnFighterEvent
      line: 451
      upvalues:
        v20 (copy, index: 1)
        mod (copy, index: 2)
        applyInv (copy, index: 3)
        Combat (copy, index: 4)
        presetOf (copy, index: 5)
        color3 (copy, index: 6)
    ]]
    if not v20.active then
        return
    end

    local v167 = mod("Hud")

    if a164 == "Inv" then
        applyInv(a165)
        return
    end

    if not v167 then
        return
    end

    if a164 == "Charge" then
        local v168
        local v169
        local v170

        if a165.on ~= true then
            v20.charge = nil
            v167.SetCharge(0)

            return
        end

        if type(a165.weaponId) ~= "string" then
            v168 = v20.heldId
        else
            v168 = a165.weaponId
        end

        local success, result = pcall(Combat.Tuning, v168)

        if not success or type(result) ~= "table" then
            v169 = {}
        else
            v169 = result
        end

        local text = tostring(a165.kind)

        if text == "Heavy" then
            v170 = v169.heavy and v169.heavy.charge or 0.6
        elseif text == "Lunge" then
            v170 = v169.lunge and v169.lunge.charge or 0.6
        else
            v170 = if text == "Throw" then v169.drawTime or 0.5 else v169.drawTime or 1
        end

        v20.charge = {kind = text, start = start, time = v170}

        return
    end

    if a164 == "Projectile" then
        local v174 = Combat.Kind(a165.weaponId)
        local v176 = if const charge = v20.charge then math.clamp((start - charge.start) / math.max(0.05, charge.time), 0, 1) else 1

        if v174 ~= "Bow" then
            if Combat.UsesAmmo(v174) then
                local v177
                local v178 = presetOf(a165.weaponId)
                local kick = v167.Kick
                local weaponId = a165.weaponId
                local success, result = pcall(Combat.Tuning, weaponId)

                if not success or type(result) ~= "table" then
                    v177 = {}
                else
                    v177 = result
                end

                local kick2 = v177.kick or v178.kick or 2
                kick(kick2 * 3)
            else
                local v184
                v167.Kick(4)
                local weaponId = a165.weaponId
                local success, result = pcall(Combat.Tuning, weaponId)

                if not success or type(result) ~= "table" then
                    v184 = {}
                else
                    v184 = result
                end

                local cooldown = v184.cooldown

                if type(cooldown) == "number" and 0.3 <= cooldown then
                    v167.SetArc(cooldown, color3)
                end
            end
        else
            v167.Kick(v176 * 6)
        end

        v20.charge = nil
        v167.SetCharge(0)

        return
    end

    local v189

    if a164 == "Swing" then
        if a165.heavy == true or a165.lunge == true then
            local v190
            local weaponId = a165.weaponId
            local result
            v189, result = pcall(Combat.Tuning, weaponId)

            if not v189 or type(result) ~= "table" then
                v190 = {}
            else
                v190 = result
            end

            local v193 = if a165.heavy == true then v190.heavy else v190.lunge
            v189 = v167.SetArc
            local cooldown = type(v193) == "table" and v193.cooldown or 1
            v189(cooldown, color3)
        end

        v20.charge = nil
        v167.SetCharge(0)

        return
    end

    if a164 == "Reload" then
        local v195 = tonumber(a165.duration)
        if not v195 then
            local v196
            local weaponId = a165.weaponId
            local success, result = pcall(Combat.Tuning, weaponId)

            if not success or type(result) ~= "table" then
                v196 = {}
            else
                v196 = result
            end

            v195 = v196.reloadTime or 1
        end

        v167.SetArc(v195, color3)

        return
    end

    if a164 == "Use" and a165.position == nil then
        local v200 = presetOf(a165.weaponId)
        local number = tonumber(a165.duration)

        if not number or not (0 < number) then
            return
        end

        v167.StartChannel((v200.label or "USING"), number, v200.color)

        return
    end

    if a164 == "Heal" then
        v167.StopChannel()
        v167.Flash(Color3.fromRGB(110, 220, 110), 0.35, 0.4)
    end
end

function v9.HitConfirm(a202, a203)
    --[[
      name: HitConfirm
      line: 519
      upvalues:
        mod (copy, index: 1)
        v20 (copy, index: 2)
    ]]
    local v204 = mod("Controller")

    if not v20.active or not v204 or type(v204.ReplayHitConfirm) ~= "function" then
        return
    end

    local replayHitConfirm = v204.ReplayHitConfirm
    local v206 = {victimId = a203 or "", victim = a202.victim, amount = tonumber(a202.amount) or 0, headshot = a202.headshot == true, crit = a202.crit == true, killed = a202.killed == true, blocked = a202.blocked == true, position = a202.position, weaponId = a202.weaponId, dot = a202.dot == true, armor = tonumber(a202.armor)
        or 0, armorBroken = a202.armorBroken == true}
    replayHitConfirm(v206)
end

function v9.DamageTaken(a207, a208)
    --[[
      name: DamageTaken
      line: 541
      upvalues:
        mod (copy, index: 1)
        v20 (copy, index: 2)
    ]]
    local v209 = mod("Controller")

    if not v20.active or not v209 or type(v209.ReplayDamageTaken) ~= "function" then
        return
    end

    local v210
    local weaponId
    local damageType
    local stagger
    local attacker = a207.attacker
    local v215 = a207.fromPosition

    if typeof(v215) ~= "Vector3" and typeof(attacker) == "Instance" then
        local humanoidRootPart = attacker:FindFirstChild("HumanoidRootPart")
        v215 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart.Position else nil
    end

    local replayDamageTaken = v209.ReplayDamageTaken
    local v218 = {knockback = false, amount = tonumber(a207.amount) or 0}

    if typeof(v215) ~= "Vector3" then
        v210 = false
    else
        v210 = v215
    end

    v218.fromPosition = v210
    v218.attackerId = a208 or ""
    v218.attacker = attacker
    v218.headshot = a207.headshot == true
    v218.killed = a207.killed == true
    v218.blocked = a207.blocked == true

    if type(a207.weaponId) ~= "string" then
        weaponId = false
    else
        weaponId = a207.weaponId
    end

    v218.weaponId = weaponId

    if type(a207.damageType) ~= "string" then
        damageType = false
    else
        damageType = a207.damageType
    end

    v218.damageType = damageType

    if type(a207.stagger) ~= "number" then
        stagger = false
    else
        stagger = a207.stagger
    end

    v218.stagger = stagger
    v218.armor = tonumber(a207.armor) or 0
    v218.armorBroken = a207.armorBroken == true
    v218.interrupted = a207.interrupted == true
    replayDamageTaken(v218)

    if a207.interrupted == true then
        if const v219 = mod("Hud") then
            v219.StopChannel()
        end
    end
end

return v9