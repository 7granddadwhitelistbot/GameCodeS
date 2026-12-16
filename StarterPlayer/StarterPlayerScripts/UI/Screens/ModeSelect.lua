local v1
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local guiService = game:GetService("GuiService")
local userInputService = game:GetService("UserInputService")
local Keybinds = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Keybinds"))
local v8 = {}
local color3FromRGB = Color3.fromRGB
local imageColor3 = color3FromRGB(90, 206, 192)
local v11 = {
    ["3v3"] = {id = "3v3", name = "3V3", kicker = "TEAM BATTLE", desc = "Team up with two allies. Last team standing takes the round.", play = "PLAY 3V3", key = "1", keyCode = Enum.KeyCode.One},
    ["2v2"] = {id = "2v2", name = "2V2", kicker = "DUO", desc = "You and one friend against two rivals.", play = "PLAY 2V2", key = "2", keyCode = Enum.KeyCode.Two},
    ["1v1"] = {id = "1v1", name = "1V1", kicker = "DUEL", desc = "Just you and one rival. No teammates, no excuses.", play = "PLAY 1V1", key = "2", keyCode = Enum.KeyCode.Two},
    gungame = {id = "gungame", name = "GUN GAME", kicker = "12 WEAPONS  ·  1 WINNER", desc = "Every kill hands you the next weapon. A kill with the last one wins.", play = "PLAY GUN GAME", key = "2", nameScale = 0.74, keyCode = Enum.KeyCode.Two}
}
local v12 = {{"1", Enum.KeyCode.One, Enum.KeyCode.KeypadOne}, {"2", Enum.KeyCode.Two, Enum.KeyCode.KeypadTwo}, {"3", Enum.KeyCode.Three, Enum.KeyCode.KeypadThree}, {"4", Enum.KeyCode.Four, Enum.KeyCode.KeypadFour}}
local v13 = {}
local success, Config = pcall(
    function()
        --[[
          line: 74
          upvalues:
            replicatedStorage (copy, index: 1)
        ]]
        return (require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Config")))
    end
)

if not success or type(Config) ~= "table" or type(Config.MENU_MODES) ~= "table" then
    v1 = {"3v3", "1v1"}
else
    v1 = Config.MENU_MODES
end

for _, v17 in v1 do
    local v18 = v11[v17]

    if v18 and #v13 < #v12 then
        local values = table.clone(v18)
        local v20 = v12[#v13 + 1]
        values.key, values.keyCode = v20[1], v20[2]
        table.insert(v13, values)
    end
end

if #v13 == 0 then
    table.insert(v13, v11["3v3"])
end

function v8.Init(a21)
    --[[
      name: Init
      line: 92
      upvalues:
        players (copy, index: 1)
        replicatedStorage (copy, index: 2)
        v13 (copy, index: 3)
        color3FromRGB (copy, index: 4)
        imageColor3 (copy, index: 5)
        guiService (copy, index: 6)
        Keybinds (copy, index: 7)
        userInputService (copy, index: 8)
        v12 (copy, index: 9)
        runService (copy, index: 10)
    ]]
    local makeCard
    local featuredMode
    local ui = a21.UI
    local theme = a21.Theme
    local state = a21.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local menuManager = a21.MenuManager
    local udim2FromOffset = UDim2.fromOffset
    local localPlayer = players.LocalPlayer
    local SettingsStore = require(script.Parent.Parent:WaitForChild("SettingsStore"))
    local RankArt = require(script.Parent.Parent:WaitForChild("RankArt"))
    local Skins = require(replicatedStorage.Shared:WaitForChild("Skins"))
    local Config = nil
    pcall(
        function()
            --[[
              line: 104
              upvalues:
                Config (ref,  index: 1)
                replicatedStorage (copy, index: 2)
            ]]
            Config = require(replicatedStorage.Shared:WaitForChild("Config"))
        end
    )

    local function modeConfig(modeKey)
        --[[
          name: modeConfig
          line: 107
          upvalues:
            Config (ref, index: 1)
        ]]
        local modes
        local mode

        if type(Config) ~= "table" then
            modes = nil
        else
            modes = Config.MODES
        end

        if type(modes) ~= "table" then
            mode = nil
        else
            mode = modes[modeKey]
        end

        if type(mode) ~= "table" then
            return nil
        end

        return mode
    end

    local function roundsToWin(modeKey)
        --[[
          name: roundsToWin
          line: 112
          upvalues:
            Config (ref,  index: 1)
            state (copy, index: 2)
        ]]
        local modes
        local mode
        local mode2

        if type(Config) ~= "table" then
            modes = nil
        else
            modes = Config.MODES
        end

        if type(modes) ~= "table" then
            mode = nil
        else
            mode = modes[modeKey]
        end

        if type(mode) ~= "table" then
            mode2 = nil
        else
            mode2 = mode
        end

        local v45 = tonumber((mode2 and mode2.roundsToWin)) or state.DEFAULT_ROUNDS_TO_WIN

        return (math.clamp(math.floor(v45), 1, 9))
    end

    local function ranked()
        --[[
          name: ranked
          line: 116
          upvalues:
            SettingsStore (copy, index: 1)
        ]]
        return 0.5 < SettingsStore.Get("mmRanked")
    end

    local function memBits()
        --[[
          name: memBits
          line: 123
          upvalues:
            SettingsStore (copy, index: 1)
        ]]
        return (math.floor((SettingsStore.Get("modeSel"))))
    end

    local function setBits(bits)
        --[[
          name: setBits
          line: 126
          upvalues:
            SettingsStore (copy, index: 1)
        ]]
        if bits ~= math.floor((SettingsStore.Get("modeSel"))) then
            SettingsStore.Set("modeSel", bits, true)
        end
    end

    local function onMenu(a51)
        --[[
          name: onMenu
          line: 131
          upvalues:
            v13 (copy, index: 1)
        ]]
        for _, v53 in v13 do
            if v53.id == a51 then
                return true
            end
        end

        return false
    end

    local function lastMode()
        --[[
          name: lastMode
          line: 139
          upvalues:
            SettingsStore (copy, index: 1)
            v13 (copy, index: 2)
        ]]
        local flooredValue = math.floor((SettingsStore.Get("modeSel")))
        local v56 = bit32.btest(flooredValue, 8) and "gungame"
            or bit32.btest(flooredValue, 16) and "2v2"
            or bit32.btest(flooredValue, 1) and "1v1"
            or "3v3"
        local v57 = false

        for _, v59 in v13 do
            if v59.id == v56 then
                v57 = true
                break
            end
        end

        if v57 then
            return v56
        end

        return "3v3"
    end

    if type(Config) == "table" and type(Config.FEATURED_MODE) == "string" then
        featuredMode = Config.FEATURED_MODE
    else
        featuredMode = nil
    end

    local v60 = nil

    local function partySize()
        --[[
          name: partySize
          line: 148
          upvalues:
            v60 (ref,  index: 1)
            a21 (copy, index: 2)
        ]]
        if v60 then
            return v60
        end

        if a21.Party and a21.Party.Size then
            return (a21.Party.Size())
        end

        return 1
    end

    local function duoMax()
        --[[
          name: duoMax
          line: 155
          upvalues:
            Config (ref, index: 1)
        ]]
        local success, result = pcall(
            function()
                --[[
                  line: 156
                  upvalues:
                    Config (ref, index: 1)
                ]]
                return Config.PartyMax("2v2")
            end
        )

        if success and type(result) == "number" then
            return result
        end

        return 2
    end

    local function lockReason(a66)
        --[[
          name: lockReason
          line: 163
          upvalues:
            state (copy, index: 1)
            v60 (ref,  index: 2)
            a21 (copy, index: 3)
            Config (ref,  index: 4)
        ]]
        if a66 ~= "1v1" and a66 ~= "gungame" and a66 ~= "2v2" then
            return nil
        end

        if state.Get("Duel") ~= true then
            return "PLAY 3 MATCHES FIRST"
        end

        local v67 = v60 or (if a21.Party and a21.Party.Size then a21.Party.Size() else 1)

        if a66 ~= "2v2" then
            if not (2 <= v67) then
                return nil
            end

            if a66 == "gungame" then
                return "LEAVE YOUR PARTY TO PLAY GUN GAME"
            end

            return "LEAVE YOUR PARTY TO PLAY 1V1"
        end

        local result
        local success, result2 = pcall(
            function()
                --[[
                  line: 156
                  upvalues:
                    Config (ref, index: 1)
                ]]
                return Config.PartyMax("2v2")
            end
        )

        if not success or type(result2) ~= "number" then
            result = 2
        else
            result = result2
        end

        if result < v67 then
            return "2V2 IS FOR PARTIES OF 2"
        end

        return nil
    end

    local function geo()
        --[[
          name: geo
          line: 182
          upvalues:
            ui (copy, index: 1)
        ]]
        if ui.Compact then
            return {W = 470, H = 438, gap = 26, art = 232, pad = 10, cta = 62, headGap = 18, nameSize = 76, kickerSize = 16, descSize = 18, chipH = 32, chipText = 15, titleSize = 34, ctaText = 26, headH = ui.WindowCloseSize()}
        end

        return {W = 450, H = 520, gap = 32, art = 300, pad = 10, cta = 64, headGap = 18, nameSize = 92, kickerSize = 17, descSize = 18, chipH = 32, chipText = 15, titleSize = 40, ctaText = 26, headH = ui.WindowCloseSize()}
    end

    local ui2 = nil
    local ui3 = nil
    local ui4 = nil
    local scaleObj = nil
    local ui5 = nil
    local parent = nil
    local close2 = nil
    local ui6 = nil
    local ui7 = nil
    local v81 = nil
    local v82 = nil
    local selectionImageObject = nil
    local v84 = {}
    local focus = 1
    local v86 = false
    local open2 = false
    local timestamp = 0
    local v89 = false
    local buttonStyles = ui.ButtonStyles

    local function chip(parent, layoutOrder: number, a94, text: string, a96)
        --[[
          name: chip
          line: 261
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
            fonts (copy, index: 4)
        ]]
        local parent2 = ui.new("Frame", {Name = "Chip" .. layoutOrder, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, a96.chipH), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, LayoutOrder = layoutOrder, ui.Corner(theme.Radius.Pill), ui.Stroke(colors.Stroke, 1, 0.88), ui.Padding(0, 13, 0, 9), (ui.List(Enum.FillDirection.Horizontal, 7, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
        a94.LayoutOrder, a94.Parent = 1, parent2

        return parent2, (ui.new("TextLabel", {Name = "Text", LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = text, FontFace = fonts.Heavy, TextSize = a96.chipText, TextColor3 = colors.TextDim, Parent = parent2}))
    end

    makeCard = function(def, index, parent)
        --[[
          name: makeCard
          line: 291
          upvalues:
            geo (copy, index: 1)
            ui (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            selectionImageObject (ref,  index: 4)
            color3FromRGB (copy, index: 5)
            imageColor3 (copy, index: 6)
            colors (copy, index: 7)
            fonts (copy, index: 8)
            featuredMode (copy, index: 9)
            theme (copy, index: 10)
            Skins (copy, index: 11)
            chip (copy, index: 12)
            buttonStyles (copy, index: 13)
        ]]
        local v101
        local colors2
        local textColor3
        local ui2, rewardText
        local v106 = geo()
        local v107 = def.id == "1v1"
        local v108 = def.id == "gungame"
        local v109 = def.id == "2v2"
        local ui3 = ui.new("TextButton", {Selectable = true, Name = "Mode_" .. def.id, Size = udim2FromOffset(v106.W, v106.H), SelectionImageObject = selectionImageObject, Parent = parent})
        local ui4 = ui.new("Frame", {Name = "Lift", Size = UDim2.fromScale(1, 1), Parent = ui3})
        local image = ui.Image
        local glow = ui.Assets.Icons.Glow
        local v114 = {Name = "Glow", ImageTransparency = 1, ZIndex = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.56), Size = UDim2.fromScale(1.45, 1.3)}

        if v108 then
            v101 = color3FromRGB(255, 170, 70)
        elseif v107 then
            v101 = color3FromRGB(255, 120, 110)
        else
            v101 = if v109 then imageColor3 else colors.Accent
        end

        v114.ImageColor3 = v101
        v114.ScaleType = Enum.ScaleType.Stretch
        v114.Parent = ui4
        local glow6 = image(glow, v114)
        ui.DropShadow(ui4, 20, 10, 0.55)
        local v116 = ui.Panel({Name = "Body", BackgroundTransparency = 0.03, StrokeTransparency = 0.86, ZIndex = 2, Size = UDim2.fromScale(1, 1), TopColor = colors.PanelHi, BottomColor = colors.Panel, Radius = UDim.new(0, 20), Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "Art", Position = udim2FromOffset(v106.pad, v106.pad), Size = UDim2.new(1, v106.pad * -2, 0, v106.art), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (ui.Corner(14)), Parent = v116})
        local bg = ui.Gradient(ColorSequence.new(colors.Panel), nil, 90)
        bg.Parent = ui5
        local deco = {}

        if v108 then
            bg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(150, 66, 22)), ColorSequenceKeypoint.new(0.45, color3FromRGB(86, 30, 18)), ColorSequenceKeypoint.new(1, color3FromRGB(22, 12, 14))})
            bg.Rotation = 90
            table.insert(deco, ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromOffset(560, 560), ImageColor3 = color3FromRGB(255, 196, 110), Parent = ui5}))
            local image2 = ui.Image
            local glow2 = ui.Assets.Icons.Glow
            local v122 = {Name = "GlowC", ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromScale(1.1, 1.2), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(255, 150, 60), Parent = ui5}
            table.insert(deco, image2(glow2, v122))
            local image3 = ui.Image
            local glow3 = ui.Assets.Icons.Glow
            local v125 = {Name = "Floor", ImageTransparency = 0.7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.86), Size = UDim2.fromScale(1.3, 0.5), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(255, 120, 50), Parent = ui5}
            table.insert(deco, image3(glow3, v125))
        elseif v107 then
            bg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(14, 52, 112)), ColorSequenceKeypoint.new(0.47, color3FromRGB(28, 92, 178)), ColorSequenceKeypoint.new(0.5, color3FromRGB(18, 22, 34)), ColorSequenceKeypoint.new(0.53, color3FromRGB(170, 36, 48)), ColorSequenceKeypoint.new(1, color3FromRGB(92, 16, 26))})
            bg.Rotation = 14
            local image4 = ui.Image
            local glow4 = ui.Assets.Icons.Glow
            local v128 = {Name = "GlowL", ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.25, 0.42), Size = UDim2.fromScale(0.75, 1.1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(90, 170, 255), Parent = ui5}
            table.insert(deco, image4(glow4, v128))
            local image5 = ui.Image
            local glow5 = ui.Assets.Icons.Glow
            local v131 = {Name = "GlowR", ImageTransparency = 0.62, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.75, 0.42), Size = UDim2.fromScale(0.75, 1.1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(255, 96, 90), Parent = ui5}
            table.insert(deco, image5(glow5, v131))
            local image6 = ui.Image
            local flare = ui.Assets.Fx.Flare
            local v134 = {Name = "Streak", Rotation = 104, ImageTransparency = 0.45, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.45), Size = UDim2.new(0, 560, 0, 52), ImageColor3 = color3FromRGB(255, 214, 170), Parent = ui5}
            table.insert(deco, image6(flare, v134))
        elseif v109 then
            bg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(22, 98, 104)), ColorSequenceKeypoint.new(0.55, color3FromRGB(14, 56, 66)), ColorSequenceKeypoint.new(1, color3FromRGB(10, 28, 38))})
            bg.Rotation = 90
            table.insert(deco, ui.Image(ui.Assets.Icons.Glow, {Name = "GlowC", ImageTransparency = 0.62, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromScale(1, 1.1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = imageColor3, Parent = ui5}))

            for v135, v136 in {0.36, 0.64} do
                table.insert(deco, ui.Image(ui.Assets.Fx.Beam, {Rotation = 180, ImageTransparency = 0.8, Name = "Beam" .. v135, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(v136, 0), Size = UDim2.new(0, 130, 1, 0), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(160, 236, 226), Parent = ui5}))
            end
        else
            bg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(30, 104, 196)), ColorSequenceKeypoint.new(0.55, color3FromRGB(16, 58, 124)), ColorSequenceKeypoint.new(1, color3FromRGB(10, 30, 70))})
            bg.Rotation = 90
            table.insert(deco, ui.Image(ui.Assets.Icons.Glow, {Name = "GlowC", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.38), Size = UDim2.fromScale(1.05, 1.15), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(110, 190, 255), Parent = ui5}))

            for v137, v138 in {0.22, 0.5, 0.78} do
                local image7 = ui.Image
                local beam = ui.Assets.Fx.Beam
                local v141 = {Rotation = 180, Name = "Beam" .. v137, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(v138, 0)}
                local newUDim2 = UDim2.new
                local v143 = v137 ~= 2 and 120 or 150
                v141.Size = newUDim2(0, v143, 1, 0)
                v141.ScaleType = Enum.ScaleType.Stretch
                v141.ImageColor3 = color3FromRGB(160, 210, 255)
                v141.ImageTransparency = v137 ~= 2 and 0.8 or 0.72
                v141.Parent = ui5
                table.insert(deco, image7(beam, v141))
            end
        end

        for _, v145 in deco do
            if v145:IsA("ImageLabel") then
                v145:SetAttribute("Tint", v145.ImageColor3)
                v145:SetAttribute("BaseT", v145.ImageTransparency)
            end
        end

        local vpf = ui.new("ViewportFrame", {Name = "Scene", Size = UDim2.fromScale(1, 1), Ambient = color3FromRGB(140, 146, 160), LightColor = color3FromRGB(255, 246, 232), LightDirection = Vector3.new(-0.550000011920929, -0.699999988079071, 0.44999998807907104), ZIndex = 2, (ui.Corner(14)), Parent = ui5})
        local veil = ui.new("Frame", {Name = "Veil", Size = UDim2.fromScale(1, 1), BackgroundColor3 = color3FromRGB(16, 18, 24), BackgroundTransparency = 0.3, Visible = false, ZIndex = 3, (ui.Corner(14)), Parent = ui5})
        local scrim = ui.new("Frame", {Name = "Scrim", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 0.62), BackgroundColor3 = colors.Void, ZIndex = 3, (ui.Gradient(colors.Void, colors.Void, 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.55, 0.55), NumberSequenceKeypoint.new(1, 0.12)}))), Parent = ui5})
        local textSize = math.floor(v106.nameSize * (def.nameScale or 1))
        local newUi = ui.new
        local v151 = {Name = "ModeName", ZIndex = 4, AnchorPoint = Vector2.new(0, 1)}
        local newUDim2 = UDim2.new

        if def.nameScale then
            colors2 = 3
            colors2 = colors
        else
            colors2 = 6
            colors2 = colors
        end

        v151.Position = newUDim2(0, 22, 1, colors2)
        v151.Size = UDim2.new(1, -44, 0, textSize)
        v151.Text = def.name
        v151.FontFace = fonts.Display
        v151.TextSize = textSize
        v151.TextColor3 = colors2.Text
        v151.TextXAlignment = Enum.TextXAlignment.Left
        v151.TextYAlignment = Enum.TextYAlignment.Bottom
        v151.Parent = ui5
        local ui6 = newUi("TextLabel", v151)
        ui.TextStroke(colors2.Void, 2, 0.55).Parent = ui6
        local newUi2 = ui.new
        local v155 = {Name = "Kicker", ZIndex = 4, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 25, 1, -textSize + 8), Size = UDim2.new(1, -50, 0, v106.kickerSize + 4), Text = def.kicker, FontFace = fonts.Heavy, TextSize = v106.kickerSize}

        if v108 then
            textColor3 = color3FromRGB(255, 206, 120)
        elseif v107 then
            textColor3 = color3FromRGB(255, 178, 170)
        else
            textColor3 = if v109 then color3FromRGB(150, 226, 216) else color3FromRGB(150, 206, 255)
        end

        v155.TextColor3 = textColor3
        v155.TextXAlignment = Enum.TextXAlignment.Left
        v155.Parent = ui5
        local ui7 = newUi2("TextLabel", v155)
        ui.TextStroke(colors2.Void, 1.5, 0.5).Parent = ui7
        local newPill = ui.Pill("NEW", colors2.Gold, {Name = "New", Height = 26, TextSize = 15, ZIndex = 5, TextColor = colors2.TextDark, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), Parent = ui5})
        newPill.Visible = false

        if def.id == featuredMode then
            local parent2 = ui.new(
                "Frame",
                {Name = "LimitedTime", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), Size = udim2FromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors2.Gold, BackgroundTransparency = 0, ZIndex = 5, ui.Corner(theme.Radius.Pill), ui.Stroke(color3FromRGB(255, 236, 170), 1, 0.4), ui.Padding(0, 11, 0, 8), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui5}
            )
            ui.Image(ui.Assets.Icons.Clock, {Name = "Clock", LayoutOrder = 1, ZIndex = 5, Size = udim2FromOffset(15, 15), ImageColor3 = colors.TextDark, Parent = parent2})
            ui.new("TextLabel", {Name = "Text", Text = "LIMITED TIME", TextSize = 14, LayoutOrder = 2, ZIndex = 5, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors.TextDark, Parent = parent2})
        end

        if def.id ~= "gungame" then
            ui2, rewardText = nil, nil
        else
            local color = Skins.Rarity("exclusive").color
            ui2 = ui.new("Frame", {Name = "Reward", Position = UDim2.fromOffset(12, 12), Size = udim2FromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = color:Lerp(colors2.Void, 0.35), ZIndex = 5, ui.Corner(theme.Radius.Pill), ui.Stroke(color:Lerp(Color3.new(1, 1, 1), 0.35), 1.5, 0.15), ui.Padding(0, 12, 0, 10), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui5})
            ui.Image(ui.Assets.Fx.Sparkle, {Name = "Star", LayoutOrder = 1, ZIndex = 5, Size = udim2FromOffset(18, 18), ImageColor3 = color3FromRGB(255, 226, 140), Parent = ui2})
            rewardText = ui.new("TextLabel", {Name = "Text", AutoLocalize = false, RichText = true, Text = "", TextSize = 15, LayoutOrder = 2, ZIndex = 5, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors2.Text, Parent = ui2})
        end

        if def.id == "3v3" then
            local parent3 = ui.new(
                "Frame",
                {Name = "Recommended", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), Size = udim2FromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors2.SuccessDark, BackgroundTransparency = 0.05, ZIndex = 5, ui.Corner(theme.Radius.Pill), ui.Stroke(colors2.Success, 1, 0.35), ui.Padding(0, 11, 0, 8), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = ui5}
            )
            ui.Icon("check", 15, colors.Text, {LayoutOrder = 1, ZIndex = 5, Parent = parent3})
            ui.new("TextLabel", {Name = "Text", Text = "RECOMMENDED", TextSize = 14, LayoutOrder = 2, ZIndex = 5, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent3})
        end

        local v161 = v106.pad + v106.art + 16
        local desc = ui.new("TextLabel", {Name = "Desc", TextWrapped = true, Position = udim2FromOffset(24, v161), Size = UDim2.new(1, -48, 0, (v106.descSize * 2) + 6), Text = def.desc, FontFace = fonts.SemiBold, TextSize = v106.descSize, TextColor3 = colors2.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = v116})
        local chips = ui.new("Frame", {Name = "Chips", Position = udim2FromOffset(22, (v161 + (v106.descSize * 2)) + 16), Size = UDim2.new(1, -44, 0, v106.chipH), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v116})
        local _, roundsText = chip(chips, 1, ui.Image(ui.Assets.Icons.CrossedArrows, {Size = udim2FromOffset(18, 17), ImageColor3 = colors2.TextDim}), "", v106)
        local ui8 = ui.new("Frame", {Name = "Play", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -v106.pad), Size = UDim2.new(1, v106.pad * -2, 0, v106.cta), Parent = v116})
        local ctaLip = ui.new("Frame", {Name = "Lip", Position = udim2FromOffset(0, 3), Size = UDim2.new(1, 0, 1, -3), BackgroundColor3 = buttonStyles.Dark.lip, (ui.Corner(14)), Parent = ui8})
        local parent4 = ui.new("Frame", {Name = "Face", Size = UDim2.new(1, 0, 1, -3), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(14)), Parent = ui8})
        local ctaGrad = ui.Gradient(buttonStyles.Dark.top, buttonStyles.Dark.bottom, 90)
        ctaGrad.Parent = parent4

        local ctaStroke = ui.Stroke(buttonStyles.Dark.stroke, 1, 0.6)
        ctaStroke.Parent = parent4
        local ctaGlow = ui.new("Frame", {Name = "Glow", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, ZIndex = 3, (ui.Corner(14)), Parent = parent4})
        local ctaLabel = ui.new("TextLabel", {Name = "Label", ZIndex = 2, Size = UDim2.fromScale(1, 1), Text = def.play, FontFace = fonts.Display, TextSize = v106.ctaText, TextColor3 = colors2.Text, Parent = parent4})
        local ctaKey = ui.KeyCap(def.key, {Height = 28, TextSize = 17, Managed = true, ZIndex = 2, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Parent = parent4})
        local ui9 = ui.new("Frame", {Name = "Pad", ZIndex = 2, Visible = false, Size = UDim2.fromScale(1, 1), Parent = parent4})
        ui.PadCap(Enum.KeyCode.ButtonA, {Height = 30, ZIndex = 2, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Parent = ui9})
        local ui10 = ui.new("Frame", {Name = "Locked", Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 2, (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent4})
        ui.Image(ui.Assets.Icons.Lock, {Name = "Lock", LayoutOrder = 1, ZIndex = 2, Size = udim2FromOffset(22, 22), ImageColor3 = colors.TextDim, Parent = ui10})
        local lockText = ui.new("TextLabel", {Name = "Reason", Text = "", TextSize = 17, LayoutOrder = 2, ZIndex = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors2.TextDim, Parent = ui10})
        local parent5 = ui.new("Frame", {Name = "Ring", Size = UDim2.fromScale(1, 1), ZIndex = 3, (ui.Corner(20)), Parent = ui4})
        local ring = ui.Stroke(colors2.Accent, 3, 1)
        ring.Parent = parent5

        local topPill = ui.Pill("LAST PLAYED", colors2.Accent, {Name = "Last", Height = 26, TextSize = 14, ZIndex = 6, PadX = 12, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0), Parent = ui4})
        topPill.Visible = false

        return {
            def = def,
            index = index,
            btn = ui3,
            lift = ui4,
            body = v116,
            glow = glow6,
            ring = ring,
            art = ui5,
            bg = bg,
            deco = deco,
            vpf = vpf,
            veil = veil,
            scrim = scrim,
            kicker = ui7,
            name = ui6,
            desc = desc,
            chips = chips,
            roundsText = roundsText,
            rewardPill = ui2,
            rewardText = rewardText,
            cta = ui8,
            ctaGrad = ctaGrad,
            ctaLip = ctaLip,
            ctaStroke = ctaStroke,
            ctaGlow = ctaGlow,
            ctaLabel = ctaLabel,
            ctaKey = ctaKey,
            ctaPad = ui9,
            lockRow = ui10,
            lockText = lockText,
            topPill = topPill,
            topPillText = topPill:FindFirstChild("Text"),
            newPill = newPill,
            scene = nil,
            foc = 0,
            up = 0,
            hover = false
        }
    end

    local v180 = {ForceField = true, Sound = true, BillboardGui = true, SurfaceGui = true, ProximityPrompt = true, Highlight = true, SelectionBox = true, ClickDetector = true, Fire = true, Smoke = true, Sparkles = true, BodyGyro = true, BodyPosition = true, BodyVelocity = true, AlignPosition = true, AlignOrientation = true, LinearVelocity = true, AngularVelocity = true, VectorForce = true}

    local function snapshotCharacter()
        --[[
          name: snapshotCharacter
          line: 694
          upvalues:
            localPlayer (copy, index: 1)
            v180 (copy, index: 2)
        ]]
        local character = localPlayer.Character

        if not character
            or not character.Parent
            or not character:FindFirstChildOfClass("Humanoid")
            or not character:FindFirstChild("HumanoidRootPart")
            or not character:FindFirstChild("Head")
        then
            return nil
        end

        local archivable = character.Archivable
        character.Archivable = true
        local success, fighter = pcall(
            function()
                --[[
                  line: 701
                  upvalues:
                    character (copy, index: 1)
                ]]
                return character:Clone()
            end
        )
        character.Archivable = archivable

        if not success or not fighter then
            return nil
        end

        for _, tag in fighter:GetTags() do
            fighter:RemoveTag(tag)
        end

        for v188 in fighter:GetAttributes() do
            fighter:SetAttribute(v188, nil)
        end

        for _, descendant in fighter:GetDescendants() do
            local v191
            local v192 = false

            if descendant:IsA("ParticleEmitter") then
                v192 = true
            elseif descendant:IsA("Trail") then
                v192 = true
            elseif descendant:IsA("Beam") then
                v192 = true
            else
                v191 = descendant:IsA("Light")

                if v191 then
                    v192 = true
                end
            end

            if v192 then
                v191 = descendant:FindFirstAncestorOfClass("Accessory") == nil
            end

            if descendant:IsA("LuaSourceContainer") or descendant:IsA("Tool") or v180[descendant.ClassName] or v191 then
                descendant:Destroy()
            else
                for _, tag in descendant:GetTags() do
                    descendant:RemoveTag(tag)
                end

                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                    descendant.CastShadow = false
                    descendant.LocalTransparencyModifier = 0
                elseif descendant:IsA("Decal") then
                    descendant.LocalTransparencyModifier = 0
                end
            end
        end

        for _, descendant in fighter:GetDescendants() do
            if descendant:IsA("AnimationConstraint") or descendant:IsA("RigidConstraint") then
                local descendant2
                local attachment0 = descendant.Attachment0
                local attachment1 = descendant.Attachment1
                local attachment02 = attachment0
                local _

                if attachment02 then
                    _ = attachment0.Parent
                end

                local attachment12 = attachment1
                local _

                if attachment12 then
                    _ = attachment1.Parent
                end

                if attachment0 then
                    if attachment1 then
                        if attachment02 then
                            if attachment12 then
                                if attachment02:IsA("BasePart") then
                                    if attachment12:IsA("BasePart") then
                                        local jointInstance = if descendant:IsA("AnimationConstraint") then Instance.new("Motor6D") else Instance.new("Weld")
                                        jointInstance.Name = descendant.Name
                                        jointInstance.Part0 = attachment02
                                        jointInstance.Part1 = attachment12
                                        jointInstance.C0, jointInstance.C1 = attachment0.CFrame, attachment1.CFrame
                                        jointInstance.Parent = attachment12
                                        descendant2 = descendant
                                    else
                                        descendant2 = descendant
                                    end
                                else
                                    descendant2 = descendant
                                end
                            else
                                descendant2 = descendant
                            end
                        else
                            descendant2 = descendant
                        end
                    else
                        descendant2 = descendant
                    end
                else
                    descendant2 = descendant
                end

                descendant2:Destroy()
            elseif descendant:IsA("BallSocketConstraint")
                or descendant:IsA("HingeConstraint")
                or descendant:IsA("NoCollisionConstraint")
            then
                descendant:Destroy()
            elseif descendant:IsA("Motor6D") then
                descendant.Transform = CFrame.identity
            end
        end

        local humanoid = fighter:FindFirstChildOfClass("Humanoid")
        pcall(
            function()
                --[[
                  line: 751
                  upvalues:
                    humanoid (copy, index: 1)
                ]]
                humanoid.EvaluateStateMachine = false
            end
        )
        humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        humanoid.BreakJointsOnDeath = false
        local v206 = fighter:FindFirstChild("HumanoidRootPart")
        v206.Anchored = true
        v206.Transparency = 1
        v206 = fighter:FindFirstChild("TribesHull")

        if v206 then
            v206:Destroy()
        end

        fighter.Name = "Fighter"

        return fighter
    end

    local function silhouette(parent, color)
        --[[
          name: silhouette
          line: 768
        ]]
        for _, descendant in parent:GetDescendants() do
            if descendant:IsA("Accessory")
                or descendant:IsA("Clothing")
                or descendant:IsA("ShirtGraphic")
                or descendant:IsA("Decal")
                or descendant:IsA("SurfaceAppearance")
                or descendant:IsA("BodyColors")
                or descendant:IsA("WrapLayer")
            then
                descendant:Destroy()
            end
        end

        for _, descendant in parent:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Color = color
                descendant.Material = Enum.Material.SmoothPlastic

                if descendant:IsA("MeshPart") then
                    pcall(
                        function()
                            --[[
                              line: 779
                              upvalues:
                                descendant (copy, index: 1)
                            ]]
                            descendant.TextureID = ""
                        end
                    )
                end
            elseif descendant:IsA("SpecialMesh") then
                descendant.TextureId = ""
            end
        end
    end

    local function weapon(parent, childName, color, skin)
        --[[
          name: weapon
          line: 789
          upvalues:
            replicatedStorage (copy, index: 1)
            Skins (copy, index: 2)
        ]]
        local instance = replicatedStorage:FindFirstChild("Assets")
        instance = instance and instance:FindFirstChild("Weapons")
        local child = instance and instance:FindFirstChild(childName)
        local v221 = parent:FindFirstChild("RightHand") or parent:FindFirstChild("Right Arm")

        if not child or not v221 or not v221:IsA("BasePart") then
            return
        end

        local weapon = child:Clone()

        if skin and not color then
            pcall(Skins.Apply, weapon, skin, false)

            for _, descendant in weapon:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Destroy()
                end
            end
        end

        local handle = weapon:FindFirstChild("Handle")

        if not handle or not handle:IsA("BasePart") then
            weapon:Destroy()
            return
        end

        for _, descendant in weapon:GetDescendants() do
            if descendant:IsA("LuaSourceContainer")
                or descendant:IsA("Sound")
                or descendant:IsA("ParticleEmitter")
                or descendant:IsA("Light")
            then
                descendant:Destroy()
            elseif descendant:IsA("BasePart") then
                descendant.Anchored = false
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.Massless = true
                descendant.CastShadow = false

                if color then
                    descendant.Color = color
                    descendant.Material = Enum.Material.SmoothPlastic

                    if not descendant:IsA("MeshPart") then
                        continue
                    end

                    pcall(
                        function()
                            --[[
                              line: 821
                              upvalues:
                                descendant (copy, index: 1)
                            ]]
                            descendant.TextureID = ""
                        end
                    )
                end
            elseif color and descendant:IsA("SpecialMesh") then
                descendant.TextureId = ""
                descendant.VertexColor = Vector3.new(color.R, color.G, color.B)
            elseif color then
                if descendant:IsA("Decal") or descendant:IsA("Texture") or descendant:IsA("SurfaceAppearance") then
                    descendant:Destroy()
                end
            end
        end

        for _, descendant in weapon:GetDescendants() do
            if descendant:IsA("WeldConstraint") then
                local part0 = descendant.Part0
                local part1 = descendant.Part1

                if part0 and part1 then
                    local weld = Instance.new("Weld")
                    weld.Part0 = part0
                    weld.Part1 = part1
                    weld.C0 = part0.CFrame:ToObjectSpace(part1.CFrame)
                    weld.C1 = CFrame.identity
                    weld.Parent = part1
                end

                descendant:Destroy()
            end
        end

        local grip = Instance.new("Weld")
        grip.Name = "Grip"
        grip.Part0 = v221
        grip.Part1 = handle
        local rightGripAttachment = v221:FindFirstChild("RightGripAttachment")
        local rightGripAttachment2 = handle:FindFirstChild("RightGripAttachment")
        grip.C0 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then rightGripAttachment.CFrame else CFrame.new(0, -v221.Size.Y / 2, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
        grip.C1 = if rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then rightGripAttachment2.CFrame else CFrame.identity
        grip.Parent = handle
        weapon.Name = "Weapon"
        weapon.Parent = parent
    end

    local function hold(parent, childName, tracks)
        --[[
          name: hold
          line: 861
          upvalues:
            replicatedStorage (copy, index: 1)
        ]]
        local animations = replicatedStorage:FindFirstChild("Assets")
            and replicatedStorage.Assets:FindFirstChild("Animations")
        local child = animations and animations:FindFirstChild(childName)
        local humanoid = parent:FindFirstChildOfClass("Humanoid")

        if not child or not child:IsA("Animation") or not humanoid then
            return
        end

        local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator")
        animator.Parent = humanoid

        pcall(
            function()
                --[[
                  line: 870
                  upvalues:
                    animator (copy, index: 1)
                    child (copy, index: 2)
                    tracks (copy, index: 3)
                ]]
                local v244 = animator:LoadAnimation(child)
                v244.Looped = true
                v244:Play(0)
                table.insert(tracks, v244)
            end
        )
    end

    local v245 = {
        ["3v3"] = {
            eye = Vector3.new(0.800000011920929, 3.0999999046325684, -15.5),
            target = Vector3.new(0, 3.75, 1.399999976158142),
            fov = 30,
            fighters = {{at = Vector3.new(3.9000000953674316, 3, 3.4000000953674316), yaw = -24, item = "spear", anim = "Hold_Spear", look = color3FromRGB(38, 86, 160)}, {at = Vector3.new(-3.9000000953674316, 3, 3.200000047683716), yaw = 28, item = "battle_axe", anim = "Hold_Heavy", look = color3FromRGB(38, 86, 160)}, {look = "you", at = Vector3.new(0, 3, 0), yaw = 12, item = "bronze_sword", anim = "Hold_Sword"}}
        },
        ["1v1"] = {eye = Vector3.new(0, 3.299999952316284, -15.600000381469727), target = Vector3.new(0, 3.799999952316284, 0.5), fov = 30, fighters = {{at = Vector3.new(-2.549999952316284, 3, 1), yaw = -32, item = "battle_axe", anim = "Hold_Heavy", look = color3FromRGB(84, 18, 28)}, {look = "you", at = Vector3.new(2.700000047683716, 3, 0), yaw = 40, item = "bronze_sword", anim = "Hold_Sword"}}},
        ["2v2"] = {eye = Vector3.new(0.4000000059604645, 3.200000047683716, -15.199999809265137), target = Vector3.new(-0.30000001192092896, 3.75, 1), fov = 30, fighters = {{at = Vector3.new(-2.299999952316284, 3, 2), yaw = 22, item = "spear", anim = "Hold_Spear", look = color3FromRGB(38, 86, 160)}, {look = "you", at = Vector3.new(1.5, 3, 0), yaw = 16, item = "bronze_sword", anim = "Hold_Sword"}}},
        gungame = {
            eye = Vector3.new(0.20000000298023224, 4.599999904632568, -17),
            target = Vector3.new(0, 4, 3.4000000953674316),
            fov = 36,
            fighters = {
                {at = Vector3.new(-1.899999976158142, 3, 10.5), yaw = -10, item = "bare_fists", anim = "Gauntlets_Hold", look = color3FromRGB(118, 30, 64)},
                {at = Vector3.new(4.199999809265137, 3, 7.400000095367432), yaw = -28, item = "longbow", anim = "Hold_Bow", look = color3FromRGB(132, 58, 22)},
                {at = Vector3.new(-4.599999904632568, 3, 6.599999904632568), yaw = 34, item = "battle_axe", anim = "Hold_Heavy", look = color3FromRGB(96, 22, 44)},
                {at = Vector3.new(5.400000095367432, 3, 2.4000000953674316), yaw = -50, item = "spear", anim = "Hold_Spear", look = color3FromRGB(140, 40, 30)},
                {at = Vector3.new(-5, 3, 2), yaw = -70, item = "musket", anim = "Crossbow_Aim", look = color3FromRGB(150, 28, 40)},
                {look = "you", at = Vector3.new(-1.100000023841858, 3.9000000953674316, -5.199999809265137), yaw = -45, item = "crossbow", anim = "Hold_Heavy", skin = Skins.GUNGAME_REWARD.skin}
            }
        }
    }
    local character = nil
    local hasAppearanceLoaded = false

    local function clearScene(a249)
        --[[
          name: clearScene
          line: 935
        ]]
        if const scene = a249.scene then
            for _, track in scene.tracks do
                pcall(
                    function()
                        --[[
                          line: 939
                          upvalues:
                            track (copy, index: 1)
                        ]]
                        track:Stop(0)
                    end
                )
            end

            scene.wm:Destroy()
            scene.cam:Destroy()
            a249.scene = nil
        end
    end

    local function buildScene(a254)
        --[[
          name: buildScene
          line: 948
          upvalues:
            clearScene (copy, index: 1)
            v245 (copy, index: 2)
            snapshotCharacter (copy, index: 3)
            silhouette (copy, index: 4)
            weapon (copy, index: 5)
            theme (copy, index: 6)
            hold (copy, index: 7)
        ]]
        clearScene(a254)
        local v255 = v245[a254.def.id]
        if not v255 then
            return false
        end

        local worldModel = Instance.new("WorldModel")
        worldModel.Parent = a254.vpf
        local tracks = {}
        local v258 = false

        for _, fighter in v255.fighters do
            if const parent = snapshotCharacter() then
                v258 = true

                if fighter.look ~= "you" then
                    silhouette(parent, fighter.look)
                end

                local item = fighter.item
                local color = if fighter.look ~= "you" then theme.Lighten(fighter.look, 0.12) else nil
                weapon(parent, item, color, fighter.skin)
                parent:PivotTo(CFrame.new(fighter.at) * CFrame.Angles(0, math.rad(fighter.yaw), 0))
                parent.Parent = worldModel
                hold(parent, fighter.anim, tracks)
            end
        end

        local camera = Instance.new("Camera")
        camera.FieldOfView = v255.fov
        camera.CFrame = CFrame.lookAt(v255.eye, v255.target)
        camera.Parent = a254.vpf
        a254.vpf.CurrentCamera = camera
        a254.scene = {built = true, vpf = a254.vpf, wm = worldModel, cam = camera, target = v255.target, eye = v255.eye, phase = a254.index * 1.7, tracks = tracks}

        return v258
    end

    local function ensureScenes()
        --[[
          name: ensureScenes
          line: 980
          upvalues:
            localPlayer (copy, index: 1)
            character (ref,  index: 2)
            hasAppearanceLoaded (ref,  index: 3)
            v84 (copy, index: 4)
            buildScene (copy, index: 5)
        ]]
        local character2 = localPlayer.Character
        local hasAppearanceLoaded2 = localPlayer:HasAppearanceLoaded()

        if character2 == character and (hasAppearanceLoaded or not hasAppearanceLoaded2) and v84[1] and v84[1].scene then
            for _, v269 in v84 do
                if v269.scene then
                    for _, track in v269.scene.tracks do
                        if not track.IsPlaying then
                            track:Play(0)
                        end
                    end
                end
            end

            return
        end

        if not character2 then
            return
        end

        character = character2
        hasAppearanceLoaded = hasAppearanceLoaded2

        for _, v273 in v84 do
            buildScene(v273)
        end
    end

    localPlayer.CharacterAdded:Connect(
        function()
            --[[
              line: 1004
              upvalues:
                character (ref, index: 1)
            ]]
            character = nil
        end
    )

    local function paintCta(a275, a276: boolean, visible: boolean)
        --[[
          name: paintCta
          line: 1009
          upvalues:
            buttonStyles (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local v278

        if visible then
            v278 = buttonStyles.Disabled
        else
            v278 = if a276 then buttonStyles.Primary else buttonStyles.Dark
        end

        a275.ctaGrad.Color = ColorSequence.new(v278.top, v278.bottom)
        a275.ctaLip.BackgroundColor3 = v278.lip
        a275.ctaStroke.Color = v278.stroke
        a275.ctaLabel.TextColor3 = v278.text
        a275.ctaLabel.Visible = not visible
        a275.ctaKey.Visible = not visible and not ui.Touch and not ui.Gamepad
        a275.ctaPad.Visible = a276 and not visible
        a275.lockRow.Visible = visible
    end

    local function paint()
        --[[
          name: paint
          line: 1021
          upvalues:
            ui2 (ref,  index: 1)
            SettingsStore (copy, index: 2)
            v13 (copy, index: 3)
            v84 (copy, index: 4)
            lockReason (copy, index: 5)
            focus (ref,  index: 6)
            Config (ref,  index: 7)
            state (copy, index: 8)
            paintCta (copy, index: 9)
            color3FromRGB (copy, index: 10)
            colors (copy, index: 11)
            Skins (copy, index: 12)
            a21 (copy, index: 13)
            ui6 (ref,  index: 14)
            ui7 (ref,  index: 15)
            v81 (ref,  index: 16)
            v82 (ref,  index: 17)
        ]]
        if not ui2 then
            return
        end

        local flooredValue = math.floor((SettingsStore.Get("modeSel")))
        local v281 = bit32.btest(flooredValue, 8) and "gungame"
            or bit32.btest(flooredValue, 16) and "2v2"
            or bit32.btest(flooredValue, 1) and "1v1"
            or "3v3"
        local v282 = false

        for _, v284 in v13 do
            if v284.id == v281 then
                v282 = true
                break
            end
        end

        local v285 = not v282 and "3v3" or v281
        local v286 = bit32.btest(math.floor((SettingsStore.Get("modeSel"))), 32)
        local number

        for _, v289 in v84 do
            local text
            local id = v289.def.id
            local v292 = lockReason(id)
            local visible = v292 ~= nil
            local v294 = v289.index == focus
            local roundsText = v289.roundsText

            if id == "gungame" then
                text = "FREE FOR ALL  ·  6 PLAYERS"
            else
                local modes
                local mode
                local mode2
                local v299
                local stringFormat = string.format

                if type(Config) == "table" then
                    modes = Config.MODES
                else
                    modes = nil
                end

                if type(modes) == "table" then
                    mode = modes[id]
                else
                    mode = nil
                end

                if type(mode) == "table" then
                    mode2 = mode
                else
                    mode2 = nil
                end

                number = tonumber((mode2 and mode2.roundsToWin))

                if number then
                    v299 = number
                else
                    v299 = state.DEFAULT_ROUNDS_TO_WIN
                end

                text = stringFormat("FIRST TO %d", (math.clamp(math.floor(v299), 1, 9)))
            end

            roundsText.Text = text
            v289.lockText.Text = v292 or ""
            paintCta(v289, v294, visible)
            v289.vpf.ImageColor3 = if visible then color3FromRGB(150, 154, 164) else Color3.new(1, 1, 1)
            v289.veil.Visible = visible

            for _, v302 in v289.deco do
                if v302:IsA("ImageLabel") then
                    local v303

                    if visible then
                        v303 = color3FromRGB(120, 124, 136)
                    else
                        v303 = v302:GetAttribute("Tint") or v302.ImageColor3
                    end

                    v302.ImageColor3 = v303
                end
            end

            v289.name.TextColor3 = if visible then colors.TextDim else colors.Text
            v289.topPill.Visible = id == v285 and not visible
            v289.newPill.Visible = id == "2v2" and not v286 and not visible
            v289.ring.Color = if visible then colors.TextMuted else colors.Accent

            if const rewardText = v289.rewardText then
                local wins = Skins.GUNGAME_REWARD.wins
                local skins = a21.Skins
                local skins2 = skins
                local _

                if skins2 then
                    _ = skins.Owns(Skins.GUNGAME_REWARD.skin)
                end

                local v309 = not skins and 0 or math.min(skins.GunWins(), wins)
                rewardText.Text = id and "CHAMPION SKIN UNLOCKED"
                    or string.format("WIN %d GAMES  ·  LIMITED SKIN  <font color=\"#FFE28C\">%d/%d</font>", wins, v309, wins)
            end
        end

        if ui6 and ui7 and v81 then
            local v310 = 0.5 < SettingsStore.Get("mmRanked")
            ui7.Text = v310 and "RANKED" or "UNRANKED"
            ui7.TextColor3 = if v310 then colors.Text else colors.TextDim
            v81:Set(v310)

            if v82 and v82:IsA("ImageLabel") then
                v82.ImageTransparency = v310 and 0 or 0.6
            end

            if const uiStroke = ui6:FindFirstChildOfClass("UIStroke") then
                uiStroke.Color = if v310 then colors.Accent else colors.Stroke
                uiStroke.Transparency = v310 and 0.55 or 0.86
            end
        end
    end

    local function setFocus(a313, a314: boolean?)
        --[[
          name: setFocus
          line: 1073
          upvalues:
            v84 (copy, index: 1)
            focus (ref,  index: 2)
            ui (copy, index: 3)
            a21 (copy, index: 4)
            paint (copy, index: 5)
            open2 (ref,  index: 6)
            guiService (copy, index: 7)
        ]]
        local clampedValue = math.clamp(a313, 1, #v84)

        if clampedValue ~= focus then
            focus = clampedValue

            if not ui.Touch then
                a21.Sounds.Play("Hover")
            end

            paint()

            if ui.Gamepad
                and not a314
                and open2
                and v84[clampedValue]
                and guiService.SelectedObject ~= v84[clampedValue].btn
            then
                guiService.SelectedObject = v84[clampedValue].btn
            end
        end
    end

    local function layout()
        --[[
          name: layout
          line: 1090
          upvalues:
            ui2 (ref,  index: 1)
            ui4 (ref,  index: 2)
            ui5 (ref,  index: 3)
            scaleObj (ref,  index: 4)
            geo (copy, index: 5)
            v13 (copy, index: 6)
            udim2FromOffset (copy, index: 7)
            ui (copy, index: 8)
            parent (ref,  index: 9)
            v84 (copy, index: 10)
        ]]
        if not ui2 or not ui4 or not ui5 or not scaleObj then
            return
        end

        local v317 = geo()
        local v318 = #v13 * v317.W + (#v13 - 1) * v317.gap
        local v319 = v317.headH + v317.headGap + v317.H
        ui4.Size = udim2FromOffset(v318, v319)
        local v320 = ui.CanvasSize()
        local v321 = ui.TopInset()
        local scale = math.min(1, (v320.X - 32) / v318, ((v320.Y - v321) - 16) / (v319 + 14))
        scaleObj.Scale = scale
        local v323 = math.max(v320.Y / 2, (v321 + 8) + ((v319 * scale) / 2))
        ui4.Position = UDim2.new(0.5, 0, 0, (math.floor(v323)))
        ui5.Size = UDim2.new(1, 0, 0, v317.headH)

        if parent then
            parent.TextSize = v317.titleSize
        end

        for v324, v325 in v84 do
            v325.btn.Size = udim2FromOffset(v317.W, v317.H)
            v325.btn.Position = udim2FromOffset((v324 - 1) * (v317.W + v317.gap), v317.headH + v317.headGap)
        end
    end

    local function close()
        --[[
          name: close
          line: 1115
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("Mode")
    end

    local function pick(a328: number)
        --[[
          name: pick
          line: 1119
          upvalues:
            v84 (copy, index: 1)
            v89 (ref,  index: 2)
            open2 (ref,  index: 3)
            lockReason (copy, index: 4)
            a21 (copy, index: 5)
            ui (copy, index: 6)
            setFocus (copy, index: 7)
            SettingsStore (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            menuManager (copy, index: 10)
        ]]
        local v329 = v84[a328]

        if not v329 or v89 or not open2 then
            return
        end

        local id = v329.def.id

        if lockReason(id) then
            a21.Sounds.Play("Error")
            ui.Shake(v329.lift, 7)
            ui.Bump(v329.lockRow, 0.08)

            return
        end

        if not a21.LobbyHud or not a21.LobbyHud.Queue then
            return
        end

        v89 = true
        setFocus(a328)
        local v331 = bit32.band(math.floor((SettingsStore.Get("modeSel"))), 4294967270)

        if id == "1v1" then
            v331 = bit32.bor(v331, 1, 4)
        elseif id == "2v2" then
            v331 = bit32.bor(v331, 16, 32)
        elseif id == "gungame" then
            v331 = bit32.bor(v331, 8)
        end

        if v331 ~= math.floor((SettingsStore.Get("modeSel"))) then
            SettingsStore.Set("modeSel", v331, true)
        end

        local udim2 = UDim2.new()
        ui.Tween(v329.lift, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = udim2 + udim2FromOffset(0, 5)})
        v329.ctaGlow.BackgroundTransparency = 0.55
        local v333 = {BackgroundTransparency = 1}
        ui.Tween(v329.ctaGlow, TweenInfo.new(0.3, Enum.EasingStyle.Quad), v333)

        task.delay(
            0.11,
            function()
                --[[
                  line: 1151
                  upvalues:
                    v89 (ref,  index: 1)
                    open2 (ref,  index: 2)
                    menuManager (copy, index: 3)
                    a21 (copy, index: 4)
                    id (copy, index: 5)
                ]]
                v89 = false

                if open2 then
                    menuManager.Close("Mode")
                end

                if a21.LobbyHud.CanPlay == nil or a21.LobbyHud.CanPlay() then
                    a21.LobbyHud.Queue(id)
                end
            end
        )
    end

    local function build()
        --[[
          name: build
          line: 1163
          upvalues:
            geo (copy, index: 1)
            ui2 (ref,  index: 2)
            ui (copy, index: 3)
            a21 (copy, index: 4)
            ui3 (ref,  index: 5)
            colors (copy, index: 6)
            selectionImageObject (ref,  index: 7)
            ui4 (ref,  index: 8)
            udim2FromOffset (copy, index: 9)
            v13 (copy, index: 10)
            scaleObj (ref,  index: 11)
            ui5 (ref,  index: 12)
            parent (ref,  index: 13)
            fonts (copy, index: 14)
            close (copy, index: 15)
            close2 (ref,  index: 16)
            ui6 (ref,  index: 17)
            theme (copy, index: 18)
            v82 (ref,  index: 19)
            RankArt (copy, index: 20)
            ui7 (ref,  index: 21)
            v81 (ref,  index: 22)
            SettingsStore (copy, index: 23)
            paint (copy, index: 24)
            makeCard (copy, index: 25)
            v84 (copy, index: 26)
            setFocus (copy, index: 27)
            v89 (ref,  index: 28)
            lockReason (copy, index: 29)
            pick (copy, index: 30)
            timestamp (ref,  index: 31)
            menuManager (copy, index: 32)
            guiService (copy, index: 33)
            v86 (ref,  index: 34)
            layout (copy, index: 35)
        ]]
        local v335 = geo()
        ui2 = ui.new("Frame", {Name = "ModeSelect", Visible = false, Size = UDim2.fromScale(1, 1), Parent = a21.Canvas.Menus})
        local parent2 = ui2
        ui3 = ui.new("TextButton", {Name = "ModeSelectBackdrop", BackgroundTransparency = 1, Modal = true, Selectable = false, Visible = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = ui.BackdropCanvas
            or parent2})
        selectionImageObject = ui.new("Frame", {Name = "NoRing", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)})
        ui4 = ui.new("Frame", {Name = "Holder", Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset((#v13 * v335.W) + ((#v13 - 1) * v335.gap), v335.headH + v335.headGap + v335.H), Parent = parent2})
        local parent3 = ui4
        scaleObj = ui.GetScaleObj(parent3, "FitScale")

        pcall(
            function()
                --[[
                  line: 1188
                  upvalues:
                    parent3 (copy, index: 1)
                ]]
                parent3.SelectionGroup = true
                parent3.SelectionBehaviorUp, parent3.SelectionBehaviorDown = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
                parent3.SelectionBehaviorLeft, parent3.SelectionBehaviorRight = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
            end
        )

        ui5 = ui.new("Frame", {Name = "Header", Size = UDim2.new(1, 0, 0, v335.headH), Parent = parent3})
        local parent4 = ui5
        parent = ui.new("TextLabel", {Name = "Title", Text = "SELECT MODE", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.new(0.5, 0, 1, 0), FontFace = fonts.Display, TextSize = v335.titleSize, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent4})
        ui.TextStroke(colors.Void, 1.5, 0.5).Parent = parent
        local v339 = ui.WindowCloseSize()

        local function makeClose()
            --[[
              name: makeClose
              line: 1211
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                v339 (ref,  index: 3)
                colors (copy, index: 4)
                parent4 (copy, index: 5)
                close (copy, index: 6)
            ]]
            return ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = udim2FromOffset(v339, v339), Color = colors.Raised, HoverColor = colors.Danger, Parent = parent4, OnClick = close})
        end

        close2 = makeClose()

        ui.TouchChanged:Connect(
            function()
                --[[
                  line: 1226
                  upvalues:
                    close2 (ref,  index: 1)
                    v339 (ref,  index: 2)
                    ui (copy, index: 3)
                    makeClose (copy, index: 4)
                ]]
                if close2 then
                    close2:Destroy()
                end

                v339 = ui.WindowCloseSize()
                close2 = makeClose()
            end
        )

        ui6 = ui.new(
            "TextButton",
            {
                Name = "Ranked",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -(v339 + 14), 0.5, 0),
                Size = udim2FromOffset(0, (math.min(v339, 52))),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundColor3 = colors.Panel,
                BackgroundTransparency = 0.15,
                Selectable = true,
                ui.Corner(theme.Radius.Pill),
                ui.Stroke(colors.Stroke, 1, 0.86),
                ui.Padding(0, 10, 0, 14),
                (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)),
                Parent = parent4
            }
        )
        local parent5 = ui6
        v82 = RankArt.Trophy(24, {LayoutOrder = 1, Parent = parent5})
        ui7 = ui.new("TextLabel", {Name = "Title", Text = "RANKED", TextSize = 18, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent5})
        v81 = ui.Switch({Width = 50, LayoutOrder = 3, Parent = parent5})

        parent5.Activated:Connect(
            function()
                --[[
                  line: 1263
                  upvalues:
                    a21 (copy, index: 1)
                    SettingsStore (copy, index: 2)
                    paint (copy, index: 3)
                ]]
                a21.Sounds.Play("Click")
                local set = SettingsStore.Set
                local v343 = 0.5 < SettingsStore.Get("mmRanked") and 0 or 1
                set("mmRanked", v343, "now")
                paint()
            end
        )

        for index, def in v13 do
            local card = makeCard(def, index, parent3)
            v84[index] = card

            card.btn.MouseEnter:Connect(
                function()
                    --[[
                      line: 1272
                      upvalues:
                        card (copy, index: 1)
                        ui (copy, index: 2)
                        setFocus (copy, index: 3)
                        index (copy, index: 4)
                    ]]
                    card.hover = true

                    if not ui.Touch then
                        setFocus(index)
                    end
                end
            )

            card.btn.MouseLeave:Connect(
                function()
                    --[[
                      line: 1278
                      upvalues:
                        card (copy, index: 1)
                    ]]
                    card.hover = false
                end
            )

            card.btn.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 1281
                      upvalues:
                        v89 (ref,  index: 1)
                        lockReason (copy, index: 2)
                        def (copy, index: 3)
                        ui (copy, index: 4)
                        card (copy, index: 5)
                        udim2FromOffset (copy, index: 6)
                    ]]
                    if not v89 and not lockReason(def.id) then
                        ui.Tween(card.lift, TweenInfo.new(0.06, Enum.EasingStyle.Quad), {Position = udim2FromOffset(0, 3)})
                    end
                end
            )

            card.btn.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 1286
                      upvalues:
                        v89 (ref,  index: 1)
                        ui (copy, index: 2)
                        card (copy, index: 3)
                        theme (copy, index: 4)
                    ]]
                    if not v89 then
                        ui.Tween(card.lift, theme.Tween.PopSmall, {Position = UDim2.new()})
                    end
                end
            )

            card.btn.Activated:Connect(
                function()
                    --[[
                      line: 1291
                      upvalues:
                        pick (copy, index: 1)
                        index (copy, index: 2)
                    ]]
                    pick(index)
                end
            )
        end

        local v347 = false
        local ui8 = ui3

        ui8.InputBegan:Connect(
            function(a349)
                --[[
                  line: 1298
                  upvalues:
                    v347 (ref, index: 1)
                ]]
                local userInputType = a349.UserInputType

                if userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch then
                    v347 = true
                end
            end
        )

        ui8.Activated:Connect(
            function()
                --[[
                  line: 1304
                  upvalues:
                    timestamp (ref,  index: 1)
                    v347 (ref,  index: 2)
                    a21 (copy, index: 3)
                    menuManager (copy, index: 4)
                ]]
                if os.clock() - timestamp < 0.4 or not v347 then
                    return
                end

                a21.Sounds.Play("Close")
                menuManager.Close("Mode")
            end
        )

        guiService:GetPropertyChangedSignal("SelectedObject"):Connect(
            function()
                --[[
                  line: 1312
                  upvalues:
                    guiService (copy, index: 1)
                    v84 (copy, index: 2)
                    v86 (ref,  index: 3)
                    setFocus (copy, index: 4)
                ]]
                local selectedObject = guiService.SelectedObject

                for v352, v353 in v84 do
                    if selectedObject == v353.btn then
                        v86 = true
                        setFocus(v352, true)
                    end
                end
            end
        )

        layout()
    end

    local v354 = {TR_Menus = true, TR_Backdrop = true, TR_TopbarSettings = true, TR_Loading = true, TR_Teleport = true, TR_Reveal = true, TR_RevealSafe = true, TR_RankUp = true, TR_Replay = true, TR_ReplayFrame = true, TR_ReplayHud = true, CombatHUD = true, CombatTouch = true, CharacterTouch = true, TouchGui = true, Chat = true, BubbleChat = true}
    local v355 = {}
    local v356 = {}
    local v357 = false

    local function hideOne(descendant)
        --[[
          name: hideOne
          line: 1341
          upvalues:
            v354 (copy, index: 1)
            a21 (copy, index: 2)
            v355 (copy, index: 3)
            v356 (copy, index: 4)
        ]]
        if v354[descendant.Name] then
            return
        end

        local firstAncestorWhichIsA = descendant:FindFirstAncestorWhichIsA("ScreenGui")

        if firstAncestorWhichIsA and v354[firstAncestorWhichIsA.Name] then
            return
        end

        if descendant:IsA("ScreenGui") then
            if descendant.Parent == a21.PlayerGui and descendant.Enabled then
                descendant.Enabled = false
                v355[descendant] = true
            end
        elseif (descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui")) and v356[descendant] == nil then
            pcall(
                function()
                    --[[
                      line: 1355
                      upvalues:
                        descendant (copy, index: 1)
                        v356 (copy, index: 2)
                    ]]
                    descendant.MaxDistance, v356[descendant] = 0.001, descendant.MaxDistance
                end
            )
        end
    end

    local function sweepOthers()
        --[[
          name: sweepOthers
          line: 1362
          upvalues:
            a21 (copy, index: 1)
            hideOne (copy, index: 2)
        ]]
        for _, descendant in a21.PlayerGui:GetDescendants() do
            if descendant:IsA("LayerCollector") then
                hideOne(descendant)
            end
        end

        if const trContractDisplay = workspace:FindFirstChild("TR_ContractDisplay") then
            for _, descendant in trContractDisplay:GetDescendants() do
                if descendant:IsA("LayerCollector") then
                    hideOne(descendant)
                end
            end
        end
    end

    local function hideOthers(a368: boolean)
        --[[
          name: hideOthers
          line: 1377
          upvalues:
            v357 (ref,  index: 1)
            a21 (copy, index: 2)
            sweepOthers (copy, index: 3)
            v355 (copy, index: 4)
            v356 (copy, index: 5)
        ]]
        if v357 == a368 then
            return
        end

        v357 = a368
        a21.SetHudHidden("ModeSelect", a368)

        if a21.TopbarSettings and type(a21.TopbarSettings.SetHidden) == "function" then
            pcall(a21.TopbarSettings.SetHidden, "ModeSelect", a368)
        end

        if a368 then
            sweepOthers()
            return
        end

        for v369 in v355 do
            if v369.Parent then
                v369.Enabled = true
            end
        end

        table.clear(v355)

        for v370, maxDistance in v356 do
            if v370.Parent then
                pcall(
                    function()
                        --[[
                          line: 1398
                          upvalues:
                            v370 (copy, index: 1)
                            maxDistance (copy, index: 2)
                        ]]
                        v370.MaxDistance = maxDistance
                    end
                )
            end
        end

        table.clear(v356)
    end

    local timestamp2 = 0
    local renderSteppedConnection = nil
    local v374 = false
    local timestamp3 = 0

    local function quintOut(a377)
        --[[
          name: quintOut
          line: 1414
        ]]
        return 1 - ((1 - a377) ^ 5)
    end

    local function cardDelay(a379)
        --[[
          name: cardDelay
          line: 1417
        ]]
        return ((a379 - 1) * 0.07) + 0.05
    end

    local function step(deltaTime: number)
        --[[
          name: step
          line: 1420
          upvalues:
            v357 (ref,  index: 1)
            timestamp2 (ref,  index: 2)
            sweepOthers (copy, index: 3)
            timestamp (ref,  index: 4)
            v374 (ref,  index: 5)
            timestamp3 (ref,  index: 6)
            v84 (copy, index: 7)
            focus (ref,  index: 8)
            v86 (ref,  index: 9)
            ui (copy, index: 10)
            v89 (ref,  index: 11)
        ]]
        local clampedValue
        local timestamp4 = os.clock()

        if v357 and 0.5 < timestamp4 - timestamp2 then
            timestamp2 = timestamp4
            sweepOthers()
        end

        local v384 = timestamp4 - timestamp
        local v385 = 1 - (1 - ((1 - math.clamp(v384 / 0.9, 0, 1)) ^ 5))

        if v374 then
            clampedValue = math.clamp((timestamp4 - timestamp3) / 0.12, 0, 1)
        else
            clampedValue = 0
        end

        for _, v387 in v84 do
            local v388
            local v389 = math.clamp((v384 - (((v387.index - 1) * 0.07) + 0.05)) / 0.24, 0, 1) * (1 - clampedValue)
            local v390 = v387.index == focus and not v374 and 1 or 0
            v387.foc += ((v390 - v387.foc) * math.min(1, deltaTime * 14))
            local foc = v387.foc

            if v387.index ~= focus or v374 then
                v388 = 0
            elseif v387.hover or v86 or ui.Gamepad then
                v388 = 1
            else
                v388 = 0
            end

            v387.up += ((v388 - v387.up) * math.min(1, deltaTime * 16))

            if not v89 and not v374 then
                v387.lift.Position = UDim2.fromOffset(0, v387.up * -7)
            end

            v387.glow.ImageTransparency = 1 - ((foc * 0.42) * v389)
            v387.ring.Transparency = 1 - (foc * v389)

            if const scene = v387.scene then
                local rotationY = math.sin((timestamp4 * 0.45) + scene.phase) * 0.045
                local y = math.sin((timestamp4 * 0.7) + scene.phase) * 0.06
                local v395 = (v385 * 0.16) + 1 - foc * 0.045
                local v396 = (scene.eye - scene.target) * v395
                local v397 = scene.target + CFrame.Angles(0, rotationY, 0):VectorToWorldSpace(v396) + Vector3.new(0, y, 0)
                scene.cam.CFrame = CFrame.lookAt(v397, scene.target)
            end

            for v398, v399 in v387.deco do
                if v399:IsA("ImageLabel") then
                    local v400
                    local baseT = v399:GetAttribute("BaseT")

                    if type(baseT) ~= "number" then
                        baseT = 0.5
                    end

                    if string.sub(v399.Name, 1, 4) == "Beam" then
                        v399.Rotation = (math.sin((timestamp4 * 0.55) + (v398 * 1.9)) * 5) + 180
                        v400 = baseT + math.sin((timestamp4 * 0.9) + v398) * 0.05
                    elseif v399.Name == "Streak" then
                        v400 = baseT + math.sin(timestamp4 * 1.6) * 0.08
                    elseif v399.Name ~= "Rays" then
                        v400 = baseT
                    else
                        v399.Rotation = (timestamp4 * 5) % 360
                        v400 = baseT + math.sin(timestamp4 * 1.1) * 0.04
                    end

                    v399.ImageTransparency = 1 - ((1 - v400) * v389)
                end
            end
        end
    end

    Keybinds.OnInput(
        "Began",
        function(a402, a403)
            --[[
              line: 1473
              upvalues:
                open2 (ref,  index: 1)
                userInputService (copy, index: 2)
                v13 (copy, index: 3)
                v12 (copy, index: 4)
                pick (copy, index: 5)
                v86 (ref,  index: 6)
                setFocus (copy, index: 7)
                focus (ref,  index: 8)
            ]]
            if not open2 or a403 or userInputService:GetFocusedTextBox() then
                return
            end

            local keyCode = a402.KeyCode

            for v405, v406 in v13 do
                if keyCode ~= v406.keyCode and (not v12[v405] or keyCode ~= v12[v405][3]) then
                    continue
                end

                pick(v405)

                return
            end

            if keyCode == Enum.KeyCode.Left then
                v86 = true
                setFocus(focus - 1)

                return
            end

            if keyCode == Enum.KeyCode.Right then
                v86 = true
                setFocus(focus + 1)

                return
            end

            if keyCode == Enum.KeyCode.Return or keyCode == Enum.KeyCode.KeypadEnter then
                pick(focus)
            end
        end
    )

    local count = 0

    local function open()
        --[[
          name: open
          line: 1497
          upvalues:
            ui2 (ref,  index: 1)
            build (copy, index: 2)
            count (ref,  index: 3)
            open2 (ref,  index: 4)
            v374 (ref,  index: 5)
            v89 (ref,  index: 6)
            timestamp (ref,  index: 7)
            SettingsStore (copy, index: 8)
            v13 (copy, index: 9)
            focus (ref,  index: 10)
            lockReason (copy, index: 11)
            v86 (ref,  index: 12)
            v84 (copy, index: 13)
            ui (copy, index: 14)
            ui5 (ref,  index: 15)
            v357 (ref,  index: 16)
            a21 (copy, index: 17)
            sweepOthers (copy, index: 18)
            layout (copy, index: 19)
            paint (copy, index: 20)
            ensureScenes (copy, index: 21)
            ui3 (ref,  index: 22)
            theme (copy, index: 23)
            udim2FromOffset (copy, index: 24)
            renderSteppedConnection (ref,  index: 25)
            runService (copy, index: 26)
            step (copy, index: 27)
        ]]
        if not ui2 then
            build()
        end

        local ui4 = ui2
        count += 1
        open2 = true
        v374 = false
        v89 = false
        timestamp = os.clock()
        local flooredValue = math.floor((SettingsStore.Get("modeSel")))
        local v411 = bit32.btest(flooredValue, 8) and "gungame"
            or bit32.btest(flooredValue, 16) and "2v2"
            or bit32.btest(flooredValue, 1) and "1v1"
            or "3v3"
        local v412 = false

        for _, v414 in v13 do
            if v414.id == v411 then
                v412 = true
                break
            end
        end

        local v415 = not v412 and "3v3" or v411
        focus = 1

        for v416, v417 in v13 do
            if v417.id == "3v3" then
                focus = v416
            end
        end

        for v418, v419 in v13 do
            if v419.id == v415 and not lockReason(v415) then
                focus = v418
            end
        end

        v86 = false

        for _, v421 in v84 do
            ui.Unfade(v421.body)
            v421.foc = v421.index ~= focus and 0 or 1
            v421.up = 0
            v421.hover = false
        end

        ui.Unfade(ui5)

        if v357 ~= true then
            v357 = true
            a21.SetHudHidden("ModeSelect", true)

            if a21.TopbarSettings and type(a21.TopbarSettings.SetHidden) == "function" then
                pcall(a21.TopbarSettings.SetHidden, "ModeSelect", true)
            end

            sweepOthers()
        end

        layout()
        paint()
        ensureScenes()
        ui4.Visible = true
        local ui6 = ui3
        ui6.Visible = true
        ui6.BackgroundTransparency = 1
        ui.Tween(ui6, theme.Tween.Smooth, {BackgroundTransparency = 0.42})
        ui.ResetFade(ui5)
        ui.Enter(ui5, Vector2.new(0, -18), 0, UDim2.new())

        for v423, v424 in v84 do
            local v425
            local v426 = (v423 - 1) * 0.07 + 0.05
            v424.glow.ImageTransparency = 1
            v424.ring.Transparency = 1

            for _, v428 in v424.deco do
                if v428:IsA("ImageLabel") then
                    v428.ImageTransparency = 1
                end
            end

            v424.lift.Position = UDim2.new()
            ui.ResetFade(v424.body)
            ui.FadeIn(v424.body, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v426))
            local position = v424.btn.Position
            v424.btn.Position = position + udim2FromOffset(0, 56)
            ui.Tween(v424.btn, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v426), {Position = position})

            for _, child in v424.lift:GetChildren() do
                if child:IsA("Frame") then
                    if string.sub(child.Name, 1, 6) ~= "Shadow" then
                        continue
                    end

                    local v432 = child:GetAttribute("BaseT")
                    if v432 == nil then
                        child:SetAttribute("BaseT", child.BackgroundTransparency)
                        v432 = child.BackgroundTransparency
                    end

                    child.BackgroundTransparency = 1
                    ui.Tween(child, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v426), {BackgroundTransparency = v432})
                end
            end

            v424.topPill.Visible = false
            local id = v424.def.id
            local flooredValue2 = math.floor((SettingsStore.Get("modeSel")))
            local v435 = bit32.btest(flooredValue2, 8) and "gungame"
                or bit32.btest(flooredValue2, 16) and "2v2"
                or bit32.btest(flooredValue2, 1) and "1v1"
                or "3v3"
            v425 = false

            for _, v437 in v13 do
                if v437.id == v435 then
                    v425 = true
                    break
                end
            end

            local v438 = not v425 and "3v3" or v435

            if id == v438 and not lockReason(v424.def.id) then
                local v439 = count

                task.delay(
                    v426 + 0.32,
                    function()
                        --[[
                          line: 1571
                          upvalues:
                            open2 (ref,  index: 1)
                            v439 (copy, index: 2)
                            count (ref,  index: 3)
                            SettingsStore (copy, index: 4)
                            v13 (copy, index: 5)
                            v424 (copy, index: 6)
                            lockReason (copy, index: 7)
                            ui (copy, index: 8)
                        ]]
                        if open2 and v439 == count then
                            local flooredValue = math.floor((SettingsStore.Get("modeSel")))
                            local v441 = bit32.btest(flooredValue, 8) and "gungame"
                                or bit32.btest(flooredValue, 16) and "2v2"
                                or bit32.btest(flooredValue, 1) and "1v1"
                                or "3v3"
                            local v442 = false

                            for _, v444 in v13 do
                                if v444.id == v441 then
                                    v442 = true
                                    break
                                end
                            end

                            local v445 = not v442 and "3v3" or v441

                            if v445 == v424.def.id and not lockReason(v424.def.id) then
                                v424.topPill.Visible = true
                                ui.Pop(v424.topPill, 0.6)
                            end
                        end
                    end
                )
            end
        end

        renderSteppedConnection = renderSteppedConnection or runService.RenderStepped:Connect(step)
        a21.Sounds.Play("Open")
    end

    local function closeMenu(a447)
        --[[
          name: closeMenu
          line: 1585
          upvalues:
            open2 (ref,  index: 1)
            v374 (ref,  index: 2)
            timestamp3 (ref,  index: 3)
            hideOthers (copy, index: 4)
            count (ref,  index: 5)
            ui2 (ref,  index: 6)
            ui3 (ref,  index: 7)
            renderSteppedConnection (ref,  index: 8)
            v84 (copy, index: 9)
            ui (copy, index: 10)
            ui5 (ref,  index: 11)
            layout (copy, index: 12)
            theme (copy, index: 13)
            udim2FromOffset (copy, index: 14)
        ]]
        if not open2 then
            return
        end

        open2 = false
        local timestamp = os.clock()
        v374 = true
        timestamp3 = timestamp
        hideOthers(false)
        count += 1
        local v449 = count
        local ui4 = ui2
        local ui6 = ui3

        local function done()
            --[[
              name: done
              line: 1596
              upvalues:
                v449 (copy, index: 1)
                count (ref,  index: 2)
                v374 (ref,  index: 3)
                ui4 (copy, index: 4)
                ui6 (copy, index: 5)
                renderSteppedConnection (ref,  index: 6)
                v84 (copy, index: 7)
                ui (copy, index: 8)
                ui5 (ref,  index: 9)
                layout (copy, index: 10)
            ]]
            if v449 ~= count then
                return
            end

            v374 = false
            ui4.Visible = false
            ui6.Visible = false

            if renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil
            end

            for _, v454 in v84 do
                ui.Unfade(v454.body)

                if v454.scene then
                    for _, track in v454.scene.tracks do
                        pcall(
                            function()
                                --[[
                                  line: 1611
                                  upvalues:
                                    track (copy, index: 1)
                                ]]
                                track:Stop(0)
                            end
                        )
                    end
                end
            end

            ui.Unfade(ui5)
            layout()
        end

        if a447 then
            done()
            return
        end

        ui.Tween(ui6, theme.Tween.Close, {BackgroundTransparency = 1})
        ui.FadeOut(ui5, theme.Tween.Close)

        for _, v458 in v84 do
            ui.FadeOut(v458.body, theme.Tween.Close)
            ui.Tween(v458.btn, theme.Tween.Close, {Position = v458.btn.Position + udim2FromOffset(0, 26)})

            for _, child in v458.lift:GetChildren() do
                if child:IsA("Frame") and string.sub(child.Name, 1, 6) == "Shadow" then
                    ui.Tween(child, theme.Tween.Close, {BackgroundTransparency = 1})
                end
            end

            v458.topPill.Visible = false
        end

        task.delay(0.16, done)
    end

    menuManager.Register(
        "Mode",
        {
            open = open,
            close = closeMenu,
            select = (function()
                --[[
                  name: select
                  line: 1642
                  upvalues:
                    v84 (copy, index: 1)
                    focus (ref,  index: 2)
                ]]
                return if const v461 = v84[focus] then v461.btn else nil
            end)
        }
    )

    local function repaint()
        --[[
          name: repaint
          line: 1649
          upvalues:
            open2 (ref,  index: 1)
            paint (copy, index: 2)
        ]]
        if open2 then
            paint()
        end
    end

    state.AttrChanged:Connect(
        function(a463)
            --[[
              line: 1654
              upvalues:
                open2 (ref,  index: 1)
                paint (copy, index: 2)
            ]]
            if a463 == "Duel" and open2 then
                paint()
            end
        end
    )

    SettingsStore.Changed:Connect(
        function(a464)
            --[[
              line: 1659
              upvalues:
                open2 (ref,  index: 1)
                paint (copy, index: 2)
            ]]
            if (a464 == "mmRanked" or a464 == "modeSel") and open2 then
                paint()
            end
        end
    )

    if a21.Party and a21.Party.Changed then
        a21.Party.Changed:Connect(repaint)
    end

    ui.GamepadChanged:Connect(repaint)

    local function relayout()
        --[[
          name: relayout
          line: 1668
          upvalues:
            ui2 (ref,  index: 1)
            layout (copy, index: 2)
        ]]
        if ui2 then
            layout()
        end
    end

    ui.LayoutChanged:Connect(
        function()
            --[[
              line: 1673
              upvalues:
                ui2 (ref,  index: 1)
                open2 (ref,  index: 2)
                menuManager (copy, index: 3)
                v84 (copy, index: 4)
                clearScene (copy, index: 5)
                ui3 (ref,  index: 6)
                ui4 (ref,  index: 7)
                ui5 (ref,  index: 8)
                character (ref,  index: 9)
            ]]
            if ui2 then
                if open2 then
                    menuManager.Close("Mode", true)
                end

                for _, v467 in v84 do
                    clearScene(v467)
                    v467.btn:Destroy()
                end

                table.clear(v84)
                ui2:Destroy()

                if ui3 then
                    ui3:Destroy()
                end

                ui2 = nil
                ui3 = nil
                ui4 = nil
                ui5 = nil
                character = nil
            end
        end
    )

    ui.OnResize(relayout)

    a21.Debug.modeSelect = function(a468, key: number, a470)
        --[[
          line: 1697
          upvalues:
            menuManager (copy, index: 1)
            setFocus (copy, index: 2)
            v13 (copy, index: 3)
            pick (copy, index: 4)
            v60 (ref,  index: 5)
            open2 (ref,  index: 6)
            paint (copy, index: 7)
            v245 (copy, index: 8)
            character (ref,  index: 9)
            ensureScenes (copy, index: 10)
            v84 (copy, index: 11)
            focus (ref,  index: 12)
            SettingsStore (copy, index: 13)
            a21 (copy, index: 14)
            lockReason (copy, index: 15)
        ]]
        local id
        local party

        if a468 == "open" then
            menuManager.Open("Mode")
        elseif a468 == "focus" and type(key) == "number" then
            setFocus(key)
        elseif a468 == "pick" then
            for v473, v474 in v13 do
                if v474.id == key then
                    pick(v473)
                end
            end
        elseif a468 == "hover" and type(key) == "number" then
            setFocus(key)
        elseif a468 == "party" then
            if type(key) ~= "number" then
                v60 = nil
            else
                v60 = math.max(1, (math.floor(key)))
            end

            if open2 then
                paint()
            end
        elseif a468 == "scene" and type(key) == "string" and v245[key] and type(a470) == "table" then
            for v475, v476 in a470 do
                v245[key][v475] = v476
            end

            character = nil

            if open2 then
                ensureScenes()
            end
        elseif a468 == "light" and type(key) == "table" then
            for _, v478 in v84 do
                v478.vpf.Ambient = key.ambient or v478.vpf.Ambient
                v478.vpf.LightColor = key.color or v478.vpf.LightColor
                v478.vpf.LightDirection = key.dir or v478.vpf.LightDirection
            end
        end

        local v479 = {last = nil, bits = nil, ranked = nil, party = nil, open = open2, focus = focus}

        if v84[focus] then
            id = v84[focus].def.id
        else
            id = nil
        end

        v479.focusMode = id
        local flooredValue = math.floor((SettingsStore.Get("modeSel")))
        local v481 = bit32.btest(flooredValue, 8) and "gungame"
            or bit32.btest(flooredValue, 16) and "2v2"
            or bit32.btest(flooredValue, 1) and "1v1"
            or "3v3"
        local v482 = false

        for _, v484 in v13 do
            if v484.id == v481 then
                v482 = true
                break
            end
        end

        v479.last = not v482 and "3v3" or v481
        v479.bits = math.floor((SettingsStore.Get("modeSel")))
        local ranked = 0.5 < SettingsStore.Get("mmRanked")
        v479.ranked = ranked

        if v60 then
            party = v60
            party = v84
        elseif a21.Party and a21.Party.Size then
            party = a21.Party.Size()
            party = v84
        else
            party = 1
            party = v84
        end

        v479.party = party

        for _, v487 in party do
            local id2 = v487.def.id
            local v489 = {locked = lockReason(v487.def.id) or false, scene = v487.scene ~= nil}
            v489.fighters = not v487.scene and 0 or #v487.scene.wm:GetChildren()
            v489.tracks = not v487.scene and 0 or #v487.scene.tracks
            v479[id2] = v489
        end

        return v479
    end
end

return v8