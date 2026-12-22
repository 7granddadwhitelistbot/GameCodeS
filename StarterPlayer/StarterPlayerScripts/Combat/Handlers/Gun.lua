local replicatedStorage = game:GetService("ReplicatedStorage")
local parent = script.Parent.Parent
local Util = require(parent.Util)
local Hud = require(parent.Hud)
local Effects = require(parent.Effects)
local Poses = require(parent.Poses)
local Combat = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Combat"))
local SkinShot = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("SkinShot"))
local Class = {}
Class.__index = Class

function Class.new(ctx)
    --[[
      name: new
      line: 25
      upvalues:
        Class (copy, index: 1)
    ]]
    local v11 = setmetatable({}, Class)
    v11.ctx = ctx
    v11.tuning = ctx.tuning
    v11.preset = ctx.preset
    v11.kind = ctx.kind
    v11.magazine = ctx.tuning.magazine or 1
    v11.ammo = v11.magazine
    v11.reloading = false
    v11.reloadToken = 0
    v11.lastShot = -math.huge
    v11.holding = false
    v11.aiming = false
    v11.aimStart = 0
    v11.spreadNow = 0
    v11.conns = {}
    v11.bufferedAt = nil
    return v11
end

function Class.SyncAmmo(self)
    --[[
      name: SyncAmmo
      line: 45
      upvalues:
        Hud (copy, index: 1)
    ]]
    local v13 = self.ctx.tool
    v13 = v13 and v13:GetAttribute("Ammo")

    if type(v13) == "number" then
        self.ammo = v13
    end

    Hud.SetPips(self.ammo, self.magazine)
end

function Class.SyncPool(self)
    --[[
      name: SyncPool
      line: 54
      upvalues:
        Util (copy, index: 1)
        Hud (copy, index: 2)
    ]]
    local ammo = self.tuning.ammo

    if ammo and Util.AmmoFree(self.ctx.char) then
        Hud.SetAmmoCount(nil)
        return
    end

    if ammo then
        Hud.SetAmmoCount(Util.AmmoShown(self.ctx.char, ammo))
    end
end

function Class.OutOfAmmo(self)
    --[[
      name: OutOfAmmo
      line: 64
      upvalues:
        Util (copy, index: 1)
        Hud (copy, index: 2)
    ]]
    local ammo = self.tuning.ammo

    if not ammo or 1 <= Util.AmmoLeft(self.ctx.char, ammo) then
        return false
    end

    local timestamp = os.clock()

    if 0.4 < timestamp - (self.lastDry or 0) then
        self.lastDry = timestamp
        Util.Sound("Dry_Fire", self.ctx.root)
        Hud.Toast((Util.AMMO_OUT[ammo] or "OUT OF AMMO"), Color3.fromRGB(255, 110, 90), 1)
    end

    return true
end

function Class.Equip(self)
    --[[
      name: Equip
      line: 78
      upvalues:
        Hud (copy, index: 1)
        Util (copy, index: 2)
    ]]
    local ctx = self.ctx
    Hud.SetStyle((self.preset.crosshair or "Gun"))
    self:SyncAmmo()
    local ammo = self.tuning.ammo

    if ammo and ctx.char then
        self:SyncPool()
        self.poolConns = Util.WatchAmmo(
            ctx.char,
            ammo,
            function()
                --[[
                  line: 85
                  upvalues:
                    self (copy, index: 1)
                ]]
                self:SyncPool()
            end
        )
    end

    self.spreadNow = self:TargetSpread()
    Util.PlayAnim(ctx.animator, self.preset.hold, 1, 0.2)

    if not Util.InFirstPerson() then
        Util.Sound((self.preset.equip or "Equip_Crossbow"), ctx.root)
    end

    local tool = ctx.tool

    table.insert(
        self.conns,
        tool:GetAttributeChangedSignal("Ammo"):Connect(
            function()
                --[[
                  line: 96
                  upvalues:
                    self (copy, index: 1)
                    Util (copy, index: 2)
                    ctx (copy, index: 3)
                ]]
                self:SyncAmmo()
                local ammo = self.ammo

                if self.magazine <= ammo and self.reloading then
                    self:FinishReload()

                    if self.preset.reloadDoneSound and not Util.InFirstPerson() then
                        Util.Sound(self.preset.reloadDoneSound, ctx.root)
                    end
                end
            end
        )
    )

    table.insert(
        self.conns,
        tool:GetAttributeChangedSignal("Reloading"):Connect(
            function()
                --[[
                  line: 106
                  upvalues:
                    tool (copy, index: 1)
                    self (copy, index: 2)
                ]]
                if tool:GetAttribute("Reloading") == true and not self.reloading then
                    self:LocalReload()
                end
            end
        )
    )

    if self.ammo <= 0 or tool:GetAttribute("Reloading") == true then
        self:LocalReload()
    end
end

function Class.Unequip(self)
    --[[
      name: Unequip
      line: 116
      upvalues:
        Hud (copy, index: 1)
        Util (copy, index: 2)
    ]]
    local ctx = self.ctx

    for _, conn in self.conns do
        conn:Disconnect()
    end

    table.clear(self.conns)
    self.holding = false
    self.reloading = false
    self.reloadToken += 1
    Hud.SetArc(nil)
    Hud.SetPips(0, 0)

    if self.aiming then
        self:SetAim(false)
    end

    ctx.setSpeed("Reload", nil)
    Util.StopAnim(ctx.animator, self.preset.hold, 0.15)
    Util.StopAnim(ctx.animator, self.preset.aim, 0.1)
    Util.StopAnim(ctx.animator, self.preset.fire, 0.1)
    Util.StopAnim(ctx.animator, self.preset.reload, 0.1)

    if self.poolConns then
        for _, poolConn in self.poolConns do
            poolConn:Disconnect()
        end

        self.poolConns = nil
    end

    Hud.SetAmmoCount(nil)
end

function Class.Aimed(self)
    --[[
      name: Aimed
      line: 144
    ]]
    return self.aiming and 0.12 <= os.clock() - self.aimStart
end

function Class.TargetSpread(self)
    --[[
      name: TargetSpread
      line: 148
    ]]
    local tuning = self.tuning

    if self.kind ~= "Blunderbuss" then
        if self.kind == "Crossbow" then
            return 0.4
        end

        if self:Aimed() then
            return tuning.spreadAim or 0
        end

        return tuning.spreadHip or 0
    end

    local v33

    if self:Aimed() then
        v33 = tuning.spreadAim

        if not v33 then
            v33 = tuning.spread

            if not v33 then
                return 6
            end
        end
    else
        v33 = tuning.spread or 6
    end

    return v33
end

function Class.FinishReload(self)
    --[[
      name: FinishReload
      line: 158
      upvalues:
        Hud (copy, index: 1)
    ]]
    self.reloading = false
    self.ctx.emit("ReloadEnd", nil)
    self.ctx.setSpeed("Reload", nil)
    Hud.SetArc(nil)
end

function Class.LocalReload(self)
    --[[
      name: LocalReload
      line: 165
      upvalues:
        Hud (copy, index: 1)
        Util (copy, index: 2)
    ]]
    local v36
    local ctx = self.ctx

    if self.reloading then
        return
    end

    self.reloading = true
    self.reloadToken += 1
    local reloadToken = self.reloadToken
    local reloadTime = self.tuning.reloadTime or 1.5
    local tool = ctx.tool
    local reloadEndsAt = tool:GetAttribute("ReloadEndsAt")
    local reloadTime2 = reloadTime

    if type(reloadEndsAt) ~= "number" then
        v36 = reloadTime2
    elseif not (0 < reloadEndsAt) then
        v36 = reloadTime2
    else
        v36 = math.clamp(reloadEndsAt - workspace:GetServerTimeNow(), 0.05, reloadTime)
    end

    Hud.SetArc(reloadTime, Color3.fromRGB(228, 232, 240), reloadTime - v36)
    ctx.emit("Reload", {time = v36, total = reloadTime})
    local reloadSpeedMult = self.tuning.reloadSpeedMult
    local v44 = Util.ProbeValues()
    local v45 = ctx.setSpeed("Reload", reloadSpeedMult)
    local v46 = v44 and v44.k * (reloadSpeedMult or 1)

    if v45 ~= v46 then
        Util.Hooked()
    end

    local v47 = 0.55 - (os.clock() - self.lastShot)

    local function crank()
        --[[
          name: crank
          line: 187
          upvalues:
            self (copy, index: 1)
            reloadToken (copy, index: 2)
            Util (copy, index: 3)
            ctx (copy, index: 4)
            v36 (ref,  index: 5)
            v47 (copy, index: 6)
        ]]
        if self.reloadToken == reloadToken and self.reloading then
            local v49 = Util.PlayAnim(ctx.animator, self.preset.reload, 1, 0.1)
            local v50 = math.max(0.2, v36 - math.max(0, v47))

            if v49 and 0 < v49.Length then
                v49:AdjustSpeed(v49.Length / v50)
            end

            if not Util.InFirstPerson() then
                Util.Sound((self.preset.reloadSound or "Crossbow_Reload"), ctx.root)

                if self.preset.reloadSound2 then
                    Util.Sound(self.preset.reloadSound2, ctx.root)
                end
            end
        end
    end

    if not (0 < v47) then
        crank()
    else
        task.delay(v47, crank)
    end

    task.delay(
        v36 + 0.4,
        function()
            --[[
              line: 209
              upvalues:
                self (copy, index: 1)
                reloadToken (copy, index: 2)
            ]]
            if self.reloadToken == reloadToken and self.reloading then
                self:FinishReload()
                self:SyncAmmo()
            end
        end
    )
end

function Class.RequestReload(self)
    --[[
      name: RequestReload
      line: 218
    ]]
    if not self.reloading then
        local ammo = self.ammo

        if not (self.magazine <= ammo) and not self:OutOfAmmo() then
            self.ctx.send("Reload", {tool = self.ctx.tool})
            self:LocalReload()
        end
    end
end

function Class.Fire(self)
    --[[
      name: Fire
      line: 230
      upvalues:
        Util (copy, index: 1)
        Hud (copy, index: 2)
        Effects (copy, index: 3)
        Combat (copy, index: 4)
        SkinShot (copy, index: 5)
        Poses (copy, index: 6)
    ]]
    local ctx = self.ctx
    local tuning = self.tuning
    local preset = self.preset
    local timestamp = os.clock()

    if self.reloading then
        return "reloading"
    end

    if timestamp - self.lastShot < (tuning.fireInterval or 0.3) or 0 < Util.GuardRecovery(self.ctx.tool) then
        return "cooldown"
    end

    local v58

    if not Util.CanAct() then
        return "frozen"
    end

    if self:OutOfAmmo() then
        self.lastShot = timestamp
        return "empty"
    end

    if self.ammo <= 0 then
        self.lastShot = timestamp
        Util.Sound((preset.emptySound or "Dry_Fire"), ctx.root)
        self:RequestReload()

        return "empty"
    end

    self.lastShot = timestamp
    self.bufferedAt = nil
    self.ammo -= 1
    Hud.SetPips(self.ammo, self.magazine)
    Util.FaceCamera()
    local v59 = Util.ProbeValues()
    local root = ctx.root

    if v59 and root then
        v59.at = root.Position + v59.o

        if Util.AimDirection(v59.at) ~= v59.at then
            Util.Hooked()
        end
    end

    local origin = Util.ShotOrigin(ctx.tool, "Muzzle")
    local dir = Util.AssistDirection(origin, Util.AimDirection(origin), false)
    local id = ctx.nextId()
    local v64 = Effects.MyKey(id)
    local v65 = Combat.ShotSpeed(tuning)
    local v66 = Util.ShotKind(ctx.char, tuning.ammo, (tuning.projectile or "Bolt"))
    local aimed = self:Aimed()

    if self.kind ~= "Blunderbuss" then
        local v68 = self.kind == "Crossbow" and 0
            or (if aimed then tuning.spreadAim or 0 else tuning.spreadHip or 0)
        local v69 = Combat.SpreadDir(dir, v68, self:Seed(id), 0)
        Effects.Projectile(v64, v66, origin, v69 * v65, (tuning.gravity or 0), ctx.char, {damage = tuning.damage * Util.ItemBonus(ctx.weaponId), tuning = tuning})
    else
        local v70

        if aimed then
            v70 = tuning.spreadAim or tuning.spread
        else
            v70 = tuning.spread
        end

        Effects.Pellets(v64, v66, origin, dir, v65, (tuning.gravity or 0), (tuning.pellets or 8), (v70 or 6), self:Seed(id), ctx.char, {damage = tuning.damage * Util.ItemBonus(ctx.weaponId), tuning = tuning})
    end

    ctx.send("Shoot", {tool = ctx.tool, origin = origin, dir = dir, id = id})
    Util.PlayAnim(ctx.animator, preset.fire, (preset.fireAnimSpeed or 1.2), 0.02)
    local v71 = SkinShot.OfTool(ctx.tool)
    Util.Sound(SkinShot.FireSound(v71, (preset.fireSound or "Crossbow_Fire")), ctx.root)
    local v72 = Util.InFirstPerson()

    if v72 then
        v58 = Effects.ViewMuzzle(3.3) or Util.ToolPoint(ctx.tool, "Muzzle") or origin
    else
        v58 = origin
    end

    local v73 = if v58 ~= origin then ((origin + (dir * 120)) - v58).Unit else dir
    local cframe = CFrame.lookAt(v58, v58 + v73)

    if preset.flash or preset.puff then
        local muzzle = Effects.Muzzle
        local v76 = self.kind ~= "Pistol"
        local puff = preset.puff ~= false
        local v78 = v72 or v71 ~= nil and preset.flash == true
        muzzle(cframe, v76, puff, v78)
    end

    if v71 then
        if not v72 then
            SkinShot.Muzzle(v71, cframe, ((preset.flash and (self.kind ~= "Blunderbuss" and "gun" or "big"))
                or "bow"))
        end

        SkinShot.Tracer(v71, v58, v73 * v65, (tuning.gravity or 0), ctx.char)
    end

    local kick = tuning.kick or preset.kick or 2
    ctx.emit("Fire", {kick = kick, aimed = aimed})
    local climb = tuning.climb

    if type(climb) ~= "number" then
        Util.Recoil(kick, ((math.random() - 0.5) * kick) * 0.5)
    else
        local v81 = tuning.jolt or kick * 0.585
        Util.RecoilSlow(v81, ((math.random() - 0.5) * v81) * 0.25, climb, ((math.random() - 0.5) * climb) * 0.5)
    end

    Util.Shake((tuning.shake or preset.shake or 0.25), 0.14)

    if preset.fovPunch then
        Util.FovKick(-preset.fovPunch, 0.025, 0.22)
    end

    Hud.Kick(kick * 3)
    Poses.Kick(ctx.char, kick * 5)

    if self.ammo <= 0 and (not tuning.ammo or 1 < Util.AmmoLeft(ctx.char, tuning.ammo)) then
        task.delay(
            0.25,
            function()
                --[[
                  line: 325
                  upvalues:
                    ctx (copy, index: 1)
                    self (copy, index: 2)
                ]]
                if ctx.tool and ctx.tool.Parent == ctx.char then
                    self:LocalReload()
                end
            end
        )
    end

    return "fired"
end

function Class.Seed(self, a83)
    --[[
      name: Seed
      line: 335
      upvalues:
        Combat (copy, index: 1)
    ]]
    local shotNonce
    local shotNonce2 = self.ctx.char:GetAttribute("ShotNonce")
    local seedFor = Combat.SeedFor

    if type(shotNonce2) ~= "number" then
        shotNonce = 0
    else
        shotNonce = shotNonce2
    end

    return seedFor(a83, shotNonce)
end

function Class.SetAim(self, aim)
    --[[
      name: SetAim
      line: 340
      upvalues:
        Util (copy, index: 1)
    ]]
    local ctx = self.ctx

    if self.aiming == aim then
        return
    end

    self.aiming = aim
    self.aimStart = os.clock()
    self.aimSent = os.clock()
    Util.SetAiming(aim, self.tuning.aimFov)

    if aim then
        Util.PlayAnim(ctx.animator, self.preset.aim, 1, 0.12)
    else
        Util.StopAnim(ctx.animator, self.preset.aim, 0.18)
    end

    ctx.send("Aim", {tool = ctx.tool, on = aim})
    local setSpeed = ctx.setSpeed
    local v91 = if aim then self.tuning.aimSpeedMult or 0.8 else nil
    setSpeed("Aim", v91)
end

function Class.Input(self, a93, holding)
    --[[
      name: Input
      line: 359
    ]]
    if a93 ~= "Primary" then
        if a93 == "Secondary" then
            self:SetAim(holding)
            return
        end

        if a93 == "Reload" and holding then
            self:RequestReload()
        end
    else
        self.holding = holding

        if holding and self:Fire() == "cooldown" then
            self.bufferedAt = os.clock()
        end
    end
end

function Class.Update(self, a96)
    --[[
      name: Update
      line: 372
      upvalues:
        Hud (copy, index: 1)
        Util (copy, index: 2)
    ]]
    Hud.SetTrueAim(Util.TrueAim(self.ctx.tool, "Muzzle"))

    if self.aiming and 1 < os.clock() - (self.aimSent or 0) then
        self.aimSent = os.clock()
        self.ctx.send("Aim", {on = true, tool = self.ctx.tool})
    end

    if self.bufferedAt then
        if not (0.15 < os.clock() - self.bufferedAt) then
            if self:Fire() ~= "cooldown" then
                self.bufferedAt = nil
            end
        else
            self.bufferedAt = nil
        end
    end

    local v97 = self:TargetSpread()
    self.spreadNow += ((v97 - self.spreadNow) * math.min(1, a96 * 14))
    Hud.SetSpread(self.spreadNow)
end

function Class.Interrupt(a98)
    --[[
      name: Interrupt
      line: 391
    ]]
end

function Class.OnDenied(self, a100)
    --[[
      name: OnDenied
      line: 394
    ]]
    if a100 == "NoAmmo" then
        self.lastDry = 0
        self:OutOfAmmo()
    end
end

return Class