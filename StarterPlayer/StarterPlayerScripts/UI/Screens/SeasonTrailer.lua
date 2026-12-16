local Cinematic
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local soundService = game:GetService("SoundService")
local tweenService = game:GetService("TweenService")
local workspace = game:GetService("Workspace")
local contentProvider = game:GetService("ContentProvider")
local textService = game:GetService("TextService")
local shared = replicatedStorage:WaitForChild("Shared")
local News = require(shared:WaitForChild("News"))
local Season = require(shared:WaitForChild("Season"))
local Skins = require(shared:WaitForChild("Skins"))
local Ranks = require(shared:WaitForChild("Ranks"))
local Sounds = require(shared:WaitForChild("Sounds"))
local Sfx = require(shared:WaitForChild("Sfx"))
local TrailerCut = require(script.Parent.Parent:WaitForChild("TrailerCut"))
local RankArt = require(script.Parent.Parent:WaitForChild("RankArt"))
local HeroText = require(script.Parent.Parent:WaitForChild("HeroText"))
local LetterLayout = require(script.Parent.Parent:WaitForChild("LetterLayout"))
local trailer = script.Parent.Parent:WaitForChild("Trailer")
local Ease = require(trailer:WaitForChild("Ease"))
local success, Cinematic2 = pcall(
    function()
        --[[
          line: 108
          upvalues:
            trailer (copy, index: 1)
        ]]
        return require((trailer:WaitForChild("Cinematic", 10)))
    end
)

if not success or type(Cinematic2) ~= "table" then
    warn("[Trailer] the 3D film is unavailable, the 2D trailer plays: " .. tostring(Cinematic2))
    Cinematic = nil
else
    Cinematic = Cinematic2
end

local v25 = {}
local colors = Season.COLORS
local night = colors.Night
local aurora = colors.Aurora
local ice = colors.Ice
local gold = colors.Gold
local auroraViolet = colors.AuroraViolet
local color3 = Color3.fromRGB(255, 238, 170)
local color32 = Color3.fromRGB(232, 150, 40)
local c = Color3.fromRGB(90, 206, 192)
local color33 = Color3.fromRGB(214, 246, 240)
local c2 = HeroText.Cap(Color3.fromRGB(80, 150, 255))
local v37 = HeroText.Cap(Color3.fromRGB(240, 84, 84))
local beats = TrailerCut.BEATS
local beat = TrailerCut.BEAT
local hit = TrailerCut.HIT
local stab = TrailerCut.STAB
local fall = TrailerCut.FALL
local hold = TrailerCut.GAP[1]
local final = TrailerCut.FINAL
local cues = table.freeze({kick = 9.87, cta = 14, land = 15.6, hit = hit, stab = stab, pass = beats[5], cards = table.freeze({beats[6], beats[7], beats[8]}), crates = beats[9], crate2 = beats[9] + 0.1, ticketsIn = beats[10], tickets = beats[11], duo = beats[13], duoFoes = beats[13] + 0.14, duoLine = beats[14], duoPump = beats[15], ranked = beats[17], ranked2 = beats[18], fall = fall, hold = hold, final = final})
local land2 = cues.land
local beats2 = {{name = "rise", at = 0}, {name = "title", at = cues.hit}, {name = "pass", at = cues.pass}, {name = "crates", at = cues.crates}, {name = "open", at = cues.ticketsIn}, {name = "duo", at = cues.duo}, {name = "ranked", at = cues.ranked}, {name = "reset", at = cues.fall}, {name = "hold", at = cues.hold}, {name = "finale", at = cues.final}}

local function beatAt(a49)
    --[[
      name: beatAt
      line: 181
      upvalues:
        beats2 (copy, index: 1)
    ]]
    local name = "intro"

    for _, v52 in beats2 do
        if v52.at - 0.001 <= a49 then
            name = v52.name
        end
    end

    return name
end

local v53 = {{id = "katana_rime", tier = 20}, {id = "blunderbuss_glacier", tier = 30}}
local v54 = {longnight = "CrateLongNight", hearthfire = "CrateHearthfire"}
local texts = {}

for _, v57 in {"longnight", "hearthfire"} do
    if not Skins.CrateWithdrawn(v57) then
        table.insert(texts, v57)
    end
end

local clamp01 = Ease.clamp01
local seg = Ease.seg
local outBack = Ease.outBack
local outQuint = Ease.outQuint
local outExpo = Ease.outExpo
local easeLerp = Ease.lerp
local slam = Ease.slam
local window = Ease.window
local exitGrow = Ease.exitGrow
local hash = Ease.hash
local c3 = Color3.fromRGB(206, 222, 236)
local v69 = {
    {k = 1, at = cues.hit, c = c3},
    {k = 0.85, at = cues.stab, c = aurora},
    {k = 0.6, at = cues.pass, c = aurora},
    {k = 0.45, at = cues.cards[1], c = ice},
    {k = 0.3, at = cues.cards[2], c = gold},
    {k = 0.5, at = cues.cards[3], c = gold},
    {k = 0.85, at = cues.crates, c = ice},
    {k = 0.7, at = cues.tickets, c = gold},
    {k = 0.85, at = cues.duo, c = c},
    {k = 0.3, at = cues.duoPump, c = c2},
    {k = 0.7, at = cues.kick, c = c},
    {k = 0.8, at = cues.ranked, c = auroraViolet},
    {k = 0.55, at = cues.ranked2, c = auroraViolet},
    {k = 1, at = cues.final, c = c3}
}
local still = Ease.still
local smooth = Ease.smooth

local function scrimLevel(a73)
    --[[
      name: scrimLevel
      line: 241
      upvalues:
        smooth (copy, index: 1)
        seg (copy, index: 2)
        cues (copy, index: 3)
        final (copy, index: 4)
    ]]
    local v74 = 0.93
    v74 += (0.8 - v74) * smooth(seg(a73, cues.pass - 0.2, 0.6))
    v74 += (0.86 - v74) * smooth(seg(a73, cues.ranked - 0.2, 0.6))
    v74 += (0.93 - v74) * smooth(seg(a73, final, 0.5))

    return v74
end

function v25.Init(a75)
    --[[
      name: Init
      line: 250
      upvalues:
        players (copy, index: 1)
        HeroText (copy, index: 2)
        LetterLayout (copy, index: 3)
        textService (copy, index: 4)
        night (copy, index: 5)
        aurora (copy, index: 6)
        ice (copy, index: 7)
        Season (copy, index: 8)
        color3 (copy, index: 9)
        color32 (copy, index: 10)
        gold (copy, index: 11)
        Skins (copy, index: 12)
        v53 (copy, index: 13)
        texts (copy, index: 14)
        v54 (copy, index: 15)
        color33 (copy, index: 16)
        c (copy, index: 17)
        c2 (copy, index: 18)
        v37 (copy, index: 19)
        RankArt (copy, index: 20)
        auroraViolet (copy, index: 21)
        Ranks (copy, index: 22)
        window (copy, index: 23)
        slam (copy, index: 24)
        exitGrow (copy, index: 25)
        seg (copy, index: 26)
        clamp01 (copy, index: 27)
        easeLerp (copy, index: 28)
        outBack (copy, index: 29)
        workspace (copy, index: 30)
        cues (copy, index: 31)
        still (copy, index: 32)
        scrimLevel (copy, index: 33)
        final (copy, index: 34)
        hit (copy, index: 35)
        fall (copy, index: 36)
        hold (copy, index: 37)
        outExpo (copy, index: 38)
        stab (copy, index: 39)
        v69 (copy, index: 40)
        hash (copy, index: 41)
        smooth (copy, index: 42)
        TrailerCut (copy, index: 43)
        outQuint (copy, index: 44)
        beat (copy, index: 45)
        News (copy, index: 46)
        tweenService (copy, index: 47)
        Sounds (copy, index: 48)
        Sfx (copy, index: 49)
        soundService (copy, index: 50)
        contentProvider (copy, index: 51)
        Cinematic (ref,  index: 52)
        land2 (copy, index: 53)
        runService (copy, index: 54)
        beats2 (copy, index: 55)
    ]]
    local ui = a75.UI
    local theme = a75.Theme
    local state = a75.State
    local menuManager = a75.MenuManager
    local colors = theme.Colors
    local fonts = theme.Fonts
    local assets = ui.Assets
    local wallet = a75.Wallet
    local weaponIcon = a75.WeaponIcon
    local localPlayer = players.LocalPlayer
    local udim2FromOffset = UDim2.fromOffset
    local v87 = nil
    local v88 = false
    local debug = false
    local v90 = nil
    local v91 = 0
    local v92 = false
    local v93 = false
    local timestamp = 0
    local v95 = false
    local t = 0
    local v97 = 1
    local renderSteppedConnection = nil
    local sound = nil
    local music = "none"
    local v101 = false
    local v102 = nil
    local runServiceRenderSteppedConnection = nil
    local result = false
    local v105 = false
    local v106 = 1
    local v107 = nil
    local fps = 30
    local v109 = {}

    local function baseOf(a111)
        --[[
          name: baseOf
          line: 287
          upvalues:
            v109 (copy, index: 1)
        ]]
        if const v112 = v109[a111] then
            return v112
        end

        local v113 = {}

        if a111:IsA("GuiObject") then
            v113.BackgroundTransparency = a111.BackgroundTransparency
        end

        if a111:IsA("TextLabel") or a111:IsA("TextButton") then
            v113.TextTransparency = a111.TextTransparency
            v113.TextStrokeTransparency = a111.TextStrokeTransparency
        elseif a111:IsA("ImageLabel") or a111:IsA("ImageButton") or a111:IsA("ViewportFrame") then
            v113.ImageTransparency = a111.ImageTransparency
        elseif a111:IsA("UIStroke") then
            v113.Transparency = a111.Transparency
        end

        v109[a111] = v113

        return v113
    end

    local function fadeOne(a115, a116)
        --[[
          name: fadeOne
          line: 308
          upvalues:
            baseOf (copy, index: 1)
        ]]
        local v117 = baseOf(a115)

        for v118, v119 in v117 do
            if v119 < 1 then
                local v120 = 1 - (1 - v119) * a116

                if a115[v118] == v120 then
                    continue
                end

                a115[v118] = v120
            end
        end
    end

    local function fade(a122, a123)
        --[[
          name: fade
          line: 321
          upvalues:
            fadeOne (copy, index: 1)
        ]]
        local visible = 0.001 < a123

        if a122.Visible ~= visible then
            a122.Visible = visible
        end

        if not visible then
            return
        end

        fadeOne(a122, a123)

        for _, descendant in a122:GetDescendants() do
            fadeOne(descendant, a123)
        end
    end

    local function scaleOf(a128)
        --[[
          name: scaleOf
          line: 334
          upvalues:
            ui (copy, index: 1)
        ]]
        return ui.GetScaleObj(a128, "TrailerScale")
    end

    local function text(parent, text, textSize: number, fontFace, textColor3, options)
        --[[
          name: text
          line: 339
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
        ]]
        local v136 = options or {}
        local newUi = ui.new
        local v138 = {Name = v136.Name or "Text"}
        local v139 = v136.AnchorPoint or Vector2.new(0.5, 0.5)
        v138.AnchorPoint = v139
        local v140 = v136.Position or UDim2.fromScale(0.5, 0.5)
        v138.Position = v140
        local v141 = v136.Size or UDim2.fromOffset(1400, textSize + 12)
        v138.Size = v141
        v138.Text = text
        v138.FontFace = fontFace
        v138.TextSize = textSize
        v138.TextColor3 = textColor3
        v138.TextXAlignment = v136.X or Enum.TextXAlignment.Center
        v138.AutoLocalize = v136.AutoLocalize ~= false
        v138.ZIndex = v136.ZIndex or 5
        v138.Parent = parent
        local parent2 = newUi("TextLabel", v138)
        local textStroke = ui.TextStroke
        local void = colors.Void
        local v145 = not (60 <= textSize) and 1.5 or 3
        textStroke(void, v145, 0.35).Parent = parent2

        return parent2
    end

    local function holder(parent, name, a149: number, a150: number, a151: number, a152: number, a153)
        --[[
          name: holder
          line: 359
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
        ]]
        return ui.new("Frame", {Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, a149, 0.5, a150), Size = udim2FromOffset(a151, a152), ZIndex = a153
            or 4, Parent = parent})
    end

    local function place(a155, a156, a157)
        --[[
          name: place
          line: 362
        ]]
        a155.Position = UDim2.new(0.5, math.floor(a156 + 0.5), 0.5, (math.floor(a157 + 0.5)))
    end

    local function icon(a159, parent, a161: number, options)
        --[[
          name: icon
          line: 365
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
        ]]
        local v163 = options or {}
        local image = ui.Image
        local v165 = {Name = v163.Name or "Icon", AnchorPoint = Vector2.new(0.5, 0.5)}
        local v166 = v163.Position or UDim2.fromScale(0.5, 0.5)
        v165.Position = v166
        v165.Size = udim2FromOffset(a161, a161)
        local v167 = v163.Color or Color3.new(1, 1, 1)
        v165.ImageColor3 = v167
        v165.ImageTransparency = v163.Transparency or 0
        v165.ZIndex = v163.ZIndex or 5
        v165.Parent = parent

        return image((a159 or ""), v165)
    end

    local function chip(parent, name: string, a171: number, a172: number, callback, text2: string, a175)
        --[[
          name: chip
          line: 379
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            text (copy, index: 3)
            fonts (copy, index: 4)
            HeroText (copy, index: 5)
            colors (copy, index: 6)
        ]]
        local v176
        local parent2 = ui.new("Frame", {BackgroundTransparency = 1, ZIndex = 5, Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(a171, a172), Parent = parent})
        local ui2 = ui.new("Frame", {Name = "Art", ZIndex = 6, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = udim2FromOffset(a172 - 8, a172 - 8), Parent = parent2})
        callback(ui2)
        local flooredValue = math.floor(a172 * 0.48)
        local heavy = fonts.Heavy
        local cap = HeroText.Cap

        if a175 then
            v176 = a175
        else
            v176 = colors.Text
        end

        text(parent2, text2, flooredValue, heavy, cap(v176), {ZIndex = 6, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, a172 + 8, 0.5, 0), Size = UDim2.new(1, -(a172 + 20), 1, 0), X = Enum.TextXAlignment.Left})

        return parent2
    end

    local function glowFor(parent, a184, flooredValue: number, flooredValue2: number)
        --[[
          name: glowFor
          line: 396
          upvalues:
            icon (copy, index: 1)
            assets (copy, index: 2)
            HeroText (copy, index: 3)
            udim2FromOffset (copy, index: 4)
        ]]
        local v187 = icon(assets.Icons.Glow, parent, 10, {Name = "Glow", Transparency = 0.55, ZIndex = 4, Color = HeroText.Cap(a184)})
        v187.Size = udim2FromOffset(flooredValue, flooredValue2)
        return v187
    end

    local function heroWord(ui, name: string, a191: string, a192: number, a193, a194, a195, a196: nil)
        --[[
          name: heroWord
          line: 401
          upvalues:
            a75 (copy, index: 1)
            holder (copy, index: 2)
            glowFor (copy, index: 3)
            HeroText (copy, index: 4)
        ]]
        local text = a75.Loc.T(a191)
        local v198 = utf8.len(text) or #text
        local v199 = math.floor((v198 * a192) * 0.64) + 40
        local flooredValue = math.floor(a192 * 1.15)
        local frame = holder(ui, name, 0, 0, v199, flooredValue, 5)
        local glow = glowFor(frame, a195, math.floor(v199 * 1.25), (math.floor(flooredValue * 2.4)))

        if a196 then
            frame.AnchorPoint = Vector2.new(0, 0.5)
        end

        local stack = HeroText.Stack
        local v204 = {ZIndex = 5, X = if a196 then Enum.TextXAlignment.Left else nil}
        local stack2 = stack(frame, text, a192, a193, a194, v204)

        return {frame = frame, stack = stack2, glow = glow}
    end

    local function letterWord(ui2, name: string, a209, a210: number, color3: Color3, a212, a213, a214: boolean?)
        --[[
          name: letterWord
          line: 419
          upvalues:
            holder (copy, index: 1)
            glowFor (copy, index: 2)
            ui (copy, index: 3)
            HeroText (copy, index: 4)
            udim2FromOffset (copy, index: 5)
            fonts (copy, index: 6)
            LetterLayout (copy, index: 7)
            textService (copy, index: 8)
        ]]
        local v215 = math.floor((#a209 * a210) * 0.64) + 40
        local flooredValue = math.floor(a210 * 1.2)
        local v217 = holder(ui2, name, 0, 0, v215, flooredValue, 5)
        glowFor(v217, a213, math.floor(v215 * 1.2), (math.floor(flooredValue * 2.4)))
        local whole = ui.new("Frame", {Name = "Whole", ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = v217})
        local v219 = {ready = false, frame = v217, whole = whole, wholeStack = HeroText.Stack(whole, a209, a210, color3, a212, {ZIndex = 5}), letters = {}}
        local v220 = 0
        local v221 = v220

        for _, v223 in utf8.codes(a209) do
            v221 += 1
            local text = utf8.char(v223)

            if text ~= " " then
                local ui3 = ui.new("Frame", {Visible = false, ZIndex = 5, Name = "L" .. v221, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(a210, flooredValue), Parent = v217})
                local ui4 = nil

                if a214 then
                    ui4 = ui.new("TextLabel", {Name = "Soft", AutoLocalize = false, TextTransparency = 0.3, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = text, FontFace = fonts.Display, TextSize = a210, TextColor3 = HeroText.Cap(color3), Parent = ui3})
                    ui.TextStroke(HeroText.Cap(color3), math.floor(a210 * 0.1), 0.72).Parent = ui4
                end

                local letters = v219.letters
                local v228 = {x = 0, inner = ui3, stack = HeroText.Stack(ui3, text, a210, color3, a212, {ZIndex = 5}), soft = ui4}
                table.insert(letters, v228)
            end
        end

        task.spawn(
            function()
                --[[
                  line: 441
                  upvalues:
                    LetterLayout (copy, index: 1)
                    a209 (copy, index: 2)
                    fonts (copy, index: 3)
                    a210 (copy, index: 4)
                    textService (copy, index: 5)
                    v219 (copy, index: 6)
                    udim2FromOffset (copy, index: 7)
                    flooredValue (copy, index: 8)
                ]]
                local v229 = {}
                local success, result = pcall(
                    function()
                        --[[
                          line: 443
                          upvalues:
                            LetterLayout (copy, index: 1)
                            a209 (copy, index: 2)
                            v229 (copy, index: 3)
                            fonts (copy, index: 4)
                            a210 (copy, index: 5)
                            textService (copy, index: 6)
                        ]]
                        return (LetterLayout.Place(
                            a209,
                            function(text)
                                --[[
                                  line: 444
                                  upvalues:
                                    v229 (copy, index: 1)
                                    fonts (copy, index: 2)
                                    a210 (copy, index: 3)
                                    textService (copy, index: 4)
                                ]]
                                if const v233 = v229[text] then
                                    return v233
                                end

                                local params = Instance.new("GetTextBoundsParams")
                                params.Text = text
                                params.Font = fonts.Display
                                params.Size = a210
                                params.Width = 1e+05
                                local x = textService:GetTextBoundsAsync(params).X
                                v229[text] = x

                                return x
                            end
                        ))
                    end
                )

                if not success or type(result) ~= "table" or #result ~= #v219.letters then
                    warn("[Trailer] letter layout unavailable, the word slams in whole:", result)
                    return
                end

                for letterKey, v237 in result do
                    v219.letters[letterKey].x = v237.x
                    v219.letters[letterKey].inner.Size = udim2FromOffset(math.ceil(v237.w) + 24, flooredValue)
                end

                v219.ready = true
            end
        )

        return v219
    end

    local function build()
        --[[
          name: build
          line: 473
          upvalues:
            v87 (ref,  index: 1)
            ui (copy, index: 2)
            a75 (copy, index: 3)
            night (copy, index: 4)
            colors (copy, index: 5)
            icon (copy, index: 6)
            assets (copy, index: 7)
            aurora (copy, index: 8)
            ice (copy, index: 9)
            udim2FromOffset (copy, index: 10)
            letterWord (copy, index: 11)
            Season (copy, index: 12)
            heroWord (copy, index: 13)
            color3 (copy, index: 14)
            color32 (copy, index: 15)
            gold (copy, index: 16)
            Skins (copy, index: 17)
            holder (copy, index: 18)
            weaponIcon (copy, index: 19)
            text (copy, index: 20)
            fonts (copy, index: 21)
            v53 (copy, index: 22)
            wallet (copy, index: 23)
            texts (copy, index: 24)
            v54 (copy, index: 25)
            chip (copy, index: 26)
            HeroText (copy, index: 27)
            color33 (copy, index: 28)
            c (copy, index: 29)
            c2 (copy, index: 30)
            v37 (copy, index: 31)
            players (copy, index: 32)
            RankArt (copy, index: 33)
            auroraViolet (copy, index: 34)
            Ranks (copy, index: 35)
            baseOf (copy, index: 36)
        ]]
        local v239

        if v87 then
            return
        end

        v87 = {}
        local newUi = ui.new
        local v241 = {Name = "TrailerBack", Visible = false, ZIndex = 2, Size = UDim2.fromScale(1, 1), Parent = ui.BackdropCanvas
            or a75.Canvas.Menus}
        local ui2 = newUi("Frame", v241)
        v87.back = ui2
        v87.fill = ui.new("Frame", {Name = "Fill", BackgroundTransparency = 0, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), Parent = ui2})
        v87.fillGrad = ui.Gradient(night:Lerp(colors.Void, 0.15), colors.Void, 90)
        v87.fillGrad.Parent = v87.fill
        local ui3 = ui.new("Frame", {Name = "Fx", ZIndex = 4, Size = UDim2.fromScale(1, 1), Parent = ui2})
        v87.fx = ui3
        v87.rays = icon(assets.Fx.Rays, ui3, 1500, {Name = "Rays", Transparency = 1, ZIndex = 4, Color = aurora})
        v87.rays.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v87.raysThin = icon(assets.Fx.RaysThin, ui3, 1500, {Name = "RaysThin", Transparency = 1, ZIndex = 4, Color = ice})
        v87.raysThin.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v87.glow = icon(assets.Icons.Glow, ui3, 900, {Name = "Glow", Transparency = 1, ZIndex = 5, Color = aurora})
        v87.ring = icon(assets.Fx.Ring, ui3, 200, {Name = "Ring", Transparency = 1, ZIndex = 6, Color = ice})
        v87.flare = icon(assets.Fx.Flare, ui3, 100, {Name = "Flare", Transparency = 1, ZIndex = 6, Color = ice})
        v87.streak = icon(assets.Fx.Flare, ui3, 100, {Name = "Streak", Transparency = 1, ZIndex = 6, Color = ice})
        v87.flash = ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, ZIndex = 7, Size = UDim2.fromScale(1, 1), BackgroundColor3 = ice, Parent = ui3})
        v87.frost = {}

        for index = 1, 22 do
            local frost = v87.frost
            local v246 = if index % 3 == 0 then assets.Fx.Sparkle else assets.Icons.Glow
            local options = {Transparency = 1, ZIndex = 8, Name = "Frost" .. index, Color = if index % 2 == 0 then ice else aurora}
            frost[index] = icon(v246, ui3, 10, options)
        end

        v87.vignette = ui.Image((assets.Fx.Vignette or ""), {Name = "Vignette", ImageTransparency = 0.15, ZIndex = 9, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = colors.Void, Parent = ui2})
        local ui4 = ui.new("Frame", {Name = "Trailer", Visible = false, Size = UDim2.fromScale(1, 1), Parent = a75.Canvas.Menus})
        v87.root = ui4
        ui.new("TextButton", {Name = "Block", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, Modal = true, ZIndex = 1, Size = UDim2.fromScale(1, 1), Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "Stage", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(1600, 900), Parent = ui4})
        v87.stage = ui5
        v87.fit = ui.GetScaleObj(ui5, "FitScale")
        local ui6 = ui.new("Frame", {Name = "Shaker", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = ui5})
        v87.shaker = ui6
        v87.tTitle = letterWord(ui6, "TitleBig", "LONG NIGHT", 172, Color3.fromRGB(226, 238, 240), aurora, aurora)
        local number = Season.CURRENT and Season.CURRENT.number or 1
        local v252 = "SEASON " .. tostring(number)

        if a75.Loc.Lang() ~= "th" then
            v252 = a75.Loc.T(v252)
        end

        v87.riseWord = letterWord(ui6, "RiseWord", v252, 120, Color3.fromRGB(232, 240, 244), Color3.fromRGB(138, 160, 190), ice, true)
        v87.pEmblemRays = icon(assets.Fx.Rays, ui6, 760, {Name = "PassRays", Transparency = 0.55, ZIndex = 3, Color = aurora})
        v87.pEmblem = icon(assets.Icons.SeasonEmblem, ui6, 420, {Name = "PassEmblem", ZIndex = 5})
        v87.pTitle = heroWord(ui6, "PassTitle", "SEASON PASS", 140, color3, color32, gold)

        local function skinCard(name2: string, skin: string, a256: number, a257: number, a258: number)
            --[[
              name: skinCard
              line: 536
              upvalues:
                Skins (copy, index: 1)
                gold (copy, index: 2)
                holder (copy, index: 3)
                ui6 (copy, index: 4)
                ui (copy, index: 5)
                colors (copy, index: 6)
                night (copy, index: 7)
                icon (copy, index: 8)
                assets (copy, index: 9)
                udim2FromOffset (copy, index: 10)
                weaponIcon (copy, index: 11)
                text (copy, index: 12)
                fonts (copy, index: 13)
            ]]
            local v259 = Skins.Get(skin)
            local v260 = v259 and Skins.Rarity(v259.rarity)
            local v261 = v260 and v260.color or gold
            local v262 = holder(ui6, name2, 0, 0, a257, a258, 4)
            local parent = ui.new("Frame", {Name = "Body", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 4, ui.Corner(22), (ui.Stroke(v261, 3, 0.15)), Parent = v262})
            ui.Gradient(v261:Lerp(colors.Void, 0.3), night:Lerp(colors.Void, 0.35), 90).Parent = parent
            local flooredValue = math.floor(a258 * 0.26)
            local v265 = a258 - flooredValue
            icon(assets.Icons.Glow, parent, math.floor(a257 * 1.15), {Name = "Glow", Transparency = 0.25, ZIndex = 4, Color = v261, Position = UDim2.new(0.5, 0, 0, (math.floor(v265 * 0.5)))})
            local flooredValue2 = math.floor((math.min(a257 * 0.92, v265 * 0.98)))
            local gun = ui.new("Frame", {Name = "Weapon", Rotation = -20, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, (math.floor(v265 * 0.52))), Size = udim2FromOffset(flooredValue2, flooredValue2), Parent = parent})

            if weaponIcon and v259 then
                pcall(weaponIcon.Set, gun, v259.weapon, {outline = false, glow = false, skin = skin})
            end

            local parent2 = ui.new("Frame", {Name = "Footer", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, flooredValue), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, ZIndex = 7, (ui.Corner(22)), Parent = parent})
            ui.new("Frame", {Name = "Edge", BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 7, Size = UDim2.new(1, 0, 0, 22), BackgroundColor3 = colors.Void, Parent = parent2})
            local stringUpper = string.upper
            local v270 = v259 and v259.name or skin
            text(parent2, stringUpper(v270), math.floor(a257 * 0.12), fonts.Display, colors.Text, {Name = "Name", AutoLocalize = false, ZIndex = 8, Position = UDim2.new(0.5, 0, 0, (math.floor(flooredValue * 0.4))), Size = UDim2.new(1, -20, 0, (math.floor(a257 * 0.13)))})
            local name = v260 and v260.name or ""
            text(parent2, "TIER " .. a256 .. "  ·  " .. name, math.floor(a257 * 0.066), fonts.Heavy, v261:Lerp(Color3.new(1, 1, 1), 0.2), {Name = "Tier", ZIndex = 8, Position = UDim2.new(0.5, 0, 0, (math.floor(flooredValue * 0.78))), Size = UDim2.new(1, -20, 0, (math.floor(a257 * 0.08)))})

            return {frame = v262, gun = gun}
        end

        v87.rHero = skinCard("RewardHero", "musket_winter_wolf", 40, 430, 480)
        v87.rHero.frame.ZIndex = 6
        v87.rSide = {}

        for v272, v273 in v53 do
            v87.rSide[v272] = skinCard("Reward" .. v272, v273.id, v273.tier, 330, 380)
        end

        local count = 0
        local v275 = Season.CURRENT and Season.CURRENT.rewards or {}

        for _, v277 in v275 do
            for _, v279 in {v277.free, v277.premium} do
                if type(v279) == "table" and v279.kind == "skin" then
                    count += 1
                end
            end
        end

        local levels = Season.CURRENT and Season.CURRENT.levels
        local number2 = tonumber(levels) or 40
        local v282 = v87
        local t = a75.Loc.T
        local text2 = tostring(number2)

        if not (0 < count) then
            v239 = ""
        else
            v239 = "  ·  " .. count .. " SKINS"
        end

        v282.rLine = text(ui6, t(text2 .. " TIERS" .. v239), 46, fonts.Display, gold, {Name = "RewardsLine", AutoLocalize = false, Size = udim2FromOffset(1200, 56)})
        local v285 = wallet and wallet.COLORS and wallet.COLORS.tickets or gold

        local function imgArt(a287)
            --[[
              name: imgArt
              line: 579
              upvalues:
                icon (copy, index: 1)
            ]]
            return function(parent)
                --[[
                  line: 580
                  upvalues:
                    icon (copy, index: 1)
                    a287 (copy, index: 2)
                ]]
                icon(a287, parent, 10, {ZIndex = 7}).Size = UDim2.fromScale(1, 1)
            end
        end

        v87.cTitle = heroWord(ui6, "CratesTitle", "NEW CRATES", 130, Color3.fromRGB(226, 238, 240), Color3.fromRGB(110, 170, 255), ice)
        v87.cCrates = {}

        for cCrateKey, text3 in texts do
            local success, result = pcall(Skins.Crate, text3)
            local v293 = success and result and result.accent or ice
            local frame = holder(ui6, "Crate_" .. text3, 0, 0, 420, 420, 5)
            icon(assets.Icons.Glow, frame, 520, {Name = "Glow", Transparency = 0.4, ZIndex = 4, Color = v293})
            local hot = icon(assets.Icons.Glow, frame, 420, {Name = "Hot", Transparency = 0.1, ZIndex = 4, Color = v293:Lerp(Color3.new(1, 1, 1), 0.25)})
            local icon3 = assets.Icons[v54[text3] or ""] or ""
            icon(icon3, frame, 420, {Name = "Art", ZIndex = 5})
            local v297 = if success and result and result.name then string.gsub(string.upper(result.name), " CRATE$", "") else string.upper(text3)
            local label = text(ui6, v297, 40, fonts.Display, v293:Lerp(Color3.new(1, 1, 1), 0.25), {AutoLocalize = false, Name = "CrateName_" .. text3, Size = udim2FromOffset(420, 48)})
            v87.cCrates[cCrateKey] = {frame = frame, label = label, hot = hot}
        end

        local v299 = v87
        local ticketStack = assets.Icons.TicketStack
        v299.cChip = chip(
            ui6,
            "OpenWith",
            600,
            92,
            function(parent)
                --[[
                  line: 580
                  upvalues:
                    icon (copy, index: 1)
                    ticketStack (copy, index: 2)
                ]]
                icon(ticketStack, parent, 10, {ZIndex = 7}).Size = UDim2.fromScale(1, 1)
            end,
            "OPEN WITH TICKETS",
            v285
        )
        v87.dKicker = text(ui6, "NEW MODE", 60, fonts.Heavy, HeroText.Cap(Color3.fromRGB(226, 238, 240)), {Name = "DuoKicker", Size = udim2FromOffset(900, 70)})
        v87.dTitle = heroWord(ui6, "DuoTitle", "2V2", 200, color33, Color3.fromRGB(38, 150, 140), c)
        v87.dSide = {}

        for v302, color in {c2, v37} do
            local v304 = icon(assets.Icons.Glow, ui6, 10, {Transparency = 0.55, ZIndex = 3, Name = "DuoSide" .. v302, Color = color})
            v304.Size = udim2FromOffset(1000, 1100)
            v87.dSide[v302] = v304
        end

        v87.dLine = text(ui6, "BRING A FRIEND", 50, fonts.Display, HeroText.Cap(Color3.fromRGB(226, 238, 240)), {Name = "DuoLine", Size = udim2FromOffset(1100, 60)})
        v87.dCards = {}

        for dCardKey = 1, 4 do
            local mine = dCardKey <= 2
            local startValue = if mine then c2 else v37
            local inner = dCardKey == 1 or dCardKey == 3
            local name = "DuoFighter" .. dCardKey
            local v310 = inner and 6 or 5
            local v311 = holder(ui6, name, 0, 0, 210, 210, v310)
            local hot = icon(assets.Icons.Glow, v311, 330, {Name = "Glow", Transparency = 0.35, ZIndex = 4, Color = HeroText.Cap(startValue)})
            local parent = ui.new("ImageLabel", {Name = "Face", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = startValue:Lerp(colors.Void, 0.55), ScaleType = Enum.ScaleType.Crop, Image = "", ZIndex = 5, ui.Corner(105), (ui.Stroke(HeroText.Cap(startValue), 6, 0)), Parent = v311})

            if dCardKey == 1 then
                parent.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", players.LocalPlayer.UserId)
            else
                local icon2 = ui.Icon
                local v315 = HeroText.Cap(startValue:Lerp(Color3.new(1, 1, 1), 0.2))
                local v316 = {Name = "Person", ZIndex = 6, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Parent = parent}
                icon2("person", 0, v315, v316).Size = UDim2.fromScale(0.72, 0.8)
            end

            local tag = nil

            if mine then
                local text4 = dCardKey ~= 1 and "FRIEND" or "YOU"
                tag = text(ui6, text4, 36, fonts.Heavy, HeroText.Cap(startValue:Lerp(Color3.new(1, 1, 1), 0.35)), {Name = "DuoTag" .. dCardKey, Size = udim2FromOffset(260, 44)})
            end

            v87.dCards[dCardKey] = {frame = v311, hot = hot, tag = tag, mine = mine, inner = inner}
        end

        v87.kTitle = heroWord(ui6, "RankedTitle", "RANKED RESET", 130, RankArt.Color(5):Lerp(Color3.new(1, 1, 1), 0.45), RankArt.Color(8), auroraViolet)
        v87.kGeneral = {}
        local v319

        for v320, index in {5, 6, 7, 8} do
            local v322 = holder(ui6, "Rank" .. index, 0, 0, 190, 190, 5)
            icon(assets.Icons.Glow, v322, 260, {Name = "Glow", Transparency = 0.5, ZIndex = 4, Color = RankArt.Color(index)})
            RankArt.Emblem(index, 190, {ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v322})
            local frost = nil

            if 5 < index then
                v319 = {shards = {}, crystals = {}}
                local v324 = v322:FindFirstChild("RankEmblem") or v322:FindFirstChildWhichIsA("Frame")
                v319.base = v324
                local ice2 = RankArt.Emblem(index, 190, {Name = "Frost", ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v322})

                for _, descendant in ice2:GetDescendants() do
                    if descendant:IsA("ImageLabel") then
                        descendant.ImageColor3 = Color3.fromRGB(196, 226, 248)
                    end
                end

                v319.grad = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0)
                v319.grad.Parent = ice2:FindFirstChildWhichIsA("ImageLabel", true) or ice2
                v319.ice = ice2

                for index2 = 1, 7 do
                    local ang = ((index2 / 7) * math.pi) * 2 + index
                    local img = icon(assets.Fx.Gem, v322, 46, {Transparency = 0.15, ZIndex = 7, Name = "Crystal" .. index2, Color = Color3.fromRGB(205, 232, 250)})
                    table.insert(v319.crystals, {img = img, ang = ang})
                end

                for index3 = 1, 6 do
                    local v332 = icon(assets.Fx.Shard, ui6, 34, {Transparency = 0.1, ZIndex = 7, Name = "IceShard" .. index .. "_" .. index3, Color = Color3.fromRGB(215, 236, 250)})
                    table.insert(v319.shards, v332)
                end

                local number3 = tonumber(Ranks.Get(index).trophies) or 0
                local v334 = Ranks.SeasonCompress(number3)
                local ui7 = ui.new("Frame", {Name = "Drop" .. index, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(240, 44), ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui6})
                local v336 = {Name = "Down", LayoutOrder = 1, Parent = ui7}
                ui.Icon("chevDown", 30, Color3.fromRGB(150, 205, 245), v336)

                local function num(layoutOrder: number, a339, textColor3)
                    --[[
                      name: num
                      line: 690
                      upvalues:
                        ui (copy, index: 1)
                        udim2FromOffset (copy, index: 2)
                        fonts (copy, index: 3)
                        ui7 (copy, index: 4)
                        colors (copy, index: 5)
                    ]]
                    local parent = ui.new("TextLabel", {AutoLocalize = false, TextSize = 28, ZIndex = 6, Name = "N" .. layoutOrder, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 40), Text = ui.FormatNumber(a339), FontFace = fonts.Display, TextColor3 = textColor3, LayoutOrder = layoutOrder, Parent = ui7})
                    ui.TextStroke(colors.Void, 2, 0.3).Parent = parent
                end

                num(2, number3, colors.TextDim)
                ui.Icon("chevRight", 20, colors.TextDim, {Name = "To", LayoutOrder = 3, Parent = ui7})
                num(4, v334, HeroText.Cap(ice))
                v319.row = ui7
                frost = v319
            end

            v87.kGeneral[v320] = {frame = v322, index = index, frost = frost}
        end

        v87.kLine = text(ui6, "TROPHIES ABOVE DIAMOND LOWERED", 40, fonts.Heavy, ice, {Name = "RankedLine", Size = udim2FromOffset(1300, 50)})
        v87.kMine = holder(ui6, "RankMine", 0, 0, 280, 280, 5)
        v87.kMineGlow = icon(assets.Icons.Glow, v87.kMine, 400, {Name = "Glow", Transparency = 0.45, ZIndex = 4})
        v87.kMineEmblem = RankArt.Emblem(1, 280, {ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v87.kMine})
        v87.kMineRank = text(ui6, "", 64, fonts.Display, colors.Text, {Name = "RankName", AutoLocalize = false, Size = udim2FromOffset(700, 72), X = Enum.TextXAlignment.Left})
        v87.kMineRow = ui.new("Frame", {Name = "Trophies", AnchorPoint = Vector2.new(0, 0.5), Size = udim2FromOffset(700, 100), ZIndex = 5, (ui.List(Enum.FillDirection.Horizontal, 14, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui6})
        RankArt.Trophy(72, {LayoutOrder = 1, ZIndex = 6, Parent = v87.kMineRow})
        v87.kMineCount = ui.new("TextLabel", {Name = "Count", AutoLocalize = false, Text = "0", TextSize = 96, LayoutOrder = 2, ZIndex = 6, AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 100), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v87.kMineRow})
        ui.TextStroke(colors.Void, 3, 0.35).Parent = v87.kMineCount
        v87.kMineOld = text(ui6, "", 40, fonts.Display, colors.TextMuted, {Name = "Old", AutoLocalize = false, Size = udim2FromOffset(500, 48), X = Enum.TextXAlignment.Left})
        v87.kMineOld.RichText = true
        v87.zRays = icon(assets.Fx.Rays, ui6, 900, {Name = "FinaleRays", Transparency = 0.5, ZIndex = 3, Color = aurora})
        v87.zEmblem = icon(assets.Icons.SeasonEmblem, ui6, 300, {Name = "FinaleEmblem", ZIndex = 5})
        v87.zTitle = letterWord(ui6, "FinaleTitle", "LONG NIGHT", 160, Color3.fromRGB(226, 238, 240), aurora, aurora)
        local v342 = v87
        local number4 = Season.CURRENT and Season.CURRENT.number or 1
        v342.zLine = heroWord(ui6, "FinaleLine", "SEASON " .. tostring(number4) .. " IS LIVE", 64, aurora:Lerp(Color3.new(1, 1, 1), 0.55), aurora, aurora)
        v87.cta = ui.Button({Name = "ViewPass", Text = "VIEW SEASON PASS  ›", TextSize = 28, Style = "Primary", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(440, 78), Parent = ui6})
        v87.cta.Instance.Visible = false
        local v344 = v87
        local instance = v87.cta.Instance
        v344.ctaScale = ui.GetScaleObj(instance, "TrailerScale")
        v87.skip = ui.Button({Name = "Skip", Text = "SKIP  ›", TextSize = 24, Style = "Dark", ZIndex = 20, AnchorPoint = Vector2.new(1, 1), Size = udim2FromOffset(128, 52), Parent = ui4})
        v87.skip.Activated:Connect(
            function()
                --[[
                  line: 725
                  upvalues:
                    v87 (ref, index: 1)
                ]]
                v87.skipFn()
            end
        )
        v87.cta.Activated:Connect(
            function()
                --[[
                  line: 728
                  upvalues:
                    v87 (ref, index: 1)
                ]]
                v87.landFn("Season")
            end
        )

        for _, v347 in {v87.back, v87.root} do
            baseOf(v347)

            for _, descendant in v347:GetDescendants() do
                baseOf(descendant)
            end

            v347.DescendantAdded:Connect(baseOf)
        end
    end

    local function layout()
        --[[
          name: layout
          line: 742
          upvalues:
            v87 (ref,  index: 1)
            ui (copy, index: 2)
            udim2FromOffset (copy, index: 3)
        ]]
        local stageH
        local v352
        local textSize

        if not v87 then
            return
        end

        local v354 = ui.CanvasSize()
        local compact = ui.Compact

        if compact then
            stageH = 750
        else
            stageH = 900
        end

        v87.stage.Size = udim2FromOffset(1600, stageH)
        v87.fit.Scale = math.min(v354.X / 1600, v354.Y / stageH)
        v87.stageH = stageH
        local v356 = math.clamp(v354.X * 0.0225, 12, 44) + 25

        if compact then
            v352 = 168
        else
            v352 = 140
        end

        local v357 = compact and 68 or 56
        v87.skip.Instance.Size = udim2FromOffset(v352, v357)
        v87.skip.Instance.Position = UDim2.new(1, -math.floor(v356), 1, -math.floor((v354.Y * 0.03) + 8))
        local label = v87.skip.Label

        if compact then
            textSize = 28
        else
            textSize = 24
        end

        label.TextSize = textSize
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 760
              upvalues:
                v87 (ref,  index: 1)
                v88 (ref,  index: 2)
                layout (copy, index: 3)
            ]]
            if v87 and v88 then
                layout()
            end
        end
    )

    local function notice()
        --[[
          name: notice
          line: 767
          upvalues:
            v102 (ref,  index: 1)
            state (copy, index: 2)
        ]]
        local notice

        if v102 then
            return v102
        end

        local v361 = state.Profile or {}
        local ranked = v361.ranked

        if type(ranked) == "table" and type(ranked.notice) == "table" then
            notice = ranked.notice
        else
            notice = nil
        end

        if notice and notice.reset ~= false and (tonumber(notice.from) or 0) ~= (tonumber(notice.to) or 0) then
            return notice
        end

        return nil
    end

    local notice2 = nil

    local function heroIn(a365, a366, a367, a368, a369, a370, a371)
        --[[
          name: heroIn
          line: 781
          upvalues:
            window (copy, index: 1)
            fade (copy, index: 2)
            ui (copy, index: 3)
            slam (copy, index: 4)
            exitGrow (copy, index: 5)
            HeroText (copy, index: 6)
            seg (copy, index: 7)
        ]]
        local v372 = window(a366, a367, a368, 0.03, 0.1)
        fade(a365.frame, v372)

        if 0 < v372 then
            a365.frame.Position = UDim2.new(0.5, math.floor(a369 + 0.5), 0.5, (math.floor(a370 + 0.5)))
            local frame = a365.frame
            ui.GetScaleObj(frame, "TrailerScale").Scale = slam(a366, a367, 1.6, 0.26) * (a371 or 1) * exitGrow(a366, a368)
            HeroText.Edge(a365.stack, seg(a366, a367, 0.16))
            HeroText.Sweep(a365.stack, seg(a366, a367 + 0.3, 0.55))
        end

        return v372
    end

    local function lettersIn(a375, a376, a377, a378, a379: number, a380: number, a381)
        --[[
          name: lettersIn
          line: 794
          upvalues:
            window (copy, index: 1)
            fade (copy, index: 2)
            ui (copy, index: 3)
            exitGrow (copy, index: 4)
            slam (copy, index: 5)
            HeroText (copy, index: 6)
            seg (copy, index: 7)
            clamp01 (copy, index: 8)
            easeLerp (copy, index: 9)
            outBack (copy, index: 10)
        ]]
        local v382 = window(a376, a377, a378, 0.02, 0.1)
        fade(a375.frame, v382)

        if v382 <= 0 then
            return v382
        end

        a375.frame.Position = UDim2.new(0.5, math.floor(a379 + 0.5), 0.5, (math.floor(a380 + 0.5)))
        local frame = a375.frame
        ui.GetScaleObj(frame, "TrailerScale").Scale = (a381 or 1) * exitGrow(a376, a378)

        if not a375.ready then
            for _, letter in a375.letters do
                local inner = letter.inner

                if inner.Visible ~= false then
                    inner.Visible = false
                end
            end

            local whole = a375.whole
            ui.GetScaleObj(whole, "TrailerScale").Scale = slam(a376, a377, 1.6, 0.26)
            HeroText.Edge(a375.wholeStack, seg(a376, a377, 0.16))
            HeroText.Sweep(a375.wholeStack, seg(a376, a377 + 0.3, 0.55))

            return v382
        end

        local whole = a375.whole

        if whole.Visible ~= false then
            whole.Visible = false
        end

        local letterCount = #a375.letters

        for v390, letter in a375.letters do
            local v392 = a377 + (v390 - 1) * 0.03
            local v393 = seg(a376, v392, 0.24)
            local v394 = clamp01((a376 - v392) / 0.05)
            fade(letter.inner, v382 * v394)

            if 0 < v394 then
                letter.inner.Position = UDim2.new(0.5, math.floor(letter.x + 0.5), 0.5, (math.floor(easeLerp(-150, 0, outBack(v393, 2.4)) + 0.5)))
                local inner = letter.inner
                ui.GetScaleObj(inner, "TrailerScale").Scale = easeLerp(1.9, 1, outBack(v393, 2.2))
                HeroText.Edge(letter.stack, seg(a376, v392, 0.16))
                HeroText.Sweep(letter.stack, seg(a376, ((a377 + 0.3) + (letterCount * 0.03)) + ((v390 - 1) * 0.035), 0.3))
            end
        end

        return v382
    end

    local function renderCta(a397)
        --[[
          name: renderCta
          line: 829
          upvalues:
            workspace (copy, index: 1)
            v87 (ref,  index: 2)
            cues (copy, index: 3)
            menuManager (copy, index: 4)
            easeLerp (copy, index: 5)
            outBack (copy, index: 6)
            seg (copy, index: 7)
        ]]
        local trailerPromo = workspace:GetAttribute("TrailerPromo") == true

        if v87.skip.Instance.Visible == trailerPromo then
            v87.skip.Instance.Visible = not trailerPromo
        end

        local visible = cues.cta <= a397 and not trailerPromo

        if v87.cta.Instance.Visible ~= visible then
            v87.cta.Instance.Visible = visible

            if visible then
                menuManager.Reselect()
            end
        end

        if visible then
            v87.cta.Instance.Position = UDim2.new(0.5, 0, 0.5, 250)
            v87.ctaScale.Scale = easeLerp(0.5, 1, outBack(seg(a397, cues.cta, 0.3), 2.4))
        end

        local text = visible and "CONTINUE  ›" or "SKIP  ›"

        if v87.skip.Label.Text ~= text then
            v87.skip.Label.Text = text
        end
    end

    local function render(a402)
        --[[
          name: render
          line: 853
          upvalues:
            v87 (ref,  index: 1)
            ui (copy, index: 2)
            still (copy, index: 3)
            v90 (ref,  index: 4)
            seg (copy, index: 5)
            timestamp (ref,  index: 6)
            v97 (ref,  index: 7)
            v106 (ref,  index: 8)
            scrimLevel (copy, index: 9)
            aurora (copy, index: 10)
            cues (copy, index: 11)
            ice (copy, index: 12)
            c (copy, index: 13)
            final (copy, index: 14)
            auroraViolet (copy, index: 15)
            hit (copy, index: 16)
            fall (copy, index: 17)
            easeLerp (copy, index: 18)
            hold (copy, index: 19)
            outExpo (copy, index: 20)
            stab (copy, index: 21)
            udim2FromOffset (copy, index: 22)
            v69 (copy, index: 23)
            hash (copy, index: 24)
            smooth (copy, index: 25)
            TrailerCut (copy, index: 26)
            window (copy, index: 27)
            fade (copy, index: 28)
            outBack (copy, index: 29)
            exitGrow (copy, index: 30)
            HeroText (copy, index: 31)
            lettersIn (copy, index: 32)
            outQuint (copy, index: 33)
            heroIn (copy, index: 34)
            slam (copy, index: 35)
            notice2 (ref,  index: 36)
            Ranks (copy, index: 37)
            RankArt (copy, index: 38)
            a75 (copy, index: 39)
            clamp01 (copy, index: 40)
            beat (copy, index: 41)
            renderCta (copy, index: 42)
        ]]
        local v403
        local interpolatedValue
        local v405
        local card
        local v407
        local v408 = (v87.stageH or 900) / 2
        local compact = ui.Compact
        local v410 = still(a402)
        local v411 = v90 and 1 or seg(os.clock(), timestamp, 0.35)

        do
            local v412 = v411 * v97 * v106
            v87.fill.BackgroundTransparency = 1 - (scrimLevel(a402) * v412)
            v87.vignette.ImageTransparency = 1 - (0.85 * v412)
        end

        local v413 = aurora

        if cues.crates <= a402 and a402 < cues.duo then
            v413 = ice
        elseif cues.duo <= a402 and a402 < cues.ranked then
            v413 = c
        elseif cues.ranked <= a402 then
            v413 = if a402 < final then auroraViolet else aurora
        else
            v413 = aurora
        end

        local v414 = not (a402 < hit) and 1 or 0

        if fall <= a402 and a402 < final then
            v414 *= easeLerp(1, 0.2, seg(a402, fall, hold - fall))
        end

        do
            local scale = 1

            if final <= a402 then
                scale = easeLerp(0.35, 1, outExpo(seg(a402, final, 0.5)))
            elseif hit <= a402 then
                scale = easeLerp(0.35, 1, outExpo(seg(a402, hit, 0.5)))

                if stab <= a402 and a402 < cues.pass then
                    local v416 = math.exp(-(a402 - stab) * 4)
                    scale += v416 * 0.35
                    v414 *= (v416 * 0.8) + 1
                end
            end

            v87.rays.ImageColor3 = v413
            v87.rays.Rotation = v410 * 9
            v87.rays.ImageTransparency = 1 - math.min(v414 * 0.16, 0.4)

            do
                local rays = v87.rays
                ui.GetScaleObj(rays, "TrailerScale").Scale = scale
            end

            v87.raysThin.Rotation = -v410 * 5
            v87.raysThin.ImageTransparency = 1 - math.min(v414 * 0.1, 0.3)

            do
                local raysThin = v87.raysThin
                ui.GetScaleObj(raysThin, "TrailerScale").Scale = scale
            end
        end

        do
            local v419 = seg(a402, 0, hit)
            local v420 = math.min(v414, 1) * 0.22
            local v421 = 900

            if a402 < hit then
                v420 = 0.05 + (0.35 * v419) * v419
                v421 = easeLerp(300, 900, v419)
                v87.glow.ImageColor3 = ice
            else
                v87.glow.ImageColor3 = v413
            end

            if cues.kick <= a402 and a402 < cues.ranked then
                local v422 = seg(a402, cues.kick, cues.ranked - cues.kick)
                v420 = 0.22 + (0.3 * v422) * v422
                v421 = 900 + 400 * v422 * v422
            end

            v87.glow.ImageTransparency = 1 - v420
            v87.glow.Size = udim2FromOffset(v421, v421)
            v403 = nil

            for _, v424 in v69 do
                if v424.at <= a402 then
                    v403 = v424
                end
            end

            do
                local v425 = 0
                local v426 = 0

                if v403 then
                    local v427 = a402 - v403.at
                    local k = v403.k

                    do
                        local v429 = seg(v427, 0, 0.55)
                        v87.ring.Size = udim2FromOffset(easeLerp(160, 1700, outExpo(v429)), easeLerp(160, 1700, outExpo(v429)))
                        v87.ring.ImageColor3 = v403.c
                        v87.ring.ImageTransparency = 1 - (0.55 * k * (1 - v429))
                    end

                    local v430 = seg(v427, 0, 0.42)
                    v87.flare.Size = udim2FromOffset(easeLerp(400, 2600, outExpo(v430)), easeLerp(90, 30, v430))
                    v87.flare.ImageColor3 = v403.c
                    v87.flare.Rotation = v403.at ~= cues.kick and 0 or 104
                    v87.flare.ImageTransparency = 1 - (0.6 * k * (1 - v430))
                    v87.flash.BackgroundColor3 = v403.c
                    v87.flash.BackgroundTransparency = 1 - (0.32 * k * math.exp(-v427 * 11))

                    do
                        local v431 = 14 * k * math.exp(-v427 * 13)
                        v425 = v431 * math.sin((v427 * 95) + (v403.at * 7))
                        v426 = v431 * 0.6 * math.cos((v427 * 77) + (v403.at * 3))
                    end
                else
                    v87.ring.ImageTransparency = 1
                    v87.flare.ImageTransparency = 1
                    v87.flash.BackgroundTransparency = 1
                end

                v87.shaker.Position = UDim2.new(0.5, math.floor(v425 + 0.5), 0.5, (math.floor(v426 + 0.5)))

                if a402 < hit then
                    interpolatedValue = easeLerp(0.15, 1, v419)
                else
                    interpolatedValue = 1
                end
            end

            do
                local v432 = v410 + ((2.4 * v419) * v419) * v419

                for v433, v434 in v87.frost do
                    do
                        local v435 = 0.025 + 0.03 * hash(v433, 1)
                        local v436 = -0.1 + (hash(v433, 2) + (v432 * v435)) % 1.2
                        local v437 = hash(v433, 3) + math.sin((v410 * (0.6 + hash(v433, 4))) + v433) * 0.03
                        local flooredValue = math.floor(6 + (14 * hash(v433, 5)))
                        v434.Position = UDim2.fromScale(v437, v436)
                        v434.Size = udim2FromOffset(flooredValue, flooredValue)
                    end

                    v434.ImageTransparency = 1 - ((0.25 + (0.35 * hash(v433, 6))) * interpolatedValue)
                end
            end
        end

        do
            local v439 = smooth(seg(a402, TrailerCut.RISE, hit - TrailerCut.RISE))
            local v440 = if a402 < hit then 0.12 + 0.5 * v439 else 0.62 * (1 - seg(a402, hit, 0.25))
            local v441 = a402 < TrailerCut.RISE and 0 or v440
            v87.streak.ImageTransparency = 1 - v441
            v87.streak.Size = udim2FromOffset(math.floor((easeLerp(60, 2800, v439))), (math.floor((easeLerp(8, 30, v439)))))

            if v97 < 1 then
                for _, descendant in v87.fx:GetDescendants() do
                    if descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = 1 - ((1 - descendant.ImageTransparency) * v97)
                    elseif descendant:IsA("Frame") then
                        descendant.BackgroundTransparency = 1 - ((1 - descendant.BackgroundTransparency) * v97)
                    end
                end
            end
        end

        do
            local pass = cues.pass
            local riseWord = v87.riseWord
            local v446 = window(a402, 0.05, pass, 0.25, 0.1)
            fade(riseWord.frame, v446)

            if 0 < v446 then
                local v447 = smooth(seg(a402, 0.05, hit - 0.05))
                local v448 = 0.06 + 0.94 * v447
                local v449 = outBack(seg(a402, hit, 0.3), 1.6)
                local v450 = not (stab <= a402) and 1 or math.exp(-(a402 - stab) * 9) * 0.1 + 1

                do
                    local frame = riseWord.frame
                    local interpolatedValue2 = easeLerp(0, -182, v449)
                    frame.Position = UDim2.new(0.5, 0, 0.5, (math.floor(interpolatedValue2 + 0.5)))
                end

                do
                    local frame = riseWord.frame
                    ui.GetScaleObj(frame, "TrailerScale").Scale = easeLerp(easeLerp(0.9, 1, v447), 0.42, v449) * v450 * exitGrow(a402, pass)
                end

                if riseWord.ready then
                    do
                        local whole = riseWord.whole

                        if whole.Visible ~= false then
                            whole.Visible = false
                        end
                    end

                    local v455 = hit <= a402 and 1 or easeLerp(2.6, 1, v447)
                    local v456 = hit <= a402 and 1 or v447 * v447

                    for _, letter in riseWord.letters do
                        fade(letter.inner, v446)
                        letter.inner.Position = UDim2.new(0.5, math.floor((letter.x * v455) + 0.5), 0.5, 0)

                        for _, layer in letter.stack.layers do
                            fade(layer, (v446 * v448) * v456)
                        end

                        if letter.soft then
                            fade(letter.soft, v446 * v448 * (1 - v456))
                        end

                        do
                            local edge = HeroText.Edge
                            local stack = letter.stack
                            local v463 = not (hit <= a402) and 1 or seg(a402, hit, 0.16)
                            edge(stack, v463)
                        end
                    end
                else
                    fade(riseWord.whole, v446 * v448)
                end
            end

            if stab <= a402 then
                v405 = math.exp(-(a402 - stab) * 9) * 0.07 + 1
            else
                v405 = 1
            end

            lettersIn(v87.tTitle, a402, hit, pass, 0, -14, v405 * (1 + (0.035 * seg(a402, hit + 0.5, pass - hit))))
        end

        local pass = cues.pass

        do
            local crates = cues.crates
            local card2 = cues.cards[1]
            local v467 = outQuint(seg(a402, card2 - 0.06, 0.32))
            local v468 = -v408 + 80
            local v469 = window(a402, pass, crates, 0.04, 0.1)
            fade(v87.pEmblem, v469)
            fade(v87.pEmblemRays, v469 * easeLerp(1, 0.5, v467))

            if 0 < v469 then
                do
                    local interpolatedValue3 = easeLerp(-560, -330, v467)
                    local interpolatedValue4 = easeLerp(0, v468, v467)

                    do
                        local pEmblem = v87.pEmblem
                        ui.GetScaleObj(pEmblem, "TrailerScale").Scale = easeLerp(0.25, 1, outBack(seg(a402, pass, 0.32), 2)) * easeLerp(1, 0.3, v467) * exitGrow(a402, crates)
                    end

                    v87.pEmblem.Rotation = easeLerp(-14, 0, outBack(seg(a402, pass, 0.36)))
                    v87.pEmblem.Position = UDim2.new(0.5, math.floor(interpolatedValue3 + 0.5), 0.5, (math.floor(interpolatedValue4 + 0.5)))
                    v87.pEmblemRays.Position = UDim2.new(0.5, math.floor(interpolatedValue3 + 0.5), 0.5, (math.floor(interpolatedValue4 + 0.5)))
                end

                v87.pEmblemRays.Rotation = v410 * 22

                local pEmblemRays = v87.pEmblemRays
                ui.GetScaleObj(pEmblemRays, "TrailerScale").Scale = easeLerp(0.3, 1, outExpo(seg(a402, pass, 0.4))) * easeLerp(1, 0.4, v467)
            end

            heroIn(v87.pTitle, a402, pass + 0.02, crates, easeLerp(190, 60, v467), easeLerp(-10, v468, v467), easeLerp(1, 0.5, v467))
            local v474 = compact and 0.9 or 1

            card = function(a475, a476, a477, a478, a479, a480, a481, a482, a483)
                --[[
                  name: card
                  line: 1040
                  upvalues:
                    window (copy, index: 1)
                    a402 (copy, index: 2)
                    crates (copy, index: 3)
                    fade (copy, index: 4)
                    outBack (copy, index: 5)
                    seg (copy, index: 6)
                    easeLerp (copy, index: 7)
                    v410 (copy, index: 8)
                    slam (copy, index: 9)
                    ui (copy, index: 10)
                    v474 (copy, index: 11)
                    exitGrow (copy, index: 12)
                ]]
                local v484 = window(a402, a476, crates, 0.05, 0.1)
                fade(a475.frame, v484)

                if 0 < v484 then
                    local v485
                    local v486 = outBack(seg(a402, a476, 0.32), 1.6)
                    local frame = a475.frame
                    local interpolatedValue = easeLerp(a479, a477, v486)
                    local interpolatedValue2 = easeLerp(a478 + a480, a478, v486)
                    frame.Position = UDim2.new(0.5, math.floor(interpolatedValue + 0.5), 0.5, (math.floor(interpolatedValue2 + 0.5)))
                    a475.frame.Rotation = easeLerp(a481, 0, v486) + (math.sin((v410 - a476) * 2.2) * 1.2)

                    if a482 then
                        v485 = slam(a402, a476, a482, 0.3)
                    else
                        v485 = 1
                    end

                    local frame2 = a475.frame
                    ui.GetScaleObj(frame2, "TrailerScale").Scale = (v485 * v474) * a483 * exitGrow(a402, crates)
                end
            end

            local v491 = compact and 500 or 470
            local v492 = compact and 40 or 30

            do
                local v493 = 1

                for v494, v495 in {cues.cards[2], cues.cards[3]} do
                    if v495 <= a402 then
                        v493 = 1 + (0.035 * v494 * (1 - outQuint(seg(a402, v495, 0.4)))) + 0.03 * v494
                    end
                end

                do
                    local v496 = math.min(v493, 1.12)

                    do
                        local v497 = 1 - 0.04 * seg(a402, cues.cards[2], 0.3)
                        card(v87.rSide[1], card2, -v491, v492 + 30, -900, 300, -14, nil, v497)
                        card(v87.rSide[2], card2 + 0.08, v491, v492 + 30, 900, 300, 14, nil, v497)
                    end

                    card(v87.rHero, card2 + 0.16, 0, v492, 0, 160, 8, 1.7, v496)
                end

                do
                    local v498 = window(a402, card2 + 0.1, crates, 0.2, 0.1)
                    fade(v87.rLine, v498)

                    if 0 < v498 then
                        do
                            local rLine = v87.rLine
                            local v500 = v408 - 58 + easeLerp(30, 0, outQuint(seg(a402, card2 + 0.1, 0.35)))
                            rLine.Position = UDim2.new(0.5, 0, 0.5, (math.floor(v500 + 0.5)))
                        end

                        local rLine = v87.rLine
                        ui.GetScaleObj(rLine, "TrailerScale").Scale = exitGrow(a402, crates)
                    end
                end
            end
        end

        local crates = cues.crates

        do
            local duo = cues.duo
            local cCrateCount = #v87.cCrates
            heroIn(v87.cTitle, a402, crates, duo, 0, -v408 + 96)

            for v505, cCrate in v87.cCrates do
                local v507 = if v505 == 1 then crates else cues.crate2

                do
                    local v508 = cCrateCount ~= 1 and (v505 ~= 1 and 300 or -300) or 0

                    do
                        local v509 = v508 < 0 and -1100 or 0 < v508 and 1100 or 0

                        do
                            local v510 = window(a402, v507, duo, 0.05, 0.1)
                            fade(cCrate.frame, v510)
                            fade(cCrate.label, v510)
                            fade(cCrate.hot, v510 * 0.15)

                            if 0 < v510 then
                                local v511
                                local v512
                                local v513 = outBack(seg(a402, v507, 0.32), 1.5)
                                local v514 = not (cues.tickets <= a402) and 0
                                    or math.sin(math.pi * seg(a402, cues.tickets + ((v505 - 1) * 0.06), 0.34))
                                local v515 = compact and -10 or 0

                                do
                                    local v516 = v515 + (math.sin(((v410 - v507) * 2.6) + v505) * 10) - v514 * 80
                                    local frame = cCrate.frame
                                    local interpolatedValue5 = easeLerp(v509, v508, v513)
                                    frame.Position = UDim2.new(0.5, math.floor(interpolatedValue5 + 0.5), 0.5, (math.floor(v516 + 0.5)))
                                end

                                local frame = cCrate.frame

                                if not (v508 < 0) then
                                    v511 = 22
                                else
                                    v511 = -22
                                end

                                frame.Rotation = easeLerp(v511, 0, v513) + (math.sin(((v410 - v507) * 2) + v505) * 2)
                                local frame2 = cCrate.frame

                                do
                                    local scaleObj = ui.GetScaleObj(frame2, "TrailerScale")

                                    if compact then
                                        v512 = 0.74
                                    else
                                        v512 = 0.84
                                    end

                                    scaleObj.Scale = v512 * ((v514 * 0.1) + 1) * exitGrow(a402, duo)
                                end

                                local label = cCrate.label
                                local interpolatedValue6 = easeLerp(v509, v508, v513)
                                local v524 = compact and 180 or 205
                                label.Position = UDim2.new(0.5, math.floor(interpolatedValue6 + 0.5), 0.5, (math.floor(v524 + 0.5)))
                            end
                        end
                    end
                end
            end

            do
                local v525 = window(a402, cues.ticketsIn, duo, 0.03, 0.1)
                fade(v87.cChip, v525)

                if 0 < v525 then
                    local v526

                    do
                        local cChip = v87.cChip
                        local v528 = v408 - 80
                        cChip.Position = UDim2.new(0.5, 0, 0.5, (math.floor(v528 + 0.5)))
                    end

                    if cues.tickets <= a402 then
                        v526 = math.sin(math.pi * seg(a402, cues.tickets, 0.3))
                    else
                        v526 = 0
                    end

                    do
                        local cChip = v87.cChip
                        ui.GetScaleObj(cChip, "TrailerScale").Scale = slam(a402, cues.ticketsIn, 1.7, 0.24) * ((v526 * 0.12) + 1) * exitGrow(a402, duo)
                    end
                end
            end
        end

        do
            local duo = cues.duo
            local ranked = cues.ranked
            local v532 = seg(a402, cues.kick, ranked - cues.kick)
            local v533 = v532 * v532
            local v534 = window(a402, duo, ranked, 0.03, 0.1)
            fade(v87.dKicker, v534)

            if 0 < v534 then
                local dKicker = v87.dKicker
                local v536 = -v408
                local v537 = compact and 90 or 110

                do
                    local v538 = v536 + v537
                    dKicker.Position = UDim2.new(0.5, 0, 0.5, (math.floor(v538 + 0.5)))
                end

                do
                    local dKicker2 = v87.dKicker
                    ui.GetScaleObj(dKicker2, "TrailerScale").Scale = slam(a402, duo, 1.4, 0.22) * exitGrow(a402, ranked)
                end
            end

            local v540 = seg(a402, cues.kick, 0.07)
            local v541 = a402 < cues.kick and 0
                or (if v540 < 1 then outQuint(v540) else 1 - outBack(seg(a402, cues.kick + 0.07, 0.35), 1.8))
            heroIn(v87.dTitle, a402, duo, ranked, 0, -20, 1.9 * (1 + (0.25 * v541) + (0.1 * v533)))

            for v542, v543 in v87.dSide do
                do
                    local v544 = v542 ~= 1 and 1 or -1
                    local v545 = if v542 == 1 then duo else cues.duoFoes
                    fade(v543, window(a402, v545, ranked, 0.15, 0.1) * (0.5 + (0.5 * v533)))

                    do
                        local v546 = v544 * easeLerp(640, 470, v533)
                        v543.Position = UDim2.new(0.5, math.floor(v546 + 0.5), 0.5, -30)
                    end
                end
            end

            do
                local v547 = window(a402, cues.duoLine, ranked, 0.03, 0.1)
                fade(v87.dLine, v547)

                if 0 < v547 then
                    local dLine = v87.dLine
                    local v549 = compact and 90 or 120

                    do
                        local v550 = v408 - v549 + easeLerp(30, 0, outQuint(seg(a402, cues.duoLine, 0.35)))
                        dLine.Position = UDim2.new(0.5, 0, 0.5, (math.floor(v550 + 0.5)))
                    end

                    do
                        local dLine2 = v87.dLine
                        ui.GetScaleObj(dLine2, "TrailerScale").Scale = exitGrow(a402, ranked)
                    end
                end
            end

            for v552, dCard in v87.dCards do
                local v554
                local v555 = if dCard.mine then duo + (v552 - 1) * 0.07 else cues.duoFoes + (v552 - 3) * 0.07
                local v556 = dCard.mine and -1 or 1

                do
                    local inner = dCard.inner

                    if inner then
                        v554 = 380
                    else
                        v554 = 560
                    end

                    do
                        local v558 = v556 * v554 * (1 - (0.1 * v533))
                        local v559 = window(a402, v555, ranked, 0.04, 0.1)
                        fade(dCard.frame, v559)

                        if dCard.tag then
                            fade(dCard.tag, v559 * seg(a402, v555 + 0.2, 0.15))
                        end

                        fade(dCard.hot, v559 * (0.35 + (0.65 * v533)))

                        if 0 < v559 then
                            local v560
                            local v561 = outBack(seg(a402, v555, 0.3), 1.6)
                            local v562 = if dCard.mine and cues.duoPump <= a402 then math.sin(math.pi * seg(a402, cues.duoPump + ((v552 - 1) * 0.05), 0.3)) else 0

                            do
                                local v563 = easeLerp(v556 * 1200, v558, v561) - ((v556 * 50) * v541) + 9 * v533 * math.sin((a402 * 60) + (v552 * 2))

                                do
                                    local v564 = math.sin(((v410 - v555) * 2.4) + v552) * 8 + -30
                                    dCard.frame.Position = UDim2.new(0.5, math.floor(v563 + 0.5), 0.5, (math.floor(v564 + 0.5)))
                                end

                                dCard.frame.Rotation = easeLerp(v556 * 25, 0, v561) - ((v556 * 14) * v541) + (6 * v533 * math.sin((a402 * 55) + v552))

                                if compact then
                                    v560 = 0.9
                                else
                                    v560 = 1
                                end

                                do
                                    local v565 = inner and 1 or 0.86

                                    do
                                        local v566 = v560 * v565
                                        local frame = dCard.frame
                                        ui.GetScaleObj(frame, "TrailerScale").Scale = v566 * ((1 + (0.1 * v541)) + (0.06 * v533) + (v562 * 0.12)) * exitGrow(a402, ranked)
                                    end

                                    do
                                        local flooredValue = math.floor((easeLerp(330, 520, v533)))
                                        dCard.hot.Size = udim2FromOffset(flooredValue, flooredValue)
                                    end

                                    if not dCard.tag then
                                        continue
                                    end
                                end

                                dCard.tag.Position = UDim2.new(0.5, math.floor(v563 + 0.5), 0.5, 110)
                            end
                        end
                    end
                end
            end
        end

        local ranked = cues.ranked

        do
            local final2 = final
            local v571 = window(a402, ranked, final2, 0.03, 0)
            fade(v87.kTitle.frame, v571)

            if 0 < v571 then
                do
                    local frame = v87.kTitle.frame
                    local v573 = -v408 + 96
                    frame.Position = UDim2.new(0.5, 0, 0.5, (math.floor(v573 + 0.5)))
                end

                do
                    local frame = v87.kTitle.frame
                    ui.GetScaleObj(frame, "TrailerScale").Scale = slam(a402, ranked, 1.6, 0.26)
                end

                HeroText.Edge(v87.kTitle.stack, seg(a402, ranked, 0.16))
                HeroText.Sweep(v87.kTitle.stack, seg(a402, ranked + 0.3, 0.55))
            end

            do
                local v575 = notice2

                if v575 then
                    v407 = window(a402, ranked + 0.04, final2, 0.05, 0)
                else
                    v407 = 0
                end

                fade(v87.kMine, v407)
                fade(v87.kMineRank, v407)
                fade(v87.kMineRow, v407)

                if 0 < v407 then
                    local number
                    local number2 = tonumber(v575.from) or 0
                    local number3 = tonumber(v575.to) or 0
                    local v579 = smooth(seg(a402, fall, (hold - fall) - 0.15))

                    local flooredValue = math.floor(easeLerp(number2, number3, v579) + 0.5)
                    local rankOf = Ranks.RankOf

                    if not (1 <= v579) then
                        number = number2
                    else
                        number = number3
                    end

                    do
                        local kMineIdx = rankOf(number)

                        if v87.kMineIdx ~= kMineIdx then
                            v87.kMineIdx = kMineIdx
                            RankArt.SetEmblem(v87.kMineEmblem, kMineIdx)

                            local v583 = RankArt.Color(kMineIdx)
                            v87.kMineGlow.ImageColor3 = v583
                            v87.kMineRank.Text = a75.Loc.T(string.upper(Ranks.Get(kMineIdx).name))
                            v87.kMineRank.TextColor3 = v583
                        end
                    end

                    local v584 = if 1 <= v579 and Ranks.RankOf(number3) ~= Ranks.RankOf(number2) then easeLerp(0.9, 1, outQuint(seg(a402, hold - 0.15, 0.15))) else 1
                    v87.kMine.Position = UDim2.new(0.5, -300, 0.5, 30)

                    do
                        local kMine = v87.kMine
                        ui.GetScaleObj(kMine, "TrailerScale").Scale = slam(a402, ranked + 0.04, 1.8, 0.3) * v584
                    end

                    v87.kMineRank.AnchorPoint = Vector2.new(0, 0.5)
                    v87.kMineRow.AnchorPoint = Vector2.new(0, 0.5)

                    do
                        local kMineRank = v87.kMineRank
                        local v587 = -100 + easeLerp(500, 0, outBack(seg(a402, cues.ranked2, 0.3)))
                        kMineRank.Position = UDim2.new(0.5, math.floor(v587 + 0.5), 0.5, -40)
                    end

                    do
                        local kMineRow = v87.kMineRow
                        local v589 = -100 + easeLerp(500, 0, outBack(seg(a402, cues.ranked2 + 0.08, 0.3)))
                        kMineRow.Position = UDim2.new(0.5, math.floor(v589 + 0.5), 0.5, 60)
                    end

                    v87.kMineCount.Text = ui.FormatNumber(flooredValue)
                end

                do
                    local v590 = not v575 and 0 or window(a402, fall, final2, 0.5, 0)
                    fade(v87.kMineOld, v590)

                    if 0 < v590 then
                        v87.kMineOld.Text = "<s>" .. ui.FormatNumber((tonumber(v575.from) or 0)) .. "</s>"
                        v87.kMineOld.AnchorPoint = Vector2.new(0, 0.5)
                        v87.kMineOld.Position = UDim2.new(0.5, -10, 0.5, 140)
                    end
                end

                for v591, v592 in v87.kGeneral do
                    local v593 = if v591 <= 2 then ranked else cues.ranked2

                    do
                        local v594 = v593 + ((v591 - 1) % 2) * 0.06
                        local frost = v592.frost
                        local v596 = fall + (v591 - 2) * 0.14
                        local alpha = if frost then smooth(seg(a402, v596, hold - v596)) else 0
                        local v598 = v575 and 0 or window(a402, v594, final2, 0.04, 0)
                        fade(v592.frame, v598)
                        local v599 = v591 - 2.5
                        local v600 = compact and 270 or 250

                        do
                            local v601 = v599 * v600

                            if 0 < v598 then
                                do
                                    local frame = v592.frame
                                    local v603 = 10 + 30 * alpha
                                    frame.Position = UDim2.new(0.5, math.floor(v601 + 0.5), 0.5, (math.floor(v603 + 0.5)))
                                end

                                do
                                    local frame = v592.frame
                                    ui.GetScaleObj(frame, "TrailerScale").Scale = slam(a402, v594, 2, 0.26) * easeLerp(1, 0.94, alpha)
                                end

                                if frost then
                                    local v605

                                    do
                                        local imageColor3 = Color3.new(1, 1, 1):Lerp(Color3.fromRGB(150, 182, 220), alpha)
                                        local v607 = frost.base and frost.base:GetDescendants() or {}

                                        for _, v609 in v607 do
                                            if v609:IsA("ImageLabel") then
                                                v609.ImageColor3 = imageColor3
                                            end
                                        end
                                    end

                                    do
                                        local v610 = 0.5 * (1 - alpha)
                                        local grad = frost.grad
                                        local newNumberSequence = NumberSequence.new
                                        local numberSequenceKeypoint = NumberSequenceKeypoint.new(0, 0.12)
                                        local numberSequenceKeypoint2 = NumberSequenceKeypoint.new(math.clamp(0.5 - v610, 0.001, 0.498), 0.12)
                                        local newNumberSequenceKeypoint = NumberSequenceKeypoint.new

                                        if not (0.999 <= alpha) then
                                            v605 = 1
                                        else
                                            v605 = 0.12
                                        end

                                        grad.Transparency = newNumberSequence({numberSequenceKeypoint, numberSequenceKeypoint2, newNumberSequenceKeypoint(0.5, v605), NumberSequenceKeypoint.new(math.clamp(0.5 + v610, 0.502, 0.999), 0.12), NumberSequenceKeypoint.new(1, 0.12)})
                                        fade(frost.ice, v598 * math.min(1, alpha * 3))

                                        for v616, crystal in frost.crystals do
                                            do
                                                local v618 = outBack(seg(a402, v596 + (v616 * 0.06), 0.45), 1.4)
                                                fade(crystal.img, v598 * clamp01(v618))

                                                if 0 < v618 then
                                                    do
                                                        local interpolatedValue7 = easeLerp(100, 74, v618)
                                                        crystal.img.Position = UDim2.new(0.5, math.floor(math.cos(crystal.ang) * interpolatedValue7), 0.5, (math.floor(math.sin(crystal.ang) * interpolatedValue7)))
                                                    end

                                                    crystal.img.Rotation = math.deg(crystal.ang) + 90

                                                    local img = crystal.img
                                                    ui.GetScaleObj(img, "TrailerScale").Scale = easeLerp(0.2, 1, v618)
                                                end
                                            end
                                        end
                                    end
                                end
                            end

                            if frost then
                                for v621, shard in frost.shards do
                                    do
                                        local v623 = seg(a402, v596, 0.7)
                                        local v624 = if 0 < v598 and v596 <= a402 then 1 - v623 else 0
                                        fade(shard, v624)

                                        if 0 < v624 then
                                            do
                                                local v625 = ((v621 / #frost.shards) * math.pi) * 2 + v591

                                                do
                                                    local v626 = (80 + (70 * hash(v621, v591))) * outExpo(v623)
                                                    local v627 = v601 + math.cos(v625) * (90 + v626)
                                                    local v628 = 10 + (math.sin(v625) * (90 + v626)) + (60 * v623) * v623
                                                    shard.Position = UDim2.new(0.5, math.floor(v627 + 0.5), 0.5, (math.floor(v628 + 0.5)))
                                                end

                                                shard.Rotation = math.deg(v625) + 90 + (120 * v623)
                                            end

                                            ui.GetScaleObj(shard, "TrailerScale").Scale = 0.7 + (0.6 * hash(v621, v591 + 3))
                                        end
                                    end
                                end

                                do
                                    local v629 = not (0 < v598) and 0 or v598
                                    fade(frost.row, v629)

                                    if not (0 < v629) then
                                        continue
                                    end
                                end

                                local row = frost.row
                                local v631 = (10 + (30 * alpha)) + 132 + easeLerp(-14, 0, outQuint(seg(a402, v594, 0.3)))
                                row.Position = UDim2.new(0.5, math.floor(v601 + 0.5), 0.5, (math.floor(v631 + 0.5)))
                            end
                        end
                    end
                end
            end

            do
                local v632 = window(a402, cues.ranked2, final2, 0.25, 0)
                fade(v87.kLine, v632)

                if 0 < v632 then
                    local kLine = v87.kLine
                    local v634 = v408 - 72 + easeLerp(24, 0, outQuint(seg(a402, cues.ranked2, 0.35)))
                    kLine.Position = UDim2.new(0.5, 0, 0.5, (math.floor(v634 + 0.5)))
                end
            end
        end

        do
            local final3 = final
            local v636 = window(a402, final3, math.huge, 0.03, 0)
            fade(v87.zEmblem, v636)
            fade(v87.zRays, v636)

            if 0 < v636 then
                v87.zEmblem.Position = UDim2.new(0.5, 0, 0.5, -190)
                v87.zRays.Position = UDim2.new(0.5, 0, 0.5, -190)

                do
                    local zEmblem = v87.zEmblem
                    ui.GetScaleObj(zEmblem, "TrailerScale").Scale = slam(a402, final3, 0.2, 0.34) * (1 + (0.03 * seg(a402, final3 + 0.4, 2.5)))
                end

                v87.zRays.Rotation = v410 * 16

                local zRays = v87.zRays
                ui.GetScaleObj(zRays, "TrailerScale").Scale = easeLerp(0.3, 1, outExpo(seg(a402, final3, 0.5)))
            end

            lettersIn(v87.zTitle, a402, final3 + 0.04, math.huge, 0, 30, 1 + (0.025 * seg(a402, final3 + 0.6, 2.5)))
            heroIn(v87.zLine, a402, final3 + beat, math.huge, 0, 138)
            renderCta(a402)
        end
    end

    local function markNewsSeen()
        --[[
          name: markNewsSeen
          line: 1306
          upvalues:
            debug (ref,  index: 1)
            localPlayer (copy, index: 2)
            News (copy, index: 3)
            a75 (copy, index: 4)
        ]]
        if debug then
            return
        end

        local news = localPlayer:GetAttribute("News")

        if news == News.CURRENT then
            a75.Remotes.Fire("NewsAction", "Seen", News.CURRENT)
        end
    end

    local function markRankedSeen()
        --[[
          name: markRankedSeen
          line: 1314
          upvalues:
            v101 (ref,  index: 1)
            debug (ref,  index: 2)
            v102 (ref,  index: 3)
            state (copy, index: 4)
            a75 (copy, index: 5)
        ]]
        if v101 or debug or v102 then
            return
        end

        local notice
        v101 = true
        local v643 = state.Profile or {}
        local ranked = v643.ranked

        if type(ranked) == "table" and type(ranked.notice) == "table" then
            notice = ranked.notice
        else
            notice = nil
        end

        if notice and notice.reset ~= false then
            a75.Remotes.Fire("RankedSeasonAction", "Seen", notice.season)
        end
    end

    local function stopMusic(a646: number)
        --[[
          name: stopMusic
          line: 1326
          upvalues:
            sound (ref,  index: 1)
            tweenService (copy, index: 2)
        ]]
        local instance = sound
        sound = nil

        if instance then
            if not (0 < a646) then
                instance:Destroy()
            else
                local propertyTable = {Volume = 0}
                tweenService:Create(instance, TweenInfo.new(a646, Enum.EasingStyle.Quad), propertyTable):Play()
                task.delay(
                    a646 + 0.05,
                    function()
                        --[[
                          line: 1332
                          upvalues:
                            instance (copy, index: 1)
                        ]]
                        instance:Destroy()
                    end
                )
            end
        end
    end

    local function land(a650)
        --[[
          name: land
          line: 1341
          upvalues:
            v95 (ref,  index: 1)
            v88 (ref,  index: 2)
            menuManager (copy, index: 3)
            a75 (copy, index: 4)
        ]]
        if v95 or not v88 then
            return
        end

        v95 = true

        if menuManager.Has(a650) then
            a75.TrailerLanding = a650 == "News"
            menuManager.Open(a650)

            return
        end

        menuManager.Close("Trailer")
    end

    local function skip()
        --[[
          name: skip
          line: 1354
          upvalues:
            a75 (copy, index: 1)
            v95 (ref,  index: 2)
            v88 (ref,  index: 3)
            menuManager (copy, index: 4)
        ]]
        a75.Sounds.Play("Click")

        if not v95 then
            if not v88 then
                return
            end

            v95 = true

            if menuManager.Has("News") then
                a75.TrailerLanding = true
                menuManager.Open("News")
            else
                menuManager.Close("Trailer")
            end
        end
    end

    local function currentTime()
        --[[
          name: currentTime
          line: 1359
          upvalues:
            v90 (ref, index: 1)
            v93 (ref, index: 2)
            v91 (ref, index: 3)
            sound (ref, index: 4)
        ]]
        if v90 then
            return v90
        end

        if not v93 then
            return -1
        end

        local v653 = os.clock() - v91
        local sound2 = sound

        if sound2 and sound2.IsPlaying and 0 < sound2.TimeLength then
            local v655 = sound2.TimePosition - v653

            if 0.12 < math.abs(v655) then
                v91 -= v655
                return sound2.TimePosition
            end

            if 0.01 < math.abs(v655) then
                v91 -= (v655 * 0.1)
                v653 += v655 * 0.1
            end
        end

        return v653
    end

    local sound2 = nil

    local function makeSound()
        --[[
          name: makeSound
          line: 1386
          upvalues:
            Sounds (copy, index: 1)
            TrailerCut (copy, index: 2)
            music (ref,  index: 3)
            Sfx (copy, index: 4)
            soundService (copy, index: 5)
        ]]
        local v658 = Sounds.Get(TrailerCut.SOUND)

        if not v658 or (tonumber(v658.id) or 0) <= 0 then
            music = "not uploaded"
            return nil
        end

        local success, result = pcall(Sfx.Clone, TrailerCut.SOUND)

        if not success or not result then
            music = "no sound"
            return nil
        end

        result.Name = "TrailerMusic"
        result.Looped = false
        result.Parent = soundService

        return result
    end

    local function preload()
        --[[
          name: preload
          line: 1402
          upvalues:
            sound2 (ref,  index: 1)
            makeSound (copy, index: 2)
            contentProvider (copy, index: 3)
        ]]
        local sound = sound2

        if sound and sound.Parent then
            return
        end

        local sound3 = makeSound()
        sound2 = sound3

        if sound3 then
            task.spawn(
                function()
                    --[[
                      line: 1410
                      upvalues:
                        contentProvider (copy, index: 1)
                        sound3 (copy, index: 2)
                    ]]
                    pcall(
                        function()
                            --[[
                              line: 1411
                              upvalues:
                                contentProvider (copy, index: 1)
                                sound3 (copy, index: 2)
                            ]]
                            contentProvider:PreloadAsync({sound3})
                        end
                    )
                end
            )
        end
    end

    local function startMusic()
        --[[
          name: startMusic
          line: 1417
          upvalues:
            sound2 (ref,  index: 1)
            makeSound (copy, index: 2)
            sound (ref,  index: 3)
            music (ref,  index: 4)
        ]]
        local sound3 = sound2
        sound2 = nil
        local sound4 = if sound3 and sound3.Parent then sound3 else makeSound()
        if not sound4 then
            return
        end

        sound = sound4
        music = sound4.IsLoaded and "ready" or "loading"
    end

    local function frame()
        --[[
          name: frame
          line: 1428
          upvalues:
            v88 (ref,  index: 1)
            v87 (ref,  index: 2)
            v93 (ref,  index: 3)
            v90 (ref,  index: 4)
            sound (ref,  index: 5)
            v92 (ref,  index: 6)
            result (ref,  index: 7)
            Cinematic (ref,  index: 8)
            timestamp (ref,  index: 9)
            v91 (ref,  index: 10)
            music (ref,  index: 11)
            seg (copy, index: 12)
            scrimLevel (copy, index: 13)
            currentTime (copy, index: 14)
            t (ref,  index: 15)
            v106 (ref,  index: 16)
            v107 (ref,  index: 17)
            render (copy, index: 18)
            renderCta (copy, index: 19)
            cues (copy, index: 20)
            markRankedSeen (copy, index: 21)
            land2 (copy, index: 22)
            v95 (ref,  index: 23)
            menuManager (copy, index: 24)
            a75 (copy, index: 25)
        ]]
        if not v88 or not v87 then
            return
        end

        if not v93 and not v90 then
            local v668
            local v669, v670 = false, false
            local sound2 = sound

            if v92 then
                return
            end

            if sound2 == nil then
                v669 = true
            else
                v668 = sound2.IsLoaded

                if v668 then
                    v669 = true
                end
            end

            if v669 then
                v668 = not result
                v668 = v668 or Cinematic.Loaded()
            end

            if not v668 then
                local v672 = os.clock() - timestamp
                local v673 = result and 6.5 or 2

                if not (v673 <= v672) then
                    if result then
                        Cinematic.Render(0)
                        return
                    end

                    local v674 = seg(os.clock(), timestamp, 0.35)
                    v87.fill.BackgroundTransparency = 1 - (scrimLevel(0) * v674)
                    v87.vignette.ImageTransparency = 1 - (0.85 * v674)

                    return
                end
            end

            v93 = true
            v91 = os.clock()

            if sound2 then
                if sound2.IsLoaded then
                    sound2.TimePosition = 0
                    sound2:Play()
                    music = "playing"
                else
                    v670 = true
                end
            else
                v670 = true
            end

            if v670 and sound2 then
                music = "late: clock"
                local sound3 = sound
                sound = nil

                if sound3 then
                    sound3:Destroy()
                end
            end
        end

        local v676 = currentTime()
        t = v676

        if result and not Cinematic.Active() then
            result = false
            v106 = 1
            v87.back.Visible = true
        end

        if result then
            Cinematic.Render(v676)

            if Cinematic.IsFlat(v676) then
                v87.back.Visible = true
                v106 = 0.55
                v107 = true
                render(v676)
            else
                if v107 ~= false then
                    render(-1)
                    v107 = false
                end

                v87.back.Visible = false
                renderCta(v676)
            end
        else
            render(v676)
        end

        if not v90 and cues.fall <= v676 then
            markRankedSeen()
        end

        if not v90 and land2 <= v676 and not v95 then
            if not v88 then
                return
            end

            v95 = true

            if menuManager.Has("News") then
                a75.TrailerLanding = true
                menuManager.Open("News")
            else
                menuManager.Close("Trailer")
            end
        end
    end

    menuManager.Register(
        "Trailer",
        {
            blur = false,
            open = (function(a677)
                --[[
                  name: open
                  line: 1500
                  upvalues:
                    build (copy, index: 1)
                    v87 (ref,  index: 2)
                    skip (copy, index: 3)
                    land (copy, index: 4)
                    debug (ref,  index: 5)
                    v90 (ref,  index: 6)
                    v95 (ref,  index: 7)
                    v101 (ref,  index: 8)
                    notice2 (ref,  index: 9)
                    notice (copy, index: 10)
                    v88 (ref,  index: 11)
                    v93 (ref,  index: 12)
                    timestamp (ref,  index: 13)
                    v91 (ref,  index: 14)
                    localPlayer (copy, index: 15)
                    a75 (copy, index: 16)
                    layout (copy, index: 17)
                    render (copy, index: 18)
                    result (ref,  index: 19)
                    v107 (ref,  index: 20)
                    v106 (ref,  index: 21)
                    v92 (ref,  index: 22)
                    Cinematic (ref,  index: 23)
                    v105 (ref,  index: 24)
                    renderSteppedConnection (ref,  index: 25)
                    v97 (ref,  index: 26)
                    sound (ref,  index: 27)
                    sound2 (ref,  index: 28)
                    makeSound (copy, index: 29)
                    music (ref,  index: 30)
                    News (copy, index: 31)
                    runServiceRenderSteppedConnection (ref,  index: 32)
                    runService (copy, index: 33)
                    frame (copy, index: 34)
                ]]
                local v678
                build()
                v87.skipFn = skip
                v87.landFn = land

                if type(a677) ~= "table" then
                    v678 = {}
                else
                    v678 = a677
                end

                debug = v678.debug == true

                if type(v678.seek) ~= "number" then
                    v90 = nil
                else
                    v90 = v678.seek
                end

                v95 = false
                v101 = false
                notice2 = notice()
                v87.kMineIdx = nil
                v88 = true
                v93 = v90 ~= nil
                timestamp = os.clock()
                v91 = os.clock() - (v90 or 0)
                localPlayer:SetAttribute("Trailer", true)
                a75.SetHudHidden("Trailer", true)

                if a75.TopbarSettings and type(a75.TopbarSettings.SetHidden) == "function" then
                    pcall(a75.TopbarSettings.SetHidden, "Trailer", true)
                end

                layout()
                render(-1)
                result = false
                v107 = nil
                v106 = 1
                v92 = false

                if Cinematic and not v105 and v678.flat ~= true then
                    local mode = v678.capture and "capture" or v90 and "seek" or "play"

                    local function openFilm()
                        --[[
                          name: openFilm
                          line: 1529
                          upvalues:
                            Cinematic (ref,  index: 1)
                            a75 (copy, index: 2)
                            mode (copy, index: 3)
                            v87 (ref,  index: 4)
                            notice2 (ref,  index: 5)
                            result (ref,  index: 6)
                        ]]
                        local success, result2 = pcall(Cinematic.Open, a75, {mode = mode, canvas = v87.stage, notice = notice2})
                        result = success and (result2 == true)

                        if not success then
                            warn("[Trailer] the 3D film failed to open: " .. tostring(result2))
                        end

                        v87.back.Visible = not result
                    end

                    if v90 or Cinematic.Loaded() then
                        openFilm()
                    else
                        v92 = true
                        local timestamp2 = timestamp

                        task.spawn(
                            function()
                                --[[
                                  line: 1544
                                  upvalues:
                                    v88 (ref,  index: 1)
                                    timestamp (ref,  index: 2)
                                    timestamp2 (copy, index: 3)
                                    Cinematic (ref,  index: 4)
                                    v92 (ref,  index: 5)
                                    openFilm (copy, index: 6)
                                ]]
                                while v88 do
                                    if timestamp == timestamp2 and not Cinematic.Loaded() then
                                        if os.clock() - timestamp2 < 6 then
                                            task.wait(0.1)
                                            continue
                                        end
                                    end

                                    break
                                end

                                if v88 and timestamp == timestamp2 and v92 then
                                    v92 = false
                                    openFilm()
                                end
                            end
                        )
                    end
                end

                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                    renderSteppedConnection = nil
                end

                v97 = 1
                v87.root.Visible = true
                local back = v87.back
                back.Visible = not result and not v92
                v87.fill.BackgroundTransparency = 1
                local sound3 = sound
                sound = nil

                if sound3 then
                    sound3:Destroy()
                end

                if not v90 then
                    local sound4 = sound2
                    sound2 = nil

                    if const sound5 = if sound4 and sound4.Parent then sound4 else makeSound() then
                        sound = sound5
                        music = sound5.IsLoaded and "ready" or "loading"
                    end
                end

                if not debug and localPlayer:GetAttribute("News") == News.CURRENT then
                    a75.Remotes.Fire("NewsAction", "Seen", News.CURRENT)
                end

                if runServiceRenderSteppedConnection then
                    runServiceRenderSteppedConnection:Disconnect()
                end

                runServiceRenderSteppedConnection = runService.RenderStepped:Connect(frame)
                frame()
            end),
            close = (function(a688)
                --[[
                  name: close
                  line: 1574
                  upvalues:
                    v88 (ref,  index: 1)
                    v90 (ref,  index: 2)
                    v93 (ref,  index: 3)
                    runServiceRenderSteppedConnection (ref,  index: 4)
                    stopMusic (copy, index: 5)
                    preload (copy, index: 6)
                    result (ref,  index: 7)
                    v106 (ref,  index: 8)
                    v87 (ref,  index: 9)
                    Cinematic (ref,  index: 10)
                    localPlayer (copy, index: 11)
                    a75 (copy, index: 12)
                    renderSteppedConnection (ref,  index: 13)
                    t (ref,  index: 14)
                    runService (copy, index: 15)
                    v97 (ref,  index: 16)
                    seg (copy, index: 17)
                    render (copy, index: 18)
                ]]
                v88 = false
                v90 = nil
                v93 = false

                if runServiceRenderSteppedConnection then
                    runServiceRenderSteppedConnection:Disconnect()
                    runServiceRenderSteppedConnection = nil
                end

                stopMusic(0.35)
                task.delay(1, preload)

                if result then
                    result = false
                    v106 = 1

                    if v87 then
                        v87.back.Visible = true
                    end

                    pcall(Cinematic.Close)
                end

                localPlayer:SetAttribute("Trailer", nil)
                a75.SetHudHidden("Trailer", false)

                if a75.TopbarSettings and type(a75.TopbarSettings.SetHidden) == "function" then
                    pcall(a75.TopbarSettings.SetHidden, "Trailer", false)
                end

                if v87 then
                    v87.root.Visible = false

                    if renderSteppedConnection then
                        renderSteppedConnection:Disconnect()
                        renderSteppedConnection = nil
                    end

                    local v689 = t
                    local timestamp = os.clock()

                    renderSteppedConnection = runService.RenderStepped:Connect(
                        function()
                            --[[
                              line: 1610
                              upvalues:
                                v97 (ref,  index: 1)
                                seg (copy, index: 2)
                                timestamp (copy, index: 3)
                                v88 (ref,  index: 4)
                                renderSteppedConnection (ref,  index: 5)
                                v87 (ref,  index: 6)
                                render (copy, index: 7)
                                v689 (copy, index: 8)
                            ]]
                            v97 = 1 - seg(os.clock(), timestamp, 0.45)

                            if not (v97 <= 0) and not v88 then
                                render(v689)
                                return
                            end

                            if renderSteppedConnection then
                                renderSteppedConnection:Disconnect()
                                renderSteppedConnection = nil
                            end

                            if not v88 then
                                v87.back.Visible = false
                            end

                            v97 = 1
                        end
                    )
                end
            end),
            select = (function()
                --[[
                  name: select
                  line: 1628
                  upvalues:
                    v87 (ref, index: 1)
                ]]
                if not v87 then
                    return nil
                end

                if v87.cta.Instance.Visible then
                    return v87.cta.Instance
                end

                return v87.skip.Instance
            end),
            back = (function()
                --[[
                  name: back
                  line: 1635
                  upvalues:
                    a75 (copy, index: 1)
                    v95 (ref,  index: 2)
                    v88 (ref,  index: 3)
                    menuManager (copy, index: 4)
                ]]
                a75.Sounds.Play("Click")

                if not v95 and v88 then
                    v95 = true

                    if menuManager.Has("News") then
                        a75.TrailerLanding = true
                        menuManager.Open("News")
                    else
                        menuManager.Close("Trailer")
                    end
                end

                return true
            end)
        }
    )

    if not state.InMatch() and workspace:FindFirstChild("Lobby") then
        task.defer(preload)

        if Cinematic then
            task.defer(
                function()
                    --[[
                      line: 1646
                      upvalues:
                        Cinematic (ref,  index: 1)
                        a75 (copy, index: 2)
                    ]]
                    pcall(Cinematic.Preload, a75)
                end
            )
        end
    end

    a75.PlayTrailer = function()
        --[[
          line: 1653
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Open("Trailer")
    end

    a75.Debug.trailer = function(a691, a692, a693)
        --[[
          line: 1657
          upvalues:
            menuManager (copy, index: 1)
            Cinematic (ref,  index: 2)
            land2 (copy, index: 3)
            v88 (ref,  index: 4)
            v90 (ref,  index: 5)
            sound (ref,  index: 6)
            music (ref,  index: 7)
            result (ref,  index: 8)
            frame (copy, index: 9)
            v91 (ref,  index: 10)
            v93 (ref,  index: 11)
            sound2 (ref,  index: 12)
            makeSound (copy, index: 13)
            a75 (copy, index: 14)
            v95 (ref,  index: 15)
            v105 (ref,  index: 16)
            v106 (ref,  index: 17)
            v87 (ref,  index: 18)
            fps (ref,  index: 19)
            t (ref,  index: 20)
            v102 (ref,  index: 21)
            Ranks (copy, index: 22)
            notice2 (ref,  index: 23)
            notice (copy, index: 24)
            beats2 (copy, index: 25)
            cues (copy, index: 26)
            texts (copy, index: 27)
        ]]
        if a691 == "play" then
            menuManager.Open("Trailer", {debug = true})
        elseif a691 == "seek" then
            local v694 = tonumber(a692)

            if a691 == "scene" then
                v694 = if Cinematic then Cinematic.SceneStart((tostring(a692))) else nil

                if v694 == nil then
                    return "unknown scene " .. tostring(a692)
                end
            end

            local seek = math.clamp((v694 or 0), 0, land2 - 0.01)

            if v88 then
                v90 = seek
                local sound3 = sound
                sound = nil

                if sound3 then
                    sound3:Destroy()
                end

                music = "held"

                if result then
                    Cinematic.SetMode("seek")
                end

                frame()
            else
                menuManager.Open("Trailer", {debug = true, seek = seek})
            end
        elseif a691 == "scene" then
            local v694 = tonumber(a692)

            if a691 == "scene" then
                v694 = if Cinematic then Cinematic.SceneStart((tostring(a692))) else nil

                if v694 == nil then
                    return "unknown scene " .. tostring(a692)
                end
            end

            local seek = math.clamp((v694 or 0), 0, land2 - 0.01)

            if v88 then
                v90 = seek
                local sound3 = sound
                sound = nil

                if sound3 then
                    sound3:Destroy()
                end

                music = "held"

                if result then
                    Cinematic.SetMode("seek")
                end

                frame()
            else
                menuManager.Open("Trailer", {debug = true, seek = seek})
            end
        elseif a691 == "resume" then
            if v88 and v90 then
                local v697 = v90
                v91 = os.clock() - v697
                v90 = nil
                v93 = true

                if result then
                    Cinematic.SetMode("play")
                end

                local sound4 = sound2
                sound2 = nil

                if const sound5 = if sound4 and sound4.Parent then sound4 else makeSound() then
                    sound = sound5
                    music = sound5.IsLoaded and "ready" or "loading"
                end

                if const sound6 = sound then
                    sound6.TimePosition = v697
                    sound6:Play()
                    music = "playing"
                end
            end
        elseif a691 == "skip" then
            if v88 then
                a75.Sounds.Play("Click")

                if not v95 and v88 then
                    v95 = true

                    if menuManager.Has("News") then
                        a75.TrailerLanding = true
                        menuManager.Open("News")
                    else
                        menuManager.Close("Trailer")
                    end
                end
            end
        elseif a691 == "flat" then
            v105 = a692 ~= false

            if v105 and result then
                result = false
                v106 = 1
                pcall(Cinematic.Close)

                if v87 then
                    v87.back.Visible = true
                end
            end
        else
            if a691 == "capture" then
                fps = math.clamp((tonumber(a692) or 30), 1, 120)
                local seek = math.clamp((tonumber(a693) or 0), 0, land2 - 0.01)

                if v88 then
                    menuManager.Close("Trailer")
                end

                menuManager.Open("Trailer", {debug = true, capture = true, seek = seek})

                if result then
                    Cinematic.SetMode("capture")
                end

                return {t = v90 or 0, film = result, fps = fps}
            end

            if a691 == "step" then
                if not v88 then
                    return {t = 0, ready = false, open = false}
                end

                local v702 = tonumber(a692) or fps
                local clampedValue = math.clamp(v702, 1, 120)

                if result then
                    v90 = math.min(Cinematic.Step(clampedValue), land2 - 0.01)
                else
                    v90 = math.min((v90 or 0) + (1 / clampedValue), land2 - 0.01)
                end

                music = "held"
                frame()
                local v704 = {t = v90, ready = if result then Cinematic.Ready() else true}
                return v704
            end

            if a691 == "ready" then
                local v705 = {}
                local v706 = v90 or t
                v705.t = v706
                v705.ready = not result or Cinematic.Ready()

                return v705
            end

            if a691 == "cues" then
                if Cinematic then
                    return (Cinematic.Cues())
                end

                return {}
            end

            if a691 == "land" then
                menuManager.Open("News")
            elseif a691 == "mock" then
                if a692 ~= nil then
                    local number = tonumber(a692) or 2400
                    local v708 = {season = "s1", reset = true, from = number}
                    local v709 = tonumber(a693) or Ranks.SeasonCompress(number)
                    v708.to = v709
                    v102 = v708
                else
                    v102 = nil
                end

                notice2 = notice()

                if v88 and v87 then
                    v87.kMineIdx = nil
                end
            end
        end

        local v710 = {beat = nil, held = nil, music = nil, musicPos = nil, cues = nil, beats = nil, landAt = nil, ranked = nil, crates = nil, film = nil, open = menuManager.IsOpen("Trailer"), t = t}
        local v711 = t
        local name = "intro"

        for _, v714 in beats2 do
            if v714.at - 0.001 <= v711 then
                name = v714.name
            end
        end

        v710.beat = name
        v710.held = v90 or false
        v710.music = music
        v710.musicPos = if sound then sound.TimePosition else false
        v710.cues = cues
        v710.beats = beats2
        v710.landAt = land2
        v710.ranked = notice2 and {from = notice2.from, to = notice2.to} or "general"
        v710.crates = texts
        v710.film = if result then Cinematic.State() else Cinematic and (v105 and "flat (debug)" or "off")
            or "unavailable"

        return v710
    end
end

return v25