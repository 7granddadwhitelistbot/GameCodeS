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

    if tool:GetAttribute("Reloading") == true then
        local success, result, v72
        local v73
        local v74, v75 = false, false

        if type(reloadEndsAt) == "number" and serverTimeNow < reloadEndsAt then
            local id = slot.id
            success, result = pcall(Combat.Tuning, id)

            if success then
                if type(result) ~= "table" then
                    v74 = true
                else
                    v73 = result
                    v75 = true
                end
            else
                v74 = true
            end
        end

        if v74 then
            v73 = {}
            v75 = true
        end

        if v75 then
            v72 = v73.reloadTime
            v72 = v72 or reloadEndsAt - serverTimeNow
            v63.SetArc(v72, color3, (math.max(0, v72 - (reloadEndsAt - serverTimeNow))))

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
    local v84 = mod("Hud")

    if const src = v20.src then
        for _, slot in v20.slots do
            local v88 = if slot.id == held then src.character else src.backpack

            if slot.tool.Parent ~= v88 then
                slot.tool.Parent = v88
            end
        end
    end

    if v84 then
        local v89 = held or Combat.FISTS_ID
        local crosshair = presetOf(v89).crosshair or "Dot"
        v20.style = crosshair
        v84.SetStyle(crosshair)
        v84.SetArc(nil)
        v84.SetBlocking(v20.blocking)
    end

    refreshPips()
    refreshArc()
end

local function applyInv(a92)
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

    local items = a92.items
    local serverTimeNow = workspace:GetServerTimeNow()
    local v96 = {}

    if type(items) == "string" then
        for index = 0, (#items // ReplayCodec.INV_BYTES) - 1 do
            local success, result, slotIndex, v101, v102, v103, v104, v105, v106, v107 = pcall(string.unpack, ReplayCodec.INV_FORMAT, items, (index * ReplayCodec.INV_BYTES) + 1)
            if not success then
                break
            end

            local weaponId = v20.items[result]

            if weaponId and not (slotIndex < 1) and not (6 < slotIndex) then
                local v109
                v96[slotIndex] = true
                local slot = v20.slots[slotIndex]

                if not slot or slot.id ~= weaponId then
                    if slot then
                        slot.tool:Destroy()
                    end

                    local tool = Instance.new("Tool")
                    local v112 = Weapons.Get(weaponId)
                    tool.Name = if v112 then v112.name else weaponId
                    tool.RequiresHandle = false
                    tool.CanBeDropped = false
                    tool:SetAttribute("WeaponId", weaponId)
                    tool:SetAttribute("SlotIndex", slotIndex)
                    tool:SetAttribute("Kind", Combat.Kind(weaponId))
                    tool.Parent = if weaponId == v20.heldId then src.character else src.backpack
                    v109 = {tool = tool, id = weaponId}
                    v20.slots[slotIndex] = v109
                else
                    v109 = slot
                end

                local tool = v109.tool

                local function set(a115, a116)
                    --[[
                      name: set
                      line: 243
                      upvalues:
                        tool (copy, index: 1)
                    ]]
                    local v117 = if 0 < a116 then a116 - 1 else nil

                    if tool:GetAttribute(a115) ~= v117 then
                        tool:SetAttribute(a115, v117)
                    end
                end

                local ammo = if 0 < v101 then v101 - 1 else nil

                if tool:GetAttribute("Ammo") ~= ammo then
                    tool:SetAttribute("Ammo", ammo)
                end

                local maxAmmo = if 0 < v102 then v102 - 1 else nil

                if tool:GetAttribute("MaxAmmo") ~= maxAmmo then
                    tool:SetAttribute("MaxAmmo", maxAmmo)
                end

                local charges = if 0 < v103 then v103 - 1 else nil

                if tool:GetAttribute("Charges") ~= charges then
                    tool:SetAttribute("Charges", charges)
                end

                local maxCharges = if 0 < v104 then v104 - 1 else nil

                if tool:GetAttribute("MaxCharges") ~= maxCharges then
                    tool:SetAttribute("MaxCharges", maxCharges)
                end

                tool:SetAttribute("Reloading", 0 < v105)
                local reloadEndsAt = not (0 < v105) and 0 or serverTimeNow + v105 / 100
                tool:SetAttribute("ReloadEndsAt", reloadEndsAt)
                local cooldown = not (0 < v106) and 0 or serverTimeNow + v106 / 100
                tool:SetAttribute("Cooldown", cooldown)
                local nextCharge = not (0 < v107) and 0 or serverTimeNow + v107 / 100
                tool:SetAttribute("NextCharge", nextCharge)
            end
        end
    end

    for slotKey, slot in v20.slots do
        if not v96[slotKey] then
            slot.tool:Destroy()
            v20.slots[slotKey] = nil
        end
    end

    for text, v128 in a92 do
        if type(text) == "string" then
            if string.sub(text, 1, 4) == "Ammo" and type(v128) == "number" then
                src.model:SetAttribute(text, v128)
            end
        end
    end

    if type(a92.maxArmor) == "number" then
        src.model:SetAttribute("MaxArmor", a92.maxArmor)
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
    local v133 = players.LocalPlayer:GetAttribute("MatchId")
    local arenas = workspace:FindFirstChild("Arenas")

    if type(v133) ~= "string" or v133 == "" or not arenas then
        child = nil
    else
        child = arenas:FindFirstChild(v133)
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
    local v137 = mod("Controller")

    if v137 and type(v137.SetReplayHud) == "function" then
        pcall(v137.SetReplayHud, true)
    end

    if const v138 = mod("Hud") then
        v138.SetVisible(true)
        v138.SetStyle("Dot")
        v138.SetPips(0, 0)
        v138.SetArc(nil)
        v138.SetAmmoCount(nil)
        v138.SetFrozen(false)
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

    if const v140 = mod("Hud") then
        pcall(v140.StopChannel)
        pcall(v140.SetCharge, 0)
        pcall(v140.SetArc, nil)
        pcall(v140.SetAmmoCount, nil)
        pcall(v140.SetVisible, false)
    end

    local ui = HudBridge.ui

    if v20.ui and ui then
        pcall(ui.Leave)
    end

    v20.ui = false
    local v142 = mod("Controller")

    if v142 and type(v142.SetReplayHud) == "function" then
        pcall(v142.SetReplayHud, false)
    end

    if v20.src then
        v20.src.model:Destroy()
    end

    v20.src = nil
    v20.hum = nil
    v20.slots = {}
end

function v9.Update(a143, held, hp: number, armor, a147: number)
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

    local v148 = mod("Hud")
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

    if not v148 then
        return
    end

    local alive = bit32.btest(a147, ReplayCodec.F_ALIVE)

    if alive ~= v20.alive then
        v20.alive = alive
        v148.SetVisible(alive)

        if not alive then
            v148.StopChannel()
            v148.SetCharge(0)
            v20.charge = nil
        end
    end

    local blocking = bit32.btest(a147, ReplayCodec.F_BLOCKING)

    if blocking ~= v20.blocking then
        v20.blocking = blocking
        v148.SetBlocking(blocking)
    end

    v20.aiming = bit32.btest(a147, ReplayCodec.F_AIMING)

    if const charge = v20.charge then
        v148.SetCharge(math.clamp((a143 - charge.start) / math.max(0.05, charge.time), 0, 1), Combat.LungeStrain(charge.lunge, a143 - charge.start))
    end

    if v20.style == "Gun" or v20.style == "Spread" then
        local v153
        local v154
        local v155 = v20.heldId
        local success, result = pcall(Combat.Tuning, v155)

        if not success or type(result) ~= "table" then
            v153 = {}
        else
            v153 = result
        end

        v155 = Combat.Kind(v20.heldId)

        if v155 ~= "Blunderbuss" then
            v154 = v155 == "Crossbow" and 0.4
                or (if v20.aiming then v153.spreadAim or 0 else v153.spreadHip or 0)
        elseif v20.aiming then
            v154 = v153.spreadAim or v153.spread or 6
        else
            v154 = v153.spread or 6
        end

        v148.SetSpread(v154)
    end
end

function v9.ChargeAt(a158)
    --[[
      name: ChargeAt
      line: 429
      upvalues:
        v20 (copy, index: 1)
    ]]
    return if const charge = v20.charge then (math.clamp((a158 - charge.start) / math.max(0.05, charge.time), 0, 1)) else 1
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

function v9.OnFighterEvent(a165, a166, start)
    --[[
      name: OnFighterEvent
      line: 451
      upvalues:
        v20 (copy, index: 1)
        mod (copy, index: 2)
        applyInv (copy, index: 3)
        Combat (copy, index: 4)
        color3 (copy, index: 5)
        presetOf (copy, index: 6)
    ]]
    if not v20.active then
        return
    end

    local v168 = mod("Hud")

    if a165 == "Inv" then
        applyInv(a166)
        return
    end

    if not v168 then
        return
    end

    if a165 ~= "Charge" then
        local v169, success, result, v172, v173, kick, success2, result2, kick2, success3, result3
        local v180
        local cooldown
        local v182
        local v183
        local v184
        local v185
        local clampedValue
        local v187, v188, v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v199, v200, v201, v202 = false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false

        if a165 == "Projectile" then
            v172 = Combat.Kind(a166.weaponId)
            clampedValue = if const charge = v20.charge then math.clamp((start - charge.start) / math.max(0.05, charge.time), 0, 1) else 1
            v187 = true
        elseif a165 == "Swing" then
            if a166.heavy == true then
                v193 = true
            elseif a166.lunge ~= true then
                v198 = true
            else
                v193 = true
            end
        elseif a165 == "Reload" then
            v169 = tonumber(a166.duration)

            if v169 then
                v201 = true
            else
                local weaponId = a166.weaponId
                success, result = pcall(Combat.Tuning, weaponId)

                if success then
                    if type(result) ~= "table" then
                        v199 = true
                    else
                        v180 = result
                        v200 = true
                    end
                else
                    v199 = true
                end
            end
        elseif a165 ~= "Use" then
            v202 = true
        elseif a166.position ~= nil then
            v202 = true
        else
            local v205 = presetOf(a166.weaponId)
            local number = tonumber(a166.duration)

            if number and 0 < number then
                v168.StartChannel((v205.label or "USING"), number, v205.color)
                return
            end
        end

        if v187 then
            if v172 ~= "Bow" then
                if Combat.UsesAmmo(v172) then
                    v173 = presetOf(a166.weaponId)
                    kick = v168.Kick
                    local weaponId = a166.weaponId
                    success2, result2 = pcall(Combat.Tuning, weaponId)

                    if success2 then
                        if type(result2) ~= "table" then
                            v190 = true
                        else
                            v184 = result2
                            v191 = true
                        end
                    else
                        v190 = true
                    end
                else
                    v168.Kick(4)
                    local weaponId = a166.weaponId
                    success3, result3 = pcall(Combat.Tuning, weaponId)

                    if success3 then
                        if type(result3) ~= "table" then
                            v188 = true
                        else
                            v185 = result3
                            v189 = true
                        end
                    else
                        v188 = true
                    end
                end
            else
                v168.Kick(clampedValue * 6)
                v192 = true
            end
        end

        if v188 then
            v185 = {}
            v189 = true
        end

        if v189 then
            local cooldown2 = v185.cooldown

            if type(cooldown2) == "number" and 0.3 <= cooldown2 then
                v168.SetArc(cooldown2, color3)
            end

            v192 = true
        end

        if v190 then
            v184 = {}
            v191 = true
        end

        if v191 then
            kick2 = v184.kick

            if not kick2 then
                kick2 = v173.kick
                kick2 = kick2 or 2
            end

            kick(kick2 * 3)
            v192 = true
        end

        if v192 then
            v20.charge = nil
            v168.SetCharge(0)

            return
        end

        if v193 then
            local weaponId = a166.weaponId
            local result4
            v183, result4 = pcall(Combat.Tuning, weaponId)

            if v183 then
                if type(result4) ~= "table" then
                    v194 = true
                else
                    v182 = result4
                    v195 = true
                end
            else
                v194 = true
            end
        end

        if v194 then
            v182 = {}
            v195 = true
        end

        if v195 then
            local v212

            if a166.heavy ~= true then
                v212 = v182.lunge
            else
                v212 = v182.heavy
            end

            v183 = v168.SetArc

            if type(v212) ~= "table" then
                v196 = true
            else
                cooldown = v212.cooldown

                if cooldown then
                    v197 = true
                else
                    v196 = true
                end
            end
        end

        if v196 then
            cooldown = 1
            v197 = true
        end

        if v197 then
            v183(cooldown, color3)
            v198 = true
        end

        if v198 then
            v20.charge = nil
            v168.SetCharge(0)

            return
        end

        if v199 then
            v180 = {}
            v200 = true
        end

        if v200 then
            v169 = v180.reloadTime
            v169 = v169 or 1
            v201 = true
        end

        if v201 then
            v168.SetArc(v169, color3)
            return
        end

        if v202 and a165 == "Heal" then
            v168.StopChannel()
            v168.Flash(Color3.fromRGB(110, 220, 110), 0.35, 0.4)
        end
    else
        local success, result, setArc, success4, result5, text, charge
        local cooldown
        local v221
        local v222
        local v223
        local v224
        local v225, v226, v227, v228, v229, v230, v231, v232, v233, v234 = false, false, false, false, false, false, false, false, false, false

        if a166.on ~= true then
            v20.charge = nil
            v168.SetCharge(0)

            if a166.tired then
                local weaponId = a166.weaponId
                success, result = pcall(Combat.Tuning, weaponId)

                if success then
                    if type(result) ~= "table" then
                        v231 = true
                    else
                        v221 = result
                        v232 = true
                    end
                else
                    v231 = true
                end
            end
        else
            if type(a166.weaponId) ~= "string" then
                v224 = v20.heldId
            else
                v224 = a166.weaponId
            end

            v225 = true
        end

        if v225 then
            success4, result5 = pcall(Combat.Tuning, v224)

            if success4 then
                if type(result5) ~= "table" then
                    v226 = true
                else
                    v223 = result5
                    v227 = true
                end
            else
                v226 = true
            end
        end

        if v226 then
            v223 = {}
            v227 = true
        end

        if v227 then
            text = tostring(a166.kind)

            if text == "Heavy" then
                if v223.heavy then
                    v222 = v223.heavy.charge

                    if v222 then
                        v230 = true
                    else
                        v228 = true
                    end
                else
                    v228 = true
                end
            elseif text ~= "Lunge" then
                if text ~= "Throw" then
                    v222 = v223.drawTime or 1
                else
                    v222 = v223.drawTime or 0.5
                end

                v230 = true
            elseif v223.lunge then
                v222 = v223.lunge.charge

                if v222 then
                    v230 = true
                else
                    v229 = true
                end
            else
                v229 = true
            end
        end

        if v228 then
            v222 = 0.6
            v230 = true
        end

        if v229 then
            v222 = 0.6
            v230 = true
        end

        if v230 then
            local lunge
            charge = {kind = text, start = start, time = v222}

            if text ~= "Lunge" then
                lunge = nil
            else
                lunge = v223.lunge
            end

            charge.lunge = lunge
            v20.charge = charge

            return
        end

        if v231 then
            v221 = {}
            v232 = true
        end

        if v232 then
            local lunge = v221.lunge
            setArc = v168.SetArc

            if type(lunge) ~= "table" then
                v233 = true
            else
                cooldown = lunge.cooldown

                if cooldown then
                    v234 = true
                else
                    v233 = true
                end
            end
        end

        if v233 then
            cooldown = 1
            v234 = true
        end

        if v234 then
            setArc(cooldown, color3)
        end
    end
end

function v9.HitConfirm(a238, a239)
    --[[
      name: HitConfirm
      line: 523
      upvalues:
        mod (copy, index: 1)
        v20 (copy, index: 2)
    ]]
    local v240 = mod("Controller")

    if not v20.active or not v240 or type(v240.ReplayHitConfirm) ~= "function" then
        return
    end

    local replayHitConfirm = v240.ReplayHitConfirm
    local v242 = {victimId = a239 or "", victim = a238.victim, amount = tonumber(a238.amount) or 0, headshot = a238.headshot == true, crit = a238.crit == true, killed = a238.killed == true, blocked = a238.blocked == true, position = a238.position, weaponId = a238.weaponId, dot = a238.dot == true, armor = tonumber(a238.armor)
        or 0, armorBroken = a238.armorBroken == true}
    replayHitConfirm(v242)
end

function v9.DamageTaken(a243, a244)
    --[[
      name: DamageTaken
      line: 545
      upvalues:
        mod (copy, index: 1)
        v20 (copy, index: 2)
    ]]
    local v245 = mod("Controller")

    if not v20.active or not v245 or type(v245.ReplayDamageTaken) ~= "function" then
        return
    end

    local v246
    local weaponId
    local damageType
    local stagger
    local attacker = a243.attacker
    local v251 = a243.fromPosition

    if typeof(v251) ~= "Vector3" and typeof(attacker) == "Instance" then
        local humanoidRootPart = attacker:FindFirstChild("HumanoidRootPart")
        v251 = if humanoidRootPart and humanoidRootPart:IsA("BasePart") then humanoidRootPart.Position else nil
    end

    local replayDamageTaken = v245.ReplayDamageTaken
    local v254 = {knockback = false, amount = tonumber(a243.amount) or 0}

    if typeof(v251) ~= "Vector3" then
        v246 = false
    else
        v246 = v251
    end

    v254.fromPosition = v246
    v254.attackerId = a244 or ""
    v254.attacker = attacker
    v254.headshot = a243.headshot == true
    v254.killed = a243.killed == true
    v254.blocked = a243.blocked == true

    if type(a243.weaponId) ~= "string" then
        weaponId = false
    else
        weaponId = a243.weaponId
    end

    v254.weaponId = weaponId

    if type(a243.damageType) ~= "string" then
        damageType = false
    else
        damageType = a243.damageType
    end

    v254.damageType = damageType

    if type(a243.stagger) ~= "number" then
        stagger = false
    else
        stagger = a243.stagger
    end

    v254.stagger = stagger
    v254.armor = tonumber(a243.armor) or 0
    v254.armorBroken = a243.armorBroken == true
    v254.interrupted = a243.interrupted == true
    replayDamageTaken(v254)

    if a243.interrupted == true then
        if const v255 = mod("Hud") then
            v255.StopChannel()
        end
    end
end

return v9