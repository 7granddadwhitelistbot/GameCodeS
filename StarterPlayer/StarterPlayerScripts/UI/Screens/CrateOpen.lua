local contextActionService = game:GetService("ContextActionService")
local guiService = game:GetService("GuiService")
local runService = game:GetService("RunService")
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))

return {
    Init = (function(a6)
        --[[
          name: Init
          line: 40
          upvalues:
            SkinArt (copy, index: 1)
            Fx (copy, index: 2)
            contextActionService (copy, index: 3)
            guiService (copy, index: 4)
            runService (copy, index: 5)
        ]]
        local ui = a6.UI
        local theme = a6.Theme
        local weaponInfo = a6.WeaponInfo
        local weaponIcon = a6.WeaponIcon
        local skins = a6.Skins
        local data = skins.Data
        local colors = theme.Colors
        local fonts = theme.Fonts
        local udim2FromOffset = UDim2.fromOffset
        local v16 = false
        local v17 = {}
        local v18 = nil
        local count = 0
        local renderSteppedConnection = nil
        local crateOpen = {Changed = a6.Skins.Changed}
        a6.CrateOpen = crateOpen

        local function M()
            --[[
              name: M
              line: 56
              upvalues:
                ui (copy, index: 1)
            ]]
            local cardW
            local compact = ui.Compact
            local v25 = {}

            if compact then
                cardW = 148
            else
                cardW = 176
            end

            v25.cardW = cardW
            v25.cardH = compact and 170 or 200
            v25.gap = compact and 10 or 12
            v25.reelH = compact and 210 or 248
            v25.iconW = compact and 400 or 600
            v25.iconH = compact and 210 or 330
            v25.name = compact and 46 or 66
            v25.sub = compact and 15 or 18
            v25.btnH = compact and 56 or 62
            v25.btnGap = compact and 12 or 14
            v25.crate = compact and 190 or 250
            v25.title = compact and 26 or 34

            return v25
        end

        local function build()
            --[[
              name: build
              line: 74
              upvalues:
                v16 (ref,  index: 1)
                ui (copy, index: 2)
                a6 (copy, index: 3)
                v17 (copy, index: 4)
                colors (copy, index: 5)
                udim2FromOffset (copy, index: 6)
                fonts (copy, index: 7)
                theme (copy, index: 8)
                SkinArt (copy, index: 9)
                Fx (copy, index: 10)
            ]]
            v16 = true
            local sg, v28 = ui.Screen("TR_CrateOpen", 30, a6.PlayerGui, {fullBleed = true})
            sg.Enabled = false
            v17.sg = sg
            v17.canvas = v28
            v17.dim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = v28})
            v17.vignette = ui.Image(ui.Assets.Fx.Vignette, {Name = "Vignette", ImageTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = colors.Void, Parent = v28})
            v17.tint = ui.Image(ui.Assets.Icons.Glow, {Name = "Tint", ImageTransparency = 1, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.3, 1.5), Parent = v28})
            v17.catcher = ui.new("TextButton", {Name = "Catcher", Text = "", Selectable = false, ZIndex = 3, Size = UDim2.fromScale(1, 1), Parent = v28})
            v17.rays = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 900), Parent = v28})
            v17.rays2 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(760, 760), Parent = v28})
            v17.kicker = ui.new("TextLabel", {Name = "Kicker", Text = "OPENING", TextSize = 15, ZIndex = 20, AnchorPoint = Vector2.new(0.5, 0), Size = udim2FromOffset(600, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v28})
            v17.title = ui.new("TextLabel", {Name = "Title", Text = "", TextSize = 34, ZIndex = 20, AnchorPoint = Vector2.new(0.5, 0), Size = udim2FromOffset(900, 40), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v28})
            ui.TextStroke(colors.Void, 1.5, 0.5).Parent = v17.title
            v17.keysPill = ui.new("Frame", {Name = "KeysPill", AnchorPoint = Vector2.new(1, 0), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 42), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.15, ZIndex = 20, ui.Corner(theme.Radius.Pill), ui.Stroke(SkinArt.KEY_GOLD, 1, 0.6), (ui.Padding(0, 16, 0, 12)), Parent = v28})
            v17.keys = SkinArt.KeyAmount({Size = 22, ZIndex = 21, Parent = v17.keysPill})
            v17.keys.Frame.Size = UDim2.new(0, 0, 1, 0)
            v17.setKeys = ui.CountUp(v17.keys.Label, ui.FormatNumber, 0.8)
            v17.crateHolder = ui.new("Frame", {Name = "CrateStage", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(250, 250), Parent = v28})
            v17.crateScale = ui.GetScaleObj(v17.crateHolder, "Pop")
            v17.reel = ui.new("Frame", {Name = "Reel", ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 0, 0, 248), Parent = v28})
            v17.band = ui.new("Frame", {Name = "Band", BackgroundTransparency = 0.18, ZIndex = 5, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Bg, Parent = v17.reel})

            for v29, y in {0, 1} do
                ui.new("Frame", {BackgroundTransparency = 0.88, ZIndex = 5, Name = "Line" .. v29, AnchorPoint = Vector2.new(0, y), Position = UDim2.fromScale(0, y), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = colors.Stroke, Parent = v17.band})
            end

            v17.strip = ui.new("Frame", {Name = "Strip", ZIndex = 6, Size = UDim2.fromScale(1, 1), Parent = v17.reel})

            for v31, x in {0, 1} do
                local newUi = ui.new
                local v34 = {Name = "Fade" .. v31, AnchorPoint = Vector2.new(x, 0), Position = UDim2.fromScale(x, 0), Size = UDim2.new(0.22, 0, 1, 0), BackgroundColor3 = colors.Void, ZIndex = 9}
                local gradient = ui.Gradient
                local void = colors.Void
                local void2 = colors.Void
                local v38 = x ~= 0 and 180 or 0
                v34[1] = (gradient(void, void2, v38, NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(1, 1)})))
                v34.Parent = v17.reel
                newUi("Frame", v34)
            end

            v17.marker = ui.new("Frame", {Name = "Marker", ZIndex = 11, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, 4, 1, 26), Parent = v17.reel})
            v17.markerScale = ui.GetScaleObj(v17.marker, "Bump")
            ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.7, ZIndex = 10, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, 60, 1, 40), ImageColor3 = SkinArt.KEY_GOLD, Parent = v17.marker})
            ui.new("Frame", {Name = "Line", Size = UDim2.fromScale(1, 1), BackgroundColor3 = SkinArt.KEY_GOLD, ZIndex = 11, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 1, 0.5)), Parent = v17.marker})

            for v39, v40 in {0, 1} do
                ui.new("Frame", {Name = "Pointer" .. v39, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, v40), Size = udim2FromOffset(20, 20), Rotation = 45, BackgroundColor3 = SkinArt.KEY_GOLD, ZIndex = 11, ui.Corner(4), (ui.Stroke(colors.Void, 1.5, 0.4)), Parent = v17.marker})
            end

            v17.flash = ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, ZIndex = 12, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Text, Parent = v28})
            v17.ring = ui.Image(ui.Assets.Fx.Ring, {Name = "Ring", ImageTransparency = 1, ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(80, 80), Parent = v28})
            v17.fxLayer = ui.new("Frame", {Name = "Fx", ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(0, 0), Parent = v28})
            local pool = Fx.Pool
            local fxLayer = v17.fxLayer
            local v43 = ui.Touch and 60 or 90
            v17.fx = pool(fxLayer, v43, 13)
            v17.reveal = ui.new("Frame", {Name = "Reveal", Visible = false, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 640), Parent = v28})
            v17.revGlow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(620, 460), Parent = v17.reveal})
            v17.revIcon = ui.new("Frame", {Name = "Icon", ZIndex = 15, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(460, 290), Parent = v17.reveal})
            v17.revIconScale = ui.GetScaleObj(v17.revIcon, "Pop")
            v17.banner = ui.new("Frame", {Name = "Banner", AnchorPoint = Vector2.new(0.5, 0.5), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 34), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 16, ui.Corner(8), (ui.Padding(0, 20, 0, 20)), Parent = v17.reveal})
            v17.bannerGrad = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0)
            v17.bannerGrad.Parent = v17.banner
            v17.bannerText = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 20, ZIndex = 16, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = v17.banner})
            v17.name = ui.new("TextLabel", {Name = "SkinName", AutoLocalize = false, Text = "", TextSize = 66, ZIndex = 16, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 70), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v17.reveal})
            ui.TextStroke(colors.Void, 2, 0.45).Parent = v17.name
            v17.sub = ui.new("TextLabel", {Name = "Sub", AutoLocalize = false, Text = "", TextSize = 18, ZIndex = 16, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v17.reveal})
            v17.status = ui.new("Frame", {Name = "Status", AnchorPoint = Vector2.new(0.5, 0.5), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 32), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.1, ZIndex = 16, ui.Corner(theme.Radius.Pill), ui.Padding(0, 14, 0, 14), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v17.reveal})
            v17.statusStroke = ui.Stroke(colors.Success, 1.5, 0.3)
            v17.statusStroke.Parent = v17.status
            v17.statusText = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 16, LayoutOrder = 1, ZIndex = 16, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = v17.status})
            v17.statusKeys = SkinArt.KeyAmount({Size = 16, LayoutOrder = 2, ZIndex = 16, Parent = v17.status})
            v17.buttons = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 62), ZIndex = 16, (ui.List(Enum.FillDirection.Horizontal, 14, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v17.reveal})
            v17.equipCheck = ui.Icon("check", 20, colors.TextDim, {LayoutOrder = 0, ZIndex = 18})
            v17.equipCheck.Visible = false
            v17.equip = ui.Button({Name = "Equip", Text = "EQUIP", TextSize = 22, Style = "Primary", LayoutOrder = 1, ZIndex = 17, Sound = false, Size = udim2FromOffset(220, 62), Icon = v17.equipCheck, Parent = v17.buttons})
            v17.again = ui.Button({Name = "Again", Text = "OPEN AGAIN", TextSize = 22, Style = "Success", LayoutOrder = 2, ZIndex = 17, Sound = false, Size = udim2FromOffset(270, 62), Parent = v17.buttons})
            v17.againKeys = SkinArt.KeyAmount({Size = 20, ZIndex = 18, Parent = v17.again.Content})
            v17.againKeys.Frame.LayoutOrder = 2
            v17.done = ui.Button({Name = "Done", Text = "DONE", TextSize = 22, Style = "Dark", LayoutOrder = 3, ZIndex = 17, Sound = "Close", Size = udim2FromOffset(180, 62), Parent = v17.buttons})
            v17.skip = ui.new("TextButton", {Name = "Skip", AnchorPoint = Vector2.new(1, 1), Size = udim2FromOffset(132, 46), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.15, Text = "", ZIndex = 20, ui.Corner(theme.Radius.Pill), ui.Stroke(colors.Stroke, 1, 0.8), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v28})
            ui.new("TextLabel", {Name = "Text", Text = "SKIP", TextSize = 18, LayoutOrder = 1, ZIndex = 20, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = v17.skip})
            ui.Icon("chevRight", 16, colors.TextDim, {LayoutOrder = 2, ZIndex = 20, Parent = v17.skip})
            ui.KeyCap("SPACE", {Height = 22, TextSize = 11, LayoutOrder = 3, ZIndex = 20, Gamepad = Enum.KeyCode.ButtonA, Parent = v17.skip})
            v17.skip.Selectable = false
        end

        local v44 = {}
        local v45 = {}
        local count2 = 0
        local random = Random.new()

        local function takeIcon(skin)
            --[[
              name: takeIcon
              line: 261
              upvalues:
                v45 (copy, index: 1)
                data (copy, index: 2)
                ui (copy, index: 3)
                weaponIcon (copy, index: 4)
                count2 (ref,  index: 5)
            ]]
            local v50 = v45[skin]

            if v50 and 0 < #v50 then
                return (table.remove(v50))
            end

            local v51 = data.Get(skin)
            local ui2 = ui.new("Frame", {Name = "Icon", ZIndex = 7, Size = UDim2.fromScale(1, 1)})
            local set = weaponIcon.Set
            local v54 = if v51 then v51.weapon else nil
            set(ui2, v54, {outline = false, glow = false, skin = skin})
            count2 += 1

            return ui2
        end

        local function giveIcon(key, a57)
            --[[
              name: giveIcon
              line: 272
              upvalues:
                v45 (copy, index: 1)
            ]]
            a57.Parent = nil
            v45[key] = v45[key] or {}
            table.insert(v45[key], a57)
        end

        local function makeSlot(a59)
            --[[
              name: makeSlot
              line: 278
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                v17 (copy, index: 3)
                colors (copy, index: 4)
                fonts (copy, index: 5)
            ]]
            local textSize
            local ui2 = ui.new("Frame", {Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(a59.cardW, a59.cardH), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 6, (ui.Corner(12)), Parent = v17.strip})
            local grad = ui.Gradient(colors.Panel, colors.PanelLo, 115)
            grad.Parent = ui2

            local stroke = ui.Stroke(colors.Stroke, 2, 0.4)
            stroke.Parent = ui2
            local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromScale(1.15, 0.95), Parent = ui2})
            local iconHolder = ui.new("Frame", {Name = "IconSlot", ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.new(1, -18, 1, -66), Parent = ui2})
            local newUi = ui.new
            local v67 = {Name = "SkinName", AutoLocalize = false, Text = "", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -26), Size = UDim2.new(1, -14, 0, 20), FontFace = fonts.Heavy}

            if ui.Compact then
                textSize = 15
            else
                textSize = 17
            end

            v67.TextSize = textSize
            v67.TextTruncate = Enum.TextTruncate.AtEnd
            v67.Parent = ui2
            local name = newUi("TextLabel", v67)
            local weapon = ui.new("TextLabel", {Name = "Weapon", Text = "", TextSize = 11, ZIndex = 8, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -11), Size = UDim2.new(1, -14, 0, 14), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
            local bar = ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, -2, 0, 5), ZIndex = 8, (ui.Corner(3)), Parent = ui2})
            local dim = ui.new("Frame", {Name = "Dim", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 1, ZIndex = 9, (ui.Corner(12)), Parent = ui2})

            return {k = -1, holder = ui2, scale = ui.GetScaleObj(ui2, "Pop"), grad = grad, stroke = stroke, glow = glow, iconHolder = iconHolder, bar = bar, name = name, weapon = weapon, dim = dim}
        end

        local function paintSlot(a73, iconSkin)
            --[[
              name: paintSlot
              line: 337
              upvalues:
                data (copy, index: 1)
                colors (copy, index: 2)
                weaponInfo (copy, index: 3)
                v45 (copy, index: 4)
                takeIcon (copy, index: 5)
            ]]
            local v75 = data.Get(iconSkin)
            local rarity = data.Rarity
            local v77 = not v75 and "common" or v75.rarity
            local v78 = rarity(v77)
            a73.grad.Color = ColorSequence.new(v78.color:Lerp(colors.Panel, 0.72), colors.PanelLo:Lerp(v78.color, 0.06))
            a73.stroke.Color = v78.color
            a73.stroke.Transparency = 0.45
            a73.stroke.Thickness = 2
            a73.glow.ImageColor3 = v78.color
            a73.bar.BackgroundColor3 = v78.color
            a73.name.Text = not v75 and "" or string.upper(v75.name)
            a73.weapon.Text = not v75 and "" or string.upper(weaponInfo.Name(v75.weapon))
            a73.dim.BackgroundTransparency = 1
            a73.scale.Scale = 1

            if a73.icon and a73.iconSkin then
                local iconSkin2 = a73.iconSkin
                local icon = a73.icon
                icon.Parent = nil
                v45[iconSkin2] = v45[iconSkin2] or {}
                table.insert(v45[iconSkin2], icon)
            end

            a73.icon = takeIcon(iconSkin)
            a73.iconSkin = iconSkin
            a73.icon.Parent = a73.iconHolder
        end

        local function clearSlots()
            --[[
              name: clearSlots
              line: 358
              upvalues:
                v44 (copy, index: 1)
                v45 (copy, index: 2)
            ]]
            for _, v83 in v44 do
                if v83.icon and v83.iconSkin then
                    local iconSkin = v83.iconSkin
                    local icon = v83.icon
                    icon.Parent = nil
                    v45[iconSkin] = v45[iconSkin] or {}
                    table.insert(v45[iconSkin], icon)
                end

                v83.holder:Destroy()
            end

            table.clear(v44)
        end

        local function drawFiller(a87, a88, a89)
            --[[
              name: drawFiller
              line: 369
            ]]
            local v90 = a89:NextNumber()
            local total = 0

            for _, v93 in a88 do
                total += a87[v93]

                if v90 < total then
                    return v93
                end
            end

            return a88[#a88]
        end

        local function makeItems(crateId, skin)
            --[[
              name: makeItems
              line: 380
              upvalues:
                data (copy, index: 1)
                random (copy, index: 2)
            ]]
            local v97 = data.Odds(crateId)
            local v98 = {}

            for v99 in v97 do
                table.insert(v98, v99)
            end

            table.sort(v98)
            local v100 = {}

            for index = 0, 57 do
                local v102

                if index == 48 then
                    v102 = skin
                else
                    local v103 = random:NextNumber()
                    local total = 0

                    do
                        local v105 = true

                        for _, v107 in v98 do
                            total += v97[v107]

                            if v103 < total then
                                v102 = v107
                                v105 = false
                                break
                            end
                        end

                        if v105 then
                            v102 = v98[#v98]
                        end
                    end
                end

                v100[index] = v102
            end

            return v100
        end

        local function quartOut(a109)
            --[[
              name: quartOut
              line: 395
            ]]
            return 1 - ((1 - a109) ^ 4)
        end

        local function backOut(a111)
            --[[
              name: backOut
              line: 398
            ]]
            return (((a111 - 1) ^ 3) * 2.4) + 1 + (((a111 - 1) ^ 2) * 1.4)
        end

        local function reelX(a113)
            --[[
              name: reelX
              line: 405
              upvalues:
                v18 (ref, index: 1)
            ]]
            local stride = v18.stride
            local v115 = 3 * stride

            if a113 < 0.16 then
                return v115 - (v18.pull * math.sin((math.pi * a113) / 0.16)), "pull"
            end

            local seg = v18.seg

            if a113 < seg.at + seg.dur then
                local clampedValue = math.clamp((a113 - seg.at) / seg.dur, 0, 1)
                return seg.from + ((seg.to - seg.from) * (1 - ((1 - clampedValue) ^ 4))), "spin"
            end

            local v118 = seg.at + seg.dur

            if a113 < v118 + 0.42 then
                local v119 = (a113 - v118) / 0.42
                return seg.to + (((48 * stride) - seg.to) * ((((function(...) return (...) ^ 3 end)(((v119 - 1)))) * 2.4) + 1 + (((function(...) return (...) ^ 2 end)(((v119 - 1)))) * 1.4))), "settle"
            end

            return 48 * stride, "done"
        end

        local function layout()
            --[[
              name: layout
              line: 424
              upvalues:
                M (copy, index: 1)
                ui (copy, index: 2)
                v17 (copy, index: 3)
                udim2FromOffset (copy, index: 4)
            ]]
            local v121
            local v122 = M()
            local v123 = ui.CanvasSize()
            local v124 = ui.TopInset()
            v17.kicker.Position = UDim2.new(0.5, 0, 0, v124 + 6)
            v17.title.Position = UDim2.new(0.5, 0, 0, v124 + 26)
            v17.title.TextSize = v122.title
            local keysPill = v17.keysPill
            local newUDim2 = UDim2.new
            local v127 = ui.Touch and 56 or 24
            keysPill.Position = newUDim2(1, -v127, 0, v124 + 8)
            v17.reel.Size = UDim2.new(1, 0, 0, v122.reelH)
            v17.reel.Position = UDim2.new(0.5, 0, 0.5, 6)
            v17.crateHolder.Size = udim2FromOffset(v122.crate, v122.crate)
            local skip = v17.skip
            local newUDim22 = UDim2.new
            local v130 = ui.Touch and 56 or 28
            local v131 = -v130
            local v132 = ui.Compact and 18 or 28
            skip.Position = newUDim22(1, v131, 1, -v132)
            local v133 = (((((v122.iconH + 34) + 10) + v122.name + v122.sub) + 18) + 32) + 22 + v122.btnH
            local v134 = v124 + 26 + v122.title + 6
            local v135 = v123.Y - v134
            local v136 = ui.Compact and 8 or 16
            local v137 = v135 - v136
            local scale = math.min(1, v137 / v133)
            v17.reveal.Size = udim2FromOffset(math.min(v123.X - 24, 1000), v133)
            v17.reveal.Position = UDim2.new(0.5, 0, 0, v134 + (v137 / 2))
            ui.GetScaleObj(v17.reveal, "Fit").Scale = scale
            local v139 = 0
            v17.revIcon.Size = udim2FromOffset(v122.iconW, v122.iconH)
            v17.revIcon.Position = UDim2.new(0.5, 0, 0, v139 + (v122.iconH / 2))
            v17.revGlow.Size = udim2FromOffset(v122.iconW * 1.35, v122.iconH * 1.6)
            v17.revGlow.Position = v17.revIcon.Position
            local v140 = v139 + (v122.iconH + 4)
            local banner = v17.banner

            if ui.Compact then
                v121 = 30
            else
                v121 = 34
            end

            banner.Size = udim2FromOffset(0, v121)
            v17.banner.Position = UDim2.new(0.5, 0, 0, v140 + 17)
            v17.bannerText.TextSize = ui.Compact and 17 or 20
            local v142 = v140 + 44
            v17.name.Size = UDim2.new(1, 0, 0, v122.name)
            v17.name.TextSize = v122.name
            v17.name.Position = UDim2.new(0.5, 0, 0, v142 + (v122.name / 2))
            local v143 = v142 + v122.name
            v17.sub.TextSize = v122.sub
            v17.sub.Position = UDim2.new(0.5, 0, 0, (v143 + (v122.sub / 2)) + 2)
            local v144 = v143 + (v122.sub + 18)
            v17.status.Position = UDim2.new(0.5, 0, 0, v144 + 16)
            v140 = v144 + 54
            v17.buttons.Size = UDim2.new(1, 0, 0, v122.btnH)
            v17.buttons.Position = UDim2.new(0.5, 0, 0, v140 + (v122.btnH / 2))
            v17.buttons:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, v122.btnGap)
            local instance = v17.equip.Instance
            local v146 = ui.Compact and 190 or 220
            instance.Size = udim2FromOffset(v146, v122.btnH)
            local instance2 = v17.again.Instance
            local v148 = ui.Compact and 250 or 280
            instance2.Size = udim2FromOffset(v148, v122.btnH)
            local instance3 = v17.done.Instance
            local v150 = ui.Compact and 160 or 180
            instance3.Size = udim2FromOffset(v150, v122.btnH)

            for _, v152 in {v17.equip, v17.again, v17.done} do
                v152.Label.TextSize = ui.Compact and 20 or 22
            end
        end

        local function onRender(deltaTime: number)
            --[[
              name: onRender
              line: 476
              upvalues:
                v18 (ref,  index: 1)
                v17 (copy, index: 2)
                reelX (copy, index: 3)
                ui (copy, index: 4)
                v44 (copy, index: 5)
                paintSlot (copy, index: 6)
                a6 (copy, index: 7)
            ]]
            if not v18 then
                return
            end

            local timestamp = os.clock()
            local rays = v17.rays
            rays.Rotation += (deltaTime * 9)
            local rays2 = v17.rays2
            rays2.Rotation -= (deltaTime * 5)

            if v18.phase == "spin" or v18.phase == "landed" then
                local v158
                local v159, v160 = reelX(timestamp - v18.spinAt)
                v18.x = v159
                local stride = v18.stride
                local startIndex = math.floor((v159 - ((v17.reel.AbsoluteSize.X / math.max(ui.Scale, 0.01)) / 2)) / stride) - 1
                local length = #v44

                for v164 = startIndex, (startIndex + length) - 1 do
                    local v165 = v44[(v164 % length) + 1]

                    if v165.k ~= v164 then
                        v165.k = v164
                        local item = v18.items[v164] or v18.items[math.clamp(v164, 0, 57)]
                        paintSlot(v165, item)
                    end

                    v165.holder.Position = UDim2.new(0.5, (v164 * stride) - v159, 0.5, 0)
                end

                local lastIdx = math.floor((v159 + (stride / 2)) / stride)

                if lastIdx ~= v18.lastIdx then
                    v18.lastIdx = lastIdx

                    if v160 ~= "pull" then
                        local v168 = math.abs(v159 - v18.lastTickX) / math.max(timestamp - v18.lastTickAt, 0.001)
                        v158 = v18
                        v18.lastTickX = v159
                        v158.lastTickAt = timestamp
                        a6.Sounds.Play("Tick", {volume = 0.9, pitch = math.clamp(v168 / (stride * 40), 0, 0.25) + 0.94})
                        v17.markerScale.Scale = 1.18
                        local v169 = {Scale = 1}
                        ui.Tween(v17.markerScale, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v169)
                    end
                end

                if v160 == "done" and v18.phase == "spin" then
                    v18.phase = "landed"
                    task.spawn(v18.onLanded)
                end
            end
        end

        local v170 = nil

        local function bindKeys()
            --[[
              name: bindKeys
              line: 522
              upvalues:
                contextActionService (copy, index: 1)
                v18 (ref,  index: 2)
                crateOpen (copy, index: 3)
                v170 (ref,  index: 4)
            ]]
            contextActionService:BindActionAtPriority(
                "TR_CrateOpenKeys",
                function(actionName: string, inputState: Enum.UserInputState, inputObject: InputObject)
                    --[[
                      line: 524
                      upvalues:
                        v18 (ref,  index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    if inputState ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass
                    end

                    if not v18 or v18.phase ~= "spin" then
                        return Enum.ContextActionResult.Pass
                    end

                    crateOpen.Skip()

                    return Enum.ContextActionResult.Sink
                end,
                false,
                Enum.ContextActionPriority.High.Value + 40,
                Enum.KeyCode.Space,
                Enum.KeyCode.Return,
                Enum.KeyCode.ButtonA
            )

            v170 = function()
                --[[
                  line: 534
                  upvalues:
                    contextActionService (copy, index: 1)
                ]]
                contextActionService:UnbindAction("TR_CrateOpenKeys")
            end
        end

        local function paintButtons()
            --[[
              name: paintButtons
              line: 540
              upvalues:
                v18 (ref,  index: 1)
                data (copy, index: 2)
                skins (copy, index: 3)
                v17 (copy, index: 4)
            ]]
            if not v18 then
                return
            end

            local v176 = data.Get(v18.result.skin)
            local v178 = if const v177 = data.Crate(v18.crateId) then v177.price else 0
            local visible = v176 ~= nil and skins.Equipped(v176.weapon) == v176.id
            local equip = v17.equip
            local text = visible and "EQUIPPED" or "EQUIP"
            equip:SetText(text)
            v17.equipCheck.Visible = visible
            local equip2 = v17.equip
            local v183 = not visible

            if v183 then
                v183 = not v18.busy
                v183 = skins
            else
                v183 = skins
            end

            equip2:SetEnabled(v183)
            v17.againKeys.Set(v178)

            if v178 <= v183.Keys() then
                v17.again:SetText("OPEN AGAIN")
                v17.again:SetStyle("Success")
                v17.againKeys.Frame.Visible = true
            elseif skins.CanBuyKeys() then
                v17.again:SetText("GET KEYS")
                v17.again:SetStyle("Primary")
                v17.againKeys.Frame.Visible = false
            else
                v17.again:SetText("OPEN AGAIN")
                v17.again:SetStyle("Dark")
                v17.againKeys.Frame.Visible = true
            end

            v17.again:SetEnabled(not v18.busy)
        end

        local function showReveal(a185: number)
            --[[
              name: showReveal
              line: 569
              upvalues:
                v18 (ref,  index: 1)
                data (copy, index: 2)
                ui (copy, index: 3)
                v17 (copy, index: 4)
                count (ref,  index: 5)
                weaponIcon (copy, index: 6)
                theme (copy, index: 7)
                colors (copy, index: 8)
                SkinArt (copy, index: 9)
                a6 (copy, index: 10)
                weaponInfo (copy, index: 11)
                paintButtons (copy, index: 12)
                guiService (copy, index: 13)
            ]]
            local imageTransparency
            local imageTransparency2
            local result = v18.result
            local v189 = data.Get(result.skin)
            local rarity = data.Rarity
            local rarity2 = result.rarity or v189 and v189.rarity or "common"
            local v192 = rarity(rarity2)
            ui.Tween(v17.reel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0.5, 0, 0.5, 60)})
            ui.FadeOut(v17.reel, TweenInfo.new(0.25))
            v17.skip.Visible = false
            task.wait(0.22)

            if a185 ~= count then
                return
            end

            v17.reel.Visible = false
            v17.rays.ImageColor3 = v192.color
            v17.rays2.ImageColor3 = v192.color
            local tween = ui.Tween
            local rays = v17.rays
            local tweenInfo = TweenInfo.new(0.6)
            local v196 = {}

            if not (3 <= v192.rank) then
                imageTransparency = 0.78
            else
                imageTransparency = 0.6
            end

            v196.ImageTransparency = imageTransparency
            tween(rays, tweenInfo, v196)
            local tween2 = ui.Tween
            local rays2 = v17.rays2
            local tweenInfo2 = TweenInfo.new(0.6)
            local v200 = {}

            if not (3 <= v192.rank) then
                imageTransparency2 = 0.86
            else
                imageTransparency2 = 0.62
            end

            v200.ImageTransparency = imageTransparency2
            tween2(rays2, tweenInfo2, v200)
            v17.tint.ImageColor3 = v192.color
            local v201 = {ImageTransparency = 0.8}
            ui.Tween(v17.tint, TweenInfo.new(0.5), v201)
            v17.revGlow.ImageColor3 = v192.color
            v17.reveal.Visible = true
            ui.Unfade(v17.reveal)
            ui.ResetFade(v17.reveal)
            local set = weaponIcon.Set
            local revIcon = v17.revIcon
            local v204 = if v189 then v189.weapon else nil
            set(revIcon, v204, {spin = true, glow = false, outline = true, outlineScale = 1.03, outlineTransparency = 0.35, skin = result.skin, outlineColor = v192.color:Lerp(Color3.new(1, 1, 1), 0.35)})
            v17.revIconScale.Scale = 0.55
            ui.Tween(v17.revIconScale, theme.Tween.Slam, {Scale = 1})
            v17.bannerGrad.Color = ColorSequence.new(theme.Lighten(v192.color, 0.12), v192.color:Lerp(colors.Void, 0.18))
            v17.bannerText.Text = v192.name
            v17.bannerText.TextColor3 = SkinArt.TextOn(v192.color)
            ui.Pop(v17.banner, 1.6, theme.Tween.Slam)
            v17.name.Text = not v189 and "?" or string.upper(v189.name)
            v17.name.TextColor3 = colors.Text
            v17.sub.Text = not v189 and ""
                or a6.Loc.T(string.upper(weaponInfo.Name(v189.weapon)) .. " SKIN")
            ui.Enter(v17.name, Vector2.new(0, 18), 0.08)
            ui.Enter(v17.sub, Vector2.new(0, 12), 0.14)

            if result.duplicate then
                v17.statusText.Text = "DUPLICATE  ·  +" .. tostring(result.refund or 0)
                v17.statusText.TextColor3 = SkinArt.KEY_GOLD
                v17.statusStroke.Color = SkinArt.KEY_GOLD
                v17.statusKeys.Frame.Visible = true
                v17.statusKeys.Label.Visible = false
            else
                v17.statusText.Text = "NEW!"
                v17.statusText.TextColor3 = theme.Lighten(colors.Success, 0.15)
                v17.statusStroke.Color = colors.Success
                v17.statusKeys.Frame.Visible = false
            end

            task.delay(
                0.3,
                function()
                    --[[
                      line: 629
                      upvalues:
                        a185 (copy, index: 1)
                        count (ref,  index: 2)
                        v17 (copy, index: 3)
                        ui (copy, index: 4)
                        theme (copy, index: 5)
                    ]]
                    if a185 == count then
                        v17.status.Visible = true
                        ui.Pop(v17.status, 0.6, theme.Tween.Slam)
                    end
                end
            )

            v17.status.Visible = false
            paintButtons()

            for v205, v206 in {v17.equip, v17.again, v17.done} do
                ui.Enter(v206.Instance, Vector2.new(0, 22), 0.2 + (v205 * 0.05))
            end

            if ui.Gamepad then
                task.delay(
                    0.3,
                    function()
                        --[[
                          line: 641
                          upvalues:
                            a185 (copy, index: 1)
                            count (ref,  index: 2)
                            v18 (ref,  index: 3)
                            guiService (copy, index: 4)
                            v17 (copy, index: 5)
                        ]]
                        if a185 == count and v18 then
                            guiService.SelectedObject = if v17.equip.Enabled then v17.equip.Instance else v17.again.Instance
                        end
                    end
                )
            end

            v18.phase = "reveal"
        end

        local function landing(a208: number)
            --[[
              name: landing
              line: 651
              upvalues:
                v18 (ref,  index: 1)
                data (copy, index: 2)
                skins (copy, index: 3)
                v17 (copy, index: 4)
                v44 (copy, index: 5)
                ui (copy, index: 6)
                theme (copy, index: 7)
                udim2FromOffset (copy, index: 8)
                M (copy, index: 9)
                a6 (copy, index: 10)
                count (ref,  index: 11)
                showReveal (copy, index: 12)
            ]]
            local v209
            local result = v18.result
            local v211 = data.Get(result.skin)
            local rarity = data.Rarity
            local rarity2 = result.rarity or v211 and v211.rarity or "common"
            local v214 = rarity(rarity2)
            local rank = v214.rank
            skins.HoldKeys(nil)
            local keysShown = v18.keysShown
            local v217 = skins.Keys()

            if type(result.keys) == "number" then
                v217 = result.keys
            end

            v17.setKeys(keysShown, true)
            v17.setKeys(v217)
            v209 = nil

            for _, v219 in v44 do
                if v219.k == 48 then
                    v209 = v219
                else
                    local v220 = {BackgroundTransparency = 0.45}
                    ui.Tween(v219.dim, TweenInfo.new(0.35), v220)
                end
            end

            if v209 then
                v209.stroke.Transparency = 0
                v209.stroke.Thickness = 3
                v209.holder.ZIndex = 7
                ui.Tween(v209.scale, theme.Tween.Slam, {Scale = 1.12})
            end

            v17.flash.BackgroundColor3 = v214.color
            v17.flash.BackgroundTransparency = ({0.84, 0.78, 0.7, 0.62})[rank] or 0.8
            local v221 = {BackgroundTransparency = 1}
            ui.Tween(v17.flash, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v221)
            v17.ring.ImageColor3 = v214.color
            v17.ring.Size = udim2FromOffset(90, 90)
            v17.ring.ImageTransparency = 0.1
            local v222 = ({380, 480, 640, 820})[rank] or 480
            ui.Tween(v17.ring, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(v222, v222)})
            v17.fx:Burst(({14, 22, 34, 48})[rank] or 20, {mode = "box", sparkLen = 120, size = 20, life = 0.9, box = Vector2.new(M().cardW * 0.8, M().cardH * 0.7), speed = ({380, 480, 620, 760})[rank]
                or 480, colors = {v214.color, theme.Lighten(v214.color, 0.25)}, white = theme.Lighten(v214.color, 0.5)})

            if 3 <= rank then
                v17.rays.ImageColor3 = v214.color
                v17.rays.ImageTransparency = 0.5
                v17.rays2.ImageColor3 = v214.color
                v17.rays2.ImageTransparency = 0.6
                local fx = v17.fx
                local v224 = not (4 <= rank) and 10 or 18
                local v225 = {mode = "box", kind = "sparkle", speed = 160, size = 26, life = 1.4, grav = -40, box = Vector2.new(300, 160), colors = {v214.color, theme.Lighten(v214.color, 0.3)}}
                fx:Burst(v224, v225)
            end

            if 4 <= rank then
                ui.Shake(v17.reel, 12)
            end

            if not (4 <= rank) then
                if rank ~= 3 then
                    if rank ~= 2 then
                        a6.Sounds.Play("Card_Reveal")
                    else
                        a6.Sounds.Play("Card_Reveal")
                        a6.Sounds.Play("Drop_Open_Burst")
                    end
                else
                    a6.Sounds.Play("Drop_Open_Golden")
                    a6.Sounds.Play("Reward")
                end
            else
                a6.Sounds.Play("NewItem_Fanfare")
                a6.Sounds.Play("Drop_Open_Golden")
            end

            local taskWait = task.wait
            local v227 = not (3 <= rank) and 0.75 or 0.95
            taskWait(v227)

            if a208 ~= count or not v18 then
                return
            end

            showReveal(a208)
        end

        local function resetReel()
            --[[
              name: resetReel
              line: 730
              upvalues:
                M (copy, index: 1)
                ui (copy, index: 2)
                v17 (copy, index: 3)
                clearSlots (copy, index: 4)
                v44 (copy, index: 5)
                makeSlot (copy, index: 6)
            ]]
            local v229 = M()
            ui.Unfade(v17.reel)
            clearSlots()
            v17.reel.Visible = true
            v17.reel.Position = UDim2.new(0.5, 0, 0.5, 6)
            v17.strip.Size = UDim2.fromScale(1, 1)
            local v230 = ui.CanvasSize()

            for _ = 1, math.ceil(v230.X / (v229.cardW + v229.gap)) + 3 do
                table.insert(v44, (makeSlot(v229)))
            end

            ui.ResetFade(v17.reel)
        end

        local function startSpin(a233: number, a234: boolean)
            --[[
              name: startSpin
              line: 746
              upvalues:
                M (copy, index: 1)
                v18 (ref,  index: 2)
                makeItems (copy, index: 3)
                random (copy, index: 4)
                resetReel (copy, index: 5)
                landing (copy, index: 6)
                v17 (copy, index: 7)
                ui (copy, index: 8)
            ]]
            local v235 = M()
            local stride = v235.cardW + v235.gap
            v18.stride = stride
            v18.pull = stride * 0.14
            v18.items = makeItems(v18.crateId, v18.result.skin)
            local v237 = ((random:NextNumber() * 2) - 1) * v235.cardW * 0.36

            if math.abs(v237) < v235.cardW * 0.08 then
                local v238 = v235.cardW * 0.12
                local v239 = not (v237 < 0) and 1 or -1
                v237 = v238 * v239
            end

            local v240 = 3 * stride
            v18.seg = {at = 0.16, dur = 5.4, from = v240, to = (48 * stride) + v237}
            v18.lastIdx = 3
            v18.lastTickX, v18.lastTickAt = v240, os.clock()
            resetReel()
            v18.phase = "spin"
            v18.spinAt = os.clock()

            v18.onLanded = function()
                --[[
                  line: 764
                  upvalues:
                    landing (copy, index: 1)
                    a233 (copy, index: 2)
                ]]
                landing(a233)
            end

            v17.skip.Visible = true
            local fadeIn = ui.FadeIn
            local reel = v17.reel
            local newTweenInfo = TweenInfo.new
            local v244 = a234 and 0.12 or 0.25
            fadeIn(reel, newTweenInfo(v244))
        end

        local function intro(a246: number)
            --[[
              name: intro
              line: 771
              upvalues:
                data (copy, index: 1)
                v18 (ref,  index: 2)
                v17 (copy, index: 3)
                M (copy, index: 4)
                ui (copy, index: 5)
                SkinArt (copy, index: 6)
                a6 (copy, index: 7)
                count (ref,  index: 8)
                udim2FromOffset (copy, index: 9)
                theme (copy, index: 10)
                startSpin (copy, index: 11)
            ]]
            local crate = data.Crate(v18.crateId)

            for _, child in v17.crateHolder:GetChildren() do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end

            local v250 = M()

            if not crate or crate.id ~= "tanqr" then
                SkinArt.Crate({ZIndex = 8, Crate = crate, Size = v250.crate, Parent = v17.crateHolder})
            else
                ui.Image(ui.Assets.Shop.TanqrCrate, {Name = "Crate", ZIndex = 8, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = v17.crateHolder})
            end

            v17.crateHolder.Visible = true
            v17.crateHolder.Rotation = 0
            v17.crateScale.Scale = 0.4
            local v251 = {Scale = 1}
            ui.Tween(v17.crateScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), v251)
            a6.Sounds.Play("Drop_Rattle")
            task.wait(0.22)

            for v252, rotation in {7, -9, 11, -6, 0} do
                if a246 ~= count then
                    return
                end

                v17.crateHolder.Rotation = rotation
                v17.crateScale.Scale = 1 + (v252 * 0.02)
                task.wait(0.05)
            end

            if a246 ~= count then
                return
            end

            local v254 = if crate then crate.accent else SkinArt.KEY_GOLD
            a6.Sounds.Play("Drop_Open")
            v17.flash.BackgroundColor3 = v254
            v17.flash.BackgroundTransparency = 0.72
            local v255 = {BackgroundTransparency = 1}
            ui.Tween(v17.flash, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v255)
            v17.ring.ImageColor3 = v254
            v17.ring.Size = udim2FromOffset(120, 120)
            v17.ring.ImageTransparency = 0.15
            ui.Tween(v17.ring, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(900, 900)})
            local fx = v17.fx
            local v257 = ui.Touch and 22 or 34
            fx:Burst(v257, {mode = "box", speed = 620, sparkLen = 130, size = 18, life = 0.8, box = Vector2.new(v250.crate * 0.6, v250.crate * 0.4), colors = {v254, theme.Lighten(v254, 0.3)}, white = theme.Lighten(v254, 0.5)})
            local v258 = {Scale = 1.5}
            ui.Tween(v17.crateScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v258)
            ui.FadeOut(v17.crateHolder, TweenInfo.new(0.16))

            task.delay(
                0.2,
                function()
                    --[[
                      line: 816
                      upvalues:
                        v17 (copy, index: 1)
                        ui (copy, index: 2)
                    ]]
                    v17.crateHolder.Visible = false
                    ui.Unfade(v17.crateHolder)
                end
            )

            startSpin(a246, true)
        end

        local function finish(a260: boolean)
            --[[
              name: finish
              line: 823
              upvalues:
                v18 (ref,  index: 1)
                count (ref,  index: 2)
                skins (copy, index: 3)
                renderSteppedConnection (ref,  index: 4)
                v170 (ref,  index: 5)
                v17 (copy, index: 6)
                guiService (copy, index: 7)
                ui (copy, index: 8)
                theme (copy, index: 9)
                weaponIcon (copy, index: 10)
                clearSlots (copy, index: 11)
                v45 (copy, index: 12)
            ]]
            if not v18 then
                return
            end

            count += 1
            local v261 = v18
            v18 = nil
            skins.HoldKeys(nil)

            if renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil
            end

            if v170 then
                v170()
                v170 = nil
            end

            v17.fx:Clear()
            local selectedObject = guiService.SelectedObject

            if selectedObject and selectedObject:IsDescendantOf(v17.sg) then
                guiService.SelectedObject = nil
            end

            ui.Tween(v17.dim, theme.Tween.Close, {BackgroundTransparency = 1})

            task.delay(
                0.13,
                function()
                    --[[
                      line: 845
                      upvalues:
                        v261 (ref,  index: 1)
                        v17 (copy, index: 2)
                        weaponIcon (copy, index: 3)
                        clearSlots (copy, index: 4)
                        v45 (copy, index: 5)
                    ]]
                    if v261 == nil then
                        v17.sg.Enabled = false
                        v17.reveal.Visible = false
                        weaponIcon.Set(v17.revIcon, nil)
                        clearSlots()

                        for _, v264 in v45 do
                            for _, v266 in v264 do
                                v266:Destroy()
                            end
                        end

                        table.clear(v45)
                    end
                end
            )

            if v261.onClose then
                task.spawn(v261.onClose, a260)
            end
        end

        function crateOpen.Play(crateId, result, options)
            --[[
              name: Play
              line: 867
              upvalues:
                data (copy, index: 1)
                v16 (ref,  index: 2)
                build (copy, index: 3)
                v18 (ref,  index: 4)
                count (ref,  index: 5)
                skins (copy, index: 6)
                v17 (copy, index: 7)
                layout (copy, index: 8)
                weaponIcon (copy, index: 9)
                SkinArt (copy, index: 10)
                ui (copy, index: 11)
                bindKeys (copy, index: 12)
                renderSteppedConnection (ref,  index: 13)
                runService (copy, index: 14)
                onRender (copy, index: 15)
                intro (copy, index: 16)
                startSpin (copy, index: 17)
            ]]
            if type(result) ~= "table" or not data.Get(result.skin) then
                return false
            end

            local name

            if not v16 then
                build()
            end

            local v271 = options or {}
            local v272 = data.Crate(crateId)
            local v273 = not v272 and 0 or v272.price
            local v274 = v18 == nil
            count += 1
            local v275 = count
            v18 = v18 or {}
            v18.crateId = crateId
            v18.result = result
            v18.busy = false
            local v276 = v18
            v276.onClose = v18.onClose or v271.onClose
            local v277 = v18
            local v278 = tonumber(v271.keysBefore) or skins.Keys() + v273
            v277.keysShown = math.max(0, v278 - v273)
            skins.HoldKeys(v18.keysShown)
            v17.keys.Set(v18.keysShown)
            layout()
            local title = v17.title

            if v272 then
                name = v272.name
            else
                name = ""
            end

            title.Text = name
            v17.reveal.Visible = false
            weaponIcon.Set(v17.revIcon, nil)
            v17.rays.ImageTransparency = 1
            v17.rays2.ImageTransparency = 1
            v17.tint.ImageColor3 = if v272 then v272.accent else SkinArt.KEY_GOLD
            v17.tint.ImageTransparency = 0.9

            if v274 then
                v17.sg.Enabled = true
                v17.dim.BackgroundTransparency = 1
                local v280 = {BackgroundTransparency = 0.12}
                ui.Tween(v17.dim, TweenInfo.new(0.3), v280)
                v17.vignette.ImageTransparency = 1
                local v281 = {ImageTransparency = 0.3}
                ui.Tween(v17.vignette, TweenInfo.new(0.4), v281)
                ui.Enter(v17.title, Vector2.new(0, -14), 0)
                ui.Enter(v17.kicker, Vector2.new(0, -10), 0)
                bindKeys()
                renderSteppedConnection = runService.RenderStepped:Connect(onRender)
                v17.reel.Visible = false
                v18.phase = "intro"
                v17.skip.Visible = false
                task.spawn(intro, v275)
            else
                v17.crateHolder.Visible = false
                startSpin(v275, false)
            end

            return true
        end

        function crateOpen.IsPlaying()
            --[[
              name: IsPlaying
              line: 917
              upvalues:
                v18 (ref, index: 1)
            ]]
            return v18 ~= nil
        end

        function crateOpen.Skip()
            --[[
              name: Skip
              line: 920
              upvalues:
                v18 (ref,  index: 1)
                reelX (copy, index: 2)
                a6 (copy, index: 3)
            ]]
            if not v18 or v18.phase ~= "spin" then
                return
            end

            local at = os.clock() - v18.spinAt
            local seg = v18.seg

            if (seg.at + seg.dur) - 0.5 <= at then
                return
            end

            local from = reelX(at)
            v18.seg = {dur = 0.45, at = at, from = from, to = seg.to}
            a6.Sounds.Play("Whoosh")
        end

        function crateOpen.Stop()
            --[[
              name: Stop
              line: 934
              upvalues:
                finish (copy, index: 1)
            ]]
            finish(false)
        end

        function crateOpen.Back()
            --[[
              name: Back
              line: 938
              upvalues:
                v18 (ref,  index: 1)
                crateOpen (copy, index: 2)
                a6 (copy, index: 3)
                finish (copy, index: 4)
            ]]
            if not v18 then
                return false
            end

            if v18.phase == "spin" then
                crateOpen.Skip()
            elseif v18.phase == "reveal" then
                a6.Sounds.Play("Close")
                finish(false)
            end

            return true
        end

        function crateOpen.Select()
            --[[
              name: Select
              line: 950
              upvalues:
                v18 (ref,  index: 1)
                v17 (copy, index: 2)
            ]]
            if not v18 or v18.phase ~= "reveal" then
                return nil
            end

            if v17.equip.Enabled then
                return v17.equip.Instance
            end

            return v17.again.Instance
        end

        local function wire()
            --[[
              name: wire
              line: 958
              upvalues:
                v17 (copy, index: 1)
                v18 (ref,  index: 2)
                crateOpen (copy, index: 3)
                a6 (copy, index: 4)
                finish (copy, index: 5)
                data (copy, index: 6)
                paintButtons (copy, index: 7)
                skins (copy, index: 8)
                ui (copy, index: 9)
                count (ref,  index: 10)
            ]]
            v17.catcher.Activated:Connect(
                function()
                    --[[
                      line: 959
                      upvalues:
                        v18 (ref,  index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    if v18 and v18.phase == "spin" then
                        crateOpen.Skip()
                    end
                end
            )

            v17.skip.Activated:Connect(
                function()
                    --[[
                      line: 964
                      upvalues:
                        a6 (copy, index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    a6.Sounds.Play("Click")
                    crateOpen.Skip()
                end
            )

            v17.done.Activated:Connect(
                function()
                    --[[
                      line: 968
                      upvalues:
                        finish (copy, index: 1)
                    ]]
                    finish(false)
                end
            )

            v17.equip.Activated:Connect(
                function()
                    --[[
                      line: 971
                      upvalues:
                        v18 (ref,  index: 1)
                        data (copy, index: 2)
                        paintButtons (copy, index: 3)
                        skins (copy, index: 4)
                        a6 (copy, index: 5)
                        ui (copy, index: 6)
                        v17 (copy, index: 7)
                    ]]
                    if not v18 or v18.busy then
                        return
                    end

                    local v286 = data.Get(v18.result.skin)
                    if not v286 then
                        return
                    end

                    v18.busy = true
                    paintButtons()
                    local v287, v288 = skins.Equip(v286.weapon, v286.id)

                    if v18 then
                        v18.busy = false
                    end

                    if v287 then
                        a6.Sounds.Play("Equip")
                        ui.Bump(v17.equip.Instance, 0.08)
                    else
                        a6.Sounds.Play("Error")
                        ui.Shake(v17.equip.Instance, 6)
                        a6.Toast(v288 or "Couldn't equip that", "error")
                    end

                    paintButtons()
                end
            )

            v17.again.Activated:Connect(
                function()
                    --[[
                      line: 995
                      upvalues:
                        v18 (ref,  index: 1)
                        data (copy, index: 2)
                        skins (copy, index: 3)
                        a6 (copy, index: 4)
                        finish (copy, index: 5)
                        ui (copy, index: 6)
                        v17 (copy, index: 7)
                        paintButtons (copy, index: 8)
                        count (ref,  index: 9)
                        crateOpen (copy, index: 10)
                    ]]
                    if not v18 or v18.busy then
                        return
                    end

                    local v290 = if const v289 = data.Crate(v18.crateId) then v289.price else 0

                    if skins.Keys() < v290 then
                        if skins.CanBuyKeys() then
                            a6.Sounds.Play("Click")
                            finish(true)

                            return
                        end

                        a6.Sounds.Play("Error")
                        ui.Shake(v17.again.Instance, 6)
                        a6.Toast(string.format("You need %d more keys", v290 - skins.Keys()), "warning")

                        return
                    end

                    v18.busy = true
                    paintButtons()
                    local keysBefore = skins.Keys()
                    local v292, v293 = skins.Open(v18.crateId)

                    if not v18 then
                        return
                    end

                    v18.busy = false

                    if not v292 then
                        a6.Sounds.Play("Error")
                        ui.Shake(v17.again.Instance, 6)
                        a6.Toast(tostring(v293), "error")
                        paintButtons()

                        return
                    end

                    a6.Sounds.Play("Click")
                    local v294 = count
                    ui.FadeOut(v17.reveal, TweenInfo.new(0.18))
                    local v295 = {ImageTransparency = 1}
                    ui.Tween(v17.rays, TweenInfo.new(0.2), v295)
                    local v296 = {ImageTransparency = 1}
                    ui.Tween(v17.rays2, TweenInfo.new(0.2), v296)
                    task.wait(0.2)

                    if v294 ~= v294 or not v18 then
                        return
                    end

                    crateOpen.Play(v18.crateId, v293, {keysBefore = keysBefore})
                end
            )

            skins.Changed:Connect(
                function()
                    --[[
                      line: 1039
                      upvalues:
                        v18 (ref,  index: 1)
                        paintButtons (copy, index: 2)
                    ]]
                    if v18 and v18.phase == "reveal" then
                        paintButtons()
                    end
                end
            )
        end

        local play = crateOpen.Play

        crateOpen.Play = function(a298, a299, a300)
            --[[
              line: 1048
              upvalues:
                v16 (ref,  index: 1)
                play (copy, index: 2)
                wire (copy, index: 3)
            ]]
            local v301 = v16
            local v302 = play(a298, a299, a300)

            if v301 and not v301 then
                wire()
            end

            return v302
        end

        ui.LayoutChanged:Connect(
            function()
                --[[
                  line: 1056
                  upvalues:
                    v16 (ref,  index: 1)
                    v18 (ref,  index: 2)
                    layout (copy, index: 3)
                ]]
                if v16 and v18 then
                    layout()
                end
            end
        )

        a6.Debug.crateOpen = function(a303, a304, a305)
            --[[
              line: 1064
              upvalues:
                data (copy, index: 1)
                crateOpen (copy, index: 2)
                skins (copy, index: 3)
                v16 (ref,  index: 4)
                v17 (copy, index: 5)
                v18 (ref,  index: 6)
                v44 (copy, index: 7)
                count2 (ref,  index: 8)
            ]]
            if a303 == "play" then
                local skin

                if type(a304) ~= "string" then
                    skin = "musket_frostbite"
                else
                    skin = a304
                end

                local v307 = data.Get(skin)
                local play = crateOpen.Play
                local v309 = not v307 and "frontier" or v307.crate
                local refund
                local v311 = {skin = skin, rarity = v307 and v307.rarity, duplicate = a305 == true}

                if a305 ~= true or not v307 then
                    refund = 0
                else
                    refund = data.Rarity(v307.rarity).refund
                end

                v311.refund = refund
                v311.keys = skins.Keys()
                play(v309, v311)
            elseif a303 == "skip" then
                crateOpen.Skip()
            elseif a303 == "stop" then
                crateOpen.Stop()
            elseif a303 == "back" then
                crateOpen.Back()
            elseif v16 and (a303 == "equip" or a303 == "again" or a303 == "done") then
                local v312

                if a303 ~= "equip" then
                    v312 = if a303 == "again" then v17.again else v17.done
                else
                    v312 = v17.equip
                end

                if v312.Enabled then
                    v312.Activated:Fire()
                end
            end

            local count = 0

            if v16 then
                for _, descendant in v17.sg:GetDescendants() do
                    if descendant:IsA("ViewportFrame") then
                        count += 1
                    end
                end
            end

            local v316 = {}
            local v317 = v18 ~= nil
            v316.playing = v317
            local phase = v18 and v18.phase or false
            v316.phase = phase
            v316.skin = v18 and v18.result.skin or false

            if not v18 or not v18.x then
                v317 = false
            else
                v317 = math.floor(v18.x)
                v317 = v317 or false
            end

            v316.x = v317
            v316.slots = #v44
            v316.iconsBuilt = count2
            v316.viewports = count
            v316.equip = v16 and v17.equip.Label.Text or false
            v316.again = v16 and v17.again.Label.Text or false
            v316.keysShown = v16 and v17.keys.Label.Text or false

            return v316
        end
    end)
}