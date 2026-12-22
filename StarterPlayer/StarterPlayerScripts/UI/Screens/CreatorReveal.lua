local guiService = game:GetService("GuiService")
local tweenService = game:GetService("TweenService")
local contentProvider = game:GetService("ContentProvider")
local CrateModel = require(script.Parent.Parent:WaitForChild("CrateModel"))
local CreatorAvatar = require(script.Parent.Parent:WaitForChild("CreatorAvatar"))
local CreatorMoves = require(script.Parent.Parent:WaitForChild("CreatorMoves"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local Sfx = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Sfx"))
local v9 = {}
local color3FromRGB = Color3.fromRGB
local color3 = color3FromRGB(35, 167, 199)
local color32 = color3FromRGB(166, 226, 236)
local color33 = color3FromRGB(0, 98, 143)
local v14 = {"Skin/TanqrThunderbird_Boom", "Skin/TanqrFire_Thunder", "Skin/TanqrFire_Arc", "Skin/TanqrFire_Crack", "Skin/TanqrStrike", "Skin/TanqrXray", "Skin/TanqrZap", "Katana_Draw", "Katana_Swing", "UI/Card_Whoosh", "UI/Card_Reveal", "UI/Drop_Open_Burst", "UI/Drop_Land", "UI/Drop_Rattle", "UI/Drop_Open_Golden", "UI/NewItem_Fanfare", "Impact_Wood"}
local v15 = {}
local v16 = {}
local v17 = false
local finish = nil

local function sfx(a20: string, a21: number, a22: number)
    --[[
      name: sfx
      line: 51
      upvalues:
        Sfx (copy, index: 1)
    ]]
    pcall(Sfx.Play, a20, nil, {group = "UI", volume = a21 or 1, pitch = a22 or 1})
end

local function tween(instance: Instance, a25: number?, propertyTable, a27, a28, a29)
    --[[
      name: tween
      line: 55
      upvalues:
        tweenService (copy, index: 1)
    ]]
    local newTweenInfo = TweenInfo.new
    local v31 = a27 or Enum.EasingStyle.Quad
    local v32 = a28 or Enum.EasingDirection.Out
    local tween = tweenService:Create(instance, newTweenInfo(a25, v31, v32, 0, false, (a29 or 0)), propertyTable)
    tween:Play()

    return tween
end

function v9.Preload(a34, text: string)
    --[[
      name: Preload
      line: 61
      upvalues:
        v15 (copy, index: 1)
        v16 (copy, index: 2)
        CreatorAvatar (copy, index: 3)
        CrateModel (copy, index: 4)
        contentProvider (copy, index: 5)
        Sfx (copy, index: 6)
        v14 (copy, index: 7)
    ]]
    local v36 = a34.Skins.Data.Crate(text)

    if v15[text] or not v36 then
        return
    end

    v15[text] = true
    local v37 = 0

    local function job(a39)
        --[[
          name: job
          line: 68
          upvalues:
            v37 (ref,  index: 1)
            v16 (copy, index: 2)
            text (copy, index: 3)
        ]]
        v37 += 1

        task.spawn(
            function()
                --[[
                  line: 70
                  upvalues:
                    a39 (copy, index: 1)
                    v37 (ref,  index: 2)
                    v16 (copy, index: 3)
                    text (copy, index: 4)
                ]]
                pcall(a39)
                v37 -= 1

                if v37 == 0 then
                    v16[text] = true
                end
            end
        )
    end

    v37 = 1

    local v40 = function()
        --[[
          line: 79
          upvalues:
            CreatorAvatar (copy, index: 1)
            v36 (copy, index: 2)
        ]]
        CreatorAvatar.Preload(v36.creatorUserId, v36.creatorWeapon)
    end

    v37 += 1

    task.spawn(
        function()
            --[[
              line: 70
              upvalues:
                v40 (copy, index: 1)
                v37 (ref,  index: 2)
                v16 (copy, index: 3)
                text (copy, index: 4)
            ]]
            pcall(v40)
            v37 -= 1

            if v37 == 0 then
                v16[text] = true
            end
        end
    )

    local v41 = function()
        --[[
          line: 82
          upvalues:
            CrateModel (copy, index: 1)
            text (copy, index: 2)
        ]]
        CrateModel.Preload(text)
    end

    v37 += 1

    task.spawn(
        function()
            --[[
              line: 70
              upvalues:
                v41 (copy, index: 1)
                v37 (ref,  index: 2)
                v16 (copy, index: 3)
                text (copy, index: 4)
            ]]
            pcall(v41)
            v37 -= 1

            if v37 == 0 then
                v16[text] = true
            end
        end
    )

    local v42 = function()
        --[[
          line: 85
          upvalues:
            a34 (copy, index: 1)
            text (copy, index: 2)
            contentProvider (copy, index: 3)
        ]]
        local assets = a34.UI.Assets
        local season = assets.Season
        local v45 = "Crate" .. string.upper((string.sub(text, 1, 1))) .. string.sub(text, 2)
        local contentIdList = {}

        for _, v48 in {assets.Icons.Glow, assets.Fx.Vignette, assets.Fx.Rays, assets.Fx.RaysThin, assets.Fx.Shard, assets.Fx.Spark, assets.Fx.Sparkle, assets.Fx.Dust, assets.Fx.Beam, season[v45]
            or "", season[v45 .. "Open"] or ""} do
            if v48 ~= "" then
                table.insert(contentIdList, v48)
            end
        end

        contentProvider:PreloadAsync(contentIdList)
    end

    v37 += 1

    task.spawn(
        function()
            --[[
              line: 70
              upvalues:
                v42 (copy, index: 1)
                v37 (ref,  index: 2)
                v16 (copy, index: 3)
                text (copy, index: 4)
            ]]
            pcall(v42)
            v37 -= 1

            if v37 == 0 then
                v16[text] = true
            end
        end
    )

    for _, skin in v36.skins do
        if const v51 = a34.Skins.Data.Get(skin) then
            local v52 = function()
                --[[
                  line: 100
                  upvalues:
                    a34 (copy, index: 1)
                    v51 (copy, index: 2)
                    skin (copy, index: 3)
                ]]
                for _ = 1, 10 do
                    if a34.WeaponIcon.Preload(v51.weapon, skin, 20) then
                        break
                    end

                    task.wait(1)
                end
            end

            v37 += 1

            task.spawn(
                function()
                    --[[
                      line: 70
                      upvalues:
                        v52 (copy, index: 1)
                        v37 (ref,  index: 2)
                        v16 (copy, index: 3)
                        text (copy, index: 4)
                    ]]
                    pcall(v52)
                    v37 -= 1

                    if v37 == 0 then
                        v16[text] = true
                    end
                end
            )
        end
    end

    Sfx.Preload(v14)
    v37 -= 1

    if v37 == 0 then
        v16[text] = true
    end
end

function v9.Play(a54, text: string, callback)
    --[[
      name: Play
      line: 118
      upvalues:
        v17 (ref,  index: 1)
        v9 (copy, index: 2)
        color33 (copy, index: 3)
        color32 (copy, index: 4)
        color3 (copy, index: 5)
        CrateModel (copy, index: 6)
        Fx (copy, index: 7)
        CreatorAvatar (copy, index: 8)
        CreatorMoves (copy, index: 9)
        v16 (copy, index: 10)
        tweenService (copy, index: 11)
        finish (ref,  index: 12)
        Sfx (copy, index: 13)
        sfx (copy, index: 14)
        guiService (copy, index: 15)
    ]]
    local v57
    local textSize
    local v59
    local v60

    if v17 then
        return false
    end

    local ui = a54.UI
    local theme = a54.Theme
    local skins = a54.Skins
    local weaponIcon = a54.WeaponIcon
    local data = skins.Data
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local v69 = data.Crate(text)
    if not v69 then
        return false
    end

    v17 = true
    local v70 = skins.CrateLook(text)
    local values = table.clone(v69.skins)

    table.sort(
        values,
        function(left, right)
            --[[
              line: 135
              upvalues:
                data (copy, index: 1)
            ]]
            local v74 = data.Get(left)
            local v75 = data.Get(right)
            local rank = data.Rarity(v74.rarity).rank
            local rank2 = data.Rarity(v75.rarity).rank

            if rank ~= rank2 then
                return rank < rank2
            end

            return v74.name < v75.name
        end
    )

    v9.Preload(a54, text)
    local v78, parent = ui.Screen("TR_CreatorReveal", 40, a54.PlayerGui, {fullBleed = true})
    local v80 = ui.CanvasSize()
    local x = v80.X
    local y = v80.Y
    local v83 = y < 520
    local v84 = true
    local instance2 = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = parent})
    ui.new("TextButton", {Name = "Catcher", Text = "", Selectable = false, ZIndex = 1, Size = UDim2.fromScale(1, 1), Parent = parent})
    local instance3 = ui.new("Frame", {Name = "Wash", BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), Parent = parent})
    ui.Gradient(color33:Lerp(colors.Void, 0.55), colors.Void, 90).Parent = instance3
    local parent2 = ui.new("Frame", {Name = "Stage", BackgroundTransparency = 1, ZIndex = 3, Size = UDim2.fromScale(1, 1), Parent = parent})
    local instance4 = ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, ZIndex = 30, Size = UDim2.fromScale(1, 1), BackgroundColor3 = color32, Parent = parent})
    local parent3 = ui.new("Frame", {Name = "Bolts", BackgroundTransparency = 1, ZIndex = 25, Size = UDim2.fromScale(1, 1), Parent = parent})
    local x2 = x * 0.5
    local v91 = y * 0.93
    local vector2 = Vector2.new(x2, y * 0.84)
    local flooredValue = math.floor(y * 0.27)
    local instance5 = ui.Image(ui.Assets.Fx.Vignette, {Name = "Vignette", ImageTransparency = 1, ZIndex = 3, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = colors.Void, Parent = parent2})
    local instance6 = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset(x2, y * 0.55), Size = udim2FromOffset(y * 2.2, y * 2.2), ImageColor3 = color3, Parent = parent2})
    local instance7 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset(x2, y * 0.55), Size = udim2FromOffset(y * 1.7, y * 1.7), ImageColor3 = color32, Parent = parent2})
    local instance8 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset(vector2.X, vector2.Y), Size = udim2FromOffset(flooredValue * 2.6, flooredValue * 2), ImageColor3 = color3, Parent = parent2})
    local instance9 = ui.Image(ui.Assets.Icons.Glow, {Name = "Floor", ImageTransparency = 1, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset(x2, v91), Size = udim2FromOffset(y * 0.9, y * 0.16), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3, Parent = parent2})
    local parent4 = ui.new("Frame", {Name = "Crate", BackgroundTransparency = 1, ZIndex = 10, AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset(vector2.X, vector2.Y), Size = udim2FromOffset(flooredValue, flooredValue), Parent = parent2})
    local season = ui.Assets.Season
    local v101 = "Crate" .. string.upper((string.sub(text, 1, 1))) .. string.sub(text, 2)
    local crateModel = CrateModel.new(parent4, text, {zIndex = 10, color = color3:Lerp(color32, 0.35)})
    local v103 = ui.Image

    if crateModel then
        v57 = ""
    else
        v57 = season[v101] or ""
    end

    local v104 = {Name = "Art", ImageTransparency = 1, ZIndex = 10, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Visible = crateModel == nil, Parent = parent4}
    v103 = v103(v57, v104)
    local instance10 = Instance.new("UIScale")
    instance10.Parent = parent4
    local ui2 = ui.new("Frame", {Name = "Fx", BackgroundTransparency = 1, ZIndex = 12, Position = udim2FromOffset(vector2.X, vector2.Y), Size = udim2FromOffset(0, 0), Parent = parent2})
    local v107 = Fx.Pool(ui2, 90, 12)
    local textSize2 = math.floor((math.clamp(y * 0.085, 34, 84)))
    local v109 = ui.new
    local v110 = {Name = "Kicker", AutoLocalize = false, BackgroundTransparency = 1, Text = "A SIGNATURE CRATE", TextTransparency = 1, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0), Position = udim2FromOffset(x2, y * 0.03), Size = udim2FromOffset(x * 0.6, 22), FontFace = fonts.Heavy}

    if v83 then
        textSize = 13
    else
        textSize = 18
    end

    v110.TextSize = textSize
    v110.TextColor3 = color32
    v110.Parent = parent2
    v109 = v109("TextLabel", v110)
    local v111 = ui.new
    local v112 = {Name = "Title", AutoLocalize = false, BackgroundTransparency = 1, TextTransparency = 1, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0)}
    local v113 = y * 0.03
    local v114 = v83 and 16 or 22
    v112.Position = udim2FromOffset(x2, v113 + v114)
    v112.Size = udim2FromOffset(x * 0.8, textSize2 + 4)
    v112.Text = v70.name
    v112.FontFace = fonts.Display
    v112.TextSize = textSize2
    v112.TextColor3 = colors.Text
    v112.Parent = parent2
    v111 = v111("TextLabel", v112)
    local instance11 = ui.TextStroke(colors.Void, 2, 1)
    instance11.Parent = v111

    local instance12 = Instance.new("UIScale")
    instance12.Parent = v111
    local v117 = v83 and 0.54 or 0.5
    local flooredValue2 = math.floor(y * v117)
    local flooredValue3 = math.floor(flooredValue2 / 0.62)
    local creatorAvatar = CreatorAvatar.new(parent2, {zIndex = 6, yaw = -25, fill = 0.62, feet = true, userId = v69.creatorUserId, weapon = v69.creatorWeapon, moves = CreatorMoves})
    creatorAvatar.Frame.AnchorPoint = Vector2.new(0.5, 1)
    creatorAvatar.Frame.Size = udim2FromOffset(math.floor(flooredValue3 * 1.6), flooredValue3)
    local v121 = v91 - y * 0.01
    creatorAvatar.Frame.Position = udim2FromOffset(x2, v121)
    local instance13 = Instance.new("UIScale")
    instance13.Parent = creatorAvatar.Frame
    creatorAvatar:Silhouette(true)
    local v123 = {common = 0.12, rare = 0.13, legendary = 0.15, mythical = 0.19}

    if v83 then
        v59 = 0.43
    else
        v59 = 0.4
    end

    local v124 = x * v59
    local v125 = y * 0.4
    local v126 = y * 0.62
    local v127 = {{0, 0}}
    local total = 0
    local vector22 = Vector2.new(x2 + (v124 * -0.9945218953682733), v126 + (v125 * -0.1045284632676535))

    for index = 1, 240 do
        local v131 = (index * 2.9321531433504737) / 240 + 3.246312408709453
        local vector23 = Vector2.new(x2 + (v124 * math.cos(v131)), v126 + (v125 * math.sin(v131)))
        total += (vector23 - vector22).Magnitude
        table.insert(v127, {v131, total})
        vector22 = vector23
    end

    local size = #values
    local values2 = table.create(size, "")
    local v135 = 1
    local writeIndex, writeIndex2 = size, v135

    for v138, value in values do
        if v138 % 2 == 1 then
            values2[writeIndex2] = value
            writeIndex2 += 1
        else
            values2[writeIndex] = value
            writeIndex -= 1
        end
    end

    local v140 = {}
    local v141 = 0
    v60 = v141

    for v142, value in values2 do
        v140[v142] = y * (v123[data.Get(value).rarity] or 0.12)
        v60 += v140[v142]
    end

    local v144 = {}
    local v145 = 0
    local v146 = v145

    for v147, value in values2 do
        v146 += v140[v147] / 2
        v144[value] = {
            at = (function(a149)
                --[[
                  name: pointAt
                  line: 220
                  upvalues:
                    v127 (copy, index: 1)
                    x2 (copy, index: 2)
                    v124 (copy, index: 3)
                    v126 (copy, index: 4)
                    v125 (copy, index: 5)
                ]]
                for index = 2, #v127 do
                    if a149 <= v127[index][2] then
                        local v151 = v127[index - 1]
                        local v152 = v127[index]
                        local v153 = (a149 - v151[2]) / math.max(0.001, v152[2] - v151[2])
                        local v154 = v151[1] + (v152[1] - v151[1]) * v153

                        return Vector2.new(x2 + (v124 * math.cos(v154)), v126 + (v125 * math.sin(v154)))
                    end
                end

                return Vector2.new(x2 + (v124 * 0.9945218953682733), v126 + (v125 * -0.10452846326765342))
            end)((v146 / v60) * total),
            size = v140[v147]
        }
        v146 += v140[v147] / 2
    end

    local parent5 = ui.new("Frame", {Name = "Warm", BackgroundTransparency = 1, ZIndex = 0, Size = UDim2.fromScale(1, 1), Parent = parent})
    local instances = {}
    local v157 = {}

    for _, value in values do
        local v160 = v144[value]
        local flooredValue4 = math.floor(v160.size)
        local parent6 = ui.new("Frame", {BackgroundTransparency = 1, ZIndex = 11, Name = value, AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset(v160.at.X, v160.at.Y), Size = udim2FromOffset(flooredValue4, flooredValue4), Parent = parent5})
        local ui3 = ui.new("Frame", {Name = "Icon", BackgroundTransparency = 1, ZIndex = 11, Size = UDim2.fromScale(1, 1), Parent = parent6})
        weaponIcon.Set(ui3, data.Get(value).weapon, {glow = false, outline = false, transparency = 0.985, skin = value})
        instances[value] = parent6
        v157[value] = ui3
    end

    local function ready()
        --[[
          name: ready
          line: 273
          upvalues:
            v16 (copy, index: 1)
            text (copy, index: 2)
            creatorAvatar (copy, index: 3)
            v157 (copy, index: 4)
        ]]
        if not v16[text] or not creatorAvatar.Loaded then
            return false
        end

        for _, v166 in v157 do
            local weaponIcon = v166:FindFirstChild("WeaponIcon")

            if weaponIcon and weaponIcon:IsA("ViewportFrame") then
                continue
            end

            return false
        end

        return true
    end

    local function wait(a169: number?)
        --[[
          name: wait
          line: 286
          upvalues:
            v84 (ref, index: 1)
        ]]
        task.wait(a169)
        return v84
    end

    local function strike(a171, a172, a173, a174)
        --[[
          name: strike
          line: 291
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            color3 (copy, index: 3)
            color32 (copy, index: 4)
            parent3 (copy, index: 5)
        ]]
        task.spawn(
            function()
                --[[
                  line: 292
                  upvalues:
                    a174 (copy, index: 1)
                    a172 (copy, index: 2)
                    a171 (copy, index: 3)
                    a173 (copy, index: 4)
                    ui (copy, index: 5)
                    udim2FromOffset (copy, index: 6)
                    color3 (copy, index: 7)
                    color32 (copy, index: 8)
                    parent3 (copy, index: 9)
                ]]
                for _ = 1, a174 or 3 do
                    local v176 = {}
                    local v177 = a172 - a171
                    local magnitude = v177.Magnitude
                    local vector2 = Vector2.new(-v177.Y, v177.X) / math.max(magnitude, 1)
                    local v180 = {a171}

                    for index = 1, 10 do
                        table.insert(v180, (a171 + (v177 * (index / 11))) + ((((vector2 * (math.random() - 0.5)) * magnitude) / 11) * 1.2))
                    end

                    table.insert(v180, a172)
                    local v182

                    for index = 1, #v180 - 1 do
                        local v184 = v180[index]
                        local v185 = v180[index + 1]
                        local v186 = v185 - v184
                        v182 = a173 * (1 - (index * 0.4 / #v180))

                        for index2 = 1, 2 do
                            local backgroundColor3
                            local v189 = index2 == 1
                            local newUi = ui.new
                            local v191 = "Frame"
                            local v192 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset((v184.X + v185.X) / 2, (v184.Y + v185.Y) / 2)}
                            local v193 = v186.Magnitude + v182
                            local v194 = if v189 then v182 * 3.4 else v182
                            v192.Size = udim2FromOffset(v193, v194)
                            v192.Rotation = math.deg((math.atan2(v186.Y, v186.X)))

                            if v189 then
                                backgroundColor3 = color3
                            else
                                backgroundColor3 = color32
                            end

                            v192.BackgroundColor3 = backgroundColor3
                            v192.BackgroundTransparency = v189 and 0.5 or 0
                            v192.ZIndex = 25
                            v192[1] = (ui.Corner(UDim.new(1, 0)))
                            v192.Parent = parent3
                            table.insert(v176, (newUi(v191, v192)))
                        end
                    end

                    task.wait(0.05)

                    for _, v196 in v176 do
                        v196:Destroy()
                    end
                end
            end
        )
    end

    local function flashScreen(backgroundTransparency, a199: number?)
        --[[
          name: flashScreen
          line: 331
          upvalues:
            instance4 (copy, index: 1)
            tweenService (copy, index: 2)
        ]]
        instance4.BackgroundTransparency = backgroundTransparency
        local propertyTable = {BackgroundTransparency = 1}
        tweenService:Create(instance4, TweenInfo.new(a199, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable):Play()
    end

    local function shake(a202, a203)
        --[[
          name: shake
          line: 335
          upvalues:
            v84 (ref,  index: 1)
            parent2 (copy, index: 2)
            udim2FromOffset (copy, index: 3)
        ]]
        task.spawn(
            function()
                --[[
                  line: 336
                  upvalues:
                    a203 (copy, index: 1)
                    v84 (ref,  index: 2)
                    parent2 (copy, index: 3)
                    udim2FromOffset (copy, index: 4)
                    a202 (copy, index: 5)
                ]]
                local timestamp = os.clock()

                while os.clock() - timestamp < a203 and v84 do
                    local v205 = 1 - (os.clock() - timestamp) / a203
                    parent2.Position = udim2FromOffset((((math.random() - 0.5) * 2) * a202) * v205, (((math.random() - 0.5) * 2) * a202) * v205)
                    task.wait(0.03)
                end

                parent2.Position = udim2FromOffset(0, 0)
            end
        )
    end

    local v206 = {}
    local hasRun = false

    finish = function(a208)
        --[[
          name: finish
          line: 350
          upvalues:
            hasRun (ref,  index: 1)
            v84 (ref,  index: 2)
            a54 (copy, index: 3)
            parent (copy, index: 4)
            tweenService (copy, index: 5)
            v157 (copy, index: 6)
            weaponIcon (copy, index: 7)
            creatorAvatar (copy, index: 8)
            crateModel (copy, index: 9)
            v107 (copy, index: 10)
            v78 (copy, index: 11)
            v17 (ref,  index: 12)
            finish (ref,  index: 13)
            callback (copy, index: 14)
        ]]
        if hasRun then
            return
        end

        hasRun = true
        v84 = false
        local play = a54.Sounds.Play
        local v210 = a208 and "Click" or "Close"
        play(v210)

        for _, instance in parent:GetDescendants() do
            if instance:IsA("GuiObject") then
                pcall(
                    function()
                        --[[
                          line: 359
                          upvalues:
                            instance (copy, index: 1)
                            tweenService (copy, index: 2)
                        ]]
                        local propertyTable = {}
                        local v214 = instance:IsA("TextLabel") and "TextTransparency"
                            or instance:IsA("TextButton") and "TextTransparency"
                            or instance:IsA("ImageLabel") and "ImageTransparency"
                            or instance:IsA("ViewportFrame") and "ImageTransparency"
                            or "BackgroundTransparency"
                        propertyTable[v214] = 1
                        tweenService:Create(instance, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable):Play()
                    end
                )
            end
        end

        task.delay(
            0.3,
            function()
                --[[
                  line: 364
                  upvalues:
                    v157 (copy, index: 1)
                    weaponIcon (copy, index: 2)
                    creatorAvatar (copy, index: 3)
                    crateModel (copy, index: 4)
                    v107 (copy, index: 5)
                    v78 (copy, index: 6)
                    v17 (ref,  index: 7)
                    finish (ref,  index: 8)
                    callback (copy, index: 9)
                    a208 (copy, index: 10)
                ]]
                for _, v216 in v157 do
                    pcall(weaponIcon.Set, v216, nil)
                end

                creatorAvatar:Destroy()

                if crateModel then
                    crateModel:Destroy()
                end

                v107:Clear()
                v78:Destroy()
                v17 = false
                finish = nil
                callback(a208)
            end
        )
    end

    local function tipAt()
        --[[
          name: tipAt
          line: 382
          upvalues:
            creatorAvatar (copy, index: 1)
            x2 (copy, index: 2)
            flooredValue2 (copy, index: 3)
            v121 (copy, index: 4)
        ]]
        local frame = creatorAvatar.Frame
        local offset = frame.Size.X.Offset
        local offset2 = frame.Size.Y.Offset
        local v221 = frame.Position.X.Offset - offset * frame.AnchorPoint.X
        local v222 = frame.Position.Y.Offset - offset2 * frame.AnchorPoint.Y

        if const v223 = creatorAvatar:Tip() then
            return Vector2.new(v221 + (v223.X * offset), v222 + (v223.Y * offset2))
        end

        return Vector2.new(x2 - (flooredValue2 * 0.2), v121 - (flooredValue2 * 0.8))
    end

    local function slash(a225: number, color, a227: boolean)
        --[[
          name: slash
          line: 393
          upvalues:
            v107 (copy, index: 1)
            tipAt (copy, index: 2)
            vector2 (copy, index: 3)
            color32 (copy, index: 4)
            Sfx (copy, index: 5)
            instance13 (copy, index: 6)
            tweenService (copy, index: 7)
            v84 (ref,  index: 8)
            parent2 (copy, index: 9)
            udim2FromOffset (copy, index: 10)
            instance4 (copy, index: 11)
        ]]
        local speed
        local scale
        local v230
        local v231 = a227 and 26 or 12
        local v232 = {mode = "point", life = 0.5, grav = 380, at = tipAt() - vector2}

        if a227 then
            speed = 520
        else
            speed = 340
        end

        v232.speed = speed
        v232.colors = {color, color32}
        v232.white = color32
        v232.size = a227 and 14 or 11
        v107:Burst(v231, v232)
        local v233 = a227 and 0.8 or 0.45
        local v234 = a227 and 0.85 or 1.05
        pcall(Sfx.Play, "Skin/TanqrFire_Arc", nil, {group = "UI", volume = v233 or 1, pitch = v234 or 1})

        if a227 then
            scale = 1.07
        else
            scale = 1.04
        end

        instance13.Scale = scale
        local propertyTable = {Scale = 1}
        local back = Enum.EasingStyle.Back
        local newTweenInfo = TweenInfo.new
        local easingStyle = back or Enum.EasingStyle.Quad
        tweenService:Create(instance13, newTweenInfo(0.35, easingStyle, Enum.EasingDirection.Out, 0, false, 0), propertyTable):Play()
        local v239 = a227 and 12 or 6
        local v240 = a227 and 0.35 or 0.2

        task.spawn(
            function()
                --[[
                  line: 336
                  upvalues:
                    v240 (copy, index: 1)
                    v84 (ref,  index: 2)
                    parent2 (copy, index: 3)
                    udim2FromOffset (copy, index: 4)
                    v239 (copy, index: 5)
                ]]
                local timestamp = os.clock()

                while os.clock() - timestamp < v240 and v84 do
                    local v242 = 1 - (os.clock() - timestamp) / v240
                    parent2.Position = udim2FromOffset((((math.random() - 0.5) * 2) * v239) * v242, (((math.random() - 0.5) * 2) * v239) * v242)
                    task.wait(0.03)
                end

                parent2.Position = udim2FromOffset(0, 0)
            end
        )

        if a227 then
            v230, v230 = 0.6, tweenService
        else
            v230, v230 = 0.85, tweenService
        end

        instance4.BackgroundTransparency = v230
        local v243 = {BackgroundTransparency = 1}
        v230:Create(instance4, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v243):Play()
    end

    local function swingSound(key, a246, a247)
        --[[
          name: swingSound
          line: 405
          upvalues:
            CreatorMoves (copy, index: 1)
            v84 (ref,  index: 2)
            Sfx (copy, index: 3)
        ]]
        local v248 = CreatorMoves.HIT[key] or 0.46

        task.delay(
            math.max(0, v248 - (0.16 / a246)),
            function()
                --[[
                  line: 407
                  upvalues:
                    v84 (ref,  index: 1)
                    a247 (copy, index: 2)
                    a246 (copy, index: 3)
                    Sfx (copy, index: 4)
                ]]
                if v84 then
                    pcall(Sfx.Play, "Katana_Swing", nil, {group = "UI", volume = a247 or 1, pitch = a246 or 1})
                end
            end
        )
    end

    local function launch(key)
        --[[
          name: launch
          line: 414
          upvalues:
            data (copy, index: 1)
            v144 (copy, index: 2)
            tipAt (copy, index: 3)
            ui (copy, index: 4)
            udim2FromOffset (copy, index: 5)
            parent2 (copy, index: 6)
            instances (copy, index: 7)
            weaponIcon (copy, index: 8)
            v157 (copy, index: 9)
            tweenService (copy, index: 10)
            v84 (ref,  index: 11)
            v107 (copy, index: 12)
            vector2 (copy, index: 13)
            color32 (copy, index: 14)
            v206 (copy, index: 15)
        ]]
        local v251 = data.Get(key)
        local v252 = data.Rarity(v251.rarity)
        local v253 = v144[key]
        local v254 = v251.rarity == "mythical"
        local v255 = v251.rarity == "legendary"
        local v256 = tipAt()
        local flooredValue = math.floor(v253.size)
        local v258 = v254 and 0.5 or v255 and 0.42 or 0.34
        local _ = v253.at - v256
        local instance = ui.Image(ui.Assets.Icons.Glow, {Name = "Halo", ImageTransparency = 1, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset(v253.at.X, v253.at.Y), Size = udim2FromOffset(flooredValue * 1.7, flooredValue * 1.7), ImageColor3 = v252.color, Parent = parent2})
        local instance2 = instances[key]
        instance2.Position = udim2FromOffset(v256.X, v256.Y)
        weaponIcon.SetTransparency(v157[key], 0)
        instance2.Parent = parent2
        local instance3 = ui.Image(ui.Assets.Icons.Glow, {Name = "Comet", ImageTransparency = 0, ZIndex = 10, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(2.2, 2.2), ImageColor3 = v252.color:Lerp(Color3.new(1, 1, 1), 0.3), Parent = instance2})
        local propertyTable = {ImageTransparency = 1, Size = UDim2.fromScale(1.2, 1.2)}
        tweenService:Create(instance3, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v258
            or 0), propertyTable):Play()

        for index = 1, 3 do
            task.delay(
                (v258 * index) / 4,
                function()
                    --[[
                      line: 435
                      upvalues:
                        v84 (ref,  index: 1)
                        instance2 (copy, index: 2)
                        v107 (copy, index: 3)
                        v254 (copy, index: 4)
                        vector2 (copy, index: 5)
                        v252 (copy, index: 6)
                        color32 (copy, index: 7)
                    ]]
                    if v84 and instance2.Parent then
                        local vector22 = Vector2.new(instance2.Position.X.Offset, instance2.Position.Y.Offset)
                        local v266 = v254 and 5 or 3
                        v107:Burst(v266, {mode = "point", speed = 90, size = 8, life = 0.45, grav = 160, at = vector22 - vector2, colors = {v252.color, color32}, white = color32})
                    end
                end
            )
        end

        v157[key].ZIndex = 11
        local instance4 = Instance.new("UIScale")
        instance4.Scale = 0.2
        instance4.Parent = instance2
        instance2.Rotation = (math.random() - 0.5) * 120
        local propertyTable2 = {Rotation = 0, Position = udim2FromOffset(v253.at.X, v253.at.Y)}
        local quart = Enum.EasingStyle.Quart
        local newTweenInfo = TweenInfo.new
        local easingStyle = quart or Enum.EasingStyle.Quad
        tweenService:Create(instance2, newTweenInfo(v258, easingStyle, Enum.EasingDirection.Out, 0, false, 0), propertyTable2):Play()
        local propertyTable3 = {Scale = 1}
        local back = Enum.EasingStyle.Back
        local newTweenInfo2 = TweenInfo.new
        local easingStyle2 = back or Enum.EasingStyle.Quad
        tweenService:Create(instance4, newTweenInfo2(v258, easingStyle2, Enum.EasingDirection.Out, 0, false, 0), propertyTable3):Play()
        local v276 = v258 + 0.2
        local propertyTable4 = {}
        propertyTable4.ImageTransparency = v254 and 0.15 or v255 and 0.3 or 0.5
        local v278 = v258 * 0.6
        tweenService:Create(instance, TweenInfo.new(v276, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v278
            or 0), propertyTable4):Play()

        task.delay(
            v258,
            function()
                --[[
                  line: 450
                  upvalues:
                    v84 (ref,  index: 1)
                    v107 (copy, index: 2)
                    v254 (copy, index: 3)
                    v255 (copy, index: 4)
                    v253 (copy, index: 5)
                    vector2 (copy, index: 6)
                    v252 (copy, index: 7)
                    color32 (copy, index: 8)
                    v206 (copy, index: 9)
                    instance2 (copy, index: 10)
                ]]
                if v84 then
                    local speed
                    local v280 = v254 and 26 or v255 and 14 or 6
                    local v281 = {mode = "point", life = 0.8, grav = 140, at = v253.at - vector2}

                    if v254 then
                        speed = 320
                    else
                        speed = 180
                    end

                    v281.speed = speed
                    v281.colors = {v252.color, color32}
                    v281.white = color32
                    v281.size = v254 and 15 or 11
                    v107:Burst(v280, v281)
                    table.insert(v206, {f = instance2, y = v253.at.Y, ph = math.random() * 6})
                end
            end
        )
    end

    local v282 = {}

    for _, value in values do
        local rarity = data.Get(value).rarity
        v282[rarity] = v282[rarity] or {}
        table.insert(v282[rarity], value)
    end

    task.spawn(
        function()
            --[[
              line: 464
              upvalues:
                Sfx (copy, index: 1)
                instance2 (copy, index: 2)
                tweenService (copy, index: 3)
                instance3 (copy, index: 4)
                instance5 (copy, index: 5)
                instance6 (copy, index: 6)
                v84 (ref,  index: 7)
                creatorAvatar (copy, index: 8)
                sfx (copy, index: 9)
                instance4 (copy, index: 10)
                x (copy, index: 11)
                y (copy, index: 12)
                ui (copy, index: 13)
                udim2FromOffset (copy, index: 14)
                color3 (copy, index: 15)
                color32 (copy, index: 16)
                parent3 (copy, index: 17)
                ready (copy, index: 18)
                x2 (copy, index: 19)
                tipAt (copy, index: 20)
                v83 (copy, index: 21)
                parent2 (copy, index: 22)
                instance13 (copy, index: 23)
                instance7 (copy, index: 24)
                instance9 (copy, index: 25)
                v107 (copy, index: 26)
                vector2 (copy, index: 27)
                a54 (copy, index: 28)
                v109 (copy, index: 29)
                instance12 (copy, index: 30)
                v111 (copy, index: 31)
                instance11 (copy, index: 32)
                crateModel (copy, index: 33)
                v103 (copy, index: 34)
                instance10 (copy, index: 35)
                flooredValue (copy, index: 36)
                color33 (copy, index: 37)
                instance8 (copy, index: 38)
                parent4 (copy, index: 39)
                season (copy, index: 40)
                v101 (copy, index: 41)
                v282 (copy, index: 42)
                data (copy, index: 43)
                CreatorMoves (copy, index: 44)
                slash (copy, index: 45)
                launch (copy, index: 46)
                v144 (copy, index: 47)
                values (copy, index: 48)
                fonts (copy, index: 49)
                colors (copy, index: 50)
                skins (copy, index: 51)
                text (copy, index: 52)
                finish (copy, index: 53)
                guiService (copy, index: 54)
            ]]
            pcall(Sfx.Play, "Skin/TanqrThunderbird_Boom", nil, {group = "UI", volume = 1.8, pitch = 0.7})
            local propertyTable = {BackgroundTransparency = 0.04}
            tweenService:Create(instance2, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable):Play()
            local propertyTable2 = {BackgroundTransparency = 0}
            tweenService:Create(instance3, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable2):Play()
            local propertyTable3 = {ImageTransparency = 0.2}
            tweenService:Create(instance5, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable3):Play()
            local propertyTable4 = {ImageTransparency = 0.88}
            tweenService:Create(instance6, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable4):Play()
            task.wait(0.6)

            if not v84 then
                return
            end

            local v290, v291
            local v292
            local speed
            local speed2
            local speed3
            local v296
            local textSize
            local textSize2
            local count

            for v291, v300 in {0.18, 0.84, 0.3} do
                if v291 == 2 then
                    creatorAvatar:Play("raise")
                    task.delay(0.2, sfx, "Katana_Draw", 1.3, 1)
                end

                instance4.BackgroundTransparency = 0.8
                local propertyTable5 = {BackgroundTransparency = 1}
                tweenService:Create(instance4, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable5):Play()
                local vector22 = Vector2.new(x * v300, -10)
                local vector23 = Vector2.new(x * (v300 + ((math.random() - 0.5) * 0.1)), y * 0.3)
                local v304 = 2
                local v305 = 3

                task.spawn(
                    function()
                        --[[
                          line: 292
                          upvalues:
                            v304 (copy, index: 1)
                            vector23 (copy, index: 2)
                            vector22 (copy, index: 3)
                            v305 (copy, index: 4)
                            ui (copy, index: 5)
                            udim2FromOffset (copy, index: 6)
                            color3 (copy, index: 7)
                            color32 (copy, index: 8)
                            parent3 (copy, index: 9)
                        ]]
                        for _ = 1, v304 or 3 do
                            local v307 = {}
                            local vector2 = vector23 - vector22
                            local magnitude = vector2.Magnitude
                            local vector24 = Vector2.new(-vector2.Y, vector2.X) / math.max(magnitude, 1)
                            local v311 = {vector22}

                            for index = 1, 10 do
                                table.insert(v311, (vector22 + (vector2 * (index / 11))) + ((((vector24 * (math.random() - 0.5)) * magnitude) / 11) * 1.2))
                            end

                            table.insert(v311, vector23)
                            local v313

                            for index = 1, #v311 - 1 do
                                local vector25 = v311[index]
                                local vector26 = v311[index + 1]
                                local v317 = vector26 - vector25
                                v313 = v305 * (1 - (index * 0.4 / #v311))

                                for index2 = 1, 2 do
                                    local backgroundColor3
                                    local v320 = index2 == 1
                                    local newUi = ui.new
                                    local v322 = "Frame"
                                    local v323 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset((vector25.X + vector26.X) / 2, (vector25.Y + vector26.Y) / 2)}
                                    local v324 = v317.Magnitude + v313
                                    local v325 = if v320 then v313 * 3.4 else v313
                                    v323.Size = udim2FromOffset(v324, v325)
                                    v323.Rotation = math.deg((math.atan2(v317.Y, v317.X)))

                                    if v320 then
                                        backgroundColor3 = color3
                                    else
                                        backgroundColor3 = color32
                                    end

                                    v323.BackgroundColor3 = backgroundColor3
                                    v323.BackgroundTransparency = v320 and 0.5 or 0
                                    v323.ZIndex = 25
                                    v323[1] = (ui.Corner(UDim.new(1, 0)))
                                    v323.Parent = parent3
                                    table.insert(v307, (newUi(v322, v323)))
                                end
                            end

                            task.wait(0.05)

                            for _, v327 in v307 do
                                v327:Destroy()
                            end
                        end
                    end
                )

                local v328 = 0.5 + v291 * 0.15
                local v329 = 0.7 + v291 * 0.06
                pcall(Sfx.Play, "Skin/TanqrFire_Thunder", nil, {group = "UI", volume = v328 or 1, pitch = v329 or 1})
                creatorAvatar:Silhouette(true, Color3.fromRGB(40, 70, 86))
                task.delay(
                    0.07,
                    function()
                        --[[
                          line: 483
                          upvalues:
                            creatorAvatar (copy, index: 1)
                        ]]
                        creatorAvatar:Silhouette(true)
                    end
                )
                task.wait(0.42)

                if not v84 then
                    return
                end
            end

            local timestamp = os.clock()

            while not ready() and os.clock() - timestamp < 20 do
                local v331 = 0.12 + math.random() * 0.76
                instance4.BackgroundTransparency = 0.85
                v291 = {BackgroundTransparency = 1}
                tweenService:Create(instance4, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v291):Play()
                local vector24 = Vector2.new(x * v331, -10)
                local vector25 = Vector2.new(x * (v331 + ((math.random() - 0.5) * 0.1)), y * 0.3)
                local v334 = 2
                local v335 = 3

                task.spawn(
                    function()
                        --[[
                          line: 292
                          upvalues:
                            v334 (copy, index: 1)
                            vector25 (copy, index: 2)
                            vector24 (copy, index: 3)
                            v335 (copy, index: 4)
                            ui (copy, index: 5)
                            udim2FromOffset (copy, index: 6)
                            color3 (copy, index: 7)
                            color32 (copy, index: 8)
                            parent3 (copy, index: 9)
                        ]]
                        for _ = 1, v334 or 3 do
                            local v337 = {}
                            local vector2 = vector25 - vector24
                            local magnitude = vector2.Magnitude
                            local vector22 = Vector2.new(-vector2.Y, vector2.X) / math.max(magnitude, 1)
                            local v341 = {vector24}

                            for index = 1, 10 do
                                table.insert(v341, (vector24 + (vector2 * (index / 11))) + ((((vector22 * (math.random() - 0.5)) * magnitude) / 11) * 1.2))
                            end

                            table.insert(v341, vector25)
                            local v343

                            for index = 1, #v341 - 1 do
                                local vector23 = v341[index]
                                local vector26 = v341[index + 1]
                                local v347 = vector26 - vector23
                                v343 = v335 * (1 - (index * 0.4 / #v341))

                                for index2 = 1, 2 do
                                    local backgroundColor3
                                    local v350 = index2 == 1
                                    local newUi = ui.new
                                    local v352 = "Frame"
                                    local v353 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset((vector23.X + vector26.X) / 2, (vector23.Y + vector26.Y) / 2)}
                                    local v354 = v347.Magnitude + v343
                                    local v355 = if v350 then v343 * 3.4 else v343
                                    v353.Size = udim2FromOffset(v354, v355)
                                    v353.Rotation = math.deg((math.atan2(v347.Y, v347.X)))

                                    if v350 then
                                        backgroundColor3 = color3
                                    else
                                        backgroundColor3 = color32
                                    end

                                    v353.BackgroundColor3 = backgroundColor3
                                    v353.BackgroundTransparency = v350 and 0.5 or 0
                                    v353.ZIndex = 25
                                    v353[1] = (ui.Corner(UDim.new(1, 0)))
                                    v353.Parent = parent3
                                    table.insert(v337, (newUi(v352, v353)))
                                end
                            end

                            task.wait(0.05)

                            for _, v357 in v337 do
                                v357:Destroy()
                            end
                        end
                    end
                )

                v290 = 0.65 + math.random() * 0.15
                pcall(Sfx.Play, "Skin/TanqrFire_Thunder", nil, {group = "UI", volume = 0.6, pitch = v290 or 1})

                for _ = 1, 10 do
                    if ready() then
                        break
                    end

                    task.wait(0.1)

                    if not v84 then
                        return
                    end
                end
            end

            if 0.05 < os.clock() - timestamp then
                task.wait(0.4)

                if not v84 then
                    return
                end
            end

            local vector26 = Vector2.new(x2 + (x * 0.04), -20)
            local v360 = tipAt()
            v291 = v83 and 8 or 12
            local v361 = 4

            task.spawn(
                function()
                    --[[
                      line: 292
                      upvalues:
                        v361 (copy, index: 1)
                        v360 (copy, index: 2)
                        vector26 (copy, index: 3)
                        v291 (copy, index: 4)
                        ui (copy, index: 5)
                        udim2FromOffset (copy, index: 6)
                        color3 (copy, index: 7)
                        color32 (copy, index: 8)
                        parent3 (copy, index: 9)
                    ]]
                    for _ = 1, v361 or 3 do
                        local v363 = {}
                        local v364 = v360 - vector26
                        local magnitude = v364.Magnitude
                        local vector2 = Vector2.new(-v364.Y, v364.X) / math.max(magnitude, 1)
                        local v367 = {vector26}

                        for index = 1, 10 do
                            table.insert(v367, (vector26 + (v364 * (index / 11))) + ((((vector2 * (math.random() - 0.5)) * magnitude) / 11) * 1.2))
                        end

                        table.insert(v367, v360)
                        local v369

                        for index = 1, #v367 - 1 do
                            local v371 = v367[index]
                            local v372 = v367[index + 1]
                            local v373 = v372 - v371
                            v369 = v291 * (1 - (index * 0.4 / #v367))

                            for index2 = 1, 2 do
                                local backgroundColor3
                                local v376 = index2 == 1
                                local newUi = ui.new
                                local v378 = "Frame"
                                local v379 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset((v371.X + v372.X) / 2, (v371.Y + v372.Y) / 2)}
                                local v380 = v373.Magnitude + v369
                                local v381 = if v376 then v369 * 3.4 else v369
                                v379.Size = udim2FromOffset(v380, v381)
                                v379.Rotation = math.deg((math.atan2(v373.Y, v373.X)))

                                if v376 then
                                    backgroundColor3 = color3
                                else
                                    backgroundColor3 = color32
                                end

                                v379.BackgroundColor3 = backgroundColor3
                                v379.BackgroundTransparency = v376 and 0.5 or 0
                                v379.ZIndex = 25
                                v379[1] = (ui.Corner(UDim.new(1, 0)))
                                v379.Parent = parent3
                                table.insert(v363, (newUi(v378, v379)))
                            end
                        end

                        task.wait(0.05)

                        for _, v383 in v363 do
                            v383:Destroy()
                        end
                    end
                end
            )

            instance4.BackgroundTransparency = 0.1
            local propertyTable6 = {BackgroundTransparency = 1}
            tweenService:Create(instance4, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable6):Play()
            local at = v83 and 10 or 16
            local v386 = 0.45

            task.spawn(
                function()
                    --[[
                      line: 336
                      upvalues:
                        v386 (copy, index: 1)
                        v84 (ref,  index: 2)
                        parent2 (copy, index: 3)
                        udim2FromOffset (copy, index: 4)
                        at (copy, index: 5)
                    ]]
                    local timestamp = os.clock()

                    while os.clock() - timestamp < v386 and v84 do
                        local v388 = 1 - (os.clock() - timestamp) / v386
                        parent2.Position = udim2FromOffset((((math.random() - 0.5) * 2) * at) * v388, (((math.random() - 0.5) * 2) * at) * v388)
                        task.wait(0.03)
                    end

                    parent2.Position = udim2FromOffset(0, 0)
                end
            )

            pcall(Sfx.Play, "Skin/TanqrStrike", nil, {group = "UI", volume = 3, pitch = 1})
            pcall(Sfx.Play, "Skin/TanqrXray", nil, {group = "UI", volume = 0.6, pitch = 1})
            task.delay(0.12, sfx, "Skin/TanqrFire_Thunder", 1.3, 0.9)
            creatorAvatar:Silhouette(false)
            creatorAvatar:Zap(0.35)
            instance13.Scale = 1.08
            local propertyTable7 = {Scale = 1}
            local back = Enum.EasingStyle.Back
            local newTweenInfo = TweenInfo.new

            if const back2 = back then
                v292, v292 = back2, tipAt
            else
                v292 = Enum.EasingStyle.Quad
                v292 = tipAt
            end

            tweenService:Create(instance13, newTweenInfo(0.5, v292, Enum.EasingDirection.Out, 0, false, 0), propertyTable7):Play()
            local propertyTable8 = {ImageTransparency = 0.6}
            tweenService:Create(instance6, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable8):Play()
            local propertyTable9 = {ImageTransparency = 0.75}
            tweenService:Create(instance7, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable9):Play()
            local propertyTable10 = {ImageTransparency = 0.45}
            tweenService:Create(instance9, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable10):Play()
            local v396 = {mode = "point", size = 15, life = 1, grav = 200, at = v292() - vector2}

            if v83 then
                speed = 300
            else
                speed = 480
            end

            v396.speed = speed
            v396.colors = {color3, color32}
            v396.white = color32
            v107:Burst(36, v396)
            task.wait(0.6)

            if not v84 then
                return
            end

            a54.Sounds.Play("Card_Reveal")
            local propertyTable11 = {TextTransparency = 0}
            tweenService:Create(v109, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable11):Play()
            instance12.Scale = 1.4
            local propertyTable12 = {TextTransparency = 0}
            tweenService:Create(v111, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable12):Play()
            local propertyTable13 = {Transparency = 0.4}
            tweenService:Create(instance11, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable13):Play()
            local propertyTable14 = {Scale = 1}
            local v401 = Enum.EasingStyle.Back
            local newTweenInfo2 = TweenInfo.new
            local v403 = v401 or Enum.EasingStyle.Quad
            tweenService:Create(instance12, newTweenInfo2(0.45, v403, Enum.EasingDirection.Out, 0, false, 0), propertyTable14):Play()
            v401 = 0.15
            local v404 = 5

            task.spawn(
                function()
                    --[[
                      line: 336
                      upvalues:
                        v401 (copy, index: 1)
                        v84 (ref,  index: 2)
                        parent2 (copy, index: 3)
                        udim2FromOffset (copy, index: 4)
                        v404 (copy, index: 5)
                    ]]
                    local timestamp = os.clock()

                    while os.clock() - timestamp < v401 and v84 do
                        local v406 = 1 - (os.clock() - timestamp) / v401
                        parent2.Position = udim2FromOffset((((math.random() - 0.5) * 2) * v404) * v406, (((math.random() - 0.5) * 2) * v404) * v406)
                        task.wait(0.03)
                    end

                    parent2.Position = udim2FromOffset(0, 0)
                end
            )

            task.wait(0.6)

            if not v84 then
                return
            end

            if crateModel then
                local v407 = false
                crateModel:Drop(
                    function()
                        --[[
                          line: 540
                          upvalues:
                            v407 (ref, index: 1)
                        ]]
                        v407 = true
                    end
                )
                v290 = os.clock()

                while not v407 and os.clock() - v290 < 1 do
                    task.wait(0)

                    if not v84 then
                        return
                    end
                end
            else
                local easingStyle
                v103.ImageTransparency = 0
                instance10.Scale = 1.7
                local propertyTable15 = {Scale = 1}
                local back3 = Enum.EasingStyle.Back
                local newTweenInfo3 = TweenInfo.new
                easingStyle = if const back4 = back3 then back4 else Enum.EasingStyle.Quad
                tweenService:Create(instance10, newTweenInfo3(0.45, easingStyle, Enum.EasingDirection.Out, 0, false, 0), propertyTable15):Play()
            end

            at = Vector2.new(vector2.X - (x * 0.03), -20)
            v401 = v83 and 6 or 9
            local v413 = 3

            task.spawn(
                function()
                    --[[
                      line: 292
                      upvalues:
                        v413 (copy, index: 1)
                        vector2 (copy, index: 2)
                        at (copy, index: 3)
                        v401 (copy, index: 4)
                        ui (copy, index: 5)
                        udim2FromOffset (copy, index: 6)
                        color3 (copy, index: 7)
                        color32 (copy, index: 8)
                        parent3 (copy, index: 9)
                    ]]
                    for _ = 1, v413 or 3 do
                        local v415 = {}
                        local v416 = vector2 - at
                        local magnitude = v416.Magnitude
                        local vector22 = Vector2.new(-v416.Y, v416.X) / math.max(magnitude, 1)
                        local v419 = {at}

                        for index = 1, 10 do
                            table.insert(v419, (at + (v416 * (index / 11))) + ((((vector22 * (math.random() - 0.5)) * magnitude) / 11) * 1.2))
                        end

                        table.insert(v419, vector2)
                        local v421

                        for index = 1, #v419 - 1 do
                            local v423 = v419[index]
                            local v424 = v419[index + 1]
                            local v425 = v424 - v423
                            v421 = v401 * (1 - (index * 0.4 / #v419))

                            for index2 = 1, 2 do
                                local backgroundColor3
                                local v428 = index2 == 1
                                local newUi = ui.new
                                local v430 = "Frame"
                                local v431 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset((v423.X + v424.X) / 2, (v423.Y + v424.Y) / 2)}
                                local v432 = v425.Magnitude + v421
                                local v433 = if v428 then v421 * 3.4 else v421
                                v431.Size = udim2FromOffset(v432, v433)
                                v431.Rotation = math.deg((math.atan2(v425.Y, v425.X)))

                                if v428 then
                                    backgroundColor3 = color3
                                else
                                    backgroundColor3 = color32
                                end

                                v431.BackgroundColor3 = backgroundColor3
                                v431.BackgroundTransparency = v428 and 0.5 or 0
                                v431.ZIndex = 25
                                v431[1] = (ui.Corner(UDim.new(1, 0)))
                                v431.Parent = parent3
                                table.insert(v415, (newUi(v430, v431)))
                            end
                        end

                        task.wait(0.05)

                        for _, v435 in v415 do
                            v435:Destroy()
                        end
                    end
                end
            )

            instance4.BackgroundTransparency = 0.45
            local propertyTable16 = {BackgroundTransparency = 1}
            tweenService:Create(instance4, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable16):Play()
            local v437 = 0.3
            local v438 = 10

            task.spawn(
                function()
                    --[[
                      line: 336
                      upvalues:
                        v437 (copy, index: 1)
                        v84 (ref,  index: 2)
                        parent2 (copy, index: 3)
                        udim2FromOffset (copy, index: 4)
                        v438 (copy, index: 5)
                    ]]
                    local timestamp = os.clock()

                    while os.clock() - timestamp < v437 and v84 do
                        local v440 = 1 - (os.clock() - timestamp) / v437
                        parent2.Position = udim2FromOffset((((math.random() - 0.5) * 2) * v438) * v440, (((math.random() - 0.5) * 2) * v438) * v440)
                        task.wait(0.03)
                    end

                    parent2.Position = udim2FromOffset(0, 0)
                end
            )

            pcall(Sfx.Play, "Skin/TanqrFire_Crack", nil, {group = "UI", volume = 0.9, pitch = 1.1})
            a54.Sounds.Play("Drop_Land")
            a54.Sounds.Play("Drop_Open_Burst")
            at = Vector2.new(0, flooredValue * 0.36)

            for _, dir in {0, 180} do
                local speed4
                local v444 = {mode = "point", spread = 14, kind = "dust", life = 0.7, base = 0.6, grav = -20, at = at, dir = dir, jitter = flooredValue * 0.2}

                if v83 then
                    speed4 = 170
                else
                    speed4 = 260
                end

                v444.speed = speed4
                v444.colors = {color32:Lerp(color33, 0.4)}
                v444.size = flooredValue * 0.22
                v107:Burst(6, v444)
            end

            local propertyTable17 = {ImageTransparency = 0.45}
            tweenService:Create(instance8, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable17):Play()
            local v446 = {mode = "point", size = 14, life = 1, grav = 260}

            if v83 then
                speed2 = 300
            else
                speed2 = 460
            end

            v446.speed = speed2
            v446.colors = {color3, color32}
            v446.white = color32
            v107:Burst(30, v446)
            task.wait(0.6)

            if not v84 then
                return
            end

            for index = 1, 2 do
                a54.Sounds.Play("Drop_Rattle")

                if crateModel then
                    crateModel:Rattle((index * 0.3) + 0.7)
                else
                    instance10.Scale = 1.1
                    local propertyTable18 = {Scale = 1}
                    local back5 = Enum.EasingStyle.Back
                    local newTweenInfo4 = TweenInfo.new
                    local easingStyle = back5 or Enum.EasingStyle.Quad
                    tweenService:Create(instance10, newTweenInfo4(0.22, easingStyle, Enum.EasingDirection.Out, 0, false, 0), propertyTable18):Play()
                    ui.Shake(parent4, 7)
                end

                local v452 = index ~= 1 and 0.42 or 0.36
                task.wait(v452)

                if not v84 then
                    return
                end
            end

            a54.Sounds.Play("Drop_Open_Golden")

            if crateModel then
                crateModel:Open()
            elseif season[v101 .. "Open"] then
                v103.Image = season[v101 .. "Open"]
            end

            instance4.BackgroundTransparency = 0.4
            local propertyTable19 = {BackgroundTransparency = 1}
            tweenService:Create(instance4, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable19):Play()
            local propertyTable20 = {ImageTransparency = 0.15, Size = udim2FromOffset(flooredValue * 3.4, flooredValue * 2.6)}
            tweenService:Create(instance8, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable20):Play()
            local v455 = {mode = "point", dir = -90, spread = 60, size = 15, life = 1.1, grav = 300}

            if v83 then
                speed3 = 420
            else
                speed3 = 680
            end

            v455.speed = speed3
            v455.colors = {color3, color32}
            v455.white = color32
            v107:Burst(40, v455)
            task.wait(0.45)

            if not v84 then
                return
            end

            for _, v457 in {{"common", "slash", -28}, {"rare", "sweep", 8}, {"legendary", "slash", -12}} do
                if const v458 = v282[v457[1]] then
                    local trailLife
                    local v460 = v457[1] == "legendary"
                    creatorAvatar.TrailColor = data.Rarity(v457[1]).color:Lerp(color3, 0.35)

                    if v460 then
                        trailLife = 0.3
                    else
                        trailLife = 0.2
                    end

                    creatorAvatar.TrailLife = trailLife
                    local v461 = v457[2]
                    local v462 = v460 and 0.88 or 1.02
                    local v463 = v460 and 1.4 or 1.1
                    local v464 = CreatorMoves.HIT[v461] or 0.46

                    task.delay(
                        math.max(0, v464 - (0.16 / v462)),
                        function()
                            --[[
                              line: 407
                              upvalues:
                                v84 (ref,  index: 1)
                                v463 (copy, index: 2)
                                v462 (copy, index: 3)
                                Sfx (copy, index: 4)
                            ]]
                            if v84 then
                                pcall(Sfx.Play, "Katana_Swing", nil, {group = "UI", volume = v463 or 1, pitch = v462
                                    or 1})
                            end
                        end
                    )

                    creatorAvatar:Play(v457[2])
                    local v465 = CreatorMoves.HIT[v457[2]] - 0.02
                    task.wait(v465)

                    if not v84 then
                        return
                    end

                    local v466 = v457[3]
                    local color = data.Rarity(v457[1]).color
                    slash(v466, color, v457[1] == "legendary")

                    for v468, key in v458 do
                        task.delay(
                            (v468 - 1) * 0.05,
                            function()
                                --[[
                                  line: 609
                                  upvalues:
                                    v84 (ref,  index: 1)
                                    launch (copy, index: 2)
                                    key (copy, index: 3)
                                    data (copy, index: 4)
                                    v457 (copy, index: 5)
                                    v468 (copy, index: 6)
                                    Sfx (copy, index: 7)
                                ]]
                                if v84 then
                                    launch(key)
                                    local v470 = 0.85 + (data.Rarity(v457[1]).rank * 0.08) + v468 * 0.03
                                    pcall(Sfx.Play, "UI/Card_Whoosh", nil, {group = "UI", volume = 0.55, pitch = v470
                                        or 1})
                                end
                            end
                        )
                    end

                    local v471 = v457[1] ~= "legendary" and 0.7 or 0.9
                    task.wait(v471)

                    if v84 then
                        continue
                    end

                    return
                end
            end

            if const mythical = v282.mythical then
                local propertyTable21 = {BackgroundTransparency = 0}
                tweenService:Create(instance2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable21):Play()
                local propertyTable22 = {ImageTransparency = 0.92}
                tweenService:Create(instance6, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable22):Play()
                pcall(Sfx.Play, "Skin/TanqrThunderbird_Boom", nil, {group = "UI", volume = 2.2, pitch = 0.62})
                creatorAvatar:Play("raise")
                task.delay(0.2, sfx, "Katana_Draw", 1.4, 0.92)
                task.wait(0.75)

                if not v84 then
                    return
                end

                local v475 = v292()
                local vector27 = Vector2.new(v475.X + (x * 0.02), -20)
                v455 = v83 and 9 or 14
                local v477 = 5

                task.spawn(
                    function()
                        --[[
                          line: 292
                          upvalues:
                            v477 (copy, index: 1)
                            v475 (copy, index: 2)
                            vector27 (copy, index: 3)
                            v455 (copy, index: 4)
                            ui (copy, index: 5)
                            udim2FromOffset (copy, index: 6)
                            color3 (copy, index: 7)
                            color32 (copy, index: 8)
                            parent3 (copy, index: 9)
                        ]]
                        for _ = 1, v477 or 3 do
                            local v479 = {}
                            local v480 = v475 - vector27
                            local magnitude = v480.Magnitude
                            local vector2 = Vector2.new(-v480.Y, v480.X) / math.max(magnitude, 1)
                            local v483 = {vector27}

                            for index = 1, 10 do
                                table.insert(v483, (vector27 + (v480 * (index / 11))) + ((((vector2 * (math.random() - 0.5)) * magnitude) / 11) * 1.2))
                            end

                            table.insert(v483, v475)
                            local v485

                            for index = 1, #v483 - 1 do
                                local v487 = v483[index]
                                local v488 = v483[index + 1]
                                local v489 = v488 - v487
                                v485 = v455 * (1 - (index * 0.4 / #v483))

                                for index2 = 1, 2 do
                                    local backgroundColor3
                                    local v492 = index2 == 1
                                    local newUi = ui.new
                                    local v494 = "Frame"
                                    local v495 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset((v487.X + v488.X) / 2, (v487.Y + v488.Y) / 2)}
                                    local v496 = v489.Magnitude + v485
                                    local v497 = if v492 then v485 * 3.4 else v485
                                    v495.Size = udim2FromOffset(v496, v497)
                                    v495.Rotation = math.deg((math.atan2(v489.Y, v489.X)))

                                    if v492 then
                                        backgroundColor3 = color3
                                    else
                                        backgroundColor3 = color32
                                    end

                                    v495.BackgroundColor3 = backgroundColor3
                                    v495.BackgroundTransparency = v492 and 0.5 or 0
                                    v495.ZIndex = 25
                                    v495[1] = (ui.Corner(UDim.new(1, 0)))
                                    v495.Parent = parent3
                                    table.insert(v479, (newUi(v494, v495)))
                                end
                            end

                            task.wait(0.05)

                            for _, v499 in v479 do
                                v499:Destroy()
                            end
                        end
                    end
                )

                instance4.BackgroundTransparency = 0.05
                v455 = {BackgroundTransparency = 1}
                tweenService:Create(instance4, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v455):Play()
                v296 = v83 and 12 or 18
                local v500 = 0.5

                task.spawn(
                    function()
                        --[[
                          line: 336
                          upvalues:
                            v500 (copy, index: 1)
                            v84 (ref,  index: 2)
                            parent2 (copy, index: 3)
                            udim2FromOffset (copy, index: 4)
                            v296 (copy, index: 5)
                        ]]
                        local timestamp = os.clock()

                        while os.clock() - timestamp < v500 and v84 do
                            local v502 = 1 - (os.clock() - timestamp) / v500
                            parent2.Position = udim2FromOffset((((math.random() - 0.5) * 2) * v296) * v502, (((math.random() - 0.5) * 2) * v296) * v502)
                            task.wait(0.03)
                        end

                        parent2.Position = udim2FromOffset(0, 0)
                    end
                )

                pcall(Sfx.Play, "Skin/TanqrStrike", nil, {group = "UI", volume = 3.4, pitch = 0.92})
                pcall(Sfx.Play, "Skin/TanqrXray", nil, {group = "UI", volume = 0.7, pitch = 0.9})
                task.delay(0.1, sfx, "Skin/TanqrThunderbird_Boom", 2.4, 0.85)

                task.delay(
                    0.35,
                    function()
                        --[[
                          line: 640
                          upvalues:
                            v84 (ref,  index: 1)
                            a54 (copy, index: 2)
                        ]]
                        if v84 then
                            a54.Sounds.Play("NewItem_Fanfare")
                        end
                    end
                )

                creatorAvatar:Zap(0.4)
                local propertyTable23 = {ImageTransparency = 0.45}
                tweenService:Create(instance6, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable23):Play()
                local propertyTable24 = {ImageTransparency = 0.55}
                tweenService:Create(instance7, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable24):Play()
                task.wait(0.45)

                if not v84 then
                    return
                end

                creatorAvatar.TrailColor = data.Rarity("mythical").color:Lerp(Color3.new(1, 1, 1), 0.2)
                creatorAvatar.TrailLife = 0.4
                local slash2 = CreatorMoves.HIT.slash or 0.46
                local v506 = 1.6
                local v507 = 0.8

                task.delay(
                    math.max(0, slash2 - 0.19999999999999998),
                    function()
                        --[[
                          line: 407
                          upvalues:
                            v84 (ref,  index: 1)
                            v506 (copy, index: 2)
                            v507 (copy, index: 3)
                            Sfx (copy, index: 4)
                        ]]
                        if v84 then
                            pcall(Sfx.Play, "Katana_Swing", nil, {group = "UI", volume = v506 or 1, pitch = v507 or 1})
                        end
                    end
                )

                creatorAvatar:Play("slash")
                local v508 = CreatorMoves.HIT.slash - 0.02
                task.wait(v508)

                if not v84 then
                    return
                end

                slash(18, data.Rarity("mythical").color, true)

                for v509, key in mythical do
                    task.delay(
                        (v509 - 1) * 0.18,
                        function()
                            --[[
                              line: 660
                              upvalues:
                                v84 (ref,  index: 1)
                                launch (copy, index: 2)
                                key (copy, index: 3)
                                v144 (copy, index: 4)
                                x (copy, index: 5)
                                v83 (copy, index: 6)
                                ui (copy, index: 7)
                                udim2FromOffset (copy, index: 8)
                                color3 (copy, index: 9)
                                color32 (copy, index: 10)
                                parent3 (copy, index: 11)
                                instance4 (copy, index: 12)
                                tweenService (copy, index: 13)
                                parent2 (copy, index: 14)
                            ]]
                            if not v84 then
                                return
                            end

                            launch(key)

                            task.delay(
                                0.45,
                                function()
                                    --[[
                                      line: 665
                                      upvalues:
                                        v84 (ref,  index: 1)
                                        v144 (copy, index: 2)
                                        key (copy, index: 3)
                                        x (copy, index: 4)
                                        v83 (copy, index: 5)
                                        ui (copy, index: 6)
                                        udim2FromOffset (copy, index: 7)
                                        color3 (copy, index: 8)
                                        color32 (copy, index: 9)
                                        parent3 (copy, index: 10)
                                        instance4 (copy, index: 11)
                                        tweenService (copy, index: 12)
                                        parent2 (copy, index: 13)
                                    ]]
                                    if v84 then
                                        local at = v144[key].at
                                        local vector2 = Vector2.new(at.X + (((math.random() - 0.5) * x) * 0.06), -20)
                                        local v513 = v83 and 6 or 9
                                        local v514 = 3

                                        task.spawn(
                                            function()
                                                --[[
                                                  line: 292
                                                  upvalues:
                                                    v514 (copy, index: 1)
                                                    at (copy, index: 2)
                                                    vector2 (copy, index: 3)
                                                    v513 (copy, index: 4)
                                                    ui (copy, index: 5)
                                                    udim2FromOffset (copy, index: 6)
                                                    color3 (copy, index: 7)
                                                    color32 (copy, index: 8)
                                                    parent3 (copy, index: 9)
                                                ]]
                                                for _ = 1, v514 or 3 do
                                                    local v516 = {}
                                                    local v517 = at - vector2
                                                    local magnitude = v517.Magnitude
                                                    local vector22 = Vector2.new(-v517.Y, v517.X) / math.max(magnitude, 1)
                                                    local v520 = {vector2}

                                                    for index = 1, 10 do
                                                        table.insert(v520, (vector2 + (v517 * (index / 11))) + ((((vector22 * (math.random() - 0.5)) * magnitude) / 11) * 1.2))
                                                    end

                                                    table.insert(v520, at)
                                                    local v522

                                                    for index = 1, #v520 - 1 do
                                                        local v524 = v520[index]
                                                        local v525 = v520[index + 1]
                                                        local v526 = v525 - v524
                                                        v522 = v513 * (1 - (index * 0.4 / #v520))

                                                        for index2 = 1, 2 do
                                                            local backgroundColor3
                                                            local v529 = index2 == 1
                                                            local newUi = ui.new
                                                            local v531 = "Frame"
                                                            local v532 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = udim2FromOffset((v524.X + v525.X) / 2, (v524.Y + v525.Y) / 2)}
                                                            local v533 = v526.Magnitude + v522
                                                            local v534 = if v529 then v522 * 3.4 else v522
                                                            v532.Size = udim2FromOffset(v533, v534)
                                                            v532.Rotation = math.deg((math.atan2(v526.Y, v526.X)))

                                                            if v529 then
                                                                backgroundColor3 = color3
                                                            else
                                                                backgroundColor3 = color32
                                                            end

                                                            v532.BackgroundColor3 = backgroundColor3
                                                            v532.BackgroundTransparency = v529 and 0.5 or 0
                                                            v532.ZIndex = 25
                                                            v532[1] = (ui.Corner(UDim.new(1, 0)))
                                                            v532.Parent = parent3
                                                            table.insert(v516, (newUi(v531, v532)))
                                                        end
                                                    end

                                                    task.wait(0.05)

                                                    for _, v536 in v516 do
                                                        v536:Destroy()
                                                    end
                                                end
                                            end
                                        )

                                        instance4.BackgroundTransparency = 0.5
                                        local propertyTable = {BackgroundTransparency = 1}
                                        tweenService:Create(instance4, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable):Play()
                                        local v538 = 0.25
                                        local v539 = 8

                                        task.spawn(
                                            function()
                                                --[[
                                                  line: 336
                                                  upvalues:
                                                    v538 (copy, index: 1)
                                                    v84 (ref,  index: 2)
                                                    parent2 (copy, index: 3)
                                                    udim2FromOffset (copy, index: 4)
                                                    v539 (copy, index: 5)
                                                ]]
                                                local timestamp = os.clock()

                                                while os.clock() - timestamp < v538 and v84 do
                                                    local v541 = 1 - (os.clock() - timestamp) / v538
                                                    parent2.Position = udim2FromOffset((((math.random() - 0.5) * 2) * v539) * v541, (((math.random() - 0.5) * 2) * v539) * v541)
                                                    task.wait(0.03)
                                                end

                                                parent2.Position = udim2FromOffset(0, 0)
                                            end
                                        )
                                    end
                                end
                            )
                        end
                    )
                end

                task.wait(1.4)

                if not v84 then
                    return
                end
            end

            local v542 = {}

            for _, value in values do
                local rarity = data.Get(value).rarity
                v542[rarity] = (v542[rarity] or 0) + 1
            end

            local parts = {}

            for _, v548 in {"mythical", "legendary", "rare", "common"} do
                if v542[v548] then
                    local v549 = data.Rarity(v548)
                    table.insert(parts, string.format("<font color=\"#%s\">%d %s</font>", v549.color:ToHex(), v542[v548], v549.name))
                end
            end

            local v550 = v83 and 46 or 60
            local v551 = y * 0.87
            local newUi = ui.new
            local v553 = {Name = "Summary", AutoLocalize = false, RichText = true, BackgroundTransparency = 1, TextWrapped = true, TextTransparency = 1, ZIndex = 20, AnchorPoint = Vector2.new(0, 0.5), Position = udim2FromOffset(x * 0.04, v551), Size = udim2FromOffset(x * 0.3, v550 * 1.6)}
            local stringFormat = string.format
            local valueCount = #values
            local v556 = v83 and 12 or 16
            v553.Text = stringFormat("%d SKINS<br/><font size=\"%d\">%s</font>", valueCount, v556, table.concat(parts, "  ·  "))
            v553.FontFace = fonts.Display
            v553.TextSize = v83 and 24 or 34
            v553.TextColor3 = colors.Text
            v553.TextXAlignment = Enum.TextXAlignment.Left
            v553.Parent = parent2
            local propertyTable25 = {TextTransparency = 0}
            tweenService:Create(newUi("TextLabel", v553), TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable25):Play()
            local propertyTable26 = {BackgroundTransparency = 0.04}
            tweenService:Create(instance2, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable26):Play()
            local v559 = v83 and 170 or 250
            local v560 = v83 and 120 or 160
            local button = ui.Button
            local v562 = {Name = "OpenIt", Text = "OPEN IT", Style = "Success", ZIndex = 20, Sound = false}

            if v83 then
                textSize = 20
            else
                textSize = 24
            end

            v562.TextSize = textSize
            v562.AnchorPoint = Vector2.new(1, 0.5)
            v562.Position = udim2FromOffset(((x * 0.96) - v560) - 12, v551)
            v562.Size = udim2FromOffset(v559, v550)
            v562.Parent = parent2
            local v563 = button(v562)
            local button2 = ui.Button
            local v565 = {Name = "Close", Text = "CLOSE", Style = "Dark", ZIndex = 20, Sound = false}

            if v83 then
                textSize2 = 18
            else
                textSize2 = 20
            end

            v565.TextSize = textSize2
            v565.AnchorPoint = Vector2.new(1, 0.5)
            v565.Position = udim2FromOffset(x * 0.96, v551)
            v565.Size = udim2FromOffset(v560, v550)
            v565.Parent = parent2
            local v566 = button2(v565)
            local instance = v563.Instance
            local visible = 0 < skins.FreeOpens(text)
            instance.Visible = visible
            v563.Label.AutoLocalize = false
            v566.Label.AutoLocalize = false
            ui.Enter(v563.Instance, Vector2.new(0, 16), 0.05)
            ui.Enter(v566.Instance, Vector2.new(0, 16), 0.12)
            v563.Activated:Connect(
                function()
                    --[[
                      line: 705
                      upvalues:
                        finish (copy, index: 1)
                    ]]
                    finish(true)
                end
            )
            v566.Activated:Connect(
                function()
                    --[[
                      line: 708
                      upvalues:
                        finish (copy, index: 1)
                    ]]
                    finish(false)
                end
            )

            if ui.Gamepad then
                guiService.SelectedObject = if v563.Instance.Visible then v563.Instance else v566.Instance
            end

            count = 0

            while v84 do
                task.wait(2.5)

                if not v84 then
                    return
                end

                count += 1

                if count % 2 == 0 then
                    creatorAvatar:Zap(nil, true)
                    pcall(Sfx.Play, "Skin/TanqrZap", nil, {group = "UI", volume = 1.4, pitch = 1})
                    pcall(Sfx.Play, "Skin/TanqrXray", nil, {group = "UI", volume = 0.35, pitch = 1.1})
                    instance4.BackgroundTransparency = 0.75
                    local propertyTable27 = {BackgroundTransparency = 1}
                    tweenService:Create(instance4, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), propertyTable27):Play()
                else
                    local v570 = count % 4 ~= 1 and "sweep" or "slash"
                    creatorAvatar.TrailColor = color3
                    creatorAvatar.TrailLife = 0.2
                    local v571 = CreatorMoves.HIT[v570] or 0.46
                    local v572 = 0.8
                    local v573 = 1

                    task.delay(
                        math.max(0, v571 - 0.16),
                        function()
                            --[[
                              line: 407
                              upvalues:
                                v84 (ref,  index: 1)
                                v572 (copy, index: 2)
                                v573 (copy, index: 3)
                                Sfx (copy, index: 4)
                            ]]
                            if v84 then
                                pcall(Sfx.Play, "Katana_Swing", nil, {group = "UI", volume = v572 or 1, pitch = v573
                                    or 1})
                            end
                        end
                    )

                    creatorAvatar:Play(v570)
                end
            end
        end
    )

    task.spawn(
        function()
            --[[
              line: 735
              upvalues:
                v84 (ref,  index: 1)
                instance6 (copy, index: 2)
                instance7 (copy, index: 3)
                v206 (copy, index: 4)
                udim2FromOffset (copy, index: 5)
                y (copy, index: 6)
            ]]
            local timestamp = os.clock()

            while v84 do
                task.wait()
                local elapsedTime = os.clock() - timestamp
                instance6.Rotation = elapsedTime * 7
                instance7.Rotation = -elapsedTime * 4

                for _, v577 in v206 do
                    v577.f.Position = udim2FromOffset(v577.f.Position.X.Offset, v577.y + ((math.sin((elapsedTime * 1.6) + v577.ph) * y) * 0.006))
                end
            end
        end
    )

    return true
end

function v9.IsPlaying()
    --[[
      name: IsPlaying
      line: 750
      upvalues:
        v17 (ref, index: 1)
    ]]
    return v17
end

function v9.Close(a578)
    --[[
      name: Close
      line: 755
      upvalues:
        finish (ref, index: 1)
    ]]
    if finish then
        finish(a578 == true)
    end
end

return v9