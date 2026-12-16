local replicatedStorage = game:GetService("ReplicatedStorage")
local textService = game:GetService("TextService")
local shared = replicatedStorage:WaitForChild("Shared")
local Season = require(shared:WaitForChild("Season"))
local parent = script.Parent.Parent
local parent2 = parent.Parent
local TrailerCut = require(parent2:WaitForChild("TrailerCut"))
local childName = "LetterLayout"
local child = require(parent2:WaitForChild(childName))
local Actors = require(parent:WaitForChild("Actors"))
local Titles = require(parent:WaitForChild("Titles"))
local childName2 = "Stage"
local child2 = require(parent:WaitForChild(childName2))
local hit = TrailerCut.HIT
local stab = TrailerCut.STAB
local to = TrailerCut.BARS[2]

local function cap(a18)
    --[[
      name: cap
      line: 29
    ]]
    return Color3.new(math.min(a18.R, 0.93), math.min(a18.G, 0.93), (math.min(a18.B, 0.93)))
end

local colors = Season.COLORS
local aurora = colors.Aurora
local startValue = Color3.new(math.min(aurora.R, 0.93), math.min(aurora.G, 0.93), (math.min(aurora.B, 0.93)))
local color3 = Color3.fromRGB(220, 234, 242)
local titleIce = Color3.new(math.min(color3.R, 0.93), math.min(color3.G, 0.93), (math.min(color3.B, 0.93)))
local interpolatedValue = startValue:Lerp(Color3.fromRGB(206, 226, 246), 0.35)
local color = Color3.new(math.min(interpolatedValue.R, 0.93), math.min(interpolatedValue.G, 0.93), (math.min(interpolatedValue.B, 0.93)))

local function clamp01(a27: number)
    --[[
      name: clamp01
      line: 43
    ]]
    return (math.clamp(a27, 0, 1))
end

local function seg(a29, a30, a31)
    --[[
      name: seg
      line: 46
    ]]
    return (math.clamp((a29 - a30) / a31, 0, 1))
end

local function lerp(a33, a34, a35)
    --[[
      name: lerp
      line: 49
    ]]
    return a33 + ((a34 - a33) * a35)
end

local function outCubic(a37)
    --[[
      name: outCubic
      line: 52
    ]]
    return 1 - ((1 - a37) ^ 3)
end

local function outQuint(a39)
    --[[
      name: outQuint
      line: 55
    ]]
    return 1 - ((1 - a39) ^ 5)
end

local function outBack(a41, a42)
    --[[
      name: outBack
      line: 58
    ]]
    local v43 = a42 or 1.70158
    local v44 = a41 - 1

    return 1 + ((((v43 + 1) * v44) * v44) * v44) + ((v43 * v44) * v44)
end

local function smooth(a46)
    --[[
      name: smooth
      line: 63
    ]]
    return a46 * a46 * (3 - (a46 * 2))
end

local function yawPitch(a48)
    --[[
      name: yawPitch
      line: 67
    ]]
    return math.atan2(-a48.X, -a48.Z), (math.asin((math.clamp(a48.Y, -1, 1))))
end

local function aim(vector3: Vector3, a51, a52)
    --[[
      name: aim
      line: 70
    ]]
    return CFrame.new(vector3) * CFrame.fromEulerAnglesYXZ(a52, a51, 0)
end

local function yawLerp(a54, a55, a56)
    --[[
      name: yawLerp
      line: 74
    ]]
    return a54 + (((((a55 - a54) + math.pi) % math.tau) - math.pi) * a56)
end

local function put(a58, a59, a60, a61, a62, a63)
    --[[
      name: put
      line: 82
    ]]
    if a58 then
        a58.set(a59, UDim2.new(0.5, math.floor(a60 + 0.5), 0.5, (math.floor(a61 + 0.5))), a62, a63)
    end
end

local function hide(a65)
    --[[
      name: hide
      line: 87
    ]]
    if a65 then
        a65.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
    end
end

local function canvasH(a67)
    --[[
      name: canvasH
      line: 90
    ]]
    local canvas = a67.canvas

    if canvas and 0 < canvas.Size.Y.Offset then
        return canvas.Size.Y.Offset
    end

    if a67.compact then
        return 750
    end

    return 900
end

local function titleY(a70)
    --[[
      name: titleY
      line: 98
    ]]
    local v71
    local canvas = a70.canvas

    if canvas and 0 < canvas.Size.Y.Offset then
        v71 = canvas.Size.Y.Offset
    else
        v71 = a70.compact and 750 or 900
    end

    return -v71 / 2 + (v71 * 0.25)
end

local function loc(a74, a75)
    --[[
      name: loc
      line: 102
    ]]
    local loc = a74.ctx and a74.ctx.Loc

    if loc and loc.T then
        local success, result = pcall(loc.T, a75)

        if success and type(result) == "string" then
            return result
        end
    end

    return a75
end

local function seasonWord(a80)
    --[[
      name: seasonWord
      line: 116
      upvalues:
        Season (copy, index: 1)
    ]]
    local number = Season.CURRENT and Season.CURRENT.number or 1
    local v82 = "SEASON " .. tostring(number)
    local loc = a80.ctx and a80.ctx.Loc
    local v84 = if loc and loc.Lang then loc.Lang() else "en"

    if v84 == "th" then
        return v82
    end

    local loc2 = a80.ctx and a80.ctx.Loc

    if loc2 and loc2.T then
        local success, result = pcall(loc2.T, v82)

        if success and type(result) == "string" then
            return result
        end
    end

    return v82
end

local function makeLetters(a89, a90, a91, size, color)
    --[[
      name: makeLetters
      line: 127
      upvalues:
        child (copy, index: 1)
        Titles (copy, index: 2)
        textService (copy, index: 3)
    ]]
    local v94 = child.Place(
        a91,
        function(a95)
            --[[
              name: estimate
              line: 128
              upvalues:
                size (copy, index: 1)
            ]]
            local total = 0

            for _, v98 in utf8.codes(a95) do
                local text = utf8.char(v98)
                total += size * ((text ~= " "
                    and (text ~= "I" and (text == "M" and 0.86 or text ~= "W" and 0.68 or 0.86) or 0.32))
                    or 0.3)
            end

            return total
        end
    )

    local v100 = {letters = {}, n = #v94}

    for letterKey, v102 in v94 do
        v100.letters[letterKey] = {h = Titles.word(a90 .. letterKey, v102.char, {font = "Display", tracking = 0, backing = false, size = size, color = color}), x = v102.x}
    end

    task.spawn(
        function()
            --[[
              line: 144
              upvalues:
                a89 (copy, index: 1)
                child (copy, index: 2)
                a91 (copy, index: 3)
                size (copy, index: 4)
                textService (copy, index: 5)
                v100 (copy, index: 6)
            ]]
            local fonts = a89.ctx and a89.ctx.Theme and a89.ctx.Theme.Fonts
            local v104 = fonts and fonts.Display or Font.fromName("BuilderSans", Enum.FontWeight.Heavy)
            local v105 = {}

            pcall(
                function()
                    --[[
                      line: 148
                      upvalues:
                        child (copy, index: 1)
                        a91 (copy, index: 2)
                        v105 (copy, index: 3)
                        v104 (copy, index: 4)
                        size (copy, index: 5)
                        textService (copy, index: 6)
                        v100 (copy, index: 7)
                    ]]
                    local v106 = child.Place(
                        a91,
                        function(text)
                            --[[
                              line: 149
                              upvalues:
                                v105 (copy, index: 1)
                                v104 (copy, index: 2)
                                size (copy, index: 3)
                                textService (copy, index: 4)
                            ]]
                            if v105[text] then
                                return v105[text]
                            end

                            local params = Instance.new("GetTextBoundsParams")
                            params.Text = text
                            params.Font = v104
                            params.Size = size
                            params.Width = 1e+05
                            local x = textService:GetTextBoundsAsync(params).X
                            v105[text] = x

                            return x
                        end
                    )

                    if #v106 == v100.n then
                        for letterKey, v111 in v106 do
                            v100.letters[letterKey].x = v111.x
                        end
                    end
                end
            )
        end
    )

    return v100
end

local function drawLetters(a113, a114, a115, a116, a117, a118, a119)
    --[[
      name: drawLetters
      line: 176
    ]]
    if not a113 then
        return
    end

    local v120 = 0.12 + 0.03 * a113.n
    local v121 = (1 - ((1 - math.clamp((a114 - a115) / v120, 0, 1)) ^ 5)) * -0.30000000000000004 + 1.3

    for v122, letter in a113.letters do
        local v124 = a115 + 0.03 * (v122 - 1)
        local v125 = a114 < v124 and 0 or math.clamp((a114 - v124) / 0.12, 0, 1) * a119
        local v126 = math.clamp((a114 - v124) / 0.2, 0, 1) - 1
        local v127 = 1 + (((2.5 * v126) * v126) * v126) + (1.5 * v126) * v126
        local h = letter.h
        local v129 = a116 + (letter.x * v121) * a118
        local v130 = a117 + ((v127 * 63) + -63) * a118

        if h then
            h.set(v125, UDim2.new(0.5, math.floor(v129 + 0.5), 0.5, (math.floor(v130 + 0.5))), a118, 1)
        end
    end
end

local function hideLetters(a132)
    --[[
      name: hideLetters
      line: 188
    ]]
    if a132 then
        for _, letter in a132.letters do
            if const h = letter.h then
                h.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
            end
        end
    end
end

local v136 = {folder = nil, rim = nil, rimPart = nil, kicker = nil, title = nil, vis = nil}

local function heroAt(a138)
    --[[
      name: heroAt
      line: 207
    ]]
    return a138.heroAt or a138.lobbyAt
end

local function headUp(a140)
    --[[
      name: headUp
      line: 212
    ]]
    local v141 = a140.me
    v141 = v141
    v141 = v141 and v141.model:FindFirstChild("Head")

    if v141 and v141:IsA("BasePart") then
        local y = v141.Position.Y
        local v143 = a140.heroAt or a140.lobbyAt
        local v144 = y - v143.Position.Y

        if 2 < v144 and v144 < 9 then
            return v144
        end
    end

    return 4.5
end

local function shotRise(a146, a147)
    --[[
      name: shotRise
      line: 227
      upvalues:
        hit (copy, index: 1)
    ]]
    local vector3
    local v149 = 1 - (function(...) return (...) ^ 3 end)(((1 - math.clamp((a147 - 0) / hit, 0, 1))))
    local camStart = a146.camStart
    local lookVector = camStart.LookVector
    local vector32 = Vector3.new(lookVector.X, 0, lookVector.Z)
    local lookVector2 = a146.lobbyAt.LookVector
    local vector33 = Vector3.new(lookVector2.X, 0, lookVector2.Z)

    if not (0.01 < vector33.Magnitude) then
        vector3 = Vector3.new(0, 0, -1)
    else
        vector3 = vector33.Unit
    end

    local vector34 = if 0.05 < vector32.Magnitude then vector32.Unit else vector3
    local v156 = math.atan2(-lookVector.X, -lookVector.Z)
    local v157 = math.asin((math.clamp(lookVector.Y, -1, 1)))
    local v158 = math.atan2(-vector3.X, -vector3.Z)
    math.asin((math.clamp(vector3.Y, -1, 1)))
    local v159 = camStart.Position + Vector3.new(0, v149 * 12, 0) + vector34 * (v149 * 10)
    local v160 = v156 + ((((v158 - v156) + math.pi) % math.tau) - math.pi) * v149
    local v161 = v157 + (0.2792526803190927 - v157) * v149
    local cf = CFrame.new(v159) * CFrame.fromEulerAnglesYXZ(v161, v160, 0)
    local v163 = {cf = cf}
    local fovStart = a146.fovStart or 70
    local clampedValue = math.clamp((a147 - 0) / hit, 0, 1)
    local v166 = clampedValue * clampedValue * (3 - (clampedValue * 2))
    v163.fov = fovStart + ((58 - fovStart) * v166)

    return v163
end

local function shotBehind(a168, a169)
    --[[
      name: shotBehind
      line: 245
      upvalues:
        hit (copy, index: 1)
        stab (copy, index: 2)
    ]]
    local v170 = stab - hit
    local clampedValue = math.clamp((a169 - hit) / v170, 0, 1)
    local v172 = (clampedValue + (((1 - ((function(...) return (...) ^ 3 end)(((1 - clampedValue))))) - clampedValue) * 0.4)) * 1.5
    local v173 = a168.heroAt or a168.lobbyAt
    local cf = v173 * CFrame.new(4, 1.2, 14 - v172) * CFrame.fromEulerAnglesYXZ(0.20943951023931956, 0, 0)

    return {fov = 38, cf = cf}
end

local function shotFront(a176, a177, a178)
    --[[
      name: shotFront
      line: 254
      upvalues:
        stab (copy, index: 1)
        to (copy, index: 2)
    ]]
    local v179 = to - stab
    local rotationY = math.rad((math.clamp((a177 - stab) / v179, 0, 1) * 6) + -3)
    local v181 = a176.heroAt or a176.lobbyAt
    local v182 = v181 * CFrame.Angles(0, rotationY, 0)
    local v183 = v182 * Vector3.new(0.6000000238418579, 0.800000011920929, -8.5)
    local v184 = v182 * Vector3.new(1.5, a178 + 0.9, 0)
    local cf = CFrame.lookAt(v183, v184)

    return {fov = 30, cf = cf, dof = {radius = 5, focus = (v184 - v183).Magnitude}}
end

return {
    name = "Night",
    from = 0,
    flat = false,
    to = to,
    preload = {},
    build = (function(a186)
        --[[
          name: build
          line: 273
          upvalues:
            child2 (copy, index: 1)
            v136 (copy, index: 2)
            startValue (copy, index: 3)
            Titles (copy, index: 4)
            Season (copy, index: 5)
            color (copy, index: 6)
            makeLetters (copy, index: 7)
            titleIce (copy, index: 8)
            hit (copy, index: 9)
        ]]
        local v187
        a186.heroAt = if a186.set then child2.Spot(a186, "Hero", CFrame.new()) else nil
        local night = Instance.new("Folder")
        night.Name = "Night"
        v136.folder = night
        local rim = Instance.new("Part")
        rim.Name = "Rim"
        rim.Anchored = true
        rim.CanCollide = false
        rim.CanQuery = false
        rim.CanTouch = false
        rim.CastShadow = false
        rim.Transparency = 1
        rim.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
        local v190 = a186.heroAt or a186.lobbyAt
        rim.CFrame = v190 * CFrame.new(0, 4.8, 2.2)
        local rim2 = Instance.new("PointLight")
        rim2.Color = startValue
        rim2.Brightness = 0.8
        rim2.Range = 12
        rim2.Shadows = false
        rim2.Enabled = false
        rim2.Parent = rim
        rim.Parent = night
        v136.rimPart = rim
        v136.rim = rim2
        local word = Titles.word
        local number = Season.CURRENT and Season.CURRENT.number or 1
        local v194 = "SEASON " .. tostring(number)
        local loc = a186.ctx and a186.ctx.Loc
        local v196 = if loc and loc.Lang then loc.Lang() else "en"

        if v196 ~= "th" then
            local loc2 = a186.ctx and a186.ctx.Loc

            if not loc2 or not loc2.T then
                v187 = v194
            else
                local success, result = pcall(loc2.T, v194)

                if not success or type(result) ~= "string" then
                    v187 = v194
                else
                    v187 = result
                end
            end
        else
            v187 = v194
        end

        v136.kicker = word("NightKicker", v187, {size = 56, font = "Heavy", tracking = 0.2, color = color, anchor = Vector2.new(0.5, 0.5)})
        v136.title = makeLetters(a186, "NightTitle", "LONG NIGHT", 150, titleIce)

        if const kicker = v136.kicker then
            kicker.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
        end

        if const title = v136.title then
            for _, letter in title.letters do
                if const h = letter.h then
                    h.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
                end
            end
        end

        a186.shake(1, hit)
    end),
    show = (function(a205, a206)
        --[[
          name: show
          line: 309
          upvalues:
            v136 (copy, index: 1)
            Actors (copy, index: 2)
        ]]
        v136.vis = nil

        if v136.folder then
            v136.folder.Parent = if a206 then a205.root else nil
        end

        if not a206 then
            if v136.rim then
                v136.rim.Enabled = false
            end

            if const kicker = v136.kicker then
                kicker.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
            end

            if const title = v136.title then
                for _, letter in title.letters do
                    if const h = letter.h then
                        h.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
                    end
                end
            end

            if a205.me then
                pcall(Actors.Visible, a205.me, true)
            end
        end
    end),
    render = (function(a212, a213, a214)
        --[[
          name: render
          line: 327
          upvalues:
            Actors (copy, index: 1)
            hit (copy, index: 2)
            v136 (copy, index: 3)
            headUp (copy, index: 4)
            stab (copy, index: 5)
            to (copy, index: 6)
            drawLetters (copy, index: 7)
            shotRise (copy, index: 8)
            shotBehind (copy, index: 9)
            shotFront (copy, index: 10)
        ]]
        local v215
        local me = a212.me
        local v217 = 4.5

        if me then
            Actors.Place(me, (a212.heroAt or a212.lobbyAt))
            Actors.Arm(me, nil)
            Actors.Pose(me, "idle", a213)
            local vis = hit <= a213

            if v136.vis ~= vis then
                v136.vis = vis
                Actors.Visible(me, vis)
            end

            v217 = headUp(a212)
        end

        local canvas = a212.canvas

        if canvas and 0 < canvas.Size.Y.Offset then
            v215 = canvas.Size.Y.Offset
        else
            v215 = a212.compact and 750 or 900
        end

        local v220 = -v215 / 2 + v215 * 0.25

        if hit <= a213 then
            local v221 = not (stab <= a213) and 1 or math.exp(-(a213 - stab) * 9) * 0.04 + 1
            local v222 = hit + 0.3
            local v223 = to - hit - 0.3
            local clampedValue = math.clamp((a213 - v222) / v223, 0, 1)
            local v225 = v221 * (((clampedValue * clampedValue * (3 - (clampedValue * 2))) * 0.03) + 1)
            drawLetters(v136.title, a213, hit, 0, v220, v225, 1)
            local clampedValue2 = math.clamp((a213 - hit) / 0.12, 0, 1)
            local v227 = (1 - ((1 - math.clamp((a213 - hit) / 0.3, 0, 1)) ^ 5)) * -0.30000000000000004 + 1.3
            local kicker = v136.kicker
            local v229 = v220 - v225 * 119

            if kicker then
                kicker.set(clampedValue2, UDim2.new(0.5, 0, 0.5, (math.floor(v229 + 0.5))), v225, v227)
            end
        else
            if const kicker = v136.kicker then
                kicker.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
            end

            if const title = v136.title then
                for _, letter in title.letters do
                    if const h = letter.h then
                        h.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
                    end
                end
            end
        end

        if v136.rim then
            v136.rim.Enabled = stab <= a213
        end

        if v136.rimPart then
            local rimPart = v136.rimPart
            local v236 = a212.heroAt or a212.lobbyAt
            rimPart.CFrame = v236 * CFrame.new(0, v217 + 0.4, 2.2)
        end

        if a213 < hit then
            return (shotRise(a212, a213))
        end

        if a213 < stab then
            return (shotBehind(a212, a213))
        end

        return (shotFront(a212, a213, v217))
    end),
    cleanup = (function(a237)
        --[[
          name: cleanup
          line: 372
          upvalues:
            v136 (copy, index: 1)
        ]]
        if const kicker = v136.kicker then
            kicker.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
        end

        if const title = v136.title then
            for _, letter in title.letters do
                if const h = letter.h then
                    h.set(0, UDim2.new(0.5, 0, 0.5, 0), 1, 1)
                end
            end
        end

        if v136.folder then
            v136.folder:Destroy()
        end

        v136.folder = nil
        v136.rim = nil
        v136.rimPart = nil
        v136.kicker = nil
        v136.title = nil
    end),
    Letters = {
        TITLE_SIZE = 150,
        make = makeLetters,
        draw = drawLetters,
        hide = hideLetters,
        put = put,
        hideWord = hide,
        titleY = titleY,
        loc = loc,
        seasonNo = (function()
            --[[
              name: seasonNo
              line: 112
              upvalues:
                Season (copy, index: 1)
            ]]
            local number = Season.CURRENT and Season.CURRENT.number or 1
            return (tostring(number))
        end),
        TITLE_ICE = titleIce,
        AURORA = startValue
    }
}