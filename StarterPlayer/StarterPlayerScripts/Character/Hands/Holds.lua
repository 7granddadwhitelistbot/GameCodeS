local Config = require(script.Parent:WaitForChild("Config"))

local function weight(a3)
    --[[
      name: weight
      line: 44
      upvalues:
        Config (copy, index: 1)
    ]]
    local values = table.clone(Config.DEFAULT_WEIGHT)

    for valueKey, v6 in a3 do
        values[valueKey] = v6
    end

    return table.freeze(values)
end

local v7 = {back = 0, rise = 0, up = 0, side = 0, roll = 0}
local v8 = {block = {-0.42, 0.42, 0.1, -6, -30, 78}, parry = {-0.45, 0.55, 0.05, -10, -34, 84}, charge = {0.12, 0.3, 0.32, 38, 8, -26}}
local v9 = {block = {0.83, 0.15, 0.62, 2, 0, 0}, parry = {0.83, 0.18, 0.62, 2, 0, 0}, charge = {-0.1, -0.05, 0.25, 0, -10, 0}}

local function blade(len: number, hip, turn, a14: number?, support, a16)
    --[[
      name: blade
      line: 68
      upvalues:
        v7 (copy, index: 1)
        Config (copy, index: 2)
        v8 (copy, index: 3)
    ]]
    local left
    local v18 = a14 or 1
    local v19 = {eye = 1, sight = 0.2, gun = false, weight = nil, poses = nil, len = len, hip = hip, turn = turn, kick = v7, support = support, shoulder = {1.25, -0.85, -0.5}}

    if support then
        left = {1.05, -1.2, -0.35}
    else
        left = nil
    end

    v19.left = left
    local v20 = {lead = 0.6, knock = 1, step = 1, noise = 0.15, hand = 1 / v18, sway = 1 / v18, arm = 1 / v18, gun = 1 / v18}
    local values = table.clone(Config.DEFAULT_WEIGHT)

    for valueKey, v23 in v20 do
        values[valueKey] = v23
    end

    v19.weight = table.freeze(values)
    v19.poses = a16 or v8

    return v19
end

local v24 = {Musket = nil, Blunderbuss = nil, Pistol = nil, Crossbow = nil, Sword = nil, Dagger = nil, Katana = nil, Axe = nil, Club = nil, Spear = nil, Scythe = nil, Shield = nil}
local musket = {len = 4.2, eye = 2, cheek = -0.5, sight = 0.03, gun = true, weight = nil, hip = {0.55, -0.62, -0.9}, turn = {0, 0, 0}, aimRight = {0.05, -0.3, 0.25}, kick = {back = 0.38, rise = 0.05, up = 17, side = 2.4, roll = 6}, support = {0.6, 0.04}, shoulder = {0.85, -0.95, -0.12}, left = {1.05, -1.2, -0.35}}
local v26 = {hand = 0.8, sway = 0.72, arm = 0.8, gun = 0.85, lead = -1, knock = 0.75, step = 0.85, noise = 0.15}
local values = table.clone(Config.DEFAULT_WEIGHT)

for valueName, v29 in v26 do
    values[valueName] = v29
end

musket.weight = table.freeze(values)
v24.Musket = musket
local blunderbuss = {len = 2.6, eye = 1.9, cheek = -0.6, sight = 0.03, front = 0.12, gun = true, weight = nil, hip = {0.58, -0.66, -0.95}, turn = {0, 0, 0}, aimRight = {0.05, -0.3, 0.25}, kick = {back = 0.45, rise = 0.06, up = 22, side = 3, roll = 8}, support = {0.45, 0.06}, shoulder = {0.85, -0.95, -0.12}, left = {1.05, -1.2, -0.35}}
local v31 = {hand = 0.8, sway = 0.7, arm = 0.75, gun = 0.8, lead = -1, knock = 0.75, step = 0.85, noise = 0.16}
local values2 = table.clone(Config.DEFAULT_WEIGHT)

for valueName, v34 in v31 do
    values2[valueName] = v34
end

blunderbuss.weight = table.freeze(values2)
v24.Blunderbuss = blunderbuss
local pistol = {len = 1.8, eye = 1.6, sight = 0.03, gun = true, weight = nil, hip = {0.64, -0.78, -1.12}, turn = {0, 0, 0}, kick = {back = 0.2, rise = 0.05, up = 24, side = 3, roll = 9}, shoulder = {1.35, -1.05, 0.05}, left = {1.2, -1.15, 0.05}}
local v36 = {hand = 1.1, sway = 1.12, arm = 1, gun = 1.1, lead = 0.45, knock = 1.1, step = 1, noise = 0.2}
local values3 = table.clone(Config.DEFAULT_WEIGHT)

for valueName, v39 in v36 do
    values3[valueName] = v39
end

pistol.weight = table.freeze(values3)
v24.Pistol = pistol
local crossbow = {len = 1.45, eye = 1.8, cheek = -0.15, sight = 0.03, gun = true, weight = nil, hip = {0.8, -0.86, -1.15}, turn = {0, 0, 0}, aimRight = {0.05, -0.2, 0.15}, kick = {back = 0.16, rise = 0.03, up = 8, side = 1.6, roll = 4}, support = {0.5, 0.06}, shoulder = {0.85, -0.95, -0.12}, left = {1.05, -1.2, -0.35}}
local v41 = {hand = 0.88, sway = 0.8, arm = 1, gun = 0.95, lead = -0.8, knock = 0.75, step = 0.8, noise = 0.2}
local values4 = table.clone(Config.DEFAULT_WEIGHT)

for valueName, v44 in v41 do
    values4[valueName] = v44
end

crossbow.weight = table.freeze(values4)
v24.Crossbow = crossbow
v24.Sword = blade(2.6, {0.74, -0.66, -1.2}, {-14, 42, -12})
v24.Dagger = blade(1.5, {0.66, -0.6, -1.05}, {-18, 36, -10})
v24.Katana = blade(2.8, {0.8, -0.05, -1.3}, {-10, 44, -11}, nil, {-0.22, 0})
v24.Axe = blade(2.5, {0.82, -0.52, -1.17}, {-32, 40, -3}, 1.12, {-0.3, 0})
v24.Club = blade(1.55, {0.82, -0.52, -1.17}, {-32, 40, -3}, 1.15, {-0.3, 0})
v24.Spear = blade(4.2, {1.17, -0.7, -0.83}, {-91, 30, -23}, 1.1, {0.2, 0})
v24.Scythe = blade(3.4, {0.86, -0.86, -1.2}, {-16, 52, -24}, 1.15, {0.2, 0})
v24.Shield = blade(1.3, {-0.9, -1.1, -1.5}, {-4, 40, 0}, 1.1, nil, v9)
v24.Shield.onLeft = {0, -90, 0}
v24.Shield.left = {0.95, -1.25, 0.1}
local wind = {0.22, 0.34, 0.12, 40, -14, -16}
local use = {-0.22, 0.2, -0.05, 22, -24, 12}

local function small(len: number, hip, turn, a51)
    --[[
      name: small
      line: 187
      upvalues:
        v7 (copy, index: 1)
        Config (copy, index: 2)
        wind (copy, index: 3)
        use (copy, index: 4)
    ]]
    local v52 = {eye = 1, sight = 0.2, gun = false, weight = nil, poses = nil, len = len, hip = hip, turn = turn, kick = v7, shoulder = {0.85, -0.95, -0.12}}
    local v53 = {hand = 1.1, sway = 1.1, arm = 1, gun = 1.1, lead = 0.5, knock = 1.1, step = 1, noise = 0.2}
    local values = table.clone(Config.DEFAULT_WEIGHT)

    for valueName, v56 in v53 do
        values[valueName] = v56
    end

    v52.weight = table.freeze(values)
    v52.poses = a51 or {wind = wind, use = use}

    return v52
end

v24.Knives = small(1, {0.62, -0.62, -1.05}, {-20, 30, -10})
v24.Bomb = small(0.62, {0.62, -0.64, -1.1}, {0, 20, 0})
v24.Sling = small(1.5, {0.66, -0.56, -1.1}, {0, 20, 0})
v24.Trap = small(1.5, {0.45, -0.7, -1.05}, {14, 10, 0})
v24.Herbs = small(0.72, {0.6, -0.66, -1.1}, {0, 20, 0})
v24.Horn = small(1.3, {0.62, -0.66, -1.05}, {0, 30, 0}, {use = {-0.45, 0.5, 0.2, 60, -40, 0}})
v24.Javelin = small(3.6, {0.8, -0.5, -0.7}, {-70, 14, 0}, {wind = {0.12, 0.3, 0.5, 6, -6, -8}})
v24.Hatchets = blade(1.5, {0.7, -0.62, -1.15}, {-14, 36, -10})
v24.Hatchets.dual = true
local gauntlets = {len = 0.85, eye = 1, sight = 0.2, gun = false, weight = nil, poses = nil, dual = true, fists = true, hip = {0.66, -0.82, -2.1}, turn = {10, -10, 0}, kick = v7, shoulder = {0.85, -0.95, -0.12}}
local v58 = {hand = 1.2, sway = 1.15, arm = 1.1, gun = 1.2, lead = 0.4, knock = 1.2, step = 1.1, noise = 0.2}
local values5 = table.clone(Config.DEFAULT_WEIGHT)

for valueName, v61 in v58 do
    values5[valueName] = v61
end

gauntlets.weight = table.freeze(values5)
gauntlets.poses = {block = {-0.12, 0.3, 0.12, 20, 0, 0}, charge = {0.1, 0.06, 0.24, 10, -10, 0}}
v24.Gauntlets = gauntlets
local bow = {len = 3, eye = 1, sight = 0.2, gun = false, weight = nil, bow = true, hip = {-0.42, -0.42, -1.4}, turn = {0, -6, 16}, kick = v7, shoulder = {0.7, -0.95, 0.1}, left = {1.6, -1.05, 0.05}}
local v63 = {hand = 0.95, sway = 0.9, arm = 1, gun = 1, lead = 0.3, knock = 0.9, step = 0.9, noise = 0.15}
local values6 = table.clone(Config.DEFAULT_WEIGHT)

for valueName, v66 in v63 do
    values6[valueName] = v66
end

bow.weight = table.freeze(values6)
v24.Bow = bow
local v67 = {longbow = {bow = false, gun = true, len = 3.4, eye = 1.8, sight = 0.03, clear = 0.12, hip = {0.7, -0.84, -0.98}, kick = {back = 0.14, rise = 0.03, up = 7, side = 1.4, roll = 4}, support = {0.5, 0.06}, left = {1.05, -1.2, -0.35}, poses = {draw = {-0.06, 0.06, 0.12, 3, -4, -8}}}, bare_fists = {hideItem = true}, bandage = {len = 0.45, hip = {0.66, -0.6, -1.3}, turn = {0, 30, -20}}}

return {
    get = (function(key, key2)
        --[[
          name: get
          line: 268
          upvalues:
            v24 (copy, index: 1)
            v67 (copy, index: 2)
        ]]
        local v70 = if key then v24[key] else nil
        local v71 = if key2 then v67[key2] else nil

        if v70 then
            if v71 then
                local values = table.clone(v70)

                for valueKey, v74 in v71 do
                    values[valueKey] = v74
                end

                return values
            end
        end

        return v70
    end),
    set = (function(key, a76)
        --[[
          name: set
          line: 282
          upvalues:
            v24 (copy, index: 1)
            Config (copy, index: 2)
        ]]
        if const v77 = v24[key] then
            local v78 = v77

            for v79, v80 in a76 do
                local v81

                if v79 == "weight" then
                    local values = table.clone(Config.DEFAULT_WEIGHT)

                    for valueKey, v84 in v80 do
                        values[valueKey] = v84
                    end

                    v81 = table.freeze(values)
                else
                    v81 = v80
                end

                v78[v79] = v81
            end
        end
    end),
    NONE = v7
}