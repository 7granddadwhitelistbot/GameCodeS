local Ranks = require(script.Parent:WaitForChild("Ranks"))
local Season = require(script.Parent:WaitForChild("Season"))
local v3 = {}
local color3FromRGB = Color3.fromRGB
v3.DEFAULT_BANNER = "default"
v3.RANKED_SEASONS = {"s1"}
v3.RARITIES = {{id = "common", name = "COMMON", rank = 1, color = color3FromRGB(150, 168, 188)}, {id = "rare", name = "RARE", rank = 2, color = color3FromRGB(64, 148, 255)}, {id = "legendary", name = "LEGENDARY", rank = 3, color = color3FromRGB(255, 186, 48)}, {id = "mythical", name = "MYTHICAL", rank = 4, color = color3FromRGB(255, 64, 88)}}
local v5 = {}

for _, rarity in v3.RARITIES do
    v5[rarity.id] = rarity
end

function v3.Rarity(key)
    --[[
      name: Rarity
      line: 57
      upvalues:
        v5 (copy, index: 1)
    ]]
    return v5[key] or v5.common
end

function v3.IsId(text: string)
    --[[
      name: IsId
      line: 61
    ]]
    return type(text) == "string" and 0 < #text and #text <= 50 and string.match(text, "^[%w_]+$") ~= nil
end

local v10 = {
    {id = "s1_longnight", name = "LONG NIGHT", rarity = "rare", image = "PlayerBannerLongNight", tint = color3FromRGB(14, 22, 52), accent = color3FromRGB(118, 236, 196)},
    {id = "s1_frost", name = "HOARFROST", rarity = "rare", image = "PlayerBannerHoarfrost", tint = color3FromRGB(24, 46, 88), accent = color3FromRGB(170, 214, 255)},
    {id = "s1_aurora", name = "AURORA", rarity = "legendary", image = "PlayerBannerAurora", tint = color3FromRGB(30, 20, 70), accent = color3FromRGB(170, 140, 255)},
    {id = "s1_wolf", name = "WINTER WOLF", rarity = "mythical", image = "PlayerBannerWinterWolf", tint = color3FromRGB(18, 22, 40), accent = color3FromRGB(255, 202, 84)}
}
local v11 = {
    {id = "s1_longnight", text = "LONG NIGHT", rarity = "rare", color = color3FromRGB(118, 236, 196)},
    {id = "s1_nightwalker", text = "NIGHTWALKER", rarity = "rare", color = color3FromRGB(150, 172, 255)},
    {id = "s1_frostborn", text = "FROSTBORN", rarity = "legendary", color = color3FromRGB(200, 232, 255), gradient = {color3FromRGB(228, 246, 255), color3FromRGB(120, 190, 255)}},
    {id = "s1_legend", text = "LONG NIGHT LEGEND", rarity = "mythical", color = color3FromRGB(255, 202, 84), gradient = {color3FromRGB(255, 202, 84), color3FromRGB(118, 236, 196)}}
}
local v12 = {}
local current = Season.CURRENT

for v14 = 1, current.levels do
    if const reward = current.rewards[v14] then
        for _, v17 in {"free", "premium"} do
            if const v18 = reward[v17] then
                if v18.kind ~= "banner" and v18.kind ~= "title" then
                    continue
                end

                if type(v18.id) ~= "string" then
                    continue
                end

                local v19 = v18.kind .. ":" .. v18.id

                if v12[v19] then
                    continue
                end

                v12[v19] = {level = v14, premium = v17 == "premium"}
            end
        end
    end
end

local function passFrom(a21: string, id: string)
    --[[
      name: passFrom
      line: 99
      upvalues:
        v12 (copy, index: 1)
    ]]
    local v23 = v12[a21 .. ":" .. id]
    if not v23 then
        return {kind = "pass"}, "SEASON PASS"
    end

    return {kind = "pass", level = v23.level, premium = v23.premium}, "SEASON PASS · TIER " .. tostring(v23.level)
end

local v24 = {
    bronze = {rarity = "common", main = color3FromRGB(214, 136, 78), dark = color3FromRGB(104, 56, 26)},
    silver = {rarity = "common", main = color3FromRGB(206, 216, 232), dark = color3FromRGB(92, 104, 126)},
    gold = {rarity = "common", main = color3FromRGB(255, 204, 64), dark = color3FromRGB(150, 98, 8)},
    platinum = {rarity = "rare", main = color3FromRGB(146, 236, 222), dark = color3FromRGB(38, 118, 120)},
    diamond = {rarity = "rare", main = color3FromRGB(86, 202, 255), dark = color3FromRGB(18, 86, 176)},
    master = {rarity = "legendary", main = color3FromRGB(186, 116, 255), dark = color3FromRGB(76, 30, 150), gradient = {color3FromRGB(226, 190, 255), color3FromRGB(160, 90, 255)}},
    grandmaster = {rarity = "legendary", main = color3FromRGB(255, 84, 96), dark = color3FromRGB(128, 18, 34), gradient = {color3FromRGB(255, 160, 120), color3FromRGB(255, 64, 96)}},
    immortal = {rarity = "mythical", main = color3FromRGB(255, 226, 120), dark = color3FromRGB(34, 26, 18), gradient = {color3FromRGB(255, 244, 180), color3FromRGB(255, 168, 60)}}
}

local function rankedOf(text: string)
    --[[
      name: rankedOf
      line: 121
      upvalues:
        Ranks (copy, index: 1)
    ]]
    local v27, v28 = string.match(text, "^(%w+)_(%w+)$")
    if not v27 then
        return nil, nil
    end

    for v29, v30 in Ranks.LADDER do
        if v30.id == v28 then
            return v27, v29
        end
    end

    return nil, nil
end

local function cap(text: string)
    --[[
      name: cap
      line: 134
    ]]
    return string.upper((string.sub(text, 1, 1))) .. string.sub(text, 2)
end

local function rankedBanner(id, season, rank)
    --[[
      name: rankedBanner
      line: 138
      upvalues:
        Ranks (copy, index: 1)
        v24 (copy, index: 2)
    ]]
    local v37 = Ranks.LADDER[rank]
    local v38 = v24[v37.id] or v24.bronze
    local v39 = {kind = "banner", id = id, name = Ranks.SeasonRewardName(id), rarity = v38.rarity, source = string.upper(season) .. " RANKED · " .. string.upper(v37.name)}
    local v40 = string.upper((string.sub(season, 1, 1))) .. string.sub(season, 2)
    local id2 = v37.id
    v39.image = "PlayerBanner" .. v40 .. (string.upper((string.sub(id2, 1, 1))) .. string.sub(id2, 2))
    v39.tint = v38.dark
    v39.accent = v38.main
    v39.from = {kind = "ranked", season = season, rank = rank}

    return v39
end

local function rankedTitle(id, season, rank)
    --[[
      name: rankedTitle
      line: 154
      upvalues:
        Ranks (copy, index: 1)
        v24 (copy, index: 2)
    ]]
    local v46 = Ranks.LADDER[rank]
    local v47 = v24[v46.id] or v24.bronze

    return {kind = "title", id = id, text = Ranks.SeasonRewardName(id), rarity = v47.rarity, source = string.upper(season) .. " RANKED · " .. string.upper(v46.name), color = v47.main, gradient = v47.gradient, from = {kind = "ranked", season = season, rank = rank}}
end

local v48 = {}
local v49 = {}
local v50 = {}
local v51 = {}

local function addBanner(a53)
    --[[
      name: addBanner
      line: 175
      upvalues:
        v48 (copy, index: 1)
        v50 (copy, index: 2)
    ]]
    table.freeze(a53.from)
    v48[a53.id] = table.freeze(a53)
    table.insert(v50, a53)
end

local function addTitle(a55)
    --[[
      name: addTitle
      line: 180
      upvalues:
        v49 (copy, index: 1)
        v51 (copy, index: 2)
    ]]
    table.freeze(a55.from)

    if a55.gradient then
        table.freeze(a55.gradient)
    end

    v49[a55.id] = table.freeze(a55)
    table.insert(v51, a55)
end

local v56 = {kind = "banner", name = "CARVED OAK", rarity = "common", source = "DEFAULT", image = "PlayerBannerDefault", id = v3.DEFAULT_BANNER, tint = color3FromRGB(52, 36, 26), accent = color3FromRGB(200, 146, 88), from = {kind = "default"}}
table.freeze(v56.from)
v48[v56.id] = table.freeze(v56)
table.insert(v50, v56)

for _, v58 in v10 do
    local from, source = passFrom("banner", v58.id)
    local v61 = {kind = "banner", id = v58.id, name = v58.name, rarity = v58.rarity, source = source, image = v58.image, tint = v58.tint, accent = v58.accent, from = from}
    table.freeze(v61.from)
    v48[v61.id] = table.freeze(v61)
    table.insert(v50, v61)
end

for _, v63 in v11 do
    local from, source = passFrom("title", v63.id)
    local v66 = {kind = "title", id = v63.id, text = v63.text, rarity = v63.rarity, source = source, color = v63.color, gradient = v63.gradient, from = from}
    table.freeze(v66.from)

    if v66.gradient then
        table.freeze(v66.gradient)
    end

    v49[v66.id] = table.freeze(v66)
    table.insert(v51, v66)
end

for _, rankedSeason in v3.RANKED_SEASONS do
    local index

    for index = Ranks.SEASON_TITLE_FROM, #Ranks.LADDER do
        local v70 = index

        for _, v72 in Ranks.SeasonRewards(rankedSeason, index) do
            if v72.kind == "title" and v72.id == rankedSeason .. "_" .. Ranks.LADDER[v70].id then
                local v73 = rankedTitle(v72.id, rankedSeason, v70)
                table.freeze(v73.from)

                if v73.gradient then
                    table.freeze(v73.gradient)
                end

                v49[v73.id] = table.freeze(v73)
                table.insert(v51, v73)
                v70 = index
            elseif v72.kind == "banner" then
                if v72.id ~= rankedSeason .. "_" .. Ranks.LADDER[v70].id then
                    v70 = index
                else
                    local v74 = rankedBanner(v72.id, rankedSeason, v70)
                    table.freeze(v74.from)
                    v48[v74.id] = table.freeze(v74)
                    table.insert(v50, v74)
                    v70 = index
                end
            else
                v70 = index
            end
        end
    end
end

v3.BANNERS = table.freeze(v50)
v3.TITLES = table.freeze(v51)

function v3.Banner(text: string)
    --[[
      name: Banner
      line: 225
      upvalues:
        v48 (copy, index: 1)
        Ranks (copy, index: 2)
        rankedBanner (copy, index: 3)
    ]]
    if type(text) ~= "string" then
        return nil
    end

    local v76, v77

    if const v78 = v48[text] then
        return v78
    end

    local v79, v80 = string.match(text, "^(%w+)_(%w+)$")

    if v79 then
        v76, v77 = nil, nil

        for v81, v82 in Ranks.LADDER do
            if v82.id == v80 then
                v76, v77 = v79, v81
                break
            end
        end
    else
        v76, v77 = nil, nil
    end

    if not v76 or not v77 or not (Ranks.SEASON_BANNER_FROM <= v77) then
        return nil
    end

    local v83 = table.freeze((rankedBanner(text, v76, v77)))
    v48[text] = v83

    return v83
end

function v3.Title(text: string)
    --[[
      name: Title
      line: 242
      upvalues:
        v49 (copy, index: 1)
        Ranks (copy, index: 2)
        rankedTitle (copy, index: 3)
    ]]
    if type(text) ~= "string" or text == "" then
        return nil
    end

    local v85, v86

    if const v87 = v49[text] then
        return v87
    end

    local v88, v89 = string.match(text, "^(%w+)_(%w+)$")

    if v88 then
        v85, v86 = nil, nil

        for v90, v91 in Ranks.LADDER do
            if v91.id == v89 then
                v85, v86 = v88, v90
                break
            end
        end
    else
        v85, v86 = nil, nil
    end

    if not v85 or not v86 or not (Ranks.SEASON_TITLE_FROM <= v86) then
        return nil
    end

    local v92 = table.freeze((rankedTitle(text, v85, v86)))
    v49[text] = v92

    return v92
end

function v3.Get(a93, a94)
    --[[
      name: Get
      line: 259
      upvalues:
        v3 (copy, index: 1)
    ]]
    if a93 == "banner" then
        return v3.Banner(a94)
    end

    if a93 == "title" then
        return v3.Title(a94)
    end

    return nil
end

local v95 = nil

function v3.BannerImage(a96)
    --[[
      name: BannerImage
      line: 270
      upvalues:
        v3 (copy, index: 1)
        v95 (ref,  index: 2)
    ]]
    local icon
    local v98 = v3.Banner(a96)
    if not v98 then
        return ""
    end

    if v95 == nil then
        local uiAssets = script.Parent:FindFirstChild("UIAssets")

        local success, UIAssets = pcall(
            function()
                --[[
                  line: 277
                  upvalues:
                    uiAssets (copy, index: 1)
                ]]
                local uiAssets2 = uiAssets
                return require(uiAssets2)
            end
        )

        if not success or type(UIAssets) ~= "table" then
            v95 = false
        else
            v95 = UIAssets
        end
    end

    local icons = v95 and v95.Icons

    if type(icons) ~= "table" then
        icon = nil
    else
        icon = icons[v98.image]
    end

    if type(icon) ~= "string" or icon == "" then
        return ""
    end

    if string.match(icon, "^%d+$") then
        return "rbxassetid://" .. icon
    end

    return icon
end

function v3.Owns(a104, a105, target)
    --[[
      name: Owns
      line: 291
      upvalues:
        v3 (copy, index: 1)
    ]]
    if a105 == "banner" and target == v3.DEFAULT_BANNER then
        return true
    end

    if a105 == "title" then
        if target == "" then
            return true
        end
    end

    if type(a104) == "table" and v3.IsId(target) then
        return a104[target] == true or table.find(a104, target) ~= nil
    end

    return false
end

function v3.Sorted(a107, a108)
    --[[
      name: Sorted
      line: 305
      upvalues:
        v51 (copy, index: 1)
        v50 (copy, index: 2)
        v3 (copy, index: 3)
    ]]
    local v109 = {}
    local v110 = {}
    local v111 = {}
    local v112 = if a107 == "title" then v51 else v50

    for v113, v114 in v112 do
        table.insert(v109, v114)
        v110[v114.id] = true
        v111[v114.id] = v113
    end

    if type(a108) == "table" then
        for v115, v116 in a108 do
            local v117

            if type(v115) == "string" and v116 == true then
                v117 = v115
            elseif type(v116) == "string" then
                v117 = v116
            else
                v117 = nil
            end

            if v117 then
                if v110[v117] then
                    continue
                end

                local v118 = v3.Get(a107, v117)
                if not v118 then
                    continue
                end

                table.insert(v109, v118)
                v110[v117] = true
                v111[v117] = #v109 + 1000
            end
        end
    end

    table.sort(
        v109,
        function(left, right)
            --[[
              line: 327
              upvalues:
                v3 (copy, index: 1)
                a108 (copy, index: 2)
                a107 (copy, index: 3)
                v111 (copy, index: 4)
            ]]
            local v121 = v3.Owns(a108, a107, left.id)

            if v121 ~= v3.Owns(a108, a107, right.id) then
                return v121
            end

            local rank = v3.Rarity(left.rarity).rank
            local rank2 = v3.Rarity(right.rarity).rank

            if rank ~= rank2 then
                return rank2 < rank
            end

            return v111[left.id] < v111[right.id]
        end
    )

    return v109
end

local function frac(text: string, a126)
    --[[
      name: frac
      line: 343
    ]]
    local v127 = a126 * 7919 + 17

    for index = 1, #text do
        v127 = (v127 * 31 + string.byte(text, index)) % 2147483647
    end

    return ((((v127 * 1103515245) + 12345) % 2147483647) % 1e+05) / 1e+05
end

function v3.ForBot(a129, a130)
    --[[
      name: ForBot
      line: 355
      upvalues:
        Season (copy, index: 1)
        v3 (copy, index: 2)
        v12 (copy, index: 3)
    ]]
    local v131
    local v132
    local text = tostring((a129 or ""))

    if a130 then
        v131 = a130
    else
        v131 = os.time()
    end

    local success, result = pcall(Season.StartsAt)

    if not success or type(result) ~= "number" then
        v132 = 0
    else
        v132 = math.max(0, (v131 - result) / 86400)
    end

    local v136 = math.min(Season.CURRENT.levels, (math.floor(v132 * 2)))
    local v137 = 7936

    for index = 1, #text do
        v137 = (v137 * 31 + string.byte(text, index)) % 2147483647
    end

    local flooredValue = math.floor(v136 * ((((((v137 * 1103515245) + 12345) % 2147483647) % 1e+05) / 1e+05) ^ 0.7))
    local v140 = 15855

    for index = 1, #text do
        v140 = (v140 * 31 + string.byte(text, index)) % 2147483647
    end

    local v142 = ((((v140 * 1103515245) + 12345) % 2147483647) % 1e+05) / 1e+05 < 0.125
    local v143 = v3.DEFAULT_BANNER
    local v144 = ""
    local level = 0
    local level2 = 0

    for text2, v148 in v12 do
        if v148.level <= flooredValue then
            if not v142 and v148.premium then
                continue
            end

            local v149, v150 = string.match(text2, "^(%a+):(.+)$")

            if v149 == "banner" and level < v148.level then
                level = v148.level
                v143 = v150
            elseif v149 == "title" and level2 < v148.level then
                level2 = v148.level
                v144 = v150
            end
        end
    end

    local v151 = 23774

    for index = 1, #text do
        v151 = (v151 * 31 + string.byte(text, index)) % 2147483647
    end

    if 0.55 <= ((((v151 * 1103515245) + 12345) % 2147483647) % 1e+05) / 1e+05 then
        v143 = v3.DEFAULT_BANNER
    end

    local v153 = 31693

    for index = 1, #text do
        v153 = (v153 * 31 + string.byte(text, index)) % 2147483647
    end

    if 0.45 <= ((((v153 * 1103515245) + 12345) % 2147483647) % 1e+05) / 1e+05 then
        v144 = ""
    end

    return v143, v144
end

return table.freeze(v3)