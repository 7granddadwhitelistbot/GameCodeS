local v1 = {PREVIEW_PAUSE = 1.1}

local function D(skin, weapon, trigger, victimFx, a7)
    --[[
      name: D
      line: 51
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

local v24 = {killerSound = "Skin/TanqrSting", victimSound = "Skin/TanqrConfetti", length = 1.7, title = "Signature"}
local v25 = {skin = "musket_tanqr", weapon = "musket", trigger = "kill", victimFx = "tanqr", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v26, v27 in v24 do
    v25[v26] = v27
end

local v28 = {killerSound = "Skin/YuleGoatBells", victimSound = "Skin/YuleGoatFlare", length = 1.6, title = "Yule Bonfire"}
local v29 = {skin = "scythe_yule_goat", weapon = "scythe", trigger = "kill", victimFx = "yuleGoat", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v30, v31 in v28 do
    v29[v30] = v31
end

local v32 = {killerSound = "Skin/SkyStagCall", nearAt = "killer", length = 1.7, title = "Spirit Stag"}
local v33 = {skin = "crossbow_sky_stag", weapon = "crossbow", trigger = "kill", victimFx = "skyStag", nearAt = "victim", nearVolume = 0.35, length = 1.6, body = "tip"}

for v34, v35 in v32 do
    v33[v34] = v35
end

v11[1], v11[2], v11[3], v11[4], v11[5], v11[6] = v13, v17, v21, v25, v29, v33
v1.DEFS = {}

for _, v37 in v11 do
    v1.DEFS[v37.skin] = v37
end

function v1.Get(defKey)
    --[[
      name: Get
      line: 133
      upvalues:
        v1 (copy, index: 1)
    ]]
    if type(defKey) ~= "string" then
        return nil
    end

    return v1.DEFS[defKey]
end

function v1.Has(a39)
    --[[
      name: Has
      line: 137
      upvalues:
        v1 (copy, index: 1)
    ]]
    return v1.Get(a39) ~= nil
end

function v1.ForKill(a40, a41, a42)
    --[[
      name: ForKill
      line: 143
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v43 = v1.Get(a40)

    if not v43 or type(a41) ~= "string" or v43.weapon ~= a41 then
        return nil
    end

    if v43.trigger == "headshot" and a42 ~= true then
        return nil
    end

    return v43.skin
end

local v44 = nil

local function renderer()
    --[[
      name: renderer
      line: 156
      upvalues:
        v44 (ref, index: 1)
    ]]
    if v44 == nil then
        local success, SkinFxRender = pcall(
            function()
                --[[
                  line: 158
                ]]
                return (require((script.Parent:WaitForChild("SkinFxRender", 5))))
            end
        )

        if not success or type(SkinFxRender) ~= "table" then
            v44 = false
        else
            v44 = SkinFxRender
        end
    end

    return v44 or nil
end

function v1.Preload(a48)
    --[[
      name: Preload
      line: 167
      upvalues:
        v44 (ref,  index: 1)
        v1 (copy, index: 2)
    ]]
    if v44 == nil then
        local success, SkinFxRender = pcall(
            function()
                --[[
                  line: 158
                ]]
                return (require((script.Parent:WaitForChild("SkinFxRender", 5))))
            end
        )

        if not success or type(SkinFxRender) ~= "table" then
            v44 = false
        else
            v44 = SkinFxRender
        end
    end

    local v51 = v44 or nil

    if v51 and type(v51.Preload) == "function" then
        if a48 == nil then
            v51.Preload(nil)
            return
        elseif const v52 = v1.Get(a48) then
            v51.Preload(v52.victimFx)
        end
    end
end

function v1.Play(a53, a54)
    --[[
      name: Play
      line: 182
      upvalues:
        v1 (copy, index: 1)
        v44 (ref,  index: 2)
    ]]
    local v55 = v1.Get(a53)

    if v44 == nil then
        local success, SkinFxRender = pcall(
            function()
                --[[
                  line: 158
                ]]
                return (require((script.Parent:WaitForChild("SkinFxRender", 5))))
            end
        )

        if not success or type(SkinFxRender) ~= "table" then
            v44 = false
        else
            v44 = SkinFxRender
        end
    end

    local v58 = v44 or nil

    if v55 and v58 then
        v58.Kill(v55, a54)
    end
end

function v1.Preview(a59, a60, a61)
    --[[
      name: Preview
      line: 190
      upvalues:
        v1 (copy, index: 1)
        v44 (ref,  index: 2)
    ]]
    local v62 = v1.Get(a60)

    if v44 == nil then
        local success, SkinFxRender = pcall(
            function()
                --[[
                  line: 158
                ]]
                return (require((script.Parent:WaitForChild("SkinFxRender", 5))))
            end
        )

        if not success or type(SkinFxRender) ~= "table" then
            v44 = false
        else
            v44 = SkinFxRender
        end
    end

    local v65 = v44 or nil

    if v62 and v65 then
        return v65.Preview(a59, v62, a61 or {})
    end

    return nil
end

return v1