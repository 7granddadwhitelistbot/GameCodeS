local runService = game:GetService("RunService")
local Fx = require(script.Parent.Parent:WaitForChild("Fx"))
local v3 = {}
local v4 = {"tickets", "shards", "tickets", "tickets", "shards", "tickets"}
local v5 = {shards = Color3.fromRGB(158, 96, 240), tickets = Color3.fromRGB(44, 156, 240)}
local v6 = {shards = Color3.fromRGB(60, 28, 132), tickets = Color3.fromRGB(12, 54, 126)}
local backgroundColor3 = Color3.fromRGB(255, 246, 214)
local imageColor3 = Color3.fromRGB(255, 196, 90)
local textColor3 = Color3.fromRGB(255, 214, 104)

function v3.Init(a10)
    --[[
      name: Init
      line: 55
      upvalues:
        v4 (copy, index: 1)
        v5 (copy, index: 2)
        v6 (copy, index: 3)
        imageColor3 (copy, index: 4)
        backgroundColor3 (copy, index: 5)
        textColor3 (copy, index: 6)
        Fx (copy, index: 7)
        runService (copy, index: 8)
    ]]
    local wheelDisc
    local wheelRim
    local wheelHub
    local wheelPointer
    local wheelArc
    local wheelWedge
    local parent
    local landing
    local parent2
    local _, _

    do
        local function prizeName(a23)
            --[[
              name: prizeName
              line: 301
            ]]
            if a23.kind ~= "tickets" then
                return string.format("%d ITEM SHARDS", a23.amount)
            end

            local stringFormat = string.format
            local amount = a23.amount
            local v26 = a23.amount ~= 1 and "TICKETS" or "TICKET"

            return stringFormat("%d CRATE %s", amount, v26)
        end
    end

    local ui = a10.UI
    local theme = a10.Theme
    local weaponInfo = a10.WeaponInfo
    local wallet = a10.Wallet
    local rules = wallet.Rules
    local segments = rules.WHEEL.segments
    local maxValue = #segments
    local v34 = 360 / maxValue
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local anchorPoint = Vector2.new(0.5, 0.5)

    do
        local function art(iconKey)
            --[[
              name: art
              line: 66
              upvalues:
                ui (copy, index: 1)
            ]]
            local icon = ui.Assets.Icons and ui.Assets.Icons[iconKey]

            if type(icon) == "string" and icon ~= "" then
                return icon
            end

            return nil
        end
    end

    local v42 = {}
    local wheelDisc2 = ui.Assets.Icons and ui.Assets.Icons.WheelDisc

    if type(wheelDisc2) ~= "string" or wheelDisc2 == "" then
        wheelDisc = nil
    else
        wheelDisc = wheelDisc2
    end

    do
        v42.disc = wheelDisc
        local wheelRim2 = ui.Assets.Icons and ui.Assets.Icons.WheelRim

        if type(wheelRim2) ~= "string" or wheelRim2 == "" then
            wheelRim = nil
        else
            wheelRim = wheelRim2
        end
    end

    do
        v42.rim = wheelRim
        local wheelHub2 = ui.Assets.Icons and ui.Assets.Icons.WheelHub

        if type(wheelHub2) ~= "string" or wheelHub2 == "" then
            wheelHub = nil
        else
            wheelHub = wheelHub2
        end
    end

    do
        v42.hub = wheelHub
        local wheelPointer2 = ui.Assets.Icons and ui.Assets.Icons.WheelPointer

        if type(wheelPointer2) ~= "string" or wheelPointer2 == "" then
            wheelPointer = nil
        else
            wheelPointer = wheelPointer2
        end
    end

    do
        v42.pointer = wheelPointer
        local wheelArc2 = ui.Assets.Icons and ui.Assets.Icons.WheelArc

        if type(wheelArc2) ~= "string" or wheelArc2 == "" then
            wheelArc = nil
        else
            wheelArc = wheelArc2
        end
    end

    do
        v42.arc = wheelArc
        local wheelWedge2 = ui.Assets.Icons and ui.Assets.Icons.WheelWedge

        if type(wheelWedge2) ~= "string" or wheelWedge2 == "" then
            wheelWedge = nil
        else
            wheelWedge = wheelWedge2
        end
    end

    v42.wedge = wheelWedge
    local v49 = maxValue == #v4

    for v50, segment in segments do
        if segment.kind ~= v4[v50] then
            v49 = false
        end
    end

    local art = v42.disc ~= nil and v49

    do
        local function segColor(a54)
            --[[
              name: segColor
              line: 78
              upvalues:
                v5 (copy, index: 1)
                colors (copy, index: 2)
            ]]
            return v5[a54.kind] or colors.Accent
        end
    end

    local v55 = ui.Window(
        {
            Name = "Wheel",
            Title = "DAILY SPIN",
            Subtitle = "Crate tickets and item shards",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Size = udim2FromOffset(1000, 660),
            Parent = a10.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 91
                  upvalues:
                    a10 (copy, index: 1)
                ]]
                a10.MenuManager.Close("Wheel")
            end)
        }
    )
    local v56 = wallet.Counters(
        v55.Header,
        {
            plus = {
                tickets = (function()
                    --[[
                      name: tickets
                      line: 98
                      upvalues:
                        a10 (copy, index: 1)
                    ]]
                    a10.MenuManager.Open("Quests")
                end)
            }
        }
    )
    local parent3 = ui.Panel({Name = "WheelPanel", BackgroundTransparency = 0.25, ClipsDescendants = true, Size = udim2FromOffset(540, 540), Parent = v55.Content})
    local v58 = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ImageColor3 = colors.Gold, Parent = parent3})
    local v59 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.8, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.15, 1.15), ImageColor3 = colors.Gold, Parent = parent3})
    local parent4 = ui.new("Frame", {Name = "Stage", ZIndex = 2, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(520, 520), Parent = parent3})
    local scaleObj = ui.GetScaleObj(parent4, "Fit")

    do
        local function at(a63: number, a64: number)
            --[[
              name: at
              line: 110
            ]]
            return UDim2.new(0.5, a63, 0.5, a64)
        end
    end

    if art then
        parent = ui.Image(v42.disc, {Name = "Disc", ZIndex = 2, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(520, 520), Parent = parent4})
    else
        parent = ui.new("Frame", {Name = "Disc", ZIndex = 2, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(447.2, 447.2), BackgroundColor3 = Color3.new(1, 1, 1), Parent = parent4})
        ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent})
        ui.Gradient(colors.PanelHi, colors.Void:Lerp(colors.Panel, 0.4), 90).Parent = parent
    end

    local v65 = if v42.wedge and maxValue == 6 then ui.Image(v42.wedge, {Name = "Flash", ImageTransparency = 1, ZIndex = 3, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(520, 520), Parent = parent4}) else nil
    local v66 = {}

    if not art then
        for _ = 1, maxValue do
            do
                local parent5 = ui.new("Frame", {Name = "Spoke", BackgroundTransparency = 0.2, BorderSizePixel = 0, ZIndex = 3, AnchorPoint = anchorPoint, Size = udim2FromOffset(6, 144.39999999999998), BackgroundColor3 = colors.Gold, Parent = parent4})
                ui.Corner(3).Parent = parent5
                table.insert(v66, parent5)
            end
        end
    end

    local function stackCount(segment)
        --[[
          name: stackCount
          line: 136
          upvalues:
            segments (copy, index: 1)
        ]]
        if segment.amount <= 3 then
            return (math.max(1, segment.amount))
        end

        local v71 = 1

        for _, segment2 in segments do
            if segment2.kind == segment.kind and segment2.amount < segment.amount then
                v71 += 1
            end
        end

        return (math.min(3, v71))
    end

    local v74 = {}

    for v75, seg in segments do
        do
            local ui2 = ui.new("Frame", {ZIndex = 4, Name = "Prize" .. v75, AnchorPoint = anchorPoint, Size = udim2FromOffset(120, 120), Parent = parent4})
            local ui3 = nil

            if not art then
                local v79 = v5[seg.kind] or colors.Accent
                ui3 = ui.new("Frame", {Name = "Plate", ZIndex = 4, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(108, 108), BackgroundColor3 = Color3.new(1, 1, 1), Parent = ui2})
                ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = ui3})

                local gradient = ui.Gradient
                local v81 = v6[seg.kind] or v79:Lerp(colors.Void, 0.5)
                gradient(v79, v81, 90).Parent = ui3
                ui.Stroke(colors.Gold, 3, 0.15).Parent = ui3
            end

            do
                local v82 = stackCount(seg)
                local v83 = 3 <= v82 and 54 or v82 ~= 2 and 66 or 58

                for index = 1, v82 do
                    do
                        local v85 = index - (v82 + 1) / 2
                        local icon = wallet.Icon
                        local kind = seg.kind
                        local v88 = {AnchorPoint = anchorPoint, Position = UDim2.new(0.5, (v85 * v83) * 0.36, 0.5, (math.abs(v85) * 5) + -12), ZIndex = v82 + 5 - math.floor((math.abs(v85) * 2) + 0.5), Parent = ui2}
                        icon(kind, v83, v88).Rotation = v85 * 14
                    end
                end
            end

            do
                local parent6 = ui.new("TextLabel", {Name = "Amount", AutoLocalize = false, TextSize = 34, ZIndex = 9, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 18), Size = udim2FromOffset(110, 34), Text = tostring(seg.amount), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = ui2})
                ui.TextStroke(Color3.fromRGB(24, 8, 10), 3, 0).Parent = parent6
            end

            do
                local v90 = {frame = ui2, base = (v75 - 1) * v34, seg = seg, plate = ui3, scale = ui.CenterScale(ui2, "Win")}
                table.insert(v74, v90)
            end
        end
    end

    local parent7 = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 10, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(447.2, 447.2), BackgroundColor3 = colors.Void, Parent = parent4})
    ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent7})

    if v42.rim then
        ui.Image(v42.rim, {Name = "Rim", ZIndex = 11, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(520, 520), Parent = parent4})
    else
        local parent8 = ui.new("Frame", {Name = "Rim", ZIndex = 11, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(457.6, 457.6), Parent = parent4})
        ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent8})
        ui.Stroke(colors.Gold, 39, 0).Parent = parent8
    end

    local v93 = {}

    for index = 1, 18 do
        local v95 = math.rad(((index - 1) * 20) + 10)
        local v96 = math.sin(v95) * 228.8
        local v97 = -math.cos(v95) * 228.8

        do
            local position = UDim2.new(0.5, v96, 0.5, v97)

            if not v42.rim then
                local parent9 = ui.new("Frame", {Name = "Socket", ZIndex = 12, AnchorPoint = anchorPoint, Position = position, Size = udim2FromOffset(14, 14), BackgroundColor3 = Color3.fromRGB(170, 96, 30), Parent = parent4})
                ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent9})
            end

            do
                local halo = ui.Image(ui.Assets.Icons.Glow, {Name = "Halo", ImageTransparency = 1, ZIndex = 12, AnchorPoint = anchorPoint, Position = position, Size = udim2FromOffset(44, 44), ImageColor3 = imageColor3, Parent = parent4})
                local ui4 = ui.new("Frame", {Name = "Bulb", BackgroundTransparency = 1, ZIndex = 13, AnchorPoint = anchorPoint, Position = position, Size = udim2FromOffset(13, 13), BackgroundColor3 = backgroundColor3, Parent = parent4})
                ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = ui4})
                table.insert(v93, {halo = halo, core = ui4})
            end
        end
    end

    if v42.hub then
        ui.Image(v42.hub, {Name = "Hub", ZIndex = 14, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(176, 176), Parent = parent4})
    else
        local parent10 = ui.new("Frame", {Name = "Hub", ZIndex = 14, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(151.35999999999999, 151.35999999999999), BackgroundColor3 = Color3.new(1, 1, 1), Parent = parent4})
        ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent10})
        ui.Gradient(Color3.fromRGB(16, 19, 28), Color3.fromRGB(34, 40, 56), 90).Parent = parent10
        ui.Stroke(colors.Gold, 8, 0).Parent = parent10
    end

    local v103 = {}

    for index = 1, 3 do
        if v42.arc then
            local image = ui.Image
            local arc = v42.arc
            local v107 = {ZIndex = 15, Name = "Arc" .. index, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(130, 130), Rotation = (index - 1) * 120, Parent = parent4}
            table.insert(v103, image(arc, v107))
        else
            local newUi = ui.new
            local v109 = {ZIndex = 15, Name = "Pip" .. index, AnchorPoint = anchorPoint}

            do
                local v110 = (index - 2) * 18
                v109.Position = UDim2.new(0.5, v110, 0.5, 34)
            end

            v109.Size = udim2FromOffset(12, 12)
            v109.Parent = parent4
            local parent11 = newUi("Frame", v109)
            ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent11})
            table.insert(v103, parent11)
        end
    end

    local parent12 = ui.new("TextLabel", {Name = "HubSpin", Text = "SPIN", TextSize = 44, ZIndex = 16, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(123.19999999999999, 46), FontFace = fonts.Display, TextColor3 = textColor3, Parent = parent4})
    ui.TextStroke(Color3.fromRGB(40, 20, 4), 2.5, 0.1).Parent = parent12
    local v113 = ui.CenterScale(parent12, "Pulse")
    local ui5 = ui.new("TextLabel", {Name = "HubBig", AutoLocalize = false, Text = "", TextSize = 30, ZIndex = 16, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, -6), Size = udim2FromOffset(109.12, 34), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent4})
    ui5:GetPropertyChangedSignal("Text"):Connect(
        function()
            --[[
              line: 223
              upvalues:
                ui5 (copy, index: 1)
            ]]
            ui5.TextSize = math.clamp(math.floor(109.12 / (math.max(#ui5.Text, 1) * 0.6)), 16, 30)
        end
    )
    local ui6 = ui.new("TextLabel", {Name = "HubCap", Text = "", TextSize = 13, ZIndex = 16, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 20), Size = udim2FromOffset(109.12, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent4})
    local ui7 = ui.new("TextButton", {Name = "HubButton", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 18, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(140.8, 140.8), Parent = parent4})
    local ui8 = ui.new("Frame", {Name = "Fx", ZIndex = 19, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(0, 0), Parent = parent4})
    local v118 = Fx.Pool(ui8, 64, 19)

    if v42.pointer then
        parent2 = ui.Image(v42.pointer, {Name = "Pointer", ZIndex = 20, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 7), Size = udim2FromOffset(135, 135), Parent = parent4})
    else
        parent2 = ui.new("Frame", {Name = "Pointer", ZIndex = 20, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 7), Size = udim2FromOffset(135, 135), Parent = parent4})

        do
            local parent13 = ui.new("Frame", {Name = "Body", Rotation = 45, ZIndex = 20, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 27), Size = udim2FromOffset(40.5, 40.5), BackgroundColor3 = colors.Gold, Parent = parent2})
            ui.Corner(6).Parent = parent13
            ui.Stroke(colors.Void, 3, 0.2).Parent = parent13
        end

        local parent14 = ui.new("Frame", {Name = "Gem", ZIndex = 21, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(29.7, 29.7), BackgroundColor3 = Color3.fromRGB(214, 34, 52), Parent = parent2})
        ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent14})
        ui.Stroke(colors.Gold, 3, 0).Parent = parent14
    end

    local v121 = 0

    local function place()
        --[[
          name: place
          line: 246
          upvalues:
            parent (ref,  index: 1)
            v121 (ref,  index: 2)
            v74 (copy, index: 3)
            v66 (copy, index: 4)
            v34 (copy, index: 5)
        ]]
        parent.Rotation = v121

        for v123, v124 in v74 do
            local v125 = math.rad(v124.base + v121)
            local frame = v124.frame
            local v127 = math.sin(v125) * 145.60000000000002
            local v128 = -math.cos(v125) * 145.60000000000002
            frame.Position = UDim2.new(0.5, v127, 0.5, v128)

            if const v129 = v66[v123] then
                local v130 = math.rad((v124.base + v121) + (v34 / 2))
                local v131 = math.sin(v130) * 151.39999999999998
                local v132 = -math.cos(v130) * 151.39999999999998
                v129.Position = UDim2.new(0.5, v131, 0.5, v132)
                v129.Rotation = v124.base + v121 + (v34 / 2)
            end
        end
    end

    place()
    local rotation = 0
    local v134 = 0

    do
        local function kick(a136)
            --[[
              name: kick
              line: 264
              upvalues:
                rotation (ref, index: 1)
                v134 (ref, index: 2)
            ]]
            rotation = math.min(rotation, -a136)
            v134 = math.min(v134, -a136 * 6)
        end
    end

    do
        local function stepPointer(a138: number)
            --[[
              name: stepPointer
              line: 268
              upvalues:
                rotation (ref, index: 1)
                v134 (ref, index: 2)
                parent2 (ref, index: 3)
            ]]
            local v139 = math.min(a138, 0.05)
            local v140 = rotation * -900 - v134 * 26
            v134 += (v140 * v139)
            rotation += (v134 * v139)

            if math.abs(rotation) < 0.05 and math.abs(v134) < 0.5 then
                rotation = 0
                v134 = 0
            end

            parent2.Rotation = rotation
        end
    end

    local v141 = ui.List(Enum.FillDirection.Vertical, 12, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top)
    local parent15 = ui.new("Frame", {Name = "Side", Size = udim2FromOffset(380, 540), v141, Parent = v55.Content})
    local parent16 = ui.new("Frame", {Name = "TitleBox", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 46), Parent = parent15})
    local v144 = ui.DisplayText({Name = "Title", Text = "", TextSize = 38, StrokeThickness = 2, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent16})
    local maxValue2 = 38

    local function fitTitle()
        --[[
          name: fitTitle
          line: 291
          upvalues:
            v144 (copy, index: 1)
            ui (copy, index: 2)
            parent15 (copy, index: 3)
            maxValue2 (ref,  index: 4)
        ]]
        local v147 = math.max(120, v144.AbsoluteSize.X / math.max(ui.Scale, 0.01))
        local v148 = 0 < parent15.Size.X.Offset and parent15.Size.X.Offset or v147
        v144.TextSize = math.clamp(math.floor(v148 / (math.max(#v144.Text, 1) * 0.64)), 22, maxValue2)
    end

    v144:GetPropertyChangedSignal("Text"):Connect(fitTitle)
    local ui9 = ui.new("TextLabel", {Name = "State", AutoLocalize = false, RichText = true, Text = "", TextSize = 18, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 22), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent15})
    local parent17 = ui.new("Frame", {Name = "Odds", LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 220), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.3, (ui.Corner(14)), Parent = parent15})
    ui.new("TextLabel", {Name = "Head", Text = "ODDS", TextSize = 15, Position = udim2FromOffset(16, 10), Size = UDim2.new(1, -32, 0, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent17})
    local values = table.clone(segments)

    table.sort(
        values,
        function(left, right)
            --[[
              line: 309
            ]]
            local chance = left.chance
            return right.chance < chance
        end
    )

    local v155 = {}

    for layoutOrder, seg in values do
        do
            local text
            local layoutOrder2 = layoutOrder

            do
                local seg2 = seg
                local v161 = ui.new
                local v162 = {Name = seg2.id, Size = udim2FromOffset(340, 30), BackgroundColor3 = v5[seg2.kind]
                    or colors.Accent, BackgroundTransparency = 1, LayoutOrder = layoutOrder2, [1] = (ui.Corner(8)), Parent = parent17}
                v161 = v161("Frame", v162)

                do
                    local stroke = ui.Stroke((v5[seg2.kind] or colors.Accent), 2, 1)
                    stroke.Parent = v161
                    local v164 = ui.new
                    local v165 = {Name = "Swatch", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = udim2FromOffset(6, 20), BackgroundColor3 = v5[seg2.kind]
                        or colors.Accent, [1] = (ui.Corner(3)), Parent = v161}
                    v164 = v164("Frame", v165)

                    do
                        local v166 = ui.Gradient
                        local v167 = v5[seg2.kind] or colors.Accent
                        local v168 = v6[seg2.kind] or v5[seg2.kind] or colors.Accent
                        v166(v167, v168, 90).Parent = v164

                        do
                            local icon = wallet.Icon(seg2.kind, 32, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 20, 0.5, 0), Parent = v161})
                            v166 = ui.new
                            local v170 = {Name = "Name", TextSize = 17, Position = udim2FromOffset(62, 0), Size = UDim2.new(1, -126, 1, 0)}

                            if seg2.kind == "tickets" then
                                local stringFormat = string.format
                                local amount = seg2.amount
                                local v173 = seg2.amount ~= 1 and "TICKETS" or "TICKET"
                                text = stringFormat("%d CRATE %s", amount, v173)
                            else
                                text = string.format("%d ITEM SHARDS", seg2.amount)
                            end

                            v170.Text = text
                            v170.FontFace = fonts.Bold
                            v170.TextColor3 = colors.Text
                            v170.TextXAlignment = Enum.TextXAlignment.Left
                            v170.TextTruncate = Enum.TextTruncate.AtEnd
                            v170.Parent = v161
                            table.insert(v155, {frame = v161, seg = seg2, icon = icon, name = v166("TextLabel", v170), chance = ui.new("TextLabel", {Name = "Chance", AutoLocalize = false, TextSize = 18, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0, 60, 1, 0), Text = string.format("%g%%", seg2.chance * 100), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = v161}), stroke = stroke})
                        end
                    end
                end
            end
        end
    end

    local parent18 = ui.new("Frame", {Name = "Action", LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 92), Parent = parent15})
    local v175 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 36), Size = UDim2.new(1.25, 0, 0, 170), ImageColor3 = colors.Success, Parent = parent18})
    local v176 = ui.Button({Name = "Spin", Text = "SPIN", TextSize = 30, Style = "Success", Radius = 14, ZIndex = 2, Size = UDim2.new(1, 0, 0, 66), Parent = parent18})
    local v177 = ui.CenterScale(v176.Instance, "Pulse")
    local ui10 = ui.new("TextLabel", {Name = "Week", AutoLocalize = false, Text = "", TextSize = 14, Position = udim2FromOffset(0, 74), Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = parent18})
    local spinning = false
    local v180 = false
    local v181 = false

    do
        local function dailies()
            --[[
              name: dailies
              line: 336
              upvalues:
                wallet (copy, index: 1)
            ]]
            local count = 0
            local v184 = wallet.Daily()

            for _, v186 in v184 do
                if v186.done then
                    count += 1
                end
            end

            if 0 < #v184 then
                return count, #v184
            end

            return count, 3
        end
    end

    local function paint()
        --[[
          name: paint
          line: 345
          upvalues:
            spinning (ref,  index: 1)
            v180 (ref,  index: 2)
            wallet (copy, index: 3)
            rules (copy, index: 4)
            v181 (ref,  index: 5)
            a10 (copy, index: 6)
            v144 (copy, index: 7)
            ui9 (copy, index: 8)
            colors (copy, index: 9)
            ui10 (copy, index: 10)
            v176 (copy, index: 11)
            parent12 (copy, index: 12)
            ui5 (copy, index: 13)
            ui6 (copy, index: 14)
            v103 (copy, index: 15)
            v42 (copy, index: 16)
            ui (copy, index: 17)
            parent7 (copy, index: 18)
            theme (copy, index: 19)
            v59 (copy, index: 20)
            v58 (copy, index: 21)
            v56 (copy, index: 22)
        ]]
        if spinning or v180 then
            return
        end

        local backgroundTransparency
        local imageTransparency
        local imageTransparency2
        local v191 = wallet.Spins()
        local v192 = wallet.SpinsEarned()
        local perWeek = rules.WHEEL.perWeek
        local count = 0
        local v195 = wallet.Daily()

        for _, v197 in v195 do
            if v197.done then
                count += 1
            end
        end

        local v198 = not (0 < #v195) and 3 or #v195
        local visible = 0 < v191
        v181 = visible
        local v200 = visible and "ready" or perWeek <= v192 and "week" or v198 <= count and "tomorrow" or "earn"
        local t = a10.Loc.T

        if v200 == "ready" then
            v144.Text = not (1 < v191) and "SPIN READY!" or string.format("%d SPINS READY", v191)
            ui9.Text = if 1 < v191 then t("Unused spins expire on Monday") else t("Spin the wheel for today's prize")
        elseif v200 == "week" then
            v144.Text = string.format("ALL %d SPINS USED", perWeek)
            ui9.Text = string.format("%s %s", t("New spins in"), wallet.Left(wallet.WeekLeft()))
        elseif v200 == "tomorrow" then
            v144.Text = "COME BACK TOMORROW"
            ui9.Text = string.format("%s %s", t("New dailies in"), wallet.Left(wallet.DayLeft()))
        else
            v144.Text = "EARN TODAY'S SPIN"
            ui9.Text = string.format("%s  ·  <font color=\"#%s\">%d / %d</font>", t("Finish all 3 dailies"), colors.Success:ToHex(), count, v198)
        end

        ui10.Text = string.format("%s %d / %d", t("Spins this week"), v192, perWeek)
        v176:SetEnabled(true)
        local style = visible and "Success" or "Primary"
        v176:SetStyle(style)
        local text = visible and "SPIN" or "DAILY QUESTS  ›"
        v176:SetText(text)
        parent12.Visible = visible
        parent12.TextTransparency = 0
        ui5.Visible = not visible
        ui6.Visible = not visible

        for v204, v205 in v103 do
            local v206
            v205.Visible = v200 == "earn"

            if v204 <= count then
                v206 = colors.Success
            else
                v206 = Color3.fromRGB(70, 76, 94)
            end

            if v205:IsA("ImageLabel") then
                v205.ImageColor3 = v206
            else
                v205.BackgroundColor3 = v206
            end
        end

        if v200 == "earn" then
            ui5.Text = string.format("%d / %d", count, v198)
            ui6.Text = "DAILIES"
        elseif v200 == "tomorrow" then
            ui5.Text = wallet.Left(wallet.DayLeft())
            ui6.Text = "NEXT SPIN"
        elseif v200 == "week" then
            ui5.Text = wallet.Left(wallet.WeekLeft())
            ui6.Text = "NEW SPINS"
        end

        ui5.Position = if v200 == "earn" and not v42.arc then UDim2.new(0.5, 0, 0.5, -10) else UDim2.new(0.5, 0, 0.5, -6)
        local tween = ui.Tween
        local smooth = theme.Tween.Smooth
        local v209 = {}

        if visible then
            backgroundTransparency = 1
        else
            backgroundTransparency = 0.45
        end

        v209.BackgroundTransparency = backgroundTransparency
        tween(parent7, smooth, v209)
        local tween2 = ui.Tween
        local smooth2 = theme.Tween.Smooth
        local v212 = {}

        if visible then
            imageTransparency = 0.62
        else
            imageTransparency = 0.88
        end

        v212.ImageTransparency = imageTransparency
        tween2(v59, smooth2, v212)
        local tween3 = ui.Tween
        local smooth3 = theme.Tween.Smooth
        local v215 = {}

        if visible then
            imageTransparency2 = 0.9
        else
            imageTransparency2 = 1
        end

        v215.ImageTransparency = imageTransparency2
        tween3(v58, smooth3, v215)
        v56.Set("tickets", wallet.Shown("tickets"))
    end

    local function lamps(timestamp, a218)
        --[[
          name: lamps
          line: 406
          upvalues:
            v93 (copy, index: 1)
        ]]
        for v219, v220 in v93 do
            local v221

            if a218 == "spin" then
                if (v219 + math.floor(timestamp * 22)) % 3 == 0 then
                    v221 = 1
                else
                    v221 = 0.15
                end
            else
                v221 = if a218 == "ready" then math.clamp((math.sin((timestamp * 4) - (v219 * 0.7)) * 0.5) + 0.5, 0, 1) else a218 ~= "win"
                    and 0
                    or math.floor(timestamp * 8) % 2 ~= 0 and 0.2
                    or 1
            end

            v220.core.BackgroundTransparency = 1 - (v221 * 0.92)
            v220.halo.ImageTransparency = 1 - (v221 * 0.55)
        end
    end

    local v222 = 0

    do
        local timestamp = os.clock()

        ui.Every(
            parent4,
            0.03333333333333333,
            function()
                --[[
                  line: 424
                  upvalues:
                    v55 (copy, index: 1)
                    timestamp (ref,  index: 2)
                    v58 (copy, index: 3)
                    spinning (ref,  index: 4)
                    rotation (ref,  index: 5)
                    v134 (ref,  index: 6)
                    parent2 (ref,  index: 7)
                    lamps (copy, index: 8)
                    v222 (ref,  index: 9)
                    v181 (ref,  index: 10)
                    v180 (ref,  index: 11)
                    v177 (copy, index: 12)
                    v175 (copy, index: 13)
                    v113 (copy, index: 14)
                ]]
                if not v55.Root.Visible then
                    return
                end

                local timestamp2 = os.clock()
                local elapsedTime = timestamp2 - timestamp
                timestamp = timestamp2
                v58.Rotation = (timestamp2 * 6) % 360

                if spinning then
                    return
                end

                local v226 = math.min(elapsedTime, 0.05)
                local v227 = rotation * -900 - v134 * 26
                v134 += (v227 * v226)
                rotation += (v134 * v226)

                if math.abs(rotation) < 0.05 and math.abs(v134) < 0.5 then
                    rotation = 0
                    v134 = 0
                end

                parent2.Rotation = rotation
                lamps(timestamp2, timestamp2 < v222 and "win" or v181 and "ready" or "off")
                local v228 = math.sin(timestamp2 * 4) * 0.5 + 0.5
                local v229 = v181 and not v180
                v177.Scale = not v229 and 1 or v228 * 0.035 + 1
                v175.ImageTransparency = not v229 and 1 or (1 - v228) * 0.3 + 0.55
                v113.Scale = not v229 and 1 or v228 * 0.06 + 1
            end
        )
    end

    ui.Every(
        v55.Root,
        1,
        function()
            --[[
              line: 445
              upvalues:
                v55 (copy, index: 1)
                spinning (ref,  index: 2)
                v181 (ref,  index: 3)
                paint (copy, index: 4)
            ]]
            if v55.Root.Visible and not spinning and not v181 then
                paint()
            end
        end
    )

    local v230 = nil

    local function closeReveal()
        --[[
          name: closeReveal
          line: 453
          upvalues:
            v230 (ref,  index: 1)
            v180 (ref,  index: 2)
            a10 (copy, index: 3)
            ui (copy, index: 4)
            wallet (copy, index: 5)
            v56 (copy, index: 6)
            paint (copy, index: 7)
            v181 (ref,  index: 8)
            v176 (copy, index: 9)
        ]]
        if v230 and v180 then
            v180 = false
            task.delay(0.2, a10.MenuManager.Reselect)
            local v232 = {BackgroundTransparency = 1}
            ui.Tween(v230.root, TweenInfo.new(0.18), v232)
            ui.FadeOut(v230.card, TweenInfo.new(0.15))

            task.delay(
                0.18,
                function()
                    --[[
                      line: 461
                      upvalues:
                        v180 (ref, index: 1)
                        v230 (ref, index: 2)
                    ]]
                    if not v180 and v230 then
                        v230.root.Visible = false
                    end
                end
            )

            wallet.Hold("tickets", nil)
            v56.Set("tickets", wallet.Tickets())
            paint()

            if v181 then
                v176:SetText("SPIN AGAIN")
            end
        end
    end

    local function buildReveal()
        --[[
          name: buildReveal
          line: 474
          upvalues:
            v230 (ref,  index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            v55 (copy, index: 4)
            anchorPoint (copy, index: 5)
            udim2FromOffset (copy, index: 6)
            fonts (copy, index: 7)
            Fx (copy, index: 8)
            closeReveal (copy, index: 9)
        ]]
        if v230 then
            return
        end

        v230 = {}
        v230.root = ui.new("TextButton", {Name = "Reveal", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 50, (ui.Corner(16)), Parent = v55.Holder})
        v230.card = ui.new("Frame", {Name = "Card", ZIndex = 51, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(560, 470), Parent = v230.root})
        v230.rays = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 51, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(480, 480), Parent = v230.card})
        v230.rays2 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 1, ZIndex = 51, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(400, 400), Parent = v230.card})
        v230.glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, ZIndex = 52, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(340, 340), Parent = v230.card})
        v230.icons = ui.new("Frame", {Name = "Prize", ZIndex = 53, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(260, 200), Parent = v230.card})
        v230.iconScale = ui.CenterScale(v230.icons, "Slam")
        v230.banner = ui.new("Frame", {Name = "Banner", AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 17), Size = udim2FromOffset(200, 34), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 54, (ui.Corner(17)), Parent = v230.card})
        v230.bannerGrad = ui.Gradient(colors.Gold, colors.Gold, 90)
        v230.bannerGrad.Parent = v230.banner
        v230.bannerText = ui.new("TextLabel", {Name = "Text", Text = "YOU WON", TextSize = 20, ZIndex = 55, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v230.banner})
        ui.TextStroke(colors.Void, 1.5, 0.5).Parent = v230.bannerText
        v230.amount = ui.DisplayText({Name = "Amount", AutoLocalize = false, Text = "", TextSize = 56, StrokeThickness = 2, ZIndex = 54, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 262), Size = UDim2.new(1, 0, 0, 60), TextColor3 = colors.Text, Parent = v230.card})
        v230.sub = ui.new("TextLabel", {Name = "Sub", AutoLocalize = false, Text = "", TextSize = 18, ZIndex = 54, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 324), Size = UDim2.new(1, 0, 0, 22), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = v230.card})
        v230.collect = ui.Button({Name = "Collect", Text = "COLLECT", TextSize = 24, Style = "Success", Radius = 14, ZIndex = 54, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 372), Size = udim2FromOffset(280, 64), Parent = v230.card})
        v230.fxLayer = ui.new("Frame", {Name = "Fx", ZIndex = 56, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(0, 0), Parent = v230.card})
        v230.fx = Fx.Pool(v230.fxLayer, 40, 56)
        v230.root.Activated:Connect(closeReveal)
        v230.collect.Activated:Connect(closeReveal)
    end

    do
        local function prizeText(a235)
            --[[
              name: prizeText
              line: 500
            ]]
            if a235.kind ~= "tickets" then
                return (string.format("+%d ITEM SHARDS", a235.amount))
            end

            local stringFormat = string.format
            local amount = a235.amount
            local v238 = a235.amount ~= 1 and "CRATE TICKETS" or "CRATE TICKET"

            return (stringFormat("+%d %s", amount, v238))
        end
    end

    local function prizeSub(segment, a241)
        --[[
          name: prizeSub
          line: 504
          upvalues:
            a10 (copy, index: 1)
            weaponInfo (copy, index: 2)
            rules (copy, index: 3)
        ]]
        local result = type(a241) == "table" and a241.result or nil
        local t, v244
        local formattedText
        local v246
        local v247, v248, v249, v250 = false, false, false, false

        if segment.kind == "shards" and type(result) == "table" then
            local stack = result.stack

            if type(stack) ~= "table" then
                v248 = true
            elseif type(stack.item) ~= "string" then
                v248 = true
            else
                local t2 = a10.Loc.T
                v244 = t2(string.upper(weaponInfo.Name(stack.item)))

                if stack.unlocked then
                    v246 = "  ·  " .. t2("UNLOCKED!")
                elseif stack.ready then
                    v246 = "  ·  " .. t2("READY TO UPGRADE")
                else
                    v246 = ""
                end

                v247 = true
            end
        end

        if v247 then
            return v244 .. v246
        end

        if v248 then
            if type(result.ticket) ~= "table" then
                v250 = true
            elseif not (0 < (tonumber(result.ticket.count) or 0)) then
                v250 = true
            else
                local flooredValue = math.floor((tonumber(result.ticket.count) or 0))
                t = a10.Loc.T

                if flooredValue ~= 1 then
                    formattedText = string.format("Everything maxed: +%d tickets instead", flooredValue)
                else
                    formattedText = "Everything maxed: +1 ticket instead"
                end

                v249 = true
            end
        end

        if v249 then
            return t(formattedText)
        end

        if v250 then
            return a10.Loc.T("Shards for a random item")
        end

        return a10.Loc.T(string.format("%d tickets open a crate", rules.CRATE_TICKETS))
    end

    local function showReveal(segment, a256)
        --[[
          name: showReveal
          line: 521
          upvalues:
            buildReveal (copy, index: 1)
            v180 (ref,  index: 2)
            v5 (copy, index: 3)
            colors (copy, index: 4)
            ui (copy, index: 5)
            v230 (ref,  index: 6)
            v55 (copy, index: 7)
            stackCount (copy, index: 8)
            wallet (copy, index: 9)
            anchorPoint (copy, index: 10)
            theme (copy, index: 11)
            a10 (copy, index: 12)
            prizeSub (copy, index: 13)
        ]]
        local v257
        local ui2
        local imageTransparency
        local v260
        buildReveal()
        v180 = true
        local v261 = v5[segment.kind] or colors.Accent
        local v262 = segment.kind == "tickets" and 3 <= segment.amount
        ui.GetScaleObj(v230.card, "Fit").Scale = math.min(1, (v55.Holder.Size.Y.Offset - 40) / 470)
        v230.root.Visible = true
        v230.root.BackgroundTransparency = 1
        local v263 = {BackgroundTransparency = 0.3}
        ui.Tween(v230.root, TweenInfo.new(0.25), v263)
        ui.Unfade(v230.card)

        for _, child in v230.icons:GetChildren() do
            child:Destroy()
        end

        local v266 = stackCount(segment)

        if not (3 <= v266) then
            v257 = v266 ~= 2 and 150 or 130
        else
            v257 = 120
        end

        for index = 1, v266 do
            local v268 = index - (v266 + 1) / 2
            local icon = wallet.Icon
            local kind = segment.kind
            local v271 = {AnchorPoint = anchorPoint, Position = UDim2.new(0.5, (v268 * v257) * 0.4, 0.5, math.abs(v268) * 10), ZIndex = v266 + 53 - math.floor((math.abs(v268) * 2) + 0.5), Parent = v230.icons}
            icon(kind, v257, v271).Rotation = v268 * 14
        end

        v230.iconScale.Scale = 0.5
        ui.Tween(v230.iconScale, theme.Tween.Slam, {Scale = 1})
        local rays = v230.rays
        local rays2 = v230.rays2
        local glow = v230.glow
        rays.ImageColor3 = v261
        rays2.ImageColor3 = v261
        glow.ImageColor3 = v261
        local rays3 = v230.rays
        local rays22 = v230.rays2
        local glow2 = v230.glow
        rays3.ImageTransparency = 1
        rays22.ImageTransparency = 1
        glow2.ImageTransparency = 1
        local tween = ui.Tween
        local rays4 = v230.rays
        local tweenInfo = TweenInfo.new(0.5)
        local v281 = {}

        if v262 then
            ui2 = 0.45
            ui2 = ui
        else
            ui2 = 0.62
            ui2 = ui
        end

        v281.ImageTransparency = ui2
        tween(rays4, tweenInfo, v281)
        local tween2 = ui2.Tween
        local rays23 = v230.rays2
        local v284 = TweenInfo.new(0.5)
        local v285 = {}

        if v262 then
            imageTransparency = 0.55
        else
            imageTransparency = 0.72
        end

        v285.ImageTransparency = imageTransparency
        tween2(rays23, v284, v285)
        local v286 = {ImageTransparency = 0.35}
        ui.Tween(v230.glow, TweenInfo.new(0.35), v286)
        v230.bannerGrad.Color = ColorSequence.new(theme.Lighten(v261, 0.12), v261:Lerp(colors.Void, 0.2))
        v230.bannerText.Text = v262 and "JACKPOT!" or "YOU WON"
        ui.Pop(v230.banner, 1.5, theme.Tween.Slam)
        local amount = v230.amount
        local t = a10.Loc.T

        if segment.kind ~= "tickets" then
            v260 = string.format("+%d ITEM SHARDS", segment.amount)
        else
            v284 = string.format
            local amount2 = segment.amount
            local v290 = segment.amount ~= 1 and "CRATE TICKETS" or "CRATE TICKET"
            v260 = v284("+%d %s", amount2, v290)
        end

        amount.Text = t(v260)
        local amount3 = v230.amount
        amount3.TextColor3 = wallet.COLORS[segment.kind] or colors.Text
        v230.sub.Text = prizeSub(segment, a256)
        ui.Enter(v230.amount, Vector2.new(0, 18), 0.08)
        ui.Enter(v230.sub, Vector2.new(0, 12), 0.14)
        ui.Enter(v230.collect.Instance, Vector2.new(0, 22), 0.22)
        local fx = v230.fx
        local v293 = v262 and 34 or 22
        fx:Burst(v293, {mode = "point", speed = 520, sparkLen = 110, size = 20, life = 0.9, colors = {v261, theme.Lighten(v261, 0.3), colors.Gold}, white = theme.Lighten(v261, 0.55)})
        local fx2 = v230.fx
        local v295 = v262 and 14 or 8
        fx2:Burst(v295, {mode = "box", kind = "sparkle", speed = 140, size = 26, life = 1.4, grav = -40, box = Vector2.new(260, 160), colors = {colors.Gold, theme.Lighten(v261, 0.3)}})

        if ui.Gamepad then
            task.delay(
                0.3,
                function()
                    --[[
                      line: 561
                      upvalues:
                        v180 (ref, index: 1)
                        v230 (ref, index: 2)
                    ]]
                    if v180 and v230 then
                        game:GetService("GuiService").SelectedObject = v230.collect.Instance
                    end
                end
            )
        end
    end

    ui.Every(
        v55.Root,
        0.03333333333333333,
        function()
            --[[
              line: 569
              upvalues:
                v230 (ref, index: 1)
                v180 (ref, index: 2)
            ]]
            if v230 and v180 then
                local timestamp = os.clock()
                v230.rays.Rotation = (timestamp * 14) % 360
                v230.rays2.Rotation = -(timestamp * 9) % 360
            end
        end
    )

    do
        local count = 0

        landing = function(a298, a299)
            --[[
              name: landing
              line: 579
              upvalues:
                v180 (ref,  index: 1)
                count (ref,  index: 2)
                v74 (copy, index: 3)
                segments (copy, index: 4)
                v5 (copy, index: 5)
                colors (copy, index: 6)
                a10 (copy, index: 7)
                v65 (copy, index: 8)
                v121 (ref,  index: 9)
                ui (copy, index: 10)
                theme (copy, index: 11)
                v118 (copy, index: 12)
                v58 (copy, index: 13)
                v59 (copy, index: 14)
                v222 (ref,  index: 15)
                v155 (copy, index: 16)
                v144 (copy, index: 17)
                ui9 (copy, index: 18)
                prizeSub (copy, index: 19)
                v55 (copy, index: 20)
                showReveal (copy, index: 21)
            ]]
            local v300
            local stringFormat
            local text
            v180 = true
            local v303 = count
            local v304 = v74[a298]
            local segment = segments[a298]
            local v306 = v5[segment.kind] or colors.Accent
            local v307 = segment.kind == "tickets" and 3 <= segment.amount
            local play = a10.Sounds.Play
            local v309 = v307 and "Drop_Open_Golden" or "Card_Reveal"
            play(v309)
            local play2 = a10.Sounds.Play
            local v311 = v307 and "NewItem_Fanfare" or "Coin"
            play2(v311)

            if v65 then
                v65.Rotation = v304.base + v121
                v65.ImageTransparency = 0.25
                local v312 = {ImageTransparency = 0.75}
                ui.Tween(v65, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v312)
            elseif v304.plate then
                ui.Bump(v304.plate, 0.25)
            end

            v304.scale.Scale = 1.45
            ui.Tween(v304.scale, theme.Tween.Slam, {Scale = 1.15})
            local v313 = math.rad(v304.base + v121)

            if v307 then
                v300 = 36
            else
                v300 = 24
            end

            v118:Burst(v300, {mode = "point", jitter = 20, speed = 460, sparkLen = 90, size = 16, life = 0.8, at = Vector2.new(math.sin(v313) * 145.60000000000002, -math.cos(v313) * 145.60000000000002), colors = {v306, theme.Lighten(v306, 0.3), colors.Gold}, white = theme.Lighten(v306, 0.55)})
            v58.ImageColor3 = v306
            v58.ImageTransparency = 0.6
            local v314 = {ImageTransparency = 0.9}
            ui.Tween(v58, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v314)
            v59.ImageColor3 = v306
            v59.ImageTransparency = 0.35
            local v315 = {ImageTransparency = 0.7}
            ui.Tween(v59, TweenInfo.new(1.2), v315)
            v222 = os.clock() + 1.4

            for _, v317 in v155 do
                local v318 = v317.seg == segment
                v317.stroke.Transparency = v318 and 0.1 or 1
                v317.frame.BackgroundTransparency = v318 and 0.78 or 1
            end

            if segment.kind ~= "tickets" then
                text = string.format("+%d ITEM SHARDS", segment.amount)
            else
                stringFormat = string.format
                local amount = segment.amount
                local v320 = segment.amount ~= 1 and "CRATE TICKETS" or "CRATE TICKET"
                text = stringFormat("+%d %s", amount, v320)
            end

            v144.Text = text
            ui9.Text = prizeSub(segment, a299)
            ui.Pop(v144, 0.7)

            task.delay(
                0.75,
                function()
                    --[[
                      line: 617
                      upvalues:
                        v303 (copy, index: 1)
                        count (ref,  index: 2)
                        v180 (ref,  index: 3)
                        v55 (copy, index: 4)
                        v304 (copy, index: 5)
                        showReveal (copy, index: 6)
                        segment (copy, index: 7)
                        a299 (copy, index: 8)
                        v155 (copy, index: 9)
                        ui (copy, index: 10)
                        v58 (copy, index: 11)
                        colors (copy, index: 12)
                        v59 (copy, index: 13)
                    ]]
                    if v303 ~= count or not v180 or not v55.Root.Visible then
                        return
                    end

                    v304.scale.Scale = 1
                    showReveal(segment, a299)

                    task.delay(
                        1.2,
                        function()
                            --[[
                              line: 623
                              upvalues:
                                v155 (copy, index: 1)
                                ui (copy, index: 2)
                                v58 (copy, index: 3)
                                colors (copy, index: 4)
                                v59 (copy, index: 5)
                            ]]
                            for _, v322 in v155 do
                                local v323 = {Transparency = 1}
                                ui.Tween(v322.stroke, TweenInfo.new(0.6), v323)
                                local v324 = {BackgroundTransparency = 1}
                                ui.Tween(v322.frame, TweenInfo.new(0.6), v324)
                            end

                            v58.ImageColor3 = colors.Gold
                            v59.ImageColor3 = colors.Gold
                        end
                    )
                end
            )
        end

        local function spinTo(a326, a327, a328: number, a329)
            --[[
              name: spinTo
              line: 634
              upvalues:
                v34 (copy, index: 1)
                v121 (ref,  index: 2)
                runService (copy, index: 3)
                count (ref,  index: 4)
                place (copy, index: 5)
                lamps (copy, index: 6)
                a10 (copy, index: 7)
                rotation (ref,  index: 8)
                v134 (ref,  index: 9)
                parent2 (ref,  index: 10)
                spinning (ref,  index: 11)
                landing (copy, index: 12)
            ]]
            local v330 = -((a326 - 1) * v34) + ((math.random() - 0.5) * v34) * 0.6
            local v331 = v121
            local v332 = (v330 - v331) % 360 + 1080
            local clampedValue = math.clamp((3 * v332) / math.max(a329, 1), 3.2, 4.8)
            local timestamp = os.clock()
            local timestamp2 = timestamp
            local flooredValue = math.floor((v331 + (v34 / 2)) / v34)
            local renderSteppedConnection = nil

            renderSteppedConnection = runService.RenderStepped:Connect(
                function()
                    --[[
                      line: 645
                      upvalues:
                        a328 (copy, index: 1)
                        count (ref,  index: 2)
                        renderSteppedConnection (ref,  index: 3)
                        timestamp (copy, index: 4)
                        clampedValue (copy, index: 5)
                        v332 (copy, index: 6)
                        v121 (ref,  index: 7)
                        v331 (copy, index: 8)
                        place (copy, index: 9)
                        lamps (copy, index: 10)
                        v34 (copy, index: 11)
                        flooredValue (ref,  index: 12)
                        a10 (copy, index: 13)
                        rotation (ref,  index: 14)
                        v134 (ref,  index: 15)
                        timestamp2 (ref,  index: 16)
                        parent2 (ref,  index: 17)
                        spinning (ref,  index: 18)
                        landing (copy, index: 19)
                        a326 (copy, index: 20)
                        a327 (copy, index: 21)
                    ]]
                    local v338

                    if a328 ~= count then
                        renderSteppedConnection:Disconnect()
                        return
                    end

                    local timestamp3 = os.clock()
                    local clampedValue2 = math.clamp((timestamp3 - timestamp) / clampedValue, 0, 1)
                    local v341 = (3 * v332) / clampedValue * (function(...) return (...) ^ 2 end)(((1 - clampedValue2)))
                    v121 = v331 + (v332 * (1 - ((function(...) return (...) ^ 3 end)(((1 - clampedValue2))))))
                    place()

                    if not (clampedValue2 < 0.85) then
                        v338 = "ready"
                    else
                        v338 = "spin"
                    end

                    lamps(timestamp3, v338)
                    local flooredValue2 = math.floor((v121 + (v34 / 2)) / v34)

                    if flooredValue2 ~= flooredValue then
                        flooredValue = flooredValue2
                        a10.Sounds.Play("Tick", {volume = 0.9, minGap = 0.035, pitch = (math.clamp(v341 / 900, 0, 1) * 0.3) + 0.92})
                        local clampedValue3 = math.clamp(10 + (v341 * 0.018), 12, 30)
                        rotation = math.min(rotation, -clampedValue3)
                        v134 = math.min(v134, -clampedValue3 * 6)
                    end

                    local v344 = math.min(timestamp3 - timestamp2, 0.05)
                    local v345 = rotation * -900 - v134 * 26
                    v134 += (v345 * v344)
                    rotation += (v134 * v344)

                    if math.abs(rotation) < 0.05 and math.abs(v134) < 0.5 then
                        rotation = 0
                        v134 = 0
                    end

                    parent2.Rotation = rotation
                    timestamp2 = timestamp3

                    if 1 <= clampedValue2 then
                        renderSteppedConnection:Disconnect()
                        v121 %= 360
                        place()
                        spinning = false
                        landing(a326, a327)
                    end
                end
            )
        end

        do
            local function spin()
                --[[
                  name: spin
                  line: 674
                  upvalues:
                    spinning (ref,  index: 1)
                    v180 (ref,  index: 2)
                    wallet (copy, index: 3)
                    a10 (copy, index: 4)
                    ui (copy, index: 5)
                    parent3 (copy, index: 6)
                    count (ref,  index: 7)
                    v176 (copy, index: 8)
                    v177 (copy, index: 9)
                    v175 (copy, index: 10)
                    parent12 (copy, index: 11)
                    v113 (copy, index: 12)
                    v144 (copy, index: 13)
                    ui9 (copy, index: 14)
                    v121 (ref,  index: 15)
                    place (copy, index: 16)
                    v93 (copy, index: 17)
                    rotation (ref,  index: 18)
                    v134 (ref,  index: 19)
                    parent2 (ref,  index: 20)
                    runService (copy, index: 21)
                    segments (copy, index: 22)
                    paint (copy, index: 23)
                    spinTo (copy, index: 24)
                ]]
                if spinning or v180 then
                    return
                end

                local timestamp
                local v348

                if wallet.Spins() <= 0 then
                    a10.Sounds.Play("Error")
                    ui.Shake(parent3, 6)
                    a10.Toast("Finish all three daily quests to earn a spin", "warning")

                    return
                end

                spinning = true
                count += 1
                local v349 = count
                v176:SetEnabled(false)
                v176:SetText("SPINNING...")
                v177.Scale = 1
                v175.ImageTransparency = 1
                parent12.TextTransparency = 0.55
                v113.Scale = 1
                v144.Text = "GOOD LUCK!"
                ui9.Text = ""
                a10.Sounds.Play("Whoosh")
                local v350 = nil
                local v351 = nil
                task.spawn(
                    function()
                        --[[
                          line: 698
                          upvalues:
                            wallet (copy, index: 1)
                            v350 (ref,  index: 2)
                            v351 (ref,  index: 3)
                        ]]
                        v350, v351 = wallet.Spin()
                    end
                )
                local v352 = v121
                local timestamp2 = os.clock()
                local v354 = 0
                timestamp = timestamp2

                while v349 == count do
                    local timestamp3 = os.clock()
                    local elapsedTime = timestamp3 - timestamp
                    local elapsedTime2 = timestamp3 - timestamp2

                    if not (elapsedTime2 < 0.2) then
                        if v350 == false then
                            break
                        end

                        if v350 == true and 900 <= v354 then
                            break
                        end

                        v354 = math.min(1100, v354 + (2800 * elapsedTime))
                        v121 += (v354 * elapsedTime)
                    else
                        v121 = v352 - (math.sin(((elapsedTime2 / 0.2) * math.pi) / 2) * 9)
                    end

                    place()

                    for v358, v359 in v93 do
                        local v360

                        if (v358 + math.floor(timestamp3 * 22)) % 3 == 0 then
                            v360 = 1
                        else
                            v360 = 0.15
                        end

                        v359.core.BackgroundTransparency = 1 - (v360 * 0.92)
                        v359.halo.ImageTransparency = 1 - (v360 * 0.55)
                    end

                    local v361 = math.min(elapsedTime, 0.05)
                    local v362 = rotation * -900 - v134 * 26
                    v134 += (v362 * v361)
                    rotation += (v134 * v361)

                    if not (math.abs(rotation) < 0.05) or not (math.abs(v134) < 0.5) then
                        parent2.Rotation = rotation
                        runService.RenderStepped:Wait()
                        timestamp = timestamp3
                    else
                        rotation = 0
                        v134 = 0
                        parent2.Rotation = rotation
                        runService.RenderStepped:Wait()
                        timestamp = timestamp3
                    end
                end

                if v349 ~= count then
                    return
                end

                if v350 and type(v351) == "table" and type(v351.index) == "number" and segments[v351.index] then
                    spinTo(v351.index, v351, v349, v354)
                    return
                end

                spinning = false
                a10.Sounds.Play("Error")
                local toast = a10.Toast

                if type(v351) ~= "string" then
                    v348 = "Try again"
                else
                    v348 = v351
                end

                toast(v348, "error")
                paint()
            end

            v176.Activated:Connect(
                function()
                    --[[
                      line: 739
                      upvalues:
                        spinning (ref,  index: 1)
                        v180 (ref,  index: 2)
                        wallet (copy, index: 3)
                        a10 (copy, index: 4)
                        spin (copy, index: 5)
                    ]]
                    if spinning or v180 then
                        return
                    end

                    if wallet.Spins() <= 0 then
                        a10.MenuManager.Open("Quests")
                        return
                    end

                    task.spawn(spin)
                end
            )

            ui7.Activated:Connect(
                function()
                    --[[
                      line: 749
                      upvalues:
                        v181 (ref,  index: 1)
                        spin (copy, index: 2)
                    ]]
                    if v181 then
                        task.spawn(spin)
                    end
                end
            )
        end

        wallet.Changed:Connect(
            function()
                --[[
                  line: 754
                  upvalues:
                    v55 (copy, index: 1)
                    paint (copy, index: 2)
                ]]
                if v55.Root.Visible then
                    paint()
                end
            end
        )

        do
            local function placeRows(a365: number?, a366: number, a367, a368: number, textSize: number)
                --[[
                  name: placeRows
                  line: 761
                  upvalues:
                    v155 (copy, index: 1)
                    udim2FromOffset (copy, index: 2)
                    parent17 (copy, index: 3)
                ]]
                local flooredValue = math.floor((a367 - 24 - ((a365 - 1) * 10)) / a365)

                for v371, v372 in v155 do
                    local v373 = (v371 - 1) % a365
                    local flooredValue2 = math.floor((v371 - 1) / a365)
                    v372.frame.Position = udim2FromOffset((v373 * (flooredValue + 10)) + 12, (flooredValue2 * (a366 + 2)) + 36)
                    v372.frame.Size = udim2FromOffset(flooredValue, a366)
                    v372.icon.Size = udim2FromOffset(a368, a368)
                    v372.name.Position = udim2FromOffset((a368 + 20) + 10, 0)
                    v372.name.Size = UDim2.new(1, -(((a368 + 20) + 10) + 66), 1, 0)
                    v372.name.TextSize = textSize
                end

                local ceilingValue = math.ceil(#v155 / a365)
                parent17.Size = UDim2.new(1, 0, 0, ((ceilingValue * (a366 + 2)) + 36) + 8)
            end

            local function setButton(a377, udim: UDim)
                --[[
                  name: setButton
                  line: 778
                  upvalues:
                    parent18 (copy, index: 1)
                    v176 (copy, index: 2)
                    v175 (copy, index: 3)
                    ui10 (copy, index: 4)
                    udim2FromOffset (copy, index: 5)
                ]]
                parent18.Size = UDim2.new(udim, UDim.new(0, a377 + 26))
                v176.Instance.Size = UDim2.new(1, 0, 0, a377)
                v175.Position = UDim2.new(0.5, 0, 0, (math.floor(a377 * 0.55)))
                ui10.Position = udim2FromOffset(0, a377 + 8)
            end

            local function layout()
                --[[
                  name: layout
                  line: 785
                  upvalues:
                    ui (copy, index: 1)
                    v55 (copy, index: 2)
                    udim2FromOffset (copy, index: 3)
                    v56 (copy, index: 4)
                    parent3 (copy, index: 5)
                    parent15 (copy, index: 6)
                    scaleObj (copy, index: 7)
                    v141 (copy, index: 8)
                    placeRows (copy, index: 9)
                    setButton (copy, index: 10)
                    v176 (copy, index: 11)
                    maxValue2 (ref,  index: 12)
                    parent16 (copy, index: 13)
                    fitTitle (copy, index: 14)
                    ui9 (copy, index: 15)
                ]]
                local v380
                local textSize
                local v382 = ui.CanvasSize()
                local v383 = ui.TopInset()
                local compact = ui.Compact

                if compact then
                    v380 = math.max(340, v382.X - 24)
                else
                    v380 = math.min(v382.X - 24, 1000)
                end

                local v385 = v382.Y - v383
                local v386 = compact and 12 or 40
                local flooredValue = math.floor((math.clamp(v385 - v386, 380, 660)))
                v55.Holder.Size = udim2FromOffset(v380, flooredValue)
                v55.Subtitle.Visible = true
                local subtitle = v55.Subtitle

                if compact then
                    textSize = 14
                else
                    textSize = 17
                end

                subtitle.TextSize = textSize
                v56.Place(v55)
                v55.Refit()
                local v389 = v380 - 44
                local v390 = flooredValue - 80 - 32
                local y = v382.Y
                local v392 = v382.X * 0.9 < y
                local v393 = compact and 56 or 66
                parent3.AnchorPoint = Vector2.zero
                parent15.AnchorPoint = Vector2.zero

                if v392 then
                    local flooredValue2 = math.floor((math.min(v389, v390 * 0.5)))
                    local v395 = math.min(v389, 560)
                    parent3.Position = udim2FromOffset(math.floor((v389 - flooredValue2) / 2), 0)
                    parent3.Size = udim2FromOffset(flooredValue2, flooredValue2)
                    scaleObj.Scale = (flooredValue2 - 16) / 520
                    parent15.Position = udim2FromOffset(math.floor((v389 - v395) / 2), flooredValue2 + 14)
                    parent15.Size = udim2FromOffset(v395, (v390 - flooredValue2) - 14)
                    v141.Padding = UDim.new(0, 8)
                    placeRows(2, 38, v395, 30, 15)
                elseif compact then
                    local v396
                    local flooredValue3 = math.floor((math.min(v390, v389 * 0.48)))
                    local v398 = v389 - flooredValue3 - 24
                    parent3.Position = udim2FromOffset(0, 0)
                    parent3.Size = udim2FromOffset(flooredValue3, flooredValue3)
                    scaleObj.Scale = (flooredValue3 - 12) / 520
                    parent15.Position = udim2FromOffset(flooredValue3 + 24, 0)
                    parent15.Size = udim2FromOffset(v398, v390)
                    v141.Padding = UDim.new(0, 10)

                    if not (520 <= v398) then
                        v396 = 1
                    else
                        v396 = 2
                    end

                    placeRows(v396, 42, v398, 32, 16)
                else
                    local flooredValue4 = math.floor((math.min(v390, (v389 - 360) - 28)))
                    local v400 = math.min(400, (v389 - flooredValue4) - 28)
                    local flooredValue5 = math.floor((v390 - flooredValue4) / 2)
                    parent3.Position = udim2FromOffset(0, flooredValue5)
                    parent3.Size = udim2FromOffset(flooredValue4, flooredValue4)
                    scaleObj.Scale = (flooredValue4 - 20) / 520
                    parent15.Position = udim2FromOffset(flooredValue4 + 28, flooredValue5)
                    parent15.Size = udim2FromOffset(v400, flooredValue4)
                    v141.Padding = UDim.new(0, 12)
                    placeRows(1, 40, v400, 32, 17)
                end

                setButton(v393, UDim.new(1, 0))
                v176.Label.TextSize = compact and 26 or 30
                maxValue2 = compact and 34 or 38
                local newUDim2 = UDim2.new
                local v403 = compact and 40 or 46
                parent16.Size = newUDim2(1, 0, 0, v403)
                fitTitle()
                ui9.TextSize = compact and 16 or 18
            end

            ui.LayoutChanged:Connect(
                function()
                    --[[
                      line: 843
                      upvalues:
                        v55 (copy, index: 1)
                        layout (copy, index: 2)
                    ]]
                    if v55.Root.Visible then
                        layout()
                    end
                end
            )

            a10.MenuManager.Register(
                "Wheel",
                {
                    open = (function()
                        --[[
                          name: open
                          line: 850
                          upvalues:
                            layout (copy, index: 1)
                            v55 (copy, index: 2)
                            v56 (copy, index: 3)
                            wallet (copy, index: 4)
                            paint (copy, index: 5)
                        ]]
                        layout()
                        v55:Open()
                        v56.Set("tickets", wallet.Shown("tickets"), true)
                        paint()
                    end),
                    close = (function(a404)
                        --[[
                          name: close
                          line: 856
                          upvalues:
                            count (ref,  index: 1)
                            spinning (ref,  index: 2)
                            v180 (ref,  index: 3)
                            v230 (ref,  index: 4)
                            wallet (copy, index: 5)
                            v55 (copy, index: 6)
                        ]]
                        count += 1
                        spinning = false

                        if v180 then
                            v180 = false

                            if v230 then
                                v230.root.Visible = false
                            end
                        end

                        wallet.Hold("tickets", nil)
                        v55:Close(a404)
                    end),
                    select = (function()
                        --[[
                          name: select
                          line: 870
                          upvalues:
                            v180 (ref,  index: 1)
                            v230 (ref,  index: 2)
                            v176 (copy, index: 3)
                        ]]
                        if v180 and v230 and v230.collect then
                            return v230.collect.Instance
                        end

                        return v176.Instance
                    end)
                }
            )
        end

        if runService:IsStudio() and a10.Debug then
            a10.Debug.wheel = function(a405, a406)
                --[[
                  line: 879
                  upvalues:
                    maxValue (copy, index: 1)
                    v180 (ref,  index: 2)
                    v230 (ref,  index: 3)
                    count (ref,  index: 4)
                    spinning (ref,  index: 5)
                    spinTo (copy, index: 6)
                    segments (copy, index: 7)
                    a10 (copy, index: 8)
                    v121 (ref,  index: 9)
                    wallet (copy, index: 10)
                    art (copy, index: 11)
                ]]
                if a405 ~= "demo" then
                    a10.MenuManager.Open("Wheel")
                    return {angle = v121, spinning = spinning, spins = wallet.Spins(), art = art}
                end

                local clampedValue = math.clamp((tonumber(a406) or 1), 1, maxValue)

                if v180 then
                    v180 = false

                    if v230 then
                        v230.root.Visible = false
                    end
                end

                count += 1
                spinning = true
                spinTo(clampedValue, {index = clampedValue, segment = segments[clampedValue]}, count, 1000)

                return true
            end
        end
    end
end

return v3