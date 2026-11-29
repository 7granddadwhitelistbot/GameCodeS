local v1
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local guiService = game:GetService("GuiService")
local userInputService = game:GetService("UserInputService")
local Keybinds = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Keybinds"))
local v8 = {}
local color3FromRGB = Color3.fromRGB
local v10 = {
    ["3v3"] = {id = "3v3", name = "3V3", kicker = "TEAM BATTLE", desc = "Team up with two allies. Last team standing takes the round.", play = "PLAY 3V3", key = "1", keyCode = Enum.KeyCode.One},
    ["1v1"] = {id = "1v1", name = "1V1", kicker = "DUEL", desc = "Just you and one rival. No teammates, no excuses.", play = "PLAY 1V1", key = "2", keyCode = Enum.KeyCode.Two},
    gungame = {id = "gungame", name = "GUN GAME", kicker = "12 WEAPONS  ·  1 WINNER", desc = "Every kill hands you the next weapon. A kill with the last one wins.", play = "PLAY GUN GAME", key = "2", nameScale = 0.74, keyCode = Enum.KeyCode.Two}
}
local v11 = {{"1", Enum.KeyCode.One, Enum.KeyCode.KeypadOne}, {"2", Enum.KeyCode.Two, Enum.KeyCode.KeypadTwo}, {"3", Enum.KeyCode.Three, Enum.KeyCode.KeypadThree}}
local v12 = {}
local success, Config = pcall(
    function()
        --[[
          line: 63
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

for _, v16 in v1 do
    local v17 = v10[v16]

    if v17 and #v12 < #v11 then
        local values = table.clone(v17)
        local v19 = v11[#v12 + 1]
        values.key, values.keyCode = v19[1], v19[2]
        table.insert(v12, values)
    end
end

if #v12 == 0 then
    table.insert(v12, v10["3v3"])
end

function v8.Init(a20)
    --[[
      name: Init
      line: 81
      upvalues:
        players (copy, index: 1)
        replicatedStorage (copy, index: 2)
        v12 (copy, index: 3)
        color3FromRGB (copy, index: 4)
        guiService (copy, index: 5)
        Keybinds (copy, index: 6)
        userInputService (copy, index: 7)
        v11 (copy, index: 8)
        runService (copy, index: 9)
    ]]
    local makeCard
    local featuredMode
    local ui = a20.UI
    local theme = a20.Theme
    local state = a20.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local menuManager = a20.MenuManager
    local udim2FromOffset = UDim2.fromOffset
    local localPlayer = players.LocalPlayer
    local SettingsStore = require(script.Parent.Parent:WaitForChild("SettingsStore"))
    local RankArt = require(script.Parent.Parent:WaitForChild("RankArt"))
    local Skins = require(replicatedStorage.Shared:WaitForChild("Skins"))
    local Config = nil
    pcall(
        function()
            --[[
              line: 93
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
          line: 96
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
          line: 101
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

        local v44 = tonumber((mode2 and mode2.roundsToWin)) or state.DEFAULT_ROUNDS_TO_WIN

        return (math.clamp(math.floor(v44), 1, 9))
    end

    local function ranked()
        --[[
          name: ranked
          line: 105
          upvalues:
            SettingsStore (copy, index: 1)
        ]]
        return 0.5 < SettingsStore.Get("mmRanked")
    end

    local function memBits()
        --[[
          name: memBits
          line: 112
          upvalues:
            SettingsStore (copy, index: 1)
        ]]
        return (math.floor((SettingsStore.Get("modeSel"))))
    end

    local function setBits(bits)
        --[[
          name: setBits
          line: 115
          upvalues:
            SettingsStore (copy, index: 1)
        ]]
        if bits ~= math.floor((SettingsStore.Get("modeSel"))) then
            SettingsStore.Set("modeSel", bits, true)
        end
    end

    local function onMenu(a50)
        --[[
          name: onMenu
          line: 120
          upvalues:
            v12 (copy, index: 1)
        ]]
        for _, v52 in v12 do
            if v52.id == a50 then
                return true
            end
        end

        return false
    end

    local function lastMode()
        --[[
          name: lastMode
          line: 128
          upvalues:
            SettingsStore (copy, index: 1)
            v12 (copy, index: 2)
        ]]
        local flooredValue = math.floor((SettingsStore.Get("modeSel")))
        local v55 = bit32.btest(flooredValue, 8) and "gungame" or bit32.btest(flooredValue, 1) and "1v1" or "3v3"
        local v56 = false

        for _, v58 in v12 do
            if v58.id == v55 then
                v56 = true
                break
            end
        end

        if v56 then
            return v55
        end

        return "3v3"
    end

    if type(Config) == "table" and type(Config.FEATURED_MODE) == "string" then
        featuredMode = Config.FEATURED_MODE
    else
        featuredMode = nil
    end

    local function lockReason(a60)
        --[[
          name: lockReason
          line: 136
          upvalues:
            state (copy, index: 1)
            a20 (copy, index: 2)
        ]]
        if a60 ~= "1v1" and a60 ~= "gungame" then
            return nil
        end

        if state.Get("Duel") ~= true then
            return "PLAY 3 MATCHES FIRST"
        end

        local v61 = if a20.Party and a20.Party.Size then a20.Party.Size() else 1

        if not (2 <= v61) then
            return nil
        end

        if a60 == "gungame" then
            return "LEAVE YOUR PARTY TO PLAY GUN GAME"
        end

        return "LEAVE YOUR PARTY TO PLAY 1V1"
    end

    local function geo()
        --[[
          name: geo
          line: 152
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
    local v72 = nil
    local v73 = nil
    local selectionImageObject = nil
    local v75 = {}
    local focus = 1
    local v77 = false
    local open2 = false
    local timestamp = 0
    local v80 = false
    local buttonStyles = ui.ButtonStyles

    local function chip(parent, layoutOrder: number, a85, text: string, a87)
        --[[
          name: chip
          line: 231
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            theme (copy, index: 3)
            fonts (copy, index: 4)
        ]]
        local parent2 = ui.new("Frame", {Name = "Chip" .. layoutOrder, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, a87.chipH), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.25, LayoutOrder = layoutOrder, ui.Corner(theme.Radius.Pill), ui.Stroke(colors.Stroke, 1, 0.88), ui.Padding(0, 13, 0, 9), (ui.List(Enum.FillDirection.Horizontal, 7, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
        a85.LayoutOrder, a85.Parent = 1, parent2

        return parent2, (ui.new("TextLabel", {Name = "Text", LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), Text = text, FontFace = fonts.Heavy, TextSize = a87.chipText, TextColor3 = colors.TextDim, Parent = parent2}))
    end

    makeCard = function(def, index, parent)
        --[[
          name: makeCard
          line: 261
          upvalues:
            geo (copy, index: 1)
            ui (copy, index: 2)
            udim2FromOffset (copy, index: 3)
            selectionImageObject (ref,  index: 4)
            color3FromRGB (copy, index: 5)
            colors (copy, index: 6)
            fonts (copy, index: 7)
            featuredMode (copy, index: 8)
            theme (copy, index: 9)
            Skins (copy, index: 10)
            chip (copy, index: 11)
            buttonStyles (copy, index: 12)
        ]]
        local v92
        local colors2
        local textColor3
        local ui2
        local v96 = geo()
        local v97 = def.id == "1v1"
        local v98 = def.id == "gungame"
        local ui3 = ui.new("TextButton", {Selectable = true, Name = "Mode_" .. def.id, Size = udim2FromOffset(v96.W, v96.H), SelectionImageObject = selectionImageObject, Parent = parent})
        local ui4 = ui.new("Frame", {Name = "Lift", Size = UDim2.fromScale(1, 1), Parent = ui3})
        local image = ui.Image
        local glow = ui.Assets.Icons.Glow
        local v103 = {Name = "Glow", ImageTransparency = 1, ZIndex = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.56), Size = UDim2.fromScale(1.45, 1.3)}

        if v98 then
            v92 = color3FromRGB(255, 170, 70)
        else
            v92 = if v97 then color3FromRGB(255, 120, 110) else colors.Accent
        end

        v103.ImageColor3 = v92
        v103.ScaleType = Enum.ScaleType.Stretch
        v103.Parent = ui4
        local glow6 = image(glow, v103)
        ui.DropShadow(ui4, 20, 10, 0.55)
        local v105 = ui.Panel({Name = "Body", BackgroundTransparency = 0.03, StrokeTransparency = 0.86, ZIndex = 2, Size = UDim2.fromScale(1, 1), TopColor = colors.PanelHi, BottomColor = colors.Panel, Radius = UDim.new(0, 20), Parent = ui4})
        local ui5 = ui.new("Frame", {Name = "Art", Position = udim2FromOffset(v96.pad, v96.pad), Size = UDim2.new(1, v96.pad * -2, 0, v96.art), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (ui.Corner(14)), Parent = v105})
        local bg = ui.Gradient(ColorSequence.new(colors.Panel), nil, 90)
        bg.Parent = ui5
        local deco = {}

        if v98 then
            bg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(150, 66, 22)), ColorSequenceKeypoint.new(0.45, color3FromRGB(86, 30, 18)), ColorSequenceKeypoint.new(1, color3FromRGB(22, 12, 14))})
            bg.Rotation = 90
            table.insert(deco, ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.36), Size = UDim2.fromOffset(560, 560), ImageColor3 = color3FromRGB(255, 196, 110), Parent = ui5}))
            local image2 = ui.Image
            local glow2 = ui.Assets.Icons.Glow
            local v111 = {Name = "GlowC", ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromScale(1.1, 1.2), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(255, 150, 60), Parent = ui5}
            table.insert(deco, image2(glow2, v111))
            local image3 = ui.Image
            local glow3 = ui.Assets.Icons.Glow
            local v114 = {Name = "Floor", ImageTransparency = 0.7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.86), Size = UDim2.fromScale(1.3, 0.5), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(255, 120, 50), Parent = ui5}
            table.insert(deco, image3(glow3, v114))
        elseif v97 then
            bg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(14, 52, 112)), ColorSequenceKeypoint.new(0.47, color3FromRGB(28, 92, 178)), ColorSequenceKeypoint.new(0.5, color3FromRGB(18, 22, 34)), ColorSequenceKeypoint.new(0.53, color3FromRGB(170, 36, 48)), ColorSequenceKeypoint.new(1, color3FromRGB(92, 16, 26))})
            bg.Rotation = 14
            local image4 = ui.Image
            local glow4 = ui.Assets.Icons.Glow
            local v117 = {Name = "GlowL", ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.25, 0.42), Size = UDim2.fromScale(0.75, 1.1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(90, 170, 255), Parent = ui5}
            table.insert(deco, image4(glow4, v117))
            local image5 = ui.Image
            local glow5 = ui.Assets.Icons.Glow
            local v120 = {Name = "GlowR", ImageTransparency = 0.62, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.75, 0.42), Size = UDim2.fromScale(0.75, 1.1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(255, 96, 90), Parent = ui5}
            table.insert(deco, image5(glow5, v120))
            local image6 = ui.Image
            local flare = ui.Assets.Fx.Flare
            local v123 = {Name = "Streak", Rotation = 104, ImageTransparency = 0.45, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.45), Size = UDim2.new(0, 560, 0, 52), ImageColor3 = color3FromRGB(255, 214, 170), Parent = ui5}
            table.insert(deco, image6(flare, v123))
        else
            bg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color3FromRGB(30, 104, 196)), ColorSequenceKeypoint.new(0.55, color3FromRGB(16, 58, 124)), ColorSequenceKeypoint.new(1, color3FromRGB(10, 30, 70))})
            bg.Rotation = 90
            table.insert(deco, ui.Image(ui.Assets.Icons.Glow, {Name = "GlowC", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.38), Size = UDim2.fromScale(1.05, 1.15), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = color3FromRGB(110, 190, 255), Parent = ui5}))

            for v124, v125 in {0.22, 0.5, 0.78} do
                local image7 = ui.Image
                local beam = ui.Assets.Fx.Beam
                local v128 = {Rotation = 180, Name = "Beam" .. v124, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(v125, 0)}
                local newUDim2 = UDim2.new
                local v130 = v124 ~= 2 and 120 or 150
                v128.Size = newUDim2(0, v130, 1, 0)
                v128.ScaleType = Enum.ScaleType.Stretch
                v128.ImageColor3 = color3FromRGB(160, 210, 255)
                v128.ImageTransparency = v124 ~= 2 and 0.8 or 0.72
                v128.Parent = ui5
                table.insert(deco, image7(beam, v128))
            end
        end

        for _, v132 in deco do
            if v132:IsA("ImageLabel") then
                v132:SetAttribute("Tint", v132.ImageColor3)
                v132:SetAttribute("BaseT", v132.ImageTransparency)
            end
        end

        local vpf = ui.new("ViewportFrame", {Name = "Scene", Size = UDim2.fromScale(1, 1), Ambient = color3FromRGB(140, 146, 160), LightColor = color3FromRGB(255, 246, 232), LightDirection = Vector3.new(-0.550000011920929, -0.699999988079071, 0.44999998807907104), ZIndex = 2, (ui.Corner(14)), Parent = ui5})
        local veil = ui.new("Frame", {Name = "Veil", Size = UDim2.fromScale(1, 1), BackgroundColor3 = color3FromRGB(16, 18, 24), BackgroundTransparency = 0.3, Visible = false, ZIndex = 3, (ui.Corner(14)), Parent = ui5})
        local scrim = ui.new("Frame", {Name = "Scrim", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 0.62), BackgroundColor3 = colors.Void, ZIndex = 3, (ui.Gradient(colors.Void, colors.Void, 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.55, 0.55), NumberSequenceKeypoint.new(1, 0.12)}))), Parent = ui5})
        local textSize = math.floor(v96.nameSize * (def.nameScale or 1))
        local newUi = ui.new
        local v138 = {Name = "ModeName", ZIndex = 4, AnchorPoint = Vector2.new(0, 1)}
        local newUDim2 = UDim2.new

        if def.nameScale then
            colors2 = 3
            colors2 = colors
        else
            colors2 = 6
            colors2 = colors
        end

        v138.Position = newUDim2(0, 22, 1, colors2)
        v138.Size = UDim2.new(1, -44, 0, textSize)
        v138.Text = def.name
        v138.FontFace = fonts.Display
        v138.TextSize = textSize
        v138.TextColor3 = colors2.Text
        v138.TextXAlignment = Enum.TextXAlignment.Left
        v138.TextYAlignment = Enum.TextYAlignment.Bottom
        v138.Parent = ui5
        local ui6 = newUi("TextLabel", v138)
        ui.TextStroke(colors2.Void, 2, 0.55).Parent = ui6
        local newUi2 = ui.new
        local v142 = {Name = "Kicker", ZIndex = 4, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 25, 1, -textSize + 8), Size = UDim2.new(1, -50, 0, v96.kickerSize + 4), Text = def.kicker, FontFace = fonts.Heavy, TextSize = v96.kickerSize}

        if v98 then
            textColor3 = color3FromRGB(255, 206, 120)
        else
            textColor3 = if v97 then color3FromRGB(255, 178, 170) else color3FromRGB(150, 206, 255)
        end

        v142.TextColor3 = textColor3
        v142.TextXAlignment = Enum.TextXAlignment.Left
        v142.Parent = ui5
        local ui7 = newUi2("TextLabel", v142)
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

        local rewardText = nil

        if def.id ~= "gungame" then
            ui2 = nil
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

        local v149 = v96.pad + v96.art + 16
        local desc = ui.new("TextLabel", {Name = "Desc", TextWrapped = true, Position = udim2FromOffset(24, v149), Size = UDim2.new(1, -48, 0, (v96.descSize * 2) + 6), Text = def.desc, FontFace = fonts.SemiBold, TextSize = v96.descSize, TextColor3 = colors2.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = v105})
        local chips = ui.new("Frame", {Name = "Chips", Position = udim2FromOffset(22, (v149 + (v96.descSize * 2)) + 16), Size = UDim2.new(1, -44, 0, v96.chipH), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = v105})
        local _, roundsText = chip(chips, 1, ui.Image(ui.Assets.Icons.CrossedArrows, {Size = udim2FromOffset(18, 17), ImageColor3 = colors2.TextDim}), "", v96)
        local ui8 = ui.new("Frame", {Name = "Play", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -v96.pad), Size = UDim2.new(1, v96.pad * -2, 0, v96.cta), Parent = v105})
        local ctaLip = ui.new("Frame", {Name = "Lip", Position = udim2FromOffset(0, 3), Size = UDim2.new(1, 0, 1, -3), BackgroundColor3 = buttonStyles.Dark.lip, (ui.Corner(14)), Parent = ui8})
        local parent4 = ui.new("Frame", {Name = "Face", Size = UDim2.new(1, 0, 1, -3), BackgroundColor3 = Color3.new(1, 1, 1), (ui.Corner(14)), Parent = ui8})
        local ctaGrad = ui.Gradient(buttonStyles.Dark.top, buttonStyles.Dark.bottom, 90)
        ctaGrad.Parent = parent4

        local ctaStroke = ui.Stroke(buttonStyles.Dark.stroke, 1, 0.6)
        ctaStroke.Parent = parent4
        local ctaGlow = ui.new("Frame", {Name = "Glow", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, ZIndex = 3, (ui.Corner(14)), Parent = parent4})
        local ctaLabel = ui.new("TextLabel", {Name = "Label", ZIndex = 2, Size = UDim2.fromScale(1, 1), Text = def.play, FontFace = fonts.Display, TextSize = v96.ctaText, TextColor3 = colors2.Text, Parent = parent4})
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
            body = v105,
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

    local v168 = {ForceField = true, Sound = true, BillboardGui = true, SurfaceGui = true, ProximityPrompt = true, Highlight = true, SelectionBox = true, ClickDetector = true, Fire = true, Smoke = true, Sparkles = true, BodyGyro = true, BodyPosition = true, BodyVelocity = true, AlignPosition = true, AlignOrientation = true, LinearVelocity = true, AngularVelocity = true, VectorForce = true}

    local function snapshotCharacter()
        --[[
          name: snapshotCharacter
          line: 651
          upvalues:
            localPlayer (copy, index: 1)
            v168 (copy, index: 2)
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
                  line: 658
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

        for v176 in fighter:GetAttributes() do
            fighter:SetAttribute(v176, nil)
        end

        for _, descendant in fighter:GetDescendants() do
            local v179

            if descendant:IsA("ParticleEmitter") then
                v179 = descendant:FindFirstAncestorOfClass("Accessory") == nil
            elseif descendant:IsA("Trail") then
                v179 = descendant:FindFirstAncestorOfClass("Accessory") == nil
            elseif descendant:IsA("Beam") then
                v179 = descendant:FindFirstAncestorOfClass("Accessory") == nil
            else
                v179 = descendant:IsA("Light")
                v179 = v179 and descendant:FindFirstAncestorOfClass("Accessory") == nil
            end

            if descendant:IsA("LuaSourceContainer") or descendant:IsA("Tool") or v168[descendant.ClassName] or v179 then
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
                  line: 708
                  upvalues:
                    humanoid (copy, index: 1)
                ]]
                humanoid.EvaluateStateMachine = false
            end
        )
        humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        humanoid.BreakJointsOnDeath = false
        local v193 = fighter:FindFirstChild("HumanoidRootPart")
        v193.Anchored = true
        v193.Transparency = 1
        v193 = fighter:FindFirstChild("TribesHull")

        if v193 then
            v193:Destroy()
        end

        fighter.Name = "Fighter"

        return fighter
    end

    local function silhouette(parent, color)
        --[[
          name: silhouette
          line: 725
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
                              line: 736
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
          line: 746
          upvalues:
            replicatedStorage (copy, index: 1)
            Skins (copy, index: 2)
        ]]
        local instance = replicatedStorage:FindFirstChild("Assets")
        instance = instance and instance:FindFirstChild("Weapons")
        local child = instance and instance:FindFirstChild(childName)
        local v208 = parent:FindFirstChild("RightHand") or parent:FindFirstChild("Right Arm")

        if not child or not v208 or not v208:IsA("BasePart") then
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
                              line: 778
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
        grip.Part0 = v208
        grip.Part1 = handle
        local rightGripAttachment = v208:FindFirstChild("RightGripAttachment")
        local rightGripAttachment2 = handle:FindFirstChild("RightGripAttachment")
        grip.C0 = if rightGripAttachment and rightGripAttachment:IsA("Attachment") then rightGripAttachment.CFrame else CFrame.new(0, -v208.Size.Y / 2, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
        grip.C1 = if rightGripAttachment2 and rightGripAttachment2:IsA("Attachment") then rightGripAttachment2.CFrame else CFrame.identity
        grip.Parent = handle
        weapon.Name = "Weapon"
        weapon.Parent = parent
    end

    local function hold(parent, childName, tracks)
        --[[
          name: hold
          line: 818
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
                  line: 827
                  upvalues:
                    animator (copy, index: 1)
                    child (copy, index: 2)
                    tracks (copy, index: 3)
                ]]
                local v231 = animator:LoadAnimation(child)
                v231.Looped = true
                v231:Play(0)
                table.insert(tracks, v231)
            end
        )
    end

    local v232 = {
        ["3v3"] = {
            eye = Vector3.new(0.800000011920929, 3.0999999046325684, -15.5),
            target = Vector3.new(0, 3.75, 1.399999976158142),
            fov = 30,
            fighters = {{at = Vector3.new(3.9000000953674316, 3, 3.4000000953674316), yaw = -24, item = "spear", anim = "Hold_Spear", look = color3FromRGB(38, 86, 160)}, {at = Vector3.new(-3.9000000953674316, 3, 3.200000047683716), yaw = 28, item = "battle_axe", anim = "Hold_Heavy", look = color3FromRGB(38, 86, 160)}, {look = "you", at = Vector3.new(0, 3, 0), yaw = 12, item = "bronze_sword", anim = "Hold_Sword"}}
        },
        ["1v1"] = {eye = Vector3.new(0, 3.299999952316284, -15.600000381469727), target = Vector3.new(0, 3.799999952316284, 0.5), fov = 30, fighters = {{at = Vector3.new(-2.549999952316284, 3, 1), yaw = -32, item = "battle_axe", anim = "Hold_Heavy", look = color3FromRGB(84, 18, 28)}, {look = "you", at = Vector3.new(2.700000047683716, 3, 0), yaw = 40, item = "bronze_sword", anim = "Hold_Sword"}}},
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

    local function clearScene(a236)
        --[[
          name: clearScene
          line: 881
        ]]
        if const scene = a236.scene then
            for _, track in scene.tracks do
                pcall(
                    function()
                        --[[
                          line: 885
                          upvalues:
                            track (copy, index: 1)
                        ]]
                        track:Stop(0)
                    end
                )
            end

            scene.wm:Destroy()
            scene.cam:Destroy()
            a236.scene = nil
        end
    end

    local function buildScene(a241)
        --[[
          name: buildScene
          line: 894
          upvalues:
            clearScene (copy, index: 1)
            v232 (copy, index: 2)
            snapshotCharacter (copy, index: 3)
            silhouette (copy, index: 4)
            weapon (copy, index: 5)
            theme (copy, index: 6)
            hold (copy, index: 7)
        ]]
        clearScene(a241)
        local v242 = v232[a241.def.id]
        if not v242 then
            return false
        end

        local worldModel = Instance.new("WorldModel")
        worldModel.Parent = a241.vpf
        local tracks = {}
        local v245 = false

        for _, fighter in v242.fighters do
            if const parent = snapshotCharacter() then
                v245 = true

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
        camera.FieldOfView = v242.fov
        camera.CFrame = CFrame.lookAt(v242.eye, v242.target)
        camera.Parent = a241.vpf
        a241.vpf.CurrentCamera = camera
        a241.scene = {built = true, vpf = a241.vpf, wm = worldModel, cam = camera, target = v242.target, eye = v242.eye, phase = a241.index * 1.7, tracks = tracks}

        return v245
    end

    local function ensureScenes()
        --[[
          name: ensureScenes
          line: 926
          upvalues:
            localPlayer (copy, index: 1)
            character (ref,  index: 2)
            hasAppearanceLoaded (ref,  index: 3)
            v75 (copy, index: 4)
            buildScene (copy, index: 5)
        ]]
        local character2 = localPlayer.Character
        local hasAppearanceLoaded2 = localPlayer:HasAppearanceLoaded()

        if character2 == character and (hasAppearanceLoaded or not hasAppearanceLoaded2) and v75[1] and v75[1].scene then
            for _, v256 in v75 do
                if v256.scene then
                    for _, track in v256.scene.tracks do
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

        for _, v260 in v75 do
            buildScene(v260)
        end
    end

    localPlayer.CharacterAdded:Connect(
        function()
            --[[
              line: 950
              upvalues:
                character (ref, index: 1)
            ]]
            character = nil
        end
    )

    local function paintCta(a262, a263: boolean, visible: boolean)
        --[[
          name: paintCta
          line: 955
          upvalues:
            buttonStyles (copy, index: 1)
            ui (copy, index: 2)
        ]]
        local v265

        if visible then
            v265 = buttonStyles.Disabled
        else
            v265 = if a263 then buttonStyles.Primary else buttonStyles.Dark
        end

        a262.ctaGrad.Color = ColorSequence.new(v265.top, v265.bottom)
        a262.ctaLip.BackgroundColor3 = v265.lip
        a262.ctaStroke.Color = v265.stroke
        a262.ctaLabel.TextColor3 = v265.text
        a262.ctaLabel.Visible = not visible
        a262.ctaKey.Visible = not visible and not ui.Touch and not ui.Gamepad
        a262.ctaPad.Visible = a263 and not visible
        a262.lockRow.Visible = visible
    end

    local function paint()
        --[[
          name: paint
          line: 967
          upvalues:
            ui2 (ref,  index: 1)
            SettingsStore (copy, index: 2)
            v12 (copy, index: 3)
            v75 (copy, index: 4)
            state (copy, index: 5)
            a20 (copy, index: 6)
            focus (ref,  index: 7)
            Config (ref,  index: 8)
            paintCta (copy, index: 9)
            color3FromRGB (copy, index: 10)
            colors (copy, index: 11)
            Skins (copy, index: 12)
            ui6 (ref,  index: 13)
            ui7 (ref,  index: 14)
            v72 (ref,  index: 15)
            v73 (ref,  index: 16)
        ]]
        if not ui2 then
            return
        end

        local flooredValue = math.floor((SettingsStore.Get("modeSel")))
        local v268 = bit32.btest(flooredValue, 8) and "gungame" or bit32.btest(flooredValue, 1) and "1v1" or "3v3"
        local v269 = false

        for _, v271 in v12 do
            if v271.id == v268 then
                v269 = true
                break
            end
        end

        local v272 = not v269 and "3v3" or v268
        local v273 = bit32.btest(math.floor((SettingsStore.Get("modeSel"))), 4)
        local number

        for _, v276 in v75 do
            local v277
            local text
            local id = v276.def.id

            if id ~= "1v1" and id ~= "gungame" then
                v277 = nil
            elseif state.Get("Duel") == true then
                local v280 = if a20.Party and a20.Party.Size then a20.Party.Size() else 1
                v277 = 2 <= v280
                    and (id ~= "gungame" and "LEAVE YOUR PARTY TO PLAY 1V1" or "LEAVE YOUR PARTY TO PLAY GUN GAME")
                    or nil
            else
                v277 = "PLAY 3 MATCHES FIRST"
            end

            local visible = v277 ~= nil
            local v282 = v276.index == focus
            local roundsText = v276.roundsText

            if id == "gungame" then
                text = "FREE FOR ALL  ·  6 PLAYERS"
            else
                local modes
                local mode
                local mode2
                local v287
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
                    v287 = number
                else
                    v287 = state.DEFAULT_ROUNDS_TO_WIN
                end

                text = stringFormat("FIRST TO %d", (math.clamp(math.floor(v287), 1, 9)))
            end

            roundsText.Text = text
            v276.lockText.Text = v277 or ""
            paintCta(v276, v282, visible)
            v276.vpf.ImageColor3 = if visible then color3FromRGB(150, 154, 164) else Color3.new(1, 1, 1)
            v276.veil.Visible = visible

            for _, v290 in v276.deco do
                if v290:IsA("ImageLabel") then
                    local v291

                    if visible then
                        v291 = color3FromRGB(120, 124, 136)
                    else
                        v291 = v290:GetAttribute("Tint") or v290.ImageColor3
                    end

                    v290.ImageColor3 = v291
                end
            end

            v276.name.TextColor3 = if visible then colors.TextDim else colors.Text
            v276.topPill.Visible = id == v272 and not visible
            v276.newPill.Visible = id == "1v1" and not v273 and not visible
            v276.ring.Color = if visible then colors.TextMuted else colors.Accent

            if const rewardText = v276.rewardText then
                local wins = Skins.GUNGAME_REWARD.wins
                local skins = a20.Skins
                local skins2 = skins
                local _

                if skins2 then
                    _ = skins.Owns(Skins.GUNGAME_REWARD.skin)
                end

                local v297 = not skins and 0 or math.min(skins.GunWins(), wins)
                rewardText.Text = id and "CHAMPION SKIN UNLOCKED"
                    or string.format("WIN %d GAMES  ·  LIMITED SKIN  <font color=\"#FFE28C\">%d/%d</font>", wins, v297, wins)
            end
        end

        if ui6 and ui7 and v72 then
            local v298 = 0.5 < SettingsStore.Get("mmRanked")
            ui7.Text = v298 and "RANKED" or "UNRANKED"
            ui7.TextColor3 = if v298 then colors.Text else colors.TextDim
            v72:Set(v298)

            if v73 and v73:IsA("ImageLabel") then
                v73.ImageTransparency = v298 and 0 or 0.6
            end

            if const uiStroke = ui6:FindFirstChildOfClass("UIStroke") then
                uiStroke.Color = if v298 then colors.Accent else colors.Stroke
                uiStroke.Transparency = v298 and 0.55 or 0.86
            end
        end
    end

    local function setFocus(a301, a302: boolean?)
        --[[
          name: setFocus
          line: 1019
          upvalues:
            v75 (copy, index: 1)
            focus (ref,  index: 2)
            ui (copy, index: 3)
            a20 (copy, index: 4)
            paint (copy, index: 5)
            open2 (ref,  index: 6)
            guiService (copy, index: 7)
        ]]
        local clampedValue = math.clamp(a301, 1, #v75)

        if clampedValue ~= focus then
            focus = clampedValue

            if not ui.Touch then
                a20.Sounds.Play("Hover")
            end

            paint()

            if ui.Gamepad
                and not a302
                and open2
                and v75[clampedValue]
                and guiService.SelectedObject ~= v75[clampedValue].btn
            then
                guiService.SelectedObject = v75[clampedValue].btn
            end
        end
    end

    local function layout()
        --[[
          name: layout
          line: 1036
          upvalues:
            ui2 (ref,  index: 1)
            ui4 (ref,  index: 2)
            ui5 (ref,  index: 3)
            scaleObj (ref,  index: 4)
            geo (copy, index: 5)
            v12 (copy, index: 6)
            udim2FromOffset (copy, index: 7)
            ui (copy, index: 8)
            parent (ref,  index: 9)
            v75 (copy, index: 10)
        ]]
        if not ui2 or not ui4 or not ui5 or not scaleObj then
            return
        end

        local v305 = geo()
        local v306 = #v12 * v305.W + (#v12 - 1) * v305.gap
        local v307 = v305.headH + v305.headGap + v305.H
        ui4.Size = udim2FromOffset(v306, v307)
        local v308 = ui.CanvasSize()
        local v309 = ui.TopInset()
        local scale = math.min(1, (v308.X - 32) / v306, ((v308.Y - v309) - 16) / (v307 + 14))
        scaleObj.Scale = scale
        local v311 = math.max(v308.Y / 2, (v309 + 8) + ((v307 * scale) / 2))
        ui4.Position = UDim2.new(0.5, 0, 0, (math.floor(v311)))
        ui5.Size = UDim2.new(1, 0, 0, v305.headH)

        if parent then
            parent.TextSize = v305.titleSize
        end

        for v312, v313 in v75 do
            v313.btn.Size = udim2FromOffset(v305.W, v305.H)
            v313.btn.Position = udim2FromOffset((v312 - 1) * (v305.W + v305.gap), v305.headH + v305.headGap)
        end
    end

    local function close()
        --[[
          name: close
          line: 1061
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("Mode")
    end

    local function pick(a316: number)
        --[[
          name: pick
          line: 1065
          upvalues:
            v75 (copy, index: 1)
            v80 (ref,  index: 2)
            open2 (ref,  index: 3)
            state (copy, index: 4)
            a20 (copy, index: 5)
            ui (copy, index: 6)
            setFocus (copy, index: 7)
            SettingsStore (copy, index: 8)
            udim2FromOffset (copy, index: 9)
            menuManager (copy, index: 10)
        ]]
        local v317 = v75[a316]

        if not v317 or v80 or not open2 then
            return
        end

        local v318
        local id = v317.def.id

        if id ~= "1v1" and id ~= "gungame" then
            v318 = nil
        elseif state.Get("Duel") == true then
            local v320 = if a20.Party and a20.Party.Size then a20.Party.Size() else 1
            v318 = 2 <= v320
                and (id ~= "gungame" and "LEAVE YOUR PARTY TO PLAY 1V1" or "LEAVE YOUR PARTY TO PLAY GUN GAME")
                or nil
        else
            v318 = "PLAY 3 MATCHES FIRST"
        end

        if v318 then
            a20.Sounds.Play("Error")
            ui.Shake(v317.lift, 7)
            ui.Bump(v317.lockRow, 0.08)

            return
        end

        if not a20.LobbyHud or not a20.LobbyHud.Queue then
            return
        end

        v80 = true
        setFocus(a316)
        local v321 = bit32.band(math.floor((SettingsStore.Get("modeSel"))), 4294967286)

        if id == "1v1" then
            v321 = bit32.bor(v321, 1, 4)
        elseif id == "gungame" then
            v321 = bit32.bor(v321, 8)
        end

        if v321 ~= math.floor((SettingsStore.Get("modeSel"))) then
            SettingsStore.Set("modeSel", v321, true)
        end

        local udim2 = UDim2.new()
        ui.Tween(v317.lift, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = udim2 + udim2FromOffset(0, 5)})
        v317.ctaGlow.BackgroundTransparency = 0.55
        local v323 = {BackgroundTransparency = 1}
        ui.Tween(v317.ctaGlow, TweenInfo.new(0.3, Enum.EasingStyle.Quad), v323)

        task.delay(
            0.11,
            function()
                --[[
                  line: 1095
                  upvalues:
                    v80 (ref,  index: 1)
                    open2 (ref,  index: 2)
                    menuManager (copy, index: 3)
                    a20 (copy, index: 4)
                    id (copy, index: 5)
                ]]
                v80 = false

                if open2 then
                    menuManager.Close("Mode")
                end

                if a20.LobbyHud.CanPlay == nil or a20.LobbyHud.CanPlay() then
                    a20.LobbyHud.Queue(id)
                end
            end
        )
    end

    local function build()
        --[[
          name: build
          line: 1107
          upvalues:
            geo (copy, index: 1)
            ui2 (ref,  index: 2)
            ui (copy, index: 3)
            a20 (copy, index: 4)
            ui3 (ref,  index: 5)
            colors (copy, index: 6)
            selectionImageObject (ref,  index: 7)
            ui4 (ref,  index: 8)
            udim2FromOffset (copy, index: 9)
            v12 (copy, index: 10)
            scaleObj (ref,  index: 11)
            ui5 (ref,  index: 12)
            parent (ref,  index: 13)
            fonts (copy, index: 14)
            close (copy, index: 15)
            close2 (ref,  index: 16)
            ui6 (ref,  index: 17)
            theme (copy, index: 18)
            v73 (ref,  index: 19)
            RankArt (copy, index: 20)
            ui7 (ref,  index: 21)
            v72 (ref,  index: 22)
            SettingsStore (copy, index: 23)
            paint (copy, index: 24)
            makeCard (copy, index: 25)
            v75 (copy, index: 26)
            setFocus (copy, index: 27)
            v80 (ref,  index: 28)
            state (copy, index: 29)
            pick (copy, index: 30)
            timestamp (ref,  index: 31)
            menuManager (copy, index: 32)
            guiService (copy, index: 33)
            v77 (ref,  index: 34)
            layout (copy, index: 35)
        ]]
        local v325 = geo()
        ui2 = ui.new("Frame", {Name = "ModeSelect", Visible = false, Size = UDim2.fromScale(1, 1), Parent = a20.Canvas.Menus})
        local parent2 = ui2
        ui3 = ui.new("TextButton", {Name = "ModeSelectBackdrop", BackgroundTransparency = 1, Modal = true, Selectable = false, Visible = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = ui.BackdropCanvas
            or parent2})
        selectionImageObject = ui.new("Frame", {Name = "NoRing", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)})
        ui4 = ui.new("Frame", {Name = "Holder", Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset((#v12 * v325.W) + ((#v12 - 1) * v325.gap), v325.headH + v325.headGap + v325.H), Parent = parent2})
        local parent3 = ui4
        scaleObj = ui.GetScaleObj(parent3, "FitScale")

        pcall(
            function()
                --[[
                  line: 1132
                  upvalues:
                    parent3 (copy, index: 1)
                ]]
                parent3.SelectionGroup = true
                parent3.SelectionBehaviorUp, parent3.SelectionBehaviorDown = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
                parent3.SelectionBehaviorLeft, parent3.SelectionBehaviorRight = Enum.SelectionBehavior.Stop, Enum.SelectionBehavior.Stop
            end
        )

        ui5 = ui.new("Frame", {Name = "Header", Size = UDim2.new(1, 0, 0, v325.headH), Parent = parent3})
        local parent4 = ui5
        parent = ui.new("TextLabel", {Name = "Title", Text = "SELECT MODE", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.new(0.5, 0, 1, 0), FontFace = fonts.Display, TextSize = v325.titleSize, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent4})
        ui.TextStroke(colors.Void, 1.5, 0.5).Parent = parent
        local v329 = ui.WindowCloseSize()

        local function makeClose()
            --[[
              name: makeClose
              line: 1155
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                v329 (ref,  index: 3)
                colors (copy, index: 4)
                parent4 (copy, index: 5)
                close (copy, index: 6)
            ]]
            return ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = udim2FromOffset(v329, v329), Color = colors.Raised, HoverColor = colors.Danger, Parent = parent4, OnClick = close})
        end

        close2 = makeClose()

        ui.TouchChanged:Connect(
            function()
                --[[
                  line: 1170
                  upvalues:
                    close2 (ref,  index: 1)
                    v329 (ref,  index: 2)
                    ui (copy, index: 3)
                    makeClose (copy, index: 4)
                ]]
                if close2 then
                    close2:Destroy()
                end

                v329 = ui.WindowCloseSize()
                close2 = makeClose()
            end
        )

        ui6 = ui.new(
            "TextButton",
            {
                Name = "Ranked",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -(v329 + 14), 0.5, 0),
                Size = udim2FromOffset(0, (math.min(v329, 52))),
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
        v73 = RankArt.Trophy(24, {LayoutOrder = 1, Parent = parent5})
        ui7 = ui.new("TextLabel", {Name = "Title", Text = "RANKED", TextSize = 18, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent5})
        v72 = ui.Switch({Width = 50, LayoutOrder = 3, Parent = parent5})

        parent5.Activated:Connect(
            function()
                --[[
                  line: 1207
                  upvalues:
                    a20 (copy, index: 1)
                    SettingsStore (copy, index: 2)
                    paint (copy, index: 3)
                ]]
                a20.Sounds.Play("Click")
                local set = SettingsStore.Set
                local v333 = 0.5 < SettingsStore.Get("mmRanked") and 0 or 1
                set("mmRanked", v333, "now")
                paint()
            end
        )

        for index, def in v12 do
            local card = makeCard(def, index, parent3)
            v75[index] = card

            card.btn.MouseEnter:Connect(
                function()
                    --[[
                      line: 1216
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
                      line: 1222
                      upvalues:
                        card (copy, index: 1)
                    ]]
                    card.hover = false
                end
            )

            card.btn.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 1225
                      upvalues:
                        v80 (ref,  index: 1)
                        def (copy, index: 2)
                        state (copy, index: 3)
                        a20 (copy, index: 4)
                        ui (copy, index: 5)
                        card (copy, index: 6)
                        udim2FromOffset (copy, index: 7)
                    ]]
                    if not v80 then
                        local v337
                        local id = def.id

                        if id ~= "1v1" and id ~= "gungame" then
                            v337 = nil
                        elseif state.Get("Duel") == true then
                            local v339 = if a20.Party and a20.Party.Size then a20.Party.Size() else 1
                            v337 = 2 <= v339
                                and (id ~= "gungame" and "LEAVE YOUR PARTY TO PLAY 1V1"
                                    or "LEAVE YOUR PARTY TO PLAY GUN GAME")
                                or nil
                        else
                            v337 = "PLAY 3 MATCHES FIRST"
                        end

                        if not v337 then
                            ui.Tween(card.lift, TweenInfo.new(0.06, Enum.EasingStyle.Quad), {Position = udim2FromOffset(0, 3)})
                        end
                    end
                end
            )

            card.btn.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 1230
                      upvalues:
                        v80 (ref,  index: 1)
                        ui (copy, index: 2)
                        card (copy, index: 3)
                        theme (copy, index: 4)
                    ]]
                    if not v80 then
                        ui.Tween(card.lift, theme.Tween.PopSmall, {Position = UDim2.new()})
                    end
                end
            )

            card.btn.Activated:Connect(
                function()
                    --[[
                      line: 1235
                      upvalues:
                        pick (copy, index: 1)
                        index (copy, index: 2)
                    ]]
                    pick(index)
                end
            )
        end

        local v340 = false
        local ui8 = ui3

        ui8.InputBegan:Connect(
            function(a342)
                --[[
                  line: 1242
                  upvalues:
                    v340 (ref, index: 1)
                ]]
                local userInputType = a342.UserInputType

                if userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch then
                    v340 = true
                end
            end
        )

        ui8.Activated:Connect(
            function()
                --[[
                  line: 1248
                  upvalues:
                    timestamp (ref,  index: 1)
                    v340 (ref,  index: 2)
                    a20 (copy, index: 3)
                    menuManager (copy, index: 4)
                ]]
                if os.clock() - timestamp < 0.4 or not v340 then
                    return
                end

                a20.Sounds.Play("Close")
                menuManager.Close("Mode")
            end
        )

        guiService:GetPropertyChangedSignal("SelectedObject"):Connect(
            function()
                --[[
                  line: 1256
                  upvalues:
                    guiService (copy, index: 1)
                    v75 (copy, index: 2)
                    v77 (ref,  index: 3)
                    setFocus (copy, index: 4)
                ]]
                local selectedObject = guiService.SelectedObject

                for v345, v346 in v75 do
                    if selectedObject == v346.btn then
                        v77 = true
                        setFocus(v345, true)
                    end
                end
            end
        )

        layout()
    end

    local v347 = {TR_Menus = true, TR_Backdrop = true, TR_TopbarSettings = true, TR_Loading = true, TR_Teleport = true, TR_Reveal = true, TR_RevealSafe = true, TR_RankUp = true, TR_Replay = true, TR_ReplayFrame = true, TR_ReplayHud = true, CombatHUD = true, CombatTouch = true, CharacterTouch = true, TouchGui = true, Chat = true, BubbleChat = true}
    local v348 = {}
    local v349 = {}
    local v350 = false

    local function hideOne(descendant)
        --[[
          name: hideOne
          line: 1285
          upvalues:
            v347 (copy, index: 1)
            a20 (copy, index: 2)
            v348 (copy, index: 3)
            v349 (copy, index: 4)
        ]]
        if v347[descendant.Name] then
            return
        end

        local firstAncestorWhichIsA = descendant:FindFirstAncestorWhichIsA("ScreenGui")

        if firstAncestorWhichIsA and v347[firstAncestorWhichIsA.Name] then
            return
        end

        if descendant:IsA("ScreenGui") then
            if descendant.Parent == a20.PlayerGui and descendant.Enabled then
                descendant.Enabled = false
                v348[descendant] = true
            end
        elseif (descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui")) and v349[descendant] == nil then
            pcall(
                function()
                    --[[
                      line: 1299
                      upvalues:
                        descendant (copy, index: 1)
                        v349 (copy, index: 2)
                    ]]
                    descendant.MaxDistance, v349[descendant] = 0.001, descendant.MaxDistance
                end
            )
        end
    end

    local function sweepOthers()
        --[[
          name: sweepOthers
          line: 1306
          upvalues:
            a20 (copy, index: 1)
            hideOne (copy, index: 2)
        ]]
        for _, descendant in a20.PlayerGui:GetDescendants() do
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

    local function hideOthers(a361: boolean)
        --[[
          name: hideOthers
          line: 1321
          upvalues:
            v350 (ref,  index: 1)
            a20 (copy, index: 2)
            sweepOthers (copy, index: 3)
            v348 (copy, index: 4)
            v349 (copy, index: 5)
        ]]
        if v350 == a361 then
            return
        end

        v350 = a361
        a20.SetHudHidden("ModeSelect", a361)

        if a20.TopbarSettings and type(a20.TopbarSettings.SetHidden) == "function" then
            pcall(a20.TopbarSettings.SetHidden, "ModeSelect", a361)
        end

        if a361 then
            sweepOthers()
            return
        end

        for v362 in v348 do
            if v362.Parent then
                v362.Enabled = true
            end
        end

        table.clear(v348)

        for v363, maxDistance in v349 do
            if v363.Parent then
                pcall(
                    function()
                        --[[
                          line: 1342
                          upvalues:
                            v363 (copy, index: 1)
                            maxDistance (copy, index: 2)
                        ]]
                        v363.MaxDistance = maxDistance
                    end
                )
            end
        end

        table.clear(v349)
    end

    local timestamp2 = 0
    local renderSteppedConnection = nil
    local v367 = false
    local timestamp3 = 0

    local function quintOut(a370)
        --[[
          name: quintOut
          line: 1358
        ]]
        return 1 - ((1 - a370) ^ 5)
    end

    local function cardDelay(a372)
        --[[
          name: cardDelay
          line: 1361
        ]]
        return ((a372 - 1) * 0.07) + 0.05
    end

    local function step(deltaTime: number)
        --[[
          name: step
          line: 1364
          upvalues:
            v350 (ref,  index: 1)
            timestamp2 (ref,  index: 2)
            sweepOthers (copy, index: 3)
            timestamp (ref,  index: 4)
            v367 (ref,  index: 5)
            timestamp3 (ref,  index: 6)
            v75 (copy, index: 7)
            focus (ref,  index: 8)
            v77 (ref,  index: 9)
            ui (copy, index: 10)
            v80 (ref,  index: 11)
        ]]
        local clampedValue
        local timestamp4 = os.clock()

        if v350 and 0.5 < timestamp4 - timestamp2 then
            timestamp2 = timestamp4
            sweepOthers()
        end

        local v377 = timestamp4 - timestamp
        local v378 = 1 - (1 - ((1 - math.clamp(v377 / 0.9, 0, 1)) ^ 5))

        if v367 then
            clampedValue = math.clamp((timestamp4 - timestamp3) / 0.12, 0, 1)
        else
            clampedValue = 0
        end

        for _, v380 in v75 do
            local v381
            local v382 = math.clamp((v377 - (((v380.index - 1) * 0.07) + 0.05)) / 0.24, 0, 1) * (1 - clampedValue)
            local v383 = v380.index == focus and not v367 and 1 or 0
            v380.foc += ((v383 - v380.foc) * math.min(1, deltaTime * 14))
            local foc = v380.foc

            if v380.index ~= focus or v367 then
                v381 = 0
            elseif v380.hover or v77 or ui.Gamepad then
                v381 = 1
            else
                v381 = 0
            end

            v380.up += ((v381 - v380.up) * math.min(1, deltaTime * 16))

            if not v80 and not v367 then
                v380.lift.Position = UDim2.fromOffset(0, v380.up * -7)
            end

            v380.glow.ImageTransparency = 1 - ((foc * 0.42) * v382)
            v380.ring.Transparency = 1 - (foc * v382)

            if const scene = v380.scene then
                local rotationY = math.sin((timestamp4 * 0.45) + scene.phase) * 0.045
                local y = math.sin((timestamp4 * 0.7) + scene.phase) * 0.06
                local v388 = (v378 * 0.16) + 1 - foc * 0.045
                local v389 = (scene.eye - scene.target) * v388
                local v390 = scene.target + CFrame.Angles(0, rotationY, 0):VectorToWorldSpace(v389) + Vector3.new(0, y, 0)
                scene.cam.CFrame = CFrame.lookAt(v390, scene.target)
            end

            for v391, v392 in v380.deco do
                if v392:IsA("ImageLabel") then
                    local v393
                    local baseT = v392:GetAttribute("BaseT")

                    if type(baseT) ~= "number" then
                        baseT = 0.5
                    end

                    if string.sub(v392.Name, 1, 4) == "Beam" then
                        v392.Rotation = (math.sin((timestamp4 * 0.55) + (v391 * 1.9)) * 5) + 180
                        v393 = baseT + math.sin((timestamp4 * 0.9) + v391) * 0.05
                    elseif v392.Name == "Streak" then
                        v393 = baseT + math.sin(timestamp4 * 1.6) * 0.08
                    elseif v392.Name ~= "Rays" then
                        v393 = baseT
                    else
                        v392.Rotation = (timestamp4 * 5) % 360
                        v393 = baseT + math.sin(timestamp4 * 1.1) * 0.04
                    end

                    v392.ImageTransparency = 1 - ((1 - v393) * v382)
                end
            end
        end
    end

    Keybinds.OnInput(
        "Began",
        function(a395, a396)
            --[[
              line: 1417
              upvalues:
                open2 (ref,  index: 1)
                userInputService (copy, index: 2)
                v12 (copy, index: 3)
                v11 (copy, index: 4)
                pick (copy, index: 5)
                v77 (ref,  index: 6)
                setFocus (copy, index: 7)
                focus (ref,  index: 8)
            ]]
            if not open2 or a396 or userInputService:GetFocusedTextBox() then
                return
            end

            local keyCode = a395.KeyCode

            for v398, v399 in v12 do
                if keyCode ~= v399.keyCode and (not v11[v398] or keyCode ~= v11[v398][3]) then
                    continue
                end

                pick(v398)

                return
            end

            if keyCode == Enum.KeyCode.Left then
                v77 = true
                setFocus(focus - 1)

                return
            end

            if keyCode == Enum.KeyCode.Right then
                v77 = true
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
          line: 1441
          upvalues:
            ui2 (ref,  index: 1)
            build (copy, index: 2)
            count (ref,  index: 3)
            open2 (ref,  index: 4)
            v367 (ref,  index: 5)
            v80 (ref,  index: 6)
            timestamp (ref,  index: 7)
            SettingsStore (copy, index: 8)
            v12 (copy, index: 9)
            focus (ref,  index: 10)
            state (copy, index: 11)
            a20 (copy, index: 12)
            v77 (ref,  index: 13)
            v75 (copy, index: 14)
            ui (copy, index: 15)
            ui5 (ref,  index: 16)
            v350 (ref,  index: 17)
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
        v367 = false
        v80 = false
        timestamp = os.clock()
        local flooredValue = math.floor((SettingsStore.Get("modeSel")))
        local v404 = bit32.btest(flooredValue, 8) and "gungame" or bit32.btest(flooredValue, 1) and "1v1" or "3v3"
        local v405 = false

        for _, v407 in v12 do
            if v407.id == v404 then
                v405 = true
                break
            end
        end

        local v408 = not v405 and "3v3" or v404
        focus = 1

        for v409, v410 in v12 do
            if v410.id == v408 then
                local v411

                if v408 ~= "1v1" and v408 ~= "gungame" then
                    v411 = nil
                elseif state.Get("Duel") == true then
                    local v412 = if a20.Party and a20.Party.Size then a20.Party.Size() else 1
                    v411 = 2 <= v412
                        and (v408 ~= "gungame" and "LEAVE YOUR PARTY TO PLAY 1V1" or "LEAVE YOUR PARTY TO PLAY GUN GAME")
                        or nil
                else
                    v411 = "PLAY 3 MATCHES FIRST"
                end

                if v411 then
                    continue
                end

                focus = v409
            end
        end

        v77 = false

        for _, v414 in v75 do
            ui.Unfade(v414.body)
            v414.foc = v414.index ~= focus and 0 or 1
            v414.up = 0
            v414.hover = false
        end

        ui.Unfade(ui5)

        if v350 ~= true then
            v350 = true
            a20.SetHudHidden("ModeSelect", true)

            if a20.TopbarSettings and type(a20.TopbarSettings.SetHidden) == "function" then
                pcall(a20.TopbarSettings.SetHidden, "ModeSelect", true)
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

        for v416, v417 in v75 do
            local v418
            local v419 = (v416 - 1) * 0.07 + 0.05
            v417.glow.ImageTransparency = 1
            v417.ring.Transparency = 1

            for _, v421 in v417.deco do
                if v421:IsA("ImageLabel") then
                    v421.ImageTransparency = 1
                end
            end

            v417.lift.Position = UDim2.new()
            ui.ResetFade(v417.body)
            ui.FadeIn(v417.body, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v419))
            local position = v417.btn.Position
            v417.btn.Position = position + udim2FromOffset(0, 56)
            ui.Tween(v417.btn, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v419), {Position = position})

            for _, child in v417.lift:GetChildren() do
                if child:IsA("Frame") then
                    if string.sub(child.Name, 1, 6) ~= "Shadow" then
                        continue
                    end

                    local v425 = child:GetAttribute("BaseT")
                    if v425 == nil then
                        child:SetAttribute("BaseT", child.BackgroundTransparency)
                        v425 = child.BackgroundTransparency
                    end

                    child.BackgroundTransparency = 1
                    ui.Tween(child, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v419), {BackgroundTransparency = v425})
                end
            end

            v417.topPill.Visible = false
            local id = v417.def.id
            local flooredValue2 = math.floor((SettingsStore.Get("modeSel")))
            local v428 = bit32.btest(flooredValue2, 8) and "gungame" or bit32.btest(flooredValue2, 1) and "1v1" or "3v3"
            v418 = false

            for _, v430 in v12 do
                if v430.id == v428 then
                    v418 = true
                    break
                end
            end

            if not v418 then
                v428 = "3v3"
            end

            if id == v428 then
                local v431
                local id2 = v417.def.id

                if id2 ~= "1v1" and id2 ~= "gungame" then
                    v431 = nil
                elseif state.Get("Duel") == true then
                    local v433 = if a20.Party and a20.Party.Size then a20.Party.Size() else 1
                    v431 = 2 <= v433
                        and (id2 ~= "gungame" and "LEAVE YOUR PARTY TO PLAY 1V1" or "LEAVE YOUR PARTY TO PLAY GUN GAME")
                        or nil
                else
                    v431 = "PLAY 3 MATCHES FIRST"
                end

                if v431 then
                    continue
                end

                local v434 = count

                task.delay(
                    v419 + 0.32,
                    function()
                        --[[
                          line: 1509
                          upvalues:
                            open2 (ref,  index: 1)
                            v434 (copy, index: 2)
                            count (ref,  index: 3)
                            SettingsStore (copy, index: 4)
                            v12 (copy, index: 5)
                            v417 (copy, index: 6)
                            state (copy, index: 7)
                            a20 (copy, index: 8)
                            ui (copy, index: 9)
                        ]]
                        if open2 and v434 == count then
                            local flooredValue = math.floor((SettingsStore.Get("modeSel")))
                            local v436 = bit32.btest(flooredValue, 8) and "gungame"
                                or bit32.btest(flooredValue, 1) and "1v1"
                                or "3v3"
                            local v437 = false

                            for _, v439 in v12 do
                                if v439.id == v436 then
                                    v437 = true
                                    break
                                end
                            end

                            local v440 = not v437 and "3v3" or v436

                            if v440 == v417.def.id then
                                local v441
                                local id = v417.def.id

                                if id ~= "1v1" and id ~= "gungame" then
                                    v441 = nil
                                elseif state.Get("Duel") == true then
                                    local v443 = if a20.Party and a20.Party.Size then a20.Party.Size() else 1
                                    v441 = 2 <= v443
                                        and (id ~= "gungame" and "LEAVE YOUR PARTY TO PLAY 1V1"
                                            or "LEAVE YOUR PARTY TO PLAY GUN GAME")
                                        or nil
                                else
                                    v441 = "PLAY 3 MATCHES FIRST"
                                end

                                if not v441 then
                                    v417.topPill.Visible = true
                                    ui.Pop(v417.topPill, 0.6)
                                end
                            end
                        end
                    end
                )
            end
        end

        renderSteppedConnection = renderSteppedConnection or runService.RenderStepped:Connect(step)
        a20.Sounds.Play("Open")
    end

    local function closeMenu(a445)
        --[[
          name: closeMenu
          line: 1523
          upvalues:
            open2 (ref,  index: 1)
            v367 (ref,  index: 2)
            timestamp3 (ref,  index: 3)
            hideOthers (copy, index: 4)
            count (ref,  index: 5)
            ui2 (ref,  index: 6)
            ui3 (ref,  index: 7)
            renderSteppedConnection (ref,  index: 8)
            v75 (copy, index: 9)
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
        v367 = true
        timestamp3 = timestamp
        hideOthers(false)
        count += 1
        local v447 = count
        local ui4 = ui2
        local ui6 = ui3

        local function done()
            --[[
              name: done
              line: 1534
              upvalues:
                v447 (copy, index: 1)
                count (ref,  index: 2)
                v367 (ref,  index: 3)
                ui4 (copy, index: 4)
                ui6 (copy, index: 5)
                renderSteppedConnection (ref,  index: 6)
                v75 (copy, index: 7)
                ui (copy, index: 8)
                ui5 (ref,  index: 9)
                layout (copy, index: 10)
            ]]
            if v447 ~= count then
                return
            end

            v367 = false
            ui4.Visible = false
            ui6.Visible = false

            if renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil
            end

            for _, v452 in v75 do
                ui.Unfade(v452.body)

                if v452.scene then
                    for _, track in v452.scene.tracks do
                        pcall(
                            function()
                                --[[
                                  line: 1549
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

        if a445 then
            done()
            return
        end

        ui.Tween(ui6, theme.Tween.Close, {BackgroundTransparency = 1})
        ui.FadeOut(ui5, theme.Tween.Close)

        for _, v456 in v75 do
            ui.FadeOut(v456.body, theme.Tween.Close)
            ui.Tween(v456.btn, theme.Tween.Close, {Position = v456.btn.Position + udim2FromOffset(0, 26)})

            for _, child in v456.lift:GetChildren() do
                if child:IsA("Frame") and string.sub(child.Name, 1, 6) == "Shadow" then
                    ui.Tween(child, theme.Tween.Close, {BackgroundTransparency = 1})
                end
            end

            v456.topPill.Visible = false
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
                  line: 1580
                  upvalues:
                    v75 (copy, index: 1)
                    focus (ref,  index: 2)
                ]]
                return if const v459 = v75[focus] then v459.btn else nil
            end)
        }
    )

    local function repaint()
        --[[
          name: repaint
          line: 1587
          upvalues:
            open2 (ref,  index: 1)
            paint (copy, index: 2)
        ]]
        if open2 then
            paint()
        end
    end

    state.AttrChanged:Connect(
        function(a461)
            --[[
              line: 1592
              upvalues:
                open2 (ref,  index: 1)
                paint (copy, index: 2)
            ]]
            if a461 == "Duel" and open2 then
                paint()
            end
        end
    )

    SettingsStore.Changed:Connect(
        function(a462)
            --[[
              line: 1597
              upvalues:
                open2 (ref,  index: 1)
                paint (copy, index: 2)
            ]]
            if (a462 == "mmRanked" or a462 == "modeSel") and open2 then
                paint()
            end
        end
    )

    if a20.Party and a20.Party.Changed then
        a20.Party.Changed:Connect(repaint)
    end

    ui.GamepadChanged:Connect(repaint)

    local function relayout()
        --[[
          name: relayout
          line: 1606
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
              line: 1611
              upvalues:
                ui2 (ref,  index: 1)
                open2 (ref,  index: 2)
                menuManager (copy, index: 3)
                v75 (copy, index: 4)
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

                for _, v465 in v75 do
                    clearScene(v465)
                    v465.btn:Destroy()
                end

                table.clear(v75)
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

    a20.Debug.modeSelect = function(a466, key: number, a468)
        --[[
          line: 1634
          upvalues:
            menuManager (copy, index: 1)
            setFocus (copy, index: 2)
            v12 (copy, index: 3)
            pick (copy, index: 4)
            v232 (copy, index: 5)
            character (ref,  index: 6)
            open2 (ref,  index: 7)
            ensureScenes (copy, index: 8)
            v75 (copy, index: 9)
            focus (ref,  index: 10)
            SettingsStore (copy, index: 11)
            state (copy, index: 12)
            a20 (copy, index: 13)
        ]]
        local v469
        local v470

        if a466 == "open" then
            menuManager.Open("Mode")
        elseif a466 == "focus" and type(key) == "number" then
            setFocus(key)
        elseif a466 == "pick" then
            for v471, v472 in v12 do
                if v472.id == key then
                    pick(v471)
                end
            end
        elseif a466 == "hover" and type(key) == "number" then
            setFocus(key)
        elseif a466 == "scene" and type(key) == "string" and v232[key] and type(a468) == "table" then
            for v473, v474 in a468 do
                v232[key][v473] = v474
            end

            character = nil

            if open2 then
                ensureScenes()
            end
        elseif a466 == "light" and type(key) == "table" then
            for _, v476 in v75 do
                v476.vpf.Ambient = key.ambient or v476.vpf.Ambient
                v476.vpf.LightColor = key.color or v476.vpf.LightColor
                v476.vpf.LightDirection = key.dir or v476.vpf.LightDirection
            end
        end

        local v477 = {last = nil, bits = nil, ranked = nil, open = open2, focus = focus}
        local flooredValue = math.floor((SettingsStore.Get("modeSel")))

        if bit32.btest(flooredValue, 8) then
            v469 = "gungame"
        elseif bit32.btest(flooredValue, 1) then
            v469 = "1v1"
        else
            v469 = "3v3"
        end

        local v479 = false

        for _, v481 in v12 do
            if v481.id == v469 then
                v479 = true
                break
            end
        end

        if v479 then
            v470, v470 = v469, SettingsStore
        else
            v470 = "3v3"
            v470 = SettingsStore
        end

        v477.last = v470
        v477.bits = math.floor((v470.Get("modeSel")))
        local ranked = 0.5 < v470.Get("mmRanked")
        v477.ranked = ranked

        for _, v484 in v75 do
            local v485
            local id = v484.def.id
            local v487 = {}
            local id2 = v484.def.id

            if id2 ~= "1v1" and id2 ~= "gungame" then
                v485 = nil
            elseif state.Get("Duel") == true then
                local v489 = if a20.Party and a20.Party.Size then a20.Party.Size() else 1
                v485 = 2 <= v489
                    and (id2 ~= "gungame" and "LEAVE YOUR PARTY TO PLAY 1V1" or "LEAVE YOUR PARTY TO PLAY GUN GAME")
                    or nil
            else
                v485 = "PLAY 3 MATCHES FIRST"
            end

            v487.locked = v485 or false
            v487.scene = v484.scene ~= nil
            v487.fighters = not v484.scene and 0 or #v484.scene.wm:GetChildren()
            v487.tracks = not v484.scene and 0 or #v484.scene.tracks
            v477[id] = v487
        end

        return v477
    end
end

return v8