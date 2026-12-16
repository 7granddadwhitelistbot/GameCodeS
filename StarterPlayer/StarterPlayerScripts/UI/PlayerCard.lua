local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local shared = replicatedStorage:WaitForChild("Shared")
local childName = "Season"
local child = require(shared:WaitForChild(childName))
local childName2 = "Ranks"
local child2 = require(shared:WaitForChild(childName2))
local v8 = "UIAssets"
local child3 = require(shared:WaitForChild(v8))
local UI = require(script.Parent:WaitForChild("UI"))
local Theme = require(script.Parent:WaitForChild("Theme"))
v8 = require(script.Parent:WaitForChild("RankArt"))
local colors = Theme.Colors
local fonts = Theme.Fonts
local udim2FromOffset = UDim2.fromOffset
local color3FromRGB = Color3.fromRGB
local v16 = {DEFAULT_BANNER = "default"}
local result = nil

local function catalogue()
    --[[
      name: catalogue
      line: 55
      upvalues:
        result (ref,  index: 1)
        shared (copy, index: 2)
    ]]
    if result == nil then
        local cosmetics = shared:FindFirstChild("Cosmetics")

        if cosmetics and cosmetics:IsA("ModuleScript") then
            local success, result2 = pcall(require, cosmetics)

            if not success or type(result2) ~= "table" then
                result = false
            else
                result = result2
            end
        end
    end

    return result or nil
end

local v22 = {s1_longnight = "rare", s1_frost = "rare", s1_aurora = "legendary", s1_wolf = "mythical"}
local v23 = {s1_longnight = "common", s1_nightwalker = "rare", s1_frostborn = "legendary", s1_legend = "mythical"}
local v24 = {"common", "common", "rare", "rare", "rare", "legendary", "legendary", "mythical"}

local function rankOf(text: string)
    --[[
      name: rankOf
      line: 70
      upvalues:
        child2 (copy, index: 1)
    ]]
    local v27, v28 = string.match(text, "^(%w+)_(%w+)$")
    if not v27 then
        return nil, nil
    end

    for v29, v30 in child2.LADDER do
        if v30.id == v28 then
            return v29, v27
        end
    end

    return nil, nil
end

local function stubBanner(id)
    --[[
      name: stubBanner
      line: 82
      upvalues:
        color3FromRGB (copy, index: 1)
        child (copy, index: 2)
        v22 (copy, index: 3)
        colors (copy, index: 4)
        child2 (copy, index: 5)
        v8 (copy, index: 6)
        v24 (copy, index: 7)
    ]]
    if id == "default" or id == "" then
        return {id = "default", name = "TRIBAL", rarity = "common", source = "DEFAULT", image = "BannerDefault", tint = color3FromRGB(58, 40, 28), accent = color3FromRGB(196, 140, 84)}
    end

    local rank, text

    if const banner = child.BANNERS and child.BANNERS[id] then
        local color = banner.color
        return {source = "SEASON PASS", image = "", id = id, name = banner.name, rarity = v22[id] or "rare", tint = color:Lerp(colors.Void, 0.62), accent = color}
    end

    local v37, v38 = string.match(id, "^(%w+)_(%w+)$")

    if v37 then
        rank, text = nil, nil

        for v39, v40 in child2.LADDER do
            if v40.id == v38 then
                rank, text = v39, v37
                break
            end
        end
    else
        rank, text = nil, nil
    end

    if not rank or not text then
        return nil
    end

    local accent, tint = v8.Color(rank)

    return {image = "", id = id, name = child2.SeasonRewardName(id), rarity = v24[rank] or "rare", source = string.upper(text) .. " " .. string.upper(child2.LADDER[rank].name) .. "+", tint = tint, accent = accent, rank = rank}
end

local function stubTitle(id: string)
    --[[
      name: stubTitle
      line: 98
      upvalues:
        child (copy, index: 1)
        v23 (copy, index: 2)
        color3FromRGB (copy, index: 3)
        child2 (copy, index: 4)
        v8 (copy, index: 5)
        v24 (copy, index: 6)
    ]]
    if id == "" then
        return nil
    end

    local text2 = child.TITLES and child.TITLES[id]

    if type(text2) == "string" then
        local color
        local gradient
        local rarity = v23[id] or "rare"

        if rarity ~= "mythical" then
            color = if rarity == "legendary" then color3FromRGB(150, 220, 255) else color3FromRGB(170, 236, 214)
        else
            color = color3FromRGB(255, 214, 110)
        end

        local v49 = {source = "SEASON PASS", id = id, text = text2, rarity = rarity, color = color}

        if rarity ~= "mythical" then
            gradient = rarity == "legendary" and {color3FromRGB(200, 240, 255), color3FromRGB(120, 170, 255)} or nil
        else
            gradient = {color3FromRGB(255, 240, 180), color3FromRGB(255, 170, 60)}
        end

        v49.gradient = gradient

        return v49
    end

    local v50, text
    local v52, v53 = string.match(id, "^(%w+)_(%w+)$")

    if v52 then
        v50, text = nil, nil

        for v54, v55 in child2.LADDER do
            if v55.id == v53 then
                v50, text = v54, v52
                break
            end
        end
    else
        v50, text = nil, nil
    end

    if not v50 or not text then
        return nil
    end

    local startValue = v8.Color(v50)
    local rarity = v24[v50] or "rare"
    local v58 = {id = id, text = child2.SeasonRewardName(id), rarity = rarity, source = string.upper(text) .. " " .. string.upper(child2.LADDER[v50].name), color = startValue, gradient = if rarity ~= "mythical"
        and rarity ~= "legendary" then nil else {startValue:Lerp(Color3.new(1, 1, 1), 0.45), startValue}}
    return v58
end

function v16.Banner(a59)
    --[[
      name: Banner
      line: 117
      upvalues:
        result (ref,  index: 1)
        shared (copy, index: 2)
        v16 (copy, index: 3)
        stubBanner (copy, index: 4)
        color3FromRGB (copy, index: 5)
    ]]
    if type(a59) ~= "string" or a59 == "" then
        a59 = "default"
    end

    if result == nil then
        local cosmetics = shared:FindFirstChild("Cosmetics")

        if cosmetics and cosmetics:IsA("ModuleScript") then
            local success, result2 = pcall(require, cosmetics)

            if not success or type(result2) ~= "table" then
                result = false
            else
                result = result2
            end
        end
    end

    local result3 = result or nil

    if result3 and type(result3.Banner) == "function" then
        local success, result4 = pcall(result3.Banner, a59)

        if success and type(result4) == "table" then
            return result4
        end

        if a59 ~= "default" then
            return v16.Banner("default")
        end
    end

    return stubBanner(a59)
        or {id = "default", name = "TRIBAL", rarity = "common", source = "DEFAULT", image = "BannerDefault", tint = color3FromRGB(58, 40, 28), accent = color3FromRGB(196, 140, 84)}
end

function v16.Title(id: string)
    --[[
      name: Title
      line: 132
      upvalues:
        result (ref,  index: 1)
        shared (copy, index: 2)
        stubTitle (copy, index: 3)
    ]]
    if type(id) ~= "string" or id == "" then
        return nil
    end

    if result == nil then
        local cosmetics = shared:FindFirstChild("Cosmetics")

        if cosmetics and cosmetics:IsA("ModuleScript") then
            local success, result2 = pcall(require, cosmetics)

            if not success or type(result2) ~= "table" then
                result = false
            else
                result = result2
            end
        end
    end

    local result3 = result or nil

    if not result3 or type(result3.Title) ~= "function" then
        return (stubTitle(id))
    end

    local success, result4 = pcall(result3.Title, id)

    if success and type(result4) == "table" then
        return result4
    end

    return nil
end

local v73 = nil

local function rigOf(id)
    --[[
      name: rigOf
      line: 146
      upvalues:
        v73 (ref, index: 1)
    ]]
    if type(id) ~= "string" then
        return nil
    end

    if v73 == nil then
        local fighters = script.Parent:FindFirstChild("Fighters")

        local success, Fighters = pcall(
            function()
                --[[
                  line: 152
                  upvalues:
                    fighters (copy, index: 1)
                ]]
                local fighters2 = fighters
                return require(fighters2)
            end
        )

        if not success or type(Fighters) ~= "table" then
            v73 = false
        else
            v73 = Fighters
        end
    end

    if not v73 or type(v73.Find) ~= "function" then
        return nil
    end

    local success, result = pcall(v73.Find, id)
    if success then
        return result
    end

    return nil
end

local function playerOf(a83)
    --[[
      name: playerOf
      line: 163
      upvalues:
        players (copy, index: 1)
    ]]
    if typeof(a83) == "Instance" and a83:IsA("Player") then
        return a83
    end

    if type(a83) == "table" then
        if typeof(a83.player) == "Instance" then
            return a83.player
        end

        local v84 = tonumber(a83.userId)

        if v84 and 0 < v84 then
            return players:GetPlayerByUserId(v84)
        end
    end

    return nil
end

local function attr(a86, a87: string, key: string)
    --[[
      name: attr
      line: 178
      upvalues:
        playerOf (copy, index: 1)
        rigOf (copy, index: 2)
    ]]
    if type(a86) == "table" and type(a86[key]) == "string" then
        return a86[key]
    elseif const v89 = playerOf(a86) then
        local v90 = v89:GetAttribute(a87)

        if type(v90) ~= "string" then
            return nil
        end

        return v90
    end

    local v91

    if type(a86) ~= "table" then
        v91 = nil
    else
        v91 = rigOf(a86.id)
    end

    if not v91 then
        return nil
    end

    local v92 = v91:GetAttribute(a87)

    if type(v92) ~= "string" then
        return nil
    end

    return v92
end

function v16.BannerOf(a93)
    --[[
      name: BannerOf
      line: 194
      upvalues:
        attr (copy, index: 1)
        v16 (copy, index: 2)
    ]]
    local v94 = attr(a93, "Banner", "banner")

    if v94 and v94 ~= "" then
        return v94
    end

    return v16.DEFAULT_BANNER
end

function v16.TitleOf(a95)
    --[[
      name: TitleOf
      line: 198
      upvalues:
        attr (copy, index: 1)
    ]]
    return attr(a95, "Title", "title") or ""
end

function v16.Bind(a96, a97, callback)
    --[[
      name: Bind
      line: 202
      upvalues:
        v16 (copy, index: 1)
    ]]
    local function fire()
        --[[
          name: fire
          line: 203
          upvalues:
            callback (copy, index: 1)
            v16 (copy, index: 2)
            a97 (copy, index: 3)
        ]]
        callback(v16.BannerOf(a97), v16.TitleOf(a97))
    end

    local v100 = a97:GetAttributeChangedSignal("Banner"):Connect(fire)
    local v101 = a97:GetAttributeChangedSignal("Title"):Connect(fire)

    a96.Destroying:Connect(
        function()
            --[[
              line: 208
              upvalues:
                v100 (copy, index: 1)
                v101 (copy, index: 2)
            ]]
            v100:Disconnect()
            v101:Disconnect()
        end
    )

    callback(v16.BannerOf(a97), v16.TitleOf(a97))
end

local function bannerRank(a103)
    --[[
      name: bannerRank
      line: 220
      upvalues:
        child2 (copy, index: 1)
    ]]
    if tonumber(a103.rank) then
        return (tonumber(a103.rank))
    end

    local from = a103.from

    if type(from) == "table" and from.kind == "ranked" and tonumber(from.rank) then
        return (tonumber(from.rank))
    end

    local id = a103.id
    local v106, v107 = string.match(id, "^(%w+)_(%w+)$")
    if not v106 then
        return nil
    end

    for v108, v109 in child2.LADDER do
        if v109.id == v107 then
            return v108
        end
    end

    return nil
end

local function imageOf(a111)
    --[[
      name: imageOf
      line: 231
      upvalues:
        result (ref,  index: 1)
        shared (copy, index: 2)
        child3 (copy, index: 3)
    ]]
    if result == nil then
        local cosmetics = shared:FindFirstChild("Cosmetics")

        if cosmetics and cosmetics:IsA("ModuleScript") then
            local success, result2 = pcall(require, cosmetics)

            if not success or type(result2) ~= "table" then
                result = false
            else
                result = result2
            end
        end
    end

    local result3 = result or nil

    if result3 and type(result3.BannerImage) == "function" then
        local success, result4 = pcall(result3.BannerImage, a111.id)

        if success and type(result4) == "string" then
            return result4
        end
    end

    local image = a111.image

    if type(image) ~= "string" or image == "" then
        return ""
    end

    if string.find(image, "://", 1, true) then
        return image
    end

    local v119 = child3.Icons or {}
    local v120 = child3.Banners or {}
    local v121 = v120[image] or v119[image] or v120[a111.id]

    if type(v121) ~= "string" then
        return ""
    end

    return v121
end

local function scrimSeq(scrim, strength)
    --[[
      name: scrimSeq
      line: 253
    ]]
    local clampedValue = math.clamp(strength, 0, 1)

    if scrim == "bottom" then
        return NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 1 - (clampedValue * 0.35)), NumberSequenceKeypoint.new(1, 1 - (clampedValue * 0.9))})
    end

    if scrim == "row" then
        return NumberSequence.new({NumberSequenceKeypoint.new(0, 1 - (clampedValue * 0.85)), NumberSequenceKeypoint.new(0.4, 1 - (clampedValue * 0.62)), NumberSequenceKeypoint.new(1, 1 - (clampedValue * 0.8))})
    end

    return NumberSequence.new({NumberSequenceKeypoint.new(0, 1 - (clampedValue * 0.85)), NumberSequenceKeypoint.new(0.55, 1 - (clampedValue * 0.55)), NumberSequenceKeypoint.new(1, 1 - (clampedValue * 0.2))})
end

function v16.Art(options)
    --[[
      name: Art
      line: 277
      upvalues:
        UI (copy, index: 1)
        udim2FromOffset (copy, index: 2)
        v8 (copy, index: 3)
        colors (copy, index: 4)
        scrimSeq (copy, index: 5)
        v16 (copy, index: 6)
        child2 (copy, index: 7)
        imageOf (copy, index: 8)
    ]]
    local rotation
    local zIndex = options.ZIndex or 1
    local corner = options.Corner
    local newUi = UI.new
    local v131 = {BorderSizePixel = 0, ClipsDescendants = true, Name = options.Name or "BannerArt"}
    local v132 = options.Size or UDim2.fromScale(1, 1)
    v131.Size = v132
    local v133 = options.Position or UDim2.new()
    v131.Position = v133
    v131.AnchorPoint = options.AnchorPoint or Vector2.zero
    v131.BackgroundColor3 = Color3.new(1, 1, 1)
    v131.ZIndex = zIndex
    v131.Parent = options.Parent
    local ui = newUi("Frame", v131)

    if corner then
        UI.new("UICorner", {CornerRadius = corner, Parent = ui})
    end

    local v135 = UI.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0)
    v135.Parent = ui
    local v136 = UI.Image(UI.Assets.Icons.Glow, {Name = "Light", ImageTransparency = 0.7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.82, 0.4), Size = UDim2.fromScale(0.9, 1.8), ScaleType = Enum.ScaleType.Stretch, ZIndex = zIndex, Parent = ui})
    local ui2 = UI.new("ImageLabel", {Name = "Trim", BackgroundTransparency = 1, ImageTransparency = 0.8, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, 0), Size = UDim2.new(1, -24, 0, 14), Image = UI.Assets.Icons.Teeth
        or "", ScaleType = Enum.ScaleType.Tile, TileSize = udim2FromOffset(56, 14), ZIndex = zIndex, Parent = ui})
    local v138 = v8.Emblem(1, 64, {Name = "Mark", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.84, 0.5), ZIndex = zIndex, Parent = ui})
    v138.Size = UDim2.fromScale(0.9, 0.9)
    v138.SizeConstraint = Enum.SizeConstraint.RelativeYY
    local parent = UI.new("ImageLabel", {Name = "Image", BackgroundTransparency = 1, Image = "", Visible = false, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, ZIndex = zIndex, Parent = ui})
    local scrim = options.Scrim or "left"
    local newUi2 = UI.new
    local v142 = {Name = "Scrim", BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void}
    v142.Visible = scrim ~= "none"
    v142.ZIndex = zIndex
    v142.Parent = ui
    local parent2 = newUi2("Frame", v142)
    local newUi3 = UI.new
    local v145 = {}

    if scrim ~= "bottom" then
        rotation = 0
    else
        rotation = 90
    end

    v145.Rotation = rotation
    v145.Transparency = scrimSeq(scrim, (options.Strength or 0.8))
    v145.Parent = parent2
    local scrim2 = newUi3("UIGradient", v145)
    local number = tonumber(options.Focus)

    local function fitRect()
        --[[
          name: fitRect
          line: 311
          upvalues:
            number (copy, index: 1)
            ui (copy, index: 2)
            parent (copy, index: 3)
        ]]
        if not number then
            return
        end

        local absoluteSize = ui.AbsoluteSize

        if absoluteSize.X < 1 or absoluteSize.Y < 1 then
            return
        end

        local v150 = absoluteSize.X / absoluteSize.Y
        local x = 1024
        local y = 320

        if not (v150 < 3.2) then
            y = math.floor(1024 / v150)
        else
            x = math.floor(320 * v150)
        end

        local x2 = math.clamp(math.floor((number * 1024) - (x / 2)), 0, 1024 - x)
        parent.ImageRectSize = Vector2.new(x, y)
        parent.ImageRectOffset = Vector2.new(x2, (math.floor((320 - y) / 2)))
    end

    if number then
        parent.ScaleType = Enum.ScaleType.Stretch
        ui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitRect)
    end

    if corner then
        UI.new("UICorner", {CornerRadius = corner, Parent = parent2})
        UI.new("UICorner", {CornerRadius = corner, Parent = parent})
    end

    local v154 = {
        Id = "",
        Frame = ui,
        Scrim = scrim2,
        Set = (function(a155, a156)
            --[[
              name: Set
              line: 339
              upvalues:
                v16 (copy, index: 1)
                ui (copy, index: 2)
                v135 (copy, index: 3)
                colors (copy, index: 4)
                v136 (copy, index: 5)
                ui2 (copy, index: 6)
                child2 (copy, index: 7)
                v138 (copy, index: 8)
                v8 (copy, index: 9)
                imageOf (copy, index: 10)
                parent (copy, index: 11)
                fitRect (copy, index: 12)
            ]]
            local v157
            local v158 = v16.Banner(a156)
            if not v158 then
                return
            end

            a155.Id = v158.id
            ui:SetAttribute("Banner", v158.id)
            v135.Color = ColorSequence.new(v158.tint:Lerp(v158.accent, 0.18), v158.tint:Lerp(colors.Void, 0.45))
            v136.ImageColor3 = v158.accent
            ui2.ImageColor3 = v158.accent:Lerp(Color3.new(1, 1, 1), 0.2)

            if tonumber(v158.rank) then
                v157 = tonumber(v158.rank)
            else
                local from = v158.from

                if type(from) ~= "table" or from.kind ~= "ranked" or not tonumber(from.rank) then
                    local id = v158.id
                    local v161, v162 = string.match(id, "^(%w+)_(%w+)$")

                    if v161 then
                        v157 = nil

                        for v163, v164 in child2.LADDER do
                            if v164.id == v162 then
                                v157 = v163
                                break
                            end
                        end
                    else
                        v157 = nil
                    end
                else
                    v157 = tonumber(from.rank)
                end
            end

            local visible = v157 ~= nil
            v138.Visible = visible

            if v157 then
                v8.SetEmblem(v138, v157)

                for _, descendant in v138:GetDescendants() do
                    if descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = 0.55
                    end
                end
            end

            local image = imageOf(v158)
            parent.Image = image
            local visible2 = image ~= ""
            parent.Visible = visible2
            fitRect()
        end)
    }
    v154:Set(options.Banner)

    return v154
end

local function spaced(text)
    --[[
      name: spaced
      line: 372
    ]]
    local parts = {}

    for v173 in string.gmatch(string.upper(text), "%S+") do
        local parts2 = {}

        for _, v176 in utf8.codes(v173) do
            table.insert(parts2, utf8.char(v176))
        end

        table.insert(parts, table.concat(parts2, " "))
    end

    return table.concat(parts, "   ")
end

function v16.TitleLabel(a177)
    --[[
      name: TitleLabel
      line: 384
      upvalues:
        fonts (copy, index: 1)
        UI (copy, index: 2)
        colors (copy, index: 3)
    ]]
    local values = table.clone(a177)
    values.Name = values.Name or "Title"
    values.Text = ""
    values.AutoLocalize = false
    values.FontFace = values.FontFace or fonts.Heavy
    values.TextSize = values.TextSize or 12
    values.TextXAlignment = values.TextXAlignment or Enum.TextXAlignment.Left
    values.TextTruncate = Enum.TextTruncate.AtEnd
    values.TextWrapped = false
    values.BackgroundTransparency = 1
    values.Visible = false
    local parent = UI.new("TextLabel", values)
    UI.TextStroke(colors.Void, 1.2, 0.35).Parent = parent
    local ui = UI.new("UITextSizeConstraint", {Name = "TitleSize", MaxTextSize = parent.TextSize, MinTextSize = math.min(8, parent.TextSize), Parent = parent})

    local function mode()
        --[[
          name: mode
          line: 399
          upvalues:
            parent (copy, index: 1)
            ui (copy, index: 2)
        ]]
        parent.TextScaled = parent.AutomaticSize == Enum.AutomaticSize.None
        ui.MaxTextSize = math.max(1, (math.floor(parent.TextSize)))
        ui.MinTextSize = math.min(8, ui.MaxTextSize)
    end

    parent.TextScaled = parent.AutomaticSize == Enum.AutomaticSize.None
    ui.MaxTextSize = math.max(1, (math.floor(parent.TextSize)))
    ui.MinTextSize = math.min(8, ui.MaxTextSize)
    parent:GetPropertyChangedSignal("TextSize"):Connect(mode)
    parent:GetPropertyChangedSignal("AutomaticSize"):Connect(mode)

    return parent
end

function v16.SetTitle(title, a183)
    --[[
      name: SetTitle
      line: 411
      upvalues:
        v16 (copy, index: 1)
        spaced (copy, index: 2)
        UI (copy, index: 3)
    ]]
    local v184 = v16.Title(a183)
    local v185 = title:FindFirstChild("TitleGradient")

    if not v184 or v184.text == "" then
        title.Visible = false
        title.Text = ""
        title:SetAttribute("TitleId", "")

        return
    end

    local titleId = title:GetAttribute("TitleId")

    if titleId == v184.id and title.Visible then
        return
    end

    title:SetAttribute("TitleId", v184.id)
    title.Text = spaced(v184.text)
    title.Visible = true
    local gradient = v184.gradient

    if type(gradient) == "table" and gradient[1] and gradient[2] then
        title.TextColor3 = Color3.new(1, 1, 1)
        v185 = v185 or UI.new("UIGradient", {Name = "TitleGradient", Parent = title})
        v185.Color = ColorSequence.new(gradient[1], gradient[2])

        return
    end

    title.TextColor3 = v184.color

    if v185 then
        v185:Destroy()
    end
end

local v188 = {lobby = {w = 360, h = 112}, vs = {w = 180, h = 250}, row = {w = 420, h = 56}}
local v189 = setmetatable({}, {__mode = "k"})

local function dataOf(a191)
    --[[
      name: dataOf
      line: 450
      upvalues:
        playerOf (copy, index: 1)
        v16 (copy, index: 2)
    ]]
    local v192
    local v193
    local player = playerOf(a191)
    local v195 = {}

    if type(a191) == "table" then
        for v196, v197 in a191 do
            v195[v196] = v197
        end
    end

    if player then
        v195.player = player
        v195.name = v195.name or player.DisplayName
        v195.userId = v195.userId or player.UserId
        local v198 = v195.id or "p" .. tostring(player.UserId)
        v195.id = v198

        if v195.trophies == nil then
            v195.trophies = tonumber(player:GetAttribute("Trophies"))
        end
    end

    local bannerOf = v16.BannerOf

    if not player or type(a191) == "table" then
        v192, v192 = v195, v16
    else
        v192, v192 = player, v16
    end

    v195.banner = bannerOf(v192)
    local titleOf = v192.TitleOf

    if not player or type(a191) == "table" then
        v193 = v195
    else
        v193 = player
    end

    v195.title = titleOf(v193)

    return v195
end

local function layoutCard(a202)
    --[[
      name: layoutCard
      line: 472
      upvalues:
        UI (copy, index: 1)
        udim2FromOffset (copy, index: 2)
    ]]
    local v203
    local frame = a202.frame
    local v205 = frame.AbsoluteSize.X / math.max(UI.Scale or 1, 0.01)
    local v206 = frame.AbsoluteSize.Y / math.max(UI.Scale or 1, 0.01)

    if v205 < 1 then
        v205 = frame.Size.X.Offset
        v206 = frame.Size.Y.Offset
    end

    local form = a202.form

    if form == "vs" then
        local flooredValue = math.floor((math.min(v205 * 0.62, v206 * 0.5)))
        a202.avatar.AnchorPoint = Vector2.new(0.5, 0)
        a202.avatar.Position = UDim2.new(0.5, 0, 0, (math.floor(v206 * 0.08)))
        a202.avatar.Size = udim2FromOffset(flooredValue, flooredValue)
        local v209 = math.floor(v206 * 0.08) + flooredValue + 8
        a202.name.TextXAlignment = Enum.TextXAlignment.Center
        a202.name.Position = udim2FromOffset(8, v209)
        a202.name.Size = UDim2.new(1, -16, 0, 24)
        a202.name.TextSize = 20
        a202.title.TextXAlignment = Enum.TextXAlignment.Center
        a202.title.Position = udim2FromOffset(8, v209 + 25)
        a202.title.Size = UDim2.new(1, -16, 0, 14)
        a202.title.TextSize = 12
        a202.rank.AnchorPoint = Vector2.new(0.5, 1)
        a202.rank.Position = UDim2.new(0.5, 0, 1, -10)

        return
    end

    local v210 = form == "row"
    local v211 = v210 and 6 or 12
    local v212 = v206 - v211 * 2
    a202.avatar.AnchorPoint = Vector2.new(0, 0.5)
    a202.avatar.Position = UDim2.new(0, v211, 0.5, 0)
    a202.avatar.Size = udim2FromOffset(v212, v212)
    local v213 = v211 + v212
    local v214 = v210 and 10 or 14
    local v215 = v213 + v214
    local textSize = v210 and 18 or 24
    local textSize2 = v210 and 11 or 13
    local visible = a202.title.Visible
    local v219 = textSize + 2
    local v220 = if visible then textSize2 + 4 else 0
    local v221 = v219 + v220
    local v222 = v210 and 0 or 26
    local v223 = v221 + v222
    local flooredValue = math.floor((v206 - v223) / 2)
    a202.name.TextXAlignment = Enum.TextXAlignment.Left
    a202.name.Position = udim2FromOffset(v215, flooredValue)
    local name = a202.name
    local newUDim2 = UDim2.new
    local v227 = -v215

    if v210 then
        v203 = 90
    else
        v203 = 12
    end

    name.Size = newUDim2(1, v227 - v203, 0, textSize + 2)
    a202.name.TextSize = textSize
    a202.title.TextXAlignment = Enum.TextXAlignment.Left
    a202.title.Position = udim2FromOffset(v215 + 1, (flooredValue + textSize) + 3)
    local title = a202.title
    local newUDim22 = UDim2.new
    local v230 = -v215
    local v231 = v210 and 90 or 12
    title.Size = newUDim22(1, v230 - v231, 0, textSize2 + 2)
    a202.title.TextSize = textSize2

    if v210 then
        a202.rank.AnchorPoint = Vector2.new(1, 0.5)
        a202.rank.Position = UDim2.new(1, -10, 0.5, 0)

        return
    end

    a202.rank.AnchorPoint = Vector2.new(0, 0)
    a202.rank.Position = udim2FromOffset(v215, (flooredValue + v223) - 24)
end

function v16.Update(key, a233)
    --[[
      name: Update
      line: 526
      upvalues:
        v189 (copy, index: 1)
        dataOf (copy, index: 2)
        v16 (copy, index: 3)
        child2 (copy, index: 4)
        v8 (copy, index: 5)
        layoutCard (copy, index: 6)
    ]]
    local v234 = v189[key]
    if not v234 then
        return
    end

    local data = dataOf(a233)
    v234.data = data
    v234.art:Set(data.banner)
    v234.name.Text = tostring((data.name or "?"))
    v16.SetTitle(v234.title, data.title)

    if not pcall(
        function()
            --[[
              line: 537
              upvalues:
                v234 (copy, index: 1)
                data (copy, index: 2)
            ]]
            local Portraits = require(script.Parent:WaitForChild("Portraits"))
            Portraits.Apply(v234.avatar, {id = data.id, userId = data.userId, name = data.name}, 150)
        end
    ) then
        local image
        local number = tonumber(data.userId)
        local avatar = v234.avatar

        if not number or not (0 < number) then
            image = ""
        else
            image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", number)
        end

        avatar.Image = image
    end

    local number = tonumber(data.trophies)
    local v241 = tonumber(data.rank) or (if number then child2.RankOf(number) else nil)
    v234.rank.Visible = v241 ~= nil

    if v241 then
        if number then
            v234.setRank(number)
        elseif v234.rankEmblem then
            v8.SetEmblem(v234.rankEmblem, v241)
        end

        for _, child in v234.rank:GetChildren() do
            if child:IsA("GuiObject") then
                if child == v234.rankEmblem then
                    continue
                end

                child.Visible = number ~= nil
            end
        end
    end

    layoutCard(v234)
end

function v16.new(options)
    --[[
      name: new
      line: 564
      upvalues:
        v188 (copy, index: 1)
        udim2FromOffset (copy, index: 2)
        UI (copy, index: 3)
        v16 (copy, index: 4)
        colors (copy, index: 5)
        Theme (copy, index: 6)
        fonts (copy, index: 7)
        v8 (copy, index: 8)
        v189 (copy, index: 9)
        layoutCard (copy, index: 10)
        playerOf (copy, index: 11)
    ]]
    local v245
    local v246
    local scrim
    local v248

    if type(options.Size) ~= "string" then
        v245 = options.Form or "lobby"
    else
        v245 = options.Size
    end

    local v249 = v188[v245] or v188.lobby

    if typeof(options.Size) ~= "UDim2" then
        v246 = udim2FromOffset(v249.w, v249.h)
    else
        v246 = options.Size
    end

    local zIndex = options.ZIndex or 1
    local corner = if v245 == "row" then UDim.new(0, 10) else UDim.new(0, 14)
    local newUi = UI.new
    local v253 = {BackgroundTransparency = 1, Name = options.Name or "PlayerCard", Size = v246}
    local v254 = options.Position or UDim2.new()
    v253.Position = v254
    v253.AnchorPoint = options.AnchorPoint or Vector2.zero
    v253.LayoutOrder = options.LayoutOrder or 0
    v253.ZIndex = zIndex
    v253.Parent = options.Parent
    local ui = newUi("Frame", v253)
    local art = v16.Art
    local v257 = {Parent = ui, Corner = corner}

    if v245 ~= "vs" then
        scrim = "left"
    else
        scrim = "bottom"
    end

    v257.Scrim = scrim

    if v245 ~= "row" then
        v248 = 0.85
        v248 = UI
    else
        v248 = 0.75
        v248 = UI
    end

    v257.Strength = v248
    v257.ZIndex = zIndex
    local art2 = art(v257)
    v248.Stroke(colors.Stroke, 1.5, 0.82).Parent = art2.Frame
    local v259 = v248.new("ImageLabel", {Name = "Avatar", BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, ScaleType = Enum.ScaleType.Crop, ZIndex = zIndex + 1, (v248.Corner(Theme.Radius.Pill)), Parent = ui})
    v248.Stroke(colors.Stroke, 1.5, 0.7).Parent = v259
    local v260 = v248.new("TextLabel", {Name = "PlayerName", AutoLocalize = false, Text = "", TextSize = 22, FontFace = fonts.Heavy, TextColor3 = colors.Text, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = zIndex + 2, Parent = ui})
    v248.TextStroke(colors.Void, 1.5, 0.35).Parent = v260
    local title = v16.TitleLabel({ZIndex = zIndex + 2, Parent = ui})
    local chip = v8.Chip
    local v263 = v245 ~= "row" and 24 or 26
    local rank, setRank = chip(0, v263, {Name = "Rank", ZIndex = zIndex + 2, Parent = ui})
    local v266 = {frame = ui, form = v245, art = art2, avatar = v259, name = v260, title = title, rank = rank, setRank = setRank, rankEmblem = rank:FindFirstChildWhichIsA("Frame")}
    v189[ui] = v266
    title:GetPropertyChangedSignal("Visible"):Connect(
        function()
            --[[
              line: 591
              upvalues:
                layoutCard (copy, index: 1)
                v266 (copy, index: 2)
            ]]
            layoutCard(v266)
        end
    )
    ui:GetPropertyChangedSignal("AbsoluteSize"):Connect(
        function()
            --[[
              line: 594
              upvalues:
                layoutCard (copy, index: 1)
                v266 (copy, index: 2)
            ]]
            layoutCard(v266)
        end
    )
    local v267 = options.Player or options.Data
    v16.Update(ui, v267)

    if const v268 = playerOf(v267) then
        local function again()
            --[[
              name: again
              line: 601
              upvalues:
                v189 (copy, index: 1)
                ui (copy, index: 2)
                v16 (copy, index: 3)
                v267 (copy, index: 4)
            ]]
            if v189[ui] then
                v16.Update(ui, v267)
            end
        end

        local v270 = v268:GetAttributeChangedSignal("Banner"):Connect(again)
        local v271 = v268:GetAttributeChangedSignal("Title"):Connect(again)
        local v272 = v268:GetAttributeChangedSignal("Trophies"):Connect(again)

        ui.Destroying:Connect(
            function()
                --[[
                  line: 609
                  upvalues:
                    v270 (copy, index: 1)
                    v271 (copy, index: 2)
                    v272 (copy, index: 3)
                ]]
                v270:Disconnect()
                v271:Disconnect()
                v272:Disconnect()
            end
        )
    end

    return ui
end

return v16