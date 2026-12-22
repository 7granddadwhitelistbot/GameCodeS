local v1 = {PREVIEW_PAUSE = 1.1}

local function D(skin, weapon, trigger, victimFx, a7)
    --[[
      name: D
      line: 59
    ]]
    local v8 = {nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip", skin = skin, weapon = weapon, trigger = trigger, victimFx = victimFx}

    for v9, v10 in a7 do
        v8[v9] = v10
    end

    return v8
end

local v11 = {}
local v12 = {killerSound = "Skin/WinterWolfHowl", nearAt = "killer", nearVolume = 0.3, victimSound = "Skin/WinterWolfFrost", length = 1.6, title = "Howl of the Long Night"}
local v13 = {skin = "musket_winter_wolf", weapon = "musket", trigger = "headshot", victimFx = "winterWolf", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v14, v15 in v12 do
    v13[v14] = v15
end

local v16 = {killerSound = "Skin/FrostbiteCrack", victimSound = "Skin/FrostbiteShatter", length = 1.6, body = "shatter", shatterAt = 0.55, title = "Flash Freeze"}
local v17 = {skin = "musket_frostbite", weapon = "musket", trigger = "kill", victimFx = "frostbite", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v18, v19 in v16 do
    v17[v18] = v19
end

local v20 = {killerSound = "Skin/MoltenEruption", nearAt = "victim", nearVolume = 0.45, length = 1.7, title = "Eruption"}
local v21 = {skin = "blunderbuss_molten", weapon = "blunderbuss", trigger = "kill", victimFx = "molten", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v22, v23 in v20 do
    v21[v22] = v23
end

local v24 = {killerSound = "Skin/TanqrThunderbird", victimSound = "Skin/TanqrZap", soundDelay = 0.15, stingAtVictim = true, nearVolume = 0.4, length = 1.6, title = "Thunderbird", xray = true, xrayFull = true, xrayBig = true}
local v25 = {skin = "musket_tanqr", weapon = "musket", trigger = "headshot", victimFx = "tanqrThunderbird", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v26, v27 in v24 do
    v25[v26] = v27
end

local v28 = {killerSound = "Skin/TanqrThunderbird", victimSound = "Skin/TanqrZap", soundDelay = 0.15, stingAtVictim = true, nearVolume = 0.4, length = 1.6, title = "Thunderbird", xray = true, xrayFull = true, xrayBig = true}
local v29 = {skin = "crossbow_tanqr", weapon = "crossbow", trigger = "headshot", victimFx = "tanqrThunderbird", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v30, v31 in v28 do
    v29[v30] = v31
end

local v32 = {killerSound = "Skin/TanqrStrike", victimSound = "Skin/TanqrZap", soundDelay = 0.15, stingAtVictim = true, length = 1.3, title = "Lightning Strike", xray = true, xrayFull = true}
local v33 = {skin = "flintlock_tanqr", weapon = "flintlock", trigger = "headshot", victimFx = "tanqrStrike", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v34, v35 in v32 do
    v33[v34] = v35
end

local v36 = {killerSound = "Skin/TanqrStrike", victimSound = "Skin/TanqrZap", soundDelay = 0.15, stingAtVictim = true, length = 1.3, title = "Lightning Strike", xray = true, xrayFull = true}
local v37 = {skin = "blunderbuss_tanqr", weapon = "blunderbuss", trigger = "kill", victimFx = "tanqrStrike", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v38, v39 in v36 do
    v37[v38] = v39
end

local v40 = {killerSound = "Skin/TanqrStrike", victimSound = "Skin/TanqrZap", soundDelay = 0.15, stingAtVictim = true, length = 1.3, title = "Lightning Strike", xray = true, xrayFull = true}
local v41 = {skin = "short_bow_tanqr", weapon = "short_bow", trigger = "headshot", victimFx = "tanqrStrike", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v42, v43 in v40 do
    v41[v42] = v43
end

local v44 = {killerSound = "Skin/YuleGoatBells", victimSound = "Skin/YuleGoatFlare", length = 1.6, title = "Yule Bonfire"}
local v45 = {skin = "scythe_yule_goat", weapon = "scythe", trigger = "kill", victimFx = "yuleGoat", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v46, v47 in v44 do
    v45[v46] = v47
end

local v48 = {killerSound = "Skin/SkyStagCall", nearAt = "killer", length = 1.7, title = "Spirit Stag"}
local v49 = {skin = "crossbow_sky_stag", weapon = "crossbow", trigger = "kill", victimFx = "skyStag", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v50, v51 in v48 do
    v49[v50] = v51
end

v11[1], v11[2], v11[3], v11[4], v11[5], v11[6], v11[7], v11[8], v11[9], v11[10] = v13, v17, v21, v25, v29, v33, v37, v41, v45, v49
v1.DEFS = {}

for _, v53 in v11 do
    v1.DEFS[v53.skin] = v53
end

function v1.Get(defKey)
    --[[
      name: Get
      line: 193
      upvalues:
        v1 (copy, index: 1)
    ]]
    if type(defKey) ~= "string" then
        return nil
    end

    return v1.DEFS[defKey]
end

function v1.Has(a55)
    --[[
      name: Has
      line: 197
      upvalues:
        v1 (copy, index: 1)
    ]]
    return v1.Get(a55) ~= nil
end

function v1.ForKill(a56, a57, a58)
    --[[
      name: ForKill
      line: 203
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v59 = v1.Get(a56)

    if not v59 or type(a57) ~= "string" or v59.weapon ~= a57 then
        return nil
    end

    if v59.trigger == "headshot" and a58 ~= true then
        return nil
    end

    return v59.skin
end

local v60 = nil

local function renderer()
    --[[
      name: renderer
      line: 216
      upvalues:
        v60 (ref, index: 1)
    ]]
    if v60 == nil then
        local success, SkinFxRender = pcall(
            function()
                --[[
                  line: 218
                ]]
                return (require((script.Parent:WaitForChild("SkinFxRender", 5))))
            end
        )

        if not success or type(SkinFxRender) ~= "table" then
            v60 = false
        else
            v60 = SkinFxRender
        end
    end

    return v60 or nil
end

function v1.Preload(a64)
    --[[
      name: Preload
      line: 227
      upvalues:
        v60 (ref,  index: 1)
        v1 (copy, index: 2)
    ]]
    if v60 == nil then
        local success, SkinFxRender = pcall(
            function()
                --[[
                  line: 218
                ]]
                return (require((script.Parent:WaitForChild("SkinFxRender", 5))))
            end
        )

        if not success or type(SkinFxRender) ~= "table" then
            v60 = false
        else
            v60 = SkinFxRender
        end
    end

    local v67 = v60 or nil

    if v67 and type(v67.Preload) == "function" then
        if a64 == nil then
            v67.Preload(nil)
            return
        elseif const v68 = v1.Get(a64) then
            v67.Preload(v68.victimFx)
        end
    end
end

function v1.Play(a69, a70)
    --[[
      name: Play
      line: 242
      upvalues:
        v1 (copy, index: 1)
        v60 (ref,  index: 2)
    ]]
    local v71 = v1.Get(a69)

    if v60 == nil then
        local success, SkinFxRender = pcall(
            function()
                --[[
                  line: 218
                ]]
                return (require((script.Parent:WaitForChild("SkinFxRender", 5))))
            end
        )

        if not success or type(SkinFxRender) ~= "table" then
            v60 = false
        else
            v60 = SkinFxRender
        end
    end

    local v74 = v60 or nil

    if v71 and v74 then
        v74.Kill(v71, a70)
    end
end

function v1.Preview(a75, a76, a77)
    --[[
      name: Preview
      line: 250
      upvalues:
        v1 (copy, index: 1)
        v60 (ref,  index: 2)
    ]]
    local v78 = v1.Get(a76)

    if v60 == nil then
        local success, SkinFxRender = pcall(
            function()
                --[[
                  line: 218
                ]]
                return (require((script.Parent:WaitForChild("SkinFxRender", 5))))
            end
        )

        if not success or type(SkinFxRender) ~= "table" then
            v60 = false
        else
            v60 = SkinFxRender
        end
    end

    local v81 = v60 or nil

    if v78 and v81 then
        return v81.Preview(a75, v78, a77 or {})
    end

    return nil
end

return v1