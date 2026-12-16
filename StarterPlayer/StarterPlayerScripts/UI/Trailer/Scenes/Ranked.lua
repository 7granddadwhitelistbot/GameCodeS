local replicatedStorage = game:GetService("ReplicatedStorage")
local shared = replicatedStorage:WaitForChild("Shared")
local v3 = "Ranks"
local child = require(shared:WaitForChild(v3))
local parent = script.Parent.Parent
local parent2 = parent.Parent
local Ease = require(parent:WaitForChild("Ease"))
v3 = require(parent:WaitForChild("Stage"))
local childName = "Actors"
local child2 = require(parent:WaitForChild(childName))
local childName2 = "Titles"
local child3 = require(parent:WaitForChild(childName2))
local childName3 = "RankArt"
local child4 = require(parent2:WaitForChild(childName3))
local cue = Ease.CUE
local seg = Ease.seg
local easeLerp = Ease.lerp
local outBack = Ease.outBack
local outCubic = Ease.outCubic
local smooth = Ease.smooth
local hash = Ease.hash
local ranked2 = cue.ranked
local ranked22 = cue.ranked2
local fall = cue.fall
local hold = cue.hold
local final = cue.final
local v26 = {5, 6, 7, 8}
local ys = {7.4, 7.9, 8.4, 8.9}
local startValue = Color3.fromRGB(58, 64, 82)
local color32 = Color3.fromRGB(206, 216, 230)
local targetValue = Color3.fromRGB(150, 190, 226)
local imageColor3 = Color3.fromRGB(186, 216, 240)
local targetValue2 = Color3.fromRGB(150, 182, 220)
local startValue2 = Color3.fromRGB(226, 236, 237)
local targetValue3 = Color3.fromRGB(150, 200, 237)
local color = Color3.fromRGB(196, 164, 237)
local color2 = Color3.fromRGB(200, 226, 237)
local v37 = {"rbxassetid://117458831166313", "rbxassetid://88303756681576", "rbxassetid://109755544613814", "rbxassetid://110093516398329"}
local v38 = {"rbxassetid://140120874097019", "rbxassetid://115701778577273", "rbxassetid://120333000865829"}
local targetValue4 = Color3.fromRGB(120, 160, 200)
local v40 = {folder = nil, kicker = nil, line = nil, mine = nil, mineTo = nil, mineText = "", centre = CFrame.new(), stones = {}}

local function loc(a42, a43)
    --[[
      name: loc
      line: 80
    ]]
    local success, result = pcall(
        function()
            --[[
              line: 81
              upvalues:
                a42 (copy, index: 1)
                a43 (copy, index: 2)
            ]]
            return a42.ctx.Loc.T(a43)
        end
    )

    if success and type(result) == "string" then
        return result
    end

    return a43
end

local function fmt(a47, a48)
    --[[
      name: fmt
      line: 87
    ]]
    local success, result = pcall(
        function()
            --[[
              line: 88
              upvalues:
                a47 (copy, index: 1)
                a48 (copy, index: 2)
            ]]
            return a47.ctx.UI.FormatNumber(a48)
        end
    )

    if success and type(result) == "string" then
        return result
    end

    local text = tostring((math.floor(a48)))

    return (text:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

local function word(a53, a54, a55, a56, a57)
    --[[
      name: word
      line: 98
    ]]
    if a53 then
        a53.set(a54, a55, a56, a57)
    end
end

local function enter(a59, a60)
    --[[
      name: enter
      line: 104
      upvalues:
        seg (copy, index: 1)
        outCubic (copy, index: 2)
        easeLerp (copy, index: 3)
    ]]
    local v61 = seg(a59, a60, 0.12)
    return outCubic(v61), easeLerp(1.3, 1, outCubic(v61))
end

local function part(parent: Folder, name: string, size: Vector3, color: Color3, material: Enum.Material?, a68: nil)
    --[[
      name: part
      line: 109
    ]]
    local instance = Instance.new(a68 or "Part")
    instance.Name = name
    instance.Anchored = true
    instance.CanCollide = false
    instance.CanQuery = false
    instance.CanTouch = false
    instance.CastShadow = false
    instance.TopSurface = Enum.SurfaceType.Smooth
    instance.BottomSurface = Enum.SurfaceType.Smooth
    instance.Material = material or Enum.Material.SmoothPlastic
    instance.Color = color
    instance.Size = size
    instance.Parent = parent
    return instance
end

local function font(a71)
    --[[
      name: font
      line: 126
    ]]
    local success, display = pcall(
        function()
            --[[
              line: 127
              upvalues:
                a71 (copy, index: 1)
            ]]
            return a71.ctx.Theme.Fonts.Display
        end
    )

    if success and typeof(display) == "Font" then
        return display
    end

    return (Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy))
end

local function frostAt(a75)
    --[[
      name: frostAt
      line: 134
      upvalues:
        fall (copy, index: 1)
    ]]
    return fall + ((a75 - 2) * 0.14)
end

local function track(a77)
    --[[
      name: track
      line: 139
      upvalues:
        fall (copy, index: 1)
        ranked2 (copy, index: 2)
        hold (copy, index: 3)
        outCubic (copy, index: 4)
        seg (copy, index: 5)
    ]]
    local v78 = fall - ranked2
    local v79 = hold - fall
    local v80 = 1 / (v78 + (v79 / 3))

    if a77 < fall then
        return v80 * math.max(0, a77 - ranked2)
    end

    return v80 * v78 + ((v80 * v79) / 3 * outCubic(seg(a77, fall, v79)))
end

local preload = {}
local success, UIAssets = pcall(
    function()
        --[[
          line: 151
          upvalues:
            shared (copy, index: 1)
        ]]
        return (require(shared:WaitForChild("UIAssets")))
    end
)

if success and type(UIAssets) == "table" and type(UIAssets.Ranks) == "table" then
    for _, v85 in v26 do
        local rank = UIAssets.Ranks[child.Get(v85).id]

        if type(rank) == "string" and rank ~= "" then
            table.insert(preload, rank)
        end
    end
end

table.insert(preload, "rbxassetid://97800992243662")

for _, v88 in v37 do
    table.insert(preload, v88)
end

for _, v90 in v38 do
    table.insert(preload, v90)
end

return {
    name = "Ranked",
    from = ranked2,
    to = final,
    preload = preload,
    build = (function(a91)
        --[[
          name: build
          line: 178
          upvalues:
            v40 (copy, index: 1)
            v3 (copy, index: 2)
            font (copy, index: 3)
            v26 (copy, index: 4)
            ys (copy, index: 5)
            part (copy, index: 6)
            startValue (copy, index: 7)
            hash (copy, index: 8)
            color32 (copy, index: 9)
            child4 (copy, index: 10)
            child (copy, index: 11)
            startValue2 (copy, index: 12)
            fmt (copy, index: 13)
            v37 (copy, index: 14)
            v38 (copy, index: 15)
            imageColor3 (copy, index: 16)
            child3 (copy, index: 17)
            color (copy, index: 18)
            color2 (copy, index: 19)
            ranked2 (copy, index: 20)
            ranked22 (copy, index: 21)
        ]]
        local result
        local result2
        local ranked = Instance.new("Folder")
        ranked.Name = "Ranked"
        v40.folder = ranked
        v40.centre = v3.Spot(a91, "Ranked", CFrame.new(-90, 0, 0))
        v40.stones = {}
        local centre = v40.centre
        local fontFace = font(a91)
        local clampedValue = math.clamp((a91.quality or 1), 0.4, 1)

        for stoneKey, rank in v26 do
            local v100 = (stoneKey - 2.5) * 0.3839724354387525
            local vector3 = Vector3.new(math.sin(v100) * 16, 0, math.cos(v100) * -16)
            local cf = centre * CFrame.lookAt(vector3, Vector3.new(0, 0, 0))
            local y = ys[stoneKey]
            local v104 = {cf = cf, h = y, rank = rank, frost = 5 < rank, wedges = {}, chips = {}}
            part(ranked, "Base", Vector3.new(4.400000095367432, 0.6000000238418579, 2.5999999046325684), startValue, Enum.Material.Slate).CFrame = cf * CFrame.new(0, 0.3, 0)
            local instance = part(ranked, "Stone" .. rank, Vector3.new(3.6, y, 1.8), startValue, Enum.Material.Slate)
            instance.CFrame = cf * CFrame.new(0, y / 2, 0) * CFrame.Angles(0, 0, (math.rad((hash(stoneKey, 2) - 0.5) * 2)))
            part(ranked, "Cap", Vector3.new(3.9000000953674316, 0.4000000059604645, 2.0999999046325684), color32, Enum.Material.Snow).CFrame = cf * CFrame.new(0, y + 0.15, 0)
            local instance2 = part(ranked, "Face", Vector3.new(4.400000095367432, 6.199999809265137, 0.05000000074505806), startValue)
            instance2.Transparency = 1
            instance2.CFrame = cf * CFrame.new(0, y - 3.3, -0.9400000000000001)

            local face = Instance.new("SurfaceGui")
            face.Name = "Face"
            face.Face = Enum.NormalId.Front
            face.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
            face.PixelsPerStud = 50
            face.LightInfluence = 0
            face.AlwaysOnTop = false
            face.MaxDistance = 300
            face.Parent = instance

            local group = Instance.new("CanvasGroup")
            group.Name = "Group"
            group.BackgroundTransparency = 1
            group.AnchorPoint = Vector2.new(0.5, 0.5)
            group.Size = UDim2.fromOffset(220.00000000000003, 310)
            group.Position = UDim2.new(0.5, 0, 0, 165)
            group.GroupTransparency = 1
            group.Parent = face
            local imageColor32 = child4.Color(rank)
            local glow = Instance.new("ImageLabel")
            glow.Name = "Glow"
            glow.BackgroundTransparency = 1
            glow.AnchorPoint = Vector2.new(0.5, 0.5)
            glow.Size = UDim2.fromOffset(220, 220)
            glow.Position = UDim2.fromScale(0.5, 0.36)
            glow.Image = "rbxassetid://97800992243662"
            glow.ImageColor3 = imageColor32
            glow.ImageTransparency = 0.5
            glow.Parent = group
            local emblem = child4.Emblem(rank, 170, {ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Parent = group})
            local number = tonumber(child.Get(rank).trophies) or 0
            local after = child.SeasonCompress(number)
            local floor = Instance.new("TextLabel")
            floor.Name = "Floor"
            floor.BackgroundTransparency = 1
            floor.AnchorPoint = Vector2.new(0.5, 0.5)
            floor.Size = UDim2.new(1, 0, 0, 64)
            floor.Position = UDim2.fromScale(0.5, 0.84)
            floor.FontFace = fontFace
            floor.TextSize = 56
            floor.TextColor3 = startValue2
            floor.Text = fmt(a91, number)
            floor.AutoLocalize = false
            floor.ZIndex = 3
            floor.Parent = group

            local uiStroke = Instance.new("UIStroke")
            uiStroke.Color = Color3.fromRGB(8, 14, 36)
            uiStroke.Thickness = 3
            uiStroke.Transparency = 0.3
            uiStroke.Parent = floor

            local frost = Instance.new("Frame")
            frost.Name = "Frost"
            frost.AnchorPoint = Vector2.new(0.5, 1)
            frost.Position = UDim2.fromScale(0.5, 1)
            frost.Size = UDim2.fromScale(1, 0)
            frost.BackgroundColor3 = Color3.fromRGB(196, 226, 246)
            frost.BackgroundTransparency = 0.45
            frost.BorderSizePixel = 0
            frost.ZIndex = 5
            frost.Visible = false
            frost.Parent = face

            for index = 1, 7 do
                local crystal = Instance.new("ImageLabel")
                crystal.Name = "Crystal"
                crystal.BackgroundTransparency = 1
                crystal.AnchorPoint = Vector2.new(0.5, 0.5)
                local flooredValue = math.floor(46 + (60 * hash(index, stoneKey + 21)))
                crystal.Size = UDim2.fromOffset(flooredValue, flooredValue)
                crystal.Position = UDim2.fromScale(0.1 + (0.8 * hash(index, stoneKey + 22)), 0.08 + (0.86 * hash(index, stoneKey + 23)))
                crystal.Rotation = 360 * hash(index, stoneKey + 24)
                crystal.Image = v37[(index % #v37) + 1]
                crystal.ImageColor3 = Color3.fromRGB(236, 246, 255)
                crystal.ImageTransparency = 0.62
                crystal.ZIndex = 6
                crystal.Parent = frost
            end

            for index = 1, 6 do
                local edge = Instance.new("ImageLabel")
                edge.Name = "Edge"
                edge.BackgroundTransparency = 1
                edge.AnchorPoint = Vector2.new(0.5, 0.78)
                local flooredValue = math.floor(70 + (50 * hash(index, stoneKey + 31)))
                edge.Size = UDim2.fromOffset(flooredValue, flooredValue)
                edge.Position = UDim2.fromScale(((index - 0.5) / 6) + ((hash(index, stoneKey + 32) - 0.5) * 0.08), 0)
                edge.Rotation = (hash(index, stoneKey + 33) - 0.5) * 40
                edge.Image = v38[(index % #v38) + 1]
                edge.ImageColor3 = Color3.fromRGB(226, 242, 255)
                edge.ImageTransparency = 0.1
                edge.ZIndex = 7
                edge.Parent = frost
            end

            local uiGradient = Instance.new("UIGradient")
            uiGradient.Rotation = 90
            uiGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.08, 0.55), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 0.15)})
            uiGradient.Parent = frost
            v104.frostUI = frost
            v104.group = group
            v104.emblem = emblem
            v104.glow = glow
            v104.num = floor
            v104.floor = number
            v104.after = after
            v104.text = floor.Text

            if v104.frost then
                v104.body = instance

                for chipKey = 1, math.floor((clampedValue * 8) + 0.5) do
                    local instance3 = part(ranked, "Chip", Vector3.new(0.10000000149011612, 0.10000000149011612, 0.10000000149011612), imageColor3)
                    instance3.Transparency = 1

                    local billboardGui = Instance.new("BillboardGui")
                    billboardGui.Size = UDim2.fromScale(0.5 + (0.6 * hash(chipKey, stoneKey + 9)), 0.5 + (0.6 * hash(chipKey, stoneKey + 9)))
                    billboardGui.LightInfluence = 0.3
                    billboardGui.Enabled = false
                    billboardGui.Parent = instance3

                    local img = Instance.new("ImageLabel")
                    img.BackgroundTransparency = 1
                    img.Size = UDim2.fromScale(1, 1)
                    img.Image = v38[(chipKey % #v38) + 1]
                    img.ImageColor3 = imageColor3
                    img.Parent = billboardGui
                    v104.chips[chipKey] = {part = instance3, bb = billboardGui, img = img}
                end
            end

            v40.stones[stoneKey] = v104
        end

        local word = child3.word
        local v129 = "RANKED RESET"
        local success, result3 = pcall(
            function()
                --[[
                  line: 81
                  upvalues:
                    a91 (copy, index: 1)
                    v129 (copy, index: 2)
                ]]
                return a91.ctx.Loc.T(v129)
            end
        )

        if not success or type(result3) ~= "string" then
            result = "RANKED RESET"
        else
            result = result3
        end

        v40.kicker = word("RankedKicker", result, {font = "Heavy", tracking = 0.16, size = child3.KICK, color = color})
        local word2 = child3.word
        local v133 = "TROPHIES ABOVE DIAMOND LOWERED"
        local success2, result4 = pcall(
            function()
                --[[
                  line: 81
                  upvalues:
                    a91 (copy, index: 1)
                    v133 (copy, index: 2)
                ]]
                return a91.ctx.Loc.T(v133)
            end
        )

        if not success2 or type(result4) ~= "string" then
            result2 = "TROPHIES ABOVE DIAMOND LOWERED"
        else
            result2 = result4
        end

        v40.line = word2("RankedLine", result2, {size = 60, font = "Heavy", tracking = 0.04, color = color2})
        v40.mine = nil
        v40.mineTo = nil
        v40.mineText = ""
        local notice = a91.notice

        if notice and tonumber(notice.from) and tonumber(notice.to) then
            local v137
            local number = tonumber(notice.from)
            local number2 = tonumber(notice.to)
            local color3 = child4.Color(child.RankOf(number))
            local uppercaseText = string.upper(child.Get(child.RankOf(number)).name)
            local success3, result5 = pcall(
                function()
                    --[[
                      line: 81
                      upvalues:
                        a91 (copy, index: 1)
                        uppercaseText (copy, index: 2)
                    ]]
                    return a91.ctx.Loc.T(uppercaseText)
                end
            )

            if not success3 or type(result5) ~= "string" then
                v137 = uppercaseText
            else
                v137 = result5
            end

            v40.mineText = v137 .. "   " .. fmt(a91, number)
            v40.mine = child3.word("RankedMine", v40.mineText, {size = 80, font = "Display", tracking = 0.04, color = color3})

            function v40.rankWord(flooredValue: number)
                --[[
                  name: rankWord
                  line: 349
                  upvalues:
                    a91 (copy, index: 1)
                    child (copy, index: 2)
                    fmt (copy, index: 3)
                ]]
                local v145
                local v146 = a91
                local uppercaseText = string.upper(child.Get(child.RankOf(flooredValue)).name)
                local success, result = pcall(
                    function()
                        --[[
                          line: 81
                          upvalues:
                            v146 (copy, index: 1)
                            uppercaseText (copy, index: 2)
                        ]]
                        return v146.ctx.Loc.T(uppercaseText)
                    end
                )

                if not success or type(result) ~= "string" then
                    v145 = uppercaseText
                else
                    v145 = result
                end

                return v145 .. "   " .. fmt(a91, flooredValue)
            end

            if v40.mine and type(v40.mine.text) ~= "function" then
                local v150
                local word3 = child3.word
                local uppercaseText2 = string.upper(child.Get(child.RankOf(number2)).name)
                local success4, result6 = pcall(
                    function()
                        --[[
                          line: 81
                          upvalues:
                            a91 (copy, index: 1)
                            uppercaseText2 (copy, index: 2)
                        ]]
                        return a91.ctx.Loc.T(uppercaseText2)
                    end
                )

                if not success4 or type(result6) ~= "string" then
                    v150 = uppercaseText2
                else
                    v150 = result6
                end

                v40.mineTo = word3("RankedMineTo", v150 .. "   " .. fmt(a91, number2), {size = 80, font = "Display", tracking = 0.04, color = child4.Color(child.RankOf(number2))})
            end
        end

        a91.shake(0.5, ranked2)
        a91.shake(0.35, ranked22)
    end),
    show = (function(a155, a156)
        --[[
          name: show
          line: 367
          upvalues:
            v40 (copy, index: 1)
            child3 (copy, index: 2)
        ]]
        if v40.folder then
            v40.folder.Parent = if a156 then a155.root else nil
        end

        if not a156 then
            local kicker = v40.kicker
            local udim2 = UDim2.fromScale(0.5, child3.KICK_Y)

            if kicker then
                kicker.set(0, udim2, 1, 1)
            end

            local line = v40.line
            local udim22 = UDim2.fromScale(0.5, child3.LINE_Y)

            if line then
                line.set(0, udim22, 1, 1)
            end

            local mine = v40.mine
            local udim23 = UDim2.fromScale(0.5, 0.77)

            if mine then
                mine.set(0, udim23, 1, 1)
            end

            local mineTo = v40.mineTo
            local udim24 = UDim2.fromScale(0.5, 0.77)

            if mineTo then
                mineTo.set(0, udim24, 1, 1)
            end
        end
    end),
    render = (function(a165, a166: number, a167)
        --[[
          name: render
          line: 379
          upvalues:
            child2 (copy, index: 1)
            hold (copy, index: 2)
            fall (copy, index: 3)
            easeLerp (copy, index: 4)
            smooth (copy, index: 5)
            seg (copy, index: 6)
            v40 (copy, index: 7)
            ranked2 (copy, index: 8)
            ranked22 (copy, index: 9)
            outBack (copy, index: 10)
            startValue (copy, index: 11)
            targetValue4 (copy, index: 12)
            targetValue2 (copy, index: 13)
            child4 (copy, index: 14)
            targetValue (copy, index: 15)
            fmt (copy, index: 16)
            startValue2 (copy, index: 17)
            targetValue3 (copy, index: 18)
            hash (copy, index: 19)
            outCubic (copy, index: 20)
            child3 (copy, index: 21)
        ]]
        if a165.me then
            pcall(child2.Visible, a165.me, false)
        end

        local v168 = math.min(a166, hold)

        if hold <= a166 then
            a165.slowmo(0)
        elseif fall <= a166 then
            a165.slowmo(easeLerp(1, 0.4, smooth(seg(a166, fall, hold - fall))))
        end

        for v169, stone in v40.stones do
            local v171 = if v169 <= 2 then ranked2 else ranked22
            local v172 = v171 + ((v169 - 1) % 2) * 0.06
            local v173 = seg(v168, v172, 0.3)
            local v174 = smooth(seg(v168, v172, 0.1))
            stone.group.GroupTransparency = 1 - v174
            local interpolatedValue = easeLerp(0.6, 0.36, outBack(v173, 2.2))
            stone.emblem.Position = UDim2.fromScale(0.5, interpolatedValue)
            stone.glow.Position = UDim2.fromScale(0.5, interpolatedValue)
            stone.glow.ImageTransparency = easeLerp(0.15, 0.5, seg(v168, v172 + 0.05, 0.4))

            if stone.frost then
                local v176 = fall + (v169 - 2) * 0.14
                local alpha = smooth(seg(v168, v176, hold - v176))
                local v178 = alpha * (stone.h + 0.35)
                stone.body.Color = startValue:Lerp(targetValue4, alpha)
                stone.body.Reflectance = 0.12 * alpha
                local clampedValue = math.clamp(v178 / stone.h, 0, 1)
                stone.frostUI.Visible = 0.001 < clampedValue
                stone.frostUI.Size = UDim2.fromScale(1, clampedValue)
                stone.group.GroupColor3 = Color3.new(1, 1, 1):Lerp(targetValue2, alpha)
                stone.glow.ImageColor3 = child4.Color(stone.rank):Lerp(targetValue, alpha)
                local v180 = smooth(seg(v168, v176, (hold - 0.15) - v176))
                local text = fmt(a165, (math.floor(easeLerp(stone.floor, stone.after, v180) + 0.5)))

                if text ~= stone.text then
                    stone.text = text
                    stone.num.Text = text
                end

                stone.num.TextColor3 = startValue2:Lerp(targetValue3, alpha)
                v176 = v168 - (v176 + ((hold - v176) * 0.72))

                for v182, chip in stone.chips do
                    local v184 = Vector3.new((hash(v182, v169 + 3) - 0.5) * 3.2, (stone.h - 1.2) + (hash(v182, v169 + 4) * 1.4), -1.1) + (Vector3.new((hash(v182, v169 + 5) - 0.5) * 9, 4 + (5 * hash(v182, v169 + 6)), -(3 + (4 * hash(v182, v169 + 7)))) * v176) - Vector3.new(0, (v176 * 15) * v176, 0)

                    if not (0 <= v176) or not (0.15 < v184.Y) then
                        chip.bb.Enabled = false
                    else
                        chip.bb.Enabled = true
                        chip.part.CFrame = stone.cf * CFrame.new(v184)
                        chip.img.Rotation = (v176 * 420 + (90 * v182)) % 360
                    end
                end
            end
        end

        local v185 = seg(v168, ranked2, 0.12)
        local v186 = outCubic(v185)
        local interpolatedValue = easeLerp(1.3, 1, outCubic(v185))
        local kicker = v40.kicker
        local udim2 = UDim2.fromScale(0.5, child3.KICK_Y)

        if kicker then
            kicker.set(v186, udim2, 1, interpolatedValue)
        end

        local v190 = seg(v168, ranked22, 0.12)
        local v191 = outCubic(v190)
        local interpolatedValue2 = easeLerp(1.3, 1, outCubic(v190))
        local line = v40.line
        local udim22 = UDim2.fromScale(0.5, child3.LINE_Y)

        if line then
            line.set(v191, udim22, 1, interpolatedValue2)
        end

        local notice = a165.notice

        if v40.mine and notice then
            local number = tonumber(notice.from) or 0
            local number2 = tonumber(notice.to) or 0
            local v198 = smooth(seg(v168, fall, (hold - fall) - 0.15))
            local v199 = seg(v168, ranked22 + 0.08, 0.12)
            local v200 = outCubic(v199)
            local interpolatedValue3 = easeLerp(1.3, 1, outCubic(v199))
            local udim23 = UDim2.fromScale(0.5, child3.LINE_Y - 0.11)

            if v40.mineTo then
                local v203 = 1 <= v198
                local mine = v40.mine
                local v205 = v203 and 0 or v200

                if mine then
                    mine.set(v205, udim23, 1, interpolatedValue3)
                end

                local mineTo = v40.mineTo
                local v207 = v203 and 1 or 0
                local v208 = not v203 and 1 or easeLerp(1.08, 1, seg(v168, hold - 0.15, 0.12))

                if mineTo then
                    mineTo.set(v207, udim23, v208, 1)
                end
            else
                local flooredValue = math.floor(easeLerp(number, number2, v198) + 0.5)
                local mineText = v40.rankWord(flooredValue)

                if mineText ~= v40.mineText then
                    v40.mineText = mineText
                    pcall(v40.mine.text, mineText)
                end

                if const mine = v40.mine then
                    mine.set(v200, udim23, 1, interpolatedValue3)
                end
            end
        end

        local v212 = fall - ranked2
        local v213 = hold - fall
        local v214 = 1 / (v212 + (v213 / 3))
        local v215 = if v168 < fall then v214 * math.max(0, v168 - ranked2) else v214 * v212 + (v214 * v213) / 3 * outCubic(seg(v168, fall, v213))
        local rotationY = math.rad((easeLerp(14, -10, v215)))
        local vector3 = CFrame.Angles(0, rotationY, 0) * Vector3.new(0, 2, easeLerp(4, 2.5, v215))
        local vector32 = CFrame.Angles(0, rotationY * 0.5, 0) * Vector3.new(0, 4.800000190734863, -16)

        return {fov = 45, cf = v40.centre * CFrame.lookAt(vector3, vector32)}
    end),
    cleanup = (function(a219)
        --[[
          name: cleanup
          line: 481
          upvalues:
            v40 (copy, index: 1)
        ]]
        if v40.folder then
            v40.folder:Destroy()
        end

        v40.folder = nil
        v40.stones = {}
        v40.mine = nil
        v40.mineTo = nil
    end)
}