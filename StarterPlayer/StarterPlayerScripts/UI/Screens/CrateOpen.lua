local contextActionService = game:GetService("ContextActionService")
local guiService = game:GetService("GuiService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local CrateModel = require(script.Parent.Parent:WaitForChild("CrateModel"))
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local ReelItems = require(script.Parent.Parent:WaitForChild("ReelItems"))
local Wallet = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Wallet"))

return {
    Init = (function(a10)
        --[[
          name: Init
          line: 67
          upvalues:
            SkinArt (copy, index: 1)
            Fx (copy, index: 2)
            ReelItems (copy, index: 3)
            contextActionService (copy, index: 4)
            guiService (copy, index: 5)
            CrateModel (copy, index: 6)
            runService (copy, index: 7)
            Wallet (copy, index: 8)
        ]]
        local ui = a10.UI
        local theme = a10.Theme
        local weaponInfo = a10.WeaponInfo
        local weaponIcon = a10.WeaponIcon
        local skins = a10.Skins
        local data = skins.Data
        local colors = theme.Colors
        local fonts = theme.Fonts
        local udim2FromOffset = UDim2.fromOffset
        local v20 = false
        local v21 = {}
        local v22 = nil
        local count = 0
        local renderSteppedConnection = nil
        local crateOpen = {Changed = a10.Skins.Changed}
        a10.CrateOpen = crateOpen

        local function M()
            --[[
              name: M
              line: 83
              upvalues:
                ui (copy, index: 1)
            ]]
            local cardW
            local compact = ui.Compact
            local v29 = {}

            if compact then
                cardW = 160
            else
                cardW = 210
            end

            v29.cardW = cardW
            v29.cardH = compact and 190 or 250
            v29.gap = compact and 12 or 16
            v29.reelH = compact and 236 or 308
            v29.cardName = compact and 15 or 18
            v29.cardWeapon = compact and 11 or 12
            v29.cardText = compact and 50 or 62
            v29.strip = compact and 3 or 4
            v29.chev = compact and 16 or 20
            v29.iconW = compact and 460 or 720
            v29.iconH = compact and 240 or 380
            v29.name = compact and 46 or 66
            v29.sub = compact and 15 or 18
            v29.btnH = compact and 56 or 62
            v29.btnGap = compact and 12 or 14
            v29.crate = compact and 190 or 250
            v29.title = compact and 26 or 34

            return v29
        end

        local function setLines(a31, backgroundTransparency: number, tweenInfo: TweenInfo)
            --[[
              name: setLines
              line: 106
              upvalues:
                ui (copy, index: 1)
            ]]
            for _, child in a31:GetChildren() do
                if child:IsA("Frame") then
                    if tweenInfo then
                        ui.Tween(child, tweenInfo, {BackgroundTransparency = backgroundTransparency})
                    else
                        child.BackgroundTransparency = backgroundTransparency
                    end
                end
            end
        end

        local function build()
            --[[
              name: build
              line: 118
              upvalues:
                v20 (ref,  index: 1)
                M (copy, index: 2)
                ui (copy, index: 3)
                a10 (copy, index: 4)
                v21 (copy, index: 5)
                colors (copy, index: 6)
                udim2FromOffset (copy, index: 7)
                fonts (copy, index: 8)
                theme (copy, index: 9)
                SkinArt (copy, index: 10)
                Fx (copy, index: 11)
            ]]
            v20 = true
            local v37 = M()
            local sg, v39 = ui.Screen("TR_CrateOpen", 30, a10.PlayerGui, {fullBleed = true})
            sg.Enabled = false
            v21.sg = sg
            v21.canvas = v39
            v21.dim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = v39})
            v21.wash = ui.new("Frame", {Name = "Wash", BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), Parent = v39})
            v21.washGrad = ui.Gradient(colors.Void, colors.Void, 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.9), NumberSequenceKeypoint.new(1, 0.5)}))
            v21.washGrad.Parent = v21.wash
            v21.tint = ui.Image(ui.Assets.Icons.Glow, {Name = "Tint", ImageTransparency = 1, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = UDim2.new(1.3, 0, 0, v37.reelH * 2.4), ScaleType = Enum.ScaleType.Stretch, Parent = v39})
            v21.vignette = ui.Image(ui.Assets.Fx.Vignette, {Name = "Vignette", ImageTransparency = 1, ZIndex = 3, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = colors.Void, Parent = v39})
            v21.catcher = ui.new("TextButton", {Name = "Catcher", Text = "", Selectable = false, ZIndex = 3, Size = UDim2.fromScale(1, 1), Parent = v39})
            v21.rays = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 900), Parent = v39})
            v21.rays2 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(760, 760), Parent = v39})
            v21.kicker = ui.new("TextLabel", {Name = "Kicker", Text = "OPENING", TextSize = 15, ZIndex = 20, AnchorPoint = Vector2.new(0.5, 0), Size = udim2FromOffset(600, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v39})
            v21.title = ui.new("TextLabel", {Name = "Title", Text = "", TextSize = 34, ZIndex = 20, AnchorPoint = Vector2.new(0.5, 0), Size = udim2FromOffset(900, 40), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v39})
            ui.TextStroke(colors.Void, 1.5, 0.5).Parent = v21.title
            v21.keysPill = ui.new("Frame", {Name = "TicketsPill", AnchorPoint = Vector2.new(1, 0), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 42), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.2, ZIndex = 20, ui.Corner(theme.Radius.Pill), ui.Stroke(SkinArt.TICKET_COLOR, 1, 0.55), (ui.Padding(0, 16, 0, 12)), Parent = v39})
            v21.keys = SkinArt.Amount("tickets", {Size = 22, ZIndex = 21, Parent = v21.keysPill})
            v21.keys.Frame.Size = UDim2.new(0, 0, 1, 0)
            v21.setKeys = ui.CountUp(v21.keys.Label, ui.FormatNumber, 0.8)
            v21.crateLight = ui.Image(ui.Assets.Icons.Glow, {Name = "CrateLight", ImageTransparency = 1, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(500, 500), Parent = v39})
            v21.crateHolder = ui.new("Frame", {Name = "CrateStage", Visible = false, ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(250, 250), Parent = v39})
            v21.crateScale = ui.CenterScale(v21.crateHolder, "Pop")
            v21.reel = ui.new("Frame", {Name = "Reel", Visible = false, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = UDim2.new(1, 0, 0, v37.reelH), Parent = v39})
            v21.band = ui.new("Frame", {Name = "Band", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, ZIndex = 5, (ui.Gradient(colors.Void, colors.Void, 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.16, 0.52), NumberSequenceKeypoint.new(0.5, 0.4), NumberSequenceKeypoint.new(0.84, 0.52), NumberSequenceKeypoint.new(1, 1)}))), Parent = v21.reel})
            v21.strip = ui.new("Frame", {Name = "Strip", ZIndex = 6, Size = UDim2.fromScale(1, 1), Parent = v21.reel})

            for v40, x in {0, 1} do
                local newUi = ui.new
                local v43 = {Name = "Fade" .. v40, AnchorPoint = Vector2.new(x, 0), Position = UDim2.fromScale(x, 0), Size = UDim2.new(0.18, 0, 1, 0), BackgroundColor3 = colors.Void, ZIndex = 9}
                local gradient = ui.Gradient
                local void = colors.Void
                local void2 = colors.Void
                local v47 = x ~= 0 and 180 or 0
                v43[1] = (gradient(void, void2, v47, NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(1, 1)})))
                v43.Parent = v21.reel
                newUi("Frame", v43)
            end

            v21.pointer = ui.new("Frame", {Name = "Centre", Visible = false, ZIndex = 11, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = udim2FromOffset(48, v37.reelH), Parent = v39})
            v21.seam = ui.new(
                "Frame",
                {Name = "Seam", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, 2, 1, -24), BackgroundColor3 = colors.Bone, BackgroundTransparency = 1, ZIndex = 11, ui.Corner(theme.Radius.Pill), (ui.Gradient(colors.Bone, colors.Bone, 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1)}))), Parent = v21.pointer}
            )
            v21.chevTop = ui.Icon("chevDown", v37.chev, colors.Bone, {ZIndex = 11, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, -2), Parent = v21.pointer})
            v21.chevBot = ui.Icon("chevUp", v37.chev, colors.Bone, {ZIndex = 11, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 2), Parent = v21.pointer})
            v21.chevScales = {}

            for _, v49 in {v21.chevTop, v21.chevBot} do
                for _, child in v49:GetChildren() do
                    if child:IsA("Frame") then
                        child.BackgroundTransparency = 1
                    end
                end

                local scaleObj = ui.GetScaleObj(v49, "Tick")
                table.insert(v21.chevScales, scaleObj)
            end

            v21.flash = ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, ZIndex = 12, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Text, Parent = v39})
            v21.ring = ui.Image(ui.Assets.Fx.Ring, {Name = "Ring", ImageTransparency = 1, ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(80, 80), Parent = v39})
            v21.fxLayer = ui.new("Frame", {Name = "Fx", ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = udim2FromOffset(0, 0), Parent = v39})
            local pool = Fx.Pool
            local fxLayer = v21.fxLayer
            local v55 = ui.Touch and 36 or 56
            v21.fx = pool(fxLayer, v55, 13)
            v21.reveal = ui.new("Frame", {Name = "Reveal", Visible = false, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 640), Parent = v39})
            v21.revGlow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(620, 460), Parent = v21.reveal})
            v21.revIcon = ui.new("Frame", {Name = "Icon", ZIndex = 15, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(460, 290), Parent = v21.reveal})
            v21.revIconScale = ui.CenterScale(v21.revIcon, "Pop")
            v21.banner = ui.new("Frame", {Name = "Banner", AnchorPoint = Vector2.new(0.5, 0.5), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 34), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 16, ui.Corner(8), (ui.Padding(0, 20, 0, 20)), Parent = v21.reveal})
            v21.bannerGrad = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0)
            v21.bannerGrad.Parent = v21.banner
            v21.bannerStroke = ui.Stroke(colors.Void, 1, 0.5)
            v21.bannerStroke.Parent = v21.banner
            v21.bannerText = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 20, ZIndex = 16, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = v21.banner})
            v21.name = ui.new("TextLabel", {Name = "SkinName", AutoLocalize = false, Text = "", TextSize = 66, ZIndex = 16, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 70), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v21.reveal})
            ui.TextStroke(colors.Void, 2, 0.4).Parent = v21.name
            v21.sub = ui.new("TextLabel", {Name = "Sub", AutoLocalize = false, Text = "", TextSize = 18, ZIndex = 16, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v21.reveal})
            ui.TextStroke(colors.Void, 1, 0.6).Parent = v21.sub
            v21.status = ui.new("Frame", {Name = "Status", AnchorPoint = Vector2.new(0.5, 0.5), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 32), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.1, ZIndex = 16, ui.Corner(theme.Radius.Pill), ui.Padding(0, 14, 0, 14), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v21.reveal})
            v21.statusStroke = ui.Stroke(colors.Success, 1.5, 0.3)
            v21.statusStroke.Parent = v21.status
            v21.statusText = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 16, LayoutOrder = 1, ZIndex = 16, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = v21.status})
            v21.statusTickets = SkinArt.Amount("tickets", {Size = 16, LayoutOrder = 2, ZIndex = 16, Parent = v21.status})
            v21.buttons = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 62), ZIndex = 16, (ui.List(Enum.FillDirection.Horizontal, 14, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v21.reveal})
            v21.equipCheck = ui.Icon("check", 20, colors.TextDim, {LayoutOrder = 0, ZIndex = 18})
            v21.equipCheck.Visible = false
            v21.equip = ui.Button({Name = "Equip", Text = "EQUIP", TextSize = 22, Style = "Primary", LayoutOrder = 1, ZIndex = 17, Sound = false, Size = udim2FromOffset(220, 62), Icon = v21.equipCheck, Parent = v21.buttons})
            v21.again = ui.Button({Name = "Again", Text = "OPEN AGAIN", TextSize = 22, Style = "Success", LayoutOrder = 2, ZIndex = 17, Sound = false, Size = udim2FromOffset(270, 62), Parent = v21.buttons})
            v21.againKeys = SkinArt.Amount("tickets", {Size = 20, ZIndex = 18, Parent = v21.again.Content})
            v21.againKeys.Frame.LayoutOrder = 2
            v21.done = ui.Button({Name = "Done", Text = "DONE", TextSize = 22, Style = "Dark", LayoutOrder = 3, ZIndex = 17, Sound = "Close", Size = udim2FromOffset(180, 62), Parent = v21.buttons})
            v21.skip = ui.new("TextButton", {Name = "Skip", AnchorPoint = Vector2.new(1, 1), Size = udim2FromOffset(132, 46), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.15, Text = "", ZIndex = 20, ui.Corner(theme.Radius.Pill), ui.Stroke(colors.Stroke, 1, 0.8), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v39})
            ui.new("TextLabel", {Name = "Text", Text = "SKIP", TextSize = 18, LayoutOrder = 1, ZIndex = 20, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = v21.skip})
            ui.Icon("chevRight", 16, colors.TextDim, {LayoutOrder = 2, ZIndex = 20, Parent = v21.skip})
            ui.KeyCap("SPACE", {Height = 22, TextSize = 11, LayoutOrder = 3, ZIndex = 20, Gamepad = Enum.KeyCode.ButtonA, Parent = v21.skip})
            v21.skip.Selectable = false
        end

        local v56 = {}
        local v57 = {}
        local count2 = 0
        local random = Random.new()

        local function iconOpts(skin)
            --[[
              name: iconOpts
              line: 333
            ]]
            return {outline = false, glow = false, skin = skin}
        end

        local function takeIcon(skin)
            --[[
              name: takeIcon
              line: 338
              upvalues:
                data (copy, index: 1)
                v57 (copy, index: 2)
                weaponIcon (copy, index: 3)
                ui (copy, index: 4)
                count2 (ref,  index: 5)
            ]]
            local v65 = if const v64 = data.Get(skin) then v64.weapon else nil
            local v66 = v57[skin]

            if v66 and 0 < #v66 then
                local removedValue = table.remove(v66)
                local fallback = removedValue:FindFirstChild("Fallback")

                if fallback
                    and v65
                    and weaponIcon.IsFetched(v65, skin)
                    and not removedValue:FindFirstChild("WeaponIcon")
                then
                    weaponIcon.Set(removedValue, v65, {outline = false, glow = false, skin = skin})

                    if removedValue:FindFirstChild("WeaponIcon") then
                        fallback:Destroy()
                    end
                end

                return removedValue
            end

            local parent = ui.new("Frame", {Name = "Icon", ZIndex = 7, Size = UDim2.fromScale(1, 1)})
            count2 += 1

            if v65 and not weaponIcon.IsFetched(v65, skin) then
                local ui2 = ui.new("Frame", {Name = "Fallback", ZIndex = 7, Size = UDim2.fromScale(1, 1), Parent = parent})
                weaponIcon.Set(ui2, v65, {noModel = true})

                task.spawn(
                    function()
                        --[[
                          line: 359
                          upvalues:
                            weaponIcon (copy, index: 1)
                            v65 (copy, index: 2)
                            skin (copy, index: 3)
                            ui2 (copy, index: 4)
                            parent (copy, index: 5)
                        ]]
                        weaponIcon.Preload(v65, skin, 8)
                        task.wait()

                        if ui2.Parent and parent:FindFirstChild("WeaponIcon") then
                            ui2:Destroy()
                        end
                    end
                )
            end

            weaponIcon.Set(parent, v65, {outline = false, glow = false, skin = skin})

            return parent
        end

        local function giveIcon(key, a73)
            --[[
              name: giveIcon
              line: 370
              upvalues:
                v57 (copy, index: 1)
            ]]
            a73.Parent = nil
            v57[key] = v57[key] or {}
            table.insert(v57[key], a73)
        end

        local function prebuild(key)
            --[[
              name: prebuild
              line: 376
              upvalues:
                v57 (copy, index: 1)
                takeIcon (copy, index: 2)
            ]]
            local v76 = v57[key]

            if not v76 or #v76 == 0 then
                local v77 = takeIcon(key)
                v77.Parent = nil
                v57[key] = v57[key] or {}
                table.insert(v57[key], v77)
            end
        end

        local function makeSlot(a79)
            --[[
              name: makeSlot
              line: 383
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                colors (copy, index: 3)
                v21 (copy, index: 4)
                fonts (copy, index: 5)
            ]]
            local colors2
            local ui2 = ui.new("Frame", {Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(a79.cardW, a79.cardH), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 6, ui.Corner(12), (ui.Gradient(colors.PanelHi, colors.PanelLo, 90)), Parent = v21.strip})
            local stroke = ui.Stroke(colors.Stroke, 1, 0.9)
            stroke.Parent = ui2
            local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromScale(0.98, 0.8), ScaleType = Enum.ScaleType.Stretch, Parent = ui2})
            local iconHolder = ui.new("Frame", {Name = "IconSlot", ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 10), Size = UDim2.new(1, -16, 1, -(a79.cardText + 12)), Parent = ui2})
            local newUi = ui.new
            local v86 = {Name = "SkinName", AutoLocalize = false, Text = "", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 1)}
            local newUDim2 = UDim2.new
            local strip = a79.strip
            local v89 = ui.Compact and 21 or 26
            v86.Position = newUDim2(0.5, 0, 1, -(strip + v89))
            v86.Size = UDim2.new(1, -16, 0, a79.cardName + 4)
            v86.FontFace = fonts.Heavy
            v86.TextSize = a79.cardName
            v86.TextColor3 = colors.Text
            v86.TextTruncate = Enum.TextTruncate.AtEnd
            v86.Parent = ui2
            local name = newUi("TextLabel", v86)
            local newUi2 = ui.new
            local v92 = {Name = "Weapon", Text = "", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 1)}
            local newUDim22 = UDim2.new
            local strip2 = a79.strip

            if ui.Compact then
                colors2 = 7
                colors2 = colors
            else
                colors2 = 10
                colors2 = colors
            end

            v92.Position = newUDim22(0.5, 0, 1, -(strip2 + colors2))
            v92.Size = UDim2.new(1, -16, 0, a79.cardWeapon + 3)
            v92.FontFace = fonts.Bold
            v92.TextSize = a79.cardWeapon
            v92.TextColor3 = colors2.TextMuted
            v92.TextTruncate = Enum.TextTruncate.AtEnd
            v92.Parent = ui2
            local weapon = newUi2("TextLabel", v92)
            local barGlow = ui.Image(ui.Assets.Icons.Glow, {Name = "BarGlow", ImageTransparency = 0.75, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 10), Size = UDim2.new(1, 0, 0, 36), ScaleType = Enum.ScaleType.Stretch, Parent = ui2})
            local bar = ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, -24, 0, a79.strip), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 8, (ui.Corner(2)), Parent = ui2})
            local shade = ui.new("Frame", {Name = "Shade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors2.Void, BackgroundTransparency = 1, ZIndex = 10, (ui.Corner(12)), Parent = ui2})

            return {k = -1, glowA = 0.4, holder = ui2, scale = ui.CenterScale(ui2, "Focus"), stroke = stroke, glow = glow, iconHolder = iconHolder, bar = bar, barGlow = barGlow, name = name, weapon = weapon, shade = shade}
        end

        local v99 = {0.36, 0.42, 0.5, 0.56}

        local function paintSlot(a101, iconSkin)
            --[[
              name: paintSlot
              line: 450
              upvalues:
                data (copy, index: 1)
                v99 (copy, index: 2)
                colors (copy, index: 3)
                weaponInfo (copy, index: 4)
                v57 (copy, index: 5)
                takeIcon (copy, index: 6)
            ]]
            local imageTransparency
            local v104 = data.Get(iconSkin)
            local rarity = data.Rarity
            local v106 = not v104 and "common" or v104.rarity
            local v107 = rarity(v106)
            local clampedValue = math.clamp(v107.rank, 1, 4)
            a101.glowA = v99[clampedValue]
            a101.glow.ImageColor3 = v107.color
            a101.bar.BackgroundColor3 = v107.color
            a101.barGlow.ImageColor3 = v107.color
            local barGlow = a101.barGlow

            if not (3 <= clampedValue) then
                imageTransparency = 0.74
            else
                imageTransparency = 0.6
            end

            barGlow.ImageTransparency = imageTransparency
            a101.stroke.Color = if 3 <= clampedValue then v107.color else colors.Stroke
            a101.stroke.Transparency = not (3 <= clampedValue) and 0.9 or 0.72
            a101.stroke.Thickness = 1
            a101.name.Text = not v104 and "" or string.upper(v104.name)
            a101.weapon.Text = not v104 and "" or string.upper(weaponInfo.Name(v104.weapon))

            if a101.icon and a101.iconSkin then
                local iconSkin2 = a101.iconSkin
                local icon = a101.icon
                icon.Parent = nil
                v57[iconSkin2] = v57[iconSkin2] or {}
                table.insert(v57[iconSkin2], icon)
            end

            a101.icon = takeIcon(iconSkin)
            a101.iconSkin = iconSkin
            a101.icon.Parent = a101.iconHolder
        end

        local function clearSlots()
            --[[
              name: clearSlots
              line: 472
              upvalues:
                v56 (copy, index: 1)
                v57 (copy, index: 2)
            ]]
            for _, v114 in v56 do
                if v114.icon and v114.iconSkin then
                    local iconSkin = v114.iconSkin
                    local icon = v114.icon
                    icon.Parent = nil
                    v57[iconSkin] = v57[iconSkin] or {}
                    table.insert(v57[iconSkin], icon)
                end

                v114.holder:Destroy()
            end

            table.clear(v56)
        end

        local function rarityOf(a118)
            --[[
              name: rarityOf
              line: 483
              upvalues:
                data (copy, index: 1)
            ]]
            return if const v119 = data.Get(a118) then v119.rarity else "common"
        end

        local function makeItems(crateId, skin)
            --[[
              name: makeItems
              line: 487
              upvalues:
                random (copy, index: 1)
                ReelItems (copy, index: 2)
                data (copy, index: 3)
                rarityOf (copy, index: 4)
            ]]
            local random2 = Random.new(random:NextInteger(1, 1073741824))
            return ReelItems.Make(
                data.Odds(crateId),
                rarityOf,
                skin,
                -13,
                64,
                48,
                function()
                    --[[
                      line: 489
                      upvalues:
                        random2 (copy, index: 1)
                    ]]
                    return random2:NextNumber()
                end
            )
        end

        local function distinct(items)
            --[[
              name: distinct
              line: 493
            ]]
            local v126 = {}
            local v127 = {}

            for itemKey = -13, 64 do
                local item = items[itemKey]

                if item and not v126[item] then
                    v126[item] = true
                    table.insert(v127, item)
                end
            end

            return v127
        end

        local function quartOut(a131)
            --[[
              name: quartOut
              line: 506
            ]]
            return 1 - ((1 - a131) ^ 4)
        end

        local function backOut(a133)
            --[[
              name: backOut
              line: 509
            ]]
            return (((a133 - 1) ^ 3) * 2.4) + 1 + (((a133 - 1) ^ 2) * 1.4)
        end

        local function reelX(a135)
            --[[
              name: reelX
              line: 516
              upvalues:
                v22 (ref, index: 1)
            ]]
            local stride = v22.stride
            local seg = v22.seg

            if a135 < seg.at + seg.dur then
                local clampedValue = math.clamp((a135 - seg.at) / seg.dur, 0, 1)
                return seg.from + ((seg.to - seg.from) * (1 - ((1 - clampedValue) ^ 4))), "spin"
            end

            local v139 = seg.at + seg.dur

            if a135 < v139 + 0.42 then
                local v140 = (a135 - v139) / 0.42
                return seg.to + (((48 * stride) - seg.to) * ((((function(...) return (...) ^ 3 end)(((v140 - 1)))) * 2.4) + 1 + (((function(...) return (...) ^ 2 end)(((v140 - 1)))) * 1.4))), "settle"
            end

            return 48 * stride, "done"
        end

        local function layout()
            --[[
              name: layout
              line: 531
              upvalues:
                M (copy, index: 1)
                ui (copy, index: 2)
                v21 (copy, index: 3)
                v22 (ref,  index: 4)
                udim2FromOffset (copy, index: 5)
            ]]
            local v142
            local v143 = M()
            local v144 = ui.CanvasSize()
            local v145 = ui.TopInset()
            v21.kicker.Position = UDim2.new(0.5, 0, 0, v145 + 6)
            v21.title.Position = UDim2.new(0.5, 0, 0, v145 + 26)
            v21.title.TextSize = v143.title
            local keysPill = v21.keysPill
            local newUDim2 = UDim2.new
            local v148 = ui.Touch and 56 or 24
            keysPill.Position = newUDim2(1, -v148, 0, v145 + 8)
            v21.reel.Size = UDim2.new(1, 0, 0, v143.reelH)

            if not v22 or not v22.sweepAt then
                v21.reel.Position = UDim2.new(0.5, 0, 0.5, 6)
            end

            v21.pointer.Size = udim2FromOffset(48, v143.reelH)
            v21.tint.Size = UDim2.new(1.3, 0, 0, v143.reelH * 2.4)
            v21.crateHolder.Size = udim2FromOffset(v143.crate, v143.crate)
            local skip = v21.skip
            local newUDim22 = UDim2.new
            local v151 = ui.Touch and 56 or 28
            local v152 = -v151
            local v153 = ui.Compact and 18 or 28
            skip.Position = newUDim22(1, v152, 1, -v153)
            local v154 = (((((v143.iconH + 34) + 10) + v143.name + v143.sub) + 18) + 32) + 22 + v143.btnH
            local v155 = v145 + 26 + v143.title + 6
            local v156 = v144.Y - v155
            local v157 = ui.Compact and 8 or 16
            local v158 = v156 - v157
            local scale = math.min(1, v158 / v154)
            v21.reveal.Size = udim2FromOffset(math.min(v144.X - 24, 1000), v154)
            v21.reveal.Position = UDim2.new(0.5, 0, 0, v155 + (v158 / 2))
            ui.GetScaleObj(v21.reveal, "Fit").Scale = scale
            local v160 = 0
            v21.revIcon.Size = udim2FromOffset(v143.iconW, v143.iconH)
            v21.revIcon.Position = UDim2.new(0.5, 0, 0, v160 + (v143.iconH / 2))
            v21.revGlow.Size = udim2FromOffset(v143.iconW * 1.35, v143.iconH * 1.6)
            v21.revGlow.Position = v21.revIcon.Position
            local v161 = v160 + (v143.iconH + 4)
            local banner = v21.banner

            if ui.Compact then
                v142 = 30
            else
                v142 = 34
            end

            banner.Size = udim2FromOffset(0, v142)
            v21.banner.Position = UDim2.new(0.5, 0, 0, v161 + 17)
            v21.bannerText.TextSize = ui.Compact and 17 or 20
            local v163 = v161 + 44
            v21.name.Size = UDim2.new(1, 0, 0, v143.name)
            v21.name.TextSize = v143.name
            v21.name.Position = UDim2.new(0.5, 0, 0, v163 + (v143.name / 2))
            local v164 = v163 + v143.name
            v21.sub.TextSize = v143.sub
            v21.sub.Position = UDim2.new(0.5, 0, 0, (v164 + (v143.sub / 2)) + 2)
            local v165 = v164 + (v143.sub + 18)
            v21.status.Position = UDim2.new(0.5, 0, 0, v165 + 16)
            v161 = v165 + 54
            v21.buttons.Size = UDim2.new(1, 0, 0, v143.btnH)
            v21.buttons.Position = UDim2.new(0.5, 0, 0, v161 + (v143.btnH / 2))
            v21.buttons:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, v143.btnGap)
            local instance = v21.equip.Instance
            local v167 = ui.Compact and 190 or 220
            instance.Size = udim2FromOffset(v167, v143.btnH)
            local instance2 = v21.again.Instance
            local v169 = ui.Compact and 250 or 280
            instance2.Size = udim2FromOffset(v169, v143.btnH)
            local instance3 = v21.done.Instance
            local v171 = ui.Compact and 160 or 180
            instance3.Size = udim2FromOffset(v171, v143.btnH)

            for _, v173 in {v21.equip, v21.again, v21.done} do
                v173.Label.TextSize = ui.Compact and 20 or 22
            end
        end

        local function onRender(deltaTime: number)
            --[[
              name: onRender
              line: 587
              upvalues:
                v22 (ref,  index: 1)
                v21 (copy, index: 2)
                reelX (copy, index: 3)
                ui (copy, index: 4)
                v56 (copy, index: 5)
                paintSlot (copy, index: 6)
                a10 (copy, index: 7)
            ]]
            if not v22 then
                return
            end

            local timestamp = os.clock()
            local rays = v21.rays
            rays.Rotation += (deltaTime * 9)
            local rays2 = v21.rays2
            rays2.Rotation -= (deltaTime * 5)

            if v22.shakeAt then
                local clampedValue = math.clamp((timestamp - v22.shakeAt) / 0.5, 0, 1)
                local v180 = (clampedValue * 0.75) * clampedValue + 0.25
                local v181 = v22
                v181.shakePh += (((deltaTime * ((clampedValue * 20) + 14)) * math.pi) * 2)
                local shakePh = v22.shakePh
                v21.crateHolder.Rotation = (math.sin(shakePh) * 7) * v180
                v21.crateHolder.Position = UDim2.new(0.5, (math.sin((shakePh * 1.37) + 0.6) * 5) * v180, 0.5, (math.cos(shakePh * 1.13) * 3) * v180)
                v21.crateScale.Scale = (clampedValue * 0.06) + 1 + ((math.sin(shakePh * 0.5) * 0.012) * v180)
            end

            if v22.tickAt then
                local v183 = math.max(0, 1 - ((timestamp - v22.tickAt) / 0.14))

                for _, chevScale in v21.chevScales do
                    chevScale.Scale = (v183 * 0.22 * v183) + 1
                end
            end

            if v22.phase == "spin" or v22.phase == "landed" then
                local v186, v187 = reelX(timestamp - v22.spinAt)
                local stride = v22.stride
                local v189 = math.abs(v186 - v22.x) / math.max(deltaTime, 0.001) / stride
                local v190 = v22
                v190.speed += ((v189 - v22.speed) * math.min(1, deltaTime * 10))
                v22.x = v186
                local clampedValue = math.clamp((v22.speed - 2) / 12, 0, 1)
                local v192 = 0

                if v22.sweepAt then
                    local clampedValue2 = math.clamp((timestamp - v22.sweepAt) / 0.42, 0, 1)
                    v192 = v22.sweepFrom * (1 - clampedValue2) ^ 5
                    v21.reel.Position = UDim2.new(0.5, v192, 0.5, 6)

                    if 1 <= clampedValue2 then
                        v22.sweepAt = nil
                    end
                end

                local v194
                local v195 = v21.reel.AbsoluteSize.X / math.max(ui.Scale, 0.01) / 2
                local startIndex = math.floor(((v186 - v192) - v195) / stride) - 1
                local length = #v56
                local frozen = v22.frozen

                for v199 = startIndex, (startIndex + length) - 1 do
                    local v200 = v56[(v199 % length) + 1]

                    if v200.k ~= v199 then
                        v200.k = v199
                        local item = v22.items[v199] or v22.items[math.clamp(v199, -13, 64)]
                        paintSlot(v200, item)
                    end

                    local v202 = v199 * stride - v186
                    v200.holder.Position = UDim2.new(0.5, v202, 0.5, 0)

                    if not frozen then
                        local v203
                        local v204 = math.abs(v202 + v192) / stride

                        if not (3.2 <= v204) then
                            v203 = math.cos((math.pi * v204) / 3.2) * 0.5 + 0.5
                        else
                            v203 = 0
                        end

                        v200.scale.Scale = (v203 * 0.22) + 0.9
                        v200.shade.BackgroundTransparency = 1 - (((clampedValue * 0.16) + 0.6) * (1 - v203))
                        v200.glow.ImageTransparency = 1 - (v200.glowA * ((v203 * 0.75) + 0.25))
                    end
                end

                if not frozen then
                    local v205 = (v187 ~= "spin" or not (v22.speed < 3)) and v187 ~= "settle" and 1 or 0.75
                    local backgroundTransparency = v21.seam.BackgroundTransparency
                    v21.seam.BackgroundTransparency = backgroundTransparency + ((v205 - backgroundTransparency) * math.min(1, deltaTime * 5))
                end

                local lastIdx = math.floor((v186 + (stride / 2)) / stride)

                if lastIdx ~= v22.lastIdx then
                    v22.lastIdx = lastIdx
                    local v208 = math.abs(v186 - v22.lastTickX) / math.max(timestamp - v22.lastTickAt, 0.001)
                    v194 = v22
                    v22.lastTickX = v186
                    v194.lastTickAt = timestamp
                    a10.Sounds.Play("Tick", {volume = 0.9, pitch = math.clamp(v208 / (stride * 40), 0, 0.25) + 0.94})
                    v22.tickAt = timestamp
                end

                if v187 == "done" and v22.phase == "spin" then
                    v22.phase = "landed"
                    v22.frozen = true
                    task.spawn(v22.onLanded)
                end
            end
        end

        local v209 = nil

        local function bindKeys()
            --[[
              name: bindKeys
              line: 678
              upvalues:
                contextActionService (copy, index: 1)
                v22 (ref,  index: 2)
                crateOpen (copy, index: 3)
                v209 (ref,  index: 4)
            ]]
            contextActionService:BindActionAtPriority(
                "TR_CrateOpenKeys",
                function(actionName: string, inputState: Enum.UserInputState, inputObject: InputObject)
                    --[[
                      line: 680
                      upvalues:
                        v22 (ref,  index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    if inputState ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass
                    end

                    if not v22 or v22.phase ~= "spin" then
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

            v209 = function()
                --[[
                  line: 690
                  upvalues:
                    contextActionService (copy, index: 1)
                ]]
                contextActionService:UnbindAction("TR_CrateOpenKeys")
            end
        end

        local function paintButtons()
            --[[
              name: paintButtons
              line: 696
              upvalues:
                v22 (ref,  index: 1)
                data (copy, index: 2)
                skins (copy, index: 3)
                v21 (copy, index: 4)
                a10 (copy, index: 5)
            ]]
            if not v22 then
                return
            end

            local v215 = data.Get(v22.result.skin)
            local v216 = skins.CratePrice(v22.crateId)
            local visible = v215 ~= nil and skins.Equipped(v215.weapon) == v215.id
            local equip = v21.equip
            local text = visible and "EQUIPPED" or "EQUIP"
            equip:SetText(text)
            v21.equipCheck.Visible = visible
            local equip2 = v21.equip
            local enabled = not visible and not v22.busy
            equip2:SetEnabled(enabled)
            v21.againKeys.Set(v216)
            local v222 = v216 <= skins.Tickets()
            local v223 = v22.queue and 0 < #v22.queue
            local v224 = skins.FreeOpens(v22.crateId)
            local v225 = 0 < v224
            local instance = v21.again.Instance
            local visible2 = v223 or v225 or not data.RobuxOnly(v22.crateId)
            instance.Visible = visible2

            if v225 and not v223 then
                v21.again:SetText(string.format("OPEN AGAIN  ·  %d FREE", v224))
                v21.again:SetStyle("Success")
                v21.againKeys.Frame.Visible = false
            elseif v223 then
                v21.again:SetText(string.format("NEXT  %d / %d", (v22.queueTotal - #v22.queue) + 1, v22.queueTotal))
                v21.again:SetStyle("Success")
                v21.againKeys.Frame.Visible = false
            elseif v222 then
                v21.again:SetText("OPEN AGAIN")
                v21.again:SetStyle("Success")
                v21.againKeys.Frame.Visible = true
            elseif a10.MenuManager.Has("Quests") then
                v21.again:SetText("GET TICKETS")
                v21.again:SetStyle("Primary")
                v21.againKeys.Frame.Visible = false
            else
                v21.again:SetText("OPEN AGAIN")
                v21.again:SetStyle("Dark")
                v21.againKeys.Frame.Visible = true
            end

            v21.again:SetEnabled(not v22.busy)
        end

        local function revealOrbs(a229, a230)
            --[[
              name: revealOrbs
              line: 740
              upvalues:
                count (ref,  index: 1)
                v22 (ref,  index: 2)
                v21 (copy, index: 3)
                ui (copy, index: 4)
                theme (copy, index: 5)
            ]]
            local rank = a230.rank

            task.delay(
                0.12,
                function()
                    --[[
                      line: 742
                      upvalues:
                        a229 (copy, index: 1)
                        count (ref,  index: 2)
                        v22 (ref,  index: 3)
                        v21 (copy, index: 4)
                        ui (copy, index: 5)
                        a230 (copy, index: 6)
                        theme (copy, index: 7)
                        rank (copy, index: 8)
                    ]]
                    if a229 ~= count or not v22 or not v21.reveal.Visible then
                        return
                    end

                    local v232 = math.max(ui.Scale, 0.01)
                    local at = (v21.revIcon.AbsolutePosition + (v21.revIcon.AbsoluteSize / 2) - v21.fxLayer.AbsolutePosition) / v232
                    local box = v21.revIcon.AbsoluteSize / v232 * Vector2.new(0.7, 0.5)
                    local colors = {a230.color, theme.Lighten(a230.color, 0.25)}
                    v21.fx:Burst(({4, 7, 10, 14})[rank] or 6, {kind = "orb", mode = "box", speed = 70, drag = 1.2, grav = -60, size = 20, lifeMin = 1.2, lifeMax = 2, base = 0.2, at = at, box = box, colors = colors})

                    if 3 <= rank then
                        local v236 = v22
                        local fx = v21.fx
                        local v238 = not (4 <= rank) and 4 or 7
                        v236.emitStop = fx:Emit(v238, {kind = "orb", mode = "box", speed = 30, drag = 0.8, grav = -70, size = 16, lifeMin = 1.6, lifeMax = 2.6, base = 0.3, at = at + Vector2.new(0, box.Y * 0.3), box = box, colors = colors})
                    end
                end
            )
        end

        local function showReveal(a240: number)
            --[[
              name: showReveal
              line: 757
              upvalues:
                v22 (ref,  index: 1)
                data (copy, index: 2)
                ui (copy, index: 3)
                v21 (copy, index: 4)
                setLines (copy, index: 5)
                count (ref,  index: 6)
                weaponIcon (copy, index: 7)
                theme (copy, index: 8)
                colors (copy, index: 9)
                SkinArt (copy, index: 10)
                a10 (copy, index: 11)
                weaponInfo (copy, index: 12)
                paintButtons (copy, index: 13)
                guiService (copy, index: 14)
            ]]
            local imageTransparency
            local imageTransparency2
            local result = v22.result
            local v244 = data.Get(result.skin)
            local rarity = data.Rarity
            local rarity2 = result.rarity or v244 and v244.rarity or "common"
            local v247 = rarity(rarity2)
            ui.Tween(v21.reel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0.5, 0, 0.5, 66)})
            ui.FadeOut(v21.reel, TweenInfo.new(0.25))
            setLines(v21.chevTop, 1, TweenInfo.new(0.2))
            setLines(v21.chevBot, 1, TweenInfo.new(0.2))
            v21.skip.Visible = false
            task.wait(0.22)

            if a240 ~= count then
                return
            end

            v21.reel.Visible = false
            v21.pointer.Visible = false
            v21.rays.ImageColor3 = v247.color
            v21.rays2.ImageColor3 = v247.color
            local tween = ui.Tween
            local rays = v21.rays
            local tweenInfo = TweenInfo.new(0.6)
            local v251 = {}

            if not (3 <= v247.rank) then
                imageTransparency = 0.78
            else
                imageTransparency = 0.6
            end

            v251.ImageTransparency = imageTransparency
            tween(rays, tweenInfo, v251)
            local tween2 = ui.Tween
            local rays2 = v21.rays2
            local tweenInfo2 = TweenInfo.new(0.6)
            local v255 = {}

            if not (3 <= v247.rank) then
                imageTransparency2 = 0.86
            else
                imageTransparency2 = 0.62
            end

            v255.ImageTransparency = imageTransparency2
            tween2(rays2, tweenInfo2, v255)
            v21.tint.ImageColor3 = v247.color
            local v256 = {ImageTransparency = 0.82}
            ui.Tween(v21.tint, TweenInfo.new(0.5), v256)
            v21.revGlow.ImageColor3 = v247.color
            v21.revGlow.ImageTransparency = not (3 <= v247.rank) and 0.5 or 0.4
            v21.reveal.Visible = true
            ui.Unfade(v21.reveal)
            ui.ResetFade(v21.reveal)
            local set = weaponIcon.Set
            local revIcon = v21.revIcon
            local v259 = if v244 then v244.weapon else nil
            set(revIcon, v259, {spin = true, glow = false, outline = true, outlineScale = 1.03, outlineTransparency = 0.35, skin = result.skin, outlineColor = v247.color:Lerp(Color3.new(1, 1, 1), 0.35)})
            v21.revIconScale.Scale = 0.55
            ui.Tween(v21.revIconScale, theme.Tween.Slam, {Scale = 1})
            v21.bannerGrad.Color = ColorSequence.new(theme.Lighten(v247.color, 0.12), v247.color:Lerp(colors.Void, 0.18))
            v21.bannerText.Text = v247.name
            v21.bannerText.TextColor3 = SkinArt.TextOn(v247.color)
            ui.Pop(v21.banner, 1.6, theme.Tween.Slam)
            v21.name.Text = not v244 and "?" or string.upper(v244.name)
            v21.name.TextColor3 = colors.Text
            v21.sub.Text = not v244 and ""
                or a10.Loc.T(string.upper(weaponInfo.Name(v244.weapon)) .. " SKIN")
            ui.Enter(v21.name, Vector2.new(0, 18), 0.08)
            ui.Enter(v21.sub, Vector2.new(0, 12), 0.14)

            if result.duplicate then
                local text
                local v261 = math.max(0, (math.floor((tonumber(result.refund) or 0))))
                local statusText = v21.statusText

                if not (0 < v261) then
                    text = "DUPLICATE"
                else
                    text = "DUPLICATE  ·  +" .. tostring(v261)
                end

                statusText.Text = text
                v21.statusText.TextColor3 = SkinArt.TICKET_COLOR
                v21.statusStroke.Color = SkinArt.TICKET_COLOR
                v21.statusTickets.Frame.Visible = 0 < v261
                v21.statusTickets.Label.Visible = false
            else
                v21.statusText.Text = "NEW!"
                v21.statusText.TextColor3 = theme.Lighten(colors.Success, 0.15)
                v21.statusStroke.Color = colors.Success
                v21.statusTickets.Frame.Visible = false
            end

            task.delay(
                0.3,
                function()
                    --[[
                      line: 823
                      upvalues:
                        a240 (copy, index: 1)
                        count (ref,  index: 2)
                        v21 (copy, index: 3)
                        ui (copy, index: 4)
                        theme (copy, index: 5)
                    ]]
                    if a240 == count then
                        v21.status.Visible = true
                        ui.Pop(v21.status, 0.6, theme.Tween.Slam)
                    end
                end
            )

            v21.status.Visible = false
            paintButtons()

            for v263, v264 in {v21.equip, v21.again, v21.done} do
                ui.Enter(v264.Instance, Vector2.new(0, 22), 0.2 + (v263 * 0.05))
            end

            if ui.Gamepad then
                task.delay(
                    0.3,
                    function()
                        --[[
                          line: 835
                          upvalues:
                            a240 (copy, index: 1)
                            count (ref,  index: 2)
                            v22 (ref,  index: 3)
                            guiService (copy, index: 4)
                            v21 (copy, index: 5)
                        ]]
                        if a240 == count and v22 then
                            local instance

                            if v21.equip.Enabled then
                                instance = v21.equip.Instance
                            else
                                instance = if v21.again.Instance.Visible then v21.again.Instance else v21.done.Instance
                            end

                            guiService.SelectedObject = instance
                        end
                    end
                )
            end

            local rank = v247.rank

            task.delay(
                0.12,
                function()
                    --[[
                      line: 742
                      upvalues:
                        a240 (copy, index: 1)
                        count (ref,  index: 2)
                        v22 (ref,  index: 3)
                        v21 (copy, index: 4)
                        ui (copy, index: 5)
                        v247 (copy, index: 6)
                        theme (copy, index: 7)
                        rank (copy, index: 8)
                    ]]
                    if a240 ~= count or not v22 or not v21.reveal.Visible then
                        return
                    end

                    local v267 = math.max(ui.Scale, 0.01)
                    local at = (v21.revIcon.AbsolutePosition + (v21.revIcon.AbsoluteSize / 2) - v21.fxLayer.AbsolutePosition) / v267
                    local box = v21.revIcon.AbsoluteSize / v267 * Vector2.new(0.7, 0.5)
                    local colors = {v247.color, theme.Lighten(v247.color, 0.25)}
                    v21.fx:Burst(({4, 7, 10, 14})[rank] or 6, {kind = "orb", mode = "box", speed = 70, drag = 1.2, grav = -60, size = 20, lifeMin = 1.2, lifeMax = 2, base = 0.2, at = at, box = box, colors = colors})

                    if 3 <= rank then
                        local v271 = v22
                        local fx = v21.fx
                        local v273 = not (4 <= rank) and 4 or 7
                        v271.emitStop = fx:Emit(v273, {kind = "orb", mode = "box", speed = 30, drag = 0.8, grav = -70, size = 16, lifeMin = 1.6, lifeMax = 2.6, base = 0.3, at = at + Vector2.new(0, box.Y * 0.3), box = box, colors = colors})
                    end
                end
            )

            v22.phase = "reveal"
        end

        local function landing(a275: number)
            --[[
              name: landing
              line: 846
              upvalues:
                v22 (ref,  index: 1)
                data (copy, index: 2)
                M (copy, index: 3)
                skins (copy, index: 4)
                v21 (copy, index: 5)
                v56 (copy, index: 6)
                ui (copy, index: 7)
                theme (copy, index: 8)
                udim2FromOffset (copy, index: 9)
                a10 (copy, index: 10)
                count (ref,  index: 11)
                showReveal (copy, index: 12)
            ]]
            local v276
            local result = v22.result
            local v278 = data.Get(result.skin)
            local rarity = data.Rarity
            local rarity2 = result.rarity or v278 and v278.rarity or "common"
            local v281 = rarity(rarity2)
            local clampedValue = math.clamp(v281.rank, 1, 4)
            local v283 = M()
            skins.HoldTickets(nil)
            local keysShown = v22.keysShown
            local v285 = skins.Tickets()

            if type(result.tickets) == "number" then
                v285 = result.tickets
            end

            v21.setKeys(keysShown, true)
            v21.setKeys(v285)
            v276 = nil

            for _, v287 in v56 do
                if v287.k == 48 then
                    v276 = v287
                else
                    ui.Tween(v287.shade, TweenInfo.new(0.35), {BackgroundTransparency = math.min(v287.shade.BackgroundTransparency, 0.42)})
                end
            end

            if v276 then
                v276.holder.ZIndex = 7
                v276.stroke.Color = v281.color
                v276.stroke.Thickness = 2
                local v288 = {Transparency = 0.2}
                ui.Tween(v276.stroke, TweenInfo.new(0.25), v288)
                local v289 = {BackgroundTransparency = 1}
                ui.Tween(v276.shade, TweenInfo.new(0.15), v289)
                ui.Tween(v276.glow, TweenInfo.new(0.3), {ImageTransparency = 1 - math.min(0.78, v276.glowA + 0.22)})
                ui.Tween(v276.scale, theme.Tween.Slam, {Scale = 1.2})
            end

            local v290 = {BackgroundTransparency = 1}
            ui.Tween(v21.seam, TweenInfo.new(0.2), v290)
            v21.flash.BackgroundColor3 = v281.color
            v21.flash.BackgroundTransparency = ({0.84, 0.78, 0.7, 0.62})[clampedValue] or 0.8
            local v291 = {BackgroundTransparency = 1}
            ui.Tween(v21.flash, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v291)
            v21.ring.ImageColor3 = v281.color
            v21.ring.Position = UDim2.new(0.5, 0, 0.5, 6)
            v21.ring.Size = udim2FromOffset(90, 90)
            v21.ring.ImageTransparency = 0.2
            local v292 = ({380, 480, 640, 820})[clampedValue] or 480
            ui.Tween(v21.ring, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(v292, v292)})
            local colors = {v281.color, theme.Lighten(v281.color, 0.25)}
            v21.fx:Burst(({8, 12, 18, 26})[clampedValue] or 10, {kind = "orb", mode = "box", drag = 1.8, grav = -50, lifeMin = 0.9, lifeMax = 1.6, base = 0.12, box = Vector2.new(v283.cardW * 1.1, v283.cardH * 0.9), speed = ({150, 180, 220, 260})[clampedValue]
                or 180, colors = colors, size = ({18, 20, 24, 26})[clampedValue] or 20})

            if 3 <= clampedValue then
                v21.rays.ImageColor3 = v281.color
                v21.rays.ImageTransparency = 0.5
                v21.rays2.ImageColor3 = v281.color
                v21.rays2.ImageTransparency = 0.6
                local fx = v21.fx
                local v295 = not (4 <= clampedValue) and 7 or 12
                local v296 = {kind = "orb", mode = "box", speed = 60, drag = 1, grav = -80, size = 14, lifeMin = 1.4, lifeMax = 2.2, base = 0.25, box = Vector2.new(v283.cardW * 1.6, v283.cardH * 0.7), colors = colors}
                fx:Burst(v295, v296)
            end

            if 4 <= clampedValue then
                ui.Shake(v21.reel, 12)
            end

            if not (4 <= clampedValue) then
                if clampedValue == 3 then
                    a10.Sounds.Play("Drop_Open_Golden")
                    a10.Sounds.Play("Reward")
                elseif clampedValue == 2 then
                    a10.Sounds.Play("Card_Reveal")
                    a10.Sounds.Play("Drop_Open_Burst")
                else
                    a10.Sounds.Play("Card_Reveal")
                end
            else
                a10.Sounds.Play("NewItem_Fanfare")
                a10.Sounds.Play("Drop_Open_Golden")
            end

            local taskWait = task.wait
            local v298 = not (3 <= clampedValue) and 0.75 or 0.95
            taskWait(v298)

            if a275 ~= count or not v22 then
                return
            end

            showReveal(a275)
        end

        local function resetReel()
            --[[
              name: resetReel
              line: 935
              upvalues:
                M (copy, index: 1)
                ui (copy, index: 2)
                v21 (copy, index: 3)
                clearSlots (copy, index: 4)
                v56 (copy, index: 5)
                makeSlot (copy, index: 6)
            ]]
            local v300 = M()
            ui.Unfade(v21.reel)
            clearSlots()
            v21.reel.Visible = true
            v21.strip.Size = UDim2.fromScale(1, 1)
            local v301 = ui.CanvasSize()

            for _ = 1, math.ceil(v301.X / (v300.cardW + v300.gap)) + 3 do
                table.insert(v56, (makeSlot(v300)))
            end

            ui.ResetFade(v21.reel)
        end

        local function startSpin(a304: number)
            --[[
              name: startSpin
              line: 952
              upvalues:
                M (copy, index: 1)
                v22 (ref,  index: 2)
                random (copy, index: 3)
                resetReel (copy, index: 4)
                ui (copy, index: 5)
                v21 (copy, index: 6)
                setLines (copy, index: 7)
                landing (copy, index: 8)
            ]]
            local v305 = M()
            local stride = v305.cardW + v305.gap
            v22.stride = stride
            local v307 = ((random:NextNumber() * 2) - 1) * v305.cardW * 0.36

            if math.abs(v307) < v305.cardW * 0.08 then
                local v308 = v305.cardW * 0.12
                local v309 = not (v307 < 0) and 1 or -1
                v307 = v308 * v309
            end

            local v310 = 3 * stride
            v22.seg = {at = 0, dur = 5.4, from = v310, to = (48 * stride) + v307}
            v22.lastIdx = 3
            v22.lastTickX, v22.lastTickAt = v310, os.clock()
            v22.x = v310
            v22.speed = 0
            v22.frozen = false
            resetReel()
            local v311 = ui.CanvasSize()
            v22.sweepFrom = v311.X * 0.5
            v22.sweepAt = os.clock()
            v21.reel.Position = UDim2.new(0.5, v22.sweepFrom, 0.5, 6)
            v21.band.BackgroundTransparency = 1
            local v312 = {BackgroundTransparency = 0}
            ui.Tween(v21.band, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v312)
            v21.pointer.Visible = true
            v21.seam.BackgroundTransparency = 1
            local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.18)
            setLines(v21.chevTop, 0.15, tweenInfo)
            setLines(v21.chevBot, 0.15, tweenInfo)
            v22.phase = "spin"
            v22.spinAt = os.clock()

            v22.onLanded = function()
                --[[
                  line: 982
                  upvalues:
                    landing (copy, index: 1)
                    a304 (copy, index: 2)
                ]]
                landing(a304)
            end

            v21.skip.Visible = true
        end

        local function intro(a315: number)
            --[[
              name: intro
              line: 988
              upvalues:
                data (copy, index: 1)
                v22 (ref,  index: 2)
                skins (copy, index: 3)
                M (copy, index: 4)
                v21 (copy, index: 5)
                ui (copy, index: 6)
                CrateModel (copy, index: 7)
                SkinArt (copy, index: 8)
                udim2FromOffset (copy, index: 9)
                a10 (copy, index: 10)
                count (ref,  index: 11)
                distinct (copy, index: 12)
                weaponIcon (copy, index: 13)
                v57 (copy, index: 14)
                takeIcon (copy, index: 15)
                startSpin (copy, index: 16)
            ]]
            local v316
            local v317
            local crate = data.Crate(v22.crateId)
            local accent = skins.CrateLook(v22.crateId).accent
            local v320 = M()

            for _, child in v21.crateHolder:GetChildren() do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end

            local v323 = nil
            local season = ui.Assets.Season
            local v325 = if crate then CrateModel.new(v21.crateHolder, crate.id, {zIndex = 8, color = accent}) else nil

            if v325 then
                v325:Show(true)
                v316 = v323
            elseif crate and crate.id == "tanqr" and (type(season) ~= "table" or (season.CrateTanqr or "") == "") then
                ui.Image(ui.Assets.Shop.TanqrCrate, {Name = "Crate", ZIndex = 8, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = v21.crateHolder})
                v316 = v323
            else
                v316 = SkinArt.Crate({ZIndex = 8, Crate = crate, Accent = accent, Size = v320.crate, Parent = v21.crateHolder})

                if v316 and v316.Glow then
                    v316.Glow.ImageTransparency = 1
                end
            end

            ui.ResetFade(v21.crateHolder)
            v21.crateHolder.Visible = true
            v21.crateHolder.Rotation = 0
            v21.crateHolder.Position = UDim2.fromScale(0.5, 0.5)
            v21.crateScale.Scale = 0.6
            ui.FadeIn(v21.crateHolder, TweenInfo.new(0.16))
            local v326 = {Scale = 1}
            ui.Tween(v21.crateScale, TweenInfo.new(0.33999999999999997, Enum.EasingStyle.Back, Enum.EasingDirection.Out), v326)
            v21.crateLight.ImageColor3 = accent
            v21.crateLight.Size = udim2FromOffset(v320.crate * 1.4, v320.crate * 1.4)
            v21.crateLight.ImageTransparency = 1
            ui.Tween(v21.crateLight, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 0.55, Size = udim2FromOffset(v320.crate * 2.3, v320.crate * 2.3)})
            a10.Sounds.Play("Drop_Rattle")
            task.wait(0.3)

            if a315 ~= count then
                return
            end

            if v325 then
                task.spawn(
                    function()
                        --[[
                          line: 1031
                          upvalues:
                            a315 (copy, index: 1)
                            count (ref,  index: 2)
                            v22 (ref,  index: 3)
                            v325 (copy, index: 4)
                        ]]
                        local v327 = 0.5

                        while a315 == count and v22 do
                            if v22.phase == "spin" then
                                break
                            end

                            if v325.Opened then
                                break
                            end

                            v325:Rattle(v327)
                            v327 = math.min(1.1, v327 + 0.2)
                            task.wait(0.17)
                        end
                    end
                )
            else
                v22.shakeAt = os.clock()
            end

            v22.shakePh = 0
            local v328 = {ImageTransparency = 0.32}
            ui.Tween(v21.crateLight, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), v328)
            local v329 = distinct(v22.items)
            local v330 = {}
            local timestamp = os.clock()

            while true do
                local count2 = 0
                v317 = true

                for _, skin in v329 do
                    if not v330[skin] then
                        if const v335 = data.Get(skin) then
                            local v336, v337, v338 = false, false, false

                            if weaponIcon.IsFetched(v335.weapon, skin) then
                                if not (count2 < 2) then
                                    v338 = true
                                elseif const v339 = v57[skin] then
                                    if #v339 ~= 0 then
                                        v337 = true
                                    else
                                        v336 = true
                                    end
                                else
                                    v336 = true
                                end
                            else
                                v338 = true
                            end

                            if v336 then
                                local v340 = takeIcon(skin)
                                v340.Parent = nil
                                v57[skin] = v57[skin] or {}
                                table.insert(v57[skin], v340)
                                v337 = true
                            end

                            if v337 then
                                v330[skin] = true
                                count2 += 1
                            end

                            if v338 then
                                v317 = false
                            end
                        else
                            v330[skin] = true
                        end
                    end
                end

                local v341, v342, v343, v344, v345 = false, false, false, false, false
                local elapsedTime = os.clock() - timestamp

                if v317 then
                    if 0.5 <= elapsedTime then
                        v343 = true
                    else
                        v341 = true
                    end
                else
                    v341 = true
                end

                if v341 then
                    if 1.2 <= elapsedTime then
                        v343 = true
                    else
                        task.wait()

                        if a315 ~= count then
                            v342 = true
                        elseif not v22 then
                            v342 = true
                        end
                    end
                end

                if v342 then
                    return
                end

                if v343 then
                    v22.shakeAt = nil
                    v21.crateHolder.Rotation = 0
                    v21.crateHolder.Position = UDim2.fromScale(0.5, 0.5)

                    if v316 and v316.SetOpen then
                        v316.SetOpen()
                    end

                    a10.Sounds.Play("Drop_Open")
                    v21.flash.BackgroundColor3 = accent
                    v21.flash.BackgroundTransparency = 0.62
                    local v347 = {BackgroundTransparency = 1}
                    ui.Tween(v21.flash, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v347)
                    v21.ring.ImageColor3 = accent
                    v21.ring.Position = UDim2.fromScale(0.5, 0.5)
                    v21.ring.Size = udim2FromOffset(v320.crate * 0.6, v320.crate * 0.6)
                    v21.ring.ImageTransparency = 0.35
                    ui.Tween(v21.ring, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(760, 760)})
                    ui.Tween(v21.crateLight, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(v320.crate * 3.8, v320.crate * 3.8)})

                    if v325 then
                        v325:Open()
                        task.wait(0.55)

                        if a315 ~= count then
                            v345 = true
                        elseif v22 then
                            v344 = true
                        else
                            v345 = true
                        end
                    else
                        v344 = true
                    end
                end

                if v344 then
                    local v348 = {Scale = 1.22}
                    ui.Tween(v21.crateScale, TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v348)
                    ui.Tween(v21.crateHolder, TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, -24)})
                    ui.FadeOut(v21.crateHolder, TweenInfo.new(0.22))

                    task.delay(
                        0.28,
                        function()
                            --[[
                              line: 1101
                              upvalues:
                                a315 (copy, index: 1)
                                count (ref,  index: 2)
                                v21 (copy, index: 3)
                                ui (copy, index: 4)
                                v325 (copy, index: 5)
                            ]]
                            if a315 == count then
                                v21.crateHolder.Visible = false
                                ui.Unfade(v21.crateHolder)
                            end

                            if v325 then
                                v325:Destroy()
                            end
                        end
                    )

                    startSpin(a315)

                    return
                end

                if v345 then
                    v325:Destroy()
                    return
                end
            end
        end

        local function finish(a350: boolean)
            --[[
              name: finish
              line: 1113
              upvalues:
                v22 (ref,  index: 1)
                count (ref,  index: 2)
                skins (copy, index: 3)
                renderSteppedConnection (ref,  index: 4)
                v209 (ref,  index: 5)
                v21 (copy, index: 6)
                guiService (copy, index: 7)
                ui (copy, index: 8)
                theme (copy, index: 9)
                weaponIcon (copy, index: 10)
                clearSlots (copy, index: 11)
                v57 (copy, index: 12)
            ]]
            if not v22 then
                return
            end

            count += 1
            local v351 = v22
            v22 = nil
            skins.HoldTickets(nil)

            if renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil
            end

            if v209 then
                v209()
                v209 = nil
            end

            v21.fx:Clear()
            v21.crateHolder.Visible = false
            local selectedObject = guiService.SelectedObject

            if selectedObject and selectedObject:IsDescendantOf(v21.sg) then
                guiService.SelectedObject = nil
            end

            ui.Tween(v21.dim, theme.Tween.Close, {BackgroundTransparency = 1})

            task.delay(
                0.13,
                function()
                    --[[
                      line: 1136
                      upvalues:
                        v22 (ref,  index: 1)
                        v21 (copy, index: 2)
                        weaponIcon (copy, index: 3)
                        clearSlots (copy, index: 4)
                        v57 (copy, index: 5)
                    ]]
                    if v22 == nil then
                        v21.sg.Enabled = false
                        v21.reveal.Visible = false
                        weaponIcon.Set(v21.revIcon, nil)
                        clearSlots()

                        for _, v354 in v57 do
                            for _, v356 in v354 do
                                v356:Destroy()
                            end
                        end

                        table.clear(v57)
                    end
                end
            )

            if v351.onClose then
                task.spawn(v351.onClose, a350)
            end
        end

        function crateOpen.Play(crateId, result, options)
            --[[
              name: Play
              line: 1158
              upvalues:
                data (copy, index: 1)
                v20 (ref,  index: 2)
                build (copy, index: 3)
                skins (copy, index: 4)
                v22 (ref,  index: 5)
                count (ref,  index: 6)
                makeItems (copy, index: 7)
                weaponIcon (copy, index: 8)
                distinct (copy, index: 9)
                v21 (copy, index: 10)
                layout (copy, index: 11)
                colors (copy, index: 12)
                ui (copy, index: 13)
                bindKeys (copy, index: 14)
                renderSteppedConnection (ref,  index: 15)
                runService (copy, index: 16)
                onRender (copy, index: 17)
                intro (copy, index: 18)
                startSpin (copy, index: 19)
            ]]
            if type(result) ~= "table" or not data.Get(result.skin) then
                return false
            end

            if not v20 then
                build()
            end

            local v360 = options or {}
            local v361 = skins.CrateLook(crateId)
            local v362 = v360.free and 0 or skins.CratePrice(crateId)
            local v363 = v22 == nil
            count += 1
            local v364 = count

            if v22 and v22.emitStop then
                v22.emitStop()
            end

            v22 = v22 or {}
            v22.emitStop = nil
            v22.crateId = crateId
            v22.result = result
            v22.busy = false
            v22.shakeAt = nil
            v22.sweepAt = nil
            local v365 = v22
            v365.onClose = v22.onClose or v360.onClose

            if type(v360.queue) ~= "table" then
                if not v360.fromQueue then
                    v22.queue = nil
                end
            else
                v22.queue = table.clone(v360.queue)
                v22.queueTotal = #v360.queue + 1
            end

            v22.items = makeItems(crateId, result.skin)
            weaponIcon.PreloadSkins((distinct(v22.items)))
            local v366 = v22
            local v367 = tonumber(v360.keysBefore) or skins.Tickets() + v362
            v366.keysShown = math.max(0, v367 - v362)
            skins.HoldTickets(v22.keysShown)
            v21.keys.Set(v22.keysShown)
            layout()
            v21.title.Text = v361.name
            v21.reveal.Visible = false
            weaponIcon.Set(v21.revIcon, nil)
            v21.rays.ImageTransparency = 1
            v21.rays2.ImageTransparency = 1
            v21.washGrad.Color = ColorSequence.new(colors.Void, v361.accent:Lerp(colors.Void, 0.55))
            v21.tint.ImageColor3 = v361.accent
            v21.tint.ImageTransparency = 0.92

            if v363 then
                v21.sg.Enabled = true
                v21.dim.BackgroundTransparency = 1
                local v368 = {BackgroundTransparency = 0.2}
                ui.Tween(v21.dim, TweenInfo.new(0.3), v368)
                v21.wash.BackgroundTransparency = 1
                local v369 = {BackgroundTransparency = 0}
                ui.Tween(v21.wash, TweenInfo.new(0.5), v369)
                v21.vignette.ImageTransparency = 1
                local v370 = {ImageTransparency = 0.12}
                ui.Tween(v21.vignette, TweenInfo.new(0.4), v370)
                ui.Enter(v21.title, Vector2.new(0, -14), 0)
                ui.Enter(v21.kicker, Vector2.new(0, -10), 0)
                bindKeys()
                renderSteppedConnection = runService.RenderStepped:Connect(onRender)
                v21.reel.Visible = false
                v21.pointer.Visible = false
                v22.phase = "intro"
                v21.skip.Visible = false
                task.spawn(intro, v364)
            else
                v21.crateHolder.Visible = false
                startSpin(v364)
            end

            return true
        end

        function crateOpen.IsPlaying()
            --[[
              name: IsPlaying
              line: 1230
              upvalues:
                v22 (ref, index: 1)
            ]]
            return v22 ~= nil
        end

        function crateOpen.Skip()
            --[[
              name: Skip
              line: 1233
              upvalues:
                v22 (ref,  index: 1)
                reelX (copy, index: 2)
                a10 (copy, index: 3)
            ]]
            if not v22 or v22.phase ~= "spin" then
                return
            end

            local at = os.clock() - v22.spinAt
            local seg = v22.seg

            if (seg.at + seg.dur) - 0.5 <= at then
                return
            end

            local from = reelX(at)
            v22.seg = {dur = 0.45, at = at, from = from, to = seg.to}
            a10.Sounds.Play("Whoosh")
        end

        function crateOpen.Stop()
            --[[
              name: Stop
              line: 1247
              upvalues:
                finish (copy, index: 1)
            ]]
            finish(false)
        end

        function crateOpen.Back()
            --[[
              name: Back
              line: 1251
              upvalues:
                v22 (ref,  index: 1)
                crateOpen (copy, index: 2)
                a10 (copy, index: 3)
                finish (copy, index: 4)
            ]]
            if not v22 then
                return false
            end

            if v22.phase == "spin" then
                crateOpen.Skip()
            elseif v22.phase == "reveal" then
                a10.Sounds.Play("Close")
                finish(false)
            end

            return true
        end

        function crateOpen.Select()
            --[[
              name: Select
              line: 1263
              upvalues:
                v22 (ref,  index: 1)
                v21 (copy, index: 2)
            ]]
            if not v22 or v22.phase ~= "reveal" then
                return nil
            end

            if v21.equip.Enabled then
                return v21.equip.Instance
            end

            return v21.again.Instance
        end

        local function wire()
            --[[
              name: wire
              line: 1271
              upvalues:
                v21 (copy, index: 1)
                v22 (ref,  index: 2)
                crateOpen (copy, index: 3)
                a10 (copy, index: 4)
                finish (copy, index: 5)
                data (copy, index: 6)
                paintButtons (copy, index: 7)
                skins (copy, index: 8)
                ui (copy, index: 9)
                count (ref,  index: 10)
            ]]
            v21.catcher.Activated:Connect(
                function()
                    --[[
                      line: 1272
                      upvalues:
                        v22 (ref,  index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    if v22 and v22.phase == "spin" then
                        crateOpen.Skip()
                    end
                end
            )

            v21.skip.Activated:Connect(
                function()
                    --[[
                      line: 1277
                      upvalues:
                        a10 (copy, index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    a10.Sounds.Play("Click")
                    crateOpen.Skip()
                end
            )

            v21.done.Activated:Connect(
                function()
                    --[[
                      line: 1281
                      upvalues:
                        finish (copy, index: 1)
                    ]]
                    finish(false)
                end
            )

            v21.equip.Activated:Connect(
                function()
                    --[[
                      line: 1284
                      upvalues:
                        v22 (ref,  index: 1)
                        data (copy, index: 2)
                        paintButtons (copy, index: 3)
                        skins (copy, index: 4)
                        a10 (copy, index: 5)
                        ui (copy, index: 6)
                        v21 (copy, index: 7)
                    ]]
                    if not v22 or v22.busy then
                        return
                    end

                    local v375 = data.Get(v22.result.skin)
                    if not v375 then
                        return
                    end

                    v22.busy = true
                    paintButtons()
                    local v376, v377 = skins.Equip(v375.weapon, v375.id)

                    if v22 then
                        v22.busy = false
                    end

                    if v376 then
                        a10.Sounds.Play("Equip")
                        ui.Bump(v21.equip.Instance, 0.08)
                    else
                        a10.Sounds.Play("Error")
                        ui.Shake(v21.equip.Instance, 6)
                        a10.Toast(v377 or "Couldn't equip that", "error")
                    end

                    paintButtons()
                end
            )

            v21.again.Activated:Connect(
                function()
                    --[[
                      line: 1308
                      upvalues:
                        v22 (ref,  index: 1)
                        a10 (copy, index: 2)
                        count (ref,  index: 3)
                        ui (copy, index: 4)
                        v21 (copy, index: 5)
                        crateOpen (copy, index: 6)
                        skins (copy, index: 7)
                        data (copy, index: 8)
                        finish (copy, index: 9)
                        paintButtons (copy, index: 10)
                    ]]
                    if not v22 or v22.busy then
                        return
                    end

                    if v22.queue and 0 < #v22.queue then
                        local removedValue = table.remove(v22.queue, 1)
                        a10.Sounds.Play("Click")
                        local v379 = count
                        ui.FadeOut(v21.reveal, TweenInfo.new(0.18))
                        local v380 = {ImageTransparency = 1}
                        ui.Tween(v21.rays, TweenInfo.new(0.2), v380)
                        local v381 = {ImageTransparency = 1}
                        ui.Tween(v21.rays2, TweenInfo.new(0.2), v381)
                        task.wait(0.2)

                        if v379 ~= count or not v22 then
                            return
                        end

                        crateOpen.Play(v22.crateId, removedValue, {free = true, fromQueue = true})

                        return
                    end

                    local free = 0 < skins.FreeOpens(v22.crateId)

                    if data.RobuxOnly(v22.crateId) and not free then
                        return
                    end

                    local v383 = skins.CratePrice(v22.crateId)

                    if not free and skins.Tickets() < v383 then
                        if a10.MenuManager.Has("Quests") then
                            a10.Sounds.Play("Click")
                            finish(true)

                            return
                        end

                        a10.Sounds.Play("Error")
                        ui.Shake(v21.again.Instance, 6)
                        a10.Toast(string.format("You need %d more tickets", v383 - skins.Tickets()), "warning")

                        return
                    end

                    v22.busy = true
                    paintButtons()
                    local keysBefore = skins.Tickets()
                    local v385, v386 = skins.Open(v22.crateId)

                    if not v22 then
                        return
                    end

                    v22.busy = false

                    if not v385 then
                        a10.Sounds.Play("Error")
                        ui.Shake(v21.again.Instance, 6)
                        a10.Toast(tostring(v386), "error")
                        paintButtons()

                        return
                    end

                    a10.Sounds.Play("Click")
                    local v387 = count
                    ui.FadeOut(v21.reveal, TweenInfo.new(0.18))
                    local v388 = {ImageTransparency = 1}
                    ui.Tween(v21.rays, TweenInfo.new(0.2), v388)
                    local v389 = {ImageTransparency = 1}
                    ui.Tween(v21.rays2, TweenInfo.new(0.2), v389)
                    task.wait(0.2)

                    if v387 ~= count or not v22 then
                        return
                    end

                    crateOpen.Play(v22.crateId, v386, {keysBefore = keysBefore, free = free})
                end
            )

            skins.Changed:Connect(
                function()
                    --[[
                      line: 1371
                      upvalues:
                        v22 (ref,  index: 1)
                        paintButtons (copy, index: 2)
                    ]]
                    if v22 and v22.phase == "reveal" then
                        paintButtons()
                    end
                end
            )
        end

        local play = crateOpen.Play

        crateOpen.Play = function(a391, a392, a393)
            --[[
              line: 1380
              upvalues:
                v20 (ref,  index: 1)
                play (copy, index: 2)
                wire (copy, index: 3)
            ]]
            local v394 = v20
            local v395 = play(a391, a392, a393)

            if v20 and not v394 then
                wire()
            end

            return v395
        end

        ui.LayoutChanged:Connect(
            function()
                --[[
                  line: 1388
                  upvalues:
                    v20 (ref,  index: 1)
                    v22 (ref,  index: 2)
                    layout (copy, index: 3)
                ]]
                if v20 and v22 then
                    layout()
                end
            end
        )

        a10.Debug.crateOpen = function(a396, a397, a398)
            --[[
              line: 1396
              upvalues:
                data (copy, index: 1)
                crateOpen (copy, index: 2)
                Wallet (copy, index: 3)
                skins (copy, index: 4)
                v20 (ref,  index: 5)
                v21 (copy, index: 6)
                v22 (ref,  index: 7)
                v56 (copy, index: 8)
                count2 (ref,  index: 9)
            ]]
            local viewports
            local x

            if a396 == "play" then
                local skin

                if type(a397) ~= "string" then
                    skin = "musket_frostbite"
                else
                    skin = a397
                end

                local v402 = data.Get(skin)
                local play = crateOpen.Play
                local v404 = if v402 and v402.crate then v402.crate else "longnight"
                local refund
                local v406 = {refundKind = "tickets", skin = skin, rarity = v402 and v402.rarity, duplicate = a398 == true}

                if a398 ~= true then
                    refund = 0
                else
                    local duplicateTickets = Wallet.DUPLICATE_TICKETS
                    local rarity = v402 and v402.rarity or "common"
                    refund = duplicateTickets[rarity] or 1
                end

                v406.refund = refund
                v406.tickets = skins.Tickets()
                play(v404, v406, {free = true})
            elseif a396 == "play3" then
                local v409
                local crate = data.Crate

                if type(a397) ~= "string" then
                    v409 = "longnight"
                else
                    v409 = a397
                end

                local v411 = crate(v409)

                if v411 and 0 < #v411.skins then
                    local random = Random.new()
                    local queue = {}

                    for index = 1, 3 do
                        local refund
                        local skin = data.Roll(v411.id, random)
                        local v417 = data.Get(skin)
                        local v418 = {refundKind = "tickets", skin = skin, rarity = v417 and v417.rarity, duplicate = index == 3}

                        if index == 3 then
                            local duplicateTickets = Wallet.DUPLICATE_TICKETS
                            local rarity = v417 and v417.rarity or "common"
                            refund = duplicateTickets[rarity] or 1
                        else
                            refund = 0
                        end

                        v418.refund = refund
                        queue[index] = v418
                    end

                    local removedValue = table.remove(queue, 1)
                    crateOpen.Play(v411.id, removedValue, {free = true, queue = queue})
                end
            elseif a396 == "skip" then
                crateOpen.Skip()
            elseif a396 == "stop" then
                crateOpen.Stop()
            elseif a396 == "back" then
                crateOpen.Back()
            elseif v20 and (a396 == "equip" or a396 == "again" or a396 == "done") then
                local v422

                if a396 ~= "equip" then
                    v422 = if a396 == "again" then v21.again else v21.done
                else
                    v422 = v21.equip
                end

                if v422.Enabled then
                    v422.Activated:Fire()
                end
            end

            local v423 = 0

            if v20 then
                viewports = v423

                for _, descendant in v21.sg:GetDescendants() do
                    if descendant:IsA("ViewportFrame") then
                        viewports += 1
                    end
                end
            else
                viewports = v423
            end

            local v426 = {}
            local playing = v22 ~= nil
            v426.playing = playing
            local phase = v22 and v22.phase or false
            v426.phase = phase
            v426.skin = v22 and v22.result.skin or false

            if not v22 or not v22.x then
                x = false
            else
                x = math.floor(v22.x)
                x = x or false
            end

            v426.x = x
            v426.slots = #v56
            v426.iconsBuilt = count2
            v426.viewports = viewports
            v426.equip = v20 and v21.equip.Label.Text or false
            v426.again = v20 and v21.again.Label.Text or false
            v426.keysShown = v20 and v21.keys.Label.Text or false

            return v426
        end
    end)
}