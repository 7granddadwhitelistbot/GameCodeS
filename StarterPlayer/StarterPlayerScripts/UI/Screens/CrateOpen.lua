local contextActionService = game:GetService("ContextActionService")
local guiService = game:GetService("GuiService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local ReelItems = require(script.Parent.Parent:WaitForChild("ReelItems"))
local Wallet = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("Wallet"))

return {
    Init = (function(a9)
        --[[
          name: Init
          line: 66
          upvalues:
            SkinArt (copy, index: 1)
            Fx (copy, index: 2)
            ReelItems (copy, index: 3)
            contextActionService (copy, index: 4)
            guiService (copy, index: 5)
            runService (copy, index: 6)
            Wallet (copy, index: 7)
        ]]
        local ui = a9.UI
        local theme = a9.Theme
        local weaponInfo = a9.WeaponInfo
        local weaponIcon = a9.WeaponIcon
        local skins = a9.Skins
        local data = skins.Data
        local colors = theme.Colors
        local fonts = theme.Fonts
        local udim2FromOffset = UDim2.fromOffset
        local v19 = false
        local v20 = {}
        local v21 = nil
        local count = 0
        local renderSteppedConnection = nil
        local crateOpen = {Changed = a9.Skins.Changed}
        a9.CrateOpen = crateOpen

        local function M()
            --[[
              name: M
              line: 82
              upvalues:
                ui (copy, index: 1)
            ]]
            local cardW
            local compact = ui.Compact
            local v28 = {}

            if compact then
                cardW = 160
            else
                cardW = 210
            end

            v28.cardW = cardW
            v28.cardH = compact and 190 or 250
            v28.gap = compact and 12 or 16
            v28.reelH = compact and 236 or 308
            v28.cardName = compact and 15 or 18
            v28.cardWeapon = compact and 11 or 12
            v28.cardText = compact and 50 or 62
            v28.strip = compact and 3 or 4
            v28.chev = compact and 16 or 20
            v28.iconW = compact and 460 or 720
            v28.iconH = compact and 240 or 380
            v28.name = compact and 46 or 66
            v28.sub = compact and 15 or 18
            v28.btnH = compact and 56 or 62
            v28.btnGap = compact and 12 or 14
            v28.crate = compact and 190 or 250
            v28.title = compact and 26 or 34

            return v28
        end

        local function setLines(a30, backgroundTransparency: number, tweenInfo: TweenInfo)
            --[[
              name: setLines
              line: 105
              upvalues:
                ui (copy, index: 1)
            ]]
            for _, child in a30:GetChildren() do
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
              line: 117
              upvalues:
                v19 (ref,  index: 1)
                M (copy, index: 2)
                ui (copy, index: 3)
                a9 (copy, index: 4)
                v20 (copy, index: 5)
                colors (copy, index: 6)
                udim2FromOffset (copy, index: 7)
                fonts (copy, index: 8)
                theme (copy, index: 9)
                SkinArt (copy, index: 10)
                Fx (copy, index: 11)
            ]]
            v19 = true
            local v36 = M()
            local sg, v38 = ui.Screen("TR_CrateOpen", 30, a9.PlayerGui, {fullBleed = true})
            sg.Enabled = false
            v20.sg = sg
            v20.canvas = v38
            v20.dim = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = v38})
            v20.wash = ui.new("Frame", {Name = "Wash", BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), Parent = v38})
            v20.washGrad = ui.Gradient(colors.Void, colors.Void, 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.9), NumberSequenceKeypoint.new(1, 0.5)}))
            v20.washGrad.Parent = v20.wash
            v20.tint = ui.Image(ui.Assets.Icons.Glow, {Name = "Tint", ImageTransparency = 1, ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = UDim2.new(1.3, 0, 0, v36.reelH * 2.4), ScaleType = Enum.ScaleType.Stretch, Parent = v38})
            v20.vignette = ui.Image(ui.Assets.Fx.Vignette, {Name = "Vignette", ImageTransparency = 1, ZIndex = 3, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Stretch, ImageColor3 = colors.Void, Parent = v38})
            v20.catcher = ui.new("TextButton", {Name = "Catcher", Text = "", Selectable = false, ZIndex = 3, Size = UDim2.fromScale(1, 1), Parent = v38})
            v20.rays = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 900), Parent = v38})
            v20.rays2 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 1, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(760, 760), Parent = v38})
            v20.kicker = ui.new("TextLabel", {Name = "Kicker", Text = "OPENING", TextSize = 15, ZIndex = 20, AnchorPoint = Vector2.new(0.5, 0), Size = udim2FromOffset(600, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v38})
            v20.title = ui.new("TextLabel", {Name = "Title", Text = "", TextSize = 34, ZIndex = 20, AnchorPoint = Vector2.new(0.5, 0), Size = udim2FromOffset(900, 40), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v38})
            ui.TextStroke(colors.Void, 1.5, 0.5).Parent = v20.title
            v20.keysPill = ui.new("Frame", {Name = "TicketsPill", AnchorPoint = Vector2.new(1, 0), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 42), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.2, ZIndex = 20, ui.Corner(theme.Radius.Pill), ui.Stroke(SkinArt.TICKET_COLOR, 1, 0.55), (ui.Padding(0, 16, 0, 12)), Parent = v38})
            v20.keys = SkinArt.Amount("tickets", {Size = 22, ZIndex = 21, Parent = v20.keysPill})
            v20.keys.Frame.Size = UDim2.new(0, 0, 1, 0)
            v20.setKeys = ui.CountUp(v20.keys.Label, ui.FormatNumber, 0.8)
            v20.crateLight = ui.Image(ui.Assets.Icons.Glow, {Name = "CrateLight", ImageTransparency = 1, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(500, 500), Parent = v38})
            v20.crateHolder = ui.new("Frame", {Name = "CrateStage", Visible = false, ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(250, 250), Parent = v38})
            v20.crateScale = ui.CenterScale(v20.crateHolder, "Pop")
            v20.reel = ui.new("Frame", {Name = "Reel", Visible = false, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = UDim2.new(1, 0, 0, v36.reelH), Parent = v38})
            v20.band = ui.new("Frame", {Name = "Band", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, ZIndex = 5, (ui.Gradient(colors.Void, colors.Void, 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.16, 0.52), NumberSequenceKeypoint.new(0.5, 0.4), NumberSequenceKeypoint.new(0.84, 0.52), NumberSequenceKeypoint.new(1, 1)}))), Parent = v20.reel})
            v20.strip = ui.new("Frame", {Name = "Strip", ZIndex = 6, Size = UDim2.fromScale(1, 1), Parent = v20.reel})

            for v39, x in {0, 1} do
                local newUi = ui.new
                local v42 = {Name = "Fade" .. v39, AnchorPoint = Vector2.new(x, 0), Position = UDim2.fromScale(x, 0), Size = UDim2.new(0.18, 0, 1, 0), BackgroundColor3 = colors.Void, ZIndex = 9}
                local gradient = ui.Gradient
                local void = colors.Void
                local void2 = colors.Void
                local v46 = x ~= 0 and 180 or 0
                v42[1] = (gradient(void, void2, v46, NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(1, 1)})))
                v42.Parent = v20.reel
                newUi("Frame", v42)
            end

            v20.pointer = ui.new("Frame", {Name = "Centre", Visible = false, ZIndex = 11, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = udim2FromOffset(48, v36.reelH), Parent = v38})
            v20.seam = ui.new(
                "Frame",
                {Name = "Seam", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, 2, 1, -24), BackgroundColor3 = colors.Bone, BackgroundTransparency = 1, ZIndex = 11, ui.Corner(theme.Radius.Pill), (ui.Gradient(colors.Bone, colors.Bone, 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1)}))), Parent = v20.pointer}
            )
            v20.chevTop = ui.Icon("chevDown", v36.chev, colors.Bone, {ZIndex = 11, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, -2), Parent = v20.pointer})
            v20.chevBot = ui.Icon("chevUp", v36.chev, colors.Bone, {ZIndex = 11, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 2), Parent = v20.pointer})
            v20.chevScales = {}

            for _, v48 in {v20.chevTop, v20.chevBot} do
                for _, child in v48:GetChildren() do
                    if child:IsA("Frame") then
                        child.BackgroundTransparency = 1
                    end
                end

                local scaleObj = ui.GetScaleObj(v48, "Tick")
                table.insert(v20.chevScales, scaleObj)
            end

            v20.flash = ui.new("Frame", {Name = "Flash", BackgroundTransparency = 1, ZIndex = 12, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Text, Parent = v38})
            v20.ring = ui.Image(ui.Assets.Fx.Ring, {Name = "Ring", ImageTransparency = 1, ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(80, 80), Parent = v38})
            v20.fxLayer = ui.new("Frame", {Name = "Fx", ZIndex = 13, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = udim2FromOffset(0, 0), Parent = v38})
            local pool = Fx.Pool
            local fxLayer = v20.fxLayer
            local v54 = ui.Touch and 36 or 56
            v20.fx = pool(fxLayer, v54, 13)
            v20.reveal = ui.new("Frame", {Name = "Reveal", Visible = false, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(900, 640), Parent = v38})
            v20.revGlow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, ZIndex = 14, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(620, 460), Parent = v20.reveal})
            v20.revIcon = ui.new("Frame", {Name = "Icon", ZIndex = 15, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(460, 290), Parent = v20.reveal})
            v20.revIconScale = ui.CenterScale(v20.revIcon, "Pop")
            v20.banner = ui.new("Frame", {Name = "Banner", AnchorPoint = Vector2.new(0.5, 0.5), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 34), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 16, ui.Corner(8), (ui.Padding(0, 20, 0, 20)), Parent = v20.reveal})
            v20.bannerGrad = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0)
            v20.bannerGrad.Parent = v20.banner
            v20.bannerStroke = ui.Stroke(colors.Void, 1, 0.5)
            v20.bannerStroke.Parent = v20.banner
            v20.bannerText = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 20, ZIndex = 16, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = v20.banner})
            v20.name = ui.new("TextLabel", {Name = "SkinName", AutoLocalize = false, Text = "", TextSize = 66, ZIndex = 16, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 70), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v20.reveal})
            ui.TextStroke(colors.Void, 2, 0.4).Parent = v20.name
            v20.sub = ui.new("TextLabel", {Name = "Sub", AutoLocalize = false, Text = "", TextSize = 18, ZIndex = 16, AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 22), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = v20.reveal})
            ui.TextStroke(colors.Void, 1, 0.6).Parent = v20.sub
            v20.status = ui.new("Frame", {Name = "Status", AnchorPoint = Vector2.new(0.5, 0.5), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 32), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.1, ZIndex = 16, ui.Corner(theme.Radius.Pill), ui.Padding(0, 14, 0, 14), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v20.reveal})
            v20.statusStroke = ui.Stroke(colors.Success, 1.5, 0.3)
            v20.statusStroke.Parent = v20.status
            v20.statusText = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 16, LayoutOrder = 1, ZIndex = 16, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = v20.status})
            v20.statusTickets = SkinArt.Amount("tickets", {Size = 16, LayoutOrder = 2, ZIndex = 16, Parent = v20.status})
            v20.buttons = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(900, 62), ZIndex = 16, (ui.List(Enum.FillDirection.Horizontal, 14, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v20.reveal})
            v20.equipCheck = ui.Icon("check", 20, colors.TextDim, {LayoutOrder = 0, ZIndex = 18})
            v20.equipCheck.Visible = false
            v20.equip = ui.Button({Name = "Equip", Text = "EQUIP", TextSize = 22, Style = "Primary", LayoutOrder = 1, ZIndex = 17, Sound = false, Size = udim2FromOffset(220, 62), Icon = v20.equipCheck, Parent = v20.buttons})
            v20.again = ui.Button({Name = "Again", Text = "OPEN AGAIN", TextSize = 22, Style = "Success", LayoutOrder = 2, ZIndex = 17, Sound = false, Size = udim2FromOffset(270, 62), Parent = v20.buttons})
            v20.againKeys = SkinArt.Amount("tickets", {Size = 20, ZIndex = 18, Parent = v20.again.Content})
            v20.againKeys.Frame.LayoutOrder = 2
            v20.done = ui.Button({Name = "Done", Text = "DONE", TextSize = 22, Style = "Dark", LayoutOrder = 3, ZIndex = 17, Sound = "Close", Size = udim2FromOffset(180, 62), Parent = v20.buttons})
            v20.skip = ui.new("TextButton", {Name = "Skip", AnchorPoint = Vector2.new(1, 1), Size = udim2FromOffset(132, 46), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.15, Text = "", ZIndex = 20, ui.Corner(theme.Radius.Pill), ui.Stroke(colors.Stroke, 1, 0.8), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = v38})
            ui.new("TextLabel", {Name = "Text", Text = "SKIP", TextSize = 18, LayoutOrder = 1, ZIndex = 20, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, Parent = v20.skip})
            ui.Icon("chevRight", 16, colors.TextDim, {LayoutOrder = 2, ZIndex = 20, Parent = v20.skip})
            ui.KeyCap("SPACE", {Height = 22, TextSize = 11, LayoutOrder = 3, ZIndex = 20, Gamepad = Enum.KeyCode.ButtonA, Parent = v20.skip})
            v20.skip.Selectable = false
        end

        local v55 = {}
        local v56 = {}
        local count2 = 0
        local random = Random.new()

        local function iconOpts(skin)
            --[[
              name: iconOpts
              line: 332
            ]]
            return {outline = false, glow = false, skin = skin}
        end

        local function takeIcon(skin)
            --[[
              name: takeIcon
              line: 337
              upvalues:
                data (copy, index: 1)
                v56 (copy, index: 2)
                weaponIcon (copy, index: 3)
                ui (copy, index: 4)
                count2 (ref,  index: 5)
            ]]
            local v64 = if const v63 = data.Get(skin) then v63.weapon else nil
            local v65 = v56[skin]

            if v65 and 0 < #v65 then
                local removedValue = table.remove(v65)
                local fallback = removedValue:FindFirstChild("Fallback")

                if fallback
                    and v64
                    and weaponIcon.IsFetched(v64, skin)
                    and not removedValue:FindFirstChild("WeaponIcon")
                then
                    weaponIcon.Set(removedValue, v64, {outline = false, glow = false, skin = skin})

                    if removedValue:FindFirstChild("WeaponIcon") then
                        fallback:Destroy()
                    end
                end

                return removedValue
            end

            local parent = ui.new("Frame", {Name = "Icon", ZIndex = 7, Size = UDim2.fromScale(1, 1)})
            count2 += 1

            if v64 and not weaponIcon.IsFetched(v64, skin) then
                local ui2 = ui.new("Frame", {Name = "Fallback", ZIndex = 7, Size = UDim2.fromScale(1, 1), Parent = parent})
                weaponIcon.Set(ui2, v64, {noModel = true})

                task.spawn(
                    function()
                        --[[
                          line: 358
                          upvalues:
                            weaponIcon (copy, index: 1)
                            v64 (copy, index: 2)
                            skin (copy, index: 3)
                            ui2 (copy, index: 4)
                            parent (copy, index: 5)
                        ]]
                        weaponIcon.Preload(v64, skin, 8)
                        task.wait()

                        if ui2.Parent and parent:FindFirstChild("WeaponIcon") then
                            ui2:Destroy()
                        end
                    end
                )
            end

            weaponIcon.Set(parent, v64, {outline = false, glow = false, skin = skin})

            return parent
        end

        local function giveIcon(key, a72)
            --[[
              name: giveIcon
              line: 369
              upvalues:
                v56 (copy, index: 1)
            ]]
            a72.Parent = nil
            v56[key] = v56[key] or {}
            table.insert(v56[key], a72)
        end

        local function prebuild(key)
            --[[
              name: prebuild
              line: 375
              upvalues:
                v56 (copy, index: 1)
                takeIcon (copy, index: 2)
            ]]
            local v75 = v56[key]

            if not v75 or #v75 == 0 then
                local v76 = takeIcon(key)
                v76.Parent = nil
                v56[key] = v56[key] or {}
                table.insert(v56[key], v76)
            end
        end

        local function makeSlot(a78)
            --[[
              name: makeSlot
              line: 382
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                colors (copy, index: 3)
                v20 (copy, index: 4)
                fonts (copy, index: 5)
            ]]
            local colors2
            local ui2 = ui.new("Frame", {Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Size = udim2FromOffset(a78.cardW, a78.cardH), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 6, ui.Corner(12), (ui.Gradient(colors.PanelHi, colors.PanelLo, 90)), Parent = v20.strip})
            local stroke = ui.Stroke(colors.Stroke, 1, 0.9)
            stroke.Parent = ui2
            local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromScale(0.98, 0.8), ScaleType = Enum.ScaleType.Stretch, Parent = ui2})
            local iconHolder = ui.new("Frame", {Name = "IconSlot", ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 10), Size = UDim2.new(1, -16, 1, -(a78.cardText + 12)), Parent = ui2})
            local newUi = ui.new
            local v85 = {Name = "SkinName", AutoLocalize = false, Text = "", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 1)}
            local newUDim2 = UDim2.new
            local strip = a78.strip
            local v88 = ui.Compact and 21 or 26
            v85.Position = newUDim2(0.5, 0, 1, -(strip + v88))
            v85.Size = UDim2.new(1, -16, 0, a78.cardName + 4)
            v85.FontFace = fonts.Heavy
            v85.TextSize = a78.cardName
            v85.TextColor3 = colors.Text
            v85.TextTruncate = Enum.TextTruncate.AtEnd
            v85.Parent = ui2
            local name = newUi("TextLabel", v85)
            local newUi2 = ui.new
            local v91 = {Name = "Weapon", Text = "", ZIndex = 8, AnchorPoint = Vector2.new(0.5, 1)}
            local newUDim22 = UDim2.new
            local strip2 = a78.strip

            if ui.Compact then
                colors2 = 7
                colors2 = colors
            else
                colors2 = 10
                colors2 = colors
            end

            v91.Position = newUDim22(0.5, 0, 1, -(strip2 + colors2))
            v91.Size = UDim2.new(1, -16, 0, a78.cardWeapon + 3)
            v91.FontFace = fonts.Bold
            v91.TextSize = a78.cardWeapon
            v91.TextColor3 = colors2.TextMuted
            v91.TextTruncate = Enum.TextTruncate.AtEnd
            v91.Parent = ui2
            local weapon = newUi2("TextLabel", v91)
            local barGlow = ui.Image(ui.Assets.Icons.Glow, {Name = "BarGlow", ImageTransparency = 0.75, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 10), Size = UDim2.new(1, 0, 0, 36), ScaleType = Enum.ScaleType.Stretch, Parent = ui2})
            local bar = ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, -24, 0, a78.strip), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 8, (ui.Corner(2)), Parent = ui2})
            local shade = ui.new("Frame", {Name = "Shade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors2.Void, BackgroundTransparency = 1, ZIndex = 10, (ui.Corner(12)), Parent = ui2})

            return {k = -1, glowA = 0.4, holder = ui2, scale = ui.CenterScale(ui2, "Focus"), stroke = stroke, glow = glow, iconHolder = iconHolder, bar = bar, barGlow = barGlow, name = name, weapon = weapon, shade = shade}
        end

        local v98 = {0.36, 0.42, 0.5, 0.56}

        local function paintSlot(a100, iconSkin)
            --[[
              name: paintSlot
              line: 449
              upvalues:
                data (copy, index: 1)
                v98 (copy, index: 2)
                colors (copy, index: 3)
                weaponInfo (copy, index: 4)
                v56 (copy, index: 5)
                takeIcon (copy, index: 6)
            ]]
            local imageTransparency
            local v103 = data.Get(iconSkin)
            local rarity = data.Rarity
            local v105 = not v103 and "common" or v103.rarity
            local v106 = rarity(v105)
            local clampedValue = math.clamp(v106.rank, 1, 4)
            a100.glowA = v98[clampedValue]
            a100.glow.ImageColor3 = v106.color
            a100.bar.BackgroundColor3 = v106.color
            a100.barGlow.ImageColor3 = v106.color
            local barGlow = a100.barGlow

            if not (3 <= clampedValue) then
                imageTransparency = 0.74
            else
                imageTransparency = 0.6
            end

            barGlow.ImageTransparency = imageTransparency
            a100.stroke.Color = if 3 <= clampedValue then v106.color else colors.Stroke
            a100.stroke.Transparency = not (3 <= clampedValue) and 0.9 or 0.72
            a100.stroke.Thickness = 1
            a100.name.Text = not v103 and "" or string.upper(v103.name)
            a100.weapon.Text = not v103 and "" or string.upper(weaponInfo.Name(v103.weapon))

            if a100.icon and a100.iconSkin then
                local iconSkin2 = a100.iconSkin
                local icon = a100.icon
                icon.Parent = nil
                v56[iconSkin2] = v56[iconSkin2] or {}
                table.insert(v56[iconSkin2], icon)
            end

            a100.icon = takeIcon(iconSkin)
            a100.iconSkin = iconSkin
            a100.icon.Parent = a100.iconHolder
        end

        local function clearSlots()
            --[[
              name: clearSlots
              line: 471
              upvalues:
                v55 (copy, index: 1)
                v56 (copy, index: 2)
            ]]
            for _, v113 in v55 do
                if v113.icon and v113.iconSkin then
                    local iconSkin = v113.iconSkin
                    local icon = v113.icon
                    icon.Parent = nil
                    v56[iconSkin] = v56[iconSkin] or {}
                    table.insert(v56[iconSkin], icon)
                end

                v113.holder:Destroy()
            end

            table.clear(v55)
        end

        local function rarityOf(a117)
            --[[
              name: rarityOf
              line: 482
              upvalues:
                data (copy, index: 1)
            ]]
            return if const v118 = data.Get(a117) then v118.rarity else "common"
        end

        local function makeItems(crateId, skin)
            --[[
              name: makeItems
              line: 486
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
                      line: 488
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
              line: 492
            ]]
            local v125 = {}
            local v126 = {}

            for itemKey = -13, 64 do
                local item = items[itemKey]

                if item and not v125[item] then
                    v125[item] = true
                    table.insert(v126, item)
                end
            end

            return v126
        end

        local function quartOut(a130)
            --[[
              name: quartOut
              line: 505
            ]]
            return 1 - ((1 - a130) ^ 4)
        end

        local function backOut(a132)
            --[[
              name: backOut
              line: 508
            ]]
            return (((a132 - 1) ^ 3) * 2.4) + 1 + (((a132 - 1) ^ 2) * 1.4)
        end

        local function reelX(a134)
            --[[
              name: reelX
              line: 515
              upvalues:
                v21 (ref, index: 1)
            ]]
            local stride = v21.stride
            local seg = v21.seg

            if a134 < seg.at + seg.dur then
                local clampedValue = math.clamp((a134 - seg.at) / seg.dur, 0, 1)
                return seg.from + ((seg.to - seg.from) * (1 - ((1 - clampedValue) ^ 4))), "spin"
            end

            local v138 = seg.at + seg.dur

            if a134 < v138 + 0.42 then
                local v139 = (a134 - v138) / 0.42
                return seg.to + (((48 * stride) - seg.to) * ((((function(...) return (...) ^ 3 end)(((v139 - 1)))) * 2.4) + 1 + (((function(...) return (...) ^ 2 end)(((v139 - 1)))) * 1.4))), "settle"
            end

            return 48 * stride, "done"
        end

        local function layout()
            --[[
              name: layout
              line: 530
              upvalues:
                M (copy, index: 1)
                ui (copy, index: 2)
                v20 (copy, index: 3)
                v21 (ref,  index: 4)
                udim2FromOffset (copy, index: 5)
            ]]
            local v141
            local v142 = M()
            local v143 = ui.CanvasSize()
            local v144 = ui.TopInset()
            v20.kicker.Position = UDim2.new(0.5, 0, 0, v144 + 6)
            v20.title.Position = UDim2.new(0.5, 0, 0, v144 + 26)
            v20.title.TextSize = v142.title
            local keysPill = v20.keysPill
            local newUDim2 = UDim2.new
            local v147 = ui.Touch and 56 or 24
            keysPill.Position = newUDim2(1, -v147, 0, v144 + 8)
            v20.reel.Size = UDim2.new(1, 0, 0, v142.reelH)

            if not v21 or not v21.sweepAt then
                v20.reel.Position = UDim2.new(0.5, 0, 0.5, 6)
            end

            v20.pointer.Size = udim2FromOffset(48, v142.reelH)
            v20.tint.Size = UDim2.new(1.3, 0, 0, v142.reelH * 2.4)
            v20.crateHolder.Size = udim2FromOffset(v142.crate, v142.crate)
            local skip = v20.skip
            local newUDim22 = UDim2.new
            local v150 = ui.Touch and 56 or 28
            local v151 = -v150
            local v152 = ui.Compact and 18 or 28
            skip.Position = newUDim22(1, v151, 1, -v152)
            local v153 = (((((v142.iconH + 34) + 10) + v142.name + v142.sub) + 18) + 32) + 22 + v142.btnH
            local v154 = v144 + 26 + v142.title + 6
            local v155 = v143.Y - v154
            local v156 = ui.Compact and 8 or 16
            local v157 = v155 - v156
            local scale = math.min(1, v157 / v153)
            v20.reveal.Size = udim2FromOffset(math.min(v143.X - 24, 1000), v153)
            v20.reveal.Position = UDim2.new(0.5, 0, 0, v154 + (v157 / 2))
            ui.GetScaleObj(v20.reveal, "Fit").Scale = scale
            local v159 = 0
            v20.revIcon.Size = udim2FromOffset(v142.iconW, v142.iconH)
            v20.revIcon.Position = UDim2.new(0.5, 0, 0, v159 + (v142.iconH / 2))
            v20.revGlow.Size = udim2FromOffset(v142.iconW * 1.35, v142.iconH * 1.6)
            v20.revGlow.Position = v20.revIcon.Position
            local v160 = v159 + (v142.iconH + 4)
            local banner = v20.banner

            if ui.Compact then
                v141 = 30
            else
                v141 = 34
            end

            banner.Size = udim2FromOffset(0, v141)
            v20.banner.Position = UDim2.new(0.5, 0, 0, v160 + 17)
            v20.bannerText.TextSize = ui.Compact and 17 or 20
            local v162 = v160 + 44
            v20.name.Size = UDim2.new(1, 0, 0, v142.name)
            v20.name.TextSize = v142.name
            v20.name.Position = UDim2.new(0.5, 0, 0, v162 + (v142.name / 2))
            local v163 = v162 + v142.name
            v20.sub.TextSize = v142.sub
            v20.sub.Position = UDim2.new(0.5, 0, 0, (v163 + (v142.sub / 2)) + 2)
            local v164 = v163 + (v142.sub + 18)
            v20.status.Position = UDim2.new(0.5, 0, 0, v164 + 16)
            v160 = v164 + 54
            v20.buttons.Size = UDim2.new(1, 0, 0, v142.btnH)
            v20.buttons.Position = UDim2.new(0.5, 0, 0, v160 + (v142.btnH / 2))
            v20.buttons:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, v142.btnGap)
            local instance = v20.equip.Instance
            local v166 = ui.Compact and 190 or 220
            instance.Size = udim2FromOffset(v166, v142.btnH)
            local instance2 = v20.again.Instance
            local v168 = ui.Compact and 250 or 280
            instance2.Size = udim2FromOffset(v168, v142.btnH)
            local instance3 = v20.done.Instance
            local v170 = ui.Compact and 160 or 180
            instance3.Size = udim2FromOffset(v170, v142.btnH)

            for _, v172 in {v20.equip, v20.again, v20.done} do
                v172.Label.TextSize = ui.Compact and 20 or 22
            end
        end

        local function onRender(deltaTime: number)
            --[[
              name: onRender
              line: 586
              upvalues:
                v21 (ref,  index: 1)
                v20 (copy, index: 2)
                reelX (copy, index: 3)
                ui (copy, index: 4)
                v55 (copy, index: 5)
                paintSlot (copy, index: 6)
                a9 (copy, index: 7)
            ]]
            if not v21 then
                return
            end

            local timestamp = os.clock()
            local rays = v20.rays
            rays.Rotation += (deltaTime * 9)
            local rays2 = v20.rays2
            rays2.Rotation -= (deltaTime * 5)

            if v21.shakeAt then
                local clampedValue = math.clamp((timestamp - v21.shakeAt) / 0.5, 0, 1)
                local v179 = (clampedValue * 0.75) * clampedValue + 0.25
                local v180 = v21
                v180.shakePh += (((deltaTime * ((clampedValue * 20) + 14)) * math.pi) * 2)
                local shakePh = v21.shakePh
                v20.crateHolder.Rotation = (math.sin(shakePh) * 7) * v179
                v20.crateHolder.Position = UDim2.new(0.5, (math.sin((shakePh * 1.37) + 0.6) * 5) * v179, 0.5, (math.cos(shakePh * 1.13) * 3) * v179)
                v20.crateScale.Scale = (clampedValue * 0.06) + 1 + ((math.sin(shakePh * 0.5) * 0.012) * v179)
            end

            if v21.tickAt then
                local v182 = math.max(0, 1 - ((timestamp - v21.tickAt) / 0.14))

                for _, chevScale in v20.chevScales do
                    chevScale.Scale = (v182 * 0.22 * v182) + 1
                end
            end

            if v21.phase == "spin" or v21.phase == "landed" then
                local v185, v186 = reelX(timestamp - v21.spinAt)
                local stride = v21.stride
                local v188 = math.abs(v185 - v21.x) / math.max(deltaTime, 0.001) / stride
                local v189 = v21
                v189.speed += ((v188 - v21.speed) * math.min(1, deltaTime * 10))
                v21.x = v185
                local clampedValue = math.clamp((v21.speed - 2) / 12, 0, 1)
                local v191 = 0

                if v21.sweepAt then
                    local clampedValue2 = math.clamp((timestamp - v21.sweepAt) / 0.42, 0, 1)
                    v191 = v21.sweepFrom * (1 - clampedValue2) ^ 5
                    v20.reel.Position = UDim2.new(0.5, v191, 0.5, 6)

                    if 1 <= clampedValue2 then
                        v21.sweepAt = nil
                    end
                end

                local v193
                local v194 = v20.reel.AbsoluteSize.X / math.max(ui.Scale, 0.01) / 2
                local startIndex = math.floor(((v185 - v191) - v194) / stride) - 1
                local length = #v55
                local frozen = v21.frozen

                for v198 = startIndex, (startIndex + length) - 1 do
                    local v199 = v55[(v198 % length) + 1]

                    if v199.k ~= v198 then
                        v199.k = v198
                        local item = v21.items[v198] or v21.items[math.clamp(v198, -13, 64)]
                        paintSlot(v199, item)
                    end

                    local v201 = v198 * stride - v185
                    v199.holder.Position = UDim2.new(0.5, v201, 0.5, 0)

                    if not frozen then
                        local v202
                        local v203 = math.abs(v201 + v191) / stride

                        if not (3.2 <= v203) then
                            v202 = math.cos((math.pi * v203) / 3.2) * 0.5 + 0.5
                        else
                            v202 = 0
                        end

                        v199.scale.Scale = (v202 * 0.22) + 0.9
                        v199.shade.BackgroundTransparency = 1 - (((clampedValue * 0.16) + 0.6) * (1 - v202))
                        v199.glow.ImageTransparency = 1 - (v199.glowA * ((v202 * 0.75) + 0.25))
                    end
                end

                if not frozen then
                    local v204 = (v186 ~= "spin" or not (v21.speed < 3)) and v186 ~= "settle" and 1 or 0.75
                    local backgroundTransparency = v20.seam.BackgroundTransparency
                    v20.seam.BackgroundTransparency = backgroundTransparency + ((v204 - backgroundTransparency) * math.min(1, deltaTime * 5))
                end

                local lastIdx = math.floor((v185 + (stride / 2)) / stride)

                if lastIdx ~= v21.lastIdx then
                    v21.lastIdx = lastIdx
                    local v207 = math.abs(v185 - v21.lastTickX) / math.max(timestamp - v21.lastTickAt, 0.001)
                    v193 = v21
                    v21.lastTickX = v185
                    v193.lastTickAt = timestamp
                    a9.Sounds.Play("Tick", {volume = 0.9, pitch = math.clamp(v207 / (stride * 40), 0, 0.25) + 0.94})
                    v21.tickAt = timestamp
                end

                if v186 == "done" and v21.phase == "spin" then
                    v21.phase = "landed"
                    v21.frozen = true
                    task.spawn(v21.onLanded)
                end
            end
        end

        local v208 = nil

        local function bindKeys()
            --[[
              name: bindKeys
              line: 677
              upvalues:
                contextActionService (copy, index: 1)
                v21 (ref,  index: 2)
                crateOpen (copy, index: 3)
                v208 (ref,  index: 4)
            ]]
            contextActionService:BindActionAtPriority(
                "TR_CrateOpenKeys",
                function(actionName: string, inputState: Enum.UserInputState, inputObject: InputObject)
                    --[[
                      line: 679
                      upvalues:
                        v21 (ref,  index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    if inputState ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass
                    end

                    if not v21 or v21.phase ~= "spin" then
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

            v208 = function()
                --[[
                  line: 689
                  upvalues:
                    contextActionService (copy, index: 1)
                ]]
                contextActionService:UnbindAction("TR_CrateOpenKeys")
            end
        end

        local function paintButtons()
            --[[
              name: paintButtons
              line: 695
              upvalues:
                v21 (ref,  index: 1)
                data (copy, index: 2)
                skins (copy, index: 3)
                v20 (copy, index: 4)
                a9 (copy, index: 5)
            ]]
            if not v21 then
                return
            end

            local v214 = data.Get(v21.result.skin)
            local v215 = skins.CratePrice(v21.crateId)
            local visible = v214 ~= nil and skins.Equipped(v214.weapon) == v214.id
            local equip = v20.equip
            local text = visible and "EQUIPPED" or "EQUIP"
            equip:SetText(text)
            v20.equipCheck.Visible = visible
            local equip2 = v20.equip
            local enabled = not visible and not v21.busy
            equip2:SetEnabled(enabled)
            v20.againKeys.Set(v215)
            local v221 = v215 <= skins.Tickets()
            local v222 = v21.queue and 0 < #v21.queue

            if v222 then
                v20.again:SetText(string.format("NEXT  %d / %d", (v21.queueTotal - #v21.queue) + 1, v21.queueTotal))
                v20.again:SetStyle("Success")
                v20.againKeys.Frame.Visible = false
            elseif v221 then
                v20.again:SetText("OPEN AGAIN")
                v20.again:SetStyle("Success")
                v20.againKeys.Frame.Visible = true
            elseif a9.MenuManager.Has("Quests") then
                v20.again:SetText("GET TICKETS")
                v20.again:SetStyle("Primary")
                v20.againKeys.Frame.Visible = false
            else
                v20.again:SetText("OPEN AGAIN")
                v20.again:SetStyle("Dark")
                v20.againKeys.Frame.Visible = true
            end

            v20.again:SetEnabled(not v21.busy)
        end

        local function revealOrbs(a224, a225)
            --[[
              name: revealOrbs
              line: 731
              upvalues:
                count (ref,  index: 1)
                v21 (ref,  index: 2)
                v20 (copy, index: 3)
                ui (copy, index: 4)
                theme (copy, index: 5)
            ]]
            local rank = a225.rank

            task.delay(
                0.12,
                function()
                    --[[
                      line: 733
                      upvalues:
                        a224 (copy, index: 1)
                        count (ref,  index: 2)
                        v21 (ref,  index: 3)
                        v20 (copy, index: 4)
                        ui (copy, index: 5)
                        a225 (copy, index: 6)
                        theme (copy, index: 7)
                        rank (copy, index: 8)
                    ]]
                    if a224 ~= count or not v21 or not v20.reveal.Visible then
                        return
                    end

                    local v227 = math.max(ui.Scale, 0.01)
                    local at = (v20.revIcon.AbsolutePosition + (v20.revIcon.AbsoluteSize / 2) - v20.fxLayer.AbsolutePosition) / v227
                    local box = v20.revIcon.AbsoluteSize / v227 * Vector2.new(0.7, 0.5)
                    local colors = {a225.color, theme.Lighten(a225.color, 0.25)}
                    v20.fx:Burst(({4, 7, 10, 14})[rank] or 6, {kind = "orb", mode = "box", speed = 70, drag = 1.2, grav = -60, size = 20, lifeMin = 1.2, lifeMax = 2, base = 0.2, at = at, box = box, colors = colors})

                    if 3 <= rank then
                        local v231 = v21
                        local fx = v20.fx
                        local v233 = not (4 <= rank) and 4 or 7
                        v231.emitStop = fx:Emit(v233, {kind = "orb", mode = "box", speed = 30, drag = 0.8, grav = -70, size = 16, lifeMin = 1.6, lifeMax = 2.6, base = 0.3, at = at + Vector2.new(0, box.Y * 0.3), box = box, colors = colors})
                    end
                end
            )
        end

        local function showReveal(a235: number)
            --[[
              name: showReveal
              line: 748
              upvalues:
                v21 (ref,  index: 1)
                data (copy, index: 2)
                ui (copy, index: 3)
                v20 (copy, index: 4)
                setLines (copy, index: 5)
                count (ref,  index: 6)
                weaponIcon (copy, index: 7)
                theme (copy, index: 8)
                colors (copy, index: 9)
                SkinArt (copy, index: 10)
                a9 (copy, index: 11)
                weaponInfo (copy, index: 12)
                paintButtons (copy, index: 13)
                guiService (copy, index: 14)
            ]]
            local imageTransparency
            local imageTransparency2
            local result = v21.result
            local v239 = data.Get(result.skin)
            local rarity = data.Rarity
            local rarity2 = result.rarity or v239 and v239.rarity or "common"
            local v242 = rarity(rarity2)
            ui.Tween(v20.reel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0.5, 0, 0.5, 66)})
            ui.FadeOut(v20.reel, TweenInfo.new(0.25))
            setLines(v20.chevTop, 1, TweenInfo.new(0.2))
            setLines(v20.chevBot, 1, TweenInfo.new(0.2))
            v20.skip.Visible = false
            task.wait(0.22)

            if a235 ~= count then
                return
            end

            v20.reel.Visible = false
            v20.pointer.Visible = false
            v20.rays.ImageColor3 = v242.color
            v20.rays2.ImageColor3 = v242.color
            local tween = ui.Tween
            local rays = v20.rays
            local tweenInfo = TweenInfo.new(0.6)
            local v246 = {}

            if not (3 <= v242.rank) then
                imageTransparency = 0.78
            else
                imageTransparency = 0.6
            end

            v246.ImageTransparency = imageTransparency
            tween(rays, tweenInfo, v246)
            local tween2 = ui.Tween
            local rays2 = v20.rays2
            local tweenInfo2 = TweenInfo.new(0.6)
            local v250 = {}

            if not (3 <= v242.rank) then
                imageTransparency2 = 0.86
            else
                imageTransparency2 = 0.62
            end

            v250.ImageTransparency = imageTransparency2
            tween2(rays2, tweenInfo2, v250)
            v20.tint.ImageColor3 = v242.color
            local v251 = {ImageTransparency = 0.82}
            ui.Tween(v20.tint, TweenInfo.new(0.5), v251)
            v20.revGlow.ImageColor3 = v242.color
            v20.revGlow.ImageTransparency = not (3 <= v242.rank) and 0.5 or 0.4
            v20.reveal.Visible = true
            ui.Unfade(v20.reveal)
            ui.ResetFade(v20.reveal)
            local set = weaponIcon.Set
            local revIcon = v20.revIcon
            local v254 = if v239 then v239.weapon else nil
            set(revIcon, v254, {spin = true, glow = false, outline = true, outlineScale = 1.03, outlineTransparency = 0.35, skin = result.skin, outlineColor = v242.color:Lerp(Color3.new(1, 1, 1), 0.35)})
            v20.revIconScale.Scale = 0.55
            ui.Tween(v20.revIconScale, theme.Tween.Slam, {Scale = 1})
            v20.bannerGrad.Color = ColorSequence.new(theme.Lighten(v242.color, 0.12), v242.color:Lerp(colors.Void, 0.18))
            v20.bannerText.Text = v242.name
            v20.bannerText.TextColor3 = SkinArt.TextOn(v242.color)
            ui.Pop(v20.banner, 1.6, theme.Tween.Slam)
            v20.name.Text = not v239 and "?" or string.upper(v239.name)
            v20.name.TextColor3 = colors.Text
            v20.sub.Text = not v239 and ""
                or a9.Loc.T(string.upper(weaponInfo.Name(v239.weapon)) .. " SKIN")
            ui.Enter(v20.name, Vector2.new(0, 18), 0.08)
            ui.Enter(v20.sub, Vector2.new(0, 12), 0.14)

            if result.duplicate then
                local text
                local v256 = math.max(0, (math.floor((tonumber(result.refund) or 0))))
                local statusText = v20.statusText

                if not (0 < v256) then
                    text = "DUPLICATE"
                else
                    text = "DUPLICATE  ·  +" .. tostring(v256)
                end

                statusText.Text = text
                v20.statusText.TextColor3 = SkinArt.TICKET_COLOR
                v20.statusStroke.Color = SkinArt.TICKET_COLOR
                v20.statusTickets.Frame.Visible = 0 < v256
                v20.statusTickets.Label.Visible = false
            else
                v20.statusText.Text = "NEW!"
                v20.statusText.TextColor3 = theme.Lighten(colors.Success, 0.15)
                v20.statusStroke.Color = colors.Success
                v20.statusTickets.Frame.Visible = false
            end

            task.delay(
                0.3,
                function()
                    --[[
                      line: 814
                      upvalues:
                        a235 (copy, index: 1)
                        count (ref,  index: 2)
                        v20 (copy, index: 3)
                        ui (copy, index: 4)
                        theme (copy, index: 5)
                    ]]
                    if a235 == count then
                        v20.status.Visible = true
                        ui.Pop(v20.status, 0.6, theme.Tween.Slam)
                    end
                end
            )

            v20.status.Visible = false
            paintButtons()

            for v258, v259 in {v20.equip, v20.again, v20.done} do
                ui.Enter(v259.Instance, Vector2.new(0, 22), 0.2 + (v258 * 0.05))
            end

            if ui.Gamepad then
                task.delay(
                    0.3,
                    function()
                        --[[
                          line: 826
                          upvalues:
                            a235 (copy, index: 1)
                            count (ref,  index: 2)
                            v21 (ref,  index: 3)
                            guiService (copy, index: 4)
                            v20 (copy, index: 5)
                        ]]
                        if a235 == count and v21 then
                            guiService.SelectedObject = if v20.equip.Enabled then v20.equip.Instance else v20.again.Instance
                        end
                    end
                )
            end

            local rank = v242.rank

            task.delay(
                0.12,
                function()
                    --[[
                      line: 733
                      upvalues:
                        a235 (copy, index: 1)
                        count (ref,  index: 2)
                        v21 (ref,  index: 3)
                        v20 (copy, index: 4)
                        ui (copy, index: 5)
                        v242 (copy, index: 6)
                        theme (copy, index: 7)
                        rank (copy, index: 8)
                    ]]
                    if a235 ~= count or not v21 or not v20.reveal.Visible then
                        return
                    end

                    local v261 = math.max(ui.Scale, 0.01)
                    local at = (v20.revIcon.AbsolutePosition + (v20.revIcon.AbsoluteSize / 2) - v20.fxLayer.AbsolutePosition) / v261
                    local box = v20.revIcon.AbsoluteSize / v261 * Vector2.new(0.7, 0.5)
                    local colors = {v242.color, theme.Lighten(v242.color, 0.25)}
                    v20.fx:Burst(({4, 7, 10, 14})[rank] or 6, {kind = "orb", mode = "box", speed = 70, drag = 1.2, grav = -60, size = 20, lifeMin = 1.2, lifeMax = 2, base = 0.2, at = at, box = box, colors = colors})

                    if 3 <= rank then
                        local v265 = v21
                        local fx = v20.fx
                        local v267 = not (4 <= rank) and 4 or 7
                        v265.emitStop = fx:Emit(v267, {kind = "orb", mode = "box", speed = 30, drag = 0.8, grav = -70, size = 16, lifeMin = 1.6, lifeMax = 2.6, base = 0.3, at = at + Vector2.new(0, box.Y * 0.3), box = box, colors = colors})
                    end
                end
            )

            v21.phase = "reveal"
        end

        local function landing(a269: number)
            --[[
              name: landing
              line: 837
              upvalues:
                v21 (ref,  index: 1)
                data (copy, index: 2)
                M (copy, index: 3)
                skins (copy, index: 4)
                v20 (copy, index: 5)
                v55 (copy, index: 6)
                ui (copy, index: 7)
                theme (copy, index: 8)
                udim2FromOffset (copy, index: 9)
                a9 (copy, index: 10)
                count (ref,  index: 11)
                showReveal (copy, index: 12)
            ]]
            local v270
            local result = v21.result
            local v272 = data.Get(result.skin)
            local rarity = data.Rarity
            local rarity2 = result.rarity or v272 and v272.rarity or "common"
            local v275 = rarity(rarity2)
            local clampedValue = math.clamp(v275.rank, 1, 4)
            local v277 = M()
            skins.HoldTickets(nil)
            local keysShown = v21.keysShown
            local v279 = skins.Tickets()

            if type(result.tickets) == "number" then
                v279 = result.tickets
            end

            v20.setKeys(keysShown, true)
            v20.setKeys(v279)
            v270 = nil

            for _, v281 in v55 do
                if v281.k == 48 then
                    v270 = v281
                else
                    ui.Tween(v281.shade, TweenInfo.new(0.35), {BackgroundTransparency = math.min(v281.shade.BackgroundTransparency, 0.42)})
                end
            end

            if v270 then
                v270.holder.ZIndex = 7
                v270.stroke.Color = v275.color
                v270.stroke.Thickness = 2
                local v282 = {Transparency = 0.2}
                ui.Tween(v270.stroke, TweenInfo.new(0.25), v282)
                local v283 = {BackgroundTransparency = 1}
                ui.Tween(v270.shade, TweenInfo.new(0.15), v283)
                ui.Tween(v270.glow, TweenInfo.new(0.3), {ImageTransparency = 1 - math.min(0.78, v270.glowA + 0.22)})
                ui.Tween(v270.scale, theme.Tween.Slam, {Scale = 1.2})
            end

            local v284 = {BackgroundTransparency = 1}
            ui.Tween(v20.seam, TweenInfo.new(0.2), v284)
            v20.flash.BackgroundColor3 = v275.color
            v20.flash.BackgroundTransparency = ({0.84, 0.78, 0.7, 0.62})[clampedValue] or 0.8
            local v285 = {BackgroundTransparency = 1}
            ui.Tween(v20.flash, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v285)
            v20.ring.ImageColor3 = v275.color
            v20.ring.Position = UDim2.new(0.5, 0, 0.5, 6)
            v20.ring.Size = udim2FromOffset(90, 90)
            v20.ring.ImageTransparency = 0.2
            local v286 = ({380, 480, 640, 820})[clampedValue] or 480
            ui.Tween(v20.ring, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(v286, v286)})
            local colors = {v275.color, theme.Lighten(v275.color, 0.25)}
            v20.fx:Burst(({8, 12, 18, 26})[clampedValue] or 10, {kind = "orb", mode = "box", drag = 1.8, grav = -50, lifeMin = 0.9, lifeMax = 1.6, base = 0.12, box = Vector2.new(v277.cardW * 1.1, v277.cardH * 0.9), speed = ({150, 180, 220, 260})[clampedValue]
                or 180, colors = colors, size = ({18, 20, 24, 26})[clampedValue] or 20})

            if 3 <= clampedValue then
                v20.rays.ImageColor3 = v275.color
                v20.rays.ImageTransparency = 0.5
                v20.rays2.ImageColor3 = v275.color
                v20.rays2.ImageTransparency = 0.6
                local fx = v20.fx
                local v289 = not (4 <= clampedValue) and 7 or 12
                local v290 = {kind = "orb", mode = "box", speed = 60, drag = 1, grav = -80, size = 14, lifeMin = 1.4, lifeMax = 2.2, base = 0.25, box = Vector2.new(v277.cardW * 1.6, v277.cardH * 0.7), colors = colors}
                fx:Burst(v289, v290)
            end

            if 4 <= clampedValue then
                ui.Shake(v20.reel, 12)
            end

            if not (4 <= clampedValue) then
                if clampedValue == 3 then
                    a9.Sounds.Play("Drop_Open_Golden")
                    a9.Sounds.Play("Reward")
                elseif clampedValue == 2 then
                    a9.Sounds.Play("Card_Reveal")
                    a9.Sounds.Play("Drop_Open_Burst")
                else
                    a9.Sounds.Play("Card_Reveal")
                end
            else
                a9.Sounds.Play("NewItem_Fanfare")
                a9.Sounds.Play("Drop_Open_Golden")
            end

            local taskWait = task.wait
            local v292 = not (3 <= clampedValue) and 0.75 or 0.95
            taskWait(v292)

            if a269 ~= count or not v21 then
                return
            end

            showReveal(a269)
        end

        local function resetReel()
            --[[
              name: resetReel
              line: 926
              upvalues:
                M (copy, index: 1)
                ui (copy, index: 2)
                v20 (copy, index: 3)
                clearSlots (copy, index: 4)
                v55 (copy, index: 5)
                makeSlot (copy, index: 6)
            ]]
            local v294 = M()
            ui.Unfade(v20.reel)
            clearSlots()
            v20.reel.Visible = true
            v20.strip.Size = UDim2.fromScale(1, 1)
            local v295 = ui.CanvasSize()

            for _ = 1, math.ceil(v295.X / (v294.cardW + v294.gap)) + 3 do
                table.insert(v55, (makeSlot(v294)))
            end

            ui.ResetFade(v20.reel)
        end

        local function startSpin(a298: number)
            --[[
              name: startSpin
              line: 943
              upvalues:
                M (copy, index: 1)
                v21 (ref,  index: 2)
                random (copy, index: 3)
                resetReel (copy, index: 4)
                ui (copy, index: 5)
                v20 (copy, index: 6)
                setLines (copy, index: 7)
                landing (copy, index: 8)
            ]]
            local v299 = M()
            local stride = v299.cardW + v299.gap
            v21.stride = stride
            local v301 = ((random:NextNumber() * 2) - 1) * v299.cardW * 0.36

            if math.abs(v301) < v299.cardW * 0.08 then
                local v302 = v299.cardW * 0.12
                local v303 = not (v301 < 0) and 1 or -1
                v301 = v302 * v303
            end

            local v304 = 3 * stride
            v21.seg = {at = 0, dur = 5.4, from = v304, to = (48 * stride) + v301}
            v21.lastIdx = 3
            v21.lastTickX, v21.lastTickAt = v304, os.clock()
            v21.x = v304
            v21.speed = 0
            v21.frozen = false
            resetReel()
            local v305 = ui.CanvasSize()
            v21.sweepFrom = v305.X * 0.5
            v21.sweepAt = os.clock()
            v20.reel.Position = UDim2.new(0.5, v21.sweepFrom, 0.5, 6)
            v20.band.BackgroundTransparency = 1
            local v306 = {BackgroundTransparency = 0}
            ui.Tween(v20.band, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v306)
            v20.pointer.Visible = true
            v20.seam.BackgroundTransparency = 1
            local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.18)
            setLines(v20.chevTop, 0.15, tweenInfo)
            setLines(v20.chevBot, 0.15, tweenInfo)
            v21.phase = "spin"
            v21.spinAt = os.clock()

            v21.onLanded = function()
                --[[
                  line: 973
                  upvalues:
                    landing (copy, index: 1)
                    a298 (copy, index: 2)
                ]]
                landing(a298)
            end

            v20.skip.Visible = true
        end

        local function intro(a309: number)
            --[[
              name: intro
              line: 979
              upvalues:
                data (copy, index: 1)
                v21 (ref,  index: 2)
                skins (copy, index: 3)
                M (copy, index: 4)
                v20 (copy, index: 5)
                ui (copy, index: 6)
                SkinArt (copy, index: 7)
                udim2FromOffset (copy, index: 8)
                a9 (copy, index: 9)
                count (ref,  index: 10)
                distinct (copy, index: 11)
                weaponIcon (copy, index: 12)
                v56 (copy, index: 13)
                takeIcon (copy, index: 14)
                startSpin (copy, index: 15)
            ]]
            local v310
            local v311
            local crate = data.Crate(v21.crateId)
            local accent = skins.CrateLook(v21.crateId).accent
            local v314 = M()

            for _, child in v20.crateHolder:GetChildren() do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end

            if crate and crate.id == "tanqr" then
                ui.Image(ui.Assets.Shop.TanqrCrate, {Name = "Crate", ZIndex = 8, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = v20.crateHolder})
                v310 = nil
            else
                v310 = SkinArt.Crate({ZIndex = 8, Crate = crate, Accent = accent, Size = v314.crate, Parent = v20.crateHolder})

                if v310 and v310.Glow then
                    v310.Glow.ImageTransparency = 1
                end
            end

            ui.ResetFade(v20.crateHolder)
            v20.crateHolder.Visible = true
            v20.crateHolder.Rotation = 0
            v20.crateHolder.Position = UDim2.fromScale(0.5, 0.5)
            v20.crateScale.Scale = 0.6
            ui.FadeIn(v20.crateHolder, TweenInfo.new(0.16))
            local v317 = {Scale = 1}
            ui.Tween(v20.crateScale, TweenInfo.new(0.33999999999999997, Enum.EasingStyle.Back, Enum.EasingDirection.Out), v317)
            v20.crateLight.ImageColor3 = accent
            v20.crateLight.Size = udim2FromOffset(v314.crate * 1.4, v314.crate * 1.4)
            v20.crateLight.ImageTransparency = 1
            ui.Tween(v20.crateLight, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 0.55, Size = udim2FromOffset(v314.crate * 2.3, v314.crate * 2.3)})
            a9.Sounds.Play("Drop_Rattle")
            task.wait(0.3)

            if a309 ~= count then
                return
            end

            v21.shakeAt = os.clock()
            v21.shakePh = 0
            local v318 = {ImageTransparency = 0.32}
            ui.Tween(v20.crateLight, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), v318)
            local v319 = distinct(v21.items)
            local v320 = {}
            local timestamp = os.clock()

            while true do
                local count2 = 0
                v311 = true

                for _, skin in v319 do
                    if not v320[skin] then
                        if const v325 = data.Get(skin) then
                            local v326, v327, v328 = false, false, false

                            if weaponIcon.IsFetched(v325.weapon, skin) then
                                if not (count2 < 2) then
                                    v328 = true
                                elseif const v329 = v56[skin] then
                                    if #v329 ~= 0 then
                                        v327 = true
                                    else
                                        v326 = true
                                    end
                                else
                                    v326 = true
                                end
                            else
                                v328 = true
                            end

                            if v326 then
                                local v330 = takeIcon(skin)
                                v330.Parent = nil
                                v56[skin] = v56[skin] or {}
                                table.insert(v56[skin], v330)
                                v327 = true
                            end

                            if v327 then
                                v320[skin] = true
                                count2 += 1
                            end

                            if v328 then
                                v311 = false
                            end
                        else
                            v320[skin] = true
                        end
                    end
                end

                local v331, v332, v333 = false, false, false
                local elapsedTime = os.clock() - timestamp

                if v311 then
                    if 0.5 <= elapsedTime then
                        v333 = true
                    else
                        v331 = true
                    end
                else
                    v331 = true
                end

                if v331 then
                    if 1.2 <= elapsedTime then
                        v333 = true
                    else
                        task.wait()

                        if a309 ~= count then
                            v332 = true
                        elseif not v21 then
                            v332 = true
                        end
                    end
                end

                if v332 then
                    return
                end

                if v333 then
                    v21.shakeAt = nil
                    v20.crateHolder.Rotation = 0
                    v20.crateHolder.Position = UDim2.fromScale(0.5, 0.5)

                    if v310 and v310.SetOpen then
                        v310.SetOpen()
                    end

                    a9.Sounds.Play("Drop_Open")
                    v20.flash.BackgroundColor3 = accent
                    v20.flash.BackgroundTransparency = 0.62
                    local v335 = {BackgroundTransparency = 1}
                    ui.Tween(v20.flash, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v335)
                    v20.ring.ImageColor3 = accent
                    v20.ring.Position = UDim2.fromScale(0.5, 0.5)
                    v20.ring.Size = udim2FromOffset(v314.crate * 0.6, v314.crate * 0.6)
                    v20.ring.ImageTransparency = 0.35
                    ui.Tween(v20.ring, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(760, 760)})
                    ui.Tween(v20.crateLight, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(v314.crate * 3.8, v314.crate * 3.8)})
                    local v336 = {Scale = 1.22}
                    ui.Tween(v20.crateScale, TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v336)
                    ui.Tween(v20.crateHolder, TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, -24)})
                    ui.FadeOut(v20.crateHolder, TweenInfo.new(0.22))

                    task.delay(
                        0.28,
                        function()
                            --[[
                              line: 1068
                              upvalues:
                                a309 (copy, index: 1)
                                count (ref,  index: 2)
                                v20 (copy, index: 3)
                                ui (copy, index: 4)
                            ]]
                            if a309 == count then
                                v20.crateHolder.Visible = false
                                ui.Unfade(v20.crateHolder)
                            end
                        end
                    )

                    startSpin(a309)

                    return
                end
            end
        end

        local function finish(a338: boolean)
            --[[
              name: finish
              line: 1077
              upvalues:
                v21 (ref,  index: 1)
                count (ref,  index: 2)
                skins (copy, index: 3)
                renderSteppedConnection (ref,  index: 4)
                v208 (ref,  index: 5)
                v20 (copy, index: 6)
                guiService (copy, index: 7)
                ui (copy, index: 8)
                theme (copy, index: 9)
                weaponIcon (copy, index: 10)
                clearSlots (copy, index: 11)
                v56 (copy, index: 12)
            ]]
            if not v21 then
                return
            end

            count += 1
            local v339 = v21
            v21 = nil
            skins.HoldTickets(nil)

            if renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil
            end

            if v208 then
                v208()
                v208 = nil
            end

            v20.fx:Clear()
            v20.crateHolder.Visible = false
            local selectedObject = guiService.SelectedObject

            if selectedObject and selectedObject:IsDescendantOf(v20.sg) then
                guiService.SelectedObject = nil
            end

            ui.Tween(v20.dim, theme.Tween.Close, {BackgroundTransparency = 1})

            task.delay(
                0.13,
                function()
                    --[[
                      line: 1100
                      upvalues:
                        v21 (ref,  index: 1)
                        v20 (copy, index: 2)
                        weaponIcon (copy, index: 3)
                        clearSlots (copy, index: 4)
                        v56 (copy, index: 5)
                    ]]
                    if v21 == nil then
                        v20.sg.Enabled = false
                        v20.reveal.Visible = false
                        weaponIcon.Set(v20.revIcon, nil)
                        clearSlots()

                        for _, v342 in v56 do
                            for _, v344 in v342 do
                                v344:Destroy()
                            end
                        end

                        table.clear(v56)
                    end
                end
            )

            if v339.onClose then
                task.spawn(v339.onClose, a338)
            end
        end

        function crateOpen.Play(crateId, result, options)
            --[[
              name: Play
              line: 1122
              upvalues:
                data (copy, index: 1)
                v19 (ref,  index: 2)
                build (copy, index: 3)
                skins (copy, index: 4)
                v21 (ref,  index: 5)
                count (ref,  index: 6)
                makeItems (copy, index: 7)
                weaponIcon (copy, index: 8)
                distinct (copy, index: 9)
                v20 (copy, index: 10)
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

            if not v19 then
                build()
            end

            local v348 = options or {}
            local v349 = skins.CrateLook(crateId)
            local v350 = v348.free and 0 or skins.CratePrice(crateId)
            local v351 = v21 == nil
            count += 1
            local v352 = count

            if v21 and v21.emitStop then
                v21.emitStop()
            end

            v21 = v21 or {}
            v21.emitStop = nil
            v21.crateId = crateId
            v21.result = result
            v21.busy = false
            v21.shakeAt = nil
            v21.sweepAt = nil
            local v353 = v21
            v353.onClose = v21.onClose or v348.onClose

            if type(v348.queue) ~= "table" then
                if not v348.fromQueue then
                    v21.queue = nil
                end
            else
                v21.queue = table.clone(v348.queue)
                v21.queueTotal = #v348.queue + 1
            end

            v21.items = makeItems(crateId, result.skin)
            weaponIcon.PreloadSkins((distinct(v21.items)))
            local v354 = v21
            local v355 = tonumber(v348.keysBefore) or skins.Tickets() + v350
            v354.keysShown = math.max(0, v355 - v350)
            skins.HoldTickets(v21.keysShown)
            v20.keys.Set(v21.keysShown)
            layout()
            v20.title.Text = v349.name
            v20.reveal.Visible = false
            weaponIcon.Set(v20.revIcon, nil)
            v20.rays.ImageTransparency = 1
            v20.rays2.ImageTransparency = 1
            v20.washGrad.Color = ColorSequence.new(colors.Void, v349.accent:Lerp(colors.Void, 0.55))
            v20.tint.ImageColor3 = v349.accent
            v20.tint.ImageTransparency = 0.92

            if v351 then
                v20.sg.Enabled = true
                v20.dim.BackgroundTransparency = 1
                local v356 = {BackgroundTransparency = 0.2}
                ui.Tween(v20.dim, TweenInfo.new(0.3), v356)
                v20.wash.BackgroundTransparency = 1
                local v357 = {BackgroundTransparency = 0}
                ui.Tween(v20.wash, TweenInfo.new(0.5), v357)
                v20.vignette.ImageTransparency = 1
                local v358 = {ImageTransparency = 0.12}
                ui.Tween(v20.vignette, TweenInfo.new(0.4), v358)
                ui.Enter(v20.title, Vector2.new(0, -14), 0)
                ui.Enter(v20.kicker, Vector2.new(0, -10), 0)
                bindKeys()
                renderSteppedConnection = runService.RenderStepped:Connect(onRender)
                v20.reel.Visible = false
                v20.pointer.Visible = false
                v21.phase = "intro"
                v20.skip.Visible = false
                task.spawn(intro, v352)
            else
                v20.crateHolder.Visible = false
                startSpin(v352)
            end

            return true
        end

        function crateOpen.IsPlaying()
            --[[
              name: IsPlaying
              line: 1194
              upvalues:
                v21 (ref, index: 1)
            ]]
            return v21 ~= nil
        end

        function crateOpen.Skip()
            --[[
              name: Skip
              line: 1197
              upvalues:
                v21 (ref,  index: 1)
                reelX (copy, index: 2)
                a9 (copy, index: 3)
            ]]
            if not v21 or v21.phase ~= "spin" then
                return
            end

            local at = os.clock() - v21.spinAt
            local seg = v21.seg

            if (seg.at + seg.dur) - 0.5 <= at then
                return
            end

            local from = reelX(at)
            v21.seg = {dur = 0.45, at = at, from = from, to = seg.to}
            a9.Sounds.Play("Whoosh")
        end

        function crateOpen.Stop()
            --[[
              name: Stop
              line: 1211
              upvalues:
                finish (copy, index: 1)
            ]]
            finish(false)
        end

        function crateOpen.Back()
            --[[
              name: Back
              line: 1215
              upvalues:
                v21 (ref,  index: 1)
                crateOpen (copy, index: 2)
                a9 (copy, index: 3)
                finish (copy, index: 4)
            ]]
            if not v21 then
                return false
            end

            if v21.phase == "spin" then
                crateOpen.Skip()
            elseif v21.phase == "reveal" then
                a9.Sounds.Play("Close")
                finish(false)
            end

            return true
        end

        function crateOpen.Select()
            --[[
              name: Select
              line: 1227
              upvalues:
                v21 (ref,  index: 1)
                v20 (copy, index: 2)
            ]]
            if not v21 or v21.phase ~= "reveal" then
                return nil
            end

            if v20.equip.Enabled then
                return v20.equip.Instance
            end

            return v20.again.Instance
        end

        local function wire()
            --[[
              name: wire
              line: 1235
              upvalues:
                v20 (copy, index: 1)
                v21 (ref,  index: 2)
                crateOpen (copy, index: 3)
                a9 (copy, index: 4)
                finish (copy, index: 5)
                data (copy, index: 6)
                paintButtons (copy, index: 7)
                skins (copy, index: 8)
                ui (copy, index: 9)
                count (ref,  index: 10)
            ]]
            v20.catcher.Activated:Connect(
                function()
                    --[[
                      line: 1236
                      upvalues:
                        v21 (ref,  index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    if v21 and v21.phase == "spin" then
                        crateOpen.Skip()
                    end
                end
            )

            v20.skip.Activated:Connect(
                function()
                    --[[
                      line: 1241
                      upvalues:
                        a9 (copy, index: 1)
                        crateOpen (copy, index: 2)
                    ]]
                    a9.Sounds.Play("Click")
                    crateOpen.Skip()
                end
            )

            v20.done.Activated:Connect(
                function()
                    --[[
                      line: 1245
                      upvalues:
                        finish (copy, index: 1)
                    ]]
                    finish(false)
                end
            )

            v20.equip.Activated:Connect(
                function()
                    --[[
                      line: 1248
                      upvalues:
                        v21 (ref,  index: 1)
                        data (copy, index: 2)
                        paintButtons (copy, index: 3)
                        skins (copy, index: 4)
                        a9 (copy, index: 5)
                        ui (copy, index: 6)
                        v20 (copy, index: 7)
                    ]]
                    if not v21 or v21.busy then
                        return
                    end

                    local v363 = data.Get(v21.result.skin)
                    if not v363 then
                        return
                    end

                    v21.busy = true
                    paintButtons()
                    local v364, v365 = skins.Equip(v363.weapon, v363.id)

                    if v21 then
                        v21.busy = false
                    end

                    if v364 then
                        a9.Sounds.Play("Equip")
                        ui.Bump(v20.equip.Instance, 0.08)
                    else
                        a9.Sounds.Play("Error")
                        ui.Shake(v20.equip.Instance, 6)
                        a9.Toast(v365 or "Couldn't equip that", "error")
                    end

                    paintButtons()
                end
            )

            v20.again.Activated:Connect(
                function()
                    --[[
                      line: 1272
                      upvalues:
                        v21 (ref,  index: 1)
                        a9 (copy, index: 2)
                        count (ref,  index: 3)
                        ui (copy, index: 4)
                        v20 (copy, index: 5)
                        crateOpen (copy, index: 6)
                        skins (copy, index: 7)
                        finish (copy, index: 8)
                        paintButtons (copy, index: 9)
                    ]]
                    if not v21 or v21.busy then
                        return
                    end

                    if v21.queue and 0 < #v21.queue then
                        local removedValue = table.remove(v21.queue, 1)
                        a9.Sounds.Play("Click")
                        local v367 = count
                        ui.FadeOut(v20.reveal, TweenInfo.new(0.18))
                        local v368 = {ImageTransparency = 1}
                        ui.Tween(v20.rays, TweenInfo.new(0.2), v368)
                        local v369 = {ImageTransparency = 1}
                        ui.Tween(v20.rays2, TweenInfo.new(0.2), v369)
                        task.wait(0.2)

                        if v367 ~= count or not v21 then
                            return
                        end

                        crateOpen.Play(v21.crateId, removedValue, {free = true, fromQueue = true})

                        return
                    end

                    local v370 = skins.CratePrice(v21.crateId)

                    if skins.Tickets() < v370 then
                        if a9.MenuManager.Has("Quests") then
                            a9.Sounds.Play("Click")
                            finish(true)

                            return
                        end

                        a9.Sounds.Play("Error")
                        ui.Shake(v20.again.Instance, 6)
                        a9.Toast(string.format("You need %d more tickets", v370 - skins.Tickets()), "warning")

                        return
                    end

                    v21.busy = true
                    paintButtons()
                    local keysBefore = skins.Tickets()
                    local v372, v373 = skins.Open(v21.crateId)

                    if not v21 then
                        return
                    end

                    v21.busy = false

                    if not v372 then
                        a9.Sounds.Play("Error")
                        ui.Shake(v20.again.Instance, 6)
                        a9.Toast(tostring(v373), "error")
                        paintButtons()

                        return
                    end

                    a9.Sounds.Play("Click")
                    local v374 = count
                    ui.FadeOut(v20.reveal, TweenInfo.new(0.18))
                    local v375 = {ImageTransparency = 1}
                    ui.Tween(v20.rays, TweenInfo.new(0.2), v375)
                    local v376 = {ImageTransparency = 1}
                    ui.Tween(v20.rays2, TweenInfo.new(0.2), v376)
                    task.wait(0.2)

                    if v374 ~= count or not v21 then
                        return
                    end

                    crateOpen.Play(v21.crateId, v373, {keysBefore = keysBefore})
                end
            )

            skins.Changed:Connect(
                function()
                    --[[
                      line: 1331
                      upvalues:
                        v21 (ref,  index: 1)
                        paintButtons (copy, index: 2)
                    ]]
                    if v21 and v21.phase == "reveal" then
                        paintButtons()
                    end
                end
            )
        end

        local play = crateOpen.Play

        crateOpen.Play = function(a378, a379, a380)
            --[[
              line: 1340
              upvalues:
                v19 (ref,  index: 1)
                play (copy, index: 2)
                wire (copy, index: 3)
            ]]
            local v381 = v19
            local v382 = play(a378, a379, a380)

            if v19 and not v381 then
                wire()
            end

            return v382
        end

        ui.LayoutChanged:Connect(
            function()
                --[[
                  line: 1348
                  upvalues:
                    v19 (ref,  index: 1)
                    v21 (ref,  index: 2)
                    layout (copy, index: 3)
                ]]
                if v19 and v21 then
                    layout()
                end
            end
        )

        a9.Debug.crateOpen = function(a383, a384, a385)
            --[[
              line: 1356
              upvalues:
                data (copy, index: 1)
                crateOpen (copy, index: 2)
                Wallet (copy, index: 3)
                skins (copy, index: 4)
                v19 (ref,  index: 5)
                v20 (copy, index: 6)
                v21 (ref,  index: 7)
                v55 (copy, index: 8)
                count2 (ref,  index: 9)
            ]]
            local viewports
            local x

            if a383 == "play" then
                local skin

                if type(a384) ~= "string" then
                    skin = "musket_frostbite"
                else
                    skin = a384
                end

                local v389 = data.Get(skin)
                local play = crateOpen.Play
                local v391 = if v389 and v389.crate then v389.crate else "longnight"
                local refund
                local v393 = {refundKind = "tickets", skin = skin, rarity = v389 and v389.rarity, duplicate = a385 == true}

                if a385 ~= true then
                    refund = 0
                else
                    local duplicateTickets = Wallet.DUPLICATE_TICKETS
                    local rarity = v389 and v389.rarity or "common"
                    refund = duplicateTickets[rarity] or 1
                end

                v393.refund = refund
                v393.tickets = skins.Tickets()
                play(v391, v393, {free = true})
            elseif a383 == "play3" then
                local v396
                local crate = data.Crate

                if type(a384) ~= "string" then
                    v396 = "longnight"
                else
                    v396 = a384
                end

                local v398 = crate(v396)

                if v398 and 0 < #v398.skins then
                    local random = Random.new()
                    local queue = {}

                    for index = 1, 3 do
                        local refund
                        local skin = data.Roll(v398.id, random)
                        local v404 = data.Get(skin)
                        local v405 = {refundKind = "tickets", skin = skin, rarity = v404 and v404.rarity, duplicate = index == 3}

                        if index == 3 then
                            local duplicateTickets = Wallet.DUPLICATE_TICKETS
                            local rarity = v404 and v404.rarity or "common"
                            refund = duplicateTickets[rarity] or 1
                        else
                            refund = 0
                        end

                        v405.refund = refund
                        queue[index] = v405
                    end

                    local removedValue = table.remove(queue, 1)
                    crateOpen.Play(v398.id, removedValue, {free = true, queue = queue})
                end
            elseif a383 == "skip" then
                crateOpen.Skip()
            elseif a383 == "stop" then
                crateOpen.Stop()
            elseif a383 == "back" then
                crateOpen.Back()
            elseif v19 and (a383 == "equip" or a383 == "again" or a383 == "done") then
                local v409

                if a383 ~= "equip" then
                    v409 = if a383 == "again" then v20.again else v20.done
                else
                    v409 = v20.equip
                end

                if v409.Enabled then
                    v409.Activated:Fire()
                end
            end

            local v410 = 0

            if v19 then
                viewports = v410

                for _, descendant in v20.sg:GetDescendants() do
                    if descendant:IsA("ViewportFrame") then
                        viewports += 1
                    end
                end
            else
                viewports = v410
            end

            local v413 = {}
            local playing = v21 ~= nil
            v413.playing = playing
            local phase = v21 and v21.phase or false
            v413.phase = phase
            v413.skin = v21 and v21.result.skin or false

            if not v21 or not v21.x then
                x = false
            else
                x = math.floor(v21.x)
                x = x or false
            end

            v413.x = x
            v413.slots = #v55
            v413.iconsBuilt = count2
            v413.viewports = viewports
            v413.equip = v19 and v20.equip.Label.Text or false
            v413.again = v19 and v20.again.Label.Text or false
            v413.keysShown = v19 and v20.keys.Label.Text or false

            return v413
        end
    end)
}